#!/usr/bin/env node
// Host-side tests for the TouchGuard ("タッチバグ遮断") ghost-touch blocker tweak (no device needed).
// Run directly: node tools/test_touchguard.js
// Also imported by tools/test_knivesesp.js so the CI host-test step covers it.
//
// It compiles and runs the portable C core (jinsb/TouchGuardCore.c) with the host C compiler (clang/cc/gcc, or
// MSVC cl.exe through vcvars64.bat on Windows) against tools/test_touchguard_core.c (coordinate conversion /
// orientation independence / hit test inside-outside / clustering), and statically checks the tweak, UI, prefs,
// MCP, workflow and ESP non-interference wiring.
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
    const csrc = path.join(root, 'tools', 'test_touchguard_core.c');
    const ccore = path.join(root, 'jinsb', 'TouchGuardCore.c');
    if (!fs.existsSync(csrc) || !fs.existsSync(ccore)) {
        check('TouchGuard core C sources exist', false);
        return;
    }
    const compiler = findCompiler(root);
    if (!compiler) {
        check('TouchGuard core C tests: host C compiler available', false, 'no cc/clang/gcc/cl found');
        return;
    }
    const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'tg-core-'));
    const exe = path.join(tmpDir, process.platform === 'win32' ? 'tg_core_test.exe' : 'tg_core_test');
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
            check('TouchGuard core C tests compile', false, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
            return;
        }
        check('TouchGuard core C tests compile', true, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
        const run = cp.spawnSync(exe, [], { encoding: 'utf8', timeout: 60000, cwd: tmpDir });
        const out = (run.stdout || '').replace(/\r\n/g, '\n');
        const lines = out.split('\n');
        let parsed = 0;
        for (const line of lines) {
            const m = line.match(/^(PASS|FAIL) (.+)$/);
            if (!m) continue;
            parsed++;
            check('TouchGuard core: ' + m[2], m[1] === 'PASS');
        }
        if (parsed === 0) {
            console.log(out + (run.stderr || ''));
            check('TouchGuard core C tests produced PASS/FAIL lines', false);
        }
        check('TouchGuard core C test binary exits 0', run.status === 0, 'status=' + run.status);
    } finally {
        try { fs.rmSync(tmpDir, { recursive: true, force: true }); } catch (e) {}
    }
}

function runTouchGuardTests(check, root) {
    root = root || path.resolve(__dirname, '..');
    const tweak = read(root, 'tweak_sources/TouchGuard/TouchGuard.m');
    const coreH = read(root, 'jinsb/TouchGuardCore.h');
    const coreC = read(root, 'jinsb/TouchGuardCore.c');
    const apiH = read(root, 'jinsb/TouchGuard.h');
    const uiH = read(root, 'jinsb/TouchGuardUI.h');
    const uiM = read(root, 'jinsb/TouchGuardUI.m');
    const prefsM = read(root, 'jinsb/Prefs.m');
    const prefsUI = read(root, 'jinsb/PrefsUI.m');
    const tweakRT = read(root, 'jinsb/TweakRT.m');
    const mcpM = read(root, 'jinsb/MCP.m');
    const workflow = read(root, '.github/workflows/mcp-overlay.yml');
    const canvasM = read(root, 'tweak_sources/ScriptCanvas/ScriptCanvas.m');
    const knivesJS = read(root, 'source/tweaks/KnivesESP/tweak.js');
    const pbx = read(root, 'jinsb.xcodeproj/project.pbxproj');

    // ---- 1. C core is real, portable and host tested ----
    check('TouchGuard core: C header/impl exist with coordinate, hit-test and clustering API',
        /tg_logical_to_natural/.test(coreH) && /tg_natural_to_logical/.test(coreH) && /tg_window_mode/.test(coreH) &&
        /tg_window_to_natural/.test(coreH) && /tg_hit_any/.test(coreH) && /tg_circle_contains/.test(coreH) &&
        /TGBlockerRect/.test(coreH) && /halfSize/.test(coreH) && /tg_blocker_rect/.test(coreH) && /tg_block_local_hit/.test(coreH) &&
        /tg_cluster_points/.test(coreH) && /tg_candidate_radius/.test(coreH) &&
        /#include "TouchGuardCore\.h"/.test(coreC) && /int tg_cluster_points\(/.test(coreC) && /int tg_hit_any\(/.test(coreC) &&
        /int tg_blocker_rect\(/.test(coreC) && /int tg_block_local_hit\(/.test(coreC));
    check('TouchGuard core: rotation table matches ScriptCanvas convention (90 = (W-ly, lx), 270 = (ly, H-lx))',
        /case 90:\s+x = naturalW - ly; y = lx; break;/.test(coreC) && /case 270:\s+x = ly; y = naturalH - lx; break;/.test(coreC) &&
        /case 180:\s+x = naturalW - lx; y = naturalH - ly; break;/.test(coreC));
    check('TouchGuard core: native window identity + rotated window conversion + orientation-independent hit test',
        /if \(mode == TGWindowModeRotated\) \{\s*tg_logical_to_natural\(rotation, naturalW, naturalH, wx, wy, nx, ny\);/.test(coreC) &&
        /TGWindowMode tg_window_mode\(double winW, double winH, double naturalW, double naturalH\)/.test(coreC));
    check('TouchGuard core: clustering is greedy leader + merge pass + nearest-centroid reassignment + spread + count sort',
        /greedy leader clustering/.test(coreC) && /merge clusters whose centroids are close/.test(coreC) &&
        /two nearest-centroid assignment passes/.test(coreC) && /work\[j\]\.maxd2/.test(coreC) &&
        /qsort\(tmp, \(size_t\)n, sizeof\(TGCluster\), tg_cluster_cmp\)/.test(coreC) &&
        /a->count > b->count \? -1 : 1/.test(coreC));
    check('TouchGuard core: blocking shapes are squares [x-r,x+r] x [y-r,y+r]; boundary/corners count as inside, invalid entries ignored',
        /circle->r <= 0\.0\) return 0;/.test(coreC) && /tg_point_valid\(nx, ny\)/.test(coreC) &&
        /fabs\(dx\) <= \(h \+ 1e-9\) && fabs\(dy\) <= \(h \+ 1e-9\)/.test(coreC) &&
        /out->halfSize = r;/.test(coreC) && /out->frameW = 2\.0 \* r;/.test(coreC) &&
        /lx >= -1e-9 && ly >= -1e-9 && lx <= width \+ 1e-9 && ly <= height \+ 1e-9/.test(coreC) &&
        !/tg_block_local_hit\(double lx, double ly, double width, double height, double margin\)/.test(coreH));

    // Actually compile + run the C core tests on the host (clang/cc on CI, MSVC on Windows).
    runCCoreTests(root, check);

    // ---- 2. Tweak source: window classes, hit test, recording, persistence, failsafe ----
    check('TouchGuard tweak: dedicated window/root/filled-blocker classes (no AXUIPassiveWindow, no ESP classes)',
        /@interface TouchGuardWindow : UIWindow/.test(tweak) && /@interface TouchGuardRootView : UIView/.test(tweak) &&
        /@implementation TouchGuardWindow/.test(tweak) && /@implementation TouchGuardRootView/.test(tweak) &&
        /@interface TouchGuardBlockWindow : UIWindow/.test(tweak) && /@interface TouchGuardFillView : UIView/.test(tweak) &&
        /@implementation TouchGuardBlockWindow/.test(tweak) && /@implementation TouchGuardFillView/.test(tweak) &&
        !/AXUIPassiveWindow/.test(tweak) && !/@interface ScriptCanvasWindow/.test(tweak) && !/EspDemoWindow/.test(tweak));
    check('TouchGuard tweak: window level Alert + 12 (above ESP ScriptCanvas Alert + 5) and unique identifier/log prefix',
        /kTGWindowLevelOffset = 12\.0/.test(tweak) && /UIWindowLevelAlert \+ kTGWindowLevelOffset/.test(tweak) &&
        /window\.windowLevel = UIWindowLevelAlert \+ kTGWindowLevelOffset;/.test(tweak) &&
        /w\.windowLevel = UIWindowLevelAlert \+ kTGWindowLevelOffset;/.test(tweak) &&
        /\[touchguard\]/.test(tweak) && /kTouchGuardTweakIdentifier = @"TouchGuard"/.test(tweak) &&
        /prefs_get\(kTGTweak, key\)/.test(tweak) && /prefs_set\(kTGTweak, @"circles"/.test(tweak) && /kTGTweak = @"TouchGuard"/.test(tweak));
    check('TouchGuard tweak: ESP overlay keeps its independent level/class (ScriptCanvas still Alert + 5 and passive)',
        /window\.windowLevel = UIWindowLevelAlert \+ 5;/.test(canvasM) && /AXUIPassiveWindow/.test(canvasM) &&
        /gWinForcedHitTestNil/.test(canvasM) && /sc_disable_interaction_recursive/.test(canvasM) &&
        /_ignoresHitTest/.test(canvasM) && !/touchguard/i.test(canvasM) && !/TouchGuard/.test(canvasM));
    check('TouchGuard tweak: full-screen window hit test is recording-only (blocking uses filled blocker windows; mode 1 returns nil)',
        /- \(UIView \*\)hitTest:\(CGPoint\)point withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_hit_test_point\(point\.x, point\.y\)[\s\S]*?if \(!hit\) return nil;[\s\S]*?return root;/.test(tweak) &&
        /static int tg_hit_test_point\(double wx, double wy\)/.test(tweak) &&
        /pthread_mutex_trylock\(&gLock\) != 0\) return 0;/.test(tweak) &&
        /int mode = gState\.mode;[\s\S]*?if \(mode != 2\) \{[\s\S]*?return 0;[\s\S]*?\}[\s\S]*?gState\.hitTests \+= 1\.0;[\s\S]*?hit = 1;/.test(tweak) &&
        !/static int tg_hit_test_point[\s\S]*?tg_hit_any\([\s\S]*?\n\}/.test(tweak));
    check('TouchGuard tweak: filled blocking layers — one TouchGuardBlockWindow per circle at Alert+12 with a full-bounds TouchGuardFillView and circular CAShapeLayer fill',
        /static void tg_update_blockers_now\(void\)/.test(tweak) &&
        /tg_blocker_rect\(&circles\[i\], wmode, rot, natW, natH, &br\)/.test(tweak) &&
        !/kTGBlockMargin/.test(tweak) &&
        /w\.frame = CGRectMake\(br\.frameX, br\.frameY, br\.frameW, br\.frameH\);/.test(tweak) &&
        /fill\.frame = CGRectMake\(0, 0, br\.frameW, br\.frameH\);/.test(tweak) &&
        /\[w addSubview:fill\];/.test(tweak) && /fill\.userInteractionEnabled = YES;/.test(tweak) && /fill\.alpha = 1\.0;/.test(tweak) &&
        /fill\.backgroundColor = debug \? \(gFillViewTintDebug \?: gFillViewTint\) : gFillViewTint;/.test(tweak) &&
        /gFillColor = \[UIColor colorWithRed:1\.0 green:0\.18 blue:0\.18 alpha:0\.02\];/.test(tweak) &&
        /gFillColorDebug = \[UIColor colorWithRed:1\.0 green:0\.18 blue:0\.18 alpha:0\.24\];/.test(tweak) &&
        /gFillViewTint = \[UIColor colorWithRed:1\.0 green:0\.18 blue:0\.18 alpha:0\.01\];/.test(tweak) &&
        /UIColor \*fillCol = debug \? \(gFillColorDebug \?: gFillColor\) : \(gFillColor \?:/.test(tweak) &&
        /layer\.fillColor = fillCol\.CGColor;/.test(tweak) &&
        /layer\.masksToBounds = YES;/.test(tweak) &&
        /bezierPathWithRect:CGRectMake\(br\.centerX - br\.halfSize, br\.centerY - br\.halfSize, 2\.0 \* br\.halfSize, 2\.0 \* br\.halfSize\)/.test(tweak) &&
        !/bezierPathWithOvalInRect/.test(tweak) &&
        /w\.hidden = NO;|if \(w\.hidden\) w\.hidden = NO;/.test(tweak) &&
        /BOOL active = \(mode == 1 && n > 0 && !failsafe && gWindowShown\);/.test(tweak));
    check('TouchGuard tweak: absorption area and display use the same square (standard UIKit hit testing on the filled view; twin hit test checks the identical square bounds)',
        /- \(UIView \*\)hitTest:\(CGPoint\)point withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_block_local_hit\(point\.x, point\.y, b\.size\.width, b\.size\.height\)[\s\S]*?\[super hitTest:point withEvent:event\][\s\S]*?\(v == \(UIView \*\)self\) \? nil : v;/.test(tweak) &&
        /@implementation TouchGuardFillView[\s\S]*?- \(UIView \*\)hitTest:\(CGPoint\)point withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_blocker_count_hit\(\);[\s\S]*?return self;/.test(tweak) &&
        /@implementation TouchGuardFillView[\s\S]*?- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_blocker_count_touch\(\);/.test(tweak) &&
        /@implementation TouchGuardBlockWindow[\s\S]*?- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_blocker_count_touch\(\);/.test(tweak));
    check('TouchGuard tweak: full-screen window is passive while blocking (only recording makes it interactive) and blockers hide when off/failsafe/recording',
        /interactive = \(mode == 2\);[\s\S]*?gWin\.userInteractionEnabled = interactive;[\s\S]*?gRoot\.userInteractionEnabled = interactive;/.test(tweak) &&
        /BOOL active = \(mode == 1 && n > 0 && !failsafe && gWindowShown\);/.test(tweak) &&
        /if \(!active\) \{[\s\S]*?TouchGuardBlockWindow \*w = gBlockWindows\[i\];[\s\S]*?w\.userInteractionEnabled = NO;[\s\S]*?w\.hidden = YES;/.test(tweak));
    check('TouchGuard tweak: when off/no circles/failsafe the window is hidden and the hit test answers pass',
        /int mode = 0;[\s\S]*?if \(!gState\.failsafe\) \{[\s\S]*?if \(gState\.recording\) mode = 2;[\s\S]*?else if \(enabled && gState\.circleCount > 0\) mode = 1;/.test(tweak) &&
        /if \(mode == 0 \|\| g_rl_ready == 0 \|\| g_inj_ready == 0\) \{\s*tg_window_show\(NO\);/.test(tweak) &&
        /gWin\.hidden = YES;/.test(tweak) && /gWin\.userInteractionEnabled = NO;/.test(tweak));
    check('TouchGuard tweak: recording captures touches via touchesBegan (locationInView + precise fallback), hit test and sendEvent -> natural points',
        /- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event \{[\s\S]*?tg_handle_touches_began\(touches\);/.test(tweak) &&
        /static void tg_handle_touches_began\(NSSet \*touches\)/.test(tweak) && /tg_touch_window_point\(t, &ok\)/.test(tweak) &&
        /p = \[touch locationInView:nil\];/.test(tweak) && /p = \[touch preciseLocationInView:nil\];/.test(tweak) &&
        /tg_record_window_point\(p\.x, p\.y, TG_SRC_TOUCHES\);/.test(tweak) &&
        /tg_record_locked\(wx, wy, TG_SRC_HITTEST\)/.test(tweak) &&
        /tg_record_window_point\(p\.x, p\.y, TG_SRC_SENDEVENT\);/.test(tweak) &&
        /tg_is_duplicate_point\(gState\.lastRecordX, gState\.lastRecordY, gState\.lastRecordAt, now, nx, ny, 0\.05, 3\.0\)/.test(tweak) &&
        /tg_window_to_natural\(\(TGWindowMode\)gState\.windowMode, gState\.rotation, gState\.naturalW, gState\.naturalH, wx, wy, &nx, &ny\);/.test(tweak) &&
        /gPointCount >= TG_MAX_RECORD_POINTS/.test(tweak) && /gState\.recordDropped \+= 1\.0;/.test(tweak));
    check('TouchGuard tweak: SpringBoard UIApplication sendEvent: hook captures touch-began touches and swallows touch events while recording',
        /MSHookMessageEx\(appClsLocal, @selector\(sendEvent:\), \(IMP\)tg_send_event_hook, &origStub\)/.test(tweak) &&
        /static void tg_send_event_hook\(id self, SEL _cmd, UIEvent \*event\)/.test(tweak) &&
        /if \(type == 0\) \{[\s\S]*?tg_capture_event_touches\(event\);[\s\S]*?return;/.test(tweak) &&
        /\[event allTouches\]/.test(tweak) && /if \(phase != 0\) continue;/.test(tweak) &&
        /gSendEventOrigFn\(self, _cmd, event\)/.test(tweak) && /atomic_load\(&gSendEventActive\)/.test(tweak));
    check('TouchGuard tweak: sendEvent hook is installed lazily, toggled with class_replaceMethod (original IMP restored when idle) and reset with a new SpringBoard',
        /static void tg_send_event_set_active\(BOOL active\)/.test(tweak) &&
        /rl_c\("class_replaceMethod", 4, gSendEventAppClass, gSendEventSelRemote, target, rl_cstr\("v24@0:8@16"\)\)/.test(tweak) &&
        /rl_c\("class_replaceMethod", 4, gSendEventAppClass, gSendEventSelRemote, gSendEventOrigIMP, rl_cstr\("v24@0:8@16"\)\)/.test(tweak) &&
        /gSendEventHookIMP == gSendEventOrigIMP/.test(tweak) && /method IMP unchanged/.test(tweak) &&
        /gSendEventConfirmed = \(cur == target\) \? YES : NO;/.test(tweak) &&
        /tg_send_event_set_active\(YES\);/.test(tweak) && /tg_send_event_set_active\(NO\);/.test(tweak) &&
        /static void tg_send_event_reset\(void\)/.test(tweak) &&
        /static void tg_forget_window\(void\) \{[\s\S]*?tg_send_event_reset\(\);/.test(tweak) &&
        /if \(mode != 2 && atomic_load\(&gSendEventActive\)\) tg_send_event_set_active\(NO\);/.test(tweak));
    check('TouchGuard tweak: recording diagnostics expose per-source counters, window state and hook state in status',
        /out\[@"hitRecorded"\]/.test(tweak) && /out\[@"touchCallbacks"\]/.test(tweak) && /out\[@"touchRecorded"\]/.test(tweak) &&
        /out\[@"sendEventEvents"\]/.test(tweak) && /out\[@"sendEventRecorded"\]/.test(tweak) && /out\[@"recordedDuplicates"\]/.test(tweak) &&
        /out\[@"sendEventHookInstalled"\]/.test(tweak) && /out\[@"sendEventHookActive"\]/.test(tweak) &&
        /out\[@"windowHidden"\]/.test(tweak) && /out\[@"windowUserInteractionEnabled"\]/.test(tweak) && /out\[@"rootUserInteractionEnabled"\]/.test(tweak) &&
        /first touch recorded: source=hitTest/.test(tweak) && /first touch recorded: source=%s/.test(tweak) &&
        /recording stop: points=%d dropped=%d duplicates=%d/.test(tweak) && /script capture stop: points=%d dropped=%d duplicates=%d/.test(tweak));
    check('TouchGuard tweak: recording auto-stops after recordSeconds (dispatch_after + timer deadline) and can stop manually',
        /BOOL touchguard_start_recording\(NSString \*\*error\)/.test(tweak) &&
        /gState\.recordDeadline = gState\.recordStart \+ secs;/.test(tweak) &&
        /dispatch_after\(dispatch_time\(DISPATCH_TIME_NOW, \(int64_t\)\(secs \* NSEC_PER_SEC\)\), rl_tweak_queue\(\), \^\{/.test(tweak) &&
        /touchguard_stop_recording\(YES\);/.test(tweak) && /if \(now >= deadline \+ 0\.25\)/.test(tweak));
    check('TouchGuard tweak: stop clusters recorded points, stores count-sorted detection and auto-adds candidates (dedupe)',
        /cn = tg_cluster_points\(pts, npts, radius, \(int\)minCount, TG_MAX_CLUSTERS, clusters, TG_MAX_CLUSTERS\);/.test(tweak) &&
        /clusters\[i\]\.r = tg_candidate_radius\(clusters\[i\]\.spread, baseRadius, 6\.0, 160\.0\);/.test(tweak) &&
        /tg_merge_candidates_locked\(clusters, cn, baseRadius, clusterRadius, gState\.clusterAdded, gState\.clusterExists\)/.test(tweak) &&
        /prefs_set\(kTGTweak, @"lastDetect"/.test(tweak) && /prefs_set\(kTGTweak, @"circles"/.test(tweak) &&
        /tg_dist2\(cand\.x, cand\.y, gState\.circles\[j\]\.x, gState\.circles\[j\]\.y\) <= dedupe \* dedupe/.test(tweak));
    check('TouchGuard tweak: circle management API (add/update/remove/clear/apply detection) exported and validated',
        /BOOL touchguard_add_circle\(double x, double y, double r, NSString \*\*error\)/.test(tweak) &&
        /BOOL touchguard_update_circle\(NSInteger index, double x, double y, double r, NSString \*\*error\)/.test(tweak) &&
        /BOOL touchguard_remove_circle\(NSInteger index\)/.test(tweak) &&
        /NSInteger touchguard_clear_circles\(void\)/.test(tweak) &&
        /NSInteger touchguard_apply_detection_to_circles\(void\)/.test(tweak) &&
        /tg_validate_circle\(&updated, w, h\);/.test(tweak) && /gState\.circleCount >= TG_MAX_CIRCLES/.test(tweak));
    check('TouchGuard tweak: debug rings are optional (default OFF via prefs) and drawn as CAShapeLayers',
        /BOOL debugRings = tg_pref_bool\(@"debugRings", NO\);/.test(tweak) &&
        /if \(!gWindowShown \|\| !debug \|\| n == 0 \|\| gRingBroken \|\| mode == 0\)/.test(tweak) &&
        /CAShapeLayer \*layer = nil;[\s\S]*?layer = \[CAShapeLayer layer\];/.test(tweak) &&
        /CGRect box = CGRectMake\(wx - r, wy - r, 2\.0 \* r, 2\.0 \* r\);/.test(tweak) &&
        /bezierPathWithRect:CGRectInset\(box, kTGBlockStrokeInset, kTGBlockStrokeInset\)/.test(tweak) &&
        /layer\.strokeColor = gRingColor\.CGColor;/.test(tweak) && /gRingBroken = YES;/.test(tweak));
    check('TouchGuard tweak: failsafe sets mode 0 / hides window / pass-through on hit or touch exception',
        /static void tg_note_hit_failure\(void\)/.test(tweak) && /static void tg_enter_failsafe\(NSString \*reason\)/.test(tweak) &&
        /gState\.failsafe = YES;[\s\S]*?gState\.mode = 0;/.test(tweak) &&
        /tg_enter_failsafe\(@?"hit-test\/touch handler failure/.test(tweak) || /hit-test\/touch handler failure \(failures=%d\)/.test(tweak) &&
        /tg_window_show\(NO\);/.test(tweak) && /catch \(id e\) \{[\s\S]*?tg_note_hit_failure\(\);/.test(tweak));
    check('TouchGuard UI: status shows natural Japanese summary + expandable developer diagnostics and the script prefs page reloads external (script-driven) changes safely',
        /捕捉内訳: hitTest/.test(read(root, 'jinsb/TouchGuardUI.m')) && /遮断方式: 四角の塗りつぶし/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /TouchGuardBlockWindow/.test(read(root, 'jinsb/TouchGuardUI.m')) && /開発者向け詳細を表示/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /if \(self\.showDiagnostics\)/.test(read(root, 'jinsb/TouchGuardUI.m')) && /捕捉用ウィンドウ: %@（passive=%@）/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        !/円内|円外|遮断円|候補円/.test(read(root, 'jinsb/TouchGuardUI.m')) && !/円内|円外|遮断円|候補円/.test(read(root, 'jinsb/Prefs.m')) &&
        /四角|遮断枠/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /NSUserDefaultsDidChangeNotification/.test(prefsUI) && /tg_control_active/.test(prefsUI) &&
        /externalReloadTimer/.test(prefsUI) && /reloadData/.test(prefsUI));
    check('TouchGuard UI UX: recording explanation (auto stop + MCP touchguard stop / JS, screen taps recorded), debug-ring condition note, natural detection rows, stop-method text replaces misleading stop button hint',
        /設定時間で自動停止/.test(read(root, 'jinsb/TouchGuardUI.m')) && /途中停止は MCP の touchguard stop または JS から/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /画面の操作はできません/.test(read(root, 'jinsb/TouchGuardUI.m')) && /画面タップをすべて記録に使う/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /デバッグ枠（半透明の赤い塗り＋緑の枠）は「遮断を有効」ON・遮断枠 1 個以上のときに表示/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /検出候補 %ld: %ld 回タップ・中心/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /遮断枠 %ld: 中心/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        !/■ 停止で途中終了も可/.test(read(root, 'jinsb/TouchGuardUI.m')) &&
        /残り秒数のバッジが表示されます/.test(read(root, 'jinsb/TouchGuardUI.m')));
    check('TouchGuard native recording HUD: non-interactive countdown badge inside the capture-all window (● レコーディング中 残り N 秒（画面タップは記録されます）), hidden when not recording/failsafe/hidden, updated every 0.5s tick, retired with window proxies',
        /static UILabel \*gRecordBadge;/.test(tweak) && /tg_sync_record_badge\(void\)/.test(tweak) &&
        /● レコーディング中 残り %d 秒（画面タップは記録されます）/.test(tweak) &&
        /badge\.userInteractionEnabled = NO;/.test(tweak) && /badge\.layer\.zPosition = 1000\.0;/.test(tweak) &&
        /if \(!rec \|\| failsafe \|\| !shown\)/.test(tweak) && /gRecordBadge\.hidden = YES;/.test(tweak) &&
        /\[root addSubview:badge\];/.test(tweak) && /if \(gRecordBadge\) \[gRetiredProxies addObject:gRecordBadge\];/.test(tweak) &&
        /tg_sync_record_badge\(\);\s*\n\s*if \(failsafe \|\| \(!active && !recording\)\) return;/.test(tweak));
    check('TouchGuard tweak: never steals key window; dead-man hides tweak windows; no makeKeyWindow/keyWindow calls',
        !/makeKeyWindow|makeKeyAndVisible|becomeFirstResponder/.test(tweak) &&
        /@interface TouchGuardWindow : UIWindow/.test(tweak) && /\[window addSubview:root\];/.test(tweak) &&
        /\[w addSubview:fill\];/.test(tweak) && /if \(gBlockWindows\.count\) \[gRetiredProxies addObjectsFromArray:gBlockWindows\];/.test(tweak));
    check('TouchGuard tweak: respring/new Inject recovery drops stale window proxies and re-applies persisted state',
        /static void tg_drop_stale_window_if_needed\(void\)/.test(tweak) && /gWindowSBpid != g_inj_sbpid/.test(tweak) &&
        /gAppliedSBpid != g_inj_sbpid/.test(tweak) && /tg_apply_state\(YES\);/.test(tweak) && /g_inj_sbpid/.test(tweak));
    check('TouchGuard tweak: works standalone (no dependency on ScriptCanvas/ESP symbols or prefs)',
        !/script_canvas_/.test(tweak) && !/overlay_hud_/.test(tweak) && !/esp_demo_/.test(tweak) &&
        !/"com\.34306\.knivesesp"/.test(tweak) && /#import "TouchGuardCore\.h"/.test(tweak) && /#import "Prefs\.h"/.test(tweak));

    // ---- 3. Public API / UI / prefs wiring ----
    check('TouchGuard API header declares status/recording/circle/detection entry points',
        /NSDictionary \*touchguard_status\(void\);/.test(apiH) && /BOOL touchguard_start_recording\(/.test(apiH) &&
        /NSDictionary \*touchguard_stop_recording\(BOOL analyze\);/.test(apiH) && /BOOL touchguard_add_circle\(/.test(apiH) &&
        /BOOL touchguard_update_circle\(/.test(apiH) && /BOOL touchguard_remove_circle\(/.test(apiH) &&
        /NSInteger touchguard_clear_circles\(void\);/.test(apiH) && /NSInteger touchguard_apply_detection_to_circles\(void\);/.test(apiH));
    check('TouchGuard prefs schema registered independently (enabled/debugRings/autoAdd/recordSeconds/clusterRadius/minCount/circleRadius/circles/lastDetect)',
        /@"TouchGuard": @\[/.test(prefsM) && /SW\(@"enabled", @"遮断を有効", NO\)/.test(prefsM) &&
        /SW\(@"debugRings", @"デバッグ枠を表示", NO\)/.test(prefsM) && /SW\(@"autoAdd", @"検出候補を自動追加", YES\)/.test(prefsM) &&
        /SL\(@"recordSeconds", @"レコーディング時間 \(秒\)", 45, 10, 120, 5\)/.test(prefsM) &&
        /SL\(@"clusterRadius", @"クラスタリング半径 \(pt\)", 24, 6, 80, 1\)/.test(prefsM) &&
        /SL\(@"minCount", @"最小検出件数", 3, 1, 30, 1\)/.test(prefsM) &&
        /SL\(@"circleRadius", @"候補枠の半径（半分の辺長） \(pt\)", 24, 6, 120, 1\)/.test(prefsM) &&
        /TX\(@"circles", @"遮断枠 \(JSON\)", @"\[\]"\)/.test(prefsM) && /TX\(@"lastDetect", @"検出結果 \(JSON\)", @""\)/.test(prefsM) &&
        /hasPrefix:@"pref\."/.test(prefsM));
    check('TouchGuard Tweaks UI: independent page タッチバグ遮断 routed from Tweaks list',
        /@interface TouchGuardPrefsViewController : UITableViewController/.test(uiH) &&
        /#import "TouchGuardUI\.h"/.test(prefsUI) && /@"タッチバグ遮断"/.test(prefsUI) &&
        /\[name isEqualToString:@"TouchGuard"\]/.test(prefsUI) && /TouchGuardPrefsViewController alloc\] init\]/.test(prefsUI) &&
        /self\.title = @"タッチバグ遮断";/.test(uiM));
    check('TouchGuard Tweaks UI: on/off, recording start/stop, detection results, circles add/edit/delete/clear, debug rings, parameter sliders',
        /@"遮断を有効（遮断枠の内側のタッチを吸収）"/.test(uiM) && /レコーディング開始/.test(uiM) && /レコーディング停止/.test(uiM) &&
        /touchguard_start_recording\(&err\)/.test(uiM) && /touchguard_stop_recording\(YES\)/.test(uiM) &&
        /@"検出結果（件数順）"/.test(uiM) && /@"検出候補を遮断枠に追加"/.test(uiM) && /touchguard_apply_detection_to_circles\(\)/.test(uiM) &&
        /@"＋ 手動追加（画面中央に枠を追加）"/.test(uiM) && /@"全消去"/.test(uiM) && /touchguard_add_circle\(/.test(uiM) &&
        /touchguard_clear_circles\(\)/.test(uiM) && /touchguard_remove_circle\(/.test(uiM) && /touchguard_update_circle\(/.test(uiM) &&
        /@"デバッグ枠を表示（遮断枠を赤い塗り＋緑の枠で表示・既定 OFF）"/.test(uiM) &&
        /@"レコーディング時間 \(秒\)"/.test(uiM) && /@"クラスタリング半径 \(pt\)"/.test(uiM) &&
        /@"最小検出件数 \(件\)"/.test(uiM) && /@"候補枠の半径（半分の辺長） \(pt\)"/.test(uiM) &&
        /@interface TouchGuardCircleViewController : UITableViewController/.test(uiM) && /@"この遮断枠を削除"/.test(uiM) &&
        /UIContextualAction/.test(uiM));
    check('TouchGuard Tweaks UI: coordinates shown as natural portrait points and orientation independent',
        /"X（自然座標 pt）"/.test(uiM) && /"Y（自然座標 pt）"/.test(uiM) && /自然向き/.test(uiM) && /画面を回転しても同じ液晶/.test(uiM));
    check('TouchGuard compiled tweak is on by default at Inject (outer switch remains available) while feature pref defaults OFF',
        /kTweaksOnByDefault = @" 2nd NetHUD MilkyWay TouchGuard TouchInject TapSpam ";/.test(tweakRT) && /SW\(@"enabled", @"遮断を有効", NO\)/.test(prefsM));
    check('TouchGuard project wiring: new app sources live in the synchronized jinsb folder (TouchGuardUI/TouchGuardCore)',
        /PBXFileSystemSynchronizedRootGroup/.test(pbx) && /path = "jinsb";/.test(pbx) &&
        fs.existsSync(path.join(root, 'jinsb/TouchGuardUI.m')) && fs.existsSync(path.join(root, 'jinsb/TouchGuardCore.c')) &&
        fs.existsSync(path.join(root, 'jinsb/TouchGuardUI.h')));
    check('TouchGuard MCP tool registered (status/start/stop/circles/detection) and jinsb_status includes touchguard',
        /#import "TouchGuard\.h"/.test(mcpM) && /#import "Prefs\.h"/.test(mcpM) && /MCPRegisterTool\(@"touchguard"/.test(mcpM) &&
        /MCPToolTouchGuard/.test(mcpM) && /touchguard_status\(\)/.test(mcpM) && /touchguard_start_recording\(&err\)/.test(mcpM) &&
        /touchguard_stop_recording\(YES\)/.test(mcpM) && /touchguard_add_circle\(x, y, r, &err\)/.test(mcpM) &&
        /touchguard_apply_detection_to_circles\(\)/.test(mcpM) && /@"touchguard": touchguard_status\(\)/.test(mcpM) &&
        /prefs_set\(@"TouchGuard", @"enabled"/.test(mcpM) &&
        /filled per-square SpringBoard blocker windows/.test(mcpM) && /half-side r \(square = x±r, y±r\)/.test(mcpM) &&
        /add_square/.test(mcpM) && /Blocking square center X/.test(mcpM));
    check('TouchGuard MCP UX: description documents capture-all recording (screen cannot be operated), automatic stop, countdown badge, MCP/JS early stop, debug ring visibility condition',
        /while recording every screen tap is recorded and swallowed, so the device screen cannot be operated, and a countdown badge is shown/.test(mcpM) &&
        /stops early or after the automatic stop/.test(mcpM) &&
        /debug red fill \+ green outline; visible while enabled with >=1 square or while recording/.test(mcpM));
    check('TouchGuard CI workflow: builds tweak assembly, packs/upload artifact, checks symbols, publishes branch release tag',
        /branches: \[mcp-overlay, esp, "shafuneko\/touchguard"\]/.test(workflow) &&
        /tools\/add_tweak\.sh tweak_sources\/TouchGuard TouchGuard/.test(workflow) &&
        /jinsb\/Tweaks\/TouchGuard/.test(workflow) &&
        /_touchguard_status _touchguard_start_recording _touchguard_stop_recording _touchguard_add_circle _tg_cluster_points _tg_hit_any/.test(workflow) &&
        /TAG=touchguard-latest/.test(workflow) && /GITHUB_REF_NAME.*shafuneko\/touchguard/.test(workflow) &&
        /TOUCHGUARD\.md/.test(workflow));
    check('KnivesESP script is untouched by TouchGuard (no TouchGuard references; overlay/script_load path intact)',
        !/touchguard/i.test(knivesJS) && /overlay\.show\(/.test(knivesJS) && !/TouchGuard/.test(canvasM));
    check('Existing host test suite invokes the TouchGuard tests (tools/test_knivesesp.js requires test_touchguard.js)',
        /require\('\.\/test_touchguard\.js'\)\.runTouchGuardTests\(check, root\)/.test(read(root, 'tools/test_knivesesp.js')));

    // ---- 3b. Sources script package (JS logic, prefs schema, esp-repo, native primitive bindings) ----
    require('./test_touchguard_js.js').runTouchGuardJsTests(check, root);

    // ---- 4. Generated assembly (present after CI assembly sync / generated in CI before host tests) ----
    const asmPath = path.join(root, 'jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s');
    if (fs.existsSync(asmPath)) {
        const asm = fs.readFileSync(asmPath, 'utf8');
        check('TouchGuard generated assembly: twin classes registered and key symbols/strings present',
            /__DATA,__rl_classes/.test(asm) && /TouchGuardWindow/.test(asm) && /TouchGuardRootView/.test(asm) &&
            /TouchGuardBlockWindow/.test(asm) && /TouchGuardFillView/.test(asm) &&
            /__DATA,__rl_ctors/.test(asm) && /\[touchguard\] window created/.test(asm) &&
            /_touchguard_status/.test(asm) && /_touchguard_start_recording/.test(asm) &&
            /_touchguard_primitive_configure/.test(asm) && /_touchguard_primitive_take_points/.test(asm) &&
            /_OBJC_CLASS_\$_RLProxy/.test(asm) && /_tg_blocker_rect/.test(asm) && /_tg_block_local_hit/.test(asm) &&
            /bezierPathWithRect:/.test(asm) && /filled-square/.test(asm) && !/bezierPathWithOvalInRect:/.test(asm));
    } else if (process.env.CI) {
        check('TouchGuard generated assembly exists after CI tweak generation', false);
    } else {
        console.log('SKIP TouchGuard generated assembly checks (jinsb/Tweaks/TouchGuard/TouchGuard_TouchGuard.s not generated locally yet)');
    }
}

module.exports = { runTouchGuardTests };

if (require.main === module) {
    let failed = 0;
    const check = (name, cond, extra) => {
        if (cond) console.log('PASS ' + name + (extra ? ' (' + extra + ')' : ''));
        else { console.log('FAIL ' + name + (extra ? ' (' + extra + ')' : '')); failed++; }
    };
    runTouchGuardTests(check, path.resolve(__dirname, '..'));
    if (failed) { console.log(failed + ' TouchGuard test(s) FAILED'); process.exit(1); }
    console.log('ALL TOUCHGUARD HOST TESTS PASSED');
}
