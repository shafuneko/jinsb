# Fixes14 — 描画位置ズレ修正・captureProtection secure UITextField 再設計・stale Game attach 自動復帰・driver/描画速度

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/krw-start`）。関連: [ESP_FIXES12.md](ESP_FIXES12.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。

## 1. 描画位置ズレの根本原因と修正（fixes12 の dpr2 バグ）

- 原因: `ScriptCanvas.m` `sc_render_scene` の基底 transform が
  `CGContextTranslateCTM(ctx, 0, H)` + `CGContextScaleCTM(ctx, gRenderScale, -gRenderScale)` で、
  最初の translate が **points (H=1194)** のままだった。fixes11 は scale=1 で偶然 H == gBufH だったが、
  fixes12 の dpr=2 ではバッファ高さ 2388px に対し translate が 1194px となり、論理座標 (x,y) が
  実画面の (W−y, H−x) に反転・ズレ（本来 (W−y, x)）。これにより枠が画面外、左下の進捗が右下へ移動、
  ESP が見えない状態になっていた。
- 修正: 基底 translate を **デバイスピクセル高さ `gBufH`** に変更:
  ```
  CGContextTranslateCTM(ctx, 0, (CGFloat)gBufH);
  CGContextScaleCTM(ctx, (CGFloat)gRenderScale, (CGFloat)-gRenderScale);
  ```
  その後の rotation は従来の論理 pt 座標（rot 90: translate(W,0) rotate(+PI/2), 270: translate(0,H) rotate(-PI/2),
  180: translate(W,H) rotate(PI)）。
- これで rot 0/90/180/270 × dpr1/2/3 のすべてで、論理 upright 座標 (x,y) が raw view の正しい位置
  （論理幅×高さを window bounds に 1:1）へ写る。`W/H` は points（834×1194）、`gBufW/gBufH` は pixels（1668×2388）。
- 確認: `node tools/test_knivesesp.js` の transform テストで `gBufH` 使用・`H` 不在を検証。
  実機ではデモモード（demo=true）で統計が左上、進捗が左下、枠・スナップライン・頭マーカーがゲーム画面の対象位置に
  一致することを確認する。

## 2. captureProtection: secure UITextField 方式の再設計と検証用バリエーション

- 前回の問題: `alpha=0.01` の secure UITextField + rootLayer を secure canvas 配下へ移す実装で、
  MCP スクショから消えたのは「キャプチャ除外」ではなく **物理画面でも描画が消えていた** ため。
  `_setSecure:` 単独では MCP スクショに映る。
- 今回の実装（`captureProtectionMethod` pref / `overlay.setCaptureProtectionMethod`）:
  - `auto`（既定）: **安全フォールバック = 通常描画のみ**。何も隠さず、キャプチャには映る。未対応時も物理表示を壊さない。
  - `textfield`: 全画面・透明 (`alpha=1.0`, clear 背景/文字/tint, text=" ", `clipsToBounds=YES`,
    `userInteractionEnabled=NO`, `inputView=` 空 UIView) の `UITextField` を window に追加。secure flag の基本効果を確認。
  - `textfield_fr`: 上記 + `becomeFirstResponder`（window key にしないため AXUIPassiveWindow では 0 の可能性あり。
    `captureFirstResponder` に実測値を出す）。
  - `textfield_reparent`: 上記 + `firstResponder` + 既知の secure layer 階層:
    `window.layer.superlayer` に field.layer を移し、**window.layer を field.layer の canvas サブレイヤー配下へ移動**
    （前回の rootLayer 移動＋alpha0.01 を廃止）。field は全画面 alpha=1 透明なので物理表示は通常通り見える想定。
    サブレイヤーは class 名に Canvas/Secure を含むものを優先して選択し、class 名/個数をログに出す。
  - `filters`: `gLayer.filters = @[@"secure"]` を `@try` 付きで適用/解除（CAFilter secure の検証用）。
  - `all`: window secure setter + `textfield_reparent` + `filters`。
  - `window` / `layersecure`: respondsToSelector ガード付きの既存 secure setter 検証用。
- 例外・失敗時は通常描画へフォールバックし、解除時は
  `window.layer` を元の superlayer へ戻し、secure field.layer を superlayer から除去、field を resign/remove する
  （`sc_capture_hierarchy_restore`）。モード/方式の切替は即時 undo→再適用。
- host tests は「auto では何も適用しない」「secure field は alpha=1.0 全画面透明・inputView 空・userInteraction 無効」
  「window.layer を canvas に移し undo で戻す」「filters 適用/解除」「診断フィールド」を検証。
- 実機確認手順（Breaker / オーナー）:
  1. まず `captureProtection=通常（スクショ・録画に映る）` で描画位置・Retina・性能を確認（transform 修正の確認）。
  2. `captureProtection=保護（実験的・要実機確認）` にし、`captureProtectionMethod` を `textfield` → `textfield_fr` →
     `textfield_reparent` → `filters` → `all` の順に切替。
  3. 各方式で **物理画面に ESP が通常通り見えるか** を最優先で確認し、MCP スクショ（`_UICreateScreenUIImage`）と
     iPad 画面録画の両方で映る/映らないを比較する。Log の `capture step:` / `capture protection applied|fallback-normal`、
     `overlay.status()` の `captureMethod`, `captureFirstResponder`, `captureFieldAlpha`, `captureFieldInfo`,
     `captureHierarchy`, `captureWindowLayerReparented`, `captureCandidates` を記録する。
  4. 物理表示が消える/描画が壊れる方式があれば採用しない（`auto` のまま通常描画に戻す）。有効な方式が見つかれば
     その方式を既定 auto に昇格する。
- NOTE（日本語）にも上記の検証方法と「auto は通常描画フォールバック」を明記。

## 3. Game プロセス stale attach の自動復帰

- 問題: Game 再起動後も engine が古い pid（例 1552）を attached のまま返し、`PID 1552 was not found in allproc` →
  `/Game module not found` → ESP 未描画。Start KRW も `KRW session already running` で再 attach せず、
  KnivesESP は `attachedName='Game'` を信じ続けた。
- 修正（`jinsb/MemoryEngine.m`）:
  - `MEValidateAttachedTarget`: attached pid を allproc（PID hash → allproc walk）で生存確認（1 秒キャッシュ）。
    pid が別プロセスに再利用された場合も stale 扱い。死んでいれば `MEClearStaleAttach` で
    `gAttachedPid/Name/Uid/Gid/Kaddr` と fast context をクリアし、
    `Game process not running (stale attach: PID 1552 Game was not found in allproc)` をログ・lastError に設定。
  - `jinsb_engine_target_status`: 必ず検証し、stale なら `attached:NO, staleCleared:YES, staleReason, autoAttachDesired` を返す。
  - `jinsb_engine_status`: attached がある時は検証してから返し、`attachedVerified`, `staleAttachCleared`,
    `staleReason`, `autoAttachDesired` を追加。
  - `MEResolveContext`: 読み取り中に pid が allproc から消えた場合も stale attach をクリアし、明確なエラーを返す。
  - **自動再 attach**: `gAutoAttachDesired`（Game/attach_game 使用時に ON）と `MEMaybeScheduleAutoReattach` により、
    stale クリア後・target_status/status で target が無い時に、専用 background queue で
    `jinsb_engine_attach_game`（8 秒 deadline、stop 中断可）を 2 秒間隔で自動実行。成功時は
    `[mng] auto re-attach Game succeeded: Game pid=2187` をログ。KnivesESP は no-target 時に 500ms 間隔で
    `mem.attachedName()`（検証トリガー）→ `mem.attachedPid()` の順で確認するため、Stop/Start なしで新しい Game に復帰する。
  - `jinsb_engine_attach`: pid 不在時は stale attached をクリアして上記エラーを返す。成功時は検証キャッシュ更新、
    Game なら autoAttachDesired=ON（他プロセスなら OFF）。
  - `jinsb_engine_attach_game`: 開始時に autoAttachDesired=ON。Game 不在時は
    `Game process not running` を返し、プロセス一覧のサンプルをログ（見つからない原因調査用）。
- 修正（`jinsb/ViewController.m`）:
  - Start KRW: 既に running の場合、`jinsb_engine_target_status()` で検証。
    - 生存 Game が attach 済み → アラートに **Re-attach Game** ボタンを追加（Cancel も）。
    - target が stale/不在 → アラートで止めず、**セッションを維持したままバックグラウンドで自動 re-attach**。
  - `reattachGame` メソッド追加（bounded attach_game、`[mng] Re-attach Game: ...` ログ、失敗時
    `Game process not found` アラート）。
- 修正（`jinsb/MCP.m`）:
  - `attach` で `name=Game`（大小無視・pid なし）は `jinsb_engine_attach_game` を使用し、最新 pid を確実に選ぶ。
  - `run_exploit` / `run_action run_exploit` は開始後（既に running で 0 が返った場合も）target を検証し、
    stale/不在なら自動で Game を attach して `attach`/`autoAttached` を返す。
  - 新 action `attach_game` / `reattach_game` / `reattach` を追加。
- 修正（KnivesESP v1.1.12）:
  - `ensureTarget` は `mem.attachedName()` を先に呼び（native の stale 検証・クリア・自動再 attach を発火）、
    その後 `mem.attachedPid()` を読む。target 無し時は 500ms 間隔で再確認。
    エラーは `Game process not running or no attached target (stale attach cleared; auto re-attaching Game)`。
  - `/Game` module 取得失敗時は attached を再確認し、stale なら
    `Game process not running (stale attach cleared; auto re-attaching Game)`、生存 Game なら
    `/Game module not found (pid 2187, Game is running)` と区別する。

## 4. 描画 driver / 速度

- 前回の timer fallback 問題:
  - 旧 `sc_check_driver_health` は tick が 1.2〜1.5 秒途切れると **恒久的に timer に切替**。ゲーム起動/前面化で
    SpringBoard main thread が一時的に詰まる/アプリが一時停止すると発動し、以降 `driver=timer` のままになっていた。
  - fallback timer は `rl_tweak_queue` 上で 60Hz 動作していたため、KnivesESP の JS loop と競合し loop 37〜43Hz まで低下。
- 修正:
  - `sc_check_driver_health` は remote 呼び出しを一切せず（JS queue をブロックしない）、stale/no-tick を検出したら
    **専用高優先度 render queue** へ `recreate` を async dispatch。CADisplayLink は transient stall で timer に
    置き換えず、invalidate→再作成して維持（`NEVER permanently switch to the fallback timer`）。
  - fallback timer を使うのは CADisplayLink 作成が 3 回失敗した最終手段のみ。timer は dedicated render queue 上で
    **端末最大リフレッシュレート（120Hz）** で動作し、2 秒ごとに CADisplayLink 復帰を再試行。復帰したら timer を停止。
  - overlay.show/hide で pause/resume・timer cancel/restart・tick 時刻リセット。
  - diagnostics 追加: `driver`, `driverReason`, `displayLinkValid`, `displayLinkPaused`, `displayLinkCreates`,
    `displayLinkRecreates`, `displayLinkFailures`, `fallbackTimer`, `fallbackHz`, `lastTickAgeMs`, `lastDrawAgeMs`,
    `native.overheadMs`（drawMs − clear/render/present）, 既存の `clearMs/renderMs/presentMs/sceneParseMs`。
    JS 5 秒ログに `drv=`, `dl=`, `drvWhy=`, draw 内訳を追加。
  - JS loop は render queue と別なので、描画/remote present が遅くても loop Hz を引き下げにくくなった。
- 実機では transform 修正後の描画で `overlay.status().native` の内訳（clear/render/present/overhead）と
  `driver`（displaylink 維持か）を確認する。

## 5. KnivesESP v1.1.12 / prefs

- version 1.1.12、esp-repo/default_source 再生成（`com.34306.knivesesp-1.1.12.json`）。
- キャプチャセクションに `captureProtectionMethod`（choice: 自動 / textfield / textfield_fr / textfield_reparent /
  filters / all、既定 自動）を追加。`captureProtection` options は
  `通常（スクショ・録画に映る）` / `保護（実験的・要実機確認）`。
- NOTE を更新（auto=安全フォールバック通常描画、各方式の意味、録画＋スクショ両方で実機確認、物理表示優先）。
- 既存 30 キー + 新 1 キー = 31 キー、他既定値は維持。`captureProtectionMethod` は実行時も
  `espSetConfig({captureProtectionMethod:'textfield_reparent'})` で変更可能。script_load prefs 同期は継続。

## 6. Host tests

`node tools/test_knivesesp.js` → **268 PASS / 0 FAIL**。
追加検証: transform gBufH 修正、driver 再作成/専用キュー/timer 120Hz/診断、secure field variants（alpha=1 全画面透明・
inputView 空・userInteraction 無効・window.layer under canvas・undo 復元・filters/all・auto フォールバック）、
MemoryEngine stale attach/auto re-attach、Start KRW Re-attach/自動復帰、MCP attach/run_exploit/reattach_game、
KnivesESP ensureTarget の stale エラー、prefs 31 キー/version 1.1.12/NOTE。

## 7. CI / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53064057868>（`success`、2m00s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト **268 checks PASS**、commit `bf79b34`）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,784,039 bytes**、SHA256
  **`0de5c430a30a61409980634f930d4ae4d198cddc1e0f01891326339be69dd3bc`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。
- 生成 assembly `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は CI artifact と一致させて同期済み
  （`ScriptCanvas_ScriptCanvasHtml.s` は変更なし）。
- `esp` ブランチの `esp-repo/` は KnivesESP **v1.1.12**（`packages/com.34306.knivesesp-1.1.12.json`）に更新済み。

## 8. 実機確認項目（Breaker / オーナー）

1. **位置**: demo=true と実戦で、統計が左上/進捗が左下、枠・スナップライン・頭マーカーが対象位置に一致（rot 0/90/180/270）。
2. **captureProtection**: 通常モードで描画確認 → 保護（実験的）＋ captureProtectionMethod を各方式で試し、
   物理画面表示・MCP スクショ・iPad 画面録画の3点を確認。物理表示が消える方式は不採用、auto は通常描画フォールバック。
3. **Game 再起動**: ゲームを再起動 → Stop/Start なしで auto re-attach Game がログに出て新しい pid に切り替わり ESP 復帰。
   Start KRW 押下で stale なら自動 re-attach、生存 target なら Re-attach Game ダイアログ。
4. **性能**: `overlay.status().driver` がゲーム前面でも `CADisplayLink` を維持し、`native.drawMs/clearMs/renderMs/presentMs/overheadMs`、
   `fps/drawFps`、`espStatus().loop` を記録。transform 修正後の再計測値を共有。
