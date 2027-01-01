# Fixes15 — KRW待機ゲート hotfix（KnivesESP v1.1.13, Sources/esp-repo 配信）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/krw-start`）。関連: [ESP_FIXES14.md](ESP_FIXES14.md) / [ESP_FIXES12.md](ESP_FIXES12.md) / [ESP.md](ESP.md)。

## 1. 変更内容（JS のみ・hotfix）

`%TEMP%\tweak_v1113_krwgate.js`（node --check 済み、v1.1.12 からの差分パッチ）を
`source/tweaks/KnivesESP/tweak.js` にそのまま取り込み。

- 状態: `krwWaiting` / `krwWaitLogged`、`krwIsReady()`（`mem.engineReady()` を安全に呼ぶ）。
- `tick()` 先頭の KRW 待機ゲート:
  - `!cfg.demo && !krwIsReady()` の間は**完全休止**。overlay を非表示にし、読み取り・描画・ログを
    一切行わず、状態（PID/BASE/cam/self/entityStats/caches/scene key）をリセットして `return`。
    `scheduleTimer()` により 5 Hz 待機へ切替。KRW未開始のログは1回だけ
    `[KnivesESP] KRW session not started yet: ESP paused until Start KRW`（Stop後の再待機時）。
  - `krwIsReady()` になると `krwWaiting=false`、`[KnivesESP] KRW session ready: starting ESP` をログし、
    `scheduleTimer()` で通常レート（`cfg.updateHz`）へ復帰。デモ時は
    `[KnivesESP] demo mode: starting ESP`。
- `scheduleTimer()`: `!cfg.demo && krwWaiting` の間は 5 Hz、それ以外は従来の `clamp(cfg.updateHz, 5, 120)`。
- 起動時 / `onSwitch(on)`: `cfg.demo || krwIsReady()` の時だけ `overlay.show()`。KRW前は overlay を
  show しない（起動時に `krwWaiting=true` で hide 済み）。Stop KRW で `engineReady()` が false になると
  再び待機・overlay 非表示。
- デモモード（`demo=true`）は KRW 不要で従来どおり即開始。
- `package.json`: version **1.1.13**、prefs キーは変更なし。`【概要】` NOTE に
  「KRW: Start KRW（または MCP run_exploit/attach）でKRWセッションが開始されるまでESPは完全休止
  （overlay非表示・読み/描画なし）。開始を検知すると自動で再開し、Stop KRWで再び休止します。デモ表示はKRW不要です。」
  を追記。

## 2. Sources / esp-repo 配信（IPA 不要）

- `source/tweaks/KnivesESP/package.json` を 1.1.13 に更新し、以下を再生成:
  - `python tools/make_source.py source --inline jinsb/default_source.json`
  - `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo`
  - 生成物: `esp-repo/repo.json`（version 1.1.13, `packages/com.34306.knivesesp-1.1.13.json`, sha256）、
    `esp-repo/packages/com.34306.knivesesp-1.1.13.json`（tweak.js 全文 + 最新 prefs 31 キー + NOTE）、
    `jinsb/default_source.json`（組み込み source も 1.1.13）。
  - 古い 1.1.12 パッケージファイルは削除。
- オーナー端末の更新手順（**IPA 再インストール不要**）:
  1. jinsb の **Sources** タブに `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` を追加済み
     （未追加なら追加）。
  2. Sources を更新（pull-to-refresh）→ KnivesESP が **1.1.13** として表示される → **UPDATE / 再インストール**。
     script と installed package（prefs/version）が同時に更新され、Tweaks の版も 1.1.13 になる。
  3. GitHub raw のキャッシュで古い repo.json が返る場合は数分待つか、代替として
     `https://cdn.jsdelivr.net/gh/shafuneko/jinsb@esp/esp-repo` を Source に追加
     （または `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` を直接指定）。
  4. MCP から即時更新する場合は `script_load {"url":"https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/packages/com.34306.knivesesp-1.1.13.json"}`
     でも script+prefs を一括取込できる（ただし今回の主配信経路は Sources）。
- 確認: `esp-repo/repo.json` の version が `1.1.13`、`file` が `packages/com.34306.knivesesp-1.1.13.json`、
  raw URL で取得できること（GitHub push 後数十秒〜数分）。

## 3. Host tests

`node tools/test_knivesesp.js` → **276 PASS / 0 FAIL**。
追加検証:
- KRW待機ゲート: `engineReady=false` で overlay.show なし・draw 0・読み 0・5Hz 待機・起動ログ waitingKrw=1。
- `engineReady=true` で自動開始（overlay shown、ready ログ、updateHz タイマー、scene 描画）。
- Stop KRW（false）で再待機・overlay非表示・追加 draw なし・5Hz。
- demo はゲートを迂回して即開始。`onSwitch(true)` は KRW 前は show しない。
- package 1.1.13 / NOTE の KRW 説明 / 既存 prefs 31 キー・既定値維持 / esp-repo package 一致。

## 4. CI / Release

- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53069921085>（`success`、4m16s、`macos-26-intel` / Xcode SDK 26.5、ホストテスト **276 checks PASS**、commit `8802362`）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,784,639 bytes**、SHA256
  **`0916236396859d990d02965fe5fdf3574f720c84c55cb1f11c379658d718c088`**
  （fat `arm64e + arm64e.x1`、bundle id `com.shafuneko.jinsb.mcp`、`SYMBOL CHECK OK`）。
- `esp-repo/repo.json`（version 1.1.13 / `packages/com.34306.knivesesp-1.1.13.json`）は `esp` に push 済みで、
  raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` が **1.1.13** を返すことを確認済み。
- ScriptCanvas assembly は変更なし（CI artifact と一致）。

## 5. 実機確認（オーナー）

1. Sources 更新で KnivesESP 1.1.13 に更新（Tweaks の版表示も 1.1.13、設定項目は既存どおり）。
2. KRW 未開始（Stop KRW 後）: ESP の overlay が消え、ログに休止、`espStatus()` の stats が0、読みが止まる。
3. Start KRW: ログ `[KnivesESP] KRW session ready: starting ESP` の後に overlay 再表示・通常レートで ESP 再開。
4. Stop KRW: 再び overlay 非表示・5Hz待機。デモ表示は KRW なしで動く。
