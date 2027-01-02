// TouchInjectCore.c - portable C core of the TouchInject tweak (see TouchInjectCore.h).
#include "TouchInjectCore.h"

#include <math.h>
#include <string.h>

const char *ti_error_string(int code) {
    switch (code) {
        case TI_OK: return "ok";
        case TI_ERR_ARG: return "invalid argument or screen geometry";
        case TI_ERR_NONFINITE: return "x and y must be finite numbers";
        case TI_ERR_RANGE: return "point is outside the display bounds";
        case TI_ERR_SPACE: return "unknown space (use upright, natural or normalized)";
        case TI_ERR_PHASE: return "unknown phase (use down, move, up or cancel)";
        default: return "unknown error";
    }
}

int ti_norm_rotation(int rotation) {
    if (rotation == -1) return -1;
    int r = rotation % 360;
    if (r < 0) r += 360;
    if (r == 0 || r == 90 || r == 180 || r == 270) return r;
    return -1;
}

static int norm_rot_or_zero(int rotation) {
    int r = ti_norm_rotation(rotation);
    return r < 0 ? 0 : r;
}

void ti_logical_to_natural(int rotation, double naturalW, double naturalH,
                           double lx, double ly, double *nx, double *ny) {
    double x = 0.0, y = 0.0;
    switch (norm_rot_or_zero(rotation)) {
        case 90:  x = naturalW - ly; y = lx; break;
        case 180: x = naturalW - lx; y = naturalH - ly; break;
        case 270: x = ly; y = naturalH - lx; break;
        default:  x = lx; y = ly; break;
    }
    if (nx) *nx = x;
    if (ny) *ny = y;
}

void ti_natural_to_logical(int rotation, double naturalW, double naturalH,
                           double nx, double ny, double *lx, double *ly) {
    double x = 0.0, y = 0.0;
    switch (norm_rot_or_zero(rotation)) {
        case 90:  x = ny; y = naturalW - nx; break;
        case 180: x = naturalW - nx; y = naturalH - ny; break;
        case 270: x = naturalH - ny; y = nx; break;
        default:  x = nx; y = ny; break;
    }
    if (lx) *lx = x;
    if (ly) *ly = y;
}

void ti_logical_size(int rotation, double naturalW, double naturalH, double *w, double *h) {
    int r = norm_rot_or_zero(rotation);
    if (r == 90 || r == 270) {
        if (w) *w = naturalH;
        if (h) *h = naturalW;
    } else {
        if (w) *w = naturalW;
        if (h) *h = naturalH;
    }
}

TiWindowMode ti_window_mode(double winW, double winH, double naturalW, double naturalH) {
    double eps = 1.0;
    if (winW > 1.0 && winH > 1.0 && naturalW > 1.0 && naturalH > 1.0) {
        if (fabs(winW - naturalW) <= eps && fabs(winH - naturalH) <= eps) return TI_WINDOW_NATURAL;
        if (fabs(winW - naturalH) <= eps && fabs(winH - naturalW) <= eps) return TI_WINDOW_ROTATED;
        return (winW > winH) ? TI_WINDOW_ROTATED : TI_WINDOW_NATURAL;
    }
    return TI_WINDOW_NATURAL;
}

void ti_window_to_natural(TiWindowMode mode, int rotation, double naturalW, double naturalH,
                          double wx, double wy, double *nx, double *ny) {
    if (mode == TI_WINDOW_ROTATED) {
        ti_logical_to_natural(rotation, naturalW, naturalH, wx, wy, nx, ny);
    } else {
        if (nx) *nx = wx;
        if (ny) *ny = wy;
    }
}

void ti_window_local_to_natural(TiWindowMode mode, int rotation, double naturalW, double naturalH,
                                double frameX, double frameY, double localX, double localY,
                                double *nx, double *ny, double *ux, double *uy) {
    double sx = frameX + localX;
    double sy = frameY + localY;
    if (mode == TI_WINDOW_ROTATED) {
        // rotated window: frame + local are upright logical coordinates of the current orientation
        if (ux) *ux = sx;
        if (uy) *uy = sy;
        ti_logical_to_natural(rotation, naturalW, naturalH, sx, sy, nx, ny);
    } else {
        // natural window: frame + local are natural portrait coordinates
        if (nx) *nx = sx;
        if (ny) *ny = sy;
        ti_natural_to_logical(rotation, naturalW, naturalH, sx, sy, ux, uy);
    }
}

void ti_clamp_test_offset(double dx, double dy, double width, double height, double margin, double *ox, double *oy) {
    if (!isfinite(dx)) dx = 0.0;
    if (!isfinite(dy)) dy = 0.0;
    if (!(width > 2.0 * margin + 1.0)) margin = (width > 2.0) ? (width / 2.0 - 0.5) : 0.0;
    if (!(height > 2.0 * margin + 1.0)) margin = (height > 2.0) ? (height / 2.0 - 0.5) : 0.0;
    if (margin < 0.0) margin = 0.0;
    double maxX = width / 2.0 - margin;
    double maxY = height / 2.0 - margin;
    if (maxX < 0.0) maxX = 0.0;
    if (maxY < 0.0) maxY = 0.0;
    if (dx < -maxX) dx = -maxX;
    if (dx > maxX) dx = maxX;
    if (dy < -maxY) dy = -maxY;
    if (dy > maxY) dy = maxY;
    if (ox) *ox = dx;
    if (oy) *oy = dy;
}

void ti_drag_point(double fromX, double fromY, double toX, double toY, int index, int count, double *ox, double *oy) {
    if (count < 1) count = 1;
    if (index < 0) index = 0;
    if (index > count) index = count;
    double t = (double)index / (double)count;
    if (ox) *ox = fromX + (toX - fromX) * t;
    if (oy) *oy = fromY + (toY - fromY) * t;
}

int ti_finger_is_residual(double downAtSec, double nowSec, double thresholdMs) {
    if (!isfinite(downAtSec) || !isfinite(nowSec) || downAtSec <= 0.0) return 0;
    if (!isfinite(thresholdMs) || thresholdMs <= 0.0) thresholdMs = TI_RESIDUAL_DOWN_MS;
    if (nowSec <= downAtSec) return 0;
    return ((nowSec - downAtSec) * 1000.0 > thresholdMs) ? 1 : 0;
}

int ti_cancel_all_finger_ids(int *ids, int max) {
    if (!ids || max <= 0) return 0;
    int n = max < TI_MAX_FINGERS ? max : TI_MAX_FINGERS;
    for (int i = 0; i < n; i++) ids[i] = i;
    return n;
}

int ti_phase_needs_release(int downOk, int upOk, int downAttempted) {
    if (downOk) return upOk ? 0 : 1;
    return downAttempted ? 1 : 0;
}

int ti_space_from_string(const char *name) {
    if (!name) return -1;
    if (!strcmp(name, "upright") || !strcmp(name, "logical") || !strcmp(name, "points") || !strcmp(name, "pt")) return TI_SPACE_UPRIGHT;
    if (!strcmp(name, "natural") || !strcmp(name, "portrait")) return TI_SPACE_NATURAL;
    if (!strcmp(name, "normalized") || !strcmp(name, "normalised") || !strcmp(name, "norm")) return TI_SPACE_NORMALIZED;
    return -1;
}

const char *ti_space_name(int space) {
    switch (space) {
        case TI_SPACE_UPRIGHT: return "upright";
        case TI_SPACE_NATURAL: return "natural";
        case TI_SPACE_NORMALIZED: return "normalized";
        default: return "?";
    }
}

int ti_phase_from_string(const char *name) {
    if (!name) return -1;
    if (!strcmp(name, "down")) return TI_PHASE_DOWN;
    if (!strcmp(name, "move") || !strcmp(name, "drag")) return TI_PHASE_MOVE;
    if (!strcmp(name, "up")) return TI_PHASE_UP;
    if (!strcmp(name, "cancel") || !strcmp(name, "cancelled") || !strcmp(name, "canceled")) return TI_PHASE_CANCEL;
    return -1;
}

const char *ti_phase_name(int phase) {
    switch (phase) {
        case TI_PHASE_DOWN: return "down";
        case TI_PHASE_MOVE: return "move";
        case TI_PHASE_UP: return "up";
        case TI_PHASE_CANCEL: return "cancel";
        default: return "?";
    }
}

static const char *const kTiApiNames[TI_API_COUNT] = {
    "iohid_local", "iohid_sb", "sb_enqueue"
};

int ti_api_from_string(const char *name) {
    if (!name) return -1;
    if (!strcmp(name, "auto")) return -1;
    for (int i = 0; i < TI_API_COUNT; i++) {
        if (!strcmp(name, kTiApiNames[i])) return i;
    }
    // short aliases for experiments
    if (!strcmp(name, "local") || !strcmp(name, "bytes") || !strcmp(name, "sb_bytes")) return TI_API_IOHID_LOCAL;
    if (!strcmp(name, "sb") || !strcmp(name, "sb_hid") || !strcmp(name, "frame")) return TI_API_IOHID_SB;
    if (!strcmp(name, "enqueue") || !strcmp(name, "sb_enqueue_hid")) return TI_API_SB_ENQUEUE;
    // bks_send is known but permanently disabled: calling BKSHIDEventSendToFocusedProcess(event) without
    // BKSHIDEventSetDigitizerInfo/context binding crashed jinsb on iOS 27.2.1.
    if (!strcmp(name, "bks_send") || !strcmp(name, "bks") || !strcmp(name, "bkks") || !strcmp(name, "bks_focused")) return TI_API_DISABLED;
    return -1;
}

const char *ti_api_name(int api) {
    if (api == TI_API_DISABLED) return "bks_send";
    if (api < 0 || api >= TI_API_COUNT) return "auto";
    return kTiApiNames[api];
}

int ti_auto_api_order(int index) {
    if (index == 0) return TI_API_IOHID_LOCAL;
    if (index == 1) return TI_API_IOHID_SB;
    return -1;
}

int ti_api_is_auto_candidate(int api) {
    return (api == TI_API_IOHID_LOCAL || api == TI_API_IOHID_SB) ? 1 : 0;
}

int ti_convert_point(double x, double y, int space, int rotation, double naturalW, double naturalH,
                     TiConversion *out) {
    if (!out) return TI_ERR_ARG;
    memset(out, 0, sizeof *out);
    if (!(naturalW > 1.0) || !(naturalH > 1.0) || !isfinite(naturalW) || !isfinite(naturalH)) return TI_ERR_ARG;
    int rot = norm_rot_or_zero(rotation);
    out->rotation = rot;
    out->naturalW = naturalW;
    out->naturalH = naturalH;
    double uprightW = 0.0, uprightH = 0.0;
    ti_logical_size(rot, naturalW, naturalH, &uprightW, &uprightH);
    out->uprightW = uprightW;
    out->uprightH = uprightH;
    out->space = space;
    if (!isfinite(x) || !isfinite(y)) return TI_ERR_NONFINITE;

    double ux = 0.0, uy = 0.0;
    if (space == TI_SPACE_UPRIGHT) {
        ux = x; uy = y;
        if (ux < -0.5 || uy < -0.5 || ux > uprightW + 0.5 || uy > uprightH + 0.5) return TI_ERR_RANGE;
        if (ux < 0.0) ux = 0.0; if (uy < 0.0) uy = 0.0;
        if (ux > uprightW) ux = uprightW; if (uy > uprightH) uy = uprightH;
    } else if (space == TI_SPACE_NORMALIZED) {
        if (x < -0.001 || y < -0.001 || x > 1.001 || y > 1.001) return TI_ERR_RANGE;
        if (x < 0.0) x = 0.0; if (y < 0.0) y = 0.0;
        if (x > 1.0) x = 1.0; if (y > 1.0) y = 1.0;
        ux = x * uprightW; uy = y * uprightH;
    } else if (space == TI_SPACE_NATURAL) {
        if (x < -0.5 || y < -0.5 || x > naturalW + 0.5 || y > naturalH + 0.5) return TI_ERR_RANGE;
        double nx = x, ny = y;
        if (nx < 0.0) nx = 0.0; if (ny < 0.0) ny = 0.0;
        if (nx > naturalW) nx = naturalW; if (ny > naturalH) ny = naturalH;
        out->naturalX = nx; out->naturalY = ny;
        out->rawX = nx / naturalW; out->rawY = ny / naturalH;
        ti_natural_to_logical(rot, naturalW, naturalH, nx, ny, &ux, &uy);
        out->uprightX = ux; out->uprightY = uy;
        return TI_OK;
    } else {
        out->space = -1;
        return TI_ERR_SPACE;
    }

    double nx = 0.0, ny = 0.0;
    ti_logical_to_natural(rot, naturalW, naturalH, ux, uy, &nx, &ny);
    if (nx < 0.0) nx = 0.0; if (ny < 0.0) ny = 0.0;
    if (nx > naturalW) nx = naturalW; if (ny > naturalH) ny = naturalH;
    out->uprightX = ux; out->uprightY = uy;
    out->naturalX = nx; out->naturalY = ny;
    out->rawX = nx / naturalW; out->rawY = ny / naturalH;
    return TI_OK;
}

double ti_clamp_duration(double ms) {
    if (!isfinite(ms) || ms <= 0.0) return TI_DEFAULT_DURATION_MS;
    if (ms < TI_MIN_DURATION_MS) return TI_MIN_DURATION_MS;
    if (ms > TI_MAX_DURATION_MS) return TI_MAX_DURATION_MS;
    return ms;
}

int ti_finger_valid(int fingerId) {
    return fingerId >= 0 && fingerId < TI_MAX_FINGERS;
}

int ti_finger_index(int fingerId) { return fingerId + 1; }
int ti_finger_identity(int fingerId) { return fingerId + 3; }

const char *ti_finger_role_name(int fingerId) {
    switch (fingerId) {
        case TI_FINGER_ID_DEFAULT: return "default";
        case TI_FINGER_ID_TAPSPAM: return "tapspam";
        case TI_FINGER_ID_AUTOAIM: return "autoaim";
        case TI_FINGER_ID_EXTRA: return "extra";
        default: return "unassigned";
    }
}

int ti_synthetic_finger_matches(uint32_t index, uint32_t identity) {
    for (int id = 0; id < TI_MAX_FINGERS; id++) {
        if ((uint32_t)ti_finger_index(id) == index && (uint32_t)ti_finger_identity(id) == identity) return id;
    }
    return -1;
}

void ti_physical_init(TiPhysicalTracker *t) {
    if (t) memset(t, 0, sizeof *t);
}

int ti_physical_update(TiPhysicalTracker *t, uint32_t index, uint32_t identity, int range, int touch, int cancelled) {
    if (!t) return TI_PHYS_IGNORED_INVALID;
    if (index == 0 && identity == 0) { t->ignoredInvalid++; return TI_PHYS_IGNORED_INVALID; }
    if (ti_synthetic_finger_matches(index, identity) >= 0) { t->ignoredSynthetic++; return TI_PHYS_IGNORED_SYNTHETIC; }
    int slot = -1;
    for (int i = 0; i < t->count; i++) {
        if (t->index[i] == index && t->identity[i] == identity) { slot = i; break; }
    }
    int down = (range && touch && !cancelled) ? 1 : 0;
    if (down) {
        if (slot >= 0) { t->updates++; return TI_PHYS_UPDATED; }
        if (t->count >= TI_PHYS_MAX_FINGERS) { t->ignoredInvalid++; return TI_PHYS_IGNORED_INVALID; }
        t->index[t->count] = index;
        t->identity[t->count] = identity;
        t->count++;
        t->adds++;
        return TI_PHYS_ADDED;
    }
    if (slot >= 0) {
        for (int i = slot; i + 1 < t->count; i++) {
            t->index[i] = t->index[i + 1];
            t->identity[i] = t->identity[i + 1];
        }
        t->count--;
        t->removes++;
        return TI_PHYS_REMOVED;
    }
    t->ignoredInvalid++;
    return TI_PHYS_IGNORED_INVALID;
}

int ti_physical_active(const TiPhysicalTracker *t) { return (t && t->count > 0) ? 1 : 0; }
int ti_physical_count(const TiPhysicalTracker *t) { return t ? t->count : 0; }

int ti_physical_snapshot(const TiPhysicalTracker *t, uint32_t *outIndex, uint32_t *outIdentity, int max) {
    if (!t || max <= 0) return 0;
    int n = t->count < max ? t->count : max;
    for (int i = 0; i < n; i++) {
        if (outIndex) outIndex[i] = t->index[i];
        if (outIdentity) outIdentity[i] = t->identity[i];
    }
    return n;
}

uint32_t ti_hand_event_mask(int phase) {
    switch (phase) {
        case TI_PHASE_MOVE: return TI_DIGITIZER_EVENT_POSITION;
        case TI_PHASE_DOWN:
        case TI_PHASE_UP:
        case TI_PHASE_CANCEL:
        default: return TI_DIGITIZER_EVENT_TOUCH;
    }
}

uint32_t ti_finger_event_mask(int phase) {
    switch (phase) {
    case TI_PHASE_MOVE: return TI_DIGITIZER_EVENT_POSITION;
    case TI_PHASE_CANCEL: return TI_DIGITIZER_EVENT_RANGE | TI_DIGITIZER_EVENT_TOUCH | TI_DIGITIZER_EVENT_CANCEL;
    case TI_PHASE_UP: return TI_DIGITIZER_EVENT_TOUCH;   // reference touch injection: up = touch-changed only (range/touch 0)
    case TI_PHASE_DOWN:
    default: return TI_DIGITIZER_EVENT_RANGE | TI_DIGITIZER_EVENT_TOUCH;
    }
}

int ti_hand_range(int phase) {
    (void)phase;
    return 0;
}

int ti_hand_touch(int phase) {
    return (phase == TI_PHASE_DOWN || phase == TI_PHASE_MOVE) ? 1 : 0;
}

int ti_finger_range(int phase) {
    return (phase == TI_PHASE_DOWN || phase == TI_PHASE_MOVE) ? 1 : 0;
}

int ti_finger_touch(int phase) {
    return (phase == TI_PHASE_DOWN || phase == TI_PHASE_MOVE) ? 1 : 0;
}

static void put_x(uint8_t *frame, int reg, uint64_t v) {
    memcpy(TI_FRAME_X(frame, reg), &v, sizeof v);
}

static void put_q(uint8_t *frame, int reg, double v) {
    uint64_t bits = 0;
    memcpy(&bits, &v, sizeof bits);
    memcpy(TI_FRAME_Q(frame, reg), &bits, sizeof bits);
}

static void put_stack(uint8_t *frame, int slot, uint64_t v) {
    memcpy(TI_FRAME_STACK(frame, slot), &v, sizeof v);
}

void ti_pack_finger_frame(uint8_t frame[TI_FRAME_SIZE], uint64_t timestamp,
                          uint32_t index, uint32_t identity, uint32_t eventMask,
                          double x, double y, double z, double tipPressure, double twist,
                          int range, int touch, uint32_t options) {
    if (!frame) return;
    memset(frame, 0, TI_FRAME_SIZE);
    put_x(frame, 0, 0);                                  // allocator NULL
    put_x(frame, 1, timestamp);
    put_x(frame, 2, index);
    put_x(frame, 3, identity);
    put_x(frame, 4, eventMask);
    put_q(frame, 0, x);
    put_q(frame, 1, y);
    put_q(frame, 2, z);
    put_q(frame, 3, tipPressure);
    put_q(frame, 4, twist);
    put_x(frame, 5, (uint64_t)(range ? 1 : 0));
    put_x(frame, 6, (uint64_t)(touch ? 1 : 0));
    put_x(frame, 7, options);
}

void ti_pack_parent_frame(uint8_t frame[TI_FRAME_SIZE + TI_STACK_SIZE], uint64_t timestamp,
                          uint32_t transducerType, uint32_t index, uint32_t identity,
                          uint32_t eventMask, uint32_t buttonMask,
                          double x, double y, double z, double tipPressure, double barrelPressure,
                          int range, int touch, uint32_t options) {
    if (!frame) return;
    memset(frame, 0, TI_FRAME_SIZE + TI_STACK_SIZE);
    put_x(frame, 0, 0);                                  // allocator NULL
    put_x(frame, 1, timestamp);
    put_x(frame, 2, transducerType);
    put_x(frame, 3, index);
    put_x(frame, 4, identity);
    put_x(frame, 5, eventMask);
    put_x(frame, 6, buttonMask);
    put_q(frame, 0, x);
    put_q(frame, 1, y);
    put_q(frame, 2, z);
    put_q(frame, 3, tipPressure);
    put_q(frame, 4, barrelPressure);
    put_x(frame, 7, (uint64_t)(range ? 1 : 0));
    put_stack(frame, 0, (uint64_t)(touch ? 1 : 0));
    put_stack(frame, 1, options);
}
