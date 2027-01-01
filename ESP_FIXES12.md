# Fixes12 — Retina 描画・描画高速化・新規エンティティ検知・captureProtection 実効化

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/krw-start`）。関連: [ESP_FIXES11.md](ESP_FIXES11.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。

## 1. 画質修正（Retina / 2x・3x）

- 原因: `ScriptCanvas.m` の固定 `SC_RENDER_SCALE 1.0` により 834×1194 の 1x バッファを 2x iPad ディスプレイへ拡大していた（`overlay.title()` の `dpr=1.00`）。
- 修正:
  - setup 時に `[UIScreen mainScreen].scale` を取得して `gRenderScale` に保存（iPad 2.0 / iPhone 3.0、1.0〜4.0 にクランプ）。
  - `gBufW = lround(w * gRenderScale)`, `gBufH = lround(h * gRenderScale)`, `gBufStride = gBufW * 4`（iPad 例: 834×1194 pt → 1668×2388 px）。
  - jinsb 側 CGContext は `CGContextTranslateCTM(0,H); CGContextScaleCTM(gRenderScale, -gRenderScale)` で論理 pt 座標をデバイス px へ拡大描画。CoreText もこの scaled CTM 上で描画されるため文字がシャープになる。
  - SpringBoard CALayer は `contentsScale = gRenderScale`, `contentsGravity = @"resize"`, frame は pt のまま。CGImage の画素サイズ = bounds × scale なので 1:1 表示。
  - `viewport.dpr` / title の `dpr=` = `gRenderScale`（2.00/3.00）。status に `rendererScale`/`renderScale`/`pixelWidth`/`pixelHeight`/`native.renderScale` を追加。

## 2. 描画高速化（drawMs 6.7〜24.5ms 問題）

- 原因: 毎フレームの remote 呼び出し 5 回（`CGBitmapContextCreate` → `CGBitmapContextCreateImage` → `CGContextRelease` → `setContents:` → `CGImageRelease`。CADisplayLink hook からの parked call は 1 回ごとに例外交換）＋ SpringBoard 側でのフルフレーム 4〜16MB コピー。加えて CoreText の font/attributed string/CTLine を毎フレーム生成、CGContextClearRect で全バッファクリア。
- 修正:
  1. **ゼロコピー共有 CGImage を slot ごとに永続化**:
     - setup 時に各 slot の SpringBoard マッピング先頭へ `CGDataProviderCreateWithData(NULL, baseT, slotSize, NULL)`、次に `CGImageCreate(width,height,8,32,stride,colorSpace,bitmapInfo,provider, NULL, false, 0)`（8 register + 3 zero stack args を `rl_raw` の拡張フレームで呼ぶ。`cgimage` は共有メモリを直接参照）を 1 回だけ作成し、`gSlotImage[3]` / `gSlotProvider[3]` に保持。
     - 描画時は slot を回し、jinsb 側 CGContext で共有メモリへ直接描画した後、**`[layer setContents:gSlotImage[slot]]` の remote 呼び出し 1 回だけ**で表示更新（コピー・CGImage 生成・解放なし）。slot を 3 つ回すので CA がアップロード中のバッファを上書きしない。
     - CGImage 生成に失敗した場合は従来の `CGBitmapContextCreate`/`CreateImage` フォールバック（`presentMode=legacyCGBitmapCopy`、5 remote calls）を安全に使用。
  2. **CoreText キャッシュ**: `CTFont`（24 エントリ）と `CTLine`（fill / shadow-stroke 別、192 エントリ LRU リング）をキー（text/size/weight/mono/shadow/rgba）でキャッシュし、毎フレームのフォント生成・属性辞書・シェーピングを排除。teardown/reset で解放。
  3. **clear**: `CGContextClearRect` ではなく slot バッファを `memset(baseLocal, 0, gSlotSize)` でゼロクリア（透明 premultiplied RGBA）。
  4. **診断（overlay.status().native）**:
     - `renderScale`, `pixelWidth/Height`, `stride`, `slotCount`, `presentMode`（`zeroCopySharedCGImage`/`legacyCGBitmapCopy`）, `remoteCallsPerFrame`（1/5）, `presentCalls`, `legacyPresentCalls`
     - `drawMs`（合計）, `clearMs`, `renderMs`（ops 描画）, `presentMs`（setContents remote）, `sceneParseMs` / `lastSceneParseMs`（JSON parse）, `fps`, `drawFps`, `targetFps`
     - `textCache {fonts, lines}`
     - トップレベルにも `draw_ms`, `renderScale`, `rendererScale`, `pixelWidth`, `pixelHeight`, `send_ewma_ms` を維持。
     - KnivesESP `espStatus().render` に `native`（上記 native dict）、`renderScale`, `jsBuildMs`（buildOps+JSON.stringify の JS 時間）, `jsDrawMs`（overlay.draw 呼び出し時間）を追加。
  5. 目標: scale2 でも drawMs < 4ms、drawFps ≈ 120（scene 更新 120Hz 時）。実機では `overlay.status().native` の clear/render/present 内訳で残ボトルネックを確認可能。

## 3. 新規敵が検知されないバグ

- 原因: `entityStaticUpdate` が 1500ms 間隔だったため、新規 AOI アバターが最初 placeholder（model=None/GObject）で入ると、次の slot 再収集まで最大 1.5 秒待ち、実モデル同期後も最大 2.5 秒以上 unresolved のままになっていた。
- 修正:
  - `entityStaticUpdate` の間隔を、**未解決（`!modelResolved` / native なし / hasWorld=false）または新規レコード（初回 3 秒）は 250ms**、解決済みの通常レコードは従来 1500ms に。
  - `entityResolveModel` の再試行 throttle を 1000ms → **250ms**。slot 再収集直後（毎 250ms）に `lastModelTry=0` として同 tick で即解決を試みる。
  - `NEW_RECORD_BUDGET=2/tick` と candidate gather 150ms throttle は維持（新規追加遅延は最大 150ms）。
  - 診断:
    - `espStatus().detect { pending, unresolved, resolved, delayAvgMs, delayMaxMs, lastDelayMs }`
    - 各 entity に `resolveDelayMs`（初回 resolved までの ms、未解決は -1）と `firstSeenAgeMs`
    - 5 秒ステータスログに `headAvg=` / `headOnly=` / native draw 内訳を追加（`espStatus().diag.headReadsAvg` は既存どおり）。
  - **一時 HP=0 の生存扱い**: `applyHealthReading` で HP=0 は `zeroHpSince` から 300ms 以上安定して 0 かつレコード age >= 1 秒の場合のみ `alive=false`。新規/切替直後や一瞬の 0 読みでは alive/drawn のまま。`alive` 仕様（安定 0 で死亡・HP 正で復帰）は維持。
  - 死亡判定は描画候補の props/HP 更新後に適用するため、HP が正に戻れば次回 health 読み（最大 500ms）で再表示される。

## 4. captureProtection 実効化（`_setSecure:` だけでは MCP スクショに映る問題）

- 実機結果: `UIWindow[_setSecure:,_isSecure]` は存在し `verified=1` になったが、MCP スクリーンショット（`_UICreateScreenUIImage`）には ESP が映った。`_isSecure` は getter 値であり実際のキャプチャ除外の検証ではない。
- 修正:
  1. `auto` 保護モードでは `_setSecure:` 等の window setter を適用した後でも、**必ず secure UITextField を追加**:
     - 全画面 frame、`secureTextEntry=YES`、`userInteractionEnabled=NO`、`alpha=0.01`、clear 色、text=" "、`inputView` に空 UIView（キーボード非表示）、`[window addSubview:]` → `layoutIfNeeded` → `becomeFirstResponder`。
     - 続けて **secure レイヤー階層再構成**: `window.layer.superlayer` に field.layer を移し、field.layer の `sublayers.firstObject`（secure canvas レイヤー）へ overlay の rootView.layer を移す（root layer 配下の表示レイヤーが secure canvas のサブツリーに入る）。ポインタが取れない場合は安全にスキップしログ。
     - 解除時は root layer / field layer を元の window.layer 配下へ戻し、field を resign/remove。
  2. **CALayer filters**: `captureProtectionMethod: 'filters'`（または `all`）で `gLayer.filters = @[@"secure"]` を `@try` 付きで適用・解除（既定 auto には含めない）。
  3. **方式切替**: `captureProtectionMethod`（既定 `'自動'`→`auto`、prefs には出さず `espSetConfig({captureProtectionMethod:'...'})` で変更可）:
     - `auto` = window setter + secure UITextField + layer reparent
     - `window` = window setter のみ
     - `layersecure` = CALayer secure setter
     - `textfield` = secure UITextField + layer reparent のみ
     - `filters` = CALayer.filters=[secure] のみ
     - `all` = 上記すべて
     - `overlay.setCaptureProtectionMethod(method)` を毎 tick JS から送信（変更時のみ native が再適用）。
  4. **広い runtime probe**: UIWindow / UIView / UIWindowScene / CALayer / UIApplication / UIViewController / FBScene のインスタンス/クラスメソッドから `capture/secure/protect/record/snapshot/screenshot/disableUpdateMask/debug` 等を含む候補を `respondsToSelector:` / `class_getInstanceMethod` で安全に列挙し、`captureCandidates`（status）とログ `[scriptcanvas] capture protection candidates: ...` に出力。`_UISecureWindow` の有無も記録。
  5. **ログ/status**: 各ステップを `[scriptcanvas] capture step: ...`（window setter, secureUITextField, layerReparent ok/skipped, filters, restore）で出力。`overlay.status()` に `captureProtection`, `captureProtected`, `captureMethod`, `captureCandidates`, `captureMethodHint`, `captureReparented`, `captureTextField` を追加。失敗時は `none (fallback: normal rendering)`。
  6. 注意: private setter は従来どおり `respondsToSelector:` ガード + `@try` のみ。respring 回避のため window 差し替えや `_UISecureWindow` クラス生成は行わない。layer reparent も pointer 確認付き。失敗・例外時は通常描画のまま。

## 5. Host tests

`node tools/test_knivesesp.js` → **263 PASS / 0 FAIL**。
追加検証:
- ScriptCanvas: UIScreen scale → gRenderScale/バッファ/CTM/contentsScale/dpr、固定 1.0 の不在、persistent CGDataProvider+CGImage と 1 remote call/frame、legacy fallback、clear/render/present/JS timing 診断、text cache、native/status キー。
- captureProtection: 候補 probe 拡張（FBScene/UIApplication/disableUpdateMask/snapshot 等）、secure UITextField 全画面/empty inputView、layerReparent、filters、method override forwarding、status キー、旧 `_setSecure:` のみで終わらせないこと。
- KnivesESP: 新規 placeholder が 100ms 台で pending/unresolved 登録 → 実モデル同期後 250ms poll で 400ms 台に解決・描画（`resolveDelayMs`、`detect`）、一時 HP=0 で alive/drawn 維持 → 300ms 超安定 0 で死亡 → HP 正で復帰、`espStatus().render.native/jsBuildMs/jsDrawMs` と `diag.headReadsAvg/headOnlyMode`。

## 6. CI / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53059579950>（`success`、3m07s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト **263 checks PASS**、commit `23bc0a7`）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,765,314 bytes**、SHA256
  **`ba3f3f553ce89ce3e10fa624a3eb0fc41929af72d60606d0ca7fab1e8de66b83`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。
- 生成 assembly `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は CI artifact と一致させて同期済み
  （`ScriptCanvas_ScriptCanvasHtml.s` は変更なし）。

## 7. 実機確認手順（Breaker / オーナー）

1. **画質**: `overlay.status()` の `title` に `dpr=2.00`、`viewport.dpr=2.0`、`native {renderScale:2, pixelWidth:1668, pixelHeight:2388}` が出ること。文字・枠・線が WebView 時代 (dpr=2) 以上にシャープであること。
2. **性能**: `overlay.status().native` の `presentMode=zeroCopySharedCGImage`, `remoteCallsPerFrame=1`, `drawMs < 4ms` 目標、`clearMs/renderMs/presentMs` 内訳、`fps≈120`, `drawFps≈120`（updateHz=renderFps=120 のとき）。`espStatus().render.native` と `jsBuildMs/jsDrawMs` も確認。もし drawMs が残る場合は内訳（clear/render/present/sceneParse/js）を記録。
3. **新規敵検知**: ゲーム内で新規プレイヤーが AOI に入る/復活する場面で、`espStatus().detect {pending, unresolved, resolved, delayAvgMs, delayMaxMs, lastDelayMs}` と `entities[].resolveDelayMs` を確認。placeholder から実モデル同期まで 1.5〜2.5 秒待たず 250〜400ms 台で描画されること。HP 一時 0 の直後も消えず、0 が続く場合のみ死亡扱いになること。
4. **captureProtection（重要）**:
   - `espSetConfig({captureProtection:'保護（スクショ・画面録画に映らない）'})` に切替（既定 `auto`）。
   - Log で `[scriptcanvas] capture protection candidates: ...`（FBScene/UIApplication/UIWindow/CALayer 等の候補一覧）、`capture step: UIWindow._setSecure:(verified=...)`, `capture step: secureUITextField(frame=...,firstResponder=...,inputView=empty)`, `capture step: layerReparent ok/skipped (...)`, `capture protection applied: ... method=...UIWindow._setSecure:(verified=1)+secureUITextField(...)+layerReparent` を確認。
   - `overlay.status()` の `captureProtected`, `captureMethod`, `captureCandidates`, `captureReparented`, `captureTextField` を確認。
   - **MCP スクリーンショット（`_UICreateScreenUIImage`）と iPad 画面録画**で ESP が映らないこと、物理画面では通常通り見えること、タッチ貫通・回転・透明度・120fps が維持されることを確認。
   - 方式別に試す場合: `espSetConfig({captureProtectionMethod:'textfield'|'window'|'layersecure'|'filters'|'all'})`（既定 `'自動'`=auto）→ `captureMethod` と実キャプチャ結果を比較。`filters` は `CALayer.filters=[@"secure"]` を適用して解除可能。
   - もし secure UITextField + layerReparent でも映る場合は、`captureCandidates` のメソッド一覧と `captureMethod`/`captureReparented` ログを保存して Breaker/オーナーが共有。

## 8. ESP 即時更新（esp-repo / Sources / script_load）と設定 UI 整理

### 8.1 設定 UI に新項目が出ない原因と修正
- 原因: Tweaks / Sources の設定スキーマは `sources_prefs_schema(id)` = `sources_installed_package(id)[@"prefs"]` を見る。`script_load` で `tweak.js` だけ更新すると、インストール済みパッケージの `prefs`（v1.1.0 の古いスキーマ）が残り、`headColor` / `headFill` / `captureProtection` / `lineWidth` / `showHeadMarker` が UI に出なかった。
- 修正（`jinsb/Script.m` `script_control_load`）:
  - `script_load` の install 時、Sources の installed package を `sources_store_script_package` で同期保存するよう拡張（`prefs`, `version`, `name`, `description`, `author`, `section`, `url`, `package_url`, `prefs_count`）。`changed()` により Tweaks 一覧が `SourcesChanged` で即再読込。
  - メタデータ取得順: 明示引数 `prefs` / `version` / `title` / `name` 等 → 引数 `package` / `meta` dict → `package_url` → `url` がパッケージ JSON（`esp-repo/packages/*.json` のように `script` を含む JSON）ならそれをメタとして使用 → `url` が `.js` なら**同じディレクトリの `package.json` を自動取得**（`source/tweaks/KnivesESP/tweak.js` → `.../package.json`）→ 既存 installed package の prefs にフォールバック。
  - ログ: `[JS com.34306.knivesesp] script_load synced Sources package 1.1.10 (Knives Out ESP, prefs=39, metadata)`、`[SOURCES] stored com.34306.knivesesp 1.1.10 (mcp=yes prefs=39)`、戻り値 `prefs_count`。
  - `sources_store_script_package` のログにも `prefs=%lu` を追加。
- 例:
  - `script_load {"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/source/tweaks/KnivesESP/tweak.js"}`（同ディレクトリの package.json を自動取得 → prefs/version/name 同期）
  - `script_load {"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/packages/com.34306.knivesesp-1.1.10.json"}`（パッケージ JSON から script+prefs を一括取込）
  - `script_load {"url":".../tweak.js","prefs":[...],"version":"1.1.10"}`（明示指定）

### 8.2 esp-repo / 組み込み source / Remote Sources 更新手順
- `source/tweaks/KnivesESP/package.json` を **v1.1.10** に更新し、`python tools/make_source.py source --inline jinsb/default_source.json` と `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo` で再生成。
- `esp` ブランチの `esp-repo/` は常に最新: `repo.json`（version 1.1.10, `file: packages/com.34306.knivesesp-1.1.10.json`, sha256）＋ `packages/com.34306.knivesesp-1.1.10.json`（tweak.js 全文 + 最新 prefs 39 行）＋ `icon.png`。古い 1.1.9 パッケージファイルは削除。
- jinsb の **Sources** タブに `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` を追加（コードは `.json` で終わらなければ `/repo.json` を補完）→ KnivesESP を **UPDATE** すると、script と同時に installed package の prefs/version が更新され、Tweaks に v1.1.10 の設定が即出る（IPA 不要）。
- GitHub raw のキャッシュ（数分）で古い repo.json が返る場合は以下も利用可:
  - jsDelivr: `https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo`
  - 直接 `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` を Source として追加（`index_url` が `.json` をそのまま使用）
- 既存のインストール済みパッケージが `mcp:true` でも、Sources の UPDATE または `script_load`（上記）で prefs/version が上書きされる。組み込み `default_source.json` も 1.1.10 に更新済み。

### 8.3 prefs 整理（v1.1.10）
- 9 個の NOTE セクション見出し（【概要】【基本表示】【頭・ボーン】【HP・名前・距離】【対象】【色】【統計・進捗】【性能】【キャプチャ】）を各グループ先頭に置き、長文 NOTE を短い結果説明に圧縮。
- 30 個の設定キーを論理順に再配置（旧キー・既定値は完全維持）:
  1. 基本表示: `demo`, `rotation`, `boxStyle`, `showBox`, `showSnapline`, `lineWidth`
  2. 頭・ボーン: `showHeadMarker`, `headFill`, `headColor`, `showBones`
  3. HP・名前・距離: `showHpBar`, `showNames`, `showDistance`, `distanceTopN`
  4. 対象: `showTeam`, `hideBots`, `maxEntities`, `maxDistance`
  5. 色: `useTeamPalette`, `enemyColor`, `teammateColor`, `botColor`, `palette`
  6. 統計・進捗: `showStats`, `showBreakdown`, `statsPosition`, `showProgress`
  7. 性能: `renderFps`, `updateHz`
  8. キャプチャ: `captureProtection`
- 既定値: `showBones=false`, `renderFps=60`, `updateHz=30`, `showHeadMarker=true`, `headFill=false`, `headColor=#FF3B30`, `captureProtection=通常（スクショ・録画に映る）`, `lineWidth=1` のまま。
- Prefs UI は現状フラットリストなので、NOTE を見出し行として利用。`captureProtectionMethod` は UI に出さず `espSetConfig({captureProtectionMethod:'...'})` の上級者向け上書きのみ。
