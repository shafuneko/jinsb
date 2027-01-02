// test_touchinject_core.c - host tests for jinsb/TouchInjectCore.c (coordinate conversion, phase masks,
// call-frame packing for the SpringBoard IOHIDEventCreate* calls).
// Compiled and run by tools/test_touchinject.js (and so by tools/test_knivesesp.js in CI).
#include "TouchInjectCore.h"

#include <math.h>
#include <stdint.h>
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
    return isfinite(a) && isfinite(b) && d <= eps;
}

static uint64_t read_x(const uint8_t *frame, int reg) {
    uint64_t v = 0;
    memcpy(&v, TI_FRAME_X(frame, reg), sizeof v);
    return v;
}
static uint64_t read_q(const uint8_t *frame, int reg) {
    uint64_t v = 0;
    memcpy(&v, TI_FRAME_Q(frame, reg), sizeof v);
    return v;
}
static double read_qd(const uint8_t *frame, int reg) {
    uint64_t v = read_q(frame, reg);
    double d = 0;
    memcpy(&d, &v, sizeof d);
    return d;
}
static uint64_t read_stack(const uint8_t *frame, int slot) {
    uint64_t v = 0;
    memcpy(&v, TI_FRAME_STACK(frame, slot), sizeof v);
    return v;
}

static void test_rotation_and_conversion(void) {
    CHECK("ti_norm_rotation accepts 0/90/180/270 and normalises multiples of 360",
          ti_norm_rotation(0) == 0 && ti_norm_rotation(90) == 90 && ti_norm_rotation(180) == 180 &&
          ti_norm_rotation(270) == 270 && ti_norm_rotation(360) == 0 && ti_norm_rotation(-90) == 270 &&
          ti_norm_rotation(450) == 90);
    CHECK("ti_norm_rotation rejects auto (-1) and non-multiples of 90",
          ti_norm_rotation(-1) == -1 && ti_norm_rotation(45) == -1 && ti_norm_rotation(91) == -1);

    const double W = 834.0, H = 1194.0;       // iPad13,4 natural portrait points
    double nx = 0, ny = 0;
    ti_logical_to_natural(90, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 90 = (naturalW - ly, lx)", near(nx, W - 200, 1e-9) && near(ny, 100, 1e-9));
    ti_logical_to_natural(270, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 270 = (ly, naturalH - lx)", near(nx, 200, 1e-9) && near(ny, H - 100, 1e-9));
    ti_logical_to_natural(180, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 180 = (naturalW - lx, naturalH - ly)", near(nx, W - 100, 1e-9) && near(ny, H - 200, 1e-9));
    ti_logical_to_natural(0, W, H, 100, 200, &nx, &ny);
    CHECK("logical->natural 0 is the identity", near(nx, 100, 1e-9) && near(ny, 200, 1e-9));

    int roundOk = 1;
    const int rots[4] = {0, 90, 180, 270};
    const double pts[6][2] = {{0, 0}, {834, 0}, {0, 1194}, {834, 1194}, {123.5, 987.25}, {401.25, 233.75}};
    for (int ri = 0; ri < 4; ri++) {
        for (int i = 0; i < 6; i++) {
            double tx = 0, ty = 0, ux = 0, uy = 0;
            ti_natural_to_logical(rots[ri], W, H, pts[i][0], pts[i][1], &tx, &ty);
            ti_logical_to_natural(rots[ri], W, H, tx, ty, &ux, &uy);
            if (!near(ux, pts[i][0], 1e-9) || !near(uy, pts[i][1], 1e-9)) roundOk = 0;
            double maxLx = (rots[ri] == 90 || rots[ri] == 270) ? H : W;
            double maxLy = (rots[ri] == 90 || rots[ri] == 270) ? W : H;
            if (tx < -1e-9 || tx > maxLx + 1e-9 || ty < -1e-9 || ty > maxLy + 1e-9) roundOk = 0;
        }
    }
    CHECK("natural <-> logical round trips in all 4 rotations inside the logical bounds", roundOk);

    double lw = 0, lh = 0;
    ti_logical_size(90, W, H, &lw, &lh);
    CHECK("logical size swaps for landscape (iPad13,4 landscape = 1194 x 834)",
          near(lw, 1194.0, 1e-9) && near(lh, 834.0, 1e-9));
    ti_logical_size(0, W, H, &lw, &lh);
    CHECK("logical size portrait = natural size (834 x 1194)",
          near(lw, 834.0, 1e-9) && near(lh, 1194.0, 1e-9));

    TiConversion c;
    memset(&c, 0, sizeof c);
    int rc = ti_convert_point(597.0, 417.0, TI_SPACE_UPRIGHT, 90, 834.0, 1194.0, &c);
    CHECK("iPad landscape upright center (597,417) -> natural (417,597) -> raw (0.5,0.5)",
          rc == TI_OK && near(c.uprightX, 597.0, 1e-9) && near(c.uprightY, 417.0, 1e-9) &&
          near(c.naturalX, 417.0, 1e-9) && near(c.naturalY, 597.0, 1e-9) &&
          near(c.rawX, 0.5, 1e-9) && near(c.rawY, 0.5, 1e-9) &&
          near(c.uprightW, 1194.0, 1e-9) && near(c.uprightH, 834.0, 1e-9) && c.rotation == 90);

    rc = ti_convert_point(0.0, 0.0, TI_SPACE_UPRIGHT, 90, 834.0, 1194.0, &c);
    CHECK("landscape 90 upright top-left (0,0) -> natural top-right (834,0) -> raw (1,0)",
          rc == TI_OK && near(c.naturalX, 834.0, 1e-9) && near(c.naturalY, 0.0, 1e-9) &&
          near(c.rawX, 1.0, 1e-9) && near(c.rawY, 0.0, 1e-9));

    // iPhone 17: 402 x 874 natural, landscape right rotation 270 -> upright 874 x 402.
    rc = ti_convert_point(437.0, 201.0, TI_SPACE_UPRIGHT, 270, 402.0, 874.0, &c);
    CHECK("iPhone17 landscape 270 upright center (437,201) -> natural (201,437) -> raw (0.5,0.5)",
          rc == TI_OK && near(c.uprightW, 874.0, 1e-9) && near(c.uprightH, 402.0, 1e-9) &&
          near(c.naturalX, 201.0, 1e-9) && near(c.naturalY, 437.0, 1e-9) &&
          near(c.rawX, 0.5, 1e-9) && near(c.rawY, 0.5, 1e-9));

    rc = ti_convert_point(100.0, 200.0, TI_SPACE_NATURAL, 90, 834.0, 1194.0, &c);
    CHECK("natural input (100,200) at 90 -> upright (200, naturalW-100=734) and raw (100/834, 200/1194)",
          rc == TI_OK && near(c.uprightX, 200.0, 1e-9) && near(c.uprightY, 734.0, 1e-9) &&
          near(c.naturalX, 100.0, 1e-9) && near(c.naturalY, 200.0, 1e-9) &&
          near(c.rawX, 100.0 / 834.0, 1e-9) && near(c.rawY, 200.0 / 1194.0, 1e-9));

    rc = ti_convert_point(0.25, 0.75, TI_SPACE_NORMALIZED, 90, 834.0, 1194.0, &c);
    CHECK("normalized (0.25,0.75) is 0..1 of the upright display -> logical (298.5,625.5)",
          rc == TI_OK && near(c.uprightX, 0.25 * 1194.0, 1e-9) && near(c.uprightY, 0.75 * 834.0, 1e-9) &&
          near(c.naturalX, 834.0 - 0.75 * 834.0, 1e-9) && near(c.naturalY, 0.25 * 1194.0, 1e-9) &&
          near(c.rawX, 0.25, 1e-9) && near(c.rawY, 0.25, 1e-9));

    rc = ti_convert_point(1200.0, 10.0, TI_SPACE_UPRIGHT, 90, 834.0, 1194.0, &c);
    CHECK("upright point outside the display is rejected with TI_ERR_RANGE", rc == TI_ERR_RANGE);
    rc = ti_convert_point(900.0, 10.0, TI_SPACE_UPRIGHT, 0, 834.0, 1194.0, &c);
    CHECK("portrait upright x > naturalW is rejected", rc == TI_ERR_RANGE);
    rc = ti_convert_point(1.5, 0.5, TI_SPACE_NORMALIZED, 0, 834.0, 1194.0, &c);
    CHECK("normalized > 1 is rejected", rc == TI_ERR_RANGE);
    rc = ti_convert_point(NAN, 0.5, TI_SPACE_UPRIGHT, 0, 834.0, 1194.0, &c);
    CHECK("NaN input is rejected with TI_ERR_NONFINITE", rc == TI_ERR_NONFINITE);
    rc = ti_convert_point(INFINITY, 0.5, TI_SPACE_UPRIGHT, 0, 834.0, 1194.0, &c);
    CHECK("Inf input is rejected with TI_ERR_NONFINITE", rc == TI_ERR_NONFINITE);
    rc = ti_convert_point(10.0, 10.0, TI_SPACE_UPRIGHT, 0, 0.0, 0.0, &c);
    CHECK("degenerate geometry is rejected with TI_ERR_ARG", rc == TI_ERR_ARG);
    rc = ti_convert_point(10.0, 10.0, 99, 0, 834.0, 1194.0, &c);
    CHECK("unknown space is rejected with TI_ERR_SPACE", rc == TI_ERR_SPACE);
    rc = ti_convert_point(10.0, 10.0, TI_SPACE_UPRIGHT, 0, 834.0, 1194.0, NULL);
    CHECK("NULL conversion output is rejected", rc == TI_ERR_ARG);
    rc = ti_convert_point(0.0, 0.0, TI_SPACE_UPRIGHT, 90, 834.0, 1194.0, &c);
    CHECK("corner point (0,0) is accepted (inclusive bounds)",
          rc == TI_OK && near(c.rawX, 1.0, 1e-9) && near(c.rawY, 0.0, 1e-9));
    rc = ti_convert_point(0.5, 0.5, TI_SPACE_NORMALIZED, -1, 834.0, 1194.0, &c);
    CHECK("unknown rotation (-1 / auto) falls back to rotation 0",
          rc == TI_OK && c.rotation == 0 && near(c.rawX, 0.5, 1e-9) && near(c.rawY, 0.5, 1e-9));

    CHECK("space names round trip (upright / natural / normalized + aliases)",
          ti_space_from_string("upright") == TI_SPACE_UPRIGHT && ti_space_from_string("natural") == TI_SPACE_NATURAL &&
          ti_space_from_string("normalized") == TI_SPACE_NORMALIZED && ti_space_from_string("logical") == TI_SPACE_UPRIGHT &&
          ti_space_from_string("nope") == -1 && ti_space_from_string(NULL) == -1 &&
          !strcmp(ti_space_name(TI_SPACE_UPRIGHT), "upright") && !strcmp(ti_space_name(TI_SPACE_NORMALIZED), "normalized"));

    CHECK("phase names round trip (down / move / up / cancel + alias drag)",
          ti_phase_from_string("down") == TI_PHASE_DOWN && ti_phase_from_string("move") == TI_PHASE_MOVE &&
          ti_phase_from_string("drag") == TI_PHASE_MOVE && ti_phase_from_string("up") == TI_PHASE_UP &&
          ti_phase_from_string("cancel") == TI_PHASE_CANCEL && ti_phase_from_string("bogus") == -1 &&
          !strcmp(ti_phase_name(TI_PHASE_UP), "up"));

    CHECK("api names: 3 active candidates + aliases + auto (-1); bks_send is permanently disabled (-2)",
          ti_api_from_string("iohid_local") == TI_API_IOHID_LOCAL && ti_api_from_string("iohid_sb") == TI_API_IOHID_SB &&
          ti_api_from_string("sb_enqueue") == TI_API_SB_ENQUEUE &&
          ti_api_from_string("bks_send") == TI_API_DISABLED && ti_api_from_string("bks") == TI_API_DISABLED &&
          ti_api_from_string("bkks") == TI_API_DISABLED && ti_api_from_string("bks_focused") == TI_API_DISABLED &&
          ti_api_from_string("auto") == -1 && ti_api_from_string("local") == TI_API_IOHID_LOCAL &&
          ti_api_from_string("sb") == TI_API_IOHID_SB && ti_api_from_string("unknown-api") == -1 &&
          !strcmp(ti_api_name(TI_API_IOHID_LOCAL), "iohid_local") && !strcmp(ti_api_name(TI_API_IOHID_SB), "iohid_sb") &&
          !strcmp(ti_api_name(TI_API_SB_ENQUEUE), "sb_enqueue") && !strcmp(ti_api_name(TI_API_DISABLED), "bks_send") &&
          TI_API_COUNT == 3);
    CHECK("auto order is exactly iohid_local -> iohid_sb (sb_enqueue experimental is not an auto candidate)",
          TI_AUTO_API_COUNT == 2 && ti_auto_api_order(0) == TI_API_IOHID_LOCAL && ti_auto_api_order(1) == TI_API_IOHID_SB &&
          ti_auto_api_order(2) == -1 && ti_auto_api_order(-1) == -1 &&
          ti_api_is_auto_candidate(TI_API_IOHID_LOCAL) && ti_api_is_auto_candidate(TI_API_IOHID_SB) &&
          !ti_api_is_auto_candidate(TI_API_SB_ENQUEUE) && !ti_api_is_auto_candidate(TI_API_DISABLED));
}

static void test_window_mode_and_capture(void) {
    CHECK("ti_window_mode natural bounds 834x1194 / rotated bounds 1194x834",
          ti_window_mode(834.0, 1194.0, 834.0, 1194.0) == TI_WINDOW_NATURAL &&
          ti_window_mode(1194.0, 834.0, 834.0, 1194.0) == TI_WINDOW_ROTATED);
    CHECK("ti_window_mode aspect fallback for odd bounds",
          ti_window_mode(1000.0, 500.0, 834.0, 1194.0) == TI_WINDOW_ROTATED &&
          ti_window_mode(500.0, 1000.0, 834.0, 1194.0) == TI_WINDOW_NATURAL);
    double nx = 0, ny = 0;
    ti_window_to_natural(TI_WINDOW_NATURAL, 90, 834.0, 1194.0, 100.0, 200.0, &nx, &ny);
    CHECK("natural window point -> natural point is the identity", near(nx, 100.0, 1e-9) && near(ny, 200.0, 1e-9));
    ti_window_to_natural(TI_WINDOW_ROTATED, 90, 834.0, 1194.0, 100.0, 200.0, &nx, &ny);
    CHECK("rotated window point -> natural point uses logical_to_natural",
          near(nx, 834.0 - 200.0, 1e-9) && near(ny, 100.0, 1e-9));

    // Regression of the iOS 27.2.1 device report: the test view is a small window at natural frame
    // (349,487,136,220) (upright box 220x136 at centre (597,417), iPad13,4 landscape rot=90).
    // -[UITouch locationInView:nil] returned the window-LOCAL centre (68,110). Without the window frame
    // origin that converted to upright (110,766) (the observed wrong lastPoint); adding the origin gives
    // natural (417,597) and upright (597,417), exactly the injected centre.
    double ux = 0, uy = 0, lx = 0, ly = 0;
    ti_natural_to_logical(90, 834.0, 1194.0, 68.0, 110.0, &lx, &ly);
    CHECK("regression: old window-local (68,110) without frame origin gives the observed wrong upright (110,766)",
          near(lx, 110.0, 1e-9) && near(ly, 766.0, 1e-9));
    ti_window_local_to_natural(TI_WINDOW_NATURAL, 90, 834.0, 1194.0, 349.0, 487.0, 68.0, 110.0, &nx, &ny, &ux, &uy);
    CHECK("natural-mode small test window: local (68,110) + frame origin (349,487) -> natural (417,597), upright (597,417)",
          near(nx, 417.0, 1e-9) && near(ny, 597.0, 1e-9) && near(ux, 597.0, 1e-9) && near(uy, 417.0, 1e-9));
    ti_window_local_to_natural(TI_WINDOW_ROTATED, 90, 834.0, 1194.0, 487.0, 349.0, 110.0, 68.0, &nx, &ny, &ux, &uy);
    CHECK("rotated-mode small test window: local (110,68) + frame origin (487,349) -> upright (597,417), natural (417,597)",
          near(ux, 597.0, 1e-9) && near(uy, 417.0, 1e-9) && near(nx, 417.0, 1e-9) && near(ny, 597.0, 1e-9));
}

static void test_test_view_coordinates(void) {
    const double natW = 834.0, natH = 1194.0;
    const int rots[4] = {0, 90, 180, 270};
    int roundOk = 1, insideOk = 1, rawOk = 1;
    // Simulate test_tap at the centre and near the four corners of the 220x136 upright test box on
    // iPad13,4 in every rotation, for both possible SpringBoard window coordinate spaces.
    const double offs[5][2] = {{0, 0}, {-100, -58}, {100, -58}, {-100, 58}, {100, 58}};
    for (int ri = 0; ri < 4; ri++) {
        for (int mode = 0; mode < 2; mode++) {
            double lw = 0, lh = 0;
            ti_logical_size(rots[ri], natW, natH, &lw, &lh);
            double cx = lw / 2.0, cy = lh / 2.0;
            double bw = 220.0, bh = 136.0;
            double nrx = 0, nry = 0;
            ti_logical_to_natural(rots[ri], natW, natH, cx, cy, &nrx, &nry);
            double fw = bw, fh = bh;
            double winCX = cx, winCY = cy;
            if (mode == TI_WINDOW_NATURAL) {
                winCX = nrx; winCY = nry;
                if (rots[ri] == 90 || rots[ri] == 270) { fw = bh; fh = bw; }
            }
            double frameX = winCX - fw / 2.0, frameY = winCY - fh / 2.0;
            for (int i = 0; i < 5; i++) {
                double ox = 0, oy = 0;
                ti_clamp_test_offset(offs[i][0], offs[i][1], bw, bh, 10.0, &ox, &oy);
                double tx = cx + ox, ty = cy + oy;
                TiConversion c;
                if (ti_convert_point(tx, ty, TI_SPACE_UPRIGHT, rots[ri], natW, natH, &c) != TI_OK) { roundOk = 0; continue; }
                // raw HID normalized -> natural point (what the digitizer delivers)
                double delivNX = c.rawX * natW, delivNY = c.rawY * natH;
                if (!near(delivNX, c.naturalX, 1e-9) || !near(delivNY, c.naturalY, 1e-9)) rawOk = 0;
                double localX = 0, localY = 0;
                if (mode == TI_WINDOW_NATURAL) {
                    localX = delivNX - frameX; localY = delivNY - frameY;
                } else {
                    localX = tx - frameX; localY = ty - frameY;
                }
                if (localX < -1e-6 || localY < -1e-6 || localX > fw + 1e-6 || localY > fh + 1e-6) insideOk = 0;
                double rnx = 0, rny = 0, rux = 0, ruy = 0;
                ti_window_local_to_natural((TiWindowMode)mode, rots[ri], natW, natH, frameX, frameY, localX, localY,
                                           &rnx, &rny, &rux, &ruy);
                if (!near(rnx, c.naturalX, 1e-6) || !near(rny, c.naturalY, 1e-6) ||
                    !near(rux, tx, 1e-6) || !near(ruy, ty, 1e-6)) roundOk = 0;
            }
        }
    }
    CHECK("test view tap points (centre + 4 corners) round-trip upright -> raw -> window-local -> upright in rotations 0/90/180/270 and both window modes", roundOk);
    CHECK("test view tap points stay inside the small test window bounds (natural and rotated coordinate spaces)", insideOk);
    CHECK("raw HID normalized coordinates deliver exactly the intended natural point (DPR-independent logical points)", rawOk);

    // iPhone 17 landscape (402x874 natural, rot=270, upright 874x402), natural window: local centre (68,110)
    // with frame origin (201-68=133, 437-110=327) must recover upright (437,201).
    double nx = 0, ny = 0, ux = 0, uy = 0;
    ti_window_local_to_natural(TI_WINDOW_NATURAL, 270, 402.0, 874.0, 133.0, 327.0, 68.0, 110.0, &nx, &ny, &ux, &uy);
    CHECK("iPhone17 landscape 270 natural test window centre -> upright (437,201), natural (201,437)",
          near(ux, 437.0, 1e-9) && near(uy, 201.0, 1e-9) && near(nx, 201.0, 1e-9) && near(ny, 437.0, 1e-9));

    // Offset clamping inside the 220x136 test rectangle with a 10 pt margin.
    double ox = 99, oy = 99;
    ti_clamp_test_offset(0, 0, 220.0, 136.0, 10.0, &ox, &oy);
    CHECK("ti_clamp_test_offset keeps centre (0,0) unchanged", near(ox, 0.0, 1e-9) && near(oy, 0.0, 1e-9));
    ti_clamp_test_offset(-100, -58, 220.0, 136.0, 10.0, &ox, &oy);
    CHECK("ti_clamp_test_offset allows corner offsets up to width/2-margin = 100 and height/2-margin = 58",
          near(ox, -100.0, 1e-9) && near(oy, -58.0, 1e-9));
    ti_clamp_test_offset(999, -999, 220.0, 136.0, 10.0, &ox, &oy);
    CHECK("ti_clamp_test_offset clamps far offsets to (100,-58)", near(ox, 100.0, 1e-9) && near(oy, -58.0, 1e-9));
    ti_clamp_test_offset(NAN, INFINITY, 220.0, 136.0, 10.0, &ox, &oy);
    CHECK("ti_clamp_test_offset treats NaN/Inf as 0", near(ox, 0.0, 1e-9) && near(oy, 0.0, 1e-9));

    double px = 0, py = 0;
    ti_drag_point(-60, 0, 60, 20, 0, 4, &px, &py);
    CHECK("ti_drag_point index 0 = start", near(px, -60.0, 1e-9) && near(py, 0.0, 1e-9));
    ti_drag_point(-60, 0, 60, 20, 2, 4, &px, &py);
    CHECK("ti_drag_point midpoint = (0,10)", near(px, 0.0, 1e-9) && near(py, 10.0, 1e-9));
    ti_drag_point(-60, 0, 60, 20, 4, 4, &px, &py);
    CHECK("ti_drag_point index count = end", near(px, 60.0, 1e-9) && near(py, 20.0, 1e-9));
    ti_drag_point(-60, 0, 60, 20, 9, 4, &px, &py);
    CHECK("ti_drag_point clamps index to count", near(px, 60.0, 1e-9) && near(py, 20.0, 1e-9));
    // 4 steps produce 4 distinct move points from (-60,0) to (60,0): -30, 0, 30, 60.
    int distinctOk = 1;
    for (int i = 1; i <= 4; i++) {
        ti_drag_point(-60, 0, 60, 0, i, 4, &px, &py);
        if (!near(px, -60.0 + 30.0 * i, 1e-9) || !near(py, 0.0, 1e-9)) distinctOk = 0;
    }
    CHECK("test_drag 4 steps produce distinct move points (-30, 0, 30, 60)", distinctOk);
}

static void test_phase_masks_and_validation(void) {
    CHECK("finger ids 0..7 are valid, -1 / 8 are rejected",
          ti_finger_valid(0) && ti_finger_valid(7) && !ti_finger_valid(-1) && !ti_finger_valid(8));
    CHECK("duration clamp: default 30, 1..5000, NaN/<=0 -> 30",
          near(ti_clamp_duration(0.0), 30.0, 1e-9) && near(ti_clamp_duration(-5.0), 30.0, 1e-9) &&
          near(ti_clamp_duration(NAN), 30.0, 1e-9) && near(ti_clamp_duration(INFINITY), 30.0, 1e-9) &&
          near(ti_clamp_duration(0.2), 1.0, 1e-9) && near(ti_clamp_duration(30.0), 30.0, 1e-9) &&
          near(ti_clamp_duration(1000.0), 1000.0, 1e-9) && near(ti_clamp_duration(999999.0), 5000.0, 1e-9));

    CHECK("down: hand mask Touch(2) range=0 touch=1; finger mask Range|Touch(3) range=1 touch=1",
          ti_hand_event_mask(TI_PHASE_DOWN) == 2 && ti_finger_event_mask(TI_PHASE_DOWN) == 3 &&
          ti_hand_range(TI_PHASE_DOWN) == 0 && ti_hand_touch(TI_PHASE_DOWN) == 1 &&
          ti_finger_range(TI_PHASE_DOWN) == 1 && ti_finger_touch(TI_PHASE_DOWN) == 1);
    CHECK("move: hand mask Position(4) touch=1; finger mask Position(4) range=1 touch=1",
          ti_hand_event_mask(TI_PHASE_MOVE) == 4 && ti_finger_event_mask(TI_PHASE_MOVE) == 4 &&
          ti_hand_range(TI_PHASE_MOVE) == 0 && ti_hand_touch(TI_PHASE_MOVE) == 1 &&
          ti_finger_range(TI_PHASE_MOVE) == 1 && ti_finger_touch(TI_PHASE_MOVE) == 1);
    CHECK("up: hand mask Touch(2) touch=0; finger mask Touch(2) range=0 touch=0 (reference injection style)",
          ti_hand_event_mask(TI_PHASE_UP) == 2 && ti_finger_event_mask(TI_PHASE_UP) == 2 &&
          ti_hand_range(TI_PHASE_UP) == 0 && ti_hand_touch(TI_PHASE_UP) == 0 &&
          ti_finger_range(TI_PHASE_UP) == 0 && ti_finger_touch(TI_PHASE_UP) == 0);
    CHECK("cancel: up-like with cancel bit 0x80 on the finger mask, touch=0",
          ti_hand_event_mask(TI_PHASE_CANCEL) == 2 && ti_finger_event_mask(TI_PHASE_CANCEL) == (3u | 0x80u) &&
          ti_hand_touch(TI_PHASE_CANCEL) == 0 && ti_finger_range(TI_PHASE_CANCEL) == 0 && ti_finger_touch(TI_PHASE_CANCEL) == 0);
    CHECK("sender/field constants match Cmd.m finger(): 0x8000000817319372, 0xB0019, 4, 0xB0014, 0xB0015",
          TI_SENDER_ID_TOUCH_PANEL == 0x8000000817319372ULL && TI_FIELD_BUILTIN == 0x000B0019u &&
          TI_FIELD_LEGACY_BUILTIN == 4u && TI_FIELD_MAJOR_RADIUS == 0x000B0014u &&
          TI_FIELD_MINOR_RADIUS == 0x000B0015u && near(TI_FINGER_RADIUS, 0.04, 1e-12));
}

static void test_frame_packing(void) {
    uint8_t ff[TI_FRAME_SIZE];
    memset(ff, 0xAA, sizeof ff);
    ti_pack_finger_frame(ff, 0x1122334455667788ULL, 2u, 5u, 3u, 0.25, 0.75, 0.01, 0.02, 0.03, 1, 1, 0u);
    CHECK("finger frame x0..x4 = alloc 0, ts, index, identity, eventMask",
          read_x(ff, 0) == 0 && read_x(ff, 1) == 0x1122334455667788ULL && read_x(ff, 2) == 2u &&
          read_x(ff, 3) == 5u && read_x(ff, 4) == 3u);
    CHECK("finger frame q0..q4 at +0x50 with 16-byte slots = x, y, z, tipPressure, twist",
          (TI_FRAME_Q(ff, 0) - ff) == 0x50 && (TI_FRAME_Q(ff, 1) - ff) == 0x60 &&
          (TI_FRAME_Q(ff, 2) - ff) == 0x70 && (TI_FRAME_Q(ff, 3) - ff) == 0x80 &&
          (TI_FRAME_Q(ff, 4) - ff) == 0x90 && (TI_FRAME_STACK(ff, 0) - ff) == 0xE0 &&
          (TI_FRAME_STACK(ff, 1) - ff) == 0xE8 &&
          near(read_qd(ff, 0), 0.25, 1e-12) && near(read_qd(ff, 1), 0.75, 1e-12) &&
          near(read_qd(ff, 2), 0.01, 1e-12) && near(read_qd(ff, 3), 0.02, 1e-12) && near(read_qd(ff, 4), 0.03, 1e-12));
    CHECK("finger frame x5..x7 = range, touch, options; x8 slot stays zero",
          read_x(ff, 5) == 1u && read_x(ff, 6) == 1u && read_x(ff, 7) == 0u && read_x(ff, 8) == 0u);

    memset(ff, 0, sizeof ff);
    ti_pack_finger_frame(ff, 7ULL, 1u, 3u, 4u, 0.5, 0.5, 0.0, 0.0, 0.0, 1, 0, 0u);
    CHECK("finger frame up/move flags: range=1 touch=0 are separate bytes in x5 / x6",
          read_x(ff, 5) == 1u && read_x(ff, 6) == 0u && read_x(ff, 7) == 0u);

    uint8_t pf[TI_FRAME_SIZE + TI_STACK_SIZE];
    memset(pf, 0xAA, sizeof pf);
    ti_pack_parent_frame(pf, 0x0102030405060708ULL, 3u, 0u, 1u, 2u, 0u, 0.1, 0.2, 0.3, 0.4, 0.5, 0, 1, 0u);
    CHECK("parent frame x0..x6 = alloc 0, ts, transducerType, index, identity, eventMask, buttonMask",
          read_x(pf, 0) == 0 && read_x(pf, 1) == 0x0102030405060708ULL && read_x(pf, 2) == 3u &&
          read_x(pf, 3) == 0u && read_x(pf, 4) == 1u && read_x(pf, 5) == 2u && read_x(pf, 6) == 0u);
    CHECK("parent frame q0..q4 = x, y, z, tipPressure, barrelPressure",
          near(read_qd(pf, 0), 0.1, 1e-12) && near(read_qd(pf, 1), 0.2, 1e-12) &&
          near(read_qd(pf, 2), 0.3, 1e-12) && near(read_qd(pf, 3), 0.4, 1e-12) && near(read_qd(pf, 4), 0.5, 1e-12));
    CHECK("parent frame x7 = range, stack[0] (+0xE0) = touch, stack[1] (+0xE8) = options",
          read_x(pf, 7) == 0u && read_stack(pf, 0) == 1u && read_stack(pf, 1) == 0u &&
          near(read_qd(pf, 5), 0.0, 1e-12));

    memset(pf, 0, sizeof pf);
    ti_pack_parent_frame(pf, 9ULL, 3u, 0u, 1u, 2u, 0u, 0.5, 0.5, 0.0, 0.0, 0.0, 1, 0, 0u);
    CHECK("parent frame range=1 lands in x7, touch=0 in stack[0]",
          read_x(pf, 7) == 1u && read_stack(pf, 0) == 0u);
}

static void test_residual_and_cleanup_helpers(void) {
    // Residual-down detection: a finger down longer than thresholdMs (default 5000 ms) is residual.
    CHECK("ti_finger_is_residual: down 2 s / threshold 5 s is not residual; 5.1 s is residual",
          ti_finger_is_residual(10.0, 12.0, 5000.0) == 0 && ti_finger_is_residual(10.0, 15.0, 5000.0) == 0 &&
          ti_finger_is_residual(10.0, 15.1, 5000.0) == 1);
    CHECK("ti_finger_is_residual: cleared finger (downAt <= 0), non-finite and clock skew are not residual",
          ti_finger_is_residual(0.0, 100.0, 5000.0) == 0 && ti_finger_is_residual(-1.0, 100.0, 5000.0) == 0 &&
          ti_finger_is_residual(NAN, 100.0, 5000.0) == 0 && ti_finger_is_residual(10.0, 5.0, 5000.0) == 0 &&
          ti_finger_is_residual(INFINITY, 100.0, 5000.0) == 0);
    CHECK("ti_finger_is_residual: invalid threshold falls back to TI_RESIDUAL_DOWN_MS (5000 ms)",
          TI_RESIDUAL_DOWN_MS == 5000.0 && ti_finger_is_residual(1.0, 5.0, 0.0) == 0 &&
          ti_finger_is_residual(1.0, 6.1, -1.0) == 1 && ti_finger_is_residual(1.0, 6.1, NAN) == 1);

    // cancel-all enumerates all 8 synthetic finger ids.
    int ids[TI_MAX_FINGERS];
    for (int i = 0; i < TI_MAX_FINGERS; i++) ids[i] = -1;
    CHECK("ti_cancel_all_finger_ids fills ids 0..7 (TI_MAX_FINGERS = 8) and returns 8",
          ti_cancel_all_finger_ids(ids, TI_MAX_FINGERS) == 8 && TI_MAX_FINGERS == 8);
    int idsOk = 1;
    for (int i = 0; i < TI_MAX_FINGERS; i++) if (ids[i] != i) idsOk = 0;
    CHECK("ti_cancel_all_finger_ids values are 0,1,2,3,4,5,6,7", idsOk);
    int small[3] = {-1, -1, -1};
    CHECK("ti_cancel_all_finger_ids respects max and NULL/0 safely",
          ti_cancel_all_finger_ids(small, 3) == 3 && small[0] == 0 && small[1] == 1 && small[2] == 2 &&
          ti_cancel_all_finger_ids(NULL, 8) == 0 && ti_cancel_all_finger_ids(ids, 0) == 0);

    // Up-guarantee truth table used by tap/drag cleanup after failed primary phases.
    CHECK("ti_phase_needs_release: clean down+up -> 0; up failure -> 1; attempted down failure -> 1; pre-flight validation error -> 0",
          ti_phase_needs_release(1, 1, 1) == 0 && ti_phase_needs_release(1, 0, 1) == 1 &&
          ti_phase_needs_release(0, 0, 1) == 1 && ti_phase_needs_release(0, 0, 0) == 0 &&
          ti_phase_needs_release(0, 1, 0) == 0);

    // Multi-finger cancel: every finger id 0..7 has a distinct index/identity and the cancel/up masks
    // have range=0 touch=0 so the cleanup releases rather than presses.
    int framesOk = 1;
    for (int id = 0; id < TI_MAX_FINGERS; id++) {
        uint8_t f[TI_FRAME_SIZE];
        ti_pack_finger_frame(f, 100ULL, (uint32_t)(id + 1), (uint32_t)(id + 3), ti_finger_event_mask(TI_PHASE_CANCEL),
                             0.5, 0.5, 0.0, 0.0, 0.0, ti_finger_range(TI_PHASE_CANCEL), ti_finger_touch(TI_PHASE_CANCEL), 0);
        if (read_x(f, 2) != (uint64_t)(id + 1) || read_x(f, 3) != (uint64_t)(id + 3) ||
            read_x(f, 4) != (uint64_t)ti_finger_event_mask(TI_PHASE_CANCEL) ||
            read_x(f, 5) != 0u || read_x(f, 6) != 0u) framesOk = 0;
        ti_pack_finger_frame(f, 101ULL, (uint32_t)(id + 1), (uint32_t)(id + 3), ti_finger_event_mask(TI_PHASE_UP),
                             0.5, 0.5, 0.0, 0.0, 0.0, ti_finger_range(TI_PHASE_UP), ti_finger_touch(TI_PHASE_UP), 0);
        if (read_x(f, 5) != 0u || read_x(f, 6) != 0u) framesOk = 0;
    }
    CHECK("multi-finger cancel/up: ids 0..7 map to index 1..8 / identity 3..10 with range=0 touch=0 and cancel bit 0x80", framesOk);
    CHECK("digitizer event mask constants include Identity bit 0x20 (used by parent hand EventMask 0x23)",
          TI_DIGITIZER_EVENT_RANGE == 0x01u && TI_DIGITIZER_EVENT_TOUCH == 0x02u &&
          TI_DIGITIZER_EVENT_POSITION == 0x04u && TI_DIGITIZER_EVENT_IDENTITY == 0x20u &&
          (TI_DIGITIZER_EVENT_RANGE | TI_DIGITIZER_EVENT_TOUCH | TI_DIGITIZER_EVENT_IDENTITY) == 0x23u);

    // Simulated continuous taps (10x down -> up) and error paths:
    //  - successful taps clear downAt each time -> never residual;
    //  - an error after down (up missing) is detected as residual after the threshold and is cleared by
    //    the emergency release / cancel-all reset.
    double downAt = 0.0;
    int continuousOk = 1;
    for (int i = 0; i < 10; i++) {
        double tDown = 100.0 + i * 0.1;
        downAt = tDown;                                       // down succeeded
        if (ti_finger_is_residual(downAt, tDown + 0.03, 5000.0) != 0) continuousOk = 0;
        if (ti_phase_needs_release(1, 1, 1) != 0) continuousOk = 0;
        downAt = 0.0;                                         // up succeeded
        if (ti_finger_is_residual(downAt, tDown + 0.03, 5000.0) != 0) continuousOk = 0;
    }
    CHECK("continuous taps (10x down/up) never leave a residual down", continuousOk);
    downAt = 200.0;                                           // down succeeded, up failed
    CHECK("failed up: stale finger becomes residual after 5 s and needs release",
          ti_phase_needs_release(1, 0, 1) == 1 && ti_finger_is_residual(downAt, 204.0, 5000.0) == 0 &&
          ti_finger_is_residual(downAt, 205.1, 5000.0) == 1);
    downAt = 0.0;                                             // emergency cancel/up or cancel-all reset
    CHECK("emergency release / cancel-all reset clears the residual flag",
          ti_finger_is_residual(downAt, 205.1, 5000.0) == 0);
}

static void test_reserved_ids_and_physical_tracker(void) {
    CHECK("reserved finger ids: TapSpam=5, AutoAim=6, Extra=7 with distinct index/identity pairs (6/8, 7/9, 8/10)",
          TI_FINGER_ID_TAPSPAM == 5 && TI_FINGER_ID_AUTOAIM == 6 && TI_FINGER_ID_EXTRA == 7 &&
          TI_FINGER_ID_TAPSPAM != TI_FINGER_ID_AUTOAIM &&
          ti_finger_index(5) == 6 && ti_finger_identity(5) == 8 &&
          ti_finger_index(6) == 7 && ti_finger_identity(6) == 9 &&
          ti_finger_index(7) == 8 && ti_finger_identity(7) == 10 &&
          !strcmp(ti_finger_role_name(5), "tapspam") && !strcmp(ti_finger_role_name(6), "autoaim") &&
          !strcmp(ti_finger_role_name(7), "extra") && !strcmp(ti_finger_role_name(0), "default"));
    CHECK("synthetic fingerprint matching: ids 0..7 map uniquely, physical pairs (1,1)/(2,1)/(5,5)/(99,99) are not synthetic",
          ti_synthetic_finger_matches(1, 3) == 0 && ti_synthetic_finger_matches(2, 4) == 1 &&
          ti_synthetic_finger_matches(6, 8) == 5 && ti_synthetic_finger_matches(7, 9) == 6 &&
          ti_synthetic_finger_matches(8, 10) == 7 &&
          ti_synthetic_finger_matches(1, 1) == -1 && ti_synthetic_finger_matches(2, 1) == -1 &&
          ti_synthetic_finger_matches(5, 5) == -1 && ti_synthetic_finger_matches(99, 99) == -1);

    TiPhysicalTracker t;
    ti_physical_init(&t);
    CHECK("physical tracker init: inactive, count 0, zero counters", !ti_physical_active(&t) && ti_physical_count(&t) == 0 && t.adds == 0);
    CHECK("physical finger down (index 1 identity 1) adds active physical finger",
          ti_physical_update(&t, 1, 1, 1, 1, 0) == TI_PHYS_ADDED && ti_physical_count(&t) == 1 && ti_physical_active(&t) && t.adds == 1);
    CHECK("physical move (range/touch 1) updates without duplicate entry",
          ti_physical_update(&t, 1, 1, 1, 1, 0) == TI_PHYS_UPDATED && ti_physical_count(&t) == 1 && t.updates == 1);
    CHECK("second physical finger adds (count 2)",
          ti_physical_update(&t, 2, 2, 1, 1, 0) == TI_PHYS_ADDED && ti_physical_count(&t) == 2);
    CHECK("synthetic AutoAim down (index 7 identity 9) and TapSpam down (index 6 identity 8) are ignored and counted (physical count stays 2)",
          ti_physical_update(&t, 7, 9, 1, 1, 0) == TI_PHYS_IGNORED_SYNTHETIC &&
          ti_physical_update(&t, 6, 8, 1, 1, 0) == TI_PHYS_IGNORED_SYNTHETIC &&
          ti_physical_count(&t) == 2 && t.ignoredSynthetic == 2);
    CHECK("synthetic move/up/cancel samples are ignored too (no physical added/removed)",
          ti_physical_update(&t, 7, 9, 1, 1, 0) == TI_PHYS_IGNORED_SYNTHETIC &&
          ti_physical_update(&t, 7, 9, 0, 0, 0) == TI_PHYS_IGNORED_SYNTHETIC &&
          ti_physical_update(&t, 6, 8, 0, 0, 1) == TI_PHYS_IGNORED_SYNTHETIC &&
          ti_physical_count(&t) == 2 && t.adds == 2 && t.removes == 0);
    CHECK("physical finger up removes that finger and active stays true while another physical finger is down",
          ti_physical_update(&t, 1, 1, 0, 0, 0) == TI_PHYS_REMOVED && ti_physical_count(&t) == 1 &&
          ti_physical_active(&t) && t.removes == 1);
    uint32_t oi[4] = {0}, oid[4] = {0};
    int n = ti_physical_snapshot(&t, oi, oid, 4);
    CHECK("physical snapshot reports remaining pair (2,2) and copies bounded count",
          n == 1 && oi[0] == 2 && oid[0] == 2 && ti_physical_snapshot(&t, oi, oid, 0) == 0);
    CHECK("physical cancel removes last finger -> inactive, count 0",
          ti_physical_update(&t, 2, 2, 0, 1, 1) == TI_PHYS_REMOVED && ti_physical_count(&t) == 0 && !ti_physical_active(&t));
    CHECK("unknown up and hand event (0,0) are ignored without changing state",
          ti_physical_update(&t, 9, 9, 0, 0, 0) == TI_PHYS_IGNORED_INVALID &&
          ti_physical_update(&t, 0, 0, 1, 1, 0) == TI_PHYS_IGNORED_INVALID && ti_physical_count(&t) == 0);
    // Simultaneous physical + synthetic stress: 4 physical fingers, synthetic AutoAim/TapSpam storms.
    ti_physical_init(&t);
    for (uint32_t k = 1; k <= 4; k++) {
        if (ti_physical_update(&t, k, k, 1, 1, 0) != TI_PHYS_ADDED) CHECK("add physical finger", 0);
    }
    for (int i = 0; i < 60; i++) {
        ti_physical_update(&t, 7, 9, 1, 1, 0);
        ti_physical_update(&t, 6, 8, 1, 1, 0);
    }
    CHECK("4 physical fingers + 120 synthetic AutoAim/TapSpam samples: physical count stays 4, all synthetic ignored",
          ti_physical_count(&t) == 4 && ti_physical_active(&t) && t.ignoredSynthetic == 120 && t.adds == 4 && t.removes == 0);
    CHECK("physical fingers release one by one; active only clears after the last",
          ti_physical_update(&t, 1, 1, 0, 0, 0) == TI_PHYS_REMOVED && ti_physical_active(&t) &&
          ti_physical_update(&t, 2, 2, 0, 0, 0) == TI_PHYS_REMOVED && ti_physical_active(&t) &&
          ti_physical_update(&t, 3, 3, 0, 0, 0) == TI_PHYS_REMOVED && ti_physical_active(&t) &&
          ti_physical_update(&t, 4, 4, 0, 0, 0) == TI_PHYS_REMOVED && !ti_physical_active(&t));
    // Boundary: 16 physical slots, 17th ignored without overflow.
    ti_physical_init(&t);
    int fullOk = 1;
    for (uint32_t k = 1; k <= TI_PHYS_MAX_FINGERS; k++) {
        if (ti_physical_update(&t, k + 20, k + 30, 1, 1, 0) != TI_PHYS_ADDED) fullOk = 0;
    }
    CHECK("physical tracker bound: 16 fingers stored, 17th rejected safely (count stays 16)",
          fullOk && ti_physical_count(&t) == TI_PHYS_MAX_FINGERS &&
          ti_physical_update(&t, 99, 99, 1, 1, 0) == TI_PHYS_IGNORED_INVALID && ti_physical_count(&t) == TI_PHYS_MAX_FINGERS);
}

int main(void) {
    test_rotation_and_conversion();
    test_window_mode_and_capture();
    test_test_view_coordinates();
    test_phase_masks_and_validation();
    test_frame_packing();
    test_residual_and_cleanup_helpers();
    test_reserved_ids_and_physical_tracker();
    printf("%d passed, %d failed\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
