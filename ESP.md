# ESP (荒野行動) — スクリプト方式・汎用ネイティブ API・ログ軽量化

対象: `shafuneko/jinsb` ブランチ **`esp`**（`mem-fast` f55012a + docs 0dfc9a6 から分岐）。
関連: [ESP_REVIEW.md](ESP_REVIEW.md)（2026-12-31 実装監査・修正・ホストテスト）, [README.md](README.md), [MCP.md](MCP.md), [ESPDEMO.md](ESPDEMO.md), [TOUCH_PASSTHROUGH.md](TOUCH_PASSTHROUGH.md)

> **方針（2026-12-31 22:55 オーナー判断）**: ESP 本体はネイティブに閉じず、**JS スクリプト**として実装し、
> IPA を入れ直さずに **MCP (`script_load` / `script_eval`) または Sources (`repo.json`)** で更新できるようにした。
> ネイティブ層に足したのは「読み取り専用メモリアクセス」と「汎用 canvas オーバーレイ」と「永続スクリプト制御」だけ。
> 既存の EspDemo / HUD API / MCP メモリツール / UI / Tweaks / MilkyWay / NetHUD / 2nd 等はそのまま。

---

## 1. 何が入ったか（ファイル一覧）

| ファイル | 内容 |
|---|---|
| `jinsb/MemoryEngine.h/.m` | `jinsb_engine_read_fast(pid, addr, buf, len, &err)` 追加（read-only・pmap コンテキストキャッシュ・ログなし）。`read_memory` / `get_value` の per-call ログを削除し、呼び出し回数/失敗回数/高速読み回数・バイト数を `engine_status.timings` に集計追加。 |
| `jinsb/Script.h/.m` | 全スクリプト JSContext に **`mem`**（読み取り専用メモリ API、**MCP attach 済みターゲット pid のみ**）と **`overlay`**（canvas オーバーレイ API）を追加。永続スクリプト制御 `script_control_load/eval/status/stop`, `script_reload`, `script_stop_instance` を追加（トップレベル評価エラー時は `script_load` が `ok:false` + エラーを返し、壊れたパッケージはスイッチ OFF）。 |
| `jinsb/ScriptCanvas.h` + `tweak_sources/ScriptCanvas/*` | 汎用 SpringBoard canvas オーバーレイ（`AXUIPassiveWindow` + 透過 WKWebView + タッチ貫通、safe-area inset 無効化、向き検出、内蔵プリミティブレンダラ）。向きは `activeInterfaceOrientation`（SpringBoard）→ `UIDevice` → `FBSOrientationObserver` → scene → 前回値。**両 orientation enum とも 3→90 / 4→270**（監査で修正）。`tools/add_tweak.sh tweak_sources/ScriptCanvas ScriptCanvas` で `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_*.s` を生成。 |
| `jinsb/Sources.h/.m` | `sources_store_script_package(package, enable, &err)` 追加（MCP `script_load` の永続インストール用）。`ready_made()` が `"auto": true` の built-in パッケージ（KnivesESP）を自動インストール（スイッチは既定 OFF、`"mcp": true` のインストール済みは上書きしない）。 |
| `jinsb/AppLog.h` + `jinsb/ViewController.m` + `jinsb/AppDelegate.m` | ログをリングバッファ即時 + **ファイルは非同期バッチ書き込み**（0.35 秒、クリティカル行のみ即時 fsync）、UI 通知を 4Hz に間引き、ログレベル `0 quiet / 1 info(既定) / 2 debug` と `run_action loglevel`。 |
| `jinsb/MCP.m` | `script_load` / `script_eval` / `script_status` / `script_stop` ツール追加（計 40 tools）。`run_action {"action":"loglevel","level":"quiet\|info\|debug"}` 追加。`tools/call` ログは既定で抑止（成功は debug のみ、エラーは 1 秒 1 行にレート制限）。`get_logs` / `jinsb_status` に log level / dropped / MCP 呼び出し回数・エラー数を追加。 |
| `source/tweaks/KnivesESP/package.json` + `tweak.js` | **ESP 本体（JS）**。Tweaks 設定スキーマ（色・トグル・上限・更新 Hz）、`espStatus()` / `espSetConfig()` / `espResetConfig()` / `espDemo()` を公開。監査修正: `space.lookup_entities` 索引、model 型検証と再試行、スロット再収集、カメラ/エンティティ int3・1 read 化、骨格再検証、`FACIAL_head` 別名、class dict の bot フラグ、消えたアバターのゴースト除去。 |
| `jinsb/default_source.json` | 上記 KnivesESP を同梱（`auto: true`）。`tools/make_source.py source --inline` で再生成。 |
| `esp-repo/` | KnivesESP だけの配布用ソース（`repo.json` + `packages/com.34306.knivesesp-1.0.0.json` + `icon.png`）。`tools/make_source.py source --only com.34306.knivesesp -o esp-repo` で再生成。GitHub raw の URL を jinsb の Sources に追加すれば、以後はアプリ内 Sources から更新可能。 |
| `.github/workflows/mcp-overlay.yml` | `esp` ブランチでもビルド。ScriptCanvas の assembly 生成、`esp-repo` 再生成、シンボル検査（`_script_canvas_*` / `_script_control_*`）、artifact 追加、Release ノート更新。 |
| `tools/test_knivesesp.js` + `tools/test_knivesesp_mem.js` | ホストテスト（CI でも実行）。レンダラ HTML/向き写像/ネイティブソースの静的検査、モックエンジン上のデモ描画、生成物一致に加え、**合成プロセスメモリ画像**（CPython 3.14 互換の managed/split dict・unicode・bool/int・class dict MRO、Game カメラ/IEntity/骨格レイアウト）で `tweak.js` の全チェーンを実走査。 |

※ 初期実装のネイティブ ESP（`jinsb/ESP.h`, `EspProvider.*`, `tweak_sources/ESP/*`）は同ブランチ内で削除した（履歴 commit `076cd35` に参考として残る）。ネイティブ Prefs の ESP セクションも撤去し、設定は **KnivesESP の package.json prefs**（Tweaks タブのスクリプト設定ページ）に移した。

---

## 2. 汎用ネイティブ API

### 2.1 `mem`（読み取り専用・書き込み API は存在しない）

スクリプトの JSContext（Sources の script tweak / MCP `script_load` / `script_eval` の永続 `console`）から:

```js
mem.engineReady()            // KRW セッションが開いているか (bool)
mem.attachedPid()            // MCP attach 済み pid (number)
mem.attachedName()           // その名前 (Game 等)
mem.pid("Game")              // 完全一致のプロセス pid（2 秒キャッシュ、無ければ 0）
mem.module(pid, "/Game")     // { name, start, end, isMain } または null（list_regions を 5 秒キャッシュ）
mem.module("Game")           // 1 引数形: Game の pid を引いて "/Game" モジュールを返す
mem.moduleBase("Game")       // 1 引数形: Game の "/Game" base アドレス（number, 無ければ 0）
mem.status()                 // { engineReady, attachedPid, attachedName }
mem.u8/u16/u32/s32/u64/s64/f32/f64(pid, addr)   // 数値 or null
mem.vec3f(pid, addr)         // [x, y, z]（f32x3）or null
mem.readBytes(pid, addr, len)// 0..255 の配列（最大 64 KiB）or null
mem.readHex(pid, addr, len)  // 小文字 hex 文字列（最大 512 KiB read）or null
mem.readCString(pid, addr, maxLen) // UTF-8/ISO-8859-1 文字列 or null（最大 4096）
```

- 読み取り系は `pid` を省いた形も使える（attach 済みプロセス対象）:
  `mem.u64(addr)` / `mem.vec3f(addr)` / `mem.readBytes(addr, len)` / `mem.readHex(addr, len)` / `mem.readCString(addr, maxLen)`。
  KnivesESP は明示的に pid を渡す。

- **対象プロセス制限（監査で追加）**: 読み取り系（`u8..f64/vec3f/readBytes/readHex/readCString`）と
  `module`/`moduleBase` は **MCP で attach 済みの pid だけ**を読む。別 pid を渡した場合は `null`（`module` は `null` / 0）を返し、
  カーネル読み取りプリミティブには到達しない。`mem.pid(name)` はプロセス一覧照会のみでメモリを読まない。
  KnivesESP は `attachedPid()` が `Game` でない場合（未 attach / 別アプリ attach）は読み取りを諦め、progress に
  `[no attached target (MCP attach Game)]` / `[attached target is <name>, not Game]` を出す。
- すべて `jinsb_engine_read_fast()`（既存 Terminus エンジン、carrier=socket、read-only、pmap コンテキストキャッシュ）を通る。
- **per-read ログは一切出さない**。読み回数・失敗・バイト数は `engine_status.timings` の
  `fastReadCalls / fastReadFailures / fastReadBytes`、`readMemoryCalls / readMemoryFailures`、`getValueCalls / getValueFailures`、
  `kreadCallsTotal / kreadBytesTotal` で確認できる。
- JS の Number は 2^53 まで正確。Game のユーザ空間ポインタ（42bit 程度）は安全。u64 の値をそのまま算術に使う場合は 2^53 超に注意。

### 2.2 `overlay`（汎用 canvas オーバーレイ）

```js
overlay.show()               // AXUIPassiveWindow（無ければ ScriptCanvasWindow + 強制 hitTest nil）に透過 WKWebView を表示
overlay.hide()               // ウィンドウを隠す
overlay.reset()              // 非表示 + WKWebView 破棄 + カスタム HTML 破棄 + カウンタリセット
overlay.shown()              // bool
overlay.draw(scene)          // scene オブジェクトまたは JSON 文字列を内蔵レンダラへ push（上限 64 KiB、backpressure で drop）
overlay.loadHTML(html)       // カスタムレンダラ HTML（空文字で内蔵レンダラに戻す）
overlay.eval(js)             // WebContent 内で JS を評価（fire-and-forget; カスタムレンダラ用）
overlay.title()              // WebContent の document.title（内蔵レンダラは rdy/fps/draw/ops/rot/vw/vh/dpr を報告）
overlay.orientation()        // 下記
overlay.status()             // shown/ready/htmlMode/owner/title/fps/draw_ms/ops/pushes/dropped/send_ewma_ms/viewport/orientation/window
```

内蔵レンダラ（`tweak_sources/ScriptCanvas/ScriptCanvasHtml.m`）の scene:

```json
{ "rotation": 90,
  "ops": [
    { "t": "rect", "x": 0, "y": 0, "w": 100, "h": 200, "c": "#FFFFFF", "lw": 1, "fill": false, "dash": [3,3] },
    { "t": "corners", "x": 0, "y": 0, "w": 100, "h": 200, "c": "rgba(255,255,255,0.9)", "lw": 1.2 },
    { "t": "line", "x1": 0, "y1": 0, "x2": 100, "y2": 100, "c": "#fff", "lw": 0.8 },
    { "t": "poly", "pts": [x1,y1,x2,y2,...], "c": "#fff", "lw": 1, "closed": false },
    { "t": "circle", "x": 10, "y": 10, "r": 3, "c": "#fff", "lw": 1, "fill": false },
    { "t": "text", "x": 437, "y": 15, "s": "5 players  60fps", "size": 11, "c": "#fff", "align": "center", "weight": "600", "mono": false, "shadow": true, "maxw": 0 }
  ] }
```

- 座標は **正立した論理画面のポイント**（landscape 874×402、portrait 402×874）。`rotation` は portrait キャンバス内での論理画面の時計回り回転:
  - `90`:  `translate(W,0); rotate(+π/2)` → logical (lx,ly) → portrait (W-ly, lx)
  - `270`: `translate(0,H); rotate(-π/2)` → (ly, H-lx)
  - `180`: `translate(W,H); rotate(π)` / `0`: identity
- WKWebView は `scrollView.contentInsetAdjustmentBehavior = Never` 等で safe-area 自動インセットを無効化する。
  旧 EspDemo ではページ原点が 62pt 下にずれ innerHeight が 778 になっていた（実測）が、ScriptCanvas は viewport = 402×874 に固定される。
- タッチ貫通: `AXUIPassiveWindow`（`_ignoresHitTest=YES`）を使い、使えない場合は `ScriptCanvasWindow` の remote
  `hitTest:withEvent:` / `pointInside:withEvent:` を nil/NO 固定。全 subview（WKWebView / scrollView 含む）を
  再帰的に `userInteractionEnabled=NO`。`overlay.status().window` で検証値（remoteClass/hitTestNil 等）を返す。
- オーナー権: `overlay.show/draw/loadHTML/eval` を呼んだスクリプト ID を owner として記録し、
  `script_stop` / tweak スイッチ OFF / `script_load` による再読込で owner 一致なら自動で hide / reset する。

### 2.3 向き検出（`overlay.orientation()`）

検出順（監査で nursehound キャリブレーション準拠に修正、0.25 秒キャッシュ）:

1. SpringBoard の `activeInterfaceOrientation`（foreground app の実際の interface orientation。机に置いた FaceUp でも正しい）
2. `UIDevice.currentDevice.orientation`（1..4 のみ。開始時に `beginGeneratingDeviceOrientationNotifications` を 1 回呼ぶ。0/5/6 はスキップ）
3. `FBSOrientationObserver.activeInterfaceOrientation`（取れれば）
4. active window scene の `interfaceOrientation`（SpringBoard では遅れることがある）
5. 直前の有効値（`last`）

`statusBarOrientation` は SpringBoard 自身の status bar 由来で landscape ゲーム中も portrait (1) のままのことがあるため
**検出チェーンからは外し**、生値の報告のみ行う。返り値:

```json
{ "deviceOrientation": 3, "statusBarOrientation": 1, "sceneOrientation": 1,
  "activeInterfaceOrientation": 3, "fbsOrientation": 0,
  "rotation": 90, "source": "active",
  "windowWidth": 402, "windowHeight": 874, "logicalWidth": 874, "logicalHeight": 402 }
```

- 対応表（**両 enum 共通の数値**: Apple `UIKit/UIOrientation.h`、nursehound 実測）:
  `1→0`, `2→180`, `3→90`（home button 右。`UIDeviceOrientationLandscapeLeft` == `UIInterfaceOrientationLandscapeRight` == 3）,
  `4→270`（home button 左。`UIDeviceOrientationLandscapeRight` == `UIInterfaceOrientationLandscapeLeft` == 4）。
  `source` は `active` / `device` / `fbs` / `scene` / `last` / `none`。
  ※ 監査前の `ScriptCanvas.m` は `sc_map_ui_orientation` が 3→270 / 4→90 と左右逆だった（`statusBarOrientation`/scene
  フォールバック時に 180° 反転）。監査で 3→90 / 4→270 に修正し、ホストテストで写像を検査している。

- 実機キャリブレーション（2026-12-31, iPhone 18,3 / iOS 27.2.1、HUD マーカー実測）:
  - overlay window/HUD 座標 `(px,py)` pt は raw screenshot `1206×2622` の `(3px, 3py)` に 1:1 対応（回転なし）。
  - オーナーの横持ち（home button 右 = `UIDeviceOrientationLandscapeLeft` = 3 = `UIInterfaceOrientationLandscapeRight` = 3）では、
    raw を 90° CCW 回転したものが正立したゲーム画面。raw 内ではゲームが 90° CW 回転で描かれている → **logical 正立 → portrait は +90° 回転**。
    HUD マーカー実測: portrait (0,0)-(40,20) magenta → raw px (0..120, 0..60)。portrait→正立 landscape は `(UX=py, UY=402-px)`。
  - `UIDeviceOrientationLandscapeRight`（home button 左 = 4 = `UIInterfaceOrientationLandscapeLeft` = 4）は 270°。portrait 1 → 0、upside-down 2 → 180。
- KnivesESP は `auto` のとき、カメラ w/h（2348×1080 = landscape）と検出回転が食い違えば補正する
  （端末が FaceUp 等で回転不明のときは直前の landscape 回転を維持、無ければ 90 を既定に）。
- viewport は `script_status.overlay.viewport`（`innerWidth/innerHeight/dpr/visualViewport offset`）で実機確認する
  （期待: 402 / 874 / 3 / 0,0）。`scrollView.contentInsetAdjustmentBehavior = Never` + 明示 canvas サイズで旧 EspDemo の
  safe-area 縦 1.1234 倍ストレッチを避けている。

---

## 3. 永続スクリプトエンジンと更新経路

### 3.1 MCP ツール（4 追加、計 40 tools）

| tool | 説明 |
|---|---|
| `script_load` | スクリプトを **永続エンジン**で即時ロード/差し替え。`source`/`code`/`script` か `url`（http(s) から取得）を渡す。既定で Sources のインストール済みパッケージにも保存（`install:false` で一時スクリプト）。`id`/`name` 既定は `com.34306.knivesesp`。`enabled`（別名 `start`）既定 true、false で停止のみ。`prefs` で Tweaks 設定スキーマ、`version` 省略時は `99.<unix>.<n>`。**トップレベル評価（構文/実行時エラー）が失敗した場合は `ok:false` + `error` を返し、旧インスタンスは停止済み、インストールしたパッケージのスイッチは OFF に戻す**（`script_status` の `lastError` にも残る）。 |
| `script_eval` | 既存の**永続 JSContext** でコード評価。`name` 省略時は永続 `console` コンテキスト（`mem`/`overlay` あり）。戻り値は JSON/文字列。fresh JSContext の `eval_js` とは別物。 |
| `script_status` | bridge/engine 状態、インストール済みスクリプト（enabled/active/running, script_bytes, hooks（実際の Hook 登録数のみ）/fixed/timers/switches, lastError, startedAt, mcp）、`overlay` の状態（shown/ready/htmlMode/owner/title/fps/draw_ms/ops/pushes/dropped/viewport/orientation/window 検証）。 |
| `script_stop` | スクリプト停止（JSContext 破棄、タイマー cancel、`always()` 復元、owner なら overlay 非表示、tweak スイッチも OFF にして次回 Inject での自動再開を防ぐ）。`uninstall:true` で Sources からも削除。 |

例:

```sh
# GitHub raw の esp-repo/repo.json を経由して ESP スクリプトを更新（IPA 再インストール不要）
curl -s http://<device>:8765/mcp -H 'Authorization: Bearer <token>' -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"script_load","arguments":{"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/source/tweaks/KnivesESP/tweak.js","prefs":[...]}}}'
# PC からソース文字列を直接送る / 評価する / 状態を見る / 止める
script_load    {"source":"<tweak.js 全文>","prefs":[...]}
script_eval    {"name":"com.34306.knivesesp","code":"espStatus()"}
script_eval    {"name":"com.34306.knivesesp","code":"espDemo(true)"}
script_eval    {"name":"com.34306.knivesesp","code":"espSetConfig({showNames:true,showDistance:true,enemyColor:'#FF453A'})"}
script_status  {}
script_stop    {"name":"com.34306.knivesesp"}
```

- `script_load` は `sources_store_script_package()` で `Application Support/sources/installed/com.34306.knivesesp.json` に保存し、
  Tweaks タブ（From sources）にも出る。`mcp: true` を付けるので、`ready_made()` が同梱版で上書きしない。
- `prefs` を省略した再ロードでは既存パッケージの prefs を引き継ぐ。
- スクリプトは `mcp_scripts` 等の別フォルダではなく既存 Sources の仕組みに乗るため、**Sources タブから HTTP(S) の repo.json を追加**
  しても更新できる。
- 再ロード（`script_load` / Sources 更新）は旧 JSContext を停止（タイマー cancel・owner なら overlay reset）してから
  新 JSContext でトップレベルを評価する。評価が例外を投げた場合は壊れたインスタンスを登録したままにせず停止し、
  `script_load` は `ok:false` / `error` を返す（Sources 更新は `[SOURCES] <id> could not be reloaded` をログしスイッチを OFF）。
- すべての JS 実行・`script_*` 制御は `rl_tweak_queue()` 上で直列化される。`script_eval` は 10 秒でタイムアウトを返すが、
  スクリプト内の無限ループ自体は JSContext 側で中断できない（既知の制限）。

### 3.2 Sources 配布

- 同梱: `jinsb/default_source.json` に `com.34306.knivesesp`（`"auto": true`）を含む。アプリ起動後、
  `sources_installed()` が呼ばれた時点（Tweaks タブ/`list_tweaks` 等）で未インストールなら自動インストールされる。
  **スイッチは既定 OFF**（勝手にゲームへ重ねない）。Tweaks タブ → From sources → **Knives Out ESP** のスイッチを ON にすると
  スクリプトが起動し、`settings` から色/トグルを変更できる。MCP なら `set_tweak {"name":"com.34306.knivesesp","enabled":true}`。
- 外部 Source（GitHub raw / Pages）: `esp-repo/repo.json` は KnivesESP だけのソース。
  jinsb の Sources タブに `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo`（または Pages URL）を追加 →
  以後は `Sources` の更新ボタンで KnivesESP を更新可能（Sources からの更新時、実行中のスクリプトは
  `script_reload()` で新しい JSContext に差し替わる）。`esp-repo` は CI でも再生成される
  （`python3 tools/make_source.py source --only com.34306.knivesesp -o esp-repo`）。

---

## 4. KnivesESP（ESP 本体の JS）

### 4.1 データ経路（2026-12-31 実機で確定したもの）

- `/Game` base: `mem.module(pid, "/Game").start`（ASLR; 2 秒毎に `_PyRuntime` cookie で検証）。
- カメラ: `base+0x6E6C968 → +0x40 → +0x58 → +0x248 = ICamera`。1 read（`+0x7C` から `0x3F8` bytes）で
  origin f32[3] `+0x7C` + int3 補正 `+0x18C`（`0x7fffffff` sentinel→0、monkfish 実測式）、w/h u16 `+0x420/+0x422`、
  flag `+0x430`、行列 f32[12] `+0x434`、fov `+0x46C` を取得する。`flag430 == 1`（identity 特殊状態）は cam 無効扱い。
  W2S は grampus report 66 / `knives_esp_core.js` の式:
  `v = M·(w-origin)`（`vx=lx*m0+ly*m3+lz*m6`, …）、`u = 0.5 + 0.5*(h/w)*(vx/|vz|)*cot`, `v = 0.5 - 0.5*(vy/|vz|)*cot`,
  `inFront = vz < 0`。正規化 (u,v) を論理画面 pt に `x=u*LW, y=v*LH`。
- Python 3.14 ヒープ: `_PyRuntime base+0x6CDB9C0`（`"xdebugpy"`, version `0x030E00F0`）→ `+0x28` headOff →
  interp → `+0x70` builtinsOff の builtins dict → `builtins['genv']`（ClientEnv）→ `genv.space` / `genv.combat_player`。
  CPython 3.14 の managed dict / inline values / legacy dict / split dict / unicode / int (lv_tag) を JS で実装
  （ホストテストは実 CPython 3.13/3.14 のレイアウトと一致する合成メモリ画像で検証）。
  属性スロット `keyObj/keySlot/valSlot` は **1〜2 秒毎に再収集**する（dict resize / inline values の `__dict__` 実体化で
  スロットが移動しても stale 値を読まない）。dict のエントリ一覧は `ma_version_tag` + keys/values/used でキャッシュ
  （時間 TTL なし。変化時のみ再走査）。候補 dict の再スキャンでは既知の (value ptr, key ptr) の型を再利用し、
  新規エントリだけ `ob_type` を 1 read して読む。型名キャッシュは type pointer 単位、オブジェクトの型は毎回 `ob_type` を読む
  （Python ヒープのアドレス再利用対策）。
- エンティティ列挙（AOI）: `space.entities`、`space.avatars`（動的サブセット）、`space.lookup_entities[typeName]`
  （`CombatAvatar` / `PlayerCombatAvatar` / `PlayerAvatar` / `*Avatar*` / `*Robot*` の dict）、`space.robots`
  （ボットモデル、最大 256 件）の経路を統合し、
  同一 ptr は dedupe。新規レコードは 1 tick に最大 2 体ずつ属性スキャン（初期スパイク回避）。`avatar.model` は
  **毎回 Python 型が `*Model`（`BattleRoyaleModel` / `DeathMatchModel` / `HelenBattleRoyaleModel` 等）か確認**し、
  GObject / NoneType / None のプレースホルダ個体は描画も人数カウントもせず
  `unresolved` として 1 秒毎に再試行する（モデルが差し替わったら再解決）。ハッシュセル再利用に備え、
  entity キャッシュは dict キー ptr / 型名が変わったら作り直す。
- ワールド座標: `avatar.model`（任意 `*Model`）→ attr `model` = IEntity Python wrapper(48B) →
  `wrapper+0x20` = PyIEntity → `+0x18` = native Messiah::IEntity。1 read（native `+0x58` から `0x140` bytes）で
  回転 3×3 **列優先** f32 `+0x58..+0x7B`、`float3 @+0x7C..+0x87`、`int32[3] @+0x18C..+0x197`（`0x7fffffff` sentinel→0、
  それ以外は符号付き加算）を取得する。`PlayerAvatar.position`（Python list）は使わない。
- ボーン: **native IEntity のコンポーネント配列を優先**する。`comps = u64(entity+0x40)`、`b = u8(entity+0xa1)` が
  `0x80|idx` なら `comps[idx]` が SkeletonComponent（実測 `0x81` → `comps[1]`）。フォールバックは
  `model._skeleton`（ActorComponent wrapper 48B → `+0x20` PyActorComponent → `+0x18` native ActorComponent）。
  `_skeleton` が Python `NoneType`（`DeathMatchModel` 等）でも entity component の skeleton を使う。
  さらに `entity+0xa0..0xaf` の signed slot byte から他コンポーネントも走査する。
  共通検証は vptr（`/Game` 内、既知 RVA `0x5AA6980` は tie-break）＋ `+0xD0` poseCtx → `+0xA8` boneholder →
  `+0x10` begin / `+0x18` end（entry stride `0xA0`、`(end-begin)%0xA0==0`、count 4〜512）。
  `+0x30..+0x5F` = float[12]（回転 3×3 + local translation `+0x54/+0x58/+0x5C`）、`+0x88` = binfo（stride `0x88`）、
  `+0x94` = parent int16。binfo `+0x58` = name record（stride `0x40`、長さ = `+0x0C` の u32、文字列 `+0x18`）。
  bone world = `R_entity · local_trans + entity_world`。`R_entity` は `native+0x58` の float[9] **列優先**
  （col0 = rot[0..2], col1 = rot[3..5], col2 = rot[6..8]）で `world = local.x*col0 + local.y*col1 + local.z*col2 + pos`。
  候補は骨名を解析し、**完全な biped リグだけを採用**する（v1.0.6: `SKEL_MAJOR_MIN_BONES = 128` 以上、かつ
  骨名に Pelvis + Neck + Spine と下肢・上肢マーカーを含むこと。`major=false` は候補外）。
  実測の完全リグは 317〜334 本で、一部個体で観測された 50/80 本の部分スケルトン（biped 名を含んでいても）や
  別コンポーネントは採用しない。`chooseSkeletonNative` は未検証の primary/attr にフォールバックせず 0 を返し、
  その個体は `boneResolved=false` のまま 1 秒後に再試行、それまで足元投影の箱でフォールバックする。
  候補シグネチャは `_skeleton` wrapper / attr native / `+0xa1` primary / 他スロット一覧を含み、変化時に再選択する。
  骨の index はキャラクタモデルごとに異なる（同一試合でも head idx = 8 / 11 / 26、本数 309〜334）ので、
  名前→index を **binfo 配列ポインタ単位**でキャッシュする（`boneMapCache`）。描画対象
  （距離順・最大 `maxEntities`・画面内）の 15 本の local translation は **entity ごとにキャッシュ**し、
  `boneHz`（既定 20Hz、`updateHz` 以下に clamp。既定 updateHz 30 では 2 tick に 1 回 = 実効 15Hz）で再読みする。
  キャッシュした local は毎 tick 最新の entity world/rot で再変換して描画する（箱・骨は毎 tick 滑らかに追従、骨読みは削減）。
  名前は `biped Head/Neck/Pelvis/L|R UpperArm/Forearm/Hand/Thigh/Calf/Foot`（実リグの頭骨は `FACIAL_head` のことがあるため
  `headBoneScore` で `biped head` → `facial_head`/`head` → token `head` の順に優先、IK/socket/attach は除外）を解決する
  （前腕名が無い場合は肩と手の中点で補間）。**頭ボーンが無いコスチューム rig**（例: 334 bones で `biped Neck` まで）は、
  neck local + 0.22m（モデル空間 +Y）を `R_entity` で変換した点を頭位置として頭→首ラインの先端・箱上端に使い、`headApprox=true` を status に出す。
  最初の 3 skeleton で見つけた骨名を `[KnivesESP] skeleton bones=... head=... neck=... major=... names=[...]` ログに出す。
  **スケルトン再生成対策**: 描画対象ごとに 1 秒毎に候補（entity comp / `_skeleton` / `+0xa1`）と poseCtx・holder begin/end を
  再検証し、変化していれば index 表を再解決する。bone local の NaN/Inf/|値|>256 は不採用とし、15 本中 8 本以上が壊れていれば
  キャッシュを破棄して次回再解決（箱は足元投影フォールバック）。解決失敗時は `boneResolved` を立てず 1 秒後に再試行する
  （壊れたスケルトンの再試行は毎 tick ではなく 1 秒毎）。
- チーム/敵/bot: リモート `CombatAvatar` の `is_in_team` bool（true=味方, false=敵、読めない場合は `inTeamKnown=false` で
  ステータスに残し敵扱い）。自分は `PlayerCombatAvatar`/`PlayerAvatar` 型 or `genv.combat_player` と同一 ptr で除外。
  bot は型名に `Robot`/`bot` を含む（例 `HelenBattleRoyaleRobot`）、`is_robot/IsRobot/robot/is_bot/IsBot` の instance 属性、
  または **型 MRO の class dict の bool 定数** `IsRobot`/`IsBattleRoyalRobot`（`tp_base` を辿る。`is_human_robot` は
  property なので外部からは評価しない）が真なら bot。プレースホルダを除いた有効モデル個体だけを人数に数える。
- HP/名前/チームID: **asiocore entity property** を外部 read-only で読む（Worker H 解析・`ESP_FIXES2.md` §3）。
  `E+0x20 → ds → +0x20 shared → +0x10 P1`、`P1+0x18 → V`（slot 配列 16B、`+0x08` runtime tag）、
  `P1+0x00 → P2 → +0x20 P3`（`+0x10` buckets / `+0x18` nbuckets / `+0x28` count、vptr RVA `0x5A712E0`）。
  map node `{next, hash, key(PyUnicode*), prop_info*}`、`prop_info+0x00` slot index、`+0x30` type_desc（+0x08 declared tag）。
  tag 0=int64/bool、1=double、2/5=**libc++ std::string ポインタ**（PyUnicode ではない。short/long + UTF-8 をデコード）、3/4=PyObject*。
  `health`/`max_health`（250ms ごとに再読して HP バーへ反映）、`faction`（`>=0` なら team id/パレットキー、`-1` は未設定）、
  `name`（無ければ `ai_config_name` → instance dict `ori_name`）、`role_id`/`head_url`/`is_dying` を読む。
  クラス map の `ok` は `health` / `name` / `max_health` のいずれかが取れれば OK。
  `is_in_team`（instance dict）による味方/敵判定・bot 判定は従来どおり。取得できない個体は fail-safe
  （`propHealth=-1`, `propMaxHealth=-1`, `faction=-1`, `roleId=''`, `headUrl=''`）。クラス map は P3 ごとに 1 回走査してキャッシュ。
  名前は `showNames` ON の時だけ表示（既定 OFF）。`espStatus()` に per-entity の `propChainOk/propMapOk/propName/faction/
  propHealth/propMaxHealth/roleId/headUrl/isDying` とトップレベル `propStats` を出す。
  文字列（tag 2/5 の libc++ `std::string`）は **厳密 UTF-8 デコードを最初に試し**、失敗したら **Shift-JIS (CP932)**
  としてデコードする（v1.0.6: 一部ボット名の文字化け対策）。`TextDecoder('shift_jis')` が使える JS エンジンでは
  それを（`fatal:true`、失敗時はフォールバックへ）、無い場合は ASCII / ひらがな / カタカナ / 半角カナ / 全角英数字の
  内蔵テーブルでデコードする。プレイヤー名の UTF-8 は従来どおり完全一致で読める。
  どちらも無効なバイト列は従来の U+FFFD 置換にフォールバックする。
- 単位: IEntity の座標はメートル相当（lobby 実測: camera-foot ≈ 3 units、head-foot ≈ 1.35 units）とみなし
  `WORLD_TO_M = 1.0`, `ENTITY_HEIGHT = 1.8`。ボーンが取れない場合は足元投影 + 距離から箱を推定。
- ローカル状態: `genv.combat_player.model` の IEntity 位置を `pos` として読む（progress の pos OK/NO）。
  combat_player が None（試合終了後）でも毎秒の再解決ループに陥らない。
- ゴースト対策: 候補 dict から消えたアバターは `lastSeen` から 1.2 秒で描画対象から外し、3 秒で entity キャッシュから削除する。
  進捗行には `avatars N (...)` に加えて未解決（プレースホルダ等）がいれば ` / unresolved M` を出す。

### 4.2 描画（すべて JS 側）

- 上部 stats（1 行・サイズ 10・weight 600、v1.1.26）: `N players  FPS | team T | enemy E | bot B`（内訳は `showBreakdown` で OFF 可、
  OFF 時は `N players  FPS`）。`statsPosition`（prefs 表示は `左上`（既定）/ `中央上` / `右上`、内部値 `topLeft` / `topCenter` / `topRight`）で位置を変更でき、
  既定は上部左端（x=8, y=12）。旧来の上中央 2 行表示はゲームのコンパス/チーム HUD/NetHUD と重なるため廃止した。
  半透明の黒チップ（`rgba(0,0,0,0.38)`、高さ 16、左上 x=3,y=2 / 右上 chip 右端=LW-3 / 中央上 y=4）を文字の背面に描き、明るい背景でも読める。
  FPS は内蔵レンダラの `document.title`（rAF fps / draw ms）を `overlay.title()` から 0.5 秒毎に取得。取れない間はループ Hz。
- 下端（物理的な画面端）の progress: `ESP: engine OK / cam OK / pos OK / avatars N (team T, enemy E, bot B)`
  （未解決のプレースホルダ等がいれば ` / unresolved M`）、失敗時は `[reason]` 付き。`showProgress` で切替。
  論理座標で描くので landscape では物理下端、portrait では物理下端に来る。v1.1.26: size 9 / mono / weight 500、x=8, y=LH-8 の
  文字に黒チップ（`rgba(0,0,0,0.34)`、x=3, y=LH-19, 高さ 16、`maxw=chipW-10`）を付ける。
- エンティティ: 生存者のみ（HP 既知で 0 は除外）、自分除外、`hideBots`、`showTeam`、`maxDistance` (m, 0=無制限)、
  距離昇順で `maxEntities` 体まで、画面外（margin 20%）除外。
  - スナップライン（v1.1.25）: 論理上端中央 `(LW/2, 0)` → 対象の**頭側**（`headPoint` を頭マーカーと同じ clamp で丸めた点、無ければ枠上端中央 `(cx, b.t)`。足元やラベルには付かない）。
    色 `rgba(base, 0.28 * alpha)`、太さは `snaplineWidth`（独立スライダー、既定 1.0、0.25..10）または 1.0。bot は破線 `[4,3]`。ラベルの有無・配置で line op は変化しない。
  - 箱: `corners`（既定、細いコーナーブラケット）または `box`（細枠）。`len = clamp(min(w*0.28, h*0.12), 4.5, 12)`、lw `(0.70 + 0.35*(1-df)) * lineWidth`（1.05→0.70pt）。ボーンがあれば骨格の投影範囲から箱を算出
    （骨が読めない/壊れている個体は足元投影 + 距離ベースの箱にフォールバック）。
  - ボーン（v1.1.26）: **線だけの棒人間**を 3 本の polyline で描く: `[0,1,2]`（頭→首→腰）/ `[5,4,3,1,6,7,8]`（両腕＋肩→首）/
    `[11,10,9,2,12,13,14]`（両脚＋骨盤）。線分は v1.0.7 の 6 本と同一で ops は 6→3。**頭の丸（circle）は描かず**、
    頭は頭→首ラインの端点（頭ボーンが無い個体は neck+0.22m の推定頭）で表現する。線は alpha `0.82 * alpha`、
    太さ `clamp(lw * 0.9, 0.55*lwm, 0.95*lwm)` pt（枠より細く、主従を明確化）。近いほど太く/濃く、遠いほど細く/薄く。bot の骨は実線。
- HP バー（v1.1.26）: 箱のすぐ下（`b.b+3`）、黒トラック 3pt（`rgba(0,0,0,0.55)`）の内側に 0.5pt インセットした塗り 2pt（`x=b.l+0.5, y=b.b+3.5, w=(w-1)*hp`）、割合で長さ、`>0.5 緑 / >0.25 黄 / それ以下 赤`。数値なし。既定 ON（HP が取れる場合のみ表示）。
  - 名前（v1.1.26）: **箱の下側**（HP バーがあればその下 3pt、無ければ `b.b+3`）。size 11 / weight 600 / 白 / 中央揃え、チップ内ベースライン `chipY+12`。
    16 表示セル（全角=2）超は `…` 省略、`maxw=chipW-8`。既定 OFF（`showNames`）。
  - 距離（v1.1.26）: 近い順 `distanceTopN` 体だけ箱下に `NNm`（size 9 mono / weight 600 / 白 α0.88 / 中央揃え）。名前があればその下 1pt スロット間隔（ベースライン差 12.5）、無ければ `chipY+10.5`。既定 OFF（`showDistance`）。
  - 下側ラベルクラスタ（v1.1.26）: `枠 →（HPバー）→ 3pt → 背景チップ（labelBackdrop 既定 ON、黒 α0.40..0.42）→ 名前 → 距離`。チップ高さは both 29pt / 名前のみ 17pt / 距離のみ 15pt。
    左右は画面端 4pt でクランプ（テキストもチップ中央へ追従）、下端で切れる場合は枠の上へ反転（頭マーカー円の最上端から 3pt 以上確保。無ければ枠上 3pt）、上下とも入らない場合のみ画面内にクランプ。詳細は [ESP_STYLE.md](ESP_STYLE.md)。
- 色: bot=`botColor`（既定 `#FF2D95` ピンク、破線 `[4,3]`（枠＋スナップライン） + 0.80 透明度 + 細線 ×0.9）、味方=`teammateColor`（常に既定 `#30D158` 緑）、
  敵=`enemyColor`（既定 `#FFFFFF` 白）。`useTeamPalette` ON なら**敵チームのみ** `palette[abs(team) % len]`
  （チーム ID が取れた場合）。`palette` はカンマ区切り hex（既定は緑を含まない
  `#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#64D2FF,#BF5AF2,#5AC8FA`）。線は細め（枠 0.70〜1.05pt、スナップ α0.28/1.0pt、骨は α0.82・0.55〜0.95pt、頭マーカー lw×1.15 で 0.85〜1.25pt）。
  - 遠距離フェード（v1.1.26）: `alpha = 1 - 0.45 * min(1, dist / (maxDistance || 300))`（1.00→0.55、bot は ×0.80）、線幅 `(0.70 + 0.35*(1-df)) * lineWidth`。ラベルの文字 alpha は `0.60 + 0.40*alpha`、チップ alpha は `0.42*(0.65+0.35*alpha)`。
  - 描画順（v1.1.26）: 候補配列（近い順）を末尾から走査し **遠→近** の順に push。近い対象とそのラベルが混雑時も上に描かれる。1 体の中は スナップ→枠→ボーン→頭→HP→チップ→名前→距離。
  - AutoAim 円（v1.1.26、描画のみ）: 非ロック中は破線 `[6,4]`・α0.58・lw1.25 のリング＋小さい中心ドット（r1.6、α0.72）。ロック中は実線・α0.92・lw1.6 のリング＋大きい中心ドット（r2.6、α0.95）をロック色で描く。半径・中心・色・制御（8pt/1.5°・指 id6）は不変。v1.1.27 ではさらに AutoAim ON 時のみ、ロック中に狙点（リード補正済み aim point）へロック色の小リング（r=9・lw1.5）＋中心ドット（r=1.6・fill）を重ね、統計行へ `| AIM ロック中/待機/休止(...)` の状態ラベルを表示する（v1.1.27 UX、描画のみ）。
- デモデータ: `demo` pref ON または `espDemo(true)` で 8 体（team2/enemy5/bot1）のダミーを同じ描画経路で表示
  （メモリ読みなし、レンダラ・向き・色・トグルの確認用）。v1.1.26 で 3 体目のデモ名を `Enemy3_LongDisplayName` にし、長名の `…` 省略・チップ・下側配置・反転をデモで確認できる。
- **更新コスト最適化（v1.0.6）**: カメラ・entity world 位置・箱・スナップは毎 tick。骨 local 読みは上記 `boneHz` で
  キャッシュ。`overlay.draw(scene)` は **前回描画と ops/rotation が完全に同一ならスキップ**する（`cfg.demo` 中は
  常に描画、64KiB 超もスキップしない、復旧後/`onSwitch`/対象変更後は必ず再描画）。`espStatus().diag` に
  `readCalls`（直近 tick の JS→native mem 呼び出し数）/`readCallsAvg`/`readCallsMax`/`skelReads`/`skelReadsAvg`/
  `skelReadsMax`/`skelRefreshed`/`skelCached`/`skelRefreshes`/`skelCacheHits`/`boneHz`/`boneIntervalMs`/
  `drawSkipped`/`draws` を出し、`espStatus().draw` に `draws`/`skipped`/`lastSkippedAgeMs`/`lastSceneBytes`、
  `espStatus().loop` に `fps`/`ms`/`ticks`、各 entity に `boneCached`/`boneCacheAgeMs` を出す。
  5 秒定期ログにも `reads=N skel=N draws=N skipped=N` を含める。
- **エンジン接続方式の診断（v1.0.8）**: `mem.status()` が `carrier`（`socket` / `ane+bulk` / `ane`）、
  `socketCarrier`、`bulkRead` を返し、`espStatus().engine` に `carrier`, `socketCarrier`, `bulkRead`,
  `ane`, `recommendedUpdateHz`（ANE 時 15、socket 時 30）を出す。5 秒定期ログにも `carrier=...` を含める。
  42-bit 非MTE の M1/M2 iPad は Fixes7 で **CarrierGuardian 付き socket carrier** に戻した（ページの
  file-backed MAP_SHARED 化 + SCM_RIGHTS で SpringBoard に fd 共有 + jinsb 終了時の dead-man exit restore）。
  **Fixes8 で ANE フォールバックを廃止**: 42-bit（0xfffffe）は socket carrier 必須（`socketOptional=NO`）で、
  guardian やソケット初期化に失敗した場合は ANE で動かず
  `ANE fallback disabled; socket carrier required: ...` の明確なエラーで KRW 初期化を失敗させる
  （39-bit のみ従来の ANE フォールバックが残る）。ただし **Inject の一時セッションだけは ANE を許可**
  （Fixes9: `KRW carrier selected: ANE (inject phase; fallback allowed)`、persistent は socket 必須のまま）。
  guardian の AF_UNIX bind は `/private/var/tmp` で EPERM に
  なるため Fixes8 でコンテナ tmp（`NSTemporaryDirectory`）/SpringBoard 側 bind を試す多段戦略に変更し、
  各段階の path/errno をログに出す。Start KRW の前に Inject してブリッジ・dead-man チャネル・
  `/private/var` sandbox extension を用意する必要がある。詳細は [ESP_FIXES7.md](ESP_FIXES7.md) /
  [ESP_FIXES8.md](ESP_FIXES8.md) / [ESP_FIXES9.md](ESP_FIXES9.md)。
- **ProMotion / 120fps 描画（v1.0.9）**: `jinsb/Info.plist` に `CADisableMinimumFrameDurationOnPhone=YES` を追加。
  ScriptCanvas が overlay ウィンドウ/ルート/WKWebView/scrollView に
  `preferredFrameRateRange = CAFrameRateRangeMake(60, UIScreen.maximumFramesPerSecond, 最大)` を設定し、
  `overlay.status()` / `script_status.overlay` / `overlay.orientation()` に `maximumFramesPerSecond`,
  `preferredFrameRateRange`（min/max/preferred/applied）, `fps`（実測 rAF）, `drawFps`（実測描画）, `targetFps` を出す。
  ログは `[scriptcanvas] WKWebView created ...; frame rate deviceMax=120 preferredFrameRateRange=60/120/120 applied=1`。
  内蔵 renderer JS は `requestAnimationFrame` をディスプレイレートのまま回し、`scene.targetFps` があるときは
  `1000/targetFps` 経過時のみキャンバスを再描画する（title に `fps`/`dfps`/`tfps` を報告）。
  新 pref `renderFps`（`自動`/`60`/`90`/`120`、既定 `自動` = 端末最大で cap、60Hz 端末は 60 が上限）。
  `espStatus().render` に `{fps, drawFps, rendererTargetFps, targetFps, requestedFps, maximumFramesPerSecond}`。
- **updateHz 5〜120（v1.0.9）**: `updateHz` の clamp と prefs スライダーを 5..120（既定 30）に拡張。`Script.m` の
  `every()` タイマー下限を 0.02s（50Hz 上限）→ **0.004s（250Hz）** に変更（GCD timer は詰まった tick を積み上げず合流）。
  `espStatus().loop` に `requestedHz`/`actualHz`/`ms`、`diag` に `requestedHz`/`actualHz`/`loopMs` を追加し、
  5 秒ログに `reqHz=`、進捗行末尾に ` / loop <実測>Hz` を出す。骨は `boneHz`（既定 20）キャッシュのまま。
- **captureProtection 候補マトリクス（Fixes16 / KnivesESP v1.1.14）**: ScriptCanvas の `captureProtectionMethod` を
  `textfield` / `textfield_fr` / `textfield_key` / `textfield_reparent` / `textfield_root_reparent` / `textfield_sublayer` /
  `textfield_subview` / `textfield_pixel` / `textfield_behind` / `textfield_multi` / `window_mask` / `filters` / `all` /
  `window` / `layersecure` に拡張（`auto` は安全フォールバックの通常描画のまま）。secure UITextField は
  `isSecureTextEntry=YES`, `alpha=1.0`, `hidden=NO`, 非空 text（clear 文字色・clear 背景/tint）, 空 `inputView`,
  `userInteractionEnabled=NO` を共通とし、全面/1x1/複数配置、前面/背面、window/root の既知 secure canvas 階層、
  キャンバス layer の secure canvas/field layer/subview host 移設、`window.layer.mask` を試せる。適用は undo 優先の
  トランザクションで、失敗時は通常描画へ復元。解除時は window/root/canvas の superlayer、mask、filters、secure field、
  firstResponder、key window を戻し、`capture step: restore: ok=1 ...` と `overlay.status().captureRestore` で検証結果を
  出す。`overlay.status()` は `captureMethod`/`captureMethodHint`/`captureProtectionMethod`/`captureConfigured`/
  `captureProtected`/`captureVerified`(常に false)/`captureNote`/`captureFirstResponder`/`captureWindowKey`/
  `captureFieldAlpha`/`captureFieldHidden`/`captureFieldFrame`/`captureFieldCount`/`captureFieldTextLen`/
  `captureFieldInputViewEmpty`/`captureHierarchy`/`captureFieldInfo`/`captureFieldMode`/`captureLayerReparentKind`/
  `captureWindowLayerReparented`/`captureRootLayerReparented`/`captureCanvasReparented`/`captureMask`/
  `captureMaskApplied`/`captureFilters`/`captureWindowSetter`/`captureLayerSetter`/`captureRestore`/`captureCandidates` を返す。
  `espStatus().capture` にも同内容を出す。**`captureProtected` は構成適用の意味で、実際の録画/スクショ除外の証明ではない**
  （iPad 画面録画＋スクショ＋物理表示の 3 点で判定。手順は [ESP_FIXES16.md](ESP_FIXES16.md)）。
- **検知欠落（candidate collapse）の自動回復（Fixes16 / KnivesESP v1.1.14）**: 直近の健全な resolved 数が >=4 だったのに、
  self/py/cam が生きている状態で `avatars <= 2`（または pending+unresolved のみ）へ急落したら、
  `candidateGatherList`/`candidateCache`/`dictScanCache`/`keyNameCache` をクリアし、`spaceState` の slots/dict pointers と
  `py`（`py.ok=false; py.lastTry=0`）を再解決、`gatherCandidates()` をその場で再実行して戻れば同じ tick で描画を継続する。
  戻らなければ 1.6 秒クールダウン＋指数的バックオフ（`400ms*2^(n-1)`、上限 4 秒、直近健全から 20 秒 window）で再試行し、
  `[KnivesESP] candidate collapse: avatars X -> Y, forcing space/dict rescan` 等をログする。`dictEntries` に 2 秒 TTL
  （異常ヘッダは 250ms の短 TTL、再スキャンごとに `scanSeq` を進め `candidateCache` も再構築）、`updateSpace` は NULL slot で
  前回ポインタを保持せず 0 にして slots を再収集、`readGenvPointers` は NULL/読めない slot で PY 再解決。
  `espStatus().detect` に `recoveryCount`/`recoveryAttempts`/`recoveryFailedAttempts`/`recoveryPending`/
  `lastRecoveryReason`/`lastRecoveryResult`/`lastRecoveryAgeMs`/`nextRecoveryInMs`/`prevAvatars`/`lastAvatars`/
  `lastHealthyAvatars`/`lastHealthyAgeMs`/`recoveryCooldownMs`/`recoveryWindowMs`、`espStatus().py` に `lookupDict`/
  `lookupDictEntries`/`dictScanCacheSize`/`candidateCacheSize`/`candidateGatherListLength`/`spaceSlotAgeMs`/
  `dictCacheTtlMs` を追加。5 秒ログに `avRecover=/prevAv=/avDict=/entDict=/avRecoverWhy=` を追加。新規敵の 250ms polling は維持。
- **背景描画の driver fallback（Fixes17 / KnivesESP v1.1.15）**: fixes14 で CADisplayLink が silent の時に recreate を
  繰り返し creation 失敗 3 回待ちで timer に落ちなかった退行を修正。`sc_check_driver_health()` は tick が約 1 秒来ない
  CADisplayLink を 1 回だけ recreate し、それでも silent なら `sc_use_timer_driver(@"CADisplayLink silent (background?)")`
  で専用高優先度レンダーキューの timer driver に即移行する。timer driver 中も約 5 秒間隔で CADisplayLink を probe するが、
  probe 作成では timer を止めず（`gUseTimerDriver=YES` のまま、既存 `gFallbackTimer` を破棄しない、timer の tick 統計を
  リセットしない）、probe が実際に tick した時だけ render queue 上で timer を cancel して CADisplayLink に戻す。
  CADisplayLink は remote bridge で SpringBoard の main run loop と SpringBoard 側の `NSRunLoopCommonModes` 実オブジェクト
  （`dlsym` + 共有 scratch 経由、無ければ `kCFRunLoopCommonModes`）に登録し、失敗時のみ従来の proxy addToRunLoop を使う。
  `overlay.status()` に `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`, `lastLinkTickAgeMs`,
  `driverFallbackCount`, `driverRunloop` を追加。ログは `CADisplayLink silent -> recreate (1/1 ...; timer fallback next if still silent)`、
  `display driver fallback: timer (CADisplayLink silent (background?))`、`CADisplayLink probe created (...); timer keeps drawing`、
  `display driver recovered: CADisplayLink ticking (probe ticks=N, timer stopped)` 等。
  KnivesESP v1.1.15 は native 未 tick 状態（`overlay.status().lastTickAgeMs=-1` かつ title fps=0、`titleSeen=true` 直後の
  `renderRotation=0` 初期値）を stale rotation と見なさず `recoverOverlay` を発動しない（`nativeTickedFromStatus`）。
  `recoverOverlay` は連続実行で backoff（1.5→3→6→12→15 秒、20 秒で streak リセット）し、reset/show の悪循環を防止。
  `espStatus().render` に `nativeStarted`, `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`,
  `driverFallbackCount`, `driverRunloop`, `lastLinkTickAgeMs`、`espStatus().draw` に `recoverStreak`, `recoverBackoffMs`、
  5 秒ログに `dlTicks=/fb=/probe=` を追加。詳細・実機手順は [ESP_FIXES17.md](ESP_FIXES17.md)。
- **描画を Canvas(WKWebView) に復帰・読み取り非同期化＋常に最新scene（Fixes18 / KnivesESP v1.1.16）**: fixes17 実機の
  「espStatus は最新なのに表示レイヤーだけ古いフレーム」を受け、オーナー方針（120より安定60、Canvasへ戻す）に従い、
  既定レンダラーを pre-fixes11 の **WKWebView Canvas（mode=webview, driver=rAF, 60fps上限）** に戻した
  （透過・タッチ貫通・scrollView inset Never/safe-area off・dpr2/3・logical upright回転・全 ops 対応 line/poly/rect(fill)/
  corners/circle(fill=頭塗り)/text/dash/rgba）。`window.__frame(scene)` は latestScene を上書きするだけで、rAF は毎 due
  フレームに最新sceneを描画し古いsceneのキューを持たない。読み取りループ（JS, updateHz 既定60・5〜120）はメモリ読み・
  entity更新・scene構築を回し、`overlay.draw` の publish は最大60Hzに間引き（updateHz>60のとき間のsceneは pending 上書き、
  `publishCoalesced++`）。native `script_canvas_draw_json` は最新sceneを `gLatestSceneJSON` 1個だけ保持し、
  in-flight の evaluateJavaScript が1本のときは新規送信せず、完了後に最新1回だけ送る（timeout 0.5s・世代ガード付き）。
  `overlay.status()` に `mode=webview`/`renderer=webview`/`driver=rAF`/`engine=latest-scene-coalesce`、`pushes`/`sends`/
  `coalesced`/`sceneSeq`/`sentSeq`/`pending`/`inFlight`/`send_timeouts`/`last_scene_age_ms`/`send_rtt_ms`/`send_ewma_ms`/
  `last_send_ms`/`last_send_age_ms`/`loopHz` 等を追加。`renderFps` は Canvas では60上限（90/120設定も60で動作）、`updateHz` 既定60。
  native CoreGraphics renderer は実験用として残置（`overlay.setRendererMode('native')`、既定は必ず `'webview'`）。
  captureProtection API/prefs は維持し Canvas では通常描画フォールバックを status に明示。詳細・実機手順は
  [ESP_FIXES18.md](ESP_FIXES18.md)。

- **Canvas scene 送信の完了待ちを廃止（Fixes19 / KnivesESP v1.1.17）**: fixes18 実機で約2秒ごとに約0.5秒 scene 更新が
  届かない重大バグ（`send_timeouts` が増え続け、`window.__frame` 到着 gap がちょうど 500ms）の原因は、
  `sc_webview_send_latest()` が `evaluateJavaScript:completionHandler:` の完了を `gSendInFlight` で待ち、
  `SC_SEND_TIMEOUT_S=0.5` まで次の scene を送らなかったこと（完了 callback が約2秒周期で遅延）。native は in-flight ゲートと
  500ms timeout を削除し、最新 pending scene 1 個を **`evaluateJavaScript:completionHandler:nil`** で
  **最大60Hz（`SC_CANVAS_SEND_MIN_MS=15`、Canvas rAF 間隔）** に送る（15ms 以上なら即時、未満なら `dispatch_after` の
  serial ガード付き flush を次スロットに予約し、その間の scene は pending 上書き coalesce。古い scene のキューなし）。
  status は `sendEngine=latest-60hz-nil-completion`, `sendMinIntervalMs=15`, `scheduled`, `delayedSends`,
  `inFlight=false`, `send_timeouts=0` を返し、既存 `pushes/sends/coalesced/sceneSeq/sentSeq/last_scene_age_ms/loopHz` を維持。
  KnivesESP 1.1.17 は `recordInfo` 未取得時に `overlay.status()` で renderer を判定し、新 native は非ブロッキング
  `overlay.draw`、旧 fixes18 native WebView（`sendEngine` なし）は検証済みホットフィックスと同じ
  `overlay.eval('window.__frame(...);')` 直送（`completionHandler:nil`）を正式フォールバックとして使い、失敗時は相互に
  `overlay.draw` へ fallback。NOTE 更新・prefs 31キー（+ latency/prediction で predictionMs 追加し32キー）・`esp-repo` は
  KnivesESP 1.1.17 + TouchGuard JS 1.0.1（録画修正込み）。
   追加要件（latency/prediction）: **WebView は常に `overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')` 直送**
  （`completionHandler:nil`、live latency hotfix 取り込み、native `script_canvas_eval` が `pushes/sends/evalSceneSends/
  sceneSeq/last_scene_age_ms` を追跡）、**publish 間引き撤廃**（`CANVAS_PUBLISH_MIN_MS=0`、読み取り tick ごとに publish・
  最新上書き）、**worldStride は画面内/80m未満で毎 tick 1**（遠距離のみ間引き）、**Canvas は `__frame` 到着時に `renderNow` 即描画**
  （前回から4ms以内はスキップ、rAFループ継続、fps/dfps/title維持）。**速度予測 `predictionMs`**（prefs slider 0〜80、既定35、
  0=OFF）を追加し、カメラ origin 速度 EMA と回転角速度（`R_rel=R_cur*R_prev^T` の SO(3) log→EMA→clamp 12rad/s→lead角0.45rad→
  `R_pred=normalize(exp(w*lead)*R_cur)`）から `camPred` を作り、画面内/近距離(<80m)の敵速度 EMA（テレポート/大ジャンプで
  リセット・停止減衰・clamp 30m/s・移動3m）と合わせて **`w2s`/`buildEntityVisual` の描画投影だけ**を lead 秒先へ外挿する
  （読み取り・距離・検証は raw のまま、遠距離/未読/flag430=1/リスポーン/切替/無効カメラでは予測OFF・リセット）。
  diagnostics は `predictMs`/`predictEnabled`/`prediction{cameraPredicted, camOriginSpeed, camAngularSpeed, entityPredicted,
  camOriginResets, camAngleResets, ...}`、`cam.predicted`、`entities[].predWorld/vel/velValid/predActive/rawOnScreen`、
  5秒ログ `pred=.../camPred=.../camO=.../camW=...`、`espStatus().render/draw/diag` に predict 系を追加。TouchGuard は
  レコーディング修正（3a53d4b/da2d94e）+ JS 1.0.1 を同一 IPA に同梱。詳細・実機手順は [ESP_FIXES19.md](ESP_FIXES19.md)。

### 4.3 Tweaks 設定（KnivesESP の package.json prefs → スクリプト設定画面）

**v1.0.7: prefs の title と choice の選択肢は日本語表示**（所有者要望）。内部・旧保存値は英語のまま解釈できる
（tweak.js の `normRotation` / `normBoxStyle` / `normStatsPosition` が日本語ラベルと旧英語値の両方を正規化する。
既存インストールの保存値 `auto` / `corners` / `topLeft` 等もそのまま有効）。

**v1.1.25 → v1.1.26 → v1.1.27**: prefs は 12 の機能セクション（NOTE 見出し）に整理済み（v1.1.24 の 56 キーは意味・既定値・範囲・選択肢を不変のまま維持）。
v1.1.25 で `snaplineWidth`（slider 0.25..10 / 既定 1.0 / `基本表示` 欄の `lineWidth` の直後）とスナップライン頭側終点を追加。
v1.1.26 で `labelBackdrop`（switch、既定 ON、`基本表示` 欄の `distanceTopN` の直後）を追加。
v1.1.27 で `autoAimPreset`（choice カスタム/控えめ/標準/強め、既定 カスタム、`オートエイム — 基本` 欄の `autoAim` の直後）を追加し、合計 **59 キー**（NOTE 12 行、prefs エントリ 71）。v1.1.28 は協調スケジューラ（[SCHEDULER.md](SCHEDULER.md)）の追加のみで prefs キー・本節の描画仕様は不変。

| key | 日本語タイトル | 値（表示 → 内部） | 既定 |
|---|---|---|---|
| `demo` | デモ表示（ゲームなしで見た目確認） | OFF/ON | OFF |
| `rotation` | 画面の回転 | `自動`/`0`/`90`/`180`/`270` → `auto`/`0`/`90`/`180`/`270` | `自動` |
| `boxStyle` | 枠のスタイル | `コーナー枠`/`四角枠` → `corners`/`box` | `コーナー枠` |
| `showBox` | 枠を表示 | ON/OFF | ON |
| `showBones` | ボーン（骨格ライン）を表示 | ON/OFF | OFF |
| `showHpBar` | HPバーを表示 | ON/OFF | ON |
| `showSnapline` | スナップライン（上中央から） | ON/OFF | ON |
| `lineWidth` | 線の太さ（枠・ボーン・頭・円） | 0.5..3（0.25 刻み） | 1 |
| `snaplineWidth` | スナップラインの太さ（スナップライン専用） | 0.25..10（0.25 刻み、`lineWidth` と独立） | 1.0 |
| `showHeadMarker` | 頭マーカー（丸）を表示 | ON/OFF | ON |
| `headFill` | 頭マーカーを塗りつぶす | ON/OFF | OFF |
| `headColor` | 頭マーカーの色 | `#RRGGBB` | `#FF3B30` |
| `showNames` | 名前を表示 | ON/OFF（下側に表示） | OFF |
| `showDistance` | 距離を表示 | ON/OFF（下側に `NNm`） | OFF |
| `distanceTopN` | 距離表示の対象数（近い順） | 1..32 | 5 |
| `labelBackdrop` | 名前・距離の背景チップ | ON/OFF（v1.1.26 新規） | ON |
| `hideBots` | ボットを隠す | ON/OFF | OFF |
| `showTeam` | 味方を表示 | ON/OFF | ON |
| `showStats` | 検出人数とFPSを表示 | ON/OFF | ON |
| `showBreakdown` | チーム/敵/ボット内訳を表示 | ON/OFF | ON |
| `statsPosition` | 統計の位置 | `左上`/`中央上`/`右上` → `topLeft`/`topCenter`/`topRight` | `左上` |
| `showProgress` | 端の進捗表示 | ON/OFF | ON |
| `useTeamPalette` | チームごとに色分け | ON/OFF | OFF |
| `enemyColor` / `teammateColor` / `botColor` | 敵の色 / 味方の色 / ボットの色 | `#RRGGBB` | `#FFFFFF` / `#30D158` / `#FF2D95` |
| `palette` | チームパレット | `#hex,...` | `#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#64D2FF,#BF5AF2,#5AC8FA` |
| `maxEntities` | 最大表示数 | 1..64 | 24 |
| `maxDistance` | 最大距離(m) | 0..1000（10 刻み、0=無制限） | 500 |
| `renderFps` | 描画FPS（60上限） | `自動`/`60`/`90`/`120` → `auto`/`60`/`90`/`120`（Canvas は 60 上限） | `60` |
| `updateHz` | 更新レート(Hz) | 5..120（ANE 接続時は 15〜20 推奨、`espStatus().engine.recommendedUpdateHz`） | 60 |
| `predictionMs` | 速度予測 (ms・0=OFF) | 0..80 | 35 |
| `visibleCheck` | 可視チェック（壁裏・不可視を除外） | ON/OFF（oracle がある場合のみ有効） | ON |
| `autoAimPreset` | おすすめプリセット（選ぶと推奨値を自動設定） | `カスタム`/`控えめ`/`標準`/`強め`（v1.1.27 新規。8pt/1.5°上限は維持） | `カスタム` |
| `autoAim` 他の AutoAim キー | オートエイム — 基本 / 追従・強さ / ドラッグ範囲 / 弾道偏差（リード） | [AUTOAIM.md](AUTOAIM.md) 参照 | 既定 OFF |
| `captureProtection` | 画面キャプチャ保護 | `通常（スクショ・録画に映る）` / `保護（実験的・要実機確認）` | `通常（スクショ・録画に映る）` |
| `captureProtectionMethod` | キャプチャ保護方式（検証用） | `自動` + `textfield` / `textfield_fr` / `textfield_key` / `textfield_reparent` / `textfield_root_reparent` / `textfield_sublayer` / `textfield_subview` / `textfield_pixel` / `textfield_behind` / `textfield_multi` / `window_mask` / `filters` / `all` / `window` / `layersecure`（旧英語値・別名も正規化、未知値は `自動`） | `自動` |

`boneHz` は prefs に出さず実行時上書きのみ（既定 20、clamp 1..60）。

**説明文（NOTE 行）**: script prefs の `{"kind":"note","title":"..."}` は既存の `Sources.m`（`PrefNote`）→
`PrefsUI.m`（表のフッターに `notes` を改行連結で表示）でそのまま表示できる（ネイティブ対応不要）。
package.json に 9 個の NOTE を追加し、フッターに次の順で表示する（各文末に改行を入れて段落間を空ける）:
1. 概要: 「荒野行動用ESP。Inject＋KRWセッション（Logタブの Start KRW）が必要です。デモ表示をONにするとゲームなしで実際の見た目を確認できます。」
2. ボーン: 「頭→首→肩→両腕→腰→両脚を細い線でつないだ骨格（棒人間）…頭は線の先端で、丸は描きません。人数・車両などでは出ないことがあります。」
3. 枠: 「コーナー枠＝四隅だけの細い枠（対象が見やすい）/ 四角枠＝通常の枠。遠い対象は薄く表示されます。」
4. 色: 「味方は常に緑。敵は白、チーム分けONならチームパレット色。ボットはピンクの破線＋半透明です。」
5. スナップライン: 「画面上端の中央から各対象へ細い線を引きます。」
6. HP/名前/距離: 「HPは取得できた対象のみバー表示。名前/距離は既定OFF（ONで表示、距離は近い順N体まで）。」
7. 統計/進捗: 「上部に検出人数とFPS、必要なら内訳。画面端に取得状況の進捗を表示。統計の位置は左上/中央上/右上から選べます。」
8. 更新レート(Hz): 「30推奨（5〜120）。上げるほど滑らかになるがメモリ読み回数・発熱・電池が増える。60〜120は特に負荷が大きい。ANE carrier の iPad では読み速度の上限で実測が頭打ちになる場合がある。実際の loop fps はログ/進捗/espStatus().loopで確認（ANE接続のM1 iPad等では15〜20程度がおすすめ。接続方式はespStatus().engineで確認）。」
9. 描画FPS: 「端末の最大リフレッシュレート（iPad ProMotion等）まで。自動/60/90/120から選べ、60Hz端末では60が上限になります。120にしてもデータ更新Hz（更新レート）が低いと動きは増えません。高くすると発熱・電池消費が増えます。実測は overlay.status() の fps / espStatus().render で確認できます。」
10. デモ: 「ダミー8体で枠・ボーン・色・スナップライン・HPバー・統計の実際の見え方を確認できます。」

スクリプト内の実行時上書き（prefs は変更しない、テスト/自動検証用）:

```js
espSetConfig({showNames:true, showDistance:true, rotation:'90', enemyColor:'#FF453A', maxEntities:12})
espResetConfig()
espDemo(true|false)
espStatus()   // pid/base/cam/py/self/stats/propStats/draw/diag/drawnItems/orientation/render/loop/errors/config/entities(64) の詳細
```

---

## 5. ログ軽量化（オーナー要望・このビルドに同梱）

- **読み取り系の per-call ログを削除**: `jinsb_engine_read_memory` / `jinsb_engine_get_value` の `[mng] read_memory ...` /
  `[mng] get_value ...` を削除。`jinsb_engine_read_fast`（`mem.*` / ESP）は元々ログなし。
  集計は `engine_status.timings`（下記）で見られる。
- **MCP `tools/call` ログ**: 既定（level 1 info）では成功ログを出さない。エラーは 1 秒 1 行に集約
  （`[suppressed N]` 付き）。`jinsb_status.mcp` に `toolCalls` / `toolErrors` を追加。
  level 2 debug では従来どおり全呼び出しをログ。
- **AppLog（`jinsb/AppLog.h`）**:
  - リングバッファ（Log タブ / `get_logs` メモリ）は即時更新のまま。
  - ファイル `Documents/jinsb_log.txt` へは **0.35 秒ごとの背景バッチ**（1 回の `fflush`）。上限 512 KiB の
    バッファがあふれた分は drop して `app_log_dropped()` に加算。
  - **クラッシュ安全ログ**（`[INJ]`, `===`, `[HOOK]`, `[K]`, `[mng] WARNING`, `[mng] stop_exploit`）は
    従来どおり即時書き込み + `F_FULLFSYNC`。停止時は `app_log_flush()`（AppDelegate の terminate / SIGTERM）。
  - `NSLog` は level 2 debug のみ。Log タブ通知は 4 Hz に間引き（メインスレッドを埋めない）。
  - ログレベル: `0 quiet`（クリティカル行のみ、それ以外は drop カウント） / `1 info`（既定） / `2 debug`。
    MCP: `run_action {"action":"loglevel","level":"debug"}`（`quiet`/`info`/`debug`/`0`/`1`/`2`）。
    NSUserDefaults `log.level` に保存。`jinsb_status.log` に level/dropped/pending_bytes、`get_logs` にも logLevel/logDropped。
- `engine_status.timings` 追加カウンタ:
  `readMemoryCalls`, `readMemoryFailures`, `getValueCalls`, `getValueFailures`,
  `fastReadCalls`, `fastReadFailures`, `fastReadBytes`（既存 `kreadCallsTotal/kreadBytesTotal` も継続）。
- 重要ログ（`[esp]` に相当する `[JS com.34306.knivesesp]` の 1 秒サマリ、`[scriptcanvas]` の状態遷移・passthrough verify、
  `[JS <id>] started/stopped`、`[K]` / `[mng] attach/list_regions/scan/stop`、`[SOURCES]` 等）は残している。

---

## 6. 使い方（実機インストール後）

1. 署名ツール（arm64e / arm64e.x1 を保持、LiveContainer 不可）で IPA をインストール。
2. jinsb を開き **Inject**（Log タブ or MCP `run_action inject`）。KRW セッションは Log タブの **Start KRW**
   ボタン（バックグラウンドで `jinsb_engine_start()` → Game 起動中なら pid 検索して自動 attach）、または
   MCP `run_exploit` + `attach {"name":"Game"}` で開く。**ゲームへの注入・書き込みは一切しない**。
   Stop は Log タブの **Stop KRW**（確認アラート付き、停止＋attach 解除）または MCP `stop_exploit`。
3. ESP スクリプトを有効化:
   - Tweaks タブ → From sources → **Knives Out ESP** を ON（初回は `list_tweaks` 等で `ready_made` が自動インストール）。
   - または MCP `set_tweak {"name":"com.34306.knivesesp","enabled":true}`。
   - または MCP `script_load {"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/source/tweaks/KnivesESP/tweak.js"}`。
4. ゲーム（荒野行動）を試合に入れると、`space.entities` の AOI 内アバターが表示される。ゲームがバックグラウンド/
   ロビーでは HallSpace のため 0 体が正常（progress に `avatars ?` や `0` が出る）。
5. 動きが重い/確認したいとき:
   - `script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}` で pid/base/cam/py/self/stats/entities/boneIdx/errors。
     `diag.readCalls`/`diag.skelReads`/`diag.skelCached`/`diag.drawSkipped`/`loop.ms` で負荷と描画スキップを確認。
   - `script_eval {"name":"com.34306.knivesesp","code":"espSetConfig({demo:true})"}` でデモ描画（向き/色/トグル確認）。
   - `run_action {"action":"loglevel","level":"debug"}` で詳細ログ（既定 info では読み取り・MCP 呼び出しログは出ない）。
   - `script_stop {"name":"com.34306.knivesesp"}` または Tweaks のスイッチ OFF で停止（overlay も消える）。
   - `stop_exploit` は Breaker 管理。KRW を閉じる前に必ず ESP スクリプトを OFF にする。

### スクリプト更新（IPA 不要）

- **既存 Sources 経由**: Sources タブに `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` を追加 →
  `Sources` 更新 → Knives Out ESP を install/update。
- **MCP 経由**: `script_load {"url":".../tweak.js","prefs":[...]}` または `script_load {"source":"<全文>"}`。
  既定 ID `com.34306.knivesesp` を更新し、即座に旧 JSContext を破棄して新スクリプトを起動する。
- 変更したら `source/tweaks/KnivesESP/tweak.js` を編集 → `tools/make_source.py` で `jinsb/default_source.json` と
  `esp-repo/` を再生成（CI でも再生成される）。

---

## 7. ビルド / CI / Release

- ブランチ: `esp`（`mem-fast` 0dfc9a6 ベース）。CI: `.github/workflows/mcp-overlay.yml`（push to `esp` で起動）。
- ホスト側テスト（実機不要）: `node tools/test_knivesesp.js` — ScriptCanvas 内蔵レンダラ HTML の `<script>` 構文、
  `tweak.js` の構文、モックエンジン上でのデモ描画オプション（コーナー/ボックス/棒人間の骨ライン（丸なし）/HPバー/スナップ線/テキスト、
  64 KiB 上限、既定で名前・距離 OFF、`espSetConfig` による回転 270/色/パレット/bot 非表示/距離上位 N/box スタイル、
  `espStatus`/`espResetConfig`/`onSwitch`/`onPrefs`、エンジン未接続時の `ESP: engine NO` 進捗）、
  `source/` → `jinsb/default_source.json` / `esp-repo/` の同一性と prefs キー参照を検査する（CI でも実行）。
  `python tools/make_source.py`（default_source / esp-repo 再生成）と `python tools/make_app_engine.py` の差分なしも CI/ローカルで確認。
- **監査修正ビルド（検証済み・2026-12-31）**: branch `esp` commit `cea7ded912c9f97e72cc2dfefe0f456865813374`
  （`ESP_REVIEW.md` の監査修正＋`overlay.show` スロットル＋キャッシュ上限。詳細は [ESP_REVIEW.md](ESP_REVIEW.md)）、
  CI run <https://github.com/shafuneko/jinsb/actions/runs/52997664419>（`success`、`macos-26-intel` / Xcode SDK 26.5）。
  ホストテスト step（生成物一致 + `node tools/test_knivesesp.js` 79 checks）も同 run で通過。
  - **IPA（コード commit `cea7ded` の run）**: Release **`mcp-overlay-latest`** の `jinsb-mcp-overlay-unsigned.ipa`（3,491,914 bytes）、
    SHA256 **`cb1369ac9f2071d76a2360e652ced5759b4c2c301601edf57af75ced05b9a5af`**。fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、
    bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`（2 slices、13 シンボル）。
    **この IPA は未インストール（実機確認待ち）**。CI artifact から同期した `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は
    リポジトリの内容と一致。署名ツール（arm64e / arm64e.x1 保持、LiveContainer 不可）で署名して直接インストールする。
  - **注意（ビルドは非決定的）**: 同じソースでも CI を再実行すると IPA（zip タイムスタンプ等）の SHA256 は変わる
    （例: docs/assembly commit `ae2a45e` の run は concurrency で置換、`d77a1a0` の run 52998392834 は
    SHA256 `82d353702c25f45f7a2cf06b58f1c880131a6412c41543a908245994610ecf50`）。**最新の IPA/SHA256/run は
    Release `mcp-overlay-latest` のノートと `esp` ブランチ最新の CI run を正とする**（ソースの最終コード commit は `cea7ded`、
    以降の commit は docs と生成 assembly のみ）。
- **上流 2.2.1 取り込みビルド（2026-12-31）**: branch `esp` merge commit `6259f3f`（upstream `ef64bc1` をマージ）＋ tools `cc23f32` ＋ AppDelegate 修正 `9c19bbb`。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53001689323>（`success`、3m10s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト 79 checks）。
  Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,603,634 bytes**、SHA256 **`701f1e3843a1d5b4955f519cede5d02af2134612aac66fec868c634c2d9fe000`**
  （fat `arm64e + arm64e.x1`、cpusubtypes `[2, 12]`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK` 2 slices / 13 シンボル）。
  競合解決・取り込み内容・テスト・注意点は [ESP_UPSTREAM_MERGE.md](ESP_UPSTREAM_MERGE.md) を参照。
  CI artifact（Release `generated-tweaks.tar.gz`）と比較し、`EspDemo_EspDemo.s` の 1 行（`_jinsb_timer_handler` 書き換え）を CI 生成物に同期済み。
- **ESP 修正第2弾ビルド（2027-01-01）**: branch `esp` commit `b74c39c`（ScriptCanvas バックプレッシャー恒久修正、
  スケルトン component 優先・頭ボーン推定、asiocore property による HP/名前/faction 統合、JS 応急復旧の整理）。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53009566402>（`success`、2m21s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト 116 checks PASS）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,613,030 bytes**、
  SHA256 **`10a46561aeeee8ec02da0f76daf993614b17aa18fe1d015f489722366ccc933a`**（fat `arm64e + arm64e.x1`、
  bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。CI artifact の再生成 `ScriptCanvas_ScriptCanvas.s` も同期済み。
  変更点・テスト・実機確認手順は [ESP_FIXES2.md](ESP_FIXES2.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **KnivesESP v1.0.5 統合ビルド（2027-01-01）**: branch `esp` commit `8e18660`（実機検証済み `%TEMP%\tweak_hotfix5.js` の
  差分を同期: 任意 `*Model`（DeathMatchModel 等）、`space.robots` + `HelenBattleRoyaleModel`、`_skeleton=NoneType` でも
  entity component 使用、HP 250ms 更新、味方緑/bot ピンク `#FF2D95`/敵チーム palette・緑なし、細い枠/スナップ/骨/HP バー、
  `updateHz` 既定 30、prefs defaults 更新）。CI run <https://github.com/shafuneko/jinsb/actions/runs/53011336046>
  （`success`、2m10s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト **130 checks PASS**）。
  Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,613,658 bytes**、SHA256
  **`328416e78ed5329e2d717ebce4b310e7fad833971c8e616afd0a6b76fabbdc06`**（fat `arm64e + arm64e.x1`、bundle id
  `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と全件一致。詳細は [ESP_FIXES2.md](ESP_FIXES2.md) §3.5 / §6。
- **ESP 修正第3弾 / KnivesESP v1.0.6 ビルド（2027-01-01）**: branch `esp` commit `2950ea1`（Log タブ **Start KRW** ボタン＋
  Game 自動 attach、骨 local キャッシュ/boneHz 20、同一シーン描画スキップ、diag 読み回数、完全 biped スケルトン検証
  （50/80 本の部分リグ拒否・1 秒再試行/箱フォールバック）、厳密 UTF-8 → Shift-JIS ボット名デコード、1 行 stats +
  `statsPosition`、updateHz スライダー 5〜60）。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53015399868>（`success`、3m7s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **165 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,623,848 bytes**、SHA256 **`58e107e079005ddd55005d9a4d8c0411ad3f682f71d8d1457afe76bccea8c6d1`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と
  全件一致。変更点・テスト・実機確認手順は [ESP_FIXES3.md](ESP_FIXES3.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **ESP 修正第4弾 / KnivesESP v1.0.7 + 上流 2.3.0 ビルド（2027-01-01）**: branch `esp` merge commit `818b149`
  （`upstream/main` `31eaece` = 2.2.2 + 2.3.0 を取り込み。`origin/main` も `31eaece` に ff 更新）＋コード commit `d6599ff`
  （骨描画を線だけの棒人間に修正・頭の丸廃止・視認性UP、KnivesESP 設定の日本語化＋NOTE 説明文/結果プレビュー 9 件、
  M1 iPad の Inject kernel data abort 修正: `KRWKernelUsesMTE` が `hw.optional.arm.FEAT_MTE` → `hw.machine` フォールバック、
  旧 iPad Air 5 限定リスト廃止、判定ログ出力）。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53017245735>（`success`、1m44s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **186 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,664,441 bytes**、SHA256 **`0a1537470c2e541ed4e47c89ae9c94417bce86ed40c2586eab738514cf9d88c6`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と
  全件一致。変更点・テスト・実機確認手順は [ESP_FIXES4.md](ESP_FIXES4.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **ESP 修正第5弾（M1 iPad: attach 後カーネル読み EFAULT 修正、2027-01-01）**: branch `esp` commit `0cb2377`
  （`KRWCanonicalizeKernelAddress`: 42-bit 非MTE カーネルで bits 59:56 の PAC ビットを 42bit マスク＋bit41 符号拡張で除去し、
  `readAtAddress:` / `writeAtAddress:` と ANE/bulk/socket の各入口で carrier に渡す前に正規化。`0xfffffd...` 物理 aperture
  エイリアス・MTE タグ付き iPhone アドレス・39-bit は不変。最初の正規化時のみログ出力）。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53021278964>（`success`、3m23s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **191 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,666,733 bytes**、SHA256 **`6c7d3fd918abfa8707e14e07a0749e57a433c1e8dcb7e1a432d0b6e4232b8fd3`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と
  全件一致。変更点・実機確認手順は [ESP_FIXES5.md](ESP_FIXES5.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **ESP 修正第6弾 / ProMotion 120Hz + updateHz 5〜120 + M1 iPad ANE carrier（KnivesESP v1.0.9、2027-01-01）**:
  branch `esp` commit `e84a48a`（親 `c1088b5` / `8ec306a`、ベース `69049e4`）。
  C) 42-bit 非MTE iPad（M1/M2、bits 59:56 が PAC）は `socketCompatible=NO` で **ANE carrier（ane+bulk）固定**
  （socket carrier 残骸による終了時 `sbflush` パニック防止、MTE iPhone 17 と 39-bit は socket 維持、carrier 選択ログに
  `kernelUsesMTE`、終了フックのログ追加）。A) ProMotion 120Hz: Info.plist `CADisableMinimumFrameDurationOnPhone=YES`、
  ScriptCanvas の `preferredFrameRateRange` 適用（overlay window/root/WKWebView/scrollView）+ status 診断
  （`maximumFramesPerSecond`/`preferredFrameRateRange`/`fps`/`drawFps`/`targetFps`）、renderer の `targetFps` 描画スロットル、
  `renderFps` pref（自動/60/90/120、既定 自動、端末最大で cap）。B) `updateHz` を 5〜120（既定 30）に拡張、
  `Script.m every()` の下限を 0.02s→0.004s、loop/diag に requested/actual Hz・reads/tick・skel reads を追加。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53026988556>（`success`、2m26s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **212 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,671,486 bytes**、SHA256 **`546172a1b27a689039f3a09c79414aef2d48b2aa4cffed701515c4adc8ed86c9`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。ScriptCanvas の生成 assembly は
  CI artifact から同期済み。変更点・実機確認手順は [ESP_FIXES6.md](ESP_FIXES6.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **ESP 修正第7弾（初回ビルド・respring 回帰あり・使用しない） / CarrierGuardian + 位置情報バックグラウンド維持 + ProMotion 診断・scene skip（KnivesESP v1.1.0、2027-01-01）**:
  branch `esp` code commit `13867c7`（親 `259949c` / `de07be2`、ベース `76f5958`）。
  A) **SpringBoard 常駐 Socket Carrier Guardian**: carrier page を `/private/var/tmp/jinsb_carrier_<pid>_<n>.bin` の
  file-backed MAP_SHARED に変更し、carrier の 2 socket fd を AF_UNIX pathname socket + SCM_RIGHTS で SpringBoard に複製。
  SpringBoard は state file/page の mapping と dup fd、dead-man の `gone` 配列に登録した exit 呼び出しリスト
  （memcpy/send/recv/write/close/unlink/munmap）を保持し、jinsb の crash/SIGKILL 時に queue を復元して fd を閉じ、
  `/private/var/tmp/jinsb_guardian.log` に `[guardian] socket carrier restored after jinsb exit` を残す。通常 Stop KRW は
  jinsb が queue 復元後に guardian を disarm。SpringBoard の respring/終了フックとアプリの respring ボタンは
  non-blocking の emergency restore を試みる。42-bit（0xfffffe）iPad は guardian 確立時に socket carrier を使う。
  **Fixes8 で 42-bit の ANE フォールバックを廃止**し、guardian/ソケット失敗時は明確なエラーで失敗する
  （`socketOptional=NO`、`ANE fallback disabled; socket carrier required: ...`）。**Inject 後に Start KRW** する
  運用が必要。iPhone 17 MTE の socket 経路は維持。
  B) **ProMotion 120Hz（fixes7 hotfix で安全化）**: 初回 fixes7 ビルドでは SpringBoard のメソッド列挙と
  private/bool setter（`_setPreferredFrameRateRange:`、WKWebView configuration/preferences 等）を試み、
  **KnivesESP を ON にすると SpringBoard が respring する**回帰を起こした（iPad13,4 / 24B119）。そのため
  probe・private/bool/preferences setter 経路を全て削除し、現在は公開 `setPreferredFrameRateRange:` のみを
  `respondsToSelector:` が YES の view（window/root/WKWebView/scrollView）に remote msgSend のレジスタフレーム
  （v0/v1/v2 の 3 float）で送る。公開セッターが無ければ何も送らず `applied=0`（fixes6 実機と同様）。
  既定 `renderFps` は 60（自動/60/90/120 は維持）、renderer は新 scene が来ていないフレームの canvas 描画を
  スキップ（dirty flag、canvas 保持）。status は `preferredFrameRateRange.{min,max,preferred,applied,selector}`。
  C) **バックグラウンド維持（位置情報）**: Info.plist `UIBackgroundModes` に location + audio、日本語の
  `NSLocationWhenInUseUsageDescription`/`NSLocationAlwaysAndWhenInUseUsageDescription`。KRW セッション中のみ
  CoreLocation keeper（`requestAlwaysAuthorization`、`allowsBackgroundLocationUpdates=YES`、
  `pausesLocationUpdatesAutomatically=NO`、`showsBackgroundLocationIndicator=YES`、km 精度・50m filter、
  `startUpdatingLocation`、delegate ログ）。位置情報が拒否/制限/オフまたは 12 秒更新が来ない場合は無音
  AVAudioPlayer ループに自動フォールバック。設定に「バックグラウンド維持」（位置情報（推奨）/オーディオ/なし、既定
  位置情報、日本語 NOTE）。keepalive は 3 秒毎に RBS/BKS assertion の有効性を確認して再取得し、`beginBackgroundTask` を
  更新。background/foreground 遷移・memory warning・SIGTERM/applicationWillTerminate・致命的シグナル（write のみ）・
  footprint をログ。engine_status に `background` を追加。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53036273532>（`success`、4m29s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **223 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,715,673 bytes**、SHA256 **`41d0419e75fbedf85767916d997d17be8e37a991e8239b3b5f11cb04632a4795`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。ScriptCanvas の生成 assembly は
  CI artifact から同期済み。変更点・実機確認手順は [ESP_FIXES7.md](ESP_FIXES7.md) を参照。**実機確認は Breaker が実施（未検証）**。
- **ESP 修正第7弾 hotfix（KnivesESP ON で SpringBoard respring 修正、2027-01-01）**:
  branch `esp` code commit `9eff35c`（親 `50e4bb5`）。iPad13,4 / 24B119 で KnivesESP を ON にすると
  SpringBoard が respring する回帰の原因と判断した ProMotion の private SPI 探索・private/bool setter・
  WKWebView configuration/preferences setter を全て削除し、公開 `setPreferredFrameRateRange:` のみを
  `respondsToSelector:` YES の window/root/WKWebView/scrollView に送る安全な実装に戻した（公開セッターが
  無ければ何もしない・`applied=0`）。renderFps 既定 60、scene 未変化時描画スキップ、CarrierGuardian、
  位置情報バックグラウンド維持、keepalive 強化はそのまま維持。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53038806096>（`success`、1m57s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **223 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,710,142 bytes**、SHA256 **`aa2803ee646b8a4c1b309b40cc84ee521309d22a7e825dd62a4bdda5b32c16a8`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。ScriptCanvas の生成 assembly は
  hotfix CI artifact から同期済み。原因分析・実機確認手順は [ESP_FIXES7.md](ESP_FIXES7.md) §7 を参照。
- **ESP 修正第8弾 / Guardian AF_UNIX bind EPERM 修正 + 42-bit ANE フォールバック廃止 + Start KRW 非ブロック化 + 背景 footprint リーク修正（2027-01-01）**:
  branch `esp` code commit `215ab75`（親 `988bbc4` / `24a49ae`、ベース `2518dca`）。
  A) **Guardian AF_UNIX**: `/private/var/tmp` への unix socket bind が EPERM になるため、jinsb がコンテナ tmp
  （`NSTemporaryDirectory()`、短縮名 `g<pid><seq>.sock`）に bind して SpringBoard が connect する戦略 A
  （コンテナ tmp → Library/Caches → /private/var/tmp）と、SpringBoard が bind+listen して jinsb が connect する
  戦略 B（/private/var/tmp → Library/Caches → コンテナ tmp）を順に試行。各段階の path・ret・errno・
  SpringBoard errno（`__error`）をログし、全失敗時はエラーに列挙。state/page/log は SpringBoard open/mmap が
  成功済みの `/private/var/tmp` のまま。 B) **ANE フォールバック廃止**: 42-bit（`0xfffffe`）は
  `socketOptional=NO` で socket carrier 必須。guardian/ソケット初期化失敗時は ANE で動かず
  `ANE fallback disabled; socket carrier required: ...` で KRW 初期化を失敗（Start KRW failed / MCP エラー、
  engine ready にしない）。39-bit のみ従来の optional ANE フォールバックを維持。
  C) **Start KRW UI**: `_krwStarting` を `engine_start` 直後に main queue で解除し、`attach_game` は
  8 秒 deadline + 毎ステップ stop 要求チェックで後追い実行（UI/Stop KRW をブロックしない）。ANE slow 表示。
  D) **背景 footprint**: BackgroundKeeper の 20 秒ごとの `endBackgroundTask`/`beginBackgroundTask` 再取得を
  廃止し、background 遷移ごとに 1 回だけ開始、expiration handler はログのみ、3 秒 tick を `@autoreleasepool`
  でラップ。CI run <https://github.com/shafuneko/jinsb/actions/runs/53041349422>（`success`、2m45s、
  `macos-26-intel` / Xcode SDK 26.5、ホストテスト **225 checks PASS**）。Release `mcp-overlay-latest` の
  `jinsb-mcp-overlay-unsigned.ipa` は **3,714,144 bytes**、SHA256
  **`8ed5e866c4e0189c2e3101e24c4991cdc112b201c07626a647d9776cb5cab298`**（fat `arm64e + arm64e.x1`、
  bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と一致。
  詳細・実機確認手順は [ESP_FIXES8.md](ESP_FIXES8.md) を参照。**実機確認は Breaker / オーナーが実施（未検証）**。
- **ESP 修正第9弾 / Inject ブートストラップ中の ANE 許可（42-bit、2027-01-01）**:
  branch `esp` code commit `14d1fc5`（親 `c15356d` / `215ab75`）。fixes8 の 42-bit ANE フォールバック廃止により
  Inject の一時 `krw_init`（`Kernel.m kernel_run`、`/private/var` sandbox extension 発行前・bridge/dead-man
  開始前）が carrier page file open EPERM で失敗していた問題を修正。`krw_set_inject_phase` /
  `krw_is_inject_phase`（`krw_private.h` / `krw.m` の atomic フラグ）を追加し、`kernel_run` の `krw_init`
  （generic S9 リトライ含む）の周囲だけ YES に設定、直後に NO に戻す。Inject フェーズ（42-bit）では
  `KRW carrier selected: ANE (inject phase; fallback allowed)` で上流実績のある ANE を使用し、Inject 終了時に
  `krw_deinit` で閉じる。persistent engine（Start KRW / MCP `run_exploit`、MemoryEngine）はフラグを設定せず、
  42-bit では従来どおり socket+CarrierGuardian 必須・失敗時は `ANE fallback disabled; socket carrier required: ...`
  で明確に失敗。Guardian AF_UNIX 戦略 A/B、Start KRW 非ブロック化、footprint 修正は維持。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53042530048>（`success`、2m39s、`macos-26-intel` /
  Xcode SDK 26.5、ホストテスト **225 checks PASS**）。Release `mcp-overlay-latest` の
  `jinsb-mcp-overlay-unsigned.ipa` は **3,715,414 bytes**、SHA256
  **`f80eb030da281fa1baef8d6d3089f1826ac817432b1b618ea98d2a2e2088de5b`**（fat `arm64e + arm64e.x1`、
  bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は CI artifact と一致。
  詳細・実機確認手順は [ESP_FIXES9.md](ESP_FIXES9.md) を参照。**実機確認は Breaker / オーナーが実施（未検証）**。
- **ESP 修正第10弾 / Inject フェーズの primitiveActive・krw_info 修正（42-bit、2027-01-01）**:
  branch `esp` code commit `5188abe`（親 `7221464` / `14d1fc5`）。fixes9 の inject-phase early-return が
  `_target.socketCompatible` を YES のまま ANE primitives を選んでいたため、`supportsStableSocketCarrier` が YES の
  まま `isPrimitiveActive` が NO になり、`krw_info()` が slide 0 を返して sandbox extension 発行が失敗していた
  （`no sandbox extension for the data volume`）。early-return で `_target.socketCompatible = NO` /
  `_target.socketOptional = NO` を `selectRuntimePrimitives` より前に設定し、`isPrimitiveActive` を確認
  （NO なら `inject phase ANE primitives did not become active` で失敗）、
  `KRW inject phase carrier ready: ANE, socketCompatible=0, slide=0x...` をログするよう修正。
  persistent 42-bit は socket+guardian 必須・ANE 禁止のまま。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53045135592>（`success`、3m25s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **226 checks PASS**）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は
  **3,714,752 bytes**、SHA256 **`02588964c26208bc54a310d062ff9d26547989a550f6f71142dc0ca7296b5a62`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。生成 assembly は
  CI artifact と一致。詳細・実機確認手順は [ESP_FIXES10.md](ESP_FIXES10.md) を参照。
  **実機確認は Breaker / オーナーが実施（未検証）**。
- **Fixes11（native ScriptCanvas renderer + KnivesESP v1.1.9 + 読みゲート + captureProtection）**: ScriptCanvas の
  WKWebView を廃止し、jinsb 側 CoreGraphics 描画 → 3 スロット共有メモリ bitmap → SpringBoard CALayer（contents）+
  SpringBoard CADisplayLink（`ScriptCanvasRootView.sc_displayTick:`、公開 `setPreferredFrameRateRange:` のみ、
  `CAFrameRateRangeMake(min, maxFPS, preferred=targetFps)`）へ移行。scene 更新時のみ targetFps 間隔で再描画し、
  rotation 90/270/180・line/poly/rect/corners/circle(fill)/text/dash/rgba を再現。CADisplayLink 不調時は
  jinsb 側 60 Hz timer にフォールバック。`overlay.status()` は `mode/renderer=native`, `driver`,
  `preferredFrameRateRange`, `fps/drawFps/targetFps/ops/renderRotation`, `captureProtection`, `captureProtected`,
  `captureMethod`, `captureCandidates`, `recording` 等を返し、`overlay.title()` は旧形式を維持。
  KnivesESP v1.1.9: `lineWidth`/`showHeadMarker`/`headFill`/`headColor`/`captureProtection` prefs、頭マーカーは
  ボーンと独立し既定赤輪郭・塗り/色可。`showBones` 既定 OFF は全骨/boneMap を読まず、骨格チェーン → bone binfo/name の
  頭探索（早期停止・rig キャッシュ・250 ms レート制限）→ 頭 local 1 本を 15〜20 Hz のみ読み（head 無しは neck+0.22m）、
  box は身長ベース fallback。ON は従来の全 15 関節/棒人間/タイト枠/実頭。読みゲートとして props/HP/名前/陣営は
  showHpBar/showNames/useTeamPalette が ON の時だけ、かつ onScreenMargin/maxDistance/maxEntities/hideBots/showTeam を
  通過した描画候補のみで読み、全て不要なら prop chain/class map をスキップ。`showBones=false && showHeadMarker=false`
  は骨/頭読み 0。`captureProtection` は SpringBoard 上で UIWindow/UIView/UIWindowScene/CALayer の
  secure/capture/protect/snapshot/record 候補を runtime 調査・ログし、`_UISecureWindow` 確認、respondsToSelector ガード付きの
  secure setter / `secure UITextField`（isSecureTextEntry + firstResponder）を安全に適用、失敗時は通常描画へ
  フォールバック。ホストテスト **249 checks PASS**。詳細・実機確認手順は [ESP_FIXES11.md](ESP_FIXES11.md) を参照。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53056530780>（`success`、2m48s、ホストテスト **249 checks PASS**、
  commit `6f577f3`）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,745,982 bytes**、SHA256
  **`1d94be0779ecf5fb5d35f86211bb06acca0a712d525da3efaa76913065756f15`**（fat `arm64e + arm64e.x1`、
  `SYMBOL CHECK OK`）。生成 assembly は CI artifact と一致。**実機確認は Breaker / オーナーが実施（未検証）**。
- **Fixes12（Retina/描画高速化/新規検知/captureProtection 実効化/KnivesESP v1.1.10 prefs 整理・esp-repo 即時更新）**:
  ScriptCanvas は `UIScreen.mainScreen.scale`（iPad 2.0 / iPhone 3.0）で描画し、各 slot の共有メモリを
  `CGDataProviderCreateWithData` + `CGImageCreate` の永続ゼロコピー CGImage にして毎フレーム `setContents:` 1 回の
  remote 呼び出しのみ（legacy copy fallback あり）、CTFont/CTLine キャッシュ、memset clear、描画内訳
  (`overlay.status().native`: renderScale/pixelWidth/Height/presentMode/remoteCallsPerFrame/drawMs/clearMs/renderMs/
  presentMs/sceneParseMs/textCache、`espStatus().render.native/jsBuildMs/jsDrawMs`) を追加。新規/未解決エンティティは
  slot 再収集 250ms・model 再試行 250ms に短縮し、`detect {pending,unresolved,resolved,delayAvgMs,delayMaxMs,
  lastDelayMs}` と per-entity `resolveDelayMs` を追加。一時 HP=0 は 300ms 安定 0 かつ age>=1s まで alive/drawn。
  captureProtection は `auto` で全画面 secure UITextField（isSecureTextEntry + 空 inputView + firstResponder +
  タッチ無効）を追加し overlay root layer を secure field canvas layer 配下へ再構成（解除時復元）、
  `captureProtectionMethod`（auto/window/layersecure/textfield/filters/all）と `CALayer.filters=[@"secure"]`、
  UIWindow/UIView/UIWindowScene/CALayer/UIApplication/UIViewController/FBScene の広範 runtime probe、ステップログ、
  status `captureMethodHint/captureReparented/captureTextField/captureCandidates` を追加。**KnivesESP v1.1.10** は
  prefs を 9 セクション（概要/基本表示/頭・ボーン/HP・名前・距離/対象/色/統計・進捗/性能/キャプチャ）に整理して
  NOTE を短文化（30 キー・既定値は維持）。`script_load` は Sources の installed package の
  prefs/version/name/description/author を明示引数・`package`/`meta`・パッケージ JSON URL・`.js` URL の同ディレクトリ
  `package.json` から同期保存し、Tweaks に新設定が即反映される（`[JS <id>] script_load synced Sources package ... prefs=N`、
  `[SOURCES] stored ... prefs=N`）。`esp-repo`/`default_source.json` を 1.1.10 に更新し、Remote Sources URL
  `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo`（代替 jsDelivr
  `https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo`）を追加して UPDATE すれば script＋設定 UI が同時に最新。
  ホストテスト **263 checks PASS**。CI run <https://github.com/shafuneko/jinsb/actions/runs/53059579950>（`success`、3m07s、
  commit `23bc0a7`）。Release `mcp-overlay-latest` IPA **3,765,314 bytes**、SHA256
  **`ba3f3f553ce89ce3e10fa624a3eb0fc41929af72d60606d0ca7fab1e8de66b83`**。詳細・実機確認手順は
  [ESP_FIXES12.md](ESP_FIXES12.md) を参照。**実機確認は Breaker / オーナーが実施（未検証）**。
- **Fixes14（描画位置ズレ修正・secure UITextField 再設計・stale Game attach 自動復帰・driver/速度）**:
  描画位置ズレの原因だった dpr2 transform のバグを修正: `CGContextTranslateCTM(ctx, 0, (CGFloat)gBufH)` にして
  y-flip の translate をデバイスピクセル高さに（fixes11 は scale=1 で偶然一致、fixes12 で H=points のままだった）。
  これで rot 0/90/180/270 × dpr1/2/3 で論理 upright 座標が WebView 時代と同じ位置に写る。captureProtection は
  secure UITextField を再設計し、`captureProtectionMethod` pref（自動/textfield/textfield_fr/textfield_reparent/
  filters/all、既定 自動=安全フォールバック通常描画）で切替可能に。全画面透明 alpha=1.0・空 inputView・
  userInteraction 無効の secure field を追加し、`textfield_reparent` は window.layer を secure field の canvas
  サブレイヤー配下へ移動（前回の alpha0.01/rootLayer 移動を廃止）して物理表示を維持する構成。解除時は
  window.layer を元へ戻し field を除去。`captureFirstResponder/captureFieldAlpha/captureFieldInfo/captureHierarchy/
  captureWindowLayerReparented/captureCandidates` を status に出力。Game stale attach は attached pid を allproc で
  検証し（engine_status/target_status/read fallback）、死去/再利用を検出したら stale クリア＋
  `Game process not running (stale attach: PID ... was not found in allproc)` を返し、専用 background queue で
  現在の Game を自動 re-attach（`[mng] auto re-attach Game ...`）。Start KRW は実行中でも stale/不在なら
  セッション維持のまま自動 re-attach、生存 Game なら Re-attach Game ダイアログ。MCP attach name=Game は
  attach_game（最新 pid）、run_exploit/run_action は stale 時に自動 attach、`reattach_game` action 追加。
  KnivesESP v1.1.12 は attachedName→attachedPid の順で検証し、no-target 時 500ms 再確認、
  `Game process not running (stale attach cleared...)` と `/Game module not found (pid ..., Game is running)` を区別。
  driver は一時停止で恒久 timer に落ちないよう再作成（専用 high-priority render queue、timer は最終手段で
  デバイス最大 Hz・rl_tweak_queue 不使用・2 秒ごとに CADisplayLink 復帰再試行）。status/native に
  `driverReason/displayLinkValid/displayLinkRecreates/displayLinkFailures/lastTickAgeMs/lastDrawAgeMs/overheadMs`、
  JS 5 秒ログに `drv/dl/drvWhy` と draw 内訳を追加。KnivesESP v1.1.12/esp-repo 同期。ホストテスト **268 checks PASS**。
  CI run <https://github.com/shafuneko/jinsb/actions/runs/53064057868>（`success`、2m00s、commit `bf79b34`）。
  Release `mcp-overlay-latest` IPA **3,784,039 bytes**、SHA256
  **`0de5c430a30a61409980634f930d4ae4d198cddc1e0f01891326339be69dd3bc`**。詳細・実機確認手順は
  [ESP_FIXES14.md](ESP_FIXES14.md) を参照。**実機確認は Breaker / オーナーが実施（未検証）**。
- **Fixes15（KRW待機ゲート hotfix / KnivesESP v1.1.13・Sources配信）**: KnivesESP は KRW セッション開始
  （Start KRW / MCP run_exploit・attach）まで完全休止する。`!cfg.demo && !mem.engineReady()` の間は
  `krwWaiting=true` で overlay 非表示、読み取り・描画・ログなし、5Hz で engineReady をポーリング。開始検知で
  `[KnivesESP] KRW session ready: starting ESP` をログし通常 updateHz で自動再開、Stop KRW で再び休止・非表示。
  デモ（demo=true）は KRW 不要。`package.json` は 1.1.13（prefs キー変更なし、NOTE に KRW 待機説明を追記）、
  `esp-repo` / `default_source.json` を 1.1.13 に更新（Sources の UPDATE だけで script＋設定版が更新、IPA不要）。
  ホストテスト **276 checks PASS**。CI run <https://github.com/shafuneko/jinsb/actions/runs/53069921085>（`success`、
  4m16s、commit `8802362`）。Release `mcp-overlay-latest` IPA **3,784,639 bytes**、SHA256
  **`0916236396859d990d02965fe5fdf3574f720c84c55cb1f11c379658d718c088`**。詳細・Sources更新手順は
  [ESP_FIXES15.md](ESP_FIXES15.md) を参照。
- **Fixes16（captureProtection secure UITextField 候補マトリクス / 検知欠落 recovery / KnivesESP v1.1.14）**:
  ScriptCanvas の `captureProtectionMethod` を 15 方式（textfield / textfield_fr / textfield_key / textfield_reparent /
  textfield_root_reparent / textfield_sublayer / textfield_subview / textfield_pixel / textfield_behind / textfield_multi /
  window_mask / filters / window / layersecure / all）に拡張し、`auto` は安全フォールバックの通常描画を維持。secure field は
  `isSecureTextEntry=YES` 軸で透明（alpha=1, hidden=NO, clear 背景/文字/tint, 非空 text, 空 inputView, 非操作）のまま
  前面/背面/複数/1x1、既知の window/root secure canvas 階層、キャンバス layer の secure canvas/field layer/subview 移設、
  `window.layer.mask` を構成可能。適用は undo 優先・例外/respondsToSelector ガード付きで、解除時は層/mask/filters/field/
  firstResponder/key window を復元し `captureRestore`（`restore: ok=1 ...`）で検証。`overlay.status()`/`espStatus().capture`
  に方式・field 構成（frame/alpha/hidden/count/textLen/inputViewEmpty/firstResponder/windowKey）・hierarchy・mask・
  restore・`captureVerified=false`・note を出力。**`captureProtected` は構成情報であり実証ではない**（夜の実機で
  iPad 画面録画＋スクショ＋物理表示の 3 点判定）。KnivesESP は検知崩落（直近 resolved >=4 → 現在 <=2、self/py/cam living）で
  キャッシュ/space を再スキャンし、戻れば同一 tick で継続、戻らなければ 1.6 秒クールダウン＋指数バックオフで再試行。
  `dictEntries` に 2 秒 TTL＋異常ヘッダ短 TTL＋scanSeq、`updateSpace` の NULL slot で stale pointer を破棄、
  `espStatus().detect` に recovery 診断、`py` に dict entries/cache 診断を追加。KnivesESP **v1.1.14**、`esp-repo`/
  `default_source.json` を 1.1.14 に更新（`packages/com.34306.knivesesp-1.1.14.json`、Sources UPDATE で JS 反映・
  ネイティブ capture 変更は新 IPA が必要）。ホストテスト **299 checks PASS**。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53074519918>（`success`、build 2m56s、`macos-26-intel` / Xcode SDK 26.5、
  commit `7774994`）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,805,075 bytes**、SHA256
  **`db0dbb1329c3431c3f17831c48143cf4d85626c64acbbd8357c5cebe4dddc5ef`**（fat `arm64e + arm64e.x1`、`FAT CHECK OK` /
  `SYMBOL CHECK OK`）。生成 ScriptCanvas assembly は CI artifact と同期済み。詳細・夜の実機検証手順は
  [ESP_FIXES16.md](ESP_FIXES16.md) を参照。**実機確認は Breaker / オーナーが夜に実施（未検証）**。
- **Fixes17（背景で描画されない重大バグ修正：silent CADisplayLink → timer fallback / JS recovery 悪循環防止 / KnivesESP v1.1.15）**:
  fixes16 IPA 実機でゲーム前面・jinsb バックグラウンド時に ESP が一切描画されなかった原因は、(1) fixes14 の driver 改修で
  silent CADisplayLink を recreate し続け creation 失敗 3 回まで timer に落ちなかったこと、(2) CADisplayLink の登録が
  SpringBoard の main run loop / `NSRunLoopCommonModes` 実定数ではなく app 側の値になっていたこと、(3) JS が native 未 tick
  状態（fps=0, ops=0, lastTickAgeMs=-1, 初期 renderRotation=0）を stale と誤判定し `recoverOverlay` を 1.5 秒ごとに
  連発したこと。native は silent 判定 1 秒→recreate 1 回→即 timer fallback（`CADisplayLink silent (background?)`）、
  timer 中の CADisplayLink probe は timer を止めず実 tick 時のみ昇格、run loop は remote bridge で SpringBoard main +
  `NSRunLoopCommonModes` に登録（proxy addToRunLoop はフォールバック）。JS は `nativeTickedFromStatus` で未 tick の
  stale 判定を禁止し、`recoverOverlay` に指数 backoff（1.5→15 秒）を追加。診断は `overlay.status()` の
  `displayLinkTicks/displayLinkProbe/displayLinkSilentRecreates/lastLinkTickAgeMs/driverFallbackCount/driverRunloop`、
  `espStatus().render/draw` の `nativeStarted/recoverStreak/recoverBackoffMs` 等、5 秒ログの `dlTicks/fb/probe`。
  KnivesESP **v1.1.15**、`esp-repo`/`default_source.json` を 1.1.15 に更新（`packages/com.34306.knivesesp-1.1.15.json`。
  driver 修正は新 IPA が必要）。ホストテスト **307 checks PASS**。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53139924548>（`success`、build 2m46s、`macos-26-intel` / Xcode SDK 26.5、
  commit `b272ce7`）。Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,810,201 bytes**、SHA256
  **`a7c3df4fd2115c33cd3f4616ff6dcfc0f0b4065dca1ce33d106dfbbe484820e9`**（fat `arm64e + arm64e.x1`、`FAT CHECK OK` /
  `SYMBOL CHECK OK`）。生成 ScriptCanvas assembly は CI artifact と同期済み。詳細・実機確認手順は
  [ESP_FIXES17.md](ESP_FIXES17.md) を参照。**実機確認は Breaker / オーナーが夜に実施（未検証）**。
- **Fixes18（描画を WKWebView Canvas 安定60fpsに復帰・メモリ参照非同期＋常に最新scene / KnivesESP v1.1.16・TouchGuard合流）**:
  fixes17 IPA 実機で `espStatus()`/`overlay.title()` は最新（avatars 18, fps 60, dfps 29）なのに表示レイヤーだけが数秒〜
  数十秒前の古いシーンのまま（stats `0 players` / progress `avatars 1` 等）になる重大バグを修正。原因は fixes12 の
  zero-copy persist CGImage を同じポインタのまま `setContents:` し続け CA にキャッシュされたこと（native zero-copy
  修正タスクは停止）。オーナー方針で描画は pre-fixes11 の **WKWebView Canvas（既定・60fps上限・rAF）** に復帰し、
  native CoreGraphics renderer は実験用として残置（`overlay.setRendererMode`）。読み取りループ（updateHz 既定60・5〜120）と
  描画を非同期分離し、JS は publish を最大60Hz・最新sceneのみに間引き（updateHz>60では pending 上書き・coalesce）、
  native は `gLatestSceneJSON` 1個・evaluateJavaScript in-flight 1本・完了後最新1回送信（timeout 0.5s・世代ガード）、
  WebView は latestScene を上書きして毎 rAF 最新描画。`overlay.status()` は `mode=webview`/`driver=rAF`/`engine=
  latest-scene-coalesce`/`pushes`/`sends`/`coalesced`/`sceneSeq`/`last_scene_age_ms`/`loopHz`/`send_rtt_ms` 等を返し、
  `espStatus().render/draw/diag` も同診断を出力。`renderFps` は60上限、`updateHz` 既定60、NOTE 更新。TouchGuard 合流後は
  同一 IPA に ESP(Canvas) と TouchGuard を同梱し共存を host tests/実機手順で確認。KnivesESP **v1.1.16**、`esp-repo`/
  `default_source.json` を 1.1.16 に更新（`packages/com.34306.knivesesp-1.1.16.json`）。ホストテスト・CI run・IPA size/SHA256・
  生成 assembly は [ESP_FIXES18.md](ESP_FIXES18.md) を参照。TouchGuard 合流後の CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53143951352> は `success`（build 3m11s、ホストテスト **397 checks PASS**、
  commit `7341139`）。Release `mcp-overlay-latest` の IPA は **4,206,713 bytes**、SHA256
  **`895e2ea18069cbdc10c626253355fc2668082461468c959ce2ac97f0d6a170d9`**（ESP(Canvas)+TouchGuard 同梱、
  `FAT CHECK OK` / `SYMBOL CHECK OK`）。**実機確認は Breaker / オーナーが夜に実施（未検証）**。
- **Fixes19（Canvas 約2秒周期0.5秒停止の修正 / KnivesESP v1.1.17・TouchGuard合流）**: fixes18 IPA 実機で約2秒ごとに
  約0.5秒 scene 更新が届かない重大バグ（`send_timeouts` 75→103、recvGaps 541/517/499ms、rAF 60fps 継続）を修正。
  原因は `sc_webview_send_latest()` の `evaluateJavaScript:completionHandler:` 完了待ち（`gSendInFlight`/0.5s timeout）。
  native は completion 待ちを廃止し `completionHandler:nil` で最新 pending scene 1個を最大60Hz（15ms スロット、
  早着時は `dispatch_after` で次スロットへ serial ガード付き flush、pending 上書き coalesce）送信。`sendEngine=
  latest-60hz-nil-completion`, `scheduled`, `delayedSends`, `sendMinIntervalMs=15`, `inFlight=false`, `send_timeouts=0`。
  KnivesESP v1.1.17 は renderer 判定を `overlay.status()` fallback 付きで確実化し、**WebView は常に
  `overlay.eval('window.__frame(...);')` 直送**（latency hotfix 正式取り込み、evalSceneSends 追跡）＋失敗時 `overlay.draw`
  fallback、非 WebView は `overlay.draw`。【性能】NOTE に完了待ち廃止・予測・即描画を追記。TouchGuard 録画修正
  （`3a53d4b`/`da2d94e`）+ JS 1.0.1 と同一 IPA に同梱し共存確認。CI run
  <https://github.com/shafuneko/jinsb/actions/runs/53149092019> は `success`（build 2m54s、ホストテスト **465 checks PASS**、
  commit `843df79`）、Release `mcp-overlay-latest` の IPA は **4,249,042 bytes**、SHA256
  **`34893d0e198b5afe1418d10c89b56863454c6c5151f88704824061fa22d0c26b`**（`FAT CHECK OK` / `SYMBOL CHECK OK`、
  raw esp-repo は KnivesESP 1.1.17 + TouchGuard JS 1.0.1）。詳細・実機手順は [ESP_FIXES19.md](ESP_FIXES19.md)。
  **追加（latency/prediction）**: WebView は常に `overlay.eval(window.__frame(...))` 直送（完了待ちなし・evalSceneSends追跡）、
  publish は読み取り tick ごと（15ms間引き撤廃・latest上書き）、worldStride は画面内/80m未満=1、HTML `__frame` は即
  `renderNow`（4ms以内スキップ・rAF継続）。速度予測 `predictionMs` 0〜80 既定35（0=OFF）: カメラ origin 速度 EMA + SO(3)
  角速度外挿（12rad/s・lead角0.45rad clamp、正規化）と画面内/近距離(<80m)の敵速度 EMA（30m/s・3m clamp、テレポート/停止
  リセット）を `w2s`/`buildEntityVisual` 投影のみに適用（rawは距離/検証用、flag430=1/切替/無効でリセット）。diagnostics
  `predictMs/predictEnabled/prediction/cam.predicted/entities[].predWorld`、5秒ログ `pred=`。TouchGuard 録画修正+JS 1.0.1
  同梱。詳細・実機手順は [ESP_FIXES19.md](ESP_FIXES19.md)。
- **上流 jinsb 2.6.0 取り込み（fixes17 ベース + fixes18 続く）**: merge commit `2f96aa4`（parents `95b7b3d` + upstream
  tag `2.6.0` `388ee8c`、`31eaece` 2.3.0 から 25 commits / 77 files）。上流の Sources 検索・Updates / Update All・64MB
  index、`setPref()` + Shortcuts「Change Tweak Setting」、Tweaks 画面整理、LastCall、KeepRunning（既定 OFF）、
  SpringBoard resident script engine（`resident.js` / `stay.json`）を取り込み。**fork 方針**: resident は built-in の
  `stay.js` 持ち tweak（2nd / NetHUD / ClipLog / RealActionButton / Themes）のみ。KnivesESP と Sources/MCP の source
  script は `mem.*` / `overlay.*` / ScriptCanvas と MCP `script_*` / live reload のため jinsb の永続スクリプトエンジン
  に残す（`start()` は resident を試さない、`script_adopt` は built-in のみ adopt）。`kernel_busy()` は永続 KRW も busy
  扱いにして KeepRunning の exit/再起動と socket carrier が競合しないようにした。詳細・ファイル別競合解消・リスク・
  夜の実機チェックリストは [ESP_UPSTREAM_260.md](ESP_UPSTREAM_260.md)。マージコミットの push 時 CI run `53141680869` は
  直後に push された fixes18 (`b2a5cbd`) により concurrency cancel（cancel 時点の xcodebuild は `BUILD SUCCEEDED`）だが、
  一時 branch + `workflow_dispatch` (`publish=false`) の merge-only CI run `53142712050` は **success**（merge-only IPA
  4,081,024 bytes / SHA256 `b4a9d56c156a3fa6cd402d7e20c92d3b59c3d46dc7d33bf1df7f12f944ae9288`）。
  fixes18 を含む CI run <https://github.com/shafuneko/jinsb/actions/runs/53141980335> は `success`（Host tests 316 PASS、
  `FAT CHECK OK` / `SYMBOL CHECK OK`）、Release `mcp-overlay-latest` 更新済み（`b2a5cbd` ビルド: `jinsb-mcp-overlay-unsigned.ipa`
  **4,085,156 bytes**、SHA256 **`ee0d7925a429e9700dd20162d10e239ef7f8aa7b842451251c2a623465e5e99d`**）。
- **途中ビルド（参考）**: `373f74e`（run <https://github.com/shafuneko/jinsb/actions/runs/52996138670>、SHA256
  `4f861011f958c134a1bd58c787de477b69047eec2b205e0d7e8bc73f0f0c5ea4`）と、監査前 `80848aa`
  （run 52985513834、SHA256 `68c9e1f8db4f8893784182982c2bb6242828e7cf5d8f6fa605954e78317eec5e`）。
  いずれも `ESP_REVIEW.md` の最終修正（`cea7ded`）を含まないため、実機では **`cea7ded` の IPA** を使う。
- IPA 成果物: `jinsb-mcp-overlay-unsigned.ipa`（Release `mcp-overlay-latest`）、fat `arm64e + arm64e.x1`。
  SHA256 / run URL は Release ノートと上記に記載。
- シンボル検査: `_overlay_hud_show _overlay_hud_commit _esp_demo_handle _esp_demo_status _script_canvas_show
  _script_canvas_draw_json _script_canvas_orientation _script_canvas_status _script_canvas_reset
  _script_control_load _script_control_eval _script_control_status _script_control_stop`。

---

## 8. 既知の制限・未解決点

- **実機未確認（2026-12-31 時点）**: 本ブランチの IPA はまだ端末に未インストール。監査・修正・ホストテストは
  実機なしで行っており、`ESP_REVIEW.md` の「実機確認待ち」項目（viewport 402×874×3、`overlay.orientation()` の
  `source`/向き、実試合の描画位置、HP/名前、チームパレット等）はオーナー帰宅後の Breaker が確認する。
  特に旧 `ScriptCanvas.m` の UI orientation 写像の左右反転は監査で修正済みだが、修正後 IPA での実機確認は未実施。
- **HP / 名前 / faction は asiocore property chain で読む実装済み（ESP_FIXES2.md）**。実機ライブの値・動的更新・
  tag2 文字列デコードの最終確認は Breaker が行う。`CombatAvatar` 以外のクラスで map が取れない場合は fail-safe（-1/空）。
  bot は型名と class dict の `IsRobot`/`IsBattleRoyalRobot` で判定するが、`is_human_robot` は property のため
  外部読みでは評価しない。`is_in_team` が読めない個体は `inTeamKnown=false` として敵扱いで表示する。
- **ワールド単位はメートル相当と仮定**（`WORLD_TO_M=1.0`）。実機の距離表示・`maxDistance` が合わない場合は定数を修正して
  MCP/Sources で更新。
- **ボーン名の対応**は `biped Head/Neck/Pelvis/UpperArm/ForeArm/Hand/Thigh/Calf/Foot` + 頭の `FACIAL_head` 別名 +
  頭ボーン無し rig の neck+0.22m 推定（ESP_FIXES2.md §2）。スケルトン取得は entity component（`+0xa1` → `comps[idx]`）優先。
  実機の初回 skeleton ログ `[KnivesESP] skeleton bones=... head=... neck=... major=... names=[...]` を確認し、
  名前が違えば `pickBones()` を更新する。回転行列は列優先（`R*local+pos`、fluke 実機検証済み）。
  骨の index はキャラクタごとに違うため名前解決必須（実装済み、`boneMapCache` で binfo ptr ごとにキャッシュ）。
- `space.entities` の AOI 仕様上、遠距離の敵はクライアントに存在しない（表示されないのが正常）。
- **オーバーレイ/スクリプトのスレッド**: JS 実行・ScriptCanvas の WKWebView 操作・UIKit 呼び出しは既存 jinsb の
  流儀どおり `rl_tweak_queue()`（メインキューではない）上で行う。`overlay.title()` は WKWebView の
  `title` を tweak queue から読む（従来 EspDemo/OverlayHUD と同様のパターンだが、実機での安定性は要確認）。
- **`mem.*` は attach 済みターゲットのみ**: Breaker が Game 以外を attach している間は KnivesESP は読み取りを拒否する
  （progress に `[attached target is ..., not Game]`）。`attach` を Game に切り替えること。
- **`script_reload` の旧 hook**: 既存スクリプトエンジンの制約で、`hook()` を登録したスクリプトは停止後も
  パススルー用の JSContext を `retired` 配列に保持する（KnivesESP は hook を使わないため解放される）。
  また `onPrefs` ハンドラは `Prefs` 側に identifier 単位で追加されるため、同じ ID を多数回リロードすると
  弱参照が nil の旧ハンドラが残る（動作には影響しないが配列は増える）。
- **アプリ対象スクリプト（`"app"` 付き）には `mem`/`overlay` は公開されない**: `script_bind_mem_overlay` は
  SpringBoard ビルド（`#ifndef RL_APP_ENGINE`）のみ。KnivesESP は SpringBoard 対象。
- `overlay.draw(scene)` は 64 KiB 上限・backpressure drop あり（`script_status.overlay.dropped`）。閾値は EWMA 80ms
  （通常 ~0.5ms）、drop ごとに EWMA 減衰・0.75s ごとに probe 送信のため**永久 drop しない**（ESP_FIXES2.md §1）。
  `script_status.overlay` に `last_send_ms/last_send_age_ms/last_drop_reason/backpressured/probe_sends/...` を出す。
  `maxEntities` 24 体 + ボーン 6 polyline/体で約 10〜25 KiB。64 体近く設定するとシーン上限に近づく。
- スクリプトの無限ループは JSContext 側で中断できない（`script_eval` は 10 秒でタイムアウトを返すが JS は走り続ける）。
  `script_load` で別スクリプトに差し替えると旧コンテキストは破棄される。
- ゲームプロセスが再起動した場合は MCP の attach をやり直す（KnivesESP は `attachedPid`/`attachedName` を 2 秒毎に確認し、
  `_PyRuntime` cookie 検証と `mem.module(pid, "/Game")`（5 秒キャッシュ）で base を再解決する）。
  KRW セッション自体は Log タブの **Start KRW**（Game を自動 attach）または MCP `run_exploit` が必要。
- スリープ/バックグラウンドではタイマーが止まり、復帰後に再開（`onSwitch`/tick で overlay 表示を再確認）。
- `ready_made()` は KnivesESP を既定 OFF でインストールする。既存 `mcp:true` のインストール済みは上書きしない。
- `overlay.loadHTML()` を使うカスタムレンダラはスクリプト側で `overlay.eval()` により描画する（内蔵プリミティブは不要）。
- EspDemo / HUD API / MCP メモリツールは従来どおり。ログ既定 info では `read_memory`/`get_value`/`tools/call` の行は出ないため、
  デバッグ時は `run_action loglevel debug` を使う。
