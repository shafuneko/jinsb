# AutoAim（KnivesESP v1.1.18）— 実測値・設計・設定・実機検証手順

対象: KnivesESP 1.1.18（jinsb 同梱 IPA / esp-repo）。native `touch` JS API（persistent script engine）と、
KnivesESP の画面中心円 AutoAim を追加した。射撃は自動化しない（エイムのみ）。実機 MCP は本実装では操作していない。

> 実機の前提値は 2027-01-02 に Breaker/オーナーが iPad13,4 / iOS 27.2.1 / 荒野行動・射撃場で
> `tools/autoaim_probes.js` と `touch_inject` により取得したもの。数値の根拠と未検証事項はこのファイルに明記する。

## 1. 実機で確認済みの前提（Confirmed）

- **感度の直接読み取り**: `sys.modules` → `gclient.config` モジュール dict → `LocalConfig`（`_LocalConfig`、managed-dict 96 entries）。
  `tools/autoaim_probes.js` の `__aaSysLocalConfig()` で到達成功。
  - `sight_sensitivity = 85`
  - `new_lookaround_sensitivity = 100`
  - `front_sight_* = 100`（クロスヘア系。AutoAim では未使用）
  - `sensitivity_config_info` = dict（スキーム別デフォルト値）
  - `local_myconfig_sensitivity` は数値ではなく str hash（`Config.LocalConfig` の比較キー。`CheckCloudConfig` 用で感度値ではない）
- **Game の CPython 3.14 ヘッダ**（`/Game + 0x6CDB9C0`、cookie `xdebugpy`、version `0x030E00F0`）:
  - `rt+0x28` = interp header オフセット（実機 `0x328`）
  - `rt+0x60` = `imports.modules` オフセット（実機 `0x1df0`）
  - `rt+0x68` = `sysdict` オフセット（実機 `0x1de0`）
  - `rt+0x70` = `builtins` オフセット（実機 `0x1de8`）
  - ローカル Windows CPython 3.14 実測より各 +8（本実装は実機値のヘッダを読んで動的に使用する）。
- **カメラ**: `camPtr` の `fov = 39.4°`、`+0x464` f32 = `1.0`、`+0x468` u8 = `1`、`+0x430` flag = `0`、`w=1374, h=960`（probe 時）。
  カメラ forward は `(-m[2], -m[5], -m[8])`、yaw = `atan2(fx, fz)`、pitch = `asin(fy)`。
- **ドラッグ実測**（TapSpam 無効、`iohid_local`、down → move ×10 / 50ms → up、up 後 1.0s、rawSnap 差分）:
  - `(500,250) → (740,250)` 240pt 水平 → `dYaw = -72.153°`、`dPitch = 0.0°`
  - `(740,250) → (500,250)` 240pt 逆方向 → `dYaw = +67.996°`
  - FOV は 39.4° のまま。
  - 前方実測: `0.3006°/pt = 5.247e-3 rad/pt @ sight_sensitivity=85` → 100% 換算 `k_yaw100 = 6.173e-3 rad/pt`（`0.3536°/pt`）
  - 逆方向実測: `0.2833°/pt = 4.945e-3 rad/pt @ 85` → `k_yaw100 = 5.817e-3 rad/pt`（`0.3333°/pt`）
  - 双方向平均は `70.0745°/240pt = 0.2920°/pt @85` → `k_yaw100 ≈ 5.995e-3 rad/pt`（`0.3435°/pt`）。
    前回の旧 240pt 実測（約 80–82°、感度不明）も `0.333–0.342°/pt @100%` 相当で、`k ≈ 6.0e-3〜6.17e-3` の範囲に収まる。
    方向差（約 5.8%）は加速・平滑・UP 後の収束・丸めの影響を含むため、**単一定数ではなくオンライン EMA 校正で吸収する**。
  - 縦ドラッグは過去に `(500,350)→(500,430)` 80pt → `dPitch = -8.756°`（1 サンプル、当時 sight_sensitivity=85 と仮定）。
    85% 換算 `0.10945°/pt` → 100% 換算 `0.1288°/pt = 2.25e-3 rad/pt`。**縦はサンプル 1 件の暫定値**で、実機クローズドループで更新する。
- **注意**: 以前の ±40/120pt 不発は steps=2・短時間・up 待ち不足が主因候補（steps=10/50ms/1s で再現）。グリッド全点が動く保証はないため、
  実機では既知安全点と `touch_inject status` の residualDown=0 を確認する。

## 2. 座標・符号の約束

- 画面座標: **upright logical points**（ESP の Canvas scene 座標系と同じ）。`x` 右、`y` 下。
  画面中心円の中心は `(logicalW/2, logicalH/2)`。Canvas renderer が画面 rotation を適用する。
- カメラ行列 `m`（ICamera +0x434 f32[12]）は w2s と同じ列優先表現。
  - `right_world = (m0, m3, m6)`, `up_world = (m1, m4, m7)`, `back_world = (m2, m5, m8)`, `forward = -back`。
- **実測符号（2027-01-02、`yaw = atan2(fx, fz)` 定義）**:
  - 指を右へドラッグ（`dx > 0`）→ yaw は減少（`dYaw < 0`）。したがって **`signX = -1`**。
  - 指を下へドラッグ（`dy > 0`）→ pitch は減少（`dPitch < 0`、過去実測より）。**`signY = -1`**。
  - `dYaw ≈ signX · g_yaw_mag · dx`、`dPitch ≈ signY · g_pitch_mag · dy`。
  - 旧メモの `(500,250)→(740,250)` で yaw が +80° と記録されていた値は、今回の rawSnap 再測定（-72.15°）と符号が食い違う。
    本実装は **2027-01-02 の再測定値**に合わせており、実機検証時に必ず左右方向の追従を確認する（逆なら `AUTO_AIM_SIGN_X` を反転）。
- 誤差: カメラ原点 → 予測 aimpoint ワールドベクトルから desired yaw/pitch を出し、raw camera の yaw/pitch との差を
  `errYawDeg = wrap(desiredYaw - currentYaw)`、`errPitchDeg = desiredPitch - currentPitch` とする。
  **フィードバックは raw カメラ**、ターゲット位置の投影・予測は既存 `predictionMs`（`rec.predWorld` / `w2s`）を使う。

## 3. ゲイン式

```
g_yaw_mag(rad/pt)   = k_yaw100   * (sensitivity / 100) * bucket.scaleYaw
g_pitch_mag(rad/pt) = k_pitch100 * (sensitivity / 100) * bucket.scalePitch
g_yaw   = signX * g_yaw_mag        # 符号付き（rad/pt）
g_pitch = signY * g_pitch_mag
```

- 初期値: `k_yaw100 = 6.173e-3 rad/pt`（前方実測 240pt@85% から）、`k_pitch100 = 2.25e-3 rad/pt`（暫定 1 サンプル）。
- `sensitivity` は `LocalConfig` から読んだアクティブキーの値（%）。
  - hip: `sight_sensitivity`（実機 85）
  - 自由視点: `new_lookaround_sensitivity`（100）
  - ADS: fov マップでサイトが分かれば `sight_sensitivity_<sight>`。射撃中は `fire_sensitivity_<sight>`、左射撃は `left_fire_sensitivity_<sight>`。
    `<sight>` は `reddot` / `2x` / `4x` / `8x` / `12x`。キー未取得・未マップ時は `sight_sensitivity` にフォールバックし、
    状態別バケットの `scale` とオンライン校正で補正する（`sensitivitySource` にフォールバック理由を出す）。
  - `sensitivity_config_info` のスキーム別デフォルトも `espStatus().autoAim.schemes` に出す（現在の適用値は `LocalConfig` のトップレベル属性）。
  - `sight_sensitivity_mode` / `sight_sensitivity_house_mode` は設定値として読み、バケットキーに含める（効果の意味は未検証）。
- 角度誤差 → 必要指移動量:
  ```
  errPxYaw   = (errYawDeg   * π/180) / g_yaw       # 符号付き（この分だけ指を動かしたい px）
  errPxPitch = (errPitchDeg * π/180) / g_pitch
  ```
- 初期 1° あたりの指移動量（sens85, scale=1）: yaw `3.326 pt/°`、pitch `9.126 pt/°`。

## 4. ターゲット選択（円・優先順位・フィルタ）

- **円**: AutoAim 有効時のみ描画。中心 = 画面 logical center、半径 = `autoAimRadius`（30–400pt、既定 140）。
  `autoAimShowCircle`（既定 ON）、通常色 `autoAimColor`（既定 `#00E5FF`）、ロック中色 `autoAimLockColor`（既定 `#FFD60A`）。
  `t === 'circle'` op（stroke、lw 1.25 / ロック時 1.6）。AutoAim OFF では円もタッチも完全停止。
- **候補**: 非チーム（`isSelf` / `isTeammate` を除外）の、解決済みで world を持つ生存エンティティ。
  - ボットは `autoAimIncludeBots`（既定 true）で含む/除外。
  - **死亡は常に除外**（`alive === false`、または将来の確定 death フラグ）。`aimEntityDead(rec)`。
  - **ダウン**: `autoAimIncludeDowned`（既定 **false** = 狙わない）。`isDying`（prop `is_dying`）等が true の時、
    false なら除外、true なら他条件と同じく候補に含める。判定不能（未取得）は「ダウンではない」として通常扱い。
    `aimEntityDowned(rec)`。`is_dying` の実際の意味・取得条件は要実機検証（後述）。
  - **可視/有効フィルタ**: `visibleCheck`（既定 ON）。ただし可視判定機構が利用可能な場合のみ有効。
    - `aimEntityVisible(rec)` が共通ヘルパー。対応する入力（将来の VisibleCheck 実装が設定する）:
      - `rec.visible`（true/false/0/1）、`rec.vis`（bool/0/1 または `{visible, available/known}`）、`rec.visState`（`'visible'`/`'hidden'`）
      - `rec.visibleKnown === false` / `rec.visKnown === false` は「判定不能（oracle なし）」
      - グローバルフック: `globalThis.visibleCheckEntity(rec)` が `true|false|null|{visible,available}` を返す、および
        `globalThis.visibleCheckAvailable()` / `visibleCheckAvailable` boolean / `globalThis.visibleCheck.available`。
      - **未確認のメモリアドレス/ビットは推測していない**。別調査で IEntity +0x130/+0x132 等の実体が確定したら、
        上記フック（または `rec.visible`/`rec.vis` の設定）に差し込むだけで AutoAim と将来の ESP 色分けが同じ判定を共有できる。
    - `visibleCheck` ON かつ oracle が利用可能（候補のいずれかが available、またはグローバルが available）:
      - `visible === true` の候補だけを採用。`false`（hidden）と未知（unknown）は**円内でも除外**し、不可視へのフォールバックはしない。
      - 可視候補が 0 ならターゲットなし → 即タッチ解放。
    - oracle が利用不可（全候補 available=false、グローバルも false）なら、従来通り全有効対象から選ぶ。
    - `visibleCheck` OFF なら可視データを無視。
- **円判定**: 狙う部位の投影点（予測カメラ・予測ワールド反映）と画面中心のユークリッド距離 `<= autoAimRadius`（境界を含む）。
- **狙う部位**: `autoAimTargetPoint`（`頭`/`胴体`、既定 頭）。
  - 頭: `rec.headLocal` + `rec.rot` の実頭ボーン（`boneWorld`）。未取得時は `baseW + 上方向 * 1.65m`。
  - 胴体: 頭 local があればその 62% 高さ、なければ `baseW + 上方向 * 1.05m`（胸/胴中心の近似）。
- **優先順位**: **画面中心に最も近い候補**。同距離（±0.01pt）はカメラ深度が近い方 → エンティティ距離 → ID の辞書順。
  毎 tick 再評価し、現在ターゲットが円外/死亡/ダウン除外/非可視/非表示になれば、次に中心に近い候補へ切り替え、
  いなければ解放する。
- status の candidates は円内の有効候補（dead/downed/team/bot 除外後）を `candidatesValid`、うち可視を `candidatesVisible`、
  除外を `candidatesExcludedHidden` / `candidatesExcludedUnknown` / `candidatesExcludedDead` /
  `candidatesExcludedDowned` / `candidatesExcludedTeam` / `candidatesExcludedBot`、円外を `candidatesOutside` に出す。

## 5. クローズドループ制御（連続ドラッグ）

- 開始点: `autoAimDragX` / `autoAimDragY`（画面に対する割合、既定 `0.62` / `0.42`）。upright logical 座標へ変換して
  `touch.down(x, y, {id: 6})`。既定は iPad13,4 横画面で概ね `(740, 350)` 付近の空白域（スクリーンショット確認済みの
  HUD 非配置域）だが、**実機で TouchGuard 遮断枠・TapSpam ボタン・カスタム HUD に当たらないことを確認**し、必要なら prefs で調整する。
- 指 ID は **6**（TouchInject の予約 ID: id5=TapSpam, id6=AutoAim, id7=extra, id0=通常タップ。IOHID index=7, identity=9）。物理指は低い index/identity を使うため予約 ID と分離され、物理操作と衝突しにくい。`iohid_local`/`iohid_sb` は TouchInject の auto 既定に従う（`opts.api` で指定可）。
- 毎 tick:
  1. `errPx = angleError / gain`（符号付き）。
  2. |errPx| < `autoAimDeadzonePt`（既定 6）の軸は指令 0。デッドゾーン内で down 中なら 250ms 動きがなければ up（長押し回避）。
  3. PI 制御（画素領域）: `Kp = 0.55`, `Ki = 0.06`, 積分 `dt` 比例・`±400px` クランプ、符号反転/デッドゾーンで積分リセット、
     飽和時は積分半減（アンチワインドアップ）。指令は `autoAimMaxStepPx`（既定 24pt）で clamp。
     Kp を 1 未満に抑えてカメラ feedback の 1–2 フレーム遅延でもオーバーシュートしにくくしている。
  4. down 保持のまま `touch.move(curX + dx, curY + dy, {id:6})`。位置は開始点から `±90pt`（`AUTO_AIM_MAX_TRAVEL_PT`）かつ
     画面端 8pt 内に clamp。端に達したら `up` → 次 tick で base から再 down（travel-edge rebase）。
  5. 連続保持は最大 2000ms。超えたら `up` し、次 tick で再 down（安全 rebase）。
  6. ADS/スコープ/FOV 変化（`|fov - lastFov| > 0.75°`）、`adsState` 変化、アクティブ感度キー/値の変化を検知したら
     **即 up/cancel** し、その tick は制御をスキップ、PI 積分・キャリブレーション窓をリセットして新状態のキー/バケットで再開する。
  7. ターゲットなし/円外/死亡/ダウン除外/非可視/エンジン停止/カメラ無効/autoAim OFF/スクリプト停止/エラー時は即 `up`。
     **物理タッチ検知**: 各 tick で `touch.physicalActive()`（native TouchInject の物理指検知、合成 finger 0..7 は除外）を確認し、true なら保持中の合成 finger id6 を即 `up`/`cancel`（release reason `physical-active`）し、物理指が離れるまで down/move を送らない（`autoAim.physicalActive` を status に出す）。物理操作（移動/射撃/視点/ADS）はそのまま通る。
     `up` 失敗時は同じ finger の `cancel`、それも失敗なら `cancel()`（全 finger 解放）。finger 残留 0 を保証する。
  8. `touch.down`/`move` 失敗時は failures/lastError を記録し、300ms バックオフ後に再試行。move 失敗時は即 up/cancel。
- 既存のカメラ/速度予測はターゲット位置の先取りに使うが、フィードバックは raw カメラ。射撃・タップは行わない。
- **online gain update**: 移動指令を累積（`calAcc.dx/dy`）し、生カメラ行列の変化（周到りベクトル: `dPitch = rv[0]`, `dYaw = rv[1]`）から
  `g_meas = dAngle / movedPx` を計算。`>=4pt` または 140ms 窓で確定。
  - 支配軸（|dx| >= 2|dy| なら yaw、逆なら pitch）のみ採用。クロス軸 35%+0.15°、符号不一致、0°（no-response）、
    レンジ外（yaw ratio 0.35–2.5 / pitch 0.2–5）、既存 scale と 50% 以上乖離（outlier）は棄却。
  - 受理時 `scale = scale*(1-0.35) + ratio*0.35` を状態別バケットに EMA 更新。
  - バケットキー: `hip|ads : sight : activeKey : fov(0.5°丸め) : sight_sensitivity_mode : sight_sensitivity_house_mode`。
    FOV/ADS/キー切替で別バケットになり、自動的に再キャリブレーションする。
- **ADS/site FOV マップ**: `autoAimSetFovMap([{key:'2x', fov:20, tolerance:2}, ...])` を Breaker/将来の設定から呼ぶと、
  fov からサイトキーを選択する。**現時点で ADS 時の FOV は未実測**のため既定マップは空で、
  ADS 中は `sight='ads'` + `sight_sensitivity` フォールバック + バケット適応校正になる。
- **感度キー選択**: ADS かつマップ済みなら `fire_sensitivity_<sight>`（`autoAimSetInputState({firing:true})`）または
  `left_fire_sensitivity_<sight>`（`leftFire:true`）→ `sight_sensitivity_<sight>` → `sight_sensitivity` の順。
  射撃入力の検出は今後の Touch/UI ブリッジまたは外部 hook から `autoAimSetInputState` を呼ぶ想定（現時点未接続。既定 firing/leftFire=false）。

## 6. 死亡・ダウンと ESP の速攻除外（Confirmed + 設計）

- `entityPropsUpdate` / `PROP_WANT` は **`health`, `max_health`, `is_dying` を常に読む**（`showHpBar`/`showNames` に依存しない）。
  `showNames` は name/ai_config_name/role_id/head_url のみ、`useTeamPalette` は faction のみ追加。
- HP=0 は 300ms 安定 + record age 300ms で `alive=false`（スポーン直後の一時 HP0 ガード維持）。
  一度 HP=0 を観測したら health ポーリングを 100ms に短縮し、確定次第
  **ESP 描画・drawn 統計・AutoAim 候補から即除外**（旧 1s record-age + 描画側 1s スキップ遅延を撤去）。
  `entityStats.excludedDead` と `autoAim.candidatesExcludedDead` を status に出す。
- `is_dying` は health ポーリング/静的更新の両方で読み、`rec.isDying` / `rec.downed` / `rec.downedKnown` に保持。
  `espStatus().entities[].downed/isDying/dead` で確認可能。`is_dying` の実際の意味（ダウン状態か別フラグか）は未検証。
- 将来 death 専用フラグが確定した場合は `aimEntityDead(rec)`（`rec.dead/isDead/deadConfirmed` 対応済み）に追加する。
- AutoAim の `aimEntityDead` / `aimEntityDowned` / `aimEntityVisible` は globalThis にも公開し、将来の ESP 色分け・
  VisibleCheck 実装と共有できる。
- ESP の status 統計は `excludedDead` を追加。上位の avatars/team/enemy/bot は space 内の検出数（従来通り）で、
  描画・drawnItems は死亡除外済み。

## 7. native `touch` JS API（persistent script engine）

`jinsb/Script.h` / `Script.m` に追加。既存 `mem.*` / `overlay.*` と同じ JS グローバル。実体は同梱の compiled TouchInject tweak を
呼ぶ（MCP `touch_inject` と同じ `touchinject_phase` / `touchinject_tap_ex` / `touchinject_status` 経路。bks_send は事前拒否）。

```
touch.available() -> bool
touch.down(x, y, opts?)   -> {ok, api, error, x, y, action, fingerId, counts?...}
touch.move(x, y, opts?)   -> 同上
touch.up(x, y, opts?)     -> 同上
touch.cancel(opts?)       -> opts.id 指定でその finger、無指定/all:true で cancel_all
touch.tap(x, y, durationMs?) -> TouchInject の完全タップ（down→wait→up、常に緊急解放付き）
touch.status()            -> touchinject_status() 全体（physicalActive/physicalTouchCount/physicalFingerIds/physicalFingers/physicalDetect/reservedIds/fingerMap を含む）
touch.physicalActive()    -> bool（物理指が 1 本以上ダウン中か。合成 finger は除外。1 tick 以内に反映。AutoAim が毎 tick 使用）
touch.physicalStatus()    -> {ok, tweak, physicalActive, physicalTouchCount, physicalFingerIds, physicalFingers, physicalDetect {source, hidMonitor, enqueueHook, tracker, ...}, reservedIds}
```

- 座標既定は **upright logical points**。`opts = {id: 0..7, api: 'auto'|'iohid_local'|'iohid_sb', space: 'upright'|'natural'|'normalized', all: true}`。予約 ID: **5=TapSpam, 6=AutoAim, 7=extra, 0=通常タップ**（`touch.status().reservedIds` / `fingerMap` で確認）。`touch.physicalActive()` は native TouchInject の物理タッチ検知（TOUCHINJECT.md §2.3）を呼ぶ。
- 返り値は compact 化した `{ok, api, error, x, y, action, ...}`。例外を投げず、エラーは `{ok:false, error}`。
- 呼び出しはスクリプトの queue（`rl_tweak_queue`）上。60Hz の move 呼び出しを想定した軽量 conversion。
- **残留防止**: 各 script の finger 所有権を記録し、`script_stop_on_queue`（停止/リロード）、`script_set_active(NO)`（スイッチ OFF）、
  `script_touch_release_all()`（AppDelegate の applicationWillTerminate / SIGTERM）で未解放 finger を cancel（失敗時 cancel_all）。
  TouchInject 自体の initCleanup・残留下落検知（residualDown）・常時 up/cancel も維持。
- KRW Stop 等でエンジンが止まった場合は JS 側 AutoAim が即 up/cancel（tick の KRW waiting 分岐と `engine-not-ready` 検出）。

## 8. prefs（Tweaks UI / package.json）

| key | 型 / 範囲 | 既定 | 日本語 UI |
|---|---|---|---|
| `autoAim` | switch | **false** | オートエイム（円内の有効な相手へ吸い付く・既定OFF） |
| `autoAimRadius` | slider 30–400 step 1 | 140 | オートエイム円の半径 (pt) |
| `autoAimShowCircle` | switch | true | オートエイムの円を表示 |
| `autoAimTargetPoint` | choice `頭`/`胴体` | 頭（内部 `head`） | オートエイムで狙う部位 |
| `autoAimIncludeBots` | switch | true | ボットもオートエイム対象に含める |
| `autoAimIncludeDowned` | switch | **false** | ダウン状態の相手も狙う |
| `autoAimMaxStepPx` | slider 4–80 step 1 | 24 | 1tickの最大移動量 (pt) |
| `autoAimDeadzonePt` | slider 1–30 step 1 | 6 | デッドゾーン (pt) |
| `autoAimDragX` | slider 0.02–0.98 step 0.01 | 0.62 | ドラッグ開始位置X (画面割合) |
| `autoAimDragY` | slider 0.02–0.98 step 0.01 | 0.42 | ドラッグ開始位置Y (画面割合) |
| `autoAimColor` | text | `#00E5FF` | 円の色（通常） |
| `autoAimLockColor` | text | `#FFD60A` | 円の色（ロック中） |
| `visibleCheck` | switch | true | 可視チェック（壁裏・不可視を除外） |

NOTE【エイムアシスト】を追加（NOTE 合計 10、setting 合計 45）。`espSetConfig` / prefs 変更で drag 中に AutoAim が
OFF になった場合は即解放。`espStatus().config` に全項目を出す。

## 9. `espStatus().autoAim` 診断

`enabled`, `radius`, `showCircle`, `circle {centerX, centerY, x, y, r, shown, color, lockedColor}`,
`target {id, type, kind, part, distCenter, screen, world, depth, dist, visible, alive, downed, isDying, onScreen, visSource}`,
`targetId`, `targetVisible`, `locked`, `targetAlive`, `targetDowned`,
`errorYawDeg`, `errorPitchDeg`, `errorPxYaw`, `errorPxPitch`, `inDeadzone`, `deadzonePt`, `maxStepPx`, `lastCmdPx`,
`ctl {intYawPx, intPitchPx, steps, lastAt}`,
`sensitivity`, `sensitivityKey`, `sensitivitySource`, `settings`, `settingTypes`, `schemes`（`sensitivity_config_info` のスキーム別値）,
`schemesError`, `fov`, `hipFov`, `ads`, `adsState`, `sight`, `sightSource`, `camF464`, `camF468`,
`gainYaw`, `gainPitch`, `gainYawDegPerPt`, `gainPitchDegPerPt`, `kYaw100`, `kPitch100`, `signX`, `signY`,
`bucket`, `bucketScale`, `buckets`, `calibration {state, samples, rejects, zeros, lastAcceptedAt, lastRejectAt, lastRejectReason, lastMeasuredYawDegPerPt, lastMeasuredPitchDegPerPt, gainUpdateCount, lastGainUpdateAt}`,
`touchDown`, `touchBridgeAvailable`, `touchApi`, `fingerId`, `physicalActive`, `lastReleaseReason`, `dragPointBase`, `dragPoint`,
`moves`, `downs`, `ups`, `failures`, `visibleCheckEnabled`, `visibleCheckActive`, `visibleSystemAvailable`,
`includeBots`, `includeDowned`, `candidatesValid`, `candidatesVisible`, `candidatesExcludedHidden`, `candidatesExcludedUnknown`,
`candidatesExcludedDead`, `candidatesExcludedDowned`, `candidatesExcludedTeam`, `candidatesExcludedBot`, `candidatesOutside`, `candidatesEntities`,
`readOk`, `readAgeMs`, `readCount`, `localConfig`, `modules`, `resolveError`, `lastError`。

補助グローバル（`script_eval` / テスト用）: `autoAimStatus()`, `autoAimPickTarget()`, `autoAimPlanDrag()`, `autoAimControlPlan()`,
`autoAimCalSample()`, `autoAimResetCalibration()`, `autoAimResetPI()`, `autoAimSetFovMap()`, `autoAimSetInputState()`,
`aimEntityVisible()`, `aimEntityDead()`, `aimEntityDowned()`, `touch.*`。

## 10. 実機検証手順（Breaker / オーナー）

前提: 新 IPA（v1.1.18、touch bridge + TapSpam passThrough + TouchGuard/TouchInject 込み）を Inject、jinsb を前面にしない
（ゲーム前面・射撃場）。AutoAim は既定 OFF。MCP は実機担当者のみ操作。

1. `script_load` で KnivesESP 1.1.18 をロード（または Sources 更新）。`espStatus().config.autoAim === false`、円 op なしを確認。
2. `espStatus().autoAim` を確認: `readOk:true`, `settings.sight_sensitivity:85`, `localConfig` 非空, `touchBridgeAvailable:true`
   （script engine 側に `touch` が生えていること）。`touch.status().ok` と `residualDown:0` も確認。
3. `espSetConfig({autoAim:true, autoAimRadius:140, visibleCheck:false})`（まず可視フィルタ OFF）:
   - 画面中心に半径 140pt の円（通常 `#00E5FF`）が出る。
   - `espStatus().autoAim.circle.r === 140`、`radius` 変更（例 200/60）で円と判定が追従する。
4. 射撃場のボット/敵を円内に入れる:
   - `target.id` が入り、円が `#FFD60A` に変化。`touchDown:true`, `moves` 増加、`touch.status().downFingerCount===1`（finger id 6）。
   - カメラがターゲットへ回転し、`errorYawDeg/errorPitchDeg` が減少。**左右が逆なら即 OFF にして報告**（signX 反転要）。
   - 中央に近い方の候補が選ばれること（2 体を円内に置き、近い方を確認。遠い方を隠す/外すと切替）。
   - failure 時は `lastError` と `touch_inject status` の residualDown/initCleanup を確認。
5. 円外/ターゲット消失/死亡/ダウン:
   - ターゲットを円外へ → `target:null`, `touchDown:false`, `lastReleaseReason` 記録、`touch.status().downFingerCount===0`。
   - `autoAim` OFF → 円消滅・即 up/cancel・残留 0。スクリプト停止/リロード → native cleanup で残留 0。
   - ダウン: `is_dying` が読める状況で `includeDowned:false` では対象外、`true` では対象（`targetDowned:true`）。
     実際のダウン状態で `is_dying` が 1 になるか、`espStatus().entities[].isDying/downed` で確認（要検証）。
   - 死亡: HP=0 後に `alive:false`, `dead:true` となり、AutoAim 対象外・ESP 描画から消える（`showHpBar:false, showNames:false` でも）。
6. 可視チェック:
   - VisibleCheck 実装前は `visibleSystemAvailable:false`, `visibleCheckActive:false` で従来通り。
   - 実装後（`rec.visible`/`rec.vis` または `visibleCheckEntity` フックが有効）: `visibleCheckActive:true` になり、
     壁裏 hidden/unknown は円内でも `target:null`、可視候補だけが選ばれる。`candidatesExcludedHidden/Unknown` を確認。
7. ADS/FOV:
   - ADS に入ると fov 変化で即 touch up（`lastReleaseReason`）。`autoAimSetFovMap` 未設定時は `sight:'ads'` フォールバックと
     バケット校正になる。ADS 時の FOV を測り、`autoAimSetFovMap([{key:'2x',fov:...}])` を設定後に
     `sensitivityKey:'sight_sensitivity_2x'` 等へ切り替わることを確認（`sensitivity_config_info` の値も status で確認可能）。
8. ドラッグ開始点: 既定 (0.62,0.42) が HUD/TouchGuard/TapSpam に当たらないことを確認。当たる場合は `autoAimDragX/Y` を変更。
9. 物理同時操作: AutoAim ON（finger id 6）でカメラが動いている間、物理指で移動パッド/射撃/視点/ADS を操作する。`touch.physicalStatus()` で `physicalActive:true`、AutoAim が `lastReleaseReason:'physical-active'` で即 release し、物理操作が通ること。物理指を離すと AutoAim が再開すること。物理指を画面に置いた状態で AutoAim が暴走しないこと（`touch.physicalActive()` / `physicalDetect.hidMonitor/enqueueHook` の events を status で確認）。
10. 終了時: AutoAim OFF、`touch_inject status` の `downFingerCount:0` / `residualDown:false` / `initCleanup.ok:true` を確認。

## 11. ホストテスト

- `node tools/test_knivesesp.js`（本体 + `test_knivesesp_mem.js` + TouchGuard/TouchInject/TapSpam）: 全 PASS。
- AutoAim テスト: 円内判定・半径境界・中心近い優先・同距離 depth タイブレーク・チーム除外・ボット include/exclude・
  visible ON/OFF/oracle なし/global hook/全 hidden で no target・死亡除外・ダウン includeDowned false/true/未知・
  ゲイン式/符号/デッドゾーン/clamp/PI/キャリブレーション受理・棄却・LocalConfig 読み（fixture の `gclient.config` → `LocalConfig`）・
  スキーム `sensitivity_config_info`・ADS/FOV 切替キー（2x/fire/left_fire）と即 up・連続 drag 状態（down 保持/move/up）・
  move 失敗時解放/バックオフ/復帰・死亡時 ESP 描画除外と AutoAim 解放・OFF 時解放・円描画 op。
- native touch bridge: Script.m の touch.* バインド、TouchInject phase/tap_ex/status 経路、bks 拒否、例外時 `{ok:false}`、
  per-script 所有権と stop/off/release_all の配線をテスト。

## 12. 未検証・留意点

- **符号**: 実測再測定（yaw 減少）に合わせた。旧記録と逆のため実機で左右追従を必ず確認（逆なら `AUTO_AIM_SIGN_X` 反転）。
- **縦ゲイン**: `k_pitch100 = 2.25e-3 rad/pt` は 1 サンプル暫定。PI と online EMA 校正で収束させる。
- **ADS 時の FOV/サイトマップ**: 未実測。`autoAimSetFovMap` で設定するまで ADS は `sight_sensitivity` フォールバック + 適応校正。
- **left_fire/fire キーの実機適用**: 値は LocalConfig から読めることを fixture で検証。`autoAimSetInputState` を実機の射撃状態へ接続する仕組みは未実装（将来 hook）。
- **VisibleCheck の実体**: IEntity +0x130/+0x132 等のメモリ判定は未確認。本実装はフックとテストのみで、推測オフセットは使っていない。
- **`is_dying` の意味**: ダウンなのか別状態なのか未検証。現状は true を「ダウン」として pref で制御（未知は通常扱い）。
- **TouchInject の 60Hz move**: 合成 finger id 6 の連続 move はメモリ fixture/モックで検証済みだが、実機での追随遅延・加速カーブは
  オンライン校正と PI で吸収する前提。`iohid_local` 連続 move の実機ログ（`touch_inject status` の counts）を確認する。
- **`sight_sensitivity_mode` / `house_mode`**: 読み取りとバケット分離のみ。効果（固定/増幅）の数値モデルは未実装。
- **ESP の上位統計**: `avatars/team/enemy/bot` は space 内検出数。死亡除外は描画・`drawnItems`・`excludedDead`・AutoAim 候補に適用。

## 13. 変更ファイルと CI / Release

- 変更: `jinsb/Script.m`（touch bridge + cleanup）、`jinsb/Script.h`（touch API 宣言）、`jinsb/AppDelegate.m`（終了時 release_all）、
  `source/tweaks/KnivesESP/tweak.js`（AutoAim / 状態読み / 診断）、`source/tweaks/KnivesESP/package.json`（1.1.18 + prefs）、
  `jinsb/default_source.json` / `esp-repo`（1.1.18 再生成）、`tools/test_knivesesp.js` / `tools/test_knivesesp_mem.js`、`AUTOAIM.md`、
  `AUTOAIM_RESEARCH.md`、`.github/workflows/mcp-overlay.yml`（release note / check_symbols）。
- **CI**: GitHub Actions run `53171403563`（mcp-overlay-build, branch esp, commit `929620a` / tree は本変更を含む `ca85256` と同一）が **success**。
  Host tests **755 PASS**（`ALL KNIVESESP HOST TESTS PASSED`）、`check_symbols.py` に `_script_touch_release_all` を追加して通過、
  生成 tweak assembly・IPA roundtrip 検査も通過。
- **Release**: `mcp-overlay-latest` を 1 回更新（2027-01-01T17:14:30Z、AutoAim v1.1.18 + touch JS bridge + TouchInject/TouchGuard +
  TapSpam pass-through layer 1/2 を同梱した 1 IPA）。
  - `jinsb-mcp-overlay-unsigned.ipa`: **4,478,050 bytes**
  - SHA256: `14944ca381628c81e8cddbe28173193fa1a3afcf599c031b3a36701c8ab50016`
  - artifacts: `jinsb-mcp-overlay-unsigned.ipa`, `jinsb-mcp-overlay-unsigned.ipa.sha256`, `generated-tweaks.tar.gz` (688,731 bytes)
