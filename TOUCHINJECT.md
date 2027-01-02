# TouchInject（合成タッチ注入）— SpringBoard からのシステム全体タッチ注入

対象: `shafuneko/jinsb` / ブランチ `esp`（作業ブランチ `shafuneko/cuttlefish`、基点 `origin/esp` = `a4fc840`、TouchGuard 四角統一 `0c3b494` / `e861aee` 合流済み）。
端末: iPad13,4（24B119, iOS 27）/ iPhone 17（iOS 27.2.1）想定。**ワーカーは実機 MCP には触っていない**（実機結果はオーナー報告を反映）。
第 1 版（IPA `7ee2f7a4` / 4,324,560 bytes）の実機テストで判明した **`bks_send` クラッシュ** と **残留ダウン（MilkyWay 誤長押し疑い）** への安全化修正を反映した版。

関連: [TOUCHGUARD.md](TOUCHGUARD.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)

---

## 0. 実機テスト結果（第 1 版 IPA `7ee2f7a4`）と今回の修正点

オーナーによる iPad13,4 / iOS 27 実機テスト（Inject 済み `injected=1`、KRW engineReady=false）:

| 項目 | 実機結果 | 判定・対応 |
|---|---|---|
| `touch_inject status` | `availableApis: [iohid_local, iohid_sb, sb_enqueue, bks_send]`、`senderIdSource: ioregistry:AppleMultitouchDevice` | senderID 自動取得は成功。bks_send は今回**完全削除**。 |
| `test_show` | OK、test view `level 2020`、`centerUpright (597,417)` / `centerNatural (417,597)` | 座標計算は正しい。 |
| `test_tap api=iohid_local` | **成功** `afterTestTaps 0→1`、`touchesBegan=1`、`counts downs=1/ups=1/sends=2` | **auto の第一候補として維持**。 |
| `test_tap api=iohid_sb` | **成功** `afterTestTaps 1→2`、`touchesBegan=2`、`touchesEnded=1` | **auto の第二候補として維持**。 |
| `test_tap api=sb_enqueue` | 変化なし（`taps=2` のまま、未配送） | **auto から除外**。実験用に手動 `api:"sb_enqueue"` のみ残す（安全・クラッシュなし）。 |
| `test_tap api=bks_send` | **MCP 切断 → jinsb クラッシュ／再起動（401）** | **`bks_send` を全面削除・無効化**（`BKSHIDEventSendToFocusedProcess(event)` を digitizer info/context 未設定で呼んだのが原因と判断）。フレームワークの dlopen/probe/呼び出しを全削除し、`api:"bks_send"` は MCP・C API とも即エラーで何も送らない。 |
| `testView.lastPoint` | `windowX=68, windowY=110, uprightX=110, uprightY=766` と中心 `(597,417)` に不一致 | **バグを特定・修正**。`-[UITouch locationInView:nil]` は小窓の**ウィンドウローカル座標** `(68,110)` を返し、旧実装がウィンドウ frame origin `(349,487)` を足さずに変換していた（旧計算 → `(110,766)` が実機値と完全一致）。新実装は `local + window.frame origin` を足してから変換するため、中心タップは `natural (417,597)` / `upright (597,417)` を記録する（ホストテストで回転 0/90/180/270・natural/rotated 両ウィンドウモードを検証）。 |
| 再起動後の `[MilkyWayReborn] Long press detected ...` 反復 | 長押ししていないのに Settings で発生 | **残留ダウンの疑い**。`bks_send` クラッシュ時は down 後に up が送れず合成 finger がダウン状態で残った可能性が高い。今回 (1) tap/drag の **finally up 保証**、(2) Inject/ロード時の **全 finger cancel/up クリーンアップ**、(3) `cancel`/`cancel_all` の強化、(4) status の残留ダウン可視化を追加。§7 で切り分け手順を明記。 |

### 今回の安全化修正（要約）

1. **`bks_send` 完全削除**: `TiApi` から `TI_API_BKS_SEND` を削除（`TI_API_COUNT=3`）。BackBoardServices の dlopen / dlsym / `BKSHIDEventSendToFocusedProcess` / `BKSHIDEventSetDigitizerInfo` 等のプローブを全削除。`bks_send`（および別名 `bks`/`bkks`/`bks_focused`）はコアで `TI_API_DISABLED (-2)` を返し、tweak の送信入口と `cancel_all` で **remote 呼び出し前に拒否**、MCP でも `apiLower` チェックで即 `isError` 返却。`status.apis.bks_send` は `removed:true, available:false`、`disabledApis` に理由を返す。
2. **auto は `iohid_local` → `iohid_sb` の 2 候補のみ**: `TI_AUTO_API_COUNT=2`、`ti_auto_api_order(0)=iohid_local, (1)=iohid_sb`、`ti_api_is_auto_candidate()` はこの 2 つだけ true。直近成功 api の優先も auto 候補に限定。`sb_enqueue` は手動 `api:"sb_enqueue"` のみ（auto に入れない）。
3. **tap / test_tap / test_drag の finally up 保証**:
   - down 成功後は必ず up を試行。up が失敗/例外、または down が「試行後失敗」（タイムアウト・例外など dispatch された可能性がある失敗）の場合は、`ti_phase_needs_release()` が 1 を返し `ti_tap_emergency_release()` が **auto（iohid_local → iohid_sb）で cancel → 失敗なら up** を送る。
   - 結果に `cleanup`, `cleanupOk`, `cleanupError`, `released`, `residualRisk` を追加（`test_drag` は `downOk`, `upOk` も）。事前検証エラー（`bks_send` 拒否・範囲外座標など）は `attempted:false` のため何も送らない。
   - 連続 tap で down/up が漏れないこと、途中エラー時の up 保証、drag 途中失敗時の解放をホストテストで検証。
4. **Inject/ロード時の起動時クリーンアップ**: tweak constructor（Inject 後、tweak キュー）で probe の直後に `touchinject_cancel_all(nil)` を実行し、**合成 finger id 0..7 全てに up（range=0,touch=0）→ cancel（+Cancel bit 0x80）** を送って前回セッション/クラッシュの残留ダウンを解除する。結果は `status.initCleanup`（`done`, `ok`, `sent`, `errors`, `fingers` 等）に残し、`[touchinject] ready: ... initCleanup done=1 ...` をログ。初期化クリーンアップはユーザー向け送信カウントを汚さないよう完了後にカウンタを 0 に戻す。
5. **`cancel` / `cancel_all` 強化 + status 残留可視化**: §4・§6 参照。`status` に `downFingers`, `downFingerCount`, `maxDownMs`, `residualDown`, `residualCount`, `residualThresholdMs`（5000ms）, `initCleanup` を追加。`touch_inject {"action":"cancel"}`（id 省略または `all:true`）と `{"action":"cancel_all"}` で全 finger を up+cancel し、送信失敗があってもローカル finger 状態を必ずリセットして `errors`/`error` に報告する。

---

## 1. 何が入ったか（ファイル一覧）

| ファイル | 役割 |
|---|---|
| `jinsb/TouchInjectCore.h` / `jinsb/TouchInjectCore.c` | 移植可能 C コア。座標変換（upright/natural/normalized → raw HID 正規化）、回転表、**ウィンドウローカル座標 + frame origin 変換**、テスト矩形オフセット clamp、ドラッグ補間、フェーズ別 eventMask、`IOHIDEventCreateDigitizer*` 用 AAPCS64 フレーム生成、**残留ダウン判定 (`ti_finger_is_residual`)**、**cancel-all finger 列挙 (`ti_cancel_all_finger_ids`)**、**up 解放要否 (`ti_phase_needs_release`)**、API 名/auto 候補テーブル。UIKit/Foundation 非依存でホストテストと共用。 |
| `jinsb/TouchInject.h` | アプリ側 public C API 宣言（`touchinject_status/tap/tap_ex/down/move/up/cancel/cancel_all/phase/config/test_view/test_tap/test_tap_at/test_drag`）。 |
| `tweak_sources/TouchInject/TouchInject.m` | 新 compiled tweak **TouchInject**。実行時シンボル解決（dlopen/dlsym + rl_fn + SpringBoard dlopen/dlsym）、IOHID 送出、senderID 自動取得、テストビュー、finally 解放、起動時クリーンアップ、cancel_all。 |
| `jinsb/TweakRT.m` | `kTweaksOnByDefault` に `TouchInject` を追加（既定 ON）。 |
| `jinsb/MCP.m` | MCP ツール **`touch_inject`**（bks_send 早期拒否、cancel/cancel_all、test_tap dx/dy、test_drag）、`jinsb_status.touch_inject`。 |
| `.github/workflows/mcp-overlay.yml` | `add_tweak.sh tweak_sources/TouchInject TouchInject`、artifact/tar、`check_symbols.py`（touchinject 新規シンボル含む）、`TOUCHINJECT.md` paths-ignore、リリースノート。 |
| `tools/test_touchinject_core.c` | C コアのホストテスト（変換・テストビュー窓座標・回転・clamp・drag・残留判定・cancel-all・up 保証・複数 finger 等 **74 チェック**）。 |
| `tools/test_touchinject.js` | C テストのコンパイル実行＋ tweak/API/MCP/workflow/docs/生成 assembly の静的検証。 |
| `tools/test_knivesesp.js` | `test_touchinject.js` を呼ぶ（CI ホストテスト）。 |
| `tools/test_touchguard.js` | `kTweaksOnByDefault` 文字列に `TouchInject` を許容。 |
| `TOUCHINJECT.md` | 本レポート。 |
| `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s` | CI 生成 assembly（assembly sync で同梱）。`__attribute__((used))` により public API は `.no_dead_strip`。 |

> `jinsb.xcodeproj` は `PBXFileSystemSynchronizedRootGroup` のため pbxproj 編集不要。
> `TouchGuard` は四角統一（`0c3b494` / `e861aee`、吸収=表示 x±r,y±r）を合流済みで、TouchInject は Alert+20 の別窓・別クラスのまま（TouchGuard は Alert+12）。ESP は Alert+5 のまま。

---

## 2. 実装した注入 API（安全な候補のみ）

すべて **SpringBoard 側で HID イベントを送出**。Game プロセスへの注入は一切行わず、KnivesESP / ESP は read-only 外部読みのまま。

### 2.1 候補一覧

| `api` 名 | 方式 | 状態 |
|---|---|---|
| `iohid_local` | jinsb で `IOHIDEventCreateDigitizerEvent`(hand)+`IOHIDEventCreateDigitizerFingerEvent`(finger) を生成 → `IOHIDEventCreateData` バイト列化 → SpringBoard で `IOHIDEventCreateWithBytes` → `IOHIDEventSetSenderID` → `IOHIDEventSystemClientDispatchEvent`（`Cmd.m finger()` と同一経路） | **auto 第一候補・実機成功** |
| `iohid_sb` | SpringBoard 内で直接 `IOHIDEventCreateDigitizerEvent`/`FingerEvent` を `rl_raw` AAPCS64 フレームで呼ぶ → `IOHIDEventSetIntegerValue`/`SetFloatValue`/`AppendEvent` → `IOHIDEventSetSenderID` → `IOHIDEventSystemClientDispatchEvent` | **auto 第二候補・実機成功** |
| `sb_enqueue` | `iohid_sb` と同イベントを `UIApplication -_enqueueHIDEvent:` へ渡す | **実験用・手動指定のみ**（実機未配送、auto から除外、安全） |
| `bks_send` | — | **完全削除・無効化**（`BKSHIDEventSendToFocusedProcess` を `BKSHIDEventSetDigitizerInfo` 無しで呼び jinsb クラッシュ）。dlopen/probe/呼び出しなし。`TI_API_DISABLED` で拒否。 |
| UITouch 生成（PTFakeTouch 風） | — | 未実装（probe のみ） |

- `auto`（既定）: **`iohid_local` → `iohid_sb` の 2 候補のみ**（`TI_AUTO_API_COUNT=2` / `ti_auto_api_order`）。直近成功 api がこの 2 つなら優先。**`sb_enqueue` は決して auto で選ばれない**。フォールバックは送出前の失敗（シンボル欠落・イベント生成 NULL・rl_raw 失敗）のみ。
- `sb_enqueue` を明示指定した場合のみ `class_respondsToSelector` / `respondsToSelector:` を確認して `_enqueueHIDEvent:` を呼ぶ（安全・クラッシュなし）。`_handleEventQueue:` / `sendEvent:` は probe のみ。
- 注意: dispatch 呼び出しが返れば `ok:true` だが配送は保証しない。テストビュー（`test_tap`/`test_drag`）かゲーム UI で確認する。

### 2.2 使用 IOHID シンボル・フィールド・mask

- `IOHIDEventSystemClientCreate` / `IOHIDEventSystemClientDispatchEvent`
- `IOHIDEventCreateDigitizerEvent(alloc, ts, type=3(hand), index=0, identity=1, handMask, buttonMask=0, x,y,z=0, tipPressure=0, barrelPressure=0, range=0, touch, options=0)`
- `IOHIDEventCreateDigitizerFingerEvent(alloc, ts, index=fingerId+1, identity=fingerId+3, fingerMask, x,y,z=0, tipPressure=0, twist=0, range, touch, options=0)`
- `IOHIDEventAppendEvent(hand, finger, copy)`、`IOHIDEventSetSenderID`、`IOHIDEventSetIntegerValue`（`0xB0019=1`, `4=1`）、`IOHIDEventSetFloatValue`（`0xB0014/0xB0015=0.04`）、`IOHIDEventCreateData` / `IOHIDEventCreateWithBytes`
- senderID: SpringBoard 内で `AppleMultitouchDevice` の IORegistry entry ID を取得（`IOServiceMatching` → `IOServiceGetMatchingService(0, ...)` → `IORegistryEntryGetRegistryEntryID` → `IOObjectRelease`）。失敗時 `0x8000000817319372` フォールバック。`config`/`senderId` で上書き可。実機で `ioregistry:AppleMultitouchDevice` 取得を確認済み。

| phase | hand mask | hand range/touch | finger mask | finger range/touch |
|---|---|---|---|---|
| down | `0x02` | 0 / 1 | `0x03` | 1 / 1 |
| move | `0x04` | 0 / 1 | `0x04` | 1 / 1 |
| up | `0x02` | 0 / 0 | `0x03` | 0 / 0 |
| cancel | `0x02` | 0 / 0 | `0x83` (Cancel bit) | 0 / 0 |

finger id 0..7（8 本）。index=id+1、identity=id+3。**予約 finger id**: `id 5 = TapSpam 連打`, `id 6 = AutoAim ドラッグ`, `id 7 = extra/reserved`, `id 0 = 通常タップ`。物理指は通常 index 1.. / identity 2.. を使うため、旧既定の id0/1（index1/2, identity3/4）は物理指と衝突し得た（実機で AutoAim の固定 id1 が物理操作と競合）。`touchinject_status` の `reservedIds` と `fingerMap [{id, fingerIndex, identity, role, reserved}]` に全対応を出す（config に `tapspamFingerId:5`, `autoAimFingerId:6`）。**起動時クリーンアップと `cancel_all` は id 0..7 全てに up→cancel を送る**（touch/range=0 なので新しい押下は作らない）。

---

## 2.3 物理タッチ検知 API（AutoAim と物理操作の競合対策, 2027-01-01）

### 2.3.1 目的
AutoAim の合成タッチ（finger id 6）とユーザーの物理操作（移動パッド / 射撃 / 視点 / ADS）が競合し、
「こちらの操作が通らない」「AutoAim が物理タッチ中に暴走する」問題への対策。native 側で
**合成 finger と物理 finger を分離**し、**物理タッチのアクティブ状態を JS から 1 tick 以内に読める API** を提供する。
native が AutoAim 合成 finger を勝手に cancel することはない（JS が `touch.physicalActive()` を見て即 release する）。

### 2.3.2 公開 API
- C API (`jinsb/TouchInject.h`):
  - `int touchinject_physical_active(void)` — 物理指（合成 finger を除く）が 1 本以上ダウン中なら 1。モニタを遅延起動する。
  - `NSDictionary *touchinject_physical_status(void)` — 下記 physical 情報 + reservedIds/logTag。
- JS (`jinsb/Script.m` の `touch` オブジェクト):
  - `touch.physicalActive()` → `bool`（1 tick 以内に反映。AutoAim の毎 tick チェック用）
  - `touch.physicalStatus()` → dict
  - `touch.status()` は従来どおり `touchinject_status()` 全体を返し、`physicalActive`, `physicalTouchCount`,
    `physicalFingerIds`（identity の配列）, `physicalFingers`（`{index, identity}` 配列）, `physicalDetect`,
    `reservedIds`, `fingerMap` を含む。
- `touchinject_status()` / `touchinject_physical_status()` の physical フィールド:
  - `physicalActive: bool`, `physicalTouchCount: int`, `physicalFingerIds: [identity...]`, `physicalFingers: [{index, identity}...]`
  - `reservedIds: {default:0, tapspam:5, autoaim:6, extra:7}`
  - `fingerMap: [{id, fingerIndex, identity, role, reserved}...]`（id0..7、index=id+1, identity=id+3）
  - `physicalDetect`:
    - `source`: `"hid_monitor"`（ローカル HID モニタ）/ `"service_poll"`（SpringBoard IOHID service polling）/ `"enqueue_hook"`（SpringBoard `_enqueueHIDEvent:` hook、SpringBoard 宛てイベントのみ）/ `"none"`
    - `sources {hidMonitor, servicePoll, enqueueHook}`（各 digitizer event 数）、`lastActivityAt`, `error`
    - `hidMonitor {attempted, started, available, running, failed, client, client2, clientCount, matchingSet, callbackCount, events, digitizerEvents, fingerEvents, syntheticIgnored, adds, removes, updates, errors, lastEventAt, lastType, lastIndex, lastIdentity, lastRange, lastTouch, lastMask, symbols {clientCreate, createSimpleClient, setMatching, setDispatchQueue, registerEventBlock, registerCallback, scheduleRunLoop, getType, getIntegerValue, getChildren, createWithBytes}, error}`
    - `servicePoll {attempted, available, ready, matchingSet, clientDedicated, client, service, services, serviceMatched, conformServiceIds, symbols {copyServices, arrayCount, arrayAt, conforms, registryID, copyEvent, getType, createData, cfRetain}, polls, events, nulls, parsed, digitizerEvents, fingerEvents, physicalSamples, syntheticIgnored, errors, lastPollAt, lastEventAt, lastType, lastChildren, lastIndex, lastIdentity, lastRange, lastTouch, lastMask, lastParentType, lastParentIndex, lastParentIdentity, lastParentMask, lastParentRange, lastParentTouch, lastParentChildren, lastParentAt, lastSenderID, error}`
    - `enqueueHook {attempted, installed, confirmed, events, digitizerEvents, fingerEvents, syntheticIgnored, lastEventAt, errorCode, error}`
    - `tracker {count, adds, removes, updates, ignoredSynthetic, ignoredInvalid, seq}`
  - `config`: `tapspamFingerId:5`, `autoAimFingerId:6`。

### 2.3.3 検知方式（2 系統）
1. **ローカル IOHIDEventSystemClient event monitor（jinsb 内）**:
   - `IOHIDEventSystemClientCreate` → `IOHIDEventSystemClientRegisterEventCallback` →
     `IOHIDEventSystemClientScheduleWithRunLoop(client, CFRunLoopGetCurrent(), kCFRunLoopDefaultMode)` を
     専用 CFRunLoop スレッドで実行。受信した `IOHIDEventTypeDigitizer (11)` イベントの子 finger イベント（またはイベント自身）から
     digitizer field `Index=0x000B0005`, `Identity=0x000B0006`, `EventMask=0x000B0007`, `Range=0x000B0008`, `Touch=0x000B0009`,
     `Type=0x000B0004` (3=hand, 2=finger) をローカル IOKit 関数で読む。
   - **合成 finger の除外**: `ti_synthetic_finger_matches(index, identity)` が id 0..7 のいずれかの予約ペア
     （index=id+1, identity=id+3）に一致するサンプルは無視し `syntheticIgnored` に数える。物理 finger のみ
     `TiPhysicalTracker` に追加/更新/削除する。
   - 権限/サンドボックスで `IOHIDEventSystemClientCreate` が NULL を返す・イベントが来ない場合は
     `hidMonitor.available/running/events/error` に理由を出す（クラッシュしない）。
2. **SpringBoard `UIApplication -_enqueueHIDEvent:` hook**:
   - 遅延インストール（`MSHookMessageEx`、元 IMP を呼んだ後に観測のみ）。`IOHIDEventGetType` で digitizer だけを選び、
     `IOHIDEventCreateData` でシリアライズ → `CFDataGetLength/GetBytePtr` → `rl_scratch` 経由で jinsb にコピー →
     ローカル `IOHIDEventCreateWithBytes` で再構築して上記と同じローカルパーサで index/identity/eventMask/range/touch を読む。
     synthetic 予約ペアは同様に除外。hook が設置できなかった場合は `enqueueHook.error` に理由（`[HOOK]` ログ参照）。
   - SpringBoard の UIApplication に届く digitizer イベント（SpringBoard 上の overlay 等）を観測する。ゲームプロセスの
     UIApplication に直接配送されるタッチは SpringBoard には届かない場合があるため、その場合は方式 1 のローカルモニタが必要。
   - どちらか一方でも物理 finger を観測できれば `physicalActive` が true になる（加算・冪等 update）。

### 2.3.4 状態機械（`TiPhysicalTracker`, ホストテスト済み）
- `ti_physical_update(t, index, identity, range, touch, cancelled)`:
  - `(index,identity)` が合成予約ペア → `TI_PHYS_IGNORED_SYNTHETIC`（tracker 不変、`ignoredSynthetic++`）。
  - `(0,0)` の hand イベントは無視。
  - `range && touch && !cancelled` のダウン/移動 → 未登録なら追加（`TI_PHYS_ADDED`, 最大 16 本）、既存なら更新（`TI_PHYS_UPDATED`）。
  - range/touch 0 または cancel → 既存なら削除（`TI_PHYS_REMOVED`）。
- `physicalActive = count > 0`、`physicalTouchCount = count`、`physicalFingerIds = identity 配列`。
- 起動時/Inject 時に tracker をリセット。予約ペア（id5 TapSpam, id6 AutoAim, id7 extra）は決して物理に数えない。
- host tests: `tools/test_touchinject_core.c` に予約 ID/マッピング、合成ペア除外、物理 down/update/up/cancel、複数指、
  合成嵐（AutoAim/TapSpam 120 サンプル）中の count 不変、16 本上限を追加（Core テスト 89 チェック）。

### 2.3.5 使い方（AutoAim JS 側: polyp 変更）
- AutoAim の finger id を **6** に変更（`TI_FINGER_ID_AUTOAIM`; 予約 index7/identity9）。TapSpam は **5**（index6/identity8）。
- AutoAim の制御 tick で `touch.physicalActive()` が true なら、その tick で `autoAimReleaseTouch('physical-active')`
  （`touch.up`→失敗時 `touch.cancel`、必要なら `cancel_all`）し、物理タッチが解除されるまで AutoAim の down/move を止める。
- 物理指と AutoAim の合成指が別 index/identity なので、ゲームがマルチタッチ対応なら物理操作（移動/射撃/ADS/視点）と
  AutoAim が同時に存在しても別タッチとして扱われる。

### 2.3.7 実機 iPhone17 (iOS 27.2.1) 検証で判明した不具合と修正（2027-01-01, IPA 198f66c9）

#### 症状（実機）
- 新 IPA（4,510,131 / 198f66c9）を iPhone17（論理 874x402 landscape, iOS 27.2.1）で確認:
  - 物理指を押しっぱなしでも `touch.status().physicalActive=false`, `physicalTouchCount=0`, `source="none"`。
  - `hidMonitor`: `started=1, running=1, available=1, symbols全部1, client=5017371904` だが **`events=0, fingerEvents=0, digitizerEvents=0, callbackCount=0`**。
  - `enqueueHook`: `installed=1, confirmed=1` だが **`events=0`**（合成 MCP `touch_inject down` id0 でも 0）。
  - ゲームは物理タッチを通常どおり受け操作できる（タッチは Game プロセスへ直接配送されている）。
- 原因:
  1. ローカルモニタが `IOHIDEventSystemClientCreate` の後で **`IOHIDEventSystemClientSetMatching` を呼んでいなかった**ため、サービスにマッチせずイベントコールバックが 0 件だった。
  2. SpringBoard の `UIApplication -_enqueueHIDEvent:` は SpringBoard 宛て（オーバーレイ等）のイベントしか受けない。ゲーム宛ての物理タッチはゲームプロセスの UIApplication に直接届くため、SpringBoard の UIApplication フックは 0 件のまま（合成 TouchInject タッチもゲーム宛てなら同様）。

#### 修正内容
1. **ローカルモニタの matching 修正**（`ti_phys_monitor_thread` / `ti_phys_make_matching`）:
   - `IOHIDEventSystemClientCreate` の後、`IOHIDEventSystemClientSetMatching(client, dict)` を呼んでから callback 登録 → runloop schedule を行う。
   - digitizer matching dictionary: `{PrimaryUsagePage: 0x0D, PrimaryUsage: 0x04}`（touchscreen）と `{PrimaryUsagePage: 0x0D}`（全 digitizer）の 2 クライアントを作成（`IOHIDEventSystemClientCreateSimpleClient` があれば 2 台目に使用）。同じ callback/parser に接続するので、どちらかが一致すれば event が届く（tracker は冪等 update なので重複安全）。status に `clientCount`, `matchingSet`, `callbackCount` を追加。
   - `IOHIDEventSystemClientSetMatching` / `CreateSimpleClient` / `SetDispatchQueue` の有無を status `symbols` に出す。schedule が無ければ `SetDispatchQueue` にフォールバック。
2. **SpringBoard IOHID service polling フォールバック**（`ti_phys_poll_init` / `ti_phys_poll_once` / `ti_phys_poll_pulse`）:
   - ローカルモニタの `digitizerEvents` が 0 の間だけ、`touch.physicalActive()` / `touch.status()` / `touch.physicalStatus()` 呼び出し時に SpringBoard 側の既存特権 IOHID クライアントでサービスを走査し、最新 digitizer event を取得する。
   - 手順: `IOHIDEventSystemClientCopyServices` → 各サービスに `IOHIDServiceClientConformsTo(service, 13, 4)`（usagePage 0x0D, usage 0x04）→ `IOHIDServiceClientGetRegistryID(service)` が `senderId`（AppleMultitouchDevice）と一致するものを選択（無ければ最初の touchscreen サービス）→ `IOHIDServiceClientCopyEvent(service, 11, 0, 0)`（4 引数 raw call `ti_sb_call4`）→ `IOHIDEventCreateData`/`CFDataGetLength`/`CFDataGetBytePtr`/`memcpy` で jinsb にコピー → ローカル `IOHIDEventCreateWithBytes` → 既存 digitizer parser（予約 finger ペア除外）→ `CFRelease(event)`。
   - ポーリングは 8ms throttle。`servicePoll {attempted, available, ready, client, service, services, serviceMatched, conformServiceIds (ConformsTo 0x0D/0x04 の registry ID 一覧), symbols, polls, events, nulls, parsed, digitizerEvents, fingerEvents, syntheticIgnored, errors, lastPollAt, lastEventAt, lastType, lastChildren, lastIndex, lastIdentity, lastRange, lastTouch, lastMask, lastParentType/Index/Identity/Mask/Range/Touch/Children/At, lastSenderID, error}` を status に出す。`CopyEvent` が NULL の間は `nulls` が増える（指を置くと `events/parsed` が増え、離すと `lastRange/lastTouch` が 0 の up event になる）。
   - ローカルモニタが **物理（合成以外）サンプル** を最近 1 秒以内に観測したらポーリングは止める（`hidMonitor.localPhysicalSamples/localPhysicalLastAt`。合成イベントだけ見えている状態ではポーリングを止めない）。`source` は `hid_monitor` > `service_poll` > `enqueue_hook` の優先。ポーリング用クライアントは専用の `IOHIDEventSystemClientCreate` + `IOHIDEventSystemClientSetMatching`（`servicePoll.matchingSet/clientDedicated`）を優先し、失敗時は既存クライアントを使う。
3. **デバッグ情報 / ログ**:
   - status の `physicalDetect.sources` に 3 経路の digitizer event 数、`hidMonitor.callbackCount/matchingSet/clientCount/errors`、`servicePoll.*` を追加。
   - ログ: `[touchinject] physical monitor start: client=... simple=... setMatching=... schedule=... setQueue=... registerBlockSymbol=...`、`[touchinject] physical service poll ready: services=... service=... sender=... copyEvent=... registryIDFn=...`、初回イベント `physical hidMonitor first event type=...` / `physical servicePoll first event type=...`、active 遷移 `physicalActive 0 -> 1 count=... source=... index=... identity=... range=... touch=... mask=...`。
4. **合成 finger 除外は不変**: 予約ペア id0..7（index=id+1, identity=id+3）は parser で無視し `syntheticIgnored` に計上。物理指のみ tracker に入る。

#### 実機確認手順（Breaker, iPhone17 iOS27.2.1 / 新 IPA）
1. Inject 後、指を置く前に `touch.physicalStatus()` を取得し、`physicalDetect.hidMonitor {matchingSet:true, clientCount>=1, symbols.setMatching:true}`、`servicePoll {available/ready, services, serviceMatched, symbols.copyEvent:true, error:""}` を確認（0 の場合は error/symbols を報告）。
2. ゲーム画面上で指を押しっぱなしにする → `touch.status()`（または AutoAim ON で毎 tick `touch.physicalActive()`）:
   - `physicalActive:true`, `physicalTouchCount>=1`, `physicalFingers` に物理 index/identity、`physicalDetect.source` が `"hid_monitor"` または `"service_poll"`、該当 source の `events/digitizerEvents/fingerEvents > 0`、`tracker.adds > 0`、`seq > 0`。
   - ログに `physical monitor start` / `physical service poll ready` / `physicalActive 0 -> 1` / first event のいずれかが出る。
3. 指を離す → `physicalActive:false`, `physicalTouchCount:0`, `physicalFingerIds:[]`, `tracker.removes > 0`、status の `lastRange/lastTouch` が up を示す。
4. 物理指なしで MCP `touch_inject {"action":"down","id":0,"x":...}` → `physicalActive` は false のまま、`syntheticIgnored/ignoredSynthetic` が増え、tracker count は増えない（`up` でも同様）。
5. AutoAim ON で物理指により視点/移動/射撃/ADS を操作 → AutoAim は `pausedReason:"physical_touch"`, `touchDown:false`, finger id6 release、リリース後 120ms で再ロック。物理操作が優先され、合成ドラッグでエイムが吹っ飛ばない。
6. すべて 0 のままの場合: `touch.physicalStatus()` 全体（`hidMonitor`, `servicePoll`, `enqueueHook`, `tracker`）と `[touchinject]` ログ、iPhone17/iOS27.2.1 を報告。次の候補は SpringBoard 側 `IOHIDEventSystemClientRegisterEventBlock`（matching + main runloop）またはゲーム側入力構造体の外部読み。

### 2.3.6 実機同時操作テスト（Breaker / オーナー）
1. Inject 後、`touch_inject {"action":"status"}` / `touch.physicalStatus()` で `reservedIds`, `fingerMap`,
   `physicalDetect.hidMonitor` / `enqueueHook` の `available/installed/running/events` を確認。
2. 物理指を画面（ゲームの移動パッド/射撃/視点/ADS 上）に置く → `touch.physicalStatus()` で `physicalActive:true`,
   `physicalTouchCount > 0`, `physicalFingerIds` に index/identity が入る。指を離す → false/0。
3. 物理指なしで `touch_inject tap`（合成 id0）や AutoAim の id6 down/move → `physicalActive` は false のまま
   （合成 finger は除外されている）。`TouchInject` テストビュー表示中の合成タップでも physical に数えないこと。
4. AutoAim ON（id6）でカメラが動いている最中に、物理指で移動パッド/射撃/視点/ADS を操作:
   - JS が `physicalActive()` を検知して AutoAim finger を即 release し、物理操作が通る（弾が出る/移動できる/視点が動く）。
   - 物理指を離すと AutoAim が再開（設定 ON のまま）。
   - 起きるべきでない症状: 物理操作が無反応、AutoAim が maxStep 飽和で暴走、`touch.status().residualDown:true`。
5. detect が 0 のままの場合: `physicalDetect.hidMonitor {available, started, running, events, digitizerEvents, error}` と
   `enqueueHook {installed, confirmed, events, error}`、`[touchinject]` ログ、`TouchInject`/TapSpam の状態を報告
   （iOS の HID モニタ権限/サンドボックスや SpringBoard へのゲームタッチ配送経路により、両方式ともゲーム領域の
   物理タッチを観測できない可能性がある。その場合は SpringBoard 側 HID モニタ/`_handleHIDEvent:` 経路の追加調査が必要）。

---

## 2.4 物理指 + 合成 finger の同時マルチタッチ修正（2027-01-01）

### 2.4.1 実機で確定した症状（Breaker / iPad13,4 / iOS 27.2.1）
- 合成単体: 中央 `(597,417)→(720,417)` id6 → yaw -22.2°（iohid_local）/ -28.2°（iohid_sb）。正常。
- 合成2本: id0 を射撃ボタン `(136,298)` に down 保持 + id6 を中央から右へ 120px drag → yaw -24.5°。正常（当時 id0 が保持され続けたかは未確認）。
- **物理1本 + 合成1本**: オーナーが射撃ボタンを物理指で押しっぱなし（弾が減り物理射撃は機能）の状態で、合成 id6 を中央に down→move 120px → **yaw -0.14°（回らない）**、up→再down→move → **yaw -0.75°**。TouchInject の `downFingers` には id6 active、counts 一致、residual 0。
- AutoAim の「射撃ボタンを物理長押し中に、ドラッグが射撃ボタン位置から始まる」症状と整合。**物理指1本がアクティブな間、合成 finger の down/move/up が独立した2本目のタッチとしてゲームに届いていない**。

### 2.4.2 原因の整理
- 旧実装の合成 hand event は `hand index=0, identity=1`（物理 AppleMultitouchDevice の hand collection と同一の可能性が高い）で、各イベントの子 finger は **1本だけ**だった。
- HID digitizer の hand event はコレクションの状態スナップショットとして扱われる。物理ハードウェアのレポート（物理指のみ）と合成レポート（合成指のみ）が同じ sender/hand collection 上で交互に届くと、片方の指が消されたり、合成 finger の move が既存の物理 finger にマージ/上書きされる（合成2本は最新の指 id6 だけが動き続けるため回転し、id0 の保持は失われていた可能性）。
- ZXTouch / ios-mcp 系の実装は `hand index=99`, hand `EventMask=0x23`, `Range/Touch=1`, IsDisplayIntegrated=1, Type=1 とし、**現在アクティブな全 finger を毎イベントの子として再掲**している。本修正はこの構造へ寄せ、さらに hand identity を `0x100` にして物理 hand と完全に分離する（status の `physicalDetect.servicePoll.lastParentIndex/Identity` と `dispatch.last.handIndex/handIdentity` で実機比較可能）。

### 2.4.3 修正内容（`e967d9a` 以降の native 変更）
1. **合成 hand collection の予約**:
   - 既定 `handIndex=99`, `handIdentity=0x100`（物理 hand は通常 index 0/1, identity 1）。`touchinject_config(@{@"handIndex":@99, @"handIdentity":@0x100, @"includeActive":@YES})` で A/B 変更可能（status `config` / `dispatch` に反映）。
   - 子 finger の予約 index/identity は従来通り `id+1` / `id+3`（id5 TapSpam→index6/identity8、id6 AutoAim→index7/identity9）。
2. **全アクティブ synthetic finger のスナップショット**（`TiDispatchPlan` / `ti_build_dispatch_plan`）:
   - jinsb の `gState.fingerActive[]` / `fingerRawX[]` / `fingerRawY[]` から、対象 finger を先頭に、他のアクティブ synthetic finger を down 相当（mask=range|touch=3, range=1, touch=1）で子に追加（`includeActive:true` 既定）。対象の down/move/up/cancel は先頭の子に従来 mask で入れる。
   - `hand` 親は `IOHIDEventCreateDigitizerEvent(alloc, ts, Hand, handIndex=99, handIdentity=0x100, eventMask=0, buttonMask=0, x=y=0, range=0, touch=0, 0)` で作成し、`IsDisplayIntegrated(0xB0019)=1`, `Type(0x4)=1` を設定。全子を append 後、`EventMask(0xB0007)=0x23` (Range|Touch|Identity), `Range(0xB0008)=1`, `Touch(0xB0009)=1` を常に設定する（ZXTouch/ios-mcp 同様。最後の up でも parent の aggregate Range/Touch を 0 にしない＝物理指への波及防止。`.dispatch.last.parentRange/parentTouch` は常に 1）。
   - 子 finger は `IOHIDEventCreateDigitizerFingerEvent(alloc, ts, index, identity, eventMask, rawX, rawY, 0,0,0, range, touch, 0)` + `IsDisplayIntegrated=1` + major/minor radius 0.04。子の `Type(0x4)` は上書きしない（factory の Finger=2 のまま）。**up の mask は `Touch(2)`（range=0/touch=0、ZXTouch/ios-mcp と同一）、cancel は 0x83**。
   - `iohid_local`（jinsb で構築→`IOHIDEventCreateData`→SpringBoard で `IOHIDEventCreateWithBytes`）と `iohid_sb`（SpringBoard 内で直接構築）の両経路を同じ plan で生成。`sb_enqueue` も同 plan を使用。
3. **status / 結果 / ログ**:
   - `touch.status().dispatch` = `{handIndex, handIdentity, includeActive, last {valid, targetFinger, phase, handIndex, handIdentity, parentMask, parentRange, parentTouch, childCount, activeAfter, at, children [{id,index,identity,eventMask,range,touch,rawX,rawY}]}}`。
   - phase 結果にも `handIndex`, `handIdentity`, `childrenCount`, `activeAfter`, `children []` を追加。
   - ログ `[touchinject] down sent api=... finger=... ... hand=99/0x100 children=2 activeAfter=1`。物理イベント側は `physicalDetect.{hidMonitor,servicePoll}.lastParentType/Index/Identity/Mask/Range/Touch/Children/At` と初回ログ `[touchinject] physical parent (servicePoll): type=... index=... identity=... mask=0x... range=... touch=... children=...` を追加（物理 hand index/identity と child index/identity を合成と比較できる）。
4. **合成 finger 除外は不変**: 物理検知 parser は合成 reserve ペア id0..7 を除外。`physicalActive` が true の間も AutoAim は v1.1.21 方針で停止しない（診断専用）が、合成ドラッグが物理指と独立に回転することが前提。

### 2.4.4 実機確認手順（Breaker / オーナー, 新 IPA）
1. **物理射撃 + 合成ドラッグ**（最重要）: オーナーが射撃ボタンを物理指で長押し（弾が減ることを確認）したまま、MCP/スクリプトで `touch_inject down id6 (597,417)` → `move id6 (720,417)` を数 step。**yaw が15°以上変化**し、射撃も継続、`touch.status().downFingers` に id6 active、up 後 `residualDown:false`、`dispatch.last` が `handIndex:99, handIdentity:256, childCount>=1, children[0].id==6` であることを確認。
2. **合成2本の保持確認**: id0 を射撃ボタンに down 保持 → id6 を中央 down→move。`dispatch.last.children` に id0 と id6 の両方が入り、id6 move 中も弾が減り続け（id0 が消されない）、yaw が回ることを確認。up 後 residual 0。
3. **物理検知の診断**: 指を置いている間 `touch.physicalStatus()` の `physicalDetect.servicePoll {events, digitizerEvents, lastParentIndex, lastParentIdentity, lastParentType, lastParentMask, lastParentRange, lastParentTouch, lastParentChildren}` / `hidMonitor.*` / `sources` を確認。`physicalActive:true` になること、物理 hand index/identity が合成の 99/0x100 と異なることを確認。合成 finger id6 の index7/identity9 と物理 child index/identity が衝突していないかも比較。
4. **改善しない場合の A/B テスト**（MCP `touch_inject {"action":"config", ...}` で即変更可能）:
   - `{"handIndex":99,"handIdentity":1}`（ZXTouch と同じ identity=1）
   - `{"handIndex":1,"handIdentity":1}` / `{"handIndex":0,"handIdentity":1}`（旧相当）
   - `{"handIndex":99,"handIdentity":257,"includeActive":false}`
   - `{"senderId":"0x8000000817319372"}`（ios-mcp/Cmd.m 固定 sender。現在の senderId と異なる場合の切り分け）
   - それぞれ物理射撃保持+合成 id6 drag を試し、`dispatch` / `physicalDetect` / ログを共有。それでも回らない場合は sender 単位のタッチ状態分離（第2の digitizer sender/service が必要）またはゲーム側タッチ所有権が次の調査候補。

---

### 2.4.5 合成 up/cancel の物理タッチ非干渉と cancel-all 廃止（2027-01-01 追加）

#### 背景（オーナー仮説「up が物理タッチに干渉していたのでは？」）
物理指押下中に合成 finger の down/move が効かない問題に加え、**合成 finger の up/cancel が物理タッチを終了・乗っ取り・破壊していないか**を調査・対策した。特に AutoAim の旧 `autoAimReleaseTouch` は up 失敗 → `touch.cancel({id})` → さらに失敗で `touch.cancel({})`（全 finger cancel）/cancel-all を呼んでいた。また TouchInject の旧 `cancel_all` は id 0..7 全員に blind な up+cancel（16 イベント）を送っていた。これらは物理指や他 owner の合成指に波及する危険があるため廃止した。

#### 修正内容
1. **HID up/cancel イベントを reference 実装に合わせて厳密化**:
   - 子 finger の up は `eventMask=TI_DIGITIZER_EVENT_TOUCH (0x02)`, `range=0`, `touch=0`（ZXTouch / ios-mcp と同じ）。down は `0x03/range=1/touch=1`、move は `0x04/range=1/touch=1`、cancel は `0x83/range=0/touch=0`。
   - **hand parent は常に `EventMask=0x23`, `Range=1`, `Touch=1`**（`parentRange=1`, `parentTouch=1`）。最後の up/cancel でも parent aggregate を 0 にしない（親 hand の range/touch=0 が物理指を含む digitizer state 全体の終了と解釈されるのを避ける）。対象 finger の子だけが range/touch=0 になる。
   - hand collection は予約 `handIndex=99`, `handIdentity=0x100`、子は予約 index=id+1 / identity=id+3（id5 TapSpam→6/8、id6 AutoAim→7/9、id7→8/10）。物理 hand/child との衝突有無は `physicalDetect.{hidMonitor,servicePoll}.lastParentIndex/Identity/Type/Mask/Range/Touch/lastIndex/Identity/.../lastSenderID/conformServiceIds` と `dispatch.last` で比較できる。
   - 合成 up/cancel は必ず該当の合成 finger id の子にだけ作用し、他にアクティブな合成 finger があればその子は mask=3/range=1/touch=1 のまま同封される。
2. **`touchinject_cancel_all` を active-only 化（blind up/cancel 全廃）**:
   - 旧: `ti_cancel_all_finger_ids` の 8 id 全員に up→cancel を無条件送信（`sent=16`）。
   - 新: `gState.fingerActive[fid]` が立っている **現在アクティブな合成 finger だけ** を対象に、cancel（失敗時のみ同じ id の up フォールバック）を送る。非アクティブ id は `skippedInactive` に数え、**HID イベントを一切送らない**。アクティブが 0 本なら `sent:0, errors:0, ok:true` で HID イベント 0 件（ローカル状態リセットのみ）。
   - 結果: `{ok, action:"cancel_all", fingers:[{id, uprightX, uprightY, activeAtStart, cancelOk, upFallbackOk, upOk, cancelError, upError, api}], fingerCount (=active), activeAtStart, skippedInactive, noBlindEvents:true, sent, errors, stateReset:true, released, residualRisk, counts, error}`。ログは `[touchinject] cancel_all: active=%d skipped=%d sent=%d errors=%d ok=%d noBlind=1`。
   - Inject/load 時 cleanup は active=0 なので **HID イベント 0 件**を送り `status.initCleanup {done:true, ok:true, sent:0, errors:0, skippedInactive:8, noBlindEvents:true}` を残す（旧 sent:16 は廃止）。物理指が残っていても起動時 cleanup が触らない。
   - `cancel`（MCP/`touch_inject` の id 省略 or `all:true`）も同じ active-only `touchinject_cancel_all` を使う。
3. **Script.m `touch` JS API**:
   - `script_touch_release_owner(identifier)` / `script_touch_release_all()` は所有 finger を 1 本ずつ `touchinject_phase("cancel", ...)` するだけ。`touchinject_cancel_all(nil)` フォールバックを削除。
   - `touch.cancel()`（id 省略）/ `touch.cancel({all:true})` は **その script が所有する合成 finger のみ**を個別 cancel（`{ok, action:"cancel", scope:"owned", fingerCount, sent, errors, fingers:[{id, ok, error, api}], error}`）。グローバルな cancel-all は JS API から呼ばない。`touch.cancel({id:6})` は id 指定の合成 finger 1 本のみ。
4. **AutoAim JS (`source/tweaks/KnivesESP/tweak.js`)**:
   - `autoAimReleaseTouch` の up 失敗時は **`touch.cancel({id:6})` のみ**。`touch.cancel([])` の all-finger cancel フォールバックを削除（失敗は lastError に記録し、他 finger/物理には一切送らない）。v1.1.22 は物理 touch で停止しない方針のため、解除時は常に id6 だけを対象にする。
   - `autoAimRecenterTouch` / recenter 失敗経路は `autoAimReleaseTouch` 経由で同じ安全動作。
5. **TapSpam**:
   - `tsp_release_pending`: cancel(id5)→up(id5) のみ。両方失敗しても `touchinject_cancel_all` は呼ばず `pending release FAILED ... no all-finger cancel fallback` を記録。
   - `tsp_do_tap_up` の up 失敗時: cancel(id5) のみ。両方失敗でも cancel_all しない。
   - `tapspam_cancel` (MCP cancel/stop): abort 後、未解放 pending があった場合のみ id5 を単独 cancel。status は `fingerCancelOk` / `fingerCancelSent` / `cancelAllDisabled:true`。
   - コンストラクタの init cleanup は cancel_all を呼ばず「no blind synthetic up/cancel」の no-op 記録。
6. **TapSpam 以外のネイティブ経路**: `touchinject_phase("up"/"cancel", id)` は対象 finger の子だけを range/touch=0 にし、parent hand は 1/1 のまま。active-only cancel_all 以外に 0..7 へ blind event を送る経路はない。

#### 実機確認手順（Breaker / オーナー）— up/cancel 干渉の切り分け
1. **物理射撃保持中に合成 id6 を down→（move なし）→up**:
   - オーナーが射撃ボタンを物理指で押しっぱなし（弾が減り続ける）状態で、MCP/スクリプトから `touch_inject down {x:597,y:417,id:6}` → 約100ms 後 `touch_inject up {x:597,y:417,id:6}`（move なし）。
   - 物理射撃が**継続**して弾が減り続け、カメラ/武器状態が変化しないこと。`touch.status().dispatch.last` が up 時 `targetFinger:6, phase:2, parentMask:0x23, parentRange:1, parentTouch:1`, children の id6 が `eventMask:2, range:0, touch:0` であること。
   - もし射撃が止まる/カメラが動く場合は、その直前の `touch.status().dispatch.last`、`physicalDetect`（`servicePoll/hidMonitor` の `lastParent*/lastIndex/Identity/lastSenderID/events`）、`[touchinject]` ログ、`[tapspam]` ログを共有。
2. **物理押下中に id6 down→move→up→再 down**:
   - 合成 drag が期待通りカメラを回し（yaw >15°）、`up` 後も物理射撃が途切れず、再 down も独立して効くこと。`down/up` ごとに `dispatch.last.children` の id6 が正しい mask/range/touch で、他にアクティブな合成 finger（id5 等）があれば同封されていること。
   - `touch.status().downFingers` / `residualDown:false` / `initCleanup.sent:0` を確認。
3. **cancel-all の物理非干渉**:
   - 物理指のみ押下中（合成 finger なし）に MCP `touch_inject {"action":"cancel_all"}` → 応答 `{ok:true, fingerCount:0, skippedInactive:8, sent:0, noBlindEvents:true}`、物理射撃/操作が変化しないこと、`initCleanup.sent===0`。
   - 合成 id6 down 保持中に cancel_all → `fingerCount:1, fingers[0].id:6, sent>=1`（cancel 成功で 1）、物理 finger は継続。ログ `cancel_all: active=1 skipped=7 sent=1 errors=0 ok=1 noBlind=1`。
4. **AutoAim/TapSpam の per-finger 解放**:
   - AutoAim OFF/停止や up 失敗時でも `touch.cancel({})` が飛ばないこと（`touch.status()`/ログ、AutoAim status `lastError`）。TapSpam `{"action":"cancel"}` は `fingerCancelOk:true`, `cancelAllDisabled:true`、pending がなければ `fingerCancelSent:false`（id5 への余計な cancel を送らない）。
   - JS から `touch.cancel({})` を明示した場合は `scope:"owned"` で所有合成 finger のみ対象、物理には影響しないこと。

---

## 3. 座標系とテストビューの座標記録（修正済み）

MCP / C API の `x,y` は既定で **upright logical points**（現在の UI 向きの論理座標。ESP シーン座標と同じ。例 iPad13,4 ランドスケープ 1194×834、iPhone 17 ランドスケープ 874×402）。

| `space` | 入力の意味 |
|---|---|
| `upright`（既定） | 現在の UI 向きの論理 pt。`(0,0)` がユーザーから見た左上。 |
| `natural` | 自然向き（ポートレート）の pt（iPad13,4 は 834×1194、iPhone 17 は 402×874）。 |
| `normalized` | 現在の upright 画面に対する 0..1（x は upright 幅、y は upright 高さ）。 |

- 回転は `-[UIApplication activeInterfaceOrientation]`（1→0°, 2→180°, 3→90°, 4→270°）優先、`UIDevice` → `FBSOrientationObserver` → active `UIWindowScene` → 前回値。natural サイズは `[UIScreen mainScreen].bounds`。
- 回転表（TouchGuardCore / ScriptCanvas と同じ）: 90 → natural `(natW - ly, lx)`、180 → `(natW - lx, natH - ly)`、270 → `(ly, natH - lx)`。
- **raw HID 座標**は natural ポートレート軸の 0..1（`rawX = naturalX / naturalW`, `rawY = naturalY / naturalH`）。DPR（2x/3x）は logical pt に影響しない（raw 正規化は scale 非依存。ホストテストで確認）。例: iPad13,4 ランドスケープ中心 upright `(597,417)` → natural `(417,597)` → raw `(0.5,0.5)`。

### 3.1 `testView.lastPoint` の不一致原因と修正（重要）

- テストビューは中央の**小窓**（upright 最大 220×136pt、自然ウィンドウでは frame `(349,487,136,220)`）。`-[UITouch locationInView:nil]` は画面座標ではなく**そのウィンドウのローカル座標**を返す（中心タップで `(68,110)`）。
- 旧実装は `(68,110)` をそのまま画面座標として変換し、`natural (68,110)` → `upright (110,766)` を記録していた（実機の `lastPoint` と一致）。
- 新実装: `ti_window_local_to_natural(mode, rot, natW, natH, frameX, frameY, localX, localY, &nx, &ny, &ux, &uy)` で **window-local + window.frame origin** を足してから変換。
  - natural モード窓: `screen = frame + local` → natural = screen → upright = natural_to_logical。
  - rotated モード窓: `screen = frame + local` → upright = screen → natural = logical_to_natural。
  - 中心タップ `(68,110)` + origin `(349,487)` = `(417,597)` natural → `(597,417)` upright（正しい）。
- `lastPoint` は `windowX/Y`（window-local）, `screenX/Y`（local+origin）, `naturalX/Y`, `uprightX/Y`, `phase` を返す。`testView.windowFrame` / `windowFrameValid` も status に追加。
- 座標再検証用に MCP `test_tap` は `dx`/`dy`（upright 中心からのオフセット、テスト矩形内に 10pt margin で clamp）を受け付け、`testPoint` と `matchedTestPoint`（`lastPoint.upright` が `testPoint` と ±3pt 以内）、`expectedWindowX/Y` を返す。中心・四隅（例 `dx:±100, dy:±58`）で `taps` と `lastPoint` が一致することをホストテスト（回転 0/90/180/270 × natural/rotated 両モード）で確認済み。
- ドラッグ検証用に MCP `test_drag` を追加。`fromDx/fromDy` → `toDx/toDy` を `steps` 点で線形補間（`ti_drag_point`）して down→move…→up を送り、テストビューの `touchesMoved`/`touchesEnded`/`touchesBegan` の前後差分（`movedDelta`, `endedDelta`, `beganDelta`, `tapsDelta`）と `deliveredMoved`/`deliveredEnded`/`deliveredToTestView`/`matchedEndPoint` を返す。move 中に失敗しても緊急 cancel/up で解放する。

---

## 4. MCP ツール `touch_inject`

`jinsb/MCP.m` 登録。Inject 済み + TouchInject 有効（既定 ON）で使用。tweak キュー timeout 15s。

### 4.1 引数

| 引数 | 既定 | 説明 |
|---|---|---|
| `action` | `status` | `status` / `tap` / `down` / `move` / `up` / `cancel` / `cancel_all` / `test_show` / `test_hide` / `test_tap` / `test_drag` / `config` |
| `x`,`y` | — | `space` に従う座標。`tap`/`down`/`move`/`up` 必須。`cancel` は単指指定時のみ省略可（最後の位置/中心）。 |
| `space` | `upright` | `upright` / `natural` / `normalized` |
| `durationMs` (`duration`) | `30` | tap の down→up 間隔（1..5000 に clamp）。 |
| `id` | `0`（tap/down/move/up） | finger id 0..7。**`cancel` では id 省略（または `all:true` / `cancel_all`）で「現在アクティブな合成 finger のみ」を解放**（物理 finger には送らない。非アクティブ id へ blind 0..7 イベントも送らない）。 |
| `all` | `false` | `cancel` で true なら id 指定より優先して active-only の `cancel_all` と同じ動作。 |
| `api` | `auto` | `auto`（**iohid_local → iohid_sb のみ**）/ `iohid_local` / `iohid_sb` / `sb_enqueue`（実験・手動のみ）。**`bks_send` は即拒否（何も送らない）。** |
| `senderId` | — | 指定時は senderID 上書き（`0` で自動探索へ）。 |
| `dx`,`dy` | `0` | `test_tap`: テストビュー中心からの upright オフセット（矩形内に clamp）。 |
| `fromDx`,`fromDy`,`toDx`,`toDy` | `-60,0,60,0` | `test_drag`: テストビュー中心からの開始/終了 upright オフセット。 |
| `steps` | `4` | `test_drag`: move 補間ステップ数（1..20）。 |
| `stepMs` | `30` | `test_drag`: 各フェーズ間の待機 ms（5..1000）。 |

### 4.2 アクション

- `status`: フル status（§4.3）。
- `tap {x,y}`: down → `durationMs` → up。**down 後は必ず up を試行し、失敗/例外/試行済み down 失敗時は auto で cancel/up の緊急解放**。`cleanup`, `cleanupOk`, `released`, `residualRisk` を返す。
- `down` / `move` / `up`: ドラッグ・長押し用。同じ `id` で down → move… → up。失敗等で残った場合は `cancel`（id 指定ならその指のみ、id 省略なら active な合成 finger のみ）か `cancel_all` で解放する。
- `cancel`: id 指定時はその合成 finger のみ cancel（座標省略時は最後の位置/中心）。id 省略（または `all:true`）は **現在アクティブな合成 finger のみ**を cancel（active-only。アクティブ 0 なら HID イベントを送らない。物理 finger には一切送らない）。
- `cancel_all`: **現在アクティブな合成 finger のみ**を cancel（失敗時のみ同じ id の up フォールバック）、非アクティブ id はスキップし blind 0..7 up/cancel は送らない。結果 `fingers[{id, activeAtStart, cancelOk, upFallbackOk, upOk, ...}]`, `fingerCount`, `skippedInactive`, `noBlindEvents:true`, `sent`, `errors`, `stateReset`, `released`, `residualRisk`。`api:"bks_send"` は拒否。
- `test_show` / `test_hide` / `test_tap {dx?,dy?,api?}`: テストビュー表示/非表示/中心またはオフセット位置タップ。`testPoint`, `matchedTestPoint`, `deliveredToTestView`, `before/afterTestTaps`, `testView` を返す。
- `test_drag {fromDx?,fromDy?,toDx?,toDy?,steps?,stepMs?,api?}`: ドラッグ検証。`steps`（down/move…/up の各結果）, `before/after`, `movedDelta`, `endedDelta`, `deliveredMoved`, `deliveredEnded`, `matchedEndPoint`, `released`, `residualRisk`, `testView`。
- `config {senderId, handIndex, handIdentity, includeActive}`: senderID 上書き、物理+合成マルチタッチ A/B 用の hand/collection 設定（既定 `handIndex:99`, `handIdentity:256 (0x100)`, `includeActive:true`。既定へ戻すときは明示指定）、status を返す。

### 4.3 返り値

送信系は必ず `ok`, `api`, `coords`, `error` を含む（失敗時 `api:""`, MCP `isError:true`）。

```json
{
  "ok": true, "api": "iohid_local", "requestedApi": "auto", "action": "tap", "space": "upright",
  "coords": { "x": 0.5, "y": 0.5, "rawX": 0.5, "rawY": 0.5, "naturalX": 417, "naturalY": 597,
              "naturalWidth": 834, "naturalHeight": 1194, "uprightX": 597, "uprightY": 417,
              "uprightWidth": 1194, "uprightHeight": 834, "rotation": 90, "senderId": "0x...",
              "senderIdSource": "ioregistry:AppleMultitouchDevice" },
  "fingerId": 0, "fingerIndex": 1, "identity": 3,
  "durationMs": 30, "sent": 2, "attempted": true,
  "steps": [ { "action": "down" }, { "action": "up" } ],
  "attempts": [ { "api": "iohid_local", "ok": true, "error": "" } ],
  "cleanup": {}, "cleanupOk": false, "cleanupError": "", "released": true, "residualRisk": false,
  "counts": { "taps": 1, "downs": 1, "moves": 0, "ups": 1, "cancels": 0, "sends": 2, "failures": 0 },
  "error": "", "logTag": "[touchinject]"
}
```

`status` の主なキー:
- 基本: `ok`, `installed`, `injected`, `api`, `lastApi`, `coords`, `error`, `lastError`, `lastAction`
- API: `availableApis`（auto 候補のうち利用可能）, `autoApis` (`["iohid_local","iohid_sb"]`), `autoOrder`, `experimentalApis`（`sb_enqueue` 利用可能時）, `disabledApis` (`bks_send` 理由), `apis {name: {available, auto, sends, failures, lastAt}}`（`bks_send` は `removed:true` エントリ）
- `probe { local {ok, path, symbols}, springboard {symbols, selectors, classes}, available, notes }`（BKS プローブなし）
- `orientation {rotation, source, naturalWidth, naturalHeight, uprightWidth, uprightHeight, geometryKnown, ...}`
- `senderId`, `senderIdSource`, `senderIdOverride`
- カウンタ: `counts {taps, downs, moves, ups, cancels, sends, failures}`, `fingers`
- **残留ダウン**: `downFingers [{id, active, downAgeMs, downAt, residual, lastPhase, uprightX, uprightY}]`, `downFingerCount`, `maxDownMs`, `residualDown`, `residualCount`, `residualThresholdMs`（5000ms）
- **起動時クリーンアップ**: `initCleanup {done, at, ok, sent, errors, error, fingers [...], ...}`
- `testView {exists, shown, level, taps, touchesBegan, touchesMoved, touchesEnded, touchesCancelled, frameUpright, centerUpright, centerNatural, rectNatural, windowFrame, windowFrameValid, lastPoint {windowX, windowY, screenX, screenY, naturalX, naturalY, uprightX, uprightY, phase}, lastPhaseName, windowMode, windowWidth, windowHeight, rectValid}`
- `physicalActive`, `physicalTouchCount`, `physicalFingerIds`, `physicalFingers`, `physicalDetect {source, active, touchCount, hidMonitor {...}, enqueueHook {...}, tracker {...}, lastActivityAt, error}`, `reservedIds {default, tapspam, autoaim, extra}`, `fingerMap [{id, fingerIndex, identity, role, reserved}]`
- `dispatch {handIndex, handIdentity, includeActive, last {valid, targetFinger, phase, handIndex, handIdentity, parentMask, parentRange, parentTouch, childCount, activeAfter, at, children [{id, index, identity, eventMask, range, touch, rawX, rawY}]}}`
- `config {senderIdOverride, defaultDurationMs, maxFingers, tapspamFingerId, autoAimFingerId, handIndex, handIdentity, includeActive}`, `logTag`

ログは `[touchinject]` タグ:
- `TouchInject tweak loaded ...` / `local IOKit: ...` / `SpringBoard dlopen IOKit ...` / `senderId resolved: 0x... source=...`
- `ready: availableApis=... installed=... injected=... initCleanup done=1 ok=1 sent=16 errors=0`
- `cancel_all: active=0 skipped=8 sent=0 errors=0 ok=1 noBlind=1`
- `down sent api=... finger=0 space=upright raw=(...) natural=(...) upright=(...) rot=... sender=0x...`
- `tap failed at (...) ...: ...` / `emergency release ok: finger=0 phase=cancel|up` / `emergency release FAILED: ...`
- `rejected api:bks_send (disabled, no call made)`
- `test view created/shown/hidden ...` / `test window coordinate space: ...`

### 4.4 呼び出し例

```json
{"action": "status"}
{"action": "test_show"}
{"action": "test_tap"}                          // 中心
{"action": "test_tap", "dx": -100, "dy": -58}  // 左上寄り（clamp 後）
{"action": "test_tap", "api": "iohid_sb"}
{"action": "test_drag", "fromDx": -60, "toDx": 60, "steps": 4, "stepMs": 30}
{"action": "test_drag", "api": "iohid_local", "fromDx": -80, "fromDy": -40, "toDx": 80, "toDy": 40, "steps": 6}
{"action": "test_hide"}
{"action": "tap", "x": 597, "y": 417}
{"action": "down", "x": 500, "y": 400, "id": 0}
{"action": "move", "x": 520, "y": 402, "id": 0}
{"action": "up",   "x": 520, "y": 402, "id": 0}
{"action": "cancel"}                            // 現在アクティブな合成 finger のみ解放（id 省略・物理 finger は触らない）
{"action": "cancel", "id": 0}                   // finger 0 のみ
{"action": "cancel_all"}
{"action": "config", "senderId": "0x8000000817319372"}
{"action": "test_tap", "api": "bks_send"}       // 即エラー（何も送らない）
```

---

## 5. テスト用ビュー

- `TouchInjectTestWindow : UIWindow`（`UIWindowLevelAlert + 20`。ESP Alert+5、TouchGuard Alert+12 より上）＋ `TouchInjectTestView : UIView`（オレンジ、角丸）。ラベルは v1.1.26 で
  `TouchInject テスト / 受信: N 回 / 待機中（合成タッチ待ち）`、タッチ受信後は
  `TouchInject テスト / 受信: N 回 / 最後: ダウン|移動|アップ|キャンセル (x, y)` に更新（`test_show` で待機表示へ戻る）。
  何が起きたら成功か一目で分かる。`status.testView.lastPhaseName`（`down`/`move`/`up`/`cancel`）も追加。
- **既定は非表示**。`test_show` または `test_tap`/`test_drag` で表示。**小窓**（upright 最大 220×136pt）で、ボックス外のタッチは下へ素通し。`makeKeyWindow`/`becomeFirstResponder` は呼ばない。`rl_when_app_gone(window, @selector(setHidden:), YES)` で jinsb 終了時に非表示。
- タッチコールバック（`touchesBegan/Moved/Ended/Cancelled`）は SpringBoard twin 経由で、`testTaps`（Began ごと）・`touchesBegan/Moved/Ended/Cancelled`・最後の位置を更新（trylock、SpringBoard をブロックしない）。座標は **window-local + window frame origin** で natural/upright に変換（§3.1）。
- TouchGuard レコーディング中（capture-all）は TouchGuard の `sendEvent:` フックが全タッチを吸収するためテストビューにも届かない。テスト時は TouchGuard レコーディングを停止する。

---

## 6. 残留タッチの解除と起動時クリーンアップ（MilkyWay 誤長押し対策）

### 6.1 なぜ残留ダウンが起き得るか

- 合成 touch は `down` を送った後に `up`/`cancel` を送るまで UIKit 上で押下状態のまま。第 1 版では `bks_send` が down 送出直後に jinsb をクラッシュさせ、up が送られなかった。`testView touchesEnded=0` も up 未達を示唆していた。
- 押しっぱなしの合成タッチは画面上の任意のビュー（例: Settings の `SBAppSwitcherPageView`）に到達し、`UILongPressGestureRecognizer` を誤発火させ得る。`[MilkyWayReborn] Long press detected on SBAppSwitcherPageView` の反復はこの残留ダウンの典型的な症状。jinsb を再起動しても **SpringBoard 側の HID/UITouch 状態はリセットされない**ため、そのまま再 Inject せずに放置すると長押しが続くことがある。

### 6.2 今回の保証

1. **tap/test_tap/test_drag の finally 解放**: down 後は必ず up。up 失敗・例外・試行済み down 失敗では auto（iohid_local→iohid_sb）で cancel → だめなら up を送る（`released`, `residualRisk`, `cleanup` を返す）。事前検証エラーでは何も送らない。
2. **Inject/ロード時の起動時クリーンアップ**: tweak constructor（Inject 後）で `touchinject_cancel_all(nil)` を実行するが、active-only 化により起動直後は active=0 なので **HID イベントは 0 件**（`status.initCleanup {done:true, ok:true, sent:0, errors:0, skippedInactive:8, noBlindEvents:true}`）。物理指が残っている状態でも blind up/cancel を送らない。新 IPA をインストールして **Inject した時点で残留ダウンが掃除される**。
3. **`cancel` / `cancel_all`**: MCP `{"action":"cancel"}`（id 省略 or `all:true`）と `{"action":"cancel_all"}`、C API `touchinject_cancel_all(api)` は**現在アクティブな合成 finger のみ**を up+cancel（active-only。物理 finger には送らず、非アクティブ id へ blind 0..7 イベントも送らない。`noBlindEvents:true`, `skippedInactive`）。**送信に失敗してもローカル finger 状態は必ずリセット**し、`errors`/`error` に失敗を返す（安全性優先）。`api:"bks_send"` は拒否。
4. **status の残留可視化**: `downFingers`（各 finger の `downAgeMs`/`downAt`/`residual`/`lastPhase`/座標）、`downFingerCount`、`maxDownMs`、`residualDown`（down が 5000ms 超または残存）、`residualCount`、`residualThresholdMs`、`initCleanup`。
5. **bks_send 再発防止**: §2 のとおり完全削除。危険候補はビルド/コードから除去し、`api` 指定でも MCP・C API で即拒否。

### 6.3 MilkyWay 誤長押しとの関係・切り分け手順（オーナー向け）

1. **新 IPA を入れ、jinsb を起動 → Log タブで Inject**。Inject 直後のログで `[touchinject] ready: ... initCleanup done=1 ok=1 sent=16 errors=0` を確認（`touch_inject {"action":"status"}` の `initCleanup.done/ok/sent/errors` でも確認可能）。これで過去の残留ダウンは解放される。
2. **Inject 直後に `touch_inject {"action":"cancel"}` を 1 回送る**（保険。16 イベント再送、`ok:true, errors:0` を確認）。`status` で `downFingers: []`, `residualDown: false`, `downFingerCount: 0` を確認。
3. その状態で Settings / ホーム画面を操作し、`[MilkyWayReborn] Long press detected on SBAppSwitcherPageView` が **消えるか** 確認する。
   - **消えた場合**: 原因は残留合成ダウンだった可能性が高い（新 IPA の Inject クリーンアップ/`cancel` で解消）。
   - **消えない場合**: 残留タッチ以外の MilkyWay / TouchGuard / 実機タッチバグ / OS 側長押しの可能性。`touch_inject status` の `downFingers`/`residualDown`/`initCleanup`、TouchGuard の遮断円（Settings の `SBAppSwitcherPageView` 付近を遮断していないか）、`get_logs` の `[MilkyWayReborn]`・`[touchinject]`・`[touchguard]` を確認して報告。
4. 再発時は **Inject → `touch_inject {"action":"status"}` → `{"action":"cancel"}`** の順で状態を確認。`downFingers` が空なのに長押しが出る場合は残留タッチ以外を疑う。`cancel` が `ok:false` の場合は `errors` と `[touchinject]` ログを報告。
5. テスト中に `bks_send` を指定しない（指定しても即拒否され何も送られない）。`test_tap`/`tap`/`test_drag` が失敗しても `released`/`residualRisk`/`cleanup` を確認し、不安なら `cancel` を送る。

---

## 7. 実機テスト手順（Breaker / オーナー向け・更新版）

前提: 新 IPA（ESP + TouchGuard 四角統一 + TouchInject 安全化版）をインストール。jinsb 起動 → Log タブで **Inject**。TouchInject は既定 ON（Tweaks → Built in）。TouchGuard レコーディングは停止。ESP はそのまま。KRW は不要（engineReady=false で可）。

### Step 1: 状態確認と起動時クリーンアップ確認

```json
{"action": "status"}
```
- `installed: true`, `injected: true`
- `availableApis` が `["iohid_local","iohid_sb"]`（両方利用可能）、`autoApis: ["iohid_local","iohid_sb"]`、`experimentalApis: ["sb_enqueue"]`、`disabledApis` に `bks_send` 理由
- `initCleanup.done: true`, `initCleanup.ok: true`, `initCleanup.sent: 16`, `initCleanup.errors: 0`（起動時クリーンアップ成功）
- `downFingers: []`, `residualDown: false`, `maxDownMs: 0`
- `orientation`（iPad13,4 ランドスケープ: rot=90 or 270、upright 1194×834、natural 834×1194）
- `senderIdSource: "ioregistry:AppleMultitouchDevice"`

### Step 2: テストビュー中心・複数座標タップ（座標再検証）

1. `{"action": "test_show"}` → 中央にオレンジのテストビュー（小窓）。
2. `{"action": "test_tap"}` → `deliveredToTestView:true`, `matchedTestPoint:true`, `testView.taps` 増加、`testView.lastPoint.uprightX/Y` が `testPoint.uprightX/Y`（中心 `(597,417)` 前後）と一致、`windowX/Y` が `(68,110)` 前後、`screenX/Y` が `(417,597)` 前後。
3. 四隅寄り（clamp 確認込み）:
   - `{"action": "test_tap", "dx": -100, "dy": -58}`
   - `{"action": "test_tap", "dx": 100, "dy": -58}`
   - `{"action": "test_tap", "dx": -100, "dy": 58}`
   - `{"action": "test_tap", "dx": 100, "dy": 58}`
   各結果で `testPoint.uprightX/Y`、`testView.lastPoint.uprightX/Y`、`matchedTestPoint:true`、`clamped`（範囲外を指定した場合 true）を確認。
4. 候補別: `{"action": "test_tap", "api": "iohid_local"}` と `{"action": "test_tap", "api": "iohid_sb"}` が両方 `deliveredToTestView:true` / `matchedTestPoint:true`。`api:"sb_enqueue"` は実験用（未配送でも可）。`api:"bks_send"` は `isError` + エラー文で即拒否され、クラッシュしないことを確認。
5. 連続タップ: `{"action": "test_tap"}` を 10 回程度 → 毎回 `afterTestTaps` が +1、`status.downFingers` が空、`taps` 増加。最後に `{"action": "cancel"}` で `ok:true, errors:0, stateReset:true`。

### Step 3: ドラッグ検証（touchesMoved 追従）

1. `{"action": "test_drag"}`（既定: 中心から左右 ±60、4 steps、30ms）→ `ok:true`, `deliveredToTestView:true`, `deliveredMoved:true`, `deliveredEnded:true`, `movedDelta >= 1`（通常 steps 前後、UIKit の coalescing で数が減ることはある）、`matchedEndPoint:true`（最終 `lastPoint` が終点と一致）。
2. 斜めドラッグ: `{"action": "test_drag", "fromDx": -80, "fromDy": -40, "toDx": 80, "toDy": 40, "steps": 6, "stepMs": 30}` → `movedDelta`, `testView.lastPoint`, `testPoint.toUprightX/Y` を確認。
3. `api` 明示でも同様: `{"action": "test_drag", "api": "iohid_sb"}` / `"iohid_local"`。
4. 終了後 `{"action": "status"}` で `downFingers: []`, `residualDown:false` を確認。
5. 手動 drag: `{"action": "down", "x": 500, "y": 400}` → `move` ×数回 → `up`（または途中で `cancel`）。`status` の `downFingers` が down 中に 1 件（`downAgeMs` 増加）、up/cancel 後に 0 件になることを確認。

### Step 4: ゲーム UI への到達確認（オーナー最終確認）

1. `{"action": "test_hide"}` でテストビューを隠す（必須）。
2. ゲーム前面で ESP シーン座標（upright logical points）を指定: `{"action": "tap", "x": 597, "y": 417}`。射撃/UI ボタンが反応するか確認（`api` は Step 2 で当たった方、既定 auto は iohid_local→iohid_sb）。
3. 連打（TapSpam の素）: `tap` 連続、または `down`→`up` 反復。
4. ドラッグ（AutoAim の素）: `down` → `move` 複数 → `up` / `cancel`。エイム/カメラが動くか確認。
5. 座標がずれる場合は `space:"natural"` / `"normalized"` で切り分け、`coords.rotation`・`orientation.source`・`lastPoint` を報告。

### Step 5: 残留ダウン / MilkyWay 長押しの切り分け

§6.3 の手順を実施: Inject 後 `status` の `initCleanup` 確認 → `{"action":"cancel"}` → Settings で `[MilkyWayReborn] Long press detected ...` が消えるか確認 → 消えない場合のログ/状態を報告（`downFingers`, `residualDown`, `initCleanup`, TouchGuard 遮断円, `get_logs`）。

### Step 6: 不具合時に報告してほしいもの

- 端末・iOS・向き、`touch_inject status` JSON（`availableApis`, `autoApis`, `disabledApis`, `probe`, `orientation`, `senderId`, `senderIdSource`, `initCleanup`, `downFingers`, `maxDownMs`, `residualDown`, `counts`, `testView`）
- `test_tap` / `test_tap dx/dy` / `test_drag` の結果（`ok`, `api`, `deliveredToTestView`, `matchedTestPoint`/`matchedEndPoint`, `movedDelta`, `testPoint`, `testView.lastPoint`, `cleanup`, `released`, `residualRisk`, `error`）
- `get_logs` の `[touchinject]` 行（`initCleanup`, `cancel_all`, `emergency release`, `rejected api:bks_send`, `test window coordinate space`, `down sent` 等）と `[MilkyWayReborn]` / `[touchguard]` 行
- ゲーム/UI の反応、座標のずれ方、長押し発生の有無とタイミング

---

## 8. 既知の制限・未検証点

- **第 2 版の実機未検証**: bks_send 削除・finally up・起動時クリーンアップ・`testView.lastPoint` 修正・`test_drag` はホストテストと clang 構文チェックまで。実機確認は §7 のとおり Breaker/オーナー待ち。第 1 版の実機結果（iohid_local/iohid_sb 成功、sb_enqueue 未配送、bks_send クラッシュ、lastPoint 不一致）は §0 に記録。
- **配送成否は dispatch 戻り値では判定不可**: `ok:true` は呼び出しがエラーなく返った意味。テストビューまたはゲーム UI で確認。
- **マルチタッチ未実装**: 1 イベント 1 finger。`cancel_all` は id 0..7 を順に個別イベントで解放する（同時 press はしない）。
- **ドラッグ補間は呼び出し側**: `test_drag` と `touchinject_tap_ex` のみ内部で sleep/補間。`down`/`move`/`up` は個別呼び出し。
- **`sb_enqueue`**: 実機未配送のため auto から除外。手動指定時のみ安全に呼ぶ。enqueue 後 `CFRelease` の所有権は未検証（クラッシュ報告なし）。
- **MilkyWay 誤長押しが残留タッチ以外の原因である可能性**: 新 IPA の起動時クリーンアップ/`cancel` で消えない場合は TouchGuard/OS/ハードウェア要因を切り分ける必要がある（§6.3）。
- **TouchGuard レコーディング中は吸収される**。テスト時は停止。
- **テストビューの座標系判定**: 初回 layout 時の window bounds で natural/rotated を判定して保持。表示中に画面回転した場合は再 Inject で作り直すのが確実。
- **prefs / Tweaks UI なし**（MCP / C API のみ）。senderID 上書きは実行時のみ。

---

## 9. 将来の TapSpam / AutoAim の土台

- `touchinject_down/move/up/cancel(x,y,id)`、`touchinject_phase(...)`、`touchinject_cancel_all(...)`、`touchinject_tap_ex(...)` を C API（`jinsb/TouchInject.h`）として分離。
- TapSpam: `touchinject_tap_ex` 連続、または down/up 反復。失敗時も finally 解放される。
- AutoAim: down → move を 30〜60Hz → up/cancel。ドラッグ中の緊急解放は `cancel_all` / `test_drag` と同じ仕組み。
- auto は実機で成功した `iohid_local` を優先し、失敗時に `iohid_sb` へフォールバック。`gLastGoodApi` は auto 候補（local/sb）のみ優先。

---

## 10. ビルド・CI・成果物

### 10.4 最新（合成 up/cancel 物理非干渉 / active-only cancel_all / AutoAim v1.1.23 合流, 2027-01-01）

- **CI**: GitHub Actions run `53260030088`（https://github.com/shafuneko/jinsb/actions/runs/53260030088, `mcp-overlay-build`, `esp`, commit `fc22ef8` = native up/cancel isolation `cf4d13d`/`fba8038` + AutoAim v1.1.23 `1616009` 合流）**success**（Generate / Host tests / Build / Package / Publish release）。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,538,952 bytes / SHA256 `4ef04e4b8224bc8e1398f748e86f234be6a912742f4cbebf10788cf44a228c2c`**、generated-tweaks **741,407 bytes**。
- **host tests**: CI **846 PASS / 0 FAIL**（local 844 + 生成 assembly）。TouchInject C コア 90、TapSpam C コア 88、up/cancel mask=Touch(2)・parent Range/Touch=1・active-only cancel_all・Script owned-only cancel・AutoAim id6-only up/cancel（cancel-all 禁止）テストを含む。
- **生成 assembly sync**: `TouchInject_TouchInject.s` **1,424,765 bytes**、`TapSpam_TapSpam.s` **1,055,575 bytes**（`[skip ci]`）。
- **実機検証（Breaker / オーナー）**: 新 IPA（SHA256 `4ef04e4b…`）で §2.4.5 の手順を確認する。物理射撃ボタン押下中に合成 id6 を down→（moveなし）→up して物理射撃が継続・カメラ/武器不変、`dispatch.last` が up で `targetFinger:6, phase:2, parentMask:0x23, parentRange:1, parentTouch:1`, 子 id6 が `eventMask:2, range:0, touch:0`。物理のみ押下中の `cancel_all` は `fingerCount:0, skippedInactive:8, sent:0, noBlindEvents:true`、`initCleanup.sent:0`。物理押下中の id6 down→move→up→再down で合成 drag（yaw>15°）と物理操作が両立し residual 0。改善しない場合は `dispatch.last` / `physicalDetect`（`servicePoll/hidMonitor` の events, lastParentIndex/Identity/lastSenderID/conformServiceIds）とログを共有。

### 10.3 最新（物理指+合成 finger 同時マルチタッチ修正 / 物理親 diagnostics / AutoAim v1.1.22 合流, 2027-01-01）

- **CI**: GitHub Actions run `53258407524`（https://github.com/shafuneko/jinsb/actions/runs/53258407524, `mcp-overlay-build`, `esp`, commit `b3956f9` = AutoAim v1.1.22 `0f718c7` + cuttlefish `08d4ced` HID マルチタッチ修正 + `9841ab5` 物理 sender diagnostics + `947080c` 合流）**success**（Generate / Host tests / Build / Package / Publish release すべて成功。なお fork の Actions が自動無効化されていたため、GitHub の fork バナーから手動で再有効化して workflow_dispatch 実行した）。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,538,111 bytes / SHA256 `8475bd85b236b316a92ff51e514f4b4e1f4a72c6b20a8bd9e8b1fc269b054fdc`**、generated-tweaks **740,687 bytes**。
- **host tests**: CI **838 PASS / 0 FAIL**（local 829 PASS + 生成 assembly 検証）。TouchInject C コア 90 チェック、TapSpam C コア 88、dispatch 診断/config/MCP テスト、AutoAim v1.1.22 fixture を含む。
- **`check_symbols.py`**: `SYMBOL CHECK OK`（2 slices、public symbols 変更なし）。
- **生成 assembly sync**: `TouchInject_TouchInject.s` **1,417,425 bytes**、`TapSpam_TapSpam.s` **1,055,932 bytes**（`[skip ci]` で同期）。
- **実機検証（Breaker / オーナー）**: 新 IPA（SHA256 `8475bd85…`）で §2.4.4 を確認する。最重要は物理射撃ボタン押下中に合成 id6 drag で yaw が15°以上回ること（`dispatch.last.children` に id6、`handIndex:99`, `handIdentity:256`）。`touch.physicalStatus().physicalDetect.servicePoll` の `events/parsed/lastParentIndex/Identity/Type/Mask/Range/Touch/lastSenderID/conformServiceIds` と `hidMonitor.matchingSet/clientCount/callbackCount/events` を確認し、まだ 0 ならその status と `[touchinject] physical ...` ログを共有。改善しない場合は §2.4.4 の config A/B（handIdentity=1 / handIndex=0 / includeActive=false / senderId固定）を試す。AutoAim v1.1.22 は物理指があっても停止せず、合成 finger の独立回転が前提（物理検知は診断用）。

### 10.2 最新（iPhone17 iOS 27.2.1 物理検知修正 / AutoAim v1.1.21 合流, 2027-01-01）

- **CI**: GitHub Actions run `53184037879`（https://github.com/shafuneko/jinsb/actions/runs/53184037879, `mcp-overlay-build`, `esp`, commit `e542703`）**success**（Generate / Host tests / Build / Package / Publish release すべて成功）。native 修正 `e967d9a` + AutoAim v1.1.21 `50a58af` + BULLETSPEED docs 合流後。
- **Release**: `mcp-overlay-latest` 更新（asset digest 一致）。**IPA 4,527,478 bytes / SHA256 `4b87d0e9d508ad7246338a3147b19bb01289dc344868fe3b652e10d50f5464d2`**、generated-tweaks 728,031 bytes。
- **host tests**: CI **827 PASS / 0 FAIL**（local 820 PASS + 新規生成 assembly 等）。TouchInject C コア 89 チェック、TapSpam C コア 88 チェック、physical detection 修正の static checks（SetMatching/CreateSimpleClient/servicePoll/CopyServices/ConformsTo/GetRegistryID/CopyEvent/dedicated client/localPhysicalLastAt/logs）、TapSpam failure diagnostics checks、AutoAim v1.1.21 mem fixture を含む。
- **`check_symbols.py`**: `SYMBOL CHECK OK`（2 slices）。追加 public symbols 変更なし（`_touchinject_physical_active _touchinject_physical_status` 等は present）。
- **生成 assembly sync**: `TouchInject_TouchInject.s` **1,314,741 bytes**、`TapSpam_TapSpam.s` **1,055,932 bytes**（`[skip ci]`）。
- **実機検証（Breaker）**: 新 IPA（SHA256 `4b87d0e9…`）で §2.3.7 の手順（`physicalDetect.hidMonitor.matchingSet/clientCount`、`servicePoll.available/ready/services/serviceMatched/symbols.copyEvent`、物理指押下で `physicalActive:true`/`physicalTouchCount>=1`/`source=hid_monitor|service_poll`、離すと false、合成 finger は syntheticIgnored のみ）。AutoAim は v1.1.21 の方針（オーナー確定: 物理タッチ中も停止せず `maxStepPx=8`、`physicalActive` は診断用）で合流しているため、`pausedReason:"physical_touch"` の旧挙動は既定では行わない。`espStatus().autoAim.physicalActive/physicalTouchCount/physicalDetect` で検知状態を確認し、物理ドラッグで狙いを変更できること（合成ドラッグに負けないこと）を確認する。

### 10.1 最新（input fixes / 物理タッチ検知 API / 予約 ID, 2027-01-01）

- **CI**: GitHub Actions run `53179250057`（https://github.com/shafuneko/jinsb/actions/runs/53179250057, `mcp-overlay-build`, `esp`, commit `cb31ee6`）**success**（Generate / Host tests / Build / Package / Publish release）。AutoAim v1.1.19（`64c3b6f`）+ native input fixes（`f7c81d0`）合流後。
- **Release**: `mcp-overlay-latest` 更新。**IPA 4,510,131 bytes / SHA256 `198f66c91e90f55331fdd9a4a9af3c9bae36085727ef23fc68fb5b1e6e07ae12`**、generated-tweaks 709,196 bytes（Release asset digest 一致）。
- **host tests**: CI **816 PASS / 0 FAIL**。TouchInject C コア **89 チェック**（予約 ID/マッピング/synthetic fingerprint、TiPhysicalTracker の down/up/cancel/除外/16 上限/複数指/合成嵐 を含む）、TapSpam C コア 88 チェック、static checks（MSHookMessageEx guarded、status/physical API、Script.m touch.physicalActive()/physicalStatus()、生成 assembly）を含む。
- **`check_symbols.py`**: `SYMBOL CHECK OK`（2 slices）。追加確認: `_touchinject_physical_active _touchinject_physical_status _ti_finger_index _ti_finger_identity _ti_finger_role_name _ti_physical_init _ti_physical_update _ti_physical_active _ti_physical_count _ti_physical_snapshot`（既存 TouchInject/TapSpam/TouchGuard/ESP シンボルも all present）。
- **生成 assembly sync**: `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s` **1,222,920 bytes**、`jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s` **1,005,985 bytes**（`generated-tweaks.tar.gz` 709,196 bytes から同期、`[skip ci]`）。
- **実機検証（Breaker）**: ワーカーは実機 MCP 非接触。新 IPA で §2.3.6 の物理同時操作テスト（`touch.physicalStatus()`/`touch.physicalActive()`、予約 id5/id6 分離、AutoAim の `physical_touch` pause/release、`physicalDetect.hidMonitor/enqueueHook` の events/error）と TAPSPAM.md §2.9 の物理長押し回帰を確認する。検知が 0 の場合は `physicalDetect` と `[touchinject]` ログを共有。


- CI 緑コミット: `70859381f741bffe378296a16d2a796b2b7c1310`（`origin/esp`。`TouchInject safety: remove bks_send completely ... always release touches ... cancel_all cleanup ... lastPoint fix ...`）
- CI run: https://github.com/shafuneko/jinsb/actions/runs/53158569096 （**success**、全 step 成功。runner `macos-26-intel`）
- Release: `mcp-overlay-latest`（`esp` push で **1 回**更新。asset `jinsb-mcp-overlay-unsigned.ipa` 4,354,098 bytes / `.sha256` / `generated-tweaks.tar.gz` 561,249 bytes を差し替え、body に TouchInject safety update 行を反映）
- IPA: `jinsb-mcp-overlay-unsigned.ipa` **4,354,098 bytes** / SHA256 **`245f6f56eaaa3ca9e5bbae4d6acd688dad876c85e145e64fff5911921955c030`**。fat arm64e + arm64e.x1（cpusubtypes `[2, 12]`、FAT CHECK OK）、bundle id `com.shafuneko.jinsb.mcp`
- host tests: **591 PASS / 0 FAIL**（CI `node tools/test_knivesesp.js`。TouchInject C コア 74 チェック＋静的検証＋生成 assembly 検証を含む）
- `check_symbols.py`: `_touchinject_status _touchinject_tap _touchinject_tap_ex _touchinject_down _touchinject_move _touchinject_up _touchinject_cancel _touchinject_cancel_all _touchinject_phase _touchinject_test_view _touchinject_test_tap _touchinject_test_tap_at _touchinject_test_drag _ti_convert_point _ti_pack_finger_frame _ti_pack_parent_frame _ti_finger_is_residual _ti_cancel_all_finger_ids _ti_phase_needs_release` を含む
- 生成 assembly: `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s`（1,079,150 bytes、CI run 53158569096 の artifact から同期。public API は `.no_dead_strip`。BackBoardServices の文字列/シンボル参照なし、BKSHIDEvent はエラー説明文字列のみ）
- TouchGuard 四角統一 `0c3b494` / `e861aee`（CI 53156576296）、VisibleCheck レポート `a4fc840` を合流済み
- 第 1 版の記録（参考）: CI 53155495756 success / host tests 553 PASS / IPA 4,324,560 bytes / SHA256 `7ee2f7a4e2e06952c09db43ccba3219ec4db451ca7ff8cf54e90085705b30b9c`

### 変更ファイル（第 2 版）

- 変更: `tweak_sources/TouchInject/TouchInject.m`, `jinsb/TouchInject.h`, `jinsb/TouchInjectCore.h`, `jinsb/TouchInjectCore.c`, `jinsb/MCP.m`, `.github/workflows/mcp-overlay.yml`, `tools/test_touchinject_core.c`, `tools/test_touchinject.js`, `TOUCHINJECT.md`, `MCP.md`
- CI 後同期（`[skip ci]`）: `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s`, `TOUCHINJECT.md`
