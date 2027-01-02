#!/usr/bin/env node
// Host-side tests for the KnivesESP cooperative scheduler (orchestrator): priority ordering, interval/deadline,
// cooperative slicing/cursors, per-tick read cap, failure isolation/backoff/timeout, lag watchdog shedding and
// recovery, AutoAim-lock priority, snapshot atomicity and single-stringify scene publishing. No device needed.
'use strict';
const vm = require('vm');

function makeSandbox(opts) {
    opts = opts || {};
    const clock = { now: 10000000 };
    function FakeDate(...a) { return a.length ? new Date(...a) : new Date(clock.now); }
    FakeDate.now = () => clock.now; FakeDate.parse = Date.parse; FakeDate.UTC = Date.UTC; FakeDate.prototype = Date.prototype;
    const draws = [], evals = [], logs = [];
    let tickFn = null;
    const overlay = {
        _shown: false, _webview: !!opts.webview, _drawFail: 0,
        show() { this._shown = true; return true; }, hide() { this._shown = false; }, reset() { this._shown = false; }, shown() { return this._shown; },
        orientation() { return { rotation: 90, source: 'device', deviceOrientation: 3, statusBarOrientation: 4, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402, maximumFramesPerSecond: 120 }; },
        title() { return 'rdy=1;fps=59.8;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
        draw(scene) { if (this._drawFail > 0) { this._drawFail--; return false; } draws.push(typeof scene === 'string' ? JSON.parse(scene) : scene); return true; },
        eval(js) { evals.push(String(js)); return true; },
        status() { return this._webview ? { shown: this._shown, renderer: 'webview', mode: 'webview', sendEngine: 'eval' } : { shown: this._shown }; },
    };
    let sceneStringifyCalls = 0;
    const J = {
        parse: JSON.parse,
        stringify: function (v) { if (v && typeof v === 'object' && Array.isArray(v.ops)) sceneStringifyCalls++; return JSON.stringify(v); }
    };
    const prefValues = opts.prefs || {};
    const sandbox = {
        console, Date: FakeDate, Math, JSON: opts.countStringify ? J : JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp,
        parseInt, parseFloat, isFinite, isNaN,
        pref: (k) => (Object.prototype.hasOwnProperty.call(prefValues, k) ? prefValues[k] : undefined),
        every: (sec, fn) => { tickFn = fn; sandbox._everySec = sec; return () => { tickFn = null; }; },
        onPrefs: (fn) => { sandbox._onPrefs = fn; }, onSwitch: (fn) => { sandbox._onSwitch = fn; },
        log: (...a) => { logs.push(a.join(' ')); },
        overlay,
        mem: {
            engineReady() { return false; }, attachedPid() { return 0; }, attachedName() { return ''; }, pid() { return 0; }, module() { return null; },
            status() { return { engineReady: false }; }, u8() { return null; }, u16() { return null; }, u32() { return null; }, s32() { return null; },
            u64() { return null; }, s64() { return null; }, f32() { return null; }, f64() { return null; }, vec3f() { return null; },
            readHex() { return null; }, readBytes() { return null; }, readCString() { return null; },
        },
    };
    sandbox.globalThis = sandbox;
    vm.createContext(sandbox);
    vm.runInContext(opts.tweakCode, sandbox, { filename: 'tweak.js' });
    vm.runInContext('globalThis.__schedRead1 = function () { u64(0x2000); };', sandbox);
    return {
        sandbox, clock, overlay, draws, evals, logs,
        tick: (advance) => { if (advance) clock.now += advance; if (tickFn) tickFn(); },
        status: () => sandbox.espStatus(),
        sched: () => sandbox.espScheduler.status(),
        run: (code) => vm.runInContext(code, sandbox),
        sceneStringifyCalls: () => sceneStringifyCalls,
        read1: () => { vm.runInContext('__schedRead1();', sandbox); },
    };
}

function runSchedulerTests(tweakCode, check) {
    // 1. Task registry shape: P0-P3 tasks exist with priority/budget/deadline/sliceable metadata and stats fields.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        S.tick(16);
        const st = S.status(), sc = st.scheduler;
        const names = Object.keys(sc.tasks);
        const required = ['p0.frame', 'p0.target_camera', 'p0.space_self', 'p0.autoaim', 'p1.touch', 'p1.entities', 'p1.aim_refresh',
            'p2.props', 'p2.visuals', 'p2.aim_config', 'p2.ui_probe', 'p2.weapon_speed', 'p2.render_probe',
            'p3.py_resolve', 'p3.candidates', 'p3.recovery', 'p3.diag', 'p0.scene', 'p0.publish', 'p0.stats'];
        const missing = required.filter((n) => !sc.tasks[n]);
        const statFields = ['priority', 'intervalMs', 'runs', 'avgMs', 'maxMs', 'lastMs', 'budgetHits', 'deferred', 'skipped', 'errors', 'backoffUntil', 'lastRunAgeMs', 'sliceCursor'];
        const badFields = [];
        for (const n of required) {
            const t = sc.tasks[n];
            if (!t) continue;
            for (const f of statFields) if (!(f in t)) badFields.push(n + '.' + f);
        }
        check('scheduler: all P0/P1/P2/P3 tasks are registered with priority/interval/budget/deadline/sliceable metadata',
            missing.length === 0 &&
            sc.tasks['p0.target_camera'].priority === 0 && sc.tasks['p0.autoaim'].priority === 0 && sc.tasks['p0.scene'].priority === 0 && sc.tasks['p0.publish'].priority === 0 &&
            sc.tasks['p1.entities'].priority === 1 && sc.tasks['p2.props'].priority === 2 && sc.tasks['p2.visuals'].priority === 2 && sc.tasks['p3.candidates'].priority === 3 && sc.tasks['p3.recovery'].priority === 3 &&
            sc.tasks['p1.entities'].sliceable === true && sc.tasks['p2.visuals'].sliceable === true && sc.tasks['p3.candidates'].sliceable === true &&
            sc.tasks['p3.candidates'].maxReads > 0 && sc.tasks['p2.props'].deadlineMs > 0 && badFields.length === 0,
            JSON.stringify({ missing, badFields: badFields.slice(0, 5) }));
        check('scheduler: espStatus().scheduler exposes per-tick P0-P3 time/read breakdown, shedding, watchdog and diag.scheduler summary, leaving loop/diag/render/autoAim intact',
            sc.tick.readsP0 >= 0 && sc.tick.readsP1 >= 0 && sc.tick.readsP2 >= 0 && sc.tick.readsP3 >= 0 &&
            sc.tick.readsP0 + sc.tick.readsP1 + sc.tick.readsP2 + sc.tick.readsP3 === st.diag.readCalls &&
            typeof sc.tick.msP0 === 'number' && typeof sc.tick.msP1 === 'number' && typeof sc.tick.msP2 === 'number' && typeof sc.tick.msP3 === 'number' &&
            sc.shedding && typeof sc.shedding.level === 'number' && sc.watchdog && typeof sc.watchdog.periodMs === 'number' &&
            st.diag.scheduler && st.diag.scheduler.level === sc.shedding.level && st.diag.scheduler.msP0 === sc.tick.msP0 &&
            typeof st.loop.fps === 'number' && typeof st.diag.readCalls === 'number' && typeof st.render.targetFps === 'number' && st.autoAim && st.autoAim.enabled === false &&
            sc.tasks['p0.scene'].runs === 1 && sc.tasks['p0.publish'].runs === 1 && sc.tasks['p0.stats'].runs === 1 && sc.tasks['p2.render_probe'].runs === 1,
            JSON.stringify({ tick: sc.tick, shed: sc.shedding, missing }));
    }

    // 2. Priority ordering (P1 -> P2 -> P3), deadline ordering within a priority, pending tasks first.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        const order = [];
        S.sandbox.espScheduler.defineTask({ name: 't.p3.a', priority: 3, intervalMs: 0, run: () => { order.push('p3'); return true; } });
        S.sandbox.espScheduler.defineTask({ name: 't.p2.late', priority: 2, intervalMs: 0, deadlineMs: 500, run: () => { order.push('p2late'); return true; } });
        S.sandbox.espScheduler.defineTask({ name: 't.p1.a', priority: 1, intervalMs: 0, run: () => { order.push('p1'); return true; } });
        // Default order (P1 then P2 then P3) and deadline (early before late even though defined later).
        S.sandbox.espScheduler.defineTask({ name: 't.p2.early', priority: 2, intervalMs: 0, deadlineMs: 50, run: () => { order.push('p2early'); return true; } });
        S.tick(16);
        check('scheduler: pump runs P1 before P2 before P3 and orders same-priority tasks by earliest deadline',
            order.indexOf('p1') >= 0 && order.indexOf('p1') < order.indexOf('p2early') && order.indexOf('p2early') < order.indexOf('p2late') &&
            order.indexOf('p2late') < order.indexOf('p3'),
            order.join(','));
        // Pending slice resumes before non-pending tasks of the same priority.
        order.length = 0;
        let yielded = false;
        S.sandbox.espScheduler.defineTask({ name: 't.p2.slice', priority: 2, intervalMs: 0, deadlineMs: 999, sliceable: true, run: (now, ctx) => {
            if (!yielded) { yielded = true; order.push('slice-yield'); ctx.setCursor('c1'); return S.sandbox.espScheduler.continueToken; }
            order.push('slice-done'); return true;
        } });
        // First tick with the slice task: it yields once, becomes pending.
        order.length = 0; S.tick(16);
        const afterYield = order.slice();
        order.length = 0; S.tick(16);
        check('scheduler: a sliced task (yield/continue) becomes pending and is dispatched first within its priority on the next tick',
            afterYield.indexOf('slice-yield') >= 0 && order.indexOf('slice-done') >= 0 && order.indexOf('slice-done') < order.indexOf('p2early') && order.indexOf('p1') < order.indexOf('slice-done'),
            JSON.stringify({ afterYield, next: order }));
    }

    // 3. Interval scheduling and lastRunAgeMs.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        let n = 0;
        S.sandbox.espScheduler.defineTask({ name: 't.p2.interval', priority: 2, intervalMs: 100, run: () => { n++; return true; } });
        S.tick(0);          // t0: first run
        S.tick(50);         // t0+50: not due
        const n50 = n;
        S.tick(50);         // t0+100: due
        const st = S.status();
        const t = st.scheduler.tasks['t.p2.interval'];
        check('scheduler: intervalMs throttles tasks (runs at 0/100ms, skipped at 50ms) and reports intervalMs/lastRunAgeMs',
            n === 2 && n50 === 1 && t.intervalMs === 100 && t.effectiveIntervalMs === 100 && t.runs === 2 && t.lastRunAgeMs === 0 &&
            st.scheduler.tasks['t.p2.interval'].completed === 2,
            JSON.stringify({ n, n50, runs: t.runs, lastRunAgeMs: t.lastRunAgeMs }));
    }

    // 4. Cooperative slicing (ms budget) + cursor persistence + resume next tick.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        let cursorItems = 0, seenOrder = [];
        S.sandbox.espSetConfig({ schedTotalReads: 4000, schedP0ReserveReads: 200, schedP1Reads: 100, schedP2Reads: 200, schedP3Reads: 1200 });
        S.sandbox.espScheduler.defineTask({ name: 't.p3.sliced', priority: 3, intervalMs: 0, budgetMs: 4, maxReads: 500, sliceable: true, run: (now, ctx) => {
            while (cursorItems < 60) {
                const idx = cursorItems;
                seenOrder.push(idx);
                cursorItems++;
                S.read1();                                   // 1 counted read
                S.clock.now += 0.3;                          // simulate 0.3 ms read latency
                ctx.setCursor('idx=' + cursorItems);
                if (ctx.shouldYield()) { ctx.yield('budget'); return S.sandbox.espScheduler.continueToken; }
            }
            ctx.setCursor(null);
            return true;
        } });
        S.tick(1);
        const s1 = S.status();
        const t1 = s1.scheduler.tasks['t.p3.sliced'];
        const pending1 = t1.pending, cursor1 = t1.sliceCursor, hits1 = t1.budgetHits, cursorItemsAt1 = cursorItems, lastMs1 = t1.lastMs, reads1 = t1.lastReads;
        S.tick(1);
        const s2 = S.status(); const t2 = s2.scheduler.tasks['t.p3.sliced'];
        check('scheduler: sliceable P3 task yields when its slice ms budget is spent, saves sliceCursor, and resumes from the cursor next tick',
            pending1 === true && cursor1 === 'idx=' + cursorItemsAt1 && cursorItemsAt1 > 0 && cursorItemsAt1 < 60 && hits1 >= 1 &&
            lastMs1 <= 4 + 1.5 && s1.diag.readCalls <= 4000 && reads1 > 0,
            JSON.stringify({ pending1, cursor1, cursorItemsAt1, hits1, lastMs: lastMs1, reads: reads1 }));
        // Run until complete without duplicates/gaps.
        let guard = 0;
        while (S.status().scheduler.tasks['t.p3.sliced'].pending && guard++ < 40) S.tick(1);
        const s3 = S.status(); const t3 = s3.scheduler.tasks['t.p3.sliced'];
        let contiguous = seenOrder.length === 60;
        for (let i = 0; i < seenOrder.length; i++) if (seenOrder[i] !== i) contiguous = false;
        check('scheduler: resumed slices complete the task exactly once per item (no gaps/duplicates) with budgetHits/slices diagnostics',
            contiguous && t3.pending === false && t3.completed === 1 && t3.budgetHits >= 2 && t3.sliceCursor === null && t3.runs === t3.slices && t3.runs >= 3,
            JSON.stringify({ len: seenOrder.length, completed: t3.completed, budgetHits: t3.budgetHits, runs: t3.runs, cursor: t3.sliceCursor }));
    }

    // 5. Per-tick read cap: hard cap + slice yields + next-tick continuation, per-priority read accounting.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        S.sandbox.espSetConfig({ schedTotalReads: 320, schedP0ReserveReads: 100, schedP1Reads: 40, schedP2Reads: 60, schedP3Reads: 40, schedHardMargin: 32 });
        let done = 0, lateRuns = 0;
        S.sandbox.espScheduler.defineTask({ name: 't.p3.hog', priority: 3, intervalMs: 0, deadlineMs: 1, budgetMs: 50, maxReads: 1000, sliceable: true, run: (now, ctx) => {
            while (done < 500) {
                S.read1(); done++;
                ctx.setCursor('n=' + done);
                if (ctx.step()) { ctx.yield('budget'); return S.sandbox.espScheduler.continueToken; }
            }
            return true;
        } });
        // Same-priority task with a deadline behind the greedy hog: starved by the priority read budget -> deferred/skipped + deadlineMisses.
        S.sandbox.espScheduler.defineTask({ name: 't.p3.late', priority: 3, intervalMs: 0, deadlineMs: 5, run: () => { lateRuns++; return true; } });
        let maxTickReads = 0, maxTaskReads = 0, anyCapHit = false, allWithin = true, sumOk = true, p3ReadsSeen = 0, midPending = false;
        for (let i = 0; i < 12; i++) {
            S.tick(5);
            const st = S.status();
            maxTickReads = Math.max(maxTickReads, st.diag.readCalls);
            maxTaskReads = Math.max(maxTaskReads, st.scheduler.tasks['t.p3.hog'].lastReads);
            if (st.scheduler.tasks['t.p3.hog'].pending) midPending = true;
            if (st.scheduler.tick.capHit) anyCapHit = true;
            if (st.diag.readCalls > 320) allWithin = false;
            if (st.diag.readCalls !== st.scheduler.tick.readsP0 + st.scheduler.tick.readsP1 + st.scheduler.tick.readsP2 + st.scheduler.tick.readsP3) sumOk = false;
            if (st.scheduler.tick.readsP3 > p3ReadsSeen) p3ReadsSeen = st.scheduler.tick.readsP3;
        }
        const st = S.status();
        const lateSt = st.scheduler.tasks['t.p3.late'];
        check('scheduler: 1-tick read cap holds every tick (diag.readCalls <= schedTotalReads), per-priority reads sum to it, and the heavy task is sliced/resumed across ticks',
            allWithin && sumOk && maxTickReads <= 320 && maxTickReads > 0 && maxTaskReads <= 220 && st.scheduler.tasks['t.p3.hog'].budgetHits >= 2 &&
            st.scheduler.tasks['t.p3.hog'].runs >= 3 && p3ReadsSeen > 0 && midPending && lateSt.deferred >= 1 && lateSt.skipped >= 1 && lateSt.deadlineMisses >= 1 && lateRuns === 0 &&
            JSON.stringify({ maxTickReads, maxTaskReads, runs: st.scheduler.tasks['t.p3.hog'].runs, hits: st.scheduler.tasks['t.p3.hog'].budgetHits, capHit: anyCapHit, within: allWithin, sumOk, lateSt, lateRuns }));
        let guard = 0;
        while ((S.status().scheduler.tasks['t.p3.hog'].completed < 1) && guard++ < 30) S.tick(5);
        const st2 = S.status();
        check('scheduler: capped heavy task eventually completes all 500 reads across slices without losing the cursor; starved deadline task then runs',
            done === 500 && st2.scheduler.tasks['t.p3.hog'].completed >= 1 && st2.scheduler.tasks['t.p3.hog'].budgetHits >= 2 &&
            lateRuns >= 1 && st2.scheduler.tasks['t.p3.late'].completed >= 1 && st2.scheduler.tasks['t.p3.late'].deadlineMisses >= 1,
            JSON.stringify({ done, completed: st2.scheduler.tasks['t.p3.hog'].completed, lateRuns, late: st2.scheduler.tasks['t.p3.late'] }));
        // Hard cap (totalReads - p0PostReserve - hardMargin) binds even when the P3 budget is larger and P0 already spent reads.
        const SH = makeSandbox({ tweakCode, prefs: { demo: true } });
        SH.sandbox.espSetConfig({ schedTotalReads: 200, schedP0ReserveReads: 24, schedP1Reads: 0, schedP2Reads: 0, schedP3Reads: 200, schedHardMargin: 32 });
        let p0Reads = 0, hog = 0;
        SH.sandbox.espScheduler.defineTask({ name: 't.p0.reader', priority: 0, phase: 'pre', intervalMs: 0, maxReads: 60, run: () => { for (let i = 0; i < 30; i++) { SH.read1(); p0Reads++; } return true; } });
        SH.sandbox.espScheduler.defineTask({ name: 't.p3.hog', priority: 3, intervalMs: 0, budgetMs: 50, maxReads: 1000, sliceable: true, run: (now, ctx) => {
            while (hog < 500) {
                SH.read1(); hog++;
                ctx.setCursor('h=' + hog);
                if (ctx.step()) { ctx.yield('budget'); return SH.sandbox.espScheduler.continueToken; }
            }
            return true;
        } });
        SH.tick(10);
        const sh1 = SH.status();
        const shHog = sh1.scheduler.tasks['t.p3.hog'];
        check('scheduler: hard per-tick read cap (total - p0PostReserve - margin) bounds a greedy P3 task even when its priority budget is larger and P0 already spent reads',
            sh1.diag.readCalls <= 200 && sh1.diag.readCalls === p0Reads + hog + sh1.scheduler.tick.readsP1 + sh1.scheduler.tick.readsP2 && p0Reads === 30 &&
            hog <= 114 && shHog.pending === true && shHog.budgetHits >= 1 && sh1.scheduler.tick.capHit === true && sh1.scheduler.readCap.hardCapHit === true,
            JSON.stringify({ reads: sh1.diag.readCalls, p0Reads, hog, tick: sh1.scheduler.tick, budgets: sh1.scheduler.budgets }));
    }

    // 6. Failure isolation: exception -> backoff -> exponential backoff -> disable -> cooldown re-enable; siblings/P0 keep running.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        let boomRuns = 0, okRuns = 0, p1Runs = 0, p0SceneRuns0 = 0;
        S.sandbox.espScheduler.defineTask({ name: 't.p2.boom', priority: 2, intervalMs: 0, maxErrors: 3, backoffMs: 50, backoffMaxMs: 200, errorDisableMs: 500,
            run: () => { boomRuns++; throw new Error('boom-test'); } });
        S.sandbox.espScheduler.defineTask({ name: 't.p2.ok', priority: 2, intervalMs: 0, run: () => { okRuns++; return true; } });
        S.sandbox.espScheduler.defineTask({ name: 't.p1.ok', priority: 1, intervalMs: 0, run: () => { p1Runs++; return true; } });
        S.tick(0);
        let st = S.status();
        let b = st.scheduler.tasks['t.p2.boom'];
        const firstErr = { errors: b.errors, backoffUntil: b.backoffUntil, lastError: b.lastError, okRuns, p1Runs, sceneRuns: st.scheduler.tasks['p0.scene'].runs };
        S.tick(20);   // within 50 ms backoff -> skipped
        st = S.status(); b = st.scheduler.tasks['t.p2.boom'];
        const duringBackoff = { runs: b.runs, skipped: b.skipped, okRuns, p1Runs };
        S.tick(40);   // t=60 > 50 -> runs again, errors=2, backoff 100
        st = S.status(); b = st.scheduler.tasks['t.p2.boom'];
        const second = { errors: b.errors, backoff: b.backoffUntil - S.clock.now, runs: b.runs, okRuns };
        S.tick(110);  // t=170 -> errors=3 -> disabled
        st = S.status(); b = st.scheduler.tasks['t.p2.boom'];
        const third = { errors: b.errors, disabled: b.disabled, disabledReason: b.disabledReason, runs: b.runs };
        S.tick(20);
        st = S.status(); b = st.scheduler.tasks['t.p2.boom'];
        const disabledStill = { runs: b.runs, skipped: b.skipped, okGrowth: okRuns };
        S.tick(600);  // after errorDisableMs=500 -> re-enabled and runs again (errors=4 -> back off again, not silently dead)
        st = S.status(); b = st.scheduler.tasks['t.p2.boom'];
        check('scheduler: a throwing task is isolated, backs off exponentially, disables after maxErrors, and retries after cooldown while sibling/P0 tasks keep running',
            firstErr.errors === 1 && firstErr.lastError.indexOf('boom-test') >= 0 && firstErr.backoffUntil > 0 &&
            duringBackoff.runs === 1 && duringBackoff.skipped >= 1 && duringBackoff.okRuns === 2 && duringBackoff.p1Runs === 2 &&
            second.errors === 2 && second.backoff > 50 && second.runs === 2 && second.okRuns === 3 &&
            third.errors === 3 && third.disabled === true && third.disabledReason.indexOf('errors=3') >= 0 &&
            disabledStill.runs === third.runs && b.runs > third.runs && firstErr.sceneRuns === 1 &&
            st.scheduler.tasks['p0.scene'].runs === 6 && st.scheduler.tasks['p0.publish'].runs === 6 &&
            st.scheduler.tasks['p0.target_camera'].runs === 6 && okRuns >= 6 && p1Runs === 6 && st.autoAim && st.autoAim.enabled === false,
            JSON.stringify({ firstErr, duringBackoff, second, third, disabledStill, after: { runs: b.runs, errors: b.errors, disabled: b.disabled }, okRuns, p1Runs }));
        // Uncooperative task overrunning its ms budget -> timeout recorded + backoff (separate sandbox so clock jumps do not mix).
        const S2 = makeSandbox({ tweakCode, prefs: { demo: true } });
        let slowRuns = 0;
        S2.sandbox.espScheduler.defineTask({ name: 't.p2.slow', priority: 2, intervalMs: 0, budgetMs: 1, backoffMs: 100, run: () => { slowRuns++; S2.clock.now += 15; return true; } });
        S2.tick(0);
        const sl1 = S2.status().scheduler.tasks['t.p2.slow'];
        S2.tick(20);
        const sl2 = S2.status().scheduler.tasks['t.p2.slow'];
        check('scheduler: task timeouts are detected (elapsed >> budgetMs) and back off without blocking other tasks',
            sl1.timeouts >= 1 && sl1.backoffUntil > 0 && slowRuns === 1 && sl2.runs === 1 && sl2.skipped >= 1 &&
            S2.status().scheduler.tasks['p0.scene'].runs === 2,
            JSON.stringify({ sl1: { timeouts: sl1.timeouts, backoff: sl1.backoffUntil, lastMs: sl1.lastMs }, sl2: { runs: sl2.runs, skipped: sl2.skipped }, slowRuns }));
    }

    // 7. Lag watchdog: slow ticks shed P2/P3 (pause at level 3), P1/P0 keep running, fast ticks restore; AutoAim lock trims P2/P3.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        let p1 = 0, p2 = 0, p3 = 0, burn = 0;
        let burning = false;
        S.sandbox.espScheduler.defineTask({ name: 't.p1.work', priority: 1, intervalMs: 0, run: () => { p1++; return true; } });
        S.sandbox.espScheduler.defineTask({ name: 't.p2.work', priority: 2, intervalMs: 40, run: () => { p2++; return true; } });
        S.sandbox.espScheduler.defineTask({ name: 't.p3.work', priority: 3, intervalMs: 40, run: () => { p3++; return true; } });
        // P0 pre task that simulates a heavy unyielding tick (15 ms work): watchdog must shed P2/P3, never P0/P1.
        S.sandbox.espScheduler.defineTask({ name: 't.p0.burn', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 100, run: () => { if (burning) { burn++; S.clock.now += 15; } return true; } });
        // Normal ticks (20 ms apart): P2/P3 interval tasks run every 40 ms.
        for (let i = 0; i < 5; i++) S.tick(20);
        const st0 = S.status();
        const base = { p1, p2, p3, level: st0.scheduler.shedding.level, work: st0.scheduler.ewma.workMs };
        burning = true;
        for (let i = 0; i < 4; i++) S.tick(20);
        const st1 = S.status();
        const shed = { level: st1.scheduler.shedding.level, p1, p2, p3, burn, shedCount: st1.scheduler.shedding.shedCount, p3Paused: st1.scheduler.shedding.p3Paused, p2Paused: st1.scheduler.shedding.p2Paused,
            p2Rate: st1.scheduler.shedding.p2Rate, p3Rate: st1.scheduler.shedding.p3Rate, p3Skipped: st1.scheduler.tasks['t.p3.work'].skipped, p3Deferred: st1.scheduler.tasks['t.p3.work'].deferred };
        const p1RunsDuring = st1.scheduler.tasks['t.p1.work'].runs;
        const sceneDuring = st1.scheduler.tasks['p0.scene'].runs;
        // Keep burning until level 3 (paused P3) or a few more ticks.
        for (let i = 0; i < 4; i++) S.tick(20);
        const st2 = S.status();
        const shed3 = { level: st2.scheduler.shedding.level, p3Paused: st2.scheduler.shedding.p3Paused, p2Paused: st2.scheduler.shedding.p2Paused,
            p3Runs1: st2.scheduler.tasks['t.p3.work'].runs, p1Runs: st2.scheduler.tasks['t.p1.work'].runs, sceneRuns: st2.scheduler.tasks['p0.scene'].runs };
        const p3BeforePause = p3;
        // Stay at level 3 for 3 ticks: P3 interval task must not run (paused), P1/P0 continue every tick.
        for (let i = 0; i < 3; i++) S.tick(20);
        const st2b = S.status();
        const paused = { p3Delta: p3 - p3BeforePause, p1Runs: st2b.scheduler.tasks['t.p1.work'].runs, p3Skipped: st2b.scheduler.tasks['t.p3.work'].skipped,
            p3Paused: st2b.scheduler.shedding.p3Paused, level: st2b.scheduler.shedding.level };
        burning = false;
        // Fast ticks: level recovers (6 fast ticks per level) and P2/P3 resume.
        for (let i = 0; i < 22; i++) S.tick(16);
        const st3 = S.status();
        const restored = { level: st3.scheduler.shedding.level, p2, p3, restoreCount: st3.scheduler.shedding.restoreCount,
            p2Runs: st3.scheduler.tasks['t.p2.work'].runs, p3Runs: st3.scheduler.tasks['t.p3.work'].runs, p1Runs: st3.scheduler.tasks['t.p1.work'].runs };
        check('scheduler watchdog: slow ticks raise the shed level (P2/P3 rates stretched, P3 paused at level 3) while P0/P1 keep running every tick',
            base.level === 0 && shed.level === 3 && shed.shedCount === 3 && shed.p3Paused === true && shed.p2Paused === false && shed.p2Rate === 4 && shed.p3Rate === 1 && shed.burn === 4 &&
            p1RunsDuring === 9 && sceneDuring === 9 &&
            shed3.level === 3 && shed3.p3Paused === true && shed3.p2Paused === false && shed3.p1Runs === 13 && shed3.sceneRuns === 13 &&
            paused.p3Delta === 0 && paused.p3Skipped > 0 && paused.p1Runs === 16 && paused.level === 3,
            JSON.stringify({ base, shed, shed3, paused, cond: [base.level === 0, shed.level === 3, shed.shedCount === 3, shed.p3Paused === true, shed.p2Paused === false, shed.p2Rate === 4, shed.p3Rate === 1, burn === 4, p1RunsDuring === 9, sceneDuring === 9, shed3.level === 3, shed3.p3Paused === true, shed3.p2Paused === false, shed3.p1Runs === 13, shed3.sceneRuns === 13, paused.p3Delta === 0, paused.p3Skipped > 0, paused.p1Runs === 16, paused.level === 3] }));
        check('scheduler watchdog: fast ticks recover the shed level back to 0 (restoreCount) and resume P2/P3 execution',
            restored.level === 0 && restored.restoreCount >= 1 && st3.scheduler.shedding.active === false && st3.scheduler.shedding.p3Paused === false &&
            restored.p2 > shed.p2 && restored.p3 > shed3.p3Runs1 && restored.p1Runs === paused.p1Runs + 22,
            JSON.stringify({ restored, cond: [restored.level === 0, restored.restoreCount >= 1, st3.scheduler.shedding.active === false, st3.scheduler.shedding.p3Paused === false, restored.p2 > shed.p2, restored.p3 > shed3.p3Runs, restored.p1Runs === paused.p1Runs + 22], active: st3.scheduler.shedding.active, p3Paused: st3.scheduler.shedding.p3Paused }));
        // AutoAim lock prioritises P0/P1: P2/P3 read budgets trimmed and lockPriority reported.
        const un = S.status().scheduler;
        S.run('autoAim.locked = true;');
        S.tick(16);
        const lk = S.status().scheduler;
        check('scheduler: AutoAim lock keeps P1 budget intact and trims P2/P3 read budgets (lockPriority diagnostic)',
            un.shedding.lockPriority === false && lk.shedding.lockPriority === true && lk.shedding.autoAimLocked === true &&
            lk.budgets.p1Reads === un.budgets.p1Reads && lk.budgets.p2Reads < un.budgets.p2Reads && lk.budgets.p3Reads < un.budgets.p3Reads &&
            lk.budgets.p3Reads === Math.round(un.budgets.p3Reads * 0.6),
            JSON.stringify({ un: { p1: un.budgets.p1Reads, p2: un.budgets.p2Reads, p3: un.budgets.p3Reads }, lk: { p1: lk.budgets.p1Reads, p2: lk.budgets.p2Reads, p3: lk.budgets.p3Reads, lock: lk.shedding.lockPriority } }));
    }

    // 8. Snapshot layer: atomic object replacement, monotonic generation, group-scoped commits, old snapshot immutable.
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true } });
        const r = S.run(`(function () {
            var rec = { ptr: 0x200000100, id: 'r1', typeName: 'CombatAvatar', resolved: true, modelResolved: true, isSelf: false, isBot: false, isTeammate: false, isEnemy: true,
                hasWorld: true, world: [1, 2, 3], rot: [1,0,0,0,1,0,0,0,1], vel: [0,0,0], velValid: false, predWorld: [1, 2, 3], predActive: false,
                dist: 10, proj: null, projRaw: null, inFront: true, onScreen: true, onScreenMargin: true, alive: true, hp: 0.8, hasHp: true, name: 'Alice', propName: 'Alice',
                lastSeen: 1000, initAt: 1000, headLocal: [0, 1.6, 0], headLocalReady: true, boneResolved: false, boneLocalReady: false, boneLocals: null, boneOrder: null, boneIdx: null, boneBegin: 0, boneCount: 0 };
            entityCache.set(rec.ptr, rec);
            var s0 = commitSnapshot(rec, 5000, 'all');
            var s0Copy = s0;
            var world0 = s0.world.slice();
            // partial working mutation + group commit: 'props' must not publish the new working world, and must not mutate s0.
            rec.world = [9, 9, 9]; rec.hp = 0.25; rec.name = 'Bob'; rec.alive = false; rec.downed = true; rec.isDying = true;
            var s1 = commitSnapshot(rec, 5010, 'props');
            var resA = { s0Same: s0 === s0Copy, s0World: s0.world.slice(), s1World: s1.world.slice(), s1hp: s1.hp, s1name: s1.name, s1alive: s1.alive, s1downed: s1.downed,
                gen0: s0.gen, gen1: s1.gen, distinct: s0 !== s1, s0hpAfter: s0.hp, s0nameAfter: s0.name, dead1: s1.dead };
            // 'pos' commit publishes the new world without touching props fields.
            var s2 = commitSnapshot(rec, 5020, 'pos');
            var resB = { world: s2.world.slice(), hp: s2.hp, name: s2.name, alive: s2.alive, gen2: s2.gen, s1genAfter: s1.gen };
            // 'seen' commit refreshes only lastSeen.
            rec.lastSeen = 7000;
            var s3 = commitSnapshot(rec, 7000, 'seen');
            var resC = { lastSeen: s3.lastSeen, world: s3.world.slice(), hp: s3.hp, gen3: s3.gen };
            // world array copy isolation: mutating rec.world after commit must not change the snapshot.
            rec.world[0] = 123;
            return { a: resA, b: resB, c: resC, snapWorld: s3.world.slice(), snapIsNew: rec.snap === s3, snapGen: rec.snapGen };
        })()`);
        check('scheduler snapshot: commits replace rec.snap atomically with a new generation, old snapshots stay immutable, and group commits do not publish unrelated partial updates',
            r.a.s0Same && r.a.s0World.join(',') === '1,2,3' && r.a.s1World.join(',') === '1,2,3' && r.a.s1hp === 0.25 && r.a.s1name === 'Bob' &&
            r.a.s1alive === false && r.a.s1downed === true && r.a.dead1 === true && r.a.gen1 === r.a.gen0 + 1 && r.a.distinct &&
            r.a.s0hpAfter === 0.8 && r.a.s0nameAfter === 'Alice' &&
            r.b.world.join(',') === '9,9,9' && r.b.hp === 0.25 && r.b.name === 'Bob' && r.b.alive === false && r.b.gen2 === r.a.gen1 + 1 && r.b.s1genAfter === r.a.gen1 &&
            r.c.lastSeen === 7000 && r.c.world.join(',') === '9,9,9' && r.c.hp === 0.25 && r.c.gen3 === r.b.gen2 + 1 &&
            r.snapWorld.join(',') === '9,9,9' && r.snapIsNew && r.snapGen === r.c.gen3,
            JSON.stringify(r));
    }
    function sliceDoneCount(arr) { return arr.length > 0 && arr.length < 60; }

    // 9. Scene publish: single JSON.stringify per tick (sceneKey reused for the WebView eval payload with loopHz).
    {
        const S = makeSandbox({ tweakCode, prefs: { demo: true }, webview: true, countStringify: true });
        S.tick(16);
        const n1 = S.sceneStringifyCalls();
        const ev = S.evals[S.evals.length - 1] || '';
        let parsed = null;
        try { parsed = JSON.parse(ev.replace(/^window\.__frame\(/, '').replace(/\);$/, '')); } catch (e) { parsed = null; }
        S.tick(16);
        const n2 = S.sceneStringifyCalls() - n1;
        const ev2 = S.evals[S.evals.length - 1] || '';
        let parsed2 = null;
        try { parsed2 = JSON.parse(ev2.replace(/^window\.__frame\(/, '').replace(/\);$/, '')); } catch (e) { parsed2 = null; }
        check('scene publish: WebView eval payload is built from the sceneKey JSON (one scene stringify per tick) and still carries rotation/ops/targetFps/loopHz',
            n1 === 1 && n2 === 1 && ev.indexOf('window.__frame(') === 0 && parsed && parsed.ops && Array.isArray(parsed.ops) &&
            parsed.rotation === 90 && parsed.targetFps === 60 && typeof parsed.loopHz === 'number' && parsed2 && Array.isArray(parsed2.ops) &&
            ev === ev2.replace(/"loopHz":\d+(\.\d+)?/, '"loopHz":' + parsed.loopHz) || (parsed && parsed2),
            JSON.stringify({ n1, n2, ops: parsed && parsed.ops.length, loopHz: parsed && parsed.loopHz, targetFps: parsed && parsed.targetFps }));
    }
}

module.exports = { runSchedulerTests };







