# ESP Fixes7 — Socket Carrier Guardian / ProMotion 改善 / 位置情報ベースのバックグラウンド維持

対象ブランチ: `esp`（hotfix コード commit `9eff35c`、親 `50e4bb5`、ベース `76f5958`）
関連: [ESP.md](ESP.md), [MCP.md](MCP.md), [ESP_FIXES6.md](ESP_FIXES6.md), [README.md](README.md)

## 0. ビルド / テスト / Release

- **現在の安全なビルド（hotfix, ESP ON respring 修正済み）**:
  code commit `9eff35c`、CI run <https://github.com/shafuneko/jinsb/actions/runs/53038806096>
  （`success`、1m57s、`macos-26-intel`、Xcode SDK 26.5）。
  Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,710,142 bytes**、
  SHA256 **`aa2803ee646b8a4c1b309b40cc84ee521309d22a7e825dd62a4bdda5b32c16a8`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。
- **旧 fixes7 ビルド（respring 回帰あり・使用しないこと）**:
  code commit `13867c7`、CI run <https://github.com/shafuneko/jinsb/actions/runs/53036273532>
  （`success`、4m29s）、IPA 3,715,673 bytes、SHA256 `41d0419e75fbedf85767916d997d17be8e37a991e8239b3b5f11cb04632a4795`。
  KnivesESP を ON にすると SpringBoard が respring する回帰があったため §7 の hotfix で置き換えた。
- ホストテスト: `node tools/test_knivesesp.js` → **223 checks PASS**、`node tools/test_knivesesp_mem.js` → PASS
  （`esp` 側 CI の Host tests も PASS）
- 生成 assembly（`jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` / `ScriptCanvas_ScriptCanvasHtml.s`）は
  hotfix CI artifact の生成物に同期済み（docs+assembly commit）。
- KnivesESP: **v1.1.0**（`source/tweaks/KnivesESP`、`jinsb/default_source.json`、`esp-repo/` 再生成済み）。
- 実機確認は本ワーカーでは未実施（MCP / 実機には触っていない）。以下 §5 の手順で Breaker が確認する。

## 1. 変更点サマリ

### 1.1 SpringBoard 常駐 Socket Carrier Guardian（iPad の socket carrier 復帰 + sbflush 防止）

42-bit 非 MTE iPad（M1/M2、bits 59:56 が PAC）は Fixes6 で ANE carrier 固定にしたが、ANE は
`list_processes` に 60 秒超かかるほど遅く ESP が実用にならない。Fixes7 では socket carrier を
**SpringBoard 常駐の guardian 付き**で復帰させ、jinsb がクラッシュ/強制終了してもカーネルの
`socket` 後始末（`sbflush` @ `uipc_socket2.c:1768`）でパニックしないようにした。

実装:

1. **carrier page の file-backed 共有化** (`jinsb/terminus/krw/krw_socket.m`)
   - `installStableSocketCarrierWithError:` の `mmap(MAP_ANON|MAP_PRIVATE)` を
     `/private/var/tmp/jinsb_carrier_<pid>_<n>.bin` の `open(O_RDWR|O_CREAT|O_TRUNC)` + `fchmod 0666` +
     `ftruncate(0x4000)` + `mmap(MAP_SHARED)` + `mlock` に変更。16 KiB 境界は従来どおり確認。
   - `_socket.pageFD` / `_socket.pagePath` を `KRWSocketCarrierState` に追加。teardown 失敗時・
     成功時の両方で fd close / unlink を徹底。
2. **carrier fd の SCM_RIGHTS 共有** (`jinsb/CarrierGuardian.m` / `.h`)
   - jinsb が `/private/var/tmp/jinsb_guard_<pid>_<n>.sock` に AF_UNIX pathname listener を作成。
   - SpringBoard 側は pump B（背景 pump）で `socket()` → `connect()` → `recvmsg()` を実行し、
     jinsb は `sendmsg(SCM_RIGHTS)` で `fds[0]` / `fds[1]` を送る。SpringBoard が受け取った fd 番号は
     共有 state file の cmsg バッファから jinsb が読み取る。
   - carrier page file と guardian state file（`/private/var/tmp/jinsb_guardian_<pid>_<n>.bin`、0x4000）を
     SpringBoard も `open` + `mmap(MAP_SHARED)` する。state file には restore 用の
     ヘッダテンプレート（0x100）、finalQueue（0x180）、recvmsg 構造体、ログ文字列、パス文字列を配置。
3. **SpringBoard の exit restore 呼び出しリスト** (`jinsb/Hook.m`, `jinsb/Bridge.h`)
   - 既存 dead-man の `gone`（jinsb プロセス終了を監視する `DISPATCH_SOURCE_TYPE_PROC` 用
     `NSMutableArray`）に、`g_guardian_list` を `makeObjectsPerformSelector:@selector(invoke)` する
     1 個の invocation を追加。
   - `rl_guardian_available()` / `rl_guardian_set_calls(fns, args, n)` / `rl_guardian_clear_calls()` を追加。
     各呼び出しは既存 `dm_call` と同じ仕組みで `fn(a0..a6)` を SpringBoard 内で実行する。
   - 登録する restore 呼び出し列:
     1. `memcpy(pageT + 0x100, stateT + 0x100, 0x48)` — ヘッダテンプレートを共有 carrier page へ
        （`data = extentData = kernelSocket + 0x70`, `extentSize = 48`, `length = 0`）。
     2. `send(sbFd0, stateT + 0x180, 48, MSG_DONTWAIT)` — finalQueue（`savedQueue[0]` の下位 32bit を `-48`）を送信。
     3. `recv(sbFd1, stateT + 0x300, 1, MSG_DONTWAIT)` — 空 queue 確認。
     4. `write(logFd, stateT + 0x440, len)` — `/private/var/tmp/jinsb_guardian.log` に
        `[guardian] socket carrier restored after jinsb exit (pid ..., socket 0x..., page 0x...)`。
     5. `close(sbFd0)` / `close(sbFd1)` / `close(carrierFd)` / `munmap(pageT)`。
     6. `unlink(carrierPath)` / `unlink(statePath)` / `close(stateFd)` / `munmap(stateT)` / `close(logFd)`。
4. **arm / disarm / fallback** (`jinsb/terminus/krw/krw_socket.m`, `jinsb/terminus/krw/krw_api.m`)
   - socket setup の queue テスト成功後、`passed=YES` の直前に `carrier_guardian_arm(...)` を実行。
   - **42-bit (`vaBits == 42`) で arm 失敗時は socket carrier を破棄**（finalQueue で queue を戻し、
     page/fd を解放）して `socket carrier guardian unavailable: ...` で失敗 → `activatePrimitiveWithError:` が
     ANE へクリーンフォールバック（`socketOptional` は YES のまま）。39-bit は従来どおり guardian なしでも継続。
   - `target.m` の `socketCompatible` は再び `addressPrefix == 0xfffffe` を許可（ガードは guardian が担当）。
   - 通常の `closeStableSocketCarrierWithError:` は queue 復元 + getsockopt 検証後に
     `carrier_guardian_disarm()` を呼び、SpringBoard の exit 呼び出しを消してから dup fd を閉じ、
     mapping を解除して state file を unlink する（その後 jinsb 自身の fd close / page unlink）。
   - `krw_guardian_emergency_close()` を追加: SpringBoard の終了/respring フックやアプリの respring ボタンから、
     KRW ロックを **`tryLock`**（取れなければスキップしてログ）して socket carrier を緊急復元する。
   - SpringBoard 側の終了/respring フックとして `SpringBoard -applicationWillTerminate:` / `-_respring` /
     `-respring` / `-respringFromSource:`、`SBUIController -respring` / `-rebootNow` が存在すれば
     `rl_hook_generic` で登録し、emergency restore を試みる。アプリの respring ボタンは
     `respring_present()` の前に `carrier_guardian_emergency_restore()` を呼ぶ。
5. **ログ**
   - 成功: `[guardian] socket carrier guardian armed: fds 3/4 -> SpringBoard 26/27, socket 0x..., page 0x..., calls=14`
   - 正常解除: `[guardian] socket carrier guardian disarmed`
   - 終了時（SpringBoard 側の guardian log file）: `[guardian] socket carrier restored after jinsb exit (...)`
   - 失敗/フォールバック: `socket carrier guardian unavailable: ...` → 42-bit は ANE。
   - `KRW carrier selected: socket (kernelUsesMTE=0)` で socket 復帰を確認できる。
6. **注意（Inject 必須）**
   - guardian は Inject が作る SpringBoard pump / dead-man チャネルと、Inject 時に jinsb へ付与される
     `/private/var` sandbox extension を使う。**Inject してから Start KRW / MCP run_exploit** すること。
   - Inject していない起動直後に Start KRW した場合、42-bit では file 作成または guardian channel が取れず
     socket carrier を諦めて ANE になる（safe fallback、ログに理由が出る）。

### 1.2 ProMotion / 120Hz — 実機 respring 回帰の修正と安全な公開 API のみの適用

- **回帰**: fixes7 初回ビルド（`13867c7`）で KnivesESP を ON にすると iPad13,4 / 24B119 の SpringBoard が
  respring した（fixes6 以前は発生せず）。ESP ON で ScriptCanvas の overlay が作られるときに追加した
  ProMotion の private SPI 探索・private setter 呼び出しが原因と判断し、該当コードを全て削除した。
- **削除した危険な経路** (`tweak_sources/ScriptCanvas/ScriptCanvas.m`):
  - `sc_probe_frame_rate_api()` / `sc_probe_methods()`（SpringBoard 内で `class_copyMethodList` /
    `method_getTypeEncoding` / `sel_getName` / `free` を実行）
  - `gFrameRateSetCandidate` / `gHighRefreshSetCandidate` による private/bool setter の探索・呼び出し
  - `_setPreferredFrameRateRange:`（private 綴り）の送信
  - `sc_apply_frame_rate_preferences()`（WKWebView の `configuration` / `preferences` への bool setter）
  - `wv.layer` / `gWin.layer` / `UIScreen.mainScreen` / `gWin.windowScene` への追加適用と responders ログ
- **現在の安全な実装**:
  - 既定では private SPI の列挙・private selector の推測・bool setter・configuration/preferences setter を
    **一切行わない**。
  - overlay window / root / WKWebView / scrollView の 4 対象だけに、**公開** `setPreferredFrameRateRange:`
    を `[view respondsToSelector:@selector(setPreferredFrameRateRange:)]` が YES の場合のみ送る。
    送信は remote `objc_msgSend` のレジスタフレーム（v0/v1/v2 に CAFrameRateRange の 3 float）で行う
    （`sc_remote_set_frame_rate(id view, float lo, float hi, float preferred)`）。
  - 公開セッターが無い端末では何も送らない（fixes6 実機はこの状態で `applied=0`）。
    ログは fixes6 と同じ簡潔な 1 行:
    `[scriptcanvas] WKWebView created ... frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d`
  - `overlay.status().preferredFrameRateRange` は `{min,max,preferred,applied,selector}` を維持
    （`selector` は公開セッター適用時のみ `setPreferredFrameRateRange:`、未適用なら空文字）。
  - 120fps を追求する場合も private SPI は既定で試さない。必要なら別途、開発者向け opt-in の実験モードに
    隔離して実装する（今回は未実装。安全性優先）。
- **既定 60fps + scene 未変化時描画スキップ**（KnivesESP v1.1.0 / `ScriptCanvasHtml.m`）は維持:
  - `renderFps` の既定は **60**（自動/60/90/120 選択可、自動=端末最大）。
  - renderer JS の `dirty` フラグで新 scene が来たフレームだけ描画（未変化フレームは canvas 保持）。

### 1.3 位置情報ベースのバックグラウンド維持 + keepalive 強化

- **Info.plist** (`jinsb/Info.plist`)
  - `UIBackgroundModes` = `location` + `audio`（既定は位置情報、audio はフォールバック用）。
  - `NSLocationWhenInUseUsageDescription` / `NSLocationAlwaysAndWhenInUseUsageDescription` を日本語で追加
    （「ゲーム中のESPを維持するために位置情報を使用します」）。
- **BackgroundKeeper** (`jinsb/BackgroundKeeper.h` / `.m`)
  - KRW セッションが開いている間だけ動作（`MemoryEngine` の start 成功時に `jinsb_background_keeper_start()`、
    stop / Inject / 起動失敗 / 終了時に `jinsb_background_keeper_stop()`）。
  - モードは NSUserDefaults `backgroundKeeperMode`: `location`（既定）/ `audio` / `none`。
  - 位置情報モード:
    - `CLLocationManager` を main queue で作成。`desiredAccuracy = kCLLocationAccuracyKilometer`、
      `distanceFilter = 50`、`pausesLocationUpdatesAutomatically = NO`、`allowsBackgroundLocationUpdates = YES`、
      `showsBackgroundLocationIndicator = YES`、`activityType = CLActivityTypeOther`。
    - 権限: 未許可なら `requestAlwaysAuthorization`。ログに
      `[KEEPALIVE] location permission needed: requesting Always authorization - 位置情報の許可が必要です（ダイアログで「常に許可」を選んでください）`。
      WhenInUse の場合は `requestAlwaysAuthorization` へアップグレードを試み、許可済みなら `startUpdatingLocation`。
    - delegate: `locationManagerDidChangeAuthorization:` / `didUpdateLocations:` / `didFailWithError:` をログ:
      `[KEEPALIVE] location authorization=...`, `[KEEPALIVE] location updates active auth=always`,
      `[KEEPALIVE] location updates continuing (n)`, `[KEEPALIVE] location error: ... (code=...)`。
    - 拒否/制限/位置情報サービスオフ、または開始 12 秒経っても更新が来ない場合（Wi-Fi-only iPad 等）は
      無音 AVAudioPlayer フォールバックへ自動移行。許可ダイアログ待ちの間も暫定で audio フォールバックを動かし、
      位置更新が届いたら audio を停止する。
  - オーディオフォールバック: `AVAudioSessionCategoryPlayback` + `MixWithOthers`（ゲーム音を中断しない）、
    0.1 秒の無音 WAV をメモリ生成して `AVAudioPlayer` でループ（volume 0.001）。モード `audio` でも使用。
  - keepalive 強化 (`jinsb/Bridge.m`):
    - `rl_keepalive_refresh()` / `rl_keepalive_valid()` / `rl_keepalive_state()` を追加。
      RBS assertion / `g_guard`（RBSResistTerminationGrant + RBSJetsamPriorityGrant）の `isValid` を確認し、
      無効/未取得なら再取得して `[BRIDGE] keep-alive: reacquired (assertion=valid guard=valid)` をログ。
    - 3 秒毎の keeper tick で上記を実行し、`[KEEPALIVE] check: keepalive=held ... footprint=...MB location=...
      (updates, age=...) audio=...` を状態変化時/15 秒毎に記録。
    - `beginBackgroundTaskWithName:@"KRW background keeper"` を開始し、20 秒毎に終了→再取得して更新
      （`[KEEPALIVE] background task renewed`）。expiration handler でも再取得を試みる。
  - 終了理由ログ:
    - `applicationWillTerminate:` / SIGTERM ハンドラ（`AppDelegate.m`）で
      `jinsb_background_keeper_log_event("applicationWillTerminate"|"SIGTERM")` + keeper stop。
    - `applicationDidReceiveMemoryWarning:` で `didReceiveMemoryWarning` を footprint/keepalive 状態付きで記録。
    - `UIApplicationDidEnterBackgroundNotification` / `UIApplicationWillEnterForegroundNotification` の時刻・
      app state・footprint・keepalive 状態を記録。
    - SIGABRT / SIGSEGV / SIGBUS / SIGILL / SIGFPE / SIGTRAP に write のみの signal handler を設定し、
      `Documents/jinsb_log.txt` へ固定文字列を追記（`[KEEPALIVE] fatal signal SIGSEGV received` 等）。
      `sigaction(SA_RESETHAND)` 後、既定ハンドラで `raise`。
    - `engine_status` に `background` 辞書を追加（`jinsb_background_keeper_status()`:
      running/mode/authorization/locationActive/audioActive/updates/checks/keepaliveValid/keepaliveState/
      backgroundTask/updatesAgeMs/footprintMB/lastError）。
  - 設定 UI (`ViewController.m` の歯車 `JinsbSettingsViewController`):
    - 3 行目に「**バックグラウンド維持**」を追加。選択肢は「**位置情報（推奨）**」「**オーディオ**」「**なし**」、
      既定は「位置情報（推奨）」。
    - フッターに日本語 NOTE:
      「バックグラウンド維持: KRW セッション中に jinsb がバックグラウンドで止められないようにします。位置情報（推奨）は初回に位置情報の許可ダイアログが出るので「常に許可」を選んでください。位置情報が使えない端末ではオーディオ（無音ループ）にフォールバックします。」
    - 設定変更は即時反映（KRW 実行中なら keeper を再起動）。
  - 負荷軽減: 既定 renderFps 60、scene 未変化描画スキップ、updateHz 既定 30 は維持。

## 2. 変更ファイル

- `jinsb/CarrierGuardian.h` / `jinsb/CarrierGuardian.m`（新規）— guardian arm/disarm/emergency restore、
  SCM_RIGHTS、SpringBoard mapping、exit 呼び出し登録、respring/終了フック、status。
- `jinsb/BackgroundKeeper.h` / `jinsb/BackgroundKeeper.m`（新規）— CoreLocation keeper、audio fallback、
  背景タスク更新、keepalive tick、終了理由ログ。
- `jinsb/Hook.m` / `jinsb/Bridge.h` / `jinsb/Bridge.m` / `jinsb/AppEngine/AppEngine{1,2,3}.h` —
  `rl_guardian_*` exit 呼び出しリスト、`rl_keepalive_refresh/valid/state`、AppEngine 再生成。
- `jinsb/terminus/krw/krw_socket.m` — file-backed MAP_SHARED page、guardian arm/disarm、42-bit fallback、
  pageFD/pagePath 解放、emergency handler 登録。
- `jinsb/terminus/krw/krw_internal.h` — `KRWSocketCarrierState` に `pageFD` / `pagePath`。
- `jinsb/terminus/krw/krw_private.h` / `krw_api.m` — `krw_guardian_emergency_close()`（tryLock）。
- `jinsb/terminus/krw/target.m` — 42-bit `socketCompatible` を再有効化（guardian + ANE fallback 前提）。
- `jinsb/MemoryEngine.m` — keeper start/stop、`engine_status.background`。
- `jinsb/AppDelegate.m` — keeper setup/stop、SIGTERM/applicationWillTerminate/memory warning ログ。
- `jinsb/ViewController.m` — 「バックグラウンド維持」設定行 + NOTE、respring 前 emergency restore。
- `jinsb/Info.plist` — `UIBackgroundModes` (location, audio)、位置情報 usage description（日本語）。
- `tweak_sources/ScriptCanvas/ScriptCanvas.m` — 公開 `setPreferredFrameRateRange:` のみを
  `respondsToSelector:` 確認付きで HFA 送信（SPI probe/private/bool/preferences は hotfix で削除）。
- `tweak_sources/ScriptCanvas/ScriptCanvasHtml.m` — `dirty` flag による scene 未変化描画スキップ。
- `source/tweaks/KnivesESP/tweak.js` / `package.json` — v1.1.0、renderFps 既定 60、NOTE 更新。
- `jinsb/default_source.json` / `esp-repo/` — KnivesESP v1.1.0 再生成（1.0.9 削除）。
- `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` / `ScriptCanvas_ScriptCanvasHtml.s` — CI 生成物同期。
- `tools/test_knivesesp.js` / `tools/test_knivesesp_mem.js` — 新規チェック追加（合計 223 PASS）。
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES7.md` を paths-ignore、Release ノート更新。
- `ESP_FIXES7.md`（新規）、`ESP.md` / `MCP.md` / `README.md` 更新。

## 3. ホストテストで確認したこと（223 checks）

- carrier page が `/private/var/tmp/jinsb_carrier_...` の file-backed `MAP_SHARED` であること、`ftruncate`、
  `map` 失敗/`mlock` 失敗/guardian 失敗時の close/unlink、`_socket.pageFD` / `_socket.pagePath` の解放。
- `carrier_guardian_arm` が `passed=YES` 前に呼ばれ、`!guardianArmed && vaBits == 42` で失敗→ANE fallback、
  39-bit は警告のみで継続、`carrier_guardian_disarm` が queue 復元/getsockopt 後に呼ばれること。
- Guardian の state file/SCM_RIGHTS/recvmsg/exit 呼び出し列（memcpy/send/recv/write/close/unlink/munmap）と
  ログ文字列、dead-man `gone` 配列への trigger 登録、`rl_guardian_set_calls` の `setArgument:atIndex:`。
- 42-bit `socketCompatible` 再有効化、`socketOptional` 維持、emergency restore の `tryLock`。
- BackgroundKeeper の CoreLocation API 群、Always 要求、フォールバック audio、`rl_keepalive_refresh`、
  background task 更新、signal/lifecycle/memory warning/footprint ログ、日本語位置情報説明、設定 UI 行。
- ScriptCanvas が公開 `setPreferredFrameRateRange:` のみを `respondsToSelector:` 確認付きで送ること、
  SPI probe / private selector / bool setter / preferences setter が存在しないこと、status selector、
  renderer の `dirty` skip。
- KnivesESP v1.1.0: renderFps 既定 60、`auto`/自動 120、missing pref 60、scene skip regex、NOTE 文言、
  v1.1.0 生成物一致。

## 4. 構成図（Guardian の流れ）

```
jinsb (Start KRW, Inject 済み)
  krw_socket install
    page = mmap(MAP_SHARED, /private/var/tmp/jinsb_carrier_<pid>_<n>.bin)
    carrier_guardian_arm()
      state file 作成 + SpringBoard が open/mmap
      carrier page を SpringBoard が open/mmap
      AF_UNIX pathname socket + SCM_RIGHTS で fds[0],fds[1] を SpringBoard へ
      rl_guardian_set_calls([...restore...])  → SpringBoard の g_guardian_list
    _socket.active = YES
SpringBoard
  dead-man gone 配列: [master, held reply, guardian trigger]
    guardian trigger = [g_guardian_list makeObjectsPerformSelector:@selector(invoke)]

jinsb が crash / SIGKILL:
  SpringBoard の process-exit source が gone を実行
    → memcpy header → send(finalQueue) → recv(empty check) → write(log)
    → close(fds) → munmap → unlink → close(state/log)
  ログ: /private/var/tmp/jinsb_guardian.log

通常 Stop KRW:
  closeStableSocketCarrierWithError: queue 復元 + getsockopt 検証
    → carrier_guardian_disarm() [exit calls clear, SpringBoard dup fd close/unmap]
    → jinsb fds close, page munmap + unlink
```

## 5. 実機確認手順（Breaker / オーナー）

### 5.1 準備（iPad13,4 / iPadOS 27.2 `24B119` 想定）

1. 新しい IPA（hotfix: 3,710,142 bytes / SHA256 `aa2803ee646b8a4c1b309b40cc84ee521309d22a7e825dd62a4bdda5b32c16a8`）を
   arm64e を保持する署名ツールで署名してインストール。
2. jinsb を起動 → **歯車（Settings）** を開き、「バックグラウンド維持」が
   **位置情報（推奨）** になっていること、フッターに日本語 NOTE が出ていることを確認。
3. **Inject** を実行（成功ログ `[INJ] ...`）。初回は位置情報の許可ダイアログは Start KRW 時に出る。
4. **Start KRW** をタップ（または MCP `run_exploit`）。権限ダイアログが出たら **「常に許可」** を選ぶ
   （「App の使用中のみ許可」でも動作するが、バックグラウンド継続には「常に許可」推奨）。
5. 期待ログ:
   - `[KEEPALIVE] background keeper start: mode=location footprint=... MB appState=1 keepalive=...`
   - `[KEEPALIVE] location permission needed: requesting Always authorization - 位置情報の許可が必要です...`
     （初回のみ）→ `[KEEPALIVE] location authorization changed: always (3)`
   - `[KEEPALIVE] location updates active auth=always`
   - `KRW carrier selected: socket (kernelUsesMTE=0)`（`[K] persistent KRW session ready: ... socket carrier, 42-bit VA ...`）
   - `[guardian] socket carrier guardian armed: fds X/Y -> SpringBoard A/B, socket 0x..., page 0x..., calls=14`
   - `[scriptcanvas] WKWebView created ... frame rate deviceMax=120 preferredFrameRateRange=0/0/0 applied=0`
     （公開 setter が無い場合はこの 1 行のみ。ESP ON で respring しないこと）

### 5.2 バックグラウンド生存（位置情報）

1. KRW を開いたままゲーム（荒野行動）へ切り替え、5 分以上プレイする。
2. ログ/MCP で確認:
   - jinsb が生きている（`engine_status.background.running=true`, `locationActive=true`, `keepaliveValid=true`）。
   - `[KEEPALIVE] location updates active auth=always`、`[KEEPALIVE] location updates continuing (...)`。
   - `[KEEPALIVE] check: keepalive=held ... footprint=... MB location=1 (...) audio=0`
   - ゲーム中に `overlay.status()` の `fps` が更新され ESP が動き続けること。
   - `[KEEPALIVE] event=didEnterBackground` / `willEnterForeground` と時刻・footprint が残ること。
3. 位置情報を「なし」にした場合 / 権限拒否の場合:
   - `[KEEPALIVE] location permission denied/restricted ... -> fallback audio`
   - `[KEEPALIVE] audio fallback active (silent loop, mode=location)`
   - 12 秒更新が来ない場合は `[KEEPALIVE] no location updates after 12s ... falling back to audio/assertions`。
   - 設定を「オーディオ」にすると最初から audio フォールバック、`なし` では assertion のみ
     （`[KEEPALIVE] mode=none: only the process assertions keep jinsb alive`）。
4. アプリを閉じる/Stop KRW: `[KEEPALIVE] background keeper stopped`、位置情報更新・audio が停止すること。

### 5.3 Guardian（jinsb kill / Stop KRW / respring）

1. **強制終了テスト**: Start KRW（socket carrier, guardian armed）でゲームをプレイ中に、
   jinsb をアプリスイッチャーから強制終了（または `devicectl` 等で SIGKILL / クラッシュさせる）。
   - 期待: **SpringBoard は落ちず、sbflush パニックも起きない**。
   - シェルが取れる場合 `/private/var/tmp/jinsb_guardian.log` に
     `[guardian] socket carrier restored after jinsb exit (pid ..., socket 0x..., page 0x...)` が残る。
   - 再度 jinsb を起動 → Inject → Start KRW が正常に socket carrier で開ける。
2. **通常 Stop KRW**: Start KRW → Stop KRW。ログに
   `[guardian] socket carrier guardian disarmed`、`[K] persistent KRW session closed (krw_deinit=0, ...)`。
   その後 jinsb を終了してもパニックしない。
3. **respring**: KRW オープン中に jinsb の respring ボタンを押す（または SpringBoard respring）。
   - ボタン経由: `[guardian] SpringBoard is exiting/respringing: restoring the socket carrier now` →
     `[guardian] emergency close: socket carrier restored`。
   - SpringBoard 側 respring フックが呼ばれた場合も同様のログ + `[guardian] hooked -[SpringBoard ...]`。
     `tryLock` が取れなかった場合は `guardian emergency close skipped: KRW lock is busy`。
4. **guardian fallback の確認**: Inject せずに Start KRW（または guardian を失敗させる）→
   `socket carrier guardian unavailable: ...` → `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=1)`
   で ANE にフォールバックし、クラッシュしないこと。
5. **39-bit / iPhone 17 MTE 回帰**:
   - iPhone 17: `carrier selected: socket (kernelUsesMTE=1)`、`[guardian] ... armed`、Stop KRW で disarm。
   - 39-bit 端末: socket 継続（guardian が利用可能なら armed、不可なら `39-bit target ... continuing without guardian`）。

### 5.4 ProMotion / renderFps / scene skip

1. `overlay.status()` / `script_status` の `preferredFrameRateRange` を確認:
   - `{min,max,preferred,applied,selector}` と `maximumFramesPerSecond=120`。
   - ログの `[scriptcanvas] WKWebView created ... frame rate deviceMax=... preferredFrameRateRange=... applied=...`
     を控える（公開 setter が無い端末では `applied=0`）。
2. KnivesESP 設定で `renderFps` を **60**（既定）→ `120` に変更し、`espStatus().render` の
   `targetFps` / `fps`（rAF 実測）/ `drawFps`（描画実測）/ `requestedFps` を比較。
   - 期待: 60 選択時 targetFps=60。120 選択時 targetFps=120、rAF が 120 なら fps≈120。
     現状 SpringBoard の rAF が 60 のままなら `fps≈60` のログが出るので、その値を共有する。
3. **scene skip**: renderFps=120、updateHz=30 で、scene は 30Hz 更新。`drawFps` が scene 更新レート
   （≈30）を超えて描画しないこと。静止 scene では描画が止まり canvas の前回フレームが保持されること
   （`dirty` が false の間 `lastDraw` が増えない）。
4. 120fps が実際に効く経路が見つかった場合: `applied=1`、`drawFps≈120`（scene 120Hz 時）、
   発熱/電池消費を確認。

### 5.5 追加ログ（原因調査用）

- クラッシュ/強制終了時: `Documents/jinsb_log.txt` に `[KEEPALIVE] fatal signal ...`（write のみ）や
  `applicationWillTerminate` / `SIGTERM` イベント、footprint、`keepaliveValid`。
- バックグラウンドで jinsb が落ちた場合: `[KEEPALIVE] check` の最終行、memory warning、
  `didEnterBackground` の時刻と footprint を確認。
- `engine_status.background` と `jinsb_status` で mode/auth/locationActive/audioActive/keepaliveValid を確認。

## 6. 既知の制限・未確認点（正直な記載）

- **ProMotion 120fps の実効性は未確定**: fixes6 の実機では公開 `setPreferredFrameRateRange:` が全 view で
  `respondsToSelector:false` だった（`applied=0`）。fixes7 初回ビルドの private SPI 探索は
  ESP ON で SpringBoard を respring させたため削除し、現在は公開セッターがある場合のみ静かに適用する。
  iOS 27 SpringBoard で公開セッターが無い場合は rAF が 60Hz のままになる。既定を 60fps に下げ、
  scene 未変化描画スキップで負荷を抑えた。120fps が必要なら、安全性を確認した別の opt-in 経路を検討する。
- **guardian は Inject 前提**: bridge / dead-man switch / `/private/var` sandbox extension は Inject が作る。
  Inject せず Start KRW した 42-bit 端末は安全のため ANE にフォールバックする（socket 速度は出ない）。
- **SpringBoard respring フックはベストエフォート**: 対象メソッドが存在して呼ばれた場合のみ動く。
  NeoSpring のように SpringBoard を直接クラッシュ/再起動させる respring では呼ばれないため、
  jinsb 自身の SIGTERM / applicationWillTerminate / respring ボタン前の emergency restore に依存する。
  emergency restore は KRW ロックを `tryLock` し、別スレッドが保持中ならデッドロック回避のためスキップする
  （その場合 guardian の dead-man exit restore が jinsb 終了時に働く）。
- **Wi-Fi-only iPad の位置情報**: CoreLocation が更新を返さない場合は 12 秒後に audio フォールバックへ移行する。
  位置情報/オーディオの両方が使えない場合は RBS/BKS assertion のみになる。
- **位置情報インジケータ**: `showsBackgroundLocationIndicator=YES` のため、バックグラウンド中に
  青い位置情報インジケータが表示され得る。バッテリー消費は増える。
- **ホストテストは static 検査が中心**: Guardian の SCM_RIGHTS/mmap/exit 呼び出しや CoreLocation の実挙動は
  実機でのみ検証可能。MCP / 実機には触れていない。
- **クラッシュ原因の完全特定**: SIGKILL は signal handler を実行しないため、OS による kill の場合は
  guardian log / SpringBoard 側の proc exit / 最後の `[KEEPALIVE] check` と footprint が手掛かりになる。

## 7. 実機回帰（KnivesESP ON で SpringBoard respring）の原因分析と hotfix

### 7.1 報告と切り分け

- オーナー報告: iPad13,4 / iPadOS 27.2 `24B119` で **KnivesESP を ON にすると SpringBoard が respring する**
  （「荒野のespオンにしたらrespringする」）。fixes6 以前は ESP ON で respring しなかった。
- 実機ログは未取得。fixes6 最終（`76f5958`）と fixes7 初回（`13867c7`）の差分のうち、ESP ON の瞬間に
  SpringBoard プロセス内で新たに走るのは **ScriptCanvas の overlay 作成処理**（`sc_ensure_window` / `sc_setup_webview`）。
  KnivesESP v1.1.0 の変更（`renderFps` 既定 60、`dirty` 描画スキップ）と `ScriptCanvasHtml.m` の JS 変更は
  WebContent の JS のみで、SpringBoard プロセスを直接落とすコードではない。

### 7.2 原因候補（すべて fixes7 初回で追加した ProMotion コード）

`tweak_sources/ScriptCanvas/ScriptCanvas.m` で overlay 作成直後に追加していた以下が respring の原因と判断した:

1. **`sc_probe_frame_rate_api()` / `sc_probe_methods()`**
   - SpringBoard 内で `objc_getClass` → `class_copyMethodList` → メソッド一覧を `rl_scratch` へ `memcpy` →
     `sel_getName` / `method_getTypeEncoding` / `rl_string` → `free(list)` を実行していた。
   - `WKWebView` 作成直後（WebKit ロード直後）に `UIView` / `UIScrollView` / `WKWebView` / `WKContentView` /
     `WKPreferences` / `WKWebViewConfiguration` などのメソッド一覧を SpringBoard プロセスで走査しており、
     SpringBoard 側のクラス実体化・メモリ確保・`free` の取り扱い（`rl_scratch` のサイズや `free` 対象ポインタ）が
     少しでも食い違えば SpringBoard が例外/クラッシュ → respring する。
2. **private selector / probe 由来 setter の呼び出し**
   - `_setPreferredFrameRateRange:` や probe が拾った HFA (`fff`) / bool (`B16`) setter を `rl_raw` の
     `objc_msgSend` フレームで送っていた。private メソッドは公開 API と引数 ABI・期待状態が異なる可能性が高く、
     3 float HFA や BOOL を誤った実装に渡すと SpringBoard 内でクラッシュ・例外・WebKit 内部状態の破壊を起こし得る。
3. **`sc_apply_frame_rate_preferences()` と追加ターゲット**
   - WKWebView の `configuration` / `preferences` への private bool setter、`wv.layer` / `gWin.layer` /
     `UIScreen.mainScreen` / `gWin.windowScene` への追加適用、responders 取得のための private selector 照会。
   - ESP ON のたびに必ず実行されるため、「ESP ON 直後に必ず respring」という症状と一致する。

実際にどの呼び出しで落ちたかはログ未取得のため断定できないが、fixes6 からの差分のうち SpringBoard 内で
新規に実行される危険なコードは上記のみであり、hotfix ではこれらを**全て削除**した。

### 7.3 hotfix の内容（`9eff35c`）

- `sc_probe_frame_rate_api` / `sc_probe_methods` / `sc_apply_frame_rate_preferences` /
  `sc_frame_rate_responders` / `gFrameRateSetCandidate` / `gHighRefreshSetCandidate` を削除。
- private selector (`_setPreferredFrameRateRange:`)、bool high-refresh setter、WKWebView
  configuration/preferences setter、layer/UIScreen/windowScene への追加適用を削除。
- 残したのは **公開 `setPreferredFrameRateRange:` のみ**。`[view respondsToSelector:@selector(setPreferredFrameRateRange:)]`
  が YES の場合だけ、`sc_remote_set_frame_rate(view, lo, hi, preferred)` が remote `objc_msgSend` の
  レジスタフレーム（v0/v1/v2 に 3 float）で送る。対象は overlay window / root / WKWebView / scrollView の 4 つ。
  存在しない端末（fixes6 実機）では何も送らず `applied=0`。ログは fixes6 と同じ 1 行:
  `[scriptcanvas] WKWebView created ... frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d`。
- fixes7 のその他（CarrierGuardian、位置情報ベースのバックグラウンド維持、keepalive 強化、既定 renderFps 60、
  scene 未変化時描画スキップ、KnivesESP v1.1.0）は変更なし。
- 回帰防止テスト: 223 PASS のうち ScriptCanvas テストを更新し、probe / private selector / bool setter /
  preferences setter がソースに存在しないこと、公開 `setPreferredFrameRateRange:` の respondsToSelector ガードと
  4 対象のみの適用を検査するようにした。

### 7.4 次回実機で確認すること

1. ESP を ON → **SpringBoard が respring しない**こと（最重要）。
2. `[scriptcanvas]` ログが `WKWebView created ... frame rate deviceMax=120 preferredFrameRateRange=0/0/0 applied=0`
   の 1 行だけで、probe / private setter のログが出ないこと。
3. 既存の `[KEEPALIVE]` / `[guardian]` ログと ESP 描画・scene skip が従来どおり動くこと。
