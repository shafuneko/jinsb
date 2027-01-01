// test_tapspam_core.c - host tests for jinsb/TapSpamCore.c (config, random tap points in the button shape,
// rate/tolerance/jitter scheduling, long-press/drag/spam state machine, stats).
// Compiled and run by tools/test_tapspam.js (and so by tools/test_knivesesp.js in CI).
#include "TapSpamCore.h"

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
    return isfinite(a) && isfinite(b) && d <= eps;
}

static void test_config(void) {
    TspConfig c;
    tsp_config_defaults(&c);
    CHECK("defaults: size 72, circle, opacity .65, longPress 250, base 15, max 25, tol 20%, hold 15, jitter 1, drag 12, maxHold 0",
          near(c.buttonSizePt, 72.0, 1e-9) && c.shape == TSP_SHAPE_CIRCLE && near(c.opacity, 0.65, 1e-9) &&
          near(c.longPressDelayMs, 250.0, 1e-9) && near(c.baseRateHz, 15.0, 1e-9) && near(c.maxRateHz, 25.0, 1e-9) &&
          near(c.rateTolerancePct, 20.0, 1e-9) && near(c.tapHoldMs, 15.0, 1e-9) && near(c.jitterMs, 1.0, 1e-9) &&
          near(c.dragThresholdPt, 12.0, 1e-9) && near(c.maxHoldMs, 0.0, 1e-9));
    CHECK("shape names round trip (circle / rounded / square + aliases; unknown -1)",
          tsp_shape_from_string("circle") == TSP_SHAPE_CIRCLE && tsp_shape_from_string("rounded") == TSP_SHAPE_ROUNDED &&
          tsp_shape_from_string("square") == TSP_SHAPE_SQUARE && tsp_shape_from_string("rect") == TSP_SHAPE_SQUARE &&
          tsp_shape_from_string("unknown") == -1 && !strcmp(tsp_shape_name(TSP_SHAPE_CIRCLE), "circle") &&
          !strcmp(tsp_shape_name(TSP_SHAPE_ROUNDED), "rounded") && !strcmp(tsp_shape_name(TSP_SHAPE_SQUARE), "square"));

    TspConfig k;
    tsp_config_defaults(&k);
    k.buttonSizePt = 10; k.opacity = 5; k.longPressDelayMs = 1; k.baseRateHz = 1; k.maxRateHz = 100;
    k.rateTolerancePct = 200; k.tapHoldMs = 0; k.jitterMs = 99; k.dragThresholdPt = 0; k.maxHoldMs = 999999; k.shape = 77;
    tsp_config_clamp(&k);
    CHECK("clamp lower/upper: size 44..240, opacity .15..1, longPress 50..3000, base 5..30, max<=40, tol<=50, hold>=1, jitter<=10, drag>=4, maxHold<=60000, invalid shape->circle",
          near(k.buttonSizePt, 44.0, 1e-9) && near(k.opacity, 1.0, 1e-9) && near(k.longPressDelayMs, 50.0, 1e-9) &&
          near(k.baseRateHz, 5.0, 1e-9) && near(k.maxRateHz, 40.0, 1e-9) && near(k.rateTolerancePct, 50.0, 1e-9) &&
          near(k.tapHoldMs, 1.0, 1e-9) && near(k.jitterMs, 10.0, 1e-9) && near(k.dragThresholdPt, 4.0, 1e-9) &&
          near(k.maxHoldMs, 60000.0, 1e-9) && k.shape == TSP_SHAPE_CIRCLE);
    tsp_config_defaults(&k);
    k.buttonSizePt = 999; k.opacity = 0; k.longPressDelayMs = 99999; k.baseRateHz = 100; k.maxRateHz = 1;
    k.rateTolerancePct = -5; k.tapHoldMs = 9999; k.jitterMs = -1; k.dragThresholdPt = 999; k.maxHoldMs = -5;
    tsp_config_clamp(&k);
    CHECK("clamp upper/lower2: size 240, opacity .15, longPress 3000, base 30, max raised to base 30, tol 0, hold 200, jitter 0, drag 50, maxHold 0",
          near(k.buttonSizePt, 240.0, 1e-9) && near(k.opacity, 0.15, 1e-9) && near(k.longPressDelayMs, 3000.0, 1e-9) &&
          near(k.baseRateHz, 30.0, 1e-9) && near(k.maxRateHz, 30.0, 1e-9) && near(k.rateTolerancePct, 0.0, 1e-9) &&
          near(k.tapHoldMs, 200.0, 1e-9) && near(k.jitterMs, 0.0, 1e-9) && near(k.dragThresholdPt, 50.0, 1e-9) &&
          near(k.maxHoldMs, 0.0, 1e-9));
    CHECK("maxRateHz is always clamped to >= baseRateHz (base 20, max 10 -> max 20)",
          (tsp_config_defaults(&k), k.baseRateHz = 20.0, k.maxRateHz = 10.0, tsp_config_clamp(&k), near(k.maxRateHz, 20.0, 1e-9)));
}

static void test_rates(void) {
    TspConfig c;
    tsp_config_defaults(&c);                       // base 15, max 25, tol 20, jitter 1
    double lo = tsp_rate_lower_hz(&c), hi = tsp_rate_upper_hz(&c);
    CHECK("default rate band: lower 12 Hz (15*0.8), upper 18 Hz (15*1.2, below max 25)", near(lo, 12.0, 1e-9) && near(hi, 18.0, 1e-9));
    int inBand = 1, varied = 0, minmaxOk = 1;
    double first = -1, last = -1;
    double rates[64];
    int n = 0;
    for (int iu = 0; iu <= 7; iu++) {
        for (int iv = 0; iv <= 7; iv++) {
            double ms = tsp_next_interval_ms(&c, iu / 7.0, iv / 7.0);
            double hz = 1000.0 / ms;
            if (hz < lo - 1e-9 || hz > hi + 1e-9 || hz > 25.0 + 1e-9) inBand = 0;
            if (n < 64) rates[n++] = hz;
            if (n == 1) first = ms;
            last = ms;
        }
    }
    for (int i = 0; i < n; i++) if (i && !near(rates[i], rates[0], 1e-9)) varied = 1;
    TspSummary s; tsp_summarize(rates, n, &s);
    if (s.min < lo - 1e-9 || s.max > hi + 1e-9) minmaxOk = 0;
    CHECK("default tolerance 20%: every sampled interval keeps rate inside [12,18] Hz and <= maxRateHz 25 (64 samples)", inBand);
    CHECK("default tolerance 20%: interval samples are not a fixed interval (varied, stddev > 0.5 Hz, min/max within band)",
          varied && s.count == n && s.stddev > 0.5 && minmaxOk && !near(first, last, 1e-6));

    c.rateTolerancePct = 0.0; c.jitterMs = 3.0;
    int fixedOk = 1;
    for (int iu = 0; iu <= 4; iu++) for (int iv = 0; iv <= 4; iv++) {
        double ms = tsp_next_interval_ms(&c, iu / 4.0, iv / 4.0);
        if (!near(ms, 1000.0 / 15.0, 1e-9)) fixedOk = 0;
    }
    CHECK("tolerance 0%: band collapses to base (15 Hz -> 66.667 ms) for every u/jitter sample (jitter stays inside band)", fixedOk);

    c.rateTolerancePct = 30.0; c.maxRateHz = 15.0; c.baseRateHz = 15.0; c.jitterMs = 1.0;
    lo = tsp_rate_lower_hz(&c); hi = tsp_rate_upper_hz(&c);
    int capOk = (near(lo, 10.5, 1e-9) && near(hi, 15.0, 1e-9));
    for (int iu = 0; iu <= 10; iu++) {
        double hz = 1000.0 / tsp_next_interval_ms(&c, iu / 10.0, 0.0);
        if (hz < 10.5 - 1e-9 || hz > 15.0 + 1e-9) capOk = 0;
    }
    CHECK("maxRateHz == base (15) with tolerance 30%: rates only in [10.5, 15.0], never above the 15 Hz cap", capOk);

    c.baseRateHz = 30.0; c.maxRateHz = 40.0; c.rateTolerancePct = 50.0; c.jitterMs = 1.0;
    lo = tsp_rate_lower_hz(&c); hi = tsp_rate_upper_hz(&c);
    int highOk = (near(lo, 15.0, 1e-9) && near(hi, 40.0, 1e-9));
    for (int iu = 0; iu <= 20; iu++) {
        double hz = 1000.0 / tsp_next_interval_ms(&c, iu / 20.0, 0.5);
        if (hz < 15.0 - 1e-9 || hz > 40.0 + 1e-9) highOk = 0;
    }
    CHECK("base 30 Hz + tolerance 50% (45 Hz) is capped by maxRateHz 40: band [15, 40] Hz", highOk);

    c.baseRateHz = 10.0; c.maxRateHz = 12.0; c.rateTolerancePct = 50.0; c.jitterMs = 0.0;
    lo = tsp_rate_lower_hz(&c); hi = tsp_rate_upper_hz(&c);
    int partialCap = (near(lo, 5.0, 1e-9) && near(hi, 12.0, 1e-9));
    for (int iu = 0; iu <= 20; iu++) {
        double hz = 1000.0 / tsp_next_interval_ms(&c, iu / 20.0, 0.0);
        if (hz < 5.0 - 1e-9 || hz > 12.0 + 1e-9) partialCap = 0;
    }
    CHECK("base 10 Hz + tolerance 50% with maxRateHz 12: upper band capped at 12, lower stays 5", partialCap);

    // Hold jitter: default 15 ms ±1.5 ms, never below 1 ms.
    tsp_config_defaults(&c);
    double holdMin = 1e9, holdMax = -1e9;
    for (int i = 0; i <= 20; i++) {
        double h = tsp_next_hold_ms(&c, i / 20.0);
        if (h < holdMin) holdMin = h;
        if (h > holdMax) holdMax = h;
    }
    CHECK("tapHoldMs 15 ms: hold samples vary inside [13.5, 16.5] ms", near(holdMin, 13.5, 1e-9) && near(holdMax, 16.5, 1e-9));
    c.tapHoldMs = 1.0;
    holdMin = 1e9; holdMax = -1e9;
    for (int i = 0; i <= 20; i++) {
        double h = tsp_next_hold_ms(&c, i / 20.0);
        if (h < holdMin) holdMin = h;
        if (h > holdMax) holdMax = h;
    }
    CHECK("tapHoldMs 1 ms: hold never drops below 1 ms and stays <= 1.15 ms", holdMin >= 1.0 - 1e-9 && holdMax <= 1.15 + 1e-9);
    TspConfig hc;
    memset(&hc, 0, sizeof hc);
    hc.maxHoldMs = 0.0; double hcap0 = tsp_effective_max_hold_ms(&hc);
    hc.maxHoldMs = 1000.0; double hcap1 = tsp_effective_max_hold_ms(&hc);
    hc.maxHoldMs = 999999.0; double hcap2 = tsp_effective_max_hold_ms(&hc);
    CHECK("effective max hold: 0 -> hard cap 60000 ms, 1000 -> 1000, 999999 -> 60000",
          near(hcap0, 60000.0, 1e-9) && near(hcap1, 1000.0, 1e-9) && near(hcap2, 60000.0, 1e-9));
}

static void test_geometry_and_points(void) {
    double ox = 0, oy = 0;
    tsp_clamp_button_center(0, 0, 1194, 834, 72, &ox, &oy);
    CHECK("clamp button centre (0,0) size 72 -> (36,36)", near(ox, 36.0, 1e-9) && near(oy, 36.0, 1e-9));
    tsp_clamp_button_center(5000, 5000, 1194, 834, 72, &ox, &oy);
    CHECK("clamp button centre (5000,5000) -> (1158,798)", near(ox, 1158.0, 1e-9) && near(oy, 798.0, 1e-9));
    tsp_default_button_center(1194, 834, 72, &ox, &oy);
    CHECK("default centre bottom-right: iPad13,4 landscape (1194x834, size 72) -> (1134, 742)",
          near(ox, 1134.0, 1e-9) && near(oy, 742.0, 1e-9));
    tsp_default_button_center(874, 402, 72, &ox, &oy);
    CHECK("default centre bottom-right: iPhone17 landscape (874x402, size 72) -> (814, 310)",
          near(ox, 814.0, 1e-9) && near(oy, 310.0, 1e-9));
    tsp_clamp_button_center(50, 50, 402, 874, 240, &ox, &oy);
    CHECK("clamp large button size 240 inside 402x874 -> (120,120) lower bound", near(ox, 120.0, 1e-9) && near(oy, 120.0, 1e-9));

    CHECK("tsp_point_in_button circle: centre/edge inside, box corner outside",
          tsp_point_in_button(TSP_SHAPE_CIRCLE, 36, 36, 72, 72) && tsp_point_in_button(TSP_SHAPE_CIRCLE, 36, 0.1, 72, 72) &&
          !tsp_point_in_button(TSP_SHAPE_CIRCLE, 1, 1, 72, 72));
    CHECK("tsp_point_in_button rounded: centre inside, outer box corner outside, inner corner area inside",
          tsp_point_in_button(TSP_SHAPE_ROUNDED, 36, 36, 72, 72) && !tsp_point_in_button(TSP_SHAPE_ROUNDED, 1, 1, 72, 72) &&
          tsp_point_in_button(TSP_SHAPE_ROUNDED, 20, 1, 72, 72));
    CHECK("tsp_point_in_button square: all four corners inside",
          tsp_point_in_button(TSP_SHAPE_SQUARE, 0, 0, 72, 72) && tsp_point_in_button(TSP_SHAPE_SQUARE, 72, 72, 72, 72) &&
          tsp_point_in_button(TSP_SHAPE_SQUARE, 0, 72, 72, 72) && tsp_point_in_button(TSP_SHAPE_SQUARE, 72, 0, 72, 72));
    CHECK("corner radius: circle 36 for 72, rounded min(18, 72*.28)=18, square 0",
          near(tsp_corner_radius(TSP_SHAPE_CIRCLE, 72), 36.0, 1e-9) &&
          near(tsp_corner_radius(TSP_SHAPE_ROUNDED, 72), 18.0, 1e-9) &&
          near(tsp_corner_radius(TSP_SHAPE_SQUARE, 72), 0.0, 1e-9));

    // Random points: all strictly inside the visible shape for every shape and size, screen clamped.
    const int shapes[3] = { TSP_SHAPE_CIRCLE, TSP_SHAPE_ROUNDED, TSP_SHAPE_SQUARE };
    const double sizes[3] = { 64.0, 72.0, 200.0 };
    int insideOk = 1, screenOk = 1, spreadOk = 1, centerNotFixed = 1;
    for (int si = 0; si < 3; si++) {
        for (int zi = 0; zi < 3; zi++) {
            double shape = shapes[si], size = sizes[zi];
            double cx = 597.0, cy = 417.0;
            double xs[256], ys[256];
            int n = 0;
            for (int iu = 0; iu < 16; iu++) {
                for (int iv = 0; iv < 16; iv++) {
                    double x = 0, y = 0;
                    int ok = tsp_pick_tap_point((int)shape, cx, cy, size, 1194, 834, (iu + 0.5) / 16.0, (iv + 0.5) / 16.0, &x, &y);
                    if (!ok) { insideOk = 0; continue; }
                    if (!tsp_point_in_button((int)shape, x - (cx - size / 2.0), y - (cy - size / 2.0), size, size)) insideOk = 0;
                    if (x < 0 || x > 1194 || y < 0 || y > 834) screenOk = 0;
                    if (n < 256) { xs[n] = x; ys[n] = y; }
                    n++;
                }
            }
            TspSummary sx, sy; tsp_summarize(xs, n < 256 ? n : 256, &sx); tsp_summarize(ys, n < 256 ? n : 256, &sy);
            if (sx.stddev < size * 0.08 || sy.stddev < size * 0.08) spreadOk = 0;
            if (sx.min > cx - size * 0.1 || sx.max < cx + size * 0.1) centerNotFixed = 0;
            if (sy.min > cy - size * 0.1 || sy.max < cy + size * 0.1) centerNotFixed = 0;
        }
    }
    CHECK("random spam points stay strictly inside the visible button shape (circle/rounded/square, sizes 64/72/200)", insideOk);
    CHECK("random spam points stay inside the upright screen", screenOk);
    CHECK("random spam points spread across the button (stddev >= 8% of size in x and y for all shapes/sizes)", spreadOk);
    CHECK("random spam points are not fixed at the centre (both sides of centre reached in x and y)", centerNotFixed);

    // Circle disk sampling uniformity check: mean radius ~ 2/3 R and points near the edge exist.
    double sumR = 0, maxR = 0; int cn = 0;
    for (int i = 0; i < 200; i++) {
        double x = 0, y = 0;
        tsp_pick_tap_point(TSP_SHAPE_CIRCLE, 100, 100, 100, 200, 200, (i * 37 % 200 + 0.5) / 200.0, (i * 91 % 200 + 0.5) / 200.0, &x, &y);
        double r = sqrt((x - 100) * (x - 100) + (y - 100) * (y - 100)); sumR += r; if (r > maxR) maxR = r; cn++;
    }
    CHECK("circle sampling uses the whole disk (max radius near R-pad, mean radius ~2/3 of inner radius)",
          cn == 200 && maxR > 45.0 && maxR <= 50.0 && sumR / cn > 28.0 && sumR / cn < 38.0);

    // Size change: same u1/u2 scales the offset with size (circle radius scales linearly).
    double x64 = 0, y64 = 0, x200 = 0, y200 = 0;
    tsp_pick_tap_point(TSP_SHAPE_CIRCLE, 500, 400, 64, 1194, 834, 0.8, 0.25, &x64, &y64);
    tsp_pick_tap_point(TSP_SHAPE_CIRCLE, 500, 400, 200, 1194, 834, 0.8, 0.25, &x200, &y200);
    double d64 = sqrt((x64 - 500) * (x64 - 500) + (y64 - 400) * (y64 - 400));
    double d200 = sqrt((x200 - 500) * (x200 - 500) + (y200 - 400) * (y200 - 400));
    CHECK("button size change scales the spam range (size 64 -> 200, same u: larger radius, ratio ~ 3.125)",
          d64 > 5.0 && d200 > d64 * 2.8 && d200 < d64 * 3.5);
    // Drag follow: moving the button centre shifts every picked point by the same vector.
    double ax = 0, ay = 0, bx = 0, by = 0;
    tsp_pick_tap_point(TSP_SHAPE_CIRCLE, 300, 300, 100, 1194, 834, 0.37, 0.61, &ax, &ay);
    tsp_pick_tap_point(TSP_SHAPE_CIRCLE, 700, 500, 100, 1194, 834, 0.37, 0.61, &bx, &by);
    CHECK("dragging the button moves the random spam range with it (same u -> point shifted by (400,200))",
          near(bx - ax, 400.0, 1e-9) && near(by - ay, 200.0, 1e-9));
    // Screen clamp: a button centre at the edge never yields points outside the display.
    double ex = 0, ey = 0;
    int edgeOk = 1;
    for (int i = 0; i < 40; i++) {
        tsp_pick_tap_point(TSP_SHAPE_SQUARE, 36, 36, 72, 1194, 834, (i % 10) / 9.0, (i * 7 % 10) / 9.0, &ex, &ey);
        if (ex < 0 || ey < 0 || ex > 1194 || ey > 834) edgeOk = 0;
    }
    CHECK("points picked at a clamped corner button (36,36) are clamped inside the screen", edgeOk);
}

static void test_stats(void) {
    const double vals[4] = {1, 2, 3, 4};
    TspSummary s;
    tsp_summarize(vals, 4, &s);
    CHECK("tsp_summarize [1,2,3,4]: count 4, min 1, max 4, mean 2.5, stddev sqrt(1.25)",
          s.count == 4 && near(s.min, 1.0, 1e-9) && near(s.max, 4.0, 1e-9) && near(s.mean, 2.5, 1e-9) && near(s.stddev, sqrt(1.25), 1e-9));
    const double bad[4] = {NAN, 5, INFINITY, 7};
    tsp_summarize(bad, 4, &s);
    CHECK("tsp_summarize skips non-finite values: [NaN,5,Inf,7] -> count 2, mean 6, min 5, max 7",
          s.count == 2 && near(s.mean, 6.0, 1e-9) && near(s.min, 5.0, 1e-9) && near(s.max, 7.0, 1e-9));
    tsp_summarize(NULL, 5, &s);
    CHECK("tsp_summarize NULL/empty -> count 0", s.count == 0);
}

static void test_state_machine(void) {
    TspConfig c;
    tsp_config_defaults(&c);
    c.longPressDelayMs = 250.0;
    c.baseRateHz = 15.0; c.maxRateHz = 25.0; c.rateTolerancePct = 20.0; c.jitterMs = 1.0;
    c.tapHoldMs = 15.0; c.maxHoldMs = 0.0;
    TspMachine m;
    tsp_machine_reset(&m);
    TspAction a = TSP_ACTION_NONE;

    // Short press: no action before the long-press delay, end returns no pending down.
    tsp_machine_begin(&m, 100.0, 500, 400, &c);
    CHECK("begin: state WAITING, holding=1, spamming=0, tapDown=0, longPressAt=100.25",
          m.state == TSP_STATE_WAITING && tsp_machine_holding(&m) && !tsp_machine_spamming(&m) &&
          !tsp_machine_pending_down(&m) && near(m.longPressAt, 100.25, 1e-9));
    CHECK("tick at +100 ms (before 250 ms delay) emits no action",
          tsp_machine_tick(&m, 100.100, &c, 0.5, 0.5, 0.5, &a) == 0 && a == TSP_ACTION_NONE && m.downCount == 0);
    CHECK("short press end before delay: no pending down, state IDLE", tsp_machine_end(&m) == 0 && m.state == TSP_STATE_IDLE && m.downCount == 0 && m.upCount == 0);
    CHECK("tick after end does nothing", tsp_machine_tick(&m, 101.0, &c, 0.5, 0.5, 0.5, &a) == 0 && a == TSP_ACTION_NONE);

    // Long press: delay reached -> TAP_DOWN; up after holdMs; next down after interval.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 100.0, 500, 400, &c);
    int r = tsp_machine_tick(&m, 100.249, &c, 0.5, 0.5, 0.5, &a);
    CHECK("at 249 ms still no action", r == 0 && a == TSP_ACTION_NONE);
    r = tsp_machine_tick(&m, 100.250, &c, 0.5, 0.5, 0.5, &a);
    CHECK("at 250 ms long press starts and emits TAP_DOWN (downCount=1, tapDown=1, spamming=1)",
          r == 1 && a == TSP_ACTION_TAP_DOWN && m.state == TSP_STATE_SPAMMING && m.tapDown == 1 &&
          m.downCount == 1 && tsp_machine_pending_down(&m) && tsp_machine_spamming(&m));
    r = tsp_machine_tick(&m, 100.259, &c, 0.5, 0.5, 0.5, &a);
    CHECK("before holdMs (15 ms) no TAP_UP yet", r == 0 && a == TSP_ACTION_NONE && m.upCount == 0);
    r = tsp_machine_tick(&m, 100.265, &c, 0.5, 0.5, 0.5, &a);
    double firstInterval = m.lastIntervalMs;
    CHECK("after holdMs emits TAP_UP (upCount=1, tapDown=0) and schedules next interval within [55.56, 83.33] ms (12..18 Hz)",
          r == 1 && a == TSP_ACTION_TAP_UP && m.tapDown == 0 && m.upCount == 1 &&
          firstInterval >= 1000.0 / 18.0 - 1e-6 && firstInterval <= 1000.0 / 12.0 + 1e-6);
    double nextDown = m.nextDownAt;
    CHECK("tick just before the next down time emits nothing", tsp_machine_tick(&m, nextDown - 0.001, &c, 0.5, 0.5, 0.5, &a) == 0);
    r = tsp_machine_tick(&m, nextDown, &c, 0.5, 0.5, 0.5, &a);
    CHECK("tick at nextDownAt emits TAP_DOWN #2", r == 1 && a == TSP_ACTION_TAP_DOWN && m.downCount == 2 && m.tapDown == 1);

    // Continuous spam 20 cycles with varying uniforms: down/up alternate, intervals vary within band, no residual.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 0.0, 500, 400, &c);
    double now = 0.250;
    double lastDownAt = -1.0;
    double intervals[32]; int ni = 0;
    int steps = 0, orderingOk = 1, bandOk = 1, noResidual = 1;
    while ((m.downCount < 20 || m.upCount < 20) && steps++ < 5000) {
        double ur = fmod(0.37 * (double)steps + 0.11, 1.0);
        double uj = fmod(0.73 * (double)steps + 0.29, 1.0);
        double uh = fmod(0.19 * (double)steps + 0.43, 1.0);
        now += 0.0005;
        r = tsp_machine_tick(&m, now, &c, ur, uj, uh, &a);
        if (!r) continue;
        if (a == TSP_ACTION_TAP_DOWN) {
            if (m.downCount != m.upCount + 1) orderingOk = 0;
            if (lastDownAt >= 0.0 && ni < 32) intervals[ni++] = (now - lastDownAt) * 1000.0;
            lastDownAt = now;
        } else if (a == TSP_ACTION_TAP_UP) {
            if (m.downCount != m.upCount) orderingOk = 0;
        }
    }
    CHECK("continuous spam 20 taps: TAP_DOWN/TAP_UP strictly alternate and downCount==upCount==20 after final up",
          m.downCount == 20 && m.upCount == 20 && orderingOk && m.tapDown == 0);
    TspSummary is; tsp_summarize(intervals, ni, &is);
    for (int i = 0; i < ni; i++) {
        double hz = 1000.0 / intervals[i];
        if (hz < 12.0 - 1e-6 || hz > 18.0 + 1e-6) bandOk = 0;
    }
    CHECK("continuous spam intervals stay inside the target band (12..18 Hz) and are not fixed (stddev > 1 ms)",
          ni >= 15 && bandOk && is.stddev > 1.0 && is.min > 0.0);
    CHECK("end after a completed up reports no pending down and resets state",
          tsp_machine_end(&m) == 0 && m.state == TSP_STATE_IDLE && !tsp_machine_holding(&m) && !m.tapDown);
    (void)noResidual;

    // End in the middle of a tap-down: end reports pending, state cleared, no more actions.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 10.0, 500, 400, &c);
    tsp_machine_tick(&m, 10.250, &c, 0.5, 0.5, 0.5, &a);
    CHECK("pending down detected mid-tap", a == TSP_ACTION_TAP_DOWN && m.tapDown == 1);
    CHECK("end mid-tap-down returns 1 (caller must send up/cancel), clears tapDown/state",
          tsp_machine_end(&m) == 1 && m.tapDown == 0 && m.state == TSP_STATE_IDLE && !tsp_machine_pending_down(&m));
    CHECK("no ticks/actions after end (no residual spam)", tsp_machine_tick(&m, 10.5, &c, 0.5, 0.5, 0.5, &a) == 0 && a == TSP_ACTION_NONE);

    // Drag: moving <= threshold keeps WAITING; moving > threshold enters DRAGGING and never spams.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 20.0, 500, 400, &c);
    CHECK("move 5 pt (< 12 pt threshold) stays WAITING", tsp_machine_move(&m, 20.05, 505, 400, 12.0) == 0 && m.state == TSP_STATE_WAITING);
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 20.0, 500, 400, &c);
    CHECK("move 13 pt (> 12 pt threshold) enters DRAGGING", tsp_machine_move(&m, 20.05, 513, 400, 12.0) == 1 && m.state == TSP_STATE_DRAGGING && tsp_machine_dragging(&m));
    r = tsp_machine_tick(&m, 20.300, &c, 0.5, 0.5, 0.5, &a);
    CHECK("DRAGGING never spams even after long press delay", r == 0 && a == TSP_ACTION_NONE && m.downCount == 0 && !tsp_machine_spamming(&m));
    CHECK("end in DRAGGING mode reports no pending down", tsp_machine_end(&m) == 0 && m.state == TSP_STATE_IDLE);

    // Movement during SPAMMING is ignored (button stays put; spam continues).
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 30.0, 500, 400, &c);
    tsp_machine_tick(&m, 30.250, &c, 0.5, 0.5, 0.5, &a);
    CHECK("move 100 pt during SPAMMING does not enter drag (return 0, spamming stays 1)",
          tsp_machine_move(&m, 30.260, 600, 500, 12.0) == 0 && m.state == TSP_STATE_SPAMMING && !tsp_machine_dragging(&m) && tsp_machine_spamming(&m));
    CHECK("spam continues after ignored move (TAP_UP at hold deadline)", tsp_machine_tick(&m, 30.265, &c, 0.5, 0.6, 0.4, &a) == 1 && a == TSP_ACTION_TAP_UP);
    CHECK("end mid-spam pending release cleared", tsp_machine_end(&m) == 0);

    // maxHoldMs: stops after the configured spam duration, releasing a pending tap.
    TspConfig h = c; h.maxHoldMs = 100.0;
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 0.0, 500, 400, &h);
    tsp_machine_tick(&m, 0.250, &h, 0.5, 0.5, 0.5, &a);       // TAP_DOWN, hold 15ms
    tsp_machine_tick(&m, 0.265, &h, 0.5, 0.5, 0.5, &a);       // TAP_UP
    int maxStopTicks = 0;
    while (maxStopTicks++ < 1000) {
        now = 0.265 + 0.0005 * maxStopTicks;
        r = tsp_machine_tick(&m, now, &h, 0.5, 0.5, 0.5, &a);
        if (r && (m.state == TSP_STATE_SPAM_STOPPED)) break;
    }
    CHECK("maxHoldMs 100 ms stops spamming around 0.350 s (TAP_UP if a tap was down, state SPAM_STOPPED)",
          m.state == TSP_STATE_SPAM_STOPPED && near(now, 0.350, 0.01) && (a == TSP_ACTION_TAP_UP || a == TSP_ACTION_SPAM_STOPPED));
    CHECK("after STOPPED further ticks produce no actions and end has no pending down",
          tsp_machine_tick(&m, now + 0.1, &h, 0.5, 0.5, 0.5, &a) == 0 && a == TSP_ACTION_NONE &&
          tsp_machine_end(&m) == 0 && m.downCount == m.upCount);

    // Hard cap when maxHoldMs == 0: effective 60 s; at 60.1 s spamming stops.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 0.0, 500, 400, &c);
    now = 0.250;
    r = tsp_machine_tick(&m, now, &c, 0.5, 0.5, 0.5, &a);
    int guard = 0;
    int stopped = 0;
    // Drive until stopped with coarse time (avoid millions of ticks): manually advance after each up.
    while (guard++ < 2000 && !stopped) {
        now += 0.05;
        r = tsp_machine_tick(&m, now, &c, 0.4, 0.6, 0.5, &a);
        if (r && m.state == TSP_STATE_SPAM_STOPPED) stopped = 1;
    }
    CHECK("hard cap (maxHoldMs 0): spamming stops at 60 s with no pending down (downCount==upCount)",
          stopped && m.state == TSP_STATE_SPAM_STOPPED && now >= 60.0 && now < 62.0 && m.downCount == m.upCount);
    tsp_machine_end(&m);

    // Down failure: machine rolls back the pending tap and retries soon.
    tsp_machine_reset(&m);
    tsp_machine_begin(&m, 50.0, 500, 400, &c);
    tsp_machine_tick(&m, 50.250, &c, 0.5, 0.5, 0.5, &a);
    CHECK("TAP_DOWN emitted before simulated failure", a == TSP_ACTION_TAP_DOWN && m.tapDown == 1 && m.downCount == 1);
    tsp_machine_down_failed(&m, 50.250);
    CHECK("tsp_machine_down_failed clears tapDown and rolls back downCount", m.tapDown == 0 && m.downCount == 0 && near(m.nextDownAt, 50.270, 1e-9));
    CHECK("no retry before +20 ms", tsp_machine_tick(&m, 50.269, &c, 0.5, 0.5, 0.5, &a) == 0);
    CHECK("retry TAP_DOWN at +20 ms", tsp_machine_tick(&m, 50.270, &c, 0.5, 0.5, 0.5, &a) == 1 && a == TSP_ACTION_TAP_DOWN && m.downCount == 1);
}

static void test_touch_gate(void) {
    TspTouchGate g;
    tsp_gate_init(&g);
    CHECK("gate init: idle, not pass-through, zero counters; spamActive alone forces pass-through",
          !g.holding && !g.simulated && !g.passThrough && g.activeTouchId == 0 &&
          g.acceptedBegins == 0 && g.ignoredNewTouches == 0 && g.rejectedOtherTouches == 0 && g.acceptedEnds == 0 &&
          tsp_gate_should_pass_through(&g, 0) == 0 && tsp_gate_should_pass_through(&g, 1) == 1);

    // Physical press: accepted once; new touches inside the button during the hold (e.g. synthetic taps) are ignored.
    CHECK("gate physical begin: accepted, holding=1, passThrough=1, activeTouchId=0x1111, acceptedBegins=1",
          tsp_gate_begin(&g, 0x1111) == 1 && g.holding == 1 && g.simulated == 0 && g.passThrough == 1 &&
          g.activeTouchId == 0x1111 && g.acceptedBegins == 1 && g.acceptedEnds == 0 && tsp_gate_should_pass_through(&g, 0) == 1);
    CHECK("gate while physical holding: synthetic touchesBegan (id 0x2222) is ignored — no extra session (acceptedBegins stays 1), ignoredNewTouches=1",
          tsp_gate_begin(&g, 0x2222) == 0 && g.acceptedBegins == 1 && g.ignoredNewTouches == 1 &&
          g.holding == 1 && g.activeTouchId == 0x1111 && g.passThrough == 1);
    int wasSim = 1;
    CHECK("gate while physical holding: synthetic touchesMoved/Ended (id 0x2222) are rejected — physical hold/passThrough continue, rejectedOtherTouches=2",
          tsp_gate_move(&g, 0x2222) == 0 && tsp_gate_end(&g, 0x2222, 0, &wasSim) == 0 && wasSim == 0 &&
          g.rejectedOtherTouches == 2 && g.holding == 1 && g.activeTouchId == 0x1111 && g.passThrough == 1 &&
          g.acceptedEnds == 0 && g.acceptedBegins == 1);
    CHECK("gate physical owner move (id 0x1111) is accepted without touching rejection counters",
          tsp_gate_move(&g, 0x1111) == 1 && g.rejectedOtherTouches == 2 && g.holding == 1);
    CHECK("gate physical owner end (id 0x1111): accepted, holding/passThrough cleared, activeTouchId reset, acceptedEnds=1, short-session counts unchanged",
          tsp_gate_end(&g, 0x1111, 0, &wasSim) == 1 && wasSim == 0 && g.holding == 0 && g.passThrough == 0 &&
          g.activeTouchId == 0 && g.acceptedEnds == 1 && g.acceptedBegins == 1 && tsp_gate_should_pass_through(&g, 0) == 0);
    CHECK("gate repeated end after release is ignored (no extra acceptedEnds)",
          tsp_gate_end(&g, 0x1111, 0, &wasSim) == 0 && g.acceptedEnds == 1 && !g.holding);

    // Simulated hold (MCP simulate): a stray synthetic tap (down/move/end) must never start a new session,
    // never end the simulated hold, and never increment sessions/shortPresses.
    CHECK("gate simulate begin: accepted, holding=1, simulated=1, passThrough=1, activeTouchId=0, acceptedBegins=2",
          tsp_gate_begin_simulated(&g) == 1 && g.holding == 1 && g.simulated == 1 && g.passThrough == 1 &&
          g.activeTouchId == 0 && g.acceptedBegins == 2 && tsp_gate_should_pass_through(&g, 0) == 1);
    CHECK("gate while simulating: synthetic touchesBegan (id 0x3333) ignored — acceptedBegins stays 2 (no extra session), ignoredNewTouches=2",
          tsp_gate_begin(&g, 0x3333) == 0 && g.acceptedBegins == 2 && g.ignoredNewTouches == 2 &&
          g.holding == 1 && g.simulated == 1 && g.activeTouchId == 0);
    CHECK("gate while simulating: synthetic move/end and even id 0 end are rejected — simulated hold continues, no extra acceptedEnds",
          tsp_gate_move(&g, 0x3333) == 0 && tsp_gate_end(&g, 0x3333, 0, &wasSim) == 0 &&
          tsp_gate_end(&g, 0, 0, &wasSim) == 0 && g.rejectedOtherTouches == 5 &&
          g.holding == 1 && g.simulated == 1 && g.passThrough == 1 && g.acceptedEnds == 1 && g.acceptedBegins == 2);
    CHECK("gate busy: physical begin and nested simulate while simulating are rejected (ignoredNewTouches=4, acceptedBegins stays 2)",
          tsp_gate_begin(&g, 0x4444) == 0 && tsp_gate_begin_simulated(&g) == 0 &&
          g.ignoredNewTouches == 4 && g.acceptedBegins == 2 && g.simulated == 1);
    CHECK("gate force_end (timer/MCP for simulate): clears holding/simulated/passThrough/activeTouchId without touching acceptedBegins/Ends",
          (tsp_gate_force_end(&g), g.holding == 0 && g.simulated == 0 && g.passThrough == 0 && g.activeTouchId == 0 &&
           g.acceptedBegins == 2 && g.acceptedEnds == 1 && tsp_gate_should_pass_through(&g, 0) == 0));

    // Physical touch id unavailable (0): still reject mismatching touch ids, accept its own end.
    CHECK("gate physical with id 0: accepted; foreign id 7 move/end rejected; id 0 move/end accepted once",
          tsp_gate_begin(&g, 0) == 1 && tsp_gate_move(&g, 0) == 1 && tsp_gate_move(&g, 7) == 0 &&
          tsp_gate_end(&g, 7, 0, &wasSim) == 0 && tsp_gate_end(&g, 0, 1, &wasSim) == 1 &&
          g.acceptedBegins == 3 && g.acceptedEnds == 2 && g.holding == 0 && g.passThrough == 0);

    // Synthetic storm during one physical hold never adds sessions/ends.
    tsp_gate_init(&g);
    tsp_gate_begin(&g, 0xaaa);
    for (int i = 0; i < 25; i++) {
        tsp_gate_begin(&g, 0x1000u + (uint64_t)i);
        tsp_gate_move(&g, 0x1000u + (uint64_t)i);
        tsp_gate_end(&g, 0x1000u + (uint64_t)i, 0, &wasSim);
    }
    CHECK("gate: 25 synthetic down/move/up storms during one physical hold add 0 sessions/ends (acceptedBegins=1, acceptedEnds=0, ignored=25, rejected=50)",
          g.acceptedBegins == 1 && g.acceptedEnds == 0 && g.ignoredNewTouches == 25 && g.rejectedOtherTouches == 50 &&
          g.holding == 1 && g.activeTouchId == 0xaaa && tsp_gate_should_pass_through(&g, 0) == 1);
    CHECK("gate: owner end closes the session once after the storm (acceptedEnds=1)",
          tsp_gate_end(&g, 0xaaa, 0, &wasSim) == 1 && g.acceptedEnds == 1 && g.holding == 0 && g.passThrough == 0);

    CHECK("gate explicit passThrough toggle and spamActive flag: set 1 -> pass-through, set 0 -> idle unless spamActive",
          (tsp_gate_set_pass_through(&g, 1), tsp_gate_should_pass_through(&g, 0) == 1 && g.passThrough == 1) &&
          (tsp_gate_set_pass_through(&g, 0), tsp_gate_should_pass_through(&g, 0) == 0 && tsp_gate_should_pass_through(&g, 1) == 1));
    tsp_gate_init(&g);
    CHECK("gate init resets everything after use",
          !g.holding && !g.simulated && !g.passThrough && g.activeTouchId == 0 &&
          g.acceptedBegins == 0 && g.ignoredNewTouches == 0 && g.rejectedOtherTouches == 0 && g.acceptedEnds == 0);

    // Remote hit-test class guard: only the tweak's twin classes may have hitTest/pointInside replaced.
    CHECK("remote class guard: accepts TapSpamButtonWindow / TapSpamButtonView and their _rl twins",
          tsp_remote_class_matches("TapSpamButtonWindow", "TapSpamButtonView") == 1 &&
          tsp_remote_class_matches("TapSpamButtonWindow_rl", "TapSpamButtonView_rl") == 1);
    CHECK("remote class guard: rejects shared superclasses / unrelated names (UIWindow, UIView, nil, prefix-only)",
          tsp_remote_class_matches("UIWindow", "UIView") == 0 &&
          tsp_remote_class_matches("TapSpamButtonWindowX", "TapSpamButtonView") == 0 &&
          tsp_remote_class_matches("MyTapSpamButtonWindow", "TapSpamButtonView") == 0 &&
          tsp_remote_class_matches("TapSpamButtonWindow", "TapSpamButtonViewExtra") == 0 &&
          tsp_remote_class_matches(NULL, "TapSpamButtonView") == 0 &&
          tsp_remote_class_matches("TapSpamButtonWindow", NULL) == 0 &&
          tsp_remote_class_matches("", "") == 0);

    // Pass-through strategy: simulate hides; physical hold relocates the window off-screen and MUST NOT
    // use the flags that cancel an existing physical UITouch (hidden / userInteractionEnabled=NO).
    CHECK("pass-through strategy: idle when nothing is held, simulate_hidden for simulate, physical_relocate for physical hold/spam",
          tsp_pass_through_strategy(0, 0, 0) == TSP_PT_STRATEGY_IDLE &&
          tsp_pass_through_strategy(0, 1, 0) == TSP_PT_STRATEGY_SIMULATE_HIDDEN &&
          tsp_pass_through_strategy(1, 1, 1) == TSP_PT_STRATEGY_SIMULATE_HIDDEN &&
          tsp_pass_through_strategy(1, 0, 0) == TSP_PT_STRATEGY_PHYSICAL_RELOCATE &&
          tsp_pass_through_strategy(1, 0, 1) == TSP_PT_STRATEGY_PHYSICAL_RELOCATE &&
          tsp_pass_through_strategy(0, 0, 1) == TSP_PT_STRATEGY_PHYSICAL_RELOCATE);
    CHECK("pass-through strategy: names idle/simulate_hidden/physical_relocate and preserves-physical-touch only for physical_relocate",
          !strcmp(tsp_pass_through_strategy_name(TSP_PT_STRATEGY_IDLE), "idle") &&
          !strcmp(tsp_pass_through_strategy_name(TSP_PT_STRATEGY_SIMULATE_HIDDEN), "simulate_hidden") &&
          !strcmp(tsp_pass_through_strategy_name(TSP_PT_STRATEGY_PHYSICAL_RELOCATE), "physical_relocate") &&
          !strcmp(tsp_pass_through_strategy_name(99), "idle") &&
          tsp_pass_through_preserves_physical_touch(TSP_PT_STRATEGY_PHYSICAL_RELOCATE) == 1 &&
          tsp_pass_through_preserves_physical_touch(TSP_PT_STRATEGY_SIMULATE_HIDDEN) == 0 &&
          tsp_pass_through_preserves_physical_touch(TSP_PT_STRATEGY_IDLE) == 0);
    double px = 0, py = 0;
    tsp_park_window_origin(72.0, &px, &py);
    CHECK("park window origin: size 72 -> origin (-316,-316), window fully off-screen (x+size<0, y+size<0)",
          near(px, -316.0, 1e-9) && near(py, -316.0, 1e-9) && px + 72.0 < 0.0 && py + 72.0 < 0.0);
    tsp_park_window_origin(240.0, &px, &py);
    int parkOk = near(px, -820.0, 1e-9) && near(py, -820.0, 1e-9) && px + 240.0 < 0.0;
    tsp_park_window_origin(NAN, &px, &py);
    parkOk = parkOk && near(px, -316.0, 1e-9);
    tsp_park_window_origin(72.0, NULL, NULL);
    CHECK("park window origin: size 240 -> (-820,-820), invalid size falls back to 72, NULL outputs safe", parkOk);
}

int main(void) {
    test_config();
    test_rates();
    test_geometry_and_points();
    test_stats();
    test_state_machine();
    test_touch_gate();
    printf("%d passed, %d failed\n", g_pass, g_fail);
    return g_fail ? 1 : 0;
}
