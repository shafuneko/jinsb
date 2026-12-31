# ESP 修正第6弾（M1 iPad ANE carrier 固定 + ProMotion 120Hz / 描画FPS・更新Hz 拡張 + KnivesESP v1.0.9）

対象: `shafuneko/jinsb` の `esp` ブランチ（ベース `69049e4`、Fixes5 / 上流 2.3.0 マージ済み）。
本修正も **read-only**（ゲームへの注入・書き込みなし）。Fixes5 の PAC canonicalize、既存の MCP / ScriptCanvas /
EspDemo / 上流 2.3.0 は維持。

## C) 42-bit 非MTE iPad は socket carrier をやめ ANE carrier 固定（sbflush 残骸パニック防止）

### C.1 実機検証結果と原因（M1 iPad13,4 / 24B119）

- Fixes5 で Inject / Start KRW / Game 自動 attach / ESP は動作した（`/Game module found`、ESP 描画中）。
- しかし **ゲームプレイ中に jinsb が勝手に終了**し、その終了処理で KRW socket carrier が残していたソケットを
  閉じようとして **`sbflush` カーネルパニック**が発生（Stop KRW は未操作。jinsb のクラッシュ `.ips` /
  JetsamEvent は残っていない = exit 中に panic してレポートを書く前に落ちたため）。
  - panic: `sbflush: sb 0xfffffe83ffe87760 so ... cc 8 mbcnt 0 mb ... @uipc_socket2.c:1768`
  - `Panicked task: pid 421: jinsb (0 pages, 1 threads = 終了処理中)`
- 原因: **42-bit socket carrier はアプリ所有ページをソケットの mbuf ヘッダに差し込む**ため、セッションを開いたまま
  jinsb がクラッシュ / OS に kill / 終了すると、カーネルがソケット後始末（`sbflush`）でその残骸を触ってパニックする。
  jinsb 自体がなぜ終了したかは不明（クラッシュ or バックグラウンド kill）。
- **上流 jinsb 2.3.0 は同じ iPad13,4 で Inject 成功**しており、上流の `socketCompatible` は 39-bit（`0xffffff`）の
  ときだけ socket を使い、42-bit（`0xfffffe`）の iPad では **ANE carrier にフォールバック**して動く（実績あり）。
  42-bit socket carrier は fork が MTE 機（iPhone 17）向けに追加した経路。

### C.2 修正内容

- `jinsb/terminus/krw/target.m`: `KRWTargetConfigure` で `const BOOL kernelUsesMTE = KRWKernelUsesMTE(NULL, NULL);`
  を 1 回だけ判定し、`socketCompatible` を次のように変更:

```objc
configured.socketCompatible =
    allSocketGlobals &&
    ((addressPrefix == 0xffffff &&
      (legacyGeometry || hwxCPUSubtype == 3)) ||
     (addressPrefix == 0xfffffe && kernelUsesMTE));
```

  - 42-bit（`0xfffffe`）で `kernelUsesMTE == NO`（M1/M2 iPad: bits 59:56 は PAC 署名）→ **socketCompatible = NO**。
    `supportsStableSocketCarrier` が NO になり、`activatePrimitiveWithError:` は socket を試みずに **ANE carrier** を
    選ぶ。`socketOptional` は従来どおり `!legacyGeometry || addressPrefix == 0xfffffe`（42-bit は YES のまま、
    MTE 機で socket setup が失敗した場合の ANE フォールバックは維持）。
  - 42-bit MTE（`kernelUsesMTE == YES`: iPhone A19/A20 = iPhone 17 等）は従来どおり socket carrier。
    39-bit（`0xffffff`）も従来どおり。
  - `configured.kernelUsesMTE = kernelUsesMTE;`（判定を共有）。
- `jinsb/terminus/krw/krw.m`: `activatePrimitiveWithError:` の carrier 選択ログに carrier と `kernelUsesMTE` を出力:
  - `KRW carrier selected: ANE (kernelUsesMTE=%d, socketCompatible=%d)`
  - `KRW carrier selected: ANE (socket unavailable, kernelUsesMTE=%d)`
  - `KRW carrier selected: socket (kernelUsesMTE=%d)`
  既存の `KRW target derived: ... kernelUsesMTE=%d (detected=%d, FEAT_MTE=%@, source=%@)` と
  MemoryEngine の `[K] persistent KRW session ready: ... %s carrier`（`ane+bulk` / `socket`）、
  `engine_status.carrier` で確認できる。
- ANE 経路の PAC canonicalize: Fixes5 の `KRWCanonicalizeKernelAddress` は `readAtAddress:` / `writeAtAddress:`、
  `aneReadAtAddress:` / `aneWriteAtAddress:`、`aneRead64AtAddress:`、ANE 書き込み系（`zero64` / `write64Max` /
  `composed` / `write64Exact`）、bulk `observedWrite64AtAddress:`、socket carrier 入口に適用済みなので、
  ANE carrier でも PAC ビットが落ちて読み書きできる（追加変更なし）。`0xfffffd...` 物理 aperture エイリアスは不変。
- 終了時フック（保険）: `AppDelegate.m` は元々 `applicationWillTerminate:` と SIGTERM ハンドラで
  `jinsb_engine_stop()` をベストエフォートで呼んでいた。実機ログで追えるよう以下を追加:
  - `[mng] applicationWillTerminate: closing the open persistent KRW session`（+ 失敗/残存時ログ）
  - `[mng] SIGTERM: closing the open persistent KRW session`（+ 失敗/残存時ログ）
  - SIGKILL / クラッシュ / Jetsam では実行されないが、42-bit 非MTE iPad は socket carrier を使わないため
    ソケット残骸が残らず `sbflush` パニックは起きない。今後 jinsb が落ちた場合は `.ips` / JetsamEvent / ログが残る。
- ESP 側診断（KnivesESP v1.0.8 で追加、v1.0.9 でも維持）: `Script.m` の `mem.status()` が `carrier` /
  `socketCarrier` / `bulkRead` を返し、`espStatus().engine` に `carrier`, `socketCarrier`, `bulkRead`, `ane`,
  `recommendedUpdateHz`（ANE 時 15、socket 時 30）を出す。5 秒定期ログに `carrier=...`。
- **カーネルパニック回避**: mutable な socket carrier を使わないため、jinsb が kill/終了してもソケット残骸が残らない。

## A) 描画 FPS を 120 まで（ProMotion 対応）＋ `renderFps` 設定

### A.1 Info.plist / ScriptCanvas / renderer

- `jinsb/Info.plist`: **`CADisableMinimumFrameDurationOnPhone = YES`** を追加（iOS 15+ で ProMotion の
  高フレームレートを許可する Info.plist キー。プロジェクトは `GENERATE_INFOPLIST_FILE=YES` +
  `INFOPLIST_FILE=jinsb/Info.plist` なのでこのファイルに追記）。
- `tweak_sources/ScriptCanvas/ScriptCanvas.m`:
  - `sc_device_max_fps()`: `UIScreen.mainScreen.maximumFramesPerSecond`（ProMotion iPad/iPhone は 120、60Hz 端末は 60）。
  - `sc_apply_frame_rate_range(view)`: iOS 15+ の `UIView.preferredFrameRateRange` に
    `CAFrameRateRangeMake(maxFps > 60 ? 60 : maxFps, maxFps, maxFps)` を設定（例: 60/120/120）。
    overlay ウィンドウ、ルートビュー、WKWebView、WKWebView.scrollView に適用（`respondsToSelector:` + `@try` で安全に。
    UIKit SDK の UIView ヘッダに `preferredFrameRateRange` の宣言がないため、同 setter を持つプロトコルへキャストして
    設定し、応答したビューがあれば `applied=true` とする）。
  - WKWebView 作成ログに `frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d` を追加。
  - renderer の `document.title` から `dfps`（実測描画 fps）と `tfps`（renderer に適用された targetFps）を
    `sc_poll_title` で解析。
  - `script_canvas_orientation()` に `maximumFramesPerSecond` を追加。
  - `script_canvas_status()` に `maximumFramesPerSecond`, `preferredFrameRateRange` (`min`/`max`/`preferred`/`applied`),
    `targetFps`, `drawFps` を追加（既存の `fps`, `draw_ms`, backpressure 等は維持）。
- `tweak_sources/ScriptCanvas/ScriptCanvasHtml.m`（内蔵 renderer JS）:
  - `requestAnimationFrame(frame)` は毎フレーム再アーム（rAF はディスプレイレート 60/120Hz で回り続ける）。
  - シーンに `targetFps` があれば `(t - lastDraw) < (1000/targetFps - 0.25)` の間はキャンバス描画（clear + ops）を
    スキップ。`targetFps` が 0/未指定なら毎 rAF 描画（従来動作）。60Hz 端末では target が 120 でも rAF が 60 のため
    実測上限は 60。
  - 実測 rAF fps (`fps`)、実測描画 fps (`dfps`)、適用 target (`tfps`)、`draw`, `ops`, `rot`, `vw/vh/dpr`, `vvo/vvh`
    を 500ms 毎に `document.title` へ出力（title 更新は描画スキップ中も実施。既存の `vw=W;vh=H;dpr=DPR` 形式は維持）。
- `jinsb/ScriptCanvas.h`: 仕様コメント更新（`targetFps`, `maximumFramesPerSecond`, `preferredFrameRateRange`,
  `fps`/`drawFps`/`targetFps`, Info.plist キー）。
- `source/tweaks/KnivesESP/tweak.js` / `package.json`:
  - 新 pref **`renderFps`**（choice: `自動` / `60` / `90` / `120`、既定 `自動`、タイトル「描画FPS（リフレッシュレート）」）。
    内部正規値は `'auto'` または数字文字列。`normRenderFps` が日本語 `自動` と旧値/数値上書きを正規化。
  - `overlay.orientation().maximumFramesPerSecond` を `rotationState.deviceMaxFps` に保存し、`resolveRenderFps()` で
    `targetFps` を決定（`auto` → 端末最大、明示値は 15..240 に clamp 後、端末最大で cap）。
    例: 120Hz iPad で `自動`/`120` → 120、`60` → 60、`90` → 90、60Hz 端末で `120` → 60。
  - tick で scene に `targetFps` を含めて `overlay.draw(scene)` へ送る。
  - `overlay.title()` の `dfps` / `tfps` / `fps` を `renderInfo` に取り込み、`espStatus().render` に
    `{ fps, drawFps, rendererTargetFps, targetFps, requestedFps, maximumFramesPerSecond, ... }` を出す。
    `espStatus().orientation.maximumFramesPerSecond` も追加。
  - 日本語 NOTE を追加: 「描画FPS: 端末の最大リフレッシュレート（iPad ProMotion等）まで。…120にしてもデータ更新Hzが
    低いと動きは増えません。高くすると発熱・電池消費が増えます。実測は overlay.status() の fps / espStatus().render で
    確認できます。」

### A.2 120fps が出ない場合の診断

- `overlay.status()` / `script_status.overlay` に `maximumFramesPerSecond`、`preferredFrameRateRange`（設定値と
  applied）、`fps`（実測 rAF）、`drawFps`（実測描画）、`targetFps`（renderer が受けた target）、`draw_ms`、
  `title` を出す。ログには `[scriptcanvas] WKWebView created ...; frame rate deviceMax=... preferredFrameRateRange=... applied=...`
  が出る。実機で `deviceMax=120` / `applied=1` なのに `fps` が 60 付近のままなら、WKWebView/WebContent 側の
  rAF 制限（SpringBoard プロセス側の制約）が原因と切り分けできる。数値は `script_status` と
  `espStatus().render` の両方で確認可能。

## B) `updateHz` の上限を 120 に拡張（5〜120、既定 30 のまま）

- `source/tweaks/KnivesESP/package.json`: `updateHz` スライダーを `min 5 / max 120 / step 1 / default 30` に拡張
  （タイトル「更新レート(Hz)」は維持）。
- `tweak.js`: `loadConfig` と `scheduleTimer` の clamp を 5..120 に変更（`clamp(..., 5, 120)`）。
  `boneHz` は既存の 20 のまま（`min(boneHz, updateHz)` で上限）。位置/カメラは毎 tick、骨 local は `boneHz` キャッシュのまま。
- **ネイティブタイマー**: `jinsb/Script.m` の `__after`（`every()` の実装）が `seconds < 0.02` を 0.02 に丸めており、
  60Hz（16.7ms）・120Hz（8.3ms）の指定が **50Hz 上限**に潰れていた。下限を **0.004 s（250Hz）** に変更。
  実装は GCD `dispatch_source` タイマー（`rl_tweak_queue()` 上、`seconds` 間隔・leeway `seconds/10`）で、
  詰まった tick は積み上がらず次回発火に合流する（自己補正の実測 loop fps は JS 側で計測）。
  `device.maxFps` も JS から参照可能に追加。
- **診断の拡張**: `espStatus().loop` に `requestedHz`, `actualHz`（＝実測 fps）, `ms`, `fps`, `ticks`、
  `espStatus().diag` に `requestedHz`, `actualHz`, `loopMs`, `readsPerTick`（`readCalls`）, `skelReads` 等を追加。
  5 秒定期ログに `reqHz=<要求Hz> loop=<実測fps> reads=<reads/tick> skel=<skelReads/tick>` を出力。
  進捗行の末尾にも ` / loop <実測Hz>Hz` を追加。要求 Hz に届かない場合は実測 loop fps / ms がそのまま見える。
- 日本語 NOTE 更新: 「更新レート(Hz): 30推奨（5〜120）。…60〜120は…メモリ読み回数・発熱・電池が増える。
  ANE carrier の iPad では読み速度の上限で実測が頭打ちになる場合がある。実際の loop fps はログ/進捗/espStatus().loopで
  確認（ANE接続のM1 iPad等では15〜20程度がおすすめ。接続方式はespStatus().engineで確認）。」
- `package.json` version **1.0.9**（生成物 `default_source.json` / `esp-repo` 再生成、旧 1.0.8 package 削除）。

## D) ホストテスト

```
$ node --check source/tweaks/KnivesESP/tweak.js
$ node tools/test_knivesesp.js
212 checks PASS / 0 FAIL
ALL KNIVESESP HOST TESTS PASSED
```

- 旧 197 checks から **15 checks 追加**（212 checks）。
- 追加: Info.plist `CADisableMinimumFrameDurationOnPhone`、ScriptCanvas の `preferredFrameRateRange` /
  `maximumFramesPerSecond` / `UIScreen` / status keys / title の `dfps`/`tfps` 解析・frame rate ログ、
  renderer JS の rAF 維持 + `targetFps` 描画スロットル + title の `fps`/`dfps`/`tfps`、
  `Script.m every()` 下限 0.004s と `device.maxFps`、`renderFps` の自動/60/90/120・数値上書き・日本語 `自動`・
  未知値フォールバック・60Hz 端末での上限 60・`espStatus().render` の fps/dfps/tfps 解析、
  `updateHz` 90/120 のタイマー間隔と clamp 5..120、`loop`/`diag` の requested/actual Hz、
  package v1.0.9 / renderFps pref / updateHz slider 5..120 / 新しい NOTE 文面（描画FPS・更新レート・ANE carrier 頭打ち）。
- 既存 197 checks（C の ANE carrier 固定 / carrier ログ / 終了フック / mem.status / engine 診断、Fixes5 canonicalize、
  棒人間ボーン、日本語 prefs、上流 2.3.0 取り込み等）は維持。
- 生成物: `default_source.json` / `esp-repo` を v1.0.9 で再生成。AppEngine は変更なし。

## E) CI / Release / IPA

- コード commit: **`e84a48adbc89bfe45bccec05b74a56e15033c6cf`**（`esp`、親 `c1088b5`。ベースは Fixes5 の docs `69049e4`、
  途中に C 単体の `8ec306a`、A/B/C 統合の `c1088b5`、ScriptCanvas の `preferredFrameRateRange` コンパイル修正の
  `e84a48a`）。`c1088b5` の初回 CI（run 53026806589）は `UIView` に `preferredFrameRateRange` プロパティが
  ない SDK でコンパイルエラーになったため、`e84a48a` で `respondsToSelector:` + プロトコル経由の実行時 setter に修正した。
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53026988556>（`success`、2m26s、`macos-26-intel` / Xcode SDK 26.5、
  build job 2m21s）
  - `Generate built-in source and tweak assembly` 通過（OverlayHUD / EspDemo / ScriptCanvas を CI で再生成）
  - `Host tests` 通過（生成物差分なし、`node tools/test_knivesesp.js` **212 checks PASS**）
  - `Build app`: `BUILD SUCCEEDED`
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `e84a48a` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,671,486 bytes**
  - SHA256: **`546172a1b27a689039f3a09c79414aef2d48b2aa4cffed701515c4adc8ed86c9`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 159,942 bytes（SHA256 `15974c14c0caf3b5db83d21c804c6a989953a138836bc0fdc6f23199ea9999b3`）
- CI artifact の生成 assembly 比較: `OverlayHUD_OverlayHUD.s` / `EspDemo_EspDemo.s` はリポジトリと SHA256 一致。
  `ScriptCanvas_ScriptCanvas.s` / `ScriptCanvas_ScriptCanvasHtml.s` は今回の ProMotion / renderFps 変更で再生成されたため
  CI artifact の内容（SHA256 `c75897ae7679...` / `62af24ca2e13...`）に同期した（本 `[skip ci]` コミットに同梱。
  リリース IPA はこの同期済み assembly をコンパイルしたものと同一）。
- この CI/Release 値の追記と assembly 同期は `[skip ci]` のドキュメントコミットで行う（ビルド対象コードは `e84a48a` と同一）。

## F) 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストール。**本修正は read-only のみ**（ゲームへの注入・書き込みなし）。

1. **M1 iPad（iPad13,4 / iPadOS 27.2 24B119 等）— ANE carrier 固定 / パニック回避**
   - jinsb を開き **Inject** → パニックなしで `RESULT: SpringBoard call channel ready`。
     ログ: `KRW target derived: ... kernelUsesMTE=0 (... FEAT_MTE=0, source=sysctl)`。
   - 荒野行動（`Game`）を起動して Log タブ **Start KRW**:
     - `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)`（`carrier selected: socket` が**出ない**）。
     - `[K] persistent KRW session ready: ... ane+bulk carrier, 42-bit VA, ... aperture ok ...`、`attach pid=... name=Game`、
       `KRW 42-bit non-MTE kernel address canonicalized for the carrier (...)`（1 回）。
     - `engine_status`: `carrier="ane+bulk"`, `socketCarrier=false`, `bulkRead=true`, `attachedName="Game"`。
   - `list_regions` 成功・`/Game` モジュール発見・KnivesESP 有効化後 `espStatus().engine.carrier === 'ane+bulk'`、
     ESP 描画（枠・棒人間ボーン・HP バー等）を確認。重い場合は prefs の更新レートを 15〜20 に下げる（既定 30）。
   - **パニック回避**: ゲームプレイ中（KRW セッション OPEN のまま）に jinsb を通常終了 →
     `[mng] applicationWillTerminate: closing the open persistent KRW session` と `krw_deinit=0`、
     **`sbflush` パニックが起きないこと**。さらに jinsb を強制終了（SIGKILL 相当）しても **カーネルパニックが
     起きないこと**（ANE carrier はソケットを残さない）。再び jinsb が落ちる場合は `.ips` / JetsamEvent / ログを保存。
   - 終了時は従来どおり **Stop KRW**（`krw_deinit=0`）→ アプリを閉じる。
2. **ProMotion / 120Hz 描画（M1 iPad13,4 は 120Hz）**
   - `script_eval {"name":"com.34306.knivesesp","code":"overlay.status()"}` または `script_status.overlay` で
     `maximumFramesPerSecond=120`、`preferredFrameRateRange`（min 60 / max 120 / preferred 120 / applied true）、
     `fps`（実測 rAF）が 120 近く（例 115〜120）、`drawFps`、`targetFps`、`draw_ms` を確認。
     ログに `[scriptcanvas] WKWebView created ...; frame rate deviceMax=120 preferredFrameRateRange=60/120/120 applied=1`。
   - `espStatus().render`: 既定 `requestedFps:"auto"` で `targetFps:120`、`fps` が 120 近く、`drawFps` が target 付近。
     `renderFps` を 60 にすると scene の `targetFps:60`、`drawFps` が 60 前後（rAF の `fps` は 120 のまま）。
     90 では 90 前後（120Hz では半端な値になる場合は実測表示を優先）。60Hz 端末（iPhone 等）では 120 を選んでも
     上限 60（`maximumFramesPerSecond=60`, `targetFps=60`）。
   - 120fps が出ない場合: `maximumFramesPerSecond` / `preferredFrameRateRange.applied` / `fps` / `drawFps` / `title` と
     `[scriptcanvas] frame rate ...` ログを保存して報告（WebContent 側の rAF 制限の切り分け用）。
3. **updateHz 5〜120**
   - prefs の「更新レート(Hz)」スライダーが 5〜120（既定 30）。`espSetConfig({updateHz:120})` または prefs で 120 に設定。
   - `espStatus().loop` に `requestedHz:120`, `actualHz`, `fps`, `ms`、`espStatus().diag` に `requestedHz`/`actualHz`/`loopMs`/
     `reads`/`skelReads` が出る。5 秒ログに `reqHz=120 loop=<実測> reads=N skel=N`、進捗行末尾に ` / loop <実測>Hz`。
   - 要求 Hz に届かない場合（ANE carrier の読み上限等）は `actualHz`/`loop`/`ms` の実測値が表示される。
     高 Hz で発熱・電池・読み回数が増えるため、通常は 30 推奨。ANE 接続の iPad は 15〜20 程度がおすすめ。
   - 60Hz 端末では 60 以上を指定しても実測 loop fps は 60 程度が上限（タイマー下限 4ms は 120Hz 以上を許容）。
4. **iPhone 17（MTE / socket carrier / 60〜120Hz）の回帰**
   - ログ: `kernelUsesMTE=1`、`KRW carrier selected: socket (kernelUsesMTE=1)`。
     `engine_status.carrier="socket"`, `socketCarrier=true`, `bulkRead=false`、`espStatus().engine.carrier==='socket'`。
   - Inject → Start KRW → attach Game → `list_regions` / `/Game` モジュール取得 / ESP 表示が従来どおり。
     `KRW 42-bit non-MTE kernel address canonicalized...` は出ないこと。`mem_bench` の性能が従来並みであること。
   - ProMotion iPhone（120Hz）では `overlay.status().maximumFramesPerSecond=120`、`fps`/`drawFps` を確認。
     60Hz iPhone では上限 60。
5. **共通回帰**
   - MCP の `engine_status` / `list_processes` / `attach` / `list_regions` / `read_memory` / `scan_number` / `write_gate`、
     Stop KRW（`krw_deinit=0`）。
   - KnivesESP v1.0.9（描画FPS・更新レート・棒人間ボーン・日本語設定・NOTE 説明）、Start KRW / Game 自動 attach、
     上流 2.3.0 の Fonts / KeyboardStyle、ScriptCanvas / EspDemo / HUD、既存 tweak。

## G) 変更ファイル

- `jinsb/terminus/krw/target.m` — 42-bit 非MTE は `socketCompatible=NO`（ANE carrier 固定）、`kernelUsesMTE` 判定共有
- `jinsb/terminus/krw/krw.m` — `KRW carrier selected: ANE|socket (... kernelUsesMTE ...)` ログ
- `jinsb/AppDelegate.m` — `applicationWillTerminate` / SIGTERM の KRW 停止ログ（既存の停止フック維持）
- `jinsb/Script.m` — `__after` タイマー下限 0.02s → 0.004s、`device.maxFps`、`mem.status()` の carrier 情報（v1.0.8）
- `jinsb/ScriptCanvas.h` — ProMotion / 120Hz、`targetFps`、status フィールドの仕様コメント
- `jinsb/Info.plist` — `CADisableMinimumFrameDurationOnPhone = YES`
- `tweak_sources/ScriptCanvas/ScriptCanvas.m` — `preferredFrameRateRange`、`maximumFramesPerSecond`、
  `targetFps`/`drawFps` 解析、status/orientation 診断、frame rate ログ
- `tweak_sources/ScriptCanvas/ScriptCanvasHtml.m` — rAF 維持 + `scene.targetFps` 描画スロットル、`fps`/`dfps`/`tfps` title 出力
- `source/tweaks/KnivesESP/tweak.js` — `renderFps`（automatic/60/90/120、端末最大で cap）、scene.targetFps、
  `espStatus().render` 診断、updateHz clamp 5..120、loop/diag の requested/actual Hz、進捗の loop Hz、NOTE/ログ更新
- `source/tweaks/KnivesESP/package.json` — version 1.0.9、`renderFps` pref、updateHz slider 5..120、NOTE 追加/更新
- `jinsb/default_source.json`, `esp-repo/repo.json`, `esp-repo/packages/com.34306.knivesesp-1.0.9.json`（旧 1.0.8 削除）— 生成物
- `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js` — テスト 212 checks
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES6.md` を paths-ignore、Release ノートに Fixes6 / v1.0.9 / ProMotion を追記
- `MCP.md`, `ESP.md` — ANE carrier 固定、carrier ログ、描画 FPS / updateHz 5〜120、診断を反映
- `ESP_FIXES6.md` — 本レポート

## H) 注意・残課題

- 実機確認は新 IPA で Breaker が実施する（実機 MCP は未操作）。最優先は M1 iPad13,4 / 24B119 での
  `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)`、`carrier="ane+bulk"`、ゲーム中に jinsb を
  落としても `sbflush` パニックが起きないこと。
- ANE carrier は socket より読みが遅い。ESP の既定 updateHz は 30 のまま、重い場合は 15〜20 を目安に下げる
  （`espStatus().engine.recommendedUpdateHz` は ANE 時 15）。高 updateHz（60〜120）は発熱・電池・読み回数が増える。
- 120fps の rAF は Info.plist キー + `preferredFrameRateRange` で解禁する設計。実機で `maximumFramesPerSecond=120` /
  `preferredFrameRateRange.applied=true` でも `fps` が 60 のままなら WebContent（SpringBoard プロセス）側の制約が
  残っている。その場合は `overlay.status()` の `fps`/`drawFps`/`title` とログを保存して報告（`renderFps` の
  描画スロットル自体は rAF 60 でも target を守る）。
- `renderFps` の既定は `自動`（端末の最大リフレッシュレート。ProMotion iPad では 120）。電池を気にする場合は 60 を選ぶ。
- 90fps は 120Hz ディスプレイでは 8.3ms 間隔に対して 11.1ms のため、実測は 60fps 前後になることがある
  （`drawFps` に実測が出る）。
- SIGKILL / Jetsam / クラッシュでは `applicationWillTerminate` / SIGTERM は実行されない（停止フックは正常終了時の
  ベストエフォート）。ただし 42-bit 非MTE は socket carrier を使わないため、終了時の `sbflush` パニックは起きない。
- jinsb 自体が終了した真因（クラッシュ or バックグラウンド kill）は未特定。再発時は `.ips` / JetsamEvent / ログを確認する。
*** End Patch
