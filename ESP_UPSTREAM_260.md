# 上流 jinsb 2.6.0 (`388ee8c`) の `esp` への取り込みレポート

## 概要

- fork: `shafuneko/jinsb`
- 取り込み元: upstream tag **`2.6.0`** = `388ee8c595b944d7ebfc4193faa67a1845eb02a7`（`upstream/main`、2.3.0 `31eaece` から 25 commits・77 files・+28,677 / -20,069）
- 取り込み先: `esp` 作業開始点 = `origin/esp` `95b7b3d`（fixes17）。作業ツリーは新規 branch `shafuneko/esp-260` を `origin/esp` から作成
- **マージコミット**: `2f96aa472a24a50cc6680599cd5f5c9a3f2d1035`（parents: `95b7b3d` + `388ee8c`、`--no-ff`、履歴保持）
- push: `origin/esp` `95b7b3d` → `2f96aa4`（force push なし）
- **後続コミット（他ワーカーによる fixes18）**: `b2a5cbd` が `2f96aa4` の直上に push された（`fixes18: present a NEW CGImage per frame ... KnivesESP v1.1.16`）。本レポートのマージ内容は `2f96aa4` に含まれ、現在の `origin/esp` は `b2a5cbd`。fixes18 自体は本タスクの変更ではない。
- **マージコミット単体の CI**: 一時 branch `shafuneko/esp-260-merge`（`2f96aa4`）を push し、`workflow_dispatch`（`publish=false`、`macos-26-intel`）を実行 → **run `53142712050` success（1m40s、BUILD SUCCEEDED / FAT CHECK OK / SYMBOL CHECK OK、Host tests 314 PASS）**。merge-only IPA artifact は **4,081,024 bytes**、SHA256 **`b4a9d56c156a3fa6cd402d7e20c92d3b59c3d46dc7d33bf1df7f12f944ae9288`**（一時 branch は実行後に削除、Release は上書きしていない）。
- 実機 MCP は未使用（オフライン改修・ホストテスト・CI のみ）。

## 取り込んだ上流コミット範囲（`31eaece..388ee8c`、25 commits）

```
5ef5847 Refactor opacity scaling in LabelFade tweak
a1c43a9 Name the tweak when a call crashes SpringBoard
2d9e982 Merge 2.3.0
9c660c8 Sources: updates and Update All; log and settings fixes
c2a194a Tweaks: what is on comes first, the rest in a list that opens
3b22eec Copy or share the address of a source
4f4819c Run script tweaks inside SpringBoard so they survive jinsb closing
8e37425 2nd, NetHUD, RealActionButton, Themes: keep running without jinsb
cfacc20 ClipLog: keep running without jinsb
6ecf393 Settings: keep jinsb running and bring it back after a respring
7da18b5 KeyboardStyle: accept a keyboard process whose thread carries a debug flag (#108); 2.3.1
4c5833d KeyboardStyle: the picture also covers the row of suggestions
f1e25e5 KeyboardStyle: keys work again with a picture or colour (#109); 2.3.2
f03159e Shortcuts action "Change Tweak Setting", and setPref() for scripts
e314d58 Atria: names hidden through the grid's own setting; 2nd: no change to the list while it is read; ClipLog: can save only when the list opens (#119)
bff8f7d Merge #107: tweaks stay when jinsb is closed
a6ac9ba Merge #53: LabelFade without a stored opacity
d25d5f0 Sources: the same source only once, the note of a tweak that is off (from #104 by Jond-ie); sliders show their decimals; ClipLog: the switch in the script version too
99cad32 runtime: support writing SpringBoard ivars and keep ivar lookup stable
d43604f MilkyWay: the keyboard works in a window (#67, #117; ...), buttons and name in line; 2.4.0
40e5972 Merge #112: Shortcuts action for a tweak's setting, setPref() for scripts
1095b83 Merge #104: updates and Update All, tidier Tweaks page, device and build in the log
bfe1645 Merge #103: a crash names the tweak, also for scripts that live in SpringBoard; ClipLog: iOS's paste question can be answered always or never (#119, #121)
671463e 2.5.0: ClipLog and Themes follow jinsb's folder after an update
388ee8c 2.6.0: search in sources and installed tweaks, large sources
```

主な新規ファイル: `jinsb/Resident.{h,m}`, `jinsb/resident.js`, `jinsb/stay.json`, `jinsb/KeepRunning.{h,m}`, `jinsb/KeepRules.h`, `jinsb/LastCall.{h,m}`, `jinsb/AppEngine/AE{1,2,3}_Resident.m`, `tweak_sources/{2nd,ClipLog,NetHUD,RealActionButton,Themes}/stay.js`, `tools/make_stay.py`。

## 競合解消方針（10ファイル）

事前の `git merge-tree` どおり content conflict は 10 ファイル。すべて fork の修正と上流の新機能を両立させた。

### 1. `jinsb/AppDelegate.m`
- fork の `MCP.h` / `AppLog.h` / `MemoryEngine.h` / `BackgroundKeeper.h` import、SIGTERM ハンドラ（`jinsb_background_keeper_stop` → `jinsb_engine_stop` → `rl_hooks_remove_all` → `app_log_flush` → `exit(0)`）、`applicationWillTerminate` の KRW クローズ・`[[JinsbMCP shared] startIfNeeded]`・signal setup を維持。
- upstream の `#import "KeepRunning.h"`、`keep_launched()`、`application:handleEventsForBackgroundURLSession:completionHandler:`（KeepRunning の background URL session 覚醒）を追加。

### 2. `jinsb/AppEngine/AppEngine1.h` / `AppEngine2.h` / `AppEngine3.h`（生成物）
- `python tools/make_app_engine.py` で再生成（マージ時点 3 engines / 256 names。fixes18 の `overlay.setPresentMode` 追加後は 258 names で再生成済み）。
- upstream 追加の `rl_resident_*` / `script_adopt` / `rl_protect` / `rl_gone_message` / `rl_guardian_*` と、fork の `script_control_*` / `script_canvas_*` / `script_reload` / `script_stop_instance` / `rl_keepalive_valid` 等を両方収録。改行は LF。

### 3. `jinsb/Bridge.h`
- fork の Socket carrier guardian API（`rl_guardian_available/set_calls/clear_calls`）と keepalive 検証 API（`rl_keepalive_valid/refresh/state`）を維持。
- upstream の `rl_gone_message` / `rl_gone_clear`（KeepRunning の再起動メッセージ）と `rl_protect`（他プロセスの RBS 保護）を追加。

### 4. `jinsb/Hook.m`
- fork の guardian リスト `g_dm_gone` / `g_guardian_list` / `g_guardian_trigger` と upstream の `g_dm_after`（`rl_gone_message`）を両立。`list_call(list, ...)` / `#define dm_call(...) list_call(g_dm_list, ...)` を採用。
- dead-man の process-exit `gone` 配列の順序を **master（dead-man）→ guardian trigger（socket carrier 復元）→ gone messages（最大 1.5 秒 sleep してから jinsb 再起動）** にした。upstream は gone messages を最後に置くが、fork では guardian が先に走る方が安全（KRW carrier の復元を再起動待ちで遅らせない）。`rl_gone_clear()` は `g_dm_after` のみ空にする。
- upstream の `class_replaceMethod` 採用（以前の run が残した alias を置き換える）はそのまま（fork はこの箇所を変更していない）。

### 5. `jinsb/Kernel.m`
- upstream の `kernel_session` 分割（`kernel_run` が `g_sessions` を数え、`kernel_busy()` を公開）を採用。
- fork の `kernel_session_lock()` / `kernel_session_unlock()`（bootstrap `kernel_run` と永続 KRW `jinsb_engine_start/stop` の直列化）、`krw_set_inject_phase(YES/NO)`、footprint ログ、`[KS]` ログ、早期 return の unlock を保持。`static int kernel_session(...)` の直頭で lock する形に統合。
- **fork 追加**: `kernel_busy()` は `g_sessions || jinsb_engine_running()` を返す（`MemoryEngine.h` を import）。KeepRunning の `springboard_ended` / `keep_restart` が、永続 KRW セッション（socket carrier）を開いたまま `exit(0)` / 再起動しないようにするため。

### 6. `jinsb/Script.m`
- import を統合: fork の `ScriptCanvas.h` / `MemoryEngine.h` + upstream の `Resident.h` / `LastCall.h` / `sys/socket.h` / `ifaddrs.h` / `notify.h`。
- upstream 追加の `js_send`（LastCall 記録・遅延ログ・`rl_refused` ガード）、`setPref()` / `traffic()` / `post()` プレリュードと `__setPref` / `__post` / `__traffic` バインディングを採用。
- fork 拡張の `script_bind_mem_overlay()`（`mem.*`、`overlay.*`、`scriptLength` / `lastError` / `timers` / `startedAt`、4ms `every()` 下限、`maxFps`）と、`script_control_load/eval/status/stop` / `script_reload` / `script_stop_instance` をすべて保持。
- **fork 方針（最重要）**: `start()` から upstream の `rl_resident_start(identifier, script)` への分岐を**入れない**。Sources / MCP の source script（KnivesESP を含む）は従来どおり jinsb 内の永続スクリプトエンジン（= `mem.*` / `overlay.*` / ScriptCanvas と MCP `script_*` が使えるエンジン）で動かす。`script_adopt()` は built-in の `stay.js` 持ち tweak（2nd, NetHUD, ClipLog, RealActionButton, Themes）だけを resident 対象として adopt し、以前のビルドが target に残した source script は `stopOthers` で止める。`script_stop_instance()` は resident tweak なら `rl_resident_stop()` を使う。
- `script_set_active` / `script_is_loaded` / `script_is_running` / `script_eval`（`@` prefix の resident eval）は upstream の resident 対応を保持（resident になるのは built-in のみ）。

### 7. `jinsb/Sources.m`
- upstream の 64MB index (`kMaxIndex = 64 * 1024 * 1024`)、`apply_index(NSDictionary *)` / `json()` 厳密パース、検索 (`sources_search` / `sources_match` / `sources_words`)、更新検出 (`sources_updates`)、Update All (`sources_update_all`)、`sources_waiting`、重複ソース正規化、非同期ログ等を採用。
- fork の `ready_made()`（`auto:true` の KnivesESP を自動インストール、`tweak.` 既定 OFF、`mcp:true` は上書きしない）、`sources_store_script_package()`、`sources_prefs_schema` 連携を保持。
- `sources_install` の競合は両立: upstream の `old` / `sources_waiting()` 管理を残しつつ、fork の live hot-reload（実行中なら `script_reload(identifier, scriptText)`、失敗時は switch OFF、成功時は waiting から除去）を優先。`"app"` 付きスクリプトは従来どおり `tweak_script_set_active` 経路（旧版が動き続ける場合は waiting に残す）。非 app スクリプトで未実行の場合は新規起動して waiting から除去。

### 8. `jinsb/ViewController.m`
- import 統合（fork の MCP / MemoryEngine / AppLog / BackgroundKeeper / CarrierGuardian + upstream の KeepRunning / Resident / Sources / LastCall）。
- Settings: upstream の 3 section（一般 / Keep running / Tweaks from sources）を採用し、fork の「バックグラウンド維持」（位置情報（推奨）/オーディオ/なし）を一般 section の 3 行目に統合。footer は fork の説明 + upstream の KeepRunning / App Refresh 説明を統合し、section 2 の footer は fork の実態（source script は jinsb の永続エンジン、`Stay without jinsb` は built-in stay.js 用）に合わせて書き換え。
- MainViewController ivar 統合: fork の `_mcpView` / `_startButton` / `_stopButton` / `_krwStarting` + upstream の `_crashed` / `_crashCall` / `_ended`。
- fork の `viewDidLayoutSubviews` / MCP ヘッダ更新 / `reattachGame` / `startEngine` / `stopEngine` / `refresh` を維持。upstream の `viewDidAppear` / `showCrash` / スクロール中はログ更新を止める `reading` ガード / `viewDidDisappear` を追加（`refresh` は MCP ヘッダとログの両方を更新、ログだけ `reading` で抑止）。
- `respring`: `settled(); keep_stopping(); last_call_stop((int)g_inj_sbpid); carrier_guardian_emergency_restore(); respring_present(self);` に統合（KeepRunning の「Respring で off」+ LastCall 記録停止 + fork の guardian emergency restore）。
- `inject`: fork の `jinsb_inject_now()` 経路を維持。`keep_injecting(!g_unasked)` / `g_unasked` / `settled()` / 60 秒後の `if (inj_target_alive()) settled()` / "Start again" (`keep_restart`) / upstream のログ分岐を採用。`keep_injected()` は `jinsb_inject_now()` 成功時に呼ぶよう移動（MCP `run_action inject` でも KeepRunning が働くように）。
- `inject_in_background_until`（KeepRunning と Shortcuts 共用、`g_inj_latest` 期限、`g_unasked`）を採用。

### 9. その他 auto-merge された主要ファイルの確認
- `jinsb/Bridge.m`: upstream の `rl_start` 内 `script_adopt()` と `rl_protect` / `rl_keepalive_refresh` 系、fork の `rl_plain_proxy` / `twin_methods` 失敗ログ / `rl_keepalive_valid` / `keep_valid` を両立。`rl_start` は fork の構造を維持。
- `jinsb/Pump.m`: upstream の SpringBoard 終了検出（`pump_run` の `g_pumpA` 終了チェック）を採用。fork 変更なし。
- `jinsb/Inject.m`: upstream の `0x800060` (AST_DEBUG_ASSERT 対応, InputUI #108) を採用。fork の変更は保持。
- `jinsb/TweakRT.m`: upstream の `rl_tweak_switched` / `stays()` / `rl_setIvarObject` / ivar offset 安定化 / 128/1024 文字制限を採用。fork はこのファイルを変更していない。
- `jinsb/Prefs.m` / `Prefs.h`: upstream の ClipLog `late`/`allow`、`prefs_switches()` を追加。fork の `EspDemo` schema、`prefs_schema` の source prefs fallback、`prefs_keep_copy` を保持。
- `jinsb/AppInject.m` / `AppInject.h`: upstream の `KeepRunning` 連携（`app_each_running` / `app_is_entering` / `keep_app_entered` / `UITextView` キーボード試験 / `tweak_script_is_loaded`）を採用。
- `jinsb/PrefsUI.m` / `SourcesUI.m` / `AppsUI.m` / `Shortcuts.swift` / `jinsb-Bridging-Header.h` / `Respring.m` / `SceneDelegate.m` / `Cmd.m` / `KeyboardStyle.m` / `jinsb.xcodeproj/project.pbxproj`: upstream 変更をそのまま採用（fork はこの範囲を変更していない）。`project.pbxproj` は `MARKETING_VERSION = 2.6.0`（2 箇所）。PBXFileSystemSynchronizedRootGroup のため新規 `.m` / `resident.js` / `stay.json` は自動で target に入る。
- `jinsb/MCP.m`: fork 独自ファイル。upstream との競合はないが、KeepRunning 併存のため `#import "KeepRunning.h"` / `LastCall.h` と最小フックを追加: `run_action inject` で `keep_injecting(YES)`、成功時 60 秒後に `keep_settled()`、`run_action respring` で `keep_stopping()` + `last_call_stop()`。`jinsb_status.app` に `base: "upstream jinsb 2.6.0 (388ee8c)"` / `fork: "fixes17 (KnivesESP v1.1.15)"` を追加（fixes18 以降は KnivesESP 1.1.16 が同梱）。既存の MCP ツール・script_*・MemoryEngine・HUD/EspDemo は不変。
- `jinsb/default_source.json`: `tools/make_source.py source --inline` で再生成。上流の LabelFade 変更を反映しつつ、KnivesESP 1.1.15 `auto:true` + esp-repo 同梱を維持（fixes18 で 1.1.16 に更新済み）。`esp-repo` は `--only com.34306.knivesesp` で再生成し KnivesESP のみ。
- `jinsb/stay.json`: `tools/make_stay.py` で再生成（`resident.js` と 5 つの `stay.js` を同梱）。CI でも生成・差分検査するよう workflow を更新。
- `README.md`: upstream の Tweaks 表・Keeping the tweaks running 節を統合しつつ、fork の実態（source script は jinsb 永続エンジン、resident は built-in stay.js のみ、KnivesESP v1.1.15/1.1.16、2.6.0 ベース）に修正。
- `.github/workflows/mcp-overlay.yml`: `tools/make_stay.py` 実行と `jinsb/stay.json` 差分検査を追加、paths-ignore に `ESP_UPSTREAM_260.md`、Release ノートに「Version: jinsb 2.6.0 base + fork fixes17」と 2.6.0 取り込み内容・fork 方針を追記（publish step は 20,032 chars で GitHub 21,000 char 制限内に収めた）。
- 上流が変更した tweak の生成 assembly（2nd / Atria / ClipLog / MilkyWay / 新規 MilkyWay_MWKeyboard 等）は上流のコミット済み `.s` をそのまま取り込み。`OverlayHUD` / `EspDemo` / `ScriptCanvas` の `.s` は CI が `add_tweak.sh` で再生成・artifact 出力（fixes18 の ScriptCanvas 変更も CI で再生成済み）。

## fork 機能の保持確認

- **ESP**: KnivesESP v1.1.15（fixes18 で v1.1.16）の `source/tweaks/KnivesESP/*`、`esp-repo`、`jinsb/default_source.json` の `auto:true` を維持。native ScriptCanvas（CoreGraphics renderer、shared memory、SpringBoard/timer displaylink fallback、captureProtection matrix、orientation、touch passthrough、fixes18 per-frame new CGImage）を維持。EspDemo / OverlayHUD、MCP `script_load/script_eval/script_status/script_stop`、Sources installed package prefs sync、永続スクリプトエンジン（`Script.m` の fork 拡張）を維持。
- **KRW/MemoryEngine**: `jinsb/MemoryEngine.*`、socket carrier + SpringBoard CarrierGuardian、ANE inject phase（`krw_set_inject_phase`）、Location BackgroundKeeper/keepalive、Game stale attach 検証 + auto-reattach、`run_exploit/stop_exploit`、`Kernel.m`/`Hook.m` の dead-man/respring/panic 対策を維持。KeepRunning と KRW の同時動作では `kernel_busy()` が永続セッションも busy 扱い。
- **MCP**: `jinsb/MCP.m`、`tools/mcp_smoke.py`、`tools/check_symbols.py`、CI workflow の esp 向けビルド / Resign/unsigned IPA / Release `mcp-overlay-latest` / esp-repo 再生成を維持（CI のシンボル検査 13 シンボルも成功）。
- **docs**: `ESP.md`、`MCP.md`、`README.md`、`ESP_FIXES*.md` を維持し、本レポートを追加。`ESP.md` / `MCP.md` に上流 2.6.0 マージの追記を入れた。

## 上流新機能の採用 / 不採用と理由

| 機能 | 扱い | 理由 |
|---|---|---|
| Sources 検索（全 source / 単一 / 導入済み）、Updates / Update All、64 MB source index | **採用** | fork の Sources 修正（auto-install、prefs schema、live script_reload、Store package）と両立。`sources_install` は live reload を優先し、旧版待ち (`sources_waiting`) は app script / resident 用に残した。 |
| `setPref()` スクリプト API、`traffic()` / `post()`、Shortcuts "Change Tweak Setting" | **採用** | `Script.m` の fork バインディング（`mem.*`/`overlay.*`）と共存。`prefs_switches()` を追加。 |
| Tweaks 画面整理（On/Off 分け、Search、Turn All Off/On） | **採用** | upstream の `PrefsUI.m` をそのまま採用。source script のスイッチは `tweak_script_set_active`、built-in は `rl_tweak_switched` 経由。 |
| MilkyWay keyboard window、ClipLog / Themes / KeyboardStyle / Atria / 2nd / NetHUD / LabelFade 更新 | **採用** | 上流コミット済み `.s` とソースを取り込み。 |
| LastCall（クラッシュした tweak 名の記録・SpringBoard resident 版） | **採用** | `LastCall.m` / `ViewController` の crash alert / `Script.m` の `js_send` 記録を統合。 |
| KeepRunning（「Keep the tweaks running」「Also after a restart」「Apps with tweaks cannot be swiped away」） | **採用（opt-in、既定 OFF）** | 上流の仕組みを採用。MCP `run_action inject/respring` からも記録するようフックを追加。KRW 永続セッション中は `kernel_busy()` が true になり `exit`/再起動しない。 |
| Resident script engine（`resident.js` / `stay.json` / `TweakRT.m` の `stays()`） | **採用（built-in stay.js tweak のみ）** | 2nd / NetHUD / ClipLog / RealActionButton / Themes は `stay.js` を持ち、resident で jinsb を閉じても生存できる（失敗時は従来の compiled constructor にフォールバック）。`Stay without jinsb` を OFF にすれば compiled のみになる。 |
| Resident engine を **source script（KnivesESP / Sources の script / MCP script_load）** に適用 | **不採用** | `resident.js` のスコープには fork の `mem.*` / `overlay.*` / ScriptCanvas API がなく、途中まで hook して失敗すると SpringBoard 側に不要な hook が残るリスクがある。KnivesESP は jinsb の永続スクリプトエンジン（`mem.*` / `overlay.*`）で動く設計で、MCP `script_load/eval/status/stop` と live reload もそのエンジンを制御する。source script は常に jinsb エンジンで実行し、jinsb を閉じると停止する（KeepRunning を ON にすれば jinsb 自体が生存）。 |
| 上流の「更新後、旧版は jinsb を閉じるまで動く」 | **一部不採用（source script は live reload）** | 非 app の source script は fork の `script_reload` で即時差し替え（KnivesESP の Sources 更新を再起動不要にする既存仕様を維持）。app script と resident tweak には upstream の waiting 表示を残した。 |
| 上流の「source script も resident で生き残る」説明文（README/Settings） | **不採用（fork 向けに修正）** | 実態と異なるため README / Settings footer / Release ノートを fork の挙動に合わせて書き換え。 |

## リスクと注意点（特に resident script と KnivesESP / overlay / KRW）

1. **Resident engine が SpringBoard 内で動くこと自体のリスク**
   - 既定で 2nd / NetHUD が ON のため、新規インストール後の初回 Inject で SpringBoard 内に JavaScriptCore VM / JSContext / TouchML ロード + 実行時プロトコル生成 + `resident.js` 実行が行われる（offline の初回実機確認が必要）。TouchML のカテゴリは Resident.m が 4 メソッドを元に戻すが、iOS 27.2.1 実機で 2nd / NetHUD の表示・安定性を要確認。
   - resident.js の hook は jinsb の bridge Hook とは別レイヤー（SpringBoard 内で完結）。fork の dead-man / CarrierGuardian / KeepRunning は resident の hook を管理しない。2nd / NetHUD は jinsb の bridge hook を使わないため競合は想定されないが、他 tweak と同一 selector を hook する場合は swizzle 順序が従来と変わり得る。問題時は Settings →「Stay without jinsb」OFF（`scriptsResident=false`）で compiled 実行に戻せる。
   - 初回 Inject で SpringBoard が respring する場合は、jinsb を開いて（Inject せず）Settings の「Stay without jinsb」を OFF にしてから再度 Inject することで切り分け可能。
2. **KnivesESP / MCP 永続エンジンと resident の分離**
   - KnivesESP と Sources/MCP の source script は `start()` で resident を一切試さないため、jinsb 内エンジンで従来どおり `mem.*` / `overlay.*` / `script_canvas_*` が使える。`script_adopt()` も built-in のみ adopt し、source script は resident engine の `stopOthers` 対象になる。
   - `rl_start()` は `script_adopt()` → `rl_tweaks_start()` の順で呼ぶ。`rl_tweaks_start()` 内で built-in の `stays()` が初めて resident engine を構築する。source script の `script_start_all()` はその後 fork エンジンで開始する。
   - jinsb を閉じた場合: built-in resident tweak は残るが、KnivesESP は jinsb のタイマー/overlay 呼び出しが止まる（従来どおり）。KeepRunning を ON にしている場合は jinsb がバックグラウンドで生存し続ける（KRW セッション中は特に注意）。
3. **KRW / CarrierGuardian / KeepRunning の相互作用**
   - `kernel_busy()` が永続 KRW セッション中も true を返すため、KeepRunning の `springboard_ended` は KRW オープン中は `exit(0)` しない。SpringBoard が終了した後に KRW を閉じると、次の 1 秒 tick で `springboard_ended` が走り `ask(kSoon, 12)` → `exit(0)` → nsurlsessiond 経由で再起動を試みる。KRW オープン中に jinsb が強制終了される従来の sbflush リスクは残る（Stop KRW を先に行う）。
   - `gone` 配列の順序を guardian → gone messages にしたため、KeepRunning の「アプリ終了後に SpringBoard が jinsb を再起動」メッセージ（1.5 秒 sleep）より先に CarrierGuardian が socket carrier を復元する。ただし gone messages 自体は `rl_gone_message` の設計上、SpringBoard がアプリ終了を検知してから 1.5 秒後に main thread で `launchApplicationWithIdentifier:suspended:` を呼ぶ。
   - KeepRunning の有効化は「Inject の自動再実行」を伴うため、既存の `KeepRules.h`（unsettled / 1 時間 4 回 / restart 1 回）の制限がかかる。MCP `run_action inject` / `respring` も記録を更新するようになったため、MCP 経由の操作でも自動再起動の抑止が働く。
4. **Sources 更新（live reload）と waiting**
   - `sources_install` は非 app の実行中スクリプトを `script_reload` で即時差し替えする。構文/実行時エラー時はスイッチを OFF にし、壊れたパッケージを有効のまま残さない。`onPrefs` の弱参照が旧コンテキスト分だけ残る既存制限は変わらない。
   - `Update All` 中に複数 tweak がある場合、それぞれが queue 上で live reload / waiting 更新される。`SourcesUI` の waiting 表示は app script / resident tweak 用。
5. **バージョン/Release**
   - App の `MARKETING_VERSION` は上流に合わせて `2.6.0`。`jinsb_status.app` に `base` / `fork` を追加し、起動ログにも `base: upstream jinsb 2.6.0 (388ee8c) + fork fixes17 (KnivesESP v1.1.15)` を出す（fixes18 以降は KnivesESP 1.1.16 が同梱）。Release ノートも `Version: jinsb 2.6.0 base + fork fixes17` を明記。
6. **CI / 並行 push**
   - マージコミット `2f96aa4` の push 時 CI run `53141680869` は、fixes18 (`b2a5cbd`) が `esp` に push されたため concurrency で cancel された。ただし cancel 時点の artifact `xcodebuild.log` は `** BUILD SUCCEEDED **` に到達しており、Generate/Host tests も成功していた（パッケージ/Release 前に cancel）。
   - 改めて一時 branch を `2f96aa4` に切って `workflow_dispatch`（`publish=false`）を実行し、**merge-only CI run `53142712050` が success**（パッケージ・シンボル検査まで完了、merge-only IPA artifact 4,081,024 bytes / SHA256 `b4a9d56c156a3fa6cd402d7e20c92d3b59c3d46dc7d33bf1df7f12f944ae9288`）。一時 branch は削除済み。
   - fixes18 を含む `b2a5cbd` の CI run `53141980335` が success し、Release `mcp-overlay-latest` を更新した。したがって **Release にあるのは merge + fixes18 の IPA**（merge-only IPA は CI artifact のみで Release には置いていない）。

## 検証結果

- ホストテスト: `node tools/test_knivesesp.js` → **316 PASS / 0 FAIL**（fixes18 込みの最新 `esp` で実行。マージ直後の `2f96aa4` では新規追加チェック込みで **314 PASS / 0 FAIL**）。`node tools/test_knivesesp_mem.js` 単体起動 exit 0。
- `python tools/make_app_engine.py`: 3 engines / 258 names（fixes18 の `script_canvas_present_mode` / `script_canvas_set_present_mode` を反映して再生成）。
- `python tools/make_source.py source --inline jinsb/default_source.json` / `--only com.34306.knivesesp -o esp-repo` / `python tools/make_stay.py`: 実行後の差分なし（CI の `git diff --exit-code -- jinsb/default_source.json esp-repo jinsb/stay.json` も成功）。
- `git grep` による競合マーカー残りなし。`git diff --check` は上流由来の `tweak_sources/Atria/src/Hooks/IconView.xm` の既存 whitespace のみ。
- **マージコミット単体 CI run `53142712050`**（head `2f96aa4`、`workflow_dispatch` / `publish=false` / `macos-26-intel`）: **success**（1m40s）— Generate / Host tests（314 PASS）/ Build `BUILD SUCCEEDED` / FAT CHECK OK / SYMBOL CHECK OK。merge-only IPA artifact: **4,081,024 bytes**、SHA256 **`b4a9d56c156a3fa6cd402d7e20c92d3b59c3d46dc7d33bf1df7f12f944ae9288`**。
- CI run `53141980335`（head `b2a5cbd`、fixes18 on top of merge）: **success**（3m17s、`macos-26-intel` / Xcode SDK 26.5）
  - Generate（make_source / make_stay / add_tweak 3 tweaks）: 成功
  - Host tests（生成物一致 + `node tools/test_knivesesp.js`）: 成功
  - Build app (unsigned, arm64e): `BUILD SUCCEEDED`
  - Package/fat 検査: `FAT CHECK OK: arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）
  - Symbol 検査: `SYMBOL CHECK OK`（2 slices、13 symbols: `_overlay_hud_show _overlay_hud_commit _esp_demo_handle _esp_demo_status _script_canvas_show _script_canvas_draw_json _script_canvas_orientation _script_canvas_status _script_canvas_reset _script_control_load _script_control_eval _script_control_status _script_control_stop`）
  - bundle id `com.shafuneko.jinsb.mcp`
- Release `mcp-overlay-latest`（2027-01-01T13:04:07Z 更新、head `b2a5cbd`）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **4,085,156 bytes**、SHA256 **`ee0d7925a429e9700dd20162d10e239ef7f8aa7b842451251c2a623465e5e99d`**
  - `jinsb-mcp-overlay-unsigned.ipa.sha256`: 上記と一致。GitHub asset digest も一致。
  - `generated-tweaks.tar.gz`: 263,820 bytes、SHA256 `2eff0ae86dc2c6191db89060ea34718588b422232d838d424deb86da597299c9`
  - 参考（fixes17 の前回 Release）: 3,810,201 bytes、SHA256 `a7c3df4fd2115c33cd3f4616ff6dcfc0f0b4065dca1ce33d106dfbbe484820e9`
- `tools/check_symbols.py` は CI の IPA に対して実行済み（上記 SYMBOL CHECK OK）。`tools/mcp_smoke.py` は実機 MCP が禁止のため未実行（オフラインのみ）。

## 夜の実機検証チェックリスト

> 実機 MCP は本タスクでは未使用。以下は Breaker / オーナーが夜に実施する項目。最初は KRW を開かず、Inject → 通常操作 → 2nd/NetHUD の resident 確認 → KnivesESP の順で切り分けるのが安全。

### A. Resident / KeepRunning / 上流 2.6.0 新機能
- [ ] Settings に 3 section（Inject on launch / Return to Home Screen / バックグラウンド維持、Keep running 3 項目、Tweaks from sources の Stay without jinsb）が表示され、既存の位置情報/オーディオ/なしメニューが動く。
- [ ] 新規 Inject 後、ログに `[STAY] the script engine is in place (...)` が出る（2nd / NetHUD が stay.js で起動）。`jinsb/stay.json` 欠落・TouchML 不可時は `[STAY] ... They run in jinsb, as before` にならず従来 compiled にフォールバックすること。
- [ ] 2nd / NetHUD の表示（時計下の日付、速度表示）が従来どおり。jinsb を閉じても 2nd / NetHUD が残る（resident 成功時）。
- [ ] Settings →「Stay without jinsb」OFF → 次回 Inject で compiled 経路（`[TWEAK] ...` ログ、`[STAY]` なし）になり、jinsb を閉じると停止することを確認。
- [ ] KeepRunning 3 スイッチ（既定 OFF）を ON にした場合: スワイプでカードを消しても jinsb が生存、`rl_gone_message` による再起動、respring 後の自動再開、通知/背景 URL session（`[KEEP]` ログ）、4 回/1 時間制限、Inject 画面の "Start again" を確認。
- [ ] KeepRunning OFF に戻したとき `[KEEP]` の再起動メッセージが残らないこと（`rl_gone_clear`）。
- [ ] `LastCall`: スクリプトが SpringBoard を落とした場合、次回起動時に `SpringBoard crashed` alert と tweak 名（resident 版は `last_call_stay`）が出るか（任意・低優先）。
- [ ] Sources 検索（全 source / 単一 source / installed Tweaks）、Updates / Update All、64MB 級の大きな index、共有メニュー、`Tweaks` の On/Off 整理・Turn All Off/On、Settings の `setPref` / Shortcuts "Change Tweak Setting"（可能なら）。

### B. ESP / ScriptCanvas / KnivesESP（fork 回帰）
- [ ] Inject 後 `script_status` / `script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}` が応答し、`scripts` 配列に KnivesESP が `active/running` で出る（resident ではなく jinsb エンジン）。
- [ ] ログに KnivesESP が resident として起動した形跡（`[STAY] ... com.34306.knivesesp`）が**ない**こと。Inject 直後にもう一度 `script_eval` して `espStatus()` が同じコンテキストで動く。
- [ ] Start KRW → Game attach → KnivesESP が KRW gate を抜けて `[KnivesESP] KRW session ready: starting ESP`、overlay.show、描画位置/向き/スケール（dpr 2/3、90/270）、箱/ボーン/HP/スナップライン/統計行が正しい。
- [ ] fixes17 の timer fallback: jinsb バックグラウンド + ゲーム前面で `espStatus().render` の `driver=timer` / `driverFallbackCount` / `displayLinkSilentRecreates`、5 秒ログ `dlTicks/fb/probe`。fixes18 の per-frame new CGImage: `overlay.status().native.presentMode=zeroCopyNewImage`、`presentCalls` 増加、古いフレーム残留なし。`overlay.setPresentMode('legacy')` 比較も可。
- [ ] Demo mode（ゲームなし）で overlay 表示、captureProtection（通常 / 保護 + captureProtectionMethod）、overlay.hide/reset、touch passthrough（下のアプリが触れる）。
- [ ] jinsb を閉じた後: KnivesESP は停止（overlay 非表示/更新停止）し、resident の 2nd/NetHUD は残る。KeepRunning ON の場合は jinsb 生存により ESP が継続するか確認。
- [ ] `script_load`（既定 id / URL / package JSON）、`script_eval`、`script_status`、`script_stop`（overlay reset 含む）、Sources 経由の KnivesESP 更新 live reload（`script_reload` ログ、失敗時 switch OFF）、MCP `run_action inject/respring` と KeepRunning 記録の併存。
- [ ] Sources 更新 / Update All で KNIVESESP 1.1.16 が反映され、`script_status` の `overlay` / `lastError` が正常。

### C. KRW / CarrierGuardian / auto-reattach / jinsb 再起動
- [ ] Inject（ANE inject phase）→ Start KRW（socket + guardian arming ログ、`engine_status.carrier=socket`）、Game auto-attach、`run_exploit/stop_exploit`（MCP）、Stop KRW で `krw_deinit` と guardian disarm。
- [ ] Game を再起動した時の stale attach 検出→バックグラウンド auto-reattach、Start KRW 画面の Re-attach Game、MCP `attach_game/reattach_game`。
- [ ] CarrierGuardian: jinsb を強制終了/SIGTERM した場合に SpringBoard 側で restore ログ（`[guardian] socket carrier restored after jinsb exit`）が出て panic しないこと。KeepRunning ON + KRW オープン中の `kernel_busy` 挙動（springboard_ended が exit しない）も確認。
- [ ] respring（jinsb の Respring / MCP run_action respring）→ 再起動後 jinsb を開いて Inject。resident engine の adopt / stopOthers、KnivesESP など source script の再起動、overlay 再構築、KRW が閉じていることを確認。
- [ ] jinsb 再起動（アプリ終了→再起動）後の `[STAY] the script engine is here already` / `the script engine is in place`、`script_adopt` のログ、KnivesESP が二重に hook/起動しないこと。
- [ ] 既存の Location BackgroundKeeper / keepalive refresh / watchdog（`applicationWillTerminate` / SIGTERM）が KeepRunning と競合しないこと。

### D. MCP / その他
- [ ] `python tools/mcp_smoke.py http://<LAN-IP>:8765/mcp <token> --full`（HUD/screenshot）、`--esp`（EspDemo）、`--memory`（run_exploit/list_processes/stop_exploit）が通る。`jinsb_status.app` に `version=2.6.0`, `base`, `fork` が入る。
- [ ] `get_logs` で `[INJ] base: upstream jinsb 2.6.0 (388ee8c) + fork fixes17 ...`、`[INFO] ...`、`[KEEP]`、`[STAY]` ログが読める。ログレベル quiet/info/debug の切替。
- [ ] EspDemo / OverlayHUD の touch-through、ScriptCanvas の touch-through が維持されている。
- [ ] **TouchGuard 等他ブランチとの整合**: `origin/shafuneko/touchguard` は `95b7b3d` を base に `jinsb/MCP.m`, `jinsb/Prefs.m`, `jinsb/PrefsUI.m`, `jinsb/TweakRT.m`, `tools/test_knivesesp.js`, `.github/workflows/mcp-overlay.yml` を変更し `TouchGuard*` / `tweak_sources/TouchGuard` を追加している。後でマージする際は本マージの MCP の KeepRunning フック / PrefsUI の upstream 刷新 / TweakRT の `rl_tweak_switched` / workflow の make_stay・Release ノートと競合するため、再マージ後に `make_app_engine.py`、`test_knivesesp.js`・`test_touchguard*`、CI シンボル検査を再実行し、TouchGuard の ghost-touch blocker が ScriptCanvas / OverlayHUD / EspDemo / HUDPassiveWindow の touch passthrough を壊さないことを実機で確認する。
