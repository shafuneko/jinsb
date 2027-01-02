# ESP_FIXES20 — KnivesESP ESP ビジュアル刷新＋名前/距離の下側表示（v1.1.26 実装 → v1.1.28 統合リリース）

対象: KnivesESP **v1.1.26** として実装し、**v1.1.28** として origin/esp に統合・CI green（JS + prefs パッケージのみ。native レンダラ / AutoAim 制御 / visibleCheck / scheduler の挙動は変更なし）。
内訳: v1.1.25（polyp: `snaplineWidth`・スナップライン終点を頭側 `snaplineEndPoint` へ修正・12 セクション 57 キー）+ **v1.1.26 ビジュアル刷新**（本タスク: 下側ラベル・`labelBackdrop`・視覚プロファイル・ボーン 3 polyline・HUD チップ・レティクル）を、v1.1.27 の AutoAim UX（kokanee: `autoAimPreset`・ロック対象リング/ドット・AIM 状態ラベル・PrefsUI セクション化ほか）および v1.1.28 の協調スケジューラ（oyster: SCHEDULER.md、描画 op 仕様・prefs キーは不変）と統合。設定キーは **59**（56 + snaplineWidth + labelBackdrop + autoAimPreset）。
設計の詳細・before/after 仕様・組合せ表・実機チェックリストは [ESP_STYLE.md](ESP_STYLE.md) を参照。

## 1. オーナー依頼

- 「ESPは視覚的に合理的で最適化されたスタイルで人間側の負担をなくし、直感的にわかるように磨くワーカーがいた方がいい。その道のプロフェッショナルとして」
- 「距離と名前も下側に出そう」

## 2. 変更内容（要約）

### 2.1 名前・距離を箱の下側へ（オーナー明示要件）

- レイアウト順: **枠下端 → HP バー（gap 3、トラック 3pt・塗り 2pt インセット）→ gap 3 → 背景チップ → 名前（11pt semibold）→ 1pt → 距離（9pt mono「NNm」）**。中央揃え、重なりゼロ。
- `showNames` / `showDistance` / `distanceTopN` / `showHpBar` / `showHeadMarker` / `labelBackdrop` の全組合せで崩れない（チップ高さ: 両方 29 / 名前のみ 17 / 距離のみ 15 / なしは非描画。HP なし・hasHp=false では 6pt 詰めて `b.b+3`）。
- 長い名前: 16 表示セル（CJK/全角=2）で `…` 省略。幅推定 `espTextWidth` を `maxw` に渡し、チップ外へはみ出さずチップ内で圧縮。改行/タブは空白化、空白のみの名前は非表示。
- 画面左右: チップとテキストを同じ中心で `4..LW-4` にクランプ。極端に狭い画面では `chipW = LW-8`, `maxw = LW-16`。
- 画面下端: 下側に入らなければ**枠の上へ反転**（頭マーカー円の最上端から `3pt` 以上、頭マーカー OFF なら `3pt`）。上下とも入らない場合のみ `4..LH-4` にクランプ。
- **スナップライン非干渉**: 開始点 `(LW/2, 0)`、終点は `snaplineEndPoint`（`headPoint` を頭マーカーと同一 clamp、無ければ枠上端中央 `(cx, b.t)`。足元・ラベルには付かない）。ラベルの有無・配置で line op は不変。v1.1.25 の snapline 修正（`snaplineEndPoint` 頭側終点 + 独立 `snaplineWidth` 0.25..10 / 既定 1.0）を origin/esp からマージ済みで、`drawEntitiesOps` は `cfg.snaplineWidth` をスナップラインの lw にのみ使用する。スナップラインの色は `rgba(base, 0.28 * alpha)`、bot は破線 `[4,3]`。

### 2.2 視覚デザイン刷新（ESP 全体）

- **描画順**: 候補配列（近い順）を末尾から走査し **遠→近** で push。近い対象とそのラベルが混雑時も上に残る。
- **距離プロファイル**: alpha `1.00 → 0.55`（旧 `1.00 → 0.40`）、lw `1.05 → 0.70pt`（旧 `0.55 → 0.90`）、bot は alpha ×0.80・lw ×0.9・破線 `[4,3]`（枠＋スナップライン、旧 `[3,3]` 枠のみ）。
- **枠**: corners `len = clamp(min(w*0.28, h*0.12), 4.5, 12)`（旧 `max(4, min(w*0.22, h*0.10))`）。
- **ボーン**: 6 polyline → 3 polyline（`[0,1,2]`, `[5,4,3,1,6,7,8]`, `[11,10,9,2,12,13,14]`。線分は同一）。alpha 0.82、lw `clamp(lw*0.9, 0.55*lwm, 0.95*lwm)`（旧 0.85 / `clamp(lw*1.1, 0.7, 1.0)`）。bot の骨は実線。
- **頭マーカー**: 半径式は不変。輪郭 lw `clamp(lw*1.15, 0.85*lwm, 1.25*lwm)`。
- **ラベル**: 背景チップ `rgba(0,0,0, 0.42*(0.65+0.35*alpha))`（新 pref `labelBackdrop` 既定 ON）、名前 `rgba(255,255,255,labelAlpha)` 11pt/600、距離 `rgba(255,255,255,labelAlpha*0.88)` 9pt/600 mono。`labelAlpha = 0.60 + 0.40*alpha`。
- **統計 HUD**: 1 行の文字列・項目は維持し、size 10 / weight 600 / 影 + 黒チップ `rgba(0,0,0,0.38)` 高さ 16（左上 x=3,y=2・右上 chip 右端 LW-3・中央上 y=4）。`showStats=false` でテキスト・チップとも非表示、`showBreakdown=false` でチップ短縮。v1.1.27 UX の `| AIM ...` 状態ラベル（AutoAim ON 時のみ）も同じ文字列からチップ幅を計算するためチップ内に収まる。
- **進捗 HUD**: x=8, y=LH-8 のまま、黒チップ `rgba(0,0,0,0.34)` 高さ 16、`maxw=chipW-10`。
- **AutoAim レティクル（描画のみ）**: 非ロック＝破線 `[6,4]`・α0.58・lw1.25 リング + 中心ドット r1.6 α0.72。ロック中＝実線・α0.92・lw1.6 リング + 中心ドット r2.6 α0.95（ロック色）。半径・中心・色 pref・8pt/1.5°制御・指 id6 解放・連続ドラッグ・pause/リード/可視チェックは不変。v1.1.27 UX のロック対象リング（狙点に r=9 リング + ドット、`autoAimLockMarkerOps`）はこの上に併存する。
- **デモ**: `Enemy3_LongDisplayName` を追加し、長名の省略・チップ・下側配置・反転（下端付近の個体、`distanceTopN=8` 時）をゲームなしで確認可能。
- **設定**: 既存 56 キーの意味・既定値・範囲・選択肢は不変。本刷新の新規は `labelBackdrop`（switch、既定 ON、`基本表示` 欄の `distanceTopN` 直後）の 1 キーのみ。v1.1.25 の `snaplineWidth`、v1.1.27 UX の `autoAimPreset` と合わせて 59 キー。NOTE（基本表示・ステータス表示・オートエイム基本）を更新。
- **パフォーマンス**: 新 op はチップのみ（ラベル 1/対象、HUD 2）。ボーン統合により全要素 ON で 1 体 13→11 ops（v1.1.27 のロック対象リング +2 と AIM ラベルは AutoAim ON 時のみ）。demo 計測（v1.1.27 統合前の visual 単体、`tools/measure_esp_style.js`）: 既定 42→44 ops / 4.35→4.51 KB、ボーン ON 90→68 ops / 10.1→8.4 KB、全要素 ON 104→91 ops / 12.1→11.2 KB、24 体合成クラウド 312→264 ops / 29.3 KB（64 KiB 上限の 45%）。host の tick+JSON 時間は +0.02〜0.1 ms 程度（60fps 予算の 1% 未満）。native・WebView レンダラは未変更。
- **CI 修正**: リリースノートの静的ブレットが `Publish release` の `run:` を 23050 文字に膨らませ、GitHub Actions の `Exceeded max expression length 21000` で push が即失敗した。静的ブレットを `.github/release-notes.txt` へ分離し、workflow 側は動的ヘッダ + `cat` に変更（run ブロック 1370 文字）。今後リリースノートを追記しても 21000 制限に抵触しない。host test で文字数上限も検証。

## 3. Host tests

- `node tools/test_knivesesp.js`（`test_knivesesp_mem.js` / `test_knivesesp_scheduler.js` / TouchGuard / TouchInject / TapSpam を含む）: **915 PASS / 0 FAIL**（local および CI run 53266350697 の Host tests で一致。Windows Node v24.20.0。v1.1.25 snapline・v1.1.27 UX・v1.1.28 scheduler マージ後）。
- 追加・更新した主な検証（詳細は [ESP_STYLE.md](ESP_STYLE.md) §7）:
  - `espLabelLayout` 純関数: 下側配置座標、名前のみ/距離のみ/両方/HP なし/hasHp=false/両方 OFF、長名 ASCII/CJK/混在/空白/制御文字、左右クランプ（左端・右端・60pt 極小画面・portrait）、下端反転（頭マーカー半径 2hr+3、頭マーカー OFF は 3pt）、クランプ
  - demo 実シーン（時刻固定 `SwFixedDate` で決定論的）: チップ 29/17/15pt、名前 11pt、距離 9pt mono、長名 `Enemy3_LongDisp…`、HP バー非重複（`>= b.b+9`）、ベースライン差 12 / 12.5、`labelBackdrop=false` でチップのみ消える、距離のみシーン、`distanceTopN=8` で最下段の個体が枠上へ反転し頭マーカー円と 3pt 以上クリア、**32 通り組合せマトリクス**
  - `snaplineEndPoint`（頭側/上端中央/足元にならない）、ラベル ON/OFF で line op 一致、反転時も頭側、描画順 遠→近
  - 描画順・ops/bytes 予算: 全要素 ON 11 ops/体、24 体クラウド 262 entity ops / 29,284 B、64 KiB 未満
  - AutoAim 非ロック（破線・ドット）/ロック中（実線・太ドット・ロック色、mem fixture）＋ v1.1.27 UX のロック対象リング・AIM 状態ラベル・プリセット（控えめ/標準/強め、8pt/1.5°上限、手動変更でカスタム復帰）
  - HUD チップ（左上/右上/中央上、showBreakdown/showStats）、進捗チップ
  - package v1.1.28 / 59 キー（56 + snaplineWidth + labelBackdrop + autoAimPreset）/ 12 セクション / NOTE / default_source / esp-repo 一致、PrefsUI セクション化・折りたたみ・複数行ラベル・titleForHeaderInSection の正しい ObjC 式（ea0470f 回帰ガード）、TapSpamUI プリセット、Log タブ MCP コピー、release-notes 分離と 21000 文字未満の回帰テスト、協調スケジューラ（SCHEDULER.md）
- 計測スクリプト: `node tools/measure_esp_style.js [before-tweak.js] source/tweaks/KnivesESP/tweak.js`

## 4. ドキュメント / モックアップ

- [ESP_STYLE.md](ESP_STYLE.md): 現状監査・デザイン原則・before/after 仕様（座標式/色/サイズ）・下側レイアウト仕様・prefs 組合せ表・パフォーマンス・実機確認手順/チェックリスト・並行ワーカーとのマージメモ。
- [docs/esp_style_mockup.html](docs/esp_style_mockup.html): Before/After 切替・背景 3 種・各 prefs トグル付きの設計モック（ScriptCanvasHtml.m と同じ描画意味論の Canvas）。PNG: `docs/esp_style_before.png` / `docs/esp_style_after.png` / `docs/esp_style_after_bright.png` / `docs/esp_style_after_dark.png`（設計モックであり実機スクショではない）。
- [ESP.md](ESP.md) §4.2/4.3、[AUTOAIM.md](AUTOAIM.md)、[UX_REVIEW.md](UX_REVIEW.md) と整合するよう v1.1.27 仕様へ更新。
- `.github/release-notes.txt` に v1.1.25（snapline）・v1.1.27（visual refresh + UX）のリリースノートを記載し、`.github/workflows/mcp-overlay.yml` は動的ヘッダ + `cat .github/release-notes.txt` で生成する。

## 5. 並行ワーカーとの統合メモ

- polyp（設定整理 + スナップライン修正）: v1.1.25 として origin/esp に push 済み（`snaplineWidth` pref・`snaplineEndPoint`・NOTE のスナップライン文言、host tests 853 PASS、CI 53262473865、IPA 4,540,000 bytes / SHA256 b86eda7f）。本ブランチにマージ済み: `snaplineEndPoint` は 1 定義、`snaplineWidth` は `lineWidth` 直後、`基本表示` NOTE は snapline と下側ラベルの両説明を含む。mem テストのスナップライン順序検証は描画順 遠→近に合わせて更新。
- kokanee（UX 改善）: v1.1.27 として origin/esp に push 済み（`autoAimPreset`・ロック対象リング/ドット・AIM 状態ラベル・PrefsUI NOTE セクション化/折りたたみ/複数行ラベル・TapSpam/TouchGuard/TouchInject/MCP/Log タブ改善・UX_REVIEW.md、`autoAimPreset` 追加で 59 キー）。本ブランチにマージ済み。kokanee の PrefsUI.m `titleForHeaderInSection` の不正な ObjC 式（`[s < count && ...]`）と TapSpamUI プリセットの cast は ea0470f で修正済み（本ブランチの host test に PrefsUI 式の回帰ガードを追加）。`autoAimPushCircle` のレティクル刷新の後に `autoAimLockMarkerOps` / `autoAimStatusLabel` が追加され、`addChromeOps` の文字列→チップ幅計算により `AIM ...` を含む統計行もチップ内に収まる。テストは両者の検証（v1.1.26 ビジュアル + v1.1.27 UX）を統合し、`expectedSections` は 59 キー順。
- oyster（協調スケジューラ）: v1.1.28 として origin/esp に push 済み（`1f0334f` + 統合 `5154d2f`/`e248fde`、SCHEDULER.md、P0-P3 タスク・読み取り予算・単一 scene stringify など）。本ブランチにマージ済みで、ビジュアル刷新の `drawEntitiesOps`/`addChromeOps`/`buildDemoItems`/`autoAimPushCircle` と 59 キー・12 セクション・release-notes 分離は維持されている（ホストテスト 915 PASS、CI 53266350697 green）。
- VisibleCheck フック（`aimEntityVisible` 等）は未変更。

## 6. CI / Release

- **CI**: GitHub Actions run `53266350697`（`mcp-overlay-build`, push to `esp`, head `e248fde`, 2027-01-02T07:29:23Z 開始, build 2m58s）**success**。Generate sources / Host tests（`git diff --exit-code` clean、**915 PASS**）/ Build app (unsigned, arm64e) / Package & verify fat IPA / symbols / Publish release すべて成功。
- **Release `mcp-overlay-latest`**（2027-01-02T07:32:36Z 更新）: IPA **4,589,816 bytes** / SHA256 **`3217aed45d12dd5289dd4f552dc885327a5ad0fbc2e4706e7b035bed4a7d96db`**、generated-tweaks.tar.gz **750,329 bytes**（SHA256 `fae25e345a588b3cf3ed09a3b1f8a56edde3b30397a55a939fef31842ab7938b`）。リリースノートに「KnivesESP v1.1.27 ESP visual refresh + below-box labels」「UX improvements outside ESP」「KnivesESP v1.1.28 cooperative scheduler」を確認。
- **CI アンブロックの履歴**: (1) 静的リリースノートが `Publish release` の `run:` を 23050 文字にし GitHub の `Exceeded max expression length 21000` で push が即失敗（run 53264528799 / 53265164853）→ `.github/release-notes.txt` へ分離し run ブロック 1370 文字化（今後の追記でも再発しない。host test で上限検証）。(2) 並行 push による concurrency cancel（53265533461 / 53265616794）。(3) PrefsUI.m の不正 ObjC 式で Build app 失敗（53265908652）→ kokanee が ea0470f で修正、TapSpamUI の cast も同 commit で修正。最終 run 53266350697 で全工程 green。
- 本書・ESP_STYLE.md・テストの最終更新コミットは `[skip ci]` 付きで push（ビルド成果物は `e248fde` のまま）。
