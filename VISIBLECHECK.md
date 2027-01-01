# VISIBLECHECK — 荒野行動 ESP 可視判定（壁裏・遮蔽）調査レポート

- 作成: 2027-01-02 / 担当 worker: `horseshoe`（task `task_9eb51e9f920c`、coordinator 指示による新規ワーカー）
- 対象: KnivesESP（基準: `origin/esp` の最新 = fixes19 / Canvas / 非同期 / 予測 / TouchGuard を含むツリー）。Game は App Store 版 荒野行動、外部 read-only 前提。
- 制約: **実機 MCP は未使用**。新規の実機計測・書き込み・注入・ゲーム関数呼び出しは一切していない。本レポートは既存の実機証跡（`knivesout-ios` のレポート/ダンプ）と、旧 v20.0 `Game` バイナリ（`C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\Game`、118,864,240 B、RTTI/vtable は実機 v27.2.1 と主要クラスで一致確認済み）の追加静的解析、および復号 Python 9,883 モジュール + B 形式 9,019 モジュールの再検索に基づく。
- 成果物: 本ファイルのみ（**実装は保留**。理由は §0 と §6）。

---

## 0. 結論サマリ（先に）

| 分類 | 内容 |
|---|---|
| **結論** | **現時点で「壁・建物・地形の裏に隠れているか」を外部 read-only で確定できるゲーム内フィールドは未確認。確度不十分のため `visibleCheck` の実装は行わない。** 既存 KnivesESP にも可視判定コードは無い（`source/tweaks/KnivesESP/tweak.js` 全体を検索して 0 件）。 |
| **`visible_cache` の正体（高確度）** | 敵 `CombatAvatar` / ローカル `PlayerCombatAvatar` の `visible_cache` は **AI（`RobotActionBase`）のターゲット可視キャッシュ**。`InitValForRobotAttack` / `ResetAIData` が `{}` で初期化し、`IsVisible(target)` が `target.id -> (time, bool)` を 0.15 秒 TTL で保持する。中身はロボット自身の頭（または射撃位置）から `RawRaycast` / `RaycastWithPenetrate` 等でレイキャストした結果であり、**ローカルカメラ視点の壁遮蔽ではない**。既存実機証跡でも敵/ローカルの `visible_cache` は `used=0` の空 dict。味方（実体はロボット的属性を持つ個体）で `CAvatarCombatData` だった例は戦闘データクラス（`ICombatData` 派生）で、別物。 |
| **最有力の未検証候補（native）** | `Messiah::IEntity` の native フラグバイト。v20 静的解析で **`native IEntity + 0x130` bit0 = `IsVisible`**、**`+0x132` bit0 = `IsThermalVisible`**、**bit2 = `IsProxyVisible`**、**bit5 = `IsClientAoiHidden`** を特定。Python ラッパー経由の `IEntity.IsVisible` getset（get RVA `0x22b3300` / set `0x22b3340`）はこの bit0 を読む。ただし同じバイトに `IsInWorld` / `IsReadyToAppear` / `IsResourceReady` 等のロード状態フラグが同居しており、**壁遮蔽ではなくライフサイクル/表示ゲートの状態フラグである可能性が高い**。実機で可視/壁裏/画面外の A/B を取るまで採用しない。 |
| **最有力の未検証候補（Python）** | `PlayerCombatAvatar` の instance 属性 **`combat_visibility_probe`**（既存証跡では `None`）と class key **`StartCombatVisibilityProbe` / `StopCombatVisibilityProbe`**。B 形式モジュール `gclient/util/combat_visibility_probe.py` が存在し、定数（`MAX_DISTANCE=1000`, `NEAR_TARGET_DISTANCE=20`, `TARGET_CONE_ANGLE=10`, `MAX_PRIMITIVES=256`, `SMOKE_THRESHOLD=0.05`, `BLOCKED_RATIO_THRESHOLD=0.99`）と関数名（`CollectPrimitives` / `TargetPrimitives` / `SmokePrimitives` / `CombatVisibilityProbe`）から、**ゲーム自身の遮蔽比プローブ**と推定される。実戦で非 `None` になるか、内部にターゲット別の結果を持つかは未検証。 |
| **ゲーム側の可視判定方式（高確度）** | ゲームは可視/遮蔽が必要な場面で **その都度 `space.RawRaycast` / `RaycastWithPenetrate` / `ClosestRaycastWithoutTrigger` / `RayCastCollisionBone` 等を呼ぶ**（ロボット AI の `VisibleCheck`/`_IsVisible`、トイソルジャー AI、スキル、照準など）。結果は恒久的な「敵ごとの可視 bool」として保存されていない。`Space` のレイキャストメソッドは Python 関数（call-only）で、外部 read-only からは呼べない。 |
| **部位別（per-bone/part）** | 骨（bone entry 0xa0B）・Skeleton/ActorComponent の既知レイアウト/API/文字列/RTTI に **部位別の可視フラグ・可視ビットセット・部位別レンダー可視状態は見つからない**。部位別ヒットは射撃時のコリジョンボーンへのレイキャスト（`RayCastCollisionBone` 等）で都度計算される。**部位別色分けは現時点では非現実的**。 |
| **代替案** | (1) 実機 A/B テストで上記候補（native bit / `combat_visibility_probe` / sight 系属性）を検証する（§5）。 (2) 読取専用 CPU レイキャストは PhysX/静的シーン形状の外部走査が必要で、未解析・高コスト。 (3) 画面内/距離による近似は「壁裏判定」ではないため、可視/不可視と誤表示すべきでない。 |
| **実装** | **未実装**。実装方針・prefs 案・テスト・統合箇所は §7 に用意した。実機検証で有効なフィールドが確定した時点で、そのフィールドだけを使って実装するのが安全。 |

### 0.1 確度区分

| 確度 | 内容 |
|---|---|
| **確認済み**（復号コード / 既存実機証跡 / v20 静的） | KnivesESP に可視判定コードなし。`RobotActionBase.IsVisible` は `visible_cache` を使って自 AI の視点で都度レイキャストする AI キャッシュ。`CombatAvatar`/`PlayerCombatAvatar` の `visible_cache` は既存実機で空 dict（`used=0`）。`Space` の `RawRaycast`/`RaycastWithPenetrate` 等は call-only。`CombatVisibilityProbe` モジュールと定数群・`StartCombatVisibilityProbe`/`StopCombatVisibilityProbe` class key が存在。`IEntity` native の `+0x130` bit0=`IsVisible`, `+0x132` bit0=`IsThermalVisible`, bit2=`IsProxyVisible`, bit5=`IsClientAoiHidden`（v20 記述子テーブルと setter の実体から）。`IsVisibleByProxy` はイベント。部位別可視フラグ/API は見つからない。 |
| **高確度**（静的からの強い推定） | `IEntity.IsVisible` 等はロード/ワールド状態・AOI 用の表示ゲート状態フラグであり、壁遮蔽の計算結果を毎フレーム保持する CPU フラグではない（GPU HiZ / 都度 raycast と役割分担）。`CombatVisibilityProbe` は 10° コーンに render primitive を集めて遮蔽率を計算するゲーム内プローブ（エンティティ/コーン単位）。`visible_cache` はローカルカメラ可視ではない。 |
| **未検証**（実機 A/B が必要） | 実機 v27.2.1 で native `+0x130`/`+0x132` の offset が v20 と同じか。`IsVisible`/`IsProxyVisible` が壁裏で 1→0 に落ちるか。`combat_visibility_probe` が実戦で非 `None` になり、ターゲット別結果を保持するか。`DoUpdateAvatarsVisibility`/`GetMarkVisibleEnemyIds`/`IsVisible` (PlayerCombatAvatar) の戻り値・保存先。asiocore `__property_all__` 全件に可視プロパティが無いか。 |
| **推定**（推測を含む） | `is_frame_avatars_visibility` / `_bomb_line_visible_count` / `in_sight_memory` 等の用途。`CombatVisibilityProbe` の具体的な戻り値・保存先。他外部 ESP の可視判定手段（フラグ読みか注入 API 呼び出しか）。 |

---

## 1. 既存資料・静的解析の洗い出し

### 1.1 jinsb / KnivesESP リポジトリ内

- `ESP.md` / `ESP_FIXES*.md` / `ESP_REVIEW.md` / `MCP.md` / `TOUCHGUARD.md` 等を `visible|visib|occlusion|occlu|raycast|line.of.sight|VisibleCheck|CheckVisible|IsInView|CanSee|IsVisible|visible_cache|combat_visibility_probe|EntitiesInRangeAssistAim` で検索。
  - 可視判定/遮蔽判定の実装・オフセット・フィールド記録は **無し**。既存の話題は `EntitiesInRangeAssistAim` の呼び出しシグネチャ、描画/予測、キャプチャ保護、TouchGuard 等のみ。
- `source/tweaks/KnivesESP/tweak.js`（3,947 行、v1.1.17）を検索。
  - `VisibleCheck|visibleCheck|IsVisible|RawRaycast|combat_visibility|visible_cache` は **0 件**。現行 ESP は `rec.proj.inFront` / `rec.onScreenMargin`（視錐台・画面内）と距離で描画対象を決めており、壁遮蔽の概念は無い（`buildOps` 3255–3265 行、`buildEntityVisual` 2829 行以降）。
- 既存の `source/tweaks/KnivesESP/package.json` / `jinsb/default_source.json` / `esp-repo/` に可視判定用 prefs は無い。

### 1.2 `knivesout-ios` の既存レポート（既存実機証跡）

参照した主なレポート（すべて `C:\Users\szk27\orca\workspaces\knivesout-ios\<worktree>\reports\`）:

- `22-recovered-python-esp-api.md` / `25-esp-provider-real-api.md` / `10-mpk-and-esp-routes.md`: ESP プローブ API（`EntitiesInRangeAssistAim`, `FilterGetEnemy`, `GetAimTargetBonePosition`, `GetBoneWorldPosition` 等）と復旧 Python の調査。可視判定 API は取り扱っていない。
- `esp-enemy-list.md`（bullhead）と `esp-enemy-list-evidence/`: `CombatAvatar` の instance 属性一覧、`visible_cache` の実測（敵/ローカルは `dict used=0`、ロボット的属性を持つ味方個体は `CAvatarCombatData`、プレースホルダは `None`）。`Space` class keys に `RawRaycast` / `RaycastWithPenetrate` / `RaycastWithPenetrateNew` / `AllRaycast` / `RaycastPosition` / `_DoAllRaycastWithPortalArea` 等。`AllRaycast` 等は `Space` class dict の Python メソッド。
- `esp-runtime-fields.md`（piddock）: `IEntity` / `PyIEntity` / `ActorComponent` / `SkeletonComponent` のレイアウト（`+0x58` rot、`+0x7c` pos_frac、`+0x18c` pos_int、bone entry 0xa0B 等）。可視フラグの記載は無い。
- `worker-h-hp-name-team-external-read.md`（dolphin）: asiocore entity property の読み方。`CCombatTeamMember.__property_all__` に `is_visible`(int) があるが、これはチームメンバー情報のブロードキャストキー（`_BROADCAST_KEYS` の `is_visible`）で、敵の壁遮蔽可視ではない。`visible_to_others` はバイナリ内では protobuf `.mobile.server.AreaMigrateAoiRadius` のフィールド（サーバ AOI 移行メッセージ）であり、クライアント entity の可視プロパティではない。
- `66-external-memory-esp-recon.md` / `67-external-esp-entities.md` / `68-knives-h5gg-scripts.md`（grampus）: 直接の可視 bool は未確認。`VisibleCheck` は `is_destroyed()` + `GetBoneWorldPosition('biped Head', ...)` + `space.RawRaycast(...)` の call-only 経路。`IEntity.IsVisibleByProxy` / `GetIsThermalVisible` の offset は未検証、と明記。
- `esp-function-bindings-b2.md`（houndshark）: `MObject.IEntity` の tp_getset に `IsVisible` get RVA `0x22b3300` / set `0x22b3340`、`GetIsThermalVisible` ml_meth RVA `0x22b49c4` 等があることを実機で確認。`IsVisible` get は `0x22b5e2c` 汎用 bool コンバータ経由（当時 offset 未特定）。
- `worker-e-old-esp-and-live-api.md`（featherstar）: 旧 NoaMod（KoCompanion / sakulay）に ESP/可視判定実装は静的には見つからない。`genv.assist_aim*` は `None`、`fear_assist_aim` は属性 0、`game_logic_cache` は空で、**assist_aim の現在ターゲットリストキャッシュは外部読みで見つかっていない**。
- `60-inner-xor.json` / `65-bformat-module-export-and-index.md`: B 形式 9,019 モジュールの復号一覧に `gclient/util/combat_visibility_probe.py` が含まれることを確認。

### 1.3 復号 Python（9,883 モジュール + B 形式 9,019 モジュール）再検索

検索方法: `dumps/pyc-final`（7,327）+ `dumps/pyc-b22-clean`（2,556）= 9,883 は `pyc` 内 `code object` を `dis` 可能。B 形式 9,019 は `dumps/pyc-bformat-modules/` の Cython xline スタブ（トップレベル module code object のみ、関数本体は native 側で欠落）を raw byte 検索。合計 18,902 モジュール。

| 検索語 | 9,883 復号側 | B 形式 9,019 側 | 解釈 |
|---|---:|---:|---|
| `visible_cache` | 1（`24415` `gclient/ai/components/robot_action_patch_component.py`） | 0 | `RobotActionBase` の AI キャッシュのみ。`CombatAvatar` 側の設定は Cython/native コード。 |
| `CombatVisibilityProbe` / `combat_visibility_probe` | 0（`scriptlist.py` のモジュール名一覧のみ） | 1（`gclient/util/combat_visibility_probe.py` 自身） | ゲーム内の遮蔽プローブモジュールが実在。関数本体は native。 |
| `VisibleCheck` / `CheckVisible` / `IsVisible` | `VisibleCheck` は `1023`（toy_soldier）・`24415`（robot_action）に存在。`IsVisible` は UI/aim 系 60 超 | `assist_aim_util.py` / `auto_aim.py` / `fear_assist_aim.py` に `IsVisible` 関数（Cython stub） | 可視判定は**都度関数呼び出し**（raycast / 照準判定）で、保存された bool フィールドではない。 |
| `RawRaycast` | 28 モジュール（主に UI/照準/ロボット AI） | stub の `co_names` には出ない（関数本体 native） | `Space.RawRaycast` は call-only。 |
| `RaycastWithPenetrate` | 6 モジュール（`24415`, `32188` spell_core, `37386` aim_ui, `46735` front_sight, `91069` aim_distance_ui, `12957` main_infrared_telescop_ui） | 0 | 射撃/照準/赤外線スコープ等で都度使用。 |
| `IsVisibleByProxy` / `GetIsThermalVisible` | 0 | 0 | 復号 Python からは呼ばれていない（native イベント/バインディングのみ）。 |
| `in_aoi` | 1（`ugc_setting_level_comp.py`） | 0 | エンティティ可視とは無関係な UGC 設定。 |

#### 1.3.1 `RobotActionBase` の可視判定（`pyc-b22-clean/24415`）

`gclient/ai/components/robot_action_patch_component.py` の `RobotActionBase` に以下を確認（バイトコード逆アセンブル）:

- `InitValForRobotAttack`（line 299）: `self.visible_cache = {}`。
- `ResetAIData`（line 617）: `self.visible_cache = {}`、`self.in_sight_memory = {}` にリセット。
- `IsVisible(self, target)`（line 962）:
  - `target.id in self.visible_cache` なら `(t, visible)` を取り出し、`time.time() - t < 0.15` なら **キャッシュ値を返す**。
  - キャッシュミス時は `self._IsVisible(target)` を呼び、`(time.time(), visible)` を `self.visible_cache[target.id]` に保存して返す。
- `_IsVisible(self, target, is_shoot=False)`（line 984）:
  - `src = self.model.GetBoneWorldPosition('biped Head', return_vec3=True)`（`is_shoot=True` なら `GetWeaponShootInfo()[0]`）。
  - `to` = 対象がアバター乗車中/車両なら `MType.Vector3(vehicle.position)` 等、それ以外は未設定（`None`）→ 後段で `target.model.GetBoneWorldPosition(bone, return_vec3=True)` を `('biped Head', 'HP_Hit1')` の順に試す。
  - まず `space.world.PhysicsSpace.ClosestRaycastWithoutTrigger(src, to, consts.PHYSICS_DROP_ITEM)` で遮蔽/ドロップ品確認、次に `space.RaycastWithPenetrate(src, 1000, consts.PHYSICS_BULLET, False, consts.PHYSICS_GLASS, to_pos=to, to_dir=dir, ...)`。
  - 結果 `r.IsHit` が False なら `True`（見える）、全ボーンでヒット/失敗なら `False`。
- `VisibleCheck(self, src, target, is_debug)`（line 3147）: `src` を `(x, y+1.3, z)` に持ち上げ、`space.RawRaycast(src, 20, consts.PHYSICS_BOAT, False, ..., with_trigger=True, to_pos=to.clone(), debug=is_debug)` を `('biped Head', 'HP_Hit1')` に対して実行。ヒットした `Body.Entity.owner` が `IsAvatar`/`IsRobot` なら `False`、ヒット無しなら `True`。
- `VisibleCheckForCoverPos` / `VisibleCheckForTacticalPos` / `IsVisibleForItem` / `_IsVisibleForItem` も同様に `RawRaycast` を都度呼ぶ。
- 結論: **`visible_cache` はロボット AI が自分の視点で対象を見えるかキャッシュするもの**。ローカル人間プレイヤーのカメラ視点の可視状態を表すフィールドではない。なおローカル `PlayerCombatAvatar` の instance dict にも `visible_cache` / `_RobotActionBase__listeners` / `robot_*` 等が存在するが、これは AI コンポーネント系属性の混在（または AI 制御時）であり、実測でも空 dict（`used=0`）だった。

#### 1.3.2 `ToySoldierAction` の可視判定（`pyc-b22-clean/1023`）

`gclient/ai/components/toy_soldier_patch_component.py` にも `VisibleCheck`（line 132）と `CheckVisibleEnemies` / `GetEnemiesInSight` がある。`VisibleCheck` は `space.RawRaycast(src+1.3m, 20, PHYSICS_BOAT, ..., to_pos=target.GetBoneWorldPosition(('biped Head','HP_Hit1')), with_trigger=True)` を都度実行し、ヒットした entity の owner が `IsAvatar`/`IsRobot` なら不可視とする。**ここでも結果は保存されず、AI の問い合わせ時にだけ計算**される。

#### 1.3.3 `CombatVisibilityProbe`（B 形式 `gclient/util/combat_visibility_probe.py`）

B 形式スタブ（トップレベル code object）から確認できた内容:

- import: `collections.deque`, `math.cos/radians`, `time.perf_counter`, `MCharacter`, `MEngine`, `MObject`, `MRender`, `MUI`, `switches`, `gshare.common_util`, `consts`。
- 定数: `MAX_DISTANCE = 1000.0`, `NEAR_TARGET_DISTANCE = 20.0`, `TARGET_CONE_ANGLE = 10.0`, `TARGET_CONE_COS_SQ = cos(radians(10.0*0.5))**2`（≈0.9924）, `MAX_PRIMITIVES = 256`, `SMOKE_THRESHOLD = 0.05`, `BLOCKED_RATIO_THRESHOLD = 0.99`。
- グローバル: `_engine_owner`（初期 `None`）。
- 関数/クラス: `EngineAvailable`, `CollectPrimitives`, `TargetPrimitives`, `SmokePrimitives`, `CombatVisibilityProbe`。
- 関数本体は native（Cython xline）のため復号ファイルには含まれない（`combat_visibility_probe.pyc` は 1,091 B、trailing marshal なし）。
- 既存実マシン証跡（`PlayerCombatAvatar` の instance dict）では `combat_visibility_probe = NoneType`。class keys には `StartCombatVisibilityProbe` / `StopCombatVisibilityProbe` がある。
- 評価: **画面内の対象方向 10° コーンに render primitive を集め、遮蔽率を計算して 0.99 超を不可視とみなす**ようなゲーム内プローブと推定される（`SmokePrimitives` は煙エンティティ `BombEffectEntity` を対象）。ただしメソッドの戻り値・結果格納先は native で未確認。**プローブが実戦で常時動いていて、ターゲット別の可視結果を Python 属性に残すなら外部読みの有力候補**になる。実機での確認が必要（§5）。

#### 1.3.4 その他の可視・遮蔽関連モジュール（B 形式スタブ）

- `gclient/util/culling_util.py`: `MRender` を使う `IsPrimCullingByPlanes`, `IsModelCulling`, `IsPrimCulling`, `GetReflectVector/Pos`。描画プリミティブの錐台カリング用で、壁遮蔽の結果を Python に保存するものではない。
- `gclient/util/client_aoi_component.py` / `entities/components/space_client_aoi_component.py`: `IEntity.ClientAoi` と `GetClientAoiManager` を使う **AOI（サーバ関心領域）** コンポーネント。`IsClientAoiHidden` は AOI による非表示用で、壁遮蔽とは別物。
- `gclient/util/xray_util.py`: `XRayManager`（`object` 派生）。`PlayerCombatAvatar.xray_manager`, `xray_entities_list`, `xray_server_cache`, `infrared_scanned_players` 等と関連。X 線/赤外線スキル用の状態であり、通常時の敵可視判定ではない。
- `gclient/util/model_comp/anticlip_hide_component.py` / `anticlip_detector_component.py`: `REASON_ANTICLIP_WALL` 等で **自分モデルが壁にめり込んだ時の非表示/溶解** を扱う。敵の壁裏可視判定ではない。
- `gclient/util/model_comp/model_mutex_visible_comp.py`: コスメ/モデル部位の排他表示用（`ModelMutexVisibleComp`）。壁遮蔽とは無関係。
- `gshare/dist_filter.py`: `CanRaycastTarget` / `CanRaycastPosition` 等（AI 距離・射線フィルタ）。call-only。
- `gclient/util/assist_aim_util.py` / `auto_aim.py` / `fear_assist_aim.py`: `IsVisible` 関数を持つが Cython native 本体。照準アシスト用の都度判定と推定され、結果のグローバルキャッシュは確認できない（`genv.assist_aim*` は `None`、`game_logic_cache` は空、と featherstar レポート）。

---

## 2. Python ヒープ / asiocore 実データ候補

### 2.1 `CombatAvatar` / `PlayerCombatAvatar` の属性

既存実機証跡（`%TEMP%\espA\dump_local_PlayerCombatAvatar.txt`、`dump_LOCAL.txt`、`details_LOCAL.txt`、`esp-enemy-list-evidence/*.(txt|json)`）より。

- instance dict に存在する可視/状態系属性:
  - `visible_cache`: 敵 `aykOgbEagyBGziJZ` = `dict used=0`、敵 `azY/kA8UUW/AP1D0` = `dict used=0`、ローカル `PlayerCombatAvatar` = `dict used=0`、ロボット的属性を持つ味方 `atnEZIHIQ5t4ZapH` = `CAvatarCombatData`、プレースホルダ `arEzVZHJHY50pu+W` = `None`。
  - `in_sight_memory`: `dict`（`RobotActionBase.ResetAIData` で `{}` に初期化）。ローカル instance に存在。
  - `combat_visibility_probe`: `NoneType`（ローカル証跡時点）。`StartCombatVisibilityProbe` / `StopCombatVisibilityProbe` は class key に存在。
  - `is_frame_avatars_visibility`: `bool false`、`_bomb_line_visible_count`: `int 0`（ローカル証跡時点）。フレーム/爆弾ライン用の内部フラグと推定、未検証。
  - `is_robot_in_sight`: `int 0`、`newer_near_enemy_dict`: `dict`、`target_ids`: `list`、`target_id`: `None`、`near_target_pos` / `near_aim_effect_id`: `None`、`is_in_near_aim`: `bool false`、`assist_aim_timers`: `list`、`watch_box_list`: `list`。初級ガイド/近接 UI/照準系の内部状態と推定。
  - `infrared_scanned_players`: `dict`、`infrared_scanner_marks`: `list`、`last_infrared_scanner_time`: `int 0`、`infrared_scanner_model`: `None`、`xray_manager`: `XRayManager`、`xray_model_tick_timer`: `None`、`xray_entities_list`: `set`、`xray_server_cache`: `dict`。X 線/赤外線スキル用。
  - `mark_entities`: `ReusedList`、`mark_entity_dict`: `ObservableDict`、`mark_pos_dict`: `ObservableDict`、`mark_positions`: `list`、`member_2_mark`: `dict`。既存 UI モジュール（`15293` `MarkComp`, `11271` `QuickPhraseCtrl`, `5647` `MapBase`, `66751` `BattlefieldMarkUI`）の利用状況から、**アイテム/敵望遠鏡/マップのマーク UI データ**であり、通常の敵可視キャッシュではない。
  - `hidden_reason`: `int 0`、`add_hidden_reasons`: `set`、`_cue_hidden_armor_sub_types`: `set` 等はモデル/演出の非表示理由（スキン・演出・グレーシーン等）で、壁遮蔽とは別。
- class keys（`classkeys_PlayerCombatAvatar.txt`, 6,633 件、4000 件上限で打ち切られた可能性ありと featherstar レポート記載）に存在:
  - `GetMarkVisibleEnemyIds`, `DoUpdateAvatarsVisibility`, `IsVisible`, `StartCombatVisibilityProbe`, `StopCombatVisibilityProbe`, `CheckTargetInSight`, `IsInSight`, `IsRobotInSight`, `_IsRobotInSight`, `on_out_sight`, `DoXrayVisionTick`, `EnableXrayVision`, `CheckShowInfraredScannerXRay` 等。
  - `GetMarkVisibleEnemyIds` / `DoUpdateAvatarsVisibility` / `IsVisible` の関数本体は Cython native（復号スタブ/モジュールには本体なし）。**戻り値や保存先は未確認**。class key が存在すること自体は確認済み。
- 注意: `classkeys_PlayerCombatAvatar.txt` には `VisibleCheck` / `_IsVisible` / `InitValForRobotAttack` は含まれない一方、instance dict には `visible_cache` や `_RobotActionBase__listeners` がある。AI メンバー/コンポーネントの属性が同一オブジェクトに付与されるケースがあるため、属性名だけで「ローカルプレイヤーの視点」とみなさないこと。

### 2.2 `BattleRoyaleModel` / `HelenBattleRoyaleRobot` / asiocore property

- `BattleRoyaleModel` の instance dict / class dict 既知範囲に、可視 bool は無い。`record_model_visible`（dict）、`cue_primitives_visible`（bool）、`_cue_visibility_box_*`、`_anticlip_hidden_*` 等はモデル/演出/カメラ演出用の可視状態。
- `HelenBattleRoyaleRobot` の class keys に `CanRaycastTarget`, `IsVisible`, `VisibleCheck`, `VisibleCheckForCoverPos`, `VisibleCheckForTacticalPos`, `_IsVisible`, `IsVisibleForItem` 等（`24415` の `RobotActionBase` 実装と一致）。ボットの可視判定はボット自身の視点・都度レイキャスト。**ボット個体の `visible_cache` を実機で採取した証跡は今回の範囲では無い**（`HelenBattleRoyaleRobot` の instance dump は未取得）。
- asiocore `__property_all__`:
  - `worker-h-evidence.json` で確認できた `CombatAvatar` 19 件 / `PlayerCombatAvatar` 20 件のサンプルに可視系プロパティは無い（`health`, `max_health`, `faction`, `name`, `is_dying` 等）。
  - `CCombatTeamMember.__property_all__`（82 件）に `is_visible`(int) があるが、チームメンバー情報の `_BROADCAST_KEYS` の 1 つ（UI/チーム状態）で、壁遮蔽可視ではない。
  - バイナリ内 `visible_to_others` は protobuf `.mobile.server.AreaMigrateAoiRadius` のフィールド（サーバ AOI 移行）で、クライアント entity property ではない。
  - 全 397/456 プロパティ名の完全ダンプは既存証跡に無いため、**可視系 asiocore property が 0 件と断定はしない**。追加調査するなら probe で `__property_all__` 全キーをダンプする。

### 2.3 Python 関数・call-only API（外部から呼べない）

- `Space` class keys: `RawRaycast`, `RaycastWithPenetrate`, `RaycastWithPenetrateNew`, `RaycastWithMultiPenetrate`, `AllRaycast`, `AllRaycastWithPortalArea`, `RaycastPosition`, `RaycastCheckSmoke`, `_DoAllRaycastWithPortalArea`, `GetAimRayCast`, `SetChangeVisibleEntityVisible`, `SetLevelCubeVisible`, `_GetClientAoiManager`, `SetClientAoiUpdateHz/Hysteresis/LayerDistance`, `_ApplyClientAoiConfig` 等。
- その他: `Space.world.PhysicsSpace` の `ClosestRaycast` / `ClosestRaycastWithoutTrigger` / `AllRaycast*`、`IEntity` の `PhysicsSpace` 関連、`SkeletonComponent.RayCastCollisionBone` / `SphereSweepCollisionBone`（reflection method、`ActorComponent._RayCastCollisionBone`）、`BattleRoyaleModel.GetBoneWorldPosition` / `GetAimTargetBonePosition` / `GetSkeleton` 等。
- これらは Python 関数または native メソッドであり、**jinsb の read-only `mem.*` からは呼び出せない**（呼び出しは Game プロセス内コード実行＝注入/書き込みに相当し、前提違反）。キャッシュされた戻り値も見つかっていない。

---

## 3. native エンジン側の可視性情報（v20.0 バイナリ追加静的解析）

### 3.1 `IEntity` の可視/状態フラグ（v20 静的、実機未検証）

`dumps/Game` の RTTI/リフレクションデータを解析。`PyIEntity` の Python getset 登録（`IsVisible` get RVA `0x22b3300` / set `0x22b3340`）と、`IEntity.*` プロパティ記述子テーブル（ファイルオフセット `0x58440f0` 付近、名前文字列 `0x49ba5e8`「IEntity.IsVisible」）を照合した。

- `IEntity.IsVisible` 記述子:
  - getter ポインタ `+0x50` = RVA `0xcb3594`: `add x0, x1, #0x130; ret`（x1 = native `IEntity*`）。
  - setter ポインタ `+0xe8` = RVA `0x40944f8`: `[x1+0x130]` の **bit0** を読み書き（`and #0xfe` / `orr`）。
  - したがって Python の `IEntity.IsVisible` は native `IEntity + 0x130` の bit0。
- 同様に記述子テーブルからビットフィールドを全マップ化:

| native offset | bit | プロパティ名 | 備考 |
|---:|---:|---|---|
| `+0x130` | 0 | **IsVisible** | 可視フラグ候補。同じバイトにロード状態が同居 |
| `+0x130` | 1 | IsMovable | |
| `+0x130` | 2 | IsReadyToAppear | |
| `+0x130` | 3 | DeprecatedBit1 | |
| `+0x130` | 4 | IsInWorld | |
| `+0x130` | 5 | IsResourceReady | |
| `+0x130` | 6 | IsDisableCollision | |
| `+0x130` | 7 | IsWholeLevelVisible | |
| `+0x131` | 0..7 | IsBillboard, BillboardLockY, IsRenderStateChanged, IsOverrideLodThreshold, IsReflectionVisible, IsWarmingUp, IsDissolving, IsOutlined | |
| `+0x132` | 0 | **IsThermalVisible** | サーマル/赤外線・X 線系フラグ |
| `+0x132` | 1 | InheritVirtualColor | |
| `+0x132` | 2 | **IsProxyVisible** | `IsVisibleByProxy` イベントと関連（下記） |
| `+0x132` | 3 | CanUseShadowProxy | |
| `+0x132` | 4 | UseLodShadow | |
| `+0x132` | 5 | **IsClientAoiHidden** | クライアント AOI による非表示フラグ |
| `+0x133` | byte | IsDisableFakeCmd | bool 1 バイト |
| `+0x134` | byte | DetailLevel | uint8 |
| `+0x135` | byte | DeferEarlyAttachmentsEnabled | bool（setter `0x4094b80`） |
| `+0x136` | byte | TickLodLevel | uint8 |
| `+0x137` | byte | TickLodLevelFinal | uint8 |
| `+0x138` | byte | IsInSkyBox | bool |
| `+0x12c` | u32 | Token | |

- Python バインディング（`esp-function-bindings-b2.md` の実機確認と整合）: `IEntity.IsVisible` get `0x22b3300` / set `0x22b3340`、`GetIsThermalVisible` ml_meth `0x22b49c4`、`SetIsThermalVisible`、`GetIsDissolving` 等。`IsVisible` は 48B `IEntity` wrapper の `+0x20`（PyIEntity）→ `+0x18`（native IEntity）から直接読める（既存 ESP の `rec.native`）。
- `IsVisibleByProxy` は **getter ではなくイベントバインディング**:
  - 記述子ブロック（ファイルオフセット `0x5848410`、`Messiah.IEntity.IsVisibleByProxy`）は通常プロパティとは異なるメタデータ持ち、`PyIEntity::BindIsVisibleByProxy` がラムダコールバックを登録するイベントとして扱われている（getter 相当のポインタが bool 値を返す構造ではない）。
  - 関連 RTTI に `InstanceComponent::_OnIsVisibleChangedByProxy(IEntity*, bool)` がある。
  - したがって `IsVisibleByProxy` を bool として読むことはできない。対応する状態ビットがあるとすれば `+0x132` bit2 `IsProxyVisible` だが、実機未検証。
- `IEntity.IsClientAoiHidden` / `IsProxyVisible` の Python getset は登録されているが、v20 の記述子テーブル上の汎用 getter は「Unexpected」を返す未実装関数（`0xcb46a8` 等）を指しており、**Python 経由の getter 呼び出しは当てにしない**。native バイトを直接読む方が確実（実機で bit の意味を確認した上で）。
- エンジン内の利用例（v20 静的）: `0x99d86c` 付近で `ldrh w8,[x0,#0x130]; tbz w8,#0 → skip; ldrb w8,[x0,#0x132]; tbnz w8,#5 → skip` という形で、`IsVisible` bit0 と `IsClientAoiHidden` bit5 を **エンティティの表示ゲート**として参照している。同じバイト群は `IsInWorld` / `IsReadyToAppear` / `IsResourceReady` / `IsWholeLevelVisible` 等のロード・ワールド状態と同居しているため、**ライフサイクル/オーバーライド用の状態フラグ**と解釈するのが自然。壁遮蔽の判定結果を毎フレーム書き戻すCPUフラグである証拠は無い（実機で A/B 確認が必要）。

### 3.2 エンジンの遮蔽・カリング・可視性最適化

RTTI/vtable と文字列から確認したクラス・API（v20 静的）:

- GPU オクルージョン/カリング: `Messiah::HiZOcclusion::HiZOcclusionPass`, `HiZOcclusion::OccludeeGPUBuffer`, `Messiah::OccluderProvider`, `Messiah::OccluderResource`, `Messiah::RenderCulling<FrameGraphPipeline>`, `Messiah::OccludedShadingRenderState`, `Messiah::Hyxd::OccludedShadingPass`。
  - これらは描画パイプライン/GPU バッファ側の遮蔽カリング。**GPU の HiZ 深度/結果を CPU のエンティティ別 bool として読む経路は見つからない**。`IPrimitiveComponent.SetForceUpdateOcclusion` / `SetForceExcludeOcclusion` / `SetOccludeeEnable` / `SetOcclusFlag` は描画設定用で、遮蔽結果の取得 API ではない。
- `VisibilityCube` / `VisibilityCubeComponent`: `AddVisibilityCube` / `DelVisibilityCube` / `GetVisibilityBox` / `SetVisibilityBox` / `UseDynamicVisibilityBox` / `SyncVisibilityCube` 等。レベル/ストリーミング/動的表示最適化用の可視ボックスで、敵ごとの壁遮蔽判定ではない。
- `ActorComponent.IsEnableVisibilityOptimize` / `SetEnableVisibilityOptimize` / `GetInvisibleFrameLimit` / `SetInvisibleFrameLimit`、`ModelComponent.SetGeometryCacheVisibility` / `SetVisibleDistance`、`SceneNodeComponent.SetVisible`、`DynamicInstancingComponent.SetInstanceVisible`、`DestructibleModelComponent.GetChunkVisiblities`: 個別の描画/演出/最適化用可視制御。敵の壁遮蔽結果を保持するものではない。
- `IPrimitiveComponent.IsVisible`: v20 のプロパティ記述子は primitive の可視状態（描画/表示フラグ）であり、カメラからの壁遮蔽結果ではないと推定。プリミティブ単位の可視は参照可能だが、敵モデルは複数プリミティブ構成で、エンティティ単位の遮蔽結果ではない。
- `IEntity.IsClientAoiHidden` / `ClientAoiComponent` / `ClientAoiManagerComponent` / `IWorld.ClientAoi`: **サーバ AOI（関心領域）** の距離レイヤー・ヒステリシスによる非表示/同期制御。`CLIENT_AOI_DEFAULT_LAYER_DISTANCES` 等の定数もあり、壁遮蔽ではなく距離/負荷制御。`space.entities` 自体が AOI 内のみ（`genv.aoi_dist=520` 等）であることは既存レポートの通り。
- `IEntity` の `IsUseXrayWithDiffReadMask`（`+0x1b0`）や `IsThermalVisible`（`+0x132` bit0）は X 線/サーマル演出用。

### 3.3 native 可視性情報の評価

- ゲーム全体としては **クライアント描画の可視性（錐台・HiZオクルージョン）と、ゲームプレイ/AI の可視判定（都度 raycast）が別系統** で、後者の結果を全敵について永続化したフィールドは静的解析の範囲では見つからない。
- 外部から読める可能性があるのは (a) native 状態フラグ（`+0x130` bit0 / `+0x132` bit2/5 等）と (b) Python の `PlayerCombatAvatar` 側のプローブ/キャッシュ属性。どちらも**実機で壁裏/眼前の A/B を取るまで「壁遮蔽可視」とは言えない**。
- GPU オクルージョンの結果を外部 read-only で取得する経路は現状無い（GPU バッファ走査は非現実的）。

---

## 4. 部位別（per-bone/part）可視性の可能性

### 4.1 確認事実

- 骨格データ（`esp-runtime-fields.md` + 既存実測）:
  - bone entry は stride `0xa0`。既知フィールドは `+0x30..+0x5f` local transform（3x3 回転 + 平行移動 `+0x54/+0x58/+0x5c`）、`+0x88` binfo ポインタ、`+0x90` float、`+0x94` int16 parent index。**可視フラグ/可視ビットセットは記載・観測されていない**。
  - binfo は stride `0x88`、`+0x58` に名前レコード。名前は `biped Head` / `biped Pelvis` / `biped R UpperArm` 等。
  - 既知の `SkeletonComponent` / `ActorComponent` の Python/reflection API に **部位別の可視 setter/getter は無い**（`GetBoneWorldTransform`, `GetPoseBones`, `HasBone`, `AddBoxCollisionBone`, `RayCastCollisionBone`, `SphereSweepCollisionBone`, `SetEffectVisible`, `GetVisibilityBox` 等のみ）。
- バイナリ文字列/RTTI を `bone.*visib|visib.*bone|hidebone|showbone|setbone.*vis|part.*visib|hitpart|hitbox|hitbone|meshpart|bonemask` で検索して該当なし（粒子/メッシュ系の `MeshParticle*` のみ）。RTTI にも部位可視クラスなし。
- 部位別ヒット/可視は**都度レイキャスト**:
  - `RobotActionBase.VisibleCheck` / `_IsVisible`: `('biped Head', 'HP_Hit1')` を `space.RawRaycast` / `RaycastWithPenetrate`。
  - `spell_core_main`: `RayCastCollisionBone` / `RayCastCollisionBoneExcludeWithPortalArea` / `_GetExcludeBoneList` / `_CheckBoneHit`。
  - `CombatVisibilityProbe`: `CollectPrimitives` / `TargetPrimitives` / `SmokePrimitives` による 10° コーン遮蔽率（推定）。**部位別の結果を保存する構造は未確認**。
- `model_mutex_visible_comp` / `CueSetArmorVisibleById` / `_ApplyHiddenArmorParts` / `SetHealGunTargetSceneNodeVisible` / `CueSetAllPrimitivesVisible` 等はコスメ/装備/演出/スキル用の部位・プリミティブ可視であり、**敵の壁遮蔽による部位別可視ではない**。

### 4.2 評価

- **ゲームが「部位ごとの可視/不可視」を保持している証拠は無い**。描画は GPU オクルージョンカリング、ゲームプレイは必要時のコリジョンボーンレイキャストで、どちらも外部読みできる部位別 bool/ビットセットを残さない。
- 部位別色分けを実現するには:
  1. ゲーム側の部位別可視結果（`CombatVisibilityProbe` 内部等）が実機で見つかる（未確認・低確率）。
  2. 外部でカメラ→各ボーンへの CPU レイキャストを自前実行する（§6.2、現状非現実的）。
- したがって当面の実装対象は **エンティティ単位の可視/不可視** に限定するのが妥当。部位別は「取れた場合のみ適用、無ければエンティティ単位」のフォールバック設計にする（§7）。

---

## 5. 実機確認手順（Breaker 向け・すべて read-only）

> 本タスクでは実機 MCP を触っていないため、以下は提案手順。書き込み・注入・Python 呼び出し・`run_exploit` は行わないこと。既存の `%TEMP%\espA\a2lib.py` / `scripts/enemy_list/a16_fast_capture.py` / `worker_e_live` 等の読み取り部品を利用してよい。戦闘中（`genv.space` が `Space`、敵 `CombatAvatar` が AOI 内に複数いる状態）で実施する。

### 5.1 対象とポインタチェーン（既存確定式）

- `base` = `/Game` module start（実機例 `0x1028b8000`）。
- Python: `runtime = base + 0x6CDB9C0` → `interp = u64(runtime + u64(runtime + 0x28))` → `builtins = u64(interp + u64(runtime + 0x70))` → `genv = builtins['genv']` → `space = genv.space`, `cp = genv.combat_player`。
- 敵/味方 `CombatAvatar` → `attr 'model'` (`BattleRoyaleModel`) → `attr 'model'` (IEntity wrapper 48B) → `pyi = u64(wrapper + 0x20)` → `native = u64(pyi + 0x18)`（native `Messiah::IEntity*`、vptr RVA `0x55f2888`）。
- ローカル `PlayerCombatAvatar` も同じ `model.model` チェーンを持つ（`cp` の instance dict から）。
- 属性読み: instance dict は `type` の `tp_dictoffset` / managed dict の既存手順、dict は `ma_used`/`ma_keys`/`ma_values` の既存手順（KnivesESP の `dictEntries`、`a16_fast_capture.py` 等）。

### 5.2 【実験 A】native `IEntity` フラグの A/B（最優先・1 バイト読みで済む）

各敵 `CombatAvatar` について、native `IEntity` の `+0x12c` から `+0x139` を読み、少なくとも以下を記録する:

```
byte130 = u8(native + 0x130)
byte132 = u8(native + 0x132)
flags = {
  IsVisible:        byte130 & 0x01,
  IsMovable:        (byte130 >> 1) & 1,
  IsReadyToAppear:  (byte130 >> 2) & 1,
  IsInWorld:        (byte130 >> 4) & 1,
  IsResourceReady:  (byte130 >> 5) & 1,
  IsWholeLevelVisible: (byte130 >> 7) & 1,
  IsThermalVisible: byte132 & 0x01,
  IsProxyVisible:   (byte132 >> 2) & 1,
  CanUseShadowProxy:(byte132 >> 3) & 1,
  UseLodShadow:     (byte132 >> 4) & 1,
  IsClientAoiHidden:(byte132 >> 5) & 1
}
```

同じ時刻に W2S（既存カメラ式）で `dist` / `inFront` / `onScreen` / 画面座標も記録する。

比較シナリオ（同一の敵を追跡しながら、または複数敵で）:

| # | シナリオ | 期待（仮説） |
|---|---|---|
| 1 | 敵が画面中央付近にいて、間に壁・建物・地形が無い | `IsVisible=1`, `IsClientAoiHidden=0` が候補 |
| 2 | 敵が壁・建物の裏に完全に隠れているが、カメラの前で画面内（W2S `inFront=true`, `onScreen=true`） | **ここで `IsVisible` や `IsProxyVisible` が 1→0 に落ちるなら壁遮蔽フラグの可能性**。落ちなければ状態フラグ（非遮蔽） |
| 3 | 敵が画面外（カメラの横/背後）、遮蔽物なし | 錐台/状態の変化を確認 |
| 4 | 敵が遠距離（AOI 境界付近）または AOI 外に出る/入る | `IsClientAoiHidden` が距離/AOI で変化するか確認 |
| 5 | 敵が木の葉・煙・ガラス越し（可能なら） | ゲームの遮蔽判定との差を確認 |

判定:

- シナリオ 1 vs 2 で `IsVisible`（または `IsProxyVisible`）が明確に 1↔0 する → **壁遮蔽フラグとして採用候補**。追加で射線が部分的に通る（頭だけ見える等）場合の値も確認。
- シナリオ 2 でも `IsVisible=1` のまま → **壁遮蔽には使えない**（表示/ロード状態フラグ）。チームや他モードでも同様か確認。
- `IsClientAoiHidden` はシナリオ 4 で変化する可能性が高く、AOI 用と判断できれば可視判定には使わない。

補足: 実機の native `IEntity` が v20 と同じ offset か確認するため、`vptr - base == 0x55f2888` と既存 transform（`+0x58`, `+0x7c`, `+0x18c`）が既知の位置と一致することを先に確認する。もし offset がずれていれば実機では読まない（v20 と別レイアウト）。

### 5.3 【実験 B】Python 側の可視候補属性

戦闘中にローカル `cp = genv.combat_player` と敵 `CombatAvatar` について以下を記録する。

1. `cp.combat_visibility_probe`:
   - `type_name` / ptr。`None` なら、戦闘中・照準中・敵が近い時・スキル使用時など複数タイミングで再確認。
   - 非 `None` の場合:
     - `ob_type` の class dict（`tp_dict`）のキー一覧（`PlayerCombatAvatar` の `Start/Stop` メソッドではなく、`CombatVisibilityProbe` オブジェクト自身のメソッド/プロパティ）。
     - instance dict の全属性キー・型・要約値（dict/list/set は `used`/要素数、数値は値）。
     - それらしい結果属性（`visible`, `is_visible`, `occluded`, `blocked`, `blocked_ratio`, `targets`, `cache`, `results`, `last_result`, `primitives`, `smoke` 等）があれば、シナリオ 1/2 で値が変わるか記録。
   - もし `CombatVisibilityProbe` がターゲット別の可視結果を保持していれば、外部読みでそのまま使える可能性がある。
2. ローカル `cp` のその他属性（型・`used`/要素数・先頭要素）:
   - `visible_cache`: dict の `used`、キー一覧（可能ならキー id と値タプル `(time, bool)`）。**敵の `visible_cache` だけでなくローカル `cp.visible_cache` も確認**。値がシナリオ 1/2 で 1↔0 するか、キーが敵 id か自分以外か確認（AI 自身のターゲットキャッシュなら敵 id が入る）。
   - `in_sight_memory`: dict の `used`、キー/値の型と内容。シナリオ 1/2 で変化するか。
   - `is_frame_avatars_visibility`（bool）、`_bomb_line_visible_count`、`is_robot_in_sight`、`newer_near_enemy_dict`（used/内容）、`target_ids`/`target_id`、`near_target_pos`、`is_in_near_aim`。
   - `mark_entities`/`mark_entity_dict`/`mark_pos_dict`/`mark_positions`: マーク対象と可視状態が入るか（通常はマーク UI 用と推定）。
   - `xray_manager` / `xray_entities_list` / `xray_server_cache` / `infrared_scanned_players`: スキル未使用時は空か、使用時に敵 id が入るか。
3. 敵 `CombatAvatar` の `visible_cache`:
   - 敵がボット（AI 制御）の場合、その敵自身の AI が `IsVisible` を呼んでいれば `{target.id: (t, bool)}` が入る。`used>0` ならキー id と値、時間更新の有無（TTL 0.15 秒）を記録。
   - ローカルプレイヤーから見た可視とは別物なので、**敵の `visible_cache` の bool を「敵が見えている」と解釈しない**。ただしローカル `cp.visible_cache` に敵 id が入るなら要検証（`RobotActionBase` がローカルでも動くモードか確認）。
4. class dict のメソッド本体が読める場合（既存の Python 関数オブジェクト読み取り）:
   - `cp` クラスの `StartCombatVisibilityProbe` / `StopCombatVisibilityProbe` / `DoUpdateAvatarsVisibility` / `GetMarkVisibleEnemyIds` / `IsVisible` の関数オブジェクト（`+0x30` code object 等）が生きていれば、`co_names`/`co_consts` から内部属性名を確認する（既存 `worker_e_live/04_probe_code.py` と同様）。呼び出してはいけない。

### 5.4 【実験 C】エンジン/描画フラグの補助確認（必要なら）

- 同敵の native フラグ `+0x130..+0x138` を、射撃・被弾・煙・X 線/サーマルスキル・ダウン・死亡の各状態で記録し、状態遷移との対応を確認。
- `IEntity.IsVisibleByProxy` イベントは外部から購読できないため、対応ビット `+0x132` bit2 の変化を上記 A/B で観測する。
- GPU オクルージョン/可視キューブの内部バッファ走査はコストが高く、今回の read-only 検証では対象外とする。

### 5.5 期待される結論の分岐

- **分岐 1（採用可）**: 実験 A で `IsVisible`（+0x130 bit0）または `IsProxyVisible`（+0x132 bit2）が、シナリオ 1/2 で壁遮蔽に応答する、または実験 B で `combat_visibility_probe` / その他属性がターゲット別可視を保持している。
  - → 追加で部位別の有無（`CombatVisibilityProbe` の内部属性、per-bone 結果）を確認し、無ければエンティティ単位で `visibleCheck` を実装。
- **分岐 2（不採用）**: native フラグはフラスタム/AOI/ロード状態でのみ変化し、壁遮蔽では変化しない。`combat_visibility_probe` も None のまま、または結果を保持しない。
  - → ゲーム内可視状態の外部読みは不可と判断。`VISIBLECHECK.md` に確定結果を追記し、ヒューリスティック（画面内/距離）を「可視」と称さない方針を明記。
- **分岐 3（保留）**: プローブは動くが結果属性が native 側、または条件付き（特定スキル/照準時のみ）で常時使えない。
  - → 条件付き対応にするか、別の外部レイキャスト調査（§6.2）へ。

---

## 6. 代替案の実現性・コスト評価

### 6.1 ゲーム内可視状態の外部読み（本命）

- 上記 §5 の候補を実機で確認するのが最短・最小コスト。native フラグなら敵 1 体あたり 1〜2 バイトの追加読みで済み、既存 ESP の速度への影響はほぼ無い（読み取りキャッシュ/レート制限も不要か、あっても軽微）。
- Python 属性（`combat_visibility_probe` 等）を読む場合は、プローブオブジェクトの解決に数 reads + 毎 tick の辞書走査が必要になる可能性があるため、5〜15 Hz 程度のレート制限とキャッシュを入れる。

### 6.2 外部 read-only での CPU レイキャスト（自前遮蔽判定）

- ゲームの衝突形状（PhysX / 静的シーンメッシュ / ビルディング / 地形）を Game プロセスのメモリから読み取り、SpringBoard 側でカメラ→ボーンへのレイキャストを行う案。
- 現状の調査では PhysX シーン・静的ボディ・衝突メッシュの外部読みレイアウトは未解析。`space.world.PhysicsSpace` の native 構造、シーングラフ、ストリーミングされる建物/地形データの取得は大規模な追加逆解析が必要で、iOS バージョン更新にも弱い。**現時点では非現実的**（別タスク向き）。
- 既存の外部 ESP が可視判定を持つ場合、それはゲーム内フラグ読みか、ゲーム内レイキャスト API 呼び出し（注入）である可能性が高い。今回の read-only 外部読みでは同じ手段は取れない。

### 6.3 画面ピクセル/描画結果による判定

- SpringBoard 側から Game の描画バッファを読む手段は jinsb の `mem.*` / `overlay` にはない（別プロセスの GPU/レンダーバッファ）。画面収録 API 等も外部 read-only の範囲外。
- 非現実的（前提違反・権限・コストの面で不採用）。

### 6.4 近似ヒューリスティック

- 既存の「画面内かつ距離内」は視錐台判定であり、壁裏の敵も画面内なら描画される。**これを可視/不可視の色分けに使うと誤表示になる**。
- 代替として「画面内/距離による強調」を別機能として提供するのは可能だが、オーナー要望の「壁・建物・地形の裏か」には答えない。可視判定と混同しない名称・NOTE が必要。

### 6.5 部位別可視

- ゲーム内に部位別可視状態が無い場合、外部 CPU レイキャストで各ボーン（頭・胴・腕・脚）ごとに遮蔽判定するしかない。§6.2 と同コスト＋複数レイ（例: 15 関節×数レイ）で、現状は非現実的。
- ゲーム内 `CombatVisibilityProbe` が部位別結果を持つ可能性のみ実機で確認する価値がある（低〜中確率）。

---

## 7. 実装方針（可視フィールドが実機確認できた場合の設計案・今回は未実装）

> 現時点で `visibleCheck` prefs / 描画変更 / version bump は**行っていない**。以下は実機確認後に実装する際の設計。

### 7.1 prefs 案（日本語 NOTE、既存パレット機構と整合）

- `visibleCheck`: switch。既定 `false`。ON の時だけ可視状態を読み、枠・スナップライン・ボーン・頭マーカーの色を可視/不可視で変える。OFF 時は新規読み取りゼロ（既存動作と完全互換）。
- 色:
  - `visibleColor`: text。既定 `自動`（`自動`/空/`auto` は既存の敵 `enemyColor` / チームパレット / 味方 `teammateColor` / ボット `botColor` をそのまま使用。有効な hex なら可視時の固定色として使用）。
  - `occludedColor`: text。既定 `#FF453A`（赤系。オーナー要望の「やや暗い色/赤系」の既定例。有効 hex で自由に変更可）。不可視時に枠・スナップライン・ボーン・頭マーカーへ適用。ボットの破線・半透明、味方の既存緑、HP バー色は維持。
  - 必要なら `occludedColor` の既定を `#8E8E93` 等の暗い灰色にも変更可能だが、視認性のため赤系を既定案とする。
- 部位別可視が取れる場合:
  - `visibleCheckParts`: choice（`自動（部位別が取れれば部位別）` / `エンティティ単位`、既定 `自動`）。部位別データが無い/欠けた部位はエンティティ単位の状態にフォールバック。
  - ボーン線は各セグメントの両端の部位可視状態から色を決定（例: 頭と腕だけ可視なら、そのセグメントは可視色、不可視の胴/脚は不可視色）。枠・スナップラインはエンティティの代表状態（多数決またはゲームのエンティティ状態）を使用。
- NOTE 文案（概要）: 「可視チェック: ゲームの可視状態を使い、壁・遮蔽物の裏で見えない敵は枠・スナップライン・ボーンを occludedColor（既定は赤）に変更します。可視時は既存の敵/味方/ボット/チーム色（または visibleColor で固定色）。部位別の可視状態が取得できない場合はエンティティ単位で色分けします。実機で検証済みの方式のみ使用します。」

### 7.2 読み取り・描画統合

- フィールド確定後:
  - native フラグの場合: `rec.native` から `u8(rec.native + 0x130)` / `u8(rec.native + 0x132)` を読むだけ（1〜2 reads/体）。`updateEntities` / `updateDrawCandidateProps` で `rec.vis` を更新し、`buildOps` の item に `visible` を渡す。必要なら 10〜15 Hz にレート制限。
  - Python 属性の場合: 対象オブジェクト/属性を 5〜10 Hz で読み、キャッシュ TTL を持たせる。読めない/未対応型は `unknown`（既存色のまま）として不可視と誤表示しない。
- `drawEntitiesOps`:
  - `base` 決定後、`cfg.visibleCheck` が ON の時だけ `it.visible === false` なら `base = cfg.occludedColor`、`it.visible === true` なら `cfg.visibleColor` が固定 hex の時のみそれを使う。
  - スナップライン・枠（box/corners）・ボーン（poly）・頭マーカーへ同じ `base` を適用。不可視時は alpha を少し下げる等の補助は任意。
- `buildEntityVisual`: 部位別対応時は各ボーンの可視状態を `vis.boneVisible` として返し、`drawEntitiesOps` でセグメントごとに色を選択。
- `espStatus()`:
  - `visible: { enabled, checked, visible, occluded, unknown, source, rateHz, lastAt, reason }` を追加。
  - `entities[]` / `drawnItems[]` に `visible` / `visSource` / `visBits` を追加（デバッグ用）。
- `espSetConfig` / `cfgSummary` に新 prefs を追加。`loadConfig` で `normVisibleColor` 等を追加。

### 7.3 テスト・ドキュメント・リリース（実装時）

- host tests（`tools/test_knivesesp.js`）:
  - `visibleCheck` / `visibleColor`（`自動`/hex/不正値）/ `occludedColor` の正規化。
  - 色選択マトリクス: 敵・チームパレット・味方・ボット × 可視/不可視/unknown。可視時既存色、不可視時 `occludedColor`、unknown は既存色、ボットの破線/半透明維持。
  - 部位別フォールバック: 部位可視配列あり → セグメント別色、一部欠け/無し → エンティティ単位または既存色。unknown を不可視扱いしない。
  - 読み取りゲート: `visibleCheck=false` で新規 reads 0、ON で想定 reads 以下、レート制限/TTL、壊れた値で unknown。
  - `espStatus().visible` のフィールド。
- prefs / NOTE: `source/tweaks/KnivesESP/package.json`、`jinsb/default_source.json`、`esp-repo/packages/com.34306.knivesesp-1.1.18.json`、`esp-repo/repo.json`、version bump（1.1.17→1.1.18）。
- docs: 本 `VISIBLECHECK.md` に実機確認結果・確定 offset/属性・実装方式を追記。必要なら `ESP.md` / release notes にも概要。
- CI: `origin/esp` を merge/rebase 後に push、GitHub Actions 緑、Release IPA の size/SHA256 を記録。

---

## 8. 参照

### 8.1 jinsb（本リポジトリ）

- `source/tweaks/KnivesESP/tweak.js`（v1.1.17、3,947 行）: 可視判定コードなし。`buildEntityVisual` 2829 行〜、`drawEntitiesOps` 2972 行〜、`buildOps` 3227 行〜、`buildStatus` 3686 行〜。
- `source/tweaks/KnivesESP/package.json`（prefs 定義）、`jinsb/default_source.json`、`esp-repo/repo.json`、`esp-repo/packages/com.34306.knivesesp-1.1.17.json`。
- `tools/test_knivesesp.js`（host tests）、`.github/workflows/mcp-overlay.yml`。

### 8.2 knivesout-ios 既存資料（別ワークスペース）

- `C:\Users\szk27\orca\workspaces\knivesout-ios\bullhead\reports\esp-enemy-list.md` と `esp-enemy-list-evidence/`（`fastcap_aykOgbEagyBGziJZ.json`, `fastcap_azY_kA8UUW_AP1D0.json`, `mate_CombatAvatar_full_dump.txt`, `Space_class_keys.txt` 等）。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\piddock\reports\esp-runtime-fields.md`。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\dolphin\reports\worker-h-hp-name-team-external-read.md` / `worker-h-evidence.json`。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\grampus\reports\66-external-memory-esp-recon.md`, `67-external-esp-entities.md`, `68-knives-h5gg-scripts.md`。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\houndshark\reports\esp-function-bindings-b2.md`。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\featherstar\reports\worker-e-old-esp-and-live-api.md`。
- `C:\Users\szk27\orca\workspaces\knivesout-ios\bullhead\reports\60-inner-xor.json`, `65-bformat-module-export-and-index.md`, `22-recovered-python-esp-api.md`, `25-esp-provider-real-api.md`。
- 既存実機証跡: `%TEMP%\espA\classkeys_PlayerCombatAvatar.txt`, `dump_local_PlayerCombatAvatar.txt`, `dump_LOCAL.txt`, `details_LOCAL.txt`, `fastcap_*.json`。
- 復号 Python ダンプ: `C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\pyc-final\`, `pyc-b22-clean\`, `pyc-bformat-modules\`。
- 旧 v20.0 バイナリ: `C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\Game`（118,864,240 B、`_PyRuntime` RVA `0x6CDB9C0` 等は既存レポートと一致）。

### 8.3 本レポートの静的解析メモ（再現用）

- `IEntity.IsVisible` 記述子ブロック: ファイルオフセット `0x58440f0`（`IEntity` 名 `0x58440f0`、型 `bool` `0x5844100`、プロパティ名 `IsVisible` `0x5844110`、フル名 `IEntity.IsVisible` `0x5844120`、getter ポインタ `0x5844140` → RVA `0xcb3594`、setter ポインタ `0x58441d8` → RVA `0x40944f8`）。
- `0x40944f8`: `[x1+0x130]` bit0 を読み書き（`and #0xfe` / `orr`）。`0x4094a50`: `[x1+0x132]` bit2（IsProxyVisible、`and #0xfb` / `orr ..., lsl #2`）。`0x4094b34`: `[x1+0x132]` bit5（IsClientAoiHidden、`and #0xdf` / `orr ..., lsl #5`）。`0x40949b8`: `[x1+0x132]` bit0（IsThermalVisible）。
- `PyIEntity` getset: `IsVisible` get RVA `0x22b3300` / set `0x22b3340`（report `esp-function-bindings-b2.md` と一致）。`IsVisibleByProxy` はファイルオフセット `0x5848410` のイベント記述子で getter ではない。
- 復号 Python: `pyc-b22-clean/24415.bin`（`RobotActionBase`）の `IsVisible` / `_IsVisible` / `VisibleCheck` / `InitValForRobotAttack` / `ResetAIData`。`pyc-b22-clean/1023.bin`（`ToySoldierAction.VisibleCheck`）。B 形式スタブ `gclient/util/combat_visibility_probe.pyc`。
