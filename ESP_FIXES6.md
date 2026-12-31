# ESP 修正第6弾（M1 iPad: 42-bit 非MTE は ANE carrier 固定 — 終了時 sbflush パニック回避 + carrier 診断）

対象: `shafuneko/jinsb` の `esp` ブランチ（ベース `69049e4`、Fixes5 / KnivesESP v1.0.7 / 上流 2.3.0 マージ済み）。
本修正は **read-only**（ゲームへの注入・書き込みなし）。既存の Fixes5 の PAC canonicalize、MTE 判定、
MCP、ScriptCanvas、KnivesESP の機能は維持。

## 1. 実機検証結果と原因（M1 iPad13,4 / 24B119）

- Fixes5 で Inject / Start KRW / Game 自動 attach / ESP は動作した（`/Game module found`、ESP 描画中）。
- しかし **ゲームプレイ中に jinsb が勝手に終了**し、その終了処理で KRW socket carrier が残していたソケットを
  閉じようとして **`sbflush` カーネルパニック**が発生（Stop KRW は未操作。jinsb のクラッシュ `.ips` /
  JetsamEvent は残っていない = exit 中に panic してレポートを書く前に落ちたため）。
  - panic: `sbflush: sb 0xfffffe83ffe87760 so ... cc 8 mbcnt 0 mb ... @uipc_socket2.c:1768`
  - `Panicked task: pid 421: jinsb (0 pages, 1 threads = 終了処理中)`
- 原因: **42-bit socket carrier はアプリ所有ページをソケットの mbuf ヘッダに差し込む**ため、セッションを開いたまま
  jinsb がクラッシュ / OS に kill / 終了すると、カーネルがソケット後始末（`sbflush`）でその残骸を触ってパニックする
  （既知の残骸パニック）。jinsb 自体がなぜ終了したかは不明（クラッシュ or バックグラウンド kill）。
- 一方、**上流 jinsb 2.3.0 は同じ iPad13,4 で Inject 成功**しており、上流の `socketCompatible` は
  `staticKernelBase >> 40 == 0xffffff`（39-bit）のときだけ socket を使い、42-bit（`0xfffffe`）の iPad では
  **ANE carrier にフォールバック**して動く（＝この iPad での ANE carrier は実績あり）。
  42-bit socket carrier は fork が MTE 機（iPhone 17）向けに追加した経路。

## 2. 修正内容

### 2.1 42-bit 非MTE（M1/M2 iPad）は socket carrier を使わず ANE 固定（`jinsb/terminus/krw/target.m`）

- `KRWTargetConfigure` で `const BOOL kernelUsesMTE = KRWKernelUsesMTE(NULL, NULL);` を 1 回だけ判定し、
  `socketCompatible` を次のように変更:

```objc
configured.socketCompatible =
    allSocketGlobals &&
    ((addressPrefix == 0xffffff &&
      (legacyGeometry || hwxCPUSubtype == 3)) ||
     (addressPrefix == 0xfffffe && kernelUsesMTE));
```

- 42-bit（`0xfffffe`）で `kernelUsesMTE == NO`（M1/M2 iPad: bits 59:56 は PAC 署名）→ **socketCompatible = NO**。
  `supportsStableSocketCarrier` が NO になり、`activatePrimitiveWithError:` は socket を試みずに
  `selectRuntimePrimitives` で **ANE carrier** を選ぶ。`socketOptional` は従来どおり
  `!legacyGeometry || addressPrefix == 0xfffffe`（42-bit は YES のまま。MTE 機で socket setup がクリーンに失敗した
  場合の ANE フォールバックは維持）。
- 42-bit MTE（`kernelUsesMTE == YES`: iPhone A19/A20 = iPhone 17 等）は従来どおり socket carrier。
  39-bit（`0xffffff`）も従来どおり（A13 27.0.x のフォールバック含む）。
- `configured.kernelUsesMTE = kernelUsesMTE;`（判定を共有）。

### 2.2 carrier 選択ログに carrier と kernelUsesMTE を出す（`jinsb/terminus/krw/krw.m`）

- `activatePrimitiveWithError:` の 3 箇所を拡張:
  - socket 非対応で ANE: `KRW carrier selected: ANE (kernelUsesMTE=%d, socketCompatible=%d)`
  - socket setup 失敗で ANE フォールバック: `KRW carrier selected: ANE (socket unavailable, kernelUsesMTE=%d)`
  - socket 成功: `KRW carrier selected: socket (kernelUsesMTE=%d)`
- これと既存の
  `KRW target derived: ANE subtype %u (%@/%@), kernelUsesMTE=%d (detected=%d, FEAT_MTE=%@, source=%@)`、
  MemoryEngine の `[K] persistent KRW session ready: ... %s carrier ...`（`socket` / `ane+bulk` / `ane`）、
  `engine_status.carrier` / `socketCarrier` / `bulkRead` で、実機ログ・MCP の両方から選択 carrier を確認できる。

### 2.3 ANE 経路でも Fixes5 の PAC canonicalize が効くこと

- Fixes5 で `KRWCanonicalizeKernelAddress` を `readAtAddress:` / `writeAtAddress:`、`aneReadAtAddress:` /
  `aneWriteAtAddress:`、`aneRead64AtAddress:`、ANE 書き込み系（`zero64` / `write64Max` / `composed` /
  `write64Exact`）、bulk `observedWrite64AtAddress:`、socket carrier 入口に適用済み。
- 42-bit 非MTE iPad が ANE carrier になった場合も、`krw_kreadbuf` / `krw_kwritebuf` → `readAtAddress:` /
  `writeAtAddress:` の入口で PAC ビット（bits 59:56）が落とされ、ANE の `aneRead64AtAddress:` / 書き込み系も
  入口で同様に正規化する。`0xfffffd...` の物理 aperture エイリアスは Fixes5 で保護済み（ANE+bulk の
  fast read / write gate で使う）。
- 追加変更は不要（既存の修正がそのまま ANE 経路をカバー）。

### 2.4 終了時フック（保険）

- 既存の `AppDelegate.m` は `applicationWillTerminate:` と SIGTERM ハンドラで `jinsb_engine_stop()` を
  ベストエフォートで呼んでいた（Fixes6 前から存在）。今回、実機ログで終了原因・処理を追えるようログを追加:
  - `[mng] applicationWillTerminate: closing the open persistent KRW session`
  - `[mng] SIGTERM: closing the open persistent KRW session`
  - 停止失敗/残存時: `[mng] applicationWillTerminate: KRW session close reported a failure` /
    `[mng] SIGTERM: KRW session close reported a failure`
- SIGKILL / クラッシュ / Jetsam ではこれらは実行されないが、**42-bit 非MTE iPad は socket carrier を使わない**ので
  終了時にソケット残骸が残らず `sbflush` パニックは起きない。今後 jinsb が再び落ちた場合は panic に隠されず
  `.ips` / JetsamEvent / ログが残るので真因を追える。

### 2.5 ESP 側の carrier 診断と推奨 updateHz（KnivesESP v1.0.8）

- `jinsb/Script.m` の `mem.status()` に KRW エンジン状態から `carrier` / `socketCarrier` / `bulkRead` を追加
  （`script_status.engineCarrier` と同じ値）。
- `source/tweaks/KnivesESP/tweak.js`:
  - 2 秒毎に `mem.status()` をポーリングし、`espStatus().engine` を追加:
    `{ carrier, socketCarrier, bulkRead, ane, recommendedUpdateHz }`
    （ANE (`ane` / `ane+bulk`) のとき `recommendedUpdateHz: 15`、それ以外 30）。
  - 5 秒定期ステータスログに `carrier=...` を追加（`carrier=socket` / `carrier=ane+bulk`）。
  - 既定 `updateHz` は 30 のまま（自動変更しない）。日本語設定の「更新レート」NOTE に
    「ANE接続（M1 iPad等）では15〜20程度がおすすめです（espStatus().engineで接続方式を確認できます）。」を追記。
  - `package.json` version **1.0.8**（生成物 `default_source.json` / `esp-repo` 再生成、旧 1.0.7 package 削除）。
- `jinsb/terminus/krw/krw.m` の `KRW carrier selected:` と合わせ、実機では
  `[K] ... KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)`、
  `[K] persistent KRW session ready: ... ane+bulk carrier, 42-bit VA ...`、ESP の `espStatus().engine.carrier === 'ane+bulk'`
  が確認できる。

## 3. ホストテスト

```
$ node --check source/tweaks/KnivesESP/tweak.js
$ node tools/test_knivesesp.js
197 checks PASS / 0 FAIL
ALL KNIVESESP HOST TESTS PASSED
```

- 旧 191 checks から **6 checks 追加**（197 checks）。
- 追加（`tools/test_knivesesp.js` §5b3 / §2b）:
  - `target.m`: 42-bit（`0xfffffe`）の socket 有効化が `kernelUsesMTE` 必須であること、旧 `addressPrefix == 0xfffffe);`
    の単独条件が消えていること、`socketOptional` が 42-bit で YES のままであること、`kernelUsesMTE` 判定を共有。
  - `krw.m`: 3 つの `KRW carrier selected:` ログ全てに `kernelUsesMTE` が含まれること（旧 2 引数なし文字列の消滅）。
  - `AppDelegate.m`: `applicationWillTerminate` / SIGTERM の両方で `jinsb_engine_stop()` を呼び、終了ログを出すこと。
  - `Script.m`: `mem.status()` が `carrier` / `socketCarrier` / `bulkRead` を返すこと。
  - tweak.js: `espStatus().engine` が ANE (`ane+bulk`) で `recommendedUpdateHz=15`、socket で 30 を返し、
    ステータスログに `carrier=` が入ること（2 checks）。
  - prefs NOTE に `ANE接続` の文言、package version 1.0.8。
- 既存 191 checks（棒人間ボーン、日本語 prefs、MTE 判定、Fixes5 canonicalize 等）は維持。

## 4. CI / Release / IPA

（CI 完了後に追記）

## 5. 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストール。**本修正は read-only のみ**（ゲームへの注入・書き込みなし）。

1. **M1 iPad（iPad13,4 / iPadOS 27.2 24B119 等）— carrier が ANE になること**
   - jinsb を開き **Inject** → パニックなしで `RESULT: SpringBoard call channel ready`。
   - ログで `KRW target derived: ... kernelUsesMTE=0 (... FEAT_MTE=0, source=sysctl)`。
   - 荒野行動（`Game`）を起動して Log タブ **Start KRW**:
     - ログに `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)` が出ること
       （`KRW carrier selected: socket` が**出ない**こと）。
     - 続いて `[K] persistent KRW session ready: ... ane+bulk carrier, 42-bit VA, ... aperture ok ...`、
       `attach pid=... name=Game`、`KRW 42-bit non-MTE kernel address canonicalized for the carrier (...)`（1 回）。
     - `engine_status` で `carrier="ane+bulk"`, `socketCarrier=false`, `bulkRead=true`, `attachedName="Game"`。
   - `list_regions` が成功し `/Game` モジュールが見つかること。KnivesESP 有効化後:
     `espStatus().engine` が `carrier:"ane+bulk"`, `ane:true`, `bulkRead:true`, `recommendedUpdateHz:15` を返し、
     ESP の進捗が `ESP: engine OK / cam OK / pos OK / avatars N ...`、試合で枠・棒人間ボーン・HP バー等が表示されること。
     `espStatus().loop.ms` / `diag.readCallsAvg` で速度を確認（重い場合は prefs の更新レートを 15〜20 に下げる。
     既定は 30 のまま）。
   - **パニック回避の確認（重要）**: ゲームプレイ中（ESP 動作中、KRW セッション OPEN のまま）に
     jinsb を通常終了（アプリスイッチャーからスワイプ終了）→ `applicationWillTerminate` が走る場合は
     `[mng] applicationWillTerminate: closing the open persistent KRW session` と `krw_deinit` ログ、
     **`sbflush` パニックが起きないこと**。
     さらに jinsb を強制終了（SIGKILL / クラッシュ相当、例: 端末再起動なしで `kill -9` 相当の操作）しても
     **カーネルパニックが起きないこと**（ANE carrier はソケットを残さない）。
     もし jinsb が再び勝手に落ちる場合は、今度は panic に隠されず `.ips` / JetsamEvent / `jinsb_log.txt` が残るので保存する。
   - 終了時は従来どおり **Stop KRW**（`krw_deinit=0`、`[K] persistent KRW session closed (krw_deinit=0, ... ms)`）→
     アプリを閉じる。
2. **iPhone 17（MTE、既存機）の回帰**
   - ログ: `kernelUsesMTE=1`、`KRW carrier selected: socket (kernelUsesMTE=1)`。
   - `engine_status.carrier="socket"`, `socketCarrier=true`, `bulkRead=false`、`espStatus().engine.carrier==='socket'`,
     `recommendedUpdateHz===30`。
   - Inject → Start KRW → attach Game → `list_regions` / `/Game` モジュール取得 / ESP 表示が従来どおり。
     `KRW 42-bit non-MTE kernel address canonicalized...` は出ないこと。`mem_bench` の性能が従来並みであること。
3. **共通回帰**
   - MCP の `engine_status` / `list_processes` / `attach` / `list_regions` / `read_memory` / `scan_number` /
     `write_gate`、Stop KRW（`krw_deinit=0`）。
   - KnivesESP v1.0.8（棒人間ボーン・日本語設定・NOTE 説明・新 NOTE 文面）、Start KRW / Game 自動 attach、
     上流 2.3.0 の Fonts / KeyboardStyle、ScriptCanvas / EspDemo / HUD が従来どおり。

## 6. 変更ファイル

- `jinsb/terminus/krw/target.m` — 42-bit 非MTE（`kernelUsesMTE=NO`）は `socketCompatible=NO`（ANE carrier 固定）、
  `kernelUsesMTE` 判定を `configured.kernelUsesMTE` と共有、コメント更新
- `jinsb/terminus/krw/krw.m` — `KRW carrier selected: ANE|socket (... kernelUsesMTE ...)` ログ
- `jinsb/AppDelegate.m` — `applicationWillTerminate` / SIGTERM の KRW 停止ログ（既存の停止フックは維持）
- `jinsb/Script.m` — `mem.status()` に `carrier` / `socketCarrier` / `bulkRead`
- `source/tweaks/KnivesESP/tweak.js` — `engineInfo` ポーリング、`espStatus().engine`、定期ログの `carrier=`
- `source/tweaks/KnivesESP/package.json` — version 1.0.8、更新レート NOTE に ANE 推奨を追記
- `jinsb/default_source.json`, `esp-repo/repo.json`, `esp-repo/packages/com.34306.knivesesp-1.0.8.json`（旧 1.0.7 削除）— 生成物
- `tools/test_knivesesp.js` — fixes6 テスト 6 checks 追加（197 checks）
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES6.md` を paths-ignore、Release ノートに Fixes6 / v1.0.8 追記
- `MCP.md`, `ESP.md` — ANE carrier 固定（Fixes6）、carrier ログ、ESP 診断、NOTE 文面を反映
- `ESP_FIXES6.md` — 本レポート

## 7. 注意・残課題

- 実機確認は新 IPA で Breaker が実施する（実機 MCP は未操作）。まず M1 iPad13,4 / 24B119 で
  `KRW carrier selected: ANE (kernelUsesMTE=0, socketCompatible=0)` と `carrier="ane+bulk"` を確認し、
  ゲーム中に jinsb を落としてもパニックしないことを確認。
- ANE carrier は socket より読みが遅い（`ane+bulk`）。ESP の既定 updateHz は 30 のまま。重い場合は
  `espStatus().engine.recommendedUpdateHz`（ANE 時 15）を目安に設定を下げる。
- 42-bit 非MTE iPad で socket carrier を使う選択肢は残していない（`socketCompatible=NO` 固定）。
  将来 MTE/PAC 判定が変わった場合はログの `kernelUsesMTE` / `FEAT_MTE` / `source` で確認できる。
- SIGKILL / Jetsam / クラッシュでは `applicationWillTerminate` / SIGTERM は実行されない（停止フックは正常終了時の
  ベストエフォート）。ただし 42-bit 非MTE は socket carrier を使わないため、終了時にソケット残骸による
  `sbflush` パニックは起きない。
- jinsb 自体が終了した真因（クラッシュ or バックグラウンド kill）は未特定。今回の修正でパニックに隠されなくなるため、
  再発時は `.ips` / JetsamEvent / ログを確認する。
