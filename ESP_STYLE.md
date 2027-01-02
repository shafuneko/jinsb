# ESP_STYLE — KnivesESP ビジュアルデザイン刷新（v1.1.24 → v1.1.26、統合リリース v1.1.28）

対象: KnivesESP `source/tweaks/KnivesESP/tweak.js` / `package.json`（JS + prefs のみ。native レンダラ・AutoAim 制御・可視チェック・scheduler の挙動は変更なし）。
関連: [ESP.md](ESP.md) / [AUTOAIM.md](AUTOAIM.md) / [ESP_FIXES20.md](ESP_FIXES20.md) / モックアップ [docs/esp_style_mockup.html](docs/esp_style_mockup.html)

> このドキュメントは「現状監査 → デザイン原則 → before/after 仕様（座標式・色・サイズ）→ 下側ラベル仕様 → prefs 組合せ表 → パフォーマンス → 実機確認手順」をまとめた設計成果物です。実機スクリーンショットは Breaker が撮影します（本作業では実機 MCP を操作していません）。

---

## 1. 現状監査（v1.1.24 の描画）

`drawEntitiesOps` / `addChromeOps` / `autoAimPushCircle`（v1.1.24, bd817d2）を全要素監査した結果:

| 要素 | v1.1.24 の実装 | 問題点 | 影響 |
|---|---|---|---|
| 名前 | 箱の**上** `y = b.t - 15`、size 10 / weight 600、`String(name).slice(0, 16)`、`maxw = max(70, w*3)`、影のみ | 頭マーカー・スナップライン終点と同じ領域に重なる。16 文字でハードカット（省略記号なし）。`maxw` が箱幅と無関係で、長い名前が横に広がり隣の対象と衝突。 | ラベルの可読性低下・頭マーカーとの干渉・長名の意味消失 |
| 距離 | 箱の**上** `y = b.t - 4`（名前なしなら `b.t - 5`）、size 9 / mono、`NNm` | 名前と頭マーカーの間に押し込まれる。背景チップなし。 | 同上 |
| 背景コントラスト | 文字は黒ストローク影（α0.55, 幅 `max(2, size*0.22)`）のみ | 明るい空・白壁・雪原では白文字が埋もれる。 | 屋外の昼ステージで判読不能になりやすい |
| HP バー | `b.b + 3`、トラック 3pt（黒 α0.55）、塗り 2pt（同じ y 起点・全幅×hp） | 塗りがトラック上端に張り付き、下端に 1pt の黒帯が残る（不揃い）。下側にラベルが来る前提のレイアウト定義がない。 | 見た目の雑さ・下側ラベルとの重なりリスク |
| 下側スペース | 未使用 | 名前/距離を下側へ移すと HP バーと衝突する。 | オーナー要件「距離と名前も下側に」に未対応 |
| 描画順 | `candidates.sort(dist 昇順)` の順に push（近→遠） | ペインタ順が近→遠のため、**遠い対象が後から描かれ近い対象の上に重なる**。 | 混雑時に主対象（近距離）が隠れる |
| ボーン | 6 本の polyline（`[0,1,2]`, `[3,1,6]`, `[3,4,5]`, `[6,7,8]`, `[2,9,10,11]`, `[2,12,13,14]`）、α0.85、lw `clamp(lw*1.1, 0.7, 1.0)` | 枠より太く濃く、主従が逆転。6 ops/体。 | 視覚的負荷・ops 数 |
| 枠（corners） | lw `0.55 + 0.35*(1-df)`（0.55〜0.90）、`len = max(4, min(w*0.22, h*0.10))`、bot は lw×0.8・破線 `[3,3]` | 遠距離で細くなりすぎ（0.55pt）。コーナー長が細い箱で 4pt 固定になりがち。 | 遠距離の視認性低下 |
| スナップライン | `(LW/2, 0) → (cx, b.b)`（**足元**）、α0.30、lw `0.5*lwm` | 終点が足元（別ワーカー polyp が頭側へ修正中）。ラベルを下側に置くと終点とラベルが同じ領域に来る。 | 直感性の欠如・下側ラベルと干渉 |
| alpha / フェード | `alpha = 1 - 0.60*df`（最大距離で 0.40）、bot は ×0.72 | 遠距離で薄すぎ（bot は 0.29）。 | 遠距離の識別困難 |
| 頭マーカー | 赤 `#FF3B30` 円、半径 `clamp(min(h*0.072, w*0.42), 2.2, 14)`、lw `clamp(lw*1.1, 0.7, 1.0)` | 枠より太い。snapline 終点とクランプ式が共有されていない（polyp 修正で `snaplineEndPoint` と同一 clamp に統一）。 | 終点と頭マーカーのズレ |
| 統計 HUD | 1 行 size 9 / weight 600 / 影のみ、`x=8,y=12`（左上）、右上 `LW-8`、中央上 `LW/2,y=14` | 背景チップなし。明るい空では白文字が埋もれる。 | 可読性 |
| 進捗 HUD | 下端 `x=8, y=LH-8`, size 9 mono、影のみ、`maxw = LW-16` | 同上。 | 可読性 |
| AutoAim 円 | 単一円（α0.9, lw 1.25。ロック中は lw 1.6・ロック色のみ） | 非ロック/ロックの差が色と 0.35pt の太さだけ。色覚多様性で区別しにくい。 | 状態が直感的でない |
| デモ | 名前は `Ally/Enemy/Bot + 番号` のみ | 長い名前の省略・チップ・下端反転をデモで確認できない。 | 実機なしの見た目確認が弱い |

---

## 2. デザイン原則

プロの HUD / データビジュアライゼーションの視点で、次の 7 原則を置いた。

1. **情報階層（主従）**
   - 主: 枠（corners/box）・頭マーカー・ボーン → 対象の位置と大きさを一目で示す。
   - 従: HP バー・名前・距離 → 枠の下に 1 つのクラスタとしてまとめ、主役を邪魅しない。
   - 控えめ: スナップライン（α ≤ 0.28、上端中央→頭側）。
   - クローム: 統計（左上/中央上/右上）・進捗（下端）・AutoAim レティクル（中央）。
2. **予測可能性（一貫したリズム）** — 余白は 3 / 4 / 5pt の少数のトークンに集約。全要素で同じ角丸なしの矩形チップ、同じフォント階層（11 semibold / 10 semibold / 9 mono）。
3. **下側ラベルクラスタ** — オーナー要件「距離と名前も下側に」。`枠 → HPバー → 名前 → 距離` の順で、重なりゼロ・中央揃え・画面端クランプ・下端は枠上へ反転。
4. **可読性は背景に依存させない** — 名前/距離/統計/進捗に半透明の黒チップ（背景）＋影ストロークを併用。`labelBackdrop` でラベルチップのみ OFF 可（統計/進捗チップは常時）。
5. **色だけに依存しない** — bot は「ピンク＋破線 `[4,3]`＋半透明 α0.80＋細め lw×0.9」を枠・スナップラインで統一（ボーンは骨格の読みやすさを優先し実線）。AutoAim は非ロック「破線リング＋小ドット」/ロック中「実線＋太ドット」。長い名前は省略記号、距離は mono で数字幅を固定。
6. **距離プロファイル** — 近距離は明確（α1.00 / lw 1.05）、遠距離は控えめ（α0.55 / lw 0.70）だが v1.1.24 より下限を上げ、ラベルの α はさらに下限を設ける（`labelAlpha = 0.60 + 0.40*alpha`）ので遠距離でも読める。
7. **低負荷** — 新規 op はラベルチップ（1/対象）と HUD チップ（2）のみ。ボーンを 6→3 polyline に統合し、全要素 ON では 1 体あたり 13→11 ops（-15%）、24 体で 312→264 ops。scene JSON もボーン ON で減少。描画調整は JS 側のみで native 変更なし。

---

## 3. Before / After 仕様（座標式・色・サイズ）

### 3.1 距離プロファイル（全要素共通）

```
maxD   = cfg.maxDistance > 0 ? cfg.maxDistance : 300
df     = entity.dist > 0 ? clamp(dist / maxD, 0, 1) : 0.25
alpha  = 1 - 0.45 * df                 // 1.00（近）→ 0.55（maxDistance）
if (bot) alpha *= 0.80                 // bot は半透明
lw     = (0.70 + 0.35 * (1 - df)) * lineWidth   // 1.05 → 0.70 pt（lineWidth=1 時）
if (bot) lw *= 0.9
lwm    = clamp(lineWidth, 0.25, 5)
```

| 項目 | Before (v1.1.24) | After (v1.1.26 / 統合 v1.1.28) |
|---|---|---|
| alpha（通常） | `1 - 0.60*df` → 1.00..0.40 | `1 - 0.45*df` → 1.00..0.55 |
| alpha（bot） | ×0.72 → 最大 0.29 | ×0.80 → 最大 0.44 |
| 枠 lw（lineWidth=1） | `0.55 + 0.35*(1-df)` → 0.55..0.90 | `0.70 + 0.35*(1-df)` → 0.70..1.05 |
| bot 枠 lw | ×0.8 | ×0.9 |
| bot 破線 | `[3,3]`（枠のみ） | `[4,3]`（枠＋スナップライン。ボーンは実線） |

### 3.2 枠（corners / box）

| 項目 | Before | After |
|---|---|---|
| corners `len` | `max(4, min(w*0.22, h*0.10))` | `clamp(min(w*0.28, h*0.12), 4.5, 12)`（レンダラ側で `min(w,h)*0.5` に再クランプ） |
| 色 | base color × alpha | 同左（`enemyColor` / `teammateColor` / `botColor` / `palette` 尊重） |
| box スタイル | 同サイズの rect、lw 同式 | 同左（`boxStyle='box'` は corners と同じ lw/alpha/dash） |

### 3.3 ボーン（showBones=true）

- 3 本の polyline に統合（頂点順は連結性を保つため反転を含む）:
  - 背骨: `[0,1,2]`（頭→首→骨盤）… 6 値
  - 腕: `[5,4,3,1,6,7,8]`（左手→左肘→左肩→首→右肩→右肘→右手）… 14 値
  - 脚: `[11,10,9,2,12,13,14]`（左足→左膝→左股→骨盤→右股→右膝→右足）… 14 値
- 線分集合は v1.1.24 の 6 本と完全に同一（重複線分なし）。ops は 6→3。
- 色: `rgba(base, 0.82 * alpha)`（v1.1.24: 0.85）、lw: `clamp(lw*0.9, 0.55*lwm, 0.95*lwm)`（v1.1.24: `clamp(lw*1.1, 0.7*lwm, 1.0*lwm)`）。枠より細くし主従を明確化。
- bot のボーンは実線（骨格の判読性優先）。破線は枠とスナップラインに付与。

### 3.4 頭マーカー

- 半径式は不変（`clamp(min(h*0.072, w*0.42), 2.2, 14)`。`snaplineEndPoint` と共通の `headMarkerRadius(b)`）。
- 中心: `headPoint` が有効なら `clamp(x, b.l-hr, b.r+hr)` / `clamp(y, b.t-hr, b.t+0.5h)`。無効なら `(cx, clamp(b.t + hr*0.9, b.t-hr, b.t+0.5h))`。
- 色: `headColor`（既定 `#FF3B30`）、alpha × alpha、`headFill` で塗り（lw=0）。
- lw（輪郭）: `clamp(lw*1.15, 0.85*lwm, 1.25*lwm)`（v1.1.24: `clamp(lw*1.1, 0.7, 1.0)`）。枠よりわずかに太く、頭を主役に。

### 3.5 スナップライン

- 開始点: `(LW/2, 0)`（画面上端中央）— 不変。
- 終点: `snaplineEndPoint(it)` = `headPoint` を頭マーカーと同一 clamp で丸めた点。無い場合は `(cx, b.t)`（枠上端中央）。**足元 `(cx, b.b)` やラベルには決して付かない**。
- 色: `rgba(base, 0.28 * alpha)`（v1.1.24: 0.30、`alpha` の下限が上がったため実効 alpha は 0.154..0.28）。
- 太さ: `snaplineWidth` が cfg にあればその値（clamp 0.25..10）、無ければ既定 1.0。別ワーカー polyp の `snaplineWidth`（独立スライダー）と併用可能。bot は破線 `[4,3]`。
- ラベルの有無・配置（下/上反転/クランプ）でスナップラインの op は一切変化しない（host test で一致を検証）。

### 3.6 HP バー

```
hpDrawn = cfg.showHpBar && entity.hasHp
by      = b.b + 3                       // 枠下端から 3pt
track   = rect(b.l, by, w, 3)           rgba(0,0,0,0.55) fill
fill    = rect(b.l + 0.5, by + 0.5, max(0, (w - 1) * hp), 2)   rgba(hpColor, alpha) fill   // (w-1)*hp > 0.5 のとき
hpColor = hp > 0.5 ? #30D158 : (hp > 0.25 ? #FFD60A : #FF453A)
```

- Before は塗りが `x=b.l, y=by, w=w*hp, h=2` でトラック上端に張り付いていた。After は 0.5pt インセットし、3pt トラック中央に 2pt 塗りが収まる。
- バー領域は `b.b+3 .. b.b+6`。ラベルクラスタは必ずこの下（`b.b+9` 以降）か、反転時は枠の上。

### 3.7 名前・距離（下側ラベルクラスタ）

レイアウト定数（`tweak.js` の `ESP_*` 定数）:

| 定数 | 値 | 意味 |
|---|---|---|
| `ESP_LABEL_GAP` | 3 | 枠（HP なし）または HP バー下端からチップ上端までの隙間 |
| `ESP_HP_GAP` / `ESP_HP_H` | 3 / 3 | 枠下端→HP トラック上端、トラック高さ |
| `ESP_LABEL_PAD_X` / `ESP_LABEL_PAD_Y` | 4 / 2 | チップ内の左右・上下パディング |
| `ESP_NAME_SIZE` / `ESP_NAME_SLOT` / `ESP_NAME_BASE` | 11 / 13 / 10 | 名前フォント、行スロット高、スロット上端→ベースライン |
| `ESP_DIST_SIZE` / `ESP_DIST_SLOT` / `ESP_DIST_BASE` | 9 / 11 / 8.5 | 距離フォント、行スロット高、スロット上端→ベースライン |
| `ESP_LABEL_LINE_GAP` | 1 | 名前スロットと距離スロットの間 |
| `ESP_NAME_MAX_CELLS` | 16 | 名前の最大表示セル（ASCII=1、CJK/全角=2） |
| `ESP_SAFE_MARGIN` | 4 | 画面端の安全マージン |
| `ESP_ABOVE_GAP` | 3 | 反転時に枠上端（＋頭マーカー半径×2）から空ける隙間 |

座標式（`computeLabelLayout`、`LW×LH` は論理画面サイズ）:

```
nameStr = showNames ? truncateLabel(name, 16) : ''          // 空/空白のみは無し
distStr = (showDistance && distText && dist > 0) ? round(dist)+'m' : ''
hasName / hasDist / 両方無しなら null（チップも op も出さない）

estName = espTextWidth(nameStr, 11, mono=false, bold=true)
estDist = espTextWidth(distStr, 9, mono=true, bold=true)
textMaxW = ceil(max(estName, estDist)) + 1
chipW    = min(textMaxW + 2*4, LW - 2*4)
maxw     = max(4, chipW - 8)                               // テキスト op の maxw（はみ出し時は縮小、通常は収まる）
chipH    = 2*2 + (both ? 13+11+1 : name ? 13 : 11)         // both 29 / name 17 / dist 15

belowTop = b.b + (hpDrawn ? 3+3+3 : 3)                     // HP あり: b.b+9、HP なし: b.b+3
aboveTop = b.t - 3 - (showHeadMarker ? 2*hr : 0) - chipH   // 頭マーカー円の最上端（b.t-2hr）より 3pt 上

if (belowTop + chipH <= LH - 4)      placement='below';   chipY = belowTop
else if (aboveTop >= 4)              placement='above';   chipY = aboveTop     // 反転
else                                 placement='clamped'; chipY = clamp(belowTop, 4, max(4, LH-4-chipH))

lblCx = clamp(cx, 4 + chipW/2, LW - 4 - chipW/2)           // 画面幅が足りない場合は LW/2
chipX = lblCx - chipW/2;  nameX = distX = lblCx
nameY = chipY + 2 + 10                                     // = chipY + 12
distY = chipY + 2 + 13 + 1 + 8.5                           // = chipY + 24.5（両方）
      = chipY + 2 + 8.5                                     // = chipY + 10.5（距離のみ）
```

出力 op（entity ごと、この順で push）:

| op | 内容 |
|---|---|
| チップ（`labelBackdrop` ON 時） | `{t:'rect', x:chipX, y:chipY, w:chipW, h:chipH, fill:true, c:rgba('#000000', 0.42*(0.65+0.35*alpha))}`（alpha 0.65..1 → 実効 0.40..0.42） |
| 名前 | `{t:'text', x:lblCx, y:nameY, s:nameStr, size:11, c:rgba('#FFFFFF', labelAlpha), align:'center', weight:'600', shadow:true, maxw:maxw}` |
| 距離 | `{t:'text', x:lblCx, y:distY, s:distStr, size:9, c:rgba('#FFFFFF', labelAlpha*0.88), align:'center', weight:'600', mono:true, shadow:true, maxw:maxw}` |

- `labelAlpha = clamp(0.60 + 0.40*alpha, 0, 1)`（近 1.00、最大距離 0.82、bot 遠距離 0.776）。名前主・距離副はサイズ 11 vs 9、文字色 alpha 1.0 vs 0.88、mono で数字幅固定。
- `truncateLabel`: 改行/タブを空白化・前後空白除去 → 16 セル以下ならそのまま → 超える場合は 15 セルに収まるよう先頭から詰めて `…` を付与。例: `ABCDEFGHIJKLMNOPQ` → `ABCDEFGHIJKLMNO…`、`長い名前のプレイヤー_荒野行動_テスト` → `長い名前のプレ…`、`Enemy3_LongDisplayName` → `Enemy3_LongDisp…`。
- 幅推定 `espTextWidth` は DOM の `measureText` が使えないため、文字種別係数（mono 0.602em、空白 0.28、`ilI.,:;!'|` 0.28、`fjrt()-[]/` 0.38、数字 0.57、大文字 0.70（W/M 0.92）、`mw@%` 0.90、`…` 0.90、全角 1.0、その他 0.55）× size ×（太字 1.04）。同じ値を `maxw` に渡すので、推定が甘くてもチップ外へはみ出さずチップ内で圧縮されるだけ。
- 反転（`above`）は「枠の上端 − 3 − 2×頭マーカー半径 − チップ高さ」から上に配置。頭マーカー円の最上端は最大でも `b.t − 2hr` なので、円とチップの間は必ず 3pt 以上空く。画面下に枠がある場合のみ発動し、通常は下側。
- クランプ（`clamped`）は下にも上にも入らない極端な場合のみ（例: 画面高さ 402 で枠が y=5..390）。この場合もチップは画面内 `4..LH-4` に収め、左右クランプも併用。

### 3.8 統計 HUD（showStats / showBreakdown / statsPosition）

- 文字列・項目は v1.1.24 のまま: `N players  FPS` ＋ `showBreakdown` 時 ` | team T | enemy E | bot B`。
- サイズ 9→**10**、weight 600、shadow true、色 `rgba(255,255,255,0.95)`。
- アンカーは従来互換: 左上 `x=8, y=12`、右上 `x=LW-8, y=12`、中央上 `x=LW/2, y=14`。align は left/right/center。
- 背景チップ: `rect(x = アンカー±パディング, y = baseline − 8 − 2, w = min(estTextWidth+11, LW−6), h = 16, fill, rgba(0,0,0,0.38))`。
  - 左上: chipX=3, chipY=2。右上: chipX+chipW=LW−3, chipY=2。中央上: chipX=LW/2−chipW/2, chipY=4。
  - `maxw = chipW − 10`（幅が足りない端末でもチップ内に収まる）。
- `showStats=false` のときはテキストもチップも出さない。`showBreakdown=false` でチップ幅も短くなる。

### 3.9 進捗 HUD（showProgress）

- `x=8, y=LH-8`, size 9, weight 500, mono true, color `rgba(255,255,255,0.84)`（v1.1.24: 0.86 とほぼ同等）。
- チップ: `rect(x=3, y=LH−19, w=min(ceil(estTextWidth)+11, LW−4), h=16, fill, rgba(0,0,0,0.34))`、`maxw = chipW − 10`。
- 文字列の内容・項目は不変（engine/cam/pos/avatars/unresolved/loop Hz など）。

### 3.10 AutoAim レティクル（描画のみ。制御は不変）

| 状態 | リング | 中心ドット |
|---|---|---|
| 非ロック（`autoAimColor` 既定 `#00E5FF`, 呼び出し lw 1.25） | `circle(cx,cy,r=autoAimRadius)`, `rgba(color, 0.58)`, lw 1.25, **破線 `[6,4]`** | `circle(cx,cy,r=1.6)`, `rgba(color, 0.72)`, `fill:true` |
| ロック中（`autoAimLockColor` 既定 `#FFD60A`, 呼び出し lw 1.6） | 同半径, `rgba(lockColor, 0.92)`, lw 1.6, **実線（dash なし）** | `circle(cx,cy,r=2.6)`, `rgba(lockColor, 0.95)`, `fill:true` |

- 中心・半径・色 pref は従来どおり（`autoAimRadius`, `autoAimColor`, `autoAimLockColor`, `autoAimShowCircle`）。
- v1.1.27 UX（kokanee）統合分: AutoAim ON のロック中は狙点（リード補正済み aim point）にロック色のリング（r=9, lw1.5）＋中心ドット（r=1.6, fill, α0.95）を追加し、統計行に `| AIM ロック中 / 待機 / 休止(...)` を表示する（`autoAimLockMarkerOps` / `autoAimStatusLabel`）。本ビジュアル刷新のレティクル（中央円＋ドット）と併存し、制御ロジックは不変。
- 8pt/1.5° 制御、指 id6、連続ドラッグ、pause、リード、可視チェック等のロジックは一切変更していない（既存 host tests 全通過）。

### 3.11 描画順（painter's order）

- `buildOps` の候補は距離昇順（近い順）のまま。`drawEntitiesOps` は配列を**末尾から**走査し、遠い対象→近い対象の順に ops を push する。
- 1 体の中では `スナップライン → 枠 → ボーン → 頭マーカー → HPバー → ラベルチップ → 名前 → 距離` の順。
- 結果: 混雑時に近い対象が上に描かれ、近い対象のラベルも上に残る。遠い対象のラベルが近い対象の枠を隠さない。

### 3.12 デモ表示

- `Enemy3` のデモ名を `Enemy3_LongDisplayName` に変更（実描画は `Enemy3_LongDisp…`）。名前・距離を ON にすると「チップ、省略記号、下側配置、HP バーの下、下端反転（デモの下端付近の個体）」をゲームなしで確認できる。
- 入力・読み取り経路・統計カウントは不変（ダミー 8 体: team 2 / enemy 5 / bot 1）。

---

## 4. 下側ラベルレイアウト詳細（図と端ケース）

```
        ┌───────────┐   ← 枠上端 b.t
        │   (頭)    │   ← 頭マーカー（半径 hr）
        │   骨格    │
        └───────────┘   ← 枠下端 b.b
        ██████████████   ← HP トラック: y=b.b+3, h=3（塗りは +0.5, h=2）
         ↕ 3pt
     ┌─────────────────┐ ← チップ上端 = b.b+9（HP なしなら b.b+3）
     │     Player      │ ← 名前: 11pt semibold, baseline = chipY+12
     │       42m       │ ← 距離: 9pt mono, baseline = chipY+24.5
     └─────────────────┘ ← チップ下端 = b.b+38（bothの場合）
```

| ケース | 条件 | 配置 |
|---|---|---|
| 通常（下側） | `b.b + 9 + chipH <= LH - 4`（HP なし: `b.b + 3 + chipH <= LH - 4`） | 枠（＋HP）の下。チップ上端は HP 下端 +3pt。左右は枠中心を維持しつつ `4..LW-4` にクランプ |
| 反転（上側） | 下側に入らず、`b.t - 3 - (showHeadMarker ? 2hr : 0) - chipH >= 4` | 枠の上。頭マーカー円と 3pt 以上の間隔。名前→距離の順は同じ |
| クランプ | 下にも上にも入らない | `chipY = clamp(belowTop, 4, LH-4-chipH)`。チップは画面内に必ず収まる |
| 画面左端 | 枠中心が `4 + chipW/2` 未満 | `lblCx = 4 + chipW/2`（テキストもチップも同じ中心へ） |
| 画面右端 | 枠中心が `LW - 4 - chipW/2` 超 | `lblCx = LW - 4 - chipW/2` |
| 極端に狭い画面 | `chipW` が `LW-8` を超える | `chipW = LW-8`, `maxw = LW-16`, `lblCx = LW/2` |
| 長い名前 | 16 セル超 | 15 セル相当＋`…`。チップ幅は最大 16 セル相当（全角 8 文字 or 大文字 W 16 文字 ≒ 178pt）に収まる |
| 空白だけの名前 | トリム後空 | 名前ラベルなし（距離のみなら距離だけ、両方無ければ何も出さない） |
| `hasHp=false` / `showHpBar=false` | HP バー非描画 | HP の 6pt 分を詰めてチップ上端 = `b.b+3` |
| `showHeadMarker=false` で反転 | 頭マーカーなし | 反転時のクリアランスは 3pt のみ（`2hr` を足さない） |

スナップラインとの関係: スナップライン終点は `headPoint`（頭マーカー中心）または枠上端中央 `(cx, b.t)` で、ラベル配置の計算結果を一切参照しない。ラベルの有無・配置を変えても line op は同じ（host test `labels never affect the snapline`）。

---

## 5. prefs と組合せ表

### 5.1 既存 prefs の互換性

- 既存 56 キーの意味・既定値・範囲・選択肢は不変（`enemyColor #FFFFFF` / `teammateColor #30D158` / `botColor #FF2D95` / `palette` / `headColor #FF3B30` / `headFill false` / `showHeadMarker true` / `lineWidth 1` / `boxStyle コーナー枠` / `showNames false` / `showDistance false` / `distanceTopN 5` / `showHpBar true` / `statsPosition 左上` など）。
- **このビジュアル刷新で新規追加した pref は 1 つだけ**: `labelBackdrop`（switch、既定 **ON**、タイトル「名前・距離の背景チップ」、`基本表示` 欄の `distanceTopN` の直後）。名前/距離の背景チップのみを切り替える。OFF でもラベルは下側配置・同じベースライン・影ストローク付きで描画される。
- 最終パッケージ（v1.1.28）の設定キーは **59**（v1.1.24 の 56 + v1.1.25 `snaplineWidth` + v1.1.26 `labelBackdrop` + v1.1.27 UX の `autoAimPreset`。v1.1.28 協調スケジューラは prefs キー・描画仕様を変更しない）。`autoAimPreset` は `オートエイム — 基本` 欄の `autoAim` 直後（カスタム/控えめ/標準/強め、8pt/1.5°上限維持）。
- `snaplineWidth`（独立スライダー、`lineWidth` とは独立、既定 1.0、`基本表示` 欄の `lineWidth` の直後）は v1.1.25 で追加され本ブランチにもマージ済み。`drawEntitiesOps` は `cfg.snaplineWidth` を clamp(0.25..10) してスナップラインの lw にのみ使用する。

### 5.2 `showNames × showDistance × showHpBar × showHeadMarker × labelBackdrop` の組合せ

`name`/`distance` がある場合のチップ高さ・チップ上端・名前/距離ベースライン（`b.b` 基準、通常配置 `below`）:

| showNames | showDistance | showHpBar (hasHp) | labelBackdrop | chipH | chipY | nameY | distY | 出力 op（ラベル関連） |
|---|---|---|---|---|---|---|---|---|
| OFF | OFF | any | any | — | — | — | — | なし |
| ON | OFF | ON (true) | ON / OFF | 17 | b.b+9 | b.b+21 | — | chip? + name(11) |
| ON | OFF | OFF / (false) | ON / OFF | 17 | b.b+3 | b.b+15 | — | chip? + name(11) |
| OFF | ON | ON (true) | ON / OFF | 15 | b.b+9 | — | b.b+19.5 | chip? + dist(9 mono) |
| OFF | ON | OFF / (false) | ON / OFF | 15 | b.b+3 | — | b.b+13.5 | chip? + dist(9 mono) |
| ON | ON | ON (true) | ON / OFF | 29 | b.b+9 | b.b+21 | b.b+33.5 | chip? + name(11) + dist(9 mono) |
| ON | ON | OFF / (false) | ON / OFF | 29 | b.b+3 | b.b+15 | b.b+27.5 | chip? + name(11) + dist(9 mono) |

- `showHeadMarker` は通常配置のラベル座標に影響しない（反転時のクリアランス `2hr` のみに影響）。
- `distanceTopN` は従来どおり「近い順 N 体」に `distText` を付ける（`buildOps` の候補は距離昇順）。`showNames=false`, `showDistance=true` ではチップ高さ 15pt。
- 32 通りの組合せすべてを host test で実シーン生成して検証（op 数、チップ高さ、画面内、HP バーとの非重複）。

---

## 6. パフォーマンス影響

計測スクリプト: `node tools/measure_esp_style.js <before-tweak.js> source/tweaks/KnivesESP/tweak.js`（host 上で demo シーンを 300 tick 構築＋`JSON.stringify` した平均。device の draw ms ではない）。

| シーン（demo 8 体） | Before ops / bytes | After ops / bytes | 差分 |
|---|---|---|---|
| 既定（ボーン OFF・名前/距離 OFF） | 42 / 4,347 B | 44 / 4,507 B | ops +2（HUD チップ 2）、bytes +160 B |
| ボーン ON | 90 / 10,132 B | 68 / 8,401 B | **ops −22（−24%）**、bytes −1,731 B（−17%）、poly 48→24 |
| 全要素 ON（ボーン＋名前＋距離＋AutoAim） | 104 / 12,138 B | 91 / 11,186 B | **ops −13（−13%）**、bytes −952 B（−8%） |
| 24 体 全要素 ON（合成クラウド） | 312 ops（旧 13 ops/体） | 264 ops / 29,284 B（11 ops/体） | **ops −48（−15%）**、64 KiB 上限に対し 45% |

- 1 tick あたり host の JS 構築＋JSON 化: 既定 0.15–0.17 ms → 0.19–0.24 ms、ボーン ON 0.26–0.28 → 0.27–0.35 ms、全要素 ON 0.32–0.35 → 0.39–0.58 ms（同一環境の反復計測、JIT/GC 揺れ込み）。増分は HUD チップの文字幅推定とラベルレイアウト計算（8 体で ~0.05–0.15 ms/tick）で、60 fps のフレーム予算 16.7 ms の 1% 未満。device では `espStatus().draw` / `render.jsBuildMs` / `overlay.status().draw` で確認可能。
- 64 KiB の scene 上限: 24 体全要素 ON でも 29 KiB。ラベルチップ追加よりボーン polyline 統合の削減が上回るため、全要素 ON では bytes も減少。
- native レンダラ（ScriptCanvas.m）・WebView の HTML/JS（ScriptCanvasHtml.m）は未変更。新しい op 種別も追加していない（既存の `rect fill` / `text` / `line` / `corners` / `poly` / `circle` のみ）。したがって描画側の命令解釈コストは増えていない。

---

## 7. Host tests（追加・更新）

実行: `node tools/test_knivesesp.js`（`test_knivesesp_mem.js` / `test_knivesesp_scheduler.js` 含む全 host テスト）。v1.1.25（snapline）・v1.1.27 UX・v1.1.28 協調スケジューラをマージした最終ブランチで **915 PASS / 0 FAIL**（local および CI run 53266350697、詳細は [ESP_FIXES20.md](ESP_FIXES20.md) §6）。デモ位置に依存する新テストは時刻を固定（`SwFixedDate`）して決定論的にしている。

追加した主な検証:

1. **レイアウト純関数** `espLabelLayout`（`globalThis` 公開）:
   - 通常配置の座標一致（`chipY=b.b+9`, `chipH=29`, `nameY=chipY+12`, `distY=chipY+24.5`, `maxw=chipW-8`）
   - 名前のみ（17pt）/距離のみ（15pt）/HP OFF・hasHp=false（`b.b+3`）/両方 OFF（null）の組合せ
   - 長い名前: ASCII 16/17、CJK 8/9 文字、混在長名、空白のみ、制御文字
   - 左右クランプ（左端・右端・極端に狭い 60pt 画面・portrait 402pt）
   - 下端反転（`above`、頭マーカー半径 2hr+3 のクリアランス、頭マーカー OFF 時は 3pt）、上下とも入らない場合の `clamped`
2. **実シーン統合（demo）**:
   - 名前+距離+HP+チップ: チップ 29pt×5・17pt×3、名前 11pt×8、距離 9pt mono×5、長名 `Enemy3_LongDisp…`、各チップが枠+HP の下（`>= b.b+9`）で HP バーと非重複、ベースライン差 12 / 12.5、画面内
   - `labelBackdrop=false`: チップだけ消え、ラベルのベースライン（`b.b+9+12`）と HUD チップは維持
   - 距離のみシーン: チップ 15pt×8・距離テキスト×8・名前 0
   - **32 通り組合せマトリクス**: op 数・チップ高さ・画面内・HP バー非重複
3. **スナップライン**:
   - `snaplineEndPoint`: 有効 headPoint → 頭マーカーと同一 clamp、無効/NaN → `(cx, b.t)`、足元 `b.b` には決してならない（polyp 仕様と同一の期待値）
   - ラベル ON/OFF で line op が完全一致、開始点 `(LW/2, 0)`、終点 = 頭マーカー中心、ラベルチップと非干渉
   - 反転時も終点は頭側のまま
4. **描画順・ops/bytes 予算**:
   - `espDrawItems([near, far])`: 遠→近で push、近い方が後（上）、全要素 ON 1 体 11 ops（旧 13）
   - 24 体クラウド: 262 entity ops（23×11 + HP なし 1 体×9）、scene JSON < 64 KiB、長名 3 体が `…` 省略、チップ画面内
5. **AutoAim レティクル**: 非ロック = 破線 `[6,4]`・α0.58・lw1.25・`autoAimColor`・中心ドット r1.6 α0.72、中心 = 論理画面中心、半径 = pref。ロック中の実線・太ドット・ロック色は mem fixture のロック状態で検証。
6. **HUD**: 統計チップ（左上 x3,y2 / 右上 chip 右端 LW-3 / 中央上 x中央,y4）、サイズ 10、`showBreakdown=false` でチップ短縮、`showStats=false` でテキスト・チップとも消える。進捗チップ x3・h16・`rgba(0,0,0,0.34)`。
7. **色/線/破線/palette**: 既存の色・palette テストを新プロファイル（bot 破線 `[4,3]`・α≤0.80）へ更新し、`lineWidth`/`snaplineWidth`/`headColor`/`headFill`/`showHeadMarker` の挙動を維持。
8. **package/esp-repo/default_source**: v1.1.28、59 キー（56 + snaplineWidth + labelBackdrop + autoAimPreset）、12 セクション順序、NOTE 文言、生成物一致。AutoAim プリセット / ロック対象リング / AIM 状態ラベル（v1.1.27 UX）、PrefsUI セクション化・titleForHeaderInSection 回帰ガード、協調スケジューラ（v1.1.28）のテストも統合。

---

## 8. モックアップと実機確認

- インタラクティブ HTML: [docs/esp_style_mockup.html](docs/esp_style_mockup.html)（Before/After 切替、背景 3 種、各 prefs の ON/OFF）。スクリーンショット:
  - After（混在背景）: [docs/esp_style_after.png](docs/esp_style_after.png)
  - Before（v1.1.24 再現）: [docs/esp_style_before.png](docs/esp_style_before.png)
  - After（高輝度・雪原背景）: [docs/esp_style_after_bright.png](docs/esp_style_after_bright.png)
  - After（暗所・夜景背景）: [docs/esp_style_after_dark.png](docs/esp_style_after_dark.png)
- モックアップは実機スクリーンショットではなく、`ESP_STYLE.md` の座標式・色・サイズ・描画順を同一ロジックで Canvas に描いた設計モック。実機での最終確認は Breaker / オーナーが行う。

### 実機確認手順（Breaker 用チェックリスト）

前提: `esp-repo/repo.json` 経由または `script_load` で KnivesESP 1.1.27/1.1.28 を導入（native 変更なしのため既存 IPA で可）。実機 MCP は本作業では触っていない。

1. **デモ表示**（開発・デバッグ欄の `demo` ON、または `espDemo(true)`）— KRW 不要。
   - [ ] 既定（名前/距離 OFF）: チップは統計・進捗のみ。枠・頭マーカー・HP バー・スナップラインが従来よりわずかに明瞭、ボットは破線 `[4,3]`＋半透明。
   - [ ] 名前 ON・距離 ON: 全ラベルが**枠の下**（枠 → HP バー → 名前 → 距離）。重なりゼロ、中央揃え。
   - [ ] `Enemy3_LongDisp…` と表示され、チップ幅に収まる。はみ出し・折り返しなし。
   - [ ] デモの下端付近の個体: ラベルが枠の上へ反転し、頭マーカー円と重ならない。
   - [ ] 画面右端付近の個体: ラベルが画面外へ出ず、右端 4pt 内に収まる。
   - [ ] `名前・距離の背景チップ` OFF: チップだけ消え、ラベル位置・可読性（影ストローク）維持。
   - [ ] 名前だけ / 距離だけ / HP バー OFF / 頭マーカー OFF の各組合せで順序・間隔が崩れない。
   - [ ] `showBones` ON: 棒人間が 3 本の polyline で従来と同じ形、枠より細い線。ボットの骨は実線。
   - [ ] スナップライン: 上端中央から**頭マーカー中心**へ。名前/距離の有無・反転で終点が変わらない。
   - [ ] 統計 HUD（左上/中央上/右上）と進捗 HUD に黒チップ。明るい空・白壁の前でも読める。
   - [ ] AutoAim ON: 非ロック中は破線リング＋小ドット、ロック中は実線＋太ドット（ロック色）。円が ESP より手前に出ない・情報過多にならない。AutoAim の挙動（追従・8pt/1.5°上限・指 id6）が従来どおり。
   - [ ] 画面回転（自動/0/90/180/270）で下側ラベル・クランプ・反転が論理座標どおり。
2. **実ゲーム**（Start KRW 後）:
   - [ ] `showBones` OFF 既定でも頭マーカー・スナップライン終点が実頭（headPoint）に合う。name/distance の位置が頭と干渉しない。
   - [ ] 混雑（複数対象が近接）で近い対象が上に描かれ、ラベルが読める。
   - [ ] 明るい昼マップ（空・白い建物・雪原）と暗い屋内でラベル・HUD が読める。
   - [ ] `distanceTopN` を変えると距離表示対象数が変わる。
   - [ ] 長い名前の実プレイヤー（CJK/英数字）で `…` 省略とチップ内収まりを確認。
   - [ ] `espStatus().config.labelBackdrop === true`、`espStatus().drawnItems` の座標と画面の一致。
   - [ ] 5 秒ログ・`overlay.status()` の `ops`/`draw`/`dfps` が悪化していない（目安: 既定シーン ops 44、全要素 ON でも 64 KiB 未満）。

---

## 9. 変更ファイル一覧

- `source/tweaks/KnivesESP/tweak.js` — 視覚定数・`snaplineEndPoint`/`headMarkerRadius`/`espTextWidth`/`truncateLabel`/`computeLabelLayout`/`espLabelLayout`/`espDrawItems` 追加、`drawEntitiesOps` 刷新（下側ラベル・チップ・描画順・ボーン 3 polyline・新プロファイル）、`autoAimPushCircle`、`addChromeOps`、`buildDemoItems`、`labelBackdrop` config。
- `source/tweaks/KnivesESP/package.json` — 最終 v1.1.28（v1.1.25 `snaplineWidth`・v1.1.26 `labelBackdrop`・v1.1.27 `autoAimPreset` を含む 59 キー）、NOTE 更新（基本表示・ステータス表示・オートエイム基本）。
- `tools/test_knivesesp.js` / `tools/test_knivesesp_mem.js` — 新仕様への更新とビジュアルテスト追加（v1.1.25 snapline・v1.1.27 UX テストを統合、時刻固定で決定論化）。
- `tools/measure_esp_style.js` — ops/bytes/host 時間の計測スクリプト（新規）。
- `ESP_STYLE.md`（本ファイル）、`ESP_FIXES20.md`、`docs/esp_style_mockup.html`、`docs/esp_style_before.png` / `after.png` / `after_bright.png`。
- `ESP.md` / `AUTOAIM.md` / `.github/workflows/mcp-overlay.yml` / `.github/release-notes.txt` — 仕様・リリースノート更新（v1.1.25 snapline・v1.1.26 visual refresh・v1.1.27 UX を記載。静的な注記は 21000 文字制限回避のため `.github/release-notes.txt` へ分離）。
- `jinsb/default_source.json` / `esp-repo/` — `tools/make_source.py` で再生成（最終 v1.1.28、KnivesESP 1.1.28 + TouchGuard JS 1.0.4）。

### 並行ワーカーとの境界（マージメモ）

- **polyp（設定整理 + スナップライン修正）**: v1.1.25 として origin/esp に push 済み（`snaplineWidth` pref、`snaplineEndPoint` 頭側終点、NOTE スナップライン文言、853 host tests）。本ブランチにマージ済みで、`snaplineEndPoint` は 1 定義、58 キー（`snaplineWidth` は `lineWidth` 直後、`labelBackdrop` は `distanceTopN` 直後）、`drawEntitiesOps` は `cfg.snaplineWidth` を参照する。
- **kokanee（UX 改善、v1.1.27）**: origin/esp に push 済み（AutoAim プリセット `autoAimPreset`・ロック対象リング/ドット・AIM 状態ラベル・PrefsUI NOTE セクション化/折りたたみ・TapSpam/TouchGuard/TouchInject/MCP/Log UI 改善、UX_REVIEW.md）。本ブランチへマージ済み。`autoAimPushCircle` のレティクル刷新の後に `autoAimLockMarkerOps` と `autoAimStatusLabel` が追加され、統計テキストは `AIM ...` を含む場合もチップ幅が自動で伸びる（`addChromeOps` の文字列→チップ幅計算を共有）。バージョンは 1.1.27、59 キー。
- **oyster（協調スケジューラ、v1.1.28）**: origin/esp に push 済み（`1f0334f` + 統合 `5154d2f`/`e248fde`、SCHEDULER.md、P0-P3 タスク・読み取り予算・単一 scene stringify など）。本ブランチへマージ済み。ビジュアル刷新の `drawEntitiesOps`/`addChromeOps`/`buildDemoItems`/`autoAimPushCircle`、59 キー・12 セクション・release-notes 分離は維持され、host tests 915 PASS・CI 53266350697 green。
- **VisibleCheck フック**: `aimEntityVisible` 等は未変更。occluded/visible の描画スタイルは将来 `occludedColor` 等を追加する余地を残している。
