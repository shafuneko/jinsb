# BULLETSPEED — AutoAim リード用「武器ごとの弾速」と現在武器の外部 read-only 取得調査

作成: 2027-01-02 / 更新: 2027-01-02（実機結果反映）/ 担当: BulletSpeed 調査ワーカー
対象: `shafuneko/jinsb` ブランチ `esp`（基点 `c46fb54`、KnivesESP v1.1.21 の AutoAim リード/フック実装を参照）、荒野行動 iOS v20.0（`com.netease.ko`、build 238）
関連: [AUTOAIM.md](AUTOAIM.md) / [AUTOAIM_RESEARCH.md](AUTOAIM_RESEARCH.md) / [ESP.md](ESP.md) / `tools/bulletspeed_probe.js` / `tools/bulletspeed_helper.js` / `tools/weapon_bullet_speed_table.json`

> **範囲**: 静的分析 + Breaker が実施した実機結果（iPad13,4 M4A1、Token 9069…、Game アタッチ）の反映。**本ワーカーは実機 MCP を触っていない**。
> 対象データ: 復号 Python 18,902 モジュール（`C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\` の `pyc-final` / `pyc-b22-clean` / `pyc-bformat-modules`）、`dumps/Game`（v20.0 arm64、VA = fileoff + 0x100000000）、既存レポート、KnivesESP の JS。
> **確度表記**: `[確認済み]` = 静的解析（バイトコード/バイナリ/文字列）または既存実機証跡で裏付け。`[高確度]` = 静的根拠が強いが実機未確認。`[推定]` = 名前・文脈からの推定。`[未検証]` = 今回の範囲では確認できず、実機確認が必要。

---

## 0. 結論サマリ（先に）

| 問い | 結論 | 確度 |
|---|---|---|
| 現在武器をゲーム内 Python はどう取るか | `genv.combat_player.GetCurrentWeapon(True)` が装備オブジェクトを返す。装備オブジェクトは `.equip_proto`（武器射撃パラメータの dict 状）、`.guid`、`.item_id`、`.ammo`、`.max_ammo`、`.proto`、`.skin_id` を持つ。加えて `genv.combat_player.cur_weapon_guid`、`genv.combat_player.equip_mgr.equip_dict`（guid→装備オブジェクト dict）、`model.current_weapon_guid` が使われる。 | `[確認済み]`（静的: 復号 Python の実コード） |
| 外部 read-only（Game 注入なし）で現在武器を取れるか | **実機で確認済み**: `combat_player` の asiocore prop `cur_weapon_guid`（文字列 guid）・`last_gun_guid`、`equip_mgr`（`CEquipmentMgr*`）が取れる。`model`（`BattleRoyaleModel`）の managed-dict に `_current_weapon_guid`・`weapon_dict`（Python dict）・`cur_weapon_info`（`WeaponInfo`）がある。v2 helper は (M) `model.weapon_dict[guid]` / `cur_weapon_info` → `equip_proto`、(E) `combat_player.prop.equip_mgr` → `equip_dict` → `equip_proto`、(T) `item_id`/`equip_id`/名前 → 同梱の静的テーブル、の順で読む。**`equip_proto` 実読みの最終確認は次回実機実行**。 | `[確認済み]`（prop/model の所在・型） / `[高確度]`（`equip_proto` 読み出し実装） / `[未検証]`（次回実行での値） |
| 弾速はどこにあるか | **装備データ行の `equip_proto` に直接ある**。`bullet_speed`（既定 600）、`original_shoot_speed`（既定 600）、`air_damping`（既定 0.0001）、`gravity`（既定 12）、`shoot_speed`（**発射間隔・秒。弾速ではない**）。`gshare/spell_core/spell_core_main.py::GetShootInfo` が `shoot_optimation`（= `add_bullet_damp_and_g`）の真偽で `original_shoot_speed` と `bullet_speed` を使い分け、`weapon.CalcPartsEffectedParam('bullet_speed_parts', speed)` を適用する。 | `[確認済み]`（フィールドと式） |
| 武器ごとの弾速値は回収できたか | **回収済み**。`equip_data_0.py` の bindict blob を復号し、`combat_item_data_0.py` + 英語/日本語ローカライズ文字列プールと結合して **武器名 → 弾速の表 358 行（重複排除後）** を `tools/weapon_bullet_speed_table.json` に保存。M4A1: `bullet_speed=880`, `original_shoot_speed=500`, `gravity=12`。AK-47: `715 / 600`, `gravity=12`。AWM: `1600 / 900`, `gravity=3`。UZI: `350 / 300`。 | `[確認済み]`（静的デコード。raw `pyc-final` の一部バイト破損は prefix-XOR 長を再探索して修正） |
| 直接読み vs ID→表 | **`equip_proto` が実行時 Python dict として読めれば直接読みが最優先**（スキン/バリアント/パーツ補正を反映できるため）。v2 helper は `model.weapon_dict[guid]`/`cur_weapon_info` → `prop.equip_mgr` → `equip_dict` の順で試し、読めない場合は `item_id`/`equip_id`/名前から同梱の静的テーブル（helper に埋め込み済み）。どちらも不可なら prefs フォールバック（既定 800 m/s）。 | 実装済み・次回実機で確認 |
| 速度フィールドはどちらを使うべきか | `bullet_speed` が実銃の銃口初速に近い値（M4A1 880、AK-47 715、AWM 1600/910、Kar98k 1000 等）で、名前も「bullet speed」。`original_shoot_speed` は `add_bullet_damp_and_g` が真のとき `gravity`/`air_damping` と一緒に使われる値（M4A1 500、AK-47 600 等）。**通常射撃がどちらの分岐かは復号 Python だけでは確定できない**（呼び出し元が B 形式/Cython 側）。既定は `bullet_speed` とし、`original_shoot_speed` に切り替えられる設定を用意して実機 A/B で確定するのを推奨。 | `[高確度]`（`bullet_speed` が名前・実銃値と整合） / `[未検証]`（通常射撃の分岐） |
| 実機検証 | **v2 helper** を `script_eval` でロード → `__bsBulletSpeedInfo()` / `autoAimWeaponBulletSpeedProvider({})`。M4A1 で `{speed:880, source:'equip_proto.bullet_speed', weapon:'M4A1', weaponId:'3'}`、AK-47 で `{speed:715, ...}` が期待値。詳細手順と既実施の実機結果は §4。 | — |

**最重要の注意**:
- 静的テーブルの `bullet_speed`/`original_shoot_speed` は**装備行の素の値**。`GetShootInfo` は最後に `CalcPartsEffectedParam('bullet_speed_parts', speed)` を呼ぶため、パーツ（銃口/バレル等）で弾速が変わる場合は実行時の補正後速度が正となる。`equip_data_0` 内で `bullet_speed_parts` を持つ行は特殊パーツ `id=330000000`（値 1000.0）のみで、通常パーツ（3019 等）には無い `[確認済み]`（静的）。
- `us_weapon_data_0.py`（US モード/別テーブルと推定）には `name` + `bullet_velocity` があり、M4A1=850、AK47=850、M700=600 と `equip_data_0` の値（880/715）と異なる `[確認済み]`（静的）。通常モードの装備表ではない可能性が高いので主ソースにはしない（§2.4）。

---

## 1. 現在装備/使用中の武器の取得

### 1.1 復号 Python で確認した実コード `[確認済み]`

| モジュール / 関数（行） | コード（要約） | 意味 |
|---|---|---|
| `gshare/spell_core/spell_core_main.py`（id 32188）`GetShootInfo` L343 | `weapon = caster.GetCurrentWeapon(True)` → `weapon_proto = weapon.equip_proto` → `.get('bullet_speed' / 'original_shoot_speed' / 'air_damping' / 'gravity' / ...)` → `weapon.CalcPartsEffectedParam('bullet_speed_parts', speed)` | 射撃時の弾速・重力・減衰を決める本体。`caster` は自プレイヤー/ロボットのアバター。 |
| 同 `GetShootInfoWithoutCasterWeapon` L396 | `equip_proto.get('bullet_speed', 600)`、`damping=0`, `g=0` | caster 武器なしスペル用。`bullet_speed` を使用。 |
| `gclient/ui/uimain/main_bottom_weapon_console_ui.py`（id 12232）`UpdateGunList` L406 / `UIRefreshWeaponAmmo` L451 | `cur_weapon = genv.combat_player.GetCurrentWeapon(True)`; 比較は `cur_weapon.guid`; 弾薬は `cur_weapon.ammo` / `cur_weapon.max_ammo` / `cur_weapon.item_id` | 装備オブジェクトのフィールド確認。 |
| `gclient/ui/uimain/main_bottom_middle_battle_royale.py`（id 14726）`RefreshWeapon` L3450、`GetSortWeaponList` L3235 | `last_weapon_guid = genv.combat_player.cur_weapon_guid`; `player.GetCurrentWeapon(True)`; `player.equip_mgr.Get(guid)` | `cur_weapon_guid` は現在武器 guid。equip_mgr は guid で装備を引ける。 |
| `gclient/ui/uimain/main_top_left_ui.py`（id 11271）`RefreshWeapon` L5721 | `equip = genv.combat_player.equip_mgr.equip_dict.get(selected_guid)`; `equip.skin_id`; `equip.proto` | **`equip_mgr.equip_dict` は guid → 装備オブジェクトの Python から見える dict**。 |
| `gclient/ai/components/robot_action_patch_component.py`（id 24415）`PreBombAttack` L2282–2287、`IsAvailableBomb` L2196 | `self.equip_mgr.equip_dict.get(self.model.current_weapon_guid)` → `bomb.equip_proto['spell_list']`; `equip_dict.values()` | `model.current_weapon_guid` も guid 源。装備オブジェクトの `equip_proto` は dict 状（`.get`/`[]`/`in`/`.items` が使われる）。 |
| `gclient/ui/uimain/front_sight.py`（id 46735）`ModifyEquipProto` L1923 | `weapon.equip_proto` を `.get('id')` / `.items()` で読み、`equip_data.data[new_id]` の items をコピーして `dict` を構築 | `equip_proto` はマッピング（`equip_data` の行データ由来）。 |
| NoaMod 復号スニペット（既存レポート） | `combat_player.GetCurrentWeapon(True).ammo`、`.spell_mgr.current_spell.spell_id` | 実機 Python 文脈でこの API が実在（外部注入側の証拠）。 |

- 装備オブジェクトの型: `gclient/combat_avatarmembers/cimp_equipment_combat.pyc` に `CEquipmentMgr` / `CEquipment` / `CGunSkinKill` / `CGunSkinSettings`、`gclient/avatarmembers/cimp_equipment.pyc` / `cimp_combat_weapon*.pyc` が `PlayerAvatarMember` として合成される `[確認済み]`（B 形式スタブのクラス名）。
- `PlayerAvatar` の instance dict は実機で 1,303 キー、`setting` は instance dict に無く MRO の descriptor だった（[AUTOAIM_RESEARCH.md](AUTOAIM_RESEARCH.md) §11.1–11.2）。**実機（2027-01-02、iPad13,4）では `PlayerCombatAvatar`（`@0x1457ee200`）の instance dict に武器関連キーが無く（`cur_weapon_guid` / `equip_mgr` は asiocore prop 側）、`model` は instance dict から取得できた** `[確認済み]`（実機 `__bsQuick`）。`equip_mgr` / `cur_weapon_guid` の所在は instance dict 前提にせず、asiocore prop・model managed dict・MRO descriptor を順に確認する必要がある（v2 helper は実装済み）。

### 1.2 外部 read-only の候補経路

```
genv (ClientEnv)
 ├─ combat_player (PlayerCombatAvatar)   ※実機: instance dict entries 0（武器関連）
 │   ├─ asiocore property map (E+0x20 → ds → shared → P1 → ... → props_type hash map)
 │   │     ├─ cur_weapon_guid = "azfoAkIaqQ+IDI7e" (std::string, 現在武器 guid)   [実機確認済み]
 │   │     ├─ last_gun_guid  = 同上                                           [実機確認済み]
 │   │     └─ equip_mgr = CEquipmentMgr@0x1369910c0 (PyObject*)                [実機確認済み]
 │   │           └─ equip_dict (dict: guid -> CEquipment)
 │   │                 └─ equip: guid / item_id / equip_proto / proto / ammo / max_ammo / skin_id
 │   │                       └─ equip_proto: bullet_speed / original_shoot_speed / air_damping / gravity / shoot_speed / capacity / gun_type / model_id / sight_graph ...
 │   └─ instance dict: model = BattleRoyaleModel@0x14e6b1160                   [実機確認済み]
 │         ├─ _current_weapon_guid = "azfoAkIaqQ+IDI7e" (managed-dict)         [実機確認済み]
 │         ├─ weapon_dict = dict@0x13686cd40 (guid -> WeaponInfo)              [実機確認済み]
 │         ├─ cur_weapon_info = WeaponInfo@0x164277b60                         [実機確認済み]
 │         └─ WeaponInfo: weapon_guid / equip_proto / proto / ammo / ammo_extra / weapon / is_tmp_equip
 │               └─ equip_proto: bullet_speed / original_shoot_speed / air_damping / gravity / shoot_speed ...
 └─ player (PlayerAvatar) — 参考: 同じく equip_mgr があるか probe で確認
```

| 経路 | 内容 | 確度 |
|---|---|---|
| **M. `model.weapon_dict` / `cur_weapon_info` → `equip_proto`（v2 helper の第一経路）** | `combat_player` instance dict の `model` → managed-dict の `_current_weapon_guid` / `weapon_dict` / `cur_weapon_info` を読む。`weapon_dict[guid]`（guid 文字列キー一致）または `cur_weapon_info` の `WeaponInfo` から `equip_proto` を取得。`WeaponInfo` の属性が instance dict に無い場合は C 構造体先頭 0x200 バイト内の dict ポインタ（`equip_proto`/item proto）も走査する。 | `[確認済み]`（model のキー・`weapon_dict`/`cur_weapon_info` の所在と型） / `[高確度]`（`WeaponInfo.equip_proto` の読み出し） / `[未検証]`（次回実機での値） |
| **E. `prop.equip_mgr` → `equip_dict` → `equip_proto`（v2 helper の第二経路）** | `combat_player` の asiocore prop `equip_mgr`（実機: `CEquipmentMgr@0x1369910c0`）を取得。`CEquipmentMgr` の instance dict / MRO `member_descriptor` / C 構造体内の dict ポインタから `equip_dict` を探し、guid 一致の `CEquipment` の `equip_proto` を読む。 | `[確認済み]`（prop `equip_mgr` が取れる） / `[高確度]`（`equip_dict` が dict として読める） / `[未検証]`（走査結果） |
| **T. 名前/ID のみ → 静的テーブル（v2 helper の第三経路）** | `equip_proto` が読めず `item_id` / `equip_id` / `model_id` / `weaponName` だけ読める場合は `tools/weapon_bullet_speed_table.json` 由来の同梱テーブル（helper 埋め込み）を引く。`WeaponInfo.proto` の `name` / `equip_id` も利用。 | `[確認済み]`（表は回収済み・helper に埋め込み済み） / `[未検証]`（ID/名前の外部読み取り） |
| **D. 不可の場合** | AutoAim の `cfg.autoAimBulletSpeed`（既定 800）へフォールバック（provider が `null` を返す）。 | 実装済み（v1.1.21 フック） |

- `combat_player` の instance dict 走査は `maxN=16384`、`model` の managed dict 走査は `maxN=8192` で全エントリを舐める（先頭 256/512 件だけ見るとキーを見落とすため）。
- `equip_proto` は `front_sight.py` で `.get()` / `.items()` / `in` が使われ、`ModifyEquipProto` では `equip_data.data[new_id].items()` をコピーして plain `dict` を作る。実行時 `equip_data` の行が plain dict なら `__bsDict` でそのまま読める。もし `bindict.BinDict` 等の C オブジェクトなら `typeName` が dict 以外になるので、probe/helper は C 構造体先頭 0x200 バイト内の dict ポインタも走査する（`__bsEmbeddedDicts` / `__bswEmbeddedDicts`。`__bsReadEquip` は `protoType` / `epSource` / `embeddedProtoCandidates` を返す）。
- **実機の重要な訂正**: `combat_player` の instance dict には武器関連キー（cur_weapon_guid / equip_mgr）が無く、`equip_mgr` は asiocore prop として `CEquipmentMgr` ポインタで取得できた。`cur_weapon_guid` も prop が文字列 guid を返す。v1 helper は instance dict / member descriptor しか見ていなかったため `equip_mgr not reachable` で失敗した → v2 で prop 経路と `model.weapon_dict`/`cur_weapon_info` 経路を追加。

---

## 2. 弾速の在処

### 2.1 `GetShootInfo` の式（復号 Python id 32188、L343–393） `[確認済み]`

復元したバイトコードから読み取った実装（要約）:

```python
def GetShootInfo(caster, spell_attack_range, aim_when_near_wall, shoot_optimation):
    weapon = caster.GetCurrentWeapon(True)
    if not weapon: return None
    weapon_proto = weapon.equip_proto
    if not weapon_proto: return None
    shoot_context = ShootContext()
    shoot_context.front_sight_pos = gui.main_ui.GetShootPos()
    add_bullet_damp_and_g = shoot_optimation
    if add_bullet_damp_and_g:
        damping = weapon_proto.get('air_damping', 0.0001)
        g = weapon_proto.get('gravity', 12)
        bullet_fly_speed = weapon_proto.get('original_shoot_speed', 600)
    else:
        damping = 0
        g = 0
        bullet_fly_speed = weapon_proto.get('bullet_speed', 600)
    bullet_fly_speed = weapon.CalcPartsEffectedParam('bullet_speed_parts', bullet_fly_speed)
    scatter_base = weapon_proto.get('mod_scatter_base', 100)
    scatter_dis = weapon.CalcScatter()
    if caster.GetCurAimType() == cconst.AIM_TYPE_NONE:
        scatter_dis = weapon.CalcPartsEffectedParamPercent('waist_shot_scatter', scatter_dis)
    ...  # start_pos / shoot_dir を GetWeaponShootInfo / gui.main_ui.GetShootDir から取得
    attack_range = weapon.CalcPartsEffectedParam('attack_range', spell_attack_range)
    shoot_context.start_pos = start_pos
    shoot_context.shoot_dir = shoot_dir
    shoot_context.attack_range = attack_range
    shoot_context.bullet_fly_speed = bullet_fly_speed
    shoot_context.add_bullet_damp_and_g = add_bullet_damp_and_g
    shoot_context.damping = damping
    shoot_context.g = g
    return shoot_context
```

`GetShootInfoWithoutCasterWeapon`（L396）は `bullet_speed`（既定 600）のみを使い、`damping=0`, `g=0`。

- **`bullet_speed` と `original_shoot_speed` は別物**。`shoot_optimation`（`add_bullet_damp_and_g`）が真なら `original_shoot_speed` + `gravity` + `air_damping` の弾道、偽なら `bullet_speed` で重力/減衰なし。`GetShootInfo` の呼び出し元は B 形式/Cython 側にあり復号 Python の完全コードには現れないため、**通常射撃がどちらの分岐かは静的には未確定** `[未検証]`。
- 単位は **m/s** と判断できる `[高確度]`: `GetMissileTargetPos`（同 32188、L1428）で `dist = clamp(speed * bounce_time, ..., 300)` と距離上限 300（m）で計算しており、速度×秒がメートルになる。ESP/AutoAim の world 座標もメートル相当（身長 ~1.7m、カメラ fov 39.4°）。
- **`shoot_speed` は弾速ではない** `[確認済み]`: AWM 1.85、M4A1 0.084、UZI 0.048 など秒単位の発射間隔・ボルトサイクル値で、`GetShootInfo` からは参照されない。混同しないこと。

### 2.2 弾速フィールド一覧（`equip_data_0.py` の行スキーマ） `[確認済み]`（静的デコード）

| フィールド | 型 | 既定値（コード） | 例（M4A1 / AK-47 / AWM） | 意味 |
|---|---|---|---|---|
| `bullet_speed` | float | 600 | 880 / 715 / 1600（別 AWM 行 199 は 910） | 通常（`shoot_optimation=False`）ブランチの弾速。実銃の初速に近い。 |
| `original_shoot_speed` | float | 600 | 500 / 600 / 900 | `add_bullet_damp_and_g=True` ブランチの弾速（`gravity`/`air_damping` 併用）。 |
| `air_damping` | float | 0.0001 | 0.0 / 0.0 / 0.0 | 空気減衰。表ではほぼ 0.0（水陸両用 ADS/APS のみ 0.0015）。 |
| `gravity` | float | 12 | 12 / 12 / 3 | 弾の重力加速度（m/s²）。 |
| `shoot_speed` | float | — | 0.084 / 0.1 / 1.6 | **発射間隔（秒）**。弾速ではない。 |
| `shoot_speed_semi_auto` | float | — | 0.205 等 | セミオート時の間隔。 |
| `bullet_speed_parts` | float | — | 特殊パーツ行 `id=330000000` のみ 1000.0 | `CalcPartsEffectedParam` 用のパーツ補正値。通常パーツには無い。 |
| `capacity` / `gun_type` / `model_id` / `item_id` / `sight_graph` | int/str | — | 32・1・11003・3・`m4_Sight.graph` | 表示・識別用。スキン判別や表引きに使える。 |

`equip_data_0`（id 53570）の 12,797 行のうち `bullet_speed` を持つのは 570 行、`original_shoot_speed` は 827 行 `[確認済み]`。`combat_item_data` の 45,601 行と結合すると 10,018 の武器/スキン行、重複排除で 773 統計パターン。うち基本武器名（スキン接尾辞 `:` なし）を 358 行に整理したものが `tools/weapon_bullet_speed_table.json`。

### 2.3 回収した武器名 → 弾速の数値例（抜粋）

`tools/weapon_bullet_speed_table.json` から抜粋（英語名は `gclient/data_lang/data_en/combat_item_data_0`、日本語名は `data_jp`、弾速は `gclient/data/equip_data_0`）:

| 武器名（英） | equip_id | item_id | bullet_speed | original_shoot_speed | gravity | air_damping | shoot_speed | capacity | gun_type |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| M4A1 | 3 | 3 | 880.0 | 500.0 | 12.0 | 0.0 | 0.084 | 32 | 1 |
| M4A1（別バリアント） | 197 | 197 | 880.0 | 500.0 | 12.0 | 0.0 | 0.086 | 30 | 1 |
| AK-47 | 5 / 198 | 1 / 198 | 715.0 | 600.0 | 12.0 | 0.0 | 0.094 / 0.1 | 30 | 1 |
| M16A4 | 10 | 8 | 880.0 | 500.0 | 12.0 | 0.0 | 0.084 | 30 | 1 |
| SACR-L Rifle（SCAR-L） | 6 | 2 | 870.0 | 500.0 | 12.0 | 0.0 | 0.086 | 30 | 1 |
| M27 Rifle | 8 | 5 | 880.0 | 500.0 | 12.0 | 0.0 | 0.084 | 30 | 1 |
| QBZ-95 Rifle | 7 | 4 | 900.0 | 500.0 | 12.0 | 0.0 | 0.085 | 45 | 1 |
| AUG | 9 | 6 | 715.0 | 500.0 | 12.0 | 0.0 | 0.073 | 42 | 1 |
| G36C | 99 | 109 | 800.0 | 500.0 | 12.0 | 0.0 | 0.076 | 30 | 1 |
| AKAlpha | 17 | 27 | 760.0 | 500.0 | 12.0 | 0.0 | 0.094 | 30 | 1 |
| AK14 | 92 | 30 | 750.0 | 600.0 | 12.0 | 0.0 | 0.094 | 30 | 1 |
| M249 | 232 | 232 | 900.0 | 500.0 | 12.0 | 0.0 | 0.083 | 65 | 1 |
| MP5 | 31 | 31 | 400.0 | 300.0 | 12.0 | 0.0 | 0.063 | 30 | 3 |
| UZI | 33 | 33 | 350.0 | 300.0 | 12.0 | 0.0 | 0.048 | 30 | 3 |
| Thompson SMG | 87 | 85 | 450.0 | 350.0 | 12.0 | 0.0 | 0.065 | 35 | 3 |
| P90 | 84 | 39 | 400.0 | 300.0 | 12.0 | 0.0 | 0.057 | 50 | 8 |
| AWM | 42 | 42 | 1600.0 | 900.0 | 3.0 | 0.0 | 1.6 | 5 | 10 |
| AWM（別行） | 199 | 199 | 910.0 | 900.0 | 3.0 | 0.0 | 1.85 | 5 | 10 |
| M24 | 41 | 41 | 1000.0 | 830.0 | 7.0 | 0.0 | 1.6 | 5 | 10 |
| Mauser Sniper Rifle（Kar98k） | 44 | 44 | 1000.0 | 880.0 | 9.0 | 0.0 | 1.75 | 5 | 10 |
| M860（ショットガン） | 21 | 21 | 360.0 | 200.0 | 0.0 | 0.0 | 0.45 | 5 | 11 |
| SK12（ショットガン） | 22 | 22 | 350.0 | 200.0 | 0.0 | 0.0 | 0.2 | 8 | 1 |
| Crossbow | 47 | 47 | 800.0 | 500.0 | 0.0 | 0.0 | 0.35 | 1 | 1 |

- 表は基本武器名（`:` を含むスキン名を除外）358 行。全行は `tools/weapon_bullet_speed_table.json` を参照。スキンでも `equip_id` が異なると値が違う場合がある（例: M4A1 に `bullet_speed=850` のバリアント `equip_id=353000156` が存在）。**実行時読みが可能ならそちらを優先**。
- 追加テーブル `equip_data_1_0`（89 行、例: id 118: 880/500）、`equip_249_data_0`（53 行、例: 100000014: 850/600）、`equip_201_data_0`（102 行、例: 118: 880/500）、`equip_266_data_0` / `equip_257_data_0`（13 行、例: 201: 900、196: 880、200: 800）も同じスキーマでデコード確認済み `[確認済み]`（静的）。
- `us_weapon_data_0`（id 49636、3 行）は `name` と `bullet_velocity` を持ち、M4A1=850.0、AK47=850.0、M700=600.0 `[確認済み]`（静的）。`equip_data_0` の M4A1 880 / AK-47 715 と一致しないので、別モード/別用途の上書きテーブルと推定 `[推定]`。通常の AutoAim では使わない。

### 2.4 静的データの復号について（再現メモ）

- 復号 Python の `gclient/data/*_0.py` は `data = bindict(<バイト列>)` という形で、埋め込みバイト列が NetEase bindict 形式 `[確認済み]`。
  - 形式は `Game` バイナリ内の `bindict` モジュール（`Module bindict (g66ext).`）のデコーダを逆アセンブルして特定: 先頭 `u32 nstrings`、`u32 offsets[n+1]`、文字列プール、`end` に `u32 root_rel`（`end` 基準）、ノードは 1 バイトタグ（下位 4bit=型、上位 4bit=フラグ）。型 1=varint int（flag 0x10 で zigzag）、2=float（0x10 f32 / 0x20 f64）、3=bool、4=None、5=文字列プール index、6=Map/Struct（0x80 で StructDef、0x40 で offset エントリ）、7=Array（0x20 要素型、0x40 offset エントリ）、8=Set、9=FieldMask、0xb=相対 offset 参照。行は `0x86` StructDef（FieldMask 参照 + 省略可能フィールドのビットセット）で、`FieldMask` は `nfields`, `nopt`, `(文字列 index varint, 型タグ byte)` の列。ルートは `0x76` MapNode（key=int, value=ref）で、末尾に (hash32, pair offset32) の配列 + (key, ref) ペア列を持つ。
  - **注意**: `dumps/pyc-final` / `dumps/pyc-A108` の一部データテーブルは prefix-XOR 長の誤選択で局所的にバイトが壊れていた `[確認済み]`（例: `equip_data_0` の string offsets 230..244、`equip_249_data_0` の count バイト、`combat_item_data_0` の offsets ゼロ化）。直接 zstd リソースの prefix XOR 長 k を再探索し、正しい k で再デコードして値を検証した。使用した k: `equip_data_1_0`=96、`equip_249_data_0`=108、`equip_data_0`=120、`us_weapon_data_0`=116、`weaponinfo_detail_data_0`=128、`data_lang/data_jp/combat_item_data_0`=116、`data_lang/data_en/combat_item_data_0`=117、`combat_item_data_0`(本体)=104（本体は string pool がゼロ長で、文字列はローカライズ `_0` プールを差し替えて 45,601 行をデコード）。同じクリーン blob からデコードした武器関連フィールドは候補 k 間で一致することを確認。
- 既存レポートの `18,902` モジュール（`pyc-final` 7,327 + `pyc-b22-clean` 2,556 + `pyc-bformat-modules` 9,019）を検索し、武器弾速関連の文字列は `equip_*_data_0` と `gshare/spell_core/spell_core_main.py` に集中していた。`Game` バイナリの平文 ASCII には `bullet_speed` / `original_shoot_speed` は 0 件（データは bindict 圧縮/難読化側）。

---

## 3. AutoAim 統合案

### 3.1 実行時取得の推奨フロー（`tools/bulletspeed_helper.js` v2 実装済み・次回実機で最終確認）

1. `py.slots['combat_player']`（無ければ `instanceCollect(py.genv, ['combat_player'])`）で `genv.combat_player` ポインタ取得。
2. `cur_weapon_guid`（文字列 guid）を次の順で取得:
   - (a) `combat_player` instance dict の `cur_weapon_guid` / `current_weapon_guid`
   - (b) `model`（`combat_player.model`）の managed-dict / attrs の `_current_weapon_guid` / `current_weapon_guid` / `cur_weapon_guid`（**実機確認済み: `_current_weapon_guid`**）
   - (c) `combat_player` の asiocore prop `cur_weapon_guid` / `current_weapon_guid` / `weapon_guid`（**実機確認済み: `prop.cur_weapon_guid`**、`last_gun_guid` は予備）
   - (d) MRO `member_descriptor`
3. **Path M（第一経路）**: `model` の managed-dict から `weapon_dict`（dict: guid → `WeaponInfo`）と `cur_weapon_info`（`WeaponInfo`）を読み、`weapon_dict[guid]` の完全一致キーを優先して選択（guid 不明時のみ `cur_weapon_info` → 先頭候補）。選択した `WeaponInfo` の `equip_proto` / `proto` を instance dict → MRO `member_descriptor` → C 構造体先頭 0x200 バイト内の埋め込み dict ポインタの順で読む。`WeaponInfo.proto`（item proto）から `name` / `equip_id` / `item_id` を取得。
4. **Path E（第二経路）**: `combat_player` の asiocore prop `equip_mgr`（**実機確認済み: `CEquipmentMgr@0x1369910c0`**）→ `CEquipmentMgr` の instance dict / MRO `member_descriptor` / C 構造体内の dict ポインタから `equip_dict`（guid → `CEquipment`）を取得 → guid 一致の `CEquipment` の `equip_proto` を読む。
   - guid が取れない場合、**銃器らしい equip が 1 個だけ**ならそれを使い、複数なら推測しない（primary/secondary を誤るため）。
5. **Path T（第三経路）**: `equip_proto` が読めず `item_id` / `equip_id` / `model_id` / `weaponName` だけ読める場合は、`tools/weapon_bullet_speed_table.json` から生成して helper に埋め込んだ基本武器テーブルを引く（`table.bullet_speed` / `table.original_shoot_speed`）。
6. 選択した速度フィールドは既定 `bullet_speed`。`__bsSetSpeedField('original_shoot_speed')` で切替可能（`__bsBulletSpeedInfo().field` に反映）。`bullet_speed` / `original_shoot_speed` / `gravity` / `air_damping` / `shoot_speed` / `capacity` / `gun_type` / `model_id` を返す。
7. キャッシュ TTL は既定 500ms（`__bsSetTtl(ms)`）。guid が変わったら即再取得（`weapon_dict` の guid キー一致を優先するため、切替直後の `cur_weapon_info` 遅延にも耐える）。取得失敗時は `{ok:false}` を返し、provider は `null` → AutoAim の prefs（800 m/s）フォールバック。

実機で失敗した場合の診断は `__bsWeaponDebug()`（helper 単体で完結。`cpProps` / `cpAttrs` / `modelAttrs` / `modelWeapon` / `equipMgr` / `equipMgrAttrs` / `equipMgrEmbedded` / `equipDictCandidates` / `info` / `lastError` を返す）または `tools/bulletspeed_probe.js` の `__bsQuick()` / `__bsWeaponProbe()` を使う。

### 3.2 AutoAim フックとの接続（KnivesESP v1.1.21 / `c46fb54` 時点の実装に合わせたアダプタ）

`source/tweaks/KnivesESP/tweak.js`（v1.1.21、L1442–1459）では次のフックが用意されている（v1.1.20 から契約は不変）:

```js
// v1.1.21 実装: globalThis.autoAimWeaponBulletSpeedProvider(rec) を最初に探す
function autoAimWeaponBulletSpeed(rec) {
    var speed = cfg.autoAimBulletSpeed, source = 'pref', weapon = '', weaponId = '';
    ...
    var fn = globalThis.autoAimWeaponBulletSpeedProvider || globalThis.autoAimWeaponBulletSpeed;
    if (fn) {
        var r = fn(rec);
        if (typeof r === 'number' && r >= 50 && r <= 3000) { speed = r; source = 'hook'; }
        else if (r && typeof r === 'object' && fin(r.speed) && r.speed >= 50 && r.speed <= 3000) {
            speed = r.speed; source = r.source || 'hook';
            weapon = r.weapon || r.weaponName || '';
            weaponId = (r.weaponId !== undefined && r.weaponId !== null) ? String(r.weaponId) : '';
        }
    }
    speed = clamp(speed, 100, 2000);
    return { speed: speed, source: source, weapon: weapon, weaponId: weaponId };
}
```

- 重要: フックが受けるのは **`speed`** プロパティ（`bulletSpeed` ではない）、武器名は **`weapon`**（`weaponName` も可）。タスク文面の `{weaponId, weaponName, bulletSpeed, source}` は `autoAimWeaponBulletSpeedInfo()` がその形で返し、`autoAimWeaponBulletSpeedProvider(rec)` が AutoAim 形式 `{speed, source, weapon, weaponId, field, originalShootSpeed, gravity, airDamping, ...}` に変換する。
- `tools/bulletspeed_helper.js` をロードすると `globalThis.autoAimWeaponBulletSpeedProvider` が自動設定される（`__bsInstallProvider()` でも再設定可、`__bsUninstallProvider()` で解除）。
- 実機で期待される provider の返り値（M4A1 / item 3）:
  ```js
  { speed: 880, source: 'equip_proto.bullet_speed', weapon: 'M4A1', weaponId: '3',
    field: 'bullet_speed', originalShootSpeed: 500, gravity: 12, airDamping: 0,
    shootSpeed: 0.084, capacity: 32, gunType: 1, guid: 'azfoAkIaqQ+IDI7e', itemId: 3,
    sourcePath: 'model.weapon_dict[azfoAkIaqQ+IDI7e]' }
  ```
  AK-47 に切り替えると `speed:715`, `weaponId:'198'`, `weapon:'AK-47'`, `sourcePath:'model.weapon_dict[...]'`（または `equip_mgr...`）。静的テーブル経由なら `source:'table.bullet_speed'`。
- 実機で `__bsBulletSpeedInfo()` が `ok:false` のときは provider が `null` を返し、AutoAim は既存の `pref`（800 m/s）に落ちる。`source` が `'pref'` か実読みかは `espStatus().autoAim.lead.bulletSpeedSource` で判別できる。
- AutoAim 側への推奨（本ワーカーは `tweak.js` を変更していない）:
  - `autoAimGravity` は v1.1.21 では独立した pref（既定 0）。provider は `gravity` を返すので、`autoAimWeaponBulletSpeed` の戻り値に `gravity` を通し、`autoAimGravity` 未設定時に装備の `gravity` を使う選択肢を polyp が後で追加できる（`original_shoot_speed` 分岐のときだけ有効。既定 0 のままでも害なし）。
  - 速度フィールド A/B は helper 側の `__bsSetSpeedField('original_shoot_speed')` / `('bullet_speed')` で切替可能。AutoAim の pref に `autoAimBulletSpeedField` を追加する場合は helper の `field` を参照。
  - `lead` ステータスに既に `bulletSpeed` / `bulletSpeedSource` / `weapon` / `weaponId` があるので、`source` が `'equip_proto.bullet_speed'` 等なら実読み、`'pref'` ならフォールバックと分かる。`__bsBulletSpeedInfo()` の `originalShootSpeed` / `gravity` / `airDamping` / `shootSpeed` / `capacity` / `itemId` / `guid` も status に出すと検証が楽。
- 既定値 800 m/s について: M4A1 の `bullet_speed` は 880、`original_shoot_speed` は 500、AK-47 は 715 / 600。実機で分岐が確定するまで既定 800 は変更しないか、`bullet_speed` を使うなら 850〜880 程度が M4A1 に近い。設定で調整可能にするのが安全。

### 3.3 確度まとめ

| 項目 | 確度 |
|---|---|
| `equip_proto` に `bullet_speed` / `original_shoot_speed` / `air_damping` / `gravity` が存在し、`GetShootInfo` がその 2 速度を使い分ける | `[確認済み]`（静的） |
| M4A1=880/500、AK-47=715/600、AWM=1600/900（別行 910/900）、UZI=350/300 等の数値 | `[確認済み]`（静的デコード。クリーン再デコードで検証） |
| `bullet_speed` の単位が m/s | `[高確度]`（`GetMissileTargetPos` の距離計算・世界座標スケール） |
| `combat_player.prop.cur_weapon_guid` が文字列 guid（`"azfoAkIaqQ+IDI7e"`）を返し、`last_gun_guid` も同じ | `[確認済み]`（実機 2027-01-02 iPad13,4 M4A1） |
| `combat_player.prop.equip_mgr` が `CEquipmentMgr@0x1369910c0` として取れる | `[確認済み]`（実機） |
| `model` の managed-dict に `_current_weapon_guid` / `weapon_dict`（dict）/ `cur_weapon_info`（WeaponInfo）がある | `[確認済み]`（実機） |
| `model.weapon_dict[guid]` または `cur_weapon_info` の `WeaponInfo.equip_proto` から弾速を直接読める | `[高確度]`（ゲーム内 Python はこのフィールドを読む） / `[未検証]`（v2 helper の次回実機実行で確定） |
| `prop.equip_mgr` → `CEquipmentMgr.equip_dict` → `CEquipment.equip_proto` が外部 read-only で辿れる | `[高確度]`（prop `equip_mgr` は実機確認済み。`equip_dict` の露出形式は次回実機で確定） |
| 実行時 `equip_proto` が plain dict として読める | `[未検証]`（v2 helper/probe の `protoType` / `epSource` / `protoKeys` で判定） |
| 通常射撃が `bullet_speed` と `original_shoot_speed` のどちらを使うか | `[未検証]`（実機 A/B が必要） |
| `equip_proto` の素の値とパーツ補正後（`CalcPartsEffectedParam('bullet_speed_parts')`）の差 | `[未検証]`（通常パーツでは補正フィールドなし。特殊パーツ 330000000 のみ `bullet_speed_parts=1000.0`） |

---

## 4. 実機検証手順（Breaker 向け）

### 4.0 既実施の実機結果（2027-01-02 / iPad13,4 / M4A1 / Token 9069… / Game アタッチ）

初回実機（v1 helper / probe v1）で確認できたこと:

- `__bsQuick()`: `combat_player` = `PlayerCombatAvatar@0x1457ee200`、instance dict entries 0（武器関連キーは asiocore prop 側）。
- **`combat_player.prop.cur_weapon_guid = "azfoAkIaqQ+IDI7e"`**（取得 OK）、`last_gun_guid` も同じ。
- **`combat_player.prop.equip_mgr = CEquipmentMgr@0x1369910c0`**（asiocore prop として取得できている）。
- `model` = `BattleRoyaleModel@0x14e6b1160`、modelKeys（managed-dict）に `_current_weapon_guid = "azfoAkIaqQ+IDI7e"`、`weapon_dict = dict@0x13686cd40`、`cur_weapon_info = WeaponInfo@0x164277b60`、`gun_type = 2`、`is_shooting_pose = 0`、`last_fire_event = "StartHandIK"` 等。
- v1 helper の `__bsBulletSpeedInfo()` は `{"ok":false,"source":"unavailable","error":"equip_mgr not reachable (instance dict / member descriptor / prop)","guidSource":"prop.cur_weapon_guid"}` で失敗。v1 helper が instance dict / member descriptor しか見ておらず、prop 経路と model 経路を実装していなかったため。

**v2 での修正**:

- helper に asiocore property-map reader を内蔵し、`prop.cur_weapon_guid` / `prop.equip_mgr` を読むようにした。
- `model` の managed-dict から `_current_weapon_guid` / `weapon_dict` / `cur_weapon_info` を読み、`model.weapon_dict[guid]`（guid 文字列キー完全一致を優先）または `cur_weapon_info` の `WeaponInfo` から `equip_proto`（instance dict / MRO member / 埋め込み dict ポインタ）を読む Path M を追加。
- `prop.equip_mgr` → `CEquipmentMgr` の `equip_dict`（instance dict / MRO member / 埋め込み dict ポインタ）→ `CEquipment` の `equip_proto` を読む Path E を追加。
- `equip_proto` が読めない場合に備え、`item_id` / `equip_id` / `model_id` / `weaponName` から基本武器テーブル（358 行、helper に埋め込み）を引く Path T を追加。
- probe も `__bsModelWeaponProbe()` / `__bsReadWeaponInfo()` / `__bsEmbeddedDicts()` を追加し、`__bsQuick()` に `modelWeapon`（`weapon_dict` entries / `cur_weapon_info` の attrs・proto・弾速値）と `equipCollect`（候補 dict・`epSource`）を出力するようにした。
- helper は Node 模擬ヒープ（実機と同じ `prop.cur_weapon_guid` / `prop.equip_mgr` / model managed-dict / `weapon_dict` / `cur_weapon_info` / CEquipmentMgr 構成）で、M4A1 880/500、AK-47 715/600、切替、equip_mgr 経路、テーブル経路、`field` 切替をすべて検証済み。

### 4.1 準備と実行（v2 helper を先にロード）

1. KnivesESP **v1.1.21 以降**（`c46fb54`）を有効化し、射撃場で **M4A1** を装備。`espStatus().py.ok === true` を確認。
2. `tools/bulletspeed_helper.js` の全文を `script_eval` でロードする（テーブル埋め込み済み・単体で動作）:
   ```json
   {"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"script_eval","arguments":{"name":"com.34306.knivesesp","code":"<tools/bulletspeed_helper.js の内容>"}}}
   ```
3. helper 関数を実行:
   ```json
   {"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"script_eval","arguments":{"name":"com.34306.knivesesp","code":"__bsBulletSpeedInfo()"}}}
   ```
   ```json
   {"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"script_eval","arguments":{"name":"com.34306.knivesesp","code":"autoAimWeaponBulletSpeedProvider({})"}}}
   ```
4. 失敗時は `__bsWeaponDebug()` を実行し、JSON をそのまま共有:
   ```json
   {"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"script_eval","arguments":{"name":"com.34306.knivesesp","code":"__bsWeaponDebug()"}}}
   ```
5. 必要なら `tools/bulletspeed_probe.js` もロードして詳細確認（`__bsQuick()` / `__bsModelProbe()` / `__bsWeaponProbe()` / `__bsPropScanOnSelf()`）。probe v2 は `modelWeapon.weaponDict.entries[]` と `modelWeapon.curWeaponInfo` に `WeaponInfo` の attrs・`protoType`・`epSource`・`bullet_speed` / `original_shoot_speed` を、`equipCollect` に `CEquipmentMgr` の候補 dict を出力する。

### 4.2 M4A1 で期待される値

`__bsBulletSpeedInfo()` が `ok:true` で以下を返せば成功:

| 項目 | 期待値 |
|---|---|
| `weaponId` / `weaponName` | `"3"`（または 197）/ `"M4A1"` |
| `bulletSpeed`（既定 field=`bullet_speed`） | `880` |
| `field` / `source` | `"bullet_speed"` / `"equip_proto.bullet_speed"`（直接読み）または `"table.bullet_speed"`（テーブル経路） |
| `originalShootSpeed` | `500` |
| `gravity` / `airDamping` | `12` / `0` |
| `shootSpeed` / `capacity` | `0.084` / `32`（item 3）または `0.086` / `30`（item 197） |
| `gunType` / `modelId` | `1` / `11003` |
| `guid` | 実行時の `prop.cur_weapon_guid` と一致（初回実機では `"azfoAkIaqQ+IDI7e"`） |
| `sourcePath` | `"model.weapon_dict[<guid>]"` / `"model.cur_weapon_info"` / `"equip_mgr.<src>[<guid>]"` / `"table"` のいずれか |

`autoAimWeaponBulletSpeedProvider({})` は `{speed:880, source:'equip_proto.bullet_speed', weapon:'M4A1', weaponId:'3', ...}` を返す（AutoAim フックは `speed`/`source`/`weapon`/`weaponId` を使用）。`weaponName` が空でも helper が item_id/model_id/equip_id からテーブルで補完する。

### 4.3 武器切替テスト

射撃場で AK-47（または別の銃）に切り替え、`__bsBulletSpeedInfo()` / `autoAimWeaponBulletSpeedProvider({})` を再実行:

- 期待値（AK-47）: `weaponId` = `"198"`（またはスキン行 `5` など）、`weaponName` = `"AK-47"`、`bulletSpeed=715`、`originalShootSpeed=600`、`gravity=12`、`airDamping=0`、`shootSpeed=0.1`、`capacity=30`、`gunType=1`、`modelId=11001`。
- `guid` が切り替わり、`sourcePath` が新しい guid の `model.weapon_dict[...]` を指すこと（切替直後は guid 変化でキャッシュが無効化され即再取得。`cur_weapon_info` が旧武器のままでも guid キー一致の `weapon_dict` を優先する）。
- `autoAimWeaponBulletSpeedProvider({})` の `speed` が 880 → 715 に変わること。

### 4.4 失敗時の切り分け（`__bsWeaponDebug()` / probe v2 の JSON を共有）

| 症状 | 確認するフィールド | 次の一手 |
|---|---|---|
| helper が `combat_player not reachable` | `espStatus().py`（`py.ok`） | ESP の Python 解決が先。既存 ESP の不具合。 |
| `guid` が空 | `__bsWeaponDebug().cpProps`（`prop.cur_weapon_guid`）、`modelAttrs`（`_current_weapon_guid`） | 実機では両方取れているはず。prop scan が失敗したら `cpProps.ok` / `hits` を共有。 |
| `equipMgr` が 0 | `equipMgrSource` / `cpProps` の `equip_mgr` | prop `equip_mgr` は実機確認済み。タグ種別・ポインタを共有。 |
| Path M が失敗 | `__bsWeaponDebug().modelWeapon`（`source` / `weaponDictEntries` / `curWeaponInfo` / `curInfoEpType` / `curInfoAttrs` / `curInfoProtoKeys`）、probe の `modelWeapon.weaponDict.entries[]`（`valueType` / `infoType` / `protoType` / `epSource` / `attrKeys`） | `WeaponInfo` が getset descriptor のみで埋め込み dict も無い場合は、probe の `mroHits` / `getRva` を共有 → native getter 解析。`proto` の `name`/`equip_id` だけ読める場合は Path T が効くはずなので `itemProto` / `weaponName` を共有。 |
| Path E が失敗 | `equipMgrAttrs` / `equipMgrEmbedded` / `equipDictCandidates`、probe の `equipCollect`（`candidates` / `mgrDescriptors` / `why`）、`equips[].epSource` / `protoType` | `equip_dict` の実体（型名・候補 dict のキー・CEquipment の attrs/埋め込み dict）を共有。Cython getset の `getRva` があれば共有。 |
| `equip_proto` が読めるが `bullet_speed` が無い | `protoKeys` / `__bsWeaponDebug().modelWeapon.curInfoProtoKeys` | キー名違い/別マッピングの可能性。probe の `__bsReadEquip` regex を広げて `__bsQuick()` を取り直す。 |
| Path T も効かず `ok:false` | `__bsWeaponDebug().lastError` / `modelWeapon.curInfoAttrs`（`item_id`/`equip_id` があるか） | `item_id` / `equip_id` / `name` のどこが取れるか共有 → テーブル索引を追加。 |
| 値は取れるがリードが合わない | `__bsBulletSpeedInfo()` の `bulletSpeed` / `originalShootSpeed` / `gravity` | `__bsSetSpeedField('original_shoot_speed')` で A/B（§4.5）。 |

### 4.5 ヘルパー/プロバイダの実機確認と速度フィールド A/B

1. `tools/bulletspeed_helper.js` をロード（ロード時に `globalThis.autoAimWeaponBulletSpeedProvider` を自動設定）。
2. M4A1 で `__bsBulletSpeedInfo()` → `ok:true`、`bulletSpeed:880`、`source:"equip_proto.bullet_speed"`（または `"table.bullet_speed"`）、`guid` 一致を確認。
3. `__bsInstallProvider()` を実行（任意。再設定と `{installed, ok, info}` 返却）。`autoAimWeaponBulletSpeedProvider({})` が `{speed:880, source:'equip_proto.bullet_speed', weapon:'M4A1', weaponId:'3', ...}` を返すことを確認。
4. AK-47 に切り替え、`autoAimWeaponBulletSpeedProvider({})` が `speed:715` / `weaponId:'198'` に変わることを確認。
5. 射撃場で AutoAim を有効にし、`espStatus().autoAim.lead` の `bulletSpeed` / `bulletSpeedSource` / `weapon` / `weaponId` が実読み（`source` が `equip_proto.*` または `table.*`）に変わることを確認。`pref` のままなら provider が null を返している（§4.4 の debug を共有）。
6. 速度フィールド A/B:
   - `__bsSetSpeedField('original_shoot_speed')` → `__bsBulletSpeedInfo()` が M4A1 で `bulletSpeed:500`, `field:"original_shoot_speed"`, `source:"equip_proto.original_shoot_speed"`（または `table.original_shoot_speed`）を返すことを確認。
   - 動く的/敵に対するリードの当たりを `bullet_speed`（880）と `original_shoot_speed`（500）で比較し、どちらがゲームの弾道と一致するか記録。
   - `__bsSetSpeedField('bullet_speed')` で既定に戻す。

---

## 5. 変更ファイル・参考

- **新規**: `BULLETSPEED.md`（本ファイル）
- **新規**: `tools/bulletspeed_probe.js` — 実機 read-only プローブ v2（`__bsWeaponProbe`, `__bsQuick`, `__bsModelProbe`, `__bsModelWeaponProbe`, `__bsReadWeaponInfo`, `__bsEmbeddedDicts`, `__bsPropScanOnSelf` 等）
- **新規**: `tools/bulletspeed_helper.js` — 実行時読み取りヘルパー v2 + `autoAimWeaponBulletSpeedProvider` アダプタ（`model.weapon_dict`/`cur_weapon_info` → `prop.equip_mgr` → 静的テーブル、asiocore prop reader 内蔵、基本武器テーブル埋め込み、`autoAimWeaponBulletSpeedInfo` は `{weaponId, weaponName, bulletSpeed, source}` を返す）
- **新規**: `tools/weapon_bullet_speed_table.json` — 基本武器 358 行の静的テーブル（英語名 / 日本語名 / item_id / equip_id / bullet_speed / original_shoot_speed / gravity / air_damping / shoot_speed / capacity / gun_type / model_id / sight_graph）
- **新規**: `tools/test_bulletspeed_helper.js` — helper/probe のホスト単体テスト（Node で実機と同じ heap 構成を模擬。13 assertions: M4A1 880/500、AK-47 715/600 切替、`field` 切替、`equip_mgr` prop 経路、テーブル経路、provider shape、probe diagnostics）。実行: `node tools/test_bulletspeed_helper.js`
- **未変更**: `source/tweaks/KnivesESP/tweak.js`（AutoAim リードは polyp 実装。統合は §3.2 のフック経由。v1.1.21 `c46fb54` でフック契約が変わっていないことを確認）
- **実機 MCP**: 不使用（Breaker が §4 を実施）

### 参考モジュール（復号 Python / データ）

| 種別 | モジュール（id） | 内容 |
|---|---|---|
| A 形式 | `gshare/spell_core/spell_core_main.py`（32188） | `GetShootInfo` / `GetShootInfoWithoutCasterWeapon` / `GetMissileTargetPos` / `ShootContext` |
| A 形式 | `gclient/ui/uimain/main_bottom_weapon_console_ui.py`（12232）、`main_bottom_middle_battle_royale.py`（14726）、`main_top_left_ui.py`（11271）、`front_sight.py`（46735）、`gclient/ai/components/robot_action_patch_component.py`（24415） | `GetCurrentWeapon` / `equip_mgr.equip_dict` / `cur_weapon_guid` / `equip_proto` の使用例 |
| A 形式 | `gclient/data/equip_data_0.py`（53570）、`equip_data_1_0.py`（5152）、`equip_249_data_0.py`（17498）、`equip_201_data_0.py`（96590）、`equip_266_data_0.py`（16178）、`equip_257_data_0.py`（39606） | 武器装備テーブル（bindict blob） |
| A 形式 | `gclient/data/combat_item_data_0.py`（96124）、`gclient/data_lang/data_en/combat_item_data_0.py`（24349）、`data_jp/combat_item_data_0.py`（27558） | アイテム行（`equip_id`, `name`）と英語/日本語文字列プール。結合して武器名→弾速表を生成 |
| A 形式 | `gclient/data/us_weapon_data_0.py`（49636） | US 用 `name` + `bullet_velocity`（M4A1 850 / AK47 850 / M700 600） |
| B 形式 | `gclient/combat_avatarmembers/cimp_equipment_combat.pyc`、`gclient/avatarmembers/cimp_equipment.pyc`、`cimp_combat_weapon*.pyc` | `CEquipmentMgr` / `CEquipment` / `PlayerAvatarMember` クラス名 |
| B 形式 | `gclient/util/weapon_info.pyc`（`WeaponInfo` / `FpsWeaponInfo` / `FixGunWeaponInfo`）、`gclient/util/battleroyalemodel.pyc`（`BattleRoyaleModel`） | 実機で見つかった `model.weapon_dict` / `cur_weapon_info` / `WeaponInfo` の型定義元（B 形式スタブ） |
| A 形式 | `gclient/ai/components/robot_action_patch_component.py` の `SelectWeapon` / `GetAmmoByWeaponGuid` / `GetRecommendWeapon`（L1876–1984） | `model.weapon_dict.values()` → `weapon.weapon_guid` / `weapon.equip_proto.get('ammunition_id')`、`equip_mgr.Get(weapon.weapon_guid)` → `equip.ammo` / `equip.proto` の実コード証拠 |
| A 形式 | `gshare/spell_core/spell_core_main.py` の `_GetShootPositionContext`（L680） | `caster.model.GetCurWeaponInfo(True)` → `weapon_info.GetBoneWorldPosition('HP_M')` |
| Game バイナリ | bindict デコーダ（`0x10167cbcc` 他）、bindict モジュールメソッドテーブル（`0x66d9178` 付近） | bindict 形式の逆解析に使用 |

### ローカル解析メモ（再現用・リポジトリ外）

- 復号キャッシュ: `C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\`（`pyc-final`, `pyc-b22-clean`, `pyc-bformat-modules`, `Game`）。
- direct-zstd の prefix XOR 長再探索: `C:\Users\szk27\AppData\Local\Temp\bulletspeed_research\redecode_quiet.py`（Python 3.13 + `zstandard` + `knivesout-ios/scripts/mpk.py`）、検証: `eval_candidates_fast.py` / `pick_clean.py` / `score_clean.py`（Python 3.14）。
- bindict デコーダ: `C:\Users\szk27\AppData\Local\Temp\bulletspeed_research\bindict_decode.py`（`Reader`）、表生成: `build_table.py` / `gen_static_table.py`。
- 生成物 `tools/weapon_bullet_speed_table.json` は上記クリーン再デコード結果から生成。`pyc-final` の破損バイトをそのまま使うと一部の行・文字列が化けるため注意。
- helper 埋め込みテーブルは `tools/weapon_bullet_speed_table.json` から生成（`item_id`/`name`/`bullet_speed`/`original_shoot_speed`/`gravity`/`air_damping`/`shoot_speed`/`capacity`/`gun_type`/`model_id`/`equip_id` の 358 行）。`tools/test_bulletspeed_helper.js`（`node tools/test_bulletspeed_helper.js` → `13 PASS, 0 FAIL`）で M4A1/AK-47 切替・equip_mgr 経路・テーブル経路・field 切替・provider shape・probe diagnostics を確認。
