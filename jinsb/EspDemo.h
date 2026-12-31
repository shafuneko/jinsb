// EspDemo.h - dummy-data ESP overlay demo API (implemented by tweak_sources/EspDemo/EspDemo.m).
//
// A self-authored jinsb tweak (compiled to arm64e assembly in jinsb/Tweaks/EspDemo) that draws moving dummy
// entities as an ESP overlay on SpringBoard, with several rendering back-ends for on-device FPS comparison:
//   canvas : transparent WKWebView + HTML <canvas> (WebContent draws from data pushed per frame with
//            evaluateJavaScript; ideal target 60 fps)
//   layers : one SpringBoard UIView / UILabel / CAShapeLayer set per entity, updated through the RLTweak/Bridge
//            pump every frame (remote-call cost baseline)
//   image  : app-side CoreGraphics bitmap rendered per frame, PNG-encoded and copied to SpringBoard as the
//            contents of one CALayer (one layer update per frame; Bridge NSData limit 256 KiB -> 1x bitmap/auto
//            downscale)
//   scene  : investigation only (MilkyWay-type scene hosting; see ESPDEMO.md)
// All modes are transparent and touch-through (hitTest nil, pointInside NO, userInteractionEnabled NO), show a
// small FPS / draw-ms / entity-count readout, and log "[espdemo] mode=.. fps=.. frame_ms=.. draw_ms=.. entities=.."
// every second. MCP tools: esp_demo, esp_demo_status (hud_status also includes the esp_demo status).
//
// Every function must be called on rl_tweak_queue() after Inject (g_rl_ready != 0); the MCP layer wraps them
// with MCPOnTweakQueue.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Configure / start / stop the demo. Arguments: {enabled?: bool, mode?: "canvas"|"layers"|"image"|"scene",
/// entities?: 1..200 (default 50), fps?: 5..120 (default 60), stats?: bool (default true)}.
/// Without "enabled" the current running state is kept. Returns a status dictionary with "ok".
NSDictionary *esp_demo_handle(NSDictionary * _Nullable arguments);

/// Current state: running, mode, requestedMode, entities, targetFps, fps, frame_ms, draw_ms, loop_fps, mode
/// breakdown (render_ms / encode_ms / xfer_ms / send_ms / js_fps / js_draw_ms / png_bytes / image_scale /
/// canvas_ready / canvas_error / fallback), lastError, frames, window info, mode availability.
NSDictionary *esp_demo_status(void);

/// Convenience wrappers (same engine as esp_demo_handle).
int esp_demo_start(void);
int esp_demo_stop(void);

NS_ASSUME_NONNULL_END
