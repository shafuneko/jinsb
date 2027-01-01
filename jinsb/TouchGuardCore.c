// TouchGuardCore.c - portable C geometry / clustering core of TouchGuard (see TouchGuardCore.h).
#include "TouchGuardCore.h"

#include <math.h>
#include <stdlib.h>
#include <string.h>

#define TG_TMP_MAX 1024
#define TG_CANDIDATE_PADDING 6.0
#define TG_MERGE_FACTOR 0.75

typedef struct {
    double sx, sy;      // sums of member points
    double cx, cy;      // current centroid
    int count;
    double maxd2;       // max squared distance of a member from the centroid (spread pass)
} TGWork;

static int tg_finite(double v) {
    // Portable isfinite: false for NaN and +/-Inf.
    return v == v && (v - v) == 0.0;
}

int tg_norm_rotation(int rotation) {
    int r = rotation % 360;
    if (r < 0) r += 360;
    switch (r) {
        case 0: case 90: case 180: case 270: return r;
        default: return -1;
    }
}

void tg_logical_to_natural(int rotation, double naturalW, double naturalH,
                           double lx, double ly, double *nx, double *ny) {
    int r = tg_norm_rotation(rotation);
    if (r < 0) r = 0;
    double x = lx, y = ly;
    switch (r) {
        case 90:  x = naturalW - ly; y = lx; break;
        case 180: x = naturalW - lx; y = naturalH - ly; break;
        case 270: x = ly; y = naturalH - lx; break;
        default:  x = lx; y = ly; break;
    }
    if (nx) *nx = x;
    if (ny) *ny = y;
}

void tg_natural_to_logical(int rotation, double naturalW, double naturalH,
                           double nx, double ny, double *lx, double *ly) {
    int r = tg_norm_rotation(rotation);
    if (r < 0) r = 0;
    double x = nx, y = ny;
    switch (r) {
        case 90:  x = ny; y = naturalW - nx; break;
        case 180: x = naturalW - nx; y = naturalH - ny; break;
        case 270: x = naturalH - ny; y = nx; break;
        default:  x = nx; y = ny; break;
    }
    if (lx) *lx = x;
    if (ly) *ly = y;
}

TGWindowMode tg_window_mode(double winW, double winH, double naturalW, double naturalH) {
    if (!(tg_finite(winW) && tg_finite(winH) && tg_finite(naturalW) && tg_finite(naturalH))) return TGWindowModeNatural;
    if (winW <= 1.0 || winH <= 1.0 || naturalW <= 1.0 || naturalH <= 1.0) return TGWindowModeNatural;
    const double eps = 1.0;     // points: tolerate sub-point rounding of UIKit bounds
    if (fabs(winW - naturalW) <= eps && fabs(winH - naturalH) <= eps) return TGWindowModeNatural;
    if (fabs(winW - naturalH) <= eps && fabs(winH - naturalW) <= eps) return TGWindowModeRotated;
    // Unknown sizes: a landscape-shaped window for a portrait natural screen means it is in logical (rotated) space.
    if (naturalH > naturalW) {
        return (winW > winH) ? TGWindowModeRotated : TGWindowModeNatural;
    }
    return TGWindowModeNatural;
}

void tg_window_to_natural(TGWindowMode mode, int rotation, double naturalW, double naturalH,
                          double wx, double wy, double *nx, double *ny) {
    if (mode == TGWindowModeRotated) {
        tg_logical_to_natural(rotation, naturalW, naturalH, wx, wy, nx, ny);
        return;
    }
    if (nx) *nx = wx;
    if (ny) *ny = wy;
}

double tg_dist2(double ax, double ay, double bx, double by) {
    double dx = ax - bx, dy = ay - by;
    return dx * dx + dy * dy;
}

int tg_point_valid(double x, double y) {
    return tg_finite(x) && tg_finite(y);
}

int tg_circle_contains(const TGCircle *circle, double nx, double ny) {
    if (!circle) return 0;
    if (!tg_finite(circle->x) || !tg_finite(circle->y) || !tg_finite(circle->r)) return 0;
    if (circle->r <= 0.0) return 0;
    if (!tg_point_valid(nx, ny)) return 0;
    double dx = nx - circle->x, dy = ny - circle->y;
    // Boundary counts as inside. Tiny epsilon absorbs double rounding of the distance computation.
    return (dx * dx + dy * dy) <= (circle->r * circle->r + 1e-9);
}

#if defined(_MSC_VER)
#define TG_USED
#else
#define TG_USED __attribute__((used))            // keep the public core symbol in the stripped app binary
#endif
TG_USED int tg_hit_any(const TGCircle *circles, int count, double nx, double ny) {
    if (!circles || count <= 0) return 0;
    if (!tg_point_valid(nx, ny)) return 0;
    for (int i = 0; i < count; i++) {
        if (tg_circle_contains(&circles[i], nx, ny)) return 1;
    }
    return 0;
}

int tg_blocker_rect(const TGCircle *circle, int windowMode, int rotation, double naturalW, double naturalH,
                    double margin, TGBlockerRect *out) {
    if (!circle || !out) return 0;
    if (!tg_finite(circle->x) || !tg_finite(circle->y) || !tg_finite(circle->r) || circle->r <= 0.0) return 0;
    if (!tg_finite(margin) || margin < 0.0) return 0;
    double wx = circle->x, wy = circle->y;
    if (windowMode == TGWindowModeRotated) {
        if (!tg_finite(naturalW) || !tg_finite(naturalH) || naturalW <= 1.0 || naturalH <= 1.0) return 0;
        tg_natural_to_logical(rotation, naturalW, naturalH, circle->x, circle->y, &wx, &wy);
    }
    if (!tg_finite(wx) || !tg_finite(wy)) return 0;
    double r = circle->r;
    out->radius = r;
    out->centerX = r + margin;
    out->centerY = r + margin;
    out->frameW = 2.0 * r + 2.0 * margin;
    out->frameH = out->frameW;
    out->frameX = wx - out->centerX;
    out->frameY = wy - out->centerY;
    return 1;
}

int tg_block_local_hit(double lx, double ly, double width, double height, double margin) {
    if (!tg_finite(lx) || !tg_finite(ly) || !tg_finite(width) || !tg_finite(height) || !tg_finite(margin)) return 0;
    if (margin < 0.0) return 0;
    double side = width < height ? width : height;
    double r = side * 0.5 - margin;
    if (!(r > 0.0)) return 0;
    double cx = width * 0.5, cy = height * 0.5;
    double dx = lx - cx, dy = ly - cy;
    return (dx * dx + dy * dy) <= (r * r + 1e-9) ? 1 : 0;
}

void tg_validate_circle(TGCircle *circle, double naturalW, double naturalH) {
    if (!circle) return;
    if (!tg_finite(circle->x)) circle->x = 0.0;
    if (!tg_finite(circle->y)) circle->y = 0.0;
    if (!tg_finite(circle->r)) circle->r = 24.0;
    double w = (tg_finite(naturalW) && naturalW > 1.0) ? naturalW : 0.0;
    double h = (tg_finite(naturalH) && naturalH > 1.0) ? naturalH : 0.0;
    if (w > 0.0 && h > 0.0) {
        if (circle->x < 0.0) circle->x = 0.0;
        if (circle->x > w) circle->x = w;
        if (circle->y < 0.0) circle->y = 0.0;
        if (circle->y > h) circle->y = h;
    } else {
        if (circle->x < 0.0) circle->x = 0.0;
        if (circle->y < 0.0) circle->y = 0.0;
    }
    double maxR = (w > 0.0 && h > 0.0) ? (w > h ? w : h) : 400.0;
    if (circle->r < 4.0) circle->r = 4.0;
    if (circle->r > maxR) circle->r = maxR;
    if (circle->r < 4.0) circle->r = 4.0;
}

double tg_candidate_radius(double spread, double baseRadius, double minRadius, double maxRadius) {
    double r = tg_finite(baseRadius) ? baseRadius : 24.0;
    if (tg_finite(spread) && spread > 0.0) {
        double fromSpread = spread + TG_CANDIDATE_PADDING;
        if (fromSpread > r) r = fromSpread;
    }
    double lo = tg_finite(minRadius) ? minRadius : 4.0;
    double hi = tg_finite(maxRadius) ? maxRadius : 160.0;
    if (hi < lo) hi = lo;
    if (r < lo) r = lo;
    if (r > hi) r = hi;
    return r;
}

int tg_is_duplicate_point(double lastX, double lastY, double lastAt, double now,
                          double nx, double ny, double windowSeconds, double radius) {
    if (!tg_finite(lastX) || !tg_finite(lastY) || !tg_finite(lastAt) || !tg_finite(now)) return 0;
    if (!tg_finite(nx) || !tg_finite(ny) || !tg_finite(windowSeconds) || !tg_finite(radius)) return 0;
    if (windowSeconds <= 0.0 || radius <= 0.0) return 0;
    double dt = now - lastAt;
    if (dt < 0.0 || dt >= windowSeconds) return 0;
    return tg_dist2(lastX, lastY, nx, ny) <= radius * radius ? 1 : 0;
}

static int tg_cluster_cmp(const void *pa, const void *pb) {
    const TGCluster *a = (const TGCluster *)pa;
    const TGCluster *b = (const TGCluster *)pb;
    if (a->count != b->count) return a->count > b->count ? -1 : 1;
    if (a->spread != b->spread) return a->spread < b->spread ? -1 : 1;
    if (a->x != b->x) return a->x < b->x ? -1 : 1;
    if (a->y != b->y) return a->y < b->y ? -1 : 1;
    return 0;
}

int tg_cluster_points(const TGPoint *points, int count, double radius, int minCount,
                      int maxClusters, TGCluster *out, int maxOut) {
    if (!points || count <= 0 || !out || maxOut <= 0 || maxClusters <= 0) return 0;
    if (maxOut < maxClusters) maxClusters = maxOut;
    if (maxClusters <= 0) return 0;
    if (!tg_finite(radius) || radius < 0.5) radius = 0.5;
    if (minCount < 1) minCount = 1;

    TGWork *work = (TGWork *)calloc((size_t)TG_TMP_MAX, sizeof(TGWork));
    if (!work) return 0;
    double radius2 = radius * radius;
    double mergeR = radius * TG_MERGE_FACTOR;
    double mergeR2 = mergeR * mergeR;
    int k = 0;

    // 1. greedy leader clustering in time order.
    for (int i = 0; i < count; i++) {
        double px = points[i].x, py = points[i].y;
        if (!tg_point_valid(px, py)) continue;
        int best = -1;
        double bestD = radius2;
        for (int j = 0; j < k; j++) {
            double d = tg_dist2(px, py, work[j].cx, work[j].cy);
            if (d <= bestD) { bestD = d; best = j; }        // (<=: later cluster wins ties, deterministic)
        }
        if (best < 0 && k >= TG_TMP_MAX) {                  // too many distinct spots: nearest cluster, no radius limit
            double nd = 0.0;
            for (int j = 0; j < k; j++) {
                double d = tg_dist2(px, py, work[j].cx, work[j].cy);
                if (best < 0 || d < nd) { best = j; nd = d; }
            }
        }
        if (best < 0) {
            best = k++;
            work[best].sx = 0.0; work[best].sy = 0.0; work[best].count = 0;
            work[best].cx = px; work[best].cy = py;
        }
        work[best].sx += px;
        work[best].sy += py;
        work[best].count += 1;
        work[best].cx = work[best].sx / (double)work[best].count;
        work[best].cy = work[best].sy / (double)work[best].count;
    }
    if (k == 0) { free(work); return 0; }

    // 2. merge clusters whose centroids are close (a run of points straddling a boundary must not split in two).
    for (int pass = 0; pass < 64 && k > 1; pass++) {
        int changed = 0;
        for (int i = 0; i < k; i++) {
            for (int j = i + 1; j < k; ) {
                double d = tg_dist2(work[i].cx, work[i].cy, work[j].cx, work[j].cy);
                if (d <= mergeR2) {
                    work[i].sx += work[j].sx; work[i].sy += work[j].sy; work[i].count += work[j].count;
                    work[i].cx = work[i].sx / (double)work[i].count;
                    work[i].cy = work[i].sy / (double)work[i].count;
                    work[j] = work[k - 1];
                    k--;
                    changed = 1;
                } else {
                    j++;
                }
            }
        }
        if (!changed) break;
    }

    // 3. two nearest-centroid assignment passes, then the spread (max distance from the centroid).
    for (int pass = 0; pass < 2; pass++) {
        for (int j = 0; j < k; j++) { work[j].sx = 0.0; work[j].sy = 0.0; work[j].count = 0; }
        for (int i = 0; i < count; i++) {
            double px = points[i].x, py = points[i].y;
            if (!tg_point_valid(px, py)) continue;
            int best = 0;
            double bestD = 0.0;
            for (int j = 0; j < k; j++) {
                double d = tg_dist2(px, py, work[j].cx, work[j].cy);
                if (j == 0 || d < bestD) { bestD = d; best = j; }
            }
            work[best].sx += px; work[best].sy += py; work[best].count += 1;
        }
        for (int j = 0; j < k; j++) {
            if (work[j].count > 0) {
                work[j].cx = work[j].sx / (double)work[j].count;
                work[j].cy = work[j].sy / (double)work[j].count;
            }
        }
    }
    for (int j = 0; j < k; j++) work[j].maxd2 = 0.0;
    for (int i = 0; i < count; i++) {
        double px = points[i].x, py = points[i].y;
        if (!tg_point_valid(px, py)) continue;
        int best = 0;
        double bestD = 0.0;
        for (int j = 0; j < k; j++) {
            double d = tg_dist2(px, py, work[j].cx, work[j].cy);
            if (j == 0 || d < bestD) { bestD = d; best = j; }
        }
        if (bestD > work[best].maxd2) work[best].maxd2 = bestD;
    }

    // 4. filter by minCount, sort by count descending, write at most maxClusters / maxOut.
    TGCluster *tmp = (TGCluster *)calloc((size_t)k, sizeof(TGCluster));
    if (!tmp) { free(work); return 0; }
    int n = 0;
    for (int j = 0; j < k; j++) {
        if (work[j].count < minCount) continue;
        tmp[n].x = work[j].cx;
        tmp[n].y = work[j].cy;
        tmp[n].count = work[j].count;
        tmp[n].spread = sqrt(work[j].maxd2);
        tmp[n].r = tmp[n].spread;
        n++;
    }
    if (n > 1) qsort(tmp, (size_t)n, sizeof(TGCluster), tg_cluster_cmp);
    int written = n < maxClusters ? n : maxClusters;
    if (written > maxOut) written = maxOut;
    if (written > 0) memcpy(out, tmp, (size_t)written * sizeof(TGCluster));
    free(tmp);
    free(work);
    return written;
}
