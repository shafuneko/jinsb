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
#include <stdarg.h>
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
static void sc_capture_changed(void);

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
// UIScreenCapturedDidChangeNotification target in SpringBoard (installed in the twin class).
- (void)sc_capturedDidChange:(id)note { (void)note; sc_capture_changed(); }
@end

#define SC_MAX_JS_BYTES 65536u
#define SC_MAX_OPS 4096u
#define SC_SLOTS 3
#define SC_BITMAP_INFO ((uint32_t)(kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big))
#define SC_MAX_EWMA_MS 80.0
#define SC_PROBE_INTERVAL_S 0.75

static ScriptCanvasWindow *gWin;
static ScriptCanvasRootView *gRoot;
static CALayer *gLayer;
static uint64_t gLayerRemote;
static CADisplayLink *gDisplayLink;
static dispatch_source_t gFallbackTimer;
static dispatch_queue_t gRenderQueue;
static BOOL gDisplayLinkValid, gDisplayLinkPaused;
static int gDisplayLinkCreates, gDisplayLinkRecreates, gDisplayLinkFailures;
static double gLastDisplayLinkTry, gLastRecoverAt;
static char gDriverReason[160];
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
static double gRenderScale = 1.0;
static uint64_t gSlotProvider[SC_SLOTS], gSlotImage[SC_SLOTS];
static BOOL gSlotHasImages;
static double gDrawClearMs, gDrawRenderMs, gDrawPresentMs, gDrawOverheadMs;
static double gLastClearMs, gLastRenderMs, gLastPresentMs;
static uint64_t gPresentCalls, gLegacyPresentCalls;
static _Atomic unsigned gCanvasSeq;

static BOOL gTitleSeen, gTitleReady;
static NSString *gTitleLast, *gLastDropReason;
static NSString *gRecordMode;
static BOOL gCaptured, gHiddenForRecording, gCaptureObserverRegistered;
static uint64_t gScreenRemote;
static double gLastCapturePoll;
static NSString *gCaptureProtection, *gCaptureProbeSummary;
static BOOL gCaptureProtectedActive, gCaptureProbeDone, gCaptureUsedFilters, gCaptureUsedField;
static char gCaptureMethod[256], gCaptureWinSetter[72], gCaptureLayerSetter[72], gCaptureFieldInfo[200];
static BOOL gCaptureFieldFirstResponder;
static float gCaptureFieldAlpha;
static char gCaptureFieldMode[32], gCaptureHierarchy[256];
static NSString *gCaptureMethodHint;
static BOOL gCaptureReparented;
static uint64_t gWinLayerRemote, gRootLayerRemote, gFieldLayerRemote, gOrigRootLayerSuper;
static UITextField *gSecureField;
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
// CoreText caches (fixes12): font and CTLine objects (fill and shadow-stroke variants) are immutable and reused
// across frames, avoiding per-frame font/attributed-string/line shaping.
#define SC_FONT_CACHE 24
#define SC_LINE_CACHE 192
typedef struct { char key[64]; CTFontRef font; } SCFontEnt;
typedef struct { char key[512]; CTLineRef line; double width; } SCLineEnt;
static SCFontEnt gFontCache[SC_FONT_CACHE]; static int gFontCount;
static SCLineEnt gLineCache[SC_LINE_CACHE]; static int gLineCount; static unsigned gLineClock;

static void sc_text_cache_clear(void) {
    for (int i = 0; i < SC_FONT_CACHE; i++) {
        if (gFontCache[i].font) { CFRelease(gFontCache[i].font); gFontCache[i].font = NULL; }
    }
    for (int i = 0; i < SC_LINE_CACHE; i++) {
        if (gLineCache[i].line) { CFRelease(gLineCache[i].line); gLineCache[i].line = NULL; }
    }
    gFontCount = 0; gLineCount = 0; gLineClock = 0;
}

static CTFontRef sc_font_cached(const char *name, double size) {
    char key[64];
    snprintf(key, sizeof key, "%s|%.2f", name, size);
    for (int i = 0; i < gFontCount; i++) {
        if (!strcmp(gFontCache[i].key, key)) return gFontCache[i].font;
    }
    CFStringRef fn = CFStringCreateWithCString(NULL, name, kCFStringEncodingUTF8);
    CTFontRef f = fn ? CTFontCreateWithName(fn, (CGFloat)size, NULL) : NULL;
    if (fn) CFRelease(fn);
    if (!f) return NULL;
    int slot = gFontCount < SC_FONT_CACHE ? gFontCount++ : (int)((unsigned)gLineClock % SC_FONT_CACHE);
    if (gFontCache[slot].font) CFRelease(gFontCache[slot].font);
    strlcpy(gFontCache[slot].key, key, sizeof gFontCache[slot].key);
    gFontCache[slot].font = f;
    return f;
}

static CTLineRef sc_line_cached(const char *key, const char *fontName, double size, BOOL shadowPass,
                                SCRGB col, const char *text, double *outWidth) {
    for (int i = 0; i < gLineCount; i++) {
        if (!strcmp(gLineCache[i].key, key)) { *outWidth = gLineCache[i].width; return gLineCache[i].line; }
    }
    CTFontRef font = sc_font_cached(fontName, size);
    if (!font) return NULL;
    CFStringRef cfText = CFStringCreateWithCString(NULL, text ?: "", kCFStringEncodingUTF8);
    if (!cfText) return NULL;
    CGFloat cr = shadowPass ? 0.0 : col.r, cg = shadowPass ? 0.0 : col.g, cb = shadowPass ? 0.0 : col.b;
    CGFloat ca = shadowPass ? 0.55 : col.a;
    CGFloat comps[4] = { cr, cg, cb, ca };
    CGColorRef cgcol = gLocalColorSpace ? CGColorCreate(gLocalColorSpace, comps) : NULL;
    if (!cgcol) { CFRelease(cfText); return NULL; }
    CFNumberRef strokeNum = NULL;
    const void *keys[4]; const void *vals[4]; int nk = 0;
    keys[nk] = kCTFontAttributeName; vals[nk] = font; nk++;
    keys[nk] = kCTForegroundColorAttributeName; vals[nk] = cgcol; nk++;
    if (shadowPass) {
        double sw = size * 0.22 > 2.0 ? size * 0.22 : 2.0;
        double neg = -(sw * 100.0 / size);
        strokeNum = CFNumberCreate(NULL, kCFNumberDoubleType, &neg);
        if (strokeNum) { keys[nk] = kCTStrokeWidthAttributeName; vals[nk] = strokeNum; nk++; }
    }
    CFDictionaryRef attrs = CFDictionaryCreate(NULL, keys, vals, nk, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CTLineRef line = NULL;
    if (attrs) {
        CFAttributedStringRef as = CFAttributedStringCreate(NULL, cfText, attrs);
        if (as) { line = CTLineCreateWithAttributedString(as); CFRelease(as); }
        CFRelease(attrs);
    }
    if (strokeNum) CFRelease(strokeNum);
    CGColorRelease(cgcol);
    CFRelease(cfText);
    if (!line) return NULL;
    double width = CTLineGetTypographicBounds(line, NULL, NULL, NULL);
    int slot = gLineCount < SC_LINE_CACHE ? gLineCount++ : (int)(gLineClock % SC_LINE_CACHE);
    gLineClock++;
    if (gLineCache[slot].line) CFRelease(gLineCache[slot].line);
    strlcpy(gLineCache[slot].key, key, sizeof gLineCache[slot].key);
    gLineCache[slot].line = line;
    gLineCache[slot].width = width;
    *outWidth = width;
    return line;
}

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
    const char *utext = text.UTF8String ?: "";
    for (int pass = 0; pass < (shadow ? 2 : 1); pass++) {
        BOOL shadowPass = shadow && pass == 0;
        char key[512];
        snprintf(key, sizeof key, "%s|%.2f|%d|%d|%d|%.2f,%.2f,%.2f,%.2f", utext, size,
                 weight >= 600.0 ? 1 : 0, mono ? 1 : 0, shadowPass ? 1 : 0,
                 (double)col.r, (double)col.g, (double)col.b, (double)col.a);
        double width = 0;
        CTLineRef line = sc_line_cached(key, fontName, size, shadowPass, col, utext, &width);
        if (!line) continue;
        double drawW = width, sx = 1.0;
        if (maxw > 1.0 && width > maxw) { sx = maxw / width; drawW = maxw; }
        double off = 0;
        if ([align isEqualToString:@"center"]) off = -drawW / 2.0;
        else if ([align isEqualToString:@"right"]) off = -drawW;
        CGContextSaveGState(ctx);
        CGContextTranslateCTM(ctx, (CGFloat)(x + off), (CGFloat)y);
        CGContextScaleCTM(ctx, (CGFloat)sx, -1.0);
        CGContextSetTextMatrix(ctx, CGAffineTransformIdentity);
        CTLineDraw(line, ctx);
        CGContextRestoreGState(ctx);
    }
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

// Create a CGImage in SpringBoard from a CGDataProvider with 8 register args + 3 zero stack args
// (decode=NULL, shouldInterpolate=false, intent=0). ___invoking___ loads stack arguments behind the 0xE0 register frame.
static uint64_t sc_remote_create_cgimage(uint64_t w, uint64_t h, uint64_t stride, uint64_t space, uint32_t bitmapInfo, uint64_t provider) {
    if (!provider || !space) return 0;
    uint8_t frame[0x100], ret[0xE0];
    memset(frame, 0, sizeof frame); memset(ret, 0, sizeof ret);
    ((uint64_t *)frame)[0] = w;
    ((uint64_t *)frame)[1] = h;
    ((uint64_t *)frame)[2] = 8ull;
    ((uint64_t *)frame)[3] = 32ull;
    ((uint64_t *)frame)[4] = stride;
    ((uint64_t *)frame)[5] = space;
    ((uint64_t *)frame)[6] = (uint64_t)bitmapInfo;
    ((uint64_t *)frame)[7] = provider;
    // stack arguments at +0xE0 are already zero (decode NULL, shouldInterpolate false, intent default)
    if (rl_raw(pump_fn("CGImageCreate"), frame, (uint32_t)(0xE0 + 0x18), ret, 0) != 0) return 0;
    return ((uint64_t *)ret)[0];
}

static BOOL sc_render_scene(NSDictionary *scene) {
    if (!scene || !gNativeReady || !gSlotCtx[0]) return NO;
    int slot = (gSlotIndex + 1) % SC_SLOTS;
    CGContextRef ctx = gSlotCtx[slot];
    if (!ctx) return NO;
    int rot = (int)sc_num(scene[@"rotation"], 0);
    if (!(rot == 0 || rot == 90 || rot == 180 || rot == 270)) rot = 0;
    NSArray *ops = [scene[@"ops"] isKindOfClass:NSArray.class] ? scene[@"ops"] : @[];
    double W = gViewW > 1.0 ? gViewW : (gBufW / gRenderScale);
    double H = gViewH > 1.0 ? gViewH : (gBufH / gRenderScale);
    if (W <= 1.0) W = gBufW / gRenderScale;
    if (H <= 1.0) H = gBufH / gRenderScale;
    uint8_t *baseLocal = (uint8_t *)gShmLocal + (size_t)slot * gSlotSize;
    double tc0 = CACurrentMediaTime();
    memset(baseLocal, 0, gSlotSize);
    double tc1 = CACurrentMediaTime();
    gLastClearMs = (tc1 - tc0) * 1000.0;
    CGContextSaveGState(ctx);
    CGContextSetShouldAntialias(ctx, true);
    CGContextSetAllowsAntialiasing(ctx, true);
    CGContextSetLineCap(ctx, kCGLineCapButt);
    CGContextSetLineJoin(ctx, kCGLineJoinMiter);
    // canvas-like y-down coordinates in logical points, scaled to device pixels (Retina 2x/3x)
    // fixes13/14: the y-flip translation must be in DEVICE PIXELS (gBufH = H * gRenderScale), not points!
    // Fixes11 had scale=1 so H == gBufH accidentally; dpr2 shifted every logical coordinate by H/2 and mirrored it.
    CGContextTranslateCTM(ctx, 0, (CGFloat)gBufH);
    CGContextScaleCTM(ctx, (CGFloat)gRenderScale, (CGFloat)-gRenderScale);
    if (rot == 90) { CGContextTranslateCTM(ctx, (CGFloat)W, 0); CGContextRotateCTM(ctx, (CGFloat)M_PI_2); }
    else if (rot == 270) { CGContextTranslateCTM(ctx, 0, (CGFloat)H); CGContextRotateCTM(ctx, (CGFloat)-M_PI_2); }
    else if (rot == 180) { CGContextTranslateCTM(ctx, (CGFloat)W, (CGFloat)H); CGContextRotateCTM(ctx, (CGFloat)M_PI); }
    for (id op in ops) { @try { sc_draw_op(ctx, op); } @catch (id e) {} }
    CGContextRestoreGState(ctx);
    double tr0 = CACurrentMediaTime();
    // tc1..tr0 includes the ops draw (clear was measured before)
    gLastRenderMs = (tr0 - tc1) * 1000.0;
    gSlotIndex = slot;
    __sync_synchronize();
    if (!gShmRemoteBase || !gLayerRemote) return NO;
    double tp0 = CACurrentMediaTime();
    if (gSlotHasImages && gSlotImage[slot]) {
        // Fast path: the SpringBoard layer displays one of SC_SLOTS persistent zero-copy CGImages whose provider
        // points directly at this shared-memory slot. Only ONE remote call per frame (setContents:).
        rl_m(gLayerRemote, "setContents:", 1, gSlotImage[slot]);
        gPresentCalls++;
    } else {
        // Safe fallback (if zero-copy CGImage creation failed): legacy per-frame CGBitmapContextCreateImage copy.
        if (!gShmColorSpace) return NO;
        uint64_t baseT = gShmRemoteBase + (uint64_t)slot * (uint64_t)gSlotSize;
        uint64_t ctxT = rl_c("CGBitmapContextCreate", 7, baseT, (uint64_t)gBufW, (uint64_t)gBufH, 8ull,
                             (uint64_t)gBufStride, gShmColorSpace, (uint64_t)SC_BITMAP_INFO);
        if (!ctxT) return NO;
        uint64_t imgT = rl_c("CGBitmapContextCreateImage", 1, ctxT);
        rl_c("CGContextRelease", 1, ctxT);
        if (!imgT) return NO;
        rl_m(gLayerRemote, "setContents:", 1, imgT);
        rl_c("CGImageRelease", 1, imgT);
        gLegacyPresentCalls++;
    }
    gLastPresentMs = (CACurrentMediaTime() - tp0) * 1000.0;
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
static dispatch_queue_t sc_render_queue(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        dispatch_queue_attr_t attr = dispatch_queue_attr_make_with_qos_class(DISPATCH_QUEUE_SERIAL, QOS_CLASS_USER_INTERACTIVE, 0);
        gRenderQueue = dispatch_queue_create("com.shafuneko.jinsb.scriptcanvas.render", attr);
    });
    return gRenderQueue;
}

static void sc_set_driver_reason(const char *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    vsnprintf(gDriverReason, sizeof gDriverReason, fmt, ap);
    va_end(ap);
}

static void sc_stop_driver(void) {
    if (gFallbackTimer) {
        dispatch_source_cancel(gFallbackTimer);
        gFallbackTimer = nil;
    }
    if (gDisplayLink) {
        @try { gDisplayLink.paused = YES; [gDisplayLink invalidate]; } @catch (id e) {}
        gDisplayLink = nil;
    }
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO;
    gUseTimerDriver = NO;
}

static void sc_start_fallback_timer(void) {
    if (gFallbackTimer) return;
    gUseTimerDriver = YES;
    gPrefFpsApplied = NO;
    gPrefFpsSelector[0] = 0;
    int hz = gDeviceMaxFps > 0 ? gDeviceMaxFps : 60;
    if (hz < 60) hz = 60;
    if (hz > 120) hz = 120;
    // Dedicated high-priority queue: NEVER the script engine's rl_tweak_queue, so a slow present/remote call
    // cannot stall KnivesESP's 120 Hz JS loop.
    dispatch_queue_t q = sc_render_queue();
    gFallbackTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, q);
    if (!gFallbackTimer) { gUseTimerDriver = NO; return; }
    uint64_t interval = NSEC_PER_SEC / (uint64_t)hz;
    dispatch_source_set_timer(gFallbackTimer, dispatch_time(DISPATCH_TIME_NOW, interval), interval, NSEC_PER_MSEC / 2);
    dispatch_source_set_event_handler(gFallbackTimer, ^{ sc_display_tick(); });
    dispatch_resume(gFallbackTimer);
    sc_set_driver_reason("timer %d Hz (dedicated render queue; CADisplayLink retried)", hz);
    rl_log(@"[scriptcanvas] display driver: fallback %d Hz timer on dedicated render queue (CADisplayLink retried every 2 s; NOT rl_tweak_queue)", hz);
}

static BOOL sc_try_create_display_link(NSString *why) {
    if (!gRoot) return NO;
    gLastDisplayLinkTry = CACurrentMediaTime();
    if (gDisplayLink) {
        @try { gDisplayLink.paused = YES; [gDisplayLink invalidate]; } @catch (id e) {}
        gDisplayLink = nil;
    }
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO;
    @try {
        CADisplayLink *link = [CADisplayLink displayLinkWithTarget:gRoot selector:@selector(sc_displayTick:)];
        if (!link) {
            gDisplayLinkFailures++;
            rl_log(@"[scriptcanvas] CADisplayLink create returned nil (%@)", why ?: @"?");
            return NO;
        }
        [link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
        gDisplayLink = link;
        gDisplayLinkValid = YES;
        gDisplayLinkCreates++;
        double now = CACurrentMediaTime();
        gSetupTime = now;
        gLastRecoverAt = now;
        gLastTickTime = 0;
        gTotalTicks = 0;
        gFpsWindowStart = now;
        if (!gShown) {
            @try { gDisplayLink.paused = YES; gDisplayLinkPaused = YES; } @catch (id e) {}
        } else {
            gDisplayLinkPaused = NO;
        }
        if (gFallbackTimer) {
            dispatch_source_cancel(gFallbackTimer);
            gFallbackTimer = nil;
        }
        gUseTimerDriver = NO;
        sc_set_driver_reason("CADisplayLink");
        sc_update_display_link_rate(gTargetFps, NO);
        rl_log(@"[scriptcanvas] CADisplayLink active (#%d, recreates=%d, failures=%d): target=ScriptCanvasRootView.sc_displayTick: runloop=SpringBoard main reason=%@ deviceMax=%d",
              gDisplayLinkCreates, gDisplayLinkRecreates, gDisplayLinkFailures, why ?: @"?", gDeviceMaxFps);
        return YES;
    } @catch (id e) {
        gDisplayLinkFailures++;
        gDisplayLink = nil; gDisplayLinkValid = NO;
        rl_log(@"[scriptcanvas] CADisplayLink setup failed (%@): %@", why ?: @"?", e);
        return NO;
    }
}

static void sc_use_timer_driver(NSString *why) {
    rl_log(@"[scriptcanvas] display driver fallback: timer (%@)", why ?: @"CADisplayLink unavailable");
    if (gDisplayLink) {
        @try { gDisplayLink.paused = YES; [gDisplayLink invalidate]; } @catch (id e) {}
        gDisplayLink = nil;
    }
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO;
    sc_start_fallback_timer();
}

// Driver health check. Runs on the script queue (title/status poll) and MUST NOT block on SpringBoard remote calls:
// it only inspects timestamps and dispatches recovery to the dedicated render queue. A transient stall while Game is
// launching/foregrounded (SpringBoard main thread busy or app briefly throttled) must NEVER permanently switch to the
// fallback timer: we recreate the CADisplayLink and keep it as the primary driver.
static void sc_check_driver_health(void) {
    if (!gShown || !gNativeReady) return;
    double now = CACurrentMediaTime();
    if (gUseTimerDriver) {
        if (now - gLastDisplayLinkTry >= 2.0 && now - gLastRecoverAt >= 1.5) {
            gLastDisplayLinkTry = now; gLastRecoverAt = now;
            dispatch_async(sc_render_queue(), ^{
                if (!gShown || !gNativeReady) return;
                if (sc_try_create_display_link(@"retry from timer")) {
                    rl_log(@"[scriptcanvas] display driver recovered: CADisplayLink re-enabled after timer fallback");
                }
            });
        }
        return;
    }
    BOOL staleTicks = (gLastTickTime > 0 && now - gLastTickTime > 1.5);
    BOOL noTicks = (gTotalTicks == 0 && gSetupTime > 0 && now - gSetupTime > 1.2);
    if (!gDisplayLink || staleTicks || noTicks) {
        if (now - gLastRecoverAt >= 2.0) {
            gLastRecoverAt = now;
            BOOL missing = (gDisplayLink == nil);
            double age = gLastTickTime > 0 ? now - gLastTickTime : -1.0;
            dispatch_async(sc_render_queue(), ^{
                if (!gShown || !gNativeReady) return;
                double n2 = CACurrentMediaTime();
                if (!missing && gLastTickTime > 0 && n2 - gLastTickTime <= 1.0) return;   // recovered by itself
                gDisplayLinkRecreates++;
                rl_log(@"[scriptcanvas] display driver: CADisplayLink %@ -> recreating (tickAge=%.2fs creates=%d failures=%d; timer only if creation fails 3x)",
                      missing ? @"missing" : @"silent", age, gDisplayLinkCreates, gDisplayLinkFailures);
                if (!sc_try_create_display_link(@"recreate")) {
                    if (gDisplayLinkFailures >= 3 && !gUseTimerDriver) sc_use_timer_driver(@"CADisplayLink recreate failed 3x");
                }
            });
        }
    }
}

// ---------------- screen recording visibility (recordMode pref) ----------------
// "見せる" (default): the overlay stays in screen recordings. "録画中は隠す": SpringBoard-side
// UIScreen.mainScreen.isCaptured + UIScreenCapturedDidChangeNotification hide the overlay CALayer (hidden + contents
// cleared) and stop native scene rendering while captured; when capture ends the layer is shown and the latest
// scene is redrawn. SpringBoard-side capture-exclusion private APIs (_setSecure:/secure/UITextField tricks) are
// deliberately not used (fixes7 respring lesson); no "always hidden" mode is offered.
static NSString *sc_record_mode_name(void) { return gRecordMode ?: @"見せる"; }

static BOOL sc_record_mode_hides(void) {
    NSString *m = sc_record_mode_name();
    return [m isEqualToString:@"録画中は隠す"] || [m isEqualToString:@"hide"] || [m isEqualToString:@"hideDuringRecording"];
}

static void sc_apply_layer_hidden(BOOL hidden) {
    if (!gLayerRemote) return;
    @try {
        if (hidden) {
            rl_m(gLayerRemote, "setHidden:", 1, 1ull);
            rl_m(gLayerRemote, "setContents:", 1, 0ull);
        } else {
            rl_m(gLayerRemote, "setHidden:", 1, 0ull);
        }
    } @catch (id e) {}
}

static void sc_refresh_capture_state(BOOL forceApply) {
    BOOL captured = gCaptured;
    if (gScreenRemote) {
        @try { captured = (rl_m(gScreenRemote, "isCaptured", 0) & 0xff) != 0; } @catch (id e) {}
    }
    BOOL hide = captured && sc_record_mode_hides();
    BOOL changed = NO, unhidden = NO;
    pthread_mutex_lock(&gRenderLock);
    changed = (gCaptured != captured) || (gHiddenForRecording != hide);
    gCaptured = captured;
    if (gHiddenForRecording && !hide) unhidden = YES;
    gHiddenForRecording = hide;
    if (unhidden && gActiveScene) gNeedsDraw = YES;
    pthread_mutex_unlock(&gRenderLock);
    if (changed || forceApply) {
        if (pthread_mutex_trylock(&gExecLock) == 0) {
            sc_apply_layer_hidden(hide);
            pthread_mutex_unlock(&gExecLock);
        }
    }
    if (changed || forceApply) {
        rl_log(@"[scriptcanvas] screen capture state: isCaptured=%d recordMode=%@ hiddenForRecording=%d method=UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden observer=%d",
              captured ? 1 : 0, sc_record_mode_name(), hide ? 1 : 0, gCaptureObserverRegistered ? 1 : 0);
    }
}

static void sc_capture_changed(void) {
    sc_refresh_capture_state(NO);
}

void script_canvas_set_record_mode(NSString *mode) {
    NSString *m = [mode isKindOfClass:NSString.class] && mode.length ? mode : @"見せる";
    if ([m isEqualToString:@"hide"] || [m isEqualToString:@"hideDuringRecording"] || [m isEqualToString:@"録画中は隠す"]) m = @"録画中は隠す";
    else if ([m isEqualToString:@"show"] || [m isEqualToString:@"見せる"]) m = @"見せる";
    else m = @"見せる";
    if (!gRecordMode || ![gRecordMode isEqualToString:m]) {
        gRecordMode = [m copy];
        rl_log(@"[scriptcanvas] recordMode=%@", gRecordMode);
        sc_refresh_capture_state(YES);
    }
}

NSString *script_canvas_record_mode(void) { return sc_record_mode_name(); }

// ---------------- screen capture protection (captureProtection pref) ----------------
// "保護（スクショ・画面録画に映らない）": keep the overlay out of screenshots/screen recordings while still
// visible on the physical display. Candidates are probed and logged at runtime (UIWindow/UIView/UIWindowScene/
// CALayer methods containing secure/capture/protect/snapshot/record, _UISecureWindow, secure UITextField); the
// applied path is logged and reported in status().captureMethod / captureProtected. Failures fall back to normal
// rendering (all private/candidate calls are respondsToSelector-guarded and wrapped in @try).
static const char *kCapProbe[] = {
    "_setSecure:", "setSecure:", "isSecure", "_isSecure", "secure",
    "_setSecureWindow:", "setSecureWindow:", "_isSecureWindow", "isSecureWindow",
    "_setSecureMode:", "setSecureMode:", "_setSecureTextEntry:", "setSecureTextEntry:", "secureTextEntry", "_isSecureTextEntry",
    "_setCaptured:", "setCaptured:", "isCaptured", "_isCaptured", "_setCapturedState:", "setCapturedState:",
    "_setCaptureProtected:", "setCaptureProtected:", "isCaptureProtected", "_isCaptureProtected",
    "_setScreenCaptureProtected:", "setScreenCaptureProtected:", "_setScreenRecordingProtected:", "setScreenRecordingProtected:",
    "_setPreventsScreenCapture:", "setPreventsScreenCapture:", "_setPreventsCapture:", "setPreventsCapture:",
    "_setPreventCapture:", "setPreventCapture:", "_setPreventScreenRecording:", "setPreventScreenRecording:",
    "_setCaptureDisabled:", "setCaptureDisabled:", "_setCaptureEnabled:", "setCaptureEnabled:",
    "_setDisableCapture:", "setDisableCapture:", "_setCaptureAllowed:", "setCaptureAllowed:",
    "_setAllowsScreenCapture:", "setAllowsScreenCapture:", "_setScreenCaptureEnabled:", "setScreenCaptureEnabled:",
    "_setAllowScreenCapture:", "setAllowScreenCapture:", "_setScreenCaptureDisabled:", "setScreenCaptureDisabled:",
    "_setSnapshotProtected:", "setSnapshotProtected:", "_setScreenshotProtected:", "setScreenshotProtected:",
    "_setScreenshotDisabled:", "setScreenshotDisabled:", "_setNoScreenshot:", "setNoScreenshot:",
    "_setHideInScreenshots:", "setHideInScreenshots:", "_setHideInRecording:", "setHideInRecording:",
    "_setProtectFromSnapshot:", "setProtectFromSnapshot:", "_setExcludedFromCapture:", "setExcludedFromCapture:",
    "_setProtected:", "setProtected:", "isProtected", "_setProtectionMode:", "setProtectionMode:",
    "_setRecordProtected:", "setRecordProtected:", "_setRecordMode:", "setRecordMode:", "recordMode",
    "_setContentProtection:", "setContentProtection:", "_setSecureContents:", "setSecureContents:",
    "_setSecureContent:", "setSecureContent:", "_setLayerSecure:", "setLayerSecure:", "_setSecureLayer:", "setSecureLayer:",
    "_setLayerProtected:", "setLayerProtected:", "_setDisableUpdateMask:", "setDisableUpdateMask:", "disableUpdateMask",
    "_setDebug:", "setDebug:", "_setDebugVerbose:", "setDebugVerbose:", "debugDescription",
    "snapshot", "_snapshot", "snapshotViewAfterScreenUpdates:", "_snapshotView", "_setSnapshotView:",
    "setFilters:", "filters", "_setFilters:", "layer", "superlayer", "sublayers", "firstObject", "addSublayer:",
};
static const char *kCapBoolSetters[] = {
    "_setSecure:", "setSecure:", "_setSecureMode:", "setSecureMode:",
    "_setCaptureProtected:", "setCaptureProtected:", "_setScreenCaptureProtected:", "setScreenCaptureProtected:",
    "_setPreventsScreenCapture:", "setPreventsScreenCapture:", "_setDisableCapture:", "setDisableCapture:",
    "_setSnapshotProtected:", "setSnapshotProtected:", "_setRecordProtected:", "setRecordProtected:",
    "_setProtectionMode:", "setProtectionMode:", "_setDebug:", "setDebug:",
};

static NSString *sc_probe_obj_methods(uint64_t obj, const char **names, int count) {
    if (!obj) return @"";
    NSMutableArray *found = [NSMutableArray array];
    for (int i = 0; i < count; i++) {
        if (rl_m(obj, "respondsToSelector:", 1, rl_sel(names[i])) & 1) {
            NSString *n = [NSString stringWithUTF8String:names[i]];
            if (n) [found addObject:n];
        }
    }
    return [found componentsJoinedByString:@","];
}
static NSString *sc_probe_class_methods(uint64_t rcls, const char **names, int count) {
    if (!rcls) return @"";
    NSMutableArray *found = [NSMutableArray array];
    for (int i = 0; i < count; i++) {
        if (rl_c("class_getInstanceMethod", 2, rcls, rl_sel(names[i]))) {
            NSString *n = [NSString stringWithUTF8String:names[i]];
            if (n) [found addObject:n];
        }
    }
    return [found componentsJoinedByString:@","];
}

static void sc_probe_capture_candidates(void) {
    if (gCaptureProbeDone) return;
    gCaptureProbeDone = YES;
    RLProxy *wp = rl_as_proxy(gWin), *rp = rl_as_proxy(gRoot), *lp = rl_as_proxy(gLayer);
    uint64_t w = wp ? wp.remote : 0, r = rp ? rp.remote : 0, l = lp ? lp.remote : 0;
    uint64_t scene = 0, app = 0, winLayer = 0, rootLayer = 0;
    @try { UIWindowScene *ws = gWin.windowScene; RLProxy *sp = rl_as_proxy(ws); scene = sp ? sp.remote : 0; } @catch (id e) {}
    @try { UIApplication *ap = [UIApplication sharedApplication]; RLProxy *apx = rl_as_proxy(ap); app = apx ? apx.remote : 0; } @catch (id e) {}
    @try { id wl = gWin.layer; RLProxy *x = rl_as_proxy(wl); winLayer = x ? x.remote : 0; } @catch (id e) {}
    @try { id rl = gRoot.layer; RLProxy *x = rl_as_proxy(rl); rootLayer = x ? x.remote : 0; } @catch (id e) {}
    int n = (int)(sizeof(kCapProbe) / sizeof(kCapProbe[0]));
    NSString *sw = sc_probe_obj_methods(w, kCapProbe, n), *sr = sc_probe_obj_methods(r, kCapProbe, n);
    NSString *ss = sc_probe_obj_methods(scene, kCapProbe, n), *sl = sc_probe_obj_methods(l, kCapProbe, n);
    NSString *sa = sc_probe_obj_methods(app, kCapProbe, n), *swl = sc_probe_obj_methods(winLayer, kCapProbe, n);
    uint64_t secureCls = rl_c("objc_getClass", 1, rl_cstr("_UISecureWindow"));
    NSString *secureName = secureCls ? rl_string(rl_c("class_getName", 1, secureCls)) : @"none";
    uint64_t fbScene = rl_c("objc_getClass", 1, rl_cstr("FBScene"));
    const char *clsNames[] = { "UIWindow", "UIView", "UIWindowScene", "UIApplication", "UIViewController", "CALayer", "FBScene" };
    NSMutableString *clsSummary = [NSMutableString string];
    for (int i = 0; i < 7; i++) {
        uint64_t c = (i == 6) ? fbScene : rl_class(clsNames[i]);
        NSString *found = sc_probe_class_methods(c, kCapProbe, n);
        [clsSummary appendFormat:@"%s=%@ ", clsNames[i], found.length ? found : @"-"];
    }
    gCaptureProbeSummary = [NSString stringWithFormat:
        @"_UISecureWindow=%@ FBSceneClass=%d UIWindow.inst[%@] UIView.inst[%@] scene[%@] CALayer.inst[%@] app[%@] winLayer[%@] classes{%@}",
        secureName ?: @"none", fbScene ? 1 : 0, sw, sr, ss, sl, sa, swl, clsSummary];
    rl_log(@"[scriptcanvas] capture protection candidates: %@", gCaptureProbeSummary);
}

static BOOL sc_find_bool_setter(uint64_t obj, const char **names, int count, char *out, size_t outsz) {
    if (!obj) return NO;
    for (int i = 0; i < count; i++) {
        if (rl_m(obj, "respondsToSelector:", 1, rl_sel(names[i])) & 1) {
            strlcpy(out, names[i], outsz);
            return YES;
        }
    }
    return NO;
}

static void sc_append_capture_method(const char *part) {
    if (!part || !*part) return;
    size_t n = strlen(gCaptureMethod);
    if (n && n + 1 < sizeof gCaptureMethod) { gCaptureMethod[n++] = '+'; gCaptureMethod[n] = 0; }
    if (n + 1 < sizeof gCaptureMethod) strlcpy(gCaptureMethod + n, part, sizeof gCaptureMethod - n);
}

static void sc_capture_hierarchy_restore(void) {
    if (!gCaptureReparented) return;
    RLProxy *wlp = rl_as_proxy(gWin.layer);
    uint64_t wl = wlp ? wlp.remote : 0;
    if (wl) {
        if (gOrigRootLayerSuper) { @try { rl_m(gOrigRootLayerSuper, "addSublayer:", 1, wl); } @catch (id e) {} }
    }
    if (gFieldLayerRemote) { @try { rl_m(gFieldLayerRemote, "removeFromSuperlayer", 0); } @catch (id e) {} }
    gCaptureReparented = NO;
    gWinLayerRemote = 0; gRootLayerRemote = 0; gFieldLayerRemote = 0; gOrigRootLayerSuper = 0;
    gCaptureHierarchy[0] = 0;
    rl_log(@"[scriptcanvas] capture step: hierarchy restored (window.layer back to its superlayer; secure field layer removed)");
}

static uint64_t sc_find_secure_canvas(uint64_t fieldLayer, char *outClass, size_t outsz, uint64_t *outCount) {
    if (outClass) outClass[0] = 0;
    if (outCount) *outCount = 0;
    if (!fieldLayer) return 0;
    uint64_t subs = rl_m(fieldLayer, "sublayers", 0);
    uint64_t n = subs ? rl_m(subs, "count", 0) : 0;
    if (outCount) *outCount = n;
    uint64_t first = 0;
    for (uint64_t i = 0; i < n && i < 8; i++) {
        uint64_t sub = rl_m(subs, "objectAtIndex:", 1, i);
        if (!sub) continue;
        if (!first) first = sub;
        uint64_t cn = rl_c("object_getClassName", 1, sub);
        NSString *cls = cn ? rl_string(cn) : nil;
        const char *c = cls.UTF8String ?: "";
        if (strstr(c, "Canvas") || strstr(c, "Secure") || strstr(c, "canvas")) {
            if (outClass) strlcpy(outClass, c, outsz);
            return sub;
        }
    }
    if (first && outClass) {
        uint64_t cn = rl_c("object_getClassName", 1, first);
        NSString *cls = cn ? rl_string(cn) : nil;
        strlcpy(outClass, cls.UTF8String ?: "?", outsz);
    }
    return first;
}

static void sc_add_secure_field(BOOL add) {
    if (add) {
        if (gCaptureUsedField && gSecureField) return;
        @try {
            // Full-screen TRANSPARENT secure field. alpha stays 1.0: an alpha 0.01 field made the reparented whole
            // window nearly invisible on the physical display (fixes14 owner report). The secure flag comes from
            // isSecureTextEntry=YES on the text field's canvas layer; the field content itself is clear/empty.
            UITextField *f = [[UITextField alloc] initWithFrame:gBounds];
            if (!f) return;
            f.secureTextEntry = YES;
            f.userInteractionEnabled = NO;
            f.alpha = 1.0;
            f.backgroundColor = [UIColor clearColor];
            f.textColor = [UIColor clearColor];
            f.tintColor = [UIColor clearColor];
            f.text = @" ";
            f.clipsToBounds = YES;
            UIView *emptyInput = [[UIView alloc] initWithFrame:CGRectZero];
            f.inputView = emptyInput;
            f.inputAccessoryView = nil;
            [gWin addSubview:f];
            [f setNeedsLayout];
            [f layoutIfNeeded];
            const char *mode = gCaptureFieldMode[0] ? gCaptureFieldMode : "textfield";
            BOOL wantFR = (strstr(mode, "_fr") != NULL) || (strstr(mode, "reparent") != NULL) || !strcmp(mode, "all");
            BOOL fr = NO;
            if (wantFR) { @try { fr = [f becomeFirstResponder] ? YES : NO; } @catch (id e) { fr = NO; } }
            gSecureField = f;
            gCaptureUsedField = YES;
            gCaptureFieldFirstResponder = fr;
            gCaptureFieldAlpha = 1.0f;
            snprintf(gCaptureFieldInfo, sizeof gCaptureFieldInfo,
                     "secureUITextField(mode=%s frame=%.0fx%.0f alpha=1.00 firstResponder=%d inputView=empty clearContent=yes)",
                     mode, gBounds.size.width, gBounds.size.height, fr ? 1 : 0);
            rl_log(@"[scriptcanvas] capture step: %s", gCaptureFieldInfo);
            if (strstr(mode, "reparent") || !strcmp(mode, "all")) {
                // Known secure UITextField hierarchy: move field.layer above window.layer and move window.layer into
                // the secure field's canvas sublayer. With alpha=1 full-screen field and clear content this renders
                // normally on the physical display while the secure canvas is excluded from screenshots/recording.
                RLProxy *flp = rl_as_proxy(f.layer), *wlp = rl_as_proxy(gWin.layer);
                uint64_t fl = flp ? flp.remote : 0, wl = wlp ? wlp.remote : 0;
                uint64_t wsuper = wl ? rl_m(wl, "superlayer", 0) : 0;
                char canvasClass[64]; uint64_t subCount = 0;
                uint64_t canvas = sc_find_secure_canvas(fl, canvasClass, sizeof canvasClass, &subCount);
                if (fl && wl && wsuper && canvas) {
                    rl_m(wsuper, "addSublayer:", 1, fl);
                    rl_m(canvas, "addSublayer:", 1, wl);
                    gCaptureReparented = YES;
                    gWinLayerRemote = wl; gFieldLayerRemote = fl; gOrigRootLayerSuper = wsuper;
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "window.layer(0x%llx)->constraints; field.layer(0x%llx)->window.superlayer(0x%llx); window.layer->canvas(0x%llx class=%s sublayers=%llu)",
                             (unsigned long long)wl, (unsigned long long)fl, (unsigned long long)wsuper,
                             (unsigned long long)canvas, canvasClass[0] ? canvasClass : "?", (unsigned long long)subCount);
                    rl_log(@"[scriptcanvas] capture step: layerReparent ok: %s", gCaptureHierarchy);
                } else {
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "layerReparent skipped (winLayer=0x%llx winSuper=0x%llx fieldLayer=0x%llx canvas=0x%llx class=%s sublayers=%llu)",
                             (unsigned long long)wl, (unsigned long long)wsuper, (unsigned long long)fl,
                             (unsigned long long)canvas, canvasClass[0] ? canvasClass : "?", (unsigned long long)subCount);
                    rl_log(@"[scriptcanvas] capture step: %s", gCaptureHierarchy);
                }
            } else {
                snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy, "normal UIView hierarchy (secure field added to window, no layer reparent)");
            }
        } @catch (id e) {
            rl_log(@"[scriptcanvas] capture step: secure UITextField failed: %@", e);
        }
    } else {
        sc_capture_hierarchy_restore();
        if (gSecureField) {
            @try {
                [gSecureField resignFirstResponder];
                [gSecureField removeFromSuperview];
            } @catch (id e) {}
            gSecureField = nil;
        }
        gCaptureUsedField = NO;
        gCaptureFieldFirstResponder = NO;
        gCaptureFieldAlpha = 0.0f;
        gCaptureFieldInfo[0] = 0;
        gCaptureHierarchy[0] = 0;
        gCaptureFieldMode[0] = 0;
    }
}

static void sc_capture_protection_undo(void) {
    RLProxy *wp = rl_as_proxy(gWin), *lp = rl_as_proxy(gLayer);
    uint64_t w = wp ? wp.remote : 0, l = lp ? lp.remote : 0;
    if (gCaptureWinSetter[0] && w) {
        @try { rl_m(w, gCaptureWinSetter, 1, 0ull); } @catch (id e) {}
    }
    if (gCaptureLayerSetter[0] && l) {
        @try { rl_m(l, gCaptureLayerSetter, 1, 0ull); } @catch (id e) {}
    }
    if (gCaptureUsedFilters && gLayer) {
        @try { gLayer.filters = nil; } @catch (id e) {}
    }
    sc_add_secure_field(NO);
    gCaptureWinSetter[0] = 0; gCaptureLayerSetter[0] = 0;
    gCaptureUsedFilters = NO;
    gCaptureProtectedActive = NO;
    gCaptureMethod[0] = 0;
}

static NSString *sc_capture_method_norm(void) {
    NSString *m = gCaptureMethodHint ?: @"auto";
    NSString *l = [[m lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([l isEqualToString:@"normal"] || [l isEqualToString:@"none"] || [l isEqualToString:@"auto"] || [l isEqualToString:@"自動"] || !l.length) return @"auto";
    if ([l isEqualToString:@"textfield_fr"] || [l isEqualToString:@"textfieldfr"] || [l isEqualToString:@"securetextfield_fr"]) return @"textfield_fr";
    if ([l isEqualToString:@"textfield_reparent"] || [l isEqualToString:@"textfieldreparent"] || [l isEqualToString:@"securetextfield_reparent"]) return @"textfield_reparent";
    if ([l isEqualToString:@"textfield"] || [l isEqualToString:@"securetextfield"]) return @"textfield";
    if ([l isEqualToString:@"filters"] || [l isEqualToString:@"filter"]) return @"filters";
    if ([l isEqualToString:@"layersecure"] || [l isEqualToString:@"layer"]) return @"layersecure";
    if ([l isEqualToString:@"window"] || [l isEqualToString:@"secure"] || [l isEqualToString:@"_setsecure:"]) return @"window";
    if ([l isEqualToString:@"all"]) return @"all";
    return @"auto";
}

static BOOL sc_apply_capture_protection(BOOL enable) {
    if (!enable) {
        sc_capture_protection_undo();
        strlcpy(gCaptureMethod, "off (normal rendering)", sizeof gCaptureMethod);
        rl_log(@"[scriptcanvas] capture protection off: normal rendering");
        return YES;
    }
    if (!gNativeReady || !gWin || !gRoot) return NO;
    NSString *hint = sc_capture_method_norm();
    if ([hint isEqualToString:@"auto"]) {
        // Safe default: never risk hiding the physical display automatically. Experimental variants must be chosen
        // explicitly via captureProtectionMethod (textfield / textfield_fr / textfield_reparent / filters / all).
        sc_capture_protection_undo();
        strlcpy(gCaptureMethod, "none (auto fallback: normal rendering; choose experimental captureProtectionMethod)", sizeof gCaptureMethod);
        gCaptureHierarchy[0] = 0;
        gCaptureFieldFirstResponder = NO; gCaptureFieldAlpha = 0;
        rl_log(@"[scriptcanvas] capture protection requested with method=auto -> normal rendering fallback (experimental methods: textfield|textfield_fr|textfield_reparent|filters|all)");
        return NO;
    }
    sc_probe_capture_candidates();
    gCaptureMethod[0] = 0;
    gCaptureHierarchy[0] = 0;
    gCaptureFieldFirstResponder = NO; gCaptureFieldAlpha = 0; gCaptureFieldMode[0] = 0;
    RLProxy *wp = rl_as_proxy(gWin), *lp = rl_as_proxy(gLayer);
    uint64_t w = wp ? wp.remote : 0, l = lp ? lp.remote : 0;
    int nb = (int)(sizeof(kCapBoolSetters) / sizeof(kCapBoolSetters[0]));
    BOOL applied = NO, verified = NO;
    BOOL doWindow = [hint isEqualToString:@"window"] || [hint isEqualToString:@"all"];
    BOOL doLayer = [hint isEqualToString:@"layersecure"] || [hint isEqualToString:@"all"];
    BOOL doField = [hint isEqualToString:@"textfield"] || [hint isEqualToString:@"textfield_fr"] ||
                   [hint isEqualToString:@"textfield_reparent"] || [hint isEqualToString:@"all"];
    BOOL doFilters = [hint isEqualToString:@"filters"] || [hint isEqualToString:@"all"];
    if (doWindow && sc_find_bool_setter(w, kCapBoolSetters, nb, gCaptureWinSetter, sizeof gCaptureWinSetter)) {
        @try { rl_m(w, gCaptureWinSetter, 1, 1ull); applied = YES; } @catch (id e) { gCaptureWinSetter[0] = 0; }
        @try {
            if (rl_m(w, "respondsToSelector:", 1, rl_sel("isSecure")) & 1) verified = (rl_m(w, "isSecure", 0) & 1) != 0;
            else if (rl_m(w, "respondsToSelector:", 1, rl_sel("_isSecure")) & 1) verified = (rl_m(w, "_isSecure", 0) & 1) != 0;
        } @catch (id e) {}
        if (gCaptureWinSetter[0]) {
            char step[96]; snprintf(step, sizeof step, "UIWindow.%s(verified=%d)", gCaptureWinSetter, verified ? 1 : 0);
            sc_append_capture_method(step);
            rl_log(@"[scriptcanvas] capture step: %s", step);
        }
    }
    if (doLayer && sc_find_bool_setter(l, kCapBoolSetters, nb, gCaptureLayerSetter, sizeof gCaptureLayerSetter)) {
        @try { rl_m(l, gCaptureLayerSetter, 1, 1ull); applied = YES; } @catch (id e) { gCaptureLayerSetter[0] = 0; }
        if (gCaptureLayerSetter[0]) {
            char step[96]; snprintf(step, sizeof step, "CALayer.%s", gCaptureLayerSetter);
            sc_append_capture_method(step);
            rl_log(@"[scriptcanvas] capture step: %s", step);
        }
    }
    if (doField) {
        const char *fm = [hint isEqualToString:@"all"] ? "textfield_reparent" : hint.UTF8String;
        strlcpy(gCaptureFieldMode, fm ?: "textfield", sizeof gCaptureFieldMode);
        sc_add_secure_field(YES);
        if (gCaptureUsedField) {
            applied = YES;
            sc_append_capture_method(gCaptureFieldInfo[0] ? gCaptureFieldInfo : "secureUITextField");
            sc_append_capture_method(gCaptureReparented ? "layerReparent" : "layerReparentSKIPPED");
        } else {
            sc_append_capture_method("secureUITextFieldFAILED");
        }
    }
    if (doFilters && gLayer) {
        @try {
            gLayer.filters = @[@"secure"];
            gCaptureUsedFilters = YES;
            applied = YES;
            sc_append_capture_method("CALayer.filters=[secure]");
            rl_log(@"[scriptcanvas] capture step: CALayer.filters=[secure] applied");
        } @catch (id e) {
            rl_log(@"[scriptcanvas] capture step: CALayer.filters=[secure] failed: %@", e);
        }
    }
    if (applied) {
        gCaptureProtectedActive = YES;
    } else {
        strlcpy(gCaptureMethod, "none (fallback: normal rendering)", sizeof gCaptureMethod);
        gCaptureProtectedActive = NO;
    }
    rl_log(@"[scriptcanvas] capture protection %s: active=%d method=%s hint=%s verified=%d firstResponder=%d fieldAlpha=%.2f hierarchy=%@ candidates=%@",
          gCaptureProtectedActive ? "applied" : "fallback-normal", gCaptureProtectedActive ? 1 : 0,
          gCaptureMethod, hint.UTF8String, verified ? 1 : 0, gCaptureFieldFirstResponder ? 1 : 0, (double)gCaptureFieldAlpha,
          gCaptureHierarchy[0] ? [NSString stringWithUTF8String:gCaptureHierarchy] : @"-", gCaptureProbeSummary ?: @"-");
    return gCaptureProtectedActive;
}

void script_canvas_set_capture_protection(NSString *mode) {
    NSString *m = [mode isKindOfClass:NSString.class] && mode.length ? mode : @"通常（スクショ・録画に映る）";
    if ([m isEqualToString:@"保護（実験的・要実機確認）"] || [m isEqualToString:@"保護（未対応・通常描画）"] ||
        [m isEqualToString:@"保護（スクショ・画面録画に映らない）"] || [m isEqualToString:@"保護"] ||
        [m isEqualToString:@"protect"] || [m isEqualToString:@"protected"]) {
        m = @"保護（実験的・要実機確認）";
    } else {
        m = @"通常（スクショ・録画に映る）";
    }
    if (gCaptureProtection && [gCaptureProtection isEqualToString:m]) return;
    gCaptureProtection = [m copy];
    BOOL want = ![m isEqualToString:@"通常（スクショ・録画に映る）"];
    rl_log(@"[scriptcanvas] captureProtection=%@ (method=%@; normal rendering is always the safe fallback)", gCaptureProtection, sc_capture_method_norm());
    if (gNativeReady) {
        sc_capture_protection_undo();
        if (want) sc_apply_capture_protection(YES);
        else sc_apply_capture_protection(NO);
    }
}

void script_canvas_set_capture_protection_method(NSString *method) {
    NSString *m = [method isKindOfClass:NSString.class] && method.length ? method : @"auto";
    NSString *norm = nil;
    NSString *save = gCaptureMethodHint;
    gCaptureMethodHint = [m copy];
    norm = sc_capture_method_norm();
    gCaptureMethodHint = save;
    if (gCaptureMethodHint && [gCaptureMethodHint isEqualToString:norm]) return;
    gCaptureMethodHint = [norm copy];
    rl_log(@"[scriptcanvas] captureProtectionMethod=%@", gCaptureMethodHint);
    if (gNativeReady && gCaptureProtection && ![gCaptureProtection isEqualToString:@"通常（スクショ・録画に映る）"]) {
        sc_capture_protection_undo();
        sc_apply_capture_protection(YES);
    }
}

NSString *script_canvas_capture_protection_method(void) { return sc_capture_method_norm(); }

NSString *script_canvas_capture_protection(void) {
    return gCaptureProtection ?: @"通常（スクショ・録画に映る）";
}

static void sc_teardown_native(void) {
    pthread_mutex_lock(&gExecLock);
    gNativeReady = NO;
    sc_capture_protection_undo();
    sc_stop_driver();
    if (gCaptureObserverRegistered && gRoot) {
        @try { [[NSNotificationCenter defaultCenter] removeObserver:gRoot name:UIScreenCapturedDidChangeNotification object:nil]; } @catch (id e) {}
    }
    gCaptureObserverRegistered = NO;
    gScreenRemote = 0; gCaptured = NO; gHiddenForRecording = NO;
    if (gLayerRemote) { @try { rl_m(gLayerRemote, "setContents:", 1, 0ull); } @catch (id e) {} }
    for (int i = 0; i < SC_SLOTS; i++) {
        if (gSlotImage[i]) { @try { rl_c("CGImageRelease", 1, gSlotImage[i]); } @catch (id e) {} gSlotImage[i] = 0; }
        if (gSlotProvider[i]) { @try { rl_c("CGDataProviderRelease", 1, gSlotProvider[i]); } @catch (id e) {} gSlotProvider[i] = 0; }
    }
    gSlotHasImages = NO;
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDriverReason[0] = 0;
    sc_text_cache_clear();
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
    if (!gRecordMode) gRecordMode = @"見せる";
    if (!gCaptureProtection) gCaptureProtection = @"通常（スクショ・録画に映る）";
    @try {
        double w = gBounds.size.width, h = gBounds.size.height;
        if (!(w >= 1.0 && h >= 1.0)) { if (error) *error = @"overlay bounds are empty"; return NO; }
        gDeviceMaxFps = sc_device_max_fps();
        // Retina render scale (fixes12): draw at UIScreen.mainScreen.scale (iPad 2.0 / iPhone 3.0) instead of 1x.
        double rs = 1.0;
        @try {
            UIScreen *screen = [UIScreen mainScreen];
            if (screen) {
                double sc = (double)screen.scale;
                if (sc >= 1.0 && sc <= 4.0) rs = sc;
            }
        } @catch (id e) { rs = 1.0; }
        gRenderScale = rs;
        gBufW = (int)lround(w * gRenderScale);
        gBufH = (int)lround(h * gRenderScale);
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
        sc_text_cache_clear();
        // Persistent SpringBoard-side zero-copy CGImages: each slot's CGImage has a CGDataProvider pointing at the
        // shared-memory mapping in SpringBoard. Per frame only setContents: (one remote call) is needed; no 4-16 MB
        // copy or per-frame CGBitmapContextCreate/CreateImage/release.
        for (int i = 0; i < SC_SLOTS; i++) { gSlotProvider[i] = 0; gSlotImage[i] = 0; }
        gSlotHasImages = YES;
        for (int i = 0; i < SC_SLOTS; i++) {
            uint64_t baseT = gShmRemoteBase + (uint64_t)i * (uint64_t)gSlotSize;
            gSlotProvider[i] = rl_c("CGDataProviderCreateWithData", 4, 0ull, baseT, (uint64_t)gSlotSize, 0ull);
            if (!gSlotProvider[i]) { gSlotHasImages = NO; break; }
            gSlotImage[i] = sc_remote_create_cgimage((uint64_t)gBufW, (uint64_t)gBufH, (uint64_t)gBufStride,
                                                     gShmColorSpace, SC_BITMAP_INFO, gSlotProvider[i]);
            if (!gSlotImage[i]) { gSlotHasImages = NO; break; }
        }
        if (!gSlotHasImages) {
            rl_log(@"[scriptcanvas] zero-copy shared CGImage unavailable; using legacy per-frame bitmap copy");
        } else {
            rl_log(@"[scriptcanvas] zero-copy shared CGImage ready: slots=%d provider=CGDataProviderCreateWithData image=CGImageCreate", SC_SLOTS);
        }
        // SpringBoard-side CALayer displaying the shared-memory frames (contents updated with CGImage).
        gLayer = [CALayer layer];
        if (!gLayer) { if (error) *error = @"SpringBoard CALayer could not be created"; sc_teardown_native(); return NO; }
        gLayer.frame = gBounds;
        gLayer.contentsScale = (CGFloat)gRenderScale;
        gLayer.contentsGravity = @"resize";
        gLayer.opaque = NO;
        gLayer.backgroundColor = [UIColor clearColor].CGColor;
        [gRoot.layer addSublayer:gLayer];
        RLProxy *lp = rl_as_proxy(gLayer);
        gLayerRemote = lp ? lp.remote : 0;
        if (!gLayerRemote) { if (error) *error = @"native canvas layer has no remote object"; sc_teardown_native(); return NO; }
        // SpringBoard-side screen recording monitor: UIScreen.isCaptured + UIScreenCapturedDidChangeNotification.
        @try {
            UIScreen *screen = [UIScreen mainScreen];
            RLProxy *sp = rl_as_proxy(screen);
            gScreenRemote = sp ? sp.remote : 0;
        } @catch (id e) { gScreenRemote = 0; }
        @try {
            [[NSNotificationCenter defaultCenter] addObserver:gRoot selector:@selector(sc_capturedDidChange:)
                                                         name:UIScreenCapturedDidChangeNotification object:nil];
            gCaptureObserverRegistered = YES;
        } @catch (id e) {
            rl_log(@"[scriptcanvas] UIScreenCapturedDidChangeNotification observer failed: %@", e);
        }
        gCaptured = NO; gHiddenForRecording = NO;
        gLastCapturePoll = CACurrentMediaTime();
        sc_refresh_capture_state(YES);
        sc_reinforce_passthrough();
        pthread_mutex_lock(&gRenderLock);
        gPendingScene = nil; gActiveScene = nil; gNeedsDraw = NO; gPendingGen = gActiveGen = 0;
        gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0;
        gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0; gBackpressured = NO;
        gLastDropReason = nil; gLastBytes = 0; gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
        gViewW = w; gViewH = h; gDpr = gRenderScale; gOffTop = 0; gOffLeft = 0; gVH = h;
        gDrawClearMs = 0; gDrawRenderMs = 0; gDrawPresentMs = 0; gDrawOverheadMs = 0; gLastClearMs = 0; gLastRenderMs = 0; gLastPresentMs = 0;
        gPresentCalls = 0; gLegacyPresentCalls = 0;
        gLastTickTime = 0; gTickAcc = 0; gTickCnt = 0; gFpsWindowDraws = 0; gTotalTicks = 0; gLastDrawTime = 0;
        gFpsWindowStart = CACurrentMediaTime();
        gTitleLast = nil; gTitleSeen = YES; gTitleReady = YES; gLastTitleChange = 0;
        pthread_mutex_unlock(&gRenderLock);
        gStartTime = CACurrentMediaTime(); gSetupTime = gStartTime;
        gPrefFpsMin = gPrefFpsMax = gPrefFpsPreferred = 0; gPrefFpsApplied = NO; gPrefFpsSelector[0] = 0;
        gDeviceMaxFps = sc_device_max_fps();
        // CADisplayLink hosted in SpringBoard, target = twin root view; ticks call back into this app.
        gDisplayLinkCreates = 0; gDisplayLinkRecreates = 0; gDisplayLinkFailures = 0;
        gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gUseTimerDriver = NO;
        gLastDisplayLinkTry = 0; gLastRecoverAt = 0;
        if (!sc_try_create_display_link(@"setup")) {
            sc_use_timer_driver(@"CADisplayLink creation/add failed at setup");
        }
        sc_update_display_link_rate(0, YES);
        gNativeReady = YES;
        if (gCaptureProtection && ![gCaptureProtection isEqualToString:@"通常（スクショ・録画に映る）"]) {
            sc_apply_capture_protection(YES);
        }
        rl_log(@"[scriptcanvas] native renderer ready: mode=native layer=0x%llx bounds=%.0fx%.0f scale=%.2f buffer=%dx%d slots=%d stride=%d present=%@ shared=%@ driver=%@ deviceMax=%d",
              (unsigned long long)gLayerRemote, w, h, gRenderScale, gBufW, gBufH, SC_SLOTS, gBufStride,
              gSlotHasImages ? @"zeroCopySharedCGImage(1 remote call/frame)" : @"legacyCGBitmapCopy(5 remote calls/frame)",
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
    if (gScreenRemote && now - gLastCapturePoll >= 0.5) {
        gLastCapturePoll = now;
        sc_refresh_capture_state(NO);
    }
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
        if (gActiveScene && gNeedsDraw && !gHiddenForRecording) {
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
    BOOL ok = NO;
    if (pthread_mutex_trylock(&gExecLock) == 0) {
        ok = gNativeReady ? sc_render_scene(scene) : NO;
        pthread_mutex_unlock(&gExecLock);
    }
    double ms = (CACurrentMediaTime() - t0) * 1000.0;
    if (ok && ms >= 0 && ms < 60000) {
        pthread_mutex_lock(&gRenderLock);
        gLastDrawTime = now;
        gFpsWindowDraws++;
        gDrawMs = gDrawMs > 0 ? gDrawMs * 0.8 + ms * 0.2 : ms;
        gDrawClearMs = gDrawClearMs > 0 ? gDrawClearMs * 0.8 + gLastClearMs * 0.2 : gLastClearMs;
        gDrawRenderMs = gDrawRenderMs > 0 ? gDrawRenderMs * 0.8 + gLastRenderMs * 0.2 : gLastRenderMs;
        gDrawPresentMs = gDrawPresentMs > 0 ? gDrawPresentMs * 0.8 + gLastPresentMs * 0.2 : gLastPresentMs;
        double oh = ms - gLastClearMs - gLastRenderMs - gLastPresentMs;
        if (oh < 0) oh = 0;
        gDrawOverheadMs = gDrawOverheadMs > 0 ? gDrawOverheadMs * 0.8 + oh * 0.2 : oh;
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
    double nowShow = CACurrentMediaTime();
    gLastTickTime = nowShow; gLastRecoverAt = nowShow;
    if (gNativeReady) sc_refresh_capture_state(NO);
    if (gUseTimerDriver) {
        if (!gFallbackTimer) sc_start_fallback_timer();
    } else if (gDisplayLink) {
        @try { gDisplayLink.paused = NO; gDisplayLinkPaused = NO; } @catch (id e) {}
    }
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
    if (gUseTimerDriver) {
        if (gFallbackTimer) { dispatch_source_cancel(gFallbackTimer); gFallbackTimer = nil; }
    } else if (gDisplayLink) {
        @try { gDisplayLink.paused = YES; gDisplayLinkPaused = YES; } @catch (id e) {}
    }
    pthread_mutex_lock(&gRenderLock);
    gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0; gBackpressured = NO;
    gLastDropReason = nil; gLastBytes = 0; gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
    pthread_mutex_unlock(&gRenderLock);
}

void script_canvas_reset(void) {
    script_canvas_hide();
    sc_teardown_native();
    gRecordMode = @"見せる";
    gCaptureProtection = @"通常（スクショ・録画に映る）";
    gCaptureProtectedActive = NO; gCaptureProbeDone = NO; gCaptureProbeSummary = nil; gCaptureMethod[0] = 0; gCaptureMethodHint = nil;
    gCaptureFieldFirstResponder = NO; gCaptureFieldAlpha = 0; gCaptureFieldMode[0] = 0; gCaptureFieldInfo[0] = 0; gCaptureHierarchy[0] = 0;
    gCaptured = NO; gHiddenForRecording = NO; gLastCapturePoll = 0;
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
    BOOL recordingSnap = gCaptured, hiddenRecSnap = gHiddenForRecording;
    BOOL capProtectedSnap = gCaptureProtectedActive;
    double clearMsSnap = gDrawClearMs, renderMsSnap = gDrawRenderMs, presentMsSnap = gDrawPresentMs, overheadMsSnap = gDrawOverheadMs;
    BOOL slotImagesSnap = gSlotHasImages;
    BOOL dlinkValidSnap = gDisplayLinkValid, dlinkPausedSnap = gDisplayLinkPaused;
    int dlinkCreatesSnap = gDisplayLinkCreates, dlinkRecreatesSnap = gDisplayLinkRecreates, dlinkFailuresSnap = gDisplayLinkFailures;
    double lastTickTimeSnap = gLastTickTime, lastDrawTimeSnap = gLastDrawTime;
    double scaleSnap = gRenderScale;
    int bufWSnap = gBufW, bufHSnap = gBufH;
    uint64_t presentCallsSnap = gPresentCalls, legacyCallsSnap = gLegacyPresentCalls;
    pthread_mutex_unlock(&gRenderLock);
    NSString *recordModeSnap = sc_record_mode_name();
    NSString *capModeSnap = script_canvas_capture_protection();
    NSString *capMethodSnap = gCaptureMethod[0] ? [NSString stringWithUTF8String:gCaptureMethod] : @"";
    NSString *capProbeSnap = gCaptureProbeSummary ?: @"none (auto method: no probing)";
    NSString *capHierarchySnap = gCaptureHierarchy[0] ? [NSString stringWithUTF8String:gCaptureHierarchy] : @"";
    NSString *capFieldModeSnap = gCaptureFieldMode[0] ? [NSString stringWithUTF8String:gCaptureFieldMode] : @"";
    NSString *capFieldInfoSnap = gCaptureFieldInfo[0] ? [NSString stringWithUTF8String:gCaptureFieldInfo] : @"";
    return @{
        @"shown": @(gShown ? YES : NO),
        @"ready": @(titleReady ? YES : NO),
        @"titleSeen": @(titleSeen ? YES : NO),
        @"mode": @"native",
        @"renderer": @"native",
        @"rendererMode": @"native",
        @"driver": gUseTimerDriver ? @"timer" : (gDisplayLink ? @"CADisplayLink" : @"none"),
        @"driverReason": [NSString stringWithUTF8String:gDriverReason[0] ? gDriverReason : "unknown"],
        @"displayLinkValid": @(dlinkValidSnap ? YES : NO),
        @"displayLinkPaused": @(dlinkPausedSnap ? YES : NO),
        @"displayLinkCreates": @(dlinkCreatesSnap), @"displayLinkRecreates": @(dlinkRecreatesSnap),
        @"displayLinkFailures": @(dlinkFailuresSnap),
        @"fallbackTimer": @(gFallbackTimer != nil ? YES : NO),
        @"fallbackHz": @(gDeviceMaxFps),
        @"lastTickAgeMs": lastTickTimeSnap > 0 ? @((now - lastTickTimeSnap) * 1000.0) : @(-1),
        @"lastDrawAgeMs": lastDrawTimeSnap > 0 ? @((now - lastDrawTimeSnap) * 1000.0) : @(-1),
        @"htmlMode": gCustomHTML.length ? @"custom" : @"default",
        @"htmlIgnored": @(gCustomHTML.length ? YES : NO),
        @"recording": @(recordingSnap ? YES : NO),
        @"recordMode": recordModeSnap,
        @"hiddenForRecording": @(hiddenRecSnap ? YES : NO),
        @"visible": @((gShown && !hiddenRecSnap) ? YES : NO),
        @"recordMethod": @"UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden",
        @"captureObserver": @(gCaptureObserverRegistered ? YES : NO),
        @"captureProtection": capModeSnap,
        @"captureProtected": @(capProtectedSnap ? YES : NO),
        @"captureSupported": @(capProtectedSnap ? YES : NO),
        @"captureDisabled": @(capProtectedSnap ? NO : YES),
        @"captureMethod": capMethodSnap,
        @"captureMethodHint": script_canvas_capture_protection_method(),
        @"captureCandidates": capProbeSnap,
        @"captureFirstResponder": @(gCaptureFieldFirstResponder ? YES : NO),
        @"captureFieldAlpha": @((double)gCaptureFieldAlpha),
        @"captureFieldMode": capFieldModeSnap,
        @"captureFieldInfo": capFieldInfoSnap,
        @"captureHierarchy": capHierarchySnap,
        @"captureWindowLayerReparented": @(gCaptureReparented ? YES : NO),
        @"captureReparented": @(gCaptureReparented ? YES : NO),
        @"captureTextField": @((gSecureField != nil) ? YES : NO),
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
        @"rendererScale": @(scaleSnap),
        @"renderScale": @(scaleSnap),
        @"pixelWidth": @(bufWSnap),
        @"pixelHeight": @(bufHSnap),
        @"native": @{
            @"renderScale": @(scaleSnap),
            @"pixelWidth": @(bufWSnap), @"pixelHeight": @(bufHSnap), @"stride": @(gBufStride),
            @"slotCount": @(SC_SLOTS),
            @"presentMode": slotImagesSnap ? @"zeroCopySharedCGImage" : @"legacyCGBitmapCopy",
            @"remoteCallsPerFrame": @(slotImagesSnap ? 1 : 5),
            @"presentCalls": @((double)presentCallsSnap), @"legacyPresentCalls": @((double)legacyCallsSnap),
            @"drawMs": @(drawMs), @"clearMs": @(clearMsSnap), @"renderMs": @(renderMsSnap),
            @"presentMs": @(presentMsSnap), @"overheadMs": @(overheadMsSnap),
            @"driver": gUseTimerDriver ? @"timer" : (gDisplayLink ? @"CADisplayLink" : @"none"),
            @"driverReason": [NSString stringWithUTF8String:gDriverReason[0] ? gDriverReason : "unknown"],
            @"displayLinkValid": @(dlinkValidSnap ? YES : NO), @"displayLinkCreates": @(dlinkCreatesSnap),
            @"displayLinkRecreates": @(dlinkRecreatesSnap), @"displayLinkFailures": @(dlinkFailuresSnap),
            @"sceneParseMs": @(ewma), @"lastSceneParseMs": @(lastSendMs),
            @"fps": @(fps), @"drawFps": @(dfps), @"targetFps": @(target),
            @"textCache": @{ @"fonts": @(gFontCount), @"lines": @(gLineCount) },
        },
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
