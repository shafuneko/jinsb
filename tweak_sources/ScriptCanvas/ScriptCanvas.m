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
extern NSString *script_canvas_html(void);

// WKWebView / WKWebViewConfiguration (loaded from WebKit in SpringBoard; no WebKit import needed).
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

static void sc_display_tick(void);
static void sc_display_link_tick(void);
static void sc_capture_changed(void);
static void sc_refresh_capture_state(BOOL forceApply);
static BOOL sc_record_mode_hides(void);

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
- (void)sc_displayTick:(id)link { (void)link; sc_display_link_tick(); }
// UIScreenCapturedDidChangeNotification target in SpringBoard (installed in the twin class).
- (void)sc_capturedDidChange:(id)note { (void)note; sc_capture_changed(); }
@end

#define SC_MAX_JS_BYTES 65536u
#define SC_MAX_OPS 4096u
#define SC_SLOTS 3
#define SC_BITMAP_INFO ((uint32_t)(kCGImageAlphaPremultipliedLast | kCGBitmapByteOrder32Big))
#define SC_MAX_EWMA_MS 80.0
#define SC_PROBE_INTERVAL_S 0.75
// Canvas (WKWebView) latest-scene pipeline (fixes18/19): newest scene wins; sends are NOT gated on the
// evaluateJavaScript completion handler (that callback was sometimes delayed ~0.5 s every ~2 s and froze scene
// delivery). At most one send per 60 Hz canvas frame (15 ms), completionHandler:nil, latest pending scene only.
#define SC_CANVAS_SEND_MIN_MS 15.0
#define SC_CANVAS_MAX_FPS 60

static ScriptCanvasWindow *gWin;
static ScriptCanvasRootView *gRoot;
static CALayer *gLayer;
static uint64_t gLayerRemote;
static WKWebView *gWebView;
static uint64_t gWebViewRemote;
static int gRendererMode;      // 0 = Canvas (WKWebView, default), 1 = native CoreGraphics (experimental)
static unsigned long gWebViewGen;
static pthread_mutex_t gSceneLock = PTHREAD_MUTEX_INITIALIZER;
static NSString *gLatestSceneJSON;
static BOOL gFlushScheduled;
static unsigned long gFlushSerial;
static unsigned long gSceneSeq, gSentSeq, gSceneSends, gEvalSceneSends, gCoalesced, gSendTimeouts, gSceneDelayed;
static double gSceneLastAt, gSendRttMs, gSceneLoopHz, gLastSendDispatchAt;
static CADisplayLink *gDisplayLink;
static dispatch_source_t gFallbackTimer;
static dispatch_queue_t gRenderQueue;
static BOOL gDisplayLinkValid, gDisplayLinkPaused;
static int gDisplayLinkCreates, gDisplayLinkRecreates, gDisplayLinkFailures;
static double gLastDisplayLinkTry, gLastRecoverAt;
static double gLastLinkTickTime, gLinkCreatedAt;
static int gLinkTicksSinceCreate, gSilentRecreates, gDriverFallbackCount, gProbeCreates;
static BOOL gDisplayLinkProbe;
static char gDriverRunloop[192];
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
static uint64_t gSlotProvider[SC_SLOTS];
static BOOL gSlotProvidersReady;
static int gPresentModeRequested, gPresentModeEffective;   // 0 auto/unknown, 1 zeroCopyNewImage, 2 legacyCGBitmapCopy
static unsigned long gPresentFallbackCount;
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
static BOOL gCaptureUsedWindowSetter, gCaptureUsedLayerSetter, gCaptureUsedMask, gCaptureMadeKey;
static char gCaptureMethod[2048], gCaptureWinSetter[72], gCaptureLayerSetter[72], gCaptureFieldInfo[512];
static BOOL gCaptureFieldFirstResponder, gCaptureFieldHidden, gCaptureWindowKey, gCaptureFieldInputViewEmpty;
static float gCaptureFieldAlpha;
static int gCaptureFieldCount, gCaptureFieldTextLen;
static char gCaptureFieldMode[48], gCaptureHierarchy[768], gCaptureMaskInfo[256], gCaptureFilterInfo[200], gCaptureRestoreInfo[600];
static char gCaptureFieldFrame[80], gCaptureLayerReparentKind[48];
static NSString *gCaptureMethodHint, *gCaptureNote;
static int gCaptureReparentKind;   // 0 none, 1 window.layer->fieldCanvas, 2 root.layer->fieldCanvas, 3 canvas.layer->fieldCanvas, 4 canvas.layer->fieldLayer, 5 canvas.layer->fieldSubview, 6 canvas.layer->1pxFieldCanvas, 7 window.layer.mask=field.layer
static uint64_t gWinLayerRemote, gRootLayerRemote, gFieldLayerRemote, gOrigRootLayerSuper, gOrigWinLayerSuper;
static uint64_t gOrigCanvasSuperRemote, gCanvasReparentRemote, gMaskTargetRemote, gMaskOrigRemote;
static CGRect gOrigCanvasFrame;
static UITextField *gSecureField;
static NSMutableArray *gSecureFields;
static UIView *gCanvasHostView;
static id gPrevKeyWindow;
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

static const char *sc_present_mode_name(int mode) {
    if (mode == 1) return "zeroCopyNewImage";
    if (mode == 2) return "legacyCGBitmapCopy";
    return "auto";
}

static int sc_present_mode_parse(NSString *mode) {
    if (![mode isKindOfClass:NSString.class] || !mode.length) return 0;
    NSString *l = [[mode lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([l isEqualToString:@"legacy"] || [l isEqualToString:@"legacycbitmapcopy"] || [l isEqualToString:@"cbitmapcopy"] || [l isEqualToString:@"copy"]) return 2;
    if ([l isEqualToString:@"zerocopynewimage"] || [l isEqualToString:@"zero_copy_new_image"] || [l isEqualToString:@"newimage"] ||
        [l isEqualToString:@"zerocopy"] || [l isEqualToString:@"shared"]) return 1;
    return 0;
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
    // fixes18: CA/CALayer caches contents when the same CGImage pointer is set again, so a persistent per-slot
    // CGImage made the overlay show stale frames. Every present now uses a NEW CGImage pointer:
    //  - zeroCopyNewImage (default): the per-slot CGDataProvider still points at the shared-memory slot (no pixel
    //    copy); a fresh remote CGImageCreate image is presented and released after setContents: (3 remote calls).
    //  - legacyCGBitmapCopy (fallback / runtime selectable): per-frame CGBitmapContextCreate ->
    //    CGBitmapContextCreateImage -> setContents: -> release (5 remote calls).
    BOOL presented = NO;
    if (gPresentModeRequested != 2 && gSlotProvidersReady && gSlotProvider[slot]) {
        uint64_t imgT = sc_remote_create_cgimage((uint64_t)gBufW, (uint64_t)gBufH, (uint64_t)gBufStride,
                                                 gShmColorSpace, SC_BITMAP_INFO, gSlotProvider[slot]);
        if (imgT) {
            rl_m(gLayerRemote, "setContents:", 1, imgT);
            rl_c("CGImageRelease", 1, imgT);
            gPresentCalls++;
            gPresentModeEffective = 1;
            presented = YES;
        } else {
            gPresentFallbackCount++;
            if (gPresentFallbackCount <= 2 || (gPresentFallbackCount % 100) == 0) {
                rl_log(@"[scriptcanvas] zeroCopyNewImage CGImageCreate failed; falling back to legacy per-frame bitmap copy (fallbacks=%lu)", gPresentFallbackCount);
            }
        }
    }
    if (!presented) {
        // Safe fallback: legacy per-frame CGBitmapContextCreateImage copy (new CGImage pointer every frame).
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
        gPresentModeEffective = 2;
        presented = YES;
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
    if (gWebView) {
        @try { gWebView.userInteractionEnabled = NO; } @catch (id e) {}
        @try {
            UIScrollView *sv = gWebView.scrollView;
            if (sv) {
                sv.backgroundColor = [UIColor clearColor];
                sv.opaque = NO;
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

// ---------------- Canvas (WKWebView) renderer (default, fixes18) ----------------
// The native CoreGraphics/CA renderer's zero-copy present path showed stale frames on device (the same CGImage
// pointer re-set on CALayer.contents was cached by CA). The stable renderer is the pre-fixes11 WKWebView + HTML
// canvas again: transparent, touch-through, 60 fps requestAnimationFrame, full ops support. Memory reads stay in
// jinsb's JS loop; scenes are published at <= 60 Hz and the native bridge keeps only the newest one:
//   script_canvas_draw_json: validate -> gLatestSceneJSON = json (newest wins) -> if one evaluateJavaScript is in
//   flight, return immediately; when it completes, send the latest pending scene once. WebView JS stores the newest
//   scene in latestScene and draws it every rAF. No queue of old scenes is ever built.
static const char *sc_renderer_mode_name(int mode) { return mode == 1 ? "native" : "webview"; }
static int sc_renderer_mode_parse(NSString *mode) {
    if (![mode isKindOfClass:NSString.class] || !mode.length) return 0;
    NSString *l = [[mode lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([l isEqualToString:@"native"] || [l isEqualToString:@"coregraphics"] || [l isEqualToString:@"cg"]) return 1;
    return 0;
}

static BOOL sc_apply_canvas_frame_rate_range(id view) {
    if (!view) return NO;
    int maxFps = sc_device_max_fps();
    gDeviceMaxFps = maxFps;
    float cap = (float)SC_CANVAS_MAX_FPS;
    if ((float)maxFps < cap) cap = (float)maxFps;
    const float lo = cap, hi = cap, preferred = cap;
    @try {
        if (!sc_remote_set_frame_rate(view, lo, hi, preferred)) return NO;
        gPrefFpsMin = lo; gPrefFpsMax = hi; gPrefFpsPreferred = preferred; gPrefFpsApplied = YES;
        strlcpy(gPrefFpsSelector, "setPreferredFrameRateRange:", sizeof gPrefFpsSelector);
        return YES;
    } @catch (id e) {}
    return NO;
}

static void sc_scene_reset_locked(void) {
    gLatestSceneJSON = nil;
    gFlushScheduled = NO;
    gFlushSerial++;
    gSceneSeq = 0; gSentSeq = 0; gSceneSends = 0; gEvalSceneSends = 0; gCoalesced = 0; gSendTimeouts = 0; gSceneDelayed = 0;
    gSceneLastAt = 0; gSendRttMs = 0; gSceneLoopHz = 0;
    gLastSendDispatchAt = 0;
    gPushes = 0; gDropped = 0; gProbeSends = 0; gBackpressureDrops = 0;
    gBackpressured = NO; gLastDropReason = nil; gLastBytes = 0;
    gSendEwmaMs = 0; gLastSendMs = 0; gLastSendAt = 0; gLastDropAt = 0;
}

static void sc_canvas_reset_scene_state(void) {
    pthread_mutex_lock(&gSceneLock);
    sc_scene_reset_locked();
    pthread_mutex_unlock(&gSceneLock);
}

static void sc_webview_poll_title(void) {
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
        else if ([k isEqualToString:@"lhz"]) gSceneLoopHz = [val doubleValue];
    }
}

static void sc_teardown_webview(void) {
    pthread_mutex_lock(&gSceneLock);
    gWebViewGen++;
    sc_scene_reset_locked();
    pthread_mutex_unlock(&gSceneLock);
    @try { if (gWebView) [gWebView removeFromSuperview]; } @catch (id e) {}
    gWebView = nil;
    gWebViewRemote = 0;
    gTitleSeen = NO;
    gTitleLast = nil;
    gTitleReady = NO;
    gLastTitleChange = 0;
    gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0;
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
        pthread_mutex_lock(&gSceneLock);
        gWebViewGen++;
        sc_scene_reset_locked();
        pthread_mutex_unlock(&gSceneLock);
        gWebView = wv;
        RLProxy *p = rl_as_proxy(wv);
        gWebViewRemote = p ? p.remote : 0;
        gDeviceMaxFps = sc_device_max_fps();
        gPrefFpsMin = gPrefFpsMax = gPrefFpsPreferred = 0; gPrefFpsApplied = NO; gPrefFpsSelector[0] = 0;
        sc_apply_canvas_frame_rate_range(gWin);
        sc_apply_canvas_frame_rate_range(gRoot);
        sc_apply_canvas_frame_rate_range(wv);
        @try { sc_apply_canvas_frame_rate_range(wv.scrollView); } @catch (id e) {}
        gStartTime = CACurrentMediaTime();
        gTitleSeen = NO; gTitleReady = NO; gTitleLast = nil; gLastTitleChange = 0;
        gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0;
        gViewW = 0; gViewH = 0; gDpr = 0; gOffTop = 0; gOffLeft = 0; gVH = 0;
        // recording monitor (recordMode pref) and screen capture state
        if (!gScreenRemote) {
            @try {
                UIScreen *screen = [UIScreen mainScreen];
                RLProxy *sp = rl_as_proxy(screen);
                gScreenRemote = sp ? sp.remote : 0;
            } @catch (id e) { gScreenRemote = 0; }
        }
        if (!gCaptureObserverRegistered) {
            @try {
                [[NSNotificationCenter defaultCenter] addObserver:gRoot selector:@selector(sc_capturedDidChange:)
                                                             name:UIScreenCapturedDidChangeNotification object:nil];
                gCaptureObserverRegistered = YES;
            } @catch (id e) {
                rl_log(@"[scriptcanvas] UIScreenCapturedDidChangeNotification observer failed: %@", e);
            }
        }
        gCaptured = NO; gHiddenForRecording = NO; gLastCapturePoll = CACurrentMediaTime();
        sc_refresh_capture_state(YES);
        NSString *html = gCustomHTML.length ? gCustomHTML : script_canvas_html();
        [wv loadHTMLString:html baseURL:nil];
        sc_reinforce_passthrough();
        rl_log(@"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; renderer=webview mode=webview driver=rAF cap=%dfps deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d engine=latest-scene-coalesce",
              (unsigned long long)gWebViewRemote, (double)gBounds.size.width, (double)gBounds.size.height,
              gCustomHTML.length ? "custom" : "default", SC_CANVAS_MAX_FPS, gDeviceMaxFps,
              (double)gPrefFpsMin, (double)gPrefFpsMax, (double)gPrefFpsPreferred, gPrefFpsApplied ? 1 : 0);
        return YES;
    } @catch (id e) {
        if (error) *error = [NSString stringWithFormat:@"canvas setup exception: %@", e];
        gWebView = nil;
        gWebViewRemote = 0;
        return NO;
    }
}

static void sc_webview_flush_latest(unsigned long serial);
static BOOL sc_webview_send_latest_now(void);

// Request a send of the latest pending scene. Caller holds gSceneLock. Returns YES when the caller must call
// sc_webview_send_latest_now() now (>= 15 ms since the previous evaluateJavaScript dispatch); otherwise a delayed
// flush is scheduled for the next 60 Hz canvas slot and returns NO. The scene stays in gLatestSceneJSON and newer
// scenes simply overwrite it (latest wins, no queue). Never waits for an evaluateJavaScript completion handler.
static BOOL sc_webview_request_send_locked(double now) {
    if (gRendererMode != 0 || !gShown || !gWebView || !gLatestSceneJSON) return NO;
    double sinceMs = gLastSendDispatchAt > 0 ? (now - gLastSendDispatchAt) * 1000.0 : 1e9;
    if (sinceMs >= SC_CANVAS_SEND_MIN_MS) return YES;
    if (!gFlushScheduled) {
        gFlushScheduled = YES;
        gSceneDelayed++;
        unsigned long serial = ++gFlushSerial;
        double delayMs = SC_CANVAS_SEND_MIN_MS - sinceMs;
        if (delayMs < 1.0) delayMs = 1.0;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delayMs * 1e6)), rl_tweak_queue(), ^{ sc_webview_flush_latest(serial); });
    }
    return NO;
}

static void sc_webview_flush_latest(unsigned long serial) {
    if (serial != gFlushSerial) return;
    double now = CACurrentMediaTime();
    BOOL kick = NO;
    pthread_mutex_lock(&gSceneLock);
    if (serial != gFlushSerial) { pthread_mutex_unlock(&gSceneLock); return; }
    gFlushScheduled = NO;
    if (gRendererMode == 0 && gShown && gWebView && gLatestSceneJSON) {
        double sinceMs = gLastSendDispatchAt > 0 ? (now - gLastSendDispatchAt) * 1000.0 : 1e9;
        if (sinceMs >= SC_CANVAS_SEND_MIN_MS - 1.0) kick = YES;
        else {
            gFlushScheduled = YES;
            gSceneDelayed++;
            unsigned long s2 = ++gFlushSerial;
            double delayMs = SC_CANVAS_SEND_MIN_MS - sinceMs;
            if (delayMs < 1.0) delayMs = 1.0;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delayMs * 1e6)), rl_tweak_queue(), ^{ sc_webview_flush_latest(s2); });
        }
    }
    pthread_mutex_unlock(&gSceneLock);
    if (kick) sc_webview_send_latest_now();
}

// Send the single latest scene once with evaluateJavaScript:completionHandler:nil. The completion handler is never
// awaited: fixes18 gated the next send on it and that callback was delayed ~0.5 s every ~2 s, freezing scene delivery.
// The WebView JS only stores the newest scene and draws it in the next rAF.
static BOOL sc_webview_send_latest_now(void) {
    if (gRendererMode != 0 || !gWebView || !gShown) return NO;
    double now = CACurrentMediaTime();
    NSString *json = nil;
    unsigned long seq = 0;
    pthread_mutex_lock(&gSceneLock);
    if (!gLatestSceneJSON) { pthread_mutex_unlock(&gSceneLock); return NO; }
    double sinceMs = gLastSendDispatchAt > 0 ? (now - gLastSendDispatchAt) * 1000.0 : 1e9;
    if (sinceMs < SC_CANVAS_SEND_MIN_MS - 1.0) {
        // Too early for the next 60 Hz slot: keep the newest scene pending and schedule a flush.
        sc_webview_request_send_locked(now);
        pthread_mutex_unlock(&gSceneLock);
        return NO;
    }
    json = gLatestSceneJSON;
    gLatestSceneJSON = nil;
    if (gFlushScheduled) { gFlushScheduled = NO; gFlushSerial++; }
    seq = gSceneSeq; gSentSeq = seq; gSceneSends++;
    gLastSendDispatchAt = now; gLastSendAt = now;
    double t0 = now;
    pthread_mutex_unlock(&gSceneLock);
    (void)seq;
    WKWebView *wv = gWebView;
    @try {
        NSString *code = [NSString stringWithFormat:@"window.__frame(%@);", json];
        [wv evaluateJavaScript:code completionHandler:nil];
        double send = (CACurrentMediaTime() - t0) * 1000.0;
        if (!(send >= 0.0) || send > 60000.0) send = 0.0;
        pthread_mutex_lock(&gSceneLock);
        gLastSendMs = send;
        gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * 0.8 + send * 0.2 : send;
        gBackpressured = gSendEwmaMs > SC_MAX_EWMA_MS;
        pthread_mutex_unlock(&gSceneLock);
        return YES;
    } @catch (id e) {
        gLastError = [NSString stringWithFormat:@"evaluateJavaScript: %@", e];
        rl_log(@"[scriptcanvas] evaluateJavaScript failed: %@", e);
        pthread_mutex_lock(&gSceneLock);
        gLastDropReason = @"evaluateJavaScript error";
        gLastDropAt = CACurrentMediaTime();
        gDropped++;
        pthread_mutex_unlock(&gSceneLock);
        return NO;
    }
}

static BOOL sc_webview_draw_json(NSString *json, NSString **error) {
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
    BOOL kick = NO;
    pthread_mutex_lock(&gSceneLock);
    if (gLatestSceneJSON != nil) gCoalesced++;       // pending scene replaced before it was sent
    gLatestSceneJSON = [json copy];
    gSceneSeq++;
    gSceneLastAt = now;
    gPushes++;
    gLastBytes = (long)json.length;
    kick = sc_webview_request_send_locked(now);
    pthread_mutex_unlock(&gSceneLock);
    if (kick) sc_webview_send_latest_now();
    return YES;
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
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDisplayLinkProbe = NO;
    gUseTimerDriver = NO;
    gLinkTicksSinceCreate = 0; gLastLinkTickTime = 0; gLinkCreatedAt = 0; gSilentRecreates = 0;
}

// CADisplayLink target callback: reached only from SpringBoard's CADisplayLink (via the twin class method), never from
// the fallback timer. While the timer is the primary driver a probe tick is only recorded (the timer keeps drawing);
// sc_check_driver_health promotes the link once it has really ticked.
static void sc_display_link_tick(void) {
    double now = CACurrentMediaTime();
    gLastLinkTickTime = now;
    gLinkTicksSinceCreate++;
    if (gUseTimerDriver) return;        // CADisplayLink probe while timer driver is active
    gSilentRecreates = 0;
    sc_display_tick();
}

static void sc_start_fallback_timer(void) {
    if (gFallbackTimer) { gUseTimerDriver = YES; return; }
    gUseTimerDriver = YES;
    gPrefFpsApplied = NO;
    gPrefFpsSelector[0] = 0;
    int hz = gDeviceMaxFps > 0 ? gDeviceMaxFps : 60;
    if (hz < 60) hz = 60;
    if (hz > 120) hz = 120;
    // Dedicated high-priority queue: NEVER the script engine's rl_tweak_queue, so a slow present/remote call
    // cannot stall KnivesESP's 120 Hz JS loop. The SpringBoard CADisplayLink is only probed while this timer runs:
    // a probe that never ticks must not stop the timer or the overlay stops drawing in the background.
    dispatch_queue_t q = sc_render_queue();
    gFallbackTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, q);
    if (!gFallbackTimer) { gUseTimerDriver = NO; return; }
    uint64_t interval = NSEC_PER_SEC / (uint64_t)hz;
    dispatch_source_set_timer(gFallbackTimer, dispatch_time(DISPATCH_TIME_NOW, interval), interval, NSEC_PER_MSEC / 2);
    dispatch_source_set_event_handler(gFallbackTimer, ^{ sc_display_tick(); });
    dispatch_resume(gFallbackTimer);
    sc_set_driver_reason("timer %d Hz (dedicated render queue; CADisplayLink probe does not stop the timer)", hz);
    rl_log(@"[scriptcanvas] display driver: fallback %d Hz timer on dedicated render queue (timer keeps drawing; CADisplayLink probe/retry never stops it; NOT rl_tweak_queue)", hz);
}

// Value stored in a SpringBoard data symbol (e.g. NSRunLoopCommonModes): resolved with the target's dlsym and copied
// into shared pump scratch memory. Returns 0 unless the value looks like a Foundation string object.
static uint64_t sc_remote_symbol_pointer(const char *symbol) {
    if (!symbol || !*symbol) return 0;
    uint64_t addr = 0;
    @try { addr = rl_c("dlsym", 2, (uint64_t)(int64_t)-2, rl_cstr(symbol)); } @catch (id e) { addr = 0; }
    if (!addr) return 0;
    uint64_t t = 0;
    uint64_t *l = (uint64_t *)rl_scratch(16, &t);
    if (!l || !t) return 0;
    memset(l, 0, 16);
    @try { rl_c("memcpy", 3, t, addr, 8ull); } @catch (id e) { return 0; }
    __sync_synchronize();
    uint64_t value = *l;
    if (value < 0x1000 || value > 0x7fffffffffULL) return 0;
    @try {
        uint64_t cn = rl_c("object_getClassName", 1, value);
        NSString *cls = cn ? rl_string(cn) : nil;
        if (!cls || ![cls containsString:@"String"]) return 0;
    } @catch (id e) { return 0; }
    return value;
}

// Add the SpringBoard-hosted CADisplayLink to SpringBoard's main run loop with SpringBoard's own
// NSRunLoopCommonModes object (resolved through the remote bridge). The local [NSRunLoop mainRunLoop] /
// NSRunLoopCommonModes are exported as app values/copies, not the target's run loop / common-mode constant, so the
// link stayed silent whenever this app was in the background. The proxy call is kept as a fallback path; the timer
// fallback still covers any remaining silence.
static void sc_schedule_display_link(CADisplayLink *link) {
    BOOL scheduled = NO;
    gDriverRunloop[0] = 0;
    @try {
        RLProxy *lp = rl_as_proxy(link);
        uint64_t lr = lp ? lp.remote : 0;
        uint64_t rlcls = rl_class("NSRunLoop");
        uint64_t sbRunLoop = rlcls ? rl_m(rlcls, "mainRunLoop", 0) : 0;
        uint64_t sbMode = sc_remote_symbol_pointer("NSRunLoopCommonModes");
        if (!sbMode) sbMode = sc_remote_symbol_pointer("kCFRunLoopCommonModes");
        if (lr && sbRunLoop && sbMode) {
            rl_m(lr, "addToRunLoop:forMode:", 2, sbRunLoop, sbMode);
            snprintf(gDriverRunloop, sizeof gDriverRunloop, "SpringBoard-main(0x%llx)+NSRunLoopCommonModes(0x%llx)",
                     (unsigned long long)sbRunLoop, (unsigned long long)sbMode);
            scheduled = YES;
        } else {
            snprintf(gDriverRunloop, sizeof gDriverRunloop, "runloop=0x%llx mode=0x%llx (remote schedule unavailable)",
                     (unsigned long long)sbRunLoop, (unsigned long long)sbMode);
        }
    } @catch (id e) {
        strlcpy(gDriverRunloop, "remote schedule exception", sizeof gDriverRunloop);
    }
    if (!scheduled) {
        @try {
            [link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
            strlcat(gDriverRunloop, "; proxy addToRunLoop", sizeof gDriverRunloop);
        } @catch (id e) {
            strlcat(gDriverRunloop, "; proxy addToRunLoop failed", sizeof gDriverRunloop);
        }
    }
}

static BOOL sc_try_create_display_link(NSString *why) {
    if (!gRoot) return NO;
    double now = CACurrentMediaTime();
    gLastDisplayLinkTry = now;
    BOOL timerActive = (gUseTimerDriver || gFallbackTimer != nil);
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
        sc_schedule_display_link(link);
        gDisplayLink = link;
        gDisplayLinkValid = YES;
        gDisplayLinkCreates++;
        gLinkCreatedAt = now;
        gLinkTicksSinceCreate = 0;
        gLastLinkTickTime = 0;
        gDisplayLinkProbe = timerActive ? YES : NO;
        if (!gShown) {
            @try { gDisplayLink.paused = YES; gDisplayLinkPaused = YES; } @catch (id e) {}
        } else {
            @try { gDisplayLink.paused = NO; } @catch (id e) {}
            gDisplayLinkPaused = NO;
        }
        if (timerActive) {
            // Probe only: keep the fallback timer running (gUseTimerDriver stays YES) until this link actually ticks.
            gUseTimerDriver = YES;
            gProbeCreates++;
            if (gProbeCreates <= 2 || (gProbeCreates % 30) == 0) {
                rl_log(@"[scriptcanvas] CADisplayLink probe created (#%d, probes=%d, recreates=%d, failures=%d, reason=%@, runloop=%@); timer keeps drawing",
                      gDisplayLinkCreates, gProbeCreates, gDisplayLinkRecreates, gDisplayLinkFailures, why ?: @"?",
                      [NSString stringWithUTF8String:gDriverRunloop[0] ? gDriverRunloop : "none"]);
            }
            return YES;
        }
        gSetupTime = now;
        gLastRecoverAt = now;
        gLastTickTime = 0;
        gTotalTicks = 0;
        gFpsWindowStart = now;
        gUseTimerDriver = NO;
        sc_set_driver_reason("CADisplayLink");
        sc_update_display_link_rate(gTargetFps, NO);
        rl_log(@"[scriptcanvas] CADisplayLink active (#%d, recreates=%d, failures=%d): target=ScriptCanvasRootView.sc_displayTick: runloop=%@ reason=%@ deviceMax=%d",
              gDisplayLinkCreates, gDisplayLinkRecreates, gDisplayLinkFailures,
              [NSString stringWithUTF8String:gDriverRunloop[0] ? gDriverRunloop : "none"], why ?: @"?", gDeviceMaxFps);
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
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDisplayLinkProbe = NO;
    gLinkTicksSinceCreate = 0; gLastLinkTickTime = 0; gSilentRecreates = 0;
    gDriverFallbackCount++;
    gLastDisplayLinkTry = CACurrentMediaTime();
    sc_start_fallback_timer();
}

// Driver health check. Runs on the script queue (title/status poll) and only reads timestamps; all driver changes are
// dispatched to the dedicated render queue. It never rebuilds the overlay and never blocks on SpringBoard remote calls.
// - CADisplayLink primary: a silent link (no ticks in the first ~1 s, or no tick for ~1 s) gets ONE recreate; if it is
//   still silent, the render-queue timer takes over immediately ("CADisplayLink silent (background?)"). Waiting for
//   three creation failures (fixes14) left the overlay undrawn forever while this app was in the background.
// - Timer primary: the timer keeps drawing unconditionally. A CADisplayLink probe is tried periodically; it NEVER
//   stops/cancels the timer on creation. Only when the probe actually delivers a tick does the timer stop and the
//   CADisplayLink become primary again.
static void sc_check_driver_health(void) {
    if (!gShown || !gNativeReady) return;
    double now = CACurrentMediaTime();
    if (gUseTimerDriver) {
        if (gDisplayLink) {
            BOOL probing = (gLinkTicksSinceCreate > 0 && gLastLinkTickTime > 0 && now - gLastLinkTickTime <= 0.75);
            if (probing) {
                if (now - gLastRecoverAt >= 0.25) {
                    gLastRecoverAt = now;
                    dispatch_async(sc_render_queue(), ^{
                        if (!gShown || !gNativeReady || !gUseTimerDriver || !gDisplayLink) return;
                        double n2 = CACurrentMediaTime();
                        if (gLinkTicksSinceCreate <= 0 || gLastLinkTickTime <= 0 || n2 - gLastLinkTickTime > 0.75) return;
                        gDisplayLinkProbe = NO;
                        gUseTimerDriver = NO;
                        gSilentRecreates = 0;
                        if (gFallbackTimer) { dispatch_source_cancel(gFallbackTimer); gFallbackTimer = nil; }
                        gLastRecoverAt = n2;
                        gLastTickTime = n2;
                        sc_set_driver_reason("CADisplayLink");
                        sc_update_display_link_rate(gTargetFps, NO);
                        rl_log(@"[scriptcanvas] display driver recovered: CADisplayLink ticking (probe ticks=%d, timer stopped)", gLinkTicksSinceCreate);
                    });
                }
            } else if (gLinkCreatedAt > 0 && now - gLinkCreatedAt > 2.0) {
                // Silent probe: drop it (the timer keeps drawing) and let the next probe start after the retry interval.
                if (now - gLastRecoverAt >= 1.0) {
                    gLastRecoverAt = now;
                    dispatch_async(sc_render_queue(), ^{
                        if (!gShown || !gNativeReady || !gUseTimerDriver) return;
                        if (gDisplayLink && gLinkTicksSinceCreate <= 0 && CACurrentMediaTime() - gLinkCreatedAt > 2.0) {
                            @try { gDisplayLink.paused = YES; [gDisplayLink invalidate]; } @catch (id e) {}
                            gDisplayLink = nil; gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDisplayLinkProbe = NO;
                            gLastDisplayLinkTry = CACurrentMediaTime();
                        }
                    });
                }
            }
            return;
        }
        // Timer primary, no probe installed: periodically try a CADisplayLink probe (never stops the timer).
        if (now - gLastDisplayLinkTry >= 5.0 && now - gLastRecoverAt >= 0.25) {
            gLastRecoverAt = now;
            dispatch_async(sc_render_queue(), ^{
                if (!gShown || !gNativeReady || !gUseTimerDriver || gDisplayLink) return;
                sc_try_create_display_link(@"retry from timer");
            });
        }
        return;
    }
    // CADisplayLink primary.
    if (!gDisplayLink) {
        if (now - gLastRecoverAt >= 0.5) {
            gLastRecoverAt = now;
            dispatch_async(sc_render_queue(), ^{
                if (!gShown || !gNativeReady || gUseTimerDriver) return;
                if (!gDisplayLink) sc_use_timer_driver(@"CADisplayLink missing");
            });
        }
        return;
    }
    double linkAge = gLastLinkTickTime > 0 ? (now - gLastLinkTickTime) : -1.0;
    BOOL noTicks = (gTotalTicks == 0 && gSetupTime > 0 && now - gSetupTime > 1.0);
    BOOL staleTicks = (gLastLinkTickTime > 0 && now - gLastLinkTickTime > 1.0);
    if (!noTicks && !staleTicks) {
        if (gLastLinkTickTime > 0 && now - gLastLinkTickTime <= 1.0 && gSilentRecreates != 0) gSilentRecreates = 0;
        return;
    }
    if (now - gLastRecoverAt < 1.0) return;
    gLastRecoverAt = now;
    if (gSilentRecreates >= 1) {
        // Still silent after one recreate: switch to the dedicated render-queue timer immediately (background-safe).
        dispatch_async(sc_render_queue(), ^{
            if (!gShown || !gNativeReady || gUseTimerDriver) return;
            double n2 = CACurrentMediaTime();
            BOOL stillNoTicks = (gTotalTicks == 0 && gSetupTime > 0 && n2 - gSetupTime > 1.0);
            BOOL stillStale = (gLastLinkTickTime > 0 && n2 - gLastLinkTickTime > 1.0);
            if (!stillNoTicks && !stillStale) return;       // ticked by itself in the meantime
            sc_use_timer_driver(@"CADisplayLink silent (background?)");
        });
        return;
    }
    gSilentRecreates++;
    dispatch_async(sc_render_queue(), ^{
        if (!gShown || !gNativeReady || gUseTimerDriver) return;
        double n2 = CACurrentMediaTime();
        BOOL stillNoTicks = (gTotalTicks == 0 && gSetupTime > 0 && n2 - gSetupTime > 1.0);
        BOOL stillStale = (gLastLinkTickTime > 0 && n2 - gLastLinkTickTime > 1.0);
        if (!stillNoTicks && !stillStale) return;           // ticked meanwhile
        gDisplayLinkRecreates++;
        rl_log(@"[scriptcanvas] display driver: CADisplayLink silent -> recreate (%d/1, tickAge=%.2fs creates=%d failures=%d; timer fallback next if still silent)",
              gSilentRecreates, linkAge, gDisplayLinkCreates, gDisplayLinkFailures);
        if (!sc_try_create_display_link(@"recreate silent")) {
            sc_use_timer_driver(@"CADisplayLink recreate failed");
        }
    });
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
    if (gRendererMode == 0) {
        @try { if (gWebView) gWebView.hidden = hidden ? YES : NO; } @catch (id e) {}
        return;
    }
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
// "保護（実験的・要実機確認）": try to keep the overlay out of screenshots/screen recordings while it stays visible
// on the physical display. The secure UITextField (isSecureTextEntry=YES) is the primary candidate; captureProtectionMethod
// selects which composition is configured (auto = safe normal rendering fallback, never experimental). Every mode is
// applied as an "undo first, then compose" transaction and restore is verified (layer hierarchy, masks, filters,
// fields, first responder, key window). All private/uncertain calls are respondsToSelector-guarded and wrapped in
// @try so a failed candidate falls back to normal rendering instead of crashing/respringing. captureProtected /
// captureConfigured only mean "this composition is configured", NOT that screenshots/recordings are actually
// excluded: that must be verified on device (iPad screen recording + screenshot + physical display).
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
    "_setSecureContent:", "setSecureContent:",
    "_setLayerSecure:", "setLayerSecure:", "_setSecureLayer:", "setSecureLayer:",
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
    const char *clsNames[] = { "UIWindow", "UIView", "UIWindowScene", "UIApplication", "UIViewController", "CALayer", "FBScene", "UITextField" };
    NSMutableString *clsSummary = [NSMutableString string];
    for (int i = 0; i < 8; i++) {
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

static NSString *sc_layer_class_name(uint64_t layer) {
    if (!layer) return @"-";
    uint64_t cn = rl_c("object_getClassName", 1, layer);
    NSString *cls = cn ? rl_string(cn) : nil;
    return (cls && cls.length) ? cls : @"?";
}

static uint64_t sc_find_secure_canvas(uint64_t fieldLayer, char *outClass, size_t outsz, uint64_t *outCount, char *outList, size_t outListSz) {
    if (outClass) outClass[0] = 0;
    if (outCount) *outCount = 0;
    if (outList) outList[0] = 0;
    if (!fieldLayer) return 0;
    uint64_t subs = rl_m(fieldLayer, "sublayers", 0);
    uint64_t n = subs ? rl_m(subs, "count", 0) : 0;
    if (outCount) *outCount = n;
    NSMutableArray *names = [NSMutableArray array];
    uint64_t first = 0, match = 0;
    char matchClass[64]; matchClass[0] = 0;
    for (uint64_t i = 0; i < n && i < 32; i++) {
        uint64_t sub = rl_m(subs, "objectAtIndex:", 1, i);
        if (!sub) continue;
        NSString *cls = sc_layer_class_name(sub);
        if (cls.length) [names addObject:cls];
        if (!first) first = sub;
        const char *c = cls.UTF8String ?: "";
        if (!match && (strstr(c, "Canvas") || strstr(c, "Secure") || strstr(c, "canvas") || strstr(c, "secure"))) {
            match = sub;
            strlcpy(matchClass, c, sizeof matchClass);
        }
    }
    // Some iOS versions nest the secure canvas below a container sublayer: look one level deeper as well.
    if (!match && first) {
        uint64_t deepSubs = rl_m(first, "sublayers", 0);
        uint64_t dn = deepSubs ? rl_m(deepSubs, "count", 0) : 0;
        for (uint64_t i = 0; i < dn && i < 16; i++) {
            uint64_t sub = rl_m(deepSubs, "objectAtIndex:", 1, i);
            if (!sub) continue;
            NSString *cls = sc_layer_class_name(sub);
            const char *c = cls.UTF8String ?: "";
            if (strstr(c, "Canvas") || strstr(c, "Secure") || strstr(c, "canvas") || strstr(c, "secure")) {
                match = sub;
                strlcpy(matchClass, c, sizeof matchClass);
                break;
            }
        }
    }
    if (outList && outListSz) {
        NSString *joined = names.count ? [names componentsJoinedByString:@","] : @"-";
        strlcpy(outList, joined.UTF8String ?: "-", outListSz);
    }
    if (match) {
        if (outClass) strlcpy(outClass, matchClass, outsz);
        return match;
    }
    if (first && outClass) {
        NSString *fc = sc_layer_class_name(first);
        strlcpy(outClass, fc.UTF8String ?: "?", outsz);
    }
    return first;
}

// Full-screen transparent secure text field. alpha stays 1.0 and hidden NO (an alpha 0.01 field made the reparented
// window nearly invisible on the physical display in fixes14); the secure flag comes from isSecureTextEntry=YES, the
// field content itself is clear/empty (text non-empty but clear textColor, empty inputView, no user interaction).
static UITextField *sc_make_secure_field(CGRect frame, BOOL opaqueWhite, BOOL fullFrame) {
    UITextField *f = nil;
    @try {
        f = [[UITextField alloc] initWithFrame:frame];
        if (!f) return nil;
        f.secureTextEntry = YES;
        f.alpha = 1.0;
        f.hidden = NO;
        f.opaque = NO;
        f.backgroundColor = opaqueWhite ? [UIColor whiteColor] : [UIColor clearColor];
        f.textColor = [UIColor clearColor];
        f.tintColor = [UIColor clearColor];
        f.text = @" ";
        f.clipsToBounds = fullFrame ? YES : NO;
        f.userInteractionEnabled = NO;
        f.autoresizingMask = fullFrame ? (UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight) : UIViewAutoresizingNone;
        UIView *emptyInput = [[UIView alloc] initWithFrame:CGRectZero];
        f.inputView = emptyInput;
        f.inputAccessoryView = nil;
        [f setNeedsLayout];
        [f layoutIfNeeded];
        @try { f.layer.masksToBounds = fullFrame ? YES : NO; } @catch (id e2) {}
    } @catch (id e) {
        rl_log(@"[scriptcanvas] capture step: secure UITextField create failed: %@", e);
        return nil;
    }
    return f;
}

static void sc_layout_secure_field(UITextField *f) {
    if (!f) return;
    @try { [f setNeedsLayout]; [f layoutIfNeeded]; } @catch (id e) {}
}

static void sc_capture_register_field(UITextField *f) {
    if (!f) return;
    if (!gSecureFields) gSecureFields = [NSMutableArray array];
    [gSecureFields addObject:f];
    gCaptureFieldCount = (int)gSecureFields.count;
    if (!gSecureField) gSecureField = f;
}

static BOOL sc_secure_field_become_fr(UITextField *f, BOOL makeKey) {
    BOOL fr = NO;
    if (!f) return NO;
    @try {
        if (makeKey && gWin) {
            @try {
                id prev = nil;
                @try {
                    UIApplication *app = [UIApplication sharedApplication];
                    if ([app respondsToSelector:@selector(keyWindow)]) prev = [app keyWindow];
                } @catch (id e0) { prev = nil; }
                if (prev) {
                    RLProxy *pp = rl_as_proxy(prev), *gp = rl_as_proxy(gWin);
                    if (pp && gp && pp.remote != gp.remote) gPrevKeyWindow = prev;
                }
                if ([gWin respondsToSelector:@selector(makeKeyWindow)]) [gWin makeKeyWindow];
                else if ([gWin respondsToSelector:@selector(makeKeyAndVisible)]) [gWin makeKeyAndVisible];
            } @catch (id e1) {}
        }
        @try { f.userInteractionEnabled = YES; } @catch (id e2) {}
        @try { fr = [f becomeFirstResponder] ? YES : NO; } @catch (id e3) { fr = NO; }
        @try { if (!fr && [f isFirstResponder]) fr = YES; } @catch (id e4) {}
        @try { f.userInteractionEnabled = NO; } @catch (id e5) {}
        sc_layout_secure_field(f);
        if (!fr) { @try { if ([f isFirstResponder]) fr = YES; } @catch (id e6) {} }
    } @catch (id e) { fr = NO; }
    return fr;
}

static void sc_capture_set_kind(int kind, const char *label) {
    gCaptureReparentKind = kind;
    strlcpy(gCaptureLayerReparentKind, label ? label : "none", sizeof gCaptureLayerReparentKind);
}

// Configure one secure-UITextField composition (no undo here; the caller undoes first and on failure).
static BOOL sc_apply_secure_field_method(NSString *mode) {
    BOOL useFR = YES, useKey = NO, useMask = NO, pixel = NO, behind = NO, multi = NO, subview = NO;
    BOOL rootReparent = NO, winReparent = NO, sublayer = NO;
    if ([mode isEqualToString:@"textfield"]) { useFR = NO; }
    else if ([mode isEqualToString:@"textfield_fr"]) { useFR = YES; }
    else if ([mode isEqualToString:@"textfield_key"]) { useFR = YES; useKey = YES; }
    else if ([mode isEqualToString:@"textfield_behind"]) { useFR = YES; behind = YES; }
    else if ([mode isEqualToString:@"textfield_reparent"]) { useFR = YES; winReparent = YES; }
    else if ([mode isEqualToString:@"textfield_root_reparent"]) { useFR = YES; rootReparent = YES; }
    else if ([mode isEqualToString:@"textfield_sublayer"]) { useFR = YES; sublayer = YES; }
    else if ([mode isEqualToString:@"textfield_subview"]) { useFR = YES; subview = YES; }
    else if ([mode isEqualToString:@"textfield_pixel"]) { useFR = YES; pixel = YES; sublayer = YES; }
    else if ([mode isEqualToString:@"textfield_multi"]) { useFR = YES; multi = YES; sublayer = YES; }
    else if ([mode isEqualToString:@"window_mask"]) { useFR = YES; useMask = YES; }
    else return NO;
    strlcpy(gCaptureFieldMode, mode.UTF8String ?: "textfield", sizeof gCaptureFieldMode);
    strlcpy(gCaptureLayerReparentKind, "none", sizeof gCaptureLayerReparentKind);
    BOOL ok = NO;
    uint64_t subCount = 0;
    char canvasClass[64] = {0}, subList[192] = {0};
    CGRect full = gBounds;
    @try {
        UITextField *primary = nil;
        if (multi) {
            // 1) behind root (full screen), 2) above root (full screen, primary/first responder), 3) 1x1 at origin.
            UITextField *f0 = sc_make_secure_field(full, NO, YES);
            if (f0) { [gWin insertSubview:f0 atIndex:0]; sc_layout_secure_field(f0); sc_capture_register_field(f0); }
            UITextField *f1 = sc_make_secure_field(full, NO, YES);
            if (f1) { [gWin addSubview:f1]; sc_layout_secure_field(f1); sc_capture_register_field(f1); primary = f1; }
            UITextField *f2 = sc_make_secure_field(CGRectMake(0, 0, 1, 1), NO, NO);
            if (f2) { [gWin addSubview:f2]; @try { f2.layer.masksToBounds = NO; } @catch (id e2x) {} sc_layout_secure_field(f2); sc_capture_register_field(f2); }
        } else {
            CGRect frame = pixel ? CGRectMake(0, 0, 1, 1) : full;
            UITextField *f = sc_make_secure_field(frame, NO, !pixel);
            if (f) {
                if (behind) [gWin insertSubview:f atIndex:0];
                else [gWin addSubview:f];
                sc_layout_secure_field(f);
                sc_capture_register_field(f);
                primary = f;
            }
        }
        if (primary) {
            gSecureField = primary;
            BOOL fr = NO;
            if (useFR) {
                fr = sc_secure_field_become_fr(primary, useKey);
                if (useKey) gCaptureMadeKey = YES;
                sc_layout_secure_field(primary);
            }
            gCaptureFieldFirstResponder = fr;
            @try { gCaptureWindowKey = ([gWin isKeyWindow] ? YES : NO); } @catch (id e) { gCaptureWindowKey = NO; }
            gCaptureFieldAlpha = 1.0f;
            gCaptureFieldHidden = NO;
            @try { gCaptureFieldHidden = ([primary isHidden] ? YES : NO); } @catch (id e) {}
            @try {
                CGRect frc = [primary frame];
                snprintf(gCaptureFieldFrame, sizeof gCaptureFieldFrame, "%.0f,%.0f,%.0f,%.0f",
                         (double)frc.origin.x, (double)frc.origin.y, (double)frc.size.width, (double)frc.size.height);
            } @catch (id e) {
                snprintf(gCaptureFieldFrame, sizeof gCaptureFieldFrame, "%.0f,%.0f,%.0f,%.0f",
                         pixel ? 0.0 : (double)full.origin.x, pixel ? 0.0 : (double)full.origin.y,
                         pixel ? 1.0 : (double)full.size.width, pixel ? 1.0 : (double)full.size.height);
            }
            @try { gCaptureFieldTextLen = (int)(primary.text ? primary.text.length : 0); } @catch (id e) { gCaptureFieldTextLen = 0; }
            @try { gCaptureFieldInputViewEmpty = (primary.inputView != nil && primary.inputView.subviews.count == 0); } @catch (id e) { gCaptureFieldInputViewEmpty = NO; }
            RLProxy *flp = rl_as_proxy(primary.layer);
            uint64_t fl = flp ? flp.remote : 0;
            gFieldLayerRemote = fl;
            uint64_t canvas = sc_find_secure_canvas(fl, canvasClass, sizeof canvasClass, &subCount, subList, sizeof subList);
            if (!canvas) canvas = fl;
            uint64_t wl = 0, rootLayer = 0;
            RLProxy *wlp = rl_as_proxy(gWin.layer), *rlp = rl_as_proxy(gRoot.layer);
            if (wlp) wl = wlp.remote;
            if (rlp) rootLayer = rlp.remote;
            NSString *flCls = sc_layer_class_name(fl);
            const char *canvasCls = canvasClass[0] ? canvasClass : (canvas == fl ? "field.layer(fallback)" : "?");
            if (!fl) {
                strlcpy(gCaptureHierarchy, "secure field has no accessible layer", sizeof gCaptureHierarchy);
                ok = NO;
            } else if (useMask) {
                // Known window.layer.mask composition: the secure field's own layer (opaque white background, alpha 1) is
                // detached from the view layer tree and installed as window.layer.mask. Mask alpha is 1 across the whole
                // screen, so the ESP stays visible on the physical display; the mask layer itself belongs to a secure
                // UITextField. Restore sets window.layer.mask back to its previous value.
                if (!wl) {
                    strlcpy(gCaptureHierarchy, "window_mask skipped (window.layer unavailable)", sizeof gCaptureHierarchy);
                    ok = NO;
                } else {
                    RLProxy *flp2 = rl_as_proxy(primary.layer);
                    if (flp2 && flp2.remote) { fl = flp2.remote; gFieldLayerRemote = fl; }
                    uint64_t origMask = 0;
                    @try { origMask = rl_m(wl, "mask", 0); } @catch (id e) {}
                    gMaskTargetRemote = wl; gMaskOrigRemote = origMask; gCaptureUsedMask = YES;
                    sc_capture_set_kind(7, "window.layer.mask=field.layer");
                    // Detach the clear field layer first (no white flash on the physical display), then make it opaque
                    // white so the mask keeps the whole window visible, then install it as window.layer.mask.
                    rl_m(fl, "removeFromSuperlayer", 0);
                    @try { primary.backgroundColor = [UIColor whiteColor]; } @catch (id e) {}
                    sc_layout_secure_field(primary);
                    rl_m(wl, "setMask:", 1, fl);
                    NSString *maskCls = sc_layer_class_name(fl);
                    snprintf(gCaptureMaskInfo, sizeof gCaptureMaskInfo,
                             "window.layer.mask=secure UITextField.layer(0x%llx class=%s opaqueBg=white alpha=1.00 sublayers=%llu)",
                             (unsigned long long)fl, maskCls.UTF8String ?: "?", (unsigned long long)subCount);
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "field.layer(0x%llx class=%s sublayers=%llu[%s])->window.layer.mask; field layer detached from view tree; root.layer untouched (kind=window.layer.mask)",
                             (unsigned long long)fl, maskCls.UTF8String ?: "?", (unsigned long long)subCount, subList);
                    ok = YES;
                }
            } else if (winReparent) {
                // Known secure UITextField hierarchy at window level: field.layer above window.layer, window.layer inside
                // the secure field's canvas sublayer. Falls back to the same hierarchy scoped to gRoot.layer when
                // window.layer has no superlayer (some SpringBoard window classes).
                uint64_t wsuper = wl ? rl_m(wl, "superlayer", 0) : 0;
                if (wl && rootLayer && wsuper) {
                    gWinLayerRemote = wl; gOrigWinLayerSuper = wsuper; gCanvasReparentRemote = canvas; gFieldLayerRemote = fl;
                    sc_capture_set_kind(1, "window.layer->fieldCanvas");
                    rl_m(wsuper, "addSublayer:", 1, fl);
                    rl_m(canvas, "addSublayer:", 1, wl);
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "window.layer(0x%llx)->fieldCanvas(0x%llx class=%s sublayers=%llu[%s]); field.layer(0x%llx)->window.superlayer(0x%llx); kind=window.layer->fieldCanvas",
                             (unsigned long long)wl, (unsigned long long)canvas, canvasCls, (unsigned long long)subCount, subList,
                             (unsigned long long)fl, (unsigned long long)wsuper);
                    ok = YES;
                } else if (wl && rootLayer) {
                    gRootLayerRemote = rootLayer; gOrigRootLayerSuper = wl; gCanvasReparentRemote = canvas; gFieldLayerRemote = fl;
                    sc_capture_set_kind(2, "root.layer->fieldCanvas");
                    rl_m(canvas, "addSublayer:", 1, rootLayer);
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "window.layer.superlayer missing (wl=0x%llx); fallback root.layer(0x%llx)->fieldCanvas(0x%llx class=%s sublayers=%llu[%s]); field.layer(0x%llx)->window.layer(0x%llx); kind=root.layer->fieldCanvas",
                             (unsigned long long)wl, (unsigned long long)rootLayer, (unsigned long long)canvas, canvasCls,
                             (unsigned long long)subCount, subList, (unsigned long long)fl, (unsigned long long)wl);
                    ok = YES;
                } else {
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "layerReparent skipped (windowLayer=0x%llx windowSuper=0x%llx rootLayer=0x%llx fieldLayer=0x%llx canvas=0x%llx class=%s sublayers=%llu)",
                             (unsigned long long)wl, (unsigned long long)wsuper, (unsigned long long)rootLayer,
                             (unsigned long long)fl, (unsigned long long)canvas, canvasCls, (unsigned long long)subCount);
                    ok = NO;
                }
            } else if (rootReparent) {
                if (wl && rootLayer) {
                    gRootLayerRemote = rootLayer; gOrigRootLayerSuper = wl; gCanvasReparentRemote = canvas; gFieldLayerRemote = fl;
                    sc_capture_set_kind(2, "root.layer->fieldCanvas");
                    rl_m(canvas, "addSublayer:", 1, rootLayer);
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "root.layer(0x%llx)->fieldCanvas(0x%llx class=%s sublayers=%llu[%s]); field.layer(0x%llx)->window.layer(0x%llx); window.layer untouched (kind=root.layer->fieldCanvas)",
                             (unsigned long long)rootLayer, (unsigned long long)canvas, canvasCls, (unsigned long long)subCount, subList,
                             (unsigned long long)fl, (unsigned long long)wl);
                    ok = YES;
                } else {
                    strlcpy(gCaptureHierarchy, "root_reparent skipped (window/root layer unavailable)", sizeof gCaptureHierarchy);
                    ok = NO;
                }
            } else if (subview) {
                if (rootLayer) {
                    UIView *host = [[UIView alloc] initWithFrame:full];
                    if (host) {
                        host.backgroundColor = [UIColor clearColor];
                        host.opaque = NO;
                        host.userInteractionEnabled = NO;
                        host.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
                        [primary addSubview:host];
                        @try { [primary bringSubviewToFront:host]; } @catch (id e) {}
                        sc_layout_secure_field(primary);
                        RLProxy *hp = rl_as_proxy(host.layer);
                        uint64_t hl = hp ? hp.remote : 0;
                        if (hl) {
                            gCanvasHostView = host;
                            gRootLayerRemote = rootLayer; gOrigCanvasSuperRemote = rootLayer; gCanvasReparentRemote = hl;
                            gOrigCanvasFrame = gBounds; gFieldLayerRemote = fl;
                            sc_capture_set_kind(5, "canvas.layer->fieldSubview");
                            rl_m(hl, "addSublayer:", 1, gLayerRemote);
                            @try { gLayer.frame = gBounds; } @catch (id e) {}
                            snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                                     "field.layer(0x%llx class=%s sublayers=%llu[%s])->hostUIView.layer(0x%llx)->canvas.layer(0x%llx); kind=canvas.layer->fieldSubview; root.layer(0x%llx) untouched",
                                     (unsigned long long)fl, flCls.UTF8String ?: "?", (unsigned long long)subCount, subList,
                                     (unsigned long long)hl, (unsigned long long)gLayerRemote, (unsigned long long)rootLayer);
                            ok = YES;
                        }
                    }
                    if (!ok) strlcpy(gCaptureHierarchy, "field subview host could not be created", sizeof gCaptureHierarchy);
                } else {
                    strlcpy(gCaptureHierarchy, "field subview skipped (root.layer unavailable)", sizeof gCaptureHierarchy);
                }
            } else if (sublayer) {
                if (rootLayer) {
                    gRootLayerRemote = rootLayer; gOrigCanvasSuperRemote = rootLayer; gCanvasReparentRemote = canvas;
                    gOrigCanvasFrame = gBounds; gFieldLayerRemote = fl;
                    if (pixel || multi) {
                        @try { rl_m(canvas, "setMasksToBounds:", 1, 0ull); } @catch (id e) {}
                        @try { rl_m(fl, "setMasksToBounds:", 1, 0ull); } @catch (id e) {}
                    }
                    int kind = (canvas == fl) ? 4 : ((pixel || multi) ? 6 : 3);
                    const char *kindLabel = (kind == 4) ? "canvas.layer->fieldLayer" : ((kind == 6) ? "canvas.layer->smallFieldCanvas" : "canvas.layer->fieldCanvas");
                    sc_capture_set_kind(kind, kindLabel);
                    rl_m(canvas, "addSublayer:", 1, gLayerRemote);
                    @try { gLayer.frame = gBounds; } @catch (id e) {}
                    snprintf(gCaptureHierarchy, sizeof gCaptureHierarchy,
                             "canvas.layer(0x%llx)->fieldCanvas(0x%llx class=%s sublayers=%llu[%s]); field.layer(0x%llx)->window.layer(0x%llx); kind=%s; root.layer(0x%llx) untouched%s",
                             (unsigned long long)gLayerRemote, (unsigned long long)canvas, canvasCls, (unsigned long long)subCount, subList,
                             (unsigned long long)fl, (unsigned long long)wl, kindLabel, (unsigned long long)rootLayer,
                             (pixel || multi) ? "; masksToBounds=0 on field/canvas (1x1 field at 0,0)" : "");
                    ok = YES;
                } else {
                    strlcpy(gCaptureHierarchy, "canvas reparent skipped (root.layer unavailable)", sizeof gCaptureHierarchy);
                }
            } else {
                strlcpy(gCaptureHierarchy, "normal UIView hierarchy (secure field added to window, no layer reparent)", sizeof gCaptureHierarchy);
                ok = YES;
            }
            if (ok) {
                snprintf(gCaptureFieldInfo, sizeof gCaptureFieldInfo,
                         "secureUITextField(mode=%s count=%d frame=%s alpha=%.2f hidden=%d secure=1 textLen=%d inputView=%s firstResponder=%d keyWindow=%d fieldLayer=0x%llx sublayers=%llu[%s])",
                         mode.UTF8String ?: "?", gCaptureFieldCount, gCaptureFieldFrame, (double)gCaptureFieldAlpha,
                         gCaptureFieldHidden ? 1 : 0, gCaptureFieldTextLen, gCaptureFieldInputViewEmpty ? "empty" : "nonempty",
                         gCaptureFieldFirstResponder ? 1 : 0, gCaptureWindowKey ? 1 : 0,
                         (unsigned long long)gFieldLayerRemote, (unsigned long long)subCount, subList);
            }
        }
    } @catch (id e) {
        rl_log(@"[scriptcanvas] capture step: secure UITextField mode %@ failed: %@", mode, e);
        ok = NO;
        if (!gCaptureHierarchy[0]) strlcpy(gCaptureHierarchy, "exception during composition", sizeof gCaptureHierarchy);
    }
    return ok;
}

// Restore the layer hierarchy changed by a field composition. Field layers themselves are removed afterwards by
// sc_capture_remove_fields; here the window/root/canvas layers go back to their original superlayers.
static void sc_capture_hierarchy_restore(void) {
    int kind = gCaptureReparentKind;
    if (!kind) return;
    @try {
        if (kind == 1) {
            uint64_t wl = gWinLayerRemote;
            if (wl) {
                @try { rl_m(wl, "removeFromSuperlayer", 0); } @catch (id e) {}
                if (gOrigWinLayerSuper) { @try { rl_m(gOrigWinLayerSuper, "addSublayer:", 1, wl); } @catch (id e) {} }
            }
        } else if (kind == 2) {
            uint64_t rl = gRootLayerRemote;
            if (rl) {
                if (!gOrigRootLayerSuper && gWin) {
                    RLProxy *wp = rl_as_proxy(gWin.layer);
                    if (wp) gOrigRootLayerSuper = wp.remote;
                }
                @try { rl_m(rl, "removeFromSuperlayer", 0); } @catch (id e) {}
                if (gOrigRootLayerSuper) { @try { rl_m(gOrigRootLayerSuper, "addSublayer:", 1, rl); } @catch (id e) {} }
            }
        } else if (kind == 3 || kind == 4 || kind == 5 || kind == 6) {
            if (gLayerRemote) {
                @try { rl_m(gLayerRemote, "removeFromSuperlayer", 0); } @catch (id e) {}
                uint64_t rootLayer = gOrigCanvasSuperRemote;
                if (!rootLayer && gRoot) {
                    RLProxy *rp = rl_as_proxy(gRoot.layer);
                    if (rp) rootLayer = rp.remote;
                }
                if (rootLayer) { @try { rl_m(rootLayer, "addSublayer:", 1, gLayerRemote); } @catch (id e) {} }
                @try { gLayer.frame = gOrigCanvasFrame; } @catch (id e) {}
            }
        }
        rl_log(@"[scriptcanvas] capture step: hierarchy restored (kind=%d %s)", kind, gCaptureLayerReparentKind);
    } @catch (id e) {
        rl_log(@"[scriptcanvas] capture step: hierarchy restore exception: %@", e);
    }
}

static void sc_capture_remove_fields(void) {
    NSArray *fields = gSecureFields ? [gSecureFields copy] : nil;
    for (id obj in fields) {
        UITextField *f = (UITextField *)obj;
        @try { [f resignFirstResponder]; } @catch (id e) {}
        @try {
            RLProxy *fp = rl_as_proxy(f.layer);
            uint64_t fl = fp ? fp.remote : 0;
            if (fl) { @try { rl_m(fl, "removeFromSuperlayer", 0); } @catch (id e2) {} }
        } @catch (id e) {}
        @try { [f removeFromSuperview]; } @catch (id e) {}
    }
    if (gSecureField && (!fields || fields.count == 0)) {
        @try { [gSecureField resignFirstResponder]; } @catch (id e) {}
        @try { [gSecureField removeFromSuperview]; } @catch (id e) {}
    }
    gSecureFields = nil;
    gSecureField = nil;
    gCanvasHostView = nil;
    gCaptureFieldCount = 0;
}

static void sc_capture_restore_key_window(void) {
    if (!gCaptureMadeKey) { gPrevKeyWindow = nil; return; }
    @try {
        id prev = gPrevKeyWindow;
        if (prev && [prev respondsToSelector:@selector(makeKeyWindow)]) {
            @try { [prev makeKeyWindow]; } @catch (id e) {}
        } else if (gWin && [gWin respondsToSelector:@selector(resignKeyWindow)]) {
            @try { [gWin resignKeyWindow]; } @catch (id e) {}
        }
    } @catch (id e2) {}
    gPrevKeyWindow = nil;
    gCaptureMadeKey = NO;
}

// Post-restore verification logged as "capture step: restore(...)" and reported in status().captureRestore. It checks
// the layer hierarchy is back (window.layer in its original superlayer, root.layer/canvas.layer back under the
// window/root layers), masks/filters are cleared and no secure fields remain.
static void sc_capture_verify_restore(void) {
    if (!gWin || !gRoot) { strlcpy(gCaptureRestoreInfo, "restore check skipped (no window)", sizeof gCaptureRestoreInfo); return; }
    @try {
        RLProxy *wlp = rl_as_proxy(gWin.layer), *rlp = rl_as_proxy(gRoot.layer);
        uint64_t wl = wlp ? wlp.remote : 0, rl = rlp ? rlp.remote : 0;
        uint64_t wsuper = wl ? rl_m(wl, "superlayer", 0) : 0;
        uint64_t rsuper = rl ? rl_m(rl, "superlayer", 0) : 0;
        uint64_t lsuper = gLayerRemote ? rl_m(gLayerRemote, "superlayer", 0) : 0;
        uint64_t wmask = wl ? rl_m(wl, "mask", 0) : 0;
        uint64_t rmask = rl ? rl_m(rl, "mask", 0) : 0;
        uint64_t lfilters = gLayerRemote ? rl_m(gLayerRemote, "filters", 0) : 0;
        BOOL winSuperOk = gOrigWinLayerSuper ? (wsuper == gOrigWinLayerSuper) : YES;
        BOOL rootSuperOk = (rsuper == wl);
        BOOL canvasSuperOk = gLayerRemote ? (lsuper == rl) : YES;
        BOOL maskOk = (wmask == 0) && (rmask == 0);
        BOOL filtersOk = (lfilters == 0);
        int fieldsLeft = gSecureFields ? (int)gSecureFields.count : 0;
        BOOL keyWin = NO;
        @try { keyWin = [gWin isKeyWindow] ? YES : NO; } @catch (id e) {}
        BOOL ok = winSuperOk && rootSuperOk && canvasSuperOk && maskOk && filtersOk && fieldsLeft == 0 && gSecureField == nil;
        snprintf(gCaptureRestoreInfo, sizeof gCaptureRestoreInfo,
                 "restore: ok=%d windowLayerSuper=0x%llx(orig=0x%llx) rootLayerSuper=0x%llx(windowLayer=0x%llx) canvasLayerSuper=0x%llx(rootLayer=0x%llx) windowMask=0x%llx rootMask=0x%llx filters=0x%llx fieldsLeft=%d keyWindow=%d",
                 ok ? 1 : 0, (unsigned long long)wsuper, (unsigned long long)gOrigWinLayerSuper,
                 (unsigned long long)rsuper, (unsigned long long)wl, (unsigned long long)lsuper, (unsigned long long)rl,
                 (unsigned long long)wmask, (unsigned long long)rmask, (unsigned long long)lfilters, fieldsLeft, keyWin ? 1 : 0);
        rl_log(@"[scriptcanvas] capture step: %s", gCaptureRestoreInfo);
    } @catch (id e) {
        strlcpy(gCaptureRestoreInfo, "restore verify exception", sizeof gCaptureRestoreInfo);
        rl_log(@"[scriptcanvas] capture step: restore verify exception: %@", e);
    }
}

static void sc_capture_clear_apply_diag(void) {
    gCaptureMethod[0] = 0; gCaptureHierarchy[0] = 0; gCaptureFieldInfo[0] = 0; gCaptureFieldMode[0] = 0;
    gCaptureMaskInfo[0] = 0; gCaptureFilterInfo[0] = 0; gCaptureLayerReparentKind[0] = 0; gCaptureFieldFrame[0] = 0;
    gCaptureWinSetter[0] = 0; gCaptureLayerSetter[0] = 0;
    gCaptureFieldFirstResponder = NO; gCaptureWindowKey = NO; gCaptureFieldAlpha = 0; gCaptureFieldHidden = YES;
    gCaptureFieldCount = 0; gCaptureFieldTextLen = 0; gCaptureFieldInputViewEmpty = NO;
    gCaptureUsedFilters = NO; gCaptureUsedMask = NO; gCaptureUsedField = NO;
    gCaptureUsedWindowSetter = NO; gCaptureUsedLayerSetter = NO;
    gCaptureReparentKind = 0;
}

static void sc_capture_protection_undo(void) {
    BOOL hadState = (gCaptureReparentKind != 0) || gCaptureUsedMask || gCaptureUsedFilters || gCaptureWinSetter[0] || gCaptureLayerSetter[0] ||
                    gCaptureMadeKey || gCaptureFieldCount > 0 || (gSecureFields && gSecureFields.count > 0) || gSecureField != nil;
    RLProxy *wp = rl_as_proxy(gWin), *lp = rl_as_proxy(gLayer);
    uint64_t w = wp ? wp.remote : 0, l = lp ? lp.remote : 0;
    if (gCaptureWinSetter[0] && w) {
        @try { rl_m(w, gCaptureWinSetter, 1, 0ull); } @catch (id e) {}
    }
    if (gCaptureLayerSetter[0] && l) {
        @try { rl_m(l, gCaptureLayerSetter, 1, 0ull); } @catch (id e) {}
    }
    if (gCaptureUsedMask && gMaskTargetRemote) {
        @try { rl_m(gMaskTargetRemote, "setMask:", 1, gMaskOrigRemote); } @catch (id e) {}
    }
    sc_capture_hierarchy_restore();
    if (gCaptureUsedFilters && gLayer) {
        @try { gLayer.filters = nil; } @catch (id e) {}
    }
    sc_capture_remove_fields();
    sc_capture_restore_key_window();
    gCaptureWinSetter[0] = 0; gCaptureLayerSetter[0] = 0;
    gCaptureUsedFilters = NO; gCaptureUsedMask = NO; gCaptureUsedField = NO;
    gCaptureUsedWindowSetter = NO; gCaptureUsedLayerSetter = NO;
    gCaptureProtectedActive = NO;
    gCaptureMethod[0] = 0;
    gCaptureFieldAlpha = 0; gCaptureFieldFirstResponder = NO; gCaptureWindowKey = NO; gCaptureFieldHidden = YES;
    gCaptureFieldCount = 0; gCaptureFieldFrame[0] = 0; gCaptureFieldTextLen = 0; gCaptureFieldInputViewEmpty = NO;
    gCaptureFieldInfo[0] = 0; gCaptureFieldMode[0] = 0; gCaptureHierarchy[0] = 0;
    gCaptureMaskInfo[0] = 0; gCaptureFilterInfo[0] = 0; gCaptureLayerReparentKind[0] = 0;
    if (hadState) {
        sc_capture_verify_restore();
        rl_log(@"[scriptcanvas] capture protection undo: composition removed, normal rendering restored");
    }
    gOrigWinLayerSuper = 0; gOrigRootLayerSuper = 0; gOrigCanvasSuperRemote = 0; gCanvasReparentRemote = 0;
    gWinLayerRemote = 0; gRootLayerRemote = 0; gFieldLayerRemote = 0; gMaskTargetRemote = 0; gMaskOrigRemote = 0;
    gCaptureReparentKind = 0;
    gOrigCanvasFrame = CGRectZero;
}

static NSString *sc_capture_method_norm(void) {
    NSString *m = gCaptureMethodHint ?: @"auto";
    NSString *l = [[m lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([l isEqualToString:@"normal"] || [l isEqualToString:@"none"] || [l isEqualToString:@"auto"] || [l isEqualToString:@"自動"] || !l.length) return @"auto";
    if ([l isEqualToString:@"textfield_fr"] || [l isEqualToString:@"textfieldfr"] || [l isEqualToString:@"securetextfield_fr"]) return @"textfield_fr";
    if ([l isEqualToString:@"textfield_key"] || [l isEqualToString:@"textfieldkey"] || [l isEqualToString:@"key"]) return @"textfield_key";
    if ([l isEqualToString:@"textfield_reparent"] || [l isEqualToString:@"textfieldreparent"] || [l isEqualToString:@"securetextfield_reparent"]) return @"textfield_reparent";
    if ([l isEqualToString:@"textfield_root_reparent"] || [l isEqualToString:@"root_reparent"] || [l isEqualToString:@"textfieldrootreparent"]) return @"textfield_root_reparent";
    if ([l isEqualToString:@"textfield_sublayer"] || [l isEqualToString:@"sublayer"] || [l isEqualToString:@"textfieldsublayer"]) return @"textfield_sublayer";
    if ([l isEqualToString:@"textfield_subview"] || [l isEqualToString:@"subview"] || [l isEqualToString:@"textfieldsubview"]) return @"textfield_subview";
    if ([l isEqualToString:@"textfield_pixel"] || [l isEqualToString:@"pixel"] || [l isEqualToString:@"textfieldpixel"]) return @"textfield_pixel";
    if ([l isEqualToString:@"textfield_behind"] || [l isEqualToString:@"behind"] || [l isEqualToString:@"textfieldbehind"]) return @"textfield_behind";
    if ([l isEqualToString:@"textfield_multi"] || [l isEqualToString:@"multi"] || [l isEqualToString:@"textfieldmulti"]) return @"textfield_multi";
    if ([l isEqualToString:@"window_mask"] || [l isEqualToString:@"mask"] || [l isEqualToString:@"windowmask"]) return @"window_mask";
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
        sc_capture_clear_apply_diag();
        strlcpy(gCaptureMethod, "off (normal rendering)", sizeof gCaptureMethod);
        gCaptureNote = @"normal rendering (capture protection off)";
        rl_log(@"[scriptcanvas] capture protection off: normal rendering");
        return YES;
    }
    if (!gNativeReady || !gWin || !gRoot) return NO;
    NSString *hint = sc_capture_method_norm();
    if ([hint isEqualToString:@"auto"]) {
        // Safe default: never risk hiding the physical display automatically. Experimental variants must be chosen
        // explicitly via captureProtectionMethod.
        sc_capture_protection_undo();
        sc_capture_clear_apply_diag();
        strlcpy(gCaptureMethod, "none (auto fallback: normal rendering; choose experimental captureProtectionMethod)", sizeof gCaptureMethod);
        gCaptureNote = @"auto = safe normal rendering only; select an experimental captureProtectionMethod to test";
        rl_log(@"[scriptcanvas] capture protection requested with method=auto -> normal rendering fallback (experimental methods: textfield|textfield_fr|textfield_key|textfield_reparent|textfield_root_reparent|textfield_sublayer|textfield_subview|textfield_pixel|textfield_behind|textfield_multi|window_mask|filters|all)");
        return NO;
    }
    sc_probe_capture_candidates();
    sc_capture_clear_apply_diag();
    RLProxy *wp = rl_as_proxy(gWin), *lp = rl_as_proxy(gLayer);
    uint64_t w = wp ? wp.remote : 0, l = lp ? lp.remote : 0;
    int nb = (int)(sizeof(kCapBoolSetters) / sizeof(kCapBoolSetters[0]));
    BOOL applied = NO, verified = NO;
    BOOL doWindow = [hint isEqualToString:@"window"] || [hint isEqualToString:@"all"];
    BOOL doLayer = [hint isEqualToString:@"layersecure"] || [hint isEqualToString:@"all"];
    BOOL doField = [hint hasPrefix:@"textfield"] || [hint isEqualToString:@"window_mask"] || [hint isEqualToString:@"all"];
    BOOL doFilters = [hint isEqualToString:@"filters"] || [hint isEqualToString:@"all"];
    if (doWindow && sc_find_bool_setter(w, kCapBoolSetters, nb, gCaptureWinSetter, sizeof gCaptureWinSetter)) {
        @try { rl_m(w, gCaptureWinSetter, 1, 1ull); applied = YES; gCaptureUsedWindowSetter = YES; } @catch (id e) { gCaptureWinSetter[0] = 0; }
        @try {
            if (rl_m(w, "respondsToSelector:", 1, rl_sel("isSecure")) & 1) verified = (rl_m(w, "isSecure", 0) & 1) != 0;
            else if (rl_m(w, "respondsToSelector:", 1, rl_sel("_isSecure")) & 1) verified = (rl_m(w, "_isSecure", 0) & 1) != 0;
        } @catch (id e) {}
        if (gCaptureWinSetter[0]) {
            char step[128]; snprintf(step, sizeof step, "UIWindow.%s(verified=%d,auxiliary)", gCaptureWinSetter, verified ? 1 : 0);
            sc_append_capture_method(step);
            rl_log(@"[scriptcanvas] capture step: %s", step);
        }
    }
    if (doLayer && sc_find_bool_setter(l, kCapBoolSetters, nb, gCaptureLayerSetter, sizeof gCaptureLayerSetter)) {
        @try { rl_m(l, gCaptureLayerSetter, 1, 1ull); applied = YES; gCaptureUsedLayerSetter = YES; } @catch (id e) { gCaptureLayerSetter[0] = 0; }
        if (gCaptureLayerSetter[0]) {
            char step[128]; snprintf(step, sizeof step, "CALayer.%s(auxiliary)", gCaptureLayerSetter);
            sc_append_capture_method(step);
            rl_log(@"[scriptcanvas] capture step: %s", step);
        }
    }
    if (doField) {
        NSString *fieldMode = [hint isEqualToString:@"all"] ? @"textfield_reparent" : hint;
        BOOL fieldOk = NO;
        @try { fieldOk = sc_apply_secure_field_method(fieldMode); } @catch (id e) {
            rl_log(@"[scriptcanvas] capture step: secure field mode %@ failed: %@", fieldMode, e);
            fieldOk = NO;
        }
        if (!fieldOk || gCaptureFieldCount <= 0) {
            rl_log(@"[scriptcanvas] capture step: secure field mode %@ could not be configured; falling back to normal rendering", fieldMode);
            sc_capture_protection_undo();
            sc_capture_clear_apply_diag();
            strlcpy(gCaptureMethod, "none (fallback: normal rendering)", sizeof gCaptureMethod);
            gCaptureProtectedActive = NO;
            gCaptureNote = @"secure field composition failed; normal rendering restored";
            return NO;
        }
        applied = YES;
        sc_append_capture_method(gCaptureFieldInfo[0] ? gCaptureFieldInfo : "secureUITextField");
        if (gCaptureHierarchy[0]) sc_append_capture_method(gCaptureHierarchy);
        if (gCaptureMaskInfo[0]) sc_append_capture_method(gCaptureMaskInfo);
        rl_log(@"[scriptcanvas] capture step: %s", gCaptureFieldInfo[0] ? gCaptureFieldInfo : "secureUITextField");
        if (gCaptureHierarchy[0]) rl_log(@"[scriptcanvas] capture step: %s", gCaptureHierarchy);
    }
    if (doFilters && gLayer) {
        @try {
            gLayer.filters = @[@"secure"];
            gCaptureUsedFilters = YES;
            applied = YES;
            snprintf(gCaptureFilterInfo, sizeof gCaptureFilterInfo, "CALayer.filters=[@\"secure\"] (auxiliary; CAFilter class available=%d)", (NSClassFromString(@"CAFilter") != nil) ? 1 : 0);
            sc_append_capture_method(gCaptureFilterInfo);
            rl_log(@"[scriptcanvas] capture step: %s", gCaptureFilterInfo);
        } @catch (id e) {
            rl_log(@"[scriptcanvas] capture step: CALayer.filters=[secure] failed: %@", e);
        }
    }
    if (applied) {
        gCaptureProtectedActive = YES;
        gCaptureNote = @"composition configured (not proof of screenshot/recording exclusion); verify on device: iPad recording + screenshot + physical display";
    } else {
        strlcpy(gCaptureMethod, "none (fallback: normal rendering)", sizeof gCaptureMethod);
        gCaptureProtectedActive = NO;
        gCaptureNote = @"no experimental composition could be applied; normal rendering kept";
    }
    rl_log(@"[scriptcanvas] capture protection %s: active=%d method=%s hint=%s verified=%d firstResponder=%d keyWindow=%d fieldCount=%d fieldAlpha=%.2f hierarchy=%@ mask=%@ candidates=%@",
          gCaptureProtectedActive ? "applied" : "fallback-normal", gCaptureProtectedActive ? 1 : 0,
          gCaptureMethod, hint.UTF8String, verified ? 1 : 0, gCaptureFieldFirstResponder ? 1 : 0, gCaptureWindowKey ? 1 : 0,
          gCaptureFieldCount, (double)gCaptureFieldAlpha,
          gCaptureHierarchy[0] ? [NSString stringWithUTF8String:gCaptureHierarchy] : @"-",
          gCaptureMaskInfo[0] ? [NSString stringWithUTF8String:gCaptureMaskInfo] : @"-",
          gCaptureProbeSummary ?: @"-");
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
        if (gSlotProvider[i]) { @try { rl_c("CGDataProviderRelease", 1, gSlotProvider[i]); } @catch (id e) {} gSlotProvider[i] = 0; }
    }
    gSlotProvidersReady = NO;
    gPresentModeEffective = 0;
    gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDisplayLinkProbe = NO; gDriverReason[0] = 0;
    gLinkTicksSinceCreate = 0; gLastLinkTickTime = 0; gLinkCreatedAt = 0; gSilentRecreates = 0; gDriverRunloop[0] = 0;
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
        // fixes18 per-frame zero-copy present: keep one CGDataProvider per slot pointing at the shared-memory mapping
        // in SpringBoard, but create a NEW remote CGImage from that provider on every frame (CGImageCreate →
        // setContents: → CGImageRelease). A persistent per-slot CGImage set again and again stayed cached in CA and
        // showed stale frames; a fresh CGImage object per frame forces the update without copying pixels.
        for (int i = 0; i < SC_SLOTS; i++) gSlotProvider[i] = 0;
        gSlotProvidersReady = YES;
        for (int i = 0; i < SC_SLOTS; i++) {
            uint64_t baseT = gShmRemoteBase + (uint64_t)i * (uint64_t)gSlotSize;
            gSlotProvider[i] = rl_c("CGDataProviderCreateWithData", 4, 0ull, baseT, (uint64_t)gSlotSize, 0ull);
            if (!gSlotProvider[i]) { gSlotProvidersReady = NO; break; }
        }
        if (!gSlotProvidersReady) {
            rl_log(@"[scriptcanvas] zero-copy providers unavailable; using legacy per-frame bitmap copy");
        } else {
            rl_log(@"[scriptcanvas] per-frame zero-copy CGImage ready: slots=%d provider=CGDataProviderCreateWithData (CGImageCreate+setContents+CGImageRelease every frame)", SC_SLOTS);
        }
        gPresentModeEffective = (gSlotProvidersReady && gPresentModeRequested != 2) ? 1 : 2;
        gPresentFallbackCount = 0;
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
        gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gUseTimerDriver = NO; gDisplayLinkProbe = NO;
        gLastDisplayLinkTry = 0; gLastRecoverAt = 0;
        gLastLinkTickTime = 0; gLinkCreatedAt = 0; gLinkTicksSinceCreate = 0; gSilentRecreates = 0;
        gDriverFallbackCount = 0; gProbeCreates = 0; gDriverRunloop[0] = 0;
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
              gPresentModeEffective == 1 ? @"zeroCopyNewImage(3 remote calls/frame)" : @"legacyCGBitmapCopy(5 remote calls/frame)",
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
void script_canvas_set_present_mode(NSString *mode) {
    int m = sc_present_mode_parse(mode);
    if (m == gPresentModeRequested) return;
    gPresentModeRequested = m;
    if (m == 2) gPresentModeEffective = 2;
    else if (gSlotProvidersReady) gPresentModeEffective = 1;
    else gPresentModeEffective = 2;
    rl_log(@"[scriptcanvas] presentMode=%@ (effective=%@)",
          [NSString stringWithUTF8String:sc_present_mode_name(m)],
          [NSString stringWithUTF8String:sc_present_mode_name(gPresentModeEffective)]);
}
NSString *script_canvas_present_mode(void) {
    return [NSString stringWithUTF8String:sc_present_mode_name(gPresentModeRequested)];
}
void script_canvas_set_renderer_mode(NSString *mode) {
    int m = sc_renderer_mode_parse(mode);
    if (m == gRendererMode) return;
    BOOL wasShown = gShown;
    if (wasShown) script_canvas_hide();
    if (gRendererMode == 0) sc_teardown_webview();
    sc_teardown_native();
    gRendererMode = m;
    rl_log(@"[scriptcanvas] rendererMode=%@ (webview canvas is the default; native is experimental)", [NSString stringWithUTF8String:sc_renderer_mode_name(m)]);
    if (wasShown) {
        NSString *err = nil;
        script_canvas_show(&err);
    }
}
NSString *script_canvas_renderer_mode(void) {
    return [NSString stringWithUTF8String:sc_renderer_mode_name(gRendererMode)];
}
NSString *script_canvas_owner(void) { return gOwner ?: @""; }

BOOL script_canvas_show(NSString **error) {
    if (error) *error = nil;
    if (g_rl_ready == 0 || g_inj_ready == 0) {
        if (error) *error = @"not injected: tap Inject on the Log tab first";
        return NO;
    }
    if (!sc_ensure_window()) { if (error) *error = gLastError ?: @"overlay window could not be created"; return NO; }
    if (gRendererMode == 0) {
        BOOL wasShown = gShown;
        if (!gWebView) {
            NSString *why = nil;
            if (!sc_setup_webview(&why)) {
                if (error) *error = why ?: @"canvas setup failed";
                gShown = NO;
                @try { gWin.hidden = YES; } @catch (id e) {}
                return NO;
            }
        }
        gWin.hidden = NO;
        gShown = YES;
        if (!wasShown) sc_canvas_reset_scene_state();
        sc_refresh_capture_state(NO);
        @try { gWebView.hidden = (gHiddenForRecording ? YES : NO); } @catch (id e) {}
        return YES;
    }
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
    if (gRendererMode == 0) {
        sc_canvas_reset_scene_state();
        return;
    }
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
    sc_teardown_webview();
    gRecordMode = @"見せる";
    gCaptureProtection = @"通常（スクショ・録画に映る）";
    gCaptureProtectedActive = NO; gCaptureProbeDone = NO; gCaptureProbeSummary = nil; gCaptureMethod[0] = 0; gCaptureMethodHint = nil;
    gCaptureFieldFirstResponder = NO; gCaptureFieldAlpha = 0; gCaptureFieldMode[0] = 0; gCaptureFieldInfo[0] = 0; gCaptureHierarchy[0] = 0;
    gCaptureFieldHidden = YES; gCaptureWindowKey = NO; gCaptureFieldCount = 0; gCaptureFieldFrame[0] = 0; gCaptureFieldTextLen = 0; gCaptureFieldInputViewEmpty = NO;
    gCaptureMaskInfo[0] = 0; gCaptureFilterInfo[0] = 0; gCaptureRestoreInfo[0] = 0; gCaptureLayerReparentKind[0] = 0;
    gCaptureWinSetter[0] = 0; gCaptureLayerSetter[0] = 0; gCaptureNote = nil;
    gCaptureUsedFilters = NO; gCaptureUsedMask = NO; gCaptureUsedField = NO; gCaptureUsedWindowSetter = NO; gCaptureUsedLayerSetter = NO; gCaptureMadeKey = NO;
    gCaptureReparentKind = 0; gSecureField = nil; gSecureFields = nil; gCanvasHostView = nil; gPrevKeyWindow = nil;
    gOrigWinLayerSuper = 0; gOrigRootLayerSuper = 0; gOrigCanvasSuperRemote = 0; gCanvasReparentRemote = 0;
    gWinLayerRemote = 0; gRootLayerRemote = 0; gFieldLayerRemote = 0; gMaskTargetRemote = 0; gMaskOrigRemote = 0;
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
    if (gRendererMode == 0) return sc_webview_draw_json(json, error);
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
    if (gRendererMode == 0) {
        if (gWebView) {
            @try {
                [gWebView loadHTMLString:(gCustomHTML.length ? gCustomHTML : script_canvas_html()) baseURL:nil];
                pthread_mutex_lock(&gSceneLock);
                gWebViewGen++;
                sc_scene_reset_locked();
                pthread_mutex_unlock(&gSceneLock);
                gTitleSeen = NO; gTitleReady = NO; gTitleLast = nil; gLastTitleChange = 0;
                gTargetFps = 0; gDrawFps = 0; gFps = 0; gDrawMs = 0; gOpsCount = 0; gRenderRot = 0;
            } @catch (id e) {
                if (error) *error = [NSString stringWithFormat:@"loadHTMLString: %@", e];
                return NO;
            }
        }
        return YES;
    }
    if (gCustomHTML.length) {
        static int logged;
        if (!logged) { logged = 1; rl_log(@"[scriptcanvas] loadHTML: custom HTML is ignored by the native CoreGraphics renderer (API kept for compatibility)"); }
    }
    return YES;
}

BOOL script_canvas_eval(NSString *js, NSString **error) {
    if (error) *error = nil;
    if (gRendererMode == 0) {
        if (!gShown || !gWebView) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
        if (![js isKindOfClass:NSString.class] || !js.length) return YES;
        if (js.length > 512 * 1024) { if (error) *error = @"script too large"; return NO; }
        // fixes19 latency: KnivesESP sends scene frames directly with overlay.eval('window.__frame(<scene>);')
        // (completionHandler:nil, no draw_json 60 Hz send slot) so the newest scene reaches the WebView every read
        // tick. Track these as scene pushes/sends for the same diagnostics (pushes/sends/sceneSeq/last_scene_age_ms/
        // send_ewma_ms) while keeping overlay.draw()'s latest-scene coalescing pipeline as the fallback.
        BOOL sceneFrame = [js hasPrefix:@"window.__frame("];
        double t0 = CACurrentMediaTime();
        @try { [gWebView evaluateJavaScript:js completionHandler:nil]; }
        @catch (id e) { if (error) *error = [NSString stringWithFormat:@"evaluateJavaScript: %@", e]; return NO; }
        if (sceneFrame) {
            double now = CACurrentMediaTime();
            double send = (now - t0) * 1000.0;
            if (!(send >= 0.0) || send > 60000.0) send = 0.0;
            pthread_mutex_lock(&gSceneLock);
            if (gLatestSceneJSON != nil) gCoalesced++;
            gLatestSceneJSON = nil;
            if (gFlushScheduled) { gFlushScheduled = NO; gFlushSerial++; }
            gPushes++; gSceneSeq++; gSentSeq = gSceneSeq; gSceneSends++; gEvalSceneSends++;
            gSceneLastAt = now; gLastSendAt = now; gLastSendDispatchAt = now; gLastBytes = (long)js.length;
            gLastSendMs = send;
            gSendEwmaMs = gSendEwmaMs > 0 ? gSendEwmaMs * 0.8 + send * 0.2 : send;
            gBackpressured = gSendEwmaMs > SC_MAX_EWMA_MS;
            pthread_mutex_unlock(&gSceneLock);
        }
        return YES;
    }
    if (!gShown || !gNativeReady) { if (error) *error = @"overlay is not shown (call overlay.show first)"; return NO; }
    if (![js isKindOfClass:NSString.class] || !js.length) return YES;
    if (js.length > 512 * 1024) { if (error) *error = @"script too large"; return NO; }
    if (gEvalIgnores++ == 0) rl_log(@"[scriptcanvas] eval: JavaScript evaluation is a no-op in the native renderer (API kept for compatibility)");
    return YES;
}

NSString *script_canvas_title(void) {
    if (gRendererMode == 0) {
        if (!gWebView) return @"";
        NSString *t = nil;
        @try { t = gWebView.title; } @catch (id e) { t = nil; }
        return [t isKindOfClass:NSString.class] ? (t ?: @"") : @"";
    }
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
        @"renderer": gRendererMode == 0 ? @"webview" : @"native",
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
            @"webviewId": gRendererMode == 0 ? [NSString stringWithFormat:@"0x%llx", (unsigned long long)gWebViewRemote] : @"0x0",
            @"layerId": gRendererMode == 0 ? @"0x0" : [NSString stringWithFormat:@"0x%llx", (unsigned long long)gLayerRemote],
            @"renderer": gRendererMode == 0 ? @"webview" : @"native",
            @"width": @((double)gBounds.size.width),
            @"height": @((double)gBounds.size.height),
        };
    } @catch (id e) { return @{}; }
}

static NSDictionary *sc_webview_status(void) {
    sc_webview_poll_title();
    double now = CACurrentMediaTime();
    if (gScreenRemote && now - gLastCapturePoll >= 0.5) {
        gLastCapturePoll = now;
        sc_refresh_capture_state(NO);
    } else if (gHiddenForRecording && !sc_record_mode_hides()) {
        sc_refresh_capture_state(NO);
    }
    int rot = sc_detect_rotation(now);
    double w = 0, h = 0;
    sc_window_size(&w, &h);
    int lw = (rot == 90 || rot == 270) ? (int)h : (int)w;
    int lh = (rot == 90 || rot == 270) ? (int)w : (int)h;
    BOOL pending = NO, flushScheduled = NO;
    double sceneAge = -1, lastSendMs = 0, lastSendAt = 0, rtt = 0, ewma = 0, lastDropAt = 0, loopHz = 0;
    long lastBytes = 0;
    unsigned long pushes = 0, dropped = 0, sends = 0, evalSends = 0, coalesced = 0, seq = 0, sentSeq = 0, timeouts = 0, delayed = 0, probe = 0, bdrops = 0;
    BOOL backpressured = NO, titleSeen = gTitleSeen, titleReady = gTitleReady;
    NSString *dropReason = nil, *title = gTitleLast ?: @"";
    double titleChange = gLastTitleChange;
    pthread_mutex_lock(&gSceneLock);
    pushes = gPushes; dropped = gDropped; sends = gSceneSends; evalSends = gEvalSceneSends; coalesced = gCoalesced; seq = gSceneSeq; sentSeq = gSentSeq;
    timeouts = gSendTimeouts; delayed = gSceneDelayed; probe = gProbeSends; bdrops = gBackpressureDrops;
    pending = (gLatestSceneJSON != nil); flushScheduled = gFlushScheduled;
    sceneAge = gSceneLastAt > 0 ? (now - gSceneLastAt) * 1000.0 : -1;
    lastSendMs = gLastSendMs; lastSendAt = gLastSendAt; rtt = gSendRttMs; ewma = gSendEwmaMs;
    lastDropAt = gLastDropAt; dropReason = gLastDropReason; lastBytes = gLastBytes; backpressured = gBackpressured;
    loopHz = gSceneLoopHz;
    pthread_mutex_unlock(&gSceneLock);
    NSString *recordModeSnap = sc_record_mode_name();
    NSString *capModeSnap = script_canvas_capture_protection();
    BOOL protectionRequested = ![capModeSnap isEqualToString:@"通常（スクショ・録画に映る）"];
    NSString *capMethod = protectionRequested
        ? @"none (auto fallback: normal rendering; webview canvas keeps normal rendering; capture matrix is native-only)"
        : @"none (normal rendering)";
    NSString *capNote = protectionRequested
        ? @"webview canvas: captureProtection experimental matrix is available only in the experimental native renderer; normal rendering kept"
        : @"normal rendering (capture protection off)";
    NSString *capHint = script_canvas_capture_protection_method();
    double dpr = gDpr > 0 ? gDpr : 0;
    double fps = gFps, dfps = gDrawFps, target = gTargetFps, drawMs = gDrawMs;
    int ops = gOpsCount, rrot = gRenderRot;
    return @{
        @"shown": @(gShown ? YES : NO),
        @"ready": @(titleReady ? YES : NO),
        @"titleSeen": @(titleSeen ? YES : NO),
        @"mode": @"webview",
        @"renderer": @"webview",
        @"rendererMode": @"webview",
        @"driver": @"rAF",
        @"driverReason": @"WKWebView canvas requestAnimationFrame (60 fps cap; latest-scene coalesce)",
        @"displayLinkValid": @NO, @"displayLinkPaused": @NO,
        @"displayLinkCreates": @0, @"displayLinkRecreates": @0, @"displayLinkFailures": @0,
        @"displayLinkTicks": @0, @"displayLinkProbe": @NO, @"displayLinkSilentRecreates": @0,
        @"lastLinkTickAgeMs": @(-1), @"driverFallbackCount": @0,
        @"driverRunloop": @"WKWebView/WebContent requestAnimationFrame",
        @"fallbackTimer": @NO, @"fallbackHz": @((double)SC_CANVAS_MAX_FPS),
        @"lastTickAgeMs": @(-1),
        @"lastDrawAgeMs": titleChange > 0 ? @((now - titleChange) * 1000.0) : @(-1),
        @"htmlMode": gCustomHTML.length ? @"custom" : @"default",
        @"htmlIgnored": @NO,
        @"recording": @(gCaptured ? YES : NO),
        @"recordMode": recordModeSnap,
        @"hiddenForRecording": @(gHiddenForRecording ? YES : NO),
        @"visible": @((gShown && !gHiddenForRecording) ? YES : NO),
        @"recordMethod": @"UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+view.hidden",
        @"captureObserver": @(gCaptureObserverRegistered ? YES : NO),
        @"captureProtection": capModeSnap,
        @"captureProtected": @NO,
        @"captureConfigured": @NO,
        @"captureVerified": @NO,
        @"captureSupported": @NO,
        @"captureDisabled": @YES,
        @"captureMethod": capMethod,
        @"captureMethodHint": capHint,
        @"captureProtectionMethod": capHint,
        @"captureCandidates": @"none (webview canvas: no probing)",
        @"captureProbeDone": @NO,
        @"captureFirstResponder": @NO, @"captureWindowKey": @NO,
        @"captureFieldAlpha": @0, @"captureFieldHidden": @YES,
        @"captureFieldFrame": @"", @"captureFieldCount": @0, @"captureFieldTextLen": @0,
        @"captureFieldInputViewEmpty": @NO, @"captureFieldMode": @"", @"captureFieldInfo": @"",
        @"captureHierarchy": @"", @"captureLayerReparentKind": @"none",
        @"captureWindowLayerReparented": @NO, @"captureRootLayerReparented": @NO,
        @"captureCanvasReparented": @NO, @"captureReparented": @NO,
        @"captureMask": @"", @"captureMaskApplied": @NO, @"captureFilters": @"",
        @"captureWindowSetter": @"", @"captureLayerSetter": @"", @"captureRestore": @"",
        @"captureNote": capNote, @"captureTextField": @NO,
        @"owner": gOwner ?: @"",
        @"title": title,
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
        @"rendererScale": @(dpr),
        @"renderScale": @(dpr),
        @"pixelWidth": @((double)(gBufW > 0 ? gBufW : (int)lround(gViewW * dpr))),
        @"pixelHeight": @((double)(gBufH > 0 ? gBufH : (int)lround(gViewH * dpr))),
        @"engine": @"latest-scene-coalesce",
        @"sendEngine": @"latest-60hz-nil-completion",
        @"sendMinIntervalMs": @(SC_CANVAS_SEND_MIN_MS),
        @"pushing": @(pending ? YES : NO),
        @"inFlight": @NO,
        @"scheduled": @(flushScheduled ? YES : NO),
        @"delayedSends": @(delayed),
        @"pending": @(pending ? YES : NO),
        @"pushes": @(pushes),
        @"sends": @(sends),
        @"evalSceneSends": @(evalSends),
        @"coalesced": @(coalesced),
        @"sceneSeq": @(seq),
        @"sentSeq": @(sentSeq),
        @"send_timeouts": @(timeouts),
        @"dropped": @(dropped),
        @"send_ewma_ms": @(ewma),
        @"last_send_ms": @(lastSendMs),
        @"last_send_age_ms": lastSendAt > 0 ? @((now - lastSendAt) * 1000.0) : @(-1),
        @"send_rtt_ms": @(rtt),
        @"last_scene_age_ms": @(sceneAge),
        @"last_drop_age_ms": lastDropAt > 0 ? @((now - lastDropAt) * 1000.0) : @(-1),
        @"last_drop_reason": dropReason ?: @"",
        @"backpressured": @(backpressured ? YES : NO),
        @"probe_sends": @(probe),
        @"backpressure_drops": @(bdrops),
        @"max_ewma_ms": @(SC_MAX_EWMA_MS),
        @"probe_interval_ms": @(SC_PROBE_INTERVAL_S * 1000.0),
        @"last_scene_bytes": @(lastBytes),
        @"loopHz": @(loopHz),
        @"title_age_ms": titleChange > 0 ? @((now - titleChange) * 1000.0) : @(-1),
        @"lastError": gLastError ?: @"",
        @"viewport": @{
            @"innerWidth": @(gViewW), @"innerHeight": @(gViewH), @"dpr": @(gDpr),
            @"visualViewportOffsetTop": @(gOffTop), @"visualViewportOffsetLeft": @(gOffLeft),
            @"visualViewportHeight": @(gVH),
        },
        @"orientation": @{
            @"rotation": @(rot), @"source": sc_rotation_source(),
            @"deviceOrientation": @(gDevOrientRaw), @"statusBarOrientation": @(gStatusBarOrientRaw),
            @"sceneOrientation": @(gSceneOrientRaw), @"activeInterfaceOrientation": @(gActiveOrientRaw),
            @"fbsOrientation": @(gFbsOrientRaw), @"windowWidth": @(w), @"windowHeight": @(h),
            @"logicalWidth": @(lw), @"logicalHeight": @(lh),
        },
        @"window": sc_window_dict(),
    };
}

NSDictionary *script_canvas_status(void) {
    if (gRendererMode == 0) return sc_webview_status();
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
    BOOL slotProvidersSnap = gSlotProvidersReady;
    int presentReqSnap = gPresentModeRequested, presentEffSnap = gPresentModeEffective;
    unsigned long presentFallbackSnap = gPresentFallbackCount;
    NSString *presentReqSnapStr = [NSString stringWithUTF8String:sc_present_mode_name(presentReqSnap)];
    NSString *presentEffSnapStr = presentEffSnap == 1 ? @"zeroCopyNewImage" : (presentEffSnap == 2 ? @"legacyCGBitmapCopy" : @"none");
    BOOL dlinkValidSnap = gDisplayLinkValid, dlinkPausedSnap = gDisplayLinkPaused;
    int dlinkCreatesSnap = gDisplayLinkCreates, dlinkRecreatesSnap = gDisplayLinkRecreates, dlinkFailuresSnap = gDisplayLinkFailures;
    int linkTicksSnap = gLinkTicksSinceCreate, silentRecreatesSnap = gSilentRecreates, driverFallbackSnap = gDriverFallbackCount;
    BOOL dlinkProbeSnap = gDisplayLinkProbe;
    double lastLinkTickTimeSnap = gLastLinkTickTime;
    NSString *driverRunloopSnap = [NSString stringWithUTF8String:gDriverRunloop[0] ? gDriverRunloop : "none"];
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
    NSString *capMaskSnap = gCaptureMaskInfo[0] ? [NSString stringWithUTF8String:gCaptureMaskInfo] : @"";
    NSString *capFilterSnap = gCaptureFilterInfo[0] ? [NSString stringWithUTF8String:gCaptureFilterInfo] : @"";
    NSString *capRestoreSnap = gCaptureRestoreInfo[0] ? [NSString stringWithUTF8String:gCaptureRestoreInfo] : @"";
    NSString *capKindSnap = gCaptureLayerReparentKind[0] ? [NSString stringWithUTF8String:gCaptureLayerReparentKind] : @"none";
    NSString *capFieldFrameSnap = gCaptureFieldFrame[0] ? [NSString stringWithUTF8String:gCaptureFieldFrame] : @"";
    NSString *capWinSetterSnap = gCaptureWinSetter[0] ? [NSString stringWithUTF8String:gCaptureWinSetter] : @"";
    NSString *capLayerSetterSnap = gCaptureLayerSetter[0] ? [NSString stringWithUTF8String:gCaptureLayerSetter] : @"";
    NSString *capNoteSnap = gCaptureNote ?: @"";
    int capKindSnapInt = gCaptureReparentKind;
    BOOL capWinReparentSnap = (capKindSnapInt == 1);
    BOOL capRootReparentSnap = (capKindSnapInt == 2);
    BOOL capCanvasReparentSnap = (capKindSnapInt == 3 || capKindSnapInt == 4 || capKindSnapInt == 5 || capKindSnapInt == 6);
    BOOL capReparentedSnap = (capKindSnapInt != 0);
    BOOL capMaskAppliedSnap = gCaptureUsedMask ? YES : NO;
    BOOL capFieldHiddenSnap = (gCaptureFieldCount > 0) ? gCaptureFieldHidden : YES;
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
        @"displayLinkTicks": @(linkTicksSnap),
        @"displayLinkProbe": @(dlinkProbeSnap ? YES : NO),
        @"displayLinkSilentRecreates": @(silentRecreatesSnap),
        @"lastLinkTickAgeMs": lastLinkTickTimeSnap > 0 ? @((now - lastLinkTickTimeSnap) * 1000.0) : @(-1),
        @"driverFallbackCount": @(driverFallbackSnap),
        @"driverRunloop": driverRunloopSnap,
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
        @"captureConfigured": @(capProtectedSnap ? YES : NO),
        @"captureVerified": @NO,
        @"captureSupported": @(capProtectedSnap ? YES : NO),
        @"captureDisabled": @(capProtectedSnap ? NO : YES),
        @"captureMethod": capMethodSnap,
        @"captureMethodHint": script_canvas_capture_protection_method(),
        @"captureProtectionMethod": script_canvas_capture_protection_method(),
        @"captureCandidates": capProbeSnap,
        @"captureProbeDone": @(gCaptureProbeDone ? YES : NO),
        @"captureFirstResponder": @(gCaptureFieldFirstResponder ? YES : NO),
        @"captureWindowKey": @(gCaptureWindowKey ? YES : NO),
        @"captureFieldAlpha": @((double)gCaptureFieldAlpha),
        @"captureFieldHidden": @(capFieldHiddenSnap ? YES : NO),
        @"captureFieldFrame": capFieldFrameSnap,
        @"captureFieldCount": @(gCaptureFieldCount),
        @"captureFieldTextLen": @(gCaptureFieldTextLen),
        @"captureFieldInputViewEmpty": @(gCaptureFieldInputViewEmpty ? YES : NO),
        @"captureFieldMode": capFieldModeSnap,
        @"captureFieldInfo": capFieldInfoSnap,
        @"captureHierarchy": capHierarchySnap,
        @"captureLayerReparentKind": capKindSnap,
        @"captureWindowLayerReparented": @(capWinReparentSnap ? YES : NO),
        @"captureRootLayerReparented": @(capRootReparentSnap ? YES : NO),
        @"captureCanvasReparented": @(capCanvasReparentSnap ? YES : NO),
        @"captureReparented": @(capReparentedSnap ? YES : NO),
        @"captureMask": capMaskSnap,
        @"captureMaskApplied": @(capMaskAppliedSnap ? YES : NO),
        @"captureFilters": capFilterSnap,
        @"captureWindowSetter": capWinSetterSnap,
        @"captureLayerSetter": capLayerSetterSnap,
        @"captureRestore": capRestoreSnap,
        @"captureNote": capNoteSnap,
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
            @"presentMode": presentEffSnapStr,
            @"presentModeRequested": presentReqSnapStr,
            @"presentFallbackCount": @((double)presentFallbackSnap),
            @"providersReady": @(slotProvidersSnap ? YES : NO),
            @"remoteCallsPerFrame": @(presentEffSnap == 1 ? 3 : (presentEffSnap == 2 ? 5 : 0)),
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
