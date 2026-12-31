'use strict';
// Host-side memory-chain fixture test for KnivesESP (node tools/test_knivesesp.js).
//
// Builds a synthetic process memory image with CPython 3.14-like objects (managed dicts with inline values and
// materialised split dicts, unicode, bool/int/float, type objects with class dicts + tp_base) and the Game
// camera / IEntity / skeleton layouts confirmed by the RE workers, then runs the real tweak.js against a mocked
// `mem` that serves only that image. No device, no game needed.
const vm = require('vm');

class Image {
    constructor() { this.pages = new Map(); this.next = 0x200000000; }
    ensure(addr, len) {
        const first = Math.floor(addr / 0x1000) * 0x1000, last = Math.floor((addr + Math.max(len, 1) - 1) / 0x1000) * 0x1000;
        for (let p = first; p <= last; p += 0x1000) if (!this.pages.has(p)) this.pages.set(p, new Uint8Array(0x1000));
    }
    alloc(size) {
        const a = Math.ceil(this.next / 16) * 16;
        this.next = a + Math.max(size, 16);
        // Keep one spare zero page after every allocation so over-reads (C strings, 0x40/0x88 records) stay in
        // mapped pages exactly like they would in a real heap arena.
        this.ensure(a, Math.max(size, 16) + 0x1000);
        return a;
    }
    write(addr, bytes) {
        this.ensure(addr, bytes.length);
        let done = 0;
        while (done < bytes.length) {
            const a = addr + done, p = Math.floor(a / 0x1000) * 0x1000, off = a - p;
            const n = Math.min(bytes.length - done, 0x1000 - off);
            this.pages.get(p).set(bytes.subarray(done, done + n), off);
            done += n;
        }
    }
    read(addr, len) {
        const out = new Uint8Array(len);
        let done = 0;
        while (done < len) {
            const a = addr + done, p = Math.floor(a / 0x1000) * 0x1000, off = a - p;
            const pg = this.pages.get(p);
            if (!pg) return null;
            const n = Math.min(len - done, 0x1000 - off);
            out.set(pg.subarray(off, off + n), done);
            done += n;
        }
        return out;
    }
    u8(a, v) { this.write(a, Uint8Array.of(v & 255)); }
    u16(a, v) { this.write(a, Uint8Array.of(v & 255, (v >> 8) & 255)); }
    u32(a, v) { const b = new Uint8Array(4); new DataView(b.buffer).setUint32(0, v >>> 0, true); this.write(a, b); }
    s32(a, v) { const b = new Uint8Array(4); new DataView(b.buffer).setInt32(0, v | 0, true); this.write(a, b); }
    u64(a, v) {
        const b = new Uint8Array(8), dv = new DataView(b.buffer), big = BigInt(v);
        dv.setUint32(0, Number(big & 0xFFFFFFFFn), true);
        dv.setUint32(4, Number((big >> 32n) & 0xFFFFFFFFn), true);
        this.write(a, b);
    }
    s64(a, v) {
        const big = BigInt(v) & 0xFFFFFFFFFFFFFFFFn;
        this.u64(a, big);
    }
    f32(a, v) { const b = new Uint8Array(4); new DataView(b.buffer).setFloat32(0, v, true); this.write(a, b); }
    f64(a, v) { const b = new Uint8Array(8); new DataView(b.buffer).setFloat64(0, v, true); this.write(a, b); }
    cstr(a, s) { const b = Buffer.from(s + '\0', 'latin1'); this.write(a, b); return b.length; }
}

function makeMem(img, pid, base) {
    const calls = { hex: 0, hexBytes: 0, maxHex: 0, cstr: 0, fails: 0, outOfRange: 0 };
    function read(pidArg, addr, len) {
        if (pidArg !== pid || !(len >= 0)) { calls.fails++; return null; }
        if (addr < 0x1000 || addr + len > 0x7fffffffff) { calls.outOfRange++; return null; }
        const b = img.read(addr, len);
        if (!b) calls.fails++;
        return b;
    }
    function num(pidArg, addr, size, get) {
        const b = read(pidArg, addr, size);
        if (!b) return null;
        return get(new DataView(b.buffer, b.byteOffset, size));
    }
    function big(pidArg, addr, signed) {
        const b = read(pidArg, addr, 8);
        if (!b) return null;
        const dv = new DataView(b.buffer, b.byteOffset, 8);
        const lo = BigInt(dv.getUint32(0, true)), hi = BigInt(dv.getUint32(4, true));
        let v = lo | (hi << 32n);
        if (signed && v >= (1n << 63n)) v -= (1n << 64n);
        return Number(v);
    }
    const mem = {
        engineReady: () => true,
        attachedPid: () => pid, attachedName: () => 'Game',
        pid: (name) => name === 'Game' ? pid : 0,
        module: (a, b) => {
            const p = b === undefined ? pid : a, m = b === undefined ? a : b;
            if (p !== pid || m !== '/Game') return null;
            return { name: '/Game', start: base, end: base + 0x8000000, isMain: true };
        },
        moduleBase: (name) => name === 'Game' ? base : 0,
        status: () => ({ engineReady: true, attachedPid: pid, attachedName: 'Game' }),
        u8: (p, a) => num(p, a, 1, (dv) => dv.getUint8(0)),
        u16: (p, a) => num(p, a, 2, (dv) => dv.getUint16(0, true)),
        u32: (p, a) => num(p, a, 4, (dv) => dv.getUint32(0, true)),
        s32: (p, a) => num(p, a, 4, (dv) => dv.getInt32(0, true)),
        u64: (p, a) => big(p, a, false),
        s64: (p, a) => big(p, a, true),
        f32: (p, a) => num(p, a, 4, (dv) => dv.getFloat32(0, true)),
        f64: (p, a) => num(p, a, 8, (dv) => dv.getFloat64(0, true)),
        vec3f: (p, a) => { const b = read(p, a, 12); if (!b) return null; const dv = new DataView(b.buffer, b.byteOffset, 12); return [dv.getFloat32(0, true), dv.getFloat32(4, true), dv.getFloat32(8, true)]; },
        readHex: (p, a, len) => {
            if (!(len >= 0) || len > 524288) { calls.fails++; return null; }
            const b = read(p, a, len);
            if (!b) return null;
            calls.hex++; calls.hexBytes += len; if (len > calls.maxHex) calls.maxHex = len;
            let s = '';
            for (let i = 0; i < b.length; i++) s += (b[i] < 16 ? '0' : '') + b[i].toString(16);
            return s;
        },
        readBytes: (p, a, len) => { const b = read(p, a, len); return b ? Array.from(b) : null; },
        readCString: (p, a, maxLen) => {
            const m = (!(maxLen > 0) || maxLen > 4096) ? 256 : maxLen;
            const b = read(p, a, m);
            if (!b) return null;
            calls.cstr++;
            let n = 0; while (n < b.length && b[n]) n++;
            return Buffer.from(b.subarray(0, n)).toString('latin1');
        },
    };
    return { mem, calls };
}

function runMemoryTests(tweakCode, check) {
    const img = new Image();
    const BASE = 0x1028b8000, PID = 4242;
    const TRUE = img.alloc(0x30), FALSE = img.alloc(0x30);
    const T = {};
    const pyVersion = { v: 1 };
    const keyCache = new Map();
    function keyStr(s) {
        if (!keyCache.has(s)) keyCache.set(s, pyStr(s));
        return keyCache.get(s);
    }
    function allocType(name, opts) {
        opts = opts || {};
        const tp = img.alloc(0x400);
        const cname = img.alloc(name.length + 2);
        img.cstr(cname, name);
        img.u64(tp + 0x18, cname);
        img.u64(tp + 0x20, opts.basicsize === undefined ? 0x20 : opts.basicsize);
        img.u64(tp + 0xA8, opts.flags === undefined ? 0x214 : opts.flags);
        img.s64(tp + 0x120, opts.dictoffset === undefined ? -1 : opts.dictoffset);
        img.u64(tp + 0x100, opts.base || 0);
        img.u64(tp + 0x108, opts.dict || 0);
        img.u64(tp + 0x370, 0);
        return { ptr: tp, name: name, basicsize: opts.basicsize === undefined ? 0x20 : opts.basicsize, names: null, keys: 0 };
    }
    function pyStr(s) {
        const a = img.alloc(0x28 + s.length + 2);
        img.u64(a + 8, T.str.ptr);
        img.u64(a + 0x10, s.length);
        img.u64(a + 0x18, 0);
        img.u32(a + 0x20, (1 << 2) | (1 << 5) | (1 << 6));
        img.cstr(a + 0x28, s);
        return a;
    }
    function pyBool(b) {
        img.u64(b ? TRUE + 8 : FALSE + 8, T.bool.ptr);
        img.u64(b ? TRUE + 0x10 : FALSE + 0x10, b ? 8 : 1);
        img.u8(b ? TRUE + 0x18 : FALSE + 0x18, b ? 1 : 0);
        return b ? TRUE : FALSE;
    }
    function pyInt(n) {
        const a = img.alloc(0x30);
        img.u64(a + 8, T.int.ptr);
        const neg = n < 0, abs = Math.abs(n);
        img.u64(a + 0x10, n === 0 ? 1 : (8 | (neg ? 2 : 0)));
        img.u32(a + 0x18, abs);
        return a;
    }
    function pyFloat(f) {
        const a = img.alloc(0x30);
        img.u64(a + 8, T.float.ptr);
        img.f64(a + 0x10, f);
        return a;
    }
    function makeKeys(names, kind, values) {
        const entriesOff = 0x28; // 0x20 header + 8 index bytes (2^3)
        const stride = kind === 0 ? 24 : 16;
        const keys = img.alloc(entriesOff + names.length * stride + 8);
        img.u64(keys, 1);
        img.u8(keys + 8, 3); img.u8(keys + 9, 3); img.u8(keys + 0xA, kind);
        img.u32(keys + 0xC, pyVersion.v++);
        img.u64(keys + 0x10, names.length + 1);
        img.u64(keys + 0x18, names.length);
        for (let i = 0; i < names.length; i++) {
            const e = keys + entriesOff + i * stride;
            if (kind === 0) { img.u64(e, 0); img.u64(e + 8, keyStr(names[i])); img.u64(e + 16, values ? values[i] : 0); }
            else { img.u64(e, keyStr(names[i])); img.u64(e + 8, kind === 1 && values ? values[i] : 0); }
        }
        return keys;
    }
    // combined dict (kind 1, unicode key entries with inline values)
    function pyDict(entries) {
        const d = img.alloc(0x100);
        img.u64(d + 8, T.dict.ptr);
        const names = entries.map((e) => e[0]), vals = entries.map((e) => e[1]);
        const keys = makeKeys(names, 1, vals);
        img.u64(d + 0x10, entries.length);
        img.u64(d + 0x18, pyVersion.v++);
        img.u64(d + 0x20, keys);
        img.u64(d + 0x28, 0);
        return d;
    }
    function setTypeDict(type, entries) {
        const d = pyDict(entries);
        img.u64(type.ptr + 0x108, d);
        return d;
    }
    function setTypeKeys(type, names) {
        type.names = names;
        type.keys = makeKeys(names, 2, null);
        img.u64(type.ptr + 0x370, type.keys);
    }
    // managed dict + inline values (object - 0x18 is 0; values live at obj + tp_basicsize)
    function inlineObj(type, attrs) {
        if (!type.names) setTypeKeys(type, attrs.map((a) => a[0]));
        if (type.names.length !== attrs.length || type.names.some((n, i) => n !== attrs[i][0])) throw new Error('inline attrs order mismatch for ' + type.name);
        const block = img.alloc(0x18 + type.basicsize + 8 + 8 * attrs.length + 8);
        const obj = block + 0x18;
        img.u64(obj - 0x18, 0);
        img.u64(obj + 8, type.ptr);
        const vals = obj + type.basicsize;
        img.u8(vals, attrs.length + 4); img.u8(vals + 1, attrs.length); img.u8(vals + 2, 1); img.u8(vals + 3, 1);
        const slots = {};
        attrs.forEach(([n, p], j) => { img.u64(vals + 8 + 8 * j, p); slots[n] = vals + 8 + 8 * j; });
        return { ptr: obj, slots: slots };
    }
    // managed dict with a materialised split dict (object - 0x18 -> PyDictObject, ma_values -> PyDictValues)
    function splitObj(type, attrs) {
        const block = img.alloc(0x18 + type.basicsize + 0x40);
        const obj = block + 0x18;
        const names = attrs.map((a) => a[0]);
        const keys = makeKeys(names, 2, null);
        const values = img.alloc(8 + 8 * attrs.length + 8);
        img.u8(values, attrs.length + 4); img.u8(values + 1, attrs.length); img.u8(values + 2, 0); img.u8(values + 3, 1);
        const slots = {};
        attrs.forEach(([n, p], j) => { img.u64(values + 8 + 8 * j, p); slots[n] = values + 8 + 8 * j; });
        const d = img.alloc(0x40);
        img.u64(d + 8, T.dict.ptr);
        img.u64(d + 0x10, attrs.length);
        img.u64(d + 0x18, pyVersion.v++);
        img.u64(d + 0x20, keys);
        img.u64(d + 0x28, values);
        img.u64(obj - 0x18, d);
        img.u64(obj + 8, type.ptr);
        return { ptr: obj, slots: slots, dict: d, values: values };
    }
    function bumpDict(obj) { img.u64(obj.dict + 0x18, pyVersion.v++); }
    function wrapperToNative(native) {
        const pyObj = img.alloc(0x40);
        img.u64(pyObj + 0x18, native);
        const wrap = img.alloc(0x40);
        img.u64(wrap + 0x20, pyObj);
        img.u64(wrap + 0x28, 1);
        return { pyObj: pyObj, wrap: wrap };
    }
    let nextSkel = 0;
    function buildSkeleton(defs) {
        nextSkel++;
        const count = defs.length;
        const begin = img.alloc(count * 0xA0 + 16);
        const binfo0 = img.alloc(count * 0x88 + 16);
        const name0 = img.alloc(count * 0x40 + 16);
        for (let i = 0; i < count; i++) {
            const e = begin + i * 0xA0;
            img.f32(e + 0x30, 1); img.f32(e + 0x34, 0); img.f32(e + 0x38, 0);
            img.f32(e + 0x3C, 0); img.f32(e + 0x40, 1); img.f32(e + 0x44, 0);
            img.f32(e + 0x48, 0); img.f32(e + 0x4C, 0); img.f32(e + 0x50, 1);
            img.f32(e + 0x54, defs[i].local[0]); img.f32(e + 0x58, defs[i].local[1]); img.f32(e + 0x5C, defs[i].local[2]);
            img.u64(e + 0x88, binfo0 + i * 0x88);
            img.u64(e + 0x90, 0);
            img.u16(e + 0x94, i > 0 ? 0 : 0xFFFF);
            img.u64(binfo0 + i * 0x88 + 0x58, name0 + i * 0x40);
            const nr = name0 + i * 0x40;
            const name = defs[i].name;
            img.u64(nr + 0, 0);
            img.u32(nr + 0x08, 0);
            img.u32(nr + 0x0C, name.length);      // upper 32 bits of +0x08 = length
            img.u64(nr + 0x10, 0);
            img.cstr(nr + 0x18, name);
        }
        const holder = img.alloc(0x20);
        img.u64(holder + 0x10, begin);
        img.u64(holder + 0x18, begin + count * 0xA0);
        const pose = img.alloc(0xB0);
        img.u64(pose + 0xA8, holder);
        const actor = img.alloc(0x100);
        img.u64(actor + 0xD0, pose);
        return { id: nextSkel, actor: actor, pose: pose, holder: holder, begin: begin, count: count, binfo0: binfo0, name0: name0,
            localAddr: (i) => begin + i * 0xA0 + 0x54 };
    }
    function skeletonDefs(headIndex, count) {
        const base = [
            ['Scene Root', [0, 0, 0]], ['biped Pelvis', [0, 0.9, 0]], ['biped L Thigh', [-0.1, 0.85, 0]],
            ['biped L Calf', [-0.1, 0.45, 0]], ['biped L Foot', [-0.1, 0.05, 0]], ['biped R Thigh', [0.1, 0.85, 0]],
            ['biped R Calf', [0.1, 0.45, 0]], ['biped R Foot', [0.1, 0.05, 0]], ['FACIAL_head', [0, 1.6, 0]],
            ['biped Neck', [0, 1.4, 0]], ['biped L UpperArm', [-0.2, 1.3, 0]], ['biped L Forearm', [-0.3, 1.05, 0]],
            ['biped L Hand', [-0.4, 0.8, 0]], ['biped R UpperArm', [0.2, 1.3, 0]], ['biped R Forearm', [0.3, 1.05, 0]],
            ['biped R Hand', [0.4, 0.8, 0]]
        ];
        if (count && count > base.length) {
            for (let i = base.length; i < count; i++) base.push(['extra_' + i, [0, 1.0 + 0.01 * i, 0]]);
        }
        const out = base.slice(0, count || base.length).map(([name, local]) => ({ name: name, local: local.slice() }));
        if (headIndex !== 8) {
            const head = out.splice(8, 1)[0];
            out.splice(headIndex, 0, head);
        }
        return out;
    }
    function buildModel(frac, ints, skel, opts) {
        opts = opts || {};
        const ent = img.alloc(0x1A0);
        [1, 0, 0, 0, 1, 0, 0, 0, 1].forEach((v, i) => img.f32(ent + 0x58 + i * 4, v));
        frac.forEach((v, i) => img.f32(ent + 0x7C + i * 4, v));
        ints.forEach((v, i) => img.s32(ent + 0x18C + i * 4, v));
        const entW = wrapperToNative(ent);
        const skelW = skel ? wrapperToNative(skel.actor) : null;
        const model = inlineObj(T.BattleRoyaleModel, [['model', entW.wrap], ['_skeleton', skelW ? skelW.wrap : 0]]);
        return { ptr: model.ptr, ent: ent, entW: entW, skel: skel, skelW: skelW, modelObj: model };
    }
    function makeAvatar(type, attrs, modelPtr) { return inlineObj(type, attrs); }

    // ---- types (core first, then ones with class dicts / bases) ----
    T.str = allocType('str'); T.bool = allocType('bool'); T.int = allocType('int'); T.float = allocType('float');
    T.list = allocType('list'); T.tuple = allocType('tuple'); T.dict = allocType('dict');
    T.GObject = allocType('GObject');
    T.BattleRoyaleModel = allocType('BattleRoyaleModel');
    T.CombatAvatar = allocType('CombatAvatar');
    T.PlayerCombatAvatar = allocType('PlayerCombatAvatar');
    T.HelenBattleRoyaleRobot = allocType('HelenBattleRoyaleRobot');
    T.ClientEnv = allocType('ClientEnv');
    T.Space = allocType('Space');
    T.BotBase = allocType('BotBase', { flags: 0x200 });
    T.BattleUnitAvatar = allocType('BattleUnitAvatar', { base: T.BotBase.ptr });
    pyBool(false); pyBool(true);   // fill the TRUE/FALSE singletons in place
    // tp_dict must be the real dict object: overwrite ob_type pointers inside TRUE/FALSE (built above with T.bool)
    setTypeDict(T.CombatAvatar, [['IsAvatar', TRUE], ['IsRobot', FALSE], ['IsCombatAvatar', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.PlayerCombatAvatar, [['IsAvatar', TRUE], ['IsRobot', FALSE], ['IsCombatAvatar', FALSE], ['IsPlayer', TRUE]]);
    setTypeDict(T.HelenBattleRoyaleRobot, [['IsAvatar', FALSE], ['IsRobot', TRUE], ['IsBattleRoyalRobot', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.BotBase, [['IsAvatar', TRUE], ['IsRobot', TRUE], ['IsBattleRoyalRobot', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.BattleUnitAvatar, [['IsPlayer', FALSE]]);
    setTypeKeys(T.GObject, ['_is_init_finished']);
    setTypeKeys(T.BattleRoyaleModel, ['model', '_skeleton']);
    setTypeKeys(T.CombatAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.PlayerCombatAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.HelenBattleRoyaleRobot, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.BattleUnitAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.ClientEnv, ['player', 'combat_player', 'space', 'camera']);
    setTypeKeys(T.Space, ['avatars', 'entities', 'lookup_entities']);

    // ---- world / camera ----
    const cam = img.alloc(0x480);
    [0, 1, 0].forEach((v, i) => img.f32(cam + 0x7C + i * 4, v));
    [3, 0, 5].forEach((v, i) => img.s32(cam + 0x18C + i * 4, v));      // int3 correction: effective origin [3,1,5]
    img.u16(cam + 0x420, 2348); img.u16(cam + 0x422, 1080);
    img.u8(cam + 0x430, 0);
    [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0].forEach((v, i) => img.f32(cam + 0x434 + i * 4, v));
    img.f32(cam + 0x46C, 60);
    const eng = img.alloc(0x80), gp = img.alloc(0x80), cp = img.alloc(0x280);
    img.u64(BASE + 0x6E6C968, eng); img.u64(eng + 0x40, gp); img.u64(gp + 0x58, cp); img.u64(cp + 0x248, cam);

    // ---- Python heap root ----
    const rt = BASE + 0x6CDB9C0;
    img.cstr(rt, 'xdebugpy');
    img.u64(rt + 0x08, 0x030E00F0);
    img.u64(rt + 0x28, 0x300);
    img.u64(rt + 0x70, 0x500);
    const interp = img.alloc(0x600);
    img.u64(rt + 0x300, interp);

    // ---- skeletons / models / avatars ----
    const skelMain = buildSkeleton(skeletonDefs(8, 16));      // FACIAL_head at index 8
    const skelBot = buildSkeleton(skeletonDefs(2, 18));       // head at index 2, 18 bones -> different cache entry
    const GOBJ = inlineObj(T.GObject, [['_is_init_finished', TRUE]]);
    const selfModel = buildModel([1, 1, 4], [2, 0, 0], skelMain);          // world [3,1,4]
    const enemyModel = buildModel([1, 1, -8], [2, 0, -2], skelMain);       // world [3,1,-10]
    const mateModel = buildModel([4.5, 1, -10], [0, 0, -2], skelMain);     // world [4.5,1,-12]
    const enemy2Model = buildModel([3, 1.5, -14], [0, 0, 0], skelMain);    // world [3,1.5,-14]
    const botModel = buildModel([1.5, 1, -8], [0, 0, 0], skelBot);         // world [1.5,1,-8]
    const unitModel = buildModel([2.0, 1, -9], [0, 0, 0], skelMain);       // world [2,1,-9]
    const selfAv = inlineObj(T.PlayerCombatAvatar, [['is_in_team', TRUE], ['ori_name', pyStr('me')], ['model', selfModel.ptr]]);
    const enemyAv = splitObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', enemyModel.ptr]]);
    const mateAv = inlineObj(T.CombatAvatar, [['is_in_team', TRUE], ['ori_name', pyStr('mate')], ['model', mateModel.ptr]]);
    const phAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', GOBJ.ptr]]);
    const botAv = inlineObj(T.HelenBattleRoyaleRobot, [['is_in_team', FALSE], ['ori_name', 0], ['model', botModel.ptr]]);
    const unitAv = inlineObj(T.BattleUnitAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', unitModel.ptr]]);
    const enemy2Av = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', enemy2Model.ptr]]);

    function buildWorld(includeMate) {
        const avRows = [['self1', selfAv.ptr]];
        if (includeMate) avRows.push(['mate1', mateAv.ptr]);
        const avatars = pyDict(avRows);
        const entRows = [['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['ph1', phAv.ptr], ['bot1', botAv.ptr], ['unit1', unitAv.ptr]];
        const combatRows = [['enemy1', enemyAv.ptr], ['ph1', phAv.ptr], ['enemy2', enemy2Av.ptr]];
        if (includeMate) { entRows.splice(2, 0, ['mate1', mateAv.ptr]); combatRows.splice(1, 0, ['mate1', mateAv.ptr]); }
        const entities = pyDict(entRows);
        const lookup = pyDict([
            ['CombatAvatar', pyDict(combatRows)],
            ['PlayerCombatAvatar', pyDict([['self1', selfAv.ptr]])],
            ['HelenBattleRoyaleRobot', pyDict([['bot1', botAv.ptr]])],
            ['BattleUnitAvatar', pyDict([['unit1', unitAv.ptr]])],
        ]);
        return { avatars: avatars, entities: entities, lookup: lookup };
    }
    let world = buildWorld(true);
    const spaceObj = inlineObj(T.Space, [['avatars', world.avatars], ['entities', world.entities], ['lookup_entities', world.lookup]]);
    const genvObj = inlineObj(T.ClientEnv, [['player', 0], ['combat_player', selfAv.ptr], ['space', spaceObj.ptr], ['camera', 0]]);
    const builtins = pyDict([['genv', genvObj.ptr]]);
    img.u64(interp + 0x500, builtins);

    Reflect.set(T, 'spaceObj', spaceObj);
    const mock = makeMem(img, PID, BASE);

    // ---- sandbox with a controllable clock ----
    const clock = { now: 10000000 };
    function FakeDate(...a) { return a.length ? new Date(...a) : new Date(clock.now); }
    FakeDate.now = () => clock.now; FakeDate.parse = Date.parse; FakeDate.UTC = Date.UTC; FakeDate.prototype = Date.prototype;
    const draws = [];
    let tickFn = null;
    const sandbox = {
        console, Date: FakeDate, Math, JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp, isFinite, isNaN, parseInt, parseFloat,
        pref: () => undefined,
        every: (sec, fn) => { tickFn = fn; return () => { tickFn = null; }; },
        onPrefs: () => {}, onSwitch: () => {}, log: () => {},
        overlay: {
            _shown: false,
            show() { this._shown = true; return true; }, hide() { this._shown = false; }, reset() { this._shown = false; }, shown() { return this._shown; },
            orientation() { return { rotation: 90, source: 'active', deviceOrientation: 3, statusBarOrientation: 4, activeInterfaceOrientation: 3, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402 }; },
            title() { return 'rdy=1;fps=59.8;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
            draw(scene) { draws.push(typeof scene === 'string' ? JSON.parse(scene) : scene); return true; },
            status() { return { shown: this._shown }; },
        },
        mem: mock.mem,
    };
    sandbox.globalThis = sandbox;
    vm.createContext(sandbox);
    vm.runInContext(tweakCode, sandbox, { filename: 'tweak.js' });
    const tick = (advance) => { if (advance) clock.now += advance; tickFn(); };
    const status = () => sandbox.espStatus();
    const scene = () => draws[draws.length - 1];
    const texts = () => scene().ops.filter((o) => o.t === 'text').map((o) => o.s);
    const entById = (st, id) => st.entities.find((e) => e.id === id);
    const near = (a, b, eps) => Math.abs(a - b) <= (eps === undefined ? 0.05 : eps);

    // 1. Initial pipeline: 7 candidates, NEW_RECORD_BUDGET=2 per tick -> several ticks to register all.
    tick(0); tick(100); tick(100); tick(100); tick(100); tick(100);
    let st = status();
    check('mem fixture: camera origin adds int3 @+0x18C', st.cam && st.cam.w === 2348 && st.cam.h === 1080 && near(st.cam.origin[0], 3) && near(st.cam.origin[1], 1) && near(st.cam.origin[2], 5), JSON.stringify(st.cam && st.cam.origin));
    check('mem fixture: self world position resolved (BattleRoyaleModel chain)', st.self.ok && st.self.world && near(st.self.world[0], 3) && near(st.self.world[1], 1) && near(st.self.world[2], 4), JSON.stringify(st.self.world));
    check('mem fixture: entity world position adds int3 (enemy [3,1,-10])', !!entById(st, 'enemy1') && entById(st, 'enemy1').world && near(entById(st, 'enemy1').world[0], 3) && near(entById(st, 'enemy1').world[1], 1, 0.01) && near(entById(st, 'enemy1').world[2], -10, 0.01), JSON.stringify(entById(st, 'enemy1') && entById(st, 'enemy1').world));
    check('mem fixture: GObject placeholder model is skipped and counted as unresolved', st.stats.avatars === 6 && st.stats.unresolved === 1 && st.stats.self === 1 && st.stats.team === 1 && st.stats.enemy === 2 && st.stats.bot === 2, JSON.stringify(st.stats));
    check('mem fixture: lookup_entities index finds enemy2 (not in entities)', !!entById(st, 'enemy2') && entById(st, 'enemy2').hasWorld === true);
    check('mem fixture: class-dict IsRobot flag marks BattleUnitAvatar as bot', entById(st, 'unit1') && entById(st, 'unit1').kind === 'bot' && entById(st, 'unit1').baseBot === true);
    check('mem fixture: materialised split dict (is_in_team False) -> enemy', entById(st, 'enemy1').isInTeam === false && entById(st, 'enemy1').inTeamKnown === true && entById(st, 'enemy1').kind === 'enemy');
    check('mem fixture: inline-values dict (is_in_team True) -> teammate', entById(st, 'mate1').isInTeam === true && entById(st, 'mate1').kind === 'team');
    check('mem fixture: ori_name unicode best-effort', entById(st, 'mate1').oriName === 'mate' && entById(st, 'self1').oriName === 'me');
    let scene1 = scene();
    check('mem fixture: placeholder is never drawn (drawn = teammate + 2 enemies + 2 bots = 5)', st.stats.drawn === 5 && st.drawnItems.length === 5 && !st.drawnItems.some((d) => d.id === 'ph1') && !st.drawnItems.some((d) => d.id === 'self1'), JSON.stringify(st.drawnItems.map((d) => d.id + ':' + d.kind)));
    check('mem fixture: stats header shows 5 players and FPS', texts().some((s) => /^5 players\s+60fps$/.test(s)), texts().slice(0, 2).join(' | '));
    check('mem fixture: breakdown 1 team / 2 enemy / 2 bot', texts().includes('team 1 | enemy 2 | bot 2'));
    check('mem fixture: progress line reports avatars 6 and unresolved 1', texts().some((s) => s.indexOf('ESP: engine OK / cam OK / pos OK / avatars 6 (team 1, enemy 2, bot 2) / unresolved 1') === 0), texts().filter((s) => s.indexOf('ESP:') === 0).join(' | '));
    check('mem fixture: snap lines start at top centre of the logical screen (437, 0)', scene1.ops.filter((o) => o.t === 'line').every((o) => o.x1 === 437 && o.y1 === 0));
    // bone resolves: 16-bone rig with FACIAL_head at index 8; 18-bone bot rig with head at index 2 -> per-skeleton map
    const enemyInfo = entById(st, 'enemy1'), botInfo = entById(st, 'bot1');
    check('mem fixture: FACIAL_head alias resolves head bone by name (index 8 of 16)', enemyInfo.boneCount === 16 && enemyInfo.boneIdx && enemyInfo.boneIdx.head === 8 && enemyInfo.boneIdx.lhand === 12 && enemyInfo.boneIdx.rfoot === 7, JSON.stringify(enemyInfo.boneIdx));
    check('mem fixture: bone map cache is per skeleton (bot head index 2 of 18)', botInfo.boneCount === 18 && botInfo.boneIdx && botInfo.boneIdx.head === 2 && botInfo.boneIdx.lhand === 12, JSON.stringify(botInfo.boneIdx));
    check('mem fixture: drawn items carry 15 projected joints and a box', st.drawnItems.every((d) => d.bones === 15 && d.box && d.box.r > d.box.l && d.box.b > d.box.t));
    // enemy at [3,1,-10] with camera [3,1,5]: logical x = 437; head world y=2.6 -> expected logical y 163.87, box top ~161.8, bottom ~200.6
    const eDraw = st.drawnItems.find((d) => d.id === 'enemy1');
    const headCircle = scene1.ops.filter((o) => o.t === 'circle');
    check('mem fixture: W2S/bone projection matches the computed logical coordinates (enemy head circle at x=437,y~163.9)', headCircle.some((o) => Math.abs(o.x - 437) < 0.2 && Math.abs(o.y - 163.87) < 0.3), headCircle.map((o) => o.x + ',' + o.y).join(' '));
    check('mem fixture: enemy box spans the projected skeleton (top ~161.8, bottom ~200.6)', near(eDraw.box.l + (eDraw.box.r - eDraw.box.l) / 2, 437, 2.5) && eDraw.box.t > 158 && eDraw.box.t < 166 && eDraw.box.b > 198 && eDraw.box.b < 203, JSON.stringify(eDraw.box));
    const mateDraw = st.drawnItems.find((d) => d.id === 'mate1'), botDraw = st.drawnItems.find((d) => d.id === 'bot1');
    check('mem fixture: teammate projects right of centre (~467.7)', near((mateDraw.box.l + mateDraw.box.r) / 2, 467.7, 3), JSON.stringify(mateDraw.box));
    check('mem fixture: bot projects left of centre (~396.8)', near((botDraw.box.l + botDraw.box.r) / 2, 396.8, 3), JSON.stringify(botDraw.box));
    check('mem fixture: overlay stays well under the 64 KiB scene cap', JSON.stringify(scene1).length < 65536, JSON.stringify(scene1).length + ' bytes');
    check('mem fixture: all memory reads are small (<=64 KiB) and inside user VA', mock.calls.maxHex <= 65536 && mock.calls.outOfRange === 0, 'maxHex=' + mock.calls.maxHex + ' bytesRead=' + mock.calls.hexBytes);

    // 2. hideBots hides both the name-based robot and the class-flag bot.
    sandbox.espSetConfig({ hideBots: true }); tick(100);
    st = status();
    check('mem fixture: hideBots hides name-based and class-flag bots (drawn 3)', st.stats.drawn === 3 && !st.drawnItems.some((d) => d.id === 'bot1' || d.id === 'unit1'));
    sandbox.espResetConfig(); tick(100);

    // 3. Placeholder becomes a real BattleRoyaleModel -> resolved on the next static refresh (1 s), not stuck.
    phAv.slots.model = phAv.slots.model; // inline slot address unchanged
    const phModel = buildModel([3, 1, -6], [0, 0, -3], skelMain);         // world [3,1,-9]
    img.u64(phAv.slots.model, phModel.ptr);
    tick(1500);
    st = status();
    check('mem fixture: placeholder retried and resolved after model becomes BattleRoyaleModel', st.stats.unresolved === 0 && st.stats.avatars === 7 && st.stats.enemy === 3 && !!entById(st, 'ph1') && entById(st, 'ph1').hasModel === true && entById(st, 'ph1').world && near(entById(st, 'ph1').world[2], -9, 0.01), JSON.stringify(st.stats));
    check('mem fixture: resolved placeholder is now drawn (drawn 6)', st.stats.drawn === 6);

    // 4. Model swap on an existing avatar (materialised split dict, value slot + version bumped).
    const enemyNewModel = buildModel([3, 2, -10], [0, 0, 0], skelMain);   // world [3,2,-10]
    img.u64(enemyAv.slots.model, enemyNewModel.ptr); bumpDict(enemyAv);
    tick(1500);
    st = status();
    check('mem fixture: swapped avatar.model re-resolves (split dict value changed)', entById(st, 'enemy1').world && near(entById(st, 'enemy1').world[1], 2, 0.01) && entById(st, 'enemy1').world[2] === -10, JSON.stringify(entById(st, 'enemy1').world));

    // 5. Skeleton regeneration: actor component now points at a new pose/bone array (18 bones, head at 4).
    const skelEnemy2 = buildSkeleton(skeletonDefs(4, 18));
    img.u64(skelMain.actor + 0xD0, skelEnemy2.pose);
    tick(1500);
    st = status();
    const enemyRegen = entById(st, 'enemy1');
    check('mem fixture: regenerated skeleton chain re-resolves (boneCount 18, head index 4)', enemyRegen.boneCount === 18 && enemyRegen.boneIdx && enemyRegen.boneIdx.head === 4, JSON.stringify({ c: enemyRegen.boneCount, i: enemyRegen.boneIdx && enemyRegen.boneIdx.head }));
    // restore the shared skeleton actor for the other avatars sharing skelMain
    img.u64(skelMain.actor + 0xD0, skelMain.pose);
    tick(1500);

    // 6. Corrupt bone locals (NaN) -> rejected, box falls back, no NaN in the scene, no throw.
    for (let i = 0; i < 12; i++) img.f32(skelBot.localAddr(i), NaN);
    tick(1500);
    st = status();
    const botCorrupt = st.drawnItems.find((d) => d.id === 'bot1');
    check('mem fixture: NaN bone locals are rejected and the box falls back (no bones drawn)', !!botCorrupt && botCorrupt.bones === 0 && botCorrupt.box && botCorrupt.box.b > botCorrupt.box.t, JSON.stringify(botCorrupt && { bones: botCorrupt.bones, box: botCorrupt.box }));
    const rawScene = JSON.stringify(scene());
    let allFinite = true;
    for (const op of scene().ops) {
        for (const k of ['x', 'y', 'w', 'h', 'x1', 'y1', 'x2', 'y2', 'r', 'lw']) if (k in op && !Number.isFinite(op[k])) allFinite = false;
        if (op.pts) for (const v of op.pts) if (!Number.isFinite(v)) allFinite = false;
    }
    check('mem fixture: scene stays JSON-safe after corrupt skeleton data', rawScene.indexOf('NaN') < 0 && rawScene.indexOf('Infinity') < 0 && allFinite);

    // 7. Removed avatar is not drawn as a stale ghost after the freshness window; cache entry is pruned later.
    const world2 = buildWorld(false);
    img.u64(spaceObj.slots.avatars, world2.avatars);
    img.u64(spaceObj.slots.entities, world2.entities);
    img.u64(spaceObj.slots.lookup_entities, world2.lookup);
    tick(50);
    tick(1300);
    st = status();
    check('mem fixture: avatar removed from AOI dicts is no longer drawn after 1.2 s', !st.drawnItems.some((d) => d.id === 'mate1') && st.stats.team === 0 && st.stats.avatars === 6 && st.stats.drawn === 5, JSON.stringify(st.stats) + ' drawn=' + st.drawnItems.map((d) => d.id).join(','));
    tick(3200);
    st = status();
    check('mem fixture: removed avatar record is pruned from the entity cache', !entById(st, 'mate1'));
    check('mem fixture: candidate count sanity after removals (team 0, enemy 3, bot 2)', st.stats.team === 0 && st.stats.enemy === 3 && st.stats.bot === 2 && st.stats.detected === 5, JSON.stringify(st.stats));

    // 8. Detached target: mem reads are refused for other pids; engine reports no attached target when att=0.
    const mem2 = makeMem(img, PID, BASE);
    // (a) The mock itself can serve another pid only when asked; KnivesESP never asks for one.
    check('mem fixture: no failed/refused reads or out-of-range addresses were issued', mock.calls.outOfRange === 0 && mock.calls.fails === 0, JSON.stringify(mock.calls));
    void mem2;
}

module.exports = { runMemoryTests };
