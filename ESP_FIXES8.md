# ESP Fixes8 — Guardian bind EPERM 修正 / ANE フォールバック廃止 / Start KRW 非ブロック化 / 背景 footprint リーク修正

対象ブランチ: `esp`（コード commit `215ab75`、親 `988bbc4` / `24a49ae`、ベース `76f5958`）
関連: [ESP.md](ESP.md), [MCP.md](MCP.md), [ESP_FIXES7.md](ESP_FIXES7.md), [README.md](README.md)

## 0. ビルド / テスト / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53041349422>（`success`、2m45s、`macos-26-intel`、Xcode SDK 26.5）
- ホストテスト: `node tools/test_knivesesp.js` → **225 checks PASS**、`node tools/test_knivesesp_mem.js` → PASS
- Release `mcp-overlay-latest`: `jinsb-mcp-overlay-unsigned.ipa` **3,714,144 bytes**、
  SHA256 **`8ed5e866c4e0189c2e3101e24c4991cdc112b201c07626a647d9776cb5cab298`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）
- 生成 assembly（`jinsb/Tweaks/ScriptCanvas/*.s`）は CI artifact の生成物に同期済み（docs+assembly commit）。
- KnivesESP は v1.1.0 のまま（変更なし）。
- 実機確認は本ワーカーでは未実施。以下 §4 の手順で Breaker / オーナーが確認する。

## 1. 実機で確認された問題と修正

### 1.1 Guardian の AF_UNIX bind が EPERM → socket carrier が使えず ANE にフォールバック

実機ログ（hotfix `aa2803ee…` / iPad13,4 / 24B119）:
```
[K] 0.36 KRW inspecting socket carrier state
[K] 2.00 KRW socket carrier unavailable (socket carrier guardian unavailable: carrier guardian: guardian bind failed errno=1); staying on ANE
[K] 2.02 KRW carrier selected: ANE (socket unavailable, kernelUsesMTE=0)
```

- `/private/var/tmp` の**通常ファイル**（guardian state file, carrier page file）は jinsb が作成でき、
  SpringBoard の `open` / `mmap` も成功していた。一方、同じ `/private/var/tmp` への
  `bind(AF_UNIX, ".../jinsb_guard_<pid>_<seq>.sock")` が **EPERM (errno=1)** で拒否された。
  iOS 27 の sandbox は unix socket の bind をパス/コンテナ条件で拒否していると判断。
- 対策 (`jinsb/CarrierGuardian.m`): SCM_RIGHTS の fd 受け渡しチャネルを複数戦略で確立し、各段階の
  **path / 戻り値 / errno / SpringBoard 側 errno** をログに残す。
  - **戦略 A（jinsb が bind/listen、SpringBoard が connect）**
    - A0: jinsb のコンテナ tmp（`NSTemporaryDirectory()`）に bind。
      sockaddr_un の `sun_path` は 104 バイト制限のため、ファイル名は短縮形 `g<pid hex><seq hex>.sock`
      （例 `g3039a1.sock`、コンテナ tmp パス込みで 100 バイト前後）。`chmod 0666`。
    - A1: `/private/var/mobile/Library/Caches/`、A2: `/private/var/tmp/`（既知の EPERM 確認用）。
    - SpringBoard は pump B（背景 pump）で `socket()` → `connect()`。失敗時は `__error()` を読み
      `SBerrno` をログ。
  - **戦略 B（SpringBoard が bind/listen/accept、jinsb が connect）**
    - SpringBoard 側で unix socket を作るため、jinsb の bind 権限が無くても成立し得る。
    - B0: `/private/var/tmp/`（既存の共有ディレクトリ）、B1: `/private/var/mobile/Library/Caches/`、
      B2: コンテナ tmp（名前 `g<pid hex><seq hex>_b.sock`）。
    - jinsb は `socket()` → `connect()` のみ（bind しない）。SpringBoard は `bind` → `listen` → `accept`。
  - 接続後は従来どおり jinsb が `sendmsg(SCM_RIGHTS)` で carrier の 2 fd を送り、SpringBoard が
    `recvmsg` で受け取る。
  - state file / carrier page file / guardian log は、SpringBoard の open/mmap が実機で成功済みの
    `/private/var/tmp` に残す。開始時に
    `[guardian] SpringBoard opened state/page files in /private/var/tmp (state=0x... page=0x...); setting up AF_UNIX fd channel`
    をログ。open/mmap 失敗時は path・ret・SBerrno をエラー文字列に含める。
  - 全戦略失敗時はエラー文字列に全試行を列挙（例:
    `carrier guardian: A0 bind(...) errno=1; A0 SB connect(...) ret=-1 SBerrno=1; B0 SB bind(...) ret=-1 SBerrno=1; ...`）。
  - ログ例:
    - `[guardian] AF_UNIX candidates: container tmp=/private/var/mobile/Containers/.../tmp/ (short names g... / g..._b.sock)`
    - `[guardian] AF_UNIX A0 bound <path> (mode 0666); asking SpringBoard to connect`
    - `[guardian] AF_UNIX A0 SpringBoard connect(<path>) failed ret=-1 SBerrno=1; trying next strategy`
    - `[guardian] AF_UNIX B0 SpringBoard bound <path> (mode 0666); jinsb connecting`
    - `[guardian] AF_UNIX channel established by A0: ...` / `... by B0: ...`
  - **注**: 42-bit では §1.2 のとおり ANE フォールバックを廃止したため、全戦略が sandbox に拒否された場合は
    ANE で動かず **Start KRW がエラーで失敗**する（エラーにどの段階が失敗したか出る）。実機ログを見て
    次のチャネル（例: SpringBoard 側 tmp、別共有ディレクトリ）を追加する。

### 1.2 ANE フォールバック廃止（42-bit は socket carrier 必須）

オーナー指示「ANE は使い物にならない。socket carrier/Guardian が失敗したら ANE で動いたフリをせず明確な
エラーで失敗させる」に対応。

- `jinsb/terminus/krw/target.m`
  - `socketOptional` を `addressPrefix != 0xfffffe && !legacyGeometry` に変更。
    **42-bit (`0xfffffe`) は常に NO**（socket 必須）。39-bit (`0xffffff`) は従来の
    `!legacyGeometry` のまま（ANE フォールバックは 39-bit のみ残る）。`socketCompatible` は
    `allSocketGlobals && ((0xffffff && (legacyGeometry || hwxCPUSubtype == 3)) || 0xfffffe)` のまま。
- `jinsb/terminus/krw/krw.m` (`activatePrimitiveWithError:`)
  - `const uint32_t vaBits = KRWTargetVABits(&_target); const BOOL socketRequired = vaBits == 42;`
  - 42-bit で `![self supportsStableSocketCarrier]`（socket globals 欠落など）→
    `ANE fallback disabled; socket carrier required (42-bit target, socketCompatible=... )` で
    `[self fail:...]`。ログ `KRW ANE fallback disabled; socket carrier required (...)`。
  - 42-bit で `openStableSocketCarrierWithError:` 失敗（guardian 不可、bind 失敗、ページ作成失敗など）→
    従来の `socketOptional` 分岐に入れず、エラー
    `ANE fallback disabled; socket carrier required: <元のエラー>`（例:
    `... socket carrier guardian unavailable: carrier guardian: ...`）で失敗。
    ログ `KRW ANE fallback disabled; socket carrier required: ...`。
  - 39-bit は従来どおり `!socketRequired && _target.socketOptional && !unclean` の時だけ
    ANE にフォールバックし、`KRW carrier selected: ANE (socket unavailable, kernelUsesMTE=...)` を出す。
  - `socketCompatible = NO` にして ANE を選ぶのは 39-bit の optional 経路のみ。
- 結果:
  - **追記（Fixes9）**: Inject の `Kernel.m kernel_run` は sandbox extension / bridge 発行前に一時的な
    `krw_init` を行うため、その Inject フェーズだけは 42-bit でも ANE を許可するよう修正した
    （`KRW carrier selected: ANE (inject phase; fallback allowed)`）。persistent engine（Start KRW /
    MCP `run_exploit`）では引き続き ANE フォールバック禁止・socket+guardian 必須。詳細は
    [ESP_FIXES9.md](ESP_FIXES9.md)。
  - 42-bit で guardian/socket が失敗すると `krw_init` がエラーを返し、`jinsb_engine_start` が失敗。
    Start KRW は **Start KRW failed** アラートに理由を表示（`ANE fallback disabled; socket carrier required: ...`）、
    MCP `run_exploit` もエラーを返す。`engine_status` は ready にならず、ESP から ANE で動いているようには
    見えない（`engineReady=false`）。
  - Inject (`kernel_run`) も同じ `krw_init` を使うため、42-bit で socket が張れない場合は Inject もエラーになる。
- ログ例:
  - 失敗時: `[K] RESULT: ANE fallback disabled; socket carrier required: socket carrier guardian unavailable: carrier guardian: ...`
  - 成功時: `KRW carrier selected: socket (kernelUsesMTE=0)`（従来どおり）

### 1.3 Start KRW UI が「STARTING」のまま終わらない問題

- 原因: `jinsb_engine_start()` 成功後、`dispatch_get_main_queue()` で `_krwStarting = NO` にする前に
  `jinsb_engine_attach_game(&attachError)` を呼んでいた。ANE ではこの process list walk が超低速で
  戻らず、Start/Stop ボタンが STARTING のままロックされていた。
- 修正 (`jinsb/ViewController.m`, `jinsb/MemoryEngine.m/.h`):
  - `startEngine`: `jinsb_engine_start(&error)` が返ったら、**その直後に main queue へ dispatch** して
    `_krwStarting = NO`、`refresh`、ready/failed ログ、失敗時アラートを実行。その後（rc==0 のときだけ）
    別途 `jinsb_engine_attach_game(&attachError)` を実行し、結果を main queue でログ・refresh する。
    attach の完了を待たずに UI は OPEN になり、Stop KRW も押せる。
  - `jinsb_engine_process_list` を内部 `MEProcessListInternal(search, timeoutSeconds, error)` に分離し、
    - loop の**毎ステップ**で `gStopRequested` を確認（旧: 256 ステップごと）→ Stop KRW が
      `jinsb_engine_stop()` の `gStopRequested=YES` で即座に中断可能。
    - 任意の期限（deadline）を追加。期限超過で
      `process listing timed out after %.1f s (ANE carrier is slow; auto-attach skipped, attach manually later)`
      を返す。
  - `jinsb_engine_attach_game` は `MEProcessListInternal(@"Game", 8.0, &listError)` を使用（8 秒上限）。
    開始/タイムアウト/失敗をログ:
    - `[mng] attach_game: searching Game (timeout 8.0 s, carrier=...)`
    - `[mng] attach_game: auto-attach skipped (process listing timed out after 8.0 s ..., ...)`
    - `[mng] attach_game: attached Game pid=... (carrier=..., ... ms)`
    タイムアウト後も MCP `attach` 等で後から手動アタッチ可能。
  - `MEAllProcFind` の allproc fallback loop にも `gStopRequested` チェックを追加。
  - UI/ログに carrier を明示:
    - header: `KRW session OPEN (... carrier socket)` / 39-bit ANE 時は `carrier ane+bulk (ANE slow)`。
    - Start 完了ログ: `[mng] Start KRW (Log tab): persistent KRW session ready (carrier: socket)` /
      `(carrier: ane+bulk, ANE slow)`。
  - `jinsb_engine_carrier_name()` を追加（`socket` / `ane+bulk` / `ane` / `none`）。

### 1.4 バックグラウンドで footprint が増え続ける問題

- 実機ログ（idle 中、Game 未 attach、ESP 描画なし）:
  start 40 MB → check 31 MB → `background task renewed` 73 MB → 84, 103, 107, 129, 133, 151, 170, 172, 204 MB
  （約 20 MB / 20 秒）。
- 原因: `BackgroundKeeper` の `renewBgTaskIfNeeded` が **20 秒ごとに
  `endBackgroundTask` + `beginBackgroundTaskWithName:` を繰り返していた**。増加ペースと
  `background task renewed` ログのタイミングが一致しており、この定期再取得が UIKit 側の
  リソース（background task / assertion 関連）を解放しきれずリークしている可能性が高い。
- 修正 (`jinsb/BackgroundKeeper.m`):
  - 定期 `renewBgTaskIfNeeded` / `lastBgRenewAt` を削除。
  - `beginBgTaskIfNeeded` は **1 回だけ** background task を開始（`[KEEPALIVE] background task started once
    (task=..., footprint=... MB)`）。
  - expiration handler は `bgTask = invalid` にしてログを出すだけ
    （`[KEEPALIVE] background task expired (footprint=... MB): single-task policy, no periodic renew; ...`）。
    ここで即座に再取得しない。
  - 次の `UIApplicationDidEnterBackgroundNotification` 遷移時に、task が invalid なら新規に 1 回だけ開始。
  - 3 秒ごとの `tick` は `@autoreleasepool` でラップ（`rl_keepalive_state()` 等の一時オブジェクトを確実に解放）。
  - keepalive の RBS/BKS assertion 確認・再取得、location keeper、audio fallback、終了理由ログは維持。
- 期待: 背景 idle 中の footprint が 31〜50 MB 台で安定し、20 秒ごとの +20 MB 増加が止まる。
  ログに `background task renewed` は出なくなり、`background task started once` が 1 回、
  `background task expired ... single-task policy` が（約 30 秒後に）1 回出る程度になる。
- もし修正後も増える場合の次の確認点: `[KEEPALIVE] check ... footprint=` の推移、`background task expired`
  の有無、location 更新の頻度、`rl_keepalive_refresh` のログ有無。追加の切り分けログを入れられるようにしてある。

## 2. 変更ファイル

- `jinsb/CarrierGuardian.m` — AF_UNIX bind 戦略 A（コンテナ tmp 等）/ B（SpringBoard bind）と
  詳細ログ（path/ret/errno/SBerrno）、`g_sb_errno()`（`__error`）、open/mmap 失敗詳細、重複しない sock 名。
- `jinsb/terminus/krw/target.m` — 42-bit の `socketOptional` を NO に（ANE フォールバック廃止）。
- `jinsb/terminus/krw/krw.m` — 42-bit は socket 必須・失敗時に明示エラーで KRW 初期化失敗、
  39-bit のみ従来の optional ANE フォールバック。
- `jinsb/MemoryEngine.h` / `.m` — `MEProcessListInternal`（8 秒 deadline + 毎ステップ stop チェック）、
  `jinsb_engine_attach_game` の有界化とログ、`jinsb_engine_carrier_name()`、`MEAllProcFind` の stop チェック。
- `jinsb/ViewController.m` — Start KRW の `_krwStarting` 即時解除、attach の非同期化、
  carrier / `ANE slow` のヘッダ・ログ表示。
- `jinsb/BackgroundKeeper.m` — background task の単一運用化、定期再取得削除、`@autoreleasepool` tick、
  didEnterBackground での再開始。
- `tools/test_knivesesp.js` — fixes8 のテスト追加・更新（225 checks PASS）。
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES8.md` を paths-ignore、Release ノートに fixes8 追記。
- `jinsb/Tweaks/ScriptCanvas/*.s` — CI 生成物同期（docs+assembly commit）。
- `ESP_FIXES8.md`（本ファイル）、`ESP.md` / `MCP.md` / `README.md` 更新。

## 3. ホストテスト（225 checks PASS）

- CarrierGuardian が `NSTemporaryDirectory()` のコンテナ tmp を A0 として bind し、A1/A2・B0/B1/B2 を
  順に試すこと、`g_sb_errno()` / `__error` で SpringBoard errno を取得すること、各失敗ログに
  path/ret/errno/SBerrno が含まれること、state/page を `/private/var/tmp` に置き open/mmap 成功をログすること。
- `target.m` の `socketOptional = addressPrefix != 0xfffffe && !legacyGeometry`、`krw.m` の
  `socketRequired = vaBits == 42`、42-bit 失敗時の `ANE fallback disabled; socket carrier required`、
  39-bit のみ `!socketRequired && _target.socketOptional` で ANE フォールバックが残ること。
- Start KRW の `_krwStarting = NO` が `jinsb_engine_attach_game` より前に main queue で行われること、
  `jinsb_engine_attach_game` が `kMEAttachGameTimeoutS = 8.0` で `MEProcessListInternal` を呼び、
  毎ステップの stop チェックと deadline チェック、timeout ログ、`ANE slow` / carrier 表示があること。
- BackgroundKeeper に `renewBgTaskIfNeeded` / `lastBgRenewAt` / `background task renewed` が存在せず、
  `background task started once` / `single-task policy, no periodic renew` / `@autoreleasepool`、
  didEnterBackground での `beginBgTaskIfNeeded` があること。

## 4. 実機確認手順（iPad13,4 / 24B119）

1. 新 IPA（§0 のサイズ/SHA256）を署名してインストール。設定の「バックグラウンド維持」が
   位置情報（推奨）であることを確認。
2. **Inject → Start KRW**。
   - 期待: ログに
     `[guardian] SpringBoard opened state/page files in /private/var/tmp ...`
     `[guardian] AF_UNIX candidates: container tmp=...`
     続いて A0 成功なら
     `[guardian] AF_UNIX A0 bound /private/var/mobile/Containers/.../tmp/gXXXX.sock (mode 0666); asking SpringBoard to connect`
     `[guardian] AF_UNIX channel established by A0: ...`
     `[guardian] socket carrier guardian armed: fds ... -> SpringBoard ...`
     `KRW carrier selected: socket (kernelUsesMTE=0)`
     `[mng] Start KRW (Log tab): persistent KRW session ready (carrier: socket)`
   - A0 の SpringBoard connect が失敗する場合:
     `[guardian] AF_UNIX A0 SpringBoard connect(<path>) failed ret=-1 SBerrno=...; trying next strategy`
     に続けて A1/A2/B0/B1/B2 を試す。B0 成功なら
     `[guardian] AF_UNIX B0 SpringBoard bound /private/var/tmp/... (mode 0666); jinsb connecting`
     `[guardian] AF_UNIX channel established by B0: ...`
     → socket carrier で起動。
   - 全戦略失敗の場合（ANE フォールバック廃止のため）:
     `[K] RESULT: ANE fallback disabled; socket carrier required: socket carrier guardian unavailable: carrier guardian: A0 bind(...) errno=1; A0 SB connect(...) ret=-1 SBerrno=...; B0 SB bind(...) ret=-1 SBerrno=...; ...`
     Start KRW は **Start KRW failed** アラート（理由付き）。ANE では起動しない。
     **このログ全文を共有してほしい**（どの段階が sandbox に拒否されたかで次のチャネルを決める）。
3. **Start KRW UI**:
   - ボタンが STARTING のまま固まらず、engine_start 完了直後に OPEN（carrier socket）へ変わること。
   - Game が起動していれば attach が実行され、ログに
     `[mng] attach_game: searching Game (timeout 8.0 s, carrier=socket)` → `attached Game pid=...`。
     Game 未起動/遅い場合は 8 秒以内に
     `[mng] attach_game: auto-attach skipped (...)` が出て UI は操作可能のまま。
   - Game 未起動でも Stop KRW が即座に押せて閉じられること。
4. **バックグラウンド footprint**:
   - KRW を開いたまま（Game 未 attach で可）ゲームへ切り替え、5 分以上放置。
   - ログの `[KEEPALIVE] check ... footprint=` が 20 秒ごとに +20 MB ずつ増えないこと
     （目安 30〜60 MB 台で安定）。
   - `[KEEPALIVE] background task started once` が 1 回、`background task expired ... single-task policy`
     が 1 回程度出て、`background task renewed` が出ないこと。
   - もし増え続ける場合は `[KEEPALIVE] check` の全行と `background task` 関連ログを共有。
5. **ANE フォールバック廃止の確認**:
   - 42-bit で guardian/ソケットが失敗する状況（例: bind 全失敗）では engine が ready にならず、
     UI/ESP が ANE で動かないこと（`engineReady=false`、Start KRW failed アラート）。
   - 39-bit 端末では従来どおり socket 失敗時に ANE フォールバックし得ること（UI に `(ANE slow)` 表示）。
6. **既存回帰**: KnivesESP ON で respring しないこと（公開 setPreferredFrameRateRange のみ）、
   renderFps 既定 60、scene 未変化描画スキップ、位置情報バックグラウンド維持、keepalive 再取得ログ。

## 5. 既知の制限・未確認点

- **実機未確認**: 本修正はコード/ホストテストのみで検証。AF_UNIX 戦略 A/B のどれが iOS 27 sandbox を
  通るかは実機ログで確定する。全戦略が拒否された場合、42-bit は ANE に落ちず Start KRW が失敗する
  （オーナー指示どおり）。その場合は失敗ログ（A0/A1/A2/B0/B1/B2 の path と errno/SBerrno）から
  追加チャネル（例: SpringBoard 側 tmp、別の共有ディレクトリ、jinsb コンテナ内の別パス）を判断する。
- **SpringBoard のコンテナ tmp アクセス**: A0 は jinsb コンテナ tmp に bind するため、SpringBoard の
  sandbox が他アプリコンテナの unix socket に connect できるかは未確認。B 戦略は SpringBoard 側で
  bind するため、SpringBoard の bind 権限と jinsb の connect 権限に依存する。
- **footprint リークの原因断定**: 20 秒ごとの begin/end がログとの強い相関から最有力と判断し削除したが、
  実機で完全に止まるかは未確認。止まらない場合は CoreLocation / keepalive / assertion の切り分けログを追加する。
- **attach_game 8 秒タイムアウト**: 42-bit は socket carrier 必須になったため ANE の超低速は起きない想定だが、
  39-bit ANE フォールバック時は 8 秒で auto-attach がスキップされ得る。後から MCP `attach` で手動アタッチ可能。
- **MCP からの `run_exploit`**: 42-bit で socket/guardian 失敗時はエラーを返しエンジンは ready にならない。
  ESP / UI の表示も ANE で動いているようには見えない。
