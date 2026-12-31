// OverlayHUD.m - generic pass-through overlay window + HUD renderer in SpringBoard for MCP hud_* tools.
//
// Compiled into jinsb as a tweak source:
//     tools/add_tweak.sh tweak_sources/OverlayHUD OverlayHUD
// (the generated arm64e assembly is jinsb/Tweaks/OverlayHUD/OverlayHUD_OverlayHUD.s, assembled into the app).
// It is plain Objective-C (no Logos directives), so Theos is not needed; tools/add_tweak.sh only requires
// logos.pl for .x/.xm sources.
//
// Structure:
//   * OverlayHUDWindow : UIWindow with -hitTest:withEvent: returning nil (plus userInteractionEnabled = NO)
//   * OverlayHUDView   : UIView with -hitTest:withEvent: returning nil, transparent, non-opaque
//   * shapes (boxes, lines, circles) are CAShapeLayers with UIBezierPath paths; text is CATextLayer; every
//     object lives in SpringBoard through jinsb's RLProxy/Bridge (this code runs in the app).
//   * the staged primitives are validated by hud_stage.c (KREHudStage); commit renders them and reuses layers
//     from a pool (no per-frame layer churn).
// The C API is declared in jinsb/OverlayHUD.h so the MCP server and future tweak sources (ESP) share it.
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import "OverlayHUD.h"
#import "hud_stage.h"

extern int g_rl_ready;

@class RLProxy;
@interface RLProxy : NSProxy
@property (nonatomic, readonly) uint64_t remote;
@end
extern RLProxy *rl_as_proxy(id object);

// ---------------- overlay window / root view ----------------
@interface OverlayHUDWindow : UIWindow
@end
@implementation OverlayHUDWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    return nil;                        // passive: touches go to the window below (current app or MilkyWay window)
}
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    return NO;
}
@end

@interface OverlayHUDView : UIView
@end
@implementation OverlayHUDView
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    return nil;
}
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    (void)point; (void)event;
    return NO;
}
@end

// ---------------- state (lives in the app process) ----------------
static OverlayHUDWindow *gHUDWindow;
static OverlayHUDView *gHUDRoot;
static UIColor *gClearColor;                // SpringBoard's +[UIColor clearColor]
static NSMutableArray<CAShapeLayer *> *gShapePool;   // CAShapeLayer proxies (boxes, lines, circles)
static NSMutableArray<CATextLayer *> *gTextPool;     // CATextLayer proxies
static NSUInteger gShapeUsed, gTextUsed;
static CGRect gHUDBounds;
static double gHUDScale = 2.0;
static KREHudStage gStage;
static unsigned gLastBoxes, gLastLines, gLastCircles, gLastTexts, gLastRendered;
static BOOL gCommittedOnce;
static NSString *gLastError;

static uint64_t hud_remote_id(id object) {
    RLProxy *p = rl_as_proxy(object);
    return p ? p.remote : 0;
}

static NSString *hud_rect_string(CGRect r) {
    return [NSString stringWithFormat:@"{{%.1f,%.1f},{%.1f,%.1f}}", r.origin.x, r.origin.y, r.size.width, r.size.height];
}

static void hud_fail(NSString *message) {
    gLastError = [message copy];
    NSLog(@"[mcp][hud] %@", message);
}

static UIWindowScene *hud_active_scene(void) {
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
        NSLog(@"[mcp][hud] active scene lookup exception: %@", e);
        return nil;
    }
}

static BOOL hud_ensure_window(void) {
    if (gHUDWindow && gHUDRoot) return YES;
    if (g_rl_ready == 0) {
        hud_fail(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return NO;
    }
    @try {
        UIWindowScene *scene = hud_active_scene();
        OverlayHUDWindow *window = nil;
        if (scene) window = [[OverlayHUDWindow alloc] initWithWindowScene:scene];
        if (!window) window = [[OverlayHUDWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
        if (!window) {
            hud_fail(@"overlay window could not be created");
            return NO;
        }
        gClearColor = [UIColor clearColor];
        window.backgroundColor = gClearColor;
        window.opaque = NO;
        window.windowLevel = UIWindowLevelAlert + 5;
        window.userInteractionEnabled = NO;
        window.hidden = NO;
        OverlayHUDView *root = [[OverlayHUDView alloc] initWithFrame:window.bounds];
        if (!root) {
            window.hidden = YES;
            hud_fail(@"overlay root view could not be created");
            return NO;
        }
        root.backgroundColor = gClearColor;
        root.opaque = NO;
        root.userInteractionEnabled = NO;
        root.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [window addSubview:root];
        gHUDBounds = window.bounds;
        @try {
            gHUDScale = [UIScreen mainScreen].scale;
        } @catch (id e) { gHUDScale = 2.0; }
        if (gHUDScale < 1.0 || gHUDScale > 5.0) gHUDScale = 2.0;
        gShapePool = [NSMutableArray array];
        gTextPool = [NSMutableArray array];
        gShapeUsed = 0;
        gTextUsed = 0;
        gHUDWindow = window;
        gHUDRoot = root;
        NSLog(@"[mcp][hud] overlay window created id=0x%llx frame=%@ level=%.0f hidden=%d passthrough=%d",
              (unsigned long long)hud_remote_id(window), hud_rect_string(gHUDBounds), (double)window.windowLevel,
              (int)window.hidden, (int)window.userInteractionEnabled);
        return YES;
    } @catch (id e) {
        hud_fail([NSString stringWithFormat:@"overlay window: %@", e]);
        return NO;
    }
}

static UIColor *hud_color(uint32_t rgba) {
    return [UIColor colorWithRed:((rgba >> 24) & 0xff) / 255.0
                           green:((rgba >> 16) & 0xff) / 255.0
                            blue:((rgba >> 8) & 0xff) / 255.0
                           alpha:(rgba & 0xff) / 255.0];
}

static CAShapeLayer *hud_next_shape(void) {
    if (!gShapePool) gShapePool = [NSMutableArray array];
    if (gShapeUsed < gShapePool.count) {
        CAShapeLayer *layer = gShapePool[gShapeUsed++];
        layer.hidden = NO;
        return layer;
    }
    CAShapeLayer *layer = [CAShapeLayer layer];
    if (!layer) return nil;
    layer.frame = CGRectMake(0, 0, gHUDBounds.size.width, gHUDBounds.size.height);
    layer.hidden = NO;
    [gHUDRoot.layer addSublayer:layer];
    [gShapePool addObject:layer];
    gShapeUsed++;
    return layer;
}

static CATextLayer *hud_next_text(void) {
    if (!gTextPool) gTextPool = [NSMutableArray array];
    if (gTextUsed < gTextPool.count) {
        CATextLayer *layer = gTextPool[gTextUsed++];
        layer.hidden = NO;
        return layer;
    }
    CATextLayer *layer = [CATextLayer layer];
    if (!layer) return nil;
    layer.contentsScale = gHUDScale;
    layer.alignmentMode = @"left";
    layer.hidden = NO;
    [gHUDRoot.layer addSublayer:layer];
    [gTextPool addObject:layer];
    gTextUsed++;
    return layer;
}

// ---------------- public API ----------------

int overlay_hud_show(void) {
    if (g_rl_ready == 0) {
        hud_fail(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return -1;
    }
    if (!hud_ensure_window()) return -1;
    @try {
        gHUDWindow.hidden = NO;
    } @catch (id e) {
        hud_fail([NSString stringWithFormat:@"overlay show: %@", e]);
        return -1;
    }
    return 0;
}

int overlay_hud_is_shown(void) {
    return (gHUDWindow && gHUDRoot) ? 1 : 0;
}

int overlay_hud_hide(void) {
    if (!gHUDWindow && !gHUDRoot) {
        if (gShapePool || gTextPool) {
            gShapePool = nil; gTextPool = nil; gShapeUsed = 0; gTextUsed = 0;
        }
        return 0;
    }
    @try {
        if (gHUDWindow) gHUDWindow.hidden = YES;
        if (gHUDRoot) [gHUDRoot removeFromSuperview];
        for (id layer in gShapePool) [layer removeFromSuperlayer];
        for (id layer in gTextPool) [layer removeFromSuperlayer];
        NSLog(@"[mcp][hud] overlay hidden id=0x%llx", (unsigned long long)hud_remote_id(gHUDWindow));
    } @catch (id e) {
        hud_fail([NSString stringWithFormat:@"overlay hide: %@", e]);
    }
    gHUDWindow = nil;
    gHUDRoot = nil;
    gShapePool = nil;
    gTextPool = nil;
    gShapeUsed = 0;
    gTextUsed = 0;
    gLastBoxes = gLastLines = gLastCircles = gLastTexts = gLastRendered = 0;
    return 0;
}

int overlay_hud_clear(void) {
    krehud_stage_reset(&gStage);
    if (!gHUDRoot) return 0;
    @try {
        for (NSUInteger i = 0; i < gShapePool.count; i++) {
            CAShapeLayer *layer = gShapePool[i];
            if (i < gShapeUsed) layer.hidden = YES;
        }
        for (NSUInteger i = 0; i < gTextPool.count; i++) {
            CATextLayer *layer = gTextPool[i];
            if (i < gTextUsed) layer.hidden = YES;
        }
    } @catch (id e) {
        hud_fail([NSString stringWithFormat:@"hud clear: %@", e]);
        return -1;
    }
    gShapeUsed = 0;
    gTextUsed = 0;
    gLastBoxes = gLastLines = gLastCircles = gLastTexts = gLastRendered = 0;
    return 0;
}

static int hud_check_overlay(void) {
    if (g_rl_ready == 0) {
        hud_fail(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return -1;
    }
    if (!gHUDWindow || !gHUDRoot) {
        hud_fail(@"overlay is not shown (call overlay_show first)");
        return -1;
    }
    return 0;
}

int overlay_hud_rect(double x, double y, double w, double h, const char *color, double thickness,
                     int has_thickness, int fill) {
    if (hud_check_overlay() < 0) return -1;
    int ok = fill ? krehud_stage_box_fill(&gStage, x, y, w, h, color, 1)
                  : krehud_stage_box(&gStage, x, y, w, h, color, thickness, has_thickness);
    return ok ? 1 : 0;
}

int overlay_hud_line(double x1, double y1, double x2, double y2, const char *color, double thickness,
                     int has_thickness) {
    if (hud_check_overlay() < 0) return -1;
    int ok = krehud_stage_line(&gStage, x1, y1, x2, y2, color, thickness, has_thickness);
    return ok ? 1 : 0;
}

int overlay_hud_circle(double cx, double cy, double r, const char *color, double thickness,
                       int has_thickness, int fill) {
    if (hud_check_overlay() < 0) return -1;
    int ok = krehud_stage_circle(&gStage, cx, cy, r, color, thickness, has_thickness, fill);
    return ok ? 1 : 0;
}

int overlay_hud_text(double x, double y, const char *text, const char *color, double size, int has_size) {
    if (hud_check_overlay() < 0) return -1;
    int ok = krehud_stage_text(&gStage, x, y, text, color, size, has_size);
    return ok ? 1 : 0;
}

int overlay_hud_commit(void) {
    if (g_rl_ready == 0) {
        hud_fail(@"not injected: tap Inject on the Log tab first (or run_action inject)");
        return -1;
    }
    if (!hud_ensure_window()) return -1;
    @try {
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        NSUInteger shapeIndex = 0, textIndex = 0;
        unsigned drawnBoxes = 0, drawnLines = 0, drawnCircles = 0, drawnTexts = 0;
        int failed = 0;

        // boxes first, then lines, then circles (shape layer pool order); texts in the text layer pool
        for (unsigned i = 0; i < gStage.box_count; i++) {
            const KREHudBox *box = &gStage.boxes[i];
            CAShapeLayer *layer = hud_next_shape();
            if (!layer) { failed++; continue; }
            shapeIndex++;
            UIBezierPath *path = [UIBezierPath bezierPathWithRect:CGRectMake(box->x, box->y, box->w, box->h)];
            UIColor *color = hud_color(box->rgba);
            layer.path = path.CGPath;
            if (box->fill) {
                layer.fillColor = color.CGColor;
                layer.strokeColor = gClearColor.CGColor;
                layer.lineWidth = 0.0;
            } else {
                layer.fillColor = gClearColor.CGColor;
                layer.strokeColor = color.CGColor;
                layer.lineWidth = box->thickness;
            }
            layer.hidden = NO;
            drawnBoxes++;
        }
        for (unsigned i = 0; i < gStage.line_count; i++) {
            const KREHudLine *line = &gStage.lines[i];
            CAShapeLayer *layer = hud_next_shape();
            if (!layer) { failed++; continue; }
            shapeIndex++;
            UIBezierPath *path = [UIBezierPath bezierPath];
            [path moveToPoint:CGPointMake(line->x1, line->y1)];
            [path addLineToPoint:CGPointMake(line->x2, line->y2)];
            UIColor *color = hud_color(line->rgba);
            layer.path = path.CGPath;
            layer.fillColor = gClearColor.CGColor;
            layer.strokeColor = color.CGColor;
            layer.lineWidth = line->thickness;
            layer.hidden = NO;
            drawnLines++;
        }
        for (unsigned i = 0; i < gStage.circle_count; i++) {
            const KREHudCircle *circle = &gStage.circles[i];
            CAShapeLayer *layer = hud_next_shape();
            if (!layer) { failed++; continue; }
            shapeIndex++;
            UIBezierPath *path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(circle->cx - circle->r, circle->cy - circle->r, 2.0 * circle->r, 2.0 * circle->r)];
            UIColor *color = hud_color(circle->rgba);
            layer.path = path.CGPath;
            if (circle->fill) {
                layer.fillColor = color.CGColor;
                layer.strokeColor = gClearColor.CGColor;
                layer.lineWidth = 0.0;
            } else {
                layer.fillColor = gClearColor.CGColor;
                layer.strokeColor = color.CGColor;
                layer.lineWidth = circle->thickness;
            }
            layer.hidden = NO;
            drawnCircles++;
        }
        for (unsigned i = 0; i < gStage.text_count; i++) {
            const KREHudText *text = &gStage.texts[i];
            CATextLayer *layer = hud_next_text();
            if (!layer) { failed++; continue; }
            textIndex++;
            UIColor *color = hud_color(text->rgba);
            NSString *string = [[NSString alloc] initWithUTF8String:text->text] ?: @"";
            double width = gHUDBounds.size.width - text->x - 4.0;
            if (width < 16.0) width = 16.0;
            layer.string = string;
            layer.fontSize = text->size;
            layer.foregroundColor = color.CGColor;
            layer.frame = CGRectMake(text->x, text->y, width, text->size * 1.5);
            layer.hidden = NO;
            drawnTexts++;
        }
        // hide unused pooled layers
        for (NSUInteger i = shapeIndex; i < gShapePool.count; i++) {
            CAShapeLayer *layer = gShapePool[i];
            layer.hidden = YES;
        }
        for (NSUInteger i = textIndex; i < gTextPool.count; i++) {
            CATextLayer *layer = gTextPool[i];
            layer.hidden = YES;
        }
        gShapeUsed = shapeIndex;
        gTextUsed = textIndex;
        gLastBoxes = drawnBoxes;
        gLastLines = drawnLines;
        gLastCircles = drawnCircles;
        gLastTexts = drawnTexts;
        gLastRendered = drawnBoxes + drawnLines + drawnCircles + drawnTexts;
        gCommittedOnce = YES;
        gLastError = nil;
        [CATransaction commit];
        @try { [CATransaction flush]; } @catch (id e) {}
        if (failed) {
            hud_fail([NSString stringWithFormat:@"%d primitive(s) could not be rendered", failed]);
            return -1;
        }
        return (int)gLastRendered;
    } @catch (id e) {
        @try { [CATransaction commit]; } @catch (id e2) {}
        hud_fail([NSString stringWithFormat:@"hud commit: %@", e]);
        return -1;
    }
}

NSDictionary *overlay_hud_stage_counts(void) {
    return @{
        @"boxes": @(gStage.box_count),
        @"lines": @(gStage.line_count),
        @"circles": @(gStage.circle_count),
        @"texts": @(gStage.text_count),
        @"accepted": @(gStage.accepted),
        @"dropped": @(gStage.dropped),
    };
}

NSDictionary *overlay_hud_status(void) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"injected"] = @(g_rl_ready != 0);
    d[@"shown"] = @((gHUDWindow != nil && gHUDRoot != nil) ? YES : NO);
    d[@"staged"] = overlay_hud_stage_counts();
    d[@"rendered"] = @{
        @"boxes": @(gLastBoxes),
        @"lines": @(gLastLines),
        @"circles": @(gLastCircles),
        @"texts": @(gLastTexts),
        @"primitives": @(gLastRendered),
    };
    d[@"layers"] = @{
        @"shapePool": @(gShapePool.count),
        @"shapeUsed": @(gShapeUsed),
        @"textPool": @(gTextPool.count),
        @"textUsed": @(gTextUsed),
    };
    d[@"committed"] = @(gCommittedOnce);
    d[@"lastError"] = gLastError ?: @"";
    if (gHUDWindow && gHUDRoot) {
        @try {
            CGRect bounds = gHUDWindow.bounds;
            NSMutableDictionary *windowInfo = [NSMutableDictionary dictionary];
            windowInfo[@"id"] = [NSString stringWithFormat:@"0x%llx", (unsigned long long)hud_remote_id(gHUDWindow)];
            windowInfo[@"class"] = @"OverlayHUDWindow";
            windowInfo[@"frame"] = hud_rect_string(bounds);
            windowInfo[@"level"] = @((double)gHUDWindow.windowLevel);
            windowInfo[@"hidden"] = @((BOOL)gHUDWindow.hidden);
            windowInfo[@"userInteractionEnabled"] = @((BOOL)gHUDWindow.userInteractionEnabled);
            windowInfo[@"rootClass"] = @"OverlayHUDView";
            windowInfo[@"rootUserInteractionEnabled"] = @((BOOL)gHUDRoot.userInteractionEnabled);
            windowInfo[@"hitTestNil"] = @(([gHUDWindow hitTest:CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds)) withEvent:nil] == nil) ? YES : NO);
            windowInfo[@"rootHitTestNil"] = @(([gHUDRoot hitTest:CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds)) withEvent:nil] == nil) ? YES : NO);
            d[@"window"] = windowInfo;
            d[@"passthrough"] = @((windowInfo[@"hitTestNil"] && windowInfo[@"rootHitTestNil"] && ![windowInfo[@"userInteractionEnabled"] boolValue]) ? YES : NO);
        } @catch (id e) {
            d[@"lastError"] = [NSString stringWithFormat:@"status probe: %@", e];
        }
    } else {
        d[@"passthrough"] = @YES;
    }
    return d;
}

NSString *overlay_hud_last_error(void) {
    return gLastError ?: @"";
}
