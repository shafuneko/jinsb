# ESP Fixes9 — Inject ブートストラップ中の ANE 許可（42-bit）

対象ブランチ: `esp`（コード commit `14d1fc5`、親 `c15356d` / `215ab75`、ベース `76f5958`）
関連: [ESP.md](ESP.md), [MCP.md](MCP.md), [ESP_FIXES7.md](ESP_FIXES7.md), [ESP_FIXES8.md](ESP_FIXES8.md), [README.md](README.md)

## 0. ビルド / テスト / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53042530048>（`success`、2m39s、`macos-26-intel`、Xcode SDK 26.5）
- ホストテスト: `node tools/test_knivesesp.js` → **225 checks PASS**、`node tools/test_knivesesp_mem.js` → PASS
- Release `mcp-overlay-latest`: `jinsb-mcp-overlay-unsigned.ipa` **3,715,414 bytes**、
  SHA256 **`f80eb030da281fa1baef8d6d3089f1826ac817432b1b618ea98d2a2e2088de5b`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）
- 生成 assembly（`EspDemo` / `OverlayHUD` / `ScriptCanvas`）は CI artifact と一致（native のみの変更）。
- 実機確認は本ワーカーでは未実施。§3 の手順で Breaker / オーナーが確認する。

## 1. 事象（fixes8 実機ログ / iPad13,4 / 24B119）

```
[KS] KRW inspecting socket carrier state
[KS] KRW ANE fallback disabled; socket carrier required: socket carrier page file open failed: Operation not permitted
[KS] KRW error -4: ANE fallback disabled; socket carrier required: socket carrier page file open failed: Operation not permitted
[K] RESULT: kernel read/write not available (-4): ...
```

- fixes8 で 42-bit の ANE フォールバックを廃止した結果、**Inject の `kernel_run` → `krw_init`** が
  `socket carrier page file open failed: Operation not permitted` で失敗するようになった。
- 原因: Inject の `krw_init` は **`/private/var` の sandbox extension 発行前**（Kernel.m で sandbox token を
  消費するのは `krw_init` 成功後の `krw_sandbox_issue_tokens`）かつ **SpringBoard bridge / hooks / dead-man
  チャネル開始前**（`inject_bootstrap` は同じ `kernel_run` の中で後から実行）に行われる。
  そのため `/private/var/tmp/jinsb_carrier_<pid>_<n>.bin` を開けず、guardian も張れない。
  Inject の KRW セッションは一時的で `kernel_run` の最後に `krw_deinit` で閉じられるため、上流 iPad でも
  実績のある ANE キャリアで問題ない。
- 以前（fixes6 まで）は 42-bit が常に ANE だったため Inject は通っていた。fixes7 で socket+guardian に戻し、
  fixes8 で ANE フォールバックを廃止したことで Inject まで失敗するようになった。

## 2. 修正内容

### 2.1 Inject フェーズ判定フラグ

- `jinsb/terminus/krw/krw_private.h`
  - `FOUNDATION_EXPORT void krw_set_inject_phase(BOOL enabled);`
  - `FOUNDATION_EXPORT BOOL krw_is_inject_phase(void);`
  を追加（Inject の一時セッションだけを識別するフラグ。persistent engine は設定しない）。
- `jinsb/terminus/krw/krw.m`
  - `static _Atomic BOOL gKRWInjectPhase;` と上記 2 関数を実装。
- `jinsb/Kernel.m` (`kernel_run`)
  - `#import "krw_private.h"` を追加。
  - `krw_init(logger)` の直前に `krw_set_inject_phase(YES);` を設定し、最初の `krw_init`（および
    generic S9 リトライの `krw_init`）が終わった直後に `krw_set_inject_phase(NO);` で解除。
  - 失敗して早期 return する場合も `krw_set_inject_phase(NO)` の後。設定は `krw_init` 呼び出しの間だけ。
  - `krw_process_layout` 失敗など `krw_init` 前の早期 return はフラグ未設定（既定 NO）。
- `jinsb/MemoryEngine.m`（Start KRW / MCP `run_exploit` の persistent engine）はこのフラグを**一切設定しない**
  （既定 NO のまま）。

### 2.2 krw.m の carrier 選択

`activatePrimitiveWithError:`:

```objc
const BOOL injectPhase = krw_is_inject_phase();
const uint32_t vaBits = KRWTargetVABits(&_target);
const BOOL socketRequired = !injectPhase && vaBits == 42;
if (injectPhase && vaBits == 42) {
    [self selectRuntimePrimitives];
    [self emit:@"KRW carrier selected: ANE (inject phase; fallback allowed)"];
    return YES;
}
```

- **Inject フェーズ（フラグ YES）かつ 42-bit**: socket carrier を試さず ANE を選択し、
  `KRW carrier selected: ANE (inject phase; fallback allowed)` をログ。Inject 終了時に `krw_deinit` で閉じる。
  **追記（Fixes10）**: この early-return で `_target.socketCompatible = NO; _target.socketOptional = NO;` を
  `selectRuntimePrimitives` より前に設定し、`isPrimitiveActive` / `krw_info()` が Inject 中も正しく
  有効になるよう修正した（fixes9 初回は socketCompatible が YES のままで `krw_info()` が slide 0 を返し、
  sandbox extension 発行が失敗していた）。詳細は [ESP_FIXES10.md](ESP_FIXES10.md)。
- **persistent engine（フラグ NO）かつ 42-bit**: 従来どおり
  - `socketRequired = YES`
  - socket globals 欠落時: `ANE fallback disabled; socket carrier required (42-bit target, ...)` で失敗
  - `openStableSocketCarrierWithError:` 失敗時（guardian 不可、ファイル open EPERM、AF_UNIX 全失敗など）:
    `ANE fallback disabled; socket carrier required: <理由>` で失敗（ANE に落ちない）
- **39-bit**: 既存どおり。Inject フェーズでは socket 失敗時に ANE フォールバックを許可
  （`aneFallbackAllowed = injectPhase || (!socketRequired && _target.socketOptional)`）、
  通常時は従来の `!legacyGeometry` の optional ルールのみ。
- ログ:
  - Inject（42-bit）: `KRW carrier selected: ANE (inject phase; fallback allowed)`
  - persistent socket 成功: `KRW carrier selected: socket (kernelUsesMTE=0)`
  - persistent socket 失敗: `KRW ANE fallback disabled; socket carrier required: ...` → `Start KRW failed` / MCP エラー
  - 39-bit Inject で socket 失敗: `KRW socket carrier unavailable (...); staying on ANE (inject phase; fallback allowed)`

### 2.3 その他（fixes8 から維持）

- CarrierGuardian の AF_UNIX 戦略 A（jinsb コンテナ tmp bind 等）/ B（SpringBoard bind+listen）と
  path/ret/errno/SBerrno ログ。
- persistent engine の非ブロック Start KRW UI（`_krwStarting` 即時解除、`attach_game` 8 秒上限・
  stop 要求で中断可能）。
- BackgroundKeeper の単一 background task 運用（20 秒ごとの再取得なし、expiration handler はログのみ、
  `@autoreleasepool` tick）による footprint リーク修正。
- 42-bit persistent では ANE フォールバック禁止のまま（オーナー指示維持）。
- carrier page/state ファイルは `/private/var/tmp` のまま。persistent 時は Inject 後の sandbox extension で
  jinsb が開き、SpringBoard の open/mmap は
  `[guardian] SpringBoard opened state/page files in /private/var/tmp ...` で確認できる。
  persistent で開けない場合は `ANE fallback disabled; socket carrier required: socket carrier page file open failed...`
  と明確に失敗する。

## 3. 実機確認手順（iPad13,4 / 24B119）

1. 新 IPA（§0 のサイズ/SHA256）を署名してインストール。
2. **Inject**:
   - 期待ログ: `KRW carrier selected: ANE (inject phase; fallback allowed)` →
     `[K] ... ANE carrier` / `[KS] KRW ready ...` → 通常どおり Inject 完了（SpringBoard に tweaks が入る）。
   - Inject 後に sandbox extension が発行される（`[K] ... read-write sandbox extensions: N`）。
3. **Start KRW**（persistent）:
   - guardian AF_UNIX の戦略ログ（`[guardian] SpringBoard opened state/page files ...`、
     `[guardian] AF_UNIX candidates: container tmp=...`、成功時は `AF_UNIX channel established by A0/B0`、
     `socket carrier guardian armed`）→ `KRW carrier selected: socket (kernelUsesMTE=0)`。
   - Start KRW の UI が STARTING で固まらず OPEN（carrier socket）になること。Game 未起動なら
     `attach_game: auto-attach skipped (...)` が 8 秒以内。
   - もし guardian/ソケットが失敗した場合: 42-bit persistent では ANE に落ちず
     `ANE fallback disabled; socket carrier required: ...` で Start KRW failed になる（理由を共有）。
4. **MCP `run_exploit`**:
   - 同様に persistent 42-bit は socket 必須。`engineReady` は socket 成功時のみ true。
5. 既存確認: KnivesESP ON で respring しないこと、位置情報バックグラウンド維持、footprint 安定、
   Stop KRW で guardian disarm / `krw_deinit=0`。

## 4. 既知の制限・未確認点

- **実機未確認**: Inject フェーズの ANE 復帰、persistent の guardian AF_UNIX 戦略（A0 コンテナ tmp または
  B0 SpringBoard bind）が実際に通るかは次回実機ログで確認する。
- **Inject の速度**: Inject フェーズは ANE + bulk read セッションで実行される（fixes6 までと同じ経路）。
  上流 iPad で実績はあるが、Inject にかかる時間は socket 時より長くなる可能性がある。
- **persistent で sandbox extension が無い場合**: Inject を経ずに Start KRW すると 42-bit persistent は
  `/private/var/tmp` のファイルを開けず、ANE に落ちず明確なエラーで失敗する（設計どおり）。
- **AF_UNIX 全戦略が sandbox に拒否された場合**: 42-bit persistent は socket 必須のため失敗する。
  失敗ログ（A0/A1/A2/B0/B1/B2 の path・ret・errno/SBerrno）を共有して次のチャネルを判断する。
