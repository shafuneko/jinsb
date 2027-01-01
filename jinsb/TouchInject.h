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
//                         UIApplication -_enqueueHIDEvent: (probed with respondsToSelector; experimental).
//       - "bks_send":     build the event in SpringBoard and call BackBoardServices
//                         BKSHIDEventSendToFocusedProcess(event) (experimental; no BKS digitizer-info binding).
//     "auto" (the default) tries "iohid_local", "iohid_sb", "sb_enqueue", "bks_send" in that order and
//     falls back only when a step fails (missing symbol / null event / call error). A dispatch that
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
/// senderId ("0x..."), senderIdSource, senderIdOverride, availableApis, apis {name: {available, sends,
/// failures, lastAt}}, probe {local {ok, path, symbols}, springboard {symbols, selectors, classes,
/// bksSymbols}, available, notes}, orientation {rotation, source, naturalWidth, naturalHeight,
/// uprightWidth, uprightHeight, device, statusBar, scene, active, fbs}, counts {taps, downs, moves,
/// ups, cancels, sends, failures}, taps, sends, failures, fingers [{id, active, uprightX, uprightY}],
/// testView {exists, shown, windowClass, viewClass, level, taps, touchesBegan, touchesMoved,
/// touchesEnded, touchesCancelled, frameUpright, centerUpright, centerNatural, rectNatural,
/// lastPoint, windowMode, windowWidth, windowHeight}, config {senderIdOverride,
/// defaultDurationMs, maxFingers}, logTag. Coordinates inside are upright/natural points and raw
/// normalized values as documented above.
NSDictionary *touchinject_status(void);

/// Tap (down -> wait durationMs -> up) at upright logical points (x, y). durationMs default 30 ms
/// (clamped 1..5000), finger id 0, space "upright", api "auto".
NSDictionary *touchinject_tap(double x, double y);

/// Full tap: `durationMs` (<=0/NaN -> 30, clamped 1..5000), `fingerId` 0..7, `space` nil/"upright"/
/// "natural"/"normalized", `api` nil/"auto"/"iohid_local"/"iohid_sb"/"sb_enqueue"/"bks_send".
/// Returns @{ok, api, requestedApi, action, space, coords, fingerId, fingerIndex, identity,
/// durationMs, requestedDurationMs, sent, steps [downResult, upResult], attempts [...], elapsedMs,
/// error, logTag}. `api` is the api actually used ("" on failure); `coords` holds the converted
/// coordinates (raw x/y = raw HID normalized natural axes, plus natural/upright points, rotation,
/// sizes, space, senderId).
NSDictionary *touchinject_tap_ex(double x, double y, double durationMs, int fingerId,
                                 NSString * _Nullable space, NSString * _Nullable api);

/// Drag / multi-step building blocks for future TapSpam and AutoAim. Coordinates default to upright
/// logical points; api defaults to "auto" (reuses the last successful api first). Each returns the
/// same shape as touchinject_tap_ex (without durationMs/steps).
NSDictionary *touchinject_down(double x, double y, int fingerId);
NSDictionary *touchinject_move(double x, double y, int fingerId);
NSDictionary *touchinject_up(double x, double y, int fingerId);
NSDictionary *touchinject_cancel(double x, double y, int fingerId);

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
/// counter incremented). Use this to verify which injection API and coordinate convention work on
/// the device before tapping the game UI.
NSDictionary *touchinject_test_tap(NSString * _Nullable api);

NS_ASSUME_NONNULL_END
