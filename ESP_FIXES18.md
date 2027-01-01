# Fixes18 — 表示レイヤーが古いフレームのままになる重大バグ修正（毎フレーム新 CGImage present / KnivesESP v1.1.16）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/cormorant`）。関連: [ESP_FIXES17.md](ESP_FIXES17.md) / [ESP_FIXES16.md](ESP_FIXES16.md) / [ESP_FIXES12.md](ESP_FIXES12.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。
**実機 MCP は未使用（オフライン改修のみ）**。fixes17 IPA（iPad13,4）の実機検証で見つかった「描画位置が更新されない／出たり消えたりする」重大バグの修正。

---

## 1. 原因

### 症状（fixes17 IPA / KnivesESP 1.1.15、ゲーム前面・jinsb バックグラウンド、射撃場）
- driver は動作: `driver=displaylink, fps=60.0, dfps≈29, displayLinkTicks=3373, lastTickAge≈11ms, recoverCount=0`。
- `espStatus()`: `avatars=18, bot=17, drawn=1〜6, loop=30Hz`、`overlay.title()`: `fps=60.0;dfps=29;draw=9.7;ops=23;rot=90`
  ＝ JS/native のシーン処理・draw は最新。
- しかし **MCP スクリーンショットの表示内容が数秒〜数十秒前の古いフレームのまま**:
  - 例: stats `0 players 0fps | team 0 | enemy 0 | bot 0`、progress `avatars 1 ... unresolved 1 / loop ?Hz`
  - 別時刻: stats `2 players 0fps | ... bot 2`、progress `avatars 3 ... loop ?Hz`
  - 同時刻の `espStatus()` は `avatars 18 / bots 17 / loop 30Hz`。表示レイヤーだけが古いシーンで、箱・頭・スナップラインの
    位置が更新されない。reset 等でたまに更新されるため「出たり消えたり」「位置がおかしい」に見えていた。

### 根本原因（native present 経路）
`sc_render_scene` の fast path が、slot ごとに **永続 CGImage (`gSlotImage[slot]`) を 3 枚作って同じポインタを毎フレーム
`setContents:` し直す**だけだった:

```c
if (gSlotHasImages && gSlotImage[slot]) {
    rl_m(gLayerRemote, "setContents:", 1, gSlotImage[slot]); // 同じ CGImage* を毎フレーム再設定
    gPresentCalls++;
}
```

`gSlotImage[slot]` は `CGDataProviderCreateWithData` で共有メモリを指す永続 CGImage。共有バッファの中身を書き換えても、
CALayer / CoreAnimation は **同じ CGImage ポインタの再 `setContents:` をキャッシュ/最適化して再アップロードしない**
（3 スロットの最初の方の画像がキャッシュされ続ける）。そのため表示だけが古いフレームのまま残った。
fixes11 の legacy per-frame（`CGBitmapContextCreateImage` → 毎回新しい CGImage ポインタ → `setContents:`）では毎回新ポインタに
なるため更新されていた。fixes12 で導入した zero-copy 永続 CGImage fast path が原因。

---

## 2. 修正内容

### 2.1 native ScriptCanvas present 経路（`tweak_sources/ScriptCanvas/ScriptCanvas.m`）
- **毎フレーム新しい CGImage ポインタを `setContents:` する**方式に変更（案A = `zeroCopyNewImage` を既定）:
  - setup では slot ごとの **`CGDataProviderCreateWithData`（共有メモリを指す provider）だけを永続化**し、永続 CGImage は作らない
    （`gSlotImage[]` / `gSlotHasImages` を廃止、`gSlotProvidersReady` に置換）。
  - `sc_render_scene` の present は毎フレーム:
    1. `sc_remote_create_cgimage(gBufW, gBufH, gBufStride, gShmColorSpace, SC_BITMAP_INFO, gSlotProvider[slot])` で
       **新しい remote CGImage を CGImageCreate**（共有メモリ/provider は再利用、ピクセルコピーなし）
    2. `rl_m(gLayerRemote, "setContents:", 1, imgT)` で新 CGImage ポインタを設定
    3. `rl_c("CGImageRelease", 1, imgT)` でローカル参照を解放（CALayer が保持）
    → remote 呼び出しは 3 回/frame（CGImageCreate + setContents + CGImageRelease）、ピクセルコピー 0。
  - 画像オブジェクトを毎フレーム新規にすることで、CA の同一 contents ポインタキャッシュを確実に回避する。
- **legacy per-frame フォールバック（`legacyCGBitmapCopy`）を維持**:
  - zero-copy provider が作れない場合、または毎フレームの `CGImageCreate` が失敗した場合は、従来の
    `CGBitmapContextCreate` → `CGBitmapContextCreateImage` → `setContents:` → release（新 CGImage ポインタ、5 remote calls/frame）へ
    自動フォールバックする。フォールバック回数は `presentFallbackCount`、legacy 実行数は `legacyPresentCalls` に記録。
- **実行時切替 API（検証用）**: `overlay.setPresentMode(mode)` / `overlay.presentMode()` を追加（`Script.m` / `ScriptCanvas.h`）。
  - `auto`（既定）: provider があれば `zeroCopyNewImage`、無ければ / 失敗時は `legacyCGBitmapCopy`。
  - `zeroCopyNewImage`: 新 CGImage 方式（失敗時は legacy にフォールバックし fallbackCount++）。
  - `legacy`: 常に legacy per-frame copy（比較・切り分け用）。
  - 例: `script_eval {"name":"com.34306.knivesesp","code":"overlay.setPresentMode('legacy')"}`（または `overlay.setPresentMode('auto')`）。
- **診断（`overlay.status().native`）**:
  - 既存: `presentMode`, `presentCalls`（zeroCopyNewImage 実行数）, `legacyPresentCalls`, `presentMs`,
    `remoteCallsPerFrame`（zeroCopyNewImage=3 / legacy=5）, `drawMs`, `clearMs`, `renderMs`, `overheadMs`, `slotCount`。
  - 追加/変更: `presentMode` の値は実効方式 `zeroCopyNewImage` / `legacyCGBitmapCopy` / `none`（旧 `zeroCopySharedCGImage` を廃止）、
    `presentModeRequested`（`auto` / `zeroCopyNewImage` / `legacy`）、`presentFallbackCount`、`providersReady`。
  - `native renderer ready` ログ: `driver=... present=zeroCopyNewImage(3 remote calls/frame)` など。
  - ログ: `[scriptcanvas] per-frame zero-copy CGImage ready: slots=3 provider=CGDataProviderCreateWithData (CGImageCreate+setContents+CGImageRelease every frame)`、
    `zero-copy providers unavailable; using legacy per-frame bitmap copy`、
    `presentMode=... (effective=...)`、`zeroCopyNewImage CGImageCreate failed; falling back to legacy per-frame bitmap copy (fallbacks=N)`（先頭 2 回と 100 回毎）。
- **速度**: `presentMs`（gLastPresentMs の EWMA）と `drawMs = clearMs + renderMs + presentMs + overheadMs` は既存どおり
  `overlay.status().native` / `espStatus().render.native` / 5 秒ログ `drawMs= drawRender= drawClear= drawPresent= present=` で確認可能。
  present は表示 tick の execLock 内で行い、JS loop はブロックしない。

### 2.2 KnivesESP v1.1.16（`source/tweaks/KnivesESP/tweak.js` / `package.json`）
- version **1.1.16**（prefs 31 キー・既定値は維持）。【性能】NOTE に「描画の提示は毎フレーム新しいCGImageを生成して更新します
  （zero-copy共有メモリのままCGImageのみ新規、失敗時はlegacyコピーへ自動フォールバック）」を追記。
- 5 秒定期ログに `present=<zeroCopyNewImage|legacyCGBitmapCopy>` を追加（native の presentMode）。
- `espStatus().render.native` は従来どおり `overlay.status().native` 全体を透過するため、`presentMode` / `presentModeRequested` /
  `presentFallbackCount` / `presentCalls` / `legacyPresentCalls` / `presentMs` / `remoteCallsPerFrame` を取得可能。
- fixes17 の CADisplayLink/timer fallback・JS recovery 抑止と backoff、fixes16 の captureProtection matrix・検知 collapse recovery は
  そのまま維持。

---

## 3. Sources / esp-repo 配信
- `package.json` を **1.1.16** に更新し、再生成:
  - `python tools/make_source.py source --inline jinsb/default_source.json`
  - `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo`
  - `esp-repo/repo.json` は version 1.1.16 / `packages/com.34306.knivesesp-1.1.16.json`（古い 1.1.15 は削除）。
- **native present 修正は IPA に含まれるため、fixes18 の新 IPA インストールが必要**。JS 1.1.16 は Sources UPDATE / `script_load` でも更新可能。

---

## 4. Host tests
`node tools/test_knivesesp.js` → **316 PASS / 0 FAIL**。
追加検証:
- `sc_render_scene` の present 経路: 永続 `gSlotImage`/`gSlotHasImages`/`zeroCopySharedCGImage` が存在しないこと、
  `gSlotProvider[SC_SLOTS]` + `CGDataProviderCreateWithData` を永続化し、毎フレーム
  `sc_remote_create_cgimage(..., gSlotProvider[slot])` → `setContents:` → `CGImageRelease` を呼ぶこと、
  legacy per-frame fallback（`CGBitmapContextCreate` / `CGBitmapContextCreateImage` / `legacyPresentCalls++`）、
  `presentFallbackCount++` とログ、`presentCalls++`。
- 診断・切替 API: `presentMode`/`presentModeRequested`/`presentFallbackCount`/`providersReady`、`zeroCopyNewImage`/`legacyCGBitmapCopy`/`none`、
  `script_canvas_set_present_mode`/`script_canvas_present_mode` の実装・ヘッダ宣言・`overlay.setPresentMode`/`overlay.presentMode` バインド、
  `sc_present_mode_parse`、setup の effective 決定、`native renderer ready` の `zeroCopyNewImage(3 remote calls/frame)` / `legacyCGBitmapCopy(5 remote calls/frame)`。
- package 1.1.16 / NOTE の毎フレーム新 CGImage 説明、既存の fixes17 driver/JS recovery・fixes16 capture/detect テストは全て維持。

---

## 5. CI / Release（push 後に記入）
- CI run: （記入予定）
- Release `mcp-overlay-latest` IPA size / SHA256: （記入予定）
- ScriptCanvas assembly 同期: （記入予定）

---

## 6. 夜の実機確認手順（Breaker / オーナー）

前提: **fixes18 の新 IPA**（arm64e + arm64e.x1、署名ツールで署名）をインストールし、Sources で KnivesESP を **1.1.16** に UPDATE。
1. **今回の失敗条件で再現確認**: ゲーム前面・jinsb バックグラウンド、射撃場で ESP を表示（updateHz=30/renderFps=60）。
   数秒〜数十秒待っても、MCP スクリーンショット／画面表示の stats・progress・箱・頭マーカー・スネア線が
   **同時刻の `espStatus()` と一致して毎フレーム更新される**こと（古い `0 players / avatars 1` 等が残らない）。
   敵の移動・カメラ回転に追従して位置が更新され、reset なしで最新になることを確認。
2. `overlay.status().native` を確認:
   - `presentMode` が **`zeroCopyNewImage`**（既定 auto）になっていること。`providersReady=true`、`presentCalls` が増加し、
     `legacyPresentCalls=0`、`presentFallbackCount=0` が理想。
   - `presentModeRequested="auto"`、`remoteCallsPerFrame=3`。`presentMs` / `drawMs` / `clearMs` / `renderMs` / `overheadMs` を記録。
   - `drawFps≈29`（renderFps 60 で描画間隔 16.7ms に 1 回）等、fps と描画更新が一致すること。
3. **速度計測**: 既定 60Hz で `drawMs` 内訳（特に `presentMs`）を確認。次に `renderFps=120` / `updateHz` を上げて
   `overlay.status().native.presentMs`, `drawMs`, `fps`, `drawFps`, `presentCalls` を計測（120 設定でも最新表示が保たれること）。
   `zeroCopyNewImage` で `presentMs` が重い・コマ落ちする場合は `legacy` と比較する:
   - `script_eval {"name":"com.34306.knivesesp","code":"overlay.setPresentMode('legacy')"}` → `presentMode='legacyCGBitmapCopy'`,
     `remoteCallsPerFrame=5`, `legacyPresentCalls` 増加。表示が更新されること・`presentMs` を比較。
   - 戻す: `overlay.setPresentMode('auto')`（または `'zeroCopyNewImage'`）。`overlay.status().native.presentModeRequested` で確認。
4. **回帰確認**: fixes17 の背景描画（`driver=timer` または `displaylink` で描画継続、`lastTickAgeMs>=0`、`recoverCount` が
   連発しない）、fixes16 の captureProtection 各方式（物理表示優先・解除時 `captureRestore ok=1`）、検知 collapse recovery
   （`espStatus().detect.recoveryCount` / `[KnivesESP] candidate collapse` ログ）が従来どおり動くこと。
5. 問題があれば `overlay.status()`（`native.presentMode/presentModeRequested/presentFallbackCount/presentCalls/legacyPresentCalls/
   presentMs/drawMs/clearMs/renderMs/overheadMs`）、`espStatus().render/draw/detect`、5 秒ログ（`drawMs= drawRender=
   drawClear= drawPresent= present=`）と該当時刻の `[scriptcanvas]` ログを共有する。respring/クラッシュ時は操作手順と直前ログを記録。
