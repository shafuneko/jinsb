# ESP 修正第2弾 — ScriptCanvas バックプレッシャー恒久修正・スケルトン解決・asiocore property 統合

- 対象: `shafuneko/jinsb` ブランチ `esp`（ベース `ef37306`、上流 2.2.1 マージ済み）
- 実機テスト（iPhone17 iOS 27.2.1 / Game、2026-12-31〜2027-01-01）で確認された P0 と骨格/HP/名前の問題を、
  実機に依存せずコード・ホストテスト・CI で修正したもの。
- 関連: [ESP.md](ESP.md) / [ESP_REVIEW.md](ESP_REVIEW.md) / [ESP_UPSTREAM_MERGE.md](ESP_UPSTREAM_MERGE.md)

## 0. 結論サマリ

| 項目 | 変更 | 状態 |
|---|---|---|
| P0 ScriptCanvas バックプレッシャー | 閾値 12→80ms、drop ごとに EWMA 減衰、0.75s ごとに probe 送信を許可、hide/show/reset/loadHTML で EWMA/統計リセット、`script_status.overlay` に診断フィールド追加 | 一時停止（永久 drop）不能に。ホストテストで状態機械を検証 |
| スケルトン取得 | native IEntity のコンポーネント配列（`+0xa1` → `comps[idx]`、`comps=+0x40`）を優先し `_skeleton` 属性をフォールバック。vptr/chain を共通検証し、biped Pelvis/Neck/Spine を持つリグを選択（小さい別コンポーネントを弾く。他スロットも走査） | fixture で comp / attr / comp-scan を検証 |
| 頭ボーン | `biped head` / `facial_head` / `*head*` をスコア優先探索。無い場合は neck local + 0.22m（モデル空間 +Y）を `R_entity` で変換して頭位置を推定し頭丸・box 上端に使用 | 頭なし 23 ボーン rig で検証 |
| HP / 名前 / faction | asiocore property chain（E+0x20→ds→shared→P1→V/P2→P3→hash map→16B slot）から `health`/`max_health`/`faction`/`name`/`role_id`/`head_url`/`ai_config_name`/`is_dying` を読む。HP は毎 tick 再読、名前は `showNames` ON 時のみ描画（既定 OFF）、faction は `>=0` のときチーム id/パレットキー | fixture で short/long libc++ 文字列・UTF-8・tag 0/1/2/5・fail-safe を検証 |
| JS 応急自動復旧 | 実機に v1.0.1/v1.0.2 として `script_load` されていた復旧ロジック（draw 3 連続失敗 / 1.5s 成功なし / rot stale → `overlay.reset(); overlay.show()`）をリポジトリ版 `tweak.js` に整理して統合。状態ログは 1s→5s、復旧ログは 5s rate-limit、復旧後 1.2s 描画停止 | fixture で復旧・pause・stale rot・ログ間引きを検証 |
| v1.0.5 統合（§3.5） | 実機検証済み `%TEMP%\tweak_hotfix5.js` の差分をリポジトリ版にマージ（任意 `*Model`、`space.robots`、`_skeleton` NoneType、HP 250ms、色/thin style/updateHz 30、prefs defaults）。`package.json` version 1.0.5 | fixture/デモテストで検証 |
| ホストテスト | `node tools/test_knivesesp.js` **130 checks PASS**（旧 79 checks + 追加） | ローカル PASS、CI でも実行 |
| 生成物 | `tools/make_source.py` で `jinsb/default_source.json` と `esp-repo/` を再生成（v1.0.5）。`make_app_engine.py` は差分なし | CI の差分チェック PASS |

## 1. P0: ScriptCanvas バックプレッシャー恒久修正（`tweak_sources/ScriptCanvas/ScriptCanvas.m`）

### 1.1 原因
旧実装は `gPushes > 5 && gSendEwmaMs > 12.0` で `script_canvas_draw_json` を drop していた。実機では
`evaluateJavaScript` の実測が 16〜24ms にスパイクするため一度 EWMA が 12ms を超えると、以降は send されず
EWMA が更新されないまま**全 push が永久に drop**される（deadlock）。HUD は初期シーン（縦 rot=0）のまま固まった。

### 1.2 修正
- `SC_MAX_EWMA_MS` を **12.0 → 80.0ms** に変更（通常の 20Hz・数百 ops は ~0.5ms、80ms は本当に詰まった時だけ）。
- `SC_PROBE_INTERVAL_S = 0.75`：EWMA が閾値超えでも、最後の送信から 0.75s 経過したら probe 送信を許可する。
- `SC_DROP_DECAY = 0.5`：drop のたびに EWMA を減衰させる（`gSendEwmaMs *= SC_DROP_DECAY`）。これにより
  EWMA は放置されず閾値を下回り、次の送信が可能になる（lift 不能な drop は存在しない）。
- `gLastSendAt` / `gLastSendMs` / `gLastDropAt` / `gLastDropReason` / `gBackpressured` / `gProbeSends` /
  `gBackpressureDrops` を追加。`CACurrentMediaTime()` で最終送信・drop 時刻を記録。
- `sc_reset_backpressure(BOOL counters)` を追加し、以下で EWMA/バックプレッシャー状態をリセット:
  - `script_canvas_hide()` / `script_canvas_show()`（未表示からの表示時）/ `script_canvas_reset()`（カウンタも含む）
  - `sc_teardown_webview()` / `sc_setup_webview()`（新しい WKWebView 作成時、カウンタも含む）
  - `script_canvas_load_html()`（再ロード時、カウンタも含む）
- `script_canvas_status()` の `overlay` に追加:
  `last_send_ms`, `last_send_age_ms`, `last_drop_age_ms`, `last_drop_reason`, `backpressured`, `probe_sends`,
  `backpressure_drops`, `max_ewma_ms`, `probe_interval_ms`（既存の `pushes`, `dropped`, `send_ewma_ms`,
  `last_scene_bytes` は維持）。
- `jinsb/ScriptCanvas.h` のコメントにも仕様を追記。

### 1.3 ホストテスト
- 定数（閾値 >=60ms、probe 0.5〜1.0s、decay 0<d<1）と実装（probe 条件、`gSendEwmaMs *= SC_DROP_DECAY`、
  hide/show/reset/teardown/loadHTML の `sc_reset_backpressure` 呼び出し、status フィールド）を静的検証。
- ネイティブ状態機械のシミュレーション: 20Hz で 24ms スパイクを 200 回 → drop 0 回。200ms スパイクでも
  sent > 100 かつ最大送信間隔 <= probe 間隔+1 tick（永久停止しない）を検証。

## 2. スケルトン / 骨名解決（`source/tweaks/KnivesESP/tweak.js`）

### 2.1 取得経路
- 優先: native `IEntity` のコンポーネント配列。`comps = u64(entity + 0x40)`、`b = u8(entity + 0xa1)` が
  `b & 0x80` のとき `comps[b & 0x7f]` が SkeletonComponent（live 実測 `0x81` → `comps[1]`）。
- フォールバック: `BattleRoyaleModel` の `_skeleton` 属性（ActorComponent wrapper → +0x20 PyActorComponent
  → +0x18 native）。
- さらに、`entity + 0xa0..0xaf` の 16 個の signed slot byte（`0x80|idx`）から他のコンポーネントも走査し、
  より良いスケルトンがあれば採用する（`skeletonSource`: `comp` / `attr` / `comp-scan`）。
- 共通検証 `skeletonChainFor(skel)`: vptr が `/Game` 内（既知 RVA `0x5AA6980` は tie-break で優遇）、
  `+0xD0 poseCtx` → `+0xA8 holder` → `+0x10/+0x18 begin/end`、`(end-begin) % 0xA0 == 0`、
  count 4〜512。
- 選択 `chooseSkeletonNative`: 各候補の骨名を binfo0 キャッシュ付きで解析し、
  **biped Pelvis / Neck / Spine を含む major リグ**を最優先。次に骨名スコア（head/neck/pelvis/spine/…）、
  既知 vptr、bone 数。count が小さい別コンポーネント（実測 57〜92 本の個体）は major でなく弾かれる。
  `biped Pelvis/Neck/Spine` が無い場合は従来の count/chain 妥当性でフォールバック。
- 1 秒ごとの `validateSkeleton` で候補ポインタ（`_skeleton` wrapper / entity comp / +0xa1）の変化と
  begin/count の変化を検出し、再解決する（スケルトン再生成対応）。

### 2.2 頭ボーンと頭位置推定
- `headBoneScore` で `biped head`(0) → `facial_head` / `biped_head` / `head`(1) → token `head`(2) →
  部分一致(3)。IK/socket/attach/weapon/fx を含む補助ボーンは除外。
- 頭ボーンが無いリグ（実測: 334 bones で `biped Head` なし、`biped Neck` まで。オーナーのコスチューム個体）は、
  **neck の local 座標 + 0.22m（モデル空間 +Y）**を `boneWorld(rec.rot, rec.world, headLocal)` で変換し、
  W2S で投影した点を `screen[0]`（頭丸・box 上端）に使う。`headApprox` フラグを `espStatus()` /
  `drawnItems` に出す。伏せ・しゃがみでも local +Y はエンティティ回転に追従する。
- ボックスは従来どおり 15 関節（頭 + 両腕/両脚/骨盤/首）の投影 2D bbox。頭が合成された場合も bbox に含む。

### 2.3 ホストテスト（fixture）
- 既存: `FACIAL_head` 別名（16 本リグ index 8）、別リグ index 2（18 本）、再生成、NaN 拒否、box 投影。
- 新規:
  - entity component 優先（23 本・頭なしリグ vs 6 本の小さい `_skeleton` 属性）→ `boneCount=23`,
    `skeletonSource='comp'`, `boneIdx.head=-1`, `boneIdx.neck=8`。
  - 頭合成: `headApprox=true`、頭丸が期待論理座標 (437, 167.82) に投影、box が頭〜足を包含。
  - 頭ありリグは `headApprox=false`。
  - コンポーネント無し/無効時は `_skeleton` 属性へフォールバック（`skeletonSource='attr'`）。
  - `+0xa1` が小さい別コンポーネントを指す場合、他スロット走査で正しい biped リグを発見
    （`skeletonSource='comp-scan'`）。

## 3. HP・名前・チーム/陣営の asiocore property 統合

Worker H のオフライン解析（`knivesout-ios/dolphin/reports/worker-h-hp-name-team-external-read.md` /
`scripts/worker_h/knivesesp_props_patch.js`）を `tweak.js` に統合した。すべて read-only。

### 3.1 チェーン
```
E+0x20 -> ds -> ds+0x20 -> shared -> shared+0x10 -> P1
P1+0x18 -> V (area_map_custom_fix_props_simple: +0x18 slot array 16B, +0x20 end)
P1+0x00 -> P2 -> P2+0x20 -> P3 (area_prop_index_obj::props_type; vptr RVA 0x5A712E0)
P3+0x10 buckets / +0x18 nbuckets / +0x28 count (== slots)
map node (32B): next, hash, key(PyUnicode*), prop_info*
prop_info: +0x00 u32 slot, +0x04 flags, +0x30 type_desc (+0x08 declared tag)
slot (16B): +0x00 payload, +0x08 runtime tag (0 int64/bool, 1 double, 2/5 libc++ std::string*, 3/4 PyObject*)
```
- libc++ `std::string` は short (data at p, size at p+0x17) / long (data=p[0], size=p[8], bit7 at p+0x17) の両形式と
  UTF-8 をデコード（`propCppStringAt`）。tag 2/5 の payload を PyUnicode として読まない。
- クラス map は P3 ポインタごとに 1 回走査して wanted 名（15 個）だけキャッシュ（`PROP_CLASS_MAPS`、最大 16 class、
  失敗は 5 秒 TTL）。`PROP_WANT`: health/max_health/faction/name/role_id/head_url/ai_config_name/is_player_teammate/
  is_dying/overlord_health/fhe_dying_health/buff_add_health/combat_team_proxy/cc_team_channel/team_stage。
- `PROP_STATS`: `mapBuilds, mapFails, chainFails, slotReads, healthReads, healthFails, classMaps`。

### 3.2 統合内容
- `initRecord`: `propChain, propMapOk, propMapNames, propHealth, propMaxHealth, propName, faction, teamFromFaction, roleId, headUrl, isDying`。
- `entityStaticUpdate`（1 秒毎）: 旧 instance-dict 候補（`name/player_name/nickname/team/team_id/faction/health/hp/max_health/max_hp`）の
  読みを削除し `entityPropsUpdate(rec, now)` を呼ぶ。`is_in_team` / `ori_name` / `model` / robot flag は従来どおり。
- `updateEntities`（毎 tick）: `refreshEntityHealth(rec)` が `entityReadHealth` で health/max_health の 2 slot を再読し、
  `rec.hp` / `rec.hasHp` / `rec.alive` を更新（HP バーへ即時反映）。chain/map 未準備なら null で fail-safe。
- `name`: property `name` → 空なら `ai_config_name` → 空なら instance dict `ori_name`。描画は既存どおり
  `showNames` ON の時のみ（既定 OFF）。
- `faction`: `>= 0` のとき `hasTeam=true, team=faction, teamFromFaction=true`（`useTeamPalette` のパレットキーと
  `teamId` に使用）。`-1` は未設定（fail-safe）。味方/敵判定は従来の `is_in_team` を維持。
- `role_id` / `head_url` / `is_dying` を `rec` に保持し status に出す。取得不能時は `-1` / 空文字 / `false`。
- `resetAllCaches()` で `PROP_CLASS_MAPS` をクリア（Game 再起動・target 変更時）。

### 3.3 `buildStatus()` / `espStatus()` 追加フィールド
- 各 entity: `propChainOk, propMapOk, propName, faction, propHealth, propMaxHealth, roleId, headUrl, isDying`,
  `skeletonSource, headApprox`（加えて既存 `boneCount, boneIdx, hasHp, hp, name, oriName, ...`）。
- トップレベル: `propStats`（上記スナップショット）、`draw`（`failStreak, lastOkAgeMs, recoverCount, lastRecoverWhy,
  lastRecoverAgeMs, pausedUntilAgeMs`）。
- `script_status.overlay` 側は §1.2 の backpressure フィールドを参照。

### 3.4 ホストテスト（fixture）
- `propResolveChain` / `propClassMap`（3 bucket の open chaining、slot 順を map 挿入順と別にした 8 props）/
  `propReadSlot` の tag 0/1/2/5 を合成メモリで検証。
- `health=75, max=100` → `hp=0.75`, `propHealth=75`, `propMaxHealth=100`（tag1 double）。
- `name='EnemyOne'`（short SSO）、`mate1` は 24 バイト超の日本語名（long 形式 + UTF-8）を完全一致でデコード。
- `ai_config_name`（tag5）フォールバック、`role_id`/`head_url`/`is_dying`。
- `faction=2` → `teamId=2`, `hasTeam=true`、`useTeamPalette` で `palette[2]=#FF9F0A` が描画色になる。`faction=-1` は未設定。
- チェーン無し個体は `propChainOk=false, propMapOk=false, propHealth=-1, propMaxHealth=-1, faction=-1, roleId='', headUrl=''`。
- 名前は `showNames` OFF で描画されず、ON で描画される。
- HP slot を 25/50 に書き換え、1 tick（50ms）だけで `hp=0.5` に更新されることを確認（1 秒 static 待ち不要）。
- 読み出しは全件 user VA 内・<=64KiB・失敗 0 を維持。

## 3.5 v1.0.5 追加統合（`tweak_hotfix5.js` のリポジトリ同期）

実機で `script_load` 検証済みの `%TEMP%\tweak_hotfix5.js`（103,612 bytes、`node --check` 済み）の差分を、
リポジトリ版 `tweak.js` に差分マージした（ネイティブ `ScriptCanvas.m` の恒久修正は不変）。
hotfix5 は v1.0.2 の一部（スケルトン候補スキャン/頭ボーン優先度、property の fail-safe 診断、5 秒ログ間引き等）を
含まないブランチから派生していたため、hotfix5 の実機必要差分を取り込みつつ v1.0.2 の強化も維持している。
`package.json` は **version 1.0.5**、prefs defaults を更新した。

1. **任意の `*Model` を受理（DeathMatchModel 等）**
   - `isSupportedModelType(tn) = !!tn && tn !== 'GObject' && tn !== 'NoneType' && tn !== 'None' && tn.indexOf('Model') >= 0`。
   - `updateSelf()` と `entityResolveModel()` の `BattleRoyaleModel` 固定判定を置換。
   - 実機のデスマッチ `DeathMatchModel` が全員 unresolved になる問題を解消（fixture: `DeathMatchModel` avatar が
     `modelResolved=true` / skeleton 解決を検証）。
2. **`space.robots` 列挙 + `HelenBattleRoyaleModel` ボット対応**
   - `SPACE_ATTRS` / `spaceState.robotsDict`（初期化・reset・`readGenvPointers` の space 変化時）/ `updateSpace()` に `robots` を追加。
   - `gatherCandidates()` で `space.robots` を最大 256 件走査して avatars/entities/lookup に統合。
   - `espStatus().py.robotsDictEntries` を追加。`HelenBattleRoyaleModel` は任意 `*Model` 対応で解決。
   - fixture: entities/lookup には存在せず `space.robots` にだけ居る `HelenBattleRoyaleRobot` が bot として
     検出・描画され、`boneCount=18` / `skeletonSource='comp'` / `robotsDictEntries=1` を検証。
3. **スケルトン（DeathMatchModel の `_skeleton=NoneType` 対応）**
   - entity コンポーネント（`comps[byte(entity+0xa1)&0x7f]`）優先＋`_skeleton` フォールバックは v1.0.2 実装を維持し、
     `resolveNativeFromWrapper()` で `NoneType` / `None` / `GObject` を明示的に弾くようにした
     （`_skeleton` が Python `None` でも wrapper として追わず、entity component の skeleton を使う）。
   - fixture: `_skeleton=NoneType` の `DeathMatchModel` / `HelenBattleRoyaleModel` で component skeleton が使われることを検証。
   - 頭ボーン無し個体の neck + 0.22m 推定（`headApprox`）は既存テストどおり。
4. **asiocore property 読み**
   - `propClassMap.ok` を `!!(names['health'] || names['name'] || names['max_health'])` に緩和（v1.0.5 と同じ）。
   - P3 vtable 検証を hotfix5 と同じ `if (BASE && isPtr(vt) && (vt - BASE) !== 0x5A712E0) return null;` に合わせた。
   - HP 再読を **250ms ごと**にスロットル（`lastHealthRead`、`now - lastRead > 250`）。fixture で「40ms 内は追加読みなし」
     「25/50 への変更が 250ms 以内に hp=0.5 として反映」を検証。
   - 名前（short/long libc++ UTF-8）、`ai_config_name` fallback、faction、role_id/head_url/is_dying、fail-safe は v1.0.2 の検証を維持。
5. **色**
   - 味方は常に `teammateColor`（既定 `#30D158` 緑）。`useTeamPalette` は敵チームのみに適用。
   - bot 既定色を `#FFD60A` → **`#FF2D95`**（破線 `[3,3]`、半透明 0.72）。`CONFIG_DEFAULTS` と `loadConfig` の
     fallback、`package.json` の `botColor` default を更新。
   - `palette` default から緑を除外: `#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#64D2FF,#BF5AF2,#5AC8FA`（`package.json` も同じ）。
   - fixture/デモで「味方緑・bot ピンク破線・敵白/palette」「useTeamPalette ON でも味方は緑」を検証。
6. **細いスタイル**
   - 枠線 `lw = 0.55 + 0.35 * (1 - df)`、コーナー `len = max(4, min(w*0.22, h*0.10))`。
   - スナップライン `alpha 0.30` / `lw 0.5`。
   - 骨 `alpha 0.58` / `lw = max(0.45, lw*0.75)`。
   - HP バー fill `h = 2`（背景は従来の `h = 3`）。`boxStyle` / `showBones` 等のトグルは維持。
   - fixture/デモで各値域（corner lw 0.55〜0.9 と len、snap 0.5pt/alpha<=0.30、骨 alpha<=0.58/lw<=0.75、HP fill 2pt）を検証。
7. **更新レート**
   - `CONFIG_DEFAULTS.updateHz` / `loadConfig` fallback / `scheduleTimer()` fallback を **30** に変更（clamp 5..60）。
   - `package.json` の `updateHz` default を 30 に更新。fixture/デモで `config.updateHz === 30` を検証。
8. **復旧**
   - v1.0.1 自動復旧（draw 3 連続失敗 / 1.5s 成功なし / rot stale → `overlay.reset(); overlay.show()`）、
     復旧後 1.2 秒の描画停止、復旧 rate-limit は維持。
   - ログは v1.0.2 の 5 秒間引き（定期 status）＋復旧ログ 5 秒 rate-limit を維持（fixture で検証）。
9. **ホストテスト**
   - `node tools/test_knivesesp.js` **130 checks PASS**（v1.0.2 時点 116 から 14 checks 追加）。
   - 追加: v1.0.5 defaults/prefs、色（味方緑・bot ピンク・palette 緑なし・敵のみ palette）、細いスタイル、
     HP 250ms スロットル、`DeathMatchModel`、`space.robots` + `HelenBattleRoyaleModel` bot、`_skeleton=NoneType`。

## 4. JS 応急自動復旧の統合（v1.0.1/v1.0.2 → リポジトリ v1.0.2）

実機で `script_load` された v1.0.1（自動復旧）と 02:18 の hotfix2（スケルトン/property 暫定版）の内容を、
重複を整理してリポジトリ版 `tweak.js`（`package.json` version `1.0.2`）へ取り込んだ。

- `recoverOverlay(now, why)`:
  - 発火条件: `overlay.draw` が **3 回連続失敗**、または表示中に **1.5 秒成功なし**、または
    `overlay.status().titleSeen && renderRotation !== rotationState.rot` が **1.5 秒持続**。
  - 動作: `overlay.reset(); overlay.show();`、`recoverPauseUntil = now + 1200`（新 WebView ロード中は描画停止）、
    `recoverCount++`, `lastRecoverWhy` 記録。
  - 復旧自体は最短 1.5 秒間隔。復旧ログ `[KnivesESP] overlay recovered #N (reason)` は 5 秒に 1 回に制限。
- ネイティブ恒久修正後は通常発火しない（スパイクで WebView 再生成・ちらつきが起きない）。WebView が本当に
  固まった場合の最後の保険として残す。
- 定期ステータスログを **1 秒 → 5 秒** に間引き（`STATUS_LOG_INTERVAL_MS=5000`）。`draw` 失敗ログも 5 秒間隔。
  tick error ログは 2 秒間隔のまま。復旧回数・propMap 統計をログに追加。
- 描画要件は不変: 細枠/コーナー、ボーン、頭丸、HP バー、上中央スナップ、味方緑/敵白/チーム色、bot 破線半透明、
  名前/距離既定 OFF、端に進捗、上部人数/FPS。stats とゲーム UI の重なりは優先度低のため今回は未変更。

## 5. テスト結果（ローカル）

```
$ node --check source/tweaks/KnivesESP/tweak.js     # OK
$ node tools/test_knivesesp.js
PASS 116 / FAIL 0
ALL KNIVESESP HOST TESTS PASSED
```
- `tools/test_knivesesp.js`: 130 checks（旧 79 + v1.0.2/v1.0.5 追加）。
- 追加テスト: renderer HTML（既存）、demo 描画（既存）、ScriptCanvas 向き（既存）、**ScriptCanvas backpressure 静的解釈 + 状態機械シミュレーション**、
  mem binding（既存）、**asiocore property chain / HP / 名前 / faction / fail-safe / 毎 tick HP**、
  **skeleton component 優先 / 他スロット走査 / _skeleton fallback / 頭なし rig の頭合成**、
  **JS overlay 復旧（draw 3 連続失敗・pause・stale rot・5 秒ログ）**、
  **v1.0.5: 任意 *Model / space.robots / HelenBattleRoyaleModel / _skeleton=NoneType / HP 250ms / 色・palette / thin style / defaults・prefs**。
- 生成物: `python tools/make_source.py source --inline jinsb/default_source.json` と
  `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo` を実行。
  `esp-repo/packages/com.34306.knivesesp-1.0.0.json` は `-1.0.2.json` に置換。

## 6. CI / Release / IPA

- コード commit: `b74c39c128ddabd745d7877973f7f4bf0391bda7`（`esp`、ベース `ef37306`）
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53009566402>（`success`、2m21s、`macos-26-intel` / Xcode SDK 26.5）
  - `Generate built-in source and tweak assembly` / `Host tests (generated sources, KnivesESP script, renderer HTML)` 通過
    （生成物差分なし、`node tools/test_knivesesp.js` 116 checks PASS）
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `b74c39c` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,613,030 bytes**
  - SHA256: **`10a46561aeeee8ec02da0f76daf993614b17aa18fe1d015f489722366ccc933a`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 156,668 bytes（SHA256 `6df5e9f1345d5ddf3bb071a044e4054e348b20293b17f5aeb6772ffec5baad84`）
- CI artifact の生成 assembly を同期:
  - `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` を CI 生成物（322,933 bytes）に更新。
  - `OverlayHUD_OverlayHUD.s` / `EspDemo_EspDemo.s` / `ScriptCanvas_ScriptCanvasHtml.s` はリポジトリと完全一致（SHA256 同一）を確認。
  - この assembly 同期と本レポート/ESP.md の最終値追記は `[skip ci]` のドキュメントコミットで行う（コード・ビルド内容は
    `b74c39c` の CI run と同一。IPA は非決定的のため再ビルドしない）。

### v1.0.5 統合ビルド（2027-01-01）

- コード commit: `8e18660d4bc74865d10b1ff385cca5ca674543df`（`esp`、ベース `b74c39c` / `d9ec56a`）
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53011336046>（`success`、2m10s、`macos-26-intel` / Xcode SDK 26.5）
  - `Generate built-in source and tweak assembly` / `Host tests` 通過（生成物差分なし、`node tools/test_knivesesp.js` **130 checks PASS**）
  - `Package and verify unsigned fat IPA`: `FAT CHECK OK: arm64e + arm64e.x1`、`SYMBOL CHECK OK`
- Release **`mcp-overlay-latest`** 更新済み（ノートにビルド元 `8e18660` を記載）:
  - `jinsb-mcp-overlay-unsigned.ipa`: **3,613,658 bytes**
  - SHA256: **`328416e78ed5329e2d717ebce4b310e7fad833971c8e616afd0a6b76fabbdc06`**
  - fat `arm64e + arm64e.x1`（cpusubtypes `[2, 12]`）、bundle id `com.shafuneko.jinsb.mcp`
  - `generated-tweaks.tar.gz`: 156,671 bytes（SHA256 `002110d8a96a0cf09c45b8f79076bc1fd156bb444bf16b3757dd92eb60a6bf27`）
- CI artifact の生成 assembly（`OverlayHUD` / `EspDemo` / `ScriptCanvas` / `ScriptCanvasHtml`）はすべてリポジトリと
  SHA256 一致を確認（ネイティブ ScriptCanvas 修正は不変のため追加同期不要）。

## 7. 実機確認手順（Breaker 向け）

前提: 新 IPA を署名・インストールし、MCP で `run_exploit` → `attach`（Game）→ `set_tweak com.34306.knivesesp true`。
**本修正は read-only のみ**。実機 MCP は Breaker が検証する。

1. **ScriptCanvas バックプレッシャー（P0 回帰確認）**
   - `script_status` の `overlay` を見る: `max_ewma_ms` が 80、`probe_interval_ms` が 750、`backpressured` が false。
   - Game 前面で ESP を 1〜2 分動かし、`overlay.dropped` が増え続けないこと、`send_ewma_ms` が
     通常 <5ms、スパイク時も 80ms 以下なら drop 0、超えても次に送信が再開すること
     （`last_send_age_ms` が 0.75〜1 秒を超えて増え続けない、`probe_sends` が必要時のみ増える）。
   - 画面回転（縦→横→縦）で HUD が固まらない・`renderRotation` が追従すること。
   - 旧症状「初期シーン（縦 rot=0）のまま固まる」が再発しないこと。
   - `espStatus().draw.recoverCount` が 0 のままであること（復旧発火による WebView 再生成・ちらつきがない）。
   - 参考: 検証中に `overlay.hide()` → `overlay.show()` で `pushes/dropped/send_ewma_ms` がリセットされる。
2. **スケルトン / 骨名**
   - `espStatus().entities[]` で各 `CombatAvatar` の `boneCount` が 300 前後（実測 317/318/334 等）になり、
     57〜92 の小さい値が混在しないこと。`skeletonSource` が主に `comp`（属性フォールバック時 `attr`）。
   - `boneIdx.head` は `biped Head`/`FACIAL_head` 個体で有効、頭なしコスチューム個体では `-1` かつ
     `headApprox: true` で頭丸・箱上端が首の上に出ること。
   - ログ `[KnivesESP] skeleton bones=... head=... neck=... major=1 score=... names=[...]`（最大 3 件）で
     選ばれたリグの骨名を確認。
   - 直立・しゃがみ・伏せで箱が全 biped 関節+頭の 2D bbox に追従すること。
3. **HP / 名前 / faction**
   - `espStatus().entities[]` の `propChainOk`, `propMapOk` が `CombatAvatar` で true（Robot 等は false でも可）。
   - `propHealth` / `propMaxHealth` がゲーム内 HP と一致し、被弾・回復で変化すること（HP バー反映）。
   - `name` / `propName` がゲーム内表示名と一致（日本語/CJK 名の UTF-8 含む）。`showNames` は既定 OFF、
     ON にした時だけ名前が出ること。
   - `faction` が通常 BR では `-1`、Dual/陣営系では値が入り、`useTeamPalette` ON でチーム色が分かれること。
   - `roleId`, `headUrl`, `isDying` が取れる個体で値が入り、取れない個体は `-1`/空/false で落ちないこと。
   - `espStatus().propStats` の `mapBuilds`（クラスごと 1 回）、`mapFails=0`、`chainFails`、`healthReads` を確認。
   - 取れない場合の fail-safe: `propHealth=-1`, `propMaxHealth=-1`, `faction=-1`, `roleId=''`, `headUrl=''`。
4. **復旧・ログ**
   - ログ間隔が 5 秒になっていること（`[KnivesESP] engine=... recovers=N ... propMap=...`）。
   - 意図的に WebView を詰まらせた場合のみ `overlay recovered #N (...)` が 5 秒に 1 回以下で出て、
     復旧後 1.2 秒描画停止のあと再開すること。
5. **既存回帰**
   - デモ描画（`espDemo(true)`）、`overlay.orientation()`（source/rotation）、Demo/EspDemo/HUD/MCP 既存機能、
     `stop_exploit` 後の復旧。64KiB scene 上限、bot 破線、名前/距離既定 OFF、進捗行、人数/FPS 表示。
6. **v1.0.5 追加分**
   - `espStatus().config`: `updateHz=30`, `botColor=#FF2D95`, `palette` に `#30D158` を含まないこと。
   - `espStatus().py.robotsDictEntries` が `space.robots` の件数になり、ボット（`HelenBattleRoyaleRobot` 等）が
     `kind='bot'` で描画されること（DeathMatch でも model が `DeathMatchModel` で unresolved にならない）。
   - 味方は常に緑、ボットはピンク破線＋半透明、`useTeamPalette` は敵チームのみに効くこと。
   - 枠線/スナップ/骨/HP バーが細くなっていること（HP 更新は約 250ms 間隔）。

## 8. 変更ファイル

- `tweak_sources/ScriptCanvas/ScriptCanvas.m` — backpressure 恒久修正、reset、status フィールド
- `jinsb/ScriptCanvas.h` — 仕様コメント更新
- `source/tweaks/KnivesESP/tweak.js` — スケルトン選択・頭推定・property 統合・JS 復旧・ログ間引き＋v1.0.5 差分統合（任意 *Model、`space.robots`、`_skeleton` NoneType、HP 250ms、色/thin style/updateHz 30）
- `source/tweaks/KnivesESP/package.json` — version 1.0.5、prefs defaults（botColor/palette/updateHz）
- `jinsb/default_source.json`, `esp-repo/repo.json`, `esp-repo/packages/com.34306.knivesesp-1.0.5.json`（旧 1.0.2 削除）— 生成物
- `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js` — テスト 130 checks
- `.github/workflows/mcp-overlay.yml` — `ESP_FIXES2.md` を paths-ignore に追加
- `ESP_FIXES2.md` — 本レポート
- `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` — CI artifact から同期（§6）

## 9. 残課題・注意

- v1.0.5 の JS 差分（任意 `*Model`、`space.robots`、property HP/名前、色、thin style、updateHz 30）は実機 `script_load` で
  Breaker が確認済み（`%TEMP%\tweak_hotfix5.js`）。リポジトリ版（v1.0.5 マージ＋v1.0.2 強化維持）と新 IPA の実機確認は残る。
- `CCombatTeamMember`（チーム UI 用の別クラス）の per-instance 値読取は未解明のまま。AOI 内の
  `CombatAvatar` 自身の property で HP/名前/faction は読めるため、今回の ESP 要件には不要。
- `faction` は通常 BR で `-1` の可能性が高い（Dual/陣営系で有効）。その場合チーム色は従来の `is_in_team` フォールバック。
- 骨 15 本の個別読み（`readBoneLocal`）は描画対象ごと・tick ごと。実機で `loop.ms` / `fastReadCalls` を確認し、
  必要なら更にバッチ化する。
- 統計表示とゲーム UI の重なりは優先度低のため未変更（必要なら 1 行化）。
- Game がビルド更新され SkeletonComponent / P3 の vtable RVA が変わった場合、P3 はチェーン検証で
  安全に fail-safe（HP/名前は -1/空）になる。スケルトンは vptr が `/Game` 内なら受理、既知 RVA は tie-break のみ。
