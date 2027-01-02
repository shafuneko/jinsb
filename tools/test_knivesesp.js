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
    const rjs = scriptMatch[1];
    check('renderer rotation 90 = translate(W,0) rotate(+PI/2)', /rot===90\)\{LW=H;LH=W;g\.translate\(W,0\);g\.rotate\(Math\.PI\/2\);/.test(rjs));
    check('renderer rotation 270 = translate(0,H) rotate(-PI/2)', /rot===270\)\{LW=H;LH=W;g\.translate\(0,H\);g\.rotate\(-Math\.PI\/2\);/.test(rjs));
    check('renderer sizes the canvas from innerWidth/innerHeight * DPR and reports viewport in the title', /c\.width=Math\.max\(1,Math\.floor\(W\*DPR\)\)/.test(rjs) && /vw='\+W\+';vh='\+H\+';dpr='\+DPR/.test(rjs));
    check('renderer keeps requestAnimationFrame running and throttles canvas draws to scene.targetFps',
        /requestAnimationFrame\(frame\);/.test(rjs) && /S\.targetFps/.test(rjs) && /1000\/tf/.test(rjs) && /lastDraw/.test(rjs) && /report\(t,targetFps\(\)\)/.test(rjs));
    check('fixes19 renderer immediate draw: __frame overwrites latestScene and calls renderNow(performance.now(),true) (no dirty/queue), skips draws <4ms, rAF loop continues with targetFps 60 cap',
        /window\.__frame=function\(scene\)\{S=scene;recvSeq\+\+;renderNow\(performance\.now\(\),true\);\}/.test(rjs) && !/dirty/.test(rjs) &&
        /function targetFps\(\)\{var tf=60;if\(S&&\+S\.targetFps>0&&\+S\.targetFps<60\)\{tf=\+S\.targetFps;\}return tf;\}/.test(rjs) &&
        /function renderNow\(t,immediate\)/.test(rjs) && /if\(gap<4\)return false;/.test(rjs) &&
        /if\(!immediate&&gap<\(1000\/tf-0\.25\)\)return false;/.test(rjs) &&
        /function frame\(t\)\{\s*requestAnimationFrame\(frame\);/.test(rjs) && /if\(S\)\{renderNow\(t,false\);\}/.test(rjs) &&
        /g\.clearRect\(0,0,W,H\)/.test(rjs) && /for\(var i=0;i<ops\.length;i\+\+\)\{drawOp\(ops\[i\]\);\}/.test(rjs));
    check('renderer title reports rAF fps, draw fps, applied targetFps, recv seq, loopHz, mode=webview and driver=rAF',
        /'rdy=1;fps='\+raf\.toFixed\(1\)\+';dfps='\+drawFps\.toFixed\(1\)\+';tfps='\+tf/.test(rjs) && /drawAcc/.test(rjs) &&
        /';seq='\+recvSeq\+';lhz='\+lhz\+';mode=webview;driver=rAF'/.test(rjs));
    // fixes19: run the renderer script in a minimal DOM/window mock to verify immediate draw on scene arrival,
    // the 4 ms redraw guard, continued rAF loop drawing and title diagnostics.
    const rd = { clears: 0, lines: 0 };
    const ctxMock = {
        setTransform() {}, clearRect() { rd.clears++; }, save() {}, restore() {}, translate() {}, rotate() {},
        beginPath() {}, moveTo() {}, lineTo() {}, stroke() { rd.lines++; }, closePath() {}, setLineDash() {},
        strokeRect() {}, fillRect() {}, fillText() {}, strokeText() {}, arc() {}, fill() {},
    };
    const canvasMock = { style: {}, width: 0, height: 0, getContext() { return ctxMock; } };
    const docMock = { getElementById() { return canvasMock; }, title: '' };
    const winMock = { innerWidth: 874, innerHeight: 402, devicePixelRatio: 2, addEventListener() {},
        visualViewport: { offsetTop: 0, offsetLeft: 0, height: 402 } };
    let rNow = 1000, rafCb = null;
    const renderCtx = { window: winMock, document: docMock, performance: { now: () => rNow },
        requestAnimationFrame: (cb) => { rafCb = cb; return 1; }, Math, JSON, String, Number, parseFloat, isFinite, console };
    vm.createContext(renderCtx);
    vm.runInContext(rjs, renderCtx);
    const lineScene = { rotation: 90, targetFps: 60, loopHz: 60,
        ops: [{ t: 'line', x1: 0, y1: 0, x2: 10, y2: 10, c: '#ffffff', lw: 1 }] };
    rNow = 1000; renderCtx.window.__frame(lineScene);
    const firstClears = rd.clears;
    rNow = 1002; renderCtx.window.__frame(lineScene);     // <4 ms since last draw -> skip immediate
    const skipClears = rd.clears;
    rNow = 1008; renderCtx.window.__frame(lineScene);     // >=4 ms -> immediate draw again
    const thirdClears = rd.clears;
    rNow = 1012; rafCb(1012);                             // rAF within 4 ms -> skip draw, next rAF scheduled
    const rafSkipClears = rd.clears, rafScheduled = typeof rafCb === 'function';
    rNow = 1030; rafCb(1030);                             // rAF due -> draw latest scene and report title
    const rafDrawClears = rd.clears, rendererTitle = docMock.title;
    check('fixes19 renderer runtime: __frame draws immediately (latest overwrite), skips redraws <4ms, rAF loop continues and draws when due, title reports fps/dfps/tfps/seq/lhz/mode=webview',
        firstClears === 1 && skipClears === 1 && thirdClears === 2 && rafSkipClears === 2 &&
        rafScheduled && rafDrawClears === 3 && rd.lines === 3 &&
        /^rdy=1;fps=.*;dfps=.*;tfps=60;draw=.*;ops=1;rot=90;vw=874;vh=402;dpr=2;.*;seq=3;lhz=60;mode=webview;driver=rAF$/.test(rendererTitle),
        JSON.stringify({ firstClears, skipClears, thirdClears, rafSkipClears, rafDrawClears, rafScheduled, lines: rd.lines, title: rendererTitle }));
}

// 2. Run the ESP script in a mock script engine (pref/every/onPrefs/onSwitch/log/overlay/mem).
const tweakPath = path.join(root, 'source/tweaks/KnivesESP/tweak.js');
// Normalise CRLF so a Windows checkout with core.autocrlf=true compares equal to the generated JSON (LF).
const tweakCode = fs.readFileSync(tweakPath, 'utf8').replace(/\r\n/g, '\n');
let parsed = true;
try { new vm.Script(tweakCode); } catch (e) { parsed = false; console.log(String(e)); }
check('tweak.js parses', parsed, tweakCode.length + ' chars');

function makeSandbox(prefs, extra) {
    const draws = [], logs = [];
    let tickFn = null;
    const prefValues = prefs || {};
    const sandbox = {
        console, Date, Math, JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp,
        parseInt, parseFloat, isFinite, isNaN,
        pref: (k) => (Object.prototype.hasOwnProperty.call(prefValues, k) ? prefValues[k] : undefined),
        every: (sec, fn) => { tickFn = fn; sandbox._everySec = sec; return () => { tickFn = null; }; },
        onPrefs: (fn) => { sandbox._onPrefs = fn; },
        onSwitch: (fn) => { sandbox._onSwitch = fn; },
        log: (...a) => { logs.push(a.join(' ')); },
        overlay: {
            _shown: false,
            _captureMode: '',
            _captureMethod: '',
            _captureStatusExtra: null,
            _evalCalls: [],
            _evalReturn: true,
            show() { this._shown = true; return true; },
            hide() { this._shown = false; },
            reset() { this._shown = false; },
            shown() { return this._shown; },
            setCaptureProtection(mode) { this._captureMode = mode; },
            setCaptureProtectionMethod(method) { this._captureMethod = method; },
            orientation() { return { rotation: 90, source: 'device', deviceOrientation: 3, statusBarOrientation: 4, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402, maximumFramesPerSecond: 120 }; },
            title() { return 'rdy=1;fps=59.8;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
            draw(scene) { const s = typeof scene === 'string' ? JSON.parse(scene) : scene; draws.push(s); return true; },
            eval(js) { this._evalCalls.push(String(js)); return this._evalReturn !== false; },
            status() {
                const prot = this._captureMode.indexOf('保護') === 0;
                const base = { shown: this._shown, recording: false, captureProtection: this._captureMode || '通常（スクショ・録画に映る）',
                    captureProtected: false, captureSupported: false, captureDisabled: true,
                    captureMethod: prot ? 'none (auto fallback: normal rendering; choose experimental captureProtectionMethod)' : '',
                    captureCandidates: '', captureFirstResponder: false, captureFieldAlpha: 0, captureHierarchy: '',
                    captureFieldInfo: '', captureFieldMode: '', captureWindowLayerReparented: false,
                    visible: true, renderScale: 1,
                    native: { renderScale: 1, drawMs: 1.23, clearMs: 0.1, renderMs: 0.9, presentMs: 0.2, presentMode: 'mock', remoteCallsPerFrame: 1 } };
                return Object.assign(base, this._captureStatusExtra || {});
            },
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
    if (extra) Object.assign(sandbox, extra);
    vm.createContext(sandbox);
    vm.runInContext(tweakCode, sandbox, { filename: 'tweak.js' });
    return { sandbox, draws, logs, tick: () => tickFn && tickFn() };
}

const m = makeSandbox({ demo: true });
check('script registers a tick timer and shows the overlay', m.sandbox.overlay.shown() === true);
m.tick(); m.tick();
const defaultScene = m.draws[m.draws.length - 1];
const cfgDef = m.sandbox.espStatus().config;
check('showBones defaults to OFF (no bone polylines; entity-height box fallback + head marker from box top)',
    cfgDef.showBones === false && !defaultScene.ops.some(o => o.t === 'poly') &&
    defaultScene.ops.filter(o => o.t === 'circle').length === 8 &&
    defaultScene.ops.filter(o => o.t === 'circle').every(o => o.c.indexOf('rgba(255,59,48,') === 0) &&
    defaultScene.ops.filter(o => o.t === 'corners').every(box => {
        const hr = Math.max(2.2, Math.min(14, Math.min(box.h * 0.072, box.w * 0.42)));
        const cx = box.x + box.w / 2, cy = box.y + hr * 0.9;
        return defaultScene.ops.some(o => o.t === 'circle' && Math.abs(o.x - cx) < 0.01 && Math.abs(o.y - cy) < 0.01);
    }),
    JSON.stringify({ showBones: cfgDef.showBones, types: Array.from(new Set(defaultScene.ops.map(o => o.t))) }));
check('captureProtection defaults to visible (通常) and is sent to the native overlay',
    cfgDef.captureProtection === '通常（スクショ・録画に映る）' && m.sandbox.overlay._captureMode === '通常（スクショ・録画に映る）',
    JSON.stringify({ cfg: cfgDef.captureProtection, overlay: m.sandbox.overlay._captureMode }));
const capS = makeSandbox({ demo: true });
capS.tick(); capS.tick();
const drawsBeforeCap = capS.draws.length;
capS.sandbox.espSetConfig({ captureProtection: '保護（実験的・要実機確認）' });
capS.tick(); capS.tick();
const capSt = capS.sandbox.espStatus();
check('captureProtection=保護（実験的・要実機確認） auto method falls back to normal rendering (physical display priority) while forwarding diagnostics',
    capS.sandbox.overlay._captureMode === '保護（実験的・要実機確認）' &&
    capSt.capture && capSt.capture.protected === false && capSt.capture.supported === false && capSt.capture.disabled === true &&
    /auto fallback: normal rendering/.test(capSt.capture.method) &&
    capSt.capture.methodHint === '自動' && capSt.capture.firstResponder === false && capSt.capture.fieldAlpha === 0 &&
    capSt.capture.recording === false && capS.draws.length > drawsBeforeCap,
    JSON.stringify({ overlay: capS.sandbox.overlay._captureMode, capture: capSt.capture, draws: capS.draws.length }));
capS.sandbox.espSetConfig({ captureProtectionMethod: 'filters' });
capS.tick();
check('captureProtectionMethod override is forwarded to the native overlay (auto → auto, filters → filters)',
    capS.sandbox.overlay._captureMethod === 'filters' && capS.sandbox.espStatus().config.captureProtectionMethod === 'filters');
capS.sandbox.espSetConfig({ captureProtectionMethod: '自動' });
capS.tick();
check('captureProtectionMethod 自動 is sent as auto', capS.sandbox.overlay._captureMethod === 'auto');
// fixes16: captureProtectionMethod validation (unknown/aliases) and the expanded secure UITextField candidate matrix.
const capMethodForward = {};
for (const method of ['textfield', 'textfield_fr', 'textfield_key', 'textfield_reparent', 'textfield_root_reparent',
    'textfield_sublayer', 'textfield_subview', 'textfield_pixel', 'textfield_behind', 'textfield_multi', 'window_mask',
    'filters', 'all', 'window', 'layersecure']) {
    capS.sandbox.espSetConfig({ captureProtectionMethod: method });
    capS.tick();
    capMethodForward[method] = capS.sandbox.overlay._captureMethod === method && capS.sandbox.espStatus().config.captureProtectionMethod === method;
}
check('fixes16: all 15 captureProtectionMethod candidates are validated and forwarded to the native overlay',
    Object.keys(capMethodForward).length === 15 && Object.values(capMethodForward).every(Boolean),
    JSON.stringify(capMethodForward));
capS.sandbox.espSetConfig({ captureProtectionMethod: 'bogus-method' });
capS.tick();
check('fixes16: unknown captureProtectionMethod falls back to 自動 (auto) and is sent as auto',
    capS.sandbox.espStatus().config.captureProtectionMethod === '自動' && capS.sandbox.overlay._captureMethod === 'auto');
capS.sandbox.espSetConfig({ captureProtectionMethod: 'root_reparent' });
capS.tick();
check('fixes16: captureProtectionMethod aliases normalize (root_reparent -> textfield_root_reparent)',
    capS.sandbox.espStatus().config.captureProtectionMethod === 'textfield_root_reparent' && capS.sandbox.overlay._captureMethod === 'textfield_root_reparent');
capS.sandbox.espSetConfig({ captureProtectionMethod: '自動' });
capS.sandbox.espSetConfig({ captureProtection: '通常（スクショ・録画に映る）' });
capS.tick();
check('fixes16: switching captureProtection back to 通常 forwards the normal mode and keeps drawing',
    capS.sandbox.overlay._captureMode === '通常（スクショ・録画に映る）' && capS.draws.length > drawsBeforeCap);
const capDiag = makeSandbox({ demo: true });
capDiag.sandbox.espSetConfig({ captureProtection: '保護（実験的・要実機確認）', captureProtectionMethod: 'textfield_sublayer' });
capDiag.sandbox.overlay._captureStatusExtra = {
    captureProtection: '保護（実験的・要実機確認）', captureProtected: true, captureConfigured: true, captureVerified: false,
    captureSupported: true, captureDisabled: false, captureMethod: 'secureUITextField(...)+canvas.layer->fieldCanvas',
    captureMethodHint: 'textfield_sublayer', captureCandidates: '_UISecureWindow=none ...',
    captureFirstResponder: true, captureWindowKey: false, captureFieldAlpha: 1, captureFieldHidden: false,
    captureFieldFrame: '0,0,402,874', captureFieldCount: 1, captureFieldTextLen: 1, captureFieldInputViewEmpty: true,
    captureHierarchy: 'canvas.layer(0x1)->fieldCanvas(0x2 class=_UITextFieldCanvasView)',
    captureFieldInfo: 'secureUITextField(mode=textfield_sublayer ...)', captureFieldMode: 'textfield_sublayer',
    captureWindowLayerReparented: false, captureCanvasReparented: true, captureLayerReparentKind: 'canvas.layer->fieldCanvas',
    captureMask: '', captureMaskApplied: false, captureWindowSetter: '', captureLayerSetter: '', captureFilters: '',
    captureRestore: 'restore: ok=1 ...', captureNote: 'composition configured (not proof)',
};
capDiag.tick();
const capDiagSt = capDiag.sandbox.espStatus().capture;
check('fixes16: espStatus().capture forwards the full composition diagnostics (method, firstResponder, windowKey, frame/alpha/hidden/count, hierarchy, mask, restore, note)',
    capDiagSt.configured === true && capDiagSt.verified === false && capDiagSt.protected === true &&
    capDiagSt.methodHint === 'textfield_sublayer' && capDiagSt.configMethod === 'textfield_sublayer' &&
    capDiagSt.firstResponder === true && capDiagSt.windowKey === false && capDiagSt.fieldAlpha === 1 &&
    capDiagSt.fieldHidden === false && capDiagSt.fieldFrame === '0,0,402,874' && capDiagSt.fieldCount === 1 &&
    capDiagSt.fieldTextLen === 1 && capDiagSt.inputViewEmpty === true &&
    /fieldCanvas/.test(capDiagSt.hierarchy) && capDiagSt.fieldMode === 'textfield_sublayer' &&
    capDiagSt.canvasReparented === true && capDiagSt.windowLayerReparented === false &&
    capDiagSt.layerReparentKind === 'canvas.layer->fieldCanvas' && capDiagSt.maskApplied === false &&
    /restore: ok=1/.test(capDiagSt.restore) && /not proof/.test(capDiagSt.note) && /_UISecureWindow/.test(capDiagSt.candidates),
    JSON.stringify(capDiagSt));
// fixes17: JS recovery against a native driver that never ticked, plus exponential recovery backoff and driver diagnostics.
const driverDiag = makeSandbox({ demo: true });
driverDiag.sandbox.overlay._captureStatusExtra = {
    driver: 'timer', driverReason: 'timer 60 Hz (dedicated render queue; CADisplayLink probe does not stop the timer)',
    displayLinkValid: false, lastTickAgeMs: 12, fps: 59.8, drawFps: 59.5, ops: 40,
    displayLinkTicks: 0, displayLinkProbe: true, displayLinkSilentRecreates: 1, driverFallbackCount: 1,
    driverRunloop: 'SpringBoard-main(0x1)+NSRunLoopCommonModes(0x2)', lastLinkTickAgeMs: -1,
};
driverDiag.tick();
const drSt = driverDiag.sandbox.espStatus();
check('fixes17: espStatus().render forwards driver fallback diagnostics (driver=timer, probe, silentRecreates, fallbackCount, runloop, nativeStarted)',
    drSt.render.driver === 'timer' && drSt.render.driverFallbackCount === 1 && drSt.render.displayLinkProbe === true &&
    drSt.render.displayLinkSilentRecreates === 1 && drSt.render.displayLinkTicks === 0 &&
    drSt.render.driverRunloop.indexOf('SpringBoard-main') === 0 && drSt.render.nativeStarted === true &&
    drSt.render.lastTickAgeMs === 12 && drSt.render.lastLinkTickAgeMs === -1 &&
    /dedicated render queue/.test(drSt.render.driverReason), JSON.stringify(drSt.render));
check('fixes17 JS source: native-not-ticked state never counts as stale renderRotation; recoverOverlay has exponential cooldown/backoff',
    /function nativeTickedFromStatus\(os\)/.test(tweakCode) &&
    /if \(age < 0\) return !!\(fps > 0 \|\| dfps > 0\);/.test(tweakCode) &&
    /if \(ocs && ocs\.titleSeen && nativeTickedFromStatus\(ocs\) &&\s*typeof ocs\.renderRotation === 'number'/.test(tweakCode) &&
    !/ocs\.titleSeen && typeof ocs\.renderRotation === 'number'/.test(tweakCode) &&
    /var RECOVER_MAX_INTERVAL_MS = 15000;/.test(tweakCode) && /var RECOVER_STREAK_RESET_MS = 20000;/.test(tweakCode) &&
    /function recoverIntervalMs\(\)/.test(tweakCode) &&
    /if \(lastRecoverAt && now - lastRecoverAt < recoverIntervalMs\(\)\) return;/.test(tweakCode) &&
    /recoverStreak\+\+;/.test(tweakCode) &&
    /recoverStreak: recoverStreak, recoverBackoffMs: recoverIntervalMs\(\)/.test(tweakCode) &&
    /nativeStarted: !!recordInfo\.nativeStarted/.test(tweakCode));
// fixes18: async read loop + <=60Hz latest-scene publish (WebView Canvas default) diagnostics and source checks.
const wvDiag = makeSandbox({ demo: true });
wvDiag.sandbox.overlay._captureStatusExtra = {
    shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF',
    driverReason: 'WKWebView canvas requestAnimationFrame (60 fps cap; latest-scene coalesce)',
    fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 23, lastTickAgeMs: -1,
    pushes: 120, sends: 60, coalesced: 60, sceneSeq: 120, sentSeq: 120, pending: false, inFlight: true,
    send_timeouts: 0, last_scene_age_ms: 8.3, loopHz: 60, send_rtt_ms: 1.5, send_ewma_ms: 1.2,
    last_send_ms: 0.5, last_send_age_ms: 16.7, engine: 'latest-scene-coalesce', htmlMode: 'default',
};
wvDiag.tick();
const wvSt = wvDiag.sandbox.espStatus();
check('fixes18: espStatus().render/draw exposes WebView Canvas mode/driver + latest-scene coalesce/async diagnostics',
    wvSt.render.mode === 'webview' && wvSt.render.driver === 'rAF' && wvSt.render.engine === 'latest-scene-coalesce' &&
    wvSt.render.pushes === 120 && wvSt.render.sends === 60 && wvSt.render.coalesced === 60 &&
    wvSt.render.sceneSeq === 120 && wvSt.render.sentSeq === 120 && wvSt.render.inFlight === true &&
    wvSt.render.pending === false && Math.abs(wvSt.render.lastSceneAgeMs - 8.3) < 1e-6 &&
    wvSt.render.loopHz === 60 && wvSt.render.sendRttMs === 1.5 && wvSt.render.sendEwmaMs === 1.2 &&
    wvSt.render.lastSendMs === 0.5 && Math.abs(wvSt.render.lastSendAgeMs - 16.7) < 1e-6 &&
    wvSt.render.nativeStarted === true && Math.abs(wvSt.render.fps - 59.8) < 1e-6 &&
    Math.abs(wvSt.render.drawFps - 59.5) < 1e-6 && wvSt.render.targetFps === 60 &&
    wvSt.draw.publishMaxHz === 60 && wvSt.draw.builtScenes === 1 && wvSt.draw.publishedScenes === 1 &&
    wvSt.draw.publishCoalesced === 0 && wvSt.draw.lastPublishAgeMs >= 0,
    JSON.stringify({ render: wvSt.render, draw: wvSt.draw }));
check('fixes18 JS source: updateHz default 60, read loop separate from <=60Hz latest-scene publish, coalesce counters, Canvas renderFps cap 60',
    /maxEntities: 24, maxDistance: 500, distanceTopN: 5, updateHz: 60, renderFps: '60'/.test(tweakCode) &&
    /var CANVAS_PUBLISH_MAX_HZ = 60;/.test(tweakCode) && /var CANVAS_PUBLISH_MIN_MS = 0;/.test(tweakCode) &&
    /var publishPendingScene = null, publishPendingKey = '', publishPendingAt = 0, lastPublishAt = 0;/.test(tweakCode) &&
    /var publishIntervalMs = CANVAS_PUBLISH_MIN_MS;/.test(tweakCode) &&
    /var publishDue = !lastPublishAt \|\| \(now - lastPublishAt\) >= publishIntervalMs;/.test(tweakCode) &&
    /publishPendingScene = scene;\s*publishPendingKey = sceneKey;\s*publishPendingAt = now;\s*builtScenes\+\+;/.test(tweakCode) &&
    /if \(!publishDue\) \{\s*publishCoalesced\+\+;/.test(tweakCode) &&
    /var scene = \{ rotation: rotationState\.rot, ops: ops, targetFps: resolveRenderFps\(\), loopHz: Math\.round\(loopFps \* 10\) \/ 10 \};/.test(tweakCode) &&
    /var sceneKey = JSON\.stringify\(\{ rotation: scene\.rotation, ops: ops, targetFps: scene\.targetFps \}\);/.test(tweakCode) &&
    /if \(maxFps > 60\) maxFps = 60;/.test(tweakCode) &&
    /publishedScenes\+\+;/.test(tweakCode) &&
    /recordInfo\.pushes = \(typeof os\.pushes === 'number'\) \? os\.pushes : 0;/.test(tweakCode) &&
    /recordInfo\.coalesced = \(typeof os\.coalesced === 'number'\) \? os\.coalesced : 0;/.test(tweakCode) &&
    /pushes: recordInfo\.pushes \|\| 0, sends: recordInfo\.sends \|\| 0, evalSceneSends: recordInfo\.evalSceneSends \|\| 0, coalesced: recordInfo\.coalesced \|\| 0,/.test(tweakCode) &&
    /publishMaxHz: CANVAS_PUBLISH_MAX_HZ, publishIntervalMs: CANVAS_PUBLISH_MIN_MS,/.test(tweakCode));
// fixes19: WebView scene publishing must not depend on the completion-gated overlay.draw of old fixes18 native.
// Old webview (no sendEngine) -> overlay.eval('window.__frame(...)'); new native (sendEngine=latest-60hz-nil-completion)
// -> overlay.draw (non-blocking); overlay.draw failure -> overlay.eval fallback; unknown renderer probes overlay.status.
const evOld = makeSandbox({ demo: true });
evOld.sandbox.overlay._captureStatusExtra = { shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF',
    titleSeen: true, fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40, lastTickAgeMs: -1, renderRotation: 90 };
evOld.tick();
check('fixes19 JS: old fixes18 webview status (no sendEngine) sends the newest scene via overlay.eval(window.__frame(...)) (hotfix route, no completion-gated overlay.draw)',
    evOld.sandbox.overlay._evalCalls.length === 1 && /^window\.__frame\(\{/.test(evOld.sandbox.overlay._evalCalls[0]) &&
    /"loopHz":/.test(evOld.sandbox.overlay._evalCalls[0]) && evOld.draws.length === 0,
    JSON.stringify({ evals: evOld.sandbox.overlay._evalCalls.length, draws: evOld.draws.length }));
evOld.sandbox.overlay._evalReturn = false;
evOld.tick();
check('fixes19 JS: when overlay.eval fails on webview, publish falls back to overlay.draw',
    evOld.sandbox.overlay._evalCalls.length === 2 && evOld.draws.length === 1,
    JSON.stringify({ evals: evOld.sandbox.overlay._evalCalls.length, draws: evOld.draws.length }));
const evNew = makeSandbox({ demo: true });
evNew.sandbox.overlay._captureStatusExtra = { shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF',
    engine: 'latest-scene-coalesce', sendEngine: 'latest-60hz-nil-completion', scheduled: false, delayedSends: 2,
    titleSeen: true, fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40, lastTickAgeMs: -1, renderRotation: 90 };
evNew.tick();
const evNewSt = evNew.sandbox.espStatus();
check('fixes19 JS: WebView uses overlay.eval direct (completionHandler:nil, latency hotfix) even with new sendEngine=latest-60hz-nil-completion; overlay.draw stays fallback and diagnostics expose sendEngine/scheduled/delayedSends',
    evNew.draws.length === 0 && evNew.sandbox.overlay._evalCalls.length === 1 &&
    /^window\.__frame\(\{/.test(evNew.sandbox.overlay._evalCalls[0]) &&
    evNewSt.render.sendEngine === 'latest-60hz-nil-completion' && evNewSt.render.scheduled === false &&
    evNewSt.render.delayedSends === 2 && evNewSt.render.inFlight === false,
    JSON.stringify({ draws: evNew.draws.length, evals: evNew.sandbox.overlay._evalCalls.length, render: evNewSt.render }));
const evFb = makeSandbox({ demo: true });
evFb.sandbox.overlay._captureStatusExtra = { shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF',
    sendEngine: 'latest-60hz-nil-completion', titleSeen: true, fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40,
    lastTickAgeMs: -1, renderRotation: 90 };
evFb.sandbox.overlay._evalReturn = false;
evFb.tick();
check('fixes19 JS: overlay.eval failure on webview falls back to overlay.draw and does not count as a draw failure',
    evFb.sandbox.overlay._evalCalls.length === 1 && evFb.draws.length === 1 && evFb.sandbox.espStatus().draw.failStreak === 0 &&
    evFb.sandbox.espStatus().draw.recoverCount === 0,
    JSON.stringify({ evals: evFb.sandbox.overlay._evalCalls.length, draws: evFb.draws.length, draw: evFb.sandbox.espStatus().draw }));
const evProbe = makeSandbox({ demo: true });
evProbe.sandbox.overlay._captureStatusExtra = { shown: true, mode: 'webview', renderer: 'webview', sendEngine: 'latest-60hz-nil-completion' };
const probed = vm.runInContext('recordInfo.renderer = ""; recordInfo.mode = ""; recordInfo.sendEngine = ""; isWebviewRenderer();', evProbe.sandbox);
check('fixes19 JS: renderer detection falls back to overlay.status() when recordInfo.renderer is still empty at startup',
    probed === true && evProbe.sandbox.recordInfo.renderer === 'webview' &&
    evProbe.sandbox.recordInfo.sendEngine === 'latest-60hz-nil-completion',
    JSON.stringify({ probed: probed, renderer: evProbe.sandbox.recordInfo.renderer, sendEngine: evProbe.sandbox.recordInfo.sendEngine }));
check('fixes19 JS source: publishSceneToOverlay integrates overlay.eval direct route (old webview / draw failure) and non-blocking overlay.draw (new native) with robust renderer detection',
    /function isWebviewRenderer\(\)/.test(tweakCode) && /function publishSceneToOverlay\(scene\)/.test(tweakCode) &&
    /if \(recordInfo\.renderer === 'webview' \|\| recordInfo\.mode === 'webview'\) return true;/.test(tweakCode) &&
    /var st = \(typeof overlay\.status === 'function'\) \? overlay\.status\(\) : null;/.test(tweakCode) &&
    /if \(typeof st\.sendEngine === 'string'\) recordInfo\.sendEngine = st\.sendEngine;/.test(tweakCode) &&
    /if \(webview && evalAvailable\) \{/.test(tweakCode) &&
    /overlay\.eval\('window\.__frame\(' \+ json \+ '\);'\)/.test(tweakCode) &&
    /var json = \(sceneJsonCache && sceneJsonCache\.scene === scene && sceneJsonCache\.json\) \? sceneJsonCache\.json : JSON\.stringify\(scene\)/.test(tweakCode) &&
    // one JSON.stringify per tick: sceneKey JSON is reused for the WebView eval payload (loopHz appended)
    /sceneKey\.slice\(0, -1\) \+ ',"loopHz":' \+ scene\.loopHz \+ '\}'/.test(tweakCode) &&
    !/JSON\.stringify\(scene\) \+ '\);'/.test(tweakCode) &&
    /if \(!ok && webview && evalAvailable\)/.test(tweakCode) &&
    /var ok = publishSceneToOverlay\(pubScene\);/.test(tweakCode) &&
    /recordInfo\.sendEngine = os\.sendEngine \|\| '';/.test(tweakCode) &&
    /engine: recordInfo\.engine \|\| '', sendEngine: recordInfo\.sendEngine \|\| ''/.test(tweakCode));
// fixes19: speed/camera prediction unit tests (run inside the tweak.js VM context with synthetic cameras/entities).
const predS = makeSandbox({ demo: true });
const predRun = (code) => vm.runInContext(code, predS.sandbox);
const predRot = predRun(`(function(){
    var w = [0.05, -0.12, 0.08];
    var R = expSO3(w), back = mat3Log(R), R2 = expSO3(back);
    var maxd = 0; for (var i = 0; i < 9; i++) { var d = Math.abs(R[i] - R2[i]); if (d > maxd) maxd = d; }
    var n0 = Math.sqrt(R[0]*R[0] + R[3]*R[3] + R[6]*R[6]);
    var n1 = Math.sqrt(R[1]*R[1] + R[4]*R[4] + R[7]*R[7]);
    var n2 = Math.sqrt(R[2]*R[2] + R[5]*R[5] + R[8]*R[8]);
    return { maxd: maxd, w: back, norms: [n0, n1, n2] };
})()`);
check('fixes19 prediction math: SO(3) log/exp round-trip and orthonormal matrix columns',
    predRot.maxd < 1e-9 && Math.abs(predRot.w[0] - 0.05) < 1e-9 && Math.abs(predRot.w[1] + 0.12) < 1e-9 &&
    Math.abs(predRot.w[2] - 0.08) < 1e-9 && predRot.norms.every((n) => Math.abs(n - 1) < 1e-9),
    JSON.stringify(predRot));
const predCam = predRun(`(function(){
    BASE = 1;
    cfg.predictionMs = 35;
    var baseM = [1,0,0,0,1,0,0,0,1,0,0,0];
    var R0 = [1,0,0,0,1,0,0,0,1];
    var R1 = expSO3([0, 0.0261799, 0]);
    resetCameraPrediction('test', 0);
    cam = { valid: true, w: 400, h: 800, fov: 60, ox: 0, oy: 0, oz: 0, m: camMFromMat3(R0, baseM), flag430: 0 };
    updateCameraPrediction(1000);
    cam.ox = 0.1; cam.m = camMFromMat3(R1, baseM);
    updateCameraPrediction(1016.6667);
    var raw = w2sRaw(0, 0, -10), pr = w2s(0, 0, -10);
    var lp = mat3Log(mat3FromCamM(camPred.m));
    var col0 = Math.sqrt(camPred.m[0]*camPred.m[0] + camPred.m[1]*camPred.m[1] + camPred.m[2]*camPred.m[2]);
    return { active: camPred.active, ox: camPred.ox, rawX: cam.ox, v: camPredState.velO[0],
        originSpeed: camPred.originSpeed, angSpeed: camPred.angularSpeed, yaw: lp[1],
        rawU: raw.u, predU: pr.u, col0: col0 };
})()`);
check('fixes19 camera prediction: constant origin velocity (6 m/s) and yaw rate (pi/2 rad/s) produce predicted origin O+v*lead, predicted rotation exp(w*lead)*R and w2s uses it while raw/w2sRaw stays raw',
    predCam.active === true && Math.abs(predCam.rawX - 0.1) < 1e-9 &&
    Math.abs(predCam.ox - 0.31) < 1e-4 && Math.abs(predCam.v - 6) < 1e-4 &&
    Math.abs(predCam.originSpeed - 6) < 1e-4 && Math.abs(predCam.angSpeed - Math.PI / 2) < 1e-4 &&
    Math.abs(predCam.yaw - (0.0261799 + (Math.PI / 2) * 0.035)) < 1e-3 &&
    Math.abs(predCam.col0 - 1) < 1e-6 && Math.abs(predCam.predU - predCam.rawU) > 0.01,
    JSON.stringify(predCam));
const predAll = predRun(`(function(){
    var baseM = [1,0,0,0,1,0,0,0,1,0,0,0], R0 = [1,0,0,0,1,0,0,0,1];
    cfg.predictionMs = 35; BASE = 1;
    // angular speed clamp 12 rad/s + lead angle clamp 0.45 rad at predictionMs=80
    resetCameraPrediction('clamp', 0);
    cam = { valid: true, w: 400, h: 800, fov: 60, ox: 0, oy: 0, oz: 0, m: camMFromMat3(R0, baseM), flag430: 0 };
    updateCameraPrediction(2000);
    cam.m = camMFromMat3(expSO3([0, 0.3333, 0]), baseM); cfg.predictionMs = 80;
    updateCameraPrediction(2016.6667);
    var clampAngSpeed = camPred.angularSpeed;
    var clampYaw = mat3Log(mat3FromCamM(camPred.m))[1];
    // origin speed clamp 40 m/s (45 m/s below jump speed 50)
    cfg.predictionMs = 35; resetCameraPrediction('oc', 0);
    cam.ox = 0; cam.m = camMFromMat3(R0, baseM); updateCameraPrediction(2100);
    cam.ox = 0.75; updateCameraPrediction(2116.6667);
    var oClamp = camPredState.velO[0];
    // stop decay
    resetCameraPrediction('stop', 0);
    cam.ox = 0; cam.m = camMFromMat3(R0, baseM); updateCameraPrediction(3000);
    for (var k = 1; k <= 4; k++) { cam.ox = 0.05 * k; updateCameraPrediction(3000 + 16.6667 * k); }
    var camMovingV = camPredState.velO[0];
    for (var q = 1; q <= 10; q++) updateCameraPrediction(3000 + 66.6668 + 16.6667 * q);
    var camStopped = { v: camPredState.velO[0], speed: camPred.originSpeed, active: camPred.active };
    // teleport reset + resume after 2 samples
    resetCameraPrediction('t', 0);
    cam.ox = 0; cam.m = camMFromMat3(R0, baseM); updateCameraPrediction(4000);
    cam.ox = 0.1; updateCameraPrediction(4016.6667);
    var preTpActive = camPred.active;
    var beforeRst = camPredState.originResets;
    cam.ox = 30; updateCameraPrediction(4033.3334);
    var tp = { active: camPred.active, resets: camPredState.originResets - beforeRst,
        v: camPredState.velO[0], reason: camPredState.lastResetReason };
    cam.ox = 30.1; updateCameraPrediction(4050.0001);
    cam.ox = 30.2; updateCameraPrediction(4066.6668);
    var resumed = { active: camPred.active, v: camPredState.velO[0] };
    // flag430=1 resets prediction
    var rc0 = camPredState.resetCount;
    cam.flag430 = 1; updateCameraPrediction(4083.3335);
    var flag = { active: camPred.active, valid: camPred.valid,
        rc: camPredState.resetCount - rc0, reason: camPredState.lastResetReason };
    cam.flag430 = 0;
    // predictionMs=0 disables
    cfg.predictionMs = 0; cam.ox = 40; cam.m = camMFromMat3(R0, baseM); updateCameraPrediction(5000);
    var offCam = { active: camPred.active, valid: camPred.valid, reason: camPredState.lastResetReason };
    var rawP = w2sRaw(40, 0, -10), predOff = w2s(40, 0, -10);
    // entity velocity: constant 6 m/s, predWorld=world+vel*lead; only when allowPred and fresh
    cfg.predictionMs = 35;
    predictionStats.entityResetCount = 0;
    var rec = { hasWorld: false, world: null, worldAt: 0, vel: [0,0,0], velValid: false };
    updateEntityVelocity(rec, [0,0,0], 1000);
    updateEntityVelocity(rec, [0.1,0,0], 1016.6667);
    updateEntityVelocity(rec, [0.2,0,0], 1033.3334);
    var e1 = { vel: rec.vel.slice(), valid: rec.velValid };
    var pw = predictEntityWorld(rec, 1033.3334, true);
    var ePred = { x: pw[0], active: rec.predActive };
    predictEntityWorld(rec, 1033.3334, false); var eFarActive = rec.predActive;
    predictEntityWorld(rec, 1400, true); var eStaleActive = rec.predActive;
    predictEntityWorld(rec, 1033.3334, true);
    // teleport resets velocity and prediction
    var rst0 = predictionStats.entityResetCount;
    updateEntityVelocity(rec, [30,0,0], 1050);
    var eTp = { valid: rec.velValid, v: rec.vel[0], resets: predictionStats.entityResetCount - rst0 };
    predictEntityWorld(rec, 1050, true); var eTpActive = rec.predActive;
    // stop decay -> velocity zero, not predicted
    updateEntityVelocity(rec, [30.005,0,0], 1066.6667);
    updateEntityVelocity(rec, [30.005,0,0], 1083.3334);
    var eStop = { vel: rec.vel.slice(), valid: rec.velValid };
    predictEntityWorld(rec, 1083.3334, true); var eStopActive = rec.predActive;
    // entity max speed clamp 30 m/s (35 m/s below teleport threshold 40)
    var recV = { hasWorld: false, world: null, worldAt: 0, vel: [0,0,0], velValid: false };
    updateEntityVelocity(recV, [0,0,0], 1000);
    updateEntityVelocity(recV, [0.5833,0,0], 1016.6667);
    var eSpeedClamp = recV.vel[0];
    // entity max displacement clamp 3 m
    var recC = { hasWorld: true, world: [0,0,0], worldAt: 1000, vel: [100,0,0], velValid: true };
    var pc = predictEntityWorld(recC, 1000, true);
    var eOffRec = recC;
    cfg.predictionMs = 0;
    var offRec = predictEntityWorld(eOffRec, 1000, true);
    var eOff = { active: recC.predActive, x: offRec[0] };
    cfg.predictionMs = 35;
    return { clampAngSpeed, clampYaw, oClamp, camMovingV, camStopped, preTpActive, tp, resumed, flag,
        offCam, wSame: (rawP.u === predOff.u && rawP.v === predOff.v), e1, ePred, eFarActive, eStaleActive,
        eTp, eTpActive, eStop, eStopActive, eSpeedClamp, moveClamp: pc[0], eOff };
})()`);
check('fixes19 camera prediction: angular speed clamp 12 rad/s + lead angle clamp 0.45 rad, origin speed clamp 40 m/s, stop decay to zero',
    Math.abs(predAll.clampAngSpeed - 12) < 1e-4 && Math.abs(predAll.clampYaw - (0.3333 + 0.45)) < 1e-3 &&
    Math.abs(predAll.oClamp - 40) < 1e-4 && predAll.camMovingV > 2 && predAll.camStopped.v === 0 &&
    predAll.camStopped.speed === 0 && predAll.camStopped.active === true,
    JSON.stringify({ angW: predAll.clampAngSpeed, yaw: predAll.clampYaw, oClamp: predAll.oClamp, moving: predAll.camMovingV, stopped: predAll.camStopped }));
check('fixes19 camera prediction: origin teleport resets (no extrapolation on jump tick, resumes on fresh samples), flag430=1 resets, predictionMs=0 disables and w2s falls back to raw',
    predAll.preTpActive === true && predAll.tp.active === false && predAll.tp.resets === 1 && predAll.tp.v === 0 &&
    predAll.tp.reason === 'origin jump' && predAll.resumed.active === true && Math.abs(predAll.resumed.v - 6) < 1e-4 &&
    predAll.flag.active === false && predAll.flag.valid === false && predAll.flag.rc === 1 &&
    predAll.flag.reason.indexOf('flag430=1') >= 0 && predAll.offCam.active === false && predAll.offCam.valid === false &&
    predAll.offCam.reason === 'prediction off' && predAll.wSame === true,
    JSON.stringify({ tp: predAll.tp, resumed: predAll.resumed, flag: predAll.flag, offCam: predAll.offCam, wSame: predAll.wSame }));
check('fixes19 entity prediction: constant-velocity EMA gives predWorld=world+vel*lead, only for allowed (on-screen/near) fresh targets; far/offscreen/stale are off; teleport resets; stop decays to zero; speed 30 m/s and move 3 m clamped; predictionMs=0 off',
    Math.abs(predAll.e1.vel[0] - 6) < 1e-4 && predAll.e1.valid === true &&
    Math.abs(predAll.ePred.x - (0.2 + 6 * 0.035)) < 1e-4 && predAll.ePred.active === true &&
    predAll.eFarActive === false && predAll.eStaleActive === false &&
    predAll.eTp.valid === false && predAll.eTp.v === 0 && predAll.eTp.resets === 1 && predAll.eTpActive === false &&
    predAll.eStop.vel.every((v) => v === 0) && predAll.eStop.valid === false && predAll.eStopActive === false &&
    Math.abs(predAll.eSpeedClamp - 30) < 1e-4 && Math.abs(predAll.moveClamp - 3) < 1e-9 &&
    predAll.eOff.active === false && predAll.eOff.x === 0,
    JSON.stringify({ e1: predAll.e1, pred: predAll.ePred, far: predAll.eFarActive, stale: predAll.eStaleActive, tp: predAll.eTp, stop: predAll.eStop, spd: predAll.eSpeedClamp, move: predAll.moveClamp, off: predAll.eOff }));
const predCfgS = makeSandbox({ demo: true, predictionMs: 35 });
predCfgS.sandbox.espSetConfig({ predictionMs: 999 });
const predCfgMax = predCfgS.sandbox.espStatus();
predCfgS.sandbox.espSetConfig({ predictionMs: 0 });
const predCfgOff = predCfgS.sandbox.espStatus();
predCfgS.sandbox.espSetConfig({ predictionMs: 35 });
const predCfgOn = predCfgS.sandbox.espStatus();
check('fixes19 prediction config/status: predictionMs default 35, clamped 0..80, 0 disables (predictEnabled=false in status/render/draw), diagnostics expose predictMs/predictEnabled/prediction/cam.predicted',
    predCfgMax.config.predictionMs === 80 && predCfgMax.predictMs === 80 && predCfgMax.predictEnabled === true &&
    predCfgOff.config.predictionMs === 0 && predCfgOff.predictMs === 0 && predCfgOff.predictEnabled === false &&
    predCfgOff.render.predictMs === 0 && predCfgOff.render.predictEnabled === false && predCfgOff.draw.predictEnabled === false &&
    predCfgOff.prediction.enabled === false && predCfgOff.prediction.cameraPredicted === false &&
    predCfgOn.config.predictionMs === 35 && predCfgOn.predictEnabled === true && predCfgOn.prediction.ms === 35 &&
    typeof predCfgOn.prediction.camOriginSpeed === 'number' && typeof predCfgOn.prediction.camAngularSpeed === 'number' &&
    typeof predCfgOn.prediction.entityPredicted === 'number' && 'maxOriginSpeed' in predCfgOn.prediction &&
    'maxAngularSpeed' in predCfgOn.prediction && 'maxLeadAngle' in predCfgOn.prediction &&
    'cameraPredicted' in predCfgOn.prediction && predCfgOn.render.predictMs === 35 && predCfgOn.render.predictEnabled === true &&
    predCfgOn.draw.predictMs === 35 && predCfgOn.draw.predictEnabled === true,
    JSON.stringify({ max: predCfgMax.predictMs, maxCfg: predCfgMax.config.predictionMs, maxEn: predCfgMax.predictEnabled,
        offCfg: predCfgOff.config.predictionMs, offEn: predCfgOff.predictEnabled, offRender: predCfgOff.render.predictEnabled,
        offDraw: predCfgOff.draw.predictEnabled, offPred: predCfgOff.prediction.enabled, onCfg: predCfgOn.config.predictionMs,
        onEn: predCfgOn.predictEnabled, onRender: predCfgOn.render.predictEnabled, onDraw: predCfgOn.draw.predictEnabled,
        onRms: predCfgOn.prediction.ms, on: predCfgOn.prediction }));
check('fixes19 prediction/latency source: worldStride onScreen or dist<80 = 1 (far only thinned), prediction resets on flag430/invalid/space/self changes, buildEntityVisual uses predicted world, 5s log includes pred/camPred/camO/camW',
    /if \(rec\.onScreen \|\| \(rec\.dist > 0 && rec\.dist < 80\)\) worldStride = 1;/.test(tweakCode) &&
    /else if \(rec\.dist > 150 && !rec\.onScreen\) worldStride \*= 2;/.test(tweakCode) &&
    /resetCameraPrediction\('camera identity state \(flag430=1\)', now\)/.test(tweakCode) &&
    /resetCameraPrediction\('space pointer changed', now\)/.test(tweakCode) &&
    /resetCameraPrediction\('self pointer changed', now\)/.test(tweakCode) &&
    /var baseW = \(rec\.predActive && rec\.predWorld\) \? rec\.predWorld : rec\.world;/.test(tweakCode) &&
    /boneWorld\(rec\.rot, baseW, loc\)/.test(tweakCode) &&
    /var PRED_MAX_ANG_SPEED = 12\.0;/.test(tweakCode) && /var PRED_MAX_LEAD_ANGLE = 0\.45;/.test(tweakCode) &&
    /' pred=' \+ cfg\.predictionMs \+ 'ms\/ent='/.test(tweakCode) &&
    /function updateEntityVelocity\(rec, pos, now\)/.test(tweakCode) &&
    /function predictEntityWorld\(rec, now, allowPred\)/.test(tweakCode) &&
    /function updateCameraPrediction\(now\)/.test(tweakCode) &&
    /c\.predictionMs = clamp\(Math\.round\(pnum\('predictionMs', CONFIG_DEFAULTS\.predictionMs\)\), 0, 80\);/.test(tweakCode));
const mRenderSt = m.sandbox.espStatus();
check('espStatus exposes native render breakdown + scale and JS build timing; diag includes headReadsAvg/headOnlyMode',
    mRenderSt.render.native && mRenderSt.render.native.drawMs === 1.23 && mRenderSt.render.native.renderMs === 0.9 &&
    mRenderSt.render.native.presentMs === 0.2 && mRenderSt.render.native.presentMode === 'mock' &&
    mRenderSt.render.renderScale === 1 && typeof mRenderSt.render.jsBuildMs === 'number' &&
    typeof mRenderSt.diag.headReadsAvg === 'number' && mRenderSt.diag.headOnlyMode === true);
m.sandbox.espSetConfig({ showBones: true });
m.tick(); m.tick();
const scene = m.draws[m.draws.length - 1];
check('demo scene is drawn', !!scene && Array.isArray(scene.ops));
check('default rotation 90 (landscape-left)', scene.rotation === 90);
const types = new Set(scene.ops.map(o => o.t));
check('demo scene draws corner boxes, bone lines, HP bars, snap lines, text and default red head circles',
    ['corners', 'poly', 'rect', 'line', 'text', 'circle'].every(t => types.has(t)), Array.from(types).join(','));
const texts = scene.ops.filter(o => o.t === 'text').map(o => o.s);
const statsOp = scene.ops.find(o => o.t === 'text' && /^8 players\s+60fps/.test(o.s));
check('top stats is one small line with players + fps + breakdown team/enemy/bot',
    !!statsOp && statsOp.s === '8 players  60fps | team 2 | enemy 5 | bot 1' && statsOp.size === 10 && statsOp.align === 'left' && statsOp.x === 8 && statsOp.y === 12 &&
    scene.ops.some(o => o.t === 'rect' && o.fill === true && o.c === 'rgba(0,0,0,0.38)' && o.x === 3 && o.y === 2 && o.h === 16 && o.w >= 150),
    JSON.stringify(statsOp));
check('old second centre stats line is gone (exactly one stats op)',
    !texts.includes('team 2 | enemy 5 | bot 1') && scene.ops.filter(o => o.t === 'text' && /players\s+\d+fps/.test(o.s)).length === 1);
check('progress line at the screen edge', texts.some(s => s.indexOf('ESP: demo data') === 0 && s.indexOf('avatars 9 (team 2, enemy 5, bot 1)') > 0));
check('scene JSON stays under the 64 KiB overlay cap', JSON.stringify(scene).length < 65536, JSON.stringify(scene).length + ' bytes');
check('names and distances are off by default', !texts.some(s => /^Ally|^Enemy|^\d+m$/.test(s)));
const cfg0 = m.sandbox.espStatus().config;
check('v1.0.5/fixes18 defaults: updateHz 60 (Canvas read loop), botColor #FF2D95, palette without teammate green',
    cfg0.updateHz === 60 && cfg0.botColor === '#FF2D95' && cfg0.palette.indexOf('#30D158') < 0 && cfg0.palette.indexOf('#5AC8FA') >= 0,
    JSON.stringify({ hz: cfg0.updateHz, bot: cfg0.botColor, palette: cfg0.palette }));
const demoCorners = scene.ops.filter(o => o.t === 'corners');
const demoBots = demoCorners.filter(o => Array.isArray(o.dash));
const demoTeam = demoCorners.filter(o => !o.dash && typeof o.c === 'string' && o.c.indexOf('rgba(48,209,88,') === 0);
check('demo colours: bots dashed pink (#FF2D95, dash [4,3], translucent <=0.80), teammates green',
    demoBots.length === 1 && demoBots.every(o => o.c.indexOf('rgba(255,45,149,') === 0 && o.dash[0] === 4 && o.dash[1] === 3 && parseFloat(o.c.split(',')[3]) <= 0.80) &&
    demoTeam.length === 2, JSON.stringify(demoCorners.map(o => ({ d: !!o.dash, c: o.c }))));
const demoSnap = scene.ops.filter(o => o.t === 'line');
const demoPoly = scene.ops.filter(o => o.t === 'poly');
check('demo v1.1.26 style: corners lw 0.70-1.05 len 4.5-12, snap 1.0pt alpha<=0.28, bones 3 polylines/entity alpha 0.82*alpha and lw 0.55-0.95pt',
    demoCorners.length === 8 && demoCorners.every(o => o.lw >= 0.70 && o.lw <= 1.05 && o.len >= 4.5 && o.len <= 12) &&
    demoSnap.length === 8 && demoSnap.every(o => o.lw === 1.0 && parseFloat(o.c.split(',')[3]) <= 0.28) &&
    demoSnap.filter(o => Array.isArray(o.dash) && o.dash[0] === 4 && o.dash[1] === 3).length === 1 &&
    demoPoly.length === 8 * 3 && demoPoly.every(o => o.lw >= 0.55 && o.lw <= 0.95 && parseFloat(o.c.split(',')[3]) <= 0.82) &&
    demoPoly.filter(o => o.pts.length === 14).length === 8 * 2 && demoPoly.every(o => o.pts.length === 6 || o.pts.length === 14) &&
    !demoPoly.some(o => Array.isArray(o.dash)) &&
    demoPoly.some(o => parseFloat(o.c.split(',')[3]) >= 0.75),
    JSON.stringify({ corner: demoCorners[0], snap: demoSnap[0], poly: demoPoly[0] }));
// v1.1.25: snaplineWidth is independent (only snapline lw changes) and clamps 0.25..10; endpoint is head side/top.
const swFixedMs = 1767225600000;
class SwFixedDate extends Date { constructor(...a) { super(...(a.length ? a : [swFixedMs])); } static now() { return swFixedMs; } }
const swM = makeSandbox({ demo: true }, { Date: SwFixedDate }); swM.sandbox.espSetConfig({ showBones: true }); swM.tick();
const snapSceneA = swM.draws[swM.draws.length - 1];
const snapPart = (sc) => ({
    snap: sc.ops.filter(o => o.t === 'line').map(o => o.lw),
    corners: sc.ops.filter(o => o.t === 'corners').map(o => o.lw),
    poly: sc.ops.filter(o => o.t === 'poly').map(o => o.lw),
    circles: sc.ops.filter(o => o.t === 'circle').map(o => o.lw)
});
const swA = snapPart(snapSceneA);
swM.sandbox.espSetConfig({ snaplineWidth: 4.25 }); swM.tick();
const swB = snapPart(swM.draws[swM.draws.length - 1]);
const swCfg = swM.sandbox.espStatus().config;
check('snaplineWidth default 1.0 / config / espSetConfig: changing snaplineWidth changes ONLY snapline lw (box/bone/head circle lw unchanged)',
    swA.snap.length > 0 && swA.snap.every(l => l === 1.0) && swCfg.snaplineWidth === 4.25 &&
    swB.snap.length === swA.snap.length && swB.snap.every(l => l === 4.25) &&
    JSON.stringify(swB.corners) === JSON.stringify(swA.corners) &&
    JSON.stringify(swB.poly) === JSON.stringify(swA.poly) &&
    JSON.stringify(swB.circles) === JSON.stringify(swA.circles),
    JSON.stringify({ defaultSnap: swA.snap[0], newSnap: swB.snap[0], cornersSame: JSON.stringify(swB.corners) === JSON.stringify(swA.corners), polySame: JSON.stringify(swB.poly) === JSON.stringify(swA.poly), circlesSame: JSON.stringify(swB.circles) === JSON.stringify(swA.circles) }));
swM.sandbox.espSetConfig({ lineWidth: 2.0, snaplineWidth: 4.25 }); swM.tick();
const swD = snapPart(swM.draws[swM.draws.length - 1]);
check('lineWidth changes box/bone/head circle lw but NOT snapline lw (snaplineWidth stays 4.25); reverse independence holds',
    swD.snap.every(l => l === 4.25) &&
    swD.corners.some(l => l !== swA.corners[0]) && swD.poly.some(l => l !== swA.poly[0]) &&
    swD.circles.some(l => l !== swA.circles[0]),
    JSON.stringify({ snap: swD.snap[0], cornerA: swA.corners[0], cornerD: swD.corners[0], polyD: swD.poly[0], circleD: swD.circles[0] }));
swM.sandbox.espSetConfig({ snaplineWidth: 99 }); swM.tick();
const swClampHi = swM.sandbox.espStatus().config.snaplineWidth;
const swHiLw = snapPart(swM.draws[swM.draws.length - 1]).snap[0];
swM.sandbox.espSetConfig({ snaplineWidth: 0.1 }); swM.tick();
const swClampLo = swM.sandbox.espStatus().config.snaplineWidth;
const swLoLw = snapPart(swM.draws[swM.draws.length - 1]).snap[0];
const swPref = makeSandbox({ demo: true, snaplineWidth: 3.5 }); swPref.tick();
const swPref99 = makeSandbox({ demo: true, snaplineWidth: 99 }); swPref99.tick();
check('snaplineWidth clamps extreme values (0.1->0.25, 99->10) and loadConfig/espStatus read pref values (3.5; 99->10); default 1.0',
    swClampHi === 10 && swHiLw === 10 && swClampLo === 0.25 && swLoLw === 0.25 &&
    swPref.sandbox.espStatus().config.snaplineWidth === 3.5 &&
    swPref99.sandbox.espStatus().config.snaplineWidth === 10 &&
    swM.sandbox.espStatus().config.lineWidth === 2.0,
    JSON.stringify({ hi: [swClampHi, swHiLw], lo: [swClampLo, swLoLw], pref: swPref.sandbox.espStatus().config.snaplineWidth, pref99: swPref99.sandbox.espStatus().config.snaplineWidth }));
const spSB = makeSandbox({ demo: true }); spSB.tick();
const spFn = spSB.sandbox.snaplineEndPoint;
const spHead = spFn({ box: { l: 400, r: 474, t: 160, b: 200 }, headPoint: { x: 437.5, y: 163.87 } });
const spNoHead = spFn({ box: { l: 400, r: 474, t: 160, b: 200 }, headPoint: null });
const spBadHead = spFn({ box: { l: 400, r: 474, t: 160, b: 200 }, headPoint: { x: NaN, y: 10 } });
const spClamp = spFn({ box: { l: 400, r: 474, t: 160, b: 200 }, headPoint: { x: 900, y: 0 } });
const spClampLo = spFn({ box: { l: 400, r: 474, t: 160, b: 200 }, headPoint: { x: -500, y: 500 } });
check('snapline endpoint: valid headPoint -> head point (same clamp as head marker); missing/invalid -> box top centre (cx,b.t); never box bottom',
    spHead.x === 437.5 && spHead.y === 163.87 &&
    spNoHead.x === 437 && spNoHead.y === 160 && spBadHead.x === 437 && spBadHead.y === 160 &&
    Math.abs(spClamp.x - 476.88) < 0.001 && Math.abs(spClamp.y - 157.12) < 0.001 &&
    Math.abs(spClampLo.x - 397.12) < 0.001 && Math.abs(spClampLo.y - 180) < 0.001 &&
    spNoHead.y !== 200 && spBadHead.y !== 200 && spClamp.y !== 200 && spClampLo.y !== 200,
    JSON.stringify({ head: spHead, none: spNoHead, bad: spBadHead, clamp: spClamp, clampLo: spClampLo }));
// Stick-figure skeleton: every chains polyline is lines only, and the head(0) -> neck(1) -> pelvis(2) chain is present.
const demoHeadChains = demoPoly.filter(o => o.pts.length === 6 && o.pts[0] === o.pts[2] && o.pts[2] === o.pts[4] && o.pts[1] < o.pts[3] && o.pts[3] < o.pts[5]);
check('demo bones are a stick figure: head->neck->pelvis chain in line polylines (head circle is a separate marker op)',
    demoHeadChains.length > 0 && demoPoly.every(o => o.t === 'poly' && Array.isArray(o.pts) && o.pts.length >= 6) &&
    scene.ops.filter(o => o.t === 'circle').length === 8, JSON.stringify({ headChains: demoHeadChains.length, poly: demoPoly.length }));
const demoRects = scene.ops.filter(o => o.t === 'rect' && o.fill === true);
const demoHpBack = demoRects.filter(o => o.h === 3 && o.c.indexOf('rgba(0,0,0,') === 0);
const demoHpFill = demoRects.filter(o => o.h === 2);
check('demo HP bar: fill is 2 pt inset 0.5 pt inside a 3 pt backdrop (x+0.5, y+0.5, width (w-1)*hp)',
    demoHpBack.length === 8 && demoHpFill.length === 8 &&
    demoHpFill.every(f => { const b = demoCorners.find(c => Math.abs(c.x - (f.x - 0.5)) < 0.001 && Math.abs((c.y + c.h + 3) - (f.y - 0.5)) < 0.001); return !!b && f.w > 0 && f.w <= b.w - 1 + 0.001; }));
// Fixes11 head marker: independent of showBones, default red #FF3B30 outline; headColor/headFill/showHeadMarker.
const demoCircles = scene.ops.filter(o => o.t === 'circle');
check('default head marker: 8 red outline circles (headColor #FF3B30, headFill OFF, lw > 0)',
    demoCircles.length === 8 && demoCircles.every(o => o.fill !== true && o.lw > 0 && o.c.indexOf('rgba(255,59,48,') === 0) &&
    cfg0.headColor === '#FF3B30' && cfg0.headFill === false && cfg0.showHeadMarker === true,
    JSON.stringify({ n: demoCircles.length, c: demoCircles[0], cfg: { headColor: cfg0.headColor, headFill: cfg0.headFill, showHeadMarker: cfg0.showHeadMarker } }));
const hd = makeSandbox({ demo: true });
hd.sandbox.espSetConfig({ showBones: false });
hd.tick(); hd.tick();
const hdScene = hd.draws[hd.draws.length - 1];
check('showBones OFF still draws the head marker circles (bones polylines gone, 8 circles remain)',
    hdScene.ops.filter(o => o.t === 'poly').length === 0 && hdScene.ops.filter(o => o.t === 'circle').length === 8 &&
    hdScene.ops.filter(o => o.t === 'circle').every(o => o.c.indexOf('rgba(255,59,48,') === 0));
hd.sandbox.espSetConfig({ showBones: true, headColor: '#00FF00', headFill: true });
hd.tick();
const hdFilled = hd.draws[hd.draws.length - 1].ops.filter(o => o.t === 'circle');
check('headColor and headFill apply to the circle ops (green filled circles, lw 0)',
    hdFilled.length === 8 && hdFilled.every(o => o.c.indexOf('rgba(0,255,0,') === 0 && o.fill === true && o.lw === 0));
hd.sandbox.espSetConfig({ showHeadMarker: false });
hd.tick();
check('showHeadMarker OFF hides head marker circles', hd.draws[hd.draws.length - 1].ops.filter(o => o.t === 'circle').length === 0);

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
// Team palette applies to enemy teams only; teammates stay teammateColor green (and the default palette has no green).
const pal = makeSandbox({ demo: true });
pal.sandbox.espSetConfig({ useTeamPalette: true });
pal.tick(); pal.tick();
const palCorners = pal.draws[pal.draws.length - 1].ops.filter(o => o.t === 'corners');
check('useTeamPalette colours enemy teams only; teammates remain green and palette excludes #30D158',
    palCorners.filter(o => !o.dash && o.c.indexOf('rgba(48,209,88,') === 0).length === 2 &&
    palCorners.some(o => !o.dash && o.c.indexOf('rgba(48,209,88,') !== 0) &&
    !pal.sandbox.espStatus().config.palette.some(c => String(c).toLowerCase() === '#30d158'));

// ============================================================================================================
// v1.1.26 ESP visual style: below-box label cluster, chip backdrop, ellipsis, edge clamp/flip, snapline
// endpoint (head side), HUD chips, AutoAim reticle states, painter order and ops/bytes budget. See ESP_STYLE.md.
// ============================================================================================================
const lbCore = makeSandbox({ demo: true }); lbCore.tick();
const lblLayoutFn = (box, LW, LH, over) => lbCore.sandbox.espLabelLayout(box, LW, LH, over);
const LBOX = { l: 400, r: 474, t: 160, b: 200 };
const LMAXW = 874, LMAXH = 402, PMAXW = 402, PMAXH = 874;
const nearN = (a, b) => Math.abs(a - b) < 0.001;
// Pure layout: both labels + HP bar + head marker (defaults) on a mid-screen box.
const layBoth = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: true, showHeadMarker: true, name: 'Player', dist: 42 });
check('label layout below box: box -> HP track (b.b+3..b.b+6) -> gap 3 -> chip 29 pt -> name 11 pt -> 1 pt gap -> distance 9 pt mono NNm, centred',
    !!layBoth && layBoth.placement === 'below' && layBoth.hasName && layBoth.hasDist &&
    nearN(layBoth.chipY, 209) && nearN(layBoth.chipH, 29) && nearN(layBoth.nameY, 221) && nearN(layBoth.distY, 233.5) &&
    layBoth.nameSize === 11 && layBoth.distSize === 9 && layBoth.nameS === 'Player' && layBoth.distS === '42m' &&
    nearN(layBoth.chipX, 437 - layBoth.chipW / 2) && nearN(layBoth.nameX, 437) && nearN(layBoth.distX, 437) &&
    nearN(layBoth.maxw, layBoth.chipW - 8) && layBoth.chipY + layBoth.chipH <= LMAXH - 4 &&
    layBoth.chipY > LBOX.b + 6 && layBoth.nameY > layBoth.chipY + 2 && layBoth.distY > layBoth.nameY + 9,
    JSON.stringify(layBoth));
// Pref combination matrix (name only / distance only / both / neither x HP bar on/off / hasHp / head marker).
const layN = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, showHpBar: true, name: 'Player', dist: 42 });
const layD = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: false, showDistance: true, showHpBar: true, name: 'Player', dist: 42 });
const layBothNoHp = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: false, name: 'Player', dist: 42 });
const layBothNoHasHp = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: true, hasHp: false, name: 'Player', dist: 42 });
const layNNoHp = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, showHpBar: false, name: 'Player', dist: 42 });
const layDNoHp = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: false, showDistance: true, showHpBar: false, name: 'Player', dist: 42 });
const layNone = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: false, showDistance: false, showHpBar: true });
const layDistNoText = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: false, showDistance: true, distText: false });
check('label combination matrix: name-only chip 17 pt, distance-only chip 15 pt, both 29 pt; HP bar adds exact 6 pt offset, hasHp=false/HP off shift chip up to b.b+3; none -> null',
    layN.placement === 'below' && layN.hasName && !layN.hasDist && nearN(layN.chipY, 209) && nearN(layN.chipH, 17) && nearN(layN.nameY, 221) && layN.distS === '' &&
    layD.placement === 'below' && !layD.hasName && layD.hasDist && nearN(layD.chipY, 209) && nearN(layD.chipH, 15) && nearN(layD.distY, 219.5) && layD.nameS === '' &&
    nearN(layBothNoHp.chipY, 203) && nearN(layBothNoHp.chipH, 29) && nearN(layBothNoHp.nameY, 215) &&
    nearN(layBothNoHasHp.chipY, 203) && nearN(layBothNoHasHp.chipH, 29) &&
    nearN(layNNoHp.chipY, 203) && nearN(layNNoHp.chipH, 17) && nearN(layDNoHp.chipY, 203) && nearN(layDNoHp.chipH, 15) &&
    layNone === null && layDistNoText === null,
    JSON.stringify({ n: layN && { y: layN.chipY, h: layN.chipH }, d: layD && { y: layD.chipY, h: layD.chipH }, noHp: layBothNoHp && layBothNoHp.chipY }));
// Long names: 16 display cells (CJK=2), ellipsis instead of hard slice, whitespace sanitised, never overflows chip.
const layAscii16 = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: 'ABCDEFGHIJKLMNOP' });
const layAscii17 = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: 'ABCDEFGHIJKLMNOPQ' });
const layCjk8 = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: '荒野行動荒野行動' });
const layCjk9 = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: '荒野行動荒野行動測' });
const layLong = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, name: '長い名前のプレイヤー_荒野行動_テスト', dist: 120 });
const layBlank = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: '  \n\t  ' });
const layCtl = lblLayoutFn(LBOX, LMAXW, LMAXH, { showNames: true, showDistance: false, name: 'A\tB\nC' });
check('long names: 16 ASCII cells kept, 17 -> 15+ellipsis, 8 CJK kept, 9 CJK -> 7+ellipsis, mixed long name ellipsized, blank name -> no chip, control chars sanitised',
    layAscii16.nameS === 'ABCDEFGHIJKLMNOP' && layAscii17.nameS === 'ABCDEFGHIJKLMNO…' &&
    layCjk8.nameS === '荒野行動荒野行動' && layCjk9.nameS === '荒野行動荒野行…' &&
    layLong.nameS === '長い名前のプレ…' && layBlank === null && layCtl.nameS === 'A B C' &&
    layLong.maxw > 0 && nearN(layLong.maxw, layLong.chipW - 8) && layLong.chipW <= 110 &&
    layAscii16.chipW >= layAscii16.maxw + 8 && nearN(layAscii17.maxw, layAscii17.chipW - 8) && layAscii17.chipW <= 150,
    JSON.stringify({ a16: layAscii16.nameS, a17: layAscii17.nameS, c8: layCjk8.nameS, c9: layCjk9.nameS, long: layLong.nameS, chipW: layLong.chipW, maxw: layLong.maxw }));
// Horizontal clamp: box/labels at the left/right screen edge and oversized names.
const layLeft = lblLayoutFn({ l: 0, r: 20, t: 160, b: 200 }, LMAXW, LMAXH, { showNames: true, showDistance: true, name: 'Player', dist: 42 });
const layRight = lblLayoutFn({ l: 854, r: 874, t: 160, b: 200 }, LMAXW, LMAXH, { showNames: true, showDistance: true, name: 'Player', dist: 42 });
const layHuge = lblLayoutFn({ l: 400, r: 474, t: 160, b: 200 }, LMAXW, LMAXH, { showNames: true, showDistance: false, name: 'WWWWWWWWWWWWWWWW' });
const layNarrow = lblLayoutFn({ l: 20, r: 40, t: 160, b: 200 }, 60, LMAXH, { showNames: true, showDistance: true, name: 'WWWWWWWWWWWWWWWW', dist: 42 });
const layPortrait = lblLayoutFn({ l: 0, r: 20, t: 300, b: 340 }, PMAXW, PMAXH, { showNames: true, showDistance: true, name: 'Player', dist: 42 });
check('horizontal clamp: chip stays >=4 pt from left/right edges (centred text follows chip), 16-cell wide name is centred, narrow 60 pt screen clamps chip to LW-8 and maxw to LW-16, portrait 402 wide clamps too',
    nearN(layLeft.chipX, 4) && nearN(layLeft.cx, 4 + layLeft.chipW / 2) && nearN(layLeft.nameX, layLeft.cx) && nearN(layLeft.distX, layLeft.cx) &&
    nearN(layRight.chipX + layRight.chipW, LMAXW - 4) && nearN(layRight.cx, LMAXW - 4 - layRight.chipW / 2) &&
    nearN(layHuge.cx, LMAXW / 2) && layHuge.chipW > 150 && nearN(layHuge.maxw, layHuge.chipW - 8) &&
    nearN(layNarrow.chipW, 52) && nearN(layNarrow.maxw, 44) && nearN(layNarrow.chipX, 4) && nearN(layNarrow.cx, 30) &&
    layPortrait.chipX >= 4 && layPortrait.chipX + layPortrait.chipW <= PMAXW - 4 && layPortrait.placement === 'below',
    JSON.stringify({ left: layLeft && { x: layLeft.chipX, cx: layLeft.cx, w: layLeft.chipW }, right: layRight && { x: layRight.chipX, w: layRight.chipW }, huge: layHuge && { w: layHuge.chipW, maxw: layHuge.maxw }, narrow: layNarrow && { w: layNarrow.chipW, maxw: layNarrow.maxw } }));
// Vertical edge handling: below -> flip above (clear of box + head marker 2*hr + 3) -> clamp at bottom margin.
const BBOX = { l: 400, r: 474, t: 330, b: 380 };
const layFlip = lblLayoutFn(BBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: true, showHeadMarker: true, name: 'Player', dist: 42 });
const layFlipNoHead = lblLayoutFn(BBOX, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: true, showHeadMarker: false, name: 'Player', dist: 42 });
const layClamp = lblLayoutFn({ l: 400, r: 474, t: 5, b: 390 }, LMAXW, LMAXH, { showNames: true, showDistance: true, showHpBar: true, showHeadMarker: true, name: 'Player', dist: 42 });
const flipHr = Math.max(2.2, Math.min(14, Math.min((BBOX.b - BBOX.t) * 0.072, (BBOX.r - BBOX.l) * 0.42)));
const clampHr = Math.max(2.2, Math.min(14, Math.min(385 * 0.072, 74 * 0.42)));
check('vertical edge: near bottom flips above the box clearing the head marker by 2*radius+3 pt; without head marker gap is 3 pt; no room anywhere clamps to bottom margin (LH-4)',
    layFlip.placement === 'above' && nearN(layFlip.chipY, 330 - 3 - 2 * flipHr - 29) &&
    nearN(layFlip.chipY + layFlip.chipH, 330 - 3 - 2 * flipHr) && layFlip.chipY >= 4 &&
    (330 - 2 * flipHr) - (layFlip.chipY + layFlip.chipH) >= 3 - 0.001 &&
    layFlipNoHead.placement === 'above' && nearN(layFlipNoHead.chipY, 330 - 3 - 29) &&
    layClamp.placement === 'clamped' && nearN(layClamp.chipY, LMAXH - 4 - 29) && nearN(layClamp.chipY + layClamp.chipH, LMAXH - 4) &&
    nearN(layClamp.chipY, 369) && clampHr > 2.2,
    JSON.stringify({ flip: layFlip && { p: layFlip.placement, y: layFlip.chipY, bottom: layFlip.chipY + layFlip.chipH }, noHead: layFlipNoHead && { p: layFlipNoHead.placement, y: layFlipNoHead.chipY }, clamp: layClamp && { p: layClamp.placement, y: layClamp.chipY } }));
// Scene integration: demo with names + distance + backdrop on -> chips/texts strictly below boxes (or flipped), no overlap with HP bars.
const lsd = makeSandbox({ demo: true }, { Date: SwFixedDate }); lsd.sandbox.espSetConfig({ showBones: true, showNames: true, showDistance: true });
lsd.tick(); lsd.tick();
const lsdScene = lsd.draws[lsd.draws.length - 1];
const lsdCorners = lsdScene.ops.filter(o => o.t === 'corners');
const lsdChips = lsdScene.ops.filter(o => o.t === 'rect' && o.fill === true && (o.h === 29 || o.h === 17 || o.h === 15));
const lsdNames = lsdScene.ops.filter(o => o.t === 'text' && o.size === 11);
const lsdDists = lsdScene.ops.filter(o => o.t === 'text' && o.size === 9 && o.mono === true && /^\d+m$/.test(o.s));
check('demo scene with labels: 5 both-label chips (29 pt) + 3 name-only chips (17 pt), 8 names size 11, 5 distances size 9 mono NNm, long demo name ellipsized',
    lsdChips.filter(o => o.h === 29).length === 5 && lsdChips.filter(o => o.h === 17).length === 3 && lsdChips.filter(o => o.h === 15).length === 0 &&
    lsdNames.length === 8 && lsdDists.length === 5 &&
    lsdNames.every(o => o.align === 'center' && o.weight === '600' && o.maxw > 0 && o.c.indexOf('rgba(255,255,255,') === 0 &&
        lsdChips.some(ch => ch.y < o.y && o.y < ch.y + ch.h && Math.abs((ch.x + ch.w / 2) - o.x) < 0.001 && nearN(o.maxw, ch.w - 8))) &&
    lsdDists.every(o => /^\d+m$/.test(o.s) && o.align === 'center' && o.weight === '600' &&
        lsdChips.some(ch => ch.y < o.y && o.y < ch.y + ch.h && nearN(o.maxw, ch.w - 8))) &&
    lsdNames.some(o => o.s === 'Enemy3_LongDisp…') && lsdDists.some(o => o.s === '18m' || /^\d+m$/.test(o.s)),
    JSON.stringify({ chips29: lsdChips.filter(o => o.h === 29).length, chips17: lsdChips.filter(o => o.h === 17).length, names: lsdNames.map(o => o.s), dists: lsdDists.map(o => o.s) }));
const lsdHpBars = lsdScene.ops.filter(o => o.t === 'rect' && o.fill === true && (o.h === 2 || o.h === 3));
const lsdDemoNames = ['Ally1', 'Enemy2', 'Enemy3_LongDisplayName', 'Ally4', 'Enemy5', 'Bot6', 'Enemy7', 'Enemy8'];
const lsdPlacements = [];
const lsdLayoutOk = lsdCorners.every((c, ci) => {
    const itemIdx = 7 - ci;                         // buildDemoItems nearest-first, drawn far -> near (frozen clock)
    const box = { l: c.x, r: c.x + c.w, t: c.y, b: c.y + c.h };
    const ccx = (box.l + box.r) / 2;
    const swT = swFixedMs / 1000;
    const dist = 18 + itemIdx * 22 + 6 * Math.sin(swT * 0.9 + itemIdx);
    const hasDist = itemIdx < 5;                    // distanceTopN default 5
    const exp = lsd.sandbox.espLabelLayout(box, 874, 402, { cx: ccx, showNames: true, showDistance: hasDist, showHpBar: true, hasHp: true, showHeadMarker: true, name: lsdDemoNames[itemIdx], dist: dist, distText: hasDist });
    if (!exp) return false;
    lsdPlacements.push(exp.placement);
    const chip = lsdChips.find(ch => nearN(ch.x, exp.chipX) && nearN(ch.y, exp.chipY) && nearN(ch.w, exp.chipW) && nearN(ch.h, exp.chipH));
    const nameOp = lsdNames.find(o => o.s === exp.nameS && nearN(o.x, exp.nameX) && nearN(o.y, exp.nameY) && nearN(o.maxw, exp.maxw));
    const distOp = hasDist ? lsdDists.find(o => o.s === exp.distS && nearN(o.x, exp.distX) && nearN(o.y, exp.distY) && nearN(o.maxw, exp.maxw)) : null;
    const hpTrack = lsdHpBars.find(r => r.h === 3 && nearN(r.x, box.l) && nearN(r.y, box.b + 3));
    const headOp = lsdScene.ops.find(o => o.t === 'circle' && nearN(o.x, ccx) && nearN(o.y, box.t + exp.headRadius * 0.9));
    const belowOk = exp.placement !== 'below' || (chip && chip.y >= box.b + 9 - 0.001 && chip.y > hpTrack.y + hpTrack.h);
    const aboveOk = exp.placement !== 'above' || (chip && chip.y + chip.h < box.t && (headOp.y - headOp.r) - (chip.y + chip.h) >= 3 - 0.001);
    return !!chip && !!nameOp && (!hasDist || !!distOp) && !!hpTrack && !!headOp &&
        nearN(nameOp.y - chip.y, 12) && (!hasDist || nearN(distOp.y - nameOp.y, 12.5)) &&
        chip.y >= 4 - 0.001 && chip.y + chip.h <= 402 - 4 + 0.001 && belowOk && aboveOk;
});
check('demo scene (frozen clock): every chip/name/distance matches espLabelLayout exactly; all 8 below the box+HP (>= b.b+9, gap 3 after the 6 pt HP block); name +12 and distance +12.5 below name; all inside the screen',
    lsdLayoutOk && lsdPlacements.filter(p => p === 'below').length === 8 &&
    lsdHpBars.filter(o => o.h === 3 && o.c.indexOf('rgba(0,0,0,0.55)') === 0).length === 8,
    JSON.stringify({ ok: lsdLayoutOk, n: lsdChips.length, placements: lsdPlacements }));
// distanceTopN=8 on the frozen clock makes the lowest demo target flip its label above the box (chip 29 pt would end at 398.2 > LH-4).
const lsdFlipDemo = makeSandbox({ demo: true }, { Date: SwFixedDate });
lsdFlipDemo.sandbox.espSetConfig({ showNames: true, showDistance: true, distanceTopN: 8 });
lsdFlipDemo.tick(); lsdFlipDemo.tick();
const lsdFlipScene = lsdFlipDemo.draws[lsdFlipDemo.draws.length - 1];
const lsdFlipCorners = lsdFlipScene.ops.filter(o => o.t === 'corners');
const lsdFlipChips = lsdFlipScene.ops.filter(o => o.t === 'rect' && o.fill === true && o.h === 29);
const lsdFlipCircles = lsdFlipScene.ops.filter(o => o.t === 'circle');
const lsdFlipInfo = lsdFlipCorners.map(c => {
    const boxB = c.y + c.h, ccx = c.x + c.w / 2;
    const ch = lsdFlipChips.find(ch => nearN(ch.x + ch.w / 2, ccx));
    const circ = lsdFlipCircles.find(o => nearN(o.x, ccx));
    return ch ? { above: ch.y + ch.h < c.y, below: ch.y >= boxB + 9 - 0.001, clear: circ ? (circ.y - circ.r) - (ch.y + ch.h) : -1 } : null;
});
check('demo scene distanceTopN=8 (frozen clock): the lowest target flips its 29 pt chip above the box with >=3 pt clearance from the head circle while the other 7 stay below',
    lsdFlipChips.length === 8 && lsdFlipInfo.every(Boolean) &&
    lsdFlipInfo.filter(x => x.above && x.clear >= 3 - 0.001).length === 1 && lsdFlipInfo.filter(x => x.below).length === 7 &&
    lsdFlipScene.ops.filter(o => o.t === 'text' && /^\d+m$/.test(o.s)).length === 8,
    JSON.stringify(lsdFlipInfo));
// labelBackdrop OFF: no label chips, labels still below boxes (same baselines), HP/HUD chips remain.
lsd.sandbox.espSetConfig({ labelBackdrop: false }); lsd.tick();
const lsdOffScene = lsd.draws[lsd.draws.length - 1];
const lsdOffChips = lsdOffScene.ops.filter(o => o.t === 'rect' && o.fill === true && (o.h === 29 || o.h === 17 || o.h === 15));
const lsdOffNames = lsdOffScene.ops.filter(o => o.t === 'text' && o.size === 11);
const lsdOffCorners = lsdOffScene.ops.filter(o => o.t === 'corners');
check('labelBackdrop OFF hides only the label chips (no 29/17/15 pt chips); labels keep their below-box baselines (box.b+9+12) and HUD chips stay',
    lsdOffChips.length === 0 && lsdOffNames.length === 8 &&
    lsdOffNames.every(o => {
        const c = lsdOffCorners.find(c => nearN((c.x + c.w / 2), o.x));
        return !!c && nearN(o.y, c.y + c.h + 9 + 12);
    }) &&
    lsdOffScene.ops.some(o => o.t === 'rect' && o.fill === true && o.h === 16 && o.c === 'rgba(0,0,0,0.38)') &&
    lsdOffScene.ops.some(o => o.t === 'rect' && o.fill === true && o.h === 16 && o.c === 'rgba(0,0,0,0.34)') &&
    lbCore.sandbox.espStatus().config.labelBackdrop === true &&
    (lsd.sandbox.espStatus().config.labelBackdrop === false) && (lsd.sandbox.espResetConfig(), lsd.sandbox.espStatus().config.labelBackdrop === true));
// Distance-only names-off combination in a real demo scene: 8 chips 15 pt, only distance texts (9 mono) below the boxes.
const lsdD = makeSandbox({ demo: true }, { Date: SwFixedDate }); lsdD.sandbox.espSetConfig({ showNames: false, showDistance: true, distanceTopN: 8 });
lsdD.tick(); lsdD.tick();
const lsdDScene = lsdD.draws[lsdD.draws.length - 1];
check('distance-only scene: 8 chips 15 pt, 8 distance texts, no name texts',
    lsdDScene.ops.filter(o => o.t === 'rect' && o.fill === true && o.h === 15).length === 8 &&
    lsdDScene.ops.filter(o => o.t === 'text' && o.size === 9 && o.mono === true && /^\d+m$/.test(o.s)).length === 8 &&
    lsdDScene.ops.filter(o => o.t === 'text' && o.size === 11).length === 0);
// Full pref combination matrix on the demo scene (names/distance/HP/headMarker/backdrop): texts and chips never
// overlap the HP bar region and stay inside the logical screen.
const comboResults = [];
for (const showNames of [false, true]) for (const showDistance of [false, true]) for (const showHpBar of [false, true]) for (const showHeadMarker of [false, true]) for (const labelBackdrop of [false, true]) {
    const cb = makeSandbox({ demo: true }, { Date: SwFixedDate });
    cb.sandbox.espSetConfig({ showNames, showDistance, showHpBar, showHeadMarker, labelBackdrop, distanceTopN: 8, showStats: false, showProgress: false });
    cb.tick(); cb.tick();
    const ops = cb.draws[cb.draws.length - 1].ops;
    const cornersOps = ops.filter(o => o.t === 'corners');
    const chips = ops.filter(o => o.t === 'rect' && o.fill === true && (o.h === 29 || o.h === 17 || o.h === 15));
    const hpTracks = ops.filter(o => o.t === 'rect' && o.fill === true && o.h === 3);
    const hpFills = ops.filter(o => o.t === 'rect' && o.fill === true && o.h === 2);
    const texts = ops.filter(o => o.t === 'text');
    const expectLabels = showNames || showDistance;
    const entitiesWithLabel = (showNames ? 8 : 0) + (showDistance ? 8 : 0); // number of text ops
    const chipCount = (expectLabels && labelBackdrop) ? 8 : 0;
    const chipWanted = (showNames && showDistance) ? 29 : (showNames ? 17 : (showDistance ? 15 : 0));
    let ok = cornersOps.length === 8 && chips.length === chipCount && texts.length === entitiesWithLabel &&
        (chipCount === 0 || chips.every(ch => ch.h === chipWanted)) &&
        hpTracks.length === (showHpBar ? 8 : 0) && hpFills.length === (showHpBar ? 8 : 0) &&
        ops.filter(o => o.t === 'circle').length === (showHeadMarker ? 8 : 0) &&
        chips.every(ch => ch.x >= 4 - 0.001 && ch.x + ch.w <= 874 - 4 + 0.001 && ch.y >= 4 - 0.001 && ch.y + ch.h <= 402 - 4 + 0.001) &&
        texts.every(t => t.x >= 4 && t.x <= 870 && t.y >= 4 && t.y <= 402 - 4);
    // No chip may overlap any HP track/fill of the same column.
    if (ok && showHpBar && expectLabels) {
        ok = chips.every(ch => hpTracks.every(tr => {
            const sameColumn = nearN((ch.x + ch.w / 2), (tr.x + tr.w / 2));
            return !sameColumn || ch.y >= tr.y + tr.h || ch.y + ch.h <= tr.y;
        }));
    }
    comboResults.push(ok);
}
check('pref combination matrix (showNames x showDistance x showHpBar x showHeadMarker x labelBackdrop = 32 scenes): exact op counts, chips/texts in bounds, chips never overlap HP bars',
    comboResults.length === 32 && comboResults.every(Boolean), JSON.stringify(comboResults));

const drawItemsFn = lbCore.sandbox.espDrawItems;
function synBones(box) {
    const mid = (box.l + box.r) / 2, top = box.t, bot = box.b, bw = box.r - box.l, bh = box.b - box.t;
    return [{ x: mid, y: top + 0.09 * bh }, { x: mid, y: top + 0.19 * bh }, { x: mid, y: top + 0.52 * bh },
        { x: mid - 0.34 * bw, y: top + 0.23 * bh }, { x: mid - 0.42 * bw, y: top + 0.38 * bh }, { x: mid - 0.36 * bw, y: top + 0.52 * bh },
        { x: mid + 0.34 * bw, y: top + 0.23 * bh }, { x: mid + 0.42 * bw, y: top + 0.38 * bh }, { x: mid + 0.36 * bw, y: top + 0.52 * bh },
        { x: mid - 0.18 * bw, y: top + 0.54 * bh }, { x: mid - 0.22 * bw, y: top + 0.76 * bh }, { x: mid - 0.20 * bw, y: bot },
        { x: mid + 0.18 * bw, y: top + 0.54 * bh }, { x: mid + 0.22 * bw, y: top + 0.76 * bh }, { x: mid + 0.20 * bw, y: bot }];
}
const ordOps = [];
const nearItem = { box: { l: 100, r: 130, t: 150, b: 200 }, bones: synBones({ l: 100, r: 130, t: 150, b: 200 }), dist: 20, distText: true, isTeammate: true, isEnemy: false, isBot: false, hasTeam: true, team: 1, hp: 1, hasHp: true, name: 'Near', headPoint: { x: 115, y: 155 } };
const farItem = { box: { l: 500, r: 540, t: 120, b: 200 }, bones: synBones({ l: 500, r: 540, t: 120, b: 200 }), dist: 400, distText: true, isTeammate: false, isEnemy: true, isBot: false, hasTeam: true, team: 2, hp: 0.5, hasHp: true, name: 'Far', headPoint: { x: 520, y: 126 } };
lbCore.sandbox.espSetConfig({ showBones: true, showNames: true, showDistance: true, showHpBar: true, showSnapline: true, boxStyle: 'corners', showHeadMarker: true, labelBackdrop: true });
drawItemsFn([nearItem, farItem], ordOps, LMAXW, LMAXH);   // buildOps passes nearest-first; far must be painted first
const ordCorners = ordOps.filter(o => o.t === 'corners');
const ordTexts = ordOps.filter(o => o.t === 'text');
const ordNearCorner = ordCorners[ordCorners.length - 1], ordFarCorner = ordCorners[0];
const ordSnaps = ordOps.filter(o => o.t === 'line');
check('painter order far -> near: far corner (white, lower alpha) is pushed before near corner (green, higher alpha); near labels are on top; every all-on entity uses 11 ops (was 13)',
    ordCorners.length === 2 && ordFarCorner.c.indexOf('rgba(255,255,255,') === 0 && ordNearCorner.c.indexOf('rgba(48,209,88,') === 0 &&
    parseFloat(ordFarCorner.c.split(',')[3]) < parseFloat(ordNearCorner.c.split(',')[3]) &&
    ordTexts.length === 4 && ordTexts[ordTexts.length - 1].s === '20m' && ordTexts[ordTexts.length - 2].s === 'Near' &&
    ordSnaps.length === 2 && ordSnaps[0].x2 === 520 && ordSnaps[1].x2 === 115 &&
    ordOps.length === 2 * 11,
    JSON.stringify({ corners: ordCorners, texts: ordTexts.map(o => o.s), ops: ordOps.length }));
const ordLines = [], ordLinesNoLabels = [];
drawItemsFn([nearItem], ordLines, LMAXW, LMAXH);
lbCore.sandbox.espSetConfig({ showNames: false, showDistance: false });
drawItemsFn([nearItem], ordLinesNoLabels, LMAXW, LMAXH);
const ordName = ordLines.find(o => o.t === 'text' && o.s === 'Near');
const ordChip = ordLines.find(o => o.t === 'rect' && o.fill === true && o.h === 29);
const ordHead = ordLines.find(o => o.t === 'circle');
const ordSnap = ordLines.find(o => o.t === 'line');
check('labels never affect the snapline (identical line ops with labels ON/OFF); snapline starts at top centre (LW/2,0), ends at head marker centre (clamp), labels sit below the box',
    JSON.stringify(ordLines.filter(o => o.t === 'line')) === JSON.stringify(ordLinesNoLabels.filter(o => o.t === 'line')) &&
    ordSnap.x1 === LMAXW / 2 && ordSnap.y1 === 0 && nearN(ordSnap.x2, ordHead.x) && nearN(ordSnap.y2, ordHead.y) &&
    ordSnap.y2 < 150 + 26 && ordChip && ordName && ordChip.y > 200 + 6 && ordSnap.y2 < ordChip.y && ordSnap.y2 !== 200,
    JSON.stringify({ snap: ordSnap, head: ordHead, chip: ordChip, name: ordName }));
const flipOps = [];
const flipItem = { box: { l: 400, r: 474, t: 330, b: 380 }, bones: null, dist: 42, distText: true, isTeammate: false, isEnemy: true, isBot: false, hasTeam: true, team: 1, hp: 0.5, hasHp: true, name: 'Edge', headPoint: { x: 437, y: 335 } };
lbCore.sandbox.espSetConfig({ showNames: true, showDistance: true });
drawItemsFn([flipItem], flipOps, LMAXW, LMAXH);
const flipChip = flipOps.find(o => o.t === 'rect' && o.fill === true && o.h === 29);
const flipHead = flipOps.find(o => o.t === 'circle');
const flipName = flipOps.find(o => o.t === 'text' && o.s === 'Edge');
const flipDist = flipOps.find(o => o.t === 'text' && o.s === '42m');
const flipSnap = flipOps.find(o => o.t === 'line');
check('bottom-edge target: chip flips above the box, clears the head circle (chip bottom <= head circle top - 3), keeps name/distance order, snapline still ends on the head side',
    !!flipChip && flipChip.y + flipChip.h < 330 && flipChip.y >= 4 &&
    (flipHead.y - flipHead.r) - (flipChip.y + flipChip.h) >= 3 - 0.001 &&
    flipName.y > flipChip.y && flipDist.y > flipName.y + 9 &&
    nearN(flipSnap.x2, flipHead.x) && nearN(flipSnap.y2, flipHead.y) && flipSnap.y2 >= 330 && flipSnap.y2 <= 380,
    JSON.stringify({ chip: flipChip, head: flipHead, name: flipName, dist: flipDist, snap: flipSnap }));
// Ops/bytes budget: 24 crowded all-on targets + HUD + AutoAim reticle stays under 270 ops and 64 KiB.
const crowdOps = [];
const crowdItems = [];
for (let k = 0; k < 24; k++) {
    const cx = 60 + (k % 6) * 150, feet = 90 + Math.floor(k / 6) * 78, h = 55 + (k % 4) * 8, w = Math.max(10, h * 0.34);
    const box = { l: cx - w / 2, r: cx + w / 2, t: feet - h, b: feet };
    crowdItems.push({ box, bones: synBones(box), dist: 15 + k * 20, distText: true, isBot: k === 5 || k === 17, isTeammate: k % 5 === 0, isEnemy: !(k === 5 || k === 17 || k % 5 === 0), hasTeam: true, team: k % 3, hp: 0.2 + (k % 8) * 0.1, hasHp: k !== 7, name: k % 7 === 3 ? 'VeryLongPlayerName_' + k : 'Player' + (k + 1), headPoint: { x: cx, y: box.t + h * 0.1 } });
}
lbCore.sandbox.espSetConfig({ showBones: true, showNames: true, showDistance: true, showHpBar: true, showSnapline: true, boxStyle: 'corners', showHeadMarker: true, labelBackdrop: true });
drawItemsFn(crowdItems, crowdOps, LMAXW, LMAXH);
const crowdBytes = JSON.stringify({ rotation: 90, ops: crowdOps, targetFps: 60, loopHz: 60 }).length;
check('ops/bytes budget: 24 crowded all-on targets = 262 entity ops (23*11 + 9 without HP; old style 312), scene JSON < 64 KiB, every chip inside the screen and ellipsized long names',
    crowdOps.length === 23 * 11 + 9 && crowdBytes < 65536 &&
    crowdOps.filter(o => o.t === 'text' && o.size === 11 && /…$/.test(o.s)).length === 3 &&
    crowdOps.filter(o => o.t === 'rect' && o.fill === true && (o.h === 29 || o.h === 17)).every(ch => ch.x >= 4 - 0.001 && ch.x + ch.w <= LMAXW - 4 + 0.001),
    JSON.stringify({ ops: crowdOps.length, bytes: crowdBytes }));

// AutoAim reticle: unlocked = dashed soft ring (alpha 0.58, lw 1.25) + small filled centre dot (1.6); radius/centre/colour preserved.
const aaRet = makeSandbox({ demo: true, autoAim: true, autoAimShowCircle: true, autoAimRadius: 200, autoAimColor: '#00E5FF' }, { Date: SwFixedDate });
aaRet.tick();
const aaRetOps = aaRet.draws[aaRet.draws.length - 1].ops.filter(o => o.t === 'circle');
const aaRing = aaRetOps.find(o => o.r === 200);
const aaDot = aaRetOps.find(o => o.fill === true && o.r === 1.6 && Math.abs(o.x - 437) < 0.01 && Math.abs(o.y - 201) < 0.01);
check('AutoAim reticle (unlocked): dashed ring [6,4] alpha 0.58 lw 1.25 in autoAimColor + filled centre dot r=1.6 alpha 0.72, centre = logical centre',
    !!aaRing && !!aaDot && aaRing.fill !== true && aaRing.dash && aaRing.dash[0] === 6 && aaRing.dash[1] === 4 &&
    aaRing.lw === 1.25 && aaRing.c === 'rgba(0,229,255,0.58)' && aaDisk(aaDot) && aaDot.c === 'rgba(0,229,255,0.72)' &&
    Math.abs(aaRing.x - 437) < 0.01 && Math.abs(aaRing.y - 201) < 0.01,
    JSON.stringify({ ring: aaRing, dot: aaDot }));
function aaDisk(o) { return !!o && o.fill === true; }

// Reset overrides and switch off/on.
m.sandbox.espResetConfig();
check('espResetConfig clears boxStyle override', m.sandbox.espStatus().config.boxStyle === 'corners' && m.sandbox.espStatus().config.rotation === 'auto');
m.sandbox._onSwitch(false);
check('onSwitch(false) hides overlay', m.sandbox.overlay.shown() === false);
m.sandbox._onSwitch(true);
check('onSwitch(true) shows overlay', m.sandbox.overlay.shown() === true);
m.sandbox._onPrefs();
check('onPrefs re-reads config without throwing', m.sandbox.espStatus().config.demo === true);

// Real-mode path with no KRW engine: ESP stays completely paused until Start KRW (fixes15 KRW waiting gate).
const real = makeSandbox({});
real.tick(); real.tick();
check('KRW waiting gate: real path without engineReady stays paused (no overlay.show/draw, 5 Hz wait timer, pause log)',
    real.draws.length === 0 && real.sandbox.overlay.shown() === false &&
    Math.abs(real.sandbox._everySec - 1 / 5) < 1e-9 &&
    real.logs.some(l => l.indexOf('[KnivesESP] script loaded (') === 0 && l.indexOf('waitingKrw=1') > 0),
    JSON.stringify({ draws: real.draws.length, shown: real.sandbox.overlay.shown(), sec: real.sandbox._everySec }));
check('demo override turns the renderer test back on', real.sandbox.espDemo(true).demo === true);

// 2a2. fixes15 KRW waiting gate: engineReady false -> hidden/no reads/no draws; true -> auto start + normal Hz;
//      Stop KRW (false) -> pause/hide again; demo bypasses the gate; onSwitch respects the gate.
let gateReady = false;
const gateCalls = { u8: 0, u32: 0, u64: 0, readBytes: 0 };
const gate = makeSandbox({}, { mem: memStub({
    engineReady() { return gateReady; },
    attachedPid() { return gateReady ? 42 : 0; },
    attachedName() { return gateReady ? 'Game' : ''; },
    u8() { gateCalls.u8++; return null; }, u32() { gateCalls.u32++; return null; }, u64() { gateCalls.u64++; return null; },
    readBytes() { gateCalls.readBytes++; return null; },
}) });
check('KRW gate: initial load without KRW does not show overlay and waits at 5 Hz',
    gate.sandbox.overlay.shown() === false && Math.abs(gate.sandbox._everySec - 1 / 5) < 1e-9);
gate.tick(); gate.tick(); gate.tick();
check('KRW gate: while engineReady=false, zero reads/draws and only one pause log; onSwitch cannot show overlay',
    gate.draws.length === 0 && gateReady === false &&
    gateCalls.u8 + gateCalls.u32 + gateCalls.u64 + gateCalls.readBytes === 0 &&
    gate.logs.some(l => l.indexOf('[KnivesESP] script loaded (') === 0 && l.indexOf('waitingKrw=1') > 0) &&
    gate.logs.filter(l => l.indexOf('KRW session not started yet') >= 0).length === 0 &&
    gate.sandbox.overlay.shown() === false);
gate.sandbox._onSwitch && gate.sandbox._onSwitch(true);
check('KRW gate: onSwitch(true) does not show overlay before KRW starts', gate.sandbox.overlay.shown() === false);
gateReady = true;
gate.tick();
check('KRW gate: engineReady=true auto-starts ESP (overlay shown, ready log, updateHz timer, scene drawn)',
    gate.sandbox.overlay.shown() === true && gate.draws.length > 0 && Math.abs(gate.sandbox._everySec - 1 / 60) < 1e-9 &&
    gate.logs.some(l => l.indexOf('[KnivesESP] KRW session ready: starting ESP') === 0),
    JSON.stringify({ shown: gate.sandbox.overlay.shown(), draws: gate.draws.length, sec: gate.sandbox._everySec, logs: gate.logs.slice(-4) }));
const gateDrawsAfterStart = gate.draws.length;
gateReady = false;
gate.tick();
check('KRW gate: Stop KRW (engineReady=false) pauses and hides overlay again at 5 Hz',
    gate.sandbox.overlay.shown() === false && Math.abs(gate.sandbox._everySec - 1 / 5) < 1e-9 &&
    gate.logs.filter(l => l.indexOf('[KnivesESP] KRW session not started yet: ESP paused until Start KRW') === 0).length === 1);
gate.tick();
check('KRW gate: after Stop, further ticks draw nothing', gate.draws.length === gateDrawsAfterStart);
const demoGate = makeSandbox({ demo: true }, { mem: memStub({ engineReady() { return false; } }) });
demoGate.tick(); demoGate.tick();
check('KRW gate: demo mode bypasses the KRW wait gate (overlay shown, demo scene drawn, full timer rate)',
    demoGate.sandbox.overlay.shown() === true && demoGate.draws.length > 0 &&
    Math.abs(demoGate.sandbox._everySec - 1 / 60) < 1e-9 &&
    !demoGate.logs.some(l => l.indexOf('KRW session not started yet') >= 0));
check('KRW gate source: krwWaiting/krwIsReady helpers, 5 Hz scheduleTimer wait, no overlay.show before KRW, resume/stop logs',
    /var krwWaiting = false, krwWaitLogged = false;/.test(tweakCode) && /function krwIsReady\(\)/.test(tweakCode) &&
    /var hz = \(!cfg\.demo && krwWaiting\) \? 5 : clamp\(Math\.round\(cfg\.updateHz \|\| 60\), 5, 120\);/.test(tweakCode) &&
    /\[KnivesESP\] KRW session not started yet: ESP paused until Start KRW/.test(tweakCode) &&
    /\[KnivesESP\] KRW session ready: starting ESP/.test(tweakCode) &&
    /if \(cfg\.demo \|\| krwIsReady\(\)\) \{ try \{ overlay\.show\(\); \} catch \(e\) \{\} \}/.test(tweakCode) &&
    /if \(on\) \{ if \(cfg\.demo \|\| krwIsReady\(\)\) \{ try \{ overlay\.show\(\); \} catch \(e\) \{\} \} \}/.test(tweakCode));

// Attached-target errors (mem reads are restricted to the attached process; the script asks for a Game target).
function memStub(over) {
    return Object.assign({
        engineReady() { return true; }, attachedPid() { return 0; }, attachedName() { return ''; },
        pid() { return 0; }, module() { return null; }, status() { return { engineReady: true }; },
        u8() { return null; }, u16() { return null; }, u32() { return null; }, s32() { return null; },
        u64() { return null; }, s64() { return null; }, f32() { return null; }, f64() { return null; },
        vec3f() { return null; }, readHex() { return null; }, readBytes() { return null; }, readCString() { return null; },
    }, over || {});
}
const noAttach = makeSandbox({}, { mem: memStub({}) });
noAttach.tick(); noAttach.tick();
const noAttachTexts = noAttach.draws[noAttach.draws.length - 1].ops.filter(o => o.t === 'text').map(o => o.s);
check('script reports stale/no attached Game target with clear message when engine has no attached pid', noAttachTexts.some(s => s.indexOf('ESP: engine NO') === 0 && s.indexOf('Game process not running or no attached target') > 0), noAttachTexts.filter(s => s.indexOf('ESP:') === 0)[0]);
const wrongAttach = makeSandbox({}, { mem: memStub({ attachedPid() { return 7; }, attachedName() { return 'Foo'; } }) });
wrongAttach.tick(); wrongAttach.tick();
const wrongTexts = wrongAttach.draws[wrongAttach.draws.length - 1].ops.filter(o => o.t === 'text').map(o => o.s);
check('script refuses to read when the attached target is not Game', wrongTexts.some(s => s.indexOf('[attached target is Foo, not Game]') > 0), wrongTexts.filter(s => s.indexOf('ESP:') === 0)[0]);
check('KnivesESP fixes14: ensureTarget reads attachedName (native stale validation) before attachedPid, retries faster without a target, and distinguishes stale/not-running vs /Game module not found',
    /var name = mem\.attachedName\(\);[\s\S]{0,120}var att = mem\.attachedPid\(\);/.test(tweakCode) &&
    /now - lastPidCheck > \(PID \? 2000 : 500\)/.test(tweakCode) &&
    /Game process not running or no attached target \(stale attach cleared; auto re-attaching Game\)/.test(tweakCode) &&
    /Game process not running \(stale attach cleared; auto re-attaching Game\)/.test(tweakCode) &&
    /\/Game module not found \(pid ' \+ PID \+ ', Game is running\)/.test(tweakCode));

// 2b. Stats layout: one small line at the top, position configurable (topLeft default / topRight / topCenter),
//     breakdown/showStats toggles; updateHz slider 5-60 keeps 30 default; boneHz default 20.
const sm = makeSandbox({ demo: true });
sm.tick(); sm.tick();
const smStats = (sb) => {
    const sc = sb.draws[sb.draws.length - 1];
    return sc ? sc.ops.find(o => o.t === 'text' && /players\s+\d+fps/.test(o.s)) : null;
};
let so = smStats(sm);
const smChip = (sb) => {
    const sc = sb.draws[sb.draws.length - 1];
    return sc ? sc.ops.find(o => o.t === 'rect' && o.fill === true && o.h === 16 && o.c === 'rgba(0,0,0,0.38)') : null;
};
let soChip = smChip(sm);
check('stats default topLeft: single line x=8 align=left size=10 y=12 on a dark chip at x=3,y=2', !!so && so.x === 8 && so.align === 'left' && so.size === 10 && so.y === 12 &&
    !!soChip && soChip.x === 3 && soChip.y === 2 && soChip.w === so.maxw + 10, JSON.stringify({ t: so, chip: soChip }));
sm.sandbox.espSetConfig({ statsPosition: 'topRight' }); sm.tick();
so = smStats(sm);
soChip = smChip(sm);
const smLW = sm.sandbox.espStatus().orientation.logicalW;
check('statsPosition topRight puts the line at the right edge with its chip inside the right margin (chip right = LW-3)',
    !!so && so.align === 'right' && Math.abs(so.x - (smLW - 8)) < 0.01 && !!soChip &&
    Math.abs((soChip.x + soChip.w) - (smLW - 3)) < 0.01 && soChip.x >= 3, JSON.stringify({ t: so, chip: soChip }));
sm.sandbox.espSetConfig({ statsPosition: 'topCenter' }); sm.tick();
so = smStats(sm);
soChip = smChip(sm);
check('statsPosition topCenter centres the line and chip at the top (y=14, chip y=4)',
    !!so && so.align === 'center' && Math.abs(so.x - smLW / 2) < 0.01 && so.y === 14 && !!soChip &&
    Math.abs((soChip.x + soChip.w / 2) - smLW / 2) < 0.01 && soChip.y === 4, JSON.stringify({ t: so, chip: soChip }));
sm.sandbox.espSetConfig({ statsPosition: 'bogus' }); sm.tick();
check('unknown statsPosition falls back to topLeft', sm.sandbox.espStatus().config.statsPosition === 'topLeft');
sm.sandbox.espSetConfig({ statsPosition: 'topLeft', showBreakdown: false }); sm.tick();
so = smStats(sm);
soChip = smChip(sm);
check('showBreakdown false keeps players + fps only on one line and shrinks the chip to match',
    !!so && /^8 players\s+60fps$/.test(so.s) && so.s.indexOf('team') < 0 && !!soChip && soChip.w === so.maxw + 10 && soChip.w < 110, JSON.stringify({ s: so && so.s, chip: soChip }));
sm.sandbox.espSetConfig({ showStats: false }); sm.tick();
const smOffScene = sm.draws[sm.draws.length - 1];
check('showStats false hides the stats line and its chip', !smStats(sm) && !smChip(sm) &&
    smOffScene.ops.some(o => o.t === 'text' && o.s.indexOf('ESP: demo data') === 0));
const hzS = makeSandbox({ demo: true });
check('default updateHz 60 schedules a 1/60 s read-loop timer and boneHz 20', Math.abs(hzS.sandbox._everySec - 1 / 60) < 1e-9 && hzS.sandbox.espStatus().config.boneHz === 20, String(hzS.sandbox._everySec));
hzS.sandbox.espSetConfig({ updateHz: 60 });
check('updateHz 60 schedules a 1/60 s timer', Math.abs(hzS.sandbox._everySec - 1 / 60) < 1e-9, String(hzS.sandbox._everySec));
hzS.sandbox.espSetConfig({ updateHz: 5 });
check('updateHz 5 schedules a 1/5 s timer', Math.abs(hzS.sandbox._everySec - 1 / 5) < 1e-9, String(hzS.sandbox._everySec));
hzS.sandbox.espSetConfig({ updateHz: 90 });
check('updateHz 90 schedules a 1/90 s timer', Math.abs(hzS.sandbox._everySec - 1 / 90) < 1e-9, String(hzS.sandbox._everySec));
hzS.sandbox.espSetConfig({ updateHz: 120 });
check('updateHz 120 schedules a 1/120 s timer and reports requestedHz', Math.abs(hzS.sandbox._everySec - 1 / 120) < 1e-9 &&
    hzS.sandbox.espStatus().config.updateHz === 120 && hzS.sandbox.espStatus().loop.requestedHz === 120 && hzS.sandbox.espStatus().diag.requestedHz === 120,
    String(hzS.sandbox._everySec));
hzS.sandbox.espSetConfig({ updateHz: 999, boneHz: 999 });
check('updateHz and boneHz are clamped to 5..120 / 1..60', hzS.sandbox.espStatus().config.updateHz === 120 && hzS.sandbox.espStatus().config.boneHz === 60);
check('diag exposes readCalls/skelReads/draw skip counters and loop ms', (() => {
    const st2 = hzS.sandbox.espStatus();
    return st2.diag && typeof st2.diag.readCalls === 'number' && typeof st2.diag.readCallsAvg === 'number' &&
        typeof st2.diag.skelReads === 'number' && typeof st2.diag.skelCached === 'number' && typeof st2.diag.skelRefreshed === 'number' &&
        typeof st2.diag.drawSkipped === 'number' && typeof st2.diag.draws === 'number' && typeof st2.loop.ms === 'number' &&
        typeof st2.diag.requestedHz === 'number' && typeof st2.diag.actualHz === 'number' && typeof st2.diag.loopMs === 'number' &&
        typeof st2.loop.actualHz === 'number' &&
        typeof st2.draw.skipped === 'number';
})());
// v1.1.0: renderFps (default 60; auto = display maximum; 90/120 selectable) + renderer diagnostics in espStatus().render.
const rf = makeSandbox({ demo: true });
rf.tick(); rf.tick();
const rfSt = rf.sandbox.espStatus();
check('renderFps defaults to 60 (scene.targetFps 60) while maximumFramesPerSecond reports 120 on ProMotion',
    rfSt.config.renderFps === '60' && rfSt.render.maximumFramesPerSecond === 120 && rfSt.render.targetFps === 60 &&
    rfSt.orientation.maximumFramesPerSecond === 120 && rf.draws[rf.draws.length - 1].targetFps === 60 &&
    rfSt.render.requestedFps === '60',
    JSON.stringify({ cfg: rfSt.config.renderFps, render: rfSt.render }));
rf.sandbox.espSetConfig({ renderFps: 'auto' }); rf.tick();
check('fixes18 renderFps auto = Canvas stable 60 fps cap (ProMotion 120 is not used) and scene carries targetFps 60',
    rfSt && rf.sandbox.espStatus().render.targetFps === 60 && rf.draws[rf.draws.length - 1].targetFps === 60 &&
    rf.sandbox.espStatus().config.renderFps === 'auto');
rf.sandbox.espSetConfig({ renderFps: '60' }); rf.tick();
check('renderFps 60 caps the draw target at 60 (scene.targetFps + espStatus.render.targetFps)',
    rf.draws[rf.draws.length - 1].targetFps === 60 && rf.sandbox.espStatus().render.targetFps === 60 && rf.sandbox.espStatus().render.requestedFps === '60');
rf.sandbox.espSetConfig({ renderFps: '90' }); rf.tick();
check('fixes18 renderFps 90 is capped to the Canvas 60 fps limit', rf.draws[rf.draws.length - 1].targetFps === 60 && rf.sandbox.espStatus().render.targetFps === 60);
rf.sandbox.espSetConfig({ renderFps: 120 }); rf.tick();
check('fixes18 numeric renderFps 120 override is kept in config but capped to 60 for the Canvas', rf.draws[rf.draws.length - 1].targetFps === 60 &&
    rf.sandbox.espStatus().config.renderFps === '120' && rf.sandbox.espStatus().render.targetFps === 60);
const rfAutoJp = makeSandbox({ demo: true, renderFps: '自動' });
const rfBogus = makeSandbox({ demo: true, renderFps: 'bogus' });
rfAutoJp.tick(); rfBogus.tick();
check('Japanese renderFps 自動 and unknown values map to auto', rfAutoJp.sandbox.espStatus().config.renderFps === 'auto' &&
    rfAutoJp.sandbox.espStatus().render.targetFps === 60 && rfBogus.sandbox.espStatus().config.renderFps === 'auto');
const rfMissing = makeSandbox({ demo: true });
rfMissing.tick();
check('missing renderFps pref falls back to the 60 fps default', rfMissing.sandbox.espStatus().config.renderFps === '60' &&
    rfMissing.draws[rfMissing.draws.length - 1].targetFps === 60);
const ov60 = {
    _shown: false, show() { this._shown = true; return true; }, hide() { this._shown = false; }, reset() { this._shown = false; }, shown() { return this._shown; },
    orientation() { return { rotation: 90, source: 'device', deviceOrientation: 3, statusBarOrientation: 4, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402, maximumFramesPerSecond: 60 }; },
    title() { return 'rdy=1;fps=59.8;dfps=59.6;tfps=60;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
    draw(scene) { this.last = scene; return true; }, status() { return { shown: this._shown }; },
};
const rf60 = makeSandbox({ demo: true, renderFps: '120' }, { overlay: ov60 });
rf60.tick(); rf60.tick();
const rf60St = rf60.sandbox.espStatus();
check('60 Hz device caps renderFps 120 to 60 and parses renderer fps/dfps/tfps diagnostics',
    rf60St.render.maximumFramesPerSecond === 60 && rf60St.render.targetFps === 60 && rf60.sandbox._everySec > 0 &&
    Math.abs(rf60St.render.fps - 59.8) < 1e-6 && Math.abs(rf60St.render.drawFps - 59.6) < 1e-6 && rf60St.render.rendererTargetFps === 60,
    JSON.stringify(rf60St.render));
// v1.0.8: engine carrier diagnostics (socket on MTE iPhones, ane+bulk on 42-bit non-MTE iPads) + recommended rate.
const aneEngine = makeSandbox({ demo: true }, { mem: memStub({ status() { return { engineReady: true, carrier: 'ane+bulk', socketCarrier: false, bulkRead: true }; } }) });
aneEngine.tick();
const aneEngineSt = aneEngine.sandbox.espStatus().engine;
check('espStatus().engine reports the ANE carrier with recommendedUpdateHz 15 and carrier in the status log',
    aneEngineSt && aneEngineSt.carrier === 'ane+bulk' && aneEngineSt.ane === true && aneEngineSt.bulkRead === true &&
    aneEngineSt.socketCarrier === false && aneEngineSt.recommendedUpdateHz === 15 &&
    aneEngine.logs.some(l => l.indexOf('[KnivesESP] engine=') === 0 && l.indexOf('carrier=ane+bulk') > 0),
    JSON.stringify({ e: aneEngineSt, log: aneEngine.logs.filter(l => l.indexOf('carrier=') >= 0)[0] }));
const sockEngine = makeSandbox({ demo: true }, { mem: memStub({ status() { return { engineReady: true, carrier: 'socket', socketCarrier: true, bulkRead: false }; } }) });
sockEngine.tick();
const sockEngineSt = sockEngine.sandbox.espStatus().engine;
check('espStatus().engine reports the socket carrier with recommendedUpdateHz 30',
    sockEngineSt && sockEngineSt.carrier === 'socket' && sockEngineSt.socketCarrier === true && sockEngineSt.ane === false &&
    sockEngineSt.recommendedUpdateHz === 30 && sockEngine.logs.some(l => l.indexOf('carrier=socket') > 0),
    JSON.stringify(sockEngineSt));

// 2b2. Japanese pref labels (new) and old English values (backward compatible) for choice prefs.
const pj = makeSandbox({ demo: true, rotation: '自動', boxStyle: '四角枠', statsPosition: '右上', updateHz: 60 });
const pjCfg = pj.sandbox.espStatus().config;
check('Japanese choice labels map to canonical config (自動, 四角枠, 右上, 60Hz)',
    pjCfg.rotation === 'auto' && pjCfg.boxStyle === 'box' && pjCfg.statsPosition === 'topRight' && pjCfg.updateHz === 60 &&
    Math.abs(pj.sandbox._everySec - 1 / 60) < 1e-9, JSON.stringify({ r: pjCfg.rotation, b: pjCfg.boxStyle, s: pjCfg.statsPosition, h: pjCfg.updateHz }));
pj.tick(); pj.tick();
const pjScene = pj.draws[pj.draws.length - 1];
const pjStats = pjScene.ops.find(o => o.t === 'text' && /players\s+\d+fps/.test(o.s));
check('四角枠 draws rect boxes, 右上 puts stats at the right edge, head circles present',
    pjStats && pjStats.align === 'right' && pjScene.ops.some(o => o.t === 'rect' && o.fill !== true) &&
    !pjScene.ops.some(o => o.t === 'corners') && pjScene.ops.filter(o => o.t === 'circle').length === 8,
    JSON.stringify({ stats: pjStats, types: Array.from(new Set(pjScene.ops.map(o => o.t))) }));
const pj2 = makeSandbox({ demo: true, rotation: '270', boxStyle: 'コーナー枠', statsPosition: '中央上' });
pj2.tick(); pj2.tick();
const pj2Scene = pj2.draws[pj2.draws.length - 1];
const pj2Stats = pj2Scene.ops.find(o => o.t === 'text' && /players\s+\d+fps/.test(o.s));
check('Japanese 270 / コーナー枠 / 中央上 are honoured', pj2Scene.rotation === 270 && pj2Stats && pj2Stats.align === 'center' &&
    pj2Scene.ops.some(o => o.t === 'corners') && pj2.sandbox.espStatus().config.rotation === '270', JSON.stringify({ rot: pj2Scene.rotation, stats: pj2Stats }));
const pjLeft = makeSandbox({ demo: true, statsPosition: '左上' });
check('Japanese statsPosition 左上 maps to topLeft', pjLeft.sandbox.espStatus().config.statsPosition === 'topLeft');
const legacyCfg = makeSandbox({ demo: true, rotation: 'auto', boxStyle: 'corners', statsPosition: 'topLeft' });
check('legacy English choice values stay accepted', legacyCfg.sandbox.espStatus().config.rotation === 'auto' &&
    legacyCfg.sandbox.espStatus().config.boxStyle === 'corners' && legacyCfg.sandbox.espStatus().config.statsPosition === 'topLeft');
const overrideCfg = makeSandbox({ demo: true, rotation: '自動' });
overrideCfg.sandbox.espSetConfig({ boxStyle: 'コーナー枠', statsPosition: '中央上', rotation: '180' });
check('espSetConfig accepts both Japanese and canonical values', overrideCfg.sandbox.espStatus().config.boxStyle === 'corners' &&
    overrideCfg.sandbox.espStatus().config.statsPosition === 'topCenter' && overrideCfg.sandbox.espStatus().config.rotation === '180');

// 2c. Decoders: strict UTF-8 first, Shift-JIS (TextDecoder('shift_jis') or built-in kana/digit table) on invalid UTF-8.
function hexBytes(hex) {
    const out = [];
    for (let i = 0; i < hex.length; i += 2) out.push(parseInt(hex.slice(i, i + 2), 16));
    return Uint8Array.from(out);
}
function hexOf(bytes) { return Array.from(bytes).map(b => (b < 16 ? '0' : '') + b.toString(16)).join(''); }
function decodeCppString(bytes, longForm, withTextDecoder) {
    const addr = 0x10000, dataAddr = 0x20000;
    const payloadHex = hexOf(bytes);
    const mem = memStub({
        readHex(pid, a, len) {
            if (a === addr && len === 0x18) {
                const h = new Uint8Array(0x18);
                if (longForm) {
                    const dv = new DataView(h.buffer);
                    dv.setUint32(0, dataAddr, true); dv.setUint32(4, 0, true);
                    dv.setUint32(8, bytes.length, true); dv.setUint32(12, 0, true);
                    h[0x17] = 0x80;
                } else {
                    h.set(bytes.subarray(0, Math.min(bytes.length, 0x17)));
                    h[0x17] = bytes.length;
                }
                return hexOf(h);
            }
            if (longForm && a === dataAddr && len === bytes.length) return payloadHex;
            if (!longForm && a === addr && len === bytes.length) return payloadHex;
            return null;
        },
    });
    const extra = { mem };
    if (withTextDecoder && typeof TextDecoder === 'function') extra.TextDecoder = TextDecoder;
    return makeSandbox({}, extra).sandbox.propCppStringAt(addr);
}
const decSb = makeSandbox({}).sandbox;
const utf8LongName = '長い名前のプレイヤー_荒野行動_テスト';
const utf8LongBytes = Uint8Array.from(Buffer.from(utf8LongName, 'utf8'));
check('strict UTF-8 rejects overlong, surrogate and truncated sequences',
    decSb.decodeUTF8Strict(hexBytes('c0af')) === null && decSb.decodeUTF8Strict(hexBytes('eda080')) === null &&
    decSb.decodeUTF8Strict(hexBytes('e381')) === null && decSb.decodeUTF8Strict(hexBytes('ff')) === null &&
    decSb.decodeUTF8Strict(hexBytes('f4908080')) === null);
check('strict UTF-8 accepts valid Japanese and 4-byte emoji', decSb.decodeUTF8Strict(utf8LongBytes) === utf8LongName &&
    decSb.decodeUTF8Strict(Uint8Array.from(Buffer.from('a\u{1F600}b', 'utf8'))) === 'a\u{1F600}b');
check('built-in Shift-JIS fallback table decodes hiragana/katakana/half-width/full-width digits/ASCII',
    decSb.decodeShiftJISFallback(hexBytes('82a082a282a4837b83628367')) === 'あいうボット' &&
    decSb.decodeShiftJISFallback(hexBytes('b1b2b3825082518252cedeafc4')) === 'ｱｲｳ１２３ﾎﾞｯﾄ' &&
    decSb.decodeShiftJISFallback(hexBytes('426f7431')) === 'Bot1' &&
    decSb.decodeShiftJISFallback(hexBytes('ff')) === null);
check('propCppStringAt keeps valid UTF-8 player names (long form) unchanged',
    decodeCppString(utf8LongBytes, true, false) === utf8LongName && decodeCppString(utf8LongBytes, true, true) === utf8LongName);
check('propCppStringAt decodes Shift-JIS bot name with TextDecoder when available',
    typeof TextDecoder !== 'function' || decodeCppString(hexBytes('8d7296ec837b83628367'), false, true) === '荒野ボット',
    String(decodeCppString(hexBytes('8d7296ec837b83628367'), false, true)));
check('propCppStringAt Shift-JIS fallback decodes kana bot name without TextDecoder and keeps kanji as replacement',
    decodeCppString(hexBytes('837b83628367'), false, false) === 'ボット' &&
    decodeCppString(hexBytes('8d7296ec837b83628367'), false, false) === '\uFFFD\uFFFDボット',
    String(decodeCppString(hexBytes('8d7296ec837b83628367'), false, false)));
check('propCppStringAt falls back to U+FFFD when neither UTF-8 nor Shift-JIS is valid',
    decodeCppString(hexBytes('ffff'), false, false) === '\uFFFD\uFFFD');

// 2d. Start KRW UI + Game auto-attach (native source checks; ObjC is built only by CI).
const vcM = fs.readFileSync(path.join(root, 'jinsb/ViewController.m'), 'utf8');
const meHM = fs.readFileSync(path.join(root, 'jinsb/MemoryEngine.h'), 'utf8');
const meM = fs.readFileSync(path.join(root, 'jinsb/MemoryEngine.m'), 'utf8');
const mcpM = fs.readFileSync(path.join(root, 'jinsb/MCP.m'), 'utf8');
const startFn = sliceBetween(vcM, '- (void)startEngine {', '- (void)stopEngine {');
const stopFn = sliceBetween(vcM, '- (void)stopEngine {', '// (the respring can take the app down');
check('Log tab adds a Start KRW button wired to startEngine with Start/Stop stacked', /setTitle:@"Start KRW" forState:UIControlStateNormal/.test(vcM) &&
    /action:@selector\(startEngine\)/.test(vcM) && /_startButton\.frame\s*=/.test(vcM) && /_stopButton\.frame\s*=/.test(vcM));
check('Start KRW guards multi-launch and already-running/busy sessions',
    /if \(_krwStarting\) return;/.test(startFn) && /if \(jinsb_engine_running\(\)\)/.test(startFn) && /if \(jinsb_engine_is_busy\(\)\)/.test(startFn) &&
    /KRW session is already running/.test(startFn));
check('Start KRW releases STARTING right after engine_start, then auto-attaches Game without blocking UI/Stop KRW',
    /dispatch_async\(dispatch_get_global_queue\(/.test(startFn) && /int rc = jinsb_engine_start\(&error\);/.test(startFn) &&
    /ss->_krwStarting = NO;/.test(startFn) && /jinsb_engine_attach_game\(&attachError\);/.test(startFn) &&
    startFn.indexOf('jinsb_engine_start(&error)') < startFn.indexOf('ss->_krwStarting = NO;') &&
    startFn.indexOf('ss->_krwStarting = NO;') < startFn.indexOf('jinsb_engine_attach_game(&attachError)') &&
    /jinsb_engine_carrier_name\(\)/.test(startFn) && /ANE slow/.test(startFn) &&
    /Start KRW failed/.test(startFn) && /\[mng\] Start KRW \(Log tab\)/.test(startFn));
check('Start KRW header shows STARTING / OPEN with target and keeps the sbflush panic warning',
    /KRW session STARTING/.test(vcM) && /KRW session OPEN \(%@\) - tap Stop KRW before closing \(crash can panic kernel\)/.test(vcM) &&
    /no target attached/.test(vcM));
check('Stop KRW keeps confirm dialog + jinsb_engine_stop and points idle users to Start KRW',
    /setTitle:@"Stop KRW"/.test(vcM) && /Stop KRW session\?/.test(vcM) && /jinsb_engine_stop\(\)/.test(vcM) &&
    /Always stop the session before closing jinsb/.test(vcM) && /Tap Start KRW, or call MCP run_exploit/.test(stopFn));
check('MemoryEngine exposes bounded jinsb_engine_attach_game (8 s deadline, stop-request interruptible, carrier/ANE-slow logs)',
    /NSDictionary \* _Nullable jinsb_engine_attach_game\(NSString \* _Nullable \* _Nullable error\);/.test(meHM) &&
    /NSDictionary \*jinsb_engine_attach_game\(NSString \*\*error\) \{/.test(meM) &&
    /static const double kMEAttachGameTimeoutS = 8\.0;/.test(meM) &&
    /MEProcessListInternal\(@"Game", kMEAttachGameTimeoutS, &listError\)/.test(meM) &&
    /process listing timed out after %\.1f s/.test(meM) && /auto-attach skipped/.test(meM) &&
    /if \(atomic_load\(&gStopRequested\)\) \{ stopRequested = YES; break; \}/.test(meM) &&
    /if \(deadlineMs > 0 && MEDoubleMs\(\) >= deadlineMs\) \{ timedOut = YES; break; \}/.test(meM) &&
    /\[n isEqualToString:@"Game"\]/.test(meM) && /jinsb_engine_attach\(@\{@"pid": match\[@"pid"\]\}, error\)/.test(meM) &&
    /jinsb_engine_carrier_name/.test(meM) && /ANE slow/.test(meM) &&
    meM.indexOf('MEProcessListInternal(@"Game", kMEAttachGameTimeoutS, &listError)') < meM.indexOf('jinsb_engine_attach(@{@"pid": match[@"pid"]}, error)'));
check('MemoryEngine fixes14: attached pid is verified against allproc, stale attach is cleared, Game is auto re-attached and status/target report clear stale reasons',
    /static BOOL MEValidateAttachedTarget/.test(meM) && /static void MEClearStaleAttach/.test(meM) &&
    /static void MEMaybeScheduleAutoReattach/.test(meM) && /was not found in allproc/.test(meM) &&
    /Game process not running \(stale attach: PID %d %@ was not found in allproc\)/.test(meM) &&
    /stale attach cleared/.test(meM) && /auto re-attach Game triggered/.test(meM) &&
    /auto re-attach Game succeeded/.test(meM) && /com\.shafuneko\.jinsb\.engine\.reattach/.test(meM) &&
    /jinsb_engine_target_status\(void\) \{[\s\S]{0,240}MEValidateAttachedTarget\(&verified, &staleReason\)/.test(meM) &&
    /if \(MESnapshotReady\(\) && jinsb_engine_attached_pid\(\) > 0\) MEValidateAttachedTarget\(NULL, &staleReason\);/.test(meM) &&
    /@"attachedVerified"/.test(meM) && /@"staleAttachCleared"/.test(meM) && /@"staleReason"/.test(meM) &&
    /@"autoAttachDesired"/.test(meM) && /jinsb_engine_attach_game\(&err\)/.test(meM) &&
    /Game process not running/.test(meM) && /atomic_store\(&gAutoAttachDesired, YES\)/.test(meM));
const reattachFn = sliceBetween(vcM, '- (void)reattachGame {', '- (void)startEngine {');
check('Start KRW fixes14: running session with stale/missing target auto re-attaches Game; live target offers Re-attach Game; bounded background attach',
    /if \(!jinsb_engine_running\(\)\)/.test(startFn) || /if \(jinsb_engine_running\(\)\)/.test(startFn) &&
    /jinsb_engine_target_status\(\)/.test(startFn) && /targetIsGame/.test(startFn) &&
    /Re-attach Game/.test(startFn) && /\[self reattachGame\]/.test(startFn) &&
    /session already running, target missing\/stale -> re-attaching Game/.test(startFn) &&
    /jinsb_engine_attach_game\(&attachError\)/.test(reattachFn) && /\[mng\] Re-attach Game: searching/.test(reattachFn) &&
    /Game process not found/.test(reattachFn) && /dispatch_async\(dispatch_get_global_queue/.test(reattachFn) &&
    /Game process not running/.test(startFn));
check('MCP fixes14: attach name=Game uses attach_game (newest pid), run_exploit/run_action auto-attach stale Game, reattach_game action',
    /static void MCPAutoAttachGameIfStale/.test(mcpM) && /jinsb_engine_target_status\(\)/.test(mcpM) &&
    /MCPAutoAttachGameIfStale\(out\)/.test(mcpM) && /MCPAutoAttachGameIfStale\(d\)/.test(mcpM) &&
    /\[name caseInsensitiveCompare:@"Game"\] == NSOrderedSame/.test(mcpM) && /jinsb_engine_attach_game\(&error\)/.test(mcpM) &&
    /attach_game.*reattach_game|reattach_game/.test(mcpM) && /autoAttached/.test(mcpM) &&
    /autoAttachError/.test(mcpM));
check('MCP descriptions mention the Log tab Start KRW button (and auto-attach of Game)',
    (mcpM.match(/Start KRW button/g) || []).length >= 2 && /Log tab's Start KRW button/.test(mcpM));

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
const prefDef = (k) => { const r = pkg.prefs.find((x) => x.key === k); return r ? r.default : undefined; };
const updPref = pkg.prefs.find((x) => x.key === 'updateHz');
const predPref = pkg.prefs.find((x) => x.key === 'predictionMs');
const lwPref = pkg.prefs.find((x) => x.key === 'lineWidth');
const slwPref = pkg.prefs.find((x) => x.key === 'snaplineWidth');
const capPref = pkg.prefs.find((x) => x.key === 'captureProtection');
check('package v1.1.28 prefs defaults: botColor #FF2D95, palette without green, updateHz 60 (slider 5-120), predictionMs 35 (slider 0-80, 0=OFF), renderFps 60 (default), lineWidth 0.5..3 default 1, snaplineWidth 0.25..10 step 0.25 default 1 (independent), labelBackdrop true, showHeadMarker true, headFill false, headColor #FF3B30, captureProtectionMethod 自動, AutoAim defaults OFF/140/頭/bots true/downed false/visibleCheck true, drag center 0.50/0.50 + maxDragPt 120 + noTargetGrace 500ms, maxStepPx 8 (human-priority cap), userOverrideMs 0 (OFF), preset カスタム',
    pkg.version === '1.1.28' && prefDef('botColor') === '#FF2D95' && prefDef('updateHz') === 60 && updPref.min === 5 && updPref.max === 120 && updPref.step === 1 &&
    !!predPref && predPref.kind === 'slider' && predPref.default === 35 && predPref.min === 0 && predPref.max === 80 && predPref.step === 1 &&
    prefDef('statsPosition') === '左上' && prefDef('rotation') === '自動' && prefDef('boxStyle') === 'コーナー枠' && prefDef('renderFps') === '60' &&
    !!lwPref && lwPref.min === 0.5 && lwPref.max === 3 && lwPref.step === 0.25 && lwPref.default === 1 &&
    prefDef('labelBackdrop') === true && pkg.prefs.find(x => x.key === 'labelBackdrop').kind === 'switch' &&
    !!slwPref && slwPref.kind === 'slider' && slwPref.min === 0.25 && slwPref.max === 10 && slwPref.step === 0.25 && slwPref.default === 1 &&
    prefDef('snaplineWidth') === 1 && lwPref.min === 0.5 && lwPref.max === 3 &&
    prefDef('showHeadMarker') === true && prefDef('headFill') === false && prefDef('headColor') === '#FF3B30' && prefDef('showBones') === false &&
    !!capPref && capPref.options.length === 2 && capPref.options[0] === '通常（スクショ・録画に映る）' &&
    capPref.options[1] === '保護（実験的・要実機確認）' && prefDef('captureProtection') === capPref.options[0] &&
    prefDef('captureProtectionMethod') === '自動' &&
    prefDef('palette') === '#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#64D2FF,#BF5AF2,#5AC8FA',
    prefDef('autoAim') === false && prefDef('autoAimRadius') === 140 && prefDef('autoAimShowCircle') === true &&
    prefDef('autoAimTargetPoint') === '頭' && prefDef('autoAimIncludeBots') === true && prefDef('autoAimIncludeDowned') === false &&
    prefDef('autoAimMaxStepPx') === 8 && pkg.prefs.find(x => x.key === 'autoAimMaxStepPx').min === 4 && pkg.prefs.find(x => x.key === 'autoAimMaxStepPx').max === 80 &&
    prefDef('autoAimDeadzonePt') === 6 &&
    prefDef('autoAimDragX') === 0.5 && prefDef('autoAimDragY') === 0.5 && prefDef('autoAimMaxDragPt') === 120 &&
    pkg.prefs.find(x => x.key === 'autoAimDragX').min === 0.35 && pkg.prefs.find(x => x.key === 'autoAimDragX').max === 0.65 &&
    pkg.prefs.find(x => x.key === 'autoAimDragY').min === 0.30 && pkg.prefs.find(x => x.key === 'autoAimDragY').max === 0.70 &&
    pkg.prefs.find(x => x.key === 'autoAimMaxDragPt').min === 20 && pkg.prefs.find(x => x.key === 'autoAimMaxDragPt').max === 160 &&
    prefDef('autoAimNoTargetGraceMs') === 500 && pkg.prefs.find(x => x.key === 'autoAimNoTargetGraceMs').min === 0 &&
    pkg.prefs.find(x => x.key === 'autoAimNoTargetGraceMs').max === 2000 && pkg.prefs.find(x => x.key === 'autoAimNoTargetGraceMs').step === 50 &&
    prefDef('autoAimStickyPx') === 0 && prefDef('autoAimPauseOnUi') === true && prefDef('autoAimPauseOnAds') === false &&
    prefDef('autoAimMaxAngularStepDeg') === 1.5 && prefDef('autoAimUserOverrideMs') === 0 &&
    prefDef('autoAimLead') === true && prefDef('autoAimBulletSpeed') === 800 && prefDef('autoAimLeadMaxMs') === 1200 && prefDef('autoAimGravity') === 0 &&
    prefDef('autoAimColor') === '#00E5FF' && prefDef('autoAimLockColor') === '#FFD60A' && prefDef('visibleCheck') === true &&
    prefDef('autoAimPreset') === 'カスタム' && JSON.stringify(pkg.prefs.find(x => x.key === 'autoAimPreset').options) === JSON.stringify(['カスタム', '控えめ', '標準', '強め']) &&
    JSON.stringify({ v: pkg.version, bot: prefDef('botColor'), hz: prefDef('updateHz'), min: updPref.min, max: updPref.max, render: prefDef('renderFps'), stats: prefDef('statsPosition') }));
// v1.0.7: every pref title is Japanese, choice options are Japanese labels (default is one of them), and the package
// carries grouped NOTE rows (result previews) that the prefs UI shows in the footer.
const jpRe = /[\u3040-\u30ff\u4e00-\u9fff]/;
const settingRows = pkg.prefs.filter((r) => r.kind !== 'note');
const noteRows = pkg.prefs.filter((r) => r.kind === 'note');
check('all setting titles are Japanese and non-empty', settingRows.length >= 20 && settingRows.every((r) => typeof r.title === 'string' && r.title.length > 0 && jpRe.test(r.title)),
    settingRows.filter((r) => !(typeof r.title === 'string' && jpRe.test(r.title))).map((r) => r.key + ':' + r.title).join(' | '));
const choiceRows = settingRows.filter((r) => r.kind === 'choice');
check('choice options are Japanese labels and every default is one of its options',
    choiceRows.length === 8 && choiceRows.every((r) => Array.isArray(r.options) && r.options.length >= 2 && r.options.every((o) => typeof o === 'string' && o.length > 0) && r.options.includes(r.default)),
    JSON.stringify(choiceRows.map((r) => ({ k: r.key, o: r.options, d: r.default }))));
check('choice labels: rotation 自動/0/90/180/270, boxStyle コーナー枠/四角枠, statsPosition 左上/中央上/右上, renderFps 自動/60/90/120',
    JSON.stringify(prefDef('rotation') && pkg.prefs.find((r) => r.key === 'rotation').options) === JSON.stringify(['自動', '0', '90', '180', '270']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'boxStyle').options) === JSON.stringify(['コーナー枠', '四角枠']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'statsPosition').options) === JSON.stringify(['左上', '中央上', '右上']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'renderFps').options) === JSON.stringify(['自動', '60', '90', '120']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'captureProtection').options) === JSON.stringify(['通常（スクショ・録画に映る）', '保護（実験的・要実機確認）']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'captureProtectionMethod').options) === JSON.stringify(['自動', 'textfield', 'textfield_fr', 'textfield_key', 'textfield_reparent', 'textfield_root_reparent', 'textfield_sublayer', 'textfield_subview', 'textfield_pixel', 'textfield_behind', 'textfield_multi', 'window_mask', 'filters', 'all', 'window', 'layersecure']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'autoAimPreset').options) === JSON.stringify(['カスタム', '控えめ', '標準', '強め']) &&
    JSON.stringify(pkg.prefs.find((r) => r.key === 'autoAimTargetPoint').options) === JSON.stringify(['頭', '胴体']));
const notesAll = noteRows.map((r) => r.title || '');
const noteWith = (needle) => notesAll.filter((t) => t.indexOf(needle) >= 0);
check('NOTE rows exist: overview names 荒野行動用ESP, Start KRW and デモ表示',
    noteRows.length >= 9 && noteWith('荒野行動用ESP').length >= 1 && noteWith('Start KRW').length >= 1 && noteWith('デモ表示をON').length >= 1 &&
    noteWith('KRWセッションが開始されるまでESPは完全休止').length >= 1 && noteWith('Stop KRWで再び休止').length >= 1 &&
    noteWith('デモ表示はKRW不要').length >= 1,
    'notes=' + noteRows.length);
check('NOTE rows cover bone lines / head marker (頭を丸で強調, 頭を塗りつぶす, 頭の色, 線の太さ) and mention 人数・車両',
    noteWith('頭→首→肩→両腕→腰→両脚').length >= 1 && noteWith('棒人間').length >= 1 && noteWith('頭を丸で強調').length >= 1 &&
    noteWith('頭を塗りつぶす').length >= 1 && noteWith('頭の色').length >= 1 && noteWith('線の太さ').length >= 1 &&
    noteWith('人数・車両').length >= 1 && noteWith('OFF（既定）は全骨・boneMap・骨キャッシュを読まず').length >= 1 &&
    noteWith('ONは全骨格を読んで').length >= 1 && noteWith('showBones OFFでは軽量head-onlyの実頭座標').length >= 1);
check('NOTE explains captureProtection variants (通常=映る / 保護=実験的secure UITextField方式, auto安全フォールバック, 物理表示優先)',
    noteWith('画面キャプチャ保護').length >= 1 && noteWith('通常（既定）=スクショ・画面録画に映る').length >= 1 &&
    noteWith('保護（実験的・要実機確認）').length >= 1 && noteWith('captureProtectionMethod').length >= 1 &&
    noteWith('textfield_reparent').length >= 1 && noteWith('自動（既定）は安全フォールバック').length >= 1 &&
    noteWith('secure UITextField').length >= 1 && noteWith('textfield_key').length >= 1 &&
    noteWith('textfield_root_reparent').length >= 1 && noteWith('textfield_sublayer').length >= 1 &&
    noteWith('textfield_subview').length >= 1 && noteWith('textfield_pixel').length >= 1 &&
    noteWith('textfield_behind').length >= 1 && noteWith('textfield_multi').length >= 1 &&
    noteWith('window_mask').length >= 1 && noteWith('iPad画面録画＋スクショ＋物理表示の3点').length >= 1 &&
    noteWith('window key').length >= 1 && noteWith('候補が急に減った場合').length >= 1 &&
    noteWith('isSecureTextEntry').length >= 1);
check('NOTE rows cover 枠 / 色 / スナップライン / HP・名前・距離 / 統計・進捗 / 更新レート / デモ',
    noteWith('コーナー枠＝四隅だけの細い枠').length >= 1 && noteWith('四角枠＝通常の枠').length >= 1 && noteWith('味方は常に緑').length >= 1 &&
    noteWith('ピンクの破線＋半透明').length >= 1 && noteWith('画面上端の中央から各対象へ細い線').length >= 1 &&
    noteWith('HPは取得できた対象のみバー表示').length >= 1 && noteWith('名前/距離は既定OFF').length >= 1 &&
    noteWith('検出人数とFPS').length >= 1 && noteWith('進捗を表示').length >= 1 &&
    noteWith('60推奨').length >= 1 && noteWith('5〜120').length >= 1 && noteWith('ANE接続').length >= 1 && noteWith('ダミー8体').length >= 1);
// v1.1.26: below-box label cluster + labelBackdrop NOTE / AutoAim reticle style NOTE.
check('NOTE explains below-box labels (box → HP → name → distance, 16-cell ellipsis, chip, clamp, flip above on bottom edge) and AutoAim reticle states',
    noteWith('名前と距離は枠の下側に中央揃えで表示').length >= 1 &&
    noteWith('HPバー表示時は枠→HPバー→名前→距離の順（重なりなし）').length >= 1 &&
    noteWith('名前は16文字相当（全角は2）で「…」省略、距離はNNm').length >= 1 &&
    noteWith('背景チップ（名前・距離の背景チップ、既定ON）').length >= 1 &&
    noteWith('画面左右はクランプ、下端付近は枠の上へ反転').length >= 1 &&
    noteWith('半透明の黒チップ付きで表示').length >= 1 &&
    noteWith('非ロック中は破線の細い円＋小さい中心点、ロック中は実線の太い円＋大きい中心点').length >= 1);
check('Basic-display NOTE explains snapline head-side endpoint (box top fallback) and snaplineWidth as independent from lineWidth',
    noteWith('終点は対象の頭側で、頭が取れない場合は枠上端中央').length >= 1 &&
    noteWith('スナップラインの太さ（スナップライン専用・既定1.0・範囲0.25〜10・0.25刻み').length >= 1 &&
    noteWith('線の太さとは独立してスナップラインのlwだけを変更').length >= 1 &&
    noteWith('線の太さ（枠・ボーン・頭マーカー・円など）').length >= 1);
check('fixes18 NOTE covers Canvas 60fps (renderFps 60 cap), updateHz default 60 (5-120), async latest-scene coalesce and ANE limits',
    noteWith('描画はCanvas(WKWebView)の安定60fps').length >= 1 && noteWith('描画FPSは60上限').length >= 1 &&
    noteWith('ProMotion端末でも90/120設定は60で動作').length >= 1 && noteWith('既定60推奨').length >= 1 &&
    noteWith('5〜120可').length >= 1 && noteWith('読み取りと描画は非同期').length >= 1 &&
    noteWith('最大60Hz・常に最新のみ').length >= 1 && noteWith('古いsceneは上書き').length >= 1 &&
    noteWith('最後の最新sceneを表示し続けます').length >= 1 && noteWith('ANE carrier').length >= 1 &&
    noteWith('頭打ち').length >= 1 && noteWith('loop fps').length >= 1 && noteWith('描画方式の既定はCanvas').length >= 1 &&
    noteWith('scene送信はevaluateJavaScriptの完了待ちをせず最大60Hz・最新のみで行い、完了コールバック遅延による約2秒周期の停止を防ぎます').length >= 1 &&
    noteWith('速度予測（予測ms、既定35ms・0でOFF）').length >= 1 &&
    noteWith('カメラorigin速度と回転角速度').length >= 1 &&
    noteWith('画面内/近距離(<80m)の敵速度をEMAで推定').length >= 1 &&
    noteWith('描画投影だけをlead秒先へ先読み補間').length >= 1 &&
    noteWith('テレポート/リスポーン/注視カメラ(flag430=1)では予測OFF・リセット').length >= 1 &&
    noteWith('当てやすい・外しやすい・カクつく時は下げるか0').length >= 1 &&
    noteWith('Canvasはscene到着時に即描画（前回から4ms以内はスキップ、rAFも継続）').length >= 1 &&
    noteRows.length >= 9,
    'notes=' + noteRows.length);
// v1.1.27: prefs organized into 12 functional sections (NOTE heading + settings); all 59 setting keys kept once
// (v1.1.25's 57 keys + labelBackdrop after distanceTopN in 基本表示 + autoAimPreset after autoAim).
const expectedSections = [
    { heading: '【基本表示】', keys: ['rotation','boxStyle','showBox','showSnapline','lineWidth','snaplineWidth','showHeadMarker','headFill','headColor','showBones','showHpBar','showNames','showDistance','distanceTopN','labelBackdrop'] },
    { heading: '【描画対象・フィルタ】', keys: ['showTeam','hideBots','maxEntities','maxDistance'] },
    { heading: '【カラー・チームパレット】', keys: ['useTeamPalette','enemyColor','teammateColor','botColor','palette'] },
    { heading: '【ステータス表示】', keys: ['showStats','showBreakdown','statsPosition','showProgress'] },
    { heading: '【パフォーマンス・更新】', keys: ['renderFps','updateHz','predictionMs'] },
    { heading: '【可視チェック】', keys: ['visibleCheck'] },
    { heading: '【オートエイム — 基本】', keys: ['autoAim','autoAimPreset','autoAimRadius','autoAimShowCircle','autoAimColor','autoAimLockColor','autoAimTargetPoint','autoAimIncludeBots','autoAimIncludeDowned'] },
    { heading: '【オートエイム — 追従・強さ】', keys: ['autoAimMaxStepPx','autoAimMaxAngularStepDeg','autoAimDeadzonePt','autoAimStickyPx','autoAimNoTargetGraceMs','autoAimPauseOnUi','autoAimPauseOnAds','autoAimUserOverrideMs'] },
    { heading: '【オートエイム — ドラッグ範囲】', keys: ['autoAimDragX','autoAimDragY','autoAimMaxDragPt'] },
    { heading: '【オートエイム — 弾道偏差（リード）】', keys: ['autoAimLead','autoAimBulletSpeed','autoAimLeadMaxMs','autoAimGravity'] },
    { heading: '【キャプチャ保護】', keys: ['captureProtection','captureProtectionMethod'] },
    { heading: '【開発・デバッグ】', keys: ['demo'] }
];
const expectedKeyOrder = expectedSections.flatMap(s => s.keys);
check('prefs organized into 12 logical sections with NOTE headers and all 59 setting keys kept once in order',
    prefKeys.length === expectedKeyOrder.length && JSON.stringify(prefKeys) === JSON.stringify(expectedKeyOrder) &&
    expectedSections.every(s => notesAll.some(t => t.indexOf(s.heading) === 0)) &&
    pkg.prefs[0].kind === 'note' && pkg.prefs.filter(r => r.kind === 'note').length === expectedSections.length &&
    pkg.prefs.length === prefKeys.length + expectedSections.length,
    JSON.stringify({ keys: prefKeys.length, notes: notesAll.map(t => t.split('】')[0] + '】') }));
const parsedSections = [];
let parsedConsecutiveNote = false, parsedEmptySection = false, prevWasNote = false;
for (const r of pkg.prefs) {
    if (r.kind === 'note') {
        if (prevWasNote) parsedConsecutiveNote = true;
        if (parsedSections.length && parsedSections[parsedSections.length - 1].keys.length === 0) parsedEmptySection = true;
        const m = String(r.title || '').match(/^【[^】]+】/);
        parsedSections.push({ heading: m ? m[0] : '', title: r.title || '', keys: [] });
        prevWasNote = true;
    } else {
        if (!parsedSections.length) parsedEmptySection = true;
        else parsedSections[parsedSections.length - 1].keys.push(r.key);
        prevWasNote = false;
    }
}
if (parsedSections.length && parsedSections[parsedSections.length - 1].keys.length === 0) parsedEmptySection = true;
check('prefs sections are clean: no consecutive NOTE delimiters, no empty sections, every section has settings and matches the expected feature grouping/order',
    !parsedConsecutiveNote && !parsedEmptySection &&
    JSON.stringify(parsedSections.map(s => ({ heading: s.heading, keys: s.keys }))) === JSON.stringify(expectedSections) &&
    parsedSections.every(s => s.title.length > s.heading.length + 20) &&
    new Set(parsedSections.map(s => s.heading)).size === parsedSections.length &&
    new Set(settingRows.map(r => r.title)).size === settingRows.length,
    JSON.stringify({ consecutive: parsedConsecutiveNote, empty: parsedEmptySection, sections: parsedSections.map(s => [s.heading, s.keys.length]), uniqueTitles: new Set(settingRows.map(r => r.title)).size }));
const aaNoteRows = noteRows.filter(r => String(r.title || '').startsWith('【オートエイム — '));
const aaNotesAll = aaNoteRows.map(r => r.title).join('\n');
check('AutoAim NOTE sections document basic / tracking / drag / lead, per-tick max movement tradeoff, 8pt+1.5deg absolute caps, human priority, continuous drag, grace, and id6-only release',
    aaNoteRows.length === 4 &&
    aaNotesAll.includes('1tickあたりの最大移動量。小さいほど人間の操作が優先され、大きいほど吸い付きが強くなる') &&
    aaNotesAll.includes('既定8pt') && aaNotesAll.includes('1.5°/tick') && aaNotesAll.includes('hypot') && aaNotesAll.includes('停止せず') &&
    aaNotesAll.includes('自動でup→base再down') && aaNotesAll.includes('物理タッチ検知') && aaNotesAll.includes('停止判断には使いません') &&
    aaNotesAll.includes('既定120pt') && aaNotesAll.includes('autoAimNoTargetGraceMs（既定500ms）') && aaNotesAll.includes('連続ドラッグ') &&
    aaNotesAll.includes('max-hold') && aaNotesAll.includes('deadzone-idle') && aaNotesAll.includes('予約finger id6限定') &&
    aaNotesAll.includes('cancel-allは使いません') && aaNotesAll.includes('autoAimUserOverrideMs') &&
    aaNotesAll.includes('lead.appliedInAds') && aaNotesAll.includes('predictionMs') && aaNotesAll.includes('既定OFF'),
    JSON.stringify({ notes: aaNoteRows.length, len: aaNotesAll.length }));
const visibleNoteRow = noteRows.find(r => String(r.title || '').startsWith('【可視チェック】'));
check('Visible-check NOTE is an independent section explaining oracle-only exclusion, fallback, AutoAim integration and room for future visibleColor/occludedColor',
    !!visibleNoteRow && visibleNoteRow.title.includes('可視チェック（既定ON）') &&
    visibleNoteRow.title.includes('利用できる場合のみ') && visibleNoteRow.title.includes('ESP描画・AutoAimの両方から除外') &&
    visibleNoteRow.title.includes('フォールバック') && visibleNoteRow.title.includes('visibleColor / occludedColor'),
    visibleNoteRow ? visibleNoteRow.title.slice(0, 120) : 'missing');
const releaseSrc = fs.readFileSync(path.join(root, 'source/tweaks/KnivesESP/tweak.js'), 'utf8');
const bridgeSrc = fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8');
check('AutoAim release is id6-only: no cancel-all fallback, id-scoped up/cancel, id6 guard, bridge forwards id/coords and status diagnostics',
    !/autoAimTouchCall\('cancel', \[\]\)/.test(releaseSrc) &&
    /AutoAim cancel is restricted to its reserved finger id \(cancel-all disabled\)/.test(releaseSrc) &&
    /autoAimTouchCall\('cancel', \[\{ id: fid \}\]\)/.test(releaseSrc) &&
    /autoAimTouchCall\('up', \[upX, upY, \{ id: fid \}\]\)/.test(releaseSrc) &&
    /copts\.id !== autoAim\.fingerId/.test(releaseSrc) &&
    /lastUpAt: autoAim\.lastUpAt/.test(releaseSrc) && /lastCancelAt: autoAim\.lastCancelAt/.test(releaseSrc) &&
    /cancelAllCount:/.test(releaseSrc) &&
    /touch\[@"up"\] = \^JSValue \*\(JSValue \*xV, JSValue \*yV, JSValue \*opts\)/.test(bridgeSrc) &&
    /touch\[@"cancel"\] = \^JSValue \*\(JSValue \*opts\)/.test(bridgeSrc) &&
    !/touchinject_cancel_all/.test(bridgeSrc) &&
    /@"scope": @"owned"/.test(bridgeSrc) &&
    /touchinject_phase\(@"cancel", NAN, NAN, n\.intValue, nil, nil\)/.test(bridgeSrc) &&
    /t\.cancel=function\(o\)\{return c\(o\|\|\{\}\);\};/.test(bridgeSrc) &&
    /t\.up=function\(x,y,o\)\{return u\(x,y,o\|\|\{\}\);\};/.test(bridgeSrc),
    JSON.stringify({ noCancelAll: !/autoAimTouchCall\('cancel', \[\]\)/.test(releaseSrc), guard: /AutoAim cancel is restricted/.test(releaseSrc) }));
check('prefs defaults unchanged for core display/perf/capture keys',
    prefDef('demo') === false && prefDef('showBox') === true && prefDef('showSnapline') === true &&
    prefDef('showHpBar') === true && prefDef('showNames') === false && prefDef('showDistance') === false &&
    prefDef('showTeam') === true && prefDef('hideBots') === false && prefDef('maxEntities') === 24 && prefDef('maxDistance') === 500 &&
    prefDef('distanceTopN') === 5 && prefDef('useTeamPalette') === false && prefDef('enemyColor') === '#FFFFFF' &&
    prefDef('teammateColor') === '#30D158' && prefDef('showStats') === true && prefDef('showBreakdown') === true &&
    prefDef('showProgress') === true && prefDef('updateHz') === 60 && prefDef('renderFps') === '60' &&
    prefDef('lineWidth') === 1 && prefDef('snaplineWidth') === 1 && prefDef('labelBackdrop') === true && prefDef('showHeadMarker') === true && prefDef('headFill') === false && prefDef('predictionMs') === 35 &&
    prefDef('headColor') === '#FF3B30' && prefDef('showBones') === false && prefDef('captureProtection') === '通常（スクショ・録画に映る）');
const scriptLoadM = fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8');
const sourcesLogM = fs.readFileSync(path.join(root, 'jinsb/Sources.m'), 'utf8');
check('script_load syncs Sources installed package (prefs/version/name) from explicit prefs, package/meta, package JSON URL, or sibling package.json',
    /package\.json/.test(scriptLoadM) && /URLByAppendingPathComponent:@"package\.json"/.test(scriptLoadM) &&
    /\[obj\[@"script"\] isKindOfClass:NSString\.class\]/.test(scriptLoadM) && /pkg\[@"prefs"\] = prefs;/.test(scriptLoadM) &&
    /pkgMeta\[@"prefs"\]/.test(scriptLoadM) && /sources_store_script_package\(pkg, enabled, &storeError\)/.test(scriptLoadM) &&
    /pkg\[@"version"\] = version;/.test(scriptLoadM) && /script_load synced Sources package/.test(scriptLoadM) &&
    /prefs_count/.test(scriptLoadM) && /prefs=%lu/.test(sourcesLogM));

// 4. Native ScriptCanvas orientation mapping (both UIDeviceOrientation and UIInterfaceOrientation use numeric
//    1->0, 2->180, 3->90 (home button right), 4->270 (home button left); nursehound calibration).
const canvasM = fs.readFileSync(path.join(root, 'tweak_sources/ScriptCanvas/ScriptCanvas.m'), 'utf8');
function mapFunction(name) {
    const m = canvasM.match(new RegExp('static int ' + name + '\\([^)]*\\)\\s*\\{([\\s\\S]*?)\\n\\}'));
    return m ? m[1] : '';
}
for (const fn of ['sc_map_device_orientation', 'sc_map_ui_orientation']) {
    const body = mapFunction(fn);
    const cases = {};
    for (const cm of body.matchAll(/case\s+(\d+)\s*:\s*return\s+(-?\d+)\s*;/g)) cases[cm[1]] = Number(cm[2]);
    check(fn + ' maps 1->0, 2->180, 3->90, 4->270', cases['1'] === 0 && cases['2'] === 180 && cases['3'] === 90 && cases['4'] === 270, JSON.stringify(cases));
}
check('orientation detection uses SpringBoard activeInterfaceOrientation first', /sc_map_ui_orientation\(active\),\s*src\s*=\s*1/.test(canvasM) && /activeInterfaceOrientation/.test(canvasM));
check('orientation detection enables UIDevice orientation notifications', canvasM.indexOf('beginGeneratingDeviceOrientationNotifications') >= 0);
check('orientation detection has FBSOrientationObserver and device/scene/last fallbacks', canvasM.indexOf('FBSOrientationObserver') >= 0 && /sc_map_device_orientation\(dev\)/.test(canvasM) && /gHaveRotation/.test(canvasM));
check('ScriptCanvas keeps touch pass-through in both canvas and native modes (AXUIPassiveWindow, hitTest nil, forced remote hitTest, scrollView/WKWebView interaction disabled)',
    canvasM.indexOf('AXUIPassiveWindow') >= 0 && canvasM.indexOf('hitTest:withEvent:') >= 0 &&
    /sc_force_remote_hit_test_nil/.test(canvasM) && /sc_reinforce_passthrough/.test(canvasM) &&
    /sc_disable_interaction_recursive/.test(canvasM) &&
    /sv\.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;/.test(canvasM) &&
    /sv\.scrollEnabled = NO;/.test(canvasM) && /sv\.userInteractionEnabled = NO;/.test(canvasM) &&
    /wv\.userInteractionEnabled = NO;/.test(canvasM) && /sv\.insetsLayoutMarginsFromSafeArea = NO;/.test(canvasM));

// 4b. Fixes11 native ScriptCanvas renderer: CoreGraphics ops -> shared-memory bitmap -> SpringBoard CALayer,
//     CADisplayLink driver with public preferredFrameRateRange, scene-change-only throttled redraw, diagnostics.
function sliceBetween(src, start, end) {
    const i = src.indexOf(start);
    if (i < 0) return '';
    const j = end ? src.indexOf(end, i + start.length) : -1;
    return src.slice(i, j > i ? j : src.length);
}
const infoPlistM = fs.readFileSync(path.join(root, 'jinsb/Info.plist'), 'utf8');
check('Info.plist enables ProMotion high frame rates (CADisableMinimumFrameDurationOnPhone = YES)',
    /<key>CADisableMinimumFrameDurationOnPhone<\/key>\s*<true\/>/.test(infoPlistM));
check('ScriptCanvas keeps the fixes11-18 native CoreGraphics renderer as experimental (shared-memory bitmap + CALayer; Canvas is the default renderer)',
    /CGBitmapContextCreate/.test(canvasM) && /CGBitmapContextCreateImage/.test(canvasM) && /CGContextMoveToPoint/.test(canvasM) &&
    /CGContextAddEllipseInRect/.test(canvasM) && /CGContextFillPath/.test(canvasM) && /CGContextStrokePath/.test(canvasM) &&
    /CTLineCreateWithAttributedString/.test(canvasM) && /CGImageRelease/.test(canvasM) && /setContents:/.test(canvasM) &&
    /jinsb_canvas_%d_%u\.bin/.test(canvasM) && /#define SC_SLOTS 3/.test(canvasM) && /MAP_SHARED/.test(canvasM) &&
    /gSlotCtx\[SC_SLOTS\]/.test(canvasM) && /sc_teardown_native/.test(canvasM) &&
    /static int gRendererMode;.*0 = Canvas \(WKWebView, default\), 1 = native CoreGraphics \(experimental\)/.test(canvasM) &&
    /gRendererMode == 0\) return sc_webview_status\(\);/.test(canvasM));
check('ScriptCanvas CADisplayLink driver: SpringBoard twin target sc_displayTick, main run loop, public preferredFrameRateRange only',
    /CADisplayLink \*gDisplayLink/.test(canvasM) && /\[CADisplayLink displayLinkWithTarget:gRoot selector:@selector\(sc_displayTick:\)\]/.test(canvasM) &&
    /addToRunLoop:\[NSRunLoop mainRunLoop\] forMode:NSRunLoopCommonModes/.test(canvasM) &&
    /- \(void\)sc_displayTick:\(id\)link \{ \(void\)link; sc_display_link_tick\(\); \}/.test(canvasM) &&
    /sc_remote_set_frame_rate\(id object, float lo, float hi, float preferred\)/.test(canvasM) &&
    /respondsToSelector:@selector\(setPreferredFrameRateRange:\)/.test(canvasM) &&
    /sc_update_display_link_rate/.test(canvasM) && /preferredFrameRateRange=%\.0f\/%\.0f\/%\.0f applied=%d driver=%s/.test(canvasM) &&
    !/sc_probe_frame_rate_api/.test(canvasM) && !/class_copyMethodList/.test(canvasM) && !/_setPreferredFrameRateRange:/.test(canvasM) &&
    !/sc_apply_frame_rate_preferences/.test(canvasM) && !/gFrameRateSetCandidate/.test(canvasM));
check('ScriptCanvas native renderer redraws only on new scene and throttles to scene.targetFps (dirty/gating)',
    /gNeedsDraw/.test(canvasM) && /gPendingScene/.test(canvasM) && /gLastDrawTime/.test(canvasM) &&
    /if \(gActiveScene && gNeedsDraw && !gHiddenForRecording\)/.test(canvasM) && /1\.0 \/ target - 0\.00025/.test(canvasM) &&
    /sc_num\(pend\[@"targetFps"\], 0\.0\)/.test(canvasM) && /sc_num\(pend\[@"rotation"\], 0\)/.test(canvasM) &&
    /gActiveScene = pend;/.test(canvasM) && /sc_num\(scene\[@"rotation"\], 0\)/.test(canvasM));
check('ScriptCanvas native renderer keeps the measured rotation transforms (90/270/180/0) and canvas y-down coordinates',
    /CGContextTranslateCTM\(ctx, 0, \(CGFloat\)gBufH\);\s*CGContextScaleCTM\(ctx, \(CGFloat\)gRenderScale, \(CGFloat\)-gRenderScale\);/.test(canvasM) &&
    /if \(rot == 90\) \{ CGContextTranslateCTM\(ctx, \(CGFloat\)W, 0\); CGContextRotateCTM\(ctx, \(CGFloat\)M_PI_2\); \}/.test(canvasM) &&
    /if \(rot == 270\) \{ CGContextTranslateCTM\(ctx, 0, \(CGFloat\)H\); CGContextRotateCTM\(ctx, \(CGFloat\)-M_PI_2\); \}/.test(canvasM) &&
    /if \(rot == 180\) \{ CGContextTranslateCTM\(ctx, \(CGFloat\)W, \(CGFloat\)H\); CGContextRotateCTM\(ctx, \(CGFloat\)M_PI\); \}/.test(canvasM));
check('ScriptCanvas fixes14 transform fix: y-flip translation is in device pixels (gBufH) so logical coords at dpr2/3 map to the same position as WebView/dpr1',
    /CGContextTranslateCTM\(ctx, 0, \(CGFloat\)gBufH\);/.test(canvasM) && /CGContextScaleCTM\(ctx, \(CGFloat\)gRenderScale, \(CGFloat\)-gRenderScale\)/.test(canvasM) &&
    /scale=1 so H == gBufH accidentally; dpr2 shifted every logical coordinate/.test(canvasM) &&
    !/CGContextTranslateCTM\(ctx, 0, \(CGFloat\)H\);\s*\n\s*CGContextScaleCTM/.test(canvasM));
check('ScriptCanvas fixes12 Retina scale: device UIScreen scale drives gRenderScale/buffer/CTM/contentsScale/viewport dpr (no fixed 1.0)',
    /UIScreen \*screen = \[UIScreen mainScreen\]/.test(canvasM) && /double sc = \(double\)screen\.scale/.test(canvasM) &&
    /gRenderScale = rs;/.test(canvasM) && /gBufW = \(int\)lround\(w \* gRenderScale\)/.test(canvasM) &&
    /gBufH = \(int\)lround\(h \* gRenderScale\)/.test(canvasM) && /gLayer\.contentsScale = \(CGFloat\)gRenderScale/.test(canvasM) &&
    /gDpr = gRenderScale/.test(canvasM) && /@"rendererScale": @\(scaleSnap\)/.test(canvasM) &&
    /@"renderScale": @\(scaleSnap\)/.test(canvasM) && /@"pixelWidth": @\(bufWSnap\)/.test(canvasM) &&
    /@"pixelHeight": @\(bufHSnap\)/.test(canvasM) && !/SC_RENDER_SCALE/.test(canvasM));
const renderSceneFn = sliceBetween(canvasM, 'static BOOL sc_render_scene(NSDictionary *scene)', 'static NSString *sc_build_title_locked');
check('ScriptCanvas fixes18 present: no persistent CGImage reuse; every frame creates a NEW remote CGImage from the shared-memory provider (CGImageCreate -> setContents -> CGImageRelease) with legacy per-frame fallback',
    /CGDataProviderCreateWithData/.test(canvasM) && /gSlotProvider\[SC_SLOTS\]/.test(canvasM) &&
    !/gSlotImage/.test(canvasM) && !/gSlotHasImages/.test(canvasM) && !/zeroCopySharedCGImage/.test(canvasM) &&
    /uint64_t imgT = sc_remote_create_cgimage\(\(uint64_t\)gBufW, \(uint64_t\)gBufH, \(uint64_t\)gBufStride,\s*gShmColorSpace, SC_BITMAP_INFO, gSlotProvider\[slot\]\);/.test(renderSceneFn) &&
    /rl_m\(gLayerRemote, "setContents:", 1, imgT\);/.test(renderSceneFn) && /rl_c\("CGImageRelease", 1, imgT\);/.test(renderSceneFn) &&
    /gPresentModeRequested != 2 && gSlotProvidersReady && gSlotProvider\[slot\]/.test(renderSceneFn) &&
    /CGBitmapContextCreate/.test(renderSceneFn) && /CGBitmapContextCreateImage/.test(renderSceneFn) &&
    /gLegacyPresentCalls\+\+/.test(renderSceneFn) && /gPresentCalls\+\+/.test(renderSceneFn) &&
    /gPresentFallbackCount\+\+/.test(renderSceneFn) &&
    /rl_log\(@"\[scriptcanvas\] zeroCopyNewImage CGImageCreate failed; falling back to legacy per-frame bitmap copy/.test(renderSceneFn) &&
    /zeroCopyNewImage/.test(canvasM) && /legacyCGBitmapCopy/.test(canvasM) && /remoteCallsPerFrame/.test(canvasM) &&
    /CGImageRelease/.test(canvasM) && /CGDataProviderRelease/.test(canvasM));
check('ScriptCanvas fixes18 present diagnostics + runtime switch: presentMode/presentModeRequested/presentFallbackCount/providersReady and setPresentMode binding (auto/zeroCopyNewImage/legacy)',
    /@"presentMode": presentEffSnapStr/.test(canvasM) && /@"presentModeRequested": presentReqSnapStr/.test(canvasM) &&
    /@"presentFallbackCount": @\(\(double\)presentFallbackSnap\)/.test(canvasM) && /@"providersReady": @\(slotProvidersSnap \? YES : NO\)/.test(canvasM) &&
    /@"zeroCopyNewImage"/.test(canvasM) && /@"legacyCGBitmapCopy"/.test(canvasM) && /@"none"/.test(canvasM) &&
    /"zeroCopyNewImage"/.test(canvasM) && /"legacyCGBitmapCopy"/.test(canvasM) && /"auto"/.test(canvasM) &&
    /void script_canvas_set_present_mode\(NSString \*mode\)/.test(canvasM) && /NSString \*script_canvas_present_mode\(void\)/.test(canvasM) &&
    /sc_present_mode_parse/.test(canvasM) && /presentMode=%@ \(effective=%@\)/.test(canvasM) &&
    /script_canvas_set_present_mode/.test(fs.readFileSync(path.join(root, 'jinsb/ScriptCanvas.h'), 'utf8')) &&
    /script_canvas_present_mode/.test(fs.readFileSync(path.join(root, 'jinsb/ScriptCanvas.h'), 'utf8')) &&
    /overlay\[@"setPresentMode"\]/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /script_canvas_set_present_mode\(mode\)/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /overlay\[@"presentMode"\]/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /script_canvas_present_mode\(\)/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /gPresentModeEffective = \(gSlotProvidersReady && gPresentModeRequested != 2\) \? 1 : 2;/.test(canvasM) &&
    /gPresentModeEffective == 1 \? @"zeroCopyNewImage\(3 remote calls\/frame\)" : @"legacyCGBitmapCopy\(5 remote calls\/frame\)"/.test(canvasM));
check('ScriptCanvas fixes12 draw timing breakdown + text caches (font/CTLine) + native diagnostics',
    /gDrawClearMs/.test(canvasM) && /gDrawRenderMs/.test(canvasM) && /gDrawPresentMs/.test(canvasM) &&
    /gLastClearMs = \(tc1 - tc0\) \* 1000\.0/.test(canvasM) && /gLastPresentMs/.test(canvasM) &&
    /@"clearMs": @\(clearMsSnap\), @"renderMs": @\(renderMsSnap\)/.test(canvasM) &&
    /@"presentMs": @\(presentMsSnap\)/.test(canvasM) && /@"sceneParseMs": @\(ewma\)/.test(canvasM) &&
    /sc_font_cached/.test(canvasM) && /sc_line_cached/.test(canvasM) && /gLineCache\[SC_LINE_CACHE\]/.test(canvasM) &&
    /sc_text_cache_clear/.test(canvasM) && /memset\(baseLocal, 0, gSlotSize\)/.test(canvasM) &&
    /@"native": @\{/.test(canvasM) && /@"presentMode":/.test(canvasM) && /@"textCache":/.test(canvasM));
check('ScriptCanvas native ops implement line/poly/circle(fill)/rect/corners/text + dash + rgba colors (headFill circle included)',
    /\[t isEqualToString:@"text"\]/.test(canvasM) && /\[t isEqualToString:@"line"\]/.test(canvasM) &&
    /\[t isEqualToString:@"poly"\]/.test(canvasM) && /\[t isEqualToString:@"circle"\]/.test(canvasM) &&
    /\[t isEqualToString:@"rect"\] \|\| \[t isEqualToString:@"corners"\]/.test(canvasM) &&
    /BOOL fill = \[o\[@"fill"\] isKindOfClass:NSNumber\.class\] && \[o\[@"fill"\] boolValue\];/.test(canvasM) &&
    /if \(fill\) \{\s*CGContextSetRGBFillColor\(ctx, col\.r, col\.g, col\.b, col\.a\);\s*CGContextFillPath\(ctx\);/.test(canvasM) &&
    /CGContextSetLineDash/.test(canvasM) && /strncmp\(s, "rgba\(", 5\)/.test(canvasM) && /s\[0\] == '#'/.test(canvasM) &&
    /kCTStrokeWidthAttributeName/.test(canvasM) && /Helvetica-Bold/.test(canvasM) && /Menlo-Bold/.test(canvasM) &&
    /\[align isEqualToString:@"center"\]/.test(canvasM) && /maxw/.test(canvasM));
check('ScriptCanvas draw_json parses/validates scene JSON and stores it for the native tick (no JS/evaluateJavaScript)',
    /NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError/.test(canvasM) && /#define SC_MAX_OPS 4096u/.test(canvasM) &&
    /gPendingScene = scene;/.test(canvasM) && /gPendingGen\+\+/.test(canvasM) && /gPushes\+\+/.test(canvasM) &&
    /gLastBytes = \(long\)json\.length;/.test(canvasM) && /invalid scene JSON/.test(canvasM) && /scene has too many ops/.test(canvasM));
check('ScriptCanvas API compatibility: show/hide/reset/loadHTML/eval/title kept; loadHTML ignored and eval no-op in native mode',
    /void script_canvas_set_owner/.test(canvasM) && /NSString \*script_canvas_owner/.test(canvasM) &&
    /BOOL script_canvas_show\(NSString \*\*error\)/.test(canvasM) && /void script_canvas_hide\(void\)/.test(canvasM) &&
    /void script_canvas_reset\(void\)/.test(canvasM) && /BOOL script_canvas_shown\(void\)/.test(canvasM) &&
    /BOOL script_canvas_draw_json\(NSString \*json, NSString \*\*error\)/.test(canvasM) &&
    /BOOL script_canvas_load_html\(NSString \*html, NSString \*\*error\)/.test(canvasM) &&
    /BOOL script_canvas_eval\(NSString \*js, NSString \*\*error\)/.test(canvasM) && /NSString \*script_canvas_title\(void\)/.test(canvasM) &&
    /NSDictionary \*script_canvas_orientation\(void\)/.test(canvasM) && /NSDictionary \*script_canvas_status\(void\)/.test(canvasM) &&
    /custom HTML is ignored by the native CoreGraphics renderer \(API kept for compatibility\)/.test(canvasM) &&
    /JavaScript evaluation is a no-op in the native renderer \(API kept for compatibility\)/.test(canvasM) &&
    /gCustomHTML = html\.length \? \[html copy\] : nil;/.test(canvasM));
const scStatusFn = sliceBetween(canvasM, 'NSDictionary *script_canvas_status', '\0');
check('ScriptCanvas status exposes native mode/driver, preferredFrameRateRange on CADisplayLink, targetFps/drawFps and preserved diagnostics',
    /@"mode": @"native"/.test(scStatusFn) && /@"renderer": @"native"/.test(scStatusFn) && /@"rendererMode": @"native"/.test(scStatusFn) &&
    /@"driver": gUseTimerDriver \? @"timer" : \(gDisplayLink \? @"CADisplayLink" : @"none"\)/.test(scStatusFn) &&
    /@"fps": @\(fps\)/.test(scStatusFn) && /@"drawFps": @\(dfps\)/.test(scStatusFn) && /@"targetFps": @\(target\)/.test(scStatusFn) &&
    /@"maximumFramesPerSecond": @\(sc_device_max_fps\(\)\)/.test(scStatusFn) &&
    /@"preferredFrameRateRange": @\{/.test(scStatusFn) && /@"min": @\(gPrefFpsMin\), @"max": @\(gPrefFpsMax\), @"preferred": @\(gPrefFpsPreferred\)/.test(scStatusFn) &&
    /@"applied": @\(gPrefFpsApplied \? YES : NO\), @"selector": @\(gPrefFpsSelector\)/.test(scStatusFn) &&
    /@"renderRotation": @\(rrot\)/.test(scStatusFn) && /@"viewport": @\{/.test(scStatusFn) && /@"titleSeen": @\(titleSeen \? YES : NO\)/.test(scStatusFn) &&
    /@"pushes": @\(pushes\)/.test(scStatusFn) && /@"dropped": @\(dropped\)/.test(scStatusFn) && /@"backpressured": @\(backpressured \? YES : NO\)/.test(scStatusFn) &&
    /@"last_scene_bytes": @\(lastBytes\)/.test(scStatusFn) && /@"layerId":/.test(canvasM) &&
    /@"webviewId": gRendererMode == 0 \? \[NSString stringWithFormat:@"0x%llx", \(unsigned long long\)gWebViewRemote\] : @"0x0"/.test(canvasM));
check('ScriptCanvas native title string matches KnivesESP parser (rdy/fps/dfps/tfps/draw/ops/rot/vw/vh/dpr + mode=native)',
    /@"rdy=1;fps=%\.1f;dfps=%\.1f;tfps=%\.0f;draw=%\.2f;ops=%d;rot=%d;vw=%\.0f;vh=%\.0f;dpr=%\.2f;vvo=%\.0f,%\.0f;vvh=%\.0f;mode=native;driver=%@"/
        .test(canvasM) && /sc_build_title_locked/.test(canvasM) && /NSString \*script_canvas_title\(void\)/.test(canvasM));
const driverStopFn = sliceBetween(canvasM, 'static void sc_stop_driver(void)', '// CADisplayLink target callback');
const driverLinkTickFn = sliceBetween(canvasM, 'static void sc_display_link_tick(void)', 'static void sc_start_fallback_timer');
const driverTimerFn = sliceBetween(canvasM, 'static void sc_start_fallback_timer(void)', 'static uint64_t sc_remote_symbol_pointer');
const driverSchedFn = sliceBetween(canvasM, 'static void sc_schedule_display_link(', 'static BOOL sc_try_create_display_link');
const driverTryFn = sliceBetween(canvasM, 'static BOOL sc_try_create_display_link(', 'static void sc_use_timer_driver');
const driverUseFn = sliceBetween(canvasM, 'static void sc_use_timer_driver(', 'static void sc_check_driver_health');
const driverHealthFn = sliceBetween(canvasM, 'static void sc_check_driver_health(void)', '// ---------------- screen recording visibility');
const driverProbeBranch = sliceBetween(driverTryFn, 'if (timerActive) {', 'gSetupTime = now;');
check('ScriptCanvas fixes17 driver: silent CADisplayLink gets ONE recreate then falls back to the render-queue timer (no 3-failure wait, no overlay rebuild, no endless recreate loop)',
    /dispatch_source_t gFallbackTimer/.test(canvasM) && /sc_use_timer_driver/.test(canvasM) &&
    /sc_start_fallback_timer/.test(canvasM) && /sc_check_driver_health/.test(canvasM) &&
    /sc_render_queue/.test(canvasM) && /dispatch_queue_create\("com\.shafuneko\.jinsb\.scriptcanvas\.render"/.test(canvasM) &&
    /BOOL noTicks = \(gTotalTicks == 0 && gSetupTime > 0 && now - gSetupTime > 1\.0\);/.test(driverHealthFn) &&
    /BOOL staleTicks = \(gLastLinkTickTime > 0 && now - gLastLinkTickTime > 1\.0\);/.test(driverHealthFn) &&
    /if \(gSilentRecreates >= 1\) \{/.test(driverHealthFn) &&
    /sc_use_timer_driver\(@"CADisplayLink silent \(background\?\)"\);/.test(driverHealthFn) &&
    /gDisplayLinkRecreates\+\+;/.test(driverHealthFn) &&
    /display driver: CADisplayLink silent -> recreate \(%d\/1, tickAge=%.2fs creates=%d failures=%d; timer fallback next if still silent\)/.test(driverHealthFn) &&
    /if \(!sc_try_create_display_link\(@"recreate silent"\)\) \{\s*sc_use_timer_driver\(@"CADisplayLink recreate failed"\);/.test(driverHealthFn) &&
    !/gDisplayLinkFailures >= 3/.test(canvasM) && !/gDisplayLinkFailures >= 3/.test(driverHealthFn) &&
    !/overlay\.reset|script_canvas_reset|script_canvas_hide/.test(driverHealthFn) &&
    /sc_use_timer_driver\(@"CADisplayLink missing"\)/.test(driverHealthFn));
check('ScriptCanvas fixes17 driver: timer driver keeps drawing; CADisplayLink probes never cancel the timer on creation and only promote after a real tick',
    /dispatch_source_set_event_handler\(gFallbackTimer, \^\{ sc_display_tick\(\); \}\)/.test(driverTimerFn) &&
    /sc_set_driver_reason\("timer %d Hz \(dedicated render queue; CADisplayLink probe does not stop the timer\)", hz\);/.test(driverTimerFn) &&
    /timer keeps drawing; CADisplayLink probe\/retry never stops it; NOT rl_tweak_queue/.test(driverTimerFn) &&
    /NSEC_PER_SEC \/ \(uint64_t\)hz/.test(driverTimerFn) &&
    /gLastLinkTickTime = now;/.test(driverLinkTickFn) && /gLinkTicksSinceCreate\+\+;/.test(driverLinkTickFn) &&
    /if \(gUseTimerDriver\) return;/.test(driverLinkTickFn) && /sc_display_tick\(\);/.test(driverLinkTickFn) &&
    /gUseTimerDriver = YES;/.test(driverProbeBranch) && /CADisplayLink probe created/.test(driverProbeBranch) &&
    /timer keeps drawing/.test(driverProbeBranch) && !/dispatch_source_cancel/.test(driverProbeBranch) &&
    !/gFallbackTimer = nil/.test(driverProbeBranch) && !/gUseTimerDriver = NO/.test(driverProbeBranch) &&
    !/dispatch_source_cancel/.test(driverTryFn) && !/gFallbackTimer = nil/.test(driverTryFn) &&
    !/gSilentRecreates = 0/.test(driverTryFn) && /gSilentRecreates = 0;/.test(driverLinkTickFn) &&
    /gDisplayLinkProbe = timerActive \? YES : NO;/.test(driverTryFn) &&
    /display driver recovered: CADisplayLink ticking \(probe ticks=%d, timer stopped\)/.test(driverHealthFn) &&
    /if \(gLinkTicksSinceCreate <= 0 \|\| gLastLinkTickTime <= 0 \|\| n2 - gLastLinkTickTime > 0\.75\) return;/.test(driverHealthFn) &&
    /dispatch_source_cancel\(gFallbackTimer\); gFallbackTimer = nil;/.test(driverHealthFn) &&
    /now - gLastDisplayLinkTry >= 5\.0/.test(driverHealthFn) &&
    /CADisplayLink probe created/.test(driverTryFn) &&
    /gDriverFallbackCount\+\+;/.test(driverUseFn) && /gDisplayLinkProbe = NO;/.test(driverUseFn) &&
    /gDisplayLinkValid = NO; gDisplayLinkPaused = NO; gDisplayLinkProbe = NO;/.test(driverStopFn));
check('ScriptCanvas fixes17 driver: CADisplayLink is added to SpringBoard main run loop with SpringBoard NSRunLoopCommonModes via the remote bridge (proxy addToRunLoop kept as fallback)',
    /static uint64_t sc_remote_symbol_pointer\(const char \*symbol\)/.test(canvasM) &&
    /rl_c\("dlsym", 2, \(uint64_t\)\(int64_t\)-2, rl_cstr\(symbol\)\)/.test(canvasM) &&
    /rl_c\("memcpy", 3, t, addr, 8ull\)/.test(canvasM) && /containsString:@"String"/.test(canvasM) &&
    /rl_m\(rlcls, "mainRunLoop", 0\)/.test(driverSchedFn) &&
    /sc_remote_symbol_pointer\("NSRunLoopCommonModes"\)/.test(driverSchedFn) &&
    /sc_remote_symbol_pointer\("kCFRunLoopCommonModes"\)/.test(driverSchedFn) &&
    /rl_m\(lr, "addToRunLoop:forMode:", 2, sbRunLoop, sbMode\);/.test(driverSchedFn) &&
    /SpringBoard-main\(0x%llx\)\+NSRunLoopCommonModes\(0x%llx\)/.test(driverSchedFn) &&
    /\[link addToRunLoop:\[NSRunLoop mainRunLoop\] forMode:NSRunLoopCommonModes\];/.test(driverSchedFn) &&
    /strlcat\(gDriverRunloop, "; proxy addToRunLoop", sizeof gDriverRunloop\);/.test(driverSchedFn) &&
    /sc_schedule_display_link\(link\);/.test(driverTryFn) &&
    /@"driverReason":/.test(canvasM) && /@"displayLinkValid":/.test(canvasM) && /@"displayLinkRecreates":/.test(canvasM) &&
    /@"displayLinkFailures":/.test(canvasM) && /@"lastTickAgeMs":/.test(canvasM) && /@"fallbackTimer":/.test(canvasM) &&
    /@"overheadMs": @\(overheadMsSnap\)/.test(canvasM) &&
    /@"displayLinkTicks": @\(linkTicksSnap\)/.test(canvasM) && /@"displayLinkProbe": @\(dlinkProbeSnap \? YES : NO\)/.test(canvasM) &&
    /@"displayLinkSilentRecreates": @\(silentRecreatesSnap\)/.test(canvasM) && /@"lastLinkTickAgeMs":/.test(canvasM) &&
    /@"driverFallbackCount": @\(driverFallbackSnap\)/.test(canvasM) && /@"driverRunloop": driverRunloopSnap/.test(canvasM));
const scriptCanvasH = fs.readFileSync(path.join(root, 'jinsb/ScriptCanvas.h'), 'utf8');
const scriptMBind = fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8');
const capApplyFn = sliceBetween(canvasM, 'static BOOL sc_apply_capture_protection(BOOL enable)', 'void script_canvas_set_capture_protection');
const capMakeFn = sliceBetween(canvasM, 'static UITextField *sc_make_secure_field(', 'static void sc_layout_secure_field');
const capFieldFn = sliceBetween(canvasM, 'static BOOL sc_apply_secure_field_method(', 'static void sc_capture_hierarchy_restore');
const capHierFn = sliceBetween(canvasM, 'static void sc_capture_hierarchy_restore(', 'static void sc_capture_remove_fields');
const capRemoveFn = sliceBetween(canvasM, 'static void sc_capture_remove_fields(', 'static void sc_capture_restore_key_window');
const capKeyFn = sliceBetween(canvasM, 'static void sc_capture_restore_key_window(', 'static void sc_capture_verify_restore');
const capUndoFn = sliceBetween(canvasM, 'static void sc_capture_protection_undo(', 'static NSString *sc_capture_method_norm');
const capVerifyFn = sliceBetween(canvasM, 'static void sc_capture_verify_restore(', 'static void sc_capture_clear_apply_diag');
const capNormFn = sliceBetween(canvasM, 'static NSString *sc_capture_method_norm(', 'static BOOL sc_apply_capture_protection');
const capFrFn = sliceBetween(canvasM, 'static BOOL sc_secure_field_become_fr(', 'static void sc_capture_set_kind');
const capProbeFn = sliceBetween(canvasM, 'static void sc_probe_capture_candidates(', 'static BOOL sc_find_bool_setter');
const capRemoveFieldsFn = sliceBetween(canvasM, 'static void sc_capture_remove_fields(', 'static void sc_capture_restore_key_window');
check('ScriptCanvas fixes14/16 capture protection API: safe auto fallback, undo-before-apply, failed composition restores normal rendering',
    /script_canvas_set_capture_protection/.test(scriptCanvasH) && /script_canvas_capture_protection/.test(scriptCanvasH) &&
    /script_canvas_set_capture_protection_method/.test(scriptCanvasH) &&
    /overlay\[@"setCaptureProtection"\]/.test(scriptMBind) && /script_canvas_set_capture_protection\(mode\)/.test(scriptMBind) &&
    /overlay\[@"captureProtection"\]/.test(scriptMBind) && /overlay\[@"setCaptureProtectionMethod"\]/.test(scriptMBind) &&
    /script_canvas_set_capture_protection\(NSString \*mode\)/.test(canvasM) &&
    /auto fallback: normal rendering; choose experimental captureProtectionMethod/.test(capApplyFn) &&
    /capture protection requested with method=auto -> normal rendering fallback/.test(capApplyFn) &&
    /method=auto/.test(capApplyFn) && /sc_capture_protection_undo\(\);/.test(capApplyFn) &&
    /secure field mode %@ could not be configured; falling back to normal rendering/.test(capApplyFn) &&
    /sc_capture_clear_apply_diag\(\);/.test(capApplyFn) &&
    !/f\.alpha = 0\.01/.test(canvasM) &&
    /composition configured \(not proof of screenshot\/recording exclusion\); verify on device: iPad recording \+ screenshot \+ physical display/.test(capApplyFn));
check('ScriptCanvas fixes16 captureProtectionMethod normalization accepts all secure-text-field candidates + auxiliary setters',
    ['textfield_fr', 'textfield_key', 'textfield_reparent', 'textfield_root_reparent', 'textfield_sublayer', 'textfield_subview',
     'textfield_pixel', 'textfield_behind', 'textfield_multi', 'window_mask', 'textfield', 'filters', 'layersecure', 'window', 'all']
        .every((tok) => capNormFn.indexOf('@"' + tok + '"') >= 0) &&
    /return @"auto";/.test(capNormFn) && /@"自動"/.test(capNormFn));
check('ScriptCanvas fixes16 secure field flags: secureTextEntry=YES, alpha=1, hidden=NO, text content, empty inputView, clear colors, full frame or 1x1, no user interaction',
    /f\.secureTextEntry = YES;/.test(capMakeFn) && /f\.alpha = 1\.0;/.test(capMakeFn) && /f\.hidden = NO;/.test(capMakeFn) &&
    /f\.backgroundColor = opaqueWhite \? \[UIColor whiteColor\] : \[UIColor clearColor\];/.test(capMakeFn) &&
    /f\.textColor = \[UIColor clearColor\];/.test(capMakeFn) && /f\.tintColor = \[UIColor clearColor\];/.test(capMakeFn) &&
    /f\.text = @" ";/.test(capMakeFn) && /f\.clipsToBounds = fullFrame \? YES : NO;/.test(capMakeFn) &&
    /f\.inputView = emptyInput;/.test(capMakeFn) && /f\.userInteractionEnabled = NO;/.test(capMakeFn) &&
    /f\.layer\.masksToBounds = fullFrame \? YES : NO;/.test(capMakeFn) &&
    /sc_make_secure_field\(CGRectMake\(0, 0, 1, 1\), NO, NO\)/.test(capFieldFn) && /frame = pixel \? CGRectMake\(0, 0, 1, 1\) : full;/.test(capFieldFn));
check('ScriptCanvas fixes16 candidate placements: front/behind/multi, root/window reparent, canvas under secure canvas/field layer/subview host, window.layer.mask',
    /\[gWin addSubview:f\]/.test(capFieldFn) && /\[gWin insertSubview:f atIndex:0\]/.test(capFieldFn) &&
    /\[gWin insertSubview:f0 atIndex:0\]/.test(capFieldFn) && /\[gWin addSubview:f1\]/.test(capFieldFn) && /\[gWin addSubview:f2\]/.test(capFieldFn) &&
    /\[primary addSubview:host\]/.test(capFieldFn) && /\[primary bringSubviewToFront:host\]/.test(capFieldFn) &&
    /rl_m\(wsuper, "addSublayer:", 1, fl\);/.test(capFieldFn) && /rl_m\(canvas, "addSublayer:", 1, wl\);/.test(capFieldFn) &&
    /rl_m\(canvas, "addSublayer:", 1, rootLayer\);/.test(capFieldFn) &&
    /rl_m\(canvas, "addSublayer:", 1, gLayerRemote\);/.test(capFieldFn) &&
    /rl_m\(hl, "addSublayer:", 1, gLayerRemote\);/.test(capFieldFn) &&
    /rl_m\(fl, "removeFromSuperlayer", 0\);/.test(capFieldFn) && /rl_m\(wl, "setMask:", 1, fl\);/.test(capFieldFn) &&
    /setMasksToBounds:", 1, 0ull/.test(capFieldFn) && /window\.layer\.mask=secure UITextField\.layer/.test(capFieldFn) &&
    /sc_find_secure_canvas/.test(capFieldFn) && /sc_capture_set_kind\(1, "window\.layer->fieldCanvas"\)/.test(capFieldFn) &&
    /sc_capture_set_kind\(2, "root\.layer->fieldCanvas"\)/.test(capFieldFn) &&
    /sc_capture_set_kind\(5, "canvas\.layer->fieldSubview"\)/.test(capFieldFn) && /sc_capture_set_kind\(7, "window\.layer\.mask=field\.layer"\)/.test(capFieldFn));
check('ScriptCanvas fixes16 firstResponder/window key candidates with guarded makeKeyWindow/resignKeyWindow restore',
    /becomeFirstResponder/.test(capFrFn) && /isFirstResponder/.test(capFrFn) && /\[gWin makeKeyWindow\]/.test(capFrFn) &&
    /respondsToSelector:@selector\(makeKeyWindow\)/.test(capFrFn) && /respondsToSelector:@selector\(keyWindow\)/.test(capFrFn) &&
    /gPrevKeyWindow = prev;/.test(capFrFn) && /useKey = YES;/.test(capFieldFn) && /useFR = NO;/.test(capFieldFn) &&
    /\[prev makeKeyWindow\]/.test(capKeyFn) && /\[gWin resignKeyWindow\]/.test(capKeyFn) && /gCaptureMadeKey = NO;/.test(capKeyFn));
check('ScriptCanvas fixes16 restore: masks/filters/setters undone, window/root/canvas layers back to original superlayers, fields resigned+removed, key window restored, restore verified',
    /gCaptureWinSetter, 1, 0ull/.test(capUndoFn) && /gCaptureLayerSetter, 1, 0ull/.test(capUndoFn) &&
    /rl_m\(gMaskTargetRemote, "setMask:", 1, gMaskOrigRemote\);/.test(capUndoFn) &&
    /sc_capture_hierarchy_restore\(\);/.test(capUndoFn) && /gLayer\.filters = nil/.test(capUndoFn) &&
    /sc_capture_remove_fields\(\);/.test(capUndoFn) && /sc_capture_restore_key_window\(\);/.test(capUndoFn) &&
    /sc_capture_verify_restore\(\);/.test(capUndoFn) && /gCaptureProtectedActive = NO;/.test(capUndoFn) &&
    /capture protection undo: composition removed, normal rendering restored/.test(capUndoFn) &&
    /rl_m\(wl, "removeFromSuperlayer", 0\);/.test(capHierFn) && /rl_m\(gOrigWinLayerSuper, "addSublayer:", 1, wl\);/.test(capHierFn) &&
    /rl_m\(rl, "removeFromSuperlayer", 0\);/.test(capHierFn) && /rl_m\(gOrigRootLayerSuper, "addSublayer:", 1, rl\);/.test(capHierFn) &&
    /rl_m\(gLayerRemote, "removeFromSuperlayer", 0\);/.test(capHierFn) && /rl_m\(rootLayer, "addSublayer:", 1, gLayerRemote\);/.test(capHierFn) &&
    /gLayer\.frame = gOrigCanvasFrame;/.test(capHierFn) &&
    /\[f resignFirstResponder\]/.test(capRemoveFieldsFn) && /\[f removeFromSuperview\]/.test(capRemoveFieldsFn) &&
    /gSecureFields = nil;/.test(capRemoveFieldsFn) && /gSecureField = nil;/.test(capRemoveFieldsFn) &&
    /restore: ok=%d windowLayerSuper=0x%llx\(orig=0x%llx\) rootLayerSuper=0x%llx\(windowLayer=0x%llx\) canvasLayerSuper=0x%llx\(rootLayer=0x%llx\) windowMask=0x%llx rootMask=0x%llx filters=0x%llx fieldsLeft=%d keyWindow=%d/.test(capVerifyFn) &&
    /rl_log\(@"\[scriptcanvas\] capture step: %s", gCaptureRestoreInfo\)/.test(capVerifyFn));
check('ScriptCanvas fixes16 probe/status diagnostics: UITextField probe, method/config/fields/mask/hierarchy/restore/note keys, captureVerified=false, auxiliary _setSecure setters',
    /"UITextField"/.test(capProbeFn) && /for \(int i = 0; i < 8; i\+\+\)/.test(capProbeFn) &&
    /sc_probe_capture_candidates/.test(canvasM) && /gCaptureMethod\[2048\]/.test(canvasM) && /gCaptureNote/.test(canvasM) &&
    /gLayer\.filters = @\[@"secure"\]/.test(canvasM) && /gLayer\.filters = nil/.test(canvasM) &&
    /CAFilter class available=%d/.test(capApplyFn) && /auxiliary/.test(capApplyFn) &&
    /@"captureFirstResponder":/.test(canvasM) && /@"captureWindowKey":/.test(canvasM) && /@"captureFieldAlpha":/.test(canvasM) &&
    /@"captureFieldHidden":/.test(canvasM) && /@"captureFieldFrame":/.test(canvasM) && /@"captureFieldCount":/.test(canvasM) &&
    /@"captureFieldTextLen":/.test(canvasM) && /@"captureFieldInputViewEmpty":/.test(canvasM) &&
    /@"captureHierarchy":/.test(canvasM) && /@"captureFieldInfo":/.test(canvasM) && /@"captureFieldMode":/.test(canvasM) &&
    /@"captureLayerReparentKind":/.test(canvasM) && /@"captureWindowLayerReparented":/.test(canvasM) &&
    /@"captureRootLayerReparented":/.test(canvasM) && /@"captureCanvasReparented":/.test(canvasM) &&
    /@"captureReparented":/.test(canvasM) && /@"captureMask":/.test(canvasM) && /@"captureMaskApplied":/.test(canvasM) &&
    /@"captureFilters":/.test(canvasM) && /@"captureWindowSetter":/.test(canvasM) && /@"captureLayerSetter":/.test(canvasM) &&
    /@"captureRestore":/.test(canvasM) && /@"captureNote":/.test(canvasM) && /@"captureConfigured":/.test(canvasM) &&
    /@"captureVerified": @NO/.test(canvasM) && /@"captureProtectionMethod": script_canvas_capture_protection_method\(\)/.test(canvasM) &&
    /@"captureProbeDone":/.test(canvasM) && /@"captureSupported":/.test(canvasM) && /@"captureDisabled":/.test(canvasM) &&
    /@"captureProtected":/.test(canvasM) && /captureMethod/.test(canvasM) && /captureCandidates/.test(canvasM) &&
    /@"通常（スクショ・録画に映る）"/.test(canvasM) && /@"保護（実験的・要実機確認）"/.test(canvasM) &&
    !/setValue:.*forKey:@"secure"/.test(canvasM));
check('ScriptCanvas default renderer is the WKWebView Canvas (mode=webview, driver=rAF) with experimental native kept and AXUIPassiveWindow pass-through',
    /static int gRendererMode;.*0 = Canvas \(WKWebView, default\)/.test(canvasM) &&
    /@interface WKWebView : UIView/.test(canvasM) && /sc_setup_webview/.test(canvasM) && /sc_teardown_webview/.test(canvasM) &&
    /evaluateJavaScript:code completionHandler:/.test(canvasM) && /loadHTMLString:/.test(canvasM) &&
    /@"mode": @"webview"/.test(canvasM) && /@"driver": @"rAF"/.test(canvasM) && /@"renderer": @"webview"/.test(canvasM) &&
    /AXUIPassiveWindow/.test(canvasM) && /sc_ensure_window/.test(canvasM) && /sc_force_remote_hit_test_nil/.test(canvasM) &&
    /sc_reinforce_passthrough/.test(canvasM) && /script_canvas_set_renderer_mode/.test(canvasM));
// 4c. Fixes18 Canvas (WKWebView) default renderer + latest-scene coalescing pipeline.
const wvSetupFn = sliceBetween(canvasM, 'static BOOL sc_setup_webview(', 'static void sc_webview_flush_latest(unsigned long serial);');
const wvSendFn = sliceBetween(canvasM, 'static BOOL sc_webview_request_send_locked(double now)', 'static BOOL sc_webview_draw_json(NSString *json, NSString **error)');
const wvDrawFn = sliceBetween(canvasM, 'static BOOL sc_webview_draw_json(', '// ---------------- native renderer lifecycle');
const wvPollFn = sliceBetween(canvasM, 'static void sc_webview_poll_title(void)', 'static void sc_teardown_webview(void)');
const wvTeardownFn = sliceBetween(canvasM, 'static void sc_teardown_webview(void)', 'static BOOL sc_setup_webview');
const wvFrFn = sliceBetween(canvasM, 'static BOOL sc_apply_canvas_frame_rate_range(id view)', 'static void sc_scene_reset_locked');
const wvStatusFn = sliceBetween(canvasM, 'static NSDictionary *sc_webview_status(void)', 'NSDictionary *script_canvas_status(void)');
check('ScriptCanvas fixes18 Canvas default setup: transparent touch-through WKWebView on AXUIPassiveWindow, inset adjustment Never, safe-area off, HTML loaded, rAF/60fps frame-rate cap applied',
    /static int gRendererMode;/.test(canvasM) && /@interface WKWebView : UIView/.test(canvasM) &&
    /\[\(WKWebView \*\)wvAlloc initWithFrame:gBounds configuration:cfg\]/.test(wvSetupFn) &&
    /wv\.opaque = NO;/.test(wvSetupFn) && /wv\.backgroundColor = \[UIColor clearColor\];/.test(wvSetupFn) &&
    /wv\.userInteractionEnabled = NO;/.test(wvSetupFn) &&
    /sv\.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;/.test(wvSetupFn) &&
    /sv\.contentInset = UIEdgeInsetsZero;/.test(wvSetupFn) && /sv\.insetsLayoutMarginsFromSafeArea = NO;/.test(wvSetupFn) &&
    /\[gRoot addSubview:wv\];/.test(wvSetupFn) &&
    /NSString \*html = gCustomHTML\.length \? gCustomHTML : script_canvas_html\(\);/.test(wvSetupFn) &&
    /\[wv loadHTMLString:html baseURL:nil\];/.test(wvSetupFn) &&
    /sc_reinforce_passthrough\(\);/.test(wvSetupFn) && /renderer=webview mode=webview driver=rAF cap=%dfps/.test(wvSetupFn) &&
    /#define SC_CANVAS_MAX_FPS 60/.test(canvasM) &&
    /float cap = \(float\)SC_CANVAS_MAX_FPS;/.test(wvFrFn) && /const float lo = cap, hi = cap, preferred = cap;/.test(wvFrFn) &&
    /sc_apply_canvas_frame_rate_range\(gWin\);/.test(wvSetupFn) && /sc_apply_canvas_frame_rate_range\(gRoot\);/.test(wvSetupFn) &&
    /sc_apply_canvas_frame_rate_range\(wv\);/.test(wvSetupFn) && /sc_apply_canvas_frame_rate_range\(wv\.scrollView\)/.test(wvSetupFn));
check('ScriptCanvas fixes19 non-blocking latest-scene send: draw_json overwrites one pending scene (coalesced++), sends newest at <=60Hz with evaluateJavaScript:completionHandler:nil (no completion gating, no 500ms timeout), delayed flush for the next frame slot, generation-safe teardown',
    /if \(gLatestSceneJSON != nil\) gCoalesced\+\+;/.test(wvDrawFn) &&
    /gLatestSceneJSON = \[json copy\];\s*gSceneSeq\+\+;\s*gSceneLastAt = now;\s*gPushes\+\+;/.test(wvDrawFn) &&
    /kick = sc_webview_request_send_locked\(now\);/.test(wvDrawFn) && /if \(kick\) sc_webview_send_latest_now\(\);/.test(wvDrawFn) &&
    /#define SC_CANVAS_SEND_MIN_MS 15\.0/.test(canvasM) && !/SC_SEND_TIMEOUT_S/.test(canvasM) &&
    !/gSendInFlight/.test(canvasM) && !/gSendStartedAt/.test(canvasM) && !/completionHandler:\^/.test(canvasM) &&
    /double sinceMs = gLastSendDispatchAt > 0 \? \(now - gLastSendDispatchAt\) \* 1000\.0 : 1e9;/.test(wvSendFn) &&
    /if \(sinceMs >= SC_CANVAS_SEND_MIN_MS\) return YES;/.test(wvSendFn) &&
    /gFlushScheduled = YES;\s*gSceneDelayed\+\+;\s*unsigned long serial = \+\+gFlushSerial;/.test(wvSendFn) &&
    /dispatch_after\(dispatch_time\(DISPATCH_TIME_NOW, \(int64_t\)\(delayMs \* 1e6\)\), rl_tweak_queue\(\), \^\{ sc_webview_flush_latest\(serial\); \}\);/.test(wvSendFn) &&
    /static void sc_webview_flush_latest\(unsigned long serial\)/.test(wvSendFn) &&
    /if \(serial != gFlushSerial\) return;/.test(wvSendFn) && /gFlushScheduled = NO;/.test(wvSendFn) &&
    /if \(sinceMs >= SC_CANVAS_SEND_MIN_MS - 1\.0\) kick = YES;/.test(wvSendFn) &&
    /gLatestSceneJSON = nil;/.test(wvSendFn) && /gSentSeq = seq;/.test(wvSendFn) && /gSceneSends\+\+;/.test(wvSendFn) &&
    /gLastSendDispatchAt = now; gLastSendAt = now;/.test(wvSendFn) &&
    /NSString \*code = \[NSString stringWithFormat:@"window\.__frame\(%@\);", json\];/.test(wvSendFn) &&
    /\[wv evaluateJavaScript:code completionHandler:nil\];/.test(wvSendFn) &&
    /if \(sinceMs < SC_CANVAS_SEND_MIN_MS - 1\.0\) \{\s*\/\/ Too early for the next 60 Hz slot: keep the newest scene pending and schedule a flush\.\s*sc_webview_request_send_locked\(now\);/.test(wvSendFn) &&
    /gFlushSerial\+\+;/.test(canvasM) &&
    /gWebViewGen\+\+;\s*sc_scene_reset_locked\(\);/.test(wvTeardownFn) &&
    /window\.__frame=function\(scene\)\{S=scene;recvSeq\+\+;renderNow\(performance\.now\(\),true\);\}/.test(html) && !/dirty/.test(html));
check('ScriptCanvas fixes18 WebView title/status: parses fps/dfps/tfps/draw/ops/rot/lhz, exposes mode=webview driver=rAF plus pushes/sends/coalesced/sceneSeq/last_scene_age_ms/loopHz and capture/record compatibility',
    /if \(\[k isEqualToString:@"lhz"\]\) gSceneLoopHz = \[val doubleValue\];/.test(wvPollFn) &&
    /@"mode": @"webview"/.test(wvStatusFn) && /@"renderer": @"webview"/.test(wvStatusFn) &&
    /@"driver": @"rAF"/.test(wvStatusFn) && /@"engine": @"latest-scene-coalesce"/.test(wvStatusFn) &&
    /@"fps": @\(fps\)/.test(wvStatusFn) && /@"drawFps": @\(dfps\)/.test(wvStatusFn) && /@"targetFps": @\(target\)/.test(wvStatusFn) &&
    /@"pushes": @\(pushes\)/.test(wvStatusFn) && /@"sends": @\(sends\)/.test(wvStatusFn) &&
    /@"coalesced": @\(coalesced\)/.test(wvStatusFn) && /@"sceneSeq": @\(seq\)/.test(wvStatusFn) &&
    /@"sentSeq": @\(sentSeq\)/.test(wvStatusFn) && /@"last_scene_age_ms": @\(sceneAge\)/.test(wvStatusFn) &&
    /@"loopHz": @\(loopHz\)/.test(wvStatusFn) && /@"pending": @\(pending \? YES : NO\)/.test(wvStatusFn) &&
    /@"sendEngine": @"latest-60hz-nil-completion"/.test(wvStatusFn) && /@"sendMinIntervalMs": @\(SC_CANVAS_SEND_MIN_MS\)/.test(wvStatusFn) &&
    /@"inFlight": @NO/.test(wvStatusFn) && /@"scheduled": @\(flushScheduled \? YES : NO\)/.test(wvStatusFn) &&
    /@"delayedSends": @\(delayed\)/.test(wvStatusFn) && /@"send_timeouts": @\(timeouts\)/.test(wvStatusFn) &&
    /@"send_rtt_ms": @\(rtt\)/.test(wvStatusFn) && /@"send_ewma_ms": @\(ewma\)/.test(wvStatusFn) &&
    /@"last_send_ms": @\(lastSendMs\)/.test(wvStatusFn) && /@"last_send_age_ms":/.test(wvStatusFn) &&
    /@"captureProtection": capModeSnap/.test(wvStatusFn) && /@"captureMethod": capMethod/.test(wvStatusFn) &&
    /@"captureMethodHint": capHint/.test(wvStatusFn) && /@"captureCandidates": @"none \(webview canvas: no probing\)"/.test(wvStatusFn) &&
    /@"recording": @\(gCaptured \? YES : NO\)/.test(wvStatusFn) && /@"recordMode": recordModeSnap/.test(wvStatusFn) &&
    /@"hiddenForRecording": @\(gHiddenForRecording \? YES : NO\)/.test(wvStatusFn) &&
    /@"preferredFrameRateRange": @\{/.test(wvStatusFn) && /@"viewport": @\{/.test(wvStatusFn) && /@"window": sc_window_dict\(\)/.test(wvStatusFn));
const evalBranchFn = sliceBetween(canvasM, 'BOOL script_canvas_eval(NSString *js, NSString **error)', 'NSString *script_canvas_title(void)');
check('ScriptCanvas fixes19 eval hotfix path: overlay.eval(window.__frame(...)) uses completionHandler:nil and tracks scene pushes/sends (evalSceneSends, pushes/sends/sceneSeq/last_scene_age_ms/send_ewma_ms) while clearing any pending draw_json scene',
    /BOOL sceneFrame = \[js hasPrefix:@"window\.__frame\("\];/.test(evalBranchFn) &&
    /@try \{ \[gWebView evaluateJavaScript:js completionHandler:nil\]; \}/.test(evalBranchFn) &&
    /if \(sceneFrame\) \{/.test(evalBranchFn) &&
    /if \(gLatestSceneJSON != nil\) gCoalesced\+\+;\s*gLatestSceneJSON = nil;/.test(evalBranchFn) &&
    /gPushes\+\+; gSceneSeq\+\+; gSentSeq = gSceneSeq; gSceneSends\+\+; gEvalSceneSends\+\+;/.test(evalBranchFn) &&
    /gSceneLastAt = now; gLastSendAt = now; gLastSendDispatchAt = now; gLastBytes = \(long\)js\.length;/.test(evalBranchFn) &&
    /gLastSendMs = send;/.test(evalBranchFn) &&
    /gEvalSceneSends = 0;/.test(canvasM) && /@"evalSceneSends": @\(evalSends\)/.test(wvStatusFn) &&
    !/completionHandler:\^/.test(canvasM));
check('ScriptCanvas fixes18 renderer mode switch: webview (default canvas) / native (experimental) API, draw/title/status/loadHTML/eval branch to Canvas, AppEngine headers regenerated',
    /void script_canvas_set_renderer_mode\(NSString \*mode\)/.test(canvasM) && /NSString \*script_canvas_renderer_mode\(void\)/.test(canvasM) &&
    /sc_renderer_mode_parse/.test(canvasM) && /if \(gRendererMode == 0\) return sc_webview_draw_json\(json, error\);/.test(canvasM) &&
    /if \(gRendererMode == 0\) return sc_webview_status\(\);/.test(canvasM) &&
    /if \(gRendererMode == 0\) \{\s*if \(!gWebView\) return @"";/.test(canvasM) &&
    /if \(gRendererMode == 0\) \{\s*if \(gWebView\) \{/.test(canvasM) &&
    /script_canvas_set_renderer_mode/.test(fs.readFileSync(path.join(root, 'jinsb/ScriptCanvas.h'), 'utf8')) &&
    /overlay\[@"setRendererMode"\]/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /overlay\[@"rendererMode"\]/.test(fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8')) &&
    /script_canvas_set_renderer_mode/.test(fs.readFileSync(path.join(root, 'jinsb/AppEngine/AppEngine1.h'), 'utf8')) &&
    /script_canvas_renderer_mode/.test(fs.readFileSync(path.join(root, 'jinsb/AppEngine/AppEngine1.h'), 'utf8')));

// 5. Native mem bindings are read-only and restricted to the attached target process.
const scriptM = fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8');
check('mem bindings read through jinsb_engine_read_fast only', (scriptM.match(/jinsb_engine_read_fast\(/g) || []).length >= 5 && !/jinsb_engine_read_memory/.test(scriptM));
check('mem read helpers guard the pid with mem_pid_is_target', (scriptM.match(/mem_pid_is_target\(pid\)/g) || []).length >= 6 && /pid == attached/.test(scriptM));
check('Script.m binds no memory write primitive', !/jinsb_engine_(set_value|write_memory|write_bytes|pm_write)/.test(scriptM));
check('Script.m every() timer floor allows 120 Hz (0.004 s; the old 0.02 s floor capped timers at 50 Hz) and device.maxFps is exposed',
    /if \(seconds < 0\.004\) seconds = 0\.004;/.test(scriptM) && !/if \(seconds < 0\.02\)/.test(scriptM) && /@"maxFps": @\(\(double\)UIScreen\.mainScreen\.maximumFramesPerSecond\)/.test(scriptM));

// 5b. M1 iPad Inject panic fix (target.m): kernelUsesMTE comes from hw.optional.arm.FEAT_MTE when available, else
//     from the machine family (iPad* -> NO, iPhone* -> YES); no build-restricted iPad13,16/17 list; logged at init.
const targetM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/target.m'), 'utf8');
const targetH = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/target.h'), 'utf8');
const krwM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw.m'), 'utf8');
const krwSocketM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_socket.m'), 'utf8');
const mteFn = sliceBetween(targetM, 'BOOL KRWKernelUsesMTE(', 'static void KRWUseTemplates');
check('target: KRWKernelUsesMTE prefers sysctl hw.optional.arm.FEAT_MTE (value != 0)',
    /sysctlbyname\("hw\.optional\.arm\.FEAT_MTE", &value, &size, NULL, 0\) == 0/.test(mteFn) && /return value != 0;/.test(mteFn) && /"sysctl"/.test(mteFn));
check('target: fallback is hw.machine family (iPad* -> NO, iPhone* -> YES, unknown -> NO) with no build list',
    /strncmp\(machine, "iPad", 4\) == 0\) return NO;/.test(mteFn) && /strncmp\(machine, "iPhone", 6\) == 0\) return YES;/.test(mteFn) &&
    /return NO;\s*\}\s*$/.test(mteFn) && !/KRWIsIPadAir5M1/.test(targetM + targetH) && !/iPad13,16/.test(targetM) &&
    !/24A446|24A437|24A435|iPad13,17/.test(mteFn) && !/kern\.osversion/.test(mteFn) && /"machine"/.test(mteFn));
check('target: KRWTargetConfigure sets kernelUsesMTE from KRWKernelUsesMTE and target.h declares it',
    /const BOOL kernelUsesMTE = KRWKernelUsesMTE\(NULL, NULL\);/.test(targetM) &&
    /configured\.kernelUsesMTE = kernelUsesMTE;/.test(targetM) &&
    /FOUNDATION_EXPORT BOOL KRWKernelUsesMTE\(\s*int \* _Nullable featMTE,\s*NSString \* _Nullable \* _Nullable source\);/.test(targetH));
check('krw.m logs kernelUsesMTE with machine/build/FEAT_MTE/source', /KRW target derived: ANE subtype %u \(%@\/%@\), kernelUsesMTE=%d \(detected=%d, FEAT_MTE=%@, source=%@\)/.test(krwM));
check('socket carrier pointer tagging stays gated on kernelUsesMTE (42-bit MTE vs canonical/PAC stripping)',
    /bits == 42 && kernelUsesMTE \?/.test(krwSocketM) && /const BOOL kernelUsesMTE = _target\.kernelUsesMTE;/.test(krwSocketM) &&
    /SocketPreflightPointer\(raw, vaBits, kernelUsesMTE\)/.test(krwSocketM));

// 5b2. Fixes5: after attach on a non-MTE 42-bit iPad, live kernel pointers still carry PAC signatures in bits 59:56.
//       KRWCanonicalizeKernelAddress strips them for every carrier when kernelUsesMTE == NO; MTE kernels keep tags.
const krwUtilM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_util.m'), 'utf8');
const krwUtilH = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_util.h'), 'utf8');
const krwInternalH = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_internal.h'), 'utf8');
const krwAneReadM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_ane_read.m'), 'utf8');
const krwAneWriteM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_ane_write.m'), 'utf8');
const krwBulkM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_bulk.m'), 'utf8');
const canonFn = sliceBetween(krwUtilM, 'uint64_t KRWCanonicalizeKernelAddress(', 'NSString *KRWHex64');
check('krw_util: KRWCanonicalizeKernelAddress masks to 42 bits and sign-extends bit 41 only for 42-bit non-MTE kernels',
    /uint64_t KRWCanonicalizeKernelAddress\(uint64_t address, uint32_t vaBits,\s*BOOL kernelUsesMTE\)/.test(krwUtilM) &&
    /if \(vaBits != 42 \|\| kernelUsesMTE\) return address;/.test(canonFn) &&
    /if \(\(address >> 40\) == UINT64_C\(0xfffffd\)\) return address;/.test(canonFn) &&
    /const uint64_t mask = \(UINT64_C\(1\) << 42\) - 1;/.test(canonFn) &&
    /uint64_t value = address & mask;/.test(canonFn) &&
    /if \(value & \(UINT64_C\(1\) << 41\)\) value \|= ~mask;/.test(canonFn) &&
    /uint64_t KRWCanonicalizeKernelAddress\(uint64_t address, uint32_t vaBits, BOOL kernelUsesMTE\);/.test(krwUtilH));
// Behaviour of the same rule on the device log address and edge cases.
function canonicalizeKernelAddress(address, vaBits, kernelUsesMTE) {
    address = BigInt(address);
    if (vaBits !== 42 || kernelUsesMTE) return address;
    if ((address >> 40n) === 0xfffffdn) return address;
    const mask = (1n << 42n) - 1n;
    let value = address & mask;
    if (value & (1n << 41n)) value |= (~mask) & 0xffffffffffffffffn;
    return value;
}
check('canonicalize: iPad PAC pointer 0xf4fffe17e3ef4158 -> canonical 0xfffffe17e3ef4158 (device EFAULT address)',
    canonicalizeKernelAddress(0xf4fffe17e3ef4158n, 42, false) === 0xfffffe17e3ef4158n &&
    canonicalizeKernelAddress(0xfffffe17e3ef4158n, 42, false) === 0xfffffe17e3ef4158n &&
    canonicalizeKernelAddress(0xc0fffe17e3ef4158n, 42, false) === 0xfffffe17e3ef4158n);
check('canonicalize: MTE-tagged 42-bit iPhone pointer, 42-bit aperture alias and 39-bit addresses stay unchanged',
    canonicalizeKernelAddress(0xf4fffe17e3ef4158n, 42, true) === 0xf4fffe17e3ef4158n &&
    canonicalizeKernelAddress(0xfffffd1234000000n, 42, false) === 0xfffffd1234000000n &&
    canonicalizeKernelAddress(0xfffffff007004000n, 39, false) === 0xfffffff007004000n);
check('krw read/write dispatch canonicalizes before the carrier (readAtAddress/writeAtAddress + ANE entries)',
    krwInternalH.indexOf('- (uint64_t)canonicalKernelAddress:(uint64_t)address;') >= 0 &&
    /return KRWCanonicalizeKernelAddress\(address, KRWTargetVABits\(&_target\),\s*_target\.kernelUsesMTE\);/.test(krwM) &&
    /static uint32_t KRWTargetVABits\(const KRWTarget \*target\)/.test(krwM) &&
    (krwM.match(/const uint64_t canonical = \[self canonicalKernelAddress:address\];/g) || []).length >= 4 &&
    /if \(canonical != address\) \[self noteCanonicalizedAddress:address to:canonical\];\s*return _primitives\.read\(self, canonical, output, size, error\);/.test(krwM) &&
    /if \(canonical != address\) \[self noteCanonicalizedAddress:address to:canonical\];\s*return _primitives\.write\(self, canonical, input, size, error\);/.test(krwM) &&
    /aneRead64AtAddress:\(uint64_t\)address[\s\S]{0,260}?address = \[self canonicalKernelAddress:address\];/.test(krwAneReadM));
check('krw ANE write / bulk observed write / socket carrier entries canonicalize addresses too',
    (krwAneWriteM.match(/address = \[self canonicalKernelAddress:address\];/g) || []).length >= 4 &&
    /observedWrite64AtAddress:\(uint64_t\)address[\s\S]{0,200}?address = \[self canonicalKernelAddress:address\];/.test(krwBulkM) &&
    (krwSocketM.match(/address = \[self canonicalKernelAddress:address\];/g) || []).length >= 3 &&
    /noteCanonicalizedAddress:\(uint64_t\)raw to:\(uint64_t\)canonical/.test(krwM) &&
    /KRW 42-bit non-MTE kernel address canonicalized for the carrier/.test(krwM));

// 5b3. Fixes6/7/8: the 42-bit socket carrier is protected by the SpringBoard CarrierGuardian (file-backed page +
//       SCM_RIGHTS fds + dead-man exit restore). Fixes8 disables the ANE fallback for 42-bit targets: if the socket
//       carrier/guardian cannot be set up, KRW initialization fails with an explicit error instead of using ANE.
const appDelegateM = fs.readFileSync(path.join(root, 'jinsb/AppDelegate.m'), 'utf8');
check('target: 42-bit (0xfffffe) socket carrier enabled with CarrierGuardian; socketOptional disabled for 42-bit (ANE fallback disabled)',
    /const BOOL kernelUsesMTE = KRWKernelUsesMTE\(NULL, NULL\);/.test(targetM) &&
    /configured\.socketCompatible =[\s\S]*?addressPrefix == 0xffffff[\s\S]*?addressPrefix == 0xfffffe\);/.test(targetM) &&
    /configured\.socketOptional =\s*addressPrefix != 0xfffffe && !legacyGeometry;/.test(targetM) &&
    /configured\.kernelUsesMTE = kernelUsesMTE;/.test(targetM));
const kernelM8 = fs.readFileSync(path.join(root, 'jinsb/Kernel.m'), 'utf8');
const krwPrivH8 = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_private.h'), 'utf8');
check('krw: persistent 42-bit requires socket (ANE fallback disabled; explicit error/log) and Inject phase is the only ANE allowance',
    /const uint32_t vaBits = KRWTargetVABits\(&_target\);/.test(krwM) &&
    /const BOOL injectPhase = krw_is_inject_phase\(\);/.test(krwM) &&
    /const BOOL socketRequired = !injectPhase && vaBits == 42;/.test(krwM) &&
    /if \(injectPhase && vaBits == 42\)[\s\S]*?KRW carrier selected: ANE \(inject phase; fallback allowed\)/.test(krwM) &&
    /const BOOL aneFallbackAllowed = injectPhase \|\| \(!socketRequired && _target\.socketOptional\);/.test(krwM) &&
    /if \(!\[self supportsStableSocketCarrier\]\) \{[\s\S]*?if \(socketRequired\)[\s\S]*?ANE fallback disabled; socket carrier required/.test(krwM) &&
    /KRW carrier selected: ANE \(socket unavailable, kernelUsesMTE=%d\)/.test(krwM) &&
    /@\"ANE fallback disabled; socket carrier required: %@\", why/.test(krwM) &&
    /FOUNDATION_EXPORT void krw_set_inject_phase\(BOOL enabled\);/.test(krwPrivH8) &&
    /FOUNDATION_EXPORT BOOL krw_is_inject_phase\(void\);/.test(krwPrivH8) &&
    /static _Atomic BOOL gKRWInjectPhase;/.test(krwM) &&
    /void krw_set_inject_phase\(BOOL enabled\) \{ atomic_store\(&gKRWInjectPhase/.test(krwM) &&
    /BOOL krw_is_inject_phase\(void\) \{ return atomic_load\(&gKRWInjectPhase\)/.test(krwM) &&
    /#import "krw_private\.h"/.test(kernelM8) &&
    /krw_set_inject_phase\(YES\);\s*int s = krw_init\(logger\);/.test(kernelM8) &&
    /s = krw_init\(logger\);[\s\S]{0,220}?krw_set_inject_phase\(NO\);/.test(kernelM8) &&
    !/krw_set_inject_phase\(YES\)/.test(meM) && !/krw_set_inject_phase/.test(fs.readFileSync(path.join(root, 'jinsb/MemoryEngine.m'), 'utf8')));
const krwApiM10 = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_api.m'), 'utf8');
const injectEarly = sliceBetween(krwM, 'if (injectPhase && vaBits == 42) {', 'if (![self supportsStableSocketCarrier]) {');
check('krw fixes10: inject-phase ANE clears socketCompatible/socketOptional BEFORE selectRuntimePrimitives so isPrimitiveActive and krw_info slide work',
    /_target\.socketCompatible = NO;/.test(injectEarly) && /_target\.socketOptional = NO;/.test(injectEarly) &&
    injectEarly.indexOf('_target.socketCompatible = NO;') < injectEarly.indexOf('[self selectRuntimePrimitives];') &&
    injectEarly.indexOf('[self selectRuntimePrimitives];') < injectEarly.indexOf('KRW carrier selected: ANE (inject phase; fallback allowed)') &&
    injectEarly.indexOf('KRW carrier selected: ANE (inject phase; fallback allowed)') < injectEarly.indexOf('if (![self isPrimitiveActive])') &&
    /KRW inject phase carrier ready: ANE, socketCompatible=%d, slide=%@/.test(injectEarly) &&
    /return !\[self supportsStableSocketCarrier\] \|\|\s*\[self isStableSocketCarrierActive\];/.test(krwM) &&
    /if \(!gContext\.primitiveActive\) return info;/.test(krwApiM10) && /info\.kernelSlide = gContext\.slide;/.test(krwApiM10) &&
    (() => {
        // behaviour of -isPrimitiveActive before/after clearing socketCompatible for the inject-phase ANE path
        const active = (ready, read, write, supports, stable) => !!(ready && read && write) && (!supports || stable);
        const before = active(true, true, true, true, false);   // socketCompatible still YES -> bug (krw_info returned {0})
        const after = active(true, true, true, false, false);   // socketCompatible cleared -> ANE primitives active
        return before === false && after === true;
    })());
check('krw: carrier selection logs include kernelUsesMTE for both ANE and socket',
    /KRW carrier selected: ANE \(kernelUsesMTE=%d, socketCompatible=%d\)/.test(krwM) &&
    /KRW carrier selected: ANE \(socket unavailable, kernelUsesMTE=%d\)/.test(krwM) &&
    /KRW carrier selected: socket \(kernelUsesMTE=%d\)/.test(krwM) &&
    !/"KRW carrier selected: ANE"/.test(krwM) && !/"KRW carrier selected: socket"/.test(krwM));
check('termination hooks best-effort close an open KRW session and log it (applicationWillTerminate + SIGTERM)',
    /applicationWillTerminate:[\s\S]*?jinsb_engine_stop\(\)/.test(appDelegateM) &&
    (appDelegateM.match(/jinsb_engine_stop\(\)/g) || []).length >= 2 &&
    /applicationWillTerminate: closing the open persistent KRW session/.test(appDelegateM) &&
    /SIGTERM: closing the open persistent KRW session/.test(appDelegateM));
check('Script.m mem.status exposes carrier/socketCarrier/bulkRead for ESP engine diagnostics',
    /mem\[@"status"\][\s\S]*?@"carrier": carrier/.test(scriptM) &&
    /@"socketCarrier": @\(\[engine\[@"socketCarrier"\] boolValue\] \? YES : NO\)/.test(scriptM) &&
    /@"bulkRead": @\(\[engine\[@"bulkRead"\] boolValue\] \? YES : NO\)/.test(scriptM));

// 5b4. Fixes7: SpringBoard CarrierGuardian, ProMotion attempt, background survival (CoreLocation + audio fallback).
const guardianM = fs.readFileSync(path.join(root, 'jinsb/CarrierGuardian.m'), 'utf8');
const guardianH = fs.readFileSync(path.join(root, 'jinsb/CarrierGuardian.h'), 'utf8');
const krwApiM = fs.readFileSync(path.join(root, 'jinsb/terminus/krw/krw_api.m'), 'utf8');
const bgKeeperM = fs.readFileSync(path.join(root, 'jinsb/BackgroundKeeper.m'), 'utf8');
const vcM7 = fs.readFileSync(path.join(root, 'jinsb/ViewController.m'), 'utf8');
const meM7 = fs.readFileSync(path.join(root, 'jinsb/MemoryEngine.m'), 'utf8');
const brM7 = fs.readFileSync(path.join(root, 'jinsb/Bridge.m'), 'utf8');
check('CarrierGuardian: shared state file + SpringBoard mappings + SCM_RIGHTS fds + exit restore calls (memcpy/send/recv/close/unlink/munmap)',
    /jinsb_guardian_%d_%u\.bin/.test(guardianM) && /g%x%x\.sock/.test(guardianM) && /g%x%x_b\.sock/.test(guardianM) &&
    /SCM_RIGHTS/.test(guardianM) && /sendmsg\(cfd, &smh, 0\)/.test(guardianM) && /g_call\("recvmsg", 3, \(uint64_t\)sbSock, stateT \+ G_OFF_RECV_MSG/.test(guardianM) &&
    /rl_guardian_set_calls\(fns, &args\[0\]\[0\], n\)/.test(guardianM) &&
    /G_ADD\("memcpy", pageT \+ 0x100, stateT \+ G_OFF_HEADER_TPL/.test(guardianM) &&
    /G_ADD\("send", \(uint64_t\)sbF0, stateT \+ G_OFF_FINAL_QUEUE, 48, \(uint64_t\)MSG_DONTWAIT\)/.test(guardianM) &&
    /G_ADD\("recv", \(uint64_t\)sbF1, stateT \+ G_OFF_RECV_BYTE, 1, \(uint64_t\)MSG_DONTWAIT\)/.test(guardianM) &&
    /G_ADD\("close", \(uint64_t\)sbF0/.test(guardianM) && /G_ADD\("unlink", stateT \+ G_OFF_CARRIER_PATH/.test(guardianM) &&
    /G_ADD\("unlink", stateT \+ G_OFF_STATE_PATH/.test(guardianM) && /G_ADD\("munmap", stateT, G_PAGE_SIZE/.test(guardianM) &&
    /\[guardian\] socket carrier restored after jinsb exit/.test(guardianM));
check('CarrierGuardian: AF_UNIX bind EPERM workaround (A: container tmp jinsb bind; B: SpringBoard bind) with path/errno/SBerrno at every stage',
    /NSTemporaryDirectory\(\)/.test(guardianM) && /const char \*aDirs\[3\] = \{ tmpDirBuf, "\/private\/var\/mobile\/Library\/Caches\/", "\/private\/var\/tmp\/" \}/.test(guardianM) &&
    /const char \*bDirs\[3\] = \{ "\/private\/var\/tmp\/", "\/private\/var\/mobile\/Library\/Caches\/", tmpDirBuf \}/.test(guardianM) &&
    /AF_UNIX %s bind\(%s\) failed errno=%d/.test(guardianM) && /SpringBoard connect\(%s\) failed ret=%lld SBerrno=%d/.test(guardianM) &&
    /SpringBoard bind\(%s\) failed ret=%lld SBerrno=%d/.test(guardianM) && /jinsb connect\(%s\) failed errno=%d/.test(guardianM) &&
    /g_sb_errno\(void\)/.test(guardianM) && /g_call\("__error", 0\)/.test(guardianM) &&
    /SpringBoard opened state\/page files in \/private\/var\/tmp/.test(guardianM) &&
    /SpringBoard open\(state %s\) failed ret=%lld SBerrno=%d/.test(guardianM) && /SpringBoard open\(page %s\) failed ret=%lld SBerrno=%d/.test(guardianM) &&
    /AF_UNIX channel established by A%s/.test(guardianM) && /AF_UNIX channel established by B%s/.test(guardianM));
check('CarrierGuardian: arm/disarm/emergency restore, SpringBoard alive check and respring/exit hooks',
    /BOOL carrier_guardian_arm\(const char \*pagePath, int pageFD, const int fds\[2\], const void \*page/.test(guardianH) &&
    /fq\[0\] = \(savedQueue\[0\] & UINT64_C\(0xffffffff00000000\)\) \| \(uint32_t\)\(0U - \(uint32_t\)\(sizeof\(uint64_t\) \* 6\)\)/.test(guardianM) &&
    /void carrier_guardian_disarm\(void\)/.test(guardianM) && /rl_guardian_clear_calls\(\);/.test(guardianM) &&
    /kill\(\(pid_t\)g_inj_sbpid, 0\)/.test(guardianM) && /void carrier_guardian_emergency_restore\(void\)/.test(guardianM) &&
    /rl_hook_generic\(cls, sel, guardian_sb_exit_hook, NULL\)/.test(guardianM) && /"applicationWillTerminate:", "_respring", "respring"/.test(guardianM) &&
    /gExitHookActive/.test(guardianM) && /\[guardian\] socket carrier guardian armed/.test(guardianM) && /\[guardian\] socket carrier guardian disarmed/.test(guardianM));
check('Hook/Bridge: guardian exit call list runs fn(a0..a6) in SpringBoard when jinsb exits (dead-man gone array)',
    /int  rl_guardian_available\(void\);/.test(fs.readFileSync(path.join(root, 'jinsb/Bridge.h'), 'utf8')) &&
    /int  rl_guardian_set_calls\(const char \*const \*fns, const uint64_t \*args, int n\);/.test(fs.readFileSync(path.join(root, 'jinsb/Bridge.h'), 'utf8')) &&
    /void rl_guardian_clear_calls\(void\);/.test(fs.readFileSync(path.join(root, 'jinsb/Bridge.h'), 'utf8')) &&
    /g_guardian_trigger/.test(fs.readFileSync(path.join(root, 'jinsb/Hook.m'), 'utf8')) &&
    /int rl_guardian_set_calls\(const char \*const \*fns, const uint64_t \*args, int n\)/.test(fs.readFileSync(path.join(root, 'jinsb/Hook.m'), 'utf8')) &&
    /rl_m\(g_guardian_trigger, "setArgument:atIndex:", 2, t, 0ull\)/.test(fs.readFileSync(path.join(root, 'jinsb/Hook.m'), 'utf8')) &&
    /rl_guardian_available\(void\)/.test(fs.readFileSync(path.join(root, 'jinsb/Hook.m'), 'utf8')));
check('krw_socket: file-backed MAP_SHARED carrier page, guardian arm before publishing, 42-bit fallback to ANE, disarm on teardown',
    /jinsb_carrier_%d_%u\.bin/.test(krwSocketM) && /MAP_SHARED, pageFD, 0\)/.test(krwSocketM) && /ftruncate\(pageFD, \(off_t\)kSocketPageSize\)/.test(krwSocketM) &&
    /carrier_guardian_arm\(pagePath, pageFD, fds, page,\s*socketAddress, savedQueue, pageAlias,/.test(krwSocketM) &&
    /if \(!guardianArmed && vaBits == 42\)/.test(krwSocketM) && /socket carrier guardian unavailable/.test(krwSocketM) &&
    /carrier_guardian_set_emergency_handler\(krw_guardian_emergency_close\)/.test(krwSocketM) &&
    /carrier_guardian_disarm\(\);/.test(krwSocketM) && /_socket\.pageFD = pageFD/.test(krwSocketM) &&
    /unlink\(_socket\.pagePath\)/.test(krwSocketM) && /int krw_guardian_emergency_close\(void\)/.test(krwApiM) &&
    /\[lock tryLock\]/.test(krwApiM));
check('BackgroundKeeper: CoreLocation background updates (Always request, low accuracy, 50 m, background indicator) + audio fallback',
    /CLLocationManager/.test(bgKeeperM) && /requestAlwaysAuthorization/.test(bgKeeperM) &&
    /m\.allowsBackgroundLocationUpdates = YES/.test(bgKeeperM) && /m\.pausesLocationUpdatesAutomatically = NO/.test(bgKeeperM) &&
    /m\.showsBackgroundLocationIndicator = YES/.test(bgKeeperM) && /m\.desiredAccuracy = kCLLocationAccuracyKilometer/.test(bgKeeperM) &&
    /m\.distanceFilter = 50/.test(bgKeeperM) && /startUpdatingLocation/.test(bgKeeperM) && /stopUpdatingLocation/.test(bgKeeperM) &&
    /locationManagerDidChangeAuthorization/.test(bgKeeperM) && /didUpdateLocations/.test(bgKeeperM) && /didFailWithError/.test(bgKeeperM) &&
    /\[KEEPALIVE\] location updates active/.test(bgKeeperM) && /\[KEEPALIVE\] location error/.test(bgKeeperM) &&
    /AVAudioPlayer/.test(bgKeeperM) && /startAudio/.test(bgKeeperM) && /fallback audio/.test(bgKeeperM) &&
    /location permission needed/.test(bgKeeperM) && /位置情報の許可が必要です/.test(bgKeeperM));
check('BackgroundKeeper: keepalive recheck/reacquire, single background task (no periodic end/begin leak), lifecycle/signal/footprint logs',
    /rl_keepalive_refresh\(\)/.test(bgKeeperM) && /rl_keepalive_valid\(\)/.test(bgKeeperM) &&
    /beginBackgroundTaskWithName:@"KRW background keeper"/.test(bgKeeperM) && /background task started once/.test(bgKeeperM) &&
    /single-task policy, no periodic renew/.test(bgKeeperM) && !/renewBgTaskIfNeeded/.test(bgKeeperM) && !/lastBgRenewAt/.test(bgKeeperM) &&
    !/background task renewed/.test(bgKeeperM) && /@autoreleasepool \{/.test(bgKeeperM) &&
    /if \(\[ev isEqualToString:@"didEnterBackground"\]\)[\s\S]*?\[k beginBgTaskIfNeeded\]/.test(bgKeeperM) &&
    /sigaction\(sigs\[i\], &sa, NULL\)/.test(bgKeeperM) && /bk_signal_handler/.test(bgKeeperM) &&
    /UIApplicationDidEnterBackgroundNotification/.test(bgKeeperM) && /UIApplicationWillEnterForegroundNotification/.test(bgKeeperM) &&
    /didReceiveMemoryWarning/.test(appDelegateM) && /jinsb_phys_footprint_mb/.test(bgKeeperM) &&
    /int rl_keepalive_refresh\(void\)/.test(brM7) && /int rl_keepalive_valid\(void\)/.test(brM7) && /keep_valid\(id o\)/.test(brM7) &&
    /\[BRIDGE\] keep-alive: reacquired/.test(brM7));
check('Info.plist: UIBackgroundModes location+audio and Japanese NSLocation usage descriptions',
    /<key>UIBackgroundModes<\/key>\s*<array>\s*<string>location<\/string>\s*<string>audio<\/string>\s*<\/array>/.test(infoPlistM) &&
    /<key>NSLocationWhenInUseUsageDescription<\/key>\s*<string>[^<]*位置情報[^<]*<\/string>/.test(infoPlistM) &&
    /<key>NSLocationAlwaysAndWhenInUseUsageDescription<\/key>\s*<string>[^<]*位置情報[^<]*<\/string>/.test(infoPlistM));
check('Wiring: KRW start/stop keeps the keeper + status, background setting row (位置情報/オーディオ/なし) and respring guardian restore',
    /jinsb_background_keeper_start\(\);/.test(meM7) && /jinsb_background_keeper_stop\(\);/.test(meM7) && /@"background"\] = jinsb_background_keeper_status\(\)/.test(meM7) &&
    /jinsb_background_keeper_setup_signals\(\);/.test(appDelegateM) && /jinsb_background_keeper_log_event\("applicationWillTerminate"\)/.test(appDelegateM) &&
    /jinsb_background_keeper_log_event\("SIGTERM"\)/.test(appDelegateM) && /jinsb_background_keeper_setup_signals/.test(bgKeeperM) &&
    /バックグラウンド維持/.test(vcM7) && /位置情報（推奨）/.test(vcM7) && /@"オーディオ"/.test(vcM7) && /@"なし"/.test(vcM7) &&
    /jinsb_background_keeper_set_mode\(o\[0\]\)/.test(vcM7) && /carrier_guardian_emergency_restore\(\); respring_present/.test(vcM7));

// 5c. Upstream 2.2.2 / 2.3.0 / 2.6.0 merge presence (Fonts, KeyboardStyle, layout-constraint guard, version 2.6.0).
const pbx = fs.readFileSync(path.join(root, 'jinsb.xcodeproj/project.pbxproj'), 'utf8');
const bridgeM = fs.readFileSync(path.join(root, 'jinsb/Bridge.m'), 'utf8');
const bridgeH = fs.readFileSync(path.join(root, 'jinsb/Bridge.h'), 'utf8');
const injectM = fs.readFileSync(path.join(root, 'jinsb/Inject.m'), 'utf8');
const appInjectM = fs.readFileSync(path.join(root, 'jinsb/AppInject.m'), 'utf8');
const appEngine1 = fs.readFileSync(path.join(root, 'jinsb/AppEngine/AppEngine1.h'), 'utf8');
check('upstream 2.6.0 merged: marketing version 2.6.0 and Fonts/KeyboardStyle sources + assembly present',
    (pbx.match(/MARKETING_VERSION = 2\.6\.0;/g) || []).length === 2 &&
    ['jinsb/Fonts.m', 'jinsb/KeyboardStyle.m', 'jinsb/Tweaks/Fonts/Fonts_Tweak.s', 'jinsb/Tweaks/KeyboardStyle/KeyboardStyle_Tweak.s',
     'tweak_sources/Fonts/Tweak.x', 'tweak_sources/KeyboardStyle/Tweak.x'].every(p => fs.existsSync(path.join(root, p))));
check('upstream 2.2.2 merged: rl_refused guard in Bridge/Script and AppEngine headers carry rl_refused + fork symbols',
    /__thread const char \*rl_refused;/.test(bridgeM) && /extern __thread const char \*rl_refused;/.test(bridgeH) &&
    /constraints_refused\(sel, r, rcls, f\)/.test(bridgeM) && /if \(rl_refused\) \{ fail\(c, @"%@: %s", name, rl_refused\)/.test(scriptM) &&
    /#define rl_refused ae1_rl_refused/.test(appEngine1) && /#define script_control_load ae1_script_control_load/.test(appEngine1));
check('upstream 2.3.0 runtime guards merged: keyboard/live target paths, rl_start hook thread guard, Prefs Fonts/KeyboardStyle rows',
    /if \(g_inj_excname\) pthread_create/.test(bridgeM) && /keyboard_channel_rest\(void\)/.test(injectM) && /KeyboardApp = @"com\.apple\.InputUI"/.test(appInjectM) &&
    /@"Fonts": @\[/.test(fs.readFileSync(path.join(root, 'jinsb/Prefs.m'), 'utf8')) &&
    /@"KeyboardStyle": @\[/.test(fs.readFileSync(path.join(root, 'jinsb/Prefs.m'), 'utf8')));

// 5d. Upstream 2.6.0 merge integration: resident engine, KeepRunning, LastCall, Sources search/update/64MB and the fork
// policy that keeps source scripts (KnivesESP, MCP script_load) in jinsb's persistent engine instead of resident.js.
const readSrc = (p) => fs.readFileSync(path.join(root, p), 'utf8');
const residentM = readSrc('jinsb/Resident.m'), keepM = readSrc('jinsb/KeepRunning.m'), lastCallM = readSrc('jinsb/LastCall.m');
const sourcesM = readSrc('jinsb/Sources.m'), workflowM = readSrc('.github/workflows/mcp-overlay.yml'), kernelM = readSrc('jinsb/Kernel.m');
const releaseNotesM = readSrc('.github/release-notes.txt');
const mcpMerged = readSrc('jinsb/MCP.m'), hookMerged = readSrc('jinsb/Hook.m'), vcMerged = readSrc('jinsb/ViewController.m');
const stayJson = JSON.parse(readSrc('jinsb/stay.json'));
check('upstream 2.6.0 resident engine present: Resident/KeepRunning/LastCall sources, resident.js/stay.json in sync with stay.js',
    ['jinsb/Resident.h', 'jinsb/Resident.m', 'jinsb/KeepRunning.h', 'jinsb/KeepRunning.m', 'jinsb/KeepRules.h', 'jinsb/LastCall.h', 'jinsb/LastCall.m',
     'jinsb/resident.js', 'jinsb/stay.json', 'tweak_sources/2nd/stay.js', 'tweak_sources/ClipLog/stay.js', 'tweak_sources/NetHUD/stay.js',
     'tweak_sources/RealActionButton/stay.js', 'tweak_sources/Themes/stay.js'].every(p => fs.existsSync(path.join(root, p))) &&
    stayJson.engine === readSrc('jinsb/resident.js') &&
    ['2nd', 'ClipLog', 'NetHUD', 'RealActionButton', 'Themes'].every(n => stayJson.tweaks[n] === readSrc('tweak_sources/' + n + '/stay.js')) &&
    /rl_resident_start\(/.test(residentM) && /rl_gone_message\(1500000/.test(keepM) && /keep_restart/.test(keepM) &&
    /last_call_begin/.test(lastCallM) && /last_call_stayed/.test(lastCallM));
check('upstream 2.6.0 hook/bridge merge: guardian and gone-message coexist, rl_protect/keepalive valid, resident builtin path',
    /#define rl_gone_message/.test(appEngine1) && /rl_gone_message/.test(bridgeH) && /rl_gone_clear/.test(bridgeH) &&
    /rl_guardian_available/.test(bridgeH) && /rl_guardian_set_calls/.test(bridgeH) && /rl_keepalive_valid/.test(bridgeH) && /rl_protect/.test(bridgeH) &&
    /g_dm_after/.test(hookMerged) && /list_call\(g_dm_after, "usleep", pause_us/.test(hookMerged) &&
    /rl_m\(gone, "addObject:", 1, gt\)/.test(hookMerged) && /g_dm_after = after/.test(hookMerged) &&
    /rl_resident_builtin/.test(readSrc('jinsb/TweakRT.m')) && /script_adopt\(\);/.test(bridgeM));
check('upstream 2.6.0 KeepRunning wired: launch/background URL session, Settings sections, MCP inject/respring hooks, KRW busy guard',
    /keep_launched\(\)/.test(readSrc('jinsb/AppDelegate.m')) && /handleEventsForBackgroundURLSession/.test(readSrc('jinsb/AppDelegate.m')) &&
    /kKeepRunning/.test(vcMerged) && /kKeepAfterRestart/.test(vcMerged) && /kKeepApps/.test(vcMerged) && /kResident/.test(vcMerged) && /settled\(\)/.test(vcMerged) &&
    /keep_injected\(\);/.test(vcMerged) && /keep_injecting\(!g_unasked\)/.test(vcMerged) && /keep_stopping\(\); last_call_stop/.test(vcMerged) &&
    /バックグラウンド維持/.test(vcMerged) && /keep_injecting\(YES\)/.test(mcpMerged) && /keep_settled\(\)/.test(mcpMerged) &&
    /keep_stopping\(\);/.test(mcpMerged) && /last_call_stop\(\(int\)g_inj_sbpid\)/.test(mcpMerged) &&
    /kernel_busy\(void\) \{ return g_sessions \|\| \(jinsb_engine_running\(\) \? 1 : 0\); \}/.test(kernelM) &&
    /@"base": @"upstream jinsb 2\.6\.0 \(388ee8c\)"/.test(mcpMerged) && /@"fork": @"fixes17 \(KnivesESP v1\.1\.15\)"/.test(mcpMerged) &&
    /base: upstream jinsb 2\.6\.0 \(388ee8c\) \+ fork fixes17/.test(vcMerged));
check('upstream 2.6.0 Sources merge: 64MB index, search/updates/Update All/waiting + fork auto-install and live script_reload kept',
    /kMaxIndex = 64 \* 1024 \* 1024/.test(sourcesM) && /sources_search\(NSString \*query/.test(sourcesM) && /sources_updates\(void\)/.test(sourcesM) &&
    /sources_update_all\(void/.test(sourcesM) && /sources_waiting\(void\)/.test(sourcesM) && /sources_store_script_package/.test(sourcesM) &&
    /autoInstall/.test(sourcesM) && /script_reload\(identifier, scriptText\)/.test(sourcesM) && /\[w removeObject:identifier\]/.test(sourcesM) &&
    /prefs_switches\(void\)/.test(readSrc('jinsb/Prefs.m')) && /@"late", @"Save only when the list opens/.test(readSrc('jinsb/Prefs.m')));
check('upstream 2.6.0 Script.m merge: setPref/traffic/post + fork mem/overlay and script control kept; source scripts never routed to resident.js',
    /__setPref/.test(scriptM) && /function setPref\(key, value\)/.test(scriptM) && /__traffic/.test(scriptM) && /__post/.test(scriptM) &&
    /script_bind_mem_overlay/.test(scriptM) && /script_control_load/.test(scriptM) && /script_canvas_owner/.test(scriptM) &&
    !/rl_resident_start\(identifier, script\)/.test(scriptM) && !/for \(NSDictionary \*p in sources_installed\(\)\)[^\n]*\[on addObject/.test(scriptM) &&
    /rl_resident_has\(identifier\)\) \{ rl_resident_stop\(identifier\)/.test(scriptM) &&
    /Never route a source/.test(scriptM) && /Fork: source scripts run in jinsb/.test(sourcesM));
check('upstream 2.6.0 AppEngine regenerated with new symbols; workflow regenerates stay.json and marks 2.6.0 base',
    ['rl_resident_adopt', 'rl_resident_start', 'rl_protect', 'rl_gone_message', 'rl_guardian_available', 'script_adopt', 'script_control_load', 'script_reload', 'script_stop_instance']
        .every(s => new RegExp('#define ' + s + ' ae1_' + s).test(appEngine1)) &&
    /python3 tools\/make_stay\.py/.test(workflowM) && /git diff --exit-code -- jinsb\/default_source\.json esp-repo jinsb\/stay\.json/.test(workflowM) &&
    /Version: jinsb 2\.6\.0 base \(upstream 34306\/jinsb 2\.6\.0, 388ee8c\) \+ fork fixes17/.test(workflowM) &&
    /KnivesESP and source\/MCP scripts/.test(releaseNotesM));
// v1.1.26 CI fix: the Publish release run block must stay under GitHub's 21000-char expression length limit (a push
// instantly failed with "Exceeded max expression length 21000" when historical bullets pushed it to 23050 chars), so
// the static release-note bullets live in .github/release-notes.txt and are appended with cat.
const pubIdx = workflowM.indexOf('Publish release');
const pubRunIdx = workflowM.indexOf('run: |', pubIdx);
const pubRunEnd = workflowM.indexOf('gh release upload', pubRunIdx);
const pubRunLen = (pubRunIdx > 0 && pubRunEnd > pubRunIdx) ? (pubRunEnd - pubRunIdx) : 999999;
check('workflow Publish release run block stays under the 21000-char expression limit; static notes are in .github/release-notes.txt with v1.1.25 + v1.1.27 visual + UX bullets (v1.1.24/v1.1.26 duplicates dropped)',
    pubRunLen < 21000 - 1000 && /cat \.github\/release-notes\.txt/.test(workflowM.slice(pubRunIdx, pubRunEnd)) &&
    releaseNotesM.includes('- KnivesESP v1.1.25 prefs cleanup + snapline fix') &&
    releaseNotesM.includes('- KnivesESP v1.1.27 ESP visual refresh + below-box labels') &&
    releaseNotesM.includes('- KnivesESP v1.1.28 cooperative scheduler') &&
    releaseNotesM.includes('- UX improvements outside ESP') &&
    !releaseNotesM.includes('KnivesESP v1.1.24 prefs UI cleanup') && !releaseNotesM.includes('KnivesESP v1.1.26 ESP visual refresh') &&
    releaseNotesM.split('\n').filter(l => l.startsWith('- ')).length >= 40,
    JSON.stringify({ pubRunLen, noteLines: releaseNotesM.split('\n').length }));
check('upstream 2.6.0 default source + esp-repo regenerated: KnivesESP 1.1.28 auto:true kept, LabelFade updated, 9 built-ins (incl. TouchGuard JS)',
    builtin.packages.length === 9 && builtinPkg.version === '1.1.28' && builtinPkg.auto === true &&
    builtin.packages.some(p => p.id === 'com.shafuneko.touchguard') &&
    /function targetScale/.test(builtin.packages.find(p => p.id === 'com.34306.labelfade').script) &&
    repoPkgFile && repoPkgFile.version === '1.1.28' && repoPkg && repoPkg.version === '1.1.28');

// 5b. Common PrefsUI UX (v1.1.26): NOTE headings become real sections, long notes collapse, multiline text is read-only.
const prefsUIM = fs.readFileSync(path.join(root, 'jinsb/PrefsUI.m'), 'utf8');
check('PrefsUI: PrefNote rows with 【...】 start real table sections (KnivesESP 12 sections), long notes collapse behind 詳しい説明を見る/説明を閉じる, legacy trailing notes stay footer text',
    /pref_note_heading/.test(prefsUIM) && /pref_note_summary/.test(prefsUIM) && /buildSections/.test(prefsUIM) &&
    /if \(\[r\[@"kind"\] integerValue\] == PrefNote\)/.test(prefsUIM) &&
    /詳しい説明を見る/.test(prefsUIM) && /説明を閉じる/.test(prefsUIM) &&
    /titleForHeaderInSection/.test(prefsUIM) && /!\[_expanded containsObject:@\(s\)\]/.test(prefsUIM) &&
    /reloadSections:\[NSIndexSet indexSetWithIndex:ip\.section\]/.test(prefsUIM) &&
    /numberOfSectionsInTableView:\(UITableView \*\)tv \{ return \(NSInteger\)_sections\.count; \}/.test(prefsUIM) &&
    // v1.1.27/1.1.28 CI build fix (ea0470f): titleForHeaderInSection must use a valid ObjC expression, not `[cond && ...]`.
    /titleForHeaderInSection:\(NSInteger\)s \{\s*if \(s < 0 \|\| s >= \(NSInteger\)_sections\.count\) return nil;\s*NSDictionary \*sec = _sections\[\(NSUInteger\)s\];/.test(prefsUIM) &&
    !/\[\s*s\s*<\s*\(NSInteger\)_sections\.count\s*&&/.test(prefsUIM) &&
    !/return \[self notes\];/.test(prefsUIM),
    'PrefsUI note/section handling');
check('PrefsUI: long or multiline PrefText values (e.g. TouchGuard JS status) render as read-only multi-line labels, short values stay editable text fields',
    /BOOL multiline = text\.length > 48 \|\| \[text rangeOfCharacterFromSet:NSCharacterSet\.newlineCharacterSet\]\.location != NSNotFound;/.test(prefsUIM) &&
    /if \(multiline\)/.test(prefsUIM) && /UILabel \*label = \[UILabel new\]; label\.numberOfLines = 0;/.test(prefsUIM) &&
    /label\.text = text\.length \? text : @"（空）";/.test(prefsUIM) &&
    /UITextField \*field = \[\[UITextField alloc\] initWithFrame:CGRectMake\(0, 0, 190, 34\)\]/.test(prefsUIM));
check('Log tab: one-tap MCP info copy button (URL + token) on the left navigation items with a copied alert',
    /copyMCPInfo/.test(vcM) && /systemImageNamed:@"doc\.on\.doc"/.test(vcM) &&
    /leftBarButtonItems = @\[settingsItem, copyMCPItem\]/.test(vcM) &&
    /UIPasteboard\.generalPasteboard\.string = info;/.test(vcM) && /MCP info copied/.test(vcM));
const mcpDocText = fs.readFileSync(path.join(root, 'MCP.md'), 'utf8');
const mcpRegisteredNames = Array.from((fs.readFileSync(path.join(root, 'jinsb/MCP.m'), 'utf8').matchAll(/MCPRegisterTool\(@"([a-zA-Z0-9_]+)"/g) || [])).map((x) => x[1]);
check('MCP.md tool count matches the registered tool set (43) and the UX section lists the TouchGuard/TouchInject/TapSpam descriptions',
    mcpRegisteredNames.length === 43 && new Set(mcpRegisteredNames).size === 43 &&
    /### ツール一覧（43 個）/.test(mcpDocText) && mcpDocText.indexOf('tools/list`（43 tools）') >= 0 &&
    /## 追加（UX改善, 2027-01-02）/.test(mcpDocText) && /UX_REVIEW\.md/.test(mcpDocText) &&
    /TouchGuardBlockWindow/.test(mcpDocText) && /現在アクティブな合成 finger のみ/.test(mcpDocText) && /非干渉バッジ/.test(mcpDocText),
    JSON.stringify({ registered: mcpRegisteredNames.length, unique: new Set(mcpRegisteredNames).size }));

// 6. Synthetic memory-image fixture test of the KnivesESP Python-heap / camera / IEntity / skeleton chains.
require('./test_knivesesp_mem.js').runMemoryTests(tweakCode, check);

// 6b. Cooperative scheduler (orchestrator) host tests: ordering/interval/deadline, slicing/cursors, per-tick read cap,
// failure isolation/backoff/timeout, lag watchdog shedding/recovery, AutoAim-lock priority, snapshot atomicity.
require('./test_knivesesp_scheduler.js').runSchedulerTests(tweakCode, check);
const schedDocM = fs.readFileSync(path.join(root, 'SCHEDULER.md'), 'utf8');
check('SCHEDULER.md documents the orchestrator design, P0-P3 task/priority/budget table, snapshot/slicing/backoff/watchdog, diagnostics and device verification steps',
    /p0\.target_camera/.test(schedDocM) && /p0\.autoaim/.test(schedDocM) && /p1\.entities/.test(schedDocM) && /p2\.visuals/.test(schedDocM) && /p3\.candidates/.test(schedDocM) &&
    /p3\.recovery/.test(schedDocM) && /sliceCursor/.test(schedDocM) && /espStatus\(\)\.scheduler/.test(schedDocM) && /schedTotalReads/.test(schedDocM) &&
    /watchdog/.test(schedDocM) && /実機確認手順/.test(schedDocM) && /スナップショット/.test(schedDocM) && /バックオフ/.test(schedDocM) && /readCallsMax/.test(schedDocM));

// 7. TouchGuard (ghost-touch blocker) tweak: C core (coordinates / hit test / clustering) + wiring checks.
require('./test_touchguard.js').runTouchGuardTests(check, root);

// 7a. TouchInject (synthetic touch injection) tweak: C core (coordinates / masks / frame packing) + wiring checks.
require('./test_touchinject.js').runTouchInjectTests(check, root);

// 7b. TapSpam (long-press auto-tap button) tweak: C core (config / random points / rate / state machine) + wiring checks.
require('./test_tapspam.js').runTapSpamTests(check, root);

// 7b. Fixes18: TouchGuard + ESP Canvas overlay coexistence (separate SpringBoard windows, pass-through preserved).
const tgCoexistM = fs.readFileSync(path.join(root, 'tweak_sources/TouchGuard/TouchGuard.m'), 'utf8');
check('fixes18/TouchGuard coexistence: separate SpringBoard windows (TouchGuard Alert+12 above ESP Alert+5); TouchGuard passes non-blocked touches through (hitTest nil, no ScriptCanvas API calls)',
    /static const double kTGWindowLevelOffset = 12\.0;/.test(tgCoexistM) &&
    /window\.windowLevel = UIWindowLevelAlert \+ kTGWindowLevelOffset;/.test(tgCoexistM) &&
    /w\.windowLevel = UIWindowLevelAlert \+ kTGWindowLevelOffset;/.test(tgCoexistM) &&
    /TouchGuardBlockWindow/.test(tgCoexistM) && /TouchGuardFillView/.test(tgCoexistM) &&
    /BOOL active = \(mode == 1 && n > 0 && !failsafe && gWindowShown\);/.test(tgCoexistM) &&
    /if \(!hit\) return nil;/.test(tgCoexistM) &&
    /ESP overlay at Alert \+ 5/.test(tgCoexistM) &&
    /@"espOverlayLevel": @\(UIWindowLevelAlert \+ 5\.0\)/.test(tgCoexistM) &&
    !/script_canvas_(show|hide|reset|setCaptureProtection|setRecordMode)\s*\(/.test(tgCoexistM) &&
    !/ScriptCanvasWindow|ScriptCanvasRootView/.test(tgCoexistM));
check('fixes18/TouchGuard coexistence: ESP Canvas overlay keeps its own AXUIPassiveWindow touch pass-through (hitTest nil, userInteraction NO, WKWebView/scrollView disabled) and does not touch TouchGuard windows/prefs',
    /AXUIPassiveWindow/.test(canvasM) && /hitTest:.*withEvent:.*return nil;/.test(canvasM) &&
    /sc_force_remote_hit_test_nil/.test(canvasM) && /sc_reinforce_passthrough/.test(canvasM) &&
    /wv\.userInteractionEnabled = NO;/.test(canvasM) && /sv\.scrollEnabled = NO;/.test(canvasM) &&
    /sv\.userInteractionEnabled = NO;/.test(canvasM) && /sv\.panGestureRecognizer\.enabled = NO;/.test(canvasM) &&
    !/TouchGuard/.test(canvasM) && !/touchguard_/.test(canvasM) &&
    /require\('\.\/test_touchguard\.js'\)\.runTouchGuardTests\(check, root\);/.test(fs.readFileSync(path.join(root, 'tools/test_knivesesp.js'), 'utf8')));

// 8. AutoAim (v1.1.18): circle render, target selection (center priority / radius / team / bots / visible / dead / downed),
// gain + PI math, calibration acceptance, and the native persistent-script touch bridge wiring.
const aaS = makeSandbox({ demo: true });
const aaSB = aaS.sandbox;
const mkAim = (id, px, py, rec, extra) => Object.assign({
    id: id, type: 'CombatAvatar',
    rec: Object.assign({ id: id, alive: true, isDying: false, isBot: false, isTeammate: false }, rec || {}),
    aimPoint: { x: px, y: py }, depth: 10, dist: 10
}, extra || {});
(function () {
    const hiddenNear = mkAim('hiddenNear', 505, 300, { visible: false });
    const unknownCloser = mkAim('unknownCloser', 503, 300, {});
    const visibleMid = mkAim('visibleMid', 520, 300, { visible: true });
    const visibleFar = mkAim('visibleFar', 560, 300, { visible: true });
    let p = aaSB.autoAimPickTarget([hiddenNear, unknownCloser, visibleMid, visibleFar], { centerX: 500, centerY: 300, radius: 100, visibleCheck: true });
    check('autoAim: visibleCheck ON uses only visible candidates (hidden/unknown excluded even when closer) and picks nearest visible',
        p.target && p.target.c.id === 'visibleMid' && p.visibleCheckActive === true && p.counts.visible === 2 &&
        p.counts.hidden === 1 && p.counts.unknown === 1 && p.counts.valid === 4,
        JSON.stringify({ t: p.target && p.target.c.id, c: p.counts, active: p.visibleCheckActive }));
    let pHide = aaSB.autoAimPickTarget([hiddenNear, mkAim('unknown2', 501, 300, {})], { centerX: 500, centerY: 300, radius: 100, visibleCheck: true });
    check('autoAim: all candidates hidden/unknown -> no target (no fallback to invisible/unknown)',
        pHide.target === null && pHide.counts.visible === 0 && pHide.counts.hidden === 1 && pHide.counts.unknown === 1, JSON.stringify(pHide.counts));
    let pOff = aaSB.autoAimPickTarget([hiddenNear, unknownCloser, visibleMid], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false });
    check('autoAim: visibleCheck OFF ignores visibility (nearest candidate wins)',
        pOff.target && pOff.target.c.id === 'unknownCloser' && pOff.visibleCheckActive === false, JSON.stringify(pOff.counts));
    let pNoOracle = aaSB.autoAimPickTarget([mkAim('a', 504, 300, {}), mkAim('b', 530, 300, {})], { centerX: 500, centerY: 300, radius: 100, visibleCheck: true });
    check('autoAim: visibleCheck ON with no visibility oracle falls back to all valid targets',
        pNoOracle.target && pNoOracle.target.c.id === 'a' && pNoOracle.visibleCheckActive === false && pNoOracle.visibleSystemAvailable === false,
        JSON.stringify({ t: pNoOracle.target && pNoOracle.target.c.id, active: pNoOracle.visibleCheckActive }));
    aaSB.visibleCheckAvailable = () => true;
    aaSB.visibleCheckEntity = (rec) => (rec && rec._vis === undefined ? null : rec._vis);
    let pGlobal = aaSB.autoAimPickTarget([
        mkAim('gHidden', 502, 300, { _vis: false }), mkAim('gUnknown', 503, 300, {}), mkAim('gVisible', 540, 300, { _vis: true })
    ], { centerX: 500, centerY: 300, radius: 100, visibleCheck: true });
    check('autoAim: shared global visibleCheckEntity hook works (visible chosen; hidden + unknown excluded when oracle active)',
        pGlobal.target && pGlobal.target.c.id === 'gVisible' && pGlobal.counts.hidden === 1 && pGlobal.counts.unknown === 1 && pGlobal.visibleCheckActive === true,
        JSON.stringify({ t: pGlobal.target && pGlobal.target.c.id, c: pGlobal.counts }));
    delete aaSB.visibleCheckEntity; delete aaSB.visibleCheckAvailable;

    let pEdge = aaSB.autoAimPickTarget([
        mkAim('edgeIn', 540, 300, {}), mkAim('edgeOut', 540.2, 300, {})
    ], { centerX: 500, centerY: 300, radius: 40, visibleCheck: false });
    check('autoAim: circle radius boundary is inclusive (dist==radius in; >radius out)',
        pEdge.target && pEdge.target.c.id === 'edgeIn' && pEdge.counts.outside === 1, JSON.stringify(pEdge.counts));
    let pTeam = aaSB.autoAimPickTarget([
        mkAim('mate', 501, 300, { isTeammate: true, kind: 'team' }),
        mkAim('bot', 510, 300, { isBot: true, kind: 'bot' }),
        mkAim('enemy', 550, 300, { kind: 'enemy' })
    ], { centerX: 500, centerY: 300, radius: 100, includeBots: true, visibleCheck: false });
    check('autoAim: teammates always excluded; bots included when includeBots=true',
        pTeam.target && pTeam.target.c.id === 'bot' && pTeam.counts.excludedTeam === 1, JSON.stringify(pTeam.counts));
    let pNoBot = aaSB.autoAimPickTarget([
        mkAim('mate', 501, 300, { isTeammate: true, kind: 'team' }),
        mkAim('bot', 510, 300, { isBot: true, kind: 'bot' }),
        mkAim('enemy', 550, 300, { kind: 'enemy' })
    ], { centerX: 500, centerY: 300, radius: 100, includeBots: false, visibleCheck: false });
    check('autoAim: includeBots=false excludes bots (team excluded, enemy chosen)',
        pNoBot.target && pNoBot.target.c.id === 'enemy' && pNoBot.counts.excludedBot === 1 && pNoBot.counts.excludedTeam === 1, JSON.stringify(pNoBot.counts));
    let pTie = aaSB.autoAimPickTarget([
        mkAim('farDepth', 510, 300, {}, { depth: 30, dist: 5 }), mkAim('nearDepth', 490, 300, {}, { depth: 5, dist: 50 })
    ], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false });
    check('autoAim: equal center distance tie-breaks by closer depth', pTie.target && pTie.target.c.id === 'nearDepth', JSON.stringify(pTie.target && pTie.target.c.id));
    let pDead = aaSB.autoAimPickTarget([
        mkAim('deadNear', 501, 300, { alive: false }), mkAim('aliveFar', 530, 300, {})
    ], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false });
    check('autoAim: dead (alive=false) candidates are always excluded even when closer',
        pDead.target && pDead.target.c.id === 'aliveFar' && pDead.counts.excludedDead === 1, JSON.stringify(pDead.counts));
    let pDownNo = aaSB.autoAimPickTarget([
        mkAim('downNear', 501, 300, { isDying: true }), mkAim('normalFar', 520, 300, { isDying: false, downedKnown: false })
    ], { centerX: 500, centerY: 300, radius: 100, includeDowned: false, visibleCheck: false });
    let pDownYes = aaSB.autoAimPickTarget([
        mkAim('downNear', 501, 300, { isDying: true }), mkAim('normalFar', 520, 300, { isDying: false })
    ], { centerX: 500, centerY: 300, radius: 100, includeDowned: true, visibleCheck: false });
    check('autoAim: downed excluded by default (includeDowned=false), included when includeDowned=true; unknown downed treated normally',
        pDownNo.target && pDownNo.target.c.id === 'normalFar' && pDownNo.counts.excludedDowned === 1 &&
        pDownYes.target && pDownYes.target.c.id === 'downNear',
        JSON.stringify({ no: pDownNo.target && pDownNo.target.c.id, yes: pDownYes.target && pDownYes.target.c.id }));
    let pDeadAll = aaSB.autoAimPickTarget([mkAim('dead', 501, 300, { alive: false })], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false });
    check('autoAim: no target when all candidates are dead/outside circle', pDeadAll.target === null && pDeadAll.counts.excludedDead === 1, JSON.stringify(pDeadAll.counts));
    check('autoAim: aimEntityDead / aimEntityDowned / aimEntityVisible shared helpers',
        aaSB.aimEntityDead({ alive: false }) === true && aaSB.aimEntityDead({ alive: true }) === false && aaSB.aimEntityDead({ isDead: true }) === true &&
        aaSB.aimEntityDowned({ isDying: true }) === true && aaSB.aimEntityDowned({ isDying: false, downedKnown: false }) === false &&
        aaSB.aimEntityVisible({ visible: false }).available === true && aaSB.aimEntityVisible({ visible: false }).visible === false &&
        aaSB.aimEntityVisible({}).available === false);

    // Gain formula / pixel conversion / deadzone / clamp / PI / calibration
    aaSB.autoAimResetCalibration();
    let gPlan = aaSB.autoAimPlanDrag(1, 0, { sensPct: 85, bucket: 'ut', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50 });
    check('autoAim gain: 1deg @ sens85 -> dxPx=-3.326pt (gYaw=-5.247e-3 rad/pt, 0.3006 deg/pt), signX=-1',
        Math.abs(gPlan.dxPx - (-3.326)) < 0.02 && Math.abs(gPlan.dyPx) < 1e-9 &&
        Math.abs(gPlan.gYaw + 5.24705e-3) < 1e-6 && Math.abs(Math.abs(gPlan.gYawDegPerPt) - 0.3006) < 0.002,
        JSON.stringify({ dx: gPlan.dxPx, g: gPlan.gYaw, gd: gPlan.gYawDegPerPt }));
    let gPitch = aaSB.autoAimPlanDrag(0, 1, { sensPct: 85, bucket: 'ut', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50 });
    check('autoAim gain: 1deg pitch @ sens85 -> dyPx=-9.126pt (gPitch=-1.9125e-3 rad/pt, signY=-1)',
        Math.abs(gPitch.dyPx - (-9.126)) < 0.03 && Math.abs(gPitch.dxPx) < 1e-9 && Math.abs(gPitch.gPitch + 1.9125e-3) < 1e-6,
        JSON.stringify({ dy: gPitch.dyPx, g: gPitch.gPitch }));
    let gDead = aaSB.autoAimPlanDrag(0.1, 0, { sensPct: 85, bucket: 'ut', scaleYaw: 1, scalePitch: 1, deadzonePt: 1 });
    let gClamp = aaSB.autoAimPlanDrag(10, 0, { sensPct: 85, bucket: 'ut', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 24 });
    check('autoAim gain: deadzone zeroes tiny errors and maxStepPx clamps large commands',
        gDead.deadzone === true && gDead.dxPx === 0 && gClamp.dxPx === -24 && gClamp.clampedX === true,
        JSON.stringify({ dead: gDead.dxPx, clamp: gClamp.dxPx }));
    let gSens = aaSB.autoAimPlanDrag(1, 0, { sensPct: 100, bucket: 'ut', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50 });
    check('autoAim gain: linear sensitivity scaling (100% needs fewer pt than 85%; k100=6.173e-3)',
        Math.abs(gSens.dxPx - (-2.827)) < 0.02 && Math.abs(gSens.gYaw + 6.173e-3) < 1e-7, JSON.stringify({ dx: gSens.dxPx }));
    aaSB.autoAimResetPI();
    let c1 = aaSB.autoAimControlPlan(2, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50 });
    let c2 = aaSB.autoAimControlPlan(2, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50 });
    let cDamp = aaSB.autoAimControlPlan(2, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 50, camStepYawDeg: 1.5, ctl: { lastErrYawDeg: 0, lastErrPitchDeg: 0 } });
    check('autoAim control: PD proportional command (Kp<1), camera angular-velocity damping reduces command, integral is bounded',
        c1.dxPx < -2 && c1.dxPx > -4 && c2.dxPx < c1.dxPx && Math.abs(cDamp.dxPx) < Math.abs(c1.dxPx) * 0.8 &&
        Math.abs(c1.ctl.intYawDeg) <= 0.51 && Math.abs(c1.ctl.intPitchDeg) < 1e-9,
        JSON.stringify({ c1: c1.dxPx, c2: c2.dxPx, damp: cDamp.dxPx, i: c1.ctl.intYawDeg }));
    let cAngClamp = aaSB.autoAimControlStep(20, 0, 0, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 1, maxStepPx: 200, maxAngularStepDeg: 1.5, ctl: { lastErrYawDeg: 0, lastErrPitchDeg: 0 } });
    let cAngDz = aaSB.autoAimControlStep(0.4, 0, 0, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 6, maxStepPx: 50, ctl: { lastErrYawDeg: 0, lastErrPitchDeg: 0 } });
    let cAngMove = aaSB.autoAimControlStep(0.7, 0, 0, 0, 16.7, { sensPct: 85, bucket: 'utp', scaleYaw: 1, scalePitch: 1, deadzonePt: 6, maxStepPx: 50, ctl: { lastErrYawDeg: 0, lastErrPitchDeg: 0 } });
    check('autoAim control: per-tick angular step clamp (autoAimMaxAngularStepDeg) and angle deadzone (0.5deg) enforce low saturation/quiet stop',
        Math.abs(cAngClamp.cmdYawDeg) <= 1.5001 && cAngClamp.saturated === true &&
        cAngDz.deadYaw === true && cAngDz.dxPx === 0 && cAngMove.deadYaw === false && cAngMove.dxPx < 0,
        JSON.stringify({ cmd: cAngClamp.cmdYawDeg, dz: cAngDz.deadYaw, move: cAngMove.dxPx }));
    const cCap = aaSB.autoAimControlStep(40, 40, 0, 0, 16.7, {
        sensPct: 85, bucket: 'utcap', scaleYaw: 1, scalePitch: 1, deadzonePt: 6, maxStepPx: 8, maxAngularStepDeg: 1.5,
        zeroBoost: 2, ctrlScale: 1, ctl: { lastErrYawDeg: 0, lastErrPitchDeg: 0, intYawDeg: 0.5, intPitchDeg: 0.5 }
    });
    const cCapPx = Math.sqrt(cCap.dxPx * cCap.dxPx + cCap.dyPx * cCap.dyPx);
    check('autoAim cap: per-tick move magnitude <= maxStepPx (8px default) and angular command <= maxAngularStepDeg even with huge error, integral and zero-response boost (hypot absolute cap)',
        cCap.maxStepPx === 8 && cCapPx <= 8.0001 && cCap.moveMagPx <= 8.0001 &&
        Math.abs(cCap.outYawDeg) <= 1.5001 && Math.abs(cCap.outPitchDeg) <= 1.5001 &&
        Math.abs(cCap.cmdYawDeg) <= 1.5001 && Math.abs(cCap.cmdPitchDeg) <= 1.5001 &&
        cCap.saturated === true && cCap.clampedMag === true,
        JSON.stringify({ px: cCapPx, mag: cCap.moveMagPx, out: [cCap.outYawDeg, cCap.outPitchDeg], cmd: [cCap.cmdYawDeg, cCap.cmdPitchDeg], sat: cCap.saturated, cm: cCap.clampedMag }));
    aaSB.autoAimResetPI();
    aaSB.autoAimResetCalibration();
    let calF = aaSB.autoAimCalSample(240, 0, -72.153, 0, { sensPct: 85, bucket: 'utc', now: 1000 });
    let calR = aaSB.autoAimCalSample(-240, 0, 67.996, 0, { sensPct: 85, bucket: 'utc', now: 1100 });
    let calZero = aaSB.autoAimCalSample(-40, 0, 0, 0, { sensPct: 85, bucket: 'utc', now: 1200 });
    let calCross = aaSB.autoAimCalSample(40, 0, -5, 5, { sensPct: 85, bucket: 'utc', now: 1300 });
    let calSign = aaSB.autoAimCalSample(40, 0, 5, 0, { sensPct: 85, bucket: 'utc', now: 1400 });
    let calOut = aaSB.autoAimCalSample(10, 0, -30, 0, { sensPct: 85, bucket: 'utc', now: 1500 });
    check('autoAim calibration: forward/reverse device samples accepted (EMA scale ~0.98), zero/cross-axis/sign/outlier rejected',
        calF.accepted && calR.accepted && Math.abs(calF.ratio - 1) < 0.01 && Math.abs(calR.ratio - 0.9425) < 0.01 &&
        calR.scaleYaw < 0.99 && calR.scaleYaw > 0.97 &&
        calZero.accepted === false && calZero.reason === 'no-response' && calCross.reason === 'cross-axis' &&
        calSign.reason === 'sign-mismatch' && calOut.reason === 'out-of-range',
        JSON.stringify({ f: calF.ratio, r: calR && calR.ratio, s: calR && calR.scaleYaw, z: calZero.reason, x: calCross.reason, g: calSign.reason, o: calOut.reason }));

    // ADS/sight key selection + FOV change release are covered in the memory fixture (LocalConfig fixture).
    const aaCircleS = makeSandbox({ demo: true, autoAim: true, autoAimShowCircle: true, autoAimRadius: 200, autoAimColor: '#00E5FF' });
    aaCircleS.tick();
    const aaCircleScene = aaCircleS.draws[aaCircleS.draws.length - 1];
    const aaCircleOp = aaCircleScene.ops.filter((o) => o.t === 'circle').find((o) => o.r === 200);
    check('autoAim circle: demo renders the center circle when autoAim+showCircle are ON (radius from pref, center=logical center)',
        !!aaCircleOp && aaCircleOp.c.indexOf('rgba(0,229,255,') === 0 &&
        Math.abs(aaCircleOp.x - 437) < 0.01 && Math.abs(aaCircleOp.y - 201) < 0.01,
        JSON.stringify(aaCircleOp));
    const aaOffS = makeSandbox({ demo: true });
    aaOffS.tick();
    check('autoAim circle: default OFF draws no autoAim circle (no 140pt circle op)',
        !aaOffS.draws[aaOffS.draws.length - 1].ops.some((o) => o.t === 'circle' && o.r === 140));

    // New usability/lead/control prefs defaults
    const aaPrefS = makeSandbox({ demo: true }); aaPrefS.tick();
    const ddU = aaPrefS.sandbox.espStatus();
    check('autoAim usability prefs defaults: sticky 0 (re-pick nearest every tick), pauseOnUi true, pauseOnAds false, maxStepPx 8 (human-priority cap), maxAngularStep 1.5deg, userOverride 0ms (OFF), drag maxDragPt 120, noTargetGrace 500ms, lead true, bulletSpeed 800, leadMaxMs 1200, gravity 0',
        ddU.config.autoAimMaxStepPx === 8 && ddU.config.autoAimMaxDragPt === 120 && ddU.config.autoAimNoTargetGraceMs === 500 &&
        ddU.config.autoAimStickyPx === 0 && ddU.config.autoAimPauseOnUi === true && ddU.config.autoAimPauseOnAds === false &&
        ddU.config.autoAimMaxAngularStepDeg === 1.5 && ddU.config.autoAimUserOverrideMs === 0 &&
        ddU.config.autoAimLead === true && ddU.config.autoAimBulletSpeed === 800 && ddU.config.autoAimLeadMaxMs === 1200 && ddU.config.autoAimGravity === 0,
        JSON.stringify({ sticky: ddU.config.autoAimStickyPx, ui: ddU.config.autoAimPauseOnUi, ads: ddU.config.autoAimPauseOnAds, maxStep: ddU.config.autoAimMaxStepPx, ang: ddU.config.autoAimMaxAngularStepDeg, uo: ddU.config.autoAimUserOverrideMs, lead: ddU.config.autoAimLead, bs: ddU.config.autoAimBulletSpeed }));

    // Ballistic lead: predicted-world base + v*tFlight once (no latency double-add), distance/speed/clamps/gravity
    let lead0 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: false, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 800 });
    check('autoAim lead: stationary / invalid velocity -> zero lead (aimWorld = base predicted world)',
        lead0.leadM === 0 && lead0.velValid === false && lead0.flightMs === 125 && lead0.aimWorld[0] === 0 && lead0.aimWorld[2] === -100,
        JSON.stringify({ lead: lead0.leadM, f: lead0.flightMs }));
    let lead1 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 800 });
    check('autoAim lead: constant velocity lead = v*d/bulletSpeed (10m/s, 100m, 800m/s -> 1.25m @125ms)',
        Math.abs(lead1.leadM - 1.25) < 1e-6 && Math.abs(lead1.aimWorld[0] - 1.25) < 1e-6 && Math.abs(lead1.aimWorld[2] + 100) < 1e-6 &&
        Math.abs(lead1.flightMs - 125) < 1e-4 && Math.abs(lead1.distance - 100) < 1e-6,
        JSON.stringify({ m: lead1.leadM, w: lead1.aimWorld, f: lead1.flightMs }));
    let lead2 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 400 });
    check('autoAim lead: slower bullet (400m/s) doubles flight time and lead',
        Math.abs(lead2.flightMs - 250) < 1e-4 && Math.abs(lead2.leadM - 2.5) < 1e-6, JSON.stringify({ m: lead2.leadM, f: lead2.flightMs }));
    let lead3 = aaSB.autoAimComputeLead([0, 0, -200], { velValid: true, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 400, leadMaxMs: 100 });
    check('autoAim lead: autoAimLeadMaxMs caps flight lead (200m/400m/s=500ms capped to 100ms -> 1m, flightClamped)',
        Math.abs(lead3.leadMs - 100) < 1e-6 && Math.abs(lead3.leadM - 1) < 1e-6 && lead3.flightClamped === true, JSON.stringify({ ms: lead3.leadMs, m: lead3.leadM }));
    let lead4 = aaSB.autoAimComputeLead([0, 0, -102], { velValid: true, vel: [10, 0, 0], predActive: true, predWorld: [0, 0, -102], world: [0, 0, -100] }, [0, 0, 0], { bulletSpeed: 800 });
    check('autoAim lead: latency prediction is NOT double-added (base is already predWorld; adds only v*tFlight once)',
        Math.abs(lead4.distance - 102) < 1e-6 && Math.abs(lead4.flightMs - 127.5) < 1e-4 && Math.abs(lead4.leadM - 1.275) < 1e-6 &&
        Math.abs(lead4.aimWorld[2] + 102) < 1e-6 && Math.abs(lead4.aimWorld[0] - 1.275) < 1e-6 && lead4.latencyPredicted === true,
        JSON.stringify({ d: lead4.distance, ms: lead4.flightMs, m: lead4.leadM, w: lead4.aimWorld }));
    let lead5 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [100, 0, 0] }, [0, 0, 0], { bulletSpeed: 800 });
    let lead5b = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [50, 0, 0] }, [0, 0, 0], { bulletSpeed: 800 });
    let lead5c = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [30, 0, 0] }, [0, 0, 0], { bulletSpeed: 800 });
    check('autoAim lead: teleport/absurd velocity (>45m/s) gives zero lead; valid high speed is clamped to 30m/s',
        lead5.leadM === 0 && lead5b.leadM === 0 && Math.abs(lead5c.targetVelSpeed - 30) < 1e-6 && Math.abs(lead5c.leadM - 3.75) < 1e-6,
        JSON.stringify({ a: lead5.leadM, b: lead5b.leadM, c: lead5c.leadM }));
    let lead6 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 800, gravity: 9.8 });
    let lead7 = aaSB.autoAimComputeLead([0, 0, -100], { velValid: true, vel: [10, 0, 0] }, [0, 0, 0], { bulletSpeed: 800, enabled: false });
    check('autoAim lead: optional gravity drop compensation +0.5*g*t^2; autoAimLead OFF disables lead',
        Math.abs(lead6.gravityDropM - 0.0765625) < 0.001 && Math.abs(lead6.aimWorld[1] - 0.0765625) < 0.001 &&
        lead7.enabled === false && lead7.leadM === 0 && lead7.aimWorld[0] === 0 && lead7.gravityDropM === 0,
        JSON.stringify({ drop: lead6.gravityDropM, off: lead7.leadM }));
    aaSB.autoAimWeaponBulletSpeedProvider = () => ({ speed: 1000, source: 'memory', weapon: 'TestRifle', weaponId: 'tr1' });
    let wsHook = aaSB.autoAimWeaponBulletSpeed({});
    delete aaSB.autoAimWeaponBulletSpeedProvider;
    let wsPref = aaSB.autoAimWeaponBulletSpeed({});
    check('autoAim weapon bullet speed: hook supplies per-weapon speed (source memory/weapon id); otherwise pref fallback 800m/s',
        wsHook.speed === 1000 && wsHook.source === 'memory' && wsHook.weapon === 'TestRifle' && wsHook.weaponId === 'tr1' &&
        wsPref.speed === 800 && wsPref.source === 'pref', JSON.stringify({ hook: wsHook, pref: wsPref }));

    // Sticky / switch reasons / instant closer switch (default sticky 0)
    const swA = mkAim('A', 530, 300, {}, { depth: 10, dist: 10 });
    const swB = mkAim('B', 525, 300, {}, { depth: 10, dist: 10 });
    const swC = mkAim('C', 510, 300, {}, { depth: 10, dist: 10 });
    let pSticky0 = aaSB.autoAimPickTarget([swA, swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 0 });
    check('autoAim switch (sticky=0 default): a closer valid target immediately replaces the current target (closer_center)',
        pSticky0.target && pSticky0.target.c.id === 'B' && pSticky0.switchReason === 'closer_center' && pSticky0.stickyHeld === false,
        JSON.stringify({ t: pSticky0.target && pSticky0.target.c.id, r: pSticky0.switchReason }));
    let pSticky12 = aaSB.autoAimPickTarget([swA, swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 12 });
    let pSticky12Closer = aaSB.autoAimPickTarget([swA, swC], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 12 });
    check('autoAim switch (sticky>0): holds current unless new target is at least stickyPx closer; boundary switches',
        pSticky12.target.c.id === 'A' && pSticky12.stickyHeld === true && pSticky12.switchReason === 'sticky_hold' &&
        pSticky12Closer.target.c.id === 'C' && pSticky12Closer.switchReason === 'closer_center' &&
        pSticky12Closer.stickyHeld === false,
        JSON.stringify({ hold: pSticky12.target.c.id, sw: pSticky12Closer.target.c.id, r: pSticky12Closer.switchReason }));
    let pDeadCur = aaSB.autoAimPickTarget([mkAim('A', 505, 300, { alive: false }), swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 12 });
    let pDownCur = aaSB.autoAimPickTarget([mkAim('A', 505, 300, { isDying: true }), swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 12, includeDowned: false });
    let pInvisCur = aaSB.autoAimPickTarget([mkAim('A', 505, 300, { visible: false }), mkAim('B', 530, 300, { visible: true })], { centerX: 500, centerY: 300, radius: 100, visibleCheck: true, currentTargetId: 'A', stickyPx: 12 });
    let pOutCur = aaSB.autoAimPickTarget([mkAim('A', 650, 300, {}), swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 12 });
    let pExclCur = aaSB.autoAimPickTarget([swA, swB], { centerX: 500, centerY: 300, radius: 100, visibleCheck: false, currentTargetId: 'A', stickyPx: 0, excludeTargetId: 'A' });
    check('autoAim switch: current invalidated immediately with reason dead / downed / invisible / out_of_circle / manual exclusion',
        pDeadCur.target.c.id === 'B' && pDeadCur.switchReason === 'dead' && pDownCur.target.c.id === 'B' && pDownCur.switchReason === 'downed' &&
        pInvisCur.target.c.id === 'B' && pInvisCur.switchReason === 'invisible' && pOutCur.target.c.id === 'B' && pOutCur.switchReason === 'out_of_circle' &&
        pExclCur.target.c.id === 'B' && pExclCur.switchReason === 'manual',
        JSON.stringify({ dead: pDeadCur.switchReason, down: pDownCur.switchReason, invis: pInvisCur.switchReason, out: pOutCur.switchReason, ex: pExclCur.switchReason }));

    // PD controller simulation with 1-tick latency / partial response: converge without sustained overshoot.
    const simPD = (response) => {
        let err = 8, camStep = 0, pending = 0, overshoot = 0, prevErr = 0, maxCmd = 0, maxErr = 0;
        const ctl = { lastErrYawDeg: 0, lastErrPitchDeg: 0, intYawDeg: 0, intPitchDeg: 0 };
        for (let i = 0; i < 120; i++) {
            const applied = pending; pending = 0;
            camStep = applied * response;
            err -= camStep;
            const p = aaSB.autoAimControlStep(err, 0, camStep, 0, 16.7, {
                sensPct: 85, bucket: 'sim', scaleYaw: 1, scalePitch: 1, deadzonePt: 6, maxAngularStepDeg: 1.5, maxStepPx: 24,
                ctl: ctl, ctrlScale: 1, zeroBoost: 1
            });
            pending = p.outYawDeg;
            if (prevErr !== 0 && err * prevErr < 0 && Math.abs(err) > 0.5) overshoot++;
            prevErr = err; maxCmd = Math.max(maxCmd, Math.abs(p.cmdYawDeg)); maxErr = Math.max(maxErr, Math.abs(err));
            if (p.inDeadzone && Math.abs(pending) < 0.05) break;
        }
        return { response: response, err: Math.round(err * 1000) / 1000, overshoot: overshoot, maxCmd: Math.round(maxCmd * 1000) / 1000, maxErr: Math.round(maxErr * 1000) / 1000, steps: ctl.steps };
    };
    const sim1 = simPD(1.0), sim2 = simPD(0.7);
    check('autoAim PD simulation (latency 1 tick, response 1.0/0.7): converges below angular deadzone without sustained overshoot, max cmd <= 1.5deg/tick',
        Math.abs(sim1.err) < 0.55 && Math.abs(sim2.err) < 0.55 && sim1.overshoot <= 1 && sim2.overshoot <= 1 &&
        sim1.maxCmd <= 1.5001 && sim2.maxCmd <= 1.5001,
        JSON.stringify({ sim1: sim1, sim2: sim2 }));

    // Safe central drag defaults / legacy migration / clamping (v1.1.19)
    const aaDragDef = makeSandbox({ demo: true }); aaDragDef.tick();
    let dd = aaDragDef.sandbox.espStatus();
    check('autoAim safe drag defaults: base = screen centre 0.50/0.50 (437,201 @874x402), maxDragPt 120 (uses full central safe rect), noTargetGrace 500ms, safe rect 0.35-0.65 / 0.30-0.70',
        dd.config.autoAimDragX === 0.5 && dd.config.autoAimDragY === 0.5 && dd.config.autoAimMaxDragPt === 120 && dd.config.autoAimNoTargetGraceMs === 500 &&
        Math.abs(dd.autoAim.dragBase.x - 437) < 0.05 && Math.abs(dd.autoAim.dragBase.y - 201) < 0.05 &&
        dd.autoAim.maxDragPt === 120 && dd.autoAim.safeRect &&
        Math.abs(dd.autoAim.safeRect.xMin - 0.35 * 874) < 0.05 && Math.abs(dd.autoAim.safeRect.xMax - 0.65 * 874) < 0.05 &&
        Math.abs(dd.autoAim.safeRect.yMin - 0.30 * 402) < 0.05 && Math.abs(dd.autoAim.safeRect.yMax - 0.70 * 402) < 0.05 &&
        dd.autoAim.dragLimit && Math.abs(dd.autoAim.dragLimit.xMin - 317) < 0.05 && Math.abs(dd.autoAim.dragLimit.xMax - 557) < 0.05 &&
        Math.abs(dd.autoAim.dragLimit.yMin - 120.6) < 0.05 && Math.abs(dd.autoAim.dragLimit.yMax - 281.4) < 0.05,
        JSON.stringify({ c: [dd.config.autoAimDragX, dd.config.autoAimDragY, dd.config.autoAimMaxDragPt], base: dd.autoAim.dragBase, safe: dd.autoAim.safeRect, lim: dd.autoAim.dragLimit }));
    const aaLegacy = makeSandbox({ demo: true, autoAimDragX: 0.62, autoAimDragY: 0.42 }); aaLegacy.tick();
    dd = aaLegacy.sandbox.espStatus();
    check('autoAim legacy stored drag defaults 0.62/0.42 migrate to centre 0.50/0.50 at load (not used as base)',
        dd.config.autoAimDragX === 0.5 && dd.config.autoAimDragY === 0.5 && Math.abs(dd.autoAim.dragBase.x - 437) < 0.05 && Math.abs(dd.autoAim.dragBase.y - 201) < 0.05,
        JSON.stringify({ c: [dd.config.autoAimDragX, dd.config.autoAimDragY], base: dd.autoAim.dragBase }));
    const aaLegacyY = makeSandbox({ demo: true, autoAimDragX: 0.5, autoAimDragY: 0.42 }); aaLegacyY.tick();
    let ddLY = aaLegacyY.sandbox.espStatus();
    const aaLegacyX = makeSandbox({ demo: true, autoAimDragX: 0.62, autoAimDragY: 0.5 }); aaLegacyX.tick();
    let ddLX = aaLegacyX.sandbox.espStatus();
    check('autoAim legacy drag migration is per-axis: Y=0.42 alone -> 0.50 (owner case X=0.5,Y=0.42), X=0.62 alone -> 0.50',
        ddLY.config.autoAimDragX === 0.5 && ddLY.config.autoAimDragY === 0.5 && Math.abs(ddLY.autoAim.dragBase.y - 201) < 0.05 &&
        ddLX.config.autoAimDragX === 0.5 && ddLX.config.autoAimDragY === 0.5 && Math.abs(ddLX.autoAim.dragBase.x - 437) < 0.05,
        JSON.stringify({ y: [ddLY.config.autoAimDragX, ddLY.config.autoAimDragY, ddLY.autoAim.dragBase], x: [ddLX.config.autoAimDragX, ddLX.config.autoAimDragY, ddLX.autoAim.dragBase] }));
    const spCalls = [];
    const aaPersist = makeSandbox({ demo: true, autoAimDragX: 0.5, autoAimDragY: 0.42 }, { setPref: (k, v) => spCalls.push([k, v]) });
    aaPersist.tick();
    check('autoAim legacy drag migration persists the new default via setPref (Y=0.50 saved; custom X not overwritten)',
        spCalls.some((c) => c[0] === 'autoAimDragY' && c[1] === 0.5) && !spCalls.some((c) => c[0] === 'autoAimDragX') &&
        aaPersist.sandbox.espStatus().config.autoAimDragY === 0.5,
        JSON.stringify(spCalls));
    const aaClamp = makeSandbox({ demo: true, autoAimDragX: 0.95, autoAimDragY: 0.05, autoAimMaxDragPt: 999 }); aaClamp.tick();
    dd = aaClamp.sandbox.espStatus();
    check('autoAim unsafe stored drag prefs clamp into the central safe rect (0.65/0.30) and maxDragPt to 160',
        dd.config.autoAimDragX === 0.65 && dd.config.autoAimDragY === 0.30 && dd.config.autoAimMaxDragPt === 160 &&
        Math.abs(dd.autoAim.dragBase.x - 0.65 * 874) < 0.05 && Math.abs(dd.autoAim.dragBase.y - 0.30 * 402) < 0.05 &&
        dd.autoAim.dragLimit.xMin >= dd.autoAim.safeRect.xMin - 0.01 && dd.autoAim.dragLimit.xMax <= dd.autoAim.safeRect.xMax + 0.01 &&
        dd.autoAim.dragLimit.yMin >= dd.autoAim.safeRect.yMin - 0.01 && dd.autoAim.dragLimit.yMax <= dd.autoAim.safeRect.yMax + 0.01,
        JSON.stringify({ c: [dd.config.autoAimDragX, dd.config.autoAimDragY, dd.config.autoAimMaxDragPt], base: dd.autoAim.dragBase, lim: dd.autoAim.dragLimit }));
    const aaManual = makeSandbox({ demo: true, autoAimDragX: 0.45, autoAimDragY: 0.55, autoAimMaxDragPt: 40 }); aaManual.tick();
    dd = aaManual.sandbox.espStatus();
    check('autoAim manual safe drag prefs remain selectable (0.45/0.55, maxDragPt 40)',
        dd.config.autoAimDragX === 0.45 && dd.config.autoAimDragY === 0.55 && dd.config.autoAimMaxDragPt === 40 &&
        Math.abs(dd.autoAim.dragBase.x - 0.45 * 874) < 0.05 && Math.abs(dd.autoAim.dragBase.y - 0.55 * 402) < 0.05 &&
        dd.autoAim.dragLimit && Math.abs(dd.autoAim.dragLimit.maxDragPt - 40) < 1e-9,
        JSON.stringify({ c: [dd.config.autoAimDragX, dd.config.autoAimDragY, dd.config.autoAimMaxDragPt], base: dd.autoAim.dragBase }));

    // Stronger camera-delta user override anomaly math (v1.1.20)
    const ovOver = aaSB.autoAimOverrideAnomaly(2.0, 0, 1.0, 0, 16.7, { overshootFactor: 1.25, overshootAddDeg: 0.15 });
    const ovLag = aaSB.autoAimOverrideAnomaly(0.8, 0, 1.0, 0, 16.7, { overshootFactor: 1.25, overshootAddDeg: 0.15 });
    const ovWrong = aaSB.autoAimOverrideAnomaly(-0.4, 0, 1.0, 0, 16.7, {});
    const ovNonCmd = aaSB.autoAimOverrideAnomaly(1.0, 0.2, 1.0, 0, 16.7, {});
    const ovIdle = aaSB.autoAimOverrideAnomaly(0.25, 0, 0, 0, 16.7, {});
    const ovJitter = aaSB.autoAimOverrideAnomaly(0.05, 0, 0, 0, 16.7, {});
    const ovGrace = aaSB.autoAimOverrideAnomaly(1.7, 0, 1.0, 0, 16.7, { overshootFactor: 2.8, overshootAddDeg: 0.15 });
    check('autoAim override anomaly: detects unexpected overshoot (>exp*1.25+0.15), wrong direction, non-commanded axis (>0.1deg) and idle camera rotation; ignores lag/small jitter/gain-mismatch grace',
        ovOver.trigger && ovOver.reason === 'yaw_overshoot' && !ovLag.trigger &&
        ovWrong.trigger && ovWrong.reason === 'yaw_wrong_direction' &&
        ovNonCmd.trigger && ovNonCmd.reason === 'pitch_non_commanded' &&
        ovIdle.trigger && ovIdle.reason === 'yaw_idle' && !ovJitter.trigger && !ovGrace.trigger,
        JSON.stringify({ over: ovOver.reason, lag: ovLag.trigger, wrong: ovWrong.reason, non: ovNonCmd.reason, idle: ovIdle.reason, jit: ovJitter.trigger, grace: ovGrace.trigger }));

    // v1.1.26 AutoAim presets (控えめ/標準/強め): apply tuning keys via setPref, never exceed the 8pt / 1.5deg
    // human-priority caps, and manual slider edits return the selector to カスタム.
    const presetStore = { demo: true };
    const presetS = makeSandbox(presetStore, { setPref: (k, v) => { presetStore[k] = v; } });
    const presetCustom = presetS.sandbox.espStatus();
    const presetGentle = presetS.sandbox.autoAimApplyPreset('控えめ');
    const presetStrong = presetS.sandbox.autoAimApplyPreset('強め');
    const presetStd = presetS.sandbox.autoAimApplyPreset('標準');
    const presetNames = presetS.sandbox.autoAimPresetNames();
    check('autoAim presets: default カスタム keeps existing defaults; 控えめ/強め/標準 apply coherent values via setPref and never exceed 8pt / 1.5deg caps',
        presetCustom.config.autoAimPreset === 'カスタム' && presetCustom.autoAim.preset === 'カスタム' &&
        presetCustom.config.autoAimMaxStepPx === 8 && presetCustom.config.autoAimMaxAngularStepDeg === 1.5 && presetCustom.config.autoAimRadius === 140 &&
        JSON.stringify(presetNames) === JSON.stringify(['カスタム', '控えめ', '標準', '強め']) &&
        presetGentle.autoAimPreset === '控えめ' && presetGentle.autoAimRadius === 110 && presetGentle.autoAimMaxStepPx === 5 &&
        presetGentle.autoAimMaxAngularStepDeg === 1.0 && presetGentle.autoAimDeadzonePt === 8 && presetGentle.autoAimStickyPx === 8 &&
        presetGentle.autoAimNoTargetGraceMs === 350 && presetGentle.autoAimMaxDragPt === 100 &&
        presetStrong.autoAimPreset === '強め' && presetStrong.autoAimRadius === 180 && presetStrong.autoAimMaxStepPx === 8 &&
        presetStrong.autoAimMaxAngularStepDeg === 1.5 && presetStrong.autoAimDeadzonePt === 4 && presetStrong.autoAimNoTargetGraceMs === 800 &&
        presetStrong.autoAimMaxDragPt === 150 &&
        presetStd.autoAimPreset === '標準' && presetStd.autoAimRadius === 140 && presetStd.autoAimMaxStepPx === 8 &&
        presetStd.autoAimMaxAngularStepDeg === 1.5 && presetStd.autoAimDeadzonePt === 6 && presetStd.autoAimStickyPx === 0 &&
        presetStd.autoAimNoTargetGraceMs === 500 && presetStd.autoAimMaxDragPt === 120 &&
        [presetGentle, presetStrong, presetStd].every(c => c.autoAimMaxStepPx <= 8 && c.autoAimMaxAngularStepDeg <= 1.5) &&
        presetS.sandbox.espStatus().config.autoAimPreset === '標準',
        JSON.stringify({ custom: presetCustom.config.autoAimPreset, gentle: [presetGentle.autoAimRadius, presetGentle.autoAimMaxStepPx, presetGentle.autoAimMaxAngularStepDeg], strong: [presetStrong.autoAimRadius, presetStrong.autoAimMaxStepPx, presetStrong.autoAimMaxAngularStepDeg], std: presetStd.autoAimRadius }));
    // Prefs UI changes autoAimPreset: onPrefs applies the preset; moving a tuning pref by hand returns to カスタム.
    presetStore.autoAimPreset = '控えめ';
    presetS.sandbox._onPrefs();
    const presetViaPrefs = presetS.sandbox.espStatus();
    presetStore.autoAimMaxStepPx = 12;
    presetS.sandbox._onPrefs();
    const presetAfterManual = presetS.sandbox.espStatus();
    check('autoAim presets: selecting a preset from prefs applies it via onPrefs; a manual tuning change flips autoAimPreset back to カスタム without rewriting the manual value',
        presetViaPrefs.config.autoAimPreset === '控えめ' && presetViaPrefs.config.autoAimRadius === 110 && presetViaPrefs.config.autoAimMaxStepPx === 5 &&
        presetAfterManual.config.autoAimPreset === 'カスタム' && presetAfterManual.config.autoAimMaxStepPx === 12 &&
        presetStore.autoAimPreset === 'カスタム',
        JSON.stringify({ viaPrefs: [presetViaPrefs.config.autoAimPreset, presetViaPrefs.config.autoAimRadius, presetViaPrefs.config.autoAimMaxStepPx], manual: [presetAfterManual.config.autoAimPreset, presetAfterManual.config.autoAimMaxStepPx] }));
    // In-game feedback: stats line AIM state label only when AutoAim is ON; lock marker ring/dot helper.
    const aimOnS = makeSandbox({ demo: true });
    aimOnS.sandbox.espSetConfig({ autoAim: true, autoAimShowCircle: true });
    aimOnS.tick();
    const aimOnScene = aimOnS.draws[aimOnS.draws.length - 1];
    const aimStats = aimOnScene.ops.find((o) => o.t === 'text' && /players\s+\d+fps/.test(o.s || ''));
    const aimOffStats = m.draws[m.draws.length - 1].ops.find((o) => o.t === 'text' && /players\s+\d+fps/.test(o.s || ''));
    const lmOps = [];
    const lmOk = aimOnS.sandbox.autoAimLockMarkerOps(lmOps, 437, 201, '#FFD60A', 0.95);
    check('autoAim feedback: stats line adds " | AIM 待機/ロック中/休止理由" only when AutoAim is ON; lock marker helper draws a lock-colour ring (r=9) + filled dot at the aim point',
        !!aimStats && / \| AIM 待機$/.test(aimStats.s) && !!aimOffStats && aimOffStats.s.indexOf('AIM') < 0 &&
        aimOnS.sandbox.autoAimStatusLabel() === '待機' &&
        lmOk === true && lmOps.length === 2 && lmOps[0].t === 'circle' && lmOps[0].r === 9 && lmOps[0].c.indexOf('rgba(255,214,10,') === 0 &&
        lmOps[1].r === 1.6 && lmOps[1].fill === true && lmOps[1].x === 437 && lmOps[1].y === 201 &&
        /if \(mp\) autoAimLockMarkerOps\(ops, mp\.x, mp\.y, cfg\.autoAimLockColor, 0\.95\);/.test(tweakCode) &&
        /if \(cfg\.autoAim\) \{ var aimLabel = autoAimStatusLabel\(\); if \(aimLabel\) stText \+= ' \| AIM ' \+ aimLabel; \}/.test(tweakCode),
        JSON.stringify({ on: aimStats && aimStats.s, off: aimOffStats && aimOffStats.s, lm: lmOps }));
})();

// 8b. Native touch JS bridge (Script.m / Script.h / AppDelegate.m)
const scriptTouchM = fs.readFileSync(path.join(root, 'jinsb/Script.m'), 'utf8');
const aaAppDelegateM = fs.readFileSync(path.join(root, 'jinsb/AppDelegate.m'), 'utf8');
const aaScriptH = fs.readFileSync(path.join(root, 'jinsb/Script.h'), 'utf8');
check('native touch bridge: Script.m binds touch.down/move/up/cancel/tap/status/available via TouchInject phase/tap_ex/status',
    /script_bind_touch\(c, identifier\);/.test(scriptTouchM) &&
    /touch\[@"down"\] = \^JSValue \*\(JSValue \*xV, JSValue \*yV, JSValue \*opts\)/.test(scriptTouchM) &&
    /touch\[@"move"\] = \^JSValue \*\(JSValue \*xV, JSValue \*yV, JSValue \*opts\)/.test(scriptTouchM) &&
    /touch\[@"up"\] = \^JSValue \*\(JSValue \*xV, JSValue \*yV, JSValue \*opts\)/.test(scriptTouchM) &&
    /touch\[@"cancel"\] = \^JSValue \*\(JSValue \*opts\)/.test(scriptTouchM) &&
    /touch\[@"tap"\] = \^JSValue \*\(JSValue \*xV, JSValue \*yV, JSValue \*durV\)/.test(scriptTouchM) &&
    /touch\[@"status"\] = \^JSValue \*\(void\)/.test(scriptTouchM) &&
    /touch\[@"available"\] = \^BOOL\(void\)/.test(scriptTouchM) &&
    /touchinject_phase\(@"down", xV\.toDouble, yV\.toDouble, finger, space, api\)/.test(scriptTouchM) &&
    /touchinject_phase\(@"move", xV\.toDouble, yV\.toDouble, finger, space, api\)/.test(scriptTouchM) &&
    /touchinject_phase\(@"up", xV\.toDouble, yV\.toDouble, finger, space, api\)/.test(scriptTouchM) &&
    /touchinject_tap_ex\(xV\.toDouble, yV\.toDouble, dur, 0, nil, nil\)/.test(scriptTouchM) &&
    /touchinject_status\(\)/.test(scriptTouchM) &&
    /o\[@"ok"\] = @\(\[r\[@"ok"\] boolValue\]\)/.test(scriptTouchM) && /o\[@"api"\]/.test(scriptTouchM) && /o\[@"error"\]/.test(scriptTouchM) &&
    /if \(!xV\.isNumber \|\| !yV\.isNumber\) return script_touch_error/.test(scriptTouchM) &&
    /@catch \(id e\) \{ return script_touch_error/.test(scriptTouchM));
check('native touch bridge: TouchInject safety kept (bks rejected, errors return {ok:false,error}, per-script finger ownership released on stop/off/reload and app termination)',
    /script_touch_api_disabled/.test(scriptTouchM) && /api bks_send is disabled/.test(scriptTouchM) &&
    /script_touch_owner_add\(identifier, finger\)/.test(scriptTouchM) && /script_touch_owner_remove\(identifier, finger\)/.test(scriptTouchM) &&
    /script_touch_release_owner\(identifier\)/.test(scriptTouchM) &&
    (scriptTouchM.match(/script_touch_release_owner\(identifier\);/g) || []).length >= 2 &&
    /if \(!active\) script_touch_release_owner\(identifier\);/.test(scriptTouchM) &&
    !/touchinject_cancel_all/.test(scriptTouchM) &&
    /@"scope": @"owned"/.test(scriptTouchM) &&
    /touchinject_phase\(@"cancel", NAN, NAN, n\.intValue, nil, nil\)/.test(scriptTouchM) &&
    /@"fingerCount": @\(owned\.count\)/.test(scriptTouchM) &&
    /void script_touch_release_all\(void\);/.test(aaScriptH) &&
    /void script_touch_release_all\(void\) \{/.test(scriptTouchM) &&
    /script_touch_release_all\(\);/.test(aaAppDelegateM) &&
    (aaAppDelegateM.match(/script_touch_release_all\(\);/g) || []).length >= 2 &&
    /#import "TouchInject\.h"/.test(scriptTouchM) && /#import "Script\.h"/.test(aaAppDelegateM));

if (failed) { console.log(failed + ' test(s) FAILED'); process.exit(1); }
console.log('ALL KNIVESESP HOST TESTS PASSED');
