# AUTOAIM_RESEARCH — AutoAim 用 感度・設定値の外部読み取りと px↔回転角の動的算出/キャリブレーション調査

作成: 2027-01-02 / 追記: 2027-01-02（実機プローブ結果・深掘り調査 §11） / 担当: AutoAim 感度・入力変換調査ワーカー
対象: `shafuneko/jinsb` ブランチ `esp`（基点 `a775014`、KnivesESP v1.1.17 + TouchInject 安全化版）、荒野行動 iOS v20.0（`com.netease.ko`、build 238）
関連: [ESP.md](ESP.md) / [TOUCHINJECT.md](TOUCHINJECT.md) / [VISIBLECHECK.md](VISIBLECHECK.md) / [ESP_FIXES19.md](ESP_FIXES19.md) / [MCP.md](MCP.md)

> **範囲**: 静的分析中心。実機 MCP は触っていない。復号 Python（`dumps/pyc-final` 7,327 + `dumps/pyc-b22-clean` 2,556 = 9,883、および B 形式 `dumps/pyc-bformat-modules` 9,019 = 合計 18,902 モジュール）、`dumps/Game`（v20.0 arm64, VA = fileoff + 0x100000000）、既存レポート/実機証跡、KnivesESP JS / TouchInject の既存実装を対象にした。
> **確度表記**: `[確認済み]` = 静的解析（バイトコード/バイナリ/文字列）または既存実機証跡で裏付け。`[高確度]` = 静的根拠が強いが実機未確認。`[推定]` = 名前・文脈からの推定。`[未検証]` = 今回の範囲では確認できず、実機確認が必要。

---

## 0. 結論サマリ（先に）

| 問い | 結論 | 確度 |
|---|---|---|
| 感度設定はメモリ上に存在するか | **存在する（Python 側のユーザー設定）**。`gclient.config.LocalConfig.<key>` と `genv.player.setting.<key>` の 2 系統のアクセス経路を確認。設定キーは 32 個（`sight_sensitivity*` / `fire_sensitivity*` / `left_fire_sensitivity*` / `gyroscope_sensitivity*` / `gyroscope_shoot_sensitivity*` / `new_lookaround_sensitivity` ほか）。 | `[確認済み]`（キーとコード経路） |
| KnivesESP の外部 read-only から読めるか | `builtins['genv']` → `genv.player`（`PlayerAvatar`）は既に辿れる。**実機では PlayerAvatar の instance dict（1303 キー）に `setting` は無く**、`setting_cache`（`DataCache`）と `local_myconfig_sensitivity`（当時 `None`）のみ確認。`setting` はクラス/MRO の descriptor 候補で、MRO 走査用プローブを §11.6 に追加。`config.LocalConfig` へは `xdebugpy` ヘッダの `sys.modules` オフセット（`rt+0x60`）経由の到達プローブを §11.4/§11.6 に追加（実機未検証）。 | `[高確度]`（経路） / `[未検証]`（値の外部読み取り） |
| 感度値から px/rad を計算する理論式・定数は静的解析で判明したか | **定数は未回収**。カメラ操作は native `Messiah.ClientPlayer.TouchDown/TouchMove/TouchUp/TouchCancel` 側。関係する `gclient/util/touch_smoother.py` 等は B 形式 9,019 モジュール（関数本体が復号ファイルに無い Cython xline スタブ）で、`CalcSightSensitivity` の実装・`cconst` の数値は取れていない。 | `[確認済み]`（取得できなかった事実） |
| 実測アンカー | オーナー実測「240 pt 横スワイプで約 82°」→ **0.3417 °/pt = 5.963e-3 rad/pt**（既定感度・非 ADS 想定）。1° ≈ 2.927 pt、10° ≈ 29.3 pt。 | `[確認済み]`（実測値の換算） |
| FOV/ADS はカメラから取れるか | `ICamera +0x46C` の fov（度）と `+0x434` 行列は既存 KnivesESP が毎 tick 取得済み。ADS/スコープで fov が変化する（`CameraEasing.ZoomFov*` 等の FOV イージング実在）。fov の変化と `sight_sensitivity_*` の対応倍率そのものは未測定。 | `[確認済み]`（fov フィールド） / `[高確度]`（FOV 変化検知） / `[未検証]`（倍率関係） |
| 推奨方式 | **直接読み取り（可能なら）+ 実測キャリブレーションの併用**。直接読み取りで感度変更・ADS 切替の倍率を即時反映し、実測キャリブレーションで比例係数 k と非線形性（加速/平滑/フレーム依存）を補正する。直接読み取り不能でも、FOV/サイト状態別のオンライン自動キャリブレーションで成立する。 | 設計提案 |
| 実機ドラッグ実測の追記 | 初回実機プローブではドラッグ結果が不安定（+40pt→-2.19°、-40pt/±120pt→0°、縦ドラッグで yaw -24.38°等）。同一セッションのスクリーンショットでは失敗点に可視 HUD ボタンは無く、インベントリ/メニュー等パネル状態、TouchGuard 遮断枠/TapSpam 等オーバーレイ、ADS/FPS 状態、`iohid_local` 配送・steps/待ち時間（実測スクリプトは steps=2/待ち 0.35s だった）、`espStatus().cam` キャッシュ読取、計測手順が原因候補。既知の成功点 `(500,250)→(740,250)` 再現と生メモリ直接読み＋安全領域スイープの再測定プロトコルを §11.7–§11.9 に追加。 | `[確認済み]`（実機観測） / `[未検証]`（原因確定） |
| 今回のコード変更 | **docs-only（本レポート追加のみ）**。`espStatus()` への診断ヘルパー追加は、実行時メモリ配置が未検証のため見送り、`script_eval` でそのまま実行できるプローブスニペットを本レポートに記載（§6、更新版は §11.6）。 | — |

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
| A. `genv.player.setting` | `py.slots['player']` → `PlayerAvatar` インスタンス → 属性 `setting` → 感度キー属性を読む。**実機では instance dict に `setting` 無し（§11.1）**。MRO/クラス descriptor または PlayerAvatar の C フィールド（+0x18/+0x20）経由の取得を §11.2/§11.6 で検証する。 | `[高確度]`（オブジェクト存在） / `[未検証]`（値の取得経路） |
| B. `config.LocalConfig` | `gclient.config` モジュール dict の `LocalConfig` オブジェクト（`_LocalConfig` インスタンス）から `getattr` 相当の属性を読む。`sys.modules` への CPython 3.14 オフセット経路を §11.4 で特定。 | `[高確度]`（存在・到達経路） / `[未検証]`（実機値） |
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

> **実機結果（§11.1）**: このプローブの `instanceCollect(p, ['setting'])` は実機で 0 件だった（`setting` は PlayerAvatar の instance dict に無い）。動作確認済みの更新版プローブ（MRO/descriptor、`setting_cache`、`sys.modules`→`LocalConfig`、生カメラ読み）は **§11.6** を使用すること。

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

---

## 11. 追記（2027-01-02）: 実機プローブ結果の評価・深掘り静的調査・再測定設計

> 本章はオーナー/Breaker から共有された実機プローブ結果（iPad13,4 / iOS 27.2.1、射撃場、KnivesESP v1.1.17、TouchInject 安全版）に対する追加調査と設計更新。実機 MCP は今回も触っていない。本章のスニペットは `tools/autoaim_probes.js` に完全版を置いた（構文チェック済み、実機未実行）。

### 11.1 共有された実機結果の整理と評価

#### (1) 設定経路プローブ

| 観測 | 評価 |
|---|---|
| `genv.player` = `PlayerAvatar@0x70ae6d9f40`、typeInfo `flags=22016 (0x5600), basicsize=40, dictoffset=16, tpDict=0x167c78b80, htKeys=0` | `[確認済み]` 通常のヒープ型 Cython 拡張クラス。`tp_dictoffset=16` なので `__dict__` ポインタは `player+0x10`。managed dict / inline values ではない（`0x5600` に `0x04/0x10` ビットなし）。 |
| instance dict（`player+16 → 0x168b19680`）= **1303 キー**、`setting` なし、`instanceCollect(p,['setting'])` も 0 | `[確認済み]` `setting` はインスタンス属性ではない。`PlayerAvatar` の**クラス dict（または MRO 上の基底クラス）の descriptor**、もしくは Cython フィールド `+0x18/+0x20` 経由の動的プロパティと判断。旧レポート §6.2 の instance 属性前提は実機で否定された。 |
| 関連インスタンス属性: `local_myconfig_sensitivity=NoneType`、`setting_cache=DataCache@0x165650eb0`、`local_myconfig_pickup=str` | `[確認済み]` `setting_cache` は実在。`local_myconfig_sensitivity` は `None`。 |
| `setting_cache` (DataCache): `flags=22044 (0x561C), basicsize=16, dictoffset=-1, tpDict=0x1632d9240, htKeys=0x165a52100` | `[確認済み]` フラグ `0x561C = HAVE_GC|READY|BASETYPE|HEAPTYPE|MANAGED_DICT(0x10)|MANAGED_WEAKREF(0x08)|INLINE_VALUES(0x04)`。**通常の Python ヒープクラス**（`class DataCache:` 相当）で、属性は managed dict（`obj-0x18` のポインタ）または **inline values（`obj+16` の `PyDictValues`、キーは `ht_cached_keys`）** に格納される。`instanceCollect` で `_data/data/cache/...` が 0 だったのは、単に**推測した属性名が実在しない**ため（または managed dict 未実体化時の inline 列挙名の不一致）。読めない構造ではない。 |
| `config.LocalConfig` 未到達 | `[確認済み]` 未実装。到達経路を §11.4 で特定（`xdebugpy` ヘッダの `sys.modules` オフセット）。 |

#### (2) カメラ生フィールド

- `camPtr=0x15f686800`, `fov=39.4`, `+0x464 f32=1.0`, `+0x468 u8=1`, `+0x430=0`, `+0x431=0`, `+0x428 owner=5269539840`。`__aaSnap()` は `yawDeg=-94.7, pitchDeg=-1.32, origin=[-3739,-89,145]` を正常取得。
- `[評価]` `fov=39.4` はコンストラクタ既定値 60.0 とは異なるが、**ゲームプレイ時の通常（hip）FOV が 39.4 である可能性が高い**（第三者視点の縦 FOV として妥当。`w/h=1374/960` の横 FOV 換算で約 54°）。ADS/スコープ中はさらに低下するはずなので、hip/ADS の FOV を実測して基準化する。`fov` が一定なら「ドラッグ中に ADS に入った」証拠にはならないが、**テスト前から ADS/スコープ/FPS モードだった**可能性はある（`__aaGenvState()` と ADS 解除で確認）。
- `+0x464=1.0`, `+0x468=1` は既定値のまま。ADS 前後で変化するか確認する（変化すれば ADS/ズーム指標として使える）。

#### (3) ドラッグ実測（不安定）の数値評価

以前の成功実測（forward ベクトルから再計算）:

- before `(0.141,0.078,0.987)` → yaw `atan2(0.141,0.987)=8.13°`, pitch `asin(0.078)=4.47°`
- after `(0.999,0.003,0.032)` → yaw `atan2(0.999,0.032)=88.17°`, pitch `asin(0.003)=0.17°`
- **Δyaw ≈ +80.0° / 240 pt = 0.3335°/pt (5.82e-3 rad/pt)**、Δpitch ≈ -4.30°（横スワイプなのに pitch が 4.3° 変化＝クロス軸 5.4%）。「約 82°」なら 0.3417°/pt (5.963e-3 rad/pt)。以降の期待値計算は 0.3335〜0.3417°/pt を使う。

今回の実測（既定感度と仮定した場合の期待値は 0.3335°/pt 基準）:

| 操作 (upright pt) | 観測 Δyaw / Δpitch | 期待（100% hip, 0.3335°/pt） | 評価 |
|---|---|---|---|
| `(600,230)→(640,230)` +40 pt | -2.194° / +0.253° | 約 ±13.3° / 0° | 大きさが期待の約 16%。部分配送、UI 消費、別感度キー（ADS 等）、またはキャッシュ読みのいずれか。 |
| `(640,230)→(600,230)` -40 pt | 0.0° / — | 約 ∓13.3° | カメラ未回転。UI/オーバーレイに吸収 or move 未処理。 |
| `(600,230)→(600,260)` +30 pt 縦 | 0.0° | pitch 約 ±（縦ゲイン依存） | 同上。 |
| `(600,260)→(600,230)` -30 pt 縦 | **-24.376° / -0.232°** | yaw ≈ 0 | **物理モデルに反する大クロス軸**。UI スライダー/ジョイスティック等への誤タッチ、遅延した別ジェスチャの反映、またはカメラ状態変化。**無効サンプルとして棄却必須**。 |
| `(450,300)→(570,300)` +120 pt | 0.0° / — | 約 +40° | UI/オーバーレイ消費の強い証拠。 |
| `(570,300)→(450,300)` -120 pt | 0.0° / — | 約 -40° | 同上。 |
| `(500,350)→(500,430)` +80 pt 縦 | Δyaw -0.0° / **Δpitch -8.756°** | 縦ゲイン次第 | **有効らしい唯一の縦ドラッグ**。Δyaw クロス軸 ≈ 0。`g_pitch ≈ 0.1095°/pt (1.91e-3 rad/pt)` の候補（1 サンプルのみ）。横ゲインとの比 ≈ 0.33 で、上下感度比 1/3 程度の可能性。 |

所見: `downs/ups/moves/failures` は TouchInject の**送信**カウンタであり、ゲームが move を処理した保証ではない。START 位置によって 0° になる点と、既知の成功点 `(500,250)`・今回動いた `(500,350)` があることから、**空間依存（HUD/透明ボタン/遮断窓）**が最有力。`-24.376°` のようなクロス軸異常は「縦ドラッグが yaw を回した」のではなく、UI 操作・遅延・カメラ状態変化を疑う。

### 11.2 PlayerAvatar / `setting` / CSetting の構造深掘り（静的）

#### 確認済みの構造

- `gclient/entities/avatar.pyc`（B 形式スタブ）は `gclient.avatarmembers`、`AVATARMEMBER_BASE_COMPONENTS`、`AvatarBase`、`Avatar`、`PlayerAvatar` を定義。`gclient/avatarmembers/__init__.pyc` は `avatar_super`、`player_avatar_super`、`import_avatar_members`、`importall` を持ち、`cimp_setting` を含む多数の `PlayerAvatarMember` 実装を `PlayerAvatar` に合成する。**したがって `setting` はインスタンス dict ではなく、合成後のクラス dict / 基底クラスに追加された descriptor である可能性が高い** `[高確度]`。
- `gclient/avatarmembers/cimp_setting.pyc` は `GetClientSetting` / `OnPlayerClientSettingChanged`（`gclient.util.avatar_property_callbacks`）、`CSetting`（`gclient.util.setting_util`）、`UserSettingKey`（`gclient.cconst`）、`config`、`MConfig`、`PlayerAvatarMember` を参照。文字列 `normal_setting` / `panel_lookaround` も持つ。
- `gclient/avatarmembers/cachemembers/cimp_cache_setting.pyc` は `DataCache`（`gshare.data_cache`）、`Cache`、`PlayerAvatarMember`、RPC デコレータを参照。`setting_cache` はこの member が `PlayerAvatar` に付与する。
- `PlayerAvatar` の `tp_basicsize=40`。`PyObject_HEAD`(0x10) + `__dict__` ポインタ(0x10..0x17) の後、**`+0x18` と `+0x20` に 8 バイト×2 の C フィールド**がある（weakref または Cython の cdef フィールド）。`setting` をキャッシュした CSetting ポインタがここに入っている可能性があるため、`__aaPlayerSet()` の `extraFields` で型名を確認する。
- `CSetting` は `gclient/util/setting_util.pyc`（B 形式、Cython）で `ISetting`（`gshare.logic.isetting`）・`MConfig`・`UserSettingKey` とともに定義。**クラス本体は復号ファイルに無い**が、Cython の通常クラスならインスタンスは Python の dict/inline values を持ち得る。`CSetting` インスタンスを掴めれば `__aaObj()` で値を列挙できる可能性がある。

#### `setting` の descriptor 別の次の一手

`__aaPlayerSet()` の `mroHits` で `setting` が見つかった場合、`descriptor.type` で分岐する:

| descriptor 型 | 読み方 / 次アクション |
|---|---|
| `member_descriptor` | `PyMemberDescrObject +0x28 → PyMemberDef*`。`PyMemberDef`: `name@+0x00`, `type(int)@+0x08`, `offset@+0x10`, `flags@+0x18`, `doc@+0x20`（CPython 3.14）。`flags & 8 (Py_RELATIVE_OFFSET)` でなければ `u64(player + offset)` が値。`__aaDesc()` が `offset`/`memberType` を返す。 |
| `getset_descriptor` | `PyGetSetDescrObject +0x28 → PyGetSetDef*`（`name@0, get@8, set@0x10, doc@0x18, closure@0x20`）。`__aaDesc()` は `get`/`set`/`closure` と `getRva = get - BASE` を返す。getter が `/Game` 内（RVA < 118,864,240）なら**次回その RVA を静的逆アセンブル**し、`[x0+offset]` で返す C フィールドや singleton を特定する。read-only 外部からは呼び出せないので、値取得は getter が返す cached object のフィールドを読む形になる。 |
| `property` | `PyPropertyObject`: `prop_get@+0x10`, `prop_set@+0x18`。getter が PyFunctionObject なら `func_code`/`func_globals` を辿れるが、Cython 合成クラスの property なら getset 相当で C 関数。`__aaDesc()` は `getType`/`setType` を返す。 |
| descriptor ではない（hit なし） | `PlayerAvatar` の `__getattr__` 実装か、MRO ではない `player_avatar_super` 側の動的付与。`PlayerAvatar` クラス dict 全キーの列挙（`__aaDict` を regex なしで 1 回、結果は重いので上位のみ）や、`cimp_setting` のクラスをモジュール dict から探して `setting` 有無を確認する。 |

### 11.3 `setting_cache` (DataCache) と `local_myconfig_sensitivity` の深掘り

- `gshare/data_cache.pyc`（B 形式）: `DataCache`、`DataWorker`、`DataUploader`、`DataZip`、`SequenceTask`、`GLOBAL_CACHE`。`pickle` / `zlib` / `OrderedDict` / `deque` を import。Cython コンパイルされた通常の Python クラスで、実機の `DataCache` は flags `0x561C`・basicsize 16・dictoffset -1・`ht_cached_keys` あり＝**通常クラスと同じ managed dict + inline values レイアウト**。推測名ではなく `__aaObj(sc, null)` で**実在する全属性名**を列挙する（`tools/autoaim_probes.js` の `__aaPlayerSet()` に組込み済み）。
- `setting_cache` は `setting` の設定値そのものではなく、**設定系データのキャッシュ**（クラウド設定/アカウントデータの取得結果）と推定される。属性名・値型・中身（dict/list/str/pickle bytes）を列挙して判断する。感度値がここに入っている保証はない。
- `local_myconfig_sensitivity` は完全復号 `setting_advance_ui.py` の `SettingAdvanceCtrlOld.CheckCloudConfig`（line 553）で `genv.player.setting(cur_sensitivity_key)` と比較されるだけ。`NoticeCloudConfig`（line 545）→ `player.QueryMyConfig(cur_sensitivity_key)` → `OnPlayerQuerySensitivityConfig`（line 625）→ `UpdateLocalSensitivitySetting` のフローで、`CalLocalConfigKey` が計算した**ローカル設定比較キー**（値そのものではない）と考えられる `[高確度]`。
  - 実機で `None` だったのは、射撃場/ロビーでクラウド感度設定の照会・感度設定画面の初期化が走っていないためと推定。**ゲーム内で Settings → 灵敏度パネルを開く（物理タッチ）→ 戻る**と、`local_myconfig_sensitivity` や `setting_cache` が更新される可能性がある。次回プローブでは Settings UI を開いた前後で `__aaPlayerSet()` を比較する。
  - ただし `local_myconfig_sensitivity` は数値感度ではないので、これだけでは px/rad の計算に使えない。数値は `config.LocalConfig` / `CSetting` 側を探す。

### 11.4 `config.LocalConfig` への到達経路（CPython 3.14 オフセット）

#### 判明したオフセット

ローカルの CPython 3.14.0（`tools/python314-win/python.exe`）で ctypes を使い実測し、CPython 3.14.0 ヘッダ（`Include/internal/pycore_interp_structs.h`, `pycore_object.h`, `pycore_dict.h`, `object.h`, `descrobject.h`, `pycore_moduleobject.h`）と照合した:

- `PyInterpreterState`（Windows GIL ビルド実測）: `sysdict=+0x1dd8`, `builtins=+0x1de0`, `imports.modules=+0x1de8`。
- Game の `_PyRuntime`（`base+0x6CDB9C0`, `"xdebugpy"`, version `0x030E00F0`）先頭はデバッグ用の**オフセット表**（QWORD 配列）で、実測値は:
  - `rt+0x28 = 0x328`（`interpreters.head` のオフセット。既存 JS が使用）
  - `rt+0x60 = 0x1df0` → **`imports.modules`（sys.modules dict）** 候補
  - `rt+0x68 = 0x1de0` → **`sysdict`（sys.__dict__ dict）**
  - `rt+0x70 = 0x1de8` → **`builtins` dict**（既存 JS が使用し動作確認済み）
  - ローカル実測との差は builtins 系 3 フィールドとも +8（Game ビルド固有。`_PyEval_GetBuiltins` の `[tstate+0x10]+0x1de8` とも一致: knivesout-ios report 14）。
- したがって `sys.modules` は:
  ```
  rt = BASE + 0x6CDB9C0
  interp = u64(rt + u64(rt + 0x28))
  builtins = u64(interp + u64(rt + 0x70))      // 0x1de8
  modules  = u64(interp + u64(rt + 0x60))      // 0x1df0（builtins+8）
  sysdict  = u64(interp + u64(rt + 0x68))      // 0x1de0（builtins-8）
  ```
  自己検証: `typeName(modules)==='dict'`、`typeName(sysdict)==='dict'`、`dictFind(sysdict,'modules')` が `modules` と同一、`modules` に `'gclient.config'`（または `'gclient'` パッケージ）が存在。`__aaSysLocalConfig()` はこの検証と、テーブル値が想定外だった場合の `builtinsOff±8` フォールバックを実装している。`[高確度]`（実機未検証）。
- `PyModuleObject`: `md_dict = u64(module + 0x10)`（ローカル ctypes で確認）。
- `PyTypeObject`（CPython 3.14、ローカル実測）: `tp_basicsize=+0x20`, `tp_flags=+0xA8`, `tp_dict=+0x108`（実 dict へのポインタ）, `tp_dictoffset=+0x120`, `tp_mro=+0x158`（tuple）。`PyHeapTypeObject.ht_cached_keys = tp+0x370`（managed dict / inline values 用の共有キー。**クラス dict ではない**）。
- `PyDictObject`: `ma_used=+0x10`, `ma_version_tag=+0x18`, `ma_keys=+0x20`, `ma_values=+0x28`。`PyDictKeysObject`: `dk_log2_size@+0x08`, `dk_log2_index_bytes@+0x09`, `dk_kind@+0x0A`, `dk_version@+0x0C`, `dk_usable@+0x10`, `dk_nentries@+0x18`, `dk_indices@+0x20`; entries は `keys+0x20+(1<<log2_index_bytes)`、stride は kind 0=24 / それ以外=16。

#### `LocalConfig` の読み出し

`modules['gclient.config']` の module dict から `LocalConfig` オブジェクトを取得し、`__aaObj(lc, 'sensitivity|sight|lookaround|option|setting')` と `__aaMro(typeInfo(lc).tp, ...)` を実行する。`_LocalConfig`（`gclient/config.py` xline 25299/28952）が Python の instance dict / inline values に値を保持していれば数値が取れる。Cython の getset descriptor のみで native `MConfig` 等を読む実装なら、descriptor の getter RVA が得られるので次回 `/Game` の静的逆アセンブルで C フィールドを特定する（`__aaDesc` は `getRva` を返す）。

### 11.5 現行 Python ヒープヘルパーの問題点と修正提案

実機で `PlayerAvatar` の class dict が 0 件になった件を含め、`source/tweaks/KnivesESP/tweak.js` のヘルパーには以下の制約がある（今回はコード未変更、`tools/autoaim_probes.js` に修正版を実装）:

| 項目 | 現行実装 | 問題 / 修正案 |
|---|---|---|
| class dict の場所 | `typeInfoAt` は `tpDict=+0x108` と `htKeys=+0x370` の両方を返す | **クラス dict は常に `tp_dict`（実 dict）**。`ht_cached_keys` は managed dict/inline values の共有キーでありクラス dict ではない。`mro` は `tp+0x158` の tuple を辿る（`pyVec3` の tuple 読みと同様に注意）。 |
| `dictEntries` の上限 | `nentries <= 4096` でなければ `out.entries=[]`、さらに走査は `Math.min(nentries, 2048)` | `PlayerAvatar` の class dict は 3973 キー（worker-e 証跡。実際は 4000 上限で打ち切られた可能性）で、dummy entry を含むと `dk_nentries > 4096` になり得る。→ **`ma_used` 基準の健全性判定＋chunked 走査（128 entries=2–3KB ずつ）**。`__aaDict()` で修正。 |
| `scanDictEntries` の一括読み | entries 配列全体を 1 回の `blob` で読む（3973×16 ≒ 63.6KB） | socket carrier は 1 recv ≤ 8 bytes のため数千 recv になり遅延/失敗の原因。→ chunked 読みに変更。 |
| tuple の要素位置 | `pyVec3` は tuple を `ptr+0x18` から読む | CPython 3.14 の `PyTupleObject` は `+0x10 ob_size`, `+0x18 ob_hash`, **`+0x20 ob_item[0]`**（ヘッダで確認）。tuple は `ptr+0x20` に修正。 |
| managed dict / inline values | `obj-0x18` の dict ポインタ → なければ `(flags&0x04)` で `scanDictEntries(htKeys, obj+basicsize, ...)` | レイアウトは正しい（`MANAGED_DICT_OFFSET=-0x18`、`PyDictValues` ヘッダは `obj+basicsize`、values 配列は `+8`）。ただし `htKeys` のキー名を推測名だけで探さず、`__aaObj()` で全列挙する。 |
| `htKeys` 抽出条件 | `(flags & 0x10) && (flags & 0x200)` | 実機 DataCache/ClientEnv は `flags=0x561C` で条件を満たす。`0x10=MANAGED_DICT`, `0x04=INLINE_VALUES`, `0x200=HEAPTYPE` は CPython 3.14 `object.h` と一致。 |
| descriptor 読み | 無し | `PyMemberDef` / `PyGetSetDef` / `property` の読み取りを `__aaDesc()` に追加。 |

### 11.6 実機再プローブ用スニペット（`tools/autoaim_probes.js`）

完全版はリポジトリの **`tools/autoaim_probes.js`**（278 行、Node 構文チェック済み）に置いた。KnivesESP の永続 JSContext に次の順で読み込む（`script_eval` の code にファイル内容を渡す。1 回で長すぎる場合は A と B〜E の 2 回に分ける）:

1. **A**: `__aaDict`, `__aaInline`, `__aaObj`, `__aaMro`, `__aaDesc`（CPython 3.14 ヘルパー）
2. **B〜E**: `__aaPlayerSet`, `__aaSysLocalConfig`, `__aaRawSnap`, `__aaDelta`, `__aaGenvState`

実行コマンド例:

```text
script_eval {"name":"com.34306.knivesesp","code":"__aaPlayerSet()"}
script_eval {"name":"com.34306.knivesesp","code":"__aaSysLocalConfig()"}
script_eval {"name":"com.34306.knivesesp","code":"__aaGenvState()"}
script_eval {"name":"com.34306.knivesesp","code":"__aaRawSnap()"}
```

差分計測（before の matrix をグローバルに保持してからドラッグ後）:

```text
script_eval {"name":"com.34306.knivesesp","code":"globalThis.__aaBefore = __aaRawSnap(); 0"}
... touch_inject down/move.../up ...
script_eval {"name":"com.34306.knivesesp","code":"__aaDelta(__aaBefore.matrix, __aaRawSnap().matrix)"}
```

#### 読み方・成功条件・フォールバック

| プローブ | 見る項目 | 成功条件 / 判断 | 失敗時 |
|---|---|---|---|
| `__aaPlayerSet()` | `mroClasses`, `mroHits`（特に `k:"setting"` の `descriptor.type`/`offset`/`get`/`getRva`）, `attrs.entries`（`setting_cache` 等）, `extraFields`（`+0x18`, `+0x20` の raw/type）, `settingCacheAttrs.entries` | `setting` descriptor が `member_descriptor` なら `offset` から直接値。`getset_descriptor` は `getRva` を記録（次回静的解析）。`extraFields` に `CSetting`/`dict`/`_LocalConfig` があれば `__aaObj(ptr, ...)` を追加実行。`settingCacheAttrs` に感度キーや設定 dict があれば値取得。 | descriptor が property/native で値が Python dict に無い → 直接読み取り保留、キャリブレーション方式。 |
| `__aaSysLocalConfig()` | `modulesType`, `moduleUsed`, `localConfig`（型）, `configModuleName`/`moduleFallbackCandidates`, `localConfigAttrs.source/entries`, `localConfigMro`（descriptor 型/RVA 付き）, `localConfigValues` | `localConfigValues` に数値（例 `sight_sensitivity:100`）が入る、または `localConfigAttrs.entries` に感度キーが見つかる → 直接読み取り成功。 | `modules` が見つからない場合は `sysdict.modules` 経路の結果を確認。`gclient.config` キーが違う場合も `gclient`/`config` を含む module から `LocalConfig` を持つ dict を自動探索する。`LocalConfig` は取れても attrs が `no-python-dict` なら `localConfigMro` の descriptor 型/RVA を記録。 |
| `__aaGenvState()` | `is_fps_mode`, `fps_mode`, `gyroscope`, `player_input` | FPS モード/ADS 状態の切り分け。`is_fps_mode` が真なら FPS 用の感度挙動を疑う。 | — |
| `__aaRawSnap()` / `__aaDelta()` | 最新の `fov`, `yawDeg`, `pitchDeg`, `fwd`, `matrix`, `flag430`, `f464`, `f468`, `flag431` | ドラッグ前後で値を比較。`flag430=0`、`fov` の変化（ADS）、`|dPitch|/|dYaw|` のクロス軸比を確認。 | `camPtr` 未解決なら `espStatus().cam` を使うが、その場合はキャッシュ遅延に注意。 |

追加の確認（Settings UI を開いた状態）: ゲーム内で **Settings → 灵敏度** を物理タッチで開いて閉じた後に `__aaPlayerSet()` を再実行し、`local_myconfig_sensitivity` と `setting_cache` の変化を比較する（`QueryMyConfig`/`SaveSensitivityConfig` の副作用確認）。

### 11.7 ドラッグ実測が不安定な原因候補と切り分け

#### 原因候補（優先度順）

1. **タッチを消費するゲーム UI / メニュー / オーバーレイ状態** `[有力]`
   - 同一端末・同一起動セッションで取得されたローカルスクリーンショット（`%TEMP%\ts_closed.png`, `ts_spam.png`, `spam_after.png`：いずれも後続の TapSpam 検証時、射撃場・通常 HUD）を確認した範囲では、**失敗点 `(600,230)`, `(640,230)`, `(450..570,300)` に可視の HUD ボタンは無い**（射撃場の通常 HUD は上端中央 y≈34 に「感度設置/装備配置/射撃場設定/スキン設定」、左中央 `(146,319)` 付近に大きな左射撃ボタン、左下 `(80,737)` 付近に TapSpam/移動系、右上 x≈870–1010 にチャット/設定/ミニマップ、左端 x≤≈55 に TouchGuard の遮蔽枠）。したがって「失敗点が可視ボタンに当たった」とは断定できない。
   - ただし (a) `ts_direct.png` では**インベントリ/バックパック画面が開いている**状態が実際に記録されており、テスト時にパネル/メニューが開いていれば画面中央のドラッグは全て UI に消費される（0° の説明がつく）。(b) `TAPSPAM.md` の左射撃ボタン例 `(136,298)` と実際のスクリーンショットの左射撃ボタン `(≈146,319)` が一致するように、**カスタム配置次第で透明ボタンは任意の場所に存在し得る**（スクリーンショットは AA テスト時と同一レイアウトとは限らない）。(c) TouchGuard の遮断枠（スクリーンショットでは左端に表示）は `UIWindow`（Alert+12）でタッチを吸収し、TapSpam ボタン（Alert+15）・TouchInject テストビュー（Alert+20）も表示中はタッチを奪う。
   - 検証: AA テスト時点の画面状態（インベントリ/メニュー/ADS/タッチ UI 表示）をスクリーンショットまたは `touchguard status` / `tapspam status` / `touch_inject status` で記録する。計測中は **TouchGuard OFF（遮断枠 0・非録画）、TapSpam 非表示、TouchInject テストビュー非表示、インベントリ/メニューを閉じる**。開始点は可視 UI だけでなく状態込みでスイープする（§11.8）。
2. **TouchInject の配送・タイミング・ステップ数（`aa_drag_cal.py` の条件）** `[有力]`
   - ローカルに残っていた実測スクリプト（`%TEMP%\aa_drag_cal.py` / `aa_drag_cal2.py`）を確認すると、最初の 4 テスト（+40/-40/+30y/-30y）は **`steps=2`（20pt ずつ）、move 間 30ms、up 後 0.35 秒待ち、`espStatus().cam` のキャッシュ値を読み**、次の 3 テスト（±120x, +80y）は **`steps=4`、move 間 40ms、up 後 0.7 秒待ち**だった。`+80y`（(500,350)→(500,430)）だけが有効な pitch 変化（-8.756°）を出したのは、steps/待ち時間が増えた条件である点に注意。
   - `counts` は送信カウンタで、ゲームが `touchesMoved` を処理した保証はない。`steps=2` の大移動は加速・平滑・イベント間引きの影響を受けやすい。`down` 直後の move、MCP 往復の間隔変動、finger id 0 の再利用によるゲーム側タッチ状態のずれもあり得る。
   - 検証: `api:"iohid_sb"` と `"iohid_local"` を同一安全点で比較。各トライアル前に `touch_inject {"action":"cancel_all"}`、`down` 後 30–50ms 待ってから move、steps 8–12、up 後 1s 待ち。finger id 0 で失敗する場合は id 1/2 も試す。TouchInject レスポンスの `coords.uprightX/Y` が意図座標と一致するか確認。
3. **ゲーム状態（ADS/スコープ/FPS モード/武器/メニュー）** `[有力]`
   - `fov=39.4` は通常 FOV の可能性が高いが、テスト開始時から ADS/スコープ/FPS モードだった場合、感度キー（`sight_sensitivity_*`）・UI 配置・タッチ挙動が変わる。`genv.is_fps_mode`/`fps_mode` を確認し、ADS を解除した hip 状態で FOV を再サンプルして基準化する（ADS で FOV が下がることを確認）。
   - 検証: `__aaGenvState()`、ADS 前後の `__aaRawSnap().fov`、射撃/リロード/メニューが閉じていること、キャラクターが生きていること。
4. **カメラスナップショットの読み方・タイミング** `[中]`
   - `espStatus().cam` は ESP ループのキャッシュであり、ループ停止/低 Hz/カメラ読取失敗の tick では古い値のことがある。固定 350–700ms 待ちではカメラのイージング/慣性が収束していない・逆に遅延して回転が後から来るケースを取りこぼす。→ **`__aaRawSnap()` で生メモリを直接読み、200ms 間隔の 2 サンプルが yaw/pitch/fov とも安定（<0.05°）してから差分を取る**。up 後 0/150/300/600/1000ms の時系列も記録する。
5. **差分計算・符号・クロス軸の見落とし** `[低〜中]`
   - yaw は ±180° 折り返しがある。`forward.x/z` のみの yaw/pitch はロールやピッチ ±90° 付近で不安定。→ `__aaDelta()` で回転ベクトル 3 軸も確認し、横ドラッグで `|Δpitch|`/`|roll|` が大きい、縦ドラッグで `|Δyaw|` が大きいサンプルは**物理的に無効**として棄却する。
6. **カメラ状態変化（flag430/テレポート/カメラ切替）** `[低]`
   - `flag430==1`、カメラポインタ変更、観戦/車両/シネマ等。生スナップの `flag430` と前後で `camPtr`/origin が不変か確認。

#### 最初にやる切り分け（重要な順）

1. **既知の成功手順の再現**: かつて 240 pt → 約 80° が出た `(500,250)→(740,250)` を、同じ条件（TouchGuard/TapSpam/テストビュー OFF、hip、感度既定、`cancel_all` 後）で再実行する。steps は 8–12（20–30pt ずつ）、間隔 30–50ms、up 後 1s 待ち、`__aaRawSnap()` 差分。ここで Δyaw ≈ +80°（または少なくとも 60–90°）が出れば、**ツール自体は動作しており、今回の失敗は開始点/状態/手順依存**と確定できる。出ない場合は 2〜6 を順に潰す。
2. 既知点が動く場合: `(600,230)` / `(450..570,300)` 付近を避け、**安全点マップ**を作る（§11.8）。同様に縦は `(500,350)→(500,430)` で 80pt を 3 回再現し、`g_pitch` を検証する。
3. 既知点が動かない場合: TouchGuard/TapSpam/TouchInject テストビュー/ESP の順に OFF にして比較 → `iohid_sb` に変更 → finger id 変更 → ADS 解除/FPS モード確認 → ゲーム再起動（合成タッチ状態リセット）→ jinsb 再 Inject。それでも動かなければ `__aaRawSnap()` と `touch_inject` のレスポンスログを突き合わせる。

### 11.8 再現性の高い rad/pt 測定プロトコル（改訂版）

前提: 射撃場またはロビー（キャラクター表示）、ゲーム前面、hip（非 ADS）、既定感度 100%、TouchGuard OFF/遮断枠 0、TapSpam 非表示、TouchInject テストビュー非表示、ESP 有効（比較のため ESP OFF も 1 回）。jinsb Inject 直後に `touch_inject cancel_all`。腕時計/通知等の割り込みを避ける。

#### Step 1: ベースライン状態の記録

1. `__aaRawSnap()` を 2 回（200ms 以上空けて）実行し、`fov`, `yawDeg`, `pitchDeg`, `flag430`, `f464`, `f468`, `flag431` が安定していることを確認。
2. `__aaGenvState()` で `is_fps_mode` / `fps_mode` を確認（FPS モードなら通常サードパーソンに戻す）。
3. ADS を入れて `fov` が変化するか確認（例: hip 39.4° → ADS でより小さい値）。差があれば `fov` が ADS 検出に使える。差が無ければ別の ADS 指標（`__aaPlayerSet` で `setting` キーや mode 等）を探す。
4. `touch_inject status` の `orientation`（rotation, uprightWidth/Height）と、`game` の向きを記録。以降の座標はすべて `space:"upright"`（既定）で指定する。

#### Step 2: 既知点での再現テスト

1. 既知点 A: `(500,250)→(740,250)`、240pt、**steps=10（24pt ずつ）**、各 move 間 30–50ms、down 後 40ms で最初の move、up 後 1s 待ち。before/after は `__aaRawSnap()` 2 回ずつ。
   - 期待: 既定 100% hip なら `Δyaw ≈ +80°`（符号は設定/向きで確認）、`|Δpitch|` は yaw の 10% 未満、`roll` も小さい。`Δyaw > 30°` なら配送成功とみなす。
2. 逆方向 `(740,250)→(500,250)` も 1 回。Δyaw が符号反転して同程度なら対称性 OK。
3. 既知点 B（縦）: `(500,350)→(500,430)` 80pt、steps=4（20pt ずつ）。期待: `Δpitch` が支配的（前回 -8.76°）、`|Δyaw|` は `|Δpitch|` の 15% 未満。3 回繰り返し中央値を取る。
4. どちらかが大きく外れる場合: `__aaBefore` / after の `matrix`, `fov`, `flag430`, `f464`, `f468` と、各 `touch_inject` レスポンス（`api`, `coords`, `counts`）を保存し、§11.7 の切り分けへ。

#### Step 3: 安全領域（safe zone）スイープ

1. 候補グリッド（iPad13,4 ランドスケープ 1194×834 の例）: x ∈ {350, 450, 550, 650}, y ∈ {250, 330, 410, 490} の 16 点。各点で「60pt 横ドラッグ（3 steps×20pt, 間隔 30–50ms, up 後 1s）」を 2 回ずつ実施。
   - 画面端・左上ミニマップ/設定、左下ジョイスティック、右下射撃/照準/ジャンプ、右上ボタン群は候補から除外（カスタム配置のため絶対ではない）。
   - 各 trial で「Δyaw が 0.15–0.45°/pt の線形域に入る」「Δyaw の符号が一致」「`|Δpitch|/|Δyaw| < 0.15`」「`fov` 不変」「UI 状態不変（弾/ADS/ボタン反応なし）」「`touch_inject` の全レスポンス ok、residualRisk=false」を満たす点だけを安全点として採用。
   - 2 回の |Δyaw| の差が 20% 未満でなければその点は不安定として除外。
2. 採用点のうち画面中央寄りで移動余裕のある点（例: `(500,250)` や `(500,350)` が通ればそれ）を**キャリブレーション基準点**、別の 1 点を**制御用安全点**として記録。ドラッグの終点も画面内かつ他ボタンに被らないこと。
3. 失敗点・異常クロス軸点（例: 縦ドラッグで yaw -24°）は危険領域リストに記録し、AutoAim では使わない。

#### Step 4: API・ステップ・タイミングの再現性比較

基準安全点で以下を各 3 回:

- API: `iohid_local` vs `iohid_sb`。`ok` 率、Δyaw の中央値・ばらつき、residual を比較し、安定な API を採用。
- steps: 80pt を 1/2/4/8 moves（move 間隔 30–50ms）。`g` が steps 数で大きく変わらない分割数を採用（推奨 4–10）。
- 速度/間隔: move 間隔 16 / 33 / 50ms（MCP 呼び出し間隔で近似。実際の間隔はレスポンスの時刻/ログで記録）。間隔依存が小さければ 30–50ms を標準に。
- 垂直: `(500,350)→(500,430)` を 20/40/80pt で各 2–3 回、`g_pitch` の線形性とクロス軸を確認。
- up 後時系列: 1 回の 80pt ドラッグで up 後 0/150/300/600/1000ms に `__aaRawSnap()` を記録し、回転がいつ収束するか確認（固定待ち時間ではなく安定判定を使う）。

#### Step 5: 感度・ADS A/B（安全点確立後）

1. hip 感度（不开镜 `sight_sensitivity`）を 50% / 100% / 200%（可能な範囲で）に変更 → 各々で `__aaPlayerSet()` / `__aaSysLocalConfig()` の読み値（読める場合）と、80pt 横ドラッグ 3 回の `g_yaw` を記録。
2. ADS で reddot / 2x / 4x / 8x / 12x を切替え、各 FOV（`__aaRawSnap().fov`）と `g_yaw`、プローブの `sight_sensitivity_*` 値を記録。
3. 射撃中/左射撃中の `g_yaw` と `fire_sensitivity*` / `left_fire_sensitivity*` の関係を確認（射撃場で壁撃ち）。
4. 各 trial で記録する項目:

| 項目 | 内容 |
|---|---|
| 状態 | hip / ADS(sight) / fire / left-fire、FPS モード有無、`is_fps_mode` |
| 感度読み値 | `sight_sensitivity`, `sight_sensitivity_<sight>` 等（プローブ値。読めない場合は UI 表示値） |
| カメラ | `fov`, `flag430`, `f464`, `f468`, `flag431`, `origin` |
| 入力 | 開始/終了点、dx/dy(pt)、steps、実測間隔(ms)、api、finger id、レスポンス counts/residual |
| 結果 | before/after の `yawDeg`/`pitchDeg`、`dYawDeg`/`dPitchDeg`、`rvecDeg`（roll 含む）、`g_yaw`/`g_pitch` (rad/pt と °/pt) |

#### 判定

- 横 `g_yaw` が 0.33–0.35°/pt（既定 100% hip）付近で再現し、感度 50/200% で 0.5/2.0 倍になれば、**感度 % は線形倍率**として直接読み取り計算が成立する。
- ADS で `g_yaw` が変わらず FOV だけ変わるならサイト別キー方式（`F=1`）。`tan(fov/2)` 比に比例するなら FOV スケール方式。どちらも実測で `F(fov)` を確定する。
- 縦 `g_pitch` は別軸として実測（前回 -8.756°/80pt = 0.1095°/pt は候補値。横との比 ≈ 0.33）。線形性・符号・クロス軸を確認して採用。
- 直接読み取りが成功したら、`S_eff = 読み値/100` の予測 `g = k * S_eff * F(fov)` と実測 `g` の比をモード別（固定/増幅）に確認する。

### 11.9 キャリブレーション設計の更新（状態判定・外れ値棄却・安全領域）

§5.3 の設計に以下を追加する。

#### (1) 初期キャリブレーション（安全点確立後）

- 基準安全点で、水平 200 pt を 8 moves（25pt ずつ、30–50ms 間隔）→ up → 安定待ち（2 サンプルが yaw/pitch/fov とも <0.05° 変化、最大 1.5s）。これを正方向・負方向 2 回ずつ、垂直は 80 pt を 4 moves で 2 回ずつ。
- 各 try の `Δ` は `__aaDelta()` の回転ベクトルから `dYawLeft` / `dPitchUp` / `dRoll` を取得。水平 try は `|dRoll|` と `|dPitchUp|` が `|dYawLeft|` の 15% 未満、垂直 try は `|dYawLeft|` と `|dRoll|` が `|dPitchUp|` の 15% 未満でなければ棄却。
- 受理サンプルの中央値（左右/上下ペアの符号反転を揃えた `Δangle/Δpt`）を `g_yaw0`, `g_pitch0` とする。3 サンプル中 2 サンプル以上が一致しない場合は安全点候補を変更。

#### (2) オンライン自動キャリブレーション（AutoAim 制御中）

- **事前条件**: `py.ok`（直接読み取り時）、カメラ生スナップ有効、`flag430 != 1`、fov が 300ms 以上安定（<0.2°）、角速度 < 0.02 rad/s、`touch_inject status.downFingers=[]`・`residualDown=false`、ゲーム前面、現在の安全点が有効リストに存在。
- **テストドラッグ**: 20–40 pt（2–4 moves、20pt 以下/回）。安全点から開始し、終点も安全領域内。1 回の down 時間は 250ms 以内、必ず up。
- **受理条件（すべて満たす）**:
  1. 全 `touch_inject` レスポンス `ok:true`, `api` が想定どおり、`residualRisk:false`、up 後 `downFingers=[]`。
  2. before/after の `__aaRawSnap()` が安定（2 サンプル <0.05°）で、`flag430` 不変、`fov` 差 <0.3°、origin のテレポート無し。
  3. `|Δangle|` が下限（0.15°）以上、上限（120°）以下。
  4. クロス軸比 < 15%（水平テストで `|dPitch|,|roll| < 0.15|dYaw|`、垂直で `|dYaw|,|roll| < 0.15|dPitch|`）。
  5. 符号が既知の符号（初回は実測で確定）と一致。
  6. UI 状態不変（fov/ADS 切替なし、弾数減なし、メニュー開閉なし）。
- **更新**: 受理サンプル `g_meas = Δangle/Δpx` を中央値/MAD で外れ値除去（|x − median| > 3×MAD×1.4826 を棄却）。`g ← (1−α)g + α·g_meas`（α=0.25–0.4）。3 サンプル以上連続で不一致なら安全点を無効化し再スイープ。
- **ゲインスケジュール**: 直接読み取り無しの場合は `(sightKey or fovBucket, axis)` をキーに `{g, n, lastAt, valid}` を保持。初見バケットは初期キャリブレーション相当のテストを実施。FOV 変化 >2°（沈静後）で別バケットへ。直接読み取り時は `S_eff` 変更を検知したら `g` を `S_new/S_old` で即時スケールし、次の受理サンプルで補正。
- **制御ループのゲート**: `valid` なゲインと現在の状態（fov/モード/感度キー/安全点）が一致しない場合は AutoAim のドラッグ指令を出さない。残差が deadband 未満で停止。down 中の異常（fov 変化、flag430、origin jump、large cross-axis、timeout）で即 `up`/`cancel`。
- **予測値**: 初期 `k_yaw ≈ 5.82e-3〜5.963e-3 rad/pt`（既定 100% hip の実測アンカー）、`k_pitch` は縦実測で更新（初期候補 1.91e-3 rad/pt、1 サンプルのみ）。`S_eff` が読めれば `dragPx = Δangle / (k * S_eff/100 * F(fov))`。

#### (3) 安全・検知面

- TouchGuard 遮断枠・TapSpam ボタン・TouchInject テストビュー・システムダイアログが安全点を覆わないことを制御開始前と定期（例 1–2 秒毎）に確認する。覆われた場合はドラッグせず一時停止。
- 安全点は固定しすぎず、複数候補からローテーション/検証する。画面向き変更・UI レイアウト変更・試合/射撃場切替で再スイープ。
- ランク戦・実戦での常用は避け、検証は射撃場/ロビーで行う（§8 と同じ）。

### 11.10 次アクション（Breaker / 開発）

1. **Breaker 再プローブ（最優先）**: `tools/autoaim_probes.js` を読み込み、`__aaPlayerSet()` / `__aaSysLocalConfig()` / `__aaGenvState()` を実行して JSON を共有する。特に:
   - `mroHits` の `setting`（descriptor 型・offset・getter の RVA）と `extraFields`（`+0x18/+0x20` の型）;
   - `settingCacheAttrs.entries` の全属性名・型・値（感度関連の有無）;
   - `localConfig` の型・`localConfigAttrs.source`・`localConfigValues`・`localConfigMro`。
   これらが返れば、直接読み取り実装（`espStatus().autoAim`）か、getter RVA の静的逆アセンブルかの次手が決まる。
2. **Breaker ドラッグ再測定**: §11.7 の切り分け → §11.8 の Step 1–5。まず既知点 `(500,250)→(740,250)` 240pt/10 steps の再現を確認し、安全点スイープで `g_yaw` / `g_pitch` を取得。`touchguard status` / `tapspam status` / `touch_inject status` / `__aaRawSnap()` の生データを併記する。
3. **開発（静的）**: descriptor getter RVA が `/Game` 内なら `dumps/Game` を逆アセンブルし、`setting` が返す C フィールド（CSetting ポインタ等）のオフセットを特定。`LocalConfig` の getset も同様。値が Python dict/inline に取れれば KnivesESP の `GENV_ATTRS`/`instanceCollect` パターンで 1–2 秒毎に読み、`espStatus().autoAim` に設定値・アクティブキー・`g` を出す。
4. **フォールバック**: 直接読み取りが native 依存で外部から不可能なら、§11.9 のキャリブレーションのみで AutoAim を構成する（安全点 + 200pt 初期校正 + 20–40pt オンライン校正 + FOV/サイト別バケット）。この場合も得られた `g_yaw`/`g_pitch` と FOV マップは `espStatus()` に出力可能。

## 12. 実機結果（2027-01-02、確認済み）と v1.1.18 AutoAim への反映

§11 の仮説・プローブ設計に基づき Breaker/オーナーが実機（iPad13,4 / iOS 27.2.1 / 射撃場）で `tools/autoaim_probes.js` を実行し、
以下が**確認済み**になった。実装・設定・検証手順の詳細は [AUTOAIM.md](AUTOAIM.md) に分離した。

- **`sys.modules` → `gclient.config.LocalConfig` 直接読み成功**: `__aaSysLocalConfig()` で
  `sysModulesMatches:true`、`moduleUsed:4960`（`modulesSource:sysdict.modules`）、
  `LocalConfig = _LocalConfig`（managed-dict 96 entries）から **`sight_sensitivity = 85`**、
  **`new_lookaround_sensitivity = 100`**、`front_sight_* = 100` を取得。`sensitivity_config_info` dict も存在。
  CPython 3.14 ヘッダの実機オフセットは `headOff=0x328`、`builtinsOff=0x1de8`、`sysdictOff=0x1de0`、`modulesOff=0x1df0`
  （§11.4 の `rt+0x60/0x68/0x70` と一致し、ローカル Windows CPython 3.14 実測の +8 も一致）。
- **PlayerAvatar MRO/descriptor**: MRO 5849 entries 取得、`GetCurSensitivityKey` / `CalLocalConfigKey` /
  `CheckSettingSensitivityModified` 等の関数を確認。`setting_cache` DataCache は通常ヒープ型、`extraFields` は
  `+0x18 weakref.ProxyType`、`+0x20 raw 0x70b71cc0f0`（型不明）。`setting` は instance dict に無く MRO/descriptor 側。
- **ドラッグ再測定**（TapSpam 無効・`iohid_local`・down→move×10/50ms→up・up 後 1.0s・rawSnap）:
  `(500,250)→(740,250)` 240pt → `dYaw=-72.153°`、逆 `(740,250)→(500,250)` → `dYaw=+67.996°`。
  `fov=39.4°` 維持。**`0.3006°/pt @ sight_sensitivity=85` = `5.247e-3 rad/pt`**、100% 換算 **`k_yaw100=6.173e-3 rad/pt`**
  （前方実測ベース）。逆方向は `5.817e-3`、双方向平均は `5.995e-3 rad/pt`。`rad/pt = k · sensitivity/100` がほぼ成立。
  以前の ±40/120pt 不発は steps=2・短時間・up 待ち不足が主因候補（steps=10/50ms/1s で再現）。
  符号は `yaw = atan2(fx,fz)` 定義で右ドラッグ = yaw 減少（`signX=-1`）。旧メモの +80° 記録とは符号が逆のため、
  実機検証で左右追従を必ず確認する（§11.8 のプロトコル）。
- **縦**: 過去の 80pt → -8.756°（当時 sens85 と仮定）から `k_pitch100 ≈ 2.25e-3 rad/pt`（1 サンプル暫定）。
- **FOV/ADS**: `fov=39.4`、`+0x464=1`、`+0x468=1`、`flag430=0`。ADS 時の FOV とサイト別キーの実測マップは未取得
  （`autoAimSetFovMap` で後から設定可能。未設定時は `sight_sensitivity` フォールバック + 状態別バケット適応校正）。

### 実装への反映（KnivesESP v1.1.18 / native touch JS bridge）

- **native**: persistent script engine に `touch.down/move/up/cancel/tap/status/available` を追加（`jinsb/Script.m`）。
  TouchInject の `touchinject_phase` / `touchinject_tap_ex` / `touchinject_status` を MCP と同じ安全経路で呼び、
  bks_send は事前拒否、例外は `{ok:false,error}`、per-script finger 所有権を停止/リロード/スイッチOFF/アプリ終了で解放。
- **KnivesESP**: 画面中心円（`autoAimRadius` 30–400、既定 140、`autoAimColor`/`autoAimLockColor`）、
  中心近い優先（同距離 depth/dist/ID）、`autoAimTargetPoint` head/body、ボット/チーム/死亡/ダウン/可視チェックの各フィルタ、
  LocalConfig 感度キー選択（hip/ADS/fire/left_fire、`sensitivity_config_info` も診断出力）、
  PI 連続ドラッグ + 状態別バケット online EMA 校正、FOV/ADS/感度変更時の即時解放、失敗バックオフ、finger id 1。
- **可視チェック（追加要件）**: `aimEntityVisible(rec)` / `rec.visible` / `rec.vis` / グローバル `visibleCheckEntity` /
  `visibleCheckAvailable` のフックを実装。`visibleCheck` ON かつ oracle 利用可能時は visible=true のみ採用し、
  hidden/unknown は円内でも除外（フォールバックなし）。oracle 利用不可時は従来通り全有効対象。
  実メモリの IEntity +0x130/+0x132 等は推測せず、別調査の確定後に差し込む（テストで visible 候補のみ/不可視除外/
  全不可視で停止解放/unknown 除外/oracle なしフォールバックを検証）。
- **死亡/ダウン（追加要件）**: `health`/`max_health`/`is_dying` を `showHpBar`/`showNames` から独立して常時読み、
  HP=0 は 300ms 安定 + age 300ms で `alive=false`、HP=0 観測後は health ポーリングを 100ms に短縮、
  ESP 描画・drawn 統計・AutoAim 候補から即除外（`excludedDead` 診断）。`autoAimIncludeDowned`（既定 false）を追加し、
  `is_dying`（未検証のため意味確定待ち）を `rec.isDying/downed/downedKnown` に保持、未知は通常扱い。
  `aimEntityDead` / `aimEntityDowned` を共通ヘルパー化。

以上の実機結果により §11.1 の「要 probe」項目は解消済み。残る実機確認は AUTOAIM.md §10 のとおり
（左右符号、ADS FOV マップ、`is_dying` の意味、VisibleCheck 実体、連続 move の実機追随）。

### CI / Release（v1.1.18）

- CI run `53171403563`（mcp-overlay-build, esp, commit `929620a` / tree は `ca85256` と同一）: **success**、host tests **755 PASS**、
  `check_symbols.py` に `_script_touch_release_all` 追加で通過。
- `mcp-overlay-latest` を 1 回更新: IPA **4,478,050 bytes**、SHA256
  `14944ca381628c81e8cddbe28173193fa1a3afcf599c031b3a36701c8ab50016`（TouchInject/TouchGuard/TapSpam pass-through layer 1/2 込み）。

## 13. v1.1.19 追加調査・実装メモ（安全ドラッグ / UI停止 / ADS / 切替 / リード / 制御再設計 / 物理タッチ共存）

v1.1.18 実機でロック・追従自体は動作したが、ドラッグ開始位置が HUD に当たる、maxStep 飽和と down/up チャタリングで
通過・振動する、校正 rejects が多く受理が進まない、という問題が確認されたため、制御と安全性を作り直した。

- **カメラ回転差分の符号バグ（重要）**: w2s 行列（world→camera）から `mat3Log(A0^T A1)` を取ると、実際のカメラ
  pitch/yaw 変化（`asin(fy)` / `atan2(fx,fz)`）と**逆符号**になる。カメラが上を向くと回転ベクトル x が負、yaw 増加で
  rvec[1] が負になる（A0^T A1 が camera の世界回転の逆回転になるため）。v1.1.18 までこの値をそのまま校正の Δyaw/Δpitch と
  PD ダンピングに使っており、drag 校正の符号不一致 reject（実機 rejects 49/samples 1）と、ダンピングが逆方向に働く
  maxStep 飽和・オーバーシュートの一因だった。v1.1.19 で `autoAimCamDelta` の回転ベクトルを反転し、生カメラ差分と
  `yaw=atan2(fx,fz)` 変化を一致させた。フィクスチャのゲーム応答シミュレーション（yaw -0.3006°/pt, pitch -0.10958°/pt）で
  PD 収束（1tick 遅延・response 1.0/0.7）と recenter/校正受理を検証。
- **UI 状態フィールド探索**: `genv_attrs.json`（genv/player/setting の属性使用）と復号 Python を確認。
  - `genv` 属性: `player_input`(90), `input`(47), `continue_window_mgr`(14), `IsLoading`(15), `IsInUgcPcEditor` 等。
  - `player` 属性: `is_watching`(88), `watch_entity`(59), `backpack`(42), `watch_type`(27), `IsRoomWatcher`(18), `watching_avatarid`(12)。
  - `MainPickupCtrl` / `LookAroundCtrl`（`gclient.ui.uimain.main_pickup_ui`、`aim_ui`）は `_instance` と非表示理由
    （`UI_HIDDENREASON_AIM` 等）を持つが、UI 全体の open/close を 1 フィールドで示す属性は確認できなかった。
  - そのため v1.1.19 は **未確認オフセットを断定採用せず**、`autoAimUiOpen` / `autoAimUiOpenProvider` の即時フックと、
    genv/player/combat_player/input/player_input の数値インスタンス属性候補（`is_watching`, `is_ui_open`, `inventory_open`,
    `show_inventory`, `in_map`, `is_paused`, `is_result_open`, `is_observe` 等）のみを読む。`ui_state` は診断表示のみ。
    UI open 時は `pausedReason:"ui_open"`・円非表示・finger 解放。`uiKnown:false` の環境ではフック接続待ち（docs 明記）。
- **ADS 継続**: FOV/ADS 変化で `autoAimPauseOnAds=false`（既定）の間は finger を保持したまま 150ms settle し、
  新しい FOV/サイトバケット・感度キー（2x 等）で PI/微分/calAcc リセット後に追従継続。`true` で従来の解放→再ロック。
- **制御再設計**: PI+px 飽和から、生カメラ角速度ダンピング付き PD（Kp=0.42, Kd=0.60, Ki=0.02・積分上限 0.5°）、
  `autoAimMaxAngularStepDeg=1.5°/tick` の角度上限、px(pt) と角度 0.5° の AND デッドゾーン、オーバーシュート検出
  （符号反転で ctrlScale 0.8 倍）、zero-response boost（応答なし時のみ角度上限を最大 1.5 倍）、no-progress ガード
  （160ms 応答なしで即 up・リセット・500ms バックオフ）に変更。デッドゾーン中は down を保持し（idle 2000ms まで）、
  up/down チャタリングを削減。校正は 110ms 窓・斜め move 両軸評価・allowCrossAxis で受理を改善。
- **切替・ユーザー上書き**: `autoAimStickyPx` 既定 0（中心に近い方へ即切替）、>0 の時だけ粘る。switchReason に
  `closer_center/out_of_circle/dead/downed/invisible/lost/manual/user_override/physical_touch/initial` 等。
  生カメラ回転差分が直前指令で説明できない場合を user override として 300ms 休止・解放・再ロック。
  `autoAimCycleTarget()` / `autoAimClearTarget()` を追加（MCP script_eval から呼べる）。
- **弾道リード**: 基準は `rec.predWorld`（latency 予測込み）＋予測カメラ円判定。`leadMs=min(d/vB, autoAimLeadMaxMs, 1500ms)`、
  `venv=clamp(rec.vel,30m/s)`（velValid のみ、>45m/s teleport・停止は 0）、`leadVec=vel*leadMs/1000`（最大 50m）、
  `aimWorldLead=base+leadVec(+0.5*g*t^2)`. 武器弾速は `autoAimWeaponBulletSpeedProvider` フック（source memory/weaponId）または
  pref 800m/s。`autoAimLead=false` で無効。円判定はリード前の予測位置で行い、照準点のみリード後を使う。
- **安全ドラッグ / 物理タッチ共存**: 既定 base 0.50/0.50（旧 0.62/0.42 は移行、安全域 x .35-.65 / y .30-.70 へ clamp）、
  `autoAimMaxDragPt=80` で ±maxDrag/安全域、境界で up→base down recenter。合成 finger ID を予約 6 に変更。
  `touch.physicalActive()` / `touch.status().physicalActive` / `globalThis.autoAimPhysicalActive` があれば物理タッチ中は
  即 up・move 停止・cooldown→再ロック（無ければカメラ差分 user override がフォールバック）。no-progress ガードと併用。
- **回帰テスト**: `tools/test_knivesesp.js` / `tools/test_knivesesp_mem.js` を更新・追加（PD シミュレーション、リード式、
  sticky/switch reason、安全ドラッグ/recenter、UI pause、ADS 継続/停止、物理タッチ、user override、無進捗ガード、
  cycle/clear、既存の可視/死亡/ダウン/校正/残留0）。
### v1.1.19 CI / Release

- CI run `53178670619`（mcp-overlay-build, esp, commit `64c3b6f`）: **success**、host tests **790 PASS**。
- `mcp-overlay-latest` 更新: IPA **4,490,516 bytes**、SHA256
  `3bc869b15d143fcc62e9c477ed6a908f11f7daac55b773be6c52b2c44f3bdd62`（generated-tweaks 688,734 bytes）。
  native 変更なしの JS 更新だが push により CI が IPA を再ビルド・Release 更新。JS は esp-repo/default_source/MCP script_load でも反映可能。

## 14. v1.1.20 実機フィードバック修正（iPhone17 / IPA 198f66c9）

1. **autoAimDragY 移行漏れ**: v1.1.19 の移行条件が `X=0.62 かつ Y=0.42` のペア一致だったため、owner 環境の
   `X=0.5, Y=0.42` で Y が移行されず `dragBase=(437,168.84)` のままだった。v1.1.20 で X/Y を**個別に**移行
   （`0.62→0.50`, `0.42→0.50`）し、移行した軸を `setPref` で保存する。カスタム値（安全域内）は上書きしない。
2. **native 物理タッチ検知が完全不発**: cuttlefish の hidMonitor/enqueueHook が実機で events=0、物理指押下中も
   `physicalActive=false`。修正 IPA まで競合が続くため、カメラ差分 user override を強化。
   - `autoAimOverrideAnomaly(meas, exp, dtMs, opts)` を分離: 期待回転（`lastMovePx * effectiveGain`、yaw/pitch 個別）と
     実測 raw カメラ回転を比較し、`|meas| > |exp|*factor + 0.15*dtScale`（既定 factor 1.25）、逆方向
     `meas*exp<0 && |meas|>0.10*dtScale+0.08|exp|`、非指令軸 `|meas|>0.10*dtScale`、待機中 `|meas|>0.20*dtScale`
     を anomaly とする。同方向で小さい遅れは誤検出しない。
   - gain 不一致グレース: バケット未校正 factor 1.9（ADS 未マップ 2.8）、ADS 未マップ校正済み 1.6、校正済み＋サイトマップ済み 1.25。
     ADS の感度キー未設定による gain 差で AutoAim 自身の move を誤 override しないため。override 時は積分/微分/前回指令/
     lastMovePx/lastMoveAt/calAcc をリセットし、status に `overrideReason`（yaw_overshoot / yaw_wrong_direction /
     pitch_non_commanded / yaw_idle 等）、`overrideExpected`、`overrideMeasured`、`overrideCheck` を出す。
   - 物理指ドラッグで期待外の回転（過大・逆方向・非指令軸）が出た瞬間に finger を離して 300ms 休止 → 再ロックするため、
     「物理指でエイム中に合成ドラッグ先が指から吹っ飛ぶ」症状を native 検知なしでも抑える。
3. **ADS/スコープ時のリードが見えない件**: コード上の ADS リードは `aimWorld=predWorld+vel*tFlight` を常に使い、
   `adsSettling` 中は move のみ停止、settle 後は新バケットで継続していた。ただし FOV マップ未設定時は
   `sightSource:"ads-fov-unmapped"` / `sensitivityKey:"sight_sensitivity"`（hip）フォールバックのため ADS 実感度と gain がずれ、
   追従・校正が不安定になりリードが見えにくい。v1.1.20 で診断を追加:
   `lead.appliedInAds = ads && enabled && !autoAimPauseOnAds`、`lead.inAds/ads/adsSight/adsSightSource/bucket/adsSettling`、
   top-level `adsSightSource/adsSight`。`autoAimSetFovMap` で実測 FOV→サイトキーを設定すると
   `adsSightSource:"fov-map"`・`sight_sensitivity_2x` 等が即選択される。ADS 未マップ中の誤 override は上記グレースで抑止し、
   状態別バケットの online EMA 校正を進める。弾速は 800m/s pref フォールバック（daggertooth 調査待ち）で、
   実武器に合わせた `autoAimBulletSpeed` 調整と ADS FOV マップ設定を AUTOAIM.md §12 の実機手順に明記。
- ホストテスト追加: X/Y 個別移行（owner の X=0.5,Y=0.42 含む）・setPref 保存・カスタム X 非上書き、
  override anomaly の overshoot/逆方向/非指令軸/idle/遅れ/グレース、ADS lead 診断（appliedInAds/adsSightSource/bucket）、
  既存テストすべて維持（local **819 PASS**、native input fixes 合流後）。

### v1.1.20 CI / Release

- CI run 53182200600（mcp-overlay-build, esp, commit 5e9856e = v1.1.20 7c588ab + origin/esp 8ea46a1 input fixes）: **success**、host tests **819 PASS**。
- mcp-overlay-latest 更新（2027-01-01T18:46:11Z）: IPA **4,511,588 bytes** / SHA256 51d8d3abc7f7995184eb272fce1ab3a788e1118183230fe730fab73e53403f74、generated-tweaks 709,191 bytes。native input fixes（予約 finger 5/6/7、physicalActive/physicalStatus API、TapSpam off-screen）を同梱。
- 実機 v1.1.19 で physicalActive が完全不発でも、v1.1.20 の camera 差分 override がフォールバック。Breaker が新 IPA で AUTOAIM.md §12 の (1) drag Y 移行保存 (2) 物理指ドラッグ時の overrideReason/期待角/実測角 (3) ADS の appliedInAds/adsSightSource/bucket を確認する。

## 15. v1.1.21 方針確定（人間優先・AutoAim は止めない）

オーナー確定方針: 「エイム操作中にオートエイムを止めるべきだとは思わない。そのかわり 1tick に動かすピクセル数を制限することで、
人間の方が多くエイムを動かすことができて制御が効くイメージ。じゃないとオートエイムの標的変えられないんでね」。
これを受け、v1.1.20 までの「カメラ差分/物理タッチで pause/release」を既定で廃止した。

- **既定で停止しない**:
  - `autoAimUserOverrideMs` 既定を 300 → **0（OFF）** に変更。`autoAimDetectUserOverride` の pause/release は明示的に >0 の時のみ。
  - `autoAimPhysicalActive` による一律 pause/release・`physical_touch`/`physical_cooldown` 休止・cooldown を削除。
    物理タッチ検知は status 診断（`physicalActive`, `physicalTouchDetected`, `physicalTouchCount`, `physicalFingerIds`,
    `physicalDetect`, `physicalSource`, `physicalLastActiveAt`）専用。`touch.physicalActive()` → 無ければ
    `touch.physicalStatus()` / `touch.status().physicalActive`（100ms 間隔）→ `globalThis.autoAimPhysicalActive`。
  - 物理の射撃長押し・移動パッド・ADS 中も AutoAim は id6 合成ドラッグで追従を継続する。
- **1tick 絶対上限（人間が勝てる速度）**:
  - `autoAimMaxStepPx` 既定 24 → **8pt**（範囲 4–80 維持）。1tick の出力ベクトルは **hypot(dx,dy) ≤ maxStepPx** に
    ベクトルスケール適用（斜めでも √2 倍にならない）。
  - `autoAimMaxAngularStepDeg` 既定 1.5°/tick（0.2–5.0 調整可）。旧 zero-response boost は角度上限を 1.5 倍にしていたが、
    廃止して **boost は上限内で応答を速めるだけ**にし、最終 clamp は `maxAngularStepDeg` と `maxStepPx` を厳守。
    PI 積分・飽和・boost でも上限超過なし（`autoAimControlStep` に `clampedMag`, `moveMagPx`, `maxStepPx` を追加）。
  - 70Hz で 8px/tick ≈ 560px/s。yaw は 1.5°/tick 上限で sens85 では約 5px/tick（≈350px/s）。人間の物理ドラッグ
    （数百〜千 px/s）が上回り、狙いを変更できる。
- **毎tick再選択**: `autoAimStickyPx` 既定 0。人間が別の敵を画面中心へ持ってくれば、その tick で最寄り有効候補に切替
  （`switchReason:"closer_center"` 等）。外部カメラ回転（連続 human march）でも pause せず、8px/1.5° 以内の小さい追従を続ける。
- **安全解放は維持**: ターゲット消滅/円外/死亡/ダウン除外/可視除外/UI 表示中/エンジン停止/OFF/スクリプト停止/touch 失敗/
  無進捗（160ms 無応答→up+500ms backoff）は即 up・残留 0。no-progress は人間のカメラドラッグでは応答ありのため通常発動しない。
- **診断追加**: `overrideEnabled/userOverrideEnabled`, `physicalTouchDetected/Count/FingerIds/Detect/Source/LastActiveAt`,
  `downDiag`（down 開始位置と最初の合成 move に対する raw カメラ実測/期待回転・anomaly）, `lastCmdMagPx`。既存の
  `overrideReason/overrideExpected/overrideMeasured/overrideCheck` は任意 override (>0) 時のみ更新。
- **prefs NOTE**: 「1tickあたりの最大移動量。小さいほど人間の操作が優先され、大きいほど吸い付きが強くなる」を明記。
  `autoAimMaxStepPx` タイトルに「小さいほど人間優先」、`autoAimStickyPx`「0=毎tick最寄り再選択」、
  `autoAimUserOverrideMs`「任意: … 0=OFF 既定」。prefs 55 キー維持。
- **回帰テスト**: pure 絶対上限（40°誤差 + 積分 + zeroBoost=2 で hypot≤8px・角度≤1.5°）、既定 OFF の人間カメラドラッグ/
  連続12tick march で停止せず追従継続、外部カメラ回転で bot へ自然切替、physicalActive=true でも pause せず診断のみ、
  任意 override (>0) の診断・解放・再ロック、既存の安全解放/UI/ADS/リード/制振/校正/遷移テスト維持。local **824 PASS**。
- **残課題**: 物理+合成の HID マルチタッチ配送（cuttlefish 修正中）、native physicalDetect の実機 events=0 報告、
  武器弾速フック（daggertooth）、ADS FOV マップ実測、UI 状態確定フィールド。

### v1.1.21 CI / Release

- CI run `53184037879`（mcp-overlay-build, esp, commit `e542703` = v1.1.21 `50a58af` + origin/esp `cf4d6db`〔e967d9a 物理検知修正・BULLETSPEED 調査含む〕）: **success**、host tests **827 PASS**。
- `mcp-overlay-latest` 更新（2027-01-01T19:00:15Z）: IPA **4,527,478 bytes** / SHA256 `4b87d0e9d508ad7246338a3147b19bb01289dc344868fe3b652e10d50f5464d2`、generated-tweaks 728,031 bytes。native e967d9a（SetMatching/CreateSimpleClient + SpringBoard IOHIDServiceClientCopyEvent polling）と cf4d6db（BULLETSPEED 調査ツール/テーブル）を同梱。
- 実機確認: 新 IPA でエイム/物理操作中も AutoAim が停止せず 8px/1.5° 以内で追従、物理カメラドラッグで人間が上回って最寄り候補へ自然切替、物理検知 `physicalDetect` の servicePoll/events を確認。

## 16. v1.1.22 連続ドラッグ（1 タッチ保持・no-target grace・recenter 最小化）

オーナー要望: 「今って hz ごとにドラッグ作り直してるよね。継続的にドラッグ引き継げないの？」。v1.1.21 は down 保持＋毎 tick move が
基本だったが、`AUTO_AIM_MAX_HOLD_MS=3000` の定期 release、`AUTO_AIM_IDLE_RELEASE_MS=2000` のデッドゾーン release、
`autoAimRecenterTouch` の ±maxDragPt 超過、ターゲット消失/マニュアル操作/ADS 感度キー変更時の release で作り直しが起きていた。

- **1 タッチダウンを保持**:
  - `AUTO_AIM_MAX_HOLD_MS=0`, `AUTO_AIM_IDLE_RELEASE_MS=0` として定期 max-hold / deadzone-idle の分岐を削除。
    デッドゾーン静止中も down を保持し move だけ止める。`continuousMs`（`now - touchDownAt`）と `lastContinuousMs` を記録。
  - `updateAutoAim` の感度キー変更: 旧実装は fov 変化を伴わない key 変更（射撃/左射撃キー、LocalConfig 更新等）で
    `sensitivity-change` release していた。`autoAimPauseOnAds` 明示 ON 時のみ release し、既定では同じ touch を保持して
    150ms settle 後にキー/バケットだけ切替えるよう修正。ADS/FOV 切替も既定は同じ touch。
  - ターゲット切替（毎 tick 最寄り再選択）、`autoAimCycleTarget`、`autoAimClearTarget`、`manual_clear` 抑制中も down を保持。
    切替時は積分/微分/前回指令/calAcc のみリセットし、base/offset/downDiag は継続。
  - **no-target grace**: 新 pref `autoAimNoTargetGraceMs`（0–2000、既定 500ms、0=即解放）。候補が一時的に無くなっても
    down 中は grace の間 `pausedReason:"no_target_grace"` で down を保持し move を送らない。有効候補が戻れば同じ touch/
    base/downDiag のまま追従再開。grace 超過で `touch.up`（`lastReleaseReason:"no-target"`）。UI/エンジン停止/camera invalid/
    OFF/スクリプト停止/touch 失敗/無進捗/致命的エラーは従来通り即 up・残留 0。
  - `autoAimReleaseTouch` は `releaseCount++`、`lastContinuousMs` 更新、`noTargetSince=0` を記録。`autoAimRecenterTouch` も
    `releaseCount++`（up→down の作り直し）・`lastContinuousMs`・`recenters++`・`lastDown` 更新を行う。
- **recenter 頻度削減とシームレス化の検討**:
  - `autoAimMaxDragPt` 既定を 80→**120**（範囲 20–160 維持）。中央安全域 x 0.35–0.65（874 幅で ±131pt）をほぼ使い切る。
    縦は安全域 y 0.30–0.70（402 高で ±80.4pt）が上限のため実質 ±80pt。`autoAimSafeRectPx`/`autoAimDragBounds` はそのまま。
  - シームレス recenter として「新 finger を base で down → 旧 finger を up」の 2 本指 handoff を検討。単一 finger は up せずに
    位置を teleport できないため 2 本指が必要になるが、cuttlefish の物理+合成 HID マルチタッチ修正（本版で上流 `08d4ced` を
    合流）やゲーム側の 2 本指カメラ合成（平均/優先/無視）が実機未検証であり、危険な実装は避けた。通常 up→base down のまま
    recenter 回数を最小化し、`recenterCount`/`releaseCount`/`lastReleaseReason:"drag-limit"`/`continuousMs`/`downDiag` を status に
    出して実機で確認できるようにした。HID 2 本指が安定したら handoff を再検討する。
- **status 追加**: `continuousMs`, `lastContinuousMs`, `downCount` (=`downs`), `recenterCount` (=`recenters`), `releaseCount`,
  `touchDown`, `lastReleaseReason`, `noTargetGraceMs/Active/RemainingMs`。`downDiag` は recenter の新 down でも更新。
- **テスト**: 3.6 秒デッドゾーン/追従保持で down/up/release/recenter が増えない（1 touch・`continuousMs>=3500`）、
  ADS/FOV 切替・射撃感度キー切替（fire_sensitivity_2x↔sight_sensitivity_2x）・自然ターゲット切替で down/up 不変・
  base/downDiag.at 同一、no-target grace 500ms 内は down 保持→同じ touch 再開、超過で up→再 down・`lastReleaseReason:"no-target"`、
  recenter カウンタ/dragLimit（maxDragPt 120 で x±120・y は安全域 ±80.4 に頭打ち）、既定値/NOTE（設定 56 キー）を追加。
  local **833 PASS**（上流 `08d4ced`/`ef01237` 合流前の実行）。既存の 8px/1.5° 上限・人間優先・物理非停止・リード・UI 停止・
  可視/死亡/ダウン/残留 0 は維持。
- **上流合流**: `08d4ced`（物理+合成 HID マルチタッチ修正、assemblies/docs sync）、`ef01237`（BulletSpeed v2 helper）、
  `947080c` merge、`9841ab5`（physical senderID/service 診断）を合流済み（merge `b3956f9`）。

### v1.1.22 CI / Release

- CI run `53258407524`（mcp-overlay-build, workflow_dispatch, commit `b3956f9`）: **success**、host tests **838 PASS**。
  push イベントの run が表示されなかったため same commit を workflow_dispatch で実行（push 自体は b3956f9 まで反映済み）。
- `mcp-overlay-latest` 更新（2027-01-02T06:15:28Z）: IPA **4,538,111 bytes** / SHA256 `8475bd85b236b316a92ff51e514f4b4e1f4a72c6b20a8bd9e8b1fc269b054fdc`、
  generated-tweaks 740,687 bytes。native `08d4ced`（物理+合成 HID マルチタッチ修正）、`9841ab5`、`ef01237` を同梱。
- 実機確認: 新 IPA/JS でデッドゾーン 3 秒以上でも down が作り直されないこと（`continuousMs/downCount/upCount`）、
  ターゲット切替/ADS/射撃感度キー切替で down が増えないこと、no-target grace 500ms の保持→再開→超過解放、
  recenterCount/releaseCount/downDiag、8px/1.5° 上限と人間優先、物理+合成同時操作（HID multi-touch 修正）。

## 17. v1.1.23 解放の安全性（up/cancel の id6 限定・cancel-all 廃止）

オーナー仮説: 「up が物理タッチの方に干渉してたとかない？」。v1.1.22 の `autoAimReleaseTouch` は up 失敗時に
`touch.cancel({id:6})` → さらに失敗すると `touch.cancel({})`（全 finger cancel）を呼ぶフォールバックを持っていた。

- **cancel-all フォールバックを削除**: `touch.cancel({})` / `{all:true}` は native Script.m では
  `touchinject_cancel_all` に落ちる（`if (!all && hasFinger) touchinject_phase("cancel", ..., finger, ...) else touchinject_cancel_all`）。
  物理/他合成 finger を巻き込む危険があるため AutoAim からは呼ばない。
  - `autoAimReleaseTouch(reason)`: `touch.up(autoAim.curX, autoAim.curY, {id:6})` → 失敗時のみ
    `touch.cancel({id:6})` を 1 回。両方失敗なら `touchDown=false`・`ups/releaseCount++`・`lastError` 記録・
    `nextTouchTryAt = now + 300ms` クールダウン。finger 解放は native Script/TouchInject の所有者解放・cleanup に委ねる。
  - `autoAimTouchCall(method,args)` にガード追加: method が cancel の場合、`args[0].id === autoAim.fingerId (6)` かつ
    `all !== true` 以外は `{ok:false,error:'AutoAim cancel is restricted to its reserved finger id (cancel-all disabled)'}`
    を返し、native を呼ばない。`cancelAllCount` は常に 0。
  - recenter の up も同じ `{id:6}` + 現在座標で行い、`lastUpAt/lastUpOk` を記録（失敗時は release 経路で id6 cancel）。
- **status 追加**: `lastUpAt`, `lastCancelAt`, `lastUpOk`, `lastCancelOk`, `lastUpId:6`, `lastCancelId:6`,
  `cancelAllCount`（常に 0）、既存 `lastReleaseReason`, `failures`, `lastError`。
- **native bridge 引数監査**: Script.m の JS wrapper は `t.up=function(x,y,o){return u(x,y,o||{});};`
  `t.cancel=function(o){return c(o||{});};` で opts を保持。native `script_touch_opts` は `opts.id`（無ければ
  `finger`/`fingerId`）を読み `touchinject_phase(@"up"|@"cancel", ..., finger, ...)` に渡す。id 範囲 0..7 チェックは
  `finger < 0 || finger > 7`、AutoAim は 6 固定。host tests で Script.m の該当コードと wrapper を静的検証。
- **継続ドラッグとの関係**: v1.1.22 の 1 タッチ保持（max-hold/deadzone-idle release 廃止、ターゲット切替/ADS/
  感度キー切替/grace で down 保持）により、物理射撃/移動中に AutoAim の up が発生する頻度自体を最小化済み。
  v1.1.23 は発生時の up/cancel が id6 のみで他 finger を絶対に消さないことを保証する。
- **テスト**: UI pause による通常解放で up が id6 + 現在位置・safe rect 内・cancel なし・physicalActive 維持・
  `lastUpAt/lastUpOk` 更新、up 失敗→cancel `{id:6}` 成功（lastCancelAt/lastCancelOk、physicalActive 維持、mockdown解放）、
  up+cancel 失敗→cancel-all なし・touchDown false・lastError に touch.up/touch.cancel・300ms クールダウンで即再 down なし・
  cancelAllCount 0、全 up/cancel ログが id6 のみ、Script.m/JS ソース静的検証、NOTE 更新。local **843 PASS**。
  既存の連続ドラッグ/8px・1.5°上限/人間優先/物理非停止/リード/UI/可視/死亡/ダウン/残留 0 を維持。
- **実機手順（AUTOAIM.md §12 1c）**: 物理射撃/移動押下中に UI/OFF/grace 超過で安全解放させ、`lastUpAt`・
  `lastReleaseReason`・`cancelAllCount:0`・`lastUpId:6`、`touch.status().downFingers` から id6 のみ消え物理操作が継続、
  他 finger が消えないことを確認。

### v1.1.23 CI / Release

- CI run `53259485541`（mcp-overlay-build, push, commit `58af771` = v1.1.23 `1616009` + origin/esp `5f87350` TouchInject assembly sync）: **success**、host tests **844 PASS**。
- `mcp-overlay-latest` 更新（2027-01-02T06:24:37Z）: IPA **4,538,486 bytes** / SHA256 `67c8dba4565b6c9d1f77f030d6e540fa840b52e393a4bff0bd758fdc67e76aa1`、generated-tweaks 740,684 bytes。
- 実機確認: 物理射撃/移動中に UI/OFF/grace 超過等で安全解放しても id6 のみが up/cancel され、物理操作・他 finger が継続すること（`lastUpAt/lastCancelAt/lastReleaseReason/cancelAllCount:0/lastUpId:6`、`touch.status().downFingers`）。
