// TouchGuard JS (Sources package com.shafuneko.touchguard) - ghost-touch blocker logic and Tweaks settings.
//
// Runs in jinsb's persistent script engine. The compiled TouchGuard tweak (built into the IPA) provides only the
// generic primitive: the SpringBoard TouchGuardWindow (windowLevel Alert + 12, above the ESP overlay at Alert + 5)
// that absorbs touches inside its blocking squares / passes touches outside through, a capture-all recording mode, and the
// natural-coordinate capture buffer, exposed through the `touchguard` object (touchguard.configure/start/stop/
// takePoints/status/release).
//
// This script owns everything else:
//   * recording session (start on the recording pref, stop / auto-stop after recordSeconds),
//   * clustering of the captured natural-portrait points (same algorithm as the C core: greedy leader, merge at
//     0.75*radius, two nearest-centroid passes, spread, count-sorted, minCount filter, top 6),
//   * automatic candidate squares (autoAdd -> free square slots, duplicates skipped),
//   * square storage in prefs (6 slots: cNOn / cNX / cNY / cNR; legacy slot names; r = half side length),
//   * persistence (prefs of this script package survive respring / restart),
//   * the settings UI (package.json prefs schema, shown in the Tweaks tab as "タッチバグ遮断 (JS)").
//
// Requirements: Inject and the built-in TouchGuard tweak switch ON (default). Do not enable the native
// "タッチバグ遮断" page's blocking at the same time (use either the native page or this Sources package).
// Coordinates are device natural portrait points, so the blocked physical LCD spot is independent of rotation.

var TGJS = '[TouchGuardJS]';
var SLOT_COUNT = 6;

var capturing = false;
var recordStart = 0;
var lastClusters = [];
var lastPoints = 0;
var lastGuard = null;
var lastGuardOk = false;
var lastConfiguredSig = '';
var lastStatusText = '';
var lastStatusAt = 0;
var warnedUnavailable = 0;
var handling = false;
var lastErrorText = '';

// ---------------------------------------------------------------------------------------------------------
// prefs helpers
// ---------------------------------------------------------------------------------------------------------
function safeBool(key, def) {
    try {
        var v = pref(key);
        return (v === undefined || v === null) ? !!def : !!v;
    } catch (e) { return !!def; }
}
function safeNum(key, def) {
    try {
        var v = Number(pref(key));
        return isFinite(v) ? v : def;
    } catch (e) { return def; }
}
function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
function fin(v) { return typeof v === 'number' && isFinite(v); }
function round1(v) { return Math.round(v * 10) / 10; }
function dist2(ax, ay, bx, by) { var dx = ax - bx, dy = ay - by; return dx * dx + dy * dy; }

function readCircles() {
    var list = [];
    for (var i = 1; i <= SLOT_COUNT; i++) {
        if (!safeBool('c' + i + 'On', false)) continue;
        var x = safeNum('c' + i + 'X', 0), y = safeNum('c' + i + 'Y', 0), r = safeNum('c' + i + 'R', 24);
        if (!fin(x) || !fin(y) || !fin(r)) continue;
        list.push({ x: clamp(x, 0, 1600), y: clamp(y, 0, 1600), r: clamp(r, 4, 160) });
    }
    return list;
}
function slotStates() {
    var used = [];
    for (var i = 1; i <= SLOT_COUNT; i++) used[i] = safeBool('c' + i + 'On', false);
    return used;
}
function writeSlot(i, c, on) {
    setPref('c' + i + 'On', !!on);
    if (c) {
        setPref('c' + i + 'X', round1(clamp(c.x, 0, 1600)));
        setPref('c' + i + 'Y', round1(clamp(c.y, 0, 1600)));
        setPref('c' + i + 'R', round1(clamp(c.r, 4, 160)));
    }
}
function clearAllSlots() {
    for (var i = 1; i <= SLOT_COUNT; i++) setPref('c' + i + 'On', false);
}

// ---------------------------------------------------------------------------------------------------------
// clustering (port of jinsb/TouchGuardCore.c tg_cluster_points / tg_candidate_radius; tested in Node)
// ---------------------------------------------------------------------------------------------------------
function candidateRadius(spread, baseRadius, minRadius, maxRadius) {
    var r = fin(baseRadius) ? baseRadius : 24;
    if (fin(spread) && spread > 0) { var fromSpread = spread + 6; if (fromSpread > r) r = fromSpread; }
    var lo = fin(minRadius) ? minRadius : 4, hi = fin(maxRadius) ? maxRadius : 160;
    if (hi < lo) hi = lo;
    if (r < lo) r = lo;
    if (r > hi) r = hi;
    return r;
}

function clusterPoints(points, radius, minCount, maxClusters) {
    if (!points || !points.length) return [];
    if (!fin(radius) || radius < 0.5) radius = 0.5;
    minCount = Math.max(1, Math.round(minCount || 1));
    maxClusters = Math.max(1, Math.round(maxClusters || 1));
    var r2 = radius * radius, mergeR2 = Math.pow(radius * 0.75, 2);
    var valid = [];
    for (var i = 0; i < points.length; i++) {
        var x = Number(points[i][0]), y = Number(points[i][1]);
        if (!fin(x) || !fin(y)) continue;
        valid.push([x, y]);
    }
    if (!valid.length) return [];
    var work = [], k = 0;
    // 1. greedy leader clustering in time order
    for (var v = 0; v < valid.length; v++) {
        var px = valid[v][0], py = valid[v][1];
        var best = -1, bestD = r2;
        for (var j = 0; j < k; j++) {
            var d = dist2(px, py, work[j].cx, work[j].cy);
            if (d <= bestD) { bestD = d; best = j; }
        }
        if (best < 0 && k >= 1024) {
            var nd = 0;
            for (var j2 = 0; j2 < k; j2++) {
                var d2 = dist2(px, py, work[j2].cx, work[j2].cy);
                if (best < 0 || d2 < nd) { best = j2; nd = d2; }
            }
        }
        if (best < 0) {
            best = k++;
            work.push({ sx: 0, sy: 0, cx: px, cy: py, count: 0, maxd2: 0 });
        }
        work[best].sx += px; work[best].sy += py; work[best].count += 1;
        work[best].cx = work[best].sx / work[best].count;
        work[best].cy = work[best].sy / work[best].count;
    }
    // 2. merge clusters whose centroids are within 0.75 * radius
    for (var pass = 0; pass < 64 && k > 1; pass++) {
        var changed = false;
        for (var a = 0; a < k; a++) {
            for (var b = a + 1; b < k; ) {
                if (dist2(work[a].cx, work[a].cy, work[b].cx, work[b].cy) <= mergeR2) {
                    work[a].sx += work[b].sx; work[a].sy += work[b].sy; work[a].count += work[b].count;
                    work[a].cx = work[a].sx / work[a].count;
                    work[a].cy = work[a].sy / work[a].count;
                    work[b] = work[k - 1]; k--; changed = true;
                } else b++;
            }
        }
        if (!changed) break;
    }
    // 3. two nearest-centroid assignment passes, then the spread
    for (var p = 0; p < 2; p++) {
        for (var q = 0; q < k; q++) { work[q].sx = 0; work[q].sy = 0; work[q].count = 0; }
        for (var vi = 0; vi < valid.length; vi++) {
            var vx = valid[vi][0], vy = valid[vi][1], bi = 0, bd = 0;
            for (var q2 = 0; q2 < k; q2++) {
                var dd = dist2(vx, vy, work[q2].cx, work[q2].cy);
                if (q2 === 0 || dd < bd) { bd = dd; bi = q2; }
            }
            work[bi].sx += vx; work[bi].sy += vy; work[bi].count += 1;
        }
        for (var q3 = 0; q3 < k; q3++) {
            if (work[q3].count > 0) { work[q3].cx = work[q3].sx / work[q3].count; work[q3].cy = work[q3].sy / work[q3].count; }
        }
    }
    for (var q4 = 0; q4 < k; q4++) work[q4].maxd2 = 0;
    for (var vs = 0; vs < valid.length; vs++) {
        var sx = valid[vs][0], sy = valid[vs][1], bj = 0, bd2 = 0;
        for (var q5 = 0; q5 < k; q5++) {
            var d3 = dist2(sx, sy, work[q5].cx, work[q5].cy);
            if (q5 === 0 || d3 < bd2) { bd2 = d3; bj = q5; }
        }
        if (bd2 > work[bj].maxd2) work[bj].maxd2 = bd2;
    }
    // 4. filter by minCount, sort count descending (ties: spread, x, y), cap at maxClusters
    var out = [];
    for (var q6 = 0; q6 < k; q6++) {
        if (work[q6].count < minCount) continue;
        out.push({ x: work[q6].cx, y: work[q6].cy, count: work[q6].count, spread: Math.sqrt(work[q6].maxd2), r: 0 });
    }
    out.sort(function (A, B) {
        if (A.count !== B.count) return B.count - A.count;
        if (A.spread !== B.spread) return A.spread - B.spread;
        if (A.x !== B.x) return A.x - B.x;
        if (A.y !== B.y) return A.y - B.y;
        return 0;
    });
    if (out.length > maxClusters) out = out.slice(0, maxClusters);
    return out;
}

// ---------------------------------------------------------------------------------------------------------
// native TouchGuard primitive
// ---------------------------------------------------------------------------------------------------------
function available() {
    try { return !!(touchguard && touchguard.available && touchguard.available()); } catch (e) { return false; }
}
function nativeStatusQuiet() {
    if (!available()) return null;
    try { return touchguard.status(); } catch (e) { return null; }
}
function noteUnavailable() {
    var now = Date.now();
    if (now - warnedUnavailable < 5000) return;
    warnedUnavailable = now;
    if (!touchguard) log(TGJS + ' `touchguard` API is missing: this IPA has no TouchGuard primitive (install the TouchGuard IPA and enable the built-in TouchGuard tweak)');
    else log(TGJS + ' native TouchGuard primitive is not available (Inject and keep the built-in TouchGuard tweak switch ON)');
}
function buildConfig() {
    return { enabled: safeBool('enabled', false), debugRings: safeBool('debugRings', false), circles: readCircles() };
}
// Returns 1 = configured (changed), 0 = unchanged, -1 = failed/unavailable.
function applyConfigIfChanged(force) {
    if (!available()) { noteUnavailable(); lastGuardOk = false; return -1; }
    var cfg = buildConfig();
    var sig = JSON.stringify(cfg);
    if (!force && lastGuardOk && sig === lastConfiguredSig) return 0;
    var st = null;
    try { st = touchguard.configure(cfg); } catch (e) { st = { ok: false, error: String(e) }; }
    if (st && st.ok) {
        lastConfiguredSig = sig;
        lastGuard = st;
        lastGuardOk = true;
        return 1;
    }
    lastGuardOk = false;
    if (st) lastGuard = st;
    log(TGJS + ' configure failed: ' + ((st && st.error) || 'unknown'));
    return -1;
}

function addClustersToSlots(clusters) {
    if (!clusters || !clusters.length) return 0;
    var existing = readCircles();
    var used = slotStates();
    var dedupe = Math.max(12, safeNum('clusterRadius', 24));
    var dedupe2 = dedupe * dedupe;
    var baseR = clamp(safeNum('circleRadius', 24), 6, 160);
    var added = 0;
    for (var i = 0; i < clusters.length; i++) {
        var cl = clusters[i];
        if (!cl) continue;
        var r = (fin(cl.r) && cl.r >= 4 && cl.r <= 160) ? cl.r : candidateRadius(cl.spread, baseR, 6, 160);
        var x = clamp(cl.x, 0, 1600), y = clamp(cl.y, 0, 1600);
        var dup = false;
        for (var j = 0; j < existing.length; j++) {
            if (dist2(x, y, existing[j].x, existing[j].y) <= dedupe2) { dup = true; break; }
        }
        cl.exists = dup;
        cl.added = false;
        if (dup) continue;
        var slot = -1;
        for (var s = 1; s <= SLOT_COUNT; s++) if (!used[s]) { slot = s; break; }
        if (slot < 0) { log(TGJS + ' no free square slot for candidate count=' + cl.count); continue; }
        var c = { x: round1(x), y: round1(y), r: round1(r) };
        writeSlot(slot, c, true);
        used[slot] = true;
        existing.push(c);
        cl.added = true;
        added++;
    }
    return added;
}

// ---------------------------------------------------------------------------------------------------------
// recording session
// ---------------------------------------------------------------------------------------------------------
function startRecordingSession() {
    if (capturing) return;
    if (!available()) {
        noteUnavailable();
        setPref('recording', false);
        updateStatus();
        return;
    }
    if (applyConfigIfChanged(true) < 0) { setPref('recording', false); updateStatus(); return; }
    var secs = clamp(Math.round(safeNum('recordSeconds', 45)), 5, 600);
    var r = null;
    try { r = touchguard.start(secs); } catch (e) { r = { ok: false, error: String(e) }; }
    if (!r || !r.ok) {
        lastErrorText = 'recording start failed: ' + ((r && r.error) || 'unknown');
        log(TGJS + ' ' + lastErrorText);
        setPref('recording', false);
        updateStatus();
        return;
    }
    capturing = true;
    recordStart = Date.now();
    lastClusters = [];
    lastPoints = 0;
    lastErrorText = '';
    log(TGJS + ' recording start: seconds=' + secs);
    var st0 = nativeStatusQuiet();
    if (st0) {
        lastGuard = st0;
        log(TGJS + ' capture window: mode=' + st0.mode + ' shown=' + (st0.windowShown ? 1 : 0) + ' hidden=' + (st0.windowHidden ? 1 : 0) +
            ' userInteraction=' + (st0.windowUserInteractionEnabled ? 1 : 0) + '/' + (st0.rootUserInteractionEnabled ? 1 : 0) +
            ' sendEventHook=' + (st0.sendEventHookActive ? 1 : 0) + '/' + (st0.sendEventHookInstalled ? 1 : 0) +
            ' bounds=' + (st0.windowWidth || 0) + 'x' + (st0.windowHeight || 0));
    }
    updateStatus();
}

function finishRecording(auto) {
    if (!capturing) return;
    capturing = false;
    var stop = null, taken = null;
    try { stop = touchguard.stop(); } catch (e) { stop = { ok: false, error: String(e) }; }
    try { taken = touchguard.takePoints(); } catch (e) { taken = { ok: false, error: String(e) }; }
    if (stop && stop.ok === false) { lastErrorText = 'stop failed: ' + (stop.error || 'unknown'); log(TGJS + ' ' + lastErrorText); }
    if (taken && taken.ok === false) { lastErrorText = 'takePoints failed: ' + (taken.error || 'unknown'); log(TGJS + ' ' + lastErrorText); }
    var flat = (taken && taken.points) ? taken.points : [];
    var pts = [];
    for (var i = 0; i + 1 < flat.length; i += 2) {
        var x = Number(flat[i]), y = Number(flat[i + 1]);
        if (fin(x) && fin(y)) pts.push([x, y]);
    }
    lastPoints = pts.length;
    var radius = clamp(safeNum('clusterRadius', 24), 1, 200);
    var minCount = Math.round(clamp(safeNum('minCount', 3), 1, 1000));
    var baseR = clamp(safeNum('circleRadius', 24), 2, 300);
    var clusters = clusterPoints(pts, radius, minCount, SLOT_COUNT);
    for (var c = 0; c < clusters.length; c++) clusters[c].r = candidateRadius(clusters[c].spread, baseR, 6, 160);
    lastClusters = clusters;
    var added = 0;
    if (safeBool('autoAdd', true) && clusters.length) added = addClustersToSlots(clusters);
    for (var k = 0; k < clusters.length; k++) {
        var cl = clusters[k];
        log(TGJS + ' detect #' + (k + 1) + ' count=' + cl.count + ' x=' + round1(cl.x) + ' y=' + round1(cl.y) + ' r=' + round1(cl.r) + ' spread=' + round1(cl.spread) + ' added=' + (cl.added ? 1 : 0) + (cl.exists ? ' (existing square)' : ''));
    }
    log(TGJS + ' recording stop' + (auto ? ' (auto)' : '') + ': points=' + lastPoints + ' clusters=' + clusters.length + ' added=' + added);
    if (stop && stop.ok) {
        log(TGJS + ' capture stats: dropped=' + (stop.dropped || (taken && taken.dropped) || 0) + ' duplicates=' + (stop.duplicates || 0) +
            ' hitTests=' + (stop.hitTests || 0) + ' hitAbsorb=' + (stop.hitAbsorb || 0) + ' blocked=' + (stop.blocked || 0) +
            ' hitRec=' + (stop.hitRecorded || 0) + ' touchCb=' + (stop.touchCallbacks || 0) + ' touchRec=' + (stop.touchRecorded || 0) +
            ' sendEvents=' + (stop.sendEventEvents || 0) + ' sendRec=' + (stop.sendEventRecorded || 0));
    }
    if (safeBool('recording', false)) setPref('recording', false);
    lastConfiguredSig = '';
    applyConfigIfChanged(true);
    updateStatus();
}

// ---------------------------------------------------------------------------------------------------------
// status text (written into the status pref; in the log too)
// ---------------------------------------------------------------------------------------------------------
function stateLabel() {
    if (!available()) return 'ネイティブ未読込（Inject / TouchGuard 外側スイッチON）';
    if (capturing) return 'レコーディング中';
    if (lastGuard && lastGuard.failsafe) return 'フェイルセーフ（素通し）';
    if (lastGuard && lastGuard.mode === 'blocking') return '遮断中';
    return '待機（遮断オフ）';
}
function updateStatus() {
    var st = nativeStatusQuiet();
    if (st && st.ok) lastGuard = st;
    if (!st) st = lastGuard || {};
    var circles = readCircles();
    var lines = [];
    lines.push('状態: ' + stateLabel());
    lines.push('遮断枠: ' + circles.length + ' 個 / デバッグ枠: ' + (safeBool('debugRings', false) ? 'ON' : 'OFF') + ' / 自動追加: ' + (safeBool('autoAdd', true) ? 'ON' : 'OFF'));
    if (capturing) {
        var secs = clamp(Math.round(safeNum('recordSeconds', 45)), 5, 600);
        var remain = Math.max(0, secs - Math.floor((Date.now() - recordStart) / 1000));
        var count = (st.recordBuffered || st.recordedTouches || 0);
        lines.push('レコーディング: 残り ' + remain + ' 秒 / 捕捉 ' + count + ' 件（' + secs + ' 秒で自動停止）');
        lines.push('※ 録画中は画面タップが記録に使われ、画面の操作はできません。途中停止は MCP touchguard stop または JS から。');
    } else {
        lines.push('レコーディング: 停止中' + (lastPoints ? ' / 直近捕捉 ' + lastPoints + ' 件' : ''));
    }
    if (lastClusters.length) {
        var parts = [];
        for (var i = 0; i < lastClusters.length; i++) {
            var c = lastClusters[i];
            parts.push('#' + (i + 1) + ' ' + c.count + '回 (' + round1(c.x) + ',' + round1(c.y) + ') 半径' + Math.round(c.r) + (c.added ? ' 追加済み' : (c.exists ? ' 既存枠と重複' : ' 未追加')));
        }
        lines.push('検出結果: ' + parts.join(' / '));
    } else {
        lines.push('検出結果: なし');
    }
    lines.push('座標: 自然 ' + (st.naturalWidth || '?') + '×' + (st.naturalHeight || '?') + ' pt / 画面回転 ' + (st.rotation || 0) + '° / 変換 ' + (st.windowMode || 'natural') + ' / ウィンドウ ' + (st.windowShown ? '表示中' : '非表示'));
    var hook = st.sendEventHookActive ? 'ON' : (st.sendEventHookInstalled ? '待機' : '未使用');
    if (st && st.ok) {
        lines.push('遮断方式: 四角の塗りつぶし（' + (st.blockerHitMode || 'filled-square') + '）・遮断ウィンドウ ' + (st.blockerWindowsShown || 0) + '/' + (st.blockerWindows || 0) + ' 個が作動中（TouchGuardBlockWindow, レベル ' + (st.blockerLevel || 2012) + '）');
        lines.push('遮断実績: 枠内で吸収 ' + (st.hitAbsorb || 0) + ' 回 / 遮断窓ヒット ' + (st.blockerHitTests || 0) + ' / 遮断窓タッチ ' + (st.blockerTouches || 0) + ' / 遮断したタッチ ' + (st.blockedTouches || 0) + ' 回');
        lines.push('捕捉用ウィンドウ: ' + (st.windowPassive ? '待機（passive=YES）' : '操作可能（passive=NO）') + '・送信フック: ' + hook);
        lines.push('捕捉内訳: hitTest ' + (st.hitRecorded || 0) + ' / touchesBegan ' + (st.touchRecorded || 0) + ' / sendEvent ' + (st.sendEventRecorded || 0) +
            ' / 記録 ' + (st.recordedTouches || 0) + ' / バッファ ' + (st.recordBuffered || 0) + ' / ドロップ ' + (st.recordedDropped || 0) + ' / 重複 ' + (st.recordedDuplicates || 0) +
            ' / ヒットテスト ' + (st.hitTests || 0) + ' / 送信イベント ' + (st.sendEventEvents || 0) + ' / フック ' + hook);
    }
    if (lastErrorText) lines.push('スクリプトエラー: ' + lastErrorText);
    if (st.lastError) lines.push('ネイティブエラー: ' + st.lastError);
    var text = lines.join('\n');
    if (text !== lastStatusText) {
        lastStatusText = text;
        setPref('status', text);
    }
}

// ---------------------------------------------------------------------------------------------------------
// prefs / switch events
// ---------------------------------------------------------------------------------------------------------
function handlePrefs() {
    if (handling) return;
    handling = true;
    try {
        if (safeBool('clearAll', false)) {
            clearAllSlots();
            setPref('clearAll', false);
        log(TGJS + ' all squares cleared');
            lastConfiguredSig = '';
            applyConfigIfChanged(true);
            updateStatus();
            return;
        }
        if (safeBool('addDetected', false)) {
            var added = addClustersToSlots(lastClusters);
            setPref('addDetected', false);
            log(TGJS + ' addDetected: added=' + added);
            lastConfiguredSig = '';
            applyConfigIfChanged(true);
            updateStatus();
            return;
        }
        var rec = safeBool('recording', false);
        if (rec && !capturing) { startRecordingSession(); return; }
        if (!rec && capturing) { finishRecording(false); return; }
        var cfg = applyConfigIfChanged(false);
        if (cfg !== 0) updateStatus();
    } finally {
        handling = false;
    }
}

onSwitch(function (on) {
    if (!on) {
        if (capturing) {
            capturing = false;
            try { if (touchguard && touchguard.stop) touchguard.stop(); } catch (e) {}
        }
        try { if (touchguard && touchguard.release) touchguard.release(); } catch (e) {}
        lastGuardOk = false;
        lastConfiguredSig = '';
        log(TGJS + ' switched off (native primitive released)');
    } else {
        lastGuardOk = false;
        lastConfiguredSig = '';
        handlePrefs();
        log(TGJS + ' switched on');
    }
});

onPrefs(handlePrefs);

// 0.5 s watchdog: auto-stop detection (native deadline / elapsed), status refresh, and re-acquire after the
// native tweak becomes available again (e.g. an Inject after a respring).
every(0.5, function () {
    if (!available()) return;
    if (!lastGuardOk) {
        if (applyConfigIfChanged(true) > 0) updateStatus();
    }
    if (!capturing) return;
    var st = nativeStatusQuiet();
    if (!st || !st.recording) { finishRecording(true); return; }
    lastGuard = st;
    var secs = clamp(Math.round(safeNum('recordSeconds', 45)), 5, 600);
    if (Date.now() - recordStart >= secs * 1000 + 800) { finishRecording(true); return; }
    if (Date.now() - lastStatusAt >= 1000) {
        lastStatusAt = Date.now();
        updateStatus();
    }
});

log(TGJS + ' loaded (native=' + (available() ? 'ready' : 'unavailable') + ', slots=' + SLOT_COUNT + ')');
handlePrefs();
