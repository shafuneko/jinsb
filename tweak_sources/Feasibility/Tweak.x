// Feasibility test tweak for jinsb (compiled into the app with:
//     tools/add_tweak.sh tweak_sources/Feasibility Feasibility
// and linked as jinsb/Tweaks/Feasibility/Feasibility_Tweak.s).
//
// It runs inside SpringBoard through jinsb's bridge (its UIView/UIWindow subclasses get twin classes there), and is
// driven at run time by the LAN HTTP server of the app:
//   * feas_square_set(YES/NO): a small draggable/tappable square in its own overlay window (FeasOverlayWindow).
//   * feas_hud_set(YES/NO, engine): a full-screen transparent HUD (WKWebView canvas circles, or CAShapeLayer circles
//     as a fallback) in the same window. The window's -hitTest:withEvent: returns nil everywhere outside the square,
//     so touches pass through to the window below (the current app, or a MilkyWay floating window).
//   * feas_open_float(bundle): asks MilkyWay to launch an app (suspended) and host its scene in a floating window.
//   * feas_probe(): logs window id (SpringBoard object address) / frame / level / hidden / hitTest results /
//     MWWindowView frames.
// The tweak switch in the app ("Feasibility") only decides whether the constructor runs at Inject; when its "autoStart"
// setting is on it enables the square and HUD at once. The HTTP actions call the exported functions directly, so they
// also work when the switch is off, as long as jinsb was injected once.
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <objc/message.h>

extern int g_rl_ready;
extern int g_inj_ready;
extern BOOL rl_tweak_on(NSString *name);
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_cstr(const char *s);
extern void mw_openInWindow(NSString *bundleID);      // tweak_sources/MilkyWay/Tweak.x (not static)

@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);               // Bridge.m: the proxy standing for a SpringBoard object
static uint64_t feas_id(id o) {
    RLProxy *p = rl_as_proxy(o);
    return p ? p.remote : 0;
}

// Minimal WebKit declarations: the class is looked up with NSClassFromString(), never named as a class literal here,
// so this app does not link WebKit and still does not fail when SpringBoard has no WKWebView loaded.
@interface WKWebViewConfiguration : NSObject
+ (instancetype)alloc;
- (instancetype)init;
@end
@interface WKWebView : UIView
+ (instancetype)alloc;
- (instancetype)initWithFrame:(CGRect)frame configuration:(WKWebViewConfiguration *)configuration;
- (void)loadHTMLString:(NSString *)string baseURL:(NSURL *)baseURL;
- (void)evaluateJavaScript:(NSString *)javaScriptString completionHandler:(void (^)(id result, NSError *error))completionHandler;
@property (nonatomic, readonly, strong) UIScrollView *scrollView;
@end

@class FeasOverlayWindow, FeasSquareView, FeasHudView;
static FeasOverlayWindow *gFeasWindow;
static FeasSquareView *gFeasSquare;
static FeasHudView *gFeasHud;
static NSString *gFeasHudEngine;
static int gFeasTaps, gFeasDrags;
static NSString *gFeasLastFloat, *gFeasLastFloatStatus, *gFeasLastError;

static NSString *feas_rect(CGRect r) {
    return [NSString stringWithFormat:@"{{%.1f,%.1f},{%.1f,%.1f}}", r.origin.x, r.origin.y, r.size.width, r.size.height];
}

// ---------------- the draggable square ----------------
@interface FeasSquareView : UIView {
    UILabel *_label;
}
- (void)feasPan:(UIPanGestureRecognizer *)g;
- (void)feasTap:(UITapGestureRecognizer *)g;
@end

@implementation FeasSquareView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor colorWithRed:1.0 green:0.45 blue:0.05 alpha:0.92];
        self.layer.cornerRadius = 16.0;
        self.layer.masksToBounds = YES;
        _label = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, frame.size.width, frame.size.height)];
        _label.text = @"FEAS";
        _label.textColor = [UIColor whiteColor];
        _label.textAlignment = NSTextAlignmentCenter;
        _label.font = [UIFont boldSystemFontOfSize:13.0];
        _label.numberOfLines = 2;
        _label.userInteractionEnabled = NO;
        [self addSubview:_label];
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(feasPan:)];
        [self addGestureRecognizer:pan];
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(feasTap:)];
        [self addGestureRecognizer:tap];
    }
    return self;
}
- (void)feasTap:(UITapGestureRecognizer *)g {
    (void)g;
    gFeasTaps++;
    _label.text = [NSString stringWithFormat:@"FEAS\n%d", gFeasTaps];
    CGRect f = self.frame;
    NSLog(@"[feas] square tapped #%d frame=%@", gFeasTaps, feas_rect(f));
}
- (void)feasPan:(UIPanGestureRecognizer *)g {
    UIGestureRecognizerState st = g.state;
    UIView *sv = self.superview;
    CGPoint t = [g translationInView:sv];
    [g setTranslation:CGPointZero inView:sv];
    CGPoint c = self.center;
    c.x += t.x; c.y += t.y;
    self.center = c;
    if (st == UIGestureRecognizerStateBegan) {
        gFeasDrags++;
        NSLog(@"[feas] square drag begin #%d", gFeasDrags);
    } else if (st == UIGestureRecognizerStateEnded || st == UIGestureRecognizerStateCancelled) {
        NSLog(@"[feas] square drag end #%d frame=%@", gFeasDrags, feas_rect(self.frame));
    }
}
@end

// ---------------- the full-screen transparent HUD ----------------
static NSString *feas_hud_html(void) {
    return @"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'>"
           @"<style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh;background:transparent}</style>"
           @"</head><body><canvas id='c'></canvas><script>"
           @"var c=document.getElementById('c'),g=c.getContext('2d');"
           @"function fit(){var r=window.devicePixelRatio||1;c.width=Math.floor(innerWidth*r);c.height=Math.floor(innerHeight*r);g.setTransform(r,0,0,r,0,0);}fit();window.addEventListener('resize',fit);"
           @"var C=['#ff9f0a','#0a84ff','#30d158','#bf5af2','#ff375f','#64d2ff'],B=[];"
           @"for(var i=0;i<10;i++){B.push({x:Math.random()*innerWidth,y:Math.random()*innerHeight,vx:(Math.random()-.5)*160,vy:(Math.random()-.5)*160,r:26+Math.random()*44,c:C[i%C.length]});}"
           @"function f(){g.clearRect(0,0,innerWidth,innerHeight);for(var i=0;i<B.length;i++){var b=B[i];b.x+=b.vx/60;b.y+=b.vy/60;"
           @"if(b.x<b.r||b.x>innerWidth-b.r)b.vx=-b.vx;if(b.y<b.r||b.y>innerHeight-b.r)b.vy=-b.vy;"
           @"g.globalAlpha=.55;g.fillStyle=b.c;g.beginPath();g.arc(b.x,b.y,b.r,0,6.2832);g.fill();}requestAnimationFrame(f);}"
           @"requestAnimationFrame(f);window.__feasReady=true;document.title='feas-hud';"
           @"</script></body></html>";
}

static void feas_js_check(WKWebView *wv, double delay, NSString *tag) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        @try {
            [wv evaluateJavaScript:@"(window.__feasReady===true?'ready':'not-ready')+' canvas='+(document.querySelector('canvas')?1:0)+' title='+document.title"
                 completionHandler:^(id result, NSError *error) {
                NSLog(@"[feas] hud wkwebview js check %@: result=%@ error=%@", tag, result ?: @"nil", error ?: @"nil");
            }];
        } @catch (id e) { NSLog(@"[feas] hud wkwebview js check %@ exception: %@", tag, e); }
    });
}

@interface FeasHudView : UIView {
    id _webView;
}
- (BOOL)feasInstallWebViewWithHTML:(NSString *)html;
- (void)feasInstallShapes;
@end

@implementation FeasHudView
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.opaque = NO;
        self.userInteractionEnabled = NO;         // touches never stop here
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    }
    return self;
}
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    return nil;                                   // the HUD is transparent to touches
}
- (BOOL)feasInstallWebViewWithHTML:(NSString *)html {
    Class wkClass = NSClassFromString(@"WKWebView"), cfgClass = NSClassFromString(@"WKWebViewConfiguration");
    if (!wkClass || !cfgClass) {
        NSLog(@"[feas] hud: WKWebView/WKWebViewConfiguration missing in SpringBoard (webview=%d config=%d)", wkClass != nil, cfgClass != nil);
        return NO;
    }
    WKWebViewConfiguration *cfg = [[(WKWebViewConfiguration *)(id)cfgClass alloc] init];
    if (!cfg) { NSLog(@"[feas] hud: WKWebViewConfiguration could not be made"); return NO; }
    WKWebView *wv = [[(WKWebView *)(id)wkClass alloc] initWithFrame:self.bounds configuration:cfg];
    if (!wv) { NSLog(@"[feas] hud: WKWebView -initWithFrame:configuration: returned nil"); return NO; }
    wv.frame = self.bounds;
    wv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    wv.opaque = NO;
    wv.backgroundColor = [UIColor clearColor];
    wv.scrollView.backgroundColor = [UIColor clearColor];
    wv.scrollView.opaque = NO;
    wv.scrollView.scrollEnabled = NO;
    wv.scrollView.userInteractionEnabled = NO;
    wv.userInteractionEnabled = NO;
    [self addSubview:wv];
    _webView = wv;
    [wv loadHTMLString:html baseURL:nil];
    NSLog(@"[feas] hud wkwebview: created frame=%@ (canvas circles in HTML; userInteractionEnabled=NO)", feas_rect(self.bounds));
    feas_js_check(wv, 1.5, @"1.5s");
    feas_js_check(wv, 3.5, @"3.5s");
    return YES;
}
- (void)feasInstallShapes {
    CGRect b = self.bounds;
    UIColor *colors[6] = {
        [UIColor colorWithRed:1.0 green:0.62 blue:0.04 alpha:1.0], [UIColor colorWithRed:0.04 green:0.52 blue:1.0 alpha:1.0],
        [UIColor colorWithRed:0.19 green:0.82 blue:0.35 alpha:1.0], [UIColor colorWithRed:0.75 green:0.35 blue:0.95 alpha:1.0],
        [UIColor colorWithRed:1.0 green:0.22 blue:0.37 alpha:1.0], [UIColor colorWithRed:0.39 green:0.82 blue:1.0 alpha:1.0],
    };
    for (int i = 0; i < 8; i++) {
        CGFloat d = 52 + (i % 3) * 20;
        CGFloat x = 24 + (i * 113) % (int)MAX(1.0, b.size.width - d - 48);
        CGFloat y = 90 + (i * 197) % (int)MAX(1.0, b.size.height - d - 180);
        UIView *c = [[UIView alloc] initWithFrame:CGRectMake(x, y, d, d)];
        c.backgroundColor = colors[i % 6];
        c.layer.cornerRadius = d / 2.0;
        c.alpha = 0.55;
        c.userInteractionEnabled = NO;
        [self addSubview:c];
        CGPoint to = CGPointMake(i % 2 ? x + 70 : x - 50, i % 3 ? y + 120 : y - 80);
        if (to.x < d / 2) to.x = d / 2;
        if (to.y < d / 2) to.y = d / 2;
        if (to.x > b.size.width - d / 2) to.x = b.size.width - d / 2;
        if (to.y > b.size.height - d / 2) to.y = b.size.height - d / 2;
        [UIView animateWithDuration:1.6 + 0.2 * i delay:0.08 * i options:(UIViewAnimationOptionRepeat | UIViewAnimationOptionAutoreverse | UIViewAnimationOptionAllowUserInteraction) animations:^{
            c.center = to;
        } completion:nil];
    }
    NSLog(@"[feas] hud shapes: 8 CAShapeLayer-style circle views frame=%@ (userInteractionEnabled=NO)", feas_rect(b));
}
@end

// ---------------- the overlay window ----------------
static UIWindowScene *feas_active_window_scene(void) {
    UIApplication *app = [UIApplication sharedApplication];
    if ([app respondsToSelector:@selector(windowSceneManager)]) {
        id manager = [(id)app performSelector:@selector(windowSceneManager)];
        for (NSString *name in @[@"activeDisplayWindowScene", @"embeddedDisplayWindowScene"]) {
            SEL sel = NSSelectorFromString(name);
            if (manager && [manager respondsToSelector:sel]) {
                id sc = [(id)manager performSelector:sel];
                if ([sc isKindOfClass:[UIWindowScene class]]) return (UIWindowScene *)sc;
            }
        }
    }
    Class sbScene = NSClassFromString(@"SBWindowScene");
    UIWindowScene *best = nil; NSInteger bestScore = -1;
    for (UIScene *s in app.connectedScenes) {
        if (![s isKindOfClass:[UIWindowScene class]]) continue;
        NSInteger score = (sbScene && [s isKindOfClass:sbScene] ? 2 : 0) + (s.activationState == UISceneActivationStateForegroundActive ? 1 : 0);
        if (score > bestScore) { bestScore = score; best = (UIWindowScene *)s; }
    }
    return best;
}

@interface FeasOverlayWindow : UIWindow
@end
@implementation FeasOverlayWindow
- (instancetype)init {
    UIWindowScene *scene = feas_active_window_scene();
    if (scene) self = [super initWithWindowScene:scene]; else self = [super initWithFrame:[UIScreen mainScreen].bounds];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.opaque = NO;
        self.windowLevel = UIWindowLevelAlert + 5;
        self.hidden = NO;
    }
    return self;
}
// Nil everywhere outside the square: UIKit then hands the touch to the next window below (app or MilkyWay window).
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)event;
    FeasSquareView *sq = gFeasSquare;
    if (sq && !sq.hidden && sq.alpha > 0.01 && CGRectContainsPoint(sq.frame, point)) return sq;
    return nil;
}
@end

static NSDictionary *feas_window_info(void) {
    if (!gFeasWindow) return nil;
    return @{ @"window_id": [NSString stringWithFormat:@"0x%llx", (unsigned long long)feas_id(gFeasWindow)], @"frame": feas_rect(gFeasWindow.frame), @"bounds": feas_rect(gFeasWindow.bounds),
              @"level": @((double)gFeasWindow.windowLevel), @"hidden": @((BOOL)gFeasWindow.hidden), @"alpha": @((double)gFeasWindow.alpha), @"class": @"FeasOverlayWindow" };
}

static FeasOverlayWindow *feas_ensure_window(void) {
    if (gFeasWindow) return gFeasWindow;
    FeasOverlayWindow *w = [[FeasOverlayWindow alloc] init];
    if (!w) { NSLog(@"[feas] overlay window could not be created"); gFeasLastError = @"overlay window could not be created"; return nil; }
    UIWindowScene *ws = w.windowScene;
    w.frame = ws ? ws.screen.bounds : [UIScreen mainScreen].bounds;
    w.hidden = NO;
    gFeasWindow = w;
    NSLog(@"[feas] overlay window created: window_id=0x%llx frame=%@ level=%.0f hidden=%d scene=%@", (unsigned long long)feas_id(w), feas_rect(w.frame), (double)w.windowLevel, (int)w.hidden, ws ?: @"nil");
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (!gFeasWindow) return;
        NSLog(@"[feas] overlay window after 0.5s: window_id=0x%llx frame=%@ level=%.0f hidden=%d alpha=%.2f", (unsigned long long)feas_id(gFeasWindow), feas_rect(gFeasWindow.frame), (double)gFeasWindow.windowLevel, (int)gFeasWindow.hidden, (double)gFeasWindow.alpha);
    });
    return w;
}

static void feas_cleanup_window(void) {
    if (gFeasSquare || gFeasHud || !gFeasWindow) return;
    gFeasWindow.hidden = YES;
    gFeasWindow = nil;
    NSLog(@"[feas] overlay window hidden (no square and no HUD left)");
}

// ---------------- exported actions (called by HTTP.m on rl_tweak_queue) ----------------
NSDictionary *feas_status(void) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"bridge_ready"] = @(g_rl_ready != 0);
    d[@"injected"] = @(g_inj_ready != 0);
    d[@"feasibility_tweak_on"] = @(rl_tweak_on(@"Feasibility"));
    d[@"milkyway_tweak_on"] = @(rl_tweak_on(@"MilkyWay"));
    d[@"overlay"] = @(gFeasWindow != nil);
    NSDictionary *wi = feas_window_info(); if (wi) d[@"window"] = wi;
    if (gFeasSquare) d[@"square"] = @{ @"frame": feas_rect(gFeasSquare.frame), @"hidden": @((BOOL)gFeasSquare.hidden), @"taps": @(gFeasTaps), @"drags": @(gFeasDrags) };
    if (gFeasHud) d[@"hud"] = @{ @"engine": gFeasHudEngine ?: @"?", @"frame": feas_rect(gFeasHud.frame), @"user_interaction_enabled": @((BOOL)gFeasHud.userInteractionEnabled) };
    d[@"wkwebview_loaded_in_springboard"] = @(NSClassFromString(@"WKWebView") != nil);
    d[@"last_float_bundle"] = gFeasLastFloat ?: @"";
    d[@"last_float_status"] = gFeasLastFloatStatus ?: @"";
    d[@"last_error"] = gFeasLastError ?: @"";
    return d;
}

NSDictionary *feas_square_set(BOOL on) {
    if (g_rl_ready == 0) return @{ @"ok": @NO, @"error": @"bridge is not ready (tap Inject on the Log tab first)" };
    @try {
        if (on) {
            FeasOverlayWindow *w = feas_ensure_window();
            if (!w) return @{ @"ok": @NO, @"error": @"overlay window could not be created" };
            if (!gFeasSquare) {
                CGRect b = w.bounds; CGFloat side = 84, x = 32, y = b.size.height * 0.22;
                gFeasSquare = [[FeasSquareView alloc] initWithFrame:CGRectMake(x, y, side, side)];
                [w addSubview:gFeasSquare];
            }
            gFeasSquare.hidden = NO;
            [w bringSubviewToFront:gFeasSquare];
            NSLog(@"[feas] square on: frame=%@ window_id=0x%llx (tap or drag me)", feas_rect(gFeasSquare.frame), (unsigned long long)feas_id(w));
        } else if (gFeasSquare) {
            [gFeasSquare removeFromSuperview];
            gFeasSquare = nil;
            NSLog(@"[feas] square off");
            feas_cleanup_window();
        }
    } @catch (id e) {
        gFeasLastError = [NSString stringWithFormat:@"square: %@", e];
        NSLog(@"[feas] square exception: %@", e);
        return @{ @"ok": @NO, @"error": gFeasLastError };
    }
    return feas_status();
}

static NSString *feas_norm_engine(NSString *e) {
    NSString *s = [e isKindOfClass:NSString.class] ? e.lowercaseString : @"";
    if ([s isEqualToString:@"shapes"] || [s isEqualToString:@"shape"] || [s isEqualToString:@"layers"]) return @"shapes";
    if ([s isEqualToString:@"webview"] || [s isEqualToString:@"wkwebview"] || [s isEqualToString:@"wk"] || [s isEqualToString:@"web"]) return @"webview";
    return @"auto";
}

NSDictionary *feas_hud_set(BOOL on, NSString *engine) {
    if (g_rl_ready == 0) return @{ @"ok": @NO, @"error": @"bridge is not ready (tap Inject on the Log tab first)" };
    @try {
        if (!on) {
            if (gFeasHud) { [gFeasHud removeFromSuperview]; gFeasHud = nil; gFeasHudEngine = nil; NSLog(@"[feas] hud off"); }
            feas_cleanup_window();
            return feas_status();
        }
        NSString *req = feas_norm_engine(engine);
        FeasOverlayWindow *w = feas_ensure_window();
        if (!w) return @{ @"ok": @NO, @"error": @"overlay window could not be created" };
        if (gFeasHud) { [gFeasHud removeFromSuperview]; gFeasHud = nil; gFeasHudEngine = nil; }
        BOOL wkLoaded = NSClassFromString(@"WKWebView") != nil;
        BOOL wantWeb = [req isEqualToString:@"webview"] || ([req isEqualToString:@"auto"] && wkLoaded);
        NSString *actual = nil, *note = nil;
        FeasHudView *hud = [[FeasHudView alloc] initWithFrame:w.bounds];
        if (wantWeb) {
            if (!wkLoaded && [req isEqualToString:@"webview"]) {
                NSString *path = @"/System/Library/Frameworks/WebKit.framework/WebKit";
                uint64_t h = rl_c("dlopen", 2, rl_cstr(path.UTF8String), 1ull);
                wkLoaded = NSClassFromString(@"WKWebView") != nil;
                note = wkLoaded ? @"WebKit dlopened in SpringBoard" : @"dlopen(WebKit) did not provide WKWebView";
                NSLog(@"[feas] hud: WKWebView was not loaded in SpringBoard; dlopen(WebKit)=0x%llx, WKWebView now %s", h, wkLoaded ? "present" : "still missing");
            }
            if (wkLoaded) {
                @try { if ([hud feasInstallWebViewWithHTML:feas_hud_html()]) actual = @"wkwebview"; else note = note ?: @"WKWebView init returned NO"; }
                @catch (id e) { note = [NSString stringWithFormat:@"WKWebView exception: %@", e]; NSLog(@"[feas] hud: WKWebView exception: %@", e); }
            } else if (!note) note = @"WKWebView class is not loaded in SpringBoard";
        }
        if (!actual) { [hud feasInstallShapes]; actual = @"shapes"; }
        [w addSubview:hud];
        if (gFeasSquare) [w bringSubviewToFront:gFeasSquare];
        gFeasHud = hud; gFeasHudEngine = [actual copy];
        NSLog(@"[feas] hud on: actual=%@ requested=%@ wkwebview_loaded=%d frame=%@%@%@", actual, req, (int)wkLoaded, feas_rect(w.bounds), note ? @" note=" : @"", note ?: @"");
        NSMutableDictionary *d = [feas_status() mutableCopy];
        d[@"ok"] = @YES; d[@"requested_engine"] = req; d[@"actual_engine"] = actual; if (note) d[@"note"] = note;
        return d;
    } @catch (id e) {
        gFeasLastError = [NSString stringWithFormat:@"hud: %@", e];
        NSLog(@"[feas] hud exception: %@", e);
        return @{ @"ok": @NO, @"error": gFeasLastError };
    }
}

NSDictionary *feas_reset(void) {
    @try {
        if (gFeasSquare) { [gFeasSquare removeFromSuperview]; gFeasSquare = nil; }
        if (gFeasHud) { [gFeasHud removeFromSuperview]; gFeasHud = nil; }
        if (gFeasWindow) { gFeasWindow.hidden = YES; gFeasWindow = nil; }
        gFeasHudEngine = nil; gFeasTaps = 0; gFeasDrags = 0; gFeasLastError = nil;
        NSLog(@"[feas] reset: overlay square + HUD removed");
    } @catch (id e) { NSLog(@"[feas] reset exception: %@", e); }
    return feas_status();
}

NSDictionary *feas_set_enabled(BOOL on) {
    if (!on) return feas_reset();
    if (g_rl_ready == 0) return @{ @"ok": @NO, @"error": @"bridge is not ready (tap Inject on the Log tab first)" };
    NSString *engine = rl_pref_string("Feasibility", "hudEngine") ?: @"Auto";
    NSLog(@"[feas] enable: square + HUD (pref hudEngine=%@)", engine);
    feas_square_set(YES);
    return feas_hud_set(YES, engine);
}

static void feas_log_float_windows(NSString *bundle, NSString *when) {
    @try {
        NSArray *wins = rl_find_views("MWWindowView");
        NSMutableString *s = [NSMutableString string];
        for (id o in wins) {
            UIView *v = (UIView *)o; CGRect f = v.frame;
            [s appendFormat:@" {%.0f,%.0f,%.0f,%.0f} hidden=%d inWindow=%d", f.origin.x, f.origin.y, f.size.width, f.size.height, (int)v.hidden, (int)(v.window != nil)];
        }
        NSLog(@"[feas] float check (%@) bundle=%@: MWWindowView count=%lu%@", when, bundle, (unsigned long)wins.count, s);
        gFeasLastFloatStatus = wins.count ? [NSString stringWithFormat:@"MWWindowView count=%lu", (unsigned long)wins.count] : @"no MWWindowView yet";
    } @catch (id e) {
        NSLog(@"[feas] float check (%@) exception: %@", when, e);
        gFeasLastFloatStatus = @"exception";
    }
}

NSDictionary *feas_open_float(NSString *bundle) {
    if (g_rl_ready == 0) return @{ @"ok": @NO, @"error": @"bridge is not ready (tap Inject on the Log tab first)" };
    if (![bundle isKindOfClass:NSString.class] || !bundle.length) return @{ @"ok": @NO, @"error": @"bundle is required" };
    if (!rl_tweak_on(@"MilkyWay")) {
        NSString *m = @"MilkyWay tweak is switched off; enable it in the Tweaks tab, reopen jinsb and Inject";
        gFeasLastFloat = [bundle copy]; gFeasLastFloatStatus = @"error: MilkyWay tweak off"; gFeasLastError = m;
        NSLog(@"[feas] open_float %@: %@", bundle, m);
        return @{ @"ok": @NO, @"error": m };
    }
    gFeasLastFloat = [bundle copy]; gFeasLastFloatStatus = @"requested"; gFeasLastError = nil;
    NSLog(@"[feas] open_float: bundle=%@ -> MilkyWay mw_openInWindow", bundle);
    @try {
        mw_openInWindow(bundle);
    } @catch (id e) {
        gFeasLastFloatStatus = @"exception"; gFeasLastError = [NSString stringWithFormat:@"open_float: %@", e];
        NSLog(@"[feas] open_float exception: %@", e);
        return @{ @"ok": @NO, @"error": gFeasLastError };
    }
    NSString *bid = [bundle copy];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ feas_log_float_windows(bid, @"1.5s"); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ feas_log_float_windows(bid, @"4s"); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(7.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ feas_log_float_windows(bid, @"7s"); });
    return @{ @"ok": @YES, @"bundle": bundle, @"status": @"requested", @"note": @"MilkyWay mw_openInWindow called; read [feas] float check lines in /logs" };
}

NSDictionary *feas_probe(void) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES; d[@"overlay"] = @(gFeasWindow != nil);
    if (gFeasWindow) {
        CGRect wf = gFeasWindow.frame, wb = gFeasWindow.bounds;
        uint64_t wid = feas_id(gFeasWindow); double lvl = gFeasWindow.windowLevel; BOOL hid = gFeasWindow.hidden; double alpha = gFeasWindow.alpha;
        NSLog(@"[feas] probe window: class=FeasOverlayWindow window_id=0x%llx frame=%@ bounds=%@ level=%.0f hidden=%d alpha=%.2f",
              (unsigned long long)wid, feas_rect(wf), feas_rect(wb), lvl, (int)hid, alpha);
        d[@"window"] = @{ @"window_id": [NSString stringWithFormat:@"0x%llx", (unsigned long long)wid], @"frame": feas_rect(wf), @"bounds": feas_rect(wb), @"level": @(lvl), @"hidden": @(hid), @"alpha": @(alpha) };
        NSMutableArray *tests = [NSMutableArray array];
        CGPoint pts[5]; NSString *names[5]; int n = 0;
        if (gFeasSquare) { pts[n] = CGPointMake(CGRectGetMidX(gFeasSquare.frame), CGRectGetMidY(gFeasSquare.frame)); names[n++] = @"square-center"; }
        pts[n] = CGPointMake(CGRectGetMidX(wb), CGRectGetMidY(wb)); names[n++] = @"screen-center";
        pts[n] = CGPointMake(6, 6); names[n++] = @"top-left+6";
        pts[n] = CGPointMake(MAX(6.0, wb.size.width - 6), 6); names[n++] = @"top-right-6";
        pts[n] = CGPointMake(MAX(6.0, wb.size.width - 6), MAX(6.0, wb.size.height - 6)); names[n++] = @"bottom-right-6";
        for (int i = 0; i < n; i++) {
            @try {
                UIView *hit = [gFeasWindow hitTest:pts[i] withEvent:nil];
                NSString *hitName = hit ? [NSString stringWithUTF8String:object_getClassName(hit)] : @"nil";
                BOOL pass = (hit == nil), sqHit = hit && !strcmp(object_getClassName(hit), "FeasSquareView");
                [tests addObject:@{ @"point": names[i], @"x": @(pts[i].x), @"y": @(pts[i].y), @"hit": hitName, @"passthrough": @(pass), @"square_hit": @(sqHit) }];
                NSLog(@"[feas] probe hitTest %@ (%.0f,%.0f): %@ passthrough=%d square=%d", names[i], pts[i].x, pts[i].y, hitName, (int)pass, (int)sqHit);
            } @catch (id e) { NSLog(@"[feas] probe hitTest %@ exception: %@", names[i], e); }
        }
        d[@"hits"] = tests;
        if (gFeasHud) {
            @try {
                CGPoint p = CGPointMake(CGRectGetMidX(wb), CGRectGetMidY(wb));
                UIView *hh = [gFeasHud hitTest:p withEvent:nil];
                NSString *hn = hh ? [NSString stringWithUTF8String:object_getClassName(hh)] : @"nil";
                NSLog(@"[feas] probe hud: engine=%@ frame=%@ hitTest(center)=%@ userInteractionEnabled=%d", gFeasHudEngine ?: @"?", feas_rect(gFeasHud.frame), hn, (int)gFeasHud.userInteractionEnabled);
                d[@"hud"] = @{ @"engine": gFeasHudEngine ?: @"?", @"frame": feas_rect(gFeasHud.frame), @"hit_center": hn, @"user_interaction_enabled": @((BOOL)gFeasHud.userInteractionEnabled) };
            } @catch (id e) { NSLog(@"[feas] probe hud exception: %@", e); }
        }
    } else NSLog(@"[feas] probe: overlay window is not present (use POST /action {\"action\":\"feas_square\"} or \"feas_hud\" first)");

    @try {
        NSArray *mw = rl_find_views("MWWindowView"); NSMutableArray *list = [NSMutableArray array];
        for (id o in mw) {
            UIView *v = (UIView *)o; CGRect f = v.frame; BOOL inWin = v.window != nil;
            [list addObject:@{ @"frame": feas_rect(f), @"hidden": @((BOOL)v.hidden), @"in_window": @(inWin) }];
            NSLog(@"[feas] probe MWWindowView: frame=%@ hidden=%d inWindow=%d", feas_rect(f), (int)v.hidden, (int)inWin);
        }
        d[@"mw_windows"] = list;
        if (!mw.count) NSLog(@"[feas] probe MWWindowView: none");
    } @catch (id e) { NSLog(@"[feas] probe MWWindowView exception: %@", e); }

    @try {
        UIApplication *app = [UIApplication sharedApplication]; NSArray *wins = app.windows; NSMutableArray *list = [NSMutableArray array]; int k = 0;
        for (UIWindow *win in wins) {
            if (k++ >= 16) break;
            NSString *cn = [NSString stringWithUTF8String:object_getClassName(win)];
            CGRect f = win.frame; uint64_t wid = feas_id(win); double wlvl = win.windowLevel; BOOL wh = win.hidden;
            NSLog(@"[feas] probe SB window: %@ window_id=0x%llx frame=%@ level=%.0f hidden=%d", cn ?: @"?", (unsigned long long)wid, feas_rect(f), wlvl, (int)wh);
            [list addObject:@{ @"class": cn ?: @"?", @"window_id": [NSString stringWithFormat:@"0x%llx", (unsigned long long)wid], @"frame": feas_rect(f), @"level": @(wlvl), @"hidden": @(wh) }];
        }
        d[@"springboard_windows"] = list;
    } @catch (id e) { NSLog(@"[feas] probe SpringBoard windows exception: %@", e); }

    NSLog(@"[feas] probe passthrough: hitTest nil outside the square means the overlay window declines the touch and UIKit delivers it to the window below (the current app or a MilkyWay window). Verify by tapping an app control below the HUD, and by tapping/dragging the square.");
    return d;
}

// ---------------- constructor ----------------
%ctor {
    NSLog(@"[feas] Feasibility tweak loaded (g_rl_ready=%d, g_inj_ready=%d)", g_rl_ready, g_inj_ready);
    @try {
        if (rl_pref_bool("Feasibility", "autoStart")) {
            NSLog(@"[feas] autoStart is on: enabling square + HUD");
            dispatch_async(dispatch_get_main_queue(), ^{
                @try { feas_set_enabled(YES); }
                @catch (id e) { NSLog(@"[feas] autoStart exception: %@", e); }
            });
        }
    } @catch (id e) { NSLog(@"[feas] constructor exception: %@", e); }
}
