// ScriptCanvas.m - generic SpringBoard canvas overlay for JavaScript scripts (see jinsb/ScriptCanvas.h).
//
// Native renderer (fixes11): no WebView/WebContent is used. A transparent, touch-through overlay window
// (AXUIPassiveWindow, or ScriptCanvasWindow with forced remote hitTest nil) hosts a SpringBoard CALayer that
// displays frames rendered with CoreGraphics in this app into a triple-buffered shared-memory bitmap
// (/private/var/tmp/jinsb_canvas_<pid>_<n>.bin, mapped by both jinsb and SpringBoard). A CADisplayLink hosted in
// SpringBoard (target = ScriptCanvasRootView.sc_displayTick:) drives the frame loop; its preferredFrameRateRange
// follows the device maximum refresh rate and the scene's targetFps (60..max, preferred targetFps). Scene updates
// are only redrawn when a new scene arrived and the targetFps interval elapsed. Scripts push the same scene JSON
// as before ({rotation, targetFps, ops:[...]}); ops rect/corners/line/poly/circle(fill)/text reproduce the former
// HTML canvas renderer. Orientation and rotation handling (logical upright coordinates rotated into the portrait
// window buffer) stay identical. If CADisplayLink cannot be used, an app-side 60 Hz timer drives the same renderer
// and diagnostics report driver=timer.
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreText/CoreText.h>
#import <math.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <stdatomic.h>
#import <pthread.h>
#import <fcntl.h>
#import <unistd.h>
#import <sys/mman.h>
#import <sys/stat.h>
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

// SpringBoard's private method (the same source MilkyWay/Atria use) and the FrontBoardServices observer.
// Both return a UIInterfaceOrientation value (1..4).
@interface UIApplication (ScriptCanvasActiveOrientation)
- (NSInteger)activeInterfaceOrientation;
@end
@interface FBSOrientationObserver : NSObject
- (NSInteger)activeInterfaceOrientation;
@end

static void sc_display_tick(void);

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
// CADisplayLink target in SpringBoard (installed in the twin class); the actual render runs in this app.
- (void)sc_displayTick:(id)link { (void)link; sc_display_tick(); }
@end

#define SC_MAX_JS_BYTES 65536u
#define SC_MAX_OPS 4096u
#define SC_SLOTS 3
#define SC_RENDER_SCALE 1.0
#define SC_BITMAP_INFO ((uint32_t)(kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big))
#define SC_MAX_EWMA_MS 80.0
#define SC_PROBE_INTERVAL_S 0.75

static ScriptCanvasWindow *gWin;
static ScriptCanvasRootView *gRoot;
static CALayer *gLayer;
static uint64_t gLayerRemote;
static CADisplayLink *gDisplayLink;
static dispatch_source_t gFallbackTimer;
static CGRect gBounds;
static BOOL gWinIsPassive, gWinForcedHitTestNil;
static NSString *gWinRemoteClass;
static uint64_t gWinHitTestIMP, gUIWindowHitTestIMP;
static BOOL gWinHasIgnoresHitTestIvar, gWinRemoteHitTestNil;
static NSString *gWinHitTestTarget;
static BOOL gShown, gNativeReady, gUseTimerDriver;
static NSString *gCustomHTML, *gOwner, *gLastError;

static pthread_mutex_t gRenderLock = PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t gExecLock = PTHREAD_MUTEX_INITIALIZER;
static NSDictionary *gPendingScene, *gActiveScene;
static BOOL gNeedsDraw;
static int gPendingGen, gActiveGen;

static int gBufW, gBufH, gBufStride;
static size_t gSlotSize, gShmTotal;
static int gShmFD = -1;
static void *gShmLocal = MAP_FAILED;
static uint64_t gShmRemoteBase, gShmColorSpace;
static int gShmRemoteFD = -1;
static char gShmPath[200];
static CGColorSpaceRef gLocalColorSpace;
static CGContextRef gSlotCtx[SC_SLOTS];
static int gSlotIndex;
static _Atomic unsigned gCanvasSeq;

static BOOL gTitleSeen, gTitleReady;
static NSString *gTitleLast, *gLastDropReason;
static double gStartTime, gLastTitleChange, gSendEwmaMs, gLastSendMs, gLastSendAt, gLastDropAt;
static unsigned long gPushes, gDropped, gProbeSends, gBackpressureDrops;
static BOOL gBackpressured;
static long gLastBytes;
static double gFps, gDrawMs, gViewW, gViewH, gDpr, gOffTop, gOffLeft, gVH;
static int gOpsCount, gRenderRot;
static int gLastRotation, gRotationSource;
static BOOL gHaveRotation, gOrientNotifStarted;
static int gDevOrientRaw, gStatusBarOrientRaw, gSceneOrientRaw, gActiveOrientRaw, gFbsOrientRaw;
static double gLastOrientPoll;
static int gDeviceMaxFps = 60;
static float gPrefFpsMin, gPrefFpsMax, gPrefFpsPreferred;
static BOOL gPrefFpsApplied;
static char gPrefFpsSelector[64];
static double gTargetFps, gDrawFps;
static double gLastTickTime, gTickAcc, gFpsWindowStart, gLastDrawTime, gLastRateLog;
static int gTickCnt, gFpsWindowDraws, gTotalTicks;
static double gSetupTime;
static int gEvalIgnores;

static void sc_error(NSString *message) {
    gLastError = [message copy];
    if (message.length) rl_log(@"[scriptcanvas] error: %@", message);
}

static int sc_device_max_fps(void) {
    int value = 60;
    @try { NSInteger m = [UIScreen mainScreen].maximumFramesPerSecond; if (m > 0) value = (int)m; } @catch (id e) {}
    return value > 0 ? value : 60;
}

// Public setter only (same safe path as the fixes7 hotfix): CADisplayLink answers setPreferredFrameRateRange: on
// iOS 15+. The CAFrameRateRange HFA (3 floats) is passed directly in v0/v1/v2 (q0/q1/q2) of the pump register frame.
static BOOL sc_remote_set_frame_rate(id object, float lo, float hi, float preferred) {
    RLProxy *p = rl_as_proxy(object);
    uint64_t r = p ? p.remote : 0;
    if (!r) return NO;
    if (![object respondsToSelector:@selector(setPreferredFrameRateRange:)]) return NO;
    uint8_t frame[0xE0], ret[0xE0];
    memset(frame, 0, sizeof frame); memset(ret, 0, sizeof ret);
    ((uint64_t *)frame)[0] = r; ((uint64_t *)frame)[1] = rl_sel("setPreferredFrameRateRange:");
    memcpy(frame + 0x50, &lo, sizeof(float));
    memcpy(frame + 0x50 + 16, &hi, sizeof(float));
    memcpy(frame + 0x50 + 32, &preferred, sizeof(float));
    return rl_raw(pump_fn("objc_msgSend"), frame, (uint32_t)sizeof frame, ret, 0) == 0;
}

static void sc_update_display_link_rate(double targetFps, BOOL forceLog) {
    const int maxFps = sc_device_max_fps();
    gDeviceMaxFps = maxFps;
    double want = targetFps > 0 ? targetFps : (double)maxFps;
    if (want < 15) want = 15;
    if (want > maxFps) want = maxFps;
    float preferred = (float)want;
    float lo = (float)(want >= 60 ? 60 : want);
    float hi = (float)maxFps;
    if (hi < lo) hi = lo;
    if (preferred < lo) preferred = lo;
    if (preferred > hi) preferred = hi;
    BOOL changed = fabsf(gPrefFpsMin - lo) > 0.5f || fabsf(gPrefFpsMax - hi) > 0.5f || fabsf(gPrefFpsPreferred - preferred) > 0.5f;
    gPrefFpsMin = lo; gPrefFpsMax = hi; gPrefFpsPreferred = preferred;
    BOOL applied = NO;
    if (gDisplayLink) {
        @try { applied = sc_remote_set_frame_rate(gDisplayLink, lo, hi, preferred); } @catch (id e) { applied = NO; }
    }
    gPrefFpsApplied = applied ? YES : NO;
    if (applied) strlcpy(gPrefFpsSelector, "setPreferredFrameRateRange:", sizeof gPrefFpsSelector);
    else gPrefFpsSelector[0] = 0;
    double now = CACurrentMediaTime();
    if (forceLog || (changed && now - gLastRateLog > 1.0)) {
        gLastRateLog = now;
        rl_log(@"[scriptcanvas] frame rate request: targetFps=%.0f deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d driver=%s",
              want, maxFps, (double)lo, (double)hi, (double)preferred, applied ? 1 : 0,
              gUseTimerDriver ? "timer" : "CADisplayLink");
    }
}

// ---------------- native scene drawing (CoreGraphics) ----------------
typedef struct { CGFloat r, g, b, a; } SCRGB;

static SCRGB sc_parse_color(id value, SCRGB def) {
    if (![value isKindOfClass:NSString.class]) return def;
    const char *s = [(NSString *)value UTF8String];
    if (!s) return def;
    while (*s == ' ' || *s == '\t') s++;
    if (!strncmp(s, "rgba(", 5) || !strncmp(s, "rgb(", 4)) {
        const char *p = strchr(s, '(');
        if (!p) return def;
        double r = 0, g = 0, b = 0, a = 1;
        int n = sscanf(p + 1, "%lf , %lf , %lf , %lf", &r, &g, &b, &a);
        if (n >= 3) {
            if (r > 1.0) r /= 255.0; if (g > 1.0) g /= 255.0; if (b > 1.0) b /= 255.0;
            SCRGB c = { (CGFloat)r, (CGFloat)g, (CGFloat)b, (CGFloat)(n >= 4 ? a : 1.0) };
            return c;
        }
        return def;
    }
    if (s[0] == '#') {
        size_t len = strlen(s);
        unsigned r = 255, g = 255, b = 255, a = 255;
        if (len == 4) {
            sscanf(s + 1, "%1x%1x%1x", &r, &g, &b);
            r *= 17; g *= 17; b *= 17;
        } else if (len >= 7) {
            sscanf(s + 1, "%2x%2x%2x", &r, &g, &b);
            if (len >= 9) sscanf(s + 7, "%2x", &a);
        }
        SCRGB c = { r / 255.0, g / 255.0, b / 255.0, a / 255.0 };
        return c;
    }
    return def;
}

static double sc_num(id value, double def) {
    if ([value isKindOfClass:NSNumber.class]) return [value doubleValue];
    if ([value isKindOfClass:NSString.class]) {
        double d = 0;
        if (sscanf([(NSString *)value UTF8String] ?: "", "%lf", &d) == 1) return d;
    }
    return def;
}

static void sc_set_stroke(CGContextRef ctx, SCRGB c, double lw) {
    CGContextSetRGBStrokeColor(ctx, c.r, c.g, c.b, c.a);
    CGContextSetLineWidth(ctx, (CGFloat)(lw > 0 ? lw : 1.0));
}

static void sc_apply_dash(CGContextRef ctx, NSDictionary *op) {
    id dash = op[@"dash"];
    if ([dash isKindOfClass:NSArray.class] && [dash count] > 0) {
        CGFloat seg[16];
        NSUInteger n = MIN((NSUInteger)16, [dash count]);
        for (NSUInteger i = 0; i < n; i++) {
            double v = sc_num(dash[i], 0);
            seg[i] = (CGFloat)(v > 0 ? v : 1.0);
        }
        CGContextSetLineDash(ctx, 0, seg, n);
    } else {
        CGContextSetLineDash(ctx, 0, NULL, 0);
    }
}

static void sc_reset_dash(CGContextRef ctx) { CGContextSetLineDash(ctx, 0, NULL, 0); }

// Draw a single text op with CoreText (Helvetica/Menlo, weight >=600 bold, alignment, shadow stroke, maxw condense).
static void sc_draw_text(CGContextRef ctx, NSDictionary *op) {
    id sObj = op[@"s"];
    NSString *text = sObj == nil ? @"" : ([sObj isKindOfClass:NSString.class] ? sObj : [sObj description]);
    if (!text.length) return;
    double size = sc_num(op[@"size"], 11.0);
    if (!(size >= 1.0 && size <= 256.0)) size = 11.0;
    double weight = sc_num(op[@"weight"], 500.0);
    BOOL mono = [op[@"mono"] isKindOfClass:NSNumber.class] ? [op[@"mono"] boolValue] : NO;
    BOOL shadow = op[@"shadow"] == nil ? YES : ([op[@"shadow"] isKindOfClass:NSNumber.class] ? [op[@"shadow"] boolValue] : YES);
    double maxw = sc_num(op[@"maxw"], 0.0);
    double x = sc_num(op[@"x"], 0.0), y = sc_num(op[@"y"], 0.0);
    NSString *align = [op[@"align"] isKindOfClass:NSString.class] ? op[@"align"] : @"left";
    SCRGB col = sc_parse_color(op[@"c"], (SCRGB){1, 1, 1, 1});

    const char *fontName = mono ? (weight >= 600 ? "Menlo-Bold" : "Menlo-Regular")
                                : (weight >= 600 ? "Helvetica-Bold" : "Helvetica");
    CFStringRef fname = CFStringCreateWithCString(NULL, fontName, kCFStringEncodingUTF8);
    CTFontRef font = fname ? CTFontCreateWithName(fname, (CGFloat)size, NULL) : NULL;
    if (fname) CFRelease(fname);
    if (!font) return;
    CFStringRef cfText = CFStringCreateWithCString(NULL, text.UTF8String ?: "", kCFStringEncodingUTF8);
    if (!cfText) { CFRelease(font); return; }

    CFAttributedStringRef makeLine = NULL;
    CTLineRef line = NULL;
    for (int pass = 0; pass < (shadow ? 2 : 1); pass++) {
        BOOL shadowPass = shadow && pass == 0;
        CGFloat cr = shadowPass ? 0.0 : col.r, cg = shadowPass ? 0.0 : col.g, cb = shadowPass ? 0.0 : col.b;
        CGFloat ca = shadowPass ? 0.55 : col.a;
        CGFloat comps[4] = { cr, cg, cb, ca };
        CGColorRef cgcol = CGColorCreate(gLocalColorSpace, comps);
        if (!cgcol) continue;
        CFNumberRef strokeNum = NULL;
        const void *keys[4]; const void *vals[4]; int nk = 0;
        keys[nk] = kCTFontAttributeName; vals[nk] = font; nk++;
        keys[nk] = kCTForegroundColorAttributeName; vals[nk] = cgcol; nk++;
        if (shadowPass) {
            double swPct = (double)(size * 0.22 > 2.0 ? size * 0.22 : 2.0) * 100.0 / size;
            double neg = -swPct;
            strokeNum = CFNumberCreate(NULL, kCFNumberDoubleType, &neg);
            if (strokeNum) { keys[nk] = kCTStrokeWidthAttributeName; vals[nk] = strokeNum; nk++; }
        }
        CFDictionaryRef attrs = CFDictionaryCreate(NULL, keys, vals, nk,
                                                   &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
        if (attrs) {
            CFAttributedStringRef as = CFAttributedStringCreate(NULL, cfText, attrs);
            if (as) {
                if (makeLine) { CFRelease(makeLine); makeLine = NULL; }
                if (line) { CFRelease(line); line = NULL; }
                makeLine = as;
                line = CTLineCreateWithAttributedString(as);
            }
            CFRelease(attrs);
        }
        if (strokeNum) CFRelease(strokeNum);
        CGColorRelease(cgcol);
        if (!line) continue;
        double width = CTLineGetTypographicBounds(line, NULL, NULL, NULL);
        double drawW = width, sx = 1.0;
        if (maxw > 0.5 && width > maxw) { sx = maxw / width; drawW = maxw; }
        double off = 0;
        if ([align isEqualToString:@"center"]) off = -drawW / 2.0;
        else if ([align isEqualToString:@"right"]) off = -drawW;
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, (CGFloat)(x + off), (CGFloat)y);
        CGContextScaleCTM(ctx, (CGFloat)sx, -1.0);
        CGContextSetTextMatrix(ctx, CGAffineTransformIdentity);
        CTLineDraw(line, ctx);
        CGContextRestoreGState(ctx);
        CFRelease(line); line = NULL;
        if (makeLine) { CFRelease(makeLine); makeLine = NULL; }
    }
    CFRelease(cfText);
    CFRelease(font);
}

static void sc_draw_op(CGContextRef ctx, id opObj) {
    if (![opObj isKindOfClass:NSDictionary.class]) return;
    NSDictionary *o = (NSDictionary *)opObj;
    id tObj = o[@"t"];
    if (![tObj isKindOfClass:NSString.class]) return;
    NSString *t = (NSString *)tObj;
    SCRGB white = { 1, 1, 1, 1 };
    if ([t isEqualToString:@"text"]) { sc_draw_text(ctx, o); return; }
    if ([t isEqualToString:@"line"]) {
        double x1 = sc_num(o[@"x1"], 0), y1 = sc_num(o[@"y1"], 0);
        double x2 = sc_num(o[@"x2"], 0), y2 = sc_num(o[@"y2"], 0);
        sc_set_stroke(ctx, sc_parse_color(o[@"c"], white), sc_num(o[@"lw"], 1.0));
        sc_apply_dash(ctx, o);
        CGContextMoveToPoint(ctx, (CGFloat)x1, (CGFloat)y1);
        CGContextAddLineToPoint(ctx, (CGFloat)x2, (CGFloat)y2);
        CGContextStrokePath(ctx);
        sc_reset_dash(ctx);
        return;
    }
    if ([t isEqualToString:@"poly"]) {
        id ptsObj = o[@"pts"];
        if (![ptsObj isKindOfClass:NSArray.class] || [ptsObj count] < 4) return;
        NSArray *pts = (NSArray *)ptsObj;
        sc_set_stroke(ctx, sc_parse_color(o[@"c"], white), sc_num(o[@"lw"], 1.0));
        sc_apply_dash(ctx, o);
        BOOL started = NO;
        for (NSUInteger i = 0; i + 1 < pts.count; i += 2) {
            double x = sc_num(pts[i], 0), y = sc_num(pts[i + 1], 0);
            if (!started) { CGContextMoveToPoint(ctx, (CGFloat)x, (CGFloat)y); started = YES; }
            else CGContextAddLineToPoint(ctx, (CGFloat)x, (CGFloat)y);
        }
        if (started) {
            if ([o[@"closed"] isKindOfClass:NSNumber.class] && [o[@"closed"] boolValue]) CGContextClosePath(ctx);
            CGContextStrokePath(ctx);
        }
        sc_reset_dash(ctx);
        return;
    }
    if ([t isEqualToString:@"circle"]) {
        double x = sc_num(o[@"x"], 0), y = sc_num(o[@"y"], 0), r = sc_num(o[@"r"], 0.1);
        if (r < 0.1) r = 0.1;
        SCRGB col = sc_parse_color(o[@"c"], white);
        BOOL fill = [o[@"fill"] isKindOfClass:NSNumber.class] && [o[@"fill"] boolValue];
        sc_apply_dash(ctx, o);
        CGContextAddEllipseInRect(ctx, CGRectMake((CGFloat)(x - r), (CGFloat)(y - r), (CGFloat)(2 * r), (CGFloat)(2 * r)));
        if (fill) {
            CGContextSetRGBFillColor(ctx, col.r, col.g, col.b, col.a);
            CGContextFillPath(ctx);
        } else {
            sc_set_stroke(ctx, col, sc_num(o[@"lw"], 1.0));
            CGContextStrokePath(ctx);
        }
        sc_reset_dash(ctx);
        return;
    }
    if ([t isEqualToString:@"rect"] || [t isEqualToString:@"corners"]) {
        double x = sc_num(o[@"x"], 0), y = sc_num(o[@"y"], 0);
        double w = sc_num(o[@"w"], 0), h = sc_num(o[@"h"], 0);
        if (w <= 0 || h <= 0) return;
        SCRGB col = sc_parse_color(o[@"c"], white);
        if ([t isEqualToString:@"rect"]) {
            BOOL fill = [o[@"fill"] isKindOfClass:NSNumber.class] && [o[@"fill"] boolValue];
            sc_apply_dash(ctx, o);
            if (fill) {
                CGContextSetRGBFillColor(ctx, col.r, col.g, col.b, col.a);
                CGContextFillRect(ctx, CGRectMake((CGFloat)x, (CGFloat)y, (CGFloat)w, (CGFloat)h));
            } else {
                sc_set_stroke(ctx, col, sc_num(o[@"lw"], 1.0));
                CGContextStrokeRect(ctx, CGRectMake((CGFloat)x, (CGFloat)y, (CGFloat)w, (CGFloat)h));
            }
            sc_reset_dash(ctx);
            return;
        }
        double cl = sc_num(o[@"len"], 0);
        if (!(cl > 0)) cl = fmin(w * 0.30, h * 0.16);
        if (cl < 3) cl = 3;
        if (cl > fmin(w, h) * 0.5) cl = fmin(w, h) * 0.5;
        sc_set_stroke(ctx, col, sc_num(o[@"lw"], 1.0));
        sc_apply_dash(ctx, o);
        CGContextMoveToPoint(ctx, (CGFloat)x, (CGFloat)(y + cl));
        CGContextAddLineToPoint(ctx, (CGFloat)x, (CGFloat)y);
        CGContextAddLineToPoint(ctx, (CGFloat)(x + cl), (CGFloat)y);
        CGContextMoveToPoint(ctx, (CGFloat)(x + w - cl), (CGFloat)y);
        CGContextAddLineToPoint(ctx, (CGFloat)(x + w), (CGFloat)y);
        CGContextAddLineToPoint(ctx, (CGFloat)(x + w), (CGFloat)(y + cl));
        CGContextMoveToPoint(ctx, (CGFloat)(x + w), (CGFloat)(y + h - cl));
        CGContextAddLineToPoint(ctx, (CGFloat)(x + w), (CGFloat)(y + h));
        CGContextAddLineToPoint(ctx, (CGFloat)(x + w - cl), (CGFloat)(y + h));
        CGContextMoveToPoint(ctx, (CGFloat)(x + cl), (CGFloat)(y + h));
        CGContextAddLineToPoint(ctx, (CGFloat)x, (CGFloat)(y + h));
        CGContextAddLineToPoint(ctx, (CGFloat)x, (CGFloat)(y + h - cl));
        CGContextStrokePath(ctx);
        sc_reset_dash(ctx);
        return;
    }
}

static BOOL sc_render_scene(NSDictionary *scene) {
    if (!scene || !gNativeReady || !gSlotCtx[0]) return NO;
    int slot = (gSlotIndex + 1) % SC_SLOTS;
    CGContextRef ctx = gSlotCtx[slot];
    if (!ctx) return NO;
    int rot = (int)sc_num(scene[@"rotation"], 0);
    if (!(rot == 0 || rot == 90 || rot == 180 || rot == 270)) rot = 0;
    NSArray *ops = [scene[@"ops"] isKindOfClass:NSArray.class] ? scene[@"ops"] : @[];
    double W = gBufW / SC_RENDER_SCALE, H = gBufH / SC_RENDER_SCALE;
    CGContextSaveGState(ctx);
    CGContextSetCTM(ctx, CGAffineTransformIdentity);
    CGContextClearRect(ctx, CGRectMake(0, 0, gBufW, gBufH));
    CGContextSetShouldAntialias(ctx, true);
    CGContextSetAllowsAntialiasing(ctx, true);
    CGContextSetLineCap(ctx, kCGLineCapButt);
    CGContextSetLineJoin(ctx, kCGLineJoinMiter);
    // canvas-like y-down coordinates
    CGContextTranslateCTM(ctx, 0, (CGFloat)H);
    CGContextScaleCTM(ctx, (CGFloat)SC_RENDER_SCALE, (CGFloat)-SC_RENDER_SCALE);
    if (rot == 90) { CGContextTranslateCTM(ctx, (CGFloat)W, 0); CGContextRotateCTM(ctx, (CGFloat)M_PI_2); }
    else if (rot == 270) { CGContextTranslateCTM(ctx, 0, (CGFloat)H); CGContextRotateCTM(ctx, (CGFloat)-M_PI_2); }
    else if (rot == 180) { CGContextTranslateCTM(ctx, (CGFloat)W, (CGFloat)H); CGContextRotateCTM(ctx, (CGFloat)M_PI); }
    for (id op in ops) { @try { sc_draw_op(ctx, op); } @catch (id e) {} }
    CGContextRestoreGState(ctx);
    gSlotIndex = slot;
    __sync_synchronize();
    if (!gShmRemoteBase || !gLayerRemote || !gShmColorSpace) return NO;
    uint64_t baseT = gShmRemoteBase + (uint64_t)slot * (uint64_t)gSlotSize;
    uint64_t ctxT = rl_c("CGBitmapContextCreate", 7, baseT, (uint64_t)gBufW, (uint64_t)gBufH, 8ull,
                         (uint64_t)gBufStride, gShmColorSpace, (uint64_t)SC_BITMAP_INFO);
    if (!ctxT) return NO;
    uint64_t imgT = rl_c("CGBitmapContextCreateImage", 1, ctxT);
    rl_c("CGContextRelease", 1, ctxT);
    if (!imgT) return NO;
    rl_m(gLayerRemote, "setContents:", 1, imgT);
    rl_c("CGImageRelease", 1, imgT);
    return YES;
}

static NSString *sc_build_title_locked(void) {
    return [NSString stringWithFormat:
        @"rdy=1;fps=%.1f;dfps=%.1f;tfps=%.0f;draw=%.2f;ops=%d;rot=%d;vw=%.0f;vh=%.0f;dpr=%.2f;vvo=%.0f,%.0f;vvh=%.0f;mode=native;driver=%@",
        gFps, gDrawFps, gTargetFps, gDrawMs, gOpsCount, gRenderRot, gViewW, gViewH, gDpr,
        gOffTop, gOffLeft, gVH, gUseTimerDriver ? @"timer" : @"displaylink"];
}

// ---------------- SpringBoard window / pass-through ----------------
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
        sc_disable_interaction_recursive(root, 0);
        sc_update_passthrough_report(window);
        return YES;
    } @catch (id e) {
        sc_error([NSString stringWithFormat:@"overlay window: %@", e]);
        return NO;
    }
}

// ---------------- orientation ----------------
static int sc_map_device_orientation(int dev) {
    switch (dev) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}
static int sc_map_ui_orientation(int ui) {
    switch (ui) {
        case 1: return 0;
        case 2: return 180;
        case 3: return 90;
        case 4: return 270;
        default: return -1;
    }
}
static int sc_detect_rotation(double now) {
    if (now - gLastOrientPoll >= 0.25) {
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
        @try { UIWindowScene *sc = sc_active_scene(); if (sc) scene = (int)sc.interfaceOrientation; } @catch (id e) { scene = 0; }
        gDevOrientRaw = dev;
        gStatusBarOrientRaw = sb;
        gSceneOrientRaw = scene;
        gActiveOrientRaw = active;
        gFbsOrientRaw = fbs;
        int r = sc_map_ui_orientation(active), src = 1;
        if (r < 0) { r = sc_map_device_orientation(dev); src = 3; }
        if (r < 0) { r = sc_map_ui_orientation(fbs); src = 2; }
        if (r < 0) { r = sc_map_ui_orientation(scene); src = 4; }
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

// ---------------- native renderer lifecycle / frame loop ----------------
static void sc_stop_driver(void) {
    if (gFallbackTimer) {
        dispatch_source_cancel(gFallbackTimer);
        gFallbackTimer = nil;
    }
    if (gDisplayLink) {
        @try { [gDisplayLink invalidate]; } @catch (id e) {}
        gDisplayLink = nil;
    }
    gUseTimerDriver = NO;
}

static void sc_start_fallback_timer(void) {
    if (gFallbackTimer) return;
    gUseTimerDriver = YES;
    gPrefFpsApplied = NO;
    gPrefFpsSelector[0] = 0;
    dispatch_queue_t q = rl_tweak_queue();
    gFallbackTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, q);
    if (!gFallbackTimer) return;
    uint64_t interval = NSEC_PER_SEC / 60;
    dispatch_source_set_timer(gFallbackTimer, dispatch_time(DISPATCH_TIME_NOW, interval), interval, NSEC_PER_MSEC * 3);
    dispatch_source_set_event_handler(gFallbackTimer, ^{ sc_display_tick(); });
    dispatch_resume(gFallbackTimer);
}

static void sc_use_timer_driver(NSString *why) {
    if (gFallbackTimer) return;
    if (gDisplayLink) {
        @try { [gDisplayLink invalidate]; } @catch (id e) {}
        gDisplayLink = nil;
    }
    sc_start_fallback_timer();
    rl_log(@"[scriptcanvas] display driver: fallback 60 Hz timer (%@)", why ?: @"CADisplayLink unavailable");
}

static void sc_check_driver_health(void) {
    if (!gShown || !gNativeReady || gUseTimerDriver) return;
    double now = CACurrentMediaTime();
    if (!gDisplayLink) { sc_use_timer_driver(@"no display link"); return; }
    if (gTotalTicks == 0 && now - gSetupTime > 1.2) {
        sc_use_timer_driver(@"CADisplayLink produced no ticks within 1.2 s");
        return;
    }
    if (gLastTickTime > 0 && now - gLastTickTime > 1.5) {
        sc_use_timer_driver(@"CADisplayLink stopped ticking");
    }
}

static void sc_teardown_native(void) {
    pthread_mutex_lock(&gExecLock);
    gNativeReady = NO;
    sc_stop_driver();
    @try { if (gLayer) { [gLayer removeFromSuperlayer]; gLayer = nil; } } @catch (id e) {}
    gLayerRemote = 0;
    for (int i = 0; i < SC_SLOTS; i++) {
        if (gSlotCtx[i]) { CGContextRelease(gSlotCtx[i]); gSlotCtx[i] = NULL; }
    }
    if (gLocalColorSpace) { CGColorSpaceRelease(gLocalColorSpace); gLocalColorSpace = NULL; }
    if (gShmRemoteBase) { @try { rl_c("munmap", 2, gShmRemoteBase, (uint64_t)gShmTotal); } @catch (id e) {} }
    if (gShmRemoteFD >= 0) { @try { rl_c("close", 1, (uint64_t)gShmRemoteFD); } @catch (id e) {} }
    if (gShmColorSpace) { @try { rl_c("CGColorSpaceRelease", 1, gShmColorSpace); } @catch (id e) {} }
    gShmRemoteBase = 0; gShmRemoteFD = -1; gShmColorSpace = 0;
    if (gShmLocal != MAP_FAILED) { munmap(gShmLocal, gShmTotal); gShmLocal = MAP_FAILED; }
    if (gShmFD >= 0) { close(gShmFD); gShmFD = -1; }
    if (gShmPath[0]) { unlink(gShmPath); gShmPath[0] = 0; }
    pthread_mutex_lock(&gRenderLock);
    gPendingScene = nil; gActiveScene = nil; gNeedsDraw = NO;
    gOpsCount = 0; gRenderRot = 0; gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0;
    gTitleLast = nil; gTitleSeen = NO; gTitleReady = NO;
    pthread_mutex_unlock(&gRenderLock);
    gUseTimerDriver = NO;
    gLastTickTime = 0; gTickAcc = 0; gTickCnt = 0; gFpsWindowDraws = 0; gTotalTicks = 0; gLastDrawTime = 0;
    pthread_mutex_unlock(&gExecLock);
}

static BOOL sc_setup_native(NSString **error) {
    if (gNativeReady) return YES;
    if (g_rl_ready == 0 || g_inj_ready == 0) { if (error) *error = @"not injected"; return NO; }
    if (!gWin || !gRoot) { if (error) *error = @"overlay window is missing"; return NO; }
    @try {
        double w = gBounds.size.width, h = gBounds.size.height;
        if (!(w >= 1.0 && h >= 1.0)) { if (error) *error = @"overlay bounds are empty"; return NO; }
        gDeviceMaxFps = sc_device_max_fps();
        gBufW = (int)lround(w * SC_RENDER_SCALE);
        gBufH = (int)lround(h * SC_RENDER_SCALE);
        if (gBufW < 1) gBufW = 1;
        if (gBufH < 1) gBufH = 1;
        gBufStride = gBufW * 4;
        gSlotSize = (size_t)gBufStride * (size_t)gBufH;
        gShmTotal = gSlotSize * SC_SLOTS;
        unsigned seq = atomic_fetch_add(&gCanvasSeq, 1) + 1;
        snprintf(gShmPath, sizeof gShmPath, "/private/var/tmp/jinsb_canvas_%d_%u.bin", (int)getpid(), seq);
        unlink(gShmPath);
        gShmFD = open(gShmPath, O_RDWR | O_CREAT | O_TRUNC, 0666);
        if (gShmFD < 0) { if (error) *error = [NSString stringWithFormat:@"canvas shared file open(%s) failed errno=%d", gShmPath, errno]; return NO; }
        fchmod(gShmFD, 0666);
        if (ftruncate(gShmFD, (off_t)gShmTotal) != 0) {
            if (error) *error = [NSString stringWithFormat:@"canvas shared file ftruncate failed errno=%d", errno];
            close(gShmFD); gShmFD = -1; unlink(gShmPath); return NO;
        }
        gShmLocal = mmap(NULL, gShmTotal, PROT_READ | PROT_WRITE, MAP_SHARED, gShmFD, 0);
        if (gShmLocal == MAP_FAILED) {
            gShmLocal = MAP_FAILED;
            if (error) *error = [NSString stringWithFormat:@"canvas shared file mmap failed errno=%d", errno];
            close(gShmFD); gShmFD = -1; unlink(gShmPath); return NO;
        }
        memset(gShmLocal, 0, gShmTotal);
        uint64_t pathT = rl_cstr(gShmPath);
        int64_t rfd = (int64_t)rl_c("open", 3, pathT, 2ull /* O_RDWR */, 0ull);
        if (rfd <= 0) {
            if (error) *error = [NSString stringWithFormat:@"SpringBoard could not open canvas shared file %s (ret=%lld)", gShmPath, (long long)rfd];
            sc_teardown_native(); return NO;
        }
        gShmRemoteFD = (int)rfd;
        uint64_t rbase = rl_c("mmap", 6, 0ull, (uint64_t)gShmTotal, 3ull /* RW */, 1ull /* MAP_SHARED */, (uint64_t)gShmRemoteFD, 0ull);
        if (!rbase || rbase == ~0ULL) {
            if (error) *error = [NSString stringWithFormat:@"SpringBoard could not mmap canvas shared file (ret=0x%llx)", (unsigned long long)rbase];
            sc_teardown_native(); return NO;
        }
        gShmRemoteBase = rbase;
        gShmColorSpace = rl_c("CGColorSpaceCreateDeviceRGB", 0);
        if (!gShmColorSpace) { if (error) *error = @"SpringBoard CGColorSpaceCreateDeviceRGB failed"; sc_teardown_native(); return NO; }
        gLocalColorSpace = CGColorSpaceCreateDeviceRGB();
        for (int i = 0; i < SC_SLOTS; i++) {
            uint8_t *base = (uint8_t *)gShmLocal + (size_t)i * gSlotSize;
            gSlotCtx[i] = CGBitmapContextCreate(base, (size_t)gBufW, (size_t)gBufH, 8, (size_t)gBufStride,
                                                gLocalColorSpace, SC_BITMAP_INFO);
            if (!gSlotCtx[i]) {
                if (error) *error = @"CGBitmapContextCreate failed for native canvas slot";
                sc_teardown_native(); return NO;
            }
            CGContextSetShouldAntialias(gSlotCtx[i], true);
            CGContextSetAllowsAntialiasing(gSlotCtx[i], true);
        }
        // SpringBoard-side CALayer displaying the shared-memory frames (contents updated with CGImage).
        gLayer = [CALayer layer];
        if (!gLayer) { if (error) *error = @"SpringBoard CALayer could not be created"; sc_teardown_native(); return NO; }
        gLayer.frame = gBounds;
        gLayer.contentsGravity = @"resize";
        gLayer.opaque = NO;
        gLayer.backgroundColor = [UIColor clearColor].CGColor;
        [gRoot.layer addSublayer:gLayer];
        RLProxy *lp = rl_as_proxy(gLayer);
        gLayerRemote = lp ? lp.remote : 0;
        if (!gLayerRemote) { if (error) *error = @"native canvas layer has no remote object"; sc_teardown_native(); return NO; }
        sc_reinforce_passthrough();
        pthread_mutex_lock(&gRenderLock);
        gPendingScene = nil; gActiveScene = nil; gNeedsDraw = NO; gPendingGen = gActiveGen = 0;
        gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0;
        gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0; gBackpressured = NO;
        gLastDropReason = nil; gLastBytes = 0; gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
        gViewW = w; gViewH = h; gDpr = SC_RENDER_SCALE; gOffTop = 0; gOffLeft = 0; gVH = h;
        gLastTickTime = 0; gTickAcc = 0; gTickCnt = 0; gFpsWindowDraws = 0; gTotalTicks = 0; gLastDrawTime = 0;
        gFpsWindowStart = CACurrentMediaTime();
        gTitleLast = nil; gTitleSeen = YES; gTitleReady = YES; gLastTitleChange = 0;
        pthread_mutex_unlock(&gRenderLock);
        gStartTime = CACurrentMediaTime(); gSetupTime = gStartTime;
        gPrefFpsMin = gPrefFpsMax = gPrefFpsPreferred = 0; gPrefFpsApplied = NO; gPrefFpsSelector[0] = 0;
        gDeviceMaxFps = sc_device_max_fps();
        // CADisplayLink hosted in SpringBoard, target = twin root view; ticks call back into this app.
        BOOL linkReady = NO;
        @try {
            gDisplayLink = [CADisplayLink displayLinkWithTarget:gRoot selector:@selector(sc_displayTick:)];
            if (gDisplayLink) {
                [gDisplayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
                linkReady = YES;
            }
        } @catch (id e) {
            rl_log(@"[scriptcanvas] CADisplayLink setup failed: %@", e);
            gDisplayLink = nil;
        }
        sc_update_display_link_rate(0, YES);
        if (!linkReady) sc_use_timer_driver(@"CADisplayLink creation/add failed");
        gNativeReady = YES;
        rl_log(@"[scriptcanvas] native renderer ready: mode=native layer=0x%llx bounds=%.0fx%.0f buffer=%dx%d slots=%d stride=%d shared=%@ driver=%@ deviceMax=%d",
              (unsigned long long)gLayerRemote, w, h, gBufW, gBufH, SC_SLOTS, gBufStride,
              [NSString stringWithUTF8String:gShmPath], gUseTimerDriver ? @"timer" : @"CADisplayLink", gDeviceMaxFps);
        return YES;
    } @catch (id e) {
        if (error) *error = [NSString stringWithFormat:@"native canvas setup exception: %@", e];
        sc_teardown_native();
        return NO;
    }
}

static void sc_display_tick(void) {
    double now = CACurrentMediaTime();
    NSDictionary *scene = nil;
    BOOL shown = NO, rateChanged = NO;
    double rateTarget = 0;
    pthread_mutex_lock(&gRenderLock);
    shown = gShown;
    if (gLastTickTime > 0) {
        double dt = now - gLastTickTime;
        if (dt > 0 && dt < 1.0) { gTickAcc += dt; gTickCnt++; }
    }
    gLastTickTime = now;
    gTotalTicks++;
    if (shown && gNativeReady) {
        if (gPendingScene) {
            NSDictionary *pend = gPendingScene;
            gPendingScene = nil;
            gActiveScene = pend;
            gNeedsDraw = YES;
            double prevTarget = gTargetFps;
            gTargetFps = sc_num(pend[@"targetFps"], 0.0);
            if (!(gTargetFps > 0)) gTargetFps = 0;
            int rot = (int)sc_num(pend[@"rotation"], 0);
            if (!(rot == 0 || rot == 90 || rot == 180 || rot == 270)) rot = 0;
            gRenderRot = rot;
            id ops = pend[@"ops"];
            gOpsCount = [ops isKindOfClass:NSArray.class] ? (int)[ops count] : 0;
            gActiveGen = gPendingGen;
            rateTarget = gTargetFps;
            rateChanged = fabs(prevTarget - gTargetFps) > 0.5;
        }
        if (gActiveScene && gNeedsDraw) {
            double target = gTargetFps;
            BOOL due = !(target > 0 && gLastDrawTime > 0 && (now - gLastDrawTime) < (1.0 / target - 0.00025));
            if (due) {
                scene = gActiveScene;
                gNeedsDraw = NO;
            }
        }
        if (now - gFpsWindowStart >= 0.5) {
            double span = now - gFpsWindowStart;
            if (span > 0.05) {
                gFps = gTickAcc > 0 ? (double)gTickCnt / gTickAcc : 0;
                gDrawFps = (double)gFpsWindowDraws / span;
            }
            gTickAcc = 0; gTickCnt = 0; gFpsWindowDraws = 0; gFpsWindowStart = now;
            gTitleLast = sc_build_title_locked();
            gLastTitleChange = now;
        }
    }
    pthread_mutex_unlock(&gRenderLock);
    if (!shown || !gNativeReady) return;
    if (rateChanged) sc_update_display_link_rate(rateTarget, NO);
    if (!scene) return;
    double t0 = CACurrentMediaTime();
    pthread_mutex_lock(&gExecLock);
    BOOL ok = gNativeReady ? sc_render_scene(scene) : NO;
    pthread_mutex_unlock(&gExecLock);
    double ms = (CACurrentMediaTime() - t0) * 1000.0;
    if (ok && ms >= 0 && ms < 60000) {
        pthread_mutex_lock(&gRenderLock);
        gLastDrawTime = now;
        gFpsWindowDraws++;
        gDrawMs = gDrawMs > 0 ? gDrawMs * 0.8 + ms * 0.2 : ms;
        pthread_mutex_unlock(&gRenderLock);
    }
}

// ---------------- public API ----------------
void script_canvas_set_owner(NSString *owner) { gOwner = [owner copy]; }
NSString *script_canvas_owner(void) { return gOwner ?: @""; }

BOOL script_canvas_show(NSString **error) {
    if (error) *error = nil;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (error) *error = @"not injected: tap Inject on the Log tab first";
        return NO;
    }
    if (!sc_ensure_window()) { if (error) *error = gLastError ?: @"overlay window could not be created"; return NO; }
    if (!gNativeReady) {
        NSString *why = nil;
        if (!sc_setup_native(&why)) {
            if (error) *error = why ?: @"native canvas setup failed";
            gShown = NO;
            @try { gWin.hidden = YES; } @catch (id e) {}
            return NO;
        }
    }
    BOOL wasShown = gShown;
    gWin.hidden = NO;
    gShown = YES;
    if (!gUseTimerDriver && gDisplayLink) { @try { gDisplayLink.paused = NO; } @catch (id e) {} }
    if (!wasShown) {
        pthread_mutex_lock(&gRenderLock);
        gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0; gBackpressured = NO;
        gLastDropReason = nil; gLastBytes = 0; gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
        gNeedsDraw = YES;
        pthread_mutex_unlock(&gRenderLock);
    }
    return YES;
}

void script_canvas_hide(void) {
    gShown = NO;
    @try { if (gWin) gWin.hidden = YES; } @catch (id e) {}
    if (!gUseTimerDriver && gDisplayLink) { @try { gDisplayLink.paused = YES; } @catch (id e) {} }
    pthread_mutex_lock(&gRenderLock);
    gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0; gBackpressured = NO;
    gLastDropReason = nil; gLastBytes = 0; gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
    pthread_mutex_unlock(&gRenderLock);
}

void script_canvas_reset(void) {
    script_canvas_hide();
    sc_teardown_native();
    gCustomHTML = nil;
    gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0; gTargetFps = 0; gDrawFps = 0;
    gPrefFpsMin = gPrefFpsMax = gPrefFpsPreferred = 0; gPrefFpsApplied = NO; gPrefFpsSelector[0] = 0;
    gLastError = nil;
    gOwner = nil;
}

BOOL script_canvas_shown(void) { return gShown; }

BOOL script_canvas_draw_json(NSString *json, NSString **error) {
    if (error) *error = nil;
    if (!gShown || !gNativeReady) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
    if (![json isKindOfClass:NSString.class] || !json.length) { if (error) *error = @"scene is empty"; return NO; }
    if (json.length > SC_MAX_JS_BYTES) {
        gDropped++;
        gLastDropReason = @"scene too large";
        if (error) *error = [NSString stringWithFormat:@"scene too large (%lu bytes > %u)", (unsigned long)json.length, SC_MAX_JS_BYTES];
        return NO;
    }
    double t0 = CACurrentMediaTime();
    NSError *jsonError = nil;
    id parsed = nil;
    @try {
        NSData *data = [json dataUsingEncoding:NSUTF8StringEncoding];
        parsed = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError] : nil;
    } @catch (id e) { parsed = nil; }
    if (![parsed isKindOfClass:NSDictionary.class]) {
        if (error) *error = [NSString stringWithFormat:@"invalid scene JSON: %@", jsonError.localizedDescription ?: @"not an object"];
        return NO;
    }
    NSDictionary *scene = (NSDictionary *)parsed;
    id ops = scene[@"ops"];
    if (ops != nil && ![ops isKindOfClass:NSArray.class]) { if (error) *error = @"scene ops must be an array"; return NO; }
    if ([ops isKindOfClass:NSArray.class] && [ops count] > SC_MAX_OPS) {
        if (error) *error = [NSString stringWithFormat:@"scene has too many ops (%lu > %u)", (unsigned long)[ops count], SC_MAX_OPS];
        return NO;
    }
    double send = (CACurrentMediaTime() - t0) * 1000.0;
    if (!(send >= 0.0) || send > 60000.0) send = 0.0;
    pthread_mutex_lock(&gRenderLock);
    gPendingScene = scene;
    gPendingGen++;
    gPushes++;
    gLastBytes = (long)json.length;
    gLastSendMs = send;
    gLastSendAt = CACurrentMediaTime();
    gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * 0.8 + send * 0.2 : send;
    gBackpressured = NO;
    pthread_mutex_unlock(&gRenderLock);
    return YES;
}

BOOL script_canvas_load_html(NSString *html, NSString **error) {
    if (error) *error = nil;
    if (![html isKindOfClass:NSString.class]) html = nil;
    if (html.length > 512 * 1024) { if (error) *error = @"HTML too large (max 512 KiB)"; return NO; }
    gCustomHTML = html.length ? [html copy] : nil;
    if (gCustomHTML.length) {
        static int logged;
        if (!logged) { logged = 1; rl_log(@"[scriptcanvas] loadHTML: custom HTML is ignored by the native CoreGraphics renderer (API kept for compatibility)"); }
    }
    return YES;
}

BOOL script_canvas_eval(NSString *js, NSString **error) {
    if (error) *error = nil;
    if (!gShown || !gNativeReady) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
    if (![js isKindOfClass:NSString.class] || !js.length) return YES;
    if (js.length > 512 * 1024) { if (error) *error = @"script too large"; return NO; }
    if (gEvalIgnores++ == 0) rl_log(@"[scriptcanvas] eval: JavaScript evaluation is a no-op in the native renderer (API kept for compatibility)");
    return YES;
}

NSString *script_canvas_title(void) {
    if (!gNativeReady) return @"";
    sc_check_driver_health();
    pthread_mutex_lock(&gRenderLock);
    NSString *t = sc_build_title_locked();
    if (!gTitleLast || ![gTitleLast isEqualToString:t]) { gTitleLast = [t copy]; gLastTitleChange = CACurrentMediaTime(); }
    pthread_mutex_unlock(&gRenderLock);
    return t;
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
        @"renderer": @"native",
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
            @"webviewId": @"0x0",
            @"layerId": [NSString stringWithFormat:@"0x%llx", (unsigned long long)gLayerRemote],
            @"renderer": @"native",
            @"width": @((double)gBounds.size.width),
            @"height": @((double)gBounds.size.height),
        };
    } @catch (id e) { return @{}; }
}

NSDictionary *script_canvas_status(void) {
    double now = CACurrentMediaTime();
    sc_check_driver_health();
    int rot = sc_detect_rotation(now);
    double w = 0, h = 0;
    sc_window_size(&w, &h);
    int lw = (rot == 90 || rot == 270) ? (int)h : (int)w;
    int lh = (rot == 90 || rot == 270) ? (int)w : (int)h;
    pthread_mutex_lock(&gRenderLock);
    NSString *title = gNativeReady ? sc_build_title_locked() : @"";
    if (gNativeReady && (!gTitleLast || ![gTitleLast isEqualToString:title])) {
        gTitleLast = [title copy];
        gLastTitleChange = now;
    }
    double fps = gFps, dfps = gDrawFps, target = gTargetFps, drawMs = gDrawMs;
    int ops = gOpsCount, rrot = gRenderRot;
    unsigned long pushes = gPushes, dropped = gDropped, probe = gProbeSends, bdrops = gBackpressureDrops;
    double ewma = gSendEwmaMs, lastSendMs = gLastSendMs, lastSendAt = gLastSendAt, lastDropAt = gLastDropAt;
    BOOL backpressured = gBackpressured;
    long lastBytes = gLastBytes;
    double titleChange = gLastTitleChange;
    NSString *dropReason = gLastDropReason;
    BOOL titleSeen = gTitleSeen, titleReady = gTitleReady;
    pthread_mutex_unlock(&gRenderLock);
    return @{
        @"shown": @(gShown ? YES : NO),
        @"ready": @(titleReady ? YES : NO),
        @"titleSeen": @(titleSeen ? YES : NO),
        @"mode": @"native",
        @"renderer": @"native",
        @"rendererMode": @"native",
        @"driver": gUseTimerDriver ? @"timer" : (gDisplayLink ? @"CADisplayLink" : @"none"),
        @"htmlMode": gCustomHTML.length ? @"custom" : @"default",
        @"htmlIgnored": @(gCustomHTML.length ? YES : NO),
        @"owner": gOwner ?: @"",
        @"title": title ?: @"",
        @"fps": @(fps),
        @"drawFps": @(dfps),
        @"targetFps": @(target),
        @"maximumFramesPerSecond": @(sc_device_max_fps()),
        @"preferredFrameRateRange": @{
            @"min": @(gPrefFpsMin), @"max": @(gPrefFpsMax), @"preferred": @(gPrefFpsPreferred),
            @"applied": @(gPrefFpsApplied ? YES : NO), @"selector": @(gPrefFpsSelector),
        },
        @"draw_ms": @(drawMs),
        @"ops": @(ops),
        @"renderRotation": @(rrot),
        @"rendererScale": @(SC_RENDER_SCALE),
        @"viewport": @{
            @"innerWidth": @(gViewW), @"innerHeight": @(gViewH), @"dpr": @(gDpr),
            @"visualViewportOffsetTop": @(gOffTop), @"visualViewportOffsetLeft": @(gOffLeft),
            @"visualViewportHeight": @(gVH),
        },
        @"pushes": @(pushes),
        @"dropped": @(dropped),
        @"send_ewma_ms": @(ewma),
        @"last_send_ms": @(lastSendMs),
        @"last_send_age_ms": lastSendAt > 0 ? @((now - lastSendAt) * 1000.0) : @(-1),
        @"last_drop_age_ms": lastDropAt > 0 ? @((now - lastDropAt) * 1000.0) : @(-1),
        @"last_drop_reason": dropReason ?: @"",
        @"backpressured": @(backpressured ? YES : NO),
        @"probe_sends": @(probe),
        @"backpressure_drops": @(bdrops),
        @"max_ewma_ms": @(SC_MAX_EWMA_MS),
        @"probe_interval_ms": @(SC_PROBE_INTERVAL_S * 1000.0),
        @"last_scene_bytes": @(lastBytes),
        @"title_age_ms": titleChange > 0 ? @((now - titleChange) * 1000.0) : @(-1),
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
