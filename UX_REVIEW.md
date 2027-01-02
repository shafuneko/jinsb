# UX 監査・改善レポート（ESP 以外の全機能）

対象: AutoAim（KnivesESP JS）、TapSpam、TouchGuard、TouchInject、jinsb アプリ / Tweaks / MCP 全体
方針: 既存機能・挙動・安全設計（AutoAim の 8px / 1.5° 上限・連続ドラッグ・停止しない・リード・可視/死亡/ダウン除外、TapSpam の pass-through / 物理保持 / 残留ダウンゼロ、TouchGuard の 3 経路捕捉 / sendEvent フック / 停止復帰、TouchInject の安全 API）は変更しない。JS 中心の変更は IPA 再インストール不要、共通 PrefsUI / ネイティブ表示の改善は IPA ビルドに含める。

優先度: **P0** = 誤操作・状態不明・混乱に直結 / **P1** = 迷い・負担を減らす / **P2** = あると良い。

---

## 0. 全体サマリ（優先改善）

| # | 優先 | 対象 | 問題 | 改善 | 実装 |
|---|---|---|---|---|---|
| 1 | P0 | 共通 PrefsUI | KnivesESP の 12 見出し NOTE や TouchGuard JS の 5 NOTE が**フッターに全部連結**され、設定が 1 行の巨大リスト + 巨大フッターになっていた（欄分けが UI に反映されない）。TouchGuard JS の複数行 `status` は 1 行 UITextField で編集可能だった。 | PrefNote を本物のセクション見出しにし、長い説明は先頭文だけ表示 + 「詳しい説明を見る」で展開。長文/複数行の text pref は読み取り専用の複数行ラベル表示。 | 実装（native / IPA） |
| 2 | P0 | TouchGuard | レコーディング中（capture-all）は**画面に何の表示もなく**、ユーザーは録画中か分からず、画面タップもできない。UI の「■ 停止で途中終了も可」は画面上では実行不能で誤解を招く。 | 画面上部に非干渉の録画バッジ「● レコーディング中 残り N 秒（画面タップは記録されます）」を常時表示。停止方法は自動停止 / MCP `touchguard stop` / JS と明記。 | 実装（native / IPA + JS文言） |
| 3 | P0 | 共通 PrefsUI / TouchGuard UI | 状態表示が開発者向けの内部用語の羅列（「塗りつぶし遮断: filled-square」「捕捉/デバッグ窓 passive=YES」「捕捉内訳: hitTest .../touchesBegan .../sendEvent ...」）。日本語として不自然で一目で状態が分からない。 | 状態・遮断枠数・遮断中/待機・録画残り時間を自然な日本語で要約し、専門的な内訳は「開発者向け詳細」トグルに分離。TouchGuard JS の status 文言も同様に整理。 | 実装（native / IPA + JS） |
| 4 | P1 | AutoAim | 初心者向けプリセットがなく、31 個の AutoAim 設定から自分で調整する必要がある。ゲーム内では円の色だけがロック状態の手掛かりで、停止理由（UI表示中/エンジン待ち/タッチ不可など）やロック対象が分かりにくい。 | `おすすめプリセット（カスタム/控えめ/標準/強め）` を追加（8px / 1.5° 上限は維持したまま、円半径・デッドゾーン・保持時間などを調整し、選ぶと該当プリファを一括設定）。ロック中は対象の狙点に小さなリングを表示。ステータス行に `AIM ロック中 / 待機 / 休止(理由)` を表示。 | 実装（JS / IPA不要） |
| 5 | P1 | TapSpam | ボタンが何をするボタンか「連打」だけでは伝わりにくい。長押し待ち 250ms の進捗がない。物理長押し中は画面外退避でボタンが消える理由が UI に書かれていない。Tweaks の形表示が生の `circle/rounded/square`。押下保持時間・長押し時間の範囲が UI/Prefs（50〜2000ms / 2〜100ms）とコア/MCP/ドキュメント（50〜3000ms / 1〜200ms）で不一致。 | ボタンにサブテキスト（通常「長押し」/ 待機中は「長押し NN%」/ 連打中「指を離すと停止」/ 移動「離して移動」）。Tweaks に「おすすめ設定（標準/強め/控えめ）」、形の日本語表示、実効レート範囲の表示、物理長押し中の退避説明を追加。範囲をコア/MCP に統一（50〜3000ms / 1〜200ms）。 | 実装（native / IPA + JS文言・docs、MCP文言は IPA） |
| 6 | P1 | TapSpam / TouchInject MCP | 説明文が実装と矛盾（TapSpam: 「fallback touchinject_cancel_all」→ 実際は cancel_all 不使用 / TouchInject: cancel は「全 finger 0..7 を解放」→ 実際は active な合成 finger のみ）。説明文が長すぎて要点が埋もれる。 | 実装に合わせて正確・簡潔に修正（cancel は id 指定 = その finger / id 省略・all:true = 現在 active な合成 finger のみ、物理指・盲目的イベントなし）。 | 実装（native / IPA） |
| 7 | P1 | TouchInject | テストビューのラベルが「TouchInject テスト / タップ: N / (x, y)」だけで、何が起きたら成功か分かりにくい。 | 「受信 N 回」「最後: ダウン/移動/アップ/キャンセル (x, y)」「待機中（合成タッチ待ち）」に改善。 | 実装（native / IPA） |
| 8 | P2 | jinsb Log タブ | MCP の URL / トークンが 10pt のテキスト表示だけで、手元でコピーしづらい。 | 左ナビに「MCP 情報をコピー」ボタンを追加（URL + トークンをクリップボードへ）。 | 実装（native / IPA） |
| 9 | P2 | TouchGuard UI | デバッグ枠は「遮断を有効」ON かつ枠 1 個以上のときしか表示されないことが説明されていない。 | ON/OFF スイッチ下の説明とフッターに明記（見えない理由が分かる）。 | 実装（native / IPA） |
| 10 | P2 | MCP.md | ツール一覧が「36 個」のまま（実際は 43 個）。TouchGuard/TouchInject の項目説明が旧仕様。 | 実際の登録数に合わせ、本監査の変更点を追記。 | 実装（docs） |

---

## 1. AutoAim（KnivesESP JS + 設定 / フィードバック）

### 良い点
- 既定 OFF、中央円の通常（シアン `#00E5FF`）/ ロック中（黄 `#FFD60A`）の色分け、半径・色の変更が可能。
- 安全設計が明確: 1 tick の移動上限 8pt / 角度上限 1.5°、連続ドラッグ、ターゲット消失 grace 500ms、UI 表示中は円を隠して解放、ADS 切替時の 150ms 待ち、id6 限定の release（cancel-all 不使用）、物理タッチは診断のみで停止判断に使わない。
- 診断情報（`autoAimStatus`）が非常に充実し、停止理由・FPS・ドラッグ位置・リード・校正状態を確認できる。
- prefs は 12 欄に整理され、各項目の日本語ラベル・範囲・単位は具体的（別ワーカー polyp 担当）。

### 問題点
1. **プリセットがない**: 31 キーの AutoAim 設定のうち、どれを動かせば「弱め/強め」になるか初心者には判断しづらい。
2. **設定説明が長大**: 4 つの AutoAim 欄 NOTE は各数百〜千文字あり、旧 PrefsUI ではフッターに連結されて読めない（→ 共通 PrefsUI 改善で解決）。
3. **ロック対象が見えない**: 円が黄色になっても、どの対象をロックしているかは画面上で分からない（特に円内に複数対象がいる場合）。
4. **一時停止・エラー状態が見えない**: `ui_open` / `engine_not_ready` / `camera_invalid` / `touch_unavailable` / `no_progress` / `ads_settling` などで制御が止まっていても、円の色は通常/ロック色のままで理由が分からない。
5. 既定値の妥当性: 既定 8pt / 1.5° / deadzone 6pt / grace 500ms / lead ON は人間優先のバランスとして妥当。変更不要。

### 改善案と実装
- **おすすめプリセット** `autoAimPreset`（選択式: カスタム / 控えめ / 標準 / 強め、既定 カスタム）を【オートエイム — 基本】の先頭に追加。
  - 選ぶと関連プリファ（半径・最大移動量・最大角度・デッドゾーン・切替ヒステリシス・消失保持・最大ドラッグ量）を `setPref` で一括設定。**最大移動量は 8pt、最大角度は 1.5° を超えない**（既存の安全上限を維持）。
  - 手動で個別スライダーを変更すると自動で「カスタム」に戻る（`onPrefs` で差分検出）。既定の `カスタム` では既存の全既定値・挙動を一切変更しない。
  - プリセット:
    - 控えめ: 半径 110 / 最大移動 5pt / 最大角度 1.0° / デッドゾーン 8pt / ヒステリシス 8pt / 消失保持 350ms / 最大ドラッグ 100pt
    - 標準（既存既定と同じ）: 半径 140 / 8pt / 1.5° / 6pt / 0pt / 500ms / 120pt
    - 強め: 半径 180 / 8pt / 1.5° / 4pt / 0pt / 800ms / 150pt（円を広げ・反応を速く・保持を長く。移動上限は据え置き）
- **ロック対象の強調**: ロック中は実際の狙点（リード後 `aimWorld` の投影、無効なら候補の狙点）にロック色の小さなリング（半径 9pt・線幅 1.5）を描画。円の色だけに依存しない。
- **状態の見える化**: `showStats` 有効時、AutoAim が ON のときだけステータス行に ` | AIM ロック中` / ` | AIM 待機` / ` | AIM 休止(UI表示中)` 等を追加（OFF 時は既存の行と完全に同一）。
- **設定の説明**: AutoAim 基本欄 NOTE の末尾にプリセットの説明を 1 文追加（既存の記述・テスト文字列は保持）。long NOTE は PrefsUI で折りたためるため、設定画面は見やすくなる。
- 起動時・`espSetConfig` の挙動、既存キー/範囲/既定値は不変。`autoAimPreset` 追加に伴い prefs は 57 → 58 キー。

### 実装可否
JS + package.json + esp-repo/default_source 再生成のみ（IPA 不要。ただし PrefsUI 改善は IPA ビルドに含む）。

---

## 2. TapSpam（連打機）

### 良い点
- ボタンの状態色とラベルが明確: 通常 青「連打」/ 長押し待ち 橙「待機」/ 連打中 赤「連打中」/ ドラッグ 緑「移動」/ 失敗 灰「停止」。押下中は不透明度 +0.15。
- 短押しは何もせず、ドラッグで移動して位置保存、指を離すと即停止、per-finger cancel/up（id5 限定、cancel_all 不使用）で残留ダウンゼロ。
- 物理長押し時は window を画面外退避して既存物理タッチを維持しつつ合成タップを下へ通す安全設計（実機で検証済み）。
- MCP の `ignored` 配列で未適用キーが分かる。Tweaks 専用ページで全設定を編集可能。

### 問題点
1. **ボタンの意味が「連打」だけでは伝わらない**: 初見で「長押しが必要」と分からない。待機中も単に「待機」で、あと何 ms で連打が始まるか見えない。
2. **物理長押し中にボタンが消える**: 安全上必要だが、UI/ドキュメントに理由の説明がなく、故障と誤解される。
3. **Tweaks UI のラベル**: 形が生の `circle/rounded/square`、`tapHoldMs` など内部キー名がそのまま見出しに混在、実効レート範囲が分からない。
4. **範囲の不一致**: Prefs/UI は長押し 50〜2000ms・押下 2〜100ms、コア/MCP/ドキュメントは 50〜3000ms・1〜200ms。UI 側がコアより狭く、MCP で設定した値が UI で表現できない。
5. **MCP 説明の旧仕様**: `touchinject_cancel_all` フォールバックの記述が残っている（実際は不使用）。
6. `maxHoldMs 0=無制限` の表示だが、実際は安全上限 60 秒がある（説明不足）。

### 改善案と実装
- ボタンに小さなサブテキストを追加（サイズに比例、44pt でも可読）:
  - 通常: 「長押し」 / 長押し待ち: 「長押し NN%」（2ms tick 中に 5% 刻みで更新、リモート呼び出しは最小限） / 連打中: 「指を離すと停止」 / ドラッグ: 「離して移動」 / 停止/失敗: 「指を離してね」
  - 既存のメインラベル「連打」「待機」「連打中」「移動」「停止」と色は維持。
- Tweaks UI:
  - 新セクション「おすすめ設定」に 標準 / 強め / 控えめ の 3 プリセット行（押すと該当 prefs を一括設定、既存キーをそのまま使用）。
  - 形の表示を「丸（circle）/ 角丸（rounded）/ 四角（square）」に。
  - 連打レート欄のフッターに「現在の実効レート: 12.0〜18.0 Hz（上限 25 Hz）」を動的表示。
  - ボタン欄フッターに物理長押し中の画面外退避（下へタップを通すため。指を離すと戻る）を明記。
  - 範囲をコア/MCP と統一（長押し 50〜3000ms、押下 1〜200ms）、最大継続を「0=無制限（安全上限 60 秒）」と明記。
  - 見出しの内部キー名 `(tapHoldMs)` 等を削除し、単位を日本語で統一。
- `jinsb/Prefs.m` の TapSpam schema 範囲を統一、NOTE に安全上限を追記。
- MCP `tapspam` 説明から cancel_all フォールバック記述を削除し、物理保持時の退避を追記。`maxHoldMs` のハード上限 60 秒を明記。
- `TAPSPAM.md` に UX 節・プリセット・範囲統一・退避の説明を追記。

### 実装可否
ネイティブ（TapSpam.m / TapSpamUI.m / Prefs.m / MCP.m）は IPA ビルドに含める。ロジック・安全設計・C コアは不変。

---

## 3. TouchGuard（タッチバグ遮断）

### 良い点
- 遮断は四角の塗りつぶしウィンドウ（TouchGuardBlockWindow + TouchGuardFillView）で、枠外は素通し。向き非依存（自然座標保存）。
- 3 経路捕捉（hitTest / touchesBegan / sendEvent フック）+ フォールバック + フェイルセーフ（素通し）+ 自動停止 + 永続化 + ESP 共存（Alert+12 > Alert+5）。
- デバッグ枠（既定 OFF）は通常ほぼ不可視（赤 alpha 0.02〜0.01）、ON で赤塗り 0.24 + 緑 2pt 枠。ゲームの邪魔になりにくい。
- MCP `touchguard` は status/start/stop/add/update/remove/clear/apply_detection/set_pref と旧名エイリアスを備える。

### 問題点
1. **録画中の状態が見えない**: capture-all で画面がすべて吸われるため、録画中であることも残り時間も画面上で分からない。デバッグ枠 OFF だと完全に無表示。
2. **停止方法の誤解**: UI に「■ 停止で途中終了も可」とあるが、録画中は画面タップが吸われるため UI ボタンは押せない。実際の途中停止は MCP/JS のみ。
3. **状態表示が開発者向け**: 「塗りつぶし遮断: filled-square」「遮断窓 N/N 表示（TouchGuardBlockWindow, level 2012）」「捕捉/デバッグ窓 passive=YES」「捕捉内訳: hitTest ... / touchesBegan ...」など、日常利用では意味不明。
4. **デバッグ枠の表示条件が不明**: 「遮断を有効」OFF や枠 0 個ではデバッグ枠を ON にしても何も表示されない。
5. **検出結果の文言**: 「候補 1: 5 件 (x=..., y=...) r=24pt ばらつき 2.1pt」は数値の意味が分かりにくい。
6. **JS 版の status pref**: 複数行テキストが 1 行入力欄に出るため読めない・誤編集の恐れ（→ 共通 PrefsUI で読み取り専用複数行表示に）。
7. JS 版 package.json の「レコーディング（ONで開始 / OFFで停止・解析）」も、録画中は画面から OFF にできないことを明記すべき。

### 改善案と実装
- **録画バッジ（ネイティブ）**: `TouchGuardWindow` の root に非干渉ラベルを 1 個追加（`userInteractionEnabled=NO`, 最前面 zPosition）。録画中だけ画面上部中央に
  `● レコーディング中 残り N 秒（画面タップは記録されます）` を表示。0.5 秒タイマーで残り時間更新、終了で非表示。フェイルセーフ時は表示しない。既存の capture-all / sendEvent フック / 停止復帰 / 遮断ウィンドウには一切触れない。
- **録画の説明修正（UI / JS / docs）**: 「設定時間で自動停止します。途中で止める場合は MCP `touchguard {action:"stop"}` または JS から。録画中は画面タップが記録に使われるため、画面の操作はできません」と明記。検出は停止後に最大件数順で表示。
- **ネイティブ UI の状態表示刷新**:
  - 要約（常時）: `状態 / 遮断枠数・デバッグ枠 / 遮断ウィンドウ表示 / 座標 / 検出サマリ / 録画残り` を自然な日本語で表示。
  - `開発者向け詳細を表示` 行を追加（既定 OFF）。ON のときだけ hitTest/touchesBegan/sendEvent 内訳、フック状態、capture ウィンドウ passive 等を表示。所有者が必要なときだけ展開できる。
  - 文言例: `遮断方式: 四角の塗りつぶし（枠内だけ吸収・枠外は素通し）`、`遮断ウィンドウ: 2/2 個が作動中`、`捕捉用ウィンドウ: 待機中（パッシブ）`。
- **デバッグ枠の説明**: スイッチ説明に「遮断を有効 ON かつ遮断枠 1 個以上で表示」と明記。フッターにも補足。
- **検出結果の表現**: `検出候補 1: 5 回タップ・中心 (x, y)・半径 24pt・ばらつき 2.1pt` + 追加状態。
- **TouchGuard JS**: status 文言を自然な日本語に変更（上記要約 + 詳細行）、package.json の recording 説明・NOTE を更新、バージョン 1.0.4。
- **MCP**: 説明文の要点整理（アクション一覧・座標系・録画の自動停止/停止方法）。status の既存キーは不変。

### 実装可否
ネイティブ（TouchGuard.m / TouchGuardUI.m / MCP.m）は IPA ビルド。JS 版は Source 配信（esp-repo / default_source 再生成）。既存の 3 経路・フック・停止復帰・C コア・ヒットテストは不変。

---

## 4. TouchInject（合成タッチ注入）

### 良い点
- 安全性が高い: `bks_send` 完全削除、`auto` は実機検証済み `iohid_local -> iohid_sb` のみ、tap/test_tap/test_drag は必ず up/cancel クリーンアップ、cancel_all は active 合成 finger のみ（盲目的イベントなし）、予約 finger id 5/6/7 で競合回避。
- status が詳細（apis/downFingers/residualDown/initCleanup/physicalDetect/fingerMap/dispatch/testView/config）。
- テストビューで座標・一致判定（deliveredToTestView / matchedTestPoint / matchedEndPoint / movedDelta）を確認できる。

### 問題点
1. **MCP 説明の旧仕様**: `cancel` が「id 省略または all:true で全 finger 0..7 を解放」と書かれているが、実際は active な合成 finger のみで物理指に触れない。`all` プロパティ説明も同様に旧仕様。
2. **説明文が長大**: 1 つの description に全仕様が詰め込まれ、action と引数の対応が追いにくい。
3. **テストビューの表示**: 受信回数と座標だけで、最後のイベント種別や「待機中」が分からない。
4. **テストビューのサイズ/色**: 中央のオレンジ枠（既定 220×136 上限）は見つけやすい。過剰な UI は不要。
5. A/B config（handIndex/handIdentity/includeActive）: status の `dispatch`/`config` に反映され、既定値も明記されている。`config` で既定値に戻す方法を説明に明記すると親切。

### 改善案と実装
- MCP `touch_inject` 説明を正確・簡潔に修正（cancel の active-only 挙動、all の説明、handIndex/handIdentity/includeActive の既定値を明記）。テストが参照するキーワードは維持。
- テストビューのラベル改善: `TouchInject テスト` / `受信: N 回` / `最後: ダウン|移動|アップ|キャンセル (x, y)`、未受信時は `待機中（合成タッチ待ち）`。ラベル文字列は既存テストの `TouchInject テスト` を維持。
- `touchinject_status` の `testView` に `lastPhaseName`（down/move/up/cancel）を追加（既存フィールドは不変）。status/エラー文言の一貫性を確認。
- `TOUCHINJECT.md` に UX 改善・MCP 説明修正を追記。

### 実装可否
ネイティブ（TouchInject.m / MCP.m）は IPA ビルド。API・座標変換・フレームパッキング・安全処理は不変。

---

## 5. jinsb アプリ / Tweaks / MCP 全体

### 良い点
- Tweaks タブは ON/OFF で並び替え、検索、Turn All Off / Back On、Sources 更新（Update All）、テーマ/フォント等の専用画面。
- 危険操作（Respring、Stop KRW、全消去、初期化、Turn All Off）に確認ダイアログ。KRW のキャリア表示・停止警告もあり。
- TouchGuard / TapSpam は専用設定画面、KnivesESP / TouchGuard JS は PrefsUI のスキーマ駆動画面。

### 問題点
1. **共通 PrefsUI が NOTE 見出しをセクションとして表示しない**（最重要）。KnivesESP の 12 欄・TouchGuard JS の複数欄が 1 セクションに押し込まれ、NOTE は全連結フッター。長い設定画面では現在位置を見失う。
2. 長文/複数行の text pref（TouchGuard JS の status）が 1 行の編集可能テキストフィールドで表示される。
3. Log タブの MCP URL/トークンが小さなテキスト表示のみでコピーしづらい。
4. MCP.md のツール数・一部説明が実装とずれている。
5. Sources の更新/検索 UI は上流由来で英語混在（T() でローカライズ）。大幅な改修は本タスクの範囲外だが、UX_REVIEW に提案として残す。

### 改善案と実装
- **PrefsUI 改修**:
  - `PrefNote` をセクション見出しとして扱い、見出し内の先頭 `【...】` をセクションタイトルに、残りを説明として表示。説明が長い場合は先頭 1 文のみの要約 + 「詳しい説明を見る / 閉じる」行で展開。展開状態は画面内で保持。
  - 末尾に置かれた NOTE（従来型）は従来どおりフッターに表示し、既存の単一 NOTE 設定画面の見た目を壊さない。
  - 値が 48 文字超 or 改行を含む PrefText は編集不可の複数行ラベル表示（TouchGuard JS status が読みやすい）。
  - スライダー・スイッチ・選択肢・リセットの挙動は不変。
- **Log タブ**: 左ナビに「MCP 情報をコピー」ボタン（URL + トークン + 使い方をクリップボードへ、完了アラート）。
- **MCP 全体**: `touch_inject` / `tapspam` / `touchguard` の説明文を実装に合わせて修正。MCP.md のツール数を 43 に修正し、本監査の追加を記載。
- **用語統一**: UI では「タッチバグ遮断」「連打ボタン（TapSpam）」「合成タッチ注入」、MCP/status では既存の英字キーを維持しつつ説明文は日本語名 + 英語キー併記。危険操作の確認は既存どおり維持。

---

## 6. 全機能共通の UX 原則チェック

| 原則 | 状況 | 対応 |
|---|---|---|
| 用語統一（日本語ラベル + 内部キー） | UI に生の `circle`/`filled-square`/`passive=YES`/`hitTest` などが露出 | 自然な日本語へ。内部キーは開発者向け詳細/MCP のみ |
| 状態の見える化（ON/OFF/録画中/テスト中/接続） | TouchGuard 録画中が無表示、AutoAim の停止理由・ロック対象が見えない、TapSpam 待機進捗なし | 録画バッジ、AIM 状態ラベル + ロックリング、長押し進捗 |
| 誤操作防止 | 危険操作の確認は概ねあり。TouchGuard JS の status 編集可能は誤操作リスク | 長文 text pref を読み取り専用化。録画の停止方法を明記 |
| デフォルトで安全・直感 | 既定 OFF / 限度あり / 確認あり | 既定値は不変。プリセットは「カスタム」既定で既存挙動を維持 |
| 説明過多にしない | KNIVESESP NOTE が長大 | PrefsUI で折りたたみ、要約 + 展開 |
| 性能・既存機能を壊さない | — | 既存ロジック・C コア・安全設計は不変。表示テキスト/プリセット/UI 構造のみ |

---

## 7. 実装・検証結果

### 7.1 実装した変更（2027-01-02）

| ファイル | 変更 |
|---|---|
| `jinsb/PrefsUI.m` | NOTE の `【...】` 見出しを実セクション化（`buildSections` / `titleForHeaderInSection`）、長文 NOTE の要約 + 「詳しい説明を見る / 説明を閉じる」折りたたみ、従来型末尾 NOTE はフッター維持、48 文字超/改行入り `text` pref を読み取り専用複数行ラベル化。既存のスイッチ/スライダー/選択肢/リセット/外部変更リロードは不変。 |
| `jinsb/Prefs.m` | TapSpam の範囲をコア/MCP と統一（`longPressDelayMs` 50〜3000、`tapHoldMs` 1〜200）。NOTE に物理長押し中の画面外退避・安全上限 60 秒を追記。 |
| `jinsb/TapSpamUI.m` | セクション追加「おすすめ設定」（標準/強め/控えめ、`TSPresetValues`・`TSPresetMatches`）、形の日本語表示、内部キー名を見出しから除去、現在の実効レート範囲の動的フッター、物理長押し退避の説明、安全上限 60 秒表記、スライダー範囲統一。 |
| `tweak_sources/TapSpam/TapSpam.m` | `gButtonSubLabel` 追加（長押しで連打 / 長押し NN% / 指を離すと停止 / 離して移動 / 指を離してね）、`tsp_update_wait_progress`（待機中 5% 刻み更新）、既存メインラベル/色/状態機械/入出力/pass-through/物理保持は不変。 |
| `tweak_sources/TouchGuard/TouchGuard.m` | 録画中のみ表示する非干渉 `gRecordBadge`（`● レコーディング中 残り N 秒（画面タップは記録されます）`、`userInteractionEnabled=NO`、`zPosition=1000`、0.5 秒更新、停止/フェイルセーフ/非表示で非表示、proxy 退役対応）。3 経路捕捉 / sendEvent フック / 遮断小窓 / C コアは不変。 |
| `jinsb/TouchGuardUI.m` | 要約を自然な日本語へ刷新、専門的な内訳は「開発者向け詳細を表示（診断情報）」トグル（既定 OFF）へ分離。録画の自動停止・画面操作不可・途中停止は MCP `touchguard stop` / JS を明記。デバッグ枠表示条件を明記。検出候補/遮断枠の文言改善。スイッチ説明更新。 |
| `jinsb/ViewController.m` | Log タブ左ナビに MCP URL + トークンのワンタップコピーボタン（`copyMCPInfo`）。 |
| `jinsb/MCP.m` | `tapspam` 説明の旧 cancel_all フォールバック記述を削除し per-finger cancel→up・物理保持時の画面外退避・60 秒上限・範囲を明記。`touch_inject` 説明の cancel/all 旧仕様（全 finger 0..7 解放）を active-only に修正し、config の A/B 既定値と test view 表示を追記。`touchguard` 説明に録画の自動停止/画面操作不可/バッジ/停止方法を追記。 |
| `tweak_sources/TouchInject/TouchInject.m` | テストビューラベルを「受信: N 回 / 最後: ダウン|移動|アップ|キャンセル (x, y)」と未受信時「待機中（合成タッチ待ち）」に改善。`status.testView.lastPhaseName` を追加。 |
| `source/tweaks/KnivesESP/{tweak.js,package.json}` | **v1.1.28**（並行ワーカー finback の v1.1.26 ESP ビジュアル刷新（下側ラベルクラスタ、`labelBackdrop`、AutoAim レチクル破線/ロック実線）と oyster の v1.1.28 協調スケジューラにマージ）: `autoAimPreset`（カスタム/控えめ/標準/強め）を追加（【オートエイム — 基本】の `autoAim` 直後、59 キー = 56 既存 + `snaplineWidth` + `labelBackdrop` + `autoAimPreset`）。`AUTO_AIM_PRESETS` / `autoAimHandlePresetOnPrefs` / `autoAimApplyPreset` / `autoAimPresetNames`。ロック中の狙点リング+ドット（`autoAimLockMarkerOps`、既存レチクルと併存）、`autoAimStatusLabel` をステータス行へ `| AIM ...` 表示（HUD チップ対応）。8pt/1.5° 上限・既定値・連続ドラッグ・リード・可視/死亡/ダウン除外は不変。 |
| `source/tweaks/TouchGuard/{tweak.js,package.json}` | v1.0.4: status 文言を自然な日本語へ（遮断方式: 四角の塗りつぶし（filled-square）、遮断ウィンドウ M/N 個が作動中、捕捉用ウィンドウ: 待機（passive=YES）、遮断実績、捕捉内訳、録画中の画面操作不可・停止方法）。recording/debug/status のラベル・説明を更新。キー構成は不変。 |
| `jinsb/default_source.json` / `esp-repo/*` | `make_source.py` で再生成（KnivesESP 1.1.28 / TouchGuard JS 1.0.4、旧 1.1.25〜1.1.27 / 1.0.3 パッケージ削除）。 |
| docs | `AUTOAIM.md` / `TAPSPAM.md` / `TOUCHGUARD.md` / `TOUCHINJECT.md` / `MCP.md`（ツール数 43 へ修正 + UX 改善節）/ `.github/workflows/mcp-overlay.yml`（Release note）。 |
| tests | `tools/test_knivesesp.js` / `test_knivesesp_mem.js` / `test_tapspam.js` / `test_touchguard.js` / `test_touchguard_js.js` / `test_touchinject.js` を更新・追加（PrefsUI セクション/折りたたみ/複数行、AutoAim プリセット適用と上限/状態ラベル/ロックリング、TapSpam サブテキスト/進捗/プリセット/範囲/MCP 文言、TouchGuard 録画バッジ/状態要約/開発者詳細トグル/JS status/版、TouchInject テストビュー表示/MCP cancel 文言、Log タブコピー）。 |

### 7.2 既存機能・安全性の非変更チェック

- **AutoAim**: プリセットは `autoAimMaxStepPx <= 8`・`autoAimMaxAngularStepDeg <= 1.5` を常に守る。既定 `カスタム` は既存既定値そのもの。id6 限定 up/cancel・cancel-all 不使用・連続ドラッグ・grace 500ms・リード・可視/死亡/ダウン除外のコードは未変更（既存ホストテスト全通過）。
- **TapSpam**: C コア（`TapSpamCore.c/h`）・状態機械・`TspTouchGate`・pass-through（remote hitTest / window 非対話 / 画面外退避）・残留ダウン防止・API・MCP action は未変更。表示ラベル・サブテキスト・Tweaks UI・Prefs 範囲のみ変更。
- **TouchGuard**: C コア・遮断小窓・3 経路捕捉・sendEvent フック・フェイルセーフ・停止復帰・永続化・JS プリミティブ API は未変更。録画バッジは既に capture-all しているウィンドウ内の表示ラベルのみ。UI の文言・トグル・status 文言のみ変更。
- **TouchInject**: 注入 API・座標変換・フレームパッキング・安全解放・active-only cancel_all・物理検知は未変更。テストビューのラベルと status 追加キー、MCP 説明のみ。
- **Common / Log**: PrefsUI の表示構造改善（既存コントロールの動作・外部変更リロードは維持）。Log タブは左ナビにコピーボタン追加のみ。

### 7.3 ホストテスト

- ローカル実行（finback v1.1.26 + oyster v1.1.28 マージ後、生成 assembly 同期後）: `node tools/test_knivesesp.js` **915 PASS / 0 FAIL**（`test_knivesesp_mem.js` / `test_touchguard.js` / `test_touchguard_js.js` / `test_touchinject.js` / `test_tapspam.js` / `test_knivesesp_scheduler.js` を含む。TapSpam/TouchGuard/TouchInject の C コアテストは MSVC `cl` でコンパイル・実行）。
- 個別: `node tools/test_tapspam.js` 135 PASS、`node tools/test_touchguard.js` 134 PASS、`node tools/test_touchinject.js` 145 PASS。
- 既存の ESP ビジュアル・協調スケジューラ・Canvas renderer・キャプチャ保護・AutoAim mem fixture（プリセット既定/ロックリング追加チェック含む）も全通過。

### 7.4 CI / IPA / Release

- **CI**: GitHub Actions run `53266350697`（https://github.com/shafuneko/jinsb/actions/runs/53266350697, `mcp-overlay-build`, push, `esp`, commit `e248fde` = 本 UX 変更 + finback v1.1.26 ビジュアル + oyster v1.1.28 協調スケジューラをマージしたコミット）**success**（Generate / Host tests / Build / Package / Publish release すべて成功）。
- **CI host tests**: **915 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`）。当初のビルド失敗（`PrefsUI.m` の `[s < count && [...]]` 構文エラー）を修正して再実行で成功。
- **IPA**: `jinsb-mcp-overlay-unsigned.ipa` **4,589,816 bytes** / SHA256 **`3217aed45d12dd5289dd4f552dc885327a5ad0fbc2e4706e7b035bed4a7d96db`**（fat arm64e + arm64e.x1、cpusubtypes [2, 12]、FAT CHECK OK、SYMBOL CHECK OK、bundle id `com.shafuneko.jinsb.mcp`）。
- **generated-tweaks.tar.gz**: **750,329 bytes**（asset digest `sha256:fae25e345a588b3cf3ed09a3b1f8a56edde3b30397a55a939fef31842ab7938b`、Release asset digest 一致）。
- **Release**: `mcp-overlay-latest` 更新（asset IPA / .sha256 / generated-tweaks 差し替え）。
- **生成 assembly sync**: CI artifact から `jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s`、`jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s`、`jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s` を同期（`[skip ci]`）。`OverlayHUD` / `EspDemo` / `ScriptCanvas` は差分なし。
- **実機 MCP**: ワーカーは実機 MCP に触れていない。新 UI（PrefsUI セクション/折りたたみ、TouchGuard 録画バッジ、TapSpam サブテキスト/プリセット、AutoAim ロックリング/AIM 表示、TouchInject テストビュー表示、Log タブ MCP コピー）の実機見た目確認はオーナー / Breaker の確認待ち。

---

## 8. 今回は未実装の提案（大きな UI 改修・実機確認が必要なもの）

- **Sources / Updates 画面の英語混在**: 上流 jinsb 由来の文言は `T()` ローカライズ前提で英語が多く、日本語環境では
  一部英語のまま。全文字列の日本語化は翻訳ファイルと上流マージの負担が大きいため、今回は未着手（提案）。
  特に「Update All」「Pull to refresh」「Installed」などの操作語とエラー文言は、次回まとめて
  `ja.lproj` / `zh-Hans.lproj` と併せて整理するのが安全。
- **Tweaks 設定画面の検索**: KnivesESP は 58 キーと多く、設定名で検索できると迷いが減る（未実装・提案）。
- **TapSpam 物理長押し中の常設インジケータ**: WindowServer のタッチルーティングを壊さない別ウィンドウ
  （AXUIPassiveWindow 等）の実機検証が前提。v1.1.26 では待機中進捗と UI/docs 説明に留めた（§2.1 / TAPSPAM.md §4）。
- **TouchGuard デバッグ枠の「遮断を有効 OFF でもプレビュー」**: mode 計算と受動窓のヒットテスト条件に触れるため
  実機確認が必要。v1.1.26 は表示条件の明記に留めた。
- **TouchInject / TouchGuard の status JSON 多言語化**: MCP の status キーは既存ツールとの互換のため英語キーのまま
  維持し、日本語は人間向け UI 文言に限定した（提案として、MCP 利用者向けに任意の `label` フィールド追加は可能）。
- **AutoAim のゲーム内追加 HUD（AIM 状態の常時バッジ等）**: ステータス行 + 円色 + ロックリングで十分と判断。
  追加の常時 HUD は画面を隠すため見送り。
