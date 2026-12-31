# Jetsam（Inject クラッシュ）調査メモと安全策

対象: `mcp-overlay` ブランチ / オーナー実機 iPhone18,3 (iPhone 17, 8 GB RAM) / iOS 27.2.1 (24B156) / ビルド 6cd2b9d（EspDemo 入り）
報告: `bug_type 298` (Jetsam), timestamp 2026-12-31 19:20:41, `largestProcess: jinsb`, `reason: vm-pageshortage`, カーネルパニック無し。

## 1. Jetsam レポートの読み取り

- `jinsb` が 5 回分記録されていた（pid 1990 / 2105 / 2227 / 2377 / 2566、同じ実行ファイル UUID）。
  すべて `rpages = 342,300〜350,122`（16 KiB ページで約 5.2〜5.3 GiB）、
  `physicalPages.internal = [5217, 336880]` 前後、`reason = vm-pageshortage`、`cpuTime = 1.6〜2.9 s`。
- 同じレポート内の他プロセスは Twitter ~20k pages、SpringBoard ~20k pages など普通のサイズで、
  jinsb だけが 5 GiB 超。さらに 5 回ともほぼ同じサイズで落ちている。
- カーネルパニックや KRW セッション残骸による panic の形跡は無し。

## 2. 当初の心当たりと切り分け

| 候補 | 確認結果 |
|---|---|
| EspDemo の ctor が Inject で自動起動 | EspDemo は `kTweaksOnByDefault` に含まれず既定 OFF。オーナーも「EspDemo は ON にしていない、Log タブの Inject のみ」と確認。`autoStart` 設定だけ既定 ON だったため、この機会に **既定 OFF** に変更した |
| OverlayHUD / MCP サーバ | OverlayHUD に ctor は無し。MCP サーバは起動時にソケットを開くだけで Inject 経路から呼ばれない。`jinsb_status.memory` で footprint を確認できるようにした |
| EspDemo の canvas/layers/image のキュー・バッファ蓄積 | レポート内の WebKit WebContent プロセスは既存の MobileSafari のものだけで、新しい WebContent は無し。EspDemo は動いていなかった |
| KRW / terminus 変更（`krw_physical_aperture_globals`, `KRWHostVMInfo64Count` 回避策） | 6cd2b9d のバイナリでシンボルリンク・fat スライス確認済み。Inject 時の `kernel_run` は従来経路。今回の修正では **bootstrap / KASLR / KRW のコードは一切変更していない** |
| サイドロードツールの設定 | **これが原因**。オーナー機でツールの「メモリ制限バイパス」(memory limit bypass) を OFF にすると Inject が正常に通ることを確認 |

### 調査途中で見つけた上流の仕組み（参考）

`jinsb/terminus/kaslr/kaslr_slide.c` の KASLR スライド解決は、カーネルの pageout / stack_collect を誘発するために
意図的に匿名メモリを保持する（`squeeze()`）。定数は `SQ_RAM_PERCENT = 70`（8 GB 端末で約 5.6 GB）で、
レポートの jinsb の 5.2〜5.3 GiB と数字が一致する。ただしこれは上流 main のコードで、オーナー確認により
サイドロードツールのメモリ制限バイパスを OFF にすれば正常に完了する。したがって **上流の squeeze には手を入れず**
（作業中に試作した変更は revert 済み、`kaslr_slide.c` は main と同一）、Inject 経路を壊さない方針にした。

## 3. 既知の注意（オーナー向け）

- サイドロードツールの **「メモリ制限バイパス」系機能は OFF** にすること。ON だと Inject 時に jinsb が
  数 GB を保持した状態で Jetsam (`vm-pageshortage`) されることがある（jinsb 自体の問題ではない）。
- この注意を `README.md` / `MCP.md` / `ESPDEMO.md` にも追記済み。

## 4. この修正ビルドで残した安全な追加（すべて加算的・既存経路は不変）

- **Inject / bootstrap の可視化ログ**
  - `ViewController.m`: `[INJ] Inject started ... footprint N MB` / `kernel_run finished` / `bootstrap done, starting bridge` / `bridge ready|failed`。
  - `Kernel.m` / `Kernel.h`: `jinsb_phys_footprint_mb()`（`task_info(TASK_VM_INFO)` の `phys_footprint`）を追加し、
    `kernel_run` の開始・`krw_init` 後・レイアウト後・sandbox 後・bulk 後・proc/task 取得後・セッションクローズ後に
    `footprint N MB` を `[K]` ログへ出力。
  - `Kernel.m` の KRW ロガーは、従来の末尾 30 行バッファ（`klog` 引数時のみ即時）に加えて、エンジンの進行行を
    `[KS] ...` としてアプリログ（Log タブ / `Documents/jinsb_log.txt`）へも出力（fsync なし）。
    KASLR / squeeze の進行、メモリ保持量、エラーが Inject 中でも見える。
- **EspDemo（既定 OFF / `autoStart` 既定 OFF）**
  - `Prefs.m`: `autoStart` の既定を ON → OFF に変更（デモは MCP `esp_demo` で明示開始が基本）。
  - `tweak_sources/EspDemo/EspDemo.m`:
    - `esp_tick` を毎フレーム `@autoreleasepool` で囲み、image のビットマップ/PNG 等をフレームごとに解放。
    - `canvas`: `evaluateJavaScript` の送信時間 EWMA がフレーム間隔の 50% を超えたらフレームをドロップ
      （`dropped_sends`, `send_ewma_ms`）。1 フレームの JS は 64 KiB 上限。
    - 1 秒ごとに footprint を確認し **1024 MB 超でデモを自動停止**（`footprint_mb`, `footprint_limit_mb`）。
    - `esp_demo_status` に `canvas_title_age_ms` を追加、canvas ログに `dropped_sends=` を追加。
  - **Jetsam 原因の修正として大規模な変更は入れていない**（squeeze / krw / Inject.m / Pump 等は未変更）。
- **MCP サーバ**
  - 同時 HTTP クライアント数を 16 に制限（超過は即 close）。
  - `eval_js` の実行中スレッド数（timeout で残ったものを含む）を 2 に制限（超過時は busy エラー）。
  - `jinsb_status.memory` に `footprint_mb`, `eval_busy`, `clients` を追加。
- **CI workflow**: `paths-ignore` に `ESPDEMO.md`, `JETSAM_INVESTIGATION.md`, 生成物
  `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` を追加（docs / 生成アセンブリだけの push で Release を再ビルドしない）。

## 5. 修正ビルド / 検証結果

- ブランチ: `mcp-overlay`
- コード commit: `fc99fd832ac31c63451c3382598195f0e075e3e1`
- CI run: https://github.com/shafuneko/jinsb/actions/runs/52949491664 （success、macos-26-intel / Xcode 26.6 / iOS 26.5 SDK）
- Release: https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest
- IPA: `jinsb-mcp-overlay-unsigned.ipa`（bundle id `com.shafuneko.jinsb.mcp`）
- IPA SHA256: `fa81913503d449ba5c64c321359bb56448211f60b16f4f196f20ded21591b52b`
- `lipo -archs`: `arm64e unknown(16777228,12)`（fat cpusubtypes `[2, 12]` = `arm64e` + `arm64e.x1`）
- シンボル確認: `tools/check_symbols.py` で `_overlay_hud_show` / `_overlay_hud_commit` / `_esp_demo_handle` / `_esp_demo_status` を 2 スライスで確認（`SYMBOL CHECK OK`）
- Release の IPA を再ダウンロードして SHA256・シンボルをローカルでも再確認済み。
- `jinsb/Tweaks/EspDemo/EspDemo_EspDemo.s` は上記 CI の `generated-tweaks.tar.gz` から取り込んで更新。
- 注: このビルドでは **bootstrap / KASLR / KRW のコードは main と同一**（`kaslr_slide.c` も main と差分なし）。
  変更はログと footprint 計測、EspDemo/MCP の安全策、既定値、ドキュメントのみ。
- 実機での Inject / EspDemo の再確認はオーナー手順待ち（オーナーはサイドロードツールのメモリ制限バイパス OFF で
  Inject 成功を確認済み。次は MCP URL/token 共有後に Breaker が実機検証）。

### オーナー手順（まとめ）

1. サイドロードツールの **メモリ制限バイパス系機能を OFF** にする（OFF でないと Inject 時に Jetsam になることがある）。
2. Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa`（SHA256 上記）を arm64e/x1 を保持する署名ツールで
   直接インストール（LiveContainer 不可）。
3. jinsb を起動 → Log タブで MCP URL/token を確認 → **Log タブの Inject**。
   ログに `[INJ] Inject started ... footprint N MB` → `[KS]`（KASLR/squeeze の進行）→ `[K] ... footprint N MB` →
   `[TWEAK] ... constructors` → `[INJ] bridge ready ...` が出る。`jinsb_status.memory.footprint_mb` でも確認可。
4. EspDemo は既定 OFF / `autoStart` 既定 OFF。使うときは MCP `esp_demo {"enabled":true,"mode":"canvas"}` で
   明示開始（状態は `esp_demo_status`、`dropped_sends` / `send_ewma_ms` / `footprint_mb` も確認可）。
5. MCP URL/token を共有すれば Breaker が bootstrap / メモリ / スクショ / HUD / EspDemo を実機検証できる。
