# EspDemo: ダミーデータ ESP オーバーレイ（描画方式比較・FPS 計測・タッチ貫通）

`mcp-overlay` ブランチに追加した **EspDemo**（ダミーデータの ESP オーバーレイ tweak）の説明と計測用メモです。
オーナー要望の「(1) オーバーレイ描画でどこまでフレームレートが出るか計測」「(2) オーバーレイが機能して下のアプリに入力が伝わるか確認」
「描画方式を全種類つくって実機で比較」に対応します。

> **実機計測の状態**: この作業環境には iOS 実機が無いため、**実機での FPS / draw_ms 実測値とタッチ貫通の再確認は未実施**です
> （オーナー実機テストで初回のタッチ貫通が不完全と判明したため、全モード全面貫通に修正しました。詳細は `TOUCH_PASSTHROUGH.md`）。
> ビルド（arm64e + arm64e.x1 IPA）・シンボルのリンク・CI は検証済み、実機値はオーナーが下記手順で取得してください。
> 計測結果の表は「未計測」のままにし、実機で得た数値をそのまま記入できる形式にしてあります。

> **既知の注意（Inject と Jetsam）**: サイドロードツール（署名/インストールツール）の **「メモリ制限バイパス」
> (memory limit bypass) 系の機能が ON** だと、jinsb が Inject 時に Jetsam（`vm-pageshortage`）で落ちることが
> あります。オーナー実機で **OFF にすると Inject が正常に通る**ことを確認済みで、jinsb 本体のコードの問題では
> ありません（KASLR のスライド解決は意図的に一時的なメモリ圧力をかけるため、この種のツール機能と競合します）。
> まず OFF で試してください。Inject の切り分けログは `[INJ]` / `[K]` / `[KS]`（KASLR 進行状況・
> 各段階の `footprint N MB`）として Log タブと `Documents/jinsb_log.txt` に出ます。

## 追加物

| ファイル | 内容 |
|---|---|
| `jinsb/EspDemo.h` | EspDemo の C API（`esp_demo_handle`, `esp_demo_status`, `esp_demo_start/stop`） |
| `tweak_sources/EspDemo/EspDemo.m` | EspDemo 本体（プレーン Objective-C の tweak ソース。Logos/Theos 不要） |
| `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` | CI が生成した arm64e アセンブリ（ローカルビルド用にコミット） |
| `jinsb/MCP.m` | MCP ツール `esp_demo` / `esp_demo_status`、`run_action esp_demo`、`hud_status` / `jinsb_status` への `esp_demo` 統合 |
| `jinsb/Prefs.m` | Tweaks タブの EspDemo 設定（autoStart / mode / entities / fps / stats） |
| `tools/mcp_smoke.py` | 必須ツールに `esp_demo` / `esp_demo_status` を追加、`--full --esp` で canvas 起動〜FPS ログ確認〜停止 |
| `.github/workflows/mcp-overlay.yml` | EspDemo の tweak アセンブリ生成・シンボル検証・artifact 同梱 |

EspDemo は **tweak スイッチ（Tweaks タブの「EspDemo」）+ %ctor** を持ち、`rl_tweak_names()` に現れます。スイッチは既定 OFF です。

## 有効化・操作（MCP / Tweaks タブ）

### MCP

```jsonc
// 起動（例: canvas, 50 entities, 60fps 目標, 統計表示あり）
{"name":"esp_demo","arguments":{"enabled":true,"mode":"canvas","entities":50,"fps":60,"stats":true}}

// モードだけ切替（実行中なら再起動なしで切替、停止中なら起動）
{"name":"esp_demo","arguments":{"enabled":true,"mode":"layers"}}
{"name":"esp_demo","arguments":{"enabled":true,"mode":"image","entities":80,"fps":60}}

// entity 数・fps・stats のライブ変更（実行中でも可）
{"name":"esp_demo","arguments":{"entities":100}}
{"name":"esp_demo","arguments":{"fps":120,"stats":false}}

// 停止 / 状態
{"name":"esp_demo","arguments":{"enabled":false}}
{"name":"esp_demo_status","arguments":{}}
```

`run_action` 経由も可（トップレベル引数・`args` の両方を受け付けます）:

```json
{"name":"run_action","arguments":{"action":"esp_demo","enabled":true,"mode":"image","entities":100,"fps":60}}
```

- `hud_status` の結果に `esp_demo` キー（`esp_demo_status()` と同じ内容）が入ります。
- `jinsb_status` にも `esp_demo` キーが入ります。
- `esp_demo` / `esp_demo_status` は **Inject 後**（bridge ready）に使えます。Inject 前に `enabled:false` を呼んだ場合は「未注入なので停止対象なし」を返します。
- `mode` は `canvas` / `layers` / `image` / `scene`。`scene` は調査のみ（下記）で、要求すると
  `{ok:false, error:"scene mode is investigation-only ...", investigation:true}` を返します（既存の動作は止めません）。
- `enabled` を省略して `mode/entities/fps/stats` だけ渡した場合: 実行中なら設定変更、停止中なら指定設定で起動します。
  引数なしの `esp_demo {}` は現在の状態を返します。

### Tweaks タブ

Tweaks タブに **EspDemo** が追加されます（設計は既存の Tweaks タブと同じ。他の tweak や UI は変更なし）。

| 設定 | 既定 | 内容 |
|---|---|---|
| Start dummy ESP demo at Inject | OFF | 既定 OFF（EspDemo 自体も既定 OFF）。ON にすると EspDemo スイッチ ON + Inject 時に保存設定で自動開始。通常は MCP `esp_demo` で明示的に開始する |
| Render mode | `canvas` | `canvas` / `layers` / `image` / `scene` |
| Entities | 50 | 5..150（MCP からは 1..200 まで指定可） |
| Target FPS | 60 | 15..120（MCP からは 5..120） |
| Show FPS / draw-ms readout | ON | オーバーレイ左上の統計表示 |

EspDemo は既定 OFF（Tweaks タブのスイッチ OFF、`autoStart` も OFF）です。MCP `esp_demo` で明示的に
開始するのが通常の使い方です。EspDemo スイッチを ON にして Inject するとコンストラクタが走りますが、
`autoStart` が ON のときだけ保存設定で自動開始します。実行中に設定を変えると `rl_pref_changed` 経由で
mode / entities / fps / stats がライブ反映されます（既存のコンパイル済み tweak のスイッチと同様、スイッチ自体の
反映は次回 Inject から）。

## ダミーデータと描画内容

- entity 数は 1..200（既定 50）。各 entity は画面上をゆっくりランダムウォーク（速度 22..115 pt/s + 揺らぎ）し、
  壁で反射、HP は 0.15..1.0 を往復。**動いていることが見た目で分かります**。
- 各 entity に描くもの（全モード共通）:
  - ボックス（枠線、6 色パレット）
  - スナップライン（画面下中央 → entity の下端中央）
  - 名前 + 距離テキスト（`E01 12m` など。距離は y 座標と揺らぎから算出）
  - HP バー（背景 + 残量、残量で緑/黄/赤）
- オーバーレイ左上に小さく **FPS・draw ms・entity 数** を表示（`stats:true` 時）。
  - `layers`: 専用 `UILabel` を 1 秒ごとに更新
  - `image`: アプリ側ビットマップに CoreText で描画
  - `canvas`: canvas 上に JS で描画（WebContent の rAF 実測 fps / draw ms / entity 数）

## 共通の仕組み

- **透過・タッチ貫通（全面貫通）**: windowLevel = `UIWindowLevelAlert + 5`、`backgroundColor = clear`、`opaque = NO`。
  オーバーレイ窓は SpringBoard の **`AXUIPassiveWindow`**（`_ignoresHitTest = YES`）を優先して使い、存在しない
  場合のみ `EspDemoWindow : UIWindow` にフォールバックします。フォールバック時は SpringBoard 側の実クラスに対して
  `-hitTest:withEvent:` / `-pointInside:withEvent:` を **戻り値 0 の SpringBoard 関数（`sched_yield`）へ
  `class_replaceMethod` で強制差し替え**するため、アプリ側のローカル override に依存せず全面で `nil`/`NO` を返します
  （`forcedHitTestNil`）。さらに `EspDemoWindow` / `EspDemoRootView` のローカル override も残し、
  ウィンドウの `userInteractionEnabled = NO`、**全サブビュー（UIView / UILabel / WKWebView とその内部ビュー、
  UIScrollView）を再帰的に `userInteractionEnabled = NO`**、WKWebView は `scrollView.scrollEnabled = NO` /
  `userInteractionEnabled = NO` / `panGestureRecognizer.enabled = NO` にします（`esp_reinforce_passthrough` を
  モード開始・entity 数変更時に実行）。CAShapeLayer / CALayer は UIView ではないためタッチを吸いません。
- **hitTest 検証（pump 経由）**: `esp_demo_status.window` とログ
  `[espdemo] passthrough verify: remoteClass=.. AXUIPassiveWindow=.. forcedHitTestNil=.. remoteHitTestNil=.. target=.. hitTestIMP=.. uiWindowIMP=.. ignoresHitTestIvar=..`
  で、SpringBoard 側の実クラス名・実 IMP・**plain proxy（ローカル override を通らない実リモート呼び出し）による
  `hitTest:withEvent:` の戻り値**を確認できます。
- **アプリ側ループ**: `rl_tweak_queue()` 上の `dispatch_source_t` タイマー（目標 fps = 5..120、既定 60）で
  毎フレーム entity を更新して各モードの描画を実行。1 秒ごとに統計を集計しログを出します。
- **ログ**（1 秒ごと、`[espdemo]` 行は既存の `[K]` 等と同じく fsync 対象外ですが通常の app ログに残ります）:
  ```
  [espdemo] mode=canvas fps=.. frame_ms=.. draw_ms=.. entities=50 loop_fps=.. js_fps=.. js_draw_ms=.. send_ms=..
  [espdemo] mode=layers fps=.. frame_ms=.. draw_ms=.. entities=50 primitives=.. layers=..
  [espdemo] mode=image  fps=.. frame_ms=.. draw_ms=.. entities=50 render_ms=.. encode_ms=.. xfer_ms=.. png_bytes=.. scale=..
  ```
  起動/停止/切替時は `[espdemo] start ...` / `[espdemo] stop` / `[espdemo] canvas: ...` / `[espdemo] mode switched: ...`。
- **`esp_demo_status` の主なフィールド**:
  `running`, `mode`, `requestedMode`, `entities`, `targetFps`, `stats`, `fps`, `frame_ms`, `draw_ms`, `loop_fps`,
  `render_ms`, `encode_ms`, `xfer_ms`, `send_ms`, `js_fps`, `js_draw_ms`, `js_n`, `png_bytes`, `image_scale`,
  `canvas_ready`, `canvas_error`, `fallback`, `lastError`, `frames`, `dropped_sends`, `send_ewma_ms`,
  `footprint_mb`, `footprint_limit_mb`, `sceneImplemented`（常に false）, `window`（id/class/remoteClass/
  isAXUIPassiveWindow/forcedHitTestNil/hitTestNil(実リモート検証)/hitTestRemoteNil/hitTestLocalNil/hitTestTarget/
  hitTestImpl/uiWindowHitTestImpl/ignoresHitTestIvar/level/hidden/userInteractionEnabled/
  rootUserInteractionEnabled/webviewUserInteractionEnabled/webviewScrollEnabled）, `modes`（available/implemented/note）。
- 統計の定義:
  - `fps` / `frame_ms`: 表示上の実測フレームレートと平均フレーム間隔（`frame_ms = 1000/fps`）。
    `canvas` では WebContent の rAF 実測 `js_fps`（title 経由）を優先し、未取得時はアプリ送信ループ fps。
  - `draw_ms`: そのモードの描画コスト。`layers` はアプリ側の layer 更新（pump 呼び出し含む）、
    `image` は `render_ms + encode_ms + xfer_ms`、`canvas` は WebContent の `js_draw_ms`（未取得時 `send_ms`）。
  - `loop_fps`: アプリ側タイマーの実測ティック fps（データ送信レート）。`canvas` では `loop_fps` と `js_fps` の
    両方を見てください（rAF は 120Hz 機種で 120fps を報告し得ますが、データ更新は `loop_fps`）。

## 各モードの実装と制約

### 1. `canvas`（本命: SpringBoard 上の透過 WKWebView + HTML `<canvas>`）

- SpringBoard に `WKWebView` を作成（`WKWebViewConfiguration` は `NSClassFromString` で取得）。
  SpringBoard に WebKit がロードされていない場合は pump 経由で
  `dlopen("/System/Library/Frameworks/WebKit.framework/WebKit", RTLD_LAZY)` を試み、それでも
  `WKWebView` が無ければ **`layers` に自動フォールバック**します（`fallback` / `canvas_error` に理由を記録しログ出力）。
- 透過設定: `opaque = NO`, `backgroundColor = clear`, `scrollView` も clear / `opaque = NO` / `scrollEnabled = NO` /
  `userInteractionEnabled = NO`、`userInteractionEnabled = NO`。ルートビューに `addSubview`。
- HTML は `loadHTMLString:baseURL:nil` で投入。HTML 内の `<canvas>` は `devicePixelRatio` に合わせてサイズ調整し、
  `requestAnimationFrame` ループで最新データを描画。**描画（boxes / snap / HP / text / stats）は WebContent 内の JS**。
- データ送信: アプリ側ループから 1 フレーム 1 回
  `evaluateJavaScript:@"__espDraw([{x,y,w,h,d,hp},...])" completionHandler:nil]`（エンティティ 50 個で約 2〜4 KB の JS）。
  WKWebView のロード直後は JS 定義前のため、**1.5 秒のウォームアップ後に送信開始**（`canvas_ready`）。
- 統計: JS が 0.5 秒ごとに `document.title = "fps=..;draw=..;n=.."` を更新し、アプリが 1 秒ごとに
  `webView.title` を 1 回読んでパース（ブロックのエクスポート不要）。
- フォールバック: **6 秒経っても title が一度も取れない**（WebContent がページを実行していない）場合は
  `layers` に自動フォールバックし、`canvas_error` / `fallback` に記録します。WebKit/WebContent が
  SpringBoard で動作しない場合でもデモ自体は見られます。
- 制約: SpringBoard で WebKit が動くかは実機未確認（dlopen が拒否される可能性）。WebContent のメモリ消費は
  アプリ側とは別。`evaluateJavaScript` の完了は待たない（非同期キュー詰まりは `send_ms` / `loop_fps` に現れる）。

### 2. `layers`（比較用ベースライン: SpringBoard 側に entity ごとの UIView / UILabel / CAShapeLayer）

- entity ごとに SpringBoard 側に **5 オブジェクト** をプール作成:
  - `UIView`（ボックス、枠線 `layer.borderWidth/borderColor`）
  - `CAShapeLayer`（スナップライン、`UIBezierPath` を毎フレーム `path` に設定）
  - `UILabel`（名前 + 距離、frame と text を更新）
  - `UIView` ×2（HP バー背景・残量、frame 更新 + 残量色の閾値変化時のみ背景色変更）
- 毎フレーム、RLTweak/Bridge のリモート呼び出しで個別更新します（entity あたり概ね 8〜10 回の pump 呼び出し）。
  50 entity で 1 フレーム約 400〜500 回のリモート呼び出しになります。**IPC コストのベースライン**が目的です。
- 統計表示は `UILabel` 1 個を 1 秒ごとに更新。
- 制約: pump 呼び出し回数に比例して重くなるため、60fps は期待できません（実測値は下記の表へ）。
  entity 数を 5..150 で変えて `fps` の傾きから 1 リモート呼び出しあたりのコストを見積もれます。

### メモリ・キュー安全策（全モード共通）

- `esp_tick` は毎フレーム `@autoreleasepool` で囲み、`image` モードのビットマップ/PNG や
  `canvas` の JS 文字列などの一時オブジェクトをフレームごとに解放します。
- `canvas`: フレーム送信の `evaluateJavaScript` 呼び出し時間を EWMA で監視し、フレーム間隔の 50% を
  超えたらそのフレームの送信を捨てます（`dropped_sends`、`send_ewma_ms`）。1 フレームの JS ペイロードは
  64 KiB 上限（超過フレームは送信せずドロップ）。WebKit に未完了キューを溜め込まないためのバックプレッシャーです。
- 1 秒ごとの統計更新時に `jinsb_phys_footprint_mb()`（`task_info` の `phys_footprint`）を確認し、
  **1024 MB を超えたら EspDemo を自動停止**してログに理由を出します（`footprint_mb` / `footprint_limit_mb`）。
- MCP サーバは同時接続を 16 本、`eval_js` の実行中スレッド（timeout で残ったものを含む）を 2 本に制限します。
- `hud_status` / `esp_demo_status` / `jinsb_status` の `esp_demo` から `dropped_sends`, `send_ewma_ms`,
  `footprint_mb`, `canvas_title_age_ms` を確認できます。

### 3. `image`（アプリ側 CoreGraphics ビットマップ → 1 レイヤーに 1 フレーム 1 回反映）

- アプリ側（tweak コードはアプリプロセスで動く）で `UIGraphicsBeginImageContextWithOptions(bounds, NO, scale)`
  + CoreGraphics（Box / 線 / HP バー） + CoreText（`CTLineDraw` でラベル・統計）で 1 枚の透過ビットマップを描画。
  `scale` は初期 1.0（画面ポイントと同じ解像度）。
- `UIImagePNGRepresentation`（アプリ側の実関数）で PNG 化し、Bridge の `rl_export(NSData)` で SpringBoard に
  コピー（Bridge の NSData 転送上限 `0x40000` = 256 KiB のため、安全域 `0x3E000` を超えたら
  `scale` を 0.75 → 0.5 に自動縮小して次フレーム再描画。縮小後はレイヤーがウィンドウ全体に引き伸ばします）。
- SpringBoard 側は **CALayer 1 枚**だけ。毎フレーム `UIImage imageWithData:` → `CGImage` → `CALayer.setContents:`
  を raw な `rl_m` で実行（約 4〜5 リモート呼び出し + PNG データのスクラッチコピー）。
- 統計: レンダリングしたビットマップの左上に焼き込み（`ESP image ..fps draw ..ms n=..`）。
- 制約・調査メモ:
  - Bridge の NSData コピーは共有スクラッチ経由で 256 KiB まで。フル解像度（例: 1206×2622 RGBA = 12.6 MB）を
    そのまま送ることはできません。ESP は透明領域が多く PNG 圧縮が効くため 1x（例: 402×874）で上限内に収まる
    見込みですが、実機で `png_bytes` を確認してください。超過時は自動縮小します。
  - フル解像度の代替として IOSurface 共有（`IOSurfaceCreate` + mach port を SpringBoard に渡して
    `IOSurfaceLookupFromMachPort`）が考えられますが、現行 Bridge にはプロセス間 mach port 受け渡しが無く、
    `IOSurfaceLookup(ID)` のクロスプロセス利用はサンドボックス制約が未確認のため採用していません（調査メモ）。
    同様に `CVPixelBuffer` / `CGImage` ポインタを直接渡すこともできません（SpringBoard 側のポインタは
    アプリの `rl_export` で変換できないため、image モードは data 転送 + raw `rl_m` で実装）。

### 4. `scene`（**未実装（調査のみ）** / NOT IMPLEMENTED）

**このモードは未実装です（何も描画しません）**。MilkyWay 型（別アプリ/自アプリのシーンを透過フローティング窓として
重ねる）方式の調査メモだけがあります。`esp_demo {"mode":"scene","enabled":true}` は
`{ok:false, error:"scene mode is NOT IMPLEMENTED (未実装・調査のみ): ...", message:"未実装（調査のみ）: ...",
investigation:true, unimplemented:true, implemented:false, status:"unimplemented", sceneImplemented:false}`
を返し、ログにも `[espdemo] scene mode requested (not implemented / investigation-only): ...` を出します。
`esp_demo_status.modes` の scene も `available:false, implemented:false, note:"未実装（調査のみ）..."` です。

- MilkyWay の実装（`tweak_sources/MilkyWay/`）: `MWPassthroughWindow`（SpringBoard 側の透過 UIWindow）+
  `MWPassthroughWindow.contentHolder` に scene をホスト。`MWSceneHelper` が
  `FBSceneManager` / `_sceneManager` から対象アプリの `FBScene` を取得し、`createLayerHostView:` で
  `UIView` に scene のレイヤーをホスト、`setSceneForeground:` / `wakeUpScene:` / `sleepScene:` と
  keep-alive タイマー、`MWBackgrounderManager` が backgrounder assertion を管理。
- EspDemo の scene モードにする場合の設計案:
  1. 透過背景の専用 ESP シーン（テストアプリ or jinsb 自身の別シーン）を用意し、その scene 内で canvas/layers と
     同じ ESP を描画（scene 側は自プロセスの UI で完結できる）。
  2. MilkyWay の `MWPassthroughWindow` / `MWSceneHelper` 相当で、その scene を SpringBoard の透過ホストビューに
     埋め込む（scene の背景を透明にし、ホストビューの `hitTest` を透過にする必要がある）。
  3. データは loopback（アプリ内 WS / 共有メモリ）で ESP シーンへ pushし、fps/draw_ms は ESP シーン側で計測。
  4. FPS は scene 側の `CADisplayLink` と SpringBoard ホスト側の合成負荷で計測。タッチ貫通はホストビューと
     シーン側ウィンドウの両方で passive 設定が必要。
- 難所: 透過 scene の背景合成（SpringBoard が scene の背景を黒で埋める可能性）、scene のライフサイクル
  （バックグラウンド/サスペンド）/ assertion、メモリ消費（別プロセス + SpringBoard ホスト）、MilkyWay の
  既存ロジックとの競合。既存 MilkyWay を壊さないよう、まずは調査・別 tweak として実装するのが安全です。
- scene 実装を始める場合に必要な追加 API / 資産:
  1. 透過背景の scene をホストできる SpringBoard 側ホスト（`AXUIPassiveWindow` または `MWSceneHelper` 相当。
     `FBSceneManager` / `_sceneManager` から対象 scene を取得し `createLayerHostView:` でホスト）。
  2. 透過 scene を提供するプロセス（テストアプリまたは jinsb の別 scene）と、その scene へ ESP データを送る
     loopback 経路（`MCP` の loopback WS は現状 app に閉じているため、scene 側クライアントに届ける経路の追加が必要）。
  3. scene 側の背景透過設定と hitTest 無効化（`_ignoresHitTest` / `userInteractionEnabled=NO`）、
     `CADisplayLink` による scene 側 FPS 計測、backgrounder assertion（MilkyWay の `MWBackgrounderManager` 相当）。
  4. 既存 MilkyWay との競合を避けるための tweak 分離（scene ホストを MilkyWay と共有する場合は排他/参照カウント）。
  現状の jinsb には 1 のホスト API 呼び出し口と 2 の loopback 経路が無いため、scene 実装には追加の
  ホスト側 API 調査・実装が必要です（タッチ貫通修正ビルドのスコープ外）。

## 実機計測結果（オーナー記入用）

**現時点（この作業環境）ではすべて未計測です。** 以下の手順で取得し、表に記入してください。

### 手順

1. Release `mcp-overlay-latest` の IPA を arm64e/x1 保持の署名ツールで直接インストール（LiveContainer 不可）。
2. jinsb を起動 → Log タブで MCP URL/token を確認 → **Inject**（または MCP `run_action {"action":"inject"}`）。
3. PC から `esp_demo` を実行（例: `python tools/mcp_smoke.py <url> <token> --full --esp`、
   または任意の MCP クライアントで下記）。
   - canvas: `{"name":"esp_demo","arguments":{"enabled":true,"mode":"canvas","entities":50,"fps":60}}`
   - layers: `{"enabled":true,"mode":"layers","entities":50,"fps":60}`
   - image: `{"enabled":true,"mode":"image","entities":50,"fps":60}`
   - 各モードで 10 秒ほど動かし、`get_logs {"tail":40}` の `[espdemo] mode=...` 行と
     `esp_demo_status` の現在値を記録。
   - entity 数を 30 / 50 / 100 に変えて同様に記録（`esp_demo {"entities":30}` など）。
4. 終了は `esp_demo {"enabled":false}`（または jinsb を閉じる前）。KRW セッションは別（`stop_exploit` / Stop KRW）。

### 計測表（実機で記入）

| mode | entities | target fps | fps 実測 | frame_ms | draw_ms（内訳） | 備考（fallback / canvas_error / png_bytes など） |
|---|---|---|---|---|---|---|
| canvas | 30 | 60 | 未計測 | 未計測 | 未計測 | |
| canvas | 50 | 60 | 未計測 | 未計測 | 未計測 | |
| canvas | 100 | 60 | 未計測 | 未計測 | 未計測 | |
| layers | 30 | 60 | 未計測 | 未計測 | 未計測（pump 呼び出し ~270/フレーム） | |
| layers | 50 | 60 | 未計測 | 未計測 | 未計測（pump 呼び出し ~450/フレーム） | |
| layers | 100 | 60 | 未計測 | 未計測 | 未計測（pump 呼び出し ~900/フレーム） | |
| image | 30 | 60 | 未計測 | 未計測 | 未計測（render/encode/xfer 内訳） | |
| image | 50 | 60 | 未計測 | 未計測 | 未計測（render/encode/xfer 内訳） | |
| image | 100 | 60 | 未計測 | 未計測 | 未計測（render/encode/xfer 内訳） | |
| scene | - | - | 未実装（調査のみ） | - | - | |

### ボトルネックの見方（未計測時点の分析）

- **layers**: 1 entity あたり 8〜10 回の SpringBoard pump リモート呼び出し。呼び出し回数 × entity 数で
  線形に悪化する見込み。`draw_ms` のほぼ全量が pump 待ちになり、SpringBoard メインスレッドも
  その間占有されるため、60fps 維持は難しいと予想。entity 数を変えたときの `fps` の傾きで
  1 呼び出しあたりのコスト（概算）を確認できます。
- **image**: アプリ側の (a) CoreGraphics/CoreText 描画、（b) PNG エンコード、（c) 256 KiB 以下の
  スクラッチコピー + `CFDataCreate`、（d) SpringBoard 側 `UIImage imageWithData:` + `CGImage` + `setContents` が
  内訳。`render_ms` / `encode_ms` / `xfer_ms` がそのまま見えるので、どの段が支配的か判断できます。
  PNG エンコードが重い場合は `scale` を下げる（ビットマップ縮小）か、raw RGBA の小さいビットマップに
  切り替える余地があります。60fps の壁は主に PNG エンコードとコピー量。
- **canvas**: アプリ側の送信は 1 フレーム 1 回の `evaluateJavaScript`（非同期）なので軽い見込み。
  実描画は WebContent の rAF ループで、`js_draw_ms` が描画コスト。ボトルネック候補は
  (a) SpringBoard での WebKit/dlopen が使えるか、(b) WebContent プロセスの起動時間（1.5 秒待ち /
  6 秒フォールバック）、(c) `evaluateJavaScript` のキュー詰まり（`send_ms` 増加 / `loop_fps` 低下）、
  (d) 120Hz 機種での rAF fps とデータ送信レートの差。`js_fps` と `loop_fps` を両方記録してください。
- 全モード共通: `fps` は GCD タイマー（`rl_tweak_queue`）駆動のため、タイマー精度・他 tweak の処理・
  SpringBoard の負荷の影響を受けます。

## タッチ貫通の確認方法（実機）

1. `esp_demo` を `canvas` / `layers` / `image` のいずれかで起動し、ボックス等がアニメーション表示されることを確認。
2. `esp_demo_status` の `window` を確認:
   - `isAXUIPassiveWindow` が `true`（`remoteClass: AXUIPassiveWindow`）または `forcedHitTestNil` が `true`
   - `hitTestNil` / `hitTestRemoteNil` が `true`（plain proxy による実リモート `hitTest` の戻り値。ローカル
     override の結果ではない）、`hitTestTarget` が `nil`
   - `userInteractionEnabled`, `rootUserInteractionEnabled`, `webviewUserInteractionEnabled`,
     `webviewScrollEnabled` がすべて `false`（該当モードのみ。`hidden` は `false`）
   - ログに `[espdemo] passthrough verify: ... remoteHitTestNil=1 target=nil ...` が出る
   （`hud_status.esp_demo` でも同じ）。
3. そのまま下のアプリを操作する:
   - ホーム画面: アイコンのタップ/長押し、ページスワイプ、Dock の操作が通常どおり効く
   - 任意のアプリ（設定のスクロール、スクロールビューのドラッグ、ボタンのタップ、キーボード入力）が効く
   - ゲームではタップ/スワイプ/スクロールが効き、ボックスは追従して動き続ける
4. `screenshot` または `GET /screenshot.png` で、下のアプリの上に ESP が重なって見えることを目視確認。
   （HUD の座標はポイント、`screenshot` の width/height はピクセルです。`scale = screenshot.width / window.frame 幅`。）
5. もしタッチが奪われる場合は、`esp_demo_status.window` の上記フィールドと
   `[espdemo] passthrough verify:` ログを含む `jinsb_log.txt` を報告してください。

## 既存 tweak・UI への影響

- 既存 tweak（MilkyWay / NetHUD / 2nd / Atria / Dock5 / DuoMirror / Cylinder / アプリ内 tweak）のソース・
  生成アセンブリは変更していません。
- UI は Log タブの MCP ヘッダ（前タスクで追加）以外は変更せず、Tweaks タブに EspDemo の項目が 1 つ増えます。
- EspDemo は独自の透過 `UIWindow` を使うため、MCP の `overlay_show` / `hud_*`（OverlayHUD）とは独立して
  同時に動かせます（両方ともタッチ貫通・最前面）。`hud_status` / `jinsb_status` から EspDemo の状態を参照できます。

## 制約・未検証

- 実機（iPhone18,3 / iOS 27.2.1 24B156）での **FPS / draw_ms / WebKit の SpringBoard ロード** は未確認。
  初回のタッチ貫通テストで canvas/image は全面吸収、layers は描画部分のみ吸収と判明したため、上記の
  AXUIPassiveWindow / 強制リモート hitTest nil / 再帰的 userInteractionEnabled=NO に修正済み（修正後の実機再確認待ち）。
- `canvas` の WebKit が SpringBoard で使えない場合は `layers` にフォールバックします（`fallback` / `canvas_error` を確認）。
- `image` は Bridge の NSData 256 KiB 上限に合わせて 1x ビットマップ + 自動縮小を行います。フル解像度が必要な場合は
  IOSurface / 共有メモリの別実装が必要（調査メモ参照）。
- `scene` は **未実装（調査のみ）** です。`esp_demo mode=scene` は `unimplemented:true` を返し、描画しません。
- `layers` はベースライン計測用で、60fps を目指すものではありません。
- ビルドは `macos-26-intel`（Xcode 26.6 / iOS 26.5 SDK）と `xcode-27`（Xcode 27.3 / iOS 27.3 SDK）で確認済み
  （CI）。`macos-26` / `macos-15-intel` はランナー取得待ちで未確認です。

## クレジット / ライセンス

EspDemo は jinsb の GPL-3.0 に従う新規コードです。MilkyWay の passthrough window / scene hosting の
調査は `tweak_sources/MilkyWay/`（既存のライセンス・クレジットを維持）を参照しています。
