# ESP 実装監査レポート（2026-12-31・オフライン／実機なし）

対象: `shafuneko/jinsb` ブランチ **`esp`**（監査開始時点 `f504783` = 実装 `80848aa` + docs、ベース `mem-fast` `0dfc9a6`）
監査修正: commit **`373f74e`**（本レポートと生成 assembly の同期は後続 commit）
作業 worktree: `C:\Users\szk27\orca\workspaces\jinsb\grouper`（`esp` から作成し `origin/esp` へ fast-forward push）
制約: オーナー外出中・実機/MCP/engine は未使用。コード、静的検証、ホストテスト（Node 24 / Python 3.13）、
確定知見（`esp_recon_shared.md`, `esp_worker_chat.md`, piddock / fluke / bullhead / featherstar / monkfish / nursehound 各レポート、
CPython 3.13 ローカル実測・CPython 3.14 ヘッダ）のみで監査した。**実機確認待ちの項目は §8 に列挙する。**

## 0. 結論サマリ

| 監査項目 | 判定 | 要点 |
|---|---|---|
| 1. 向き・座標系 | **FAIL → 修正済み（実機確認待ち）** | `ScriptCanvas.m` の `sc_map_ui_orientation` が 3→270 / 4→90 の左右逆バグ（eider 旧 `ESP.m` と同じ誤り）が残っていた。3→90 / 4→270 に修正。検出順を nursehound 推奨（activeInterfaceOrientation → UIDevice → FBS → scene → last）に変更し、`beginGeneratingDeviceOrientationNotifications` を追加、statusBarOrientation を検出チェーンから除外。renderer の回転 transform・W2S・safe-area 無効化コードは PASS。 |
| 2. データチェーン（KnivesESP） | **一部 FAIL → 修正済み** | カメラ/エンティティ/骨格/チーム列挙の基本チェーンは確定知見と一致。ただし (a) `avatar.model` の型検証なし＋プレースホルダ固定で再試行不能、(b) 属性スロットの stale 化、(c) 骨格失敗の恒久ラッチ／再生成未検証／NaN 未検査、(d) 消えたアバターの 5 秒ゴースト、(e) `lookup_entities` 未使用、(f) カメラ origin の int3 無視、(g) GObject プレースホルダも人数に計上、(h) class dict の bot フラグ未使用、を修正。合成プロセスメモリ画像のホストテストで全チェーンを検証。 |
| 3. 描画仕様 | **PASS** | 細枠/コーナー、ボーン細線＋頭丸、HP バー（数値なし・取れた時のみ）、画面上端中央スナップ、味方緑/敵白/チームパレット、bot 破線＋半透明＋非表示トグル、名前/距離既定 OFF、下端進捗、上部人数/FPS、最大数/距離カット/遠距離フェード、向き追従、Tweaks prefs、`espSetConfig`/`espStatus` を確認。実機ピクセル一致・HP/名前は未確認。 |
| 4. ログ軽量化・性能 | **PASS（懸念あり）** | per-read ログ削除、MCP per-call 抑制、AppLog 非同期バッチ、`run_action loglevel`、`engine_status.timings` 集計を確認。読み取り回数を削減（カメラ 2→1 read、entity 2→1 read 他）。骨 15 本/描画体/tick の個別読みと、dict version 変化時の再走査コストは実機計測が必要。 |
| 5. 安全性・回帰 | **元は FAIL → 修正済み** | `mem.*` に任意 pid を渡せる状態だった（SpringBoard/システムプロセスも読み得る）。**MCP attach 済みターゲット pid のみ**許可するガードを `Script.m` に追加。読み取り専用（書き込みバインディングなし）、ユーザー VA 限定。`script_load`/再ロードの評価失敗が成功扱いになる問題も修正。Bearer 認証・既存 MCP/HUD/EspDemo/停止系は不変を確認。 |
| 6. テスト/CI/ドキュメント | **修正済み・CI 確認** | `node tools/test_knivesesp.js` 79 checks PASS（Windows CRLF 起因の誤 FAIL も修正）。合成メモリ fixture テスト追加、生成物 `default_source.json`/`esp-repo` 更新、AppEngine 差分なし、ESP.md の誤記（UI orientation 逆）訂正。CI 結果は §6.4。 |

## 1. 向き・座標系

### 1.1 発見したバグ（修正済み）

1. **`tweak_sources/ScriptCanvas/ScriptCanvas.m` `sc_map_ui_orientation` の左右反転（重要）**
   - 監査前: `case 3: return 270; case 4: return 90;`（コメントも「UIInterfaceOrientation は UIDevice と左右逆」と誤記）。
   - 確定知見: Apple `UIKit/UIOrientation.h` では `UIInterfaceOrientationLandscapeRight == UIDeviceOrientationLandscapeLeft == 3`（home button 右 = 実測 r=90）、
     `UIInterfaceOrientationLandscapeLeft == UIDeviceOrientationLandscapeRight == 4`（home button 左 = r=270）。数値対応は両 enum とも 1→0, 2→180, 3→90, 4→270
     （nursehound `esp-canvas-orientation-calibration.md` §3.1、MilkyWay/TrollSpeed 実績と一致）。
   - 影響: `UIDevice.orientation` が 0/5/6 のとき statusBar/scene フォールバックが発火すると、landscape で 180° 反転した描画になる。
     SpringBoard の `statusBarOrientation` は landscape ゲーム中も 1 (portrait) のままの可能性があり、いずれにせよ誤り。
   - 修正: 両マップを 3→90 / 4→270 に統一。`ESP.md` §2.3 の誤記も訂正。
2. **検出チェーンの劣化（修正済み）**
   - 監査前: `UIDevice.orientation → statusBarOrientation → scene → last`。`beginGeneratingDeviceOrientationNotifications` を呼んでおらず、
     Apple ドキュメント上 `UIDevice.orientation` が Unknown(0) を返し得る。`activeInterfaceOrientation`（MilkyWay/Atria 実績）と `FBSOrientationObserver` 未使用。
   - 修正: `activeInterfaceOrientation`（SpringBoard private、`respondsToSelector` ガード）→ `UIDevice`（1..4 のみ）→ `FBSOrientationObserver.activeInterfaceOrientation`
     → active window scene → 前回値、の順。開始時に `beginGeneratingDeviceOrientationNotifications` を 1 回呼ぶ。
     `statusBarOrientation` はチェーンから外し、生値報告のみ。`overlay.orientation()` / `script_status.overlay.orientation` に
     `activeInterfaceOrientation` / `fbsOrientation` を追加、`source` は `active|device|fbs|scene|last|none`。
   - KnivesESP 側は `auto` のときカメラ w/h（2348×1080）と食い違えば両者を補正し、FaceUp 時は直前の landscape 回転を維持（既存実装を確認）。
3. **ESP.md の向き記述の誤り（修正済み）**: 「UIInterfaceOrientation/statusBarOrientation は左右が UIDevice と逆」という記述を削除し、実測・ヘッダ準拠の対応表に差し替え。

### 1.2 PASS を確認したもの

- **logical landscape → portrait 変換**: `tweak_sources/ScriptCanvas/ScriptCanvasHtml.m` の `frame()`:
  - rotation 90: `LW=H; LH=W; g.translate(W,0); g.rotate(Math.PI/2)` → logical (lx,ly) → portrait (W−ly, lx) = 実測 `X=402−LY, Y=LX` と一致。
  - rotation 270: `translate(0,H); rotate(-Math.PI/2)` → (ly, H−lx) 一致。180/0 も整合。
  - canvas backing は `innerWidth × innerHeight × DPR`（CSS `100vh` 不使用）。`document.title` に `vw/vh/dpr/vvo/vvh` を報告。
  - ホストテストで transform 文字列と viewport 報告を検査（`PASS renderer rotation 90/270 ...`, `renderer sizes the canvas ...`）。
- **safe-area / WKWebView**: `ScriptCanvas.m` `sc_setup_webview` で `scrollView.contentInsetAdjustmentBehavior = Never`、`contentInset = 0`、
  `insetsLayoutMarginsFromSafeArea = NO`、`wv.frame = gBounds`。`overlay.status().viewport` で実測値を確認可能。
  旧 EspDemo の 62pt ずれ / 縦 1.1234 倍ストレッチを避ける構造になっている（実機値は §8）。
- **W2S**: `tweak.js` `w2s()` は `vx=lx*m0+ly*m3+lz*m6`, `vy=lx*m1+ly*m4+lz*m7`, `vz=lx*m2+ly*m5+lz*m8`、
  `px=0.5*(w + h*(vx/|vz|)*cot)`, `py=0.5*(h − h*(vy/|vz|)*cot)`、`inFront = vz < 0`。合成画像 fixture で
  カメラ origin (int3 込み [3,1,5])・敵 [3,1,-10]・頭ボーン local (0,1.6,0) → logical (437, 163.8648) を独立計算値と照合 PASS。
- **既存 EspDemo / OverlayHUD 不変**: `git diff 0dfc9a6..HEAD` に `EspDemo*` / `OverlayHUD*` / `tweak_sources/EspDemo` / `OverlayHUD` の変更なし。

## 2. データチェーン（KnivesESP tweak.js）

### 2.1 確定知見との照合（PASS）

| 項目 | 実装（修正後） | 検証 |
|---|---|---|
| カメラ chain | `base+0x6E6C968 → +0x40 → +0x58 → +0x248`（1 秒毎に再解決、`vptr` は未検証だが初期化失敗時は再解決） | fixture PASS（合成 chain） |
| カメラ fields | `+0x7C` origin f32 + `+0x18C` int3（sentinel 0x7fffffff→0）、`+0x420/+0x422` u16 w/h、`+0x430` flag、`+0x434` f32[12]、`+0x46C` fov。**1 read (`cam+0x7C`, 0x3F8B)** | fixture PASS（int3 加算 [3,1,5]） |
| `flag430==1` | identity 特殊状態として cam 無効（進捗に `camera identity state (flag430=1)`） | コード確認 |
| Python heap | `_PyRuntime base+0x6CDB9C0`（cookie/version/headOff+0x28/builtinsOff+0x70）→ builtins[genv] → space / combat_player | fixture PASS |
| CPython 3.14 レイアウト | PyTypeObject: tp_name 0x18 / basicsize 0x20 / flags 0xA8 / tp_base 0x100 / tp_dict 0x108 / dictoffset 0x120 / ht_cached_keys 0x370。managed dict ptr `obj−0x18`、inline values は flags 0x10|0x04、dict: used +0x10 / version +0x18 / keys +0x20 / values +0x28、keys: log2idxbytes +0x09 / kind +0x0A / nentries +0x18 / entries +0x20+2^log2idxbytes、unicode compact ascii +0x28・非 ASCII +0x38、bool False lv_tag=1 / True lv_tag=8・digit +0x18、int lv_tag>>3 / sign&3 | ローカル CPython 3.13.3 の ctypes 実測（managed dict −0x18、inline values、split dict kind=2、非 ASCII str、bool/int）および CPython 3.14.0 ヘッダ（object.h / longintrepr.h）のオフセット計算と一致。fixture は同じレイアウトの合成画像で実走査 PASS |
| entity chain | `avatar.model`（型 BattleRoyaleModel 検証）→ attr `model` = IEntity wrapper(48B) → `+0x20` PyIEntity → `+0x18` native Messiah::IEntity | fixture PASS |
| world pos | `float3(+0x7C) + int3(+0x18C)`（sentinel 0x7fffffff→0）。**1 read (`native+0x58`, 0x140B)** で rot f32[9] 列優先 + float3 + int3 を取得。`PlayerAvatar.position` 不使用 | fixture PASS（f32[1,1,-8]+int3[2,0,-2]=[3,1,-10]） |
| skeleton chain | `_skeleton` wrapper → `+0x20` PyActorComponent → `+0x18` native ActorComponent → `+0xD0` poseCtx → `+0xA8` holder → `+0x10/+0x18` begin/end、stride 0xA0、bone local `+0x54..0x5C`、binfo `+0x88`（stride 0x88）、binfo+0x58 → name record（stride 0x40、len=+0x0C の u32、文字列 +0x18） | fixture PASS（16/18 本の 2 リグ） |
| bone world | `R_entity`（列優先 col0=rot[0..2]）· local + entity world | fixture PASS（頭 local [0,1.6,0] → logical y 163.8648、頭円 x=437） |
| bone index | 名前解決必須。`binfo` ポインタ単位のキャッシュ | fixture PASS（16 本 rig head idx 8、18 本 rig head idx 2、`FACIAL_head` 別名） |
| 列挙 | `space.entities` + `space.avatars` + `space.lookup_entities[typeName]`（`CombatAvatar`/`PlayerCombatAvatar`/`PlayerAvatar`/`*Avatar*`/`*Robot*`）を統合・ptr dedupe | fixture PASS（lookup にしか居ない敵を検出） |
| 自分除外 | 型 `PlayerCombatAvatar`/`PlayerAvatar` または `genv.combat_player` と同一 ptr | fixture PASS |
| team | `is_in_team` bool（True=味方 / False=敵）。未知は `inTeamKnown=false` で status に残し敵扱い | fixture PASS（inline values の True 味方、split dict の False 敵） |
| bot | 型名 `Robot`/`bot`、instance の `is_robot/IsRobot/robot/is_bot/IsBot`、**型 MRO の class dict bool 定数 `IsRobot`/`IsBattleRoyalRobot`** | fixture PASS（`HelenBattleRoyaleRobot` と、名前に Robot/Bot を持たない `BattleUnitAvatar`（base の IsRobot=True）を bot 判定） |
| HP/名前/faction | 候補属性 best-effort。HP は `hp`+`max_health` が揃うか `hp<=0` のときだけ表示。名前は `name/player_name/nickname/ori_name` のみ表示（`id` は status 用） | fixture PASS（ori_name unicode）/ 実機フィールドは未確定 |

### 2.2 修正した不具合

1. **`avatar.model` の型検証・再試行・差し替え追従が無かった（重要）**
   - 監査前: `entityResolveModel()` が冒頭で `modelResolved = true` にし、モデルが GObject/NoneType のプレースホルダでも以後二度と再試行しない。
     モデルが後から実体化しても、差し替わっても反映されない。`updateSelf()` も同様。
   - 修正: `objTypeName(mo) === 'BattleRoyaleModel'` を必須化し、placeholder/未解決は 1 秒毎に再試行。`entityStaticUpdate()` が 1 秒毎に
     `model` 属性を再読して変化を検知したら wrapper/native/skeleton/bones を破棄して再解決。`updateSelf()` も型検証＋1 秒 throttle。
   - テスト: fixture「GObject placeholder model is skipped and counted as unresolved」「placeholder retried and resolved after model becomes BattleRoyaleModel」「swapped avatar.model re-resolves」。
2. **属性スロットの stale 化（dict resize / inline values の `__dict__` 実体化）**
   - 監査前: レコード生成時に一度だけ `instanceCollect()` し、`keyObj/keySlot/valSlot` を検証なしで使い続けた。dict が resize される、
     または managed dict の inline values が実体化すると、古い値スロットを読み続ける／読めなくなる。
   - 修正: `entityStaticUpdate()` で毎秒 `ENT_ATTRS` を再収集。`updateSpace()` / `updateSelf()` / `readGenvPointers()` も 1〜2 秒毎に再収集。
     `slotGet()` は key 不一致で `valid=false`。dict キャッシュは version/keys/values/used 一致時のみ再利用（時間 TTL を撤廃）。
   - テスト: fixture は inline values（obj−0x18=0, htKeys）と materialised split dict の両経路を走査し、値変更・モデル差し替えを反映。
3. **骨格の解決失敗が恒久ラッチ／再生成で無効化されない／NaN を描く**
   - 監査前: `resolveSkeleton()` 冒頭で `boneResolved = true`（失敗しても再試行しない）。pose/bone ポインタの再検証なし。
     `readBoneLocal()` は finite のみで、スケルトン再生成後の古い配列や再利用領域の異常値をそのまま描画し得た。
   - 修正: `skeletonChain()` で poseCtx→holder→begin/end（5..512 本）を検証。描画対象は 1 秒毎に `validateSkeleton()` で
     `_skeleton` スロット・poseCtx・begin/end を再確認し、変化/異常時は `invalidateSkeleton()` → 再解決。`readBoneLocal()` は
     非有限・|値|>256 を拒否し、15 関節中 8 本以上壊れていればインデックス表キャッシュを破棄して箱を足元投影にフォールバック。
     解決失敗時は 1 秒後に再試行。`boneMapCache` は binfo ポインタ＋本数で照合。
   - テスト: fixture「regenerated skeleton chain re-resolves (boneCount 18, head index 4)」「NaN bone locals are rejected and the box falls back」「scene stays JSON-safe」。
4. **消えたアバターのゴースト（最大 5 秒）**
   - 監査前: 候補 dict から消えても `entityCache` に 5 秒残り、`buildOps()` が最後の投影を描き続けた。
   - 修正: `lastSeen` から 1.2 秒を超えたレコードは描画対象外、3 秒で削除。キー ptr 再利用時は record を作り直す。
   - テスト: fixture「avatar removed from AOI dicts is no longer drawn after 1.2 s」「record is pruned」。
5. **`space.lookup_entities` 索引が未使用**
   - 監査前: `lookupDict` は読むだけ。`entities`/`avatars` のみ列挙。
   - 修正: `lookup_entities` の各 type dict（`isAvatarTypeName` に一致するキー）を候補に統合（dedupe）。fixture で lookup のみの敵を検出。
6. **カメラ origin の int3 (+0x18C) 無視・読み回り**
   - 監査前: `vec3f(camPtr+0x7C)` のみ。monkfish 実測・report 66 は origin = int32[3]@+0x18C(sentinel)+float[3]@+0x7C。
   - 修正: `cam+0x7C` から 0x3F8 bytes の 1 read に統合し int3 を加算（sentinel per-component→0）。2 reads → 1 read。
   - テスト: fixture `camera origin adds int3 @+0x18C`（[3,1,5]）、W2S 検算。
7. **エンティティ変換の 2 reads/体 → 1 read/体**
   - 修正: `native+0x58` から 0x140 bytes の 1 read に統合（回転+位置小数+位置整数）。全候補の毎 tick 読み取りが半減。
8. **GObject プレースホルダを人数に計上**
   - 監査前: `spawn`/`initRecord` 直後の `CombatAvatar`（model 未解決）も `avatars++`/`enemy++` され「N players」に含まれた。
   - 修正: `modelResolved && isPtr(native)` の有効個体だけを `avatars/team/enemy/bot` に計上。未解決は `unresolved` として progress に表示。
   - テスト: fixture で unresolved=1 / 解決後 0。
9. **bone 名の別名・連結名**
   - 修正: `FACIAL_head`（実試合リグ、monkfish F）を明示別名に追加。`biped RUpperArm` のような side 連結名を正規表現で判定。
     `biped R Forearm` 等の実在名に対応。fixture は `FACIAL_head` at idx 8 で検証。
10. **`is_in_team` 未知の扱い**: `inTeamKnown=false` を status に残し、敵（白）として描画。読めない個体を味方緑に誤表示はしない。
11. **未確定値の fail-safe**: HP バーは hp と max_health の両方（または hp<=0）が取れた時のみ。名前は候補属性/`ori_name` が取れた時のみ。
    fixture では HP/チーム属性なし → HP バー非表示・`hasTeam=false`。実機の確定フィールドは依然未確認。

### 2.3 残る懸念（データチェーン）

- **実機 CPython 3.14 特有の差**: ローカル実測は 3.13.3、3.14 はヘッダからオフセットを計算して一致を確認した。3.14 実機で
  `typeMetaForType`（class dict 走査、`tp_dict`/`tp_base`/`ht_cached_keys`）と managed dict の inline values が想定どおり動くかは
  `script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}` で要確認（`py.ok`, `entities[].inTeamKnown`, `baseBot`, `boneIdx`）。
- **型 MRO の class dict 走査コスト**: 型ごとに 1 回だけだが、`CombatAvatar` の class dict は約 3,151 キー（~50 KB の read）。
  自分（PlayerCombatAvatar/PlayerAvatar、約 6,600 キー）は走査をスキップする実装にした。新規型が多数現れる試合では初回スパイクに注意。
- **`is_human_robot` は property** のため外部読みでは評価しない（型名/class bool/instance flag で判定）。実機のボットクラス名・フラグは要確認。
- **チームパレット**: チーム ID 属性が取れないため `useTeamPalette` は実質未適用。
- **骨名の網羅性**: リグによっては `FACIAL_head` 以外の別名（例: 前腕なし、肩の別名）があり得る。初回 `[KnivesESP] skeleton bones=... biped=[...]` ログで確認する。

## 3. 描画仕様（オーナー要件）

| 要件 | 実装 | 判定 |
|---|---|---|
| 細枠/コーナー（太枠でない） | `corners` 既定（`lw = 0.9 + 0.7*(1-df)`、bot は ×0.8）、`box` は細 `rect` | PASS（デモ/ fixture で `corners`/`rect` ops 確認） |
| ボーン細線＋頭丸 | 6 本の `poly`（neck-pelvis, shoulders-neck, 両腕, 両脚）+ 頭 `circle`（r=max(1.8, h*0.045)） | PASS |
| HP バー（取れれば、既定は数値なし） | 箱下 3pt、`hasHp` の時だけ。色 緑>0.5/黄>0.25/赤。数値なし。既定 `showHpBar=true` | PASS（fixture は HP 属性なしで非表示） |
| スナップラインは画面上端中央から | `line (LW/2, 0) → (cx, box.b)`、0.8pt、チーム色、フェード | PASS（fixture で全 line が x1=437,y1=0） |
| 味方=緑/敵=白/チーム色パレット | `teammateColor #30D158` / `enemyColor #FFFFFF` / `palette`（チーム ID 取得時のみ） | PASS（パレットは実質未適用、§2.3） |
| bot=細線＋半透明（非表示トグル） | `botColor`、破線 `[3,3]`、alpha×0.72、lw×0.8、`hideBots` | PASS（デモ・fixture で hideBots 検証） |
| 名前/距離テキスト既定 OFF | prefs 既定 `false`、`espSetConfig` で ON 可 | PASS |
| 端に進捗 | 論理下端左 `(8, LH−8)`、`ESP: engine OK / cam OK / pos OK / avatars ...` | PASS |
| 上部に検知人数/FPS | `(LW/2, 15)` に `N players  FPS`、内訳 `team T | enemy E | bot B` | PASS（fixture `5 players  60fps`） |
| 最大表示数/距離カット/遠いほど薄く | `maxEntities`、`maxDistance`、`alpha=1−0.6*df`、線幅フェード、画面外 margin 20% 除外、距離昇順 | PASS |
| 向き追従 | `rotation`（auto/0/90/180/270）+ カメラ aspect 補正 + 手動 prefs | PASS（写像バグは §1 で修正） |
| 色/トグルは Tweaks prefs から | `package.json` 23 prefs（switch/slider/text/choice/note）→ `pref()`/`onPrefs` | PASS（テストで prefs キー参照検査） |
| MCP `espSetConfig`/`espStatus` | グローバル関数公開、上書き・リセット・デモ | PASS |

- デモデータ: 8 体（team2/enemy5/bot1）、メモリ読みなし。ホストテストで ops 種別・64 KiB 上限（9996 B）・既定名前/距離 OFF を確認。
- 既知の見た目: 名前/距離は既定 OFF、HP バーは実機で HP 属性が取れるまで出ない。`overlay.draw(scene)` は 64 KiB 上限・
  EWMA 12 ms 超で backpressure drop（`script_status.overlay.dropped`）。

## 4. ログ軽量化・性能

### 4.1 ログ（PASS）

- **per-read ログ削除**: `jinsb_engine_read_memory` / `jinsb_engine_get_value` の `[mng] read_memory/get_value` MELog を削除
  （`MemoryEngine.m` の `MELog(` は attach `1011`、list_regions `1275`、set_value `1649`、write_memory `1675`、scan_number `1980`、
  mem_bench `2273`、engine start/stop 群のみ）。`jinsb_engine_read_fast`（mem.* / ESP）はログなし。
- **集計**: `engine_status.timings` に `readMemoryCalls/readMemoryFailures/getValueCalls/getValueFailures/fastReadCalls/fastReadFailures/fastReadBytes`
  を追加（`MemoryEngine.m` 2670-2676）。失敗カウンタは失敗経路で加算されることをコード確認。
- **MCP**: `tools/call` は既定（level<2）で成功ログなし、エラーは 1 秒 1 行＋`[suppressed N]`（`MCPCallTool` 1400-1421）。
  `jinsb_status.mcp.toolCalls/toolErrors`、`get_logs.logLevel/logDropped` を追加。
- **AppLog**: リングバッファ即時（Log タブ / `get_logs`）、ファイルは 0.35 秒バッチ（512 KiB pending 上限、drop カウント）、
  クリティカル行（`[INJ]`, `===`, `[HOOK]`, `[K]`, `[mng] WARNING`, `[mng] stop_exploit`）は即時 write + `F_FULLFSYNC`、
  `NSLog` は debug のみ、UI 通知は 4 Hz に間引き（`ViewController.m`）。終了経路（AppDelegate terminate / SIGTERM）で `app_log_flush()`。
- **loglevel**: `run_action {"action":"loglevel","level":"quiet|info|debug"|0..2}`、NSUserDefaults `log.level`、クランプ 0..2。
- 懸念: (a) critical 行が連続する起動時は 1 行ごとに fsync するため遅い（従来同等以下だが、[K] 多発時のコストは残る）。
  (b) 0.35 秒内に異常終了すると pending バッチは失われ得る（クラッシュ安全行は即時なので影響は通常ログのみ）。
  (c) `overlay.draw` 失敗ログは先頭 5 回のみ、その後 5 秒毎に 1 行（抑制あり）。

### 4.2 性能・読み取りコスト（PASS、実機計測が必要）

- 監査で削減した読み取り: カメラ **2→1 read/tick**（0x3F8 bytes）、entity 変換 **2→1 read/tick/体**（0x140 bytes）、
  `dictEntries`/`candidateCache` の定期 TTL 再走査を撤廃（dict の version/keys/values/used が変わった時だけ再走査）、
  候補の型は (value ptr, key ptr) が前回と同じなら再読しない（新規/変更エントリだけ 1 read）、class meta は型ごとに一度、
  自分 type の巨大 class dict は走査しない。
- 定常状態の読み取り概算（1 tick, 20 Hz, N=候補アバター数, D=描画対象数）:
  - 固定: カメラ 1 + genv slot 4 + space slot 6 + self slot 2 + self world 1 + dict header 2〜3 = 約 16 reads/tick。
  - アバター: 変換 1 read/tick/体（N 体）。属性再収集は 1 秒毎に 3〜5 reads/体。
  - 描画対象: 骨 local 15 reads/tick/体（D 体）＋ スケルトン再検証 ~6 reads/秒/体。
  - 例: N=10, D=5 で 約 16+10+75 = ~101 reads/tick ≈ 2,000 reads/s。socket carrier の 1 read が数十 µs とすると数十〜百 ms/s 程度。
- 懸念:
  - **骨 15 reads/描画体/tick** が最大の変動費。実機で `engine_status.timings.fastReadCalls` と `espStatus().loop.ms` を測り、
    重ければ bone window の近接読み（index の min〜max を 1 read）や `updateHz` 調整を検討する（今回は確実な修正優先で未実装）。
  - `space.entities` の version が頻繁に変わる試合では、都度 entries 配列（200〜300 件 × 16 B ≈ 3〜5 KB）を 1 read して再フィルタする。
    32 KB 級になるのは 2048 件近い時のみ。
  - 描画は 20 Hz データ更新 + WebContent の rAF 描画（60fps 目標）。`overlay.draw` は JS で JSON.stringify → 64 KiB 上限 →
    `window.__frame` 評価。send EWMA 12 ms 超で drop する backpressure あり。60fps 達成は端末・シーン依存で未計測。
  - dict 再収集（1 秒毎）で keyNameOf は key ptr キャッシュにより既知キーは read しないが、新規キーは文字列デコードが走る。

## 5. 安全性・回帰

### 5.1 読み取り専用・対象プロセス制限（修正済み）

- **書き込み API なし**: `Script.m` の `mem` オブジェクトは `jinsb_engine_read_fast` のみ使用（`u8..f64/vec3f/readBytes/readHex/readCString`、
  `engineReady/attachedPid/attachedName/pid/module/moduleBase/status`）。`set_value`/`write_memory`/`write_gate`/`pm_write` への参照なし
  （ホストテストで静的確認）。既存 MCP の write 系ツールは従来どおり（write gate 既定 OFF、スクリプトからは触れない）。
- **対象プロセスガード（追加）**: 監査前は `mem.u8(pid, addr)` に任意 pid を渡せ、`attach` されていなくても
  SpringBoard やシステムプロセスのユーザー VA を KRW 読み取りプリミティブで読める状態だった（スクリプトは MCP/ユーザーがロードするが、
  任意 JS が高権限読み取りを持つ構造）。
  - 修正: `mem_pid_is_target(pid)`（`Script.m`）を追加し、`pid > 0 && attached > 0 && pid == attached` のみ許可。
    すべての読み取り（数値 8 種・vec3f・readBytes・readHex・readCString）と `module`/`moduleBase` の先頭で検査。
    別 pid は `null`（module は `nil`/0）を返し、`jinsb_engine_read_fast` に到達しない。
  - `mem.pid(name)` はプロセス一覧照会のみでメモリを読まない。`mem.attachedPid/attachedName/engineReady/status` はメタのみ。
  - 付随修正: KnivesESP の `ensureTarget()` は `attachedPid>0 && attachedName==='Game'` のときだけ `Game` を読む。
    未 attach は `[no attached target (MCP attach Game)]`、別アプリ attach は `[attached target is <name>, not Game]` を
    progress に出し、読み取りを試みない（`mem.pid('Game')` フォールバックを廃止）。
  - 残る前提: MCP `attach` 自体は Breaker/オーナーが明示的に行う操作（変更なし）。任意のユーザーアプリを attach すればそのアプリは読めるが、
    スクリプト単体で attach やシステムプロセス参照はできない。
- **アドレス検証**: `jinsb_engine_read_fast` は `length<=1 MiB`、`address>=0x1000 && end<=0x7fffffffff`（ユーザー VA のみ）を強制。
  `readBytes` 64 KiB、`readHex` 512 KiB、`readCString` 4096 の JS 側上限あり。ホスト fixture で全 reads がユーザー VA・<=64 KiB を確認。

### 5.2 永続スクリプトエンジン（修正・確認）

- **スレッド直列化**: JS 実行・`every/after`・`onPrefs`・`script_load/eval/status/stop`・overlay 操作は `rl_tweak_queue()`
  （直列キュー）上。MCP からの制御は `script_sync_on_queue`（semaphore）で直列化。`script_stop_on_queue()` は
  タイマー cancel、`always()` 復元、`onSwitch(false)` 通知、owner 一致時の overlay `reset()`（WKWebView 破棄・owner クリア）を実施。
  hook を持たない tweak は `gTweaks` から除去後に解放され、JSContext も破棄される（KnivesESP は hook なし）。
- **`script_load`/`script_reload` のエラー処理（修正）**:
  - 監査前: `run_guarded` がトップレベルの例外を握りつぶし、`script_reload` は常に YES を返して `script_load` が `ok:true, started:true` に
    なっていた。壊れたスクリプトが active のまま残り、次回 Inject でも再失敗。
  - 修正: `reload_script_checked()` が `tw.lastError` を確認し、失敗時は壊れたインスタンスを停止して `errorOut` に返す。
    `script_load` は `ok:false` + `error` を返し、インストール済みパッケージのスイッチを OFF に戻す。
    Sources 更新（`sources_install`）も `script_reload` 失敗時にスイッチ OFF＋ログ。
  - `script_status.hooks` は `tw.keep` 全件ではなく実際の `ScriptHook` 数のみを報告するよう修正（timers/switches と分離）。
- **Sources 更新の安全な再ロード**: 実行中スクリプトは `script_reload()` で新 JSContext に差し替え、停止中なら
  `tweak_script_set_active` → `script_start`。`ready_made()` は同梱 `auto` パッケージをスイッチ OFF で自動インストールし、
  `mcp:true` のインストール済みを上書きしないことを確認。
- **スイッチ OFF / 停止**: `script_set_active(NO)` は `active=NO`・`onSwitch(false)`（overlay hide）・固定フック復元。タイマーは
  active チェックで停止し、tick が overlay を再表示することはない。`script_control_stop` は `script_stop_instance` +
  `rl_tweak_set(NO)` + 任意 uninstall。
- **認証**: MCP の Bearer / X-API-Key 認証（`MCPTokensEqual`、401 + `WWW-Authenticate: Bearer`）は変更なし。
  新規 `script_load/eval/status/stop` は `g_rl_ready` 必須（status は bridge 未準備でも ok を返すが空一覧）。
  `script_load` の `id` は `script_sanitize_id`（英数 `.-_`、100 文字、先頭 `.` 除去）と `Sources valid_id` でパス安全。
  `url` は http(s) のみ・2 MiB 上限・25 秒タイムアウト。`install:false` は Sources に保存しない。
- **既存機能の回帰**: MCP ツール 40 個（既存 36 + 新規 4）を登録一覧で確認。既存ツールの実装変更は `tools/call` ログ抑制・
  `jinsb_status`/`get_logs` のフィールド追加・`run_action` の `loglevel` 追加のみ。EspDemo/OverlayHUD/`ESPDEMO.md`/
  `TOUCH_PASSTHROUGH.md` は未変更。AppEngine 生成物は `make_app_engine.py` 再実行で差分なし（新規ヘルパは `script_` 接頭辞を避け
  ABI マクロを増やしていない）。`ViewController.m`/`AppDelegate.m` の変更はログ実装と終了時 flush のみ。`stop_exploit`/`run_exploit` は未変更。

### 5.3 残る懸念（安全・寿命）

- `script_eval` の無限ループは JSContext 側で中断できない（10 秒でタイムアウト応答するが tweak キューは塞がる）。既知の制限として文書化。
- `hook()` を使うスクリプトは停止後もパススルー用に `retired` 配列へ保持される（既存エンジンの制約、メモリは解放されない）。
  `rl_pref_changed` ハンドラは identifier 単位で追記されるため、同一 ID の多数回リロードで弱参照 nil のハンドラが残る。
- UIKit/WKWebView 操作（window 作成・subview 追加・`loadHTMLString`・`evaluateJavaScript`・`title` 読み）を
  `rl_tweak_queue()` 上で行うのは既存 EspDemo/OverlayHUD と同じ流儀だが、実機での安定性（Main Thread Checker 等）は未確認。
- 対象プロセスは attach 済み pid のみだが、MCP `read_memory`/`get_value` 等の既存メモリツールは従来どおり任意 pid 引数を受け付ける
  （MCP 認証済みクライアント向けの既存機能、変更なし）。

## 6. テスト / CI / ドキュメント

### 6.1 ホストテスト

- 実行: `node tools/test_knivesesp.js` → **79 checks PASS / 0 FAIL**（Node v24.20.0、Windows）。CI の Host tests step でも実行される。
- 既存 30 checks（レンダラ HTML/構文、デモ描画、回転 270、色/パレット/bot 非表示/距離上位 N/box スタイル、`espStatus`/`espResetConfig`/
  `onSwitch`/`onPrefs`、engine 未接続、生成物一致・prefs 参照）に加えて:
  - **CRLF 正規化**: Windows の `core.autocrlf=true` で `tweak.js` が CRLF になると生成 JSON（LF）と不一致になり誤 FAIL していたため、
    テスト側で CRLF→LF 正規化（CI の LF 環境でも同一結果）。
  - **ネイティブ静的検査**: `sc_map_device_orientation` / `sc_map_ui_orientation` の case 写像（1→0, 2→180, 3→90, 4→270）、
    `activeInterfaceOrientation` 優先・`beginGeneratingDeviceOrientationNotifications`・FBS/device/scene/last フォールバック、
    `contentInsetAdjustmentBehavior=Never`・AXUIPassiveWindow・hitTest、`Script.m` の `mem_pid_is_target` ガードと `jinsb_engine_read_fast` のみ使用・
    書き込みプリミティブ不在。
  - **renderer transform 検査**: rotation 90/270 の translate/rotate 式、canvas backing の DPR 計算、title の viewport 報告。
  - **attach 異常系**: 未 attach / 別アプリ attach で progress に理由が出て読み取りを試みないこと。
  - **合成プロセスメモリ fixture（`tools/test_knivesesp_mem.js`）**: CPython 3.14 互換レイアウトの合成ヒープ（managed dict + inline values、
    materialised split dict、compact unicode、bool/int、class dict + `tp_base` MRO）、`_PyRuntime → builtins → genv → space`、
    `/Game` カメラ（int3 込み）、`BattleRoyaleModel → IEntity wrapper → PyIEntity → native IEntity`（回転/位置小数/int3）、
    `_skeleton → poseCtx → holder → bone 配列 → binfo → name record`、`lookup_entities`、class dict bot フラグを含む
    2 リグ（16 本: `FACIAL_head` idx 8 / 18 本: idx 2）を構築し、実 `tweak.js` をモック `mem` 上で約 30 tick 実行。
    検証項目: カメラ/エンティティ int3、W2S/ボーン投影座標（頭円 x=437, y=163.8648）、箱 bbox、味方/敵/bot 分類、
    placeholders 未解決→再試行→解決、モデル差し替え、スケルトン再生成（16→18 本, head idx 8→4）、NaN ボーン破棄＋箱フォールバック、
    ゴースト除去（1.2 秒）とキャッシュ削除（3 秒）、lookup のみの敵、hideBots、シーン JSON の有限性、読み取りサイズ上限。
    fixture 実行中の `readHex` は 1,758 回 / 90,056 bytes / 最大 2,448 bytes、読み失敗・範囲外 0。

### 6.2 生成物・再現性

- `python tools/make_source.py source --inline jinsb/default_source.json` と
  `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo` を再実行し、`jinsb/default_source.json`・
  `esp-repo/repo.json`・`esp-repo/packages/com.34306.knivesesp-1.0.0.json` を更新（CI の `git diff --exit-code -- jinsb/default_source.json esp-repo` と一致）。
  注意: Windows の Python は text モードで CRLF を書くため、コミット前に LF へ正規化した（CI/Linux は LF 出力）。
- `python tools/make_app_engine.py` 再実行 → 差分なし（222 names）。
- `python -m py_compile tools/make_source.py tools/make_app_engine.py tools/mcp_smoke.py`、`node --check`、
  `git diff --check` すべて OK。
- CI ワークフロー `.github/workflows/mcp-overlay.yml` は `esp` push で起動し、生成物一致・ホストテスト・arm64e ビルド・
  fat 検証・シンボル検査・Release 更新を行う。`add_tweak.sh` は CI で毎回 ScriptCanvas assembly を再生成する。
  **`jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は ScriptCanvas.m 修正に伴い再生成が必要**（§6.4 の CI artifact から同期）。

### 6.3 ドキュメント

- `ESP.md`: §1 ファイル表、§2.1 対象プロセス制限、§2.3 向き検出（誤記訂正・検出順・新フィールド・viewport 確認）、
  §3.1 error 時の挙動と `hooks` 定義、§4.1 データ経路の修正内容、§4.2 progress、§7 ビルド記録、§8 制限・実機確認待ちを更新。
- `MCP.md`: 追加節に `script_load` 失敗時の `ok:false`/スイッチ OFF、`mem.*` の attach 済み pid 制限・サイズ上限を追記。
- `README.md`: script engine 節に orientation 順序・写像・mem 制限・`ESP_REVIEW.md` 参照を追記。
- ツール数 40（`MCPRegisterTool` 40 件）・prefs 23 キー・`engine_status.timings` キー名は実装と一致。

### 6.4 CI / Release 結果

- **最終コード commit `cea7ded`**（`esp` ブランチ、push 済み）:
  - CI run **<https://github.com/shafuneko/jinsb/actions/runs/52997664419>** — `success`（`macos-26-intel` / Xcode SDK 26.5）。
    Host tests step（生成物 `git diff --exit-code` + `node tools/test_knivesesp.js`、ログに `ALL KNIVESESP HOST TESTS PASSED`）も成功。
  - ビルド: arm64e fat、`lipo -archs: arm64e unknown(16777228,12)`、arm64 cpusubtypes `[2, 12]`（`FAT CHECK OK: arm64e + arm64e.x1`）、
    bundle id `com.shafuneko.jinsb.mcp`、シンボル検査 13 シンボル `SYMBOL CHECK OK`。
  - Release **`mcp-overlay-latest`** 更新: `jinsb-mcp-overlay-unsigned.ipa`（3,491,914 bytes）、
    SHA256 **`cb1369ac9f2071d76a2360e652ced5759b4c2c301601edf57af75ced05b9a5af`**。
    CI artifact の `ScriptCanvas_ScriptCanvas.s` はリポジトリの同期済み assembly とハッシュ一致。
- **途中 commit**:
  - `373f74e`（主要修正）: CI run <https://github.com/shafuneko/jinsb/actions/runs/52996138670> `success`、
    IPA SHA256 `4f861011f958c134a1bd58c787de477b69047eec2b205e0d7e8bc73f0f0c5ea4`（3,491,706 bytes）。
  - `ae2a45e`（ESP_REVIEW 追加＋ScriptCanvas assembly 同期＋docs）: CI run は後続 push の concurrency で置換。
  - `cea7ded`（`overlay.show` 再試行 2 秒スロットル、dict キャッシュ上限と space 変更時クリア）: 上記最終ビルド。
  - `d77a1a0`（本レポート/ESP.md のビルド記録更新のみ、コード差分なし）: CI run 52998392834 `success`。
    **同じソースでも IPA の SHA256 は再ビルド毎に変わる**（同 run の IPA SHA256 は
    `82d353702c25f45f7a2cf06b58f1c880131a6412c41543a908245994610ecf50`）。最新の IPA/SHA256 は Release ノートと
    `esp` 最新 CI run を正とする（最終コード commit は `cea7ded`）。
  - **旧 IPA（`80848aa` / SHA `68c9e1f8…`）には今回の修正は入っていない。最終 IPA は未インストール（§8 待ち）。**

## 7. 修正一覧（commit `373f74e`）

| # | ファイル | 内容 | テスト |
|---|---|---|---|
| 1 | `tweak_sources/ScriptCanvas/ScriptCanvas.m`, `jinsb/ScriptCanvas.h` | `sc_map_ui_orientation` 3→270/4→90 を 3→90/4→270 に修正。検出順 activeInterfaceOrientation → UIDevice → FBS → scene → last、`beginGeneratingDeviceOrientationNotifications`、statusBar 除外、`activeInterfaceOrientation`/`fbsOrientation` 報告、source 名。 | 静的検査（host） |
| 2 | `source/tweaks/KnivesESP/tweak.js` | model 型検証（BattleRoyaleModel）＋再試行＋差し替え再解決、属性スロット 1 秒毎再収集、dict キャッシュ TTL 撤廃＋型の安全な再利用、カメラ 1 read＋int3、entity 1 read＋int3、骨格チェーン再検証・再生成再解決・NaN 拒否・失敗再試行、`FACIAL_head`/連結名、`lookup_entities` 索引、class dict MRO の bot フラグ、プレースホルダ非計上＋`unresolved`、ゴースト 1.2 秒、`is_in_team` 未知フラグ、`ensureTarget` の attach 検証 | 合成 fixture ホストテスト |
| 3 | `jinsb/Script.m` | `mem_pid_is_target` による attach 済み pid 限定（全 read/module）、`reload_script_checked` の評価エラー検出と失敗時停止、`script_load` の `ok:false`/スイッチ OFF、`script_status.hooks` の実 hook 数化 | 静的検査＋CI ビルド |
| 4 | `jinsb/Sources.m` | Sources 更新で `script_reload` 失敗時にスイッチ OFF＋ログ | コード確認 |
| 5 | `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js` | 79 checks（静的検査・fixture・CRLF 正規化） | `node tools/test_knivesesp.js` PASS |
| 6 | `jinsb/default_source.json`, `esp-repo/*` | 上記 tweak.js 反映の再生成 | テスト内一致検査 PASS |
| 7 | `ESP.md`, `MCP.md`, `README.md`, `ESP_REVIEW.md` | 監査結果・仕様修正・実機確認待ちの記載 | 目視/整合確認 |
| 8 | `source/tweaks/KnivesESP/tweak.js`, 生成物（commit `cea7ded`） | `overlay.show()` 失敗時の再試行を 2 秒に 1 回へ制限（未 Inject/WebKit 無しで 20Hz ログ連投を防止）。`dictScanCache` 256 件・`candidateCache` 128 件で最古を追い出し、space 変更時に `dictScanCache`/`keyNameCache` もクリアして長期試合の JS ヒープ増加を抑制 | `node tools/test_knivesesp.js` 79 checks PASS（CI run 52997664419） |

## 8. 実機確認待ちチェックリスト（オーナー帰宅後・Breaker 向け）

前提: 新 IPA（`esp` 先端の CI ビルド、Release `mcp-overlay-latest`）を署名・インストール。KRW セッションは Breaker が `run_exploit`、
`attach` は **必ず pid が `Game`** であること（別プロセス attach 中は KnivesESP が読み取りを拒否し progress に理由を出す）。

1. **向き・viewport**
   - Inject → KnivesESP を ON（`set_tweak {"name":"com.34306.knivesesp","enabled":true}` または Tweaks タブ）。
   - `script_eval {"name":"com.34306.knivesesp","code":"espStatus().orientation"}` → 横持ち（home button 右）で
     `rotation=90`, `source="active"` または `"device"`, `device=3`, `lastOrientation.activeInterfaceOrientation=3` を期待。
   - `script_status` の `overlay.viewport` → `innerWidth=402, innerHeight=874, dpr=3, visualViewportOffsetTop=0, Left=0,
     visualViewportHeight=874` を期待（ズレる場合は safe-area の再確認）。
   - `espSetConfig({demo:true})` でデモ 8 体を表示し、raw スクリーンショット（1206×2622）と比較:
     論理上端中央のスナップ起点 (437,0) → portrait (402,437) → raw (1206,1311)。箱・骨・文字が正立 landscape で
     1.0 倍（旧 EspDemo のような縦 1.1234 倍ストレッチでない）ことを確認。
   - 手動 `espSetConfig({rotation:'270'})` / `rotation:'0'` で向きを強制できること（左右反転の切り分け）。
   - 端末を机に置く（FaceUp）／ホームボタン左で `source` と `rotation` がどうなるか記録（`activeInterfaceOrientation` が効くか）。
2. **実試合（通常戦）**
   - `script_eval espStatus()` → `py.ok=true`, `cam.valid`, `stats`（team/enemy/bot/unresolved/pending）,
     `entities[]` の `type`, `isInTeam`, `inTeamKnown`, `baseBot`, `modelResolved`, `boneCount`, `boneIdx`, `world`, `dist` を確認。
   - プレースホルダ（model が GObject の個体）が `unresolved` に数えられ、人数・描画に混じらないこと。時間経過で解決するか確認。
   - 味方=緑、敵=白、ロボット=黄破線＋半透明、`hideBots` で消えること、`showTeam` で味方非表示。
   - 近距離の直立キャラで箱・頭丸・骨・スナップがスクリーンショットに一致するか（monkfish F の未確認項目と同じ）。
   - しゃがみ/ダウン/伏せで箱が骨格 bbox に追従するか、スケルトン再生成（モデル切替/復活）後に崩れないか。
   - HP バー・名前・チームパレットは確定フィールド未発見のため既定では出ない見込み。出る場合は `ori_name` 等の取得状況を記録。
   - ロビー/HallSpace で 0 体・progress 正常（`avatars ?` や 0）、ゲーム終了後に `py`/`self` が毎秒再解決ループにならないこと。
3. **ログ・性能**
   - 既定 info で `get_logs` に `[mng] read_memory` / `[mng] get_value` / 成功 `tools/call` が出ないこと。
     `run_action {"action":"loglevel","level":"debug"}` で出るようになり、info に戻せること。
   - `engine_status.timings.fastReadCalls/fastReadBytes/fastReadFailures` が増えること、`jinsb_status.log` の level/dropped/pending、
     `get_logs {"file":"jinsb_log.txt"}` に 0.35 秒バッチで書かれていること、Log タブが更新されること。
   - `espStatus().loop`（loop fps/ms）、`script_status.overlay.fps` / `draw_ms` / `ops` / `dropped` / `send_ewma_ms` を実測。
     重い場合は `espSetConfig({updateHz:10})` や `showBones:false` と比較。`fastReadCalls` の伸びも記録。
   - 6 体以上同時表示で 64 KiB 上限・backpressure drop が出ないか（`dropped` カウンタ）。
4. **安全・ライフサイクル**
   - `script_eval {"name":"com.34306.knivesesp","code":"mem.u64(1, 0x100000)"}` → `null`（別 pid は読めない）。
   - `script_eval {"code":"mem.attachedName()"}`、`mem.module('Game')` が attach 済み Game でのみ非 null。
   - 未 attach 状態（`stop_exploit` 後など）で KnivesESP が `[no attached target ...]` を出し、読み取り失敗を起こさないこと。
   - `script_stop {"name":"com.34306.knivesesp"}` → overlay が消え、スイッチ OFF、タイマー停止。
     `set_tweak enabled:false` → overlay hide（タイマー休止）、`enabled:true` で再表示。
   - `script_load` に壊れた JS（例 `{"source":"function (","enabled":true}`）→ `ok:false` + エラーメッセージ、スイッチ OFF、overlay 残留なし。
   - Sources 更新（esp-repo）で実行中 KnivesESP が新 JSContext に安全に差し替わること（overlay が一旦リセット→再表示、タイマー 1 本）。
   - EspDemo / MCP HUD / 既存 HUD ツール / touch pass-through（`script_status.overlay.window` の `hitTestNil` 等）/
     `Stop KRW`（`[K] persistent KRW session closed (krw_deinit=0...)`）の回帰確認。
   - MCP 401（Bearer なし/誤り）と既存ツール（`jinsb_status`, `list_tweaks`, `read_memory`）の回帰。
5. **Kill/restart 耐性**
   - ゲーム再起動 → Breaker が再 attach → KnivesESP が 2 秒以内に `attachedPid` を追従し base 再解決（progress OK になる）。
   - jinsb 再起動（Attach 前）→ KnivesESP は自動起動しない（スイッチ永続値が ON なら script_start_all で起動、OFF ならしない）。
     実機でスイッチ状態の永続化を確認。

## 9. 残リスク・未解決（まとめ）

1. **実機未検証**: 新 IPA の実機動作（viewport、向き、実試合描画、骨名、HP/名前、性能、thread 安定性）はすべて §8 待ち。
2. **新 IPA のビルド/署名**: 旧 IPA（SHA 68c9e1f8…）には今回の修正は入っていない。Release `mcp-overlay-latest` の
   最新 IPA（最終コード commit `cea7ded` 以降。ビルド毎に SHA256 は変わるため Release ノートの値を確認）を
   署名・再インストールする必要がある（未署名 IPA のため署名ツール必須）。
3. **`ScriptCanvas_ScriptCanvas.s`**: `ae2a45e` で CI artifact と同期済み（CI run 52997664419 の再生成物とも一致確認）。
   CI は毎回 `add_tweak.sh` で再生成してビルドする。
4. **性能**: 骨 15 reads/描画体/tick と dict 更新時再走査は実機計測で必要なら更にバッチ化する。
5. **スクリプトエンジン既存制約**: eval 無限ループ非中断、retired hook 保持、prefs ハンドラ蓄積、UIKit の tweak queue 実行。
6. **HP/名前/チーム ID**: 実機確定フィールド待ち（best-effort・fail-safe 実装済み）。
