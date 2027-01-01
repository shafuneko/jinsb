// TapSpamCore.c - portable C core of the TapSpam tweak (see TapSpamCore.h).
#include "TapSpamCore.h"

#include <math.h>
#include <string.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static double clampd(double v, double lo, double hi) {
    if (!isfinite(v)) return lo;
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static double unit(double u) {
    if (!isfinite(u)) return 0.5;
    if (u < 0.0) return 0.0;
    if (u > 1.0) return 1.0;
    return u;
}

const char *tsp_shape_name(int shape) {
    switch (shape) {
        case TSP_SHAPE_CIRCLE: return "circle";
        case TSP_SHAPE_ROUNDED: return "rounded";
        case TSP_SHAPE_SQUARE: return "square";
        default: return "circle";
    }
}

int tsp_shape_from_string(const char *name) {
    if (!name) return -1;
    if (!strcmp(name, "circle") || !strcmp(name, "round")) return TSP_SHAPE_CIRCLE;
    if (!strcmp(name, "rounded") || !strcmp(name, "rounded_rect") || !strcmp(name, "roundrect")) return TSP_SHAPE_ROUNDED;
    if (!strcmp(name, "square") || !strcmp(name, "rect") || !strcmp(name, "rectangle")) return TSP_SHAPE_SQUARE;
    return -1;
}

const char *tsp_state_name(int state) {
    switch (state) {
        case TSP_STATE_IDLE: return "idle";
        case TSP_STATE_WAITING: return "waiting";
        case TSP_STATE_SPAMMING: return "spamming";
        case TSP_STATE_DRAGGING: return "dragging";
        case TSP_STATE_SPAM_STOPPED: return "stopped";
        default: return "idle";
    }
}

const char *tsp_action_name(int action) {
    switch (action) {
        case TSP_ACTION_TAP_DOWN: return "tap_down";
        case TSP_ACTION_TAP_UP: return "tap_up";
        case TSP_ACTION_SPAM_STOPPED: return "spam_stopped";
        default: return "none";
    }
}

void tsp_config_defaults(TspConfig *c) {
    if (!c) return;
    memset(c, 0, sizeof *c);
    c->buttonSizePt = TSP_DEFAULT_BUTTON_SIZE_PT;
    c->opacity = TSP_DEFAULT_OPACITY;
    c->longPressDelayMs = TSP_DEFAULT_LONG_PRESS_MS;
    c->baseRateHz = TSP_DEFAULT_BASE_RATE_HZ;
    c->maxRateHz = TSP_DEFAULT_MAX_RATE_HZ;
    c->rateTolerancePct = TSP_DEFAULT_RATE_TOLERANCE_PCT;
    c->tapHoldMs = TSP_DEFAULT_TAP_HOLD_MS;
    c->jitterMs = TSP_DEFAULT_JITTER_MS;
    c->dragThresholdPt = TSP_DEFAULT_DRAG_THRESHOLD_PT;
    c->maxHoldMs = TSP_DEFAULT_MAX_HOLD_MS;
    c->shape = TSP_SHAPE_CIRCLE;
}

void tsp_config_clamp(TspConfig *c) {
    if (!c) return;
    if (c->shape != TSP_SHAPE_CIRCLE && c->shape != TSP_SHAPE_ROUNDED && c->shape != TSP_SHAPE_SQUARE) {
        c->shape = TSP_SHAPE_CIRCLE;
    }
    c->buttonSizePt = clampd(c->buttonSizePt, TSP_MIN_BUTTON_SIZE_PT, TSP_MAX_BUTTON_SIZE_PT);
    c->opacity = clampd(c->opacity, TSP_MIN_OPACITY, TSP_MAX_OPACITY);
    c->longPressDelayMs = clampd(c->longPressDelayMs, TSP_MIN_LONG_PRESS_MS, TSP_MAX_LONG_PRESS_MS);
    c->baseRateHz = clampd(c->baseRateHz, TSP_MIN_BASE_RATE_HZ, TSP_MAX_BASE_RATE_HZ);
    c->maxRateHz = clampd(c->maxRateHz, TSP_MIN_MAX_RATE_HZ, TSP_MAX_MAX_RATE_HZ);
    if (c->maxRateHz < c->baseRateHz) c->maxRateHz = c->baseRateHz;      // maxRateHz is always >= base
    c->rateTolerancePct = clampd(c->rateTolerancePct, 0.0, TSP_MAX_RATE_TOLERANCE_PCT);
    c->tapHoldMs = clampd(c->tapHoldMs, TSP_MIN_TAP_HOLD_MS, TSP_MAX_TAP_HOLD_MS);
    c->jitterMs = clampd(c->jitterMs, 0.0, TSP_MAX_JITTER_MS);
    c->dragThresholdPt = clampd(c->dragThresholdPt, TSP_MIN_DRAG_THRESHOLD_PT, TSP_MAX_DRAG_THRESHOLD_PT);
    c->maxHoldMs = clampd(c->maxHoldMs, 0.0, TSP_HARD_MAX_HOLD_MS);
}

double tsp_rate_lower_hz(const TspConfig *c) {
    if (!c) return TSP_DEFAULT_BASE_RATE_HZ;
    TspConfig k = *c;
    tsp_config_clamp(&k);
    double lo = k.baseRateHz * (1.0 - k.rateTolerancePct / 100.0);
    if (lo < 0.5) lo = 0.5;
    return lo;
}

double tsp_rate_upper_hz(const TspConfig *c) {
    if (!c) return TSP_DEFAULT_MAX_RATE_HZ;
    TspConfig k = *c;
    tsp_config_clamp(&k);
    double hi = k.baseRateHz * (1.0 + k.rateTolerancePct / 100.0);
    if (hi > k.maxRateHz) hi = k.maxRateHz;
    double lo = tsp_rate_lower_hz(&k);
    if (hi < lo) hi = lo;
    return hi;
}

double tsp_next_interval_ms(const TspConfig *c, double uRate, double uJitter) {
    TspConfig k; if (c) k = *c; else tsp_config_defaults(&k);
    tsp_config_clamp(&k);
    double lo = k.baseRateHz * (1.0 - k.rateTolerancePct / 100.0);
    if (lo < 0.5) lo = 0.5;
    double hi = k.baseRateHz * (1.0 + k.rateTolerancePct / 100.0);
    if (hi > k.maxRateHz) hi = k.maxRateHz;
    if (hi < lo) hi = lo;
    double u = unit(uRate);
    double v = unit(uJitter);
    double rate = lo + u * (hi - lo);
    if (rate < 0.01) rate = 0.01;
    double interval = 1000.0 / rate;
    double jitter = (v * 2.0 - 1.0) * k.jitterMs;
    double out = interval + jitter;
    double minInterval = 1000.0 / hi;          // hard cap: never faster than maxRateHz / upper band
    double maxInterval = 1000.0 / lo;          // never slower than the lower tolerance band
    if (minInterval < 1.0) minInterval = 1.0;
    if (out < minInterval) out = minInterval;
    if (out > maxInterval) out = maxInterval;
    if (out < 1.0) out = 1.0;
    return out;
}

double tsp_next_hold_ms(const TspConfig *c, double uHold) {
    TspConfig k; if (c) k = *c; else tsp_config_defaults(&k);
    tsp_config_clamp(&k);
    double jitter = fmin(1.5, k.tapHoldMs * 0.15);
    double hold = k.tapHoldMs + (unit(uHold) * 2.0 - 1.0) * jitter;
    if (hold < TSP_MIN_TAP_HOLD_MS) hold = TSP_MIN_TAP_HOLD_MS;
    if (hold > TSP_MAX_TAP_HOLD_MS) hold = TSP_MAX_TAP_HOLD_MS;
    return hold;
}

double tsp_effective_max_hold_ms(const TspConfig *c) {
    if (!c) return TSP_HARD_MAX_HOLD_MS;
    double m = c->maxHoldMs;
    if (!isfinite(m) || m <= 0.0) return TSP_HARD_MAX_HOLD_MS;
    if (m > TSP_HARD_MAX_HOLD_MS) m = TSP_HARD_MAX_HOLD_MS;
    return m;
}

double tsp_corner_radius(int shape, double sizePt) {
    if (shape == TSP_SHAPE_CIRCLE) return sizePt / 2.0;
    if (shape == TSP_SHAPE_ROUNDED) return fmin(18.0, sizePt * 0.28);
    return 0.0;
}

int tsp_point_in_button(int shape, double px, double py, double width, double height) {
    if (!(width > 0.0) || !(height > 0.0) || !isfinite(px) || !isfinite(py)) return 0;
    double halfW = width / 2.0, halfH = height / 2.0;
    double dx = px - halfW, dy = py - halfH;
    double adx = fabs(dx), ady = fabs(dy);
    if (adx > halfW + 1e-9 || ady > halfH + 1e-9) return 0;
    if (shape == TSP_SHAPE_CIRCLE) {
        double r = fmin(halfW, halfH);
        return (dx * dx + dy * dy <= r * r + 1e-9) ? 1 : 0;
    }
    if (shape == TSP_SHAPE_ROUNDED) {
        double r = fmin(tsp_corner_radius(shape, fmin(width, height)), fmin(halfW, halfH));
        if (adx <= halfW - r || ady <= halfH - r) return 1;
        double cx = adx - (halfW - r), cy = ady - (halfH - r);
        return (cx * cx + cy * cy <= r * r + 1e-9) ? 1 : 0;
    }
    return 1;
}

void tsp_clamp_button_center(double cx, double cy, double uprightW, double uprightH, double sizePt,
                             double *ox, double *oy) {
    if (!isfinite(uprightW) || !isfinite(uprightH) || uprightW <= 1.0 || uprightH <= 1.0) {
        if (ox) *ox = 0.0; if (oy) *oy = 0.0;
        return;
    }
    if (!isfinite(sizePt) || sizePt <= 0.0) sizePt = TSP_DEFAULT_BUTTON_SIZE_PT;
    double half = sizePt / 2.0;
    double x = isfinite(cx) ? cx : uprightW / 2.0;
    double y = isfinite(cy) ? cy : uprightH / 2.0;
    if (uprightW <= sizePt) x = uprightW / 2.0;
    else { if (x < half) x = half; if (x > uprightW - half) x = uprightW - half; }
    if (uprightH <= sizePt) y = uprightH / 2.0;
    else { if (y < half) y = half; if (y > uprightH - half) y = uprightH - half; }
    if (ox) *ox = x;
    if (oy) *oy = y;
}

void tsp_default_button_center(double uprightW, double uprightH, double sizePt, double *ox, double *oy) {
    if (!isfinite(sizePt) || sizePt <= 0.0) sizePt = TSP_DEFAULT_BUTTON_SIZE_PT;
    double x = uprightW - sizePt / 2.0 - TSP_DEFAULT_MARGIN_RIGHT_PT;
    double y = uprightH - sizePt / 2.0 - TSP_DEFAULT_MARGIN_BOTTOM_PT;
    tsp_clamp_button_center(x, y, uprightW, uprightH, sizePt, ox, oy);
}

int tsp_pick_tap_point(int shape, double centerXU, double centerYU, double sizePt,
                       double uprightW, double uprightH, double u1, double u2,
                       double *outX, double *outY) {
    if (!(sizePt > 2.0) || !isfinite(centerXU) || !isfinite(centerYU) ||
        !(uprightW > 1.0) || !(uprightH > 1.0)) return 0;
    if (shape != TSP_SHAPE_CIRCLE && shape != TSP_SHAPE_ROUNDED && shape != TSP_SHAPE_SQUARE) shape = TSP_SHAPE_CIRCLE;
    double a = unit(u1), b = unit(u2);
    double pad = fmin(TSP_POINT_EDGE_PAD_PT, sizePt * 0.05);
    double half = sizePt / 2.0 - pad;
    if (half < 0.5) half = sizePt * 0.45;
    double dx = 0.0, dy = 0.0;
    if (shape == TSP_SHAPE_CIRCLE) {
        double r = half * sqrt(a);                  // uniform disk: r^2 is uniform
        double theta = 2.0 * M_PI * b;
        dx = r * cos(theta);
        dy = r * sin(theta);
    } else if (shape == TSP_SHAPE_ROUNDED) {
        double rc = fmin(18.0, sizePt * 0.28);
        double innerRc = rc - pad;
        if (innerRc < 0.0) innerRc = 0.0;
        if (innerRc > half) innerRc = half;
        double x = (a * 2.0 - 1.0) * half;
        double ax = fabs(x);
        double maxY = half;
        if (innerRc > 0.0 && ax > half - innerRc) {
            double t = ax - (half - innerRc);
            double rem = innerRc * innerRc - t * t;
            maxY = (half - innerRc) + (rem > 0.0 ? sqrt(rem) : 0.0);
        }
        dx = x;
        dy = (b * 2.0 - 1.0) * maxY;
    } else {
        dx = (a * 2.0 - 1.0) * half;
        dy = (b * 2.0 - 1.0) * half;
    }
    double x = centerXU + dx;
    double y = centerYU + dy;
    if (!isfinite(x) || !isfinite(y)) return 0;
    if (x < 0.0) x = 0.0; if (x > uprightW) x = uprightW;
    if (y < 0.0) y = 0.0; if (y > uprightH) y = uprightH;
    if (outX) *outX = x;
    if (outY) *outY = y;
    return 1;
}

void tsp_summarize(const double *values, int count, TspSummary *out) {
    if (!out) return;
    memset(out, 0, sizeof *out);
    if (!values || count <= 0) return;
    double sum = 0.0, mn = 0.0, mx = 0.0;
    int n = 0;
    for (int i = 0; i < count; i++) {
        double v = values[i];
        if (!isfinite(v)) continue;
        if (n == 0) { mn = mx = v; }
        else { if (v < mn) mn = v; if (v > mx) mx = v; }
        sum += v;
        n++;
    }
    if (n == 0) return;
    double mean = sum / (double)n;
    double var = 0.0;
    for (int i = 0; i < count; i++) {
        double v = values[i];
        if (!isfinite(v)) continue;
        double d = v - mean;
        var += d * d;
    }
    out->count = n;
    out->min = mn;
    out->max = mx;
    out->mean = mean;
    out->stddev = sqrt(var / (double)n);
}

void tsp_machine_reset(TspMachine *m) {
    if (m) memset(m, 0, sizeof *m);
}

void tsp_machine_begin(TspMachine *m, double nowSec, double ux, double uy, const TspConfig *cfg) {
    if (!m) return;
    long long downs = m->downCount, ups = m->upCount;
    memset(m, 0, sizeof *m);
    m->downCount = downs;
    m->upCount = ups;
    m->state = TSP_STATE_WAITING;
    m->tapDown = 0;
    m->pressStartAt = nowSec;
    double delay = TSP_DEFAULT_LONG_PRESS_MS;
    if (cfg) {
        TspConfig k = *cfg;
        tsp_config_clamp(&k);
        delay = k.longPressDelayMs;
    }
    m->longPressAt = nowSec + delay / 1000.0;
    m->pressUx = ux; m->pressUy = uy;
    m->currentUx = ux; m->currentUy = uy;
}

int tsp_machine_move(TspMachine *m, double nowSec, double ux, double uy, double dragThresholdPt) {
    (void)nowSec;
    if (!m) return 0;
    m->currentUx = ux; m->currentUy = uy;
    if (m->state == TSP_STATE_DRAGGING) return 1;
    if (m->state == TSP_STATE_WAITING) {
        double dx = ux - m->pressUx, dy = uy - m->pressUy;
        double th = isfinite(dragThresholdPt) && dragThresholdPt > 0.0 ? dragThresholdPt : TSP_DEFAULT_DRAG_THRESHOLD_PT;
        if (dx * dx + dy * dy > th * th) {
            m->state = TSP_STATE_DRAGGING;
            return 1;
        }
    }
    return 0;                                    // SPAMMING: button stays put; IDLE: nothing
}

int tsp_machine_tick(TspMachine *m, double nowSec, const TspConfig *cfg,
                     double uRate, double uJitter, double uHold, TspAction *actionOut) {
    if (actionOut) *actionOut = TSP_ACTION_NONE;
    if (!m) return 0;
    TspConfig k; if (cfg) k = *cfg; else tsp_config_defaults(&k);
    tsp_config_clamp(&k);

    if (m->state == TSP_STATE_WAITING) {
        if (nowSec < m->longPressAt) return 0;
        m->state = TSP_STATE_SPAMMING;
        m->spamStartAt = nowSec;
        m->cycleStartAt = nowSec;
        m->nextDownAt = nowSec;
    }
    if (m->state != TSP_STATE_SPAMMING) return 0;

    double limitMs = tsp_effective_max_hold_ms(&k);
    if ((nowSec - m->spamStartAt) * 1000.0 >= limitMs) {
        if (m->tapDown) {
            m->tapDown = 0;
            m->upCount += 1;
            m->lastUpAt = nowSec;
            m->state = TSP_STATE_SPAM_STOPPED;
            if (actionOut) *actionOut = TSP_ACTION_TAP_UP;
            return 1;
        }
        m->state = TSP_STATE_SPAM_STOPPED;
        if (actionOut) *actionOut = TSP_ACTION_SPAM_STOPPED;
        return 1;
    }

    if (m->tapDown) {
        if (nowSec >= m->nextUpAt) {
            m->tapDown = 0;
            m->upCount += 1;
            m->lastUpAt = nowSec;
            double intervalMs = tsp_next_interval_ms(&k, uRate, uJitter);
            m->lastIntervalMs = intervalMs;
            m->cycleStartAt += intervalMs / 1000.0;
            m->nextDownAt = m->cycleStartAt;
            if (m->nextDownAt < nowSec) { m->nextDownAt = nowSec; m->cycleStartAt = nowSec; }
            if (actionOut) *actionOut = TSP_ACTION_TAP_UP;
            return 1;
        }
        return 0;
    }

    if (nowSec >= m->nextDownAt) {
        m->tapDown = 1;
        m->downCount += 1;
        double holdMs = tsp_next_hold_ms(&k, uHold);
        m->nextUpAt = nowSec + holdMs / 1000.0;
        if (actionOut) *actionOut = TSP_ACTION_TAP_DOWN;
        return 1;
    }
    return 0;
}

int tsp_machine_end(TspMachine *m) {
    if (!m) return 0;
    int pending = m->tapDown ? 1 : 0;
    m->state = TSP_STATE_IDLE;
    m->tapDown = 0;
    m->nextUpAt = 0.0;
    m->nextDownAt = 0.0;
    return pending;
}

void tsp_machine_down_failed(TspMachine *m, double nowSec) {
    if (!m || !m->tapDown) return;
    m->tapDown = 0;
    if (m->downCount > 0) m->downCount -= 1;
    m->nextUpAt = 0.0;
    m->nextDownAt = nowSec + 0.02;
    if (m->cycleStartAt < m->nextDownAt) m->cycleStartAt = m->nextDownAt;
}

int tsp_machine_pending_down(const TspMachine *m) { return (m && m->tapDown) ? 1 : 0; }
int tsp_machine_holding(const TspMachine *m) { return (m && m->state != TSP_STATE_IDLE) ? 1 : 0; }
int tsp_machine_spamming(const TspMachine *m) { return (m && m->state == TSP_STATE_SPAMMING) ? 1 : 0; }
int tsp_machine_dragging(const TspMachine *m) { return (m && m->state == TSP_STATE_DRAGGING) ? 1 : 0; }

// ---------------- touch gate: pass-through + session ownership ----------------
void tsp_gate_init(TspTouchGate *g) {
    if (!g) return;
    memset(g, 0, sizeof *g);
}

int tsp_gate_begin(TspTouchGate *g, uint64_t touchId) {
    if (!g) return 0;
    if (g->holding || g->simulated || g->passThrough) {
        g->ignoredNewTouches++;
        return 0;
    }
    g->holding = 1;
    g->simulated = 0;
    g->passThrough = 1;
    g->activeTouchId = touchId;
    g->acceptedBegins++;
    return 1;
}

int tsp_gate_begin_simulated(TspTouchGate *g) {
    if (!g) return 0;
    if (g->holding || g->simulated || g->passThrough) {
        g->ignoredNewTouches++;
        return 0;
    }
    g->holding = 1;
    g->simulated = 1;
    g->passThrough = 1;
    g->activeTouchId = 0;
    g->acceptedBegins++;
    return 1;
}

int tsp_gate_move(TspTouchGate *g, uint64_t touchId) {
    if (!g || !g->holding) return 0;
    if (g->simulated || touchId != g->activeTouchId) {
        g->rejectedOtherTouches++;
        return 0;
    }
    return 1;
}

int tsp_gate_end(TspTouchGate *g, uint64_t touchId, int cancelled, int *outWasSimulated) {
    (void)cancelled;
    if (outWasSimulated) *outWasSimulated = 0;
    if (!g || !g->holding) return 0;
    if (g->simulated) {                       // an MCP simulate is ended by its timer/MCP, never by a touch
        g->rejectedOtherTouches++;
        return 0;
    }
    if (touchId != g->activeTouchId) {        // synthetic tap up or another finger: not the owner
        g->rejectedOtherTouches++;
        return 0;
    }
    g->holding = 0;
    g->simulated = 0;
    g->passThrough = 0;
    g->activeTouchId = 0;
    g->acceptedEnds++;
    return 1;
}

int tsp_gate_should_pass_through(const TspTouchGate *g, int spamActive) {
    if (!g) return spamActive ? 1 : 0;
    return (g->passThrough || g->holding || g->simulated || spamActive) ? 1 : 0;
}

void tsp_gate_set_pass_through(TspTouchGate *g, int on) {
    if (g) g->passThrough = on ? 1 : 0;
}

void tsp_gate_force_end(TspTouchGate *g) {
    if (!g) return;
    g->holding = 0;
    g->simulated = 0;
    g->passThrough = 0;
    g->activeTouchId = 0;
}

int tsp_remote_class_matches(const char *windowClassName, const char *viewClassName) {
    if (!windowClassName || !viewClassName) return 0;
    static const char *const win = "TapSpamButtonWindow";
    static const char *const view = "TapSpamButtonView";
    size_t wl = strlen(win), vl = strlen(view);
    if (strncmp(windowClassName, win, wl) != 0 || strncmp(viewClassName, view, vl) != 0) return 0;
    char wc = windowClassName[wl], vc = viewClassName[vl];
    if (wc != '\0' && wc != '_') return 0;
    if (vc != '\0' && vc != '_') return 0;
    return 1;
}

int tsp_pass_through_strategy(int holding, int simulated, int spamActive) {
    if (!holding && !simulated && !spamActive) return TSP_PT_STRATEGY_IDLE;
    if (simulated) return TSP_PT_STRATEGY_SIMULATE_HIDDEN;
    return TSP_PT_STRATEGY_PHYSICAL_RELOCATE;
}

const char *tsp_pass_through_strategy_name(int strategy) {
    switch (strategy) {
        case TSP_PT_STRATEGY_SIMULATE_HIDDEN: return "simulate_hidden";
        case TSP_PT_STRATEGY_PHYSICAL_RELOCATE: return "physical_relocate";
        default: return "idle";
    }
}

int tsp_pass_through_preserves_physical_touch(int strategy) {
    return strategy == TSP_PT_STRATEGY_PHYSICAL_RELOCATE ? 1 : 0;
}

void tsp_park_window_origin(double sizePt, double *outX, double *outY) {
    if (!isfinite(sizePt) || sizePt < 1.0) sizePt = TSP_DEFAULT_BUTTON_SIZE_PT;
    double v = -(sizePt * 3.0 + 100.0);
    if (outX) *outX = v;
    if (outY) *outY = v;
}
