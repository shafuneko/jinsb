# ESP 修正第4弾（KnivesESP v1.0.7 棒人間ボーン + 日本語設定 + M1 iPad Inject 修正 + 上流 2.3.0 取り込み）

対象: `shafuneko/jinsb` の `esp` ブランチ（ベース `2125ddd`、KnivesESP v1.0.6 / Log タブ Start KRW 統合済み）。
本修正も **read-only**（ゲームプロセスへの書き込み・注入なし）。既存のネイティブ ScriptCanvas バックプレッシャー修正、
MCP ツール、Sources、上流 2.2.1 マージ、Start KRW / Game 自動 attach は維持。

## 1. 骨描画の修正（KnivesESP v1.0.7）

オーナー要望「丸が出るの意味わからん。骨のラインが出て欲しい。頭なし棒人間みたい」への対応
（`source/tweaks/KnivesESP/tweak.js` の `drawEntitiesOps`）。

- **頭の丸（`circle` op）を削除**。骨は線（`poly`）だけで描く。
- `chains` の `[1,2]`（首→腰）を **`[0,1,2]`（頭→首→腰）** に変更。骨格は
  - `[0,1,2]` 頭→首→腰（背骨＋頭）
  - `[3,1,6]` 左肩→首→右肩
  - `[3,4,5]` 左腕（肩→前腕→手）、`[6,7,8]` 右腕
  - `[2,9,10,11]` 左脚（腰→腿→膝→足）、`[2,12,13,14]` 右脚
  の 6 polyline で、**頭付きの棒人間**になる。
- **head fallback 維持**: 頭ボーンが無いリグ（`FACIAL_head` なし / `headApprox`）は従来どおり
  `neck local + 0.22m`（モデル空間 +Y）を `R_entity` で変換した点を `bones[0]` に入れるため、
  `[0,1,2]` チェーンで必ず neck→推定頭 の線が描かれる。頭も首も取れない個体のみその端点が省略される。
- **視認性向上**: 骨ラインは `alpha = 0.85 * alpha`（旧 0.58）、太さ `clamp(lw * 1.1, 0.7, 1.0)` pt（旧 0.45〜0.75pt 程度）。
  枠（corners 0.55〜0.9pt）・スナップ（0.5pt / α0.30）の細さは従来どおり。`showBones` OFF も従来どおり。
- 骨の本数・`drawnItems[].bones`（15 関節）・骨キャッシュ・スケルトン検証（v1.0.6）は変更なし。

### ホストテスト更新
- デモ: `circle` op が無いこと、`[0,1,2]` の頭→首→腰チェーン（同一 x で y 単調増加の 3 点 polyline）が存在すること、
  骨 poly の alpha が 0.85 以下かつ近距離で 0.75 以上、lw が 0.7〜1.0 であること。
- メモリ fixture: 頭→首→腰チェーンの先頭点が敵の頭投影座標 `(437, ~163.87)` と一致し、`circle` op が存在しないこと。
  頭なしコスチューム個体は推定頭 `(437, ~167.82)` → 首 `(437, ~172.33)` の線が描かれること。骨 poly の alpha/lw の新値域。

## 2. M1 iPad の Inject カーネルパニック修正

- 事象: M1 iPad（`iPad13,4` / iPadOS 27.2 `24B119` / T8103）で Inject タップ時に kernel data abort。
  スタック: `inject → jinsb_inject_now → kernel_run → krw_init → activatePrimitive → installStableSocketCarrier →
  bulkRead → BulkHostStatisticsFill`。FAR `0xfafffe14e7ddf990`。
- 原因: `jinsb/terminus/krw/target.m` の `KRWIsIPadAir5M1()` が `iPad13,16` / `iPad13,17` の特定ビルド
  （24A446 / 24A437 / 24A435）限定だったため、`iPad13,4` / `24B119` が漏れて `kernelUsesMTE = YES` になった。
  M1 iPad の 42-bit カーネルは bits 59:56 が **PAC 署名**（MTE タグではない）ので、`SocketPreflightPointer` が
  PAC ビットを MTE タグとして再構築し、non-canonical な `0xfafffe14e7ddf990` を作っていた。
  上流 jinsb 2.3.0 は同じ iPad で Inject 成功（＝ fork 側のこのガードだけの問題）。
- 修正（`jinsb/terminus/krw/target.m` / `target.h`）:
  - `KRWIsIPadAir5M1()` を廃止し、**`BOOL KRWKernelUsesMTE(int *featMTE, NSString **source)`** を追加。
    1. まず `sysctlbyname("hw.optional.arm.FEAT_MTE", &value, &size, NULL, 0) == 0 && size == sizeof(value)` を試し、
       成功なら `value != 0` を採用（`*featMTE = value`, `*source = @"sysctl"`）。
    2. 失敗/未提供なら `hw.machine` へフォールバック: `iPad*` → **NO**（PAC）、`iPhone*` → **YES**（MTE）、
       それ以外 → NO（タグを盲目的に再構築しない）。`*source = @"machine"`, `*featMTE = -1`。
    3. ビルド番号（`kern.osversion`）の限定リストは使用しない → 全ビルド・全 M1/M2 iPad で有効。
  - `KRWTargetConfigure` は `configured.kernelUsesMTE = KRWKernelUsesMTE(NULL, NULL);`。
  - `krw.m` のターゲット確定ログを拡張:
    `KRW target derived: ANE subtype %u (%@/%@), kernelUsesMTE=%d (detected=%d, FEAT_MTE=%@, source=%@)`
    （machine / build / kernelUsesMTE / FEAT_MTE の値 / 判定元 sysctl or machine を実機ログで確認可能。
    MemoryEngine の `[K]` ログ経由で `[K] ... KRW target derived: ...` として出る）。
  - iPhone 17（A19、`kernelUsesMTE=YES`）は従来どおり MTE タグ付き 42-bit socket carrier を維持。
    M1 iPad は `kernelUsesMTE=NO` になり `SocketPreflightPointer` が canonical ポインタ（PAC ビット除去）を使うため、
    socket carrier / bulk read が non-canonical アドレスを作らず panic しない。
  - `krw_socket.m` は変更不要（既に全箇所 `kernelUsesMTE` で分岐）。
- ホストテスト（静的検証、`tools/test_knivesesp.js` §5b）:
  FEAT_MTE sysctl の使用、machine フォールバック（iPad→NO / iPhone→YES / 不明→NO）、旧 `KRWIsIPadAir5M1` と
  iPad13,16/17・24A4xx 限定リストの消滅、`KRWTargetConfigure` からの呼び出し、`target.h` 宣言、
  krw.m のログ文字列、socket carrier の `kernelUsesMTE` ゲート維持を検証。

## 3. 上流 jinsb 2.2.2 / 2.3.0 のマージ

- `upstream/main` = `31eaece808565d74ecf3d2ed11b7c38b0e2f5415`（2.3.0）を `esp` に `--no-ff` マージ。
  マージコミット **`818b149`**（parents: `2125ddd` + `31eaece`、作業ツリー上の競合なし）。
- 取り込み内容:
  - **2.2.2 (`6cf0d4d`)**: iOS が拒否するレイアウト制約（`setActive:` / `activateConstraints:`）を Bridge 側で
    省略し `rl_refused` で理由を返す（`Bridge.h/m`、`Script.m` の `send`）。`AppEngine*.h` に `rl_refused` 追加。
    `MARKETING_VERSION = 2.2.2`。
  - **2.3.0 (`31eaece`)**: `Fonts`（SpringBoard のフォント変更）と `KeyboardStyle`（全アプリのキーボード外観）を追加。
    `jinsb/Fonts.m`、`jinsb/KeyboardStyle.m`、`jinsb/Prefs.m` の設定行、`jinsb/Inject.m` / `AppInject.m` / `Cmd.m` /
    `Bridge.m` / `Hook.m` の InputUI（キーボードプロセス）対応（`KeyboardApp` / `show_keyboard` / `g_live` /
    `keyboard_channel_rest` / `app_eval_in`）、`tweak_sources/Fonts`、`tweak_sources/KeyboardStyle`、
    上流生成 assembly `jinsb/Tweaks/Fonts/Fonts_Tweak.s`・`jinsb/Tweaks/KeyboardStyle/KeyboardStyle_Tweak.s`、
    `README.md` の tweak 一覧、`zh-Hans.lproj/Localizable.strings`。`MARKETING_VERSION = 2.3.0`。
- **競合**: 自動マージで競合なし。fork 側の変更（`Bridge.m` の plain proxy 等、`Inject.m` の `inj_status`/`g_inj_fail`、
  `Script.m` の mem/overlay/script engine、`Prefs.m` の EspDemo 設定、`README.md` の MCP/ESP 節）と上流変更が
  同一ファイル内の別箇所だったため両立。マージ後に `git diff 2125ddd HEAD` で上流差分が全て入り、fork 差分が
  残っていることを確認（競合マーカーなし）。
- `python tools/make_app_engine.py` 再実行: **3 engines / 228 names**、AppEngine ヘッダに差分なし
  （上流追加の `rl_refused` と fork 独自の `rl_plain_proxy` / `script_*` 等を両方収録）。
- 生成物: `python tools/make_source.py source --inline jinsb/default_source.json` /
  `--only com.34306.knivesesp -o esp-repo` を再実行（KnivesESP v1.0.7 反映、旧 1.0.6 package 削除）。
  Fonts / KeyboardStyle は上流コミット済みの生成 assembly をそのまま使用（`tools/tweak_asm.py` は上流と同一）。
- `origin/main` を `ef64bc1` → `31eaece` に fast-forward 更新（`git push origin upstream/main:main`）。
- ホストテスト（§5c）で 2.2.2/2.3.0 の取り込み（バージョン 2.3.0、Fonts/KeyboardStyle ファイル、`rl_refused`、
  `rl_refused`/fork シンボルの AppEngine マクロ、keyboard/live target ガード、Prefs の Fonts/KeyboardStyle 行）を検証。

## 4. KnivesESP の設定項目を日本語化＋説明文（結果プレビュー）

- `source/tweaks/KnivesESP/package.json`（version **1.0.7**）の prefs **全 setting 項目の title を日本語**に変更。
  主な対応: `demo`→「デモ表示（ゲームなしで見た目確認）」、`rotation`→「画面の回転」、`boxStyle`→「枠のスタイル」、
  `showBox`→「枠を表示」、`showBones`→「ボーン（骨格ライン）を表示」、`showHpBar`→「HPバーを表示」、
  `showSnapline`→「スナップライン（上中央から）」、`showNames`→「名前を表示」、`showDistance`→「距離を表示」、
  `hideBots`→「ボットを隠す」、`showTeam`→「味方を表示」、`showStats`→「検出人数とFPSを表示」、
  `showBreakdown`→「チーム/敵/ボット内訳を表示」、`statsPosition`→「統計の位置」、`showProgress`→「端の進捗表示」、
  `useTeamPalette`→「チームごとに色分け」、`enemyColor`/`teammateColor`/`botColor`→「敵の色」/「味方の色」/「ボットの色」、
  `palette`→「チームパレット」、`maxEntities`→「最大表示数」、`maxDistance`→「最大距離(m)」、
  `distanceTopN`→「距離表示：近い順N体」、`updateHz`→「更新レート(Hz)」。
- **choice の選択肢も日本語表示**（PrefsUI は選択したラベル文字列を保存するため、日本語ラベルがそのまま保存値になる）:
  - `rotation`: `["自動","0","90","180","270"]`（既定 `自動`）
  - `boxStyle`: `["コーナー枠","四角枠"]`（既定 `コーナー枠`）
  - `statsPosition`: `["左上","中央上","右上"]`（既定 `左上`）
  - **後方互換**: `tweak.js` に `normRotation` / `normBoxStyle` / `normStatsPosition` を追加し、日本語ラベルと
    旧英語値（`auto` / `corners` / `box` / `topLeft` / `topRight` / `topCenter`）の両方を内部正規値
    （`auto` / `corners` / `box` / `topLeft` / `topCenter` / `topRight`）へ正規化する。`espSetConfig` の上書きも
    日本語・英語どちらも可。`espStatus().config` は従来どおり正規値（既存テスト・自動化互換）。
  - 例: `rotation` の `自動` は `auto`、`boxStyle` の `四角枠` は `box`、`statsPosition` の `右上` は `topRight`。
- **説明文（NOTE 行）を 9 個追加**（`{"kind":"note","title":"..."}`）。script prefs の note は既存の
  `Sources.m`（`sources_prefs_schema` → `PrefNote`）と `PrefsUI.m`（`notes` をフッターに改行連結表示）で
  そのまま表示できるため、ネイティブ変更は不要だった。末尾に `\n` を入れて段落間を空けている。
  1. 概要: 「荒野行動用ESP。Inject＋KRWセッション（Logタブの Start KRW）が必要です。デモ表示をONにするとゲームなしで実際の見た目を確認できます。」
  2. ボーン: 「頭→首→肩→両腕→腰→両脚を細い線でつないだ骨格（棒人間）を表示します。頭は線の先端で、丸は描きません。人数・車両などでは出ないことがあります。」
  3. 枠: 「コーナー枠＝四隅だけの細い枠（対象が見やすい）/ 四角枠＝通常の枠。遠い対象は薄く表示されます。」
  4. 色: 「味方は常に緑。敵は白、チーム分けONならチームパレット色。ボットはピンクの破線＋半透明です。」
  5. スナップライン: 「画面上端の中央から各対象へ細い線を引きます。」
  6. HP/名前/距離: 「HPは取得できた対象のみバー表示。名前/距離は既定OFF（ONで表示、距離は近い順N体まで）。」
  7. 統計/進捗: 「上部に検出人数とFPS、必要なら内訳。画面端に取得状況の進捗を表示。統計の位置は左上/中央上/右上から選べます（既定は左上で、ゲームのコンパスと重なりにくい位置）。」
  8. 更新レート: 「30推奨。上げるほど滑らかだがメモリ読み回数が増える（5〜60）。」
  9. デモ: 「ダミー8体で枠・ボーン・色・スナップライン・HPバー・統計の実際の見え方を確認できます。」
- description も日本語化（「荒野行動用ESP（Canvasオーバーレイ）…」）。
- ホストテスト（`tools/test_knivesesp.js` §3 / §2b2）:
  全 setting title が日本語、choice の選択肢が日本語で既定値が選択肢に含まれる、3 choice のラベル一覧、
  NOTE 9 件の存在と各説明文の必須フレーズ（荒野行動用ESP / Start KRW / デモ表示 / 頭→首→肩→両腕→腰→両脚 /
  棒人間 / 丸は描きません / 人数・車両 / コーナー枠 / 四角枠 / 味方は常に緑 / ピンクの破線＋半透明 / 上端の中央 /
  HPは取得できた対象のみバー表示 / 名前・距離既定OFF / 検出人数とFPS / 進捗 / 30推奨 / 5〜60 / ダミー8体）、
  日本語ラベルと旧英語値の両方の設定解釈・描画反映（四角枠→rect、右上→右端、270、中央上、左上、旧値、espSetConfig）。

## 5. ホストテスト結果

```
$ node --check source/tweaks/KnivesESP/tweak.js
$ node tools/test_knivesesp.js
186 checks PASS / 0 FAIL
ALL KNIVESESP HOST TESTS PASSED
```
- 旧 165 checks から **21 checks 追加**（186 checks）。
- 追加: 棒人間ボーン（circle なし・head→neck→pelvis チェーン・alpha/lw 新値域）、日本語 prefs title/choice/NOTE、
  日本語・旧英語値の設定解釈、M1 iPad の `KRWKernelUsesMTE` 静的検証（sysctl / machine フォールバック / ログ /
  socket ゲート）、上流 2.2.2/2.3.0 取り込みの存在確認（2.3.0、Fonts/KeyboardStyle、rl_refused、AppEngine、Prefs）。
- 生成物: `default_source.json` / `esp-repo` を v1.0.7 で再生成（旧 `com.34306.knivesesp-1.0.6.json` 削除）。
  `make_app_engine.py` は 3 engines / 228 names で差分なし。`git diff --exit-code -- jinsb/default_source.json esp-repo` 一致。

## 6. CI / Release / IPA

- コード commit: `d6599ff6e7ded483a8be9e404fa56062419c3fc4`（`esp`、親はマージ commit `818b149`、ベース `2125ddd`）
- マージ commit: `818b149`（`upstream/main` `31eaece` = 2.3.0 を取り込み。`origin/main` も `ef64bc1` → `31eaece` に
  fast-forward 更新済み）
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53017245735>（`success`、1m44s、`macos-26-intel` / Xcode SDK 26.5）
  - `Generate built-in source and tweak assembly` / `Host tests` 通過（生成物差分なし、`node tools/test_knivesesp.js` **186 checks PASS**）
  - `Build app`: `BUILD SUCCEEDED`（上流 2.3.0 の Fonts / KeyboardStyle 含む）
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `d6599ff` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,664,441 bytes**
  - SHA256: **`0a1537470c2e541ed4e47c89ae9c94417bce86ed40c2586eab738514cf9d88c6`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 156,668 bytes（SHA256 `1224f4eceb72bf4d9da14374d88ed6fffbb33db1161c7632cdaa7c9435a6e4b0`）
- CI artifact の生成 assembly（`OverlayHUD` / `EspDemo` / `ScriptCanvas` / `ScriptCanvasHtml`）はリポジトリと SHA256 一致を確認。
  Fonts / KeyboardStyle の assembly は上流コミット済みのものを使用（CI では再生成しない）。
- この CI/Release 値の追記は `[skip ci]` のドキュメントコミットで行う（ビルド対象コードは `d6599ff` と同一）。

## 7. 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストール。**本修正は read-only のみ**（ゲームへの注入・書き込みなし）。

1. **M1 iPad（iPad13,4 / iPadOS 27.2 24B119 等）の Inject（最優先）**
   - jinsb を開きログを確認（または Inject 前後で `get_logs`）。Inject タップ前に KRW セッションが閉じていること。
   - **Inject** をタップ → kernel data abort / 再起動が起きないこと。
   - ログに `KRW target derived: ANE subtype N (iPad13,4/24B119), kernelUsesMTE=0 (detected=0, FEAT_MTE=0, source=sysctl)`
     または `FEAT_MTE=unavailable, source=machine` が出ること（`kernelUsesMTE=0` が必須）。
   - Inject 成功後、Log タブの **Start KRW** をタップ → `[K] persistent KRW session ready: ... carrier ...` に
     `socket` が出て、panic せず `attached Game pid=...`（Game 起動中）まで進むこと。
     `engine_status` の `krwReady=true`, `carrier="socket"`, `socketCarrier=true` を確認。
   - `mem_bench` / `list_processes` / `attach {"name":"Game"}` / `read_memory` / `engine_status` が動くこと。
   - 終了時は必ず **Stop KRW**（`krw_deinit=0` を確認）→ アプリを閉じる。
2. **iPhone 17（既存機）の回帰**
   - ログに `KRW target derived: ... kernelUsesMTE=1 (detected=1, FEAT_MTE=1, source=sysctl)`（または
     `source=machine`, `FEAT_MTE=unavailable`）が出ること。
   - Inject → Start KRW が従来どおり `carrier=socket`（MTE タグ付き高速 42-bit socket carrier）で動作し、
     性能低下がないこと（`timings.krwInitMs`, `mem_bench`）。パニックなし。
3. **骨描画（KnivesESP v1.0.7）**
   - デモ表示（`demo` ON または `espDemo(true)`）で、対象ごとに枠・**線だけの棒人間**（頭→首→肩→両腕→腰→両脚）・
     スナップライン・HP バー・統計が表示されること。**頭の丸（circle）が無い**こと。
   - 骨ラインが以前より太く/濃く見えること（α0.85 / 0.7〜1.0pt）。枠とスナップは細いまま。
   - 試合中: 頭ボーンあり個体（`FACIAL_head` / `biped Head`）と頭なしコスチューム個体（`headApprox=true`）の両方で
     頭→首の線が描かれること。`showBones` OFF で骨だけ消えること。骨キャッシュ/スケルトン検証（300 本前後）が継続。
4. **日本語設定＋説明文（Tweaks → Knives Out ESP）**
   - 設定項目のタイトルが全て日本語（デモ表示 / 画面の回転 / 枠のスタイル / 枠を表示 / ボーン（骨格ライン）を表示 /
     HPバーを表示 / スナップライン（上中央から）/ 名前を表示 / 距離を表示 / ボットを隠す / 味方を表示 /
     検出人数とFPSを表示 / チーム/敵/ボット内訳を表示 / 統計の位置 / 端の進捗表示 / チームごとに色分け /
     敵の色 / 味方の色 / ボットの色 / チームパレット / 最大表示数 / 最大距離(m) / 距離表示：近い順N体 / 更新レート(Hz)）。
   - 選択肢: 画面の回転＝自動/0/90/180/270、枠のスタイル＝コーナー枠/四角枠、統計の位置＝左上/中央上/右上。
     それぞれ選んでデモ表示に反映されること（四角枠→四角い枠、右上→統計が右上、自動→端末の向きに追従）。
   - 画面下部のフッターに概要＋グループ別の説明文（結果プレビュー）が 9 段落表示されること。
   - 既存インストールで旧英語値（auto / corners / topLeft 等）が保存されていても動作すること
     （メニューで日本語を選び直せば新しい値が保存される）。
5. **上流 2.3.0 機能・既存回帰**
   - Tweaks タブに **Fonts** / **KeyboardStyle** が追加され、設定画面が開けること（実機でのフォント/キーボード適用は
     上流 2.3.0 の手順に従う。`jinsb/Fonts` / `jinsb/Keyboard` フォルダ）。
   - レイアウト制約ガード（2.2.2）で SpringBoard の例外落ちが起きないこと。
   - Start KRW/Stop KRW、Game 自動 attach、MCP ツール、EspDemo、HUD、ScriptCanvas 向き/バックプレッシャー、
     既存 tweak、Inject/Shortcut、ソース更新（Knives Out ESP 1.0.7）が従来どおり動くこと。
   - `script_eval {"name":"com.34306.knivesesp","code":"espStatus().config"}` で既定が
     `updateHz:30`, `botColor:'#FF2D95'`, `statsPosition:'topLeft'`, `boxStyle:'corners'`, `rotation:'auto'` になること。

## 8. 変更ファイル

- `source/tweaks/KnivesESP/tweak.js` — 棒人間ボーン（chains `[0,1,2]`、circle 削除、α0.85 / 0.7〜1.0pt）、
  日本語/旧英語の choice 正規化（normRotation/normBoxStyle/normStatsPosition）、v1.0.7 コメント
- `source/tweaks/KnivesESP/package.json` — version 1.0.7、prefs title/choice 日本語化、NOTE 9 件、description 日本語化
- `jinsb/default_source.json`, `esp-repo/repo.json`, `esp-repo/packages/com.34306.knivesesp-1.0.7.json`（旧 1.0.6 削除）— 生成物
- `jinsb/terminus/krw/target.m`, `jinsb/terminus/krw/target.h`, `jinsb/terminus/krw/krw.m` — `KRWKernelUsesMTE`
  （FEAT_MTE sysctl → hw.machine フォールバック、旧 iPad Air 5 限定リスト廃止）、判定ログ
- 上流 2.2.2/2.3.0 マージ（merge commit `818b149`）: `jinsb/Bridge.h/m`, `jinsb/Script.m`, `jinsb/Inject.m`,
  `jinsb/AppInject.h/m`, `jinsb/Cmd.m`, `jinsb/Hook.m`, `jinsb/Prefs.m`, `jinsb/Fonts.m`, `jinsb/KeyboardStyle.m`,
  `jinsb/AppEngine/AppEngine*.h`, `jinsb.xcodeproj/project.pbxproj`, `jinsb/zh-Hans.lproj/Localizable.strings`,
  `jinsb/Tweaks/Fonts/*`, `jinsb/Tweaks/KeyboardStyle/*`, `tweak_sources/Fonts/*`, `tweak_sources/KeyboardStyle/*`,
  `README.md`
- `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js` — テスト 186 checks
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES4.md` を paths-ignore、Release ノートに v1.0.7 / M1 iPad / 上流 2.3.0 追記
- `ESP.md`, `MCP.md`, `README.md` — 棒人間ボーン、日本語設定/NOTE、KRW MTE 判定、上流 2.3.0 を反映
- `ESP_FIXES4.md` — 本レポート

## 9. 残課題・注意

- 実機確認は新 IPA で Breaker が実施する（実機 MCP は未操作）。とくに M1 iPad（iPad13,4 / 24B119）での Inject 成否と
  ログの `kernelUsesMTE=0` / `FEAT_MTE` 値・`source` を最優先で確認。
- `hw.optional.arm.FEAT_MTE` の実機値は未確認。iPad M1 で sysctl が 0 を返せば `source=sysctl, FEAT_MTE=0`、
  存在しなければ `source=machine` で iPad* → NO になる（どちらでも PAC 扱い）。iPhone 17 で sysctl が無い場合は
  machine フォールバックで YES になる。
- 日本語 NOTE は日本語のみ（既存の英語ローカライズは未追加）。`T()` は未登録文字列をそのまま表示するため
  日本語設定画面は全言語で日本語表示になる。
- 既存インストールの旧英語 choice 保存値は tweak.js が解釈するが、設定画面のポップアップでは新しい日本語選択肢が
  選ばれた状態にはならない（選び直すと日本語値で保存される）。
- 上流 2.3.0 の Fonts / KeyboardStyle の実機動作（フォント適用・キーボード外観・InputUI 進入）は上流機能であり、
  本ビルドでの基本的な回帰確認のみ行う。生成 assembly は上流コミット済みのものを使用（CI では再生成しない）。
- Fonts / KeyboardStyle は `jinsb/zh-Hans.lproj` の中国語訳のみ同梱（上流どおり）。日本語 UI 設定は KnivesESP の
  スクリプト prefs のみ対象。
