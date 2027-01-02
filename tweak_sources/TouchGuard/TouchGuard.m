// TouchGuard.m - ghost-touch blocker ("タッチバグ遮断", tweak identifier TouchGuard).
//
// Compiled into jinsb as a self-authored tweak source:
//     tools/add_tweak.sh tweak_sources/TouchGuard TouchGuard
// (plain Objective-C, no Logos/Theos needed; generated arm64e assembly is jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s).
//
// What it does
//   * A dedicated transparent SpringBoard window (TouchGuardWindow : UIWindow, windowLevel UIWindowLevelAlert + 12,
//     i.e. above the ESP ScriptCanvas overlay at Alert + 5) sits above apps / games for the whole device.
//   * Blocking uses one filled small TouchGuardBlockWindow per blocking square (frame = [x-r,x+r] x [y-r,y+r],
//     level Alert + 12) containing a full-bounds TouchGuardFillView and a square CAShapeLayer fill. The visible
//     square and the touch absorption square are the same rectangle; standard UIKit hit testing catches it even
//     if the twin hitTest override never runs. The full-screen TouchGuardWindow is shown passive while blocking
//     for debug rings/status and becomes interactive only during recording (capture-all).
//   * Squares are stored in natural portrait points (pref.TouchGuard.circles JSON, legacy key/type names kept)
//     as center (x, y) and half side r (square = x±r, y±r), so the blocked physical LCD spot does not depend on
//     the device orientation. See jinsb/TouchGuardCore.h for the coordinate conversion and the clustering
//     algorithm (shared with the host tests).
//   * Recording (レコーディング): start via Tweaks / MCP -> the window captures every touch for recordSeconds
//     (default 45 s, auto-stop; manual stop too) -> TouchGuardCore clusters the recorded points -> clusters sorted by
//     count are persisted in pref.TouchGuard.lastDetect and (autoAdd pref, default ON) added as candidate squares.
//   * Debug rings (debugRings pref, default OFF): filled squares + outlines drawn with the same square geometry.
//   * Failsafe: any exception in the hit-test / touch path sets a flag and the next tweak-queue tick hides the
//     window and answers pass-through until the settings change or a new recording starts. A failed window setup
//     also leaves the window hidden. Bridge.m's dead-man switch hides any tweak window if this app disappears.
//   * Independent from ESP: no ScriptCanvas / KnivesESP code or prefs are touched; the ESP overlay keeps its own
//     window class and level (Alert + 5) and its touch pass-through (hitTest nil). TouchGuard works without ESP.
//
// Everything here runs in the jinsb app; the TouchGuardWindow / TouchGuardRootView twins live in SpringBoard
// (RLTweak/Bridge). Functions without "static" are the public C API declared in jinsb/TouchGuard.h and are called
// on rl_tweak_queue().
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <stdatomic.h>
#import <pthread.h>
#import "TouchGuard.h"
#import "TouchGuardCore.h"
#import "Prefs.h"

extern int g_rl_ready;
extern int g_inj_ready;
extern uint64_t g_inj_sbpid;
extern dispatch_queue_t rl_tweak_queue(void);
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_m(uint64_t object, const char *selector, int nargs, ...);
extern uint64_t rl_fn(const char *name);
extern uint64_t rl_sel(const char *name);
extern uint64_t rl_class(const char *name);
extern uint64_t rl_cstr(const char *s);

NSString *const kTouchGuardTweakIdentifier = @"TouchGuard";

static NSString *const kTGTweak = @"TouchGuard";
static const double kTGWindowLevelOffset = 12.0;            // above ScriptCanvas (UIWindowLevelAlert + 5)
static const double kTGMaxRecordSeconds = 600.0;            // absolute cap for one recording session
static const double kTGMinRecordSeconds = 5.0;
static const double kTGBlockStrokeInset = 1.0;              // full-screen debug outline is inset by half its 2pt stroke

// SpringBoard's private orientation method (same source as ScriptCanvas / MilkyWay) and the FrontBoardServices
// observer. Both return a UIInterfaceOrientation value (1..4): 1 -> 0, 2 -> 180, 3 -> 90, 4 -> 270.
@interface UIApplication (TouchGuardActiveOrientation)
- (NSInteger)activeInterfaceOrientation;
@end
@interface FBSOrientationObserver : NSObject
- (NSInteger)activeInterfaceOrientation;
@end

// ---------------- touch-guard windows / views (twins live in SpringBoard) ----------------
@interface TouchGuardWindow : UIWindow
@end
@interface TouchGuardRootView : UIView
@end
// Filled blocking windows ("塗りつぶし" blocking). One small window per blocking square: its frame IS the square
// [x-r, x+r] x [y-r, y+r] at UIWindowLevelAlert + 12 (no extra margin), so standard UIKit window/view hit testing
// captures touches inside exactly the same square that is displayed (fill + debug outline), without depending on
// TouchGuardWindow's hitTest override at all. TouchGuardFillView is the actual filled UIView subview that becomes
// the hit-test view; TouchGuardBlockWindow -hitTest: is an explicit square bounds guard for the twin path.
@interface TouchGuardBlockWindow : UIWindow
@end
@interface TouchGuardFillView : UIView
@end

static int tg_hit_test_point(double wx, double wy);
static id tg_root_view_for_hit(void);
static void tg_note_hit_failure(void);
static void tg_handle_touches_began(NSSet *touches);
static void tg_blocker_count_hit(void);
static void tg_blocker_count_touch(void);
static void tg_send_event_set_active(BOOL active);
static void tg_send_event_hook(id self, SEL _cmd, UIEvent *event);

@implementation TouchGuardWindow
// Full-screen window: used for recording capture-all (and passive debug ring drawing). While blocking it is
// shown passive (userInteractionEnabled = NO) so it cannot swallow touches; the per-square TouchGuardBlockWindow
// filled windows do the blocking instead. During recording absorb every point so touches are captured and cannot
// reach anything below (the SpringBoard sendEvent: hook also swallows touch events while recording). In blocking
// mode the passive full-screen window and every point outside the filled blocker windows pass through untouched
// to the ESP overlay at Alert + 5, apps and games.
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    int hit = 0;
    @try {
        hit = tg_hit_test_point(point.x, point.y);
    } @catch (id e) {
        tg_note_hit_failure();
        hit = 0;                                            // fail-safe: pass the touch through
    }
    if (!hit) return nil;
    UIView *root = (UIView *)tg_root_view_for_hit();
    return root;                                            // nil when the window is not ready (pass-through)
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    @try {
        return tg_hit_test_point(point.x, point.y) ? YES : NO;
    } @catch (id e) {
        tg_note_hit_failure();
        return NO;
    }
}
@end

@implementation TouchGuardBlockWindow
// Standard UIKit hit testing already finds the full-bounds filled TouchGuardFillView inside this small window
// even when this method is not called (the window frame itself is the absorption square). When it is called,
// check the same square [0,width] x [0,height] (edges and corners absorb) and pass outside points through.
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    @try {
        CGRect b = self.bounds;
        if (!tg_block_local_hit(point.x, point.y, b.size.width, b.size.height)) return nil;
        UIView *v = [super hitTest:point withEvent:event];
        return (v == (UIView *)self) ? nil : v;
    } @catch (id e) {
        tg_note_hit_failure();                             // fail-safe: pass this touch through
        return nil;
    }
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches; (void)event;
    @try { tg_blocker_count_touch(); } @catch (id e) {}
}
@end

@implementation TouchGuardFillView
// The filled UIView that actually receives the touch. Its frame is the same square as the blocker window, its
// alpha is 1 and userInteractionEnabled is YES, so standard UIKit hit testing returns it even if every tweak
// method override is skipped. The visible fill/outline and the touch area are both this square.
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    @try { tg_blocker_count_hit(); } @catch (id e) {}
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches; (void)event;
    @try { tg_blocker_count_touch(); } @catch (id e) {}
}
@end

@implementation TouchGuardRootView
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    @try {
        return tg_hit_test_point(point.x, point.y) ? YES : NO;
    } @catch (id e) {
        tg_note_hit_failure();
        return NO;
    }
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    @try {
        return tg_hit_test_point(point.x, point.y) ? self : nil;
    } @catch (id e) {
        tg_note_hit_failure();
        return nil;
    }
}

// Only touchesBegan is needed: blocked touches start inside a square / anywhere while recording; touchesMoved /
// touchesEnded / touchesCancelled stay with UIResponder's no-op defaults (they are swallowed without a callback).
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try {
        tg_handle_touches_began(touches);
    } @catch (id e) {
        tg_note_hit_failure();
    }
}
@end

// ---------------- state ----------------
typedef struct {
    /* settings (pref.TouchGuard.*) */
    BOOL enabled;
    BOOL debugRings;
    BOOL autoAdd;
    double recordSeconds;
    double clusterRadius;
    double minCount;
    double circleRadius;
    /* blocking squares, natural portrait points (legacy field names; r = half side) */
    TGCircle circles[TG_MAX_CIRCLES];
    int circleCount;
    /* last detection, sorted by count descending */
    TGCluster clusters[TG_MAX_CLUSTERS];
    int clusterAdded[TG_MAX_CLUSTERS];
    int clusterExists[TG_MAX_CLUSTERS];
    int clusterCount;
    double detectAt;
    int detectPoints;
    int detectAdded;
    /* runtime */
    int mode;                                               // 0 off, 1 blocking (squares), 2 recording (capture all)
    BOOL recording;
    unsigned recordGen;
    double recordStart;
    double recordDeadline;
    double recordTotal;
    double recordDropped;
    /* geometry snapshot used by the hit test (window coordinates -> natural coordinates) */
    int geometryKnown;
    int windowMode;                                         // TGWindowMode
    int rotation;                                           // effective rotation for rotated windows
    double naturalW, naturalH;
    double windowW, windowH;
    /* counters */
    double hitTests, hitAbsorb, hitPass, blockedTouches;
    double blockerHitTests, blockerTouches;
    double hitRecorded, touchRecorded, sendEventRecorded, sendEventEvents, recordDuplicates;
    double touchCallbacks;
    double lastRecordX, lastRecordY, lastRecordAt;
    BOOL lastRecordValid;
    BOOL firstTouchLogged;
    BOOL firstTouchErrorLogged;
    BOOL failsafe;
} TGState;

static TGState gState;                                      // guarded by gLock
static TGPoint *gPoints;                                    // recording buffer, guarded by gLock
static int gPointCount;                                     // guarded by gLock
static pthread_mutex_t gLock = PTHREAD_MUTEX_INITIALIZER;
static _Atomic int gHitFailures;
static _Atomic int gHitFailureFlag;
static _Atomic int gSendEventActive;                         // 1 while the sendEvent: observation hook is capturing/swallowing
static BOOL gSendEventInstalled;                            // MSHookMessageEx entry installed (may be bypassed when inactive)
static BOOL gSendEventConfirmed;                            // class_replaceMethod verification after the last toggle
static uint64_t gSendEventAppClass, gSendEventSelRemote, gSendEventOrigIMP, gSendEventHookIMP;
static void (*gSendEventOrigFn)(id, SEL, UIEvent *);        // %orig trampoline for SpringBoard's UIApplication sendEvent:

// tweak-queue-only state (never touched by the hit test / touch callbacks)
static BOOL gInstalled;
static TouchGuardWindow *gWin;
static TouchGuardRootView *gRoot;
static UILabel *gRecordBadge;                                // recording countdown HUD (non-interactive; shown only while recording)
static NSMutableArray *gRingLayers;
static NSMutableArray *gBlockWindows;                        // TouchGuardBlockWindow (one filled window per square)
static NSMutableArray *gBlockFills;                          // TouchGuardFillView (filled hit-target subview)
static NSMutableArray *gBlockLayers;                         // CAShapeLayer circular fill (+ debug stroke)
static int gBlockerShownCount;
static CGRect gBounds;
static UIColor *gClearColor;
static UIColor *gRingColor;
static UIColor *gFillColor;                                  // circular fill when debugRings is OFF (nearly invisible)
static UIColor *gFillColorDebug;                             // circular fill when debugRings is ON (visible)
static UIColor *gFillViewTint;                               // faint non-clear UIView tint (hit-target view background)
static UIColor *gFillViewTintDebug;
static dispatch_source_t gTimer;
static BOOL gTimerStarted;
static BOOL gRingUpdatePending;
static BOOL gRingBroken;
static BOOL gWindowShown;
static NSString *gLastError;
static BOOL gPrefEnabledValid;
static BOOL gLastPrefEnabled;
static uint64_t gWindowSBpid;                               // SpringBoard pid the window references belong to
static uint64_t gAppliedSBpid;                              // SpringBoard pid the state was last applied to
static int gGeomStampMode = -1, gGeomStampRot = -1;
static double gGeomStampNatW, gGeomStampNatH, gGeomStampWinW, gGeomStampWinH;
static BOOL gGeomStampValid;
static NSMutableArray *gRetiredProxies;                     // window objects of a dead SpringBoard process (kept alive, never released into the new process)
static BOOL gScriptOwned;                                  // runtime state owned by a script (primitive API); native prefs are ignored
static NSString *gScriptOwner;                             // script context identifier that owns the primitive state
static BOOL gPrimitiveRecording;                           // recording started through the primitive API (no native clustering)

// orientation state (tweak queue only)
static BOOL gOrientNotifStarted;
static int gDetectRawDevice, gDetectRawUI, gDetectRawScene, gDetectRawActive, gDetectRawFBS;
static int gDetectedRotation;
static int gLastLandscapeRotation = 90;
static BOOL gHaveRotation;
static NSString *gRotationSource = @"none";
static double gLastOrientPoll;

// ---------------- small helpers ----------------
static double tg_clamp(double v, double lo, double hi) {
    if (!isfinite(v)) return lo;
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static BOOL tg_pref_bool(NSString *key, BOOL def) {
    @try {
        id v = prefs_get(kTGTweak, key);
        return [v respondsToSelector:@selector(boolValue)] ? [v boolValue] : def;
    } @catch (id e) { return def; }
}

static double tg_pref_double(NSString *key, double def) {
    @try {
        id v = prefs_get(kTGTweak, key);
        if (![v respondsToSelector:@selector(doubleValue)]) return def;
        double d = [v doubleValue];
        return isfinite(d) ? d : def;
    } @catch (id e) { return def; }
}

static NSString *tg_pref_string(NSString *key, NSString *def) {
    @try {
        id v = prefs_get(kTGTweak, key);
        if ([v isKindOfClass:NSString.class]) return (NSString *)v;
        if ([v isKindOfClass:NSNumber.class]) return [(NSNumber *)v stringValue];
        return def;
    } @catch (id e) { return def; }
}

static void tg_note_hit_failure(void) {
    atomic_fetch_add(&gHitFailures, 1);
    atomic_store(&gHitFailureFlag, 1);
}

// Diagnostics from the filled blocker views/windows. Standard UIKit hit testing blocks touches even when none of
// these twin methods run; these counters only tell how often the custom path was invoked.
static void tg_blocker_count_hit(void) {
    if (pthread_mutex_trylock(&gLock) == 0) {
        if (gState.mode == 1) {
            gState.hitTests += 1.0; gState.hitAbsorb += 1.0;
            gState.blockerHitTests += 1.0;
        }
        pthread_mutex_unlock(&gLock);
    }
}

static void tg_blocker_count_touch(void) {
    if (pthread_mutex_trylock(&gLock) == 0) {
        if (gState.mode == 1) {
            gState.blockedTouches += 1.0;
            gState.blockerTouches += 1.0;
        }
        pthread_mutex_unlock(&gLock);
    }
}

// Recording sources (diagnostics + de-duplication accounting).
enum { TG_SRC_HITTEST = 1, TG_SRC_TOUCHES = 2, TG_SRC_SENDEVENT = 3 };

static const char *tg_source_name(int source) {
    switch (source) {
        case TG_SRC_HITTEST: return "hitTest";
        case TG_SRC_TOUCHES: return "touchesBegan";
        case TG_SRC_SENDEVENT: return "sendEvent";
        default: return "?";
    }
}

// Records a touch point in window coordinates when a recording session is active. Caller holds gLock.
// Returns 1 = appended, 0 = dropped, -1 = duplicate, -2 = not recording. The same physical tap can reach several
// capture sources (window hit test, touchesBegan, SpringBoard's UIApplication sendEvent: observation); points
// within 50 ms and 3 pt of the last recorded point collapse into one. Sets firstTouchLogged on the first append.
static int tg_record_locked(double wx, double wy, int source) {
    if (!gState.recording || gState.mode != 2 || !gPoints) return -2;
    double nx = wx, ny = wy;
    tg_window_to_natural((TGWindowMode)gState.windowMode, gState.rotation, gState.naturalW, gState.naturalH, wx, wy, &nx, &ny);
    if (!tg_point_valid(nx, ny)) { gState.recordDropped += 1.0; return 0; }
    if (gState.geometryKnown && gState.naturalW > 1.0 && gState.naturalH > 1.0) {
        if (nx < -1.0 || ny < -1.0 || nx > gState.naturalW + 1.0 || ny > gState.naturalH + 1.0) {
            gState.recordDropped += 1.0;
            return 0;
        }
        nx = tg_clamp(nx, 0.0, gState.naturalW);
        ny = tg_clamp(ny, 0.0, gState.naturalH);
    }
    double now = CACurrentMediaTime();
    if (gState.lastRecordValid &&
        tg_is_duplicate_point(gState.lastRecordX, gState.lastRecordY, gState.lastRecordAt, now, nx, ny, 0.05, 3.0)) {
        gState.recordDuplicates += 1.0;
        return -1;
    }
    if (gPointCount >= TG_MAX_RECORD_POINTS) { gState.recordDropped += 1.0; return 0; }
    gPoints[gPointCount].x = nx;
    gPoints[gPointCount].y = ny;
    gPointCount++;
    gState.recordTotal += 1.0;
    gState.lastRecordX = nx; gState.lastRecordY = ny; gState.lastRecordAt = now; gState.lastRecordValid = YES;
    if (source == TG_SRC_HITTEST) gState.hitRecorded += 1.0;
    else if (source == TG_SRC_TOUCHES) gState.touchRecorded += 1.0;
    else if (source == TG_SRC_SENDEVENT) gState.sendEventRecorded += 1.0;
    if (!gState.firstTouchLogged) gState.firstTouchLogged = YES;
    return 1;
}

static int tg_hit_test_point(double wx, double wy) {
    int hit = 0;
    int logFirst = 0;
    double logNX = 0, logNY = 0;
    // trylock: if the tweak queue holds the state lock, pass the touch through instead of blocking SpringBoard.
    if (pthread_mutex_trylock(&gLock) != 0) return 0;
    @try {
        int mode = gState.mode;
        if (mode != 2) {                                    // blocking is done by TouchGuardBlockWindow filled views
            pthread_mutex_unlock(&gLock);
            return 0;
        }
        gState.hitTests += 1.0;
        hit = 1;                                            // recording: capture every touch
        if (gState.recording) {
            // Capture at hit-test time as well: UIKit calls this for every new touch even if the root view's
            // touchesBegan callback never runs. Duplicates (window + root hit test) collapse in tg_record_locked.
            BOOL before = gState.firstTouchLogged;
            int r = tg_record_locked(wx, wy, TG_SRC_HITTEST);
            if (r == 1 && !before) { logFirst = 1; logNX = gState.lastRecordX; logNY = gState.lastRecordY; }
        }
        if (hit) gState.hitAbsorb += 1.0; else gState.hitPass += 1.0;
    } @catch (id e) {
        hit = 0;
    }
    pthread_mutex_unlock(&gLock);
    if (logFirst) rl_log(@"[touchguard] first touch recorded: source=hitTest window=(%.1f,%.1f) natural=(%.1f,%.1f)", wx, wy, logNX, logNY);
    return hit;
}

static id tg_root_view_for_hit(void) {
    TouchGuardRootView *root = gRoot;
    if (!root) return nil;
    return (id)root;
}

// Recording: window coordinates -> natural point (bounded, de-duplicated).
static void tg_record_window_point(double wx, double wy, int source) {
    if (pthread_mutex_trylock(&gLock) != 0) return;
    int logFirst = 0;
    double logNX = 0, logNY = 0;
    @try {
        BOOL before = gState.firstTouchLogged;
        int r = tg_record_locked(wx, wy, source);
        if (r == 1 && !before) { logFirst = 1; logNX = gState.lastRecordX; logNY = gState.lastRecordY; }
    } @catch (id e) {
        gState.recordDropped += 1.0;
    }
    pthread_mutex_unlock(&gLock);
    if (logFirst) rl_log(@"[touchguard] first touch recorded: source=%s window=(%.1f,%.1f) natural=(%.1f,%.1f)", tg_source_name(source), wx, wy, logNX, logNY);
}

// Coordinates of a remote UITouch: locationInView:nil (window coordinates), with preciseLocationInView:nil as a
// fallback. The coordinate is in the touch's window; SpringBoard windows share the natural portrait screen
// coordinates.
static CGPoint tg_touch_window_point(UITouch *touch, BOOL *okOut) {
    CGPoint p = CGPointZero;
    BOOL ok = NO;
    @try {
        p = [touch locationInView:nil];
        if (isfinite(p.x) && isfinite(p.y)) ok = YES;
    } @catch (id e) { ok = NO; }
    if (!ok) {
        @try {
            p = [touch preciseLocationInView:nil];
            if (isfinite(p.x) && isfinite(p.y)) ok = YES;
        } @catch (id e) { ok = NO; }
    }
    if (okOut) *okOut = ok;
    return p;
}

// Called from the TouchGuardRootView twin (runs with SpringBoard's main thread parked in the hook). Remote calls
// on the UITouch proxies are routed to that parked thread by the bridge.
static void tg_handle_touches_began(NSSet *touches) {
    BOOL rec = NO;
    if (pthread_mutex_trylock(&gLock) == 0) {
        rec = gState.recording && gState.mode == 2 && gPoints != NULL;
        if (!rec) gState.blockedTouches += 1.0;             // touches swallowed inside a blocking square
        else gState.touchCallbacks += 1.0;
        pthread_mutex_unlock(&gLock);
    } else {
        return;                                             // state lock busy: the touch is still swallowed by the root view
    }
    if (!rec) return;
    if (![touches isKindOfClass:NSSet.class] && ![touches isKindOfClass:NSArray.class]) return;
    long ntouch = (long)touches.count;
    if (ntouch <= 0) return;
    for (id obj in touches) {
        @try {
            UITouch *t = (UITouch *)obj;
            BOOL ok = NO;
            CGPoint p = tg_touch_window_point(t, &ok);
            if (!ok) {
                BOOL firstBad = NO;
                pthread_mutex_lock(&gLock);
                gState.recordDropped += 1.0;
                if (!gState.firstTouchErrorLogged) { gState.firstTouchErrorLogged = YES; firstBad = YES; }
                pthread_mutex_unlock(&gLock);
                if (firstBad) rl_log(@"[touchguard] touch coordinate unavailable (locationInView/preciseLocationInView failed)");
                continue;
            }
            tg_record_window_point(p.x, p.y, TG_SRC_TOUCHES);
        } @catch (id e) {
            pthread_mutex_lock(&gLock); gState.recordDropped += 1.0; pthread_mutex_unlock(&gLock);
            break;
        }
    }
}

// SpringBoard's own touch events (UIApplication sendEvent: hook). While a recording session is active, every
// touch event delivered to SpringBoard is inspected for UITouchPhaseBegan touches and swallowed (capture-all),
// so recording no longer depends on TouchGuardWindow's hitTest/touchesBegan callbacks alone. The hook is installed
// lazily on the first recording and bypassed (original IMP restored) whenever no recording is running.
static void tg_capture_event_touches(UIEvent *event) {
    if (!event) return;
    NSSet *all = nil;
    @try { all = [event allTouches]; } @catch (id e) { all = nil; }
    if (!all) {
        pthread_mutex_lock(&gLock); gState.recordDropped += 1.0; pthread_mutex_unlock(&gLock);
        return;
    }
    NSArray *list = nil;
    if ([all isKindOfClass:NSSet.class]) list = [(NSSet *)all allObjects];
    else if ([all isKindOfClass:NSArray.class]) list = (NSArray *)all;
    if (!list) {
        pthread_mutex_lock(&gLock); gState.recordDropped += 1.0; pthread_mutex_unlock(&gLock);
        return;
    }
    for (id obj in list) {
        @try {
            UITouch *t = (UITouch *)obj;
            NSInteger phase = (NSInteger)[t phase];
            if (phase != 0) continue;                       // UITouchPhaseBegan only (taps; moves/ends are not recorded)
            BOOL ok = NO;
            CGPoint p = tg_touch_window_point(t, &ok);
            if (!ok) {
                pthread_mutex_lock(&gLock); gState.recordDropped += 1.0; pthread_mutex_unlock(&gLock);
                continue;
            }
            tg_record_window_point(p.x, p.y, TG_SRC_SENDEVENT);
        } @catch (id e) { break; }
    }
}

static void tg_send_event_hook(id self, SEL _cmd, UIEvent *event) {
    if (atomic_load(&gSendEventActive)) {
        NSInteger type = -1;
        @try { if (event) type = (NSInteger)[event type]; } @catch (id e) { type = -1; }
        if (type == 0) {                                    // UIEventTypeTouches
            pthread_mutex_lock(&gLock); gState.sendEventEvents += 1.0; pthread_mutex_unlock(&gLock);
            @try { tg_capture_event_touches(event); } @catch (id e) {
                pthread_mutex_lock(&gLock); gState.recordDropped += 1.0; pthread_mutex_unlock(&gLock);
            }
            return;                                         // recording: swallow the touch event (capture-all)
        }
    }
    if (gSendEventOrigFn) gSendEventOrigFn(self, _cmd, event);
}

// Enable/disable the sendEvent: observation hook (tweak queue). Installed lazily once; when inactive the
// original IMP is put back in SpringBoard so events pay no hook cost outside recording.
static void tg_send_event_reset(void) {
    atomic_store(&gSendEventActive, 0);
    gSendEventInstalled = NO;
    gSendEventConfirmed = NO;
    gSendEventAppClass = 0; gSendEventSelRemote = 0; gSendEventOrigIMP = 0; gSendEventHookIMP = 0;
    gSendEventOrigFn = NULL;
}

static void tg_send_event_set_active(BOOL active) {
    if (!gInstalled) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (!active && gSendEventInstalled) tg_send_event_reset();
        return;
    }
    @try {
        if (active) {
            if (!gSendEventInstalled) {
                Class appClsLocal = NSClassFromString(@"UIApplication");
                uint64_t appCls = rl_class("UIApplication"), sel = rl_sel("sendEvent:");
                if (!appClsLocal || !appCls || !sel) {
                    rl_log(@"[touchguard] sendEvent hook unavailable (UIApplication/sendEvent: not found)");
                    return;
                }
                gSendEventAppClass = appCls;
                gSendEventSelRemote = sel;
                uint64_t m = rl_c("class_getInstanceMethod", 2, appCls, sel);
                if (m) gSendEventOrigIMP = rl_c("method_getImplementation", 1, m);
                if (!gSendEventOrigIMP) {
                    rl_log(@"[touchguard] sendEvent hook unavailable (no original IMP)");
                    return;
                }
                IMP origStub = NULL;
                MSHookMessageEx(appClsLocal, @selector(sendEvent:), (IMP)tg_send_event_hook, &origStub);
                if (!origStub) {
                    rl_log(@"[touchguard] sendEvent hook install failed (MSHookMessageEx returned no original)");
                    return;
                }
                gSendEventOrigFn = (void (*)(id, SEL, UIEvent *))origStub;
                uint64_t m2 = rl_c("class_getInstanceMethod", 2, appCls, sel);
                gSendEventHookIMP = m2 ? rl_c("method_getImplementation", 1, m2) : 0;
                if (!gSendEventHookIMP || gSendEventHookIMP == gSendEventOrigIMP) {
                    // MSHookMessageEx gives an original trampoline even when install() skipped the hook (bad type
                    // layout, dead-man setup failure, ...): the method IMP is unchanged in that case. Do not claim
                    // the hook is active; hitTest / touchesBegan capture still works as the fallback.
                    gLastError = @"sendEvent hook install did not replace the method IMP (see [HOOK] log)";
                    rl_log(@"[touchguard] sendEvent hook install failed: method IMP unchanged (orig=0x%llx cur=0x%llx) - see [HOOK] log",
                          (unsigned long long)gSendEventOrigIMP, (unsigned long long)gSendEventHookIMP);
                    gSendEventHookIMP = 0;
                    return;
                }
                gSendEventInstalled = YES;
                rl_log(@"[touchguard] SpringBoard UIApplication sendEvent: observation hook installed (orig=0x%llx gate=0x%llx)",
                      (unsigned long long)gSendEventOrigIMP, (unsigned long long)gSendEventHookIMP);
            }
            if (!gSendEventInstalled) return;
            atomic_store(&gSendEventActive, 1);
            uint64_t target = gSendEventHookIMP;
            uint64_t prev = rl_c("class_replaceMethod", 4, gSendEventAppClass, gSendEventSelRemote, target, rl_cstr("v24@0:8@16"));
            uint64_t m3 = rl_c("class_getInstanceMethod", 2, gSendEventAppClass, gSendEventSelRemote);
            uint64_t cur = m3 ? rl_c("method_getImplementation", 1, m3) : 0;
            gSendEventConfirmed = (cur == target) ? YES : NO;
            if (!gSendEventConfirmed) {
                atomic_store(&gSendEventActive, 0);
                gLastError = @"sendEvent hook could not be enabled (class_replaceMethod verification failed)";
                rl_log(@"[touchguard] sendEvent hook enable failed: prev=0x%llx cur=0x%llx target=0x%llx",
                      (unsigned long long)prev, (unsigned long long)cur, (unsigned long long)target);
            } else {
                rl_log(@"[touchguard] sendEvent observation enabled for recording (events are swallowed until stop)");
            }
        } else {
            if (!gSendEventInstalled) { atomic_store(&gSendEventActive, 0); return; }
            atomic_store(&gSendEventActive, 0);
            uint64_t prev = rl_c("class_replaceMethod", 4, gSendEventAppClass, gSendEventSelRemote, gSendEventOrigIMP, rl_cstr("v24@0:8@16"));
            uint64_t m = rl_c("class_getInstanceMethod", 2, gSendEventAppClass, gSendEventSelRemote);
            uint64_t cur = m ? rl_c("method_getImplementation", 1, m) : 0;
            gSendEventConfirmed = (cur == gSendEventOrigIMP) ? YES : NO;
            if (!gSendEventConfirmed) rl_log(@"[touchguard] sendEvent hook disable verification failed: prev=0x%llx cur=0x%llx orig=0x%llx",
                                             (unsigned long long)prev, (unsigned long long)cur, (unsigned long long)gSendEventOrigIMP);
            else rl_log(@"[touchguard] sendEvent observation disabled (original IMP restored)");
        }
    } @catch (id e) {
        atomic_store(&gSendEventActive, 0);
        gLastError = [NSString stringWithFormat:@"sendEvent hook: %@", e];
        rl_log(@"[touchguard] sendEvent hook error: %@", e);
    }
}

// ---------------- JSON persistence helpers ----------------
static int tg_parse_circles(NSString *json, TGCircle *out, int max, double natW, double natH, BOOL haveGeom) {
    if (!out || max <= 0) return 0;
    if (![json isKindOfClass:NSString.class] || json.length == 0) return 0;
    NSData *data = [json dataUsingEncoding:NSUTF8StringEncoding];
    if (!data) return 0;
    id root = nil;
    @try { root = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL]; } @catch (id e) { root = nil; }
    if (![root isKindOfClass:NSArray.class]) return 0;
    int n = 0;
    for (id item in (NSArray *)root) {
        if (n >= max) break;
        if (![item isKindOfClass:NSDictionary.class]) continue;
        NSDictionary *d = (NSDictionary *)item;
        id vx = d[@"x"], vy = d[@"y"], vr = d[@"r"];
        if (![vx isKindOfClass:NSNumber.class] || ![vy isKindOfClass:NSNumber.class]) continue;
        if (![vr isKindOfClass:NSNumber.class]) vr = @(24.0);   // tolerate circles saved without r
        double x = [vx doubleValue], y = [vy doubleValue], r = [vr doubleValue];
        if (!tg_point_valid(x, y) || !isfinite(r)) continue;
        TGCircle c = { x, y, r };
        if (haveGeom && natW > 1.0 && natH > 1.0) tg_validate_circle(&c, natW, natH);
        else tg_validate_circle(&c, 0.0, 0.0);
        out[n++] = c;
    }
    return n;
}

static NSString *tg_circles_json(const TGCircle *circles, int count) {
    NSMutableArray *arr = [NSMutableArray array];
    for (int i = 0; i < count && i < TG_MAX_CIRCLES; i++) {
        double x = round(circles[i].x * 10.0) / 10.0, y = round(circles[i].y * 10.0) / 10.0, r = round(circles[i].r * 10.0) / 10.0;
        [arr addObject:@{@"x": @(x), @"y": @(y), @"r": @(r)}];
    }
    NSData *d = [NSJSONSerialization dataWithJSONObject:arr options:0 error:NULL];
    if (!d) return @"[]";
    NSString *s = [[NSString alloc] initWithData:d encoding:NSUTF8StringEncoding];
    return s ?: @"[]";
}

static NSString *tg_detect_json(const TGCluster *clusters, const int *added, const int *exists, int count, double at, int points, int totalAdded) {
    NSMutableArray *arr = [NSMutableArray array];
    for (int i = 0; i < count && i < TG_MAX_CLUSTERS; i++) {
        double x = round(clusters[i].x * 10.0) / 10.0, y = round(clusters[i].y * 10.0) / 10.0, r = round(clusters[i].r * 10.0) / 10.0, sp = round(clusters[i].spread * 10.0) / 10.0;
        [arr addObject:@{@"x": @(x), @"y": @(y), @"r": @(r), @"count": @(clusters[i].count), @"spread": @(sp),
                         @"added": @(added && added[i] ? YES : NO), @"exists": @(exists && exists[i] ? YES : NO)}];
    }
    NSDictionary *root = @{@"at": @(at), @"points": @(points), @"added": @(totalAdded), @"clusters": arr};
    NSData *d = [NSJSONSerialization dataWithJSONObject:root options:0 error:NULL];
    if (!d) return @"";
    NSString *s = [[NSString alloc] initWithData:d encoding:NSUTF8StringEncoding];
    return s ?: @"";
}

static int tg_parse_detect(NSString *json, TGCluster *clusters, int *added, int *exists, int max,
                           int *countOut, double *atOut, int *pointsOut, int *totalAddedOut) {
    if (countOut) *countOut = 0;
    if (atOut) *atOut = 0;
    if (pointsOut) *pointsOut = 0;
    if (totalAddedOut) *totalAddedOut = 0;
    if (!clusters || !added || !exists || max <= 0) return 0;
    if (![json isKindOfClass:NSString.class] || json.length == 0) return 0;
    NSData *data = [json dataUsingEncoding:NSUTF8StringEncoding];
    if (!data) return 0;
    id root = nil;
    @try { root = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL]; } @catch (id e) { root = nil; }
    if (![root isKindOfClass:NSDictionary.class]) return 0;
    NSDictionary *d = (NSDictionary *)root;
    NSArray *list = [d[@"clusters"] isKindOfClass:NSArray.class] ? d[@"clusters"] : nil;
    int n = 0;
    for (id item in list) {
        if (n >= max) break;
        if (![item isKindOfClass:NSDictionary.class]) continue;
        NSDictionary *c = (NSDictionary *)item;
        id vx = c[@"x"], vy = c[@"y"], vr = c[@"r"], vc = c[@"count"], vs = c[@"spread"];
        if (![vx isKindOfClass:NSNumber.class] || ![vy isKindOfClass:NSNumber.class]) continue;
        double x = [vx doubleValue], y = [vy doubleValue];
        double r = [vr isKindOfClass:NSNumber.class] ? [vr doubleValue] : 24.0;
        double sp = [vs isKindOfClass:NSNumber.class] ? [vs doubleValue] : 0.0;
        int cnt = [vc isKindOfClass:NSNumber.class] ? [vc intValue] : 0;
        if (!tg_point_valid(x, y)) continue;
        clusters[n].x = x; clusters[n].y = y; clusters[n].r = isfinite(r) ? r : 24.0;
        clusters[n].spread = isfinite(sp) ? sp : 0.0; clusters[n].count = cnt;
        added[n] = [c[@"added"] respondsToSelector:@selector(boolValue)] ? [c[@"added"] boolValue] : NO;
        exists[n] = [c[@"exists"] respondsToSelector:@selector(boolValue)] ? [c[@"exists"] boolValue] : NO;
        n++;
    }
    if (atOut) *atOut = [d[@"at"] isKindOfClass:NSNumber.class] ? [d[@"at"] doubleValue] : 0;
    if (pointsOut) *pointsOut = [d[@"points"] isKindOfClass:NSNumber.class] ? [d[@"points"] intValue] : 0;
    if (totalAddedOut) *totalAddedOut = [d[@"added"] isKindOfClass:NSNumber.class] ? [d[@"added"] intValue] : 0;
    if (countOut) *countOut = n;
    return n;
}

// ---------------- SpringBoard window scene / orientation ----------------
static UIWindowScene *tg_active_scene(void) {
    @try {
        UIApplication *app = [UIApplication sharedApplication];
        if ([app respondsToSelector:NSSelectorFromString(@"windowSceneManager")]) {
            id manager = [(id)app performSelector:NSSelectorFromString(@"windowSceneManager")];
            for (NSString *name in @[@"activeDisplayWindowScene", @"embeddedDisplayWindowScene"]) {
                SEL sel = NSSelectorFromString(name);
                if (manager && [manager respondsToSelector:sel]) {
                    id sc = [(id)manager performSelector:sel];
                    if ([sc isKindOfClass:[UIWindowScene class]]) return (UIWindowScene *)sc;
                }
            }
        }
        Class sbScene = NSClassFromString(@"SBWindowScene");
        UIWindowScene *best = nil;
        NSInteger bestScore = -1;
        for (UIScene *s in app.connectedScenes) {
            if (![s isKindOfClass:[UIWindowScene class]]) continue;
            NSInteger score = (sbScene && [s isKindOfClass:sbScene] ? 2 : 0) + (s.activationState == UISceneActivationStateForegroundActive ? 1 : 0);
            if (score > bestScore) { bestScore = score; best = (UIWindowScene *)s; }
        }
        return best;
    } @catch (id e) { return nil; }
}

static int tg_map_orientation(int o) {
    switch (o) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}

static int tg_detect_rotation(BOOL force) {
    double now = CACurrentMediaTime();
    if (!force && gHaveRotation && (now - gLastOrientPoll) < 0.25) return gDetectedRotation;
    gLastOrientPoll = now;
    if (!gOrientNotifStarted) {
        gOrientNotifStarted = YES;
        @try { [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications]; } @catch (id e) {}
    }
    int dev = 0, sb = 0, scene = 0, active = 0, fbs = 0;
    @try { dev = (int)[UIDevice currentDevice].orientation; } @catch (id e) { dev = 0; }
    @try { sb = (int)[UIApplication sharedApplication].statusBarOrientation; } @catch (id e) { sb = 0; }
    @try {
        UIApplication *app = [UIApplication sharedApplication];
        if (app && [app respondsToSelector:@selector(activeInterfaceOrientation)]) active = (int)[app activeInterfaceOrientation];
    } @catch (id e) { active = 0; }
    @try {
        Class fbsClass = NSClassFromString(@"FBSOrientationObserver");
        if (fbsClass) {
            FBSOrientationObserver *obs = [[fbsClass alloc] init];
            if (obs && [obs respondsToSelector:@selector(activeInterfaceOrientation)]) fbs = (int)[obs activeInterfaceOrientation];
        }
    } @catch (id e) { fbs = 0; }
    @try { UIWindowScene *sc = tg_active_scene(); if (sc) scene = (int)sc.interfaceOrientation; } @catch (id e) { scene = 0; }
    gDetectRawDevice = dev; gDetectRawUI = sb; gDetectRawScene = scene; gDetectRawActive = active; gDetectRawFBS = fbs;
    int r = tg_map_orientation(active); gRotationSource = @"active";
    if (r < 0) { r = tg_map_orientation(dev); gRotationSource = @"device"; }
    if (r < 0) { r = tg_map_orientation(fbs); gRotationSource = @"fbs"; }
    if (r < 0) { r = tg_map_orientation(scene); gRotationSource = @"scene"; }
    if (r < 0 && gHaveRotation) { r = gDetectedRotation; gRotationSource = @"last"; }
    if (r < 0) { r = 0; gRotationSource = @"none"; }
    gDetectedRotation = r; gHaveRotation = YES;
    if (r == 90 || r == 270) gLastLandscapeRotation = r;
    return r;
}

// Re-read the natural screen size, the window bounds and the orientation; update the hit snapshot. Returns
// 1 when the geometry changed (rings need a refresh), 0 when unchanged, -1 when the bridge is not ready.
static int tg_refresh_geometry(void) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return -1;
    double natW = 0, natH = 0, winW = 0, winH = 0;
    @try {
        CGRect sb = [UIScreen mainScreen].bounds;
        if (sb.size.width > 1.0 && sb.size.height > 1.0) {
            double w = sb.size.width, h = sb.size.height;
            natW = w < h ? w : h;                           // natural portrait: shorter side is the width
            natH = w < h ? h : w;
        }
    } @catch (id e) {}
    if (natW <= 1.0 || natH <= 1.0) {
        double curW = 0, curH = 0;
        pthread_mutex_lock(&gLock);
        if (gState.geometryKnown) { curW = gState.naturalW; curH = gState.naturalH; }
        pthread_mutex_unlock(&gLock);
        if (curW > 1.0 && curH > 1.0) { natW = curW; natH = curH; }
        else { natW = 402.0; natH = 874.0; }
    }
    BOOL haveWin = NO;
    if (gWin) {
        @try {
            CGRect wb = gWin.bounds;
            if (wb.size.width > 1.0 && wb.size.height > 1.0) {
                winW = wb.size.width; winH = wb.size.height; haveWin = YES; gBounds = wb;
            }
        } @catch (id e) {}
    }
    TGWindowMode mode = haveWin ? tg_window_mode(winW, winH, natW, natH) : TGWindowModeNatural;
    int rot = tg_detect_rotation(NO);
    int effRot = rot;
    if (mode == TGWindowModeRotated && rot != 90 && rot != 270) effRot = gLastLandscapeRotation;
    BOOL changed = NO;
    pthread_mutex_lock(&gLock);
    if (!gState.geometryKnown || gState.windowMode != (int)mode || gState.rotation != effRot ||
        fabs(gState.naturalW - natW) > 0.5 || fabs(gState.naturalH - natH) > 0.5 ||
        fabs(gState.windowW - (haveWin ? winW : 0.0)) > 0.5 || fabs(gState.windowH - (haveWin ? winH : 0.0)) > 0.5) {
        changed = YES;
    }
    gState.geometryKnown = YES;
    gState.naturalW = natW; gState.naturalH = natH;
    gState.windowMode = (int)mode; gState.rotation = effRot;
    gState.windowW = haveWin ? winW : 0.0; gState.windowH = haveWin ? winH : 0.0;
    pthread_mutex_unlock(&gLock);
    if (!gGeomStampValid || gGeomStampMode != (int)mode || gGeomStampRot != effRot ||
        fabs(gGeomStampNatW - natW) > 0.5 || fabs(gGeomStampNatH - natH) > 0.5 ||
        fabs(gGeomStampWinW - (haveWin ? winW : 0.0)) > 0.5 || fabs(gGeomStampWinH - (haveWin ? winH : 0.0)) > 0.5) {
        gGeomStampValid = YES; gGeomStampMode = (int)mode; gGeomStampRot = effRot;
        gGeomStampNatW = natW; gGeomStampNatH = natH; gGeomStampWinW = haveWin ? winW : 0.0; gGeomStampWinH = haveWin ? winH : 0.0;
        changed = YES;
    }
    return changed ? 1 : 0;
}

// ---------------- window / rings (tweak queue only) ----------------
static void tg_stop_timer(void);
static void tg_enter_failsafe(NSString *reason);
static void tg_retire_window_objects(void);

static BOOL tg_window_ensure(void) {
    if (gWin && gRoot) return YES;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        gLastError = @"not injected";
        return NO;
    }
    @try {
        UIWindowScene *scene = tg_active_scene();
        TouchGuardWindow *window = nil;
        if (scene) {
            @try { window = [[TouchGuardWindow alloc] initWithWindowScene:scene]; } @catch (id e) { window = nil; }
        }
        if (!window) {
            @try { window = [[TouchGuardWindow alloc] initWithFrame:[UIScreen mainScreen].bounds]; } @catch (id e) { window = nil; }
        }
        if (!window) {
            gLastError = @"TouchGuard window could not be created";
            return NO;
        }
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + kTGWindowLevelOffset;
        window.userInteractionEnabled = NO;
        window.hidden = YES;
        TouchGuardRootView *root = [[TouchGuardRootView alloc] initWithFrame:window.bounds];
        if (!root) {
            gLastError = @"TouchGuard root view could not be created";
            @try { window.hidden = YES; } @catch (id e) {}
            return NO;
        }
        root.backgroundColor = [UIColor clearColor];
        root.opaque = NO;
        root.userInteractionEnabled = NO;
        root.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [window addSubview:root];
        UILabel *badge = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 320, 32)];
        badge.backgroundColor = [UIColor colorWithRed:0.07 green:0.07 blue:0.09 alpha:0.80];
        badge.textColor = [UIColor whiteColor];
        badge.font = [UIFont boldSystemFontOfSize:13.0];
        badge.textAlignment = NSTextAlignmentCenter;
        badge.numberOfLines = 1;
        badge.adjustsFontSizeToFitWidth = YES;
        badge.minimumScaleFactor = 0.6;
        badge.layer.cornerRadius = 16.0;
        badge.layer.masksToBounds = YES;
        badge.layer.zPosition = 1000.0;
        badge.userInteractionEnabled = NO;
        badge.hidden = YES;
        badge.text = @"● レコーディング中";
        [root addSubview:badge];
        gWin = window;
        gRoot = root;
        gRecordBadge = badge;
        gBounds = window.bounds;
        gClearColor = [UIColor clearColor];
        gRingColor = [UIColor colorWithRed:0.10 green:0.95 blue:0.55 alpha:0.95];
        gFillColor = [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.02];        // nearly invisible fill
        gFillColorDebug = [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.24];   // visible fill with debugRings
        gFillViewTint = [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.01];     // faint non-clear hit view
        gFillViewTintDebug = [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.05];
        gRingLayers = [NSMutableArray array];
        gBlockWindows = [NSMutableArray array];
        gBlockFills = [NSMutableArray array];
        gBlockLayers = [NSMutableArray array];
        gBlockerShownCount = 0;
        gRingBroken = NO;
        gRingUpdatePending = NO;
        gWindowShown = NO;
        gWindowSBpid = g_inj_sbpid;
        gGeomStampValid = NO;
        int ch = tg_refresh_geometry();
        rl_log(@"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d blockerClass=TouchGuardBlockWindow fillClass=TouchGuardFillView level=%.0f",
              UIWindowLevelAlert + kTGWindowLevelOffset, (double)gBounds.size.width, (double)gBounds.size.height, ch,
              UIWindowLevelAlert + kTGWindowLevelOffset);
        return YES;
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"window: %@", e];
        gWin = nil; gRoot = nil; gRecordBadge = nil; gRingLayers = nil; gBlockWindows = nil; gBlockFills = nil; gBlockLayers = nil;
        gBlockerShownCount = 0; gWindowShown = NO;
        return NO;
    }
}

// Reconcile the per-square filled blocker windows with the current state (tweak queue only).
// Blocking mode 1: one small TouchGuardBlockWindow per blocking square (frame = [x-r,x+r] x [y-r,y+r], exactly
// the absorption square, level Alert + 12) containing a full-bounds TouchGuardFillView and a square CAShapeLayer
// fill. The small window's frame itself is the displayed square and the hit target, so standard UIKit hit testing
// blocks touches inside it even when the twin hitTest override never runs. Off / failsafe / recording / zero
// squares: every blocker window is hidden (pass-through); recording uses TouchGuardWindow's capture-all + hook.
static void tg_update_blockers_now(void) {
    if (!gWin || !gRoot || g_rl_ready == 0 || g_inj_ready == 0) return;
    TGCircle circles[TG_MAX_CIRCLES];
    int n = 0, mode = 0, wmode = 0, rot = 0;
    BOOL debug = NO, failsafe = NO;
    double natW = 0, natH = 0;
    pthread_mutex_lock(&gLock);
    n = gState.circleCount; if (n < 0) n = 0; if (n > TG_MAX_CIRCLES) n = TG_MAX_CIRCLES;
    if (n > 0) memcpy(circles, gState.circles, sizeof(TGCircle) * (size_t)n);
    mode = gState.mode; debug = gState.debugRings; failsafe = gState.failsafe;
    wmode = gState.windowMode; rot = gState.rotation; natW = gState.naturalW; natH = gState.naturalH;
    pthread_mutex_unlock(&gLock);
    if (!gBlockWindows) gBlockWindows = [NSMutableArray array];
    if (!gBlockFills) gBlockFills = [NSMutableArray array];
    if (!gBlockLayers) gBlockLayers = [NSMutableArray array];
    BOOL active = (mode == 1 && n > 0 && !failsafe && gWindowShown);
    if (!active) {
        for (NSUInteger i = 0; i < gBlockWindows.count; i++) {
            @try {
                TouchGuardBlockWindow *w = gBlockWindows[i];
                w.userInteractionEnabled = NO;
                if (!w.hidden) w.hidden = YES;
            } @catch (id e) {}
        }
        gBlockerShownCount = 0;
        return;
    }
    int shown = 0;
    BOOL txBegan = NO;
    @try {
        while ((int)gBlockWindows.count < n) {
            UIWindowScene *scene = tg_active_scene();
            TouchGuardBlockWindow *w = nil;
            if (scene) { @try { w = [[TouchGuardBlockWindow alloc] initWithWindowScene:scene]; } @catch (id e) { w = nil; } }
            if (!w) { @try { w = [[TouchGuardBlockWindow alloc] initWithFrame:CGRectMake(0, 0, 100, 100)]; } @catch (id e) { w = nil; } }
            if (!w) [NSException raise:@"TouchGuardBlocker" format:@"blocker window could not be created"];
            w.backgroundColor = [UIColor clearColor];
            w.opaque = NO;
            w.windowLevel = UIWindowLevelAlert + kTGWindowLevelOffset;
            w.userInteractionEnabled = NO;
            w.hidden = YES;
            TouchGuardFillView *fill = [[TouchGuardFillView alloc] initWithFrame:CGRectMake(0, 0, 100, 100)];
            if (!fill) [NSException raise:@"TouchGuardBlocker" format:@"fill view could not be created"];
            fill.backgroundColor = gFillViewTint ?: [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.01];
            fill.opaque = NO;
            fill.userInteractionEnabled = YES;
            fill.alpha = 1.0;
            fill.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            [w addSubview:fill];
            CAShapeLayer *layer = [CAShapeLayer layer];
            layer.fillColor = (gFillColor ?: [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.02]).CGColor;
            [fill.layer addSublayer:layer];
            [gBlockWindows addObject:w];
            [gBlockFills addObject:fill];
            [gBlockLayers addObject:layer];
        }
        [CATransaction begin]; [CATransaction setDisableActions:YES]; txBegan = YES;
        for (int i = 0; i < n; i++) {
            TouchGuardBlockWindow *w = gBlockWindows[(NSUInteger)i];
            TouchGuardFillView *fill = gBlockFills[(NSUInteger)i];
            CAShapeLayer *layer = gBlockLayers[(NSUInteger)i];
            TGBlockerRect br;
            if (!tg_blocker_rect(&circles[i], wmode, rot, natW, natH, &br)) {
                w.userInteractionEnabled = NO;
                if (!w.hidden) w.hidden = YES;
                continue;
            }
            w.windowLevel = UIWindowLevelAlert + kTGWindowLevelOffset;
            w.frame = CGRectMake(br.frameX, br.frameY, br.frameW, br.frameH);
            fill.frame = CGRectMake(0, 0, br.frameW, br.frameH);
            fill.backgroundColor = debug ? (gFillViewTintDebug ?: gFillViewTint) : gFillViewTint;
            fill.userInteractionEnabled = YES;
            fill.alpha = 1.0;
            fill.hidden = NO;
            layer.frame = CGRectMake(0, 0, br.frameW, br.frameH);
            layer.masksToBounds = YES;                      // keep the 2pt debug stroke inside the absorption square
            UIBezierPath *path = [UIBezierPath bezierPathWithRect:CGRectMake(br.centerX - br.halfSize, br.centerY - br.halfSize, 2.0 * br.halfSize, 2.0 * br.halfSize)];
            layer.path = path.CGPath;
            UIColor *fillCol = debug ? (gFillColorDebug ?: gFillColor) : (gFillColor ?: [UIColor colorWithRed:1.0 green:0.18 blue:0.18 alpha:0.02]);
            layer.fillColor = fillCol.CGColor;
            layer.strokeColor = (debug ? gRingColor.CGColor : gClearColor.CGColor);
            layer.lineWidth = debug ? 2.0 : 0.0;
            layer.hidden = NO;
            w.userInteractionEnabled = YES;
            if (w.hidden) w.hidden = NO;
            shown++;
        }
        for (NSUInteger i = (NSUInteger)n; i < gBlockWindows.count; i++) {
            TouchGuardBlockWindow *w = gBlockWindows[i];
            w.userInteractionEnabled = NO;
            if (!w.hidden) w.hidden = YES;
        }
        [CATransaction commit];
        txBegan = NO;
        @try { [CATransaction flush]; } @catch (id e2) {}
    } @catch (id e) {
        if (txBegan) @try { [CATransaction commit]; } @catch (id e2) {}
        gLastError = [NSString stringWithFormat:@"filled blockers: %@", e];
        rl_log(@"[touchguard] filled blocker setup failed -> pass-through: %@", e);
        for (NSUInteger i = 0; i < gBlockWindows.count; i++) {
            @try {
                TouchGuardBlockWindow *w = gBlockWindows[i];
                w.userInteractionEnabled = NO;
                if (!w.hidden) w.hidden = YES;
            } @catch (id e3) {}
        }
        shown = 0;
    }
    gBlockerShownCount = shown;
}

// Recording HUD: a single non-interactive label inside the (already capture-all) recording window. It only
// tells the user that recording is active and how many seconds remain; it never receives touches or changes
// the capture/pass-through behaviour. Hidden whenever the window is hidden, not recording, or in failsafe.
static void tg_sync_record_badge(void) {
    if (!gWin || !gRoot || !gRecordBadge) return;
    BOOL rec = NO, failsafe = NO, shown = NO;
    double deadline = 0.0;
    pthread_mutex_lock(&gLock);
    rec = gState.recording && gState.mode == 2;
    deadline = gState.recordDeadline;
    failsafe = gState.failsafe;
    pthread_mutex_unlock(&gLock);
    shown = gWindowShown;
    @try {
        if (!rec || failsafe || !shown) {
            if (!gRecordBadge.hidden) gRecordBadge.hidden = YES;
            return;
        }
        int remain = (int)ceil(deadline - CACurrentMediaTime());
        if (remain < 0) remain = 0;
        gRecordBadge.text = [NSString stringWithFormat:@"● レコーディング中 残り %d 秒（画面タップは記録されます）", remain];
        CGRect rb = gRoot.bounds;
        if (rb.size.width <= 1.0 || rb.size.height <= 1.0) rb = gBounds;
        double w = fmin(fmax(rb.size.width - 24.0, 200.0), 420.0);
        double top = 28.0;
        @try { if (gRoot.safeAreaInsets.top > 0.0) top = gRoot.safeAreaInsets.top + 6.0; } @catch (id eSA) {}
        gRecordBadge.frame = CGRectMake((rb.size.width - w) / 2.0, top, w, 32.0);
        gRecordBadge.hidden = NO;
    } @catch (id e) {}
}

static void tg_window_show(BOOL visible) {
    if (!gWin || !gRoot) return;
    @try {
        if (visible) {
            int mode = 0;
            pthread_mutex_lock(&gLock); mode = gState.mode; pthread_mutex_unlock(&gLock);
            BOOL interactive = (mode == 2);                 // only recording captures touches on the full-screen window
            gWin.userInteractionEnabled = interactive;
            gRoot.userInteractionEnabled = interactive;
            if (!gWindowShown) {
                gWin.hidden = NO;
                gWindowShown = YES;
                rl_log(@"[touchguard] window shown: class=TouchGuardWindow level=%.0f passive=%d (filled blockers level=%.0f)",
                      UIWindowLevelAlert + kTGWindowLevelOffset, interactive ? 0 : 1, UIWindowLevelAlert + kTGWindowLevelOffset);
            }
        } else {
            if (gWindowShown) {
                gWin.hidden = YES;
                gWindowShown = NO;
                rl_log(@"[touchguard] window hidden (complete pass-through)");
            }
            gWin.userInteractionEnabled = NO;
            gRoot.userInteractionEnabled = NO;
        }
        @try { tg_update_blockers_now(); } @catch (id eb) {
            gLastError = [NSString stringWithFormat:@"blockers: %@", eb];
            rl_log(@"[touchguard] blocker update exception: %@", eb);
        }
        tg_sync_record_badge();
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"window show/hide: %@", e];
        gWindowShown = NO;
        @try { if (gRecordBadge) gRecordBadge.hidden = YES; } @catch (id e2) {}
    }
}

static void tg_update_rings_now(void) {
    gRingUpdatePending = NO;
    if (!gRoot) return;
    @try { tg_update_blockers_now(); } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"blockers: %@", e];
        rl_log(@"[touchguard] blocker update exception: %@", e);
    }
    TGCircle circles[TG_MAX_CIRCLES];
    int n = 0, mode = 0, wmode = 0, rot = 0;
    BOOL debug = NO;
    double natW = 0, natH = 0, winW = 0, winH = 0;
    pthread_mutex_lock(&gLock);
    n = gState.circleCount; if (n > TG_MAX_CIRCLES) n = TG_MAX_CIRCLES;
    if (n > 0) memcpy(circles, gState.circles, sizeof(TGCircle) * (size_t)n);
    debug = gState.debugRings; mode = gState.mode; wmode = gState.windowMode; rot = gState.rotation;
    natW = gState.naturalW; natH = gState.naturalH; winW = gState.windowW; winH = gState.windowH;
    pthread_mutex_unlock(&gLock);
    if (!gRingLayers) gRingLayers = [NSMutableArray array];
    if (!gWindowShown || !debug || n == 0 || gRingBroken || mode == 0) {
        @try {
            [CATransaction begin]; [CATransaction setDisableActions:YES];
            for (id l in gRingLayers) ((CAShapeLayer *)l).hidden = YES;
            [CATransaction commit];
        } @catch (id e) {}
        return;
    }
    @try {
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        double fw = winW > 1.0 ? winW : gBounds.size.width, fh = winH > 1.0 ? winH : gBounds.size.height;
        CGRect fr = CGRectMake(0, 0, fw, fh);
        NSUInteger used = 0;
        for (int i = 0; i < n; i++) {
            double wx = circles[i].x, wy = circles[i].y;
            if (wmode == (int)TGWindowModeRotated) tg_natural_to_logical(rot, natW, natH, circles[i].x, circles[i].y, &wx, &wy);
            double r = circles[i].r;
            CAShapeLayer *layer = nil;
            if (used < gRingLayers.count) {
                layer = (CAShapeLayer *)gRingLayers[used];
            } else {
                layer = [CAShapeLayer layer];
                layer.frame = fr;
                [gRoot.layer addSublayer:layer];
                [gRingLayers addObject:layer];
            }
            layer.frame = fr;
            CGRect box = CGRectMake(wx - r, wy - r, 2.0 * r, 2.0 * r);
            UIBezierPath *path = [UIBezierPath bezierPathWithRect:CGRectInset(box, kTGBlockStrokeInset, kTGBlockStrokeInset)];
            layer.path = path.CGPath;
            layer.fillColor = gClearColor.CGColor;
            layer.strokeColor = gRingColor.CGColor;
            layer.lineWidth = 2.0;
            layer.hidden = NO;
            used++;
        }
        for (NSUInteger i = used; i < gRingLayers.count; i++) ((CAShapeLayer *)gRingLayers[i]).hidden = YES;
        [CATransaction commit];
        @try { [CATransaction flush]; } @catch (id e2) {}
    } @catch (id e) {
        gRingBroken = YES;
        gLastError = [NSString stringWithFormat:@"debug rings: %@", e];
        rl_log(@"[touchguard] debug rings disabled after error: %@", e);
        @try { [CATransaction commit]; } @catch (id e2) {}
        @try { for (id l in gRingLayers) ((CAShapeLayer *)l).hidden = YES; } @catch (id e3) {}
    }
}

static void tg_schedule_rings(void) {
    if (gRingUpdatePending) return;
    gRingUpdatePending = YES;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(60 * NSEC_PER_MSEC)), rl_tweak_queue(), ^{
        @try { tg_update_rings_now(); } @catch (id e) {
            gRingUpdatePending = NO;
            gRingBroken = YES;
            gLastError = [NSString stringWithFormat:@"rings: %@", e];
            rl_log(@"[touchguard] ring update exception: %@", e);
        }
    });
}

// ---------------- failsafe ----------------
static void tg_enter_failsafe(NSString *reason) {
    gLastError = [reason copy];
    BOOL was = NO;
    pthread_mutex_lock(&gLock);
    was = gState.failsafe;
    gState.failsafe = YES;
    gState.mode = 0;
    gState.recording = NO;
    gState.recordGen += 1;
    gPrimitiveRecording = NO;
    pthread_mutex_unlock(&gLock);
    if (!was) rl_log(@"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)", reason ?: @"error");
    if (g_rl_ready != 0 && g_inj_ready != 0) {
        @try { tg_window_show(NO); } @catch (id e) {}
        if (gSendEventInstalled) @try { tg_send_event_set_active(NO); } @catch (id e2) {}
    } else {
        tg_retire_window_objects();
        gWin = nil; gRoot = nil; gRecordBadge = nil; gRingLayers = nil; gBlockWindows = nil; gBlockFills = nil; gBlockLayers = nil;
        gBlockerShownCount = 0; gWindowShown = NO; gRingBroken = NO; gRingUpdatePending = NO; gWindowSBpid = 0;
        tg_send_event_reset();
    }
}

static void tg_clear_failsafe(void) {
    atomic_store(&gHitFailureFlag, 0);
    atomic_store(&gHitFailures, 0);
    pthread_mutex_lock(&gLock);
    gState.failsafe = NO;
    pthread_mutex_unlock(&gLock);
}

static void tg_check_failures(void) {
    int flag = atomic_exchange(&gHitFailureFlag, 0);
    int total = atomic_load(&gHitFailures);
    if (!flag && total <= 0) return;
    BOOL failsafe = NO;
    pthread_mutex_lock(&gLock);
    failsafe = gState.failsafe;
    pthread_mutex_unlock(&gLock);
    if (failsafe) return;
    tg_enter_failsafe([NSString stringWithFormat:@"hit-test/touch handler failure (failures=%d)", total]);
}

// ---------------- timer (0.5 s tick, runs on the tweak queue) ----------------
static void tg_timer_tick(void);
static void tg_start_timer(void) {
    if (gTimerStarted) return;
    dispatch_source_t t = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
    if (!t) { gLastError = @"TouchGuard timer could not be created"; return; }
    dispatch_source_set_timer(t, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(500 * NSEC_PER_MSEC)), (uint64_t)(500 * NSEC_PER_MSEC), (uint64_t)(50 * NSEC_PER_MSEC));
    dispatch_source_set_event_handler(t, ^{ tg_timer_tick(); });
    dispatch_resume(t);
    gTimer = t;
    gTimerStarted = YES;
}

static void tg_stop_timer(void) {
    if (!gTimerStarted) return;
    gTimerStarted = NO;
    if (gTimer) {
        dispatch_source_cancel(gTimer);
        gTimer = nil;
    }
}

// ---------------- preferences / state application ----------------
// Move the current window proxies to the keep-alive list before dropping the references, so dealloc never queues
// an objc_release of a pointer that belongs to a previous SpringBoard process.
static void tg_retire_window_objects(void) {
    if (!gRetiredProxies) gRetiredProxies = [NSMutableArray array];
    if (gWin) [gRetiredProxies addObject:gWin];
    if (gRoot) [gRetiredProxies addObject:gRoot];
    if (gRecordBadge) [gRetiredProxies addObject:gRecordBadge];
    if (gRingLayers.count) [gRetiredProxies addObjectsFromArray:gRingLayers];
    if (gBlockWindows.count) [gRetiredProxies addObjectsFromArray:gBlockWindows];
    if (gBlockFills.count) [gRetiredProxies addObjectsFromArray:gBlockFills];
    if (gBlockLayers.count) [gRetiredProxies addObjectsFromArray:gBlockLayers];
    if (gClearColor) [gRetiredProxies addObject:gClearColor];
    if (gRingColor) [gRetiredProxies addObject:gRingColor];
    if (gFillColor) [gRetiredProxies addObject:gFillColor];
    if (gFillColorDebug) [gRetiredProxies addObject:gFillColorDebug];
    if (gFillViewTint) [gRetiredProxies addObject:gFillViewTint];
    if (gFillViewTintDebug) [gRetiredProxies addObject:gFillViewTintDebug];
}

// Forget the SpringBoard window references without any remote call (the bridge or SpringBoard is gone).
static void tg_forget_window(void) {
    tg_send_event_reset();
    tg_retire_window_objects();
    gWin = nil; gRoot = nil; gRecordBadge = nil; gRingLayers = nil; gBlockWindows = nil; gBlockFills = nil; gBlockLayers = nil;
    gBlockerShownCount = 0;
    gClearColor = nil; gRingColor = nil; gFillColor = nil; gFillColorDebug = nil; gFillViewTint = nil; gFillViewTintDebug = nil;
    gWindowShown = NO; gRingUpdatePending = NO; gRingBroken = NO;
    gGeomStampValid = NO; gBounds = CGRectZero; gWindowSBpid = 0;
}

static void tg_drop_stale_window_if_needed(void) {
    if (gWin && g_inj_sbpid && gWindowSBpid && gWindowSBpid != g_inj_sbpid) {
        rl_log(@"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references",
              (unsigned long long)gWindowSBpid, (unsigned long long)g_inj_sbpid);
        tg_forget_window();
        gOrientNotifStarted = NO; gHaveRotation = NO; gLastOrientPoll = 0; gDetectedRotation = 0; gRotationSource = @"none";
        pthread_mutex_lock(&gLock);
        if (gState.recording) { gState.recording = NO; gState.recordGen += 1; gPointCount = 0; }
        gPrimitiveRecording = NO;
        pthread_mutex_unlock(&gLock);
    }
    if (!gWin) gWindowSBpid = 0;
}

static void tg_sync_window(int mode, BOOL recording) {
    if (mode == 0 || g_rl_ready == 0 || g_inj_ready == 0) {
        tg_window_show(NO);
        return;
    }
    if (!tg_window_ensure()) {
        tg_enter_failsafe(gLastError ?: @"window setup failed");
        return;
    }
    tg_window_show(YES);
    (void)recording;
}

// Recompute the effective mode from the gState fields already in memory (no prefs read) and apply it to the
// SpringBoard window. Used by the script primitive API (configure / stop / release) and by tg_apply_state when a
// script owns the runtime configuration.
static void tg_apply_effective_state(void) {
    int mode = 0;
    BOOL rec = NO;
    pthread_mutex_lock(&gLock);
    if (!gState.failsafe) {
        if (gState.recording) mode = 2;
        else if (gState.enabled && gState.circleCount > 0) mode = 1;
    }
    gState.mode = mode;
    rec = gState.recording;
    pthread_mutex_unlock(&gLock);
    if (mode != 2 && atomic_load(&gSendEventActive)) tg_send_event_set_active(NO);
    tg_sync_window(mode, rec);
    tg_schedule_rings();
    gAppliedSBpid = g_inj_sbpid;
}

// Merge detected candidates into the blocking circles. Caller holds gLock. Deduplicates against existing circles
// (distance <= max(12, clusterRadius) pt) and caps the list at TG_MAX_CIRCLES. addedOut/existsOut may be NULL.
static int tg_merge_candidates_locked(const TGCluster *clusters, int n, double baseRadius, double clusterRadius,
                                      int *addedOut, int *existsOut) {
    int added = 0;
    double dedupe = clusterRadius > 12.0 ? clusterRadius : 12.0;
    for (int i = 0; i < n; i++) {
        double r = tg_candidate_radius(clusters[i].spread, baseRadius, 6.0, 160.0);
        TGCircle cand = { clusters[i].x, clusters[i].y, r };
        if (gState.geometryKnown && gState.naturalW > 1.0 && gState.naturalH > 1.0) tg_validate_circle(&cand, gState.naturalW, gState.naturalH);
        else tg_validate_circle(&cand, 0.0, 0.0);
        int dup = 0;
        for (int j = 0; j < gState.circleCount; j++) {
            if (tg_dist2(cand.x, cand.y, gState.circles[j].x, gState.circles[j].y) <= dedupe * dedupe) { dup = 1; break; }
        }
        if (addedOut) addedOut[i] = 0;
        if (existsOut) existsOut[i] = dup;
        if (dup) continue;
        if (gState.circleCount >= TG_MAX_CIRCLES) continue;
        gState.circles[gState.circleCount++] = cand;
        if (addedOut) addedOut[i] = 1;
        added++;
    }
    return added;
}

static void tg_apply_state(BOOL reloadPrefs) {
    if (!gInstalled) return;
    @try {
        if (g_rl_ready == 0 || g_inj_ready == 0) {
            pthread_mutex_lock(&gLock);
            gState.mode = 0;
            gState.recording = NO;
            pthread_mutex_unlock(&gLock);
            tg_forget_window();
            gAppliedSBpid = 0;
            return;
        }
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        if (gScriptOwned) {
            // A script owns the runtime configuration (blocking circles / enabled / debug rings): native prefs
            // and the native Tweaks page must not overwrite it. Geometry is still refreshed.
            (void)tg_refresh_geometry();
            tg_apply_effective_state();
            return;
        }
        BOOL enabled = tg_pref_bool(@"enabled", NO);
        BOOL debugRings = tg_pref_bool(@"debugRings", NO);
        BOOL autoAdd = tg_pref_bool(@"autoAdd", YES);
        double recSec = tg_clamp(round(tg_pref_double(@"recordSeconds", 45.0)), kTGMinRecordSeconds, kTGMaxRecordSeconds);
        double clusR = tg_clamp(tg_pref_double(@"clusterRadius", 24.0), 1.0, 200.0);
        double minC = tg_clamp(round(tg_pref_double(@"minCount", 3.0)), 1.0, 1000.0);
        double circR = tg_clamp(tg_pref_double(@"circleRadius", 24.0), 2.0, 300.0);
        (void)tg_refresh_geometry();
        BOOL haveGeom = NO; double natW = 0, natH = 0;
        pthread_mutex_lock(&gLock); haveGeom = gState.geometryKnown; natW = gState.naturalW; natH = gState.naturalH; pthread_mutex_unlock(&gLock);
        TGCircle parsed[TG_MAX_CIRCLES];
        TGCluster pclusters[TG_MAX_CLUSTERS];
        int padded[TG_MAX_CLUSTERS], pexists[TG_MAX_CLUSTERS];
        int parsedN = 0, pcn = 0, pAdded = 0, pPoints = 0;
        double pAt = 0;
        memset(parsed, 0, sizeof parsed); memset(pclusters, 0, sizeof pclusters);
        memset(padded, 0, sizeof padded); memset(pexists, 0, sizeof pexists);
        if (reloadPrefs) {
            parsedN = tg_parse_circles(tg_pref_string(@"circles", @"[]"), parsed, TG_MAX_CIRCLES, natW, natH, haveGeom);
            tg_parse_detect(tg_pref_string(@"lastDetect", @""), pclusters, padded, pexists, TG_MAX_CLUSTERS, &pcn, &pAt, &pPoints, &pAdded);
        }
        pthread_mutex_lock(&gLock);
        gState.enabled = enabled; gState.debugRings = debugRings; gState.autoAdd = autoAdd;
        gState.recordSeconds = recSec; gState.clusterRadius = clusR; gState.minCount = minC; gState.circleRadius = circR;
        if (reloadPrefs) {
            memcpy(gState.circles, parsed, sizeof(TGCircle) * (size_t)parsedN);
            gState.circleCount = parsedN;
            memcpy(gState.clusters, pclusters, sizeof(TGCluster) * (size_t)pcn);
            memcpy(gState.clusterAdded, padded, sizeof(int) * (size_t)pcn);
            memcpy(gState.clusterExists, pexists, sizeof(int) * (size_t)pcn);
            gState.clusterCount = pcn;
            gState.detectAt = pAt; gState.detectPoints = pPoints; gState.detectAdded = pAdded;
        }
        int mode = 0;
        if (!gState.failsafe) {
            if (gState.recording) mode = 2;
            else if (enabled && gState.circleCount > 0) mode = 1;
        }
        gState.mode = mode;
        BOOL rec = gState.recording;
        pthread_mutex_unlock(&gLock);
        tg_sync_window(mode, rec);
        tg_schedule_rings();
        gAppliedSBpid = g_inj_sbpid;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"apply state: %@", e]);
    }
}

static void tg_pref_changed(void) {
    if (!gInstalled) return;
    @try {
        BOOL enabled = tg_pref_bool(@"enabled", NO);
        BOOL wasEnabled = gPrefEnabledValid ? gLastPrefEnabled : enabled;
        gLastPrefEnabled = enabled;
        gPrefEnabledValid = YES;
        BOOL failsafe = NO;
        pthread_mutex_lock(&gLock); failsafe = gState.failsafe; pthread_mutex_unlock(&gLock);
        if (failsafe && (enabled != wasEnabled || !enabled)) {
            tg_clear_failsafe();
            rl_log(@"[touchguard] failsafe cleared by settings change");
        }
        tg_apply_state(YES);
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"prefs handler: %@", e]);
    }
}

// Apply pended bridge changes from the timer: after a respring a new Inject restores the blocking window
// automatically without waiting for the UI / MCP.
static void tg_validate_bridge_generation(void) {
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        pthread_mutex_lock(&gLock);
        gState.mode = 0;
        gState.recording = NO;
        pthread_mutex_unlock(&gLock);
        tg_forget_window();
        gAppliedSBpid = 0;
        return;
    }
    if (gAppliedSBpid != g_inj_sbpid) {
        tg_drop_stale_window_if_needed();
        tg_apply_state(YES);
    }
}

static void tg_timer_tick(void) {
    @try {
        if (!gInstalled) return;
        if (g_rl_ready == 0 || g_inj_ready == 0) {
            pthread_mutex_lock(&gLock);
            gState.mode = 0;
            gState.recording = NO;
            pthread_mutex_unlock(&gLock);
            tg_forget_window();
            gAppliedSBpid = 0;
            return;
        }
        if (gAppliedSBpid != g_inj_sbpid) {
            // New SpringBoard (respring + Inject) or first tick after the constructor.
            tg_drop_stale_window_if_needed();
            tg_apply_state(YES);
            return;
        }
        tg_check_failures();
        BOOL recording = NO, failsafe = NO, active = NO;
        double deadline = 0;
        pthread_mutex_lock(&gLock);
        recording = gState.recording; deadline = gState.recordDeadline; failsafe = gState.failsafe; active = (gState.mode != 0);
        pthread_mutex_unlock(&gLock);
        tg_sync_record_badge();
        if (failsafe || (!active && !recording)) return;
        if (tg_refresh_geometry() > 0) tg_schedule_rings();
        if (recording) {
            double now = CACurrentMediaTime();
            if (now >= deadline + 0.25) {
                if (gPrimitiveRecording) {
                    rl_log(@"[touchguard] script capture deadline reached (auto-stop)");
                    touchguard_primitive_stop_recording();
                } else {
                    rl_log(@"[touchguard] recording deadline reached (auto-stop)");
                    touchguard_stop_recording(YES);
                }
            }
        }
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"timer: %@", e]);
    }
}

// ---------------- persistence + reapply ----------------
static void tg_persist_circles_and_apply(void) {
    TGCircle copy[TG_MAX_CIRCLES];
    int n = 0;
    pthread_mutex_lock(&gLock);
    n = gState.circleCount;
    if (n > TG_MAX_CIRCLES) n = TG_MAX_CIRCLES;
    if (n > 0) memcpy(copy, gState.circles, sizeof(TGCircle) * (size_t)n);
    pthread_mutex_unlock(&gLock);
    prefs_set(kTGTweak, @"circles", tg_circles_json(copy, n));
    tg_apply_state(NO);
}

// ---------------- public API ----------------
BOOL touchguard_start_recording(NSString **error) {
    if (error) *error = nil;
    if (!gInstalled) {
        if (error) *error = @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)";
        return NO;
    }
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (error) *error = @"not injected: tap Inject on the Log tab first";
        return NO;
    }
    @try {
        tg_clear_failsafe();
        gScriptOwned = NO;                                  // the native page / MCP recording takes over from a script
        gScriptOwner = nil;
        gPrimitiveRecording = NO;
        gPrefEnabledValid = NO;
        tg_drop_stale_window_if_needed();
        tg_apply_state(YES);                                // fresh prefs / geometry / window
        if (!gInstalled) { if (error) *error = @"TouchGuard tweak is not loaded"; return NO; }
        double secs = 45.0;
        unsigned gen = 0;
        BOOL ok = NO;
        pthread_mutex_lock(&gLock);
        secs = tg_clamp(round(gState.recordSeconds), kTGMinRecordSeconds, kTGMaxRecordSeconds);
        if (!gPoints) gPoints = (TGPoint *)calloc(TG_MAX_RECORD_POINTS, sizeof(TGPoint));
        if (gPoints) {
            gPointCount = 0;
            gState.recordTotal = 0.0; gState.recordDropped = 0.0;
            gState.hitTests = 0.0; gState.hitAbsorb = 0.0; gState.hitPass = 0.0; gState.blockedTouches = 0.0;
            gState.blockerHitTests = 0.0; gState.blockerTouches = 0.0;
            gState.hitRecorded = 0.0; gState.touchRecorded = 0.0; gState.sendEventRecorded = 0.0; gState.sendEventEvents = 0.0;
            gState.recordDuplicates = 0.0; gState.touchCallbacks = 0.0;
            gState.lastRecordValid = NO; gState.firstTouchLogged = NO; gState.firstTouchErrorLogged = NO;
            gState.recording = YES;
            gState.recordStart = CACurrentMediaTime();
            gState.recordDeadline = gState.recordStart + secs;
            gState.recordGen += 1;
            gen = gState.recordGen;
            gState.mode = gState.failsafe ? 0 : 2;
            ok = !gState.failsafe;
        }
        pthread_mutex_unlock(&gLock);
        if (!gPoints) { if (error) *error = @"out of memory for the recording buffer"; return NO; }
        if (!ok) {
            pthread_mutex_lock(&gLock); gState.recording = NO; gState.recordGen += 1; gState.mode = 0; pthread_mutex_unlock(&gLock);
            if (error) *error = gLastError ?: @"TouchGuard is in failsafe (change a setting to reset)";
            return NO;
        }
        if (!tg_window_ensure()) {
            pthread_mutex_lock(&gLock); gState.recording = NO; gState.recordGen += 1; gState.mode = 0; pthread_mutex_unlock(&gLock);
            tg_enter_failsafe(gLastError ?: @"window setup failed during recording");
            if (error) *error = gLastError ?: @"window setup failed";
            return NO;
        }
        tg_window_show(YES);
        tg_start_timer();
        tg_schedule_rings();
        tg_send_event_set_active(YES);                      // observe SpringBoard touch events while recording
        double natW = 0, natH = 0; int rot = 0, wmode = 0;
        pthread_mutex_lock(&gLock); natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation; wmode = gState.windowMode; pthread_mutex_unlock(&gLock);
        rl_log(@"[touchguard] recording start: seconds=%.0f natural=%.0fx%.0f rotation=%d windowMode=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d",
              secs, natW, natH, rot, wmode == (int)TGWindowModeRotated ? @"rotated" : @"natural",
              gWindowShown ? 1 : 0, (double)gBounds.size.width, (double)gBounds.size.height,
              gSendEventInstalled ? 1 : 0, atomic_load(&gSendEventActive) ? 1 : 0);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(secs * NSEC_PER_SEC)), rl_tweak_queue(), ^{
            @try {
                BOOL fire = NO;
                pthread_mutex_lock(&gLock);
                fire = gState.recording && gState.recordGen == gen;
                pthread_mutex_unlock(&gLock);
                if (fire && gInstalled) {
                    rl_log(@"[touchguard] recording auto-stop after %.0f s", secs);
                    touchguard_stop_recording(YES);
                }
            } @catch (id e) {
                tg_enter_failsafe([NSString stringWithFormat:@"auto stop: %@", e]);
            }
        });
        return YES;
    } @catch (id e) {
        pthread_mutex_lock(&gLock); gState.recording = NO; gState.mode = 0; pthread_mutex_unlock(&gLock);
        tg_enter_failsafe([NSString stringWithFormat:@"start recording: %@", e]);
        if (error) *error = [NSString stringWithFormat:@"%@", e];
        return NO;
    }
}

NSDictionary *touchguard_stop_recording(BOOL analyze) {
    if (!gInstalled) {
        return @{@"ok": @NO, @"error": @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)"};
    }
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        tg_send_event_set_active(NO);                       // restore SpringBoard's sendEvent: before analysis
        TGPoint *pts = NULL;
        int npts = 0, dropped = 0;
        BOOL wasRecording = NO;
        double total = 0;
        double statHitTests = 0, statHitAbsorb = 0, statHitPass = 0, statBlocked = 0;
        double statHitRec = 0, statTouchRec = 0, statSendRec = 0, statSendEvents = 0, statDup = 0, statTouchCb = 0;
        pthread_mutex_lock(&gLock);
        gPrimitiveRecording = NO;
        wasRecording = gState.recording;
        gState.recording = NO;
        gState.recordGen += 1;
        if (gState.mode == 2) gState.mode = 0;
        npts = gPointCount;
        dropped = (int)gState.recordDropped;
        total = gState.recordTotal;
        statHitTests = gState.hitTests; statHitAbsorb = gState.hitAbsorb; statHitPass = gState.hitPass; statBlocked = gState.blockedTouches;
        statHitRec = gState.hitRecorded; statTouchRec = gState.touchRecorded; statSendRec = gState.sendEventRecorded;
        statSendEvents = gState.sendEventEvents; statDup = gState.recordDuplicates; statTouchCb = gState.touchCallbacks;
        if (npts > 0 && gPoints) {
            pts = (TGPoint *)malloc(sizeof(TGPoint) * (size_t)npts);
            if (pts) memcpy(pts, gPoints, sizeof(TGPoint) * (size_t)npts);
            else npts = 0;
        } else {
            npts = 0;
        }
        gPointCount = 0;
        double radius = 24.0, minCount = 3.0, baseRadius = 24.0, clusterRadius = 24.0;
        BOOL autoAdd = YES;
        radius = gState.clusterRadius; minCount = gState.minCount; baseRadius = gState.circleRadius; clusterRadius = gState.clusterRadius; autoAdd = gState.autoAdd;
        pthread_mutex_unlock(&gLock);

        TGCluster clusters[TG_MAX_CLUSTERS];
        int clusterAdded[TG_MAX_CLUSTERS], clusterExists[TG_MAX_CLUSTERS];
        memset(clusters, 0, sizeof clusters);
        memset(clusterAdded, 0, sizeof clusterAdded);
        memset(clusterExists, 0, sizeof clusterExists);
        int cn = 0;
        if (analyze && pts && npts > 0) {
            cn = tg_cluster_points(pts, npts, radius, (int)minCount, TG_MAX_CLUSTERS, clusters, TG_MAX_CLUSTERS);
            for (int i = 0; i < cn; i++) clusters[i].r = tg_candidate_radius(clusters[i].spread, baseRadius, 6.0, 160.0);
        }
        if (pts) free(pts);
        int added = 0;
        int totalCircles = 0;
        int doAnalyze = analyze && (wasRecording || npts > 0) ? 1 : 0;
        if (doAnalyze) {
            double at = [[NSDate date] timeIntervalSince1970];
            pthread_mutex_lock(&gLock);
            memcpy(gState.clusters, clusters, sizeof(TGCluster) * (size_t)cn);
            memset(gState.clusterAdded, 0, sizeof gState.clusterAdded);
            memset(gState.clusterExists, 0, sizeof gState.clusterExists);
            gState.clusterCount = cn;
            gState.detectAt = at;
            gState.detectPoints = npts;
            gState.detectAdded = 0;
            if (autoAdd && cn > 0) {
                added = tg_merge_candidates_locked(clusters, cn, baseRadius, clusterRadius, gState.clusterAdded, gState.clusterExists);
                gState.detectAdded = added;
            }
            totalCircles = gState.circleCount;
            pthread_mutex_unlock(&gLock);

            TGCircle cc[TG_MAX_CIRCLES];
            int ccn = 0;
            TGCluster dc[TG_MAX_CLUSTERS];
            int da[TG_MAX_CLUSTERS], de[TG_MAX_CLUSTERS];
            int dcn = 0, dpts = 0, dadd = 0;
            double dat = 0;
            pthread_mutex_lock(&gLock);
            ccn = gState.circleCount;
            if (ccn > TG_MAX_CIRCLES) ccn = TG_MAX_CIRCLES;
            if (ccn > 0) memcpy(cc, gState.circles, sizeof(TGCircle) * (size_t)ccn);
            dcn = gState.clusterCount;
            if (dcn > 0) {
                memcpy(dc, gState.clusters, sizeof(TGCluster) * (size_t)dcn);
                memcpy(da, gState.clusterAdded, sizeof(int) * (size_t)dcn);
                memcpy(de, gState.clusterExists, sizeof(int) * (size_t)dcn);
            } else {
                memset(da, 0, sizeof da); memset(de, 0, sizeof de);
            }
            dat = gState.detectAt; dpts = gState.detectPoints; dadd = gState.detectAdded;
            pthread_mutex_unlock(&gLock);
            prefs_set(kTGTweak, @"circles", tg_circles_json(cc, ccn));
            prefs_set(kTGTweak, @"lastDetect", tg_detect_json(dc, da, de, dcn, dat, dpts, dadd));
            for (int i = 0; i < dcn; i++) {
                rl_log(@"[touchguard] detect #%d count=%d x=%.1f y=%.1f r=%.1f spread=%.1f added=%d%s",
                      i + 1, dc[i].count, dc[i].x, dc[i].y, dc[i].r, dc[i].spread, da[i], de[i] ? " (existing square)" : "");
            }
            rl_log(@"[touchguard] recording stop: points=%d dropped=%d duplicates=%d clusters=%d added=%d totalCircles=%d autoAdd=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f",
                  npts, dropped, (int)statDup, dcn, dadd, ccn, autoAdd ? 1 : 0,
                  statHitTests, statHitAbsorb, statBlocked, statHitRec, statTouchCb, statTouchRec, statSendEvents, statSendRec);
        } else if (wasRecording) {
            rl_log(@"[touchguard] recording stopped without analysis: points=%d dropped=%d", npts, dropped);
        }
        if (!doAnalyze) {
            pthread_mutex_lock(&gLock);
            totalCircles = gState.circleCount;
            if (analyze) cn = gState.clusterCount;
            pthread_mutex_unlock(&gLock);
        }
        tg_apply_state(NO);
        return @{@"ok": @YES, @"recording": @NO, @"wasRecording": @(wasRecording), @"points": @(npts),
                 @"dropped": @(dropped), @"clusters": @(cn), @"added": @(added), @"totalCircles": @(totalCircles),
                 @"recordedTotal": @((long long)total)};
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"stop recording: %@", e]);
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]};
    }
}

NSInteger touchguard_apply_detection_to_circles(void) {
    if (!gInstalled) return 0;
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        TGCluster copy[TG_MAX_CLUSTERS];
        int n = 0;
        double baseRadius = 24.0, clusterRadius = 24.0;
        pthread_mutex_lock(&gLock);
        baseRadius = gState.circleRadius; clusterRadius = gState.clusterRadius;
        n = gState.clusterCount;
        if (n > TG_MAX_CLUSTERS) n = TG_MAX_CLUSTERS;
        if (n > 0) memcpy(copy, gState.clusters, sizeof(TGCluster) * (size_t)n);
        pthread_mutex_unlock(&gLock);
        if (n <= 0) return 0;
        int addedFlags[TG_MAX_CLUSTERS], existsFlags[TG_MAX_CLUSTERS];
        memset(addedFlags, 0, sizeof addedFlags); memset(existsFlags, 0, sizeof existsFlags);
        TGCircle cc[TG_MAX_CIRCLES];
        TGCluster dc[TG_MAX_CLUSTERS];
        int da[TG_MAX_CLUSTERS], de[TG_MAX_CLUSTERS];
        int ccn = 0, dcn = 0, dpts = 0, dadd = 0, added = 0;
        double dat = 0;
        pthread_mutex_lock(&gLock);
        added = tg_merge_candidates_locked(copy, n, baseRadius, clusterRadius, addedFlags, existsFlags);
        if (gState.clusterCount == n) {
            memcpy(gState.clusterAdded, addedFlags, sizeof(int) * (size_t)n);
            memcpy(gState.clusterExists, existsFlags, sizeof(int) * (size_t)n);
            int totalAdded = 0;
            for (int i = 0; i < n; i++) if (gState.clusterAdded[i]) totalAdded++;
            gState.detectAdded = totalAdded;
        }
        ccn = gState.circleCount;
        if (ccn > TG_MAX_CIRCLES) ccn = TG_MAX_CIRCLES;
        if (ccn > 0) memcpy(cc, gState.circles, sizeof(TGCircle) * (size_t)ccn);
        dcn = gState.clusterCount;
        if (dcn > 0) {
            memcpy(dc, gState.clusters, sizeof(TGCluster) * (size_t)dcn);
            memcpy(da, gState.clusterAdded, sizeof(int) * (size_t)dcn);
            memcpy(de, gState.clusterExists, sizeof(int) * (size_t)dcn);
        } else {
            memset(da, 0, sizeof da); memset(de, 0, sizeof de);
        }
        dat = gState.detectAt; dpts = gState.detectPoints; dadd = gState.detectAdded;
        pthread_mutex_unlock(&gLock);
        prefs_set(kTGTweak, @"circles", tg_circles_json(cc, ccn));
        prefs_set(kTGTweak, @"lastDetect", tg_detect_json(dc, da, de, dcn, dat, dpts, dadd));
        tg_apply_state(NO);
        rl_log(@"[touchguard] apply detection: added=%d totalCircles=%d", added, ccn);
        return added;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"apply detection: %@", e]);
        return 0;
    }
}

BOOL touchguard_add_circle(double x, double y, double r, NSString **error) {
    if (error) *error = nil;
    if (!gInstalled) {
        if (error) *error = @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)";
        return NO;
    }
    if (!tg_point_valid(x, y) || !isfinite(r)) {
        if (error) *error = @"x, y and r must be finite numbers";
        return NO;
    }
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        TGCircle added = { x, y, r };
        BOOL full = NO;
        pthread_mutex_lock(&gLock);
        double w = gState.geometryKnown ? gState.naturalW : 0.0, h = gState.geometryKnown ? gState.naturalH : 0.0;
        tg_validate_circle(&added, w, h);
        if (gState.circleCount >= TG_MAX_CIRCLES) full = YES;
        else gState.circles[gState.circleCount++] = added;
        pthread_mutex_unlock(&gLock);
        if (full) {
            if (error) *error = [NSString stringWithFormat:@"too many circles (max %d)", TG_MAX_CIRCLES];
            return NO;
        }
        tg_persist_circles_and_apply();
        int cnt = 0;
        pthread_mutex_lock(&gLock); cnt = gState.circleCount; pthread_mutex_unlock(&gLock);
        rl_log(@"[touchguard] circle added: index=%d x=%.1f y=%.1f r=%.1f total=%d", cnt - 1, added.x, added.y, added.r, cnt);
        return YES;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"add circle: %@", e]);
        if (error) *error = [NSString stringWithFormat:@"%@", e];
        return NO;
    }
}

BOOL touchguard_update_circle(NSInteger index, double x, double y, double r, NSString **error) {
    if (error) *error = nil;
    if (!gInstalled) {
        if (error) *error = @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)";
        return NO;
    }
    if (!tg_point_valid(x, y) || !isfinite(r)) {
        if (error) *error = @"x, y and r must be finite numbers";
        return NO;
    }
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        TGCircle updated = { x, y, r };
        BOOL bad = NO;
        pthread_mutex_lock(&gLock);
        if (index < 0 || index >= gState.circleCount) bad = YES;
        else {
            double w = gState.geometryKnown ? gState.naturalW : 0.0, h = gState.geometryKnown ? gState.naturalH : 0.0;
            tg_validate_circle(&updated, w, h);
            gState.circles[index] = updated;
        }
        pthread_mutex_unlock(&gLock);
        if (bad) {
            if (error) *error = [NSString stringWithFormat:@"no circle at index %ld", (long)index];
            return NO;
        }
        tg_persist_circles_and_apply();
        return YES;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"update circle: %@", e]);
        if (error) *error = [NSString stringWithFormat:@"%@", e];
        return NO;
    }
}

BOOL touchguard_remove_circle(NSInteger index) {
    if (!gInstalled) return NO;
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        BOOL bad = NO;
        int cnt = 0;
        pthread_mutex_lock(&gLock);
        if (index < 0 || index >= gState.circleCount) bad = YES;
        else {
            for (int i = (int)index; i + 1 < gState.circleCount; i++) gState.circles[i] = gState.circles[i + 1];
            gState.circleCount -= 1;
            cnt = gState.circleCount;
        }
        pthread_mutex_unlock(&gLock);
        if (bad) return NO;
        tg_persist_circles_and_apply();
        rl_log(@"[touchguard] circle removed: index=%ld total=%d", (long)index, cnt);
        return YES;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"remove circle: %@", e]);
        return NO;
    }
}

NSInteger touchguard_clear_circles(void) {
    if (!gInstalled) return 0;
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        int removed = 0;
        pthread_mutex_lock(&gLock);
        removed = gState.circleCount;
        gState.circleCount = 0;
        pthread_mutex_unlock(&gLock);
        tg_persist_circles_and_apply();
        rl_log(@"[touchguard] circles cleared: removed=%d", removed);
        return removed;
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"clear circles: %@", e]);
        return 0;
    }
}

void touchguard_refresh(void) {
    if (!gInstalled) return;
    @try {
        gPrefEnabledValid = NO;
        tg_drop_stale_window_if_needed();
        tg_apply_state(YES);
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"refresh: %@", e]);
    }
}

NSDictionary *touchguard_status(void) {
    if (!gInstalled) {
        return @{@"ok": @(g_rl_ready != 0 ? YES : NO), @"tweak": kTGTweak, @"displayName": @"タッチバグ遮断",
                 @"installed": @NO, @"injected": @(g_rl_ready != 0 && g_inj_ready != 0),
                 @"enabled": @NO, @"debugRings": @NO, @"autoAdd": @YES,
                 @"mode": @"off", @"active": @NO, @"recording": @NO,
                 @"recordSeconds": @45, @"clusterRadius": @24, @"minCount": @3, @"circleRadius": @24,
                 @"recordElapsed": @0, @"recordRemaining": @0, @"recordedTouches": @0, @"recordedDropped": @0, @"recordBuffered": @0,
                 @"windowShown": @NO, @"windowExists": @NO, @"windowClass": @"TouchGuardWindow",
                 @"windowLevel": @(UIWindowLevelAlert + kTGWindowLevelOffset), @"espOverlayLevel": @(UIWindowLevelAlert + 5.0),
                 @"windowMode": @"natural", @"rotation": @0, @"naturalWidth": @0, @"naturalHeight": @0,
                 @"windowWidth": @0, @"windowHeight": @0, @"geometryKnown": @NO,
                 @"hitTests": @0, @"hitAbsorb": @0, @"hitPass": @0, @"blockedTouches": @0,
                 @"circles": @[], @"circleCount": @0,
                 @"detection": @{@"at": @0, @"points": @0, @"added": @0, @"clusters": @[]},
                 @"lastDetectClusters": @[],
                 @"failsafe": @NO,
                 @"lastError": @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)",
                 @"ringLayers": @0, @"ringBroken": @NO, @"timerRunning": @NO,
                 @"orientation": @{@"rotation": @0, @"source": @"none", @"effective": @0}};
    }
    @try {
        if (g_rl_ready != 0 && g_inj_ready != 0) {
            tg_check_failures();
            tg_validate_bridge_generation();
            if (tg_refresh_geometry() > 0) tg_schedule_rings();
        } else {
            tg_validate_bridge_generation();
        }
        TGState s;
        TGCircle circles[TG_MAX_CIRCLES];
        TGCluster clusters[TG_MAX_CLUSTERS];
        int cAdded[TG_MAX_CLUSTERS], cExists[TG_MAX_CLUSTERS];
        int cCount = 0, clCount = 0, bufCount = 0;
        pthread_mutex_lock(&gLock);
        s = gState;
        cCount = gState.circleCount; if (cCount > TG_MAX_CIRCLES) cCount = TG_MAX_CIRCLES;
        if (cCount > 0) memcpy(circles, gState.circles, sizeof(TGCircle) * (size_t)cCount);
        clCount = gState.clusterCount; if (clCount > TG_MAX_CLUSTERS) clCount = TG_MAX_CLUSTERS;
        if (clCount > 0) {
            memcpy(clusters, gState.clusters, sizeof(TGCluster) * (size_t)clCount);
            memcpy(cAdded, gState.clusterAdded, sizeof(int) * (size_t)clCount);
            memcpy(cExists, gState.clusterExists, sizeof(int) * (size_t)clCount);
        } else {
            memset(cAdded, 0, sizeof cAdded); memset(cExists, 0, sizeof cExists);
        }
        bufCount = gPointCount;
        pthread_mutex_unlock(&gLock);
        double now = CACurrentMediaTime();
        double elapsed = s.recording ? now - s.recordStart : 0.0;
        if (elapsed < 0) elapsed = 0;
        double remaining = s.recording ? s.recordDeadline - now : 0.0;
        if (remaining < 0) remaining = 0;
        NSMutableArray *circleRows = [NSMutableArray array];
        for (int i = 0; i < cCount; i++) {
            [circleRows addObject:@{@"index": @(i), @"x": @(circles[i].x), @"y": @(circles[i].y), @"r": @(circles[i].r)}];
        }
        NSMutableArray *clusterRows = [NSMutableArray array];
        for (int i = 0; i < clCount; i++) {
            [clusterRows addObject:@{@"index": @(i), @"rank": @(i + 1), @"x": @(clusters[i].x), @"y": @(clusters[i].y),
                                     @"r": @(clusters[i].r), @"count": @(clusters[i].count), @"spread": @(clusters[i].spread),
                                     @"added": @(cAdded[i] ? YES : NO), @"exists": @(cExists[i] ? YES : NO)}];
        }
        NSString *modeStr = s.mode == 2 ? @"recording" : (s.mode == 1 ? @"blocking" : @"off");
        NSDictionary *detection = @{@"at": @(s.detectAt), @"points": @(s.detectPoints), @"added": @(s.detectAdded), @"clusters": clusterRows};
        NSString *winModeStr = (s.windowMode == (int)TGWindowModeRotated) ? @"rotated" : @"natural";
        NSInteger ringCount = gRingLayers ? (NSInteger)gRingLayers.count : 0;
        NSInteger blockerWinCount = gBlockWindows ? (NSInteger)gBlockWindows.count : 0;
        NSInteger blockerShown = (NSInteger)gBlockerShownCount;
        BOOL winHidden = YES, winUI = NO, rootUI = NO;
        if (gWin) { @try { winHidden = gWin.hidden ? YES : NO; winUI = gWin.userInteractionEnabled ? YES : NO; } @catch (id e) {} }
        if (gRoot) { @try { rootUI = gRoot.userInteractionEnabled ? YES : NO; } @catch (id e) {} }
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @YES;
        out[@"tweak"] = kTGTweak;
        out[@"displayName"] = @"タッチバグ遮断";
        out[@"installed"] = @YES;
        out[@"injected"] = @(g_rl_ready != 0 && g_inj_ready != 0);
        out[@"enabled"] = @(s.enabled);
        out[@"debugRings"] = @(s.debugRings);
        out[@"autoAdd"] = @(s.autoAdd);
        out[@"recordSeconds"] = @(s.recordSeconds);
        out[@"clusterRadius"] = @(s.clusterRadius);
        out[@"minCount"] = @(s.minCount);
        out[@"circleRadius"] = @(s.circleRadius);
        out[@"mode"] = modeStr;
        out[@"active"] = @(s.mode != 0);
        out[@"recording"] = @(s.recording);
        out[@"recordElapsed"] = @(elapsed);
        out[@"recordRemaining"] = @(remaining);
        out[@"recordedTouches"] = @((long long)s.recordTotal);
        out[@"recordedDropped"] = @((long long)s.recordDropped);
        out[@"recordedDuplicates"] = @((long long)s.recordDuplicates);
        out[@"recordBuffered"] = @(bufCount);
        out[@"windowShown"] = @(gWindowShown);
        out[@"windowExists"] = @(gWin != nil);
        out[@"windowClass"] = @"TouchGuardWindow";
        out[@"windowLevel"] = @(UIWindowLevelAlert + kTGWindowLevelOffset);
        out[@"espOverlayLevel"] = @(UIWindowLevelAlert + 5.0);
        out[@"windowMode"] = winModeStr;
        out[@"rotation"] = @(s.rotation);
        out[@"naturalWidth"] = @(s.naturalW);
        out[@"naturalHeight"] = @(s.naturalH);
        out[@"windowWidth"] = @(s.windowW);
        out[@"windowHeight"] = @(s.windowH);
        out[@"geometryKnown"] = @(s.geometryKnown != 0);
        out[@"hitTests"] = @((long long)s.hitTests);
        out[@"hitAbsorb"] = @((long long)s.hitAbsorb);
        out[@"hitPass"] = @((long long)s.hitPass);
        out[@"blockedTouches"] = @((long long)s.blockedTouches);
        out[@"blockerHitTests"] = @((long long)s.blockerHitTests);
        out[@"blockerTouches"] = @((long long)s.blockerTouches);
        out[@"blockerWindows"] = @(blockerWinCount);
        out[@"blockerWindowsShown"] = @(blockerShown);
        out[@"blockerWindowClass"] = @"TouchGuardBlockWindow";
        out[@"blockerFillClass"] = @"TouchGuardFillView";
        out[@"blockerHitMode"] = @"filled-square";
        out[@"blockerShape"] = @"square";
        out[@"blockerLevel"] = @(UIWindowLevelAlert + kTGWindowLevelOffset);
        out[@"blockerActive"] = @(s.mode == 1 && !s.failsafe && blockerShown > 0);
        out[@"windowPassive"] = @(s.mode == 1);
        out[@"hitRecorded"] = @((long long)s.hitRecorded);
        out[@"touchCallbacks"] = @((long long)s.touchCallbacks);
        out[@"touchRecorded"] = @((long long)s.touchRecorded);
        out[@"sendEventEvents"] = @((long long)s.sendEventEvents);
        out[@"sendEventRecorded"] = @((long long)s.sendEventRecorded);
        out[@"sendEventHookInstalled"] = @(gSendEventInstalled);
        out[@"sendEventHookActive"] = @(atomic_load(&gSendEventActive) != 0);
        out[@"sendEventHookConfirmed"] = @(gSendEventConfirmed);
        out[@"windowHidden"] = @(winHidden);
        out[@"windowUserInteractionEnabled"] = @(winUI);
        out[@"rootUserInteractionEnabled"] = @(rootUI);
        out[@"circles"] = circleRows;
        out[@"circleCount"] = @(cCount);
        out[@"detection"] = detection;
        out[@"lastDetectClusters"] = clusterRows;
        out[@"failsafe"] = @(s.failsafe);
        out[@"lastError"] = gLastError ?: @"";
        out[@"ringLayers"] = @(ringCount);
        out[@"ringBroken"] = @(gRingBroken);
        out[@"timerRunning"] = @(gTimerStarted);
        out[@"scriptOwned"] = @(gScriptOwned);
        out[@"primitiveRecording"] = @(gPrimitiveRecording);
        out[@"tag"] = @"[touchguard]";
        out[@"orientation"] = @{@"device": @(gDetectRawDevice), @"statusBar": @(gDetectRawUI), @"scene": @(gDetectRawScene),
                                @"active": @(gDetectRawActive), @"fbs": @(gDetectRawFBS), @"rotation": @(gDetectedRotation),
                                @"source": gRotationSource ?: @"none", @"effective": @(s.rotation)};
        return out;
    } @catch (id e) {
        return @{@"ok": @NO, @"tweak": kTGTweak, @"installed": @YES, @"error": [NSString stringWithFormat:@"%@", e],
                 @"lastError": [NSString stringWithFormat:@"%@", e]};
    }
}

// ---------------- minimal primitive API for script tweaks (Sources package com.shafuneko.touchguard) ----------------
BOOL touchguard_primitive_available(void) {
    return (gInstalled && g_rl_ready != 0 && g_inj_ready != 0) ? YES : NO;
}

NSDictionary *touchguard_primitive_configure(NSString *owner, NSDictionary *config) {
    if (!gInstalled) {
        return @{@"ok": @NO, @"error": @"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)"};
    }
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        return @{@"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first"};
    }
    @try {
        if (![config isKindOfClass:NSDictionary.class]) config = @{};
        BOOL enabled = [config[@"enabled"] respondsToSelector:@selector(boolValue)] ? [config[@"enabled"] boolValue] : NO;
        BOOL debug = [config[@"debugRings"] respondsToSelector:@selector(boolValue)] ? [config[@"debugRings"] boolValue] : NO;
        NSArray *arr = [config[@"circles"] isKindOfClass:NSArray.class] ? config[@"circles"] : @[];
        TGCircle parsed[TG_MAX_CIRCLES];
        int n = 0;
        memset(parsed, 0, sizeof parsed);
        for (id item in arr) {
            if (n >= TG_MAX_CIRCLES) break;
            if (![item isKindOfClass:NSDictionary.class]) continue;
            NSDictionary *d = (NSDictionary *)item;
            id vx = d[@"x"], vy = d[@"y"], vr = d[@"r"];
            if (![vx isKindOfClass:NSNumber.class] || ![vy isKindOfClass:NSNumber.class]) continue;
            double x = [vx doubleValue], y = [vy doubleValue];
            double r = [vr isKindOfClass:NSNumber.class] ? [vr doubleValue] : 24.0;
            if (!tg_point_valid(x, y) || !isfinite(r)) continue;
            parsed[n].x = x; parsed[n].y = y; parsed[n].r = r;
            n++;
        }
        tg_check_failures();
        tg_clear_failsafe();
        tg_drop_stale_window_if_needed();
        (void)tg_refresh_geometry();
        pthread_mutex_lock(&gLock);
        double w = gState.geometryKnown ? gState.naturalW : 0.0, h = gState.geometryKnown ? gState.naturalH : 0.0;
        for (int i = 0; i < n; i++) tg_validate_circle(&parsed[i], w, h);
        gScriptOwned = YES;
        gScriptOwner = owner ? [owner copy] : @"";
        gState.enabled = enabled;
        gState.debugRings = debug;
        if (n > 0) memcpy(gState.circles, parsed, sizeof(TGCircle) * (size_t)n);
        gState.circleCount = n;
        pthread_mutex_unlock(&gLock);
        tg_apply_effective_state();
        return touchguard_status();
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"script configure: %@", e]);
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]};
    }
}

NSDictionary *touchguard_primitive_start_recording(double maxSeconds) {
    if (!gInstalled) return @{@"ok": @NO, @"error": @"TouchGuard tweak is not loaded"};
    if (g_rl_ready == 0 || g_inj_ready == 0) return @{@"ok": @NO, @"error": @"not injected"};
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        double secs = (isfinite(maxSeconds) && maxSeconds > 0.0) ? maxSeconds : 60.0;
        secs = tg_clamp(round(secs), kTGMinRecordSeconds, kTGMaxRecordSeconds);
        unsigned gen = 0;
        BOOL ok = NO;
        pthread_mutex_lock(&gLock);
        if (!gPoints) gPoints = (TGPoint *)calloc(TG_MAX_RECORD_POINTS, sizeof(TGPoint));
        if (gPoints) {
            gPointCount = 0;
            gState.recordTotal = 0.0; gState.recordDropped = 0.0;
            gState.hitTests = 0.0; gState.hitAbsorb = 0.0; gState.hitPass = 0.0; gState.blockedTouches = 0.0;
            gState.blockerHitTests = 0.0; gState.blockerTouches = 0.0;
            gState.hitRecorded = 0.0; gState.touchRecorded = 0.0; gState.sendEventRecorded = 0.0; gState.sendEventEvents = 0.0;
            gState.recordDuplicates = 0.0; gState.touchCallbacks = 0.0;
            gState.lastRecordValid = NO; gState.firstTouchLogged = NO; gState.firstTouchErrorLogged = NO;
            gState.recording = YES;
            gState.recordStart = CACurrentMediaTime();
            gState.recordDeadline = gState.recordStart + secs;
            gState.recordGen += 1;
            gen = gState.recordGen;
            gState.mode = gState.failsafe ? 0 : 2;
            ok = !gState.failsafe;
            gPrimitiveRecording = ok;
        }
        pthread_mutex_unlock(&gLock);
        if (!gPoints) return @{@"ok": @NO, @"error": @"out of memory for the recording buffer"};
        if (!ok) {
            pthread_mutex_lock(&gLock);
            gState.recording = NO; gState.recordGen += 1; gState.mode = 0; gPrimitiveRecording = NO;
            pthread_mutex_unlock(&gLock);
            return @{@"ok": @NO, @"error": gLastError ?: @"TouchGuard is in failsafe (reconfigure to reset)"};
        }
        if (!tg_window_ensure()) {
            pthread_mutex_lock(&gLock);
            gState.recording = NO; gState.recordGen += 1; gState.mode = 0; gPrimitiveRecording = NO;
            pthread_mutex_unlock(&gLock);
            tg_enter_failsafe(gLastError ?: @"window setup failed during recording");
            return @{@"ok": @NO, @"error": gLastError ?: @"window setup failed"};
        }
        tg_window_show(YES);
        tg_start_timer();
        tg_schedule_rings();
        tg_send_event_set_active(YES);                      // observe SpringBoard touch events while recording
        rl_log(@"[touchguard] script capture start: seconds=%.0f owner=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d",
              secs, gScriptOwner ?: @"", gWindowShown ? 1 : 0, (double)gBounds.size.width, (double)gBounds.size.height,
              gSendEventInstalled ? 1 : 0, atomic_load(&gSendEventActive) ? 1 : 0);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(secs * NSEC_PER_SEC)), rl_tweak_queue(), ^{
            @try {
                BOOL fire = NO;
                pthread_mutex_lock(&gLock);
                fire = gState.recording && gState.recordGen == gen && gPrimitiveRecording;
                pthread_mutex_unlock(&gLock);
                if (fire && gInstalled) {
                    rl_log(@"[touchguard] script capture auto-stop after %.0f s", secs);
                    touchguard_primitive_stop_recording();
                }
            } @catch (id e) {
                tg_enter_failsafe([NSString stringWithFormat:@"script auto stop: %@", e]);
            }
        });
        return @{@"ok": @YES, @"seconds": @(secs), @"owner": gScriptOwner ?: @""};
    } @catch (id e) {
        pthread_mutex_lock(&gLock); gState.recording = NO; gState.mode = 0; gPrimitiveRecording = NO; pthread_mutex_unlock(&gLock);
        tg_enter_failsafe([NSString stringWithFormat:@"script start recording: %@", e]);
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]};
    }
}

NSDictionary *touchguard_primitive_stop_recording(void) {
    if (!gInstalled) return @{@"ok": @NO, @"error": @"TouchGuard tweak is not loaded"};
    @try {
        tg_check_failures();
        tg_drop_stale_window_if_needed();
        tg_send_event_set_active(NO);
        BOOL was = NO;
        int n = 0, dropped = 0;
        double total = 0;
        double statHitTests = 0, statHitAbsorb = 0, statBlocked = 0, statHitRec = 0, statTouchRec = 0, statSendRec = 0, statSendEvents = 0, statDup = 0, statTouchCb = 0, statDropped = 0;
        pthread_mutex_lock(&gLock);
        was = gState.recording;
        gState.recording = NO;
        gState.recordGen += 1;
        gPrimitiveRecording = NO;
        n = gPointCount;
        dropped = (int)gState.recordDropped;
        total = gState.recordTotal;
        statHitTests = gState.hitTests; statHitAbsorb = gState.hitAbsorb; statBlocked = gState.blockedTouches;
        statHitRec = gState.hitRecorded; statTouchRec = gState.touchRecorded; statSendRec = gState.sendEventRecorded;
        statSendEvents = gState.sendEventEvents; statDup = gState.recordDuplicates; statTouchCb = gState.touchCallbacks; statDropped = gState.recordDropped;
        pthread_mutex_unlock(&gLock);
        rl_log(@"[touchguard] script capture stop: points=%d dropped=%d duplicates=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f",
              n, (int)statDropped, (int)statDup, statHitTests, statHitAbsorb, statBlocked, statHitRec, statTouchCb, statTouchRec, statSendEvents, statSendRec);
        tg_apply_effective_state();
        return @{@"ok": @YES, @"wasRecording": @(was), @"points": @(n), @"dropped": @(dropped), @"total": @((long long)total),
                 @"duplicates": @((long long)statDup), @"hitTests": @((long long)statHitTests), @"hitAbsorb": @((long long)statHitAbsorb),
                 @"blocked": @((long long)statBlocked), @"hitRecorded": @((long long)statHitRec), @"touchCallbacks": @((long long)statTouchCb),
                 @"touchRecorded": @((long long)statTouchRec), @"sendEventEvents": @((long long)statSendEvents), @"sendEventRecorded": @((long long)statSendRec)};
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"script stop recording: %@", e]);
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]};
    }
}

NSDictionary *touchguard_primitive_take_points(void) {
    if (!gInstalled) return @{@"ok": @NO, @"error": @"TouchGuard tweak is not loaded"};
    @try {
        TGPoint *copy = NULL;
        int n = 0, dropped = 0;
        double total = 0;
        pthread_mutex_lock(&gLock);
        n = gPointCount;
        dropped = (int)gState.recordDropped;
        total = gState.recordTotal;
        if (n > 0 && gPoints) {
            copy = (TGPoint *)malloc(sizeof(TGPoint) * (size_t)n);
            if (copy) memcpy(copy, gPoints, sizeof(TGPoint) * (size_t)n);
            else n = 0;
        } else {
            n = 0;
        }
        gPointCount = 0;
        pthread_mutex_unlock(&gLock);
        NSMutableArray *flat = [NSMutableArray arrayWithCapacity:(NSUInteger)n * 2];
        for (int i = 0; i < n; i++) {
            [flat addObject:@(copy[i].x)];
            [flat addObject:@(copy[i].y)];
        }
        if (copy) free(copy);
        return @{@"ok": @YES, @"count": @(n), @"dropped": @(dropped), @"total": @((long long)total), @"points": flat};
    } @catch (id e) {
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]};
    }
}

void touchguard_primitive_release(NSString *owner) {
    if (!gInstalled) return;
    @try {
        BOOL mine = NO;
        pthread_mutex_lock(&gLock);
        mine = gScriptOwned && (owner == nil || !gScriptOwner.length || [gScriptOwner isEqualToString:owner]);
        pthread_mutex_unlock(&gLock);
        if (!mine) return;
        pthread_mutex_lock(&gLock);
        gScriptOwned = NO;
        gScriptOwner = nil;
        gPrimitiveRecording = NO;
        gState.recording = NO;
        gState.recordGen += 1;
        pthread_mutex_unlock(&gLock);
        if (atomic_load(&gSendEventActive)) tg_send_event_set_active(NO);
        rl_log(@"[touchguard] script primitive released by %@", owner ?: @"?");
        tg_apply_state(YES);                                // back to native prefs (normally disabled -> pass-through)
    } @catch (id e) {
        tg_enter_failsafe([NSString stringWithFormat:@"script release: %@", e]);
    }
}

// ---------------- constructor ----------------
static void tg_reset_runtime(void) {
    gTimerStarted = NO;
    if (gTimer) { dispatch_source_cancel(gTimer); gTimer = nil; }
    tg_send_event_reset();
    gWin = nil; gRoot = nil; gRecordBadge = nil; gRingLayers = nil; gBlockWindows = nil; gBlockFills = nil; gBlockLayers = nil;
    gBlockerShownCount = 0;
    gClearColor = nil; gRingColor = nil; gFillColor = nil; gFillColorDebug = nil; gFillViewTint = nil; gFillViewTintDebug = nil;
    gRingBroken = NO; gRingUpdatePending = NO; gWindowShown = NO; gBounds = CGRectZero;
    gOrientNotifStarted = NO; gHaveRotation = NO; gLastOrientPoll = 0;
    gDetectedRotation = 0; gRotationSource = @"none"; gLastLandscapeRotation = 90;
    gDetectRawDevice = gDetectRawUI = gDetectRawScene = gDetectRawActive = gDetectRawFBS = 0;
    gGeomStampValid = NO; gGeomStampMode = -1; gGeomStampRot = -1;
    gWindowSBpid = 0; gAppliedSBpid = 0;
    gPrefEnabledValid = NO; gLastPrefEnabled = NO;
    gScriptOwned = NO; gScriptOwner = nil; gPrimitiveRecording = NO;
    atomic_store(&gHitFailureFlag, 0); atomic_store(&gHitFailures, 0);
    pthread_mutex_lock(&gLock);
    gState.mode = 0; gState.recording = NO; gState.recordGen += 1; gState.failsafe = NO;
    gState.recordTotal = 0.0; gState.recordDropped = 0.0;
    gState.hitTests = 0.0; gState.hitAbsorb = 0.0; gState.hitPass = 0.0; gState.blockedTouches = 0.0;
    gState.blockerHitTests = 0.0; gState.blockerTouches = 0.0;
    gState.hitRecorded = 0.0; gState.touchRecorded = 0.0; gState.sendEventRecorded = 0.0; gState.sendEventEvents = 0.0;
    gState.recordDuplicates = 0.0; gState.touchCallbacks = 0.0;
    gState.lastRecordX = 0.0; gState.lastRecordY = 0.0; gState.lastRecordAt = 0.0; gState.lastRecordValid = NO;
    gState.firstTouchLogged = NO; gState.firstTouchErrorLogged = NO;
    gPointCount = 0;
    pthread_mutex_unlock(&gLock);
}

__attribute__((constructor)) static void touchguard_ctor(void) {
    @try {
        gInstalled = YES;
        tg_reset_runtime();
        rl_log(@"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)",
              UIWindowLevelAlert + kTGWindowLevelOffset, g_rl_ready);
        rl_pref_changed("TouchGuard", ^{ tg_pref_changed(); });
        dispatch_async(rl_tweak_queue(), ^{
            @try {
                if (!gInstalled) return;
                tg_start_timer();
                tg_drop_stale_window_if_needed();
                tg_apply_state(YES);
                int mode = 0, count = 0; BOOL en = NO, fs = NO, rec = NO;
                pthread_mutex_lock(&gLock);
                mode = gState.mode; count = gState.circleCount; en = gState.enabled; fs = gState.failsafe; rec = gState.recording;
                pthread_mutex_unlock(&gLock);
                rl_log(@"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d",
                      mode, count, en ? 1 : 0, rec ? 1 : 0, fs ? 1 : 0, gWindowShown ? 1 : 0);
            } @catch (id e) {
                gLastError = [NSString stringWithFormat:@"init: %@", e];
                rl_log(@"[touchguard] initial apply exception: %@", e);
            }
        });
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"ctor: %@", e];
        rl_log(@"[touchguard] constructor exception: %@", e);
    }
}
