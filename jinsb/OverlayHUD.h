// OverlayHUD.h - generic pass-through overlay window + HUD drawing API inside SpringBoard.
//
// Implemented by a self-authored tweak source (tweak_sources/OverlayHUD/OverlayHUD.m), compiled to arm64e
// assembly with tools/add_tweak.sh and linked into the jinsb app like the other compiled tweaks. The tweak code
// runs in the app; the window, root view, CAShapeLayer/CATextLayer objects live in SpringBoard (RLTweak/Bridge).
// The LAN MCP server calls these functions on rl_tweak_queue(); a future ESP tweak source can include this header
// and call the same API directly (hud_rect/hud_line/hud_circle/hud_text/hud_commit).
//
// The overlay window is full-screen, transparent and passive: -hitTest:withEvent: returns nil and
// userInteractionEnabled is NO on both the window and the root view, so touches pass through to the app/game
// below. Coordinates are in screen points (UIKit points, origin top-left), matching screenshot points.
//
// All functions must run on rl_tweak_queue() after Inject (g_rl_ready != 0). They return:
//   >= 0 success (staged/rendered count for commands and commit; 0 or 1 for predicates)
//   -1   error (overlay_hud_last_error() has the reason)
#import <Foundation/Foundation.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

int overlay_hud_show(void);                    // create/show the overlay window + root view (only after Inject)
int overlay_hud_hide(void);                    // hide and drop the overlay window and its layers
int overlay_hud_is_shown(void);                // 1 when the overlay window exists
int overlay_hud_clear(void);                   // clear staged primitives and hide rendered layers
int overlay_hud_rect(double x, double y, double w, double h, const char *color, double thickness,
                     int has_thickness, int fill);   // color "#RRGGBB" or "#RRGGBBAA"; fill 1 = filled box
int overlay_hud_line(double x1, double y1, double x2, double y2, const char *color, double thickness,
                     int has_thickness);
int overlay_hud_circle(double cx, double cy, double r, const char *color, double thickness,
                       int has_thickness, int fill);
int overlay_hud_text(double x, double y, const char *text, const char *color, double size, int has_size);
int overlay_hud_commit(void);                  // render all staged primitives in SpringBoard; returns drawn count
NSDictionary *overlay_hud_status(void);        // overlay state, staged/rendered/layer counts, hitTest probe
NSDictionary *overlay_hud_stage_counts(void);  // staged counts only (no SpringBoard round-trips)
NSString *overlay_hud_last_error(void);        // last error message ("" = none)

#ifdef __cplusplus
}
#endif
