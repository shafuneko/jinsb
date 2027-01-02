// TouchInject.m - synthetic touch injection ("合成タッチ注入", tweak identifier TouchInject).
//
// Compiled into jinsb as a self-authored tweak source:
//     tools/add_tweak.sh tweak_sources/TouchInject TouchInject
// (plain Objective-C, no Logos/Theos needed; generated arm64e assembly goes to
// jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s).
//
// Design
//   * A tweak's code runs in this app; the objects it works on live in SpringBoard (RLTweak / Bridge).
//     Touch injection therefore never injects into the game: digitizer (IOHIDEvent) events are built
//     and dispatched from SpringBoard. KnivesESP / the ESP overlay stay read-only external readers.
//   * Candidate APIs, resolved at run time with dlopen/dlsym + rl_fn / SpringBoard dlopen+dlsym
//     (every call guarded with @try; missing symbols are reported in touchinject_status()):
//       - "iohid_local": build the hand/finger events locally in jinsb with IOKit's
//         IOHIDEventCreateDigitizerEvent + IOHIDEventCreateDigitizerFingerEvent, serialize with
//         IOHIDEventCreateData, then in SpringBoard: IOHIDEventCreateWithBytes -> IOHIDEventSetSenderID
//         -> IOHIDEventSystemClientCreate / IOHIDEventSystemClientDispatchEvent. Same as Cmd.m finger().
//       - "iohid_sb": build the hand/finger events directly in SpringBoard by calling
//         IOHIDEventCreateDigitizerEvent / IOHIDEventCreateDigitizerFingerEvent with a register+stack
//         call frame (rl_raw), set fields (IOHIDEventSetIntegerValue / IOHIDEventSetFloatValue /
//         IOHIDEventAppendEvent), then IOHIDEventSetSenderID + IOHIDEventSystemClientDispatchEvent.
//       - "sb_enqueue": build in SpringBoard and call UIApplication -_enqueueHIDEvent: (probed with
//         respondsToSelector / -respondsToSelector:). EXPERIMENTAL: manual api:"sb_enqueue" only; it did
//         not deliver on iPad13,4 / iOS 27.2.1 and is never chosen by "auto". Safe to call (no crash).
//       - "bks_send": REMOVED AND DISABLED. On iPad13,4 / iOS 27.2.1 calling
//         BKSHIDEventSendToFocusedProcess(event) without BKSHIDEventSetDigitizerInfo context binding
//         crashed jinsb immediately (MCP connection dropped, 401 after restart). All BKS loading,
//         probing and sending was deleted; api:"bks_send" is rejected locally with ok:NO and no remote
//         call is made. Do not re-enable without full digitizer-info/context binding.
//     "auto" tries only iohid_local -> iohid_sb (both verified to deliver to the test view on device);
//     a fallback happens only when a step fails before dispatch (missing symbol, null event, call
//     timeout). Delivery itself is reported through the test view counter (test_tap / test_drag).
//   * Coordinates: x,y are upright logical points by default (ESP scene coordinates). space can be
//     "upright" (default), "natural" (natural portrait points) or "normalized" (0..1 of the upright
//     display). Rotation comes from SpringBoard's activeInterfaceOrientation (fallbacks: UIDevice,
//     FBSOrientationObserver, active UIWindowScene, last value); natural size from UIScreen.mainScreen.
//     The raw HID digitizer coordinate sent is 0..1 in natural portrait axes (see TouchInjectCore.h).
//   * Sender ID: the real AppleMultitouchDevice IORegistry entry ID is looked up in SpringBoard when
//     possible (IOHIDEventSetSenderID with the touch panel's registry ID, as AuiTO does); if that
//     fails it falls back to 0x8000000817319372 (Cmd.m default). touchinject_config(@{@"senderId":...})
//     pins an explicit value (0 = auto again).
//   * Test view: TouchInjectTestWindow (UIWindow, Alert + 20, hidden by default) is a SMALL window
//     covering only the orange TouchInjectTestView box in the upright centre. -[UITouch locationInView:nil]
//     returns window-LOCAL coordinates, so the recorded point adds the window frame origin before
//     converting (TouchInjectCore ti_window_local_to_natural). test_tap/test_drag report lastPoint and
//     matchedTestPoint; they never touch the ESP overlay (Alert + 5) or TouchGuard windows (Alert + 12)
//     and never become key window.
//   * Respring safety: window proxies are retired (kept alive, never released into a new SpringBoard)
//     when g_inj_sbpid changes; cached SpringBoard symbol addresses / event client / sender ID are
//     dropped on the same change. If the bridge is not ready no remote call is made.
//   * No prefs, no timers, no hooks on existing classes. Public C API in jinsb/TouchInject.h.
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
#import <dlfcn.h>
#import <mach/mach_time.h>
#import <CoreFoundation/CoreFoundation.h>
#import "TouchInject.h"
#import "TouchInjectCore.h"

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
extern int rl_raw(uint64_t signed_fn, const void *frame, uint32_t framelen, void *ret, int retain_x0);
extern void *rl_scratch(size_t n, uint64_t *target_address);
extern uint64_t rl_block_export(id block);
extern int rl_block_unuse(uint64_t remote);
extern uint64_t rl_export(id object, NSMutableArray *owned);
extern void rl_release_owned(NSMutableArray *owned);
extern uint64_t (*g_pump_sign)(uint64_t addr);          // Pump.m: sign a target address (arm64e key A, modifier 0)

NSString *const kTouchInjectTweakIdentifier = @"TouchInject";

static NSString *const kTITweak = @"TouchInject";
static const double kTITestWindowLevelOffset = 20.0;        // above TouchGuard (Alert + 12) and ESP (Alert + 5)
static const double kTITestPhaseDelayUs = 80000.0;          // wait after test_tap for SpringBoard to deliver touches
static const uint32_t kTIOSMaxSerializedBytes = 0x20000u;

// SpringBoard's private orientation method (same source as TouchGuard / ScriptCanvas) and the
// FrontBoardServices observer. Both return a UIInterfaceOrientation value (1..4).
@interface UIApplication (TouchInjectActiveOrientation)
- (NSInteger)activeInterfaceOrientation;
@end
@interface FBSOrientationObserver : NSObject
- (NSInteger)activeInterfaceOrientation;
@end

// ---------------- test view classes (twins live in SpringBoard) ----------------
@interface TouchInjectTestWindow : UIWindow
@end
@interface TouchInjectTestView : UIView
@end

static void ti_test_touch(NSSet *touches, int phase);
static void ti_test_layout(void);
static void ti_test_window_retire(void);

@implementation TouchInjectTestView
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { ti_test_touch(touches, TI_PHASE_DOWN); } @catch (id e) {}
}
- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { ti_test_touch(touches, TI_PHASE_MOVE); } @catch (id e) {}
}
- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { ti_test_touch(touches, TI_PHASE_UP); } @catch (id e) {}
}
- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)event;
    @try { ti_test_touch(touches, TI_PHASE_CANCEL); } @catch (id e) {}
}
@end

@implementation TouchInjectTestWindow
@end

// ---------------- state ----------------
typedef struct {
    /* geometry / orientation snapshot (tweak queue writes, test callbacks read) */
    double naturalW, naturalH;
    int rotation;
    int haveGeometry;
    double winW, winH;
    int winMode;                            // TiWindowMode of the test window
    int haveWinGeometry;
    /* injection counters */
    long long taps, downs, moves, ups, cancels, sends, failures;
    /* per-finger last state (upright logical points) */
    double fingerX[TI_MAX_FINGERS], fingerY[TI_MAX_FINGERS];
    double fingerRawX[TI_MAX_FINGERS], fingerRawY[TI_MAX_FINGERS];
    double fingerDownAt[TI_MAX_FINGERS];    // CACurrentMediaTime() when the finger went down (0 = not down)
    int fingerHas[TI_MAX_FINGERS];
    int fingerActive[TI_MAX_FINGERS];
    int fingerLastPhase[TI_MAX_FINGERS];
    /* last injected touch */
    double lastX, lastY;
    double lastRawX, lastRawY;
    double lastAt;
    int lastFinger, lastPhase, lastValid;
    /* test view counters / geometry (window coords = window-LOCAL point returned by locationInView:nil) */
    long long testTaps, testTouchesBegan, testTouchesMoved, testTouchesEnded, testTouchesCancelled;
    double lastTestWX, lastTestWY, lastTestNX, lastTestNY, lastTestX, lastTestY;
    double lastTestSX, lastTestSY;          // window-local point + test window frame origin (screen / scene space)
    int lastTestPhase, lastTestValid;
    double testRectUpright[4];              // x,y,w,h in upright logical points
    double testCenterUpright[2];
    double testRectNatural[4];              // x,y,w,h in natural portrait points
    double testCenterNatural[2];
    double testWinFrame[4];                 // test window frame x,y,w,h in its window coordinate space
    int testWinFrameValid;
    int testRectValid;
} TiState;

static BOOL gInstalled;
static TiState gState;                      // guarded by gLock
static pthread_mutex_t gLock = PTHREAD_MUTEX_INITIALIZER;

// ---------------- physical touch detection state ----------------
// The tracker is fed from two independent sources (both exclude the synthetic finger pairs):
//   * a local IOHIDEventSystemClient event monitor in this app (sees digitizer events if the app has
//     permission; callback runs on a dedicated CFRunLoop thread in this process),
//   * a SpringBoard UIApplication -_enqueueHIDEvent: hook that inspects raw digitizer events arriving at
//     SpringBoard (same reserved-pair exclusion).
// physicalActive is true while at least one non-synthetic (physical) digitizer finger is down.
static TiPhysicalTracker gPhysTrack;        // guarded by gLock
static _Atomic int gPhysActive;             // fast read for touch.physicalActive()/status
static _Atomic int gPhysCount;
static _Atomic unsigned long long gPhysSeq;
typedef struct {
    int attempted, started, available, running, failed;
    int matchingSet, clientCount;
    long long callbackCount;
    long long localPhysicalSamples;
    double localPhysicalLastAt;
    void *client;
    void *client2;
    char error[192];
    long long events, digitizerEvents, fingerEvents, syntheticIgnored, adds, removes, updates;
    double lastEventAt;
    int lastType, lastIndex, lastIdentity, lastRange, lastTouch, lastMask;
    int lastParentType, lastParentIndex, lastParentIdentity, lastParentMask, lastParentRange, lastParentTouch, lastParentChildren;
    double lastParentAt;
    uint64_t lastSenderID;
    /* SpringBoard _enqueueHIDEvent: hook */
    int hookInstalled, hookConfirmed, hookAttempted;
    uint64_t hookAppClass, hookSel, hookOrigIMP, hookHookIMP;
    void *hookOrigFn;
    long long hookEvents, hookDigitizerEvents, hookFingerEvents, hookSyntheticIgnored;
    double hookLastEventAt;
    int hookErrorCode;
    char hookError[160];
} TiPhysDetect;
static TiPhysDetect gPhysMon;
static void (*gEnqOrigFn)(id, SEL, uint64_t);

// Last synthetic digitizer event tree sent (for physical+synthetic coexistence debugging / status).
typedef struct {
    int valid, targetFinger, phase, childCount, activeAfter;
    uint32_t handIndex, handIdentity, parentMask;
    int parentRange, parentTouch;
    double at;
    int childId[TI_MAX_FINGERS];
    uint32_t childIndex[TI_MAX_FINGERS], childIdentity[TI_MAX_FINGERS], childMask[TI_MAX_FINGERS];
    int childRange[TI_MAX_FINGERS], childTouch[TI_MAX_FINGERS];
    double childRawX[TI_MAX_FINGERS], childRawY[TI_MAX_FINGERS];
} TiDispatchDiag;
static TiDispatchDiag gDispatchDiag;        // guarded by gLock

// SpringBoard IOHID service polling fallback. IOHIDEventSystemClient event callbacks are not guaranteed
// to be delivered to a normal app (and a SpringBoard UIApplication only sees touches routed to SpringBoard
// itself, not touches routed to the foreground game). Copying the latest digitizer event from the
// AppleMultitouchDevice IOHIDServiceClient inside SpringBoard works with the same privileged client used
// for injection and is polled only when the event monitors have produced no digitizer events.
typedef struct {
    int attempted, available, ready, matchingSet, clientDedicated;
    uint64_t sbpid, client, service, servicesArray;
    long long services, polls, events, nulls, parsed, digitizerEvents, fingerEvents, syntheticIgnored, errors;
    long long physicalSamples;
    double lastPollAt, lastEventAt;
    int lastType, lastChildren, lastIndex, lastIdentity, lastRange, lastTouch, lastMask;
    int lastParentType, lastParentIndex, lastParentIdentity, lastParentMask, lastParentRange, lastParentTouch, lastParentChildren;
    double lastParentAt;
    uint64_t lastSenderID;
    int conformCount;
    uint64_t conformIDs[8];
    char error[192];
    uint64_t fnCopyServices, fnArrayCount, fnArrayAt, fnConforms, fnRegistryID, fnCopyEvent;
    uint64_t fnGetType, fnCreateData, fnDataLen, fnDataPtr, fnMemcpy, fnRelease, fnCFRetain;
} TiPhysPoll;
static TiPhysPoll gPhysPoll;

enum { TI_PHYS_SRC_LOCAL = 0, TI_PHYS_SRC_ENQUEUE = 1, TI_PHYS_SRC_SERVICE_POLL = 2 };

// tweak-queue-only state
static NSString *gLastError;
static NSString *gLastAction;
static NSDictionary *gLastCoords;
static int gLastGoodApi = TI_API_AUTO;
static uint64_t gSenderIdOverride;          // 0 = auto discover
static uint32_t gSyntheticHandIndex = 99;   // distinct digitizer hand/collection index (physical hand is usually 0/1)
static uint32_t gSyntheticHandIdentity = 0x100; // distinct from physical hand identity (usually 1)
static int gSyntheticIncludeActive = 1;     // every synthetic hand event carries all active synthetic fingers
static NSDictionary *gInitCleanup;          // result of the Inject/load-time residual touch cleanup
static long long gApiSends[TI_API_COUNT];
static long long gApiFails[TI_API_COUNT];
static double gApiLastAt[TI_API_COUNT];

// test view objects (tweak queue only; gTestLabel is read by callbacks under gLock)
static TouchInjectTestWindow *gTestWin;
static TouchInjectTestView *gTestView;
static UILabel *gTestLabel;
static BOOL gTestShown;
static uint64_t gTestWindowSBpid;
static BOOL gTestWindowModeKnown;
static int gTestWindowMode;
static NSMutableArray *gRetiredProxies;

// ---------------- small helpers ----------------
static double ti_clampd(double v, double lo, double hi) {
    if (!isfinite(v)) return lo;
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static NSString *ti_trim_lower(NSString *s) {
    if (![s isKindOfClass:NSString.class]) return nil;
    NSString *t = [s stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    return t.length ? t.lowercaseString : nil;
}

static NSDictionary *ti_error_result(NSString *message, NSDictionary *coords) {
    return @{@"ok": @NO, @"api": @"", @"coords": coords ?: @{}, @"error": message ?: @"error", @"logTag": @"[touchinject]"};
}

static void ti_set_last_error(NSString *message) {
    gLastError = [message copy];
}

static void ti_phys_note_sample(int index, int identity, int range, int touch, int cancelled, int mask, int source) {
    int wasActive = atomic_load(&gPhysActive);
    pthread_mutex_lock(&gLock);
    int r = ti_physical_update(&gPhysTrack, (uint32_t)index, (uint32_t)identity, range, touch, cancelled);
    if (source == TI_PHYS_SRC_ENQUEUE) {
        gPhysMon.hookFingerEvents++;
        if (r == TI_PHYS_IGNORED_SYNTHETIC) gPhysMon.hookSyntheticIgnored++;
    } else if (source == TI_PHYS_SRC_SERVICE_POLL) {
        gPhysPoll.fingerEvents++;
        if (r == TI_PHYS_IGNORED_SYNTHETIC) gPhysPoll.syntheticIgnored++;
        gPhysPoll.lastIndex = index; gPhysPoll.lastIdentity = identity;
        gPhysPoll.lastRange = range; gPhysPoll.lastTouch = touch; gPhysPoll.lastMask = mask;
    } else {
        gPhysMon.fingerEvents++;
        if (r == TI_PHYS_IGNORED_SYNTHETIC) gPhysMon.syntheticIgnored++;
        gPhysMon.lastIndex = index; gPhysMon.lastIdentity = identity;
        gPhysMon.lastRange = range; gPhysMon.lastTouch = touch; gPhysMon.lastMask = mask;
    }
    if (r == TI_PHYS_ADDED) gPhysMon.adds++;
    else if (r == TI_PHYS_UPDATED) gPhysMon.updates++;
    else if (r == TI_PHYS_REMOVED) gPhysMon.removes++;
    int active = ti_physical_active(&gPhysTrack);
    int cnt = ti_physical_count(&gPhysTrack);
    atomic_store(&gPhysActive, active);
    atomic_store(&gPhysCount, cnt);
    atomic_fetch_add(&gPhysSeq, 1);
    double now = CACurrentMediaTime();
    if (active) gPhysMon.lastEventAt = now;
    if (source == TI_PHYS_SRC_LOCAL &&
        (r == TI_PHYS_ADDED || r == TI_PHYS_UPDATED || r == TI_PHYS_REMOVED)) {
        gPhysMon.localPhysicalSamples++;
        gPhysMon.localPhysicalLastAt = now;
    }
    if (source == TI_PHYS_SRC_SERVICE_POLL &&
        (r == TI_PHYS_ADDED || r == TI_PHYS_UPDATED || r == TI_PHYS_REMOVED)) {
        gPhysPoll.physicalSamples++;
    }
    if (source == TI_PHYS_SRC_ENQUEUE) gPhysMon.hookLastEventAt = now;
    if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.lastEventAt = now;
    pthread_mutex_unlock(&gLock);
    if (wasActive != active) {
        rl_log(@"[touchinject] physicalActive %d -> %d count=%d source=%d index=%d identity=%d range=%d touch=%d mask=0x%x",
              wasActive ? 1 : 0, active ? 1 : 0, cnt, source, index, identity, range, touch, mask);
    }
}

static void ti_phys_clear_all(void) {
    pthread_mutex_lock(&gLock);
    int had = gPhysTrack.count;
    ti_physical_init(&gPhysTrack);
    gPhysMon.removes += had;
    atomic_store(&gPhysActive, 0);
    atomic_store(&gPhysCount, 0);
    if (had) atomic_fetch_add(&gPhysSeq, 1);
    pthread_mutex_unlock(&gLock);
}

static void ti_retire_object(id object) {
    if (!object) return;
    if (!gRetiredProxies) gRetiredProxies = [NSMutableArray array];
    [gRetiredProxies addObject:object];
}

// ---------------- orientation / geometry ----------------
static UIWindowScene *ti_active_scene(void) {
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

static int ti_map_orientation(int o) {
    switch (o) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}

static BOOL gOrientNotifStarted;
static int gDetectRawDevice, gDetectRawUI, gDetectRawScene, gDetectRawActive, gDetectRawFBS;
static int gDetectedRotation;
static BOOL gHaveRotation;
static NSString *gRotationSource = @"none";
static double gLastOrientPoll;

static int ti_detect_rotation(BOOL force) {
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
    @try { UIWindowScene *sc = ti_active_scene(); if (sc) scene = (int)sc.interfaceOrientation; } @catch (id e) { scene = 0; }
    gDetectRawDevice = dev; gDetectRawUI = sb; gDetectRawScene = scene; gDetectRawActive = active; gDetectRawFBS = fbs;
    int r = ti_map_orientation(active); gRotationSource = @"active";
    if (r < 0) { r = ti_map_orientation(dev); gRotationSource = @"device"; }
    if (r < 0) { r = ti_map_orientation(fbs); gRotationSource = @"fbs"; }
    if (r < 0) { r = ti_map_orientation(scene); gRotationSource = @"scene"; }
    if (r < 0 && gHaveRotation) { r = gDetectedRotation; gRotationSource = @"last"; }
    if (r < 0) { r = 0; gRotationSource = @"none"; }
    gDetectedRotation = r; gHaveRotation = YES;
    return r;
}

// Re-read the natural screen size and orientation; returns the rotation or -1 when the bridge is not ready.
static int ti_refresh_geometry(void) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return -1;
    double natW = 0.0, natH = 0.0;
    @try {
        CGRect sb = [UIScreen mainScreen].bounds;
        if (sb.size.width > 1.0 && sb.size.height > 1.0) {
            double w = sb.size.width, h = sb.size.height;
            natW = w < h ? w : h;                           // natural portrait: shorter side is the width
            natH = w < h ? h : w;
        }
    } @catch (id e) {}
    if (natW <= 1.0 || natH <= 1.0) {
        pthread_mutex_lock(&gLock);
        if (gState.haveGeometry) { natW = gState.naturalW; natH = gState.naturalH; }
        pthread_mutex_unlock(&gLock);
        if (natW <= 1.0 || natH <= 1.0) { natW = 402.0; natH = 874.0; }
    }
    int rot = ti_detect_rotation(NO);
    pthread_mutex_lock(&gLock);
    gState.naturalW = natW; gState.naturalH = natH; gState.rotation = rot; gState.haveGeometry = 1;
    pthread_mutex_unlock(&gLock);
    if (gTestWin) ti_test_layout();
    return rot;
}

// ---------------- local (jinsb) IOKit symbols ----------------
typedef CFTypeRef (*TiCreateDigitizerEventFn)(CFAllocatorRef, uint64_t, uint32_t, uint32_t, uint32_t,
                                              uint32_t, uint32_t, double, double, double, double, double,
                                              uint8_t, uint8_t, uint32_t);
typedef CFTypeRef (*TiCreateFingerEventFn)(CFAllocatorRef, uint64_t, uint32_t, uint32_t, uint32_t,
                                           double, double, double, double, double, uint8_t, uint8_t, uint32_t);
typedef void (*TiSetIntFn)(CFTypeRef, uint32_t, int64_t);
typedef void (*TiSetFloatFn)(CFTypeRef, uint32_t, double);
typedef void (*TiAppendFn)(CFTypeRef, CFTypeRef, uint8_t);
typedef CFTypeRef (*TiCreateDataFn)(CFAllocatorRef, CFTypeRef);
typedef CFTypeRef (*TiCreateWithBytesFn)(CFAllocatorRef, const void *, CFIndex);
typedef CFTypeRef (*TiHIDClientCreateFn)(CFAllocatorRef);
typedef int (*TiHIDSetMatchingFn)(CFTypeRef, CFTypeRef);
typedef void (*TiHIDSetDispatchQueueFn)(CFTypeRef, dispatch_queue_t);
typedef void (*TiHIDEventCallbackFn)(void *, void *, uint64_t, uint64_t);
typedef void (*TiHIDRegisterCallbackFn)(CFTypeRef, TiHIDEventCallbackFn, void *, void *);
typedef void (*TiHIDScheduleRunLoopFn)(CFTypeRef, CFRunLoopRef, CFStringRef);
typedef int (*TiHIDGetTypeFn)(CFTypeRef);
typedef int64_t (*TiHIDGetIntegerFn)(CFTypeRef, uint32_t);
typedef CFTypeRef (*TiHIDGetChildrenFn)(CFTypeRef);
typedef uint64_t (*TiHIDGetSenderIDFn)(CFTypeRef);

typedef struct {
    int tried, ok;
    int monitorOk;
    int registerBlockSymbol;
    void *handle;
    char path[192];
    TiCreateDigitizerEventFn createDigitizerEvent;
    TiCreateFingerEventFn createFingerEvent;
    TiSetIntFn setIntegerValue;
    TiSetFloatFn setFloatValue;
    TiAppendFn appendEvent;
    TiCreateDataFn createData;
    TiCreateWithBytesFn createWithBytes;
    TiHIDClientCreateFn monitorClientCreate;
    TiHIDClientCreateFn monitorSimpleClientCreate;
    TiHIDRegisterCallbackFn monitorRegisterCallback;
    TiHIDScheduleRunLoopFn monitorSchedule;
    TiHIDSetMatchingFn monitorSetMatching;
    TiHIDSetDispatchQueueFn monitorSetDispatchQueue;
    TiHIDGetTypeFn getType;
    TiHIDGetIntegerFn getIntegerValue;
    TiHIDGetChildrenFn getChildren;
    TiHIDGetSenderIDFn getSenderID;
} TiLocalHID;

static TiLocalHID gLocalHID;

static void ti_load_local_hid(void) {
    if (gLocalHID.tried) return;
    gLocalHID.tried = 1;
    const char *paths[2] = {
        "/System/Library/Frameworks/IOKit.framework/IOKit",
        "/System/Library/PrivateFrameworks/IOKit.framework/IOKit",
    };
    for (int i = 0; i < 2; i++) {
        @try {
            void *h = dlopen(paths[i], RTLD_NOW);
            if (h) {
                gLocalHID.handle = h;
                strlcpy(gLocalHID.path, paths[i], sizeof gLocalHID.path);
                break;
            }
        } @catch (id e) {}
    }
    void *handle = gLocalHID.handle;
    if (handle) {
        gLocalHID.createDigitizerEvent = (TiCreateDigitizerEventFn)dlsym(handle, "IOHIDEventCreateDigitizerEvent");
        gLocalHID.createFingerEvent = (TiCreateFingerEventFn)dlsym(handle, "IOHIDEventCreateDigitizerFingerEvent");
        gLocalHID.setIntegerValue = (TiSetIntFn)dlsym(handle, "IOHIDEventSetIntegerValue");
        gLocalHID.setFloatValue = (TiSetFloatFn)dlsym(handle, "IOHIDEventSetFloatValue");
        gLocalHID.appendEvent = (TiAppendFn)dlsym(handle, "IOHIDEventAppendEvent");
        gLocalHID.createData = (TiCreateDataFn)dlsym(handle, "IOHIDEventCreateData");
        gLocalHID.createWithBytes = (TiCreateWithBytesFn)dlsym(handle, "IOHIDEventCreateWithBytes");
        gLocalHID.monitorClientCreate = (TiHIDClientCreateFn)dlsym(handle, "IOHIDEventSystemClientCreate");
        gLocalHID.monitorSimpleClientCreate = (TiHIDClientCreateFn)dlsym(handle, "IOHIDEventSystemClientCreateSimpleClient");
        gLocalHID.monitorRegisterCallback = (TiHIDRegisterCallbackFn)dlsym(handle, "IOHIDEventSystemClientRegisterEventCallback");
        gLocalHID.monitorSchedule = (TiHIDScheduleRunLoopFn)dlsym(handle, "IOHIDEventSystemClientScheduleWithRunLoop");
        gLocalHID.monitorSetMatching = (TiHIDSetMatchingFn)dlsym(handle, "IOHIDEventSystemClientSetMatching");
        gLocalHID.monitorSetDispatchQueue = (TiHIDSetDispatchQueueFn)dlsym(handle, "IOHIDEventSystemClientSetDispatchQueue");
        gLocalHID.registerBlockSymbol = dlsym(handle, "IOHIDEventSystemClientRegisterEventBlock") != NULL;
        gLocalHID.getType = (TiHIDGetTypeFn)dlsym(handle, "IOHIDEventGetType");
        gLocalHID.getIntegerValue = (TiHIDGetIntegerFn)dlsym(handle, "IOHIDEventGetIntegerValue");
        gLocalHID.getChildren = (TiHIDGetChildrenFn)dlsym(handle, "IOHIDEventGetChildren");
        gLocalHID.getSenderID = (TiHIDGetSenderIDFn)dlsym(handle, "IOHIDEventGetSenderID");
    } else {
        gLocalHID.createDigitizerEvent = (TiCreateDigitizerEventFn)dlsym(RTLD_DEFAULT, "IOHIDEventCreateDigitizerEvent");
        gLocalHID.createFingerEvent = (TiCreateFingerEventFn)dlsym(RTLD_DEFAULT, "IOHIDEventCreateDigitizerFingerEvent");
        gLocalHID.setIntegerValue = (TiSetIntFn)dlsym(RTLD_DEFAULT, "IOHIDEventSetIntegerValue");
        gLocalHID.setFloatValue = (TiSetFloatFn)dlsym(RTLD_DEFAULT, "IOHIDEventSetFloatValue");
        gLocalHID.appendEvent = (TiAppendFn)dlsym(RTLD_DEFAULT, "IOHIDEventAppendEvent");
        gLocalHID.createData = (TiCreateDataFn)dlsym(RTLD_DEFAULT, "IOHIDEventCreateData");
        gLocalHID.createWithBytes = (TiCreateWithBytesFn)dlsym(RTLD_DEFAULT, "IOHIDEventCreateWithBytes");
        gLocalHID.monitorClientCreate = (TiHIDClientCreateFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientCreate");
        gLocalHID.monitorSimpleClientCreate = (TiHIDClientCreateFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientCreateSimpleClient");
        gLocalHID.monitorRegisterCallback = (TiHIDRegisterCallbackFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientRegisterEventCallback");
        gLocalHID.monitorSchedule = (TiHIDScheduleRunLoopFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientScheduleWithRunLoop");
        gLocalHID.monitorSetMatching = (TiHIDSetMatchingFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientSetMatching");
        gLocalHID.monitorSetDispatchQueue = (TiHIDSetDispatchQueueFn)dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientSetDispatchQueue");
        gLocalHID.registerBlockSymbol = dlsym(RTLD_DEFAULT, "IOHIDEventSystemClientRegisterEventBlock") != NULL;
        gLocalHID.getType = (TiHIDGetTypeFn)dlsym(RTLD_DEFAULT, "IOHIDEventGetType");
        gLocalHID.getIntegerValue = (TiHIDGetIntegerFn)dlsym(RTLD_DEFAULT, "IOHIDEventGetIntegerValue");
        gLocalHID.getChildren = (TiHIDGetChildrenFn)dlsym(RTLD_DEFAULT, "IOHIDEventGetChildren");
        gLocalHID.getSenderID = (TiHIDGetSenderIDFn)dlsym(RTLD_DEFAULT, "IOHIDEventGetSenderID");
        strlcpy(gLocalHID.path, "(RTLD_DEFAULT)", sizeof gLocalHID.path);
    }
    gLocalHID.ok = (gLocalHID.createDigitizerEvent && gLocalHID.createFingerEvent && gLocalHID.setIntegerValue &&
                    gLocalHID.setFloatValue && gLocalHID.appendEvent && gLocalHID.createData) ? 1 : 0;
    gLocalHID.monitorOk = (gLocalHID.monitorClientCreate && gLocalHID.monitorRegisterCallback && gLocalHID.monitorSchedule &&
                           gLocalHID.getType && gLocalHID.getIntegerValue) ? 1 : 0;
    // The pump resolves C function names in this app with dlsym(RTLD_DEFAULT) and slides shared-cache
    // addresses into SpringBoard. Make sure IOKit is visible there when it was only loaded RTLD_LOCAL.
    if (gLocalHID.handle && g_rl_ready && g_inj_ready) {
        uint64_t probe = 0;
        @try { probe = rl_fn("IOHIDEventSystemClientCreate"); } @catch (id e) { probe = 0; }
        if (!probe) {
            @try { dlopen(gLocalHID.path, RTLD_NOW | RTLD_GLOBAL); } @catch (id e) {}
        }
    }
    rl_log(@"[touchinject] local IOKit: path=%s handle=%d ok=%d create=%d finger=%d setInt=%d setFloat=%d append=%d data=%d",
          gLocalHID.path, gLocalHID.handle ? 1 : 0, gLocalHID.ok,
          gLocalHID.createDigitizerEvent ? 1 : 0, gLocalHID.createFingerEvent ? 1 : 0,
          gLocalHID.setIntegerValue ? 1 : 0, gLocalHID.setFloatValue ? 1 : 0,
          gLocalHID.appendEvent ? 1 : 0, gLocalHID.createData ? 1 : 0);
}

// ---------------- physical touch detection: local IOHIDEventSystemClient monitor ----------------
// IOHIDEventTypeDigitizer = 11. A digitizer event carries finger child events (and/or finger fields on
// the event itself): index (0x000B0005), identity (0x000B0006), eventMask (0x000B0007), range (0x000B0008),
// touch (0x000B0009), transducer type (0x000B0004; 3 = hand, 2 = finger).
static void ti_phys_parse_digitizer_local(CFTypeRef event, int source) {
    TiLocalHID *h = &gLocalHID;
    if (!event || !h->getType || !h->getIntegerValue) return;
    CFTypeRef kids = h->getChildren ? h->getChildren(event) : NULL;
    int kidCount = 0;
    if (kids && CFGetTypeID(kids) == CFArrayGetTypeID()) kidCount = (int)CFArrayGetCount((CFArrayRef)kids);
    int pType = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_TYPE);
    int pIndex = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_INDEX);
    int pIdentity = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_IDENTITY);
    int pMask = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_EVENT_MASK);
    int pRange = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_RANGE);
    int pTouch = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_TOUCH);
    BOOL firstParent = NO;
    double parentNow = CACurrentMediaTime();
    if (source == TI_PHYS_SRC_SERVICE_POLL) {
        pthread_mutex_lock(&gLock);
        gPhysPoll.lastChildren = kidCount;
        if (gPhysPoll.lastParentAt == 0.0) firstParent = YES;
        gPhysPoll.lastParentType = pType; gPhysPoll.lastParentIndex = pIndex;
        gPhysPoll.lastParentIdentity = pIdentity; gPhysPoll.lastParentMask = pMask;
        gPhysPoll.lastParentRange = pRange; gPhysPoll.lastParentTouch = pTouch;
        gPhysPoll.lastParentChildren = kidCount; gPhysPoll.lastParentAt = parentNow;
        pthread_mutex_unlock(&gLock);
    } else {
        pthread_mutex_lock(&gLock);
        if (gPhysMon.lastParentAt == 0.0) firstParent = YES;
        gPhysMon.lastParentType = pType; gPhysMon.lastParentIndex = pIndex;
        gPhysMon.lastParentIdentity = pIdentity; gPhysMon.lastParentMask = pMask;
        gPhysMon.lastParentRange = pRange; gPhysMon.lastParentTouch = pTouch;
        gPhysMon.lastParentChildren = kidCount; gPhysMon.lastParentAt = parentNow;
        pthread_mutex_unlock(&gLock);
    }
    if (firstParent) {
        rl_log(@"[touchinject] physical parent (%s): type=%d index=%d identity=%d mask=0x%x range=%d touch=%d children=%d",
              source == TI_PHYS_SRC_SERVICE_POLL ? "servicePoll" : "hidMonitor",
              pType, pIndex, pIdentity, pMask, pRange, pTouch, kidCount);
    }
    int processed = 0;
    if (kidCount > 0) {
        for (int i = 0; i < kidCount && i < 32; i++) {
            CFTypeRef ch = CFArrayGetValueAtIndex((CFArrayRef)kids, i);
            if (!ch) continue;
            if (h->getType(ch) != 11) continue;
            int type = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_TYPE);
            if (type == (int)TI_TRANSDUCER_HAND) continue;
            int index = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_INDEX);
            int identity = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_IDENTITY);
            int mask = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_EVENT_MASK);
            int range = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_RANGE);
            int touch = (int)h->getIntegerValue(ch, TI_FIELD_DIGITIZER_TOUCH);
            int cancelled = (mask & (int)TI_DIGITIZER_EVENT_CANCEL) ? 1 : 0;
            if (!range && !touch && !cancelled && (mask & (int)TI_DIGITIZER_EVENT_RANGE) && (mask & (int)TI_DIGITIZER_EVENT_TOUCH)) {
                range = 1; touch = 1;                       // field values unavailable: fall back to mask bits
            }
            ti_phys_note_sample(index, identity, range, touch, cancelled, mask, source);
            processed++;
        }
    }
    if (kids) CFRelease(kids);
    if (processed > 0) return;
    int type = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_TYPE);
    int mask = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_EVENT_MASK);
    int range = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_RANGE);
    int touch = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_TOUCH);
    int index = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_INDEX);
    int identity = (int)h->getIntegerValue(event, TI_FIELD_DIGITIZER_IDENTITY);
    if (type == (int)TI_TRANSDUCER_HAND || (index == 0 && identity <= 1)) {
        if (!range && !touch && !(mask & (int)TI_DIGITIZER_EVENT_TOUCH)) ti_phys_clear_all();
        return;
    }
    if (index == 0 && identity == 0) return;
    int cancelled = (mask & (int)TI_DIGITIZER_EVENT_CANCEL) ? 1 : 0;
    if (!range && !touch && !cancelled && (mask & (int)TI_DIGITIZER_EVENT_RANGE) && (mask & (int)TI_DIGITIZER_EVENT_TOUCH)) {
        range = 1; touch = 1;
    }
    ti_phys_note_sample(index, identity, range, touch, cancelled, mask, source);
}

static void ti_phys_hid_callback(void *target, void *refcon, uint64_t service, uint64_t event) {
    (void)target; (void)refcon; (void)service;
    CFTypeRef ev = (CFTypeRef)(uintptr_t)event;
    if (!ev || !gLocalHID.getType) return;
    int type = gLocalHID.getType(ev);
    uint64_t senderID = gLocalHID.getSenderID ? gLocalHID.getSenderID(ev) : 0;
    long long evCount = 0;
    pthread_mutex_lock(&gLock);
    gPhysMon.callbackCount++;
    gPhysMon.events++;
    evCount = gPhysMon.events;
    gPhysMon.lastType = type;
    gPhysMon.lastSenderID = senderID;
    gPhysMon.lastEventAt = CACurrentMediaTime();
    pthread_mutex_unlock(&gLock);
    if (evCount == 1) rl_log(@"[touchinject] physical hidMonitor first event type=%d", type);
    if (type != 11) return;                               // kIOHIDEventTypeDigitizer
    pthread_mutex_lock(&gLock);
    gPhysMon.digitizerEvents++;
    pthread_mutex_unlock(&gLock);
    ti_phys_parse_digitizer_local(ev, TI_PHYS_SRC_LOCAL);
}

// Digitizer service matching dictionary for IOHIDEventSystemClientSetMatching. variant 0 = touch screen
// (PrimaryUsagePage 0x0D / PrimaryUsage 0x04), variant 1 = all digitizers (PrimaryUsagePage only).
static CFDictionaryRef ti_phys_make_matching(int variant) {
    CFMutableDictionaryRef d = CFDictionaryCreateMutable(kCFAllocatorDefault, 0,
                                                         &kCFTypeDictionaryKeyCallBacks,
                                                         &kCFTypeDictionaryValueCallBacks);
    if (!d) return NULL;
    int page = 0x0D;
    CFNumberRef np = CFNumberCreate(kCFAllocatorDefault, kCFNumberIntType, &page);
    if (np) { CFDictionarySetValue(d, CFSTR("PrimaryUsagePage"), np); CFRelease(np); }
    if (variant == 0) {
        int usage = 0x04;
        CFNumberRef nu = CFNumberCreate(kCFAllocatorDefault, kCFNumberIntType, &usage);
        if (nu) { CFDictionarySetValue(d, CFSTR("PrimaryUsage"), nu); CFRelease(nu); }
    }
    return d;
}

static void *ti_phys_monitor_thread(void *arg) {
    (void)arg;
    TiLocalHID *h = &gLocalHID;
    CFTypeRef clients[2] = { NULL, NULL };
    int count = 0, matching = 0;
    if (h->monitorClientCreate) {
        CFTypeRef c = h->monitorClientCreate(NULL);
        if (c) {
            if (h->monitorSetMatching) {
                CFDictionaryRef d = ti_phys_make_matching(0);
                if (d) { (void)h->monitorSetMatching(c, d); CFRelease(d); matching = 1; }
            }
            clients[count++] = c;
        }
    }
    if (h->monitorSimpleClientCreate) {
        CFTypeRef c = h->monitorSimpleClientCreate(NULL);
        if (c) clients[count++] = c;
    } else if (h->monitorClientCreate) {
        CFTypeRef c = h->monitorClientCreate(NULL);
        if (c) {
            if (h->monitorSetMatching) {
                CFDictionaryRef d = ti_phys_make_matching(1);
                if (d) { (void)h->monitorSetMatching(c, d); CFRelease(d); matching = 1; }
            }
            clients[count++] = c;
        }
    }
    if (count <= 0) {
        pthread_mutex_lock(&gLock);
        gPhysMon.failed = 1;
        snprintf(gPhysMon.error, sizeof gPhysMon.error, "IOHIDEventSystemClientCreate/CreateSimpleClient returned NULL");
        pthread_mutex_unlock(&gLock);
        return NULL;
    }
    for (int i = 0; i < count; i++) {
        h->monitorRegisterCallback(clients[i], ti_phys_hid_callback, NULL, NULL);
        if (h->monitorSchedule) h->monitorSchedule(clients[i], CFRunLoopGetCurrent(), kCFRunLoopDefaultMode);
        else if (h->monitorSetDispatchQueue) h->monitorSetDispatchQueue(clients[i], dispatch_get_global_queue(0, 0));
    }
    pthread_mutex_lock(&gLock);
    gPhysMon.client = (void *)clients[0];
    gPhysMon.client2 = count > 1 ? (void *)clients[1] : NULL;
    gPhysMon.clientCount = count;
    gPhysMon.matchingSet = matching;
    gPhysMon.running = 1;
    gPhysMon.started = 1;
    pthread_mutex_unlock(&gLock);
    CFRunLoopRun();
    return NULL;
}

static void ti_phys_monitor_start_local(void) {
    pthread_mutex_lock(&gLock);
    if (gPhysMon.attempted) { pthread_mutex_unlock(&gLock); return; }
    gPhysMon.attempted = 1;
    pthread_mutex_unlock(&gLock);
    ti_load_local_hid();
    TiLocalHID *h = &gLocalHID;
    BOOL canCreate = (h->monitorClientCreate || h->monitorSimpleClientCreate) ? YES : NO;
    BOOL canSchedule = (h->monitorSchedule || h->monitorSetDispatchQueue) ? YES : NO;
    BOOL ok = (canCreate && h->monitorRegisterCallback && canSchedule && h->getType && h->getIntegerValue) ? YES : NO;
    pthread_mutex_lock(&gLock);
    gPhysMon.available = ok ? 1 : 0;
    if (!ok) {
        gPhysMon.failed = 1;
        snprintf(gPhysMon.error, sizeof gPhysMon.error,
                 "monitor symbols missing: client=%d simple=%d register=%d schedule=%d setQueue=%d getType=%d getInteger=%d",
                 h->monitorClientCreate ? 1 : 0, h->monitorSimpleClientCreate ? 1 : 0,
                 h->monitorRegisterCallback ? 1 : 0, h->monitorSchedule ? 1 : 0,
                 h->monitorSetDispatchQueue ? 1 : 0,
                 h->getType ? 1 : 0, h->getIntegerValue ? 1 : 0);
        pthread_mutex_unlock(&gLock);
        return;
    }
    gPhysMon.started = 1;                               // thread launch in progress
    gPhysMon.matchingSet = h->monitorSetMatching ? 1 : 0;
    pthread_mutex_unlock(&gLock);
    rl_log(@"[touchinject] physical monitor start: client=%d simple=%d setMatching=%d schedule=%d setQueue=%d registerBlockSymbol=%d",
          h->monitorClientCreate ? 1 : 0, h->monitorSimpleClientCreate ? 1 : 0,
          h->monitorSetMatching ? 1 : 0, h->monitorSchedule ? 1 : 0,
          h->monitorSetDispatchQueue ? 1 : 0, h->registerBlockSymbol ? 1 : 0);
    pthread_t th;
    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
    int rc = pthread_create(&th, &attr, ti_phys_monitor_thread, NULL);
    pthread_attr_destroy(&attr);
    if (rc != 0) {
        pthread_mutex_lock(&gLock);
        gPhysMon.started = 0; gPhysMon.failed = 1;
        snprintf(gPhysMon.error, sizeof gPhysMon.error, "pthread_create failed (%d)", rc);
        pthread_mutex_unlock(&gLock);
    }
}

// ---------------- SpringBoard symbol resolution / raw calls ----------------
enum { TI_FW_IOKIT = 0, TI_FW_DEFAULT = 1 };

static NSMutableDictionary *gSBCache;
static uint64_t gSBCacheSBpid;
static uint64_t gSBHandleIOKit, gSBHandleDefault;
static uint64_t gSBClient;
static uint64_t gSBClientPid;
static uint64_t gSenderId;
static NSString *gSenderIdSource;
static uint64_t gSenderIdPid;
static BOOL gSBDefaultTried;

static void ti_sb_reset_generation(void) {
    // SpringBoard changed (respring): drop cached target addresses and objects without any remote call.
    [gSBCache removeAllObjects];
    gSBCacheSBpid = g_inj_sbpid;
    gSBHandleIOKit = 0; gSBHandleDefault = 0;
    gSBClient = 0; gSBClientPid = 0;
    gSenderId = 0; gSenderIdSource = nil; gSenderIdPid = 0;
    gSBDefaultTried = NO;
}

static void ti_sb_cache_check(void) {
    if (!gSBCache) gSBCache = [NSMutableDictionary dictionary];
    if (gSBCacheSBpid != g_inj_sbpid) ti_sb_reset_generation();
}

static uint64_t ti_sb_sym(const char *name, int fw) {
    if (!name || g_rl_ready == 0 || g_inj_ready == 0) return 0;
    ti_sb_cache_check();
    NSString *key = [NSString stringWithFormat:@"sym:%d:%s", fw, name];
    NSNumber *cached = gSBCache[key];
    if (cached) return cached.unsignedLongLongValue;
    uint64_t addr = 0;
    @try {
        if (fw == TI_FW_IOKIT || fw == TI_FW_DEFAULT) addr = rl_fn(name);
        if (!addr && fw == TI_FW_IOKIT) {
            if (!gSBHandleIOKit) {
                gSBHandleIOKit = rl_c("dlopen", 2, rl_cstr("/System/Library/Frameworks/IOKit.framework/IOKit"), 2ull /* RTLD_NOW */);
                rl_log(@"[touchinject] SpringBoard dlopen IOKit handle=0x%llx", (unsigned long long)gSBHandleIOKit);
            }
            if (gSBHandleIOKit) addr = rl_c("dlsym", 2, gSBHandleIOKit, rl_cstr(name));
        }
        if (!addr && (fw == TI_FW_DEFAULT || fw == TI_FW_IOKIT)) {
            if (!gSBDefaultTried || fw == TI_FW_IOKIT) {
                uint64_t a = rl_c("dlsym", 2, (uint64_t)-2 /* RTLD_DEFAULT */, rl_cstr(name));
                if (a) { addr = a; gSBDefaultTried = YES; }
            }
        }
    } @catch (id e) { addr = 0; }
    gSBCache[key] = @(addr);
    return addr;
}

// One raw call into SpringBoard with integer/pointer arguments in x0..x2.
// Function pointers returned by a SpringBoard dlsym may carry no target PAC: normalise every pointer to
// the signed form the pump's ___invoking___ expects (same operation as rl_fn / pump_fn).
static uint64_t ti_fn_for_target(uint64_t fn) {
    if (!fn) return 0;
    if (g_pump_sign) return g_pump_sign(fn & 0x7fffffffffULL);
    return fn;
}

static uint64_t ti_sb_call(uint64_t fn, uint64_t a0, uint64_t a1, uint64_t a2, int nargs, BOOL *ok) {
    if (ok) *ok = NO;
    if (!fn) return 0;
    fn = ti_fn_for_target(fn);
    uint8_t frame[TI_FRAME_SIZE];
    memset(frame, 0, sizeof frame);
    uint64_t args[3] = { a0, a1, a2 };
    for (int i = 0; i < nargs && i < 3; i++) memcpy(frame + 8 * i, &args[i], 8);
    uint8_t ret[TI_FRAME_SIZE];
    memset(ret, 0, sizeof ret);
    int e = -1;
    @try { e = rl_raw(fn, frame, TI_FRAME_SIZE, ret, 0); } @catch (id ex) { e = -1; }
    if (e != 0) return 0;
    if (ok) *ok = YES;
    uint64_t r = 0;
    memcpy(&r, ret, 8);
    return r;
}

static uint64_t ti_sb_call4(uint64_t fn, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3, BOOL *ok) {
    if (ok) *ok = NO;
    if (!fn) return 0;
    fn = ti_fn_for_target(fn);
    uint8_t frame[TI_FRAME_SIZE];
    memset(frame, 0, sizeof frame);
    uint64_t args[4] = { a0, a1, a2, a3 };
    for (int i = 0; i < 4; i++) memcpy(frame + 8 * i, &args[i], 8);
    uint8_t ret[TI_FRAME_SIZE];
    memset(ret, 0, sizeof ret);
    int e = -1;
    @try { e = rl_raw(fn, frame, TI_FRAME_SIZE, ret, 0); } @catch (id ex) { e = -1; }
    if (e != 0) return 0;
    if (ok) *ok = YES;
    uint64_t r = 0;
    memcpy(&r, ret, 8);
    return r;
}

static uint64_t ti_call_frame(uint64_t fn, const uint8_t *frame, uint32_t len, BOOL *ok) {
    if (ok) *ok = NO;
    if (!fn) return 0;
    fn = ti_fn_for_target(fn);
    uint8_t ret[TI_FRAME_SIZE];
    memset(ret, 0, sizeof ret);
    int e = -1;
    @try { e = rl_raw(fn, frame, len, ret, 0); } @catch (id ex) { e = -1; }
    if (e != 0) return 0;
    if (ok) *ok = YES;
    uint64_t r = 0;
    memcpy(&r, ret, 8);
    return r;
}

// ---------------- physical touch detection: SpringBoard UIApplication -_enqueueHIDEvent: hook ----------------
// Copies a digitizer event's serialized bytes from SpringBoard into local memory and parses it with the
// local IOKit functions (the same parser as the local monitor). Synthetic reserved finger pairs are ignored.
static uint64_t gEnqFnGetType, gEnqFnGetSenderID, gEnqFnCreateData, gEnqFnDataLen, gEnqFnDataPtr, gEnqFnMemcpy, gEnqFnRelease;

static int ti_phys_resolve_remote_parse_symbols(void) {
    if (!gEnqFnGetType) gEnqFnGetType = ti_sb_sym("IOHIDEventGetType", TI_FW_IOKIT);
    if (!gEnqFnGetSenderID) gEnqFnGetSenderID = ti_sb_sym("IOHIDEventGetSenderID", TI_FW_IOKIT);
    if (!gEnqFnCreateData) gEnqFnCreateData = ti_sb_sym("IOHIDEventCreateData", TI_FW_IOKIT);
    if (!gEnqFnDataLen) gEnqFnDataLen = ti_sb_sym("CFDataGetLength", TI_FW_DEFAULT);
    if (!gEnqFnDataPtr) gEnqFnDataPtr = ti_sb_sym("CFDataGetBytePtr", TI_FW_DEFAULT);
    if (!gEnqFnMemcpy) gEnqFnMemcpy = ti_sb_sym("memcpy", TI_FW_DEFAULT);
    if (!gEnqFnRelease) gEnqFnRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
    return (gEnqFnGetType && gEnqFnCreateData && gEnqFnDataLen && gEnqFnDataPtr && gEnqFnMemcpy && gEnqFnRelease) ? 1 : 0;
}

// source: TI_PHYS_SRC_ENQUEUE or TI_PHYS_SRC_SERVICE_POLL. Copies the event bytes to local memory and
// feeds the same local digitizer parser (which excludes the reserved synthetic finger pairs).
static int ti_phys_parse_remote_event(uint64_t event, int source) {
    if (!event) return 0;
    ti_phys_resolve_remote_parse_symbols();
    if (!gEnqFnGetType) return 0;
    BOOL ok = NO;
    int type = (int)ti_sb_call(gEnqFnGetType, event, 0, 0, 1, &ok);
    uint64_t senderID = gEnqFnGetSenderID ? ti_sb_call(gEnqFnGetSenderID, event, 0, 0, 1, NULL) : 0;
    long long evCount = 0;
    pthread_mutex_lock(&gLock);
    if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.events++;
    else gPhysMon.hookEvents++;
    if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.lastSenderID = senderID;
    else gPhysMon.lastSenderID = senderID;
    evCount = (source == TI_PHYS_SRC_SERVICE_POLL) ? gPhysPoll.events : gPhysMon.hookEvents;
    pthread_mutex_unlock(&gLock);
    if (evCount == 1) {
        rl_log(@"[touchinject] physical %s first event type=%d ok=%d",
              source == TI_PHYS_SRC_SERVICE_POLL ? "servicePoll" : "enqueueHook", type, ok ? 1 : 0);
    }
    if (!ok) return 0;
    if (type != 11) {
        pthread_mutex_lock(&gLock);
        if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.lastType = type;
        pthread_mutex_unlock(&gLock);
        return 0;
    }
    pthread_mutex_lock(&gLock);
    if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.lastType = type;
    else gPhysMon.hookDigitizerEvents++;
    if (source == TI_PHYS_SRC_SERVICE_POLL) gPhysPoll.digitizerEvents++;
    pthread_mutex_unlock(&gLock);
    if (!gEnqFnCreateData || !gEnqFnDataLen || !gEnqFnDataPtr || !gEnqFnMemcpy || !gEnqFnRelease) return 0;
    if (!gLocalHID.createWithBytes) {
        if (source == TI_PHYS_SRC_SERVICE_POLL) {
            strlcpy(gPhysPoll.error, "local IOHIDEventCreateWithBytes unavailable", sizeof gPhysPoll.error);
        } else {
            gPhysMon.hookErrorCode = 1;
            strlcpy(gPhysMon.hookError, "local IOHIDEventCreateWithBytes unavailable", sizeof gPhysMon.hookError);
        }
        return 0;
    }
    BOOL okd = NO;
    uint64_t data = ti_sb_call(gEnqFnCreateData, 0, event, 0, 2, &okd);
    if (!okd || !data) return 0;
    int parsed = 0;
    int64_t len = (int64_t)ti_sb_call(gEnqFnDataLen, data, 0, 0, 1, NULL);
    if (len > 0 && len <= 0x10000) {
        uint64_t ptr = ti_sb_call(gEnqFnDataPtr, data, 0, 0, 1, NULL);
        if (ptr) {
            uint64_t taddr = 0;
            void *local = rl_scratch((size_t)len, &taddr);
            if (local) {
                BOOL okc = NO;
                ti_sb_call(gEnqFnMemcpy, taddr, ptr, (uint64_t)len, 3, &okc);
                if (okc) {
                    CFTypeRef ev = gLocalHID.createWithBytes(NULL, local, (CFIndex)len);
                    if (ev) {
                        ti_phys_parse_digitizer_local(ev, source);
                        CFRelease(ev);
                        parsed = 1;
                    }
                }
            }
        }
    }
    ti_sb_call(gEnqFnRelease, data, 0, 0, 1, NULL);
    if (source == TI_PHYS_SRC_SERVICE_POLL) {
        pthread_mutex_lock(&gLock);
        if (parsed) gPhysPoll.parsed++;
        pthread_mutex_unlock(&gLock);
    }
    return parsed;
}

static void ti_enqueue_hid_hook(id self, SEL _cmd, uint64_t event) {
    if (gEnqOrigFn) gEnqOrigFn(self, _cmd, event);
    @try { ti_phys_parse_remote_event(event, TI_PHYS_SRC_ENQUEUE); } @catch (id e) {}
}

static void ti_phys_enqueue_hook_start(void) {
    if (gPhysMon.hookAttempted) return;
    pthread_mutex_lock(&gLock);
    gPhysMon.hookAttempted = 1;
    pthread_mutex_unlock(&gLock);
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) {
        strlcpy(gPhysMon.hookError, "not injected", sizeof gPhysMon.hookError);
        return;
    }
    @try {
        Class appClsLocal = NSClassFromString(@"UIApplication");
        uint64_t appCls = rl_class("UIApplication"), sel = rl_sel("_enqueueHIDEvent:");
        if (!appClsLocal || !appCls || !sel) {
            strlcpy(gPhysMon.hookError, "SpringBoard UIApplication/_enqueueHIDEvent: not found", sizeof gPhysMon.hookError);
            return;
        }
        if (!ti_phys_resolve_remote_parse_symbols()) {
            snprintf(gPhysMon.hookError, sizeof gPhysMon.hookError,
                     "hook symbols missing: getType=%d createData=%d dataLen=%d dataPtr=%d memcpy=%d release=%d",
                     gEnqFnGetType ? 1 : 0, gEnqFnCreateData ? 1 : 0, gEnqFnDataLen ? 1 : 0,
                     gEnqFnDataPtr ? 1 : 0, gEnqFnMemcpy ? 1 : 0, gEnqFnRelease ? 1 : 0);
            return;
        }
        uint64_t m = rl_c("class_getInstanceMethod", 2, appCls, sel);
        uint64_t orig = m ? rl_c("method_getImplementation", 1, m) : 0;
        if (!orig) {
            strlcpy(gPhysMon.hookError, "no original IMP for _enqueueHIDEvent:", sizeof gPhysMon.hookError);
            return;
        }
        IMP origStub = NULL;
        SEL selLocal = sel_registerName("_enqueueHIDEvent:");
        MSHookMessageEx(appClsLocal, selLocal, (IMP)ti_enqueue_hid_hook, &origStub);
        if (!origStub) {
            strlcpy(gPhysMon.hookError, "MSHookMessageEx returned no original trampoline", sizeof gPhysMon.hookError);
            return;
        }
        gEnqOrigFn = (void (*)(id, SEL, uint64_t))origStub;
        uint64_t m2 = rl_c("class_getInstanceMethod", 2, appCls, sel);
        uint64_t hookIMP = m2 ? rl_c("method_getImplementation", 1, m2) : 0;
        if (!hookIMP || hookIMP == orig) {
            strlcpy(gPhysMon.hookError, "_enqueueHIDEvent: hook IMP unchanged (see [HOOK] log)", sizeof gPhysMon.hookError);
            gEnqOrigFn = NULL;
            return;
        }
        gPhysMon.hookAppClass = appCls;
        gPhysMon.hookSel = sel;
        gPhysMon.hookOrigIMP = orig;
        gPhysMon.hookHookIMP = hookIMP;
        gPhysMon.hookInstalled = 1;
        gPhysMon.hookConfirmed = 1;
    } @catch (id e) {
        strlcpy(gPhysMon.hookError, [[NSString stringWithFormat:@"hook exception: %@", e] UTF8String], sizeof gPhysMon.hookError);
        gPhysMon.hookInstalled = 0;
        gPhysMon.hookConfirmed = 0;
    }
}

static void ti_phys_monitor_start(void) {
    ti_phys_monitor_start_local();
    ti_phys_enqueue_hook_start();
}

static uint64_t ti_sb_client(BOOL *ok) {
    if (ok) *ok = NO;
    ti_sb_cache_check();
    if (gSBClient && gSBClientPid == g_inj_sbpid) { if (ok) *ok = YES; return gSBClient; }
    uint64_t fn = ti_sb_sym("IOHIDEventSystemClientCreate", TI_FW_IOKIT);
    if (!fn) return 0;
    BOOL callOk = NO;
    uint64_t client = ti_sb_call(fn, 0, 0, 0, 1, &callOk);
    if (!callOk || !client) return 0;
    gSBClient = client;
    gSBClientPid = g_inj_sbpid;
    if (ok) *ok = YES;
    return client;
}

static uint64_t ti_sb_set_float(uint64_t fn, uint64_t event, uint32_t field, double value) {
    if (!fn || !event) return 0;
    uint8_t frame[TI_FRAME_SIZE];
    memset(frame, 0, sizeof frame);
    uint64_t x0 = event, x1 = field, bits = 0;
    memcpy(&bits, &value, 8);
    memcpy(frame + 0, &x0, 8);
    memcpy(frame + 8, &x1, 8);
    memcpy(frame + 0x50, &bits, 8);                     // q0
    BOOL ok = NO;
    return ti_call_frame(fn, frame, TI_FRAME_SIZE, &ok);
}

// Resolve the real touch panel sender ID (AppleMultitouchDevice IORegistry entry ID) inside SpringBoard;
// falls back to TI_SENDER_ID_FALLBACK. Cached per SpringBoard pid; explicit override wins.
static uint64_t ti_effective_sender_id(NSString **sourceOut) {
    ti_sb_cache_check();
    if (gSenderIdOverride != 0) {
        if (sourceOut) *sourceOut = @"override";
        return gSenderIdOverride;
    }
    if (gSenderId != 0 && gSenderIdPid == g_inj_sbpid) {
        if (sourceOut) *sourceOut = gSenderIdSource ?: @"cached";
        return gSenderId;
    }
    uint64_t found = 0;
    NSString *source = nil;
    @try {
        uint64_t fnMatch = ti_sb_sym("IOServiceMatching", TI_FW_IOKIT);
        uint64_t fnGetService = ti_sb_sym("IOServiceGetMatchingService", TI_FW_IOKIT);
        uint64_t fnGetEntryID = ti_sb_sym("IORegistryEntryGetRegistryEntryID", TI_FW_IOKIT);
        uint64_t fnRelease = ti_sb_sym("IOObjectRelease", TI_FW_IOKIT);
        if (fnMatch && fnGetService && fnGetEntryID) {
            BOOL callOk = NO;
            uint64_t dict = ti_sb_call(fnMatch, rl_cstr("AppleMultitouchDevice"), 0, 0, 1, &callOk);
            if (callOk && dict) {
                uint64_t service = ti_sb_call(fnGetService, 0 /* kIOMasterPortDefault */, dict, 0, 2, &callOk);
                if (callOk && service) {
                    uint64_t taddr = 0;
                    uint64_t *local = (uint64_t *)rl_scratch(8, &taddr);
                    if (local) *local = 0;
                    BOOL idOk = NO;
                    if (local) {
                        ti_sb_call(fnGetEntryID, service, taddr, 0, 2, &idOk);
                        uint64_t entry = idOk ? *local : 0;
                        if (entry) { found = entry; source = @"ioregistry:AppleMultitouchDevice"; }
                    }
                    if (fnRelease) ti_sb_call(fnRelease, service, 0, 0, 1, NULL);
                }
            }
        }
    } @catch (id e) { found = 0; }
    if (!found) {
        found = TI_SENDER_ID_FALLBACK;
        source = @"fallback:0x8000000817319372";
    }
    gSenderId = found; gSenderIdSource = source; gSenderIdPid = g_inj_sbpid;
    rl_log(@"[touchinject] senderId resolved: 0x%llx source=%@", (unsigned long long)found, source ?: @"?");
    if (sourceOut) *sourceOut = source ?: @"";
    return found;
}

// ---------------- physical touch detection: SpringBoard IOHID service polling fallback ----------------
// iOS delivers touches for the foreground game directly to the game process; SpringBoard's UIApplication
// hooks and a sandboxed app's own IOHIDEventSystemClient event callback can therefore stay at zero events.
// The SpringBoard IOHID client can still enumerate the AppleMultitouchDevice IOHIDServiceClient
// (IOHIDEventSystemClientCopyServices + IOHIDServiceClientConformsTo 0x0D/0x04 + GetRegistryID == senderId)
// and copy its latest digitizer event with IOHIDServiceClientCopyEvent. The event bytes are serialized and
// fed through the same local digitizer parser (reserved synthetic pairs excluded).
static uint64_t ti_phys_make_remote_matching(int variant) {
    (void)variant;
    @try {
        NSMutableArray *owned = [NSMutableArray array];
        uint64_t key = rl_export(@"PrimaryUsagePage", owned);
        uint64_t val = rl_export(@(0x0D), owned);
        uint64_t dict = 0;
        if (key && val) dict = rl_m(rl_class("NSDictionary"), "dictionaryWithObjectsAndKeys:", 2, val, key);
        rl_release_owned(owned);
        if (!dict) return 0;
        uint64_t retainFn = ti_sb_sym("CFRetain", TI_FW_DEFAULT);
        if (retainFn) {
            BOOL ok = NO;
            uint64_t retained = ti_sb_call(retainFn, dict, 0, 0, 1, &ok);
            if (ok && retained) return retained;
        }
        return 0;
    } @catch (id e) { return 0; }
}

static void ti_phys_poll_init(void) {
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return;
    if (gPhysPoll.sbpid == g_inj_sbpid && gPhysPoll.attempted) return;
    memset(&gPhysPoll, 0, sizeof gPhysPoll);
    gPhysPoll.sbpid = g_inj_sbpid;
    gPhysPoll.attempted = 1;
    ti_sb_cache_check();
    if (!ti_phys_resolve_remote_parse_symbols()) {
        snprintf(gPhysPoll.error, sizeof gPhysPoll.error,
                 "remote parse symbols missing: getType=%d createData=%d dataLen=%d dataPtr=%d memcpy=%d release=%d",
                 gEnqFnGetType ? 1 : 0, gEnqFnCreateData ? 1 : 0, gEnqFnDataLen ? 1 : 0,
                 gEnqFnDataPtr ? 1 : 0, gEnqFnMemcpy ? 1 : 0, gEnqFnRelease ? 1 : 0);
        return;
    }
    gPhysPoll.fnCopyServices = ti_sb_sym("IOHIDEventSystemClientCopyServices", TI_FW_IOKIT);
    gPhysPoll.fnArrayCount = ti_sb_sym("CFArrayGetCount", TI_FW_DEFAULT);
    gPhysPoll.fnArrayAt = ti_sb_sym("CFArrayGetValueAtIndex", TI_FW_DEFAULT);
    gPhysPoll.fnConforms = ti_sb_sym("IOHIDServiceClientConformsTo", TI_FW_IOKIT);
    gPhysPoll.fnRegistryID = ti_sb_sym("IOHIDServiceClientGetRegistryID", TI_FW_IOKIT);
    gPhysPoll.fnCopyEvent = ti_sb_sym("IOHIDServiceClientCopyEvent", TI_FW_IOKIT);
    gPhysPoll.fnGetType = gEnqFnGetType;
    gPhysPoll.fnCreateData = gEnqFnCreateData;
    gPhysPoll.fnDataLen = gEnqFnDataLen;
    gPhysPoll.fnDataPtr = gEnqFnDataPtr;
    gPhysPoll.fnMemcpy = gEnqFnMemcpy;
    gPhysPoll.fnRelease = gEnqFnRelease;
    gPhysPoll.fnCFRetain = ti_sb_sym("CFRetain", TI_FW_DEFAULT);
    if (!gPhysPoll.fnCopyServices || !gPhysPoll.fnArrayCount || !gPhysPoll.fnArrayAt ||
        !gPhysPoll.fnConforms || !gPhysPoll.fnCopyEvent) {
        snprintf(gPhysPoll.error, sizeof gPhysPoll.error,
                 "service poll symbols missing: copyServices=%d arrayCount=%d arrayAt=%d conforms=%d registryID=%d copyEvent=%d",
                 gPhysPoll.fnCopyServices ? 1 : 0, gPhysPoll.fnArrayCount ? 1 : 0,
                 gPhysPoll.fnArrayAt ? 1 : 0, gPhysPoll.fnConforms ? 1 : 0,
                 gPhysPoll.fnRegistryID ? 1 : 0, gPhysPoll.fnCopyEvent ? 1 : 0);
        return;
    }
    BOOL okClient = NO;
    uint64_t client = 0;
    uint64_t fnClientCreate = ti_sb_sym("IOHIDEventSystemClientCreate", TI_FW_IOKIT);
    uint64_t fnSetMatching = ti_sb_sym("IOHIDEventSystemClientSetMatching", TI_FW_IOKIT);
    if (fnClientCreate) {
        BOOL okCreate = NO;
        client = ti_sb_call(fnClientCreate, 0, 0, 0, 1, &okCreate);
        if (!okCreate) client = 0;
    }
    if (client) {
        gPhysPoll.clientDedicated = 1;
        if (fnSetMatching) {
            uint64_t dict = ti_phys_make_remote_matching(0);
            if (dict) {
                BOOL okMatch = NO;
                (void)ti_sb_call(fnSetMatching, client, dict, 0, 2, &okMatch);
                if (okMatch) gPhysPoll.matchingSet = 1;
            }
        }
    }
    if (!client) {
        okClient = NO;
        client = ti_sb_client(&okClient);
        if (!okClient) client = 0;
    }
    if (!client) {
        strlcpy(gPhysPoll.error, "SpringBoard IOHIDEventSystemClientCreate failed", sizeof gPhysPoll.error);
        return;
    }
    gPhysPoll.client = client;
    BOOL okArr = NO;
    uint64_t services = ti_sb_call(gPhysPoll.fnCopyServices, client, 0, 0, 1, &okArr);
    if (!okArr || !services) {
        strlcpy(gPhysPoll.error, "IOHIDEventSystemClientCopyServices failed/NULL", sizeof gPhysPoll.error);
        return;
    }
    gPhysPoll.servicesArray = services;
    int n = (int)ti_sb_call(gPhysPoll.fnArrayCount, services, 0, 0, 1, NULL);
    gPhysPoll.services = n;
    uint64_t sender = ti_effective_sender_id(NULL);
    uint64_t firstTouch = 0, matched = 0;
    for (int i = 0; i < n && i < 200; i++) {
        uint64_t s = ti_sb_call(gPhysPoll.fnArrayAt, services, (uint64_t)i, 0, 2, NULL);
        if (!s) continue;
        uint64_t con = ti_sb_call(gPhysPoll.fnConforms, s, 13, 4, 3, NULL);
        if (!(con & 1)) continue;
        uint64_t rid = gPhysPoll.fnRegistryID ? ti_sb_call(gPhysPoll.fnRegistryID, s, 0, 0, 1, NULL) : 0;
        if (rid && gPhysPoll.conformCount < 8) gPhysPoll.conformIDs[gPhysPoll.conformCount++] = rid;
        if (!firstTouch) firstTouch = s;
        if (sender && rid == sender) { matched = s; break; }
    }
    if (!matched) matched = firstTouch;
    gPhysPoll.service = matched;
    if (!matched) {
        snprintf(gPhysPoll.error, sizeof gPhysPoll.error,
                 "no digitizer touchscreen service (services=%d sender=0x%llx)", n, (unsigned long long)sender);
        return;
    }
    gPhysPoll.available = 1;
    gPhysPoll.ready = 1;
    rl_log(@"[touchinject] physical service poll ready: services=%d service=0x%llx sender=0x%llx copyEvent=%d registryIDFn=%d",
          n, (unsigned long long)matched, (unsigned long long)sender,
          gPhysPoll.fnCopyEvent ? 1 : 0, gPhysPoll.fnRegistryID ? 1 : 0);
}

static int ti_phys_poll_once(BOOL force) {
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return 0;
    ti_phys_poll_init();
    if (!gPhysPoll.ready) return 0;
    double now = CACurrentMediaTime();
    if (!force && gPhysPoll.lastPollAt > 0.0 && (now - gPhysPoll.lastPollAt) < 0.008) return 0;
    gPhysPoll.lastPollAt = now;
    pthread_mutex_lock(&gLock);
    gPhysPoll.polls++;
    pthread_mutex_unlock(&gLock);
    BOOL ok = NO;
    uint64_t event = ti_sb_call4(gPhysPoll.fnCopyEvent, gPhysPoll.service, 11, 0, 0, &ok);
    if (!ok) {
        pthread_mutex_lock(&gLock);
        gPhysPoll.errors++;
        strlcpy(gPhysPoll.error, "IOHIDServiceClientCopyEvent call failed", sizeof gPhysPoll.error);
        pthread_mutex_unlock(&gLock);
        return 0;
    }
    if (!event) {
        pthread_mutex_lock(&gLock);
        gPhysPoll.nulls++;
        pthread_mutex_unlock(&gLock);
        return 0;
    }
    int parsed = 0;
    @try { parsed = ti_phys_parse_remote_event(event, TI_PHYS_SRC_SERVICE_POLL); } @catch (id e) { parsed = 0; }
    if (gEnqFnRelease) ti_sb_call(gEnqFnRelease, event, 0, 0, 1, NULL);
    return parsed;
}

static void ti_phys_poll_pulse(void) {
    if (!gInstalled || g_rl_ready == 0 || g_inj_ready == 0) return;
    pthread_mutex_lock(&gLock);
    double localPhysicalLastAt = gPhysMon.localPhysicalLastAt;
    pthread_mutex_unlock(&gLock);
    // Poll only while the local monitor has not demonstrated physical (non-synthetic) digitizer samples
    // recently. A local monitor that only sees synthetic events must not suppress the polling fallback.
    if (localPhysicalLastAt <= 0.0 || CACurrentMediaTime() - localPhysicalLastAt >= 1.0) {
        (void)ti_phys_poll_once(NO);
    }
}

// ---------------- capability probe ----------------
static BOOL ti_class_has_sel(const char *className, const char *selName) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return NO;
    @try {
        uint64_t cls = rl_class(className);
        if (!cls) return NO;
        uint64_t sel = rl_sel(selName);
        if (!sel) return NO;
        return (rl_c("class_respondsToSelector", 2, cls, sel) & 1) ? YES : NO;
    } @catch (id e) { return NO; }
}

static BOOL ti_class_has_class_sel(const char *className, const char *selName) {
    if (g_rl_ready == 0 || g_inj_ready == 0) return NO;
    @try {
        uint64_t cls = rl_class(className);
        if (!cls) return NO;
        uint64_t meta = rl_c("object_getClass", 1, cls);
        if (!meta) return NO;
        uint64_t sel = rl_sel(selName);
        if (!sel) return NO;
        return (rl_c("class_respondsToSelector", 2, meta, sel) & 1) ? YES : NO;
    } @catch (id e) { return NO; }
}

static NSDictionary *gProbeResult;
static uint64_t gProbeSBpid;
static BOOL gApiAvailable[TI_API_COUNT];

static NSDictionary *ti_probe_capabilities(BOOL force) {
    if (!force && gProbeResult && gProbeSBpid == g_inj_sbpid) return gProbeResult;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        gProbeResult = @{@"ok": @NO, @"error": @"not injected", @"available": @{}, @"availableApis": @[],
                         @"experimentalApis": @[], @"autoApis": @[@"iohid_local", @"iohid_sb"]};
        gProbeSBpid = g_inj_sbpid;
        for (int i = 0; i < TI_API_COUNT; i++) gApiAvailable[i] = NO;
        return gProbeResult;
    }
    ti_load_local_hid();
    ti_sb_cache_check();
    @try {
        NSDictionary *localSyms = @{
            @"IOHIDEventCreateDigitizerEvent": @(gLocalHID.createDigitizerEvent != NULL),
            @"IOHIDEventCreateDigitizerFingerEvent": @(gLocalHID.createFingerEvent != NULL),
            @"IOHIDEventSetIntegerValue": @(gLocalHID.setIntegerValue != NULL),
            @"IOHIDEventSetFloatValue": @(gLocalHID.setFloatValue != NULL),
            @"IOHIDEventAppendEvent": @(gLocalHID.appendEvent != NULL),
            @"IOHIDEventCreateData": @(gLocalHID.createData != NULL),
        };
        const char *sbNames[] = {
            "IOHIDEventSystemClientCreate", "IOHIDEventSystemClientDispatchEvent",
            "IOHIDEventCreateWithBytes", "IOHIDEventSetSenderID",
            "IOHIDEventCreateDigitizerEvent", "IOHIDEventCreateDigitizerFingerEvent",
            "IOHIDEventSetIntegerValue", "IOHIDEventSetFloatValue", "IOHIDEventAppendEvent",
            "IOServiceMatching", "IOServiceGetMatchingService", "IORegistryEntryGetRegistryEntryID",
        };
        NSMutableDictionary *sbSyms = [NSMutableDictionary dictionary];
        for (size_t i = 0; i < sizeof sbNames / sizeof sbNames[0]; i++) {
            sbSyms[@(sbNames[i])] = @(ti_sb_sym(sbNames[i], TI_FW_IOKIT) != 0);
        }
        uint64_t cfRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
        sbSyms[@"CFRelease"] = @(cfRelease != 0);
        NSDictionary *selectors = @{
            @"UIApplication.sharedApplication": @(ti_class_has_class_sel("UIApplication", "sharedApplication")),
            @"UIApplication._enqueueHIDEvent:": @(ti_class_has_sel("UIApplication", "_enqueueHIDEvent:")),
            @"UIApplication._handleEventQueue:": @(ti_class_has_sel("UIApplication", "_handleEventQueue:")),
            @"UIApplication.sendEvent:": @(ti_class_has_sel("UIApplication", "sendEvent:")),
        };
        NSDictionary *classes = @{
            @"UIApplication": @(rl_class("UIApplication") != 0),
            @"UIWindow": @(rl_class("UIWindow") != 0),
            @"UITouch": @(rl_class("UITouch") != 0),
            @"UIEvent": @(rl_class("UIEvent") != 0),
        };
        BOOL sbClientCreate = [sbSyms[@"IOHIDEventSystemClientCreate"] boolValue];
        BOOL sbDispatch = [sbSyms[@"IOHIDEventSystemClientDispatchEvent"] boolValue];
        BOOL sbCreateBytes = [sbSyms[@"IOHIDEventCreateWithBytes"] boolValue];
        BOOL sbSetSender = [sbSyms[@"IOHIDEventSetSenderID"] boolValue];
        BOOL sbCreateParent = [sbSyms[@"IOHIDEventCreateDigitizerEvent"] boolValue];
        BOOL sbCreateFinger = [sbSyms[@"IOHIDEventCreateDigitizerFingerEvent"] boolValue];
        BOOL sbAppend = [sbSyms[@"IOHIDEventAppendEvent"] boolValue];
        BOOL localOk = gLocalHID.ok ? YES : NO;
        BOOL sbBuildOk = (sbClientCreate && sbDispatch && sbSetSender && sbCreateParent && sbCreateFinger && sbAppend);
        BOOL availLocal = (localOk && sbClientCreate && sbDispatch && sbCreateBytes && sbSetSender);
        BOOL availSB = sbBuildOk && (cfRelease != 0);
        BOOL availEnqueue = sbBuildOk && [selectors[@"UIApplication._enqueueHIDEvent:"] boolValue] && [classes[@"UIApplication"] boolValue];
        gApiAvailable[TI_API_IOHID_LOCAL] = availLocal;
        gApiAvailable[TI_API_IOHID_SB] = availSB;
        gApiAvailable[TI_API_SB_ENQUEUE] = availEnqueue;
        NSMutableDictionary *available = [NSMutableDictionary dictionary];
        NSMutableArray *availableApis = [NSMutableArray array];
        NSMutableArray *experimentalApis = [NSMutableArray array];
        for (int i = 0; i < TI_API_COUNT; i++) {
            available[@(ti_api_name(i))] = @(gApiAvailable[i] ? YES : NO);
            if (!gApiAvailable[i]) continue;
            if (ti_api_is_auto_candidate(i)) [availableApis addObject:@(ti_api_name(i))];
            else [experimentalApis addObject:@(ti_api_name(i))];
        }
        NSArray *autoApis = @[@"iohid_local", @"iohid_sb"];
        NSDictionary *probe = @{
            @"ok": @YES,
            @"local": @{@"ok": @(localOk), @"path": @(gLocalHID.path), @"handle": @(gLocalHID.handle != NULL), @"symbols": localSyms},
            @"springboard": @{@"symbols": sbSyms, @"selectors": selectors, @"classes": classes},
            @"available": available,
            @"availableApis": availableApis,
            @"experimentalApis": experimentalApis,
            @"autoApis": autoApis,
            @"notes": @{
                @"ptfake": @"UITouch fabrication (PTFakeTouch style) is not implemented: it needs private UIKit internals and was judged too risky for iOS 27; the SpringBoard UIApplication HID enqueue path is probed instead (UIApplication._enqueueHIDEvent:).",
                @"bks": @"bks_send was REMOVED: calling BKSHIDEventSendToFocusedProcess(event) without BKSHIDEventSetDigitizerInfo context binding crashed jinsb on iPad13,4 / iOS 27.2.1. The BKS framework is no longer loaded, probed or called; api:\"bks_send\" is rejected locally.",
                @"sb_enqueue": @"Experimental manual-only candidate: UIApplication -_enqueueHIDEvent: did not deliver to the test view on iOS 27.2.1; never selected by auto. Safe to call.",
            },
        };
        gProbeResult = probe;
        gProbeSBpid = g_inj_sbpid;
        return gProbeResult;
    } @catch (id e) {
        gProbeResult = @{@"ok": @NO, @"error": [NSString stringWithFormat:@"probe: %@", e]};
        gProbeSBpid = g_inj_sbpid;
        return gProbeResult;
    }
}

// ---------------- result helpers ----------------
static NSDictionary *ti_coords_dictionary(NSString *spaceName, double inputX, double inputY,
                                          const TiConversion *c, uint64_t senderId, NSString *senderSource) {
    return @{
        @"x": @(c->rawX), @"y": @(c->rawY),                     // raw HID normalized coordinates actually sent
        @"rawX": @(c->rawX), @"rawY": @(c->rawY),
        @"unit": @"normalized",
        @"naturalX": @(c->naturalX), @"naturalY": @(c->naturalY),
        @"naturalWidth": @(c->naturalW), @"naturalHeight": @(c->naturalH),
        @"uprightX": @(c->uprightX), @"uprightY": @(c->uprightY),
        @"uprightWidth": @(c->uprightW), @"uprightHeight": @(c->uprightH),
        @"rotation": @(c->rotation),
        @"space": spaceName ?: @"upright",
        @"input": @{@"x": @(inputX), @"y": @(inputY)},
        @"senderId": [NSString stringWithFormat:@"0x%llx", (unsigned long long)senderId],
        @"senderIdSource": senderSource ?: @"",
    };
}

static NSDictionary *ti_full_coords_dictionary(NSString *spaceName, double inputX, double inputY,
                                               const TiConversion *c, uint64_t senderId, NSString *senderSource) {
    return ti_coords_dictionary(spaceName, inputX, inputY, c, senderId, senderSource);
}

static NSDictionary *ti_input_error_coords(double inputX, double inputY) {
    return @{@"input": @{@"x": @(inputX), @"y": @(inputY)}};
}

// ---------------- HID dispatch attempts ----------------
static NSString *ti_missing_symbols_message(NSArray<NSString *> *missing) {
    return [NSString stringWithFormat:@"missing symbol(s): %@", [missing componentsJoinedByString:@", "]];
}

// A synthetic hand event is a complete snapshot of TouchInject's active synthetic fingers. Each finger
// keeps its reserved child index/identity (id 0..7 -> index id+1 / identity id+3). The parent hand uses
// reserved hand index/identity defaults (99 / 0x100) so it is a separate HID digitizer collection from
// the physical AppleMultitouchDevice hand (usually index 0/1, identity 1). Without this separation the
// physical hardware reports and synthetic reports replace/cancel each other's touches: a synthetic drag
// while a physical finger is held is ignored or merged into the physical touch (observed on
// iPhone17/iOS27.2.1: physical fire hold + synthetic id6 drag -> yaw -0.14 deg instead of -22 deg).
// ZXTouch-style collection fields are also set (hand IsDisplayIntegrated=1, Type=1, EventMask=0x23,
// Range/Touch=1 while active); child events carry IsDisplayIntegrated=1 + radii and factory type Finger.
typedef struct {
    int fingerId;
    int phase;
    uint32_t index, identity, eventMask;
    int range, touch;
    double rawX, rawY;
    int isTarget;
} TiFingerPlan;

typedef struct {
    TiFingerPlan fingers[TI_MAX_FINGERS];
    int count;
    int targetFingerId, targetPhase, activeAfter;
    double targetRawX, targetRawY;
    uint32_t handIndex, handIdentity, parentMask;
    int parentRange, parentTouch;
} TiDispatchPlan;

static void ti_build_dispatch_plan(int phase, const TiConversion *c, int fingerId, TiDispatchPlan *plan) {
    if (!plan) return;
    memset(plan, 0, sizeof *plan);
    plan->targetFingerId = fingerId;
    plan->targetPhase = phase;
    plan->targetRawX = c ? c->rawX : 0.0;
    plan->targetRawY = c ? c->rawY : 0.0;
    plan->handIndex = gSyntheticHandIndex;
    plan->handIdentity = gSyntheticHandIdentity;
    // Target finger first (same order as ZXTouch: changed child, then the other active children).
    if (plan->count < TI_MAX_FINGERS) {
        TiFingerPlan *fp = &plan->fingers[plan->count++];
        fp->fingerId = fingerId;
        fp->phase = phase;
        fp->index = (uint32_t)ti_finger_index(fingerId);
        fp->identity = (uint32_t)ti_finger_identity(fingerId);
        fp->eventMask = ti_finger_event_mask(phase);
        fp->range = ti_finger_range(phase);
        fp->touch = ti_finger_touch(phase);
        fp->rawX = plan->targetRawX;
        fp->rawY = plan->targetRawY;
        fp->isTarget = 1;
    }
    int others = 0;
    if (gSyntheticIncludeActive) {
        pthread_mutex_lock(&gLock);
        for (int id = 0; id < TI_MAX_FINGERS && plan->count < TI_MAX_FINGERS; id++) {
            if (id == fingerId) continue;
            if (!gState.fingerActive[id]) continue;
            TiFingerPlan *fp = &plan->fingers[plan->count++];
            fp->fingerId = id;
            fp->phase = TI_PHASE_DOWN;              // active snapshot child: mask=range|touch, range/touch=1
            fp->index = (uint32_t)ti_finger_index(id);
            fp->identity = (uint32_t)ti_finger_identity(id);
            fp->eventMask = TI_DIGITIZER_EVENT_RANGE | TI_DIGITIZER_EVENT_TOUCH;
            fp->range = 1;
            fp->touch = 1;
            fp->rawX = gState.fingerRawX[id];
            fp->rawY = gState.fingerRawY[id];
            fp->isTarget = 0;
            others++;
        }
        pthread_mutex_unlock(&gLock);
    }
    int targetActive = (phase == TI_PHASE_DOWN || phase == TI_PHASE_MOVE) ? 1 : 0;
    plan->activeAfter = (targetActive || others > 0) ? 1 : 0;
    plan->parentMask = TI_DIGITIZER_EVENT_RANGE | TI_DIGITIZER_EVENT_TOUCH | TI_DIGITIZER_EVENT_IDENTITY;
    // ZXTouch / ios-mcp keep the synthetic hand collection Range/Touch = 1 even on the last up; only the
    // target child carries range/touch = 0. Zeroing the parent aggregate can be interpreted as "all
    // touches on this digitizer ended" and must never be used while a physical finger is held.
    plan->parentRange = 1;
    plan->parentTouch = 1;
}

static CFTypeRef ti_local_make_parent(uint64_t ts, const TiDispatchPlan *plan) {
    TiLocalHID *h = &gLocalHID;
    if (!h->createDigitizerEvent) return NULL;
    return h->createDigitizerEvent(NULL, ts, TI_TRANSDUCER_HAND, plan->handIndex, plan->handIdentity,
                                   0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0);
}

static CFTypeRef ti_local_make_finger(uint64_t ts, const TiFingerPlan *fp) {
    TiLocalHID *h = &gLocalHID;
    if (!h->createFingerEvent) return NULL;
    CFTypeRef finger = h->createFingerEvent(NULL, ts, fp->index, fp->identity, fp->eventMask,
                                            fp->rawX, fp->rawY, 0.0, 0.0, 0.0, fp->range, fp->touch, 0);
    if (!finger) return NULL;
    if (h->setIntegerValue) h->setIntegerValue(finger, TI_FIELD_BUILTIN, 1);
    if (h->setFloatValue) {
        h->setFloatValue(finger, TI_FIELD_MAJOR_RADIUS, TI_FINGER_RADIUS);
        h->setFloatValue(finger, TI_FIELD_MINOR_RADIUS, TI_FINGER_RADIUS);
    }
    return finger;
}

// Build the hand+finger snapshot locally in jinsb and serialize it. All child events are appended to the
// hand collection; the parent fields are written after the children (IsDisplayIntegrated=1, Type=1,
// EventMask=0x23, Range/Touch per active state).
static BOOL ti_build_local_event(const TiDispatchPlan *plan, CFDataRef *dataOut, NSString **errorOut) {
    if (dataOut) *dataOut = NULL;
    if (!gLocalHID.ok) {
        if (errorOut) *errorOut = @"local IOKit symbols unavailable";
        return NO;
    }
    if (!plan || plan->count <= 0) {
        if (errorOut) *errorOut = @"empty dispatch plan";
        return NO;
    }
    uint64_t ts = mach_absolute_time();
    @try {
        CFTypeRef hand = ti_local_make_parent(ts, plan);
        if (!hand) {
            if (errorOut) *errorOut = @"IOHIDEventCreateDigitizerEvent returned NULL";
            return NO;
        }
        gLocalHID.setIntegerValue(hand, TI_FIELD_BUILTIN, 1);
        gLocalHID.setIntegerValue(hand, TI_FIELD_LEGACY_BUILTIN, 1);
        CFTypeRef children[TI_MAX_FINGERS];
        int childCount = 0;
        for (int i = 0; i < plan->count; i++) {
            CFTypeRef finger = ti_local_make_finger(ts, &plan->fingers[i]);
            if (!finger) {
                for (int k = 0; k < childCount; k++) CFRelease(children[k]);
                CFRelease(hand);
                if (errorOut) *errorOut = @"IOHIDEventCreateDigitizerFingerEvent returned NULL";
                return NO;
            }
            children[childCount++] = finger;
        }
        for (int i = 0; i < childCount; i++) gLocalHID.appendEvent(hand, children[i], 0);
        gLocalHID.setIntegerValue(hand, TI_FIELD_DIGITIZER_EVENT_MASK, plan->parentMask);
        gLocalHID.setIntegerValue(hand, TI_FIELD_DIGITIZER_RANGE, plan->parentRange);
        gLocalHID.setIntegerValue(hand, TI_FIELD_DIGITIZER_TOUCH, plan->parentTouch);
        CFDataRef data = (CFDataRef)gLocalHID.createData(NULL, hand);
        for (int i = 0; i < childCount; i++) CFRelease(children[i]);
        CFRelease(hand);
        if (!data || CFDataGetLength(data) <= 0) {
            if (data) CFRelease(data);
            if (errorOut) *errorOut = @"IOHIDEventCreateData returned no bytes";
            return NO;
        }
        if (dataOut) *dataOut = data;
        else CFRelease(data);
        return YES;
    } @catch (id e) {
        if (errorOut) *errorOut = [NSString stringWithFormat:@"local build exception: %@", e];
        return NO;
    }
}

static BOOL ti_attempt_iohid_local(const TiDispatchPlan *plan, uint64_t senderId, NSString **errorOut) {
    if (!gLocalHID.ok) {
        if (errorOut) *errorOut = @"local IOKit symbols unavailable (IOHIDEventCreateDigitizerEvent / FingerEvent / CreateData)";
        return NO;
    }
    NSMutableArray *missing = [NSMutableArray array];
    uint64_t fnClientCreate = ti_sb_sym("IOHIDEventSystemClientCreate", TI_FW_IOKIT);
    if (!fnClientCreate) [missing addObject:@"IOHIDEventSystemClientCreate"];
    uint64_t fnDispatch = ti_sb_sym("IOHIDEventSystemClientDispatchEvent", TI_FW_IOKIT);
    if (!fnDispatch) [missing addObject:@"IOHIDEventSystemClientDispatchEvent"];
    uint64_t fnCreateBytes = ti_sb_sym("IOHIDEventCreateWithBytes", TI_FW_IOKIT);
    if (!fnCreateBytes) [missing addObject:@"IOHIDEventCreateWithBytes"];
    uint64_t fnSetSender = ti_sb_sym("IOHIDEventSetSenderID", TI_FW_IOKIT);
    if (!fnSetSender) [missing addObject:@"IOHIDEventSetSenderID"];
    uint64_t fnRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
    if (missing.count) {
        if (errorOut) *errorOut = [@"SpringBoard " stringByAppendingString:ti_missing_symbols_message(missing)];
        return NO;
    }
    BOOL clientOk = NO;
    uint64_t client = ti_sb_client(&clientOk);
    if (!clientOk || !client) {
        if (errorOut) *errorOut = @"IOHIDEventSystemClientCreate returned NULL in SpringBoard";
        return NO;
    }
    CFDataRef data = NULL;
    NSString *buildErr = nil;
    if (!ti_build_local_event(plan, &data, &buildErr) || !data) {
        if (errorOut) *errorOut = buildErr ?: @"local event build failed";
        return NO;
    }
    CFIndex len = CFDataGetLength(data);
    const uint8_t *bytes = CFDataGetBytePtr(data);
    if (!bytes || len <= 0 || (uint64_t)len > (uint64_t)kTIOSMaxSerializedBytes) {
        CFRelease(data);
        if (errorOut) *errorOut = [NSString stringWithFormat:@"serialized event has invalid size %ld", (long)len];
        return NO;
    }
    uint64_t taddr = 0;
    void *local = rl_scratch((size_t)len, &taddr);
    if (!local || !taddr) {
        CFRelease(data);
        if (errorOut) *errorOut = @"rl_scratch failed for the serialized event";
        return NO;
    }
    memcpy(local, bytes, (size_t)len);
    CFRelease(data);
    BOOL callOk = NO;
    uint64_t event = ti_sb_call(fnCreateBytes, 0, taddr, (uint64_t)len, 3, &callOk);
    if (!callOk || !event) {
        if (errorOut) *errorOut = @"IOHIDEventCreateWithBytes returned NULL in SpringBoard";
        return NO;
    }
    ti_sb_call(fnSetSender, event, senderId, 0, 2, &callOk);
    if (!callOk) {
        if (fnRelease) ti_sb_call(fnRelease, event, 0, 0, 1, NULL);
        if (errorOut) *errorOut = @"IOHIDEventSetSenderID call failed";
        return NO;
    }
    ti_sb_call(fnDispatch, client, event, 0, 2, &callOk);
    if (fnRelease) ti_sb_call(fnRelease, event, 0, 0, 1, NULL);
    if (!callOk) {
        if (errorOut) *errorOut = @"IOHIDEventSystemClientDispatchEvent call failed";
        return NO;
    }
    return YES;
}

static uint64_t ti_sb_create_parent_plan(uint64_t timestamp, const TiDispatchPlan *plan, BOOL *ok) {
    if (ok) *ok = NO;
    uint64_t fn = ti_sb_sym("IOHIDEventCreateDigitizerEvent", TI_FW_IOKIT);
    if (!fn) return 0;
    uint8_t frame[TI_FRAME_SIZE + TI_STACK_SIZE];
    ti_pack_parent_frame(frame, timestamp, TI_TRANSDUCER_HAND, plan->handIndex, plan->handIdentity,
                         0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0);
    return ti_call_frame(fn, frame, TI_FRAME_SIZE + TI_STACK_SIZE, ok);
}

static uint64_t ti_sb_create_finger_plan(uint64_t timestamp, const TiFingerPlan *fp, BOOL *ok) {
    if (ok) *ok = NO;
    uint64_t fn = ti_sb_sym("IOHIDEventCreateDigitizerFingerEvent", TI_FW_IOKIT);
    if (!fn) return 0;
    uint8_t frame[TI_FRAME_SIZE];
    ti_pack_finger_frame(frame, timestamp, fp->index, fp->identity, fp->eventMask,
                         fp->rawX, fp->rawY, 0.0, 0.0, 0.0, fp->range, fp->touch, 0);
    return ti_call_frame(fn, frame, TI_FRAME_SIZE, ok);
}

// Build the same snapshot directly inside SpringBoard; returns the retained parent event (caller releases
// it with CFRelease in SpringBoard) or 0 on failure.
static uint64_t ti_sb_build_event(const TiDispatchPlan *plan, uint64_t senderId, NSString **errorOut) {
    if (!plan || plan->count <= 0) {
        if (errorOut) *errorOut = @"empty dispatch plan";
        return 0;
    }
    NSMutableArray *missing = [NSMutableArray array];
    uint64_t fnCreateParent = ti_sb_sym("IOHIDEventCreateDigitizerEvent", TI_FW_IOKIT);
    if (!fnCreateParent) [missing addObject:@"IOHIDEventCreateDigitizerEvent"];
    uint64_t fnCreateFinger = ti_sb_sym("IOHIDEventCreateDigitizerFingerEvent", TI_FW_IOKIT);
    if (!fnCreateFinger) [missing addObject:@"IOHIDEventCreateDigitizerFingerEvent"];
    uint64_t fnAppend = ti_sb_sym("IOHIDEventAppendEvent", TI_FW_IOKIT);
    if (!fnAppend) [missing addObject:@"IOHIDEventAppendEvent"];
    uint64_t fnSetSender = ti_sb_sym("IOHIDEventSetSenderID", TI_FW_IOKIT);
    if (!fnSetSender) [missing addObject:@"IOHIDEventSetSenderID"];
    uint64_t fnRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
    if (missing.count) {
        if (errorOut) *errorOut = [@"SpringBoard " stringByAppendingString:ti_missing_symbols_message(missing)];
        return 0;
    }
    uint64_t fnSetInt = ti_sb_sym("IOHIDEventSetIntegerValue", TI_FW_IOKIT);
    uint64_t fnSetFloat = ti_sb_sym("IOHIDEventSetFloatValue", TI_FW_IOKIT);
    uint64_t ts = mach_absolute_time();
    BOOL callOk = NO;
    uint64_t parent = ti_sb_create_parent_plan(ts, plan, &callOk);
    if (!callOk || !parent) {
        if (errorOut) *errorOut = @"IOHIDEventCreateDigitizerEvent returned NULL in SpringBoard";
        return 0;
    }
    if (fnSetInt) {
        ti_sb_call(fnSetInt, parent, TI_FIELD_BUILTIN, 1, 3, NULL);
        ti_sb_call(fnSetInt, parent, TI_FIELD_LEGACY_BUILTIN, 1, 3, NULL);
    }
    for (int i = 0; i < plan->count; i++) {
        uint64_t finger = ti_sb_create_finger_plan(ts, &plan->fingers[i], &callOk);
        if (!callOk || !finger) {
            if (fnRelease) ti_sb_call(fnRelease, parent, 0, 0, 1, NULL);
            if (errorOut) *errorOut = @"IOHIDEventCreateDigitizerFingerEvent returned NULL in SpringBoard";
            return 0;
        }
        if (fnSetInt) ti_sb_call(fnSetInt, finger, TI_FIELD_BUILTIN, 1, 3, NULL);
        if (fnSetFloat) {
            ti_sb_set_float(fnSetFloat, finger, TI_FIELD_MAJOR_RADIUS, TI_FINGER_RADIUS);
            ti_sb_set_float(fnSetFloat, finger, TI_FIELD_MINOR_RADIUS, TI_FINGER_RADIUS);
        }
        ti_sb_call(fnAppend, parent, finger, 1 /* copy */, 3, &callOk);
        if (fnRelease) ti_sb_call(fnRelease, finger, 0, 0, 1, NULL);
        if (!callOk) {
            if (fnRelease) ti_sb_call(fnRelease, parent, 0, 0, 1, NULL);
            if (errorOut) *errorOut = @"IOHIDEventAppendEvent call failed in SpringBoard";
            return 0;
        }
    }
    if (fnSetInt) {
        ti_sb_call(fnSetInt, parent, TI_FIELD_DIGITIZER_EVENT_MASK, plan->parentMask, 3, NULL);
        ti_sb_call(fnSetInt, parent, TI_FIELD_DIGITIZER_RANGE, plan->parentRange, 3, NULL);
        ti_sb_call(fnSetInt, parent, TI_FIELD_DIGITIZER_TOUCH, plan->parentTouch, 3, NULL);
    }
    ti_sb_call(fnSetSender, parent, senderId, 0, 2, &callOk);
    if (!callOk) {
        if (fnRelease) ti_sb_call(fnRelease, parent, 0, 0, 1, NULL);
        if (errorOut) *errorOut = @"IOHIDEventSetSenderID call failed";
        return 0;
    }
    return parent;
}

static BOOL ti_attempt_iohid_sb(const TiDispatchPlan *plan, uint64_t senderId, NSString **errorOut) {
    BOOL clientOk = NO;
    uint64_t client = ti_sb_client(&clientOk);
    if (!clientOk || !client) {
        if (errorOut) *errorOut = @"IOHIDEventSystemClientCreate returned NULL in SpringBoard";
        return NO;
    }
    uint64_t fnDispatch = ti_sb_sym("IOHIDEventSystemClientDispatchEvent", TI_FW_IOKIT);
    if (!fnDispatch) {
        if (errorOut) *errorOut = @"SpringBoard IOHIDEventSystemClientDispatchEvent not found";
        return NO;
    }
    uint64_t fnRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
    NSString *buildErr = nil;
    uint64_t event = ti_sb_build_event(plan, senderId, &buildErr);
    if (!event) {
        if (errorOut) *errorOut = buildErr ?: @"SpringBoard event build failed";
        return NO;
    }
    BOOL callOk = NO;
    ti_sb_call(fnDispatch, client, event, 0, 2, &callOk);
    if (fnRelease) ti_sb_call(fnRelease, event, 0, 0, 1, NULL);
    if (!callOk) {
        if (errorOut) *errorOut = @"IOHIDEventSystemClientDispatchEvent call failed";
        return NO;
    }
    return YES;
}

static BOOL ti_attempt_sb_enqueue(const TiDispatchPlan *plan, uint64_t senderId, NSString **errorOut) {
    if (!ti_class_has_sel("UIApplication", "_enqueueHIDEvent:")) {
        if (errorOut) *errorOut = @"UIApplication -_enqueueHIDEvent: is not available in SpringBoard";
        return NO;
    }
    @try {
        uint64_t cls = rl_class("UIApplication");
        uint64_t app = cls ? rl_m(cls, "sharedApplication", 0) : 0;
        if (!app) {
            if (errorOut) *errorOut = @"UIApplication sharedApplication returned nil";
            return NO;
        }
        if (!(rl_m(app, "respondsToSelector:", 1, rl_sel("_enqueueHIDEvent:")) & 1)) {
            if (errorOut) *errorOut = @"SpringBoard UIApplication does not respond to _enqueueHIDEvent:";
            return NO;
        }
        NSString *buildErr = nil;
        uint64_t event = ti_sb_build_event(plan, senderId, &buildErr);
        if (!event) {
            if (errorOut) *errorOut = buildErr ?: @"SpringBoard event build failed";
            return NO;
        }
        @try { rl_m(app, "_enqueueHIDEvent:", 1, event); } @catch (id e) {
            if (errorOut) *errorOut = [NSString stringWithFormat:@"_enqueueHIDEvent: exception: %@", e];
            return NO;
        }
        uint64_t fnRelease = ti_sb_sym("CFRelease", TI_FW_DEFAULT);
        if (fnRelease) ti_sb_call(fnRelease, event, 0, 0, 1, NULL);
        return YES;
    } @catch (id e) {
        if (errorOut) *errorOut = [NSString stringWithFormat:@"sb_enqueue exception: %@", e];
        return NO;
    }
}

static BOOL ti_attempt_api(int api, const TiDispatchPlan *plan, uint64_t senderId, NSString **errorOut) {
    switch (api) {
        case TI_API_IOHID_LOCAL: return ti_attempt_iohid_local(plan, senderId, errorOut);
        case TI_API_IOHID_SB: return ti_attempt_iohid_sb(plan, senderId, errorOut);
        case TI_API_SB_ENQUEUE: return ti_attempt_sb_enqueue(plan, senderId, errorOut);
        default: if (errorOut) *errorOut = @"unknown api"; return NO;
    }
}

// ---------------- phase execution ----------------
static NSDictionary *ti_phase_impl(int phase, double x, double y, NSString *spaceArg, int fingerId,
                                   NSString *apiArg, BOOL isCancelAutoAllowed, BOOL incrementActionTaps) {
    (void)incrementActionTaps;
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    if (!ti_finger_valid(fingerId)) {
        return ti_error_result([NSString stringWithFormat:@"finger id must be 0..%d", TI_MAX_FINGERS - 1], ti_input_error_coords(x, y));
    }
    NSString *spaceName = ti_trim_lower(spaceArg) ?: @"upright";
    int space = ti_space_from_string(spaceName.UTF8String);
    if (space < 0) {
        return ti_error_result([NSString stringWithFormat:@"unknown space: %@ (use upright, natural or normalized)", spaceArg ?: @""], ti_input_error_coords(x, y));
    }
    NSString *apiName = ti_trim_lower(apiArg);
    int requestedApi = TI_API_AUTO;
    if (apiName.length && ![apiName isEqualToString:@"auto"]) {
        requestedApi = ti_api_from_string(apiName.UTF8String);
        if (requestedApi == TI_API_DISABLED) {
            NSString *msg = @"api bks_send is disabled: BKSHIDEventSendToFocusedProcess(event) without BKSHIDEventSetDigitizerInfo context binding crashed jinsb on iPad13,4 / iOS 27.2.1; nothing was sent. Use iohid_local or iohid_sb (auto)";
            ti_set_last_error(msg);
            rl_log(@"[touchinject] rejected api:bks_send (disabled, no call made)");
            return ti_error_result(msg, ti_input_error_coords(x, y));
        }
        if (requestedApi < 0) {
            return ti_error_result([NSString stringWithFormat:@"unknown api: %@ (use auto, iohid_local, iohid_sb, or experimental sb_enqueue)", apiArg ?: @""], ti_input_error_coords(x, y));
        }
    }
    @try {
        int rot = ti_refresh_geometry();
        if (rot < 0) return ti_error_result(@"not injected: bridge is not ready", nil);
        double natW = 0.0, natH = 0.0;
        pthread_mutex_lock(&gLock);
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation;
        pthread_mutex_unlock(&gLock);

        // cancel without coordinates: reuse the finger's last upright position, else the upright centre.
        if (phase == TI_PHASE_CANCEL && isCancelAutoAllowed && (!isfinite(x) || !isfinite(y))) {
            BOOL have = NO;
            double fx = 0.0, fy = 0.0;
            pthread_mutex_lock(&gLock);
            if (gState.fingerHas[fingerId]) { fx = gState.fingerX[fingerId]; fy = gState.fingerY[fingerId]; have = YES; }
            pthread_mutex_unlock(&gLock);
            if (!have) {
                double lw = 0.0, lh = 0.0;
                ti_logical_size(rot, natW, natH, &lw, &lh);
                fx = lw / 2.0; fy = lh / 2.0;
            }
            x = fx; y = fy;
        }

        TiConversion conv;
        int rc = ti_convert_point(x, y, space, rot, natW, natH, &conv);
        if (rc != TI_OK) {
            return ti_error_result([NSString stringWithFormat:@"coordinate error: %s", ti_error_string(rc)], ti_input_error_coords(x, y));
        }
        NSString *senderSource = nil;
        uint64_t senderId = ti_effective_sender_id(&senderSource);
        NSDictionary *coords = ti_full_coords_dictionary(spaceName, x, y, &conv, senderId, senderSource);
        TiDispatchPlan plan;
        ti_build_dispatch_plan(phase, &conv, fingerId, &plan);

        int attempts[TI_API_COUNT];
        int na = 0;
        if (requestedApi >= 0) {
            attempts[na++] = requestedApi;
        } else {
            // "auto" is restricted to iohid_local -> iohid_sb (both verified on device). sb_enqueue is
            // manual-only (did not deliver); bks_send was removed after crashing SpringBoard.
            int first = (gLastGoodApi >= 0 && ti_api_is_auto_candidate(gLastGoodApi)) ? gLastGoodApi : -1;
            if (first >= 0) attempts[na++] = first;
            for (int i = 0; i < TI_AUTO_API_COUNT; i++) {
                int a = ti_auto_api_order(i);
                if (a >= 0 && a != first) attempts[na++] = a;
            }
        }
        BOOL attempted = (na > 0) ? YES : NO;

        NSMutableArray *attemptLogs = [NSMutableArray array];
        int usedApi = -1;
        NSString *lastAttemptError = nil;
        NSString *chosenError = nil;
        for (int i = 0; i < na; i++) {
            int api = attempts[i];
            NSString *err = nil;
            BOOL ok = NO;
            @try {
                ok = ti_attempt_api(api, &plan, senderId, &err);
            } @catch (id e) {
                ok = NO;
                err = [NSString stringWithFormat:@"exception: %@", e];
            }
            NSString *apiStr = @(ti_api_name(api));
            [attemptLogs addObject:@{@"api": apiStr, @"ok": @(ok ? YES : NO), @"error": err ?: @""}];
            if (ok) {
                usedApi = api;
                break;
            }
            gApiFails[api] += 1;
            lastAttemptError = err ?: @"failed";
            if (requestedApi >= 0) { chosenError = lastAttemptError; break; }
        }
        double now = CACurrentMediaTime();
        long long sends = 0, failures = 0, taps = 0, downs = 0, moves = 0, ups = 0, cancels = 0;
        if (usedApi >= 0) {
            gLastGoodApi = usedApi;
            gApiSends[usedApi] += 1;
            gApiLastAt[usedApi] = now;
            pthread_mutex_lock(&gLock);
            switch (phase) {
                case TI_PHASE_DOWN: gState.downs += 1; break;
                case TI_PHASE_MOVE: gState.moves += 1; break;
                case TI_PHASE_UP: gState.ups += 1; break;
                case TI_PHASE_CANCEL: gState.cancels += 1; break;
                default: break;
            }
            gState.sends += 1;
            gState.lastX = conv.uprightX; gState.lastY = conv.uprightY;
            gState.lastRawX = conv.rawX; gState.lastRawY = conv.rawY;
            gState.fingerRawX[fingerId] = conv.rawX; gState.fingerRawY[fingerId] = conv.rawY;
            gState.lastFinger = fingerId; gState.lastPhase = phase; gState.lastAt = now; gState.lastValid = 1;
            if (phase == TI_PHASE_DOWN || phase == TI_PHASE_MOVE || phase == TI_PHASE_UP) {
                gState.fingerX[fingerId] = conv.uprightX; gState.fingerY[fingerId] = conv.uprightY;
                gState.fingerHas[fingerId] = 1;
                gState.fingerLastPhase[fingerId] = phase;
                if (phase == TI_PHASE_DOWN) {
                    gState.fingerActive[fingerId] = 1;
                    gState.fingerDownAt[fingerId] = now;
                } else if (phase == TI_PHASE_MOVE) {
                    if (!gState.fingerActive[fingerId]) gState.fingerActive[fingerId] = 1;
                    if (gState.fingerDownAt[fingerId] <= 0.0) gState.fingerDownAt[fingerId] = now;
                } else {
                    gState.fingerActive[fingerId] = 0;
                    gState.fingerDownAt[fingerId] = 0.0;
                }
            } else {
                gState.fingerLastPhase[fingerId] = phase;
                gState.fingerActive[fingerId] = 0;
                gState.fingerDownAt[fingerId] = 0.0;
            }
            sends = gState.sends; failures = gState.failures; taps = gState.taps;
            downs = gState.downs; moves = gState.moves; ups = gState.ups; cancels = gState.cancels;
            memset(&gDispatchDiag, 0, sizeof gDispatchDiag);
            gDispatchDiag.valid = 1; gDispatchDiag.targetFinger = fingerId; gDispatchDiag.phase = phase;
            gDispatchDiag.childCount = plan.count; gDispatchDiag.activeAfter = plan.activeAfter;
            gDispatchDiag.handIndex = plan.handIndex; gDispatchDiag.handIdentity = plan.handIdentity;
            gDispatchDiag.parentMask = plan.parentMask;
            gDispatchDiag.parentRange = plan.parentRange; gDispatchDiag.parentTouch = plan.parentTouch;
            gDispatchDiag.at = now;
            for (int ci = 0; ci < plan.count && ci < TI_MAX_FINGERS; ci++) {
                gDispatchDiag.childId[ci] = plan.fingers[ci].fingerId;
                gDispatchDiag.childIndex[ci] = plan.fingers[ci].index;
                gDispatchDiag.childIdentity[ci] = plan.fingers[ci].identity;
                gDispatchDiag.childMask[ci] = plan.fingers[ci].eventMask;
                gDispatchDiag.childRange[ci] = plan.fingers[ci].range;
                gDispatchDiag.childTouch[ci] = plan.fingers[ci].touch;
                gDispatchDiag.childRawX[ci] = plan.fingers[ci].rawX;
                gDispatchDiag.childRawY[ci] = plan.fingers[ci].rawY;
            }
            pthread_mutex_unlock(&gLock);
            gLastError = nil;
        } else {
            failures = 1;
            pthread_mutex_lock(&gLock);
            gState.failures += 1;
            failures = gState.failures;
            sends = gState.sends; taps = gState.taps;
            downs = gState.downs; moves = gState.moves; ups = gState.ups; cancels = gState.cancels;
            pthread_mutex_unlock(&gLock);
        }
        NSString *errorText = @"";
        if (usedApi < 0) {
            if (chosenError.length) errorText = chosenError;
            else if (requestedApi >= 0) errorText = lastAttemptError ?: @"injection failed";
            else {
                NSMutableArray *parts = [NSMutableArray array];
                for (NSDictionary *a in attemptLogs) {
                    if ([a[@"error"] length]) [parts addObject:[NSString stringWithFormat:@"%@: %@", a[@"api"], a[@"error"]]];
                }
                errorText = [NSString stringWithFormat:@"all injection APIs failed (%@)", [parts componentsJoinedByString:@"; "]];
            }
            ti_set_last_error(errorText);
            rl_log(@"[touchinject] %s failed at (%.1f,%.1f) space=%@ rot=%d raw=(%.4f,%.4f): %@",
                  ti_phase_name(phase), x, y, spaceName, rot, conv.rawX, conv.rawY, errorText);
        } else {
            rl_log(@"[touchinject] %s sent api=%s finger=%d space=%@ raw=(%.4f,%.4f) natural=(%.1f,%.1f) upright=(%.1f,%.1f) rot=%d sender=0x%llx hand=%u/0x%x children=%d activeAfter=%d",
                  ti_phase_name(phase), ti_api_name(usedApi), fingerId, spaceName, conv.rawX, conv.rawY,
                  conv.naturalX, conv.naturalY, conv.uprightX, conv.uprightY, rot, (unsigned long long)senderId,
                  plan.handIndex, plan.handIdentity, plan.count, plan.activeAfter);
        }
        gLastAction = @(ti_phase_name(phase));
        if (usedApi >= 0) gLastCoords = coords;
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @(usedApi >= 0 ? YES : NO);
        out[@"api"] = usedApi >= 0 ? @(ti_api_name(usedApi)) : @"";
        out[@"requestedApi"] = apiName.length ? apiName : @"auto";
        out[@"action"] = @(ti_phase_name(phase));
        out[@"space"] = spaceName;
        out[@"coords"] = coords;
        out[@"fingerId"] = @(fingerId);
        out[@"fingerIndex"] = @(ti_finger_index(fingerId));
        out[@"identity"] = @(ti_finger_identity(fingerId));
        out[@"handIndex"] = @(plan.handIndex);
        out[@"handIdentity"] = @(plan.handIdentity);
        out[@"childrenCount"] = @(plan.count);
        out[@"activeAfter"] = @(plan.activeAfter ? YES : NO);
        NSMutableArray *planChildren = [NSMutableArray array];
        for (int ci = 0; ci < plan.count; ci++) {
            [planChildren addObject:@{@"id": @(plan.fingers[ci].fingerId),
                                      @"index": @(plan.fingers[ci].index),
                                      @"identity": @(plan.fingers[ci].identity),
                                      @"eventMask": @(plan.fingers[ci].eventMask),
                                      @"range": @(plan.fingers[ci].range),
                                      @"touch": @(plan.fingers[ci].touch),
                                      @"isTarget": @(plan.fingers[ci].isTarget ? YES : NO)}];
        }
        out[@"children"] = planChildren;
        out[@"sent"] = @(usedApi >= 0 ? 1 : 0);
        out[@"attempted"] = @(attempted ? YES : NO);
        out[@"attempts"] = attemptLogs;
        out[@"counts"] = @{@"taps": @(taps), @"downs": @(downs), @"moves": @(moves), @"ups": @(ups), @"cancels": @(cancels), @"sends": @(sends), @"failures": @(failures)};
        out[@"error"] = errorText;
        out[@"logTag"] = @"[touchinject]";
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject exception: %@", e];
        ti_set_last_error(msg);
        rl_log(@"[touchinject] exception: %@", e);
        return ti_error_result(msg, nil);
    }
}

// ---------------- test view ----------------
static NSDictionary *ti_test_info(void) {
    long long testTaps = 0, began = 0, moved = 0, ended = 0, cancelled = 0;
    double rectU[4] = {0, 0, 0, 0}, centerU[2] = {0, 0}, rectN[4] = {0, 0, 0, 0}, centerN[2] = {0, 0};
    double winF[4] = {0, 0, 0, 0};
    double lx = 0, ly = 0, nlx = 0, nly = 0, lwx = 0, lwy = 0, lsx = 0, lsy = 0, lphase = 0;
    int lastValid = 0, rectValid = 0, winMode = 0, winFrameValid = 0;
    double winW = 0, winH = 0;
    pthread_mutex_lock(&gLock);
    testTaps = gState.testTaps; began = gState.testTouchesBegan; moved = gState.testTouchesMoved;
    ended = gState.testTouchesEnded; cancelled = gState.testTouchesCancelled;
    for (int i = 0; i < 4; i++) { rectU[i] = gState.testRectUpright[i]; rectN[i] = gState.testRectNatural[i]; }
    for (int i = 0; i < 4; i++) winF[i] = gState.testWinFrame[i];
    for (int i = 0; i < 2; i++) { centerU[i] = gState.testCenterUpright[i]; centerN[i] = gState.testCenterNatural[i]; }
    lastValid = gState.lastTestValid;
    if (lastValid) {
        lx = gState.lastTestX; ly = gState.lastTestY;
        nlx = gState.lastTestNX; nly = gState.lastTestNY;
        lwx = gState.lastTestWX; lwy = gState.lastTestWY;
        lsx = gState.lastTestSX; lsy = gState.lastTestSY;
        lphase = (double)gState.lastTestPhase;
    }
    rectValid = gState.testRectValid; winMode = gState.winMode; winW = gState.winW; winH = gState.winH;
    winFrameValid = gState.testWinFrameValid;
    pthread_mutex_unlock(&gLock);
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"exists"] = @(gTestWin != nil);
    d[@"shown"] = @(gTestShown);
    d[@"windowClass"] = @"TouchInjectTestWindow";
    d[@"viewClass"] = @"TouchInjectTestView";
    d[@"level"] = @(UIWindowLevelAlert + kTITestWindowLevelOffset);
    d[@"taps"] = @(testTaps);
    d[@"touchesBegan"] = @(began);
    d[@"touchesMoved"] = @(moved);
    d[@"touchesEnded"] = @(ended);
    d[@"touchesCancelled"] = @(cancelled);
    d[@"rectValid"] = @(rectValid ? YES : NO);
    d[@"frameUpright"] = @{@"x": @(rectU[0]), @"y": @(rectU[1]), @"width": @(rectU[2]), @"height": @(rectU[3])};
    d[@"centerUpright"] = @{@"x": @(centerU[0]), @"y": @(centerU[1])};
    d[@"rectNatural"] = @{@"x": @(rectN[0]), @"y": @(rectN[1]), @"width": @(rectN[2]), @"height": @(rectN[3])};
    d[@"centerNatural"] = @{@"x": @(centerN[0]), @"y": @(centerN[1])};
    d[@"windowMode"] = winMode == (int)TI_WINDOW_ROTATED ? @"rotated" : @"natural";
    d[@"windowWidth"] = @(winW);
    d[@"windowHeight"] = @(winH);
    d[@"windowFrame"] = @{@"x": @(winF[0]), @"y": @(winF[1]), @"width": @(winF[2]), @"height": @(winF[3])};
    d[@"windowFrameValid"] = @(winFrameValid ? YES : NO);
    if (lastValid) {
        d[@"lastPoint"] = @{@"uprightX": @(lx), @"uprightY": @(ly), @"naturalX": @(nlx), @"naturalY": @(nly),
                            @"windowX": @(lwx), @"windowY": @(lwy),
                            @"screenX": @(lsx), @"screenY": @(lsy), @"phase": @((int)lphase)};
        d[@"lastPhaseName"] = @(ti_phase_name((int)lphase));
    } else {
        d[@"lastPoint"] = @{};
        d[@"lastPhaseName"] = @"";
    }
    return d;
}

static NSString *ti_test_phase_label(int phase) {
    switch (phase) {
        case TI_PHASE_DOWN: return @"ダウン";
        case TI_PHASE_MOVE: return @"移動";
        case TI_PHASE_UP: return @"アップ";
        default: return @"キャンセル";
    }
}

static void ti_test_update_label(long long taps, double ux, double uy, int phase) {
    UILabel *label = nil;
    if (pthread_mutex_trylock(&gLock) == 0) {
        label = gTestLabel;
        pthread_mutex_unlock(&gLock);
    }
    if (!label) return;
    @try {
        label.text = [NSString stringWithFormat:@"TouchInject テスト\n受信: %lld 回\n最後: %@ (%.0f, %.0f)", taps, ti_test_phase_label(phase), ux, uy];
    } @catch (id e) {}
}

// Called from the TouchInjectTestView twin methods (SpringBoard thread); must never block or throw.
static void ti_test_touch(NSSet *touches, int phase) {
    int rot = 0, mode = 0, haveWin = 0;
    if (pthread_mutex_trylock(&gLock) != 0) return;
    double nw = gState.naturalW, nh = gState.naturalH;
    double frameX = 0.0, frameY = 0.0;
    int frameValid = gState.testWinFrameValid;
    if (frameValid) { frameX = gState.testWinFrame[0]; frameY = gState.testWinFrame[1]; }
    rot = gState.rotation; mode = gState.winMode; haveWin = gState.haveWinGeometry;
    pthread_mutex_unlock(&gLock);
    if (!(nw > 1.0) || !(nh > 1.0) || !haveWin) return;
    double wx = 0.0, wy = 0.0;
    BOOL got = NO;
    @try {
        if ([touches isKindOfClass:NSSet.class] || [touches isKindOfClass:NSArray.class]) {
            for (id obj in touches) {
                @try {
                    UITouch *t = (UITouch *)obj;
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
                    if (ok) { wx = p.x; wy = p.y; got = YES; break; }
                } @catch (id e) {}
            }
        }
    } @catch (id e) { got = NO; }
    if (!got) return;
    if (!frameValid) { frameX = 0.0; frameY = 0.0; }
    double sx = frameX + wx, sy = frameY + wy;
    double nx = 0.0, ny = 0.0, ux = 0.0, uy = 0.0;
    ti_window_local_to_natural((TiWindowMode)mode, rot, nw, nh, frameX, frameY, wx, wy, &nx, &ny, &ux, &uy);
    long long taps = 0;
    if (pthread_mutex_trylock(&gLock) == 0) {
        switch (phase) {
            case TI_PHASE_DOWN: gState.testTouchesBegan += 1; gState.testTaps += 1; break;
            case TI_PHASE_MOVE: gState.testTouchesMoved += 1; break;
            case TI_PHASE_UP: gState.testTouchesEnded += 1; break;
            default: gState.testTouchesCancelled += 1; break;
        }
        gState.lastTestWX = wx; gState.lastTestWY = wy;
        gState.lastTestSX = sx; gState.lastTestSY = sy;
        gState.lastTestNX = nx; gState.lastTestNY = ny;
        gState.lastTestX = ux; gState.lastTestY = uy;
        gState.lastTestPhase = phase;
        gState.lastTestValid = 1;
        taps = gState.testTaps;
        pthread_mutex_unlock(&gLock);
    }
    if (phase == TI_PHASE_DOWN || phase == TI_PHASE_UP || phase == TI_PHASE_CANCEL) ti_test_update_label(taps, ux, uy, phase);
}

static void ti_test_layout(void) {
    if (!gTestWin || !gTestView || !gTestLabel) return;
    @try {
        double natW = 0.0, natH = 0.0;
        int rot = 0;
        pthread_mutex_lock(&gLock);
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation;
        pthread_mutex_unlock(&gLock);
        if (natW <= 1.0 || natH <= 1.0) return;
        if (!gTestWindowModeKnown) {
            // First layout: the window is still full-screen (created with initWithWindowScene: or initWithFrame:).
            // Its bounds tell whether SpringBoard gave it natural portrait or upright rotated coordinates.
            CGRect wb = gTestWin.bounds;
            if (wb.size.width <= 1.0 || wb.size.height <= 1.0) return;
            gTestWindowMode = (int)ti_window_mode(wb.size.width, wb.size.height, natW, natH);
            gTestWindowModeKnown = YES;
            pthread_mutex_lock(&gLock);
            gState.winW = wb.size.width; gState.winH = wb.size.height;
            pthread_mutex_unlock(&gLock);
            rl_log(@"[touchinject] test window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)",
                  gTestWindowMode == (int)TI_WINDOW_ROTATED ? "rotated" : "natural",
                  (double)wb.size.width, (double)wb.size.height, natW, natH);
        }
        TiWindowMode wmode = (TiWindowMode)gTestWindowMode;
        double lw = 0.0, lh = 0.0;
        ti_logical_size(rot, natW, natH, &lw, &lh);
        double bw = lw - 60.0;
        if (bw > 220.0) bw = 220.0;
        if (bw < 80.0) bw = lw * 0.5;
        double bh = lh - 60.0;
        if (bh > 136.0) bh = 136.0;
        if (bh < 60.0) bh = lh * 0.35;
        if (bw < 1.0 || bh < 1.0) return;
        double cx = lw / 2.0, cy = lh / 2.0;
        double nrx = 0.0, nry = 0.0;
        ti_logical_to_natural(rot, natW, natH, cx, cy, &nrx, &nry);
        double wx = cx, wy = cy, fw = bw, fh = bh;
        if (wmode == TI_WINDOW_NATURAL) {
            wx = nrx; wy = nry;
            if (rot == 90 || rot == 270) { fw = bh; fh = bw; }        // natural axes are swapped relative to upright
        }
        // Small window covering only the test box, so touches outside it still go to the game / SpringBoard
        // (standard hit testing skips a window whose frame does not contain the point).
        CGRect wf = CGRectMake(wx - fw / 2.0, wy - fh / 2.0, fw, fh);
        gTestWin.frame = wf;
        gTestView.frame = CGRectMake(0.0, 0.0, fw, fh);
        gTestLabel.frame = CGRectMake(10.0, 10.0, fw - 20.0, fh - 20.0);
        double rw = (rot == 90 || rot == 270) ? bh : bw;
        double rh = (rot == 90 || rot == 270) ? bw : bh;
        pthread_mutex_lock(&gLock);
        gState.winMode = (int)wmode;
        gState.haveWinGeometry = 1;
        gState.testRectUpright[0] = cx - bw / 2.0; gState.testRectUpright[1] = cy - bh / 2.0;
        gState.testRectUpright[2] = bw; gState.testRectUpright[3] = bh;
        gState.testCenterUpright[0] = cx; gState.testCenterUpright[1] = cy;
        gState.testRectNatural[0] = nrx - rw / 2.0; gState.testRectNatural[1] = nry - rh / 2.0;
        gState.testRectNatural[2] = rw; gState.testRectNatural[3] = rh;
        gState.testCenterNatural[0] = nrx; gState.testCenterNatural[1] = nry;
        gState.testWinFrame[0] = wf.origin.x; gState.testWinFrame[1] = wf.origin.y;
        gState.testWinFrame[2] = wf.size.width; gState.testWinFrame[3] = wf.size.height;
        gState.testWinFrameValid = 1;
        gState.testRectValid = 1;
        pthread_mutex_unlock(&gLock);
    } @catch (id e) {
        ti_set_last_error([NSString stringWithFormat:@"test view layout: %@", e]);
    }
}

static void ti_test_window_retire(void) {
    // Never release SpringBoard window proxies into a dead/new SpringBoard process.
    if (gTestWin) ti_retire_object(gTestWin);
    if (gTestView) ti_retire_object(gTestView);
    if (gTestLabel) ti_retire_object(gTestLabel);
    gTestWin = nil; gTestView = nil; gTestLabel = nil;
    gTestShown = NO;
    gTestWindowSBpid = 0;
    gTestWindowModeKnown = NO;
    gTestWindowMode = 0;
    pthread_mutex_lock(&gLock);
    gState.haveWinGeometry = 0;
    gState.testWinFrameValid = 0;
    pthread_mutex_unlock(&gLock);
}

static void ti_drop_stale_test_window(void) {
    if (gTestWin && gTestWindowSBpid && g_inj_sbpid && gTestWindowSBpid != g_inj_sbpid) {
        rl_log(@"[touchinject] SpringBoard changed (pid %llu -> %llu): dropping stale test view references",
              (unsigned long long)gTestWindowSBpid, (unsigned long long)g_inj_sbpid);
        ti_test_window_retire();
    }
    if (gTestWin && (g_rl_ready == 0 || g_inj_ready == 0)) {
        ti_test_window_retire();
    }
}

static BOOL ti_test_window_ensure(NSString **errorOut) {
    if (gTestWin && gTestView && gTestLabel) return YES;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (errorOut) *errorOut = @"not injected";
        return NO;
    }
    @try {
        UIWindowScene *scene = ti_active_scene();
        TouchInjectTestWindow *window = nil;
        if (scene) {
            @try { window = [[TouchInjectTestWindow alloc] initWithWindowScene:scene]; } @catch (id e) { window = nil; }
        }
        if (!window) {
            @try { window = [[TouchInjectTestWindow alloc] initWithFrame:[UIScreen mainScreen].bounds]; } @catch (id e) { window = nil; }
        }
        if (!window) {
            if (errorOut) *errorOut = @"TouchInjectTestWindow could not be created";
            return NO;
        }
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + kTITestWindowLevelOffset;
        window.userInteractionEnabled = YES;
        window.hidden = YES;
        TouchInjectTestView *view = [[TouchInjectTestView alloc] initWithFrame:CGRectMake(0, 0, 200, 130)];
        if (!view) {
            @try { window.hidden = YES; } @catch (id e) {}
            if (errorOut) *errorOut = @"TouchInjectTestView could not be created";
            return NO;
        }
        view.backgroundColor = [UIColor colorWithRed:1.0 green:0.42 blue:0.05 alpha:0.82];
        view.opaque = NO;
        view.userInteractionEnabled = YES;
        view.multipleTouchEnabled = NO;
        view.layer.cornerRadius = 18.0;
        view.layer.masksToBounds = YES;
        view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(10, 10, 180, 110)];
        label.backgroundColor = [UIColor clearColor];
        label.text = @"TouchInject テスト\n受信: 0 回\n待機中（合成タッチ待ち）";
        label.textColor = [UIColor whiteColor];
        label.font = [UIFont boldSystemFontOfSize:20.0];
        label.textAlignment = NSTextAlignmentCenter;
        label.numberOfLines = 0;
        label.adjustsFontSizeToFitWidth = YES;
        label.userInteractionEnabled = NO;
        label.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [view addSubview:label];
        [window addSubview:view];
        gTestWin = window;
        gTestView = view;
        pthread_mutex_lock(&gLock);
        gTestLabel = label;
        pthread_mutex_unlock(&gLock);
        gTestWindowSBpid = g_inj_sbpid;
        gTestWindowModeKnown = NO;
        gTestWindowMode = 0;
        gTestShown = NO;
        @try { rl_when_app_gone(window, @selector(setHidden:), YES); } @catch (id e) {}
        rl_log(@"[touchinject] test view created: class=TouchInjectTestWindow level=%.0f class=TouchInjectTestView hidden=YES",
              UIWindowLevelAlert + kTITestWindowLevelOffset);
        return YES;
    } @catch (id e) {
        if (errorOut) *errorOut = [NSString stringWithFormat:@"test view: %@", e];
        ti_test_window_retire();
        return NO;
    }
}

static BOOL ti_test_show(BOOL show, NSString **errorOut) {
    if (!gInstalled) { if (errorOut) *errorOut = @"TouchInject tweak is not loaded"; return NO; }
    if (g_rl_ready == 0 || g_inj_ready == 0) { if (errorOut) *errorOut = @"not injected"; return NO; }
    ti_drop_stale_test_window();
    (void)ti_refresh_geometry();
    if (show) {
        if (!ti_test_window_ensure(errorOut)) return NO;
        @try {
            ti_test_layout();
            gTestWin.hidden = NO;
            gTestShown = YES;
            long long taps = 0;
            pthread_mutex_lock(&gLock); taps = gState.testTaps; pthread_mutex_unlock(&gLock);
            @try {
                gTestLabel.text = taps > 0 ? [NSString stringWithFormat:@"TouchInject テスト\n受信: %lld 回\n待機中（合成タッチ待ち）", taps]
                                           : @"TouchInject テスト\n受信: 0 回\n待機中（合成タッチ待ち）";
            } @catch (id e) {}
            rl_log(@"[touchinject] test view shown: level=%.0f frameUpright=%.0fx%.0f", UIWindowLevelAlert + kTITestWindowLevelOffset,
                  gState.testRectUpright[2], gState.testRectUpright[3]);
            return YES;
        } @catch (id e) {
            if (errorOut) *errorOut = [NSString stringWithFormat:@"test view show: %@", e];
            gTestShown = NO;
            return NO;
        }
    }
    if (gTestWin) {
        @try { gTestWin.hidden = YES; } @catch (id e) {}
        gTestShown = NO;
        rl_log(@"[touchinject] test view hidden");
    }
    return YES;
}

// ---------------- public API ----------------
// ---------------- physical touch status / API ----------------
static NSDictionary *ti_physical_snapshot_dict(void) {
    TiPhysicalTracker track;
    TiPhysDetect mon;
    TiPhysPoll poll;
    uint32_t idx[TI_PHYS_MAX_FINGERS], ident[TI_PHYS_MAX_FINGERS];
    int n = 0;
    pthread_mutex_lock(&gLock);
    track = gPhysTrack;
    mon = gPhysMon;
    poll = gPhysPoll;
    n = ti_physical_snapshot(&track, idx, ident, TI_PHYS_MAX_FINGERS);
    pthread_mutex_unlock(&gLock);
    int count = n;
    BOOL active = count > 0 ? YES : NO;
    NSMutableArray *ids = [NSMutableArray array];
    NSMutableArray *fingers = [NSMutableArray array];
    for (int i = 0; i < n; i++) {
        [ids addObject:@(ident[i])];
        [fingers addObject:@{@"index": @(idx[i]), @"identity": @(ident[i])}];
    }
    NSString *source = @"none";
    if (mon.localPhysicalSamples > 0 && (poll.physicalSamples == 0 || mon.localPhysicalLastAt >= poll.lastEventAt)) source = @"hid_monitor";
    else if (poll.physicalSamples > 0) source = @"service_poll";
    else if (mon.digitizerEvents > 0) source = @"hid_monitor";
    else if (poll.digitizerEvents > 0) source = @"service_poll";
    else if (mon.hookDigitizerEvents > 0) source = @"enqueue_hook";
    double lastAt = mon.lastEventAt;
    if (mon.hookLastEventAt > lastAt) lastAt = mon.hookLastEventAt;
    if (poll.lastEventAt > lastAt) lastAt = poll.lastEventAt;
    NSDictionary *hidMon = @{
        @"attempted": @(mon.attempted ? YES : NO), @"started": @(mon.started ? YES : NO),
        @"available": @(mon.available ? YES : NO), @"running": @(mon.running ? YES : NO),
        @"failed": @(mon.failed ? YES : NO),
        @"client": @((unsigned long long)(uintptr_t)mon.client),
        @"client2": @((unsigned long long)(uintptr_t)mon.client2),
        @"clientCount": @(mon.clientCount), @"matchingSet": @(mon.matchingSet ? YES : NO),
        @"callbackCount": @(mon.callbackCount),
        @"localPhysicalSamples": @(mon.localPhysicalSamples),
        @"localPhysicalLastAt": @(mon.localPhysicalLastAt),
        @"events": @(mon.events), @"digitizerEvents": @(mon.digitizerEvents), @"fingerEvents": @(mon.fingerEvents),
        @"syntheticIgnored": @(mon.syntheticIgnored),
        @"adds": @(mon.adds), @"removes": @(mon.removes), @"updates": @(mon.updates),
        @"lastEventAt": @(mon.lastEventAt), @"lastType": @(mon.lastType),
        @"lastIndex": @(mon.lastIndex), @"lastIdentity": @(mon.lastIdentity),
        @"lastRange": @(mon.lastRange), @"lastTouch": @(mon.lastTouch), @"lastMask": @(mon.lastMask),
        @"lastParentType": @(mon.lastParentType), @"lastParentIndex": @(mon.lastParentIndex),
        @"lastParentIdentity": @(mon.lastParentIdentity), @"lastParentMask": @(mon.lastParentMask),
        @"lastParentRange": @(mon.lastParentRange), @"lastParentTouch": @(mon.lastParentTouch),
        @"lastParentChildren": @(mon.lastParentChildren), @"lastParentAt": @(mon.lastParentAt),
        @"lastSenderID": [NSString stringWithFormat:@"0x%llx", (unsigned long long)mon.lastSenderID],
        @"errors": @(mon.failed ? 1 : 0),
        @"symbols": @{@"clientCreate": @(gLocalHID.monitorClientCreate != NULL),
                      @"registerCallback": @(gLocalHID.monitorRegisterCallback != NULL),
                      @"scheduleRunLoop": @(gLocalHID.monitorSchedule != NULL),
                      @"createSimpleClient": @(gLocalHID.monitorSimpleClientCreate != NULL),
                      @"setMatching": @(gLocalHID.monitorSetMatching != NULL),
                      @"setDispatchQueue": @(gLocalHID.monitorSetDispatchQueue != NULL),
                      @"registerEventBlock": @(gLocalHID.registerBlockSymbol != 0),
                      @"getType": @(gLocalHID.getType != NULL),
                      @"getIntegerValue": @(gLocalHID.getIntegerValue != NULL),
                      @"getChildren": @(gLocalHID.getChildren != NULL),
                      @"createWithBytes": @(gLocalHID.createWithBytes != NULL)},
        @"error": ([NSString stringWithUTF8String:mon.error] ?: @""),
    };
    NSDictionary *enq = @{
        @"attempted": @(mon.hookAttempted ? YES : NO), @"installed": @(mon.hookInstalled ? YES : NO),
        @"confirmed": @(mon.hookConfirmed ? YES : NO),
        @"events": @(mon.hookEvents), @"digitizerEvents": @(mon.hookDigitizerEvents),
        @"fingerEvents": @(mon.hookFingerEvents), @"syntheticIgnored": @(mon.hookSyntheticIgnored),
        @"lastEventAt": @(mon.hookLastEventAt), @"errorCode": @(mon.hookErrorCode),
        @"error": ([NSString stringWithUTF8String:mon.hookError] ?: @""),
    };
    NSDictionary *servicePoll = @{
        @"attempted": @(poll.attempted ? YES : NO), @"available": @(poll.available ? YES : NO),
        @"ready": @(poll.ready ? YES : NO), @"matchingSet": @(poll.matchingSet ? YES : NO),
        @"clientDedicated": @(poll.clientDedicated ? YES : NO),
        @"client": @((unsigned long long)poll.client), @"service": @((unsigned long long)poll.service),
        @"services": @(poll.services), @"serviceMatched": @(poll.service != 0 ? YES : NO),
        @"symbols": @{@"copyServices": @(poll.fnCopyServices != 0), @"arrayCount": @(poll.fnArrayCount != 0),
                      @"arrayAt": @(poll.fnArrayAt != 0), @"conforms": @(poll.fnConforms != 0),
                      @"registryID": @(poll.fnRegistryID != 0), @"copyEvent": @(poll.fnCopyEvent != 0),
                      @"getType": @(poll.fnGetType != 0), @"createData": @(poll.fnCreateData != 0),
                      @"cfRetain": @(poll.fnCFRetain != 0)},
        @"polls": @(poll.polls), @"events": @(poll.events), @"nulls": @(poll.nulls), @"parsed": @(poll.parsed),
        @"digitizerEvents": @(poll.digitizerEvents), @"fingerEvents": @(poll.fingerEvents),
        @"physicalSamples": @(poll.physicalSamples),
        @"syntheticIgnored": @(poll.syntheticIgnored), @"errors": @(poll.errors),
        @"lastPollAt": @(poll.lastPollAt), @"lastEventAt": @(poll.lastEventAt),
        @"lastType": @(poll.lastType), @"lastChildren": @(poll.lastChildren),
        @"lastIndex": @(poll.lastIndex), @"lastIdentity": @(poll.lastIdentity),
        @"lastRange": @(poll.lastRange), @"lastTouch": @(poll.lastTouch), @"lastMask": @(poll.lastMask),
        @"lastParentType": @(poll.lastParentType), @"lastParentIndex": @(poll.lastParentIndex),
        @"lastParentIdentity": @(poll.lastParentIdentity), @"lastParentMask": @(poll.lastParentMask),
        @"lastParentRange": @(poll.lastParentRange), @"lastParentTouch": @(poll.lastParentTouch),
        @"lastParentChildren": @(poll.lastParentChildren), @"lastParentAt": @(poll.lastParentAt),
        @"lastSenderID": [NSString stringWithFormat:@"0x%llx", (unsigned long long)poll.lastSenderID],
        @"error": ([NSString stringWithUTF8String:poll.error] ?: @""),
    };
    NSMutableArray *conformIDs = [NSMutableArray array];
    for (int ci = 0; ci < poll.conformCount && ci < 8; ci++) {
        [conformIDs addObject:[NSString stringWithFormat:@"0x%llx", (unsigned long long)poll.conformIDs[ci]]];
    }
    servicePoll = [servicePoll mutableCopy];
    ((NSMutableDictionary *)servicePoll)[@"conformServiceIds"] = conformIDs;
    NSDictionary *tracker = @{
        @"count": @(track.count), @"adds": @(track.adds), @"removes": @(track.removes),
        @"updates": @(track.updates), @"ignoredSynthetic": @(track.ignoredSynthetic),
        @"ignoredInvalid": @(track.ignoredInvalid), @"seq": @((unsigned long long)atomic_load(&gPhysSeq)),
    };
    NSDictionary *detect = @{
        @"source": source, @"active": @(active), @"touchCount": @(count),
        @"hidMonitor": hidMon, @"servicePoll": servicePoll, @"enqueueHook": enq, @"tracker": tracker,
        @"sources": @{@"hidMonitor": @(mon.digitizerEvents), @"hidMonitorPhysicalSamples": @(mon.localPhysicalSamples),
                      @"servicePoll": @(poll.digitizerEvents), @"servicePollPhysicalSamples": @(poll.physicalSamples),
                      @"enqueueHook": @(mon.hookDigitizerEvents)},
        @"lastActivityAt": @(lastAt),
        @"error": (mon.error[0] ? ([NSString stringWithUTF8String:mon.error] ?: @"") :
                   (poll.error[0] ? ([NSString stringWithUTF8String:poll.error] ?: @"") :
                    (mon.hookError[0] ? ([NSString stringWithUTF8String:mon.hookError] ?: @"") : @""))),
    };
    return @{@"physicalActive": @(active), @"physicalTouchCount": @(count),
             @"physicalFingerIds": ids, @"physicalFingers": fingers, @"physicalDetect": detect};
}

__attribute__((used)) int touchinject_physical_active(void) {
    if (!gInstalled) return 0;
    ti_phys_monitor_start();
    ti_phys_poll_pulse();
    return atomic_load(&gPhysActive) ? 1 : 0;
}

__attribute__((used)) NSDictionary *touchinject_physical_status(void) {
    if (gInstalled) { ti_phys_monitor_start(); ti_phys_poll_pulse(); }
    NSMutableDictionary *out = [ti_physical_snapshot_dict() mutableCopy];
    out[@"ok"] = @YES;
    out[@"tweak"] = kTITweak;
    out[@"logTag"] = @"[touchinject]";
    out[@"reservedIds"] = @{@"default": @(TI_FINGER_ID_DEFAULT), @"tapspam": @(TI_FINGER_ID_TAPSPAM),
                            @"autoaim": @(TI_FINGER_ID_AUTOAIM), @"extra": @(TI_FINGER_ID_EXTRA)};
    return out;
}

__attribute__((used)) NSDictionary *touchinject_status(void) {
    @try {
        ti_drop_stale_test_window();
        if (gInstalled && g_rl_ready && g_inj_ready) {
            (void)ti_refresh_geometry();
            if (gTestWin) ti_test_layout();
        }
        if (gInstalled) { ti_phys_monitor_start(); ti_phys_poll_pulse(); }
        NSDictionary *probe = (g_rl_ready && g_inj_ready) ? ti_probe_capabilities(NO)
                                                           : @{@"ok": @NO, @"error": @"not injected", @"available": @{}, @"availableApis": @[],
                                                               @"experimentalApis": @[], @"autoApis": @[@"iohid_local", @"iohid_sb"]};
        NSString *senderSource = nil;
        uint64_t senderId = 0;
        if (g_rl_ready && g_inj_ready) senderId = ti_effective_sender_id(&senderSource);
        if (gSenderIdOverride != 0) { senderId = gSenderIdOverride; senderSource = @"override"; }
        long long taps = 0, downs = 0, moves = 0, ups = 0, cancels = 0, sends = 0, failures = 0;
        double natW = 0.0, natH = 0.0;
        int rot = 0, haveGeo = 0;
        NSMutableArray *fingers = [NSMutableArray array];
        NSMutableArray *downFingers = [NSMutableArray array];
        double nowSec = CACurrentMediaTime();
        double maxDownMs = 0.0;
        int residualCount = 0;
        pthread_mutex_lock(&gLock);
        taps = gState.taps; downs = gState.downs; moves = gState.moves; ups = gState.ups;
        cancels = gState.cancels; sends = gState.sends; failures = gState.failures;
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation; haveGeo = gState.haveGeometry;
        for (int i = 0; i < TI_MAX_FINGERS; i++) {
            if (gState.fingerActive[i] || gState.fingerHas[i]) {
                [fingers addObject:@{@"id": @(i), @"active": @(gState.fingerActive[i] ? YES : NO),
                                     @"uprightX": @(gState.fingerX[i]), @"uprightY": @(gState.fingerY[i])}];
            }
            if (gState.fingerActive[i]) {
                double downAt = gState.fingerDownAt[i];
                double ageMs = (downAt > 0.0 && nowSec > downAt) ? (nowSec - downAt) * 1000.0 : 0.0;
                int residual = ti_finger_is_residual(downAt, nowSec, TI_RESIDUAL_DOWN_MS);
                if (ageMs > maxDownMs) maxDownMs = ageMs;
                if (residual) residualCount++;
                [downFingers addObject:@{@"id": @(i), @"active": @YES, @"downAgeMs": @(ageMs),
                                         @"downAt": @(downAt), @"residual": @(residual ? YES : NO),
                                         @"lastPhase": @(gState.fingerLastPhase[i]),
                                         @"uprightX": @(gState.fingerX[i]), @"uprightY": @(gState.fingerY[i])}];
            }
        }
        pthread_mutex_unlock(&gLock);
        double lw = 0.0, lh = 0.0;
        ti_logical_size(rot, natW, natH, &lw, &lh);
        NSMutableDictionary *apis = [NSMutableDictionary dictionary];
        for (int i = 0; i < TI_API_COUNT; i++) {
            BOOL avail = gApiAvailable[i];
            if (g_rl_ready && g_inj_ready && gProbeResult) {
                NSDictionary *av = gProbeResult[@"available"];
                if ([av isKindOfClass:NSDictionary.class] && av[@(ti_api_name(i))]) avail = [av[@(ti_api_name(i))] boolValue];
            }
            apis[@(ti_api_name(i))] = @{@"available": @(avail ? YES : NO), @"sends": @(gApiSends[i]),
                                         @"auto": @(ti_api_is_auto_candidate(i) ? YES : NO),
                                         @"failures": @(gApiFails[i]), @"lastAt": @(gApiLastAt[i])};
        }
        apis[@"bks_send"] = @{@"available": @NO, @"auto": @NO, @"removed": @YES, @"sends": @(0), @"failures": @(0), @"lastAt": @(0),
                              @"error": @"removed: BKSHIDEventSendToFocusedProcess(event) without digitizer info crashed jinsb on iPad13,4 / iOS 27.2.1; disabled"};
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @YES;
        out[@"tweak"] = kTITweak;
        out[@"displayName"] = @"合成タッチ注入";
        out[@"installed"] = @(gInstalled);
        out[@"injected"] = @(g_rl_ready != 0 && g_inj_ready != 0);
        out[@"logTag"] = @"[touchinject]";
        out[@"defaultSpace"] = @"upright";
        out[@"defaultApi"] = @"auto";
        out[@"api"] = gLastGoodApi >= 0 ? @(ti_api_name(gLastGoodApi)) : @"auto";
        out[@"lastApi"] = gLastGoodApi >= 0 ? @(ti_api_name(gLastGoodApi)) : @"";
        out[@"coords"] = gLastCoords ?: @{};
        out[@"error"] = gLastError ?: @"";
        out[@"lastError"] = gLastError ?: @"";
        out[@"lastAction"] = gLastAction ?: @"";
        out[@"senderId"] = [NSString stringWithFormat:@"0x%llx", (unsigned long long)senderId];
        out[@"senderIdSource"] = senderSource ?: @"";
        out[@"senderIdOverride"] = [NSString stringWithFormat:@"0x%llx", (unsigned long long)gSenderIdOverride];
        out[@"apis"] = apis;
        out[@"availableApis"] = probe[@"availableApis"] ?: @[];
        out[@"autoApis"] = probe[@"autoApis"] ?: @[@"iohid_local", @"iohid_sb"];
        out[@"autoOrder"] = @[@"iohid_local", @"iohid_sb"];
        out[@"experimentalApis"] = probe[@"experimentalApis"] ?: @[];
        out[@"disabledApis"] = @{@"bks_send": @"removed: crashed SpringBoard on iPad13,4 / iOS 27.2.1 (BKSHIDEventSendToFocusedProcess without digitizer info); api rejected locally, no remote call"};
        out[@"probe"] = probe;
        out[@"orientation"] = @{@"rotation": @(rot), @"source": gRotationSource ?: @"none",
                                @"naturalWidth": @(natW), @"naturalHeight": @(natH),
                                @"uprightWidth": @(lw), @"uprightHeight": @(lh),
                                @"geometryKnown": @(haveGeo != 0),
                                @"device": @(gDetectRawDevice), @"statusBar": @(gDetectRawUI),
                                @"scene": @(gDetectRawScene), @"active": @(gDetectRawActive), @"fbs": @(gDetectRawFBS)};
        out[@"counts"] = @{@"taps": @(taps), @"downs": @(downs), @"moves": @(moves), @"ups": @(ups),
                           @"cancels": @(cancels), @"sends": @(sends), @"failures": @(failures)};
        out[@"taps"] = @(taps);
        out[@"sends"] = @(sends);
        out[@"failures"] = @(failures);
        out[@"fingers"] = fingers;
        out[@"downFingers"] = downFingers;
        out[@"downFingerCount"] = @(downFingers.count);
        NSDictionary *phys = ti_physical_snapshot_dict();
        out[@"physicalActive"] = phys[@"physicalActive"] ?: @NO;
        out[@"physicalTouchCount"] = phys[@"physicalTouchCount"] ?: @0;
        out[@"physicalFingerIds"] = phys[@"physicalFingerIds"] ?: @[];
        out[@"physicalFingers"] = phys[@"physicalFingers"] ?: @[];
        out[@"physicalDetect"] = phys[@"physicalDetect"] ?: @{};
        out[@"reservedIds"] = @{@"default": @(TI_FINGER_ID_DEFAULT), @"tapspam": @(TI_FINGER_ID_TAPSPAM),
                                @"autoaim": @(TI_FINGER_ID_AUTOAIM), @"extra": @(TI_FINGER_ID_EXTRA)};
        NSMutableArray *fingerMap = [NSMutableArray array];
        for (int id = 0; id < TI_MAX_FINGERS; id++) {
            [fingerMap addObject:@{@"id": @(id), @"fingerIndex": @(ti_finger_index(id)),
                                   @"identity": @(ti_finger_identity(id)),
                                   @"role": @(ti_finger_role_name(id)),
                                   @"reserved": @(id == TI_FINGER_ID_TAPSPAM || id == TI_FINGER_ID_AUTOAIM || id == TI_FINGER_ID_EXTRA ? YES : NO)}];
        }
        out[@"fingerMap"] = fingerMap;
        TiDispatchDiag dd;
        pthread_mutex_lock(&gLock);
        dd = gDispatchDiag;
        pthread_mutex_unlock(&gLock);
        NSMutableArray *dispatchChildren = [NSMutableArray array];
        for (int ci = 0; ci < dd.childCount && ci < TI_MAX_FINGERS; ci++) {
            [dispatchChildren addObject:@{@"id": @(dd.childId[ci]), @"index": @(dd.childIndex[ci]),
                                          @"identity": @(dd.childIdentity[ci]), @"eventMask": @(dd.childMask[ci]),
                                          @"range": @(dd.childRange[ci]), @"touch": @(dd.childTouch[ci]),
                                          @"rawX": @(dd.childRawX[ci]), @"rawY": @(dd.childRawY[ci])}];
        }
        out[@"dispatch"] = @{
            @"handIndex": @(gSyntheticHandIndex), @"handIdentity": @(gSyntheticHandIdentity),
            @"includeActive": @(gSyntheticIncludeActive ? YES : NO),
            @"last": @{@"valid": @(dd.valid ? YES : NO), @"targetFinger": @(dd.targetFinger),
                       @"phase": @(dd.phase), @"handIndex": @(dd.handIndex), @"handIdentity": @(dd.handIdentity),
                       @"parentMask": @(dd.parentMask), @"parentRange": @(dd.parentRange),
                       @"parentTouch": @(dd.parentTouch), @"childCount": @(dd.childCount),
                       @"activeAfter": @(dd.activeAfter ? YES : NO), @"at": @(dd.at),
                       @"children": dispatchChildren},
        };
        out[@"maxDownMs"] = @(maxDownMs);
        out[@"residualDown"] = @(residualCount > 0 ? YES : NO);
        out[@"residualCount"] = @(residualCount);
        out[@"residualThresholdMs"] = @(TI_RESIDUAL_DOWN_MS);
        out[@"initCleanup"] = gInitCleanup ?: @{@"done": @NO};
        out[@"testView"] = ti_test_info();
        out[@"config"] = @{@"senderIdOverride": [NSString stringWithFormat:@"0x%llx", (unsigned long long)gSenderIdOverride],
                           @"defaultDurationMs": @(TI_DEFAULT_DURATION_MS), @"maxFingers": @(TI_MAX_FINGERS),
                           @"tapspamFingerId": @(TI_FINGER_ID_TAPSPAM), @"autoAimFingerId": @(TI_FINGER_ID_AUTOAIM),
                           @"handIndex": @(gSyntheticHandIndex), @"handIdentity": @(gSyntheticHandIdentity),
                           @"includeActive": @(gSyntheticIncludeActive ? YES : NO)};
        if (!gInstalled) {
            out[@"lastError"] = @"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)";
            out[@"error"] = out[@"lastError"];
        }
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject_status exception: %@", e];
        return @{@"ok": @NO, @"tweak": kTITweak, @"installed": @(gInstalled), @"api": @"", @"coords": @{},
                 @"error": msg, @"lastError": msg, @"logTag": @"[touchinject]"};
    }
}

__attribute__((used)) NSDictionary *touchinject_phase(NSString *phase, double x, double y, int fingerId, NSString *space, NSString *api) {
    NSString *p = ti_trim_lower(phase);
    int ph = ti_phase_from_string(p.UTF8String);
    if (ph < 0) {
        return ti_error_result([NSString stringWithFormat:@"unknown phase: %@ (use down, move, up or cancel)", phase ?: @""], ti_input_error_coords(x, y));
    }
    BOOL cancelAuto = (ph == TI_PHASE_CANCEL);
    NSDictionary *r = ti_phase_impl(ph, x, y, space, fingerId, api, cancelAuto, NO);
    return r;
}

// Emergency release used by tap/test_tap/test_drag when up fails or a dispatch attempt may have left a
// synthetic finger down: sends cancel with auto (iohid_local -> iohid_sb only), then up with auto if the
// cancel failed. Never selects the disabled bks_send and never throws.
static NSDictionary *ti_tap_emergency_release(double x, double y, NSString *space, int fingerId,
                                              BOOL *okOut, NSString **errorOut) {
    if (okOut) *okOut = NO;
    if (errorOut) *errorOut = @"";
    NSDictionary *result = nil;
    BOOL ok = NO;
    NSString *err = nil;
    @try {
        result = ti_phase_impl(TI_PHASE_CANCEL, x, y, space, fingerId, nil, YES, NO);
        ok = [result[@"ok"] boolValue];
        if (!ok) {
            err = result[@"error"] ?: @"cancel cleanup failed";
            NSDictionary *up = ti_phase_impl(TI_PHASE_UP, x, y, space, fingerId, nil, NO, NO);
            if ([up[@"ok"] boolValue]) {
                ok = YES;
                result = up;
                err = nil;
            } else {
                result = up ?: result;
                err = up[@"error"] ?: err;
            }
        }
    } @catch (id e) {
        err = [NSString stringWithFormat:@"emergency release exception: %@", e];
        if (!result) result = @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": err, @"logTag": @"[touchinject]"};
    }
    if (ok) rl_log(@"[touchinject] emergency release ok: finger=%d phase=cancel|up", fingerId);
    else rl_log(@"[touchinject] emergency release FAILED: finger=%d error=%@", fingerId, err ?: @"");
    if (okOut) *okOut = ok;
    if (errorOut) *errorOut = err ?: @"";
    return result ?: @{};
}

__attribute__((used)) NSDictionary *touchinject_tap_ex(double x, double y, double durationMs, int fingerId, NSString *space, NSString *api) {
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    double effMs = ti_clamp_duration(durationMs);
    @try {
        NSDictionary *down = nil;
        @try {
            down = ti_phase_impl(TI_PHASE_DOWN, x, y, space, fingerId, api, NO, NO);
        } @catch (id e) {
            NSString *msg = [NSString stringWithFormat:@"tap down exception: %@", e];
            down = @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": msg, @"attempted": @YES,
                     @"sent": @0, @"attempts": @[], @"logTag": @"[touchinject]"};
        }
        BOOL downOk = [down[@"ok"] boolValue];
        BOOL downAttempted = [down[@"attempted"] boolValue];
        NSDictionary *up = nil;
        BOOL upOk = NO;
        NSMutableArray *steps = [NSMutableArray arrayWithObject:down];
        NSMutableArray *attempts = [NSMutableArray array];
        if ([down[@"attempts"] isKindOfClass:NSArray.class]) [attempts addObjectsFromArray:down[@"attempts"]];
        if (!downOk) {
            // A failed down that was actually attempted (timeout / exception after the remote call) may
            // have left a synthetic finger down: always release it before returning.
            NSDictionary *cleanup = nil;
            BOOL cleanupOk = NO;
            NSString *cleanupError = nil;
            if (ti_phase_needs_release(0, 0, downAttempted ? 1 : 0)) {
                cleanup = ti_tap_emergency_release(x, y, space, fingerId, &cleanupOk, &cleanupError);
                if (cleanup) [steps addObject:cleanup];
            }
            ti_set_last_error(down[@"error"] ?: @"tap down failed");
            gLastAction = @"tap";
            NSMutableDictionary *out = [down mutableCopy];
            out[@"action"] = @"tap";
            out[@"ok"] = @NO;
            out[@"durationMs"] = @(effMs);
            out[@"requestedDurationMs"] = @(durationMs);
            out[@"steps"] = steps;
            out[@"failedStage"] = @"down";
            out[@"error"] = down[@"error"] ?: @"tap down failed";
            out[@"cleanup"] = cleanup ?: @{};
            out[@"cleanupOk"] = @(cleanupOk ? YES : NO);
            out[@"released"] = @((cleanupOk || !downAttempted) ? YES : NO);
            out[@"residualRisk"] = @((cleanupOk || !downAttempted) ? NO : YES);
            return out;
        }
        NSString *usedApi = down[@"api"];
        @try {
            struct timespec ts;
            ts.tv_sec = (time_t)(effMs / 1000.0);
            ts.tv_nsec = (long)((effMs - (double)ts.tv_sec * 1000.0) * 1000000.0);
            if (ts.tv_nsec < 0) ts.tv_nsec = 0;
            if (ts.tv_nsec >= 1000000000L) ts.tv_nsec = 999999999L;
            nanosleep(&ts, NULL);
            up = ti_phase_impl(TI_PHASE_UP, x, y, space, fingerId, usedApi.length ? usedApi : api, NO, NO);
            upOk = [up[@"ok"] boolValue];
        } @catch (id e) {
            NSString *msg = [NSString stringWithFormat:@"tap up exception: %@", e];
            up = @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": msg, @"attempted": @YES,
                   @"sent": @0, @"attempts": @[], @"logTag": @"[touchinject]"};
            upOk = NO;
        }
        if (up) [steps addObject:up];
        if ([up[@"attempts"] isKindOfClass:NSArray.class]) [attempts addObjectsFromArray:up[@"attempts"]];
        NSDictionary *cleanup = nil;
        BOOL cleanupOk = NO;
        NSString *cleanupError = nil;
        // @finally-equivalent: if up failed (or threw) after a successful down, send cancel/up with auto
        // (iohid_local / iohid_sb) so the synthetic finger can never stay down.
        if (ti_phase_needs_release(1, upOk ? 1 : 0, 1)) {
            cleanup = ti_tap_emergency_release(x, y, space, fingerId, &cleanupOk, &cleanupError);
            if (cleanup) { [steps addObject:cleanup]; if ([cleanup[@"attempts"] isKindOfClass:NSArray.class]) [attempts addObjectsFromArray:cleanup[@"attempts"]]; }
        }
        BOOL bothOk = upOk;
        BOOL released = bothOk || cleanupOk;
        if (bothOk) {
            pthread_mutex_lock(&gLock);
            gState.taps += 1;
            pthread_mutex_unlock(&gLock);
        }
        NSMutableDictionary *out = [NSMutableDictionary dictionaryWithDictionary:down];
        out[@"action"] = @"tap";
        out[@"ok"] = @(bothOk ? YES : NO);
        out[@"api"] = down[@"api"] ?: @"";
        out[@"durationMs"] = @(effMs);
        out[@"requestedDurationMs"] = @(durationMs);
        out[@"steps"] = steps;
        long long sent = 0;
        for (NSDictionary *s in steps) sent += [s[@"sent"] longLongValue];
        out[@"sent"] = @(sent);
        out[@"attempts"] = attempts;
        out[@"cleanup"] = cleanup ?: @{};
        out[@"cleanupOk"] = @(cleanupOk ? YES : NO);
        out[@"cleanupError"] = cleanupError ?: @"";
        out[@"released"] = @(released ? YES : NO);
        out[@"residualRisk"] = @(released ? NO : YES);
        if (!bothOk) {
            out[@"failedStage"] = @"up";
            out[@"error"] = up[@"error"] ?: @"tap up failed";
            ti_set_last_error(out[@"error"]);
        } else {
            out[@"error"] = @"";
        }
        NSDictionary *lastStep = steps.lastObject;
        out[@"counts"] = (lastStep && [lastStep[@"counts"] isKindOfClass:NSDictionary.class]) ? lastStep[@"counts"] : (down[@"counts"] ?: @{});
        gLastAction = @"tap";
        if ([down[@"coords"] isKindOfClass:NSDictionary.class]) gLastCoords = down[@"coords"];
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject_tap exception: %@", e];
        ti_set_last_error(msg);
        rl_log(@"[touchinject] tap exception: %@", e);
        return ti_error_result(msg, nil);
    }
}

__attribute__((used)) NSDictionary *touchinject_tap(double x, double y) {
    return touchinject_tap_ex(x, y, TI_DEFAULT_DURATION_MS, 0, @"upright", nil);
}

__attribute__((used)) NSDictionary *touchinject_down(double x, double y, int fingerId) {
    return touchinject_phase(@"down", x, y, fingerId, @"upright", nil);
}

__attribute__((used)) NSDictionary *touchinject_move(double x, double y, int fingerId) {
    return touchinject_phase(@"move", x, y, fingerId, @"upright", nil);
}

__attribute__((used)) NSDictionary *touchinject_up(double x, double y, int fingerId) {
    return touchinject_phase(@"up", x, y, fingerId, @"upright", nil);
}

__attribute__((used)) NSDictionary *touchinject_cancel(double x, double y, int fingerId) {
    return touchinject_phase(@"cancel", x, y, fingerId, @"upright", nil);
}

// Cancel only the synthetic fingers that TouchInject currently knows are down (gState.fingerActive).
// Blindly sending up/cancel for all ids 0..7 (or any all-finger fallback) is forbidden: those events
// could affect a physical finger or another owner if collection routing ever overlaps. If no synthetic
// finger is active this function sends zero HID events (a local state reset only) and reports ok.
__attribute__((used)) NSDictionary *touchinject_cancel_all(NSString *api) {
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    NSString *apiName = ti_trim_lower(api);
    if (apiName.length && ![apiName isEqualToString:@"auto"]) {
        int parsed = ti_api_from_string(apiName.UTF8String);
        if (parsed == TI_API_DISABLED) {
            NSString *msg = @"api bks_send is disabled: nothing was sent. Use auto / iohid_local / iohid_sb";
            ti_set_last_error(msg);
            return ti_error_result(msg, nil);
        }
        if (parsed < 0) {
            return ti_error_result([NSString stringWithFormat:@"unknown api: %@ (use auto, iohid_local, iohid_sb, or experimental sb_enqueue)", api ?: @""], nil);
        }
    }
    @try {
        int rot = ti_refresh_geometry();
        if (rot < 0) return ti_error_result(@"not injected: bridge is not ready", nil);
        double natW = 0.0, natH = 0.0;
        pthread_mutex_lock(&gLock);
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation;
        pthread_mutex_unlock(&gLock);
        double lw = 0.0, lh = 0.0;
        ti_logical_size(rot, natW, natH, &lw, &lh);
        int allIds[TI_MAX_FINGERS];
        int nAll = ti_cancel_all_finger_ids(allIds, TI_MAX_FINGERS);
        NSMutableArray *rows = [NSMutableArray array];
        int activeCount = 0, skippedInactive = 0, sent = 0, errors = 0;
        for (int k = 0; k < nAll; k++) {
            int fid = allIds[k];
            BOOL active = NO;
            double fx = lw / 2.0, fy = lh / 2.0;
            pthread_mutex_lock(&gLock);
            active = gState.fingerActive[fid] ? YES : NO;
            if (active) {
                if (gState.fingerHas[fid]) { fx = gState.fingerX[fid]; fy = gState.fingerY[fid]; }
                else { fx = lw / 2.0; fy = lh / 2.0; }
            }
            pthread_mutex_unlock(&gLock);
            if (!active) { skippedInactive++; continue; }
            activeCount++;
            NSDictionary *ca = ti_phase_impl(TI_PHASE_CANCEL, fx, fy, @"upright", fid, api, YES, NO);
            BOOL caOk = [ca[@"ok"] boolValue];
            NSDictionary *up = nil;
            BOOL upOk = NO;
            if (!caOk) {
                up = ti_phase_impl(TI_PHASE_UP, fx, fy, @"upright", fid, api, NO, NO);
                upOk = [up[@"ok"] boolValue];
            }
            if (caOk) sent++;
            if (upOk) sent++;
            BOOL released = caOk || upOk;
            if (!released) errors++;
            NSString *rowApi = [ca[@"api"] isKindOfClass:NSString.class] && [ca[@"api"] length] ? ca[@"api"]
                             : ([up[@"api"] isKindOfClass:NSString.class] ? up[@"api"] : @"");
            [rows addObject:@{@"id": @(fid), @"uprightX": @(fx), @"uprightY": @(fy), @"activeAtStart": @YES,
                              @"cancelOk": @(caOk ? YES : NO), @"upFallbackOk": @(upOk ? YES : NO),
                              @"upOk": @(released ? YES : NO),
                              @"cancelError": ca[@"error"] ?: @"", @"upError": up[@"error"] ?: @"",
                              @"api": rowApi ?: @""}];
            pthread_mutex_lock(&gLock);
            gState.fingerActive[fid] = 0; gState.fingerDownAt[fid] = 0.0; gState.fingerHas[fid] = 0;
            gState.fingerX[fid] = 0.0; gState.fingerY[fid] = 0.0; gState.fingerLastPhase[fid] = -1;
            pthread_mutex_unlock(&gLock);
        }
        long long downs = 0, moves = 0, ups = 0, cancels = 0, sends = 0, failures = 0, taps = 0;
        pthread_mutex_lock(&gLock);
        for (int i = 0; i < TI_MAX_FINGERS; i++) {
            gState.fingerActive[i] = 0; gState.fingerDownAt[i] = 0.0; gState.fingerHas[i] = 0;
            gState.fingerLastPhase[i] = -1;
        }
        downs = gState.downs; moves = gState.moves; ups = gState.ups; cancels = gState.cancels;
        sends = gState.sends; failures = gState.failures; taps = gState.taps;
        pthread_mutex_unlock(&gLock);
        BOOL ok = (errors == 0) ? YES : NO;
        NSString *errorText = ok ? @"" : [NSString stringWithFormat:@"cancel_all: %d of %d active synthetic finger releases failed (state reset; no blind/all-finger events)", errors, activeCount];
        if (!ok) ti_set_last_error(errorText);
        gLastAction = @"cancel_all";
        rl_log(@"[touchinject] cancel_all: active=%d skipped=%d sent=%d errors=%d ok=%d noBlind=1", activeCount, skippedInactive, sent, errors, ok ? 1 : 0);
        NSDictionary *first = rows.firstObject;
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @(ok ? YES : NO);
        out[@"api"] = (first && [first[@"api"] isKindOfClass:NSString.class]) ? first[@"api"] : @"";
        out[@"requestedApi"] = apiName.length ? apiName : @"auto";
        out[@"action"] = @"cancel_all";
        out[@"coords"] = @{};
        out[@"fingers"] = rows;
        out[@"fingerCount"] = @(activeCount);
        out[@"activeAtStart"] = @(activeCount);
        out[@"skippedInactive"] = @(skippedInactive);
        out[@"noBlindEvents"] = @YES;
        out[@"sent"] = @(sent);
        out[@"errors"] = @(errors);
        out[@"stateReset"] = @YES;
        out[@"released"] = @(ok ? YES : NO);
        out[@"residualRisk"] = @(ok ? NO : YES);
        out[@"counts"] = @{@"taps": @(taps), @"downs": @(downs), @"moves": @(moves), @"ups": @(ups),
                           @"cancels": @(cancels), @"sends": @(sends), @"failures": @(failures)};
        out[@"error"] = errorText;
        out[@"logTag"] = @"[touchinject]";
        return out;
    } @catch (id e) {
        pthread_mutex_lock(&gLock);
        for (int i = 0; i < TI_MAX_FINGERS; i++) {
            gState.fingerActive[i] = 0; gState.fingerDownAt[i] = 0.0; gState.fingerHas[i] = 0; gState.fingerLastPhase[i] = -1;
        }
        pthread_mutex_unlock(&gLock);
        NSString *msg = [NSString stringWithFormat:@"touchinject_cancel_all exception: %@", e];
        ti_set_last_error(msg);
        rl_log(@"[touchinject] cancel_all exception: %@", e);
        return ti_error_result(msg, nil);
    }
}

__attribute__((used)) NSDictionary *touchinject_config(NSDictionary *options) {
    @try {
        if ([options isKindOfClass:NSDictionary.class] && options[@"senderId"] != nil) {
            id v = options[@"senderId"];
            uint64_t parsed = 0;
            BOOL got = NO;
            if ([v isKindOfClass:NSNumber.class]) { parsed = [v unsignedLongLongValue]; got = YES; }
            else if ([v isKindOfClass:NSString.class]) {
                NSString *t = [(NSString *)v stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
                if (t.length) { parsed = strtoull(t.UTF8String, NULL, 0); got = YES; }
            }
            if (!got) {
                NSDictionary *st = touchinject_status();
                NSMutableDictionary *out = [st mutableCopy];
                out[@"ok"] = @NO;
                out[@"error"] = @"senderId must be a number or 0x... string";
                return out;
            }
        gSenderIdOverride = parsed;
        rl_log(@"[touchinject] config: senderIdOverride=0x%llx (0 = auto)", (unsigned long long)gSenderIdOverride);
    }
    if ([options isKindOfClass:NSDictionary.class] && options[@"handIndex"] != nil) {
        id v = options[@"handIndex"];
        long long parsed = [v isKindOfClass:NSNumber.class] ? [v longLongValue] : 0;
        if ([v isKindOfClass:NSString.class]) parsed = strtoll([(NSString *)v UTF8String], NULL, 0);
        if (parsed < 0) parsed = 0;
        if (parsed > 0xFFFF) parsed = 0xFFFF;
        gSyntheticHandIndex = (uint32_t)parsed;
        rl_log(@"[touchinject] config: handIndex=%u", gSyntheticHandIndex);
    }
    if ([options isKindOfClass:NSDictionary.class] && options[@"handIdentity"] != nil) {
        id v = options[@"handIdentity"];
        unsigned long long parsed = [v isKindOfClass:NSNumber.class] ? [v unsignedLongLongValue] : 0;
        if ([v isKindOfClass:NSString.class]) parsed = strtoull([(NSString *)v UTF8String], NULL, 0);
        if (parsed > 0xFFFFFFFFULL) parsed = 0xFFFFFFFFULL;
        gSyntheticHandIdentity = (uint32_t)parsed;
        rl_log(@"[touchinject] config: handIdentity=0x%x", gSyntheticHandIdentity);
    }
    if ([options isKindOfClass:NSDictionary.class] &&
        (options[@"includeActive"] != nil || options[@"handIncludeActive"] != nil)) {
        id v = options[@"includeActive"] != nil ? options[@"includeActive"] : options[@"handIncludeActive"];
        BOOL on = NO;
        if ([v isKindOfClass:NSNumber.class]) on = [v boolValue];
        else if ([v isKindOfClass:NSString.class]) {
            NSString *t = [(NSString *)v lowercaseString];
            on = ([t isEqualToString:@"1"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"true"] || [t isEqualToString:@"on"]);
        }
        gSyntheticIncludeActive = on ? 1 : 0;
        rl_log(@"[touchinject] config: includeActive=%d", gSyntheticIncludeActive);
    }
    return touchinject_status();
    } @catch (id e) {
        NSDictionary *st = touchinject_status();
        NSMutableDictionary *out = [st mutableCopy];
        out[@"ok"] = @NO;
        out[@"error"] = [NSString stringWithFormat:@"config exception: %@", e];
        return out;
    }
}

__attribute__((used)) NSDictionary *touchinject_test_view(BOOL show) {
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    @try {
        NSString *err = nil;
        BOOL ok = ti_test_show(show, &err);
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @(ok ? YES : NO);
        out[@"api"] = gLastGoodApi >= 0 ? @(ti_api_name(gLastGoodApi)) : @"auto";
        out[@"coords"] = gLastCoords ?: @{};
        out[@"shown"] = @(gTestShown);
        out[@"testView"] = ti_test_info();
        out[@"error"] = ok ? @"" : (err ?: @"test view failed");
        out[@"logTag"] = @"[touchinject]";
        if (!ok) ti_set_last_error(err ?: @"test view failed");
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject_test_view exception: %@", e];
        ti_set_last_error(msg);
        return ti_error_result(msg, nil);
    }
}

static NSDictionary *ti_test_tap_at_impl(NSString *api, double offsetX, double offsetY) {
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    @try {
        NSString *err = nil;
        if (!gTestShown) {
            if (!ti_test_show(YES, &err)) {
                NSDictionary *r = ti_error_result(err ?: @"test view could not be shown", nil);
                return r;
            }
        }
        ti_test_layout();
        double cx = 0.0, cy = 0.0, bw = 0.0, bh = 0.0;
        double winFrame[4] = {0, 0, 0, 0};
        double natW = 0.0, natH = 0.0;
        int rot = 0, winMode = 0, winFrameValid = 0;
        int valid = 0;
        long long beforeTaps = 0, beforeBegan = 0;
        pthread_mutex_lock(&gLock);
        valid = gState.testRectValid;
        cx = gState.testCenterUpright[0]; cy = gState.testCenterUpright[1];
        bw = gState.testRectUpright[2]; bh = gState.testRectUpright[3];
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation;
        for (int i = 0; i < 4; i++) winFrame[i] = gState.testWinFrame[i];
        winMode = gState.winMode; winFrameValid = gState.testWinFrameValid;
        beforeTaps = gState.testTaps;
        beforeBegan = gState.testTouchesBegan;
        pthread_mutex_unlock(&gLock);
        if (!valid) return ti_error_result(@"test view is not laid out yet", nil);
        double ox = 0.0, oy = 0.0;
        ti_clamp_test_offset(offsetX, offsetY, bw, bh, 10.0, &ox, &oy);
        double tx = cx + ox, ty = cy + oy;
        TiConversion tc;
        int rc = ti_convert_point(tx, ty, TI_SPACE_UPRIGHT, rot, natW, natH, &tc);
        if (rc != TI_OK) return ti_error_result([NSString stringWithFormat:@"coordinate error: %s", ti_error_string(rc)], ti_input_error_coords(tx, ty));
        BOOL clamped = (fabs(ox - offsetX) > 1e-6 || fabs(oy - offsetY) > 1e-6) ? YES : NO;
        NSDictionary *res = touchinject_tap_ex(tx, ty, TI_DEFAULT_DURATION_MS, 0, @"upright", api);
        usleep((useconds_t)kTITestPhaseDelayUs);
        long long afterTaps = 0, afterBegan = 0;
        pthread_mutex_lock(&gLock);
        afterTaps = gState.testTaps;
        afterBegan = gState.testTouchesBegan;
        pthread_mutex_unlock(&gLock);
        NSDictionary *tv = ti_test_info();
        NSDictionary *last = [tv[@"lastPoint"] isKindOfClass:NSDictionary.class] ? tv[@"lastPoint"] : @{};
        BOOL matched = NO;
        if ([last[@"uprightX"] isKindOfClass:NSNumber.class] && [last[@"uprightY"] isKindOfClass:NSNumber.class]) {
            double lux = [last[@"uprightX"] doubleValue], luy = [last[@"uprightY"] doubleValue];
            if (fabs(lux - tx) <= 3.0 && fabs(luy - ty) <= 3.0) matched = YES;
        }
        double expectedWX = (winMode == (int)TI_WINDOW_ROTATED) ? (tx - winFrame[0]) : (tc.naturalX - winFrame[0]);
        double expectedWY = (winMode == (int)TI_WINDOW_ROTATED) ? (ty - winFrame[1]) : (tc.naturalY - winFrame[1]);
        NSMutableDictionary *out = [res mutableCopy];
        out[@"testView"] = tv;
        out[@"beforeTestTaps"] = @(beforeTaps);
        out[@"afterTestTaps"] = @(afterTaps);
        out[@"deliveredToTestView"] = @(afterTaps > beforeTaps ? YES : NO);
        out[@"beforeTouchesBegan"] = @(beforeBegan);
        out[@"afterTouchesBegan"] = @(afterBegan);
        out[@"matchedTestPoint"] = @(matched ? YES : NO);
        out[@"testPoint"] = @{@"uprightX": @(tx), @"uprightY": @(ty), @"space": @"upright",
                              @"centerUprightX": @(cx), @"centerUprightY": @(cy),
                              @"offsetX": @(ox), @"offsetY": @(oy),
                              @"requestedOffsetX": @(offsetX), @"requestedOffsetY": @(offsetY),
                              @"clamped": @(clamped),
                              @"naturalX": @(tc.naturalX), @"naturalY": @(tc.naturalY),
                              @"rawX": @(tc.rawX), @"rawY": @(tc.rawY),
                              @"windowMode": winMode == (int)TI_WINDOW_ROTATED ? @"rotated" : @"natural",
                              @"windowFrameValid": @(winFrameValid ? YES : NO),
                              @"expectedWindowX": @(expectedWX), @"expectedWindowY": @(expectedWY)};
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject_test_tap exception: %@", e];
        ti_set_last_error(msg);
        return ti_error_result(msg, nil);
    }
}

__attribute__((used)) NSDictionary *touchinject_test_tap(NSString *api) {
    return ti_test_tap_at_impl(api, 0.0, 0.0);
}

__attribute__((used)) NSDictionary *touchinject_test_tap_at(NSString *api, double offsetX, double offsetY) {
    return ti_test_tap_at_impl(api, offsetX, offsetY);
}

__attribute__((used)) NSDictionary *touchinject_test_drag(NSString *api, double fromDX, double fromDY,
                                                          double toDX, double toDY, int steps, double stepMs) {
    if (!gInstalled) return ti_error_result(@"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)", nil);
    if (g_rl_ready == 0 || g_inj_ready == 0) return ti_error_result(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})", nil);
    if (!isfinite(stepMs) || stepMs <= 0.0) stepMs = 30.0;
    if (stepMs < 5.0) stepMs = 5.0;
    if (stepMs > 1000.0) stepMs = 1000.0;
    if (steps <= 0) steps = 4;
    if (steps > 20) steps = 20;
    @try {
        NSString *err = nil;
        if (!gTestShown) {
            if (!ti_test_show(YES, &err)) return ti_error_result(err ?: @"test view could not be shown", nil);
        }
        ti_test_layout();
        double cx = 0.0, cy = 0.0, bw = 0.0, bh = 0.0, natW = 0.0, natH = 0.0;
        int rot = 0, valid = 0;
        long long bBegan = 0, bMoved = 0, bEnded = 0, bCancelled = 0, bTaps = 0;
        pthread_mutex_lock(&gLock);
        valid = gState.testRectValid;
        cx = gState.testCenterUpright[0]; cy = gState.testCenterUpright[1];
        bw = gState.testRectUpright[2]; bh = gState.testRectUpright[3];
        natW = gState.naturalW; natH = gState.naturalH; rot = gState.rotation;
        bBegan = gState.testTouchesBegan; bMoved = gState.testTouchesMoved; bEnded = gState.testTouchesEnded;
        bCancelled = gState.testTouchesCancelled; bTaps = gState.testTaps;
        pthread_mutex_unlock(&gLock);
        if (!valid) return ti_error_result(@"test view is not laid out yet", nil);
        double fox = 0.0, foy = 0.0, tox = 0.0, toy = 0.0;
        ti_clamp_test_offset(fromDX, fromDY, bw, bh, 10.0, &fox, &foy);
        ti_clamp_test_offset(toDX, toDY, bw, bh, 10.0, &tox, &toy);
        double fx = cx + fox, fy = cy + foy, tx = cx + tox, ty = cy + toy;
        NSMutableArray *stepResults = [NSMutableArray array];
        NSString *usedApi = nil;
        BOOL allOk = YES;
        BOOL downOk = NO, upOk = NO, cleanupOk = NO;
        NSString *cleanupError = nil;
        NSString *primaryError = nil;
        NSDictionary *cleanup = nil;
        NSDictionary *down = nil;
        @try {
            down = ti_phase_impl(TI_PHASE_DOWN, fx, fy, @"upright", 0, api, NO, NO);
        } @catch (id e) {
            NSString *msg = [NSString stringWithFormat:@"drag down exception: %@", e];
            down = @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": msg, @"attempted": @YES,
                     @"sent": @0, @"attempts": @[], @"logTag": @"[touchinject]"};
        }
        [stepResults addObject:down];
        downOk = [down[@"ok"] boolValue];
        BOOL downAttempted = [down[@"attempted"] boolValue];
        if (!downOk) {
            allOk = NO;
            primaryError = down[@"error"] ?: @"drag down failed";
            if (ti_phase_needs_release(0, 0, downAttempted ? 1 : 0)) {
                cleanup = ti_tap_emergency_release(fx, fy, @"upright", 0, &cleanupOk, &cleanupError);
                if (cleanup) [stepResults addObject:cleanup];
            }
        } else {
            usedApi = [down[@"api"] isKindOfClass:NSString.class] ? down[@"api"] : nil;
            NSString *stepApi = usedApi.length ? usedApi : api;
            @try {
                for (int i = 1; i <= steps && allOk; i++) {
                    struct timespec ts;
                    ts.tv_sec = (time_t)(stepMs / 1000.0);
                    ts.tv_nsec = (long)((stepMs - (double)ts.tv_sec * 1000.0) * 1000000.0);
                    if (ts.tv_nsec < 0) ts.tv_nsec = 0;
                    if (ts.tv_nsec >= 1000000000L) ts.tv_nsec = 999999999L;
                    nanosleep(&ts, NULL);
                    double mx = 0.0, my = 0.0;
                    ti_drag_point(fx, fy, tx, ty, i, steps, &mx, &my);
                    NSDictionary *mv = ti_phase_impl(TI_PHASE_MOVE, mx, my, @"upright", 0, stepApi, NO, NO);
                    [stepResults addObject:mv];
                    if (![mv[@"ok"] boolValue]) { allOk = NO; primaryError = mv[@"error"] ?: @"drag move failed"; break; }
                }
                if (allOk) {
                    struct timespec ts;
                    ts.tv_sec = (time_t)(stepMs / 1000.0);
                    ts.tv_nsec = (long)((stepMs - (double)ts.tv_sec * 1000.0) * 1000000.0);
                    if (ts.tv_nsec < 0) ts.tv_nsec = 0;
                    if (ts.tv_nsec >= 1000000000L) ts.tv_nsec = 999999999L;
                    nanosleep(&ts, NULL);
                    NSDictionary *up = ti_phase_impl(TI_PHASE_UP, tx, ty, @"upright", 0, stepApi, NO, NO);
                    if (up) [stepResults addObject:up];
                    upOk = [up[@"ok"] boolValue];
                    if (!upOk) { allOk = NO; primaryError = up[@"error"] ?: @"drag up failed"; }
                }
            } @catch (id e) {
                allOk = NO;
                primaryError = [NSString stringWithFormat:@"drag exception: %@", e];
            }
            if (upOk) {
                cleanupOk = YES;
            } else {
                // @finally-equivalent: a drag that was down and failed before up must still release the finger.
                cleanup = ti_tap_emergency_release(tx, ty, @"upright", 0, &cleanupOk, &cleanupError);
                if (cleanup) [stepResults addObject:cleanup];
            }
        }
        BOOL released = downOk ? (upOk || cleanupOk) : (!downAttempted || cleanupOk);
        BOOL residualRisk = !released;
        if (!allOk && primaryError.length) ti_set_last_error(primaryError);
        usleep((useconds_t)kTITestPhaseDelayUs);
        long long aBegan = 0, aMoved = 0, aEnded = 0, aCancelled = 0, aTaps = 0;
        pthread_mutex_lock(&gLock);
        aBegan = gState.testTouchesBegan; aMoved = gState.testTouchesMoved; aEnded = gState.testTouchesEnded;
        aCancelled = gState.testTouchesCancelled; aTaps = gState.testTaps;
        pthread_mutex_unlock(&gLock);
        NSDictionary *tv = ti_test_info();
        NSDictionary *last = [tv[@"lastPoint"] isKindOfClass:NSDictionary.class] ? tv[@"lastPoint"] : @{};
        BOOL matchedEnd = NO;
        if ([last[@"uprightX"] isKindOfClass:NSNumber.class] && [last[@"uprightY"] isKindOfClass:NSNumber.class]) {
            double lux = [last[@"uprightX"] doubleValue], luy = [last[@"uprightY"] doubleValue];
            if (fabs(lux - tx) <= 3.0 && fabs(luy - ty) <= 3.0) matchedEnd = YES;
        }
        TiConversion fc, tc2;
        ti_convert_point(fx, fy, TI_SPACE_UPRIGHT, rot, natW, natH, &fc);
        ti_convert_point(tx, ty, TI_SPACE_UPRIGHT, rot, natW, natH, &tc2);
        NSDictionary *lastStep = stepResults.lastObject;
        NSDictionary *lastCoords = (lastStep && [lastStep[@"coords"] isKindOfClass:NSDictionary.class]) ? lastStep[@"coords"] : @{};
        NSMutableDictionary *out = [NSMutableDictionary dictionary];
        out[@"ok"] = @(allOk ? YES : NO);
        out[@"api"] = usedApi ?: @"";
        out[@"requestedApi"] = api.length ? ti_trim_lower(api) : @"auto";
        out[@"action"] = @"test_drag";
        out[@"space"] = @"upright";
        out[@"coords"] = allOk ? lastCoords : @{};
        out[@"steps"] = stepResults;
        out[@"stepCount"] = @(stepResults.count);
        out[@"requestedSteps"] = @(steps);
        out[@"stepMs"] = @(stepMs);
        out[@"fingerId"] = @(0);
        out[@"testPoint"] = @{@"fromUprightX": @(fx), @"fromUprightY": @(fy), @"toUprightX": @(tx), @"toUprightY": @(ty),
                              @"fromOffsetX": @(fox), @"fromOffsetY": @(foy), @"toOffsetX": @(tox), @"toOffsetY": @(toy),
                              @"fromNaturalX": @(fc.naturalX), @"fromNaturalY": @(fc.naturalY),
                              @"toNaturalX": @(tc2.naturalX), @"toNaturalY": @(tc2.naturalY)};
        out[@"before"] = @{@"touchesBegan": @(bBegan), @"touchesMoved": @(bMoved), @"touchesEnded": @(bEnded),
                           @"touchesCancelled": @(bCancelled), @"taps": @(bTaps)};
        out[@"after"] = @{@"touchesBegan": @(aBegan), @"touchesMoved": @(aMoved), @"touchesEnded": @(aEnded),
                          @"touchesCancelled": @(aCancelled), @"taps": @(aTaps)};
        out[@"beganDelta"] = @(aBegan - bBegan);
        out[@"movedDelta"] = @(aMoved - bMoved);
        out[@"endedDelta"] = @(aEnded - bEnded);
        out[@"cancelledDelta"] = @(aCancelled - bCancelled);
        out[@"tapsDelta"] = @(aTaps - bTaps);
        out[@"deliveredToTestView"] = @(aBegan > bBegan ? YES : NO);
        out[@"deliveredMoved"] = @(aMoved > bMoved ? YES : NO);
        out[@"deliveredEnded"] = @(aEnded > bEnded ? YES : NO);
        out[@"matchedEndPoint"] = @(matchedEnd ? YES : NO);
        out[@"testView"] = tv;
        out[@"downOk"] = @(downOk ? YES : NO);
        out[@"upOk"] = @(upOk ? YES : NO);
        out[@"cleanup"] = cleanup ?: @{};
        out[@"cleanupOk"] = @(cleanupOk ? YES : NO);
        out[@"cleanupError"] = cleanupError ?: @"";
        out[@"released"] = @(released ? YES : NO);
        out[@"residualRisk"] = @(residualRisk ? YES : NO);
        out[@"error"] = allOk ? @"" : (primaryError.length ? primaryError : @"drag failed");
        out[@"logTag"] = @"[touchinject]";
        return out;
    } @catch (id e) {
        NSString *msg = [NSString stringWithFormat:@"touchinject_test_drag exception: %@", e];
        ti_set_last_error(msg);
        return ti_error_result(msg, nil);
    }
}

// ---------------- constructor ----------------
static void ti_reset_runtime(void) {
    // Called from the constructor (tweak queue, bridge ready). Old SpringBoard proxies are retired first.
    if (gTestWin || gTestView || gTestLabel) ti_test_window_retire();
    gLastError = nil; gLastAction = nil; gLastCoords = nil; gLastGoodApi = TI_API_AUTO;
    gInitCleanup = nil;
    gSenderIdOverride = 0;
    gSyntheticHandIndex = 99;
    gSyntheticHandIdentity = 0x100;
    gSyntheticIncludeActive = 1;
    memset(&gDispatchDiag, 0, sizeof gDispatchDiag);
    for (int i = 0; i < TI_API_COUNT; i++) { gApiSends[i] = 0; gApiFails[i] = 0; gApiLastAt[i] = 0; }
    gOrientNotifStarted = NO; gHaveRotation = NO; gLastOrientPoll = 0; gDetectedRotation = 0; gRotationSource = @"none";
    gDetectRawDevice = gDetectRawUI = gDetectRawScene = gDetectRawActive = gDetectRawFBS = 0;
    if (gSBCache) [gSBCache removeAllObjects];
    gSBCacheSBpid = 0; gSBHandleIOKit = 0; gSBHandleDefault = 0;
    gSBClient = 0; gSBClientPid = 0; gSenderId = 0; gSenderIdSource = nil; gSenderIdPid = 0;
    gProbeResult = nil; gProbeSBpid = 0;
    for (int i = 0; i < TI_API_COUNT; i++) gApiAvailable[i] = NO;
    pthread_mutex_lock(&gLock);
    memset(&gState, 0, sizeof gState);
    ti_physical_init(&gPhysTrack);
    atomic_store(&gPhysActive, 0);
    atomic_store(&gPhysCount, 0);
    atomic_store(&gPhysSeq, 0);
    int keepMonitor = gPhysMon.running;
    int keepAttempted = gPhysMon.attempted;
    int keepStarted = gPhysMon.started;
    int keepAvailable = gPhysMon.available;
    void *keepClient = gPhysMon.client;
    memset(&gPhysMon, 0, sizeof gPhysMon);
    memset(&gPhysPoll, 0, sizeof gPhysPoll);
    if (keepMonitor) {
        gPhysMon.attempted = keepAttempted; gPhysMon.started = keepStarted;
        gPhysMon.available = keepAvailable; gPhysMon.running = 1; gPhysMon.client = keepClient;
    }
    gEnqFnGetType = 0; gEnqFnCreateData = 0; gEnqFnDataLen = 0; gEnqFnDataPtr = 0; gEnqFnMemcpy = 0; gEnqFnRelease = 0;
    gEnqOrigFn = NULL;
    pthread_mutex_unlock(&gLock);
}

__attribute__((constructor)) static void touchinject_ctor(void) {
    @try {
        gInstalled = YES;
        // Do not reset gState before retiring old window proxies: ti_reset_runtime calls ti_test_window_retire
        // first, which touches gState under gLock; safe.
        ti_reset_runtime();
        rl_log(@"[touchinject] TouchInject tweak loaded (tweak=TouchInject prefix=[touchinject] defaultSpace=upright defaultApi=auto g_rl_ready=%d)",
              g_rl_ready);
        dispatch_async(rl_tweak_queue(), ^{
            @try {
                if (!gInstalled) return;
                ti_sb_cache_check();
                NSDictionary *probe = ti_probe_capabilities(YES);
                NSArray *avail = probe[@"availableApis"] ?: @[];
                NSDictionary *cleanup = nil;
                if (g_rl_ready && g_inj_ready) {
                    // Release any synthetic finger left down by an earlier session/crash (e.g. the removed
                    // bks_send crash) before anything else can be injected in this SpringBoard.
                    cleanup = touchinject_cancel_all(nil);
                    // Do not let the init clean-up pollute the user-visible injection counters.
                    pthread_mutex_lock(&gLock);
                    gState.taps = 0; gState.downs = 0; gState.moves = 0; gState.ups = 0;
                    gState.cancels = 0; gState.sends = 0; gState.failures = 0;
                    gState.lastValid = 0;
                    pthread_mutex_unlock(&gLock);
                    for (int i = 0; i < TI_API_COUNT; i++) { gApiSends[i] = 0; gApiFails[i] = 0; gApiLastAt[i] = 0; }
                    gLastGoodApi = TI_API_AUTO; gLastError = nil; gLastAction = nil; gLastCoords = nil;
                }
                NSMutableDictionary *ic = cleanup ? [cleanup mutableCopy] : [NSMutableDictionary dictionary];
                ic[@"done"] = @(cleanup ? YES : NO);
                ic[@"at"] = @([[NSDate date] timeIntervalSince1970]);
                if (!cleanup) ic[@"error"] = @"skipped: bridge not ready";
                gInitCleanup = [ic copy];
                rl_log(@"[touchinject] ready: availableApis=%@ installed=%d injected=%d initCleanup done=%d ok=%@ sent=%@ errors=%@",
                      [avail componentsJoinedByString:@","], gInstalled ? 1 : 0, (g_rl_ready && g_inj_ready) ? 1 : 0,
                      (cleanup ? 1 : 0), ic[@"ok"] ?: @NO, ic[@"sent"] ?: @0, ic[@"errors"] ?: @0);
            } @catch (id e) {
                gLastError = [NSString stringWithFormat:@"init: %@", e];
                rl_log(@"[touchinject] initial probe exception: %@", e);
            }
        });
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"ctor: %@", e];
        rl_log(@"[touchinject] constructor exception: %@", e);
    }
}
