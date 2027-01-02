#!/usr/bin/env node
// Host-side tests for the TapSpam ("長押し連打ボタン") floating auto-tap button tweak (no device needed).
// Run directly: node tools/test_tapspam.js
// Also imported by tools/test_knivesesp.js so the CI host-test step covers it.
//
// It compiles and runs the portable C core (jinsb/TapSpamCore.c) with the host C compiler against
// tools/test_tapspam_core.c (config clamping, random points inside the button shape, rate band/jitter,
// long-press/drag/spam state machine, stats), and statically checks the tweak, UI, prefs, MCP tool,
// workflow and docs wiring.
'use strict';
const fs = require('fs');
const os = require('os');
const path = require('path');
const cp = require('child_process');

function read(root, rel) {
    try { return fs.readFileSync(path.join(root, rel), 'utf8'); } catch (e) { return ''; }
}

function which(cmd) {
    try {
        const r = cp.spawnSync(cmd, ['--version'], { encoding: 'utf8', timeout: 5000 });
        return !r.error && r.status === 0;
    } catch (e) { return false; }
}

function findCompiler(root) {
    if (process.env.CC) return { kind: 'cc', cmd: process.env.CC };
    if (process.platform !== 'win32') {
        for (const c of ['cc', 'clang', 'gcc']) if (which(c)) return { kind: 'cc', cmd: c };
        // macOS runners may lack the /usr/bin/cc shim (CLT) while Xcode's clang works: ask xcrun.
        for (const probe of [['xcrun', ['--find', 'clang']], ['xcrun', ['-sdk', 'macosx', '--find', 'clang']]]) {
            try {
                const r = cp.spawnSync(probe[0], probe[1], { encoding: 'utf8', timeout: 10000 });
                const p = (r.stdout || '').trim().split(/\r?\n/).filter(Boolean).pop();
                if (!r.error && r.status === 0 && p && fs.existsSync(p)) {
                    const t = cp.spawnSync(p, ['--version'], { encoding: 'utf8', timeout: 5000 });
                    if (!t.error && t.status === 0) return { kind: 'cc', cmd: p };
                }
            } catch (e) {}
        }
        return null;
    }
    const vswhere = path.join(process.env['ProgramFiles(x86)'] || 'C:\\Program Files (x86)', 'Microsoft Visual Studio', 'Installer', 'vswhere.exe');
    if (fs.existsSync(vswhere)) {
        const r = cp.spawnSync(vswhere, ['-latest', '-products', '*', '-requires', 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64', '-property', 'installationPath'], { encoding: 'utf8', timeout: 15000 });
        const vs = (r.stdout || '').trim().split(/\r?\n/).filter(Boolean).pop();
        if (vs) {
            const vcvars = path.join(vs, 'VC', 'Auxiliary', 'Build', 'vcvars64.bat');
            if (fs.existsSync(vcvars)) return { kind: 'msvc', vcvars };
        }
    }
    for (const c of ['cl', 'clang', 'gcc', 'cc']) if (which(c)) return { kind: 'cc', cmd: c };
    return null;
}

function runCCoreTests(root, check) {
    const csrc = path.join(root, 'tools', 'test_tapspam_core.c');
    const ccore = path.join(root, 'jinsb', 'TapSpamCore.c');
    if (!fs.existsSync(csrc) || !fs.existsSync(ccore)) {
        check('TapSpam core C sources exist', false);
        return;
    }
    const compiler = findCompiler(root);
    if (!compiler) {
        check('TapSpam core C tests: host C compiler available', false, 'no cc/clang/gcc/cl found');
        return;
    }
    const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'tsp-core-'));
    const exe = path.join(tmpDir, process.platform === 'win32' ? 'tsp_core_test.exe' : 'tsp_core_test');
    const inc = path.join(root, 'jinsb');
    let compile = null;
    try {
        if (compiler.kind === 'msvc') {
            const bat = path.join(tmpDir, 'build.bat');
            const batText = [
                '@echo off',
                'call "' + compiler.vcvars + '" >nul',
                'if errorlevel 1 exit /b 1',
                'cd /d "' + tmpDir + '"',
                'cl /nologo /std:c11 /O2 /W3 /utf-8 /I "' + inc + '" /Fe:"' + exe + '" "' + csrc + '" "' + ccore + '"',
                'exit /b %ERRORLEVEL%',
                '',
            ].join('\r\n');
            fs.writeFileSync(bat, batText);
            compile = cp.spawnSync('cmd.exe', ['/d', '/c', bat], { encoding: 'utf8', timeout: 120000, cwd: tmpDir });
        } else {
            compile = cp.spawnSync(compiler.cmd, ['-std=c99', '-O2', '-Wall', '-Wextra', '-I', inc, '-o', exe, csrc, ccore, '-lm'], { encoding: 'utf8', timeout: 120000, cwd: tmpDir });
        }
        const compileOk = !compile.error && compile.status === 0 && fs.existsSync(exe);
        if (!compileOk) {
            console.log((compile.stdout || '') + (compile.stderr || ''));
            check('TapSpam core C tests compile', false, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
            return;
        }
        check('TapSpam core C tests compile', true, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
        const run = cp.spawnSync(exe, [], { encoding: 'utf8', timeout: 60000, cwd: tmpDir });
        const out = (run.stdout || '').replace(/\r\n/g, '\n');
        const lines = out.split('\n');
        let parsed = 0;
        for (const line of lines) {
            const m = line.match(/^(PASS|FAIL) (.+)$/);
            if (!m) continue;
            parsed++;
            check('TapSpam core: ' + m[2], m[1] === 'PASS');
        }
        if (parsed === 0) {
            console.log(out + (run.stderr || ''));
            check('TapSpam core C tests produced PASS/FAIL lines', false);
        }
        check('TapSpam core C test binary exits 0', run.status === 0, 'status=' + run.status);
    } finally {
        try { fs.rmSync(tmpDir, { recursive: true, force: true }); } catch (e) {}
    }
}

function runTapSpamTests(check, root) {
    root = root || path.resolve(__dirname, '..');
    const coreH = read(root, 'jinsb/TapSpamCore.h');
    const coreC = read(root, 'jinsb/TapSpamCore.c');
    const apiH = read(root, 'jinsb/TapSpam.h');
    const tweak = read(root, 'tweak_sources/TapSpam/TapSpam.m');
    const uiH = read(root, 'jinsb/TapSpamUI.h');
    const uiM = read(root, 'jinsb/TapSpamUI.m');
    const prefsM = read(root, 'jinsb/Prefs.m');
    const prefsUI = read(root, 'jinsb/PrefsUI.m');
    const tweakRT = read(root, 'jinsb/TweakRT.m');
    const mcpM = read(root, 'jinsb/MCP.m');
    const workflow = read(root, '.github/workflows/mcp-overlay.yml');
    const workflowNotes = workflow + '\n' + read(root, '.github/release-notes.txt');
    const canvasM = read(root, 'tweak_sources/ScriptCanvas/ScriptCanvas.m');
    const touchguardM = read(root, 'tweak_sources/TouchGuard/TouchGuard.m');
    const touchinjectM = read(root, 'tweak_sources/TouchInject/TouchInject.m');
    const pbx = read(root, 'jinsb.xcodeproj/project.pbxproj');
    const docs = read(root, 'TAPSPAM.md');

    // ---- 1. C core is real, portable and host tested ----
    check('TapSpam core: C header/impl exist with config/clamp, shape/point picking, rate scheduling/state machine/stats API',
        /tsp_config_defaults/.test(coreH) && /tsp_config_clamp/.test(coreH) && /tsp_rate_lower_hz/.test(coreH) &&
        /tsp_rate_upper_hz/.test(coreH) && /tsp_next_interval_ms/.test(coreH) && /tsp_next_hold_ms/.test(coreH) &&
        /tsp_effective_max_hold_ms/.test(coreH) && /tsp_point_in_button/.test(coreH) && /tsp_pick_tap_point/.test(coreH) &&
        /tsp_clamp_button_center/.test(coreH) && /tsp_default_button_center/.test(coreH) && /tsp_summarize/.test(coreH) &&
        /tsp_machine_begin/.test(coreH) && /tsp_machine_move/.test(coreH) && /tsp_machine_tick/.test(coreH) &&
        /tsp_machine_end/.test(coreH) && /tsp_machine_down_failed/.test(coreH) &&
        /#include "TapSpamCore\.h"/.test(coreC) && /int tsp_pick_tap_point\(/.test(coreC) &&
        /int tsp_machine_tick\(/.test(coreC) && /double tsp_next_interval_ms\(/.test(coreC));
    check('TapSpam core: button size range 44..240 (default 72), shapes circle/rounded/square, opacity 0.15..1',
        /TSP_MIN_BUTTON_SIZE_PT 44\.0/.test(coreH) && /TSP_MAX_BUTTON_SIZE_PT 240\.0/.test(coreH) &&
        /TSP_DEFAULT_BUTTON_SIZE_PT 72\.0/.test(coreH) && /TSP_SHAPE_CIRCLE = 0/.test(coreH) &&
        /TSP_SHAPE_ROUNDED = 1/.test(coreH) && /TSP_SHAPE_SQUARE = 2/.test(coreH) &&
        /TSP_MIN_OPACITY 0\.15/.test(coreH) && /TSP_MAX_OPACITY 1\.0/.test(coreH));
    check('TapSpam core: rate defaults/limits (base 5..30 default 15, max base..40 default 25, tolerance 0..50 default 20, hold 1..200 default 15)',
        /TSP_MIN_BASE_RATE_HZ 5\.0/.test(coreH) && /TSP_MAX_BASE_RATE_HZ 30\.0/.test(coreH) &&
        /TSP_DEFAULT_BASE_RATE_HZ 15\.0/.test(coreH) && /TSP_MAX_MAX_RATE_HZ 40\.0/.test(coreH) &&
        /TSP_DEFAULT_MAX_RATE_HZ 25\.0/.test(coreH) && /TSP_MAX_RATE_TOLERANCE_PCT 50\.0/.test(coreH) &&
        /TSP_DEFAULT_RATE_TOLERANCE_PCT 20\.0/.test(coreH) && /TSP_DEFAULT_TAP_HOLD_MS 15\.0/.test(coreH) &&
        /TSP_DEFAULT_LONG_PRESS_MS 250\.0/.test(coreH) && /TSP_DEFAULT_DRAG_THRESHOLD_PT 12\.0/.test(coreH));
    check('TapSpam core: interval picks a random rate in [base*(1-tol), min(base*(1+tol), maxRateHz)] and clamps jitter inside the band',
        /double tsp_next_interval_ms\(/.test(coreC) && /double lo = k\.baseRateHz \* \(1\.0 - k\.rateTolerancePct \/ 100\.0\);/.test(coreC) &&
        /if \(hi > k\.maxRateHz\) hi = k\.maxRateHz;/.test(coreC) && /double jitter = \(v \* 2\.0 - 1\.0\) \* k\.jitterMs;/.test(coreC) &&
        /if \(out < minInterval\) out = minInterval;/.test(coreC) && /if \(out > maxInterval\) out = maxInterval;/.test(coreC));
    check('TapSpam core: random point inside circle is a uniform disk (r = innerR * sqrt(u), theta = 2*pi*v), rounded/square stay inside inner shape',
        /double r = half \* sqrt\(a\);/.test(coreC) && /double theta = 2\.0 \* M_PI \* b;/.test(coreC) &&
        /TSP_POINT_EDGE_PAD_PT 1\.5/.test(coreH) && /double innerRc = rc - pad;/.test(coreC) &&
        /if \(x < 0\.0\) x = 0\.0; if \(x > uprightW\) x = uprightW;/.test(coreC));
    check('TapSpam core: state machine IDLE/WAITING/SPAMMING/DRAGGING/SPAM_STOPPED and TAP_DOWN/TAP_UP/SPAM_STOPPED actions',
        /TSP_STATE_IDLE = 0/.test(coreH) && /TSP_STATE_WAITING = 1/.test(coreH) && /TSP_STATE_SPAMMING = 2/.test(coreH) &&
        /TSP_STATE_DRAGGING = 3/.test(coreH) && /TSP_STATE_SPAM_STOPPED = 4/.test(coreH) &&
        /TSP_ACTION_TAP_DOWN = 1/.test(coreH) && /TSP_ACTION_TAP_UP = 2/.test(coreH) && /TSP_ACTION_SPAM_STOPPED = 3/.test(coreH) &&
        /SPAMMING: button stays put/.test(coreC) && /TSP_HARD_MAX_HOLD_MS 60000\.0/.test(coreH));
    check('TapSpam core: touch gate API (TspTouchGate; begin/begin_simulated/move/end/should_pass_through/force_end) owns sessions and rejects synthetic/stray touches',
        /typedef struct TspTouchGate/.test(coreH) && /int tsp_gate_begin\(TspTouchGate \*g, uint64_t touchId\);/.test(coreH) &&
        /int tsp_gate_begin_simulated\(TspTouchGate \*g\);/.test(coreH) && /int tsp_gate_move\(TspTouchGate \*g, uint64_t touchId\);/.test(coreH) &&
        /int tsp_gate_end\(TspTouchGate \*g, uint64_t touchId, int cancelled, int \*outWasSimulated\);/.test(coreH) &&
        /int tsp_gate_should_pass_through\(const TspTouchGate \*g, int spamActive\);/.test(coreH) &&
        /void tsp_gate_force_end\(TspTouchGate \*g\);/.test(coreH) &&
        /int tsp_gate_begin\(TspTouchGate \*g, uint64_t touchId\)/.test(coreC) &&
        /int tsp_gate_begin_simulated\(TspTouchGate \*g\)/.test(coreC) &&
        /int tsp_gate_end\(TspTouchGate \*g, uint64_t touchId, int cancelled, int \*outWasSimulated\)/.test(coreC) &&
        /if \(g->simulated\) \{[\s\S]{0,160}never by a touch/.test(coreC) &&
        /if \(touchId != g->activeTouchId\) \{[\s\S]{0,120}synthetic tap up or another finger/.test(coreC));
    check('TapSpam core: remote hit-test class guard accepts only TapSpamButtonWindow/TapSpamButtonView twins and rejects UIWindow/UIView/shared superclasses',
        /int tsp_remote_class_matches\(const char \*windowClassName, const char \*viewClassName\);/.test(coreH) &&
        /int tsp_remote_class_matches\(const char \*windowClassName, const char \*viewClassName\) \{/.test(coreC) &&
        /"TapSpamButtonWindow"/.test(coreC) && /"TapSpamButtonView"/.test(coreC) &&
        /wc != '\\0' && wc != '_'/.test(coreC) && /vc != '\\0' && vc != '_'/.test(coreC));
    check('TapSpam core: pass-through strategy (simulate hides, physical relocates window off-screen without cancelling the physical touch) + park origin helpers',
        /typedef enum \{\s*TSP_PT_STRATEGY_IDLE = 0,\s*TSP_PT_STRATEGY_SIMULATE_HIDDEN = 1,\s*TSP_PT_STRATEGY_PHYSICAL_RELOCATE = 2,\s*\} TspPassThroughStrategy;/.test(coreH) &&
        /int tsp_pass_through_strategy\(int holding, int simulated, int spamActive\);/.test(coreH) &&
        /const char \*tsp_pass_through_strategy_name\(int strategy\);/.test(coreH) &&
        /int tsp_pass_through_preserves_physical_touch\(int strategy\);/.test(coreH) &&
        /void tsp_park_window_origin\(double sizePt, double \*outX, double \*outY\);/.test(coreH) &&
        /"simulate_hidden"/.test(coreC) && /"physical_relocate"/.test(coreC) &&
        /double v = -\(sizePt \* 3\.0 \+ 100\.0\);/.test(coreC));

    runCCoreTests(root, check);

    // ---- 2. Tweak source ----
    check('TapSpam tweak: portable core + public header + TouchInject safe API imported; no Logos/Theos; no gesture recognizer',
        /#import "TapSpam\.h"/.test(tweak) && /#import "TapSpamCore\.h"/.test(tweak) &&
        /#import "TouchInject\.h"/.test(tweak) && /#import "TouchInjectCore\.h"/.test(tweak) &&
        /#import "Prefs\.h"/.test(tweak) && !/%hook/.test(tweak) && !/%ctor/.test(tweak) &&
        !/UILongPressGestureRecognizer/.test(tweak) && !/UIPanGestureRecognizer/.test(tweak));
    check('TapSpam tweak: twin classes TapSpamButtonWindow (UIWindow) / TapSpamButtonView (UIView) at Alert+15 (2015, above TouchGuard 2012 and ESP 2005), hidden by default, shown only when enabled',
        /@interface TapSpamButtonWindow : UIWindow/.test(tweak) && /@interface TapSpamButtonView : UIView/.test(tweak) &&
        /@implementation TapSpamButtonWindow/.test(tweak) && /@implementation TapSpamButtonView/.test(tweak) &&
        /kTSWindowLevelOffset = 15\.0/.test(tweak) && /window\.windowLevel = UIWindowLevelAlert \+ kTSWindowLevelOffset;/.test(tweak) &&
        /window\.hidden = YES;/.test(tweak) && /pref|gEnabledPref/.test(tweak) &&
        /if \(!gEnabledPref\)/.test(tweak) && /pref\.TapSpam\.enabled is ON/.test(tweak) &&
        /button created: class=TapSpamButtonWindow level=%.0f/.test(tweak) && /\[tapspam\] ready:/.test(tweak));
    check('TapSpam tweak: own touchesBegan/Moved/Ended/Cancelled handlers + drag threshold; short press does nothing; drag moves button and persists x/y',
        /- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event/.test(tweak) &&
        /- \(void\)touchesMoved:/.test(tweak) && /- \(void\)touchesEnded:/.test(tweak) && /- \(void\)touchesCancelled:/.test(tweak) &&
        /tsp_handle_touches\(touches, 0\)/.test(tweak) && /tsp_handle_touches\(touches, 1\)/.test(tweak) &&
        /tsp_handle_touches\(touches, 2\)/.test(tweak) && /tsp_handle_touches\(touches, 3\)/.test(tweak) &&
        /dx \* dx \+ dy \* dy > th \* th/.test(tweak) && /gShared\.dragMode = 1;/.test(tweak) &&
        /tsp_persist_position\(\);/.test(tweak) && /prefs_set\(kTSTweak, @"x",/.test(tweak) && /prefs_set\(kTSTweak, @"y",/.test(tweak) &&
        /gShortPresses \+= 1;/.test(tweak) && /gDrags \+= 1;/.test(tweak));
    check('TapSpam tweak: long press state machine (tsp_machine_begin/move/tick/end), spam timer 2 ms + idle timer 250 ms, button does not move while spamming',
        /tsp_machine_begin\(&gMachine, now, ux, uy, &gCfg\)/.test(tweak) && /tsp_machine_tick\(&gMachine, now, &gCfg, tsp_rand01\(\), tsp_rand01\(\), tsp_rand01\(\), &act\)/.test(tweak) &&
        /tsp_machine_move\(&gMachine, now, curUx, curUy, gCfg\.dragThresholdPt\)/.test(tweak) && /tsp_machine_end\(&gMachine\)/.test(tweak) &&
        /kTSFastTimerSec = 0\.002/.test(tweak) && /kTSIdleTimerSec = 0\.25/.test(tweak) &&
        /dispatch_source_set_timer\(t, dispatch_time\(DISPATCH_TIME_NOW, 0\),/.test(tweak) &&
        /if \(gShared\.spamActive\) \{[\s\S]{0,220}button must not move/.test(tweak) &&
        /tsp_finish_spam\(@"max_hold"\)/.test(tweak) && /TSP_ACTION_TAP_DOWN/.test(tweak) && /TSP_ACTION_TAP_UP/.test(tweak));
    check('TapSpam tweak: pass-through — window+view hitTest/pointInside return nil/NO when gPassThrough atomic is set or point outside the shape; set on touchesBegan, cleared on release/stop/hide',
        /static int tsp_pass_through_now\(void\) \{\s*return atomic_load\(&gPassThrough\) != 0/.test(tweak) &&
        (tweak.match(/if \(tsp_pass_through_now\(\)\) return nil;/g) || []).length >= 2 &&
        (tweak.match(/if \(tsp_pass_through_now\(\)\) return NO;/g) || []).length >= 2 &&
        /tsp_point_in_button\(shape, point\.x, point\.y, size, size\)/.test(tweak) &&
        /atomic_store\(&gPassThrough, 1\);/.test(tweak) &&
        /atomic_store\(&gPassThrough, 0\);/.test(tweak) &&
        /gTSShapeAtomic/.test(tweak) && /gTSSizeMilliPt/.test(tweak) &&
        /if \(!wasSpam && !wasSim\) atomic_store\(&gPassThrough, 0\);/.test(tweak) &&
        /gButtonWin\.hidden = NO;/.test(tweak) && /gButtonWin\.hidden = YES;/.test(tweak));
    check('TapSpam tweak: SpringBoard-level remote hitTest/pointInside pass-through while held/spamming (class_replaceMethod sched_yield stub, saved IMPs restored, plain-proxy probe verified)',
        /extern uint64_t rl_c\(const char \*function, int nargs, \.\.\.\);/.test(tweak) &&
        /extern uint64_t rl_fn\(const char \*name\);/.test(tweak) && /rl_as_proxy\(/.test(tweak) && /rl_plain_proxy\(/.test(tweak) &&
        /@interface RLProxy : NSProxy/.test(tweak) &&
        /static BOOL tsp_remote_capture\(void\)/.test(tweak) && /static BOOL tsp_remote_set_passthrough\(BOOL on\)/.test(tweak) &&
        /static BOOL tsp_remote_probe_hit_nil\(void\)/.test(tweak) && /static void tsp_sync_pass_through\(BOOL on, NSString \*reason\)/.test(tweak) &&
        /rl_fn\("sched_yield"\)/.test(tweak) && /rl_sel\("hitTest:withEvent:"\)/.test(tweak) && /rl_sel\("pointInside:withEvent:"\)/.test(tweak) &&
        /rl_cstr\("@40@0:8\{CGPoint=dd\}16@32"\)/.test(tweak) && /rl_cstr\("B40@0:8\{CGPoint=dd\}16@32"\)/.test(tweak) &&
        /rl_c\("class_replaceMethod", 4, gRemoteWinClass, hitSel, gRemoteZeroImp, hitTypes\)/.test(tweak) &&
        /rl_c\("class_replaceMethod", 4, gRemoteWinClass, hitSel, gRemoteWinHitOrig, hitTypes\)/.test(tweak) &&
        /rl_c\("class_replaceMethod", 4, gRemoteViewClass, hitSel, gRemoteViewHitOrig, hitTypes\)/.test(tweak) &&
        /method_getImplementation/.test(tweak) && /rl_plain_proxy\(gRemoteWinRemote\)/.test(tweak) &&
        /gRemotePassThroughVerified/.test(tweak) && /gRemotePassThroughError/.test(tweak) &&
        /tsp_remote_capture\(\);/.test(tweak) && /tsp_sync_pass_through\(YES, simulated \? @"simulate" : @"hold"\);/.test(tweak) &&
        /tsp_sync_pass_through\(NO, reason\.length \? reason : @"session_end"\);/.test(tweak) &&
        /if \(!stillHeld\) tsp_sync_pass_through\(NO, reason \?: @"finish_spam"\);/.test(tweak) &&
        /gRemotePassThroughOn \|\| gWindowInteractionDisabled \|\| gPassThroughWindowHidden \|\| gWindowRelocated \|\| atomic_load\(&gPassThrough\)/.test(tweak) &&
        /tsp_sync_pass_through\(NO, @"idle_watchdog"\)/.test(tweak));
    const ptSimBranch = (tweak.match(/if \(strategy == TSP_PT_STRATEGY_SIMULATE_HIDDEN\) \{[\s\S]{0,420}?\n            \}/) || [''])[0];
    const ptPhysBranch = (tweak.match(/else if \(strategy == TSP_PT_STRATEGY_PHYSICAL_RELOCATE\) \{[\s\S]{0,900}?\n            \}/) || [''])[0];
    check('TapSpam tweak: remote class guard (log real class/super names, refuse shared superclasses) + strategy split (simulate window hidden+noninteractive; physical keeps userInteractionEnabled/hidden untouched so existing UITouch is never cancelled)',
        /static NSString \*tsp_remote_class_name\(uint64_t cls\)/.test(tweak) &&
        /rl_c\("class_getName", 1, cls\)/.test(tweak) && /rl_string\(p\)/.test(tweak) &&
        /rl_c\("class_getSuperclass", 1, wcls\)/.test(tweak) && /rl_c\("class_getSuperclass", 1, vcls\)/.test(tweak) &&
        /tsp_remote_class_matches\(wn\.UTF8String, vn\.UTF8String\)/.test(tweak) &&
        /if \(!wcls \|\| !zero \|\| !gRemoteClassOk\)/.test(tweak) &&
        /refusing to replace a shared class/.test(tweak) && /remote class check:/.test(tweak) &&
        /gRemoteClassOk/.test(tweak) && /gRemoteWinClassName/.test(tweak) && /gRemoteViewClassName/.test(tweak) &&
        /gRemoteWinSuperName/.test(tweak) && /gRemoteViewSuperName/.test(tweak) &&
        /gButtonWin\.userInteractionEnabled = NO;/.test(tweak) && /gWindowInteractionDisabled = YES;/.test(tweak) &&
        /gButtonWin\.userInteractionEnabled = YES;/.test(tweak) && /gWindowInteractionDisabled = NO;/.test(tweak) &&
        /int strategy = tsp_pass_through_strategy\(holding, simulated \? 1 : 0, 1\);/.test(tweak) &&
        /tsp_pass_through_preserves_physical_touch\(strategy\)/.test(tweak) &&
        /if \(strategy == TSP_PT_STRATEGY_SIMULATE_HIDDEN\)/.test(ptSimBranch) &&
        /gButtonWin\.userInteractionEnabled = NO;/.test(ptSimBranch) && /gButtonWin\.hidden = YES;/.test(ptSimBranch) &&
        /gPassThroughWindowHidden = YES;/.test(ptSimBranch) &&
        /if \(strategy == TSP_PT_STRATEGY_PHYSICAL_RELOCATE\)/.test(ptPhysBranch) &&
        !/userInteractionEnabled = NO/.test(ptPhysBranch) && !/hidden = YES/.test(ptPhysBranch) && !/hidden = NO/.test(ptPhysBranch) &&
        /gWindowRelocated = YES;/.test(tweak) &&
        /static void tsp_park_capture_window\(void\)/.test(tweak) && /tsp_park_window_origin\(size, &px, &py\)/.test(tweak) &&
        /gButtonWin\.frame = CGRectMake\(px, py, size, size\);/.test(tweak) &&
        /gShared\.winFrameX = px; gShared\.winFrameY = py;/.test(tweak) &&
        /if \(!gSimulated && !gWindowRelocated\) tsp_park_capture_window\(\);/.test(tweak) &&
        /physical pass-through: parked capture window off-screen/.test(tweak) &&
        /if \(gPassThroughWindowHidden\) \{[\s\S]{0,240}gButtonWin\.hidden = NO;/.test(tweak) &&
        /strategy=%s windowHidden=%d windowNonInteractive=%d windowRelocated=%d physicalHoldPreserved=%d remoteClassOk=%d/.test(tweak) &&
        /@"released"/.test(tweak) &&
        !/gSimHiddenFallback/.test(tweak) && !/simulate fallback: hid button window/.test(tweak));
    check('TapSpam tweak: physical hold strategy parks the capture window off-screen at spam start, layout keeps the parked frame while updating geometry, is restored on release/cancel/maxHold end, and status reports strategy/relocation flags',
        /gWindowRelocated/.test(tweak) &&
        /if \(gWindowRelocated\) \{[\s\S]{0,1400}keep the shared[\s\S]{0,700}return;/.test(tweak) &&
        /if \(gWindowRelocated\) \{\s*gWindowRelocated = NO;\s*tsp_layout_button\(\);/.test(tweak) &&
        /gWindowRelocated = NO;/.test(tweak) &&
        /@"strategy": @\(tsp_pass_through_strategy_name\(ptStrategy\)\)/.test(tweak) &&
        /"physicalHoldPreserved"/.test(tweak) && /"windowRelocated"/.test(tweak) && /"ignoresHitTestSet"/.test(tweak) &&
        /"windowOnScreen"/.test(tweak) && /@"strategy"/.test(tweak) &&
        /@"physicalHoldPreserved"/.test(tweak) && /@"windowRelocated"/.test(tweak) && /@"ignoresHitTestSet"/.test(tweak) &&
        /if \(gRemotePassThroughOn \|\| gWindowInteractionDisabled \|\| gPassThroughWindowHidden \|\| gWindowRelocated/.test(tweak) &&
        /gWindowRelocated \|\| atomic_load\(&gPassThrough\)/.test(tweak) &&
        !/physicalHoldPreserved.*userInteractionEnabled/.test(tweak));
    check('TapSpam tweak: physical/simulated session ownership via TspTouchGate — synthetic taps never start/end sessions, only the owner UITouch id moves/ends, simulate ignores all touch ends',
        /TspTouchGate gate;/.test(tweak) && /tsp_gate_begin\(&gShared\.gate, tid\)/.test(tweak) &&
        /tsp_gate_begin_simulated\(&gShared\.gate\)/.test(tweak) && /tsp_gate_move\(&gShared\.gate, tid\)/.test(tweak) &&
        /tsp_gate_end\(&gShared\.gate, tid, phase == 3, &wasSim\)/.test(tweak) && /tsp_gate_force_end\(&gShared\.gate\)/.test(tweak) &&
        /tsp_gate_should_pass_through\(&gateSnap, spamActive \|\| machineSpamming\)/.test(tweak) &&
        /tsp_touch_remote_id\(/.test(tweak) && /rl_as_proxy\(t\)/.test(tweak) && /tsp_select_touch\(/.test(tweak) &&
        /static UITouch \*tsp_select_touch\(NSSet \*touches, uint64_t activeId, uint64_t \*outId\)/.test(tweak) &&
        /activeTouchId/.test(tweak) && !/gShared\.holding/.test(tweak) && !/gShared\.simulated/.test(tweak) &&
        /acceptedBegins/.test(tweak) && /ignoredNewTouches/.test(tweak) && /rejectedOtherTouches/.test(tweak));
    check('TapSpam tweak: spam taps use random point inside button shape (tsp_pick_tap_point with shape/size/button centre) sent via TouchInject down/up (upright)',
        /tsp_pick_tap_point\(gCfg\.shape, gButtonUx, gButtonUy, gCfg\.buttonSizePt, lw, lh, tsp_rand01\(\), tsp_rand01\(\), &ux, &uy\)/.test(tweak) &&
        /touchinject_phase\(@"down", ux, uy, TI_FINGER_ID_TAPSPAM, @"upright", nil\)/.test(tweak) &&
        /touchinject_phase\(@"up", ux, uy, TI_FINGER_ID_TAPSPAM, @"upright", nil\)/.test(tweak) &&
        /gPendingUx = ux; gPendingUy = uy; gPendingDownAt = now;/.test(tweak) &&
        /tsp_push_point_sample\(ux, uy\);/.test(tweak) && !/tsp_push_sample\(gPointXs, &gPointSampleCount/.test(tweak) &&
        !/tsp_push_sample\(gPointYs, &gPointSampleCount/.test(tweak) &&
        /tap #%lld down upright=\(%.1f,%.1f\) natural=\(%.1f,%.1f\)/.test(tweak) &&
        /lastPoints/.test(tweak) && /pointStdX/.test(tweak) && /pointStdY/.test(tweak));
    check('TapSpam tweak: coordinate statistics use upright logical points with a single shared point sample count/arrays (no mixed natural/upright or staggered X/Y samples)',
        /static void tsp_push_point_sample\(double x, double y\)/.test(tweak) &&
        /gPointXs\[gPointSampleCount\] = x;[\s\S]{0,90}gPointYs\[gPointSampleCount\] = y;[\s\S]{0,40}gPointSampleCount\+\+;/.test(tweak) &&
        /tsp_summarize\(gPointXs, gPointSampleCount, &sx\);[\s\S]{0,80}tsp_summarize\(gPointYs, gPointSampleCount, &sy\);/.test(tweak) &&
        /@"pointSpace": @"upright"/.test(tweak) && /@"pointSampleCount"/.test(tweak));
    check('TapSpam tweak: measured/lastPoints reset per session and on config/position/prefs changes (no samples from older sessions or old button positions)',
        /static void tsp_reset_measurements\(void\)/.test(tweak) &&
        (tweak.match(/tsp_reset_measurements\(\);/g) || []).length >= 6 &&
        /gSessionStartDowns = gMachine\.downCount;[\s\S]{0,160}tsp_reset_measurements\(\);/.test(tweak) &&
        /tsp_abort_session\(@"config"\);[\s\S]{0,80}tsp_reset_measurements\(\);/.test(tweak) &&
        /tsp_abort_session\(@"reset_position"\);[\s\S]{0,80}tsp_reset_measurements\(\);/.test(tweak) &&
        /tsp_abort_session\(@"pref_changed"\);[\s\S]{0,80}tsp_reset_measurements\(\);/.test(tweak) &&
        /gHasSavedPos = YES;[\s\S]{0,80}tsp_reset_measurements\(\);/.test(tweak) &&
        /@"measurementScope": @"current_session"/.test(tweak));
    check('TapSpam tweak: rate/config fields wired (baseRateHz, maxRateHz, rateTolerance, tapHoldMs, jitterMs, longPressDelayMs, dragThresholdPt, maxHoldMs, buttonSizePt, shape, opacity) with clamping',
        /c\.baseRateHz = tsp_pref_number\(@"baseRateHz"/.test(tweak) && /c\.maxRateHz = tsp_pref_number\(@"maxRateHz"/.test(tweak) &&
        /c\.rateTolerancePct = tsp_pref_number\(@"rateTolerance"/.test(tweak) && /c\.tapHoldMs = tsp_pref_number\(@"tapHoldMs"/.test(tweak) &&
        /c\.jitterMs = tsp_pref_number\(@"jitterMs"/.test(tweak) && /c\.buttonSizePt = tsp_pref_number\(@"buttonSizePt"/.test(tweak) &&
        /c\.longPressDelayMs = tsp_pref_number\(@"longPressDelayMs"/.test(tweak) && /c\.dragThresholdPt = tsp_pref_number\(@"dragThresholdPt"/.test(tweak) &&
        /c\.maxHoldMs = tsp_pref_number\(@"maxHoldMs"/.test(tweak) && /tsp_config_clamp\(&c\)/.test(tweak) &&
        /buttonSize"|@"buttonSize"/.test(tweak) && /rateTolerancePct/.test(tweak) && /@"shape"/.test(tweak) &&
        /prefs_set\(kTSTweak, @"buttonSizePt"/.test(tweak) && /prefs_set\(kTSTweak, @"baseRateHz"/.test(tweak) &&
        /prefs_set\(kTSTweak, @"maxRateHz"/.test(tweak) && /prefs_set\(kTSTweak, @"rateTolerance"/.test(tweak) &&
        /rl_pref_changed\("TapSpam"/.test(tweak) && /tsp_pref_changed/.test(tweak));
    check('TapSpam tweak: residual-down safety — pending synthetic down released per-finger (cancel -> up, id5 only; no cancel_all fallback), up failures handled, down/up counters balanced, safe no-op init cleanup',
        /tsp_release_pending\(NSString \*reason\)/.test(tweak) && /touchinject_phase\(@"cancel", px, py, TI_FINGER_ID_TAPSPAM, @"upright", nil\)/.test(tweak) &&
        /touchinject_phase\(@"up", px, py, TI_FINGER_ID_TAPSPAM, @"upright", nil\)/.test(tweak) &&
        !/touchinject_cancel_all/.test(tweak) &&
        /no all-finger cancel fallback/.test(tweak) &&
        /tap up failed/.test(tweak) && /emergency cancel/.test(tweak) && /gUpFails \+= 1;/.test(tweak) &&
        /gUps \+= 1;/.test(tweak) && /gDowns \+= 1;/.test(tweak) && /gCancels \+= 1;/.test(tweak) &&
        /downUpDelta = gDowns - gUps/.test(tweak) && /residualDown/.test(tweak) &&
        /cancel_all disabled: no blind synthetic up\/cancel at inject/.test(tweak) && /gInitCleanup = \[ic copy\];/.test(tweak) &&
        /fingerCancelOk/.test(tweak) && /cancelAllDisabled/.test(tweak) &&
        /initCleanup done=%d/.test(tweak) && /gMachine\.state = TSP_STATE_IDLE/.test(tweak) &&
        /tsp_finish_spam\(@"up_failed"\)/.test(tweak) && /if \(gPendingDown \|\| tsp_machine_pending_down\(&gMachine\)\)/.test(tweak));
    check('TapSpam tweak: button visual size/shape matches window/view/hit-test/spam range (frame size, cornerRadius, atomic shape/size, label font) and pressed/drag/spam colour change',
        /gButtonWin\.frame = wf;/.test(tweak) && /gButtonView\.frame = CGRectMake\(0\.0, 0\.0, size, size\);/.test(tweak) &&
        /gButtonView\.layer\.cornerRadius = tsp_corner_radius\(gCfg\.shape, size\);/.test(tweak) &&
        /atomic_store\(&gTSShapeAtomic, gCfg\.shape\);/.test(tweak) && /atomic_store\(&gTSSizeMilliPt, \(int\)lround\(size \* 100\.0\)\);/.test(tweak) &&
        /gShared\.sizePt = size;/.test(tweak) && /gButtonView\.backgroundColor = \[UIColor colorWithRed:r green:g blue:b alpha:alpha\];/.test(tweak) &&
        /text = @"待機"/.test(tweak) && /text = @"連打中"/.test(tweak) && /text = @"移動"/.test(tweak) && /text = @"停止"/.test(tweak) &&
        /gButtonLabel\.font = \[UIFont boldSystemFontOfSize:fs\]/.test(tweak));
    check('TapSpam tweak UX: hint sub-label (長押しで連打 / 長押し NN% progress / 指を離すと停止 / 離して移動) shown next to the main label, throttled 5% progress updates during WAITING, retired with the button',
        /gButtonSubLabel/.test(tweak) && /長押しで連打/.test(tweak) && /離して移動/.test(tweak) && /指を離すと停止/.test(tweak) &&
        /tsp_update_wait_progress\(double now\)/.test(tweak) && /pct \/ 5 == gLastWaitPct \/ 5/.test(tweak) &&
        /"長押し %d%%"/.test(tweak) && /gLastWaitPct = -1;/.test(tweak) &&
        /if \(gMachine\.state == TSP_STATE_WAITING && !dragMode && !simulated\) tsp_update_wait_progress\(now\);/.test(tweak) &&
        /gButtonSubLabel\.frame = CGRectMake\(4\.0, size \* 0\.62, size - 8\.0, size \* 0\.28\);/.test(tweak) &&
        /if \(gButtonSubLabel\) tsp_retire_object\(gButtonSubLabel\);/.test(tweak));
    check('TapSpam tweak: respring safety (stale SpringBoard pid drops proxies/timers without releasing into new SB, rl_when_app_gone hides button, no makeKeyWindow/becomeFirstResponder)',
        /tsp_drop_stale_button/.test(tweak) && /gButtonWindowSBpid != g_inj_sbpid/.test(tweak) &&
        /tsp_button_retire/.test(tweak) && /gRetiredProxies/.test(tweak) &&
        /rl_when_app_gone\(window, @selector\(setHidden:\), YES\)/.test(tweak) &&
        !/makeKeyWindow|makeKeyAndVisible|becomeFirstResponder/.test(tweak) &&
        /SpringBoard changed \(pid/.test(tweak));
    check('TapSpam tweak: no disabled/dangerous API (no bks_send/BKSHID/BackBoardServices, no ScriptCanvas/ESP/TouchGuard window tampering, no game injection)',
        !/touchinject_phase\(@"bks|BKSHID|BackBoardServices|ti_sb_sym\("BKSHID/.test(tweak) && !/script_canvas_|overlay_hud_|esp_demo_/.test(tweak) &&
        !/TouchGuardWindow|TouchGuardBlockWindow|ScriptCanvasWindow/.test(tweak) &&
        !/app_inject|inject_app|MemoryEngine|krw_/.test(tweak) &&
        /touchinject_phase\(/.test(tweak) && !/touchinject_tap_ex\(/.test(tweak));
    check('TapSpam tweak: orients via activeInterfaceOrientation -> UIDevice -> FBS -> scene -> last and converts natural/upright with TouchInjectCore (rotation 4 directions, window-local + frame origin)',
        /@interface UIApplication \(TapSpamActiveOrientation\)/.test(tweak) && /activeInterfaceOrientation/.test(tweak) &&
        /FBSOrientationObserver/.test(tweak) && /ti_natural_to_logical\(gRotation, gNatW, gNatH, gButtonNatX, gButtonNatY, &ux, &uy\)/.test(tweak) &&
        /ti_logical_to_natural\(gRotation, gNatW, gNatH, ux, uy, &gButtonNatX, &gButtonNatY\)/.test(tweak) &&
        /ti_logical_size\(gRotation, gNatW, gNatH, &lw, &lh\)/.test(tweak) &&
        /ti_window_local_to_natural\(\(TiWindowMode\)mode, rot, natW, natH, fx, fy, p\.x, p\.y, &nx, &ny, ux, uy\)/.test(tweak) &&
        /gRotationSource = @"active"/.test(tweak) && /gRotationSource = @"fbs"/.test(tweak) && /gRotationSource = @"scene"/.test(tweak));
    check('TapSpam tweak: status exposes button centre/size/range, config base/max/tolerance, counts, measured rate/point spread, lastPoints, holding/spamActive/passThrough, residual fingers, lastError, initCleanup',
        /NSDictionary \*tapspam_status\(void\)/.test(tweak) && /@"buttonCenterUpright"/.test(tweak) && /@"buttonCenterNatural"/.test(tweak) &&
        /@"spamRange"/.test(tweak) && /@"buttonSizePt"/.test(tweak) && /@"baseRateHz"/.test(tweak) &&
        /@"maxRateHz"/.test(tweak) && /@"rateTolerance"/.test(tweak) && /@"rateLowerHz"/.test(tweak) && /@"rateUpperHz"/.test(tweak) &&
        /@"rateChoicesHz"/.test(tweak) && /@"maxRateChoicesHz"/.test(tweak) && /@"toleranceRangePct"/.test(tweak) &&
        /@"measured"/.test(tweak) && /@"rateAvgHz"/.test(tweak) && /@"rateMinHz"/.test(tweak) && /@"rateMaxHz"/.test(tweak) && /@"rateStdHz"/.test(tweak) &&
        /@"pointStdX"/.test(tweak) && /@"pointStdY"/.test(tweak) && /@"lastPoints"/.test(tweak) && /@"lastPoint"/.test(tweak) &&
        /@"holding"/.test(tweak) && /@"dragging"/.test(tweak) && /@"spamActive"/.test(tweak) && /@"passThrough"/.test(tweak) &&
        /@"counts"/.test(tweak) && /@"downs"/.test(tweak) && /@"ups"/.test(tweak) && /@"taps"/.test(tweak) &&
        /@"residual"/.test(tweak) && /@"residualDown"/.test(tweak) && /@"residualFingers"/.test(tweak) &&
        /@"lastError"/.test(tweak) && /@"initCleanup"/.test(tweak) && /@"simulated"/.test(tweak) &&
        /@"spamFingerId"\] = @\(TI_FINGER_ID_TAPSPAM\)/.test(tweak) &&
        /@"passThroughDetail"/.test(tweak) && /@"gateHolding"/.test(tweak) && /@"gateSimulated"/.test(tweak) &&
        /@"activeTouchId"/.test(tweak) && /@"acceptedBegins"/.test(tweak) && /@"acceptedEnds"/.test(tweak) &&
        /@"ignoredNewTouches"/.test(tweak) && /@"rejectedOtherTouches"/.test(tweak) &&
        /@"localAtomic"/.test(tweak) && /@"remoteForced"/.test(tweak) && /@"remoteVerified"/.test(tweak) &&
        /@"remoteWinHitOrig"/.test(tweak) && /@"remoteViewHitOrig"/.test(tweak) && /@"remoteError"/.test(tweak) &&
        /@"remoteClassOk"/.test(tweak) && /@"remoteWinClassName"/.test(tweak) && /@"remoteViewClassName"/.test(tweak) &&
        /@"remoteWinSuperName"/.test(tweak) && /@"remoteViewSuperName"/.test(tweak) &&
        /@"windowNonInteractive"/.test(tweak) && /@"windowHiddenForPassThrough"/.test(tweak) && /@"effective"/.test(tweak) &&
        /@"strategy"/.test(tweak) && /@"physicalHoldPreserved"/.test(tweak) && /@"windowRelocated"/.test(tweak) && /@"ignoresHitTestSet"/.test(tweak) &&
        /@"pointSpace": @"upright"/.test(tweak) && /@"pointSampleCount"/.test(tweak) && /@"measurementScope"/.test(tweak) &&
        !/@"simulateHiddenFallback"/.test(tweak) &&
        /\[tapspam\]/.test(tweak) && /rl_log\(@"\[tapspam\] tap #%lld down/.test(tweak) && /@"logTag"\] = @"\[tapspam\]"/.test(tweak));
    check('TapSpam tweak: failure diagnostics — lastSession/recentSessions/touchPhases in status, stop summary captures strategy/relocation/cancel/touch counts/error and detailed session-end/spam-stopped logs',
        /gLastSessionSummary/.test(tweak) && /gRecentSessions/.test(tweak) && /tsp_push_session_summary/.test(tweak) &&
        /gTouchBeganTotal/.test(tweak) && /gTouchEndedTotal/.test(tweak) && /gTouchCancelledTotal/.test(tweak) &&
        /@"lastSession"\]/.test(tweak) && /@"recentSessions"\]/.test(tweak) && /@"touchPhases"\]/.test(tweak) &&
        /@"strategyAtStop"/.test(tweak) && /@"windowRelocatedAtStop"/.test(tweak) &&
        /@"windowNonInteractiveAtStop"/.test(tweak) && /@"windowHiddenAtStop"/.test(tweak) &&
        /@"windowRelocatedAfter"/.test(tweak) && /@"downDelta"/.test(tweak) && /@"upDelta"/.test(tweak) &&
        /@"pendingDown"/.test(tweak) && /@"touchCancelled"/.test(tweak) && /@"durationMs"/.test(tweak) &&
        /session end: gen=%d reason=%@ strategy=%s relocatedAtStop=%d nonInteractiveAtStop=%d hiddenAtStop=%d/.test(tweak) &&
        /spam stopped: reason=%@ taps=%lld downs=%lld ups=%lld fault=%d stillHeld=%d windowRelocated=%d/.test(tweak) &&
        /while \(gRecentSessions\.count > 8\)/.test(tweak));
    check('TapSpam public C API functions marked __attribute__((used)) and test helpers/actions implemented (config, enable, reset, simulate, cancel, center via config)',
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_status\(void\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_config\(NSDictionary \*options\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_set_enabled\(BOOL enabled\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_reset_position\(void\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_simulate\(double durationMs\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*tapspam_cancel\(void\)/.test(tweak) &&
        /tsp_default_button_center/.test(tweak) && /@"center"\]/.test(tweak) && /@"resetPosition"\]/.test(tweak));

    // ---- 3. Public API header / prefs / UI / MCP / app wiring ----
    check('TapSpam API header declares status/config/set_enabled/reset_position/simulate/cancel with docs',
        /NSDictionary \*tapspam_status\(void\);/.test(apiH) && /NSDictionary \*tapspam_config\(NSDictionary \* _Nullable options\);/.test(apiH) &&
        /NSDictionary \*tapspam_set_enabled\(BOOL enabled\);/.test(apiH) && /NSDictionary \*tapspam_reset_position\(void\);/.test(apiH) &&
        /NSDictionary \*tapspam_simulate\(double durationMs\);/.test(apiH) && /NSDictionary \*tapspam_cancel\(void\);/.test(apiH) &&
        /kTapSpamTweakIdentifier/.test(apiH) && /UIWindowLevelAlert \+ 15/.test(apiH) &&
        /pass-through/.test(apiH) && /rateTolerance/.test(apiH) && /baseRateHz/.test(apiH) && /maxRateHz/.test(apiH) &&
        /buttonSizePt/.test(apiH) && /uniform disk/.test(apiH) && /residual/.test(apiH));
    check('TapSpam prefs schema (Prefs.m): enabled, x/y, buttonSizePt, shape, opacity, longPressDelayMs, baseRateHz, maxRateHz, rateTolerance, tapHoldMs, jitterMs, dragThresholdPt, maxHoldMs + Japanese NOTE',
        /@"TapSpam": @\[/.test(prefsM) &&
        /SW\(@"enabled", @"連打ボタンを表示", NO\)/.test(prefsM) &&
        /TX\(@"x", @"ボタンX/.test(prefsM) && /TX\(@"y", @"ボタンY/.test(prefsM) &&
        /SL\(@"buttonSizePt", @"ボタンのサイズ \(pt\)", 72, 44, 240, 4\)/.test(prefsM) &&
        /CH\(@"shape", @"ボタンの形", @"circle", @"circle", @"rounded", @"square"\)/.test(prefsM) &&
        /SL\(@"opacity", @"ボタンの不透明度", 0\.65, 0\.15, 1\.0, 0\.05\)/.test(prefsM) &&
        /SL\(@"longPressDelayMs", @"長押し開始までの時間 \(ms\)", 250, 50, 3000, 10\)/.test(prefsM) &&
        /CH\(@"baseRateHz", @"基本レート \(Hz\)", @"15", @"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30"\)/.test(prefsM) &&
        /CH\(@"maxRateHz", @"レート上限 \(Hz\)", @"25", @"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30", @"35", @"40"\)/.test(prefsM) &&
        /SL\(@"rateTolerance", @"レート許容差 \(%\)", 20, 0, 50, 5\)/.test(prefsM) &&
        /SL\(@"tapHoldMs", @"タップ押下時間 \(ms\)", 15, 1, 200, 1\)/.test(prefsM) &&
        /SL\(@"jitterMs", @"微小ジッター \(ms\)", 1, 0, 10, 0\.5\)/.test(prefsM) &&
        /SL\(@"dragThresholdPt", @"ドラッグ判定距離 \(pt\)", 12, 4, 50, 1\)/.test(prefsM) &&
        /SL\(@"maxHoldMs", @"連打の最大継続時間 \(ms・0=無制限\)", 0, 0, 60000, 500\)/.test(prefsM) &&
        /NOTE\(@"長押し連打ボタン（TapSpam）:/.test(prefsM) && /ランダム/.test(prefsM) && /残留ダウン/.test(prefsM));
    check('TapSpam Tweaks UI (TapSpamUI.h/m) + PrefsUI route: enabled switch, size/shape/opacity/delay/rate/tolerance/hold sliders/choices, reset position, Japanese NOTE',
        /@interface TapSpamPrefsViewController : UITableViewController/.test(uiH) &&
        /#import "TapSpamUI\.m"|@implementation TapSpamPrefsViewController/.test(uiM) &&
        /prefs_set\(kTSPrefTweak, @"enabled"/.test(uiM) && /prefs_set\(kTSPrefTweak, key, @\(value\)\)/.test(uiM) &&
        /@"buttonSizePt"/.test(uiM) && /@"baseRateHz"/.test(uiM) && /@"maxRateHz"/.test(uiM) && /@"rateTolerance"/.test(uiM) &&
        /@"shape"/.test(uiM) && /@"tapHoldMs"/.test(uiM) && /@"longPressDelayMs"/.test(uiM) && /@"opacity"/.test(uiM) &&
        /prefs_set\(kTSPrefTweak, @"x", nil\)/.test(uiM) && /prefs_set\(kTSPrefTweak, @"y", nil\)/.test(uiM) &&
        /長押し連打ボタン（TapSpam）/.test(uiM) && /ランダム/.test(uiM) && /cancel\/up/.test(uiM) &&
        /#import "TapSpamUI\.h"/.test(prefsUI) && /\[name isEqualToString:@"TapSpam"\]/.test(prefsUI) &&
        /TapSpamPrefsViewController/.test(prefsUI) && /連打ボタン（TapSpam）/.test(prefsUI));
    check('TapSpam Tweaks UI UX: おすすめ設定 presets (標準/強め/控えめ) apply tuning keys via prefs_set, Japanese shape labels, unified ranges 50..3000ms / 1..200ms, effective rate band footer, physical-hold off-screen note, safety cap 60s note',
        /@"おすすめ設定"/.test(uiM) && /TSPresetValues/.test(uiM) && /TSPresetMatches/.test(uiM) &&
        /標準（おすすめ）/.test(uiM) && /強め（連打を速く）/.test(uiM) && /控えめ（やさしく）/.test(uiM) &&
        /for \(NSString \*key in values\) prefs_set\(kTSPrefTweak, key, values\[key\]\);/.test(uiM) &&
        /丸（circle）/.test(uiM) && /角丸（rounded）/.test(uiM) && /四角（square）/.test(uiM) &&
        /50〜3000/.test(uiM) && /1〜200/.test(uiM) && /sl\.minimumValue = 50; sl\.maximumValue = 3000;/.test(uiM) &&
        /sl\.minimumValue = 1; sl\.maximumValue = 200;/.test(uiM) &&
        /現在の実効レート: %\.1f〜%\.1f Hz/.test(uiM) && /最大継続時間 0 は無制限/.test(uiM) && /安全上限として 60 秒/.test(uiM) &&
        /一時的に画面外へ退避/.test(uiM) && !/基本レート \(baseRateHz\)/.test(uiM) && !/レート上限 \(maxRateHz\)/.test(uiM) &&
        !/タップ押下時間 \(tapHoldMs\)/.test(uiM));
    check('TapSpam MCP description matches implementation: per-finger cancel -> up only (no cancel_all fallback text), physical hold parks window off-screen, 60s hard cap, longPress 50..3000 / tapHold 1..200',
        /per-finger: cancel then up on finger id 5 only, never cancel_all/.test(mcpM) &&
        !/fallback touchinject_cancel_all -> zero residual/.test(mcpM) &&
        /parked off-screen/.test(mcpM) && /hard 60 s safety cap/.test(mcpM) &&
        /longPressDelayMs \(50\.\.3000, default 250\)/.test(mcpM) && /tapHoldMs \(1\.\.200, default 15\)/.test(mcpM));
    check('TapSpam tweak is on by default at Inject (TweakRT kTweaksOnByDefault) while TouchGuard/TouchInject stay listed',
        /kTweaksOnByDefault = @" 2nd NetHUD MilkyWay TouchGuard TouchInject TapSpam ";/.test(tweakRT));
    check('TapSpam project wiring: sources under synchronized jinsb folder + tweak_sources/TapSpam (no pbxproj edits)',
        /PBXFileSystemSynchronizedRootGroup/.test(pbx) && /path = "jinsb";/.test(pbx) &&
        fs.existsSync(path.join(root, 'jinsb/TapSpam.h')) && fs.existsSync(path.join(root, 'jinsb/TapSpamCore.h')) &&
        fs.existsSync(path.join(root, 'jinsb/TapSpamCore.c')) && fs.existsSync(path.join(root, 'jinsb/TapSpamUI.h')) &&
        fs.existsSync(path.join(root, 'jinsb/TapSpamUI.m')) && fs.existsSync(path.join(root, 'tweak_sources/TapSpam/TapSpam.m')));
    check('TapSpam MCP tool tapspam registered with actions status/show/hide/enable/config/center/reset/simulate/cancel and config/status schema keys',
        /#import "TapSpam\.h"/.test(mcpM) && /MCPRegisterTool\(@"tapspam"/.test(mcpM) && /MCPToolTapSpam/.test(mcpM) &&
        /tapspam_status\(\)/.test(mcpM) && /tapspam_set_enabled\(/.test(mcpM) && /tapspam_config\(opts\)/.test(mcpM) &&
        /tapspam_reset_position\(\)/.test(mcpM) && /tapspam_simulate\(d\)/.test(mcpM) && /tapspam_cancel\(\)/.test(mcpM) &&
        /tapspam_config\(opts\)/.test(mcpM) && /@"center"\] = @YES/.test(mcpM) &&
        /@"tapspam": tapspam_status\(\)/.test(mcpM) && /d\[@"tapspam"\]/.test(mcpM) &&
        /@"buttonSizePt"/.test(mcpM) && /@"buttonSize"/.test(mcpM) && /@"baseRateHz"/.test(mcpM) &&
        /@"maxRateHz"/.test(mcpM) && /@"rateTolerance"/.test(mcpM) && /@"rateTolerancePct"/.test(mcpM) &&
        /@"rateChoicesHz"|@"rateTolerancePct"|@"maxHoldMs"/.test(mcpM) &&
        /@"shape"/.test(mcpM) && /@"opacity"/.test(mcpM) && /@"longPressDelayMs"/.test(mcpM) &&
        /@"tapHoldMs"/.test(mcpM) && /@"jitterMs"/.test(mcpM) && /@"dragThresholdPt"/.test(mcpM) &&
        /@"maxHoldMs"/.test(mcpM) && /@"durationMs"/.test(mcpM) && /@"simulate"/.test(mcpM) &&
        /@"tapspam"/.test(mcpM) && /tapspam_status\(\)/.test(mcpM));
    check('TapSpam CI workflow: add_tweak TapSpam, tar/artifact, check_symbols tapspam symbols, TAPSPAM.md paths-ignore, release note',
        /tools\/add_tweak\.sh tweak_sources\/TapSpam TapSpam/.test(workflow) &&
        /jinsb\/Tweaks\/TapSpam/.test(workflow) && /TapSpam\/\*/.test(workflow) &&
        /_overlay_hud_show .*_tapspam_status _tapspam_config _tapspam_set_enabled _tapspam_reset_position _tapspam_simulate _tapspam_cancel/.test(workflow) &&
        /_tsp_config_defaults _tsp_config_clamp _tsp_pick_tap_point _tsp_point_in_button _tsp_clamp_button_center _tsp_default_button_center _tsp_corner_radius _tsp_machine_begin _tsp_machine_move _tsp_machine_tick _tsp_machine_end _tsp_machine_reset _tsp_machine_down_failed _tsp_summarize _tsp_rate_lower_hz _tsp_rate_upper_hz _tsp_effective_max_hold_ms _tsp_gate_begin _tsp_gate_begin_simulated _tsp_gate_move _tsp_gate_end _tsp_gate_force_end _tsp_gate_should_pass_through _tsp_remote_class_matches _tsp_pass_through_strategy _tsp_pass_through_strategy_name _tsp_pass_through_preserves_physical_touch _tsp_park_window_origin/.test(workflow) &&
        /'TAPSPAM\.md'/.test(workflow) && /TapSpam \(compiled tweak TapSpam\)/.test(workflowNotes) &&
        /tools\/add_tweak\.sh tweak_sources\/TouchGuard TouchGuard/.test(workflow) &&
        /tools\/add_tweak\.sh tweak_sources\/TouchInject TouchInject/.test(workflow));
    check('TAPSPAM.md report covers button/pass-through/long-press, random coords/size/shape, rate base/max/tolerance, MCP, prefs/UI, residual safety, coexistence, Breaker device test steps and CI',
        docs.length > 4000 &&
        /TapSpam/.test(docs) && /pass-through|パススルー/.test(docs) && /長押し/.test(docs) && /ドラッグ/.test(docs) &&
        /buttonSizePt/.test(docs) && /circle/.test(docs) && /rounded/.test(docs) && /square/.test(docs) &&
        /ランダム/.test(docs) && /baseRateHz/.test(docs) && /maxRateHz/.test(docs) && /rateTolerance/.test(docs) &&
        /tapHoldMs/.test(docs) && /jitterMs/.test(docs) && /lastPoints/.test(docs) && /pointStdX|座標.*分散/.test(docs) &&
        /rateAvgHz|実測レート/.test(docs) && /tapspam/.test(docs) && /simulate/.test(docs) && /center/.test(docs) &&
        /cancel/.test(docs) && /残留/.test(docs) && /initCleanup/.test(docs) && /TouchGuard/.test(docs) && /ESP/.test(docs) &&
        /TouchInject/.test(docs) && /Breaker/.test(docs) && /\[tapspam\]/.test(docs) && /SHA256|SHA-256/.test(docs) && /CI|ビルド結果/.test(docs) &&
        /remote hitTest|SpringBoard.*hitTest|class_replaceMethod|sched_yield/.test(docs) && /TspTouchGate|タッチゲート/.test(docs) &&
        /pointSpace|upright/.test(docs) && /原因|root cause/.test(docs) &&
        /windowHiddenForPassThrough|windowNonInteractive/.test(docs) && /remoteClassOk|remoteWinClassName|class_getName/.test(docs) &&
        /measurementScope|current_session/.test(docs) && /userInteractionEnabled=NO|userInteractionEnabled = NO/.test(docs));
    check('TAPSPAM.md documents physical hold relocation strategy (no userInteractionEnabled/hidden cancellation, off-screen park, release/cancel restore, status strategy/physicalHoldPreserved/windowRelocated/ignoresHitTestSet)',
        /physical_relocate|physicalRelocate|退避|オフスクリーン|off-screen/.test(docs) && /physicalHoldPreserved/.test(docs) &&
        /windowRelocated/.test(docs) && /ignoresHitTestSet/.test(docs) && /touch_cancelled|キャンセル/.test(docs) &&
        /lastStopReason/.test(docs) && /released/.test(docs) && /userInteractionEnabled=NO|userInteractionEnabled = NO/.test(docs) &&
        /lastSession/.test(docs) && /recentSessions/.test(docs) && /touchPhases/.test(docs) &&
        /strategyAtStop/.test(docs) && /windowRelocatedAtStop/.test(docs) &&
        /session end: gen=.*strategy=/.test(docs) && /spam stopped: reason=.*stillHeld=/.test(docs));
    check('Existing host test suite invokes the TapSpam tests (tools/test_knivesesp.js requires test_tapspam.js)',
        /require\('\.\/test_tapspam\.js'\)\.runTapSpamTests\(check, root\)/.test(read(root, 'tools/test_knivesesp.js')));
    check('TapSpam does not modify ESP/TouchGuard/TouchInject sources (separate window class at Alert+15)',
        /window\.windowLevel = UIWindowLevelAlert \+ 5;/.test(canvasM) && !/TapSpam/.test(canvasM) &&
        !/TapSpam/.test(touchguardM) && !/TapSpam/.test(touchinjectM) &&
        /kTITestWindowLevelOffset = 20\.0/.test(touchinjectM) && /kTSWindowLevelOffset = 15\.0/.test(tweak));

    // ---- 4. Generated assembly ----
    const asmPath = path.join(root, 'jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s');
    if (fs.existsSync(asmPath)) {
        const asm = fs.readFileSync(asmPath, 'utf8');
        check('TapSpam generated assembly: twin classes registered, public symbols .no_dead_strip, core symbols/strings present, no BKS',
            /__DATA,__rl_classes/.test(asm) && /TapSpamButtonWindow/.test(asm) && /TapSpamButtonView/.test(asm) &&
            /__DATA,__rl_ctors/.test(asm) && /\[tapspam\]/.test(asm) &&
            /_tapspam_status/.test(asm) && /_tapspam_config/.test(asm) && /_tapspam_set_enabled/.test(asm) &&
            /_tapspam_reset_position/.test(asm) && /_tapspam_simulate/.test(asm) && /_tapspam_cancel/.test(asm) &&
            /_tsp_pick_tap_point/.test(asm) && /_tsp_rate_lower_hz/.test(asm) && /_tsp_machine_tick/.test(asm) &&
            /_tsp_point_in_button/.test(asm) && /_touchinject_phase/.test(asm) && !/_touchinject_cancel_all/.test(asm) &&
            /sched_yield/.test(asm) && /hitTest:withEvent:/.test(asm) && /class_replaceMethod/.test(asm) && /_rl_plain_proxy/.test(asm) &&
            /_tsp_gate_begin/.test(asm) && /_tsp_gate_begin_simulated/.test(asm) && /_tsp_gate_move/.test(asm) &&
            /_tsp_gate_end/.test(asm) && /_tsp_gate_force_end/.test(asm) && /_tsp_gate_should_pass_through/.test(asm) &&
            /_tsp_remote_class_matches/.test(asm) && /class_getName/.test(asm) && /class_getSuperclass/.test(asm) &&
            /remote class check/.test(asm) &&
            /_tsp_pass_through_strategy/.test(asm) && /_tsp_pass_through_strategy_name/.test(asm) &&
            /_tsp_pass_through_preserves_physical_touch/.test(asm) && /_tsp_park_window_origin/.test(asm) &&
            /_OBJC_CLASS_\$_RLProxy/.test(asm) && !/BackBoardServices/.test(asm) &&
            /\.no_dead_strip\s+_tapspam_status/.test(asm) && /\.no_dead_strip\s+_tapspam_simulate/.test(asm));
    } else if (process.env.CI) {
        check('TapSpam generated assembly exists after CI tweak generation', false);
    } else {
        console.log('SKIP TapSpam generated assembly checks (jinsb/Tweaks/TapSpam/TapSpam_TapSpam.s not generated locally yet)');
    }
}

module.exports = { runTapSpamTests };

if (require.main === module) {
    let failed = 0;
    const check = (name, cond, extra) => {
        if (cond) console.log('PASS ' + name + (extra ? ' (' + extra + ')' : ''));
        else { console.log('FAIL ' + name + (extra ? ' (' + extra + ')' : '')); failed++; }
    };
    runTapSpamTests(check, path.resolve(__dirname, '..'));
    if (failed) { console.log(failed + ' TapSpam test(s) FAILED'); process.exit(1); }
    console.log('ALL TAPSPAM HOST TESTS PASSED');
}
