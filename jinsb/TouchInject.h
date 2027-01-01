// TouchInject.h - synthetic touch injection ("合成タッチ注入") API.
//
// Implemented by the compiled tweak source tweak_sources/TouchInject/TouchInject.m (built to arm64e
// assembly in jinsb/Tweaks/TouchInject with tools/add_tweak.sh). The tweak's code runs in this app;
// the actual HID events are created and/or dispatched in SpringBoard through RLTweak/Bridge, so no
// code is injected into the game. KnivesESP stays a read-only external reader.
//
// What it does
//   * Candidate injection APIs (runtime symbol resolution with dlopen/dlsym, guarded with
//     respondsToSelector / @try; missing symbols are reported in touchinject_status()):
//       - "iohid_local":  build an IOHIDEventCreateDigitizerEvent (hand) + IOHIDEventCreateDigitizerFingerEvent
//                         (finger) event in jinsb (IOKit loaded with dlopen), serialize it with
//                         IOHIDEventCreateData, recreate it in SpringBoard with IOHIDEventCreateWithBytes,
//                         set the sender ID (IOHIDEventSetSenderID) and dispatch it with SpringBoard's
//                         IOHIDEventSystemClientCreate + IOHIDEventSystemClientDispatchEvent. This is the
//                         same path as Cmd.m's finger() test helper.
//       - "iohid_sb":     create the hand/finger events directly inside SpringBoard by calling
//                         IOHIDEventCreateDigitizerEvent / IOHIDEventCreateDigitizerFingerEvent with a
//                         register/stack call frame (rl_raw), set the digitizer fields (IOHIDEventSetIntegerValue
//                         / IOHIDEventSetFloatValue / IOHIDEventAppendEvent), then dispatch with
//                         IOHIDEventSystemClientDispatchEvent.
//       - "sb_enqueue":   build the event in SpringBoard like "iohid_sb" and hand it to SpringBoard's
//                         UIApplication -_enqueueHIDEvent: (probed with respondsToSelector). EXPERIMENTAL:
//                         manual api:"sb_enqueue" only (it did not deliver on iOS 27.2.1 and is never
//                         chosen by "auto"); it is safe to call (no crash).
//       - "bks_send":     REMOVED / DISABLED. BKSHIDEventSendToFocusedProcess(event) without
//                         BKSHIDEventSetDigitizerInfo context binding crashed jinsb on iOS 27.2.1
//                         (MCP connection dropped, app restarted 401). The symbol is no longer loaded or
//                         called; api:"bks_send" is rejected with ok:NO and nothing is sent.
//     "auto" (the default) tries only "iohid_local" -> "iohid_sb" (both verified to deliver to the
//     SpringBoard test view on iPad13,4 / iOS 27) and falls back only when a step fails (missing symbol /
//     null event / call error). A dispatch that
//     returns without error is reported as ok even though delivery itself cannot be proven; use the
//     test view (touchinject_test_tap) or the game UI to verify delivery.
//   * Coordinates: x,y are upright logical points by default (the ESP / KnivesESP scene coordinate system,
//     e.g. 1194 x 834 landscape on iPad13,4, 874 x 402 landscape on iPhone 17). `space` may be
//     "upright" (default), "natural" (device natural portrait points) or "normalized" (0..1 of the upright
//     display). The rotation comes from SpringBoard's activeInterfaceOrientation (then UIDevice,
//     FBSOrientationObserver, window scene, last value); the natural portrait size comes from
//     UIScreen.mainScreen.bounds. Conversion to the raw HID digitizer coordinate (0..1 in natural
//     portrait axes, origin top-left) is done in TouchInjectCore.c. If the raw axes turn out to be
//     different on a device, callers can pass space:"natural" or space:"normalized" to calibrate.
//   * Test view: a small TouchInjectTestWindow (UIWindow, level Alert + 20, above the ESP overlay at
//     Alert + 5 and TouchGuard at Alert + 12) with an orange TouchInjectTestView in the centre of the
//     upright screen. It is hidden by default and only shown by touchinject_test_view(YES) /
//     MCP touch_inject {"action":"test_show"}; touches on it increment the tap counter, which
//     touchinject_status()[@"testView"] and touchinject_test_tap() report. Hide it before testing the
//     game UI.
//   * No preferences, no Tweaks page (the MCP tool and this C API are the interface). The tweak is
//     enabled by default at Inject (jinsb/TweakRT.m kTweaksOnByDefault).
//
// Threading: every function must be called on rl_tweak_queue() after Inject (g_rl_ready != 0). The
// test view's touch callbacks run from SpringBoard's hooked methods and only update counters under a
// try-lock, so they never block SpringBoard. Functions never throw; failures are returned as
// @{ok:@NO, api:@"", coords:..., error:@"..."} and recorded in touchinject_status()[@"lastError"].
// Logs use the tag "[touchinject]".
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Tweak identifier ("TouchInject") and log prefix "[touchinject]".
extern NSString *const kTouchInjectTweakIdentifier;

/// Full state snapshot (safe to JSON-serialise): ok, tweak, installed, injected, api (last successful
/// api or "auto"), lastApi, coords (last converted coordinates), error, lastError, lastAction,
/// senderId ("0x..."), senderIdSource, senderIdOverride, availableApis (auto candidates available,
/// only iohid_local/iohid_sb), autoApis (always ["iohid_local","iohid_sb"]), apis {name: {available,
/// auto, sends, failures, lastAt}}, probe {local {ok, path, symbols}, springboard {symbols, selectors,
/// classes}, available, notes}, orientation {rotation, source, naturalWidth, naturalHeight,
/// uprightWidth, uprightHeight, device, statusBar, scene, active, fbs}, counts {taps, downs, moves,
/// ups, cancels, sends, failures}, taps, sends, failures, fingers [{id, active, uprightX, uprightY}],
/// downFingers [{id, active, downAgeMs, downAt, residual, lastPhase, uprightX, uprightY}], downFingerCount,
/// maxDownMs, residualDown, residualCount, residualThresholdMs (TI_RESIDUAL_DOWN_MS = 5000),
/// initCleanup {done, at, ok, sent, errors, error, fingers [...] (Inject/load-time residual touch cleanup)},
/// physicalActive, physicalTouchCount, physicalFingerIds [identity...], physicalFingers [{index, identity}...],
/// physicalDetect {source ("hid_monitor"|"enqueue_hook"|"none"), active, touchCount, hidMonitor {...}, enqueueHook {...},
/// tracker {count, adds, removes, updates, ignoredSynthetic, ignoredInvalid, seq}, lastActivityAt, error},
/// reservedIds {default:0, tapspam:5, autoaim:6, extra:7}, fingerMap [{id, fingerIndex, identity, role, reserved}],
/// testView {exists, shown, windowClass, viewClass, level, taps, touchesBegan, touchesMoved,
/// touchesEnded, touchesCancelled, frameUpright, centerUpright, centerNatural, rectNatural,
/// windowFrame, windowFrameValid, lastPoint {windowX/Y = window-local touch point, screenX/Y = local +
/// window frame origin, naturalX/Y, uprightX/Y, phase}, windowMode, windowWidth, windowHeight},
/// config {senderIdOverride,
/// defaultDurationMs, maxFingers}, logTag. Coordinates inside are upright/natural points and raw
/// normalized values as documented above.
NSDictionary *touchinject_status(void);

/// Tap (down -> wait durationMs -> up) at upright logical points (x, y). durationMs default 30 ms
/// (clamped 1..5000), finger id 0, space "upright", api "auto".
NSDictionary *touchinject_tap(double x, double y);

/// Full tap: `durationMs` (<=0/NaN -> 30, clamped 1..5000), `fingerId` 0..7, `space` nil/"upright"/
/// "natural"/"normalized", `api` nil/"auto"/"iohid_local"/"iohid_sb"/"sb_enqueue" (experimental).
/// "bks_send" is permanently disabled: returns ok:NO with an error and sends nothing.
/// Returns @{ok, api, requestedApi, action, space, coords, fingerId, fingerIndex, identity,
/// durationMs, requestedDurationMs, sent, steps [downResult, upResult], attempts [...], elapsedMs,
/// cleanup, cleanupOk, cleanupError, released, residualRisk, error, logTag}. After a down the up is
/// ALWAYS attempted; if up fails or a down attempt may have left a finger down, an emergency cancel/up
/// (auto: iohid_local -> iohid_sb) is sent so no synthetic finger stays pressed. `api` is the api
/// actually used ("" on failure); `coords` holds the converted
/// coordinates (raw x/y = raw HID normalized natural axes, plus natural/upright points, rotation,
/// sizes, space, senderId).
NSDictionary *touchinject_tap_ex(double x, double y, double durationMs, int fingerId,
                                 NSString * _Nullable space, NSString * _Nullable api);

/// Drag / multi-step building blocks for future TapSpam and AutoAim. Coordinates default to upright
/// logical points; api defaults to "auto" (reuses the last successful iohid_local/iohid_sb api first;
/// sb_enqueue is never auto-selected). Each returns the same shape as touchinject_tap_ex (without
/// durationMs/steps).
NSDictionary *touchinject_down(double x, double y, int fingerId);
NSDictionary *touchinject_move(double x, double y, int fingerId);
NSDictionary *touchinject_up(double x, double y, int fingerId);
NSDictionary *touchinject_cancel(double x, double y, int fingerId);

/// Release EVERY synthetic finger id 0..7: for each finger sends an up (range=0 touch=0) and a cancel
/// (plus Cancel bit 0x80) event via the safe APIs (auto: iohid_local -> iohid_sb, or explicit
/// "iohid_local"/"iohid_sb"/"sb_enqueue"; "bks_send" is rejected), then resets all local finger state
/// even if a send fails. Called automatically at Inject/load (initCleanup in status) to clear residual
/// downs from an earlier session/crash, and available from MCP touch_inject {"action":"cancel"} (no id)
/// or {"action":"cancel_all"}. Returns @{ok, api, requestedApi, action:"cancel_all", coords, fingers
/// [{id, uprightX, uprightY, upOk, cancelOk, upError, cancelError, api}], fingerCount, sent, errors,
/// stateReset, released, residualRisk, counts, error, logTag}.
NSDictionary *touchinject_cancel_all(NSString * _Nullable api);

/// Generic phase entry used by MCP: phase "down"|"move"|"up"|"cancel", with explicit space/api.
/// For "cancel", non-finite x/y reuse the finger's last upright position (or the upright screen
/// centre when that finger never sent a touch).
NSDictionary *touchinject_phase(NSString *phase, double x, double y, int fingerId,
                                NSString * _Nullable space, NSString * _Nullable api);

/// Options: @{@"senderId": @(uint64) or @"0x..."} (0 = auto-discover the AppleMultitouchDevice
/// IORegistry entry ID in SpringBoard; non-zero pins that sender ID). Returns touchinject_status().
NSDictionary *touchinject_config(NSDictionary * _Nullable options);

/// Show (YES) or hide (NO) the SpringBoard test view (TouchInjectTestWindow, level Alert + 20,
/// hidden by default). Returns @{ok, api, coords, error, shown, testView} (or ok:@NO with error).
NSDictionary *touchinject_test_view(BOOL show);

/// Show the test view if needed, inject a default 30 ms tap at its upright centre using `api` (nil =
/// "auto"), wait briefly for SpringBoard to deliver the touch, and return the tap result extended
/// with testView, beforeTestTaps, afterTestTaps and deliveredToTestView (YES when the test view's tap
/// counter incremented) and testPoint. Use this to verify which injection API and coordinate
/// convention work on the device before tapping the game UI.
NSDictionary *touchinject_test_tap(NSString * _Nullable api);

/// Like touchinject_test_tap() but taps at the test view centre offset by (offsetX, offsetY) in upright
/// logical points, clamped to stay inside the test rectangle (10 pt margin). The touch is recorded by
/// the test view via window-local point + window frame origin, so testView.lastPoint.uprightX/Y must
/// match testPoint.uprightX/Y (host-tested); the result carries matchedTestPoint and
/// expectedWindowX/Y. Use offsets such as (±80, ±45) to check corners/edges.
NSDictionary *touchinject_test_tap_at(NSString * _Nullable api, double offsetX, double offsetY);

/// Drag test on the test view: down at centre+(fromDX,fromDY), `steps` moves linearly interpolated to
/// centre+(toDX,toDY), then up, with `stepMs` between phases (default 4 steps / 30 ms when out of
/// range). Endpoints are clamped inside the test rectangle (10 pt margin). Returns ok, api, steps
/// (down/move.../up results), testPoint [from, to], before/after testView counters, movedDelta,
/// endedDelta, deliveredMoved (touchesMoved increased), deliveredEnded and testView. Verifies that
/// continuous moves arrive as distinct touch events. If any move/up fails (or throws) an emergency
/// cancel/up is sent and reported in cleanup/cleanupOk/released/residualRisk so the finger is released.
NSDictionary *touchinject_test_drag(NSString * _Nullable api, double fromDX, double fromDY,
                                    double toDX, double toDY, int steps, double stepMs);

/// Physical (non-synthetic) touch detection. TouchInject watches digitizer HID events through a local
/// IOHIDEventSystemClient event monitor in this app and a SpringBoard UIApplication -_enqueueHIDEvent:
/// hook, ignoring every synthetic finger pair (id 0..7 -> index id+1 / identity id+3). Reserved ids:
/// id 5 = TapSpam spam finger, id 6 = AutoAim drag finger, id 7 = extra (simple taps default id 0).
/// Returns 1 while at least one physical finger is down (starting the monitors lazily if needed).
int touchinject_physical_active(void);

/// Snapshot for JS touch.physicalStatus()/touch.status(): ok, tweak, logTag, reservedIds,
/// physicalActive, physicalTouchCount, physicalFingerIds, physicalFingers, physicalDetect
/// {source, active, touchCount, hidMonitor {attempted, started, available, running, failed, client,
/// events, digitizerEvents, fingerEvents, syntheticIgnored, adds, removes, updates, lastEventAt, lastType,
/// lastIndex, lastIdentity, lastRange, lastTouch, lastMask, symbols, error}, enqueueHook {attempted,
/// installed, confirmed, events, digitizerEvents, fingerEvents, syntheticIgnored, lastEventAt,
/// errorCode, error}, tracker {...}, lastActivityAt, error}.
NSDictionary *touchinject_physical_status(void);

NS_ASSUME_NONNULL_END
