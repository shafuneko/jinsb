// Host tests for the TouchGuard Sources script package (source/tweaks/TouchGuard/tweak.js).
// Runs the real script in a Node VM with a mock `touchguard` primitive and mock prefs/timers/switch callbacks.
// Called from tools/test_touchguard.js (and so from tools/test_knivesesp.js in CI).
'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const crypto = require('crypto');

function read(root, rel) {
    try { return fs.readFileSync(path.join(root, rel), 'utf8'); } catch (e) { return ''; }
}

function makeHarness(root, code, pvals, shared) {
    const pkg = JSON.parse(read(root, 'source/tweaks/TouchGuard/package.json'));
    const schemaKeys = new Set(pkg.prefs.filter(r => r.key).map(r => r.key));
    const defaults = {};
    for (const r of pkg.prefs) if (r.key) defaults[r.key] = r.default;
    const state = shared || { nativeAvailable: true, recording: false, points: [], recordedTotal: 0, configured: null, calls: [], released: false, startedSecs: 0, failsafe: false, stats: {} };
    if (!state.stats) state.stats = {};
    const logs = [];
    const pendingPrefs = [];
    const prefsCallbacks = [];
    const switchCallbacks = [];
    const timers = [];
    const unknownPrefs = [];
    const pv = pvals || {};
    function pref(key) {
        return Object.prototype.hasOwnProperty.call(pv, key) ? pv[key] : defaults[key];
    }
    function setPref(key, value) {
        if (!schemaKeys.has(key)) { unknownPrefs.push(key); logs.push('UNKNOWN PREF ' + key); return; }
        pv[key] = value;
        pendingPrefs.push(key);
    }
    function clone(o) { return JSON.parse(JSON.stringify(o)); }
    function zeroStats() {
        state.stats = { hitTests: 0, hitAbsorb: 0, hitPass: 0, blockedTouches: 0, blockerHitTests: 0, blockerTouches: 0, hitRecorded: 0, touchRecorded: 0, sendEventRecorded: 0, sendEventEvents: 0, touchCallbacks: 0, recordedDropped: 0, recordedDuplicates: 0 };
    }
    function statusObj() {
        const cfg = state.configured;
        const enabled = !!(cfg && cfg.enabled);
        const n = cfg && cfg.circles ? cfg.circles.length : 0;
        const mode = state.recording ? 'recording' : ((enabled && n > 0) ? 'blocking' : 'off');
        const st = state.stats || {};
        return {
            ok: true, installed: true, injected: true, mode: mode, active: mode !== 'off', recording: state.recording,
            failsafe: !!state.failsafe, windowShown: !!(cfg && (state.recording || (enabled && n > 0))),
            windowHidden: !(cfg && (state.recording || (enabled && n > 0))),
            windowUserInteractionEnabled: !!(cfg && (state.recording || (enabled && n > 0))),
            rootUserInteractionEnabled: !!(cfg && (state.recording || (enabled && n > 0))),
            circleCount: n, naturalWidth: 810, naturalHeight: 1080, windowMode: 'natural', rotation: 0,
            recordBuffered: state.points.length / 2, recordedTouches: state.recordedTotal || 0,
            recordedDropped: st.recordedDropped || 0, recordedDuplicates: st.recordedDuplicates || 0,
            hitTests: st.hitTests || 0, hitAbsorb: st.hitAbsorb || 0, hitPass: st.hitPass || 0, blockedTouches: st.blockedTouches || 0,
            blockerWindows: n, blockerWindowsShown: (mode === 'blocking') ? n : 0, blockerHitMode: 'filled-square', blockerShape: 'square', blockerLevel: 2012,
            blockerHitTests: st.blockerHitTests || 0, blockerTouches: st.blockerTouches || 0, windowPassive: mode === 'blocking',
            hitRecorded: st.hitRecorded || 0, touchCallbacks: st.touchCallbacks || 0, touchRecorded: st.touchRecorded || 0,
            sendEventEvents: st.sendEventEvents || 0, sendEventRecorded: st.sendEventRecorded || 0,
            sendEventHookInstalled: !!state.hookInstalled, sendEventHookActive: !!state.recording,
            windowWidth: 810, windowHeight: 1080,
            debugRings: !!(cfg && cfg.debugRings), enabled: enabled, lastError: state.lastError || ''
        };
    }
    const touchguard = {
        available: () => !!state.nativeAvailable,
        configure: (cfg) => {
            state.calls.push(['configure', clone(cfg)]);
            if (state.failConfigure) return { ok: false, error: 'configure failed' };
            state.configured = clone(cfg);
            state.failsafe = false;
            return statusObj();
        },
        start: (secs) => {
            state.calls.push(['start', secs]);
            if (!state.nativeAvailable) return { ok: false, error: 'unavailable' };
            state.recording = true;
            state.startedSecs = secs;
            state.points = [];
            state.recordedTotal = 0;
            zeroStats();
            return { ok: true, seconds: secs };
        },
        stop: () => {
            state.calls.push(['stop']);
            const was = state.recording;
            state.recording = false;
            const st = state.stats || {};
            return { ok: true, wasRecording: was, points: state.points.length / 2, dropped: st.recordedDropped || 0, total: state.recordedTotal || 0,
                     duplicates: st.recordedDuplicates || 0, hitTests: st.hitTests || 0, hitAbsorb: st.hitAbsorb || 0, blocked: st.blockedTouches || 0,
                     hitRecorded: st.hitRecorded || 0, touchCallbacks: st.touchCallbacks || 0, touchRecorded: st.touchRecorded || 0,
                     sendEventEvents: st.sendEventEvents || 0, sendEventRecorded: st.sendEventRecorded || 0 };
        },
        takePoints: () => {
            state.calls.push(['takePoints']);
            const pts = state.points.slice();
            state.points = [];
            return { ok: true, count: pts.length / 2, dropped: (state.stats && state.stats.recordedDropped) || 0, total: state.recordedTotal || 0, points: pts };
        },
        release: () => {
            state.calls.push(['release']);
            state.released = true;
            state.configured = null;
            state.recording = false;
        },
        status: () => statusObj()
    };
    const ctx = {
        console: { log: (...a) => logs.push(a.join(' ')) },
        log: (...a) => logs.push(a.map(x => typeof x === 'string' ? x : JSON.stringify(x)).join(' ')),
        pref: pref,
        setPref: setPref,
        onPrefs: (fn) => prefsCallbacks.push(fn),
        onSwitch: (fn) => switchCallbacks.push(fn),
        every: (sec, fn) => { timers.push({ sec: sec, fn: fn, stopped: false }); return () => { timers[timers.length - 1].stopped = true; }; },
        after: (sec, fn) => {},
        device: { model: 'iPad', system: '27.2', width: 810, height: 1080, scale: 2, maxFps: 60 },
        touchguard: touchguard
    };
    vm.createContext(ctx);
    vm.runInContext(code, ctx, { filename: 'tweak.js' });
    function drain() {
        for (let iter = 0; iter < 40 && pendingPrefs.length; iter++) {
            pendingPrefs.length = 0;
            for (const fn of prefsCallbacks.slice()) fn();
        }
        pendingPrefs.length = 0;
    }
    function tick() { if (timers.length) timers[timers.length - 1].fn(); }
    return { ctx: ctx, pv: pv, defaults: defaults, state: state, logs: logs, timers: timers, prefsCallbacks: prefsCallbacks, switchCallbacks: switchCallbacks, pendingPrefs: pendingPrefs, unknownPrefs: unknownPrefs, pref: pref, setPref: setPref, drain: drain, tick: tick, schemaKeys: schemaKeys, pkg: pkg };
}

function runTouchGuardJsTests(check, root) {
    const code = read(root, 'source/tweaks/TouchGuard/tweak.js');
    let parsed = true;
    try { new vm.Script(code); } catch (e) { parsed = false; console.log(String(e)); }
    check('TouchGuard JS: tweak.js parses', parsed, code.length + ' chars');
    if (!parsed) return;

    // ---- 1. clustering / candidate radius parity with the C core ----
    {
        const h = makeHarness(root, code, {}, null);
        const cp = h.ctx.clusterPoints;
        check('TouchGuard JS: clusterPoints function exported', typeof cp === 'function');
        if (typeof cp === 'function') {
            const a = [[200, 300], [203, 298], [197, 303], [201, 305], [198, 297], [204, 301], [199, 299]];
            const b = [[600, 800], [605, 802], [596, 797], [601, 804]];
            const pts = [];
            for (let i = 0; i < 7; i++) { pts.push(a[i]); if (i < 4) pts.push(b[i]); }
            const k = cp(pts, 24, 2, 16);
            check('TouchGuard JS: two hotspots -> 2 clusters sorted by count descending', k.length === 2 && k[0].count === 7 && k[1].count === 4);
            if (k.length === 2) {
                check('TouchGuard JS: hotspot centroids and spread match the C core',
                    Math.abs(k[0].x - 200.2857142857) < 1e-6 && Math.abs(k[0].y - 300.4285714286) < 1e-6 && k[0].spread > 2 && k[0].spread < 8 &&
                    Math.abs(k[1].x - 600.5) < 1e-6 && Math.abs(k[1].y - 800.75) < 1e-6 && k[1].spread > 2 && k[1].spread < 8);
            }
            check('TouchGuard JS: minCount filters weaker clusters, maxClusters caps results',
                cp(pts, 24, 5, 16).length === 1 && cp(pts, 24, 5, 16)[0].count === 7 && cp(pts, 24, 1, 1).length === 1);
            const m = cp([[0, 0], [21, 0], [10, 0], [15, 0]], 20, 1, 16);
            check('TouchGuard JS: split greedy clusters are merged (centroid 11.5, spread 11.5)',
                m.length === 1 && m[0].count === 4 && Math.abs(m[0].x - 11.5) < 1e-9 && Math.abs(m[0].spread - 11.5) < 1e-9);
            check('TouchGuard JS: empty and non-finite inputs are handled',
                cp([], 24, 3, 16).length === 0 && cp([[NaN, 1], [Infinity, 2]], 24, 1, 16).length === 0 &&
                cp([[500, 500], [502, 499], [499, 501], [501, 502], [NaN, 0], [10, Infinity]], 24, 2, 16).length === 1 &&
                cp([[500, 500], [502, 499], [499, 501], [501, 502], [NaN, 0], [10, Infinity]], 24, 2, 16)[0].count === 4);
            const cr = h.ctx.candidateRadius;
            check('TouchGuard JS: candidateRadius floor, spread padding (+6) and clamp',
                Math.abs(cr(3, 24, 6, 160) - 24) < 1e-9 && Math.abs(cr(20, 24, 6, 160) - 26) < 1e-9 &&
                Math.abs(cr(400, 24, 6, 160) - 160) < 1e-9 && Math.abs(cr(0, 1, 6, 160) - 6) < 1e-9);
        }
    }

    // ---- 2. end-to-end recording -> clustering -> auto candidate slots -> configure ----
    {
        const h = makeHarness(root, code, {}, null);
        h.drain();
        check('TouchGuard JS: initial state waits with no circles configured',
            h.state.configured && h.state.configured.enabled === false && h.state.configured.circles.length === 0 &&
            String(h.pref('status')).indexOf('待機') >= 0 && h.unknownPrefs.length === 0);
        const cfgCallsBefore = h.state.calls.filter(c => c[0] === 'configure').length;
        h.setPref('recording', true);
        h.drain();
        const cfgCallsAfter = h.state.calls.filter(c => c[0] === 'configure').length;
        check('TouchGuard JS: recording pref ON starts a native capture session (recordSeconds)',
            h.state.recording === true && h.state.startedSecs === 45 && h.ctx.capturing === true &&
            String(h.pref('status')).indexOf('レコーディング中') >= 0 && String(h.pref('status')).indexOf('残り') >= 0);
        check('TouchGuard JS: start configures once (enabled=false/circles=[] still starts capture) and status updates do not reconfigure during recording',
            cfgCallsAfter === cfgCallsBefore + 1 && h.logs.some(l => l.indexOf('recording start: seconds=45') >= 0) &&
            h.logs.some(l => l.indexOf('capture window: mode=recording shown=1') >= 0));
        // 8 taps near (345, 789), 4 taps near (100, 100)
        const pts = [345, 789, 347, 786, 342, 791, 349, 790, 344, 793, 346, 784, 341, 788, 348, 792, 100, 100, 102, 99, 98, 101, 101, 102];
        h.state.points = pts.slice();
        h.state.recordedTotal = 12;
        h.state.stats = { hitTests: 6, hitAbsorb: 6, hitPass: 0, blockedTouches: 0, hitRecorded: 2, touchRecorded: 3, sendEventRecorded: 5, sendEventEvents: 5, touchCallbacks: 1, recordedDropped: 0, recordedDuplicates: 1 };
        h.tick();
        const statusDuring = String(h.pref('status'));
        check('TouchGuard JS: watchdog keeps capturing while native reports recording and status shows capture breakdown/sources/hook',
            h.ctx.capturing === true && h.state.recording === true && statusDuring.indexOf('捕捉内訳') >= 0 &&
            statusDuring.indexOf('記録 12') >= 0 && statusDuring.indexOf('hitTest 2') >= 0 && statusDuring.indexOf('touchesBegan 3') >= 0 &&
            statusDuring.indexOf('sendEvent 5') >= 0 && statusDuring.indexOf('フック ON') >= 0 &&
            statusDuring.indexOf('画面の操作はできません') >= 0 && statusDuring.indexOf('MCP touchguard stop') >= 0);
        h.setPref('recording', false);
        h.drain();
        const c1on = h.pref('c1On'), c2on = h.pref('c2On'), c3on = h.pref('c3On');
        check('TouchGuard JS: manual stop clusters points and auto-adds two candidate circles to slots 1 and 2',
            h.ctx.capturing === false && h.state.recording === false && c1on === true && c2on === true && c3on === false &&
            Math.abs(h.pref('c1X') - 345.25) <= 0.1 && Math.abs(h.pref('c1Y') - 789.125) <= 0.1 && h.pref('c1R') === 24 &&
            Math.abs(h.pref('c2X') - 100.25) <= 0.1 && Math.abs(h.pref('c2Y') - 100.5) <= 0.1 && h.pref('c2R') === 24);
        check('TouchGuard JS: after stop the native primitive is reconfigured with the new circles (still disabled until enabled)',
            h.state.configured && h.state.configured.enabled === false && h.state.configured.circles.length === 2 &&
            h.state.configured.circles[0].x === h.pref('c1X') && h.state.configured.circles[0].r === 24);
        check('TouchGuard JS: detection results are logged count-sorted and shown in status',
            h.logs.some(l => l.indexOf('detect #1 count=8') >= 0) && h.logs.some(l => l.indexOf('detect #2 count=4') >= 0) &&
            String(h.pref('status')).indexOf('#1 8回') >= 0 && String(h.pref('status')).indexOf('停止中') >= 0);

        // enabling applies the circles as blocking state
        h.setPref('enabled', true);
        h.drain();
        check('TouchGuard JS: enabled pref configures blocking with the slot circles and status shows 遮断中',
            h.state.configured.enabled === true && h.state.configured.circles.length === 2 && String(h.pref('status')).indexOf('遮断中') >= 0);
        h.state.stats.blockerHitTests = 5;
        h.state.stats.blockerTouches = 2;
        h.ctx.updateStatus();
        const fillStatus = String(h.pref('status'));
        check('TouchGuard JS: status shows natural Japanese summary + filled-square wording (TouchGuardBlockWindow), blocker hits/touches and passive capture window',
            fillStatus.indexOf('遮断枠: 2 個') >= 0 && fillStatus.indexOf('遮断方式: 四角の塗りつぶし（filled-square）') >= 0 &&
            fillStatus.indexOf('遮断ウィンドウ 2/2 個が作動中') >= 0 && fillStatus.indexOf('TouchGuardBlockWindow') >= 0 &&
            fillStatus.indexOf('遮断実績: 枠内で吸収 6 回 / 遮断窓ヒット 5 / 遮断窓タッチ 2') >= 0 &&
            fillStatus.indexOf('捕捉用ウィンドウ: 待機（passive=YES）') >= 0 && fillStatus.indexOf('送信フック: 未使用') >= 0);
        h.setPref('debugRings', true);
        h.drain();
        check('TouchGuard JS: debugRings pref is forwarded to the native primitive', h.state.configured.debugRings === true);
        h.setPref('debugRings', false);
        h.drain();

        // second identical recording: candidates deduplicate against existing circles
        const unknownBefore = h.unknownPrefs.length;
        h.setPref('recording', true);
        h.drain();
        h.state.points = pts.slice();
        h.state.recordedTotal = 12;
        h.setPref('recording', false);
        h.drain();
        check('TouchGuard JS: repeated recording does not duplicate existing circles',
            h.pref('c1On') === true && h.pref('c2On') === true && h.pref('c3On') === false && h.state.configured.circles.length === 2 &&
            h.logs.filter(l => l.indexOf('existing square') >= 0).length >= 2 && h.unknownPrefs.length === unknownBefore);

        // manual slot edit is applied
        h.setPref('c3On', true); h.setPref('c3X', 500); h.setPref('c3Y', 600); h.setPref('c3R', 30);
        h.drain();
        check('TouchGuard JS: manual slot edit configures a third circle (x/y/r clamped & forwarded)',
            h.state.configured.circles.length === 3 && h.state.configured.circles.some(c => c.x === 500 && c.y === 600 && c.r === 30));
        h.setPref('c1On', false);
        h.drain();
        check('TouchGuard JS: turning a slot off deletes that circle',
            h.state.configured.circles.length === 2 && !h.state.configured.circles.some(c => Math.abs(c.x - 345.25) <= 0.1));

        // clear all action
        h.setPref('clearAll', true);
        h.drain();
        check('TouchGuard JS: clearAll action clears every slot, resets the action and configures zero circles',
            h.pref('clearAll') === false && h.pref('c1On') === false && h.pref('c2On') === false && h.pref('c3On') === false &&
            h.state.configured.circles.length === 0 && String(h.pref('status')).indexOf('待機') >= 0);
    }

    // ---- 3. autoAdd OFF + addDetected action, auto-stop, unavailable recovery, switch off/on ----
    {
        const h = makeHarness(root, code, {}, null);
        h.drain();
        h.setPref('autoAdd', false);
        h.drain();
        h.setPref('recording', true);
        h.drain();
        h.state.points = [700, 200, 702, 201, 698, 199, 701, 203];
        h.state.recordedTotal = 4;
        // native auto-stops at the deadline: status reports recording=false while the script still thinks capturing
        h.state.recording = false;
        h.tick();
        check('TouchGuard JS: native auto-stop is detected by the watchdog and analyzed without hanging',
            h.ctx.capturing === false && h.pref('recording') === false && h.pref('c1On') === false &&
            String(h.pref('status')).indexOf('#1 4回') >= 0);
        h.setPref('addDetected', true);
        h.drain();
        check('TouchGuard JS: addDetected action fills a free slot from the last detection and resets itself',
            h.pref('c1On') === true && Math.abs(h.pref('c1X') - 700.25) <= 0.1 && h.pref('addDetected') === false &&
            h.state.configured.circles.length === 1);
        // native failure / unavailable: script logs error, does not claim success; switch off releases; switch on applies again
        h.state.failConfigure = true;
        h.setPref('enabled', true);
        h.drain();
        check('TouchGuard JS: configure failure is logged and does not mark the primitive as configured',
            h.state.configured.circles.length === 1 && h.logs.some(l => l.indexOf('configure failed') >= 0));
        h.state.failConfigure = false;
        h.state.nativeAvailable = false;
        h.tick();
        check('TouchGuard JS: unavailable native primitive is ignored by the watchdog', h.ctx.capturing === false);
        h.state.nativeAvailable = true;
        h.tick();
        check('TouchGuard JS: watchdog re-acquires and reconfigures once the native primitive is available again',
            h.state.configured && h.state.configured.enabled === true && h.state.configured.circles.length === 1);
        h.switchCallbacks.forEach(fn => fn(false));
        check('TouchGuard JS: switch off releases the native primitive (window returns to pass-through)', h.state.released === true && h.state.configured === null);
        h.switchCallbacks.forEach(fn => fn(true));
        check('TouchGuard JS: switch on reconfigures the native primitive from prefs', h.state.configured && h.state.configured.enabled === true && h.state.configured.circles.length === 1);
        // start failure paths must log the error and put the recording switch back OFF (page refreshes from prefs)
        h.state.failConfigure = true;
        h.setPref('recording', true);
        h.drain();
        check('TouchGuard JS: configure failure on recording start logs an error and resets the recording pref',
            h.ctx.capturing === false && h.pref('recording') === false && h.logs.some(l => l.indexOf('configure failed') >= 0));
        h.state.failConfigure = false;
        h.state.nativeAvailable = false;
        h.setPref('recording', true);
        h.drain();
        check('TouchGuard JS: unavailable native primitive on recording start logs and resets the recording pref',
            h.ctx.capturing === false && h.pref('recording') === false);
        h.state.nativeAvailable = true;
        h.tick();
    }

    // ---- 4. persistence: a fresh script context reads the same prefs (respring / app restart) ----
    {
        const pvals = {};
        const h1 = makeHarness(root, code, pvals, null);
        h1.drain();
        h1.setPref('enabled', true);
        h1.setPref('c1On', true); h1.setPref('c1X', 405); h1.setPref('c1Y', 880); h1.setPref('c1R', 26);
        h1.setPref('clusterRadius', 30); h1.setPref('minCount', 5);
        h1.drain();
        check('TouchGuard JS: first context applied the persisted circle', h1.state.configured.circles.length === 1 && h1.state.configured.circles[0].x === 405 && h1.state.configured.enabled === true);
        const h2 = makeHarness(root, code, pvals, null);
        h2.drain();
        check('TouchGuard JS: fresh context (restart / respring) restores enabled flag, circle and parameters from prefs',
            h2.state.configured.enabled === true && h2.state.configured.circles.length === 1 &&
            h2.state.configured.circles[0].x === 405 && h2.state.configured.circles[0].y === 880 && h2.state.configured.circles[0].r === 26 &&
            h2.ctx.safeNum('clusterRadius', 24) === 30 && h2.ctx.safeNum('minCount', 3) === 5 && h2.pref('enabled') === true);
    }

    // ---- 5. package / repo / CI / docs wiring ----
    {
        const pkgText = read(root, 'source/tweaks/TouchGuard/package.json');
        let pkg = null;
        try { pkg = JSON.parse(pkgText); } catch (e) {}
        check('TouchGuard JS: package.json valid with id com.shafuneko.touchguard, version 1.0.4 (square wording) and schema keys',
            !!pkg && pkg.id === 'com.shafuneko.touchguard' && pkg.version === '1.0.4' && Array.isArray(pkg.prefs) &&
            ['enabled', 'recording', 'debugRings', 'autoAdd', 'addDetected', 'clearAll', 'recordSeconds', 'clusterRadius', 'minCount', 'circleRadius', 'status', 'c1On', 'c1X', 'c1Y', 'c1R', 'c6On', 'c6X', 'c6Y', 'c6R']
                .every(k => pkg.prefs.some(r => r.key === k)));
        const usedKeys = new Set();
        for (const m of code.matchAll(/(?:safeBool|safeNum|setPref|pref)\(\s*'([A-Za-z][A-Za-z0-9_]*)'\s*[,)]/g)) usedKeys.add(m[1]);
        const schemaKeys = new Set(pkg ? pkg.prefs.filter(r => r.key).map(r => r.key) : []);
        check('TouchGuard JS: every literal pref key used by tweak.js exists in package.json',
            usedKeys.size >= 11 && Array.from(usedKeys).every(k => schemaKeys.has(k)) &&
            ['c1On', 'c1X', 'c1Y', 'c1R', 'c6On', 'c6X', 'c6Y', 'c6R'].every(k => schemaKeys.has(k)));
        // esp-repo entry, package file hash and script content
        const repoText = read(root, 'esp-repo/repo.json');
        let repo = null;
        try { repo = JSON.parse(repoText); } catch (e) {}
        const entry = repo && Array.isArray(repo.packages) ? repo.packages.find(p => p.id === 'com.shafuneko.touchguard') : null;
        const repoPkgFile = entry ? read(root, 'esp-repo/' + entry.file) : '';
        let repoPkg = null;
        try { repoPkg = JSON.parse(repoPkgFile); } catch (e) {}
        const sha = crypto.createHash('sha256').update(Buffer.from(repoPkgFile, 'utf8')).digest('hex');
        check('TouchGuard JS: esp-repo/repo.json has the com.shafuneko.touchguard entry with matching version/sha256/script',
            !!entry && !!repoPkg && entry.version === pkg.version && entry.sha256 === sha &&
            repoPkg.script === code && Array.isArray(repoPkg.prefs) && repoPkg.prefs.length === pkg.prefs.length &&
            !!repo.packages.find(p => p.id === 'com.34306.knivesesp'));
        const defaultSource = read(root, 'jinsb/default_source.json');
        let builtin = null;
        try { builtin = JSON.parse(defaultSource); } catch (e) {}
        check('TouchGuard JS: generated jinsb/default_source.json contains the TouchGuard package (and KnivesESP)',
            !!builtin && Array.isArray(builtin.packages) &&
            builtin.packages.some(p => p.id === 'com.shafuneko.touchguard' && p.script === code) &&
            builtin.packages.some(p => p.id === 'com.34306.knivesesp'));
        const wf = read(root, '.github/workflows/mcp-overlay.yml');
        check('TouchGuard JS: CI generates esp-repo with both KnivesESP and TouchGuard packages',
            /make_source\.py source --only com\.34306\.knivesesp,com\.shafuneko\.touchguard -o esp-repo/.test(wf));
        const scriptM = read(root, 'jinsb/Script.m');
        check('TouchGuard JS: native primitive JS bindings exist (touchguard.configure/start/stop/takePoints/status/release) and release on stop/off',
            /#import "TouchGuard\.h"/.test(scriptM) && /c\[@"touchguard"\] = tg;/.test(scriptM) &&
            /tg\[@"configure"\]/.test(scriptM) && /tg\[@"start"\]/.test(scriptM) && /tg\[@"stop"\]/.test(scriptM) &&
            /tg\[@"takePoints"\]/.test(scriptM) && /tg\[@"release"\]/.test(scriptM) && /tg\[@"status"\]/.test(scriptM) &&
            /if \(!active\) touchguard_primitive_release\(identifier\);/.test(scriptM) &&
            /static void script_stop_on_queue\(NSString \*identifier\) \{[\s\S]*?touchguard_primitive_release\(identifier\);/.test(scriptM));
        const tgm = read(root, 'tweak_sources/TouchGuard/TouchGuard.m');
        const tgh = read(root, 'jinsb/TouchGuard.h');
        check('TouchGuard primitive: minimal runtime configure/capture API implemented and isolated from native prefs while script-owned',
            /touchguard_primitive_available/.test(tgh) && /touchguard_primitive_configure/.test(tgh) &&
            /touchguard_primitive_start_recording/.test(tgh) && /touchguard_primitive_stop_recording/.test(tgh) &&
            /touchguard_primitive_take_points/.test(tgh) && /touchguard_primitive_release/.test(tgh) &&
            /BOOL touchguard_primitive_available\(void\)/.test(tgm) && /NSDictionary \*touchguard_primitive_configure\(NSString \*owner, NSDictionary \*config\)/.test(tgm) &&
            /NSDictionary \*touchguard_primitive_take_points\(void\)/.test(tgm) && /void touchguard_primitive_release\(NSString \*owner\)/.test(tgm) &&
            /if \(gScriptOwned\) \{[\s\S]*?tg_apply_effective_state\(\);/.test(tgm) && /gPrimitiveRecording/.test(tgm) &&
            /touchguard_primitive_stop_recording\(\);/.test(tgm));
        const doc = read(root, 'TOUCHGUARD.md');
        check('TouchGuard JS: TOUCHGUARD.md documents Sources repo import, one-time IPA need, and JS package coexistence',
            /esp-repo\/repo\.json/.test(doc) && /com\.shafuneko\.touchguard/.test(doc) && /From sources/.test(doc) &&
            /TouchGuard \(JS\)|タッチバグ遮断 \(JS\)/.test(doc) && /正方形/.test(doc) && /filled-square/.test(doc) && !/円/.test(doc));
    }
}

module.exports = { runTouchGuardJsTests };
