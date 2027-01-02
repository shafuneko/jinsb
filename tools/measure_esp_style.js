#!/usr/bin/env node
// Host-side ESP visual-style cost measurement (no device needed).
// Run: node tools/measure_esp_style.js [tweak.js ...]
// Prints ops count, scene JSON bytes and host build+stringify time for the demo scene under several pref sets.
// Baseline comparison: node tools/measure_esp_style.js <before-tweak.js> source/tweaks/KnivesESP/tweak.js
'use strict';
const fs = require('fs');
const vm = require('vm');

function makeSandbox(code, prefs) {
    const draws = [];
    let tickFn = null;
    const prefValues = prefs || {};
    const sandbox = {
        console, Date, Math, JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp,
        parseInt, parseFloat, isFinite, isNaN,
        pref: (k) => (Object.prototype.hasOwnProperty.call(prefValues, k) ? prefValues[k] : undefined),
        every: (sec, fn) => { tickFn = fn; return () => { tickFn = null; }; },
        onPrefs: (fn) => { sandbox._onPrefs = fn; },
        onSwitch: (fn) => { sandbox._onSwitch = fn; },
        log: () => {},
        overlay: {
            _shown: false,
            show() { this._shown = true; return true; },
            hide() { this._shown = false; },
            reset() { this._shown = false; },
            shown() { return this._shown; },
            setCaptureProtection() {}, setCaptureProtectionMethod() {},
            orientation() { return { rotation: 90, source: 'device', deviceOrientation: 3, statusBarOrientation: 4, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402, maximumFramesPerSecond: 120 }; },
            title() { return 'rdy=1;fps=60.0;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
            draw(scene) { draws.push(typeof scene === 'string' ? JSON.parse(scene) : scene); return true; },
            eval() { return true; },
            status() { return { shown: this._shown, visible: true, renderScale: 1 }; },
        },
        mem: {
            engineReady() { return false; }, attachedPid() { return 0; }, attachedName() { return ''; },
            pid() { return 0; }, module() { return null; }, status() { return { engineReady: false }; },
            u8() { return null; }, u16() { return null; }, u32() { return null; }, s32() { return null; },
            u64() { return null; }, s64() { return null; }, f32() { return null; }, f64() { return null; },
            vec3f() { return null; }, readHex() { return null; }, readBytes() { return null; }, readCString() { return null; },
        },
    };
    sandbox.globalThis = sandbox;
    vm.createContext(sandbox);
    vm.runInContext(code, sandbox, { filename: 'tweak.js' });
    return { sandbox, draws, tick: () => tickFn && tickFn() };
}

const SETS = [
    { name: 'default (no bones/labels)', cfg: {} },
    { name: 'bones on', cfg: { showBones: true } },
    { name: 'all on (bones+names+distance+autoAim)', cfg: { showBones: true, showNames: true, showDistance: true, autoAim: true, autoAimShowCircle: true } },
];

function synBones(box) {
    const mid = (box.l + box.r) / 2, top = box.t, bot = box.b, bw = box.r - box.l, bh = box.b - box.t;
    return [{ x: mid, y: top + 0.09 * bh }, { x: mid, y: top + 0.19 * bh }, { x: mid, y: top + 0.52 * bh },
        { x: mid - 0.34 * bw, y: top + 0.23 * bh }, { x: mid - 0.42 * bw, y: top + 0.38 * bh }, { x: mid - 0.36 * bw, y: top + 0.52 * bh },
        { x: mid + 0.34 * bw, y: top + 0.23 * bh }, { x: mid + 0.42 * bw, y: top + 0.38 * bh }, { x: mid + 0.36 * bw, y: top + 0.52 * bh },
        { x: mid - 0.18 * bw, y: top + 0.54 * bh }, { x: mid - 0.22 * bw, y: top + 0.76 * bh }, { x: mid - 0.20 * bw, y: bot },
        { x: mid + 0.18 * bw, y: top + 0.54 * bh }, { x: mid + 0.22 * bw, y: top + 0.76 * bh }, { x: mid + 0.20 * bw, y: bot }];
}

function measure(file) {
    const code = fs.readFileSync(file, 'utf8').replace(/\r\n/g, '\n');
    const out = { file, sets: [] };
    for (const s of SETS) {
        const m = makeSandbox(code, { demo: true });
        m.tick(); m.tick();
        if (Object.keys(s.cfg).length) { m.sandbox.espSetConfig(s.cfg); m.tick(); }
        let scene = null;
        const n = 300;
        const t0 = process.hrtime.bigint();
        for (let i = 0; i < n; i++) {
            m.tick();
            scene = m.draws[m.draws.length - 1];
            JSON.stringify(scene);                       // sceneKey path + publish JSON work
        }
        const ms = Number(process.hrtime.bigint() - t0) / 1e6 / n;
        const ops = scene.ops;
        out.sets.push({ name: s.name, ops: ops.length, bytes: JSON.stringify(scene).length, texts: ops.filter(o => o.t === 'text').length, polys: ops.filter(o => o.t === 'poly').length, rects: ops.filter(o => o.t === 'rect').length, hostTickPlusJsonMs: Math.round(ms * 1000) / 1000 });
    }
    // 24-target synthetic crowd (only scripts exposing globalThis.espDrawItems; older scripts use the analytic count).
    const m = makeSandbox(code, { demo: true });
    m.tick();
    const items = [];
    for (let k = 0; k < 24; k++) {
        const cx = 60 + (k % 6) * 150, feet = 90 + Math.floor(k / 6) * 78, h = 55 + (k % 4) * 8, w = Math.max(10, h * 0.34);
        const box = { l: cx - w / 2, r: cx + w / 2, t: feet - h, b: feet };
        items.push({ box, bones: synBones(box), dist: 15 + k * 20, distText: true, isBot: k === 5 || k === 17, isTeammate: k % 5 === 0, isEnemy: !(k === 5 || k === 17 || k % 5 === 0), hasTeam: true, team: k % 3, hp: 0.2 + (k % 8) * 0.1, hasHp: true, name: 'Player' + (k + 1), headPoint: { x: cx, y: box.t + h * 0.1 } });
    }
    if (typeof m.sandbox.espDrawItems === 'function') {
        m.sandbox.espSetConfig({ showBones: true, showNames: true, showDistance: true });
        const ops = [];
        m.sandbox.espDrawItems(items, ops, 874, 402);
        out.crowd24 = { ops: ops.length, bytes: JSON.stringify({ rotation: 90, ops, targetFps: 60, loopHz: 60 }).length, polys: ops.filter(o => o.t === 'poly').length };
    } else {
        // Before the v1.1.25 style: per all-on entity = 1 snapline + 1 box + 6 bone polylines + 1 head + 2 HP + 1 name + 1 distance = 13 ops.
        out.crowd24 = { ops: 24 * 13, note: 'analytic (pre-v1.1.25 13 ops/entity)' };
    }
    return out;
}

const files = process.argv.slice(2);
if (!files.length) files.push('source/tweaks/KnivesESP/tweak.js');
for (const f of files) console.log(JSON.stringify(measure(f), null, 1));
