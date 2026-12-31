# ESP 修正第3弾（v1.0.6 / Log タブ Start KRW + Game 自動 attach + 更新コスト最適化 + 残バグ修正）

対象: `shafuneko/jinsb` の `esp` ブランチ（ベース `3ce3aa6`、KnivesESP v1.0.5 統合済み）。
本修正は **read-only**（ゲームプロセスへの書き込み・注入なし）。既存のネイティブ ScriptCanvas バックプレッシャー修正、
MCP ツール、Sources、上流 2.2.1 マージは不変。

## 1. 手動「Start KRW」UI ボタン + Game 自動 attach

### 1.1 Log タブ UI（`jinsb/ViewController.m`）
- ヘッダ右端に **Start KRW** ボタンを追加し、既存の **Stop KRW** と上下 2 段に配置（右列 78pt 幅、上段 Start・下段 Stop。
  MCP ヘッダの幅は従来どおり）。ヘッダの説明文・警告文は既存の英語スタイルに合わせた。
- `startEngine`（Start KRW タップ）:
  - `_krwStarting` ガードで多重起動を拒否（実行中はボタン無効＋`Starting...` 表示、オレンジ枠）。
  - すでにセッションが開いている場合は `KRW session is already running`、別操作中（`jinsb_engine_is_busy()`）は
    `KRW session is busy` のアラートを出して **2 つ目のセッションを開かない**。
  - バックグラウンドキューで `jinsb_engine_start(&error)` を実行（MCP `run_exploit` と同じ永続 KRW セッション。
    `kernel_session_lock` と単一セッション engine により MCP 側と直列化・競合しない）。
  - 成功後、`jinsb_engine_attach_game(&attachError)` でプロセス `Game` を自動 attach。Game が無い場合は
    セッションのみ開き `auto-attach skipped (process Game is not running)` をログに残す（後から MCP `attach` 可）。
  - 失敗時はログ `[mng] Start KRW (Log tab): failed: ...` と `Start KRW failed` アラート（理由を表示）。
  - 成功ログ: `[mng] Start KRW (Log tab): persistent KRW session ready; attached Game pid=N`（または auto-attach skipped）。
- `refresh`（ヘッダ更新）:
  - 実行中: `KRW session STARTING - krw_init in progress (first run may download the kernelcache)`。
  - 実行後: `KRW session OPEN (target Game pid N)` または `KRW session OPEN (no target attached)` に続けて
    既存の警告 `tap Stop KRW before closing (crash can panic kernel)` を維持。
  - Start ボタン色: 非実行 青枠 / 実行中 オレンジ枠＋無効 / 実行後 グレー。Stop は従来どおり実行中 赤枠・非実行 グレー。
- **Stop KRW** は既存どおり確認アラート（`krw_deinit` の復元・クラッシュ時の sbflush パニック注意）→
  `jinsb_engine_stop()` で停止＋attach 解除。起動中に Stop を押した場合は `KRW session is starting` アラート。
  非実行時の Stop は `Tap Start KRW, or call MCP run_exploit (or run_action run_exploit).` を案内。

### 1.2 自動 attach ヘルパ（`jinsb/MemoryEngine.h` / `.m`）
- `NSDictionary *jinsb_engine_attach_game(NSString **error)` を追加。
  1. KRW セッション未開始ならエラー。
  2. `jinsb_engine_process_list(@"Game", &listError)` で allproc を検索。
  3. 名前が完全一致 `Game` のプロセスを集める（無ければ大文字小文字無視の一致。複数ある場合は最新＝最大 pid を採用し
     ログ `[mng] attach_game: several processes named Game (pids ...); using pid N`）。
  4. 見つからなければ `process Game is not running`。見つかれば `jinsb_engine_attach(@{@"pid": match[@"pid"]}, error)`。
- MCP `run_exploit` / `stop_exploit` / `run_action` の動作は変更なし（説明文・instructions に Log タブの Start KRW と
  自動 attach を追記）。MCP ヘッダ説明文（`KRW session OPEN ...` 等）は上記のとおり更新。

### 1.3 ホストテスト（`tools/test_knivesesp.js` §2d）
- ObjC は CI（macOS）でのみビルドされるため、ホストではソース静的検証:
  Start/Stop ボタンとレイアウト、`startEngine` の `_krwStarting`/`jinsb_engine_running()`/`jinsb_engine_is_busy()` ガード、
  バックグラウンド実行・`jinsb_engine_start` → `jinsb_engine_attach_game` の順序・失敗アラート/ログ、
  ヘッダの STARTING/OPEN + 警告文維持、Stop の確認アラート/`jinsb_engine_stop`/Start 案内、
  `MemoryEngine` の `jinsb_engine_attach_game` 実装（`jinsb_engine_process_list(@"Game")` → 完全一致 → `jinsb_engine_attach(@{@"pid":...})`）、
  MCP 説明文の Start KRW 言及。

## 2. 更新回数・遅延の最適化（KnivesESP v1.0.6）

- **骨 local キャッシュ**（`source/tweaks/KnivesESP/tweak.js`）
  - 以前は描画対象ごとに毎 tick 15 本の `readBoneLocal`（12B 読み）を実行し、これが読み回数の支配的要因だった。
  - entity ごとに 15 関節の local translation をキャッシュし、`boneHz`（既定 20Hz、`updateHz` 以下に clamp）で再読みする。
    既定 `updateHz=30` では 2 tick に 1 回（実効 15Hz）、60Hz でも 20Hz に制限。
  - キャッシュした local は **毎 tick の最新 entity world 位置・回転**で `boneWorld`/`w2s` に再投影する
    （位置・箱・スナップは 30〜60Hz で滑らかに追従し、骨の読みだけを間引く）。頭なしリグの neck + 0.22m 推定も
    キャッシュ neck local から毎 tick 再計算。骨が無い/未解決/壊れている個体は従来どおり足元投影の箱にフォールバック。
  - `boneLocalReady`/`boneLocalAt` は `invalidateSkeleton` でクリア。NaN/absurd が 15 本中 8 本以上なら
    スケルトンを invalidate し 1 秒後に再試行（毎 tick 再試行しない）。
- **同一シーンの描画スキップ**
  - `JSON.stringify({rotation, ops})` が前回 **成功描画** したシーンと完全一致し、デモ OFF・64KiB 以下・
    復旧待ちでない場合は `overlay.draw(scene)` を呼ばず `drawSkipped++`（静的/ロビー等での WebView 更新回数を削減）。
  - シーンが変われば即描画。`overlay.draw` 失敗時はスキップせず従来の復旧ロジック（3 連続失敗 / 1.5 秒 / rot stale）、
    `recoverOverlay`・`onSwitch`・対象変更（`resetAllCaches`）ではキャッシュを無効化して必ず再描画する。
- **診断（`espStatus()`）**
  - すべての `mem.*` ラッパー呼び出しを read として計数（バイト数ではなく呼び出し回数 = native `fastReadCalls` 相当）。
  - `diag`: `readCalls`（直近 tick）/`readCallsAvg`/`readCallsMax`/`skelReads`（直近 tick の骨 local 読み）/
    `skelReadsAvg`/`skelReadsMax`/`skelRefreshed`/`skelCached`/`skelRefreshes`/`skelCacheHits`/
    `boneHz`/`boneIntervalMs`/`drawSkipped`/`draws`/`readTotal`/`skelReadTotal`。
  - `draw`: 既存フィールドに `draws`/`skipped`/`lastSkippedAgeMs`/`lastSceneBytes` を追加。
  - `loop`: 既存の `fps`/`ms`/`ticks`、各 entity: `boneCached`/`boneCacheAgeMs`。
  - 5 秒定期ログに `reads=N skel=N draws=N skipped=N` を追加。
- **レート設定**: `updateHz` 既定 30 のまま、prefs スライダーは **5〜60**（`package.json` の `max` を 30→60 に修正、
  JS clamp 5..60 は従来どおり）。`boneHz` は内部既定 20（実行時上書き `espSetConfig({boneHz:N})` 可、clamp 1..60）。
- **fixture 実測（ホスト）**: 描画 12〜13 体の合成シーンで、骨リフレッシュ tick は 217 reads（うち骨 179）、
  20ms 後のキャッシュ tick は **38 reads（骨 0）**。さらに cached tick で entity world を +1m 動かすと
  骨読み 0 のまま箱/頭丸が最新位置へ再投影されることを検証。同一シーン 2 tick 目は `drawSkipped+1` かつ
  `draws` 不変、`boxStyle` 変更で再描画、デモは常に描画されることを検証。

## 3. 残バグ修正

### 3.1 スケルトンが 50/80 本になる個体（本来 317〜324 本）
- 原因: 部分/未ロードのスケルトンでも biped 名を少し含めば `major` と判定され、`chooseSkeletonNative` が
  未検証の primary/attr にフォールバックしていた。また候補シグネチャが他コンポーネントの変化を含まず、
  `invalidateSkeleton` が `lastSkelTry` を 0 に戻すため壊れたスケルトンを毎 tick 再試行していた。
- 修正:
  - `SKEL_MAJOR_MIN_BONES = 128`（実測の完全リグ 317〜334、問題個体の部分リグ 50〜92 を分離）。
  - `info.major` は **Pelvis + Neck + Spine の全て**と **下肢マーカー（thigh/calf/foot のいずれか）**・
    **上肢マーカー（upperarm/forearm/hand のいずれか）** を必須にした。
  - `chooseSkeletonNative` は `major` な候補だけを比較し、無ければ 0 を返す（部分リグを採用しない）。
  - `resolveSkeleton` は `info.major` でない場合も拒否し 1 秒後に再試行。`validateSkeleton` は 1 秒毎に
    chain の begin/count と `count >= 128` を再検証し、不適切なら invalidate。
  - `refreshSkeletonNative` のシグネチャに他コンポーネントスロット一覧を含める。`invalidateSkeleton` は
    `lastSkelTry` を保持し、候補が変わった呼び出し側（`refreshSkeletonNative` / `resetModelResolution` /
    `entityResolveModel`）だけが 0 に戻す。
- fixture 検証（スケルトンは実機同様 319/320 本に変更）:
  - 80 本の biped 名付き部分スケルトンは不採用。他スロットに完全リグがあれば `comp-scan` で 320 本を選択。
  - 部分リグしか無い個体は `boneCount=0`/`hasSkeleton=false`/`skeletonSource=''` で箱フォールバック（bones 0）。
    1.5 秒後にコンポーネントを 320 本の完全リグへ差し替えると再試行で解決し bones 15 を描画。

### 3.2 ボット名の文字化け（CP932/Shift-JIS バイト列）
- `propCppStringAt` を **厳密 UTF-8 デコード → Shift-JIS デコード → 従来の寛容 UTF-8（U+FFFD 置換）** の順に変更。
  - 厳密 UTF-8: overlong / surrogate / 切れ・不正 continuation / >U+10FFFF を拒否（プレイヤー名は従来どおり完全一致）。
  - Shift-JIS: `TextDecoder('shift_jis', {fatal:true})` が使える JS エンジン（JSC/Node 等）ではそれを使用。
    コンストラクタ不可・decode 失敗時は内蔵テーブル（ASCII、半角カナ 0xA1..0xDF、全角英数字、ひらがな 0x829F..0x82F1、
    カタカナ 0x8340..0x8396、主要記号）でデコード。未対応の漢字は U+FFFD。
- fixture: 短い SSO 形式 `ボット`、長いヒープ形式 `荒野行動ボットプレイヤー長い名前`（CP932 バイト列）を検証
  （fixture はホストの `TextDecoder` がある場合は完全一致、無い場合はかな部分のデコードを検証）。
  ホスト単体テストではテーブル単独で `あいうボット` / `ｱｲｳ１２３ﾎﾞｯﾄ` / `Bot1`、不正バイト列は U+FFFD へ落ちることを検証。

### 3.3 統計テキストの重なり（チームリスト/コンパス/NetHUD）
- 2 行（上中央 y=15 size 11 + y=27 size 9）を廃止し、**1 行・size 9** に統合:
  `N players  FPS | team T | enemy E | bot B`（`showBreakdown` OFF で `N players  FPS` のみ）。
- 既定位置を **左上**（x=8, y=12, align=left）に変更し、上中央のコンパス/チーム HUD を避ける。
  prefs `statsPosition`（`topLeft` 既定 / `topRight` / `topCenter`）で左端・右端・中央を選択可能（不正値は topLeft）。
  `showStats` OFF で非表示。既存の「上部に人数/FPS」要件は維持（上端 y<=14）。

## 4. v1.0.5 既存機能の維持

任意 `*Model`（`DeathMatchModel` / `HelenBattleRoyaleModel` 等）、`space.robots` 列挙、`_skeleton=NoneType` 対応、
味方緑固定 / ボット `#FF2D95` 破線半透明 / 敵パレット（緑なし）、細枠・細スナップ・細骨・HP バー 2pt、
`updateHz` 既定 30、HP 250ms スロットル、自動復旧（draw 3 連続失敗 / 1.5s / rot stale、1.2s pause）、
HP/名前/faction/role_id/head_url/is_dying、`showBones` 等トグル、64KiB scene 上限、進捗行、デモはすべて維持
（既存ホストテストの期待値は「スケルトン本数 16/18/20/23/24 → 実機同様 319/320」「統計 2 行 → 1 行」のみ更新し、
他は全て維持したまま PASS）。

## 5. ホストテスト結果

```
$ node --check source/tweaks/KnivesESP/tweak.js
$ node tools/test_knivesesp.js
165 checks PASS / 0 FAIL
ALL KNIVESESP HOST TESTS PASSED
```
- 旧 130 checks から **35 checks 追加**（165 checks）。
- 主な追加: Start KRW UI/MemoryEngine 自動 attach の静的検証、statsPosition/1 行 stats、updateHz 5..60 clamp、
  diag フィールド、UTF-8 厳密/SJIS デコーダ（TextDecoder・内蔵テーブル）、部分スケルトン拒否/再試行/他スロット選択、
  骨キャッシュ（refresh tick vs cached tick、world 変更の再投影、interval 後の再読込）、同一シーン draw スキップ、
  デモ非スキップ、復旧テストのシーン変更対応、Shift-JIS ボット名 fixture。
- 生成物: `python tools/make_source.py source --inline jinsb/default_source.json` と
  `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo` を実行。
  `esp-repo/packages/com.34306.knivesesp-1.0.5.json` は `-1.0.6.json` に置換。

## 6. CI / Release / IPA

- コード commit: `2950ea177fc4db6f6241412a44c1abf3bfc504a3`（`esp`、ベース `3ce3aa6`）
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53015399868>（`success`、3m7s、`macos-26-intel` / Xcode SDK 26.5）
  - `Generate built-in source and tweak assembly` / `Host tests` 通過（生成物差分なし、`node tools/test_knivesesp.js` **165 checks PASS**）
  - `Build app`: `BUILD SUCCEEDED`
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `2950ea1` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,623,848 bytes**
  - SHA256: **`58e107e079005ddd55005d9a4d8c0411ad3f682f71d8d1457afe76bccea8c6d1`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 156,670 bytes（SHA256 `07641d867e33540517c7a54a2642e83c1201cfd4fa5db8a3d67e16db703029f3`）
- CI artifact の生成 assembly（`OverlayHUD` / `EspDemo` / `ScriptCanvas` / `ScriptCanvasHtml`）はすべてリポジトリと SHA256 一致を確認
  （tweak ソースは今回変更なしのため同期不要）。
- この CI/Release 値の追記は `[skip ci]` のドキュメントコミットで行う（ビルド対象コードは `2950ea1` と同一）。

## 7. 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストール。**本修正は read-only のみ**。実機 MCP は Breaker が検証する。

1. **Start KRW ボタン + Game 自動 attach**
   - jinsb を開き Log タブ上部に **Start KRW**（上段・青枠）と **Stop KRW**（下段・グレー）が並ぶこと。
   - 荒野行動を起動した状態で Start KRW をタップ:
     - タップ直後ボタンが `Starting...`（無効・オレンジ枠）になり、ヘッダに
       `KRW session STARTING - ...` が数秒表示される（初回は kernelcache ダウンロードで長め）。
     - 完了後ヘッダが `KRW session OPEN (target Game pid N) - tap Stop KRW before closing (crash can panic kernel)`
       になり、ログに `[K] persistent KRW session ready ...`、`[mng] attach pid=N name=Game ...`、
       `[mng] Start KRW (Log tab): persistent KRW session ready; attached Game pid=N` が出る。
     - `engine_status` の `attachedName` が `Game`、`krwReady=true`。
   - Start 実行中に連打しても 2 つ目の `krw_init` が始まらないこと（`Starting...` 中は無効）。起動後に再度 Start を
     タップすると `KRW session is already running` アラートで二重セッションを開かないこと。
   - Game を起動せずに Start KRW → セッションは開くが `auto-attach skipped (process Game is not running)`、
     ヘッダは `KRW session OPEN (no target attached) ...`。Game 起動後に MCP `attach {"name":"Game"}` で attach 可能。
   - 失敗時（例: 未対応カーネル等）は `Start KRW failed` アラートと `[mng] Start KRW (Log tab): failed: ...` ログ、
     ヘッダが STARTING のままにならず通常表示へ戻ること。
   - Stop KRW → 確認アラート → 停止後 `[K] persistent KRW session closed (krw_deinit=0, ... ms)`、
     `engine_status.attachedName` が空、ヘッダから OPEN 表示が消えること。パニックなし。
   - MCP `run_exploit` と Start KRW の排他: MCP で開いた後に Start を押すと already running、Start で開いた後に
     MCP `run_exploit` を呼んでも既存セッションを返す（二重開始しない）。Inject は従来どおり先に KRW を閉じる。
2. **更新コスト / 骨キャッシュ / 描画スキップ**
   - 試合中 `script_eval {"name":"com.34306.knivesesp","code":"espStatus().diag"}` を数回確認:
     `boneHz=20`、`boneIntervalMs=50`。`skelReads` が 0 の tick（cached, `skelCached>0`）と 14〜15×`skelRefreshed` の
     tick（refresh）が交互に出て、平均 `readCalls` が v1.0.5 より下がること（30Hz で従来 ~50〜100/tick 相当）。
   - `skelCached` tick でも entity が動くと箱・スナップ・骨が毎 tick 滑らかに追従すること。
   - ロビー/静的場面で `overlay.draw` がスキップされ `diag.drawSkipped` が増え、`script_status.overlay.pushes` の
     増加が止まること。動き出す/表示設定を変えると即描画されること。`draw.recoverCount` が増えないこと。
   - `espStatus().loop.ms`、`diag.readCallsAvg`/`readCallsMax`、`engine_status.timings.fastReadCalls` を記録。
   - updateHz を 60 にしても `skelReads` は 20Hz 相当に制限され、`readCalls` が過大にならないこと。
3. **スケルトン 50/80 本バグ**
   - 試合中 `espStatus().entities[]` で全 `CombatAvatar` の `boneCount` が 300 前後（319〜334 等）になり、
     50/80 等の小さい値が混在しないこと。`skeletonSource` は `comp`（属性フォールバック時 `attr`、他スロット時 `comp-scan`）。
   - 一部個体がスケルトン未ロードの瞬間は `boneCount=0` / `hasSkeleton=false` で箱（足元投影）が出て、
     1 秒後の再試行で正しい骨が描画されること。`[KnivesESP] skeleton bones=... major=... names=[...]` ログで
     `major=0` の 80 本リグが採用されていないことを確認。
   - しゃがみ/伏せ/頭なしコスチューム個体（`boneIdx.head=-1`, `headApprox=true`）の回帰がないこと。
4. **ボット名（Shift-JIS）**
   - `showNames` ON でボット名に `�` の羅列が出ず、日本語名（カナ/漢字）が表示されること。
     `espStatus().entities[]` の `name`/`propName` がゲーム内表示と一致すること。
   - プレイヤー名（UTF-8）は従来どおり正しく表示されること。
   - スクリプトエンジンで `new TextDecoder('shift_jis')` が使えるか確認（使えない場合も内蔵テーブルで
     ひらがな/カタカナ/半角カナ/全角英数はデコードされ、漢字は U+FFFD になる。使える場合は漢字も含め完全表示）。
     確認は `script_eval {"name":"com.34306.knivesesp","code":"typeof TextDecoder"}`。
5. **統計表示**
   - 上部左端に `N players  FPS | team T | enemy E | bot B` の 1 行（size 9）が出て、ゲームのコンパス/チーム HUD/
     NetHUD と重ならないこと。`statsPosition` を topRight / topCenter に変えると右上/中央へ移動すること。
     `showBreakdown` OFF で `N players  Fps` のみ、`showStats` OFF で非表示。
6. **既存回帰**
   - デモ（`espDemo(true)`）、`overlay.orientation()`、自動復旧、色（味方緑/bot ピンク破線/敵白・パレット）、
     細枠・細スナップ・細骨・HP バー 2pt、HP 250ms 更新、`space.robots`/任意 `*Model`、進捗行、64KiB scene 上限、
     Demo/EspDemo/HUD/MCP/Inject/Sources、`stop_exploit` 後の復帰。

## 8. 変更ファイル

- `jinsb/ViewController.m` — Log タブ Start KRW ボタン（バックグラウンド開始・多重起動防止・失敗アラート/ログ・
  自動 attach）、ヘッダ STARTING/OPEN（target/no target）更新、Stop 案内更新
- `jinsb/MemoryEngine.h`, `jinsb/MemoryEngine.m` — `jinsb_engine_attach_game`（Game pid 検索 → attach API）
- `jinsb/MCP.m` — run_exploit/attach 説明文・instructions に Log タブ Start KRW と Game 自動 attach を追記
- `source/tweaks/KnivesESP/tweak.js` — 骨 local キャッシュ/boneHz、同一シーン draw スキップ、read/diag 計数、
  完全 biped スケルトン検証（128 本 + Pelvis/Neck/Spine + 四肢マーカー、部分リグ拒否・1 秒再試行）、
  厳密 UTF-8 → Shift-JIS デコード、1 行 stats + statsPosition、updateHz/boneHz clamp、復旧/ログ更新
- `source/tweaks/KnivesESP/package.json` — version 1.0.6、`statsPosition` 追加、`updateHz` スライダー max 60、note 更新
- `jinsb/default_source.json`, `esp-repo/repo.json`, `esp-repo/packages/com.34306.knivesesp-1.0.6.json`（旧 1.0.5 削除）— 生成物
- `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js` — テスト 165 checks
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES3.md` を paths-ignore に追加、Release ノートに Start KRW / v1.0.6 追記
- `MCP.md`, `README.md`, `ESP.md` — Start KRW / Game 自動 attach、v1.0.6 の更新コスト・スケルトン検証・SJIS・stats を反映
- `ESP_FIXES3.md` — 本レポート

## 9. 残課題・注意

- `TextDecoder('shift_jis')` の実機 JSC 対応は未実機確認（iOS 27.2.1 で `typeof TextDecoder` を Breaker が確認）。
  非対応でも内蔵テーブルでかな/英数は復号でき、漢字は U+FFFD になる（漢字も完全に出すには完全な CP932 テーブルが必要）。
- スケルトン検証の下限 128 本は実測（完全リグ 317〜334、問題個体 50〜92）に基づく。将来のゲーム更新で大幅に
  骨数が減る/増える場合は `SKEL_MAJOR_MIN_BONES` とマーカー条件を再確認する。
- 骨キャッシュは entity の pos/rot が毎 tick 更新されれば滑らかに追従するが、骨のローカルポーズ（アニメーション）は
  `boneHz`（既定 20Hz、30Hz tick では実効 15Hz）の更新になる。必要なら `espSetConfig({boneHz:30})` で調整可能。
- Start KRW の実機動作（とくに UI スレッドからの `krw_init` 完了通知・アラート表示・Game 自動 attach）は
  新 IPA で Breaker が確認する。既存の MCP `run_exploit` は従来どおり自動 attach しない（明示 `attach` が必要）。
- `set_tweak com.34306.knivesesp` で v1.0.6 を反映する場合、Sources 更新または `script_load` で更新できる
  （IPA 内蔵 `default_source.json` も v1.0.6）。
