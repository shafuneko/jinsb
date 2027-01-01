# AutoAim（KnivesESP v1.1.20）— 実測値・設計・設定・実機検証手順

対象: KnivesESP 1.1.20（JS 更新、esp-repo / default_source / MCP script_load で反映可能。native 変更なし）。
native `touch` JS API は v1.1.18 IPA から利用可能。本版は AutoAim の使い勝手・安定性・偏差補正を追加した。
射撃は自動化しない（エイムのみ）。実機 MCP は本実装では操作していない。

> 実測値は 2027-01-02 に Breaker/オーナーが iPad13,4 / iOS 27.2.1 / 荒野行動・射撃場で取得したもの。
> v1.1.18 実機で「ロック・追従は動くが、小さな誤差で maxStep 飽和・down/up チャタリング・校正 rejects 多発・
> ドラッグ位置が移動パッド/終了ボタンに当たる」ことが確認されたため、v1.1.19 で制御系・安全ドラッグ・UI/ADS/
> 切替/弾道リード/物理タッチ共存を作り直した。
> v1.1.19 実機（iPhone17 / IPA 198f66c9）の追加報告を受け、v1.1.20 で (1) drag Y 移行漏れ修正（X/Y 個別移行＋保存）、
> (2) native 物理タッチ検知が不発の間のカメラ差分 user override 強化（期待回転との比較・overrideReason/期待角/実測角）、
> (3) ADS 時のリード診断（`lead.appliedInAds` / `adsSightSource` / `bucket`）と gain 不一致時の誤 override 抑止を追加。

## 1. 実機で確認済みの前提

- **感度の直接読み取り**: `sys.modules` → `gclient.config` → `LocalConfig`（`_LocalConfig`、managed-dict 96 entries）。
  `sight_sensitivity = 85`、`new_lookaround_sensitivity = 100`、`front_sight_* = 100`、`sensitivity_config_info` dict。
- **Game CPython 3.14 ヘッダ**: `rt+0x28` interp header（実機 `0x328`）、`rt+0x60` modules（`0x1df0`）、
  `rt+0x68` sysdict（`0x1de0`）、`rt+0x70` builtins（`0x1de8`）。ローカル Windows CPython 3.14 実測より各 +8。
- **カメラ**: `fov = 39.4°`、`+0x464=1`、`+0x468=1`、`flag430=0`。forward `(-m2,-m5,-m8)`、yaw `atan2(fx,fz)`、pitch `asin(fy)`。
- **ドラッグ実測**（`iohid_local`、down → move ×10 / 50ms → up、up 後 1.0s、rawSnap）:
  - `(500,250)→(740,250)` 240pt → `dYaw=-72.153°`（`0.3006°/pt = 5.247e-3 rad/pt @ sens85`）
  - 逆方向 → `dYaw=+67.996°`（`0.2833°/pt @ 85`）
  - 100% 換算 `k_yaw100 = 6.173e-3 rad/pt`（前方ベース。逆方向 5.817e-3、双方向平均 5.995e-3）。方向差は online EMA 校正で吸収。
  - 縦は過去 80pt → `-8.756°`（1 サンプル）から `k_pitch100 ≈ 2.25e-3 rad/pt`（暫定、実測で更新）。
  - **符号**: `signX=-1`（右ドラッグで yaw 減少）、`signY=-1`（下ドラッグで pitch 減少）。旧メモの +80° 記録とは逆のため要実機確認。
    v1.1.18 実機では `gainYawDegPerPt ≈ -0.327`、`gainPitchDegPerPt ≈ -0.071` で動作した。
- **カメラ回転差分の符号バグを修正（v1.1.19）**: w2s 行列（world→camera）から `A0^T A1` の回転ベクトルを取ると
  実際のカメラ pitch/yaw 変化と**逆符号**になる（カメラが上を向くと回転ベクトル x が負）。v1.1.18 の校正 rejects 多発と
  PD ダンピングの逆作用はこれが原因。v1.1.19 で `autoAimCamDelta` の符号を反転し、生カメラの pitch/yaw 変化と一致させた。
  フィードバックは常に **raw カメラ行列**（予測カメラはターゲット方向・円判定にのみ使用）。

## 2. 安全ドラッグ（中央 base + 移動制限 + recenter）

- **既定開始位置**: `autoAimDragX=0.50`、`autoAimDragY=0.50`（画面中心）。旧既定は **X/Y 個別に**移行する
  （`X=0.62→0.50`、`Y=0.42→0.50`。ペア一致を要求しないため、`X=0.50,Y=0.42` の環境でも Y が 0.50 になる）。
  移行した軸は `setPref` で新既定 0.50 を保存する（保存できない環境では loadConfig の移行/クランプが毎回効く）。
  それ以外の値も **中央安全域** `x∈[0.35,0.65]`、`y∈[0.30,0.70]` へクランプする。
  手動で安全域内の値に変更可能（slider も 0.35–0.65 / 0.30–0.70）。
- **移動制限**: `autoAimMaxDragPt`（20–160pt、既定 80）。指の位置は開始点から ±`autoAimMaxDragPt`（矩形）かつ
  中央安全域内のみ。デバッグ用 `autoAimDragBase/DragPos/Offset`、`safeRect`、`dragLimit` を status に出す。
- **recenter**: 次の move が ±maxDragPt/安全域を出る場合は、その tick で `touch.up`（通常 up）→ 中央 base で
  `touch.down` し、オフセットを 0 に戻す（`recenters` に加算、`lastReleaseReason="drag-limit"`）。recenter 後も追従継続。
  base 上で 1 指令が maxDragPt を超える場合（maxStep > maxDrag）は no-op recenter ループを避けるため clamp して move する。
  up 失敗時は cancel 経路で残留下落を防ぎ、300ms バックオフ後に再試行する。
- 開始点/指位置は移動パッド・終了ボタン・射撃/チャット・画面端/ホームバー・TouchGuard 遮断枠・TapSpam ボタンに届かない。

## 3. ゲーム UI 表示中の停止（autoAimPauseOnUi、既定 ON）

- **調査結果（正直な記載）**: 復号 Python / 既存レポート / 実機データを探索したが、インベントリ・マップ・設定・ポーズ・
  リザルトを横断して確実に読める**単一の UI-open フィールドは未確定**だった。
  - 確認できた候補: `genv.player.is_watching` / `watch_type` / `watching_avatarid` 等（観戦・watch 系 UI で使用）、
    `genv.player_input` / `genv.input` / `genv.continue_window_mgr` / `genv.IsLoading`（メソッドの可能性）、
    `genv.player.backpack`（倉庫/データ系）。`genv_attrs` の解析では UI スタックを直接示す属性は見つからなかった。
  - `gclient.ui.uimain.main_pickup_ui.MainPickupCtrl` / `combat_backpack_ui` 等の UI クラスは存在するが、`_instance` が
    「開いている」を意味する保証や可視判定の単一属性は未確認のため、**確度の低いフィールド/オフセットは採用していない**。
- **実装**: `autoAimUiProbe(now)` が毎 tick（メモリ探索は 300ms 間隔）で以下を確認する。
  1. **グローバルフック（即時・最優先）**: `globalThis.autoAimUiOpen = true|false`、または
     `globalThis.autoAimUiOpenProvider()` が `bool` / `{open, known?, source?}` を返す。
     別調査/VisibleCheck 実装が UI 状態を確定したらここへ接続すれば即時反映される。
  2. **メモリ候補**: `genv` / `player` / `combat_player` / `genv.input` / `genv.player_input` の instance dict から
     `is_watching, is_ui_open, ui_open, inventory_open, is_inventory_open, show_inventory, is_show_ui, show_ui, in_map, is_map_open,
     map_open, is_paused, in_pause, is_result_open, show_result, is_observe, is_observing` の数値属性のみを読み、
     0 以外なら UI open（`is_watching` は観戦中として pause）。メソッド/非数値は無視。`ui_state` は診断 (`uiFields`) に出すだけで
     自動採用しない。フィールドが存在しない場合は `uiKnown:false`（oracle なし）。
  - `autoAimPauseOnUi=true` かつ `uiOpen=true`: 即 `touch.up`（`pausedReason:"ui_open"`）、ターゲットクリア、**円非表示**、
    制御リセット。UI が閉じたら円を復帰し、最寄り有効ターゲットを再ロックする。
  - `autoAimPauseOnUi=false`: `uiOpen` は status に出すが停止しない。
  - カメラ/入力からの信頼できる UI フォールバックはないため、未確定環境では「関数フック + 上記候補属性」で運用する。

## 4. ADS / スコープ追従（autoAimPauseOnAds、既定 OFF = 継続）

- FOV 変化（`|fov-lastFov| > 0.75°`）または ADS state 変化を検知したら:
  - **既定 (`autoAimPauseOnAds=false`)**: finger を解放せず保持したまま **150ms の安定待ち**（`adsSettling=true`,
    `pausedReason:"ads_settling"`）を行い、その間は move を送らない。待機後、新しい FOV/サイト用のバケット・感度キー
    （`sight_sensitivity_2x` 等、`autoAimSetFovMap` で fov→sight を設定可能。未設定は `sight_sensitivity` フォールバック）で
    PI/積分・微分・calAcc をリセットして追従を継続する。円・ターゲットは表示継続。
  - **`autoAimPauseOnAds=true`**: 従来通り FOV/ADS 切替時に即 `touch.up` し、安定待ち後に再ロックする。
  - カメラ無効/flag430/UI pause/ターゲット消失/物理タッチ時のみ解放する。
- 感度キー選択: 射撃中 (`autoAimSetInputState({firing:true})`) は `fire_sensitivity_<sight>`、左射撃は
  `left_fire_sensitivity_<sight>`、通常 ADS は `sight_sensitivity_<sight>`。サイトは `reddot/2x/4x/8x/12x`。
  射撃状態の自動検出フックは未接続（既定 firing=false）。
- **ADS 中の gain/サイトキー**: FOV マップ未設定時は `sightSource:"ads-fov-unmapped"`、`sensitivityKey` は
  `sight_sensitivity`（hip）フォールバックになる。ADS 実感度との差は状態別バケット
  （`ads:ads:sight_sensitivity:f...`）の online EMA 校正で補正し、校正受理までは user override のオーバーシュート許容を
  広げて誤休止を防ぐ。`autoAimSetFovMap([{key:'2x',fov:20,tolerance:2}, ...])` を設定すると `sightSource:"fov-map"`・
  `sensitivityKey:"sight_sensitivity_2x"` 等が即選択される（実機で ADS FOV を測って設定。§12 step 7）。
- **ADS リード**: ADS 中も `lead` は毎 tick 計算され、`lead.aimWorld` が照準点・誤差計算に使われる
  （`lead.appliedInAds = ads && enabled && !autoAimPauseOnAds`、`lead.adsSight/adsSightSource/bucket` を status に表示）。
  `autoAimPauseOnAds=true` の間は停止するため `appliedInAds:false`。弾速は 800m/s pref フォールバック
  （daggertooth 調査中の武器弾速フックが入るまでは pref を実武器に合わせて調整する）。

## 5. 弾道偏差リード（移動先読み）

- **基準は ESP の遅延予測込みワールド**: キャンディデート生成は `rec.predWorld`（predictionMs による latency 予測）を
  base にし、画面投影・円判定は予測カメラ `w2s`（prediction 有効時）を使う。`espStatus().autoAim` に
  `usesPredictedWorld`、`baseWorldSource`（`predWorld`/`world`）を出す。latency 分は base に含まれるので**二重加算しない**。
- **リード計算**（`autoAimComputeLead`、1tick ごと）:
  - 距離 `d = |baseAimWorld - cameraOrigin|`（3D）。弾速 `vBullet` は `autoAimWeaponBulletSpeed()` から取得
    （`autoAimWeaponBulletSpeedProvider` フックが `speed`/`weapon`/`weaponId` を返せば `source:"memory"`、無ければ
    pref `autoAimBulletSpeed` 既定 800m/s にフォールバック）。**武器弾速のメモリアドレスは未調査/未接続**のため
    確度のないオフセットは使っていない。フックは後から差し込める。
  - `flightMs = d/vBullet*1000`。`leadMs = min(flightMs, autoAimLeadMaxMs, 1500)`（上限 `autoAimLeadMaxMs` 既定 1200ms、
    ハード上限 1500ms）。`autoAimLead=false` ならリード/重力補正なし。
  - ターゲット速度は既存 ESP の `rec.vel`（EMA、`velValid` のみ使用、`PRED_MAX_ENTITY_SPEED=30m/s` で clamp）。
    停止目標（速度<0.05m/s）・`velValid=false`・異常速度（>45m/s テレポート）はリード 0。
  - `leadVec = clamp(vel, 30m/s) * leadMs/1000`、`leadM = |leadVec|` は最大 50m で clamp。
  - `aimWorldLead = baseAimWorld + leadVec`（+ 任意で重力補正 `+0.5*g*t^2`、`autoAimGravity` 既定 0=OFF）。
  - **円内判定は latency 込みの予測ターゲット位置**（リード前）で行い、照準点・エラー計算は `aimWorldLead` を使う。
    リードで円外になっても、予測位置が円内なら候補としてリードを乗せて吸い付く。
- 実測ゲインと符号に基づく誤差計算（yaw/pitch とも raw カメラから算出）。
- status 診断: `lead {..., inAds, ads, adsSight, adsSightSource, bucket, adsSettling, appliedInAds, latencyPredicted}`、
  top-level `adsSightSource/adsSight`。

## 6. 制御系の作り直し（オーバーシュート/振動対策）

- **PD + 微小 I（角度ドメイン）**:
  - `uYawDeg = (Kp * errYawDeg - Kd * camStepYawDeg + Ki * intYawDeg) * ctrlScale`
  - `uPitchDeg = (Kp * errPitchDeg - Kd * camStepPitchDeg + Ki * intPitchDeg) * ctrlScale`
  - `Kp=0.42`、`Kd=0.60`（生カメラの角速度/回転差分でダンピング）、`Ki=0.02`（積分上限 ±0.5°、飽和/符号反転/デッドゾーンでリセット、
    飽和時は半減）。Kp/Kd/Ki は内部定数（prefs は角度上限など調整可能項目のみ）。
  - カメラの回転差分は生カメラ行列（`autoAimCamDelta`、符号反転修正済み）から取得。予測カメラは使わない。
- **1tick 角度上限**: `autoAimMaxAngularStepDeg`（0.2–5.0、既定 **1.5°/tick**）。yaw/pitch それぞれに適用し、
  px は従来の `autoAimMaxStepPx`（既定 24pt）を安全上限として残す。飽和しにくく、大誤差でも途中まで寄せて減速する。
- **デッドゾーン**: 画面 pt の `autoAimDeadzonePt`（既定 6）**かつ** 角度 `0.5°` の両方を満たした軸だけ停止
  （角度だけで止まったり px だけで止まったりしない）。
- **オーバーシュート検出**: 誤差の符号反転（>0.5°）で `overshootCount`/`signFlips` を加算し、`ctrlScale *= 0.8`
  （下限 0.35）で即量を減らす。小誤差（<1.2°）では `ctrlScale` を徐々に 1 へ戻す。
- **加速域の 0° 応答**: 直前 move があるのに raw カメラが期待方向へ回らない場合 `zeroResponseTicks` を加算し、
  `zeroBoost = 1 + min(0.5, ticks*0.08)` で角度上限を最大 1.5 倍まで一時的に増やす。応答が戻れば減算/リセット。
- **無進捗ガード（暴走防止）**: move を送ってもカメラが応答しない状態が **160ms** 続いたら（`AUTO_AIM_NO_PROGRESS_MS`）、
  即 `touch.up`・制御/積分/微分/前回指令/calAcc リセット・ターゲットクリア・500ms バックオフ（`pausedReason:"no_progress"`）。
  `noProgressCount`/`noProgressBackoffRemainingMs` を status に出す。カメラ/タッチが戻れば再ロックする。
- **down/up チャタリング削減**: ターゲット有効中は down を保持し、デッドゾーン内では move を送らず静止。
  短時間のデッドゾーンで up しない（アイドル解放は 2000ms、最大保持 3000ms の安全 rebase のみ）。
  ターゲット消失/死亡/ダウン除外/UI pause/ADS pause/物理タッチ/ユーザー上書き/エラー/無進捗/安全域 recenter でのみ up。
- **オンラインゲイン校正**: 生カメラ行列の変化と実際の move 量から `g_meas = Δangle / dx` を測定。
  110ms 以上の窓で、yaw/pitch それぞれ |dx|>=3pt かつ |Δangle|>=0.08° を受理。斜め移動も `allowCrossAxis` で両軸を個別評価。
  外れ値（既存 scale と 50% 以上乖離、ratio が yaw 0.35–2.5 / pitch 0.2–5 外、符号不一致）だけ棄却。
  状態別バケット（hip/ads : sight : activeKey : fov : mode : house）に EMA α=0.35 で更新。
  物理タッチ/ADS settle/ターゲット切替/無進捗/no-progress/行き過ぎ時は積分・微分・前回指令・校正窓をリセット。
- フィードバックは **raw カメラ**。`rawVsPredCam` 診断を status に出す。

## 7. ターゲット切替・ユーザー上書き・物理タッチ共存

- **切替**: 基本は画面中心に最も近い有効候補。`autoAimStickyPx` は既定 **0**（即切替）。>0 の時だけ、現在ターゲットが有効
  （円内・可視・生存・ダウン条件OK）なら、新候補が `stickyPx` 以上近くならない限り粘る。
  現在が円外/死亡/ダウン除外/不可視/消滅/manual除外なら即次へ（候補が無ければ解放）。
  `switchReason`: `initial` / `closer_center` / `sticky_hold` / `current_nearest` / `out_of_circle` / `dead` / `downed` /
  `invisible` / `lost` / `manual` / `user_override` / `physical_touch` / `no_target` 等。`targetSwitchCount` を加算。
- **ユーザー視点操作の尊重（autoAimUserOverrideMs、既定 300ms、0=OFF）**:
  - native `physicalActive` が不発の間のフォールバックとして、生カメラ回転差分（`autoAim.camStep`）を直前の合成指令から
    期待される回転（`lastMovePx * effectiveGain`、yaw/pitch 個別）と比較する（`autoAimOverrideAnomaly`）。
    - 期待超過: `|measured| > |expected|*factor + 0.15°*dtScale`（校正済み＋サイトマップ済みは factor 1.25）。
    - 逆方向: `measured*expected < 0` かつ `|measured| > 0.10°*dtScale + 0.08*|expected|`。
    - 非指令軸: 期待≈0 の軸で `|measured| > 0.10°*dtScale`。
    - 待機中（両軸期待なし・AutoAim 非ドラッグ中）: `|measured| > 0.20°*dtScale`（旧 1.4° から大幅引き下げ）。
    - 遅れ（同方向で期待より小さい回転）は誤検出しない。
    - gain 不一致グレース: バケット未校正なら factor 1.9（ADS 未マップ 2.8）、ADS 未マップ校正済み 1.6、
      校正済み＋サイトマップ済み 1.25（ADS の感度差で AutoAim 自身の move を誤 override しないため）。
  - 即 `touch.up`、ターゲットクリア、`pausedReason:"user_override"`、`userOverrideActive/RemainingMs` を status に出し、
    `autoAimUserOverrideMs` 経過後に最寄り有効ターゲットへ再ロック（`switchReason:"user_override"`）。誤検出時も短時間で復帰。
  - override 時は積分・微分・前回指令・lastMovePx/lastMoveAt・zeroResponseTicks・calAcc・noProgressSince をリセット。
    status に `overrideReason`（例 `yaw_overshoot`, `pitch_wrong_direction`, `yaw_non_commanded`, `yaw_idle`）、
    `overrideExpected` / `overrideMeasured` / `overrideCheck` を出す。
  - 再検出クールダウン 450ms。ADS settle 中は判定しない。
- **物理タッチ最優先（native API 実装次第）**:
  - 毎 tick `touch.physicalActive()`（無ければ `touch.status().physicalActive`、100ms 間隔）または
    `globalThis.autoAimPhysicalActive` を確認。物理タッチ中は **即 `touch.up`、move を一切送らない**、ターゲットクリア、
    `pausedReason:"physical_touch"`、`physicalActive:true`。離したら 120ms クールダウン後、最寄り有効ターゲットへ再ロック
    （`switchReason:"physical_touch"`）。
  - native API が無い環境では上記カメラ差分の user override がフォールバックになる。
  - 合成 finger ID は予約された **6**（TapSpam/通常タップは 0）。status に `touchFingerId` / `fingerId`。native の
    `touch.*` は id 引数対応のため JS 変更のみで切替可能。
- **手動切替ヘルパー**:
  - `autoAimCycleTarget()`（MCP `script_eval` から呼べる）: 現在ターゲットを 2 秒除外し、即解放、次の円内有効候補へ
    （`switchReason:"manual"`、`manualCycleCount++`）。候補が無ければ解放のまま。2 秒後に再評価。
  - `autoAimClearTarget()`: ターゲットを即クリアし 500ms 抑制後、最寄りへ再ロック（`manualClearCount++`）。
  - `manualExcludeId/manualExcludeRemainingMs/manualClearRemainingMs` を status に出す。将来ボタン割当可能。

## 8. 感度・ゲイン式

```
g_yaw_mag(rad/pt)   = k_yaw100   * (sensitivity/100) * bucket.scaleYaw
g_pitch_mag(rad/pt) = k_pitch100 * (sensitivity/100) * bucket.scalePitch
g_yaw = signX*g_yaw_mag, g_pitch = signY*g_pitch_mag   # signX=-1, signY=-1
```
- ie: `k_yaw100=6.173e-3 rad/pt`（100% 換算 0.3536°/pt）、`k_pitch100=2.25e-3 rad/pt`（暫定）。
  縦は実機の online 校正で更新。角度誤差→指令角度→px 変換は現在の signed gain で行う。
- 実機 v1.1.18 観測の gainYawDegPerPt -0.327 / gainPitchDegPerPt -0.071 は、校正受理が進めば状態別バケットで補正される。
  校正受理のため 110ms 窓・斜め move 対応・符号反転修正を v1.1.19 で実施。

## 9. native `touch` JS API（v1.1.18 IPA から）

`touch.available/down/move/up/cancel/tap/status`。座標は upright logical points。`opts {id:0..7, api, space, all}`。
TouchInject 安全経路（iohid_local/iohid_sb、bks 拒否）、エラーは `{ok:false,error}`、finger 所有権を停止/リロード/OFF/終了で解放。
AutoAim は finger 6、移動/tap は TouchInject の安全解放を使用。

## 10. prefs（Tweaks UI / package.json）

| key | 型 / 範囲 | 既定 | 説明 |
|---|---|---|---|
| `autoAim` | switch | false | オートエイム既定 OFF |
| `autoAimRadius` | slider 30–400 | 140 | 中心円の半径 (pt) |
| `autoAimShowCircle` | switch | true | 円表示 |
| `autoAimTargetPoint` | choice 頭/胴体 | 頭 | 狙う部位 |
| `autoAimIncludeBots` | switch | true | ボットを含む |
| `autoAimIncludeDowned` | switch | false | ダウンも狙う |
| `autoAimMaxStepPx` | slider 4–80 | 24 | 1tick の px 安全上限 |
| `autoAimDeadzonePt` | slider 1–30 | 6 | px デッドゾーン（角度 0.5° と AND） |
| `autoAimMaxAngularStepDeg` | slider 0.2–5.0 | 1.5 | 1tick の最大角度移動量（°） |
| `autoAimDragX` | slider 0.35–0.65 | 0.50 | 開始位置X（中央安全域） |
| `autoAimDragY` | slider 0.30–0.70 | 0.50 | 開始位置Y（中央安全域） |
| `autoAimMaxDragPt` | slider 20–160 | 80 | base からの最大移動量 (pt)・recenter 境界 |
| `autoAimStickyPx` | slider 0–60 | 0 | 切替ヒステリシス（0=中心近い方へ即切替） |
| `autoAimPauseOnUi` | switch | true | UI 表示中は停止・円非表示 |
| `autoAimPauseOnAds` | switch | false | ON で ADS/FOV 切替時に停止（OFF=150ms 後に継続） |
| `autoAimUserOverrideMs` | slider 0–2000 | 300 | ユーザー視点操作を優先する休止時間 (ms, 0=OFF) |
| `autoAimLead` | switch | true | 弾道リード有効 |
| `autoAimBulletSpeed` | slider 100–2000 | 800 | 弾速 (m/s)・フック未接続時の値 |
| `autoAimLeadMaxMs` | slider 100–3000 | 1200 | リード最大時間（実効上限 1500ms） |
| `autoAimGravity` | slider 0–20 | 0 | 重力落下補正 m/s²（0=OFF） |
| `autoAimColor` / `autoAimLockColor` | text | #00E5FF / #FFD60A | 円の通常/ロック色 |
| `visibleCheck` | switch | true | 可視チェック（oracle 利用可能時のみ hidden/unknown 除外） |

NOTE【エイムアシスト】更新。設定合計 55、NOTE 10。`espStatus().config` に全項目を出す。

## 11. `espStatus().autoAim` 診断（主な追加）

`paused`, `pauseReason`, `autoAimPausedReason`, `uiOpen`, `uiKnown`, `uiSource`, `uiFields`, `pauseOnUi`, `pauseOnAds`,
`physicalActive`, `physicalCooldownRemainingMs`, `userOverrideActive`, `userOverrideRemainingMs`, `userOverrideCount`, `lastOverrideAt`,
`overrideReason`, `overrideExpected`, `overrideMeasured`, `overrideCheck`, `adsSightSource`, `adsSight`,
`adsSettling`, `adsSettleRemainingMs`, `fovChangeCount`, `adsSince`,
`stickyPx`, `stickyHeld`, `switchReason`, `targetSwitchCount`, `manualCycleCount`, `manualClearCount`, `manualExcludeId`, `manualExcludeRemainingMs`, `manualClearRemainingMs`,
`touchFingerId`, `fingerId`, `touchDown`, `moves`, `downs`, `ups`, `failures`, `lastReleaseReason`,
`dragBase`, `dragPos`, `dragOffset`, `dragPointBase`, `dragPoint`, `maxDragPt`, `recenters`, `lastRecenterAt`, `safeRect`, `dragLimit`,
`usesPredictedWorld`, `baseWorldSource`, `lead {enabled, bulletSpeed, bulletSpeedSource, weapon, weaponId, distance, flightMs, leadMs, flightClamped, targetVelSpeed, velValid, leadM, leadVec, leadClamped, gravityDropM, baseAimWorld, aimWorld, latencyPredicted}`,
`overshootCount`, `signFlips`, `settleMs`, `lastAngularCmdDeg`, `maxAngularStepDeg`, `rawVsPredCam`, `calibAccepted`, `calibRejected`, `errEmaYawDeg`, `errEmaPitchDeg`, `zeroResponseTicks`, `zeroBoost`, `ctrlScale`, `noProgressCount`, `noProgressBackoffRemainingMs`, `lastCamStepDeg`,
`target {id,type,kind,part,distCenter,screen,world,baseWorld,depth,dist,visible,alive,downed,isDying,onScreen,worldSource,predActive,predWorldUsed}`,
`candidatesValid/Visible/ExcludedHidden/ExcludedUnknown/ExcludedDead/ExcludedDowned/ExcludedTeam/ExcludedBot/ExcludedManual`, 既存の感度/校正/FOV/タッチ系。

補助グローバル: `autoAimStatus`, `autoAimPickTarget`, `autoAimPlanDrag`, `autoAimControlStep`, `autoAimControlPlan`, `autoAimComputeLead`,
`autoAimWeaponBulletSpeed`, `autoAimCalSample`, `autoAimResetCalibration`, `autoAimResetPI`, `autoAimSetFovMap`, `autoAimSetInputState`,
`autoAimCycleTarget`, `autoAimClearTarget`, `aimEntityVisible/Dead/Downed`, `touch.*`。

## 12. 実機検証手順（Breaker / オーナー）

前提: v1.1.20 JS を `script_load` または Sources / esp-repo で更新（native は v1.1.18 IPA の touch bridge が必要）。
射撃場、AutoAim 初期 OFF、MCP は実機担当者のみ。

1. `espStatus().config` の既定（autoAimDragX/Y=0.50, autoAimMaxDragPt=80, sticky=0, pauseOnUi=true, pauseOnAds=false,
   lead=true, bulletSpeed=800, maxAngularStepDeg=1.5, userOverrideMs=300）と `autoAim.touchFingerId===6` を確認。
   **旧 prefs の X=0.62 / Y=0.42 は個別に 0.50 へ移行**（owner 環境の `X=0.5,Y=0.42` でも Y=0.50、`dragBase.y` が中央 0.50H になる）。
   移行後は `setPref` で保存されていること（再ロードしても 0.50）。
2. `touch.status().ok`、`physicalActive` フィールド有無、`espStatus().autoAim.touchBridgeAvailable===true` を確認。
3. 射撃場で `autoAim:true, autoAimRadius:140, visibleCheck:false`:
   - 円が画面中央に出る。円中心付近をドラッグ開始点として合成タッチが動き、**移動パッド/終了ボタン/画面端に一切触れない**。
   - `espStatus().autoAim`: `dragBase` 中央、`dragPos` が `dragLimit` 内、`moves` 増加、`ups` が不必要に増えない（デッドゾーンで hold）。
   - 静止ボット: `errorYawDeg/PitchDeg` が ±1° 以内に収束し、`lastAngularCmdDeg` が 1.5°/tick を超えない、`lastCmdPx` が
     24pt を常時飽和しない、`calibAccepted` が増加し `calibRejected` が過半数を占めない、`overshootCount` が増え続けない。
   - 移動ボット: `lead {flightMs, leadMs, leadM, targetVelSpeed, bulletSpeedSource}` が距離・速度に応じて変化し、
     `usesPredictedWorld:true`（predictionMs>0 時）で先行して追従する。`autoAimLead:false` でリード 0。
   - 武器フック未接続時は `bulletSpeedSource:"pref"`、`autoAimBulletSpeed` 変更で `leadM` が変わる。
4. 複数ボット: 中心に近い方へ即切替（sticky 0）。`switchReason` が `closer_center`/`out_of_circle`/`dead`/`downed`/`invisible`/
   `manual`/`user_override` 等、`targetSwitchCount` 増加。sticky=12 で近い差なら `sticky_hold`。
5. 手動: `autoAimCycleTarget()` で別候補へ（`manualCycleCount`・`switchReason:"manual"`）、`autoAimClearTarget()` で一旦解除後に再ロック。
6. UI pause: UI 判定フックが使える環境（`autoAimUiOpenProvider` 等）または読める候補属性で、インベントリ/マップ/設定/ポーズ
   表示中に `uiOpen:true, pausedReason:"ui_open"`、円非表示、finger 解放、UI 操作が通ることを確認。閉じると円・追従が戻る。
   UI フィールドが読めない場合でも `uiKnown:false` 表示を確認し、フック接続は別途。
7. ADS: ADS/スコープ切替で finger を解放せず 150ms 後に追従継続（`adsSettling` 一時 true → false、`sensitivityKey` が
   `sight_sensitivity_2x` 等に変化）。`autoAimPauseOnAds:true` では従来通り解放→再ロック。
   **ADS リード確認**: スコープ中の `espStatus().autoAim` で `lead.appliedInAds:true`、`lead.adsSight`/`lead.adsSightSource`/
   `lead.bucket`（例 `ads:2x:sight_sensitivity_2x:f20:...`）を確認する。FOV マップ未設定で `adsSightSource:"ads-fov-unmapped"` の
   場合は、射撃場で各サイトの FOV を `__aaRawSnap().fov` で測り `autoAimSetFovMap([{key:'2x',fov:<fov>}, ...])` を設定して
   サイト別感度キー＋バケットへ切り替える（`bucketScale`/`calibAccepted` も確認）。弾速は `autoAimBulletSpeed` を実武器に合わせ、
   移動ボットで `leadM` が距離・速度・弾速に応じて変わることを確認する。
8. ユーザー上書き: AutoAim ON で物理的に視点を大きく動かすと `pausedReason:"user_override"`、finger 解放、300ms 後に
   最寄りへ再ロック。`overrideReason`（`yaw_overshoot` / `yaw_wrong_direction` / `pitch_non_commanded` / `yaw_idle` 等）、
   `overrideExpected` / `overrideMeasured` を確認。誤検出で停止し続けない。
9. **同時操作（重要）**: AutoAim ON のまま物理移動パッド・射撃・視点スワイプ・ADS を操作する。
   - native の `physicalActive` が使える場合: 物理タッチ中は `physicalActive:true, pausedReason:"physical_touch"`、合成 move 停止、
     離すと再ロック。物理操作が通る。
  - native 未提供の場合: 物理視点操作で user override が働き（期待回転超え/逆方向/非指令軸/待機中回転を 0.1–0.25° 閾値で検知）、
    AutoAim が暴れず解放される。`overrideReason`/`overrideExpected`/`overrideMeasured` を確認。
   - 無進捗: 合成 move が効かない状況（UI に吸われる等）で 160ms 後に `noProgressCount++`、`pausedReason:"no_progress"`、
     `touch.up`、500ms バックオフ（maxStep 飽和で暴走しない）。
   - 常に `touch.status().downFingers` に AutoAim の finger 6 が残留しない（AutoAim OFF/停止/UI/エラー後 residualDown:false）。
10. 終了: AutoAim OFF、`touch_inject status` の残留 0、`touch.status().downFingers` 空を確認。

## 13. ホストテスト・変更ファイル

- host tests: PD 収束シミュレーション（1tick 遅延・response 1.0/0.7 で ±0.5° 以下、飽和なし）、角度上限/デッドゾーン/符号反転、
  校正受理/棄却、リード式（停止 0、等速 `v*d/vB`、距離/弾速/上限/重力/テレポート/速度 clamp/二重加算なし、武器フック）、
  sticky 0 即切替・sticky>0 境界・死亡/ダウン/不可視/円外/manual 理由、安全ドラッグ base 中央/旧既定のX/Y個別移行+setPref保存/クランプ/recenter、
  UI pause（hook・pref OFF）、ADS 継続/停止オプション、物理タッチ即解放/再ロック、user override 解放→再ロック、
  強化 override anomaly（overshoot/逆方向/非指令軸/idle/grace）、ADS lead 診断、無進捗ガード/バックオフ/復帰、cycle/clear、
  touch.move 失敗復帰、可視/死亡/ダウン/触覚残留0、既存 TouchGuard/TouchInject/TapSpam。
- 変更: `source/tweaks/KnivesESP/tweak.js`, `package.json`（1.1.20・prefs 55）, `jinsb/default_source.json`, `esp-repo`,
  `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js`, `AUTOAIM.md`, `AUTOAIM_RESEARCH.md`, `TAPSPAM.md`,
  `.github/workflows/mcp-overlay.yml`。native 変更なし（v1.1.18 IPA の touch JS API を利用）。
- **CI**: GitHub Actions run `53178670619`（mcp-overlay-build, branch esp, commit `64c3b6f`）が **success**。
  Host tests **790 PASS**（`ALL KNIVESESP HOST TESTS PASSED`）、生成 tweak assembly・check_symbols・IPA roundtrip 検査も通過。
- **Release**: `mcp-overlay-latest` を 1 回更新（2027-01-01T18:15:45Z）。native 変更はないが push により CI が IPA を再ビルド・公開した
  （JS 自体は esp-repo/default_source または MCP `script_load` で反映可能）。
  - `jinsb-mcp-overlay-unsigned.ipa`: **4,490,516 bytes**
  - SHA256: `3bc869b15d143fcc62e9c477ed6a908f11f7daac55b773be6c52b2c44f3bdd62`
  - `generated-tweaks.tar.gz`: 688,734 bytes
  - 前版 v1.1.18（参考）: CI run 53171403563, host 755 PASS, IPA 4,478,050 bytes, SHA256 `14944ca381628c81e8cddbe28173193fa1a3afcf599c031b3a36701c8ab50016`。

### v1.1.19 + native input fixes（cuttlefish layer3, 2027-01-01）

- **CI**: run `53179250057`（https://github.com/shafuneko/jinsb/actions/runs/53179250057, `mcp-overlay-build`, commit `cb31ee6` = AutoAim v1.1.19 `64c3b6f` + native input fixes `f7c81d0`）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
- **host tests**: **816 PASS / 0 FAIL**（local Windows 814 PASS + 生成 assembly 2 チェック）。AutoAim v1.1.19 mem fixture（`physicalActive:true` で即 up・`pauseReason:"physical_touch"`・move 停止・クールダウン後再ロック、reserved finger 6、中央ドラッグ ±80pt、lead/PD/override 等）を含む。
- **Release**: `mcp-overlay-latest` 更新。IPA **4,510,131 bytes** / SHA256 **`198f66c91e90f55331fdd9a4a9af3c9bae36085727ef23fc68fb5b1e6e07ae12`**、generated-tweaks 709,196 bytes。native 側に TouchInject 予約 finger id（5 TapSpam / 6 AutoAim / 7 extra）・物理タッチ検知 API（`touch.physicalActive()` / `touch.physicalStatus()` / `status` physical フィールド）・TapSpam 物理長押し off-screen 退避（layer3）を同梱。
- **実機検証結果（v1.1.19, iPhone17 / IPA 198f66c9, owner/Breaker）**: (a) `autoAimDragX=0.5` の環境で `autoAimDragY=0.42` が残り `dragBase=(437,168.84)` になる移行漏れ、(b) native 物理タッチ検知が完全不発（`hidMonitor.events=0` / `enqueueHook.events=0`、物理指押下中も `physicalActive=false`）、(c) ADS/スコープ時に偏差リードが視認しにくい（FOV マップ未設定で gain が hip のままになりやすい）、を確認。v1.1.20 で (a) X/Y 個別移行+保存、(b) camera 差分 user override 強化＋`overrideReason/overrideExpected/overrideMeasured`、(c) ADS lead 診断＋gain 不一致グレース＋FOV マップ/弾速 pref 手順を追加した。native 物理検知の修正（cuttlefish）後は物理同時操作（移動/射撃/視点/ADS 中に `pausedReason:"physical_touch"` で即 release、離すと再ロック、`touch.physicalStatus()` の `physicalActive/physicalDetect` 確認）と TAPSPAM.md §2.9 の物理長押し回帰を実施する。

### v1.1.20（実機 v1.1.19 フィードバック修正 + native input fixes 合流, 2027-01-01）

- **CI**: run `53182200600`（https://github.com/shafuneko/jinsb/actions/runs/53182200600, `mcp-overlay-build`, commit `5e9856e` = AutoAim v1.1.20 `7c588ab` + origin/esp `8ea46a1`〔cuttlefish input fixes〕）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
- **host tests**: **819 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`。X/Y 個別移行・setPref 保存・override anomaly の overshoot/逆方向/非指令軸/idle/grace・ADS lead 診断・既存 native input fixes/TouchInject/TapSpam を含む）。
- **Release**: `mcp-overlay-latest` 更新（2027-01-01T18:46:11Z）。IPA **4,511,588 bytes** / SHA256 **`51d8d3abc7f7995184eb272fce1ab3a788e1118183230fe730fab73e53403f74`**、generated-tweaks **709,191 bytes**。native input fixes（予約 finger id 5/6/7、`touch.physicalActive()/physicalStatus()` API、TapSpam off-screen）を同梱。
- **実機確認（Breaker / owner）**: 新 IPA で (1) owner 環境の保存 prefs `X=0.5,Y=0.42` が `Y=0.50` に移行・保存され `dragBase.y` が 0.50H になること、(2) 物理指でエイム中に AutoAim が `overrideReason`（`yaw_overshoot`/`yaw_wrong_direction`/`pitch_non_commanded`/`yaw_idle`）で即休止し吹っ飛ばないこと、(3) ADS スコープ中の `lead.appliedInAds:true` / `adsSightSource` / `bucket` / `leadM` と FOV マップ設定（`autoAimSetFovMap`）によるサイト別 gain、を確認する。`touch.physicalStatus()` の `physicalDetect.hidMonitor/enqueueHook` が 0 の場合は native 側の修正状況を報告する。


## 14. 未検証・留意点

- **UI 状態**: 単一の確定フィールドなし。フック + 候補属性のみ。実機で `uiKnown/uiFields` を確認し、確定フィールドが
  見つかれば `autoAimUiProbe` へ追加する。
- **武器弾速**: メモリ読み未実装（フック `autoAimWeaponBulletSpeedProvider` + pref フォールバック）。
- **物理タッチ API**: native `touch.physicalActive()` / `touch.physicalStatus()` / `touch.status().physicalActive` は cuttlefish の TouchInject に実装済み（予約 finger id 5=TapSpam / 6=AutoAim / 7=extra、合成ペア除外、ローカル IOHIDEventSystemClient monitor + SpringBoard `_enqueueHIDEvent:` hook。詳細と実機確認手順は TOUCHINJECT.md §2.3）。JS は `touch.physicalActive()` を優先し、無ければ `touch.status().physicalActive`、さらに `globalThis.autoAimPhysicalActive` を見る。ただし実機 v1.1.19（iPhone17 / IPA 198f66c9）では `hidMonitor.events=0` / `enqueueHook.events=0`、物理指押下中も `physicalActive=false` で完全不発だったため、v1.1.20 はカメラ差分 user override を強化（期待回転比 1.25+0.15°、逆方向 0.10°、非指令軸 0.10°、待機中 0.20°、未校正/ADS未マップはグレース付き）。native 検知が 0 の場合は status の `physicalDetect.hidMonitor/enqueueHook` を確認し、physicalActive が復旧するまで camera 差分 override がフォールバックする。
- **符号**: v1.1.19 でカメラ回転差分の符号を実測 drag に合わせて反転。実機で左右/上下の追従方向と校正受理を確認。
- **drag 移行**: v1.1.20 で X/Y 個別移行＋`setPref` 保存。既 stored `X=0.5,Y=0.42` は Y=0.50 になり dragBase は中央。
- **is_dying の意味**, **ADS 時 FOV マップ**, **VisibleCheck 実体**, **射撃状態の autoAimSetInputState 接続**は未確認/未接続。
  ADS のリードが見えない場合は `lead.appliedInAds` / `lead.adsSightSource` / `lead.bucket` / `bucketScale` / `calibAccepted` を確認し、
  ADS FOV マップと弾速 pref を実機に合わせる（native 武器弾速フックは daggertooth 調査待ち）。
- **物理タッチと合成タッチの同時進行**: native 検知が有効なら物理タッチ中は AutoAim の合成 finger 6 を即 release し、物理操作（移動/射撃/視点/ADS）を優先する。物理指と合成指は予約 ID で分離済み。実機 v1.1.19 では物理検知が完全不発（`physicalDetect` events=0）のため、v1.1.20 は camera 差分 user override を強化して当面の競合を抑える。完全な同時操作の検証は Breaker が実機で行う（TOUCHINJECT.md §2.3.6）。検知が 0 の場合は `physicalDetect` の events/error を報告。
