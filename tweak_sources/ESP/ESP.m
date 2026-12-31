// ESP.m - 荒野行動 ESP overlay for jinsb (see jinsb/ESP.h and ESP.md).
//
// Compiled into jinsb as a self-authored tweak source:
//     tools/add_tweak.sh tweak_sources/ESP ESP
// (plain Objective-C, no Logos/Theos needed; generated arm64e assembly is jinsb/Tweaks/ESP/ESP_*.s).
//
// Rendering is canvas-only (per the owner's requirement): a transparent WKWebView + HTML canvas placed in
// SpringBoard's passive window (AXUIPassiveWindow, _ignoresHitTest=YES; fallback ESPWindow with forced remote
// hitTest/pointInside nil and every subview non-interactive), the same touch-through infrastructure as
// EspDemo. Game data is read read-only inside this app by jinsb/EspProvider.m through the persistent KRW
// engine (carrier=socket); this file only renders it, follows the game screen orientation, handles the
// Tweaks prefs and exposes esp_handle / esp_status / esp_debug to MCP.
//
// Orientation: the overlay window is in portrait coordinates (402x874 points). The game renders landscape
// (camera 2348x1080). With the device held landscape-left (home button right, UIDeviceOrientationLandscapeLeft)
// the raw natural-portrait buffer is the upright game rotated 90 degrees clockwise, so the canvas draws the
// logical upright frame rotated +90 degrees clockwise in portrait coordinates:
//     r=90 : translate(W,0); rotate(+PI/2)     (measured on device with HUD markers)
//     r=270: translate(0,H); rotate(-PI/2)     (home button left)
//     r=180: translate(W,H); rotate(PI)        (upside-down portrait)
//     r=0  : identity                          (portrait)
// The logical frame is 874x402 points for landscape and 402x874 for portrait; the stats header and progress
// line are drawn in logical coordinates so they sit at the physical screen top / bottom edge.
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import "ESP.h"
#import "EspProvider.h"

extern int g_rl_ready;
extern int g_inj_ready;
extern dispatch_queue_t rl_tweak_queue(void);
extern int jinsb_phys_footprint_mb(void);       // Kernel.m: physical footprint of this app in MB

// Bridge helpers used directly (raw remote calls); the HUD/passthrough checks use the same helpers as EspDemo.
extern uint64_t rl_c(const char *function, int nargs, ...);
extern uint64_t rl_fn(const char *name);
extern uint64_t rl_sel(const char *name);
extern NSString *rl_string(uint64_t remoteString);
extern uint64_t rl_class(const char *name);
extern uint64_t rl_cstr(const char *s);
extern void prefs_set(NSString *tweak, NSString *key, id value);
@class RLProxy;
@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);
extern NSString *esp_html(void);

// Minimal WebKit declarations: the classes are looked up with NSClassFromString() (never named as class
// literals), so this app does not link WebKit into SpringBoard and reports a clean error if WebKit is missing.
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
@interface ESPWindow : UIWindow
@end
@implementation ESPWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

@interface ESPRootView : UIView
@end
@implementation ESPRootView
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return nil; }
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event { (void)point; (void)event; return NO; }
@end

#define ESP_MAX_JS_BYTES 65536u
#define ESP_FOOTPRINT_LIMIT_MB 1024
#define ESP_DEFAULT_UPDATE_HZ 30
#define ESP_DEFAULT_MAX_ENTITIES 24
#define ESP_DEFAULT_MAX_DISTANCE 500
#define ESP_DEFAULT_DISTANCE_TOPN 5

// ---------------- configuration (Tweaks tab "ESP" / MCP esp arguments) ----------------
typedef struct {
    BOOL enabled;           // overlay on/off switch in Tweaks (applies live)
    BOOL autoStart;         // start at Inject
    BOOL demo;              // dummy entities (renderer/orientation test, no game memory)
    int rotationPref;       // -1 = auto; else 0 / 90 / 180 / 270 (clockwise rotation of logical frame in portrait)
    int boxStyle;           // 0 = corners, 1 = box
    BOOL showBox, showBones, showHpBar, showSnapline, showNames, showDistance, hideBots;
    BOOL showStats, showBreakdown, showProgress, useTeamPalette;
    char enemyColor[16], teammateColor[16], botColor[16];
    char palette[192];
    int maxEntities, maxDistance, distanceTopN, updateHz;
} EspConfig;

static EspConfig gCfg;

// ---------------- runtime state (tweak queue only) ----------------
static ESPWindow *gWin;
static ESPRootView *gRoot;
static BOOL gWinIsPassive;
static BOOL gWinForcedHitTestNil;
static NSString *gWinRemoteClass;
static uint64_t gWinHitTestIMP, gUIWindowHitTestIMP;
static BOOL gWinHasIgnoresHitTestIvar;
static BOOL gWinRemoteHitTestNil;
static NSString *gWinHitTestTarget;
static CGRect gBounds;
static BOOL gRunning;
static NSString *gMode;                         // @"canvas"
static dispatch_source_t gTimer;
static double gTargetHz;

static WKWebView *gCanvasWebView;
static uint64_t gCanvasWebViewRemote;
static BOOL gCanvasReady;                       // pushing frames enabled (title seen or 1.5 s grace)
static BOOL gCanvasTitleSeen;
static BOOL gCanvasFailed;
static NSString *gCanvasError;
static NSString *gLastError;
static double gCanvasStartTime;
static double gLastTitlePoll;
static double gLastTitleChange;
static NSString *gTitleLast;
static double gSendEwmaMs;
static unsigned long gDroppedSends;
static unsigned long gFrames;
static long gLastPayloadBytes;

// JavaScript-reported values (document.title)
static double gJsFps, gJsDrawMs;
static int gJsN;
static int gViewportW, gViewportH;
static double gViewportDpr;
static double gViewportOffTop, gViewportOffLeft, gViewportVH;

// loop statistics
static double gStatStart, gStatFrames, gStatSendSum, gStatUpdateSum, gStatPayloadSum;
static double gFPS, gFrameMs, gDrawMs, gLoopFps, gSendMs, gUpdateMs;
static double gLastTick;
static int gFootprintMB;
static int gRenderedCount;
static int gLastRotation;
static int gRotationSource;                     // 0 none, 1 device, 2 statusbar, 3 scene, 4 last, 5 camera, 6 manual, 7 default
static int gDevOrientRaw, gStatusBarOrientRaw, gSceneOrientRaw;
static double gLastOrientPoll;
static char gProgress[256];
static int gLastEnabledPref;

// ---------------- small helpers ----------------
static BOOL esp_bool_arg(id value, BOOL fallback) {
    if ([value isKindOfClass:NSNumber.class]) return [value boolValue];
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value lowercaseString];
        if ([t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"] || [t isEqualToString:@"1"]) return YES;
        if ([t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"] || [t isEqualToString:@"0"]) return NO;
    }
    return fallback;
}

static int esp_int_arg(id value, int fallback) {
    if ([value isKindOfClass:NSNumber.class]) return (int)[value integerValue];
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if ([t hasPrefix:@"0x"] || [t hasPrefix:@"0X"]) return (int)strtoul(t.UTF8String, NULL, 0);
        if (t.length) return (int)[t integerValue];
    }
    return fallback;
}

static void esp_set_error(NSString *message) {
    gLastError = [message copy];
    if (message.length) rl_log(@"[esp] error: %@", message);
}

static BOOL esp_pref_b(const char *key, BOOL def) {
    id v = rl_pref("ESP", key);
    if ([v isKindOfClass:NSNumber.class]) return [v boolValue];
    if ([v isKindOfClass:NSString.class]) return esp_bool_arg(v, def);
    return def;
}

static int esp_pref_i(const char *key, int def) {
    id v = rl_pref("ESP", key);
    if ([v isKindOfClass:NSNumber.class]) return [v intValue];
    if ([v isKindOfClass:NSString.class]) return esp_int_arg(v, def);
    return def;
}

static NSString *esp_pref_s(const char *key, NSString *def) {
    id v = rl_pref("ESP", key);
    if ([v isKindOfClass:NSString.class]) return v;
    if ([v isKindOfClass:NSNumber.class]) return [v stringValue];
    return def;
}

static void esp_norm_color(id raw, const char *fallback, char out[16]) {
    if (!out || !fallback) return;
    NSString *s = nil;
    if ([raw isKindOfClass:NSString.class]) s = [(NSString *)raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    else if ([raw isKindOfClass:NSNumber.class]) s = [NSString stringWithFormat:@"#%06llX", (unsigned long long)([raw unsignedLongLongValue] & 0xFFFFFFULL)];
    char result[16];
    if (!s.length) {
        snprintf(result, sizeof result, "%s", fallback);
        memcpy(out, result, sizeof result);
        return;
    }
    if (![s hasPrefix:@"#"]) s = [@"#" stringByAppendingString:s];
    const char *c = s.UTF8String;
    size_t n = c ? strlen(c) : 0;
    int ok = (n == 4 || n == 7 || n == 9);
    for (size_t i = 1; ok && i < n; i++) {
        char ch = c[i];
        if (!((ch >= '0' && ch <= '9') || (ch >= 'a' && ch <= 'f') || (ch >= 'A' && ch <= 'F'))) ok = 0;
    }
    if (!ok) snprintf(result, sizeof result, "%s", fallback);
    else snprintf(result, sizeof result, "%s", c);
    memcpy(out, result, sizeof result);
}

static void esp_norm_palette(id raw, const char *fallback, char *out, size_t outSize) {
    if (!out || outSize == 0) return;
    out[0] = 0;
    NSMutableArray<NSString *> *colors = [NSMutableArray array];
    NSString *s = [raw isKindOfClass:NSString.class] ? (NSString *)raw : ([raw isKindOfClass:NSNumber.class] ? [raw stringValue] : nil);
    if (s.length) {
        for (NSString *part in [s componentsSeparatedByString:@","]) {
            char tmp[16];
            esp_norm_color(part, "", tmp);
            if (tmp[0]) [colors addObject:[NSString stringWithUTF8String:tmp]];
        }
    }
    if (!colors.count && fallback && fallback[0]) {
        NSString *fb = [NSString stringWithUTF8String:fallback] ?: @"";
        for (NSString *part in [fb componentsSeparatedByString:@","]) {
            char tmp[16];
            esp_norm_color(part, "#FFFFFF", tmp);
            [colors addObject:[NSString stringWithUTF8String:tmp] ?: @"#FFFFFF"];
        }
    }
    NSMutableString *joined = [NSMutableString string];
    for (NSUInteger i = 0; i < colors.count; i++) {
        if (i) [joined appendString:@","];
        [joined appendString:colors[i]];
    }
    snprintf(out, outSize, "%s", joined.UTF8String ?: "#FFFFFF");
}

static int esp_parse_rotation(id raw, int fallback) {
    if (!raw || [raw isKindOfClass:NSNull.class]) return fallback;
    if ([raw isKindOfClass:NSNumber.class]) {
        int v = [raw intValue];
        return (v == 0 || v == 90 || v == 180 || v == 270) ? v : -1;
    }
    if ([raw isKindOfClass:NSString.class]) {
        NSString *t = [[(NSString *)raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString];
        if (!t.length || [t isEqualToString:@"auto"]) return -1;
        int v = [t intValue];
        return (v == 0 || v == 90 || v == 180 || v == 270) ? v : -1;
    }
    return fallback;
}

static void esp_config_defaults(EspConfig *c) {
    if (!c) return;
    memset(c, 0, sizeof *c);
    c->enabled = NO;
    c->autoStart = NO;
    c->demo = NO;
    c->rotationPref = -1;
    c->boxStyle = 0;
    c->showBox = YES; c->showBones = YES; c->showHpBar = YES; c->showSnapline = YES;
    c->showNames = NO; c->showDistance = NO; c->hideBots = NO;
    c->showStats = YES; c->showBreakdown = YES; c->showProgress = YES; c->useTeamPalette = NO;
    snprintf(c->enemyColor, sizeof c->enemyColor, "#FFFFFF");
    snprintf(c->teammateColor, sizeof c->teammateColor, "#30D158");
    snprintf(c->botColor, sizeof c->botColor, "#FFD60A");
    snprintf(c->palette, sizeof c->palette, "#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#30D158,#64D2FF,#BF5AF2");
    c->maxEntities = ESP_DEFAULT_MAX_ENTITIES;
    c->maxDistance = ESP_DEFAULT_MAX_DISTANCE;
    c->distanceTopN = ESP_DEFAULT_DISTANCE_TOPN;
    c->updateHz = ESP_DEFAULT_UPDATE_HZ;
}

static void esp_load_config_from_prefs(void) {
    EspConfig d;
    esp_config_defaults(&d);
    EspConfig c = d;
    c.enabled = esp_pref_b("enabled", d.enabled);
    c.autoStart = esp_pref_b("autoStart", d.autoStart);
    c.demo = esp_pref_b("demo", d.demo);
    c.rotationPref = esp_parse_rotation(esp_pref_s("rotation", @"auto"), -1);
    NSString *bs = esp_pref_s("boxStyle", @"corners");
    c.boxStyle = [bs isEqualToString:@"box"] ? 1 : 0;
    c.showBox = esp_pref_b("showBox", d.showBox);
    c.showBones = esp_pref_b("showBones", d.showBones);
    c.showHpBar = esp_pref_b("showHpBar", d.showHpBar);
    c.showSnapline = esp_pref_b("showSnapline", d.showSnapline);
    c.showNames = esp_pref_b("showNames", d.showNames);
    c.showDistance = esp_pref_b("showDistance", d.showDistance);
    c.hideBots = esp_pref_b("hideBots", d.hideBots);
    c.showStats = esp_pref_b("showStats", d.showStats);
    c.showBreakdown = esp_pref_b("showBreakdown", d.showBreakdown);
    c.showProgress = esp_pref_b("showProgress", d.showProgress);
    c.useTeamPalette = esp_pref_b("useTeamPalette", d.useTeamPalette);
    esp_norm_color(esp_pref_s("enemyColor", [NSString stringWithUTF8String:d.enemyColor]), d.enemyColor, c.enemyColor);
    esp_norm_color(esp_pref_s("teammateColor", [NSString stringWithUTF8String:d.teammateColor]), d.teammateColor, c.teammateColor);
    esp_norm_color(esp_pref_s("botColor", [NSString stringWithUTF8String:d.botColor]), d.botColor, c.botColor);
    esp_norm_palette(esp_pref_s("palette", [NSString stringWithUTF8String:d.palette]), d.palette, c.palette, sizeof c.palette);
    c.maxEntities = esp_pref_i("maxEntities", d.maxEntities);
    if (c.maxEntities < 1) c.maxEntities = 1;
    if (c.maxEntities > ESP_MAX_ENTITIES) c.maxEntities = ESP_MAX_ENTITIES;
    c.maxDistance = esp_pref_i("maxDistance", d.maxDistance);
    if (c.maxDistance < 0) c.maxDistance = 0;
    if (c.maxDistance > 5000) c.maxDistance = 5000;
    c.distanceTopN = esp_pref_i("distanceTopN", d.distanceTopN);
    if (c.distanceTopN < 1) c.distanceTopN = 1;
    if (c.distanceTopN > 32) c.distanceTopN = 32;
    c.updateHz = esp_pref_i("updateHz", d.updateHz);
    if (c.updateHz < 10) c.updateHz = 10;
    if (c.updateHz > 60) c.updateHz = 60;
    gCfg = c;
}

// Applies the config keys present in arguments to c; returns the keys that were applied (for optional save).
static NSArray<NSString *> *esp_apply_config_args(EspConfig *c, NSDictionary *args) {
    NSMutableArray<NSString *> *applied = [NSMutableArray array];
    if (!c || ![args isKindOfClass:NSDictionary.class]) return applied;
    id v = nil;
    #define ESP_ARG_BOOL(key, field) do { v = args[@#field]; if (v && ![v isKindOfClass:NSNull.class]) { c->field = esp_bool_arg(v, c->field); [applied addObject:@#field]; } } while (0)
    ESP_ARG_BOOL(demo, demo);
    ESP_ARG_BOOL(autoStart, autoStart);
    ESP_ARG_BOOL(showBox, showBox);
    ESP_ARG_BOOL(showBones, showBones);
    ESP_ARG_BOOL(showHpBar, showHpBar);
    ESP_ARG_BOOL(showSnapline, showSnapline);
    ESP_ARG_BOOL(showNames, showNames);
    ESP_ARG_BOOL(showDistance, showDistance);
    ESP_ARG_BOOL(hideBots, hideBots);
    ESP_ARG_BOOL(showStats, showStats);
    ESP_ARG_BOOL(showBreakdown, showBreakdown);
    ESP_ARG_BOOL(showProgress, showProgress);
    ESP_ARG_BOOL(useTeamPalette, useTeamPalette);
    #undef ESP_ARG_BOOL
    if ((v = args[@"rotation"]) && ![v isKindOfClass:NSNull.class]) { c->rotationPref = esp_parse_rotation(v, c->rotationPref); [applied addObject:@"rotation"]; }
    if ((v = args[@"boxStyle"]) && ![v isKindOfClass:NSNull.class]) {
        NSString *s = [v isKindOfClass:NSString.class] ? [(NSString *)v lowercaseString] : @"";
        c->boxStyle = [s isEqualToString:@"box"] ? 1 : 0;
        [applied addObject:@"boxStyle"];
    }
    if ((v = args[@"enemyColor"]) && ![v isKindOfClass:NSNull.class]) { esp_norm_color(v, c->enemyColor, c->enemyColor); [applied addObject:@"enemyColor"]; }
    if ((v = args[@"teammateColor"]) && ![v isKindOfClass:NSNull.class]) { esp_norm_color(v, c->teammateColor, c->teammateColor); [applied addObject:@"teammateColor"]; }
    if ((v = args[@"botColor"]) && ![v isKindOfClass:NSNull.class]) { esp_norm_color(v, c->botColor, c->botColor); [applied addObject:@"botColor"]; }
    if ((v = args[@"palette"]) && ![v isKindOfClass:NSNull.class]) {
        char palTmp[192];
        esp_norm_palette(v, c->palette, palTmp, sizeof palTmp);
        memcpy(c->palette, palTmp, sizeof c->palette);
        [applied addObject:@"palette"];
    }
    if ((v = args[@"maxEntities"]) && ![v isKindOfClass:NSNull.class]) { int n = esp_int_arg(v, c->maxEntities); if (n < 1) n = 1; if (n > ESP_MAX_ENTITIES) n = ESP_MAX_ENTITIES; c->maxEntities = n; [applied addObject:@"maxEntities"]; }
    if ((v = args[@"maxDistance"]) && ![v isKindOfClass:NSNull.class]) { int n = esp_int_arg(v, c->maxDistance); if (n < 0) n = 0; if (n > 5000) n = 5000; c->maxDistance = n; [applied addObject:@"maxDistance"]; }
    if ((v = args[@"distanceTopN"]) && ![v isKindOfClass:NSNull.class]) { int n = esp_int_arg(v, c->distanceTopN); if (n < 1) n = 1; if (n > 32) n = 32; c->distanceTopN = n; [applied addObject:@"distanceTopN"]; }
    if ((v = args[@"updateHz"]) && ![v isKindOfClass:NSNull.class]) { int n = esp_int_arg(v, c->updateHz); if (n < 10) n = 10; if (n > 60) n = 60; c->updateHz = n; [applied addObject:@"updateHz"]; }
    return applied;
}

static NSString *esp_json_escape(const char *s) {
    if (!s) return @"";
    size_t n = strlen(s);
    char *buf = (char *)malloc(n * 6 + 1);
    if (!buf) return @"";
    size_t o = 0;
    for (size_t i = 0; i < n; i++) {
        unsigned char ch = (unsigned char)s[i];
        if (ch == '"' || ch == '\\') { buf[o++] = '\\'; buf[o++] = (char)ch; }
        else if (ch == '\n') { buf[o++] = '\\'; buf[o++] = 'n'; }
        else if (ch == '\r') { buf[o++] = '\\'; buf[o++] = 'r'; }
        else if (ch == '\t') { buf[o++] = '\\'; buf[o++] = 't'; }
        else if (ch < 0x20) { o += (size_t)snprintf(buf + o, 6, "\\u%04x", ch); }
        else buf[o++] = (char)ch;
    }
    buf[o] = 0;
    NSString *out = [NSString stringWithUTF8String:buf] ?: @"";
    free(buf);
    return out;
}

// ---------------- overlay window (same touch-through mechanism as EspDemo) ----------------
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
        rl_log(@"[esp] active scene lookup exception: %@", e);
        return nil;
    }
}

static void esp_disable_interaction_recursive(id view, int depth) {
    if (!view || depth > 32) return;
    @try { [(UIView *)view setUserInteractionEnabled:NO]; } @catch (id e) {}
    NSArray *subs = nil;
    @try { subs = [(UIView *)view subviews]; } @catch (id e) {}
    for (id sub in subs) esp_disable_interaction_recursive(sub, depth + 1);
}

static BOOL esp_force_remote_hit_test_nil(id window) {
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
    rl_log(@"[esp] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)",
          (unsigned long long)rcls, (unsigned long long)oldHit, (unsigned long long)oldInside);
    return YES;
}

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
    const char *cn = rl_object_getClassName(hit);
    if (targetOut) *targetOut = [NSString stringWithFormat:@"%s", cn ?: "?"];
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
    rl_log(@"[esp] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@",
          gWinRemoteClass ?: @"?", gWinIsPassive, gWinForcedHitTestNil, gWinRemoteHitTestNil, gWinHitTestTarget);
}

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
        Class passiveClass = NSClassFromString(@"AXUIPassiveWindow");
        if (passiveClass) {
            @try {
                id w = [(id)passiveClass alloc];
                if (scene) w = [(id)w initWithWindowScene:scene];
                else w = [(id)w initWithFrame:[UIScreen mainScreen].bounds];
                if (w) { window = (UIWindow *)w; gWinIsPassive = YES; }
            } @catch (id e) {
                rl_log(@"[esp] AXUIPassiveWindow creation failed: %@; using ESPWindow", e);
            }
        }
        if (!window) {
            ESPWindow *w = nil;
            if (scene) w = [[ESPWindow alloc] initWithWindowScene:scene];
            if (!w) w = [[ESPWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
            window = w;
        }
        if (!window) { esp_set_error(@"ESP overlay window could not be created"); return NO; }
        window.backgroundColor = [UIColor clearColor];
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + 5;
        window.userInteractionEnabled = NO;
        window.hidden = YES;
        if (!gWinIsPassive) gWinForcedHitTestNil = esp_force_remote_hit_test_nil(window);
        ESPRootView *root = [[ESPRootView alloc] initWithFrame:window.bounds];
        if (!root) { esp_set_error(@"ESP root view could not be created"); return NO; }
        root.backgroundColor = [UIColor clearColor];
        root.opaque = NO;
        root.userInteractionEnabled = NO;
        root.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [window addSubview:root];
        gWin = (ESPWindow *)window;
        gRoot = root;
        gBounds = window.bounds;
        esp_disable_interaction_recursive(root, 0);
        esp_update_window_passthrough_report(window);
        return YES;
    } @catch (id e) {
        esp_set_error([NSString stringWithFormat:@"ESP window: %@", e]);
        return NO;
    }
}

// ---------------- orientation (game screen rotation) ----------------
// UIDeviceOrientation: Unknown 0, Portrait 1, PortraitUpsideDown 2, LandscapeLeft 3 (home button right),
// LandscapeRight 4 (home button left), FaceUp 5, FaceDown 6.
// Our measured landscape-left (home button right) is the upright game rotated +90 degrees clockwise inside the
// natural portrait buffer, so logical -> portrait needs translate(W,0) rotate(+90). UIInterfaceOrientation /
// statusBarOrientation swaps left/right relative to UIDeviceOrientation (UI landscapeLeft 3 = home button left).
static int esp_map_device_orientation(int dev) {
    switch (dev) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}

static int esp_map_ui_orientation(int ui) {
    switch (ui) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 270;
        case 4: return 90;
        default: return -1;
    }
}

static int esp_detect_rotation(double now) {
    if (gCfg.rotationPref >= 0) {
        gRotationSource = 6;
        gLastRotation = gCfg.rotationPref;
        return gLastRotation;
    }
    if (now - gLastOrientPoll >= 0.25) {
        gLastOrientPoll = now;
        int dev = 0, sb = 0, scene = 0;
        @try { dev = (int)[UIDevice currentDevice].orientation; } @catch (id e) { dev = 0; }
        @try { sb = (int)[UIApplication sharedApplication].statusBarOrientation; } @catch (id e) { sb = 0; }
        gDevOrientRaw = dev;
        gStatusBarOrientRaw = sb;
        int r = esp_map_device_orientation(dev);
        int src = 1;
        if (r < 0) { r = esp_map_ui_orientation(sb); src = 2; }
        if (r < 0) {
            @try {
                UIWindowScene *sc = esp_active_scene();
                if (sc) scene = (int)sc.interfaceOrientation;
            } @catch (id e) { scene = 0; }
            gSceneOrientRaw = scene;
            r = esp_map_ui_orientation(scene);
            src = 3;
        }
        if (r < 0) {
            // Keep the last known orientation when the phone lies flat (FaceUp/FaceDown); otherwise fall back
            // to the camera aspect (landscape defaults to the owner's measured landscape-left, +90).
            src = 4;
            r = gLastRotation;
            const EspProviderStatus *st = esp_provider_status();
            if (st->camValid && ((st->camW > st->camH) ? (r != 90 && r != 270) : (r == 90 || r == 270))) {
                r = (st->camW > st->camH) ? 90 : 0;
                src = 5;
            }
            if (r != 0 && r != 90 && r != 180 && r != 270) { r = 0; src = 7; }
        }
        gLastRotation = r;
        gRotationSource = src;
    }
    return gLastRotation;
}

static NSString *esp_rotation_source_name(void) {
    switch (gRotationSource) {
        case 1: return @"device";
        case 2: return @"statusbar";
        case 3: return @"scene";
        case 4: return @"last";
        case 5: return @"camera";
        case 6: return @"manual";
        case 7: return @"default";
        default: return @"none";
    }
}

static int esp_logical_width(void) {
    double w = gBounds.size.width > 1 ? gBounds.size.width : 402.0, h = gBounds.size.height > 1 ? gBounds.size.height : 874.0;
    return (gLastRotation == 90 || gLastRotation == 270) ? (int)h : (int)w;
}

static int esp_logical_height(void) {
    double w = gBounds.size.width > 1 ? gBounds.size.width : 402.0, h = gBounds.size.height > 1 ? gBounds.size.height : 874.0;
    return (gLastRotation == 90 || gLastRotation == 270) ? (int)w : (int)h;
}

// ---------------- canvas (SpringBoard WKWebView + HTML canvas) ----------------
static BOOL esp_canvas_setup(void) {
    gCanvasError = nil;
    gCanvasReady = NO;
    gCanvasTitleSeen = NO;
    gCanvasFailed = NO;
    gTitleLast = nil;
    gLastTitleChange = 0;
    gJsFps = 0;
    gJsDrawMs = 0;
    gJsN = 0;
    gViewportW = gViewportH = 0;
    gViewportDpr = 0;
    gViewportOffTop = gViewportOffLeft = gViewportVH = 0;
    if (g_rl_ready == 0 || g_inj_ready == 0) { gCanvasError = @"not injected"; return NO; }
    @try {
        Class wk = NSClassFromString(@"WKWebView");
        Class cfgCls = NSClassFromString(@"WKWebViewConfiguration");
        if (!wk || !cfgCls) {
            uint64_t h = rl_c("dlopen", 2, rl_cstr("/System/Library/Frameworks/WebKit.framework/WebKit"), 1ull);
            wk = NSClassFromString(@"WKWebView");
            cfgCls = NSClassFromString(@"WKWebViewConfiguration");
            rl_log(@"[esp] canvas: WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s",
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
                // EspDemo's default automatic inset shifted the page ~60 pt down in the portrait window;
                // a never-adjusted inset pins the canvas to the window origin (0,0) of the raw buffer.
                sv.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
                sv.contentInset = UIEdgeInsetsZero;
                sv.scrollIndicatorInsets = UIEdgeInsetsZero;
                sv.insetsLayoutMarginsFromSafeArea = NO;
            }
        } @catch (id e) { rl_log(@"[esp] canvas: scrollView setup: %@", e); }
        [gRoot addSubview:wv];
        esp_reinforce_passthrough();
        gCanvasWebView = wv;
        RLProxy *p = rl_as_proxy(wv);
        gCanvasWebViewRemote = p ? p.remote : 0;
        gCanvasStartTime = CACurrentMediaTime();
        gLastTitlePoll = 0;
        [wv loadHTMLString:esp_html() baseURL:nil];
        rl_log(@"[esp] canvas: WKWebView created id=0x%llx bounds=%.0fx%.0f",
              (unsigned long long)gCanvasWebViewRemote, (double)gBounds.size.width, (double)gBounds.size.height);
        return YES;
    } @catch (id e) {
        gCanvasError = [NSString stringWithFormat:@"canvas setup exception: %@", e];
        gCanvasWebView = nil;
        gCanvasWebViewRemote = 0;
        return NO;
    }
}

static void esp_canvas_poll_title(void) {
    if (!gCanvasWebView) return;
    NSString *t = nil;
    @try { t = gCanvasWebView.title; } @catch (id e) { return; }
    if (![t isKindOfClass:NSString.class] || !t.length) return;
    if (!gCanvasTitleSeen) {
        gCanvasTitleSeen = YES;
        rl_log(@"[esp] canvas: WebContent ready (title=%@)", t);
    }
    if (gTitleLast && [t isEqualToString:gTitleLast]) return;
    gTitleLast = [t copy];
    gLastTitleChange = CACurrentMediaTime();
    for (NSString *part in [t componentsSeparatedByString:@";"]) {
        NSArray<NSString *> *kv = [part componentsSeparatedByString:@"="];
        if (kv.count < 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        NSString *val = kv[1];
        if ([k isEqualToString:@"fps"]) gJsFps = [val doubleValue];
        else if ([k isEqualToString:@"draw"]) gJsDrawMs = [val doubleValue];
        else if ([k isEqualToString:@"n"]) gJsN = [val intValue];
        else if ([k isEqualToString:@"vw"]) gViewportW = [val intValue];
        else if ([k isEqualToString:@"vh"]) gViewportH = [val intValue];
        else if ([k isEqualToString:@"dpr"]) gViewportDpr = [val doubleValue];
        else if ([k isEqualToString:@"vvo"]) {
            NSArray<NSString *> *o = [val componentsSeparatedByString:@","];
            if (o.count >= 2) { gViewportOffTop = [o[0] doubleValue]; gViewportOffLeft = [o[1] doubleValue]; }
        } else if ([k isEqualToString:@"vvh"]) gViewportVH = [val doubleValue];
    }
}

static void esp_canvas_teardown(void) {
    @try { if (gCanvasWebView) [gCanvasWebView removeFromSuperview]; } @catch (id e) { rl_log(@"[esp] canvas teardown: %@", e); }
    gCanvasWebView = nil;
    gCanvasWebViewRemote = 0;
    gCanvasReady = NO;
    gCanvasTitleSeen = NO;
    gTitleLast = nil;
    gLastTitleChange = 0;
}

// ---------------- payload (one JSON object per update) ----------------
static NSString *esp_config_json(void) {
    NSMutableString *pal = [NSMutableString stringWithString:@"["];
    NSString *palStr = [NSString stringWithUTF8String:gCfg.palette] ?: @"#FFFFFF";
    NSArray<NSString *> *parts = [palStr componentsSeparatedByString:@","];
    for (NSUInteger i = 0; i < parts.count; i++) {
        if (i) [pal appendString:@","];
        [pal appendFormat:@"\"%@\"", esp_json_escape(parts[i].UTF8String)];
    }
    [pal appendString:@"]"];
    NSString *ec = [NSString stringWithUTF8String:gCfg.enemyColor] ?: @"#FFFFFF";
    NSString *tc = [NSString stringWithUTF8String:gCfg.teammateColor] ?: @"#30D158";
    NSString *bc = [NSString stringWithUTF8String:gCfg.botColor] ?: @"#FFD60A";
    return [NSString stringWithFormat:
            @"{\"ec\":\"%@\",\"tc\":\"%@\",\"bc\":\"%@\",\"pal\":%@,\"utp\":%d,\"box\":%d,\"bstyle\":\"%@\",\"bones\":%d,\"hpbar\":%d,\"snap\":%d,\"names\":%d,\"dist\":%d,\"stats\":%d,\"breakdown\":%d,\"progress\":%d,\"maxD\":%d}",
            ec, tc, bc, pal,
            gCfg.useTeamPalette ? 1 : 0, gCfg.showBox ? 1 : 0, gCfg.boxStyle ? @"box" : @"corners",
            gCfg.showBones ? 1 : 0, gCfg.showHpBar ? 1 : 0, gCfg.showSnapline ? 1 : 0,
            gCfg.showNames ? 1 : 0, gCfg.showDistance ? 1 : 0,
            gCfg.showStats ? 1 : 0, (gCfg.showStats && gCfg.showBreakdown) ? 1 : 0, gCfg.showProgress ? 1 : 0,
            gCfg.maxDistance > 0 ? gCfg.maxDistance : 300];
}

typedef struct { int idx; float dist; } EspPick;

static NSString *esp_build_payload(void) {
    const EspProviderStatus *st = esp_provider_status();
    int providerCount = esp_provider_entity_count();
    const EspEntity *ents = esp_provider_entities();
    EspPick picks[ESP_MAX_ENTITIES];
    int npick = 0;
    for (int i = 0; i < providerCount && i < ESP_MAX_ENTITIES; i++) {
        const EspEntity *e = &ents[i];
        if (e->kind == ESP_KIND_SELF || e->isSelf) continue;
        if (!e->hasBox) continue;
        if (e->hasHp && !e->alive) continue;                  // survivors only
        if (gCfg.hideBots && e->isBot) continue;
        if (gCfg.maxDistance > 0 && e->hasPosition && e->distanceMeters > (float)gCfg.maxDistance) continue;
        picks[npick].idx = i;
        picks[npick].dist = e->hasPosition ? e->distanceMeters : 1e9f;
        npick++;
    }
    // nearest first (insertion sort: at most 64 entries)
    for (int i = 1; i < npick; i++) {
        EspPick key = picks[i];
        int j = i - 1;
        while (j >= 0 && picks[j].dist > key.dist) { picks[j + 1] = picks[j]; j--; }
        picks[j + 1] = key;
    }
    int drawN = npick;
    if (drawN > gCfg.maxEntities) drawN = gCfg.maxEntities;
    if (drawN < 0) drawN = 0;
    gRenderedCount = drawN;
    NSMutableString *js = [NSMutableString stringWithFormat:
        @"__espFrame({\"r\":%d,\"c\":%@,\"st\":{\"n\":%d,\"team\":%d,\"enemy\":%d,\"bot\":%d},\"pr\":\"%@\",\"e\":[",
        gLastRotation, esp_config_json(), st->detected, st->teamCount, st->enemyCount, st->botCount,
        esp_json_escape(st->progress)];
    for (int k = 0; k < drawN; k++) {
        const EspEntity *e = &ents[picks[k].idx];
        if (k) [js appendString:@","];
        [js appendFormat:@"{\"k\":%d,\"ti\":%d,\"l\":%.4f,\"r\":%.4f,\"t\":%.4f,\"b\":%.4f",
         e->kind, e->hasTeam ? e->team : 0, e->left, e->right, e->top, e->bottom];
        if (gCfg.showHpBar && e->hasHp) [js appendFormat:@",\"hp\":%.3f", e->hp];
        if (e->hasPosition && isfinite(e->distanceMeters) && e->distanceMeters >= 0.0f) {
            [js appendFormat:@",\"ds\":%.1f", e->distanceMeters];
            if (gCfg.showDistance && k < gCfg.distanceTopN) [js appendString:@",\"dt\":1"];
        }
        if (gCfg.showNames && e->name[0]) [js appendFormat:@",\"nm\":\"%@\"", esp_json_escape(e->name)];
        if (gCfg.showBones && e->hasBones) {
            [js appendFormat:@",\"bn\":[%u", e->boneMask];
            for (int bi = 0; bi < ESP_BONE_COUNT; bi++) {
                [js appendFormat:@",%.4f,%.4f", e->bones[bi].x, e->bones[bi].y];
            }
            [js appendString:@"]"];
        }
        [js appendString:@"}"];
    }
    [js appendString:@"]});"];
    return js;
}

// ---------------- timer / tick ----------------
static void esp_stop_internal(void);
static void esp_tick(void);

static void esp_cancel_timer(void) {
    if (gTimer) {
        dispatch_source_cancel(gTimer);
        gTimer = nil;
    }
}

static void esp_schedule_timer(void) {
    esp_cancel_timer();
    int hz = gCfg.updateHz;
    if (hz < 10) hz = 10;
    if (hz > 60) hz = 60;
    gTargetHz = hz;
    uint64_t interval = (uint64_t)(1000000000ull / (uint64_t)hz);
    if (interval < 1000000ull) interval = 1000000ull;
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
    if (!timer) { esp_set_error(@"could not create ESP timer"); return; }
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
    gStatSendSum = 0;
    gStatUpdateSum = 0;
    gStatPayloadSum = 0;
    gFPS = 0; gFrameMs = 0; gDrawMs = 0; gLoopFps = 0; gSendMs = 0; gUpdateMs = 0;
    gJsFps = 0; gJsDrawMs = 0; gJsN = 0;
    gSendEwmaMs = 0; gDroppedSends = 0; gFrames = 0;
    gLastTitleChange = 0;
    gLastPayloadBytes = 0;
    gRenderedCount = 0;
}

static void esp_tick(void) {
    if (!gRunning) return;
    @autoreleasepool {
        double now = CACurrentMediaTime();
        if (!gCanvasReady) {
            if (now - gLastTitlePoll >= 0.15) { gLastTitlePoll = now; esp_canvas_poll_title(); }
            if (gCanvasTitleSeen || now - gCanvasStartTime >= 1.5) {
                gCanvasReady = YES;
                rl_log(@"[esp] canvas: starting frame push after %.2f s (title=%s)", now - gCanvasStartTime, gCanvasTitleSeen ? "seen" : "not yet");
            } else if (now - gCanvasStartTime > 6.0) {
                gCanvasError = @"WebContent did not report ready within 6 s";
                gCanvasFailed = YES;
                esp_set_error(gCanvasError);
                esp_stop_internal();
                return;
            } else {
                return;
            }
        }
        if (!gCanvasTitleSeen && now - gCanvasStartTime > 6.0) {
            gCanvasError = @"WebContent did not report ready within 6 s";
            gCanvasFailed = YES;
            esp_set_error(gCanvasError);
            esp_stop_internal();
            return;
        }
        int rot = esp_detect_rotation(now);
        gLastRotation = rot;
        if (esp_provider_demo() != (gCfg.demo ? 1 : 0)) esp_provider_set_demo(gCfg.demo ? 1 : 0);
        double u0 = CACurrentMediaTime();
        esp_provider_update();
        double updateMs = (CACurrentMediaTime() - u0) * 1000.0;
        NSString *js = esp_build_payload();
        gLastPayloadBytes = (long)js.length;
        double send = 0;
        double intervalMs = 1000.0 / (double)(gCfg.updateHz > 0 ? gCfg.updateHz : 30);
        if (gSendEwmaMs > intervalMs * 0.5 || js.length > ESP_MAX_JS_BYTES) {
            gDroppedSends++;
        } else {
            double s0 = CACurrentMediaTime();
            @try {
                [gCanvasWebView evaluateJavaScript:js completionHandler:nil];
            } @catch (id e) {
                if (!gCanvasError.length) {
                    gCanvasError = [NSString stringWithFormat:@"evaluateJavaScript: %@", e];
                    rl_log(@"[esp] canvas: %@", gCanvasError);
                }
            }
            send = (CACurrentMediaTime() - s0) * 1000.0;
            gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * 0.8 + send * 0.2 : send;
        }
        gStatFrames += 1;
        gStatSendSum += send;
        gStatUpdateSum += updateMs;
        gStatPayloadSum += (double)js.length;
        gFrames++;
        double window = now - gStatStart;
        if (window >= 1.0) {
            gFootprintMB = jinsb_phys_footprint_mb();
            if (gFootprintMB > ESP_FOOTPRINT_LIMIT_MB) {
                rl_log(@"[esp] memory footprint %d MB exceeds safety limit %d MB: stopping", gFootprintMB, ESP_FOOTPRINT_LIMIT_MB);
                esp_stop_internal();
                return;
            }
            esp_canvas_poll_title();
            const EspProviderStatus *st = esp_provider_status();
            double measured = gStatFrames / window;
            gLoopFps = measured;
            gFPS = gJsFps > 0 ? gJsFps : measured;
            gFrameMs = gFPS > 0 ? 1000.0 / gFPS : 0;
            gDrawMs = gJsDrawMs;
            gSendMs = gStatSendSum / gStatFrames;
            gUpdateMs = gStatUpdateSum / gStatFrames;
            rl_log(@"[esp] mode=canvas fps=%.1f js_fps=%.1f draw_ms=%.2f loop_fps=%.1f update_hz=%d detected=%d team=%d enemy=%d bot=%d drawn=%d update_ms=%.2f send_ms=%.2f dropped=%lu payload=%ld rot=%d src=%d provider_ms=%.2f reads=%llu fail=%llu",
                  gFPS, gJsFps, gJsDrawMs, gLoopFps, gCfg.updateHz, st->detected, st->teamCount, st->enemyCount, st->botCount,
                  gRenderedCount, gUpdateMs, gSendMs, gDroppedSends, gLastPayloadBytes, gLastRotation, gRotationSource,
                  st->updateMs, (unsigned long long)st->reads, (unsigned long long)st->readFailures);
            gStatStart = now;
            gStatFrames = 0;
            gStatSendSum = 0;
            gStatUpdateSum = 0;
            gStatPayloadSum = 0;
        }
    }
}

// ---------------- status / debug reporting ----------------
static int gConfigLoaded;

static NSString *esp_stage_name(int stage) {
    switch (stage) {
        case ESP_STAGE_ENGINE: return @"engine";
        case ESP_STAGE_TARGET: return @"target";
        case ESP_STAGE_BASE: return @"base";
        case ESP_STAGE_CAMERA: return @"camera";
        case ESP_STAGE_PYTHON: return @"python";
        case ESP_STAGE_SPACE: return @"space";
        case ESP_STAGE_AVATARS: return @"avatars";
        case ESP_STAGE_DONE: return @"done";
        case ESP_STAGE_DEMO: return @"demo";
        default: return @"none";
    }
}

static NSString *esp_hex64(uint64_t v) { return [NSString stringWithFormat:@"0x%llx", (unsigned long long)v]; }

static NSDictionary *esp_window_dict(void) {
    if (!gWin || !gRoot) return @{};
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
        return @{
            @"id": esp_hex64(wp ? wp.remote : 0),
            @"class": gWinRemoteClass ?: (gWinIsPassive ? @"AXUIPassiveWindow" : @"ESPWindow"),
            @"remoteClass": gWinRemoteClass ?: @"",
            @"isAXUIPassiveWindow": @(gWinIsPassive ? YES : NO),
            @"forcedHitTestNil": @(gWinForcedHitTestNil ? YES : NO),
            @"hitTestNil": @(remoteProbeNil ? YES : NO),
            @"hitTestRemoteNil": @(remoteProbeNil ? YES : NO),
            @"hitTestLocalNil": @(localProbeNil ? YES : NO),
            @"hitTestTarget": probeTarget ?: @"?",
            @"hitTestImpl": esp_hex64(gWinHitTestIMP),
            @"uiWindowHitTestImpl": esp_hex64(gUIWindowHitTestIMP),
            @"ignoresHitTestIvar": @(gWinHasIgnoresHitTestIvar ? YES : NO),
            @"level": @((double)gWin.windowLevel),
            @"hidden": @((BOOL)gWin.hidden),
            @"userInteractionEnabled": @((BOOL)gWin.userInteractionEnabled),
            @"rootUserInteractionEnabled": @((BOOL)gRoot.userInteractionEnabled),
            @"webviewUserInteractionEnabled": @(webviewInteraction),
            @"webviewScrollEnabled": @(webviewScrollEnabled),
            @"width": @((double)gBounds.size.width),
            @"height": @((double)gBounds.size.height),
        };
    } @catch (id e) {
        return @{};
    }
}

static NSMutableDictionary *esp_status_dict(void) {
    const EspProviderStatus *st = esp_provider_status();
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    NSString *ec = [NSString stringWithUTF8String:gCfg.enemyColor] ?: @"#FFFFFF";
    NSString *tc = [NSString stringWithUTF8String:gCfg.teammateColor] ?: @"#30D158";
    NSString *bc = [NSString stringWithUTF8String:gCfg.botColor] ?: @"#FFD60A";
    NSString *pal = [NSString stringWithUTF8String:gCfg.palette] ?: @"";
    NSString *rotReq = gCfg.rotationPref < 0 ? @"auto" : [NSString stringWithFormat:@"%d", gCfg.rotationPref];
    NSString *progress = (st->progress[0] && (gRunning || gCfg.demo)) ? [NSString stringWithUTF8String:st->progress] : @"";
    if (!progress.length && gProgress[0]) progress = [NSString stringWithUTF8String:gProgress];
    NSString *providerErr = st->lastError[0] ? [NSString stringWithUTF8String:st->lastError] : @"";
    NSString *target = st->targetName[0] ? [NSString stringWithUTF8String:st->targetName] : @"";
    d[@"ok"] = @YES;
    d[@"name"] = @"ESP";
    d[@"running"] = @(gRunning ? YES : NO);
    d[@"mode"] = gMode ?: @"";
    d[@"requestedMode"] = @"canvas";
    d[@"implemented"] = @YES;
    d[@"injected"] = @((g_rl_ready != 0 && g_inj_ready != 0) ? YES : NO);
    d[@"canvas_ready"] = @(gCanvasReady ? YES : NO);
    d[@"canvas_title_seen"] = @(gCanvasTitleSeen ? YES : NO);
    d[@"canvas_failed"] = @(gCanvasFailed ? YES : NO);
    d[@"canvas_error"] = gCanvasError ?: @"";
    d[@"lastError"] = gLastError ?: @"";
    d[@"updateHz"] = @(gCfg.updateHz);
    d[@"targetHz"] = @(gTargetHz);
    d[@"fps"] = @(gFPS);
    d[@"frame_ms"] = @(gFrameMs);
    d[@"draw_ms"] = @(gDrawMs);
    d[@"loop_fps"] = @(gLoopFps);
    d[@"js_fps"] = @(gJsFps);
    d[@"js_draw_ms"] = @(gJsDrawMs);
    d[@"js_n"] = @(gJsN);
    d[@"send_ms"] = @(gSendMs);
    d[@"send_ewma_ms"] = @(gSendEwmaMs);
    d[@"update_ms"] = @(gUpdateMs);
    d[@"dropped_sends"] = @(gDroppedSends);
    d[@"frames"] = @(gFrames);
    d[@"payload_bytes"] = @(gLastPayloadBytes);
    d[@"footprint_mb"] = @(gFootprintMB);
    d[@"footprint_limit_mb"] = @(ESP_FOOTPRINT_LIMIT_MB);
    d[@"demo"] = @(gCfg.demo ? YES : NO);
    d[@"progress"] = progress;
    d[@"orientation"] = @{
        @"rotation": @(gLastRotation),
        @"requested": rotReq,
        @"source": esp_rotation_source_name(),
        @"deviceOrientation": @(gDevOrientRaw),
        @"statusBarOrientation": @(gStatusBarOrientRaw),
        @"sceneOrientation": @(gSceneOrientRaw),
        @"cameraLandscape": @((st->camValid && st->camW > st->camH) ? YES : NO),
        @"logicalWidth": @(esp_logical_width()),
        @"logicalHeight": @(esp_logical_height()),
        @"viewport": @{
            @"innerWidth": @(gViewportW), @"innerHeight": @(gViewportH), @"dpr": @(gViewportDpr),
            @"visualViewportOffsetTop": @(gViewportOffTop), @"visualViewportOffsetLeft": @(gViewportOffLeft),
            @"visualViewportHeight": @(gViewportVH),
        },
    };
    d[@"config"] = @{
        @"enabled": @(gCfg.enabled ? YES : NO), @"autoStart": @(gCfg.autoStart ? YES : NO), @"demo": @(gCfg.demo ? YES : NO),
        @"rotation": rotReq,
        @"boxStyle": gCfg.boxStyle ? @"box" : @"corners",
        @"showBox": @(gCfg.showBox ? YES : NO), @"showBones": @(gCfg.showBones ? YES : NO),
        @"showHpBar": @(gCfg.showHpBar ? YES : NO), @"showSnapline": @(gCfg.showSnapline ? YES : NO),
        @"showNames": @(gCfg.showNames ? YES : NO), @"showDistance": @(gCfg.showDistance ? YES : NO),
        @"hideBots": @(gCfg.hideBots ? YES : NO), @"showStats": @(gCfg.showStats ? YES : NO),
        @"showBreakdown": @(gCfg.showBreakdown ? YES : NO), @"showProgress": @(gCfg.showProgress ? YES : NO),
        @"useTeamPalette": @(gCfg.useTeamPalette ? YES : NO),
        @"enemyColor": ec, @"teammateColor": tc, @"botColor": bc, @"palette": pal,
        @"maxEntities": @(gCfg.maxEntities), @"maxDistance": @(gCfg.maxDistance),
        @"distanceTopN": @(gCfg.distanceTopN), @"updateHz": @(gCfg.updateHz),
    };
    d[@"entities"] = @{
        @"detected": @(st->detected), @"team": @(st->teamCount), @"enemy": @(st->enemyCount),
        @"bot": @(st->botCount), @"self": @(st->selfCount), @"rendered": @(gRenderedCount),
        @"visible": @(st->visible), @"inFront": @(st->inFrontCount), @"onScreen": @(st->onScreenCount),
        @"avatars": @(st->avatarsEntries), @"avatarsUsed": @(st->avatarsUsed), @"pendingResolve": @(st->pendingResolve),
    };
    d[@"provider"] = @{
        @"engineReady": @(st->engineReady ? YES : NO), @"targetFound": @(st->targetFound ? YES : NO),
        @"pid": @(st->pid), @"target": target,
        @"base": esp_hex64(st->base), @"baseOK": @(st->baseOK ? YES : NO),
        @"camOK": @(st->camOK ? YES : NO), @"camValid": @(st->camValid ? YES : NO),
        @"camW": @(st->camW), @"camH": @(st->camH), @"camFov": @(st->camFov),
        @"genvOK": @(st->genvOK ? YES : NO), @"posOK": @(st->posOK ? YES : NO),
        @"spaceOK": @(st->spaceOK ? YES : NO), @"avatarsOK": @(st->avatarsOK ? YES : NO),
        @"stage": @(st->stage), @"stageName": esp_stage_name(st->stage),
        @"progress": progress,
        @"lastError": providerErr,
        @"updateMs": @(st->updateMs),
        @"reads": @((unsigned long long)st->reads), @"readFailures": @((unsigned long long)st->readFailures),
        @"demo": @(st->demo ? YES : NO),
    };
    d[@"window"] = esp_window_dict();
    d[@"modes"] = @[
        @{@"name": @"canvas", @"available": @YES,
          @"note": @"SpringBoard WKWebView + HTML canvas on AXUIPassiveWindow (touch-through); game data read read-only by the app (EspProvider)"},
    ];
    d[@"sceneImplemented"] = @NO;
    return d;
}

static NSMutableDictionary *esp_debug_dict(NSDictionary *arguments) {
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    id probeArg = arguments[@"probe"] ?: arguments[@"refresh"];
    BOOL force = esp_bool_arg(probeArg, NO);
    BOOL update = esp_bool_arg(arguments[@"update"], YES);
    if (force) esp_provider_set_force_resolve();
    if (update || force) {
        if (esp_provider_demo() != (gCfg.demo ? 1 : 0)) esp_provider_set_demo(gCfg.demo ? 1 : 0);
        esp_provider_update();
    }
    const EspProviderStatus *st = esp_provider_status();
    NSMutableDictionary *d = esp_status_dict();
    NSMutableDictionary *raw = [NSMutableDictionary dictionary];
    raw[@"enginePtr"] = esp_hex64(st->enginePtr);
    raw[@"gameplayPtr"] = esp_hex64(st->gameplayPtr);
    raw[@"clientPlayerPtr"] = esp_hex64(st->clientPlayerPtr);
    raw[@"cameraPtr"] = esp_hex64(st->cameraPtr);
    raw[@"camOrigin"] = @[@(st->camOrigin.x), @(st->camOrigin.y), @(st->camOrigin.z)];
    NSMutableArray *mat = [NSMutableArray arrayWithCapacity:12];
    for (int i = 0; i < 12; i++) [mat addObject:@(st->camMatrix[i])];
    raw[@"camMatrix"] = mat;
    raw[@"camFov"] = @(st->camFov);
    raw[@"camNear"] = @(st->camNear);
    raw[@"camFar"] = @(st->camFar);
    raw[@"camW"] = @(st->camW);
    raw[@"camH"] = @(st->camH);
    raw[@"camFlag430"] = @(st->camFlag430);
    raw[@"camOK"] = @(st->camOK ? YES : NO);
    raw[@"camValid"] = @(st->camValid ? YES : NO);
    raw[@"runtimePtr"] = esp_hex64(st->runtimePtr);
    raw[@"interpPtr"] = esp_hex64(st->interpPtr);
    raw[@"builtinsPtr"] = esp_hex64(st->builtinsPtr);
    raw[@"genvPtr"] = esp_hex64(st->genvPtr);
    raw[@"playerObj"] = esp_hex64(st->playerObj);
    raw[@"combatPlayerObj"] = esp_hex64(st->combatPlayerObj);
    raw[@"spaceObj"] = esp_hex64(st->spaceObj);
    raw[@"avatarsDict"] = esp_hex64(st->avatarsDict);
    raw[@"localPos"] = @[@(st->localPos.x), @(st->localPos.y), @(st->localPos.z)];
    raw[@"posOK"] = @(st->posOK ? YES : NO);
    raw[@"genvOK"] = @(st->genvOK ? YES : NO);
    raw[@"spaceOK"] = @(st->spaceOK ? YES : NO);
    raw[@"avatarsOK"] = @(st->avatarsOK ? YES : NO);
    raw[@"avatarsUsed"] = @(st->avatarsUsed);
    raw[@"avatarsEntries"] = @(st->avatarsEntries);
    raw[@"avatarsKind"] = @(st->avatarsKind);
    raw[@"pendingResolve"] = @(st->pendingResolve);
    raw[@"distScale"] = @(ESP_DISTANCE_SCALE);
    raw[@"entityHeightUnits"] = @(ESP_ENTITY_HEIGHT_UNITS);
    raw[@"updateMs"] = @(st->updateMs);
    raw[@"reads"] = @((unsigned long long)st->reads);
    raw[@"readFailures"] = @((unsigned long long)st->readFailures);
    raw[@"progress"] = st->progress[0] ? [NSString stringWithUTF8String:st->progress] : @"";
    raw[@"lastError"] = st->lastError[0] ? [NSString stringWithUTF8String:st->lastError] : @"";
    d[@"providerRaw"] = raw;
    d[@"title"] = gTitleLast ?: @"";
    const EspEntity *ents = esp_provider_entities();
    int n = esp_provider_entity_count();
    NSMutableArray *rows = [NSMutableArray arrayWithCapacity:(NSUInteger)(n > 0 ? n : 0)];
    for (int i = 0; i < n; i++) {
        const EspEntity *e = &ents[i];
        char attrs[160];
        esp_provider_attr_names(e->attrMask, attrs, sizeof attrs);
        NSString *kindName = e->kind == ESP_KIND_SELF ? @"self" : e->kind == ESP_KIND_TEAM ? @"team" : e->kind == ESP_KIND_BOT ? @"bot" : @"enemy";
        NSMutableDictionary *ed = [NSMutableDictionary dictionary];
        ed[@"index"] = @(i);
        ed[@"id"] = e->id[0] ? [NSString stringWithUTF8String:e->id] : @"";
        ed[@"name"] = e->name[0] ? [NSString stringWithUTF8String:e->name] : @"";
        ed[@"typeName"] = e->typeName[0] ? [NSString stringWithUTF8String:e->typeName] : @"";
        ed[@"className"] = e->className[0] ? [NSString stringWithUTF8String:e->className] : @"";
        ed[@"kind"] = @(e->kind);
        ed[@"kindName"] = kindName;
        ed[@"isSelf"] = @(e->isSelf ? YES : NO);
        ed[@"isTeammate"] = @(e->isTeammate ? YES : NO);
        ed[@"isEnemy"] = @(e->isEnemy ? YES : NO);
        ed[@"isBot"] = @(e->isBot ? YES : NO);
        ed[@"inTeamKnown"] = @(e->inTeamKnown ? YES : NO);
        ed[@"isInTeam"] = @(e->isInTeam ? YES : NO);
        ed[@"hasTeam"] = @(e->hasTeam ? YES : NO);
        ed[@"team"] = @(e->team);
        ed[@"hasOriName"] = @(e->hasOriName ? YES : NO);
        ed[@"oriName"] = e->oriName[0] ? [NSString stringWithUTF8String:e->oriName] : @"";
        ed[@"hasPosition"] = @(e->hasPosition ? YES : NO);
        ed[@"world"] = @[@(e->world.x), @(e->world.y), @(e->world.z)];
        ed[@"distanceRaw"] = @(e->distance);
        ed[@"distanceMeters"] = @(e->distanceMeters);
        ed[@"inFront"] = @(e->inFront ? YES : NO);
        ed[@"onScreen"] = @(e->onScreen ? YES : NO);
        ed[@"hasBox"] = @(e->hasBox ? YES : NO);
        ed[@"box"] = @{@"l": @(e->left), @"t": @(e->top), @"r": @(e->right), @"b": @(e->bottom)};
        ed[@"hasHp"] = @(e->hasHp ? YES : NO);
        ed[@"hp"] = @(e->hp);
        ed[@"alive"] = @(e->alive ? YES : NO);
        ed[@"hasBones"] = @(e->hasBones ? YES : NO);
        ed[@"attrMask"] = @(e->attrMask);
        ed[@"attrNames"] = attrs[0] ? [NSString stringWithUTF8String:attrs] : @"";
        ed[@"resolved"] = @(e->resolved ? YES : NO);
        ed[@"avatarPtr"] = esp_hex64(e->avatarPtr);
        ed[@"modelPtr"] = esp_hex64(e->modelPtr);
        ed[@"skeletonPtr"] = esp_hex64(e->skeletonPtr);
        [rows addObject:ed];
    }
    d[@"entities"] = rows;
    return d;
}

// ---------------- start / stop / prefs / API ----------------
static void esp_ensure_config(void) {
    if (!gConfigLoaded) {
        esp_config_defaults(&gCfg);
        gConfigLoaded = 1;
        esp_load_config_from_prefs();
        gLastEnabledPref = gCfg.enabled ? 1 : 0;
    }
}

static BOOL esp_start_internal(void) {
    esp_ensure_config();
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        esp_set_error(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return NO;
    }
    if (gRunning) return YES;
    if (!esp_ensure_window()) return NO;
    @try { gWin.hidden = NO; } @catch (id e) { esp_set_error([NSString stringWithFormat:@"show window: %@", e]); return NO; }
    if (!esp_canvas_setup()) {
        NSString *why = gCanvasError.length ? gCanvasError : @"canvas setup failed";
        esp_set_error(why);
        @try { gWin.hidden = YES; } @catch (id e) {}
        return NO;
    }
    gMode = @"canvas";
    gRunning = YES;
    gCanvasFailed = NO;
    if (esp_provider_demo() != (gCfg.demo ? 1 : 0)) esp_provider_set_demo(gCfg.demo ? 1 : 0);
    gLastRotation = -1;
    gRotationSource = 0;
    gLastOrientPoll = 0;
    esp_detect_rotation(CACurrentMediaTime());
    if (gLastRotation != 0 && gLastRotation != 90 && gLastRotation != 180 && gLastRotation != 270) gLastRotation = 0;
    esp_reset_stats();
    esp_schedule_timer();
    rl_log(@"[esp] start mode=canvas update_hz=%d demo=%d rot=%d maxEntities=%d maxDistance=%d show(box=%d bones=%d hp=%d snap=%d names=%d dist=%d) hideBots=%d palette=%d colors=%s/%s/%s",
          gCfg.updateHz, gCfg.demo ? 1 : 0, gLastRotation, gCfg.maxEntities, gCfg.maxDistance,
          gCfg.showBox, gCfg.showBones, gCfg.showHpBar, gCfg.showSnapline, gCfg.showNames, gCfg.showDistance, gCfg.hideBots,
          gCfg.useTeamPalette, gCfg.enemyColor, gCfg.teammateColor, gCfg.botColor);
    return YES;
}

static void esp_stop_internal(void) {
    esp_cancel_timer();
    esp_canvas_teardown();
    @try { if (gWin) gWin.hidden = YES; } @catch (id e) {}
    gRunning = NO;
    gMode = nil;
    gFPS = 0; gFrameMs = 0; gDrawMs = 0; gLoopFps = 0;
    rl_log(@"[esp] stop");
}

static void esp_prefs_changed(void) {
    if (g_rl_ready == 0) return;
    BOOL wasRunning = gRunning;
    EspConfig old = gCfg;
    BOOL oldEnabled = gLastEnabledPref ? YES : NO;
    esp_load_config_from_prefs();
    gLastEnabledPref = gCfg.enabled ? 1 : 0;
    if (esp_provider_demo() != (gCfg.demo ? 1 : 0)) esp_provider_set_demo(gCfg.demo ? 1 : 0);
    if (gCfg.enabled != oldEnabled) {
        if (gCfg.enabled) { if (!gRunning) esp_handle(@{@"enabled": @YES}); }
        else { if (gRunning) esp_handle(@{@"enabled": @NO}); }
        return;
    }
    if (gRunning && old.updateHz != gCfg.updateHz) esp_schedule_timer();
    if (wasRunning) {
        rl_log(@"[esp] prefs updated update_hz=%d demo=%d rotPref=%d box=%d bones=%d hp=%d snap=%d names=%d dist=%d hideBots=%d palette=%d colors=%s/%s/%s",
              gCfg.updateHz, gCfg.demo, gCfg.rotationPref, gCfg.showBox, gCfg.showBones, gCfg.showHpBar, gCfg.showSnapline,
              gCfg.showNames, gCfg.showDistance, gCfg.hideBots, gCfg.useTeamPalette, gCfg.enemyColor, gCfg.teammateColor, gCfg.botColor);
    }
}

__attribute__((constructor)) static void esp_ctor(void) {
    esp_config_defaults(&gCfg);
    gConfigLoaded = 0;
    gLastRotation = 0;
    esp_ensure_config();
    rl_log(@"[esp] ESP tweak loaded (g_rl_ready=%d)", g_rl_ready);
    @try {
        rl_pref_changed("ESP", ^{ esp_prefs_changed(); });
        if (gCfg.autoStart || gCfg.enabled) {
            rl_log(@"[esp] autoStart/enabled pref is on: starting ESP overlay");
            dispatch_async(rl_tweak_queue(), ^{
                @try { if (!gRunning) esp_start_internal(); }
                @catch (id e) { rl_log(@"[esp] autoStart exception: %@", e); }
            });
        }
    } @catch (id e) {
        rl_log(@"[esp] constructor exception: %@", e);
    }
}

int esp_start(void) {
    if (g_rl_ready == 0) return -1;
    NSDictionary *r = esp_handle(@{@"enabled": @YES});
    return [r[@"ok"] boolValue] ? 0 : -1;
}

int esp_stop(void) {
    if (g_rl_ready != 0) esp_stop_internal();
    return 0;
}

NSDictionary *esp_status(void) {
    esp_ensure_config();
    return [esp_status_dict() copy];
}

NSDictionary *esp_debug(NSDictionary *arguments) {
    esp_ensure_config();
    return [esp_debug_dict(arguments) copy];
}

NSDictionary *esp_handle(NSDictionary *arguments) {
    esp_ensure_config();
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        return @{@"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first (or run_action inject)",
                 @"running": @(gRunning ? YES : NO), @"injected": @NO};
    }
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    gLastError = nil;
    BOOL haveEnabled = arguments[@"enabled"] != nil && ![arguments[@"enabled"] isKindOfClass:NSNull.class];
    BOOL enabled = haveEnabled ? esp_bool_arg(arguments[@"enabled"], gRunning) : gRunning;
    EspConfig old = gCfg;
    NSArray<NSString *> *applied = esp_apply_config_args(&gCfg, arguments);
    BOOL updateHzChanged = (old.updateHz != gCfg.updateHz);
    if (applied.count) {
        if (esp_provider_demo() != (gCfg.demo ? 1 : 0)) esp_provider_set_demo(gCfg.demo ? 1 : 0);
        if (gRunning && updateHzChanged) esp_schedule_timer();
    }
    if (applied.count && esp_bool_arg(arguments[@"save"], NO)) {
        for (NSString *key in applied) {
            id v = arguments[key];
            if (v && ![v isKindOfClass:NSNull.class]) prefs_set(@"ESP", key, v);
        }
        prefs_set(@"ESP", @"enabled", @(enabled));
    }
    if (!enabled) {
        if (gRunning) esp_stop_internal();
        NSMutableDictionary *d = [esp_status_dict() mutableCopy];
        d[@"ok"] = @YES;
        d[@"stopped"] = @YES;
        if (applied.count) d[@"configApplied"] = applied;
        return d;
    }
    if (!gRunning) {
        if (!esp_start_internal()) {
            NSMutableDictionary *d = [esp_status_dict() mutableCopy];
            d[@"ok"] = @NO;
            d[@"error"] = gLastError ?: @"esp could not start";
            return d;
        }
    }
    NSMutableDictionary *d = [esp_status_dict() mutableCopy];
    d[@"ok"] = @YES;
    if (applied.count) d[@"configApplied"] = applied;
    return d;
}
