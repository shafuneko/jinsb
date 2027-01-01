# Fixes16 — captureProtection secure UITextField 候補マトリクス拡張・検知欠落（candidate collapse）自動回復（KnivesESP v1.1.14 / ScriptCanvas native）

対象: `shafuneko/jinsb` `esp`（作業ブランチ `shafuneko/cormorant`）。関連: [ESP_FIXES15.md](ESP_FIXES15.md) / [ESP_FIXES14.md](ESP_FIXES14.md) / [ESP.md](ESP.md) / [MCP.md](MCP.md)。
**実機 MCP は未使用（オフライン改修のみ）**。実機検証は夜の Breaker / オーナーが行う。

---

## 1. Task A: captureProtection — secure UITextField 方式の実装・候補追加・復元保証

### 1.1 方針
- `UITextField.isSecureTextEntry = YES` を軸に、オーナー情報「isSecureTextEntry が録画とスクショに対して有効らしい」を
  実機で検証できるよう、**方式ごとに構成を分けた候補マトリクス**を ScriptCanvas（`tweak_sources/ScriptCanvas/ScriptCanvas.m`）に実装。
- **物理表示の ESP 描画を最優先**。どの候補も secure field は透明（`alpha=1.0`, `hidden=NO`, clear 背景/文字/tint, 空の
  `inputView`, 非空テキスト `" "` を clear 文字色で不可視, `userInteractionEnabled=NO`）で、全画面 field は透明のまま
  root の前面/背面に置くか、キャンバス layer だけを secure field の layer 配下へ移す。`window_mask` は opaque 白の
  mask にして通常表示を保つ。
- `auto`（既定）は従来どおり**安全フォールバック＝通常描画のみ**（この改修でも昇格しない）。
- `captureProtected` / `captureConfigured` は「その構成が適用されている」という**構成情報**であり、
  「スクショ・録画から実際に除外された」証明ではない（`captureVerified=false` 固定、`captureNote` に明記）。
  実機の iPad 画面録画＋スクショ＋物理表示の 3 点で判定する。

### 1.2 captureProtectionMethod 候補（既存 prefs キーは互換維持）
`source/tweaks/KnivesESP/package.json` の `captureProtectionMethod` options は次の 16 個（`自動` + 15 方式）。
既存 `captureProtection`（`通常（スクショ・録画に映る）` / `保護（実験的・要実機確認）`）は変更なし。
旧英語値・別名（`root_reparent`, `sublayer`, `subview`, `pixel`, `behind`, `multi`, `mask`, `filter`, `layer`, `secure`,
`_setsecure:` 等）は JS/native の正規化で同じ方式に寄せる。未知の値は `自動` にフォールバック。

| 方式 | 構成 | 主な確認点 |
|---|---|---|
| `textfield` | 全画面透明 secure UITextField を window 前面に追加（firstResponder なし、空 inputView、text あり） | 基本動作（field 単体） |
| `textfield_fr` | 上記 + `becomeFirstResponder`（window は key にしない） | firstResponder の効果 |
| `textfield_key` | `textfield_fr` + `gWin makeKeyWindow`（前の key window を保存し解除時に復元、無ければ `resignKeyWindow`） | window key 状態＋firstResponder の効果。ゲーム入力への影響に注意（問題があれば不採用） |
| `textfield_behind` | 全画面 secure field を root の**背面**（`insertSubview:atIndex:0`）+ firstResponder | 前面/背面の差 |
| `textfield_sublayer` | 全画面 secure field + firstResponder、**オーバーレイのキャンバス layer (`gLayer`) を secure field の canvas sublayer 配下へ移動**（canvas が無ければ field.layer 直下） | 既知 secure canvas 階層をキャンバスだけに適用（window/root 階層は不変） |
| `textfield_subview` | 全画面 secure field + firstResponder、**host UIView を secure field の subview に追加**し、その host.layer にキャンバス layer を移動 | secure field 自体の subview 構成 |
| `textfield_root_reparent` | 全画面 secure field + firstResponder、**`gRoot.layer` を secure field の canvas sublayer 配下へ移動**（field.layer は window.layer の上、window.layer は触らない） | 既知階層を root レベルで適用（window.layer を動かさない安全版） |
| `textfield_reparent` | 全画面 secure field + firstResponder、**`window.layer` を secure canvas 配下へ、`field.layer` を `window.layer.superlayer` へ**移動。window.layer に superlayer が無い場合は root 版へフォールバック | 既知の window レベル階層（fixes14 の再実装） |
| `textfield_pixel` | **1x1 pt** の secure field を (0,0) に置き + firstResponder、キャンバス layer をその canvas sublayer 配下へ（masksToBounds=NO で全面表示） | field サイズの差（全面 vs 1px） |
| `textfield_multi` | **複数配置**: 背面全画面 field + 前面全画面 field（firstResponder）+ 1x1 field の 3 個。キャンバスは前面全画面 field の canvas 配下 | 複数 field の効果 |
| `window_mask` | 全画面 secure field の layer を opaque 白 alpha=1 にして view 階層から切り離し **`window.layer.mask`** に設定（root/canvas は不変、mask で通常表示を維持） | `window.layer.mask` 既知構成 |
| `filters` | `CALayer.filters = @[@"secure"]`（補助。CAFilter クラス有無を診断に記録） | 参考（実証なし） |
| `window` | UIWindow の secure 系 BOOL setter（`_setSecure:` 等）を respondsToSelector ガード付きで適用（補助） | 参考（実証なし） |
| `layersecure` | CALayer の secure 系 BOOL setter（補助） | 参考（実証なし） |
| `all` | `window` setter + `textfield_reparent` + `filters` の全部 | 複合（最後に試す） |

### 1.3 安全装置・復元保証
- すべての適用は **undo してから新構成を適用するトランザクション**。設定変更・方式切替・通常へ戻す・適用失敗時に必ず
  `sc_capture_protection_undo()` が走る。
- 例外・失敗時は通常描画へフォールバック（`none (fallback: normal rendering)`）。UI 呼び出しはすべて `@try` +
  `respondsToSelector:` ガード（`keyWindow` / `makeKeyWindow` / `resignKeyWindow` / `_setSecure` 等）。
- 解除時の復元:
  - kind1（window.layer→canvas）: `window.layer` を superlayer から外し元の `window.layer.superlayer` へ戻す。
  - kind2（root.layer→canvas）: `root.layer` を外し元の `window.layer` へ戻す。
  - kind3–6（キャンバス→secure canvas/field layer/host subview/1x1 canvas）: `gLayer` を外し `gRoot.layer` へ戻し
    frame を元の `gBounds` に戻す。
  - kind7（window.layer.mask）: `window.layer.mask` を元の mask（通常 nil）へ戻す。
  - 全 secure field: `resignFirstResponder` → field.layer を superlayer から除去 → `removeFromSuperview`。
  - `gLayer.filters = nil`、`UIWindow`/`CALayer` setter を 0 に戻す、`textfield_key` は前の keyWindow を復元（無ければ
    `resignKeyWindow`）。
  - 復元後に `sc_capture_verify_restore()` が hierarchy（window/root/canvas の superlayer）、mask、filters、残存 field 数、
    keyWindow 状態を検証し、`capture step: restore: ok=1 ...` をログと `overlay.status().captureRestore` に出力する。
- すべての secure field は full-screen でも `clipsToBounds=YES`, `alpha=1.0`, `hidden=NO`, `backgroundColor=clearColor` で、
  `alpha=0.01` のような物理表示を消す値は使わない（fixes14 の反省）。

### 1.4 診断（`overlay.status()` / `espStatus().capture`）
`overlay.status()` に追加/拡充したキー:
- 方式・構成: `captureProtection`, `captureMethod`, `captureMethodHint`, `captureProtectionMethod`, `captureConfigured`,
  `captureProtected`, `captureVerified`（常に `NO`）, `captureSupported`, `captureDisabled`, `captureNote`,
  `captureCandidates`, `captureProbeDone`（候補 probe。UITextField クラスも対象に追加）
- field: `captureFirstResponder`, `captureWindowKey`, `captureFieldAlpha`, `captureFieldHidden`, `captureFieldFrame`,
  `captureFieldCount`, `captureFieldTextLen`, `captureFieldInputViewEmpty`, `captureFieldMode`, `captureFieldInfo`
- 階層・mask: `captureHierarchy`, `captureLayerReparentKind`, `captureWindowLayerReparented`, `captureRootLayerReparented`,
  `captureCanvasReparented`, `captureReparented`, `captureMask`, `captureMaskApplied`
- 補助・復元: `captureFilters`, `captureWindowSetter`, `captureLayerSetter`, `captureRestore`, `captureTextField`

KnivesESP `espStatus().capture` は上記を `method`, `methodHint`, `configMethod`, `fieldFrame`, `fieldHidden`, `fieldCount`,
`fieldTextLen`, `inputViewEmpty`, `windowKey`, `configured`, `verified`, `canvasReparented`, `layerReparentKind`, `mask`,
`maskApplied`, `windowSetter`, `layerSetter`, `filters`, `restore`, `note` 等として返す（既存キーは維持）。

主なログ:
- `[scriptcanvas] capture protection candidates: ...`（初回 probe、UITextField 含む）
- `[scriptcanvas] capture step: secureUITextField(mode=... count=... frame=... alpha=1.00 hidden=0 secure=1 textLen=1 inputView=empty firstResponder=... keyWindow=... fieldLayer=0x... sublayers=N[...])`
- `[scriptcanvas] capture step: <hierarchy>`（`kind=window.layer->fieldCanvas` / `root.layer->fieldCanvas` /
  `canvas.layer->fieldCanvas` / `canvas.layer->fieldLayer` / `canvas.layer->fieldSubview` / `smallFieldCanvas` /
  `window.layer.mask` 等）
- `[scriptcanvas] capture protection applied: active=1 method=... hint=... verified=... firstResponder=... keyWindow=... fieldCount=... fieldAlpha=1.00 hierarchy=... mask=... candidates=...`
- `[scriptcanvas] capture protection requested with method=auto -> normal rendering fallback (...)`
- `[scriptcanvas] capture step: restore: ok=1 windowLayerSuper=0x...(orig=0x...) rootLayerSuper=0x...(windowLayer=0x...) canvasLayerSuper=0x...(rootLayer=0x...) windowMask=0x0 rootMask=0x0 filters=0x0 fieldsLeft=0 keyWindow=0`
- `[scriptcanvas] capture protection undo: composition removed, normal rendering restored`
- `[scriptcanvas] capture protection off: normal rendering`

---

## 2. Task B: 検知欠落（candidate collapse）からの自動回復

### 2.1 現象と対策
実機で `avatars 18 / bots 17 / drawn 10` → 数秒後に `avatars 1 / unresolved 1 / drawn 0` へ落ち、箱・頭・スネア線が
全部消える（stats/progress は残る）。self/py/cam は生きているのに候補列挙がほぼ空になる現象に対し、防御的回復を追加。

- **collapse 判定**（`updateEntities` 内、`maybeRecoverCandidateCollapse`）:
  - 直近の健全な解決数 `lastHealthyAvatars >= 4` を 20 秒以内（`CANDIDATE_RECOVERY_WINDOW_MS=20000`）に記録しており、
    現在の `stats.avatars <= 2`（または `avatars === 0` かつ `pending+unresolved > 0` のみ）になった。
  - かつ self/py/cam が living（`py.ok && cam.valid && selfState.obj` + self world/native/model のいずれかあり）。
- **回復処理**（`forceCandidateRescan`）:
  - `candidateGatherList` / `candidateGatherAt`、`candidateCache`、`dictScanCache`、`keyNameCache` をクリア。
  - `py.ok=false; py.slots=null; py.lastTry=0; py.lastCollect=0`、`spaceState` の slots/dict pointers を 0 に、
    `selfState.slots=null; lastScan=0` にして genv/space/self を再収集。
  - その場で `resolvePython(now)` → `readGenvPointers(now)` → `updateSpace(now)` → キャッシュを空にして
    `gatherCandidates()` を再実行。候補が戻れば**同じ tick 内で** 2 回目のエンティティ走査を行い、描画を継続する。
  - 戻らなければ `nextRecoveryAt` を設定してバックオフ再試行。
- **クールダウン / バックオフ**:
  - 最低クールダウン `CANDIDATE_RECOVERY_COOLDOWN_MS = 1600 ms`（1.6 秒に 1 回まで）。
  - 失敗時は `400 ms * 2^(failedAttempts-1)`（上限 4000 ms）とクールダウンの大きい方だけ待って再試行
    （結果として 1 回目 1600、2 回目 1600、3 回目 1600、4 回目 3200 ms のように伸びる）。
  - 健全な avatars（>2）に戻ると失敗回数・pending・nextRecoveryAt をリセット。20 秒 window を過ぎた場合は
    自動再試行を止める（本当に敵が居ない状況での無駄な再解決を防止）。
  - 毎 tick 大量再解決しないよう、`candidateGather` は空結果も 150 ms キャッシュし、再試行は cooldown/backoff で制御。
- **ログ**:
  - `[KnivesESP] candidate collapse: avatars X -> Y, forcing space/dict rescan (pending=..., unresolved=..., kind=..., attempt=...)`
  - `[KnivesESP] candidate recovery: gather returned N candidates immediately (attempt K)`
  - `[KnivesESP] candidate recovery: no candidates after rescan; retry in Dms (attempt K, backoff=Bms)`
  - 5 秒定期ログに `avRecover=N prevAv=M avDict=N entDict=N`（＋直近理由 `avRecoverWhy=[...]`）を追加。

### 2.2 キャッシュ stale 条件の見直し
- `dictEntries`: 従来は `version/keys/values/used` が同じなら無期限キャッシュ。**TTL 2 秒**（`DICT_CACHE_TTL_MS=2000`）を
  追加し、同一ヘッダでも 2 秒ごとに再スキャンする。`used > nentries`、`used>0` で `keys` 無し、`used>0` なのに entries 0 件
  などの異常ヘッダは `suspicious/corrupt` として **250 ms の短 TTL** にし、健全なキャッシュとして固定しない。
- 各再スキャンに `scanSeq` を振り、`candidateCache` のヒット条件に `scanSeq` を追加（TTL 再スキャン時に候補リストも
  再構築され、byVal で型名は再利用するので既存項目の追加読みは発生しない）。
- `keyNameCache` は 4096 件超で全クリア。
- `updateSpace`: slot value が NULL/0/読めない場合に**前回ポインタを維持せず 0 にして** slots を約 250 ms 後に再収集
  （`lastCollectAt = now - 750`）。これで属性が unset/移動した後に古い dict を指し続けない。
- `readGenvPointers`: combat_player/space の slot が NULL/読めない場合は self/space とキャッシュをリセットし
  `py.ok=false; py.lastTry=0` で再解決。genv 再収集で space/combat_player が取れない場合も PY 再解決へ。
- `gatherCandidates` は空結果も `candidateGatherList` に保存（前の非空リストを返し続けない）。

### 2.3 診断（`espStatus().detect` / `espStatus().py`）
- `espStatus().detect` 追加: `recoveryCount`（累計回復回数）, `recoveryAttempts`（現在の collapse 試行回数）,
  `recoveryFailedAttempts`, `recoveryPending`, `lastRecoveryReason`, `lastRecoveryResult`, `lastRecoveryAgeMs`,
  `nextRecoveryInMs`, `prevAvatars`（前 tick の avatars 数）, `lastAvatars`, `lastHealthyAvatars`, `lastHealthyAgeMs`,
  `recoveryCooldownMs`, `recoveryWindowMs`（既存の pending/unresolved/resolved/delayAvgMs/delayMaxMs/lastDelayMs は維持）。
- `espStatus().py` 追加: `lookupDict`, `robotsDict`, `lookupDictEntries`, `dictScanCacheSize`, `candidateCacheSize`,
  `candidateGatherListLength`, `spaceSlotAgeMs`, `dictCacheTtlMs`（既存の avatarsDictEntries/entitiesDictEntries/
  robotsDictEntries は維持）。
- `NEW_RECORD_BUDGET=2/tick`・250 ms static polling は維持（新規敵の検知遅延は従来どおり約 250〜400 ms）。

---

## 3. KnivesESP v1.1.14 / prefs / Sources 配信
- `source/tweaks/KnivesESP/package.json`: version **1.1.14**。既存 prefs キー（31 個）・既定値は維持し、
  `captureProtectionMethod` の options を上記 16 個に拡張。【キャプチャ】NOTE を新方式・3 点判定・復元の説明に更新、
  【概要】NOTE に検知自動回復（候補が急に減った場合の再スキャン）を追記。
- `source/tweaks/KnivesESP/tweak.js`: `normCaptureProtectionMethod` を追加（自動/別名/未知値の正規化）、
  上記 capture 診断フィールドの取込、detect recovery、dict TTL/scanSeq、updateSpace/readGenvPointers 修正。
- 再生成: `python tools/make_source.py source --inline jinsb/default_source.json` と
  `python tools/make_source.py source --only com.34306.knivesesp -o esp-repo`。古い `1.1.13` パッケージは削除。
  `esp-repo/repo.json` は version **1.1.14** / `packages/com.34306.knivesesp-1.1.14.json`。
- ネイティブ変更（`tweak_sources/ScriptCanvas/ScriptCanvas.m`）は IPA に含まれるため、captureProtection の新候補は
  **新 IPA のインストールが必要**。一方、KnivesESP JS（検知 recovery・prefs・診断）は Sources / `script_load` だけで更新可能。

---

## 4. Host tests
`node tools/test_knivesesp.js` → **299 PASS / 0 FAIL**。
追加検証:
- captureProtectionMethod 15 候補の設定バリデーション・別名正規化・未知値→自動・overlay への転送・通常復帰。
- `espStatus().capture` の全診断フィールド転送（method/fields/mask/restore/note/verified=false 等）。
- ScriptCanvas native 静的検証: auto フォールバック、全方式の正規化・構成要素（前面/背面/複数/root/window/sublayer/
  subview/pixel/mask）、`secureTextEntry=YES/alpha=1/hidden=NO/text あり/空 inputView/clear 色/userInteraction OFF`、
  firstResponder/window key の guard、undo の mask/filters/setter/hierarchy/field/keyWindow 復元、restore 検証ログ、
  status キー、UITextField probe、`_setSecure` 補助扱い。
- mem fixture 実動作: 7 体健全→stale dict/space キャッシュで 0 体に崩落→同一 tick 自動回復（7 体復帰、ログ・
  prevAvatars・recoveryCount・py entries）、rescan 0 件時の 1.6 秒クールダウン＋指数的バックオフ（1.6→1.6→1.6→3.2 秒）と
  待機中非再試行→新 dict 出現後の再試行成功、削除→新規追加（新規 CombatAvatar を即解決・描画、削除済みは 1.2 秒後に
  非描画、collapse recovery は不発）、辞書 in-place 改変（version 非更新）の 2 秒 TTL 再スキャンと candidateCache 再構築、
  NULL slot で stale dict pointer を保持しないこと。

---

## 5. CI / Release
- CI run: <https://github.com/shafuneko/jinsb/actions/runs/53074519918>（`success`、build 2m56s、`macos-26-intel` / Xcode SDK 26.5、
  ホストテスト **299 checks PASS**、commit `7774994`、push `esp`）。
- Release `mcp-overlay-latest` の `jinsb-mcp-overlay-unsigned.ipa` は **3,805,075 bytes**、SHA256
  **`db0dbb1329c3431c3f17831c48143cf4d85626c64acbbd8357c5cebe4dddc5ef`**
  （fat `arm64e + arm64e.x1`、lipo: `arm64e unknown(16777228,12)`、bundle id `com.shafuneko.jinsb.mcp`、`FAT CHECK OK` / `SYMBOL CHECK OK`）。
- `esp-repo/repo.json`（version 1.1.14 / `packages/com.34306.knivesesp-1.1.14.json`）は `esp` に push 済み。
  raw URL `https://raw.githubusercontent.com/shafuneko/jinsb/esp/esp-repo/repo.json` と
  `packages/com.34306.knivesesp-1.1.14.json` が **1.1.14** を返し、`captureProtectionMethod` options（16 個）と
  40 prefs 行（NOTE 9 + 設定 31）を配信することを確認済み。
- 生成 assembly `jinsb/Tweaks/ScriptCanvas/ScriptCanvas_ScriptCanvas.s` は CI artifact と一致させて同期済み
  （1,078,735 bytes、SHA256 `DC4B462F0A064EADA3DB61B417C8E1ABD29FEA8DFB1405551DE1AF23399E62DE`、
  `ScriptCanvas_ScriptCanvasHtml.s` / OverlayHUD / EspDemo は変更なしで一致）。

---

## 6. 夜の実機検証手順（Breaker / オーナー）

### 6.1 captureProtection（iPad 画面録画＋スクショ＋物理表示の 3 点判定）
前提: 新 IPA（Fixes16 ビルド、arm64e + arm64e.x1、署名ツールで署名）をインストール。Inject → Start KRW。
デモ表示（`デモ表示` ON または `espDemo(true)`）でも capture の検証は可能（ゲームを動かさず安全に試せる）。
1. **通常モードの基準確認**: `画面キャプチャ保護 = 通常（スクショ・録画に映る）` のまま、iPad 画面録画を開始し、
   物理画面で ESP が見えること、録画とスクショ（iPad のスクショ操作）に ESP が映ることを確認する。
2. `画面キャプチャ保護` を `保護（実験的・要実機確認）` に切り替える。`captureProtectionMethod` が `自動` の場合、
   ログに `capture protection requested with method=auto -> normal rendering fallback` が出て通常描画のまま
   （`overlay.status().captureConfigured=false`）であることを確認する。
3. 録画を回したまま、`captureProtectionMethod` を次の順で 1 方式ずつ切り替える（Tweaks UI か
   `espSetConfig({captureProtectionMethod:'textfield_sublayer'})`）。各方式で次を記録する:
   - **物理表示**: 枠・頭マーカー・スネア線・統計・進捗が通常どおり見えるか（位置ズレ・欠け・白画面・暗転がないか）。
   - **iPad 画面録画**: ESP が映らないか。
   - **スクショ**: ESP が映らないか（MCP 経由のスクショではなく iPad 本体のスクリーンショットで判定）。
   - **ログ**: `capture protection applied: active=1 ...` または `fallback-normal`、`capture step: secureUITextField(...)`、
     `capture step: <hierarchy>`。
   - **status**: `overlay.status()` の `captureMethod`, `captureMethodHint`, `captureFieldInfo`, `captureFieldFrame`,
     `captureFieldAlpha`, `captureFieldHidden`, `captureFieldCount`, `captureFieldTextLen`, `captureFieldInputViewEmpty`,
     `captureFirstResponder`, `captureWindowKey`, `captureHierarchy`, `captureLayerReparentKind`,
     `captureWindowLayerReparented`, `captureCanvasReparented`, `captureMask`, `captureMaskApplied`,
     `captureCandidates`。`espStatus().capture` でも同じ値が取れる。
   推奨順: `textfield` → `textfield_fr` → `textfield_key` → `textfield_behind` → `textfield_sublayer` →
   `textfield_subview` → `textfield_pixel` → `textfield_root_reparent` → `textfield_reparent` → `textfield_multi` →
   `window_mask` → `filters` → `window` → `layersecure` → `all`。
   - `textfield_key` はオーバーレイ window を一時的に key window にする候補。ゲームのキー入力・キーボードに影響が
     出る場合は即不採用（通常へ戻す）。`window_mask` / `all` は最後に単独で試す。
4. **判定**:
   - ◎採用候補: 「録画に映らない」＋「スクショに映らない」＋「物理表示は通常どおり」の 3 点すべて OK。
   - ✕不採用: 物理表示が消える/欠ける/白画面/位置が崩れる（録画に映らなくても即不採用。通常モードへ戻す）。
   - △効果なし: 物理表示 OK だが録画またはスクショに映る（不採用。映る/映らないの別を記録）。
   - 方式切替のたびにログへ `capture protection undo: composition removed, normal rendering restored` と
     `capture step: restore: ok=1 ...` が出て、`captureRestore` が `ok=1`（window/root/canvas の superlayer 復帰、
     mask/filters 0、fieldsLeft=0）であること。もし `ok=0` や描画異常があれば、その直前の方式名と status を記録。
5. **通常へ戻す**: `画面キャプチャ保護 = 通常（スクショ・録画に映る）` に戻す。ログ
   `capture protection off: normal rendering`、`captureProtected=false`、物理表示・録画・スクショがすべて元の
   通常描画に戻ること（タッチ貫通・回転・FPS も通常どおり）を確認する。respring/クラッシュが起きた場合は方式名を記録。
6. 有効な方式が見つかれば、その方式名と `overlay.status()` / `espStatus().capture` の値を共有する（次の改修で
   `auto` の既定を昇格する）。

### 6.2 検知欠落 recovery の確認
1. Start KRW → 射撃場など AI ターゲット表示中で ESP を動かす（`avatars` が 4 体以上になる時間を作る）。
2. 以前の欠落（`avatars 18 / bots 17 / drawn 10` → `avatars 1 / unresolved 1 / drawn 0`）が再発したら、ログで
   `[KnivesESP] candidate collapse: avatars X -> Y, forcing space/dict rescan (pending=..., unresolved=..., kind=..., attempt=...)`
   を確認する。
   - 続けて `[KnivesESP] candidate recovery: gather returned N candidates immediately (attempt K)` が出て、
     同じ tick 以降で箱・頭・スネア線が戻る（`espStatus().stats.avatars` が元に戻る）。
   - 戻らない場合は `[KnivesESP] candidate recovery: no candidates after rescan; retry in 1600ms (attempt K, backoff=400ms)`
     のように再試行ログが出る（1.6 秒→必要に応じて 3.2 秒へバックオフ、20 秒 window）。
3. `espStatus()` で確認する:
   - `detect.prevAvatars`（崩落直前の avatars）, `detect.lastAvatars`, `detect.lastHealthyAvatars`,
     `detect.recoveryCount`, `detect.recoveryAttempts`, `detect.recoveryFailedAttempts`, `detect.recoveryPending`,
     `detect.lastRecoveryReason`, `detect.lastRecoveryResult`, `detect.nextRecoveryInMs`, `detect.lastRecoveryAgeMs`。
   - `py.ok`, `py.space`, `py.avatarsDict` / `entitiesDict` / `lookupDict` / `robotsDict` と各 `*Entries` 数、
     `py.dictScanCacheSize`, `py.candidateCacheSize`, `py.dictCacheTtlMs`。
   - `stats.avatars/drawn/pending/unresolved`、`errors.py`, `entities` の `lastSeenAgeMs`。
4. 5 秒定期ログに `avRecover=N prevAv=M avDict=N entDict=N`（＋理由 `avRecoverWhy=[...]`）が出るので、崩落前後の
   値と突き合わせる。
5. 正常な「削除→新規追加」: 敵が入れ替わっても新規ターゲットが約 250〜400 ms で解決・描画され、collapse recovery
   ログが不必要に出ないこと（`detect.recoveryCount` が増えない）を確認する。
6. 回復しない/連続で崩落する場合は、上記ログと status（`detect`, `py`, `stats`, `errors`）を時系列で共有する。
