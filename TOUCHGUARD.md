# TouchGuard（タッチバグ遮断）— ゴーストタッチ遮断 tweak

対象: `shafuneko/jinsb` 作業ブランチ `shafuneko/touchguard`（基点 `origin/esp` = `b2a5cbd`、fixes18 + upstream 2.6.0 反映後。
その後 `origin/esp` に docs のみの `da64550` が追加されたがコードは同一）。
jinsb fork の compiled tweak として、iPad の液晶不良で特定の物理位置に頻発するゴーストタッチ（タップ）を
端末全体（SpringBoard / 全アプリ / ゲーム前面）で吸収する。**実機 MCP は未使用**。設計・実装・ホストテスト・CI・
IPA ビルドまでを端末なしで完遂し、実機確認項目は §8 のチェックリストにまとめた。

関連: [ESP.md](ESP.md) / [TOUCH_PASSTHROUGH.md](TOUCH_PASSTHROUGH.md) / [MCP.md](MCP.md)

---

## 0. Sources（repo）取り込みと IPA ビルド要否

**判定**: 既存のネイティブ API（`overlay.*` / ScriptCanvas）だけでは実現できない。ScriptCanvas の
オーバーレイウィンドウは `hitTest` が常に nil の受動ウィンドウ（`AXUIPassiveWindow` / 強制 hitTest nil）で、
タッチ座標の取得 API も「枠内だけ吸収・枠外は貫通」を切り替える API も無い。したがって **ネイティブ追加は必須**。
（script の `cls/obj/hook` で `UIWindow hitTest:` 等を JS フックする案は、全タッチ経路のフック遅延・
安定性・枠管理 UI の制約が大きく採用しない。）

**IPA ビルドは必要か**: この機能を入れる **IPA のビルド/インストールは 1 回必要**（ネイティブの遮断ウィンドウと
プリミティブ API を追加するため）。ただしネイティブ側は最小限の汎用プリミティブに限定し、レコーディング
セッション・クラスタリング・自動検出・遮断枠管理・永続化・Tweaks 設定 UI は **Sources から取り込む JS
パッケージ**に置いた。したがって一度この IPA を入れれば、以後の TouchGuard のロジック・調整・UI（script prefs）
の更新は **Sources の repo 経由で IPA 再ビルド不要**（KnivesESP と同じ更新経路）。TouchGuard マージ前の既存
IPA だけでは Sources の JS 版は動かない（`touchguard` プリミティブ未搭載のため。その場合はネイティブ版が
入った IPA を 1 回インストールする）。

**ネイティブ側（汎用プリミティブのみ）**:

- 枠ごとの塗りつぶし遮断窓 `TouchGuardBlockWindow` + `TouchGuardFillView`（SpringBoard、windowLevel `Alert + 12`）
  による枠内吸収・枠外貫通（§2.1）。`TouchGuardWindow` は捕捉（レコーディング）・デバッグ枠描画用の受動窓
- capture-all レコーディングと自然座標の捕捉点バッファ（最大 8192 点）
- デバッグ枠（CAShapeLayer）描画
- Script.m の `touchguard` オブジェクト経由の JS バインディング（下記 §2.7）

**repo 側 JS パッケージ**: `source/tweaks/TouchGuard/`（id `com.shafuneko.touchguard`、Tweaks 表示名
**「タッチバグ遮断 (JS)」**、version `1.0.2`）。`esp-repo/repo.json` に KnivesESP と並んで登録される
（`esp-repo/packages/com.shafuneko.touchguard-1.0.2.json`）。同梱の `jinsb/default_source.json` にも含まれる
（`auto: false` なので自動インストールはされない）。

**Sources から取り込む手順（オーナー）**:

1. 上記プリミティブ入りの IPA をインストールし、jinsb を起動して Log タブで **Inject**（Tweaks → Built in の
   **TouchGuard** 外側スイッチは既定 ON のまま。OFF にすると JS 版からプリミティブを呼べない）。
2. **Sources** タブ（From sources）→ 右上の ＋ → `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` を追加
   （またはビルド済み `esp-repo` を HTTP サーバに置いた URL）。一覧に **Knives Out ESP** と
   **タッチバグ遮断 (JS)** が出る。
3. **タッチバグ遮断 (JS)** をインストール（Sources のパッケージ画面 → Install）。Tweaks タブの Off 側
   または検索で出るのでスイッチを **ON**。設定（歯車/行タップ）を開く。
4. 設定ページで操作する（§5.1）。ネイティブの「タッチバグ遮断」専用ページ（Built in）とは**併用しない**：
   JS 版を使うときはネイティブページの「遮断を有効」を OFF のままにする（逆にネイティブ版だけ使うなら
   JS 版スイッチを OFF にすればネイティブプリミティブは解放される）。
5. 以降の JS 更新は Sources の更新ボタン（Update / Update All）で取り込める（IPA 不要）。
   MCP からも `script_load` で `source/tweaks/TouchGuard/tweak.js` を差し替え可能。

> 既知の注意: `esp-repo` は CI が `python3 tools/make_source.py source --only com.34306.knivesesp,com.shafuneko.touchguard -o esp-repo`
> で再生成する。この出力は `esp` ブランチにコミットされる（§10）。
> GitHub raw（`raw.githubusercontent.com/.../esp/esp-repo/repo.json`）は CDN キャッシュで数分ほど旧内容
> （KnivesESP のみ）を返すことがある。Sources 追加直後に TouchGuard が出ない場合は少し待ってから
> Pull to refresh（Sources の再読込）をやり直す。パッケージ実体
> `packages/com.shafuneko.touchguard-1.0.4.json` は新規パスなので即時取得できる（旧 1.0.0〜1.0.3 は削除済み）。
> 既に旧版をインストール済みの端末では Sources の Update で 1.0.4 に更新できる。

### 0.1 ネイティブ compiled tweak と Sources JS の排他設計（二重ウィンドウ防止）

- **遮断窓は compiled tweak の単一実装が所有**: compiled tweak `TouchGuard` が、フルスクリーンの受動
  `TouchGuardWindow` と、遮断枠ごとの塗りつぶし小窓 `TouchGuardBlockWindow`（+ `TouchGuardFillView`）を
  管理する。Sources JS パッケージ `com.shafuneko.touchguard` は**新しい UIWindow / UIView / フックを
  一切作らず**、`touchguard.configure/start/stop/takePoints/release/status` でこの同じネイティブ実装の
  枠・有効状態・キャプチャを設定するだけ。JS 版の UI は jinsb の Tweaks prefs 画面（アプリ内）であり、
  SpringBoard に第 2 のオーバーレイや設定画面を作らない。
- **JS 所有権（`gScriptOwned`）**: JS が `touchguard.configure()` を呼ぶと `scriptOwned=true` になる。以後は
  `tg_apply_state()` がネイティブ `pref.TouchGuard.*` を読まず、`tg_apply_effective_state()` で JS が設定した
  枠・有効状態・デバッグ枠をそのまま再適用する。したがってネイティブ専用ページのスイッチや
  `pref.TouchGuard.*` を変えても、実行時の遮断やウィンドウが二重に作られる/上書きされることはない
  （JS 所有中はネイティブ prefs 変更は無視される）。
- **JS 解除時の復帰**: JS パッケージのスイッチ OFF、`script_stop`、`script_load` による再読込、スクリプト停止時は
  `Script.m` が `touchguard_primitive_release(identifier)` を呼び、録画を止めて `gScriptOwned=NO` にし、
  ネイティブ prefs 状態を再適用する（既定は enabled=OFF・枠 0 個なのでウィンドウ非表示・完全素通し）。
  以後はネイティブ専用ページだけが有効になる。
- **運用上の排他**: ネイティブ専用ページの枠操作（`touchguard_add_circle/update_circle/...`）とネイティブ側
  MCP `touchguard` の枠変更・録画開始は実行時状態を直接書き換えられるため、JS 版を使う間は行わない
  （ネイティブページの「遮断を有効」は既定 OFF のままにする）。JS 版とネイティブ専用ページはどちらか一方を
  使う。どちらを使ってもネイティブ実装は 1 つ（フルスクリーン受動窓 1 + 現在の枠数分の塗りつぶし小窓）で、
  二重ウィンドウ・二重遮断にはならない。
- **respring / 再 Inject**: JS 所有中は新 SpringBoard でも `tg_apply_state()` → `tg_apply_effective_state()` が
  JS 設定の枠で同じ受動窓＋塗りつぶし小窓を作り直す（`gState` は jinsb プロセス内に保持）。jinsb 再起動時は JS が
  prefs のスロットから再 configure する。

---

## 1. 何が入ったか（ファイル一覧）

| ファイル | 内容 |
|---|---|
| `jinsb/TouchGuardCore.h` / `jinsb/TouchGuardCore.c` | UIKit 非依存のポータブル C コア。座標変換（自然座標 ⇄ 現在の画面座標、向き非依存）、枠ヒットテスト、塗りつぶし遮断窓の矩形・ローカル正方形ヒット計算（`tg_blocker_rect` / `tg_block_local_hit`）、クラスタリング（greedy leader → 近接クラスタのマージ → 最近傍再割り当て 2 回 → ばらつき → 件数降順ソート）、候補半径計算、枠のクランプ。アプリとホストテストの両方でコンパイルされる。 |
| `tweak_sources/TouchGuard/TouchGuard.m` | compiled tweak 本体（tweak 識別子 `TouchGuard`、ログ接頭辞 `[touchguard]`）。遮断は遮断枠ごとの塗りつぶし小窓 `TouchGuardBlockWindow : UIWindow`（windowLevel `UIWindowLevelAlert + 12` = 2012、ESP の ScriptCanvas は `Alert + 5` = 2005）＋ `TouchGuardFillView : UIView`＋正方形 `CAShapeLayer` fill で行い、**吸収範囲＝表示＝同じ正方形**（frame に余白なし、標準 UIKit hit testing が塗りつぶしビューを直接ヒット）。フルスクリーンの `TouchGuardWindow : UIWindow` / `TouchGuardRootView : UIView` は捕捉（レコーディング）とデバッグ枠描画用の受動窓。レコーディングは (a) `hitTest`、(b) `touchesBegan`（`locationInView:` + `preciseLocationInView:` フォールバック）、(c) レコーディング中だけ有効化する SpringBoard `UIApplication -sendEvent:` 観測フック（`MSHookMessageEx`）の 3 経路で捕捉し、同一タップを 50ms/3pt で重複排除する。クラスタリング、枠 CRUD、検出候補の自動追加、デバッグ枠（矩形 CAShapeLayer）、永続化、フェイルセーフ、再 Inject 復帰、公開 C API（`touchguard_*`）を含む。 |
| `jinsb/TouchGuard.h` | UI / MCP から呼ぶ公開 C API 宣言（`touchguard_status` / `touchguard_start_recording` / `touchguard_stop_recording` / `touchguard_add_circle` / `touchguard_update_circle` / `touchguard_remove_circle` / `touchguard_clear_circles` / `touchguard_apply_detection_to_circles` / `touchguard_refresh`）。 |
| `jinsb/TouchGuardUI.h` / `jinsb/TouchGuardUI.m` | Tweaks の専用ページ「タッチバグ遮断」と遮断枠エディタ（位置 X/Y・半径スライダー、削除）。オン/オフ、レコーディング開始/停止、状態表示、検出結果（件数順）、候補の枠への追加、枠の一覧・手動追加・全消去・スワイプ削除、デバッグ枠トグル、検出設定スライダー。0.5 秒ごとに `touchguard_status()` を `rl_tweak_queue()` 経由で取得。 |
| `jinsb/Prefs.m` | `@"TouchGuard"` の prefs スキーマを追加（独立キー `pref.TouchGuard.*`）。 |
| `jinsb/PrefsUI.m` | Tweaks 一覧で `TouchGuard` を「タッチバグ遮断」と表示し、タップで `TouchGuardPrefsViewController` を開く（既存 tweak の設定画面・ESP には触れない）。Script prefs ページは `NSUserDefaultsDidChangeNotification` を監視し、スクリプトが `setPref` で書いた状態（TouchGuard JS の status/recording/枠スロット等）を表示中でも最大 0.35 秒で反映する（スライダー操作中・スイッチ押下中・テキスト編集中はリロードを保留）。 |
| `jinsb/TweakRT.m` | `kTweaksOnByDefault` に `TouchGuard` を追加（Inject 直後から専用ページが使える。遮断自体は既定 OFF・枠 0 個なので何も起きない。外側スイッチを OFF にして再 Inject すれば tweak 自体を止められる）。 |
| `jinsb/MCP.m` | MCP ツール `touchguard` を追加（下記 §6）。`jinsb_status` に `touchguard` 状態を追加。既存の `script_load` / `script_eval` / `esp_demo` 等は変更なし。 |
| `jinsb/Script.m` | `touchguard` JS バインディングを追加（`available/configure/start/stop/takePoints/release/status`）。スクリプト停止・スイッチ OFF 時に `touchguard_primitive_release(identifier)` を呼んでネイティブ状態を解放。既存の `mem` / `overlay` / `cls` 等は未変更。 |
| `source/tweaks/TouchGuard/package.json` + `tweak.js` | Sources 用 JS パッケージ `com.shafuneko.touchguard`（「タッチバグ遮断 (JS)」）。レコーディングセッション、クラスタリング（C コアと同等アルゴリズムの JS 移植）、自動候補追加（6 スロット、重複スキップ）、枠スロット管理、prefs 永続化、script prefs UI。 |
| `esp-repo/repo.json` + `esp-repo/packages/com.shafuneko.touchguard-1.0.2.json` | Sources 配布用エントリ（KnivesESP と併記）。CI で `--only com.34306.knivesesp,com.shafuneko.touchguard` により再生成（旧 1.0.0 / 1.0.1 は削除）。 |
| `jinsb/default_source.json` | 同梱ソース再生成（9 tweaks、TouchGuard JS を含む。`auto` なし）。 |
| `tools/test_touchguard_js.js` | JS パッケージのホストテスト。Node VM 上で実際の `tweak.js` をモック `touchguard` / prefs で実行し、クラスタリング・記録→停止→自動候補・重複・手動スロット編集・全消去・autoAdd OFF+addDetected・自動停止・configure 失敗・未利用→復帰・switch OFF/ON・再起動後の永続化・録画中の再 configure 抑止・捕捉内訳 status 表示・開始失敗時の recording 復帰・package/repo/CI/ドキュメント配線を検証。 |
| `tools/test_touchguard_core.c` / `tools/test_touchguard.js` | ホストテスト。C コアを実際にホスト C コンパイラ（CI の clang / ローカル Windows の MSVC）でコンパイル・実行し、座標変換の向き非依存性・ヒットテスト（枠内吸収/境界/枠外貫通/無効枠/空リスト）・塗りつぶし遮断窓の矩形とローカル正方形ヒット（自然/4回転/複数枠/無効入力）・クラスタリング（件数順・閾値・マージ・ノイズ除去・4 向き不変）・レコーディング重複排除（同一タップの 50ms/3pt 重複、窓切れ、別座標、回転変換後の一致）を検証。さらに JS パッケージテスト（`tools/test_touchguard_js.js`）と tweak の塗りつぶし遮断窓 / 受動捕捉窓 / 3 経路捕捉 / `sendEvent` フック / カウンタ / UI の捕捉内訳 / prefs ライブ更新 / MCP / CI / ESP 非干渉の静的検査を行う。`tools/test_knivesesp.js` から require されるので CI の既存ホストテストステップで実行される。 |
| `jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s` | `tools/add_tweak.sh tweak_sources/TouchGuard TouchGuard` が CI で生成する arm64e アセンブリ（アーティファクト `generated-tweaks.tar.gz` から取り込んでコミット）。 |
| `.github/workflows/mcp-overlay.yml` | CI: トリガに `shafuneko/touchguard` を追加、TouchGuard の assembly 生成・artifact tar/upload・シンボル検査（`_touchguard_*` / `_tg_*`）を追加、Release タグをブランチ別に `touchguard-latest`（esp では従来どおり `mcp-overlay-latest`）へ分離、リリースノートに TouchGuard を追記。 |
| `TOUCHGUARD.md` | 本ドキュメント。 |

既存の `tweak_sources/ScriptCanvas/*`、`tweak_sources/EspDemo/*`、`source/tweaks/KnivesESP/*`、`esp-repo/*`、`jinsb/default_source.json`、`jinsb/Script.*`、`jinsb/Sources.*` は**未変更**。

---

## 2. 設計

### 2.1 遮断オーバーレイ（端末全体）

**方式変更（2027-01-01 実機報告）**: 実機で「debugRings はゲーム前面で見えるが、ゲーム前面のタップで
`hitTests` が増えないケースがあり吸収が安定しない（フルスクリーン透過ウィンドウの `hitTest` オーバーライド
頼みの方式が環境によって呼ばれない/不安定）」と報告されたため、**遮断枠ごとの塗りつぶし小窓方式**に変更した。
フルスクリーン 1 枚の `hitTest` override に依存せず、**塗りつぶし UIView サブビューを持つ小窓の標準 UIKit
hit testing** で枠内のタッチを捕捉する。

**四角への統一（オーナー指示）**: 旧実装では吸収範囲が四角だったのに表示が別形状（塗りつぶし＋輪郭）だったため、
**吸収範囲と表示を同じ正方形**に統一した。中心 (x,y) と半径 r（=半分の辺長）から
`[x-r, x+r] × [y-r, y+r]` の正方形を作り、小窓 frame・塗りつぶしビュー・矩形 `CAShapeLayer` fill・
デバッグ枠線をすべて同一矩形にする（余白 margin なし、四隅も吸収、辺の外は貫通）。保存データと prefs キー
（`circleRadius` / `circles` / `x,y,r`）は互換のまま r を半分の辺長として使う。

- **塗りつぶし遮断窓（実際の遮断機構）**: 遮断枠 1 個につき `TouchGuardBlockWindow : UIWindow` を 1 つ
  （twin は SpringBoard 内）、windowLevel は `UIWindowLevelAlert + 12` = **2012**。ESP の ScriptCanvas は
  `UIWindowLevelAlert + 5` = 2005 なので常に ESP より上。
  - **吸収範囲＝表示＝同じ正方形**: 中心 (x, y)、半径 r（半分の辺長）から正方形 `[x-r, x+r] × [y-r, y+r]`
    を作る。frame に余白は付けない（`kTGBlockMargin` は廃止）。`tg_blocker_rect()` が自然座標の中心を
    windowMode/rotation に従ってウィンドウ座標へ変換し、`frameX/Y/W/H`（正方形の frame）とローカル中心・
    `centerX/centerY/halfSize` を計算する。複数枠はそれぞれ独立した小窓になる。
  - 各小窓の中に frame いっぱいの `TouchGuardFillView : UIView` をサブビューとして追加する。
    `userInteractionEnabled = YES`、`alpha = 1.0`、`hidden = NO`、`opaque = NO`、backgroundColor は
    ごく薄い非透明 tint（alpha 0.01）で、標準 UIKit hit testing はこの**塗りつぶしビュー**をヒットビューとして
    返す。`touchesBegan:withEvent:` は `blockedTouches` / `blockerTouches` を増やして飲み込む。
  - fill view の layer に **正方形の `CAShapeLayer`** を追加する（`UIBezierPath bezierPathWithRect:` で
    fill view の bounds ちょうどの矩形。`oval` 描画は使わない）。`fillColor` で枠内を塗りつぶす
    （通常 alpha 0.02 でほぼ不可視、`debugRings=ON` で alpha 0.24 の可視塗りつぶし + 緑 stroke 2pt）。
    `layer.masksToBounds = YES` で stroke を吸収正方形の内側にクリップし、表示の外縁＝吸収範囲の外縁にする。
  - **枠外は完全貫通**: 枠外の点はどの遮断小窓の frame にも入らないため、TouchGuard の窓は UIApplication の
    ヒットテスト対象にならず、そのまま ESP オーバーレイ → アプリ/ゲーム/SpringBoard へ配送される。
  - **正方形ヒット（twin 経路の補助）**: twin の `TouchGuardBlockWindow -hitTest:withEvent:` が呼ばれた場合は
    ローカル座標で `tg_block_local_hit()`（`[0,width] × [0,height]`、境界・四隅も吸収）を計算し、枠外なら
    `nil` を返してさらに下へ通す。枠内なら `[super hitTest:...]` を呼び、戻り値が window 自身なら `nil`
    （フェイルセーフ素通し）、それ以外（fill view）を返す。
    `TouchGuardFillView -hitTest:` は `hitTests` / `hitAbsorb` / `blockerHitTests` を増やして `self` を返す。
    **twin メソッドが呼ばれない環境でも、小窓 frame 内の塗りつぶしビューは標準 UIKit hit testing で
    そのままヒットする**。どちらの経路でも吸収範囲は同じ正方形（境界・四隅を含む）で、表示の塗りつぶし／
    枠線とも一致する。
- **フルスクリーンの `TouchGuardWindow : UIWindow`（捕捉・デバッグ用の受動窓）**: windowLevel は同じく 2012。
  `TouchGuardRootView : UIView` を 1 つ持ち、主にデバッグ枠（既存の緑 `CAShapeLayer` 輪郭）描画と
  ステータス表示、レコーディング時の capture-all に使う。
  - 遮断モード（`mode = 1`）: ウィンドウは表示するが `userInteractionEnabled = NO`（root も NO）の**受動窓**。
    タッチは受けず、仮に `hitTest` override が呼ばれても `tg_hit_test_point` は mode != 2 で即 `nil`。
    既定の UIKit hit testing でも `userInteractionEnabled = NO` のウィンドウは `nil` を返すため、枠外の
    タッチはブロッカー小窓 → ESP → アプリ/ゲームへ完全に貫通する。
  - レコーディングモード（`mode = 2`）: このウィンドウだけ `userInteractionEnabled = YES` にして
    画面全体を capture-all する（`hitTest` → root、root `touchesBegan:` 記録、さらに §2.3.1 の
    SpringBoard `UIApplication -sendEvent:` フックがタッチイベント自体を飲み込む）。この間ブロッカー小窓は
    すべて非表示。
  - **録画中バッジ（v1.1.26 UX）**: レコーディングモードでは root に非干渉の `UILabel`（`gRecordBadge`、
    `userInteractionEnabled = NO`、`layer.zPosition = 1000`）を 1 個重ね、画面上部中央に
    `● レコーディング中 残り N 秒（画面タップは記録されます）` を表示する。0.5 秒タイマー（`tg_timer_tick`）と
    ウィンドウ表示切替（`tg_window_show`）で残り秒数と表示/非表示を同期し、録画停止・フェイルセーフ・
    ウィンドウ非表示では即 `hidden = YES`。既に capture-all しているウィンドウ内の表示ラベルなので、タッチの
    捕捉/貫通・`sendEvent` フック・ブロッカーには一切影響しない（`tg_retire_window_objects` で他 proxy と同様に退役）。
  - 機能 OFF（`enabled=false`）・枠 0 個・フェイルセーフ中（`mode = 0`）: フルスクリーン窓・ブロッカー小窓を
    すべて `hidden = YES` / `userInteractionEnabled = NO` にして完全素通し。
- **更新とライフサイクル**: ブロッカー小窓・fill view・`CAShapeLayer` は
  `gBlockWindows` / `gBlockFills` / `gBlockLayers` にプール保持し、`tg_update_blockers_now()` が
  tweak queue 上で必要数だけ生成・frame/枠 path/色を更新する（`tg_window_show` と 60ms デバウンスの
  `tg_schedule_rings` → `tg_update_rings_now` から呼ぶ）。どの生成/更新で例外が出ても全ブロッカーを
  hidden にして素通し（`lastError` 記録）。SpringBoard の pid が変わったら
  `tg_retire_window_objects()` が全小窓/fill/layer の proxy を保持したまま参照を捨て、新しい
  SpringBoard で作り直す。Bridge の dead-man は `shadow_bind` で作成した全ての tweak UIWindow
  （ブロッカー小窓を含む）に `setHidden:` を登録するため、jinsb が落ちても約 4 秒で全遮断窓が消える。
- **through/pass-through の安全性**: ブロッカー小窓は `hidden = YES` 初期化、表示は mode 1 の枠がある時だけ。
  fill view がヒットしない/例外時は `TouchGuardBlockWindow -hitTest:` が `nil` を返して素通し。
  状態ロックは trylock のカウンタ更新のみで、SpringBoard のタッチ配送をブロックしない。
  ホットパスでリモート呼び出しを行うのは `TouchGuardBlockWindow -hitTest:` の `self.bounds` と
  `[super hitTest:]` のみ（override が呼ばれない場合はゼロ）。
- **キーウィンドウにしない**: `makeKeyWindow` / `makeKeyAndVisible` / `becomeFirstResponder` は呼ばない。
  キーボードやテキスト入力のフォーカスを奪わない。ブロッカー小窓も `hidden = NO` だけで表示する
  （ClipLog 等の SpringBoard 小窓と同じ方式）。
- **デバッグ枠**（`debugRings`、既定 OFF）: ブロッカー枠の `CAShapeLayer` に塗りつぶし（赤 0.24）と
  緑輪郭（線幅 2pt、`masksToBounds` で正方形内にクリップ）を描く。フルスクリーン root のデバッグ枠も
  `bezierPathWithRect:` の正方形（外周が吸収正方形に一致するよう `kTGBlockStrokeInset = 1pt` 内側に
  線幅 2pt で描く）に変更した。OFF では塗りつぶし alpha 0.02（ほぼ不可視）・輪郭なし。枠変更時は 60ms
  デバウンスで更新。描画失敗時はリングだけ無効化（塗りつぶし遮断自体は継続）。

### 2.2 座標系（向き非依存）

- 遮断枠は **デバイス自然向き（ポートレート）の pt 座標**で保存する。自然幅 = 短辺、自然高 = 長辺
  （例: iPad 810×1080 pt）。物理的な液晶位置は向きを変えてもこの座標で不変。
- タッチは `TouchGuardWindow` のウィンドウ座標で届く。ウィンドウの種類を bounds から判定する:
  - `TGWindowModeNatural`: ウィンドウ bounds が自然サイズ（例 810×1080）。SpringBoard のオーバーレイ
    ウィンドウは向きに関係なくポートレートバッファのまま（ScriptCanvas の実測キャリブレーションと同じ）なので、
    通常はこちら。ウィンドウ座標 = 自然座標（回転変換不要）。向きが変わっても座標は変わらない。
  - `TGWindowModeRotated`: ウィンドウ bounds が入れ替わっている（例 1080×810、回転する通常アプリ窓と同じ）。
    この場合は現在の回転（`0/90/180/270`）で自然座標へ変換する。回転の定義は ScriptCanvas と同じ:
    `90` = ホームボタン右 / `UIInterfaceOrientationLandscapeRight`、`270` = ホームボタン左 /
    `UIInterfaceOrientationLandscapeLeft`、`180` = 上下逆。
- 変換式（`TouchGuardCore.c`）:
  - logical → natural: `0: (lx,ly)`, `90: (W−ly, lx)`, `180: (W−lx, H−ly)`, `270: (ly, H−lx)`
  - natural → logical: `0: (x,y)`, `90: (y, W−x)`, `180: (W−x, H−y)`, `270: (H−y, x)`
- 回転検出は ScriptCanvas と同じ順（`activeInterfaceOrientation` → `UIDevice` → `FBSOrientationObserver` →
  scene → 直前値）。ウィンドウ座標が自然モードのときは回転は判定結果（デバッグ表示）にしか使われず、
  遮断位置は向きに対して完全不変。回転モードで回転不明（0/180）の場合は直前の landscape 回転（既定 90）を使う。
- `touchguard_status()` に `windowMode` / `rotation` / `naturalWidth/Height` / `windowWidth/Height` /
  `orientation{device,statusBar,scene,active,fbs,rotation,source,effective}` を出すので、実機で
  変換モードと座標系を確認できる。
- 塗りつぶし遮断小窓の frame も同じ変換を使う（`tg_blocker_rect`）。`TGWindowModeNatural` では枠の自然座標が
  そのまま SpringBoard 画面座標になる。`TGWindowModeRotated` では `tg_natural_to_logical` で論理座標へ
  変換した位置に小窓を置き、小窓ローカルの正方形ヒット/塗りつぶしも半径（半分の辺長）は自然 pt のまま一定。
  4 向きとも「同じ液晶位置の枠が同じように塗りつぶされ遮断される」ことを C コアテストで検証している。

### 2.3 レコーディングと自動検出

1. Tweaks → タッチバグ遮断 → 「レコーディング開始」（または MCP `touchguard {"action":"start"}`）。
2. `TouchGuardWindow` が capture-all モードで表示され、全タッチを吸収しつつ `touchesBegan:withEvent:` で
   `locationInView:nil`（ウィンドウ座標）を取得 → 自然座標に変換して最大 8192 点まで記録する。**さらに**
   ウィンドウ / root の `hitTest:withEvent:` でも捕捉点を記録し、レコーディング中だけ有効になる
   SpringBoard の `UIApplication -sendEvent:` 観測フック（§2.3.1）が `UITouchPhaseBegan` のタッチを
   取り込んでタッチイベント自体を飲み込む。3 経路の同一タップは `tg_record_locked` が 50ms・3pt 以内で
   1 点に重複排除する（`tg_is_duplicate_point`）。記録中はゴーストタッチが下の画面（ホーム画面・ゲーム等）に
   一切届かない。
3. `recordSeconds`（既定 45 秒、10〜120 秒）経過で自動停止。ボタン/ MCP `stop` で手動停止も可能。
   安全のため絶対上限 600 秒。
4. 停止時に `tg_cluster_points()` でクラスタリング:
   - **greedy leader クラスタリング**: 時刻順に、半径 `clusterRadius`（既定 24 pt）以内の最近傍クラスタへ
     追加（中心は逐次平均）。無ければ新規（一時クラスタ最大 1024）。
   - **マージ**: クラスタ中心間距離が `0.75 × clusterRadius` 以内なら重み付き重心で統合（境界をまたぐ点で
     分裂しないように）。
   - **再割り当て 2 回**: 全点を最近傍クラスタへ割り当て直して重心を再計算。
   - **ばらつき**: 各クラスタのメンバーの重心からの最大距離 `spread`。
   - `minCount`（既定 3 件、1〜30）未満を除外し、**件数降順**（同数なら spread 小 → x → y）で最大 16 件。
   - 候補半径（半分の辺長） = `max(circleRadius 設定, spread + 6pt)` を `[6, 160]` にクランプ。
5. 検出結果は `pref.TouchGuard.lastDetect` に保存し、専用ページの「検出結果（件数順）」に
   `候補 N: count 件 (x, y) r=..pt ばらつき ..pt / 追加済み・重複・未追加` を表示。
6. `autoAdd`（既定 ON）なら候補枠を遮断枠リストへ自動追加。既存枠の中心から
   `max(12, clusterRadius)` pt 以内の候補は重複として追加しない。`autoAdd` OFF でも「検出候補を遮断枠に追加」
   ボタン / MCP `apply_detection` で後から追加可能。

> ゴーストタッチが SpringBoard の UIKit タッチ配送に乗るかは実機確認が必要（§8-3）。壊れたデジタイザの
> 多点・誤タッチは通常の `UITouch` として SpringBoard に届く想定で、本実装は (a) ウィンドウ `hitTest`、
> (b) root の `touchesBegan`、(c) `UIApplication sendEvent:` 観測の 3 経路で capture する。
> 3 経路すべてのカウンタが 0 のままなら SpringBoard 自体にタッチが届いていないため、HID 観測経路
> （`IOHIDEventSystemClient`）の検討が必要（§7-10、未実装）。

### 2.3.1 実機報告「レコーディング中にタッチが記録されない」への原因調査と修正

> 遮断方式はこの後、実機報告「ゲーム前面で hitTests が増えない」を受けて §2.1 の**塗りつぶし小窓方式**へ
> 変更した。レコーディングの 3 経路捕捉（hitTest / touchesBegan / sendEvent フック）はそのまま維持している。

**実機ログ未取得のため直接原因の断定はできない**が、旧実装には次の弱点があり、記録が 0 件になるのに
症状が分からない状態だった。今回すべて修正・強化した。

1. **捕捉経路が `TouchGuardRootView -touchesBegan:withEvent:` の 1 本だけだった**: ウィンドウの
   `hitTest` が root を返しても、UIKit が twin の `touchesBegan` を呼ばない / 呼び出し中に
   `UITouch -locationInView:` のリモート呼び出しが失敗する経路では、タッチは吸収されるのに
   `recordedTouches` は 0 のままだった。しかも経路別カウンタが無く切り分け不能だった。
2. **失敗時に silent drop / フェイルセーフ化していた**: `touchesBegan` 内の例外は 1 回でも
   `tg_note_hit_failure` → 0.5 秒後のフェイルセーフで記録停止・ウィンドウ非表示になっていた。
   座標取得の失敗はドロップ計上と 1 回のログに留め、記録バッファの状態を維持するよう変更した。
3. **JS 版の設定ページが script の `setPref` を反映しなかった**: 記録できていても状態欄の「捕捉 N 件」や
   自動追加された枠スロット、自動停止後の「レコーディング」スイッチが再表示まで更新されず、「記録されて
   いない」ように見えた。`TweakPrefsViewController` が外部 prefs 変更を 0.35 秒デバウンスで再読込する
   ようにした（操作中コントロールがある間は保留、`PrefsUI.m`）。
4. **JS 版が記録中に再 configure していた**: `startRecordingSession()` が `lastConfiguredSig = ''` を
   代入していたため、記録開始後の status 更新通知で `touchguard.configure()` が再実行されていた
   （モードは保持されるが無駄な再適用・競合の余地）。削除し、記録中は再 configure しないことをテストで固定。

**修正内容（3 経路 capture + 診断）**:

- **hitTest 記録**: `tg_hit_test_point()` がモード 2（録画）で `tg_record_locked(wx, wy, TG_SRC_HITTEST)` を
  呼ぶ。ウィンドウがヒットテストされる限り、`touchesBegan` が呼ばれなくても座標が記録される。
- **touchesBegan 記録**: `tg_touch_window_point()` が `locationInView:nil` → 失敗時
  `preciseLocationInView:nil` の順で座標取得。両方失敗はドロップ + 初回のみログ。
- **SpringBoard `UIApplication -sendEvent:` 観測フック**: `tg_send_event_hook` を
  `MSHookMessageEx` で遅延インストール（初回レコーディング開始時のみ）。録画中は
  `UIEventTypeTouches` のイベントから `[event allTouches]` の `UITouchPhaseBegan` タッチを取得して記録し、
  タッチイベント自体を飲み込む（capture-all）。録画停止時は `class_replaceMethod` で元の IMP を
  書き戻し、通常時はフックのコストをゼロにする。SpringBoard の pid が変わったらフック状態を破棄
  （`tg_send_event_reset`）。フックのインストール/有効化/復元は検証してログと `lastError` に残す。
- **共通記録 `tg_record_locked`**: ウィンドウ座標 → 自然座標、有効値/画面範囲チェックとクランプ、最大 8192 点、
  同一タップ重複排除（50ms・3pt、コアの `tg_is_duplicate_point`）、経路別カウンタ
  （`hitRecorded` / `touchRecorded` / `sendEventRecorded`）と `touchCallbacks` / `recordedDuplicates`。
  最初の 1 点は `[touchguard] first touch recorded: source=... window=(..) natural=(..)` でログ。
- **診断の可視化**: `touchguard_status()` に上記カウンタ、`sendEventEvents`、
  `sendEventHookInstalled/Active/Confirmed`、`windowHidden`、`windowUserInteractionEnabled`、
  `rootUserInteractionEnabled` を追加。開始/停止ログとネイティブ UI・JS 状態欄に捕捉内訳を表示。
- **フェイルセーフとの両立**: 3 経路とも従来のフェイルセーフ条件（ヒットテスト/状態ロック例外）を維持し、
  録画停止・フェイルセーフ・スクリプト解放時は必ず `sendEvent` フックを無効化して元の IMP に戻す。
  状態ロックは trylock のままなので SpringBoard をブロックしない。

### 2.4 遮断枠の管理

- Tweaks → タッチバグ遮断 → 遮断枠:
  - 枠をタップ → 専用エディタで **X / Y / 半径** を 1pt 単位のスライダーで微調整、または削除。
  - 「＋ 手動追加（画面中央に枠を追加）」→ 自然座標の画面中央に `circleRadius` の枠を追加。
  - 「全消去」→ 確認後すべて削除（左スワイプでも個別削除）。
- 追加・更新・削除・全消去・検出候補追加はすべて `TouchGuard.h` の API 経由で、`pref.TouchGuard.circles` に
  JSON 保存（`[{"x":..,"y":..,"r":..}, ...]`、最大 64 個）し、即座にウィンドウ状態へ反映する。値は
  `[0, naturalW] × [0, naturalH]`、半径 `[4, max(naturalW,H)]` にクランプ。
- 枠が 0 個になるとウィンドウは隠れ、完全素通しに戻る。

### 2.5 永続化

既存の jinsb prefs 機構（`NSUserDefaults` の `pref.TouchGuard.*`、`Prefs.m` の `settings.plist` コピー）に乗る。
respring / 再起動後も保持。

| prefs キー | 既定 | 説明 |
|---|---|---|
| `enabled` | OFF | 遮断を有効（枠 ≥ 1 のときだけウィンドウ表示） |
| `debugRings` | OFF | デバッグ枠（遮断枠の輪郭）を表示 |
| `autoAdd` | ON | 検出候補を遮断枠へ自動追加（重複は除外） |
| `recordSeconds` | 45 | レコーディング時間（秒、10〜120、5 刻み） |
| `clusterRadius` | 24 | クラスタリング半径（pt、6〜80） |
| `minCount` | 3 | 最小検出件数（1〜30） |
| `circleRadius` | 24 | 候補枠の半径＝半分の辺長（pt、6〜120） |
| `circles` | `"[]"` | 遮断枠 JSON（自然座標 pt） |
| `lastDetect` | `""` | 直近の検出結果 JSON（at / points / added / clusters） |

### 2.6 安全性・安定性・フェイルセーフ

- **OFF / 枠 0 個 / 非表示時**: ウィンドウを生成しない（または隠す）＋ `gState.mode = 0` でヒットテストは
  ローカル即 nil。イベントにもリモート呼び出しにも触れない。
- **ヒットテスト / タッチハンドラの例外・異常**: `@try/@catch` で必ず nil（素通し）にフォールバックし、
  `tg_note_hit_failure()` で失敗を記録。0.5 秒タイマーまたは次の API 呼び出しで `tg_enter_failsafe()` が走り、
  `mode=0`・`recording=NO`・ウィンドウ非表示（完全素通し）にして `[touchguard] FAILSAFE: ...` をログ。
  フェイルセーフ解除は設定変更（`enabled` の切替など）または新しいレコーディング開始時のみ（同じ原因で
  ループしない）。
- **状態ロック競合**: `hitTest` は `pthread_mutex_trylock` が失敗したら素通し。タッチ配送を待たせない。
- **ウィンドウ作成失敗**: 例外を捕まえてログし、フェイルセーフ（非表示・素通し）。操作不能にしない。
- **マルチタッチ / ジェスチャ**: 枠外のタッチは window が nil を返すため、下のウィンドウ（ESP・アプリ・
  ゲーム）へ通常どおり配送される。枠内のタッチだけ root に渡り、moved/ended も root が保持して吸収する
  （枠外へドラッグしても吸収継続）。枠外から始まったタッチは下の画面が受け取り、途中で枠内に入っても
  奪わない（UIKit の標準動作）。
- **画面ロック / 回転 / アプリ切替 / ゲーム前面・背面**: ウィンドウは通常の UIWindow なのでロック・アプリ
  切替で消えず、前面のゲーム/アプリの上に残る。回転しても座標変換で同じ物理位置を遮断。ロック画面・
  コントロールセンター等のシステム UI より上かどうかは未検証（§7）。
- **SpringBoard リロード / respring**: 0.5 秒タイマーが `g_inj_sbpid` の変化を検知したら、旧 SpringBoard の
  プロキシを解放せず退避（`gRetiredProxies`）し、新しい Inject 後にプリファレンスから状態を再適用して
  ウィンドウを作り直す。tweak の dead-man（`Bridge.m` が tweak ウィンドウに `setHidden:YES` を登録）により、
  jinsb が落ちた場合も SpringBoard 側のウィンドウは自動で隠れる。
- **UI 側**: 全操作は `rl_tweak_queue()` に投げ、失敗はアラート / ステータス行に表示。枠エディタの
  スライダー値は tweak 側でクランプされる。Tweaks の外側スイッチを OFF にして再 Inject すれば tweak 自体を
  無効化できる。
- **計測**: `touchguard_status()` に `hitTests` / `hitAbsorb`（枠内で吸収）/ `hitPass`（枠外貫通）/
  `blockedTouches` / `failsafe` / `lastError` / `windowShown` / `ringBroken` を出す。

### 2.7 JS プリミティブ API（`touchguard.*`、Script.m 経由）

スクリプトの JSContext に `touchguard` オブジェクトを公開する（`jinsb/Script.m` の `script_bind_mem_overlay`）。
すべて `rl_tweak_queue()` 上で実行され、呼び出し元スクリプトの識別子を owner として記録する。

| 関数 | 内容 |
|---|---|
| `touchguard.available()` | ネイティブ TouchGuard tweak がロード済み（外側スイッチ ON + Inject）なら true |
| `touchguard.configure({enabled, debugRings, circles:[{x,y,r}]})` | ネイティブ prefs を触らずに実行時状態を設定（自然座標 pt、最大 64 枠、クランプあり）。スクリプト所有フラグを立て、以後ネイティブ prefs 変更は無視される。status 辞書を返す |
| `touchguard.start(maxSeconds)` | capture-all レコーディング開始（5〜600 秒にクランプ、既定 60）。ネイティブの 0.5 秒タイマーでも期限停止する。開始時に `hitTest` / `touchesBegan` / `sendEvent` 捕捉カウンタをリセットし、`sendEvent` フックを有効化する |
| `touchguard.stop()` | レコーディング停止（クラスタリング・保存はしない）。`{ok, wasRecording, points, dropped, duplicates, total, hitTests, hitAbsorb, blocked, hitRecorded, touchCallbacks, touchRecorded, sendEventEvents, sendEventRecorded}`（診断カウンタは自動停止後でも取得可能） |
| `touchguard.takePoints()` | 捕捉点を取り出してクリア。`{ok, count, dropped, total, points:[x0,y0,x1,y1,...]}`（自然座標 pt） |
| `touchguard.status()` | `touchguard_status()` と同じ状態辞書（`scriptOwned` / `primitiveRecording`、捕捉内訳カウンタ、ウィンドウ/root の interaction 状態、`sendEventHook*` を含む） |
| `touchguard.release()` | スクリプト所有の実行時状態を破棄し、ネイティブ prefs 状態へ戻す（通常は非表示・素通し）。スクリプト停止/スイッチ OFF 時は Script.m からも自動で呼ばれる |

ネイティブ側の実装は `TouchGuard.m` の `touchguard_primitive_*` 関数（`gScriptOwned` / `gPrimitiveRecording`）。
スクリプト所有中は `tg_apply_state()` が prefs を読まず `tg_apply_effective_state()` で現在の枠・有効状態を再適用し、
respring 後の再 Inject でも同じ枠でウィンドウを作り直す。ネイティブの「タッチバグ遮断」専用ページで保存される
`pref.TouchGuard.*` とは別状態で、併用は想定しない（JS 版を使う間はネイティブ旧ページの遮断を有効にしない）。

---

## 3. ESP との共存設計

- **別インスタンス・別レベル**: ESP は `ScriptCanvas` の 1 ウィンドウ（`ScriptCanvasWindow` / `AXUIPassiveWindow`、
  `UIWindowLevelAlert + 5`）、TouchGuard は `TouchGuardWindow`（`UIWindowLevelAlert + 12`）。TouchGuard は常に
  ESP より上でヒットテストされるが、**枠外は `nil` を返す**ので、ESP オーバーレイは何も変わらず、
  タッチは ESP を貫通して下のゲーム/アプリへ届く（ScriptCanvas の貫通実装 `_ignoresHitTest` /
  `gWinForcedHitTestNil` / `sc_disable_interaction_recursive` は未変更）。
- **コード・設定の独立**: `ScriptCanvas.m`、`KnivesESP` JS、`esp-repo`、`default_source.json`、`Script.m` の
  `overlay.*` API、MCP の `script_load` / `script_eval` / `script_status` / `script_stop` / `esp_demo` は一切
  変更していない。TouchGuard は `script_canvas_*` / `overlay_hud_*` / `esp_demo_*` を参照しない。
- **ESP 無効・未ロードでも動作**: TouchGuard は ESP スクリプトや KRW セッションに依存しない。KRW 停止中・
  KnivesESP 未有効でも単体で動く。
- **メモリ読みなし**: TouchGuard は KRW/MCP メモリ API を使わない。jinsb 本体アプリの操作、Tweaks 設定、
  MCP、respring、KRW 停止には触れない。
- **ログ**: `[touchguard]` 接頭辞のみ。ESP の `[KnivesESP]` / `[scriptcanvas]` ログとは独立。

---

## 4. 使い方（オーナー向け）

前提: 本ブランチの IPA を arm64e / arm64e.x1 保持の署名ツールでインストール（LiveContainer 不可）。
jinsb 起動 → Log タブで **Inject**。TouchGuard は既定で Inject 時に有効化される（Tweaks 一覧の
「タッチバグ遮断」スイッチは既定 ON）。

1. **Inject** 後、Tweaks タブ → **タッチバグ遮断** を開く。
2. まずデバッグ枠で位置合わせを試す場合: 「＋ 手動追加」で枠を 1 個作り、枠をタップ → スライダーで X/Y/半径を
   調整しながら「デバッグ枠を表示」を ON。緑の輪郭＋半透明の赤い塗りつぶしが目的の液晶位置に出ることを
   確認（向きを変えても同じ物理位置に出る）。**デバッグ枠は「遮断を有効」ON・遮断枠 1 個以上のときだけ表示される**
   （OFF のままでは見えない）。確認後いったん「全消去」または枠を削除してよい。
3. **レコーディング**: 「● レコーディング開始」を押すと 45 秒（設定可）で自動停止する録画が始まり、画面上部に
   `● レコーディング中 残り N 秒（画面タップは記録されます）` のバッジが出る。**録画中は全画面のタッチが記録に
   吸われるため、画面の操作は一切できない**（jinsb の UI ボタン/スイッチも押せない）。ゴーストタッチが
   発生すると「捕捉 N 件」が増えるので、そのまま自動停止を待つ。**途中で止めたい場合は MCP
   `{"name":"touchguard","arguments":{"action":"stop"}}`（または JS 版の `setPref('recording', false)`）を使う**。
4. 停止後、「検出結果（件数順）」に候補が件数付きで並び、`autoAdd` ON なら自動で遮断枠に追加される
   （既存枠と近いものは重複扱いでスキップ）。候補が未追加なら「検出候補を遮断枠に追加」を押す。
5. **有効化**: 「遮断を有効（遮断枠の内側のタッチを吸収）」を ON。状態行が「遮断中」になり、
   **枠ごとの塗りつぶし遮断窓 `TouchGuardBlockWindow` が枠数分表示される**（状態欄の要約は
   「遮断ウィンドウ: 表示中（N/N 個が作動中）」、`blockerWindowsShown == circleCount`、`blockerActive=true`、level 2012）。
   フルスクリーンの `TouchGuardWindow` はデバッグ枠用の受動窓（`windowUserInteractionEnabled=false`）になる。
   開発者向けの内訳（`TouchGuardBlockWindow` / `filled-square` / `passive=YES` / hitTest 等）は
   「開発者向け詳細を表示（診断情報）」を ON にしたときだけ表示される。
6. **調整**: 遮断枠の各枠をタップし、X / Y / 半径を微調整。不要な枠は削除、必要なら手動追加。枠が 0 個に
   なると自動で完全素通しに戻る。
7. **確認**: 枠の内側をタップしてもホーム画面/アプリ/ゲームに反応しないこと、枠の外は通常どおり操作できる
   ことを確認する（塗りつぶしビューへの標準 UIKit hit testing で吸収。ゲーム前面でも確認）。
   ESP を使う場合も KnivesESP を有効にしたまま同じ確認をする。
8. 問題があれば「遮断を有効」を OFF、または Tweaks 一覧で「タッチバグ遮断」スイッチを OFF にして再 Inject。

### ログの見方（`get_logs`）

- `[touchguard] TouchGuard tweak loaded ... windowLevel=2012 ...`
- `[touchguard] ready: mode=.. circles=.. enabled=.. recording=.. failsafe=.. windowShown=..`
- `[touchguard] window created: class=TouchGuardWindow level=2012 bounds=810x1080 ... blockerClass=TouchGuardBlockWindow fillClass=TouchGuardFillView level=2012`
- `[touchguard] window shown: class=TouchGuardWindow level=2012 passive=0|1 (filled blockers level=2012)` / `window hidden (complete pass-through)`
- `[touchguard] filled blocker setup failed -> pass-through: ...`（小窓生成/更新失敗時は全ブロッカー非表示で素通し）
- `[touchguard] recording start: seconds=45 natural=810x1080 rotation=.. windowMode=natural|rotated windowShown=1 windowBounds=.. sendEventHook=0/0`（ネイティブ版）
- `[touchguard] script capture start: seconds=45 owner=... windowShown=1 windowBounds=.. sendEventHook=1/0`（JS 版）
- `[touchguard] SpringBoard UIApplication sendEvent: observation hook installed (orig=0x.. gate=0x..)`
- `[touchguard] sendEvent observation enabled for recording (events are swallowed until stop)`
- `[touchguard] first touch recorded: source=hitTest|touchesBegan|sendEvent window=(x,y) natural=(x,y)`
- `[touchguard] detect #1 count=.. x=.. y=.. r=.. spread=.. added=1`
- `[touchguard] recording stop: points=.. dropped=.. duplicates=.. clusters=.. added=.. totalCircles=.. autoAdd=.. hitTests=.. hitAbsorb=.. blocked=.. hitRec=.. touchCb=.. touchRec=.. sendEvents=.. sendRec=..`
- `[touchguard] script capture stop: points=.. dropped=.. duplicates=.. hitTests=.. hitAbsorb=.. blocked=.. hitRec=.. touchCb=.. touchRec=.. sendEvents=.. sendRec=..`
- `[touchguard] sendEvent observation disabled (original IMP restored)`
- `[touchguard] FAILSAFE: ... -> blocking window disabled (pass-through)`

**レコーディングで 0 件になる場合の切り分け（`touchguard_status()` / `touchguard {"action":"status"}`）**:

| 状態欄・status の値 | 意味 / 対処 |
|---|---|
| `recordedTouches` が 0、`hitTests` も 0、`sendEventEvents` も 0 | SpringBoard にタッチイベントが届いていない。外側スイッチ ON + Inject を確認。それでも 0 なら HID 観測が必要（§7-10） |
| `recordedTouches` > 0、`hitRecorded` > 0 | `hitTest` 経路で記録できている（正常） |
| `touchCallbacks` > 0、`touchRecorded` > 0 | `touchesBegan` 経路で記録できている（正常） |
| `sendEventEvents` > 0、`sendEventRecorded` > 0 | `sendEvent` 観測フックで記録できている（録画中はイベントを入口で飲み込むため `hitTests` は増えないのが正常） |
| `sendEventEvents` > 0、`sendEventRecorded` = 0、`recordedDropped` > 0 | イベントは届いたが座標取得/検証に失敗。`[touchguard] touch coordinate unavailable` ログ、`lastError`、`windowHidden` / `rootUserInteractionEnabled` を確認 |
| `sendEventHookInstalled=false` / `sendEventHookConfirmed=false`、`lastError` に sendEvent エラー | フック設置・切替に失敗（`[HOOK]` / `[TWEAK]` ログ確認）。ただし `hitTest` / `touchesBegan` の捕捉は残る |
| `windowHidden=true`（録画中なのに）または `windowUserInteractionEnabled=false` | ウィンドウ状態が不正。`failsafe` / `lastError` / 再 Inject を確認 |
| ネイティブ版は上の内訳が 0.5 秒ごとに状態欄へ出る。JS 版は状態欄の「捕捉内訳」行が表示中も 0.35 秒以内に更新される（`PrefsUI` の外部変更リロード）。停止後は `[TouchGuardJS] capture stats: ...` ログも出る |

**遮断が効かない場合の切り分け（`touchguard_status()` / 状態欄「塗りつぶし遮断」行）**:

| 状態欄・status の値 | 意味 / 対処 |
|---|---|
| `mode="blocking"`, `blockerWindowsShown == circleCount`, `blockerActive=true`, `failsafe=false` | 塗りつぶし遮断窓が枠数分表示されている。枠内タップが下のゲーム/ESP に届かなければ正常。`windowUserInteractionEnabled=false` / `windowPassive=true` はフルスクリーン窓が受動（デバッグ用）である意味で正常 |
| `blockerWindowsShown < circleCount` または `blockerActive=false` | 小窓が未作成/非表示。`blockerWindows`（プール数）、`lastError`、`failsafe`、`windowHidden`、`[touchguard] filled blocker setup failed` ログを確認 |
| `blockerHitTests` / `blockerTouches` が 0 のままでも枠内が吸収される | 正常: twin の `hitTest`/`touchesBegan` が呼ばれなくても、標準 UIKit hit testing が塗りつぶしビュー（`TouchGuardFillView`）を直接ヒットして吸収している。カウンタは補助経路が動いた回数にすぎない |
| 枠内タップがゲームに届いてしまう | `blockerWindowsShown` / `blockerActive` が true なら、SpringBoard の小窓へのタッチ配送自体がゲーム前面で行われていない可能性。status と `get_logs` を報告（HID 観測経路が必要か判断、§7-10） |
| 枠の外（旧・外接正方形の四隅だった位置を含む）も吸収される | 表示＝吸収範囲の正方形なので、旧・外接正方形の四隅も枠内として吸収される（正常）。正方形の辺の外側は貫通する |

> 注意: レコーディング中は capture-all のため画面タッチは jinsb の UI にも届かない。録画中の手動停止は
> 待つ（`recordSeconds` で自動停止）、MCP `touchguard {"action":"stop"}`、または JS 版なら
> `script_eval` で `setPref('recording', false)` を使う（設定ページのボタン/スイッチは押せない）。

---

## 5. 設定画面の構成

- **操作（v1.1.26 UX）**: 遮断を有効 / ● レコーディング開始（レコーディング中は ■ 停止。ただし録画中は
  画面タッチが吸われるため、実際の途中停止は自動停止待ち・MCP `touchguard stop`・JS から）/
  状態（自然な日本語の要約: 状態、遮断枠数とデバッグ枠 ON/OFF、遮断ウィンドウ表示と作動数、座標と回転、
  検出/吸収/通過/遮断の回数、録画中は残り秒と捕捉数、エラー）/
  デバッグ枠を表示（半透明の赤い塗り＋緑の枠。遮断を有効 ON・枠 1 個以上で表示）/
  開発者向け詳細を表示（既定 OFF。`遮断方式: 四角の塗りつぶし（filled-square）`、`捕捉内訳: hitTest ...`、
  `TouchGuardBlockWindow`、`passive=YES` 等の診断情報を展開）。
- **検出結果（件数順）**: 候補ごとの件数・中心・半径・ばらつき・追加状態 + 「検出候補を遮断枠に追加」。
- **遮断枠**: 枠一覧（自然座標 x,y,r）、＋ 手動追加、全消去、左スワイプ削除。枠タップでエディタ
  （X / Y / 半径スライダー、座標系説明、削除）。
- **検出設定**: 検出候補を自動追加、レコーディング時間、クラスタリング半径、最小検出件数、候補枠の半径。
- 右上「初期化」で `prefs_reset("TouchGuard")`（全設定・枠・検出結果を初期値へ）。

### 5.1 Sources JS 版「タッチバグ遮断 (JS)」の設定画面

`source/tweaks/TouchGuard/package.json` の prefs スキーマが Tweaks の設定ページとして表示される
（`pref.com.shafuneko.touchguard.*` に保存、respring / 再起動後も保持）。ネイティブ版のような専用の枠エディタ
画面はスクリプトから作れないため、**6 個の遮断枠スロット**で管理する。

- 概要/操作/ESP 共存の NOTE
- **遮断を有効（枠内のタッチを吸収）**（switch, 既定 OFF）
- **レコーディング（ONで開始 / 設定秒数で自動停止・解析）**（switch, 既定 OFF）— ON で capture 開始、
  `recordSeconds` 経過で自動停止・クラスタリング・自動候補追加（途中停止は MCP `touchguard stop` または JS）。
  録画中は画面タップがすべて記録に吸われて画面操作はできず、画面上部に残り秒数のバッジが出る。自動停止時は
  スクリプトが `recording` を OFF に戻す（設定ページは外部 prefs 変更を自動再読込するため、表示中でもスイッチが OFF に戻る）
- **デバッグ枠を表示（遮断枠を赤い塗り＋緑の枠で表示・既定OFF）**（switch, 既定 OFF）— OFF でも塗りつぶし
  ビューはヒット対象として存在する（塗りつぶし alpha 0.02 でほぼ不可視、ON で alpha 0.24 ＋ 緑輪郭）
- **検出候補を自動追加**（switch, 既定 ON）— 検出候補を空きスロットへ件数順に追加（既存枠と
  `max(12, clusterRadius)` pt 以内は重複スキップ）
- **検出候補を枠に追加（実行）**（switch）— `autoAdd` OFF のとき直近検出を空きスロットへ追加して自動で OFF に戻る
- **全遮断枠を消去（実行）**（switch）— 全スロットを OFF にして自動で OFF に戻る
- `recordSeconds`（10〜120 秒、既定 45）/ `clusterRadius`（6〜80 pt、既定 24）/ `minCount`（1〜30、既定 3）/
  `circleRadius`（6〜120 pt、既定 24）のスライダー
- **状態・検出結果（自動表示）**（text）— 自然な日本語の要約（状態、枠数、デバッグ枠、遮断方式:
  四角の塗りつぶし（`filled-square`）・遮断ウィンドウ M/N 個が作動中（TouchGuardBlockWindow, レベル 2012）、
  遮断実績、捕捉用ウィンドウ passive、捕捉内訳（hitTest/touchesBegan/sendEvent/記録/バッファ/ドロップ/重複/
  フック）、レコーディング残り秒/捕捉数と画面操作不可・停止方法の注記、検出結果の件数順サマリー、座標系、
  スクリプト/ネイティブのエラー）をスクリプトが書き込む。**v1.1.26 の PrefsUI は 48 文字超または改行を含む
  text pref を読み取り専用の複数行ラベルで表示する**ため、この欄は編集欄ではなく読みやすい状態表示になる
  （表示中の更新は 0.35 秒以内、操作中コントロールがある間は保留）。ログ `[TouchGuardJS] detect #N count=...` にも出る
- **枠1〜枠6**: 各スロットに「使用」switch、X（0〜1600 pt）、Y（0〜1600 pt）、半径（4〜160 pt）スライダー。
  自動検出は空きスロットへ X/Y/半径を設定して「使用」を ON にする。手動追加は空きスロットを ON にして
  スライダーで位置・半径を設定。削除は「使用」OFF。座標は自然向き（ポートレート）pt。

ログ接頭辞は `[TouchGuardJS]`（例: `recording start: seconds=45`、`capture window: mode=recording shown=1 ... sendEventHook=1/0`、
`detect #1 count=8 x=... y=... r=... added=1`、`recording stop: points=12 clusters=2 added=2`、
`capture stats: dropped=0 duplicates=0 hitTests=.. hitRec=.. touchCb=.. touchRec=.. sendEvents=.. sendRec=..`、
`configure failed: ...`）。開始失敗時は `recording start failed: ...` を出し、`recording` を OFF に戻す。

---

## 6. MCP ツール `touchguard`

既存ツールはそのまま。`touchguard` は Inject 済みかつ TouchGuard tweak 有効時に `rl_tweak_queue()` 上で実行される。

```jsonc
// 状態
{"name":"touchguard","arguments":{"action":"status"}}
// レコーディング
{"action":"start"}                          // 開始（recordSeconds 後に自動停止。録画中は画面タップを吸収し、上部に残り秒数バッジ）
{"action":"stop"}                           // 途中停止 / 停止 + クラスタリング + 検出保存 + autoAdd
// 設定
{"action":"set_enabled","enabled":true}
{"action":"set_debug","enabled":true}
{"action":"set_pref","key":"recordSeconds","value":60}
// 枠（自然座標 pt）
{"action":"add_circle","x":405,"y":880,"r":24}
{"action":"update_circle","index":0,"x":410,"y":885,"r":28}
{"action":"remove_circle","index":0}
{"action":"clear_circles"}
{"action":"apply_detection"}
{"action":"refresh"}
```

`jinsb_status` の `touchguard` にも同内容が入る。`list_tweaks` には compiled tweak `TouchGuard` が出る。
MCP の `script_load` / `script_eval` / `script_status` / `script_stop` / `esp_demo` は変更なしでそのまま使える。

---

## 7. 既知の制限・未検証点（実機確認が必要）

端末なしでは以下を検証できていない。設計上の前提と確認方法を記す。

1. **SpringBoard オーバーレイウィンドウの座標系**: ScriptCanvas の実測（402×874 ポートレートバッファ固定、
   raw screenshot と 1:1）から、TouchGuard のウィンドウも自然ポートレート座標（`windowMode=natural`）に
   なると想定している。万一 bounds が回転する端末/OS では `windowMode=rotated` になり回転変換する。
   実機では `touchguard_status().windowMode` / `bounds` / デバッグ枠の位置で確認する。
2. **塗りつぶし遮断小窓と標準 UIKit hit testing（今回の方式変更）**: 実機で「フルスクリーン透過ウィンドウの
   hitTest オーバーライド頼みだとゲーム前面で `hitTests` が増えず吸収が不安定」と報告されたため、遮断を
   枠ごとの `TouchGuardBlockWindow`（`TouchGuardFillView` サブビュー＋正方形 `CAShapeLayer` fill）に変更した。
枠内は小窓の frame 自体が吸収正方形なので、**twin の `hitTest` / `touchesBegan` が呼ばれない環境でも
   標準 UIKit hit testing が塗りつぶしビューをヒットして吸収する**（`blockerWindowsShown == circleCount`、
   `blockerActive=true` を状態欄で確認）。枠外はどの小窓の frame にも入らないため貫通する。
- **表示＝吸収範囲の正方形**: 枠の中心 (x,y) と半径 r（半分の辺長）から `[x-r,x+r] × [y-r,y+r]` の
  正方形を吸収範囲とし、小窓 frame・`TouchGuardFillView` frame・`CAShapeLayer` の矩形パス・フルスクリーン
  デバッグ枠（rect パス）をすべて同じ正方形に統一した。余白（旧 margin）はなく、四隅も枠内として吸収され、
  辺のすぐ外は貫通する。`tg_blocker_rect` / `tg_block_local_hit` / `tg_circle_contains`（互換名、正方形判定）を
  ホストテストで検証済み。実機では正方形の塗りつぶし＋輪郭と吸収範囲が一致すること、枠内/境界/枠外のタップ、
  `blockerHitTests` / `blockerTouches` カウンタ、`[touchguard] window shown ... passive=1` ログを確認する。
   - もし塗りつぶし小窓を表示してもゲーム前面の枠内タップがゲームに届く場合（`blockerWindowsShown == circleCount`
     かつ `blockerActive=true` なのに吸収されない）、SpringBoard の小窓にタッチ自体が配送されていない
     可能性がある。その場合は status とログを報告（HID 観測経路 §7-10 の検討が必要）。
   - デバッグ枠（`debugRings=ON`）では塗りつぶし alpha 0.24 ＋ 緑輪郭で見える。OFF では塗りつぶし alpha 0.02
     （ほぼ不可視）だがヒット対象としては存在する。どうしても通常時に視認される場合は値を下げられる。
3. **ゴーストタッチが SpringBoard のタッチ配送に乗るか**: レコーディング中の「捕捉 N 件」が実際の
   ゴーストタップ数と合うか確認。今回 `UIApplication -sendEvent:` 観測フックを実装したため、録画中は
   - (a) ウィンドウ `hitTest` が呼ばれれば `hitRecorded`、
   - (b) `TouchGuardRootView -touchesBegan:` が呼ばれれば `touchRecorded`、
   - (c) SpringBoard の `UIApplication -sendEvent:` が呼ばれれば `sendEventRecorded`
   のいずれか（複数）で捕捉される。録画中は (c) がタッチイベントを入口で飲み込むため、通常は
   `sendEventRecorded` が増え、`hitRecorded` / `touchRecorded` は 0 のままになる（異常ではない）。
   3 つすべて 0（`sendEventEvents=0` かつ `hitTests=0`）なら SpringBoard 自体にタッチが届いていないため、
   - SpringBoard で `IOHIDEventSystemClient` を開き digitizer イベントを観測する（要エンタイトルメント/
     サンドボックス・OS バージョン依存、未実装）。
   - `_handleEvent:` / BackBoard の HID 配送経路の観測（未実装・要調査）。
   が必要になる。まず状態欄の「捕捉内訳」と `get_logs` の開始/停止ログでどの経路が動いたかを確認する。
   録画中は `UIApplication -sendEvent:` フックが `UIEventTypeTouches` のイベントを飲み込むため、
   下のアプリ/ゲームにはタッチが届かない（capture-all の要件どおり）。停止・フェイルセーフ・解放時は
   元の IMP に戻ることをログ `sendEvent observation disabled (original IMP restored)` と
   `sendEventHookActive=false` で確認する。
4. **ウィンドウレベルの十分性**: Alert + 12 (2012) は通常アプリ・ゲーム・ESP オーバーレイ (2005) より上だが、
   ロック画面・パスコード・Siri・コントロールセンター・システムアラート等の一部はこれより上または別レイヤー
   の可能性がある。ロック画面で枠内タッチが吸収されるかは未確認（枠外は素通しなので操作不能にはならない）。
5. **向き変換の実機検証**: 実機で 4 方向（ポートレート / 左右ランドスケープ / 逆ポートレート）に回転して
   同じ液晶位置が遮断されるか、デバッグ枠と実タッチで確認（ホストテストでは 4 向き不変を検証済み）。
6. **ゲーム前面 / 背面、マルチタッチ、ジェスチャ、アプリ切替、ロック/解除、SpringBoard リロード**:
   クラッシュ・フリーズ・全タッチ無効化がないことをチェックリストで確認。
7. **レコーディング中の負荷**: ゴーストタッチが非常に高頻度（例 数十 Hz）の場合、twin の `touchesBegan:` /
   `hitTest` → アプリの記録処理、および録画中の `UIApplication sendEvent:` フック →
   `[event allTouches]` / `UITouch phase` / `locationInView:` のリモート呼び出しが発生する。フックは
   録画中だけゲートを有効にし、停止時は元の IMP に戻すため普段の操作にはコストをかけない。記録バッファは
   8192 点で上限、超過は `recordedDropped` に計上。同一タップの 3 経路重複は 50ms/3pt で 1 点にまとめる
   （`recordedDuplicates`）。通常のタップ頻度では問題ない想定だが実機で確認。
8. **UI の実機表示**: 専用ページのレイアウト・日本語表示・スライダー操作はホストテストで文字列/配線のみ検証。
   実機で目視確認が必要。
9. **jinsb が落ちた場合のフォールバック**: dead-man が 4 秒程度で tweak の全 UIWindow（フルスクリーン窓と
   各 `TouchGuardBlockWindow`）を `hidden=YES` にする。それまでの間は塗りつぶし小窓が残る可能性があるため、
   jinsb を強制終了する前に遮断を OFF にするのが安全。
10. **HID / IOHIDEvent 観測経路**: 上記 3 のとおり未実装。SpringBoard の UIKit 配送（`hitTest` /
    `touchesBegan` / `UIApplication sendEvent:`）で取れないと判明した場合に追加実装する。その場合も
    `sendEventEvents=0`・`hitTests=0` という状態欄の値が切り分けの根拠になる。
11. **`UIApplication sendEvent:` フックの実機検証**: `MSHookMessageEx` の E_HOOK 経路は既存の Logos 互換
    フック（MilkyWay 等）と同じ機構だが、`UIApplication -sendEvent:` を録画中だけフックして
    `UIEventTypeTouches` を飲み込む動作（および停止時の `class_replaceMethod` による元 IMP 復元）は
    実機未検証。録画後に「枠外タップが通常どおりアプリ/ゲームに届く」「ゲームのタッチ操作が従来どおり」
    「`sendEventHookActive=false` に戻る」ことを必ず確認する。万一 `sendEvent` フックが原因で問題が出た
    場合は、外側スイッチ OFF → 再 Inject で無効化できる（フックは再 Inject で消える）。
12. **`PrefsUI` の外部変更リロード**: 設定ページ表示中に script が `setPref` を呼ぶと最大 0.35 秒で
    テーブルを再読込する。スライダー操作中・スイッチ押下中・テキスト編集中は保留する設計だが、実機で
    スライダー操作が途切れないこと、他 tweak の設定ページで副作用がないことを確認する。
13. **録画中は設定ページのボタン/スイッチを押せない**: capture-all のため意図どおり画面タッチは
    jinsb UI にも届かない。手動停止は待つ / MCP `touchguard stop` / JS 版は `script_eval` の
    `setPref('recording', false)` を使う（§4 の注意）。
14. **複数枠の小窓数と負荷**: 遮断枠 1 個につき UIWindow 1 枚（`TouchGuardBlockWindow`）＋ UIView 1 個＋
    CAShapeLayer 1 個。最大 64 枠で最大 64 枚の小窓になるが、通常のゴーストタッチ用途は数個。枠の増減時は
    プールを再利用し、不要な小窓は hidden にする。実機で枠を複数置いたときの描画・タッチ・メモリを確認する。
15. **回転時の小窓 frame 更新**: `tg_refresh_geometry` の変化を 0.5 秒タイマーが検出し、60ms デバウンスで
    小窓 frame を再計算する（自然モードでは通常変化なし、回転モードで更新）。実機で 4 向きの回転直後に
    小窓が追従するか、デバッグ塗りつぶし位置で確認する。

---

## 8. オーナー実機チェックリスト

端末で以下を確認する（自分では端末 MCP を触っていない）。

### 準備
- [ ] IPA（§9）を arm64e + arm64e.x1 保持の署名ツールでインストール（LiveContainer 不可、メモリ制限バイパス OFF）。
- [ ] jinsb 起動 → Log タブで **Inject**。ログに `[touchguard] TouchGuard tweak loaded ... windowLevel=2012 ...` と
      `[touchguard] ready: mode=0 circles=0 enabled=0 recording=0 failsafe=0 windowShown=0` が出る。
- [ ] Tweaks タブに **タッチバグ遮断** が表示され、タップで専用ページが開く。状態行が「未 Inject」でないこと。

### 基本（遮断しないことの確認）
- [ ] 枠 0 個・OFF のまま、ホーム画面/アプリ/ゲームのタップがすべて通常どおり効く（ウィンドウ非表示・完全素通し）。
- [ ] MCP `touchguard {"action":"status"}` で `enabled=false`, `circleCount=0`, `windowShown=false`, `failsafe=false`。

### 座標・デバッグ枠・向き
- [ ] 「＋ 手動追加」→ 枠が 1 個追加される。枠を開いて X/Y/半径スライダーが動き、値が保存される。
- [ ] 「デバッグ枠を表示」ON + 「遮断を有効」ON → 緑の輪郭＋半透明の赤い塗りつぶしが枠の位置に表示される
      （`windowShown=true`, `windowMode=natural`, `rotation=...`, level 2012, `blockerWindowsShown=N`,
      `blockerActive=true`）。
- [ ] 端末をポートレート/左ランドスケープ/右ランドスケープ/逆ポートレートに回転しても、輪郭が同じ液晶の
      物理位置に出る（`rotation` が変わり `windowMode` が natural のまま、または rotated 変換が正しい）。
- [ ] 枠の内側をタップしてもホーム画面/アプリ/ゲームに反応せず、枠の外をタップすると通常どおり反応する。
      塗りつぶし遮断小窓の標準 UIKit hit testing で吸収されるため、`hitTests` が増えない場合でも
      `blockerWindowsShown == circleCount` / `blockerActive=true` で枠内が吸収されていれば正常
      （`blockerHitTests` / `blockerTouches` は補助カウンタ）。
- [ ] 枠の縁のすぐ外（境界の外）をタップすると通る。枠を大きな半径にしても、その外は通る。

### レコーディング→検出→調整
- [ ] 遮断を有効にした直後、状態欄「塗りつぶし遮断: filled-square ・ 遮断窓 N/N 表示
      （TouchGuardBlockWindow level 2012）・ 捕捉/デバッグ窓 passive=YES」を確認する
      （`blockerWindowsShown == circleCount`, `blockerActive=true`, `windowUserInteractionEnabled=false`）。
- [ ] **ゲーム前面で**枠の内側をタップしてもゲーム/ESP に反応せず、枠の外は通常どおりゲーム操作できる。
      複数枠・向きを変えて同じ物理位置が遮断されることも確認する。デバッグ枠 ON で半透明の赤い塗りつぶし＋
      緑輪郭がゲーム前面に見え、OFF ではほぼ見えない（が遮断は効く）。
      `blockerHitTests` / `blockerTouches` が 0 でも枠内が吸収されていれば標準 hit testing フォールバックで
      正常（§4 の切り分け表）。枠内タップがゲームに届く場合は status とログを報告する。
- [ ] ゴーストタッチが頻発する状態で「レコーディング開始」（例 45 秒）。画面に触らず待つ。カウントダウンと
      「捕捉 N 件」が増える（`recordedTouches` > 0、`mode="recording"`）。状態欄の「捕捉内訳」で
      `hitTest` / `touchesBegan` / `sendEvent` のどの経路が捕捉したか（通常は `sendEvent` が増え、
      `sendEventEvents` > 0）と `フック ON` を確認する。レコーディング中はゴーストタッチが
      下の画面に誤動作を起こさない。**レコーディング中は画面タッチが capture-all で飲み込まれるため、
      設定ページの「停止」ボタン/スイッチは押せない**（待って自動停止するか MCP `touchguard stop` を使う）。
- [ ] 自動停止（または手動停止）後、`[touchguard] detect #1 count=...` ログと「検出結果（件数順）」に候補が
      件数順で出る。件数が実際の発生回数と概ね合う（取れない場合は §4 の切り分け表と §7-3 を確認）。
      `[touchguard] recording stop: ... hitTests=.. hitRec=.. touchCb=.. touchRec=.. sendEvents=.. sendRec=..`
      と `first touch recorded: source=...` をログで確認する。
- [ ] 停止後に `touchguard {"action":"status"}` で `sendEventHookActive=false`（フックが元 IMP に戻った）、
      `sendEventHookConfirmed=true`、`failsafe=false`、`lastError=""` を確認する。録画停止後に枠外タップが
      通常どおりアプリ/ゲームに届き、ゲーム操作が従来どおりであることも確認する。
- [ ] `autoAdd` ON なら候補枠が遮断枠に自動作成される。`autoAdd` OFF では「検出候補を遮断枠に追加」で追加できる。
- [ ] 枠のエディタで位置・半径を微調整 → デバッグ枠が追従し、遮断位置も追従する。
- [ ] 枠の削除・左スワイプ削除・全消去・手動追加が動く。全消去でウィンドウが消え素通しに戻る。
- [ ] レコーディング中は塗りつぶし遮断窓が隠れ（`blockerWindowsShown=0`）、停止後に元の枠数へ戻る。
- [ ] レコーディングを再度行ったとき、既存枠に近い候補が重複追加されない（`exists=true` 表示）。

### 永続化・再起動
- [ ] 遮断有効・枠・デバッグ枠・検出設定を設定後、jinsb の respring（または端末再起動）→ jinsb 再起動 →
      Inject → Tweaks を開くと同じ設定・枠・検出結果が残っている。遮断も再開される。
- [ ] respring 後に `[touchguard] SpringBoard changed (pid ... -> ...): dropping stale window references` が出ても
      クラッシュせず、新しいウィンドウが表示される。
- [ ] 「初期化」で設定・枠・検出結果が初期値に戻る。

### ESP 共存（重要）
- [ ] KnivesESP スクリプトを有効化（`script_load` または Tweaks の Knives Out ESP ON）し、Start KRW →
      ゲーム起動 → ESP 描画が出ることを確認（TouchGuard の遮断を ON にしたまま）。
- [ ] ESP 描画中も、遮断枠の外では ESP の表示・ゲーム操作・タッチ貫通が従来どおり（`overlay.status().window`
      の貫通検証が従来のまま）。
- [ ] 遮断枠の内側のタップは ESP にもゲームにも届かない。枠外はゲームに届く。
- [ ] ESP Canvas 有効のまま塗りつぶし遮断を ON にしても、ESP の表示位置・操作・MCP が壊れない
      （遮断小窓は Alert+12、ESP は Alert+5。枠外タップは従来どおり ESP/ゲームへ貫通）。
- [ ] MCP `script_status` / `script_eval`（例 `espSetConfig({...})`）/ `script_load` が TouchGuard 有効化中も
      正常に動く。`esp_demo` も従来どおり動く。
- [ ] KnivesESP を無効化 / 未ロードでも TouchGuard は単体で遮断できる。
- [ ] TouchGuard の有効/無効切替が ESP の表示・設定に影響しない（`espStatus()` の値が変わらない）。

### 安全性・安定性
- [ ] 遮断有効のまま、画面ロック/解除、ロック画面でのタップ、アプリ切替、ゲーム前面/背面、マルチタッチ
      （2 本指ピンチ/回転）、スワイプ、長押し、キーボード入力（テキストフィールドのフォーカス）を確認し、
      クラッシュ・フリーズ・全タッチ無効化がない。
- [ ] 遮断有効中に jinsb を強制終了 → 4 秒ほどでウィンドウが消え（`setHidden:` dead-man）、全タッチが
      通常に戻る。または事前に遮断を OFF にしてから終了する。
- [ ] 万一全タッチが効かなくなった場合の復旧手順: jinsb を前面に出して（再起動でも可）遮断を OFF /
      Tweaks の「タッチバグ遮断」スイッチを OFF → Inject、または端末を respring（jinsb の respring ボタン）。
- [ ] `touchguard status` で `failsafe=false`、`lastError=""`、`ringBroken=false` のままである。

### 不具合報告に含めるもの
`touchguard {"action":"status"}` の結果、`jinsb_status` の `touchguard` / `bridge`、`get_logs {"tail":200}` の
`[touchguard]` / `[TouchGuardJS]` / `[TWEAK]` / `[HOOK]` 行、再現手順（向き、前面アプリ、枠の座標と半径）。
レコーディング不具合では特に `recordedTouches` / `recordBuffered` / `recordedDropped` / `recordedDuplicates` /
`hitTests` / `hitRecorded` / `touchCallbacks` / `touchRecorded` / `sendEventEvents` / `sendEventRecorded` /
`sendEventHookInstalled` / `sendEventHookActive` / `sendEventHookConfirmed` / `windowHidden` /
`windowUserInteractionEnabled` / `rootUserInteractionEnabled` / `lastError` を含める。

### Sources JS 版「タッチバグ遮断 (JS)」の確認（§0 の取り込み後）

- [ ] Sources タブに `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo` を追加し、
      **タッチバグ遮断 (JS)** が一覧に出る（出ない場合は §0 の CDN キャッシュ注意）。インストール後、
      Tweaks タブの「タッチバグ遮断 (JS)」スイッチを ON にできる。
- [ ] 設定ページに NOTE・スイッチ・スライダー・状態欄・枠1〜枠6 スロットが表示される。
      `get_logs` に `[TouchGuardJS] loaded (native=ready, slots=6)` が出る。
- [ ] 「遮断を有効」ON で状態欄の「塗りつぶし遮断」行が `filled-square ・ 遮断窓 N/N 表示
      （TouchGuardBlockWindow level 2012）・ … 捕捉窓 passive=YES` になり、ゲーム前面で枠内が吸収・
      枠外が貫通する（§4 の切り分け表も参照）。
- [ ] ネイティブ「タッチバグ遮断」専用ページの「遮断を有効」は OFF のまま（併用しない）。
      デバッグ枠 ON / 枠を 1 つ手動 ON（X/Y/半径スライダー）→「遮断を有効」ON で輪郭が出て、
      枠内だけ吸収・枠外は貫通する（ネイティブプリミティブが JS 設定で動く）。
- [ ] 「レコーディング」ON → 45 秒（または OFF）で捕捉 → 停止後に `[TouchGuardJS] detect #1 count=...` が出て、
      自動追加 ON なら枠スロットに候補が入り、状態欄に件数順サマリーが出る。autoAdd OFF では
      「検出候補を枠に追加（実行）」で空きスロットへ追加できる。
- [ ] JS 版でもレコーディング中に状態欄が自動更新され（0.35 秒リロード）、「状態: レコーディング中」・
      「捕捉 N 件」・「捕捉内訳: 記録 .. / 入力 hitTest=.. touchesBegan=.. sendEvent=.. / sendEvents=.. hook=ON」
      が増える。録画中は画面タッチが飲み込まれるため「レコーディング」スイッチは押せない（自動停止、
      または MCP `script_eval` で `setPref('recording', false)`）。停止後はスイッチが自動で OFF に戻り、
      候補枠スロットの「使用」スイッチと X/Y/半径が表示中でも更新される。
      `[TouchGuardJS] capture stats: ...` と `[touchguard] script capture stop: ...` の内訳も確認する。
- [ ] JS 版の録画開始が失敗した場合（ネイティブ未ロード等）、状態欄に「スクリプトエラー / ネイティブエラー」が
      出て「レコーディング」スイッチが OFF に戻る（通知で自動再読込）。
- [ ] スロットの X/Y/半径変更・使用 OFF（削除）・全消去（実行）が遮断に反映される。
      「遮断を有効」ON のまま端末を回転しても同じ物理位置を遮断する。
- [ ] Tweaks の JS スイッチを OFF → ネイティブプリミティブが解放され、遮断ウィンドウが消えて素通しに戻る
      （ログ `[TouchGuardJS] switched off (native primitive released)` / `[touchguard] script primitive released by ...`）。
      ON に戻すとスロット内容から再適用される。MCP `script_stop` / `script_load` でも解放・再適用される。
- [ ] respring → 再 Inject でも JS 版の設定・枠が復元され、遮断が再開される（`[TouchGuardJS]` /
      `[touchguard]` ログ）。jinsb 再起動後は Sources のインストール済みパッケージと prefs から復元される。
- [ ] ESP Canvas 有効のまま JS 版を ON にしても ESP の描画・設定・MCP `script_load`/`script_eval` が壊れない。
- [ ] ESP Canvas 有効のままレコーディングを実行し、同じように捕捉件数が増え、停止後に候補が出る。
      録画中は ESP オーバーレイ（Alert + 5）表示は維持されるが、タッチは capture-all のため
      下のゲーム/ESP には届かない。停止後は ESP とゲーム操作が従来どおり（`overlay.status()` の
      貫通検証も従来のまま）であることを確認する。

---

## 9. ビルド / CI / IPA

- ブランチ: `shafuneko/touchguard`
- `esp` 合流状況:
  - 初回 native TouchGuard 本体（`5bfcec4`、CI 53143216641）→ fixes18 Canvas（`7341139`）→ 最小 JS
    プリミティブ API + Sources JS パッケージ（`7fe1350`、CI 53144522469）は従来どおり `esp` に合流済み。
  - cormorant の fixes19（`5d5881f`）+ ScriptCanvas assembly 同期（`094eeb9`）の上に、今回の
    レコーディング修正を rebase して `esp` に fast-forward push:
    - `3a53d4b`: 3 経路 capture（hitTest / touchesBegan / SpringBoard `UIApplication -sendEvent:` 観測）、
      重複排除、診断カウンタ、JS パッケージ 1.0.1、`PrefsUI` ライブ更新、esp-repo 1.0.1
    - `d04b955`: 本文書の途中版（`[skip ci]` 対象）
    - `da2d94e`: `sendEvent` フック設置時にメソッド IMP が実際に置き換わったことを検証してから有効化
  - cormorant の fixes19 latency/prediction（`f68b46d` + docs `843df79` / `7a1a517`）の上に、実機報告
    「ゲーム前面で hitTests が増えない」を受けた**塗りつぶし遮断方式への変更**を rebase して `esp` に
    fast-forward push:
    - `a95253c`: 遮断を枠ごとの `TouchGuardBlockWindow` + `TouchGuardFillView` + 正方形 `CAShapeLayer` fill に
      変更、フルスクリーン `TouchGuardWindow` は受動窓（レコーディング時のみ interactive）、
      C コア `tg_blocker_rect` / `tg_block_local_hit`、JS 1.0.2、テスト/ドキュメント初期版
    - `7e722a5`: `_tg_hit_any` を app バイナリに残す（`used`）＋生成 assembly の静的検査を遮断シンボルに更新
    - `6ce6a0f`: `TG_USED` の MSVC ガード（Windows ホストテストと clang のシンボル維持を両立）
  - TouchInject（`af88300` / `6d43a89` + docs `0b59f0e`）の上に、オーナー指示の**四角への統一**を rebase して
    `esp` に fast-forward push:
    - `0c3b494`: 吸収範囲と表示を同じ正方形 `[x-r,x+r] × [y-r,y+r]` に統一（余白 margin 廃止、矩形 fill/outline、
      `oval` 描画廃止）、C コアを正方形判定へ（`tg_circle_contains`/`tg_hit_any` は互換名で正方形、
      `tg_blocker_rect` は `halfSize` の正方形 frame、`tg_block_local_hit` は矩形境界含む）、
      UI/状態表示/prefs/MCP の表記を四角・枠に統一、JS パッケージ 1.0.3、ホストテスト/ドキュメント更新
  - **最終 CI head**: `0c3b494bb654c805e1414756fb5538842381d474`（この後に本文書 + 最新 assembly の
    `[skip ci]` 同期コミットを重ねる）
- 最終 CI run: https://github.com/shafuneko/jinsb/actions/runs/53156576296 （success、macos-26-intel /
  Xcode 26.6 / iOS 26.5 SDK、build job 2m34s）。Host tests・Generate assembly・Build・Package・
  Publish release すべて green。
- Release（最終）: https://github.com/shafuneko/jinsb/releases/tag/mcp-overlay-latest
  （asset `jinsb-mcp-overlay-unsigned.ipa`、
  URL: https://github.com/shafuneko/jinsb/releases/download/mcp-overlay-latest/jinsb-mcp-overlay-unsigned.ipa）
- 最終 IPA: `jinsb-mcp-overlay-unsigned.ipa`、**4,324,947 bytes**、SHA256
  **`9b036073ff8f43373efcf768923d607fb12ef23ab53bc20a7aaa62676b2e35ba`**
  （`.sha256` asset / Release digest 一致。fat `arm64e + arm64e.x1` = cpusubtypes 2 and 12、
  bundle id `com.shafuneko.jinsb.mcp`、`FAT CHECK OK`。ESP Canvas fixes19 latency/prediction + TouchInject +
  TouchGuard native 正方形塗りつぶし遮断 + JS プリミティブ + JS 1.0.3 同梱の 1 本）
- シンボル確認: `SYMBOL CHECK OK`（2 slices、`_touchguard_status` / `_touchguard_start_recording` /
  `_touchguard_stop_recording` / `_touchguard_add_circle` / `_tg_cluster_points` / `_tg_hit_any` /
  `_touchguard_primitive_configure` / `_touchguard_primitive_take_points` を含む。既存の `_overlay_hud_*` /
  `_esp_demo_*` / `_script_canvas_*` / `_script_control_*` / `_touchinject_*` もすべて present）
- ホストテスト: `node tools/test_knivesesp.js` **554 PASS / 0 FAIL**（TouchGuard C コア 56 + JS パッケージ
  テスト 40 + tweak/UI/静的検査 20 + 既存 KnivesESP/fixes19/Canvas/TouchInject テスト。CI の Host tests も green）
- アセンブリ同期: 最終 CI artifact `generated-tweaks.tar.gz` の
  `jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s`（**951,976 bytes**、SHA256
  **`c3dd16fc61ecfb9868dece9fae8b917ab5e0d6228c9fef827b84e8ce8bf16dec`**）をコミット済み。
  `TouchGuardBlockWindow` / `TouchGuardFillView` / `_tg_blocker_rect` / `_tg_block_local_hit` /
  `bezierPathWithRect:` / `filled-square` を含み、`bezierPathWithOvalInRect:` を含まない。
  `ScriptCanvas` / `TouchInject` の assembly は上流のまま上書きしていない。
- 配布 repo: `esp-repo/repo.json` に `com.shafuneko.touchguard` **1.0.3** を追加済み（旧 1.0.0 / 1.0.1 / 1.0.2
  ファイルは削除、最新 KnivesESP 1.1.17 と併記。`esp` ブランチにコミット済み）。
  raw URL: `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo`
  （CDN キャッシュの注意は §0 参照）。
- 未実施: 実機インストール・実機検証（§8 チェックリスト。特に**ゲーム前面での正方形遮断**と
  **デバッグ表示＝吸収範囲の一致**（塗りつぶし＋緑枠が同じ正方形、四隅も吸収、辺の外は貫通）、
  複数枠・4 向き、状態欄の `filled-square` / `遮断窓: N/N 表示` / `blockerActive=true`、
  レコーディング 3 経路捕捉と録画後の `sendEvent` フック復元。
  JS 版の実機確認は §8 の JS 版項目も参照）。

---

## 10. `esp` へのマージ手順と今回の結果（今回 `esp` へ合流済み）

今回の TouchGuard 本体は 2027-01-01 に `esp` へ合流済み。最新の**四角への統一**は TouchInject の上に
rebase して `esp` へ push 済み（CI head `0c3b494`、CI 53156576296 green）。
以下は今後追加変更を `esp` に取り込む場合の手順。

1. `git fetch origin esp` し、`origin/esp` に fixes17（cormorant）以降が入っていれば
   `git rebase origin/esp` または `git merge origin/esp` で取り込む。
   衝突が想定される共有ファイル: `.github/workflows/mcp-overlay.yml`（`branches` / `paths-ignore` /
   TouchGuard 生成ステップ / シンボル一覧 / リリースノート / publish タグ条件）、`jinsb/MCP.m`（import・
   `jinsb_status` の combined 辞書・`touchguard` ツール登録）、`jinsb/Prefs.m`（schema 末尾の
   `@"TouchGuard"` 追加）、`jinsb/PrefsUI.m`（import・表示名・専用ページ分岐）。いずれも追加のみで、
   ESP 側の変更と重ならないよう末尾・独立行に配置している。
2. `node tools/test_knivesesp.js` を実行（TouchGuard の C コアテスト含む）して全 PASS を確認。
3. マージコミット（または PR マージ）を `esp` に push すると、`mcp-overlay-build` が走り
   `mcp-overlay-latest` Release が更新される。
4. CI の artifact `generated-tweaks.tar.gz` から最新の `jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s` を
   取り込み、`docs+assembly: TouchGuard ... [skip ci]` として assembly 同期コミットを `esp` に push する
   （既存 fixes の運用と同じ）。
5. 実機で §8 を確認。問題があれば `TouchGuard` の外側スイッチ OFF → 再 Inject で緊急回避できる。

JS パッケージ（`source/tweaks/TouchGuard`）だけの更新は、`esp-repo` を再生成して
`python3 tools/make_source.py source --only com.34306.knivesesp,com.shafuneko.touchguard -o esp-repo`、
`python3 tools/make_source.py source --inline jinsb/default_source.json` を実行し、CI で
`git diff --exit-code -- jinsb/default_source.json esp-repo jinsb/stay.json` が通ることを確認する。
公開後は Sources の Update で IPA 再インストールなしに配布できる（esp-repo の version を上げる）。
