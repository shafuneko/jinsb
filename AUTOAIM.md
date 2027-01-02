# AutoAim（KnivesESP v1.1.28）— 実測値・設計・設定・実機検証手順

対象: KnivesESP 1.1.28（JS/prefs パッケージ更新、esp-repo / default_source / MCP `script_load` で反映可能。native 変更なし。v1.1.25 のスナップライン修正 + `snaplineWidth`、v1.1.26 の ESP ビジュアル刷新 + `labelBackdrop`、v1.1.27 の AutoAim プリセット + ロック対象リング/AIM 状態表示、v1.1.28 の協調スケジューラを含む）。
native `touch` JS API（v1.1.18 IPA から）と `touch.physicalActive()` / `touch.physicalStatus()`（cuttlefish input fixes の IPA から）を利用する。
射撃は自動化しない（エイムのみ）。実機 MCP は本実装では操作していない。

> **v1.1.21 方針（オーナー確定）**: 「エイム操作中にオートエイムを止めるべきだとは思わない。そのかわり 1tick に動かす
> ピクセル数を制限することで、人間の方が多くエイムを動かすことができて制御が効く」。このため v1.1.20 までの
> 「カメラ差分/物理タッチで一時休止・finger 解放」を**既定で廃止**した。
> - **エイム操作中・物理タッチ中も AutoAim は止めない**。物理の射撃ボタン長押し・移動パッド・ADS 中も追従を継続する。
>   物理タッチ検知は status 診断用で、停止判断には使わない。
> - 代わりに **1tick の移動量を絶対上限で小さく制限**する（`autoAimMaxStepPx` 既定 **8pt**、範囲 4–80 + 角度上限
>   `autoAimMaxAngularStepDeg` 既定 1.5°/tick）。どんなに誤差が大きくても PI/zero-response boost/斜め移動でも上限を超えない。
>   人間の物理ドラッグ（数百 px/s）はこの小さい追従を上回り、狙いを変更できる。
> - **毎 tick、画面中心に最も近い有効候補を再選択**（sticky 既定 0）。人間が別の敵を中心へ持ってくれば自然に乗り換わる。
> - 旧 `autoAimUserOverrideMs` は**既定 0（OFF）**。明示的に >0 にした場合のみ従来のカメラ差分休止・解放・再ロックを行う。
> - 安全解放（ターゲット消滅/円外/死亡/ダウン除外/可視除外/UI 表示中/エンジン停止/OFF/スクリプト停止/touch 失敗/
>   無進捗）は従来通り即 up・残留 0。
> - **v1.1.22 連続ドラッグ**: hz ごと・周期的な作り直しを廃止し、**1 つのタッチダウンを保持し続ける**。
>   `max-hold`（3000ms）と `deadzone-idle`（2000ms）の定期 release を削除。デッドゾーン静止・ターゲット切替・
>   ADS/FOV/感度キー切替でも同じ合成 finger を保持し、move だけ継続/停止する。ターゲットが一時的に円外/消失しても
>   `autoAimNoTargetGraceMs`（既定 **500ms**）は down を保持し、再び有効候補が入れば同じ touch で追従を再開する。
>   `autoAimMaxDragPt` 既定を 80→**120pt** に広げ、中央安全域内で最大限使って recenter 頻度を下げる。
>   recenter は境界超過時のみ通常の up→base down のまま（シームレス 2 本指 handoff は実機検証が必要なため未採用）。
> - **v1.1.23 解放の安全性**: AutoAim の up/cancel は**予約 finger id6 限定**。up 失敗時の `touch.cancel({})`
>   （全 finger cancel-all）フォールバックを**廃止**し、`touch.cancel({id:6})` のみ 1 回リトライする。
>   それも失敗した場合はローカルで `touchDown:false`・300ms クールダウン・`failures/lastError` 記録とし、
>   残った合成 finger の解放は native cleanup に委ねる（物理/他 finger を巻き込まない）。status に
>   `lastUpAt/lastCancelAt/lastReleaseReason/cancelAllCount`（常に 0）を追加。
> - **v1.1.24 設定画面の整理**: 全 56 設定キー（キー名・型・既定値・範囲・選択肢は不変）を 12 の機能セクションに並び替え、
>   NOTE 見出しを機能ごとに統一。概要は基本表示セクションに統合し、連続 NOTE 区切り・空セクションを除去。
>   `visibleCheck` を独立セクション化、AutoAim を基本/追従・強さ/ドラッグ範囲/弾道偏差（リード）の4欄に分割、
>   `demo` を開発・デバッグ欄へ移動。NOTE は v1.1.23 仕様（連続ドラッグ/8px・1.5°上限/リード/可視/ダウン/id6限定解放）に整合。
> - **v1.1.25 スナップライン修正 + 設定整理続行**: スナップラインの終点を足側 `(cx, b.b)` から**頭側**へ修正
>   （`headPoint` があればヘッドマーカーと同じ clamp で頭位置、無ければ枠上端中央 `(cx, b.t)`。開始点は従来通り上端中央、色/alpha/フェードは不変）。
>   専用の太さ設定 `snaplineWidth`（slider 0.25–10・step 0.25・既定 1.0）を追加し、スナップラインの `lw` のみを独立制御
>   （`lineWidth` は枠/ボーン/頭/円のまま不変）。基本表示欄の `lineWidth` 直後に配置。設定キーは 56→**57**。
> - **v1.1.26 ビジュアル刷新（描画のみ、制御・挙動は不変）**: ESP 全体の HUD 磨き込みに合わせ、AutoAim 円は
>   非ロック中＝破線 `[6,4]`・α0.58・lw1.25 のリング＋小さい中心ドット（r1.6、α0.72）、ロック中＝実線・α0.92・lw1.6 の
>   リング＋大きい中心ドット（r2.6、α0.95）をロック色で描く。半径・中心（論理画面中心）・`autoAimColor`/`autoAimLockColor`・
>   8pt/1.5°上限・指 id6 限定解放・連続ドラッグ・pause/リード/可視チェックのロジックは一切変更なし
>   （`autoAimPushCircle` の描画 op のみ）。詳細は [ESP_STYLE.md](ESP_STYLE.md)。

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
  - 縦は過去 80pt → `-8.756°` から `k_pitch100 ≈ 2.25e-3 rad/pt`（暫定、実測で更新）。
  - **符号**: `signX=-1`（右ドラッグで yaw 減少）、`signY=-1`（下ドラッグで pitch 減少）。
    v1.1.18 実機では `gainYawDegPerPt ≈ -0.327`、`gainPitchDegPerPt ≈ -0.071` で動作した。
- **カメラ回転差分の符号バグ修正（v1.1.19）**: w2s 行列（world→camera）の `A0^T A1` 回転ベクトルは実際のカメラ
  pitch/yaw 変化と逆符号になる（カメラが上を向くと回転ベクトル x が負）。v1.1.19 で `autoAimCamDelta` を反転し、
  生カメラの pitch/yaw 変化と一致させた。フィードバックは常に **raw カメラ行列**（予測カメラはターゲット方向・円判定のみ）。
- **実機 v1.1.19（iPhone17 / IPA 198f66c9）の観測**:
  - `autoAimDragX=0.5` なのに `autoAimDragY=0.42` が残る移行漏れ → v1.1.20 で X/Y 個別移行＋`setPref` 保存に修正。
  - native 物理タッチ検知が完全不発（`hidMonitor.events=0` / `enqueueHook.events=0`、物理指押下中も `physicalActive=false`）。
  - ADS/スコープ時に偏差リードが視認しにくい → v1.1.20 で ADS lead 診断＋gain 不一致グレース、v1.1.21 でも維持。
  - 合成 2 本（id0 射撃保持 + id6 中央ドラッグ）は正常にカメラ回転することを Breaker が実機確認済み。
    物理 + 合成の HID マルチタッチは cuttlefish が修正・検証中。

## 2. 安全ドラッグ（中央 base + 移動制限 + recenter）

- **既定開始位置**: `autoAimDragX=0.50`、`autoAimDragY=0.50`（画面中心）。旧既定は **X/Y 個別に**移行する
  （`X=0.62→0.50`、`Y=0.42→0.50`。ペア一致を要求しないため、`X=0.50,Y=0.42` の環境でも Y が 0.50 になる）。
  移行した軸は `setPref` で新既定 0.50 を保存する（保存できない環境では loadConfig の移行/クランプが毎回効く）。
  それ以外の値も **中央安全域** `x∈[0.35,0.65]`、`y∈[0.30,0.70]` へクランプする。
- **移動制限**: `autoAimMaxDragPt`（20–160pt、既定 **120**）。指の位置は開始点から ±`autoAimMaxDragPt`（矩形）かつ
  中央安全域内のみ。120pt は中央安全域の横幅（±131pt）をほぼ使い切るため、水平方向の recenter 頻度が下がる
  （縦は安全域 0.30–0.70 が ±80.4pt のため実質 ±80pt で頭打ち）。`dragBase/DragPos/Offset/safeRect/dragLimit` を status に出す。
- **recenter**: 次の move が ±maxDragPt/安全域を出る場合のみ、その tick で `touch.up`（通常 up）→ 中央 base で
  `touch.down` し、オフセットを 0 に戻す（`recenters`/`recenterCount` 加算、`releaseCount`、`lastReleaseReason="drag-limit"`）。
  recenter 後も追従継続。周期 release/デッドゾーン release は行わないため、recenter は境界到達時だけ発生する。
  base 上で 1 指令が maxDragPt を超える場合は no-op recenter ループを避けるため clamp して move する。
  up 失敗時は **同じ AutoAim finger id6 の per-finger cancel のみ**で残留下落を防ぎ、all-finger cancel([]) は絶対に使わない（物理指・他 owner 保護）。300ms バックオフ後に再試行する。
  - **シームレス recenter の検討（v1.1.22）**: 単一合成 finger の位置は up せずに teleport できないため、
    新 finger を base で先に down → 旧 finger を up する 2 本指 handoff を検討した。予約 id7 と 2 本指合成
    （±同時押し）は cuttlefish の HID マルチタッチ修正・実機検証が完了していない段階で、ゲーム側のカメラ入力が
    2 本指をどう合成するか（平均/優先/無視）も未確認のため、**危険な実装は採用せず**通常 up→down recenter のまま
    頻度を最小化した（既定 120pt・安全域最大利用・周期/idle release 廃止）。`downDiag`/`recenterCount`/`releaseCount` で
    実機の再センタリング回数を確認し、HID 2 本指が安定したら改めて handoff を検証する。
- 開始点/指位置は移動パッド・終了ボタン・射撃/チャット・画面端/ホームバー・TouchGuard 遮断枠・TapSpam ボタンに届かない。

## 3. ゲーム UI 表示中の停止（autoAimPauseOnUi、既定 ON）

- **調査結果（正直な記載）**: 復号 Python / 既存レポート / 実機データを探索したが、インベントリ・マップ・設定・ポーズ・
  リザルトを横断して確実に読める**単一の UI-open フィールドは未確定**だった。
  - 確認できた候補: `genv.player.is_watching` / `watch_type` / `watching_avatarid` 等（観戦・watch 系 UI で使用）、
    `genv.player_input` / `genv.input` / `genv.continue_window_mgr` / `genv.IsLoading`（メソッドの可能性）、
    `genv.player.backpack`（倉庫/データ系）。`genv_attrs` の解析では UI スタックを直接示す属性は見つからなかった。
  - `MainPickupCtrl` / `LookAroundCtrl` 等の UI クラスは存在するが、`_instance` が「開いている」を意味する保証や
    可視判定の単一属性は未確認のため、**確度の低いフィールド/オフセットは採用していない**。
- **実装**: `autoAimUiProbe(now)` が毎 tick（メモリ探索は 300ms 間隔、グローバルフックは毎回）確認する。
  1. `globalThis.autoAimUiOpen = true|false`、または `globalThis.autoAimUiOpenProvider()` が
     `bool` / `{open, known?, source?}` を返す（即時・最優先）。
  2. `genv` / `player` / `combat_player` / `genv.input` / `genv.player_input` の数値インスタンス属性候補
     （`is_watching, is_ui_open, ui_open, inventory_open, is_inventory_open, show_inventory, is_show_ui, show_ui, in_map,
     is_map_open, map_open, is_paused, in_pause, is_result_open, show_result, is_observe, is_observing`）のみを読み、
     0 以外なら UI open（`is_watching` は観戦中として pause）。メソッド/非数値は無視。`ui_state` は診断 (`uiFields`) のみ。
     フィールドが無い環境は `uiKnown:false`。
  - `autoAimPauseOnUi=true` かつ `uiOpen=true`: 即 `touch.up`（`pausedReason:"ui_open"`）、ターゲットクリア、**円非表示**、
    制御リセット。UI が閉じたら円を復帰し、最寄り有効ターゲットを再ロック。
  - `autoAimPauseOnUi=false`: `uiOpen` は status に出すが停止しない。

## 4. ADS / スコープ追従（autoAimPauseOnAds、既定 OFF = 継続）

- FOV 変化（`|fov-lastFov| > 0.75°`）または ADS state 変化を検知したら:
  - **既定 (`autoAimPauseOnAds=false`)**: finger を解放せず保持したまま **150ms の安定待ち**（`adsSettling=true`,
    `pausedReason:"ads_settling"`）を行い、その間は move を送らない。待機後、新 FOV/サイト用のバケット・感度キーで
    積分・微分・calAcc をリセットして追従を継続する。円・ターゲットは表示継続。
  - **`autoAimPauseOnAds=true`**: 従来通り FOV/ADS 切替時に即 `touch.up` し、安定待ち後に再ロックする。
  - **同じ touch を保持**: ADS/FOV 切替でも `autoAimPauseOnAds` が明示 ON の場合を除き up/down しない。感度キーだけが
    変わる場合（射撃/左射撃キー切替、LocalConfig 更新等）も同じ finger を保持し、短い settle 後にキー/バケットだけ切替える。
  - 解放するのはカメラ無効/flag430/UI pause/ターゲット消失 grace 超過/エラー等の安全解放のみ。
    **物理タッチ中でも ADS 切替で停止しない**。
- 感度キー選択: 射撃中 (`autoAimSetInputState({firing:true})`) は `fire_sensitivity_<sight>`、左射撃は
  `left_fire_sensitivity_<sight>`、通常 ADS は `sight_sensitivity_<sight>`。サイトは `reddot/2x/4x/8x/12x`。
  射撃状態の自動検出フックは未接続（既定 firing=false）。
- **ADS 中の gain/サイトキー**: FOV マップ未設定時は `sightSource:"ads-fov-unmapped"`、`sensitivityKey` は
  `sight_sensitivity`（hip）フォールバック。ADS 実感度との差は状態別バケット（`ads:ads:sight_sensitivity:f...`）の
  online EMA 校正で補正する。`autoAimSetFovMap([{key:'2x',fov:20,tolerance:2}, ...])` を設定すると
  `sightSource:"fov-map"`・`sensitivityKey:"sight_sensitivity_2x"` 等が即選択される（実機 FOV を測って設定。§12 step 7）。
- **ADS リード**: ADS 中も `lead` は毎 tick 計算され、`lead.aimWorld` が照準点・誤差計算に使われる
  （`lead.appliedInAds = ads && enabled && !autoAimPauseOnAds`、`lead.adsSight/adsSightSource/bucket` を status に表示）。
  `autoAimPauseOnAds=true` の間は停止するため `appliedInAds:false`。弾速は 800m/s pref フォールバック
  （daggertooth 調査中の武器弾速フックが入るまでは pref を実武器に合わせて調整する）。

## 5. 弾道偏差リード（移動先読み）

- **基準は ESP の遅延予測込みワールド**: キャンディデート生成は `rec.predWorld`（predictionMs による latency 予測）を
  base にし、画面投影・円判定は予測カメラ `w2s`（prediction 有効時）を使う。`usesPredictedWorld`、`baseWorldSource`
  （`predWorld`/`world`）を status に出す。latency 分は base に含まれるので**二重加算しない**。
- **リード計算**（`autoAimComputeLead`、1tick ごと）:
  - 距離 `d = |baseAimWorld - cameraOrigin|`（3D）。弾速は `autoAimWeaponBulletSpeed()` から取得
    （`autoAimWeaponBulletSpeedProvider` フックが `speed`/`weapon`/`weaponId` を返せば `source:"memory"`、無ければ
    pref `autoAimBulletSpeed` 既定 800m/s にフォールバック）。武器弾速のメモリアドレスは未接続のため確度のない
    オフセットは使っていない。
  - `flightMs = d/vBullet*1000`。`leadMs = min(flightMs, autoAimLeadMaxMs, 1500)`（既定 1200ms、ハード上限 1500ms）。
    `autoAimLead=false` ならリード/重力補正なし。
  - ターゲット速度は既存 ESP の `rec.vel`（EMA、`velValid` のみ使用、30m/s clamp）。停止・`velValid=false`・
    異常速度（>45m/s テレポート）はリード 0。`leadVec = clamp(vel,30m/s) * leadMs/1000`、`leadM` は最大 50m。
  - `aimWorldLead = baseAimWorld + leadVec`（+ 任意で `+0.5*g*t^2`、`autoAimGravity` 既定 0=OFF）。
  - **円内判定は latency 込みの予測ターゲット位置**（リード前）で行い、照準点・エラー計算は `aimWorldLead` を使う。
- status 診断: `lead {enabled, bulletSpeed, bulletSpeedSource, weapon, weaponId, distance, flightMs, leadMs, flightClamped,
  targetVelSpeed, velValid, leadM, leadVec, leadClamped, gravityDropM, baseAimWorld, aimWorld, latencyPredicted,
  inAds, ads, adsSight, adsSightSource, bucket, adsSettling, appliedInAds}`、top-level `adsSightSource/adsSight`。

## 6. 制御系（v1.1.21: 人間優先の絶対上限 + PD 制振）

- **1tick 移動量の絶対上限（最重要）**:
  - `autoAimMaxStepPx`（4–80、既定 **8pt**）。1tick の出力移動ベクトルは **hypot(dx,dy) ≤ maxStepPx** を絶対厳守
    （斜めでも √2 倍にならない）。70Hz で約 560px/s 相当。人間の物理ドラッグ（数百〜千 px/s）はこれを上回れる。
  - `autoAimMaxAngularStepDeg`（0.2–5.0、既定 **1.5°/tick**）。yaw/pitch の指令角度も絶対上限。
  - PI 積分・zero-response boost・ctrlScale・飽和時も**最終 clamp は上限を超えない**。boost は「上限内で小誤差の応答を
    速める」ためだけに掛かり、角度上限/px 上限は固定（旧実装の boost で角度上限が 1.5 倍になる挙動は廃止）。
  - デッドゾーン: px `autoAimDeadzonePt`（既定 6）**かつ** 角度 0.5° の両方を満たした軸だけ停止。デッドゾーン中は
    **down を保持し続け**（`deadzone-idle` 解放は v1.1.22 で廃止）、move だけ止める。周期 `max-hold` 解放も廃止し、
    ターゲットが有効な限り 1 つの touch を保持する。
- **PD + 微小 I（角度ドメイン）**: `uYaw = (Kp*errYaw - Kd*camYawStep + Ki*intYaw) * ctrlScale * boost`（pitch 同様）、
  `Kp=0.42, Kd=0.60, Ki=0.02`（積分上限 ±0.5°、飽和/符号反転/デッドゾーンでリセット、飽和時半減）。
  生カメラ角速度ダンピングで行き過ぎを抑える。
- **オーバーシュート検出**: 誤差符号反転（>0.5°）で `overshootCount/signFlips` 加算、`ctrlScale *= 0.8`（下限 0.35）。
  小誤差（<1.2°）では徐々に 1 へ戻す。人間ドラッグ中に符号反転しても上限内で追従を続ける（停止しない）。
- **zero-response boost**: 直前 move に raw カメラが応答しない時 `zeroResponseTicks` を加算し boost 最大 1.5 倍。
  ただし最終出力は上記絶対上限以内。応答が戻れば減算/リセット。
- **無進捗ガード（安全解放）**: move を送ってもカメラが応答しない状態が **160ms** 続いたら、即 `touch.up`・制御/積分/
  微分/前回指令/calAcc リセット・ターゲットクリア・500ms バックオフ（`pausedReason:"no_progress"`、`noProgressCount`）。
  カメラ/タッチが戻れば再ロック。**人間のカメラドラッグは応答ありと判定されるため通常は発動しない**。
- **オンラインゲイン校正**: 生カメラ行列の変化と実際の move 量から `g_meas = Δangle / dx` を測定。110ms 以上の窓で
  yaw/pitch それぞれ |dx|>=3pt かつ |Δangle|>=0.08° を受理。斜めは両軸個別評価。外れ値（50% 超乖離、ratio 範囲外、
  符号不一致）だけ棄却。状態別バケット（hip/ads : sight : activeKey : fov : mode : house）に EMA α=0.35。
  ADS settle/ターゲット切替/無進捗/override 時は積分・微分・前回指令・校正窓をリセット。
- **down 開始診断**: down 時の画面位置（base）と、down 後最初の合成 move に対する raw カメラ実測回転/期待回転を
  `downDiag {at,x,y,baseX,baseY,firstMoveAt,movePx,expectedDeg,measuredDeg,anomaly,reason}` に出す。物理指に合成 down が
  マージされた場合の切り分け用（cuttlefish の HID マルチタッチ修正と併用）。

## 7. ターゲット切替・人間操作・物理タッチ診断（v1.1.21）

- **切替**: 毎 tick、画面中心に最も近い有効候補を再選択する。`autoAimStickyPx` は既定 **0**（即切替）。>0 の時だけ、
  現在ターゲットが有効なら新候補が `stickyPx` 以上近くならない限り粘る。現在が円外/死亡/ダウン除外/不可視/消滅/manual除外
  なら即次へ（候補が無ければ安全解放）。`switchReason`: `initial` / `closer_center` / `sticky_hold` / `out_of_circle` /
  `dead` / `downed` / `invisible` / `lost` / `manual` / `user_override` / `no_target` 等。`targetSwitchCount` 加算。
- **人間操作中も止めない（既定）**:
  - 物理指で視点を動かしている間も AutoAim は候補追従を継続する。人間が素早くカメラを動かすと、1tick 上限
    （既定 8px / 1.5°）の小さい追従を人間のドラッグが上回り、画面中心に来た別候補へ毎 tick の再選択で自然に乗り換わる。
  - `autoAimDetectUserOverride` による pause/release、`physicalActive` による一律 pause/release、user_override/cooldown 停止は
    **既定で行わない**。`autoAimUserOverrideMs` 既定 **0（OFF）**。明示的に >0 にした場合のみ、下記のカメラ差分 anomaly で
    休止・解放し、経過後に最寄りへ再ロックする（`overrideReason/overrideExpected/overrideMeasured/overrideCheck` を診断表示）。
    旧 `physical_touch` / `physical_cooldown` 休止は削除。
- **物理タッチ検知（診断専用）**:
  - 毎 tick `touch.physicalActive()`（無ければ `touch.physicalStatus()` / `touch.status().physicalActive` を 100ms 間隔で
    キャッシュ、さらに `globalThis.autoAimPhysicalActive`）を読み、status に `physicalActive`, `physicalTouchDetected`,
    `physicalTouchCount`, `physicalFingerIds`, `physicalDetect`（source / hidMonitor events / enqueueHook events / tracker /
    error の要約）, `physicalSource`, `physicalLastActiveAt` を出す。**停止判断には使わない**。
  - 実機 v1.1.19 では `hidMonitor.events=0` / `enqueueHook.events=0` で完全不発だったため、status の
    `physicalDetect` を確認して cuttlefish に報告する（`touch.physicalStatus()` で詳細取得可）。
- **任意のカメラ差分 override（autoAimUserOverrideMs > 0 の時のみ）**:
  - `autoAimOverrideAnomaly(measured, expected, dtMs, opts)` が直前合成指令から期待される回転
    （`lastMovePx * effectiveGain`、yaw/pitch 個別）と実測 raw カメラ回転を比較。
    - 期待超過 `|measured| > |expected|*factor + 0.15°*dtScale`（校正済み＋サイトマップ済み factor 1.25）
    - 逆方向 `measured*expected < 0` かつ `|measured| > 0.10°*dtScale + 0.08*|expected|`
    - 非指令軸 `|measured| > 0.10°*dtScale`、待機中 `|measured| > 0.20°*dtScale`
    - gain 不一致グレース: 未校正 1.9（ADS 未マップ 2.8）、ADS 未マップ校正済み 1.6、校正済み＋サイトマップ済み 1.25。
    - override 時は積分/微分/前回指令/lastMovePx/lastMoveAt/calAcc をリセットし、`overrideReason`（例 `yaw_overshoot`,
      `pitch_wrong_direction`, `yaw_non_commanded`, `yaw_idle`）、`overrideExpected`, `overrideMeasured`, `overrideCheck`
      を status に出力。既定 OFF ではこれらは診断されない（`overrideEnabled:false`）。
- **手動切替ヘルパー**: `autoAimCycleTarget()`（現在ターゲットを 2 秒除外、即解放、次候補へ、`manualCycleCount++`）、
  `autoAimClearTarget()`（即クリア、500ms 抑制後に最寄りへ再ロック、`manualClearCount++`）。
- **安全解放の維持**: ターゲット消滅/円外/死亡/ダウン除外/可視除外/UI 表示中/エンジン停止/camera invalid/OFF/スクリプト停止/
  touch 失敗/無進捗では即 up・残留 0。

### 連続ドラッグ / no-target grace（v1.1.22）

- **1 つのタッチダウンを保持**: hz ごと・周期的に作り直さない。`AUTO_AIM_MAX_HOLD_MS`（旧 3000ms 定期 release）と
  `AUTO_AIM_IDLE_RELEASE_MS`（旧 2000ms デッドゾーン静止 release）は **0=無効** とし、該当分岐を削除した。
  デッドゾーン静止中も down を保持し、move だけ止める。
- **ターゲット切替でも down 継続**: 最寄り候補の毎 tick 再選択（sticky 0）、`autoAimCycleTarget()`、`autoAimClearTarget()`、
  ダウングレード循環のいずれでも up/down しない。base/offset・同じ合成 finger を保持し、切替時は制御の積分/微分/
  前回指令/calAcc だけリセットする。
- **ADS/FOV/感度キー切替でも down 継続**: `autoAimPauseOnAds` を明示 ON にした場合のみ従来通り解放し、既定では
  FOV/サイト/射撃・左射撃キー等の感度キー切替でも同じ touch を保持して 150ms settle 後に新しいキー/バケットへ切替える
  （updateAutoAim の `sensitivity-change` 即 release は pauseOnAds 明示時のみに限定）。
- **no-target grace**: `autoAimNoTargetGraceMs`（slider 0–2000、既定 **500ms**、0=即解放）。ターゲットが一時的に
  円外/消失/死亡等で候補が無くなっても、down 中なら grace の間は **down を保持**して move を送らず待機する
  （`pausedReason:"no_target_grace"`, `noTargetGraceActive:true`, `noTargetGraceRemainingMs`）。grace 内に有効候補が
  戻ればそのまま同じ touch（同じ base/offset/downDiag）で追従再開。grace 超過で `touch.up`（`lastReleaseReason:"no-target"`）、
  `pausedReason:"out_of_circle"`/`"no_target"`、残留 0。再有効化時は新しい down から追従を開始する。
  0 を設定すると従来の即解放。
- **recenter は境界超過時のみ**: `autoAimMaxDragPt` 既定 120（20–160）と中央安全域の組み合わせで最大限使い、
  ±maxDragPt/安全域を出る時だけ `up→base down`。recenter は `recenters/recenterCount`・`releaseCount`・
  `lastReleaseReason:"drag-limit"`・`lastContinuousMs` に記録。シームレス 2 本指 handoff は HID 2 本指検証待ちのため
  未採用（§2 参照）。
- **status カウンタ**: `touchDown`, `continuousMs`（現在の連続保持時間）, `lastContinuousMs`, `downCount` (=`downs`),
  `recenterCount` (=`recenters`), `releaseCount`, `lastReleaseReason`, `downs/ups/moves`, `downDiag`,
  `noTargetGraceMs/Active/RemainingMs`。実機で「何 tick 保持し続け、何回作り直したか」を確認できる。
- **release 理由**: `ui_open` / `engine-not-ready` / `camera-invalid` / `disabled` / `switch-off` / `config-change` /
  `drag-limit`（recenter）/ `no-target`（grace 超過）/ `move-failed` / `no-progress` / `config` / `demo` 等。
  `max-hold` / `deadzone-idle` / `manual-cycle` / `manual-clear` による定期・切替 release は行わない
  （`manual_clear` は 500ms のターゲット抑制中も down を保持し、同じ touch で再開する）。
- **id6 限定の解放手順（v1.1.23）**: `autoAimReleaseTouch(reason)` は現在位置 `(autoAim.curX, autoAim.curY)` と
  `{id:6}` で `touch.up` を呼ぶ（`lastUpAt`/`lastUpOk` 記録）。up が失敗した場合のみ `touch.cancel({id:6})` を
  1 回呼ぶ（`lastCancelAt`/`lastCancelOk` 記録）。**`touch.cancel({})` / `{all:true}` は絶対に呼ばない**
  （`autoAimTouchCall` が cancel の id を fingerId 6 に強制し、id 未指定/all はエラーで拒否する）。
  両方失敗したら `touchDown:false`・`ups/releaseCount` 更新・`lastError` に `touch.up: ... / touch.cancel: ...` を記録し、
  次回 down を 300ms 遅らせ（クールダウン）、残骸の解放は native Script/TouchInject の所有者解放・cleanup に任せる。
  `cancelAllCount` は常に 0。recenter の up も同じ `{id:6}` + 現在座標で行い、失敗時は id6 限定の release 経路へ入る。
- **up/cancel の引数と native 転送**: Script.m の JS wrapper は `touch.up(x,y,opts)` / `touch.cancel(opts)` の opts を
  保持し、native `script_touch_opts` が `opts.id`（無ければ `finger`/`fingerId`）を読み `touchinject_phase("up"|"cancel",
  ..., finger, ...)` へ渡す。`touch.cancel({id:6})` は finger 6 のみを cancel し、id 未指定の `cancel` だけが
  `touchinject_cancel_all` に落ちる（AutoAim は id 未指定 cancel を呼ばない）。up の座標は upright logical points。
  host tests で up の `id===6`・座標有限・safe rect 内、cancel が必ず `{id:6}`（空 opts/all なし）、
  up 失敗→cancel id6 成功、up+cancel 失敗→cancel-all なし・ローカル解放・クールダウン・再 down 抑止を検証する。

## 8. 感度・ゲイン式

```
g_yaw_mag(rad/pt)   = k_yaw100   * (sensitivity/100) * bucket.scaleYaw
g_pitch_mag(rad/pt) = k_pitch100 * (sensitivity/100) * bucket.scalePitch
g_yaw = signX*g_yaw_mag, g_pitch = signY*g_pitch_mag   # signX=-1, signY=-1
```
- `k_yaw100=6.173e-3 rad/pt`（100% 換算 0.3536°/pt）、`k_pitch100=2.25e-3 rad/pt`（暫定、online 校正で更新）。
  角度誤差→指令角度→px 変換は現在の signed gain で行う。校正受理は 110ms 窓・斜め両軸・符号反転修正で改善。

## 9. native `touch` JS API / finger id

- `touch.available/down/move/up/cancel/tap/status/physicalActive/physicalStatus`。座標は upright logical points。
  `opts {id:0..7, api, space, all}`。TouchInject 安全経路（iohid_local/iohid_sb、bks 拒否）、エラー `{ok:false,error}`、
  finger 所有権を停止/リロード/OFF/終了で解放。
- 予約 finger ID: **0/5=TapSpam 系、6=AutoAim、7=extra**（native の `reservedIds` で確認可能）。AutoAim は id **6** を使用し、
  `espStatus().autoAim.touchFingerId` / `fingerId` を表示。物理指と合成指は ID で分離される（cuttlefish が HID マルチタッチを
  修正・検証中）。物理指押下中も AutoAim は id6 の合成ドラッグを継続する。
- `touch.physicalActive()` / `touch.physicalStatus()` / `touch.status()` の physical フィールドを status 診断に使う。
- **up/cancel の id と cancel-all の区別**: `touch.cancel(opts)` は `opts.id` が 0..7 ならその finger だけを
  `touchinject_phase("cancel", ..., finger, ...)` で解放し、`opts.id` 未指定または `{all:true}` の時だけ
  `touchinject_cancel_all` を呼ぶ。AutoAim は `{id:6}` 付きのみを呼び、`autoAimTouchCall` のガードで
  cancel-all を構造的に禁止している（`cancelAllCount:0`）。up も `{id:6}` + 現在座標を渡す。

## 10. prefs（Tweaks UI / package.json）

**セクション構成（v1.1.28、package.json order＝Tweaks UI 表示順）**: 12 セクション・59 設定キー（v1.1.25 の 57 + `labelBackdrop` + `autoAimPreset`）・NOTE 12（見出し行）。
連続 NOTE 区切りなし（各 NOTE の直後に対応する設定が1件以上続く）。共通 PrefsUI（v1.1.28）が NOTE の
`【...】` 見出しを実際のセクション見出しとして表示し、長い説明は先頭 1 文だけ表示して
「詳しい説明を見る」で全文を開けるようにした（旧 UI は全 NOTE をフッターに連結していた）。

| # | セクション見出し | 設定キー（表示順） |
|---|---|---|
| 1 | 【基本表示】（概要を統合） | rotation, boxStyle, showBox, showSnapline, lineWidth, snaplineWidth, showHeadMarker, headFill, headColor, showBones, showHpBar, showNames, showDistance, distanceTopN, labelBackdrop |
| 2 | 【描画対象・フィルタ】 | showTeam, hideBots, maxEntities, maxDistance |
| 3 | 【カラー・チームパレット】 | useTeamPalette, enemyColor, teammateColor, botColor, palette |
| 4 | 【ステータス表示】 | showStats, showBreakdown, statsPosition, showProgress |
| 5 | 【パフォーマンス・更新】 | renderFps, updateHz, predictionMs |
| 6 | 【可視チェック】（独立・将来 visibleColor/occludedColor 用） | visibleCheck |
| 7 | 【オートエイム — 基本】 | autoAim, autoAimPreset, autoAimRadius, autoAimShowCircle, autoAimColor, autoAimLockColor, autoAimTargetPoint, autoAimIncludeBots, autoAimIncludeDowned |
| 8 | 【オートエイム — 追従・強さ】 | autoAimMaxStepPx, autoAimMaxAngularStepDeg, autoAimDeadzonePt, autoAimStickyPx, autoAimNoTargetGraceMs, autoAimPauseOnUi, autoAimPauseOnAds, autoAimUserOverrideMs |
| 9 | 【オートエイム — ドラッグ範囲】 | autoAimDragX, autoAimDragY, autoAimMaxDragPt |
| 10 | 【オートエイム — 弾道偏差（リード）】 | autoAimLead, autoAimBulletSpeed, autoAimLeadMaxMs, autoAimGravity |
| 11 | 【キャプチャ保護】 | captureProtection, captureProtectionMethod |
| 12 | 【開発・デバッグ】 | demo |

AutoAim・可視・キャプチャ・スナップライン関連の主な設定（全 59 キーのうち）:

| key | 型 / 範囲 | 既定 | 説明 |
|---|---|---|---|
| `autoAim` | switch | false | オートエイム既定 OFF |
| `autoAimPreset` | choice カスタム/控えめ/標準/強め | カスタム | **おすすめプリセット（v1.1.27〜）**。選ぶと下表の調整キーを `setPref` で一括設定。個別スライダーを動かすと自動でカスタムに戻る |
| `autoAimRadius` | slider 30–400 | 140 | 中心円の半径 (pt) |
| `autoAimShowCircle` | switch | true | 円表示 |
| `autoAimTargetPoint` | choice 頭/胴体 | 頭 | 狙う部位 |
| `autoAimIncludeBots` | switch | true | ボットを含む |
| `autoAimIncludeDowned` | switch | false | ダウンも狙う |
| `autoAimMaxStepPx` | slider 4–80 | **8** | **1tick の最大移動量 (pt)。小さいほど人間の操作が優先され、大きいほど吸い付きが強くなる。絶対上限（斜めは hypot で clamp）** |
| `autoAimDeadzonePt` | slider 1–30 | 6 | px デッドゾーン（角度 0.5° と AND） |
| `autoAimMaxAngularStepDeg` | slider 0.2–5.0 | 1.5 | 1tick の最大角度移動量（°、絶対上限） |
| `autoAimDragX` | slider 0.35–0.65 | 0.50 | 開始位置X（中央安全域、旧0.62は個別移行） |
| `autoAimDragY` | slider 0.30–0.70 | 0.50 | 開始位置Y（中央安全域、旧0.42は個別移行） |
| `autoAimMaxDragPt` | slider 20–160 | **120** | base からの最大移動量 (pt)・recenter 境界（中央安全域内で最大利用） |
| `autoAimNoTargetGraceMs` | slider 0–2000 | **500** | ターゲット一時消失時に down を保持する時間 (ms, 0=即解放) |
| `autoAimStickyPx` | slider 0–60 | **0** | 切替ヒステリシス（0=毎tick最寄り再選択） |
| `autoAimPauseOnUi` | switch | true | UI 表示中は停止・円非表示 |
| `autoAimPauseOnAds` | switch | false | ON で ADS/FOV 切替時に停止（OFF=150ms 後に継続） |
| `autoAimUserOverrideMs` | slider 0–2000 | **0** | 任意: 旧ユーザー視点操作で休止 (ms, 0=OFF 既定)。>0 の時のみカメラ差分 anomaly で pause/release |
| `autoAimLead` | switch | true | 弾道リード有効 |
| `autoAimBulletSpeed` | slider 100–2000 | 800 | 弾速 (m/s)・フック未接続時の値 |
| `autoAimLeadMaxMs` | slider 100–3000 | 1200 | リード最大時間（実効上限 1500ms） |
| `autoAimGravity` | slider 0–20 | 0 | 重力落下補正 m/s²（0=OFF） |
| `autoAimColor` / `autoAimLockColor` | text | #00E5FF / #FFD60A | 円の通常/ロック色 |
| `visibleCheck` | switch | true | 可視チェック（oracle 利用可能時のみ hidden/unknown 除外） |
| `snaplineWidth` | slider 0.25–10 (step 0.25) | **1.0** | スナップライン専用の太さ。`lineWidth`（枠/ボーン/頭/円）とは独立。極端値は 0.25–10 に clamp |

**おすすめプリセット（`autoAimPreset`、v1.1.27〜）**: 既存の安全上限（1tick 最大移動 **8pt**・最大角度 **1.5°**）は
どのプリセットでも超えない。既定 `カスタム` は既存の全既定値・挙動を一切変更しない。適用対象は
半径・最大移動量・最大角度・デッドゾーン・切替ヒステリシス・消失保持・最大ドラッグ量の 7 キーで、
`autoAim` の ON/OFF・部位・リード・色などは変更しない。

| プリセット | 半径 | 最大移動 | 最大角度 | デッドゾーン | ヒステリシス | 消失保持 | 最大ドラッグ | 向き |
|---|---|---|---|---|---|---|---|---|
| 控えめ | 110pt | 5pt | 1.0° | 8pt | 8pt | 350ms | 100pt | 人間の操作を優先。吸い付きは控えめ |
| 標準 | 140pt | 8pt | 1.5° | 6pt | 0pt | 500ms | 120pt | 既存既定値と同じバランス |
| 強め | 180pt | 8pt | 1.5° | 4pt | 0pt | 800ms | 150pt | 円を広げ、反応を速く、保持を長く（移動上限は据え置き） |

実装: `AUTO_AIM_PRESETS` / `autoAimHandlePresetOnPrefs`（`onPrefs` で選択を検出して `setPref`、手動変更を検出したら
`autoAimPreset` を `カスタム` に戻す）/ `autoAimApplyPreset(name)`。`espStatus().autoAim.preset` と
`espStatus().config.autoAimPreset` で現在値を確認できる。

**ゲーム内フィードバック（v1.1.27〜）**:
- ロック中は円が `autoAimLockColor`（既定黄）になるのに加え、実際の狙点（リード後 `aimWorld` の投影、無効時は
  候補の狙点）にロック色の小さなリング（r=9pt, lw=1.5）＋中心ドット（r=1.6pt, fill）を描画する
  （`autoAimLockMarkerOps`）。
- `showStats` 有効時、AutoAim ON のときだけステータス行に ` | AIM ロック中` / ` | AIM 待機` /
  ` | AIM 休止(UI表示中)` / ` | AIM 休止(エンジン待ち)` / ` | AIM 休止(カメラ待ち)` / ` | AIM 休止(タッチ不可)` /
  ` | AIM ADS待機` / ` | AIM 操作中` / ` | AIM ターゲット待ち` 等を表示する（AutoAim OFF 時は従来と同じ行）。
- `autoAimStatusLabel()` を補助グローバルとして公開（テスト・診断用）。

**スナップライン**: 開始点は画面上端中央 `(LW/2, 0)`、終点は対象の頭側。`headPoint` が有効なら
ヘッドマーカーと同じ clamp（`hr=clamp(h*0.072,2.2,14)`、幅補正 `min(h*0.072,w*0.42)`、`x∈[l-hr,r+hr]`、
`y∈[t-hr,t+h*0.5]`）を適用した頭位置、無効/未解決なら枠上端中央 `(cx, b.t)`。`b.b`（足側）には絶対に接続しない。
色/alpha は従来の距離フェード・base 色（`rgba(base, 0.30*alpha)`）を維持し、`lw` は `snaplineWidth` を直接使用する。

NOTE 見出しは 【基本表示】/【描画対象・フィルタ】/【カラー・チームパレット】/【ステータス表示】/【パフォーマンス・更新】/
【可視チェック】/【オートエイム — 基本】/【オートエイム — 追従・強さ】/【オートエイム — ドラッグ範囲】/
【オートエイム — 弾道偏差（リード）】/【キャプチャ保護】/【開発・デバッグ】の 12 個。
AutoAim NOTE には「1tickあたりの最大移動量。小さいほど人間の操作が優先され、大きいほど吸い付きが強くなる」、
8pt/1.5°絶対上限、連続ドラッグ（max-hold/deadzone-idle 廃止）、grace 500ms、id6限定 up/cancel（cancel-all不使用）、
リード（弾速pref/leadMax/重力）、可視チェック、ダウン対象などを明記。
設定合計 **59**、NOTE **12**（prefs エントリ合計 71）。`espStatus().config` に全項目を出す。

## 11. `espStatus().autoAim` 診断（主な追加）

`paused`, `pauseReason`, `autoAimPausedReason`, `uiOpen`, `uiKnown`, `uiSource`, `uiFields`, `pauseOnUi`, `pauseOnAds`,
`userOverrideEnabled`, `overrideEnabled`, `userOverrideActive`, `userOverrideRemainingMs`, `userOverrideCount`, `lastOverrideAt`,
`overrideReason`, `overrideExpected`, `overrideMeasured`, `overrideCheck`,
`physicalActive`, `physicalTouchDetected`, `physicalTouchCount`, `physicalFingerIds`, `physicalDetect`, `physicalSource`, `physicalLastActiveAt`, `physicalCooldownRemainingMs`（常に0）,
`adsSettling`, `adsSettleRemainingMs`, `fovChangeCount`, `adsSince`, `adsSightSource`, `adsSight`,
`stickyPx`, `stickyHeld`, `switchReason`, `targetSwitchCount`, `manualCycleCount`, `manualClearCount`, `manualExcludeId`, `manualExcludeRemainingMs`, `manualClearRemainingMs`,
`touchFingerId`, `fingerId`, `touchDown`, `moves`, `downs`, `ups`, `failures`, `lastReleaseReason`,
`lastUpAt`, `lastCancelAt`, `lastUpOk`, `lastCancelOk`, `lastUpId`, `lastCancelId`, `cancelAllCount`（常に 0）,
`continuousMs`, `lastContinuousMs`, `downCount`, `recenterCount`, `releaseCount`, `noTargetGraceMs`, `noTargetGraceActive`, `noTargetGraceRemainingMs`,
`dragBase`, `dragPos`, `dragOffset`, `dragPointBase`, `dragPoint`, `maxDragPt`, `recenters`, `lastRecenterAt`, `safeRect`, `dragLimit`,
`downDiag {at,x,y,baseX,baseY,firstMoveAt,movePx,expectedDeg,measuredDeg,anomaly,reason}`,
`usesPredictedWorld`, `baseWorldSource`, `lead {...}`,
`maxStepPx`（既定8）, `lastCmdPx`, `lastCmdMagPx`, `lastAngularCmdDeg`, `maxAngularStepDeg`（1.5）,
`overshootCount`, `signFlips`, `settleMs`, `rawVsPredCam`, `calibAccepted`, `calibRejected`, `errEmaYawDeg`, `errEmaPitchDeg`, `zeroResponseTicks`, `zeroBoost`, `ctrlScale`, `noProgressCount`, `noProgressBackoffRemainingMs`, `lastCamStepDeg`,
`target {id,type,kind,part,distCenter,screen,world,baseWorld,depth,dist,visible,alive,downed,isDying,onScreen,worldSource,predActive,predWorldUsed}`,
`candidatesValid/Visible/ExcludedHidden/ExcludedUnknown/ExcludedDead/ExcludedDowned/ExcludedTeam/ExcludedBot/ExcludedManual`,
既存の感度/校正/FOV/タッチ系。補助グローバル: `autoAimStatus`, `autoAimPickTarget`, `autoAimPlanDrag`, `autoAimControlStep/Plan`,
`autoAimComputeLead`, `autoAimWeaponBulletSpeed`, `autoAimOverrideAnomaly`, `autoAimCalSample`, `autoAimResetCalibration/PI`,
`autoAimSetFovMap`, `autoAimSetInputState`, `autoAimCycleTarget`, `autoAimClearTarget`, `autoAimApplyPreset`,
`autoAimPresetNames`, `autoAimStatusLabel`, `autoAimLockMarkerOps`, `aimEntityVisible/Dead/Downed`, `touch.*`。
`preset`（`autoAim.preset`）は現在の `autoAimPreset`（カスタム/控えめ/標準/強め）。

## 12. 実機検証手順（Breaker / オーナー）

前提: v1.1.23 JS を `script_load` または Sources / esp-repo で更新（native は v1.1.18+ の touch bridge、physical 診断は
cuttlefish input fixes の IPA が必要）。射撃場、AutoAim 初期 OFF、MCP は実機担当者のみ。実機 MCP はワーカーからは触らない。

1. `espStatus().config` の既定: `autoAimMaxStepPx=8`（範囲4–80）、`autoAimMaxAngularStepDeg=1.5`、`autoAimStickyPx=0`、
   `autoAimUserOverrideMs=0`、`autoAimPauseOnUi=true`、`autoAimPauseOnAds=false`、`autoAimDragX/Y=0.50/0.50`、
   `autoAimMaxDragPt=120`、`autoAimNoTargetGraceMs=500`、`autoAimLead=true`、`autoAimBulletSpeed=800`。旧保存 prefs の X=0.62 / Y=0.42 は個別に 0.50 へ
   移行・保存され、`dragBase` が中央 (0.50W,0.50H) になること。`autoAim.touchFingerId===6`。
1a. **おすすめプリセット（v1.1.27〜）**: Tweaks → Knives Out ESP → オートエイム — 基本で
   `おすすめプリセット` を「控えめ」→ 半径 110 / 5pt / 1.0° / deadzone 8 / sticky 8 / grace 350 / maxDrag 100 に変化し、
   `autoAim.preset==="控えめ"`。次にスライダーを 1 つ動かすと `autoAimPreset` が自動で「カスタム」に戻る。
   「強め」でも `maxStepPx<=8`・`maxAngularStepDeg<=1.5` を超えないこと。ゲーム内ではロック中に狙点の小さなリング、
   ステータス行に `AIM ロック中` 等、UI 表示中は `AIM 休止(UI表示中)` が出ること。
1b. **連続ドラッグ（v1.1.22）**:
   - AutoAim ON でボットを追従させ、デッドゾーン静止のまま 3 秒以上待つ → `touchDown:true` を維持し、
     `downs/downCount` と `ups/releaseCount` が増えない（`max-hold`/`deadzone-idle` の定期 release なし）。
     `continuousMs` が 3000 以上、`lastReleaseReason` が空のままであること。
   - ターゲット切替（複数ボットで自然切替/`autoAimCycleTarget()`/`autoAimClearTarget()`）、ADS/FOV/スコープ切替、
     射撃感度キー切替（`autoAimSetInputState({firing:true/false})`）をまたいでも `downCount` が増えず、同じ
     `downDiag.at`・`dragBase` のまま move だけ継続すること（`autoAimPauseOnAds:true` を明示した場合のみ従来の解放）。
   - ターゲットを一時的に円外へ出す（物理/合成カメラ回転や遮蔽）→ 500ms 未満なら `target:null` でも `touchDown:true`、
     `pausedReason:"no_target_grace"`、`noTargetGraceRemainingMs` が減少し、`downCount` 不変。カメラを戻すと同じ touch・
     同じ `downDiag.at` で追従再開。500ms 超過で `touch.up`（`lastReleaseReason:"no-target"`、`downFingers` 空）→
     候補が戻ると新しい down で再開（`downCount` +1）。`autoAimNoTargetGraceMs:0` では即解放。
   - `autoAimMaxDragPt=120` で通常追従中は recenter が頻発しないこと。`recenterCount/recenters`、`releaseCount`、
     `lastReleaseReason:"drag-limit"`、`continuousMs`、`downDiag` を確認。`autoAimMaxDragPt=20` 等に下げると
     recenter が発生し、その時だけ down が作り直される（安全域/±maxDragPt を出ない）。
1c. **id6 限定解放 / cancel-all 不使用（v1.1.23）**:
   - AutoAim 追従中に物理射撃ボタン/移動パッドを押したまま、UI pause・AutoAim OFF・no-target grace 超過などで
     安全解放させる。`espStatus().autoAim` で `lastUpAt` 更新、`lastReleaseReason`（`ui_open`/`disabled`/`no-target` 等）、
     `cancelAllCount:0` を確認。up 成功率が高ければ `lastCancelAt` は 0 のまま（up 失敗時のみ id6 cancel が走り
     `lastCancelOk:true`）。`lastUpId/lastCancelId` は常に 6。
   - `touch.status().downFingers` から id6 だけが消え、物理 finger / 他合成 finger は残って物理射撃・移動・視点が継続する
     こと（`physicalActive`/`physicalFingerIds` が解放前後で維持）。cancel-all イベントが発生しないこと
     （必要なら log.level debug で `touchinject` ログ、`touch.status().counts`、`cancelAllCount` を確認）。
   - host tests で up 失敗→`cancel({id:6})` 成功、up+cancel 失敗→cancel-all なし・ローカル `touchDown:false`・300ms
     クールダウン（即再 down しない）・`touch.backoff`、up 座標が現在位置かつ safe rect 内・id6、全 up/cancel ログが
     id6 のみであることを検証済み。実機で up 失敗を意図的に起こす必要はない（native cleanup は Script/TouchInject が担当）。
2. **エイム操作中も止めない（最重要）**:
   - AutoAim ON でボットを追従させたまま、物理指で射撃ボタン長押し → AutoAim は `touchDown` を維持し `pausedReason` が
     `physical_touch` / `physical_cooldown` / `user_override` にならず、ターゲット/円/追従が継続すること。
   - 物理移動パッド操作中、ADS 物理押し中も同様に停止しないこと（`pauseReason` は空/'settled'/'ads_settling' 等のみ）。
   - 物理指で素早く視点ドラッグ（数百 px/s）→ AutoAim は止まらず小さい追従を続けるが、人間のドラッグが上回って
     画面中心の敵が変わり、毎 tick 再選択で新しい最寄り候補へ自然に切替（`switchReason:"closer_center"` 等、
     `targetSwitchCount` 増加）。`userOverrideActive:false`、`userOverrideCount:0`、`overrideEnabled:false`。
   - 各 tick の `lastCmdMagPx <= maxStepPx (8)`、`|lastAngularCmdDeg| <= maxAngularStepDeg (1.5)`、`|lastCmdPx|` が上限内。
     角度/px 上限を 4–80 / 0.2–5 に変えて、上限が効くことを確認（強くすると吸い付き、弱くすると人間優先）。
   - 旧挙動が必要な場合のみ `autoAimUserOverrideMs` を 300 等に設定し、物理ドラッグで `pausedReason:"user_override"`、
     `overrideReason`/`overrideExpected`/`overrideMeasured`、解放→300ms 後再ロックを確認（既定 0 では発生しない）。
3. 物理診断: 物理指押下中の `espStatus().autoAim` で `physicalActive`, `physicalTouchDetected`, `physicalTouchCount`,
   `physicalFingerIds`, `physicalDetect.source/hidMonitor.events/enqueueHook.events`, `physicalSource` を確認。
   全て 0 のままなら native 物理検知が不発（cuttlefish へ `touch.physicalStatus()` と併せて報告）。合成 finger 6 と
   物理 finger の同時操作でカメラが正しく回るか（HID マルチタッチ修正）も確認する。
4. 安全解放: 射撃場でターゲットを円外へ出す/死亡/ダウン（includeDowned=false 時）/可視除外/UI（インベントリ等）表示/
   AutoAim OFF/`touch.move` 失敗/無進捗（UI に吸われる等）で即 `touch.up`、`pausedReason`（`out_of_circle`/`dead`/`downed`/
   `invisible`/`ui_open`/`disabled`/`touch_failed`/`no_progress` 等。ターゲット消失系は既定 500ms grace 超過後）、
   `touch.status().downFingers` に finger6 が残留しないこと。
   no-progress は 160ms 無応答で 500ms バックオフ（`noProgressCount/RemainingMs`）。
5. 安全ドラッグ: `dragBase` 中央、`dragPos` が `dragLimit`/`safeRect` 内、`recenterCount` で up→base down、移動パッド/終了ボタン/
   端/遮断枠/ボタンに届かない。`downDiag` で down 開始位置と最初のカメラ実測/期待回転を確認。連続保持中は
   `continuousMs` が増え続け、`downCount` が増えないことを確認。
6. 切替/操作: 複数ボットで sticky 0 即切替、`switchReason`、`autoAimCycleTarget()`/`autoAimClearTarget()`、sticky=12 で
   `sticky_hold`。UI pause（`autoAimUiOpen` フック等）で `pausedReason:"ui_open"`・円非表示・解放、閉じると復帰。
7. ADS: ADS/スコープ切替で解放せず 150ms settle 後に継続（`adsSettling` true→false、`sensitivityKey` が
   `sight_sensitivity_2x` 等）。`autoAimPauseOnAds:true` では停止→再ロック。ADS 中の `lead.appliedInAds:true`、
   `lead.adsSight/adsSightSource/bucket` を確認。FOV マップ未設定（`ads-fov-unmapped`）なら射撃場で各サイトの FOV を
   `__aaRawSnap().fov` で測り `autoAimSetFovMap([{key:'2x',fov:<fov>}, ...])` を設定する。移動ボットで `leadM` が距離・速度・
   弾速に応じて変化することを確認（弾速は `autoAimBulletSpeed` を実武器に合わせる）。
8. 制振/リード: 静止ボットで `errorYawDeg/PitchDeg` が ±1° 以内に収束、`lastAngularCmdDeg` が 1.5°/tick 以下、
   `lastCmdMagPx` が 8pt 以下、`calibAccepted` 増加、`overshootCount` が増え続けない。`predictionMs>0` の移動ボットで
   `usesPredictedWorld:true`、`lead` が変化。
9. 終了: AutoAim OFF、`touch_inject status` の残留 0、`touch.status().downFingers` 空。

## 13. ホストテスト・変更ファイル・CI

- host tests（v1.1.25 実装時 local **853 PASS**。v1.1.24 は local 848、v1.1.23 は local 843 / CI 844、v1.1.22 は local 833 / CI 838）: PD 収束シミュレーション（1tick 遅延・response 1.0/0.7）、角度上限/デッドゾーン/符号反転、
  **絶対上限テスト**（大誤差 40° + 積分 + zeroBoost=2 でも hypot ≤ 8px・角度 ≤ 1.5°）、リード式（停止0・等速 v*d/vB・
  距離/弾速/上限/重力/テレポート/速度 clamp/二重加算なし/武器フック）、sticky 0 即切替・sticky>0 境界・
  死亡/ダウン/不可視/円外/manual 理由、安全ドラッグ base 中央/旧既定のX/Y個別移行+setPref保存/クランプ/recenter、
  UI pause、ADS 継続/停止・lead 診断、**物理Active=trueでもpauseせず追従継続（診断）**、**既定 override OFF で
  人間カメラドラッグしても停止せず追従（連続 march テスト）**、**外部カメラ回転で新ターゲットへ自然切替**、
  任意 override (>0) の解放→再ロック、override anomaly の overshoot/逆方向/非指令軸/idle/grace、無進捗ガード/復帰、
  cycle/clear、touch.move 失敗復帰、可視/死亡/ダウン/残留0、既存 TouchGuard/TouchInject/TapSpam。
  **v1.1.22 追加**: 3.6 秒デッドゾーン/追従保持で down/up/recenter 回数が増えない（1 touch 継続・`continuousMs>=3500`）、
  ターゲット自然切替/ADS 切替/射撃感度キー切替で down/up 回数不変・同じ touch/base/downDiag、no-target grace（500ms 内は
  down 保持→同じ touch 再開、超過で up→再 down、`lastReleaseReason:"no-target"`）、recenter カウンタ
  （`recenterCount/releaseCount/lastContinuousMs`）、既定 `autoAimMaxDragPt=120`/`autoAimNoTargetGraceMs=500` と
  dragLimit が中央安全域を最大利用、NOTE に連続ドラッグ/grace/120pt を明記。
  **v1.1.23 追加**: AutoAim の cancel-all フォールバック禁止（id6 cancel ガード）、up成功時 id6+現在座標・cancelなし・
  physicalActive 維持、up失敗→cancel `{id:6}` 成功・`lastCancelAt/lastCancelOk`・cancel-allなし、up+cancel失敗→
  ローカル解放・300msクールダウンで即再downなし・`lastError` 記録・cancel-allなし、全 up/cancel ログが id6 のみ・
  `cancelAllCount:0`、Script.m の up/cancel opts.id 転送と wrapper 保持の静的テスト、NOTE の id6限定/cancel-all禁止。
  **v1.1.24 追加（設定画面整理）**: 56 設定キーが重複なく1回ずつ（default/kind/range/options 不変）、12 セクションの NOTE 見出しと
  設定順序が期待どおり、連続 NOTE 区切りなし・空セクションなし・各セクション設定1件以上、全 setting タイトル日本語かつ一意、
  AutoAim 4 セクション NOTE が 8pt/1.5°/hypot/連続ドラッグ/grace/id6限定/cancel-all不使用/リードを記載、
  可視チェック独立セクション NOTE が oracle 利用可能時のみ除外・フォールバック・AutoAim連携・将来の visibleColor/occludedColor を記載。
  **v1.1.25 追加（スナップライン）**: snapline終点が headPoint（ヘッドマーカーと同 clamp）または box 上端中央 `(cx,b.t)` で
  足 `b.b` にならないこと（pure `snaplineEndPoint` + memory実シーン）、headPointなし/不正時は上端中央、headPointあり時は
  headPoint 終点、開始点は常に上端中央のまま、色/alphaフェード不変、`snaplineWidth` 変更で snapline lw のみ変化
  （corners/poly/head circle lw 不変）、`lineWidth` 変更で snapline lw 不変、clamp 0.1→0.25 / 99→10、
  default 1.0 / loadConfig pref 3.5 / 99→10 / espSetConfig・espStatus、基本表示欄で lineWidth 直後・NOTE説明。
- 変更: `source/tweaks/KnivesESP/tweak.js`, `package.json`（1.1.25・prefs 57設定+12NOTE=69エントリ）, `jinsb/default_source.json`, `esp-repo`,
  `tools/test_knivesesp.js`, `tools/test_knivesesp_mem.js`, `AUTOAIM.md`, `AUTOAIM_RESEARCH.md`, `.github/workflows/mcp-overlay.yml`。
  native 変更なし（v1.1.18+ の touch JS API、cuttlefish input fixes の physical API を利用）。
- **CI**: GitHub Actions run `53184037879`（https://github.com/shafuneko/jinsb/actions/runs/53184037879, `mcp-overlay-build`, commit `e542703` = AutoAim v1.1.21 `50a58af` + origin/esp `cf4d6db`〔BULLETSPEED investigation / native physical touch detection fix `e967d9a` 含む〕）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
- **CI（v1.1.22）**: GitHub Actions run `53258407524`（https://github.com/shafuneko/jinsb/actions/runs/53258407524, `mcp-overlay-build`, **workflow_dispatch**, commit `b3956f9` = AutoAim v1.1.22 `0f718c7` + origin/esp `9841ab5`〔`08d4ced` 物理+合成 HID マルチタッチ修正、`ef01237` BulletSpeed v2 helper 含む〕）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
  （push イベントの workflow run が表示されなかったため、同じ commit に対して workflow_dispatch で実行した。）
- **host tests**: **838 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`。v1.1.22 の連続保持/ターゲット切替/ADS/感度キー/grace/recenter テスト、v1.1.21 の絶対上限・人間優先・物理非停止、既存 AutoAim/TouchInject/TapSpam/ESP/Bulletspeed helper テストを含む）。
- **Release**: `mcp-overlay-latest` 更新（2027-01-02T06:15:28Z）。IPA **4,538,111 bytes** / SHA256 **`8475bd85b236b316a92ff51e514f4b4e1f4a72c6b20a8bd9e8b1fc269b054fdc`**、generated-tweaks **740,687 bytes**。native には `08d4ced`（物理+合成 HID マルチタッチ修正: 合成 hand collection 99/0x100・active-finger snapshot・dispatch diagnostics）、`9841ab5`（物理イベント senderID/service 診断）、`ef01237`（BulletSpeed v2 helper）を同梱。
- **CI（v1.1.23）**: GitHub Actions run `53259485541`（https://github.com/shafuneko/jinsb/actions/runs/53259485541, `mcp-overlay-build`, push, commit `58af771` = AutoAim v1.1.23 `1616009` + origin/esp `5f87350`〔TouchInject assembly sync〕）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
- **host tests**: **844 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`。v1.1.23 の id6限定 up/cancel・cancel-all禁止・失敗時ローカル解放/クールダウン・Script.m 引数転送テスト、v1.1.22 連続ドラッグ、v1.1.21 人間優先、既存 AutoAim/TouchInject/TapSpam/ESP テストを含む）。
- **Release**: `mcp-overlay-latest` 更新（2027-01-02T06:24:37Z）。IPA **4,538,486 bytes** / SHA256 **`67c8dba4565b6c9d1f77f030d6e540fa840b52e393a4bff0bd758fdc67e76aa1`**、generated-tweaks **740,684 bytes**。
- **CI / Release（v1.1.23 + native up/cancel isolation 合流）**: run `53260030088`（https://github.com/shafuneko/jinsb/actions/runs/53260030088, commit `fc22ef8` = AutoAim v1.1.23 `1616009` + cuttlefish `cf4d13d`/`fba8038`: synthetic up mask Touch(2)/parent Range/Touch=1, active-only cancel_all, Script owned-only cancel, TapSpam per-finger id5）**success**、host tests **846 PASS / 0 FAIL**。`mcp-overlay-latest` 更新: IPA **4,538,952 bytes** / SHA256 **`4ef04e4b8224bc8e1398f748e86f234be6a912742f4cbebf10788cf44a228c2c`**、generated-tweaks 741,407 bytes。Breaker は物理射撃保持中の合成 id6 down→(moveなし)→up で物理射撃継続・カメラ不変、down→move→up→再down で yaw>15° と物理継続、`touch.status().dispatch.last`（up: mask2/range0/touch0, parent 0x23/1/1）を確認する（TOUCHINJECT.md §2.4.5）。
- **host tests**: **827 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`。v1.1.21 の絶対上限・人間 march・物理診断・既定 OFF override テスト、既存 AutoAim/TouchInject/TapSpam/ESP テストを含む）。
- **Release**: `mcp-overlay-latest` 更新（2027-01-01T19:00:15Z）。IPA **4,527,478 bytes** / SHA256 **`4b87d0e9d508ad7246338a3147b19bb01289dc344868fe3b652e10d50f5464d2`**、generated-tweaks **728,031 bytes**。native には e967d9a（iPhone17/iOS27.2.1 向け物理タッチ検知修正: local IOHID monitor SetMatching/CreateSimpleClient + SpringBoard `IOHIDServiceClientCopyEvent` polling fallback + diagnostics）と cf4d6db（BULLETSPEED 調査ツール/弾速テーブル、JS 未接続）を含む。
  前版 v1.1.20: CI run 53182200600, host 819 PASS, IPA 4,511,588 bytes, SHA256 `51d8d3abc7f7995184eb272fce1ab3a788e1118183230fe730fab73e53403f74`。
  前版 v1.1.19 + native input fixes: CI run 53179250057, host 816 PASS, IPA 4,510,131 bytes, SHA256 `198f66c91e90f55331fdd9a4a9af3c9bae36085727ef23fc68fb5b1e6e07ae12`。
- **CI（v1.1.25 設定画面整理＋スナップライン）**: GitHub Actions run `53262473865`（https://github.com/shafuneko/jinsb/actions/runs/53262473865, `mcp-overlay-build`, push, commit `6e51fa5` = v1.1.25 `18cc99a` + CIのデモ時刻依存テスト修正）**success**。Generate / Host tests / Build / Package / Publish release すべて成功。
- **host tests**: **853 PASS / 0 FAIL**（`ALL KNIVESESP HOST TESTS PASSED`。v1.1.25 の snapline endpoint/headPoint/box上端/足非接続、snaplineWidth default/clamp/独立性/loadConfig/status、12セクション・57キー・連続NOTEなし・空セクションなし・NOTE整合、既存 AutoAim/TouchInject/TapSpam/ESP テストを含む）。
- **Release**: `mcp-overlay-latest` 更新（2027-01-02T06:54:05Z）。IPA **4,540,000 bytes** / SHA256 **`b86eda7f23c0d796a78669d07a632f82ed60421eefe47022bbd074c17bae5eb2`**、generated-tweaks **741,401 bytes**。

**v1.1.27〜追加（AutoAim プリセット + ロック対象リング + AIM 状態表示 / finback の v1.1.26 ESP ビジュアル刷新 + oyster の v1.1.28 協調スケジューラと合流）**:
- host tests（ローカル、全マージ・生成 assembly 同期後）: `node tools/test_knivesesp.js` **915 PASS / 0 FAIL**（AutoAim プリセット
  控えめ/標準/強め の値・8pt/1.5° 上限維持・`onPrefs` 適用・手動変更でカスタム復帰・ロック対象リング/ドット・
  `AIM ロック中` ステータス行・メモリフィクスチャでのロック対象強調、PrefsUI NOTE セクション/折りたたみ/複数行
  読み取り専用表示、TapSpam サブテキスト/進捗/プリセット/範囲統一、TouchGuard 録画バッジ/日本語状態/開発者詳細、
  TouchInject テストビュー表示/MCP cancel 文言、Log タブ MCP コピー、finback の ESP ビジュアル/`labelBackdrop`/
  レチクル/ラベルクラスタ/ESP_STYLE テストを含む）。
- 変更: `source/tweaks/KnivesESP/{tweak.js,package.json}`（v1.1.28、59 キー）、`esp-repo/packages/com.34306.knivesesp-1.1.28.json`、
  `jinsb/default_source.json`、`jinsb/PrefsUI.m`、`tools/test_knivesesp.js` / `test_knivesesp_mem.js`、`AUTOAIM.md`、
  `UX_REVIEW.md`。既存の AutoAim 制御（8pt/1.5°上限、連続ドラッグ、id6 限定解放、リード、可視/死亡/ダウン除外）は不変。
- **CI / Release**: GitHub Actions run `53266350697`（commit `e248fde`, push `esp`）**success**、CI host tests **915 PASS / 0 FAIL**。
  Release `mcp-overlay-latest`: IPA **4,589,816 bytes** / SHA256 **`3217aed45d12dd5289dd4f552dc885327a5ad0fbc2e4706e7b035bed4a7d96db`**、
  generated-tweaks **750,329 bytes**（詳細は UX_REVIEW.md §7.4）。

## 14. 未検証・留意点

- **物理 + 合成 HID マルチタッチ**: 合成 2 本（id0+id6）は実機で正常確認済み。物理指 + 合成指の同時配送は cuttlefish が
  native 修正済み（TOUCHINJECT.md §2.3.7 + §2.4: local monitor SetMatching/CreateSimpleClient + SpringBoard servicePoll +
  synthetic hand collection 99/0x100 全アクティブ子スナップショット）。実機 v1.1.19 で events=0 だったため v1.1.21 は
  停止判断に使わず status 診断のみ。物理指 + 合成 finger の同時マルチタッチは §2.4 の hand collection 分離で修正し、
  Breaker が新 IPA で `dispatch.last` / `physicalDetect.servicePoll` を確認する。HID 修正後も AutoAim は物理操作中に
  停止しない方針（人間優先は 8px/1.5° の上限で確保）。v1.1.22 は上流 `08d4ced`（物理+合成 HID マルチタッチ修正:
  合成 hand collection 予約 index 99/identity 0x100、active-finger snapshot children、dispatch diagnostics、
  handIndex/handIdentity 上書き）と `9841ab5`（physical senderID/service 診断）を合流済み（本 IPA に同梱）。
- **連続ドラッグ/早期解放の注意**: v1.1.22 で down を保持し続けるため、AutoAim ON 中は finger 6 が合成タッチとして
  残り続ける（例外: 上記 release 理由/UI/OFF/grace 超過/エラー）。実機で `continuousMs/downCount/recenterCount/
  releaseCount/lastReleaseReason/downDiag` を確認し、ゲーム側のタッチ上限や他 UI との干渉がないか確認する。
  no-target grace は既定 500ms。`autoAimNoTargetGraceMs:0` で即解放に戻せる。
- **シームレス recenter**: 2 本指 handoff（新 finger down→旧 finger up）は未実装。理由は §2 の通り、HID 2 本指の
  カメラ合成挙動と安定性が実機未検証のため。通常 up→base down の recenter のみを境界超過時に実行し、既定
  `autoAimMaxDragPt=120` と中央安全域で頻度を最小化した。
- **解放の id6 限定 / 物理非干渉**: v1.1.23 で AutoAim の up は `{id:6}` + 現在座標、up 失敗時は `{id:6}` cancel のみ
  1 回。cancel-all（`touch.cancel({})`）はコード上もガードで禁止し `cancelAllCount` は常に 0。up/cancel が両方失敗した
  場合はローカル解放＋300ms クールダウンで、残留 finger は native Script/TouchInject の所有者/cleanup が解放する。
  実機では安全解放後も物理射撃/移動/視点が継続し、`touch.status().downFingers` に id6 が残らず、他 finger が
  キャンセルされないことを確認する。AutoAim の up が物理指に干渉する仮説への直接対策。
- **UI 状態**: 単一の確定フィールドなし。フック + 候補属性のみ。実機で `uiKnown/uiFields` を確認し、確定フィールドが
  見つかれば `autoAimUiProbe` へ追加する。
- **武器弾速**: JS への取り込みは未実装（フック `autoAimWeaponBulletSpeedProvider` + pref フォールバック 800m/s）。
  上流 cf4d6db で `BULLETSPEED.md` / `tools/weapon_bullet_speed_table.json` / `tools/bulletspeed_probe.js` /
  `tools/bulletspeed_helper.js` が追加済み、v1.1.22 は上流 `ef01237`（v2 helper: prop.cur_weapon_guid/equip_mgr +
  model.weapon_dict/cur_weapon_info、静的テーブル fallback）も合流済み。取り込み時は `autoAimWeaponBulletSpeedProvider` へ接続する。
- **ADS 時 FOV マップ**: 実機 FOV を測って `autoAimSetFovMap` に設定するまで hip キー＋online 校正フォールバック。
- **射撃状態の autoAimSetInputState 接続**は未接続（既定 firing=false）。
- **is_dying の意味**, **VisibleCheck 実体** は未確認/未接続。`autoAimUserOverrideMs` は既定 OFF の任意機能（旧挙動）。
- **1tick 上限の目安**: 70Hz で maxStepPx=8 → 約 560px/s。yaw は角度上限 1.5°/tick により sens85 で約 5px/tick
  （約 350px/s）に制限される。強くしたい場合は maxStepPx / maxAngularStepDeg を上げる。
