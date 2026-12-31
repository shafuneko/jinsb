// hud_stage.h - validation/staging of HUD primitives before they are rendered on SpringBoard.
// Ported from krw-engine-v2 (branch v3-clean): engine/hud_stage.h / hud_stage.c (GPL-3.0), extended with filled
// boxes and circles for the jinsb overlay HUD (OverlayHUD.h / tweak_sources/OverlayHUD).
#ifndef JINSB_HUD_STAGE_H
#define JINSB_HUD_STAGE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

enum {
    KREHUD_MAX_BOXES = 192,
    KREHUD_MAX_TEXTS = 128,
    KREHUD_MAX_LINES = 128,
    KREHUD_MAX_CIRCLES = 128,
    KREHUD_MAX_PRIMITIVES = 512,
    KREHUD_MAX_TEXT_BYTES = 256,
};

typedef struct {
    double x, y, w, h;
    uint32_t rgba;
    double thickness;
    int fill;
} KREHudBox;

typedef struct {
    double x, y;
    char text[KREHUD_MAX_TEXT_BYTES + 1];
    size_t text_length;
    uint32_t rgba;
    double size;
} KREHudText;

typedef struct {
    double x1, y1, x2, y2;
    uint32_t rgba;
    double thickness;
} KREHudLine;

typedef struct {
    double cx, cy, r;
    uint32_t rgba;
    double thickness;
    int fill;
} KREHudCircle;

typedef struct {
    KREHudBox boxes[KREHUD_MAX_BOXES];
    unsigned box_count;
    KREHudText texts[KREHUD_MAX_TEXTS];
    unsigned text_count;
    KREHudLine lines[KREHUD_MAX_LINES];
    unsigned line_count;
    KREHudCircle circles[KREHUD_MAX_CIRCLES];
    unsigned circle_count;
    unsigned accepted;
    unsigned dropped;
} KREHudStage;

void krehud_stage_reset(KREHudStage *stage);

/// Parses "#RRGGBB" or "#RRGGBBAA" (case-insensitive) into 0xRRGGBBAA.
int krehud_parse_color(const char *text, uint32_t *rgba_out);

/// Staging primitives. Return 1 when accepted, 0 when dropped/ignored.
/// thickness defaults to 1.5 when has_thickness is 0; size defaults to 12
/// when has_size is 0. Non-finite or out-of-range arguments drop the
/// primitive without throwing.
int krehud_stage_box(KREHudStage *stage, double x, double y, double w,
                     double h, const char *color, double thickness,
                     int has_thickness);
int krehud_stage_box_fill(KREHudStage *stage, double x, double y, double w,
                          double h, const char *color, int fill);
int krehud_stage_text(KREHudStage *stage, double x, double y,
                      const char *text, const char *color, double size,
                      int has_size);
int krehud_stage_line(KREHudStage *stage, double x1, double y1, double x2,
                      double y2, const char *color, double thickness,
                      int has_thickness);
int krehud_stage_circle(KREHudStage *stage, double cx, double cy, double r,
                        const char *color, double thickness,
                        int has_thickness, int fill);

#ifdef __cplusplus
}
#endif

#endif /* JINSB_HUD_STAGE_H */
