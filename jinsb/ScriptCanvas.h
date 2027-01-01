// ScriptCanvas.h - generic canvas overlay API for JavaScript scripts (see Script.m and tweak_sources/ScriptCanvas).
//
// The implementation is a self-authored jinsb tweak (compiled to arm64e assembly in jinsb/Tweaks/ScriptCanvas).
// Fixes11 native renderer: no WebView/WebContent. A transparent, touch-through window (AXUIPassiveWindow,
// _ignoresHitTest=YES, or ScriptCanvasWindow with forced remote hitTest nil) hosts one SpringBoard CALayer whose
// contents are frames drawn with CoreGraphics in this app into a triple-buffered shared-memory bitmap; a
// CADisplayLink hosted in SpringBoard drives frame updates with the public setPreferredFrameRateRange: only.
// Scripts control it through the `overlay` object in their JSContext:
//     overlay.show() / overlay.hide() / overlay.shown()
//     overlay.draw(scene)        pushes one scene (object or JSON string) to the built-in primitive renderer
//     overlay.loadHTML(html)     optional custom renderer HTML ("" resets to the built-in renderer)
//     overlay.eval(js)           evaluate JavaScript in the renderer page
//     overlay.setRecordMode(mode) "見せる" (default, shown in screen recordings) or "録画中は隠す"
//                                 (SpringBoard watches UIScreen.isCaptured + UIScreenCapturedDidChangeNotification,
//                                  hides the CALayer and stops scene rendering while captured, restores afterwards)
//     overlay.title()            document.title of the renderer (the built-in renderer reports ready/fps/draw)
//     overlay.orientation()      { deviceOrientation, statusBarOrientation, sceneOrientation,
//                                  activeInterfaceOrientation, fbsOrientation, rotation, source,
//                                  windowWidth, windowHeight, logicalWidth, logicalHeight,
//                                  maximumFramesPerSecond }
//     overlay.status()           shown/ready/title/stats/backpressure/window touch-through verification
// The built-in renderer draws `ops` (rect / corners / line / poly / circle(fill) / text) in logical upright screen
// points (874x402 landscape, 402x874 portrait) and applies `rotation` (0/90/180/270, clockwise rotation of the
// logical frame inside the natural portrait buffer; 90 is the owner's measured landscape-left orientation).
// ProMotion / 120 Hz (iOS 15+): the scene may carry `targetFps`; the renderer keeps requestAnimationFrame at
// the display rate and only redraws the canvas when 1000/targetFps elapsed since the last draw (0 = every
// frame; a 60 Hz display stays capped at 60). ScriptCanvas applies
// preferredFrameRateRange = CAFrameRateRangeMake(60, maximumFramesPerSecond, maximumFramesPerSecond) to the
// overlay window/root/WKWebView/scroll view (UIScreen.maximumFramesPerSecond) and logs "frame rate:
// deviceMax=... preferredFrameRateRange=min/max/preferred applied=...". The jinsb Info.plist carries
// CADisableMinimumFrameDurationOnPhone=YES. The renderer's document.title reports fps (measured rAF rate),
// dfps (measured canvas draw rate), tfps (applied targetFps), draw, ops, rot, vw/vh/dpr; overlay.status()
// exposes fps, drawFps, targetFps, maximumFramesPerSecond and preferredFrameRateRange.
// Rotation source order: active (SpringBoard activeInterfaceOrientation) -> device -> fbs -> scene -> last;
// UIInterfaceOrientation and UIDeviceOrientation share the numeric values 1..4 (3 = home button right = 90,
// 4 = home button left = 270).
// Backpressure: draw_json only drops scenes when the evaluateJavaScript EWMA exceeds 80 ms (normal ~0.5 ms),
// decays the EWMA on each dropped call and still lets a probe through every 0.75 s, so drops can never latch.
// hide/show/reset/loadHTML clear the EWMA and counters; status() reports send_ewma_ms, last_send_ms,
// last_send_age_ms, last_drop_reason, last_drop_age_ms, backpressured, probe_sends and backpressure_drops.
//
// All functions must be called on rl_tweak_queue() (scripts and the MCP layer run there).
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

void script_canvas_set_owner(NSString * _Nullable owner);
NSString *script_canvas_owner(void);
BOOL script_canvas_show(NSString * _Nullable * _Nullable error);
void script_canvas_hide(void);
void script_canvas_reset(void);            // hide, drop the WKWebView, reset the custom HTML and counters
BOOL script_canvas_shown(void);
BOOL script_canvas_draw_json(NSString *json, NSString * _Nullable * _Nullable error);
BOOL script_canvas_load_html(NSString * _Nullable html, NSString * _Nullable * _Nullable error);
BOOL script_canvas_eval(NSString *js, NSString * _Nullable * _Nullable error);
void script_canvas_set_record_mode(NSString * _Nullable mode);
NSString *script_canvas_record_mode(void);
void script_canvas_set_present_mode(NSString * _Nullable mode);   // auto / zeroCopyNewImage / legacy
NSString *script_canvas_present_mode(void);
void script_canvas_set_renderer_mode(NSString * _Nullable mode);  // webview (default canvas) / native (experimental)
NSString *script_canvas_renderer_mode(void);
void script_canvas_set_capture_protection(NSString * _Nullable mode);
NSString *script_canvas_capture_protection(void);
void script_canvas_set_capture_protection_method(NSString * _Nullable method);
NSString *script_canvas_capture_protection_method(void);
NSString *script_canvas_title(void);
NSDictionary *script_canvas_orientation(void);
NSDictionary *script_canvas_status(void);

NS_ASSUME_NONNULL_END
