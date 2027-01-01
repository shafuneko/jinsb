// test_touchguard_core.c - host tests for jinsb/TouchGuardCore.c (coordinates, hit test, clustering).
// Compiled and run by tools/test_touchguard.js (and so by tools/test_knivesesp.js in CI).
#include "TouchGuardCore.h"

#include <math.h>
#include <stdio.h>
#include <string.h>

static int g_pass, g_fail;

static void check(const char *name, int cond, const char *detail) {
    const char *d = detail && detail[0] ? detail : "";
    if (cond) {
        g_pass++;
        if (d[0]) printf("PASS %s (%s)\n", name, d);
        else printf("PASS %s\n", name);
    } else {
        g_fail++;
        if (d[0]) printf("FAIL %s (%s)\n", name, d);
        else printf("FAIL %s\n", name);
    }
}
#define CHECK(name, cond) check(name, (cond) ? 1 : 0, "")

static int near(double a, double b, double eps) {
    double d = a - b;
    if (d < 0) d = -d;
    return d <= eps;
}

static void test_rotation(void) {
    CHECK("tg_norm_rotation accepts 0/90/180/270 and normalises multiples of 360", tg_norm_rotation(0) == 0 && tg_norm_rotation(90) == 90 && tg_norm_rotation(180) == 180 && tg_norm_rotation(270) == 270 && tg_norm_rotation(360) == 0 && tg_norm_rotation(-90) == 270 && tg_norm_rotation(450) == 90);
    CHECK("tg_norm_rotation rejects auto (-1) and non-multiples of 90", tg_norm_rotation(-1) == -1 && tg_norm_rotation(45) == -1 && tg_norm_rotation(91) == -1);

    const double W = 810.0, H = 1080.0;
    // The documented mapping (portrait logical -> natural): 90 => (W - ly, lx), 270 => (ly, H - lx), 180 => (W - lx, H - ly).
    double nx = 0, ny = 0, lx = 0, ly = 0;
    tg_logical_to_natural(90, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 90 = (naturalW - ly, lx)", near(nx, W - 200, 1e-9) && near(ny, 100, 1e-9));
    tg_logical_to_natural(270, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 270 = (ly, naturalH - lx)", near(nx, 200, 1e-9) && near(ny, H - 100, 1e-9));
    tg_logical_to_natural(180, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 180 = (naturalW - lx, naturalH - ly)", near(nx, W - 100, 1e-9) && near(ny, H - 200, 1e-9));
    tg_logical_to_natural(0, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 0 is the identity", near(nx, 100, 1e-9) && near(ny, 200, 1e-9));

    int roundOk = 1;
    const int rots[4] = {0, 90, 180, 270};
    const double pts[6][2] = {{0, 0}, {810, 0}, {0, 1080}, {810, 1080}, {123.5, 987.25}, {401.25, 233.75}};
    for (int ri = 0; ri < 4; ri++) {
        for (int i = 0; i < 6; i++) {
            double tx = 0, ty = 0, ux = 0, uy = 0;
            tg_natural_to_logical(rots[ri], W, H, pts[i][0], pts[i][1], &tx, &ty);
            tg_logical_to_natural(rots[ri], W, H, tx, ty, &ux, &uy);
            if (!near(ux, pts[i][0], 1e-9) || !near(uy, pts[i][1], 1e-9)) roundOk = 0;
            // logical dimensions: 0/180 are W x H, 90/270 are H x W.
            double maxLx = (rots[ri] == 90 || rots[ri] == 270) ? H : W;
            double maxLy = (rots[ri] == 90 || rots[ri] == 270) ? W : H;
            if (tx < -1e-9 || tx > maxLx + 1e-9 || ty < -1e-9 || ty > maxLy + 1e-9) roundOk = 0;
        }
    }
    CHECK("natural->logical->natural round trip and logical bounds for all 4 rotations", roundOk);

    // Window-space model of SpringBoard overlays: fixed portrait window, point == natural point in every rotation.
    int naturalModeOk = 1;
    for (int ri = 0; ri < 4; ri++) {
        double ax = 0, ay = 0;
        tg_window_to_natural(TGWindowModeNatural, rots[ri], W, H, 333.0, 777.0, &ax, &ay);
        if (!near(ax, 333.0, 1e-9) || !near(ay, 777.0, 1e-9)) naturalModeOk = 0;
    }
    CHECK("natural window: window point maps to the same natural point in every rotation", naturalModeOk);

    // Rotating-window model: touch coordinates rotate with the UI but the natural point (and square hit) stays put.
    const TGCircle circle = {345.0, 789.0, 24.0};
    int rotatedOk = 1;
    for (int ri = 0; ri < 4; ri++) {
        double wx = 0, wy = 0, ax = 0, ay = 0;
        tg_natural_to_logical(rots[ri], W, H, 345.0, 789.0, &wx, &wy);
        tg_window_to_natural(TGWindowModeRotated, rots[ri], W, H, wx, wy, &ax, &ay);
        if (!near(ax, 345.0, 1e-9) || !near(ay, 789.0, 1e-9)) rotatedOk = 0;
        // the center hits; 30 pt away (half side 24) does not; the corner (+20,+20) is inside the square.
        if (!tg_hit_any(&circle, 1, ax, ay)) rotatedOk = 0;
        double offx = 0, offy = 0, bx = 0, by = 0;
        tg_natural_to_logical(rots[ri], W, H, 345.0 + 30.0, 789.0, &offx, &offy);
        tg_window_to_natural(TGWindowModeRotated, rots[ri], W, H, offx, offy, &bx, &by);
        if (tg_hit_any(&circle, 1, bx, by)) rotatedOk = 0;
        tg_natural_to_logical(rots[ri], W, H, 345.0 + 20.0, 789.0 + 20.0, &offx, &offy);
        tg_window_to_natural(TGWindowModeRotated, rots[ri], W, H, offx, offy, &bx, &by);
        if (!tg_hit_any(&circle, 1, bx, by)) rotatedOk = 0;
    }
    CHECK("rotating window: the same physical LCD spot maps to the same natural square hit (center/corner inside, outside passes) in all 4 rotations", rotatedOk);

    CHECK("tg_window_mode: portrait bounds are natural, swapped bounds are rotated, landscape-shaped fallback",
          tg_window_mode(810, 1080, 810, 1080) == TGWindowModeNatural &&
          tg_window_mode(1080, 810, 810, 1080) == TGWindowModeRotated &&
          tg_window_mode(1080.3, 810.2, 810, 1080) == TGWindowModeRotated &&
          tg_window_mode(800, 1000, 810, 1080) == TGWindowModeNatural &&
          tg_window_mode(0, 0, 810, 1080) == TGWindowModeNatural);
    // Invalid rotation in a natural window is harmless; in a rotated window it falls back to identity.
    double ax = 0, ay = 0;
    tg_window_to_natural(TGWindowModeRotated, -1, W, H, 10, 20, &ax, &ay);
    CHECK("tg_window_to_natural with unsupported rotation falls back to identity", near(ax, 10, 1e-9) && near(ay, 20, 1e-9));
}

static void test_hit(void) {
    const TGCircle c1 = {200.0, 300.0, 24.0};
    CHECK("square hit: center", tg_circle_contains(&c1, 200.0, 300.0) == 1);
    CHECK("square hit: inside", tg_circle_contains(&c1, 210.0, 310.0) == 1);
    CHECK("square hit: edges and boundary absorb (x±r, y±r)", tg_circle_contains(&c1, 224.0, 300.0) == 1 &&
          tg_circle_contains(&c1, 176.0, 300.0) == 1 && tg_circle_contains(&c1, 200.0, 324.0) == 1 && tg_circle_contains(&c1, 200.0, 276.0) == 1);
    CHECK("square hit: corners are inside the absorption square (old circle behavior removed)", tg_circle_contains(&c1, 224.0, 324.0) == 1 &&
          tg_circle_contains(&c1, 176.0, 276.0) == 1 && tg_circle_contains(&c1, 215.0, 315.0) == 1);
    CHECK("square miss: just outside an edge/corner passes through", tg_circle_contains(&c1, 224.01, 300.0) == 0 &&
          tg_circle_contains(&c1, 200.0, 324.01) == 0 && tg_circle_contains(&c1, 224.01, 324.01) == 0);
    CHECK("square miss: far outside", tg_circle_contains(&c1, 500.0, 500.0) == 0);
    const TGCircle bad = {200.0, 300.0, 0.0};
    const TGCircle neg = {200.0, 300.0, -5.0};
    const TGCircle nan = {NAN, 300.0, 10.0};
    const TGCircle inf = {200.0, INFINITY, 10.0};
    CHECK("invalid squares (r=0, r<0, NaN, Inf) never hit", !tg_circle_contains(&bad, 200, 300) && !tg_circle_contains(&neg, 200, 300) && !tg_circle_contains(&nan, 200, 300) && !tg_circle_contains(&inf, 200, 300));
    CHECK("square hit: NaN/Inf point never hits", !tg_hit_any(&c1, 1, NAN, 300.0) && !tg_hit_any(&c1, 1, 200.0, INFINITY));

    const TGCircle list[3] = {{100.0, 100.0, 20.0}, {500.0, 600.0, 30.0}, {900.0, 200.0, 15.0}};
    CHECK("multi-square: inside/corner of each configured square is absorbed", tg_hit_any(list, 3, 100, 100) == 1 &&
          tg_hit_any(list, 3, 120, 120) == 1 && tg_hit_any(list, 3, 515, 615) == 1 && tg_hit_any(list, 3, 915, 215) == 1);
    CHECK("multi-square: between squares and just outside an edge pass through", tg_hit_any(list, 3, 300, 300) == 0 &&
          tg_hit_any(list, 3, 0, 0) == 0 && tg_hit_any(list, 3, 121, 100) == 0 && tg_hit_any(list, 3, 500, 631) == 0);
    CHECK("empty square list never blocks (full pass-through)", tg_hit_any(list, 0, 100, 100) == 0 && tg_hit_any(NULL, 5, 100, 100) == 0);

    // End-to-end hit test through the window-coordinate conversion in both window models.
    const TGCircle guard = {405.0, 540.0, 20.0};
    double insideX = 0, insideY = 0, outsideX = 0, outsideY = 0, nx = 0, ny = 0;
    tg_window_to_natural(TGWindowModeNatural, 90, 810, 1080, 405.0 + 15.0, 540.0, &insideX, &insideY);
    tg_window_to_natural(TGWindowModeNatural, 90, 810, 1080, 405.0 + 25.0, 540.0, &outsideX, &outsideY);
    CHECK("natural window hit test: inside square and its corner absorb, just outside passes", tg_hit_any(&guard, 1, insideX, insideY) == 1 &&
          tg_hit_any(&guard, 1, 405.0 + 19.0, 540.0 + 19.0) == 1 && tg_hit_any(&guard, 1, outsideX, outsideY) == 0);
    int rotHitOk = 1;
    const int rots[4] = {0, 90, 180, 270};
    for (int i = 0; i < 4; i++) {
        tg_natural_to_logical(rots[i], 810, 1080, 418.0, 540.0, &nx, &ny);
        tg_window_to_natural(TGWindowModeRotated, rots[i], 810, 1080, nx, ny, &insideX, &insideY);
        if (!tg_hit_any(&guard, 1, insideX, insideY)) rotHitOk = 0;
        tg_natural_to_logical(rots[i], 810, 1080, 430.0, 540.0, &nx, &ny);
        tg_window_to_natural(TGWindowModeRotated, rots[i], 810, 1080, nx, ny, &outsideX, &outsideY);
        if (tg_hit_any(&guard, 1, outsideX, outsideY)) rotHitOk = 0;
    }
    CHECK("rotating window hit test: inside square absorbs, outside passes in all 4 rotations", rotHitOk);

    TGCircle v = {5000.0, -50.0, 0.2};
    tg_validate_circle(&v, 810, 1080);
    CHECK("tg_validate_circle clamps center/radius into the natural screen", near(v.x, 810, 1e-9) && near(v.y, 0, 1e-9) && near(v.r, 4.0, 1e-9));
    TGCircle v2 = {NAN, 400.0, INFINITY};
    tg_validate_circle(&v2, 810, 1080);
    CHECK("tg_validate_circle replaces non-finite values safely", tg_point_valid(v2.x, v2.y) && tg_point_valid(v2.r, 0) && v2.r >= 4.0 && v2.x >= 0.0 && v2.x <= 810.0);

    CHECK("tg_candidate_radius: base floor, spread padding (+6), clamp",
          near(tg_candidate_radius(3.0, 24.0, 6.0, 160.0), 24.0, 1e-9) &&
          near(tg_candidate_radius(20.0, 24.0, 6.0, 160.0), 26.0, 1e-9) &&
          near(tg_candidate_radius(400.0, 24.0, 6.0, 160.0), 160.0, 1e-9) &&
          near(tg_candidate_radius(0.0, 1.0, 6.0, 160.0), 6.0, 1e-9));
}

static void test_clustering(void) {
    TGPoint pts[64];
    TGCluster out[TG_MAX_CLUSTERS];
    int n = 0;

    CHECK("clustering: empty/NULL input returns 0 clusters", tg_cluster_points(NULL, 0, 24, 3, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS) == 0 && tg_cluster_points(pts, 0, 24, 3, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS) == 0);

    // Two hotspots: 7 taps around (200, 300), 4 taps around (600, 800), interleaved.
    const double a[7][2] = {{200, 300}, {203, 298}, {197, 303}, {201, 305}, {198, 297}, {204, 301}, {199, 299}};
    const double b[4][2] = {{600, 800}, {605, 802}, {596, 797}, {601, 804}};
    n = 0;
    for (int i = 0; i < 7; i++) { pts[n].x = a[i][0]; pts[n].y = a[i][1]; n++; if (i < 4) { pts[n].x = b[i][0]; pts[n].y = b[i][1]; n++; } }
    int k = tg_cluster_points(pts, n, 24.0, 2, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
    CHECK("clustering: two hotspots -> 2 clusters sorted by count descending", k == 2 && out[0].count == 7 && out[1].count == 4);
    if (k == 2) {
        CHECK("clustering: hotspot A centroid/spread accurate", near(out[0].x, 200.2857142857, 1e-6) && near(out[0].y, 300.4285714286, 1e-6) && out[0].spread > 2.0 && out[0].spread < 8.0);
        CHECK("clustering: hotspot B centroid/spread accurate", near(out[1].x, 600.5, 1e-6) && near(out[1].y, 800.75, 1e-6) && out[1].spread > 2.0 && out[1].spread < 8.0);
    }
    int k5 = tg_cluster_points(pts, n, 24.0, 5, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
    CHECK("clustering: minCount threshold filters weaker clusters", k5 == 1 && out[0].count == 7);
    int k1 = tg_cluster_points(pts, n, 24.0, 1, 1, out, TG_MAX_CLUSTERS);
    CHECK("clustering: maxClusters caps results", k1 == 1 && out[0].count == 7);
    int kcap = tg_cluster_points(pts, n, 24.0, 1, TG_MAX_CLUSTERS, out, 1);
    CHECK("clustering: maxOut caps written results", kcap == 1 && out[0].count == 7);
    int kall = tg_cluster_points(pts, n, 24.0, 1, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
    CHECK("clustering: minCount 1 keeps both hotspots", kall == 2);

    // Merge pass: [0, 21, 10, 15] with radius 20 splits greedily then merges (centroids 5 and 18 are 13 <= 15 apart).
    TGPoint mergePts[4] = {{0, 0}, {21, 0}, {10, 0}, {15, 0}};
    int km = tg_cluster_points(mergePts, 4, 20.0, 1, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
    CHECK("clustering: split greedy clusters within the merge radius are merged", km == 1 && out[0].count == 4);
    if (km == 1) {
        CHECK("clustering: merged centroid and spread are exact", near(out[0].x, 11.5, 1e-9) && near(out[0].y, 0.0, 1e-9) && near(out[0].spread, 11.5, 1e-9));
    }

    // Noise / single taps are filtered by the default minCount 3.
    TGPoint noise[8] = {{10, 10}, {300, 300}, {700, 100}, {50, 900}, {400, 500}, {750, 1000}, {120, 700}, {800, 50}};
    CHECK("clustering: isolated single taps are filtered out by minCount", tg_cluster_points(noise, 8, 24.0, 3, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS) == 0);
    CHECK("clustering: minCount 1 reports isolated taps sorted deterministically",
          tg_cluster_points(noise, 8, 24.0, 1, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS) == 8 && out[0].count == 1 && out[1].count == 1);

    // Non-finite points are ignored.
    TGPoint badPts[6] = {{NAN, 10}, {10, INFINITY}, {500, 500}, {502, 499}, {499, 501}, {501, 502}};
    int kb = tg_cluster_points(badPts, 6, 24.0, 2, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
    CHECK("clustering: non-finite points are ignored", kb == 1 && out[0].count == 4 && near(out[0].x, 500.5, 1e-9) && near(out[0].y, 500.5, 1e-9));

    // Orientation independence of detection: the same physical taps seen through all four window rotations
    // (rotating-window model) must cluster to the same natural hotspot.
    const double nat[8][2] = {{345, 789}, {347, 786}, {342, 791}, {349, 790}, {344, 793}, {346, 784}, {341, 788}, {348, 792}};
    int orientOk = 1;
    const int rots[4] = {0, 90, 180, 270};
    for (int ri = 0; ri < 4; ri++) {
        TGPoint rec[8];
        for (int i = 0; i < 8; i++) {
            double wx = 0, wy = 0, nx = 0, ny = 0;
            tg_natural_to_logical(rots[ri], 810, 1080, nat[i][0], nat[i][1], &wx, &wy);
            tg_window_to_natural(TGWindowModeRotated, rots[ri], 810, 1080, wx, wy, &nx, &ny);
            rec[i].x = nx; rec[i].y = ny;
        }
        int ko = tg_cluster_points(rec, 8, 24.0, 3, TG_MAX_CLUSTERS, out, TG_MAX_CLUSTERS);
        if (ko != 1 || out[0].count != 8 || !near(out[0].x, 345.25, 1e-6) || !near(out[0].y, 789.125, 1e-6)) orientOk = 0;
    }
    CHECK("clustering: the same physical taps cluster identically in all 4 orientations", orientOk);
}

static void test_recording(void) {
    // Same tap seen by hitTest and touchesBegan / sendEvent hook within a few ms at the same spot: de-duplicated.
    CHECK("recording: same point within 50 ms and 3 pt is a duplicate",
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.010, 346.0, 789.5, 0.05, 3.0) == 1);
    CHECK("recording: duplicate window expires (a later tap at the same spot is a new point)",
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.060, 345.0, 789.0, 0.05, 3.0) == 0 &&
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.051, 345.0, 789.0, 0.05, 3.0) == 0);
    CHECK("recording: another spot is never merged even within the window",
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.010, 350.0, 789.0, 0.05, 3.0) == 0 &&
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.010, 345.0, 800.0, 0.05, 3.0) == 0);
    CHECK("recording: last point in the future / invalid values / zero window never match",
          tg_is_duplicate_point(345.0, 789.0, 100.000, 99.990, 345.0, 789.0, 0.05, 3.0) == 0 &&
          tg_is_duplicate_point(NAN, 789.0, 100.000, 100.010, 345.0, 789.0, 0.05, 3.0) == 0 &&
          tg_is_duplicate_point(345.0, 789.0, 100.000, 100.010, 345.0, 789.0, 0.0, 3.0) == 0);
    // Window -> natural -> dedupe: the same tap reported in two different window coordinate systems (e.g. a
    // rotated recording window and a natural event) still maps to one natural point.
    double ax = 0, ay = 0, bx = 0, by = 0;
    tg_natural_to_logical(90, 810, 1080, 345.0, 789.0, &ax, &ay);
    tg_window_to_natural(TGWindowModeRotated, 90, 810, 1080, ax, ay, &bx, &by);
    CHECK("recording: window-converted point matches the natural point so duplicates collapse",
          near(bx, 345.0, 1e-9) && near(by, 789.0, 1e-9) && tg_is_duplicate_point(345.0, 789.0, 10.0, 10.02, bx, by, 0.05, 3.0) == 1);
}

static void test_blocker_fill(void) {
    const double W = 810.0, H = 1080.0;
    const TGCircle c = {624.0, 64.0, 160.0};
    TGBlockerRect br;
    int ok = tg_blocker_rect(&c, (int)TGWindowModeNatural, 0, W, H, &br);
    CHECK("blocker: center+half-side converts to an exact square window frame/display rect (x±r, y±r, no margin)",
          ok == 1 && near(br.frameX, 624.0 - 160.0, 1e-9) && near(br.frameY, 64.0 - 160.0, 1e-9) &&
          near(br.frameW, 320.0, 1e-9) && near(br.frameH, 320.0, 1e-9) &&
          near(br.centerX, 160.0, 1e-9) && near(br.centerY, 160.0, 1e-9) && near(br.halfSize, 160.0, 1e-9));
    CHECK("blocker: local square hit test absorbs the whole rect including edges and corners, rejects outside",
          tg_block_local_hit(160.0, 160.0, 320.0, 320.0) == 1 &&
          tg_block_local_hit(0.0, 160.0, 320.0, 320.0) == 1 && tg_block_local_hit(320.0, 160.0, 320.0, 320.0) == 1 &&
          tg_block_local_hit(160.0, 0.0, 320.0, 320.0) == 1 && tg_block_local_hit(160.0, 320.0, 320.0, 320.0) == 1 &&
          tg_block_local_hit(0.0, 0.0, 320.0, 320.0) == 1 && tg_block_local_hit(320.0, 320.0, 320.0, 320.0) == 1 &&
          tg_block_local_hit(319.0, 319.0, 320.0, 320.0) == 1 &&
          tg_block_local_hit(-0.01, 160.0, 320.0, 320.0) == 0 && tg_block_local_hit(320.01, 160.0, 320.0, 320.0) == 0 &&
          tg_block_local_hit(160.0, -0.01, 320.0, 320.0) == 0 && tg_block_local_hit(160.0, 320.01, 320.0, 320.0) == 0);
    CHECK("blocker: invalid squares / degenerate local rects / non-finite points are skipped (fail-safe)",
          tg_blocker_rect(NULL, 0, 0, W, H, &br) == 0 &&
          tg_blocker_rect(&c, 0, 0, W, H, NULL) == 0 &&
          tg_block_local_hit(5.0, 5.0, 0.0, 0.0) == 0 &&
          tg_block_local_hit(5.0, 5.0, 10.0, -1.0) == 0 &&
          tg_block_local_hit(NAN, 5.0, 100.0, 100.0) == 0 && tg_block_local_hit(5.0, 5.0, INFINITY, 100.0) == 0);

    // Rotation: the natural square's blocker window moves to the logical position and the local square/corners still
    // convert back to the same natural square in all 4 orientations (orientation-independent physical blocking).
    const int rots[4] = {0, 90, 180, 270};
    int rotOk = 1;
    for (int i = 0; i < 4; i++) {
        TGBlockerRect rb;
        if (!tg_blocker_rect(&c, (int)TGWindowModeRotated, rots[i], W, H, &rb)) { rotOk = 0; continue; }
        double wantX = 0, wantY = 0, gotX = 0, gotY = 0;
        tg_natural_to_logical(rots[i], W, H, c.x, c.y, &wantX, &wantY);
        // local center -> window point -> natural point must equal the natural square center
        double wx = rb.frameX + rb.centerX, wy = rb.frameY + rb.centerY;
        tg_window_to_natural(TGWindowModeRotated, rots[i], W, H, wx, wy, &gotX, &gotY);
        if (!near(wx, wantX, 1e-9) || !near(wy, wantY, 1e-9) || !near(gotX, c.x, 1e-9) || !near(gotY, c.y, 1e-9)) rotOk = 0;
        if (!tg_block_local_hit(rb.centerX + 10.0, rb.centerY, rb.frameW, rb.frameH)) rotOk = 0;
        if (tg_block_local_hit(rb.centerX + 200.0, rb.centerY, rb.frameW, rb.frameH)) rotOk = 0;
        // local corner (0,0) -> window point -> natural point must be the natural square's top-left corner (x-r,y-r)
        double cwx = rb.frameX, cwy = rb.frameY, cnx = 0, cny = 0;
        tg_window_to_natural(TGWindowModeRotated, rots[i], W, H, cwx, cwy, &cnx, &cny);
        double lcX = 0, lcY = 0;
        tg_natural_to_logical(rots[i], W, H, c.x, c.y, &lcX, &lcY);
        if (!near(cwx, lcX - c.r, 1e-9) || !near(cwy, lcY - c.r, 1e-9) ||
            !near(fabs(cnx - c.x), c.r, 1e-6) || !near(fabs(cny - c.y), c.r, 1e-6)) rotOk = 0;
    }
    CHECK("blocker: rotated windows place the square at the logical center/corners and keep the same natural square hit in all 4 rotations", rotOk);

    // Multiple squares: each has its own filled window; corners are inside, just outside/other squares do not hit.
    const TGCircle cs[2] = {{624.0, 64.0, 160.0}, {64.0, 210.0, 180.0}};
    TGBlockerRect a, b;
    int two = tg_blocker_rect(&cs[0], (int)TGWindowModeNatural, 0, W, H, &a) &&
              tg_blocker_rect(&cs[1], (int)TGWindowModeNatural, 0, W, H, &b);
    CHECK("blocker: multiple squares produce independent filled windows (corners hit, just outside misses)",
          two && !(a.frameX == b.frameX && a.frameY == b.frameY) &&
          tg_block_local_hit(a.centerX, a.centerY, a.frameW, a.frameH) == 1 &&
          tg_block_local_hit(b.centerX, b.centerY, b.frameW, b.frameH) == 1 &&
          tg_block_local_hit(0.0, 0.0, a.frameW, a.frameH) == 1 &&
          tg_block_local_hit(a.frameW, a.frameH, a.frameW, a.frameH) == 1 &&
          tg_block_local_hit(a.centerX + a.halfSize + 1.0, a.centerY, a.frameW, a.frameH) == 0 &&
          tg_block_local_hit(b.centerX + b.halfSize + 1.0, b.centerY, b.frameW, b.frameH) == 0 &&
          tg_hit_any(cs, 2, a.frameX + a.centerX, a.frameY + a.centerY) == 1 &&
          tg_hit_any(cs, 2, b.frameX + b.centerX, b.frameY + b.centerY) == 1 &&
          tg_hit_any(cs, 2, a.frameX + a.centerX + cs[0].r + 1.0, a.frameY + a.centerY) == 0);
}

int main(void) {
    test_rotation();
    test_hit();
    test_clustering();
    test_recording();
    test_blocker_fill();
    printf("TouchGuard core host tests: %d passed, %d failed\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
