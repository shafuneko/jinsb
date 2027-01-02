# jinsb MCP overlay (`mcp-overlay` ブランチ) — MCP サーバ・メモリ参照・描画 API・スクリーンショット

`shafuneko/jinsb` の `main`（upstream 2.0 / `83559cc1`）から新しく切った **`mcp-overlay`** ブランチです。
既存の jinsb の UI・tweak（MilkyWay / NetHUD / 2nd / Atria / Dock5 / DuoMirror / Cylinder / アプリ内 tweak）は
そのまま維持し、次の 4 つと、追加要望の **EspDemo（ダミーデータ ESP オーバーレイの描画方式比較・FPS 計測）** を
jinsb fork 内に追加しました。

1. **LAN MCP サーバ**（`POST /mcp`, Streamable HTTP / JSON-RPC 2.0, 起動ごとランダム Bearer トークン）
2. **メモリ参照エンジン**（Terminus KRW セッションを保持するモード。allproc / attach / vm_map regions /
   pm_read / pm_write / スキャン / get_value / set_value / write_gate）
3. **描画 API / 汎用オーバーレイ**（SpringBoard 上の全画面透過・タッチ貫通 HUD。`hud_*` ツールと
   `jinsb/OverlayHUD.h` の C API。新規自作 tweak ソースからも同じ API を呼べる）
4. **スクリーンショット**（SpringBoard の `_UICreateScreenUIImage` + `UIImagePNGRepresentation` を
   jinsb の `rl_screenshot` で呼び、MCP `screenshot` と `GET /screenshot.png` で PNG を取得）
5. **EspDemo**（ダミー entity を動かす ESP オーバーレイ。`canvas` / `layers` / `image` の描画方式を切替可能、
   FPS / frame_ms / draw_ms を表示・ログ出力、透過・タッチ貫通。詳細は [ESPDEMO.md](ESPDEMO.md)）

> **実機検証の状態**: この環境には Xcode / iOS 実機がないため、ビルドは GitHub Actions、実機での動作
> （bootstrap、MCP 接続、HUD 描画、KRW メモリ参照、スクリーンショット）は **オーナーの実機確認待ち**です。
> 以下では実機で未確認であることを明記しています。

## 成果物

| 項目 | 値 |
|---|---|
| fork | https://github.com/shafuneko/jinsb |
| ブランチ | `mcp-overlay`（`main` = `83559cc1` から分岐） |
| 最終ビルドコミット | `296ac49c2c497ca8b6c503cd079b61f50b3f95e4` |
| CI | `.github/workflows/mcp-overlay.yml`（ホストランナー `macos-26-intel` 既定。`xcode-27` / `macos-26` / `macos-15-intel` を `workflow_dispatch` で選択可） |
| CI run（最終） | https://github.com/shafuneko/jinsb/actions/runs/52952182615 （success） |
| Release | https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest |
| IPA | `jinsb-mcp-overlay-unsigned.ipa`（**unsigned**、fat `arm64e` + `arm64e.x1`） |
| IPA SHA256 | `a2aed0f07a9e28bd4f5b7e499cfeab2da426b5bdea1db14509ca7c488c0c9bca` |
| `lipo -archs`（IPA 内実行ファイル） | `arm64e unknown(16777228,12)`（Xcode 26.6 表記。fat ヘッダの cpusubtype は `[2, 12]` = `arm64e` + `arm64e.x1`。Xcode 27.3 では `arm64e arm64e.x1`） |
| Bundle ID | `com.shafuneko.jinsb.mcp`（workflow_dispatch の `bundle_id` で変更可） |
| 署名・インストール | **arm64e / arm64e.x1 を保持する署名ツールで直接インストール**。LiveContainer 不可 |

CI の最新実行 URL・IPA SHA256・`lipo -archs` は Release ノート / ジョブサマリに毎回出力されます。
上記は最終ビルド時点のスナップショットで、以降の push で SHA256 は変わります（最新値は Release ノート参照）。

### ランナー検証結果（2026-12-31）

| ランナー | Xcode / SDK | 結果 |
|---|---|---|
| `macos-26-intel`（既定、x64 hosted） | Xcode 26.6 / iOS 26.5 SDK | **成功**（EspDemo タッチ貫通修正 + ログ/安全策込みビルド・fat IPA 検証・シンボル確認・Release 公開。CI run 52952182615） |
| `xcode-27`（arm64 hosted） | Xcode 27.3 / iOS 27.3 SDK | **成功**（ビルド・fat IPA 検証・`lipo -archs: arm64e arm64e.x1`・シンボル確認。CI run 52933333814 / 52934479733。旧 feasibility 時は 15 分取得できなかったが今回は 1〜2 分で完了） |
| `macos-26`（arm64 hosted） | Xcode 26.6 / iOS 26.5 SDK | 5 分以上 queued のままランナー取得できず（未確認、キャンセル） |
| `macos-15-intel`（x64 hosted） | Xcode 26.3 候補 / iOS 26.2 SDK 以下 | 5 分以上 queued のまま未確認。SDK が 26.5 未満なら `IPHONEOS_DEPLOYMENT_TARGET` を SDK に下げる設定だが、コードが 26.2 SDK で通るかは未確認 |

`workflow_dispatch` の `publish=false` で Release を上書きせずテストビルドできることも確認済みです
（CI run 52934479733: `xcode-27` でビルド成功、Publish ステップは skipped、Release は `ee2516b` のまま）。

### arm64e / arm64e.x1

- `jinsb/terminus/krw` は Xcode 27 / iOS 27 SDK の `HOST_VM_INFO64_COUNT = 0x68` を前提にしていますが、
  ホストランナー `macos-26-intel` は Xcode 26.6 / iOS 26.5 SDK（`HOST_VM_INFO64_COUNT = 62`）です。
  v3-clean と同じ回避策（`KRWHostVMInfo64Count = 0x68` / `KRWHostVMInfo64Bytes = 0x1a0` の固定長バッファ）を
  `krw_internal.h` / `krw_bulk.m` / `krw_ane_read.m` / `krw_ext.m` に入れて、iOS 26.5 SDK でも iOS 27 カーネル用に
  コンパイルできるようにしました（iOS 27 SDK でもそのまま通ります）。
- `make_unsigned_ipa.sh` が arm64e スライスから cpusubtype 12（arm64e.x1）スライスを作って `lipo -create` し、
  fat ヘッダと `lipo -archs` を検証します。
- 署名ツールが x1 スライスを落とした場合、Inject 時の `slice_ok()` が書き込み前に停止し、
  `[INJ] FAILED: this copy of jinsb lacks the arm64e.x1 part this iPhone needs...` を残します。

## MCP サーバ

- 起動: `AppDelegate application:didFinishLaunchingWithOptions:` で `[[JinsbMCP shared] startIfNeeded]`。
  既定 `0.0.0.0:8765`。使用中なら ephemeral port にフォールバック。
  launch argument: `nomcp` / `nohttp` / `mcp=off` で無効化、`mcpport=NNNN` で優先ポート変更。
- 認証: 起動ごとに `arc4random_buf` で生成する 32 hex 文字のトークン。
  `Authorization: Bearer <token>` または `X-API-Key: <token>`。`GET` ヘルパー（`/`, `/screenshot.png`）は
  `?token=<token>` も可。トークン不一致は 401。
- 表示場所:
  - **Log タブ上部の最小ヘッダ**（既存 UI はそれ以外変更なし）:
    `MCP http://<lan-ip>:8765/mcp (POST, Bearer / X-API-Key)` / `Token <token>   Shot http://<lan-ip>:8765/screenshot.png`
    と **Start KRW** / **Stop KRW** ボタン（右端に上下配置。Start が上段、Stop が下段）。
    **Start KRW** はバックグラウンドで `jinsb_engine_start()` を実行して永続 KRW セッションを開き（MCP
    `run_exploit` と同じ単一セッション・`kernel_session_lock` で直列化）、実行中は `Starting...` 表示＋
    ボタン無効で多重起動を防ぎ、失敗時は `Start KRW failed` アラートと `[mng] Start KRW (Log tab): failed: ...`
    ログを出す。成功後はプロセス **`Game`** が存在すれば pid を検索して自動 attach する
    （`jinsb_engine_attach_game`: 完全一致 → 大文字小文字無視、複数なら最新 pid）。Game が無い場合は
    セッションだけ開いて `auto-attach skipped (process Game is not running)` をログに残す（後から MCP `attach` 可）。
    **Stop KRW** は従来どおり確認アラート付きで停止＋attach 解除。ヘッダには `KRW session STARTING ...`、
    実行中は `KRW session OPEN (target Game pid N)` または `KRW session OPEN (no target attached)` と
    `tap Stop KRW before closing (crash can panic kernel)` を表示する。
  - **ログ**（`Documents/jinsb_log.txt`、fsync 付き）:
    `[mcp] server listening on http://<lan-ip>:8765/mcp (0.0.0.0:8765) token=<token>`
  - すべての `tools/call` は `[mcp] tools/call <name> -> ok|error (<ms> ms)` をログに残します（fsync）。
- HTTP:
  - `POST /mcp`: JSON-RPC 2.0（`initialize`, `ping`, `tools/list`, `tools/call`, notifications）。
    `initialize` はクライアントの `protocolVersion` を返し、`capabilities.tools` と `serverInfo` を返します。
    通知（`notifications/*` または id なし）は 204。
  - レスポンスは `application/json; charset=utf-8`。クライアントが `Accept: text/event-stream` のみを
    指定した場合は単発 SSE（`event: message\ndata: {...}\n\n`）。両方指定なら JSON。
  - `GET /` 使用法、`GET /mcp` 405、`GET /screenshot.png` PNG、`OPTIONS` 204。
  - 1 接続 1 リクエスト、detached pthread。最大 body 8 MiB、最大 header 64 KiB、read_memory 最大 64 KiB。
    長時間ツール（`run_exploit` / `scan_number` / `inject_app` / `screenshot`）中も他接続は並行に処理。
  - ツール結果は `content:[{type:"text",text:<JSON>}]` + `structuredContent:<object>` + `isError`。
    ツール内エラーは `{ok:false,error:"..."}` + `isError:true`、未知ツールは `isError:true` の
    `unknown tool: <name>`。プロトコルエラーは `-32700/-32600/-32601/-32602`。

### ツール一覧（43 個）

#### 基本

| tool | 引数 | 説明 |
|---|---|---|
| `get_logs` | `{tail?, file?}`（`count`/`limit`/`lines` も可） | 直近ログ（memory）。`file` は Documents 内のファイル名（`jinsb_log.txt`, `jinsb_log_old.txt` など）。tail 既定 200 / 最大 2000 |
| `jinsb_status` | `{}` | app 情報、`bootstrap`（`inj_status`: `ready`/`offsets_found`/`offsets`/`last_failure` 等）、`bridge`（injected/ready/keepalive/hooks）、`tweaks`、`engine`、`overlay`、`mcp`（url/port） |
| `list_tweaks` | `{}` | コンパイル済み tweak（`rl_tweak_names`）と installed script/source tweak の enabled/fits/running |
| `set_tweak` | `{name, enabled}` | コンパイル済み tweak は NSUserDefaults に保存（次回 Inject で反映）。script tweak は即時反映 |
| `list_apps` | `{}` | SpringBoard が知るユーザーアプリ（bundle/name/executable）。Inject 必須 |
| `inject_app` | `{bundle}` | Apps タブの Inject 相当（`app_inject`）。最大 100 秒待機。Inject 必須 |
| `run_action` | `{action, args?}` | `inject`（bootstrap + bridge + tweaks、開始前に KRW セッションを閉じる）、`respring`、`keepalive`、`stop_engine`/`stop_exploit`/`stop_krw`、`run_exploit`/`start_engine`、`views {class}`、`screenshot`、`esp_demo`（`mode`/`entities`/`fps`/`stats` をトップレベルまたは `args` で指定）、`mem_bench`/`bench`（`reads`/`pages`/`scanBytes`/`pid` をトップレベルまたは `args` で指定） |
| `eval_js` | `{code, timeout_ms?}` | アプリ内に毎回新規作成する JavaScriptCore コンテキストで簡易評価。`log()`/`console.log()`/`print()` はログへ。結果は文字列/JSON、例外は `exception`/`stack`、timeout は `timedOut:true`（既定 5000 ms、50..60000 ms） |

#### メモリ参照（KRW セッション保持）

| tool | 引数 | 説明 |
|---|---|---|
| `run_exploit` | `{}` | 永続 Terminus KRW セッションを開始して保持（`krw_init` → layout → socket carrier、socket 不可時は ANE+bulk read → aperture globals）。blocking。初回は kernelcache ダウンロードあり。write gate は OFF に戻る。Log タブの **Start KRW** ボタンも同じセッションを開始し、Game が起動していれば自動 attach する |
| `stop_exploit` | `{}` | bulk read 終了 → `krw_deinit` → カーネル状態復元、結果/attach/write gate クリア |
| `engine_status` | `{}` | `ready`/`krwReady`/`kernel_ready`, `kernelBase`, `kernelSlide`, `vaBits`, `carrier`, `socketCarrier`, `bulkRead`, `layoutReady`, `apertureReady`, `selfProc`/`selfTask`, `attachedPid`/`attachedName`/`attachedUid`/`attachedGid`/`attachedKaddr`, `target`, `writeGate`, `readOnly`, `scan:{firstDone,type,count,budget}`, `resultCount`, `busy`, `lastError`, `timings:{krwInitMs,sessionStartMs,layoutMs,bulkBeginMs,stopMs,listProcessesMs,listProcessesKreadCalls,attachMs,listRegionsMs,readMemoryMs,getValueMs,scanMs,scanThroughputMBps,resolveMs,rangeReadMs,lastReadBytes,lastScanBytes,lastKreadCalls,lastKreadBytes,kreadCallsTotal,kreadBytesTotal}`, `bench`（直近の `mem_bench` 結果） |
| `list_processes` | `{search?}` | allproc 走査。`[{pid,name,uid,gid,kaddr,nameSource}]` を pid 昇順。`search` は name/pid/uid/gid/kaddr の部分一致 |
| `attach` | `{pid?|name?}` | pid または名前（完全一致→大文字小文字無視。重複名は pid 必須）。スキャン結果クリア。pid 指定は PID hash で直接解決（`elapsedMs` / `lookupMs` / `kreadCalls` / `directLookup`） |
| `list_regions` | `{pid?}` | 対象プロセスの vm_map regions（`start/end/size/prot/protString/isSubMap`）と Mach-O modules（`name/start/end/isMain`）。`elapsedMs` / `resolveMs` / `walkMs` / `modulesMs` / `kreadCalls` 付き |
| `read_memory` | `{addr, length, pid?}` | ユーザー VA（attached/pid）または検証済みカーネル VA を 1..65536 バイト読み、`hex` / `ascii` / `base64` を返す。`elapsedMs` / `resolveMs` / `rangeReadMs` 付き |
| `get_value` | `{addr, type, pid?}` | 型付き読み（I8/U8/I16/U16/I32/U32/I64/U64/F32/F64）。`value`/`formatted` は文字列、`number` は 32bit 以下/浮動小数のみ。`elapsedMs` 付き |
| `write_gate` | `{enabled}` | write gate の開閉（既定 OFF）。開くときに自分のマーカーで pm_write/readback セルフテスト。失敗したら閉じたまま |
| `set_value` | `{addr, value, type, pid?}` | 型付き書き込み（readback 検証付き）。gate 必須。ユーザー VA のみ |
| `write_memory` | `{addr, hexdata, pid?}` | hex バイト書き込み（readback 検証付き）。gate 必須（追加ツール） |
| `scan_number` | `{value, type, start?, end?, maxBytes?, mode?}` | H5GG `searchNumber` 互換。`value` は完全値または範囲 `a~b`/`a～b`。`mode=auto`（既定: 初回スキャン→以降 refine）/`new`（クリアして初回）/`next`（refine 強制）。書込み可能リージョンのみ、既定予算 16 MiB・最大 256 MiB、90 秒上限、結果上限 200,000。`elapsedMs` / `throughputMBps` / `resolveMs` / `regionWalkMs` / `scanMs` 付き |
| `get_results` | `{count?, offset?}` | 候補 `[{address,value,type}]`（count 既定 100・最大 10000） |
| `clear_results` | `{}` | 候補クリア |
| `mem_bench` | `{pid?, reads?, count?, pages?, scanBytes?, maxBytes?}` | 読み取り専用の簡易ベンチ（既定は jinsb 自身の pid なので attach 不要）。`kernelRead8`/`kernelRead64`（KRW carrier の生 read レイテンシ、us、`kreadCalls`）、`pageWalk`（ページテーブル walk、us、`kreadCallsPerWalk`）、`pageRead16K`（16 KiB ページ読み、MB/s、`kreadCallsPerPage`）、`readMemory64`（64B プロセス read 全体、avg/min/max ms、`kreadCallsPerRead`）、`scan`（I32=1 の初回スキャン、bytes/ms/MB/s、`kreadCalls`/`resolveKreadCalls`/`regionWalkKreadCalls`/`scanKreadCalls`。既存のスキャン結果は保存・復元）を返す。socket では既定 reads=100・pages=16・scanBytes=1 MiB、ANE では既定 reads=5・pages=1・scanBytes=16 KiB（上限 64 KiB）に自動縮小。結果は `[mng] mem_bench ...` ログと `engine_status.bench` にも残る |

`read_memory`/`get_value` で `0xffff...` のカーネル VA を指定した場合は、カーネル VA 空間の妥当性を検査した
うえで `krw_kreadbuf` で直接読みます。ユーザー VA の pm_read / pm_write / regions / scan は **42-bit カーネル
VA の機種のみ**対応（iPhone18,3 / 24B156 は v3-clean で検証済みの 42-bit プロファイル）。39-bit / 47-bit の
カーネルでは `list_processes` 等は動きますが、pm 系は明確なエラーを返します。

#### 描画 / オーバーレイ

| tool | 引数 | 説明 |
|---|---|---|
| `overlay_show` | `{}` | SpringBoard に全画面透過・タッチ貫通の `OverlayHUDWindow`（level `UIWindowLevelAlert + 5`）と `OverlayHUDView` を作成・表示。Inject 必須 |
| `overlay_hide` | `{}` | オーバーレイウィンドウとレイヤーを非表示・解放 |
| `hud_clear` | `{}` | ステージ済みプリミティブをクリアし、描画済みレイヤーを非表示化 |
| `hud_rect` / `hud_box` | `{x,y,w,h,color?,thickness?,fill?}` | 矩形（既定は枠線、`fill:true` で塗り）。`hud_box` は別名 |
| `hud_line` | `{x1,y1,x2,y2,color?,thickness?}` | 直線 |
| `hud_text` | `{x,y,text,color?,size?}` | テキスト（`CATextLayer`、既定 12 pt） |
| `hud_circle` | `{cx,cy,r,color?,thickness?,fill?}` | 円（枠線/塗り） |
| `hud_commit` | `{}` | ステージを SpringBoard に一括描画（`CAShapeLayer`/`CATextLayer` プール再利用、暗黙アニメーション無効）。`drawn`, `elapsed_ms` を返す |
| `hud_status` | `{}` | `shown`, `staged`, `rendered`, `layers`, `window`（id/frame/level/hidden/userInteractionEnabled/root*）、`hitTestNil`/`rootHitTestNil`, `passthrough`, `lastError` |

座標は画面ポイント（UIKit point、左上原点）。色は `#RRGGBB` / `#RRGGBBAA`（`0xRRGGBB[AA]` と整数も MCP 層で正規化）。
ステージ容量は boxes 192 / texts 128 / lines 128 / circles 128 / 合計 512。
`hud_status.window.frame` はポイント、`screenshot` の `width`/`height` はピクセルです（例: 3x 端末では
ピクセル座標 ÷ 3 = HUD のポイント座標。`scale = screenshot.width / window.frame の幅`）。

#### スクリーンショット

| tool | 引数 | 説明 |
|---|---|---|
| `screenshot` | `{inline?, base64?, screen?, display?, width?, height?}` | 画面全体 PNG。`width/height/bytes/mime/path/url` と既定で `base64` を返す。`inline:false` で base64 省略（PNG > 8 MiB は自動省略し `base64Omitted`）。`screen=<index>` で `rl_screenshot_screen`、`display=<name> width=<px> height=<px>` で `rl_screenshot_display` |

`GET /screenshot.png`（Bearer / X-API-Key / `?token=`）でも最新のメイン画面 PNG を取得できます。

#### EspDemo（ダミーデータ ESP オーバーレイ）

| tool | 引数 | 説明 |
|---|---|---|
| `esp_demo` | `{enabled?, mode?, entities?, fps?, stats?}` | ダミー entity（1..200、既定 50）を動かす ESP オーバーレイの起動/停止/設定変更。`mode`: `canvas`（SpringBoard の透過 WKWebView + HTML canvas。1 フレーム 1 回の `evaluateJavaScript` でデータを送り、描画は WebContent 内の rAF。WebKit が SpringBoard で使えない場合は `layers` に自動フォールバック）、`layers`（entity ごとの UIView/UILabel/CAShapeLayer を pump で毎フレーム更新する IPC ベースライン）、`image`（アプリ側 CoreGraphics ビットマップ → PNG → SpringBoard の 1 CALayer に毎フレーム反映。Bridge の NSData 256 KiB 上限に合わせ 1x + 自動縮小）、`scene`（**未実装（調査のみ）**。要求すると `ok:false, unimplemented:true, investigation:true, implemented:false` を返し、何も描画しない）。`canvas`/`layers`/`image` は全画面透過・**全面タッチ貫通**: 窓は SpringBoard の `AXUIPassiveWindow`（`_ignoresHitTest=YES`）優先、無ければ `EspDemoWindow` の実 `hitTest:`/`pointInside:` を SpringBoard 内で `nil`/`NO` 固定に強制差し替え、全サブビューと WKWebView/scrollView を再帰的に `userInteractionEnabled=NO`。左上に FPS/draw ms/entity 数の小さな表示（`stats`）。1 秒ごとに `[espdemo] mode=.. fps=.. frame_ms=.. draw_ms=.. entities=..` をログ出力し、起動時に `[espdemo] passthrough verify: ...` をログ出力。Inject 必須 |
| `esp_demo_status` | `{}` | EspDemo の状態: `running`, `mode`, `requestedMode`, `entities`, `targetFps`, `stats`, `fps`, `frame_ms`, `draw_ms`, `loop_fps`, `render_ms`, `encode_ms`, `xfer_ms`, `send_ms`, `js_fps`, `js_draw_ms`, `png_bytes`, `image_scale`, `canvas_ready`, `canvas_error`, `fallback`, `lastError`, `frames`, `dropped_sends`, `send_ewma_ms`, `footprint_mb`, `sceneImplemented`, `window`（`remoteClass`, `isAXUIPassiveWindow`, `forcedHitTestNil`, `hitTestNil`(plain proxy による実リモート検証), `hitTestRemoteNil`, `hitTestLocalNil`, `hitTestTarget`, `hitTestImpl`, `uiWindowHitTestImpl`, `ignoresHitTestIvar`, `rootUserInteractionEnabled`, `webviewUserInteractionEnabled`, `webviewScrollEnabled` 等）, `modes`（available/implemented/note）。`hud_status.esp_demo` / `jinsb_status.esp_demo` にも同じ内容が入る |

## 起動フローと安全上の注意（重要）

1. jinsb を起動 → Log タブ上部に MCP URL とトークンが表示される（ログにも `[mcp] server listening ...`）。
   PC からは `POST http://<iphone-ip>:8765/mcp` に `Authorization: Bearer <token>`。
2. **Inject**（UI ボタン、または MCP `run_action {"action":"inject"}`）:
   jinsb の bootstrap（`inj_discover` → pumps → hooks）と bridge が起動。
   `jinsb_status` の `bootstrap.ready` / `offsets_found` / `offsets` / `last_failure` で結果を確認できます。
   iPhone18,3 / iOS 27.2.1 (24B156) での `inj_discover` の成否は **未検証**（この環境に実機なし）。
   失敗した場合は `[INJ] FAILED: ...` がログと `bootstrap.last_failure` に残ります。
3. メモリ参照は Log タブの **Start KRW** ボタン、または MCP `run_exploit`（`run_action run_exploit`）で永続 KRW
   セッションを開始。Start KRW はバックグラウンド実行で、終了後にプロセス `Game` が存在すれば自動で attach する
   （Game 未起動ならセッションのみ。あとから MCP `attach {"name":"Game"}` で attach 可能）。
   write gate は **既定 OFF**。書き込む前に `write_gate {"enabled":true}`（自分のマーカーで pm_write の
   readback セルフテストを実施。失敗時は閉じたまま）。
4. **Stop/Cleanup**: Log タブの **Stop KRW** ボタン、または MCP `stop_exploit` / `run_action stop_engine`。
   `krw_kread_bulk_session_end()` → `krw_deinit()` を実行し、カーネル状態（socket carrier の受信キュー等）を
   復元して write gate を閉じます。アプリの SIGTERM ハンドラと `applicationWillTerminate` でも `jinsb_engine_stop()`
   を呼びます。
5. **強制終了/クラッシュの危険**: KRW セッション保持中（特に socket carrier）にアプリをクラッシュ・強制終了・
   タスクキルすると、カーネルの受信キュー状態が残り、**カーネルパニック（sbflush）**を起こす可能性があります
   （Cyanide PoC と同種の注意）。必ず Stop KRW / `stop_exploit` で閉じてからアプリを閉じてください。
   UI の Stop ボタンは確認アラート付きで、実行中は赤枠、非実行時はグレー表示になります。
   Start KRW ボタンは非実行時は青枠、実行中はオレンジ枠＋`Starting...`、実行後はグレー表示になり、
   既にセッションが開いているとき・別の KRW 操作中はアラートで多重起動を拒否します。
   セッション開始時にもログへ `[mng] WARNING: the persistent KRW session stays open ...` を出し、
   セッション中は Log タブのヘッダにも `KRW session OPEN (target Game pid N | no target attached) - tap Stop KRW
   before closing (crash can panic kernel)` と表示します。
6. Inject 中に永続 KRW セッションが開いている場合は、Inject の前に自動で永続セッションを閉じます
   （1 プロセス 1 Terminus セッション）。MCP の `run_exploit` と UI Inject は `kernel_session_lock` で直列化。
7. 既存の注意（README 準拠）: 注入中はアプリを閉じない（閉じる/リスプリングでフックと tweak が外れる）。
   アプリをバックグラウンドで動かすため `rl_keepalive()` の RunningBoard アサーションを使用（既存 jinsb と同じ）。
8. **EspDemo**: 既定では OFF（Tweaks タブの EspDemo スイッチも `autoStart` も OFF）。Inject 後に
   `esp_demo {"enabled":true,"mode":"canvas","entities":50,"fps":60}` で開始し、
   `esp_demo_status` / `get_logs` で FPS を確認、`esp_demo {"enabled":false}` で停止。Tweaks タブの
   EspDemo スイッチと `autoStart` を両方 ON にして Inject でも開始できます。計測手順・方式の詳細・制約・scene 調査メモは
   [ESPDEMO.md](ESPDEMO.md) を参照してください。

> **既知の注意（Inject で Jetsam になる場合）**: サイドロードツールの **「メモリ制限バイパス」系機能を ON**
> にしていると、Log タブの Inject で jinsb が `bug_type 298 / vm-pageshortage`（数 GB の `rpages`）として
> Jetsam されることがあります。オーナー実機で **この機能を OFF にすると Inject が通る**ことを確認済みで、
> jinsb fork 側の不具合ではありません（KASLR スライド解決が意図的にメモリ圧力を利用するため）。
> 切り分け用に、Inject は `[INJ] Inject started ... footprint N MB` → `[KS]`（KASLR/squeeze の進行・メモリ保持）→
> `[K] ... footprint N MB` → `[TWEAK] ... constructors` → `[INJ] bridge ready ...` とログを出します。
> レポート解析の詳細は [JETSAM_INVESTIGATION.md](JETSAM_INVESTIGATION.md) を参照してください。

## 描画 API / オーバーレイの実装

- 新規自作 tweak ソース: `tweak_sources/OverlayHUD/OverlayHUD.m`（プレーン Objective-C。Logos 不使用）。
  `tools/add_tweak.sh tweak_sources/OverlayHUD OverlayHUD` で arm64e アセンブリ
  `jinsb/Tweaks/OverlayHUD/OverlayHUD_OverlayHUD.s` を生成し、アプリにリンクします。
  `add_tweak.sh` は `.m` のみの tweak では Theos（`logos.pl`）を要求しないよう修正済み。
- C API: `jinsb/OverlayHUD.h`
  - `overlay_hud_show/hide/is_shown/clear`
  - `overlay_hud_rect/line/circle/text/commit/status/stage_counts/last_error`
  - MCP サーバは `rl_tweak_queue()` 上でこれらを呼びます（`MCPOnTweakQueue`）。
  - 将来の ESP tweak ソースは `#include "OverlayHUD.h"` して同じ関数を呼べます（例:
    `overlay_hud_show(); overlay_hud_clear(); ... overlay_hud_rect(...); overlay_hud_commit();`）。
- 仕組み: jinsb の RLTweak/Bridge により tweak コードはアプリ内で動き、`OverlayHUDWindow`（`UIWindow` の
  twin クラス）/`OverlayHUDView`（`UIView` の twin）/`CAShapeLayer`/`CATextLayer`/`UIBezierPath`/`UIColor` は
  SpringBoard 側に作られます。
- タッチ貫通: `OverlayHUDWindow` と `OverlayHUDView` は `-hitTest:withEvent:` が `nil`、`-pointInside:withEvent:` が
  `NO` を返し、`userInteractionEnabled = NO` を設定（MilkyWay の `MWPassthroughWindow` と同方式）。
  `hud_status` の `passthrough` / `hitTestNil` / `rootHitTestNil` で確認可能。
- 描画: `hud_commit` で staged プリミティブをループし、プールされた `CAShapeLayer`（rect/line/circle）と
  `CATextLayer`（text）の `path`/`fillColor`/`strokeColor`/`lineWidth`/`string`/`fontSize`/`frame` を更新。
  未使用レイヤーは `hidden = YES`。`[CATransaction begin]` + `setDisableActions:YES` で暗黙アニメーションを抑制。
- 性能: 1 プリミティブあたり複数のリモート呼び出し（SpringBoard のポンプ経由）が発生します。「まず動くこと」
  を優先した実装で、フレームレート計測・バッチ化は未実施です（`hud_commit.elapsed_ms` で計測可能）。

## スクリーンショットの実装と制約

- 既存の jinsb `Bridge.m` の `rl_screenshot(path)` をそのまま使用:
  SpringBoard 内で `_UICreateScreenUIImage()` → `UIImagePNGRepresentation()` → `writeToFile:atomically:` で
  jinsb の `Documents/mcp_screenshot.png` に書き出し、アプリ側で読み出して base64 / HTTP PNG で返します。
- `rl_screenshot` は **メイン画面**（`_UICreateScreenUIImage`）です。2 画面機（iPhone Duo）では
  `rl_screenshot_screen(index)` / `rl_screenshot_display(name,w,h)` を `screen` / `display` 引数で選べます
  （Bridge.m のコメント参照）。
- `screenshot` は Inject 後（bridge 有効）にのみ動作。取得結果は `hud_status` と合わせて目視確認に使えます。
- 応答サイズ: PNG が 8 MiB を超える場合は base64 を省略し URL を返します。`inline:false` で常に省略可能。

## オーナー確認手順（PC 側）

1. Release `mcp-overlay-latest` から `jinsb-mcp-overlay-unsigned.ipa` と `.sha256` を取得し、
   `shasum -a 256` / `certutil -hashfile ... SHA256` で照合。
2. arm64e / arm64e.x1 を保持する署名ツールで署名し、**LiveContainer を使わず直接インストール**。
3. jinsb を起動し Log タブを開く。ヘッダに MCP URL とトークン、下部ログに
   `[mcp] server listening on http://<ip>:8765/mcp (0.0.0.0:8765) token=<token>` が出ることを確認。
4. PC から（例: curl / `mcp_engine_driver.py` / 同梱の `tools/mcp_smoke.py`）:

```sh
URL="http://<iphone-ip>:8765/mcp"
TOKEN="<Log タブの Token>"
curl -sS -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl","version":"1"}}}' "$URL"
curl -sS -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"jinsb_status","arguments":{}}}' "$URL"

# 付属のスモークテスト（標準ライブラリのみ。--full で HUD/screenshot、--memory で run_exploit も確認）
python tools/mcp_smoke.py "$URL" "$TOKEN" --full
```

5. Inject 前後で `jinsb_status` を確認: `bootstrap.ready`, `bootstrap.offsets_found`, `bootstrap.offsets`,
   `bootstrap.last_failure`, `bridge.ready`。失敗時は `get_logs {"tail":400}` または Log タブのログを保存。
6. `run_action {"action":"inject"}`（または UI の Inject）後、`overlay_show` → `hud_clear` →
   `hud_rect {"x":40,"y":160,"w":160,"h":80,"color":"#FF3B30","thickness":3}` →
   `hud_line {"x1":40,"y1":260,"x2":300,"y2":360,"color":"#30D158"}` →
   `hud_text {"x":40,"y":130,"text":"HELLO MCP","color":"#FFFFFF","size":18}` →
   `hud_circle {"cx":220,"cy":420,"r":30,"color":"#0A84FF","fill":true}` → `hud_commit` →
   `hud_status` / `screenshot {"inline":false}` で描画とタッチ貫通を確認。
   下のアプリ/ゲームにタッチが通ることも確認（HUD 上をタップしても反応しない＝透過）。
7. Log タブの **Start KRW**（バックグラウンド開始 → `[mng] Start KRW (Log tab): persistent KRW session ready; attached Game pid=...`、
   Game 起動中なら `engine_status.attachedName` が `Game`）または `run_exploit` → `attach {"name":"Game"}`。
  `engine_status` で `krwReady`, `carrier`（MTE 機 iPhone 17 は **`socket`**、42-bit 非MTE の M1/M2 iPad は仕様上
  **`ane+bulk`**。`ane+bulk` は socket 不可時の退避でもある）, `socketCarrier`, `kernelSlide`, `apertureReady`,
  `pidhash`（ログ）, `timings.krwInitMs` を確認。
   `run_action {"action":"mem_bench"}`（または MCP `mem_bench {}`）で `kernelRead8`/`pageWalk`/`pageRead16K`/`readMemory64`/`scan` の数値を記録。
   `list_processes` → `attach {"name":"SpringBoard"}`（または pid）→ `list_regions` → `read_memory` / `get_value`。
   `scan_number {"value":"1","type":"I32","maxBytes":16777216}` → `get_results {"count":5}` → `clear_results`。
   `write_gate {"enabled":true}` のセルフテスト結果を確認し、必要なら `set_value`。
8. 最後に必ず **Stop KRW**（または MCP `stop_exploit`）を実行し、ログに
   `[K] persistent KRW session closed (krw_deinit=0)` と `[mng] stop_exploit: ...` が出ることを確認してから
   アプリを閉じる。クラッシュ/強制終了は避ける。

## 未検証・制約

- 実機（iPhone18,3 / iOS 27.2.1 24B156）での bootstrap（`inj_discover`）成否・offset 検出結果は未確認。
  失敗時はログの `[INJ] FAILED: ...` を保存して報告してください（上流 issues #9/#36/#50 等に他機種の失敗報告あり）。
- 永続 KRW セッション、pm_read/pm_write/scan、write gate セルフテスト、`krw_physical_aperture_globals` の
  実機動作は未確認（v3-clean の 42-bit プロファイルを移植）。42-bit socket carrier は Cyanide Terminus beta-9 /
  v3-clean の 42-bit 差分（6-bit L1 index、MTE tag、0xfffffd aperture alias、64 ranges）を jinsb terminus へ
  バックポート済み。socket 初期化がクリーンに失敗した場合は ANE+bulk へフォールバックし、ログに
  `KRW socket carrier unavailable (...); staying on ANE` が出る。39-bit / 47-bit カーネルでは pm 系は非対応。
  **42-bit のポインタタグ判定（v1.0.7）**: 42-bit カーネルのヒープポインタは上位 4bit（59:56）が
  iPhone（A19/A20）では MTE タグ、M1/M2 iPad では PAC 署名になる。以前は iPad Air 5（iPad13,16/17）の
  特定ビルドだけを PAC 扱いにしており、M1 iPad（iPad13,4 / 24B119 等）で PAC ビットを MTE タグとして
  再構築して non-canonical ポインタを作り、Inject 時に kernel data abort を起こしていた。
  現在は `sysctlbyname("hw.optional.arm.FEAT_MTE")` が読めればその値（`!= 0` で MTE）、読めなければ
  `hw.machine` の系統（`iPad*` → PAC/MTE なし、`iPhone*` → MTE、それ以外 → MTE なし）で判定する
  （`KRWKernelUsesMTE`、ビルド番号の限定リストは廃止）。判定結果は session 開始ログ
  `KRW target derived: ANE subtype N (<machine>/<build>), kernelUsesMTE=0|1 (detected=0|1, FEAT_MTE=0|1|unavailable, source=sysctl|machine)`
  に出る。iPhone 17 は従来どおり MTE タグ付き 42-bit socket carrier を使う。iPad M1 は `kernelUsesMTE=0` で
  canonical ポインタを使い、socket carrier / bulk read が panic しない。
  **読み出しアドレスの正規化（Fixes5）**: `kernelUsesMTE=0` の 42-bit カーネルでは、attach 後の
  proc/task/vm_map 等のポインタにも bits 59:56 の PAC 署名が残っており、`KRWIsCanonicalKernelAddress` の
  検証は通っても socket carrier に渡ると EFAULT（`stable socket read copied -1 of 8 bytes ... errno=14`）に
  なっていた。`KRWCanonicalizeKernelAddress`（42bit マスク＋bit41 符号拡張、`0xfffffd...` の物理 aperture
  エイリアスはそのまま）を `readAtAddress:` / `writeAtAddress:` と ANE/bulk/socket の各入口で適用し、
  carrier に渡す前に PAC ビットを落とす（MTE カーネルは元のタグ付きアドレスを維持、39-bit は不変）。
  最初に正規化したときだけログに
  `KRW 42-bit non-MTE kernel address canonicalized for the carrier (0x... -> 0x...; PAC bits 59:56 stripped)`
  が出る（`[K] ...` として記録）。
  **42-bit 非MTE は ANE carrier 固定（Fixes6。Fixes7 で CarrierGuardian 付き socket carrier に変更）**: 42-bit socket carrier はアプリ所有ページをソケットの mbuf
  ヘッダに差し込むため、セッションを開いたまま jinsb がクラッシュ/SIGKILL/終了するとカーネルの後始末
  （`sbflush` @ `uipc_socket2.c:1768`）でパニックする（iPad13,4 / 24B119 で実機発生）。`KRWKernelUsesMTE` が
  NO の 42-bit（M1/M2 iPad）では `socketCompatible` を NO にし、上流 2.3.0 でも実績のある **ANE carrier**
  （`carrier="ane+bulk"`, `socketCarrier=false`）を使う。MTE の 42-bit（iPhone A19/A20）と 39-bit は従来どおり
  socket。ログは `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)` または
  `KRW carrier selected: socket (kernelUsesMTE=1)`。ANE 経路でも Fixes5 の `KRWCanonicalizeKernelAddress` が
  read/write 入口で効く。`applicationWillTerminate` / SIGTERM ハンドラは開いている KRW セッションを
  ベストエフォートで閉じ、`[mng] applicationWillTerminate: closing the open persistent KRW session` /
  `[mng] SIGTERM: closing the open persistent KRW session` をログに残す（SIGKILL では実行されないが、
  ANE carrier はソケットを残さないためパニックしない）。
  ESP 側は `espStatus().engine` で `carrier`（`socket` / `ane+bulk`）、`socketCarrier`、`bulkRead`、
  `recommendedUpdateHz`（ANE 時 15、socket 時 30）を確認できる。ANE 接続では読みが遅いため、必要なら
  `updateHz` を 15〜20 程度に下げる（既定は 30 のまま）。
  **Fixes7: SpringBoard CarrierGuardian で 42-bit iPad を socket carrier に戻す**: carrier page を
  `/private/var/tmp/jinsb_carrier_<pid>_<n>.bin` の file-backed `MAP_SHARED` にし、carrier の 2 socket fd を
  AF_UNIX pathname socket + `SCM_RIGHTS` で SpringBoard に複製する。SpringBoard は state/page の mapping、dup fd、
  dead-man の `gone` 配列に登録した exit 呼び出しリスト（restore header の memcpy → finalQueue の send → 空 queue の
  recv → log write → close → unmap → unlink）を保持し、jinsb が crash/SIGKILL されると SpringBoard 自身が queue を
  復元して fd を閉じ、`/private/var/tmp/jinsb_guardian.log` に
  `[guardian] socket carrier restored after jinsb exit` を書く（sbflush パニック防止）。通常の Stop KRW は jinsb が
  queue を復元してから guardian を disarm（SpringBoard の dup fd を閉じる）。SpringBoard の respring/終了
  メソッド（`SpringBoard applicationWillTerminate:/_respring/respring/respringFromSource:`、`SBUIController respring/rebootNow`）
  とアプリの respring ボタンは KRW ロックを `tryLock` する non-blocking emergency restore を試みる。
  guardian 確立成功時は `KRW carrier selected: socket (kernelUsesMTE=0)`。**Fixes8 で 42-bit の ANE フォールバックを
  廃止**したため、guardian やソケット初期化に失敗した 42-bit 端末では ANE で動かず
  `ANE fallback disabled; socket carrier required: ...` のエラーで `run_exploit` / Start KRW が失敗する
  （`socketOptional=NO`、engine は ready にならない）。ただし **Inject ブートストラップの一時セッションだけは
  ANE を許可**（Fixes9: `krw_set_inject_phase` を `Kernel.m kernel_run` の `krw_init` 周囲だけ設定、
  `KRW carrier selected: ANE (inject phase; fallback allowed)`、persistent engine はフラグ NO のまま。
  Fixes10 で inject-phase early-return の `selectRuntimePrimitives` 前に `socketCompatible`/`socketOptional` を
  NO にし、`isPrimitiveActive` と `krw_info()` の slide が Inject 中も有効になるよう修正、
  `KRW inject phase carrier ready: ANE, socketCompatible=0, slide=0x...` をログ）。
  **Inject でブリッジ・dead-man チャネル・
  `/private/var` sandbox extension を用意してから Start KRW / run_exploit すること**。iPhone 17 MTE と 39-bit の
  socket 経路は維持（39-bit のみ従来の optional ANE フォールバックが残る）。
  **Fixes8 Guardian AF_UNIX bind EPERM 対策**: `/private/var/tmp` への unix socket bind が EPERM になるため、
  (A) jinsb がコンテナ tmp（`NSTemporaryDirectory()`、短縮名 `g<pid><seq>.sock`）/Library/Caches/tmp に bind して
  SpringBoard が connect、(B) SpringBoard が `/private/var/tmp`/Library/Caches/コンテナ tmp に bind+listen して
  jinsb が connect、を順に試す。各段階の path・ret・errno・SpringBoard errno（`__error`）をログに出し、全失敗時は
  エラー文字列に列挙する。state/carrier page/log ファイルは従来どおり `/private/var/tmp`（SpringBoard open/mmap
  成功をログ）。**Fixes8 Start KRW UI**: `_krwStarting` は `engine_start` 直後に解除し、`attach_game` は 8 秒上限
  （process list の毎ステップで stop 要求を確認）で後追い実行するため STARTING のまま固まらず Stop KRW も
  ブロックしない。タイムアウトは `attach_game: auto-attach skipped (process listing timed out after 8.0 s ...)`、
  後から MCP `attach` で手動アタッチ可能。**Fixes8 背景 footprint**: BackgroundKeeper の 20 秒ごとの
  `endBackgroundTask`/`beginBackgroundTask` 再取得をやめ、1 回だけ開始して expiration handler はログのみ、
  次の `didEnterBackground` で必要なら再開始する（`background task started once` / `background task expired ...
  single-task policy, no periodic renew`）。3 秒 tick は `@autoreleasepool` でラップ。
  **Fixes7 バックグラウンド維持（位置情報）**: `UIBackgroundModes` に `location`（+ audio fallback）、日本語の
  `NSLocationWhenInUseUsageDescription` / `NSLocationAlwaysAndWhenInUseUsageDescription` を追加。KRW セッション中だけ
  CoreLocation keeper が動き、初回は `requestAlwaysAuthorization`（ログ
  `[KEEPALIVE] location permission needed ... 位置情報の許可が必要です`）、`allowsBackgroundLocationUpdates=YES`、
  `pausesLocationUpdatesAutomatically=NO`、`showsBackgroundLocationIndicator=YES`、km 精度・50m filter、
  `startUpdatingLocation`。`didChangeAuthorization` / `didUpdateLocations` / `didFailWithError` を
  `[KEEPALIVE] location ...` としてログ。権限拒否/制限/位置情報オフ、または 12 秒更新が来ない Wi-Fi-only iPad では
  無音 `AVAudioPlayer` ループに自動フォールバックする。設定（歯車）に「バックグラウンド維持」
  （位置情報（推奨）/オーディオ/なし、既定 位置情報、NSUserDefaults `backgroundKeeperMode`）を追加。
  keepalive は 3 秒毎に RBS/BKS assertion の `isValid` を確認・再取得（`[BRIDGE] keep-alive: reacquired`）、
  `beginBackgroundTask` を 20 秒毎に更新。background/foreground・memory warning・SIGTERM/applicationWillTerminate・
  致命的シグナル（write のみ、Documents/jinsb_log.txt）・footprint をログし、`engine_status.background` に
  現在の mode/auth/locationActive/audioActive/updates/keepaliveValid/footprintMB を出す。Stop KRW / Inject / 終了で停止。
- HUD 描画（twin クラス、`CAShapeLayer`/`CATextLayer` のリモート生成、ポンプ経由のプロパティ設定）と
  タッチ貫通、スクリーンショットの実機動作は未確認。SpringBoard のメインスレッド負荷や描画性能は未計測。
- 汎用 HUD（`hud_*`）は UIKit/QuartzCore のレイヤー描画（`CAShapeLayer`/`CATextLayer`）です。WKWebView は
  EspDemo の `canvas` モード（SpringBoard での WebKit dlopen・WebContent・評価 API の実機動作は未確認、
  6 秒で title が取れなければ `layers` に自動フォールバック）でのみ使用します。
- `eval_js` はアプリ内 JSC の簡易評価（SpringBoard オブジェクトへのアクセスや `h5gg.*` 互換 API はなし）。
  timeout した評価スレッドは停止できないためバックグラウンドで残ることがあります（テスト用途向け）。
- **EspDemo の実機 FPS / draw_ms / canvas の WebKit 利用可否は未計測**（実機なし）。
  すべてのモードを実機で比較した結果は [ESPDEMO.md](ESPDEMO.md) の計測表に記入してください。`scene` は
  **未実装（調査のみ）** です（要求すると `ok:false, unimplemented:true, investigation:true, implemented:false` を返し、
  何も描画しません。実装に必要な追加 API は ESPDEMO.md と TOUCH_PASSTHROUGH.md 参照）。初回実機テストの
  タッチ貫通不完全（canvas/image 全面吸収、layers 描画部分のみ吸収）は `AXUIPassiveWindow` 優先 + リモート
  `hitTest:` 強制 nil + 再帰的 `userInteractionEnabled=NO` に修正済みです（詳細 [TOUCH_PASSTHROUGH.md](TOUCH_PASSTHROUGH.md)）。
- macos-15-intel（Xcode 16.4 / 26.3、SDK 26.2）は deployment target を SDK に合わせて下げるワークフロー
  設定にしていますが、コードが iOS 26.2 SDK で通るかは未確認で、このセッションではランナーが取得
  できませんでした（queued のまま）。`macos-26`（arm64）も同様に未確認。`xcode-27` は今回取得成功
  （Xcode 27.3 / iOS 27.3 SDK）。既定はキューが安定して速い `macos-26-intel` にしています
  （`workflow_dispatch` で切替可）。
- GPL-3.0: 新規ファイル（MCP.m / MemoryEngine.m / pm_walk.c / hud_stage.c / OverlayHUD.m / EspDemo.m）は
  krw-engine-v2 v3-clean（GPL-3.0、Terminus / KRW Engine 由来）からの移植を含みます。jinsb 本体の
  GPL-3.0 と各 tweak のライセンスを維持しています。

## 実機確認チェックリスト（オーナー記入用）

- [x] CI run URL: https://github.com/shafuneko/jinsb/actions/runs/52956526856 （branch `mem-fast` commit `f55012a`、42-bit socket carrier + mem_bench）
- [x] IPA SHA256: `372e22de79ae58f42411bc09938cefaa0bec5b4c92b42ccf4e40d4751f148921` / `lipo -archs`: `arm64e unknown(16777228,12)`（fat cpusubtypes `[2, 12]`）
- [ ] 署名・直接インストール成功（arm64e / arm64e.x1 保持、LiveContainer 不使用）
- [ ] 起動時の `[mcp] server listening ...` と Log タブの URL/token 表示
- [ ] `initialize` / `ping` / `tools/list`（43 tools）/ `jinsb_status` / `get_logs`
- [ ] Inject（UI または `run_action inject`）と `bootstrap.ready` / `offsets_found` / `last_failure` の記録
- [ ] サイドロードツールのメモリ制限バイパス系機能を OFF にして Inject（ON だと Jetsam になることがある）。`[INJ]`/`[KS]`/`[K]` ログと footprint を記録
- [ ] `eval_js`（結果・例外・timeout）
- [ ] `overlay_show` / `hud_*` / `hud_commit` / `hud_status` / `screenshot` の目視確認とタッチ貫通
- [ ] `run_exploit` / `engine_status` / `list_processes` / `attach` / `list_regions` / `read_memory` / `get_value` / `scan_number` / `get_results`
- [ ] `mem_bench`（または `run_action mem_bench`）の数値（carrier=socket、readMemory64<10ms、scan 数 MB/s）を記録
- [ ] `write_gate {enabled:true}` セルフテストと `set_value`
- [ ] EspDemo: `esp_demo` を `canvas` / `layers` / `image` で各 10 秒動かし、`[espdemo]` ログと `esp_demo_status` の FPS / draw_ms を ESPDEMO.md の表へ記入
- [ ] EspDemo: オーバーレイ表示中に下のアプリ/ゲームのタップ・スクロールが効くこと（`esp_demo_status.window.hitTestRemoteNil` / `isAXUIPassiveWindow` / `forcedHitTestNil`、`[espdemo] passthrough verify:` ログ）と `screenshot` の見た目を確認
- [ ] Log タブ **Start KRW**（Game 起動中 → 自動 attach で `attachedName=Game`、実行中 `Starting...` と多重起動拒否、失敗時アラート/ログ）と **Stop KRW** / `stop_exploit` 後に `krw_deinit=0` を確認（パニックなし）

---

## 追加（branch `esp`, 2026-12-31）: 永続スクリプトエンジン・汎用 mem/overlay API・接近禁止のログ軽量化

詳細は [ESP.md](ESP.md)。要点:

- **新ツール 4 つ（計 40 tools）**: `script_load`, `script_eval`, `script_status`, `script_stop`。
  - `script_load {source|code|script | url, name|id, title?, enabled?/start?, install? (既定 true), version?, prefs?, description?, author?}`:
    永続 Script.m エンジンで JS を即時ロード/差し替え。既定 id は `com.34306.knivesesp`。install=true なら
    Sources のインストール済みパッケージにも保存（Tweaks タブに出る・再起動後も有効）。`install:false` は実行時のみ。
    トップレベル評価が例外を投げた場合は `ok:false` + `error`（壊れたインスタンスは停止し、インストールしたパッケージの
    スイッチは OFF に戻す）。Sources からの更新で実行中スクリプトの再ロードに失敗した場合も同様にスイッチを OFF にしてログする。
  - `script_eval {code, name?|id?}`: 既存の永続 JSContext で評価（`name` 省略時は永続 `console`）。fresh JSContext の
    `eval_js` と違い、`mem` / `overlay` とスクリプトのグローバル（例 `espStatus()`）が使える。
  - `script_status {}`: スクリプト一覧（enabled/active/running, script_bytes, hooks/fixed/timers/switches, lastError, startedAt, mcp）と
    `overlay` の状態（shown/ready/htmlMode/owner/title/fps/draw_ms/ops/pushes/dropped/send_ewma_ms/viewport/orientation/window 検証、
    および ProMotion 用の `maximumFramesPerSecond`, `preferredFrameRateRange`（min/max/preferred/applied）, `targetFps`,
    `drawFps`）。`orientation` にも `maximumFramesPerSecond` が入る（例: iPad13,4 は 120）。
  - `script_stop {name|id, uninstall?}`: 停止（JSContext 破棄・タイマー cancel・`always()` 復元・owner なら overlay 非表示）。
- **スクリプト API 追加**:
  - `mem.engineReady() / attachedPid() / attachedName() / pid(name) / module(pid, name) / status() /
    u8,u16,u32,s32,u64,s64,f32,f64(pid,addr) / vec3f(pid,addr) / readBytes(pid,addr,len) / readHex(pid,addr,len) / readCString(pid,addr,maxLen)`。
    read-only（書き込み API なし）、`jinsb_engine_read_fast` 経由、**per-read ログなし**。
    読み取り系と `module`/`moduleBase` は **MCP で attach 済みの pid のみ**許可（別 pid は null / 0 を返す）。
    ユーザーメモリ空間（0x1000..0x7fffffffff）のみ、1 回の読み取りは最大 512 KiB（`readBytes` は 64 KiB）。
  - `overlay.show() / hide() / reset() / shown() / draw(scene) / loadHTML(html) / eval(js) / title() / orientation() / status()`。
    内蔵レンダラは `{rotation, targetFps?, ops:[rect/corners/line/poly/circle/text]}` を論理正立座標で描画し、`rotation` で
    portrait キャンバスへ回転（90/270/180/0）。`AXUIPassiveWindow` + タッチ貫通 + safe-area inset 無効化。
    **ProMotion / 120Hz（fixes7 hotfix で安全化）**: Info.plist `CADisableMinimumFrameDurationOnPhone=YES`。
    fixes7 の初回ビルドは SpringBoard のメソッド列挙（`class_copyMethodList`）と private/bool セッター
    （`_setPreferredFrameRateRange:`、WKWebView configuration/preferences 等）を試み、iPad13,4 / 24B119 で
    **KnivesESP を ON にすると SpringBoard が respring する**回帰を起こしたため、これらをコードごと削除した。
    現在の ScriptCanvas は **公開 `setPreferredFrameRateRange:` のみ**を、対象 view（overlay window/root/WKWebView/
    scrollView）の `respondsToSelector:` が YES の場合だけ remote objc_msgSend のレジスタフレーム（v0/v1/v2 に
    3 float）で送る。存在しなければ何も送らず `applied=0`。selector の推測・列挙・private/bool/preferences 呼び出しは
    一切行わない。`overlay.status().preferredFrameRateRange` は `{min,max,preferred,applied,selector}`、
    ログは `[scriptcanvas] WKWebView created ... frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d`
    の 1 行だけ。fixes6 の実機では全 view で公開セッターが false（applied=0）だった。
    renderer JS は rAF をディスプレイレートのまま回し、新しい scene が来たフレームだけ（`dirty`）かつ
    `scene.targetFps` の間隔を満たす時に描画する（未変化フレームは canvas を保持してスキップ）。`document.title` は
    `fps`（実測 rAF）, `dfps`（実測描画）, `tfps`（適用 target）を含む。実機確認は `overlay.status()` の
    `fps`/`drawFps`/`targetFps`/`maximumFramesPerSecond`/`preferredFrameRateRange`。
- **KnivesESP スクリプト**: `com.34306.knivesesp`（built-in source に `auto:true` で同梱、スイッチ既定 OFF）。
  `tweak.js` は `space.entities`/`space.avatars` 列挙、カメラ/W2S、IEntity 座標、_skeleton ボーン、is_in_team 味方/敵、
  bot 型/フラグ、枠/ボーン/HPバー/上中央スナップライン/色/統計/進捗、`demo` データを実装。
  v1.1.0: `renderFps`（自動/60/90/120、端末の最大リフレッシュレートで cap、**既定 60**）と `updateHz`（5〜120、既定 30、
  スライダーも 5〜120）を追加。`espStatus().render` に `fps`/`drawFps`/`targetFps`/`requestedFps`/`maximumFramesPerSecond`、
  `espStatus().loop` に `requestedHz`/`actualHz`/`ms`、`espStatus().diag` に reads/tick・skelReads・requested/actual Hz、
  `espStatus().engine` に carrier（socket / ane+bulk）を出す。5 秒ログに `reqHz=` / `loop=` / `reads=` / `skel=` / `carrier=`。
  `script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}` でデバッグ、`espSetConfig({...})` / `espDemo(true)` で実行時切替。
  更新は `script_load {url|source,...}` か Sources（`esp-repo/` の repo.json）。IPA 再インストール不要。
- **ログ軽量化**:
  - `read_memory` / `get_value` の per-call `[mng]` ログを削除。`mem.*` / `jinsb_engine_read_fast` はログなし。
  - MCP `tools/call` ログは既定で抑止（成功は debug のみ、エラーは 1 秒 1 行に集約）。`jinsb_status.mcp` に `toolCalls/toolErrors`。
  - `AppLog`: リングバッファ即時 + ファイルは 0.35 秒ごとの背景バッチ（クラッシュ安全行 `[INJ]/===/[HOOK]/[K]/[mng] WARNING` は即時 fsync）、
    Log タブ通知は 4 Hz に間引き、`NSLog` は debug のみ。上限超過は drop カウント。
  - レベル: `0 quiet`（クリティカル行のみ）/ `1 info`（既定）/ `2 debug`。`run_action {"action":"loglevel","level":"quiet|info|debug"}`
    または `0|1|2`。`jinsb_status.log` / `get_logs` に level/dropped/pending。
  - `engine_status.timings` に `readMemoryCalls/readMemoryFailures/getValueCalls/getValueFailures/fastReadCalls/fastReadFailures/fastReadBytes`。
  - 実機確認: 既定 info で ESP 動作中に `get_logs` へ読み取りログが流れないこと、`run_action loglevel debug` で出ること、
    `engine_status.timings.fastReadCalls` が増えること、Log タブが更新されること、`get_logs {"file":"jinsb_log.txt"}` に
    バッチ書き込みされていること、を確認する。

## 追加（Fixes11, 2026-12-31）: native ScriptCanvas / KnivesESP v1.1.9 / captureProtection

- **ScriptCanvas renderer は native（WKWebView 不使用）**: jinsb の CoreGraphics が
  `/private/var/tmp/jinsb_canvas_<pid>_<n>.bin`（3 スロット MAP_SHARED）へ描画し、SpringBoard の CALayer が
  `CGBitmapContextCreateImage` の CGImage を `contents` に表示。SpringBoard の CADisplayLink
  （`ScriptCanvasRootView.sc_displayTick:`）が frame を刻み、公開 `setPreferredFrameRateRange:` だけで
  `CAFrameRateRange`（60..maximumFramesPerSecond, preferred=scene.targetFps）を設定する。CADisplayLink が
  使えない/止まった場合は jinsb 側 60 Hz timer にフォールバック（`driver=timer`）。
  `overlay.draw(scene)` は従来の `{rotation, targetFps, ops:[...]}` JSON をそのまま受け付け、新 scene 到着時のみ
  `targetFps` 間隔で再描画。ops は `line/poly/rect/corners/circle(fill 対応)/text(align/weight/mono/shadow/maxw)/dash/rgba`。
  `overlay.loadHTML` / `overlay.eval` は互換のため残しているが native では no-op（ログに明示）。
  `overlay.status()` は `mode=renderer=native`, `rendererMode`, `driver`, `fps`, `drawFps`, `targetFps`,
  `maximumFramesPerSecond`, `preferredFrameRateRange{min,max,preferred,applied,selector}`, `draw_ms`, `ops`,
  `renderRotation`, `viewport`, `window{layerId,webviewId:"0x0",renderer:"native"}`, 旧 backpressure 診断、
  `captureProtection`, `captureProtected`, `captureMethod`, `captureCandidates`, `recording`, `recordMode`,
  `hiddenForRecording`, `visible` を返す。`overlay.title()` は旧 `rdy=1;fps=..;dfps=..;tfps=..;draw=..;ops=..;rot=..;vw=..;vh=..;dpr=..;vvo=0,0;vvh=..;mode=native;driver=..`。
- **KnivesESP v1.1.9 prefs**: `lineWidth`（0.5〜3、既定 1）、`showHeadMarker`（既定 ON）、`headFill`（既定 OFF）、
  `headColor`（既定 `#FF3B30`）、`showBones`（既定 OFF）、`captureProtection`（`通常（スクショ・録画に映る）` 既定 /
  `保護（スクショ・画面録画に映らない）`）。NOTE 日本語説明あり。
- **頭マーカー**: ボーンと独立。`showBones=false` は軽量 head-only（骨格チェーンを解決し、bone binfo→name record を
  スキャンして最初の head 系ボーンで早期停止、rig 単位で head/neck index をキャッシュ、新規 rig は 250 ms レート制限、
  頭 local 12B を 15〜20 Hz のみ読み、head が無い時だけ neck+0.22m 推定）。box は身長ベース fallback。
  `showBones=true` は全 15 関節/棒人間/タイト枠/実頭。réal head が取れない場合は box 上端フォールバック。
  診断は `espStatus().diag.headOnlyMode/headReadsAvg/headOnlyReads/headOnlyRefreshes`。
- **読みゲート**: `showHpBar` OFF で health/max_health を読まず、`showNames` OFF で name/ai_config_name/role_id/
  head_url/is_dying と instance `ori_name` を読まず、`useTeamPalette` OFF で faction を読まない。不要なら prop chain/
  class map は構築しない（`propStats.wanted` / `attrKeys` で確認可）。props/HP/名前/陣営・骨/頭は
  `onScreenMargin`/`maxDistance`/`hideBots`/`showTeam`/`maxEntities` を通った描画候補のみ。
  `showBones=false && showHeadMarker=false` は骨/頭読み 0。設定変更は次 tick から即反映。
- **画面キャプチャ保護（captureProtection）**: JS が毎 tick `overlay.setCaptureProtection(mode)` を呼ぶ。
  保護モードでは SpringBoard 上で `_UISecureWindow` と UIWindow/UIView/UIWindowScene/CALayer の
  secure/capture/protect/snapshot/record 候補セレクタを `respondsToSelector:` で調査し
  `[scriptcanvas] capture protection candidates: ...` をログ。安全な BOOL setter（`_setSecure:` 等）を
  respondsToSelector ガード + @try で試し、getter 検証が無い/失敗時は `isSecureTextEntry=YES` の UITextField を
  overlay root に追加して `becomeFirstResponder`（公開フォールバック）。適用方式は `captureMethod` に出る
  （例: `UIWindow._setSecure:(verified=0)+secureUITextField`, `secureUITextField`, `none (fallback: normal rendering)`）。
  `captureProtection` を通常に戻すと setter を NO に戻し secure field を除去。`UIScreen.isCaptured` による
  録画中の自動非表示（旧 recordMode 案）は prefs/JS からは使用しない（native API と `recording` 診断のみ残置）。
- **確認コマンド**: `node tools/test_knivesesp.js`（249 PASS）、`espStatus()` / `overlay.status()` で
  `capture`, `diag`, `config`, `render` を確認。詳細は [ESP_FIXES11.md](ESP_FIXES11.md)。

## 追加（Fixes12, 2026-12-31）: Retina/高速化/検知修正/captureProtection 実効化/KnivesESP v1.1.10 prefs 整理

- **画質・速度**: ScriptCanvas は `UIScreen.mainScreen.scale`（iPad 2.0 / iPhone 3.0）で描画（`gRenderScale`、buffer/CTM、
  `CALayer.contentsScale`、`viewport.dpr=2.00`）。共有メモリ各 slot を永続ゼロコピー CGImage
  (`CGDataProviderCreateWithData` + `CGImageCreate`) にし、毎フレームは `setContents:` 1 回の remote 呼び出しに削減
  （legacy copy fallback あり）。CTFont/CTLine キャッシュ、memset clear、`overlay.status().native` に
  `renderScale/pixelWidth/Height/presentMode/remoteCallsPerFrame/drawMs/clearMs/renderMs/presentMs/sceneParseMs/textCache`、
  `espStatus().render.native/jsBuildMs/jsDrawMs` を追加。
- **新規敵検知**: `entityStaticUpdate` は未解決/新規（初回 3 秒）を 250ms 間隔、`entityResolveModel` も 250ms 再試行。
  `espStatus().detect {pending,unresolved,resolved,delayAvgMs,delayMaxMs,lastDelayMs}` と各 entity の `resolveDelayMs`。
  一時 HP=0 は 300ms 安定 0 かつ age>=1s まで alive/drawn、HP 正で復帰。
- **captureProtection**: `auto` は `_setSecure:` 等に加えて必ず全画面 secure UITextField（isSecureTextEntry + 空 inputView +
  firstResponder + タッチ無効）を追加し overlay root layer を secure field canvas layer 配下へ再構成。
  `captureProtectionMethod` (auto/window/layersecure/textfield/filters/all) を
  `espSetConfig({captureProtectionMethod:'filters'})` で切替可、`filters` は `CALayer.filters=[@"secure"]`。
  runtime probe は UIWindow/UIView/UIWindowScene/CALayer/UIApplication/UIViewController/FBScene に拡張し
  `captureCandidates`/ステップログへ出力。status に `captureMethodHint/captureReparented/captureTextField`。
- **KnivesESP v1.1.10**: prefs を 9 セクション（【概要】【基本表示】【頭・ボーン】【HP・名前・距離】【対象】【色】
  【統計・進捗】【性能】【キャプチャ】）に整理し NOTE を圧縮。30 キー・既定値は維持。`esp-repo` と
  `default_source.json` を 1.1.10 に更新。
- **Sources/script_load 即時反映**: `script_load` は installed package の prefs/version/name/description/author を同期
  （明示 `prefs`/`package`/`meta`、パッケージ JSON URL、または `.js` URL の同ディレクトリ `package.json` を自動取得）。
  ログ `[JS <id>] script_load synced Sources package ... prefs=N`、`[SOURCES] stored ... prefs=N`。
  Remote Source: `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo`（または jsDelivr
  `https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo`）を Sources に追加 → KnivesESP を UPDATE すると
  script と設定 UI が同時に最新になる。詳細は [ESP_FIXES12.md](ESP_FIXES12.md)。

## 追加（Fixes14, 2026-12-31）: 描画位置・captureProtection secure UITextField・stale Game attach・driver

- **描画位置**: `sc_render_scene` の基底 y-flip translate を `gBufH`（device pixels）に修正（rot/dpr 対応）。
- **captureProtection**: `captureProtectionMethod` prefs（自動/textfield/textfield_fr/textfield_reparent/filters/all）。
  全画面透明 alpha=1 secure field + 空 inputView + 任意 firstResponder、textfield_reparent は window.layer を
  secure canvas 配下へ移し解除で復元。status に captureFirstResponder/captureFieldAlpha/captureFieldInfo/
  captureHierarchy/captureWindowLayerReparented/captureCandidates。自動（既定）は通常描画フォールバック。
- **stale Game attach**: attached pid を allproc で検証し、stale クリア＋background auto re-attach Game。
  Start KRW は実行中でも stale なら自動 re-attach、生存 Game は Re-attach Game ダイアログ。MCP attach name=Game は
  attach_game、run_exploit/run_action は自動 attach、`reattach_game` action 追加。
- **driver**: CADisplayLink は transient stall で恒久 timer に落ちず専用 render queue で再作成。timer は最終手段で
  device max Hz・render queue 上・2 秒ごとに CADisplayLink 復帰試行。status/native に driver/displayLink/recreates/
  lastTickAgeMs/overheadMs 等、ESP ログに drv/dl/draw 内訳。
- KnivesESP **v1.1.12**（esp-repo 同期、captureProtectionMethod pref 追加、31 keys）。詳細は
  [ESP_FIXES14.md](ESP_FIXES14.md)。

## 追加（Fixes15, 2026-12-31）: KRW待機ゲート（KnivesESP v1.1.13 / Sources配信）

- KnivesESP は KRW セッション開始まで完全休止: `!cfg.demo && !mem.engineReady()` の間は overlay 非表示、
  読み取り・描画・ログなし、5Hz で engineReady をポーリング。開始検知で
  `[KnivesESP] KRW session ready: starting ESP` → 通常 updateHz で自動再開。Stop KRW で再休止・非表示。
  demo=true は KRW 不要で即開始。起動時/onSwitch も KRW 前は overlay.show しない。
- `package.json` v1.1.13（prefs キーは不変、概要 NOTE に KRW 待機説明を追記）。
  `esp-repo` は `packages/com.34306.knivesesp-1.1.13.json` を配信。Sources URL
  `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo`（または jsDelivr
  `https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo`）を更新して KnivesESP を UPDATE すれば IPA 不要で反映。
  詳細は [ESP_FIXES15.md](ESP_FIXES15.md)。

## 追加（Fixes16, 2026-12-31）: captureProtection 候補マトリクス / 検知欠落 recovery（KnivesESP v1.1.14）

- **ScriptCanvas captureProtection（ネイティブ・新 IPA が必要）**: `captureProtectionMethod`（自動 + textfield /
  textfield_fr / textfield_key / textfield_reparent / textfield_root_reparent / textfield_sublayer / textfield_subview /
  textfield_pixel / textfield_behind / textfield_multi / window_mask / filters / all / window / layersecure）を実装。
  `auto` は安全フォールバックの通常描画のまま。全候補は secure UITextField（`isSecureTextEntry=YES`, alpha=1, hidden=NO,
  clear 背景/文字/tint, 非空 text, 空 inputView, 非操作）を軸に、全面/1x1/複数、前面/背面、window/root の既知 secure canvas
  階層、キャンバス layer の secure canvas/field layer/subview 移設、`window.layer.mask` を構成。適用は undo 優先・例外/guard
  付きで、解除時は層/mask/filters/field/firstResponder/key window を復元して `capture step: restore: ok=1 ...` を出す。
  `overlay.status()` / `espStatus().capture` で `captureMethod`, `captureMethodHint`, `captureProtectionMethod`,
  `captureConfigured`, `captureProtected`, `captureVerified`(常に false), `captureNote`, `captureFirstResponder`,
  `captureWindowKey`, `captureFieldAlpha/Hidden/Frame/Count/TextLen/InputViewEmpty/Mode/Info`, `captureHierarchy`,
  `captureLayerReparentKind`, `captureWindowLayerReparented/RootLayerReparented/CanvasReparented`, `captureMask/MaskApplied`,
  `captureFilters/WindowSetter/LayerSetter`, `captureRestore`, `captureCandidates` を確認できる。
  `captureProtected` は構成情報（実証ではない）。夜の実機で iPad 画面録画＋スクショ＋物理表示の 3 点判定。
- **KnivesESP v1.1.14（JS・Sources/script_load で反映）**: 検知崩落 recovery（直近 resolved >=4 → 現在 <=2 / pending+unresolved
  のみ、self/py/cam living）で candidate/dict/key キャッシュと space slots/pointers を再スキャンし、`gatherCandidates()` を
  その場で再実行。戻れば同一 tick で継続、戻らなければ 1.6 秒クールダウン＋指数バックオフ（上限 4 秒、20 秒 window）で再試行。
  ログ `[KnivesESP] candidate collapse: avatars X -> Y, forcing space/dict rescan` / `candidate recovery: ...`。
  `dictEntries` は 2 秒 TTL（異常ヘッダ 250ms）＋`scanSeq` で candidateCache を再構築、`updateSpace` は NULL slot で stale
  pointer を保持しない。`espStatus().detect` に `recoveryCount`, `recoveryAttempts`, `recoveryFailedAttempts`,
  `recoveryPending`, `lastRecoveryReason`, `lastRecoveryResult`, `nextRecoveryInMs`, `prevAvatars`, `lastAvatars`,
  `lastHealthyAvatars` 等、`espStatus().py` に dict entries（avatars/entities/lookup/robots）と cache サイズ・TTL を追加。
  5 秒ログに `avRecover=/prevAv=/avDict=/entDict=/avRecoverWhy=`。prefs は v1.1.14（既存 31 キー維持、
  `captureProtectionMethod` options 拡張、NOTE 更新）。`esp-repo` は `packages/com.34306.knivesesp-1.1.14.json` を配信。
  詳細・夜の実機検証手順は [ESP_FIXES16.md](ESP_FIXES16.md)。

## 追加（Fixes17, 2026-12-31）: 背景描画復旧 — silent CADisplayLink → timer fallback / JS recovery 悪循環防止（KnivesESP v1.1.15）

- **原因**: fixes14 の driver 改修で、CADisplayLink が silent の時は recreate を繰り返し creation 失敗 3 回まで timer に
  落ちなかった。ゲーム前面・jinsb バックグラウンドでは CADisplayLink が一度も tick せず（`gTotalTicks=0`）、
  `displayLinkCreates/Recreates` が増え続ける一方で描画 0。さらに JS が native 未 tick 状態（fps=0, ops=0,
  lastTickAgeMs=-1, 初期 renderRotation=0）を stale rotation と誤判定して `recoverOverlay` を 1.5 秒ごとに連発し、
  native 再構築の悪循環になっていた。
- **native（新 IPA が必要）**: `sc_check_driver_health()` は silent 判定（起動後 1.0 秒 tick なし / 最終 tick から 1.0 秒）で
  **1 回だけ recreate**、それでも silent なら `sc_use_timer_driver(@"CADisplayLink silent (background?)")` で専用
  高優先度レンダーキューの timer driver に即移行（3 回失敗待ちを廃止、overlay rebuild なし）。timer driver 中は約 5 秒ごとに
  CADisplayLink を probe するが、**probe 作成で timer を cancel/破棄せず**、probe が実際に tick した時だけ timer を止めて
  CADisplayLink に戻す（`display driver recovered: CADisplayLink ticking (probe ticks=N, timer stopped)`）。
  CADisplayLink は remote bridge で SpringBoard の main run loop と SpringBoard 側 `NSRunLoopCommonModes` 実オブジェクト
  （`dlsym` + 共有 scratch、無ければ `kCFRunLoopCommonModes`）に登録し、proxy addToRunLoop はフォールバック。
  `overlay.status()` に `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`, `lastLinkTickAgeMs`,
  `driverFallbackCount`, `driverRunloop` を追加。ログ: `display driver: CADisplayLink silent -> recreate (1/1 ...; timer
  fallback next if still silent)`、`display driver fallback: timer (CADisplayLink silent (background?))`、
  `display driver: fallback N Hz timer on dedicated render queue (timer keeps drawing; ...)`、`CADisplayLink probe created
  (...); timer keeps drawing`、`display driver recovered: CADisplayLink ticking (...)`。
- **KnivesESP v1.1.15（JS・Sources/script_load でも反映可）**: `nativeTickedFromStatus(os)` を追加し、
  `lastTickAgeMs >= 0`（または title fps>0）でなければ stale renderRotation recovery を発動しない。
  `recoverOverlay` に指数 backoff（1.5→3→6→12→15 秒、20 秒で streak リセット）と `recoverStreak` を追加。
  `espStatus().render` に `nativeStarted`, `displayLinkTicks`, `displayLinkProbe`, `displayLinkSilentRecreates`,
  `driverFallbackCount`, `driverRunloop`, `lastLinkTickAgeMs`、`espStatus().draw` に `recoverStreak`, `recoverBackoffMs`、
  5 秒ログに `dlTicks=/fb=/probe=` を追加。version 1.1.15、`esp-repo` は
  `packages/com.34306.knivesesp-1.1.15.json` を配信。ホストテスト **307 checks PASS**。詳細・実機確認手順は
  [ESP_FIXES17.md](ESP_FIXES17.md)。

## 追加（Fixes18, 2026-12-31）: Canvas(WKWebView) 復帰・読み取り非同期化・常に最新scene（KnivesESP v1.1.16 / TouchGuard合流）

- **背景**: fixes17 IPA 実機で `espStatus()`/`overlay.title()` は最新なのに表示レイヤーだけが古いフレームのまま
  （zero-copy persist CGImage の同一ポインタ `setContents:` が CA にキャッシュされたため）。オーナー方針
  「120より安定60、描画は Canvas(WKWebView) に戻す。メモリ参照は非同期にし描画には常に最新値」に従い、既定レンダラーを
  pre-fixes11 の **WKWebView Canvas** に復帰。native CoreGraphics renderer は実験用として残置
  （`overlay.setRendererMode('webview'|'native')` / `overlay.rendererMode()`、既定 `'webview'`）。
- **Canvas renderer（新 IPA が必要）**: SpringBoard の `AXUIPassiveWindow` -> `gRoot` に透過 WKWebView
  （`opaque=NO`, `userInteractionEnabled=NO`, scrollView `scrollEnabled/UI/pan` NO, `contentInsetAdjustmentBehavior=Never`,
  `insetsLayoutMarginsFromSafeArea=NO`, `contentInset=Zero`）を全面配置。`preferredFrameRateRange` は公開 setter で
  **60fps 固定キャップ**（`SC_CANVAS_MAX_FPS=60`）。HTML Canvas2D renderer（`ScriptCanvasHtml.m`）は rotations 90/270/180/0、
  DPR2/3、全 ops（line/poly/rect fill/corners/circle fill=headFill/text/dash/rgba/lineWidth）対応。`window.__frame(scene)` は
  `latestScene` を上書きするだけで、rAF は毎 due フレームに最新sceneを描画（dirty/queue なし、targetFps 60上限）。
  title は `rdy;fps;dfps;tfps;draw;ops;rot;vw;vh;dpr;vvo;vvh;seq;lhz;mode=webview;driver=rAF`。
- **非同期・最新sceneパイプライン**: JS 読み取りループは `updateHz`（既定60、5〜120）で読み・entity更新・scene構築。
  `overlay.draw` publish は最大60Hzに間引き（`updateHz>60` では `CANVAS_PUBLISH_MIN_MS=15`、間のsceneは pending 上書きし
  `publishCoalesced++`、`builtScenes++`/`publishedScenes++`、scene に `loopHz`）。native `sc_webview_draw_json` は
  `gLatestSceneJSON` 1個へ上書き保存（`gCoalesced++`）し、in-flight の `evaluateJavaScript` が1本なら送信せず return、
  空いていれば `window.__frame(json);` を1回だけ送信。completion で in-flight 解除＋最新 pending があれば
  `dispatch_async(rl_tweak_queue(), sc_webview_send_latest())` で最新1回だけ再送（`SC_SEND_TIMEOUT_S=0.5` timeout、
  `gWebViewGen` 世代ガード、teardown で reset）。古いsceneのキューは作らない。読み取り・描画は互いに待たない。
- **診断**: `overlay.status()`（mode=webview）は `mode`, `renderer`, `driver=rAF`, `driverReason`, `engine='latest-scene-coalesce'`,
  `fps`, `drawFps`, `targetFps`, `draw_ms`, `ops`, `renderRotation`, `renderScale`, `preferredFrameRateRange`, `pushes`,
  `sends`, `coalesced`, `sceneSeq`, `sentSeq`, `pending`, `inFlight`, `send_timeouts`, `dropped`, `last_scene_age_ms`,
  `last_send_ms`, `last_send_age_ms`, `send_rtt_ms`, `send_ewma_ms`, `last_scene_bytes`, `loopHz`, `title_age_ms`, `viewport`,
  `window`（webviewId）, `orientation`、record/capture 互換キーを返す。`espStatus().render` に `mode`/`engine`/`pushes`/`sends`/
  `coalesced`/`sceneSeq`/`sentSeq`/`pending`/`inFlight`/`lastSceneAgeMs`/`loopHz`/`sendRttMs`/`sendEwmaMs`/`lastSendMs`/
  `lastSendAgeMs`/`publishMaxHz`/`publishIntervalMs`/`builtScenes`/`publishedScenes`/`publishCoalesced`/`pendingPublish`/
  `lastPublishAgeMs`、`espStatus().draw` に `builtScenes`/`publishedScenes`/`publishCoalesced`/`publishMaxHz`、5秒ログに
  `mode= dfps= tfps= push= send= coal= seq= pend= flight= lage= lhz= present=` を追加。
- **KnivesESP v1.1.16**: `updateHz` 既定60（5〜120）、`renderFps` は Canvas で60上限（設定90/120も実効60）、【性能】NOTE 更新
  （Canvas60安定・更新レート既定60推奨・renderFps60上限・非同期/最新のみ）。fixes17 recovery 抑止/backoff、fixes16 capture/
  detect 維持。`esp-repo` は `packages/com.34306.knivesesp-1.1.16.json`。
- **TouchGuard 合流**: 同一 IPA に ESP(Canvas) と TouchGuard を同梱。ESP は `AXUIPassiveWindow` の別ウィンドウで
  `userInteractionEnabled=NO`/scrollView・WKWebView 操作無効/hitTest nil を維持し、TouchGuard のタッチ吸収と共存。
  詳細・実機確認手順は [ESP_FIXES18.md](ESP_FIXES18.md)。
## 追加（上流 jinsb 2.6.0 マージ, 2027-01-01）: Sources 検索/Update All/64MB・setPref・KeepRunning・resident engine（built-in のみ）

- `esp` に upstream tag `2.6.0`（`388ee8c`、2.3.0 `31eaece` から 25 commits）を merge commit
  `2f96aa4`（parents `95b7b3d` + `388ee8c`）で取り込み。競合 10 ファイルを解消し、AppEngine 再生成・
  `default_source.json` / `esp-repo` / `stay.json` 再生成・workflow の `make_stay.py` と Release ノート更新を実施。
- 上流新機能: Sources 検索（全 source / 単一 / installed Tweaks）・Updates / Update All・64MB index・共有メニュー、
  `setPref()` / `traffic()` / `post()` script API、Shortcuts「Change Tweak Setting」、Tweaks の On/Off 整理、
  LastCall クラッシュ記録、KeepRunning（「Keep the tweaks running」等、既定 OFF）、SpringBoard resident engine
  （`resident.js` / `stay.json`）を採用。
- **fork 方針（KnivesESP / MCP 永続エンジン）**: resident は `stay.js` を持つ built-in tweak（2nd, NetHUD, ClipLog,
  RealActionButton, Themes）のみ。KnivesESP / Sources / MCP `script_load` の source script は `mem.*` / `overlay.*` /
  ScriptCanvas / `script_load/eval/status/stop` / live reload を使うため jinsb の永続エンジンに残し、resident.js には
  ルーティングしない。Sources 更新は実行中の source script を `script_reload` で即時更新し、app script / resident は
  上流の waiting 表示を使う。`kernel_busy()` は永続 KRW セッションも busy 扱い（KeepRunning と socket carrier の
  競合防止）。MCP `run_action inject` / `respring` も KeepRunning の record / `last_call_stop` を更新する。
- `jinsb_status.app` に `base` / `fork` を追加（起動ログにも `base: upstream jinsb 2.6.0 (388ee8c) + fork fixes17 ...`）。
- 詳細（ファイル別競合解消、採用/不採用理由、リスク、夜の実機チェックリスト、TouchGuard 等他ブランチとの整合）は
  [ESP_UPSTREAM_260.md](ESP_UPSTREAM_260.md)。CI は merge-only の
  <https://github.com/shafuneko/jinsb/actions/runs/53142712050> および fixes18 込みの
  <https://github.com/shafuneko/jinsb/actions/runs/53141980335> が `success`、Release `mcp-overlay-latest` の IPA は
  4,085,156 bytes / SHA256 `ee0d7925a429e9700dd20162d10e239ef7f8aa7b842451251c2a623465e5e99d`。

## 追加（Fixes19, 2026-12-31）: Canvas scene 送信の完了待ち廃止・約2秒周期0.5秒停止の修正（KnivesESP v1.1.17）

- **原因（実機 fixes18 / KnivesESP 1.1.16、iPad13,4）**: `overlay.status()` は `mode=webview`, `fps≈60`, `loopHz≈60/120`,
  `pushes` 増加なのに **`send_timeouts` が増え続け**（75→103）、`window.__frame` の到着が **約2.1秒ごとに約500ms 途切れる**
  （recvGaps 541/517/499ms、rAF は 60fps 継続）。原因は fixes18 `sc_webview_send_latest()` が
  `evaluateJavaScript:completionHandler:` の完了を `gSendInFlight` で待ち、遅延時に `SC_SEND_TIMEOUT_S=0.5` まで次 scene を
  送らなかったこと。MCP JS ホットフィックス（`overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')` 直送）で
  500ms ギャップが消えることを確認済み。
- **native 修正（新 IPA が必要）**: `gSendInFlight`/`gSendStartedAt`/`SC_SEND_TIMEOUT_S`/completion block を削除し、
  最新 pending scene 1個（`gLatestSceneJSON` 上書き、`gCoalesced++`）を **`evaluateJavaScript:code completionHandler:nil`** で
  **最大60Hz（`SC_CANVAS_SEND_MIN_MS=15`）** に送信。15ms 以上経過なら即時、未満なら `dispatch_after` を `rl_tweak_queue()` に
  予約し（`gFlushScheduled`/`gSceneDelayed++`/`gFlushSerial` serial ガード、早着時は残り時間で再予約）、その間の新 scene は
  pending 上書き coalesce。古い scene のキューは持たない。teardown/reset で flush serial を進めて無効化。
  `overlay.status()`（mode=webview）: `sendEngine="latest-60hz-nil-completion"`, `sendMinIntervalMs=15`, `scheduled`,
  `delayedSends`, `inFlight=false`（常時）, `send_timeouts=0`（互換キー、増えない）、`pushes`（draw_json 受理）,
  `sends`（evaluateJavaScript 呼び出し）, `coalesced`（送信前上書き）, `sceneSeq`/`sentSeq`, `pending`,
  `last_scene_age_ms`, `last_send_ms`/`send_ewma_ms`（同期呼び出し時間）, `last_send_age_ms`, `send_rtt_ms=0`（互換）,
  `loopHz`, `captureProtection` 等維持。
- **KnivesESP v1.1.17**: `isWebviewRenderer()` は `recordInfo.renderer/mode` を優先し、起動直後など未取得時は
  `overlay.status()` から `mode`/`renderer`/`sendEngine` を取得して判定（取れなければ `overlay.draw` fallback）。
  `publishSceneToOverlay(scene)`: 新 native WebView（`sendEngine=latest-60hz-nil-completion`）は非ブロッキングな
  `overlay.draw`（native coalesce 計測が残る）、旧 fixes18 native WebView（`sendEngine` なし）は
  `overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')` 直送（completionHandler:nil、検証済みホットフィックス）を
  正式フォールバックとして使用し、`overlay.eval` 失敗時は `overlay.draw`、`overlay.draw` 失敗時は `overlay.eval` に相互 fallback。
  `recordInfo.sendEngine/scheduled/delayedSends` を取り込み、`espStatus().render` に `sendEngine`, `scheduled`, `delayedSends`
  を追加、5秒ログに `sendEng=` を追加。【性能】NOTE に「scene送信はevaluateJavaScriptの完了待ちをせず最大60Hz・最新のみで行い、
  完了コールバック遅延による約2秒周期の停止を防ぎます。」を追記。version **1.1.17**、prefs 31キー維持、updateHz 既定60、
  renderFps Canvas 60上限、fixes18 async publish/最新scene、fixes17 recovery、fixes16 capture/detect 維持。
  `esp-repo/repo.json` は KnivesESP 1.1.17 + TouchGuard JS 1.0.1 の 2 パッケージ（`packages/com.34306.knivesesp-1.1.17.json`、
  旧 1.1.16 / TouchGuard 1.0.0 は削除）。
- **TouchGuard 合流**: push 前に `origin/esp`（TouchGuard JS primitive API/Sources JS package 含む）へ rebase し
  `esp-repo/repo.json`・`tools/test_knivesesp.js` の競合を解消。1 つの IPA に ESP(Canvas fixes19) + TouchGuard(native+JS) を同梱。
  host tests **465 PASS / 0 FAIL**（KnivesESP / Canvas / TouchGuard native+JS、共存テスト含む）。詳細・CI/IPA/夜の実機確認手順は
  [ESP_FIXES19.md](ESP_FIXES19.md)。

## 追加（Fixes19 latency/prediction, 2026-12-31）: 速度予測＋カメラ/自機移動の遅延対策（KnivesESP v1.1.17 / TouchGuard録画修正+JS1.0.1 同梱）

- **live latency hotfix 取り込み**: (1) **WebView は常に `overlay.eval('window.__frame(' + JSON.stringify(scene) + ');')`
  で最新 scene を直送**（`completionHandler:nil`、publish 経路の完了待ちなし）。native `script_canvas_eval` が
  `window.__frame(` 始まりの scene frame を `pushes`/`sends`/`evalSceneSends`/`sceneSeq`/`last_scene_age_ms`/`send_ewma_ms`
  に追跡し、pending draw_json があれば coalesce 破棄・遅延 flush 無効化。eval 失敗時は `overlay.draw`（fixes19 native
  修正済みの非ブロッキング latest 60Hz 経路）へフォールバック。非 WebView は `overlay.draw`。(2) **publish 間引き撤廃**:
  `CANVAS_PUBLISH_MIN_MS=0` で読み取り tick ごとに publish（最新上書き、JS `publishCoalesced` は0、古い scene キューなし）。
  (3) **worldStride**: `rec.onScreen || dist<80m` は毎 tick 1、遠距離/画面外のみ間引き。(4) **Canvas 即描画**: HTML
  `window.__frame(scene)` は `S=scene; recvSeq++; renderNow(performance.now(), true)`。`renderNow` は最新 scene を即描画
  （前回から **4ms 以内はスキップ**）、rAF ループは継続し、`immediate=false` は targetFps（上限60）間隔で描画、fps/dfps/tfps/
  draw/ops/rot/viewport/seq/lhz の title 計測・更新を維持。リサイズ時再描画。
- **速度予測 `predictionMs`**（prefs slider min0/max80/step1/**既定35**、0=OFF、`espSetConfig` でON/OFF比較可）:
  - **エンティティ**: raw world 読み取り時刻付きで 2点以上から速度推定（EMA `alpha=clamp(1-exp(-dt/0.045),0.08,0.85)`、
    `|v|≤30m/s`）。`dt>0.5s`・距離>15m・速度>40m/s はテレポート/大ジャンプとして速度リセット（2点で再開）。停止
    （同位置 <0.003m）は `v*=0.25`、`|v|<2m/s` で 0・velValid=false。描画時のみ
    `predWorld = world + clamp(v*lead, max 3m)`（`lead=predictionMs/1000`）を適用し、条件は **raw 画面内または raw 距離
    <80m** かつ `worldAt` から ≤250ms（遠距離/画面外/未読はOFF）。`rec.world`/`rec.dist`/`rec.projRaw`/`rawOnScreen` は raw 維持。
  - **カメラ**: 生カメラ `cam` は書き換えず、別 `camPred` を生成。origin は EMA（tau 0.035s、clamp0.08..0.85、`|vO|≤40m/s`、
    停止減衰 0.45→0.02未満で0）で `O_pred = O + vO*lead`。回転は
    `R_rel = R_cur * R_prev^T` を SO(3) log（axis-angle）して `w = r/dt`、瞬時角速度 clamp 12rad/s、EMA tau0.030s
    （0.10..0.85）、停止減衰0.4→0.005未満で0、lead 回転角 clamp 0.45rad、`R_pred = normalize(exp(w*lead) * R_cur)`
    （Gram-Schmidt）。ポインタ変更/chain NULL/読み取り不能/`flag430=1`/dt≤0 or >0.5s/origin jump（>12m or >50m/s）/
    angle jump（>1.2rad or >25rad/s）/space・self ポインタ変更/self model 変更/resetAllCaches でリセットし、jump tick は raw で描画。
  - **投影だけ予測**: `w2s()` は `predictionMs>0 && camPred.active && camPred.valid` のとき `camPred` を使用、`w2sRaw()` は raw。
    `buildEntityVisual` は `baseW = predActive ? predWorld : world` を頭/首/骨格 `boneWorld` に使い `w2s` で投影。距離・フィルタ・
    検証・`espStatus().cam` は raw。`espStatus().cam.predicted` に予測 origin/matrix/speed、`entities[]` に `predWorld/vel/velValid/
    predActive/rawOnScreen/rawInFront` を追加。
  - **diagnostics**: `espStatus()` に `predictMs`, `predictEnabled`, `prediction{enabled, ms, entityPredicted, entityVelValid,
    entityResetCount, cameraPredicted, camOriginSpeed, camAngularSpeed, camOriginVel, camAngVel, camResetCount, camOriginResets,
    camAngleResets, camResetReason, camPredictedTicks, maxOriginSpeed:40, maxAngularSpeed:12, maxLeadAngle:0.45, maxEntitySpeed:30,
    maxEntityMove:3, predictedCam}`、`render/draw/diag` に predict 系、5秒ログに `pred=<ms>ms/ent=.../camPred=.../camO=.../camW=...
    /camRst=.../entRst=...`。`overlay.status()` の `last_scene_age_ms`/`send_ewma_ms` は eval 直送も追跡。
- **KnivesESP v1.1.17**（prefs 32 キー、`predictionMs` 追加）、NOTE【性能】に予測式・0でOFF・下げて調整・即描画を追記。
  `esp-repo/repo.json` は KnivesESP 1.1.17 + TouchGuard JS **1.0.1** の2パッケージ。**TouchGuard 録画修正**
  (`3a53d4b` hitTest+touchesBegan+SpringBoard sendEvent hook、`da2d94e` IMP検証、JS 1.0.1) を同一 IPA に同梱。
  ホストテスト **465 PASS / 0 FAIL**。詳細・CI/IPA/夜の実機確認手順は [ESP_FIXES19.md](ESP_FIXES19.md)。

## 追加（TouchInject, 2027-01-01）: 合成タッチ注入 MCP ツール `touch_inject`（ESP + TouchGuard 同梱）

- **TouchInject**（compiled tweak `TouchInject`, `tweak_sources/TouchInject/TouchInject.m` + `jinsb/TouchInject.h` / `TouchInjectCore.c`）を追加。
  SpringBoard 側から IOHIDEvent digitizer イベントを送出してシステム全体へ合成タッチを送る（Game プロセスには注入しない。
  KnivesESP は read-only 外部読みのまま）。外部 API は `dlopen`/`dlsym` + `rl_fn` + SpringBoard `dlopen`/`dlsym` で実行時解決し、
  欠落はエラーと `status.probe` に返す。全 remote 呼び出しは `@try/@catch`。respring 時はキャッシュとテストビュー proxy を退役。
- **候補 API（安全化後）**: `iohid_local`（jinsb で event 生成→データ化→SpringBoard で `IOHIDEventCreateWithBytes`+`IOHIDEventSystemClientDispatchEvent`、`Cmd.m finger()` と同一経路）/ `iohid_sb`（SpringBoard 内で `IOHIDEventCreateDigitizerEvent`+`FingerEvent` を `rl_raw` フレームで直接呼ぶ）/ `sb_enqueue`（SpringBoard `UIApplication -_enqueueHIDEvent:`、存在確認付き・実験用手動指定のみ）。`api:"auto"` は **`iohid_local`→`iohid_sb` の 2 候補のみ**（実機で両方成功確認済み）。**`bks_send` は実機 iOS 27.2.1 で `BKSHIDEventSendToFocusedProcess` 呼び出し後に jinsb がクラッシュしたため完全削除・無効化**（BackBoardServices の dlopen/probe/呼び出しなし、`api:"bks_send"` は MCP/C API で即拒否し何も送らない、`status.disabledApis`/`apis.bks_send.removed` に理由）。`sb_enqueue` は auto から除外。
- **senderID**: SpringBoard 内で `AppleMultitouchDevice` の IORegistry entry ID を取得（`IOServiceMatching`→`IOServiceGetMatchingService`→`IORegistryEntryGetRegistryEntryID`）。失敗時は `0x8000000817319372`。`config`/`senderId` で上書き可。
- **残留ダウン対策（MilkyWay 誤長押し疑い対応）**: `tap`/`test_tap`/`test_drag` は down 後に必ず up を試行し、up 失敗/例外/試行済み down 失敗時は auto で cancel→up の緊急解放（`cleanup`, `cleanupOk`, `released`, `residualRisk` を返す）。Inject/ロード時の constructor で `touchinject_cancel_all(nil)` を実行し、合成 finger id 0..7 全てに up+cancel を送って前回セッション/クラッシュの残留ダウンを解除（結果は `status.initCleanup`）。`touch_inject {"action":"cancel"}`（id 省略または `all:true`）と `{"action":"cancel_all"}` は全 finger を up+cancel し、送信失敗があってもローカル状態をリセットして `errors`/`error` を返す。`status` に `downFingers`, `downFingerCount`, `maxDownMs`, `residualDown`, `residualCount`, `residualThresholdMs`（5000ms）, `initCleanup` を追加。
- **MCP `touch_inject`**: `action`: `status` | `tap` | `down` | `move` | `up` | `cancel` | `cancel_all` | `test_show` | `test_hide` | `test_tap` | `test_drag` | `config`。`x,y` は既定 **upright logical points**（ESP シーン座標、例 iPad13,4 ランドスケープ 1194×834）。`space`: `upright` | `natural` | `normalized`（`normalized` は upright 画面の 0..1）。`durationMs` 既定 30ms、`id` 0..7（`cancel` は id 省略で全 finger 解放、`all:true` でも可）、`api` 明示可（`auto`/`iohid_local`/`iohid_sb`/実験 `sb_enqueue`）。`test_tap` は `dx`,`dy` オフセット（テスト矩形内に clamp）、`test_drag` は `fromDx/fromDy/toDx/toDy/steps/stepMs`。返り値は `ok`, `api`, `coords`, `error`, `attempts`, `steps`, `sent`, `cleanup`, `released`, `residualRisk` 等。`jinsb_status().touch_inject` に status を追加。
- **テストビュー / 座標修正**: `TouchInjectTestWindow`（UIWindow, level Alert+20、小窓・既定非表示）+ `TouchInjectTestView`（オレンジ、タップ/タッチmoveカウンタ）。`-[UITouch locationInView:nil]` は小窓の **window-local 座標**を返すため、`ti_window_local_to_natural` で **window frame origin を加算**してから natural/upright に変換（旧実機の `lastPoint (110,766)` 不一致は origin 未加算が原因、中心 `(68,110)+origin(349,487) → natural(417,597) → upright(597,417)` に修正）。`test_tap` は `deliveredToTestView`/`matchedTestPoint`/`testPoint`/`testView.lastPoint`、`test_drag` は `touchesMoved` 差分 `movedDelta`/`deliveredMoved`/`matchedEndPoint` を返す。ゲーム確認前に `test_hide`。TouchGuard レコーディング中は TouchGuard が吸収する。
- **ログ**: `[touchinject]` タグ（`local IOKit`, `ready: availableApis=... initCleanup done=1 ...`, `cancel_all: fingers=8 ...`, `senderId resolved`, `down/move/up/cancel sent api=... raw=(...)`, `emergency release ok/FAILED`, `rejected api:bks_send (disabled, no call made)`, `failed ...`, `test view created/shown/hidden`）。
- **ホストテスト**: `tools/test_touchinject.js`（C コア 74 チェック + 静的検証）。`tools/test_knivesesp.js` から呼ばれ CI で実行。実機結果・座標仕様・残留タッチ解除と MilkyWay 誤長押し切り分け・Breaker 向け実機テスト手順は [TOUCHINJECT.md](TOUCHINJECT.md)。


## 追加（TapSpam, 2027-01-01）: 長押し連打ボタン MCP ツール `tapspam`（ESP + TouchGuard + TouchInject 同梱）

- **TapSpam**（compiled tweak `TapSpam`, `tweak_sources/TapSpam/TapSpam.m` + `jinsb/TapSpam.h` / `TapSpamCore.c` / `TapSpamUI.m`）を追加。
  SpringBoard のフローティングボタン（`TapSpamButtonWindow`/`TapSpamButtonView`, level `Alert+15 = 2015`。TouchGuard Alert+12・ESP Alert+5 より上）を
  `pref.TapSpam.enabled` が ON のときだけ表示。長押し（`longPressDelayMs` 既定 250ms）中だけ、ボタンの現在位置・サイズ・形の内側の**ランダムな座標**を
  TouchInject の安全 API（`iohid_local`→`iohid_sb`, `bks_send` は不使用）で連打する。短押しは何もせず、`dragThresholdPt` 以上動かすとボタンをドラッグ移動して
  `pref.TapSpam.x/y`（自然座標）へ保存。押下中はボタン window/view の `hitTest`/`pointInside` が nil/NO（pass-through）を返し、合成タップは下のゲーム/TouchGuard/ESP へ抜ける
  （既存の物理指タッチはボタンに保持継続）。押しっぱなし中はボタン不動、離す/キャンセル/最大継続/失敗/設定変更で即停止し、未 up の合成タッチは必ず cancel→up→`touchinject_cancel_all`
  で解放（残留 down ゼロ、Inject/ロード時にも `touchinject_cancel_all(nil)` → `status.initCleanup`）。
- **ボタンサイズ・形・ランダム座標**: `buttonSizePt`/`buttonSize` 44〜240pt（既定 72）、`shape`: `circle`（一様円板: `r=(size/2-pad)*sqrt(u)`, `θ=2πv`）/`rounded`/`square`。
  ウィンドウ・ビュー・当たり判定・cornerRadius・スパム範囲・見た目すべて同一サイズ/形。ランダム点は 1.5pt 内側で画面内に clamp され、ドラッグ移動に追従。
  `status.lastPoints`（直近 12 点）・`lastPoint`・`measured.pointStdX/pointStdY`/min/max/mean で散り具合を確認可能。
- **レート**: `baseRateHz`（選択式 5/8/10/12/15/20/25/30、既定 15、範囲 5〜30）、`maxRateHz`（選択式 5〜40、既定 25、base 以上に clamp）、
  `rateTolerance`（0〜50%、既定 20）。各タップ後に `rate = lo + u*(hi-lo)`（`lo=base*(1-tol)`, `hi=min(base*(1+tol), maxRateHz)`）を選び
  `interval=1000/rate + ±jitterMs` を `[1000/hi, 1000/lo]` に clamp（上限超えなし、tol=0 は固定間隔）。`tapHoldMs`（既定 15ms）も微小にばらつく。
  `status.measured` に `rateAvgHz/rateMinHz/rateMaxHz/rateStdHz`, `intervalAvgMs/...`, `holdAvgMs/...`, `lastIntervalMs` 等を出す。
- **MCP `tapspam`**: `action`: `status` | `show` | `hide` | `enable {enabled}` | `config {enabled,x,y,space,center,resetPosition,buttonSizePt/buttonSize,shape,opacity,longPressDelayMs,baseRateHz,maxRateHz,rateTolerance/rateTolerancePct,tapHoldMs,jitterMs,dragThresholdPt,maxHoldMs/durationMs}` | `center {x?,y?}` | `reset` | `simulate {durationMs}`（非同期の模擬長押し） | `cancel`。`status` はボタン中心 upright/natural・サイズ・形・`spamRange`・config・counts・measured・lastPoints・holding/dragging/spamActive/passThrough・residual（TouchInject downFingers/residualDown）・initCleanup・lastError を返す。`jinsb_status().tapspam` も追加。
- **Prefs/UI**: `pref.TapSpam.*`（enabled,x,y,buttonSizePt,shape,opacity,longPressDelayMs,baseRateHz,maxRateHz,rateTolerance,tapHoldMs,jitterMs,dragThresholdPt,maxHoldMs）。Tweaks → **連打ボタン（TapSpam）** 専用ページ（ON/OFF、位置リセット、サイズ/形/不透明度/長押し/hold/jitter/ドラッグ閾値/最大継続、基本レート・上限の選択、許容差スライダー、日本語 NOTE）。TapSpam tweak は `kTweaksOnByDefault` に追加（ボタン表示は enabled ON のみ）。
- **ログ**: `[tapspam]` タグ（`TapSpam tweak loaded`, `ready: ... initCleanup ...`, `button created`, `prefs applied`, `session begin`, `long press reached: spam start`, `tap #n down upright=(...) natural=(...)`, `spam stopped`, `session end`, `pending release ok/FAILED`, `simulate started`, `cancel: ...`）。
- **ホストテスト**: `tools/test_tapspam_core.c`（65 チェック: 設定/clamp、レート帯/上限/許容差/jitter、円内一様・形状内・分散・クランプ・サイズ追従・ドラッグ追従、状態機械、統計）+ `tools/test_tapspam.js`（静的検証・生成 assembly）。`tools/test_knivesesp.js` から呼ばれ CI で実行。詳細・Breaker 向け実機テスト手順は [TAPSPAM.md](TAPSPAM.md)。

- **修正（IPA a2430fe3 実機バグ・合成タップがゲームに届かない）**: pass-through 中は local twin の hitTest だけに頼らず、**SpringBoard 側の remote twin クラス `TapSpamButtonWindow`/`TapSpamButtonView` の `-hitTest:withEvent:` / `-pointInside:withEvent:` を `class_replaceMethod` で `sched_yield`(0) に差し替え**（OFF で保存した元 IMP を復元、`rl_plain_proxy` probe で `passThroughDetail.remoteVerified` を確認）。さらに `TspTouchGate` が保持中/シミュレート中の新規タッチを無視し、元の物理指の remote UITouch id と一致する move/end だけを受理（simulate は touch では終了しない）。status に `passThroughDetail {owning, gateHolding, gateSimulated, gatePassThrough, activeTouchId, acceptedBegins, acceptedEnds, ignoredNewTouches, rejectedOtherTouches, localAtomic, remoteForced, remoteVerified, remoteWinClass, remoteViewClass, remote*Orig, remoteZeroImp, ignoresHitTestIvar, simulateHiddenFallback, remoteError}`、`counts` にゲートカウンタ、`measured.pointSpace:"upright"`/`pointSampleCount`（X/Y サンプルの共有カウンタずれ修正）を追加。詳細は TAPSPAM.md §2.7。

- **追加修正（IPA 71663953 実機バグ・remoteVerified=1 でも合成タップがゲームに届かない）**: remote hitTest の nil は SpringBoard アプリ内 hitTest のみで、WindowServer は frame 内の可視・操作可能ウィンドウ宛てにタッチをルーティングするため、アプリ内 nil では落ちていた。pass-through ON では **window 自体を非インタラクティブ化**（`gButtonWin.userInteractionEnabled = NO`）し、**simulate 中はさらに `hidden = YES`**（終了時に再表示）、remote twin クラスの差し替えは `class_getName` で `TapSpamButtonWindow`/`TapSpamButtonView`（`_rl` 許容）を確認した場合のみ実行（`UIWindow`/`UIView` 等の共有クラスは拒否）。`passThroughDetail` に `remoteClassOk`, `remoteWinClassName`, `remoteViewClassName`, `remoteWinSuperName`, `remoteViewSuperName`, `windowNonInteractive`, `windowHiddenForPassThrough`, `effective` を追加。また `measured`/`lastPoints` はセッション開始・config/位置変更・prefs 変更でリセットし `measurementScope:"current_session"` を追加（counts は累積）。詳細は TAPSPAM.md §2.8。

## 追加（AutoAim×物理操作の競合対策, 2027-01-01）: 合成 finger 予約IDと物理タッチ検知 API

- **予約 finger id**: TouchInject の finger id 0..7 のうち `id 5 = TapSpam 連打`, `id 6 = AutoAim ドラッグ`, `id 7 = extra/reserved`, `id 0 = 通常タップ`。IOHID `index = id+1`, `identity = id+3`（id5→index6/identity8, id6→index7/identity9）。TapSpam は spam finger を **id5** に変更（status `spamFingerId:5`）。AutoAim JS は polyp 側で **id6** + 物理タッチ検知へ変更（同じ IPA に同梱）。`touch_inject status` / `touch.status()` に `reservedIds`, `fingerMap [{id, fingerIndex, identity, role, reserved}]`, `config.tapspamFingerId/autoAimFingerId` を追加。
- **物理タッチ検知 API**: C `touchinject_physical_active()` / `touchinject_physical_status()`、JS `touch.physicalActive()`（bool, 1 tick 以内）/ `touch.physicalStatus()` / `touch.status()` に `physicalActive`, `physicalTouchCount`, `physicalFingerIds`, `physicalFingers [{index, identity}]`, `physicalDetect {source ("hid_monitor"|"enqueue_hook"|"none"), active, touchCount, hidMonitor {...}, enqueueHook {...}, tracker {...}, lastActivityAt, error}` を追加。
  - 検知方式は (1) jinsb 内のローカル `IOHIDEventSystemClient` event monitor（専用 CFRunLoop スレッド、digitizer field index/identity/eventMask/range/touch を読み、合成予約ペアを除外）と (2) SpringBoard `UIApplication -_enqueueHIDEvent:` hook（`MSHookMessageEx`、digitizer event を `IOHIDEventCreateData`→ローカル再構築して同じパーサで解析、合成予約ペア除外）の 2 系統。権限/配送経路で観測できない場合は `physicalDetect.*.error/events` に理由を出す（クラッシュしない）。
  - host tests: `TiPhysicalTracker` のダウン/更新/アップ/キャンセル、合成予約ペア除外（AutoAim/TapSpam 120 サンプル嵐でも物理 count 不変）、複数指、16 本上限（TouchInjectCore テスト 89 チェック）。詳細・実機同時操作手順は `TOUCHINJECT.md` §2.3。
- **TapSpam 物理長押し修正（layer3）**: 物理保持中に `userInteractionEnabled=NO`/`hidden=YES` を使わず、長押し成立時にキャプチャ窓を画面外へ退避し、指を離す/キャンセルで現在位置へ復帰する方式へ変更（`passThroughDetail.strategy:"physical_relocate"`, `physicalHoldPreserved`, `windowRelocated`; simulate は `simulate_hidden` のまま）。`lastStopReason` は `"released"`/`"drag_end"`/`"touch_cancelled"`/`"max_hold"`/`"simulated_done"`。詳細は `TAPSPAM.md` §2.9。

### 追記（2027-01-01 実機 iPhone17 / iOS 27.2.1 対応）

- `touch_inject status` / `touch.status()` の `physicalDetect` に `sources {hidMonitor, servicePoll, enqueueHook}` と `servicePoll {attempted, available, ready, client, service, services, serviceMatched, symbols, polls, events, nulls, parsed, digitizerEvents, fingerEvents, syntheticIgnored, errors, lastPollAt, lastEventAt, lastType, lastChildren, lastIndex, lastIdentity, lastRange, lastTouch, lastMask, error}` を追加。`hidMonitor` に `matchingSet`, `clientCount`, `client2`, `callbackCount`, `errors`, `symbols.{createSimpleClient,setMatching,setDispatchQueue,registerEventBlock}` を追加。詳細と実機確認手順は `TOUCHINJECT.md` §2.3.7。
- 物理検知の修正: (1) ローカル `IOHIDEventSystemClient` monitor に `IOHIDEventSystemClientSetMatching`（`PrimaryUsagePage 0x0D` / `PrimaryUsage 0x04` と page-only の 2 クライアント）を追加、(2) SpringBoard 特権 IOHID クライアントの `IOHIDServiceClientCopyEvent` polling を追加（`IOHIDEventSystemClientCopyServices` → `IOHIDServiceClientConformsTo(13,4)` → `IOHIDServiceClientGetRegistryID == senderId` → 最新 digitizer event をシリアライズしてローカル解析、合成予約ペア除外）。ローカル monitor が digitizer event を受けるまで `touch.physicalActive()`/`touch.status()` 呼び出し時に 8ms throttle で poll。
- `tapspam status` に `lastSession`, `recentSessions[8]`, `touchPhases {began, ended, cancelled}` を追加。失敗時ログ `[tapspam] session end: ... strategy=... relocatedAtStop=... ...` / `[tapspam] spam stopped: ... stillHeld=... windowRelocated=...` を強化（`TAPSPAM.md` §2.10）。

### 追記（2027-01-01 物理+合成マルチタッチ修正 / dispatch 診断）

- `touch_inject` の config 引数に `handIndex`（既定99）, `handIdentity`（既定0x100）, `includeActive`（既定true）を追加。各合成 HID hand event は別 hand collection（99/0x100）を使い、全アクティブ synthetic finger を子として含むスナップショットになった（`TOUCHINJECT.md` §2.4）。status に `dispatch {handIndex, handIdentity, includeActive, last {targetFinger, phase, handIndex, handIdentity, parentMask/Range/Touch, childCount, activeAfter, children [{id,index,identity,eventMask,range,touch,rawX,rawY}]}}`、phase 結果に `handIndex/handIdentity/childrenCount/activeAfter/children` を追加。
- 物理親イベントの debug: `physicalDetect.hidMonitor/servicePoll` に `lastParentType/Index/Identity/Mask/Range/Touch/Children/At` とログ `[touchinject] physical parent (servicePoll): ...` を追加（物理 hand index/identity と合成 hand 99/0x100 の比較用）。
- 実機 A/B 例: `touch_inject {"action":"config","handIndex":99,"handIdentity":1}` / `{"handIndex":0,"handIdentity":1}` / `{"includeActive":false}` / `{"senderId":"0x8000000817319372"}`。詳細手順は `TOUCHINJECT.md` §2.4.4。

### 追記（2027-01-01 cancel-all 廃止 / up-cancel 物理非干渉）

- `touch_inject {"action":"cancel_all"}` と MCP `cancel`（id 省略/all:true）は **現在アクティブな合成 finger のみ**を cancel（失敗時のみ同じ id の up フォールバック）し、非アクティブ id0..7 には HID イベントを送らない（アクティブ 0 なら `sent:0, noBlindEvents:true` で HID イベント 0 件）。結果に `activeAtStart`, `skippedInactive`, `noBlindEvents`, `fingerCount`, `fingers[{id, activeAtStart, cancelOk, upFallbackOk, upOk, ...}]` を返す。`status.initCleanup` は `sent:0, skipped:true`。
- JS `touch.cancel()`（id 省略/all:true）はその script が所有する合成 finger のみを個別 cancel（`scope:"owned"`）し、`touchinject_cancel_all` を呼ばない。`script_touch_release_owner/all` も per-finger cancel のみ。
- AutoAim `autoAimReleaseTouch` は up 失敗時に `touch.cancel({id:6})` のみ（all-finger `cancel([])` フォールバック削除）。TapSpam は id5 単独の cancel/up のみで `cancel_all` 不使用（status `fingerCancelOk`, `fingerCancelSent`, `cancelAllDisabled:true`）。詳細は `TOUCHINJECT.md` §2.4.5 / `TAPSPAM.md` §2.11。

## 追加（UX改善, 2027-01-02）: ESP以外の全機能UX監査・改善（UX_REVIEW.md）

詳細な監査・優先度・改善案は [UX_REVIEW.md](UX_REVIEW.md)。要点:

- **共通 PrefsUI (`jinsb/PrefsUI.m`)**: `kind:"note"` の `【...】` 見出しを実際のテーブルセクション見出しとして表示
  （旧実装は全 NOTE を 1 セクションのフッターへ連結していたため、KnivesESP の 12 欄分けが UI に反映されていなかった）。
  長い説明は先頭 1 文だけ表示し「詳しい説明を見る / 説明を閉じる」で展開。従来型の末尾 NOTE はフッターのまま。
  48 文字超または改行を含む `text` pref（TouchGuard JS の `status` 等）は編集不可の複数行ラベルで表示。
- **AutoAim (KnivesESP v1.1.28, JS 更新のみ; 並行ワーカー finback の v1.1.26 ESP ビジュアル刷新・oyster の v1.1.28 協調スケジューラとマージ)**: `autoAimPreset`（カスタム/控えめ/標準/強め）を追加。選ぶと
  半径・最大移動量・最大角度・デッドゾーン・ヒステリシス・消失保持・最大ドラッグ量を一括設定し、手動変更で
  自動的にカスタムへ戻る。**8pt / 1.5° の安全上限はどのプリセットでも維持**。ロック中は狙点にロック色の小リング＋
  中心ドット、`showStats` 行に ` | AIM ロック中/待機/休止(理由)` を表示（AutoAim ON 時のみ）。`espStatus().autoAim.preset`、
  `autoAimApplyPreset(name)`、`autoAimPresetNames()`、`autoAimStatusLabel()`、`autoAimLockMarkerOps()` を追加。
  prefs は 59 キー（56 既存 + `snaplineWidth` + `labelBackdrop` + `autoAimPreset`、NOTE 12 のまま）。`esp-repo` は KnivesESP 1.1.28 / TouchGuard JS 1.0.4。
- **TapSpam**: ボタンにサブテキスト（通常「長押しで連打」、待機中は「長押し NN%」進捗、連打中「指を離すと停止」、
  ドラッグ「離して移動」、失敗「指を離してね」）を追加。Tweaks に「おすすめ設定」（標準/強め/控えめ）、
  形の日本語表示（丸/角丸/四角）、現在の実効レート範囲表示、物理長押し中の画面外退避の説明を追加。
  長押し開始 50〜3000ms・タップ押下 1〜200ms に Prefs/UI をコア/MCP へ統一（旧 2000ms/100ms は不一致だった）。
  MCP `tapspam` 説明の旧 cancel_all フォールバック記述を削除し、per-finger cancel→up・物理保持時の退避・60 秒上限を明記。
- **TouchGuard**: 録画中（capture-all）に画面上部中央の非干渉バッジ
  `● レコーディング中 残り N 秒（画面タップは記録されます）` を表示（`gRecordBadge`、`userInteractionEnabled=NO`、
  `zPosition=1000`、0.5 秒更新、停止/フェイルセーフ/非表示で即非表示。捕捉・フック・遮断経路は不変）。
  ネイティブ UI の状態表示を自然な日本語の要約に刷新し、`TouchGuardBlockWindow` / `filled-square` / `passive=YES` /
  hitTest 内訳等は「開発者向け詳細を表示（診断情報）」トグル（既定 OFF）に分離。録画は自動停止・途中停止は
  MCP `touchguard stop` / JS と明記（画面タップは吸われるため UI からは停止不可）。デバッグ枠は「遮断を有効」ON・
  枠 1 個以上で表示されることを明記。検出結果・遮断枠の文言を自然にした。TouchGuard JS 1.0.4 の status も同様に刷新
  （`遮断方式: 四角の塗りつぶし（filled-square）`、`遮断ウィンドウ N/N 個が作動中`、`捕捉用ウィンドウ: 待機（passive=YES）`）。
  MCP `touchguard` 説明に録画の自動停止・停止方法・バッジを追記。
- **TouchInject**: テストビューのラベルを `TouchInject テスト / 受信: N 回 / 最後: ダウン|移動|アップ|キャンセル (x, y)`
  （未受信時 `待機中（合成タッチ待ち）`）に改善し、`status.testView.lastPhaseName` を追加。
  MCP `touch_inject` 説明の旧仕様（`cancel` で全 finger 0..7 解放）を削除し、`cancel`（id 指定=その指、
  id 省略 / all:true / cancel_all = 現在アクティブな合成 finger のみ、物理指には送らず blind イベントなし）、
  `config` の A/B 既定値（handIndex 99 / handIdentity 0x100 / includeActive true）を明記。
- **jinsb Log タブ**: 左ナビに MCP URL + トークンをワンタップでコピーするボタン（`copyMCPInfo`）を追加。
- **MCP.md**: ツール数を実登録数 43 に更新。
- 既存の安全設計・C コア・AutoAim の 8px/1.5° 上限・連続ドラッグ・リード・可視/死亡/ダウン除外・TapSpam の
  pass-through/物理保持/残留ダウンゼロ・TouchGuard の 3 経路捕捉/sendEvent フック/停止復帰・TouchInject の安全 API は不変。
