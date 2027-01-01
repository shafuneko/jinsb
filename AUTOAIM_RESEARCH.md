# AUTOAIM_RESEARCH — AutoAim 用 感度・設定値の外部読み取りと px↔回転角の動的算出/キャリブレーション調査

作成: 2027-01-02 / 担当: AutoAim 感度・入力変換調査ワーカー
対象: `shafuneko/jinsb` ブランチ `esp`（基点 `a775014`、KnivesESP v1.1.17 + TouchInject 安全化版）、荒野行動 iOS v20.0（`com.netease.ko`、build 238）
関連: [ESP.md](ESP.md) / [TOUCHINJECT.md](TOUCHINJECT.md) / [VISIBLECHECK.md](VISIBLECHECK.md) / [ESP_FIXES19.md](ESP_FIXES19.md) / [MCP.md](MCP.md)

> **範囲**: 静的分析中心。実機 MCP は触っていない。復号 Python（`dumps/pyc-final` 7,327 + `dumps/pyc-b22-clean` 2,556 = 9,883、および B 形式 `dumps/pyc-bformat-modules` 9,019 = 合計 18,902 モジュール）、`dumps/Game`（v20.0 arm64, VA = fileoff + 0x100000000）、既存レポート/実機証跡、KnivesESP JS / TouchInject の既存実装を対象にした。
> **確度表記**: `[確認済み]` = 静的解析（バイトコード/バイナリ/文字列）または既存実機証跡で裏付け。`[高確度]` = 静的根拠が強いが実機未確認。`[推定]` = 名前・文脈からの推定。`[未検証]` = 今回の範囲では確認できず、実機確認が必要。

---

## 0. 結論サマリ（先に）

| 問い | 結論 | 確度 |
|---|---|---|
| 感度設定はメモリ上に存在するか | **存在する（Python 側のユーザー設定）**。`gclient.config.LocalConfig.<key>` と `genv.player.setting.<key>` の 2 系統のアクセス経路を確認。設定キーは 32 個（`sight_sensitivity*` / `fire_sensitivity*` / `left_fire_sensitivity*` / `gyroscope_sensitivity*` / `gyroscope_shoot_sensitivity*` / `new_lookaround_sensitivity` ほか）。 | `[確認済み]`（キーとコード経路） |
| KnivesESP の外部 read-only から読めるか | `builtins['genv']` → `genv.player`（`PlayerAvatar`）は既に辿れる。`genv.player.setting` は Python コード上で 28 箇所から参照される実在オブジェクト。**ただし `setting` が PlayerAvatar の instance dict に実体を持つか、Cython/native の cdef フィールド/descriptor かの実メモリ配置は未検証**。`config.LocalConfig`（`gclient.config` モジュール）は `sys.modules` 到達が未実装。 | `[高確度]`（経路） / `[未検証]`（値の外部読み取り） |
| 感度値から px/rad を計算する理論式・定数は静的解析で判明したか | **定数は未回収**。カメラ操作は native `Messiah.ClientPlayer.TouchDown/TouchMove/TouchUp/TouchCancel` 側。関係する `gclient/util/touch_smoother.py` 等は B 形式 9,019 モジュール（関数本体が復号ファイルに無い Cython xline スタブ）で、`CalcSightSensitivity` の実装・`cconst` の数値は取れていない。 | `[確認済み]`（取得できなかった事実） |
| 実測アンカー | オーナー実測「240 pt 横スワイプで約 82°」→ **0.3417 °/pt = 5.963e-3 rad/pt**（既定感度・非 ADS 想定）。1° ≈ 2.927 pt、10° ≈ 29.3 pt。 | `[確認済み]`（実測値の換算） |
| FOV/ADS はカメラから取れるか | `ICamera +0x46C` の fov（度）と `+0x434` 行列は既存 KnivesESP が毎 tick 取得済み。ADS/スコープで fov が変化する（`CameraEasing.ZoomFov*` 等の FOV イージング実在）。fov の変化と `sight_sensitivity_*` の対応倍率そのものは未測定。 | `[確認済み]`（fov フィールド） / `[高確度]`（FOV 変化検知） / `[未検証]`（倍率関係） |
| 推奨方式 | **直接読み取り（可能なら）+ 実測キャリブレーションの併用**。直接読み取りで感度変更・ADS 切替の倍率を即時反映し、実測キャリブレーションで比例係数 k と非線形性（加速/平滑/フレーム依存）を補正する。直接読み取り不能でも、FOV/サイト状態別のオンライン自動キャリブレーションで成立する。 | 設計提案 |
| 今回のコード変更 | **docs-only（本レポート追加のみ）**。`espStatus()` への診断ヘルパー追加は、実行時メモリ配置が未検証のため見送り、`script_eval` でそのまま実行できるプローブスニペットを本レポートに記載（§6）。 | — |

**最重要の注意**: `player.setting` / `LocalConfig` の値が「カメラ入力が実際に使う値」と同一か（クラウド設定との優先順位・固定/増幅モード・ADS サイト種別）は実機で A/B 確認するまで確定しない。また、感度値が読めても加速・平滑・フレームレート依存があり得るため、**直接読み取りだけに依存せず、カメラ matrix からの実測ゲイン更新を常時併走させる**設計を推奨する。

---

## 1. 調査方法・対象データ

### 1.1 使用した静的データ

- 復号 Python（ローカル解析データ、git 管理外）: `C:\Users\szk27\.orca\workspaces\knivesout-ios\dumps\`
  - `pyc-final/` 7,327 モジュール（`.bin` = CPython 3.14.0 marshal code object、`.json` = メタデータ）
  - `pyc-b22-clean/` 2,556 モジュール（同上）→ 復号完全版は計 9,883
  - `pyc-bformat-modules/` 9,019 モジュール（B 形式内側フレームから復元した Cython xline スタブ、`.pyc`）→ 合計 18,902
  - `Game`（118,864,240 bytes、arm64 v20.0）、`Game.app/Resources*.mpk`、`Info.plist`
  - 既存の索引: `work66_pyindex.json`（41 語）、`worker_h_full_index.json`、`65-module-index.json` 等
- 実行環境: `tools/python314-win/python.exe`（3.14.0, tags/v3.14.0:ebf955d）で marshal 読込・`dis`・カスタムバイトコード走査。Game バイナリは capstone 5.0.7（Python 3.13）と `stealth_xref.py`/`stealth_vtables.py` で RTTI/vtable/文字列参照を確認。
- 既存レポート: `knivesout-ios` の bullhead / houndshark / featherstar / grampus 各 worktree の reports（特に 12 Python bindings、60/65 B 形式復号、66 external memory ESP recon、worker-e live API evidence、41 external input vectors、19 Python AC scripts、23 zstd dict search）。
- jinsb 側: `source/tweaks/KnivesESP/tweak.js`（v1.1.17）、`ESP.md`（§4.1 データ経路）、`TOUCHINJECT.md`、`VISIBLECHECK.md`、`ESP_FIXES19.md`。

### 1.2 今回の新規スキャン結果

- **全 18,902 モジュール検索**（`co_names` / `co_varnames` / 文字列定数を再帰走査、`pyindex_terms.py`）: 18,902 ロード成功・エラー 0、ヒット 76,525 件。主要語のモジュール数:
  - `sensitivity` 71、`gyro` 79、`灵敏度` 36、`fov` 87、`camera` 526、`touch` 624、`drag` 257、`setting` 790、`LocalConfig` 254、`config` 2,165。
- **完全復号 9,883 モジュールのバイトコード走査**（`genv.*` / `genv.player.*` / `genv.player.setting.*` / `config.LocalConfig.*` の属性アクセス、手書き CPython 3.14 命令デコーダ、`genv_attrs.py`）: 9,882 / 9,883 モジュール走査成功（1 モジュールは CPython のアクセス違反で走査不能。クラッシュした index 1859 は `pyc-b22-clean` 内。以降の集計は 9,882 モジュール基準）。
- **B 形式 9,019 モジュール**: トップレベル code object のみで関数本体なし。文字列/名前定数からのみ利用（既存 report 60/65 の結論と一致）。
- Game バイナリ（v20.0）の平文 ASCII スキャン: `sensitivity` / `lookaround` / `sight_sens` / `new_lookaround_sensitivity` / `TouchSmoother` / `CalcSightSensitivity` 等は **0 件**。一方で `Messiah.ClientPlayer.TouchMove` 等の reflection 名、`ICamera.*`、`CameraManager.*`、`CameraEasing.*` は存在。
- NoaMod 系静的成果物（`noamod_decoded_kod_strings.txt`、`noamod_sakulay_*`、`othercheat/noamod_analysis/decoded_snippets.txt`）を `sensitiv|setting|LocalConfig|sight_sens|new_lookaround` で再検索 → **0 件**（既存 NoaMod 解析の範囲では感度読み取り実装なし。ただし範囲限定）。

---

## 2. 感度・設定値の在処

### 2.1 設定キー一覧 `[確認済み]`

`gclient/cconst.pyc`（B 形式）の文字列定数 32 個、および `gclient/ui/uimain/ShootRangeQuickSettingUI.py`（id=3970、`MainQuickSettingCtrl.InitData` line 163 の `func_data` 定義）で一致を確認。UI の `SettingPlusMinusSlider.IsPercent` は、キー名に `sight_sensitivity` / `gyroscope_sensitivity` / `fire_sensitivity` / `lookaround_sensitivity` を含むものを **% 表示**として扱う（`setting_minus_plus_slider.py` line 226–231）。したがって値は「百分率（100 = 既定/基準）」形式と推定される `[高確度]`（実数値・既定値・下限/上限は native/データ側で未回収）。

| 分類 | 設定キー | ラベル例（lang / UI 文字列から推定、キー↔ラベルの厳密対応は `[推定]`） | 用途（推定含む） |
|---|---|---|---|
| 非スコープ/通常視点 | `sight_sensitivity` | 「不开镜」/「机瞄」相当（SENSITIVE_CHOOSE_NONE） | 通常（ADS なし）のタッチ視点感度。AutoAim の通常状態の主キー |
| 自由視点（小眼睛） | `new_lookaround_sensitivity` | 「自由镜头灵敏度(小眼睛)」相当（SENSITIVE_FREE_CAMERA） | 自由視点/小眼睛ボタン使用時の感度。通常エイムとは別キー |
| スコープ/ADS | `sight_sensitivity_reddot` / `_2x` / `_4x` / `_8x` / `_12x` | 红点 / 2倍镜 / 4倍镜 / 8倍镜 / 12x | ADS 中の視点感度（サイト種別ごと） |
| 開火しながら ADS | `fire_sensitivity` / `_reddot` / `_2x` / `_4x` / `_8x` / `_12x` | 「开火镜头灵敏度」 | ADS 中に射撃ボタン/射撃状態のときの感度 |
| 左開火 | `left_fire_sensitivity` / `_reddot` / `_2x` / `_4x` / `_8x` / `_12x` | 「左手开火镜头灵敏度」 | 左射撃ボタン使用時の感度 |
| ジャイロ（参考） | `gyroscope_sensitivity` / `_reddot` / `_2x` / `_4x` / `_8x` / `_12x` | 「陀螺仪灵敏度」 | ジャイロによる視点。タッチドラッグには使用されない |
| ジャイロ射撃 | `gyroscope_shoot_sensitivity` / `_reddot` / `_2x` / `_4x` / `_8x` / `_12x` | 「陀螺仪开火灵敏度」 | ジャイロ + 射撃 |
| ジャイロ盲区ほか | `gyroscope_ob_sensitivity`、`gyroscope_mode`、`gyroscope_smooth`、`gyroscope_response_curve`、`gyroscope_reverse_horizontal/vertical`、`gyroscope_sens_switch`、`gyroscope_car_mode`、`gyroscope_wing_mode` | 「陀螺仪盲区」等 | 盲区・反転・車/翼モード。タッチには無関係 |
| モード/オプション | `sight_sensitivity_mode`、`sight_sensitivity_house_mode`、`player_sensitivity_option`、`sensitivity_config_info`、`player_sensitivity_option_list`、`cur_player_sensitivity_option`、`cur_system_sensitivity_mode` | 「固定模式」「加速模式」「灵敏度增幅」「开镜灵敏度切换」 | 固定/増幅/システム感度モード。`sight_sensitivity_mode == 4` が固定チェック（`setting_advance_ui.py` line 417）、`sight_sensitivity_house_mode` は 0/1 の増幅チェック（line 413–419） |
| 感度スキーム（クラウド/Local） | `my_sensitivity`、`my_second_sensitivity`、`my_third_sensitivity`（`gshare/consts.pyc` の `MYCONFIG_SENSITIVITY_1/2/3`、`CONFIG_SENSITIVITY_LIST`） | — | プレイヤー感度スキーム。`sensitivity_config_info` にスキーム別の既定辞書 |
| コンソール（参考） | `touchscreen_sight_sensitivity*`、`joystick_sight_sensitivity*`、`touchscreen_fire_sensitivity*`、`joystick_fire_sensitivity*`、`seat_1_sensitivity` 等 | — | コンソール/コントローラ用。iOS タッチには不使用 |
| その他 | `minimum_sensitivity`、`fire_assist_sensitivity_reduced`（`damping_fire_assist_aim_data`）、`STUDIO_EDITOR_CAMERA_SENSITIVITY_COEFFICIENTS` | — | 照準補助減衰・UGC スタジオカメラ用。戦闘タッチ感度とは別 |

補足:
- `ShootRangeQuickSettingUI.MainQuickSettingCtrl.InitData`（line 163–185）の `consts` に上記 32 キーの大半が列挙され、`tab_data` はキー順に 0=`SENSITIVE_THIRD_EYE`、1=`SENSITIVE_OPEN_SCOPE`、2=`SENSITIVE_FIRE_OPEN_SCOPE`、3=`SENSITIVE_FIRE_LEFT`、4=`SENSITIVE_GYROSCOPE`、5=`SENSITIVE_FIRE_GYROSCOPE`（ラベル名からの意味推定: 通常/开镜/开火开镜/左开火/陀螺仪/陀螺仪开火）。
- `gclient/local/lang_zh_old.py` の文字列に「灵敏度」「镜头灵敏度」「开火镜头灵敏度」「左手开火镜头灵敏度」「陀螺仪灵敏度」「陀螺仪开火灵敏度」「陀螺仪盲区」「自由镜头灵敏度(小眼睛)」「不开镜」「红点」「2倍镜」「4倍镜」「8倍镜」「15倍镜」「固定模式」「加速模式」「灵敏度增幅」「开镜灵敏度切换」「开镜鼠标移动加速」等を確認（15 倍はキー上は 12x に対応する可能性があるが、対応関係は `[未検証]`）。
- `sensitivity_setting_data.py` / `console_sensitivity_data.py` / `console_sensitivity_range_data.py` は遅延ロードの `bindict` で、`.bin` 内に実データ値は無い（`_0.py` 側も `bindict` 呼び出しのみ）。既定値・範囲・スキーム別プリセットの実数値は今回回収できなかった。

### 2.2 コード上の読み書き経路 `[確認済み]`

#### (1) `config.LocalConfig`（`gclient.config` モジュール）

- `gclient/ui/uimain/setting_minus_plus_slider.py`（id=97313、完全復号）:
  - `SettingPlusMinusSlider.InitConfig`（line 125–129）: `getattr(config.LocalConfig, self.setting_name)` でスライダー初期値を読む。
  - `SettingPlusMinusSlider.SetSlider`（line 187–205）: 値を clamp/round した後 `config.LocalConfig.set(self.setting_name, self.config_value)` で書き込む。
  - `SettingPlusMinusSlider.IsPercent`（line 226–231）: `sight_sensitivity` / `gyroscope_sensitivity` / `fire_sensitivity` / `lookaround_sensitivity` を含むキーは `%` 表示。
  - `SettingPlusMinusSlider.GetAimType`（line 173–185）: `sight_sensitivity` / `gyroscope_sensitivity` 系キーを aim type 0..5（NONE/REDDOT/2X/4X/8X/12X 等）に対応付け。
- `gclient/ui/uimain/setting_advance_ui.py`（id=88、完全復号）:
  - `SettingAdvanceCtrlOld._InitLocalSensitivitySetting`（line 278–295）:
    - `config.LocalConfig.sensitivity_config_info` をスキームキーで走査し、`config_info.items()` を `local_sensitivity_setting[scheme]` の既定値に設定。
    - `genv.player.GetCurSensitivityKey()` で現在スキームキーを取得。
    - `consts.CONFIG_SENSITIVITY_LIST` を走査し、`genv.player.setting(<key>)` 相当の動的参照で値を比較、`UpdateLocalSensitivitySettingByLocalConfig` を呼ぶ。
    - `genv.player.CalLocalConfigKey(genv.player.all_sensitivity_config_names, self.local_sensitivity_setting.get(key, {}))` でローカル設定キーを計算。
  - `SettingAdvanceCtrlOld.OnSliderUpdated`（line 521–530）: `genv.player.GetCurSensitivityKey(self.cur_player_sensitivity_option)` → `self.local_sensitivity_setting[scheme][slider.setting_name] = value`。
  - `SettingAdvanceCtrlOld._onSaveConfigClick`（line 485–499）: `genv.player.SaveSensitivityConfig()` の戻り値を `local_sensitivity_setting[cur_sensitivity_key]` に保存。
  - `SettingAdvanceCtrlOld.QuerySensitivitySetting`（line 566–580）: スキームごとに `player.setting(key)` と `CalLocalConfigKey(...)` を比較し、不一致なら `player.QueryMyConfig(key)` を呼ぶ。
  - `SettingAdvanceCtrlOld.CheckLocalModified`（line 633–637）: `genv.player.CheckSettingSensitivityModified(callback)`。
  - `SettingAdvanceCtrlOld._InitData`（line 248–266）: `cur_player_sensitivity_option = config.LocalConfig.player_sensitivity_option`、`cur_system_sensitivity_mode = 1`（初期値）。
- `gclient/config.pyc`（B 形式スタブ、399 bytes）:
  - `co_names` に `MConfig`、`_LocalConfig`、`LocalConfig`、`CONNECT_CONFIG`、`console_sensitivity_data` 等。
  - `co_consts` の Cython xline メタデータに `(25299, 28952, 'gclient/config.py', '_LocalConfig', '_LocalConfig', '_LocalConfig')`。`_LocalConfig` は約 29,000 行の Cython クラスで、`LocalConfig` はそのモジュールグローバル。**関数本体は B 形式スタブに含まれない**。
- `gclient/util/setting_util.pyc` / `gclient/avatarmembers/cimp_setting.pyc`（B 形式スタブ）:
  - `setting_util`: `ISetting`（`gshare.logic.isetting`）、`CSetting`、`MConfig`、`UserSettingKey` 等。
  - `cimp_setting`: `GetClientSetting`、`OnPlayerClientSettingChanged`、`CSetting`、`PlayerAvatarMember`、`config`、`UserSettingKey`、文字列 `normal_setting` / `panel_lookaround`。`PlayerAvatar` に設定メンバー（`setting`）を付与するモジュールと推定 `[高確度]`。

#### (2) `genv.player.setting`（PlayerAvatar の設定オブジェクト）

完全復号モジュール 9,882 件の属性走査で、`genv.player.setting` は **28 箇所**（`GetMemberNameplateMode`、`CheckCloudConfig`、`SettingSocialCtrlOld._InitNodes`、`SettingAuthority.__init__` など）で使用されている。

- `gclient/ui/uimain/setting_auto_pickup_ui.py` `SettingAutoPickupCtrlOld.CheckCloudConfig`（line 428–437）:
  ```python
  player = genv.player
  player.setting.my_pickup          # 属性アクセス（auto pickup の感度と同型の設定）
  # 比較・CalLocalConfigKey・NoticeCloudConfig...
  ```
- `gclient/ui/uimain/team_gathering_ui.py` line 56: `genv.player.setting.show_team_gathering_nameplate` / `team_gathering_nameplate_auto_wrap`。
- `gclient/ui/uimain/setting_social_ui.py` `SettingAuthority.__init__` line 51 付近: `genv.player.setting.get(...)`（`.get()` メソッドあり）。`_InitNodes` では `genv.player.setting.show_vip_info_color` 等の属性アクセス、`getattr(player.setting, 'show_other_message_overall', True)` 形式も存在。
- 感度キーの動的アクセス（`setting_advance_ui.py` line 572 / 575）は `genv.player.setting` の後にキー変数を伴う形（`LOAD_ATTR setting` → `LOAD_FAST key` → CPython 3.14 の標準 `CALL` とは異なる命令ペア `0x13 0x04 0x0a 0x00`）。ゲーム改変 CPython/バイトコード保護の可能性があるが、意味としては **`genv.player.setting` の動的キー参照**（`setting(key)` または添字相当）と判断 `[高確度]`。
- 参考: `genv.player` 自体のメソッドとして `GetCurSensitivityKey`、`CalLocalConfigKey`、`QueryMyConfig`、`SaveSensitivityConfig`、`CheckSettingSensitivityModified`、`SetClientSetting`（5 箇所）が静的参照される。

#### (3) まとめ（設定値の流れ）

```
Settings UI (setting_advance_ui / setting_minus_plus_slider)
   ├─ read default : config.LocalConfig.sensitivity_config_info / getattr(config.LocalConfig, key)
   ├─ write        : config.LocalConfig.set(key, value)
   ├─ save scheme  : genv.player.SaveSensitivityConfig() -> local_sensitivity_setting[scheme]
   └─ cloud sync   : genv.player.QueryMyConfig(key) / CalLocalConfigKey(...) / GetCurSensitivityKey()
Runtime read (UI/ゲーム側):
   genv.player.setting.<key>  （例: setting.my_pickup, setting.show_vip_info_color）
   genv.player.setting.get(...)
   genv.player.setting(<key>) 相当の動的参照（setting_advance_ui）
```

### 2.3 実行時メモリ上の在処（外部 read-only 視点）

#### 既に confirmed なこと

- `[確認済み]` KnivesESP は `_PyRuntime`（`base + 0x6CDB9C0`, cookie `"xdebugpy"`, version `0x030E00F0`）→ `headOff +0x28` → interp → `builtinsOff +0x70` の builtins dict → `builtins['genv']`（`ClientEnv`）を解決し、`GENV_ATTRS = ['player', 'combat_player', 'space', 'camera']` を `instanceCollect` で収集している（`source/tweaks/KnivesESP/tweak.js` line 1054–1080）。つまり **`genv.player` の Python オブジェクトポインタは `py.slots['player']` に既に取得済み**（現状 `espStatus()` には未出力なので、Breaker は §6 の `script_eval` プローブで読める）。
- `[確認済み]` worker-e の実機ライブ証跡（`featherstar/reports/worker-e-old-esp-and-live-api.md` / `worker-e-live-api-evidence.json`）:
  - `genv`（ClientEnv）→ `space`、`combat_player`（`PlayerCombatAvatar`）、`player`（`PlayerAvatar`）、`camera`（`CameraManager`）、`fear_assist_aim`、`assist_aim=None` 等。
  - `genv.player` の型は `PlayerAvatar`（MRO: `PlayerAvatar` → `AvatarBase` → `AvatarEntity` → `PlayerEntity` → `ClientAreaEntity` → `ClientEntity` → `Entity` → `entity` → `object`）。
- `[確認済み]` 完全復号 9,882 モジュール走査で、`genv` の属性参照上位は `combat_player` 7,688、`player` 3,289、`sound_mgr` 815、`space` 694、`camera` 212、`is_fps_mode` 114、`player_input` 90、`input` 47、`joystick` 31、`gyroscope` 2 等。`genv.config` / `genv.setting` / `genv.local_config` という直接属性は **0 件**（静的走査範囲）。

#### 期待される外部読み取り経路（3 案）

| 経路 | 内容 | 現状の確度 |
|---|---|---|
| A. `genv.player.setting` | `py.slots['player']` → `PlayerAvatar` インスタンス → 属性 `setting` → 感度キー属性（`new_lookaround_sensitivity` 等）を読む。 | `[高確度]`（オブジェクト存在） / `[未検証]`（instance dict か native cdef/descriptor か） |
| B. `config.LocalConfig` | `gclient.config` モジュール dict の `LocalConfig` オブジェクト（`_LocalConfig` インスタンス）から `getattr` 相当の属性を読む。 | `[高確度]`（存在） / `[未検証]`（`sys.modules` 到達。ESP 未実装） |
| C. クラッシュ耐性のある列挙/スキャン | `genv.player` の型 dict（`typeInfo(p).tpDict`）や `setting` インスタンスの `__dict__` を `dictEntries` で列挙し、キー名で値を見つける。 | プローブ次第（§6） |

#### 未確認の重要点（実機で潰す）

1. `PlayerAvatar` のインスタンス dict にキー `setting` が実在するか（`instanceCollect(p, ['setting'], ...)` が取れるか）。取れない場合、型 dict の `setting` は `property` / `getset_descriptor` / `member_descriptor` のどれか（descriptor の型名で判別可能）。
2. `player.setting` オブジェクト（`CSetting` 推定）のインスタンス dict に `new_lookaround_sensitivity` / `sight_sensitivity*` 等の **数値が入っているか**。Cython の cdef フィールドや native `MConfig` 由来の `__getattr__` なら、外部 read-only では値を直接取れない。
3. `genv.player.setting` の値が実際のカメラ入力（native）に反映される値と一致するか（クラウド設定の上書き・`QueryMyConfig`・`OnPlayerClientSettingChanged` のタイミング・`player_sensitivity_option` によるスキーム選択）。
4. `config.LocalConfig` への到達経路。`sys.modules`（`interp->imports.modules`）は CPython 3.14 の内部オフセットが必要で、現行 KnivesESP JS には未実装。`genv.player.setting` の instance dict に `config` 参照があるか、あるいは `PlayerAvatar` の Python メソッドの `__globals__` から `gclient.entities...` モジュール dict を辿れるかは実機プローブで確認する価値がある。

#### 外部から読める場合の実装イメージ（§5.2 詳細）

- `py.slots['player']` → `setting` スロットを 1–2 秒毎に再収集（既存 `instanceCollect` / `slotGet` と同じパターン）。
- `setting` インスタンスに対し `instanceCollect(settingObj, SENS_KEYS, slots)` で 8〜10 個のキーだけ収集し、`pyNumber()` で数値化。値が文字列/None なら不明扱い。
- `espStatus().autoAim` に `{playerType, settingType, foundKeys, values, source}` を出す（読み取り失敗時は `foundKeys: []` で安全にフォールバック）。

### 2.4 native 側・plist / 設定ファイルについて

- `[確認済み]` `dumps/Game` の平文 ASCII に `sensitivity` / `new_lookaround_sensitivity` / `sight_sensitivity` / `TOUCH_SMOOTHER_SENSITIVITY_RATIO` / `CalcSightSensitivity` は 0 件。native 側が設定キー名を直接持つ形ではない。
- `[確認済み]` `dumps/Info.plist` に感度設定キーは無い。復号 Python の `plist` / `preference` 参照（131 / 17 モジュール）は他機能（更新・設定 UI 等）で、感度は `LocalConfig` / `player.setting` 経由。
- `[高確度]` 感度はアカウント/クラウド同期型（`QueryMyConfig` / `SaveSensitivityConfig` / `sensitivity_config_info` / `my_sensitivity` 等）。ユーザーが設定画面で変えた直後は `LocalConfig.set` → `CheckSettingSensitivityModified` → `SaveSensitivityConfig` / サーバ同期の順で反映されると推定。外部から plist やファイルを読むより、Python オブジェクトを読む方が直接的。
- `[未検証]` jinsb から Game コンテナの plist/ファイルを読む経路（KRW のファイルアクセス等）は今回調査していない。仮に読めてもクラウド設定が優先される可能性があり、利点は小さいと判断。

---

## 3. カメラ / FOV / ADS 情報

### 3.1 ICamera レイアウトと既存取得値 `[確認済み]`

既存 `ESP.md` §4.1、grampus report 66、実機値（`w=1374, h=960` 等）より:

- チェーン: `/Game base + 0x6E6C968`（`ClientEngine*`）→ `+0x40`（`IGameplay*`）→ `+0x58`（`ClientPlayer*`）→ `+0x248`（`ICamera*`）。ICamera vptr は `base + 0x555F1F68`（検証用）。
- 既存 KnivesESP が読むフィールド:
  - `+0x7C` float[3] + `+0x18C` int32[3]: カメラ原点（int3 が全て `0x7fffffff` なら 0 扱い）
  - `+0x420` u16 w / `+0x422` u16 h（実機例 1374×960）
  - `+0x430` u8 flag（`==1` で identity 特殊状態。ESP は cam 無効扱い）
  - `+0x434` float[12]: 4×3 行優先行列（行 0..2 が回転/カメラ軸、行 3 が並進）
  - `+0x46C` float: **FOV（度）**、既定 60.0
- 追加の既知フィールド（grampus report 66、用途未確定）:
  - `+0x428` pointer（owner/camera manager 候補）
  - `+0x431` u8 flag（`0x100655A94` が 1 のときだけ `+0x478` 以降を読む）
  - `+0x464` float（既定 1.0）、`+0x468` u8（既定 1）— **ADS 倍率/ズーム係数の可能性があるが未検証**。Breaker は `mem.f32(PID, camPtr+0x464)` / `mem.u8(PID, camPtr+0x468)` で A/B 測定できる（§6）。
  - `+0x470` near（既定 0.25）、`+0x474` far（既定 20000）
  - `+0x478..+0x48B` float[8]（既定 `[0, 50, 0, 50, 1]`）
- W2S 式（view = M3ᵀ · rel）:
  ```
  lx = wx - ox, ly = wy - oy, lz = wz - oz
  vx = lx*m[0] + ly*m[3] + lz*m[6]
  vy = lx*m[1] + ly*m[4] + lz*m[7]
  vz = lx*m[2] + ly*m[5] + lz*m[8]
  nx = vx/|vz|, ny = vy/|vz|
  cot = 1/tan(fov_deg * pi/360)
  px = 0.5*(w + (h*nx)*cot)
  py = 0.5*(h - (h*ny)*cot)
  inFront = vz < 0
  ```
- カメラ行列の向き: 格納 4×3 行列 `M3` の行 0..2 は `[m0,m1,m2]`, `[m3,m4,m5]`, `[m6,m7,m8]`。列 0 = カメラ右、列 1 = カメラ上、列 2 = カメラ後方（world 座標）。**前方 = `(-m[2], -m[5], -m[8])`**（identity なら `(0,0,-1)`）。

### 3.2 Python カメラ API / カメラモード `[確認済み]`

- Python `ICamera` バインディング（houndshark report 12、`py-bindings-registrations.tsv`）は `SetScreenSize` / `GetScreenSize` / `GetOrigin` / `GetRayDirectionFromScreenPoint` / `GetScreenPointFromWorldPoint` の 5 メソッド。FOV や ADS 状態を返す Python メソッドは無い。`GetScreenSize` は native `+0x420` の 32-bit packed 値を返すだけ。
- `MEngine.GetGameplay().Player.Camera`（既存 ESP プローブでも使用）で上記 ICamera Python オブジェクトに到達できるが、外部 read-only では呼び出し不可。ESP は native ポインタから直接読む。
- `gclient/camera/`（B 形式スタブ）: `Camera.py`、`CameraExecutive.py`、`CameraCommand.py`、`mode/AimMode.py`、`mode/CustomAimMode.py`、`mode/FpsMode.py`、`mode/UsFpsMode.py`、`action/Aim.py` 等。FOV イージングは native `CameraManager.CameraEasing` の `ZoomFov` / `ZoomFov2` / `ZoomFov3` / `ZoomAdditiveFov` / `ZoomAdditiveFov2` / `ClearFovOffset`、`AdditiveFovOffset`、`AffiliatedFov` 等（reflection 名一覧より）。
- `gclient/ui/uimain/aim_ui.py`（完全復号）`AimCtrl.EnterAim`（line 110 以降）: ADS 開始/終了時に `MainPickupCtrl` / `LookAroundCtrl` の表示切替、near/far の変更（`SetNearAndFar`）、`gyroscope.GyroEnterAim()`、`auto_aim.ReAim()`、`assist_aim` 呼び出しを行う。ADS 状態は UI 側でも `is_aim` として保持されるが、外部からは UI インスタンス探索が必要になるため、**カメラ FOV の変化で検知するのが実用的** `[高確度]`。
- `+0x430 == 1`（identity 特殊状態）のときは W2S 不能・カメラ切替/シネマ等。FOV/行列更新が止まるため、キャリブレーションと AutoAim はこの状態を除外する。

### 3.3 FOV と感度の関係（何が分かっていて何が未確認か）

- `[確認済み]` 感度設定にはサイト種別ごとの個別キー（`sight_sensitivity_reddot` / `_2x` / `_4x` / `_8x` / `_12x`）と、`sight_sensitivity`（不开镜）、`fire_sensitivity*`（射撃中）、`left_fire_sensitivity*`（左射撃）がある。`sight_sensitivity_mode`（固定チェック: 4）/ `sight_sensitivity_house_mode`（増幅: 0/1）というモード切替もある。
- `[高確度]` ADS/スコープ切替で `cam.fov`（`+0x46C`）が変化する。FOV は `CameraEasing.ZoomFov*` により補間されるため、切替直後は過渡状態。**FOV が安定した後の値**で ADS/サイト種別を判定する。
- `[未検証]` 感度値と FOV の数理関係。候補は次の 3 つ:
  1. **サイト別キー方式**: ADS 中は `sight_sensitivity_<sight>` の % 値だけが効き、FOV による追加スケールは無い（`F=1`）。固定モードならこれに近い。
  2. **FOV 反比例方式**: `rad/px ∝ 1/fov` または `tan(fov_base/2)/tan(fov/2)`（画面上の角速度を一定にする）。
  3. **ハイブリッド/増幅方式**: `sight_sensitivity_house_mode`（感度増幅）や `sight_sensitivity_mode` により、上記に係数が掛かる。
- **サイト判定**: FOV の実測値から `zoom ≈ tan(fov_base/2)/tan(fov/2)` を出し、サイトキー（reddot/2x/4x/8x/12x）に対応付ける。実機で各サイトの FOV を採取してマップを作るのが確実。
- **解像度・単位の注意**: カメラ `w/h`（例 1374×960）は論理画面サイズ（iPad13,4 ランドスケープ 1194×834 pt）とアスペクト比が一致するがスケールが異なる。TouchInject の座標・ドラッグ量は **upright 論理 pt**。rad/pt の pt は TouchInject が送る座標単位であり、カメラ w/h の画素単位ではない。`MUI.GetScreenSize()`（論理）と ICamera の w/h（ゲーム内部解像度）を混同しない。

---

## 4. 入力 → カメラ回転の数式・係数

### 4.1 入力経路（静的解析で分かったこと）

- `[確認済み]` native の C++ reflection 名として以下が存在（`dumps/Game` の reflection メタデータ、VA 0x105647150 付近）:
  - `Messiah.ClientPlayer.TouchDown`（short `TouchDown`、method index 0x50、文字列 fileoff 0x4964ae1）
  - `Messiah.ClientPlayer.TouchUp`（index 0x51、0x4964b00）
  - `Messiah.ClientPlayer.TouchCancel`（index 0x52、0x4964b1d）
  - `Messiah.ClientPlayer.TouchMove`（index 0x53、0x4964b3e）
  - 参考: `ClientPlayer` には `Camera` / `AffiliatedCameras` / `Joystick` / `JoystickMove` / `JoystickSensor` / `MouseMove` / `Controller` 等の reflection 名も存在。
  - RTTI に `Messiah::PyClientPlayer` の `BindTouchMove` ラムダ型 `(uint32, float, float, uint16, uint16, float) -> void` が存在（`NSt3__110__function6__funcIZN7Messiah14PyClientPlayer13BindTouchMove...`、fileoff 0x4b8906b / 0x4b890e2）。
- `[確認済み]` Python の `ClientPlayer` バインディング（PyMethodDef 登録 10 件: descriptor40 6 件 + method32 4 件）に `TouchDown/TouchMove/TouchUp/TouchCancel` は無い（houndshark report 12）。タッチ→カメラ回転処理は native 側で完結している。
- `[未確認]` `TouchMove` の実関数本体（引数の意味・yaw/pitch への変換式・感度設定の読み先）は今回逆アセンブルしていない。reflection メタデータ周辺の関数（0x100a77b2c 等）は引数変換/ディスパッチ用ラッパで、Core の回転計算そのものではないことを確認した。

### 4.2 Python 側の関連モジュール（B 形式 = 本体欠落）

- `[確認済み]` `gclient/util/touch_smoother.pyc`（B 形式、1,091 bytes）:
  - 名前: `TouchSmoother`、`CalcSightSensitivity`、`GetTouchMode`、`_TouchTrackOn`、文字列 `'sight_sensitivity_mode'`。
  - 参照: `TOUCH_SMOOTHER_MAX_MOVE_SPEED_PER_SEC`、`TOUCH_TRACK_SPEED_WINDOW`、`TOUCH_TRACK_REF_FRAME_TIME`、`TOUCH_TRACK_GLITCH_SPEED`、`TOUCH_TRACK_DOWN/UP/CANCEL/FIRE_SETTLE`。
  - 用途: `gclient/ui/uimain/main_bottom_left_ui.py` の `MainBottomLeftCtrl._CreateTouchSmooth`（line 1160）、`active_skill_hud.py`、`main_top_left_ui.py` で使用。主にジョイスティック/射撃ボタンのタッチ平滑用と見られるが、カメラ視点側と無関係とは断定できない。
- `[確認済み]` `gclient/cconst.pyc`（B 形式）の関連定数名:
  - `TOUCH_SMOOTHER_SENSITIVITY_RATIO`、`TOUCH_SMOOTHER_SENSITIVITY_LOG`、`TOUCH_SMOOTHER_SENSITIVITY_LOG_INTERVAL`、`TOUCH_SMOOTHER_SENSITIVITY_SPEED_MAX`、`TOUCH_SMOOTHER_SENSITIVITY_SPEED_MIN`
  - `TOUCH_SMOOTHER_AIM_ACCELERATE_X`、`TOUCH_SMOOTHER_AIM_ACCELERATE_Y`
  - `GYROSCOPE_HORI_TOTAL_MAX_LIMIT`、`GYROSCOPE_VERT_TOTAL_MAX_LIMIT`、`GYROSCOPE_HORI_EFFECTIVE_MINIMUM`、`GYROSCOPE_VERT_EFFECTIVE_MINIMUM`、`GYROSCOPE_ROTATION_RATE_THRESHOLD`、`GYROSCOPE_FORMULA`、`GYROSCOPE_MODE_ALWAYS_OPEN/AIM_OPEN/NEVER`
  - `AIM_TYPE_REDDOT/2X/4X/8X/12X/MACHINE/HOLO`、`ESetting_Slider_Sight_Range/Fire_Range/Gyroscope_Range/...`
  - **数値は B 形式スタブに含まれない**（`co_consts` は文字列と Cython xline メタデータのみ）。
- 結論: 平滑化・加速カーブのヒント（速度依存、参照フレーム時間、AIM_ACCELERATE_X/Y）は存在するが、**タッチ視点にそれが適用されるか・数値・式は静的には確定できない**。`[未検証]` 実測で線形性/速度依存を確認する必要がある。

### 4.3 実測アンカーと数式候補

- オーナー実測: **240 pt 横スワイプ → 約 82°**（既定感度 100%・非 ADS と仮定）。
  - `82° = 1.43117 rad`、`1.43117 / 240 = 5.9632e-3 rad/pt`
  - `0.34167 °/pt`、`1° ≈ 2.927 pt`、`1 rad ≈ 167.7 pt`、`10° ≈ 29.3 pt`、`82° ≈ 240 pt`
- 候補式（水平・垂直別）:
  ```
  Δyaw   = signX * k_yaw   * S_eff * F(fov) * A(speed) * Δx_pt
  Δpitch = signY * k_pitch * S_eff * F(fov) * A(speed) * Δy_pt
  ```
  - `S_eff`: アクティブな感度キーの百分率 / 100（既定 100 なら 1.0）。状態選択:
    - 通常（非 ADS）: `sight_sensitivity`
    - 自由視点（小眼睛）: `new_lookaround_sensitivity`
    - ADS: `sight_sensitivity_<sight>`（reddot / 2x / 4x / 8x / 12x）
    - ADS + 射撃: `fire_sensitivity_<sight>`（左射撃なら `left_fire_sensitivity_<sight>`）
    - ジャイロ系キーはタッチドラッグには不使用
  - `F(fov)`: `1`（サイト別キー方式）、`fov0/fov`、`tan(fov0/2)/tan(fov/2)` のいずれか。実測で判別。
  - `A(speed)`: 加速/平滑項。速度・前フレームからの時間に依存する可能性（`TOUCH_SMOOTHER_AIM_ACCELERATE_X/Y`、`TOUCH_TRACK_REF_FRAME_TIME` 等）。小刻みな等速 move では `A≈1` に近づくと期待。
  - 初期値: 既定 100%・非 ADS・`F=1`・`A=1` と仮定するなら `k_yaw ≈ 5.963e-3 rad/pt`。`k_pitch` は別途実測（`k_pitch = k_yaw` かは未検証。上下感度比の設定キーは見当たらないが、ジャイロには H/V 個別上限がある）。
- デッドゾーン/クランプ/非線形:
  - タッチ視点のデッドゾーン有無は不明（ジャイロには `GYROSCOPE_*_EFFECTIVE_MINIMUM`、`gyroscope_ob_sensitivity` が存在）。1–2 px の極小ドラッグでカメラが動くか実機確認。
  - ピッチはカメラ/キャラの上下限（`FpsPlacer.PitchMin/PitchMax` 等の存在）でクランプされる。ヨーは周回可能。大角度では行列の回転ベクトル表現を使う。
  - 画面端/UI 上でのタッチ開始は別動作になるため、キャリブレーション・AutoAim とも安全な開始点が必要。

### 4.4 カメラ matrix から Δyaw / Δpitch を計算する式 `[確認済み: 行列レイアウトと W2S 式から導出]`

カメラ行列 `m`（`+0x434` の float[12]）から:

```js
// 前方ベクトル = (-m[2], -m[5], -m[8])。正規化して yaw/pitch を計算。
// 規約: yaw = atan2(fwd.x, fwd.z)（+Δyaw = 左回り / 世界 +Y 回転）、pitch = asin(fwd.y)（+ = 上向き）。
// identity は前方 (0,0,-1) なので yaw = π（±π 折り返しに注意）。
function camYawPitch(m) {
    var fx = -m[2], fy = -m[5], fz = -m[8];
    var n = Math.sqrt(fx*fx + fy*fy + fz*fz) || 1;
    return { yaw: Math.atan2(fx, fz), pitch: Math.asin(Math.max(-1, Math.min(1, fy / n))),
             forward: [fx / n, fy / n, fz / n] };
}
function wrapPi(a) { while (a > Math.PI) a -= 2 * Math.PI; while (a < -Math.PI) a += 2 * Math.PI; return a; }
function camDeltaYawPitch(m0, m1) {
    var a = camYawPitch(m0), b = camYawPitch(m1);
    return { dYaw: wrapPi(b.yaw - a.yaw), dPitch: b.pitch - a.pitch }; // rad
}
```

- 符号の意味: `+dYaw` = 左回り、`+dPitch` = 上向き（`m` が正しい回転行列のとき）。右スワイプで右回転なら `dYaw < 0`、上方向ドラッグ（upright で dy < 0）で上向きなら `dPitch > 0`。**実際の符号は実機で必ず確認**（反転設定・座標系の影響）。
- 大角度・ヨー折り返し・ピッチ ±90° 付近では、回転ベクトル表現が安定:
  ```js
  // ESP の既存 mat3FromCamM/mat3Mul/mat3Transpose/mat3Log を利用（tweak.js で定義済み）
  // M3 = カメラ姿勢（world 座標、列 = right/up/back）。mat3FromCamM(m) は M3ᵀ を返す。
  // 世界座標系の相対回転 dR_world = M3_cur * M3_prevᵀ = A_curᵀ * A_prev
  function camDeltaRot(m0, m1) {
      var A0 = mat3FromCamM(m0), A1 = mat3FromCamM(m1);
      var dR = mat3Mul(mat3Transpose(A1), A0); // A1ᵀ * A0 = M3_1 * M3_0ᵀ
      var rv = mat3Log(dR);
      return { dPitchUp: rv[0], dYawLeft: rv[1], dRoll: rv[2], rvec: rv }; // rad（小角度近似）
  }
  ```
  検証（数値確認済み）: identity → 右 90° 回転で `rvec = (0, -π/2, 0)`（`dYawLeft = -90°`）、上 30° 回転で `rvec = (+π/6, 0, 0)`（`dPitchUp = +30°`）。`camYawPitch` の差分と一致する。
- 1 px あたりのゲイン（rad/pt）:
  ```
  g_yaw   = dYaw / dx_pt     (dx_pt は TouchInject の upright 論理 pt 差分)
  g_pitch = dPitch / dy_pt
  ```
  複数回・左右/上下両方向の中央値/回帰で求める（符号付き）。直線性の確認は `|dx| = 20, 40, 80` で `g` が一定か、1 回の move か分割 move かで変わらないかを見る。

---

## 5. 動的算出 / キャリブレーション設計

### 5.1 基本方針: 直接読み取り + 実測キャリブレーションの併用（推奨）

```
         [genv.player.setting / LocalConfig が読める場合]
                   │ 感度キー値 (S%) を 1〜2 秒毎 or 変更検知で読む
                   ▼
カメラ matrix ──► yaw/pitch/fov → ADS/サイト判定 → S_eff 選択
   ▲                 │                                  │
   │                 ▼                                  ▼
   │        目標方向との誤差角 (Δyaw, Δpitch) ──► dragPx = Δangle / (k * S_eff * F(fov))
   │                                                    │
   │          TouchInject down/move/up (小分け)          │
   └──────────── 実測 Δyaw/Δpitch ←─────────────────────┘
                 │
                 ▼
       ゲイン観測 g = Δangle / Δpx（実測）で k / F / A を更新（EWMA/RLS）
       残差が閾値超 or FOV 変化 or 感度値変化 → 再キャリブレーション
```

- 直接読み取りは「感度設定変更・サイト切替・射撃/左射撃状態の倍率」を **即時に** 反映するために使う。
- 実測キャリブレーションは「k」「F(fov)」「A(speed)」の未知定数・非線形性・端末差を吸収するために常時併走させる。**感度が読めても実測更新は省略しない**。
- 感度が読めない場合は `S_eff=1` 固定で、FOV/サイト状態ごとの `g`（rad/pt）を直接学習するゲインスケジュール方式に切り替える。

### 5.2 直接読み取りが可能な場合の式・更新

1. **キー選択**（§4.3）:
   - `hip`: `sight_sensitivity`
   - `freeLook`: `new_lookaround_sensitivity`
   - `ads`: `sight_sensitivity_<sightKey>`（reddot / 2x / 4x / 8x / 12x）
   - `ads+fire`: `fire_sensitivity_<sightKey>`
   - `ads+leftFire`: `left_fire_sensitivity_<sightKey>`
2. **ゲイン式**:
   ```
   g_yaw   = k_yaw   * (S_active / 100) * F(fov)
   g_pitch = k_pitch * (S_active / 100) * F(fov)
   dragPx_x = Δyaw_target   / g_yaw       // Δyaw_target = 目標方向 - 現在 yaw（wrap 済み）
   dragPx_y = Δpitch_target / g_pitch
   ```
   - `k_yaw` の初期値はオーナー実測から `5.963e-3 rad/pt`（S=100, F=1 と仮定した場合）。実機キャリブレーションで更新する。
   - `k_pitch` は別途キャリブレーション。`k_pitch/k_yaw` を「上下比」として保存してもよい。
   - `F(fov)` は初期 `1`。ADS 実測で FOV 依存が確認されたら `tan(fov_base/2)/tan(fov/2)` 等に置換（`fov_base` は通常時の実測 FOV）。
   - `sight_sensitivity_mode == 4`（固定）や `sight_sensitivity_house_mode == 1`（増幅）のときは `S_eff` の掛け方が異なる可能性があるため、実測比 `S_measured/S_formula` をモード別に学習する。
3. **読み取り更新**:
   - `player.setting` スロットを 1–2 秒毎に再収集（dict resize 対策、ESP の既存パターン）。設定画面が開いていなくても値は変わり得る（クラウド同期）。
   - 値の変更を検知したら `g` を `S_new/S_old` で即時スケールし、次回の実測で補正。
   - 読み取り失敗・型不一致（None/str/descriptor）時は最後の既知値を使わず、キャリブレーション値にフォールバック。
4. **診断出力**（実装する場合）: `espStatus().autoAim = { source: 'player.setting'|'calibration', sens: {...}, activeKey, sight, fov, gYaw, gPitch, kYaw, kPitch, samples, residualDeg, lastCalAt }`。

### 5.3 感度が読めない場合のオンライン自動キャリブレーション

#### 5.3.1 状態機械

| 状態 | 動作 | 遷移条件 |
|---|---|---|
| `IDLE` | カメラ安定待ち（`flag430!=1`, `|ω|` 小, fov 安定, タッチなし） | 安定 → `TEST_DRAG` |
| `TEST_DRAG` | 安全点でテストドラッグ（down → move×N → up）。水平/垂直を別々に実施 | up 完了 → `MEASURE`（失敗時 `RETRY`/`CALIB_FAIL`） |
| `MEASURE` | ドラッグ前後のカメラ matrix を比較し `Δyaw/Δpitch` を算出。カメラ沈静化後に再サンプル | 有効サンプル → `UPDATE`、ノイズ/無変化 → `RETRY` |
| `UPDATE` | `g_yaw = Δyaw/Δx`, `g_pitch = Δpitch/Δy` をロバスト更新（EWMA/中央値/RLS）。符号も更新 | → `IDLE`（または `APPLY` へ） |
| `APPLY` | クローズドループ制御（残差 → dragPx → down/move/up） | 残差 < deadband or timeout → `IDLE` |
| `RECAL` | FOV 変化 > 2°、サイト切替、感度値変化、残差過大、一定時間経過で再キャリブレーション | → `IDLE` → `TEST_DRAG` |

#### 5.3.2 テストドラッグの設計

- **開始位置**: UI ボタン・ミニマップ・ジョイスティック・射撃/ADS ボタンを避けた空き領域。候補を複数持ち、ドラッグ後に「カメラが期待方向へ動いた & UI が反応していない」ことで採用/除外する。例: upright 画面の `(0.62W, 0.32H)` 付近（機種・レイアウトで要調整）。
- **サイズ**: 水平 `±20〜40 pt` を基本。ノイズフロア（後述）より十分大きくなるよう、初回は 40 pt、推定 `rad/pt` が得られたら 20 pt に縮小。垂直は `±20〜30 pt`（上下端に余裕がある位置で）。
- **分割**: down → move を 2〜6 回（60Hz 相当で 16〜50ms 間隔）→ up。1 回の巨大 move は加速/平滑の影響を受けやすいので分割。`stepMs` は 16〜33ms を基本に実測で線形域を確認。
- **安全**: 1 本指（id 0）、down 後は必ず up（失敗時 cancel/up）、総 down 時間上限（例 250ms）、`residualDown` 0 を確認。TouchGuard の録画/遮断領域と重ねない。射撃・ADS ボタンに触れない。
- **測定**: down 直前と up 後に 200〜400ms 待ってカメラが沈静した matrix を取得（FOV イージング完了も待つ）。`Δyaw/Δpitch` は `camDeltaYawPitch` または `camDeltaRot` で算出。ドラッグ中に大きい角度変化・カメラ切替・`flag430==1` を検出したらサンプル破棄。
- **ノイズフロア**: `|Δyaw|` が 0.05° 未満ならサンプル不採用（無変化/未配送）。ドラッグ量を増やすか、注入 API（`iohid_local`/`iohid_sb`）や開始点を変えて再試行。
- **符号**: `signX = sign(Δyaw / Δx)`、`signY = sign(Δpitch / Δy)` を実測で確定（通常 `signX = -1`（右スワイプ→右回転=負 yaw）、`signY = -1`（dy<0 上ドラッグ→上向き=正 pitch）と予想されるが実測必須）。

#### 5.3.3 ゲイン推定と更新

- 基本推定:
  ```
  g_yaw_trial   = dYaw / dx_pt
  g_pitch_trial = dPitch / dy_pt
  ```
- 複数試行の中央値（外れ値・UI 誤タッチ・カメラ切替に強い）を採用し、指数移動平均 `g ← (1-α)g + α g_meas`（α = 0.25〜0.4）で追従。または RLS（2 パラメータ `k`, 感度倍率）で `Δangle = k * S * Δpx` を回帰。
- 残差ベース更新: 制御中も `g_obs = 実測回転角 / 指令 px` が得られるので、`|dragPx| ≥ 4 pt` かつ飽和/クランプ無しのサンプルで随時更新。
- **ゲインスケジュール**: 直接読み取りなしの場合、キーを `(sightBucket, fovBucket)`（例: fov を 2° 単位で丸めたもの、ADS/hip フラグ）として各バケットに `{g_yaw, g_pitch, n, lastAt}` を保存。初見バケットはテストドラッグで初期化。FOV が変わったら別バケットとして再キャリブレーション（前バケットの値で初期化し、必要なら 1 回テスト）。

#### 5.3.4 クローズドループ制御（AutoAim 本体）

1. **目標方向**: ESP の対象ボーン（頭/胸）world 座標（速度予測 `predWorld` 併用）から `t = normalize(target - cam.origin)`。FOV 内/視界外は問わないが、カメラからの相対角を算出。
2. **誤差角**: 現在のカメラ前方 `f` と `t` から `Δyaw = wrap(atan2(t.x,t.z) - atan2(f.x,f.z))`、`Δpitch = asin(t.y) - asin(f.y)`。ピッチはカメラ上下限と自機の姿勢を考慮しクランプ（例 ±60°、大きく外れる場合は画面外として一度に狙わない）。
3. **P 制御/分割実行**: `cmdYaw = Kp * Δyaw`（Kp 0.7〜1.0、行き過ぎ防止）、`dragPx_yaw = signX * cmdYaw / g_yaw`、`dragPx_pitch = signY * Δpitch / g_pitch`。1 指令あたりの最大ドラッグを制限（例 80–120 pt、画面内に収まる範囲）。大きな誤差は数サイクルに分割。
4. **タイミング**: カメラの更新は注入 move に対して 1 フレーム以上の遅延がある。**前回 move の効果がカメラ matrix に反映されるのを待ってから次を計算**（連続 PID で古いカメラに積み増さない）。1 サイクル = 「down → 小分け move（1〜数回）→ 観測 → 必要なら追加 move → up」。残差が小さいときは down を維持したまま小刻み補正でもよいが、down 時間上限と残留リスクを守る。
5. **停止条件**: `|Δyaw| < deadband` かつ `|Δpitch| < deadband`（例 0.1–0.2°、あるいはターゲット角半径相当）、またはタイムアウト（例 300–500ms）。停止時は必ず `up`（/ `cancel`）。
6. **適応ゲイン**: 各サイクルで実測 `Δangle/Δpx` を取得し、`g` を更新。`|実測|` が予測の 1.5 倍/0.6 倍を外れたら外れ値/状態変化を疑い、再キャリブレーションまたはサンプル破棄。
7. **FOV/ADS 変化**: `|fov - fovLast| > 2°` かつ沈静後に確定 → サイトキー再判定（直接読み取りならキー切替のみ、無しなら再キャリブレーション）。`flag430==1`・カメラ無効・origin テレポートは中断して `up`。

#### 5.3.5 パラメータ初期値（提案）

| 項目 | 初期値 | 備考 |
|---|---|---|
| deadband | 0.10–0.20° | ターゲット距離・ボーンサイズで調整 |
| テストドラッグ | 水平 40 pt / 垂直 30 pt | 初回。学習後は 20 pt |
| move 分割 | 4 steps × 16–30 ms | 60Hz 程度 |
| 安定待ち | 200–400 ms | FOV イージング含む |
| |ω| 安定閾値 | < 0.02 rad/s | 既存 `camPredState` の速度推定を利用可 |
| fov 再キャリブ閾値 | 2.0° | 沈静後 |
| ゲイン更新 α | 0.3 | 中央値/RLS でも可 |
| 1 指令最大ドラッグ | 80–120 pt | 画面内・UI 非接触を確認 |
| 総 down 時間上限 | 250 ms | 残留・長押しリスク低減 |
| 無変化判定 | 0.05° 未満 | 注入未達/デッドゾーン切り分け |

### 5.4 リスク・限界（設計観点）

- **加速・平滑・フレーム依存**: `TOUCH_SMOOTHER_AIM_ACCELERATE_X/Y` 等の存在は、高速スワイプで px→角度が非線形になり得ることを示す。小分け move で線形域を使う、速度一定を保つ、実測更新を常時行う、の三点で緩和。
- **カメラ遅延/イージング**: FOV 変更・カメラ切替・リスポーン直後は matrix が過渡状態。安定待ちと `flag430` チェック必須。
- **ピッチ限界・ジンバル**: 真上/真下付近で yaw が不安定。ピッチクランプと回転ベクトル利用。
- **画面外/背後**: 誤差角が 90° を超える場合は分割し、カメラ前方へ誘導。背後の敵に直接大角度ドラッグしない。
- **UI 誤タッチ**: 開始点が UI に当たると射撃/ADS/ジョイスティックが発火。開始点検証と up 保証、TouchGuard との領域調整。
- **残留タッチ**: down 後は必ず up/cancel。例外・タイムアウト・プロセス中断に備え `touch_inject cancel_all` を定期/異常時に送る。
- **検知・挙動**: 合成タッチによる自動エイムは人間の操作と異なる統計（一定間隔・直線 move・正確な停止）を生む。ESP/TouchInject の利用ポリシーと合わせ所有者判断。ランク戦・実戦での常用は避け、検証は射撃場/ロビー等で行う。
- **静的解析の限界**: 18,902 モジュールのうち 9,019（B 形式）は関数本体が復号ファイルに無く、1 モジュールは走査不能。Game バイナリの native 処理（`TouchMove` 等）も未逆アセンブル。設定の既定値・数値範囲・FOV マップは実機/データ依存。

---

## 6. 実機検証手順（Breaker 向け・read-only + 既存 TouchInject のみ）

> 前提: 実機 MCP は Breaker が操作する。ここでは新しい MCP ツールやコード変更を前提にせず、既存の `script_eval` / `touch_inject` / Settings UI だけで測定できる手順を示す。TouchGuard のレコーディングは停止し、TouchInject テストビューは `test_hide` で隠す。検証は射撃場またはロビー（キャラクター表示中、射撃/ADS を誤発火しない状態）で行い、ランク戦では実施しない。

### 6.0 前提確認

1. jinsb を Inject（`injected=1`）、KnivesESP スクリプト（`com.34306.knivesesp`）有効、TouchInject 有効。
2. `script_eval {"name":"com.34306.knivesesp","code":"espStatus().py.ok"}` が `true`、`espStatus().cam` に `matrix`/`fov` があり `flag430 != 1`（無効時は `cam` が `{valid:false,error:...}` になる）。
3. `touch_inject {"action":"status"}` で `availableApis`、`initCleanup.ok=true`、`downFingers=[]`、`residualDown=false`。テストビュー非表示。

### 6.1 カメラの yaw/pitch スナップショット関数を仕込む

KnivesESP の永続 JSContext にグローバル関数を定義する（`script_eval` は同じ JSContext なので以降の呼び出しで再利用可能。失敗する場合は都度同じスニペットを貼る）。

```js
globalThis.__aaSnap = function () {
  try {
    var s = espStatus();
    var c = s && s.cam;
    if (!c || !c.matrix) return { ok: false, cam: c || null };
    var m = c.matrix;
    var fx = -m[2], fy = -m[5], fz = -m[8];
    var n = Math.sqrt(fx * fx + fy * fy + fz * fz) || 1;
    return {
      ok: true, t: Date.now(), fov: c.fov, w: c.w, h: c.h, flag430: c.flag430,
      yawDeg: Math.atan2(fx, fz) * 180 / Math.PI,
      pitchDeg: Math.asin(Math.max(-1, Math.min(1, fy / n))) * 180 / Math.PI,
      fwd: [fx / n, fy / n, fz / n], matrix: m, origin: c.origin
    };
  } catch (e) { return { ok: false, error: String(e) }; }
};
0
```

- 呼び出し: `script_eval {"name":"com.34306.knivesesp","code":"__aaSnap()"}` → 結果（`yawDeg`/`pitchDeg`/`fov`/`matrix`）を記録。
- 差分計算スニペット: ドラッグ前に `__aaBefore = __aaSnap()` を保存し、ドラッグ後に以下を実行する（`a`/`b` は matrix 配列）:
  ```js
  (function (a, b) {
    function yp(m) { var fx=-m[2],fy=-m[5],fz=-m[8],n=Math.sqrt(fx*fx+fy*fy+fz*fz)||1; return { yaw: Math.atan2(fx,fz), pitch: Math.asin(Math.max(-1,Math.min(1,fy/n))) }; }
    function wrap(x){ while (x>Math.PI) x-=2*Math.PI; while (x<-Math.PI) x+=2*Math.PI; return x; }
    var p = yp(a), q = yp(b);
    return { dYawDeg: wrap(q.yaw - p.yaw) * 180 / Math.PI, dPitchDeg: (q.pitch - p.pitch) * 180 / Math.PI };
  })(__aaBefore.matrix, __aaSnap().matrix)
  ```
  別の `script_eval` 呼び出しでも保持されるよう、`globalThis.__aaBefore = __aaSnap(); 0` のようにグローバルへ保存する。簡易には before の `yawDeg`/`pitchDeg` を控えて after との差を取ってもよい（`yawDeg` は ±180° 折り返しがあるので差の正規化 `while` を忘れない）。
- 追加フィールド確認（生メモリ。`camPtr`, `PID`, `mem` は KnivesESP のグローバル）:
  ```js
  (function () {
    if (typeof camPtr === 'undefined' || !camPtr) return null;
    return { camPtr: '0x' + camPtr.toString(16), fov: mem.f32(PID, camPtr + 0x46C),
      f464: mem.f32(PID, camPtr + 0x464), f468: mem.u8(PID, camPtr + 0x468),
      flag430: mem.u8(PID, camPtr + 0x430), flag431: mem.u8(PID, camPtr + 0x431),
      owner: mem.u64(PID, camPtr + 0x428) };
  })()
  ```

### 6.2 `genv.player.setting` / 感度値の読み取りプローブ（最重要）

```js
(function () {
  try {
    if (typeof py === 'undefined' || !py.ok || !py.genv) return { ok: false, why: 'py not ready' };
    var pslot = py.slots && py.slots['player'];
    var p = pslot ? slotGet(pslot) : null;
    if (!isPtr(p)) {
      var tmp = {};
      if (instanceCollect(py.genv, ['player'], tmp) && tmp['player']) p = slotGet(tmp['player']);
    }
    if (!isPtr(p)) return { ok: false, why: 'genv.player not found' };
    var out = { ok: true, playerPtr: '0x' + p.toString(16), playerType: typeName(p) };
    var keys = ['new_lookaround_sensitivity','sight_sensitivity','sight_sensitivity_reddot','sight_sensitivity_2x','sight_sensitivity_4x','sight_sensitivity_8x','sight_sensitivity_12x','fire_sensitivity','fire_sensitivity_reddot','fire_sensitivity_2x','fire_sensitivity_4x','fire_sensitivity_8x','fire_sensitivity_12x','left_fire_sensitivity','gyroscope_sensitivity','gyroscope_shoot_sensitivity','sight_sensitivity_mode','sight_sensitivity_house_mode','player_sensitivity_option'];
    var sslot = {};
    instanceCollect(p, ['setting'], sslot);
    if (sslot['setting']) {
      var sp = slotGet(sslot['setting']);
      out.settingPtr = sp ? '0x' + sp.toString(16) : null;
      out.settingType = sp ? typeName(sp) : '';
      if (isPtr(sp)) {
        var vals = {};
        keys.forEach(function (k) {
          var sl = {};
          if (instanceCollect(sp, [k], sl) && sl[k]) {
            var v = slotGet(sl[k]);
            var num = pyNumber(v);
            vals[k] = num !== null ? num : (pyUnicode(v, 80) || ('<' + typeName(v) + '>'));
          }
        });
        out.values = vals;
        if (typeName(sp) === 'dict') {
          var de = dictEntries(sp), dvals = {};
          if (de) de.entries.forEach(function (e) {
            var k = keyNameOf(e.key);
            if (k && keys.indexOf(k) >= 0) { var n = pyNumber(e.val); dvals[k] = n !== null ? n : (pyUnicode(e.val, 80) || ('<' + typeName(e.val) + '>')); }
          });
          out.dictValues = dvals;
        }
        var refs = {};
        instanceCollect(sp, ['config', 'local_config', 'LocalConfig', '_config', 'setting'], refs);
        Object.keys(refs).forEach(function (k) { var v = slotGet(refs[k]); refs[k] = v ? (typeName(v) + '@0x' + v.toString(16)) : null; });
        out.refs = refs;
      }
    } else {
      out.settingInInstanceDict = false;
      var pt = typeInfo(p);
      if (pt && isPtr(pt.tpDict)) {
        var cs = {};
        if (dictCollect(pt.tpDict, ['setting'], cs) && cs['setting']) {
          var dv = slotGet(cs['setting']);
          out.classSetting = dv ? (typeName(dv) + '@0x' + dv.toString(16)) : null;
        } else out.classSetting = null;
      }
      out.playerTypeName = pt ? pt.name : '';
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
})()
```

- 期待される結果の読み方:
  - `values` に `sight_sensitivity` 等の数値（例 100）が入る → **経路 A 成功**。`config.LocalConfig` を経由せずに直接読める。`player.setting` のインスタンス dict にキーが実在する。
  - `settingInInstanceDict:false` かつ `classSetting` が `getset_descriptor` / `property` / `member_descriptor` → `setting` は Cython の property/member。値が instance dict に無い場合、外部 read-only での直接読み取りは native レイアウト解析が必要。`member_descriptor` なら `PyMemberDef.offset` から player+offset を読める可能性がある（上級・未検証）。`property`/`getset_descriptor` は外部から呼べず困難 → キャリブレーション方式へ。
  - `settingType` が `CSetting` 等で `values` が空 → `CSetting` が native cdef フィールドまたは `__getattr__` 実装。インスタンス `__dict__` が空かどうかを `dictEntries` で追加確認し（プローブに列挙を足す）、空なら直接読み取りは保留。
  - `settingPtr` が null または `settingType` が `NoneType` → ロビー等で未初期化の可能性。試合/訓練場で再試行。
- 代替プローブ（`_LocalConfig` / `LocalConfig` の探索補助）: `espStatus().py` には `genv`/`builtins`/`interp` のアドレスが既に出力される。`sys.modules` 経由の到達には CPython 3.14 の `PyInterpreterState.imports.modules` オフセット特定が必要で、今回未実施。`genv.player` のクラス dict や関数 `__globals__` 経由で `gclient.config` モジュール dict を辿れるかは、上記 `refs` や `classSetting` の結果を見てから判断する。

### 6.3 感度変更 A/B テスト（Settings UI + タッチドラッグ実測）

目的: (a) 感度値が外部から読めるか、(b) 感度 % の変化が `rad/pt` に比例するか、(c) ADS/サイトでキーが切り替わるか、(d) 加速・分割・フレーム依存の有無を確認。

1. **基準状態（hip / 非 ADS）**:
   - 感度設定を既定（例: 不开镜 `sight_sensitivity` = 100%、自由視点 = 100%）にし、Settings UI の表示値を記録。
   - `__aaSnap()` を実行し、`fov` と `yawDeg`/`pitchDeg` を記録。
   - ゲーム画面の空き領域（例: 論理座標 `x≈0.62W, y≈0.32H`）から `touch_inject` で水平ドラッグ:
     ```
     {"action":"down","x":X0,"y":Y0,"id":0}
     {"action":"move","x":X0+20,"y":Y0,"id":0}
     {"action":"move","x":X0+40,"y":Y0,"id":0}
     {"action":"up","x":X0+40,"y":Y0,"id":0}
     ```
     （X0, Y0 は端末の upright 論理画面から計算。iPad13,4 ランドスケープなら W=1194,H=834 で X0≈740,Y0≈267。向き・UI 配置に応じ調整。1 回の move を 20pt ずつに分けることで加速の影響を抑える。MCP の往復遅延が大きい場合は move 間隔が長くなるが、その場合は `stepMs` を変えた比較として扱う。）
   - 300ms 待って `__aaSnap()` → `dYaw = yaw_after - yaw_before`（wrap 正規化）、`dPitch` を計算。`g_yaw = dYaw_rad / 40`。
   - 同じ操作を `dx = -40`、`dy = ±30`（垂直）でも 3 回ずつ実施。`status` で `downFingers=[]`、`residualDown=false` を確認。カメラが動かない/UI が反応する場合は開始点を変更。
2. **感度変更**: Settings UI で `不开镜` 感度を例 50% / 100% / 200%（設定可能範囲で）に変更 → 各々で 6.2 プローブを実行（読める値の確認）→ 上記ドラッグ測定を 3 回ずつ実施。`g(50)/g(100)`、`g(200)/g(100)` が 0.5 / 2.0 に一致するか確認。
3. **サイト/ADS**: 射撃場で照準ボタン/ADS に入り（タップまたは長押しで保持）、FOV が下がって安定するのを待つ（`__aaSnap().fov` を数回サンプリング）。ADS 中に同様のドラッグ測定を行い、`fov`、`g_yaw`、`g_pitch`、プローブの `values`（`sight_sensitivity_*` 系）を記録。可能なら reddot / 2x / 4x / 8x / 12x を切替えて各 FOV と `g` を採取。
4. **射撃中/左射撃**: 射撃ボタンを押しながら（射撃場で）ドラッグ測定。`fire_sensitivity*` / `left_fire_sensitivity*` のどちらが効くか、`values` の変化を記録。安全のため弾は空撃ち/壁撃ちで可。
5. **線形性・速度/分割依存**:
   - 60 pt ドラッグを 1 move / 4 move / 8 move で比較（合計移動量は同じ）。`g` の差を記録。
   - `stepMs` 16 / 33 / 50ms で比較（MCP ツールの `stepMs` は `touch_inject` の `down/move/up` には無いため、`test_drag` ではなく手動の呼び出し間隔で近似。可能なら `down`/`move` の送信間隔をログのタイムスタンプで記録）。
   - 20 / 40 / 80 pt で `g` が一定か確認（デッドゾーン・飽和・加速の有無）。
6. **記録テンプレート**（各試行）:

| trial | 状態 | 感度キー値 | fov | dx/dy (pt) | steps | Δyaw (°) | Δpitch (°) | g_yaw (rad/pt) | g_pitch (rad/pt) | 備考 |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | hip 100% | sight=100 | 60.x | +40/0 | 2 | | | | | |
| 2 | hip 50% | sight=50 | | +40/0 | 2 | | | | | |
| 3 | ADS reddot | sight_reddot=... | | +40/0 | 2 | | | | | |

### 6.4 検証結果の判定分岐

| 観測 | 判定・次アクション |
|---|---|
| 6.2 で `values` に数値が入る | 直接読み取り実装へ。`espStatus().autoAim` に値と `g` を出す最小実装を追加し、感度 A/B で比例性を確認 |
| 6.2 で `classSetting` が `property`/`getset_descriptor`、または `values` 空 | 外部 read-only での直接読み取りは保留（native レイアウト解析またはキャリブレーション方式）。`espStatus().autoAim` はキャリブレーション値のみにする |
| 6.3 で `g(50)/g(100)=0.5`, `g(200)/g(100)=2` | 感度 % が線形倍率。`S` の直接スケールが有効 |
| 6.3 で比率が 0.5/2 から外れる | モード（固定/増幅/サイト別）や加速の影響。モード別係数 or 実測ゲイン優先 |
| ADS で `g` が変わらず FOV だけ変わる | サイト別キー方式（`F=1`）に近い。サイト判定＋キー選択で対応 |
| ADS で `g` が `tan(fov/2)` 比に比例 | FOV スケール方式を採用（`F(fov)` を実測フィット） |
| 1 move と 8 move で `g` が大きく異なる / 20pt と 80pt で非比例 | 加速・平滑あり。小分け等速 move を標準にし、実測ゲインを毎サイクル更新 |
| 同じ 40pt でも試行間ばらつき大 | UI 誤タッチ/カメラ過渡/注入未達を疑い、開始点・待機時間・API を確認。中央値採用と外れ値棄却 |

### 6.5 報告してほしいもの（Breaker → 開発）

- `touch_inject status`（API、orientation、residual）、`espStatus().cam` の `fov,w,h,flag430,matrix`。
- 6.2 プローブの JSON（`playerType`, `settingType`, `values`, `dictValues`, `classSetting`, `refs`）。
- 6.3 の表（hip / ADS 各サイト / 射撃 / 左射撃、感度 50/100/200、dx/dy、steps、fov、Δyaw/Δpitch）。
- 追加フィールド `+0x464` / `+0x468` / `+0x431` の ADS 前後値（6.1 スニペット）。
- 速度/分割依存テストの結果と、カメラが動かなかった/UI が反応した開始位置の記録。

---

## 7. 既存 KnivesESP への組み込み案（参考・今回は未実装）

実行時プローブで `values` が読めることを確認できた場合の最小変更案:

1. `GENV_ATTRS` は既に `player` を含む。`py.slots['player']` → `setting` スロットを 1–2 秒毎に再収集し、`CSetting` インスタンスに対し既知の感度キー（`sight_sensitivity*`, `fire_sensitivity*`, `left_fire_sensitivity*`, `new_lookaround_sensitivity`, `sight_sensitivity_mode`, `sight_sensitivity_house_mode`）を `instanceCollect` で収集。`pyNumber` で数値化してキャッシュ。
2. `espStatus().autoAim` を追加:
   ```text
   autoAim: {
     source: 'player.setting' | 'none',
     playerType, settingType, lastReadAgeMs,
     values: { sight_sensitivity: 100, ... },
     fov: cam.fov, sight: 'hip'|'reddot'|'2x'|..., activeKey,
     gain: { gYaw: 0.00596, gPitch: 0.0049, kYaw, kPitch, samples, lastSampleAt, residualDeg }
   }
   ```
3. `espStatus().cam` に `yawDeg` / `pitchDeg`（`camYawPitch(cam.m)`）を追加（デバッグ・実測の便宜）。
4. キャリブレーション部は独立した JS 関数/状態として追加し、`TouchInject` 呼び出しは既存 MCP 経由または将来の AutoAim 専用アクションで行う（KnivesESP 自体は read-only のまま。タッチ注入は jinsb 側の別コンポーネントに分離するのが安全）。
5. ホストテスト: `tools/test_knivesesp.js` のモック Python ヒープに `player.setting` を追加し、キー読み取り・型不一致・pointer 変更のテストを追加する。実機なしで検証できる範囲を増やす。

> 今回は実行時レイアウトが未検証のため、コード変更は行っていない（`espStatus()` の既存出力・prefs・CI/esp-repo への影響を避けるため）。上記は 6.2 の結果を見てから最小差分で実装するのが安全。

---

## 8. リスク・検知・安全面

- **自動エイムの挙動検知**: 合成タッチの連続ドラッグは人間のスワイプと異なる（一定速度・直線・正確な停止・高頻度）。タッチ開始位置を固定しすぎない、移動を小分けにしすぎない、人間らしいジッター/可変遅延を入れる等の緩和は挙動検知に対して限界がある。ESP と同様、アカウントリスクは所有者判断。検証は射撃場/ロビーで行う。
- **UI 誤操作**: タッチ開始位置が射撃・ADS・ジョイスティック・マップ・ピックアップに当たると意図しない動作。開始点は空き領域に限定し、キャリブレーションで検証する。TouchGuard の遮断領域と AutoAim の操作領域が衝突しないよう設定する。
- **残留タッチ**: down 後の up 漏れは長押し・誤操作の原因。例外/タイムアウト/カメラ切替時に `cancel`/`cancel_all`。TouchInject の `released`/`residualRisk` を確認。
- **カメラ状態**: `flag430==1`（identity）、カメラ切替（観戦/シネマ/車両）、FOV イージング中、リスポーン/テレポート、視点反転設定。いずれも誤差計算を破綻させるためガードする。
- **設定のずれ**: クラウド設定・スキーム切替（`player_sensitivity_option`）・固定/増幅モード・射撃/左射撃状態。直接読み取り値と実測 `g` の不一致を常時監視し、実測を優先する。
- **静的解析の前提**: B 形式 9,019 モジュールの関数本体欠落、native `TouchMove` 未逆アセンブル、既定値/範囲データ未回収。Game のバージョンアップでキー名・オフセット・クラス構成が変わり得る（`_PyRuntime` 版数チェックは既存 ESP にある）。
- **本レポートの未検証事項**: 実機での `player.setting` 読み取り、FOV と感度キーの対応、加速/平滑の実在、`+0x464/+0x468` の意味、`LocalConfig` への外部到達。いずれも §6 で確認できるよう手順化した。

---

## 9. 参考資料

### 9.1 本リポジトリ（jinsb / esp）

- `source/tweaks/KnivesESP/tweak.js`（v1.1.17）: カメラチェーン・Python ヒープ読み（`typeInfoAt`, `instanceCollect`, `dictEntries`, `slotGet`, `pyUnicode`, `pyNumber`, `mat3FromCamM`, `mat3Log`）、`GENV_ATTRS = ['player','combat_player','space','camera']`、`buildStatus()`。
- `ESP.md` §4.1（カメラ・Python ヒープ・エンティティ・ボーン）、`TOUCHINJECT.md`（`touch_inject` の `down/move/up/cancel/cancel_all`、座標系 upright/natural/normalized、残留対策、実機手順）、`VISIBLECHECK.md`（復号 Python 検索手法・確度区分の参考）、`ESP_FIXES19.md`（カメラ予測・行列数学）。
- `MCP.md`（`script_eval {"name":"com.34306.knivesesp","code":"espStatus()"}`）。

### 9.2 復号 Python（ローカル `knivesout-ios/dumps/`）

| モジュール | 種別 / id | 確認した内容 |
|---|---|---|
| `gclient/ui/uimain/setting_advance_ui.py` | pyc-b22-clean id=88 | `PlayerSensitivityOption`, `SettingAdvanceCtrlOld`, `_InitLocalSensitivitySetting`(278), `SelectScheme`(366), `_onSaveConfigClick`(485), `OnSliderUpdated`(521), `QuerySensitivitySetting`(566), `UpdateLocalSensitivitySettingByLocalConfig`(581), `CheckLocalModified`(633) |
| `gclient/ui/uimain/ShootRangeQuickSettingUI.py` | pyc-b22-clean id=3970 | `MainQuickSettingCtrl/InitData`(163) の 32 キー、`OnClickSetting`(79) の `CheckSettingSensitivityModified` |
| `gclient/ui/uimain/setting_minus_plus_slider.py` | pyc-b22-clean id=97313 | `InitConfig`(125), `SetSlider`(187), `IsPercent`(226), `GetAimType`(173) |
| `gclient/ui/uimain/setting_auto_pickup_ui.py` | pyc-b22-clean | `CheckCloudConfig`(428) の `genv.player.setting.my_pickup` |
| `gclient/ui/uimain/setting_base_ui.py` | pyc-b22-clean id=44231 | `gyroscope_mode` / `gyroscope_smooth` / `gyroscope_response_curve` 等の UI |
| `gclient/ui/uimain/setting_social_ui.py` | pyc-b22-clean | `genv.player.setting` の属性/.get/getattr 使用例 |
| `gclient/ui/uimain/team_gathering_ui.py` | pyc-b22-clean | `genv.player.setting.<attr>` 使用例 |
| `gclient/ui/uimain/aim_ui.py` | pyc-b22-clean | `AimCtrl.EnterAim`(110): ADS 時の near/far・`GyroEnterAim`・`ReAim` |
| `gclient/cconst.pyc` | pyc-bformat-modules（B 形式） | 32 個の感度キー文字列、`TOUCH_SMOOTHER_*`, `GYROSCOPE_*`, `AIM_TYPE_*`, `ESetting_Slider_*` |
| `gclient/config.pyc` | pyc-bformat-modules | `MConfig`, `_LocalConfig`（xline 25299/28952）, `LocalConfig`, `console_sensitivity_data` |
| `gclient/util/setting_util.pyc` | pyc-bformat-modules | `ISetting`, `CSetting`, `MConfig`, `UserSettingKey` |
| `gclient/avatarmembers/cimp_setting.pyc` | pyc-bformat-modules | `GetClientSetting`, `OnPlayerClientSettingChanged`, `CSetting`, `PlayerAvatarMember` |
| `gclient/util/touch_smoother.pyc` | pyc-bformat-modules（1,091 B） | `TouchSmoother`, `CalcSightSensitivity`, `GetTouchMode`, `TOUCH_TRACK_*` |
| `gshare/consts.pyc` | pyc-bformat-modules | `MYCONFIG_SENSITIVITY_1/2/3`, `CONFIG_SENSITIVITY_LIST`, `my_sensitivity` 等 |
| `gclient/camera/Camera.py`, `mode/AimMode.py`, `action/Aim.py`, `camera_combat_data.py`, `camera_gui_data.py` | 混在 | カメラモード/データのフィールド名（FOV/zoom/pitch 系） |
| `gclient/local/lang_zh_old.py`, `lang_en_old.py` | pyc-final | 感度 UI ラベル文字列（灵敏度・固定模式・加速模式 等） |

### 9.3 Game バイナリ（`dumps/Game` v20.0）

- ICamera: vptr `base + 0x555F1F68`、フィールドは grampus report 66 参照。カメラチェーン `base+0x6E6C968 → +0x40 → +0x58 → +0x248`。
- reflection: `Messiah.ClientPlayer.TouchDown/TouchMove/TouchUp/TouchCancel`（VA 0x105647150 付近、fileoff 0x4964ae1 / 0x4964b3e 等）、`ClientPlayer` vtables 0x1055b9498（69 slots）/ 0x1055b96d0（59 slots）。
- RTTI/reflection: `Character::CameraCtrl`（vtable 0x10559fd60, 50 slots）、`CameraCtrlData`（0x10559ff18, 42 slots）、`CameraFovCtrl`、`AffiliatedCameraFovCtrl`、`Messiah::ICamera` の Python メソッド（GetScreenSize/GetOrigin/GetRayDirectionFromScreenPoint/GetScreenPointFromWorldPoint）、`CameraManager.CameraEasing.ZoomFov*`、`CameraManager.*Placer`、`VehicleInAirControll` の PitchTurn（車両用・無関係）。
- 文字列: `sensitivity` 系は 0 件。`Messiah.ClientPlayer.TouchMove` のシグネチャ型 `UljffttfE` は `BindTouchMove` ラムダ RTTI から。

### 9.4 knivesout-ios 既存レポート

- `bullhead/reports/12-python-bindings-messiah.md` + `py-bindings-registrations.tsv`: ICamera/ClientPlayer の Python 登録一覧（ClientPlayer は 10 件、Touch* は無い）。
- `grampus/reports/66-external-memory-esp-recon.md`: ICamera レイアウト・カメラチェーン・W2S・GetScreenPointFromWorldPoint の逆アセンブル。
- `featherstar/reports/worker-e-old-esp-and-live-api.md` + `worker-e-live-api-evidence.json`: `genv.player` = PlayerAvatar、`genv.camera` = CameraManager、`genv.assist_aim*` = None 等の実機証跡。
- `bullhead/reports/60-bformat-inner-xor.md` / `65-bformat-module-export-and-index.md`: B 形式 9,019 モジュールの復号と Cython xline スタブ（関数本体欠落）の確認。
- `bullhead/reports/41-external-input-vectors.md`: アプリ外入力・動的コード実行の棚卸し（AutoAim とは別観点）。
- `bullhead/reports/19-python-ac-scripts.md` / `23-zstd-dictionary-search.md`: 復号 Python の経緯と B 形式の制約。

### 9.5 今回使用した一時スクリプト（ローカル一時領域、リポジトリ外）

`C:\Users\szk27\AppData\Local\Temp\autoaim_research\` 配下: `pyindex_terms.py`（全 18,902 モジュール語検索）、`pyindex.json`、`q.py`、`disasm.py`、`extract.py`、`xref.py`、`search_terms.py`、`localconfig_usage.py`、`genv_attrs.py` / `run_batches.py`（CPython 3.14 手書きバイトコード走査）、`genv_attrs.json`、`index_config.json`。恒久成果物は本 `AUTOAIM_RESEARCH.md` のみ（docs-only）。

---

## 10. 付録: 用語・略語

- **ADS**: Aim Down Sights（照準/スコープを覗く状態）。本ゲームでは「开镜」「开火镜头」等。
- **hip**: 非 ADS（腰だめ/通常視点）。「不开镜」「第三人称」。
- **CSetting / LocalConfig**: プレイヤー設定オブジェクト/ローカル設定オブジェクト（Python/Cython）。
- **Cython xline スタブ**: B 形式 9,019 モジュールの復号結果。トップレベル code object と xline メタデータのみで関数本体を持たない。
- **rad/pt**: タッチドラッグ 1 upright 論理 pt あたりのカメラ回転角（rad）。
- **g_yaw / g_pitch**: 実測または計算された水平/垂直ゲイン（rad/pt）。
- **S_eff**: アクティブな感度設定（% / 100）。
- **F(fov)**: FOV によるスケール係数。
- **A(speed)**: 加速/平滑による速度依存係数。
