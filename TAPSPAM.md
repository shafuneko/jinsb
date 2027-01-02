# TapSpam（長押し連打ボタン）— ボタン長押し中だけボタン下を連打するフローティングボタン

対象: `shafuneko/jinsb` / ブランチ `esp`（作業ブランチ `shafuneko/cuttlefish`、基点 `origin/esp` = `a775014`、必要に応じ最新 `origin/esp` を合流）。
端末: iPad13,4（24B119, iOS 27）/ iPhone 17（iOS 27.2.1）想定。**ワーカーは実機 MCP には触っていない**。
実機確認は Breaker / オーナーが新 IPA で行う（§8）。

関連: [TOUCHINJECT.md](TOUCHINJECT.md) / [TOUCHGUARD.md](TOUCHGUARD.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)

---

## 1. 何が入ったか（ファイル一覧）

| ファイル | 役割 |
|---|---|
| `jinsb/TapSpamCore.h` / `jinsb/TapSpamCore.c` | 移植可能 C コア。設定既定値・clamp（ボタンサイズ 44〜240pt、形、不透明度、長押し時間、基本レート/上限/許容差、tapHold、jitter、ドラッグ閾値、最大継続）、**ボタン形状の当たり判定と範囲内ランダム座標**（円は一様円板、rounded/square は内側形状）、レート帯/上限/ジッターの interval 計算、tapHold の微小変動、**長押し/ドラッグ/連打ステートマシン**、統計（min/max/mean/stddev）。UIKit/Foundation 非依存でホストテストと共用。 |
| `jinsb/TapSpam.h` | public C API 宣言（`tapspam_status/config/set_enabled/reset_position/simulate/cancel`）と仕様説明。 |
| `tweak_sources/TapSpam/TapSpam.m` | 新 compiled tweak **TapSpam**。SpringBoard twin のフローティングボタン（`TapSpamButtonWindow` / `TapSpamButtonView`）、自前タッチ追跡、pass-through の `hitTest`、2ms 連打タイマー＋250ms 幾何更新タイマー、TouchInject 経由の合成タップ、残留ダウン解放、起動時 `touchinject_cancel_all(nil)` クリーンアップ。 |
| `jinsb/TapSpamUI.h` / `jinsb/TapSpamUI.m` | Tweaks → 連打ボタン（TapSpam）専用設定画面（ON/OFF、位置リセット、サイズ/形/不透明度/長押し/レート/上限/許容差/hold/jitter/ドラッグ閾値/最大継続、日本語 NOTE）。 |
| `jinsb/Prefs.m` | `pref.TapSpam.*` スキーマ（上記キー＋NOTE）。 |
| `jinsb/PrefsUI.m` | Tweaks 一覧で `TapSpam` を「連打ボタン（TapSpam）」と表示し `TapSpamPrefsViewController` へ遷移。 |
| `jinsb/TweakRT.m` | `kTweaksOnByDefault` に `TapSpam` を追加（Inject 直後から tweak は有効。**ボタン表示は pref.TapSpam.enabled が ON のときだけ**）。 |
| `jinsb/MCP.m` | MCP ツール **`tapspam`**（status/show/hide/enable/config/center/reset/simulate/cancel）、`jinsb_status.tapspam`。 |
| `.github/workflows/mcp-overlay.yml` | `tools/add_tweak.sh tweak_sources/TapSpam TapSpam`、生成 tweak の tar/artifact に `jinsb/Tweaks/TapSpam`、`check_symbols.py` に TapSpam シンボル追加、`TAPSPAM.md` を paths-ignore とリリースノートに追加。 |
| `tools/test_tapspam_core.c` | C コアのホストテスト（88 チェック: 設定/clamp、レート帯/上限/許容差/ジッター、ランダム座標の形状内・分散・クランプ・サイズ追従・ドラッグ追従、状態機械、統計）。 |
| `tools/test_tapspam.js` | 上記 C テストのコンパイル実行＋ tweak/UI/prefs/MCP/workflow/docs/生成 assembly の静的検証。 |
| `tools/test_knivesesp.js` | `test_tapspam.js` を呼ぶよう追記（CI ホストテスト）。 |
| `tools/test_touchguard.js`, `tools/test_touchinject.js` | `kTweaksOnByDefault` に `TapSpam` を追加した期待文字列へ更新。 |
| `TAPSPAM.md` | 本レポート。 |

> `jinsb.xcodeproj` は `PBXFileSystemSynchronizedRootGroup` なので pbxproj 編集不要。
> `jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s` は CI の `add_tweak.sh` が生成し、artifact / Release の `generated-tweaks.tar.gz` に含まれる（§10 の assembly sync 参照）。

---

## 2. 実装概要

### 2.1 フローティングボタン

- `TapSpamButtonWindow : UIWindow`（windowLevel `UIWindowLevelAlert + 15` = **2015**。TouchGuard 遮断窓 Alert+12=2012、ESP オーバーレイ Alert+5=2005 より上）内に `TapSpamButtonView : UIView` とラベル。
- **表示は `pref.TapSpam.enabled` が ON のときだけ**。既定 OFF（Tweaks のスイッチ ON、MCP `tapspam enable`/`show`、`config {"enabled":true}` で表示）。非表示時はウィンドウ `hidden=YES` で**完全パススルー**。
- 見た目: 半透明の円（既定）/ 角丸 / 四角。サイズ `buttonSizePt`（44〜240pt、既定 **72pt**）。ウィンドウ frame・ビュー frame・当たり判定形状・レイヤー cornerRadius・スパム座標範囲はすべて同じ `buttonSizePt` と `shape` を使う。
  - `circle`: 半径 size/2、`cornerRadius=size/2`。ランダム座標は **円内一様**（`r = (size/2 - pad) * sqrt(u)`, `θ = 2π v`）。
  - `rounded`: 角丸矩形（radius = min(18, size*0.28)）。ランダム座標は角丸の内側形状。
  - `square`: 矩形。ランダム座標は矩形内。
  - 共通の内側パディング `TSP_POINT_EDGE_PAD_PT = 1.5pt` により、座標は**見た目のボタンの完全に内側**に収まる。
- 状態で色とメインラベルが変化: 通常「連打」（青）、押下待機「待機」（オレンジ）、連打中「連打中」（赤橙）、ドラッグ中「移動」（緑）、エラー停止「停止」（灰）。
- **サブテキスト（v1.1.26 UX）**: メインラベルの下に小さな説明ラベルを表示。通常「長押しで連打」、長押し待機中は
  2ms tick で進捗を 5% 刻みに更新して「長押し NN%」（250ms 待ちなら 0→20→…→99%）、連打中「指を離すと停止」、
  ドラッグ中「離して移動」、エラー停止「指を離してね」。更新は進捗が 5% 変わる時だけリモート反映する。
  ボタンサイズに応じてフォントは 8〜12pt に自動調整（44pt でも可読）。
- 既定位置は upright 画面の**右下**（右 24pt / 下 56pt、size により調整）。ドラッグで移動し、離した時に `pref.TapSpam.x/y`（**自然ポートレート座標 pt**）へ保存。MCP `config x,y` / `center` は **upright logical points**（`space:"natural"` も可）で指定し、内部で自然座標へ変換して保存。回転時は保存自然座標から upright を再計算して配置（ボタン・スパム範囲とも追従）。位置リセットで既定右下へ戻す。
- 描画は `rl_when_app_gone(window, @selector(setHidden:), YES)` で jinsb 終了時に非表示。`makeKeyWindow`/`becomeFirstResponder` は呼ばない。旧 SpringBoard の proxy は退役リストに保持し新 SpringBoard へ解放しない。

### 2.2 タッチ状態機械（自前追跡）

`TapSpamButtonView` の `touchesBegan/Moved/Ended/Cancelled` を直接実装（`UILongPressGestureRecognizer` 等は使わない）。`TapSpamCore` の `TspMachine` が状態を持ち、`TspTouchGate`（§2.7）が「保持中は新規タッチを一切受け付けず、元の物理指だけが move/end できる」所有権を管理する:

| 状態 | 意味 |
|---|---|
| `IDLE` | 指が触れていない |
| `WAITING` | 指がボタン上でダウン、`longPressDelayMs`（既定 **250ms**、50〜3000）待機中 |
| `DRAGGING` | 長押し成立前に `dragThresholdPt`（既定 **12pt**、4〜50）を超えて移動 → ボタン移動モード。**連打しない** |
| `SPAMMING` | 長押し成立 → 連打中。**ボタンは動かない**（移動は無視） |
| `SPAM_STOPPED` | `maxHoldMs`（0=無制限、ハード上限 60 秒）到達で連打停止。指が離れるまで待機 |

- **短押し**（長押し時間前に離す）: 何も送らず `IDLE` へ（`shortPresses` カウント）。
- **指を離す / キャンセル**: 即停止。未 up の合成タッチがあれば **必ず cancel/up**（TapSpam finger id 5 のみ。失敗時も `touchinject_cancel_all` は使わず、物理指への波及を避ける）で解放（§2.5）。
- **押しっぱなし中にボタンが動かない**: `SPAMMING` 中の `touchesMoved` は無視。位置・サイズ変更を伴う `config`/pref 変更/無効化は、まずアクティブセッションを安全に中断（未 up を解放）してから適用する。
- 指保持中の `hitTest` は pass-through（§2.3）。短押しで何も起きず、離したら必ず解除・ボタン再表示。

### 2.3 ボタンと合成タッチの競合（pass-through）

- `touchesBegan` で `_Atomic int gPassThrough = 1` を立てる。`TapSpamButtonWindow` と `TapSpamButtonView` の `-hitTest:withEvent:` / `-pointInside:withEvent:` は、pass-through 中は **nil / NO** を返す（ロックフリー: atomic + `shape`/`size` アトミック値 + `tsp_point_in_button` のみ）。
  - 既存の物理指の UITouch は hit-test 済みの `TapSpamButtonView` に紐付いたままなので、`touchesMoved/Ended/Cancelled` は継続して届く。
  - 連打で新規に発生する合成タッチ（TouchInject の down）はボタンウィンドウをすり抜け、下の **TouchGuard 遮断窓（Alert+12）→ ESP パッシブ（Alert+5）→ ゲーム** へ届く。ボタンを射撃ボタンの上に置けば、長押し中はゲームの射撃ボタンが連打される。
- **重要（実機修正済み, §2.7）**: 実機では local twin の `hitTest`/`pointInside` だけでは SpringBoard のタッチ配送経路で合成タップがボタンにヒットする場合があったため、pass-through 中は **SpringBoard 側の remote twin クラスの `-hitTest:withEvent:` / `-pointInside:withEvent:` を `class_replaceMethod` で `sched_yield` (0) に差し替える**（EspDemo/ScriptCanvas と同じ実証済み手法）。解除時に保存した元 IMP を復元する。既存の物理指の UITouch は view に紐付いたままなので長押し/ドラッグ/離すは継続する。
- pass-through は指を離す/キャンセル/連打停止（maxHold・失敗）/無効化/リセット/respring で必ず `0` に戻す（物理指が残っている maxHold/up_failed 後は指を離すまで pass-through を維持）。ボタンが非表示のときはウィンドウ自体 `hidden=YES` で完全パススルー。
- TouchGuard 遮断枠と重なった場合も、TapSpam ボタンが Alert+15 で物理指を先に受け、連打中は pass-through で下へ抜ける（TouchGuard の枠内なら TouchGuard が吸収するので、射撃ボタンを遮断枠と重ねないこと）。ESP パッシブ窓は従来どおり貫通。

### 2.4 連打座標（ボタン範囲内ランダム）とレート

- **座標**: 各タップの down ごとに `tsp_pick_tap_point(shape, buttonUx, buttonUy, buttonSizePt, uprightW, uprightH, rand(), rand(), &x, &y)` で**ボタンの現在位置とサイズ・形の内側**のランダム点を upright 座標で選び、画面外に出ないよう clamp して `touchinject_phase("down", x, y, 0, "upright", nil)` に渡す。up は同じ座標で送る。固定中心ではない。
  - 円は一様円板（`r = innerR * sqrt(u)`）、rounded/square は内側形状（1.5pt パディング）。ボタンをドラッグ移動すると中心が変わり、ランダム範囲も追従。
  - タップごとの座標は `status.lastPoints`（直近 12 件、`uprightX/Y`, `naturalX/Y`, `at`, `holdMs`, `index`）と `status.lastPoint`、分布統計 `measured.pointSamples/pointStdX/pointStdY/pointMinX/pointMaxX/pointMinY/pointMaxY/pointMeanX/pointMeanY` で確認可能。ログ `[tapspam] tap #n down upright=(...) natural=(...) ...` は #1〜10 と 15 の倍数で出力。
- **レート**:
  - `baseRateHz`（基本レート、**選択式** 5/8/10/12/15/20/25/30、既定 **15**、範囲 5〜30）
  - `maxRateHz`（レート上限、**選択式** 5〜40、既定 **25**、**base 以上に clamp**）
  - `rateTolerance`（許容差 %、0〜50、既定 **20**）
  - 各 up 後に次の interval を `tsp_next_interval_ms(cfg, uRate, uJitter)` で決定:
    - `lo = base * (1 - tol/100)`, `hi = min(base * (1 + tol/100), maxRateHz)`
    - `rate = lo + u * (hi - lo)`（帯内でランダム）
    - `interval = 1000/rate + (v*2 - 1) * jitterMs`（`jitterMs` 既定 1ms、0〜10）を **`[1000/hi, 1000/lo]` に clamp**（帯と上限を超えない）
    - 従って実レートは常に `[lo, maxRateHz]` 以下。`rateTolerance=0` は `lo=hi=base` で固定間隔（jitter も帯内なので固定）。`base=15, max=15, tol=30%` なら `[10.5, 15]`。`base=30, tol=50%, max=40` なら `[15, 40]`。単調固定間隔にはならない（許容差 > 0）。
  - `tapHoldMs`（既定 **15ms**、1〜200）は down→up の保持時間で、`tsp_next_hold_ms` により ±min(1.5, hold*0.15) ms の微小ばらつき（下限 1ms）。
  - 周期は「down → tapHold → up → 次の down まで interval」の繰り返し（2ms タイマーで状態機械を駆動、`tsp_machine_tick` が TAP_DOWN/TAP_UP を返す）。`tapHoldMs` が interval より長い場合は実効レートが hold に律速されるので注意。
  - 実測: `status.measured.rateSamples/rateAvgHz/rateMinHz/rateMaxHz/rateStdHz`, `intervalSamples/intervalAvgMs/intervalMinMs/intervalMaxMs/intervalStdMs/lastIntervalMs`, `holdSamples/holdAvgMs/holdMinMs/holdMaxMs/holdStdMs/lastHoldMs`。`config.rateLowerHz/rateUpperHz/baseRateHz/maxRateHz/rateTolerance` と比較可能。
- **最大継続**: `maxHoldMs`（0=無制限、ハード上限 60 秒）。`durationMs` は config の別名（MCP `simulate` の durationMs とは別）。到達時は未 up のタップを up で閉じて停止し、pass-through を解除して指離しを待つ。

### 2.5 残留ダウンゼロ（MilkyWay 誤長押し再発防止）

- 合成タッチは TouchInject の安全 API（`touchinject_phase`、id5 固定）のみ使用。blind な `touchinject_cancel_all` は使わない。`bks_send` は TouchInject 側で完全削除済みで、TapSpam からは一切触れない。
- down ごとに `gPendingDown` を立て、成功した down と up を `gDowns/gUps` で数える。**停止/キャンセル/最大継続/設定変更/無効化/up 失敗**のいずれでも、未 up があれば `tsp_release_pending()` が:
  1. `touchinject_phase("cancel", x, y, 0, "upright", nil)`（auto = iohid_local → iohid_sb）
  2. 失敗なら `touchinject_phase("up", ...)`
  3. それでも失敗なら **cancel_all は使わず** per-finger 失敗を記録して終了（物理指・他 synthetic owner を守るため）
  を実行し、`gUps/gCancels` を釣り合わせる。失敗時は `lastError` と `residual.downUpDelta` / `residualDown:true` に残す。
- up が失敗した場合は緊急 cancel 後に連打を停止（`up_failed`、`gSpamFault=true`、ボタンは「停止」表示）。物理指がまだ下なら離した時にセッション終了。
- **Inject/ロード時クリーンアップ**: tweak constructor（Inject 後）は blind cancel_all を呼ばず、`status.initCleanup` に no-op 記録（`done:true, ok:true, sent:0, errors:0, skipped:true, reason:"cancel_all disabled: no blind synthetic up/cancel at inject (physical-finger safety)"`）を残す。TouchInject 自身の initCleanup と合わせて残留合成ダウンを掃除する。
- `status.residual` に `tapspamPendingDown`, `downUpDelta`, `touchInjectDownFingerCount`, `touchInjectResidualDown`, `touchInjectDownFingers` を表示し、`residualDown`/`residualFingers` をトップレベルにも出す。アイドル時に `downs == ups`・`residualDown:false` が正常。
- 失敗が 5 回連続した場合は連打を停止（`down_failures` / `pick_failed`）してエラー表示。

### 2.6 タイマー・スレッド・respring

- 連打駆動は **2ms の `dispatch_source` タイマー**（セッション中のみ）、幾何/回転更新は **250ms の idle タイマー**（ボタン表示中のみ）。どちらも `rl_tweak_queue()` 上で動き、TweakRT の `_jinsb_timer_handler` により画面消灯中は休止する。
- タッチコールバック（SpringBoard の parked スレッド）は `pthread_mutex_trylock` で短い共有スナップショット（`TspShared`）だけを更新し、開始/終了/ドラッグ配置を `dispatch_async(rl_tweak_queue(), ...)` に投げる。`gLock` を保持したまま SpringBoard 呼び出しはしない。`hitTest` はアトミックのみでロックを取らない。
- `g_inj_sbpid` が変わったら（respring）タイマー停止・共有状態クリア・ボタン proxy 退役し、次の Inject で再作成。bridge 未準備（`g_rl_ready==0 || g_inj_ready==0`）時は remote 呼び出しをせずボタンを退役・パススルー解除。

---

### 2.7 実機検証（IPA `a2430fe3`）で判明した不具合と修正 — 合成タップがゲームに届かない（重要）

#### 症状（再現・Token 6429…）
- `tapspam config enabled:false` の状態で `touch_inject {"action":"tap","api":"iohid_local","x":85,"y":735}` → ゲームのバックパックが開く（正常）。
- TapSpam ボタンを `x:85,y:735,buttonSizePt:64,shape:circle` で表示し `tapspam simulate {"durationMs":900}` → 返り値 `passThrough:1, state:"waiting"`、途中 status は `state:"spamming", holding:true, passThrough:1` だが**バックパックが開かない**（ゲーム画面のまま）。
- status counts が `sessions:5, shortPresses:2, longPressStarts:3` のように想定外に増える（合成タップが TapSpam 自身の touchesBegan/Ended に当たり、短押し/長押しセッションとして処理されていた）。`residualDown:false, downFingers:[], downUpDelta:0` は正常。
- 最初の 1200ms simulate では taps12/rate~12.3Hz/座標分散は動作 → 連打エンジン自体は動くが、出力タップが下のゲームに行かず自分に戻っていた。
- `measured.pointMinY:0, pointMaxY:756` のように点統計が natural/upright 混在に見える値（実際は X/Y サンプルの共有カウンタ不具合、下記）。

#### 原因
1. **SpringBoard のタッチ配送経路は local twin の hitTest/pointInside を確実には使わない**: 小窓 frame 内の `TapSpamButtonView` が標準 UIKit hit-test でヒットしてしまい、`gPassThrough=1` でも合成タップがボタン自身に届いていた。TouchGuard は「twin の hitTest/touchesBegan が呼ばれなくても塗りつぶしビューが標準 hit testing でヒットする」前提、EspDemo/ScriptCanvas は「remote クラスの hitTest/pointInside を強制 nil/NO にする」方式を採用しており、同じ落とし穴だった。
2. **タッチ所有権チェックの欠如**: touchesBegan は保持中/シミュレート中を無視していたが、touchesMoved/Ended は holding 中なら誰の指でも受理していた。そのため合成的な up が届くと物理/シミュレートセッションを終了・再作成し、sessions/shortPresses/longPressStarts が増える（simulate 中も touch end で終了し得る）。
3. **点統計のバグ**: `gPointXs` と `gPointYs` が同じ `gPointSampleCount` を共有したまま `tsp_push_sample` を別々に呼んでいたため、Y 配列が 1 つずれて 0 や別座標が混入していた（natural との混在ではなく配列インデックスのずれ）。

#### 修正内容
1. **SpringBoard レベルの remote hit-test passthrough** (`tsp_remote_capture` / `tsp_remote_set_passthrough` / `tsp_remote_probe_hit_nil` / `tsp_sync_pass_through`):
   - pass-through ON のとき、remote twin クラス `TapSpamButtonWindow` と `TapSpamButtonView` の `-hitTest:withEvent:` / `-pointInside:withEvent:` を `class_replaceMethod` で SpringBoard 内の `sched_yield`（int 0 → nil / NO）に差し替える。元 IMP は `method_getImplementation` で保存し、OFF で `class_replaceMethod` により復元する。
   - `rl_plain_proxy(remoteWindow)` で remote window 中心の hitTest を probe し nil を確認 → `status.passThroughDetail.remoteVerified`。local twin の hitTest/pointInside（atomic `gPassThrough`）も維持。
   - `tsp_begin_session` で ON、`tsp_end_session` / `tsp_finish_spam`（指なし）/ `tsp_abort_session` / hide / idle watchdog / retire で OFF。物理指が残っている maxHold・up_failed 後は指を離すまで pass-through を維持し、新規タップを吸わない。
   - `simulate` で remote 検証が失敗した場合のみ `window.hidden=YES` fallback（物理指は隠さない）。status は `passThroughDetail.simulateHiddenFallback`。
   - 既存の物理指の UITouch は `TapSpamButtonView` に紐付いたままなので、remote hitTest を 0 にしても touchesMoved/Ended/Cancelled は従来どおり届く。
2. **タッチゲート `TspTouchGate`（`TapSpamCore.h/.c`）**:
   - 状態: `holding`, `simulated`, `passThrough`, `activeTouchId`, `acceptedBegins`, `ignoredNewTouches`, `rejectedOtherTouches`, `acceptedEnds`。
   - `touchesBegan`: `tsp_gate_begin(&gate, touchRemoteId)` で保持中/シミュレート中/pass-through 中の新規タッチを無視（`ignoredNewTouches++`、sessions/shortPresses を増やさない）。
   - `touchesMoved/Ended`: `tsp_gate_move` / `tsp_gate_end` が **元の物理指の remote UITouch id（`RLProxy.remote`）と一致する場合だけ**受理。合成タップや別指は `rejectedOtherTouches++` で拒否し、状態を変えない。
   - シミュレート（`tsp_gate_begin_simulated`）は如何なる touch end でも終了せず、タイマー完了 / `tapspam cancel` / abort のみで `tsp_gate_force_end`。
   - `tsp_select_touch` は activeTouchId に一致する UITouch を優先。
3. **座標統計の統一**: `tsp_push_point_sample(ux, uy)` で X/Y を同一インデックス・同一カウンタに格納（両方 upright logical points）。`measured.pointSpace="upright"` / `pointSampleCount` を追加し、X/Y の min/max/mean/std は同じ N 件から計算。`lastPoints` は `uprightX/Y` と `naturalX/Y` を明示。
4. **status / ログ**: `passThroughDetail`（`owning`, `gateHolding`, `gateSimulated`, `gatePassThrough`, `activeTouchId`, `acceptedBegins/Ends`, `ignoredNewTouches`, `rejectedOtherTouches`, `localAtomic`, `remoteForced`, `remoteVerified`, `remoteWinClass/ViewClass`, `remote*Orig`, `remoteZeroImp`, `ignoresHitTestIvar`, `simulateHiddenFallback`, `remoteError`）、`counts` にゲートカウンタ、`measured.pointSpace/pointSampleCount` を追加。ログ `[tapspam] remote hit-test ready ...` / `remote pass-through ON verified=...` / `remote pass-through OFF restored=...` / `pass-through ON/OFF (reason)`。
5. **host tests**: `tools/test_tapspam_core.c` に `TspTouchGate` テストを追加（物理保持中の合成 down/move/up 嵐で `acceptedBegins/Ends` 不変、simulated 中の合成タッチは down/move/end すべて拒否され `ignoredNewTouches/rejectedOtherTouches` のみ増加、owner end のみ受理、`force_end`、id 0 フォールバック等）。`tools/test_tapspam.js` に remote hitTest 差し替え・復元/検証、タッチゲート統合、所有権/カウント、点統計修正、status 新フィールドの静的検証を追加。

#### この不具合の回帰テスト（Breaker 実機確認）
1. TapSpam 無効で `touch_inject tap api:iohid_local x:85 y:735` → バックパックが開くことを確認し、X(1134,111) で閉じる。
2. `tapspam config enabled:true x:85,y:735,buttonSizePt:64,shape:circle` でボタンをバックパック上に表示。
3. simulate 前に `tapspam status` の `counts`（`sessions, shortPresses, longPressStarts, downs, ups, ignoredNewTouches, rejectedOtherTouches`）を記録。
4. `tapspam simulate {"durationMs":900}` → 途中 status で `state:"spamming", holding:true, passThrough:true, passThroughDetail.remoteForced:true, remoteVerified:true` を確認し、**バックパックが開く**こと（開いたら閉じる）。終了後 status で:
   - `counts.sessions` が **+1 だけ**、`counts.shortPresses` は **増えない**、`counts.longPressStarts` は **+1 だけ**、`counts.ignoredNewTouches`/`rejectedOtherTouches` が **0 のまま**（合成タップがボタンに一切当たっていない）。`passThrough:false`, `passThroughDetail.remoteForced:false`, `residualDown:false`, `downFingers:[]`, `downs==ups`。
   - `measured.pointSpace:"upright"`、`pointMinX/MaxX/MeanX` と `pointMinY/MaxY/MeanY` がボタン中心 (85,735) ± size/2 の範囲に収まり、0 や natural 座標（756等）が混入しない。`pointStdX/pointStdY > 0`。
5. 射撃ボタン上（例: `config x:136,y:298`）で物理長押し → 弾が減る/発砲、指を離すと即停止、押下中ボタン不動、passThrough解除、`downs==ups`・`residualDown:false`。ドラッグ・短押しも従来どおり。
6. 円/角丸の枠外（四隅）クリックは pass-through すること（idle 時も動作維持）。

---

### 2.8 実機検証2（IPA `71663953`）で判明した不具合と修正 — `remoteVerified=1` でも合成タップがゲームに届かない（重要）

#### 症状（再現・Token 1cb1…、iPad13,4 / iOS 27.2.1、射撃場・武器構え済み）
- TapSpam ボタンを `(1000,200)` に移動し、直接 `touch_inject {"action":"tap","api":"iohid_local","x":136,"y":298,"durationMs":120}` → **発砲成功（弾42→40）**。
- TapSpam を射撃ボタン `(136,298)` に配置して `tapspam simulate {"durationMs":1000}`（base8,max12,tol20,tapHold60）:
  - mid status: `state=spamming, holding=true, passThrough=1, passThroughDetail.remoteVerified=1, remoteForced=1, gateHolding=1, gatePassThrough=1, owning=1, remoteWinClass=0x7c6580a940, remoteViewClass=0x7c6580a8b0, remoteError=""`。
  - `counts.sessions` +1 のみ、shortPresses/longPressStarts 増えず、residual 0。しかし**弾は40のまま（発砲なし）**。
- バックパック `(85,735)` で単発 simulate（base5,max5,tol0,tapHold80,longPressDelay250,duration380）→ taps+1（down/up 1回、upright=(79.2,747.7)、`[touchinject] down/up sent`）、counts/sessions+1 のみで residual 0。しかし**インベントリが開かない**。ボタン非表示/別位置での直接 `touch_inject tap (85,735)` なら開く。
- つまり **remote hitTest が nil を返した（remoteVerified=1）のに、TapSpam window の先のゲームへ抜けず、SpringBoard 側でタッチが落ちている**。
- 併せて `measured` の点統計が過去セッション/旧ボタン位置の点と混ざっていた（現在中心 (85,735) size64 の範囲外の pointMinX/MaxX/MinY/MaxY が残る）。

#### 原因
1. **SpringBoard のアプリ内 hitTest nil だけでは WindowServer のタッチ配送を変えられない**: `TapSpamButtonWindow`（Alert+15、小窓）は表示中かつ `userInteractionEnabled=YES` のため、タッチ座標がその frame 内にあると WindowServer が SpringBoard 宛てにルーティングする。SpringBoard 側で `hitTest:withEvent:` が nil を返しても、既に SpringBoard に届いたタッチをゲームプロセスへ転送し直すことはなく、タッチは落ちる。**実際に貫通させるには window 自体を WindowServer の新規タッチ対象から外す**必要がある（`window.hidden=YES`、`window.userInteractionEnabled=NO`、または `AXUIPassiveWindow` の `_ignoresHitTest=YES`）。
   - TouchGuard のフルスクリーン受動窓が `userInteractionEnabled=NO` でゲーム操作を妨げないこと、EspDemo/ScriptCanvas が `AXUIPassiveWindow`（`_ignoresHitTest=YES`）や非インタラクティブ窓を使うことが根拠。
2. **差し替え対象クラスの確認不足**: `object_getClass(remote)` が本当に `TapSpamButtonWindow`/`TapSpamButtonView` の twin クラスかを名前で確認せず、もし `UIWindow`/`UIView` 等の共有スーパークラスだった場合は SpringBoard 全体の hitTest を 0 にして全タッチを落とす危険があった（今回のログでは別ポインタだったが名前は未ログだった）。twin クラス名（`_rl` サフィックス許容）以外は差し替えを拒否するガードが必要。
3. **計測のスコープ不足**: interval/hold/point のサンプル配列と `lastPoints` がセッションをまたいで保持され、ボタン位置や設定を変えても古い座標が残っていた。

#### 修正内容（IPA `71663953` の次ビルドに含む）
1. **window レベルの pass-through 層を追加**（`tsp_sync_pass_through`）:
   - pass-through ON で **`gButtonWin.userInteractionEnabled = NO`**（新規タッチを WindowServer/UIKit の対象から外す）。
   - **simulate（物理指なし）では加えて `gButtonWin.hidden = YES`**。表示中の窓が frame 内のタッチを吸わないことを確実にする（simulate 終了時に再表示。保持中にボタンが消えるのは要件上可）。
   - 物理長押しでは窓は表示したまま（押下/連打色を見せる）で `userInteractionEnabled=NO` のみ。既存の物理 UITouch は `TapSpamButtonView` に紐付いたままなので `touchesMoved/Ended/Cancelled` は継続して届く想定（実機で要確認。もし中断される場合は次段で AXUIPassiveWindow/オフスクリーン退避へ）。
   - pass-through OFF で `userInteractionEnabled=YES`、`hidden=NO` に復元し、通常のボタン操作に戻す。`tsp_finish_spam` で物理指が残っている場合は指を離すまで ON を維持。
   - remote twin クラスの `hitTest/pointInside` を `sched_yield(0)` に差し替える処理は多層防御として維持（ただしクラスガードを通った場合のみ）。
2. **remote クラス名のログ・検証・ガード**（`tsp_remote_capture` / `tsp_remote_class_name` / `TapSpamCore.c` の `tsp_remote_class_matches`）:
   - `class_getName` で remote window/view クラス名とスーパークラス名を取得し、`[tapspam] remote class check: winClass=... (super=...) viewClass=... (super=...) classOk=... localWindow=... localView=...` に出力。
   - `tsp_remote_class_matches(windowClassName, viewClassName)` が `TapSpamButtonWindow` / `TapSpamButtonView`（runtime が名前衝突で付ける `_rl` サフィックス許容）に一致する場合のみ `class_replaceMethod` を実行。`UIWindow`/`UIView` 等の共有スーパークラスなら `classOk=0` として**差し替えを拒否**し `remoteError` に記録（window レベルの `userInteractionEnabled=NO`/hidden が引き続き貫通を担う）。
   - `passThroughDetail` に `remoteClassOk`, `remoteWinClassName`, `remoteViewClassName`, `remoteWinSuperName`, `remoteViewSuperName`, `windowNonInteractive`, `windowHiddenForPassThrough`, `effective` を追加。`button` に `windowHidden`, `windowNonInteractive` を追加。`shown` は simulate の一時非表示中 false。
3. **計測を現行セッション/現行位置のみに**（`tsp_reset_measurements`）:
   - セッション開始（`tsp_begin_session`）、`tapspam config`、`tapspam reset_position`、`tapspam enable/disable`、prefs 変更適用、ドラッグ終了（`tsp_persist_position`）で interval/hold/point 配列・`lastPoints`/`lastPoint`/`lastRecord`・`gPointSeq`・`gLastDownAt/UpAt` をリセット。
   - `measured.measurementScope="current_session"` を追加（`counts` は累積のまま）。点統計・`lastPoints` は現在のボタン位置/サイズ・現行セッションのタップのみを反映。
4. **host tests**: C コアに `tsp_remote_class_matches` のテスト（twin 名・`_rl` 許容、UIWindow/UIView/接頭辞のみ/NULL 拒否）を追加（コア 84 チェック）。`tools/test_tapspam.js` に remote クラス名取得・ガード・window の `userInteractionEnabled=NO`/simulate `hidden=YES` と復元・計測リセット・status 新フィールドの静的検証を追加。

#### この不具合の回帰テスト（Breaker 実機確認）
1. 新 IPA をインストール → jinsb → Inject。`tapspam status` で `passThroughDetail.remoteClassOk:true`, `remoteWinClassName:"TapSpamButtonWindow"`（または `_rl` 付き）, `remoteViewClassName:"TapSpamButtonView"`, `remoteWinSuperName:"UIWindow"`, `remoteViewSuperName:"UIView"` を確認。もし `classOk:false` なら `remoteWinClassName`/`remoteViewClassName` を報告（前回の共有クラス差し替え事故を防止できている確認）。
2. **バックパック単発 simulate**: `tapspam config enabled:true x:85,y:735,buttonSizePt:64,shape:circle,baseRateHz:5,maxRateHz:5,rateTolerance:0,tapHoldMs:80,longPressDelayMs:250` → `tapspam simulate {"durationMs":380}`。途中 status で `state:"spamming"`, `passThrough:true`, `passThroughDetail.windowHiddenForPassThrough:true`, `windowNonInteractive:true`, `shown:false`。**インベントリが開くこと**（開いたら X 1134,111 で閉じる）。終了後 status で `passThrough:false`, `windowHiddenForPassThrough:false`, `windowNonInteractive:false`, `shown:true`, `residualDown:false`, `downs==ups`。
3. **射撃ボタン simulate**: `tapspam config x:136,y:298,baseRateHz:8,maxRateHz:12,rateTolerance:20,tapHoldMs:60` → `tapspam simulate {"durationMs":1000}` → **弾が減る/発砲される**。終了後残弾と counts を確認。
4. **計測リセット**: 上記 simulate 後、`measured.pointSpace:"upright"`, `measurementScope:"current_session"`, `pointMinX/MaxX/MeanX` が 136±size/2、`pointMinY/MaxY/MeanY` が 298±size/2 の範囲に収まり、以前の (85,735) や旧位置の点が混ざらないこと。`tapspam config x:500,y:300` を呼んだ直後は `lastPoints:[]`、`measured.pointSamples:0`、`rateSamples:0`、`pointMin*`=0 になること（config でリセット）。次の simulate では新しい位置周辺のみ。
5. **物理長押し**: §2.9 の手順を参照（layer3 で `userInteractionEnabled=NO` を物理保持に使わない off-screen 退避方式へ変更。`windowRelocated:true`, `windowNonInteractive:false`, `lastStopReason:"released"` を確認）。
6. ドラッグ・短押し・円外四隅の貫通・回転・TouchGuard/ESP 共存は従来どおり確認。

---

### 2.9 実機検証3（IPA `14944ca3` / layer2）で判明した不具合と修正 — 物理長押しが待機で終了する（`touch_cancelled`）

#### 症状（再現・オーナー報告）
- layer2（simulate は hidden window、物理保持は `userInteractionEnabled=NO`）で確認:
  - **simulate は OK**: 射撃ボタン上で火42→35、バックパック上で単発 simulate→インベントリが開く、残留0。
  - **物理長押しは動作しない**: 「連打機は物理的にタップしても動作しませんでした。オレンジ色で待機と出て終わります」。
- 原因: 物理保持中に `gButtonWin.userInteractionEnabled = NO` にしたため、既にボタンに届いていた物理 UITouch が iOS 側でキャンセル（`touch_cancelled`）され、待機（オレンジ）になった直後にセッション終了していた。`window.hidden=YES` / `userInteractionEnabled=NO` は物理の既存 touch を維持できない。

#### 修正内容（layer3）
1. **pass-through 戦略を物理/模擬で分離**（`TapSpamCore.h` の `TspPassThroughStrategy`）:
   - `TSP_PT_STRATEGY_IDLE` / `TSP_PT_STRATEGY_SIMULATE_HIDDEN`（物理指なし: 従来どおり `hidden=YES` + `userInteractionEnabled=NO`）/
     `TSP_PT_STRATEGY_PHYSICAL_RELOCATE`（物理保持: **`userInteractionEnabled` と `hidden` を一切変更しない**）。
   - `tsp_pass_through_preserves_physical_touch(strategy)` は physical_relocate のみ 1。
   - `tsp_park_window_origin(sizePt,&x,&y)` は `-(size*3+100)` を返し、キャプチャ窓を同じサイズのまま画面外へ完全に退避する（画面内のどの点もヒットしない）。
2. **物理長押しの実装**（`tsp_sync_pass_through` / `tsp_park_capture_window` / `tsp_tick_spam` / `tsp_layout_button`）:
   - 物理タッチの `touchesBegan`〜待機（`WAITING`）・ドラッグ（`DRAGGING`）中は窓を表示・操作可能のまま維持（オレンジ「待機」/緑「移動」が見える）。
   - 長押し成立（`WAITING→SPAMMING`、最初の合成 TAP_DOWN の直前）に `tsp_park_capture_window()` を呼び、`TapSpamButtonWindow` を画面外（`x=y=-(size*3+100)`、サイズ不変）へ退避。共有 `winFrame` も退避 frame に更新するので、既存物理 touch の window-local 座標＋frame origin は元の画面座標へ正しく戻る。既存 UITouch は `TapSpamButtonView` に紐付いたままなので `touchesMoved/Ended/Cancelled` は継続する（`userInteractionEnabled=NO`/`hidden=YES` を物理保持中に設定しない）。ボタンは連打中は画面外（見えなくなるが要件上可）。
   - 退避中に `tsp_layout_button()` が呼ばれても、窓 frame と共有 `winFrame` は退避位置のまま維持し、論理的なボタン中心/ドラッグ・スパム範囲・status だけを更新する（`if (gWindowRelocated) { ... return; }`）。
   - 指を離す / キャンセル / maxHold / up失敗 / abort / 無効化 / idle watchdog で pass-through OFF にすると、`gWindowRelocated=NO` → `tsp_layout_button()` で現在のボタン位置（ドラッグ後なら移動先）へ戻し、ボタンを再表示する。
   - simulate は従来どおり hidden window（物理指がないのでキャンセル問題なし）。remote twin hitTest の sched_yield 差し替え・クラスガードは多層防御として維持。
   - 物理の通常リリース時の `lastStopReason` を `"released"` に変更（ドラッグ終了 `"drag_end"`、キャンセル `"touch_cancelled"`、最大継続 `"max_hold"`、simulate 完了 `"simulated_done"`）。
3. **status / ログ**:
   - `passThroughDetail` に `strategy` (`idle` / `simulate_hidden` / `physical_relocate`), `physicalHoldPreserved`（物理戦略がアクティブで `userInteractionEnabled`/`hidden` を触っていない）, `windowRelocated`, `ignoresHitTestSet`（現状 false: UIWindow 階層に `_ignoresHitTest` ivar がない）、`windowHiddenForPassThrough`, `windowNonInteractive`, `effective` を追加。
   - `button` に `windowRelocated`, `windowOnScreen` を追加。`shown` は退避/非表示中 false。`spamFingerId: 5`（予約 finger id）を status/config に追加。
   - ログ `[tapspam] physical pass-through: parked capture window off-screen at (...) ...` / `pass-through ON (...): strategy=physical_relocate windowHidden=0 windowNonInteractive=0 windowRelocated=1 physicalHoldPreserved=1 ...` / `pass-through OFF (...): strategy=idle ... windowRelocated=0`。
4. **host tests**: TapSpamCore に pass-through strategy/park origin の 4 チェックを追加（コア **88 チェック**）。`tools/test_tapspam.js` に戦略分岐（物理分岐が `userInteractionEnabled=NO`/`hidden=YES` を含まないことの静的検証）、退避→復元、layout 退避分岐、`lastStopReason:"released"`、status 新フィールド、spam finger id 5 の検証を追加。

#### この不具合の回帰テスト（Breaker 実機確認）
1. 射撃ボタン `(136,298)` にボタンを置き、**物理指で長押し**: 押下直後オレンジ「待機」→250ms 後「連打中」（退避でボタンは見えなくなるが可）→ **弾が減り続ける**。途中 `tapspam status` で `passThrough:true`, `passThroughDetail.strategy:"physical_relocate"`, `windowRelocated:true`, `windowNonInteractive:false`, `windowHiddenForPassThrough:false`, `physicalHoldPreserved:true`, `holding:true`, `spamActive:true`, `gateHolding:1`, `lastStopReason` が `"touch_cancelled"` になっていないことを確認。
2. 指を離す → 即停止し `lastStopReason:"released"`、`passThrough:false`, `windowNonInteractive:false`, `windowRelocated:false`, `shown:true`（ボタン再表示）、`counts.downs==ups`, `residualDown:false`, `downFingers:[]`。
3. バックパック `(85,735)` 上で物理長押し → 合成タップでインベントリが開く（連打で開閉する場合は途中スクリーンショット/status の taps 増加で確認）。離すと停止・再表示。
4. ドラッグ・短押し・最大継続（`maxHoldMs:500` で止まり指離しで復帰）・`tapspam cancel` でも `windowRelocated:false` に戻ることを確認。
5. もし物理長押しが途中で止まる場合は `tapspam status`（`lastStopReason`, `passThroughDetail`, `counts`, `lastPoints`）と `[tapspam]` ログ（`pass-through ON/OFF`, `physical pass-through: parked...`）を共有。次の手段は AXUIPassiveWindow の `_ignoresHitTest` 切替/別窓方式。

---

### 2.10 失敗時診断の強化（「成功する時としない時がある」報告への対応, 2027-01-01）

#### 追加した診断（status / ログ）
- `tapspam_status()` に以下を追加（tweak queue、直近 8 セッションを保持）:
  - `lastSession`: 直近終了セッションの詳細 dict
  - `recentSessions`: 直近 8 セッションの配列（古い順）
  - `touchPhases {began, ended, cancelled}`: TouchSpam ボタンに届いた UITouch コールバック累計（`touchesBegan/Ended/Cancelled`）
  - 既存の `lastStopReason`, `lastStartAt`, `lastStopAt`, `passThroughDetail {strategy, physicalHoldPreserved, windowRelocated, windowNonInteractive, windowHiddenForPassThrough, gateHolding, gateSimulated, ...}`, `counts`, `lastError` と併用。
- 各 session 詳細（`lastSession` / `recentSessions[]`）:
  - `at`, `gen`, `reason`, `simulated`, `drag`, `spam`, `hadSpam`, `durationMs`
  - `strategyAtStop`（`idle` / `simulate_hidden` / `physical_relocate`）, `windowRelocatedAtStop`, `windowNonInteractiveAtStop`, `windowHiddenAtStop`, `remotePassThroughAtStop`
  - `windowRelocatedAfter`, `windowNonInteractiveAfter`, `windowHiddenAfter`（tsp_sync_pass_through(NO) 後の復帰状態）
  - `taps`, `downs`, `ups`, `cancels`, `downDelta`, `upDelta`, `pending`, `pendingDown`, `fault`
  - `buttonUx`, `buttonUy`, `touchBegan`, `touchEnded`, `touchCancelled`, `lastError`
- ログ（`get_logs` / `[tapspam]`）:
  - 終了時: `[tapspam] session end: gen=... reason=... strategy=... relocatedAtStop=... nonInteractiveAtStop=... hiddenAtStop=... remotePassAtStop=... windowRelocatedAfter=... taps=... downs=... ups=... downDelta=... upDelta=... cancels=... pending=... pendingDown=... drag=... spam=... sim=... fault=... durationMs=... touchCancelled=... error=...`
  - 連打停止時: `[tapspam] spam stopped: reason=... taps=... downs=... ups=... fault=... stillHeld=... windowRelocated=... windowNonInteractive=... windowHidden=...`
  - 既存の `session begin`, `long press reached: spam start`, `physical pass-through: parked capture window off-screen at ...`, `pass-through ON/OFF (...)` と時系列で突き合わせる。

#### 切り分け手順（Breaker）
1. 失敗直後に `tapspam {"action":"status"}` を取得し、`lastStopReason` / `lastSession.reason` / `lastSession.strategyAtStop` / `lastSession.windowRelocatedAtStop` / `lastSession.touchCancelled` / `lastSession.downDelta/upDelta` / `recentSessions`（直近の成功/失敗パターン）を確認。
2. `reason:"touch_cancelled"` かつ `windowRelocatedAtStop:true` の場合: off-screen 退避（窓 frame 移動）が物理 UITouch をキャンセルした可能性。`lastSession.windowNonInteractiveAtStop:false`, `windowHiddenAtStop:false`, `touchPhases.cancelled` 増加と整合する。次の対策候補は、窓を動かさず `_ignoresHitTest` ivar を物理保持中だけ YES にして新規ヒットテストをスキップする方式（物理 UITouch を維持したまま synthetic を下へ通す）や、退避タイミングの調整。実機で `passThroughDetail.ignoresHitTestIvar {window, view}` と `ignoresHitTestSet` を確認して判断する。
3. `reason:"watchdog_no_finger"` / `"watchdog"`: `touchPhases.ended/cancelled` と gate の `activeTouchId`/`acceptedBegins/Ends`、`lastSession.pendingDown` を確認。指が先に離れた・touch id が変わった・gate が拒否したケースを切り分ける。
4. `reason:"max_hold"` / `"pick_failed"` / `"down_failures"` / `"up_failed"`: `lastError`, `counts.failures/upFails/residualReleases`, `downDelta/upDelta`, `residualDown` を確認（合成タッチ側の失敗・残留）。
5. どのケースも `lastSession` + `recentSessions` + `[tapspam] session end/spam stopped/physical pass-through` ログを共有すれば、成功/失敗の差分（relocation の有無、指の動き、taps 数、touch cancel 有無）を特定できる。

---

### 2.11 合成 up/cancel の物理非干渉（2027-01-01 追加, TOUCHINJECT.md §2.4.5）

- owner 仮説「合成 finger の up が物理タッチに干渉しているのでは？」を受け、TapSpam は **TapSpam finger id5 単独の cancel/up のみ**を使い、`touchinject_cancel_all` フォールバックを全廃した。
  - `tsp_release_pending`: cancel(id5) → up(id5)。両方失敗でも `pending release FAILED (...): ... no all-finger cancel fallback` を記録し、blind cancel_all は送らない。
  - `tsp_do_tap_up` の up 失敗時: cancel(id5) のみ。失敗しても cancel_all しない。
  - `tapspam_cancel`（MCP cancel/stop）: abort 後、未解放 pending がある場合のみ id5 を cancel。status は `fingerCancelOk`, `fingerCancelSent`, `cancelAllDisabled:true`（旧 `cancelAllOk` は廃止）。
  - コンストラクタの initCleanup は no-op 記録（`sent:0, skipped:true, reason:"cancel_all disabled..."`）。
- TouchInject 側は up 子を `Touch(2)`/range=0/touch=0、hand parent を常に `EventMask=0x23/Range=1/Touch=1`（collection handIndex99/handIdentity0x100）にし、物理指への波及を避ける（TOUCHINJECT.md §2.4.5）。実機確認は物理射撃保持中に合成 id5/id6 の down→up（moveなし）で射撃継続・カメラ不変、cancel_all が active=0 で HID イベント 0 件であることを確認する。

---

## 3. MCP ツール `tapspam`

`jinsb/MCP.m` 登録。Inject 済み + TouchInject/TapSpam tweak 有効（既定 ON）で使用。tweak キュー timeout 15s。

### 3.1 アクション

| action | 説明 |
|---|---|
| `status` | フル status（§3.3）。 |
| `show` | ボタンを表示（`pref.TapSpam.enabled=YES` を保存）。 |
| `hide` | ボタンを隠す（`enabled=NO`、アクティブセッションは安全に中断・解放）。 |
| `enable {enabled: true/false}` | 明示 ON/OFF（省略時 true）。 |
| `config {…}` | 設定変更（§3.2）して保存、status を返す（`applied`/`ignored` 付き）。アクティブセッションは安全に中断してから適用。 |
| `center {x?, y?}` | x,y があればその upright 座標へ移動（`space:"natural"` 可）、無ければ upright 画面中央へ移動して保存。 |
| `reset` (alias `reset_position`) | 保存位置を削除して既定の右下へ戻す。 |
| `simulate {durationMs}` | **非同期の模擬長押し**（既定 1500ms、100〜10000。`longPressDelayMs` 待機を含む）。ボタン位置で pass-through を立てて連打し、時間到達で自動停止・up/cancel 解放。即座に `{ok, action:"simulate", started:true, durationMs, simulatedUntil, …status}` を返す。後で `status` を見ると taps/lastPoints/measured を確認できる。 |
| `cancel` (alias `stop`) | アクティブな物理/模擬セッションを即中断し、未 up を TapSpam finger id5 の per-finger cancel で解放（pending があった場合のみ送信）。`cancel_all` は使わない（`fingerCancelOk`/`fingerCancelSent`/`cancelAllDisabled:true`）。 |

### 3.2 `config` キー

| キー | 既定 / 範囲 | 説明 |
|---|---|---|
| `enabled` | false | ボタン表示 ON/OFF（保存）。 |
| `x`, `y` | 自動（右下） | ボタン中心。既定は upright logical points。`space:"natural"` で自然ポートレート pt。`buttonSizePt` に合わせて画面内に clamp。 |
| `center` | false | true で upright 画面中央へ。`resetPosition:true` で既定右下へ。 |
| `buttonSizePt` (`buttonSize`, `size`) | **72** / 44〜240 | ボタンのサイズ pt。ウィンドウ・ビュー・当たり判定・スパム範囲・見た目すべて一致。 |
| `shape` | `circle` | `circle`（円内一様ランダム）/ `rounded` / `square`。 |
| `opacity` | 0.65 / 0.15〜1.0 | 半透明度。 |
| `longPressDelayMs` | **250** / 50〜3000 | 長押し成立までの時間。 |
| `baseRateHz` | **15** / 5〜30 | 基本レート（選択式: 5/8/10/12/15/20/25/30）。 |
| `maxRateHz` | **25** / base〜40 | レート上限（選択式: 5〜40、base 未満は base に clamp）。 |
| `rateTolerance` (`rateTolerancePct`) | **20** / 0〜50 | 許容差 %。各タップのレートを base±tol の範囲でランダム化し、maxRateHz を超えない。 |
| `tapHoldMs` | **15** / 1〜200 | down→up の保持時間（微小ばらつきあり）。 |
| `jitterMs` | **1** / 0〜10 | interval の微小ジッター（レート帯の内側に clamp）。 |
| `dragThresholdPt` | **12** / 4〜50 | ドラッグ判定距離。 |
| `maxHoldMs` (`durationMs`, `duration`) | 0 / 0〜60000 | 連打の最大継続（0=無制限、ハード上限 60 秒）。 |

未知のキーは無視され `ignored` に返る。すべて `pref.TapSpam.*` に保存され、Tweaks UI と同期する。

### 3.3 `status` の主なキー

- 基本: `ok`, `tweak`, `installed`, `injected`, `enabled`, `shown`, `level` (2015), `holding`, `dragging`, `spamActive`, `simulated`, `passThrough`, `passThroughDetail {owning, strategy (idle|simulate_hidden|physical_relocate), physicalHoldPreserved, gateHolding, gateSimulated, gatePassThrough, activeTouchId, acceptedBegins, acceptedEnds, ignoredNewTouches, rejectedOtherTouches, localAtomic, remoteForced, remoteVerified, remoteWinClass, remoteViewClass, remoteWinHitOrig, remoteWinInsideOrig, remoteViewHitOrig, remoteViewInsideOrig, remoteZeroImp, ignoresHitTestIvar, remoteClassOk, remoteWinClassName, remoteViewClassName, remoteWinSuperName, remoteViewSuperName, windowNonInteractive, windowHiddenForPassThrough, windowRelocated, ignoresHitTestSet, effective, remoteError}`, `state`, `stateCode`, `sessionActive`, `timerRunning`, `timerIntervalMs`, `lastError`, `error`, `lastAction`, `lastStopReason`, `lastStartAt`, `lastStopAt`, `initCleanup`
- ボタン: `buttonCenterUpright {x,y}`, `buttonCenterNatural {x,y}`, `button {centerUpright, centerNatural, frameUpright, frameNatural, defaultCenterUpright, sizePt, shape, opacity, cornerRadius, windowClass, viewClass, windowLevel, windowMode, windowFrame, windowFrameValid, exists}`
- スパム範囲: `spamRange {shape, sizePt, width, height, radius, innerRadius, halfExtent, innerPadPt, cornerRadius, description}`
- 設定: `config {enabled, xNat, yNat, hasSavedPos, buttonSizePt, shape, opacity, longPressDelayMs, baseRateHz, maxRateHz, rateTolerance, rateTolerancePct, rateLowerHz, rateUpperHz, tapHoldMs, jitterMs, dragThresholdPt, maxHoldMs, effectiveMaxHoldMs, rateChoicesHz, maxRateChoicesHz, toleranceRangePct, sizeRangePt, shapes}`
- カウンタ: `counts {downs, ups, taps, failures, sessions, longPressStarts, drags, shortPresses, cancels, upFails, residualReleases, acceptedBegins, acceptedEnds, ignoredNewTouches, rejectedOtherTouches}`
- 実測: `measured {rateSamples, rateAvgHz, rateMinHz, rateMaxHz, rateStdHz, intervalSamples, intervalAvgMs, intervalMinMs, intervalMaxMs, intervalStdMs, lastIntervalMs, holdSamples, holdAvgMs, holdMinMs, holdMaxMs, holdStdMs, lastHoldMs, pointSamples, pointSampleCount, pointSpace:"upright", measurementScope:"current_session", pointStdX, pointStdY, pointMinX, pointMaxX, pointMinY, pointMaxY, pointMeanX, pointMeanY, …Summary}`
- 座標履歴: `lastPoints [{index, uprightX, uprightY, naturalX, naturalY, at, holdMs}]`（直近 12 件）, `lastPoint`
- 残留: `pending {down, uprightX, uprightY}`, `residual {tapspamPendingDown, downUpDelta, touchInjectDownFingerCount, touchInjectResidualDown, touchInjectDownFingers}`, `residualDown`, `residualFingers`
- 向き: `orientation {rotation, source, naturalWidth, naturalHeight, uprightWidth, uprightHeight, geometryKnown, device, statusBar, scene, active, fbs}`, `logTag: "[tapspam]"`

ログは `[tapspam]` タグ:
- `TapSpam tweak loaded ...` / `ready: enabled=... shown=... injected=... size=... shape=... base=... max=... tol=... initCleanup done=1 ok=1 sent=16 errors=0`
- `button created: class=TapSpamButtonWindow level=2015 ...` / `button window coordinate space: ...`
- `prefs applied: ...` / `session begin: ...` / `long press reached: spam start ...`
- `tap #n down upright=(...) natural=(...) buttonUpright=(...) size=... shape=... interval=...ms`
- `spam stopped: reason=... taps=... downs=... ups=...` / `session end: ...`
- `pending release ok (...) at (...)` / `pending release FAILED ...` / `tap up failed: ... -> emergency cancel`
- `simulate started: duration=...` / `cancel: active=... pending=... finger5CancelOk=... error=...`

### 3.4 呼び出し例（MCP）

```json
{"action": "status"}
{"action": "enable", "enabled": true}
{"action": "config", "buttonSizePt": 120, "shape": "circle", "baseRateHz": 12, "maxRateHz": 20, "rateTolerance": 30, "tapHoldMs": 15}
{"action": "config", "x": 136, "y": 298}          // 射撃ボタンの上へ（upright logical points）
{"action": "config", "opacity": 0.5, "longPressDelayMs": 250, "jitterMs": 1}
{"action": "center"}                              // 画面中央へ
{"action": "reset"}                               // 既定右下へ
{"action": "simulate", "durationMs": 1500}        // 模擬長押し→1.5秒後に自動停止
{"action": "status"}                              // taps/lastPoints/measured/residual/passThrough を確認
{"action": "cancel"}                              // 即停止＋未解放 pending を id5 単独 cancel（cancel_all 不使用）
{"action": "hide"}
```

---

## 4. Prefs / Tweaks UI

- 保存先: `pref.TapSpam.*`（`enabled, x, y, buttonSizePt, shape, opacity, longPressDelayMs, baseRateHz, maxRateHz, rateTolerance, tapHoldMs, jitterMs, dragThresholdPt, maxHoldMs`）。`x/y` は自然ポートレート座標の文字列（空 = 自動右下）。
- Tweaks 一覧に **「連打ボタン（TapSpam）」**。専用ページ `TapSpamPrefsViewController`（`jinsb/TapSpamUI.m`）:
  - セクション「ボタン」: 連打ボタンを表示（UISwitch）、ボタン位置（タップで既定右下へリセット）、現在の位置表示。
  - **v1.1.26 UX**: セクション「おすすめ設定」を追加。**標準（おすすめ）/ 強め（連打を速く）/ 控えめ（やさしく）** の
    3 行で、押すと下表の調整キーを `prefs_set` で一括適用する（`enabled` とボタン位置は変更しない）。現在の値が
    プリセットと一致する行は「適用中」＋チェックマーク。
  - 「ボタンの形・長押し」: サイズ（44〜240pt スライダー、4pt 刻み）、形（**丸（circle）/ 角丸（rounded）/ 四角（square）**
    をタップ切替）、不透明度、長押し開始まで（50〜3000ms）、タップ押下時間（1〜200ms）、微小ジッター、ドラッグ判定距離、
    連打の最大継続時間（0=無制限・安全上限 60 秒と表示）。**旧 UI/Prefs の上限 2000ms / 100ms はコア・MCP・ドキュメントと
    不一致だったため v1.1.26 で 50〜3000ms / 1〜200ms に統一**。
  - 「連打レート」: 基本レート（5/8/10/12/15/20/25/30 Hz をタップ切替）、レート上限（5〜40 Hz をタップ切替）、レート許容差（0〜50%、5% 刻み）。フッターに**現在の実効レート範囲**（例: `15Hz ± 20%` 上限 25Hz → `12.0〜18.0 Hz（上限 25 Hz）`）を動的表示。
  - 「説明」: 日本語 NOTE（長押し中だけボタン下をランダム座標で連打、pass-through、残留ダウン防止、レート/許容差/上限、サイズ/形、MCP tapspam の案内）。
  - 「ボタン」フッターに**物理長押し中の画面外退避**を明記: 「長押し中は下のゲームへタップを通すため、ボタンは一時的に画面外へ退避して見えなくなります（指を離すと元の位置に戻ります）」。
- スライダー操作は `prefs_set()` → tweak の `rl_pref_changed("TapSpam")` ハンドラが tweak キューで適用（ボタンの表示/非表示・再配置・設定反映）。アクティブな長押し中に設定が変わった場合は安全に中断して解放してから適用する。

**おすすめ設定プリセット（v1.1.26、`jinsb/TapSpamUI.m` の `TSPresetValues`）**:

| プリセット | サイズ | 不透明度 | 長押し | 基本/上限 | 許容差 | 押下 | jitter | ドラッグ | 最大継続 | 形 |
|---|---|---|---|---|---|---|---|---|---|---|
| 標準 | 72pt | 0.65 | 250ms | 15 / 25 Hz | 20% | 15ms | 1ms | 12pt | 0 | circle |
| 強め | 84pt | 0.75 | 180ms | 20 / 30 Hz | 25% | 12ms | 1ms | 12pt | 0 | 変更しない |
| 控えめ | 64pt | 0.55 | 350ms | 8 / 12 Hz | 15% | 15ms | 1ms | 14pt | 0 | 変更しない |

物理長押し中にボタンが画面外へ退避して見えなくなるのは、WindowServer が frame 内の表示ウィンドウへ新規タッチを
ルーティングするため（§2.8/§2.9 の実機修正）。別の状態表示ウィンドウを重ねると合成タップを吸う危険があるため、
v1.1.26 では追加の HUD は置かず、待機中の進捗表示（長押し NN%）と UI/docs の説明で補っている。連打中はゲーム側の反応で確認する。

---

## 5. 安全・共存

- **ESP / TouchGuard / TouchInject を壊さない**: TapSpam は Alert+15 の独立した小窓・別クラス（`TapSpamButtonWindow`/`TapSpamButtonView`）。ESP（Alert+5 `AXUIPassiveWindow`）や TouchGuard（Alert+12 の遮断窓）のソース・ウィンドウには触れない。非表示時は完全パススルー、表示中もボタン形状の外側と指保持中の新規タッチは下へ抜ける。
- **残留合成タッチゼロ**: §2.5 のとおり停止/キャンセル/最大継続/エラー/設定変更/無効化/respring で未 up を必ず cancel/up（TapSpam finger id5 のみ。cancel_all フォールバックは廃止＝物理指保護）。Inject 時も blind cancel_all は送らない。`counts.downs == counts.ups`、`residualDown:false`、TouchInject `downFingers:[]` が正常。MilkyWay 誤長押し（残留合成ダウン）を再発させない。
- **危険 API なし**: `bks_send`/`BKSHID`/BackBoardServices は一切呼ばない（TouchInject 側で削除済み）。Game プロセスへの注入はしない（合成タッチは SpringBoard の TouchInject 経由）。
- **例外ガード**: すべての remote 呼び出し・コールバック・タイマーは `@try/@catch`。タッチコールバックから例外を SpringBoard へ漏らさない。
- **回転 4 方向**: upright/natural 変換は TouchInjectCore と同一規約（activeInterfaceOrientation → UIDevice → FBS → scene → 前回）。保存位置は自然座標なので回転後も同じ物理位置に表示（upright へ再変換）。ボタンのウィンドウ座標系（natural/rotated）は初回 layout で判定し、コールバックは window-local + frame origin で upright を求める。
- **タイマー保護**: 連打タイマーは 2ms、idle は 250ms で、画面消灯時は TweakRT が休止。連打は最大 60 秒（ハード上限）で必ず止まる。down が 5 回連続失敗したら停止。

---

## 6. 既知の制限・未検証点

- **実機未検証**: ワーカーは実機 MCP を触っていない。新 IPA での「ボタン長押し中にゲーム射撃ボタンが連打される」こと、停止で止まること、残留ゼロ、MilkyWay 誤長押し 0 は §8 の Breaker 確認待ち。TouchInject 自体は実機で tap/hold/drag 動作確認済み（iohid_local/iohid_sb 成功、bks_send 拒否、initCleanup/residualDown=0）。v1.1.26 のサブテキスト・待機進捗・おすすめ設定は表示/設定のみの変更で、連打経路・pass-through には触れていない（実機での見た目確認が望ましい）。
- **pass-through の前提**: 既存の物理指の UITouch は `touchesBegan` 時の hit-test view に紐付いたまま `touchesMoved/Ended` が届く UIKit の挙動に依存する（標準挙動）。もし実機で長押し中に指を大きく動かした時に終了が届かない場合は `maxHoldMs`（ハード 60 秒）と idle タイマーの watchdog が停止するが、`touchesEnded` が届くかは実機確認項目。
- **ドラッグ中のボタン移動は tweak キューへ非同期反映**（`gDragLayoutPending` で合流）。120Hz の指移動に対して窓 frame 更新は数 ms 遅れることがある。
- **`tapHoldMs` > interval の場合**: 実効レートは hold 時間に律速され、設定した base/max 帯より低くなる（既定 15ms と interval 33〜200ms では問題なし）。`measured.rateAvgHz` で実測を確認できる。
- **`rateTolerance = 0`**: 帯が base に収束するため固定間隔（jitter も帯内 clamp で 0 になる）。バラけさせたい場合は許容差 > 0（既定 20%）を使う。
- **`shape:"rounded"` のランダム座標**: 内側角丸形状に入るが、面積一様ではない（円のみ一様円板。四角は一様矩形）。
- **複数物理指同時押し**: ボタン上では最初の指を追跡し、pass-through 中は追加タッチが下へ抜ける。マルチフィンガー連打は未実装（合成 finger は id 0 のみ）。
- **`center` と `simulate` は MCP 経由のテスト補助**であり、物理ボタンを押す必要はない。`simulate` は非同期なので、終了確認は少し待ってから `status` を見る。
- **Tweaks UI の選択式（形・基本レート・上限）はタップで次候補へ巡回**（ピッカーではない）。MCP からは任意値を指定可能（範囲は clamp）。
- **TouchGuard 遮断枠と射撃ボタンが重なる場合**: 合成タップは TouchGuard が吸収するためゲームに届かない。射撃ボタンを遮断円/枠と重ねない設定にする。

---

## 7. 将来の拡張（TapSpam + TouchInject 基盤）

- 座標・レート・長押し・pass-through・残留解放が分離されているので、TapSpam のボタン設定だけで「座標を散らす・レートをばらけさせる・上限を守る」調整ができ、将来の AutoAim（ドラッグ）や TapSpam の複数ボタン化にも `TapSpamCore` と `TouchInject` API をそのまま使える。
- ボタン形状の追加は `TspShape` と `tsp_point_in_button` / `tsp_pick_tap_point` に追加し、C テストで「形状内・分散・クランプ」を検証する。

---

## 8. 実機テスト手順（Breaker / オーナー向け）

前提: 新 IPA（ESP + TouchGuard + TouchInject + TapSpam 同梱）をインストール。jinsb 起動 → Log タブで **Inject**。TouchSpam/TouchInject は既定 ON（TapSpam は tweak 有効・ボタン表示は `enabled` が ON のときだけ）。TouchGuard レコーディングは停止。KRW は不要。

### Step 1: 状態確認・ボタン表示

1. `tapspam {"action":"status"}` → `installed:true, injected:true, enabled:false, shown:false`、`initCleanup.done:true, ok:true, sent:16, errors:0`、`counts.downs==ups==0`、`residualDown:false`、`configuration base=15 max=25 tol=20 size=72 shape=circle` を確認。
2. `tapspam {"action":"enable","enabled":true}`（または `show`）→ `shown:true`、画面右下に半透明の丸ボタン「連打」（サイズ 72pt）。`status.buttonCenterUpright` が既定右下（iPad13,4 ランドスケープ size72 ならおおよそ `(1134, 742)`）を指す。
3. `tapspam {"action":"hide"}` で消えること、`show` で再表示を確認。

### Step 2: 短押し・ドラッグ・長押し（物理指）

1. **短押し**: ボタンを軽くタップ → 何も連打されない（`counts.taps` 増えず、`shortPresses` が +1）。`status.passThrough:false, holding:false, spamActive:false`。
2. **ドラッグ**: ボタンを押したまま 12pt 以上動かす → ボタンが指に追従して移動（「移動」表示、色が緑）。離すと `prefs.TapSpam.x/y` に保存され、`status.buttonCenterUpright` が移動先を示す。`counts.drags` +1、`taps` は増えない。Tweaks の位置リセットまたは `tapspam {"action":"reset"}` で右下へ戻る。
3. **長押し（連打）**: ボタンを 250ms 以上押し続ける → 「待機」（オレンジ）→「連打中」（赤橙）になり、`status.holding:true, spamActive:true, passThrough:true`、`counts.taps` が増加、`lastPoints` にボタン範囲内の座標が複数並び、`measured.rateAvgHz` が base±tol 内・`rateMaxHz <= maxRateHz`。指を離す → **即停止**し、`spamActive:false, passThrough:false, holding:false`、`counts.downs == counts.ups`、`residualDown:false`、`counts.cancels` 増えていない（正常終了なら up のみ）。ボタンは通常表示へ戻る。
4. 押しっぱなし中に指を動かしても **ボタンが動かず**、連打が継続することを確認。
5. 長押しのまま `tapspam {"action":"cancel"}` → 即停止し、`downs==ups`、`residualDown:false`、`passThrough:false`。

### Step 3: ゲーム射撃ボタン上での確認（オーナー最終確認）

1. ゲーム（Knives Out 射撃場）を前面にし、射撃ボタンの位置を ESP シーン座標（upright logical points、例: 左射撃ボタン `(136,298)`）で確認。
2. `tapspam {"action":"config","x":136,"y":298}`（必要なら `buttonSizePt` を射撃ボタンに合う大きさへ、`opacity` を下げる）。ボタンが射撃ボタンの上に重なる。
3. **ボタンを長押し** → ボタンが pass-through 状態になり、下のゲームの射撃ボタンが連打される（弾が減る/発砲音/ボタンが弾アイコン化）。指を離すと即停止。弾の減り方・発砲間隔が `rateAvgHz` 付近（±許容差、上限以下）であることを確認。
4. 短押しでは発砲されないこと、ドラッグでは発砲されずボタンが移動することを確認。
5. 押しっぱなし中にボタンが動かないこと、離した後にボタンが再表示され通常タッチに戻る（`passThrough:false`）ことを確認。
6. 終了後 `tapspam {"action":"status"}` と `touch_inject {"action":"status"}` で `residualDown:false`, `downFingers:[]`, `counts.downs==ups` を確認。

### Step 4: 座標ランダム・ボタンサイズ・レート設定の確認

1. **サイズ/形**: `tapspam {"action":"config","buttonSizePt":160,"shape":"circle"}` → ボタンが 160pt になる。`tapspam {"action":"simulate","durationMs":1200}` を実行し、少し待って `status` を確認:
   - `lastPoints` の各点が `buttonCenterUpright ± 80pt` の円内（`pointStdX/pointStdY` が十分大きい、固定中心ではない）。
   - `spamRange.sizePt=160, shape=circle`。`shape:"square"`/`"rounded"` でも遠隔座標が形状内。
   - 座標が毎回散っていること（`lastPoints` の座標が複数種、`pointMinX<pointMaxX`, `pointMinY<pointMaxY`）。ログ `[tapspam] tap #n down upright=(...)` でも確認。
2. **レート**: `tapspam {"action":"config","baseRateHz":10,"maxRateHz":12,"rateTolerance":40,"tapHoldMs":15}` → `simulate` 1.5s 後 `status.measured`:
   - `rateMinHz >= 6`（10*(1-0.4)）かつ `rateMaxHz <= 12`（maxRateHz 上限）、`rateAvgHz` がその間、`rateStdHz > 0`（固定間隔でない）。
   - `baseRateHz=15, maxRateHz=15, rateTolerance=30` で `[10.5, 15]`。`rateTolerance=0` で固定間隔（`rateStdHz ≈ 0`、`rateAvgHz ≈ base`）。
   - `baseRateHz=30, maxRateHz=40, rateTolerance=50` で `rateMaxHz <= 40`。
3. **ドラッグ追従**: ボタンを移動した後に `simulate` → `lastPoints` が移動後のボタン中心周辺に分布すること、`buttonCenterUpright` が更新されていることを確認。
4. **最大継続**: `config {"maxHoldMs":500}` → 長押しを続けても約 500ms で `spamActive:false`（`lastStopReason:"max_hold"`）、未 up は解放され `downs==ups`、指を離すと通常状態へ。
5. **エラー/残留**: `touch_inject {"action":"status"}` で `residualDown:false`、`tapspam {"action":"status"}` で `residual.downUpDelta:0`。もし `lastError` があれば `[tapspam]` ログとともに報告。

### Step 5: 共存・安定性

- ESP オーバーレイと TouchGuard（遮断枠・レコーディング停止時）が従来どおり動くこと。TouchGuard 遮断枠と重ならない射撃ボタン上で TapSpam が連打できること。
- 連打 100 回以上・長押し 5 秒以上・複数回セッション後も respring / クラッシュ / タッチバグ / MilkyWay 誤長押しが出ないこと。
- respring 後: Log タブで再 Inject → `tapspam status` が `installed:true, injected:true`、設定と保存位置が復元され、ボタン表示（enabled ON なら）と `initCleanup` が再実行されること。
- TouchGuard レコーディング中（capture-all）は物理タッチが TouchGuard に吸収されるため TapSpam ボタン操作も届かない（併用しない）。

### Step 6: 不具合時に報告してほしいもの

- 端末・iOS・画面向き、`tapspam status` JSON（特に `enabled/shown/button/spamRange/config/counts/measured/lastPoints/holding/spamActive/passThrough/residual/initCleanup/lastError/orientation`）
- 長押し物理テストの結果（短押しで無反応、ドラッグ移動、長押しで連打、離すと停止、押下中ボタン不動、passThrough 解除）
- ゲーム射撃ボタン上での結果（射撃されたか、弾の減り、停止、残留なし）
- `simulate` の `measured`/`lastPoints`（レート帯・上限・座標分散）、`get_logs` の `[tapspam]` 行、`touch_inject status` の `downFingers/residualDown`
- MilkyWay 誤長押し・TouchGuard・ESP への影響有無

---

## 9. ビルド・CI・成果物

### 9.4 最新（up/cancel 物理非干渉 / active-only cancel_all / AutoAim v1.1.23 合流, 2027-01-01）

- **CI**: run `53260030088`（https://github.com/shafuneko/jinsb/actions/runs/53260030088, commit `fc22ef8`）**success**。native up/cancel isolation `cf4d13d` + TapSpam per-finger id5 only + AutoAim v1.1.23 合流。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,538,952 bytes / SHA256 `4ef04e4b8224bc8e1398f748e86f234be6a912742f4cbebf10788cf44a228c2c`**、generated-tweaks 741,407 bytes。
- **host tests**: CI **846 PASS / 0 FAIL**。TapSpam 生成 assembly **1,055,575 bytes**、TouchInject **1,424,765 bytes** 同期。
- **実機検証（Breaker）**: 物理射撃押下中に TapSpam 物理長押し（id5 連打）や合成 cancel を実行し、`[tapspam] pending release`/`session end` と `touch.status().dispatch.last` を確認。TapSpam は blind cancel_all を一切使わず、`cancel` は pending がある時だけ id5 を単独 cancel（`fingerCancelOk`, `fingerCancelSent`, `cancelAllDisabled:true`）。成功/失敗時は §2.10/§2.11 の status・ログを共有。

### 9.3 最新（物理+合成 HID マルチタッチ修正 / 物理診断 / AutoAim v1.1.22 合流, 2027-01-01）

- **CI**: run `53258407524`（https://github.com/shafuneko/jinsb/actions/runs/53258407524, commit `b3956f9`）**success**（Actions 再認証後の workflow_dispatch）。AutoAim v1.1.22 + cuttlefish `08d4ced`（物理+合成 HID マルチタッチ修正） + `9841ab5`（物理 sender diagnostics）。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,538,111 bytes / SHA256 `8475bd85b236b316a92ff51e514f4b4e1f4a72c6b20a8bd9e8b1fc269b054fdc`**、generated-tweaks 740,687 bytes。
- **host tests**: CI **838 PASS / 0 FAIL**（TapSpam C コア 88、failure diagnostics static checks 含む）。TapSpam 生成 assembly 1,055,932 bytes、TouchInject 1,417,425 bytes 同期。
- **実機検証（Breaker）**: TapSpam の「成功する時としない時がある」は、物理指+合成 finger の HID 同時マルチタッチ不成立が原因の可能性が高く、`08d4ced` の hand collection 分離 + 全アクティブ子スナップショットで改善しているか TapSpam 長押し（射撃ボタン/バックパック）で確認する。失敗時は `lastStopReason` / `lastSession`（`reason`, `strategyAtStop`, `windowRelocatedAtStop`, `touchCancelled`, `downDelta/upDelta`）/ `recentSessions` / `touchPhases` / `[tapspam] session end` ログを共有（§2.10）。

### 9.2 最新（失敗時診断強化 / 物理検知修正 / AutoAim v1.1.21 合流, 2027-01-01）

- **CI**: run `53184037879`（https://github.com/shafuneko/jinsb/actions/runs/53184037879, commit `e542703`）**success**。native 物理検知修正 `e967d9a` + TapSpam 失敗時診断（`lastSession`/`recentSessions`/`touchPhases`、詳細 `session end`/`spam stopped` ログ）+ AutoAim v1.1.21 合流。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,527,478 bytes / SHA256 `4b87d0e9d508ad7246338a3147b19bb01289dc344868fe3b652e10d50f5464d2`**、generated-tweaks 728,031 bytes。
- **host tests**: CI **827 PASS / 0 FAIL**（TapSpam C コア 88、failure diagnostics static check 含む）。TapSpam 生成 assembly **1,055,932 bytes**、TouchInject 生成 assembly **1,314,741 bytes** 同期。
- **実機検証（Breaker）**: TapSpam の「成功する時としない時がある」については、失敗直後に `tapspam status` の `lastStopReason`, `lastSession`（`reason`, `strategyAtStop`, `windowRelocatedAtStop`, `windowNonInteractiveAtStop`, `windowHiddenAtStop`, `touchCancelled`, `downDelta/upDelta`, `pendingDown`, `durationMs`, `lastError`）, `recentSessions`, `touchPhases`, `passThroughDetail` と `[tapspam] session end`/`spam stopped` ログを取得して共有する（§2.10）。物理タッチ検知が実機で有効になったかは `touch.physicalStatus()` の `physicalActive`/`physicalDetect.servicePoll` で確認する。

### 9.1 最新（input fixes / layer3 / AutoAim v1.1.19 合流, 2027-01-01）

- **CI**: GitHub Actions run `53179250057`（https://github.com/shafuneko/jinsb/actions/runs/53179250057, `mcp-overlay-build`, branch `esp`, commit `cb31ee6`）— Generate / Host tests / Build app / Package / Publish release すべて **success**。
- **合流内容**: `f7c81d0`（予約 finger id / 物理タッチ検知 API / TapSpam physical_relocate layer3） + `64c3b6f` / `6799836`（polyp AutoAim v1.1.19, reserved finger 6 + physical-touch pause, KB/UI/PD/lead 改修）。
- **Release**: `mcp-overlay-latest` 更新（asset IPA/SHA256/generated-tweaks が下記に一致）。
- **IPA**: `jinsb-mcp-overlay-unsigned.ipa` **4,510,131 bytes** / SHA256 **`198f66c91e90f55331fdd9a4a9af3c9bae36085727ef23fc68fb5b1e6e07ae12`**（Release asset digest 一致）。
- **host tests**: CI **816 PASS / 0 FAIL**（local Windows 814 PASS + 新規生成 assembly 2 チェック）。TapSpam C コア **88 チェック**（strategy 4 + 既存 84）、TouchInject C コア **89 チェック**、TapSpam/TouchInject 静的検証・生成 assembly 検証・AutoAim v1.1.19 mem fixture（physicalActive release 含む）・既存 Fire/ESP/TouchGuard すべて pass。
- **`check_symbols.py`**: `SYMBOL CHECK OK`（2 slices）。TapSpam 新規分 `_tsp_remote_class_matches _tsp_pass_through_strategy _tsp_pass_through_strategy_name _tsp_pass_through_preserves_physical_touch _tsp_park_window_origin`、TouchInject 新規分 `_touchinject_physical_active _touchinject_physical_status _ti_finger_index _ti_finger_identity _ti_finger_role_name _ti_physical_init _ti_physical_update _ti_physical_active _ti_physical_count _ti_physical_snapshot` を含む全 required symbols present。
- **生成 assembly sync**: `TapSpam_TapSpam.s` **1,005,985 bytes**、`TouchInject_TouchInject.s` **1,222,920 bytes**（`generated-tweaks.tar.gz` 709,196 bytes から同期）。`[skip ci]` で docs/assembly をコミット。
- **実機検証（Breaker）**: ワーカーは実機 MCP 非接触。新 IPA（SHA256 `198f66c9…`）で §2.9 の物理長押し回帰テスト（`strategy:"physical_relocate"`, `windowRelocated:true`, `windowNonInteractive:false`, `windowHiddenForPassThrough:false`, `physicalHoldPreserved:true`, 連打継続/弾減少、離すと `lastStopReason:"released"`, `residualDown:false`, ボタン復帰）と §2.8 の simulate 回帰、AutoAim 同時操作（TOUCHINJECT.md §2.3.6 / AUTOAIM.md §14）を確認する。物理長押しが途中で止まる場合は `tapspam status` と `[tapspam]` ログ（`pass-through ON/OFF`, `physical pass-through: parked...`）を共有。


（2027-01-01 実測。window レベル pass-through 修正後 CI run 53171403563 = success）

- **CI 緑コミット**: `929620a`（修正コミット `95e9786` + `origin/esp` 3495c44〔KnivesESP v1.1.18 AutoAim + native touch JS bridge 合流〕）。実機で問題が出た IPA は `71663953`（CI 53168339884 / 4,446,919 bytes / 710 PASS）および `a2430fe3`（CI 53165625800）。本修正で再ビルドした IPA が下記。
- **CI run**: `53171403563`（https://github.com/shafuneko/jinsb/actions/runs/53171403563）— Generate / Host tests / Build app / Package / Publish release すべて success。
- **Release**: `mcp-overlay-latest` を更新（ESP + TouchGuard + TouchInject + TapSpam + AutoAim v1.1.18 同梱）。
- **IPA**: `jinsb-mcp-overlay-unsigned.ipa` size **4,478,050** bytes / SHA256 **`14944ca381628c81e8cddbe28173193fa1a3afcf599c031b3a36701c8ab50016`**（`jinsb-mcp-overlay-unsigned.ipa.sha256` 一致。Release asset も同じ）。
- **host tests**: CI **755 PASS / 0 FAIL**（`node tools/test_knivesesp.js`。TapSpam C コア **84 チェック**〔`TspTouchGate` 17 + `tsp_remote_class_matches` 2 を含む〕+ TapSpam 静的検証〔remote クラス名/ガード、window 非インタラクティブ/非表示、計測リセット、status 新フィールド、生成 assembly〕+ AutoAim/TouchGuard/TouchInject/ESP 既存テスト全て。local Windows も 755 PASS）。
- **`check_symbols.py`**: `SYMBOL CHECK OK`（2 slices）。TapSpam 分: `_tapspam_status _tapspam_config _tapspam_set_enabled _tapspam_reset_position _tapspam_simulate _tapspam_cancel`、コア分: `_tsp_config_defaults _tsp_config_clamp _tsp_pick_tap_point _tsp_point_in_button _tsp_clamp_button_center _tsp_default_button_center _tsp_corner_radius _tsp_machine_begin _tsp_machine_move _tsp_machine_tick _tsp_machine_end _tsp_machine_reset _tsp_machine_down_failed _tsp_summarize _tsp_rate_lower_hz _tsp_rate_upper_hz _tsp_effective_max_hold_ms`、ゲート分: `_tsp_gate_begin _tsp_gate_begin_simulated _tsp_gate_move _tsp_gate_end _tsp_gate_force_end _tsp_gate_should_pass_through`、クラスガード: `_tsp_remote_class_matches` を確認。AutoAim の `_script_touch_release_all` と既存 TouchGuard/TouchInject/ESP/ScriptCanvas シンボルも present。
- **生成 assembly sync**: CI artifact `generated-tweaks.tar.gz` の `jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s`（**985,496 bytes**）を `jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s` に同期（`[skip ci]` コミット）。twin クラス、`_tapspam_*`、`_tsp_gate_*`、`_tsp_remote_class_matches`、`sched_yield`/`hitTest:withEvent:`/`class_replaceMethod`、`class_getName`/`class_getSuperclass`、`remote class check` 文字列、`.no_dead_strip _tapspam_*` を確認。
- **実機検証**: ワーカーは実機 MCP 非接触。Breaker が新 IPA（SHA256 `14944ca3…`）で §2.8 の回帰テスト（バックパック上 simulate でインベントリが開く / 射撃ボタン上 simulate で弾が減る / `passThroughDetail.remoteClassOk:true`・`windowHiddenForPassThrough:true`・`windowNonInteractive:true` / 点統計が現行セッション・現行ボタン範囲のみ / 物理長押しの継続と停止/残留ゼロ）を確認する。

### 変更ファイル（新規 / 変更）

- 新規: `tweak_sources/TapSpam/TapSpam.m`, `jinsb/TapSpam.h`, `jinsb/TapSpamCore.h`, `jinsb/TapSpamCore.c`, `jinsb/TapSpamUI.h`, `jinsb/TapSpamUI.m`, `tools/test_tapspam_core.c`, `tools/test_tapspam.js`, `TAPSPAM.md`
- 変更: `jinsb/Prefs.m`, `jinsb/PrefsUI.m`, `jinsb/TweakRT.m`, `jinsb/MCP.m`, `.github/workflows/mcp-overlay.yml`, `tools/test_knivesesp.js`, `tools/test_touchguard.js`, `tools/test_touchinject.js`, `MCP.md`
- CI 後同期（`[skip ci]`）: `jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s`, `TAPSPAM.md`

---

## 10. 物理長押しと pass-through / AutoAim 同時操作の切り分け（v1.1.19 追記）

TapSpam の pass-through 修正（layer 3 / §2.9）では、`simulate` は window を hidden（`userInteractionEnabled=NO`）、物理保持は
`userInteractionEnabled`/`hidden` を変更せず長押し成立時に window を画面外へ退避する（`strategy:"physical_relocate"`,
`physicalHoldPreserved:true`, `windowRelocated:true`）。layer 2 で判明した「物理保持中に `userInteractionEnabled=NO` にすると
既存の物理 UITouch がキャンセルされる（`touch_cancelled`）」問題はこの退避方式で修正済み。切り分け・追加調査の順序は次のとおり。

1. `tapspam status` の `passThroughDetail` / `gate` を確認する:
   - `strategy` / `physicalHoldPreserved` / `windowRelocated` / `windowOnScreen`、`windowNonInteractive`、`windowHiddenForPassThrough`、`remoteClassOk`、`passThroughDetail.ignoresHitTestSet`、`gate` カウンタ、`holding` / `spamActive` / `lastError`、`lastStopReason`。
   - 物理保持で `windowNonInteractive:true` / `windowHiddenForPassThrough:true` / `windowRelocated:false` のまま、または `lastStopReason:"touch_cancelled"` なら退避経路の失敗として報告する。
2. **切り分け A（window 非インタラクティブの影響）**: pass-through を一時無効（または layer 2 の
   `windowNonInteractive` のみ OFF にした検証ビルド）で物理長押しし、保持が維持されるか確認する。維持されれば
   `userInteractionEnabled=NO` による物理タッチキャンセルが原因。
3. **切り分け B（hitTest nil だけで維持できるか）**: window は interactive のまま `hitTest`/`pointInside` を nil 化する方式
   （remote クラス guard は維持）で、長押しの保持と下のゲームへのタップ貫通が両立するか確認する。両立するなら
   `userInteractionEnabled=NO` を保持中だけ使わず、hitTest nil + 捕捉されない AXUIPassiveWindow 相当の構成を代替にする。
   `_ignoresHitTest` 等の私的プロパティは OS バージョンで挙動が変わるため、採用時は実機で必ず検証する。
4. **切り分け C（AutoAim との競合）**: AutoAim は合成 finger に予約 ID **6**、TapSpam は予約 ID **5**（通常タップは 0、extra 7）を使い、物理タッチ中は
   `touch.physicalActive()` / `touch.status().physicalActive` またはカメラ差分で休止・解放する。同時操作で問題が出たら
   `espStatus().autoAim` の `touchFingerId/physicalActive/pausedReason/moves/recenters/failures` と
   `touch.status()` の `downFingers`（ID 6 が残っていない）を取得する。TouchGuard 遮断枠や TapSpam ボタンが
   AutoAim の中央安全域（画面中央 ±`autoAimMaxDragPt`）に重ならないことも確認する。
5. いずれの場合も、離した後に `tapspam status` の `holding:false`、`touch.status().downFingers` が空、
   `residualDown:false` であることを確認する。
