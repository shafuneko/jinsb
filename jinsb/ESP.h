// ESP.h - 荒野行動 ESP overlay API (implemented by tweak_sources/ESP/ESP.m).
//
// A canvas-only, transparent, touch-through overlay in SpringBoard (WKWebView + HTML canvas on top of
// SpringBoard's AXUIPassiveWindow, the same infrastructure as EspDemo) that draws read-only game data read by
// jinsb/EspProvider.m inside this app. It follows the game's screen orientation (portrait, landscape-left,
// landscape-right, upside-down) so the canvas coordinates, the stats header and the progress line sit at the
// physical screen edges. Settings are in the Tweaks tab ("ESP") and through the MCP tools esp / esp_status /
// esp_debug (run_action also accepts esp).
//
// All functions must be called on rl_tweak_queue() after Inject (g_rl_ready != 0); the MCP layer wraps them
// with MCPOnTweakQueue.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Configure / start / stop the overlay. Arguments:
///   enabled: bool (true = start/keep running, false = stop)
///   demo: bool (dummy entities for renderer/orientation tests instead of game memory)
///   rotation: "auto" | 0 | 90 | 180 | 270 (manual override of the detected canvas rotation)
///   boxStyle: "corners" | "box"
///   showBox, showBones, showHpBar, showSnapline, showNames, showDistance, hideBots,
///   showStats, showBreakdown, showProgress, useTeamPalette: bool
///   enemyColor, teammateColor, botColor: "#RRGGBB[AA]"; palette: comma separated colors
///   maxEntities: 1..64; maxDistance: metres (0 = no limit); distanceTopN: 1..32; updateHz: 10..60
///   save: bool (also store the provided settings in the Tweaks prefs)
/// Without "enabled" the running state is kept. Returns a status dictionary with "ok".
NSDictionary *esp_handle(NSDictionary * _Nullable arguments);

/// Current state: running, canvas_ready/canvas_error, fps/js_fps/draw_ms, updateHz, detected/team/enemy/bot
/// counts, orientation (rotation, source, raw device/status bar values, viewport), provider progress,
/// config, window touch-through report.
NSDictionary *esp_status(void);

/// Detailed debug snapshot: esp_status plus raw provider pointers (base, camera, genv/space/avatars),
/// camera matrix/origin, local position and every entity with its recovered attributes and attrMask.
/// Arguments: probe/refresh: bool (clear provider caches and re-read once), update: bool (default true,
/// run one provider update before reporting).
NSDictionary *esp_debug(NSDictionary * _Nullable arguments);

/// Convenience wrappers (same engine as esp_handle).
int esp_start(void);
int esp_stop(void);

NS_ASSUME_NONNULL_END
