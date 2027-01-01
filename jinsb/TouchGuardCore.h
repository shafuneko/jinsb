// TouchGuardCore.h - portable C geometry / clustering core of the TouchGuard (タッチバグ遮断) tweak.
//
// TouchGuard blocks ghost touches (a broken LCD digitizer reporting taps at a fixed physical spot) by swallowing
// touches inside small blocking squares around those spots and passing every other touch through untouched. This file has
// no UIKit / Foundation dependencies so the same code is compiled into the app (jinsb/Tweaks/TouchGuard, built
// from tweak_sources/TouchGuard/TouchGuard.m) and into the host tests (tools/test_touchguard_core.c via
// tools/test_touchguard.js).
//
// Coordinates:
//   * Blocking squares are stored in DEVICE NATURAL PORTRAIT points (origin top-left of the natural portrait screen:
//     x to the right, y down; naturalW = shorter side, naturalH = longer side, e.g. 810 x 1080 on an iPad).
//     A physical spot on the LCD has the same (x, y) in this coordinate system no matter how the device is held.
//     For compatibility with the saved prefs/API, a "TGCircle" stores the square's center (x, y) and its half side
//     length as r (the same fields as the earlier circle data; the square is [x-r, x+r] x [y-r, y+r]).
//   * A touch arrives in the coordinate system of the TouchGuard window. Two window kinds are supported:
//       - TGWindowModeNatural: the window itself is in natural portrait coordinates (SpringBoard overlays do this:
//         the window buffer is always portrait and UIKit rotates the composed UI, so window point == natural point).
//         The block position is then independent of rotation, trivially.
//       - TGWindowModeRotated: the window is in the upright logical coordinate system of the current UI orientation
//         (bounds swapped to landscape when the UI is landscape; what a rotating app window does). The point is
//         converted to natural coordinates with the current rotation (the same rotation convention as ScriptCanvas:
//         0 = portrait, 90 = home button right / UIInterfaceOrientationLandscapeRight, 180 = upside down,
//         270 = home button left / UIInterfaceOrientationLandscapeLeft).
//     tg_window_mode() decides from the window bounds vs the natural screen size, and tg_window_to_natural() maps
//     a touch point to natural coordinates in either case.
//
// Rotation convention (matches ScriptCanvas canvas transform: logical frame rotated clockwise inside natural buffer):
//   natural = natural_of(logical, rotation)
//     0:   (x, y) = (lx, ly)
//     90:  (x, y) = (naturalW - ly, lx)
//     180: (x, y) = (naturalW - lx, naturalH - ly)
//     270: (x, y) = (ly, naturalH - lx)
//   logical = logical_of(natural, rotation)
//     0:   (lx, ly) = (x, y)
//     90:  (lx, ly) = (y, naturalW - x)
//     180: (lx, ly) = (naturalW - x, naturalH - y)
//     270: (lx, ly) = (naturalH - y, x)
#ifndef TOUCHGUARD_CORE_H
#define TOUCHGUARD_CORE_H

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

#define TG_MAX_CIRCLES 64           // stored blocking squares (legacy name; prefs JSON is capped to this too)
#define TG_MAX_CLUSTERS 16          // detection results kept / shown (sorted by count descending)
#define TG_MAX_RECORD_POINTS 8192   // touch points kept per recording (ghost taps are sparse; plenty)

typedef struct {
    double x, y;                    // square center, natural portrait points (legacy name TGCircle; the blocking shape is a square)
    double r;                       // half side length, points (square = x±r, y±r; invalid entries are ignored)
} TGCircle;

typedef struct {
    double x, y;                    // recorded touch point, natural portrait points
} TGPoint;

typedef struct {
    double x, y;                    // cluster centroid, natural portrait points
    int count;                      // number of recorded points assigned to the cluster
    double spread;                  // max distance of an assigned point from the centroid (points)
    double r;                       // candidate square half side (points), filled by the controller / tg_candidate_radius
} TGCluster;

typedef enum {
    TGWindowModeNatural = 0,        // window points are already natural portrait points
    TGWindowModeRotated = 1,        // window points are upright logical points of the current UI orientation
} TGWindowMode;

// 0 / 90 / 180 / 270 after normalising by 360 (multiples of 90 only); -1 for anything else (e.g. \"auto\" = -1).
int tg_norm_rotation(int rotation);

// Upright logical point <-> natural portrait point for the given rotation (see the table above).
// An unsupported rotation is treated as 0. NULL output pointers are ignored.
void tg_logical_to_natural(int rotation, double naturalW, double naturalH,
                           double lx, double ly, double *nx, double *ny);
void tg_natural_to_logical(int rotation, double naturalW, double naturalH,
                           double nx, double ny, double *lx, double *ly);

// Which kind of window bounds (winW x winH) is this for a natural screen naturalW x naturalH (portrait)?
//   natural bounds  -> TGWindowModeNatural  (SpringBoard fixed portrait overlay window)
//   swapped bounds  -> TGWindowModeRotated  (rotating app window in a landscape orientation)
// Anything else falls back to comparing the aspect (landscape-shaped -> Rotated).
TGWindowMode tg_window_mode(double winW, double winH, double naturalW, double naturalH);

// Window point -> natural point. Natural windows are the identity; rotated windows use tg_logical_to_natural.
void tg_window_to_natural(TGWindowMode mode, int rotation, double naturalW, double naturalH,
                          double wx, double wy, double *nx, double *ny);

// Squared distance between two points.
double tg_dist2(double ax, double ay, double bx, double by);

// Whether the point is inside (or on the boundary/corner of) the square [x-r, x+r] x [y-r, y+r]. The function
// name is kept for API/test compatibility; the blocking shape is a square and r is its half side length.
// Invalid entries (non-finite, r <= 0) never hit.
int tg_circle_contains(const TGCircle *circle, double nx, double ny);

// 1 if any of the `count` squares contains the natural point (this is what turns a touch into \"absorbed\"),
// 0 if the touch must pass through (outside every square, empty list, invalid coordinates).
int tg_hit_any(const TGCircle *circles, int count, double nx, double ny);

// Filled-blocker geometry (the "塗りつぶし" blocking windows). Each blocking square gets one small TouchGuard
// window whose frame IS the absorption rectangle [x-r, x+r] x [y-r, y+r] in window space (no extra margin, so the
// visible fill/outline and the touch area are exactly the same square). `centerX`/`centerY`/`halfSize` are the
// same square in the blocker window's own coordinates (origin at its frame's top-left).
typedef struct {
    double frameX, frameY, frameW, frameH;  // absorption square / blocker window frame, window/screen points
    double centerX, centerY, halfSize;      // square center + half side in the blocker window's local coordinates
} TGBlockerRect;

// Computes the square blocker window rectangle for a natural-point square (center x,y, half side r) in a natural
// or rotated TouchGuard window. Returns 1 and writes `out` on success; 0 for NULL / non-finite / non-positive
// half-side input (the square is skipped).
int tg_blocker_rect(const TGCircle *square, int windowMode, int rotation, double naturalW, double naturalH,
                    TGBlockerRect *out);

// Square hit test in a blocker window's local coordinates: 1 for every point inside or on the boundary/corner of
// the width x height rectangle [0,width] x [0,height], 0 outside / invalid / degenerate. This is exactly the
// filled view's frame (display == absorption rectangle).
int tg_block_local_hit(double lx, double ly, double width, double height);

// Finite check for a coordinate.
int tg_point_valid(double x, double y);

// Clamp a circle into the natural screen: finite values, center inside [0, naturalW] x [0, naturalH],
// radius in [1, max(naturalW, naturalH)] with a floor of 4 pt. Safe with non-finite input.
void tg_validate_circle(TGCircle *circle, double naturalW, double naturalH);

// Candidate circle radius from the cluster spread (farthest member from the centroid) and the configured base
// radius: max(baseRadius, spread + padding), clamped to [minRadius, maxRadius]. Padding is 6 pt.
double tg_candidate_radius(double spread, double baseRadius, double minRadius, double maxRadius);

// Recording de-duplication: 1 when (nx, ny) is the same touch reported again within windowSeconds of lastAt and
// within radius points of (lastX, lastY) (e.g. the window hit test, a touchesBegan callback and an event hook all
// seeing one tap). Non-finite last values or a non-positive window never match.
int tg_is_duplicate_point(double lastX, double lastY, double lastAt, double now,
                          double nx, double ny, double windowSeconds, double radius);

// Cluster recorded points into frequent positions:
//   1. greedy leader clustering in time order: a point joins the nearest existing cluster whose center is within
//      `radius` points, otherwise it starts a new cluster (at most 1024 temporary clusters; further points join the
//      nearest one);
//   2. merge pass: clusters whose centers are within 0.75 * radius are merged (weighted centroid);
//   3. two assignment passes: every point is assigned to its nearest cluster and centroids are recomputed, then
//      each cluster's `spread` = max distance of its points from the centroid;
//   4. clusters with count < minCount (min 1) are dropped, the rest are sorted by count descending (ties: smaller
//      spread, then x, then y) and at most maxClusters / maxOut are written to `out`.
// Non-finite points are ignored. Returns the number of clusters written (0 .. maxOut). `out` may be NULL to just
// count: then 0 is returned. Deterministic for a given input order.
int tg_cluster_points(const TGPoint *points, int count, double radius, int minCount,
                      int maxClusters, TGCluster *out, int maxOut);

#ifdef __cplusplus
}
#endif

#endif // TOUCHGUARD_CORE_H
