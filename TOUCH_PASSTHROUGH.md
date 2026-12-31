# EspDemo タッチ貫通修正レポート（全モード全面貫通）

## 1. オーナー実機テストで判明した症状（修正前ビルド）

- `canvas` / `image` モード: **画面全体でタップが通らない**（全面でタッチを吸う）。
- `layers` モード: **描画されている部分（文字や枠）だけタップを吸う**。描画されていない箇所は通る。
- 原因の見当（タスク指示）: SpringBoard 側で `-hitTest:withEvent:` / `-pointInside:withEvent:` の上書きが実際に効いているか未検証だった。
  `AXUIPassiveWindow`（`_ignoresHitTest=YES`、Cyanide C2 で透明 WKWebView の全面貫通実機確認済み）が SpringBoard に存在する。
  ローカルクラスの override だけに頼る `EspDemoWindow` は WKWebView の内部ビューや SpringBoard のタッチ配送に負けることがある。

## 2. 調査で分かったこと

- 修正前の `esp_demo_status.window.hitTestNil` は **`[gWin hitTest:...]` をアプリ側で呼んでいた**。
  `gWin` は `EspDemoWindow` の shadow proxy で、ローカルの `-hitTest:withEvent: { return nil; }` がそのまま実行されるため、
  **SpringBoard 側の実リモートメソッドの結果を見ていなかった**（常に true になる偽の検証）。
- SpringBoard 側の実クラス・実 `hitTest:` を調べるため、`RLProxy` に `rl_plain_proxy(remote)` を追加した。
  これは shadow フラグを持たない別ハンドルで、メッセージがローカル override を通らずに **SpringBoard の実 `objc_msgSend`** に届く。
- タッチ貫通を「ローカル override に依存しない」多層防御に変更した:
  1. **窓**: SpringBoard の `AXUIPassiveWindow`（`_ignoresHitTest=YES`）を優先使用。
     `NSClassFromString(@"AXUIPassiveWindow")` が無い / 生成失敗時は `EspDemoWindow : UIWindow` にフォールバック。
  2. **フォールバック窓の強制 nil**: リモートの実クラスに対して
     `class_replaceMethod(rcls, @selector(hitTest:withEvent:), sched_yield, "@40@0:8{CGPoint=dd}16@32")` と
     `pointInside:withEvent:` (`"B40@0:8{CGPoint=dd}16@32"`) を実行。`sched_yield()` は戻り値 0 で、
     `hitTest:` は nil、`pointInside:` は NO を返す。SpringBoard 内の関数が直接実行されるためアプリの状態に依存しない。
  3. **再帰的非インタラクティブ化**: `esp_reinforce_passthrough()` で
     - window / EspDemoRootView の `userInteractionEnabled = NO`
     - `gRoot` 配下の全 UIView（layers の枠 UIView、UILabel、HP バー、stats label、WKWebView とその内部ビュー）を
       再帰的に `userInteractionEnabled = NO`
     - WKWebView 自体 `userInteractionEnabled = NO`、`scrollView.scrollEnabled = NO`、
       `scrollView.userInteractionEnabled = NO`、`scrollView.panGestureRecognizer.enabled = NO`
     - CAShapeLayer / CALayer は UIView ではないためタッチ対象にならない
     モード開始・entity 数変更時に毎回適用。
  4. **検証（pump / plain proxy 経由）**: `[espdemo] passthrough verify:` ログと `esp_demo_status.window` に
     - `remoteClass`（SpringBoard 側の実クラス名）
     - `isAXUIPassiveWindow`, `forcedHitTestNil`, `ignoresHitTestIvar`
     - `hitTestRemoteNil` / `hitTestNil`（plain proxy で SpringBoard の実 `hitTest:` を呼んだ結果。`hitTestTarget` に戻り先）
     - `hitTestImpl` / `uiWindowHitTestImpl`（実 IMP の比較）
     - `localProbeNil`（ローカル override の結果。参考）
     - `userInteractionEnabled`, `rootUserInteractionEnabled`, `webviewUserInteractionEnabled`, `webviewScrollEnabled`
  を出力。`Bridge.m` の `twin_methods` はメソッド設置に失敗した数をログに出すようにした（フォールバック診断用）。

## 3. 変更ファイル

- `tweak_sources/EspDemo/EspDemo.m`:
  - `AXUIPassiveWindow` 優先の窓生成、`esp_force_remote_hit_test_nil()`、`esp_probe_remote_hit_test()`、
    `esp_disable_interaction_recursive()`、`esp_reinforce_passthrough()`、検証レポート/ログ/status フィールド。
  - scene モードを明確に **未実装（調査のみ）** 表示に変更（`unimplemented:true`, `implemented:false`,
    `status:"unimplemented"`, `message:"未実装（調査のみ）: ..."`, `sceneImplemented:false`,
    `modes[scene].implemented:false`, `note:"未実装（調査のみ） / NOT IMPLEMENTED ..."`）。
    何も描画しないことは従来どおり。
- `jinsb/Bridge.m`: `rl_plain_proxy(uint64_t remote)` 追加、`twin_methods` の設置失敗ログ。
- `jinsb/RLTweak.h`: `rl_plain_proxy` 宣言。
- `jinsb/MCP.m`: `esp_demo` / `esp_demo_status` の説明更新（全面貫通・検証フィールド・scene 未実装）。
- `ESPDEMO.md` / `MCP.md` / `README.md`: 上記の説明・検証手順・scene 未実装と必要 API を追記。
- `.github/workflows/mcp-overlay.yml`: `paths-ignore` に `TOUCH_PASSTHROUGH.md` を追加。

## 4. ビルド / 検証

- ブランチ: `mcp-overlay`
- コード commit: `296ac49c2c497ca8b6c503cd079b61f50b3f95e4`
- CI run: https://github.com/shafuneko/jinsb/actions/runs/52952182615 （success、macos-26-intel / Xcode 26.6 / iOS 26.5 SDK）
- Release: https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest
- IPA: `jinsb-mcp-overlay-unsigned.ipa`（bundle id `com.shafuneko.jinsb.mcp`）
- IPA SHA256: `a2aed0f07a9e28bd4f5b7e499cfeab2da426b5bdea1db14509ca7c488c0c9bca`
- `lipo -archs`: `arm64e unknown(16777228,12)`（fat cpusubtypes `[2, 12]` = `arm64e` + `arm64e.x1`）
- シンボル確認: `tools/check_symbols.py` で `_overlay_hud_show` / `_overlay_hud_commit` / `_esp_demo_handle` /
  `_esp_demo_status` を 2 スライスで確認（`SYMBOL CHECK OK`）。Release の IPA を再ダウンロードして SHA256・
  シンボルをローカルでも再確認済み。
- `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` は上記 CI の `generated-tweaks.tar.gz` から取り込んで更新
  （`_rl_plain_proxy` 呼び出し・`AXUIPassiveWindow`・`sched_yield`・`[espdemo] passthrough verify:` 文字列を含む）。
- 実機での再テスト（タップ貫通・`passthrough verify` ログ確認）はオーナー待ち。この環境には iOS 実機が無い。

## 5. オーナー再テスト手順

1. Release `mcp-overlay-latest` の IPA を arm64e/x1 保持署名で直接インストール（LiveContainer 不可）。
   サイドロードツールの「メモリ制限バイパス」は OFF のまま。
2. jinsb 起動 → Log タブで MCP URL/token 確認 → **Log タブの Inject**。
3. `esp_demo {"enabled":true,"mode":"canvas","entities":50,"fps":60}` で起動。
   - `get_logs {"tail":30}` に `[espdemo] passthrough verify: remoteClass=... AXUIPassiveWindow=1 ... remoteHitTestNil=1 target=nil ...`
     または `forcedHitTestNil=1 ... remoteHitTestNil=1 ...` が出ること。
   - `esp_demo_status.window` で `hitTestRemoteNil=true`、`hitTestTarget="nil"`、`userInteractionEnabled=false`、
     `rootUserInteractionEnabled=false`、`webviewUserInteractionEnabled=false`、`webviewScrollEnabled=false` を確認。
4. オーバーレイ表示中に、描画部分の上を含めて画面のどこでも下のホーム画面/アプリのタップ・長押し・スクロールが効くことを確認。
   同様に `layers` / `image` でも確認（各モード切替: `esp_demo {"mode":"layers"}` / `{"mode":"image"}`）。
5. `screenshot` で下の画面の上に ESP が重なって見えることを確認。
6. 問題があれば `esp_demo_status` の `window` 全体と `[espdemo] passthrough verify:` / `[TWEAK]` ログを共有。

## 6. scene モード（未実装・調査のみ）と実装に必要な追加 API

- 現在の `esp_demo {"mode":"scene"}` は **何も描画しない未実装スタブ**。応答に
  `ok:false, unimplemented:true, implemented:false, status:"unimplemented", message:"未実装（調査のみ）..."` を返し、
  `esp_demo_status.modes` の scene も `available:false, implemented:false`。UI 上もこのメッセージで未実装と分かる。
- scene（MilkyWay 型のシーン透過ホスト）を実装する場合に必要な追加 API / 調査項目:
  1. **SpringBoard 側のシーンホスト**: 透過背景の `FBScene` を取得・ホストする仕組み。MilkyWay の
     `MWSceneHelper` が `FBSceneManager` / `_sceneManager` → `FBScene` → `createLayerHostView:` → `UIView` ホスト、
     `setSceneForeground:` / `wakeUpScene:` / `sleepScene:`、`MWBackgrounderManager` の assertion 管理を実装済み。
     EspDemo から共用するには、MilkyWay と競合しない参照カウント/排他、または別 tweak への分離が必要。
  2. **透過 scene の提供プロセス**: テストアプリまたは jinsb 自身の別シーン。scene 側で canvas/layers 相当の ESP 描画と
     scene の背景透過、`_ignoresHitTest` / `userInteractionEnabled=NO`（フォアグラウンド/フォーカス状態でも）が必要。
  3. **データ経路**: app → scene 用の loopback（WS / 共有メモリ / XPC）。現状の MCP loopback は app 内 JSC 用で、
     別プロセスの scene クライアントへ ESP データを push する経路が未実装。
  4. **計測**: scene 側の `CADisplayLink` による fps/draw_ms、SpringBoard ホスト側の合成コスト。
  5. **ライフサイクル**: scene の suspend/background/foreground 復帰、assertion、メモリ消費、既存 MilkyWay との競合検証。
- 上記 1〜4 は現状の tweak/API に無いため、scene 実装は追加のホスト API 調査・実装が必要。タッチ貫通修正とは分離して進めるのが安全。
