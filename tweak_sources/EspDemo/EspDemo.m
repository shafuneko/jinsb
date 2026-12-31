// EspDemo.m - dummy-data ESP overlay demo for jinsb (see jinsb/EspDemo.h and ESPDEMO.md).
//
// Compiled into jinsb as a self-authored tweak source:
//     tools/add_tweak.sh tweak_sources/EspDemo EspDemo
// (plain Objective-C, no Logos/Theos needed; generated arm64e assembly is jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s).
//
// Rendering modes (selectable at runtime through MCP esp_demo / run_action esp_demo or the EspDemo tweak prefs):
//   canvas : WKWebView with an HTML <canvas> in SpringBoard; entities are sent per frame with one
//            evaluateJavaScript:completionHandler:nil; the WebContent rAF loop draws boxes, snap lines, HP bars,
//            names/distances and the stats line. WebContent reports its own rAF fps / draw ms through
//            document.title, polled by the app once per stats window.
//   layers : one SpringBoard UIView (box, HP bar background/fill), UILabel (name/distance) and CAShapeLayer
//            (snap line) per entity, updated individually through RLTweak/Bridge every frame (IPC cost baseline).
//   image  : app-side CoreGraphics/UIGraphics bitmap (1x points, auto-downscaled if PNG > Bridge NSData limit),
//            PNG-encoded and copied to SpringBoard as the contents of one CALayer (one layer update per frame).
//   scene  : NOT IMPLEMENTED (investigation-only stub: returns ok:NO / unimplemented:YES; see ESPDEMO.md).
//
// The demo window is a full-screen transparent window (level Alert+5) in SpringBoard: SpringBoard's own
// AXUIPassiveWindow (_ignoresHitTest = YES) when present, else EspDemoWindow with its remote hitTest/pointInside
// replaced by a nil/NO stub and userInteractionEnabled = NO. Every subview (including the WKWebView and its
// scrollView) is recursively made non-interactive, so all touches pass through to the app/game below. The
// app-side dispatch timer runs on rl_tweak_queue().
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreText/CoreText.h>
#import <math.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import "EspDemo.h"

extern int g_rl_ready;
extern int g_inj_ready;
extern dispatch_queue_t rl_tweak_queue(void);
extern int jinsb_phys_footprint_mb(void);       // Kernel.m: physical footprint of this app in MB

// Bridge helpers used directly (raw remote calls / data copies); the rest of the tweak uses RLTweak proxies.
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_m(uint64_t obj, const char *sel, int nargs, ...);
extern uint64_t rl_m_retained(uint64_t obj, const char *sel, int nargs, ...);
extern uint64_t rl_fn(const char *name);
extern uint64_t rl_sel(const char *name);
extern NSString *rl_string(uint64_t remoteString);
extern uint64_t rl_class(const char *name);
extern uint64_t rl_export(id obj, NSMutableArray *owned);
extern void rl_release_owned(NSMutableArray *owned);
extern void rl_release_later(uint64_t remote);
extern uint64_t rl_cstr(const char *s);
@class RLProxy;
@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);

// Minimal WebKit declarations: the classes are looked up with NSClassFromString() (never named as class literals),
// so this app does not link WebKit into SpringBoard and falls back cleanly when WebKit cannot be loaded there.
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

// ---------------- touch-through overlay window ----------------
@interface EspDemoWindow : UIWindow
@end
@implementation EspDemoWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

@interface EspDemoRootView : UIView
@end
@implementation EspDemoRootView
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

#define ESP_MAX_ENTITIES 200
#define ESP_DEFAULT_ENTITIES 50
#define ESP_DEFAULT_FPS 60
#define ESP_MAX_PNG_BYTES 0x3E000u      // Bridge exports NSData up to 0x40000 bytes through its scratch ring
#define ESP_MAX_JS_BYTES 65536u         // per-frame canvas payload cap
#define ESP_FOOTPRINT_LIMIT_MB 1024     // safety: stop the demo if the app footprint grows past this

typedef struct {
    double x, y, w, h;          // box frame in screen points (top-left origin)
    double vx, vy;              // velocity in points/second
    double hp, hpDir;
    double phase;
    int colorIndex;
    int hpBucket;
    int lastDist;
} EspEntity;

static const double kEspPalette[6][3] = {
    {1.00, 0.27, 0.23}, {1.00, 0.62, 0.04}, {1.00, 0.84, 0.04},
    {0.19, 0.82, 0.35}, {0.39, 0.82, 1.00}, {0.75, 0.35, 0.95},
};

// ---------------- state (tweak queue only) ----------------
static EspDemoWindow *gWin;
static EspDemoRootView *gRoot;
static BOOL gWinIsPassive;              // the window is SpringBoard's AXUIPassiveWindow
static BOOL gWinForcedHitTestNil;       // hitTest/pointInside were replaced by a remote zero-return stub
static NSString *gWinRemoteClass;       // SpringBoard class name of the window object
static uint64_t gWinHitTestIMP, gUIWindowHitTestIMP;
static BOOL gWinHasIgnoresHitTestIvar;
static BOOL gWinRemoteHitTestNil;
static NSString *gWinHitTestTarget;
static CGRect gBounds;
static BOOL gRunning;
static BOOL gShowStats;
static NSString *gRequestedMode;        // canvas / layers / image (or scene before rejection)
static NSString *gMode;                 // actual active mode (layers after a canvas fallback)
static int gEntities;
static int gTargetFPS;
static dispatch_source_t gTimer;
static EspEntity gEnts[ESP_MAX_ENTITIES];
static BOOL gEntsReady;
static double gSimTime;
static unsigned long gFrames;

static double gStatStart, gStatFrames, gStatDrawSum, gStatRenderSum, gStatEncodeSum, gStatXferSum, gStatSendSum;
static double gFPS, gFrameMs, gDrawMs, gLoopFps, gRenderMs, gEncodeMs, gXferMs, gSendMs;
static double gJsFps, gJsDrawMs;
static int gJsN;
static double gLastTick;
static unsigned long gLastPNGBytes;
static NSString *gLastError;
static NSString *gCanvasError;
static NSString *gFallbackNote;
static NSString *gTitleLast;
static BOOL gCanvasReady;
static BOOL gCanvasTitleSeen;
static double gCanvasStartTime;
static double gLastTitlePoll;
static double gLastTitleChange;
static double gSendEwmaMs;
static unsigned long gDroppedSends;
static int gFootprintMB;

// layers mode pools (SpringBoard proxies)
static NSMutableArray *gLayerBoxes;
static NSMutableArray *gLayerSnaps;
static NSMutableArray *gLayerNames;
static NSMutableArray *gLayerHpBgs;
static NSMutableArray *gLayerHpFills;
static UILabel *gLayerStatsLabel;
static NSArray *gPaletteColors;
static UIColor *gSnapColor;
static UIColor *gHpBgColor;
static UIColor *gHpGoodColor;
static UIColor *gHpMidColor;
static UIColor *gHpBadColor;
static UIColor *gTextColor;
static UIColor *gClearColor;
static int gLayerActiveCount;

// image mode
static CALayer *gImageLayer;
static uint64_t gImageLayerRemote;
static double gImageScale;
static CGColorSpaceRef gImageColorSpace;
static BOOL gImageTooBigWarned;

// canvas mode
static WKWebView *gCanvasWebView;
static uint64_t gCanvasWebViewRemote;
static NSString *gCanvasHTML;

// ---------------- small helpers ----------------
static void esp_init_defaults(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        if (gEntities <= 0) gEntities = ESP_DEFAULT_ENTITIES;
        if (gTargetFPS <= 0) gTargetFPS = ESP_DEFAULT_FPS;
        if (!gRequestedMode) gRequestedMode = @"canvas";
        if (gImageScale <= 0) gImageScale = 1.0;
        gShowStats = YES;
    });
}

static void esp_set_error(NSString *message) {
    gLastError = [message copy];
    if (message.length) rl_log(@"[espdemo] error: %@", message);
}

static NSInteger esp_int_arg(id value, NSInteger fallback) {
    if ([value isKindOfClass:NSNumber.class]) return [value integerValue];
    if ([value isKindOfClass:NSString.class]) return (NSInteger)[(NSString *)value integerValue];
    return fallback;
}

static BOOL esp_bool_arg(id value, BOOL fallback) {
    if ([value isKindOfClass:NSNumber.class]) return [value boolValue];
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value lowercaseString];
        if ([t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"] || [t isEqualToString:@"1"]) return YES;
        if ([t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"] || [t isEqualToString:@"0"]) return NO;
    }
    return fallback;
}

static int esp_dist(const EspEntity *e, int index) {
    double H = gBounds.size.height > 1 ? gBounds.size.height : 874.0;
    double v = 4.0 + (H - e->y) * 0.045 + (index % 5) * 2.0 + sin(e->phase * 0.6 + index) * 1.5;
    if (v < 1.0) v = 1.0;
    if (v > 999.0) v = 999.0;
    return (int)v;
}

static UIWindowScene *esp_active_scene(void) {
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
    } @catch (id e) {
        rl_log(@"[espdemo] active scene lookup exception: %@", e);
        return nil;
    }
}

// ---------------- touch passthrough enforcement / verification ----------------
// Make every view in the overlay's subtree non-interactive (root, labels, boxes, WKWebView, its scroll view
// and WebKit's internal content views). The window itself also refuses hit testing (see below), so this is the
// second line of defence: even a view accidentally left interactive cannot take a touch.
static void esp_disable_interaction_recursive(id view, int depth) {
    if (!view || depth > 32) return;
    @try { [(UIView *)view setUserInteractionEnabled:NO]; } @catch (id e) {}
    NSArray *subs = nil;
    @try { subs = [(UIView *)view subviews]; } @catch (id e) {}
    for (id sub in subs) esp_disable_interaction_recursive(sub, depth + 1);
}

// Replace the remote window class's -hitTest:withEvent: and -pointInside:withEvent: with a SpringBoard
// function that returns 0 (sched_yield). The method is executed inside SpringBoard itself, so it cannot be
// bypassed by the local tweak class override and keeps working even if the app is slow or gone.
static BOOL esp_force_remote_hit_test_nil(id window) {
    RLProxy *wp = rl_as_proxy(window);
    uint64_t remote = wp ? wp.remote : 0;
    if (!remote) return NO;
    uint64_t rcls = rl_c("object_getClass", 1, remote);
    uint64_t zeroImp = rl_fn("sched_yield");        // int sched_yield(void) -> 0 in x0
    if (!rcls || !zeroImp) {
        rl_log(@"[espdemo] forced hitTest nil failed: class=0x%llx zeroIMP=0x%llx", (unsigned long long)rcls, (unsigned long long)zeroImp);
        return NO;
    }
    uint64_t hitSel = rl_sel("hitTest:withEvent:");
    uint64_t insideSel = rl_sel("pointInside:withEvent:");
    uint64_t hitTypes = rl_cstr("@40@0:8{CGPoint=dd}16@32");
    uint64_t oldHit = rl_c("class_replaceMethod", 4, rcls, hitSel, zeroImp, hitTypes);
    uint64_t insideTypes = rl_cstr("B40@0:8{CGPoint=dd}16@32");
    uint64_t oldInside = rl_c("class_replaceMethod", 4, rcls, insideSel, zeroImp, insideTypes);
    rl_log(@"[espdemo] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)",
          (unsigned long long)rcls, (unsigned long long)oldHit, (unsigned long long)oldInside);
    return YES;
}

// Probe the window's real remote -hitTest:withEvent: through a plain (non-shadow) proxy, so the local
// EspDemoWindow override cannot hide what SpringBoard's UIKit actually receives.
static BOOL esp_probe_remote_hit_test(id window, NSString **targetOut) {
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
    RLProxy *hp = rl_as_proxy(hit);
    const char *cn = rl_object_getClassName(hit);
    if (targetOut) *targetOut = [NSString stringWithFormat:@"%s(0x%llx)", cn ?: "?", (unsigned long long)(hp ? hp.remote : 0)];
    return NO;
}

static void esp_update_window_passthrough_report(id window) {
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
    gWinRemoteHitTestNil = esp_probe_remote_hit_test(window, &target);
    gWinHitTestTarget = target ?: @"?";
    rl_log(@"[espdemo] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@ hitTestIMP=0x%llx uiWindowIMP=0x%llx ignoresHitTestIvar=%d",
          gWinRemoteClass ?: @"?",
          gWinIsPassive,
          gWinForcedHitTestNil,
          gWinRemoteHitTestNil,
          gWinHitTestTarget,
          (unsigned long long)gWinHitTestIMP,
          (unsigned long long)gUIWindowHitTestIMP,
          gWinHasIgnoresHitTestIvar);
}

// Re-apply the passthrough guarantees after views are added: window/root/subviews non-interactive, and the
// WKWebView with its scroll view (scrollEnabled=NO, userInteractionEnabled=NO, pan gesture disabled).
static void esp_reinforce_passthrough(void) {
    if (!gWin || !gRoot) return;
    @try { gWin.userInteractionEnabled = NO; } @catch (id e) {}
    @try { gRoot.userInteractionEnabled = NO; } @catch (id e) {}
    if (gCanvasWebView) {
        @try { gCanvasWebView.userInteractionEnabled = NO; } @catch (id e) {}
        @try {
            UIScrollView *sv = gCanvasWebView.scrollView;
            if (sv) {
                sv.scrollEnabled = NO;
                sv.userInteractionEnabled = NO;
                sv.panGestureRecognizer.enabled = NO;
            }
        } @catch (id e) {}
    }
    esp_disable_interaction_recursive(gRoot, 0);
}

static BOOL esp_ensure_window(void) {
    if (gWin && gRoot) return YES;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        esp_set_error(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return NO;
    }
    @try {
        UIWindowScene *scene = esp_active_scene();
        UIWindow *window = nil;
        gWinIsPassive = NO;
        gWinForcedHitTestNil = NO;
        // SpringBoard's AXUIPassiveWindow has _ignoresHitTest = YES: WindowServer skips the whole window for
        // touch routing, so even a transparent WKWebView over the full screen cannot take a tap. Use it when
        // this iOS version has it; otherwise fall back to the tweak's own UIWindow subclass and force its
        // remote hitTest/pointInside to return nil/NO at the SpringBoard level.
        Class passiveClass = NSClassFromString(@"AXUIPassiveWindow");
        if (passiveClass) {
            @try {
                id w = [(id)passiveClass alloc];
                if (scene) w = [(id)w initWithWindowScene:scene];
                else w = [(id)w initWithFrame:[UIScreen mainScreen].bounds];
                if (w) { window = (UIWindow *)w; gWinIsPassive = YES; }
            } @catch (id e) {
                rl_log(@"[espdemo] AXUIPassiveWindow creation failed: %@; using EspDemoWindow", e);
            }
        }
        if (!window) {
            EspDemoWindow *w = nil;
            if (scene) w = [[EspDemoWindow alloc] initWithWindowScene:scene];
            if (!w) w = [[EspDemoWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
            window = w;
        }
        if (!window) { esp_set_error(@"EspDemo overlay window could not be created"); return NO; }
        if (!gClearColor) gClearColor = [UIColor clearColor];
        window.backgroundColor = gClearColor;
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + 5;
        window.userInteractionEnabled = NO;
        window.hidden = YES;
        if (!gWinIsPassive) gWinForcedHitTestNil = esp_force_remote_hit_test_nil(window);
        EspDemoRootView *root = [[EspDemoRootView alloc] initWithFrame:window.bounds];
        if (!root) { esp_set_error(@"EspDemo root view could not be created"); return NO; }
        root.backgroundColor = gClearColor;
        root.opaque = NO;
        root.userInteractionEnabled = NO;
        root.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [window addSubview:root];
        gWin = (EspDemoWindow *)window;
        gRoot = root;
        gBounds = window.bounds;
        esp_disable_interaction_recursive(root, 0);
        esp_update_window_passthrough_report(window);
        return YES;
    } @catch (id e) {
        esp_set_error([NSString stringWithFormat:@"EspDemo window: %@", e]);
        return NO;
    }
}

// ---------------- dummy entities ----------------
static void esp_init_entity(int i) {
    if (i < 0 || i >= ESP_MAX_ENTITIES) return;
    EspEntity *e = &gEnts[i];
    double W = gBounds.size.width > 1 ? gBounds.size.width : 402.0;
    double H = gBounds.size.height > 1 ? gBounds.size.height : 874.0;
    memset(e, 0, sizeof(*e));
    e->w = 32.0 + (double)arc4random_uniform(28);      // 32..59 pt
    e->h = 56.0 + (double)arc4random_uniform(54);      // 56..109 pt
    double maxX = W - e->w - 20.0; if (maxX < 20.0) maxX = 20.0;
    double maxY = H - e->h - 120.0; if (maxY < 150.0) maxY = 150.0;
    e->x = 10.0 + ((double)arc4random_uniform(10000) / 10000.0) * maxX;
    e->y = 80.0 + ((double)arc4random_uniform(10000) / 10000.0) * (maxY > 80.0 ? maxY - 80.0 : 40.0);
    double svx = 35.0 + (double)arc4random_uniform(70);
    double svy = 22.0 + (double)arc4random_uniform(45);
    e->vx = (arc4random_uniform(2) ? svx : -svx);
    e->vy = (arc4random_uniform(2) ? svy : -svy);
    e->hp = 0.25 + ((double)arc4random_uniform(1000) / 1000.0) * 0.75;
    e->hpDir = (arc4random_uniform(2) ? 0.08 : -0.08);
    e->phase = ((double)arc4random_uniform(1000) / 1000.0) * 6.2831853;
    e->colorIndex = i % 6;
    e->hpBucket = -1;
    e->lastDist = -1;
}

static void esp_init_entities_range(int from, int to) {
    if (from < 0) from = 0;
    if (to > ESP_MAX_ENTITIES) to = ESP_MAX_ENTITIES;
    for (int i = from; i < to; i++) esp_init_entity(i);
    gEntsReady = YES;
}

static void esp_simulate(double dt) {
    double W = gBounds.size.width > 1 ? gBounds.size.width : 402.0;
    double H = gBounds.size.height > 1 ? gBounds.size.height : 874.0;
    gSimTime += dt;
    for (int i = 0; i < gEntities; i++) {
        EspEntity *e = &gEnts[i];
        e->phase += dt;
        double wobbleX = sin(e->phase * 0.7 + i * 0.9) * 14.0;
        double wobbleY = cos(e->phase * 0.9 + i * 0.5) * 10.0;
        e->x += (e->vx + wobbleX) * dt;
        e->y += (e->vy + wobbleY) * dt;
        if (e->x < 8.0) { e->x = 8.0; e->vx = fabs(e->vx); }
        if (e->x + e->w > W - 8.0) { e->x = W - 8.0 - e->w; e->vx = -fabs(e->vx); }
        if (e->y < 70.0) { e->y = 70.0; e->vy = fabs(e->vy); }
        if (e->y + e->h > H - 30.0) { e->y = H - 30.0 - e->h; e->vy = -fabs(e->vy); }
        e->hp += e->hpDir * dt;
        if (e->hp < 0.15) { e->hp = 0.15; e->hpDir = fabs(e->hpDir); }
        if (e->hp > 1.0) { e->hp = 1.0; e->hpDir = -fabs(e->hpDir); }
    }
}

// ---------------- layers mode (per-entity SpringBoard views, remote-call baseline) ----------------
static void esp_layers_setup(void) {
    gLayerBoxes = [NSMutableArray array];
    gLayerSnaps = [NSMutableArray array];
    gLayerNames = [NSMutableArray array];
    gLayerHpBgs = [NSMutableArray array];
    gLayerHpFills = [NSMutableArray array];
    gLayerActiveCount = 0;
    if (!gClearColor) gClearColor = [UIColor clearColor];
    if (!gPaletteColors) {
        NSMutableArray *colors = [NSMutableArray array];
        for (int i = 0; i < 6; i++) {
            [colors addObject:[UIColor colorWithRed:kEspPalette[i][0] green:kEspPalette[i][1] blue:kEspPalette[i][2] alpha:1.0]];
        }
        gPaletteColors = [colors copy];
    }
    if (!gSnapColor) gSnapColor = [UIColor colorWithWhite:1.0 alpha:0.45];
    if (!gHpBgColor) gHpBgColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    if (!gHpGoodColor) gHpGoodColor = [UIColor colorWithRed:0.19 green:0.82 blue:0.35 alpha:1.0];
    if (!gHpMidColor) gHpMidColor = [UIColor colorWithRed:1.0 green:0.84 blue:0.04 alpha:1.0];
    if (!gHpBadColor) gHpBadColor = [UIColor colorWithRed:1.0 green:0.27 blue:0.23 alpha:1.0];
    if (!gTextColor) gTextColor = [UIColor whiteColor];
    gLayerStatsLabel = [[UILabel alloc] initWithFrame:CGRectMake(8, 64, 330, 18)];
    gLayerStatsLabel.font = [UIFont boldSystemFontOfSize:11.0];
    gLayerStatsLabel.textColor = gTextColor;
    gLayerStatsLabel.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.35];
    gLayerStatsLabel.opaque = NO;
    gLayerStatsLabel.userInteractionEnabled = NO;
    gLayerStatsLabel.numberOfLines = 1;
    gLayerStatsLabel.hidden = !gShowStats;
    gLayerStatsLabel.text = [NSString stringWithFormat:@"ESP layers waiting... n=%d", gEntities];
    [gRoot addSubview:gLayerStatsLabel];
    esp_reinforce_passthrough();
}

static UIView *esp_layer_box_view(int index) {
    while ((int)gLayerBoxes.count <= index) {
        int i = (int)gLayerBoxes.count;
        UIView *v = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 1, 1)];
        v.backgroundColor = gClearColor;
        v.opaque = NO;
        v.userInteractionEnabled = NO;
        v.hidden = YES;
        UIColor *c = gPaletteColors[i % 6];
        v.layer.borderWidth = 1.5;
        v.layer.borderColor = c.CGColor;
        [gRoot addSubview:v];
        [gLayerBoxes addObject:v];
    }
    return (UIView *)gLayerBoxes[index];
}

static CAShapeLayer *esp_layer_snap_view(int index) {
    while ((int)gLayerSnaps.count <= index) {
        CAShapeLayer *layer = [CAShapeLayer layer];
        layer.frame = gBounds;
        layer.fillColor = gClearColor.CGColor;
        layer.strokeColor = gSnapColor.CGColor;
        layer.lineWidth = 1.0;
        layer.hidden = YES;
        [gRoot.layer addSublayer:layer];
        [gLayerSnaps addObject:layer];
    }
    return (CAShapeLayer *)gLayerSnaps[index];
}

static UILabel *esp_layer_name_view(int index) {
    while ((int)gLayerNames.count <= index) {
        UILabel *lab = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 1, 1)];
        lab.font = [UIFont boldSystemFontOfSize:11.0];
        lab.textColor = gTextColor;
        lab.backgroundColor = gClearColor;
        lab.opaque = NO;
        lab.userInteractionEnabled = NO;
        lab.numberOfLines = 1;
        lab.hidden = YES;
        [gRoot addSubview:lab];
        [gLayerNames addObject:lab];
    }
    return (UILabel *)gLayerNames[index];
}

static UIView *esp_layer_hp_view(NSMutableArray *pool, int index, UIColor *color) {
    while ((int)pool.count <= index) {
        UIView *v = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 1, 1)];
        v.backgroundColor = color;
        v.opaque = NO;
        v.userInteractionEnabled = NO;
        v.hidden = YES;
        [gRoot addSubview:v];
        [pool addObject:v];
    }
    return (UIView *)pool[index];
}

static void esp_layers_apply_count(void) {
    if (!gRoot) return;
    @try {
        for (int i = 0; i < gEntities; i++) {
            esp_layer_box_view(i);
            esp_layer_snap_view(i);
            esp_layer_name_view(i);
            esp_layer_hp_view(gLayerHpBgs, i, gHpBgColor);
            esp_layer_hp_view(gLayerHpFills, i, gHpGoodColor);
        }
        for (int i = gEntities; i < (int)gLayerBoxes.count; i++) ((UIView *)gLayerBoxes[i]).hidden = YES;
        for (int i = gEntities; i < (int)gLayerSnaps.count; i++) ((CAShapeLayer *)gLayerSnaps[i]).hidden = YES;
        for (int i = gEntities; i < (int)gLayerNames.count; i++) ((UILabel *)gLayerNames[i]).hidden = YES;
        for (int i = gEntities; i < (int)gLayerHpBgs.count; i++) ((UIView *)gLayerHpBgs[i]).hidden = YES;
        for (int i = gEntities; i < (int)gLayerHpFills.count; i++) ((UIView *)gLayerHpFills[i]).hidden = YES;
        for (int i = 0; i < gEntities; i++) {
            ((UIView *)gLayerBoxes[i]).hidden = NO;
            ((CAShapeLayer *)gLayerSnaps[i]).hidden = NO;
            ((UILabel *)gLayerNames[i]).hidden = NO;
            ((UIView *)gLayerHpBgs[i]).hidden = NO;
            ((UIView *)gLayerHpFills[i]).hidden = NO;
        }
        gLayerActiveCount = gEntities;
    } @catch (id e) {
        esp_set_error([NSString stringWithFormat:@"layers setup: %@", e]);
    }
    esp_reinforce_passthrough();
}

static void esp_layers_frame(void) {
    if (!gRoot) return;
    double W = gBounds.size.width, H = gBounds.size.height;
    @try {
        for (int i = 0; i < gEntities; i++) {
            EspEntity *e = &gEnts[i];
            UIView *box = (UIView *)gLayerBoxes[i];
            CAShapeLayer *snap = (CAShapeLayer *)gLayerSnaps[i];
            UILabel *name = (UILabel *)gLayerNames[i];
            UIView *hpBg = (UIView *)gLayerHpBgs[i];
            UIView *hpFill = (UIView *)gLayerHpFills[i];
            box.frame = CGRectMake(e->x, e->y, e->w, e->h);
            UIBezierPath *path = [UIBezierPath bezierPath];
            [path moveToPoint:CGPointMake(W / 2.0, H)];
            [path addLineToPoint:CGPointMake(e->x + e->w / 2.0, e->y + e->h)];
            snap.path = path.CGPath;
            int dist = esp_dist(e, i);
            name.frame = CGRectMake(e->x, e->y - 17.0, 130.0, 14.0);
            if (dist != e->lastDist) {
                name.text = [NSString stringWithFormat:@"E%02d %dm", i + 1, dist];
                e->lastDist = dist;
            }
            hpBg.frame = CGRectMake(e->x, e->y - 7.0, e->w, 4.0);
            hpFill.frame = CGRectMake(e->x, e->y - 7.0, e->w * e->hp, 4.0);
            int bucket = e->hp > 0.5 ? 2 : (e->hp > 0.25 ? 1 : 0);
            if (bucket != e->hpBucket) {
                e->hpBucket = bucket;
                hpFill.backgroundColor = bucket == 2 ? gHpGoodColor : (bucket == 1 ? gHpMidColor : gHpBadColor);
            }
        }
    } @catch (id e) {
        esp_set_error([NSString stringWithFormat:@"layers frame: %@", e]);
    }
}

static void esp_layers_teardown(void) {
    @try {
        if (gLayerStatsLabel) { [gLayerStatsLabel removeFromSuperview]; gLayerStatsLabel = nil; }
        for (id v in gLayerBoxes) [v removeFromSuperview];
        for (id v in gLayerSnaps) [v removeFromSuperlayer];
        for (id v in gLayerNames) [v removeFromSuperview];
        for (id v in gLayerHpBgs) [v removeFromSuperview];
        for (id v in gLayerHpFills) [v removeFromSuperview];
    } @catch (id e) {
        rl_log(@"[espdemo] layers teardown: %@", e);
    }
    gLayerBoxes = nil; gLayerSnaps = nil; gLayerNames = nil; gLayerHpBgs = nil; gLayerHpFills = nil;
    gLayerActiveCount = 0;
}

// ---------------- image mode (app-side CoreGraphics bitmap -> one SpringBoard CALayer) ----------------
static void esp_text_ct(CGContextRef ctx, double x, double y, double size, double r, double g, double b, double a, const char *text) {
    if (!ctx || !text || !*text) return;
    CFStringRef cf = CFStringCreateWithCString(NULL, text, kCFStringEncodingUTF8);
    if (!cf) return;
    CTFontRef font = CTFontCreateWithName(CFSTR("Helvetica-Bold"), (CGFloat)size, NULL);
    CGFloat comps[4] = {(CGFloat)r, (CGFloat)g, (CGFloat)b, (CGFloat)a};
    CGColorRef color = gImageColorSpace ? CGColorCreate(gImageColorSpace, comps) : NULL;
    if (!font || !color) {
        if (font) CFRelease(font);
        if (color) CGColorRelease(color);
        CFRelease(cf);
        return;
    }
    const void *keys[] = {kCTFontAttributeName, kCTForegroundColorAttributeName};
    const void *vals[] = {font, color};
    CFDictionaryRef attrs = CFDictionaryCreate(NULL, keys, vals, 2, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CFAttributedStringRef as = attrs ? CFAttributedStringCreate(NULL, cf, attrs) : NULL;
    if (as) {
        CTLineRef line = CTLineCreateWithAttributedString(as);
        if (line) {
            CGContextSaveGState(ctx);
            CGContextSetTextMatrix(ctx, CGAffineTransformIdentity);
            CGContextTranslateCTM(ctx, (CGFloat)x, (CGFloat)(y + size));
            CGContextScaleCTM(ctx, 1.0, -1.0);
            CTLineDraw(line, ctx);
            CGContextRestoreGState(ctx);
            CFRelease(line);
        }
        CFRelease(as);
    }
    if (attrs) CFRelease(attrs);
    CGColorRelease(color);
    CFRelease(font);
    CFRelease(cf);
}

static void esp_image_setup(void) {
    if (!gImageColorSpace) gImageColorSpace = CGColorSpaceCreateDeviceRGB();
    gImageScale = 1.0;
    gImageTooBigWarned = NO;
    gLastPNGBytes = 0;
    gImageLayer = [CALayer layer];
    gImageLayer.frame = gBounds;
    gImageLayer.contentsGravity = @"resize";
    gImageLayer.backgroundColor = gClearColor.CGColor;
    gImageLayer.hidden = NO;
    [gRoot.layer addSublayer:gImageLayer];
    RLProxy *p = rl_as_proxy(gImageLayer);
    gImageLayerRemote = p ? p.remote : 0;
    esp_reinforce_passthrough();
}

static void esp_image_teardown(void) {
    if (gImageLayerRemote) {
        @try { rl_m(gImageLayerRemote, "setContents:", 1, 0ull); } @catch (id e) {}
    }
    if (gImageLayer) {
        @try { gImageLayer.hidden = YES; [gImageLayer removeFromSuperlayer]; } @catch (id e) {}
        gImageLayer = nil;
    }
    gImageLayerRemote = 0;
}

static void esp_image_frame(double *renderMs, double *encodeMs, double *xferMs) {
    double t0 = CACurrentMediaTime();
    CGSize size = gBounds.size;
    if (size.width < 1 || size.height < 1) return;
    UIGraphicsBeginImageContextWithOptions(size, NO, (CGFloat)gImageScale);
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) { UIGraphicsEndImageContext(); return; }
    double W = size.width, H = size.height;
    CGContextSetShouldAntialias(ctx, true);
    CGContextSetAllowsAntialiasing(ctx, true);
    for (int i = 0; i < gEntities; i++) {
        EspEntity *e = &gEnts[i];
        const double *c = kEspPalette[e->colorIndex % 6];
        CGContextSetRGBStrokeColor(ctx, 1.0, 1.0, 1.0, 0.45);
        CGContextSetLineWidth(ctx, 1.0);
        CGContextMoveToPoint(ctx, W / 2.0, H);
        CGContextAddLineToPoint(ctx, e->x + e->w / 2.0, e->y + e->h);
        CGContextStrokePath(ctx);
        CGContextSetRGBStrokeColor(ctx, c[0], c[1], c[2], 1.0);
        CGContextSetLineWidth(ctx, 1.5);
        CGContextStrokeRect(ctx, CGRectMake(e->x, e->y, e->w, e->h));
        CGContextSetRGBFillColor(ctx, 0.0, 0.0, 0.0, 0.55);
        CGContextFillRect(ctx, CGRectMake(e->x, e->y - 7.0, e->w, 4.0));
        double hp = e->hp; if (hp < 0.0) hp = 0.0; if (hp > 1.0) hp = 1.0;
        if (hp > 0.5) CGContextSetRGBFillColor(ctx, 0.19, 0.82, 0.35, 1.0);
        else if (hp > 0.25) CGContextSetRGBFillColor(ctx, 1.0, 0.84, 0.04, 1.0);
        else CGContextSetRGBFillColor(ctx, 1.0, 0.27, 0.23, 1.0);
        CGContextFillRect(ctx, CGRectMake(e->x, e->y - 7.0, e->w * hp, 4.0));
        char label[32];
        snprintf(label, sizeof label, "E%02d %dm", i + 1, esp_dist(e, i));
        esp_text_ct(ctx, e->x, e->y - 21.0, 11.0, 1.0, 1.0, 1.0, 1.0, label);
    }
    if (gShowStats) {
        char stats[160];
        snprintf(stats, sizeof stats, "ESP image %.1ffps draw %.1fms n=%d", gFPS, gDrawMs, gEntities);
        CGContextSetRGBFillColor(ctx, 0.0, 0.0, 0.0, 0.35);
        CGContextFillRect(ctx, CGRectMake(8.0, 62.0, 330.0, 20.0));
        esp_text_ct(ctx, 12.0, 66.0, 12.0, 1.0, 1.0, 1.0, 1.0, stats);
    }
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    double t1 = CACurrentMediaTime();
    NSData *png = img ? UIImagePNGRepresentation(img) : nil;
    double t2 = CACurrentMediaTime();
    if (renderMs) *renderMs = (t1 - t0) * 1000.0;
    if (encodeMs) *encodeMs = (t2 - t1) * 1000.0;
    if (xferMs) *xferMs = 0.0;
    if (!png.length || !gImageLayerRemote) return;
    gLastPNGBytes = (unsigned long)png.length;
    if (png.length > ESP_MAX_PNG_BYTES) {
        if (gImageScale > 0.5001) {
            gImageScale = gImageScale * 0.75;
            if (gImageScale < 0.5) gImageScale = 0.5;
            if (!gImageTooBigWarned) {
                gImageTooBigWarned = YES;
                rl_log(@"[espdemo] image: PNG %lu bytes exceeds Bridge NSData limit (%u); lowering bitmap scale to %.2f (content is stretched to the full window)",
                      (unsigned long)png.length, ESP_MAX_PNG_BYTES, gImageScale);
            }
        } else if (!gImageTooBigWarned) {
            gImageTooBigWarned = YES;
            rl_log(@"[espdemo] image: PNG %lu bytes still exceeds Bridge NSData limit at scale %.2f; frame skipped", (unsigned long)png.length, gImageScale);
        }
        return;
    }
    NSMutableArray *owned = [NSMutableArray array];
    uint64_t remoteData = rl_export(png, owned);
    if (remoteData && gImageLayerRemote) {
        uint64_t imgRemote = rl_m_retained(rl_class("UIImage"), "imageWithData:", 1, remoteData);
        if (imgRemote) {
            uint64_t cg = rl_m(imgRemote, "CGImage", 0);
            if (cg) rl_m(gImageLayerRemote, "setContents:", 1, cg);
            rl_release_later(imgRemote);
        }
    }
    rl_release_owned(owned);
    if (xferMs) *xferMs = (CACurrentMediaTime() - t2) * 1000.0;
}

// ---------------- canvas mode (SpringBoard WKWebView + HTML canvas) ----------------
static NSString *esp_canvas_html(void) {
    return @"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'>"
           @"<style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh;background:transparent}</style>"
           @"</head><body><canvas id='c'></canvas><script>"
           @"var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;"
           @"function fit(){W=window.innerWidth;H=window.innerHeight;c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));g.setTransform(DPR,0,0,DPR,0,0);}"
           @"fit();window.addEventListener('resize',fit);"
           @"var C=['#ff453a','#ff9f0a','#ffd60a','#30d158','#64d2ff','#bf5af2'];"
           @"var E=[],raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0;"
           @"window.__espDraw=function(a){E=a;};"
           @"window.__espStats=function(){return {fps:raf,draw:drawAvg,n:E.length};};"
           @"function frame(t){"
           @"var dt=t-last;last=t;"
           @"var t0=performance.now();"
           @"g.clearRect(0,0,W,H);"
           @"for(var i=0;i<E.length;i++){var e=E[i];"
           @"g.lineWidth=1;g.strokeStyle='rgba(255,255,255,0.45)';g.beginPath();g.moveTo(W/2,H);g.lineTo(e.x+e.w/2,e.y+e.h);g.stroke();"
           @"g.lineWidth=1.5;g.strokeStyle=C[i%C.length];g.strokeRect(e.x,e.y,e.w,e.h);"
           @"g.fillStyle='rgba(0,0,0,0.55)';g.fillRect(e.x,e.y-7,e.w,4);"
           @"g.fillStyle=e.hp>0.5?'#30d158':(e.hp>0.25?'#ffd60a':'#ff453a');g.fillRect(e.x,e.y-7,e.w*e.hp,4);"
           @"g.font='bold 11px -apple-system,Helvetica';g.fillStyle='#ffffff';g.fillText('E'+(i+1)+' '+e.d+'m',e.x,e.y-10);"
           @"}"
           @"var t1=performance.now();var d=t1-t0;drawAvg=drawAvg?drawAvg*0.8+d*0.2:d;"
           @"if(dt>0){acc+=dt;cnt++;}"
           @"if(t-titleT>500){raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;document.title='fps='+raf.toFixed(1)+';draw='+drawAvg.toFixed(2)+';n='+E.length;}"
           @"g.font='12px Menlo,monospace';g.fillStyle='#ffffff';g.fillText('ESP canvas '+raf.toFixed(1)+'fps draw '+drawAvg.toFixed(1)+'ms n='+E.length,10,76);"
           @"requestAnimationFrame(frame);"
           @"}"
           @"requestAnimationFrame(frame);"
           @"</script></body></html>";
}

static void esp_canvas_poll_title(void) {
    if (!gCanvasWebView) return;
    NSString *t = nil;
    @try { t = gCanvasWebView.title; } @catch (id e) { return; }
    if (![t isKindOfClass:NSString.class] || !t.length) return;
    if (!gCanvasTitleSeen) {
        gCanvasTitleSeen = YES;
        rl_log(@"[espdemo] canvas: WebContent ready (title=%@)", t);
    }
    if (gTitleLast && [t isEqualToString:gTitleLast]) return;
    gTitleLast = [t copy];
    gLastTitleChange = CACurrentMediaTime();
    double fps = 0, draw = 0, n = 0;
    for (NSString *part in [t componentsSeparatedByString:@";"]) {
        NSArray<NSString *> *kv = [part componentsSeparatedByString:@"="];
        if (kv.count < 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        double v = [kv[1] doubleValue];
        if ([k isEqualToString:@"fps"]) fps = v;
        else if ([k isEqualToString:@"draw"]) draw = v;
        else if ([k isEqualToString:@"n"]) n = v;
    }
    if (fps > 0) gJsFps = fps;
    if (draw >= 0) gJsDrawMs = draw;
    gJsN = (int)n;
}

static BOOL esp_canvas_setup(void) {
    gCanvasError = nil;
    gCanvasReady = NO;
    gCanvasTitleSeen = NO;
    gTitleLast = nil;
    gLastTitleChange = 0;
    gJsFps = 0;
    gJsDrawMs = 0;
    gJsN = 0;
    if (g_rl_ready == 0 || g_inj_ready == 0) { gCanvasError = @"not injected"; return NO; }
    @try {
        Class wk = NSClassFromString(@"WKWebView");
        Class cfgCls = NSClassFromString(@"WKWebViewConfiguration");
        if (!wk || !cfgCls) {
            uint64_t h = rl_c("dlopen", 2, rl_cstr("/System/Library/Frameworks/WebKit.framework/WebKit"), 1ull);
            wk = NSClassFromString(@"WKWebView");
            cfgCls = NSClassFromString(@"WKWebViewConfiguration");
            rl_log(@"[espdemo] canvas: WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s",
                  (unsigned long long)h, wk ? "yes" : "no", cfgCls ? "yes" : "no");
        }
        if (!wk || !cfgCls) {
            gCanvasError = @"WKWebView is not available in SpringBoard (WebKit could not be loaded)";
            return NO;
        }
        id cfgAlloc = [(id)cfgCls alloc];
        WKWebViewConfiguration *cfg = [(WKWebViewConfiguration *)cfgAlloc init];
        if (!cfg) { gCanvasError = @"WKWebViewConfiguration could not be created"; return NO; }
        id wvAlloc = [(id)wk alloc];
        WKWebView *wv = [(WKWebView *)wvAlloc initWithFrame:gBounds configuration:cfg];
        if (!wv) { gCanvasError = @"WKWebView -initWithFrame:configuration: returned nil"; return NO; }
        if (!gClearColor) gClearColor = [UIColor clearColor];
        wv.frame = gBounds;
        wv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        wv.opaque = NO;
        wv.backgroundColor = gClearColor;
        wv.userInteractionEnabled = NO;
        @try {
            UIScrollView *sv = wv.scrollView;
            if (sv) {
                sv.backgroundColor = gClearColor;
                sv.opaque = NO;
                sv.scrollEnabled = NO;
                sv.userInteractionEnabled = NO;
                sv.panGestureRecognizer.enabled = NO;
            }
        } @catch (id e) { rl_log(@"[espdemo] canvas: scrollView setup: %@", e); }
        [gRoot addSubview:wv];
        esp_reinforce_passthrough();
        gCanvasWebView = wv;
        RLProxy *p = rl_as_proxy(wv);
        gCanvasWebViewRemote = p ? p.remote : 0;
        gCanvasHTML = esp_canvas_html();
        gCanvasStartTime = CACurrentMediaTime();
        gLastTitlePoll = 0;
        [wv loadHTMLString:gCanvasHTML baseURL:nil];
        rl_log(@"[espdemo] canvas: WKWebView created id=0x%llx bounds=%.0fx%.0f html=%lu chars",
              (unsigned long long)gCanvasWebViewRemote, (double)gBounds.size.width, (double)gBounds.size.height, (unsigned long)gCanvasHTML.length);
        return YES;
    } @catch (id e) {
        gCanvasError = [NSString stringWithFormat:@"canvas setup exception: %@", e];
        gCanvasWebView = nil;
        gCanvasWebViewRemote = 0;
        return NO;
    }
}

static void esp_canvas_frame(double *sendMs) {
    if (!gCanvasWebView) return;
    double now = CACurrentMediaTime();
    if (!gCanvasReady) {
        if (now - gLastTitlePoll >= 0.15) {
            gLastTitlePoll = now;
            esp_canvas_poll_title();
        }
        if (now - gCanvasStartTime >= 1.5) {
            gCanvasReady = YES;
            rl_log(@"[espdemo] canvas: starting per-frame data push after %.1f s (title=%@)", now - gCanvasStartTime, gCanvasTitleSeen ? @"seen" : @"not yet");
        } else {
            return;
        }
    }
    NSMutableString *js = [NSMutableString stringWithString:@"__espDraw(["];
    for (int i = 0; i < gEntities; i++) {
        EspEntity *e = &gEnts[i];
        if (i) [js appendString:@","];
        [js appendFormat:@"{\"x\":%.1f,\"y\":%.1f,\"w\":%.1f,\"h\":%.1f,\"d\":%d,\"hp\":%.2f}",
            e->x, e->y, e->w, e->h, esp_dist(e, i), e->hp];
    }
    [js appendString:@"]);"];
    // Backpressure: never pile frame pushes on a WebKit that is not keeping up. If the enqueue itself
    // starts taking a noticeable part of the frame time, or a payload would be oversized, drop this frame.
    double frameIntervalMs = 1000.0 / (double)(gTargetFPS > 0 ? gTargetFPS : 60);
    if (gSendEwmaMs > frameIntervalMs * 0.5 || js.length > ESP_MAX_JS_BYTES) {
        gDroppedSends++;
        if (sendMs) *sendMs = 0.0;
        return;
    }
    double t0 = CACurrentMediaTime();
    @try {
        [gCanvasWebView evaluateJavaScript:js completionHandler:nil];
    } @catch (id e) {
        if (!gCanvasError.length) {
            gCanvasError = [NSString stringWithFormat:@"evaluateJavaScript: %@", e];
            rl_log(@"[espdemo] canvas: %@", gCanvasError);
        }
    }
    double send = (CACurrentMediaTime() - t0) * 1000.0;
    gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * 0.8 + send * 0.2 : send;
    if (sendMs) *sendMs = send;
}

static void esp_canvas_teardown(void) {
    @try {
        if (gCanvasWebView) [gCanvasWebView removeFromSuperview];
    } @catch (id e) {
        rl_log(@"[espdemo] canvas teardown: %@", e);
    }
    gCanvasWebView = nil;
    gCanvasWebViewRemote = 0;
    gCanvasHTML = nil;
    gCanvasReady = NO;
    gCanvasTitleSeen = NO;
    gTitleLast = nil;
    gLastTitleChange = 0;
}

static void esp_mode_cleanup(void);
static BOOL esp_mode_start(NSString *requested, BOOL *usedFallback);
static void esp_reset_stats(void);
static void esp_stop_internal(void);

static void esp_canvas_fallback_now(void) {
    NSString *why = @"canvas WebContent did not report a title/ready state within 6 s (WebKit/WebContent may be unavailable in SpringBoard)";
    rl_log(@"[espdemo] canvas: %@; falling back to layers", why);
    esp_mode_cleanup();
    gCanvasError = why;
    gFallbackNote = nil;
    BOOL fb = NO;
    if (!esp_mode_start(@"layers", &fb)) {
        esp_set_error(@"fallback from canvas to layers failed");
        return;
    }
    gCanvasError = why;
    gFallbackNote = why;
    if ([gMode isEqualToString:@"layers"]) esp_layers_apply_count();
    esp_reset_stats();
    rl_log(@"[espdemo] mode switched: requested=canvas actual=layers fallback=%@", why);
}

// ---------------- mode lifecycle ----------------
static void esp_mode_cleanup(void) {
    if ([gMode isEqualToString:@"layers"]) esp_layers_teardown();
    else if ([gMode isEqualToString:@"image"]) esp_image_teardown();
    else if ([gMode isEqualToString:@"canvas"]) esp_canvas_teardown();
    gMode = nil;
}

static BOOL esp_mode_start(NSString *requested, BOOL *usedFallback) {
    if (usedFallback) *usedFallback = NO;
    gFallbackNote = nil;
    gCanvasError = nil;
    if (!esp_ensure_window()) return NO;
    @try { gWin.hidden = NO; } @catch (id e) { esp_set_error([NSString stringWithFormat:@"show window: %@", e]); return NO; }
    NSString *mode = requested.length ? requested : @"canvas";
    if ([mode isEqualToString:@"canvas"]) {
        if (esp_canvas_setup()) { gMode = @"canvas"; return YES; }
        NSString *why = gCanvasError.length ? gCanvasError : @"canvas setup failed";
        rl_log(@"[espdemo] canvas unavailable: %@; falling back to layers", why);
        gFallbackNote = why;
        if (usedFallback) *usedFallback = YES;
        mode = @"layers";
    }
    if ([mode isEqualToString:@"image"]) {
        @try {
            esp_image_setup();
            gMode = @"image";
            return YES;
        } @catch (id e) {
            esp_set_error([NSString stringWithFormat:@"image mode setup: %@", e]);
            return NO;
        }
    }
    @try {
        esp_layers_setup();
        gMode = @"layers";
        return YES;
    } @catch (id e) {
        esp_set_error([NSString stringWithFormat:@"layers mode setup: %@", e]);
        return NO;
    }
}

static void esp_tick(void);
static void esp_cancel_timer(void) {
    if (gTimer) {
        dispatch_source_cancel(gTimer);
        gTimer = nil;
    }
}

static void esp_schedule_timer(void) {
    esp_cancel_timer();
    int fps = gTargetFPS;
    if (fps < 5) fps = 5;
    if (fps > 120) fps = 120;
    uint64_t interval = (uint64_t)(1000000000ull / (uint64_t)fps);
    if (interval < 1000000ull) interval = 1000000ull;
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
    if (!timer) { esp_set_error(@"could not create EspDemo timer"); return; }
    dispatch_source_set_timer(timer, dispatch_time(DISPATCH_TIME_NOW, (int64_t)interval), interval, interval / 100);
    dispatch_source_set_event_handler(timer, ^{ esp_tick(); });
    dispatch_resume(timer);
    gTimer = timer;
}

static void esp_reset_stats(void) {
    double now = CACurrentMediaTime();
    gLastTick = now;
    gStatStart = now;
    gStatFrames = 0;
    gStatDrawSum = 0;
    gStatRenderSum = 0;
    gStatEncodeSum = 0;
    gStatXferSum = 0;
    gStatSendSum = 0;
    gFPS = 0; gFrameMs = 0; gDrawMs = 0; gLoopFps = 0;
    gRenderMs = 0; gEncodeMs = 0; gXferMs = 0; gSendMs = 0;
    gJsFps = 0; gJsDrawMs = 0; gJsN = 0;
    gSendEwmaMs = 0; gDroppedSends = 0;
    gLastTitleChange = 0;
    gFrames = 0;
    gSimTime = 0;
}

static void esp_layers_update_stats_label(void) {
    if (!gLayerStatsLabel) return;
    gLayerStatsLabel.hidden = !gShowStats;
    if (!gShowStats) return;
    @try {
        gLayerStatsLabel.text = [NSString stringWithFormat:@"ESP layers %.1ffps draw %.1fms n=%d", gFPS, gDrawMs, gEntities];
    } @catch (id e) {}
}

static void esp_tick(void) {
    if (!gRunning) return;
    @autoreleasepool {
    double now = CACurrentMediaTime();
    if ([gMode isEqualToString:@"canvas"] && !gCanvasTitleSeen && (now - gCanvasStartTime) > 6.0) {
        esp_canvas_fallback_now();
        now = CACurrentMediaTime();
    }
    double dt = now - gLastTick;
    gLastTick = now;
    if (dt <= 0.0005) dt = 1.0 / (double)(gTargetFPS > 0 ? gTargetFPS : 60);
    if (dt > 0.25) dt = 0.25;
    esp_simulate(dt);
    double render = 0, encode = 0, xfer = 0, send = 0;
    double workStart = CACurrentMediaTime();
    NSString *modeNow = gMode ?: @"";
    if ([modeNow isEqualToString:@"layers"]) esp_layers_frame();
    else if ([modeNow isEqualToString:@"image"]) esp_image_frame(&render, &encode, &xfer);
    else if ([modeNow isEqualToString:@"canvas"]) esp_canvas_frame(&send);
    double workMs = (CACurrentMediaTime() - workStart) * 1000.0;
    double draw = workMs;
    if ([modeNow isEqualToString:@"image"]) draw = render + encode + xfer;
    else if ([modeNow isEqualToString:@"canvas"]) draw = gJsDrawMs > 0 ? gJsDrawMs : send;
    gStatFrames += 1;
    gStatDrawSum += draw;
    gStatRenderSum += render;
    gStatEncodeSum += encode;
    gStatXferSum += xfer;
    gStatSendSum += send;
    gFrames++;
    double window = now - gStatStart;
    if (window >= 1.0) {
        gFootprintMB = jinsb_phys_footprint_mb();
        if (gFootprintMB > ESP_FOOTPRINT_LIMIT_MB) {
            rl_log(@"[espdemo] memory footprint %d MB exceeds safety limit %d MB: stopping demo", gFootprintMB, ESP_FOOTPRINT_LIMIT_MB);
            esp_stop_internal();
            return;
        }
        double measuredFps = gStatFrames / window;
        if (measuredFps <= 0) measuredFps = 0.001;
        if ([modeNow isEqualToString:@"canvas"]) {
            esp_canvas_poll_title();
            double jsF = gJsFps > 0 ? gJsFps : measuredFps;
            double jsD = gJsN > 0 ? gJsDrawMs : (gStatSendSum / gStatFrames);
            gFPS = jsF;
            gFrameMs = 1000.0 / jsF;
            gDrawMs = jsD;
            gLoopFps = measuredFps;
            gSendMs = gStatSendSum / gStatFrames;
        } else {
            gFPS = measuredFps;
            gFrameMs = 1000.0 / measuredFps;
            gDrawMs = gStatDrawSum / gStatFrames;
            gLoopFps = measuredFps;
            gRenderMs = gStatRenderSum / gStatFrames;
            gEncodeMs = gStatEncodeSum / gStatFrames;
            gXferMs = gStatXferSum / gStatFrames;
            gSendMs = gStatSendSum / gStatFrames;
        }
        if ([gMode isEqualToString:@"layers"]) {
            esp_layers_update_stats_label();
            int layers = (int)(gLayerBoxes.count + gLayerSnaps.count + gLayerNames.count + gLayerHpBgs.count + gLayerHpFills.count + (gLayerStatsLabel ? 1 : 0));
            rl_log(@"[espdemo] mode=layers fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d primitives=%d layers=%d",
                  gFPS, gFrameMs, gDrawMs, gEntities, gEntities * 5 + (gShowStats ? 1 : 0), layers);
        } else if ([gMode isEqualToString:@"image"]) {
            rl_log(@"[espdemo] mode=image fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d render_ms=%.2f encode_ms=%.2f xfer_ms=%.2f png_bytes=%lu scale=%.2f",
                  gFPS, gFrameMs, gDrawMs, gEntities, gRenderMs, gEncodeMs, gXferMs, gLastPNGBytes, gImageScale);
        } else {
            rl_log(@"[espdemo] mode=canvas fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d loop_fps=%.1f js_fps=%.1f js_draw_ms=%.2f send_ms=%.2f dropped_sends=%lu",
                  gFPS, gFrameMs, gDrawMs, gEntities, gLoopFps, gJsFps, gJsDrawMs, gSendMs, gDroppedSends);
        }
        gStatStart = now;
        gStatFrames = 0;
        gStatDrawSum = 0;
        gStatRenderSum = 0;
        gStatEncodeSum = 0;
        gStatXferSum = 0;
        gStatSendSum = 0;
    }
    }
}

// ---------------- status / control ----------------
static NSMutableDictionary *esp_status_dict(void) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"running"] = @(gRunning ? YES : NO);
    d[@"mode"] = gMode ?: @"";
    d[@"requestedMode"] = gRequestedMode ?: @"";
    d[@"entities"] = @(gEntities);
    d[@"targetFps"] = @(gTargetFPS);
    d[@"stats"] = @(gShowStats ? YES : NO);
    d[@"fps"] = @(gFPS);
    d[@"frame_ms"] = @(gFrameMs);
    d[@"draw_ms"] = @(gDrawMs);
    d[@"loop_fps"] = @(gLoopFps);
    d[@"render_ms"] = @(gRenderMs);
    d[@"encode_ms"] = @(gEncodeMs);
    d[@"xfer_ms"] = @(gXferMs);
    d[@"send_ms"] = @(gSendMs);
    d[@"js_fps"] = @(gJsFps);
    d[@"js_draw_ms"] = @(gJsDrawMs);
    d[@"js_n"] = @(gJsN);
    d[@"png_bytes"] = @(gLastPNGBytes);
    d[@"image_scale"] = @(gImageScale);
    d[@"canvas_ready"] = @(gCanvasReady ? YES : NO);
    d[@"canvas_title_age_ms"] = gLastTitleChange > 0 ? @((CACurrentMediaTime() - gLastTitleChange) * 1000.0) : @(-1);
    d[@"canvas_error"] = gCanvasError ?: @"";
    d[@"fallback"] = gFallbackNote ?: @"";
    d[@"lastError"] = gLastError ?: @"";
    d[@"frames"] = @(gFrames);
    d[@"dropped_sends"] = @(gDroppedSends);
    d[@"send_ewma_ms"] = @(gSendEwmaMs);
    d[@"footprint_mb"] = @(gFootprintMB);
    d[@"footprint_limit_mb"] = @(ESP_FOOTPRINT_LIMIT_MB);
    d[@"sceneImplemented"] = @NO;
    if (gWin && gRoot) {
        @try {
            RLProxy *wp = rl_as_proxy(gWin);
            NSString *probeTarget = nil;
            BOOL remoteProbeNil = esp_probe_remote_hit_test(gWin, &probeTarget);
            BOOL localProbeNil = YES;
            @try {
                localProbeNil = ([gWin hitTest:CGPointMake(CGRectGetMidX(gBounds), CGRectGetMidY(gBounds)) withEvent:nil] == nil);
            } @catch (id e) {}
            BOOL webviewInteraction = gCanvasWebView ? (BOOL)gCanvasWebView.userInteractionEnabled : NO;
            BOOL webviewScrollEnabled = NO;
            if (gCanvasWebView) {
                @try { UIScrollView *sv = gCanvasWebView.scrollView; webviewScrollEnabled = sv ? (BOOL)sv.scrollEnabled : NO; } @catch (id e) {}
            }
            d[@"window"] = @{
                @"id": [NSString stringWithFormat:@"0x%llx", (unsigned long long)(wp ? wp.remote : 0)],
                @"class": gWinRemoteClass ?: (gWinIsPassive ? @"AXUIPassiveWindow" : @"EspDemoWindow"),
                @"remoteClass": gWinRemoteClass ?: @"",
                @"isAXUIPassiveWindow": @(gWinIsPassive ? YES : NO),
                @"forcedHitTestNil": @(gWinForcedHitTestNil ? YES : NO),
                @"hitTestNil": @(remoteProbeNil ? YES : NO),
                @"hitTestRemoteNil": @(remoteProbeNil ? YES : NO),
                @"hitTestLocalNil": @(localProbeNil ? YES : NO),
                @"hitTestTarget": probeTarget ?: @"?",
                @"hitTestImpl": [NSString stringWithFormat:@"0x%llx", (unsigned long long)gWinHitTestIMP],
                @"uiWindowHitTestImpl": [NSString stringWithFormat:@"0x%llx", (unsigned long long)gUIWindowHitTestIMP],
                @"ignoresHitTestIvar": @(gWinHasIgnoresHitTestIvar ? YES : NO),
                @"level": @((double)gWin.windowLevel),
                @"hidden": @((BOOL)gWin.hidden),
                @"userInteractionEnabled": @((BOOL)gWin.userInteractionEnabled),
                @"rootUserInteractionEnabled": @((BOOL)gRoot.userInteractionEnabled),
                @"webviewUserInteractionEnabled": @(webviewInteraction),
                @"webviewScrollEnabled": @(webviewScrollEnabled),
            };
        } @catch (id e) {
            d[@"window"] = @{};
        }
    } else {
        d[@"window"] = @{};
    }
    d[@"modes"] = @[
        @{@"name": @"canvas", @"available": @YES, @"note": @"WKWebView + HTML canvas; falls back to layers if WebKit cannot be loaded in SpringBoard"},
        @{@"name": @"layers", @"available": @YES, @"note": @"per-entity SpringBoard UIView/UILabel/CAShapeLayer updated via the pump every frame"},
        @{@"name": @"image", @"available": @YES, @"note": @"app-side CoreGraphics bitmap + PNG, one CALayer.contents update per frame (Bridge NSData limit 256 KiB; auto-downscales)"},
        @{@"name": @"scene", @"available": @NO, @"implemented": @NO, @"note": @"未実装（調査のみ） / NOT IMPLEMENTED (investigation-only stub; MilkyWay-type scene hosting is planned; see ESPDEMO.md)"},
    ];
    return d;
}

static void esp_stop_internal(void) {
    esp_cancel_timer();
    esp_mode_cleanup();
    @try { if (gWin) gWin.hidden = YES; } @catch (id e) {}
    gRunning = NO;
    gFPS = 0; gFrameMs = 0; gDrawMs = 0; gLoopFps = 0;
    rl_log(@"[espdemo] stop");
}

NSDictionary *esp_demo_status(void) {
    esp_init_defaults();
    return esp_status_dict();
}

static int esp_start_internal(NSString *mode, BOOL *fallback) {
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        esp_set_error(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return -1;
    }
    if (!gMode) {
        BOOL fb = NO;
        if (!esp_mode_start(mode, &fb)) return -1;
        esp_init_entities_range(0, gEntities);
        if (fallback) *fallback = fb;
        if ([gMode isEqualToString:@"layers"]) esp_layers_apply_count();
        gRunning = YES;
        esp_reset_stats();
        esp_schedule_timer();
        rl_log(@"[espdemo] start mode=%@ requested=%@ entities=%d target_fps=%d stats=%d%@%@",
              gMode ?: @"?", mode ?: @"?", gEntities, gTargetFPS, gShowStats ? 1 : 0,
              gFallbackNote.length ? @" fallback=" : @"", gFallbackNote ?: @"");
        return 0;
    }
    return 0;
}

static void esp_apply_prefs_and_start(void) {
    NSString *mode = rl_pref_string("EspDemo", "mode");
    if (![mode isKindOfClass:NSString.class] || !mode.length) mode = @"canvas";
    mode = mode.lowercaseString;
    int entities = (int)rl_pref_double("EspDemo", "entities");
    if (entities <= 0) entities = ESP_DEFAULT_ENTITIES;
    int fps = (int)rl_pref_double("EspDemo", "fps");
    if (fps <= 0) fps = ESP_DEFAULT_FPS;
    BOOL stats = rl_pref_bool("EspDemo", "stats");
    NSDictionary *args = @{@"enabled": @YES, @"mode": mode, @"entities": @(entities), @"fps": @(fps), @"stats": @(stats)};
    esp_demo_handle(args);
}

static void esp_prefs_changed(void) {
    if (!gRunning) return;
    NSString *mode = rl_pref_string("EspDemo", "mode");
    if (![mode isKindOfClass:NSString.class] || !mode.length) mode = gRequestedMode ?: @"canvas";
    mode = mode.lowercaseString;
    int entities = (int)rl_pref_double("EspDemo", "entities");
    if (entities <= 0) entities = gEntities;
    int fps = (int)rl_pref_double("EspDemo", "fps");
    if (fps <= 0) fps = gTargetFPS;
    BOOL stats = rl_pref_bool("EspDemo", "stats");
    NSDictionary *args = @{@"enabled": @YES, @"mode": mode, @"entities": @(entities), @"fps": @(fps), @"stats": @(stats)};
    esp_demo_handle(args);
}

__attribute__((constructor)) static void espdemo_ctor(void) {
    esp_init_defaults();
    rl_log(@"[espdemo] EspDemo tweak loaded (g_rl_ready=%d)", g_rl_ready);
    @try {
        rl_pref_changed("EspDemo", ^{ esp_prefs_changed(); });
        if (rl_pref_bool("EspDemo", "autoStart")) {
            rl_log(@"[espdemo] autoStart is on: starting dummy ESP demo");
            dispatch_async(rl_tweak_queue(), ^{
                @try { esp_apply_prefs_and_start(); }
                @catch (id e) { rl_log(@"[espdemo] autoStart exception: %@", e); }
            });
        }
    } @catch (id e) {
        rl_log(@"[espdemo] constructor exception: %@", e);
    }
}

int esp_demo_start(void) {
    if (g_rl_ready == 0) return -1;
    NSDictionary *r = esp_demo_handle(@{@"enabled": @YES});
    return [r[@"ok"] boolValue] ? 0 : -1;
}

int esp_demo_stop(void) {
    esp_stop_internal();
    return 0;
}

NSDictionary *esp_demo_handle(NSDictionary *arguments) {
    esp_init_defaults();
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        return @{@"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first (or run_action inject)", @"running": @(gRunning ? YES : NO), @"injected": @NO};
    }
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    gLastError = nil;
    NSString *modeArg = nil;
    if ([arguments[@"mode"] isKindOfClass:NSString.class]) {
        modeArg = [(NSString *)arguments[@"mode"] lowercaseString];
        if (![modeArg isEqualToString:@"canvas"] && ![modeArg isEqualToString:@"layers"] &&
            ![modeArg isEqualToString:@"image"] && ![modeArg isEqualToString:@"scene"]) {
        return @{@"ok": @NO, @"error": @"mode must be one of: canvas, layers, image, scene (scene is NOT IMPLEMENTED / investigation-only)", @"requestedMode": modeArg, @"running": @(gRunning ? YES : NO), @"mode": gMode ?: @""};
        }
    if ([modeArg isEqualToString:@"scene"]) {
        NSString *note = @"scene mode is NOT IMPLEMENTED (未実装・調査のみ): it is only an investigation stub in this build; use canvas, layers or image (MilkyWay-type scene hosting: see ESPDEMO.md)";
        gLastError = note;
        rl_log(@"[espdemo] scene mode requested (not implemented / investigation-only): %@", note);
        NSMutableDictionary *d = [esp_status_dict() mutableCopy];
        d[@"ok"] = @NO;
        d[@"error"] = note;
        d[@"message"] = @"未実装（調査のみ）: scene モードはまだ描画されません。canvas / layers / image を使ってください。";
        d[@"requestedMode"] = @"scene";
        d[@"investigation"] = @YES;
        d[@"unimplemented"] = @YES;
        d[@"implemented"] = @NO;
        d[@"status"] = @"unimplemented";
        return d;
    }
    }
    BOOL haveEnabled = arguments[@"enabled"] != nil && ![arguments[@"enabled"] isKindOfClass:NSNull.class];
    BOOL haveConfig = modeArg.length || (arguments[@"entities"] != nil && ![arguments[@"entities"] isKindOfClass:NSNull.class]) ||
                      (arguments[@"fps"] != nil && ![arguments[@"fps"] isKindOfClass:NSNull.class]) ||
                      (arguments[@"stats"] != nil && ![arguments[@"stats"] isKindOfClass:NSNull.class]);
    BOOL currently = gRunning;
    BOOL enabled = haveEnabled ? esp_bool_arg(arguments[@"enabled"], currently) : (currently || haveConfig);
    if (!enabled) {
        if (gRunning) esp_stop_internal();
        NSMutableDictionary *d = [esp_status_dict() mutableCopy];
        d[@"stopped"] = @YES;
        return d;
    }
    // ---- configuration ----
    if (modeArg.length) gRequestedMode = modeArg;
    if (!gRequestedMode.length) gRequestedMode = @"canvas";
    BOOL entitiesChanged = NO;
    if (arguments[@"entities"] != nil && ![arguments[@"entities"] isKindOfClass:NSNull.class]) {
        int n = (int)esp_int_arg(arguments[@"entities"], gEntities);
        if (n < 1) n = 1;
        if (n > ESP_MAX_ENTITIES) n = ESP_MAX_ENTITIES;
        if (n != gEntities) {
            int old = gEntities;
            gEntities = n;
            entitiesChanged = YES;
            if (gRunning && gEntsReady && n > old) esp_init_entities_range(old, n);
        }
    }
    if (gEntities <= 0) gEntities = ESP_DEFAULT_ENTITIES;
    BOOL fpsChanged = NO;
    if (arguments[@"fps"] != nil && ![arguments[@"fps"] isKindOfClass:NSNull.class]) {
        int f = (int)esp_int_arg(arguments[@"fps"], gTargetFPS);
        if (f < 5) f = 5;
        if (f > 120) f = 120;
        if (f != gTargetFPS) { gTargetFPS = f; fpsChanged = YES; }
    }
    if (gTargetFPS <= 0) gTargetFPS = ESP_DEFAULT_FPS;
    if (arguments[@"stats"] != nil && ![arguments[@"stats"] isKindOfClass:NSNull.class]) {
        gShowStats = esp_bool_arg(arguments[@"stats"], gShowStats);
    }
    NSMutableDictionary *d = nil;
    if (!gRunning) {
        BOOL fb = NO;
        if (esp_start_internal(gRequestedMode, &fb) != 0) {
            d = [esp_status_dict() mutableCopy];
            d[@"ok"] = @NO;
            d[@"error"] = gLastError ?: @"esp_demo could not start";
            return d;
        }
    } else {
        // running: apply live changes / restart on mode change
        BOOL modeChanged = modeArg.length && ![modeArg isEqualToString:(gMode ?: @"")];
        if (modeChanged && [gMode isEqualToString:@"layers"] && gFallbackNote.length && [modeArg isEqualToString:@"canvas"]) {
            modeChanged = NO;       // already fell back from canvas; do not retry every call
        }
        if (modeChanged) {
            esp_mode_cleanup();
            BOOL fb = NO;
            if (!esp_mode_start(modeArg, &fb)) {
                gRunning = NO;
                d = [esp_status_dict() mutableCopy];
                d[@"ok"] = @NO;
                d[@"error"] = gLastError ?: @"mode switch failed";
                return d;
            }
            if ([gMode isEqualToString:@"layers"]) esp_layers_apply_count();
            esp_reset_stats();
            rl_log(@"[espdemo] mode switched: requested=%@ actual=%@%@%@", modeArg, gMode ?: @"?", gFallbackNote.length ? @" fallback=" : @"", gFallbackNote ?: @"");
        } else if (entitiesChanged && [gMode isEqualToString:@"layers"]) {
            esp_layers_apply_count();
        }
        if (fpsChanged) esp_schedule_timer();
    }
    if (!gRunning) gRunning = YES;
    d = [esp_status_dict() mutableCopy];
    return d;
}
