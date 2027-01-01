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

    CHECK("api names: 4 candidates in order + aliases + auto (-1)",
          ti_api_from_string("iohid_local") == TI_API_IOHID_LOCAL && ti_api_from_string("iohid_sb") == TI_API_IOHID_SB &&
          ti_api_from_string("sb_enqueue") == TI_API_SB_ENQUEUE && ti_api_from_string("bks_send") == TI_API_BKS_SEND &&
          ti_api_from_string("auto") == -1 && ti_api_from_string("local") == TI_API_IOHID_LOCAL &&
          ti_api_from_string("sb") == TI_API_IOHID_SB && ti_api_from_string("unknown-api") == -1 &&
          !strcmp(ti_api_name(TI_API_IOHID_LOCAL), "iohid_local") && !strcmp(ti_api_name(TI_API_IOHID_SB), "iohid_sb") &&
          !strcmp(ti_api_name(TI_API_SB_ENQUEUE), "sb_enqueue") && !strcmp(ti_api_name(TI_API_BKS_SEND), "bks_send"));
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
    CHECK("up: hand mask Touch(2) touch=0; finger mask 3 range=0 touch=0",
          ti_hand_event_mask(TI_PHASE_UP) == 2 && ti_finger_event_mask(TI_PHASE_UP) == 3 &&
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

int main(void) {
    test_rotation_and_conversion();
    test_window_mode_and_capture();
    test_phase_masks_and_validation();
    test_frame_packing();
    printf("%d passed, %d failed\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
