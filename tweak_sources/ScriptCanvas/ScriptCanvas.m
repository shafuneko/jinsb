// ScriptCanvas.m - generic SpringBoard canvas overlay for JavaScript scripts (see jinsb/ScriptCanvas.h).
//
// A self-authored jinsb tweak source (compiled with tools/add_tweak.sh tweak_sources/ScriptCanvas ScriptCanvas):
// the code runs in this app, its views/window live in SpringBoard through the RLTweak/Bridge proxies. The
// overlay is a transparent, touch-through WKWebView + HTML canvas in SpringBoard's AXUIPassiveWindow (or
// ScriptCanvasWindow with forced remote hitTest nil), full-screen, with the scroll view's automatic safe-area
// inset disabled so the page origin is the window origin. Scripts push generic scenes (rect / corners / line /
// poly / circle / text) in logical screen points plus a rotation; the built-in renderer (ScriptCanvasHtml.m)
// applies the rotation transform and redraws on requestAnimationFrame. Scripts can also load their own HTML
// renderer and evaluate JS in it. Orientation follows SpringBoard's activeInterfaceOrientation (the foreground
// app's real interface orientation), then UIDevice, FBSOrientationObserver, the window scene and the last known
// value. Both UIDeviceOrientation and UIInterfaceOrientation use the same numbers here: 1 portrait -> 0,
// 2 upside down -> 180, 3 (home button right) -> 90, 4 (home button left) -> 270.
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <stdio.h>
#import <string.h>
#import "ScriptCanvas.h"

extern int g_rl_ready;
extern int g_inj_ready;
extern dispatch_queue_t rl_tweak_queue(void);
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_fn(const char *name);
extern uint64_t rl_sel(const char *name);
extern NSString *rl_string(uint64_t remoteString);
extern uint64_t rl_class(const char *name);
extern uint64_t rl_cstr(const char *s);
extern uint64_t rl_m(uint64_t object, const char *selector, int nargs, ...);
extern int rl_raw(uint64_t signed_fn, const void *frame, uint32_t framelen, void *ret, int retain_x0);
extern uint64_t pump_fn(const char *name);
extern void *rl_scratch(size_t n, uint64_t *target_address);
@class RLProxy;
@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);
extern NSString *script_canvas_html(void);

@interface WKWebViewConfiguration : NSObject
+ (instancetype)alloc;
- (instancetype)init;
@end
@interface WKWebView : UIView
+ (instancetype)alloc;
- (instancetype)initWithFrame:(CGRect)frame configuration:(WKWebViewConfiguration *)configuration;
- (void)loadHTMLString:(NSString *)string baseURL:(NSURL *)baseURL;
- (void)evaluateJavaScript:(NSString *)javaScriptString completionHandler:(void (^ _Nullable)(id _Nullable result, NSError * _Nullable error))completionHandler;
@property (nonatomic, readonly, copy) NSString *title;
@property (nonatomic, readonly, strong) UIScrollView *scrollView;
@end

// SpringBoard's private method (the same source MilkyWay/Atria use) and the FrontBoardServices observer.
// Both return a UIInterfaceOrientation value (1..4).
@interface UIApplication (ScriptCanvasActiveOrientation)
- (NSInteger)activeInterfaceOrientation;
@end
@interface FBSOrientationObserver : NSObject
- (NSInteger)activeInterfaceOrientation;
@end

@interface ScriptCanvasWindow : UIWindow
@end
@implementation ScriptCanvasWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

@interface ScriptCanvasRootView : UIView
@end
@implementation ScriptCanvasRootView
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

#define SC_MAX_JS_BYTES 65536u
#define SC_MAX_EWMA_MS 80.0            // drop only when evaluateJavaScript is genuinely slow (normal ~0.5 ms)
#define SC_EWMA_ALPHA 0.2
#define SC_PROBE_INTERVAL_S 0.75       // while congested, still let one probe through at this interval
#define SC_DROP_DECAY 0.5              // decay the EWMA on each dropped call so backpressure can never latch

static ScriptCanvasWindow *gWin;
static ScriptCanvasRootView *gRoot;
static CGRect gBounds;
static BOOL gWinIsPassive;
static BOOL gWinForcedHitTestNil;
static NSString *gWinRemoteClass;
static uint64_t gWinHitTestIMP, gUIWindowHitTestIMP;
static BOOL gWinHasIgnoresHitTestIvar;
static BOOL gWinRemoteHitTestNil;
static NSString *gWinHitTestTarget;
static WKWebView *gWebView;
static uint64_t gWebViewRemote;
static BOOL gShown;
static BOOL gTitleSeen;
static NSString *gTitleLast;
static NSString *gCustomHTML;
static NSString *gOwner;
static NSString *gLastError;
static double gStartTime, gLastTitleChange, gSendEwmaMs, gLastSendMs, gLastSendAt, gLastDropAt;
static unsigned long gPushes, gDropped, gProbeSends, gBackpressureDrops;
static BOOL gBackpressured;
static NSString *gLastDropReason;
static long gLastBytes;
static double gFps, gDrawMs, gViewW, gViewH, gDpr, gOffTop, gOffLeft, gVH;
static int gOpsCount, gRenderRot;
static int gLastRotation, gRotationSource;
static BOOL gHaveRotation, gOrientNotifStarted;
static int gDevOrientRaw, gStatusBarOrientRaw, gSceneOrientRaw, gActiveOrientRaw, gFbsOrientRaw;
static double gLastOrientPoll;
static BOOL gTitleReady;
static int gDeviceMaxFps = 60;
static float gPrefFpsMin, gPrefFpsMax, gPrefFpsPreferred;
static BOOL gPrefFpsApplied;
static char gPrefFpsSelector[64];
static NSMutableArray<NSString *> *gFrameRateSetCandidate, *gHighRefreshSetCandidate;
static double gTargetFps, gDrawFps;

static void sc_error(NSString *message) {
    gLastError = [message copy];
    if (message.length) rl_log(@"[scriptcanvas] error: %@", message);
}

// ProMotion / 120 Hz: the device's maximum refresh rate (UIScreen.maximumFramesPerSecond) drives the
// preferredFrameRateRange applied to the overlay window and WKWebView (iOS 15+). The scene's targetFps is
// enforced in the renderer JS (draw throttle) and reported back through document.title (tfps/dfps).
static int sc_device_max_fps(void) {
    int value = 60;
    @try { NSInteger m = [UIScreen mainScreen].maximumFramesPerSecond; if (m > 0) value = (int)m; } @catch (id e) {}
    return value > 0 ? value : 60;
}
// Send setPreferredFrameRateRange: (or the private spelling) to a SpringBoard view with the CAFrameRateRange HFA
// (3 floats in v0/v1/v2 = q0/q1/q2 of the call frame). The remote proxy path only handles plain register/integer
// arguments well, so the message is issued directly through the pump's register frame.
static BOOL sc_remote_set_frame_rate(id view, const char *selectorName, float lo, float hi, float preferred) {
    RLProxy *p = rl_as_proxy(view);
    uint64_t r = p ? p.remote : 0;
    if (!r || !selectorName) return NO;
    if (!(rl_m(r, "respondsToSelector:", 1, rl_sel(selectorName)) & 1)) return NO;
    uint8_t frame[0xE0], ret[0xE0];
    memset(frame, 0, sizeof frame); memset(ret, 0, sizeof ret);
    ((uint64_t *)frame)[0] = r; ((uint64_t *)frame)[1] = rl_sel(selectorName);
    memcpy(frame + 0x50, &lo, sizeof(float));
    memcpy(frame + 0x50 + 16, &hi, sizeof(float));
    memcpy(frame + 0x50 + 32, &preferred, sizeof(float));
    return rl_raw(pump_fn("objc_msgSend"), frame, (uint32_t)sizeof frame, ret, 0) == 0;
}
static void sc_probe_methods(const char *className, const char *const *needles, int nneedles) {
    uint64_t cls = rl_c("objc_getClass", 1, rl_cstr(className));
    if (!cls) return;
    uint64_t tPtr = 0; unsigned int *cp = rl_scratch(sizeof(unsigned int), &tPtr);
    if (!cp) return;
    *cp = 0;
    uint64_t list = rl_c("class_copyMethodList", 2, cls, tPtr);
    unsigned int n = *cp;
    if (list && n > 0) {
        if (n > 600) n = 600;
        uint64_t t2 = 0; uint64_t *sels = rl_scratch((size_t)n * 8, &t2);
        if (sels) {
            rl_c("memcpy", 3, t2, list, (uint64_t)n * 8);
            NSMutableArray *hits = [NSMutableArray array];
            for (unsigned i = 0; i < n && hits.count < 16; i++) {
                NSString *name = rl_string(rl_c("sel_getName", 1, sels[i]));
                if (!name.length) continue;
                NSString *low = name.lowercaseString;
                for (int k = 0; k < nneedles; k++) {
                    NSString *needle = [NSString stringWithUTF8String:needles[k]];
                    if (needle.length && [low containsString:needle]) {
                        NSString *types = nil;
                        if (rl_c("class_getInstanceMethod", 2, cls, rl_sel(name.UTF8String))) {
                            types = rl_string(rl_c("method_getTypeEncoding", 1, rl_c("class_getInstanceMethod", 2, cls, rl_sel(name.UTF8String))));
                        }
                        [hits addObject:types.length ? [NSString stringWithFormat:@"%@(%@)", name, types] : name];
                        if ([name hasPrefix:@"set"]) {
                            if ([low containsString:@"framerat"] && types.length && [types rangeOfString:@"fff"].location != NSNotFound) {
                                if (!gFrameRateSetCandidate) gFrameRateSetCandidate = [NSMutableArray arrayWithObjects:@"setPreferredFrameRateRange:", @"_setPreferredFrameRateRange:", nil];
                                if (![gFrameRateSetCandidate containsObject:name] && gFrameRateSetCandidate.count < 12) [gFrameRateSetCandidate addObject:name];
                            } else if (([low containsString:@"highrefresh"] || [low containsString:@"framerat"]) &&
                                       ([types hasSuffix:@"B16"] || [types containsString:@":8B"])) {
                                if (!gHighRefreshSetCandidate) gHighRefreshSetCandidate = [NSMutableArray array];
                                if (![gHighRefreshSetCandidate containsObject:name] && gHighRefreshSetCandidate.count < 8) [gHighRefreshSetCandidate addObject:name];
                            }
                        }
                        break;
                    }
                }
            }
            if (hits.count) rl_log(@"[scriptcanvas] frame-rate SPI probe %s: %@", className, [hits componentsJoinedByString:@", "]);
        }
    }
    if (list) rl_c("free", 1, list);
}
static void sc_probe_frame_rate_api(void) {
    static int done;
    if (done) return;
    done = 1;
    static const char *const needles[] = { "framerat", "refreshrate", "highrefresh", "preferredframe", "framespersec" };
    const char *classes[] = { "UIView", "UIScrollView", "WKWebView", "CALayer", "UIWindow", "UIScreen", "UIWindowScene", "UIScene", "WKContentView", "WKPreferences", "WKWebViewConfiguration", "CADisplayLink" };
    for (int i = 0; i < (int)(sizeof classes / sizeof classes[0]); i++) sc_probe_methods(classes[i], needles, 5);
}
static BOOL sc_apply_frame_rate_range(id view) {
    if (!view) return NO;
    const int maxFps = sc_device_max_fps();
    gDeviceMaxFps = maxFps;
    const float lo = maxFps > 60 ? 60.0f : (float)maxFps;
    const float hi = (float)maxFps;
    const float preferred = hi;
    @try {
        if (!gFrameRateSetCandidate) gFrameRateSetCandidate = [NSMutableArray arrayWithObjects:@"setPreferredFrameRateRange:", @"_setPreferredFrameRateRange:", nil];
        for (NSString *name in [gFrameRateSetCandidate copy]) {
            if (sc_remote_set_frame_rate(view, name.UTF8String, lo, hi, preferred)) {
                gPrefFpsMin = lo; gPrefFpsMax = hi; gPrefFpsPreferred = preferred; gPrefFpsApplied = YES;
                strlcpy(gPrefFpsSelector, name.UTF8String, sizeof gPrefFpsSelector);
                return YES;
            }
        }
        RLProxy *p = rl_as_proxy(view);
        uint64_t r = p ? p.remote : 0;
        if (r && gHighRefreshSetCandidate.count) {
            for (NSString *name in [gHighRefreshSetCandidate copy]) {
                if (!(rl_m(r, "respondsToSelector:", 1, rl_sel(name.UTF8String)) & 1)) continue;
                rl_m(r, name.UTF8String, 1, 1ull);
                gPrefFpsMin = lo; gPrefFpsMax = hi; gPrefFpsPreferred = preferred; gPrefFpsApplied = YES;
                strlcpy(gPrefFpsSelector, name.UTF8String, sizeof gPrefFpsSelector);
                rl_log(@"[scriptcanvas] frame-rate bool setter %s applied to view", name.UTF8String);
                return YES;
            }
        }
    } @catch (id e) {}
    return NO;
}
static void sc_apply_frame_rate_preferences(id webView) {
    if (!gHighRefreshSetCandidate.count) return;
    RLProxy *p = rl_as_proxy(webView);
    uint64_t wv = p ? p.remote : 0;
    if (!wv) return;
    @try {
        uint64_t cfg = rl_m(wv, "configuration", 0);
        uint64_t prefs = cfg ? rl_m(cfg, "preferences", 0) : 0;
        uint64_t targets[2] = { cfg, prefs };
        const char *labels[2] = { "configuration", "preferences" };
        for (int t = 0; t < 2; t++) {
            if (!targets[t]) continue;
            for (NSString *name in [gHighRefreshSetCandidate copy]) {
                if (!(rl_m(targets[t], "respondsToSelector:", 1, rl_sel(name.UTF8String)) & 1)) continue;
                rl_m(targets[t], name.UTF8String, 1, 1ull);
                float lo = gDeviceMaxFps > 60 ? 60.0f : (float)gDeviceMaxFps;
                gPrefFpsMin = lo; gPrefFpsMax = (float)gDeviceMaxFps; gPrefFpsPreferred = (float)gDeviceMaxFps;
                gPrefFpsApplied = YES;
                if (!gPrefFpsSelector[0]) strlcpy(gPrefFpsSelector, name.UTF8String, sizeof gPrefFpsSelector);
                rl_log(@"[scriptcanvas] frame-rate bool setter %s applied to WKWebView %s", name.UTF8String, labels[t]);
            }
        }
    } @catch (id e) {}
}
static NSString *sc_frame_rate_responders(NSArray *views, NSArray<NSString *> *names) {
    NSMutableArray *out = [NSMutableArray array];
    NSUInteger n = MIN(views.count, names.count);
    for (NSUInteger i = 0; i < n; i++) {
        id view = views[i];
        RLProxy *p = (view && view != NSNull.null) ? rl_as_proxy(view) : nil;
        uint64_t r = p ? p.remote : 0;
        BOOL pub = NO, priv = NO;
        if (r) {
            @try {
                pub = (rl_m(r, "respondsToSelector:", 1, rl_sel("setPreferredFrameRateRange:")) & 1) != 0;
                priv = (rl_m(r, "respondsToSelector:", 1, rl_sel("_setPreferredFrameRateRange:")) & 1) != 0;
            } @catch (id e) {}
        }
        [out addObject:[NSString stringWithFormat:@"%@=%d/%d", names[i], pub ? 1 : 0, priv ? 1 : 0]];
    }
    return [out componentsJoinedByString:@", "];
}

// Backpressure state is reset whenever the WebView/page is replaced or the overlay is hidden/shown, so an
// EWMA measured on an old WebContent process can never hold back a fresh one. counters=YES also clears the
// cumulative push/drop statistics (hide/show/reset start from a clean slate).
static void sc_reset_backpressure(BOOL counters) {
    gSendEwmaMs = 0;
    gLastSendMs = 0;
    gLastSendAt = 0;
    gLastDropAt = 0;
    gBackpressured = NO;
    gLastDropReason = nil;
    if (counters) {
        gPushes = 0;
        gDropped = 0;
        gProbeSends = 0;
        gBackpressureDrops = 0;
        gLastBytes = 0;
    }
}

static UIWindowScene *sc_active_scene(void) {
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

static void sc_disable_interaction_recursive(id view, int depth) {
    if (!view || depth > 32) return;
    @try { [(UIView *)view setUserInteractionEnabled:NO]; } @catch (id e) {}
    NSArray *subs = nil;
    @try { subs = [(UIView *)view subviews]; } @catch (id e) {}
    for (id sub in subs) sc_disable_interaction_recursive(sub, depth + 1);
}

static BOOL sc_force_remote_hit_test_nil(id window) {
    RLProxy *wp = rl_as_proxy(window);
    uint64_t remote = wp ? wp.remote : 0;
    if (!remote) return NO;
    uint64_t rcls = rl_c("object_getClass", 1, remote);
    uint64_t zeroImp = rl_fn("sched_yield");
    if (!rcls || !zeroImp) return NO;
    uint64_t hitSel = rl_sel("hitTest:withEvent:");
    uint64_t insideSel = rl_sel("pointInside:withEvent:");
    uint64_t hitTypes = rl_cstr("@40@0:8{CGPoint=dd}16@32");
    uint64_t oldHit = rl_c("class_replaceMethod", 4, rcls, hitSel, zeroImp, hitTypes);
    uint64_t insideTypes = rl_cstr("B40@0:8{CGPoint=dd}16@32");
    uint64_t oldInside = rl_c("class_replaceMethod", 4, rcls, insideSel, zeroImp, insideTypes);
    rl_log(@"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)",
          (unsigned long long)rcls, (unsigned long long)oldHit, (unsigned long long)oldInside);
    return YES;
}

static BOOL sc_probe_remote_hit_test(id window, NSString **targetOut) {
    RLProxy *wp = rl_as_proxy(window);
    uint64_t remote = wp ? wp.remote : 0;
    if (!remote) { if (targetOut) *targetOut = @"no-remote"; return YES; }
    id plain = rl_plain_proxy(remote);
    UIView *hit = nil;
    @try {
        double mx = gBounds.size.width > 1.0 ? CGRectGetMidX(gBounds) : 201.0;
        double my = gBounds.size.height > 1.0 ? CGRectGetMidY(gBounds) : 437.0;
        hit = (UIView *)[(id)plain hitTest:CGPointMake(mx, my) withEvent:nil];
    } @catch (id e) {
        if (targetOut) *targetOut = [NSString stringWithFormat:@"probe-exception: %@", e];
        return YES;
    }
    if (!hit) { if (targetOut) *targetOut = @"nil"; return YES; }
    const char *cn = rl_object_getClassName(hit);
    if (targetOut) *targetOut = [NSString stringWithFormat:@"%s", cn ?: "?"];
    return NO;
}

static void sc_update_passthrough_report(id window) {
    gWinRemoteClass = nil;
    gWinHitTestIMP = gUIWindowHitTestIMP = 0;
    gWinHasIgnoresHitTestIvar = NO;
    RLProxy *wp = rl_as_proxy(window);
    uint64_t remote = wp ? wp.remote : 0;
    if (remote) {
        uint64_t rcls = rl_c("object_getClass", 1, remote);
        if (rcls) {
            gWinRemoteClass = rl_string(rl_c("class_getName", 1, rcls));
            uint64_t sel = rl_sel("hitTest:withEvent:");
            uint64_t m = rl_c("class_getInstanceMethod", 2, rcls, sel);
            gWinHitTestIMP = m ? rl_c("method_getImplementation", 1, m) : 0;
            uint64_t ui = rl_class("UIWindow");
            uint64_t um = ui ? rl_c("class_getInstanceMethod", 2, ui, sel) : 0;
            gUIWindowHitTestIMP = um ? rl_c("method_getImplementation", 1, um) : 0;
            gWinHasIgnoresHitTestIvar = rl_c("class_getInstanceVariable", 2, rcls, rl_cstr("_ignoresHitTest")) != 0;
        }
    }
    NSString *target = @"?";
    gWinRemoteHitTestNil = sc_probe_remote_hit_test(window, &target);
    gWinHitTestTarget = target ?: @"?";
    rl_log(@"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@",
          gWinRemoteClass ?: @"?", gWinIsPassive, gWinForcedHitTestNil, gWinRemoteHitTestNil, gWinHitTestTarget);
}

static void sc_reinforce_passthrough(void) {
    if (!gWin || !gRoot) return;
    @try { gWin.userInteractionEnabled = NO; } @catch (id e) {}
    @try { gRoot.userInteractionEnabled = NO; } @catch (id e) {}
    if (gWebView) {
        @try { gWebView.userInteractionEnabled = NO; } @catch (id e) {}
        @try {
            UIScrollView *sv = gWebView.scrollView;
            if (sv) {
                sv.scrollEnabled = NO;
                sv.userInteractionEnabled = NO;
                sv.panGestureRecognizer.enabled = NO;
            }
        } @catch (id e) {}
    }
    sc_disable_interaction_recursive(gRoot, 0);
}

static BOOL sc_ensure_window(void) {
    if (gWin && gRoot) return YES;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        sc_error(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return NO;
    }
    @try {
        UIWindowScene *scene = sc_active_scene();
        UIWindow *window = nil;
        gWinIsPassive = NO;
        gWinForcedHitTestNil = NO;
        Class passiveClass = NSClassFromString(@"AXUIPassiveWindow");
        if (passiveClass) {
            @try {
                id w = [(id)passiveClass alloc];
                if (scene) w = [(id)w initWithWindowScene:scene];
                else w = [(id)w initWithFrame:[UIScreen mainScreen].bounds];
                if (w) { window = (UIWindow *)w; gWinIsPassive = YES; }
            } @catch (id e) {
                rl_log(@"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow", e);
            }
        }
        if (!window) {
            ScriptCanvasWindow *w = nil;
            if (scene) w = [[ScriptCanvasWindow alloc] initWithWindowScene:scene];
            if (!w) w = [[ScriptCanvasWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
            window = w;
        }
        if (!window) { sc_error(@"overlay window could not be created"); return NO; }
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + 5;
        window.userInteractionEnabled = NO;
        window.hidden = YES;
        if (!gWinIsPassive) gWinForcedHitTestNil = sc_force_remote_hit_test_nil(window);
        ScriptCanvasRootView *root = [[ScriptCanvasRootView alloc] initWithFrame:window.bounds];
        if (!root) { sc_error(@"overlay root view could not be created"); return NO; }
        root.backgroundColor = [UIColor clearColor];
        root.opaque = NO;
        root.userInteractionEnabled = NO;
        root.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [window addSubview:root];
        gWin = (ScriptCanvasWindow *)window;
        gRoot = root;
        gBounds = window.bounds;
        sc_apply_frame_rate_range(window);
        sc_apply_frame_rate_range(root);
        sc_disable_interaction_recursive(root, 0);
        sc_update_passthrough_report(window);
        return YES;
    } @catch (id e) {
        sc_error([NSString stringWithFormat:@"overlay window: %@", e]);
        return NO;
    }
}

// ---------------- orientation ----------------
// Apple UIKit/UIOrientation.h: both UIDeviceOrientation and UIInterfaceOrientation use the same numbers for the
// orientations we draw for: 1 portrait -> 0, 2 upside down -> 180, 3 (home button right) -> 90 clockwise in the
// portrait buffer, 4 (home button left) -> 270. Unknown(0), FaceUp(5) and FaceDown(6) map to -1.
static int sc_map_device_orientation(int dev) {
    switch (dev) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;      // UIDeviceOrientationLandscapeLeft: home button right (measured)
        case 4: return 270;     // UIDeviceOrientationLandscapeRight: home button left
        default: return -1;
    }
}
static int sc_map_ui_orientation(int ui) {
    switch (ui) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;      // UIInterfaceOrientationLandscapeRight == UIDeviceOrientationLandscapeLeft: home button right
        case 4: return 270;     // UIInterfaceOrientationLandscapeLeft == UIDeviceOrientationLandscapeRight: home button left
        default: return -1;
    }
}
static int sc_detect_rotation(double now) {
    if (now - gLastOrientPoll >= 0.25) {
        gLastOrientPoll = now;
        if (!gOrientNotifStarted) {
            gOrientNotifStarted = YES;
            // Without this -[UIDevice orientation] is documented to stay Unknown(0). Nestable.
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
        @try { UIWindowScene *sc = sc_active_scene(); if (sc) scene = (int)sc.interfaceOrientation; } @catch (id e) { scene = 0; }
        gDevOrientRaw = dev;
        gStatusBarOrientRaw = sb;
        gSceneOrientRaw = scene;
        gActiveOrientRaw = active;
        gFbsOrientRaw = fbs;
        // 1. SpringBoard's activeInterfaceOrientation: what the foreground app really shows (also correct when
        //    the phone lies flat, where UIDevice reports FaceUp/FaceDown).
        int r = sc_map_ui_orientation(active), src = 1;
        // 2. Physical device orientation (1..4 only; 0/5/6 fall through).
        if (r < 0) { r = sc_map_device_orientation(dev); src = 3; }
        // 3. FrontBoardServices observer (UIInterfaceOrientation).
        if (r < 0) { r = sc_map_ui_orientation(fbs); src = 2; }
        // 4. Active window scene's interfaceOrientation (may lag / stay portrait on SpringBoard).
        if (r < 0) { r = sc_map_ui_orientation(scene); src = 4; }
        // 5. Keep the last known rotation. statusBarOrientation is deliberately NOT used: in SpringBoard it is
        //    SpringBoard's own portrait-sized status bar and can stay 1 while a landscape game is foreground.
        if (r < 0 && gHaveRotation) { r = gLastRotation; src = 5; }
        if (r < 0) { r = 0; src = 0; }
        gLastRotation = r;
        gRotationSource = src;
        gHaveRotation = YES;
    }
    return gLastRotation;
}
static NSString *sc_rotation_source(void) {
    switch (gRotationSource) {
        case 1: return @"active";
        case 2: return @"fbs";
        case 3: return @"device";
        case 4: return @"scene";
        case 5: return @"last";
        default: return @"none";
    }
}
static void sc_window_size(double *w, double *h) {
    if (gWin && gBounds.size.width > 1.0 && gBounds.size.height > 1.0) { if (w) *w = gBounds.size.width; if (h) *h = gBounds.size.height; return; }
    CGRect b = CGRectMake(0, 0, 402, 874);
    @try { b = [UIScreen mainScreen].bounds; } @catch (id e) {}
    if (w) *w = b.size.width > 1.0 ? b.size.width : 402.0;
    if (h) *h = b.size.height > 1.0 ? b.size.height : 874.0;
}

// ---------------- canvas ----------------
static void sc_poll_title(void) {
    if (!gWebView) return;
    NSString *t = nil;
    @try { t = gWebView.title; } @catch (id e) { return; }
    if (![t isKindOfClass:NSString.class] || !t.length) return;
    if (!gTitleSeen) {
        gTitleSeen = YES;
        rl_log(@"[scriptcanvas] WebContent ready (title=%@)", t);
    }
    if (gTitleLast && [t isEqualToString:gTitleLast]) return;
    gTitleLast = [t copy];
    gLastTitleChange = CACurrentMediaTime();
    for (NSString *part in [t componentsSeparatedByString:@";"]) {
        NSArray<NSString *> *kv = [part componentsSeparatedByString:@"="];
        if (kv.count < 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        NSString *val = kv[1];
        if ([k isEqualToString:@"rdy"]) gTitleReady = [val integerValue] != 0;
        else if ([k isEqualToString:@"fps"]) gFps = [val doubleValue];
        else if ([k isEqualToString:@"dfps"]) gDrawFps = [val doubleValue];
        else if ([k isEqualToString:@"tfps"]) gTargetFps = [val doubleValue];
        else if ([k isEqualToString:@"draw"]) gDrawMs = [val doubleValue];
        else if ([k isEqualToString:@"ops"]) gOpsCount = [val intValue];
        else if ([k isEqualToString:@"rot"]) gRenderRot = [val intValue];
        else if ([k isEqualToString:@"vw"]) gViewW = [val doubleValue];
        else if ([k isEqualToString:@"vh"]) gViewH = [val doubleValue];
        else if ([k isEqualToString:@"dpr"]) gDpr = [val doubleValue];
        else if ([k isEqualToString:@"vvo"]) {
            NSArray<NSString *> *o = [val componentsSeparatedByString:@","];
            if (o.count >= 2) { gOffTop = [o[0] doubleValue]; gOffLeft = [o[1] doubleValue]; }
        } else if ([k isEqualToString:@"vvh"]) gVH = [val doubleValue];
    }
}

static void sc_teardown_webview(void) {
    @try { if (gWebView) [gWebView removeFromSuperview]; } @catch (id e) {}
    gWebView = nil;
    gWebViewRemote = 0;
    gTitleSeen = NO;
    gTitleLast = nil;
    gTitleReady = NO;
    gLastTitleChange = 0;
    sc_reset_backpressure(NO);
}

static BOOL sc_setup_webview(NSString **error) {
    if (g_rl_ready == 0 || g_inj_ready == 0) { if (error) *error = @"not injected"; return NO; }
    @try {
        Class wk = NSClassFromString(@"WKWebView");
        Class cfgCls = NSClassFromString(@"WKWebViewConfiguration");
        if (!wk || !cfgCls) {
            uint64_t h = rl_c("dlopen", 2, rl_cstr("/System/Library/Frameworks/WebKit.framework/WebKit"), 1ull);
            wk = NSClassFromString(@"WKWebView");
            cfgCls = NSClassFromString(@"WKWebViewConfiguration");
            rl_log(@"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s",
                  (unsigned long long)h, wk ? "yes" : "no", cfgCls ? "yes" : "no");
        }
        if (!wk || !cfgCls) { if (error) *error = @"WKWebView is not available in SpringBoard (WebKit could not be loaded)"; return NO; }
        id cfgAlloc = [(id)cfgCls alloc];
        WKWebViewConfiguration *cfg = [(WKWebViewConfiguration *)cfgAlloc init];
        if (!cfg) { if (error) *error = @"WKWebViewConfiguration could not be created"; return NO; }
        id wvAlloc = [(id)wk alloc];
        WKWebView *wv = [(WKWebView *)wvAlloc initWithFrame:gBounds configuration:cfg];
        if (!wv) { if (error) *error = @"WKWebView -initWithFrame:configuration: returned nil"; return NO; }
        wv.frame = gBounds;
        wv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        wv.opaque = NO;
        wv.backgroundColor = [UIColor clearColor];
        wv.userInteractionEnabled = NO;
        @try {
            UIScrollView *sv = wv.scrollView;
            if (sv) {
                sv.backgroundColor = [UIColor clearColor];
                sv.opaque = NO;
                sv.scrollEnabled = NO;
                sv.userInteractionEnabled = NO;
                sv.panGestureRecognizer.enabled = NO;
                sv.bounces = NO;
                sv.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
                sv.contentInset = UIEdgeInsetsZero;
                sv.scrollIndicatorInsets = UIEdgeInsetsZero;
                sv.insetsLayoutMarginsFromSafeArea = NO;
            }
        } @catch (id e) { rl_log(@"[scriptcanvas] scrollView setup: %@", e); }
        [gRoot addSubview:wv];
        gWebView = wv;
        gDeviceMaxFps = sc_device_max_fps();
        sc_probe_frame_rate_api();
        sc_apply_frame_rate_range(gWin);
        sc_apply_frame_rate_range(gRoot);
        sc_apply_frame_rate_range(wv);
        @try { sc_apply_frame_rate_range(wv.scrollView); } @catch (id e) {}
        @try { sc_apply_frame_rate_range(wv.layer); } @catch (id e) {}
        @try { sc_apply_frame_rate_range(gWin.layer); } @catch (id e) {}
        @try { sc_apply_frame_rate_range([UIScreen mainScreen]); } @catch (id e) {}
        @try { sc_apply_frame_rate_range(gWin.windowScene); } @catch (id e) {}
        sc_apply_frame_rate_preferences(wv);
        NSMutableArray *frViews = [NSMutableArray array];
        for (id v in @[gWin ?: NSNull.null, gRoot ?: NSNull.null, wv ?: NSNull.null]) [frViews addObject:v];
        @try { [frViews addObject:wv.scrollView ?: NSNull.null]; } @catch (id e) { [frViews addObject:NSNull.null]; }
        @try { [frViews addObject:wv.layer ?: NSNull.null]; } @catch (id e) { [frViews addObject:NSNull.null]; }
        NSString *frResponders = sc_frame_rate_responders(frViews, @[@"window", @"root", @"webview", @"scrollView", @"layer"]);
        RLProxy *p = rl_as_proxy(wv);
        gWebViewRemote = p ? p.remote : 0;
        gStartTime = CACurrentMediaTime();
        gTitleSeen = NO;
        gTitleReady = NO;
        gTitleLast = nil;
        gLastTitleChange = 0;
        gTargetFps = 0; gDrawFps = 0;
        sc_reset_backpressure(YES);
        // owned HTML for the string lifetime
        NSString *html = gCustomHTML.length ? gCustomHTML : script_canvas_html();
        [wv loadHTMLString:html baseURL:nil];
        sc_reinforce_passthrough();
        rl_log(@"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d selector=%s responders=[%@]",
              (unsigned long long)gWebViewRemote, (double)gBounds.size.width, (double)gBounds.size.height,
              gCustomHTML.length ? "custom" : "default", gDeviceMaxFps,
              (double)gPrefFpsMin, (double)gPrefFpsMax, (double)gPrefFpsPreferred, gPrefFpsApplied ? 1 : 0,
              gPrefFpsSelector[0] ? gPrefFpsSelector : "-", frResponders);
        return YES;
    } @catch (id e) {
        if (error) *error = [NSString stringWithFormat:@"canvas setup exception: %@", e];
        gWebView = nil;
        gWebViewRemote = 0;
        return NO;
    }
}

// ---------------- public API ----------------
void script_canvas_set_owner(NSString *owner) {
    gOwner = [owner copy];
}

NSString *script_canvas_owner(void) { return gOwner ?: @""; }

BOOL script_canvas_show(NSString **error) {
    if (error) *error = nil;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (error) *error = @"not injected: tap Inject on the Log tab first";
        return NO;
    }
    if (!sc_ensure_window()) { if (error) *error = gLastError ?: @"overlay window could not be created"; return NO; }
    BOOL wasShown = gShown;
    gWin.hidden = NO;
    gShown = YES;
    if (!wasShown) sc_reset_backpressure(YES);
    if (!gWebView) {
        NSString *why = nil;
        if (!sc_setup_webview(&why)) {
            if (error) *error = why ?: @"canvas setup failed";
            gShown = NO;
            @try { gWin.hidden = YES; } @catch (id e) {}
            return NO;
        }
    }
    return YES;
}

void script_canvas_hide(void) {
    gShown = NO;
    @try { if (gWin) gWin.hidden = YES; } @catch (id e) {}
    sc_reset_backpressure(YES);
}

void script_canvas_reset(void) {
    script_canvas_hide();
    sc_teardown_webview();
    gCustomHTML = nil;
    sc_reset_backpressure(YES);
    gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0; gTargetFps = 0; gDrawFps = 0;
    gPrefFpsMin = gPrefFpsMax = gPrefFpsPreferred = 0; gPrefFpsApplied = NO; gPrefFpsSelector[0] = 0;
    gLastError = nil;
    gOwner = nil;
}

BOOL script_canvas_shown(void) { return gShown; }

BOOL script_canvas_draw_json(NSString *json, NSString **error) {
    if (error) *error = nil;
    if (!gShown || !gWebView) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
    if (![json isKindOfClass:NSString.class] || !json.length) { if (error) *error = @"scene is empty"; return NO; }
    if (json.length > SC_MAX_JS_BYTES) {
        gDropped++;
        gLastDropReason = @"scene too large";
        if (error) *error = [NSString stringWithFormat:@"scene too large (%lu bytes > %u)", (unsigned long)json.length, SC_MAX_JS_BYTES];
        return NO;
    }
    double now = CACurrentMediaTime();
    BOOL congested = gPushes > 5 && gSendEwmaMs > SC_MAX_EWMA_MS;
    if (congested) {
        // Never latch forever: after SC_PROBE_INTERVAL_S allow one probe send through even while the EWMA is
        // above the threshold, and decay the EWMA on every dropped call so a past spike ages out by itself.
        if (gLastSendAt > 0 && (now - gLastSendAt) >= SC_PROBE_INTERVAL_S) {
            gProbeSends++;
        } else {
            gDropped++;
            gBackpressureDrops++;
            gBackpressured = YES;
            gLastDropAt = now;
            gSendEwmaMs *= SC_DROP_DECAY;
            if (gSendEwmaMs <= SC_MAX_EWMA_MS) gBackpressured = NO;
            gLastDropReason = @"renderer backpressure";
            if (error) *error = [NSString stringWithFormat:@"dropped: renderer backpressure (ewma=%.1fms max=%.0fms)", gSendEwmaMs, SC_MAX_EWMA_MS];
            return NO;
        }
    }
    double t0 = CACurrentMediaTime();
    @try {
        NSString *code = [NSString stringWithFormat:@"window.__frame(%@);", json];
        [gWebView evaluateJavaScript:code completionHandler:nil];
    } @catch (id e) {
        if (error) *error = [NSString stringWithFormat:@"evaluateJavaScript: %@", e];
        return NO;
    }
    double send = (CACurrentMediaTime() - t0) * 1000.0;
    if (!(send >= 0.0) || send > 60000.0) send = 0.0;
    gLastSendMs = send;
    gLastSendAt = CACurrentMediaTime();
    gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * (1.0 - SC_EWMA_ALPHA) + send * SC_EWMA_ALPHA : send;
    gBackpressured = gSendEwmaMs > SC_MAX_EWMA_MS;
    gPushes++;
    gLastBytes = (long)json.length;
    return YES;
}

BOOL script_canvas_load_html(NSString *html, NSString **error) {
    if (error) *error = nil;
    if (![html isKindOfClass:NSString.class]) html = nil;
    if (html.length > 512 * 1024) { if (error) *error = @"HTML too large (max 512 KiB)"; return NO; }
    gCustomHTML = html.length ? [html copy] : nil;
    if (gWebView) {
        @try {
            [gWebView loadHTMLString:(gCustomHTML.length ? gCustomHTML : script_canvas_html()) baseURL:nil];
            gStartTime = CACurrentMediaTime();
            gTitleSeen = NO;
            gTitleReady = NO;
            gTitleLast = nil;
            gLastTitleChange = 0;
            gTargetFps = 0; gDrawFps = 0;
            sc_reset_backpressure(YES);
        } @catch (id e) {
            if (error) *error = [NSString stringWithFormat:@"loadHTMLString: %@", e];
            return NO;
        }
    }
    return YES;
}

BOOL script_canvas_eval(NSString *js, NSString **error) {
    if (error) *error = nil;
    if (!gShown || !gWebView) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
    if (![js isKindOfClass:NSString.class] || !js.length) return YES;
    if (js.length > 512 * 1024) { if (error) *error = @"script too large"; return NO; }
    @try { [gWebView evaluateJavaScript:js completionHandler:nil]; }
    @catch (id e) { if (error) *error = [NSString stringWithFormat:@"evaluateJavaScript: %@", e]; return NO; }
    return YES;
}

NSString *script_canvas_title(void) {
    if (!gWebView) return @"";
    NSString *t = nil;
    @try { t = gWebView.title; } @catch (id e) { t = nil; }
    return [t isKindOfClass:NSString.class] ? (t ?: @"") : @"";
}

NSDictionary *script_canvas_orientation(void) {
    double now = CACurrentMediaTime();
    int rot = sc_detect_rotation(now);
    double w = 0, h = 0;
    sc_window_size(&w, &h);
    int lw = (rot == 90 || rot == 270) ? (int)h : (int)w;
    int lh = (rot == 90 || rot == 270) ? (int)w : (int)h;
    return @{
        @"deviceOrientation": @(gDevOrientRaw),
        @"statusBarOrientation": @(gStatusBarOrientRaw),
        @"sceneOrientation": @(gSceneOrientRaw),
        @"activeInterfaceOrientation": @(gActiveOrientRaw),
        @"fbsOrientation": @(gFbsOrientRaw),
        @"rotation": @(rot),
        @"source": sc_rotation_source(),
        @"windowWidth": @(w),
        @"windowHeight": @(h),
        @"logicalWidth": @(lw),
        @"logicalHeight": @(lh),
        @"maximumFramesPerSecond": @(sc_device_max_fps()),
    };
}

static NSDictionary *sc_window_dict(void) {
    if (!gWin || !gRoot) return @{};
    @try {
        RLProxy *wp = rl_as_proxy(gWin);
        NSString *probeTarget = nil;
        BOOL remoteProbeNil = sc_probe_remote_hit_test(gWin, &probeTarget);
        BOOL localProbeNil = YES;
        @try { localProbeNil = ([gWin hitTest:CGPointMake(CGRectGetMidX(gBounds), CGRectGetMidY(gBounds)) withEvent:nil] == nil); } @catch (id e) {}
        return @{
            @"id": [NSString stringWithFormat:@"0x%llx", (unsigned long long)(wp ? wp.remote : 0)],
            @"class": gWinRemoteClass ?: (gWinIsPassive ? @"AXUIPassiveWindow" : @"ScriptCanvasWindow"),
            @"isAXUIPassiveWindow": @(gWinIsPassive ? YES : NO),
            @"forcedHitTestNil": @(gWinForcedHitTestNil ? YES : NO),
            @"hitTestNil": @(remoteProbeNil ? YES : NO),
            @"hitTestLocalNil": @(localProbeNil ? YES : NO),
            @"hitTestTarget": probeTarget ?: @"?",
            @"ignoresHitTestIvar": @(gWinHasIgnoresHitTestIvar ? YES : NO),
            @"hidden": @((BOOL)gWin.hidden),
            @"webviewId": [NSString stringWithFormat:@"0x%llx", (unsigned long long)gWebViewRemote],
            @"width": @((double)gBounds.size.width),
            @"height": @((double)gBounds.size.height),
        };
    } @catch (id e) { return @{}; }
}

NSDictionary *script_canvas_status(void) {
    sc_poll_title();
    double now = CACurrentMediaTime();
    int rot = sc_detect_rotation(now);
    double w = 0, h = 0;
    sc_window_size(&w, &h);
    int lw = (rot == 90 || rot == 270) ? (int)h : (int)w;
    int lh = (rot == 90 || rot == 270) ? (int)w : (int)h;
    return @{
        @"shown": @(gShown ? YES : NO),
        @"ready": @(gTitleReady ? YES : NO),
        @"titleSeen": @(gTitleSeen ? YES : NO),
        @"htmlMode": gCustomHTML.length ? @"custom" : @"default",
        @"owner": gOwner ?: @"",
        @"title": gTitleLast ?: @"",
        @"fps": @(gFps),
        @"drawFps": @(gDrawFps),
        @"targetFps": @(gTargetFps),
        @"maximumFramesPerSecond": @(sc_device_max_fps()),
        @"preferredFrameRateRange": @{
            @"min": @(gPrefFpsMin), @"max": @(gPrefFpsMax), @"preferred": @(gPrefFpsPreferred),
            @"applied": @(gPrefFpsApplied ? YES : NO), @"selector": @(gPrefFpsSelector),
        },
        @"draw_ms": @(gDrawMs),
        @"ops": @(gOpsCount),
        @"renderRotation": @(gRenderRot),
        @"viewport": @{
            @"innerWidth": @(gViewW), @"innerHeight": @(gViewH), @"dpr": @(gDpr),
            @"visualViewportOffsetTop": @(gOffTop), @"visualViewportOffsetLeft": @(gOffLeft),
            @"visualViewportHeight": @(gVH),
        },
        @"pushes": @(gPushes),
        @"dropped": @(gDropped),
        @"send_ewma_ms": @(gSendEwmaMs),
        @"last_send_ms": @(gLastSendMs),
        @"last_send_age_ms": gLastSendAt > 0 ? @((now - gLastSendAt) * 1000.0) : @(-1),
        @"last_drop_age_ms": gLastDropAt > 0 ? @((now - gLastDropAt) * 1000.0) : @(-1),
        @"last_drop_reason": gLastDropReason ?: @"",
        @"backpressured": @(gBackpressured ? YES : NO),
        @"probe_sends": @(gProbeSends),
        @"backpressure_drops": @(gBackpressureDrops),
        @"max_ewma_ms": @(SC_MAX_EWMA_MS),
        @"probe_interval_ms": @(SC_PROBE_INTERVAL_S * 1000.0),
        @"last_scene_bytes": @(gLastBytes),
        @"title_age_ms": gLastTitleChange > 0 ? @((now - gLastTitleChange) * 1000.0) : @(-1),
        @"lastError": gLastError ?: @"",
        @"orientation": @{
            @"rotation": @(rot), @"source": sc_rotation_source(),
            @"deviceOrientation": @(gDevOrientRaw), @"statusBarOrientation": @(gStatusBarOrientRaw),
            @"sceneOrientation": @(gSceneOrientRaw),
            @"activeInterfaceOrientation": @(gActiveOrientRaw),
            @"fbsOrientation": @(gFbsOrientRaw),
            @"windowWidth": @(w), @"windowHeight": @(h),
            @"logicalWidth": @(lw),
            @"logicalHeight": @(lh),
        },
        @"window": sc_window_dict(),
    };
}
