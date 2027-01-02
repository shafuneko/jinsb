// TouchInjectCore.h - portable C core of the TouchInject (合成タッチ注入) tweak.
//
// This file has no UIKit / Foundation dependencies so the same code is compiled into the app
// (jinsb/TouchInjectCore.c, linked with the TouchInject tweak assembly) and into the host tests
// (tools/test_touchinject_core.c via tools/test_touchinject.js).
//
// Coordinates:
//   * upright  : logical points of the current UI orientation (what the ESP canvas / KnivesESP scene uses,
//                e.g. 1194 x 834 on iPad13,4 in landscape, 874 x 402 on iPhone 17 in landscape).
//   * natural  : device natural portrait points (origin top-left, x right, y down; naturalW = shorter side,
//                naturalH = longer side; e.g. 834 x 1194 on iPad13,4).
//   * normalized: caller input 0..1 of the upright display; the raw HID coordinate sent to SpringBoard is
//                0..1 in NATURAL portrait axes (rawX = naturalX / naturalW, rawY = naturalY / naturalH).
//
// Rotation convention (same as TouchGuardCore / ScriptCanvas):
//   natural = natural_of(upright, rotation)
//     0:   (x, y) = (lx, ly)
//     90:  (x, y) = (naturalW - ly, lx)          (UIInterfaceOrientationLandscapeLeft, activeInterfaceOrientation 3)
//     180: (x, y) = (naturalW - lx, naturalH - ly)
//     270: (x, y) = (ly, naturalH - lx)          (UIInterfaceOrientationLandscapeRight, activeInterfaceOrientation 4)
//   upright = upright_of(natural, rotation)
//     0:   (lx, ly) = (x, y)
//     90:  (lx, ly) = (y, naturalW - x)
//     180: (lx, ly) = (naturalW - x, naturalH - y)
//     270: (lx, ly) = (naturalH - y, x)
#ifndef TOUCHINJECT_CORE_H
#define TOUCHINJECT_CORE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define TI_MAX_FINGERS 8
#define TI_DEFAULT_DURATION_MS 30.0
#define TI_MIN_DURATION_MS 1.0
#define TI_MAX_DURATION_MS 5000.0
#define TI_RESIDUAL_DOWN_MS 5000.0       // a synthetic finger down longer than this is flagged residualDown in status

// Call frame layout the pump / Bridge use for ___invoking___: x0-x7 at +0x00, x8 at +0x40, q0-q7 at
// +0x50 (16 bytes each), stack arguments at +0xE0 (8 bytes each).
#define TI_FRAME_SIZE 0xE0
#define TI_STACK_SIZE 0x10
#define TI_FRAME_X(frame, i) ((frame) + 8 * (i))
#define TI_FRAME_Q(frame, i) ((frame) + 0x50 + 16 * (i))
#define TI_FRAME_STACK(frame, i) ((frame) + TI_FRAME_SIZE + 8 * (i))

// Digitizer sender / field constants (reference: Cmd.m finger(), ZXTouch / AuiTO).
#define TI_SENDER_ID_TOUCH_PANEL 0x8000000817319372ULL
#define TI_SENDER_ID_FALLBACK TI_SENDER_ID_TOUCH_PANEL
#define TI_FIELD_BUILTIN 0x000B0019u
#define TI_FIELD_LEGACY_BUILTIN 0x00000004u
#define TI_FIELD_MAJOR_RADIUS 0x000B0014u
#define TI_FIELD_MINOR_RADIUS 0x000B0015u
#define TI_FINGER_RADIUS 0.04
#define TI_TRANSDUCER_HAND 3u
#define TI_TRANSDUCER_FINGER 2u
#define TI_HAND_INDEX 0u
#define TI_HAND_IDENTITY 1u

// IOHIDDigitizerEventMask bits (kIOHIDDigitizerEvent*).
#define TI_DIGITIZER_EVENT_RANGE 0x01u
#define TI_DIGITIZER_EVENT_TOUCH 0x02u
#define TI_DIGITIZER_EVENT_POSITION 0x04u
#define TI_DIGITIZER_EVENT_IDENTITY 0x20u
#define TI_DIGITIZER_EVENT_CANCEL 0x80u

typedef enum {
    TI_SPACE_UPRIGHT = 0,
    TI_SPACE_NATURAL = 1,
    TI_SPACE_NORMALIZED = 2,
} TiSpace;

typedef enum {
    TI_PHASE_DOWN = 0,
    TI_PHASE_MOVE = 1,
    TI_PHASE_UP = 2,
    TI_PHASE_CANCEL = 3,
} TiPhase;

typedef enum {
    TI_WINDOW_NATURAL = 0,       // window points are natural portrait points
    TI_WINDOW_ROTATED = 1,       // window points are upright logical points of the current orientation
} TiWindowMode;

typedef enum {
    TI_API_IOHID_LOCAL = 0,      // build in jinsb, IOHIDEventCreateWithBytes + dispatch in SpringBoard
    TI_API_IOHID_SB = 1,         // build + dispatch entirely in SpringBoard
    TI_API_SB_ENQUEUE = 2,       // experimental only (manual api:"sb_enqueue"; never chosen by "auto")
    TI_API_COUNT = 3,
} TiApi;

#define TI_API_AUTO (-1)
#define TI_API_DISABLED (-2)     // known name removed for safety: bks_send (crashed SpringBoard on iOS 27.2.1)
#define TI_AUTO_API_COUNT 2      // "auto" only tries iohid_local -> iohid_sb

typedef struct {
    double x, y;
} TiPoint;

// Result of one coordinate conversion. `uprightW/H` is the logical display size for `rotation`.
typedef struct {
    double uprightX, uprightY, uprightW, uprightH;
    double naturalX, naturalY, naturalW, naturalH;
    double rawX, rawY;
    int rotation;
    int space;
} TiConversion;

// Error codes returned by ti_convert_point().
#define TI_OK 0
#define TI_ERR_ARG (-1)          // NULL output or invalid geometry (naturalW/H <= 1)
#define TI_ERR_NONFINITE (-2)    // NaN / Inf input
#define TI_ERR_RANGE (-3)        // point outside the display bounds
#define TI_ERR_SPACE (-4)        // unknown space
#define TI_ERR_PHASE (-5)        // unknown phase

const char *ti_error_string(int code);

// 0 / 90 / 180 / 270 after normalising by 360 (multiples of 90 only); -1 otherwise.
int ti_norm_rotation(int rotation);

// Upright logical point <-> natural portrait point (unsupported rotation is treated as 0).
void ti_logical_to_natural(int rotation, double naturalW, double naturalH,
                           double lx, double ly, double *nx, double *ny);
void ti_natural_to_logical(int rotation, double naturalW, double naturalH,
                           double nx, double ny, double *lx, double *ly);

// Logical display width/height for the rotation (natural size swapped for 90/270).
void ti_logical_size(int rotation, double naturalW, double naturalH, double *w, double *h);

// Which kind of window bounds (winW x winH) this is for a natural screen (portrait) naturalW x naturalH.
TiWindowMode ti_window_mode(double winW, double winH, double naturalW, double naturalH);
void ti_window_to_natural(TiWindowMode mode, int rotation, double naturalW, double naturalH,
                          double wx, double wy, double *nx, double *ny);

// Space / phase / api names.
int ti_space_from_string(const char *name);
const char *ti_space_name(int space);
int ti_phase_from_string(const char *name);
const char *ti_phase_name(int phase);
int ti_api_from_string(const char *name);
const char *ti_api_name(int api);
int ti_auto_api_order(int index);       // 0 -> iohid_local, 1 -> iohid_sb, else -1
int ti_api_is_auto_candidate(int api);  // 1 for iohid_local / iohid_sb only

// Convert an input point in `space` to upright, natural and raw HID normalized (natural axes) coordinates.
// `rotation` is 0/90/180/270 (anything else is normalised; -1/auto falls back to 0).
// Returns TI_OK or a negative TI_ERR_* code. Outputs are only written on success (on error `out` is zeroed
// except that naturalW/H and rotation are filled in when the geometry was valid).
int ti_convert_point(double x, double y, int space, int rotation, double naturalW, double naturalH,
                     TiConversion *out);

// Convert a touch point in a SpringBoard window's LOCAL coordinate system (what -[UITouch locationInView:nil]
// returns) to natural portrait and upright logical points. `frameX/frameY` is the window's frame origin in
// the window coordinate space (natural portrait points for TI_WINDOW_NATURAL windows, upright logical points
// for TI_WINDOW_ROTATED windows). Full-screen windows have origin (0,0); the TouchInject test view is a
// small window whose origin must be added (otherwise the recorded point is offset by the window origin).
void ti_window_local_to_natural(TiWindowMode mode, int rotation, double naturalW, double naturalH,
                                double frameX, double frameY, double localX, double localY,
                                double *nx, double *ny, double *ux, double *uy);

// Clamp an offset (dx, dy) from the centre of a test rectangle (width x height) so the point stays at least
// `margin` points inside the rectangle (used by test_tap / test_drag on the small SpringBoard test view).
void ti_clamp_test_offset(double dx, double dy, double width, double height, double margin, double *ox, double *oy);

// Interpolated drag point for `index` in 0..count (count >= 1): index 0 = from, index count = to.
void ti_drag_point(double fromX, double fromY, double toX, double toY, int index, int count, double *ox, double *oy);

// Residual-down detection for touchinject_status(): 1 when a finger has been down (downAtSec > 0) for more
// than thresholdMs milliseconds at nowSec (both CACurrentMediaTime seconds). Non-finite / threshold <= 0
// falls back to TI_RESIDUAL_DOWN_MS. A cleared finger has downAtSec <= 0 and is never residual.
int ti_finger_is_residual(double downAtSec, double nowSec, double thresholdMs);

// Fills ids with 0..min(max,TI_MAX_FINGERS)-1 for cancel-all cleanup and returns the number written
// (0 when ids is NULL or max <= 0). cancel-all sends up + cancel for every synthetic finger id 0..7.
int ti_cancel_all_finger_ids(int *ids, int max);

// Whether a tap/drag must send an emergency cancel/up after its primary phases:
//   1 when down succeeded but up failed (upOk == 0), or down was attempted (may have dispatched) and failed;
//   0 for a clean down+up or a pre-flight validation error (downAttempted == 0, downOk == 0).
int ti_phase_needs_release(int downOk, int upOk, int downAttempted);

// Tap down-up duration: non-finite / <= 0 -> default 30 ms; clamped to 1..5000 ms.
double ti_clamp_duration(double ms);

// Finger id (0..7). IOHID finger index = id + 1, identity = id + 3 (matches Cmd.m finger() for id 0).
int ti_finger_valid(int fingerId);

// Reserved synthetic finger ids: high ids inside 0..7 so AutoAim and TapSpam never share a finger with
// each other or with simple taps (id 0) and sit above the physical finger slots a normal touch uses
// (physical fingers usually take index 1, identity 2-5 -> ids 0/1 collide with them).
//   id 0 = default/simple taps, id 5 = TapSpam spam, id 6 = AutoAim drag, id 7 = extra/reserved.
// Mapping (matches Cmd.m finger() and the previously verified injection): index = id + 1, identity = id + 3.
#define TI_FINGER_ID_DEFAULT 0
#define TI_FINGER_ID_TAPSPAM 5
#define TI_FINGER_ID_AUTOAIM 6
#define TI_FINGER_ID_EXTRA 7
int ti_finger_index(int fingerId);
int ti_finger_identity(int fingerId);
const char *ti_finger_role_name(int fingerId);
// Returns the synthetic finger id 0..7 when (index, identity) is one of the reserved synthetic pairs,
// else -1 (a physical finger).
int ti_synthetic_finger_matches(uint32_t index, uint32_t identity);

// ---------------- physical finger detection (HID events, synthetic pairs excluded) ----------------
// Digitizer field numbers (IOHIDEventTypeDigitizer base 0x000B0000; MajorRadius=0x14 / MinorRadius=0x15
// confirm the ordering). Used by the local SpringBoard HID event hook/monitor to read finger index,
// identity, eventMask, range and touch without creating an event.
#define TI_FIELD_DIGITIZER_X 0x000B0000u
#define TI_FIELD_DIGITIZER_Y 0x000B0001u
#define TI_FIELD_DIGITIZER_BUTTON_MASK 0x000B0003u
#define TI_FIELD_DIGITIZER_TYPE 0x000B0004u
#define TI_FIELD_DIGITIZER_INDEX 0x000B0005u
#define TI_FIELD_DIGITIZER_IDENTITY 0x000B0006u
#define TI_FIELD_DIGITIZER_EVENT_MASK 0x000B0007u
#define TI_FIELD_DIGITIZER_RANGE 0x000B0008u
#define TI_FIELD_DIGITIZER_TOUCH 0x000B0009u
#define TI_PHYS_MAX_FINGERS 16
#define TI_PHYS_IGNORED_SYNTHETIC (-1)
#define TI_PHYS_IGNORED_INVALID 0
#define TI_PHYS_ADDED 1
#define TI_PHYS_REMOVED 2
#define TI_PHYS_UPDATED 3

typedef struct TiPhysicalTracker {
    uint32_t index[TI_PHYS_MAX_FINGERS];
    uint32_t identity[TI_PHYS_MAX_FINGERS];
    int count;
    long long adds, removes, updates, ignoredSynthetic, ignoredInvalid;
} TiPhysicalTracker;

void ti_physical_init(TiPhysicalTracker *t);
// Apply one digitizer finger sample. Synthetic pairs (ti_synthetic_finger_matches >= 0) are ignored and
// counted in ignoredSynthetic; range/touch=0 or cancelled=1 removes an active physical finger. Returns
// TI_PHYS_ADDED / REMOVED / UPDATED / IGNORED_SYNTHETIC / IGNORED_INVALID.
int ti_physical_update(TiPhysicalTracker *t, uint32_t index, uint32_t identity, int range, int touch, int cancelled);
int ti_physical_active(const TiPhysicalTracker *t);
int ti_physical_count(const TiPhysicalTracker *t);
// Copy active physical (index, identity) pairs (up to max) and return the number written.
int ti_physical_snapshot(const TiPhysicalTracker *t, uint32_t *outIndex, uint32_t *outIdentity, int max);

// Event masks / flags for the parent hand event and child finger event.
uint32_t ti_hand_event_mask(int phase);
uint32_t ti_finger_event_mask(int phase);
int ti_hand_range(int phase);
int ti_hand_touch(int phase);
int ti_finger_range(int phase);
int ti_finger_touch(int phase);

// Pack the call frames for IOHIDEventCreateDigitizerFingerEvent / IOHIDEventCreateDigitizerEvent.
// Layout: see TI_FRAME_SIZE (Bridge / Pump ___invoking___ layout).
//   Finger: (alloc=0, ts, index, identity, eventMask) in x0..x4,
//           (x, y, z, tipPressure, twist) in q0..q4,
//           (range, touch, options) in x5..x7.
//   Parent: (alloc=0, ts, transducerType, index, identity, eventMask, buttonMask) in x0..x6,
//           (x, y, z, tipPressure, barrelPressure) in q0..q4,
//           range in x7, touch in stack[0] (+0xE0), options in stack[1] (+0xE8).
void ti_pack_finger_frame(uint8_t frame[TI_FRAME_SIZE], uint64_t timestamp,
                          uint32_t index, uint32_t identity, uint32_t eventMask,
                          double x, double y, double z, double tipPressure, double twist,
                          int range, int touch, uint32_t options);
void ti_pack_parent_frame(uint8_t frame[TI_FRAME_SIZE + TI_STACK_SIZE], uint64_t timestamp,
                          uint32_t transducerType, uint32_t index, uint32_t identity,
                          uint32_t eventMask, uint32_t buttonMask,
                          double x, double y, double z, double tipPressure, double barrelPressure,
                          int range, int touch, uint32_t options);

#ifdef __cplusplus
}
#endif

#endif // TOUCHINJECT_CORE_H
