#!/usr/bin/env node
// Host-side tests for the KnivesESP script and the ScriptCanvas built-in renderer (no device needed).
// Run: node tools/test_knivesesp.js
'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');

const root = path.resolve(__dirname, '..');
let failed = 0;
function check(name, cond, extra) {
    if (cond) console.log('PASS ' + name + (extra ? ' (' + extra + ')' : ''));
    else { console.log('FAIL ' + name + (extra ? ' (' + extra + ')' : '')); failed++; }
}

// 1. Extract the JavaScript inside the built-in renderer HTML string (ObjC @"..." literals in ScriptCanvasHtml.m).
function objcLiteralsToText(source) {
    const parts = [];
    let i = 0;
    while (true) {
        const j = source.indexOf('@"', i);
        if (j < 0) break;
        let k = j + 2, out = '';
        while (k < source.length) {
            const ch = source[k];
            if (ch === '\\') {
                const nxt = source[k + 1];
                out += nxt === 'n' ? '\n' : nxt === 't' ? '\t' : nxt === '"' ? '"' : nxt === '\\' ? '\\' : nxt;
                k += 2;
                continue;
            }
            if (ch === '"') { k++; break; }
            out += ch; k++;
        }
        parts.push(out); i = k;
    }
    return parts.join('');
}
const htmlM = fs.readFileSync(path.join(root, 'tweak_sources/ScriptCanvas/ScriptCanvasHtml.m'), 'utf8');
const html = objcLiteralsToText(htmlM);
const scriptMatch = html.match(/<script>([\s\S]*)<\/script>/);
check('renderer HTML contains <script>', !!scriptMatch);
if (scriptMatch) {
    let parseOk = true;
    try { new vm.Script(scriptMatch[1]); } catch (e) { parseOk = false; console.log(String(e)); }
    check('renderer JS parses', parseOk, scriptMatch[1].length + ' chars');
}

// 2. Run the ESP script in a mock script engine (pref/every/onPrefs/onSwitch/log/overlay/mem).
const tweakPath = path.join(root, 'source/tweaks/KnivesESP/tweak.js');
const tweakCode = fs.readFileSync(tweakPath, 'utf8');
let parsed = true;
try { new vm.Script(tweakCode); } catch (e) { parsed = false; console.log(String(e)); }
check('tweak.js parses', parsed, tweakCode.length + ' chars');

function makeSandbox(prefs) {
    const draws = [], logs = [];
    let tickFn = null;
    const prefValues = prefs || {};
    const sandbox = {
        console, Date, Math, JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp,
        parseInt, parseFloat, isFinite, isNaN,
        pref: (k) => (Object.prototype.hasOwnProperty.call(prefValues, k) ? prefValues[k] : undefined),
        every: (sec, fn) => { tickFn = fn; return () => { tickFn = null; }; },
        onPrefs: (fn) => { sandbox._onPrefs = fn; },
        onSwitch: (fn) => { sandbox._onSwitch = fn; },
        log: (...a) => { logs.push(a.join(' ')); },
        overlay: {
            _shown: false,
            show() { this._shown = true; return true; },
            hide() { this._shown = false; },
            reset() { this._shown = false; },
            shown() { return this._shown; },
            orientation() { return { rotation: 90, source: 'device', deviceOrientation: 3, statusBarOrientation: 4, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402 }; },
            title() { return 'rdy=1;fps=59.8;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
            draw(scene) { const s = typeof scene === 'string' ? JSON.parse(scene) : scene; draws.push(s); return true; },
            status() { return { shown: this._shown }; },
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
    vm.runInContext(tweakCode, sandbox, { filename: 'tweak.js' });
    return { sandbox, draws, logs, tick: () => tickFn && tickFn() };
}

const m = makeSandbox({ demo: true });
check('script registers a tick timer and shows the overlay', m.sandbox.overlay.shown() === true);
m.tick(); m.tick();
const scene = m.draws[m.draws.length - 1];
check('demo scene is drawn', !!scene && Array.isArray(scene.ops));
check('default rotation 90 (landscape-left)', scene.rotation === 90);
const types = new Set(scene.ops.map(o => o.t));
check('demo scene draws corner boxes, bones, head circle, HP bars, snap lines, text',
    ['corners', 'poly', 'circle', 'rect', 'line', 'text'].every(t => types.has(t)), Array.from(types).join(','));
const texts = scene.ops.filter(o => o.t === 'text').map(o => o.s);
check('top stats text shows players + fps', texts.some(s => /^8 players\s+60fps$/.test(s)), texts[texts.length - 3]);
check('stats breakdown team/enemy/bot', texts.includes('team 2 | enemy 5 | bot 1'));
check('progress line at the screen edge', texts.some(s => s.indexOf('ESP: demo data') === 0 && s.indexOf('avatars 9 (team 2, enemy 5, bot 1)') > 0));
check('scene JSON stays under the 64 KiB overlay cap', JSON.stringify(scene).length < 65536, JSON.stringify(scene).length + ' bytes');
check('names and distances are off by default', !texts.some(s => /^Ally|^Enemy|^\d+m$/.test(s)));

// Runtime overrides: names, nearest-N distances, hide bots, box style, fixed rotation 270, palette.
m.sandbox.espSetConfig({ showNames: true, showDistance: true, hideBots: true, boxStyle: 'box', rotation: '270', useTeamPalette: true, enemyColor: '#00ff00', distanceTopN: 3 });
m.tick();
const s2 = m.draws[m.draws.length - 1];
const texts2 = s2.ops.filter(o => o.t === 'text').map(o => o.s);
const types2 = new Set(s2.ops.map(o => o.t));
check('fixed rotation 270 respected', s2.rotation === 270 && m.sandbox.espStatus().orientation.rotation === 270);
check('rotation 270 sets logical 874x402', m.sandbox.espStatus().orientation.logicalW === 874 && m.sandbox.espStatus().orientation.logicalH === 402);
check('box style switches corners -> rect', !types2.has('corners') && s2.ops.filter(o => o.t === 'rect' && o.fill !== true).length > 0);
check('hideBots hides the bot', !texts2.some(s => s === 'Bot6'));
check('names appear when enabled', texts2.some(s => /^Ally|^Enemy/.test(s)));
check('distance text limited to nearest N', (texts2.filter(s => /^\d+m$/.test(s)).length) <= 3 && texts2.some(s => /^\d+m$/.test(s)));
check('bot dashes disappear when hidden (no dash ops)', !s2.ops.some(o => o.dash));
const st = m.sandbox.espStatus();
check('espStatus reports config/stats/orientation', st.config.hideBots === true && st.config.boxStyle === 'box' && st.stats.bot === 0 && st.stats.drawn === 7, 'drawn=' + st.stats.drawn);

// Reset overrides and switch off/on.
m.sandbox.espResetConfig();
check('espResetConfig clears boxStyle override', m.sandbox.espStatus().config.boxStyle === 'corners' && m.sandbox.espStatus().config.rotation === 'auto');
m.sandbox._onSwitch(false);
check('onSwitch(false) hides overlay', m.sandbox.overlay.shown() === false);
m.sandbox._onSwitch(true);
check('onSwitch(true) shows overlay', m.sandbox.overlay.shown() === true);
m.sandbox._onPrefs();
check('onPrefs re-reads config without throwing', m.sandbox.espStatus().config.demo === true);

// Real-mode path with no KBW engine: progress shows engine NO and no crash.
const real = makeSandbox({});
real.tick(); real.tick();
const rs = real.draws[real.draws.length - 1];
check('no-engine real path draws progress with engine NO', rs && rs.ops.filter(o => o.t === 'text').some(o => o.s.indexOf('ESP: engine NO') === 0));
check('demo override turns the renderer test back on', real.sandbox.espDemo(true).demo === true);

// 3. Package / Sources consistency: built-in source and esp-repo package must carry the same tweak.js.
const pkg = JSON.parse(fs.readFileSync(path.join(root, 'source/tweaks/KnivesESP/package.json'), 'utf8'));
const builtin = JSON.parse(fs.readFileSync(path.join(root, 'jinsb/default_source.json'), 'utf8'));
const repo = JSON.parse(fs.readFileSync(path.join(root, 'esp-repo/repo.json'), 'utf8'));
const builtinPkg = builtin.packages.find(p => p.id === pkg.id);
const repoPkgFile = repo.packages.find(p => p.id === pkg.id);
check('built-in source contains KnivesESP with auto flag', !!builtinPkg && builtinPkg.auto === true && builtinPkg.script === tweakCode);
const repoPkg = repoPkgFile ? JSON.parse(fs.readFileSync(path.join(root, 'esp-repo', repoPkgFile.file), 'utf8')) : null;
check('esp-repo/repo.json points to KnivesESP package', !!repoPkgFile && repoPkgFile.file.indexOf(pkg.id) >= 0);
check('esp-repo package carries the same tweak.js and prefs', !!repoPkg && repoPkg.script === tweakCode && Array.isArray(repoPkg.prefs) && repoPkg.prefs.length > 5);
const prefKeys = pkg.prefs.filter(r => r.key).map(r => r.key);
const missingPrefs = prefKeys.filter(k => tweakCode.indexOf("'" + k + "'") < 0);
check('all package prefs keys are referenced by tweak.js', missingPrefs.length === 0, missingPrefs.join(','));
check('package has the ESP prefs (colors, toggles, limits)', ['showBox', 'showBones', 'showHpBar', 'showSnapline', 'showNames', 'showDistance', 'hideBots', 'showProgress', 'enemyColor', 'teammateColor', 'botColor', 'palette', 'useTeamPalette', 'maxEntities', 'maxDistance', 'updateHz'].every(k => prefKeys.includes(k)));

if (failed) { console.log(failed + ' test(s) FAILED'); process.exit(1); }
console.log('ALL KNIVESESP HOST TESTS PASSED');
