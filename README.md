# jinsb

iOS 27.0 - 27.2.1, and the betas from 27.0 beta 3 to 27.2.

**Does not work in LiveContainer** (it converts the app to arm64). Install the IPA directly, with a signing tool that keeps arm64e.

<img src="docs/duo_home.jpg" width="320" alt="iPhone Duo home screen with Atria, NetHUD and 2nd">

![status cluster on the iPhone Duo](docs/duo_cluster.png)

![MilkyWay on the iPad](docs/milkyway_ipad.jpg)

![NetHUD on the iPad](docs/nethud_ipad_zoom.png)

## Tweaks included

| tweak | what it does |
|---|---|
| NetHUD | upload and download speed in the status bar |
| 2nd | date under the status bar clock |
| MilkyWay | apps in floating windows, opened by a long press in the app switcher |
| Atria | home screen layout; off by default |
| Dock5 | five icons in the dock; iPhone Duo only |
| DuoMirror | for the left hand: dock on the left edge, and Reachability; iPhone Duo only |
| Cylinder | page effects on the home screen |
| RealActionButton | one press and two presses of the Action button do what you choose; holding it stays as set in iOS |
| ClipLog | history of copied text and images, opened with a swipe up on the keyboard. iOS may ask "Allow Paste" when something is copied: ClipLog keeps it once you allow it |
| Themes | icon themes in the SnowBoard / Anemone format, from the Files app: jinsb/Themes |
| Fonts | another font for SpringBoard: one that iOS has, or your own from the Files app: jinsb/Fonts |
| KeyboardStyle | black keyboard, or a picture or colour behind the keys, in all apps; pictures from the Files app: jinsb/Keyboard |

## Tweaks in the built-in source

| tweak | what it does |
|---|---|
| ClearDock | removes the glass behind the floating dock (iPhone Duo, iPad) |
| LabelFade | fades or hides the names under the icons |
| NoPageDots | hides the page dots |

## Tweaks for apps

In the Apps tab: choose the app and tap Inject. It lasts until the app is closed.

| tweak | what it does |
|---|---|
| Facebook Plus Lite | no ads in posts and Reels, stories seen anonymously, tabs hidden |
| YouTube Lite | no ads, playback in the background |
| X Lite | no promoted posts |
| TikTok Lite | no ads in For You |

A source of your own: `source_template/`.

## Keeping the tweaks running

In upstream jinsb 2.6.0, tweaks from sources are scripts that can live in SpringBoard itself (`resident.js` / `stay.json`) and go on when jinsb is closed. **In this fork (`esp`), source scripts keep running in jinsb's persistent script engine**: Knives Out ESP and scripts loaded through Sources or MCP need the fork-only `mem.*` (read-only KRW memory) and `overlay.*` (native ScriptCanvas) bindings and are managed by MCP `script_load` / `script_eval` / `script_status` / `script_stop`; `resident.js` has neither API, so routing them there would break ESP. They follow their switch at once and stop when jinsb closes (updates from Sources/MCP hot-reload them without restarting).

Of the tweaks that are part of jinsb, 2nd, NetHUD (the line at the top), ClipLog, RealActionButton and Themes can live in SpringBoard too (upstream `tweak_sources/<name>/stay.js`). "Stay without jinsb" (the gear on the Log tab, on at first) turns that off; a script this does not work for runs in jinsb, like the rest. The effect of Cylinder stays until a respring too. The others run inside jinsb: without more, they stop when it is closed. And no tweak outlives a respring. Three more switches are for that, all off at first:

| switch | what it does |
|---|---|
| Keep the tweaks running | swiping jinsb away in the app switcher only removes its card: it goes on in the background. If jinsb ends all the same, and after a respring, it comes back in the background and injects again |
| Also after a restart of the iPhone | the same after a restart, once the iPhone has been unlocked |
| Apps with tweaks cannot be swiped away | an app entered in the Apps tab keeps its tweaks until it ends for another reason |

- KeepRunning and the resident engine are upstream 2.6.0 features merged into the fork; see [ESP_UPSTREAM_260.md](ESP_UPSTREAM_260.md) for the fork integration policy, risks and the night device checklist.
- It needs Background App Refresh (Settings > General) for jinsb; Low Power Mode may switch that off.
- Coming back takes some ten seconds after jinsb has ended and about half a minute after a respring, at worst some minutes. The tweaks that run in jinsb are off in between; the others only after a respring.
- Every start is a full injection, with the same risk as a tap on Inject. After a crash during one or in the minute after it, after four such starts without a quiet hour in between, and after a second restart of the iPhone within an hour, jinsb waits for you.
- Respring in jinsb is the way to turn the tweaks off: they stay off until the next Inject.
- An app's tweaks are not started again when the app was closed. Do that in the Apps tab.

How it works is at the top of `jinsb/resident.js`, `jinsb/Resident.m` and of `jinsb/KeepRunning.m`.

## Build

    TEAM=<team id> BID=<bundle id> ./build.sh
    tools/make_stay.py                                                      # before a build in Xcode: jinsb/stay.json (build.sh does it)
    tools/make_fat.sh build/Build/Products/Debug-iphoneos/jinsb.app out     # one app for every device

## MCP server, memory reference, overlay HUD, screenshots, EspDemo and scripted ESP (`mcp-overlay` / `esp` branches)

The `mcp-overlay` branch adds a LAN **MCP server**, a persistent **Terminus KRW memory-reference engine**, a
**SpringBoard overlay HUD** (with the existing jinsb RLTweak/Bridge runtime), **screen capture** and the
**EspDemo** dummy-data ESP overlay (rendering-mode comparison: canvas / layers / image; FPS/ms readout and logs;
touch-through) on top of upstream jinsb **2.6.0** (`388ee8c`: search in sources and installed tweaks, Updates / Update All, 64 MB source index, `setPref()` + Shortcuts Change Tweak Setting, resident script engine for built-in stay.js tweaks, KeepRunning, LastCall crash attribution, MilkyWay keyboard window and the Atria/ClipLog/Themes/KeyboardStyle/2nd/NetHUD updates; merged from the fork's fixes17 base). The existing tweaks (MilkyWay, NetHUD, 2nd, Atria, Dock5, DuoMirror, Cylinder, Fonts, KeyboardStyle,
and the app tweaks) and the UI are kept as they are; the Log tab only gains a small header with the MCP URL/token
and **Start KRW** / **Stop KRW** buttons, and the Tweaks tab gains an `EspDemo` entry. The `esp` branch adds a **persistent script
engine** with generic **read-only `mem`** and **SpringBoard canvas `overlay`** APIs (MCP `script_load` / `script_eval` /
`script_status` / `script_stop`), a built-in **Knives Out ESP** script (`com.34306.knivesesp`, updatable without
reinstalling the IPA via Sources or MCP) and **batched/quiet logging** (log levels `quiet`/`info`/`debug` through
`run_action {"action":"loglevel",...}`). Fixes11 replaces the ScriptCanvas WebView renderer with a native
CoreGraphics -> triple-buffered shared-memory bitmap -> SpringBoard CALayer renderer driven by a SpringBoard
CADisplayLink (public `preferredFrameRateRange` only, app-side 60 Hz timer fallback; status reports
`mode/renderer=native`, `driver`, fps/drawFps/targetFps). Fixes12 adds Retina rendering at UIScreen scale (2x/3x),
zero-copy persistent shared-memory CGImages with one remote `setContents:` per frame, CTLine/font caches and draw
timing diagnostics, 250 ms new/unresolved entity polling + transient HP=0 grace, and an always-applied secure
UITextField + secure-layer reparent in `captureProtection` (通常（スクショ・録画に映る） default / 保護（スクショ・
画面録画に映らない）, optional `captureProtectionMethod` override). KnivesESP **v1.1.15** has Japanese settings
with 9 NOTE sections (概要/基本表示/頭・ボーン/HP・名前・距離/対象/色/統計・進捗/性能/キャプチャ), all 30 keys kept,
`showHeadMarker`/`headFill`/`headColor`/`lineWidth` prefs, head markers independent of bones, `showBones` defaulting to
OFF with a lightweight head-only path (early-stop head bone index scan cached per rig, 15-20 Hz single head-local
reads, entity-height fallback box, neck+0.22 m only when headless), and read gating so props/HP/names/faction and bones
are only read when their pref is ON and for actual draw candidates. `script_load` now syncs the Sources installed
package (prefs/version/name) from explicit arguments, a package JSON URL, or the sibling `package.json` of a downloaded
`tweak.js`, and `esp-repo` is kept current at v1.1.15 so adding
`https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` (or jsDelivr
`https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo`) as a Source updates script + Tweaks settings without
reinstalling the IPA; Fixes14 fixes the dpr2 coordinate transform (gBufH y-flip), makes captureProtection an experimental secure-UITextField method matrix (captureProtectionMethod pref; auto = safe normal-rendering fallback), clears stale Game attaches and auto-reattaches the newest Game from allproc, and keeps CADisplayLink alive instead of permanently falling back to a JS-queue timer (see [ESP_FIXES14.md](ESP_FIXES14.md), [ESP_FIXES12.md](ESP_FIXES12.md), [ESP_FIXES11.md](ESP_FIXES11.md),
[ESP_FIXES3.md](ESP_FIXES3.md), [ESP_FIXES4.md](ESP_FIXES4.md), [ESP_FIXES6.md](ESP_FIXES6.md) and
[ESP_FIXES7.md](ESP_FIXES7.md)). The KRW
engine detects 42-bit pointer tagging from `hw.optional.arm.FEAT_MTE` / machine family (fixes M1 iPad Inject panic),
canonicalizes PAC pointers before carriers (read/write EFAULT fix), and protects the socket carrier on 42-bit iPads with
a SpringBoard **CarrierGuardian** (file-backed shared carrier page, SCM_RIGHTS duplicate fds, dead-man exit restore) so a
killed jinsb restores the queue instead of panicking `sbflush`; on 42-bit targets the ANE fallback is disabled, so a
failed socket/guardian setup fails KRW initialization with an explicit error instead of silently running on ANE
(39-bit targets keep their old optional fallback; the temporary Inject bootstrap session is the only 42-bit phase
allowed to use ANE because it runs before the sandbox extension and bridge exist). Start KRW no longer waits for
Game auto-attach (bounded 8 s walk),
and the background keeper uses a single background task per background entry to avoid the previous 20 s renewal leak
(see [ESP_FIXES8.md](ESP_FIXES8.md) and [ESP_FIXES9.md](ESP_FIXES9.md)).
While KRW is open a CoreLocation background keeper (with silent-audio fallback and periodic RBS/BKS assertion refresh)
keeps jinsb alive; its mode is in Settings > バックグラウンド維持 (位置情報（推奨）/オーディオ/なし). Upstream 2.6.0's
resident script engine is used only for the compiled built-in tweaks that ship `stay.js` (2nd, NetHUD, ClipLog,
RealActionButton, Themes); KnivesESP and source/MCP scripts always stay in jinsb's persistent engine (see
[ESP_UPSTREAM_260.md](ESP_UPSTREAM_260.md)). See [MCP.md](MCP.md), [ESPDEMO.md](ESPDEMO.md) and [ESP.md](ESP.md) for the
detailed Japanese reports, tool arguments, measurement table and owner checklist.

### Unsigned IPA, signing and direct install

- CI: `.github/workflows/mcp-overlay.yml` builds the **unsigned fat IPA** (`jinsb-mcp-overlay-unsigned.ipa`)
  and publishes it with its SHA256 to Release **`mcp-overlay-latest`**
  (<https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest>). Every push to `mcp-overlay` rebuilds it;
  `workflow_dispatch` lets you pick another hosted runner (`macos-26-intel` default, `macos-26`, `xcode-27`,
  `macos-15-intel`) and bundle id (`com.shafuneko.jinsb.mcp` default). The old `xcode-27`-only workflow was never
  acquired by a hosted runner; `macos-26-intel` (Xcode 26.6, iOS 26.5 SDK) cross-compiles arm64e fine after the
  `KRWHostVMInfo64Count` SDK workaround in `jinsb/terminus/krw` (same workaround as krw-engine-v2 v3-clean).
  Verified runners: `macos-26-intel` (default, Xcode 26.6) and `xcode-27` (Xcode 27.3, iOS 27.3 SDK);
  `macos-26` and `macos-15-intel` stayed queued for 5+ minutes in this session (unconfirmed). `workflow_dispatch`
  with `publish=false` builds without overwriting the Release. Last verified build (EspDemo full touch-through):
  commit `296ac49`, SHA256 `a2aed0f07a9e28bd4f5b7e499cfeab2da426b5bdea1db14509ca7c488c0c9bca`, `lipo -archs`
  `arm64e unknown(16777228,12)` (fat cpusubtypes 2 and 12), CI run <https://github.com/shafuneko/jinsb/actions/runs/52952182615>
  (see the Release notes for the latest values).
- The executable is **fat arm64e + arm64e.x1** (Mach-O cpusubtypes 2 and 12), made by `tools/make_unsigned_ipa.sh`
  exactly like `tools/make_fat.sh`; CI checks both slices (`lipo -archs` and the fat header).
- **Sign with a signing tool that keeps arm64e / arm64e.x1 and install the IPA directly.** Do **not** use
  LiveContainer (it converts the app to arm64). If a signing tool strips the `arm64e.x1` slice, the bootstrap stops
  before any kernel write with `slice_ok()` / `[INJ] FAILED: this copy of jinsb lacks the arm64e.x1 part this iPhone
  needs`.
- Keep the jinsb README caution: while injected, keep the app open (or backgrounded with its keep-alive assertion);
  closing it or respringing removes the hooks and tweaks until the next Inject.

### MCP endpoint and token

- Started at app launch on `0.0.0.0:8765` (`POST /mcp`, Streamable HTTP JSON-RPC 2.0); if 8765 is busy it falls
  back to an ephemeral port. Launch arguments: `nomcp` / `nohttp` / `mcp=off` disable it; `mcpport=NNNN` changes
  the preferred port.
- A random 32-hex-character token is generated each launch. Auth: `Authorization: Bearer <token>` or
  `X-API-Key: <token>`. The URL and token are shown:
  - on the **Log tab** header (`MCP http://<lan-ip>:<port>/mcp ... Token ...`), and
  - in the log line **`[mcp] server listening on http://<lan-ip>:<port>/mcp (0.0.0.0:<port>) token=<token>`**
    (also in `Documents/jinsb_log.txt`; the file is written in background batches and critical lines are fsynced).
    Per-call `tools/call` logs and per-read `read_memory` / `get_value` logs are **off by default** (counters live in
    `jinsb_status.mcp` / `engine_status.timings`); errors are logged at most once a second. `run_action
    {"action":"loglevel","level":"quiet|info|debug"}` switches the level (NSUserDefaults `log.level`).
- `GET /screenshot.png` (token via header or `?token=...`) returns a fresh full-screen PNG. `GET /` prints usage,
  `GET /mcp` is 405, `OPTIONS` is 204. Notifications get 204; JSON responses are used unless the client asks only
  for `text/event-stream` (then a single SSE `event: message` is returned).

### Tools

Basic: `get_logs`, `jinsb_status`, `list_tweaks`, `set_tweak`, `list_apps`, `inject_app`, `run_action`, `eval_js`.

Memory reference: `run_exploit`, `stop_exploit`, `engine_status`, `list_processes`, `attach`, `list_regions`,
`read_memory`, `get_value`, `write_gate`, `set_value`, `write_memory`, `scan_number`, `get_results`, `clear_results`.

Overlay / HUD: `overlay_show`, `overlay_hide`, `hud_clear`, `hud_rect`, `hud_box` (alias of `hud_rect`), `hud_line`,
`hud_text`, `hud_circle`, `hud_commit`, `hud_status`.

Screenshot: `screenshot`.

EspDemo: `esp_demo`, `esp_demo_status` (also `run_action {"action":"esp_demo",...}`; `hud_status.esp_demo` /
`jinsb_status.esp_demo` include the same status).

Persistent scripts (mem + overlay APIs; the ESP is a script): `script_load`, `script_eval`, `script_status`, `script_stop`
(also `run_action {"action":"loglevel","level":"quiet|info|debug"}`). Default script id is `com.34306.knivesesp`.

### Script engine and Knives Out ESP

Scripts in the persistent engine (Sources script tweaks, MCP `script_load`, `script_eval` console) get two extra objects:
`mem` (read-only memory through the KRW engine: `pid/attachedPid/attachedName/module/u8/u16/u32/s32/u64/s64/f32/f64/vec3f/readBytes/readHex/readCString/status`;
**all reads and module lookups are restricted to the MCP-attached target process**, other pids return null)
and `overlay` (generic touch-through SpringBoard canvas overlay: `show/hide/shown/draw(scene)/loadHTML/eval/title/orientation/status`,
built-in primitive renderer for `rect/corners/line/poly/circle/text` in logical upright screen coordinates + `rotation`).
`overlay.orientation()` follows SpringBoard's `activeInterfaceOrientation` first, then `UIDevice`, `FBSOrientationObserver`,
the window scene and the last value (statusBarOrientation is reported but not used); both UIDeviceOrientation and
UIInterfaceOrientation map 3 -> 90 (home button right) and 4 -> 270; the measured landscape transform is
`rotation 90 = translate(W,0) rotate(+π/2)` and `270` for the other side. `ESP_REVIEW.md` records the 2026-12-31
implementation audit (orientation mapping fix, data-chain hardening, host fixture tests, device-check list).

`com.34306.knivesesp` is a JS implementation of the ESP (entity enumeration from `space.entities` / `space.avatars`,
camera + W2S, native IEntity transform `+0x7C/+0x18C`, 321-bone skeleton `_skeleton` → head/limb points,
team/enemy via `is_in_team`, bot via type/robot flags, boxes/corner brackets, bones, HP bar, top-centre snap lines,
teammate green / enemy white / bot dashed, names & nearest-N distances off by default, top players+FPS stats and
edge progress line; demo data for renderer/orientation tests). Settings are in the Tweaks tab (Knives Out ESP → settings).
It is auto-installed from the built-in source (switch OFF by default). Enable it from the Tweaks tab or
`set_tweak {"name":"com.34306.knivesesp","enabled":true}`. Updates never need a new IPA: use MCP
`script_load {"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/source/tweaks/KnivesESP/tweak.js",...}`
or add `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` as a jinsb Source; debug with
`script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}` / `espSetConfig({...})` / `espDemo(true)`.
See [ESP.md](ESP.md) for the chains, prefs, tools and limitations.

### EspDemo (dummy ESP overlay for FPS / touch-passthrough measurement)

`esp_demo {"enabled":true,"mode":"canvas","entities":50,"fps":60,"stats":true}` starts a full-screen transparent,
touch-through overlay in SpringBoard with moving dummy entities (boxes, snap lines, name/distance text, HP bars)
and a small FPS / draw-ms / entity-count readout. Every second it logs
`[espdemo] mode=.. fps=.. frame_ms=.. draw_ms=.. entities=..`; `esp_demo_status` returns the same numbers plus
mode-specific breakdowns. Modes: `canvas` (SpringBoard WKWebView + HTML canvas, data pushed once per frame with
`evaluateJavaScript`; falls back to layers if WebKit cannot be loaded or no WebContent title appears within 6 s),
`layers` (one SpringBoard UIView/UILabel/CAShapeLayer set per entity updated through the pump every frame - the
remote-call baseline), `image` (app-side CoreGraphics bitmap, PNG-encoded, copied to SpringBoard as the contents
of one CALayer per frame; auto-downscales to fit Bridge's 256 KiB NSData limit), `scene` (**NOT IMPLEMENTED** /
investigation-only stub: returns `ok:false, unimplemented:true, implemented:false` and draws nothing).
`esp_demo {"enabled":false}` stops it. In the Tweaks tab, turning `EspDemo` on and injecting starts it with the
saved prefs (`autoStart` default **off**). Full touch-through: the overlay window is SpringBoard's
`AXUIPassiveWindow` (`_ignoresHitTest=YES`) when present, otherwise `EspDemoWindow` whose remote
`hitTest:withEvent:`/`pointInside:withEvent:` are replaced in SpringBoard with a zero-return stub; every subview,
the WKWebView and its scroll view are recursively `userInteractionEnabled=NO` (scroll/pan disabled).
`esp_demo_status.window` and the `[espdemo] passthrough verify:` log prove the remote class, IMP and a plain-proxy
remote `hitTest` result. Real-device FPS/draw_ms numbers are **not yet measured**; see
[ESPDEMO.md](ESPDEMO.md) and [TOUCH_PASSTHROUGH.md](TOUCH_PASSTHROUGH.md) for the measurement table, touch report
(including the initial incomplete-touch failure and fix), scene notes/required APIs and owner steps.

### Startup flow and safety (important)

> **Known pitfall — Inject killed by Jetsam (bug_type 298, vm-pageshortage):** if the sideload/signing tool's
> **memory-limit-bypass** feature is enabled, Inject can be killed by Jetsam with a multi-GB footprint (observed on
> iPhone18,3 / iOS 27.2.1: the app held ~5 GB and got `vm-pageshortage`). Turning that tool feature **OFF** makes
> Inject complete normally; it is not a jinsb bug (the KASLR slide resolver deliberately creates temporary memory
> pressure, which conflicts with that tool feature). Inject and the bootstrap log their stages and memory footprint
> as `[INJ] ... footprint N MB`, `[KS]` (KASLR/squeeze progress) and `[K] ... footprint N MB` lines in the Log tab
> and `Documents/jinsb_log.txt`. This build also keeps small safety guards in EspDemo/MCP: per-frame
> `@autoreleasepool`, canvas `evaluateJavaScript` backpressure (`dropped_sends` / `send_ewma_ms`, 64 KiB payload cap),
> a 1024 MB demo footprint auto-stop, at most 16 HTTP clients and at most 2 concurrent `eval_js` evaluations.
> `EspDemo` and its `autoStart` preference are **OFF by default** (start it explicitly with MCP `esp_demo`).
> The full report analysis and owner checklist are in [JETSAM_INVESTIGATION.md](JETSAM_INVESTIGATION.md).

1. Launch jinsb; open the Log tab. The MCP URL and token are in the header (or `get_logs` from a PC once you have
   the token).
2. Tap **Inject** (or call MCP `run_action {"action":"inject"}`): jinsb bootstrap (`inj_discover` + pumps + hooks)
   and bridge start. `jinsb_status` shows `bootstrap.ready`, `bootstrap.offsets_found`, `bootstrap.offsets`,
   `bootstrap.last_failure`, bridge/tweaks state. If `inj_discover` fails on your device, the log keeps
   `[INJ] FAILED: ...` and `last_failure` reports it.
3. For memory reference tap **Start KRW** on the Log tab (runs `jinsb_engine_start()` in the background, then
   auto-attaches the process `Game` when it is running) or call MCP `run_exploit` (or
   `run_action {"action":"run_exploit"}`) and `attach {"name":"Game"}`: opens and **keeps** a Terminus KRW session
   (`krw_init`, process layout, bulk reads, physical aperture); `engine_status` reports `kernel_ready`,
   `kernelBase`, `kernelSlide`, `carrier`, `apertureReady`, attached target and scan state.
   The write gate is OFF by default; `write_gate {"enabled":true}` runs a pm write/readback self-test on jinsb's
   own marker before opening it.
4. **Stop/Cleanup**: tap **Stop KRW** on the Log tab or call MCP `stop_exploit` (also `run_action stop_engine`).
   This ends the bulk session and calls `krw_deinit`, restoring the kernel state, and closes the write gate.
   **Warning (same class of hazard as Cyanide PoC):** while the persistent KRW session is open, the socket
   carrier / app-backed kernel state stays rewritten. A crash, force-quit or killing the app without
   `stop_exploit` / `Stop KRW` can leave the carrier behind and panic the kernel (`sbflush`). The app also calls
   `krw_deinit` in its SIGTERM handler and `applicationWillTerminate`, but a force-kill or panic gives no such
   chance: always stop the session first.
5. Tapping Inject while a KRW memory session is open closes the memory session first (only one Terminus session
   can exist in the process). Overlay/screenshot/eval/tweak tools need the bridge (Inject); memory tools need
   `run_exploit`.

### Overlay HUD and screenshots

- `overlay_show` creates a full-screen, transparent, passive `OverlayHUDWindow : UIWindow` (level Alert+5) with an
  `OverlayHUDView` root in SpringBoard; both override `-hitTest:withEvent:` to return `nil` and have
  `userInteractionEnabled = NO`, so touches pass through to the app/game below (and to MilkyWay windows).
- `hud_rect`/`hud_line`/`hud_circle`/`hud_text` stage primitives (screen points, `#RRGGBB[AA]` colors);
  `hud_commit` renders them in one batch with pooled `CAShapeLayer`/`CATextLayer` objects (implicit animations
  disabled). `hud_clear` clears the stage and hides rendered layers. `hud_status` reports window id/frame/level,
  staged/rendered/layer counts, `passthrough` and the last error. Verify visually with `screenshot` or
  `GET /screenshot.png`. HUD coordinates are screen **points**; `screenshot` width/height are **pixels**
  (`scale = screenshot.width / hud_status.window.frame width`).
- The drawing API is declared in `jinsb/OverlayHUD.h` and implemented by the self-authored tweak source
  `tweak_sources/OverlayHUD/OverlayHUD.m` (plain ObjC; compiled with
  `tools/add_tweak.sh tweak_sources/OverlayHUD OverlayHUD`, which needs no Theos for `.m` sources). Future ESP tweak
  sources can include `OverlayHUD.h` and call `overlay_hud_*` directly on the tweak queue.
  `tools/mcp_smoke.py <url> <token> --full` exercises the HUD and screenshot tools and fetches
  `GET /screenshot.png`; add `--esp` to start EspDemo (canvas) for ~2 s and check `[espdemo]` logs;
  `--memory` exercises `run_exploit` / `list_processes` / `stop_exploit`.
- `screenshot` uses SpringBoard's `_UICreateScreenUIImage` + `UIImagePNGRepresentation` through jinsb's
  `rl_screenshot`; it returns width/height/bytes, a LAN URL (`GET /screenshot.png`) and base64 by default
  (`inline:false` omits base64; PNGs over 8 MiB omit base64 with a note). Optional `screen=<index>` and
  `display=<name> width=<px> height=<px>` select `rl_screenshot_screen` / `rl_screenshot_display` for a second
  display; the main screen is the default.

### What was added / changed

| file | purpose |
|---|---|
| `jinsb/MCP.h`, `jinsb/MCP.m` | LAN MCP server, JSON-RPC, tool registry and all tool handlers |
| `jinsb/MemoryEngine.h`, `jinsb/MemoryEngine.m` | persistent KRW session, allproc list/attach, vm_map regions, page-table pm_read/pm_write, scanner, values, write gate |
| `jinsb/pm_walk.h`, `jinsb/pm_walk.c` | 42-bit page-table walk (ported from krw-engine-v2 v3-clean) |
| `jinsb/hud_stage.h`, `jinsb/hud_stage.c` | HUD primitive validation/staging (ported from v3-clean, + circles/fill) |
| `jinsb/OverlayHUD.h`, `tweak_sources/OverlayHUD/OverlayHUD.m` | overlay window + HUD renderer tweak source & API |
| `jinsb/EspDemo.h`, `tweak_sources/EspDemo/EspDemo.m` | EspDemo dummy ESP overlay tweak source & API (canvas / layers / image; scene unimplemented stub); full touch-through via AXUIPassiveWindow / forced remote hitTest nil / recursive non-interactive subviews |
| `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` | generated arm64e assembly for EspDemo (committed for local builds; regenerated in CI) |
| `jinsb/Prefs.m` | `EspDemo` section in the Tweaks tab (autoStart / mode / entities / fps / stats) |
| `jinsb/Inject.h`, `jinsb/Inject.m` | `inj_status()` (bootstrap offsets/last failure) and `g_inj_fail` |
| `jinsb/Kernel.h`, `jinsb/Kernel.m` | kernel session lock shared by bootstrap `kernel_run` and the persistent MCP session |
| `jinsb/terminus/krw/krw_ext.*` | `krw_physical_aperture_globals` (runtime addresses of the 42-bit aperture globals) |
| `jinsb/AppDelegate.m`, `jinsb/ViewController.m` | start MCP; close KRW on terminate/SIGTERM; MCP header + Start KRW (background start + Game auto-attach) / Stop KRW; `jinsb_inject_now` shared by UI/MCP |
| `jinsb/Info.plist` | local network usage description for the MCP server |
| `jinsb/terminus/krw/{krw_internal.h,krw_bulk.m,krw_ane_read.m,krw_ext.m}` | `KRWHostVMInfo64Count=0x68` SDK workaround so Xcode 26.6/iOS 26.5 SDK builds the iOS 27 engine |
| `tools/add_tweak.sh` | require `logos.pl` only when a `.x`/`.xm` source is present (plain ObjC tweaks need no Theos) |
| `.github/workflows/mcp-overlay.yml` | unsigned arm64e + arm64e.x1 IPA CI, verification, Release `mcp-overlay-latest` |
| `tools/mcp_smoke.py` | standard-library MCP smoke-test client (`--full` HUD/screenshot, `--esp` EspDemo, `--memory` run_exploit) |
| `MCP.md` | detailed report, tool reference, owner verification checklist, limitations |
| `ESPDEMO.md` | EspDemo modes, implementation, scene investigation memo, measurement table, touch-through steps |
| `jinsb/AppLog.h` | log levels (`0 quiet / 1 info / 2 debug`), batch flush, dropped counter |
| `jinsb/ScriptCanvas.h`, `tweak_sources/ScriptCanvas/*` | generic SpringBoard canvas overlay for scripts (built-in primitive renderer, orientation, touch-through, safe-area inset fix) |
| `jinsb/Script.h/.m` (extended) | `mem` (read-only) + `overlay` script APIs, persistent script control (`script_control_load/eval/status/stop`, `script_reload`) |
| `source/tweaks/KnivesESP/*`, `esp-repo/*` | Knives Out ESP JS script, Tweaks prefs schema, Sources distribution repo |
| `ESP.md` | ESP architecture, mem/overlay APIs, script tools, chains, logging changes, limitations |

### Credits / licences

The MCP server shell/tool conventions, memory engine (page-table walk, allproc walk, scanner, values, write gate)
and HUD staging are ported from `shafuneko/krw-engine-v2` branch `v3-clean` (GPL-3.0, itself derived from Terminus
and KRW Engine). jinsb is GPL-3.0 (terminus) with its third-party/tweak licences as listed below. The new
`OverlayHUD`, `MCP` and `MemoryEngine` files are GPL-3.0-compatible additions to this repository.

## Licence

terminus is GPL-3.0. Its third-party parts and the tweak sources keep their own licences. `jinsb/Cylinder` is from [ios-cylinder](https://github.com/vishalvinjapuri/ios-cylinder) (AGPL-3.0), with Lua (MIT) and the effect scripts of Cylinder and Cylinder Reborn (MIT); the licence texts are in that folder.
