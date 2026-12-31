# jinsb feasibility: フローティング窓 + 透過 / タッチ貫通（iPhone18,3 / iOS 27.2.1 24B156）

このブランチ (`feasibility`) は、非 JB の iPhone 18（iPhone18,3 / iOS 27.2.1 24B156）へ **直接インストール** して
検証するためのビルドとテスト手段を追加したものです。対象は次の 4 点です。

1. jinsb がこの端末で bootstrap できるか（`inj_discover` の自動 offset 検出、panic なく起動、既存 tweak が動くか）
2. フローティング窓（MilkyWay 型）: 別アプリのシーンを現在のアプリの上に小窓表示できるか
3. 全画面透過 + タッチ貫通: 全画面透明オーバーレイの下のアプリにタッチが通るか
4. 再現手順・ログ・制約の記録

> **実機検証の状態**: このブランチでは **まだ実機で実行していません**（CI ビルドとテスト用ハーネスの追加まで）。
> 以下の「実機確認チェックリスト」をオーナーが実行し、結果をこのファイルまたは別のレポートに記録してください。
> bootstrap の成否・offset 値・フローティング窓/透過の実機結果は、ここでは断定していません。

## 1. 成果物

| 項目 | 値 |
|---|---|
| fork | https://github.com/shafuneko/jinsb |
| ブランチ | `feasibility`（`main` = upstream 2.0 `83559cc1` から分岐） |
| ベースコミット | `83559cc1d66def7ddd465d0cb57798d9bd9bd337` |
| CI | `.github/workflows/feasibility.yml`（runner `xcode-27`、Xcode 27.3 RC、Theos で tweak を再生成） |
| Release | https://github.com/shafuneko/jinsb/releases/tag/jinsb-feasibility-latest |
| IPA | `jinsb-feasibility-unsigned.ipa`（**unsigned**、署名はオーナー側で行う） |
| Bundle ID | `com.shafuneko.jinsb.feasibility`（既存 jinsb と併存できるよう分けています。変える場合は workflow の `PRODUCT_BUNDLE_IDENTIFIER`） |
| アーキテクチャ | 実行ファイルは fat: `arm64e`（cpusubtype 2）+ `arm64e.x1`（cpusubtype 12） |
| IPA SHA-256 | `<!--IPA_SHA256-->` |
| ビルドコミット | `<!--BUILD_COMMIT-->` |

Release の添付: `jinsb-feasibility-unsigned.ipa`、`jinsb-feasibility-unsigned.ipa.sha256`、
`generated-tweaks.tar.gz`（CI が再生成した `jinsb/Tweaks/Feasibility` と `MilkyWay_Tweak.s`）。

### arm64e / arm64e.x1 について（重要）

`iPhone18,3` はシステムバイナリが `arm64e.x1`（cpusubtype 12）の機種です（`tools/make_fat.sh` のコメント:
iPhone Duo, iPhone 18）。`make_fat.sh` と同じく、ビルドした `arm64e` 実行ファイルから
`arm64e.x1` スライス（Mach-O cpusubtype だけ 12 に変更）を作り、`lipo -create` で 1 本にまとめています。
CI では `lipo -archs` と fat ヘッダの cpusubtype を検査して 2 と 12 の両方があることを確認しています。

- **LiveContainer は使わないでください**（arm64 化するため x1 スライスが失われます）。
- 署名ツールは **arm64e / arm64e.x1 を保持するもの**を使ってください。スライスが落ちた場合、Inject 時に
  `slice_ok()` が止め、ログに
  `[INJ] FAILED: this copy of jinsb lacks the arm64e.x1 part this iPhone needs: your signing tool removed it, use another one`
  を出します（`/status` の `bootstrap.last_failure` にも入ります）。SpringBoard に書き込む前の停止なので安全です。

## 2. ビルド

### CI（このブランチの標準）

`feasibility` ブランチへ push すると `.github/workflows/feasibility.yml` が動きます（`workflow_dispatch` も可）。

1. Xcode 27.3 RC を選択（無ければデフォルトの Xcode 27）。iOS 27.3 SDK。
2. Theos を `$HOME/theos` へ clone（`logos.pl` 用）。
3. tweak ソースから arm64e アセンブリを再生成:
   ```
   python3 tools/make_source.py source --inline jinsb/default_source.json
   tools/add_tweak.sh tweak_sources/Feasibility Feasibility
   TWEAK_EXPORT=mw_createWindowForApp tools/add_tweak.sh tweak_sources/MilkyWay MilkyWay
   ```
   （`MilkyWay/Tweak.x` の `mw_openInWindow` は非 static にしたので `.globl` が付き、Feasibility tweak から呼べます。
   既存の `mw_createWindowForApp` は static のままなので `TWEAK_EXPORT` で export しています。）
4. `xcodebuild -project jinsb.xcodeproj -scheme jinsb -configuration Release -sdk iphoneos ... ARCHS=arm64e ONLY_ACTIVE_ARCH=NO CODE_SIGNING_ALLOWED=NO ...`
5. `tools/make_unsigned_ipa.sh` が `arm64e.x1` スライスを合成して `Payload/` を zip、SHA-256 を出力。
6. GitHub Release `jinsb-feasibility-latest` を更新（`--clobber`）し、workflow artifact も保存。

### ローカルビルド（参考）

macOS + Xcode 27.3（iOS 27.3 SDK）+ Theos が必要です。このリポジトリには生成済みの `.s` もコミットしてあります。

```
python3 tools/make_source.py source --inline jinsb/default_source.json
tools/add_tweak.sh tweak_sources/Feasibility Feasibility
TWEAK_EXPORT=mw_createWindowForApp tools/add_tweak.sh tweak_sources/MilkyWay MilkyWay
xcodebuild -project jinsb.xcodeproj -scheme jinsb -configuration Release -sdk iphoneos -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" DEVELOPMENT_TEAM="" \
  PRODUCT_BUNDLE_IDENTIFIER=com.shafuneko.jinsb.feasibility ARCHS=arm64e ONLY_ACTIVE_ARCH=NO build
tools/make_unsigned_ipa.sh build/Build/Products/Release-iphoneos/jinsb.app out jinsb-feasibility-unsigned.ipa
```

自分で署名して開発する場合は upstream の `TEAM=<team id> BID=<bundle id> ./build.sh` と
`tools/make_fat.sh build/Build/Products/Debug-iphoneos/jinsb.app out` もそのまま使えます。

## 3. 署名・インストール

1. Release の `jinsb-feasibility-unsigned.ipa` を取得し `shasum -a 256`（または `sha256sum`）が
   `.sha256` と一致することを確認する（上記の SHA-256 参照）。
2. 好みの署名ツールで **直接インストール用に署名**する。arm64e（subtype 2）と `arm64e.x1`（subtype 12）の
   両スライスが残っていることを確認する。LiveContainer は不可。
3. 端末へ直接インストールする（Bundle ID は `com.shafuneko.jinsb.feasibility`）。
4. アプリを開くと iOS の **Local Network** 許可ダイアログが出るので「許可」する
   （拒否すると PC から HTTP に接続できません。設定 > プライバシーとセキュリティ > ローカルネットワーク で後から変更可）。
5. **Inject は 1 回の起動につき 1 回だけ**。2 回目はアラートで止まりますが、押さないでください
   （SpringBoard のメインスレッドを二重に借りて固まる危険があります）。
6. Inject 後は jinsb を終了しないでください（バックグラウンドでは `rl_keepalive()` の RunningBoard assertion で
   生かされます。jinsb を閉じる / respring すると tweak と HTTP サーバが消えます）。

## 4. LAN HTTP サーバ（`jinsb/HTTP.m`）

アプリ起動時に自動で開始します（`AppDelegate.m` の `http_start_if_needed()`）。

- 待ち受け: `0.0.0.0:8765`。使用中なら 8766〜8774 を順に試し、実際のポートをログに出す。
- 起動引数: `nohttp` または `http=off` で無効化、`httpport=NNNN` でポート変更（1024〜65535）。
- 認証: 起動ごとにランダムな 16 バイト（32 hex 桁）の Bearer トークン。
  `Authorization: Bearer <token>` を全リクエストに付ける（`X-Feas-Token: <token>` または `?token=<token>` も可）。
- **URL とトークンの確認方法**: Log タブ上部の枠に
  `HTTP  http://<端末IP>:8765\nToken <32桁>  (Authorization: Bearer <token>)` と表示されます。
  アプリログにも `[http] listening on http://<端末IP>:8765 (0.0.0.0:8765) | Authorization: Bearer <token>` が出ます
  （`GET /logs` でも取得可能。ただし認証が必要なので最初は画面の表示を見る）。
- 注意: 平文 HTTP です。信頼できる LAN でのみ使い、テスト後はアプリを終了するか `nohttp` で起動してください。

ヘルパー: `tools/feas_client.py`（Python 3 標準ライブラリのみ）。

```
export URL=http://<端末IP>:8765
export TOKEN=<Log タブのトークン>
python3 tools/feas_client.py --url $URL --token $TOKEN ping
python3 tools/feas_client.py --url $URL --token $TOKEN status
python3 tools/feas_client.py --url $URL --token $TOKEN test-basic
```

### エンドポイント

すべて認証必須。JSON は UTF-8。`curl` の例:

```
curl -sS -H "Authorization: Bearer $TOKEN" $URL/ping
curl -sS -H "Authorization: Bearer $TOKEN" $URL/status
curl -sS -H "Authorization: Bearer $TOKEN" "$URL/logs?tail=200"
curl -sS -H "Authorization: Bearer $TOKEN" "$URL/logs?tail=100&format=json"
curl -sS -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
  -d '{"action":"feas_square","on":true}' $URL/action
```

#### `GET /ping`

疎通確認。`{"ok":true,"pong":true,"app":"jinsb","version":"2.0 (1)","time":...}`。

#### `GET /status`

アプリ・bootstrap・ブリッジ・tweak・Feasibility の状態を 1 つの JSON で返す。主なキー:

- `app`: `bundle`, `version`, `pid`, `device`（`hw.machine`）, `system`, `http_urls`, `http_port`, `requests`
- `bootstrap`: `inj_status()`（`jinsb/Inject.m`）の結果
  - `ready`（SpringBoard へのコールチャネル確立 = `g_inj_ready`）, `local`, `armed`, `sbpid`,
    `kernel_writes`, `kernel_read_errors`, `elapsed_s`
  - `offsets_found`: `inj_discover()` で offset を同定できたか
  - `offsets`: `o_task_proc`, `i_th_tro`, `i_th_mutex`, `i_th_ctid`, `i_th_excinfo`, `i_th_jop`,
    `i_task_threads`, `i_task_space`, `i_space_table`, `i_port_receiver`, `i_th_options`, `i_th_kstack`,
    `i_tro_actions`, `i_proc_name`（16 進文字列）
  - `last_failure`: 最後に失敗した `CHECK(...)` の文言（無ければ `null`）。ログの `[INJ] FAILED: ...` と同じ
- `bridge`: `ready`（`g_rl_ready` = `rl_start()` 完了）, `keepalive`, `?hooks=1` のときだけ `hooks`（`rl_hook_stats()`）
- `tweaks`: コンパイル済み tweak ごとの `{name, on}`（`on` は次回 Inject 用スイッチ）
- `feasibility`: Feasibility tweak の `feas_status()`（`bridge.ready` のとき）
  - `overlay`, `window`（`window_id` = SpringBoard 内オブジェクトアドレス、`frame`, `bounds`, `level`, `hidden`, `alpha`）,
    `square`（`frame`, `hidden`, `taps`, `drags`）, `hud`（`engine`, `frame`, `user_interaction_enabled`）,
    `wkwebview_loaded_in_springboard`, `last_float_bundle`, `last_float_status`, `last_error`,
    `milkyway_tweak_on`, `feasibility_tweak_on`
- `last_action`: 最後に受け付けた `/action`

#### `GET /logs?tail=N`

アプリ内ログの末尾 N 行（既定 200、1〜50000）。既定は `text/plain`（1 行 1 エントリ）。
`&format=json` で `{"ok":true,"total_lines":...,"tail":N,"lines":[...]}`。
`&all=1`（または `&source=file`）で `Documents/jinsb_log.txt`（過去の起動も含む）から読む。
`[http]`, `[feas]`, `[INJ]`, `[TWEAK]`, `[MilkyWayReborn]`, `[WATCH]` などの行がそのまま入る。

#### `POST /action`

JSON オブジェクト。`action` 必須。`{"ok":true/false, "action":..., "result":{...}}` を返す。

| action | 追加パラメータ | 動作 |
|---|---|---|
| `ping` | なし | `{"ok":true,"pong":true}` |
| `log` | `message` | `[http] note: <message>` をログへ |
| `toggle_tweak` | `name`, `on`（省略時は反転） | スイッチ `tweak.<name>` を保存。`Feasibility` なら `feas_set_enabled(on)` を今すぐ適用（それ以外は次回 Inject から） |
| `open_float` | `bundle` | MilkyWay で別アプリをフローティング窓で開く（非同期。進捗は `/logs` と `/status`） |
| `feas_square` | `on`（既定 true） | ドラッグ/タップ可能な四角いビューを表示/非表示 |
| `feas_hud` | `on`（既定 true）, `engine` = `auto`（既定）/ `webview` / `shapes` | 全画面透過 HUD を表示/非表示 |
| `feas_probe` | なし | ウィンドウ情報、hitTest 結果、MWWindowView、SpringBoard のウィンドウ一覧を `[feas]` ログと返り値に出す |
| `feas_status` | なし | `feas_status()` を返す |
| `feas_reset` | なし | 四角・HUD・オーバーレイウィンドウを撤去 |

`feas_*` は `bridge.ready` が必要です（先に Inject）。`open_float` は MilkyWay tweak が ON である必要があります
（既定で ON）。`toggle_tweak` で他の tweak を切り替えても、既に Inject 済みの実行ではコンストラクタは再実行されません
（次回起動 + Inject から）。

## 5. テスト tweak `Feasibility`（`tweak_sources/Feasibility/Tweak.x`）

`tools/add_tweak.sh tweak_sources/Feasibility Feasibility` で生成した `jinsb/Tweaks/Feasibility/Feasibility_Tweak.s` を
アプリにリンクしています。Tweaks タブに `Feasibility` が現れます（既定 OFF）。

- **スイッチで有効化**: Tweaks タブで `Feasibility` を ON。設定:
  - `Start square + HUD at Inject`（`autoStart`、既定 OFF）: 次の Inject のコンストラクタで四角 + HUD を出す
  - `HUD engine`（`hudEngine`、既定 `Auto`）: `Auto` / `WKWebView` / `Shapes`
- **HTTP で有効化**: Inject 済みなら、スイッチが OFF でも `POST /action` の `feas_*` が直接 export 関数を呼びます
  （コンストラクタは不要）。`{"action":"toggle_tweak","name":"Feasibility","on":true}` はスイッチ保存 +
  `feas_set_enabled(YES)` を即時実行します。

### 実装の要点

- `FeasOverlayWindow : UIWindow`（`windowLevel = UIWindowLevelAlert + 5`、背景透明）。
  `-hitTest:withEvent:` は **四角 (`FeasSquareView`) の矩形内だけ** 四角を返し、それ以外は `nil` を返します。
  UIKit はトップウィンドウが `nil` を返したタッチを下のウィンドウ（現在のアプリ、MilkyWay の窓）へ渡します
  （`MWPassthroughWindow` と同じ仕組み）。
- `FeasSquareView : UIView`: 84×84 のオレンジ色の四角。`UIPanGestureRecognizer` でドラッグ、
  `UITapGestureRecognizer` でタップ。タップ/ドラッグ開始・終了を `[feas] square ...` にログ。
- `FeasHudView : UIView`: 画面全体、透明、`userInteractionEnabled = NO`、`-hitTest:` も `nil`。
  - `shapes`: 8 個の円ビュー（`layer.cornerRadius`、`UIView animateWithDuration:...Repeat|Autoreverse`）を全画面に配置。
  - `wkwebview`: `WKWebViewConfiguration` + `WKWebView` を SpringBoard 側で生成。透明背景、スクロール/操作無効、
    HTML の `<canvas>` に 10 個の円を `requestAnimationFrame` で描画。1.5 秒後と 3.5 秒後に
    `evaluateJavaScript:` で `window.__feasReady` / canvas の有無を確認して `[feas] hud wkwebview js check ...` に出す。
  - `auto`: SpringBoard に既に `WKWebView` クラスがロードされている時だけ WKWebView、無ければ `shapes`。
  - `webview`（明示時）: ロードされていなければ SpringBoard 内で
    `dlopen("/System/Library/Frameworks/WebKit.framework/WebKit")` を試みる（`SpringBoard.framework` は dlopen しません）。
    失敗すれば `shapes` にフォールバックし、`note` に理由を出す。
- `feas_open_float(bundle)`: MilkyWay の `mw_openInWindow(bundle)`（`tweak_sources/MilkyWay/Tweak.x`、非 static 化）を呼ぶ。
  `mw_openInWindow` はアプリが起動していなければ `launchApplicationWithIdentifier:suspended:YES` で起動し、
  `MWSceneHelper getFBScene:` を 0.3 秒 × 20 回まで待ち、`mw_createWindowForApp` で `MWWindowView` を作る。
  Feasibility 側は 1.5 秒 / 4 秒 / 7 秒後に `rl_find_views("MWWindowView")` を数えて
  `[feas] float check (1.5s|4s|7s) bundle=...: MWWindowView count=... {frame} hidden=... inWindow=...` を出す。
- `feas_probe()`: オーバーレイの `window_id` / `frame` / `level` / `hidden` / `alpha`、四角中心・画面中心・
  左上/右上/右下の `hitTest:` 結果（`passthrough` と `square_hit`）、HUD の `hitTest:`、`MWWindowView` 一覧、
  SpringBoard のウィンドウ一覧（最大 16）を `[feas] probe ...` にログし、同じ内容を辞書で返す。

### 実機でのテスト手順（オーナー向け）

前提: 端末と PC を同じ Wi-Fi に接続。jinsb の Log タブで HTTP URL/token を確認済み。`URL`, `TOKEN` を環境変数に。

#### 準備: bootstrap 確認（最優先）

1. jinsb を起動（まだ Inject しない）。Log タブに HTTP の URL と Token が出ることを確認。
2. PC から `python3 tools/feas_client.py --url $URL --token $TOKEN status`。
   `bridge.ready=false`, `bootstrap.ready=false`, `offsets_found=false` を確認。
3. Log タブで **Inject** を 1 回だけタップ。
   - 端末が再起動（panic）しないこと。
   - ログに `[INJ] this app runs as arm64e subtype 2, the system as 2`（値は端末による）、
     `[INJ] offsets found on the device: t_tro 0x... mutex 0x... ctid 0x... exc_info 0x... jop_pid 0x...`、
     最後に `=== ready ===` が出ること。
   - 既存 tweak（既定 ON の NetHUD / 2nd / MilkyWay）が動くこと（ステータスバーの速度表示、時計下の日付など）。
4. `GET /status` で `bridge.ready=true`, `bootstrap.ready=true`, `offsets_found=true` と `bootstrap.offsets` を確認し、
   **端末の offset 値をこのファイルの記録欄に貼る**。
   bootstrap が失敗した場合は `bootstrap.last_failure` と `/logs?all=1` を保存する
   （`inj_discover` の失敗理由、`[INJ] FAILED:`、`[K]` 行が残る）。

#### テスト A: フローティングの四角（自前 UI）

```
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"feas_square","on":true}'
python3 tools/feas_client.py --url $URL --token $TOKEN logs 60
```

期待ログ:

- `[feas] overlay window created: window_id=0x... frame={{0.0,0.0},{...}} level=2005 hidden=0 scene=...`
- `[feas] overlay window after 0.5s: ...`
- `[feas] square on: frame={{32.0,...},{84.0,84.0}} window_id=0x... (tap or drag me)`
- 四角をタップ → `[feas] square tapped #1 frame=...`、ドラッグ → `[feas] square drag begin #1` / `drag end #1 frame=...`

確認: ホーム画面や別アプリの上にオレンジの四角が見え、ドラッグで動き、タップで `FEAS` の下の数字が増える。

#### テスト B: 透過 HUD（shapes、フォールバック）

```
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"feas_hud","on":true,"engine":"shapes"}'
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"feas_probe"}'
```

期待ログ:

- `[feas] hud shapes: 8 CAShapeLayer-style circle views frame=... (userInteractionEnabled=NO)`
- `[feas] hud on: actual=shapes requested=shapes ...`
- `[feas] probe window: ...`
- `[feas] probe hitTest square-center (...): FeasSquareView passthrough=0 square=1`
- `[feas] probe hitTest screen-center (...): nil passthrough=1 square=0`
- `[feas] probe hitTest top-left+6 (...): nil passthrough=1 square=0`
- `[feas] probe hud: engine=shapes ... hitTest(center)=nil userInteractionEnabled=0`

#### テスト C: 透過 HUD（WKWebView、canvas 円）

まず `/status` の `feasibility.wkwebview_loaded_in_springboard` を確認。その後:

```
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"feas_hud","on":true,"engine":"webview"}'
python3 tools/feas_client.py --url $URL --token $TOKEN logs 80
```

- 成功時: `[feas] hud: ... dlopen(WebKit)=0x... WKWebView now present`（ロード済みなら無し）、
  `[feas] hud wkwebview: created ...`、`[feas] hud on: actual=wkwebview requested=webview ...`、
  `[feas] hud wkwebview js check 1.5s: result=ready canvas=1 title=feas-hud`、`[feas] probe hud: engine=wkwebview ...`
- 失敗/未対応時: `[feas] hud on: actual=shapes requested=webview ... note=...`（ログに理由）。
  `auto` は dlopen を試みず、SpringBoard に WKWebView が既に無ければ shapes を使います。

注意: SpringBoard に WebKit を dlopen するのは実験的です（`SpringBoard.framework` の dlopen ではありません）。
もし SpringBoard が不安定になる場合は `engine:"shapes"` または `auto` を使ってください。

#### テスト D: 全画面透過 + タッチ貫通（手動）

1. 四角 + HUD を出した状態で、ホーム画面または適当なアプリ（設定・メモ・計算機など）を開く
   （jinsb はバックグラウンドで keep-alive されます）。
2. HUD の円がアプリの上に重なって見えること。
3. 四角の外（HUD の円の上を含む）をタップ/スクロール → **下のアプリが反応する**こと。
4. 四角をタップ/ドラッグ → `[feas] square tapped/drag ...` が出て四角が動くこと。
5. `feas_probe` の hitTest が `square-center` 以外 `nil` (`passthrough=1`) であること。
6. 案 B（自アプリのシーン窓を全画面透明で重ねる方式）はこのテストでは実装していません。jinsb のアプリ自身の
   ウィンドウは SpringBoard の上に別プロセスとして出るため、SpringBoard 側の透過ウィンドウ + hitTest が本命です。
   （`MWPassthroughWindow` が使う仕組みと同じで、`hitTest` が `nil` を返すウィンドウは下へタッチを貫通させます。）

#### テスト E: MilkyWay で別アプリをフローティング窓表示

MilkyWay tweak が ON（既定 ON）であること。アプリは起動していなくても `mw_openInWindow` が suspended 起動します。

```
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"open_float","bundle":"com.apple.mobilesafari"}'
python3 tools/feas_client.py --url $URL --token $TOKEN logs 120
```

（`bundle` は端末にインストール済みのアプリに置き換える。例: 設定 `com.apple.Preferences`、計算機 `com.apple.calculator`、
メモ `com.apple.mobilenotes`、Safari `com.apple.mobilesafari`。）

期待ログ:

- `[feas] open_float: bundle=... -> MilkyWay mw_openInWindow`
- MilkyWay 側の `[MilkyWayReborn] ...`（scene lookup, window created 等）
- `[feas] float check (1.5s|4s|7s) bundle=...: MWWindowView count=1 {x,y,w,h} hidden=0 inWindow=1`
- `/status` の `feasibility.last_float_status` が `MWWindowView count=1` などになる
- 四角 + HUD を出したままでも、フローティング窓の上で HUD が透け、窓内のタップがアプリに届くこと
  （四角の矩形だけは四角が優先）。

既存のテスト aid（`ViewController.m`、起動引数）もそのまま使えます:
`mwtest=<bundle>`（25 秒待ってから `mw_createWindowForApp` を直接呼ぶ。アプリが起動済みであること）、
`mwpress`（アプリスイッチャーのカードへ長押しアクションをシミュレート）、`mwbuttons`、`mwclose`、`watch`。

#### テスト F: 片付け

```
python3 tools/feas_client.py --url $URL --token $TOKEN action '{"action":"feas_reset"}'
```

`[feas] reset: overlay square + HUD removed` が出て、オーバーレイが消えること。
（jinsb が落ちた場合も `shadow_bind` の deadman がオーバーレイウィンドウを隠します。）

## 6. 実機確認チェックリストと記録欄（オーナー記入）

端末: iPhone18,3 / iOS 27.2.1 (24B156) / 非 JB・直接インストール
IPA ビルド: `<!--BUILD_COMMIT-->`（SHA-256 `<!--IPA_SHA256-->`）

| # | 確認項目 | 結果 | ログ/メモ |
|---|---|---|---|
| 1 | インストール・起動・Log タブに HTTP URL/Token 表示 | 未実施 | |
| 2 | PC から `ping` に認証付きで応答 | 未実施 | |
| 3 | Inject：panic なし、`=== ready ===`、既存 tweak（NetHUD/2nd）動作 | 未実施 | |
| 4 | `bootstrap.offsets_found=true`、offset 値（下記に貼る）、`last_failure=null` | 未実施 | |
| 5 | 四角表示・タップ・ドラッグ（`[feas] square ...`） | 未実施 | |
| 6 | shapes HUD 全画面表示・probe の hitTest が期待通り | 未実施 | |
| 7 | WKWebView HUD（`engine:"webview"`）: `wkwebview_loaded_in_springboard`、実際の engine、JS check 結果 | 未実施 | |
| 8 | タッチ貫通: HUD 上のタップが下のアプリに届く | 未実施 | |
| 9 | `open_float` で MilkyWay フローティング窓が表示・操作できる | 未実施 | |
| 10 | フローティング窓上の HUD 透過 / タッチ貫通 | 未実施 | |
| 11 | `feas_reset`、jinsb 終了時の後始末 | 未実施 | |

### 端末で得られた offset（`GET /status` の `bootstrap.offsets` を貼る）

```
（未記入）
```

`[INJ] offsets found on the device: ...` の行:

```
（未記入）
```

### 実機ログ（`GET /logs?all=1` または Log タブの共有で取得した `jinsb_log.txt`）

（未記入）

## 7. 既知の制約・注意

- **実機未検証**: このブランチの変更は CI でコンパイル・リンク・IPA 化まで確認した段階です。iPhone18,3 / iOS 27.2.1
  24B156 での bootstrap 成否は未確認です。`inj_discover()` はチップ依存の offset（`t_tro`, `mutex`, `ctid`,
  `exc_info`, `jop_pid`）を実行時に同定しますが、この端末での結果はログで確認してください。失敗時は
  `bootstrap.last_failure` と `[INJ] FAILED:` を保存し、上流 issues（#9/#36/#50 など他機種の報告）も参照してください。
- **arm64e.x1 必須**: iPhone 18 では `arm64e.x1` スライスが必要です。署名ツールがスライスを落とすと `slice_ok()` が
  止まります（LiveContainer 不可）。
- **Inject は 1 回だけ**: 2 回目の Inject は禁止。jinsb を閉じる / respring すると tweak・HTTP サーバは消えます。
  Inject 後のバックグラウンド維持は `rl_keepalive()` の RunningBoard assertion に依存します。
- **Local Network 許可**: 拒否すると LAN から HTTP に接続できません。PC と端末は同じ Wi-Fi、AP アイソレーション無効。
- **WKWebView in SpringBoard**: SpringBoard が WebKit をロードしている保証はなく、明示 `webview` は SpringBoard 内で
  WebKit を dlopen します（実験的）。`auto` は既にロード済みの時だけ使い、それ以外は `shapes` にフォールバックします。
  `shapes` は UIKit の円ビュー + アニメーションで、WebKit に依存しません。
- **HTTP は平文 + Bearer**: 0.0.0.0:8765 で待ち受け、トークンは起動ごとにランダム。LAN 上の第三者がトークンを
  見られれば操作可能なので、信頼できるネットワークでのみ使用し、テスト後は終了か `nohttp` 起動にしてください。
- **MilkyWay の export**: `MilkyWay_Tweak.s` を再生成するときは `TWEAK_EXPORT=mw_createWindowForApp` を忘れないでください
  （`mw_openInWindow` は非 static なので自動で export されます）。忘れると `mw_createWindowForApp` が未定義になり
  リンクエラーになります（CI で検出済み）。
- **Feasibility tweak の既定 OFF**: Tweaks タブで ON にしても即時にはコンストラクタが走りません（次回 Inject から）。
  HTTP の `feas_*` は `g_rl_ready` であればスイッチに関係なく動きます。
- **`feas_probe` の `window_id`**: SpringBoard 内のオブジェクトアドレス（`RLProxy.remote`）です。ASLR で起動ごとに変わります。
- **ログ容量**: アプリ内ログは約 1.5 MB で古い行を切り捨て、ファイルは 4 MB を超えるとローテーションします
  （`jinsb_log.txt` / `jinsb_log_old.txt`）。
- **Pullover Pro / MilkyWay**: 既存の MilkyWay（本リポジトリ `tweak_sources/MilkyWay`）を呼ぶだけで、Pullover Pro の
  コードは取り込んでいません。

## 8. 変更ファイル

- `.github/workflows/feasibility.yml`: CI（Xcode 27.3 RC + Theos、unsigned arm64e ビルド、fat IPA、Release 更新）
- `tools/make_unsigned_ipa.sh`: 署名なし fat IPA 生成（arm64e + arm64e.x1、SHA-256、検証）
- `tools/feas_client.py`: LAN HTTP クライアント / テスト補助
- `jinsb/HTTP.h`, `jinsb/HTTP.m`: LAN HTTP サーバ（`[http]` ログ、Bearer 認証、`/ping` `/status` `/logs` `/action`）
- `jinsb/Feasibility.h`: Feasibility tweak の export 関数宣言（weak import）
- `jinsb/AppDelegate.m`: 起動時に `http_start_if_needed()`
- `jinsb/ViewController.m`: Log タブ上部に HTTP URL/Token を表示（選択・コピー可）
- `jinsb/Prefs.m`: `Feasibility` の設定（`autoStart`, `hudEngine`）
- `jinsb/Info.plist`: Local Network 用途説明に LAN テストサーバを追記
- `jinsb/Inject.h`, `jinsb/Inject.m`: `inj_status()`（bootstrap 状態・offset・最後の失敗）追加、`CHECK` で失敗理由を保持
- `jinsb/AppEngine/AppEngine{1,2,3}.h`: `tools/make_app_engine.py` で再生成（`inj_status`, `g_inj_fail`）
- `tweak_sources/Feasibility/Tweak.x`: テスト tweak 本体（四角、HUD、probe、open_float）
- `tweak_sources/MilkyWay/Tweak.x`: `mw_openInWindow` を非 static 化（Feasibility から呼ぶため）
- `jinsb/Tweaks/Feasibility/Feasibility_Tweak.s`: 生成済みアセンブリ（CI で再生成）
- `jinsb/Tweaks/MilkyWay/MilkyWay_Tweak.s`: `_mw_openInWindow` の `.globl` 追加（CI 再生成と一致）
- `FEASIBILITY.md`: このファイル
- `README.md`: このブランチの追記

## 9. クレジット / ライセンス

- jinsb / terminus: GPL-3.0（`jinsb/terminus/LICENSE-terminus.txt`）。このリポジトリの追加コードも GPL-3.0 に従います。
- MilkyWay: 本リポジトリ同梱の `tweak_sources/MilkyWay`（upstream jinsb 2.0）。参照元の MilkyWay / Pullover Pro
  （`c1d3rdev/PullOver-Pro`, GPL-3.0）と `Jond-ie/pulloverpro` は設計参考であり、コードは取り込んでいません。
- `jinsb/Cylinder` は AGPL-3.0（upstream README 参照）。Lua (MIT)、Cylinder/Cylinder Reborn effect scripts (MIT)。
- テスト tweak `Feasibility`、HTTP サーバ、CI、ツールはこの fork の追加分です。
