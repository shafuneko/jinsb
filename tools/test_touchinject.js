#!/usr/bin/env node
// Host-side tests for the TouchInject ("合成タッチ注入") synthetic touch injection tweak (no device needed).
// Run directly: node tools/test_touchinject.js
// Also imported by tools/test_knivesesp.js so the CI host-test step covers it.
//
// It compiles and runs the portable C core (jinsb/TouchInjectCore.c) with the host C compiler against
// tools/test_touchinject_core.c (coordinate conversion, phase masks, ABI frame packing), and statically
// checks the tweak, public API, MCP tool, workflow, docs and ESP non-interference wiring.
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
    const csrc = path.join(root, 'tools', 'test_touchinject_core.c');
    const ccore = path.join(root, 'jinsb', 'TouchInjectCore.c');
    if (!fs.existsSync(csrc) || !fs.existsSync(ccore)) {
        check('TouchInject core C sources exist', false);
        return;
    }
    const compiler = findCompiler(root);
    if (!compiler) {
        check('TouchInject core C tests: host C compiler available', false, 'no cc/clang/gcc/cl found');
        return;
    }
    const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'ti-core-'));
    const exe = path.join(tmpDir, process.platform === 'win32' ? 'ti_core_test.exe' : 'ti_core_test');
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
            check('TouchInject core C tests compile', false, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
            return;
        }
        check('TouchInject core C tests compile', true, 'compiler=' + (compiler.kind === 'msvc' ? 'cl' : compiler.cmd));
        const run = cp.spawnSync(exe, [], { encoding: 'utf8', timeout: 60000, cwd: tmpDir });
        const out = (run.stdout || '').replace(/\r\n/g, '\n');
        const lines = out.split('\n');
        let parsed = 0;
        for (const line of lines) {
            const m = line.match(/^(PASS|FAIL) (.+)$/);
            if (!m) continue;
            parsed++;
            check('TouchInject core: ' + m[2], m[1] === 'PASS');
        }
        if (parsed === 0) {
            console.log(out + (run.stderr || ''));
            check('TouchInject core C tests produced PASS/FAIL lines', false);
        }
        check('TouchInject core C test binary exits 0', run.status === 0, 'status=' + run.status);
    } finally {
        try { fs.rmSync(tmpDir, { recursive: true, force: true }); } catch (e) {}
    }
}

function runTouchInjectTests(check, root) {
    root = root || path.resolve(__dirname, '..');
    const coreH = read(root, 'jinsb/TouchInjectCore.h');
    const coreC = read(root, 'jinsb/TouchInjectCore.c');
    const apiH = read(root, 'jinsb/TouchInject.h');
    const tweak = read(root, 'tweak_sources/TouchInject/TouchInject.m');
    const mcpM = read(root, 'jinsb/MCP.m');
    const tweakRT = read(root, 'jinsb/TweakRT.m');
    const workflow = read(root, '.github/workflows/mcp-overlay.yml');
    const canvasM = read(root, 'tweak_sources/ScriptCanvas/ScriptCanvas.m');
    const touchguardM = read(root, 'tweak_sources/TouchGuard/TouchGuard.m');
    const knivesJS = read(root, 'source/tweaks/KnivesESP/tweak.js');
    const pbx = read(root, 'jinsb.xcodeproj/project.pbxproj');
    const docs = read(root, 'TOUCHINJECT.md');

    // ---- 1. C core is real, portable and host tested ----
    check('TouchInject core: C header/impl exist with coordinate conversion, phase, api and frame packing API',
        /ti_logical_to_natural/.test(coreH) && /ti_natural_to_logical/.test(coreH) && /ti_logical_size/.test(coreH) &&
        /ti_window_mode/.test(coreH) && /ti_window_to_natural/.test(coreH) && /ti_convert_point/.test(coreH) &&
        /ti_clamp_duration/.test(coreH) && /ti_finger_valid/.test(coreH) &&
        /ti_hand_event_mask/.test(coreH) && /ti_finger_event_mask/.test(coreH) &&
        /ti_pack_finger_frame/.test(coreH) && /ti_pack_parent_frame/.test(coreH) &&
        /#include "TouchInjectCore\.h"/.test(coreC) && /int ti_convert_point\(/.test(coreC) &&
        /void ti_pack_finger_frame\(/.test(coreC) && /void ti_pack_parent_frame\(/.test(coreC));
    check('TouchInject core: rotation table matches TouchGuard/ScriptCanvas convention (90 = (W-ly, lx), 270 = (ly, H-lx))',
        /case 90:\s+x = naturalW - ly; y = lx; break;/.test(coreC) && /case 270:\s+x = ly; y = naturalH - lx; break;/.test(coreC) &&
        /case 180:\s+x = naturalW - lx; y = naturalH - ly; break;/.test(coreC) &&
        /case 90:\s+x = ny; y = naturalW - nx; break;/.test(coreC) && /case 270:\s+x = naturalH - ny; y = nx; break;/.test(coreC));
    check('TouchInject core: raw HID coordinate is normalized natural portrait axes (0..1)',
        /out->rawX = nx \/ naturalW; out->rawY = ny \/ naturalH;/.test(coreC) &&
        /TI_SENDER_ID_TOUCH_PANEL 0x8000000817319372ULL/.test(coreH) &&
        /TI_FIELD_BUILTIN 0x000B0019u/.test(coreH) && /TI_FIELD_MAJOR_RADIUS 0x000B0014u/.test(coreH));
    check('TouchInject core: frame layout constants match Bridge/Pump ___invoking___ (x at +0, q at +0x50 16-byte slots, stack at +0xE0)',
        /#define TI_FRAME_SIZE 0xE0/.test(coreH) && /#define TI_FRAME_STACK\(frame, i\) \(\(frame\) \+ TI_FRAME_SIZE \+ 8 \* \(i\)\)/.test(coreH) &&
        /0x50 \+ 16 \* \(i\)/.test(coreH) && /put_stack\(frame, 0,/.test(coreC) && /put_stack\(frame, 1, options\)/.test(coreC));

    // Actually compile + run the C core tests on the host (clang/cc on CI, MSVC on Windows).
    runCCoreTests(root, check);

    // ---- 2. Tweak source: dynamic symbol resolution, candidate APIs, guards, coordinates, test view ----
    check('TouchInject tweak: portable core + public header imported, no Logos/Theos dependency',
        /#import "TouchInject\.h"/.test(tweak) && /#import "TouchInjectCore\.h"/.test(tweak) &&
        /#import <dlfcn\.h>/.test(tweak) && /@implementation TouchInjectTestWindow/.test(tweak) &&
        /@implementation TouchInjectTestView/.test(tweak) && !/%hook/.test(tweak) && !/%ctor/.test(tweak));
    check('TouchInject tweak: local IOKit loaded at runtime with dlopen/dlsym (IOHIDEventCreateDigitizerEvent/FingerEvent/CreateData/...)',
        /ti_load_local_hid/.test(tweak) && /dlopen\(paths\[i\], RTLD_NOW\)/.test(tweak) &&
        /\/System\/Library\/Frameworks\/IOKit\.framework\/IOKit/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventCreateDigitizerEvent"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventCreateDigitizerFingerEvent"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventSetIntegerValue"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventSetFloatValue"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventAppendEvent"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventCreateData"\)/.test(tweak) &&
        /RTLD_GLOBAL/.test(tweak));
    check('TouchInject tweak: SpringBoard symbols resolved at runtime (rl_fn + SpringBoard dlopen/dlsym, cached per SpringBoard pid, reset on respring)',
        /ti_sb_sym\(const char \*name, int fw\)/.test(tweak) && /rl_fn\(name\)/.test(tweak) &&
        /rl_c\("dlopen", 2, rl_cstr\("\/System\/Library\/Frameworks\/IOKit\.framework\/IOKit"\), 2ull/.test(tweak) &&
        /rl_c\("dlsym", 2, gSBHandleIOKit, rl_cstr\(name\)\)/.test(tweak) &&
        /ti_sb_cache_check/.test(tweak) && /ti_sb_reset_generation/.test(tweak) &&
        /gSBCacheSBpid != g_inj_sbpid/.test(tweak) && /g_inj_sbpid/.test(tweak));
    check('TouchInject tweak: 本命 IOHID API — IOHIDEventSystemClientCreate/DispatchEvent + DigitizerEvent/FingerEvent + fields + senderID',
        /ti_attempt_iohid_local/.test(tweak) && /ti_attempt_iohid_sb/.test(tweak) &&
        /IOHIDEventSystemClientCreate/.test(tweak) && /IOHIDEventSystemClientDispatchEvent/.test(tweak) &&
        /IOHIDEventCreateDigitizerEvent/.test(tweak) && /IOHIDEventCreateDigitizerFingerEvent/.test(tweak) &&
        /IOHIDEventSetIntegerValue/.test(tweak) && /IOHIDEventSetFloatValue/.test(tweak) &&
        /IOHIDEventAppendEvent/.test(tweak) && /IOHIDEventSetSenderID/.test(tweak) &&
        /IOHIDEventCreateWithBytes/.test(tweak) && /IOHIDEventCreateData/.test(tweak) &&
        /TI_FIELD_BUILTIN/.test(tweak) && /TI_FIELD_LEGACY_BUILTIN/.test(tweak) &&
        /TI_FIELD_MAJOR_RADIUS/.test(tweak) && /TI_FIELD_MINOR_RADIUS/.test(tweak) &&
        /ti_pack_parent_frame\(/.test(tweak) && /ti_pack_finger_frame\(/.test(tweak) && /rl_raw\(/.test(tweak));
    check('TouchInject tweak: sender ID auto-discovery via SpringBoard AppleMultitouchDevice IORegistry entry ID + fallback + override',
        /AppleMultitouchDevice/.test(tweak) && /IOServiceMatching/.test(tweak) && /IOServiceGetMatchingService/.test(tweak) &&
        /IORegistryEntryGetRegistryEntryID/.test(tweak) && /IOObjectRelease/.test(tweak) &&
        /rl_scratch\(8, &taddr\)/.test(tweak) && /TI_SENDER_ID_FALLBACK/.test(tweak) &&
        /gSenderIdOverride/.test(tweak) && /touchinject_config/.test(tweak));
    check('TouchInject tweak: alternative candidates — UIApplication _enqueueHIDEvent:, BKSHIDEventSendToFocusedProcess, selector probes, PTFakeTouch note',
        /ti_attempt_sb_enqueue/.test(tweak) && /_enqueueHIDEvent:/.test(tweak) &&
        /respondsToSelector:@selector\(_enqueueHIDEvent:/ || /respondsToSelector:", 1, rl_sel\("_enqueueHIDEvent:"\)/.test(tweak) &&
        /ti_attempt_bks_send/.test(tweak) && /BKSHIDEventSendToFocusedProcess/.test(tweak) &&
        /BackBoardServices\.framework\/BackBoardServices/.test(tweak) &&
        /_handleEventQueue:/.test(tweak) && /sendEvent:/.test(tweak) && /ptfake/.test(tweak));
    check('TouchInject tweak: auto order tries iohid_local -> iohid_sb -> sb_enqueue -> bks_send and an explicit api pins one candidate',
        /TI_API_IOHID_LOCAL, TI_API_IOHID_SB, TI_API_SB_ENQUEUE, TI_API_BKS_SEND/.test(tweak) &&
        /requestedApi >= 0/.test(tweak) && /ti_api_from_string/.test(tweak) &&
        /gLastGoodApi/.test(tweak) && /attempts/.test(tweak) && /"deliveredToTestView"|deliveredToTestView/.test(tweak));
    check('TouchInject tweak: every remote path is guarded with @try/@catch; no unguarded SpringBoard mutation / no respring or exit',
        (tweak.match(/@try\s*\{/g) || []).length >= 20 && (tweak.match(/@catch\s*\(id /g) || []).length >= 20 &&
        !/exit\(|abort\(|_exit\(/.test(tweak) && !/respring_present|jinsb_respring|respring\(\)/.test(tweak) &&
        !/MSHookMessageEx|MSHookFunction/.test(tweak));
    check('TouchInject tweak: orientation detection uses SpringBoard activeInterfaceOrientation -> UIDevice -> FBSObserver -> scene -> last',
        /@interface UIApplication \(TouchInjectActiveOrientation\)/.test(tweak) &&
        /activeInterfaceOrientation/.test(tweak) && /FBSOrientationObserver/.test(tweak) &&
        /gRotationSource = @"active"/.test(tweak) && /gRotationSource = @"device"/.test(tweak) &&
        /gRotationSource = @"fbs"/.test(tweak) && /gRotationSource = @"scene"/.test(tweak) &&
        /\[UIScreen mainScreen\]\.bounds/.test(tweak) && /ti_detect_rotation\(NO\)/.test(tweak));
    check('TouchInject tweak: coordinates default to upright logical points with space upright/natural/normalized and conversion via core',
        /ti_trim_lower\(spaceArg\) \?: @"upright"/.test(tweak) && /ti_space_from_string\(spaceName\.UTF8String\)/.test(tweak) &&
        /ti_convert_point\(x, y, space, rot, natW, natH, &conv\)/.test(tweak) &&
        /ti_full_coords_dictionary\(spaceName, x, y, &conv, senderId, senderSource\)/.test(tweak) &&
        /rawX/.test(tweak) && /rawY/.test(tweak) && /uprightX/.test(tweak) && /naturalX/.test(tweak));
    check('TouchInject tweak: tap = down -> durationMs (default 30, clamped) -> up reusing the same api; drag phases down/move/up/cancel',
        /NSDictionary \*touchinject_tap_ex\(double x, double y, double durationMs, int fingerId, NSString \*space, NSString \*api\)/.test(tweak) &&
        /ti_clamp_duration\(durationMs\)/.test(tweak) && /ti_phase_impl\(TI_PHASE_DOWN/.test(tweak) &&
        /nanosleep\(&ts, NULL\)/.test(tweak) && /ti_phase_impl\(TI_PHASE_UP/.test(tweak) &&
        /gState\.taps \+= 1/.test(tweak) && /NSDictionary \*touchinject_down\(/.test(tweak) &&
        /NSDictionary \*touchinject_move\(/.test(tweak) && /NSDictionary \*touchinject_up\(/.test(tweak) &&
        /NSDictionary \*touchinject_cancel\(/.test(tweak) && /NSDictionary \*touchinject_phase\(/.test(tweak));
    check('TouchInject tweak: public results always include ok, api, coords, error (+ finger id/index/identity, durationMs, sent, attempts, counts)',
        /ti_error_result/.test(tweak) && /out\[@"ok"\] = /.test(tweak) && /out\[@"api"\] = /.test(tweak) &&
        /out\[@"coords"\] = coords;/.test(tweak) && /out\[@"error"\] = errorText;/.test(tweak) &&
        /out\[@"fingerIndex"\] = @\(fingerId \+ 1\)/.test(tweak) && /out\[@"identity"\] = @\(fingerId \+ 3\)/.test(tweak) &&
        /out\[@"durationMs"\]/.test(tweak) && /out\[@"sent"\]/.test(tweak) && /out\[@"attempts"\]/.test(tweak));
    check('TouchInject tweak: test view is TouchInjectTestWindow (UIWindow) + TouchInjectTestView (UIView) at Alert + 20, hidden by default, callbacks count taps',
        /@interface TouchInjectTestWindow : UIWindow/.test(tweak) && /@interface TouchInjectTestView : UIView/.test(tweak) &&
        /kTITestWindowLevelOffset = 20\.0/.test(tweak) && /window\.windowLevel = UIWindowLevelAlert \+ kTITestWindowLevelOffset;/.test(tweak) &&
        /window\.hidden = YES;/.test(tweak) && /view\.userInteractionEnabled = YES;/.test(tweak) &&
        /- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event/.test(tweak) &&
        /- \(void\)touchesEnded:/.test(tweak) && /gState\.testTaps \+= 1/.test(tweak) &&
        /locationInView:nil/.test(tweak) && /preciseLocationInView:nil/.test(tweak) &&
        /ti_window_to_natural\(\(TiWindowMode\)mode, rot, nw, nh, wx, wy, &nx, &ny\)/.test(tweak) &&
        /ti_natural_to_logical\(rot, nw, nh, nx, ny, &ux, &uy\)/.test(tweak) &&
        /pthread_mutex_trylock\(&gLock\) != 0\) return;/.test(tweak) && /TouchInject テスト/.test(tweak));
    check('TouchInject tweak: test_tap shows the view if needed, taps its upright centre, waits for delivery and reports deliveredToTestView',
        /NSDictionary \*touchinject_test_tap\(NSString \*api\)/.test(tweak) &&
        /if \(!gTestShown\)/.test(tweak) && /ti_test_show\(YES, &err\)/.test(tweak) &&
        /touchinject_tap_ex\(cx, cy, TI_DEFAULT_DURATION_MS, 0, @"upright", api\)/.test(tweak) &&
        /beforeTestTaps/.test(tweak) && /afterTestTaps/.test(tweak) &&
        /out\[@"deliveredToTestView"\] = @\(afterTaps > beforeTaps \? YES : NO\)/.test(tweak));
    check('TouchInject tweak: never steals key window / no makeKeyWindow/becomeFirstResponder; dead-man hides the test view; stale proxies retired',
        !/makeKeyWindow|makeKeyAndVisible|becomeFirstResponder/.test(tweak) &&
        /rl_when_app_gone\(window, @selector\(setHidden:\), YES\)/.test(tweak) &&
        /ti_test_window_retire/.test(tweak) && /gRetiredProxies/.test(tweak) &&
        /gTestWindowSBpid != g_inj_sbpid/.test(tweak) && /ti_drop_stale_test_window/.test(tweak));
    check('TouchInject tweak: status exposes api/symbols/selectors/orientation/counts/sender/testView/lastError and [touchinject] logs',
        /NSDictionary \*touchinject_status\(void\)/.test(tweak) && /@"availableApis"/.test(tweak) && /@"probe"/.test(tweak) &&
        /@"orientation"/.test(tweak) && /@"senderId"/.test(tweak) && /@"testView"/.test(tweak) &&
        /@"lastError"/.test(tweak) && /@"counts"/.test(tweak) && /@"apis"/.test(tweak) &&
        /\[touchinject\]/.test(tweak) && /rl_log\(@"\[touchinject\] %s sent api=%s/.test(tweak) &&
        /rl_log\(@"\[touchinject\] %s failed/.test(tweak) && /@"logTag"\] = @"\[touchinject\]"/.test(tweak));
    check('TouchInject tweak: standalone (no ESP/ScriptCanvas/TouchGuard/Game-process dependency, no prefs required)',
        !/script_canvas_(show|hide|reset|setCaptureProtection|setRecordMode)\s*\(/.test(tweak) &&
        !/overlay_hud_/.test(tweak) && !/esp_demo_/.test(tweak) && !/"com\.34306\.knivesesp"/.test(tweak) &&
        !/app_inject|inject_app|MemoryEngine|krw_/.test(tweak) && !/prefs_set\(|prefs_get\(/.test(tweak) &&
        !/TouchGuardWindow|TouchGuardBlockWindow|TouchGuardRootView/.test(tweak));
    check('TouchInject tweak: does not alter ESP overlay or TouchGuard sources (separate window class/level)',
        /window\.windowLevel = UIWindowLevelAlert \+ 5;/.test(canvasM) && /AXUIPassiveWindow/.test(canvasM) &&
        !/touchinject|TouchInject/.test(canvasM) && /kTITestWindowLevelOffset = 20\.0/.test(tweak) &&
        !/TouchInject/.test(touchguardM) && !/TouchInject/.test(knivesJS));

    // ---- 3. Public API header / MCP / app wiring ----
    check('TouchInject API header declares status/tap/tap_ex/down/move/up/cancel/phase/config/test_view/test_tap',
        /NSDictionary \*touchinject_status\(void\);/.test(apiH) && /NSDictionary \*touchinject_tap\(double x, double y\);/.test(apiH) &&
        /NSDictionary \*touchinject_tap_ex\(double x, double y, double durationMs, int fingerId,/.test(apiH) &&
        /NSDictionary \*touchinject_down\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_move\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_up\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_cancel\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_phase\(NSString \*phase, double x, double y, int fingerId,/.test(apiH) &&
        /NSDictionary \*touchinject_config\(NSDictionary \* _Nullable options\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_view\(BOOL show\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_tap\(NSString \* _Nullable api\);/.test(apiH) &&
        /kTouchInjectTweakIdentifier/.test(apiH) && /upright logical points/.test(apiH) &&
        /"natural"/.test(apiH) && /"normalized"/.test(apiH) && /"iohid_local"/.test(apiH) && /"iohid_sb"/.test(apiH) &&
        /"sb_enqueue"/.test(apiH) && /"bks_send"/.test(apiH));
    check('TouchInject public C API functions are marked __attribute__((used)) so the linker keeps them in the IPA symbol table',
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_status\(void\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_tap\(double x, double y\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_tap_ex\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_down\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_move\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_up\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_cancel\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_phase\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_config\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_test_view\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_test_tap\(/.test(tweak));
    check('TouchInject MCP tool registered (touch_inject) with actions status/tap/down/move/up/cancel/test_show/test_hide/test_tap, space/durationMs/id/api/senderId',
        /#import "TouchInject\.h"/.test(mcpM) && /MCPRegisterTool\(@"touch_inject"/.test(mcpM) &&
        /MCPToolTouchInject/.test(mcpM) && /touchinject_status\(\)/.test(mcpM) &&
        /touchinject_tap_ex\(x, y, duration, finger, space, api\)/.test(mcpM) &&
        /touchinject_phase\(action, x, y, finger, space, api\)/.test(mcpM) &&
        /touchinject_phase\(@"cancel", NAN, NAN, finger, space, api\)/.test(mcpM) &&
        /touchinject_test_view\(YES\)/.test(mcpM) && /touchinject_test_view\(NO\)/.test(mcpM) &&
        /touchinject_test_tap\(api\)/.test(mcpM) && /touchinject_config\(/.test(mcpM) &&
        /@"durationMs"/.test(mcpM) && /@"space"/.test(mcpM) && /@"api"/.test(mcpM) && /@"senderId"/.test(mcpM) &&
        /@"touch_inject": touchinject_status\(\)/.test(mcpM) && /d\[@"touch_inject"\]/.test(mcpM) &&
        /MCPRegisterTool\(@"touchguard"/.test(mcpM) && /MCPRegisterTool\(@"touch_inject"/.test(mcpM));
    check('TouchInject tweak is on by default at Inject (TweakRT kTweaksOnByDefault) while TouchGuard stays listed',
        /kTweaksOnByDefault = @" 2nd NetHUD MilkyWay TouchGuard TouchInject ";/.test(tweakRT));
    check('TouchInject project wiring: sources live in the synchronized jinsb folder (no pbxproj edits needed)',
        /PBXFileSystemSynchronizedRootGroup/.test(pbx) && /path = "jinsb";/.test(pbx) &&
        fs.existsSync(path.join(root, 'jinsb/TouchInject.h')) && fs.existsSync(path.join(root, 'jinsb/TouchInjectCore.h')) &&
        fs.existsSync(path.join(root, 'jinsb/TouchInjectCore.c')) && fs.existsSync(path.join(root, 'tweak_sources/TouchInject/TouchInject.m')));
    check('TouchInject CI workflow: builds tweak assembly, packs/upload artifact, checks symbols, paths-ignore/docs, release notes',
        /tools\/add_tweak\.sh tweak_sources\/TouchInject TouchInject/.test(workflow) &&
        /jinsb\/Tweaks\/TouchInject/.test(workflow) && /TouchInject\/\*/.test(workflow) &&
        /_touchinject_status _touchinject_tap _touchinject_tap_ex _touchinject_down _touchinject_move _touchinject_up _touchinject_cancel _touchinject_phase _touchinject_test_view _touchinject_test_tap _ti_convert_point _ti_pack_finger_frame _ti_pack_parent_frame/.test(workflow) &&
        /'TOUCHINJECT\.md'/.test(workflow) && /TouchInject \(合成タッチ注入, compiled tweak TouchInject\)/.test(workflow) &&
        /tools\/add_tweak\.sh tweak_sources\/TouchGuard TouchGuard/.test(workflow));
    check('TOUCHINJECT.md report covers implemented APIs, MCP usage, coordinate systems, device test steps (Breaker), limitations and CI results',
        docs.length > 4000 &&
        /touch_inject/.test(docs) && /iohid_local/.test(docs) && /iohid_sb/.test(docs) &&
        /sb_enqueue/.test(docs) && /bks_send/.test(docs) &&
        /upright/.test(docs) && /natural/.test(docs) && /normalized/.test(docs) &&
        /test_show/.test(docs) && /test_tap/.test(docs) && /deliveredToTestView/.test(docs) &&
        /\[touchinject\]/.test(docs) && /Breaker/.test(docs) && /senderId/.test(docs) &&
        /実機|iPad13,4|iPhone 17/.test(docs) && /TapSpam|AutoAim/.test(docs) &&
        /SHA256|SHA-256/.test(docs) && /CI|ビルド結果/.test(docs));
    check('Existing host test suite invokes the TouchInject tests (tools/test_knivesesp.js requires test_touchinject.js)',
        /require\('\.\/test_touchinject\.js'\)\.runTouchInjectTests\(check, root\)/.test(read(root, 'tools/test_knivesesp.js')));

    // ---- 4. Generated assembly (present after CI assembly sync / generated in CI before host tests) ----
    const asmPath = path.join(root, 'jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s');
    if (fs.existsSync(asmPath)) {
        const asm = fs.readFileSync(asmPath, 'utf8');
        check('TouchInject generated assembly: twin classes registered and key symbols/strings present',
            /__DATA,__rl_classes/.test(asm) && /TouchInjectTestWindow/.test(asm) && /TouchInjectTestView/.test(asm) &&
            /__DATA,__rl_ctors/.test(asm) && /\[touchinject\]/.test(asm) &&
            /_touchinject_status/.test(asm) && /_touchinject_tap/.test(asm) && /_touchinject_tap_ex/.test(asm) &&
            /_touchinject_down/.test(asm) && /_touchinject_move/.test(asm) && /_touchinject_up/.test(asm) &&
            /_touchinject_cancel/.test(asm) && /_touchinject_phase/.test(asm) && /_touchinject_config/.test(asm) &&
            /_touchinject_test_view/.test(asm) && /_touchinject_test_tap/.test(asm) &&
            /_ti_convert_point/.test(asm) && /_ti_pack_finger_frame/.test(asm) && /_ti_pack_parent_frame/.test(asm) &&
            /IOHIDEventCreateDigitizerFingerEvent/.test(asm) && /IOHIDEventSystemClientDispatchEvent/.test(asm) &&
            /AppleMultitouchDevice/.test(asm) && /_enqueueHIDEvent:/.test(asm) && /BKSHIDEventSendToFocusedProcess/.test(asm) &&
            /_OBJC_CLASS_\$_RLProxy/.test(asm) && /_ti_pack_parent_frame/.test(asm));
    } else if (process.env.CI) {
        check('TouchInject generated assembly exists after CI tweak generation', false);
    } else {
        console.log('SKIP TouchInject generated assembly checks (jinsb/Tweaks/TouchInject/TouchInject_TouchInject.s not generated locally yet)');
    }
}

module.exports = { runTouchInjectTests };

if (require.main === module) {
    let failed = 0;
    const check = (name, cond, extra) => {
        if (cond) console.log('PASS ' + name + (extra ? ' (' + extra + ')' : ''));
        else { console.log('FAIL ' + name + (extra ? ' (' + extra + ')' : '')); failed++; }
    };
    runTouchInjectTests(check, path.resolve(__dirname, '..'));
    if (failed) { console.log(failed + ' TouchInject test(s) FAILED'); process.exit(1); }
    console.log('ALL TOUCHINJECT HOST TESTS PASSED');
}
