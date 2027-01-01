// TapSpam.h - long-press auto-tap button ("長押し連打ボタン") API.
//
// Implemented by tweak_sources/TapSpam/TapSpam.m (compiled tweak "TapSpam"; built to arm64e assembly in
// jinsb/Tweaks/TapSpam). Runs in jinsb; the floating button window/view are twins in SpringBoard
// (RLTweak/Bridge), and every synthetic tap is sent through the TouchInject tweak's safe path
// (iohid_local -> iohid_sb; bks_send is removed/disabled there).
//
// Behaviour
//   * A small floating button (TapSpamButtonWindow : UIWindow, level UIWindowLevelAlert + 15 = 2015, above
//     TouchGuard Alert+12 and the ESP overlay Alert+5) is shown only while the pref TapSpam.enabled is ON.
//     Pressed colour change; drag moves the button and saves its centre (pref.TapSpam.x/y in natural
//     portrait points; MCP config/status use upright logical points). Window, view, hit test, visual and
//     random spam range all use the same buttonSizePt and shape (circle uniform disk / rounded / square).
//   * Holding the button for longPressDelayMs starts spamming taps at random points strictly inside the
//     button's visible shape (at its current screen position, converted to upright logical points and
//     clamped to the display). Moving > dragThresholdPt before the long press starts drags the button
//     instead (no spam). While spamming the button stays put and the finger's movement is ignored.
//     Releasing/cancelling the finger stops immediately and ALWAYS releases any pending synthetic down
//     (up/cancel via TouchInject; on failure touchinject_cancel_all(nil) -> zero residual fingers).
//   * While a finger is held (from touchesBegan) the button window/view answer -hitTest:withEvent: with
//     nil (pass-through), so synthetic taps go through the button to TouchGuard / ESP / the game below
//     while the physical finger's existing touch keeps being delivered to the button view. Pass-through
//     is cleared on release/stop/hide/respring. The button is hidden (complete pass-through) when disabled.
//   * Rate: baseRateHz (5..30, choice), maxRateHz (base..40, hard cap) and rateTolerance (0..50 %, default
//     20 %). Each tap's interval is chosen uniformly from the rate band [base*(1-tol), min(base*(1+tol),
//     maxRateHz)], plus a tiny jitterMs kept inside the same band (tolerance 0 -> fixed interval). tapHoldMs
//     has a small ± variation. Logs use "[tapspam]".
//   * Prefs: pref.TapSpam.* (enabled, x, y, buttonSizePt, shape, opacity, longPressDelayMs, baseRateHz,
//     maxRateHz, rateTolerance, tapHoldMs, jitterMs, dragThresholdPt, maxHoldMs). The tweak is enabled by
//     default at Inject (jinsb/TweakRT.m kTweaksOnByDefault), but the button appears only when
//     pref.TapSpam.enabled is ON (Tweaks page / MCP tapspam enable/show).
//   * Notifications: the tweak listens to rl_pref_changed("TapSpam") and applies changes on its queue;
//     active holds are aborted safely on config/disable/respring.
// Threading: every function must be called on rl_tweak_queue() after Inject (g_rl_ready != 0). Touch
// callbacks from SpringBoard's twin methods only touch state under a mutex / atomics and dispatch work
// to rl_tweak_queue; hit testing is lock-free (atomic pass-through + shape test).
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Tweak identifier ("TapSpam") and log prefix "[tapspam]".
extern NSString *const kTapSpamTweakIdentifier;

/// Full state snapshot (JSON-serialisable): ok, tweak, displayName, installed, injected, enabled, shown,
/// level (UIWindowLevelAlert+15), holding, dragging, spamActive, passThrough, simulated, state, stateCode,
/// timerRunning, timerIntervalMs, button {centerUpright{x,y}, centerNatural{x,y}, frameUpright{x,y,width,
/// height}, frameNatural{...}, sizePt, shape, opacity, cornerRadius, windowMode, windowFrame{...},
/// windowFrameValid, defaultCenterUpright{x,y}}, spamRange {shape, sizePt, width, height, radius,
/// innerPadPt, description}, config {enabled, xNat, yNat, hasSavedPos, buttonSizePt, shape, opacity,
/// longPressDelayMs, baseRateHz, maxRateHz, rateTolerance, rateLowerHz, rateUpperHz, tapHoldMs, jitterMs,
/// dragThresholdPt, maxHoldMs, effectiveMaxHoldMs, rateChoicesHz, maxRateChoicesHz, toleranceRangePct},
/// counts {downs, ups, taps, failures, sessions, longPressStarts, drags, shortPresses, cancels,
/// upFails, residualReleases, acceptedBegins, acceptedEnds, ignoredNewTouches, rejectedOtherTouches},
/// passThroughDetail {owning, gateHolding, gateSimulated, gatePassThrough, activeTouchId, acceptedBegins,
/// acceptedEnds, ignoredNewTouches, rejectedOtherTouches, localAtomic, remoteForced, remoteVerified,
/// remoteWinClass, remoteViewClass, remote*Orig, remoteZeroImp, ignoresHitTestIvar, simulateHiddenFallback,
/// remoteError}, measured {rateSamples, rateAvgHz, rateMinHz, rateMaxHz, rateStdHz,
/// intervalSamples, intervalAvgMs, intervalMinMs, intervalMaxMs, intervalStdMs, lastIntervalMs,
/// holdSamples, holdAvgMs, holdMinMs, holdMaxMs, holdStdMs, lastHoldMs, pointSamples, pointStdX,
/// pointStdY, pointMinX, pointMaxX, pointMinY, pointMaxY, pointMeanX, pointMeanY, pointSpace ("upright"),
/// pointSampleCount}, lastPoints [{index,
/// uprightX, uprightY, naturalX, naturalY, at, holdMs}], lastPoint, pending {down, uprightX, uprightY},
/// residual {tapspamPendingDown, downUpDelta, touchInjectDownFingerCount, touchInjectResidualDown,
/// touchInjectDownFingers}, residualDown, residualFingers, lastError, lastAction, lastStopReason,
/// lastStartAt, lastStopAt, initCleanup, logTag. Coordinates are upright logical points unless named
/// natural; spam points are always inside the button shape.
NSDictionary *tapspam_status(void);

/// Update settings (and/or position) at runtime, persist to pref.TapSpam.*, and return tapspam_status().
/// Recognised keys: enabled (bool), x/y (position, upright logical points unless space:"natural"),
/// center (bool: move to the upright display centre when true; with x/y uses those), resetPosition (bool:
/// default bottom-right), space ("upright" default | "natural"), buttonSizePt / buttonSize (44..240),
/// shape ("circle" | "rounded" | "square"), opacity (0.15..1), longPressDelayMs (50..3000), baseRateHz
/// (5..30), maxRateHz (base..40), rateTolerance / rateTolerancePct (0..50), tapHoldMs (1..200), jitterMs
/// (0..10), dragThresholdPt (4..50), maxHoldMs / durationMs (0..60000, 0 = no limit; hard 60 s cap).
/// Unknown keys are ignored (reported in "ignored"). Active holds are ended safely before applying.
NSDictionary *tapspam_config(NSDictionary * _Nullable options);

/// Enable/disable the button (pref.TapSpam.enabled). Disabling aborts any active hold/spam and releases
/// synthetic fingers. Returns tapspam_status().
NSDictionary *tapspam_set_enabled(BOOL enabled);

/// Remove the saved position (pref x/y) and return the button to the default bottom-right of the upright
/// display. Returns tapspam_status().
NSDictionary *tapspam_reset_position(void);

/// Start a simulated hold at the button for durationMs (100..10000, default 1500 ms; includes the
/// long-press delay): behaves like a physical long press (pass-through on, random taps inside the button
/// through TouchInject) and stops automatically with up/cancel release. Returns immediately with
/// {ok, action:"simulate", started, durationMs, simulatedUntil} plus the status fields.
NSDictionary *tapspam_simulate(double durationMs);

/// Stop any physical/simulated hold or spam immediately, release pending synthetic touch, clear
/// pass-through and restore the button. Returns tapspam_status() (with "aborted": true/false).
NSDictionary *tapspam_cancel(void);

NS_ASSUME_NONNULL_END
