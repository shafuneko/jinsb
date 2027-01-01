# Fixes19 — Canvas scene 送信の約2秒周期0.5秒停止を修正＋速度予測・カメラ/自機移動の遅延対策（evaluateJavaScript 完了待ち廃止＋KnivesESP v1.1.17）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/cormorant`）。関連: [ESP_FIXES18.md](ESP_FIXES18.md) / [ESP_FIXES17.md](ESP_FIXES17.md) / [TOUCHGUARD.md](TOUCHGUARD.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。
**実機 MCP は未使用（オフライン改修のみ）**。fixes18 IPA 実機（iPad13,4）で「約2秒ごとに ESP が一瞬止まる（約0.5秒 scene 更新が届かない）」重大バグの原因を特定・修正。

---

## 1. 原因（実機 fixes18 / KnivesESP 1.1.16）
- 実機 `overlay.status()`: `mode=webview`, `fps≈60`, `loopHz≈60/120`, `pushes` 増加、**`send_timeouts` が増え続ける**（例 75→103）。
- WebView 内で `window.__frame` の到着間隔を計測すると、**約2.1秒ごとに約500ms scene が届かない**（recvGaps 541/517/499ms…）。
  rAF 自体は 60fps で継続（WebContent は停止していない）。ちょうど `SC_SEND_TIMEOUT_S = 0.5` と一致。
- 原因: fixes18 の `sc_webview_send_latest()` が `evaluateJavaScript:completionHandler:` の完了を `gSendInFlight` で待ち、
  completion callback が遅延したタイミングで 0.5 秒 timeout まで次の scene を送らなかったこと。旧 fixes10 は
  `completionHandler:nil` で毎回送っておりこの停止はなかった（fixes18 の in-flight ゲートが作り込んだ退行）。
- 検証済み MCP JS ホットフィックス: `%TEMP%\tweak_v1116_evalhotfix.js`（旧 fixes18 native に対して WebView モード時は
  `overlay.eval('window.__frame(' + JSON.stringify(pubScene) + ');')` で直接送る）を `script_load` すると、500ms の到着ギャップが
  完全に消失（recvGaps 最大 ~118ms、big rAF gaps なし、loop 正常、title fps≈60/dfps≈40）。`overlay.eval` は native
  `script_canvas_eval` の `evaluateJavaScript:completionHandler:nil` を通り in-flight ゲートを通らないため。

---

## 2. 修正内容

### 2.1 native WebView 送信パイプライン（`tweak_sources/ScriptCanvas/ScriptCanvas.m`、新 IPA が必要）
- **completion 待ちゲートを廃止**: `gSendInFlight` / `gSendStartedAt` / `SC_SEND_TIMEOUT_S=0.5` / completion block を削除。
  scene 送信は必ず **`evaluateJavaScript:code completionHandler:nil`**（`window.__frame(<json>);`）で行い、完了を待たない。
- **最新 scene 1 個・最大60Hz（Canvas rAF 間隔）**:
  - `script_canvas_draw_json`（Canvas モード）は検証後、`gLatestSceneJSON` 1 個に最新 scene を上書き（前の pending が残っていれば
    `gCoalesced++`）。`gPushes++`, `gSceneSeq++`, `gSceneLastAt=now`, `gLastBytes=len`。古い scene のキューは貯めない。
  - `SC_CANVAS_SEND_MIN_MS = 15.0`（60Hz スロット）。`sc_webview_request_send_locked(now)` が前回送信からの経過を判定:
    - 15ms 以上経過 → その場で `sc_webview_send_latest_now()` が最新 1 個を `completionHandler:nil` で送信。
    - 15ms 未満 → `gFlushScheduled=YES`・`gSceneDelayed++`・`gFlushSerial` を進めて `dispatch_after` を `rl_tweak_queue()` に
      予約（遅延 `15 - 経過ms`）。その間に来た新 scene は `gLatestSceneJSON` を上書き（coalesce）し、予約 flush が次スロットで
      最新 1 個だけ送る（`sc_webview_flush_latest(serial)` は serial 不一致なら無視、送信時に予約を無効化）。
    - flush が早着して 14ms 未満だった場合は残り時間で再予約（scene は pending 維持、取りこぼしなし）。
  - `sc_teardown_webview` / `sc_scene_reset_locked` は `gFlushSerial++`・`gFlushScheduled=NO`・pending クリアで、古い遅延 flush を無効化。
  - `gWebViewGen` 世代ガード・`sc_reinforce_passthrough()`・Canvas 60fps 上限・透過 WKWebView 設定は fixes18 のまま。
- **eval 直送ホットフィックス経路の追跡**: `script_canvas_eval`（mode=webview）が `window.__frame(` で始まる scene frame を
  受けた場合、`evaluateJavaScript:js completionHandler:nil` で送信しつつ、同じ diagnostics を更新する
  （`gPushes++`, `gSceneSeq++`, `gSentSeq=gSceneSeq`, `gSceneSends++`, `gEvalSceneSends++`, `gSceneLastAt=now`,
  `gLastSendAt=now`, `gLastSendMs`, `send_ewma_ms`, pending draw_json があれば `gCoalesced++` で破棄・遅延 flush 無効化）。
  これにより JS の WebView eval 直送（fixes19 latency hotfix）でも `overlay.status()` の `pushes`/`sends`/
  `evalSceneSends`/`sceneSeq`/`last_scene_age_ms`/`send_ewma_ms` が最新値になる。
- **diagnostics の意味更新**（`overlay.status()` mode=webview）:
  - 新規: `sendEngine="latest-60hz-nil-completion"`, `sendMinIntervalMs=15`, `scheduled`（次スロット flush 予約中）,
    `delayedSends`（60Hz スロット待ちで flush 予約した回数）, `evalSceneSends`（overlay.eval 経由の scene 送信数）。
  - `inFlight` は常に `false`（completion を待たないため。互換キーとして維持）。`send_timeouts` は互換キーで常に `0`
    （in-flight timeout が存在しないため二度と増えない）。
  - `pushes` = 受理 scene 数（draw_json 受理 + eval scene frame）、`sends` = 実際の evaluateJavaScript:completionHandler:nil
    呼び出し数、`coalesced` = 送信前に pending を上書き/破棄した回数、`sceneSeq`/`sentSeq` = 最後に受理/送信した scene 連番、
    `pending` = 未送信の最新 scene の有無、`last_scene_age_ms` = 最後の scene 受理（draw_json または eval scene frame）からの経過、
    `last_send_ms`/`send_ewma_ms` = 同期 evaluateJavaScript 呼び出し時間、`last_send_age_ms` = 最後の送信からの経過、
    `send_rtt_ms` = completion を待たないため 0（互換キー）。
  - ログ: `evaluateJavaScript failed: ...` は例外時のみ。既存の `WKWebView created ... engine=latest-scene-coalesce` は維持。

### 2.2 KnivesESP JS（`source/tweaks/KnivesESP/tweak.js`、v1.1.17）
- **WebView 判定を確実化**: `isWebviewRenderer()` は `recordInfo.renderer/mode === 'webview'` を優先し、起動直後など未取得時は
  `overlay.status()` を呼んで `mode`/`renderer`/`sendEngine` を取り込み判定（native 判定も同様）。取れない場合は false で
  `overlay.draw` にフォールバック。
- **`publishSceneToOverlay(scene)` を正式 publish 経路に（latency hotfix 取り込み）**:
  - **WebView は常に `overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')` で最新 scene を直送**
    （`script_canvas_eval` は `evaluateJavaScript:completionHandler:nil`、旧 fixes18 native の完了待ちゲートも new native の
    draw_json 60Hz スロット待ちも通らない）。apex の live hotfix `%TEMP%	weak_v1116_latency.js` と同一経路。WebView の
    `__frame` が latestScene を上書きして即描画する。
  - `overlay.eval` が false/例外なら `overlay.draw` にフォールバック。WebView で `overlay.draw` が false/例外なら
    `overlay.eval` にフォールバック。非 WebView（native 実験レンダラー等）は `overlay.draw`（fixes19 native 修正済みの
    非ブロッキング latest-scene 60Hz coalescing）を使う。
  - **publish 間引き撤廃**: `CANVAS_PUBLISH_MIN_MS = 0`。updateHz 5〜120 の**読み取り tick ごとに publish**（最新上書き。
    JS 側 `publishCoalesced` は増えない）。古い scene のキューは作らない。native/WebView 側が最新のみを保持・表示する。
  - **worldStride**: `rec.onScreen || (dist>0 && dist<80)` は毎 tick `worldStride = 1`（近距離/画面内を120Hzで更新）。
    遠距離/オフスクリーンのみ従来どおり間引き（`dist>150 && !onScreen` でさらに倍）。live hotfix と同一。
  - 読み取りループ（updateHz 既定60・5〜120）、同一 scene skip、`builtScenes`/`publishedScenes`/`publishCoalesced`/`loopHz` 維持。
- **Canvas 即描画（`ScriptCanvasHtml.m`）**: `window.__frame(scene)` は `S=scene; recvSeq++; renderNow(performance.now(), true);`
  - `renderNow(t, immediate)` は最新 S を即描画（前回描画から **4ms 以内はスキップ**）。`immediate=false` の rAF 呼び出しは
    `targetFps`（最大60）間隔未満ならスキップ。rAF ループは継続し、`fps`（実測 rAF）/`dfps`（実測描画）/`tfps`/`draw`/
    `ops`/`rot`/viewport/`seq`/`lhz` の title 更新を維持する。リサイズ時は再描画。
- **diagnostics**: `recordInfo.sendEngine/scheduled/delayedSends/evalSceneSends` を `overlay.status()` から取り込み、
  `espStatus().render` に `sendEngine`, `scheduled`, `delayedSends`, `evalSceneSends`, `mode`, `engine`, `pushes`, `sends`,
  `coalesced`, `sceneSeq`, `sentSeq`, `pending`, `inFlight`, `sendTimeouts`, `lastSceneAgeMs`, `loopHz`, `sendRttMs`,
  `sendEwmaMs`, `lastSendMs`, `lastSendAgeMs`, `predictMs`, `predictEnabled` 等を出力。5秒ログに
  `sendEng=`, `evsend=`, `pred=...ms/ent=.../camPred=.../camO=.../camW=.../camRst=.../entRst=...` を追加。
- **version 1.1.17**、prefs 32 キー（`predictionMs` 追加）、`updateHz` 既定60・`renderFps` Canvas 60上限維持。【性能】NOTE に
  「scene送信はevaluateJavaScriptの完了待ちをせず最大60Hz・最新のみで行い、完了コールバック遅延による約2秒周期の停止を防ぎます。」
  と速度予測・即描画の説明を追加。`esp-repo/repo.json` は **KnivesESP 1.1.17** + **TouchGuard JS 1.0.1** の 2 パッケージ配信
  （`packages/com.34306.knivesesp-1.1.17.json`、旧 1.1.16 は削除）、`jinsb/default_source.json` 再生成。
- fixes16 captureProtection/detect、fixes17 recovery backoff、fixes18 Canvas、TouchGuard 共存は維持。

### 2.3 TouchGuard 合流
- push 前に `origin/esp` を fetch/rebase。今回は別セッションの **TouchGuard レコーディング修正**
  (`3a53d4b` hitTest + touchesBegan fallback + SpringBoard sendEvent hook / dedupe / diagnostics、`da2d94e` IMP 置換検証、
  JS **1.0.1** status/prefs live refresh、docs `d04b955`) が入っていたため取り込み、`esp-repo/repo.json`・
  `default_source.json` を KnivesESP 1.1.17 + TouchGuard native + JS 1.0.1 で再生成。**1 つの IPA に ESP(Canvas fixes19
  latency/prediction) + TouchGuard(native 録画修正 + JS 1.0.1)** を同梱。host tests は両方の native/JS テストを含む。

### 2.4 追加要件（オーナー）: 速度予測＋カメラ/自機移動の遅延対策
背景: Canvas60＋外部KRW読みのパイプライン遅延は「読みtick待ち(0–8ms) + publish/送信 + WebView rAF待ち(0–16.7ms) +
表示vsync(0–16.7ms)」で、**視点回転・自分の移動**で最も体感遅延が大きい（カメラが動くと全投影が動く）。fixes19 で
predictionMs（**slider 0〜80、既定35、0=OFF**）を追加し、描画投影のみ先読み補間する。読み取り・距離判定・検証は raw のまま。

**設定**: `predictionMs`（prefs slider min 0 / max 80 / step 1 / default 35）。`espSetConfig({predictionMs:0})` で
体感比較・OFF 可能。NOTE【性能】に「先読み補間、当てやすい/外しやすい/カクつく時は下げるか0、既定は実機調整前提」を明記。
`loadConfig` で 0..80 に clamp、`cfgSummary().predictionMs`、`espStatus().config.predictionMs`。

**エンティティ速度予測**（`updateEntityVelocity` / `predictEntityWorld`）:
- raw world 読み取り時刻 `rec.worldAt` 付きで速度を推定。`dt=(now-worldAt)/1000`、`v_inst=(P_now-P_prev)/dt`。
  2点目で `v=v_inst`、3点目以降は **EMA** `alpha=clamp(1-exp(-dt/0.045), 0.08, 0.85)` で
  `v += (v_inst-v)*alpha`。`|v|` は 30 m/s に clamp。
- **テレポート/リスポーン/大ジャンプ**: `dt<=0`、`dt>0.5s`、移動距離 `>15m`、速度 `>40 m/s` で速度リセット
  （`velValid=false`, `vel=[0,0,0]`, `entityResetCount++`）、2点の新サンプルで再開。
- **停止時減衰**: 同位置サンプル（距離 `<0.003m`）で `v *= 0.25`、`|v| < 2 m/s` なら `v=0, velValid=false`
  （静止後のゴースト移動なし）。
- **描画時のみ**: `lead = predictionMs/1000`、`predWorld = world + clamp(v * lead, max 3m)`。適用条件は
  **`rawOnScreen`（raw 投影で画面内）または raw 距離 `<80m`**、かつ `now - worldAt <= 250ms`（未読/古い値はOFF）。
  遠距離・オフスクリーン・未読は raw のまま。`rec.world` は raw を保持し、`rec.predWorld`/`rec.predActive` に予測を保存。
  距離 `rec.dist` は raw world と raw カメラ origin から計算、`rec.projRaw`/`rawOnScreen`/`rawInFront` も保持（検証用）。
- `buildEntityVisual` は `baseW = predActive ? predWorld : world` を頭/首/骨格の `boneWorld` に使い、`w2s`（予測カメラ）で
  投影。box/頭/骨/snapline に反映される。

**カメラ予測（自機移動・視点回転）**（`updateCameraPrediction` / `camPred`）:
- 生カメラ `cam`（origin/w/m/fov/flag430）は一切書き換えない。成功サンプルごとに履歴状態 `camPredState`（前回 origin/matrix/
  時刻、`velO`, `angVel`）を更新し、別オブジェクト **`camPred`** を作る。描画投影の `w2s()` は
  `predictionMs>0 && camPred.active && camPred.valid` のときだけ `camPred` を使用。`w2sRaw()` は raw カメラ。
- **origin 速度**: `v_inst=(O_cur-O_prev)/dt`、EMA `alpha=clamp(1-exp(-dt/0.035), 0.08, 0.85)`、2点目で初期化。
  clamp `|vO| <= 40 m/s`。停止（距離 `<0.002m`）は `vO *= 0.45`、`|vO| < 0.02 m/s` で 0。
  **`O_pred = O + vO * lead`**。
- **回転角速度（SO(3)）**: w2s のカメラ行列 `m` を row-major 回転 `R` に変換（`R = [m0 m3 m6; m1 m4 m7; m2 m5 m8]`）。
  相対回転 **`R_rel = R_cur * R_prev^T`** を `r = log(R_rel)`（axis-angle, Rodrigues: angle=acos((tr-1)/2),
  axis=(R21-R12, R02-R20, R10-R01)/(2 sin angle)）で回転ベクトル化し、`w = r/dt`。
  - **clamp**: 瞬時角速度を `12 rad/s` に clamp（`PRED_MAX_ANG_SPEED=12`, ~688°/s）、EMA
    `alpha=clamp(1-exp(-dt/0.030), 0.10, 0.85)`。停止（angle `<0.0004 rad`）は `w *= 0.4`、`|w| < 0.005 rad/s` で 0。
  - 外挿: **`R_pred = orthonormalize(exp(w * lead) * R_cur)`**（`lead=predictionMs/1000`、lead 回転角は
    `0.45 rad` (~26°) に clamp、Gram-Schmidt で正規化）。`expSO3` は Rodrigues、`mat3Log`/`expSO3` は単体テスト済み。
- **リセット**: カメラポインタ変更、カメラ chain NULL/fields unreadable/out of range、**注視カメラ `flag430=1`**、
  dt<=0 または >0.5s、origin jump（距離 >12m または速度 >50m/s = テレポート/リスポーン/カメラ切替）、
  angle jump（1サンプル >1.2rad または >25rad/s = 視点スナップ/カット）、space/self ポインタ変更、self model 変更、
  `resetAllCaches`。jump が起きた tick は raw カメラで描画し、次の正常サンプルから再開。`camPredState.resetCount`/
  `originResets`/`angleResets`/`lastResetReason` を diagnostics に出す。
- **生値維持**: `cam.ox/oy/oz/m/w/h/fov` は raw のまま（`espStatus().cam` は raw、`espStatus().cam.predicted` に予測
  origin/matrix/speed を併記）。`w2sRaw`/距離/検証/ゲートは raw カメラ、`w2s`/`buildEntityVisual` の投影だけが予測カメラ＋
  予測 enemy world を使う。

**診断（espStatus / overlay.status / 5秒ログ）**:
- `espStatus()` トップレベル: `predictMs`, `predictEnabled`, `prediction: { enabled, ms, maxMs, entityPredicted,
  entityVelValid, entityResetCount, cameraPredicted, camOriginSpeed, camAngularSpeed, camOriginVel, camAngVel, camResetCount,
  camOriginResets, camAngleResets, camResetReason, camPredictedTicks, maxOriginSpeed:40, maxAngularSpeed:12,
  maxLeadAngle:0.45, maxEntitySpeed:30, maxEntityMove:3, predictedCam:{active,origin,matrix} }`。
- `espStatus().render`: `predictMs`, `predictEnabled`（既存 `drawFps`, `lastSceneAgeMs`, `sendRttMs`, `sendEwmaMs`,
  `loopHz`, `evalSceneSends` 等）；`espStatus().draw`: `predictMs`, `predictEnabled`, `predictedEntities`；
  `espStatus().diag`: `predictMs`, `predictedEntities`, `cameraPredicted`；`espStatus().entities[]`: `world`(2桁),
  `predWorld`, `vel`, `velValid`, `predActive`, `rawOnScreen`, `rawInFront` と raw distance 値。
- `overlay.status()` (webview): `last_scene_age_ms`, `send_rtt_ms`(0), `send_ewma_ms`, `evalSceneSends`, `pushes`, `sends` 等。
- 5秒ログ: `pred=<ms>ms/ent=<n>/camPred=<0|1>/camO=<m/s>/camW=<rad/s>/camRst=<n>/entRst=<n>` と `evsend=`。

**調整方法**: 視点回転/移動で遅れを感じる → `predictionMs` を 35 から 45〜55 へ（0〜80、0=OFF）。敵が先で当てやすい・
外しやすい・箱がカクつく/回転で暴れる → 25〜20 へ下げる、または 0 で OFF と体感比較。遠距離/オフスクリーンは常に予測OFF、
注視カメラ(flag430=1)/テレポート/リスポーン/切替ではリセットされる。既定 35 は実機調整前提。

---

## 3. Host tests
`node tools/test_knivesesp.js` → **465 PASS / 0 FAIL**（KnivesESP / Canvas / TouchGuard native+JS 合計）。
fixes19（停止修正＋latency/prediction 追加）で追加・更新した検証:
- native: `SC_CANVAS_SEND_MIN_MS=15`、`SC_SEND_TIMEOUT_S`/`gSendInFlight`/`gSendStartedAt`/completion block が存在しないこと、
  `sc_webview_request_send_locked`（15ms 以上で即時・未満で `dispatch_after` + serial）、`sc_webview_flush_latest`（serial 一致・
  早着時再予約）、`sc_webview_send_latest_now`（`evaluateJavaScript:code completionHandler:nil`、最新1個、`gLatestSceneJSON=nil`、
  `gSceneSends++`、`gLastSendDispatchAt/gLastSendAt`）、`sc_teardown_webview` で reset（flush serial 無効化）。
  `script_canvas_eval` の scene frame 追跡（`window.__frame(` prefix、`completionHandler:nil`、`gEvalSceneSends`、pending 破棄・
  flush 無効化、`pushes/sends/sceneSeq/last_scene_age_ms/send_ewma_ms` 更新）。
- status: `sendEngine=latest-60hz-nil-completion`, `sendMinIntervalMs=15`, `inFlight=false`, `scheduled`, `delayedSends`,
  `evalSceneSends`, `send_timeouts`, 既存 `pushes/sends/coalesced/sceneSeq/sentSeq/pending/last_scene_age_ms/loopHz/send_ewma_ms/...`。
- JS latency: WebView（旧 fixes18・新 native 双方）は `overlay.eval(window.__frame(...))` 直送・`overlay.draw` 不呼び出し、
  eval 失敗時 `overlay.draw` フォールバック、非 WebView は `overlay.draw`、`recordInfo` 空時の `overlay.status()` 判定、
  `CANVAS_PUBLISH_MIN_MS=0`（読み取り tick ごとに publish）、`worldStride` の onScreen/dist<80=1 ソース検証、
  `espStatus().render.sendEngine/scheduled/delayedSends/evalSceneSends` 転送、5秒ログ。
- Canvas HTML runtime: `__frame` で即描画（1回目 draw）、4ms 以内の再描画スキップ、4ms 以上で即描画、rAF ループ継続・
  4ms スキップ・due で描画、title の `fps/dfps/tfps/draw/ops/rot/vw/vh/dpr/seq/lhz/mode=webview/driver=rAF`。
- 予測単体（tweak.js VM コンテキスト、合成カメラ/エンティティ）: SO(3) log/exp 往復・正規直交性、定速カメラ origin
  （6 m/s → `O+v*lead`=0.31）+ yaw（π/2 rad/s）で `exp(w*lead)*R_cur`・w2s が予測カメラを使用（w2sRaw は raw のまま）、
  角速度 clamp 12 rad/s・lead 角 clamp 0.45 rad、origin 速度 clamp 40 m/s（45 m/s サンプル）、停止減衰→0、
  origin teleport リセット（jump tick は raw、2サンプルで再開）、`flag430=1` リセット、`predictionMs=0` で無効・w2s raw fallback、
  エンティティ EMA 定速（`predWorld=world+v*lead`、6 m/s → 0.41）、遠距離/画面外 OFF、古い world (>250ms) OFF、
  テレポートリセット、停止減衰→velValid false、速度 clamp 30 m/s、移動 clamp 3 m、0でOFF、config clamp 0..80・
  `predictMs/predictEnabled/prediction` diagnostics。
- mem fixture: updateHz=120 12 tick で builtScenes=12/publishedScenes=12（publish every tick、JS coalesce 0、pendingPublish false）、
  旧/新 WebView status とも eval 直送（1回・最新 scene JSON・draw 不使用）、予測 ON で移動カメラ origin speed>1・
  cam.predicted.origin > raw origin・移動 enemy の velValid/predActive/predWorld > raw world・raw cam/world/distance は raw のまま、
  `predictionMs=0` で cameraPredicted/entityPredicted/predActive false・predWorld raw・status predictEnabled=false。
- TouchGuard native/JS テスト（レコーディング修正 3a53d4b/da2d94e、JS 1.0.1 含む）・共存チェック（別ウィンドウ Alert+12 /
  ESP Alert+5、TouchGuard pass-through、ESP hitTest nil/WKWebView 操作無効）も全て PASS。
---

## 4. CI / Release
- 合流: push 前に `origin/esp` を fetch。別セッションの **TouchGuard レコーディング修正 + JS 1.0.1**
  (`3a53d4b`, `d04b955`, `da2d94e`) とその docs+assembly 同期 (`6645ac6`、CI `53148485172`、IPA 4,242,520 bytes) が入っていたため、
  最新 `6645ac6` の上に rebase（fixes19 latency/prediction commit `f68b46d`、docs commit `843df79`）。競合なし。
  `esp-repo/repo.json` / `default_source.json` を **KnivesESP 1.1.17** + **TouchGuard JS 1.0.1** で再生成。
  **1 つの IPA に ESP(Canvas fixes19 latency/prediction) + TouchGuard(native 録画修正 + JS 1.0.1) を同梱**。
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53149092019>（`success`、build 2m54s、`macos-26-intel` /
  Xcode SDK 26.5、ホストテスト **465 checks PASS**、commit `843df79`、生成 tweaks: OverlayHUD / EspDemo / ScriptCanvas /
  TouchGuard）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **4,249,042 bytes**、SHA256
  **`34893d0e198b5afe1418d10c89b56863454c6c5151f88704824061fa22d0c26b`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`FAT CHECK OK` / `SYMBOL CHECK OK`。シンボルに
  `_script_canvas_*` と `_touchguard_status`/`_touchguard_primitive_configure`/`_touchguard_primitive_take_points`/
  `_touchguard_start_recording`/`_touchguard_add_circle`/`_tg_hit_any` 等の両方を確認）。
- `esp-repo/repo.json`（raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json`）が
  **KnivesESP 1.1.17**（`packages/com.34306.knivesesp-1.1.17.json`、234,679 bytes、SHA256
  `f2b8c0497d4144d34f3bbc252eaa0050c3fbb59f3317e4c7f001e87883733935`）と **TouchGuard JS 1.0.1**
  （`packages/com.shafuneko.touchguard-1.0.1.json`、SHA256 `6f68f90323a0f40750ba2f1633cc75f19e554a303c46eedb931f13311bd2eaba`）を
  返すこと、旧 KnivesESP 1.1.16 / TouchGuard 1.0.0 パッケージが削除されていることを確認済み。
- 生成 assembly 同期: `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s`（1,394,391 bytes、SHA256
  `018B6B70D61A5B0D039B7188B89C3BE0E1A9FC4EB27BD0758E841EA7F6AD516A`）、
  `ScriptCanvas_ScriptCanvasHtml.s`（6,485 bytes、SHA256
  `A301FCF72F8DCA66F815D80EF9ABEFC324A5FFF46A01A89770870F0EC8389A2A`）。`TouchGuard_TouchGuard.s`
  （824,226 bytes、SHA256 `872F3CC56AE7E92FB503A298A4CD9C073DD824FA0B391D4D2C7EFA3BEFEF9963`、`6645ac6` 同期済み）・
  OverlayHUD・EspDemo は CI artifact と一致（変更なし）。
---

## 5. 夜の実機確認手順（Breaker / オーナー）

前提: 新 IPA（ESP fixes19 latency/prediction + TouchGuard 録画修正/JS 1.0.1 同梱）を署名インストールし、Sources で
KnivesESP を **1.1.17**・TouchGuard を **1.0.1** に UPDATE。
1. **2秒周期の停止が消えたか（最重要）**: ゲーム前面・jinsb バックグラウンドで ESP を表示し、`window.__frame` の到着間隔
   （recvGaps）を 30 秒以上計測。**500ms 級のギャップ（~2.1秒周期）が消え**、最大ギャップが 100〜150ms 以下（通常 16〜40ms 前後）で
   継続すること。rAF が 60fps で継続し loop も正常なこと。
2. **status 確認**: `overlay.status()` が `mode=webview`, `driver=rAF`, `sendEngine=latest-60hz-nil-completion`, `fps≈60`,
   `pushes`/`sends`/`evalSceneSends`/`sceneSeq`/`sentSeq` が増加、**`send_timeouts` が 0 のまま（増え続けない）**、`inFlight=false`、
   `last_scene_age_ms` が小さい（数十 ms 以内）、`lastError=''`。5秒ログの `mode=webview sendEng=... evsend=... dfps=... tfps=60
   push= send= coal= seq= pend= flight= lage= lhz= pred=...ms/ent=.../camPred=.../camO=.../camW=.../camRst=.../entRst=...` を記録。
3. **表示**: stats・progress・箱・頭・スネア線が同時刻の `espStatus()` と一致して毎フレーム追従し、古いフレームのまま残らないこと。
4. **速度予測（視点回転・自分の移動）**:
   - `predictionMs=35`（既定）で視点を素早く振る／走る・車移動し、fixes19 以前より箱・骨・スネア線の追従が体感で改善するか確認。
   - `espStatus().prediction` が `cameraPredicted=true`, `camOriginSpeed>0`（自機移動時）, `camAngularSpeed>0`（視点回転時）,
     `entityPredicted`/`entityVelValid` が近距離/画面内の敵で増えること。`cam.predicted.origin` が raw `cam.origin` より lead 先、
     `entities[].predWorld` が raw `world` より速度方向に lead 先、`rawOnScreen`/`dist` は raw のままであること。
   - 遠距離/画面外の敵は `predActive=false`（予測OFF）、注視カメラ `flag430=1`・テレポート/リスポーン/カメラ切替・カメラ無効時は
     `camPredicted=false` になり `camResetReason`/`camOriginResets`/`camAngleResets` が増えること。回転で投影が暴れないこと。
   - 過剰予測でカクつく／当てやすい・外しやすい時は `predictionMs` を 20〜25 に下げるか 0 で OFF にして体感比較（0 で
     `predictEnabled=false`, `cameraPredicted=false`, `entityPredicted=0`, 描画は raw と同一）。45〜55 で様子を見るのも可。
5. **Canvas 即描画 / 60fps**: `overlay.title()` の `fps≈60`（rAF）、`dfps` が描画回数に応じて 40〜60 前後、`targetFps=60` 上限、
   `seq` 増加、`__frame` 到着が即描画されること（前回から4ms以内はスキップ、rAFも継続）。updateHz 60/120 で loop が追従し、
   120 でも古い scene が溜まらないこと（publish every tick、latest 上書き）。
6. **updateHz / renderFps**: updateHz 既定60 で loop≈60Hz、120 で loop≈120Hz・`builtScenes`/`publishedScenes` 増加・
   JS `publishCoalesced` は0、renderFps 90/120 は targetFps 60 上限。`worldStride` で画面内/80m未満が毎 tick 更新されること。
7. **JS フォールバック（任意）**: 旧 fixes18 IPA に Sources で KnivesESP 1.1.17 だけ入れた場合でも、`overlay.eval` 直送経路により
   2秒周期停止が消えること（`recordInfo.renderer=webview`）。
8. **TouchGuard 共存＋録画修正**: TouchGuard（native 録画修正 + JS 1.0.1）を ON にした状態で、ESP 表示・更新・タッチ貫通が
   従来どおりで、TouchGuard の遮断・**レコーディングでタッチが記録されること**・診断（sendEvent hook active / hitTest/touchesBegan
   fallback）も機能すること（両 tweak 同時 ON、1 IPA に両方入っていること）。
9. **captureProtection / recovery**: 通常モードで既定表示、保護（実験的）は Canvas 通常描画フォールバック。`recoverCount` が
   連発しないこと。問題時は `overlay.status()`（mode/sendEngine/evalSceneSends/pushes/sends/coalesced/sentSeq/pending/
   last_scene_age_ms/loopHz/lastError）、`espStatus().prediction`/`render`/`draw`/`diag`、5秒ログ、`[scriptcanvas]` ログを共有。
