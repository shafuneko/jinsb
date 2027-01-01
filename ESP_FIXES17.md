# Fixes17 — CADisplayLink silent 時の timer fallback 即移行・背景描画復旧・JS recovery 悪循環防止（KnivesESP v1.1.15 / ScriptCanvas native）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/cormorant`）。関連: [ESP_FIXES16.md](ESP_FIXES16.md) / [ESP_FIXES14.md](ESP_FIXES14.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。
**実機 MCP は未使用（オフライン改修のみ）**。fixes16 IPA 実機（iPad13,4 / Game 前面・jinsb バックグラウンド）で
ESP が一切描画されなかった重大バグの修正。

---

## 1. 実機症状と原因

### 症状（fixes16 IPA / KnivesESP 1.1.14）
- ゲーム（Game pid3658）前面・jinsb pid3591 バックグラウンドで ESP オーバーレイが一切描画されない（進捗/統計も出ない）。
- `overlay.status()`: `driver=CADisplayLink`, `displayLinkValid=1`, `displayLinkPaused=0` だが、
  `displayLinkCreates` が増え続け（1→2→4→34…）、`displayLinkRecreates` も同数増、`lastTickAgeMs=-1`（show 直後のみ正）、
  `fps=0`, `drawFps=0`, `targetFps=0`, `renderRotation=0`, `ops=0`, `title=rdy=1;fps=0;...rot=0`。
- ログ: `CADisplayLink active (#N ... reason=setup/recreate)` → 約 2 秒後
  `display driver: CADisplayLink silent -> recreating (tickAge=2.xs ... timer only if creation fails 3x)` の無限ループ。
  `gTotalTicks==0` のまま＝CADisplayLink コールバックが一度も発火していない。
- JS は `pollRenderTitle` 後、tick 内の stale renderRotation チェックで `renderRotation=0` ≠ `rotationState.rot=90` を見て
  1.5 秒ごとに `recoverOverlay()` → `overlay.reset(); overlay.show()` を実行し（`[KnivesESP] overlay recovered #37
  (stale render rot=0 want=90)`、shared file seq 増加）、native を再構築させる悪循環になっていた。
  `recoverOverlay` を noop にしても displaylink は tick せず、症状は native 側にあった。

### 原因（2 つが重なった退行）
1. **native driver の退行（fixes14）**: fixes11〜13 は tick が来ないと約 1.2 秒で timer driver にフォールバックしていた
   （`CADisplayLink produced no ticks within 1.2 s` / `CADisplayLink stopped ticking`）。fixes14 で
   「silent なら recreate し続け、creation 失敗 3 回の時だけ timer」に変えたため、バックグラウンドで CADisplayLink が
   発火しない環境では永久に recreate ループになり、timer に落ちず描画 0 になった。fixes14 の fps112 測定は jinsb 前面時のみで、
   ゲーム前面ではこのバグが潜んでいた。
2. **CADisplayLink の run loop スケジューリング**: `[link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes]`
   の `[NSRunLoop mainRunLoop]` / `NSRunLoopCommonModes` は、tweak 側のブリッジでアプリ側の値/コピーとして SpringBoard に
   渡っており、SpringBoard の main run loop と共通モード定数そのものではなかった（さらに timer driver 中の
   `sc_try_create_display_link(@"retry from timer")` が成功扱いで即 `gFallbackTimer` を cancel し `gUseTimerDriver=NO` に
   していたため、timer に戻っても次の probe で描画が止まる構造だった）。
3. **JS recovery の暴走**: `overlay.status()` の `titleSeen=true` だが native が一度も tick していない状態
   （`fps=0`, `ops=0`, `lastTickAgeMs=-1`, `renderRotation=0` 初期値）を「renderer の rotation が stale」と誤判定し、
   `recoverOverlay()` を 1.5 秒間隔で連発して native 再構築を繰り返していた。

---

## 2. 修正内容

### 2.1 native ScriptCanvas driver（`tweak_sources/ScriptCanvas/ScriptCanvas.m`）
- **silent CADisplayLink → 1 回の recreate → timer fallback に即移行**（`sc_check_driver_health`）:
  - CADisplayLink primary 時、`gTotalTicks == 0 && gSetupTime > 0 && now - gSetupTime > 1.0`（起動後 tick なし）または
    `gLastLinkTickTime > 0 && now - gLastLinkTickTime > 1.0`（tick 停止）を silent と判定。
  - 1 回目の silent では `gDisplayLinkRecreates++` して `sc_try_create_display_link(@"recreate silent")` を 1 回だけ実行
    （ログ `display driver: CADisplayLink silent -> recreate (1/1, tickAge=... creates=... failures=...; timer fallback next if still silent)`）。
  - それでも silent なら `sc_use_timer_driver(@"CADisplayLink silent (background?)")` で**専用高優先度レンダーキューの
    timer driver に即移行**（creation 失敗 3 回待ちを廃止、`gDisplayLinkFailures >= 3` 条件を削除）。
  - `gSilentRecreates` は CADisplayLink が実際に tick した時（`sc_display_link_tick` / health の healthy 判定）だけ 0 に戻す
    （recreate 自体では戻さないので、再作成後も silent なら必ず timer に落ちる）。
  - `sc_check_driver_health` は overlay の rebuild/hide/reset を一切呼ばず、`gFallbackTimer` を破棄しない。
  - CADisplayLink primary で link が消えている場合は `sc_use_timer_driver(@"CADisplayLink missing")`。
- **timer driver 中も timer を止めない CADisplayLink probe**:
  - `sc_try_create_display_link` は `timerActive = (gUseTimerDriver || gFallbackTimer != nil)` を検出し、probe モードでは
    `gUseTimerDriver=YES` のまま timer を**一切 cancel/破棄しない**。既存の `gLastTickTime/gTotalTicks/gSetupTime` も
    リセットしない（timer の統計を壊さない）。`gDisplayLinkProbe=YES`、`gLinkTicksSinceCreate=0`。
  - probe の callback は `sc_display_link_tick()` 経由。timer driver 中は tick を記録するだけ
    （`gLastLinkTickTime`, `gLinkTicksSinceCreate++`）で `sc_display_tick()` は呼ばない（timer が描画を継続）。
  - `sc_check_driver_health` の timer 分岐は、probe が実際に tick した（`gLinkTicksSinceCreate > 0 &&
    gLastLinkTickTime` が 0.75 秒以内）時だけ render queue 上で timer を cancel し `gUseTimerDriver=NO` /
    `gDisplayLinkProbe=NO` に昇格（ログ `display driver recovered: CADisplayLink ticking (probe ticks=N, timer stopped)`）。
    昇格しない限り timer は動き続ける。
  - silent probe は約 2 秒で破棄（timer は継続）し、約 5 秒間隔で再 probe（`gLastDisplayLinkTry >= 5.0`）。
    ログは `CADisplayLink probe created (... runloop=...); timer keeps drawing`（probe 回数が 1〜2 回目と 30 回毎に出力）。
- **CADisplayLink を SpringBoard main run loop へ正しく登録（根本対策の試み）**:
  - `sc_schedule_display_link()` を追加。`rl_m(rl_class("NSRunLoop"), "mainRunLoop", 0)` で SpringBoard の main run loop を取り、
    `NSRunLoopCommonModes`（無ければ `kCFRunLoopCommonModes`）の**SpringBoard 側の実定数オブジェクト**を
    `sc_remote_symbol_pointer()`（SpringBoard の `dlsym` → 共有 pump scratch へ `memcpy` で値を読み、クラス名に
    `String` を含むことを検証）で取得し、`rl_m(linkRemote, "addToRunLoop:forMode:", 2, sbRunLoop, sbMode)` で登録する。
  - 取得できない場合のみ従来の `[link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes]` にフォールバック
    （`driverRunloop` に使用した runloop/mode を記録）。
  - これで前景/背景を問わず CADisplayLink が tick すればそのまま 120Hz を維持し、tick しない環境でも上記 timer fallback が
    確実に描画を継続する。
- **診断**: `overlay.status()` に追加:
  - `displayLinkTicks`（現在の CADisplayLink で受けた tick 数）、`displayLinkProbe`（timer 中の probe か）、
    `displayLinkSilentRecreates`（現在の silent 連続 recreate 回数）、`lastLinkTickAgeMs`（CADisplayLink tick からの経過 ms）、
    `driverFallbackCount`（timer fallback 回数）、`driverRunloop`（登録した run loop / mode と方法）。
  - 既存の `driver`, `driverReason`, `displayLinkValid`, `displayLinkPaused`, `displayLinkCreates`, `displayLinkRecreates`,
    `displayLinkFailures`, `fallbackTimer`, `fallbackHz`, `lastTickAgeMs`, `lastDrawAgeMs` は維持。
- **ログ**:
  - `[scriptcanvas] CADisplayLink active (#N, recreates=..., failures=...): ... runloop=SpringBoard-main(0x...)+NSRunLoopCommonModes(0x...) reason=setup|recreate silent deviceMax=...`
  - `[scriptcanvas] display driver: CADisplayLink silent -> recreate (1/1, tickAge=...s creates=... failures=...; timer fallback next if still silent)`
  - `[scriptcanvas] display driver fallback: timer (CADisplayLink silent (background?))`
  - `[scriptcanvas] display driver: fallback N Hz timer on dedicated render queue (timer keeps drawing; CADisplayLink probe/retry never stops it; NOT rl_tweak_queue)`
  - `[scriptcanvas] CADisplayLink probe created (#N, probes=N, recreates=..., failures=..., reason=retry from timer, runloop=...); timer keeps drawing`
  - `[scriptcanvas] display driver recovered: CADisplayLink ticking (probe ticks=N, timer stopped)`
  - `sc_set_driver_reason` は timer 時 `timer N Hz (dedicated render queue; CADisplayLink probe does not stop the timer)`、CADisplayLink 時 `CADisplayLink`。

### 2.2 KnivesESP v1.1.15（`source/tweaks/KnivesESP/tweak.js`）
- **native 未 tick 状態での stale rotation recovery を禁止**:
  - `nativeTickedFromStatus(os)` を追加。`overlay.status().lastTickAgeMs >= 0` なら tick 済みと判定し、`-1`（または未提供）の
    場合は title の `fps > 0` / `drawFps > 0` のみを tick 済みの証拠とする（`ops` の古い残値だけでは判定しない）。
  - tick 内の stale rotation チェックを `ocs.titleSeen && nativeTickedFromStatus(ocs) && renderRotation !== rot` に変更。
    `fps=0 / ops=0 / lastTickAgeMs=-1 / renderRotation=0` の titleSeen 直後は stale 扱いせず `lastTitleBadSince=0`。
    timer driver に落ちれば最初の tick で `lastTickAgeMs >= 0` になり、fps>0 / rotation 更新後に通常判定へ戻る。
- **recoverOverlay の cooldown / exponential backoff**:
  - `RECOVER_MIN_INTERVAL_MS=1500`, `RECOVER_MAX_INTERVAL_MS=15000`, `RECOVER_STREAK_RESET_MS=20000`。
  - `recoverStreak` に応じて待ち時間を `1500 → 3000 → 6000 → 12000 → 15000 ms` に増加。20 秒以上 recovery が無ければ
    streak をリセット。連続 recovery（`overlay.reset()+show()` ループ）を防止。
  - `espStatus().draw` に `recoverStreak`, `recoverBackoffMs` を追加。
- **driver 診断の取込**: `pollRenderTitle` が `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`,
  `driverFallbackCount`, `driverRunloop`, `lastLinkTickAgeMs`, `nativeStarted` を `overlay.status()` から取り込み、
  `espStatus().render` に出力。5 秒定期ログに `dlTicks=N fb=N probe=0|1` を追加。
- **prefs/NOTE**: version **1.1.15**（prefs 31 キー・既定値は維持）。【性能】NOTE に
  「バックグラウンド（ゲーム前面）では CADisplayLink が発火しない場合があるため、自動で専用レンダーキューのタイマー描画へ切り替わります（CADisplayLink は定期 probe し、実際に tick した時だけ timer を止めて戻ります）」を追記。
- captureProtection matrix（fixes16）と検知 collapse recovery（fixes16）はそのまま維持。

---

## 3. Sources / esp-repo 配信
- `package.json` を **1.1.15** に更新し、以下を再生成:
  - `python tools/make_source.py source --inline jinsb/default_source.json`
  - `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo`
  - `esp-repo/repo.json` は version 1.1.15 / `packages/com.34306.knivesesp-1.1.15.json`。古い `1.1.14` パッケージは削除。
- **native driver 修正は IPA に含まれるため、fixes17 の新 IPA インストールが必要**（KnivesESP JS の recovery ガード・
  prefs・診断は Sources UPDATE / `script_load` のみでも更新可能だが、描画復旧には新 IPA が必要）。

---

## 4. Host tests
`node tools/test_knivesesp.js` → **307 PASS / 0 FAIL**。
追加検証:
- native driver 静的検証: silent 判定（起動後 1.0 秒 tick なし / tick 1.0 秒停止）、recreate は 1 回のみ
  （`%d/1`）、再 silent で `CADisplayLink silent (background?)` → `sc_use_timer_driver`、`gDisplayLinkFailures >= 3` 待ちの削除、
  recreate ループで overlay reset/hide/rebuild を呼ばないこと、link missing → timer。
- timer driver: `dispatch_source_set_event_handler(gFallbackTimer, ^{ sc_display_tick(); })` 維持、
  probe 作成分岐で timer cancel / `gFallbackTimer=nil` / `gUseTimerDriver=NO` をしないこと、`sc_try_create_display_link` 全体で
  timer を cancel しないこと、probe tick 記録は timer 中 `sc_display_tick()` を呼ばないこと、実 tick 確認後だけ
  promotion（`probe ticks=%d, timer stopped`）、probe 再試行 5 秒、`gSilentRecreates` を recreate でリセットしないこと。
- SpringBoard main runloop 登録: `sc_remote_symbol_pointer`（dlsym/memcpy/クラス検証）、`rl_m(rlcls, "mainRunLoop", 0)`、
  `NSRunLoopCommonModes`/`kCFRunLoopCommonModes`、`rl_m(lr, "addToRunLoop:forMode:", 2, sbRunLoop, sbMode)`、
  proxy addToRunLoop フォールバック。
- status キー: `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`, `lastLinkTickAgeMs`,
  `driverFallbackCount`, `driverRunloop` 等。
- JS: mem fixture で「titleSeen=true だが native 未 tick（fps=0/ops=0/lastTickAgeMs=-1）」のまま 4.4 秒進めても
  `recoverOverlay` が発動しないこと恒久確認、native tick あり＋stale rotation では 1 回 recovery し、連続 stale でも
  backoff（streak=3, backoff=12000ms）で連発しないこと、`espStatus().render` の driver 診断転送、ソース静的検証。
- package 1.1.15 / NOTE の背景 timer fallback 説明、captureProtection 16 候補・検知 recovery の既存テストは全て維持。

---

## 5. CI / Release
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53139924548>（`success`、build 2m46s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **307 checks PASS**、commit `b272ce7`。コード本体は `dc482cd`、初回 push で workflow の release ノートが
  GitHub の expression 長上限 21000 を超えたため `b272ce7` で過去ノートを短縮して再 push）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,810,201 bytes**、SHA256
  **`a7c3df4fd2115c33cd3f4616ff6dcfc0f0b4065dca1ce33d106dfbbe484820e9`**
  （fat `arm64e + arm64e.x1`、lipo: `arm64e unknown(16777228,12)`、bundle id `com.shafuneko.jinsb.mcp`、`FAT CHECK OK` / `SYMBOL CHECK OK`）。
- `esp-repo/repo.json`（version 1.1.15 / `packages/com.34306.knivesesp-1.1.15.json`、sha256
  `1ab18bce6de243d7076a31b068c8ac71f86bd3f641addfac766cff61bfc957d2`、201,488 bytes）は `esp` に push 済み。
  raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` と
  `packages/com.34306.knivesesp-1.1.15.json` が **1.1.15** を返すことを確認済み。
- 生成 assembly `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は CI artifact と一致させて同期済み
  （1,125,316 bytes、SHA256 `D61E2BBF58F211809B6694B147D9CE978FF076EC5C09D9BB9A8B4929BB527504`、
  `ScriptCanvas_ScriptCanvasHtml.s` は変更なしで一致）。

---

## 6. 夜の実機確認手順（Breaker / オーナー）

前提: **fixes17 の新 IPA**（CI ビルド、arm64e + arm64e.x1）を署名ツールで署名してインストール。Sources で KnivesESP を
**1.1.15** に UPDATE（script_load でも可）。
1. **ゲーム前面・jinsb バックグラウンド（今回の失敗条件）で ESP を表示**（Inject → Start KRW → 射撃場等で
   ESP ON、Game を前面にする）。数秒以内に枠・頭マーカー・スネア線・統計・進捗が描画されること。
2. `overlay.status()` を確認:
   - 正常時は `driver` が `timer` または `CADisplayLink`、`lastTickAgeMs >= 0`、`displayLinkTicks`/`driverFallbackCount`
     が状態に応じて増える、`displayLinkCreates` が無限に増え続けないこと。
   - 背景で CADisplayLink が発火しない環境では `driver='timer'`、`displayLinkProbe` が定期的に 0/1 を繰り返し、
     `driverRunloop` に登録方法（`SpringBoard-main(0x...)+NSRunLoopCommonModes(0x...)` か `proxy addToRunLoop`）が出る。
     `fallbackTimer=true`、`fps>0`、`drawFps>0`、`renderRotation` が 90（または端末向き）になっていれば描画継続。
   - 前景（jinsb 前面）で `driver='CADisplayLink'` のまま `displayLinkTicks` が増え、`fps`/`drawFps` が実測値
     （最大 120Hz）になるか確認。背景→前景→背景の切替で描画が止まらないこと（背景では timer に落ちて描画継続、
     前景復帰で CADisplayLink tick が確認できれば timer が止まり CADisplayLink に戻る）。
3. **ログ確認**（`[scriptcanvas]` / `[KnivesESP]`）:
   - 問題発生時は `display driver: CADisplayLink silent -> recreate (1/1, tickAge=...; timer fallback next if still silent)`
     の直後（約 1 秒以内）に `display driver fallback: timer (CADisplayLink silent (background?))` と
     `display driver: fallback N Hz timer on dedicated render queue ...` が出て、以降 `driver='timer'` のまま描画される。
   - timer 中の定期 probe は `CADisplayLink probe created (...); timer keeps drawing`。probe が tick すれば
     `display driver recovered: CADisplayLink ticking (probe ticks=N, timer stopped)`。probe が silent でも
     timer は止まらず描画が続くこと（`CADisplayLink active (#N ... reason=recreate silent)` の無限ループが消えている）。
   - JS 側: `[KnivesESP] overlay recovered #... (stale render rot=...)` が 1.5 秒ごとに連発しないこと。
     `espStatus().draw.recoverCount` が短時間で増え続けず、`recoverStreak` / `recoverBackoffMs`（1500→3000→6000→12000→15000）
     が機能する。native 未 tick の間は `espStatus().render.nativeStarted=false` で recovery されない。
   - 5 秒定期ログに `drv=... dl=... dlTicks=... fb=... probe=...` が出る。
4. **モード切替/回転/タッチ**: 背景描画中に画面回転（rot 0/90/180/270）、overlay hide/show、キャプチャ保護方式切替を
   行っても描画が復帰すること（`driver` が timer に落ちても `renderRotation`・`fps`・描画が追従）。タッチ貫通も通常どおり。
5. 問題があれば `overlay.status()`（driver 関連・capture 関連）、`espStatus()`（render/draw/detect）、
   `[scriptcanvas]`/`[KnivesESP]` の該当時刻ログを共有する。respring/クラッシュが起きた場合は操作手順と
   直前のログを記録する。
