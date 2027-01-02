// TapSpam.m - long-press auto-tap button ("長押し連打ボタン", tweak identifier TapSpam).
//
// Compiled into jinsb as a self-authored tweak source:
//     tools/add_tweak.sh tweak_sources/TapSpam TapSpam
// (plain Objective-C; generated arm64e assembly goes to jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s).
//
// What it does
//   * A small floating button window (TapSpamButtonWindow : UIWindow, windowLevel UIWindowLevelAlert + 15
//     = 2015, above TouchGuard Alert+12 and the ESP overlay Alert+5) with a TapSpamButtonView. Shown only
//     while pref.TapSpam.enabled is ON (Tweaks page or MCP tapspam enable/show). Pressed/dragging/spamming
//     colours change.
//   * Own touch tracking in TapSpamButtonView (touchesBegan/Moved/Ended/Cancelled, no gesture recognizer):
//       - press and hold for longPressDelayMs (default 250 ms) -> start spamming;
//       - move more than dragThresholdPt (default 12 pt) before the long press -> drag the button
//         (position saved in natural portrait points to pref.TapSpam.x/y); no spam;
//       - release/cancel -> stop immediately (short press does nothing);
//       - while spamming the button does not move and finger movement is ignored (maxHoldMs / hard 60 s
//         safety cap stops spamming while the finger is still down).
//   * Spam taps: every tap picks a random point strictly inside the visible button shape (circle = uniform
//     disk, rounded/square = inner shape, 1.5 pt inside the edge) at the button's current upright centre,
//     clamped to the display, and sends down/hold/up through TouchInject's safe path (iohid_local ->
//     iohid_sb; api auto, finger 0, upright coordinates). Rate: baseRateHz ± rateTolerance %, capped at
//     maxRateHz; each cycle picks a random interval in the band plus a tiny jitterMs kept inside the band,
//     and tapHoldMs gets a small ± variation (jinsb/TapSpamCore.c).
//   * Pass-through: the button window/view -hitTest:withEvent: returns nil (and pointInside NO) while
//     gPassThrough is set (from touchesBegan until release/stop), so synthetic taps go through to
//     TouchGuard / ESP / the game below the button while the physical finger's existing touch keeps being
//     delivered to TapSpamButtonView. When disabled/hidden the window is hidden = complete pass-through.
//   * Residual-down safety: a pending synthetic down is ALWAYS released on stop/cancel/max-hold/failure
//     with touchinject_phase("cancel"/"up") scoped to TI_FINGER_ID_TAPSPAM only. Never use an all-finger
//     cancel fallback (physical-finger safety). At Inject/load the constructor records a no-op initCleanup.
//     status expose any mismatch (residual.downUpDelta).
//   * State/geometry/timer work runs on rl_tweak_queue(); touch callbacks run on SpringBoard's parked
//     thread and only touch the short gLock-protected shared snapshot / atomics and dispatch work to the
//     tweak queue. Hit testing is lock-free (atomic pass-through flag + shape + size). No call into
//     SpringBoard is made while gLock is held. Respring drops window proxies and caches without releasing
//     them into the new SpringBoard.
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <stdint.h>
#import <stdatomic.h>
#import <pthread.h>
#import <unistd.h>
#import <time.h>
#import "TapSpam.h"
#import "TapSpamCore.h"
#import "TouchInject.h"
#import "TouchInjectCore.h"
#import "Prefs.h"

extern int g_rl_ready;
extern int g_inj_ready;
extern uint64_t g_inj_sbpid;
extern dispatch_queue_t rl_tweak_queue(void);
// Bridge helpers used directly for the SpringBoard-level hit-test pass-through (same technique as
// tweak_sources/EspDemo/EspDemo.m and ScriptCanvas.m: the remote twin class's -hitTest:withEvent: /
// -pointInside:withEvent: are replaced with a SpringBoard function returning 0 while pass-through is on).
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_fn(const char *name);
extern uint64_t rl_sel(const char *name);
extern uint64_t rl_cstr(const char *s);
extern NSString *rl_string(uint64_t remote_cstring);
extern id rl_plain_proxy(uint64_t remote);
@class RLProxy;
@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);

NSString *const kTapSpamTweakIdentifier = @"TapSpam";

static NSString *const kTSTweak = @"TapSpam";
static const double kTSWindowLevelOffset = 15.0;          // 2015: above TouchGuard (2012) and ESP (2005)
static const double kTSFastTimerSec = 0.002;              // 2 ms spam state machine tick
static const double kTSIdleTimerSec = 0.25;               // geometry refresh while enabled
enum { kTSMaxLastPoints = 12, kTSMaxSamples = 64, kTSMaxConsecutiveDownFailures = 5 };

// ---------------- SpringBoard private orientation (same as TouchGuard / TouchInject) ----------------
@interface UIApplication (TapSpamActiveOrientation)
- (NSInteger)activeInterfaceOrientation;
@end
@interface FBSOrientationObserver : NSObject
- (NSInteger)activeInterfaceOrientation;
@end

// ---------------- twin classes (live in SpringBoard) ----------------
@interface TapSpamButtonWindow : UIWindow
@end
@interface TapSpamButtonView : UIView
@end

static void tsp_handle_touches(NSSet *touches, int phase);
static int tsp_pass_through_now(void);
static _Atomic int gPassThrough;
static _Atomic int gTSShapeAtomic;
static _Atomic int gTSSizeMilliPt;
static _Atomic int gDragLayoutPending;

@implementation TapSpamButtonView
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { tsp_handle_touches(touches, 0); } @catch (id e) {}
}
- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { tsp_handle_touches(touches, 1); } @catch (id e) {}
}
- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { tsp_handle_touches(touches, 2); } @catch (id e) {}
}
- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { tsp_handle_touches(touches, 3); } @catch (id e) {}
}
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    @try {
        if (tsp_pass_through_now()) return NO;
        int shape = atomic_load(&gTSShapeAtomic);
        double size = (double)atomic_load(&gTSSizeMilliPt) / 100.0;
        if (size < 1.0) return NO;
        return tsp_point_in_button(shape, point.x, point.y, size, size) ? YES : NO;
    } @catch (id e) { return NO; }
}
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    @try {
        if (tsp_pass_through_now()) return nil;
        int shape = atomic_load(&gTSShapeAtomic);
        double size = (double)atomic_load(&gTSSizeMilliPt) / 100.0;
        if (size < 1.0) return nil;
        if (!tsp_point_in_button(shape, point.x, point.y, size, size)) return nil;
        return self;
    } @catch (id e) { return nil; }
}
@end

@implementation TapSpamButtonWindow
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    @try {
        if (tsp_pass_through_now()) return NO;
        int shape = atomic_load(&gTSShapeAtomic);
        double size = (double)atomic_load(&gTSSizeMilliPt) / 100.0;
        if (size < 1.0) return NO;
        return tsp_point_in_button(shape, point.x, point.y, size, size) ? YES : NO;
    } @catch (id e) { return NO; }
}
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    @try {
        if (tsp_pass_through_now()) return nil;                 // synthetic taps fall through to lower windows
        int shape = atomic_load(&gTSShapeAtomic);
        double size = (double)atomic_load(&gTSSizeMilliPt) / 100.0;
        if (size < 1.0) return nil;
        if (!tsp_point_in_button(shape, point.x, point.y, size, size)) return nil;
        UIView *v = [super hitTest:point withEvent:event];
        return (v == (UIView *)self) ? nil : v;
    } @catch (id e) { return nil; }
}
@end

// ---------------- shared state (callbacks <-> tweak queue) ----------------
typedef struct {
    TspTouchGate gate;               // holding/simulated/passThrough/activeTouchId + gating counters
    int dragMode;
    int spamActive;                  // spam loop is emitting taps
    double natW, natH;
    int rotation;
    int winMode;                     // TiWindowMode
    double winFrameX, winFrameY, winFrameW, winFrameH;
    int winFrameValid;
    double buttonUx, buttonUy;       // current upright button centre
    double pressUx, pressUy;         // touch-down upright point
    double touchUx, touchUy;         // latest touch upright point
    double grabUx, grabUy;           // button centre - touch at press (drag offset)
    double dragThresholdPt;
    double sizePt;
    int sessionGen;
} TspShared;

static TspShared gShared;
static pthread_mutex_t gLock = PTHREAD_MUTEX_INITIALIZER;

// forward declarations for functions used by callbacks
static void tsp_begin_session(int gen, double ux, double uy, BOOL simulated, double durationMs);
static void tsp_end_session(int gen, NSString *reason);
static void tsp_idle_timer_stop(void);
static void tsp_idle_timer_start(void);
static void tsp_fast_timer_stop(void);
static void tsp_fast_timer_start(void);
static void tsp_tick_spam(void);
static void tsp_tick_idle(void);
static void tsp_release_pending(NSString *reason);
static void tsp_finish_spam(NSString *reason);
static void tsp_apply_button_style(void);
static BOOL tsp_button_ensure(void);
static void tsp_layout_button(void);
static BOOL tsp_button_show(BOOL show);
static void tsp_button_retire(void);
static void tsp_drop_stale_button(void);
static void tsp_refresh_geometry(void);
static void tsp_prefs_load(void);
static void tsp_abort_session(NSString *reason);
static void tsp_sync_pass_through(BOOL on, NSString *reason);
static void tsp_remote_reset_state(void);
static BOOL tsp_remote_capture(void);

// tweak-queue state
static BOOL gInstalled;
static TspConfig gCfg;
static BOOL gEnabledPref;
static BOOL gButtonShown;
static BOOL gHasSavedPos;
static double gButtonNatX, gButtonNatY;      // natural portrait centre (prefs x/y)
static double gButtonUx, gButtonUy;          // upright centre
static double gNatW = 402.0, gNatH = 874.0;
static int gRotation;
static BOOL gHaveGeometry;
static double gLastGeomPoll;
static BOOL gOrientNotifStarted, gHaveRotation;
static int gDetectedRotation, gRotRawDevice, gRotRawUI, gRotRawScene, gRotRawActive, gRotRawFBS;
static NSString *gRotationSource = @"none";

// window objects (tweak queue)
static TapSpamButtonWindow *gButtonWin;
static TapSpamButtonView *gButtonView;
static UILabel *gButtonLabel;
static UILabel *gButtonSubLabel;
static int gLastWaitPct = -1;
static uint64_t gButtonWindowSBpid;
static BOOL gWindowModeKnown;
static int gWindowMode;
static NSMutableArray *gRetiredProxies;

// timers
static dispatch_source_t gFastTimer;
static dispatch_source_t gIdleTimer;

// session / machine
static TspMachine gMachine;
static BOOL gSessionActive;
static BOOL gSimulated;
static double gSimulatedUntil;
static BOOL gSpamFault;
static BOOL gPendingDown;
static double gPendingUx, gPendingUy, gPendingDownAt;
static double gLastDownAt;
static double gLastUpAt;
static int gConsecutiveFailures;
static long long gSessionStartDowns, gSessionStartUps;

// counters
static long long gDowns, gUps, gTaps, gFailures, gSessions, gLongPressStarts, gDrags, gShortPresses, gCancels, gUpFails, gResidualReleases;

// samples (last kTSMaxSamples; oldest dropped)
static double gIntervalSamples[kTSMaxSamples];
static int gIntervalSampleCount;
static double gHoldSamples[kTSMaxSamples];
static int gHoldSampleCount;
static double gPointXs[kTSMaxSamples], gPointYs[kTSMaxSamples];
static int gPointSampleCount;
static NSMutableArray *gLastPoints;          // last kTSMaxLastPoints records (mutable dicts)
static NSMutableDictionary *gLastRecord;     // record of the pending tap
static long long gPointSeq;
static NSDictionary *gLastPoint;

static NSString *gLastError, *gLastAction, *gLastStopReason;
static double gLastStartAt, gLastStopAt;
static NSDictionary *gInitCleanup;
static NSDictionary *gLastSessionSummary;    // tweak queue only: last ended session (failure diagnostics)
static NSMutableArray *gRecentSessions;      // tweak queue only: last 8 ended sessions
static _Atomic long long gTouchBeganTotal, gTouchEndedTotal, gTouchCancelledTotal;

// SpringBoard-level remote hit-test pass-through (tweak queue only). While a finger is held (physical or
// simulated) the twin window/view -hitTest:withEvent:/-pointInside:withEvent: are forced to a nil/NO stub
// inside SpringBoard itself (sched_yield returns 0), because SpringBoard's touch routing could otherwise
// hit the local button view even when the local twin hitTest returns nil. Existing physical UITouch objects
// stay bound to TapSpamButtonView, so the hold/drag/release callbacks keep arriving; new touches (the
// synthetic taps from TouchInject) fall through to TouchGuard/ESP/game. The original IMPs are restored when
// the session/ pass-through ends.
static uint64_t gRemoteWinClass, gRemoteViewClass;
static uint64_t gRemoteWinRemote, gRemoteViewRemote;
static uint64_t gRemoteWinHitOrig, gRemoteWinInsideOrig, gRemoteViewHitOrig, gRemoteViewInsideOrig;
static uint64_t gRemoteZeroImp;
static BOOL gRemoteHitSaved, gRemotePassThroughOn, gRemotePassThroughVerified;
static BOOL gRemoteClassOk;
static NSString *gRemoteWinClassName, *gRemoteViewClassName, *gRemoteWinSuperName, *gRemoteViewSuperName;
static BOOL gRemoteWinHasIgnoresHitTestIvar, gRemoteViewHasIgnoresHitTestIvar;
static BOOL gWindowInteractionDisabled, gPassThroughWindowHidden, gWindowRelocated;
static NSString *gRemotePassThroughError;

static void tsp_push_session_summary(NSDictionary *summary) {
    if (!summary) return;
    if (!gRecentSessions) gRecentSessions = [NSMutableArray array];
    [gRecentSessions addObject:summary];
    while (gRecentSessions.count > 8) [gRecentSessions removeObjectAtIndex:0];
    gLastSessionSummary = [summary copy];
}

// ---------------- helpers ----------------
static double tsp_clampd(double v, double lo, double hi) {
    if (!isfinite(v)) return lo;
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static double tsp_rand01(void) {
    return (double)arc4random_uniform(1000001u) / 1000000.0;
}

static BOOL tsp_obj_double(id v, double *out) {
    if ([v isKindOfClass:NSNumber.class]) {
        double d = [v doubleValue];
        if (isfinite(d) && out) *out = d;
        return isfinite(d) ? YES : NO;
    }
    if ([v isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)v stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (!t.length) return NO;
        char *end = NULL;
        double d = strtod(t.UTF8String, &end);
        if (end && *end == '\0' && isfinite(d)) {
            if (out) *out = d;
            return YES;
        }
    }
    return NO;
}

static NSString *tsp_trim_lower(NSString *s) {
    if (![s isKindOfClass:NSString.class]) return nil;
    NSString *t = [s stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    return t.length ? t.lowercaseString : nil;
}

static void tsp_push_sample(double *arr, int *count, int cap, double v) {
    if (!arr || !count || cap <= 0 || !isfinite(v)) return;
    if (*count < cap) {
        arr[(*count)++] = v;
    } else {
        memmove(arr, arr + 1, sizeof(double) * (size_t)(cap - 1));
        arr[cap - 1] = v;
    }
}

// Keep the X and Y point samples in lockstep (same count, same index) so status statistics are both in
// upright logical points and never mix arrays/counts (previous bug: a shared counter staggered X/Y samples).
static void tsp_push_point_sample(double x, double y) {
    if (!isfinite(x) || !isfinite(y)) return;
    if (gPointSampleCount < kTSMaxSamples) {
        gPointXs[gPointSampleCount] = x;
        gPointYs[gPointSampleCount] = y;
        gPointSampleCount++;
    } else {
        memmove(gPointXs, gPointXs + 1, sizeof(double) * (size_t)(kTSMaxSamples - 1));
        memmove(gPointYs, gPointYs + 1, sizeof(double) * (size_t)(kTSMaxSamples - 1));
        gPointXs[kTSMaxSamples - 1] = x;
        gPointYs[kTSMaxSamples - 1] = y;
    }
}

// Measured rate/hold/point statistics and lastPoints describe only the current session (or the current
// button geometry after a config/position change). They are cleared at session start and on every config /
// position change so samples from an older session or an old button position are never mixed in.
static void tsp_reset_measurements(void) {
    gIntervalSampleCount = 0;
    gHoldSampleCount = 0;
    gPointSampleCount = 0;
    gLastPoints = nil;
    gLastRecord = nil;
    gLastPoint = nil;
    gPointSeq = 0;
    gLastDownAt = 0.0;
    gLastUpAt = 0.0;
}

static double tsp_pref_number(NSString *key, double def) {
    id v = prefs_get(kTSTweak, key);
    double d = def;
    if (tsp_obj_double(v, &d)) return d;
    return def;
}

static BOOL tsp_pref_bool_key(NSString *key, BOOL def) {
    id v = prefs_get(kTSTweak, key);
    if ([v isKindOfClass:NSNumber.class]) return [v boolValue] ? YES : NO;
    if ([v isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)v lowercaseString];
        if ([t isEqualToString:@"1"] || [t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"]) return YES;
        if ([t isEqualToString:@"0"] || [t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"]) return NO;
    }
    return def;
}

static NSString *tsp_pref_shape(NSString *key, NSString *def) {
    id v = prefs_get(kTSTweak, key);
    if ([v isKindOfClass:NSString.class] && [(NSString *)v length]) return (NSString *)v;
    if ([v isKindOfClass:NSNumber.class]) return [v stringValue];
    return def;
}

// ---------------- orientation / geometry ----------------
static UIWindowScene *tsp_active_scene(void) {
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

static int tsp_map_orientation(int o) {
    switch (o) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}

static int tsp_detect_rotation(BOOL force) {
    double now = CACurrentMediaTime();
    if (!force && gHaveRotation && (now - gLastGeomPoll) < 0.25) return gDetectedRotation;
    gLastGeomPoll = now;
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
    @try { UIWindowScene *sc = tsp_active_scene(); if (sc) scene = (int)sc.interfaceOrientation; } @catch (id e) { scene = 0; }
    gRotRawDevice = dev; gRotRawUI = sb; gRotRawScene = scene; gRotRawActive = active; gRotRawFBS = fbs;
    int r = tsp_map_orientation(active); gRotationSource = @"active";
    if (r < 0) { r = tsp_map_orientation(dev); gRotationSource = @"device"; }
    if (r < 0) { r = tsp_map_orientation(fbs); gRotationSource = @"fbs"; }
    if (r < 0) { r = tsp_map_orientation(scene); gRotationSource = @"scene"; }
    if (r < 0 && gHaveRotation) { r = gDetectedRotation; gRotationSource = @"last"; }
    if (r < 0) { r = 0; gRotationSource = @"none"; }
    gDetectedRotation = r; gHaveRotation = YES;
    return r;
}

static void tsp_refresh_geometry(void) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return;
    double natW = 0.0, natH = 0.0;
    @try {
        CGRect sb = [UIScreen mainScreen].bounds;
        if (sb.size.width > 1.0 && sb.size.height > 1.0) {
            double w = sb.size.width, h = sb.size.height;
            natW = w < h ? w : h;
            natH = w < h ? h : w;
        }
    } @catch (id e) {}
    if (natW <= 1.0 || natH <= 1.0) {
        if (gHaveGeometry) { natW = gNatW; natH = gNatH; }
        else { natW = 402.0; natH = 874.0; }
    }
    int rot = tsp_detect_rotation(NO);
    gNatW = natW; gNatH = natH; gRotation = rot; gHaveGeometry = YES;
}

// ---------------- SpringBoard-level remote hit-test pass-through ----------------
static BOOL tsp_remote_is_usable(void) {
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return NO;
    if (!gButtonWin || !gButtonView) return NO;
    if (gButtonWindowSBpid && g_inj_sbpid && gButtonWindowSBpid != g_inj_sbpid) return NO;
    return YES;
}

static void tsp_remote_reset_state(void) {
    gRemoteWinClass = 0; gRemoteViewClass = 0;
    gRemoteWinRemote = 0; gRemoteViewRemote = 0;
    gRemoteWinHitOrig = 0; gRemoteWinInsideOrig = 0;
    gRemoteViewHitOrig = 0; gRemoteViewInsideOrig = 0;
    gRemoteZeroImp = 0;
    gRemoteHitSaved = NO;
    gRemotePassThroughOn = NO;
    gRemotePassThroughVerified = NO;
    gRemoteClassOk = NO;
    gRemoteWinClassName = nil; gRemoteViewClassName = nil;
    gRemoteWinSuperName = nil; gRemoteViewSuperName = nil;
    gRemoteWinHasIgnoresHitTestIvar = NO;
    gRemoteViewHasIgnoresHitTestIvar = NO;
    gWindowInteractionDisabled = NO;
    gPassThroughWindowHidden = NO;
    gWindowRelocated = NO;
    gRemotePassThroughError = nil;
}

static NSString *tsp_remote_class_name(uint64_t cls) {
    if (!cls) return @"";
    @try {
        uint64_t p = rl_c("class_getName", 1, cls);
        if (!p) return @"";
        NSString *s = rl_string(p);
        return s ?: @"";
    } @catch (id e) { return @""; }
}

// Probe the remote window (a plain proxy that skips the local twin overrides) at its centre. With the
// remote hit-test stub installed it must be nil. (A nil probe only proves that the SpringBoard-level
// hitTest returns nil; actual WindowServer touch routing also needs the window non-interactive/hidden,
// which tsp_sync_pass_through applies.)
static BOOL tsp_remote_probe_hit_nil(void) {
    if (!gRemoteWinRemote) { gRemotePassThroughError = @"probe: no remote window"; return NO; }
    id plain = rl_plain_proxy(gRemoteWinRemote);
    if (!plain) { gRemotePassThroughError = @"probe: rl_plain_proxy returned nil"; return NO; }
    double c = gCfg.buttonSizePt > 1.0 ? gCfg.buttonSizePt / 2.0 : 36.0;
    @try {
        UIView *hit = [(UIView *)plain hitTest:CGPointMake(c, c) withEvent:nil];
        if (hit != nil) {
            gRemotePassThroughError = [NSString stringWithFormat:@"probe: remote hitTest still returned %@", NSStringFromClass([hit class])];
            return NO;
        }
        return YES;
    } @catch (id e) {
        gRemotePassThroughError = [NSString stringWithFormat:@"probe exception: %@", e];
        return NO;
    }
}

static BOOL tsp_remote_capture(void) {
    if (gRemoteHitSaved) return gRemoteClassOk;
    if (!tsp_remote_is_usable()) { gRemotePassThroughError = @"remote hit-test capture: window/bridge not ready"; return NO; }
    RLProxy *wp = rl_as_proxy(gButtonWin);
    RLProxy *vp = rl_as_proxy(gButtonView);
    uint64_t wr = wp ? wp.remote : 0;
    uint64_t vr = vp ? vp.remote : 0;
    uint64_t wcls = wr ? rl_c("object_getClass", 1, wr) : 0;
    uint64_t vcls = vr ? rl_c("object_getClass", 1, vr) : 0;
    uint64_t zero = rl_fn("sched_yield");        // returns int 0 in x0: nil for hitTest, NO for pointInside
    NSString *wn = tsp_remote_class_name(wcls);
    NSString *vn = tsp_remote_class_name(vcls);
    NSString *ws = wcls ? tsp_remote_class_name(rl_c("class_getSuperclass", 1, wcls)) : @"";
    NSString *vs = vcls ? tsp_remote_class_name(rl_c("class_getSuperclass", 1, vcls)) : @"";
    gRemoteWinClass = wcls; gRemoteViewClass = vcls;
    gRemoteWinRemote = wr; gRemoteViewRemote = vr;
    gRemoteZeroImp = zero;
    gRemoteWinClassName = [wn copy]; gRemoteViewClassName = [vn copy];
    gRemoteWinSuperName = [ws copy]; gRemoteViewSuperName = [vs copy];
    gRemoteClassOk = tsp_remote_class_matches(wn.UTF8String, vn.UTF8String) ? YES : NO;
    gRemoteHitSaved = YES;
    gRemotePassThroughOn = NO;
    gRemotePassThroughVerified = NO;
    gRemotePassThroughError = nil;
    const char *localW = gButtonWin ? rl_object_getClassName(gButtonWin) : "nil";
    const char *localV = gButtonView ? rl_object_getClassName(gButtonView) : "nil";
    rl_log(@"[tapspam] remote class check: winClass=%@ (0x%llx, super=%@) viewClass=%@ (0x%llx, super=%@) classOk=%d localWindow=%@ localView=%@",
          wn, (unsigned long long)wcls, ws, vn, (unsigned long long)vcls, vs,
          gRemoteClassOk ? 1 : 0, localW ? @(localW) : @"nil", localV ? @(localV) : @"nil");
    if (!wcls || !zero || !gRemoteClassOk) {
        // Never replace a shared superclass (UIWindow/UIView): zeroing those would break hit testing for
        // every SpringBoard window. The window-level pass-through below (non-interactive / hidden window)
        // still lets synthetic taps reach the game.
        gRemotePassThroughError = [NSString stringWithFormat:@"remote hit-test disabled: classOk=%d win=%@ view=%@ zeroIMP=0x%llx (refusing to replace a shared class)",
                                   gRemoteClassOk ? 1 : 0, wn, vn, (unsigned long long)zero];
        rl_log(@"[tapspam] %@", gRemotePassThroughError);
        return NO;
    }
    uint64_t hitSel = rl_sel("hitTest:withEvent:");
    uint64_t insideSel = rl_sel("pointInside:withEvent:");
    uint64_t wm = rl_c("class_getInstanceMethod", 2, wcls, hitSel);
    uint64_t wim = rl_c("class_getInstanceMethod", 2, wcls, insideSel);
    uint64_t vm = vcls ? rl_c("class_getInstanceMethod", 2, vcls, hitSel) : 0;
    uint64_t vim = vcls ? rl_c("class_getInstanceMethod", 2, vcls, insideSel) : 0;
    if (!wm || !wim || (vcls && (!vm || !vim))) {
        gRemotePassThroughError = [NSString stringWithFormat:@"remote hitTest capture failed: win=%@ view=%@ has no hitTest/pointInside method", wn, vn];
        rl_log(@"[tapspam] %@", gRemotePassThroughError);
        gRemoteClassOk = NO;
        return NO;
    }
    gRemoteWinHitOrig = rl_c("method_getImplementation", 1, wm);
    gRemoteWinInsideOrig = rl_c("method_getImplementation", 1, wim);
    gRemoteViewHitOrig = vm ? rl_c("method_getImplementation", 1, vm) : 0;
    gRemoteViewInsideOrig = vim ? rl_c("method_getImplementation", 1, vim) : 0;
    gRemoteWinHasIgnoresHitTestIvar = rl_c("class_getInstanceVariable", 2, wcls, rl_cstr("_ignoresHitTest")) != 0;
    gRemoteViewHasIgnoresHitTestIvar = vcls ? (rl_c("class_getInstanceVariable", 2, vcls, rl_cstr("_ignoresHitTest")) != 0) : NO;
    rl_log(@"[tapspam] remote hit-test ready: winClass=%@ viewClass=%@ origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx ignoresHitTestIvar=%d/%d zeroIMP=0x%llx",
          wn, vn,
          (unsigned long long)gRemoteWinHitOrig, (unsigned long long)gRemoteWinInsideOrig,
          (unsigned long long)gRemoteViewHitOrig, (unsigned long long)gRemoteViewInsideOrig,
          gRemoteWinHasIgnoresHitTestIvar ? 1 : 0, gRemoteViewHasIgnoresHitTestIvar ? 1 : 0,
          (unsigned long long)zero);
    return YES;
}

static BOOL tsp_remote_set_passthrough(BOOL on) {
    if (!on) {
        if (!gRemoteHitSaved || !gRemotePassThroughOn || !gRemoteClassOk) {
            gRemotePassThroughOn = NO;
            gRemotePassThroughVerified = NO;
            return YES;
        }
        if (!tsp_remote_is_usable()) {
            gRemotePassThroughOn = NO; gRemotePassThroughVerified = NO;
            return NO;
        }
        BOOL ok = YES;
        @try {
            uint64_t hitSel = rl_sel("hitTest:withEvent:");
            uint64_t insideSel = rl_sel("pointInside:withEvent:");
            uint64_t hitTypes = rl_cstr("@40@0:8{CGPoint=dd}16@32");
            uint64_t insideTypes = rl_cstr("B40@0:8{CGPoint=dd}16@32");
            if (gRemoteWinClass) {
                if (gRemoteWinHitOrig && !rl_c("class_replaceMethod", 4, gRemoteWinClass, hitSel, gRemoteWinHitOrig, hitTypes)) ok = NO;
                if (gRemoteWinInsideOrig && !rl_c("class_replaceMethod", 4, gRemoteWinClass, insideSel, gRemoteWinInsideOrig, insideTypes)) ok = NO;
            }
            if (gRemoteViewClass) {
                if (gRemoteViewHitOrig && !rl_c("class_replaceMethod", 4, gRemoteViewClass, hitSel, gRemoteViewHitOrig, hitTypes)) ok = NO;
                if (gRemoteViewInsideOrig && !rl_c("class_replaceMethod", 4, gRemoteViewClass, insideSel, gRemoteViewInsideOrig, insideTypes)) ok = NO;
            }
        } @catch (id e) {
            ok = NO;
            gRemotePassThroughError = [NSString stringWithFormat:@"restore exception: %@", e];
        }
        gRemotePassThroughOn = NO;
        gRemotePassThroughVerified = NO;
        rl_log(@"[tapspam] remote pass-through OFF restored=%d winClass=%@ viewClass=%@",
              ok ? 1 : 0, gRemoteWinClassName ?: @"?", gRemoteViewClassName ?: @"?");
        return ok;
    }

    if (!gRemoteHitSaved) tsp_remote_capture();
    if (!gRemoteClassOk) {
        gRemotePassThroughOn = NO; gRemotePassThroughVerified = NO;
        if (!gRemotePassThroughError.length) gRemotePassThroughError = @"remote pass-through: class guard refused";
        return NO;
    }
    if (!tsp_remote_is_usable()) {
        gRemotePassThroughOn = NO; gRemotePassThroughVerified = NO;
        gRemotePassThroughError = @"remote pass-through: window/bridge not usable";
        return NO;
    }
    BOOL ok = YES;
    @try {
        uint64_t hitSel = rl_sel("hitTest:withEvent:");
        uint64_t insideSel = rl_sel("pointInside:withEvent:");
        uint64_t hitTypes = rl_cstr("@40@0:8{CGPoint=dd}16@32");
        uint64_t insideTypes = rl_cstr("B40@0:8{CGPoint=dd}16@32");
        if (gRemoteWinClass) {
            uint64_t old1 = rl_c("class_replaceMethod", 4, gRemoteWinClass, hitSel, gRemoteZeroImp, hitTypes);
            uint64_t old2 = rl_c("class_replaceMethod", 4, gRemoteWinClass, insideSel, gRemoteZeroImp, insideTypes);
            if (!gRemoteWinHitOrig) gRemoteWinHitOrig = old1;
            if (!gRemoteWinInsideOrig) gRemoteWinInsideOrig = old2;
            if (!old1 || !old2) ok = NO;
        }
        if (gRemoteViewClass) {
            uint64_t old3 = rl_c("class_replaceMethod", 4, gRemoteViewClass, hitSel, gRemoteZeroImp, hitTypes);
            uint64_t old4 = rl_c("class_replaceMethod", 4, gRemoteViewClass, insideSel, gRemoteZeroImp, insideTypes);
            if (!gRemoteViewHitOrig) gRemoteViewHitOrig = old3;
            if (!gRemoteViewInsideOrig) gRemoteViewInsideOrig = old4;
            if (!old3 || !old4) ok = NO;
        }
    } @catch (id e) {
        ok = NO;
        gRemotePassThroughError = [NSString stringWithFormat:@"force exception: %@", e];
    }
    gRemotePassThroughOn = YES;
    gRemotePassThroughVerified = NO;
    if (ok) {
        BOOL verified = tsp_remote_probe_hit_nil();
        gRemotePassThroughVerified = verified;
        if (!verified && !gRemotePassThroughError.length) gRemotePassThroughError = @"remote hit-test probe was not nil";
    } else if (!gRemotePassThroughError.length) {
        gRemotePassThroughError = @"class_replaceMethod failed while forcing hitTest/pointInside";
    }
    rl_log(@"[tapspam] remote pass-through ON verified=%d applied=%d winClass=%@ viewClass=%@ origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx err=%@",
          gRemotePassThroughVerified ? 1 : 0, ok ? 1 : 0,
          gRemoteWinClassName ?: @"?", gRemoteViewClassName ?: @"?",
          (unsigned long long)gRemoteWinHitOrig, (unsigned long long)gRemoteWinInsideOrig,
          (unsigned long long)gRemoteViewHitOrig, (unsigned long long)gRemoteViewInsideOrig,
          gRemotePassThroughError ?: @"");
    return gRemotePassThroughVerified;
}

// Sync the pass-through state on the tweak queue. Three layers:
//   1. local twin hitTest/pointInside use the atomic gPassThrough flag,
//   2. SpringBoard-level remote twin class hitTest/pointInside are replaced with sched_yield(0) (only
//      after confirming the remote class names are TapSpamButtonWindow/TapSpamButtonView; never UIWindow),
//   3. the window itself is made non-interactive (userInteractionEnabled=NO) and, for simulated holds
//      (no physical finger to preserve), hidden entirely. This third layer is what makes WindowServer stop
//      routing synthetic touches to the overlay window frame and deliver them to the game below; a visible
//      interactive window still receives the touch at system level even when its hitTest returns nil.
// For a physical hold the window stays visible and only userInteractionEnabled=NO is applied; the existing
// UITouch remains bound to TapSpamButtonView so moves/end keep arriving until the finger is lifted.
// Park the capture window completely off-screen (same window size) while a physical finger holds the
// button. We deliberately do NOT touch userInteractionEnabled or hidden here: on device, setting either
// cancelled the already-delivered physical UITouch (touch_cancelled right after the hold began, ending the
// session in the orange waiting state). Moving the window only affects new hit-testing at WindowServer;
// the existing UITouch remains bound to TapSpamButtonView and keeps delivering moves/end/cancel. The
// button reappears at its current position when the session ends (tsp_layout_button on pass-through OFF).
static void tsp_park_capture_window(void) {
    if (!gButtonWin) return;
    double size = gCfg.buttonSizePt > 1.0 ? gCfg.buttonSizePt : TSP_DEFAULT_BUTTON_SIZE_PT;
    double px = 0.0, py = 0.0;
    tsp_park_window_origin(size, &px, &py);
    @try { gButtonWin.frame = CGRectMake(px, py, size, size); } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"park window: %@", e];
    }
    // The touch coordinate conversion adds the capture window's current frame origin back: keep the shared
    // snapshot in sync with the parked frame (window-local + frame origin still equals the screen point).
    pthread_mutex_lock(&gLock);
    gShared.winFrameX = px; gShared.winFrameY = py;
    gShared.winFrameW = size; gShared.winFrameH = size;
    gShared.winFrameValid = 1;
    pthread_mutex_unlock(&gLock);
    gWindowRelocated = YES;
    rl_log(@"[tapspam] physical pass-through: parked capture window off-screen at (%.0f,%.0f) size=%.0f (userInteractionEnabled/hidden untouched; existing touch preserved)", px, py, size);
}

// Sync the pass-through state on the tweak queue. Strategies (see TspPassThroughStrategy in TapSpamCore):
//   * simulate (no physical finger): hide the window + userInteractionEnabled=NO (verified working; the
//     button reappears when the simulated session ends),
//   * physical hold: park the capture window off-screen, leaving userInteractionEnabled=YES and hidden=NO
//     so the already-delivered physical UITouch is never cancelled; synthetic taps at the button's old
//     screen location no longer hit the (relocated) window and reach the game/TouchGuard/ESP below,
//   * in both cases the local twin hitTest/pointInside also pass through via gPassThrough, and the remote
//     twin classes (only when the class-name guard passes) get the sched_yield(0) hitTest/pointInside stub.
static void tsp_sync_pass_through(BOOL on, NSString *reason) {
    if (on) {
        BOOL simulated = NO;
        int holding = 0;
        pthread_mutex_lock(&gLock);
        gShared.gate.passThrough = 1;
        holding = gShared.gate.holding ? 1 : 0;
        simulated = (gSimulated || gShared.gate.simulated) ? YES : NO;
        pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 1);
        int strategy = tsp_pass_through_strategy(holding, simulated ? 1 : 0, 1);
        if (gButtonWin) {
            if (strategy == TSP_PT_STRATEGY_SIMULATE_HIDDEN) {
                @try { gButtonWin.userInteractionEnabled = NO; } @catch (id e) {}
                gWindowInteractionDisabled = YES;
                @try { gButtonWin.hidden = YES; } @catch (id e) {}
                gPassThroughWindowHidden = YES;
            } else if (strategy == TSP_PT_STRATEGY_PHYSICAL_RELOCATE) {
                gWindowInteractionDisabled = NO;
                gPassThroughWindowHidden = NO;
                // Keep the window visible and interactive while waiting/dragging: do NOT touch
                // userInteractionEnabled/hidden (that cancels the existing physical UITouch). tsp_tick_spam
                // parks the window right before the first synthetic tap when the long press starts.
            }
        }
        BOOL verified = tsp_remote_set_passthrough(YES);
        int preserves = tsp_pass_through_preserves_physical_touch(strategy);
        rl_log(@"[tapspam] pass-through ON (%@): strategy=%s windowHidden=%d windowNonInteractive=%d windowRelocated=%d physicalHoldPreserved=%d remoteClassOk=%d remoteForced=%d remoteVerified=%d remoteError=%@",
              reason ?: @"", tsp_pass_through_strategy_name(strategy),
              gPassThroughWindowHidden ? 1 : 0, gWindowInteractionDisabled ? 1 : 0, gWindowRelocated ? 1 : 0,
              (preserves && !gWindowInteractionDisabled && !gPassThroughWindowHidden) ? 1 : 0,
              gRemoteClassOk ? 1 : 0, gRemotePassThroughOn ? 1 : 0, verified ? 1 : 0,
              gRemotePassThroughError ?: @"");
        return;
    }
    pthread_mutex_lock(&gLock);
    if (!gShared.gate.holding && !gShared.gate.simulated) gShared.gate.passThrough = 0;
    pthread_mutex_unlock(&gLock);
    atomic_store(&gPassThrough, 0);
    if (gRemoteHitSaved || gRemotePassThroughOn) (void)tsp_remote_set_passthrough(NO);
    if (gButtonWin) {
        if (gWindowRelocated) {
            gWindowRelocated = NO;
            tsp_layout_button();                 // move the capture window back on-screen at the current button centre
        }
        @try {
            if (gWindowInteractionDisabled) {
                gButtonWin.userInteractionEnabled = YES;
                gWindowInteractionDisabled = NO;
            }
            if (gPassThroughWindowHidden) {
                gPassThroughWindowHidden = NO;
                if (gEnabledPref) {
                    gButtonWin.hidden = NO;
                    gButtonShown = YES;
                } else {
                    gButtonWin.hidden = YES;
                    gButtonShown = NO;
                }
            }
        } @catch (id e) {}
    } else {
        gWindowInteractionDisabled = NO;
        gPassThroughWindowHidden = NO;
        gWindowRelocated = NO;
    }
    if (gButtonWin && gEnabledPref) tsp_apply_button_style();
    rl_log(@"[tapspam] pass-through OFF (%@): strategy=idle windowHidden=0 windowNonInteractive=0 windowRelocated=0", reason ?: @"");
}

// ---------------- preferences ----------------
static void tsp_prefs_load(void) {
    TspConfig c;
    tsp_config_defaults(&c);
    gEnabledPref = tsp_pref_bool_key(@"enabled", NO);
    c.buttonSizePt = tsp_pref_number(@"buttonSizePt", TSP_DEFAULT_BUTTON_SIZE_PT);
    NSString *shapeStr = tsp_trim_lower(tsp_pref_shape(@"shape", @"circle"));
    int sh = shapeStr ? tsp_shape_from_string(shapeStr.UTF8String) : -1;
    if (sh >= 0) c.shape = sh;
    c.opacity = tsp_pref_number(@"opacity", TSP_DEFAULT_OPACITY);
    c.longPressDelayMs = tsp_pref_number(@"longPressDelayMs", TSP_DEFAULT_LONG_PRESS_MS);
    c.baseRateHz = tsp_pref_number(@"baseRateHz", TSP_DEFAULT_BASE_RATE_HZ);
    c.maxRateHz = tsp_pref_number(@"maxRateHz", TSP_DEFAULT_MAX_RATE_HZ);
    c.rateTolerancePct = tsp_pref_number(@"rateTolerance", TSP_DEFAULT_RATE_TOLERANCE_PCT);
    c.tapHoldMs = tsp_pref_number(@"tapHoldMs", TSP_DEFAULT_TAP_HOLD_MS);
    c.jitterMs = tsp_pref_number(@"jitterMs", TSP_DEFAULT_JITTER_MS);
    c.dragThresholdPt = tsp_pref_number(@"dragThresholdPt", TSP_DEFAULT_DRAG_THRESHOLD_PT);
    c.maxHoldMs = tsp_pref_number(@"maxHoldMs", TSP_DEFAULT_MAX_HOLD_MS);
    tsp_config_clamp(&c);
    gCfg = c;

    double x = 0.0, y = 0.0;
    BOOL xOk = tsp_obj_double(prefs_get(kTSTweak, @"x"), &x);
    BOOL yOk = tsp_obj_double(prefs_get(kTSTweak, @"y"), &y);
    if (xOk && yOk && isfinite(x) && isfinite(y)) {
        double half = gCfg.buttonSizePt / 2.0;
        if (x < half) x = half;
        if (y < half) y = half;
        if (x > gNatW - half) x = gNatW - half;
        if (y > gNatH - half) y = gNatH - half;
        gButtonNatX = x; gButtonNatY = y;
        gHasSavedPos = YES;
    } else {
        gHasSavedPos = NO;
    }
}

// ---------------- window / button ----------------
static void tsp_retire_object(id object) {
    if (!object) return;
    if (!gRetiredProxies) gRetiredProxies = [NSMutableArray array];
    [gRetiredProxies addObject:object];
}

static void tsp_button_retire(void) {
    if ((gRemoteHitSaved || gRemotePassThroughOn) && tsp_remote_is_usable()) {
        (void)tsp_remote_set_passthrough(NO);
    }
    tsp_remote_reset_state();
    pthread_mutex_lock(&gLock);
    tsp_gate_force_end(&gShared.gate);
    gShared.winFrameValid = 0;
    pthread_mutex_unlock(&gLock);
    if (gButtonWin) tsp_retire_object(gButtonWin);
    if (gButtonView) tsp_retire_object(gButtonView);
    if (gButtonLabel) tsp_retire_object(gButtonLabel);
    if (gButtonSubLabel) tsp_retire_object(gButtonSubLabel);
    gButtonWin = nil; gButtonView = nil; gButtonLabel = nil; gButtonSubLabel = nil;
    gLastWaitPct = -1;
    gButtonShown = NO;
    gButtonWindowSBpid = 0;
    gWindowModeKnown = NO;
    atomic_store(&gPassThrough, 0);
}

static void tsp_drop_stale_button(void) {
    if (gButtonWin && gButtonWindowSBpid && g_inj_sbpid && gButtonWindowSBpid != g_inj_sbpid) {
        rl_log(@"[tapspam] SpringBoard changed (pid %llu -> %llu): dropping stale button references and stopping",
              (unsigned long long)gButtonWindowSBpid, (unsigned long long)g_inj_sbpid);
        if (gFastTimer) { dispatch_source_cancel(gFastTimer); gFastTimer = nil; }
        if (gIdleTimer) { dispatch_source_cancel(gIdleTimer); gIdleTimer = nil; }
        pthread_mutex_lock(&gLock);
        memset(&gShared, 0, sizeof gShared);
        pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 0);
        tsp_machine_end(&gMachine);
        gSessionActive = NO; gSimulated = NO; gPendingDown = NO; gSpamFault = NO;
        tsp_remote_reset_state();
        tsp_button_retire();
    }
    if (gButtonWin && (g_rl_ready == 0 || g_inj_ready == 0)) {
        if (gFastTimer) { dispatch_source_cancel(gFastTimer); gFastTimer = nil; }
        if (gIdleTimer) { dispatch_source_cancel(gIdleTimer); gIdleTimer = nil; }
        pthread_mutex_lock(&gLock);
        memset(&gShared, 0, sizeof gShared);
        pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 0);
        tsp_machine_end(&gMachine);
        gSessionActive = NO; gSimulated = NO; gPendingDown = NO;
        tsp_remote_reset_state();
        tsp_button_retire();
    }
}

static void tsp_apply_button_style(void) {
    if (!gButtonView || !gButtonLabel) return;
    int holding = 0, drag = 0, spam = 0;
    pthread_mutex_lock(&gLock);
    holding = gShared.gate.holding; drag = gShared.dragMode; spam = gShared.spamActive;
    pthread_mutex_unlock(&gLock);
    @try {
        double alpha = tsp_clampd(gCfg.opacity, TSP_MIN_OPACITY, TSP_MAX_OPACITY);
        NSString *text = @"連打";
        double r = 0.10, g = 0.52, b = 1.0;
        if (gSpamFault) { r = 0.55; g = 0.55; b = 0.58; text = @"停止"; }
        else if (drag) { r = 0.18; g = 0.78; b = 0.45; text = @"移動"; }
        else if (spam || tsp_machine_spamming(&gMachine)) { r = 1.0; g = 0.22; b = 0.16; text = @"連打中"; }
        else if (holding) { r = 1.0; g = 0.62; b = 0.10; text = @"待機"; }
        if (holding) alpha = fmin(1.0, alpha + 0.15);
        gButtonView.backgroundColor = [UIColor colorWithRed:r green:g blue:b alpha:alpha];
        gButtonLabel.text = text;
        double fs = fmax(11.0, fmin(26.0, gCfg.buttonSizePt * 0.19));
        @try { gButtonLabel.font = [UIFont boldSystemFontOfSize:fs]; } @catch (id e) {}
        if (gButtonSubLabel) {
            // Sub-label: tells a first-time user that the button is a long-press button, shows the long-press
            // progress while waiting, and explains the next action in every state.
            NSString *sub = @"長押しで連打";
            if (gSpamFault) sub = @"指を離してね";
            else if (drag) sub = @"離して移動";
            else if (spam || tsp_machine_spamming(&gMachine)) sub = @"指を離すと停止";
            else if (holding) { sub = (gLastWaitPct >= 0) ? [NSString stringWithFormat:@"長押し %d%%", gLastWaitPct] : @"長押し…"; }
            gButtonSubLabel.text = sub;
            double sfs = fmax(8.0, fmin(12.0, gCfg.buttonSizePt * 0.15));
            @try { gButtonSubLabel.font = [UIFont systemFontOfSize:sfs weight:UIFontWeightSemibold]; } @catch (id e2) {}
        }
    } @catch (id e) {}
}

static void tsp_update_wait_progress(double now) {
    if (!gButtonSubLabel || !gSessionActive) return;
    if (gMachine.state != TSP_STATE_WAITING) return;
    double delay = gCfg.longPressDelayMs > 0.0 ? gCfg.longPressDelayMs : TSP_DEFAULT_LONG_PRESS_MS;
    double elapsed = (now - gMachine.pressStartAt) * 1000.0;
    if (!isfinite(elapsed) || elapsed < 0.0) elapsed = 0.0;
    int pct = (int)(elapsed * 100.0 / delay);
    if (pct < 0) pct = 0;
    if (pct > 99) pct = 99;
    if (gLastWaitPct >= 0 && pct / 5 == gLastWaitPct / 5) return;
    gLastWaitPct = pct;
    @try { gButtonSubLabel.text = [NSString stringWithFormat:@"長押し %d%%", pct]; } @catch (id e) {}
}

static BOOL tsp_button_ensure(void) {
    if (gButtonWin && gButtonView && gButtonLabel && gButtonSubLabel) return YES;
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return NO;
    @try {
        UIWindowScene *scene = tsp_active_scene();
        TapSpamButtonWindow *window = nil;
        if (scene) { @try { window = [[TapSpamButtonWindow alloc] initWithWindowScene:scene]; } @catch (id e) { window = nil; } }
        if (!window) { @try { window = [[TapSpamButtonWindow alloc] initWithFrame:[UIScreen mainScreen].bounds]; } @catch (id e) { window = nil; } }
        if (!window) { gLastError = @"TapSpamButtonWindow could not be created"; return NO; }
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + kTSWindowLevelOffset;
        window.userInteractionEnabled = YES;
        window.hidden = YES;
        double size = gCfg.buttonSizePt;
        TapSpamButtonView *view = [[TapSpamButtonView alloc] initWithFrame:CGRectMake(0, 0, size, size)];
        if (!view) { @try { window.hidden = YES; } @catch (id e) {} gLastError = @"TapSpamButtonView could not be created"; return NO; }
        view.backgroundColor = [UIColor colorWithRed:0.10 green:0.52 blue:1.0 alpha:gCfg.opacity];
        view.opaque = NO;
        view.userInteractionEnabled = YES;
        view.multipleTouchEnabled = NO;
        view.layer.masksToBounds = YES;
        view.layer.cornerRadius = tsp_corner_radius(gCfg.shape, size);
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(6, 6, size - 12, size - 12)];
        label.backgroundColor = [UIColor clearColor];
        label.text = @"連打";
        label.textColor = [UIColor whiteColor];
        label.font = [UIFont boldSystemFontOfSize:fmax(11.0, fmin(26.0, size * 0.19))];
        label.textAlignment = NSTextAlignmentCenter;
        label.numberOfLines = 1;
        label.adjustsFontSizeToFitWidth = YES;
        label.minimumScaleFactor = 0.5;
        label.userInteractionEnabled = NO;
        label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [view addSubview:label];
        UILabel *subLabel = [[UILabel alloc] initWithFrame:CGRectMake(4, size * 0.62, size - 8, size * 0.28)];
        subLabel.backgroundColor = [UIColor clearColor];
        subLabel.text = @"長押しで連打";
        subLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.92];
        subLabel.font = [UIFont systemFontOfSize:fmax(8.0, fmin(12.0, size * 0.15)) weight:UIFontWeightSemibold];
        subLabel.textAlignment = NSTextAlignmentCenter;
        subLabel.numberOfLines = 1;
        subLabel.adjustsFontSizeToFitWidth = YES;
        subLabel.minimumScaleFactor = 0.5;
        subLabel.userInteractionEnabled = NO;
        subLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [view addSubview:subLabel];
        [window addSubview:view];
        gButtonWin = window; gButtonView = view; gButtonLabel = label; gButtonSubLabel = subLabel;
        gButtonWindowSBpid = g_inj_sbpid;
        gWindowModeKnown = NO; gWindowMode = 0;
        gButtonShown = NO;
        tsp_remote_reset_state();
        (void)tsp_remote_capture();
        @try { rl_when_app_gone(window, @selector(setHidden:), YES); } @catch (id e) {}
        rl_log(@"[tapspam] button created: class=TapSpamButtonWindow level=%.0f size=%.0f shape=%s",
              UIWindowLevelAlert + kTSWindowLevelOffset, size, tsp_shape_name(gCfg.shape));
        return YES;
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"button create: %@", e];
        rl_log(@"[tapspam] button create failed: %@", e);
        tsp_button_retire();
        return NO;
    }
}

static void tsp_layout_button(void) {
    if (!gButtonWin || !gButtonView || !gButtonLabel || !gButtonSubLabel) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) return;
    if (!gHaveGeometry) return;
    @try {
        if (!gWindowModeKnown) {
            CGRect wb = gButtonWin.bounds;
            if (wb.size.width <= 1.0 || wb.size.height <= 1.0) return;
            gWindowMode = (int)ti_window_mode(wb.size.width, wb.size.height, gNatW, gNatH);
            gWindowModeKnown = YES;
            rl_log(@"[tapspam] button window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)",
                  gWindowMode == (int)TI_WINDOW_ROTATED ? "rotated" : "natural",
                  (double)wb.size.width, (double)wb.size.height, gNatW, gNatH);
        }
        double lw = 0.0, lh = 0.0;
        ti_logical_size(gRotation, gNatW, gNatH, &lw, &lh);
        double size = tsp_clampd(gCfg.buttonSizePt, TSP_MIN_BUTTON_SIZE_PT, TSP_MAX_BUTTON_SIZE_PT);
        double ux = 0.0, uy = 0.0;
        if (!gHasSavedPos) {
            tsp_default_button_center(lw, lh, size, &ux, &uy);
            ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY);
        } else {
            ti_natural_to_logical(gRotation, gNatW, gNatH, gButtonNatX, gButtonNatY, &ux, &uy);
            tsp_clamp_button_center(ux, uy, lw, lh, size, &ux, &uy);
            ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY);
        }
        gButtonUx = ux; gButtonUy = uy;
        if (gWindowRelocated) {
            // Physical hold: the capture window is parked off-screen and must stay there until the finger is
            // released. Update only the logical button geometry (drag/spam range/status); keep the shared
            // window frame equal to the parked frame so touches moving on the existing view still convert
            // back to the right screen/upright coordinates.
            pthread_mutex_lock(&gLock);
            gShared.natW = gNatW; gShared.natH = gNatH; gShared.rotation = gRotation; gShared.winMode = gWindowMode;
            gShared.buttonUx = ux; gShared.buttonUy = uy;
            gShared.dragThresholdPt = gCfg.dragThresholdPt; gShared.sizePt = size;
            pthread_mutex_unlock(&gLock);
            atomic_store(&gTSShapeAtomic, gCfg.shape);
            atomic_store(&gTSSizeMilliPt, (int)lround(size * 100.0));
            tsp_apply_button_style();
            return;
        }
        double wx = ux, wy = uy;
        if (gWindowMode == (int)TI_WINDOW_NATURAL) { wx = gButtonNatX; wy = gButtonNatY; }
        CGRect wf = CGRectMake(wx - size / 2.0, wy - size / 2.0, size, size);
        gButtonWin.frame = wf;
        gButtonView.frame = CGRectMake(0.0, 0.0, size, size);
        gButtonLabel.frame = CGRectMake(4.0, size * 0.20, size - 8.0, size * 0.50);
        gButtonSubLabel.frame = CGRectMake(4.0, size * 0.62, size - 8.0, size * 0.28);
        gButtonView.layer.cornerRadius = tsp_corner_radius(gCfg.shape, size);
        pthread_mutex_lock(&gLock);
        gShared.natW = gNatW; gShared.natH = gNatH; gShared.rotation = gRotation;
        gShared.winMode = gWindowMode;
        gShared.winFrameX = wf.origin.x; gShared.winFrameY = wf.origin.y;
        gShared.winFrameW = wf.size.width; gShared.winFrameH = wf.size.height;
        gShared.winFrameValid = 1;
        gShared.buttonUx = ux; gShared.buttonUy = uy;
        gShared.dragThresholdPt = gCfg.dragThresholdPt; gShared.sizePt = size;
        pthread_mutex_unlock(&gLock);
        atomic_store(&gTSShapeAtomic, gCfg.shape);
        atomic_store(&gTSSizeMilliPt, (int)lround(size * 100.0));
        tsp_apply_button_style();
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"button layout: %@", e];
        rl_log(@"[tapspam] button layout error: %@", e);
    }
}

static BOOL tsp_button_show(BOOL show) {
    if (show) {
        if (!gEnabledPref) {
            if (gButtonWin) { @try { gButtonWin.hidden = YES; } @catch (id e) {} gButtonShown = NO; }
            tsp_idle_timer_stop();
            return NO;
        }
        if (!tsp_button_ensure()) return NO;
        tsp_refresh_geometry();
        if (!gHaveGeometry) return NO;
        tsp_layout_button();
        @try {
            gButtonWin.hidden = NO;
            gButtonShown = YES;
            tsp_apply_button_style();
            tsp_idle_timer_start();
            return YES;
        } @catch (id e) {
            gLastError = [NSString stringWithFormat:@"button show: %@", e];
            gButtonShown = NO;
            return NO;
        }
    }
    if (gButtonWin && gButtonView) {
        if (gRemotePassThroughOn || gWindowInteractionDisabled || gPassThroughWindowHidden || gWindowRelocated || atomic_load(&gPassThrough)) {
            tsp_sync_pass_through(NO, @"hide");
        }
    }
    if (gButtonWin) { @try { gButtonWin.hidden = YES; } @catch (id e) {} }
    gButtonShown = NO;
    tsp_idle_timer_stop();
    atomic_store(&gPassThrough, 0);
    return YES;
}

// ---------------- touch callbacks (SpringBoard hooked thread) ----------------
static int tsp_pass_through_now(void) {
    return atomic_load(&gPassThrough) != 0 ? 1 : 0;
}

static BOOL tsp_touch_local_to_upright(UITouch *t, double *ux, double *uy) {
    double natW = 0.0, natH = 0.0, fx = 0.0, fy = 0.0;
    int rot = 0, mode = 0, valid = 0;
    pthread_mutex_lock(&gLock);
    natW = gShared.natW; natH = gShared.natH; rot = gShared.rotation; mode = gShared.winMode;
    fx = gShared.winFrameX; fy = gShared.winFrameY; valid = gShared.winFrameValid;
    pthread_mutex_unlock(&gLock);
    if (!valid || !(natW > 1.0) || !(natH > 1.0)) return NO;
    CGPoint p = CGPointZero;
    BOOL ok = NO;
    @try {
        p = [t locationInView:nil];
        if (isfinite(p.x) && isfinite(p.y)) ok = YES;
    } @catch (id e) { ok = NO; }
    if (!ok) {
        @try {
            p = [t preciseLocationInView:nil];
            if (isfinite(p.x) && isfinite(p.y)) ok = YES;
        } @catch (id e) { ok = NO; }
    }
    if (!ok) return NO;
    double nx = 0.0, ny = 0.0;
    ti_window_local_to_natural((TiWindowMode)mode, rot, natW, natH, fx, fy, p.x, p.y, &nx, &ny, ux, uy);
    return (isfinite(*ux) && isfinite(*uy)) ? YES : NO;
}

static void tsp_schedule_drag_layout(void) {
    if (atomic_exchange(&gDragLayoutPending, 1) == 0) {
        dispatch_async(rl_tweak_queue(), ^{
            @try {
                while (atomic_exchange(&gDragLayoutPending, 0)) {
                    if (!gButtonWin || !gButtonView || !gHaveGeometry) break;
                    double ux = 0.0, uy = 0.0;
                    pthread_mutex_lock(&gLock);
                    ux = gShared.buttonUx; uy = gShared.buttonUy;
                    pthread_mutex_unlock(&gLock);
                    double lw = 0.0, lh = 0.0;
                    ti_logical_size(gRotation, gNatW, gNatH, &lw, &lh);
                    tsp_clamp_button_center(ux, uy, lw, lh, gCfg.buttonSizePt, &ux, &uy);
                    gButtonUx = ux; gButtonUy = uy;
                    ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY);
                    gHasSavedPos = YES;
                    tsp_layout_button();
                }
            } @catch (id e) { gLastError = [NSString stringWithFormat:@"drag layout: %@", e]; }
        });
    }
}

// Stable identity of a remote UITouch (the remote object pointer behind its RLProxy). Used by the touch
// gate so only the physical finger that started a session can move/end it; synthetic taps from TouchInject
// are different UITouch objects and are ignored even if one ever reaches the view's touch handlers.
static uint64_t tsp_touch_remote_id(UITouch *t) {
    if (!t) return 0;
    RLProxy *p = rl_as_proxy(t);
    return p ? p.remote : 0;
}

// Pick the touch we care about from a touches set: the one matching activeId when known (moves/ends),
// otherwise the first one (touchesBegan).
static UITouch *tsp_select_touch(NSSet *touches, uint64_t activeId, uint64_t *outId) {
    if (outId) *outId = 0;
    UITouch *first = nil;
    uint64_t firstId = 0;
    @try {
        if (!([touches isKindOfClass:NSSet.class] || [touches isKindOfClass:NSArray.class])) return nil;
        for (id obj in touches) {
            UITouch *t = (UITouch *)obj;
            uint64_t rid = tsp_touch_remote_id(t);
            if (!first) { first = t; firstId = rid; }
            if (activeId != 0 && rid == activeId) {
                if (outId) *outId = rid;
                return t;
            }
        }
    } @catch (id e) {}
    if (outId) *outId = firstId;
    return first;
}

static void tsp_handle_touches(NSSet *touches, int phase) {
    @try {
        if (phase == 0) atomic_fetch_add(&gTouchBeganTotal, 1);
        else if (phase == 2) atomic_fetch_add(&gTouchEndedTotal, 1);
        else if (phase == 3) atomic_fetch_add(&gTouchCancelledTotal, 1);
        uint64_t activeId = 0;
        if (phase != 0) {
            pthread_mutex_lock(&gLock);
            activeId = gShared.gate.activeTouchId;
            pthread_mutex_unlock(&gLock);
        }
        uint64_t tid = 0;
        UITouch *touch = tsp_select_touch(touches, activeId, &tid);
        if (!touch) return;
        double ux = 0.0, uy = 0.0;
        BOOL got = tsp_touch_local_to_upright(touch, &ux, &uy);
        if (phase == 0) {                                    // touchesBegan
            if (!got) return;
            int gen = 0;
            pthread_mutex_lock(&gLock);
            // Reject new touches while a physical/simulated session or pass-through is active (the touch gate
            // counts them; synthetic taps must never create an extra session/short press).
            if (!tsp_gate_begin(&gShared.gate, tid)) { pthread_mutex_unlock(&gLock); return; }
            gShared.sessionGen++;
            gen = gShared.sessionGen;
            gShared.dragMode = 0; gShared.spamActive = 0;
            gShared.pressUx = ux; gShared.pressUy = uy;
            gShared.touchUx = ux; gShared.touchUy = uy;
            gShared.grabUx = gShared.buttonUx - ux;
            gShared.grabUy = gShared.buttonUy - uy;
            pthread_mutex_unlock(&gLock);
            atomic_store(&gPassThrough, 1);                  // new touches (synthetic taps) pass through from now on
            double u0 = ux, v0 = uy;
            dispatch_async(rl_tweak_queue(), ^{
                @try { tsp_begin_session(gen, u0, v0, NO, 0.0); } @catch (id e) { gLastError = [NSString stringWithFormat:@"begin: %@", e]; }
            });
            return;
        }
        if (phase == 1) {                                    // touchesMoved
            if (!got) return;
            BOOL needLayout = NO;
            pthread_mutex_lock(&gLock);
            // Only the physical touch that started the session may move/drag it.
            if (!tsp_gate_move(&gShared.gate, tid)) { pthread_mutex_unlock(&gLock); return; }
            gShared.touchUx = ux; gShared.touchUy = uy;
            if (gShared.spamActive) {
                // while spamming the button must not move and movement is ignored
                pthread_mutex_unlock(&gLock);
                return;
            }
            if (!gShared.dragMode) {
                double dx = ux - gShared.pressUx, dy = uy - gShared.pressUy;
                double th = gShared.dragThresholdPt > 0.0 ? gShared.dragThresholdPt : TSP_DEFAULT_DRAG_THRESHOLD_PT;
                if (dx * dx + dy * dy > th * th) gShared.dragMode = 1;
            }
            if (gShared.dragMode) {
                int rot = gShared.rotation; double natW = gShared.natW, natH = gShared.natH;
                double grabUx = gShared.grabUx, grabUy = gShared.grabUy;
                double size = gShared.sizePt > 0.0 ? gShared.sizePt : TSP_DEFAULT_BUTTON_SIZE_PT;
                pthread_mutex_unlock(&gLock);
                double lw = 0.0, lh = 0.0;
                ti_logical_size(rot, natW, natH, &lw, &lh);
                double nx = 0.0, ny = 0.0;
                tsp_clamp_button_center(ux + grabUx, uy + grabUy, lw, lh, size, &nx, &ny);
                pthread_mutex_lock(&gLock);
                if (gShared.gate.holding && gShared.dragMode) {
                    gShared.buttonUx = nx; gShared.buttonUy = ny;
                    needLayout = YES;
                }
                pthread_mutex_unlock(&gLock);
                if (needLayout) tsp_schedule_drag_layout();
            } else {
                pthread_mutex_unlock(&gLock);
            }
            return;
        }
        // touchesEnded (2) / touchesCancelled (3)
        int gen = 0, wasDrag = 0, wasSpam = 0, wasSim = 0, accepted = 0;
        pthread_mutex_lock(&gLock);
        wasDrag = gShared.dragMode; wasSpam = gShared.spamActive;
        // Only the owner physical touch may end the session; simulated holds ignore all touch ends and
        // synthetic/other touches are rejected (counted, state unchanged).
        accepted = tsp_gate_end(&gShared.gate, tid, phase == 3, &wasSim);
        if (!accepted) { pthread_mutex_unlock(&gLock); return; }
        if (got) { gShared.touchUx = ux; gShared.touchUy = uy; }
        gen = gShared.sessionGen;
        gShared.dragMode = 0;
        pthread_mutex_unlock(&gLock);
        if (!wasSpam && !wasSim) atomic_store(&gPassThrough, 0);    // no synthetic tap pending -> release at once
        NSString *reason = (phase == 3) ? @"touch_cancelled" : (wasDrag ? @"drag_end" : @"released");
        dispatch_async(rl_tweak_queue(), ^{
            @try { tsp_end_session(gen, reason); } @catch (id e) { gLastError = [NSString stringWithFormat:@"end: %@", e]; }
        });
    } @catch (id e) {
        // Never let an exception escape into SpringBoard's touch delivery.
    }
}

// ---------------- timers / spam engine (tweak queue) ----------------
static void tsp_idle_timer_start(void) {
    if (gIdleTimer || !gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return;
    dispatch_source_t t = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
    if (!t) { gLastError = @"TapSpam idle timer could not be created"; return; }
    dispatch_source_set_timer(t, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kTSIdleTimerSec * NSEC_PER_SEC)),
                              (uint64_t)(kTSIdleTimerSec * NSEC_PER_SEC), (uint64_t)(50 * NSEC_PER_MSEC));
    dispatch_source_set_event_handler(t, ^{ tsp_tick_idle(); });
    dispatch_resume(t);
    gIdleTimer = t;
}

static void tsp_idle_timer_stop(void) {
    if (gIdleTimer) { dispatch_source_cancel(gIdleTimer); gIdleTimer = nil; }
}

static void tsp_fast_timer_start(void) {
    if (gFastTimer || !gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return;
    dispatch_source_t t = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
    if (!t) { gLastError = @"TapSpam spam timer could not be created"; return; }
    dispatch_source_set_timer(t, dispatch_time(DISPATCH_TIME_NOW, 0),
                              (uint64_t)(kTSFastTimerSec * NSEC_PER_SEC), (uint64_t)(300 * NSEC_PER_USEC));
    dispatch_source_set_event_handler(t, ^{ tsp_tick_spam(); });
    dispatch_resume(t);
    gFastTimer = t;
}

static void tsp_fast_timer_stop(void) {
    if (gFastTimer) { dispatch_source_cancel(gFastTimer); gFastTimer = nil; }
}

static void tsp_persist_position(void) {
    @try {
        prefs_set(kTSTweak, @"x", [NSString stringWithFormat:@"%.1f", gButtonNatX]);
        prefs_set(kTSTweak, @"y", [NSString stringWithFormat:@"%.1f", gButtonNatY]);
        gHasSavedPos = YES;
        tsp_reset_measurements();
    } @catch (id e) {}
}

// Release a pending synthetic down with TouchInject (cancel -> up, TapSpam finger id 5 only) and keep
// down/up counters balanced when the release succeeds. Never uses cancel_all or bks_send.
static void tsp_release_pending(NSString *reason) {
    BOOL machinePending = tsp_machine_pending_down(&gMachine) ? YES : NO;
    if (!gPendingDown && !machinePending) return;
    double px = gPendingUx, py = gPendingUy;
    BOOL wasDown = gPendingDown;
    gPendingDown = NO;
    NSString *err = nil;
    BOOL ok = NO;
    @try {
        NSDictionary *c = touchinject_phase(@"cancel", px, py, TI_FINGER_ID_TAPSPAM, @"upright", nil);
        ok = [c[@"ok"] boolValue];
        if (!ok) {
            err = c[@"error"] ?: @"cancel failed";
            NSDictionary *u = touchinject_phase(@"up", px, py, TI_FINGER_ID_TAPSPAM, @"upright", nil);
            ok = [u[@"ok"] boolValue];
            if (!ok) err = u[@"error"] ?: err;
        }
        if (!ok) {
            gUpFails += 1;
            gFailures += 1;
            gLastError = [NSString stringWithFormat:@"pending release FAILED (%@): cancel/up failed (%@); no all-finger cancel fallback", reason ?: @"", err ?: @"failed"];
            rl_log(@"[tapspam] pending release FAILED (%@): %@", reason ?: @"", gLastError);
        }
    } @catch (id e) {
        gFailures += 1;
        gLastError = [NSString stringWithFormat:@"pending release exception (%@): %@", reason ?: @"", e];
        rl_log(@"[tapspam] pending release exception: %@", e);
    }
    if (ok && wasDown) {
        gUps += 1;
        gCancels += 1;
        rl_log(@"[tapspam] pending release ok (%@) at (%.1f, %.1f)", reason ?: @"", px, py);
    }
    gLastRecord = nil;
    gLastDownAt = 0.0;
}

static void tsp_do_tap_down(double now) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return;
    double lw = 0.0, lh = 0.0;
    ti_logical_size(gRotation, gNatW, gNatH, &lw, &lh);
    double ux = 0.0, uy = 0.0;
    if (!tsp_pick_tap_point(gCfg.shape, gButtonUx, gButtonUy, gCfg.buttonSizePt, lw, lh, tsp_rand01(), tsp_rand01(), &ux, &uy)) {
        gFailures += 1;
        gConsecutiveFailures += 1;
        gLastError = @"tsp_pick_tap_point failed";
        tsp_machine_down_failed(&gMachine, now);
        if (gConsecutiveFailures >= kTSMaxConsecutiveDownFailures) { gSpamFault = YES; tsp_finish_spam(@"pick_failed"); }
        return;
    }
    NSDictionary *r = touchinject_phase(@"down", ux, uy, TI_FINGER_ID_TAPSPAM, @"upright", nil);
    if (![r[@"ok"] boolValue]) {
        gFailures += 1;
        gConsecutiveFailures += 1;
        gLastError = [NSString stringWithFormat:@"tap down failed: %@", r[@"error"] ?: @""];
        tsp_machine_down_failed(&gMachine, now);
        rl_log(@"[tapspam] tap down failed #%d: %@", gConsecutiveFailures, gLastError);
        if (gConsecutiveFailures >= kTSMaxConsecutiveDownFailures) { gSpamFault = YES; tsp_finish_spam(@"down_failures"); }
        return;
    }
    gConsecutiveFailures = 0;
    gDowns += 1;
    if (gLastDownAt > 0.0) {
        double iv = (now - gLastDownAt) * 1000.0;
        if (isfinite(iv) && iv > 0.0 && iv < 60000.0) tsp_push_sample(gIntervalSamples, &gIntervalSampleCount, kTSMaxSamples, iv);
    }
    gLastDownAt = now;
    gPendingDown = YES;
    gPendingUx = ux; gPendingUy = uy; gPendingDownAt = now;
    pthread_mutex_lock(&gLock);
    gShared.spamActive = 1;
    pthread_mutex_unlock(&gLock);
    double nx = 0.0, ny = 0.0;
    ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &nx, &ny);
    gPointSeq += 1;
    tsp_push_point_sample(ux, uy);
    NSMutableDictionary *rec = [NSMutableDictionary dictionaryWithObjectsAndKeys:
                                @(ux), @"uprightX", @(uy), @"uprightY",
                                @(nx), @"naturalX", @(ny), @"naturalY",
                                @(now), @"at", @(gPointSeq), @"index", @(0.0), @"holdMs", nil];
    if (!gLastPoints) gLastPoints = [NSMutableArray array];
    [gLastPoints addObject:rec];
    while ((int)gLastPoints.count > kTSMaxLastPoints) [gLastPoints removeObjectAtIndex:0];
    gLastRecord = rec;
    gLastPoint = [rec copy];
    long long tapNo = gDowns;
    if (tapNo <= 10 || tapNo % 15 == 0) {
        rl_log(@"[tapspam] tap #%lld down upright=(%.1f,%.1f) natural=(%.1f,%.1f) buttonUpright=(%.1f,%.1f) size=%.0f shape=%s interval=%.1fms",
              tapNo, ux, uy, nx, ny, gButtonUx, gButtonUy, gCfg.buttonSizePt, tsp_shape_name(gCfg.shape), gMachine.lastIntervalMs);
    }
    tsp_apply_button_style();
}

static void tsp_do_tap_up(double now) {
    if (!gPendingDown) {
        gFailures += 1;
        gLastError = @"tap up without a pending down";
        return;
    }
    double ux = gPendingUx, uy = gPendingUy;
    double holdMs = (now - gPendingDownAt) * 1000.0;
    if (!isfinite(holdMs) || holdMs < 0.0) holdMs = 0.0;
    NSDictionary *r = touchinject_phase(@"up", ux, uy, TI_FINGER_ID_TAPSPAM, @"upright", nil);
    if ([r[@"ok"] boolValue]) {
        gUps += 1;
        gTaps += 1;
        tsp_push_sample(gHoldSamples, &gHoldSampleCount, kTSMaxSamples, holdMs);
        if (gLastRecord) {
            gLastRecord[@"holdMs"] = @(holdMs);
            gLastPoint = [gLastRecord copy];
        }
        gPendingDown = NO;
        gLastRecord = nil;
        gLastUpAt = now;
        return;
    }
    // Up failed: release via a per-finger cancel (TapSpam finger id 5 only; never cancel_all so physical
    // fingers and other synthetic owners are untouched), then stop the spam loop safely.
    NSString *upErr = r[@"error"] ?: @"up failed";
    gFailures += 1;
    gUpFails += 1;
    gLastError = [NSString stringWithFormat:@"tap up failed: %@", upErr];
    rl_log(@"[tapspam] tap up failed: %@ -> emergency cancel", upErr);
    BOOL rel = NO;
    @try {
        NSDictionary *c = touchinject_phase(@"cancel", ux, uy, TI_FINGER_ID_TAPSPAM, @"upright", nil);
        rel = [c[@"ok"] boolValue];
        if (!rel) {
            gLastError = [NSString stringWithFormat:@"tap up failed (%@) and cancel failed (%@); no all-finger cancel fallback", upErr, c[@"error"] ?: @"cancel failed"];
        }
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"tap up failed (%@) and cancel exception: %@", upErr, e];
    }
    if (rel) { gUps += 1; gCancels += 1; }
    gPendingDown = NO;
    gLastRecord = nil;
    gLastDownAt = 0.0;
    gSpamFault = YES;
    tsp_finish_spam(@"up_failed");
}

static void tsp_finish_spam(NSString *reason) {
    gMachine.state = TSP_STATE_SPAM_STOPPED;
    BOOL stillHeld = NO;
    pthread_mutex_lock(&gLock);
    gShared.spamActive = 0;
    stillHeld = gShared.gate.holding != 0;
    if (!stillHeld) gShared.gate.passThrough = 0;
    pthread_mutex_unlock(&gLock);
    tsp_fast_timer_stop();
    // A physical finger may still be down: keep pass-through ON until that owner touch ends (so new
    // synthetic taps cannot hit the button while the finger is held); simulated/ended sessions turn it off.
    if (!stillHeld) tsp_sync_pass_through(NO, reason ?: @"finish_spam");
    tsp_apply_button_style();
    rl_log(@"[tapspam] spam stopped: reason=%@ taps=%lld downs=%lld ups=%lld fault=%d stillHeld=%d windowRelocated=%d windowNonInteractive=%d windowHidden=%d",
          reason ?: @"", gTaps, gDowns, gUps, gSpamFault ? 1 : 0, stillHeld ? 1 : 0,
          gWindowRelocated ? 1 : 0, gWindowInteractionDisabled ? 1 : 0, gPassThroughWindowHidden ? 1 : 0);
    if (gSimulated) {
        int gen = 0;
        pthread_mutex_lock(&gLock); gen = gShared.sessionGen; pthread_mutex_unlock(&gLock);
        tsp_end_session(gen, reason ?: @"simulated_done");
    }
}

static void tsp_begin_session(int gen, double ux, double uy, BOOL simulated, double durationMs) {
    if (!gInstalled) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        atomic_store(&gPassThrough, 0);
        return;
    }
    BOOL valid = NO;
    pthread_mutex_lock(&gLock);
    valid = (gShared.sessionGen == gen && gShared.gate.holding != 0 &&
             ((gShared.gate.simulated != 0) == (simulated ? YES : NO)));
    pthread_mutex_unlock(&gLock);
    if (!valid) {
        pthread_mutex_lock(&gLock);
        if (gShared.sessionGen == gen) {
            tsp_gate_force_end(&gShared.gate);
            gShared.dragMode = 0; gShared.spamActive = 0;
        }
        pthread_mutex_unlock(&gLock);
        tsp_sync_pass_through(NO, @"begin_invalid");
        return;
    }
    if (gPendingDown || tsp_machine_pending_down(&gMachine)) {
        tsp_release_pending(@"stale_before_begin");
    }
    tsp_drop_stale_button();
    if (!gButtonWin && gEnabledPref) {
        if (!tsp_button_show(YES)) { tsp_sync_pass_through(NO, @"begin_no_window"); return; }
    }
    if (!gHaveGeometry) tsp_refresh_geometry();
    if (gButtonWin) tsp_layout_button();
    double now = CACurrentMediaTime();
    gSimulated = simulated;
    gSimulatedUntil = simulated ? (now + durationMs / 1000.0) : 0.0;
    gSessionActive = YES;
    gSpamFault = NO;
    gConsecutiveFailures = 0;
    gPendingDown = NO;
    gLastDownAt = 0.0;
    gLastWaitPct = -1;
    gLastRecord = nil;
    gSessionStartDowns = gMachine.downCount;
    gSessionStartUps = gMachine.upCount;
    tsp_reset_measurements();
    if (simulated) { ux = gButtonUx; uy = gButtonUy; }
    tsp_machine_begin(&gMachine, now, ux, uy, &gCfg);
    gSessions += 1;
    gLastStartAt = now;
    gLastStopReason = nil;
    gLastAction = @"begin";
    pthread_mutex_lock(&gLock);
    gShared.spamActive = 0;
    if (simulated) {
        gShared.pressUx = gButtonUx; gShared.pressUy = gButtonUy;
        gShared.touchUx = gButtonUx; gShared.touchUy = gButtonUy;
        gShared.grabUx = 0.0; gShared.grabUy = 0.0;
    }
    pthread_mutex_unlock(&gLock);
    tsp_sync_pass_through(YES, simulated ? @"simulate" : @"hold");
    tsp_apply_button_style();
    tsp_fast_timer_start();
    rl_log(@"[tapspam] session begin: gen=%d simulated=%d point=(%.1f,%.1f) delay=%.0fms base=%.1fHz max=%.1fHz tol=%.0f%% hold=%.0fms size=%.0f shape=%s button=(%.1f,%.1f)",
          gen, simulated ? 1 : 0, ux, uy, gCfg.longPressDelayMs, gCfg.baseRateHz, gCfg.maxRateHz,
          gCfg.rateTolerancePct, gCfg.tapHoldMs, gCfg.buttonSizePt, tsp_shape_name(gCfg.shape), gButtonUx, gButtonUy);
}

static void tsp_end_session(int gen, NSString *reason) {
    if (!gInstalled) return;
    BOOL wasDragging = NO, wasSpam = NO, wasSimulated = NO;
    int curGen = 0;
    BOOL relocatedAtStop = gWindowRelocated;
    BOOL nonInteractiveAtStop = gWindowInteractionDisabled;
    BOOL hiddenAtStop = gPassThroughWindowHidden;
    BOOL remotePassAtStop = gRemotePassThroughOn;
    const char *strategyAtStop = tsp_pass_through_strategy_name(
        relocatedAtStop ? TSP_PT_STRATEGY_PHYSICAL_RELOCATE :
        (hiddenAtStop ? TSP_PT_STRATEGY_SIMULATE_HIDDEN : TSP_PT_STRATEGY_IDLE));
    pthread_mutex_lock(&gLock);
    curGen = gShared.sessionGen;
    if (gen != 0 && curGen != gen) { pthread_mutex_unlock(&gLock); return; }
    wasDragging = gShared.dragMode != 0;
    wasSpam = gShared.spamActive != 0;
    wasSimulated = gShared.gate.simulated != 0;
    tsp_gate_force_end(&gShared.gate);
    gShared.dragMode = 0; gShared.spamActive = 0;
    gShared.sessionGen++;
    pthread_mutex_unlock(&gLock);
    tsp_fast_timer_stop();
    BOOL wasSpammingState = (tsp_machine_spamming(&gMachine) || gMachine.state == TSP_STATE_SPAM_STOPPED) ? YES : NO;
    BOOL pendingMachine = tsp_machine_end(&gMachine) ? YES : NO;
    if (pendingMachine || gPendingDown) {
        if (g_rl_ready && g_inj_ready) tsp_release_pending(reason.length ? reason : @"session_end");
        else { gPendingDown = NO; gLastRecord = nil; gLastDownAt = 0.0; }
    }
    BOOL hadSpamInSession = wasSpam || wasSpammingState || ((gMachine.downCount - gSessionStartDowns) > 0);
    if (wasDragging) {
        gDrags += 1;
        tsp_persist_position();
    } else if (!hadSpamInSession && gen != 0 && !wasSimulated) {
        gShortPresses += 1;
    }
    tsp_sync_pass_through(NO, reason.length ? reason : @"session_end");
    gSimulated = NO;
    gSimulatedUntil = 0.0;
    gSessionActive = NO;
    gSpamFault = NO;
    gLastStopAt = CACurrentMediaTime();
    gLastStopReason = reason.length ? [reason copy] : @"";
    gLastAction = @"end";
    tsp_apply_button_style();
    long long downDelta = gMachine.downCount - gSessionStartDowns;
    long long upDelta = gMachine.upCount - gSessionStartUps;
    double durationMs = (gLastStartAt > 0.0 && gLastStopAt >= gLastStartAt) ? (gLastStopAt - gLastStartAt) * 1000.0 : 0.0;
    NSDictionary *summary = @{
        @"at": @(gLastStopAt), @"gen": @(gen), @"reason": reason.length ? reason : @"",
        @"simulated": @(wasSimulated ? YES : NO), @"drag": @(wasDragging ? YES : NO),
        @"spam": @(wasSpam ? YES : NO), @"hadSpam": @(hadSpamInSession ? YES : NO),
        @"strategyAtStop": @(strategyAtStop),
        @"windowRelocatedAtStop": @(relocatedAtStop ? YES : NO),
        @"windowNonInteractiveAtStop": @(nonInteractiveAtStop ? YES : NO),
        @"windowHiddenAtStop": @(hiddenAtStop ? YES : NO),
        @"remotePassThroughAtStop": @(remotePassAtStop ? YES : NO),
        @"windowRelocatedAfter": @(gWindowRelocated ? YES : NO),
        @"windowNonInteractiveAfter": @(gWindowInteractionDisabled ? YES : NO),
        @"windowHiddenAfter": @(gPassThroughWindowHidden ? YES : NO),
        @"taps": @(gTaps), @"downs": @(gDowns), @"ups": @(gUps), @"cancels": @(gCancels),
        @"downDelta": @(downDelta), @"upDelta": @(upDelta),
        @"pending": @(pendingMachine ? YES : NO), @"pendingDown": @(gPendingDown ? YES : NO),
        @"fault": @(gSpamFault ? YES : NO), @"durationMs": @(durationMs),
        @"buttonUx": @(gButtonUx), @"buttonUy": @(gButtonUy),
        @"touchBegan": @(atomic_load(&gTouchBeganTotal)), @"touchEnded": @(atomic_load(&gTouchEndedTotal)),
        @"touchCancelled": @(atomic_load(&gTouchCancelledTotal)),
        @"lastError": gLastError ?: @"",
    };
    tsp_push_session_summary(summary);
    rl_log(@"[tapspam] session end: gen=%d reason=%@ strategy=%s relocatedAtStop=%d nonInteractiveAtStop=%d hiddenAtStop=%d remotePassAtStop=%d windowRelocatedAfter=%d taps=%lld downs=%lld ups=%lld downDelta=%lld upDelta=%lld cancels=%lld pending=%d pendingDown=%d drag=%d spam=%d sim=%d fault=%d durationMs=%.0f touchCancelled=%lld error=%@",
          gen, reason ?: @"", strategyAtStop, relocatedAtStop ? 1 : 0, nonInteractiveAtStop ? 1 : 0,
          hiddenAtStop ? 1 : 0, remotePassAtStop ? 1 : 0, gWindowRelocated ? 1 : 0,
          gTaps, gDowns, gUps, downDelta, upDelta, gCancels, pendingMachine ? 1 : 0, gPendingDown ? 1 : 0,
          wasDragging ? 1 : 0, wasSpam ? 1 : 0, wasSimulated ? 1 : 0, gSpamFault ? 1 : 0, durationMs,
          atomic_load(&gTouchCancelledTotal), gLastError ?: @"");
    if (gEnabledPref && !gIdleTimer) tsp_idle_timer_start();
}

static void tsp_abort_session(NSString *reason) {
    if (!gInstalled) return;
    BOOL active = gSessionActive || gSimulated || tsp_machine_holding(&gMachine) || gPendingDown;
    BOOL gatePass = NO;
    pthread_mutex_lock(&gLock);
    active = active || gShared.gate.holding || gShared.gate.simulated;
    gatePass = gShared.gate.passThrough != 0;
    pthread_mutex_unlock(&gLock);
    if (!active) {
        if (gRemotePassThroughOn || atomic_load(&gPassThrough) || gWindowInteractionDisabled || gPassThroughWindowHidden || gWindowRelocated || gatePass) {
            tsp_sync_pass_through(NO, reason.length ? reason : @"abort_idle");
        }
        return;
    }
    rl_log(@"[tapspam] aborting active session: %@", reason ?: @"");
    tsp_end_session(0, reason.length ? reason : @"abort");      // gen 0 = force (ignores generation)
    if (gPendingDown || tsp_machine_pending_down(&gMachine)) {
        if (g_rl_ready && g_inj_ready) tsp_release_pending(@"abort");
        else { gPendingDown = NO; }
    }
    gMachine.state = TSP_STATE_IDLE;
}

static void tsp_tick_spam(void) {
    if (!gInstalled) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        tsp_fast_timer_stop();
        pthread_mutex_lock(&gLock); memset(&gShared, 0, sizeof gShared); pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 0);
        tsp_machine_end(&gMachine);
        gSessionActive = NO; gSimulated = NO; gPendingDown = NO;
        tsp_button_retire();
        return;
    }
    tsp_drop_stale_button();
    if (!gSessionActive || !tsp_machine_holding(&gMachine)) { tsp_fast_timer_stop(); return; }
    double now = CACurrentMediaTime();
    int gen = 0;
    BOOL holding = NO, dragMode = NO, simulated = NO;
    double curUx = 0.0, curUy = 0.0;
    pthread_mutex_lock(&gLock);
    gen = gShared.sessionGen;
    holding = gShared.gate.holding != 0;
    dragMode = gShared.dragMode != 0;
    simulated = gShared.gate.simulated != 0;
    curUx = gShared.touchUx; curUy = gShared.touchUy;
    pthread_mutex_unlock(&gLock);
    if (simulated && now >= gSimulatedUntil) {
        tsp_end_session(gen, @"simulated_done");
        return;
    }
    if (!holding) {
        tsp_end_session(gen, @"watchdog_no_finger");
        return;
    }
    if (gMachine.state == TSP_STATE_WAITING && dragMode) {
        tsp_machine_move(&gMachine, now, curUx, curUy, gCfg.dragThresholdPt);
        if (!tsp_machine_spamming(&gMachine)) { tsp_apply_button_style(); return; }
    }
    if (gMachine.state == TSP_STATE_WAITING && !dragMode && !simulated) tsp_update_wait_progress(now);
    BOOL wasSpamming = tsp_machine_spamming(&gMachine) ? YES : NO;
    TspAction act = TSP_ACTION_NONE;
    int has = tsp_machine_tick(&gMachine, now, &gCfg, tsp_rand01(), tsp_rand01(), tsp_rand01(), &act);
    if (!wasSpamming && tsp_machine_spamming(&gMachine)) {
        gLongPressStarts += 1;
        gLastAction = @"spam_start";
        if (!gSimulated && !gWindowRelocated) tsp_park_capture_window();
        rl_log(@"[tapspam] long press reached: spam start button=(%.1f,%.1f) size=%.0f shape=%s range=[target %.1f..%.1f Hz, max %.1f Hz]",
              gButtonUx, gButtonUy, gCfg.buttonSizePt, tsp_shape_name(gCfg.shape),
              tsp_rate_lower_hz(&gCfg), tsp_rate_upper_hz(&gCfg), gCfg.maxRateHz);
    }
    if (!has) return;
    if (act == TSP_ACTION_TAP_DOWN) {
        tsp_do_tap_down(now);
    } else if (act == TSP_ACTION_TAP_UP) {
        tsp_do_tap_up(now);
        if (gMachine.state == TSP_STATE_SPAM_STOPPED && !gSpamFault) {
            tsp_finish_spam(@"max_hold");
        }
    } else if (act == TSP_ACTION_SPAM_STOPPED) {
        tsp_finish_spam(@"max_hold");
    }
}

static void tsp_tick_idle(void) {
    if (!gInstalled) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        tsp_idle_timer_stop(); tsp_fast_timer_stop();
        pthread_mutex_lock(&gLock); memset(&gShared, 0, sizeof gShared); pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 0);
        tsp_machine_end(&gMachine); gSessionActive = NO; gSimulated = NO; gPendingDown = NO;
        tsp_button_retire();
        return;
    }
    tsp_drop_stale_button();
    if (!gEnabledPref) { tsp_idle_timer_stop(); return; }
    if (!gButtonWin) {
        if (!tsp_button_show(YES)) return;
    }
    if (!gSessionActive && !tsp_machine_holding(&gMachine)) {
        BOOL gateBusy = NO;
        pthread_mutex_lock(&gLock);
        gateBusy = (gShared.gate.holding || gShared.gate.simulated || gShared.spamActive) ? YES : NO;
        pthread_mutex_unlock(&gLock);
        if (!gateBusy && (gRemotePassThroughOn || gWindowInteractionDisabled || gPassThroughWindowHidden || gWindowRelocated || atomic_load(&gPassThrough))) {
            tsp_sync_pass_through(NO, @"idle_watchdog");
        }
        tsp_refresh_geometry();
        if (gButtonWin) tsp_layout_button();
    }
    if (gSessionActive) {
        int gen = 0; BOOL holding = NO, simulated = NO;
        pthread_mutex_lock(&gLock);
        gen = gShared.sessionGen; holding = gShared.gate.holding != 0; simulated = gShared.gate.simulated != 0;
        pthread_mutex_unlock(&gLock);
        if (simulated && CACurrentMediaTime() >= gSimulatedUntil) tsp_end_session(gen, @"simulated_done");
        else if (!holding) tsp_end_session(gen, @"watchdog");
    }
}

// ---------------- prefs apply ----------------
static void tsp_apply_state_from_prefs(void) {
    if (!gInstalled) return;
    if (g_rl_ready == 0 || g_inj_ready == 0) return;
    tsp_abort_session(@"pref_changed");
    tsp_reset_measurements();
    tsp_drop_stale_button();
    tsp_refresh_geometry();
    tsp_prefs_load();
    if (gEnabledPref) {
        if (!tsp_button_show(YES)) rl_log(@"[tapspam] enabled but button show failed: %@", gLastError ?: @"");
    } else {
        tsp_button_show(NO);
    }
    rl_log(@"[tapspam] prefs applied: enabled=%d shown=%d size=%.0f shape=%s opacity=%.2f delay=%.0f base=%.1f max=%.1f tol=%.0f hold=%.1f jitter=%.1f drag=%.0f maxHold=%.0f savedPos=%d",
          gEnabledPref ? 1 : 0, gButtonShown ? 1 : 0, gCfg.buttonSizePt, tsp_shape_name(gCfg.shape), gCfg.opacity,
          gCfg.longPressDelayMs, gCfg.baseRateHz, gCfg.maxRateHz, gCfg.rateTolerancePct, gCfg.tapHoldMs,
          gCfg.jitterMs, gCfg.dragThresholdPt, gCfg.maxHoldMs, gHasSavedPos ? 1 : 0);
}

static void tsp_pref_changed(void) {
    if (!gInstalled) return;
    rl_pref_changed("TapSpam", ^{ tsp_pref_changed(); });
    dispatch_async(rl_tweak_queue(), ^{
        @try { tsp_apply_state_from_prefs(); }
        @catch (id e) { gLastError = [NSString stringWithFormat:@"pref apply: %@", e]; rl_log(@"[tapspam] pref apply exception: %@", e); }
    });
}

// ---------------- status / public API ----------------
static NSDictionary *tsp_summary_dict(TspSummary s) {
    return @{@"count": @(s.count), @"min": @(s.min), @"max": @(s.max), @"mean": @(s.mean), @"stddev": @(s.stddev)};
}

static NSDictionary *tsp_error_status(NSString *message) {
    return @{@"ok": @NO, @"tweak": kTSTweak, @"installed": @(gInstalled), @"error": message ?: @"error",
             @"lastError": message ?: @"error", @"logTag": @"[tapspam]"};
}

__attribute__((used)) NSDictionary *tapspam_status(void) {
    @try {
        tsp_drop_stale_button();
        if (gInstalled && g_rl_ready && g_inj_ready) {
            if (!gSessionActive && !tsp_machine_holding(&gMachine)) {
                tsp_refresh_geometry();
                if (gButtonWin) tsp_layout_button();
            }
        }
        int shape = 0, pass = 0, mode = 0, winFrameValid = 0;
        BOOL holding = NO, dragMode = NO, spamActive = NO, simulated = NO;
        double frameX = 0.0, frameY = 0.0, frameW = 0.0, frameH = 0.0;
        TspTouchGate gateSnap;
        memset(&gateSnap, 0, sizeof gateSnap);
        pthread_mutex_lock(&gLock);
        gateSnap = gShared.gate;
        holding = gateSnap.holding != 0; dragMode = gShared.dragMode != 0; spamActive = gShared.spamActive != 0;
        simulated = gateSnap.simulated != 0;
        mode = gShared.winMode; winFrameValid = gShared.winFrameValid;
        frameX = gShared.winFrameX; frameY = gShared.winFrameY; frameW = gShared.winFrameW; frameH = gShared.winFrameH;
        pthread_mutex_unlock(&gLock);
        BOOL machineSpamming = tsp_machine_spamming(&gMachine) ? YES : NO;
        pass = tsp_gate_should_pass_through(&gateSnap, spamActive || machineSpamming) ? 1 : 0;
        int ptStrategy = tsp_pass_through_strategy(gateSnap.holding, gateSnap.simulated, (spamActive || machineSpamming) ? 1 : 0);
        int preservesPhysical = tsp_pass_through_preserves_physical_touch(ptStrategy);
        shape = atomic_load(&gTSShapeAtomic);
        (void)shape;
        double lw = 0.0, lh = 0.0;
        ti_logical_size(gRotation, gNatW, gNatH, &lw, &lh);
        double defUx = 0.0, defUy = 0.0;
        tsp_default_button_center(lw, lh, gCfg.buttonSizePt, &defUx, &defUy);
        NSDictionary *ts = nil;
        @try { ts = touchinject_status(); } @catch (id e) { ts = nil; }
        NSArray *tiDownFingers = (ts && [ts[@"downFingers"] isKindOfClass:NSArray.class]) ? ts[@"downFingers"] : @[];
        long long tiDownCount = (ts && [ts[@"downFingerCount"] isKindOfClass:NSNumber.class]) ? [ts[@"downFingerCount"] longLongValue] : 0;
        BOOL tiResidual = (ts && [ts[@"residualDown"] isKindOfClass:NSNumber.class]) ? [ts[@"residualDown"] boolValue] : NO;
        long long downUpDelta = gDowns - gUps;
        BOOL residualDown = (gPendingDown || downUpDelta > 0 || tiDownCount > 0 || tiResidual) ? YES : NO;

        double rates[kTSMaxSamples];
        int rn = 0;
        for (int i = 0; i < gIntervalSampleCount && i < kTSMaxSamples; i++) {
            double ms = gIntervalSamples[i];
            if (isfinite(ms) && ms > 0.0) rates[rn++] = 1000.0 / ms;
        }
        TspSummary rs, isum, hs, sx, sy;
        tsp_summarize(rates, rn, &rs);
        tsp_summarize(gIntervalSamples, gIntervalSampleCount, &isum);
        tsp_summarize(gHoldSamples, gHoldSampleCount, &hs);
        tsp_summarize(gPointXs, gPointSampleCount, &sx);
        tsp_summarize(gPointYs, gPointSampleCount, &sy);
        double lastInterval = (gIntervalSampleCount > 0) ? gIntervalSamples[gIntervalSampleCount - 1] : 0.0;
        double lastHold = (gHoldSampleCount > 0) ? gHoldSamples[gHoldSampleCount - 1] : 0.0;
        long long taps = gTaps, downs = gDowns, ups = gUps, failures = gFailures, sessions = gSessions;
        long long longPressStarts = gLongPressStarts, drags = gDrags, shortPresses = gShortPresses;
        long long cancels = gCancels, upFails = gUpFails, residualReleases = gResidualReleases;

        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @YES;
        out[@"tweak"] = kTSTweak;
        out[@"displayName"] = @"連打ボタン（TapSpam）";
        out[@"installed"] = @(gInstalled);
        out[@"injected"] = @(g_rl_ready != 0 && g_inj_ready != 0);
        out[@"enabled"] = @(gEnabledPref);
        out[@"shown"] = @(gButtonShown && gButtonWin != nil && !gPassThroughWindowHidden && !gWindowRelocated);
        out[@"spamFingerId"] = @(TI_FINGER_ID_TAPSPAM);
        out[@"level"] = @(UIWindowLevelAlert + kTSWindowLevelOffset);
        out[@"logTag"] = @"[tapspam]";
        out[@"holding"] = @(holding);
        out[@"dragging"] = @(dragMode);
        out[@"spamActive"] = @(spamActive || tsp_machine_spamming(&gMachine));
        out[@"simulated"] = @(simulated);
        out[@"passThrough"] = @(pass ? YES : NO);
        out[@"passThroughDetail"] = @{
            @"owning": @(pass ? YES : NO),
            @"strategy": @(tsp_pass_through_strategy_name(ptStrategy)),
            @"physicalHoldPreserved": @((preservesPhysical && !gWindowInteractionDisabled && !gPassThroughWindowHidden) ? YES : NO),
            @"gateHolding": @(gateSnap.holding), @"gateSimulated": @(gateSnap.simulated),
            @"gatePassThrough": @(gateSnap.passThrough), @"activeTouchId": @(gateSnap.activeTouchId),
            @"acceptedBegins": @(gateSnap.acceptedBegins), @"acceptedEnds": @(gateSnap.acceptedEnds),
            @"ignoredNewTouches": @(gateSnap.ignoredNewTouches), @"rejectedOtherTouches": @(gateSnap.rejectedOtherTouches),
            @"localAtomic": @(atomic_load(&gPassThrough) != 0 ? YES : NO),
            @"remoteForced": @(gRemotePassThroughOn ? YES : NO),
            @"remoteVerified": @(gRemotePassThroughVerified ? YES : NO),
            @"remoteWinClass": gRemoteWinClass ? [NSString stringWithFormat:@"0x%llx", (unsigned long long)gRemoteWinClass] : @"",
            @"remoteViewClass": gRemoteViewClass ? [NSString stringWithFormat:@"0x%llx", (unsigned long long)gRemoteViewClass] : @"",
            @"remoteWinHitOrig": @(gRemoteWinHitOrig), @"remoteWinInsideOrig": @(gRemoteWinInsideOrig),
            @"remoteViewHitOrig": @(gRemoteViewHitOrig), @"remoteViewInsideOrig": @(gRemoteViewInsideOrig),
            @"remoteZeroImp": @(gRemoteZeroImp),
            @"ignoresHitTestIvar": @{@"window": @(gRemoteWinHasIgnoresHitTestIvar ? YES : NO),
                                     @"view": @(gRemoteViewHasIgnoresHitTestIvar ? YES : NO)},
            @"remoteClassOk": @(gRemoteClassOk ? YES : NO),
            @"remoteWinClassName": gRemoteWinClassName ?: @"",
            @"remoteViewClassName": gRemoteViewClassName ?: @"",
            @"remoteWinSuperName": gRemoteWinSuperName ?: @"",
            @"remoteViewSuperName": gRemoteViewSuperName ?: @"",
            @"windowNonInteractive": @(gWindowInteractionDisabled ? YES : NO),
            @"windowHiddenForPassThrough": @(gPassThroughWindowHidden ? YES : NO),
            @"windowRelocated": @(gWindowRelocated ? YES : NO),
            @"ignoresHitTestSet": @NO,
            @"effective": @((gPassThroughWindowHidden || gWindowInteractionDisabled || gWindowRelocated || gRemotePassThroughVerified) ? YES : NO),
            @"remoteError": gRemotePassThroughError ?: @"",
        };
        out[@"state"] = @(tsp_state_name(gMachine.state));
        out[@"stateCode"] = @(gMachine.state);
        out[@"sessionActive"] = @(gSessionActive);
        out[@"timerRunning"] = @(gFastTimer != nil);
        out[@"timerIntervalMs"] = @(gFastTimer ? kTSFastTimerSec * 1000.0 : (gIdleTimer ? kTSIdleTimerSec * 1000.0 : 0.0));
        out[@"buttonCenterUpright"] = @{@"x": @(gButtonUx), @"y": @(gButtonUy)};
        out[@"buttonCenterNatural"] = @{@"x": @(gButtonNatX), @"y": @(gButtonNatY)};
        double half = gCfg.buttonSizePt / 2.0;
        out[@"button"] = @{
            @"centerUpright": @{@"x": @(gButtonUx), @"y": @(gButtonUy)},
            @"centerNatural": @{@"x": @(gButtonNatX), @"y": @(gButtonNatY)},
            @"frameUpright": @{@"x": @(gButtonUx - half), @"y": @(gButtonUy - half), @"width": @(gCfg.buttonSizePt), @"height": @(gCfg.buttonSizePt)},
            @"frameNatural": @{@"x": @(gButtonNatX - half), @"y": @(gButtonNatY - half), @"width": @(gCfg.buttonSizePt), @"height": @(gCfg.buttonSizePt)},
            @"defaultCenterUpright": @{@"x": @(defUx), @"y": @(defUy)},
            @"sizePt": @(gCfg.buttonSizePt), @"shape": @(tsp_shape_name(gCfg.shape)),
            @"opacity": @(gCfg.opacity), @"cornerRadius": @(tsp_corner_radius(gCfg.shape, gCfg.buttonSizePt)),
            @"windowClass": @"TapSpamButtonWindow", @"viewClass": @"TapSpamButtonView",
            @"windowLevel": @(UIWindowLevelAlert + kTSWindowLevelOffset),
            @"windowMode": mode == (int)TI_WINDOW_ROTATED ? @"rotated" : @"natural",
            @"windowFrame": @{@"x": @(frameX), @"y": @(frameY), @"width": @(frameW), @"height": @(frameH)},
            @"windowFrameValid": @(winFrameValid ? YES : NO),
            @"windowWidth": @(gNatW), @"windowHeight": @(gNatH),
            @"windowHidden": @(gPassThroughWindowHidden ? YES : NO),
            @"windowNonInteractive": @(gWindowInteractionDisabled ? YES : NO),
            @"windowRelocated": @(gWindowRelocated ? YES : NO),
            @"windowOnScreen": @((!gPassThroughWindowHidden && !gWindowRelocated) ? YES : NO),
            @"exists": @(gButtonWin != nil),
        };
        double innerPad = fmin(TSP_POINT_EDGE_PAD_PT, gCfg.buttonSizePt * 0.05);
        out[@"spamRange"] = @{
            @"shape": @(tsp_shape_name(gCfg.shape)), @"sizePt": @(gCfg.buttonSizePt),
            @"width": @(gCfg.buttonSizePt), @"height": @(gCfg.buttonSizePt),
            @"radius": @(gCfg.buttonSizePt / 2.0), @"innerRadius": @(gCfg.buttonSizePt / 2.0 - innerPad),
            @"halfExtent": @(gCfg.buttonSizePt / 2.0 - innerPad), @"innerPadPt": @(innerPad),
            @"cornerRadius": @(tsp_corner_radius(gCfg.shape, gCfg.buttonSizePt)),
            @"description": gCfg.shape == TSP_SHAPE_CIRCLE ? @"uniform random point inside the circle (r = (size/2 - pad) * sqrt(u), angle = 2*pi*v)"
                           : (gCfg.shape == TSP_SHAPE_ROUNDED ? @"random point inside the rounded-rect shape (1.5 pt inside)"
                                                              : @"random point inside the square (1.5 pt inside)"),
        };
        out[@"config"] = @{
            @"enabled": @(gEnabledPref), @"xNat": @(gButtonNatX), @"yNat": @(gButtonNatY), @"hasSavedPos": @(gHasSavedPos),
            @"buttonSizePt": @(gCfg.buttonSizePt), @"shape": @(tsp_shape_name(gCfg.shape)),
            @"opacity": @(gCfg.opacity), @"longPressDelayMs": @(gCfg.longPressDelayMs),
            @"baseRateHz": @(gCfg.baseRateHz), @"maxRateHz": @(gCfg.maxRateHz),
            @"rateTolerance": @(gCfg.rateTolerancePct), @"rateTolerancePct": @(gCfg.rateTolerancePct),
            @"rateLowerHz": @(tsp_rate_lower_hz(&gCfg)), @"rateUpperHz": @(tsp_rate_upper_hz(&gCfg)),
            @"tapHoldMs": @(gCfg.tapHoldMs), @"jitterMs": @(gCfg.jitterMs),
            @"dragThresholdPt": @(gCfg.dragThresholdPt), @"maxHoldMs": @(gCfg.maxHoldMs),
            @"effectiveMaxHoldMs": @(tsp_effective_max_hold_ms(&gCfg)),
            @"rateChoicesHz": @[@5, @8, @10, @12, @15, @20, @25, @30],
            @"maxRateChoicesHz": @[@5, @8, @10, @12, @15, @20, @25, @30, @35, @40],
            @"toleranceRangePct": @{@"min": @0, @"max": @50},
            @"sizeRangePt": @{@"min": @(TSP_MIN_BUTTON_SIZE_PT), @"max": @(TSP_MAX_BUTTON_SIZE_PT)},
            @"shapes": @[@"circle", @"rounded", @"square"],
            @"spamFingerId": @(TI_FINGER_ID_TAPSPAM),
        };
        out[@"counts"] = @{@"downs": @(downs), @"ups": @(ups), @"taps": @(taps), @"failures": @(failures),
                           @"sessions": @(sessions), @"longPressStarts": @(longPressStarts), @"drags": @(drags),
                           @"shortPresses": @(shortPresses), @"cancels": @(cancels), @"upFails": @(upFails),
                           @"residualReleases": @(residualReleases),
                           @"acceptedBegins": @(gateSnap.acceptedBegins), @"acceptedEnds": @(gateSnap.acceptedEnds),
                           @"ignoredNewTouches": @(gateSnap.ignoredNewTouches), @"rejectedOtherTouches": @(gateSnap.rejectedOtherTouches)};
        out[@"measured"] = @{
            @"rateSamples": @(rs.count), @"rateAvgHz": @(rs.mean), @"rateMinHz": @(rs.min), @"rateMaxHz": @(rs.max), @"rateStdHz": @(rs.stddev),
            @"intervalSamples": @(isum.count), @"intervalAvgMs": @(isum.mean), @"intervalMinMs": @(isum.min),
            @"intervalMaxMs": @(isum.max), @"intervalStdMs": @(isum.stddev), @"lastIntervalMs": @(lastInterval),
            @"holdSamples": @(hs.count), @"holdAvgMs": @(hs.mean), @"holdMinMs": @(hs.min), @"holdMaxMs": @(hs.max),
            @"holdStdMs": @(hs.stddev), @"lastHoldMs": @(lastHold),
            @"pointSamples": @(sx.count), @"pointStdX": @(sx.stddev), @"pointStdY": @(sy.stddev),
            @"pointMinX": @(sx.min), @"pointMaxX": @(sx.max), @"pointMinY": @(sy.min), @"pointMaxY": @(sy.max),
            @"pointMeanX": @(sx.mean), @"pointMeanY": @(sy.mean),
            @"pointSpace": @"upright", @"pointSampleCount": @(gPointSampleCount), @"measurementScope": @"current_session",
            @"pointStdXSummary": tsp_summary_dict(sx), @"pointStdYSummary": tsp_summary_dict(sy),
            @"rateSummary": tsp_summary_dict(rs), @"intervalSummary": tsp_summary_dict(isum), @"holdSummary": tsp_summary_dict(hs),
        };
        NSArray *pts = gLastPoints ? [gLastPoints copy] : @[];
        out[@"lastPoints"] = pts;
        out[@"lastPoint"] = gLastPoint ?: @{};
        out[@"pending"] = @{@"down": @(gPendingDown ? YES : NO), @"uprightX": @(gPendingUx), @"uprightY": @(gPendingUy)};
        out[@"residual"] = @{
            @"tapspamPendingDown": @(gPendingDown ? YES : NO),
            @"downUpDelta": @(downUpDelta),
            @"touchInjectDownFingerCount": @(tiDownCount),
            @"touchInjectResidualDown": @(tiResidual ? YES : NO),
            @"touchInjectDownFingers": tiDownFingers,
        };
        out[@"residualDown"] = @(residualDown);
        out[@"residualFingers"] = tiDownFingers;
        out[@"lastError"] = gLastError ?: @"";
        out[@"error"] = gLastError ?: @"";
        out[@"lastAction"] = gLastAction ?: @"";
        out[@"lastStopReason"] = gLastStopReason ?: @"";
        out[@"lastStartAt"] = @(gLastStartAt);
        out[@"lastStopAt"] = @(gLastStopAt);
        out[@"lastSession"] = gLastSessionSummary ?: @{};
        out[@"recentSessions"] = gRecentSessions ? [gRecentSessions copy] : @[];
        out[@"touchPhases"] = @{@"began": @(atomic_load(&gTouchBeganTotal)),
                                @"ended": @(atomic_load(&gTouchEndedTotal)),
                                @"cancelled": @(atomic_load(&gTouchCancelledTotal))};
        out[@"initCleanup"] = gInitCleanup ?: @{@"done": @NO};
        out[@"orientation"] = @{@"rotation": @(gRotation), @"source": gRotationSource ?: @"none",
                                @"naturalWidth": @(gNatW), @"naturalHeight": @(gNatH),
                                @"uprightWidth": @(lw), @"uprightHeight": @(lh),
                                @"geometryKnown": @(gHaveGeometry ? YES : NO),
                                @"device": @(gRotRawDevice), @"statusBar": @(gRotRawUI),
                                @"scene": @(gRotRawScene), @"active": @(gRotRawActive), @"fbs": @(gRotRawFBS)};
        if (!gInstalled) {
            out[@"lastError"] = @"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)";
            out[@"error"] = out[@"lastError"];
        }
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_status exception: %@", e];
        return @{@"ok": @NO, @"tweak": kTSTweak, @"installed": @(gInstalled), @"error": msg, @"lastError": msg, @"logTag": @"[tapspam]"};
    }
}

__attribute__((used)) NSDictionary *tapspam_config(NSDictionary *options) {
    if (!gInstalled) return tsp_error_status(@"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)");
    if (g_rl_ready == 0 || g_inj_ready == 0) return tsp_error_status(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    @try {
        if (![options isKindOfClass:NSDictionary.class]) options = @{};
        tsp_abort_session(@"config");
        tsp_reset_measurements();
        tsp_refresh_geometry();
        TspConfig c = gCfg;
        NSMutableArray *applied = [NSMutableArray array];
        NSMutableArray *ignored = [NSMutableArray array];
        double d = 0.0;
        BOOL changedEnabled = NO;
        BOOL newEnabled = gEnabledPref;
        BOOL sizeSet = NO, opacitySet = NO, delaySet = NO, baseSet = NO, maxSet = NO, tolSet = NO, holdSet = NO, jitterSet = NO, dragSet = NO, maxHoldSet = NO;
        NSArray *keys = options.allKeys;
        for (NSString *key in keys) {
            id val = options[key];
            if ([key isEqualToString:@"buttonSizePt"] || [key isEqualToString:@"buttonSize"] || [key isEqualToString:@"size"]) {
                if (tsp_obj_double(val, &d)) { c.buttonSizePt = d; sizeSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"shape"]) {
                NSString *s = tsp_trim_lower([val isKindOfClass:NSNumber.class] ? [(NSNumber *)val stringValue] : val);
                int sh = s ? tsp_shape_from_string(s.UTF8String) : -1;
                if (sh >= 0) { c.shape = sh; prefs_set(kTSTweak, key, @(tsp_shape_name(sh))); [applied addObject:key]; }
                else [ignored addObject:key];
            } else if ([key isEqualToString:@"opacity"]) {
                if (tsp_obj_double(val, &d)) { c.opacity = d; opacitySet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"longPressDelayMs"]) {
                if (tsp_obj_double(val, &d)) { c.longPressDelayMs = d; delaySet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"baseRateHz"]) {
                if (tsp_obj_double(val, &d)) { c.baseRateHz = d; baseSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"maxRateHz"]) {
                if (tsp_obj_double(val, &d)) { c.maxRateHz = d; maxSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"rateTolerance"] || [key isEqualToString:@"rateTolerancePct"]) {
                if (tsp_obj_double(val, &d)) { c.rateTolerancePct = d; tolSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"tapHoldMs"]) {
                if (tsp_obj_double(val, &d)) { c.tapHoldMs = d; holdSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"jitterMs"]) {
                if (tsp_obj_double(val, &d)) { c.jitterMs = d; jitterSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"dragThresholdPt"]) {
                if (tsp_obj_double(val, &d)) { c.dragThresholdPt = d; dragSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"maxHoldMs"] || [key isEqualToString:@"durationMs"] || [key isEqualToString:@"duration"]) {
                if (tsp_obj_double(val, &d)) { c.maxHoldMs = d; maxHoldSet = YES; } else [ignored addObject:key];
            } else if ([key isEqualToString:@"enabled"]) {
                if ([val isKindOfClass:NSNumber.class]) { newEnabled = [val boolValue] ? YES : NO; changedEnabled = YES; [applied addObject:key]; }
                else if ([val isKindOfClass:NSString.class]) {
                    NSString *s = [(NSString *)val lowercaseString];
                    if ([s isEqualToString:@"1"] || [s isEqualToString:@"true"] || [s isEqualToString:@"yes"] || [s isEqualToString:@"on"]) { newEnabled = YES; changedEnabled = YES; [applied addObject:key]; }
                    else if ([s isEqualToString:@"0"] || [s isEqualToString:@"false"] || [s isEqualToString:@"no"] || [s isEqualToString:@"off"]) { newEnabled = NO; changedEnabled = YES; [applied addObject:key]; }
                    else [ignored addObject:key];
                } else [ignored addObject:key];
            } else if ([key isEqualToString:@"x"] || [key isEqualToString:@"y"] || [key isEqualToString:@"center"] || [key isEqualToString:@"resetPosition"] || [key isEqualToString:@"space"] || [key isEqualToString:@"all"]) {
                // handled in the position block below
            } else if ([key isEqualToString:@"action"]) {
                // (MCP normally strips action; ignore if present)
            } else {
                [ignored addObject:key];
            }
        }
        tsp_config_clamp(&c);
        if (sizeSet) { prefs_set(kTSTweak, @"buttonSizePt", @(c.buttonSizePt)); [applied addObject:@"buttonSizePt"]; }
        if (opacitySet) { prefs_set(kTSTweak, @"opacity", @(c.opacity)); [applied addObject:@"opacity"]; }
        if (delaySet) { prefs_set(kTSTweak, @"longPressDelayMs", @(c.longPressDelayMs)); [applied addObject:@"longPressDelayMs"]; }
        if (baseSet) { prefs_set(kTSTweak, @"baseRateHz", @(c.baseRateHz)); [applied addObject:@"baseRateHz"]; }
        if (maxSet) { prefs_set(kTSTweak, @"maxRateHz", @(c.maxRateHz)); [applied addObject:@"maxRateHz"]; }
        if (tolSet) { prefs_set(kTSTweak, @"rateTolerance", @(c.rateTolerancePct)); [applied addObject:@"rateTolerance"]; }
        if (holdSet) { prefs_set(kTSTweak, @"tapHoldMs", @(c.tapHoldMs)); [applied addObject:@"tapHoldMs"]; }
        if (jitterSet) { prefs_set(kTSTweak, @"jitterMs", @(c.jitterMs)); [applied addObject:@"jitterMs"]; }
        if (dragSet) { prefs_set(kTSTweak, @"dragThresholdPt", @(c.dragThresholdPt)); [applied addObject:@"dragThresholdPt"]; }
        if (maxHoldSet) { prefs_set(kTSTweak, @"maxHoldMs", @(c.maxHoldMs)); [applied addObject:@"maxHoldMs"]; }
        gCfg = c;
        gEnabledPref = newEnabled;
        if (changedEnabled) prefs_set(kTSTweak, @"enabled", @(gEnabledPref));

        BOOL posChanged = NO;
        double lw = 0.0, lh = 0.0;
        ti_logical_size(gRotation, gNatW, gNatH, &lw, &lh);
        BOOL resetPos = [options[@"resetPosition"] isKindOfClass:NSNumber.class] && [options[@"resetPosition"] boolValue];
        BOOL centerFlag = [options[@"center"] isKindOfClass:NSNumber.class] && [options[@"center"] boolValue];
        BOOL hasX = (options[@"x"] != nil), hasY = (options[@"y"] != nil);
        double xv = 0.0, yv = 0.0;
        BOOL xOk = hasX ? tsp_obj_double(options[@"x"], &xv) : NO;
        BOOL yOk = hasY ? tsp_obj_double(options[@"y"], &yv) : NO;
        if (resetPos) {
            gHasSavedPos = NO;
            prefs_set(kTSTweak, @"x", nil);
            prefs_set(kTSTweak, @"y", nil);
            posChanged = YES;
            [applied addObject:@"resetPosition"];
        } else if ((hasX || hasY) && (xOk || yOk)) {
            NSString *space = tsp_trim_lower([options[@"space"] isKindOfClass:NSString.class] ? options[@"space"] : nil) ?: @"upright";
            double ux = gButtonUx, uy = gButtonUy;
            if ([space isEqualToString:@"natural"]) {
                double natX = xOk ? xv : gButtonNatX;
                double natY = yOk ? yv : gButtonNatY;
                ti_natural_to_logical(gRotation, gNatW, gNatH, natX, natY, &ux, &uy);
            } else {
                if (xOk) ux = xv;
                if (yOk) uy = yv;
            }
            tsp_clamp_button_center(ux, uy, lw, lh, gCfg.buttonSizePt, &ux, &uy);
            ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY);
            gButtonUx = ux; gButtonUy = uy;
            gHasSavedPos = YES;
            prefs_set(kTSTweak, @"x", [NSString stringWithFormat:@"%.1f", gButtonNatX]);
            prefs_set(kTSTweak, @"y", [NSString stringWithFormat:@"%.1f", gButtonNatY]);
            posChanged = YES;
            [applied addObject:@"position"];
        } else if (centerFlag) {
            double ux = lw / 2.0, uy = lh / 2.0;
            tsp_clamp_button_center(ux, uy, lw, lh, gCfg.buttonSizePt, &ux, &uy);
            ti_logical_to_natural(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY);
            gButtonUx = ux; gButtonUy = uy;
            gHasSavedPos = YES;
            prefs_set(kTSTweak, @"x", [NSString stringWithFormat:@"%.1f", gButtonNatX]);
            prefs_set(kTSTweak, @"y", [NSString stringWithFormat:@"%.1f", gButtonNatY]);
            posChanged = YES;
            [applied addObject:@"center"];
        }
        if (gEnabledPref) {
            if (!tsp_button_show(YES)) {
                NSMutableDictionary *st = [tapspam_status() mutableCopy];
                st[@"ok"] = @NO;
                st[@"error"] = gLastError ?: @"button show failed";
                return st;
            }
        } else {
            tsp_button_show(NO);
        }
        if (gButtonWin) tsp_layout_button();
        gLastAction = @"config";
        NSMutableDictionary *out = [tapspam_status() mutableCopy];
        out[@"action"] = @"config";
        out[@"applied"] = applied;
        out[@"ignored"] = ignored;
        out[@"positionChanged"] = @(posChanged ? YES : NO);
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_config exception: %@", e];
        gLastError = msg;
        rl_log(@"[tapspam] config exception: %@", e);
        return tsp_error_status(msg);
    }
}

__attribute__((used)) NSDictionary *tapspam_set_enabled(BOOL enabled) {
    if (!gInstalled) return tsp_error_status(@"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)");
    if (g_rl_ready == 0 || g_inj_ready == 0) return tsp_error_status(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    @try {
        tsp_abort_session(enabled ? @"enable" : @"disable");
        tsp_reset_measurements();
        gEnabledPref = enabled ? YES : NO;
        prefs_set(kTSTweak, @"enabled", @(gEnabledPref));
        tsp_refresh_geometry();
        BOOL ok = tsp_button_show(gEnabledPref);
        gLastAction = enabled ? @"enable" : @"disable";
        rl_log(@"[tapspam] %s: enabled=%d shown=%d", enabled ? "enable" : "disable", gEnabledPref ? 1 : 0, gButtonShown ? 1 : 0);
        NSMutableDictionary *out = [tapspam_status() mutableCopy];
        out[@"ok"] = @(ok ? YES : NO);
        out[@"action"] = enabled ? @"enable" : @"disable";
        if (!ok) out[@"error"] = gLastError ?: @"button could not be shown";
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_set_enabled exception: %@", e];
        gLastError = msg;
        return tsp_error_status(msg);
    }
}

__attribute__((used)) NSDictionary *tapspam_reset_position(void) {
    if (!gInstalled) return tsp_error_status(@"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)");
    if (g_rl_ready == 0 || g_inj_ready == 0) return tsp_error_status(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    @try {
        tsp_abort_session(@"reset_position");
        tsp_reset_measurements();
        tsp_refresh_geometry();
        gHasSavedPos = NO;
        prefs_set(kTSTweak, @"x", nil);
        prefs_set(kTSTweak, @"y", nil);
        if (gButtonWin) tsp_layout_button();
        else if (gEnabledPref) tsp_button_show(YES);
        gLastAction = @"reset_position";
        rl_log(@"[tapspam] position reset to default (%.1f, %.1f) upright", gButtonUx, gButtonUy);
        NSMutableDictionary *out = [tapspam_status() mutableCopy];
        out[@"action"] = @"reset_position";
        out[@"ok"] = @YES;
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_reset_position exception: %@", e];
        gLastError = msg;
        return tsp_error_status(msg);
    }
}

__attribute__((used)) NSDictionary *tapspam_simulate(double durationMs) {
    if (!gInstalled) return tsp_error_status(@"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)");
    if (g_rl_ready == 0 || g_inj_ready == 0) return tsp_error_status(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    @try {
        double d = durationMs;
        if (!isfinite(d) || d <= 0.0) d = 1500.0;
        d = tsp_clampd(d, 100.0, 10000.0);
        tsp_abort_session(@"simulate_restart");
        tsp_refresh_geometry();
        if (!gEnabledPref) {
            gEnabledPref = YES;
            prefs_set(kTSTweak, @"enabled", @YES);
        }
        if (!gButtonWin) {
            if (!tsp_button_show(YES)) return tsp_error_status(gLastError ?: @"button could not be shown");
        } else {
            tsp_button_show(YES);
        }
        tsp_layout_button();
        double now = CACurrentMediaTime();
        int gen = 0;
        pthread_mutex_lock(&gLock);
        if (!tsp_gate_begin_simulated(&gShared.gate)) {
            pthread_mutex_unlock(&gLock);
            return tsp_error_status(@"simulate: button is busy (another hold/session is active)");
        }
        gShared.sessionGen++;
        gen = gShared.sessionGen;
        gShared.dragMode = 0; gShared.spamActive = 0;
        gShared.pressUx = gButtonUx; gShared.pressUy = gButtonUy;
        gShared.touchUx = gButtonUx; gShared.touchUy = gButtonUy;
        gShared.grabUx = 0.0; gShared.grabUy = 0.0;
        pthread_mutex_unlock(&gLock);
        atomic_store(&gPassThrough, 1);
        gSimulatedUntil = now + d / 1000.0;
        tsp_begin_session(gen, gButtonUx, gButtonUy, YES, d);
        gLastAction = @"simulate";
        rl_log(@"[tapspam] simulate started: duration=%.0fms button=(%.1f,%.1f) size=%.0f", d, gButtonUx, gButtonUy, gCfg.buttonSizePt);
        NSMutableDictionary *out = [tapspam_status() mutableCopy];
        out[@"action"] = @"simulate";
        out[@"started"] = @YES;
        out[@"durationMs"] = @(d);
        out[@"simulatedUntil"] = @(gSimulatedUntil);
        out[@"ok"] = @YES;
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_simulate exception: %@", e];
        gLastError = msg;
        return tsp_error_status(msg);
    }
}

__attribute__((used)) NSDictionary *tapspam_cancel(void) {
    if (!gInstalled) return tsp_error_status(@"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)");
    if (g_rl_ready == 0 || g_inj_ready == 0) return tsp_error_status(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    @try {
        BOOL wasPending = (gPendingDown || tsp_machine_pending_down(&gMachine)) ? YES : NO;
        BOOL wasActive = gSessionActive || gSimulated || gPendingDown || tsp_machine_holding(&gMachine);
        tsp_abort_session(@"mcp_cancel");
        NSDictionary *cleanup = nil;
        BOOL cleanupOk = YES;
        if (wasPending) {
            cleanup = touchinject_phase(@"cancel", NAN, NAN, TI_FINGER_ID_TAPSPAM, @"upright", nil);
            cleanupOk = [cleanup[@"ok"] boolValue];
        }
        gLastAction = @"cancel";
        rl_log(@"[tapspam] cancel: active=%d pending=%d finger5CancelOk=%d error=%@", wasActive ? 1 : 0, wasPending ? 1 : 0, cleanupOk ? 1 : 0, cleanup[@"error"] ?: @"");
        NSMutableDictionary *out = [tapspam_status() mutableCopy];
        out[@"action"] = @"cancel";
        out[@"aborted"] = @(wasActive ? YES : NO);
        out[@"fingerCancelOk"] = @(cleanupOk ? YES : NO);
        out[@"fingerCancelSent"] = @(wasPending ? YES : NO);
        out[@"cancelAllDisabled"] = @YES;
        out[@"ok"] = @(cleanupOk || !wasActive ? YES : NO);
        if (!cleanupOk) out[@"error"] = cleanup[@"error"] ?: @"TapSpam finger5 cancel failed";
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"tapspam_cancel exception: %@", e];
        gLastError = msg;
        return tsp_error_status(msg);
    }
}

// ---------------- constructor ----------------
static void tsp_reset_runtime(void) {
    if (gButtonWin || gButtonView || gButtonLabel || gButtonSubLabel) tsp_button_retire();
    if (gFastTimer) { dispatch_source_cancel(gFastTimer); gFastTimer = nil; }
    if (gIdleTimer) { dispatch_source_cancel(gIdleTimer); gIdleTimer = nil; }
    gEnabledPref = NO; gButtonShown = NO; gHasSavedPos = NO;
    gNatW = 402.0; gNatH = 874.0; gRotation = 0; gHaveGeometry = NO; gLastGeomPoll = 0;
    gOrientNotifStarted = NO; gHaveRotation = NO; gDetectedRotation = 0; gRotationSource = @"none";
    gRotRawDevice = gRotRawUI = gRotRawScene = gRotRawActive = gRotRawFBS = 0;
    gWindowModeKnown = NO; gWindowMode = 0;
    gSessionActive = NO; gSimulated = NO; gSimulatedUntil = 0.0; gSpamFault = NO; gPendingDown = NO;
    gPendingUx = gPendingUy = gPendingDownAt = 0.0; gLastDownAt = 0.0; gLastUpAt = 0.0;
    gConsecutiveFailures = 0; gSessionStartDowns = 0; gSessionStartUps = 0;
    gDowns = gUps = gTaps = gFailures = gSessions = gLongPressStarts = gDrags = gShortPresses = gCancels = gUpFails = gResidualReleases = 0;
    gIntervalSampleCount = 0; gHoldSampleCount = 0; gPointSampleCount = 0;
    gLastPoints = nil; gLastRecord = nil; gLastPoint = nil; gPointSeq = 0;
    gLastError = nil; gLastAction = nil; gLastStopReason = nil; gLastStartAt = 0.0; gLastStopAt = 0.0;
    gLastSessionSummary = nil;
    [gRecentSessions removeAllObjects];
    atomic_store(&gTouchBeganTotal, 0);
    atomic_store(&gTouchEndedTotal, 0);
    atomic_store(&gTouchCancelledTotal, 0);
    gInitCleanup = nil;
    gButtonNatX = gButtonNatY = 0.0; gButtonUx = gButtonUy = 0.0;
    tsp_config_defaults(&gCfg);
    tsp_machine_reset(&gMachine);
    tsp_remote_reset_state();
    atomic_store(&gPassThrough, 0);
    atomic_store(&gTSShapeAtomic, TSP_SHAPE_CIRCLE);
    atomic_store(&gTSSizeMilliPt, (int)lround(TSP_DEFAULT_BUTTON_SIZE_PT * 100.0));
    atomic_store(&gDragLayoutPending, 0);
    pthread_mutex_lock(&gLock);
    memset(&gShared, 0, sizeof gShared);
    pthread_mutex_unlock(&gLock);
}

__attribute__((constructor)) static void tapspam_ctor(void) {
    @try {
        gInstalled = YES;
        tsp_reset_runtime();
        rl_log(@"[tapspam] TapSpam tweak loaded (tweak=TapSpam prefix=[tapspam] level=%.0f size=%.0f shape=circle g_rl_ready=%d)",
              UIWindowLevelAlert + kTSWindowLevelOffset, TSP_DEFAULT_BUTTON_SIZE_PT, g_rl_ready);
        rl_pref_changed("TapSpam", ^{ tsp_pref_changed(); });
        dispatch_async(rl_tweak_queue(), ^{
            @try {
                if (!gInstalled) return;
                NSDictionary *cleanup = nil;
                if (g_rl_ready && g_inj_ready) {
                    cleanup = @{@"done": @YES, @"ok": @YES, @"sent": @0, @"errors": @0,
                                @"skipped": @YES,
                                @"reason": @"cancel_all disabled: no blind synthetic up/cancel at inject (physical-finger safety)"};
                }
                NSMutableDictionary *ic = cleanup ? [cleanup mutableCopy] : [NSMutableDictionary dictionary];
                ic[@"done"] = @(cleanup ? YES : NO);
                ic[@"at"] = @([[NSDate date] timeIntervalSince1970]);
                if (!cleanup) ic[@"error"] = @"skipped: bridge not ready";
                gInitCleanup = [ic copy];
                BOOL inj = (g_rl_ready != 0 && g_inj_ready != 0);
                if (inj) {
                    tsp_refresh_geometry();
                    tsp_prefs_load();
                    if (gEnabledPref) tsp_button_show(YES);
                }
                rl_log(@"[tapspam] ready: enabled=%d shown=%d injected=%d size=%.0f shape=%s base=%.1f max=%.1f tol=%.0f initCleanup done=%d ok=%@ sent=%@ errors=%@",
                      gEnabledPref ? 1 : 0, gButtonShown ? 1 : 0, inj ? 1 : 0, gCfg.buttonSizePt, tsp_shape_name(gCfg.shape),
                      gCfg.baseRateHz, gCfg.maxRateHz, gCfg.rateTolerancePct,
                      cleanup ? 1 : 0, ic[@"ok"] ?: @NO, ic[@"sent"] ?: @0, ic[@"errors"] ?: @0);
            } @catch (id e) {
                gLastError = [NSString stringWithFormat:@"init: %@", e];
                rl_log(@"[tapspam] initial apply exception: %@", e);
            }
        });
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"ctor: %@", e];
        rl_log(@"[tapspam] constructor exception: %@", e);
    }
}
