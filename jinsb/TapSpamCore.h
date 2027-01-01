// TapSpamCore.h - portable C core of the TapSpam (長押し連打ボタン) tweak.
//
// No UIKit / Foundation dependencies: the same code is compiled into the app (jinsb/TapSpamCore.c,
// linked with the TapSpam tweak assembly) and into the host tests (tools/test_tapspam_core.c via
// tools/test_tapspam.js).
//
// What it models
//   * Configuration + clamping (button size 44..240 pt, shape circle/rounded/square, opacity,
//     longPressDelayMs, baseRateHz 5..30, maxRateHz base..40, rateTolerance 0..50 %, tapHoldMs,
//     jitterMs, dragThresholdPt, maxHoldMs).
//   * Button geometry: circle / rounded-rect / square hit test, clamping the button centre inside the
//     upright display, default bottom-right position, and uniform random spam points strictly inside the
//     visible button shape (circle: uniform disk via sqrt(u); rounded/square: inner rectangle/rounded rect)
//     clamped to the screen.
//   * Rate scheduling: each tap's interval is chosen from baseRate ± rateTolerance %, hard-capped by
//     maxRateHz, with a tiny ± jitterMs interval perturbation kept inside the same band
//     (rateTolerance = 0 gives a fixed interval). tapHoldMs gets a small ± variation.
//   * The long-press / drag / spam state machine:
//       IDLE -> WAITING (finger down) -> SPAMMING (after longPressDelayMs, unless dragged)
//       WAITING -> DRAGGING (moved more than dragThresholdPt before long press)
//       SPAMMING -> SPAM_STOPPED (maxHoldMs / hard 60 s cap; finger may still be down)
//       any -> IDLE on finger up/cancel
//     SPAMMING emits TAP_DOWN / TAP_UP actions (the tweak sends them through TouchInject at a random
//     point inside the button). While SPAMMING, movement is ignored (the button does not move).
//   * Sample statistics (min/max/mean/stddev) used by status for measured rate and coordinate spread.
//   * Touch gate: owns the physical/simulated session, decides pass-through for new touches while a
//     finger/simulate hold is active (so synthetic taps never hit the button), and accepts moves/ends
//     ONLY from the physical touch that started the session (synthetic/other touches are rejected; a
//     simulated hold is only ended by the timer/MCP, never by a stray touch).
#ifndef TAPSPAM_CORE_H
#define TAPSPAM_CORE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define TSP_DEFAULT_BUTTON_SIZE_PT 72.0
#define TSP_MIN_BUTTON_SIZE_PT 44.0
#define TSP_MAX_BUTTON_SIZE_PT 240.0
#define TSP_DEFAULT_OPACITY 0.65
#define TSP_MIN_OPACITY 0.15
#define TSP_MAX_OPACITY 1.0
#define TSP_DEFAULT_LONG_PRESS_MS 250.0
#define TSP_MIN_LONG_PRESS_MS 50.0
#define TSP_MAX_LONG_PRESS_MS 3000.0
#define TSP_DEFAULT_BASE_RATE_HZ 15.0
#define TSP_MIN_BASE_RATE_HZ 5.0
#define TSP_MAX_BASE_RATE_HZ 30.0
#define TSP_DEFAULT_MAX_RATE_HZ 25.0
#define TSP_MIN_MAX_RATE_HZ 5.0
#define TSP_MAX_MAX_RATE_HZ 40.0
#define TSP_DEFAULT_RATE_TOLERANCE_PCT 20.0
#define TSP_MAX_RATE_TOLERANCE_PCT 50.0
#define TSP_DEFAULT_TAP_HOLD_MS 15.0
#define TSP_MIN_TAP_HOLD_MS 1.0
#define TSP_MAX_TAP_HOLD_MS 200.0
#define TSP_DEFAULT_JITTER_MS 1.0
#define TSP_MAX_JITTER_MS 10.0
#define TSP_DEFAULT_DRAG_THRESHOLD_PT 12.0
#define TSP_MIN_DRAG_THRESHOLD_PT 4.0
#define TSP_MAX_DRAG_THRESHOLD_PT 50.0
#define TSP_DEFAULT_MAX_HOLD_MS 0.0       // 0 = no user limit (hard cap TSP_HARD_MAX_HOLD_MS still applies)
#define TSP_HARD_MAX_HOLD_MS 60000.0      // runaway safety cap while a finger is held
#define TSP_POINT_EDGE_PAD_PT 1.5         // random tap points stay this far inside the visible button edge
#define TSP_DEFAULT_MARGIN_RIGHT_PT 24.0
#define TSP_DEFAULT_MARGIN_BOTTOM_PT 56.0

typedef enum {
    TSP_SHAPE_CIRCLE = 0,                 // uniform disk spam points
    TSP_SHAPE_ROUNDED = 1,                // rounded rect (corner radius min(18, size*0.28))
    TSP_SHAPE_SQUARE = 2,                 // full square
} TspShape;

typedef enum {
    TSP_STATE_IDLE = 0,
    TSP_STATE_WAITING = 1,                // finger is down, waiting for longPressDelayMs
    TSP_STATE_SPAMMING = 2,               // long press reached, sending TAP_DOWN / TAP_UP
    TSP_STATE_DRAGGING = 3,               // finger moved beyond dragThresholdPt before long press
    TSP_STATE_SPAM_STOPPED = 4,           // max hold reached; waiting for finger up
} TspState;

typedef enum {
    TSP_ACTION_NONE = 0,
    TSP_ACTION_TAP_DOWN = 1,
    TSP_ACTION_TAP_UP = 2,
    TSP_ACTION_SPAM_STOPPED = 3,
} TspAction;

typedef struct {
    double buttonSizePt;
    double opacity;
    double longPressDelayMs;
    double baseRateHz;
    double maxRateHz;
    double rateTolerancePct;
    double tapHoldMs;
    double jitterMs;
    double dragThresholdPt;
    double maxHoldMs;
    int shape;                            // TspShape
} TspConfig;

// Summary of finite samples (population stddev). count = number of finite values used.
typedef struct {
    int count;
    double min, max, mean, stddev;
} TspSummary;

typedef struct {
    int state;                            // TspState
    int tapDown;                          // 1 while a synthetic tap-down has been emitted and not yet up
    double pressStartAt;                  // CACurrentMediaTime seconds
    double longPressAt;                   // pressStartAt + longPressDelayMs/1000
    double spamStartAt;
    double cycleStartAt;
    double nextDownAt;
    double nextUpAt;
    double pressUx, pressUy;              // finger-down upright point
    double currentUx, currentUy;          // latest touch upright point
    double downUx, downUy;                // point of the pending synthetic tap-down
    double lastIntervalMs;                // interval chosen for the next cycle
    double lastUpAt;
    long long downCount, upCount;         // actions emitted by the machine (cumulative per machine)
} TspMachine;

const char *tsp_shape_name(int shape);
int tsp_shape_from_string(const char *name);
const char *tsp_state_name(int state);
const char *tsp_action_name(int action);

void tsp_config_defaults(TspConfig *c);
void tsp_config_clamp(TspConfig *c);
double tsp_rate_lower_hz(const TspConfig *c);
double tsp_rate_upper_hz(const TspConfig *c);
double tsp_next_interval_ms(const TspConfig *c, double uRate, double uJitter);
double tsp_next_hold_ms(const TspConfig *c, double uHold);
double tsp_effective_max_hold_ms(const TspConfig *c);

// Visual corner radius / shape membership of a point in a width x height view's own coordinates.
double tsp_corner_radius(int shape, double sizePt);
int tsp_point_in_button(int shape, double px, double py, double width, double height);

// Clamp the button centre so the whole button box stays inside uprightW x uprightH, and the default
// bottom-right centre. Non-finite inputs fall back to the display centre.
void tsp_clamp_button_center(double cx, double cy, double uprightW, double uprightH, double sizePt,
                             double *ox, double *oy);
void tsp_default_button_center(double uprightW, double uprightH, double sizePt, double *ox, double *oy);

// Pick a random spam point (upright logical points) strictly inside the visible button shape centered at
// (centerXU, centerYU): circle = uniform disk (r = R*sqrt(u1), theta = 2*pi*u2), rounded/square = inner
// shape from u1/u2, leaving TSP_POINT_EDGE_PAD_PT inside the edge, then clamped to [0,uprightW]x[0,uprightH].
// Returns 1 on success, 0 for invalid geometry.
int tsp_pick_tap_point(int shape, double centerXU, double centerYU, double sizePt,
                       double uprightW, double uprightH, double u1, double u2,
                       double *outX, double *outY);

void tsp_summarize(const double *values, int count, TspSummary *out);

// ---------------- long-press / drag / spam state machine ----------------
void tsp_machine_reset(TspMachine *m);
void tsp_machine_begin(TspMachine *m, double nowSec, double ux, double uy, const TspConfig *cfg);
// Returns 1 when the touch is in drag mode (moved > dragThresholdPt while WAITING, or already DRAGGING).
// In SPAMMING movement is ignored (returns 0; the button stays where it is).
int tsp_machine_move(TspMachine *m, double nowSec, double ux, double uy, double dragThresholdPt);
// Advances the state machine. Returns 1 when an action was produced in *actionOut (NONE otherwise).
int tsp_machine_tick(TspMachine *m, double nowSec, const TspConfig *cfg,
                     double uRate, double uJitter, double uHold, TspAction *actionOut);
// Finger up/cancel: returns 1 when a synthetic tap-down is still pending (the caller MUST send up/cancel
// through TouchInject). Resets state to IDLE and clears tapDown.
int tsp_machine_end(TspMachine *m);
void tsp_machine_down_failed(TspMachine *m, double nowSec);
int tsp_machine_pending_down(const TspMachine *m);
int tsp_machine_holding(const TspMachine *m);
int tsp_machine_spamming(const TspMachine *m);
int tsp_machine_dragging(const TspMachine *m);

// ---------------- touch gate: pass-through + session ownership ----------------
// The button's window/view handlers ask this gate (and the hitTest pass-through flag) what to do with a
// touch. While `holding` (physical finger or simulated hold), `simulated` or `passThrough` is set, every
// NEW touch (e.g. a synthetic tap from TouchInject inside the button shape) is ignored by touchesBegan and
// the window must answer hitTest:nil/pointInside:NO so the tap goes to the game below. Only the physical
// touch whose id equals `activeTouchId` may move/drag or end a physical session; synthetic up events
// (different touch id) never end the physical hold or the simulated hold, and never add a session or a
// short press. A simulated hold is ended only through tsp_gate_force_end() (timer/MCP/abort).
typedef struct TspTouchGate {
    int holding;               // a session owns the button (physical finger or simulated hold)
    int simulated;             // holding is an MCP simulate; no physical touch
    int passThrough;           // hitTest/pointInside must pass new touches through to lower windows/game
    uint64_t activeTouchId;    // remote UITouch identity of the physical session (0 for simulated/none)
    long long acceptedBegins;  // physical/simulated sessions accepted (1 per simulate, 1 per physical press)
    long long ignoredNewTouches;    // new touches rejected while holding/simulated/pass-through (synthetic/extra fingers)
    long long rejectedOtherTouches; // moves/ends of a non-owner touch (synthetic/other fingers) rejected
    long long acceptedEnds;         // owner ends accepted
} TspTouchGate;

void tsp_gate_init(TspTouchGate *g);
int tsp_gate_begin(TspTouchGate *g, uint64_t touchId);
int tsp_gate_begin_simulated(TspTouchGate *g);
int tsp_gate_move(TspTouchGate *g, uint64_t touchId);
// Returns 1 only when the active physical touch ends/cancels the session; clears holding/passThrough and
// resets activeTouchId. Simulated sessions and other touch ids are rejected (returns 0) and counted.
int tsp_gate_end(TspTouchGate *g, uint64_t touchId, int cancelled, int *outWasSimulated);
int tsp_gate_should_pass_through(const TspTouchGate *g, int spamActive);
void tsp_gate_set_pass_through(TspTouchGate *g, int on);
void tsp_gate_force_end(TspTouchGate *g);

// Guard for the SpringBoard-level remote hit-test replacement: only the tweak's own twin classes may be
// touched (names "TapSpamButtonWindow" and "TapSpamButtonView", optionally with the runtime's "_rl" suffix
// when a name was already taken). Replacing a shared superclass such as UIWindow/UIView would zero
// hit-testing for every SpringBoard window and drop touches instead of passing them to the game.
int tsp_remote_class_matches(const char *windowClassName, const char *viewClassName);

// ---------------- pass-through strategy (physical hold vs simulate) ----------------
// The physical and simulated holds need different pass-through layers:
//   * simulate (no physical finger): hide the window + userInteractionEnabled=NO (nothing to preserve),
//   * physical hold: NEVER change userInteractionEnabled or hidden (on iOS that cancels the existing
//     UITouch and ends the hold immediately, as seen on device: "orange waiting then ends"); instead park
//     the capture window completely off-screen so synthetic taps cannot hit it while the existing touch
//     stays bound to its view. The button is shown again when the session ends.
typedef enum {
    TSP_PT_STRATEGY_IDLE = 0,
    TSP_PT_STRATEGY_SIMULATE_HIDDEN = 1,
    TSP_PT_STRATEGY_PHYSICAL_RELOCATE = 2,
} TspPassThroughStrategy;

int tsp_pass_through_strategy(int holding, int simulated, int spamActive);
const char *tsp_pass_through_strategy_name(int strategy);
// 1 only for the physical relocation strategy (keeps the existing physical UITouch alive).
int tsp_pass_through_preserves_physical_touch(int strategy);
// Completely off-screen window origin (same window size) used while a physical finger holds the button.
void tsp_park_window_origin(double sizePt, double *outX, double *outY);

#ifdef __cplusplus
}
#endif

#endif // TAPSPAM_CORE_H
