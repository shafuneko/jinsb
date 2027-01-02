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
    const workflowNotes = workflow + '\n' + read(root, '.github/release-notes.txt');
    const canvasM = read(root, 'tweak_sources/ScriptCanvas/ScriptCanvas.m');
    const touchguardM = read(root, 'tweak_sources/TouchGuard/TouchGuard.m');
    const knivesJS = read(root, 'source/tweaks/KnivesESP/tweak.js');
    const scriptM = read(root, 'jinsb/Script.m');
    const pbx = read(root, 'jinsb.xcodeproj/project.pbxproj');
    const docs = read(root, 'TOUCHINJECT.md');

    // ---- 1. C core is real, portable and host tested ----
    check('TouchInject core: C header/impl exist with coordinate conversion, phase, api and frame packing API',
        /ti_logical_to_natural/.test(coreH) && /ti_natural_to_logical/.test(coreH) && /ti_logical_size/.test(coreH) &&
        /ti_window_mode/.test(coreH) && /ti_window_to_natural/.test(coreH) && /ti_window_local_to_natural/.test(coreH) &&
        /ti_convert_point/.test(coreH) && /ti_clamp_test_offset/.test(coreH) && /ti_drag_point/.test(coreH) &&
        /ti_finger_is_residual/.test(coreH) && /ti_cancel_all_finger_ids/.test(coreH) && /ti_phase_needs_release/.test(coreH) &&
        /ti_auto_api_order/.test(coreH) && /ti_api_is_auto_candidate/.test(coreH) &&
        /ti_clamp_duration/.test(coreH) && /ti_finger_valid/.test(coreH) &&
        /ti_hand_event_mask/.test(coreH) && /ti_finger_event_mask/.test(coreH) &&
        /ti_pack_finger_frame/.test(coreH) && /ti_pack_parent_frame/.test(coreH) &&
        /#include "TouchInjectCore\.h"/.test(coreC) && /int ti_convert_point\(/.test(coreC) &&
        /void ti_pack_finger_frame\(/.test(coreC) && /void ti_pack_parent_frame\(/.test(coreC) &&
        /void ti_window_local_to_natural\(/.test(coreC) && /void ti_clamp_test_offset\(/.test(coreC) &&
        /void ti_drag_point\(/.test(coreC) && /int ti_finger_is_residual\(/.test(coreC) &&
        /int ti_cancel_all_finger_ids\(/.test(coreC) && /int ti_phase_needs_release\(/.test(coreC));
    check('TouchInject core: only 3 active API candidates (bks_send removed from enum/names, known aliases return TI_API_DISABLED)',
        /TI_API_BKS_SEND/.test(coreH) === false && /TI_API_COUNT = 3/.test(coreH) && /TI_API_DISABLED/.test(coreH) &&
        /TI_AUTO_API_COUNT 2/.test(coreH) && /"iohid_local", "iohid_sb", "sb_enqueue"/.test(coreC) &&
        /!strcmp\(name, "bks_send"\)/.test(coreC) && /return TI_API_DISABLED;/.test(coreC) &&
        /int ti_auto_api_order\(int index\)/.test(coreC) && /int ti_api_is_auto_candidate\(int api\)/.test(coreC));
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
    check('TouchInject core: reserved finger ids (TapSpam 5, AutoAim 6, Extra 7) + mapping helpers + synthetic fingerprint matcher',
        /#define TI_FINGER_ID_DEFAULT 0/.test(coreH) && /#define TI_FINGER_ID_TAPSPAM 5/.test(coreH) &&
        /#define TI_FINGER_ID_AUTOAIM 6/.test(coreH) && /#define TI_FINGER_ID_EXTRA 7/.test(coreH) &&
        /int ti_finger_index\(int fingerId\);/.test(coreH) && /int ti_finger_identity\(int fingerId\);/.test(coreH) &&
        /const char \*ti_finger_role_name\(int fingerId\);/.test(coreH) &&
        /int ti_synthetic_finger_matches\(uint32_t index, uint32_t identity\);/.test(coreH) &&
        /int ti_finger_index\(int fingerId\) \{ return fingerId \+ 1; \}/.test(coreC) &&
        /int ti_finger_identity\(int fingerId\) \{ return fingerId \+ 3; \}/.test(coreC) &&
        /"tapspam"/.test(coreC) && /"autoaim"/.test(coreC) && /int ti_synthetic_finger_matches\(/.test(coreC));
    check('TouchInject core: physical finger tracker (synthetic pairs excluded, range/touch/cancel transitions, bounded snapshot) + digitizer field constants',
        /typedef struct TiPhysicalTracker/.test(coreH) && /int ti_physical_update\(TiPhysicalTracker \*t, uint32_t index, uint32_t identity, int range, int touch, int cancelled\);/.test(coreH) &&
        /int ti_physical_active\(const TiPhysicalTracker \*t\);/.test(coreH) && /int ti_physical_snapshot\(/.test(coreH) &&
        /#define TI_FIELD_DIGITIZER_INDEX 0x000B0005u/.test(coreH) && /#define TI_FIELD_DIGITIZER_IDENTITY 0x000B0006u/.test(coreH) &&
        /#define TI_FIELD_DIGITIZER_RANGE 0x000B0008u/.test(coreH) && /#define TI_FIELD_DIGITIZER_TOUCH 0x000B0009u/.test(coreH) &&
        /if \(ti_synthetic_finger_matches\(index, identity\) >= 0\) \{ t->ignoredSynthetic\+\+; return TI_PHYS_IGNORED_SYNTHETIC; \}/.test(coreC) &&
        /int down = \(range && touch && !cancelled\) \? 1 : 0;/.test(coreC) && /TI_PHYS_MAX_FINGERS 16/.test(coreH));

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
    check('TouchInject tweak: physical touch detection — local IOHIDEventSystemClient monitor thread + SpringBoard _enqueueHIDEvent: hook, reserved synthetic pairs excluded, tracker atomic fields',
        /ti_phys_monitor_start_local/.test(tweak) && /ti_phys_monitor_thread/.test(tweak) &&
        /IOHIDEventSystemClientRegisterEventCallback/.test(tweak) && /IOHIDEventSystemClientScheduleWithRunLoop/.test(tweak) &&
        /CFRunLoopGetCurrent\(\), kCFRunLoopDefaultMode/.test(tweak) && /CFRunLoopRun\(\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventGetType"\)/.test(tweak) && /dlsym\(handle, "IOHIDEventGetIntegerValue"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventGetChildren"\)/.test(tweak) && /IOHIDEventCreateWithBytes/.test(tweak) &&
        /ti_phys_parse_digitizer_local/.test(tweak) && /TI_FIELD_DIGITIZER_INDEX/.test(tweak) &&
        /TI_FIELD_DIGITIZER_IDENTITY/.test(tweak) && /TI_FIELD_DIGITIZER_RANGE/.test(tweak) && /TI_FIELD_DIGITIZER_TOUCH/.test(tweak) &&
        /ti_phys_enqueue_hook_start/.test(tweak) && /ti_enqueue_hid_hook/.test(tweak) &&
        /rl_sel\("_enqueueHIDEvent:"\)/.test(tweak) && /ti_phys_parse_remote_event/.test(tweak) &&
        /ti_phys_note_sample\(/.test(tweak) && /ti_physical_update\(&gPhysTrack/.test(tweak) &&
        /int source/.test(tweak) && /_enqueueHIDEvent: hook IMP unchanged/.test(tweak) &&
        /"hid_monitor"/.test(tweak) && /"enqueue_hook"/.test(tweak) && /gPhysActive/.test(tweak));
    check('TouchInject tweak: physical detection recovery — local monitor SetMatching + CreateSimpleClient clients, SpringBoard IOHIDServiceClientCopyEvent polling fallback, debug counters/logs',
        /dlsym\(handle, "IOHIDEventSystemClientCreateSimpleClient"\)/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventSystemClientSetMatching"\)/.test(tweak) &&
        /ti_phys_make_matching/.test(tweak) && /PrimaryUsagePage/.test(tweak) && /PrimaryUsage/.test(tweak) &&
        /monitorSetMatching/.test(tweak) && /monitorSimpleClientCreate/.test(tweak) &&
        /gPhysMon.matchingSet/.test(tweak) && /gPhysMon.clientCount/.test(tweak) &&
        /gPhysMon.callbackCount\+\+/.test(tweak) &&
        /ti_phys_poll_init/.test(tweak) && /ti_phys_poll_once/.test(tweak) && /ti_phys_poll_pulse/.test(tweak) &&
        /ti_phys_poll_init\(\)/.test(tweak) && /ti_phys_poll_pulse\(\);/.test(tweak) &&
        /ti_phys_make_remote_matching/.test(tweak) && /gPhysMon\.localPhysicalLastAt/.test(tweak) &&
        /IOHIDEventSystemClientCopyServices/.test(tweak) && /IOHIDServiceClientConformsTo/.test(tweak) &&
        /IOHIDServiceClientGetRegistryID/.test(tweak) && /IOHIDServiceClientCopyEvent/.test(tweak) &&
        /ti_sb_call4\(gPhysPoll\.fnCopyEvent, gPhysPoll\.service, 11, 0, 0, &ok\)/.test(tweak) &&
        /"service_poll"/.test(tweak) && /@"servicePoll"/.test(tweak) && /@"sources"/.test(tweak) &&
        /@"matchingSet"/.test(tweak) && /@"callbackCount"/.test(tweak) && /@"polls"/.test(tweak) &&
        /@"nulls"/.test(tweak) && /@"parsed"/.test(tweak) && /@"lastChildren"/.test(tweak) &&
        /@"localPhysicalSamples"/.test(tweak) && /@"physicalSamples"/.test(tweak) && /@"clientDedicated"/.test(tweak) &&
        /@"lastSenderID"/.test(tweak) && /@"conformServiceIds"/.test(tweak) &&
        /dlsym\(handle, "IOHIDEventGetSenderID"\)/.test(tweak) && /IOHIDEventGetSenderID/.test(tweak) &&
        /physicalActive %d -> %d/.test(tweak) && /physical %s first event type=%d/.test(tweak) &&
        /physical monitor start:/.test(tweak) && /physical service poll ready:/.test(tweak));
    check('TouchInject tweak: physical+synthetic multi-touch — separate synthetic hand collection (index 99 / identity 0x100 by default), complete active-finger snapshot children, ZXTouch-style parent EventMask 0x23/Range/Touch, config overrides, dispatch diagnostics/physical parent logs',
        /typedef struct \{[\s\S]{0,500}TiDispatchPlan/.test(tweak) &&
        /ti_build_dispatch_plan/.test(tweak) && /plan->handIndex = gSyntheticHandIndex/.test(tweak) &&
        /plan->handIdentity = gSyntheticHandIdentity/.test(tweak) &&
        /gSyntheticHandIndex = 99/.test(tweak) && /gSyntheticHandIdentity = 0x100/.test(tweak) &&
        /gSyntheticIncludeActive = 1/.test(tweak) &&
        /targetFingerId = fingerId/.test(tweak) && /gState\.fingerActive\[id\]/.test(tweak) &&
        /gState\.fingerRawX\[id\]/.test(tweak) &&
        /fp->eventMask = TI_DIGITIZER_EVENT_RANGE \| TI_DIGITIZER_EVENT_TOUCH;/.test(tweak) &&
        /plan->parentMask = TI_DIGITIZER_EVENT_RANGE \| TI_DIGITIZER_EVENT_TOUCH \| TI_DIGITIZER_EVENT_IDENTITY;/.test(tweak) &&
        /plan->parentRange = 1;/.test(tweak) && /plan->parentTouch = 1;/.test(tweak) &&
        /Zeroing the parent aggregate/.test(tweak) &&
        /ti_local_make_parent/.test(tweak) && /ti_local_make_finger/.test(tweak) &&
        /ti_sb_create_parent_plan/.test(tweak) && /ti_sb_create_finger_plan/.test(tweak) &&
        /gLocalHID\.appendEvent\(hand, children\[i\], 0\)/.test(tweak) &&
        /ti_sb_call\(fnAppend, parent, finger, 1 \/\* copy \*\/, 3, &callOk\)/.test(tweak) &&
        /TI_FIELD_DIGITIZER_EVENT_MASK, plan->parentMask/.test(tweak) &&
        /TI_FIELD_DIGITIZER_RANGE, plan->parentRange/.test(tweak) &&
        /TI_FIELD_DIGITIZER_TOUCH, plan->parentTouch/.test(tweak) &&
        /gState\.fingerRawX\[fingerId\] = conv\.rawX/.test(tweak) &&
        /gDispatchDiag/.test(tweak) && /@"dispatch"\]/.test(tweak) && /@"handIndex"\] = @\(plan\.handIndex\)/.test(tweak) &&
        /@"childrenCount"\]/.test(tweak) && /@"children"\] = planChildren/.test(tweak) &&
        /options\[@"handIndex"\]/.test(tweak) && /options\[@"handIdentity"\]/.test(tweak) &&
        /options\[@"includeActive"\]/.test(tweak) &&
        /lastParentType/.test(tweak) && /lastParentIndex/.test(tweak) && /lastParentIdentity/.test(tweak) &&
        /physical parent \(%s\): type=%d index=%d identity=%d mask=0x%x range=%d touch=%d children=%d/.test(tweak));
    check('Up/cancel isolation: synthetic up uses Touch-only mask(2) with range/touch=0, parent hand Range/Touch stays 1, Script.m cancels only owned synthetic fingers and never calls touchinject_cancel_all, AutoAim releaseTouch has no all-finger cancel([]) fallback',
        /case TI_PHASE_UP: return TI_DIGITIZER_EVENT_TOUCH;/.test(coreC) &&
        /plan->parentRange = 1;/.test(tweak) && /plan->parentTouch = 1;/.test(tweak) &&
        /Never use an all-finger cancel fallback/.test(scriptM) &&
        !/touchinject_cancel_all/.test(scriptM) &&
        /@"scope": @"owned"/.test(scriptM) && /touchinject_phase\(@"cancel", NAN, NAN, n\.intValue, nil, nil\)/.test(scriptM) &&
        !/autoAimTouchCall\('cancel', \[\]\)/.test(knivesJS) &&
        /AutoAim cancel is restricted to its reserved finger id \(cancel-all disabled\)/.test(knivesJS) &&
        /autoAimTouchCall\('cancel', \[\{ id: fid \}\]\)/.test(knivesJS));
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
    check('TouchInject tweak: bks_send REMOVED — no BKS loading/probing/call, api rejected locally with ok:NO and no remote call; sb_enqueue stays experimental manual-only and safe',
        !/ti_attempt_bks_send/.test(tweak) && !/TI_FW_BKS/.test(tweak) && !/BackBoardServices/.test(tweak) &&
        !/gSBHandleBKS/.test(tweak) && !/ti_sb_sym\("BKSHIDEventSendToFocusedProcess"/.test(tweak) &&
        !/rl_c\("dlsym", 2, [^;]*BKSHIDEvent/.test(tweak) && !/TI_API_BKS_SEND/.test(tweak) && /TI_API_DISABLED/.test(tweak) &&
        /api bks_send is disabled/.test(tweak) && /rejected api:bks_send \(disabled, no call made\)/.test(tweak) &&
        /ti_attempt_sb_enqueue/.test(tweak) && /_enqueueHIDEvent:/.test(tweak) &&
        /respondsToSelector:", 1, rl_sel\("_enqueueHIDEvent:"\)/.test(tweak) &&
        /sb_enqueue/.test(tweak) && /_handleEventQueue:/.test(tweak) && /sendEvent:/.test(tweak) && /ptfake/.test(tweak) &&
        !/@"bksSymbols"/.test(tweak));
    check('TouchInject tweak: auto order is ONLY iohid_local -> iohid_sb (ti_auto_api_order / ti_api_is_auto_candidate); explicit api pins one candidate',
        /int first = \(gLastGoodApi >= 0 && ti_api_is_auto_candidate\(gLastGoodApi\)\) \? gLastGoodApi : -1;/.test(tweak) &&
        /for \(int i = 0; i < TI_AUTO_API_COUNT; i\+\+\)/.test(tweak) && /ti_auto_api_order\(i\)/.test(tweak) &&
        !/TI_API_IOHID_LOCAL, TI_API_IOHID_SB, TI_API_SB_ENQUEUE/.test(tweak) &&
        /requestedApi >= 0/.test(tweak) && /ti_api_from_string/.test(tweak) &&
        /gLastGoodApi/.test(tweak) && /attempts/.test(tweak) && /"deliveredToTestView"|deliveredToTestView/.test(tweak));
    check('TouchInject tweak: every remote path is guarded with @try/@catch; no unguarded SpringBoard mutation / no respring or exit',
        (tweak.match(/@try\s*\{/g) || []).length >= 20 && (tweak.match(/@catch\s*\(id /g) || []).length >= 20 &&
        !/exit\(|abort\(|_exit\(/.test(tweak) && !/respring_present|jinsb_respring|respring\(\)/.test(tweak) &&
        !/MSHookFunction/.test(tweak) &&
        /MSHookMessageEx\(appClsLocal, selLocal, \(IMP\)ti_enqueue_hid_hook, &origStub\)/.test(tweak) &&
        /_enqueueHIDEvent:/.test(tweak) && /hook IMP unchanged/.test(tweak));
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
        /out\[@"fingerIndex"\] = @\(ti_finger_index\(fingerId\)\)/.test(tweak) && /out\[@"identity"\] = @\(ti_finger_identity\(fingerId\)\)/.test(tweak) &&
        /out\[@"durationMs"\]/.test(tweak) && /out\[@"sent"\]/.test(tweak) && /out\[@"attempts"\]/.test(tweak));
    check('TouchInject tweak: test view is TouchInjectTestWindow (UIWindow) + TouchInjectTestView (UIView) at Alert + 20, hidden by default, callbacks count taps',
        /@interface TouchInjectTestWindow : UIWindow/.test(tweak) && /@interface TouchInjectTestView : UIView/.test(tweak) &&
        /kTITestWindowLevelOffset = 20\.0/.test(tweak) && /window\.windowLevel = UIWindowLevelAlert \+ kTITestWindowLevelOffset;/.test(tweak) &&
        /window\.hidden = YES;/.test(tweak) && /view\.userInteractionEnabled = YES;/.test(tweak) &&
        /- \(void\)touchesBegan:\(NSSet<UITouch \*> \*\)touches withEvent:\(UIEvent \*\)event/.test(tweak) &&
        /- \(void\)touchesMoved:/.test(tweak) && /- \(void\)touchesEnded:/.test(tweak) &&
        /- \(void\)touchesCancelled:/.test(tweak) && /gState\.testTaps \+= 1/.test(tweak) &&
        /gState\.testTouchesMoved \+= 1/.test(tweak) && /gState\.testTouchesEnded \+= 1/.test(tweak) &&
        /locationInView:nil/.test(tweak) && /preciseLocationInView:nil/.test(tweak) &&
        /pthread_mutex_trylock\(&gLock\) != 0\) return;/.test(tweak) && /TouchInject テスト/.test(tweak));
    check('TouchInject tweak: test view records window-LOCAL touch point + window frame origin (fixes lastPoint mismatch) via ti_window_local_to_natural',
        /ti_window_local_to_natural\(\(TiWindowMode\)mode, rot, nw, nh, frameX, frameY, wx, wy, &nx, &ny, &ux, &uy\)/.test(tweak) &&
        /double sx = frameX \+ wx, sy = frameY \+ wy;/.test(tweak) &&
        /frameX = gState\.testWinFrame\[0\]; frameY = gState\.testWinFrame\[1\];/.test(tweak) &&
        /gState\.lastTestSX = sx; gState\.lastTestSY = sy;/.test(tweak) &&
        /gState\.testWinFrame\[0\] = wf\.origin\.x; gState\.testWinFrame\[1\] = wf\.origin\.y;/.test(tweak) &&
        /gState\.testWinFrame\[2\] = wf\.size\.width; gState\.testWinFrame\[3\] = wf\.size\.height;/.test(tweak) &&
        /gState\.testWinFrameValid = 1;/.test(tweak) &&
        /@"screenX": @\(lsx\), @"screenY": @\(lsy\)/.test(tweak) &&
        /d\[@"windowFrame"\] = @\{@"x": @\(winF\[0\]\)/.test(tweak) &&
        /pthread_mutex_trylock\(&gLock\) != 0\) return;/.test(tweak) && /TouchInject テスト/.test(tweak));
    check('TouchInject tweak UX: test view label shows 受信 N 回 / 最後: ダウン|移動|アップ|キャンセル (x, y) / 待機中（合成タッチ待ち）, testView exposes lastPhaseName, label resets on show',
        /TouchInject テスト\\n受信: 0 回\\n待機中（合成タッチ待ち）/.test(tweak) &&
        /受信: %lld 回\\n最後: %@ \(%\.0f, %\.0f\)/.test(tweak) && /@"ダウン"/.test(tweak) && /@"移動"/.test(tweak) &&
        /@"アップ"/.test(tweak) && /@"キャンセル"/.test(tweak) && /d\[@"lastPhaseName"\] = @\(ti_phase_name\(\(int\)lphase\)\);/.test(tweak) &&
        /ti_test_update_label\(taps, ux, uy, phase\)/.test(tweak));
    check('TouchInject tweak: test_tap / test_tap_at clamp offsets inside the box, tap the exact upright point, wait and report deliveredToTestView + matchedTestPoint + expectedWindowX/Y',
        /ti_test_tap_at_impl\(NSString \*api, double offsetX, double offsetY\)/.test(tweak) &&
        /NSDictionary \*touchinject_test_tap\(NSString \*api\)/.test(tweak) &&
        /NSDictionary \*touchinject_test_tap_at\(NSString \*api, double offsetX, double offsetY\)/.test(tweak) &&
        /if \(!gTestShown\)/.test(tweak) && /ti_test_show\(YES, &err\)/.test(tweak) &&
        /ti_clamp_test_offset\(offsetX, offsetY, bw, bh, 10\.0, &ox, &oy\)/.test(tweak) &&
        /double tx = cx \+ ox, ty = cy \+ oy;/.test(tweak) &&
        /touchinject_tap_ex\(tx, ty, TI_DEFAULT_DURATION_MS, 0, @"upright", api\)/.test(tweak) &&
        /beforeTestTaps/.test(tweak) && /afterTestTaps/.test(tweak) &&
        /out\[@"deliveredToTestView"\] = @\(afterTaps > beforeTaps \? YES : NO\)/.test(tweak) &&
        /out\[@"matchedTestPoint"\] = @\(matched \? YES : NO\)/.test(tweak) &&
        /@"expectedWindowX": @\(expectedWX\), @"expectedWindowY": @\(expectedWY\)/.test(tweak) &&
        /ti_window_local_to_natural/.test(tweak));
    check('TouchInject tweak: test_drag sends down -> interpolated moves (ti_drag_point) -> up with the same api and reports touchesMoved delta / matchedEndPoint',
        /NSDictionary \*touchinject_test_drag\(NSString \*api, double fromDX, double fromDY/.test(tweak) &&
        /ti_clamp_test_offset\(fromDX, fromDY, bw, bh, 10\.0, &fox, &foy\)/.test(tweak) &&
        /ti_clamp_test_offset\(toDX, toDY, bw, bh, 10\.0, &tox, &toy\)/.test(tweak) &&
        /ti_drag_point\(fx, fy, tx, ty, i, steps, &mx, &my\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_DOWN, fx, fy, @"upright", 0, api, NO, NO\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_MOVE, mx, my, @"upright", 0, stepApi, NO, NO\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_UP, tx, ty, @"upright", 0, stepApi, NO, NO\)/.test(tweak) &&
        /out\[@"movedDelta"\] = @\(aMoved - bMoved\)/.test(tweak) &&
        /out\[@"deliveredMoved"\] = @\(aMoved > bMoved \? YES : NO\)/.test(tweak) &&
        /out\[@"deliveredEnded"\] = @\(aEnded > bEnded \? YES : NO\)/.test(tweak) &&
        /out\[@"matchedEndPoint"\] = @\(matchedEnd \? YES : NO\)/.test(tweak) &&
        /out\[@"touchesMoved"\]|gState\.testTouchesMoved \+= 1/.test(tweak));
    check('TouchInject tweak: tap ALWAYS releases after down — emergency cancel/up via ti_tap_emergency_release + ti_phase_needs_release on up failure/exception/attempted down failure',
        /ti_tap_emergency_release\(double x, double y, NSString \*space, int fingerId/.test(tweak) &&
        /ti_tap_emergency_release\(x, y, space, fingerId, &cleanupOk, &cleanupError\)/.test(tweak) &&
        /ti_phase_needs_release\(0, 0, downAttempted \? 1 : 0\)/.test(tweak) &&
        /ti_phase_needs_release\(1, upOk \? 1 : 0, 1\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_CANCEL, x, y, space, fingerId, nil, YES, NO\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_UP, x, y, space, fingerId, nil, NO, NO\)/.test(tweak) &&
        /out\[@"cleanup"\] = cleanup \?: @\{\}/.test(tweak) && /out\[@"cleanupOk"\]/.test(tweak) &&
        /out\[@"released"\] = @\(released \? YES : NO\)/.test(tweak) &&
        /out\[@"residualRisk"\] = @\(released \? NO : YES\)/.test(tweak) &&
        /tap down exception/.test(tweak) && /tap up exception/.test(tweak) &&
        /emergency release ok/.test(tweak) && /emergency release FAILED/.test(tweak));
    check('TouchInject tweak: test_drag releases on move/up failure or exception (emergency cancel/up, released/residualRisk, primaryError)',
        /ti_phase_needs_release\(0, 0, downAttempted \? 1 : 0\)/.test(tweak) &&
        /ti_tap_emergency_release\(tx, ty, @"upright", 0, &cleanupOk, &cleanupError\)/.test(tweak) &&
        /drag move failed|drag up failed|drag exception/.test(tweak) && /drag move failed/.test(tweak) &&
        /drag up failed/.test(tweak) && /drag exception/.test(tweak) &&
        /BOOL released = downOk \? \(upOk \|\| cleanupOk\) : \(!downAttempted \|\| cleanupOk\);/.test(tweak) &&
        /out\[@"downOk"\] = @\(downOk \? YES : NO\)/.test(tweak) && /out\[@"upOk"\] = @\(upOk \? YES : NO\)/.test(tweak) &&
        /out\[@"released"\] = @\(released \? YES : NO\)/.test(tweak) &&
        /out\[@"residualRisk"\] = @\(residualRisk \? YES : NO\)/.test(tweak));
    check('TouchInject tweak: cancel_all is active-only and never sends blind up/cancel events (inactive ids skipped, no events when none active, per-finger cancel + up fallback, state reset, bks rejected)',
        /NSDictionary \*touchinject_cancel_all\(NSString \*api\)/.test(tweak) &&
        /ti_cancel_all_finger_ids\(allIds, TI_MAX_FINGERS\)/.test(tweak) &&
        /active = gState\.fingerActive\[fid\] \? YES : NO;/.test(tweak) &&
        /if \(!active\) \{ skippedInactive\+\+; continue; \}/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_CANCEL, fx, fy, @"upright", fid, api, YES, NO\)/.test(tweak) &&
        /ti_phase_impl\(TI_PHASE_UP, fx, fy, @"upright", fid, api, NO, NO\)/.test(tweak) &&
        /if \(!caOk\) \{/.test(tweak) &&
        /gState\.fingerActive\[fid\] = 0; gState\.fingerDownAt\[fid\] = 0\.0; gState\.fingerHas\[fid\] = 0;/.test(tweak) &&
        /noBlindEvents/.test(tweak) && /cancel_all: active=%d skipped=%d sent=%d errors=%d ok=%d noBlind=1/.test(tweak) &&
        /stateReset/.test(tweak) && /parsed == TI_API_DISABLED/.test(tweak) &&
        /no blind\/all-finger events/.test(tweak) && /if \(activeCount == 0\)|errors == 0/.test(tweak));
    check('TouchInject tweak: Inject/load-time init cleanup calls touchinject_cancel_all(nil), stores initCleanup, resets counters and logs initCleanup',
        /cleanup = touchinject_cancel_all\(nil\);/.test(tweak) && /Release any synthetic finger left down by an earlier session\/crash/.test(tweak) &&
        /gInitCleanup = \[ic copy\];/.test(tweak) && /ic\[@"done"\] = @\(cleanup \? YES : NO\)/.test(tweak) &&
        /gState\.taps = 0; gState\.downs = 0; gState\.moves = 0; gState\.ups = 0;/.test(tweak) &&
        /initCleanup done=%d/.test(tweak) && /\(cleanup \? 1 : 0\)/.test(tweak));
    check('TouchInject tweak: status reports downFingers/maxDownMs/residualDown/residualThresholdMs/initCleanup using ti_finger_is_residual and per-finger downAt',
        /downFingers/.test(tweak) && /ti_finger_is_residual\(downAt, nowSec, TI_RESIDUAL_DOWN_MS\)/.test(tweak) &&
        /maxDownMs/.test(tweak) && /residualDown/.test(tweak) && /residualCount/.test(tweak) &&
        /residualThresholdMs/.test(tweak) && /@"initCleanup"\] = gInitCleanup/.test(tweak) &&
        /downAgeMs/.test(tweak) && /gState\.fingerDownAt\[fingerId\] = now;/.test(tweak) &&
        /gState\.fingerDownAt\[fingerId\] = 0\.0;/.test(tweak) && /gState\.fingerLastPhase\[fingerId\] = phase;/.test(tweak));
    check('TouchInject tweak: never steals key window / no makeKeyWindow/becomeFirstResponder; dead-man hides the test view; stale proxies retired',
        !/makeKeyWindow|makeKeyAndVisible|becomeFirstResponder/.test(tweak) &&
        /rl_when_app_gone\(window, @selector\(setHidden:\), YES\)/.test(tweak) &&
        /ti_test_window_retire/.test(tweak) && /gRetiredProxies/.test(tweak) &&
        /gTestWindowSBpid != g_inj_sbpid/.test(tweak) && /ti_drop_stale_test_window/.test(tweak));
    check('TouchInject tweak: status exposes api/symbols/selectors/orientation/counts/sender/testView/lastError and [touchinject] logs',
        /NSDictionary \*touchinject_status\(void\)/.test(tweak) && /@"availableApis"/.test(tweak) && /@"probe"/.test(tweak) &&
        /@"autoApis"/.test(tweak) && /@"autoOrder"/.test(tweak) && /@"experimentalApis"/.test(tweak) &&
        /@"disabledApis"/.test(tweak) && /@"bks_send"\] = @\{@"available": @NO, @"auto": @NO, @"removed": @YES/.test(tweak) &&
        /@"orientation"/.test(tweak) && /@"senderId"/.test(tweak) && /@"testView"/.test(tweak) &&
        /@"lastError"/.test(tweak) && /@"counts"/.test(tweak) && /@"apis"/.test(tweak) &&
        /\[touchinject\]/.test(tweak) && /rl_log\(@"\[touchinject\] %s sent api=%s/.test(tweak) &&
        /rl_log\(@"\[touchinject\] %s failed/.test(tweak) && /@"logTag"\] = @"\[touchinject\]"/.test(tweak));
    check('TouchInject tweak: status/physical API expose physicalActive, physicalTouchCount, physicalFingerIds, physicalDetect, reservedIds and fingerMap; Script.m touch.physicalActive()/physicalStatus()',
        /@"physicalActive"/.test(tweak) && /@"physicalTouchCount"/.test(tweak) && /@"physicalFingerIds"/.test(tweak) &&
        /@"physicalFingers"/.test(tweak) && /@"physicalDetect"/.test(tweak) && /@"reservedIds"/.test(tweak) &&
        /@"fingerMap"/.test(tweak) && /@"tapspam": @\(TI_FINGER_ID_TAPSPAM\)/.test(tweak) && /@"autoaim": @\(TI_FINGER_ID_AUTOAIM\)/.test(tweak) &&
        /@"dispatch"/.test(tweak) && /@"handIndex"/.test(tweak) && /@"children"/.test(tweak) &&
        /@"lastParentIndex"/.test(tweak) && /@"lastParentIdentity"/.test(tweak) &&
        /ti_phys_monitor_start\(\);/.test(tweak) &&
        /int touchinject_physical_active\(void\)/.test(tweak) && /NSDictionary \*touchinject_physical_status\(void\)/.test(tweak) &&
        /touchinject_physical_active/.test(scriptM) && /touch\[@"physicalActive"\]/.test(scriptM) &&
        /touch\[@"physicalStatus"\]/.test(scriptM) && /touchinject_physical_status/.test(scriptM) &&
        /touchinject_physical_active/.test(scriptM));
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
    check('TouchInject API header declares status/tap/tap_ex/down/move/up/cancel/phase/config/test_view/test_tap/test_tap_at/test_drag and documents bks_send removal',
        /NSDictionary \*touchinject_status\(void\);/.test(apiH) && /NSDictionary \*touchinject_tap\(double x, double y\);/.test(apiH) &&
        /NSDictionary \*touchinject_tap_ex\(double x, double y, double durationMs, int fingerId,/.test(apiH) &&
        /NSDictionary \*touchinject_down\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_move\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_up\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_cancel\(double x, double y, int fingerId\);/.test(apiH) &&
        /NSDictionary \*touchinject_cancel_all\(NSString \* _Nullable api\);/.test(apiH) &&
        /NSDictionary \*touchinject_phase\(NSString \*phase, double x, double y, int fingerId,/.test(apiH) &&
        /NSDictionary \*touchinject_config\(NSDictionary \* _Nullable options\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_view\(BOOL show\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_tap\(NSString \* _Nullable api\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_tap_at\(NSString \* _Nullable api, double offsetX, double offsetY\);/.test(apiH) &&
        /NSDictionary \*touchinject_test_drag\(NSString \* _Nullable api, double fromDX, double fromDY,/.test(apiH) &&
        /kTouchInjectTweakIdentifier/.test(apiH) && /upright logical points/.test(apiH) &&
        /"natural"/.test(apiH) && /"normalized"/.test(apiH) && /"iohid_local"/.test(apiH) && /"iohid_sb"/.test(apiH) &&
        /"sb_enqueue"/.test(apiH) && /REMOVED \/ DISABLED/.test(apiH) && /tries only "iohid_local" -> "iohid_sb"/.test(apiH) &&
        /int touchinject_physical_active\(void\);/.test(apiH) && /NSDictionary \*touchinject_physical_status\(void\);/.test(apiH) &&
        /TapSpam spam finger/.test(apiH) && /physicalActive/.test(apiH));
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
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_test_tap\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_test_tap_at\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_test_drag\(/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_cancel_all\(/.test(tweak) &&
        /__attribute__\(\(used\)\) int touchinject_physical_active\(void\)/.test(tweak) &&
        /__attribute__\(\(used\)\) NSDictionary \*touchinject_physical_status\(void\)/.test(tweak));
    check('TouchInject MCP tool registered (touch_inject) with actions status/tap/down/move/up/cancel/cancel_all/test_show/test_hide/test_tap/test_drag, space/durationMs/id/api/senderId/dx/dy/drag/all args',
        /#import "TouchInject\.h"/.test(mcpM) && /MCPRegisterTool\(@"touch_inject"/.test(mcpM) &&
        /MCPToolTouchInject/.test(mcpM) && /touchinject_status\(\)/.test(mcpM) &&
        /touchinject_tap_ex\(x, y, duration, finger, space, api\)/.test(mcpM) &&
        /touchinject_phase\(action, x, y, finger, space, api\)/.test(mcpM) &&
        /touchinject_phase\(@"cancel", NAN, NAN, finger, space, api\)/.test(mcpM) &&
        /touchinject_test_view\(YES\)/.test(mcpM) && /touchinject_test_view\(NO\)/.test(mcpM) &&
        /touchinject_test_tap\(api\)/.test(mcpM) && /touchinject_config\(/.test(mcpM) &&
        /touchinject_cancel_all\(api\)/.test(mcpM) && /hasIdArg/.test(mcpM) && /MCPBoolArg\(arguments, @"all", NO\)/.test(mcpM) &&
        /cancel_all/.test(mcpM) && /@"all"/.test(mcpM) && /downFingers/.test(mcpM) && /residualDown/.test(mcpM) && /initCleanup/.test(mcpM) &&
        /always sends up\/cancel cleanup on error/.test(mcpM) && /always releases on failure/.test(mcpM) &&
        /touchinject_test_tap_at\(api, dx, dy\)/.test(mcpM) && /touchinject_test_drag\(api, fromDx, fromDy, toDx, toDy, dragSteps, stepMs\)/.test(mcpM) &&
        /@"dx"/.test(mcpM) && /@"dy"/.test(mcpM) && /@"fromDx"/.test(mcpM) && /@"toDx"/.test(mcpM) && /@"steps"/.test(mcpM) && /@"stepMs"/.test(mcpM) &&
        /test_drag/.test(mcpM) && /matchedTestPoint/.test(mcpM) && /movedDelta/.test(mcpM) &&
        /@"durationMs"/.test(mcpM) && /@"space"/.test(mcpM) && /@"api"/.test(mcpM) && /@"senderId"/.test(mcpM) &&
        /@"touch_inject": touchinject_status\(\)/.test(mcpM) && /d\[@"touch_inject"\]/.test(mcpM) &&
        /MCPRegisterTool\(@"touchguard"/.test(mcpM) && /MCPRegisterTool\(@"touch_inject"/.test(mcpM));
    check('TouchInject MCP config exposes handIndex/handIdentity/includeActive for physical+synthetic multi-touch A/B tests',
        /touchConfigOpts\[@"handIndex"\]/.test(mcpM) && /touchConfigOpts\[@"handIdentity"\]/.test(mcpM) &&
        /touchConfigOpts\[@"includeActive"\]/.test(mcpM) && /MCPIntegerArg\(arguments, @"handIndex", 99\)/.test(mcpM) &&
        /MCPIntegerArg\(arguments, @"handIdentity", 0x100\)/.test(mcpM) &&
        /MCPBoolArg\(arguments, @"includeActive", YES\)/.test(mcpM) &&
        /@"handIndex"/.test(mcpM) && /@"handIdentity"/.test(mcpM) && /@"includeActive"/.test(mcpM) &&
        /touchinject_config\(touchConfigOpts\)/.test(mcpM));
    check('TouchInject MCP rejects api bks_send immediately (no tweak call) and auto description lists only iohid_local -> iohid_sb',
        /apiLower.*bks_send/.test(mcpM) && /api bks_send is disabled/.test(mcpM) &&
        /nothing was sent\. Use iohid_local or iohid_sb \(auto\)/.test(mcpM) &&
        /ONLY iohid_local -> iohid_sb/.test(mcpM) && !/tries iohid_local -> iohid_sb -> sb_enqueue -> bks_send/.test(mcpM));
    check('TouchInject MCP UX: cancel/cancel_all descriptions match active-only implementation (no stale "ALL synthetic fingers 0..7"), config A/B defaults (handIndex 99 / handIdentity 0x100 / includeActive true) documented, test_show label hints',
        !/releases ALL synthetic fingers 0\.\.7/.test(mcpM) && !/forces cancel of all synthetic fingers 0\.\.7/.test(mcpM) &&
        /cancels ONLY currently active synthetic fingers/.test(mcpM) && /never physical fingers, no blind events for inactive ids/.test(mcpM) &&
        /A\/B defaults: handIndex 99, handIdentity 0x100, includeActive true/.test(mcpM) &&
        /受信 count and last phase\/point/.test(mcpM));
    check('TouchInject tweak is on by default at Inject (TweakRT kTweaksOnByDefault) while TouchGuard stays listed',
        /kTweaksOnByDefault = @" 2nd NetHUD MilkyWay TouchGuard TouchInject TapSpam ";/.test(tweakRT));
    check('TouchInject project wiring: sources live in the synchronized jinsb folder (no pbxproj edits needed)',
        /PBXFileSystemSynchronizedRootGroup/.test(pbx) && /path = "jinsb";/.test(pbx) &&
        fs.existsSync(path.join(root, 'jinsb/TouchInject.h')) && fs.existsSync(path.join(root, 'jinsb/TouchInjectCore.h')) &&
        fs.existsSync(path.join(root, 'jinsb/TouchInjectCore.c')) && fs.existsSync(path.join(root, 'tweak_sources/TouchInject/TouchInject.m')));
    check('TouchInject CI workflow: builds tweak assembly, packs/upload artifact, checks symbols, paths-ignore/docs, release notes',
        /tools\/add_tweak\.sh tweak_sources\/TouchInject TouchInject/.test(workflow) &&
        /jinsb\/Tweaks\/TouchInject/.test(workflow) && /TouchInject\/\*/.test(workflow) &&
        /_touchinject_status _touchinject_tap _touchinject_tap_ex _touchinject_down _touchinject_move _touchinject_up _touchinject_cancel _touchinject_cancel_all _touchinject_phase _touchinject_test_view _touchinject_test_tap _touchinject_test_tap_at _touchinject_test_drag _ti_convert_point _ti_pack_finger_frame _ti_pack_parent_frame/.test(workflow) &&
        /_touchinject_physical_active _touchinject_physical_status _ti_finger_index _ti_finger_identity _ti_finger_role_name _ti_physical_init _ti_physical_update _ti_physical_active _ti_physical_count _ti_physical_snapshot/.test(workflow) &&
        /'TOUCHINJECT\.md'/.test(workflow) && /TouchInject safety: bks_send REMOVED/.test(workflowNotes) &&
        /bks_send REMOVED/.test(workflowNotes) && /auto = iohid_local -> iohid_sb only/.test(workflowNotes) &&
        /cancel-all cleanup/.test(workflowNotes) && /cancel\/cancel_all/.test(workflowNotes) &&
        /tools\/add_tweak\.sh tweak_sources\/TouchGuard TouchGuard/.test(workflow));
    check('TOUCHINJECT.md report covers safe APIs (bks_send removal reason), MCP usage, coordinate systems/test view fix, device test steps (Breaker), limitations and CI results',
        docs.length > 4000 &&
        /touch_inject/.test(docs) && /iohid_local/.test(docs) && /iohid_sb/.test(docs) &&
        /sb_enqueue/.test(docs) && /bks_send/.test(docs) && /REMOVED|削除|無効化/.test(docs) &&
        /cancel_all/.test(docs) && /downFingers/.test(docs) && /residualDown/.test(docs) && /initCleanup/.test(docs) &&
        /MilkyWay/.test(docs) && /長押し/.test(docs) && /残留/.test(docs) &&
        /起動時クリーンアップ|Inject.*クリーンアップ|ロード\/Inject/.test(docs) &&
        /test_drag/.test(docs) && /test_tap/.test(docs) && /matchedTestPoint|matchedEndPoint/.test(docs) &&
        /touchesMoved/.test(docs) && /window.frame|ウィンドウ.*origin|window-local|ウィンドウローカル/.test(docs) &&
        /never chosen by|auto.*iohid_local.*iohid_sb|2 候補/.test(docs) &&
        /upright/.test(docs) && /natural/.test(docs) && /normalized/.test(docs) &&
        /test_show/.test(docs) && /test_tap/.test(docs) && /deliveredToTestView/.test(docs) &&
        /\[touchinject\]/.test(docs) && /Breaker/.test(docs) && /senderId/.test(docs) &&
        /実機|iPad13,4|iPhone 17/.test(docs) && /TapSpam|AutoAim/.test(docs) &&
        /reservedIds|fingerMap/.test(docs) && /physicalActive/.test(docs) && /physicalFingerIds/.test(docs) &&
        /physicalDetect/.test(docs) && /_enqueueHIDEvent/.test(docs) && /TapSpam splash|TapSpam spam|TapSpam 連打|TapSpam/.test(docs) &&
        /AutoAim/.test(docs) && /SHA256|SHA-256/.test(docs) && /CI|ビルド結果/.test(docs));
    check('TOUCHINJECT.md documents physical detection fixes (SetMatching/CreateSimpleClient, SpringBoard IOHIDServiceClientCopyEvent poll, servicePoll diagnostics, iPhone17 iOS27.2.1 verification steps)',
        /SetMatching/.test(docs) && /CreateSimpleClient/.test(docs) && /IOHIDServiceClientCopyEvent/.test(docs) &&
        /servicePoll/.test(docs) && /CopyServices/.test(docs) && /iPhone17|iOS27\.2\.1/.test(docs) &&
        /physicalActive %d -> %d|physical service poll ready|physical monitor start/.test(docs));
    check('TOUCHINJECT.md documents physical+synthetic multi-touch fix (hand 99/0x100 collection separation, active-finger snapshot children, config A/B tests, dispatch diagnostics, Breaker steps)',
        /2\.4 物理指 \+ 合成 finger の同時マルチタッチ修正/.test(docs) &&
        /handIndex=99/.test(docs) && /handIdentity=0x100/.test(docs) && /includeActive/.test(docs) &&
        /TiDispatchPlan/.test(docs) && /children/.test(docs) && /0x8000000817319372/.test(docs) &&
        /yaw -0\.14/.test(docs) && /dispatch\.last/.test(docs) && /physical parent \(servicePoll\)/.test(docs));
    check('TOUCHINJECT.md documents up/cancel physical isolation + active-only cancel_all (up mask Touch(2), parent Range/Touch=1, no blind 0..7 events, noBlindEvents/skippedInactive, Script scope owned, AutoAim/TapSpam per-finger only, Breaker tests)',
        /2\.4\.5 合成 up\/cancel の物理タッチ非干渉と cancel-all 廃止/.test(docs) &&
        /TI_DIGITIZER_EVENT_TOUCH \(0x02\)/.test(docs) && /parentRange=1/.test(docs) &&
        /noBlindEvents/.test(docs) && /skippedInactive/.test(docs) && /scope:"owned"/.test(docs) &&
        /Never use an all-finger cancel|all-finger cancel fallback/.test(docs) &&
        /down→（move なし）→up/.test(docs) && /cancel_all: active=%d skipped=%d sent=%d errors=%d ok=%d noBlind=1/.test(docs));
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
            /_touchinject_cancel/.test(asm) && /_touchinject_cancel_all/.test(asm) && /_touchinject_phase/.test(asm) && /_touchinject_config/.test(asm) &&
            /_touchinject_test_view/.test(asm) && /_touchinject_test_tap/.test(asm) &&
            /_touchinject_test_tap_at/.test(asm) && /_touchinject_test_drag/.test(asm) &&
            /_ti_convert_point/.test(asm) && /_ti_pack_finger_frame/.test(asm) && /_ti_pack_parent_frame/.test(asm) &&
            /_ti_finger_is_residual/.test(asm) && /_ti_cancel_all_finger_ids/.test(asm) && /_ti_phase_needs_release/.test(asm) &&
            /_touchinject_physical_active/.test(asm) && /_touchinject_physical_status/.test(asm) &&
            /_ti_finger_index/.test(asm) && /_ti_finger_identity/.test(asm) && /_ti_finger_role_name/.test(asm) &&
            /_ti_physical_update/.test(asm) && /_ti_physical_active/.test(asm) && /_ti_physical_count/.test(asm) && /_ti_physical_snapshot/.test(asm) &&
            /IOHIDEventSystemClientRegisterEventCallback/.test(asm) && /IOHIDEventSystemClientScheduleWithRunLoop/.test(asm) &&
            /IOHIDEventGetChildren/.test(asm) &&
            /IOHIDEventSystemClientCreateSimpleClient/.test(asm) && /IOHIDEventSystemClientSetMatching/.test(asm) &&
            /IOHIDEventSystemClientCopyServices/.test(asm) && /IOHIDServiceClientConformsTo/.test(asm) &&
            /IOHIDServiceClientGetRegistryID/.test(asm) && /IOHIDServiceClientCopyEvent/.test(asm) &&
            /PrimaryUsagePage/.test(asm) && /IOHIDEventGetSenderID/.test(asm) &&
            /hand=%u\/0x%x children=%d activeAfter=%d/.test(asm) &&
            /physical parent \(%s\): type=%d index=%d identity=%d mask=0x%x range=%d touch=%d children=%d/.test(asm) &&
            /handIndex/.test(asm) && /handIdentity/.test(asm) && /includeActive/.test(asm) &&
            /IOHIDEventCreateDigitizerFingerEvent/.test(asm) && /IOHIDEventSystemClientDispatchEvent/.test(asm) &&
            /AppleMultitouchDevice/.test(asm) && /_enqueueHIDEvent:/.test(asm) &&
            !/BackBoardServices/.test(asm) && !/_ti_attempt_bks_send/.test(asm) && !/_ti_sb_sym.*BKSHID/.test(asm) &&
            /_ti_window_local_to_natural/.test(asm) && /_ti_clamp_test_offset/.test(asm) && /_ti_drag_point/.test(asm) &&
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
