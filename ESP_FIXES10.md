# ESP Fixes10 — Inject フェーズの primitiveActive / krw_info 修正（42-bit ANE）

対象ブランチ: `esp`（コード commit `5188abe`、親 `7221464` / `14d1fc5`、ベース `76f5958`）
関連: [ESP.md](ESP.md), [MCP.md](MCP.md), [ESP_FIXES9.md](ESP_FIXES9.md), [ESP_FIXES8.md](ESP_FIXES8.md), [README.md](README.md)

## 0. ビルド / テスト / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53045135592>（`success`、3m25s、`macos-26-intel`、Xcode SDK 26.5）
- ホストテスト: `node tools/test_knivesesp.js` → **226 checks PASS**、`node tools/test_knivesesp_mem.js` → PASS
- Release `mcp-overlay-latest`: `jinsb-mcp-overlay-unsigned.ipa` **3,714,752 bytes**、
  SHA256 **`02588964c26208bc54a310d062ff9d26547989a550f6f71142dc0ca7296b5a62`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）
- 実機確認は本ワーカーでは未実施。§3 の手順で Breaker / オーナーが確認する。

## 1. 事象（fixes9 実機ログ / iPad13,4 / 24B119）

```
[KS] KRW carrier selected: ANE (inject phase; fallback allowed)
[KS] KRW ready: slide=0x000000003c8f0000 base=0xfffffe00438fc000
[K] 0.0 s: kernel read/write ready (slide 0x0, ANE carrier, footprint 19 MB)
[K] 0.0 s: process layout ready (footprint 19 MB)
[KS] [SBX] FAIL kernel read/write or the process layout is unavailable
[K] RESULT: no sandbox extension for the data volume (kernel read/write or the process layout is unavailable)
```

- `krw_init` は成功し `KRW ready: slide=0x3c8f0000` を出したが、その後 Kernel.m の `krw_info()` は
  `{slide=0, base=0}` を返し、`[K] kernel read/write ready (slide 0x0, ...)` になった。
- 原因: fixes9 の inject-phase early-return が `_target.socketCompatible` を YES のまま
  `selectRuntimePrimitives`（ANE ペア）だけ設定していた。`KRWContext -isPrimitiveActive` は
  `![self supportsStableSocketCarrier] || [self isStableSocketCarrierActive]` を要求するため、
  `supportsStableSocketCarrier` が YES（socket globals あり・42-bit）かつ socket carrier 未 active で
  `isPrimitiveActive` = NO になっていた。
- `krw_info()`（krw_api.m）は `if (!gContext.primitiveActive) return info;` で zero を返し、
  `krw_is_ready()` / `sandbox_token.m` も失敗 → sandbox extension 未発行 → Inject が
  `no sandbox extension for the data volume` で失敗。

## 2. 修正内容（`jinsb/terminus/krw/krw.m`）

inject-phase（42-bit）の early-return を次のように変更:

```objc
if (injectPhase && vaBits == 42) {
    // [fixes10] Clear socketCompatible/socketOptional BEFORE selecting primitives so
    // supportsStableSocketCarrier becomes NO and isPrimitiveActive() is YES for the ANE pair.
    _target.socketCompatible = NO;
    _target.socketOptional = NO;
    [self selectRuntimePrimitives];
    [self emit:@"KRW carrier selected: ANE (inject phase; fallback allowed)"];
    if (![self isPrimitiveActive]) {
        return [self fail:@"inject phase ANE primitives did not become active" code:99 error:error];
    }
    [self emit:[NSString stringWithFormat:
        @"KRW inject phase carrier ready: ANE, socketCompatible=%d, slide=%@",
        _target.socketCompatible ? 1 : 0, KRWHex64(self.slide)]];
    return YES;
}
```

- `_target.socketCompatible = NO`（＋`socketOptional = NO`）により `supportsStableSocketCarrier` が NO になり、
  `isPrimitiveActive` は ANE primitives (`_primitives.read/write` 設定済み・`ready` YES) で YES になる。
  → `krw_info()` が `gContext.slide` / `gContext.runtimeKernelBase` を返す → Kernel.m の
  `kernel read/write ready (slide=0x3c8f0000, ...)` が正しくなり、`krw_sandbox_issue_tokens` の
  `krw_is_ready()` が成功して sandbox extension が発行される。
- 再発防止として early-return 内で `isPrimitiveActive` を確認し、NO なら
  `inject phase ANE primitives did not become active` で `krw_init` を失敗させる（KRW ready なのに
  primitiveActive NO という矛盾状態を作らない）。
- 追加ログ `KRW inject phase carrier ready: ANE, socketCompatible=0, slide=0x...` で Inject 中の
  carrier / socketCompatible / slide を明示。
- persistent engine（Start KRW / MCP `run_exploit`）の 42-bit は従来どおり socket+guardian 必須・
  ANE フォールバック禁止（`socketRequired = !injectPhase && vaBits == 42`）のまま。39-bit の既存挙動も不変。
- fixes8 の guardian AF_UNIX 戦略 A/B、Start KRW 非ブロック化、背景 footprint 修正はそのまま。

## 3. 実機確認手順（iPad13,4 / 24B119）

1. 新 IPA（§0 のサイズ/SHA256）を署名してインストール。
2. **Inject**:
   - 期待ログ:
     ```
     KRW carrier selected: ANE (inject phase; fallback allowed)
     KRW inject phase carrier ready: ANE, socketCompatible=0, slide=0x...
     KRW ready: slide=0x...
     [K] ... kernel read/write ready (slide=0x... , ANE carrier, footprint ... MB)   ← slide が 0 でない
     [K] ... read-write sandbox extensions: N
     [INJ] ...
     ```
   - Inject が最後まで完了し、SpringBoard に tweaks が入ること。
3. **Start KRW**（persistent, 42-bit）:
   - `[K] ... persistent KRW session ready: ... socket carrier ...`
   - `[guardian] AF_UNIX channel established by A0/B0 ...` → `socket carrier guardian armed` →
     `KRW carrier selected: socket (kernelUsesMTE=0)`。
   - guardian/ソケットが失敗した場合は ANE に落ちず
     `ANE fallback disabled; socket carrier required: ...` で Start KRW failed（理由を共有）。
4. **MCP `run_exploit`**: 同様に persistent 42-bit は socket+guardian 必須。`engineReady` は socket 成功時のみ true。
5. 既存確認: KnivesESP ON で respring しない、位置情報バックグラウンド維持、footprint 安定、Stop KRW 正常。

## 4. 既知の制限・未確認点

- 実機未確認。fixes10 のログで Inject の slide が非ゼロになり sandbox extension が発行されることを確認する。
- persistent の guardian AF_UNIX 戦略（A0 コンテナ tmp / B0 SpringBoard bind）が通るかは依然として実機ログ待ち。
  全戦略失敗時は 42-bit persistent はエラーで失敗する（ANE には落ちない）。
