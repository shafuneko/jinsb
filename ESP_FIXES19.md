# Fixes19 — Canvas scene 送信の約2秒周期0.5秒停止を修正（evaluateJavaScript 完了待ち廃止＋KnivesESP v1.1.17）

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
- **diagnostics の意味更新**（`overlay.status()` mode=webview）:
  - 新規: `sendEngine="latest-60hz-nil-completion"`, `sendMinIntervalMs=15`, `scheduled`（次スロット flush 予約中）,
    `delayedSends`（60Hz スロット待ちで flush 予約した回数）。
  - `inFlight` は常に `false`（completion を待たないため。互換キーとして維持）。`send_timeouts` は互換キーで常に `0`
    （in-flight timeout が存在しないため二度と増えない）。
  - `pushes` = draw_json 受理数、`sends` = 実際の evaluateJavaScript:completionHandler:nil 呼び出し数、
    `coalesced` = 送信前に pending を上書きした回数、`sceneSeq`/`sentSeq` = 最後に受理/送信した scene 連番、
    `pending` = 未送信の最新 scene の有無、`last_scene_age_ms` = 最後の draw_json からの経過、
    `last_send_ms`/`send_ewma_ms` = 同期 evaluateJavaScript 呼び出し時間、`last_send_age_ms` = 最後の送信からの経過、
    `send_rtt_ms` = completion を待たないため 0（互換キー）。
  - ログ: `evaluateJavaScript failed: ...` は例外時のみ。既存の `WKWebView created ... engine=latest-scene-coalesce` は維持。

### 2.2 KnivesESP JS（`source/tweaks/KnivesESP/tweak.js`、v1.1.17）
- **WebView 判定を確実化**: `isWebviewRenderer()` は `recordInfo.renderer/mode === 'webview'` を優先し、起動直後など未取得時は
  `overlay.status()` を呼んで `mode`/`renderer`/`sendEngine` を取り込み判定（native 判定も同様）。取れない場合は false で
  `overlay.draw` にフォールバック。
- **`publishSceneToOverlay(scene)` を正式 publish 経路に**:
  - 新 native WebView（`recordInfo.sendEngine === 'latest-60hz-nil-completion'`）: native 修正済みの非ブロッキングな
    `overlay.draw(pubScene)` を使用（ネイティブの pushes/sends/coalesced/sceneSeq/last_scene_age_ms/scheduled/delayedSends が正確に残る）。
  - 旧 fixes18 native WebView（`sendEngine` 未取得/旧値）: owner 検証済みホットフィックスと同じく
    `overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')` で最新 scene を直接送信（`script_canvas_eval` は
    `completionHandler:nil`）。これにより **JS だけ（Sources）を 1.1.17 に更新した旧 fixes18 IPA でも2秒周期停止が消える**。
  - `overlay.eval` が false/例外なら `overlay.draw` にフォールバック。新 native でも `overlay.draw` が false/例外なら
    `overlay.eval` にフォールバック。
  - 読み取りループ（updateHz 既定60・5〜120）と publish 最大60Hz・最新上書き・同一 scene skip・`publishCoalesced`/`builtScenes`/
    `publishedScenes`/`loopHz` は fixes18 から維持。
- **diagnostics**: `recordInfo.sendEngine/scheduled/delayedSends` を `overlay.status()` から取り込み、`espStatus().render` に
  `sendEngine`, `scheduled`, `delayedSends`（既存 `mode`/`engine`/`pushes`/`sends`/`coalesced`/`sceneSeq`/`sentSeq`/`pending`/
  `inFlight`/`sendTimeouts`/`lastSceneAgeMs`/`loopHz` 等）を出力。5秒ログに `sendEng=` を追加。
- **version 1.1.17**、prefs 31 キー維持、`updateHz` 既定60・`renderFps` Canvas 60上限維持。【性能】NOTE に
  「scene送信はevaluateJavaScriptの完了待ちをせず最大60Hz・最新のみで行い、完了コールバック遅延による約2秒周期の停止を防ぎます。」を追加。
  `esp-repo/repo.json` は **KnivesESP 1.1.17** + **TouchGuard JS 1.0.0** の 2 パッケージ配信
  （`packages/com.34306.knivesesp-1.1.17.json`、旧 1.1.16 は削除）、`jinsb/default_source.json` 再生成。
- fixes16 captureProtection/detect、fixes17 recovery backoff、fixes18 Watch/Canvas、TouchGuard 共存は維持。

### 2.3 TouchGuard 合流
- push 前に `origin/esp`（TouchGuard JS primitive API / Sources JS package 含む `7fe1350` 以降）へ rebase し、
  `esp-repo/repo.json`・`tools/test_knivesesp.js` の競合を解消。**1 つの IPA に ESP(Canvas fixes19) + TouchGuard(native + JS)** を同梱。
- TouchGuard のレコーディング修正等、別セッションの変更が origin/esp に入っていた場合はそのまま取り込み、両方の host tests を実行。

---

## 3. Host tests
`node tools/test_knivesesp.js` → **442 PASS / 0 FAIL**（KnivesESP / Canvas / TouchGuard native+JS 合計）。
fixes19 で追加・更新した検証:
- native: `SC_CANVAS_SEND_MIN_MS=15`、`SC_SEND_TIMEOUT_S`/`gSendInFlight`/`gSendStartedAt`/completion block が存在しないこと、
  `sc_webview_request_send_locked`（15ms 以上で即時・未満で `dispatch_after` + serial）、`sc_webview_flush_latest`（serial 一致・
  早着時再予約）、`sc_webview_send_latest_now`（`evaluateJavaScript:code completionHandler:nil`、最新1個、`gLatestSceneJSON=nil`、
  `gSceneSends++`、`gLastSendDispatchAt/gLastSendAt`）、`sc_teardown_webview` で reset（flush serial 無効化）。
- status: `sendEngine=latest-60hz-nil-completion`, `sendMinIntervalMs=15`, `inFlight=false`, `scheduled`, `delayedSends`,
  `send_timeouts`、既存 `pushes/sends/coalesced/sceneSeq/sentSeq/pending/last_scene_age_ms/loopHz/send_ewma_ms/last_send_ms/...`。
- JS: 旧 fixes18 webview status（sendEngine なし）→ `overlay.eval(window.__frame(...))` 直送・`overlay.draw` 不呼び出し、
  eval 失敗時 `overlay.draw` フォールバック、新 native status → `overlay.draw` 使用・eval 不使用、draw 失敗時 eval フォールバック、
  `recordInfo` 空時の `overlay.status()` 判定、`espStatus().render.sendEngine/scheduled/delayedSends` 転送、ソース検証。
- mem fixture: 旧 webview status で fake clock tick が eval 直送（1回・最新 scene JSON・描画失敗なし）になること、
  新 native status では draw 経路のまま eval を呼ばないこと、fixes18 の updateHz=120 12tick→6publish/coalesce 維持。
- TouchGuard native/JS テスト・共存チェック（別ウィンドウ Alert+12 / ESP Alert+5、TouchGuard pass-through、ESP hitTest nil/WKWebView 操作無効）
  も全て PASS。

---

## 4. CI / Release
- 合流: push 前に `origin/esp`（`4a4e33e`、TouchGuard native + Sources JS package `com.shafuneko.touchguard` 1.0.0 /
  `_touchguard_primitive_configure` / `_touchguard_primitive_take_points` 含む）を fetch し、その上に rebase（fixes19 commit
  `5d5881f`）。**1 つの IPA に ESP(Canvas fixes19) + TouchGuard(native + JS) を同梱**。
  この時点で別セッションの追加 TouchGuard 修正は origin/esp に未着（`4a4e33e` が最新）だったため、取り込み済みの
  TouchGuard JS パッケージ・native 変更を含めて host tests/CI を実行。`esp-repo/repo.json` は KnivesESP 1.1.17 と
  TouchGuard 1.0.0 の 2 パッケージを配信。
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53147097421>（`success`、build 1m45s、`macos-26-intel` /
  Xcode SDK 26.5、ホストテスト **442 checks PASS**、commit `5d5881f`、生成 tweaks: OverlayHUD / EspDemo / ScriptCanvas /
  TouchGuard）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **4,229,672 bytes**、SHA256
  **`e80efa728159045093218d8d696274902af0f8d4f2d1cefec573d0995dc1a808`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`FAT CHECK OK` / `SYMBOL CHECK OK`。シンボルに
  `_script_canvas_*` と `_touchguard_status`/`_touchguard_primitive_configure`/`_touchguard_primitive_take_points`/
  `_touchguard_start_recording`/`_touchguard_add_circle`/`_tg_hit_any` 等の両方を確認）。
- `esp-repo/repo.json`（raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json`）が
  **KnivesESP 1.1.17**（`packages/com.34306.knivesesp-1.1.17.json`、210,973 bytes、SHA256
  `4cedf7c2c58bdd6be88ebfc99e724dbb5aa2bdb61ae667eac520be834bfb6a8c`）と **TouchGuard JS 1.0.0**
  （`packages/com.shafuneko.touchguard-1.0.0.json`、SHA256 `b51542e905581004acf927571ae5fba335ea6c6613de8106850c7f7674d7fd40`）を
  返すこと、旧 KnivesESP 1.1.16 パッケージが削除されていることを確認済み。
- 生成 assembly 同期: `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s`（1,387,883 bytes、SHA256
  `27FAB71E2D4BD3D75466AC8DC66EC2F944D028FDA530F32BC0C94439DAAB9DC1`）。`ScriptCanvasHtml.s`（SHA256
  `05A21DF6A797...`）・`TouchGuard_TouchGuard.s`（SHA256 `05357A115F13...`、722,521 bytes）・OverlayHUD・EspDemo は
  CI artifact と一致（変更なし）。

---

## 5. 夜の実機確認手順（Breaker / オーナー）

前提: 新 IPA（ESP fixes19 + TouchGuard 同梱）を署名インストールし、Sources で KnivesESP を **1.1.17** に UPDATE。
1. **2秒周期の停止が消えたか（最重要）**: ゲーム前面・jinsb バックグラウンドで ESP を表示し、WebView 側または MCP で
   `window.__frame` の到着間隔（recvGaps）を 30 秒以上計測。**500ms 級のギャップ（~2.1秒周期）が消え**、最大ギャップが
   100〜150ms 以下（通常 16〜40ms 前後）で継続すること。rAF が 60fps で継続し、loop も 60/120Hz で正常なこと。
2. **status 確認**: `overlay.status()` が `mode=webview`, `driver=rAF`, `sendEngine=latest-60hz-nil-completion`,
   `fps≈60`, `drawFps≈40-60`, `pushes`/`sends`/`sceneSeq`/`sentSeq` が増加、`coalesced` が必要に応じ増加、
   **`send_timeouts` が 0 のまま（増え続けない）**、`inFlight=false`、`scheduled`/`pending` が 0/1 程度、`delayedSends` が増えすぎない、
   `last_scene_age_ms` が小さい、`lastError=''` を確認。5秒ログの `mode=webview sendEng=latest-60hz-nil-completion dfps=... tfps=60
   push= send= coal= seq= pend= flight= lage= lhz= present=` を記録。
3. **表示**: stats・progress・箱・頭・スネア線が同時刻の `espStatus()` と一致して毎フレーム追従し、古いフレームのまま残らないこと。
   敵移動・カメラ回転で位置が遅れないこと。
4. **updateHz / renderFps**: updateHz 既定60 で loop≈60Hz・描画60fps安定。updateHz=120 で loop≈120Hz のまま publish は
   ≤60Hz（`builtScenes`/`publishedScenes`/`publishCoalesced`、`delayedSends` が増えすぎない）。renderFps 90/120 は targetFps 60 上限。
5. **JS フォールバック（任意）**: 旧 fixes18 IPA に Sources で KnivesESP 1.1.17 だけ入れた場合でも、`overlay.eval` 直送経路により
   2秒周期停止が消えること（`recordInfo.renderer=webview`、旧 native は `sendEngine` なし→eval 使用）。
6. **TouchGuard 共存**: TouchGuard（native/JS パッケージ）を ON にした状態で ESP 表示・更新・タッチ貫通が従来どおりで、
   TouchGuard の遮断・レコーディング修正も従来どおり機能すること（両 tweak 同時 ON）。1 つの IPA に両方入っていることを確認。
7. **captureProtection / recovery**: 通常モードで既定表示確認、保護（実験的）では Canvas 通常描画フォールバック。
   `recoverCount` が連発しないこと。問題時は `overlay.status()`（mode/sendEngine/pushes/sends/coalesced/sentSeq/scheduled/
   delayedSends/send_timeouts/last_scene_age_ms/loopHz/lastError）、`espStatus().render/draw/diag`、5秒ログ、`[scriptcanvas]` ログを共有。
