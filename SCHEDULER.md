# KnivesESP 協調スケジューラ（SCHEDULER）

KnivesESP v1.1.28 で、ESP / AutoAim / 検出 / 描画 / タッチを**機能ごとの独立タスク**に分離し、
優先度・読取予算・時間予算つきの**協調的非同期スケジューラ（orchestrator）**で動かすようにしました。
1 つの重い機能（遠距離エンティティ解決、HP/名前探索、スケルトン、辞書走査、リカバリ、弾速/感度探索、
UI 状態プローブ等）が遅い・失敗しても、P0（カメラ読み・AutoAim 制御・タッチ・描画/publish）は止まりません。
既存の ESP 描画・AutoAim（v1.1.23 の安全挙動 + v1.1.27 のプリセット/UX を維持）の挙動（連続 1 タッチ、予約 finger id6 限定 up/cancel、cancel-all 禁止、
8px/1.5° cap、人間優先で停止しない、毎 tick 最寄り再選択、リード、UI 停止、ADS 継続、安全解放、残留 0）・
diagnostics・prefs/NOTE は維持しています。

## 1. 背景（計測したボトルネック）

ホストのメモリフィクスチャ（7 体、v1.1.23 同期パイプライン）での 1 tick あたり読取内訳:

| フェーズ | 読取シェア | 備考 |
|---|---|---|
| buildOps（描画準備 + AutoAim 設定/UI/プローブ含む） | 約 60% | プロパティ、頭/ボーン、LocalConfig/スキーム、UI プローブ |
| エンティティ走査（候補列挙・static/model/world 読取） | 約 25% | dict 走査、型判定、スロット再収集 |
| Python / space / self スロット | 約 11% | 初回の builtins 辞書走査を含む |
| カメラ | 約 4% | origin/matrix/fov/flag の 6 リード |

同フィクスチャの最大スパイクは **1744 reads/tick**（320 ボーンの bone map 構築 + prop class map 構築 +
LocalConfig/UI プローブが重なった瞬間）。実機報告では `diag.readCallsAvg` ~90–120/tick、`readCallsMax` ~4856、
loop dip（一時 24fps 等）があり、重い同期処理がカメラ・AutoAim・描画を詰まらせていました。

本ブランチは v1.1.27 までの変更（12 セクション prefs・snaplineWidth/labelBackdrop・ESP HUD refresh・AutoAim プリセット UX）を取り込み、v1.1.28 では上記を機能別タスクへ分割し、P0 は毎 tick 必ず実行、P1–P3 は読み取り/時間予算の範囲で
協調実行（予算超過はカーソル保存して次 tick に再開）、ループが遅いときは watchdog が P2/P3 を間引く/一時停止します。

## 2. 1 tick の流れ

```
tick(now):
  KRW 待機ゲート（従来どおり。未開始なら 5Hz ポーリングのみ）
  schedBeginTick(now)        // watchdog 判定 → 予算計算（level / AutoAim lock 反映）
  schedRunPhase('pre', now)  // P0 pre: frame → target+camera → python/space/self → AutoAim 制御/タッチ
  schedRunBackground(now)    // P1 → P2 → P3（優先度・pending・deadline 順、予算内で協調実行）
  schedRunPhase('post', now) // P0 post: scene 構築（snapshot のみ）→ publish → frame 統計/watchdog ログ
  schedEndTick(now)          // 優先度別 read/ms 内訳・EWMA 更新
```

- **P0 は必ず先に完了**し、バックグラウンド予算が尽きても P0 post（描画/publish/統計）は保護リザーブで実行されます。
- P0 の AutoAim 制御は**前 tick までに原子的コミットされたレコードスナップショット**と最新カメラ/タッチ入力だけで
  動作します（背景スライスの途中状態を読みません）。描画（P0 post）は同 tick の P1/P2 がコミットした最新
  スナップショットと現在カメラから純粋計算で投影・枠・ボーン・頭マーカーを構築します（この経路にメモリ読取はありません）。

## 3. タスク定義

```js
{
  name: 'p2.visuals', priority: 2, phase: 'bg',   // P0 は phase 'pre'/'post'
  intervalMs: 0,                                   // 0 = 毎 tick。>0 は前回実行からの経過で due 判定
  budgetMs: 2.0, maxReads: 560,                    // 1 スライスの時間/読取上限
  deadlineMs: 200,                                 // 期限（同優先度の実行順・deadlineMisses 診断に使用）
  sliceable: true,                                 // ctx.setCursor()/ORCH_CONTINUE で次 tick 再開
  backoffMs: 100, backoffMaxMs: 5000, maxErrors: 6, errorDisableMs: 15000,
  run(now, ctx) { ... }                            // 例外はタスク単位で隔離
}
```

`ctx`: `maxReads / maxMs / remainingReads() / hardReadsLeft() / shouldYield() / step() / yield(reason) /
setCursor(v) / state`。タスクは `return ORCH_CONTINUE`（`ctx.yield()` の戻り値、または `false`）で中断、
`true`（その他）で完了。`ctx.setCursor('...')` の値が `espStatus().scheduler.tasks[name].sliceCursor` に出ます。

### タスク一覧

| タスク | 優先度 | phase | interval | deadline | スライス上限 | 内容 |
|---|---|---|---|---|---|---|
| `p0.frame` | P0 | pre | 0 | - | 16 reads / 0.6ms | overlay shown/show リトライ、回転、captureProtection 設定 |
| `p0.target_camera` | P0 | pre | 0 | - | 24 reads / 0.6ms | ensureTarget（PID/module/liveness）、カメラ 6 フィールド読み＋カメラ予測 |
| `p0.space_self` | P0 | pre | 0 | - | 96 reads / 0.8ms | resolvePython（分割可）、genv/space スロット、self 位置 |
| `p0.autoaim` | P0 | pre | 0 | - | 48 reads / 1.2ms | AutoAim 状態更新、候補選択（snapshot）、PD 制御、touch down/move/up/recenter、安全解放 |
| `p1.touch` | P1 | bg | 0 | 120ms | native のみ | 物理タッチ詳細診断（100ms スロットル） |
| `p1.entities` | P1 | bg | 0 | 100ms | 520 reads / 1.6ms | 既知候補の static 更新・model 解決・world 読取・速度/予測・投影・スナップショット pos/static コミット |
| `p1.aim_refresh` | P1 | bg | 0 | 120ms | 120 reads / 0.8ms | AutoAim サークル内候補の HP/is_dying 最小更新（100/500ms 間隔） |
| `p2.props` | P2 | bg | 0 | 200ms | 480 reads / 2.0ms | 描画候補 + AutoAim 候補の prop chain / class map / HP / 名前 / 陣営 / is_dying、props コミット |
| `p2.visuals` | P2 | bg | 0 | 200ms | 560 reads / 2.0ms | 骨格検証・bone map/head rig 走査（分割）・15 関節/頭ローカルキャッシュ更新、visual コミット |
| `p2.aim_config` | P2 | bg | 0 | 400ms | 140 reads / 0.8ms | LocalConfig 解決/再読込（2s）、感度スキーム探索（10s）、ADS フラグ |
| `p2.ui_probe` | P2 | bg | 0 | 400ms | 90 reads / 0.6ms | ゲーム UI 開放状態の instance 属性プローブ（300ms TTL、global フックは P0 で即時評価） |
| `p2.weapon_speed` | P2 | bg | 100ms | 300ms | 40 reads / 0.4ms | 武器弾速フック結果のキャッシュ（P0 は 500ms 有効） |
| `p2.render_probe` | P2 | bg | 0 | 400ms | native のみ | overlay.title/status（500ms）、engine carrier（2s） |
| `p3.py_resolve` | P3 | bg | 0 | 600ms | 280 reads / 1.6ms | Python builtins 辞書の genv 探索の続き（P0 で終わらなかった分） |
| `p3.candidates` | P3 | bg | 0 | 500ms | 460 reads / 2.0ms | AOI 辞書/走査（分割 cursor）、新規登録（NEW_RECORD_BUDGET=2/tick）、未解決レコード再試行、統計、掃除 |
| `p3.recovery` | P3 | bg | 0 | 1200ms | 420 reads / 2.2ms | 候補崩壊リカバリ（キャッシュ破棄→py/genv/space→gather→再走査→ログ/バックオフ）を分割状態機械で実行 |
| `p3.diag` | P3 | bg | 1000ms | 3000ms | 8 reads / 0.3ms | 詳細診断スナップショット（キャッシュ数等） |
| `p0.scene` | P0 | post | 0 | - | 8 reads / 1.8ms | snapshot から ops 構築、scene / sceneKey / WebView 用 sceneJson を**1 回の stringify** で生成 |
| `p0.publish` | P0 | post | 0 | - | 4 reads / 2.2ms | 最新 scene の eval/draw publish、同一 scene スキップ、overlay 復旧/watchdog |
| `p0.stats` | P0 | post | 0 | - | 8 reads / 0.5ms | loop ms/FPS、tick 読取統計、5s ステータスログ（`sched[...]` 付き） |

### 優先度クラス

- **P0（絶対に守る・毎 tick）**: カメラ読み、Python/space/self スロット、AutoAim 制御（キャッシュ済み候補で
  ターゲット選定・8px/1.5° cap・touch down/move/up・安全解放）、円/最小描画、シーン publish、フレーム統計/watchdog。
- **P1（高頻度）**: タッチ状態診断、onScreen/近距離エンティティ位置・予測速度、AutoAim 候補の最小更新。
- **P2（中）**: HP/max_health/名前/team/faction/is_dying/死亡状態、頭/ボーン、感度 LocalConfig/スキーム、
  武器弾速、UI 開放状態プローブ、描画/エンジン診断。
- **P3（バックグラウンド）**: 候補列挙/未解決エンティティ解決、辞書・プロップチェーン・Python ヒープの分割走査、
  候補崩壊リカバリ、キャッシュ掃除、詳細診断。

## 4. 予算（既定値）と上書き

`espStatus().scheduler.budgets` で実効値、`espSetConfig({...})` で上書き可能（prefs UI には出しません）。

| キー | 既定 | 意味 |
|---|---|---|
| `schedTotalReads` | 2700 | 1 tick の総 read 上限（P0 実測 + P1–P3 + P0 post リザーブ + hard margin 64 を差し引いた分で P1–P3 を配分） |
| `schedP0ReserveReads` | 260 | P0 用リザーブ（P0 実測がこれを超えても hard cap 側で P1–P3 を止める） |
| `schedP1Reads` / `schedP2Reads` / `schedP3Reads` | 520 / 1250 / 450 | 優先度別の 1 tick read 予算（合計が `total - p0Reserve` を超える場合は比例縮小） |
| `schedHardMargin` | 64 | 1 スライス単位の read 超過を見込んだ hard cap マージン |
| `schedEnabled` | true | false で予算制限・watchdog を実質無効化（全タスクを同 tick で完走、デバッグ用） |

時間予算は `period = 1000 / updateHz` から算出し、P1 = period×0.42×0.42、P2 = period×0.42×0.32、
P3 = period×0.42×0.32（各 2.4ms 上限）。60Hz では P1≈2.4ms / P2≈2.24ms / P3≈2.24ms が 1 スライス上限。
fixture では既存の全挙動テストが同 tick で完走するよう、通常時の予算はスパイクを吸収しつつ
hard cap（既定 2700 reads/tick）で必ず頭打ちになります（旧同期実測の最大 4856 reads/tick を上限化）。

## 5. スナップショット/整合性

- 背景タスクはワーキングレコード（`entityCache` の `rec`）を更新し、レコード単位で
  `commitSnapshot(rec, now, groups)` を呼んで**新しい不変スナップショットオブジェクト**を `rec.snap` に差し替えます。
- コミットグループ: `pos`（world/rot/vel/pred/proj/dist/inFront/onScreen）、`static`（resolved/modelResolved/
  isSelf/isBot/isTeammate/isEnemy/oriName 等）、`props`（alive/dead/downed/isDying/hp/name/faction 等）、
  `visual`（headLocal/neckLocal/skeletonNative/boneResolved/boneIdx/boneOrder/boneLocals 等）、`seen`（lastSeen）、
  `all`（新規レコード）。グループ外のフィールドは前回スナップショットから引き継ぐため、途中まで進んだ別タスクの
  部分更新が P0 に漏れません。
- スナップショットは世代番号 `gen` を持ち、旧オブジェクトは変更されません。P0 AutoAim（pre）と P0 描画（post）は
  `rec.snap` のみを読みます。タスクが例外を投げた/スライス途中で中断した場合、ワーキングレコードが部分的に
  変わっていても `rec.snap` は前回の有効データのままなので、AutoAim/描画は継続します。
- 背景（P2 props/visuals、P1 aim_refresh）の候補選択は「最後に完了した候補列挙の active 集合」を使い、
  スナップショットの `lastSeen` が古いだけで tick ジャンプ時に候補が消えることはありません。
  P0 描画/AutoAim のゴースト除外は従来どおり `lastSeen` の 1.2s 鮮度で行います。

## 6. 分割（スライス）とカーソル

| 処理 | 分割単位 | `sliceCursor` 例 |
|---|---|---|
| Python builtins['genv'] 探索 | 辞書エントリ（192 エントリずつ blob 読み、1 エントリごとに `ctx.step()`） | `py:<idx>` |
| 候補列挙（AOI dicts + lookup_entities） | 辞書ソース / エントリ（型再読込は新規・変更エントリのみ） | `gather:dicts:1:42` |
| 候補登録・未解決再試行 | 候補 1 件ずつ（static/model 更新） | `scan:3/7` |
| prop class map 構築（P3 ハッシュマップ走査） | ノード 1 件ずつ（クラスごとにキャッシュ、途中状態は `PROP_MAP_STATE`） | `propmap:1:23` |
| bone map 構築（ボーン名スキャン） | ボーン 1 件ずつ（`BONEMAP_SCAN`、1 新規リグ/250ms 制限は維持） | `bonemap:33/320` |
| head rig スキャン | ボーン 1 件ずつ（`HEAD_RIG_SCAN`、最早 head 発見で打ち切り） | `headrig:9/320` |
| 15 関節ローカル更新 | 関節 1 件ずつ（`rec.boneRefresh`、完了まで旧 `boneLocals` を維持） | `bonelocals:7/15` |
| 描画候補の props / visuals | レコード 1 件ずつ（prop chain/map 待ちは同レコードを次スライスで再開） | `props:2/6`, `visuals:1/5` |
| エンティティ位置更新 | 候補 1 件ずつ | `entities:4/7` |
| 候補崩壊リカバリ | phase 単位（py→genv→space→gather→rescan） | `recover:gather`, `recover:scan:2/7` |
| キャッシュ掃除 | 候補列挙完了時に unseen >3s を削除（従来と同じ 3s 寿命） | - |

注: `p2.aim_config`（LocalConfig 解決/再設定・感度スキーム探索）と `p2.ui_probe`（UI 状態の instance 属性走査）、`p2.props` の prop chain 解決は 1 回の属性走査が原子的なため、残りスライス予算が必要量（48〜90 read）を下回る場合は開始せず次 tick に回します。実行時は走査 1 ステップ分（数十〜百 read 程度）の予算超過があり得ますが、hard cap と P0 リザーブで 1 tick 総量は保護されます（LocalConfig 解決は初回・2 秒ごと、スキーム探索は 10 秒ごと、UI プローブは 300ms ごと）。

## 7. 失敗隔離・バックオフ・タイムアウト

- 各タスクは `schedRunTask` の try/catch で独立実行。例外はそのタスクのみ `errors++` / `lastError` 記録し、
  `backoffUntil = now + min(backoffMaxMs, backoffMs × 2^(連続エラー-1))`（既定 100ms から最大 5000ms）。
  バックオフ中は due でも `skipped++` で実行せず、他タスクは継続。
- 連続エラーが `maxErrors`（既定 6）に達すると `disabled=true` / `disabledReason` を立て `errorDisableMs`（既定 15s）後に再試行。
- 非協調タスクの時間超過（`elapsed > 2×sliceMs + 6ms`）は `timeouts++` としてバックオフ（P0 は記録のみで無効化しない）。
- **AutoAim 安全解放**: `p0.autoaim` が例外を投げた場合はその場で `autoAimReleaseTouch('autoaim-error')`
  （予約 finger id6 の `touch.up` のみ、cancel-all は絶対に使わない）→ ターゲット/ロック解除 → `pauseReason='error'`、
  バックオフ中は `touchDown` なら念のため解放を維持。カメラ無効・エンジン未接続・UI 開放・ターゲット消失時の
  解放経路は従来の `autoAimTick` のまま。
- `p0.target_camera` の例外時は `cam.valid=false` にして AutoAim のカメラ無効解放経路へ流します。
- 候補崩壊リカバリの失敗は従来どおり cooldown 1.6s + 指数バックオフ（最大 4s、20s 窓）で `detect` 診断に記録。

## 8. ダイナミック適応（lag watchdog）

`schedUpdateWatchdog(now)` が前 tick の実測から shed level 0..3 を決めます（tick 開始時に判定）。

- 遅い判定: `workMs > max(2.0, min(period×0.55, 12))`（tick 内の実処理時間）、または
  `loopMsAvg > max(period×1.5, period+4)` かつ `workMs > 1.2`、または `readsAvg > schedTotalReads×0.7`。
- 速い判定（復帰）: 遅くなく、`workMs <= max(1.0, period×0.35)` かつ `readsAvg <= total×0.5`。
- 遅い tick が続くと level 上昇（最大 3）。速い tick が **6 連続**するごとに level を 1 下げて復帰。

| level | P1 | P2 レート | P3 レート | P2/P3 read スケール | P3 状態 |
|---|---|---|---|---|---|
| 0 | 1× | 1× | 1× | 1 / 1 | 通常 |
| 1 | 1× | 1.5× | 2.5× | 0.8 / 0.6 | 通常（P3 ms 0.6×） |
| 2 | 1× | 2.5× | 4× | 0.55 / 0.25 | 通常（P3 ms 0.35×） |
| 3 | 1× | 4× | - | 0.25 / 0 | **一時停止**（due タスクは skipped/deferred） |

- **AutoAim ロック中/タッチ保持中**は P0/P1 を優先: P1 予算はそのまま、P2/P3 の read 予算を 0.8×/0.6× に削り、
  P2 レート ×1.2、P3 レート ×1.35（`shedding.lockPriority=true`）。P0 AutoAim 自体は常に無条件実行です。
- `workMs` は fake clock の飛び（テストの tick(1500) 等）では増えないため、tick 間隔の見かけのジャンプではなく
  「tick 内で実際に使った時間（読取レイテンシ含む）」で判断します。

## 9. 観測/診断

### `espStatus().scheduler`

- `enabled`, `tick`, `tasks{name: {...}}`, `list[]`
- 各タスク: `priority, phase, intervalMs, effectiveIntervalMs, budgetMs, maxReads, deadlineMs, sliceable, enabled`,
  `runs, slices, completed, avgMs, maxMs, lastMs, lastReads, readsAvg, readsMax`,
  `budgetHits, deferred, skipped, errors, timeouts, deadlineMisses`,
  `backoffUntil, backoffRemainingMs, disabled, disabledReason, lastRunAt, lastRunAgeMs, lastDoneAt, lastDoneAgeMs`,
  `pending, sliceCursor, lastYieldReason, lastError, due`
- `budgets`: 実行時の `totalReads, p0ReserveReads, hardMarginReads, p1Reads, p2Reads, p3Reads, p1Ms, p2Ms, p3Ms, bgMs, periodMs`
- `tick`: `reads, readsP0..readsP3, msP0..msP3, workMs, readsMax, deferred, skipped, budgetHits, errors, capHit`
- `ewma`: `p0Ms..p3Ms, workMs, p0MsMax..p3MsMax, readsP0..readsP3, readsP0Max..readsP3Max`
- `shedding`: `active, level, reason, autoAimLocked, lockPriority, p1Rate, p2Rate, p3Rate, p2Paused, p3Paused, p2ReadScale, p3ReadScale, shedCount, restoreCount, lastShedAgeMs, lastRestoreAgeMs`
- `watchdog`: `level, slowStreak, fastStreak, lastReason, lastSlowTrigger, periodMs, slowThresholdMs, workMs, loopMsAvg, readsAvg, autoAimLocked`
- `readCap`, `snapshot {commits, records, lastGen, tasksPending}`, `diag`（p3.diag のキャッシュ数スナップショット）

### 既存セクションとの互換

`espStatus().loop/diag/render/autoAim` は従来のフィールドを維持しています。追加分:

- `espStatus().diag.scheduler`: `enabled, level, shed, reason, p2Paused, p3Paused, autoAimLocked, lockPriority,
  readsP0..readsP3, msP0..msP3, workMs, budgetHits, deferred, skipped, errors, capHit, readsBudget, pending[]`
- `espStatus().diag.readCalls/readCallsAvg/readCallsMax` は従来どおり 1 tick の総 read（P0–P3 合計）。
- `espStatus().render.jsBuildMs / jsDrawMs / jsStringifyMs / sceneBytes`、`native.*` は描画コストの計測用。
- `espStatus().autoAim.touchCallMs {calls, lastMs, avgMs, maxMs}` はネイティブ touch ブリッジ呼び出しの JS 計測。
- 5 秒ステータスログ末尾に `sched[lvl=... p0=..ms p1=..ms p2=..ms p3=..ms r=p0/p1/p2/p3 bud=.. def=.. skip=.. err=..]` を追加。
- `globalThis.espScheduler`: `status()`（`scheduler` と同形）、`defineTask(def)` / `removeTask(name)` / `setEnabled(name, on)`（テスト・MCP からの一時タスク注入用）。

### ネイティブ側の扱い

jinsb の mem API は同期のため、JS 側の read 予算・チャンク分割・カーソルを第一の対策としました。
シーン publish は `sceneKey` JSON をそのまま WebView の `window.__frame(...)` ペイロードに再利用し
（末尾に `loopHz` を挿入）、**1 tick の大きな `JSON.stringify` を 2 回から 1 回に削減**しています。
ネイティブ（TouchInject / ScriptCanvas）の変更は今回不要と判断し、変更していません。
実機で `p0.autoaim.lastMs` / `autoAim.touchCallMs.maxMs` が大きい場合はネイティブのタッチディスパッチが
P0 ボトルネックなので、`scheduler.tasks['p0.autoaim']` と合わせて切り分けてください
（必要ならネイティブ側のバッチ化を別途検討）。

## 10. 実機確認手順（オーナー向け）

前提: 新しい IPA（または esp-repo/Sources から v1.1.28 を script_load）を入れ、Inject → Start KRW。

1. **基本確認（デモ/ゲーム）**: デモ ON で描画・円・統計が従来どおり出ることを確認。ゲームでは AutoAim ON
   （既定 OFF）で円ロック・指追従・UI 開放時の即解放を確認。
2. **重い状況**（複数ボット 20 体以上 / 射撃場 / 感度スキーム / リカバリ / ゲーム UI / AutoAim ON / showBones ON）で
   5〜10 秒動かし、MCP から `script_eval` で `espStatus()` を取得（または 5 秒ログの `sched[...]` を確認）。
3. 見る値:
   - `diag.readCallsAvg` / `diag.readCallsMax`: 旧版より低下し、`scheduler.budgets.totalReads` を超えないこと。
   - `loop.ms` / `loop.fps`: 旧版の dip（24fps 等）が改善し、AutoAim ON 中も `autoAim.moves/failures` が
     正常（failures 増加なし、touchDown 維持）であること。
   - `scheduler.tick.msP0` / `msP1..P3`、`scheduler.ewma.workMs`、`scheduler.shedding`:
     重い局面で `level` が上がり `p3Paused`/`p2Rate`/`p3Rate` が間引かれ、`msP0` は高くても数 ms に留まること。
     落ち着くと `restoreCount` が増え `level` が 0 に戻ること。
   - `scheduler.tasks['p3.candidates']` / `p2.visuals` / `p2.props` の `budgetHits` / `sliceCursor` / `pending`:
     重い処理がスライスされ次 tick に再開していること（`sliceCursor` が一時的に非 null）。
   - `scheduler.tasks['p0.autoaim'].avgMs/maxMs`、`autoAim.touchCallMs.maxMs`、`render.jsBuildMs/jsDrawMs/jsStringifyMs`、
     `render.native.drawMs/renderMs`: P0/ネイティブのボトルネック切り分け。
   - `detect.recoveryCount` / `lastRecoveryResult`: 候補崩壊リカバリが従来どおり動くこと。
4. 問題があれば `espSetConfig({ schedTotalReads: 1800, schedP2Reads: 900, schedP3Reads: 400 })` のように
   予算を下げて A/B 可能（`espResetConfig()` で既定に戻る）。

## 11. ホストテスト

`node tools/test_knivesesp.js`（全 915 PASS、内訳は下記。v1.1.27 までの既存テスト + 本スケジューラ追加分）:

- `tools/test_knivesesp_scheduler.js`（新規 17 チェック）: タスク登録・診断形状、P1→P2→P3 順序、同一優先度の
  deadline 順、pending 優先、interval スロットル、ms 予算スライス→カーソル再開、1 tick read 上限（hard cap: 予算より hard cap が先に効くケース含む）と
  500 read 転送の完全性、例外バックオフ→指数バックオフ→無効化→クールダウン復帰、タイムアウト、lag watchdog の
  shed level 上昇（level 3 で P3 一時停止）/P0・P1 継続/6 fast tick ごとの復帰、AutoAim ロック時の P2/P3 予算トリム、
  スナップショットの原子的差し替え・世代・グループコミット・旧スナップショット不変性、WebView publish の
  単一 stringify と `loopHz` 付き eval ペイロード。
- `tools/test_knivesesp_mem.js` の scheduler 統合チェック（新規 9 チェック、既存フィクスチャ上）:
  実際の AutoAim/カメラ/描画/骨格を使い、0.4ms/read のレイテンシ + 重い P3 タスクでも P0 が毎 tick 動き
  AutoAim がロック/同指保持のまま、P0/P3 時間・read が有界で P3 がスライス/shed されること、収束後の復帰、
  実 bone map/bone local のスライス再開、未コミット更新が P0 に見えないスナップショット整合、
  `p0.autoaim` 例外時の id6 only 安全解放と継続、520 read/tick 上限下での P0 継続と貪欲 P3 のスライス。
- `SCHEDULER.md` の設計・タスク表・診断・実機確認手順の記載チェック（1 チェック）。
- 既存の全機能テスト（ESP 描画/HUD refresh、AutoAim v1.1.23 の安全挙動 + v1.1.27 プリセット、予測、検出リカバリ、メモリチェーン、レンダラ、タッチブリッジ、UX/prefs 12 セクション等）を維持。


## 12. リリース・検証記録（2027-01-02）

- バージョン: KnivesESP **v1.1.28**（v1.1.27 までの HUD refresh / 12 セクション prefs 59 キー / AutoAim プリセット UX を取り込み）
- コミット: `e248fde`（origin/esp の CI build fix `ea0470f` をマージ済み）
- ホストテスト: `node tools/test_knivesesp.js` **915 PASS / 0 FAIL**（CI の Host tests も PASS）
- CI: GitHub Actions `mcp-overlay-build` run **53266350697** — **success**（Host tests / Build app (unsigned, arm64e) / Package and verify unsigned fat IPA / Publish release）
- 成果物: Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` = **4,589,816 bytes**、
  SHA256 `3217aed45d12dd5289dd4f552dc885327a5ad0fbc2e4706e7b035bed4a7d96db`
- 実機確認（オーナー）: 本ワーカーは実機 MCP には触れていません。上記「10. 実機確認手順」に沿って、
  複数ボット/射撃場/AutoAim ON での `diag.readCallsMax`・`loop.ms`・`scheduler.tick.msP0`・`shedding`・
  `p0.autoaim.touchCallMs` を確認してください。
