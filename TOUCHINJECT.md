# TouchInject（合成タッチ注入）— SpringBoard からのシステム全体タッチ注入 最小プロトタイプ

対象: `shafuneko/jinsb` / ブランチ `esp`（作業ブランチ `shafuneko/cuttlefish`、基点 `origin/esp` = `a95253c`）。
端末: iPad13,4（24B119, iOS 27）/ iPhone 17（iOS 27.2.1）想定。**ワーカーは実機 MCP には触っていない**。
設計・実装・ホストテスト・CI・IPA ビルドまでを端末なしで行い、実機確認手順は §7 にまとめた。

関連: [TOUCHGUARD.md](TOUCHGUARD.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)

---

## 1. 何が入ったか（ファイル一覧）

| ファイル | 役割 |
|---|---|
| `jinsb/TouchInjectCore.h` / `jinsb/TouchInjectCore.c` | 移植可能な C コア。座標変換（upright / natural / normalized → raw HID 正規化）、回転表、フェーズ別 eventMask、`IOHIDEventCreateDigitizer*` を SpringBoard で呼ぶための AAPCS64 コールフレーム生成。UIKit/Foundation 非依存でホストテストと共用。 |
| `jinsb/TouchInject.h` | アプリ側 public C API 宣言（`touchinject_status/tap/tap_ex/down/move/up/cancel/phase/config/test_view/test_tap`）と座標・API 仕様の説明。 |
| `tweak_sources/TouchInject/TouchInject.m` | 新 compiled tweak **TouchInject**。IOKit / SpringBoard のシンボルを実行時解決し、`IOHIDEventSystemClientDispatchEvent` 等で合成タッチを送出。テスト用 `TouchInjectTestWindow` / `TouchInjectTestView` とタップカウンタも持つ。 |
| `jinsb/TweakRT.m` | `kTweaksOnByDefault` に `TouchInject` を追加（Inject 直後から MCP `touch_inject` が使える。Tweaks の外側スイッチは従来どおり）。 |
| `jinsb/MCP.m` | MCP ツール **`touch_inject`** 追加、`jinsb_status` に `touch_inject` を追加。 |
| `.github/workflows/mcp-overlay.yml` | `tools/add_tweak.sh tweak_sources/TouchInject TouchInject` 追加、生成 tweak の tar/artifact に `jinsb/Tweaks/TouchInject` 追加、`check_symbols.py` に touchinject シンボル追加、`TOUCHINJECT.md` を paths-ignore とリリースノートに追加。 |
| `tools/test_touchinject_core.c` | C コアのホストテスト（座標変換・回転・境界・フェーズ mask・フレーム配置）。 |
| `tools/test_touchinject.js` | 上記 C テストのコンパイル実行＋ tweak / API / MCP / workflow / docs / 生成 assembly の静的検証。 |
| `tools/test_knivesesp.js` | `test_touchinject.js` を呼ぶよう追記（CI ホストテストに組み込み）。 |
| `tools/test_touchguard.js` | `kTweaksOnByDefault` の期待文字列に `TouchInject` を追加。 |
| `TOUCHINJECT.md` | 本レポート。 |

> `jinsb.xcodeproj` は `PBXFileSystemSynchronizedRootGroup`（`jinsb` フォルダ自動取り込み）なので pbxproj 編集は不要。
> `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s` は CI の `tools/add_tweak.sh` が生成し、成果物 artifact / Release の
> `generated-tweaks.tar.gz` に含まれる（§10 の assembly sync 参照）。

---

## 2. 実装した注入 API 候補

すべて **SpringBoard 側で HID イベントを送出**する。Game プロセスへの注入は一切行わず、KnivesESP / ESP は従来の
read-only 外部読みのまま。tweak コード自体は jinsb 内で動き、`RLTweak` / `Bridge` の `rl_c` / `rl_m` / `rl_raw` で
SpringBoard の関数を呼ぶ（既存 TouchGuard / ClipLog / Cmd.m と同じ方式）。

シンボルは実行時に `dlopen`/`dlsym`（jinsb 側 IOKit）と `rl_fn` + SpringBoard 内 `dlopen`/`dlsym` で解決し、
見つからない場合は status の `probe` に記録してエラー返却する。全 remote 呼び出しは `@try/@catch` でガード。

### 2.1 候補一覧

| `api` 名 | 方式 | 生成場所 | 送出 | 状態・備考 |
|---|---|---|---|---|
| `iohid_local` | ローカルで `IOHIDEventCreateDigitizerEvent`（hand）+ `IOHIDEventCreateDigitizerFingerEvent`（finger）を生成 → `IOHIDEventCreateData` でバイト列化 → SpringBoard で `IOHIDEventCreateWithBytes` → `IOHIDEventSetSenderID` → `IOHIDEventSystemClientDispatchEvent` | jinsb（IOKit を `dlopen`） | SpringBoard | **auto の第一候補**。既存 `jinsb/Cmd.m` の `finger()` テストヘルパと同一経路。 |
| `iohid_sb` | SpringBoard 内で直接 `IOHIDEventCreateDigitizerEvent` / `IOHIDEventCreateDigitizerFingerEvent` を呼ぶ（`rl_raw` に AAPCS64 フレームを渡す）。`IOHIDEventSetIntegerValue` / `IOHIDEventSetFloatValue` / `IOHIDEventAppendEvent` → `IOHIDEventSetSenderID` → `IOHIDEventSystemClientDispatchEvent` | SpringBoard | SpringBoard | **auto の第二候補**。`IOHIDEventCreateWithBytes` が無い環境でも動く。hand イベントは引数が 8 個を超えるため、フレーム末尾（+0xE0/+0xE8）に `touch`/`options` を置く（`Hook.m` の `fcntl` と同じ `___invoking___` スタック引数規約）。 |
| `sb_enqueue` | 上記 `iohid_sb` と同じイベントを生成し、SpringBoard の `UIApplication -_enqueueHIDEvent:` に渡す | SpringBoard | SpringBoard | 実験候補。`class_respondsToSelector` と `respondsToSelector:` で存在確認してから呼ぶ。`_enqueueHIDEvent:` は context バインド（`BKSHIDEventSetDigitizerInfo`）無しでは届かない可能性あり。`_handleEventQueue:` / `sendEvent:` は存在確認のみ status に出す。 |
| `bks_send` | 上記 `iohid_sb` と同じイベントを生成し、SpringBoard 内で BackBoardServices の `BKSHIDEventSendToFocusedProcess(event)` を呼ぶ | SpringBoard | SpringBoard | 実験候補。BKS の `BKSHIDEventSetDigitizerInfo` / `BKSHIDEventSetSimpleDeliveryInfo` はシグネチャ不確実なため**呼ばず**、シンボル存在確認のみ status に出す。 |
| UITouch 生成（PTFakeTouch 風） | — | — | — | **未実装**。iOS 27 の private UIKit 内部構造依存でクラッシュリスクが高く、IOHID 経路を優先。status の `probe.classes`（UITouch/UIEvent）と `probe.selectors` で探索材料だけ出す。 |

参考実装:
- `jinsb/Cmd.m` の `finger()`（同一リポジトリ。`IOHIDEventCreateDigitizerEvent`/`FingerEvent` の iOS 26/27 向け typedef、field 値、senderID 既定 `0x8000000817319372`、`IOHIDEventCreateWithBytes`、`IOHIDEventSystemClientDispatchEvent`）。
- ZXTouch / iOS13-SimulateTouch（`IOHIDEvent` digitizer hand+finger、eventMask 3/4/2）。
- AuiTO（`SimulateTouch` 経路、`IOHIDEventSetIntegerValue` の `0xB0019`/`4`、`IOHIDEventSetFloatValue` の `0xB0014`/`0xB0015`、`IOHIDEventCreateDigitizerFingerEvent` の 13 引数 typedef、`AppleMultitouchDevice` の IORegistry entry ID を senderID に使う方法）。
- TouchSynthesis（`IOHIDEventCreateDigitizerEvent` 15 引数 typedef の確認）。
- TouchGuard（SpringBoard twin クラス、`activeInterfaceOrientation` 検出、`rl_tweak_queue`、respring 時の stale proxy 退役パターン）。

### 2.2 使用している IOHID シンボル・フィールド

- `IOHIDEventSystemClientCreate(CFAllocatorRef)`（SpringBoard 内で 1 回生成して保持）
- `IOHIDEventSystemClientDispatchEvent(client, event)`（SpringBoard）
- `IOHIDEventCreateDigitizerEvent(alloc, ts, type=3(hand), index=0, identity=1, handMask, buttonMask=0, x, y, z=0, tipPressure=0, barrelPressure=0, range=0, touch, options=0)`
- `IOHIDEventCreateDigitizerFingerEvent(alloc, ts, index=fingerId+1, identity=fingerId+3, fingerMask, x, y, z=0, tipPressure=0, twist=0, range, touch, options=0)`
- `IOHIDEventAppendEvent(hand, finger, copy)`
- `IOHIDEventSetIntegerValue(event, field, value)`: `0xB0019=1`（built-in digitizer）、`4=1`（legacy built-in / display integrated）を hand と finger の両方に設定（`Cmd.m` と同じ）。
- `IOHIDEventSetFloatValue(finger, 0xB0014, 0.04)` / `0xB0015, 0.04`（major/minor radius。`Cmd.m` と同じ）。
- `IOHIDEventSetSenderID(event, senderId)`
- `IOHIDEventCreateData` / `IOHIDEventCreateWithBytes`（`iohid_local` 経路）
- 追加解決：`IOServiceMatching` / `IOServiceGetMatchingService` / `IORegistryEntryGetRegistryEntryID` / `IOObjectRelease`（senderID 自動取得）

イベント mask（`TouchInjectCore.c`、`ti_*_event_mask`）:

| phase | hand eventMask | hand range/touch | finger eventMask | finger range/touch |
|---|---|---|---|---|
| down | `0x02` (Touch) | 0 / 1 | `0x03` (Range\|Touch) | 1 / 1 |
| move | `0x04` (Position) | 0 / 1 | `0x04` (Position) | 1 / 1 |
| up | `0x02` (Touch) | 0 / 0 | `0x03` (Range\|Touch) | 0 / 0 |
| cancel | `0x02` (Touch) | 0 / 0 | `0x83` (Range\|Touch\|Cancel) | 0 / 0 |

finger id は 0..7（8 本）。IOHID の index = id+1、identity = id+3（`Cmd.m` の id=0 → index=1, identity=3 と一致）。
tap は down → `durationMs` 待機（`nanosleep`）→ up。up は down で使った api をそのまま使う。

### 2.3 senderID（重要）

`IOHIDEventSetSenderID` には本物のタッチパネルの registry entry ID が必要（`Cmd.m` の既定 `0x8000000817319372` は
ある起動時の値で、再起動で変わり得る。AuiTO も `AppleMultitouchDevice` の IORegistry entry ID を取得している）。
TouchInject は SpringBoard 内で:

1. `IOServiceMatching("AppleMultitouchDevice")` → `IOServiceGetMatchingService(0, matching)` → `IORegistryEntryGetRegistryEntryID(service, &out)` を呼び、得られた entry ID を senderID として使う（`senderIdSource = "ioregistry:AppleMultitouchDevice"`）。
2. 失敗時は `0x8000000817319372` にフォールバック（`senderIdSource = "fallback:0x8000000817319372"`）。
3. `touchinject_config(@{@"senderId": ...})` / MCP `{"action":"config","senderId":"0x..."}`（または各 action の `senderId` 引数）で明示上書き可。`0` で自動に戻る（`senderIdSource = "override"`）。

status の `senderId` / `senderIdSource` / `senderIdOverride` で現在値を確認できる。

### 2.4 `api: "auto"` の挙動と限界

- 試行順: `iohid_local` → `iohid_sb` → `sb_enqueue` → `bks_send`（直近成功 api を先頭に優先）。
- フォールバックするのは **送出前の失敗**（シンボル欠落、イベント生成 NULL、`rl_raw` タイムアウト等）のみ。
  `IOHIDEventSystemClientDispatchEvent` や `_enqueueHIDEvent:` は戻り値が void のため、呼び出しが返れば `ok:true` とし、
  **実配送は保証しない**。必ずテストビュー（`test_tap` の `deliveredToTestView` / `testView.taps`）かゲーム UI で確認する。
- 届かない場合は `api` を明示指定して 1 候補ずつ試す（§7）。`attempts` に各候補の ok/error が入る。

---

## 3. 座標系

MCP / C API の `x,y` は既定で **upright logical points（現在の UI 向きの論理座標）**。ESP / KnivesESP のシーン座標
（例: iPad13,4 ランドスケープ 1194×834、iPhone 17 ランドスケープ 874×402）と同じ系。

| `space` | 入力の意味 |
|---|---|
| `upright`（既定） | 現在の UI 向きの論理 pt。`(0,0)` がユーザーから見た左上。 |
| `natural` | デバイス自然向き（ポートレート）の pt。`(0,0)` が自然ポートレート左上、幅=短辺、高さ=長辺（iPad13,4 は 834×1194、iPhone 17 は 402×874）。 |
| `normalized` | 現在の upright 画面に対する 0..1（x は upright 幅、y は upright 高さ）。 |

内部変換（`TouchInjectCore.c`）:

1. 向き `rotation` は SpringBoard の `-[UIApplication activeInterfaceOrientation]`（UIInterfaceOrientation 1→0°,
   2→180°, 3→90°, 4→270°）を最優先。失敗時は `UIDevice.orientation` → `FBSOrientationObserver` → 接続中
   `UIWindowScene.interfaceOrientation` → 前回値の順。`orientation.source` にどれを使ったか出る。
2. natural サイズは `[UIScreen mainScreen].bounds` の短辺/長辺（SpringBoard は自然ポートレートの bounds を返す）。
3. upright → natural 変換（TouchGuardCore / ScriptCanvas と同じ回転規約）:

| rotation | natural = natural_of(upright) | upright = upright_of(natural) |
|---|---|---|
| 0 | `(lx, ly)` | `(x, y)` |
| 90 | `(naturalW - ly, lx)` | `(y, naturalW - x)` |
| 180 | `(naturalW - lx, naturalH - ly)` | `(naturalW - x, naturalH - y)` |
| 270 | `(ly, naturalH - lx)` | `(naturalH - y, x)` |

4. **raw HID 座標**（`IOHIDEvent` の digitizer x/y に実際に入れる値）は **natural ポートレート軸の 0..1**:
   `rawX = naturalX / naturalW`, `rawY = naturalY / naturalH`。
   例: iPad13,4 ランドスケープ（rot=90, upright 1194×834, natural 834×1194）の中心 `(597,417)` →
   natural `(417,597)` → raw `(0.5, 0.5)`。upright `(0,0)` → natural `(834,0)` → raw `(1,0)`。
   iPhone 17 ランドスケープ（rot=270, upright 874×402, natural 402×874）の中心 `(437,201)` →
   natural `(201,437)` → raw `(0.5,0.5)`。

返り値の `coords`（すべての送信結果に含まれる）:

```json
{
  "x": 0.5, "y": 0.5, "rawX": 0.5, "rawY": 0.5, "unit": "normalized",
  "naturalX": 417, "naturalY": 597, "naturalWidth": 834, "naturalHeight": 1194,
  "uprightX": 597, "uprightY": 417, "uprightWidth": 1194, "uprightHeight": 834,
  "rotation": 90, "space": "upright", "input": {"x": 597, "y": 417},
  "senderId": "0x...", "senderIdSource": "ioregistry:AppleMultitouchDevice"
}
```

**キャリブレーション**: もし実機で「右にずれる」「上下左右が逆」「90°回っている」等があれば、まず
`space:"natural"` と `space:"normalized"` で切り分ける（§7）。raw 軸の解釈が端末で異なる場合は、その結果を
持って `TouchInjectCore.c` の回転表または raw の割り当てを修正する。

---

## 4. MCP ツール `touch_inject`

`jinsb/MCP.m` に登録。Inject 済み（`g_rl_ready != 0`）かつ TouchInject tweak が ON（既定 ON）で使える。
全アクションは tweak キューで実行（timeout 15 s）。

### 4.1 引数

| 引数 | 型 | 既定 | 説明 |
|---|---|---|---|
| `action` | string | `status` | `status` / `tap` / `down` / `move` / `up` / `cancel` / `test_show` / `test_hide` / `test_tap` / `config` |
| `x`, `y` | number | — | 座標。`space` に従う。`tap`/`down`/`move`/`up` は必須。`cancel` は省略可（その finger の最後の位置、無ければ upright 画面中心）。 |
| `space` | string | `upright` | `upright` / `natural` / `normalized` |
| `durationMs` | number | `30` | `tap` の down→up 間隔（1..5000 に clamp。NaN/≤0 は 30）。`duration` も別名として可。 |
| `id` | integer | `0` | finger id 0..7。 |
| `api` | string | `auto` | `auto` / `iohid_local` / `iohid_sb` / `sb_enqueue` / `bks_send`。 |
| `senderId` | string/number | — | 指定時は senderID を上書き（`0` で自動探索に戻す）。 |

### 4.2 アクション

- `status`: フル status（§4.3）。
- `tap {x,y}`: down → `durationMs` → up。`steps` に down/up の各結果、`sent`（通常 2）、`durationMs`、`coords`、`api`（実際に使った候補）、`attempts`、`error`。
- `down {x,y}` / `move {x,y}` / `up {x,y}`: ドラッグ・長押し用の個別フェーズ。同じ `id` で down → move… → up。各呼び出しで api 自動（直近成功 api 優先）。
- `cancel {x,y?}`: up 相当＋ finger mask に Cancel ビット（0x80）。座標省略時は直近位置。
- `test_show` / `test_hide`: テストビューの表示/非表示（§5）。
- `test_tap {api?}`: テストビューを必要なら表示し、その upright 中心を 30ms タップして、`deliveredToTestView` / `beforeTestTaps` / `afterTestTaps` / `testView` を返す。
- `config {senderId}`: senderID 上書き設定。status を返す。

### 4.3 返り値

送信系（tap/down/move/up/cancel）:

```json
{
  "ok": true,
  "api": "iohid_local",
  "requestedApi": "auto",
  "action": "tap",
  "space": "upright",
  "coords": { "...": "§3 参照" },
  "fingerId": 0, "fingerIndex": 1, "identity": 3,
  "durationMs": 30, "requestedDurationMs": 30,
  "sent": 2,
  "steps": [ { "action": "down", "...": "..." }, { "action": "up", "...": "..." } ],
  "attempts": [ { "api": "iohid_local", "ok": true, "error": "" } ],
  "counts": { "taps": 1, "downs": 1, "moves": 0, "ups": 1, "cancels": 0, "sends": 2, "failures": 0 },
  "error": "",
  "logTag": "[touchinject]"
}
```

失敗時も `ok:false` / `api:""` / `coords` / `error` を必ず含む（MCP の `isError` も true）。`attempts` に全候補のエラーが残る。

`status` の主なキー:

- `ok`, `installed`, `injected`, `api`（直近成功または `"auto"`）, `lastApi`, `coords`, `error`, `lastError`, `lastAction`
- `availableApis`, `apis { name: { available, sends, failures, lastAt } }`
- `probe { local { ok, path, handle, symbols }, springboard { symbols, selectors { UIApplication.sharedApplication, _enqueueHIDEvent:, _handleEventQueue:, sendEvent: }, classes, bksSymbols }, available, availableApis, notes }`
- `orientation { rotation, source, naturalWidth, naturalHeight, uprightWidth, uprightHeight, geometryKnown, device, statusBar, scene, active, fbs }`
- `senderId`, `senderIdSource`, `senderIdOverride`
- `counts { taps, downs, moves, ups, cancels, sends, failures }`, `taps`, `sends`, `failures`, `fingers`
- `testView { exists, shown, windowClass, viewClass, level, taps, touchesBegan, touchesMoved, touchesEnded, touchesCancelled, frameUpright, centerUpright, rectNatural, centerNatural, lastPoint, windowMode, windowWidth, windowHeight, rectValid }`
- `config { senderIdOverride, defaultDurationMs, maxFingers }`, `logTag`

ログはすべて `[touchinject]` タグ:

- `[touchinject] TouchInject tweak loaded ...`（constructor）
- `[touchinject] local IOKit: path=... ok=... create=... finger=...`（ローカルシンボル解決）
- `[touchinject] ready: availableApis=...`（起動時 probe）
- `[touchinject] senderId resolved: 0x... source=...`
- `[touchinject] down sent api=... finger=0 space=upright raw=(...) natural=(...) upright=(...) rot=... sender=0x...`
- `[touchinject] tap failed at (...) ...: ...` / `[touchinject] up sent ...`
- `[touchinject] test view created/shown/hidden ...`

### 4.4 呼び出し例

```json
// 1) 状態確認
{"action": "status"}

// 2) テストビューを出して 1 タップ（自動 API 選択）
{"action": "test_show"}
{"action": "test_tap"}

// 3) 候補を明示して 1 つずつ検証
{"action": "test_tap", "api": "iohid_local"}
{"action": "test_tap", "api": "iohid_sb"}
{"action": "test_tap", "api": "sb_enqueue"}
{"action": "test_tap", "api": "bks_send"}

// 4) ゲーム UI をタップ（upright logical points = ESP シーン座標）
{"action": "tap", "x": 597, "y": 417}

// 5) ドラッグ（AutoAim 用の土台）
{"action": "down", "x": 500, "y": 400, "id": 0}
{"action": "move", "x": 520, "y": 402, "id": 0}
{"action": "move", "x": 540, "y": 404, "id": 0}
{"action": "up",   "x": 540, "y": 404, "id": 0}

// 6) キャンセル / テストビューを隠す / senderID 固定
{"action": "cancel", "id": 0}
{"action": "test_hide"}
{"action": "config", "senderId": "0x8000000817319372"}
```

---

## 5. テスト用ビュー（当たり判定カウンタ）

- `TouchInjectTestWindow : UIWindow`（windowLevel `UIWindowLevelAlert + 20`。ESP オーバーレイ Alert+5、TouchGuard Alert+12 より上）＋ `TouchInjectTestView : UIView`（オレンジ半透明、角丸、中央にラベル `TouchInject テスト / タップ: N`）。
- **既定は非表示**。MCP `test_show` か `test_tap` を呼んだときだけ表示される。`test_hide` で隠す。
- ウィンドウは **テストボックス（upright 画面中央、最大 220×136 pt）と同じ大きさの小窓**として配置する（全画面ではない）。ボックス外のタッチは下のゲーム / SpringBoard へそのまま届く。TouchGuard の塗りつぶし遮断窓と同じ「小さい UIWindow」方式。
- `TouchInjectTestView` の `touchesBegan/Moved/Ended/Cancelled` が SpringBoard から twin 経由で呼ばれ、`testTaps`（Began ごと）・`touchesBegan/Moved/Ended/Cancelled`・最後のタッチ位置（window / natural / upright）を更新する。コールバックは `trylock` で、SpringBoard をブロックしない。
- `test_tap` はテストビュー中心をタップし、`beforeTestTaps`/`afterTestTaps`/`deliveredToTestView` を返す。`deliveredToTestView:true` なら注入タッチが SpringBoard の UIKit 配送まで届いた証拠。
- `rl_when_app_gone(window, @selector(setHidden:), YES)` で jinsb 終了時に非表示（dead-man）。`makeKeyWindow`/`becomeFirstResponder` は一切呼ばない。
- 注意: TouchGuard のレコーディング中（capture-all）は `sendEvent:` フックが全タッチを吸収するため、テストビューにも届かない。テストビュー確認時は TouchGuard レコーディングを停止しておく。TouchGuard の遮断円は Alert+12 なので Alert+20 のテストビューが上に立ち、円と重なってもテストビューがタッチを受ける。

---

## 6. セキュリティ / 権限 / 安全性

- **Game プロセスへは注入しない**。合成タッチは SpringBoard 内の IOHID イベント送出のみで、KnivesESP の read-only 外部読み（KRW）など既存機能は変更しない。
- **エンタイトルメント追加不要**。従来の jinsb → SpringBoard ブリッジ（既存 Inject）で SpringBoard の IOKit 関数を呼ぶ。TXM により SpringBoard に独自コードをロードする方式は使わない。
- **外部 API ガード**: 全シンボルを `dlopen`/`dlsym` + `rl_fn` + SpringBoard `dlopen`/`dlsym` で実行時解決し、欠落はエラー dict と status `probe` に返す。全 remote 呼び出しは `@try/@catch`。フック（`MSHookMessageEx` 等）による既存クラス改変なし、respring / exit 呼び出しなし。
- **arm64e PAC**: SpringBoard の `dlsym` で得た関数ポインタは `g_pump_sign` で key A / modifier 0 に正規化してから `rl_raw` に渡す（`rl_fn` 経由も同様に再署名）。
- **respring 耐性**: SpringBoard pid（`g_inj_sbpid`）が変わったら、キャッシュ済みシンボル・event client・senderID・probe を破棄し、テストビューの Window/View/Label proxy は `gRetiredProxies` に退役させて解放しない（TouchGuard と同じ）。bridge 未準備（`g_rl_ready==0` / `g_inj_ready==0`）時は remote 呼び出しを行わずエラー返却。
- **所有権**: `iohid_local` は `IOHIDEventCreateWithBytes` の結果を `CFRelease`、`iohid_sb` は finger を Append(copy=1) 後に `CFRelease`、parent を dispatch 後に `CFRelease`。`sb_enqueue` は AuiTO と同様に enqueue 後に `CFRelease`（二重解放の可能性は未検証。もし SpringBoard 側で落ちる場合は release を外す）。`bks_send` は BKS 呼び出し後に `CFRelease`。
- **失敗時**: `ok:false`, `api:""`, `coords`, `error`, `attempts`, `lastError`, `[touchinject] ... failed` ログ。MCP は `isError:true`。
- **既存機能への影響**: ESP ScriptCanvas は Alert+5 の別ウィンドウのまま、TouchGuard は Alert+12 のまま（TouchInject は触らない）。テストビューは Alert+20・既定非表示・小窓で、表示中もテストボックス外は素通し。

---

## 7. 実機テスト手順（Breaker / オーナー向け）

前提: この IPA（ESP + TouchGuard + TouchInject 同梱）をインストール。jinsb 起動 → Log タブで **Inject**。
TouchInject は compiled tweak として既定 ON（Tweaks → Built in に `TouchInject` が出る。OFF なら ON にして再 Inject）。
**TouchGuard のレコーディングは停止**しておく。ESP はそのままで良い。

### Step 1: 状態確認

MCP で `touch_inject`:
```json
{"action": "status"}
```
確認項目:
- `installed: true`, `injected: true`
- `availableApis`（例: `["iohid_local","iohid_sb","sb_enqueue"]`）
- `probe.local.ok` と `probe.springboard.symbols`（`IOHIDEventSystemClientCreate`, `IOHIDEventSystemClientDispatchEvent`, `IOHIDEventCreateDigitizerEvent`, `IOHIDEventCreateDigitizerFingerEvent`, `IOHIDEventSetSenderID`, `IOHIDEventCreateWithBytes`, `IOHIDEventSetIntegerValue`, `IOHIDEventSetFloatValue`, `IOHIDEventAppendEvent`）
- `probe.springboard.selectors`（`UIApplication._enqueueHIDEvent:` の有無）
- `probe.springboard.bksSymbols`（`BKSHIDEventSendToFocusedProcess` の有無）
- `orientation`（`rotation`, `source`, `naturalWidth/Height`, `uprightWidth/Height`）— iPad13,4 ランドスケープなら rot=90 または 270、upright 1194×834、natural 834×1194 を期待。
- `senderId` / `senderIdSource`（`ioregistry:AppleMultitouchDevice` が理想。`fallback:...` なら §7 Step 6 参照）

### Step 2: テストビューで候補 API を切り分け（最優先）

1. `{"action": "test_show"}` → 画面中央にオレンジの `TouchInject テスト タップ: 0` が出る（出ない場合は `testView.shown` / `lastError` を確認）。
2. `{"action": "test_tap"}` → 戻り値の `deliveredToTestView` と `testView.taps` を確認。`deliveredToTestView:true` なら**合成タッチがシステムに届いている**。
3. 候補ごとに明示テストして、どの `api` が届くか記録する:
   - `{"action": "test_tap", "api": "iohid_local"}`
   - `{"action": "test_tap", "api": "iohid_sb"}`
   - `{"action": "test_tap", "api": "sb_enqueue"}`
   - `{"action": "test_tap", "api": "bks_send"}`
   各結果の `ok`, `api`, `coords`, `error`, `deliveredToTestView`, `testView.taps`, `testView.lastPoint`, `attempts` を控える。
   `testView.taps` が増えなかった候補は「dispatch は返ったが未配送」。`ok:false` の候補は `error` に欠落シンボル/生成失敗が出る。
4. `{"action": "status"}` で `apis.<name>.sends/failures` と `testView.taps` を再確認。

### Step 3: 座標系の確認

テストビューが出ている状態で、画面の四隅寄りを狙う場合:
- upright 座標: `{"action": "tap", "x": 100, "y": 100}` → テストボックスの外（左上）ならテストビューは増えず、下の画面（ゲーム/ホーム）に届く。`testView.taps` が増えるなら座標変換がずれている。
- 中央付近を細かく狙う: `{"action": "test_tap"}` の `testPoint`（upright 中心）と同じ座標を `tap` で直接送り、`testView.taps` が増えるか確認。
- ずれがある場合:
  1. `{"action": "tap", "x": 0.5, "y": 0.5, "space": "normalized"}` → 画面中央に届くか。
  2. `{"action": "tap", "x": 417, "y": 597, "space": "natural"}`（iPad13,4 の自然中心）→ 中央に届くか。
  3. `{"action": "tap", "x": 0.5, "y": 0.5, "space": "normalized"}` は届くが upright/natural が回転している場合 → `coords.rotation` と `orientation.source` を控えて報告（回転表の符号または activeInterfaceOrientation の解釈を修正）。
- 画面の向きをポートレート/逆ランドスケープに変えて同様に確認（`orientation.rotation` が追従するか）。

### Step 4: ゲーム UI への到達確認（オーナー最終確認）

1. `{"action": "test_hide"}` でテストビューを隠す（**必須**。出したままだと中央の小窓だけタッチを奪う）。
2. ゲーム（Knives Out の射撃場など）を前面にし、ESP のシーン座標（upright logical points）で目的のボタン座標を指定:
   ```json
   {"action": "tap", "x": 597, "y": 417}
   ```
   射撃ボタンや UI ボタンが反応するか確認。`api` を明示して Step 2 で当たった候補を使う。
3. 連打（TapSpam の素）: `{"action": "tap", "x": ..., "y": ..., "durationMs": 30}` を複数回、または `down` → wait → `up` を繰り返す。
4. ドラッグ（AutoAim の素）:
   ```json
   {"action": "down", "x": 500, "y": 400, "id": 0}
   {"action": "move", "x": 530, "y": 395, "id": 0}
   {"action": "move", "x": 560, "y": 390, "id": 0}
   {"action": "up",   "x": 560, "y": 390, "id": 0}
   ```
   エイム/カメラが動くか確認。`cancel` で中断できるかも確認。
5. もし座標がずれる場合は §3 / Step 3 の切り分けを実施。

### Step 5: 安定性・共存確認

- Tap を 20〜50 回連続で送り、respring / クラッシュ / タッチバグが起きないこと。
- ESP オーバーレイと TouchGuard（遮断円・レコーディング）が従来どおり動くこと。
- respring 後: Log タブで再 Inject → `touch_inject status` が `installed:true, injected:true` を返し、テストタップが再び届くこと（キャッシュ・テストビューが再作成される）。
- TouchGuard レコーディング中に `touch_inject tap` を送った場合、TouchGuard が吸収するためゲーム/テストビューには届かない（仕様どおり。共存確認用）。

### Step 6: senderID が fallback の場合

`status` で `senderIdSource` が `fallback:0x8000000817319372` かつテストタップが未配送なら:
1. `{"action": "config", "senderId": "0x8000000817319372"}`（既に同じなら変化なし）
2. それでも駄目なら、`status.probe.springboard.symbols` の `IOServiceMatching` / `IOServiceGetMatchingService` / `IORegistryEntryGetRegistryEntryID` が false でないか確認。true なら `status.senderId` が実際の registry entry ID になっているはず。
3. どうしても届かない場合は、既存の `Cmd.m` の `panels` コマンド等で実際の panel registry ID を調べ、`config` で上書きして試す。

### Step 7: 不具合時に報告してほしいもの

- 端末・iOS バージョン・画面向き
- `touch_inject status` の JSON（特に `availableApis`, `probe`, `orientation`, `senderId`, `senderIdSource`, `apis`, `testView`）
- `test_tap` 各 `api` の戻り値（`ok`, `error`, `attempts`, `deliveredToTestView`, `testView.taps`, `testView.lastPoint`）
- `get_logs` の `[touchinject]` 行（`local IOKit`, `ready`, `senderId resolved`, `down sent`, `failed` 等）
- ゲーム/UI で反応したか、座標のずれ方（x/y 入れ替わり・上下左右反転・90°回転など）

---

## 8. 既知の制限・未検証点

- **実機未検証**: ワーカーは実機 MCP を触っていない。iOS 27.2.1（iPhone 17）/ iOS 27（iPad13,4）でどの候補が実際に配送されるかは §7 の確認待ち。特に `iohid_sb` のスタック引数フレーム（`touch`/`options` を +0xE0 以降に置く）は `Hook.m` の `fcntl` と `Pump.h` の規約に基づく実装で、実機での動作は未確認（だから auto の第一候補は `iohid_local`）。
- **配送の成否は dispatch の戻り値では判定できない**: `ok:true` は「エラーなく送出呼び出しが返った」の意味。テストビューのカウンタ / ゲーム UI で確認する。
- **マルチタッチ未実装**: 1 イベントに finger 1 本のみ（hand イベントに finger 1 個を append）。`id` で index/identity を分けるが、同時に複数 finger を 1 イベントに同梱しない。TapSpam/AutoAim は単指で足りるため最小構成とした。
- **ドラッグの補間・タイマーなし**: `down`→`move`→`up` を呼び出し側が送る。`touchinject_tap_ex` のみ内部で `nanosleep` する。
- **無効/範囲外座標**: 画面外は `TI_ERR_RANGE` で拒否（±0.5pt の境界許容、clamp）。`normalized` は 0..1（±0.001 許容）。
- **`testView` の座標系**: SpringBoard のウィンドウが natural 座標系か rotated 座標系かは初回 layout 時の window bounds で判定して保持する。テストビュー表示中に画面を回転した場合、位置は再計算するが座標系判定は表示開始時のものを引き継ぐ（気になる場合は再 Inject で作り直す）。
- **TouchGuard レコーディング中は吸収される**（TouchGuard の `sendEvent:` フックが全タッチを飲む）。テスト時は TouchGuard レコーディング停止。
- **`sb_enqueue` / `bks_send` は実験候補**: `_enqueueHIDEvent:` は BKS digitizer info / context バインドが無いと配送されない可能性、`BKSHIDEventSendToFocusedProcess` はイベントの BKS メタデータ未設定のため配送されない可能性がある。`sb_enqueue` は enqueue 後の `CFRelease` の所有権が未検証（クラッシュ時は release を外す）。
- **UITouch 生成（PTFakeTouch 風）は未実装**（private UIKit 内部依存のため）。`_handleEventQueue:` / `sendEvent:` は探索のみ。
- **prefs / Tweaks UI なし**: 設定は MCP / C API のみ。senderID 上書きも実行時のみ（永続化しない）。
- **テストビューは中央の小窓**: 表示中はその矩形だけタッチを奪う。ゲーム確認前に `test_hide` 必須。

---

## 9. 将来の TapSpam / AutoAim の土台

- 低レベル API: `touchinject_down/move/up/cancel(x, y, fingerId)`（既定 upright・auto api）と `touchinject_phase(phase, x, y, id, space, api)`。座標変換・api 選択・カウンタ・ログ・エラー整形を共通化済み。
- 単発: `touchinject_tap(x, y)` / `touchinject_tap_ex(x, y, durationMs, fingerId, space, api)`。
- TapSpam は `touchinject_tap_ex` を連続呼び出し、または `down`→`up` を短い duration で繰り返すだけで作れる。AutoAim は `down` で押さえ、`move` を 30〜60Hz で送り、`up`/`cancel` で離す。いずれも同じ finger id を使えば index/identity が安定する。
- `api` は一度当たった候補（`gLastGoodApi`）を auto が優先するので、実機で当たった候補を自動的に使い続ける。固定したい場合は `api` を明示する。
- C API は `jinsb/TouchInject.h` に分離済み（Game 側のスクリプトや将来の SpringBoard 内ロジックから呼べる）。

---

## 10. ビルド・CI・成果物

- CI 緑コミット: `6d43a89c900f8331c2d5a6928d8a31d5397160aa`（`origin/esp`。`TouchInject: mark public C API functions __attribute__((used)) ...`）
- CI run: https://github.com/shafuneko/jinsb/actions/runs/53155495756 （**success**、全 step 成功。runner `macos-26-intel`）
- 初回 run https://github.com/shafuneko/jinsb/actions/runs/53155213637 は tweak assembly 生成・ホストテスト・app build まで成功したが、IPA 検証の `check_symbols.py` で未参照の C API wrapper 5 関数（`_touchinject_tap`, `_touchinject_down`, `_touchinject_move`, `_touchinject_up`, `_touchinject_cancel`）が linker の dead-code stripping で消えていた。11 個の public API 関数に `__attribute__((used))` を付けて再 push（`6d43a89`）し、緑化。初回は Publish step 到達前に失敗したため Release 上書きは 2 回目 run の **1 回のみ**。
- Release: `mcp-overlay-latest`（`esp` push で更新。Release body に TouchInject 行と SHA256 を反映、asset `jinsb-mcp-overlay-unsigned.ipa` / `.sha256` / `generated-tweaks.tar.gz` を差し替え）
- IPA: `jinsb-mcp-overlay-unsigned.ipa` **4,324,560 bytes**（4.1M）/ SHA256 **`7ee2f7a4e2e06952c09db43ccba3219ec4db451ca7ff8cf54e90085705b30b9c`**。fat arm64e + arm64e.x1（cpusubtypes `[2, 12]`、FAT CHECK OK）、bundle id `com.shafuneko.jinsb.mcp`
- host tests: **553 PASS / 0 FAIL**（CI `node tools/test_knivesesp.js`。TouchInject C コア 46 チェック＋静的検証＋生成 assembly 検証を含む）
- `check_symbols.py`: `SYMBOL CHECK OK`。`_touchinject_status _touchinject_tap _touchinject_tap_ex _touchinject_down _touchinject_move _touchinject_up _touchinject_cancel _touchinject_phase _touchinject_config _touchinject_test_view _touchinject_test_tap _ti_convert_point _ti_pack_finger_frame _ti_pack_parent_frame` を含む（`_touchguard_*` / `_tg_*` / `_script_*` / `_esp_demo_*` / `_overlay_hud_*` も従来どおり存在）
- 生成 assembly: `jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s`（750,646 bytes、CI run 53155495756 の `generated-tweaks.tar.gz` から同期して同梱。public API 関数に `.no_dead_strip` 付き。TouchGuard の assembly は CI 生成物と一致していたため変更なし）
- assembly/docs 同期コミットは `[skip ci]` で push（追加の CI / Release 上書きなし）

### 変更ファイル

- 新規: `tweak_sources/TouchInject/TouchInject.m`, `jinsb/TouchInject.h`, `jinsb/TouchInjectCore.h`, `jinsb/TouchInjectCore.c`, `tools/test_touchinject_core.c`, `tools/test_touchinject.js`, `TOUCHINJECT.md`
- 変更: `jinsb/MCP.m`, `jinsb/TweakRT.m`, `.github/workflows/mcp-overlay.yml`, `tools/test_knivesesp.js`, `tools/test_touchguard.js`, `MCP.md`
