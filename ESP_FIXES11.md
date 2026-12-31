# Fixes11 — native ScriptCanvas renderer, KnivesESP v1.1.9 (head-only + read gating), capture protection

対象ブランチ: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/krw-start`）。
関連: [ESP.md](ESP.md) / [MCP.md](MCP.md) / [ESP_FIXES10.md](ESP_FIXES10.md)。

## 1. Native ScriptCanvas renderer（WebView 廃止）

### 構成
- `tweak_sources/ScriptCanvas/ScriptCanvas.m` を WKWebView 実装から **CoreGraphics + shared-memory bitmap + SpringBoard CALayer + CADisplayLink** に置換。
- jinsb（アプリプロセス）側で `CGBitmapContextCreate` により毎フレーム描画（3 スロット triple buffer、RGBA8 premultiplied last、`SC_RENDER_SCALE = 1.0`）。
- 共有ファイル `/private/var/tmp/jinsb_canvas_<pid>_<n>.bin` を jinsb が `open/ftruncate/mmap(MAP_SHARED)`、SpringBoard が `rl_c("open"/"mmap")` で同じファイルを map。描画後に `__sync_synchronize()` してから SpringBoard 側で `CGBitmapContextCreate` → `CGBitmapContextCreateImage` → `[CALayer setContents:]`。
- SpringBoard の `ScriptCanvasRootView`（twin クラス）に `- (void)sc_displayTick:(id)link` を追加し、SpringBoard の `CADisplayLink`（`[CADisplayLink displayLinkWithTarget:gRoot selector:@selector(sc_displayTick:)]`、`[NSRunLoop mainRunLoop]` + `NSRunLoopCommonModes`）の target にする。tick は hook 経由で jinsb 側の `sc_display_tick()` を実行する。
- `preferredFrameRateRange` は **公開 setter `setPreferredFrameRateRange:` のみ**を `respondsToSelector:` 確認の上、HFA（3 float）を v0/v1/v2 に直接入れて `objc_msgSend`（fixes7 の安全経路と同じ）。対象は CADisplayLink。範囲は `CAFrameRateRangeMake(min, maximumFramesPerSecond, preferred)`：`targetFps >= 60` なら min=60, preferred=clamp(targetFps,max)，`targetFps < 60` なら min=preferred=targetFps。ログは `[scriptcanvas] frame rate request: targetFps=... deviceMax=... preferredFrameRateRange=lo/hi/pref applied=%d driver=...`。
- CADisplayLink は scene 更新時のみ `targetFps` に従って描画（`gPendingScene` → `gActiveScene`、`gNeedsDraw`、`1.0/target - 0.00025` の間隔判定）。scene が来ていないフレームは再描画しない。回転は従来どおり `rotation` 90/270/180/0 を canvas と同じ y-down ユーザ座標で適用。
- CADisplayLink が作成できない / 1.2 秒 tick が来ない / tick が 1.5 秒止まった場合は、jinsb 側の 60 Hz dispatch source timer に自動フォールバック（`driver=timer`、ログ `display driver: fallback 60 Hz timer (...)`）。`overlay.status()`/`title()` の監視で切替。
- ops は従来形式を完全再現: `line`, `poly`, `rect`, `corners`, `circle`（**`fill:true` 塗りつぶし対応**、headFill 用）, `text`（CoreText: Helvetica/Menlo, weight>=600 bold, align, shadow stroke, maxw 横縮小）, dash, rgba()/#rgb/#rrggbb/#rrggbbaa。
- `loadHTML` / `eval` は API 互換のため残置（native では no-op、ログで明示）。`show/hide/reset/shown/draw/title/orientation/status` も維持。
- status/title:
  - `overlay.status()` に `mode` / `renderer` / `rendererMode` = `native`、`driver`（`CADisplayLink`/`timer`/`none`）、`maximumFramesPerSecond`、`preferredFrameRateRange {min,max,preferred,applied,selector}`、`fps`、`drawFps`、`targetFps`、`draw_ms`、`ops`、`renderRotation`、`viewport`、`window {layerId, webviewId:"0x0", renderer:"native", ...}`、既存の backpressure 診断キーを維持。
  - `overlay.title()` は旧形式 `rdy=1;fps=..;dfps=..;tfps=..;draw=..;ops=..;rot=..;vw=..;vh=..;dpr=..;vvo=0,0;vvh=..;mode=native;driver=..` を合成。
- タッチ貫通は AXUIPassiveWindow（無ければ ScriptCanvasWindow + 強制 remote hitTest/pointInside nil）+ `userInteractionEnabled=NO` + CALayer のみ（userInteraction なし）で維持。

## 2. KnivesESP v1.1.9（JS 同期 + 頭マーカー + head-only + 読みゲート）

### prefs（`source/tweaks/KnivesESP/package.json`）
- `lineWidth` スライダー 0.5〜3 step 0.25 既定 1
- `showHeadMarker` 既定 ON、`headFill` 既定 OFF、`headColor` 既定 `#FF3B30`
- `showBones` 既定 **OFF**
- `captureProtection` choice: `通常（スクショ・録画に映る）` 既定 / `保護（スクショ・画面録画に映らない）`
- NOTE 日本語追加（ボーン OFF=head-only、頭マーカー、線の太さ、画面キャプチャ保護）。

### 頭マーカー
- ボーン表示とは独立に `showHeadMarker` が ON なら常に丸を描画。既定は赤 `#FF3B30` 輪郭、`headFill` ON で `{t:'circle', fill:true, lw:0}`、`headColor` 変更可。
- `showBones=true`: 全骨キャッシュから実頭（head → FACIAL_head → 無ければ neck+0.22m）を `headPoint` に使用。
- `showBones=false`: 軽量 head-only で実頭（下記）を使用。見つからない/骨格未解決なら `cx=(l+r)/2`, `cy=box.t+0.9*hr` の box 上端フォールバック。
- テストで demo の box 上端座標一致・実頭座標一致・headColor/headFill/showHeadMarker OFF を検証。

### showBones=false の軽量 head-only 経路
- **全 15 関節・全 boneMap・骨キャッシュは読まない**。box は従来の entity 身長ベース（`ENTITY_HEIGHT` + camera fov/depth、最小幅/高さ 3/6 px クランプ）。
- 骨格チェーン（comp → poseCtx +0xD0 → holder +0xA8 → begin/end +0x10/+0x18、stride 0xA0、count 40..512）だけを解決（`resolveHeadOnlySkeleton`、1 秒ごとに再検証、候補は primary component → `_skeleton` attribute → 他 component slot）。
- 頭ボーン index の探索（`scanHeadRig`）: bone entry `+0x88` の binfo → `+0x58` の name record（`+0x0C` len, `+0x18` chars）を順に読み、`headBoneScore` で `biped head`/`facial_head`/head 系の **最初の一致で即停止**。IK/socket/attachment 等は除外。見つからなかった場合のみ full scan 中に見つけた neck index を保持。
- 結果は **rig 単位キャッシュ**（bone array `begin` pointer キー、`head`/`neck`/`count`）。新規 rig の探索は 250 ms レート制限。
- 座標読みは **頭ボーン 1 本の local 12B のみ**を 15〜20 Hz（`headOnlyIntervalMs`: 検出 >8 体で 15 Hz、遠距離 >120 は 1.5 倍間隔）。head が無い rig のみ neck local を 1 本読み、モデル空間 +Y に `HEAD_NECK_OFFSET_Y=0.22m` を加算。
- `showBones=true` は従来どおり全 15 関節（boneHz 20、boneIntervalMs）＋棒人間＋タイト枠＋実頭。
- 診断: `diag.headOnlyMode`, `diag.headReadsAvg`, `diag.headOnlyReads`, `diag.headOnlyRefreshes`, `diag.lastHeadOnlyRefresh`。エンティティ status に `headOnlySkeleton`, `headPoint`, `hasSkeleton`（全骨解決時のみ true）, `boneCount`（head-only 時は 0 表示）。

### 読み取りゲーティング
- props/HP/名前/陣営:
  - `showHpBar` ON のみ `health`/`max_health` を読む（`entityReadHealth`/`refreshEntityHealth` も OFF なら即 return）。
  - `showNames` ON のみ `name`/`ai_config_name`/`role_id`/`head_url`/`is_dying` と instance `ori_name` を読む。
  - `useTeamPalette` ON のみ `faction` prop と instance `team`/`faction` 候補を読む。
  - 3 つすべて不要なら `propEnsureChain`/`propClassMap`/`entityPropsUpdate`/slot 読みを丸ごとスキップ。`PROP_WANT` と class map キャッシュは動的（wantKey 変更で遅延再構築）。
- 描画対象ゲーティング: `buildOps` で `onScreenMargin`・`maxDistance`・`hideBots`/`showTeam`・`maxEntities` 近い順を通過した最終候補のみ `updateDrawCandidateProps` → props/HP 読み、`buildEntityVisual` → 骨/頭読み。AOI 全員には base instance attrs（model/is_in_team/id/bot flags）だけ。
- 骨/頭:
  - `showBones=false && showHeadMarker=false` → スケルトンチェーン/head index/head 読み/15 関節読みを一切行わない（model の `_skeleton` attr 収集も行わない）。
  - `showBones=false && showHeadMarker=true` → 上記 head-only。
  - `showBones=true` → 全骨。showHeadMarker OFF 時は追加の head/neck キャッシュ更新をしない。
- instance attrs `ENT_ATTRS` は動的（常に model/is_in_team/bot flags/id、showNames ON で ori_name、useTeamPalette ON で team/faction）。
- 設定変更時は static/prop/health throttle と model/staging をリセットして即反映（描画されていた OFF 設定の値もクリア）。
- 診断: `propStats.wanted`, `propStats.attrKeys` を追加。

## 3. 画面キャプチャ保護（captureProtection）

- prefs: `captureProtection` = `通常（スクショ・録画に映る）`（既定）/ `保護（スクショ・画面録画に映らない）`。JS は毎 tick `overlay.setCaptureProtection(cfg.captureProtection)` を呼び、native は値が変わった時だけ即時切替。
- 前回の `recordMode`（`UIScreen.isCaptured` で隠す）は prefs/JS から削除。native 側の `isCaptured` 監視・`recordMode` API は互換/診断用に残置し、既定は「見せる」で自動非表示は行わない（`recording` は status に出す）。
- 保護モードの native 実装（`ScriptCanvas.m`）:
  1. 初回に候補を runtime 調査しログ: `_UISecureWindow` クラス有無、UIWindow / UIView / UIWindowScene / CALayer に対して secure/capture/protect/snapshot/record を含む候補セレクタ（`_setSecure:`, `setSecure:`, `isSecure`, `_isSecure`, `secure`, `setSecureTextEntry:`, `secureTextEntry`, `_setSecureWindow:`, `setSecureWindow:`, `_setSecureMode:`, `setSecureMode:`, `_setCaptureProtected:`, `setCaptureProtected:`, `isCaptureProtected`, `_setScreenCaptureProtected:`, `setScreenCaptureProtected:`, `_setPreventsScreenCapture:`, `setPreventsScreenCapture:`, `_setDisableCapture:`, `setDisableCapture:`, `_setSnapshotProtected:`, `setSnapshotProtected:`, `_setRecordProtected:`, `setRecordProtected:`, `_setCaptureProtection:`, `setCaptureProtection:`, `_setAllowsScreenCapture:`, `setAllowsScreenCapture:`, `_setContentProtection:`, `setContentProtection:`, `_setSecureContent:`, `setSecureContent:`, `_setLayerSecure:`, `setLayerSecure:`, `setFilters:`, `filters`）を `respondsToSelector:` で確認し、`[scriptcanvas] capture protection candidates: ...` を出力。
  2. 適用手順: Window の安全な BOOL setter（`_setSecure:`, `setSecure:`, `_setSecureMode:`, `setSecureMode:`, `_setCaptureProtected:`, `setCaptureProtected:`, `_setScreenCaptureProtected:`, `setScreenCaptureProtected:`, `_setPreventsScreenCapture:`, `setPreventsScreenCapture:`, `_setDisableCapture:`, `setDisableCapture:`, `_setSnapshotProtected:`, `setSnapshotProtected:`, `_setRecordProtected:`, `setRecordProtected:`）を respondsToSelector 確認の上で `@try` 付きで YES 設定 → 検証 getter（`isSecure`/`_isSecure`）があれば値を確認 → 未適用/未検証なら CALayer の setter → さらに **`isSecureTextEntry=YES` の UITextField を overlay root に追加し `becomeFirstResponder`**（公開の secure UITextField フォールバック）。使用方式を `captureMethod` として記録。
  3. 失敗・例外時は通常描画にフォールバック（`active=0 method=none (fallback: normal rendering)`）。private 呼び出しはすべて respondsToSelector ガード + `@try` で、respring/クラッシュを避ける。`常に隠す` 用の secure window 差し替えや録画検知非表示は採用していない。
  4. 設定を通常へ戻すと setter を NO に戻し secure UITextField を remove/resign、`captureProtected=false`。
- diagnostics: `overlay.status()` に `captureProtection`, `captureProtected`, `captureMethod`, `captureCandidates`, `recording`, `recordMode`, `hiddenForRecording`, `visible`, `recordMethod` を追加。KnivesESP `espStatus().capture` に `mode`, `protected`, `nativeMode`, `recording`, `visible`, `renderer`, `driver`, `method` を追加。
- タッチ貫通・回転・透過・120fps 描画は保護モードでも変更なし（window/hitTest/CADisplayLink/bitmap は共通）。

## 4. Host tests

`node tools/test_knivesesp.js` → **249 PASS / 0 FAIL**（`tools/test_knivesesp.js` + `tools/test_knivesesp_mem.js` の統合実行）。
主な追加検証:
- ScriptCanvas: native 描画経路（WebKit 不使用）、CADisplayLink + 公開 setPreferredFrameRateRange のみ、fallback timer、shared memory/triple buffer、rotation、ops/circle fill/text/dash/rgba、status/title、API 互換、captureProtection の候補 probe・log・安全適用・status キー。
- KnivesESP: 既定 showBones OFF + head-only の実頭（head/FACIAL_head、bot head index 2）と box 上端フォールバック、showBones ON の実頭/全骨、headColor/headFill/showHeadMarker、読みゲート（showHpBar/showNames/useTeamPalette OFF で該当読み 0、maxEntities=1 で非描画候補の props/骨 0、bones+headMarker OFF で skel 読み 0、再 ON で再開）、captureProtection の既定/保護送信と diagnostics。

## 5. CI / Release

- CI: `.github/workflows/mcp-overlay.yml`（paths-ignore に `ESP_FIXES11.md` 追加、release ノートに Fixes11 の説明を追加）。
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53056530780>（`success`、2m48s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト **249 checks PASS**、commit `6f577f3`）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,745,982 bytes**、SHA256
  **`1d94be0779ecf5fb5d35f86211bb06acca0a712d525da3efaa76913065756f15`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。
- 生成 tweak assembly `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は CI artifact と一致させて同期済み
  （`ScriptCanvas_ScriptCanvasHtml.s` は変更なしと一致）。

## 6. 実機確認（Breaker / オーナー向け）

1. 通常モード: スクショ・画面録画に ESP が映る。`overlay.status()` / `espStatus().capture` が `captureProtection=通常...`, `captureProtected=false`。
2. 保護モード: `captureProtection=保護...` に切替（即反映）。ログ `[scriptcanvas] captureProtection=保護...`, `capture protection candidates: ...`, `capture protection applied/fallback-normal: ... method=...` を確認。iPad の画面録画・MCP スクショで ESP が映らないこと、物理画面では通常通り見えること、タッチ貫通・回転・120fps が維持されていることを確認。
3. `captureMethod` が `UIWindow._setSecure:` / `secureUITextField` / `CALayer...` のどれになったか記録。映る場合はログの候補一覧と `captureCandidates` を元に別候補/実機差を確認。
4. showBones 既定 OFF で `espStatus().diag` の `headOnlyMode=true`, `headReadsAvg` が 1 体あたり最大 1 読み/更新程度、`skelRefreshes=0`、box が身長ベース、頭マーカーが実頭または box 上端。showBones ON で従来の棒人間/タイト枠/実頭。
5. 画面収録をしない通常使用で 120fps / drawFps / targetFps を確認。
