//  Script.h - tweaks written in JavaScript (Script.m). They come from sources (Sources.m): this app cannot load
//  native code it was not signed with, so a tweak that is installed at run time is a script. It works on SpringBoard
//  through the same bridge as the compiled tweaks: messages to objects, method hooks, timers, settings.
#import <Foundation/Foundation.h>

// Takes over the tweaks an earlier run of this app left in the target, and ends those that are switched off by now.
void script_adopt(void);
// Starts every installed script tweak that is switched on. Called once the bridge is ready (after the compiled
// tweaks' constructors).
void script_start_all(void);
// Starts one tweak now (after an install or when its switch goes on). NO = the bridge is not ready, or it failed.
BOOL script_start(NSString *identifier);
// A tweak that is off keeps its hooks, but they only pass the call on; its timers stop.
void script_set_active(NSString *identifier, BOOL active);
BOOL script_is_running(NSString *identifier);
BOOL script_is_loaded(NSString *identifier);          // started in this run, on or off: its code stays until jinsb is closed
// Runs a line of JavaScript in a scratch tweak named "console" (dev command "js") and returns the result as text.
NSString *script_eval(NSString *code);

// ---- persistent script engine control (MCP script_load / script_eval / script_status / script_stop) ----
// A script's JSContext gets the usual script APIs (cls/obj/hook/views/after/every/pref/onSwitch/log/device) plus:
//   mem      read-only game memory through the KRW engine (pid/attachedPid/module/u8..f64/vec3f/readBytes/readHex/readCString)
//   overlay  generic SpringBoard canvas overlay (show/hide/draw(scene)/loadHTML/eval/title/orientation/status)
//   touch    synthetic touch injection through the compiled TouchInject tweak: down/move/up/cancel/tap/status/available
// script_load installs (optionally, into Sources' installed packages so it survives restarts and shows in the
// Tweaks tab) and immediately reloads/starts a script; script_stop stops it; script_eval runs code in an existing
// persistent context (named script, or the persistent "console" context); script_status reports runtime state.
NSDictionary *script_control_load(NSDictionary *arguments, NSString * _Nullable * _Nullable error);
NSDictionary *script_control_eval(NSDictionary *arguments, NSString * _Nullable * _Nullable error);
NSDictionary *script_control_status(NSDictionary * _Nullable arguments);
NSDictionary *script_control_stop(NSDictionary *arguments, NSString * _Nullable * _Nullable error);
BOOL script_reload(NSString *identifier, NSString *script);
void script_stop_instance(NSString *identifier);
// Releases synthetic fingers still held by any persistent script (call on app termination / engine shutdown).
void script_touch_release_all(void);
