# メモリ参照エンジン高速化レポート（42-bit socket carrier / physical aperture / bulk read の移植）

対象: `shafuneko/jinsb` fork / ブランチ `mem-fast`（`mcp-overlay` 939f21a から分岐）
目的: 実機（iPhone18,3 / iOS 27.2.1 24B156 / arm64e、直接インストール、メモリ制限バイパス OFF）で
`attach` 43 秒・`list_regions` 93 秒・`read_memory` 64B 0.86 秒・`get_value` 0.89 秒・
`scan_number` 161 秒で 229,376 バイト（約 1.4 KB/s）というメモリ参照の遅延を、v3-clean / Cyanide と同等
（`carrier=socket`）まで改善する。

---

## 1. 結論（要約）

- **原因は「ANE+bulk にフォールバックしていたこと」**。jinsb の `terminus/krw` は v3-clean / Cyanide beta-9 より
  古く、42-bit カーネル（`0xfffffe...` バンド）で socket carrier を選べなかった。
  - `target.m` の `socketCompatible` が **39-bit（`staticKernelBase >> 40 == 0xffffff`）限定**だった。
  - `krw_socket.m` の `SocketPreflightPointer` / `IsSocketPreflightPointer` / page-table walk が
    **39-bit 固定**（L1 index `0x7ff`、MTE tag なし、`0xfffffd...` 物理アパーチャ別名なし、aperture range 16 個、
    setup read 上限 64）だった。
- **修正**: Cyanide Terminus beta-9（= krw-engine-v2 v3-clean の 42-bit 差分 + MTE 例外）の
  `krw_socket.m` を jinsb にバックポートし、`target.m` の `socketCompatible` を 42-bit + socket globals
  解決済みのとき有効にした。jinsb 独自の `[ext]`（`krw_ext.h`、`KRWExtSettleAsyncStores`、
  socket 失敗時の ANE フォールバック）は維持。
- **結果**: 42-bit 実機でも `carrier=socket` が選択される経路が入った。socket carrier は ANE を使わず
  `recv(MSG_PEEK)` の直接コピーで読むため、`read_memory` / `get_value` はページ walk + 数回の recv で完了し、
  `attach` / `list_regions` は allproc / vm_map の数千回の小読みが µs オーダーになり、
  `scan_number` は 16 KiB ページ単位の直接読みで数 MB/s 台に乗る（v3-clean と同経路・同性能帯）。
- **実機での最終数値は本レポート作成環境に実機がないため未計測**。`engine_status.timings`・`[mng]` ログ・
  新規 `mem_bench` MCP ツールを追加したので、Breaker/オーナーが同じ IPA で数値を確認できる（§6）。
  socket 初期化がクリーンに失敗した場合は既存の `[ext]` フォールバックで ANE+bulk に退避し、
  `KRW socket carrier unavailable (...); staying on ANE` をログに出す。

---

## 2. ボトルネック特定（コード解析）

### 2.1 jinsb が socket carrier を選択しなかった理由

実機ログは `vaBits=42`, `apertureReady=true`, `krwReady=true`, **`carrier=ane+bulk`** だった。
`krw_physical_aperture_globals` が成功している＝`krw_kernel_layout_resolve` は 42-bit カーネルで
`socketPIDHashDescriptor` / `socketApertureCountPointer` / `socketApertureTablePointer` / `socketDebug` を
すべて解決できていた。しかし：

- `jinsb/terminus/krw/target.m`（修正前）:
  ```objc
  configured.socketCompatible =
      (legacyGeometry || hwxCPUSubtype == 3) &&
      (layout->staticKernelBase >> 40) == 0xffffff;   // 39-bit のみ
  ```
  iPhone18,3 / 24B156 は `staticKernelBase = 0xfffffe003d5cc000`（`>> 40 == 0xfffffe`）なので
  `socketCompatible = NO` → `activatePrimitiveWithError:` は即 ANE を選択。
- `jinsb/terminus/krw/krw_socket.m`（修正前）は 39-bit 前提:
  - `SocketPreflightPointer`: `mask = 0x7fffffffff`（39-bit）固定、bit 38 で符号拡張。
  - `IsSocketPreflightPointer`: `(value & 0xffffff8000000000) == 0xffffff8000000000` 固定。
  - MTE allocation tag（42-bit の bits 59:56）を保存しない。
  - PID hash の `hashTable = descriptor | 0x00ff000000000000` 固定（39-bit 用）。
  - `rootVA` / aperture の `virtualStart` に `0xfffffd...` 物理アパーチャ別名を許さない。
  - page-table walk の L1 index mask が `0x7ff` 固定（42-bit は 6-bit `0x3f`）。
  - aperture range 配列 16 個、`readWord` 上限 64 回。
- `jinsb/terminus/krw/krw_ext.m` には `krw_physical_aperture_globals` はあったが
  `krw_pid_hash_descriptor` は未公開だった（engine の PID 高速解決にも使える）。

### 2.2 ANE+bulk 読みが遅い理由

`krw_bulk.m` の `KRWBulkRead` は 1 回の copyout が **16 バイト window**（`bulkReadCount=4 × 4B`）で、
window が変わるたびに：

1. `setBulkReadDataPointer(windowStart)` → ANE の `write64MaxAtAddress`（非単調アドレスでは
   `composedWrite64AtAddress` = zero ロード + max ロード）でキャッシュのデータポインタを書き換え、
2. `waitForBulkReadDataPointer` で `host_statistics64` を `usleep(1000)` 間隔でポーリング、
3. `BulkHostStatisticsFill` で 16 バイト copyout、

を行う。1 回の `krw_kreadbuf(8B)` でもポインタ更新が入り、スキャンでは 16 バイトごとにこれが発生する。
実測値からの逆算：

- `scan_number`: 229,376 B = 14 ページ（16 KiB）= 14,336 window を 161 秒
  → **約 11 ms / 16B window**（1.4 KB/s）。
- `attach`（全プロセス走査）: allproc の各 `proc` で pid・p_comm/p_name・proc_ro・ucred・uid/gid を
  個別に読むため 1 プロセスあたり約 6〜8 reads。非連続アドレスでポインタ更新（2 map の場合は
  zero+max の 2 回の ANE ロード）がほぼ毎 read 発生。加えて `attach` は名前解決のため
  `list_processes` 相当の全走査を行う。
- `list_regions`: vm_map entry ごとに start/end/flags/object/next を個別読み（1 entry 約 5 reads）、
  さらに `MEBuildModules` が読み取り可能リージョンごとに Mach-O ヘッダ 32B + load commands を
  個別読みするため、数千〜数万 reads × 11〜50 ms。
- `read_memory` 64B（0.86 秒）: 対象解決（allproc 走査 + proc_ro/task/map/pmap 読み ≈ 10〜数十 reads）、
  page-table walk 3 reads、64B のページ読み（16B window × 4）をすべて ANE+bulk で実行した結果。
- 参考: `init` は `krw_init` 内で既に ANE を起動しているため、ANE+bulk では `carrier=ane+bulk` のまま
  0.7 秒で起動していた（bulk session は engine が `krw_kread_bulk_session_begin()` で開いていた。
  「bulk 未使用」ではなく「bulk の 16B window 更新が高コスト」である）。

---

## 3. 変更点

### 3.1 Terminus（`jinsb/terminus/krw/`）

- **`krw_socket.m`**: Cyanide Terminus beta-9（`Cyanide/terminus/sources/krw/krw_socket.m`）と同期。
  - `SocketCanonicalPointer` / `SocketPreflightPointer(raw, bits, kernelUsesMTE)` /
    `IsSocketPreflightPointer(..., kernelUsesMTE)`（39/42-bit、42-bit は PAC を落としつつ
    bits 59:56 の MTE tag を保持）。
  - `IsSocketAperturePointer` / `SocketMappingPointer` / `IsSocketMappingPointer`
    （42-bit の `0xfffffd...` 物理アパーチャ別名を許可）。
  - `vaBits` を `staticKernelBase >> 40` から判定（`0xffffff`=39, `0xfffffe`=42）、
    L1 index mask を 42-bit で `0x3f` に。
  - PID hash の `hashTable` を `SocketPreflightPointer(descriptor, vaBits, kernelUsesMTE)` から構築、
    index ガードを `index > mask` に。
  - `rootVA` / aperture の `virtualStart` / `mapped` / `virtualEnd-1` を `SocketMappingPointer` で検証。
  - aperture range 配列 16 → 64、live range count の上限 64、setup read 上限 64 → 256。
  - jinsb `[ext]` の `#import "krw_ext.h"` と `KRWExtSettleAsyncStores(1200)`（two-map 非同期 store の
    可視化待ち）は維持。
- **`target.h` / `target.m`**:
  - `KRWTarget` に `kernelUsesMTE` を追加。iPad Air 5 M1（`iPad13,16/17` の 24A435/24A437/24A446、
    PAC が bits 59:56 に入る唯一の 42-bit 例外）だけ `NO`。iPhone18,3 は `YES`（Cyanide beta-9 と同じ判定）。
  - `socketCompatible` を
    `allSocketGlobals && ((addressPrefix == 0xffffff && (legacyGeometry || hwxCPUSubtype == 3)) || addressPrefix == 0xfffffe)`
    に変更（42-bit で 4 つの socket globals が揃っていれば socket を選択。39-bit の既存条件は維持）。
  - `socketOptional = !legacyGeometry || addressPrefix == 0xfffffe`。
    42-bit で socket setup が **クリーンに** 失敗した場合は ANE+bulk にフォールバックし、
    `run_exploit` 自体は従来どおり成功する。cleanup 失敗時は従来どおり fatal（panic 回避優先）。
- **`krw_ext.h` / `krw_ext.m`**:
  - `krw_pid_hash_descriptor(uint64_t *address)` を追加（v3-clean `krw_private.m` と同実装。
    `context->_target.socketPIDHashDescriptor + slide`。未解決なら `KRWStatusNotReady`）。
  - `krw_uses_socket_carrier(void)` を追加（`krw_ext_socket_carrier()` の別名）。

補足: `jinsb/terminus/kaslr/kernel_layout.c` は 42-bit バンド・socket globals 解決・aperture 解決の
コードを v3-clean と同一に持っており、既に実機で `apertureReady=true` を確認済みのため変更していない
（v3-clean との差分は RemoteCall と `[ext]` の beta 対応のみ）。`krw_deinit` の socket queue 6 ワード復元・
ANE quiesce の順序も既存コードのまま維持している。

### 3.2 メモリエンジン（`jinsb/MemoryEngine.m` / `MemoryEngine.h`）

- **PID hash 高速化**: `krw_pid_hash_descriptor` をセッション開始時に解決し、
  `MEPIDHashFind`（ミキサは Terminus と同じ 32-bit hash、proc + 0xa0 の `p_pidhashlink`、
  bucket は最大 64 段、PID を `proc + procPidOffset` で検証）を `MEAllProcFind` の先頭に追加。
  失敗時は従来の allproc 走査へフォールバック。`MERead` / `get_value` / `scan_number` / `attach {pid}` の
  対象解決が数 reads になる。`list_processes` は従来どおり allproc 全走査（表示順・重複排除不変）。
- **attach の PID 直接解決**: `attach` で pid 指定時は `MEAllProcFind` で直接 proc エントリを構築し、
  全プロセス一覧を作らずに済むようにした（名前指定時は従来どおり一覧から完全一致→大小無視）。
- **性能計測（ms）**:
  - `jinsb_engine_start`: `krw_init` / `krw_process_layout` / bulk begin / セッション開始合計。
  - `jinsb_engine_process_list`: 一覧取得時間。
  - `jinsb_engine_attach`: 合計 + lookup 時間 + プロセス数。
  - `jinsb_engine_regions` / `MEFirstScanLocked`: resolve / vm_map walk / modules / スキャン時間。
  - `jinsb_engine_read_memory` / `get_value` / `MELog`: `[mng] read_memory ... in X ms (resolve ..., walk/read ...)` 等。
  - `jinsb_engine_scan_number`: `elapsedMs` / `throughputMBps` を返し、`[mng] scan_number ... bytes in X ms (Y MB/s)` をログ。
  - `jinsb_engine_status`: `timings` 辞書
    （`krwInitMs`, `sessionStartMs`, `layoutMs`, `bulkBeginMs`, `stopMs`, `listProcessesMs`, `attachMs`,
    `listRegionsMs`, `readMemoryMs`, `getValueMs`, `scanMs`, `scanThroughputMBps`, `resolveMs`, `rangeReadMs`,
   `lastReadBytes`, `lastScanBytes`, `lastKreadCalls`, `lastKreadBytes`, `kreadCallsTotal`, `kreadBytesTotal`）
   と直近の `bench` を返す。
- **`jinsb_engine_benchmark`（新規）**: 読み取り専用の簡易ベンチ。既定は jinsb 自身の pid（attach 不要・安全）。
  - `kernelRead8` / `kernelRead64`: `krw_kreadbuf` 生レイテンシ（平均 µs）。
  - `pageWalk`: `METranslate` 平均 µs。
  - `pageRead16K`: 物理アパーチャ別名からの 16 KiB ページ読み（MB/s）。
  - `readMemory64`: `MERead` 64B（resolve + walk + read の全経路）avg/min/max ms。
  - `scan`: I32=1 の初回スキャンを `scanBytes` 予算で実行（bytes / ms / MB/s / hits）。既存のスキャン結果は
    保存・復元する。
  - 各サブベンチは `kreadCalls` / `kreadCallsPerWalk` / `kreadCallsPerPage` / `kreadCallsPerRead` を返し、
    `attach` / `list_regions` / `read_memory` / `get_value` / `scan_number` も `kreadCalls` / `kreadBytes` を返す
    （`MEKReadStatus` で全 `krw_kreadbuf` 呼び出しを数えるボトルネック特定用カウンタ）。
  - socket では既定 `reads=100, pages=16, scanBytes=1 MiB`、ANE 退避時は誤って長時間ブロックしないよう
    `reads=5, pages=1, scanBytes=16 KiB`（上限 64 KiB）に自動縮小。

### 3.3 MCP / ドキュメント

- `jinsb/MCP.m`: `mem_bench` ツール（`{pid?, reads?, count?, pages?, scanBytes?, maxBytes?}`）と
  `run_action {"action":"mem_bench"|"bench", ...}` を追加。`engine_status` の説明に `timings` / `bench` を追記。
- `tools/mcp_smoke.py`: REQUIRED_TOOLS に `mem_bench` を追加し、`--memory` 時に `mem_bench` を実行。
- `MCP.md`: ツール数 35 → 36、`mem_bench` と計測フィールド、オーナー確認手順を更新。

---

## 4. 性能比較（修正前 → 修正後）

| 操作 | 修正前（実機・ANE+bulk） | 修正後の期待値（socket） | 計測方法 |
|---|---|---|---|
| `run_exploit` | 0.7 秒 | socket setup 分の追加あり（`timings.krwInitMs` で確認。ANE フォールバック時は従来並み） | `engine_status.timings.krwInitMs` / `[K] persistent KRW session ready ... (krw_init ... ms)` |
| `attach {"pid":983}` | 43 秒 | **< 1 秒**（PID hash 直接解決で通常は ms 台） | `attach.elapsedMs` / `lookupMs` |
| `list_regions` | 93 秒 | **< 1〜2 秒** | `list_regions.elapsedMs`（resolve / walkMs / modulesMs） |
| `read_memory` 64B | 0.86 秒 | **< 10 ms**（理想は数 ms 以下） | `read_memory.elapsedMs` / `mem_bench.readMemory64.avgMs` |
| `get_value` I32 | 0.89 秒 | **< 10 ms** | `get_value.elapsedMs` |
| `scan_number` I32=1 4 MiB | 161 秒で 229,376 B（1.4 KB/s） | **数 MB/s 以上**（1 MiB を < 1 秒、16 MiB を数秒） | `scan_number.throughputMBps` / `mem_bench.scan.mbps` |
| `krw_kreadbuf` 8B | bulk: 約 11 ms/window 相当 | socket: 数 µs/read（`kernelRead8.usPerRead`） | `mem_bench.kernelRead8` |
| 16 KiB ページ読み | 16B window × 1024 = 数十秒 | socket: 2048 回の 8B `recv`（`pageRead16K.mbps`） | `mem_bench.pageRead16K` |

> 注: 修正後の数値は本環境（Windows、実機なし）では未計測。構造上、socket carrier では
> `krw_kreadbuf` が ANE モデルロード・`host_statistics64` ポーリングを一切行わず、
> `socketCarrierReadAtAddress` が 8 バイトごとに `recv(MSG_PEEK)` するだけになる。
> 1 ページ 16 KiB = 2048 回の syscall、1 read 64B = 8 回の syscall + ページ walk 3 回 + PID hash 解決数回。
> `scan` 16 MiB = 1024 ページ × (2048 recv + 3 walk read) ≈ 210 万 syscall で、v3-clean と同程度の数 MB/s 帯。

---

## 5. 既知の制約・リスク

1. **実機未検証**: 42-bit socket setup が iPhone18,3 / 24B156 で成功するかは Breaker の実機確認が必要。
   失敗してもクリーンな失敗なら ANE+bulk へフォールバックする（`[K] KRW socket carrier unavailable (...);
   staying on ANE` と `carrier=ane+bulk`）。cleanup 失敗（`cleanup` / `restore failed` / `retained`）は
   panic 回避のため従来どおり fatal。
2. **`run_exploit` の起動時間**: socket carrier を使う場合、`krw_init` の ANE 起動後に socket セットアップ
   （一時 bulk session でのカーネル構造読み、ANE 停止/quiesce、queue 6 ワード差し替え）が入るため、
   0.7 秒から増える可能性がある。`timings.krwInitMs` / `layoutMs` / `bulkBeginMs` で切り分け可能。
   ANE フォールバック時は従来どおり。
3. **ANE フォールバックは依然遅い**: socket setup が使えないカーネル・状況では ANE+bulk の 16B window
   制約が残る（本タスクの範囲は socket 有効化による高速化）。
4. **プロファイル依存**: `procPidHashLink=0xa0`、`p_comm=0x55c`、`p_name=0x56d`、ucred offset 等は
   v3-clean / 24B156 の既存値。42-bit の `vaBits` / MTE / aperture はカーネルレイアウトから導出。
   iPad Air 5 M1 の MTE 例外のみ機種判定（`hw.machine` + build）。
5. **socket 停止順序**: 既存の `krw_deinit`（bulk end → quiesce → socket queue 6 ワード復元 → fd close →
   page unmap）を変更していない。アプリのクラッシュ/強制終了は引き続きカーネルパニック要因なので、
   必ず Stop KRW / `stop_exploit` で閉じる。
6. **`mem_bench` の副作用**: スキャン結果は保存・復元するが、ベンチ中に `gTimings` の一部
   （`resolveMs` / `readMemoryMs` / `scanMs` / `scanMBps` / `lastScanBytes`）が更新される。
   既定対象は jinsb 自身の pid で、書き込みは一切行わない。
7. **8 バイト recv 上限**: upstream / v3-clean と同じく 1 回の `recv` は 8 バイトまで。大きな recv で
   カーネル queue の `sb_cc` を操作する最適化は panic リスクがあるため行っていない。

---

## 6. オーナー / Breaker 検証手順

### 6.1 取得・インストール

1. Release `mcp-overlay-latest`（または本ブランチの CI artifact）から `jinsb-mcp-overlay-unsigned.ipa` と
   `.sha256` を取得し、SHA256 を照合。
2. arm64e / arm64e.x1 を保持する署名ツールで署名し、直接インストール（LiveContainer 不使用）。
3. サイドロードツールの「メモリ制限バイパス」系機能は **OFF**。
4. 起動 → Log タブで MCP URL / token を確認。`tools/mcp_smoke.py`（`--memory` 付き）でも可。

### 6.2 メモリ参照の数値確認

```jsonc
// 1) セッション開始
// tools/call run_exploit {}
// 2) 状態確認（carrier が "socket"、socketCarrier=true、apertureReady=true、pidhash はログで ok）
// tools/call engine_status {}
// 3) 簡易ベンチ（既定は jinsb 自身。reads/pages/scanBytes 省略で socket 既定値）
// tools/call mem_bench {}
// tools/call run_action {"action":"mem_bench"}
// 4) 従来の操作
// list_processes -> attach {"pid":<jinsb または SpringBoard>} -> list_regions
// read_memory {"addr":"0x...","length":64}
// get_value {"addr":"0x...","type":"I32"}
// scan_number {"value":"1","type":"I32","maxBytes":16777216,"mode":"new"}
// get_results {"count":5} -> clear_results
// write_gate {"enabled":true} -> set_value ... -> write_gate {"enabled":false}
// stop_exploit / Stop KRW
```

期待される確認ポイント：

- `engine_status.carrier == "socket"`、`socketCarrier == true`、`bulkRead == false`。
- ログに `KRW carrier selected: socket`（および `KRW inspecting socket carrier state`）。
- `engine_status.timings` と各ツールの `elapsedMs` / `throughputMBps`：
  - `attach` < 1 秒、`list_regions` < 1〜2 秒、`read_memory` 64B < 10 ms、`get_value` < 10 ms。
  - `scan_number` `maxBytes=16777216` が数秒・数 MB/s 以上。
  - `mem_bench`: `readMemory64.avgMs < 10`、`pageRead16K.mbps` が高い（数 MB/s 以上）、
    `scan.mbps` が数 MB/s 以上、`kernelRead8.usPerRead` が数 µs 台。
- `timings.krwInitMs` で `run_exploit` の起動時間を記録（0.7 秒から増えた場合は値とログを報告）。
- `stop_exploit` 後に `krw_deinit=0`、`[K] persistent KRW session closed (krw_deinit=0, ... ms)`、
  `[mng] stop_exploit: kernel state restored; write gate closed`、パニックなし。
- もし `carrier == "ane+bulk"` のままなら、`get_logs {"tail":400}` で
  `KRW socket carrier unavailable (...)` の理由を採取して報告（フォールバック自体は安全）。

### 6.3 回帰確認

- Inject / Pump / Hook、MilkyWay / NetHUD / 2nd、EspDemo（canvas / layers / image、タッチ貫通）、
  HUD、screenshot が従来どおり動くこと。
- 特に `kernel_run`（Inject のブートストラップ）は 42-bit socket carrier 上でも同じ `krw_init` /
  `krw_deinit` を通るため、Inject の成否と `[K] RESULT` ログ、`krw_deinit=0` を確認する。

---

## 7. CI / Release / 成果物

- ブランチ: `mem-fast`（`mcp-overlay` 939f21a から分岐）
- 実装コミット: `17e16e7`（42-bit socket carrier ポート + 計測/ベンチ）、`f55012a`（kread カウンタ・
  socket setup タイミング・docs/smoke/report）
- CI run（初回ビルド確認）: https://github.com/shafuneko/jinsb/actions/runs/52955898913
  （commit `17e16e7`、success）
- CI run（最終ビルド・公開）: https://github.com/shafuneko/jinsb/actions/runs/52956526856
  （commit `f55012a`、success、runner `macos-26-intel` / Xcode SDK 26.5）
- Release: `mcp-overlay-latest`（`workflow_dispatch` `publish=true`。リリースノートのとおり
  commit `f55012a` の成果物に更新済み）
- IPA: `jinsb-mcp-overlay-unsigned.ipa`（3,386,278 bytes）
- **IPA SHA256**: `372e22de79ae58f42411bc09938cefaa0bec5b4c92b42ccf4e40d4751f148921`
- **`lipo -archs`**: `arm64e unknown(16777228,12)`
- fat check: `fat arm64 slices, cpusubtypes: [2, 12]` / `FAT CHECK OK: arm64e + arm64e.x1`
- symbol check: `Mach-O slices checked: 2; symbols present: ['_esp_demo_handle', '_esp_demo_status',
  '_overlay_hud_commit', '_overlay_hud_show']` / `SYMBOL CHECK OK`
- ビルド警告: 既存の未使用定数・block の implicit retain self・deprecated `keyWindow` のみ。
  今回追加したコード由来の warning / error はなし。
- Release URL: https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest

---

## 8. 未解決点

- 実機での 42-bit socket carrier 初期化・性能・`krw_deinit` 復元・panic 有無の確認（Breaker）。
- `run_exploit` 起動時間が 0.7 秒からどこまで増えるかの実測（socket setup の ANE bulk reads が支配的。
  必要なら `[K]` ログのステージ時間を追加可能）。
- socket が使えない環境向けの ANE+bulk 高速化（16B window 制約の回避）は本タスク範囲外。
