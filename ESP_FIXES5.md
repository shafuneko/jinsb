# ESP 修正第5弾（M1 iPad: attach 後のカーネル読み EFAULT 修正 — 42-bit 非MTE の PAC ビット正規化）

対象: `shafuneko/jinsb` の `esp` ブランチ（ベース `ee90ee2`、ESP_FIXES4 / KnivesESP v1.0.7 / 上流 2.3.0 マージ済み）。
本修正は KRW カーネル読み書きのアドレス正規化のみで、ゲームプロセスへの書き込み・注入は行わない（read-only のまま）。
既存の MTE 判定（`KRWKernelUsesMTE`）、MCP、ScriptCanvas、KnivesESP、上流 2.3.0 は維持。

## 1. 実機検証結果と原因（M1 iPad13,4 / 24B119）

device log で確認できたこと:
- `[KS] KRW target derived: ANE subtype 4 (iPad13,4/24B119), kernelUsesMTE=0 (detected=0, FEAT_MTE=0, source=sysctl)` ✅
  （ESP_FIXES4 の MTE 判定修正は有効。Inject の kernel data abort は解消）
- Inject: `RESULT: SpringBoard call channel ready`、`[INJ] jinsb 2.3.0` ✅
- Log タブ **Start KRW**: `persistent KRW session ready ... socket carrier, 42-bit VA` → `attach pid=528 name=Game ...` ✅
- その後 KnivesESP が `err=/Game module not found`、約 5 秒ごとに
  `[K] KRW error -4: kreadbuf 0xf4fffe17e3ef4158 failed: stable socket read copied -1 of 8 bytes at 0xf4fffe17e3ef4158 errno=14`
  （`engine=OK cam=NO pos=- reads=0`）。

原因:
- 失敗アドレス `0xf4fffe17e3ef4158` は **bits 59:56 = `0x4` の PAC 付きカーネルポインタ**
  （canonical は `0xfffffe17e3ef4158`）。M1 iPad は MTE を使わない 42-bit カーネルで、ヒープ／proc／task／vm_map の
  ポインタの上位 4bit は PAC 署名。
- `KRWIsCanonicalKernelAddress()`（`krw_util.m`）は bits 59:56 を「カーネルタグ」として正規化して**検証だけ**を通し、
  carrier には元のアドレスをそのまま渡していた（`The carrier still receives the original tagged address.`）。
  MTE デバイス（iPhone 17）はタグ付きのまま渡すのが正しいが、**非 MTE の 42-bit iPad では PAC ビットが残った
  アドレスを socket carrier の `recv` に渡すと EFAULT（errno=14）** になる。
- Game の attach 自体は成功するが、その後の `jinsb_engine_regions` 等が task/vm_map のポインタ（PAC 付き）を
  `krw_kreadbuf` に渡して失敗 → `/Game` モジュールが見つからず ESP が動かない。

## 2. 修正内容

### 2.1 `KRWCanonicalizeKernelAddress`（`jinsb/terminus/krw/krw_util.h` / `.m`）

```c
uint64_t KRWCanonicalizeKernelAddress(uint64_t address, uint32_t vaBits,
                                      BOOL kernelUsesMTE) {
    if (vaBits != 42 || kernelUsesMTE) return address;
    // 0xfffffd... の物理 aperture エイリアスは 42-bit 論理ポインタではなく、タグ/PAC を持たない
    if ((address >> 40) == UINT64_C(0xfffffd)) return address;
    const uint64_t mask = (UINT64_C(1) << 42) - 1;
    uint64_t value = address & mask;
    if (value & (UINT64_C(1) << 41)) value |= ~mask;
    return value;
}
```

- `vaBits == 42 && !kernelUsesMTE`（M1/M2 iPad）: 42bit マスク＋bit41 符号拡張で bits 59:56 の PAC を落とす。
  例: `0xf4fffe17e3ef4158` → `0xfffffe17e3ef4158`（device log の EFAULT アドレス）。
- `kernelUsesMTE == YES`（iPhone 17）: 元の MTE タグ付きアドレスを**そのまま保持**（回帰なし）。
- `vaBits == 39`: 変更しない。
- **物理 aperture エイリアス `0xfffffd...` はそのまま保持**する（`IsSocketAperturePointer` と同じ扱い）。
  42bit マスク＋符号拡張を盲目的にかけると `0xfffffd...` が `0x000001...` に化けてしまうため。
  MemoryEngine の fast read / write gate はこのエイリアスを `krw_kreadbuf`/`krw_kwritebuf` に渡すので必須の保護。
  （検証時点でこのケースをホストテストに追加し、修正済み。）
- `KRWIsCanonicalKernelAddress()` は従来どおり検証用（canonical 化後も素通りする）。コメントのみ更新。

### 2.2 適用箇所（carrier に渡す前の共通入口）

- `jinsb/terminus/krw/krw.m`:
  - `KRWContext (InternalAPI)` に `- (uint64_t)canonicalKernelAddress:(uint64_t)address;` を追加。
    実装は `KRWCanonicalizeKernelAddress(address, KRWTargetVABits(&_target), _target.kernelUsesMTE)`。
    `KRWTargetVABits` は socket carrier と同じ規則（`staticKernelBase >> 40 == 0xffffff` → 39、それ以外 → 42）。
  - `readAtAddress:output:size:error:` / `writeAtAddress:input:size:error:` で
    `const uint64_t canonical = [self canonicalKernelAddress:address];` してから
    `_primitives.read` / `_primitives.write`（socket / ANE）へ渡す。
    → `krw_kreadbuf` / `krw_kwritebuf` 経由の全て（MemoryEngine の attach 後 regions/read/get_value/scan、
    ESP の fast read、Inject の `kernel_run`、socket/ANE の読み書き）が canonical アドレスで動く。
  - `aneReadAtAddress:` / `aneWriteAtAddress:` の入口でも同様に正規化（ANE 直接呼び出しの防御）。
  - 最初にアドレスが変わったときだけ（`_Atomic int` で 1 回）ログ出力:
    `KRW 42-bit non-MTE kernel address canonicalized for the carrier (0x... -> 0x...; PAC bits 59:56 stripped)`
    （`[K] ...` として実機ログに残る。以降は spam しない）。
- 直接 ANE / bulk / socket の入口を呼ぶ経路も防御的に正規化（`[self canonicalKernelAddress:address]`）:
  - `jinsb/terminus/krw/krw_ane_read.m`: `aneRead64AtAddress:value:error:`
  - `jinsb/terminus/krw/krw_ane_write.m`: `zero64AtAddress:loadResult:error:`、`write64MaxAtAddress:value:loadResult:error:`、
    `composedWrite64AtAddress:value:zeroLoadResult:maxLoadResult:error:`、`write64ExactAtAddress:value:error:`
    → `krw_kmax64` / `krw_kwrite64_exact` / `krw_kzero64` の ANE フォールバック経路（`Kernel.m` の kernel store）も安全。
  - `jinsb/terminus/krw/krw_bulk.m`: `observedWrite64AtAddress:value:error:`
  - `jinsb/terminus/krw/krw_socket.m`: `socketCarrierReadAtAddress:output:size:error:`、
    `socketCarrierStoreChunkAtAddress:input:size:error:`、`socketCarrierWriteAtAddress:input:size:error:`
- MemoryEngine 側は変更不要: `MEPointerForAccess` が bits 42 で raw の上位 4bit を保持するため、PAC 付きアドレスが
  `krw_kreadbuf` に渡るが、KRW の共通入口で canonical 化される。`MEIsKernelPointer` / `MECanonicalize` は
  既にビットを落として検証しており影響なし。`_target.kernelUsesMTE` は `KRWTargetConfigure` で設定済み。

## 3. ホストテスト

```
$ node --check source/tweaks/KnivesESP/tweak.js
$ node tools/test_knivesesp.js
191 checks PASS / 0 FAIL
ALL KNIVESESP HOST TESTS PASSED
```

- 旧 186 checks から **5 checks 追加**（191 checks）。
- 追加（`tools/test_knivesesp.js` §5b2）:
  - `krw_util`: `KRWCanonicalizeKernelAddress` の実装（42bit かつ非 MTE のみ、aperture `0xfffffd` は不変、
    42bit マスク＋bit41 符号拡張）とヘッダ宣言の静的検証。
  - 同じ規則の JS ミラーで、device log の EFAULT アドレス `0xf4fffe17e3ef4158` → `0xfffffe17e3ef4158`、
    canonical アドレスは不変、別 PAC パターン `0xc0fffe17e3ef4158` → `0xfffffe17e3ef4158` を検証。
  - MTE カーネル（`kernelUsesMTE=YES`）のタグ付き 42-bit アドレス、42-bit aperture エイリアス、39-bit アドレスが
    変更されないことを検証。
  - `krw_internal.h` の `canonicalKernelAddress:` 宣言、`krw.m` の `KRWTargetVABits` と
    `readAtAddress:` / `writeAtAddress:` / ANE 入口での正規化・`noteCanonicalizedAddress:to:` ログ、
    `krw_ane_read.m` / `krw_ane_write.m` / `krw_bulk.m` / `krw_socket.m` の各入口での正規化を静的検証。
- 既存 186 checks（KnivesESP v1.0.7 の棒人間ボーン・日本語 prefs、MTE 判定、上流 2.3.0 取り込み等）は維持。
- 生成物（`default_source.json` / `esp-repo` / AppEngine）は今回変更なし（既存と一致）。

## 4. CI / Release / IPA

- コード commit: `0cb2377d2083959fb34dd71258dfef4580dad6eb`（`esp`、ベース `ee90ee2`）
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53021278964>（`success`、3m23s、`macos-26-intel` / Xcode SDK 26.5）
  - `Generate built-in source and tweak assembly` / `Host tests` 通過（生成物差分なし、`node tools/test_knivesesp.js` **191 checks PASS**）
  - `Build app`: `BUILD SUCCEEDED`
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `0cb2377` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,666,733 bytes**
  - SHA256: **`6c7d3fd918abfa8707e14e07a0749e57a433c1e8dcb7e1a432d0b6e4232b8fd3`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 156,672 bytes（SHA256 `31a64d2c7771930ed564605e7c2a7ca06477969b71f3be03ed991654374d89fc`）
- CI artifact の生成 assembly（`OverlayHUD` / `EspDemo` / `ScriptCanvas` / `ScriptCanvasHtml`）はリポジトリと SHA256 一致を確認。
  生成物（`default_source.json` / `esp-repo` / AppEngine）は今回変更なし。
- この CI/Release 値の追記は `[skip ci]` のドキュメントコミットで行う（ビルド対象コードは `0cb2377` と同一）。

## 5. 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストール。**本修正は read-only のみ**（ゲームへの注入・書き込みなし）。

1. **M1 iPad（iPad13,4 / iPadOS 27.2 24B119 等）— 最優先**
   - jinsb を開き、ログで `KRW target derived: ... kernelUsesMTE=0 (detected=0, FEAT_MTE=0, source=sysctl)` を確認。
   - **Inject** → パニックなしで `RESULT: SpringBoard call channel ready`。
   - 荒野行動（プロセス `Game`）を起動した状態で Log タブ **Start KRW** → `persistent KRW session ready ... socket carrier, 42-bit VA`、
     `attach pid=... name=Game`。この直後にログへ **1 回だけ**
     `KRW 42-bit non-MTE kernel address canonicalized for the carrier (0x... -> 0x...; PAC bits 59:56 stripped)`
     が出ること（`0xf4ff...` のような PAC 付きアドレスが `0xffff...` に変換される）。
   - 以前出ていた `KRW error -4: kreadbuf 0xf4ff... failed: stable socket read copied -1 of 8 bytes ... errno=14` が
     出ないこと。
   - `engine_status` で `attachedName=Game`、`list_regions` が成功（`/Game` モジュールが見つかる）こと。
   - KnivesESP 有効化後: ESP の進捗が `ESP: engine OK / cam OK / pos OK / avatars N ...` になり、
     `err=/Game module not found` が消えること。`espStatus().base` が `/Game` のベース（0x...）になり、
     `espStatus().cam.w/h` が取れること。試合で枠・棒人間ボーン・HP バー等が表示されること。
   - `mem.module(pid, "/Game")` 相当は `script_eval {"name":"com.34306.knivesesp","code":"mem.module(mem.attachedPid(), '/Game')"}` で
     確認できる（null でなく `start` が返る）。`read_memory` / `mem_bench` も成功すること。
   - 終了時は必ず **Stop KRW**（`krw_deinit=0`）→ アプリを閉じる。
2. **iPhone 17（MTE、既存機）の回帰**
   - ログで `kernelUsesMTE=1`（`FEAT_MTE=1` または `source=machine`）を確認。
   - `KRW 42-bit non-MTE kernel address canonicalized...` のログは**出ない**こと（タグ付きアドレスを保持）。
   - Inject → Start KRW → attach Game → `list_regions` / `/Game` モジュール取得 / ESP 表示が従来どおり動くこと。
     `mem_bench` の性能が従来並み（`timings.krwInitMs` など）であること。パニックなし。
3. **共通回帰**
   - MCP の `engine_status` / `list_processes` / `attach` / `list_regions` / `read_memory` / `scan_number` / `write_gate`
     と Stop KRW（`krw_deinit=0`）。
   - ESP（棒人間ボーン・日本語設定・NOTE 説明）、Start KRW / Game 自動 attach、上流 2.3.0 の Fonts / KeyboardStyle、
     ScriptCanvas / EspDemo / HUD が従来どおり。

## 6. 変更ファイル

- `jinsb/terminus/krw/krw_util.h`, `jinsb/terminus/krw/krw_util.m` — `KRWCanonicalizeKernelAddress`
  （42bit 非MTE の PAC ビット除去、aperture `0xfffffd...` と MTE/39-bit は不変）
- `jinsb/terminus/krw/krw_internal.h` — `- (uint64_t)canonicalKernelAddress:` 宣言
- `jinsb/terminus/krw/krw.m` — `KRWTargetVABits`、`canonicalKernelAddress:` / 1 回だけの正規化ログ、
  `readAtAddress:` / `writeAtAddress:` / `aneReadAtAddress:` / `aneWriteAtAddress:` での正規化
- `jinsb/terminus/krw/krw_ane_read.m` — `aneRead64AtAddress:` 入口の正規化
- `jinsb/terminus/krw/krw_ane_write.m` — `zero64AtAddress:` / `write64MaxAtAddress:` / `composedWrite64AtAddress:` /
  `write64ExactAtAddress:` 入口の正規化
- `jinsb/terminus/krw/krw_bulk.m` — `observedWrite64AtAddress:` 入口の正規化
- `jinsb/terminus/krw/krw_socket.m` — `socketCarrierReadAtAddress:` / `socketCarrierStoreChunkAtAddress:` /
  `socketCarrierWriteAtAddress:` 入口の正規化
- `tools/test_knivesesp.js` — fixes5 のユーティリティ／適用箇所テスト 5 checks 追加（191 checks）
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES5.md` を paths-ignore、Release ノートに Fixes5 追記
- `MCP.md` — 42-bit 非MTE の読み出しアドレス正規化（Fixes5）を追記
- `ESP.md` — リリース履歴に fixes5 を追記（§CI 後）
- `ESP_FIXES5.md` — 本レポート

## 7. 注意・残課題

- 実機確認は新 IPA で Breaker が実施する（実機 MCP は未操作）。M1 iPad13,4 / 24B119 で
  「Start KRW → attach Game → 正規化ログ 1 回 → `/Game` module 取得 → ESP 表示」の順を最優先で確認。
- 物理 aperture エイリアス `0xfffffd...` は正規化対象外（タグ/PAC を持たないため）。もし将来 `0xfffffd` 以外の
  非 42-bit 論理カーネルマッピングが追加された場合は、`KRWCanonicalizeKernelAddress` で同様に保護する必要がある。
- 39-bit カーネル（旧 iPhone）は今回の 42-bit 非MTE 問題の対象外として変更していない。
- 正規化ログは 1 回のみ（spam 防止）。複数回確認したい場合は再起動または KRW セッション再開始で再出力される
  （`logged` はプロセス内 static のため、同一プロセスでは 1 回だけ）。
- MTE 判定（`kernelUsesMTE`）が何らかの理由で M1 iPad で YES になった場合は同じ EFAULT が再発するため、
  ログの `kernelUsesMTE=0` と `canonicalized for the carrier` 行を必ず確認する。
