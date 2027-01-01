# Fixes18 — 描画を WKWebView Canvas（安定60fps）に復帰・メモリ参照を非同期化し常に最新sceneを表示（KnivesESP v1.1.16）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/cormorant`）。関連: [ESP_FIXES17.md](ESP_FIXES17.md) / [ESP_FIXES16.md](ESP_FIXES16.md) / [ESP_FIXES12.md](ESP_FIXES12.md) / [ESP_UPSTREAM_260.md](ESP_UPSTREAM_260.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。
**実機 MCP は未使用（オフライン改修のみ）**。fixes17 IPA 実機で `espStatus()` は最新なのに表示レイヤーが古いフレームのままになる重大バグを受け、
オーナー方針「120より**安定60優先、描画は Canvas(WKWebView) に戻す**。その代わりメモリ参照プロセスを非同期にし、描画には常に最新の値が表示されるようにする」に基づく改修。
（native CoreGraphics renderer の zero-copy CGImage 修正タスクは停止し、native は実験用として残置。**既定は Canvas**。）

---

## 1. 背景・原因（fixes17 実機）
- fixes17 IPA 実機（iPad13,4、ゲーム前面・jinsb バックグラウンド）で、`espStatus()` は `avatars=18, bot=17, loop=30Hz`、
  `overlay.title()` は `fps=60.0;dfps=29;draw=9.7;ops=23;rot=90` と最新なのに、**MCP スクリーンショット／表示レイヤーだけが
  数秒〜数十秒前の古いシーンのまま**（stats `0 players`、progress `avatars 1` 等）で、箱・頭・スネア線の位置が更新されない／
  出たり消えたりした。
- 原因は native renderer の documentation 済み zero-copy present: 3 スロット分の**永続 CGImage** を毎フレーム同じポインタのまま
  `CALayer.contents` に再設定していたため、CA が同一 contents をキャッシュして再アップロードせず、表示だけが古いフレームのまま
  残った（fixes18 の別タスクで原因特定・native zero-copy 修正は停止）。
- さらに旧 WKWebView 時代は scene を 120Hz で送りすぎて backpressure が出ていたため、単純な WebView 復帰ではなく
  「読み取り（メモリ参照）と描画を非同期分離し、描画へは最新 scene だけを最大 60Hz で供給する」構成にした。

---

## 2. 設計・実装

### 2.1 A) WKWebView Canvas renderer 復活（既定）
`tweak_sources/ScriptCanvas/ScriptCanvas.m` / `ScriptCanvasHtml.m`:
- pre-fixes11（`3836f1b` 等 fixes10 時点）の WKWebView Canvas renderer を復活し、**既定レンダラーを Canvas（`gRendererMode=0` = webview）**にした。
  - SpringBoard 上の `AXUIPassiveWindow`（または `ScriptCanvasWindow` + 強制 remote hitTest nil）の `gRoot` に透過 `WKWebView` を全面配置。
    `opaque=NO`, `backgroundColor=clearColor`, `userInteractionEnabled=NO`、scrollView は `scrollEnabled=NO` /
    `userInteractionEnabled=NO` / `panGestureRecognizer.enabled=NO` / `contentInsetAdjustmentBehavior=Never` /
    `contentInset=Zero` / `insetsLayoutMarginsFromSafeArea=NO`（safe-area 補正なし）、`sc_reinforce_passthrough()` で
    scrollView/WKWebView/root 配下の操作を無効化（タッチ貫通維持）。
  - `preferredFrameRateRange` は公開 setter のみで **60fps 固定キャップ**（`SC_CANVAS_MAX_FPS=60`、`min=max=preferred=min(60, deviceMax)`）を
    window / root / WKWebView / scrollView に適用（ProMotion 120 は使わない）。
  - 向き・回転は従来どおり `overlay.orientation()`（SpringBoard activeInterfaceOrientation 優先）と HTML canvas の論理 upright 変換
    （rot 90: translate(W,0) rotate(+PI/2), 270: translate(0,H) rotate(-PI/2), 180: translate(W,H) rotate(PI), 0: identity）、
    `width=innerWidth*dpr`, `height=innerHeight*dpr`、`g.setTransform(DPR,0,0,DPR,0,0)` で描画（dpr2/3）。
  - `ScriptCanvasHtml.m` の Canvas2D renderer は既存の全 op に対応: `line` / `poly`（closed 含む）/ `rect`（fill 含む）/
    `corners` / `circle`（**fill:true で塗りつぶし** = headFill）/ `text`（align/weight/size/mono/color/shadow/maxw）/ `dash` /
    rgba・#hex 色 / lineWidth 等。KnivesESP の `buildOps`/`drawEntitiesOps`/`drawChromeOps` の全 op をそのまま描画できる。
  - 旧 dirty フラグ方式を廃止し、`window.__frame(scene)` は **`latestScene`（`S`）を上書きするだけ**、rAF ループは毎 due フレームに
    最新 `S` を描画する（`targetFps` は 60 上限。`S` が無い最初の間は title のみ更新）。古い scene のキューは持たない。
  - title は `rdy=1;fps=...;dfps=...;tfps=...;draw=...;ops=...;rot=...;vw=...;vh=...;dpr=...;vvo=...;vvh=...;seq=...;lhz=...;mode=webview;driver=rAF`
    を返し、`fps`（rAF 実測）/ `dfps`（描画実測）/ `tfps`（適用上限 = 60 以下）/ `ops` / `rot` / viewport / `lhz`（loopHz）を
    既存 KnivesESP `pollRenderTitle` がそのまま解釈できる。
  - API 互換: `show/hide/shown/reset/draw/loadHTML/eval/title/orientation/status/setRecordMode/recordMode/
    setCaptureProtection/captureProtection/setCaptureProtectionMethod/captureProtectionMethod/setPresentMode/presentMode/
    setRendererMode/rendererMode` を維持・追加。
    - `loadHTML` は WebView に custom HTML を再ロード（`reset` で default に戻る）、`eval` は WebView で JS 実行。
    - `recordMode`（`見せる` / `録画中は隠す`）は `UIScreen.isCaptured` + `UIScreenCapturedDidChangeNotification` + 表示ビュー
      `hidden` で従来同様に動作（Canvas は `gWebView.hidden`）。
    - `captureProtection`（通常/保護）は設定・API・prefs を壊さず維持。Canvas では通常描画を優先し、保護指定時は
      `captureMethod='none (auto fallback: normal rendering; webview canvas keeps normal rendering; capture matrix is native-only)'`、
      `captureProtected=false` 等を status に返す（実験的 secure UITextField matrix は実験用 native renderer 側に残置）。
- **native renderer は実験用として残置**: `overlay.setRendererMode('native')` / `overlay.rendererMode()` で切替可能
  （既定は `'webview'`）。native 側の fixes11〜18 のコード・captureProtection matrix・CADisplayLink/timer driver は削除せず残す。
  `rendererMode` を切り替えると現在の renderer を teardown し、必要なら再 show する。`overlay.status().mode` / `renderer` は
  `webview` または `native`。
- `AppEngine` ヘッダは `python tools/make_app_engine.py` で再生成（`script_canvas_set_renderer_mode` / `script_canvas_renderer_mode` /
  `script_canvas_set_present_mode` / `script_canvas_present_mode` を追加）。

### 2.2 B) メモリ参照の非同期化＋常に最新 scene を表示
**JS（`source/tweaks/KnivesESP/tweak.js`）**:
- **読み取りループ**は従来どおり `updateHz`（**既定 60**、5〜120）で tick: メモリ読み・entity 更新・`buildOps` で scene 構築。
  `overlay.draw` は読み取りループを待たない（native `draw_json` は最新 scene を置いて即 return する非ブロッキング設計）。
- **publish（`overlay.draw`）を最大 60Hz に分離**: `updateHz <= 60` のときは毎 tick、`updateHz > 60`（例 120）のときは
  `CANVAS_PUBLISH_MIN_MS=15ms` 間隔に間引き、間の scene は `publishPendingScene` に**上書き（最新のみ）**する
  （`publishCoalesced++`、`builtScenes++`、`publishedScenes++`）。古い scene のキューは作らない。
- `sceneKey` は `{rotation, ops, targetFps}` で従来どおり同一 scene skip を維持（`loopHz` は scene に含めるが key から除外）。
  scene には `loopHz`（実測 loop Hz）を追加し、WebView title の `lhz=` 経由で `overlay.status().loopHz` に反映。
- `renderFps` は **Canvas では 60 上限**（`resolveRenderFps()` が `maxFps=min(deviceMax,60)` で clamp。設定値 90/120 は維持するが
  実効 targetFps は 60。既定 60）。
- `pollRenderTitle` が `overlay.status()` から WebView 診断（mode/renderer/engine/htmlMode/pushes/sends/coalesced/sceneSeq/sentSeq/
  pending/inFlight/sendTimeouts/lastSceneAgeMs/loopHz/sendRttMs/sendEwmaMs/lastSendMs/lastSendAgeMs と fps/drawFps/targetFps/ops）を
  取り込み、`espStatus().render` / `draw` / `diag` に出力。5 秒ログに
  `mode= dfps= tfps= push= send= coal= seq= pend= flight= lage= lhz= present=` を追加。
- fixes17 の renderer 未 tick 時の stale recovery 抑止・recoverOverlay の指数 backoff、fixes16 の captureProtection prefs/API・
  検知 collapse recovery は維持。

**native / WKWebView（latest-scene pipeline）**:
- `script_canvas_draw_json`（Canvas モード = `sc_webview_draw_json`）は検証後、**`gLatestSceneJSON` 1 個だけに最新 scene を保存**
  （前の pending が残っていれば `gCoalesced++` で上書き）。`gSceneSeq++`, `gSceneLastAt=now`, `gPushes++`, `gLastBytes=len`。
- **in-flight 1 本のみ**: `gSendInFlight` が真なら evaluateJavaScript を増やさず return。空いていれば `gLatestSceneJSON` を取り出し
  `gSendInFlight=YES; gSendStartedAt=now` として **`window.__frame(<json>);` を 1 回だけ evaluateJavaScript**（completionHandler 付き）。
  completion で `gSendInFlight=NO` / `gLastSendAt` / `gSendRttMs` を更新し、その間に新しい pending があれば
  `dispatch_async(rl_tweak_queue(), sc_webview_send_latest())` で**最新 1 回だけ**送る。古い scene を順番に送る待ち行列は持たない。
- **timeout guard**: completion が 0.5 秒（`SC_SEND_TIMEOUT_S`）返らない場合は in-flight を解除して `gSendTimeouts++` し、最新を再送
  （ブリッジ/WebContent 不調でも latch しない）。WebView 世代 `gWebViewGen` を completion が確認し、teardown/reload 後の古い
  completion は無視。
- `window.__frame` は `latestScene` を上書きするだけ、rAF は常に最新 scene を描画。読み取りが遅い／一瞬止まっても Canvas は
  最後の最新 scene を 60fps で描き続ける。シーン内座標は読み取りループ最新値で、描画は読み取りを待たず、読み取りも描画を待たない。
- status（`overlay.status()`、mode=webview）: `mode=webview`, `renderer=webview`, `driver=rAF`,
  `driverReason='WKWebView canvas requestAnimationFrame (60 fps cap; latest-scene coalesce)'`, `engine='latest-scene-coalesce'`,
  `fps`, `drawFps`, `targetFps`, `draw_ms`, `ops`, `renderRotation`, `renderScale`（dpr）, `preferredFrameRateRange`,
  `pushes`, `sends`, `coalesced`, `sceneSeq`, `sentSeq`, `pending`, `inFlight`, `send_timeouts`, `dropped`,
  `last_scene_age_ms`, `last_send_ms`, `last_send_age_ms`, `send_rtt_ms`, `send_ewma_ms`, `last_drop_age_ms`,
  `last_drop_reason`, `backpressured`, `probe_sends`, `backpressure_drops`, `last_scene_bytes`, `loopHz`,
  `title_age_ms`, `viewport`, `window`（webviewId/layerId）, `orientation`、record/capture 互換キー一式を返す。
- ログ: `[scriptcanvas] WKWebView created id=0x... bounds=... html=...; renderer=webview mode=webview driver=rAF cap=60fps
  deviceMax=... preferredFrameRateRange=60/60/60 applied=... engine=latest-scene-coalesce`、`[scriptcanvas] WebContent ready
  (title=...)`、`[scriptcanvas] rendererMode=webview|native ...`、`evaluateJavaScript failed: ...`（例外時）。

### 2.3 KnivesESP v1.1.16 / prefs / NOTE
- `package.json`: version **1.1.16**（既存 31 キー維持）。`updateHz` の既定を **60** に変更（slider 5〜120 は維持）。
  `renderFps` は選択肢（自動/60/90/120）・既定 60 を維持しつつ、Canvas では実効 60 上限。【性能】NOTE を
  「描画は Canvas(WKWebView) の安定 60fps（描画FPSは60上限、ProMotion端末でも90/120設定は60で動作）。更新レート(Hz)は既定60推奨
  （5〜120可、メモリ読み取り/シーン構築のループ速度）。読み取りと描画は非同期で、描画へのscene供給は最大60Hz・常に最新のみ
  （古いsceneは上書き、キューを貯めない）。読み取りが120Hzでも描画は60Hz、読み取りが一時止まってもCanvasは最後の最新sceneを
  表示し続けます。ANE接続では15〜20Hz推奨（ANE carrier 頭打ち）。loop fpsは実測ループ速度です。120設定にすると読み取り負荷・
  発熱が増えるため60推奨。描画方式の既定はCanvasで、ネイティブ描画は実験用です。」に更新。
- 5 秒定期ログに Canvas 診断（mode/dfps/tfps/push/send/coal/seq/pend/flight/lage/lhz/present）を追加。
- `esp-repo` / `default_source.json` を 1.1.16 に再生成（`packages/com.34306.knivesesp-1.1.16.json`、古い版は削除）。

### 2.4 TouchGuard 合流・共存（`shafuneko/touchguard`）
- 別ブランチ TouchGuard（ゴーストタッチ抑止 tweak）を esp に合流後に rebase/merge し、**同一 IPA に ESP(Canvas) と TouchGuard の両方**を同梱
  （合流後の esp で CI/Release を 1 回だけ実行）。`Script.m` / `ScriptCanvas` / `ViewController` / Prefs / MCP / workflow / tests /
  `default_source` / `esp-repo` の競合を解消。
- 共存確認（host tests + 実機手順）: TouchGuard のウィンドウ/タッチ吸収は `AXUIPassiveWindow` の ESP overlay window とは別ウィンドウ・
  別 tweak で、ESP 側は `userInteractionEnabled=NO`・scrollView/WKWebView 操作無効・hitTest nil・forced remote hitTest nil を維持するため、
  ESP 表示とタッチ貫通を壊さない。TouchGuard 側も ESP の window を対象にしない/表示を妨げないことを確認（合流後テスト）。

---

## 3. Host tests
`node tools/test_knivesesp.js` → **397 PASS / 0 FAIL**（TouchGuard 合流後の合計。KnivesESP/Canvas/TouchGuard 全チェック）。
追加・更新検証:
- Canvas HTML renderer: 回転 transforms / DPR サイズ / viewport title、`__frame` は latest overwrite（dirty/queue なし）、毎 due rAF で最新 scene 描画、
  targetFps 60 cap、title に `seq/lhz/mode=webview/driver=rAF`。
- native Canvas: WKWebView setup（透過・操作無効・scrollView inset Never/safe-area off・HTML load・frame rate 60/60/60 cap）、
  latest-scene coalesce（`gLatestSceneJSON` overwrite、`gCoalesced++`、in-flight 1 本、completion 後最新のみ再送、`SC_SEND_TIMEOUT_S=0.5`、
  `gWebViewGen` 世代ガード、teardown で reset）、title parser（fps/dfps/tfps/draw/ops/rot/lhz）、status の webview フィールド群、
  rendererMode 切替 API・ScriptCanvas.h/Script.m/AppEngine ヘッダ。
- JS: `espStatus().render/draw/diag` の webview 診断転送、async publish ソース検証、mem fixture で updateHz=120 の 12 tick に対して
  builtScenes=12 / publishedScenes=6（<=60Hz）/ publishCoalesced=6、read loop の loop.ticks が 12 のまま（描画にブロックされない）、
  スキップ tick の pending 上書きと次スロットで最新 publish、scene の loopHz、updateHz 既定 60、renderFps 60 cap。
- 既存の fixes16 captureProtection prefs/API matrix・検知 collapse recovery・fixes17 recovery backoff、native 実験コードのテストを維持。
- TouchGuard 合流後の既存 TouchGuard host tests も全て PASS（合流後 CI で確認）。

---

## 4. CI / Release（TouchGuard 合流後の 1 回のビルド）
- 合流: TouchGuard（`shafuneko/touchguard`）は origin/esp に合流済み（`5bfcec4` Merge remote-tracking branch 'origin/esp'
  into shafuneko/touchguard）で、本 fixes18 コミット `7341139` はその上に rebase 済み。**同一 IPA に ESP(Canvas) と
  TouchGuard を同梱**。`ScriptCanvas` / `ScriptCanvasHtml` の assembly は CI artifact と同期、TouchGuard assembly
  （`88977BBF06EF...`）・OverlayHUD・EspDemo は CI と一致（変更なし）。
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53143951352>（`success`、build 3m11s、`macos-26-intel` /
  Xcode SDK 26.5、ホストテスト **397 checks PASS**、commit `7341139`、生成 tweaks: OverlayHUD / EspDemo / ScriptCanvas /
  TouchGuard）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **4,206,713 bytes**、SHA256
  **`895e2ea18069cbdc10c626253355fc2668082461468c959ce2ac97f0d6a170d9`**
  （fat `arm64e + arm64e.x1`、lipo: `arm64e unknown(16777228,12)`、bundle id `com.shafuneko.jinsb.mcp`、
  `FAT CHECK OK` / `SYMBOL CHECK OK`。シンボルに `_script_canvas_*` と `_touchguard_status`,
  `_touchguard_start_recording`, `_touchguard_stop_recording`, `_touchguard_add_circle`, `_tg_cluster_points`,
  `_tg_hit_any` の両方を確認）。
- `esp-repo/repo.json`（version 1.1.16 / `packages/com.34306.knivesesp-1.1.16.json`、sha256
  `d9baa735472a211d4bcf4fe3847000522de8450388e2c6d4d510be8bbc83bc37`、208,108 bytes）は `esp` に push 済み。
  raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` と
  `packages/com.34306.knivesesp-1.1.16.json` が **1.1.16** を返すことを確認済み。
- 生成 assembly 同期: `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s`（1,379,366 bytes、SHA256
  `19F738131782F4FE2BFCBACB5CCD9CF5C01A25BD97989EF8A2EBC7734E5EF506`）、
  `ScriptCanvas_ScriptCanvasHtml.s`（6,253 bytes、SHA256
  `05A21DF6A7979696747D77AEA075DF27F8EC512B8D80B82831A639D83E6AD430`）。

---

## 5. 夜の実機確認手順（Breaker / オーナー）

前提: 合流後の新 IPA（arm64e + arm64e.x1、署名ツールで署名）をインストールし、Sources で KnivesESP を **1.1.16** に UPDATE。
1. **描画方式の確認**: ゲーム前面・jinsb バックグラウンド（fixes17 の失敗条件）で ESP を表示。
   `overlay.status()` が `mode=webview`, `renderer=webview`, `driver=rAF`, `engine=latest-scene-coalesce`、`fps≈60`（実測）、
   `drawFps≈60`（または設定 updateHz）、`targetFps=60`、`renderRotation` が端末向き、`pushes`/`sends`/`sceneSeq` が増加、
   `last_scene_age_ms` が小さい（数十 ms 以内）、`pending`/`inFlight` が 0/1、`send_timeouts=0`、`lastError=''` を確認。
   画面の stats・progress・箱・頭・スネア線が **同時刻の espStatus() と一致して毎フレーム更新**され、古いフレームのまま残らないこと。
2. **非同期・最新表示の確認**: 射撃場で敵が動く／カメラ回転時に位置が遅れなく追従すること。`espStatus().render` で
   `pushes/sends/coalesced/sceneSeq/loopHz/lastSceneAgeMs/builtScenes/publishedScenes/publishCoalesced` を確認。
   5 秒ログの `mode=webview dfps=... tfps=60 push= send= coal= seq= pend= flight= lage= lhz= present=` を記録。
   `push - send ≈ coalesced + pending(0/1)` が概ね成立し、古い scene が溜まっていないこと（`inFlight` は常に 0/1）。
3. **更新レート**: 既定 `updateHz=60` で `loop≈60Hz`・描画 60fps 安定を確認。`updateHz=120` に設定して
   `loop≈120Hz`、`builtScenes` が読み取り tick 数、`publishedScenes` が約 60Hz に間引かれ、`publishCoalesced` が増える
   （描画は 60fps を超えない、古い scene を順番に描かない）ことを確認。`updateHz=30` では 30Hz 供給・描画は最後の scene を維持。
   `renderFps` を 90/120 にしても `targetFps` は 60 のまま（Canvas 60 上限）。
4. **読み取り一時停止/復帰**: ゲーム内で一時的に読みが止まっても Canvas は最後の最新 scene を表示し続け、
   再開後は次の publish で最新に追従すること。`espStatus().render.lastSceneAgeMs` が増えても表示が消えないこと。
5. **fixes17 回帰**: `driver=rAF` で `lastTickAgeMs=-1` でも `nativeStarted` は title fps>0 で true になり、
   `recoverCount` が連発しないこと（WebView の title 不更新が続く場合のみ recovery/backoff が働く）。
6. **TouchGuard 共存**: TouchGuard を ON にした状態で、ESP overlay の表示・更新・タッチ貫通（ゲーム操作が TouchGuard/ESP に
   吸われない）が従来どおりであること。TouchGuard のゴーストタッチ抑止も従来どおり機能すること（両 tweak を個別/同時 ON）。
7. **captureProtection**: 通常モードで `captureProtection=通常` のまま（既定）表示確認。保護（実験的）を選んでも Canvas では
   通常描画が維持され、`overlay.status().captureMethod` に auto fallback 文言が出ることを確認。native 実験
   （`overlay.setRendererMode('native')`）は必要な場合のみ検証し、既定 `'webview'` に戻す。
8. **性能**: `overlay.status().fps/drawFps/targetFps`、`espStatus().loop`、5 秒ログで 60fps 安定・loop 安定を確認。
   120設定時の CPU/電池/発熱を記録。問題があれば `overlay.status()`（mode/driver/pushes/sends/coalesced/sceneSeq/
   last_scene_age_ms/loopHz/send_rtt_ms/send_ewma_ms/send_timeouts/lastError）、`espStatus().render/draw/diag`、
   5 秒ログ、`[scriptcanvas]` ログを共有する。
