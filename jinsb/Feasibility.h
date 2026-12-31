// Feasibility.h - entry points of the Feasibility test tweak (tweak_sources/Feasibility/Tweak.x), called by the LAN
// HTTP server (HTTP.m). The functions run in SpringBoard through the bridge: call them on rl_tweak_queue() once
// g_rl_ready is set. Each returns a JSON-friendly dictionary; unknown keys are not part of any stable API.
#import <Foundation/Foundation.h>

extern NSDictionary *feas_status(void) __attribute__((weak_import));
extern NSDictionary *feas_set_enabled(BOOL on) __attribute__((weak_import));
extern NSDictionary *feas_square_set(BOOL on) __attribute__((weak_import));
extern NSDictionary *feas_hud_set(BOOL on, NSString *engine) __attribute__((weak_import));
extern NSDictionary *feas_probe(void) __attribute__((weak_import));
extern NSDictionary *feas_open_float(NSString *bundle) __attribute__((weak_import));
extern NSDictionary *feas_reset(void) __attribute__((weak_import));
