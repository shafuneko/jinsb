// TouchGuard.h - ghost-touch blocker ("タッチバグ遮断") API.
//
// Implemented by the compiled tweak source tweak_sources/TouchGuard/TouchGuard.m (built to arm64e assembly in
// jinsb/Tweaks/TouchGuard with tools/add_tweak.sh). The tweak runs in this app; the TouchGuardWindow /
// TouchGuardRootView objects live in SpringBoard through RLTweak/Bridge.
//
// Design in one paragraph: a dedicated transparent SpringBoard window (class TouchGuardWindow, UIWindow subclass,
// windowLevel UIWindowLevelAlert + 12, i.e. above the ESP ScriptCanvas overlay at Alert + 5) overrides
// -hitTest:withEvent: so it returns nil for every point outside the configured blocking circles (touches pass
// through untouched to the ESP overlay, the game or SpringBoard) and returns its TouchGuardRootView for points
// inside a circle (the touch is swallowed by the root view and never reaches anything below). During a recording
// session every point is captured instead, and TouchGuardRootView -touchesBegan:withEvent: records the touch
// location. Circles are stored in natural portrait points (device orientation independent) and the hit test
// converts the window point with the current rotation when the window bounds are rotated. When the feature is off
// or there are no circles the window is hidden and the hit test answers "pass" locally without any remote call.
//
// Threading: every function except touchguard_status() (also expected on rl_tweak_queue, where the UI and MCP
// call it) must be called on rl_tweak_queue() after Inject (g_rl_ready != 0). Functions never throw; failures are
// reported through the return value, the optional error out-parameter and touchguard_status()[@"lastError"].
// A repeated or unexpected exception in the hit-test / touch path switches the tweak to failsafe (pass-through,
// window hidden) until the settings change or a new recording starts.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Tweak identifier ("TouchGuard") and pref namespace ("pref.TouchGuard.*"), log prefix "[touchguard]".
extern NSString *const kTouchGuardTweakIdentifier;

/// Full state snapshot (safe to JSON-serialise): ok, tweak, displayName, installed, injected, enabled, debugRings,
/// autoAdd, recordSeconds, clusterRadius, minCount, circleRadius, mode ("off"/"blocking"/"recording"), active,
/// recording, recordElapsed, recordRemaining, recordedTouches, recordedDropped, recordBuffered, windowShown,
/// windowExists, windowClass, windowLevel, espOverlayLevel, windowMode ("natural"/"rotated"), rotation,
/// naturalWidth, naturalHeight, windowWidth, windowHeight, geometryKnown, hitTests, hitAbsorb, hitPass,
/// blockedTouches, circles [{index,x,y,r}], circleCount, detection {at,points,added,clusters:[...]}, failsafe,
/// lastError, ringLayers, ringBroken, timerRunning, orientation {...}. Coordinates are natural portrait points.
NSDictionary *touchguard_status(void);

/// Start a recording session. The TouchGuard window is shown in capture-all mode (every touch is swallowed and
/// recorded) and stops automatically after the recordSeconds pref (10..120 s, default 45), or when
/// touchguard_stop_recording() is called. Returns NO and fills *error when the tweak is not loaded/injected.
BOOL touchguard_start_recording(NSString * _Nullable * _Nullable error);

/// Stop recording and (when analyze is YES) cluster the recorded points. Clusters are sorted by count descending
/// and persisted; with the autoAdd pref (default YES) candidates are appended to the blocking circles (deduplicated
/// against existing circles). Returns a summary dictionary: ok, recording, wasRecording, points, dropped,
/// clusters, added, totalCircles (and error when ok is NO).
NSDictionary *touchguard_stop_recording(BOOL analyze);

/// Circles (natural portrait points). Values are clamped into the natural screen; radius 4..max(naturalW,H) pt.
/// The circle list is persisted in pref.TouchGuard.circles and applied to the window at once.
BOOL touchguard_add_circle(double x, double y, double r, NSString * _Nullable * _Nullable error);
BOOL touchguard_update_circle(NSInteger index, double x, double y, double r, NSString * _Nullable * _Nullable error);
BOOL touchguard_remove_circle(NSInteger index);
NSInteger touchguard_clear_circles(void);

/// Append the last detection candidates to the blocking circles (same dedupe rule as the automatic add).
/// Returns the number of circles added (0 when there is no detection or everything already exists).
NSInteger touchguard_apply_detection_to_circles(void);

/// Re-read all prefs / circles / lastDetect and re-apply the window state (also called by the tweak's own pref
/// change handler; exported for MCP and the UI).
void touchguard_refresh(void);

// ---------------------------------------------------------------------------------------------------------
// Minimal primitive API for script tweaks (JS `touchguard.*` bindings in Script.m), used by the Sources package
// com.shafuneko.touchguard (source/tweaks/TouchGuard). A script owns the runtime configuration (blocking circles,
// enabled, debug rings) and the recording session; clustering, candidate/circle management, persistence and the
// settings UI live in the script. While a script owns the primitive, native pref.TouchGuard.* changes are ignored
// (use either the native Tweaks page or the Sources script, not both). All functions run on rl_tweak_queue().
// ---------------------------------------------------------------------------------------------------------

/// YES when the compiled TouchGuard tweak is loaded (outer switch ON and Inject done).
BOOL touchguard_primitive_available(void);

/// Set the runtime blocking state without touching native prefs: {enabled?: bool, debugRings?: bool,
/// circles?: [{x,y,r} in natural portrait points]}. Returns the status dictionary (with ok). The owner identifier
/// (the script context name) is remembered so release can be limited to it.
NSDictionary *touchguard_primitive_configure(NSString * _Nullable owner, NSDictionary * _Nullable config);

/// Start a capture-all recording session (the TouchGuard window swallows every touch and records its natural
/// point). maxSeconds is clamped to 5..600 (default 60). Stops automatically at the deadline; the script stops and
/// takes the points earlier with touchguard_primitive_stop_recording / touchguard_primitive_take_points.
NSDictionary *touchguard_primitive_start_recording(double maxSeconds);

/// Stop the current recording without clustering or persisting anything. Returns {ok, wasRecording, points,
/// dropped, total}; blocking state (enabled + circles) is restored.
NSDictionary *touchguard_primitive_stop_recording(void);

/// Copy and clear the recorded points (after or during a recording): {ok, count, dropped, total, points: [x0,y0,
/// x1,y1, ...]} with natural portrait coordinates.
NSDictionary *touchguard_primitive_take_points(void);

/// Drop the script-owned runtime state (stops recording, restores native pref.TouchGuard.* state; normally the
/// window is hidden / pass-through again). Only the owner that configured the primitive is released unless
/// owner is nil.
void touchguard_primitive_release(NSString * _Nullable owner);

NS_ASSUME_NONNULL_END
