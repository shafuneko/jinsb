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
        img.u64(actor, BASE + 0x5AA6980);       // Messiah::ActorComponent / SkeletonComponent vtable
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
            ['biped R Hand', [0.4, 0.8, 0]], ['biped Spine', [0, 1.15, 0]]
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
        // Native entity component array at +0x40 with signed slot bytes at +0xa0..+0xaf (0x80|idx). By default the
        // Skeleton component is comps[1] via +0xa1 = 0x81, matching the live Game layout.
        const comps = opts.hasOwnProperty('components') ? opts.components : (skel ? [0, skel.actor] : null);
        const slotBytes = opts.hasOwnProperty('slotBytes') ? opts.slotBytes : (skel ? { 'a1': 0x81 } : null);
        let compsArr = 0;
        if (comps) {
            compsArr = img.alloc((comps.length + 2) * 8);
            for (let ci = 0; ci < comps.length; ci++) if (comps[ci]) img.u64(compsArr + ci * 8, comps[ci].actor || comps[ci]);
            img.u64(ent + 0x40, compsArr);
            if (slotBytes) for (const off of Object.keys(slotBytes)) img.u8(ent + parseInt(off, 16), slotBytes[off]);
        }
        const attrSkel = opts.hasOwnProperty('attrSkeleton') ? opts.attrSkeleton : skel;
        const skelW = attrSkel ? wrapperToNative(attrSkel.actor) : null;
        const modelType = opts.modelType || T.BattleRoyaleModel;
        const attrVal = opts.hasOwnProperty('attrValue') ? opts.attrValue : (skelW ? skelW.wrap : 0);
        const model = inlineObj(modelType, [['model', entW.wrap], ['_skeleton', attrVal]]);
        return { ptr: model.ptr, ent: ent, entW: entW, skel: attrSkel, skelW: skelW, modelObj: model, compsArr: compsArr };
    }
    function makeAvatar(type, attrs, modelPtr) { return inlineObj(type, attrs); }

    // ---- asiocore property fixture (libc++ std::string, 16-byte slots, class P3 hash map) ----
    function writeCppBytes(bytes) {
        const p = img.alloc(0x40);
        if (bytes.length <= 22) {
            img.write(p, bytes);
            img.u8(p + 0x17, bytes.length);              // short (SSO) form
        } else {
            const data = img.alloc(bytes.length + 0x10);
            img.write(data, bytes);
            img.u64(p, data);                            // long form: data, size, flag bit 7 at +0x17
            img.u64(p + 8, bytes.length);
            img.u8(p + 0x17, 0x80);
        }
        return p;
    }
    function writeCppString(s) { return writeCppBytes(Buffer.from(s, 'utf8')); }
    const PROP_DEFS = [
        { name: 'health', slot: 5, tag: 1, decl: 1 },
        { name: 'max_health', slot: 2, tag: 1, decl: 1 },
        { name: 'faction', slot: 0, tag: 0, decl: 0 },
        { name: 'name', slot: 7, tag: 2, decl: 2 },
        { name: 'ai_config_name', slot: 4, tag: 5, decl: 2 },
        { name: 'role_id', slot: 1, tag: 2, decl: 2 },
        { name: 'head_url', slot: 6, tag: 2, decl: 2 },
        { name: 'is_dying', slot: 3, tag: 0, decl: 0 }
    ];
    const PROP_COUNT = 8;
    let propP3 = 0;
    function buildPropClassMap() {
        const nb = 3, buckets = img.alloc(nb * 8), heads = new Array(nb).fill(0);
        for (const d of PROP_DEFS) {
            const node = img.alloc(0x20), pi = img.alloc(0x40), td = img.alloc(0x10);
            img.u32(pi, d.slot); img.u32(pi + 4, 12);
            img.u64(pi + 0x30, td); img.u8(td + 8, d.decl);
            img.u64(node + 0x8, d.slot);
            img.u64(node + 0x10, pyStr(d.name));
            img.u64(node + 0x18, pi);
            const b = d.slot % nb;
            img.u64(node, heads[b]);
            heads[b] = node;
        }
        for (let b = 0; b < nb; b++) img.u64(buckets + b * 8, heads[b]);
        const P3 = img.alloc(0x48);
        img.u64(P3 + 8, BASE + 0x5A712E0);
        img.u64(P3 + 0x10, buckets);
        img.u64(P3 + 0x18, nb);
        img.u64(P3 + 0x28, PROP_COUNT);
        return P3;
    }
    function attachProps(avatar, values) {
        if (!propP3) propP3 = buildPropClassMap();
        const E = avatar.ptr || avatar;
        const arr = img.alloc(PROP_COUNT * 16);
        const slots = {};
        for (const d of PROP_DEFS) {
            const a = arr + d.slot * 16;
            slots[d.name] = a;
            const v = values[d.name];
            if (v === undefined || v === null) continue;
            if (d.tag === 1) { img.f64(a, v); img.u8(a + 8, 1); }
            else if (d.tag === 0) { img.s64(a, v); img.u8(a + 8, 0); }
            else {
                const payload = (v && typeof v === 'object' && typeof v.bytesHex === 'string') ? writeCppBytes(Buffer.from(v.bytesHex, 'hex')) : writeCppString(String(v));
                img.u64(a, payload); img.u8(a + 8, d.tag);
            }
        }
        const ds = img.alloc(0x28), shared = img.alloc(0x20), P1 = img.alloc(0x20), P2 = img.alloc(0x20), V = img.alloc(0x30);
        img.u64(E + 0x20, ds);
        img.u64(ds + 0x20, shared);
        img.u64(shared + 0x10, P1);
        img.u64(P1 + 0x00, P2); img.u64(P1 + 0x18, V);
        img.u64(V + 0x18, arr); img.u64(V + 0x20, arr + PROP_COUNT * 16);
        img.u64(P2 + 0x20, propP3);
        return { arr: arr, slots: slots };
    }

    // ---- types (core first, then ones with class dicts / bases) ----
    T.str = allocType('str'); T.bool = allocType('bool'); T.int = allocType('int'); T.float = allocType('float');
    T.list = allocType('list'); T.tuple = allocType('tuple'); T.dict = allocType('dict');
    T.module = allocType('module');
    T.LocalConfig = allocType('_LocalConfig', { flags: 0x561c, basicsize: 16, dictoffset: -1 });
    T.GObject = allocType('GObject');
    T.BattleRoyaleModel = allocType('BattleRoyaleModel');
    T.DeathMatchModel = allocType('DeathMatchModel');
    T.HelenBattleRoyaleModel = allocType('HelenBattleRoyaleModel');
    T.NoneType = allocType('NoneType');
    // Entity objects carry the asiocore property struct pointer at +0x20, so keep the inline attribute values
    // after 0x40 (an inline dict places values at obj + tp_basicsize).
    T.CombatAvatar = allocType('CombatAvatar', { basicsize: 0x40 });
    T.PlayerCombatAvatar = allocType('PlayerCombatAvatar', { basicsize: 0x40 });
    T.HelenBattleRoyaleRobot = allocType('HelenBattleRoyaleRobot', { basicsize: 0x40 });
    T.ClientEnv = allocType('ClientEnv');
    T.Space = allocType('Space');
    T.BotBase = allocType('BotBase', { flags: 0x200 });
    T.BattleUnitAvatar = allocType('BattleUnitAvatar', { base: T.BotBase.ptr, basicsize: 0x40 });
    pyBool(false); pyBool(true);   // fill the TRUE/FALSE singletons in place
    // tp_dict must be the real dict object: overwrite ob_type pointers inside TRUE/FALSE (built above with T.bool)
    setTypeDict(T.CombatAvatar, [['IsAvatar', TRUE], ['IsRobot', FALSE], ['IsCombatAvatar', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.PlayerCombatAvatar, [['IsAvatar', TRUE], ['IsRobot', FALSE], ['IsCombatAvatar', FALSE], ['IsPlayer', TRUE]]);
    setTypeDict(T.HelenBattleRoyaleRobot, [['IsAvatar', FALSE], ['IsRobot', TRUE], ['IsBattleRoyalRobot', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.BotBase, [['IsAvatar', TRUE], ['IsRobot', TRUE], ['IsBattleRoyalRobot', TRUE], ['IsPlayer', FALSE]]);
    setTypeDict(T.BattleUnitAvatar, [['IsPlayer', FALSE]]);
    setTypeKeys(T.GObject, ['_is_init_finished']);
    setTypeKeys(T.BattleRoyaleModel, ['model', '_skeleton']);
    setTypeKeys(T.DeathMatchModel, ['model', '_skeleton']);
    setTypeKeys(T.HelenBattleRoyaleModel, ['model', '_skeleton']);
    setTypeKeys(T.NoneType, []);
    setTypeKeys(T.CombatAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.PlayerCombatAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.HelenBattleRoyaleRobot, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.BattleUnitAvatar, ['is_in_team', 'ori_name', 'model']);
    setTypeKeys(T.ClientEnv, ['player', 'combat_player', 'space', 'camera']);
    setTypeKeys(T.Space, ['avatars', 'entities', 'lookup_entities', 'robots']);
    const NONE = inlineObj(T.NoneType, []);   // Python None singleton stand-in (type name NoneType)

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
    img.u64(rt + 0x68, 0x510);   // sysdict (persistent interp header, +8 vs local CPython)
    img.u64(rt + 0x60, 0x520);   // sys.modules
    const interp = img.alloc(0x600);
    img.u64(rt + 0x300, interp);

    // ---- skeletons / models / avatars ----
    // Full biped rigs have ~317-334 bones in the live game; fixtures use 320-bone rigs so the skeleton validation
    // (>= 128 bones + Pelvis/Neck/Spine + limb markers) accepts them and small rigs are rejected like on device.
    const skelMain = buildSkeleton(skeletonDefs(8, 320));     // FACIAL_head at index 8
    const skelBot = buildSkeleton(skeletonDefs(2, 320));      // head at index 2, 320 bones -> different cache entry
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
    // Property chains: enemy1 has live HP/name/faction, mate1 uses the long (heap) libc++ string form with UTF-8,
    // placeholder ph1 exercises ai_config_name fallback and faction -1; enemy2/bot/unit have no chain (fail-safe).
    const enemyProps = attachProps(enemyAv, { health: 75.0, max_health: 100.0, faction: 2, name: 'EnemyOne',
        ai_config_name: '', role_id: 'roleA', head_url: 'http://x', is_dying: 0 });
    const mateProps = attachProps(mateAv, { health: 100.0, max_health: 100.0, faction: 0,
        name: '長い名前のプレイヤー_荒野行動_テスト', ai_config_name: 'matecfg', role_id: 'roleB', head_url: 'http://y', is_dying: 0 });
    const phProps = attachProps(phAv, { health: 100.0, max_health: 100.0, faction: -1, name: '',
        ai_config_name: 'BotCfg', role_id: '', head_url: '', is_dying: 0 });
    // v1.0.6 bot names: some bots store CP932/Shift-JIS bytes in the std::string property (strict UTF-8 fails).
    // bot1 (short SSO form): 'ボット' = 83 7b 83 62 83 67; unit1 (long heap form): '荒野行動ボットプレイヤー長い名前'.
    const SJIS_BOT_NAME = 'ボット';
    const SJIS_LONG_NAME = '荒野行動ボットプレイヤー長い名前';
    const botProps = attachProps(botAv, { health: 80.0, max_health: 100.0, faction: -1, name: { bytesHex: '837b83628367' },
        ai_config_name: '', role_id: '', head_url: '', is_dying: 0 });
    const unitProps = attachProps(unitAv, { health: 100.0, max_health: 100.0, faction: -1,
        name: { bytesHex: '8d7296ec8d7393ae837b836283678376838c83438384815b92b782a296bc914f' },
        ai_config_name: '', role_id: '', head_url: '', is_dying: 0 });

    // ---- costume / fallback / component-scan skeletons (phase 9) ----
    const skelSmall = buildSkeleton([
        { name: 'Scene Root', local: [0, 0, 0] }, { name: 'attach_a', local: [0, 0.1, 0] },
        { name: 'attach_b', local: [0, 0.2, 0] }, { name: 'attach_c', local: [0, 0.3, 0] },
        { name: 'attach_d', local: [0, 0.4, 0] }, { name: 'attach_e', local: [0, 0.5, 0] }
    ]);
    // 319 bones: the full biped rig with FACIAL_head removed (some costume skeletons have no head bone at all).
    const skelCostume = buildSkeleton(skeletonDefs(8, 320).filter((d) => d.name !== 'FACIAL_head'));
    const skelFull = buildSkeleton(skeletonDefs(8, 320));
    const costumeModel = buildModel([3, 1, -12], [0, 0, 0], skelCostume,
        { attrSkeleton: skelSmall, components: [0, skelCostume.actor], slotBytes: { 'a1': 0x81 } });
    const fallbackModel = buildModel([3, 1, -13], [0, 0, 0], skelFull,
        { attrSkeleton: skelFull, components: [], slotBytes: {} });
    const scanModel = buildModel([3, 1, -14.5], [0, 0, 0], skelFull,
        { attrSkeleton: skelSmall, components: [0, skelSmall.actor, skelFull.actor], slotBytes: { 'a1': 0x81, 'a2': 0x82 } });
    const costumeAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', costumeModel.ptr]]);
    const fallbackAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', fallbackModel.ptr]]);
    const scanAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', scanModel.ptr]]);
    // v1.0.5: DeathMatchModel / HelenBattleRoyaleModel are accepted (*Model), _skeleton can be NoneType so the
    // entity component skeleton is used, and space.robots supplies bot candidates.
    const dmModel = buildModel([3, 1, -15], [0, 0, 0], skelFull,
        { modelType: T.DeathMatchModel, attrValue: NONE.ptr, attrSkeleton: null, components: [0, skelFull.actor], slotBytes: { 'a1': 0x81 } });
    const dmAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', dmModel.ptr]]);
    // skelBot was corrupted to NaN in section 6, so give the robot a fresh 18-bone rig (head at index 3).
    const skelRobot = buildSkeleton(skeletonDefs(3, 59));
    const robotModel = buildModel([4, 1, -11], [0, 0, 0], skelRobot,
        { modelType: T.HelenBattleRoyaleModel, attrValue: NONE.ptr, attrSkeleton: null, components: [0, skelRobot.actor], slotBytes: { 'a1': 0x81 } });
    const robotAv = inlineObj(T.HelenBattleRoyaleRobot, [['is_in_team', FALSE], ['ori_name', 0], ['model', robotModel.ptr]]);
    // v1.0.6 skeleton validation: a partial 80-bone rig that still carries biped names (Pelvis/Neck/Spine/...) is
    // NOT a full biped skeleton and must be rejected (live full rigs are 317-334 bones; bad individuals had 50/80).
    const skelPartial = buildSkeleton(skeletonDefs(8, 30));
    // partial primary (+0xa1) + full rig in another component slot (a2): the slot scan must choose the full rig.
    const partialPlusFullModel = buildModel([3, 1, -16], [0, 0, 0], skelPartial,
        { attrSkeleton: skelPartial, components: [0, skelPartial.actor, skelFull.actor], slotBytes: { 'a1': 0x81, 'a2': 0x82 } });
    const partialPlusFullAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', partialPlusFullModel.ptr]]);
    // Partial skeleton everywhere: rejected -> no bones (box fallback), retried after 1 s; later repaired below.
    const partialOnlyModel = buildModel([3, 1, -17], [0, 0, 0], skelPartial,
        { attrSkeleton: skelPartial, components: [0, skelPartial.actor], slotBytes: { 'a1': 0x81 } });
    const partialOnlyAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', partialOnlyModel.ptr]]);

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
        const robots = pyDict([]);
        return { avatars: avatars, entities: entities, lookup: lookup, robots: robots };
    }
    let world = buildWorld(true);
    const spaceObj = inlineObj(T.Space, [['avatars', world.avatars], ['entities', world.entities], ['lookup_entities', world.lookup], ['robots', world.robots]]);
    const genvObj = inlineObj(T.ClientEnv, [['player', 0], ['combat_player', selfAv.ptr], ['space', spaceObj.ptr], ['camera', 0]]);
    const builtins = pyDict([['genv', genvObj.ptr]]);
    img.u64(interp + 0x500, builtins);
    // gclient.config.LocalConfig fixture (managed-dict, real attr names from the 2027-01-02 device probe).
    const schemeA = pyDict([
        ['sight_sensitivity', pyInt(100)], ['sight_sensitivity_reddot', pyInt(80)], ['sight_sensitivity_2x', pyInt(50)],
        ['fire_sensitivity_2x', pyInt(40)], ['left_fire_sensitivity_2x', pyInt(30)], ['new_lookaround_sensitivity', pyInt(100)]
    ]);
    const schemeB = pyDict([['sight_sensitivity', pyInt(90)], ['sight_sensitivity_4x', pyInt(60)]]);
    const sensInfo = pyDict([['my_sensitivity', schemeA], ['my_second_sensitivity', schemeB]]);
    const lcDict = pyDict([
        ['sight_sensitivity', pyInt(85)], ['new_lookaround_sensitivity', pyInt(100)],
        ['sight_sensitivity_reddot', pyInt(80)], ['sight_sensitivity_2x', pyInt(50)],
        ['fire_sensitivity_2x', pyInt(40)], ['left_fire_sensitivity_2x', pyInt(30)],
        ['sight_sensitivity_mode', pyInt(1)], ['sight_sensitivity_house_mode', pyInt(0)],
        ['sensitivity_config_info', sensInfo]
    ]);
    const lcBlock = img.alloc(0x18 + 0x48), lcObj = lcBlock + 0x18;
    img.u64(lcObj - 0x18, lcDict); img.u64(lcObj + 8, T.LocalConfig.ptr);
    const configModuleDict = pyDict([['LocalConfig', lcObj]]);
    const configModule = img.alloc(0x40);
    img.u64(configModule + 8, T.module.ptr); img.u64(configModule + 0x10, configModuleDict);
    const modulesDict = pyDict([['gclient.config', configModule]]);
    const sysdict = pyDict([['modules', modulesDict]]);
    img.u64(interp + 0x510, sysdict);
    img.u64(interp + 0x520, modulesDict);

    Reflect.set(T, 'spaceObj', spaceObj);
    const mock = makeMem(img, PID, BASE);

    // ---- sandbox with a controllable clock ----
    const clock = { now: 10000000 };
    function FakeDate(...a) { return a.length ? new Date(...a) : new Date(clock.now); }
    FakeDate.now = () => clock.now; FakeDate.parse = Date.parse; FakeDate.UTC = Date.UTC; FakeDate.prototype = Date.prototype;
    const draws = [];
    const logs = [];
    let tickFn = null;
    const touchLog = [];
    const touchMock = { down: false, x: 0, y: 0, failNext: '', failCancelNext: false, downs: 0, moves: 0, ups: 0, cancels: 0,
        physicalActive: false, simulateCamera: false, camYaw: Math.PI, camPitch: 0, lastMoveX: undefined, lastMoveY: undefined };
    function setFixtureCam(yawRad, pitchRad) {
        var cp = Math.max(-1.2, Math.min(1.2, pitchRad)), cy = yawRad;
        var fx = Math.sin(cy) * Math.cos(cp), fy = Math.sin(cp), fz = Math.cos(cy) * Math.cos(cp);
        var rx = -fz, ry = 0, rz = fx, rn = Math.sqrt(rx * rx + rz * rz) || 1; rx /= rn; rz /= rn;
        var ux = -rz * fy, uy = rz * fx - rx * fz, uz = rx * fy;
        var un = Math.sqrt(ux * ux + uy * uy + uz * uz) || 1; ux /= un; uy /= un; uz /= un;
        var bx = -fx, by = -fy, bz = -fz;
        var m = [rx, ux, bx, ry, uy, by, rz, uz, bz];
        for (var i = 0; i < 9; i++) img.f32(cam + 0x434 + i * 4, m[i]);
        touchMock.camYaw = cy; touchMock.camPitch = cp;
    }
    const touchApi = {
        available() { return true; },
        physicalActive() { return !!touchMock.physicalActive; },
        down(x, y, opts) {
            touchLog.push({ m: 'down', x: x, y: y, id: opts && opts.id });
            if (touchMock.failNext === 'down') { touchMock.failNext = ''; return { ok: false, api: '', error: 'mock down failure' }; }
            touchMock.down = true; touchMock.x = x; touchMock.y = y; touchMock.downs++;
            touchMock.lastMoveX = x; touchMock.lastMoveY = y;
            return { ok: true, api: 'iohid_local', x: x, y: y, fingerId: (opts && opts.id) || 0 };
        },
        move(x, y, opts) {
            touchLog.push({ m: 'move', x: x, y: y, id: opts && opts.id });
            if (touchMock.failNext === 'move') { touchMock.failNext = ''; return { ok: false, api: '', error: 'mock move failure' }; }
            if (!touchMock.down) return { ok: false, api: '', error: 'move without down' };
            if (touchMock.simulateCamera) {
                // measured device gains at sens85: yaw -0.3006 deg/pt for dx, pitch -0.10958 deg/pt for dy
                var ddx = x - (touchMock.lastMoveX === undefined ? x : touchMock.lastMoveX);
                var ddy = y - (touchMock.lastMoveY === undefined ? y : touchMock.lastMoveY);
                touchMock.camYaw += (-0.3006 * ddx) * Math.PI / 180;
                touchMock.camPitch += (-0.10958 * ddy) * Math.PI / 180;
                setFixtureCam(touchMock.camYaw, touchMock.camPitch);
            }
            touchMock.x = x; touchMock.y = y; touchMock.moves++; touchMock.lastMoveX = x; touchMock.lastMoveY = y;
            return { ok: true, api: 'iohid_local', x: x, y: y };
        },
        up(x, y, opts) {
            touchLog.push({ m: 'up', x: x, y: y, id: opts && opts.id });
            if (touchMock.failNext === 'up') { touchMock.failNext = ''; return { ok: false, api: '', error: 'mock up failure' }; }
            touchMock.down = false; touchMock.ups++;
            return { ok: true, api: 'iohid_local', x: x, y: y };
        },
        cancel(opts) {
            touchLog.push({ m: 'cancel', opts: opts || null });
            touchMock.cancels++;
            if (touchMock.failCancelNext) { touchMock.failCancelNext = false; return { ok: false, api: '', error: 'mock cancel failure' }; }
            if (opts && (opts.id === undefined || opts.id === 6)) touchMock.down = false;
            return { ok: true, api: 'iohid_local', error: '', released: true, action: 'cancel' };
        },
        tap(x, y, dur) {
            touchLog.push({ m: 'tap', x: x, y: y, dur: dur });
            return { ok: true, api: 'iohid_local', x: x, y: y, released: true };
        },
        status() { return { ok: true, physicalActive: !!touchMock.physicalActive,
            physicalTouchCount: touchMock.physicalActive ? 1 : 0,
            physicalFingerIds: touchMock.physicalActive ? [9] : [],
            physicalDetect: { source: 'mock', active: !!touchMock.physicalActive, touchCount: touchMock.physicalActive ? 1 : 0,
                hidMonitor: { events: touchMock.physicalActive ? 3 : 0, digitizerEvents: touchMock.physicalActive ? 3 : 0, fingerEvents: touchMock.physicalActive ? 3 : 0, error: '' },
                enqueueHook: { events: 0, digitizerEvents: 0, fingerEvents: 0, error: '' }, tracker: { count: touchMock.physicalActive ? 1 : 0 }, error: '' },
            downFingers: touchMock.down ? [{ id: 6 }] : [], counts: { downs: touchMock.downs, ups: touchMock.ups, cancels: touchMock.cancels } }; }
    };
    const sandbox = {
        console, Date: FakeDate, Math, JSON, Map, Set, Uint8Array, DataView, Array, Object, String, Number, RegExp, isFinite, isNaN, parseInt, parseFloat,
        TextDecoder: (typeof TextDecoder === 'function') ? TextDecoder : undefined,
        pref: () => undefined,
        every: (sec, fn) => { tickFn = fn; return () => { tickFn = null; }; },
        onPrefs: () => {}, onSwitch: () => {}, log: (...a) => { logs.push(a.join(' ')); },
        overlay: {
            _shown: false,
            _resetCount: 0, _drawFail: 0, _statusOverride: null,
            _evalCalls: [], _evalReturn: true,
            show() { this._shown = true; return true; }, hide() { this._shown = false; },
            reset() { this._shown = false; this._resetCount++; }, shown() { return this._shown; },
            orientation() { return { rotation: 90, source: 'active', deviceOrientation: 3, statusBarOrientation: 4, activeInterfaceOrientation: 3, windowWidth: 402, windowHeight: 874, logicalWidth: 874, logicalHeight: 402, maximumFramesPerSecond: 120 }; },
            title() { return 'rdy=1;fps=59.8;draw=0.3;ops=40;rot=90;vw=402;vh=874;dpr=3'; },
            draw(scene) {
                if (this._drawFail > 0) { this._drawFail--; return false; }
                draws.push(typeof scene === 'string' ? JSON.parse(scene) : scene);
                return true;
            },
            eval(js) { this._evalCalls.push(String(js)); return this._evalReturn !== false; },
            status() { return this._statusOverride || { shown: this._shown }; },
        },
        mem: mock.mem,
        touch: touchApi,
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

    // 0. Fixes11 default showBones=false: lightweight head-only read path (no 15-joint cache / full boneMap).
    //    Skeleton chain + head index scan happen once per rig, then only the head bone (or neck fallback) is read.
    tick(0); tick(100); tick(100); tick(100); tick(100); tick(100);
    let st0 = status();
    const sc0 = scene();
    check('mem fixture: showBones defaults to OFF and uses head-only reads (no 15-joint skel cache, boneCount 0)',
        st0.config.showBones === false && st0.diag.headOnlyMode === true && st0.diag.skelRefreshes === 0 &&
        st0.config.captureProtection === '通常（スクショ・録画に映る）' && st0.capture && st0.capture.protected === false &&
        st0.entities.every((e) => e.hasSkeleton === false && e.boneCount === 0) &&
        st0.diag.skelReadTotal > 0 && st0.diag.skelReadTotal < 1400 &&
        st0.diag.headOnlyReads > 0 && st0.diag.headOnlyReads <= 5 && st0.diag.headReadsAvg <= 5,
        JSON.stringify({ showBones: st0.config.showBones, skelTotal: st0.diag.skelReadTotal, skelRefreshes: st0.diag.skelRefreshes, headAvg: st0.diag.headReadsAvg }));
    check('mem fixture: showBones=false draws no polylines, uses entity-height fallback boxes and head-only circles',
        !sc0.ops.some((o) => o.t === 'poly') && sc0.ops.filter((o) => o.t === 'circle').length === 5 &&
        sc0.ops.filter((o) => o.t === 'circle').every((o) => o.c.indexOf('rgba(255,59,48,') === 0) &&
        st0.drawnItems.every((d) => d.bones === 0 && d.box && d.box.b > d.box.t),
        JSON.stringify({ circles: sc0.ops.filter((o) => o.t === 'circle').length, items: st0.drawnItems.length }));
    const eHead0 = entById(st0, 'enemy1'), botHead0 = entById(st0, 'bot1');
    check('mem fixture: showBones=false head-only resolves real head (FACIAL_head index 8) and projects headPoint near x=437, y~163.9',
        eHead0 && eHead0.headOnlySkeleton === true && eHead0.hasSkeleton === false && eHead0.boneCount === 0 &&
        eHead0.headPoint && near(eHead0.headPoint[0], 437, 2.5) && eHead0.headPoint[1] > 158 && eHead0.headPoint[1] < 168 &&
        st0.diag.headOnlyReads > 0 && st0.diag.headReadsAvg > 0,
        JSON.stringify({ e: eHead0 && { ho: eHead0.headOnlySkeleton, hp: eHead0.headPoint, hs: eHead0.hasSkeleton }, reads: st0.diag.headOnlyReads, avg: st0.diag.headReadsAvg }));
    check('mem fixture: showBones=false head-only finds the bot rig head at index 2 (per-rig head index cache)',
        botHead0 && botHead0.headOnlySkeleton === true && botHead0.headPoint && near(botHead0.headPoint[0], 396.8, 3),
        JSON.stringify(botHead0 && { ho: botHead0.headOnlySkeleton, hp: botHead0.headPoint }));
    // ---- Fixes11 read gating: disabled settings and non-draw entities perform no corresponding reads ----
    const gDef = st0.propStats;
    check('gating: default wanted props = health,max_health,is_dying (state always tracked); attrs exclude ori_name/team/faction; names/faction cleared',
        gDef.wanted.join(',') === 'health,max_health,is_dying' && gDef.attrKeys.indexOf('ori_name') < 0 &&
        gDef.attrKeys.indexOf('team') < 0 && gDef.attrKeys.indexOf('faction') < 0 &&
        st0.entities.every((e) => e.propName === '' && e.faction === -1) &&
        st0.entities.every((e) => e.name === ''),
        JSON.stringify({ wanted: gDef.wanted, attrs: gDef.attrKeys }));
    // showHpBar OFF -> HP/state reads continue (dead exclusion + AutoAim need them) but no HP bars are drawn
    const healthG0 = status().propStats.healthReads;
    sandbox.espSetConfig({ showHpBar: false }); tick(600); let stG = status();
    check('gating: showHpBar OFF keeps health/is_dying state reads but draws no HP bars',
        stG.propStats.healthReads > healthG0 && stG.propStats.wanted.indexOf('health') >= 0 &&
        stG.propStats.wanted.indexOf('is_dying') >= 0 &&
        stG.entities.some((e) => e.hasHp === true) &&
        !scene().ops.some((o) => o.t === 'rect' && o.fill === true && (o.h === 2 || o.h === 3)),
        JSON.stringify({ before: healthG0, after: stG.propStats.healthReads, wanted: stG.propStats.wanted }));
    sandbox.espSetConfig({ showHpBar: true }); tick(600); stG = status();
    check('gating: showHpBar ON draws HP bars from the tracked health state',
        stG.entities.some((e) => e.hasHp === true && e.hp > 0) &&
        scene().ops.some((o) => o.t === 'rect' && o.fill === true && (o.h === 2 || o.h === 3)),
        JSON.stringify({ reads: stG.propStats.healthReads }));
    // showNames OFF -> no name/ai_config/role/head/is_dying reads; ON -> reads only for draw candidates
    const slotG0 = status().propStats.slotReads;
    sandbox.espSetConfig({ showNames: true }); tick(300); stG = status();
    check('gating: showNames ON adds name/ai_config_name/role_id/head_url/is_dying props and reads draw candidates',
        ['name', 'ai_config_name', 'role_id', 'head_url', 'is_dying'].every((k) => stG.propStats.wanted.indexOf(k) >= 0) &&
        stG.propStats.wanted.indexOf('faction') < 0 && entById(stG, 'enemy1').propName === 'EnemyOne' &&
        entById(stG, 'mate1').oriName === 'mate' && stG.propStats.slotReads > slotG0,
        JSON.stringify({ wanted: stG.propStats.wanted, e: entById(stG, 'enemy1').propName, slotReads: stG.propStats.slotReads }));
    sandbox.espSetConfig({ showNames: false }); tick(300); stG = status();
    const slotG1 = stG.propStats.slotReads, mapG1 = stG.propStats.mapBuilds;
    tick(300); stG = status();
    check('gating: showNames OFF clears names and drops name props (health/is_dying state reads continue)',
        stG.propStats.wanted.indexOf('name') < 0 && stG.propStats.wanted.indexOf('is_dying') >= 0 &&
        stG.entities.every((e) => e.propName === '' && e.name === '' && e.roleId === '' && e.headUrl === '') &&
        stG.propStats.attrKeys.indexOf('ori_name') < 0,
        JSON.stringify({ slotReads: stG.propStats.slotReads, before: slotG1, maps: stG.propStats.mapBuilds, wanted: stG.propStats.wanted }));
    // useTeamPalette OFF -> no faction reads; ON -> faction read (enemy1 faction 2)
    sandbox.espSetConfig({ useTeamPalette: true }); tick(300); stG = status();
    check('gating: useTeamPalette ON reads faction prop and attrs team/faction',
        stG.propStats.wanted.indexOf('faction') >= 0 && stG.propStats.attrKeys.indexOf('team') >= 0 &&
        stG.propStats.attrKeys.indexOf('faction') >= 0 && entById(stG, 'enemy1').faction === 2 &&
        entById(stG, 'mate1').faction === 0,
        JSON.stringify({ wanted: stG.propStats.wanted, e: entById(stG, 'enemy1').faction, m: entById(stG, 'mate1').faction }));
    sandbox.espSetConfig({ useTeamPalette: false }); tick(300); stG = status();
    check('gating: useTeamPalette OFF clears faction and drops it from wanted/attrs',
        stG.propStats.wanted.indexOf('faction') < 0 && stG.propStats.attrKeys.indexOf('team') < 0 &&
        stG.entities.every((e) => e.faction === -1),
        JSON.stringify({ wanted: stG.propStats.wanted }));
    // showBones=false && showHeadMarker=false -> zero skeleton/head chain/index/head reads
    sandbox.espSetConfig({ showBones: false, showHeadMarker: false }); tick(200);
    const skelOff0 = status().diag.skelReadTotal; tick(300); stG = status();
    check('gating: showBones=false + showHeadMarker=false performs zero skeleton/head reads and draws no circles/polylines',
        stG.diag.skelReadTotal === skelOff0 && !scene().ops.some((o) => o.t === 'poly' || o.t === 'circle') &&
        stG.entities.every((e) => e.headPoint === null && e.headOnlySkeleton === false),
        JSON.stringify({ before: skelOff0, after: stG.diag.skelReadTotal }));
    sandbox.espSetConfig({ showHeadMarker: true }); tick(300); stG = status();
    check('gating: re-enabling showHeadMarker resumes lightweight head-only reads and circles',
        stG.diag.skelReadTotal > skelOff0 && scene().ops.filter((o) => o.t === 'circle').length > 0 &&
        entById(stG, 'enemy1').headOnlySkeleton === true && !!entById(stG, 'enemy1').headPoint,
        JSON.stringify({ skel: stG.diag.skelReadTotal, hp: entById(stG, 'enemy1').headPoint }));
    // Only actual draw candidates read props/bones: with maxEntities=1 the drawn entity has props/head, the other
    // on-screen entities are skipped (no prop chain/map/slots, no skeleton/head reads).
    sandbox.espSetConfig({ maxEntities: 1, showHpBar: true, showNames: true, useTeamPalette: true, showHeadMarker: true });
    tick(400); stG = status();
    const drawnG = stG.drawnItems.map((d) => d.id);
    const drawnEntG = drawnG.length === 1 ? entById(stG, drawnG[0]) : null;
    const othersG = stG.entities.filter((e) => e.id !== 'self1' && drawnG.indexOf(e.id) < 0 && e.kind !== 'self');
    check('gating: maxEntities=1 draw-candidate gating (drawn has props/head, other on-screen entities do not)',
        stG.drawnItems.length === 1 && drawnEntG && drawnEntG.propMapOk === true && !!drawnEntG.headPoint &&
        othersG.length >= 2 && othersG.every((e) => e.propMapOk === false && e.propName === '' && e.hasHp === false &&
            e.headPoint === null && e.hasSkeleton === false && e.headOnlySkeleton === false),
        JSON.stringify({ drawn: drawnG, drawnOk: drawnEntG && { p: drawnEntG.propMapOk, h: !!drawnEntG.headPoint }, others: othersG.map((e) => ({ id: e.id, p: e.propMapOk, hp: !!e.headPoint, ho: e.headOnlySkeleton })) }));
    // Enable bones/names/team for the full pipeline checks below (and restore maxEntities).
    sandbox.espSetConfig({ maxEntities: 24, showBones: true, showNames: true, useTeamPalette: false, showHpBar: true, showHeadMarker: true });
    tick(1200); tick(1200); tick(300); tick(300); tick(300); tick(300);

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
    const statsOp1 = scene1.ops.find((o) => o.t === 'text' && /^5 players\s+60fps/.test(o.s));
    check('mem fixture: stats header is one compact line (size 10) on a dark chip with 5 players + FPS + breakdown 1 team / 2 enemy / 2 bot',
        !!statsOp1 && statsOp1.s === '5 players  60fps | team 1 | enemy 2 | bot 2' && statsOp1.size === 10 && statsOp1.align === 'left' && statsOp1.x === 8 && statsOp1.y === 12 &&
        scene1.ops.some((o) => o.t === 'rect' && o.fill === true && o.h === 16 && o.w > 100 && o.c === 'rgba(0,0,0,0.38)'),
        JSON.stringify(statsOp1));
    check('mem fixture: progress line reports avatars 6 and unresolved 1', texts().some((s) => s.indexOf('ESP: engine OK / cam OK / pos OK / avatars 6 (team 1, enemy 2, bot 2) / unresolved 1') === 0), texts().filter((s) => s.indexOf('ESP:') === 0).join(' | '));
    const snapLines1 = scene1.ops.filter((o) => o.t === 'line');
    const snapExpected = st.drawnItems.map((d) => {
        const hp = d.headPoint, w = d.box.r - d.box.l, h = d.box.b - d.box.t;
        if (hp) {
            let hr = Math.max(2.2, Math.min(14, h * 0.072));
            if (w > 0.5) hr = Math.max(2.2, Math.min(14, Math.min(h * 0.072, w * 0.42)));
            return { x: Math.max(d.box.l - hr, Math.min(d.box.r + hr, hp[0])), y: Math.max(d.box.t - hr, Math.min(d.box.t + h * 0.5, hp[1])) };
        }
        return { x: (d.box.l + d.box.r) / 2, y: d.box.t };
    });
    check('mem fixture: snap lines start at top centre (437,0) and end at the target head side (headPoint, same clamp as marker) — never at the box bottom/feet; painter order is far -> near (v1.1.26)',
        snapLines1.length === st.drawnItems.length && snapLines1.every((o, j) => {
            const i = st.drawnItems.length - 1 - j;      // drawEntitiesOps iterates the nearest-first list backwards
            return o.x1 === 437 && o.y1 === 0 &&
                Math.abs(o.x2 - snapExpected[i].x) <= 0.05 && Math.abs(o.y2 - snapExpected[i].y) <= 0.05 &&
                Math.abs(o.y2 - st.drawnItems[i].box.b) > 1;
        }) &&
        st.drawnItems.some((d) => !!d.headPoint) &&
        snapLines1.some((o, j) => { const i = st.drawnItems.length - 1 - j; return !!st.drawnItems[i].headPoint && Math.abs(o.y2 - st.drawnItems[i].headPoint[1]) <= 0.05 && Math.abs(o.y2 - st.drawnItems[i].box.t) > 0.2; }),
        JSON.stringify({ lines: snapLines1.length, drawn: st.drawnItems.length, expected: snapExpected, actual: snapLines1.map((o) => [o.x2, o.y2]), boxes: st.drawnItems.map((d) => [d.box.t, d.box.b]) }));
    // bone resolves: 320-bone rig with FACIAL_head at index 8; bot rig with head at index 2 -> per-skeleton map
    const enemyInfo = entById(st, 'enemy1'), botInfo = entById(st, 'bot1');
    check('mem fixture: FACIAL_head alias resolves head bone by name (index 8 of 320)', enemyInfo.boneCount === 320 && enemyInfo.boneIdx && enemyInfo.boneIdx.head === 8 && enemyInfo.boneIdx.lhand === 12 && enemyInfo.boneIdx.rfoot === 7, JSON.stringify(enemyInfo.boneIdx));
    check('mem fixture: bone map cache is per skeleton (bot head index 2 of 320)', botInfo.boneCount === 320 && botInfo.boneIdx && botInfo.boneIdx.head === 2 && botInfo.boneIdx.lhand === 12, JSON.stringify(botInfo.boneIdx));
    check('mem fixture: showBones ON uses the real head bone for headPoint (enemy1 ~437, ~163.9; bone box stays tight)',
        enemyInfo.headPoint && near(enemyInfo.headPoint[0], 437, 2.5) && enemyInfo.headPoint[1] > 158 && enemyInfo.headPoint[1] < 168 &&
        enemyInfo.hasSkeleton === true && enemyInfo.boneCount === 320,
        JSON.stringify(enemyInfo && { hp: enemyInfo.headPoint, c: enemyInfo.boneCount }));
    check('mem fixture: drawn items carry 15 projected joints and a box', st.drawnItems.every((d) => d.bones === 15 && d.box && d.box.r > d.box.l && d.box.b > d.box.t));
    // enemy at [3,1,-10] with camera [3,1,5]: logical x = 437; head world y=2.6 -> expected logical y 163.87, box top ~161.8, bottom ~200.6
    const eDraw = st.drawnItems.find((d) => d.id === 'enemy1');
    const enemyHeadChain = scene1.ops.filter((o) => o.t === 'poly' && o.pts.length === 6 && o.pts[0] === o.pts[2] && o.pts[2] === o.pts[4] &&
        Math.abs(o.pts[0] - 437) < 0.2 && Math.abs(o.pts[1] - 163.87) < 0.3 && o.pts[3] > o.pts[1] && o.pts[5] > o.pts[3]);
    check('mem fixture: W2S/bone projection matches the computed logical coordinates (head->neck->pelvis line starts at x=437,y~163.9) and head circle is red',
        enemyHeadChain.length > 0 && scene1.ops.filter((o) => o.t === 'circle').length === 5 &&
        scene1.ops.filter((o) => o.t === 'circle').every((o) => o.c.indexOf('rgba(255,59,48,') === 0),
        JSON.stringify({ chains: enemyHeadChain.length, poly: scene1.ops.filter((o) => o.t === 'poly').length, circles: scene1.ops.filter((o) => o.t === 'circle').length }));
    check('mem fixture: enemy box spans the projected skeleton (top ~161.8, bottom ~200.6)', near(eDraw.box.l + (eDraw.box.r - eDraw.box.l) / 2, 437, 2.5) && eDraw.box.t > 158 && eDraw.box.t < 166 && eDraw.box.b > 198 && eDraw.box.b < 203, JSON.stringify(eDraw.box));
    const mateDraw = st.drawnItems.find((d) => d.id === 'mate1'), botDraw = st.drawnItems.find((d) => d.id === 'bot1');
    check('mem fixture: teammate projects right of centre (~467.7)', near((mateDraw.box.l + mateDraw.box.r) / 2, 467.7, 3), JSON.stringify(mateDraw.box));
    check('mem fixture: bot projects left of centre (~396.8)', near((botDraw.box.l + botDraw.box.r) / 2, 396.8, 3), JSON.stringify(botDraw.box));
    check('mem fixture: overlay stays well under the 64 KiB scene cap', JSON.stringify(scene1).length < 65536, JSON.stringify(scene1).length + ' bytes');
    check('mem fixture: all memory reads are small (<=64 KiB) and inside user VA', mock.calls.maxHex <= 65536 && mock.calls.outOfRange === 0, 'maxHex=' + mock.calls.maxHex + ' bytesRead=' + mock.calls.hexBytes);
    // v1.0.5/v1.0.6 defaults / colours / thin style
    check('mem fixture: fixes18 defaults (updateHz 60 Canvas read loop, renderFps 60, boneHz 20, statsPosition topLeft, botColor #FF2D95, palette without teammate green)',
        st.config.updateHz === 60 && st.config.renderFps === '60' && st.config.boneHz === 20 && st.config.statsPosition === 'topLeft' && st.config.botColor === '#FF2D95' &&
        st.render.targetFps === 60 && st.render.maximumFramesPerSecond === 120 && scene1.targetFps === 60 &&
        !st.config.palette.some((c) => String(c).toLowerCase() === '#30d158') && st.config.palette.indexOf('#5AC8FA') >= 0,
        JSON.stringify({ hz: st.config.updateHz, render: st.config.renderFps, target: st.render.targetFps, boneHz: st.config.boneHz, stats: st.config.statsPosition, bot: st.config.botColor }));
    const corners1 = scene1.ops.filter((o) => o.t === 'corners');
    const teamCorners1 = corners1.filter((o) => !o.dash && typeof o.c === 'string' && o.c.indexOf('rgba(48,209,88,') === 0);
    const botCorners1 = corners1.filter((o) => Array.isArray(o.dash));
    check('mem fixture: teammate always green, bots dashed pink (#FF2D95, dash [4,3]), enemies white',
        corners1.length === 5 && teamCorners1.length === 1 && botCorners1.length === 2 &&
        botCorners1.every((o) => o.c.indexOf('rgba(255,45,149,') === 0 && o.dash[0] === 4 && o.dash[1] === 3) &&
        corners1.filter((o) => !o.dash && o.c.indexOf('rgba(255,255,255,') === 0).length === 2,
        JSON.stringify(corners1.map((o) => ({ dash: !!o.dash, c: o.c }))));
    const snap1 = scene1.ops.filter((o) => o.t === 'line');
    const poly1 = scene1.ops.filter((o) => o.t === 'poly');
    check('mem fixture: v1.1.26 style: corners lw 0.70-1.05 len 4.5-12, snap lw 1.0 alpha<=0.28, bones 3 polylines/entity (spine 6 + arms 14 + legs 14 pts, alpha 0.82*alpha, lw 0.55-0.95pt) + red head circles',
        corners1.every((o) => o.len >= 4.5 && o.len <= 12 && o.lw >= 0.70 && o.lw <= 1.05) &&
        snap1.length > 0 && snap1.every((o) => o.lw === 1.0 && parseFloat(o.c.split(',')[3]) <= 0.28) &&
        poly1.length === 5 * 3 && poly1.every((o) => o.lw >= 0.55 && o.lw <= 0.95 && parseFloat(o.c.split(',')[3]) <= 0.82 && (o.pts.length === 6 || o.pts.length === 14)) &&
        poly1.filter((o) => o.pts.length === 6 && o.pts[0] === o.pts[2] && o.pts[2] === o.pts[4]).length >= 5 &&
        poly1.filter((o) => o.pts.length === 14).length === 5 * 2 &&
        poly1.some((o) => parseFloat(o.c.split(',')[3]) >= 0.75) && scene1.ops.filter((o) => o.t === 'circle').length === 5 &&
        scene1.ops.filter((o) => o.t === 'circle').every((o) => o.c.indexOf('rgba(255,59,48,') === 0),
        JSON.stringify({ corner: corners1[0], snap: snap1[0], poly: poly1[0] }));
    check('mem fixture: HP bar fill is 2 pt (backdrop 3 pt)',
        scene1.ops.some((o) => o.t === 'rect' && o.fill === true && o.h === 2) &&
        scene1.ops.some((o) => o.t === 'rect' && o.fill === true && o.h === 3 && o.c.indexOf('rgba(0,0,0,') === 0));

    // 1b. asiocore property chain: HP / name / faction / role_id / head_url / is_dying + fail-safe.
    sandbox.espSetConfig({ useTeamPalette: true }); tick(300);
    st = status();
    const enemyProp = entById(st, 'enemy1'), mateProp = entById(st, 'mate1'), phProp = entById(st, 'ph1'), enemy2Prop = entById(st, 'enemy2');
    const longMateName = '長い名前のプレイヤー_荒野行動_テスト';
    check('mem fixture: prop chain resolves for CombatAvatar (propChainOk/propMapOk)',
        enemyProp.propChainOk === true && enemyProp.propMapOk === true && mateProp.propMapOk === true, JSON.stringify({ e: enemyProp.propMapOk, m: mateProp.propMapOk }));
    check('mem fixture: health/max_health read from tag-1 double slots (75/100 -> hp 0.75)',
        enemyProp.hasHp === true && enemyProp.hp === 0.75 && enemyProp.propHealth === 75 && enemyProp.propMaxHealth === 100,
        JSON.stringify({ hp: enemyProp.hp, ph: enemyProp.propHealth, pm: enemyProp.propMaxHealth }));
    check('mem fixture: tag-2 short string name (EnemyOne), tag-5 ai_config_name fallback, long UTF-8 libc++ string',
        enemyProp.propName === 'EnemyOne' && enemyProp.name === 'EnemyOne' && mateProp.propName === longMateName && mateProp.name === longMateName,
        JSON.stringify({ e: enemyProp.name, m: mateProp.name }));
    check('mem fixture: role_id/head_url/is_dying read from property slots',
        enemyProp.roleId === 'roleA' && enemyProp.headUrl === 'http://x' && enemyProp.isDying === false && mateProp.roleId === 'roleB' && mateProp.headUrl === 'http://y');
    check('mem fixture: faction property sets team id/palette key, -1 stays unset',
        enemyProp.faction === 2 && enemyProp.hasTeam === true && enemyProp.teamId === 2 &&
        mateProp.faction === 0 && mateProp.hasTeam === true && mateProp.teamId === 0 &&
        phProp.faction === -1 && phProp.hasTeam === false && phProp.teamId === 0 &&
        phProp.propMapOk === false && phProp.propName === '', JSON.stringify({ e: enemyProp.faction, m: mateProp.faction, p: phProp.faction }));
    check('mem fixture: missing property chain fails safe (-1 / empty)',
        enemy2Prop.propChainOk === false && enemy2Prop.propMapOk === false && enemy2Prop.propHealth === -1 &&
        enemy2Prop.propMaxHealth === -1 && enemy2Prop.faction === -1 && enemy2Prop.roleId === '' && enemy2Prop.headUrl === '' && enemy2Prop.hasHp === false,
        JSON.stringify({ ok: enemy2Prop.propMapOk, hp: enemy2Prop.propHealth, f: enemy2Prop.faction }));
    check('mem fixture: propStats reports class map build/slot reads/health reads',
        st.propStats && st.propStats.mapBuilds >= 1 && st.propStats.mapFails === 0 && st.propStats.classMaps >= 1 &&
        st.propStats.slotReads >= 8 && st.propStats.healthReads >= 2, JSON.stringify(st.propStats));
    // v1.0.6: Shift-JIS bot names (tag 2/5 libc++ std::string) decode as UTF-8 first, then CP932/Shift-JIS.
    const botProp = entById(st, 'bot1'), unitProp = entById(st, 'unit1');
    const hasSjisTextDecoder = (() => { try { return typeof TextDecoder === 'function' && !!new TextDecoder('shift_jis'); } catch (e) { return false; } })();
    check('mem fixture: Shift-JIS bot names decode (short SSO kana; long heap CP932 with TextDecoder or kana fallback)',
        botProp.propName === SJIS_BOT_NAME && !!unitProp.propName &&
        (hasSjisTextDecoder ? unitProp.propName === SJIS_LONG_NAME : unitProp.propName.indexOf('ボットプレイヤー') >= 0) &&
        mateProp.propName === longMateName,
        JSON.stringify({ bot: botProp.propName, unit: unitProp.propName, td: hasSjisTextDecoder }));
    // names stay hidden by default (showNames OFF)
    sandbox.espSetConfig({ showNames: false }); tick(300);
    check('mem fixture: property names are not drawn while showNames is OFF',
        !texts().some((s) => s === 'EnemyOne') && !texts().some((s) => s.indexOf('長い名前') === 0));
    // v1.0.5: HP is refreshed every ~250 ms (not every tick); changing hp/max slots becomes visible within 250 ms.
    tick(300);                                        // align lastHealthRead for all entities
    const healthReads0 = status().propStats.healthReads;
    tick(20); tick(20);
    const healthReads1 = status().propStats.healthReads;
    check('mem fixture: entityReadHealth is throttled to ~500 ms (no extra reads within 40 ms)',
        healthReads1 === healthReads0, JSON.stringify({ before: healthReads0, after: healthReads1 }));
    img.f64(enemyProps.slots.health, 25.0);
    img.f64(enemyProps.slots.max_health, 50.0);
    tick(550);
    st = status();
    let eNow = entById(st, 'enemy1');
    check('mem fixture: entityReadHealth updates HP within 500 ms (25/50 -> hp 0.5)',
        eNow.hasHp === true && eNow.hp === 0.5 && eNow.propHealth === 25 && eNow.propMaxHealth === 50 && st.propStats.healthReads > healthReads1,
        JSON.stringify({ hp: eNow.hp, ph: eNow.propHealth, pm: eNow.propMaxHealth }));
    // fixes12: a transient HP=0 right after spawn/reading is not treated as dead; sustained 0 for >300 ms is dead.
    img.f64(enemyProps.slots.health, 0.0);
    tick(520);
    st = status();
    eNow = entById(st, 'enemy1');
    check('mem fixture: transient HP=0 keeps the entity alive/drawn during the grace window',
        eNow.alive === true && st.drawnItems.some((d) => d.id === 'enemy1'),
        JSON.stringify({ alive: eNow.alive, hp: eNow.propHealth, drawn: st.drawnItems.map((d) => d.id) }));
    tick(700);
    st = status();
    eNow = entById(st, 'enemy1');
    check('mem fixture: sustained HP=0 (>300 ms) marks the entity dead and hides it',
        eNow.alive === false && !st.drawnItems.some((d) => d.id === 'enemy1'),
        JSON.stringify({ alive: eNow.alive, hp: eNow.propHealth, drawn: st.drawnItems.map((d) => d.id) }));
    img.f64(enemyProps.slots.health, 75.0);
    tick(600);
    st = status();
    check('mem fixture: entity becomes alive/drawn again when HP returns positive',
        entById(st, 'enemy1').alive === true && st.drawnItems.some((d) => d.id === 'enemy1'),
        JSON.stringify({ alive: entById(st, 'enemy1').alive }));
    // showNames ON displays the property name (truncated to 16 chars) for enemies and teammates
    sandbox.espSetConfig({ showNames: true }); tick(50);
    st = status();
    check('mem fixture: property names appear only when showNames is ON (short + UTF-8 long name ellipsized at 16 display cells)',
        texts().includes('EnemyOne') && texts().includes('長い名前のプレ…'), texts().filter((s) => s === 'EnemyOne' || s.indexOf('長い名前') === 0).join(' | '));
    check('mem fixture: is_dying property re-read on the 1.5 s static update',
        (img.s64(mateProps.slots.is_dying, 1), tick(1600), entById(status(), 'mate1').isDying === true));
    // faction -> team palette for enemies only (faction 2 -> palette[2] #FF9F0A); teammates stay green.
    sandbox.espSetConfig({ showNames: false, useTeamPalette: true }); tick(50);
    const paletteCorners = scene().ops.filter((o) => o.t === 'corners');
    check('mem fixture: faction 2 selects palette[2] (#FF9F0A) for enemies while teammates stay green when useTeamPalette is ON',
        paletteCorners.some((o) => typeof o.c === 'string' && o.c.indexOf('rgba(255,159,10,') === 0) &&
        paletteCorners.some((o) => !o.dash && o.c.indexOf('rgba(48,209,88,') === 0),
        JSON.stringify(paletteCorners.map((o) => ({ dash: !!o.dash, c: o.c }))));
    sandbox.espResetConfig(); sandbox.espSetConfig({ showBones: true, showNames: true, useTeamPalette: false }); tick(50);
    check('mem fixture: useTeamPalette OFF returns to the enemy colour',
        !scene().ops.some((o) => typeof o.c === 'string' && o.c.indexOf('rgba(255,159,10,') === 0));

    // 2. hideBots hides both the name-based robot and the class-flag bot.
    sandbox.espSetConfig({ hideBots: true }); tick(100);
    st = status();
    check('mem fixture: hideBots hides name-based and class-flag bots (drawn 3)', st.stats.drawn === 3 && !st.drawnItems.some((d) => d.id === 'bot1' || d.id === 'unit1'));
    sandbox.espResetConfig(); sandbox.espSetConfig({ showBones: true, showNames: true, useTeamPalette: false }); tick(100);

    // 3. Placeholder becomes a real BattleRoyaleModel -> resolved on the next static refresh (1 s), not stuck.
    phAv.slots.model = phAv.slots.model; // inline slot address unchanged
    const phModel = buildModel([3, 1, -6], [0, 0, -3], skelMain);         // world [3,1,-9]
    img.u64(phAv.slots.model, phModel.ptr);
    tick(1500);
    st = status();
    check('mem fixture: placeholder retried and resolved after model becomes BattleRoyaleModel', st.stats.unresolved === 0 && st.stats.avatars === 7 && st.stats.enemy === 3 && !!entById(st, 'ph1') && entById(st, 'ph1').hasModel === true && entById(st, 'ph1').world && near(entById(st, 'ph1').world[2], -9, 0.01), JSON.stringify(st.stats));
    check('mem fixture: resolved placeholder is now drawn (drawn 6)', st.stats.drawn === 6);
    check('mem fixture: resolved placeholder props read; empty name falls back to ai_config_name (BotCfg)',
        entById(st, 'ph1').propName === 'BotCfg' && entById(st, 'ph1').name === 'BotCfg', entById(st, 'ph1').propName);

    // 4. Model swap on an existing avatar (materialised split dict, value slot + version bumped).
    const enemyNewModel = buildModel([3, 2, -10], [0, 0, 0], skelMain);   // world [3,2,-10]
    img.u64(enemyAv.slots.model, enemyNewModel.ptr); bumpDict(enemyAv);
    tick(1500); tick(20);
    st = status();
    check('mem fixture: swapped avatar.model re-resolves (split dict value changed)', entById(st, 'enemy1').world && near(entById(st, 'enemy1').world[1], 2, 0.01) && entById(st, 'enemy1').world[2] === -10, JSON.stringify(entById(st, 'enemy1').world));

    // 5. Skeleton regeneration: actor component now points at a new pose/bone array (18 bones, head at 4).
    const skelEnemy2 = buildSkeleton(skeletonDefs(4, 320));
    img.u64(skelMain.actor + 0xD0, skelEnemy2.pose);
    tick(1500);
    st = status();
    const enemyRegen = entById(st, 'enemy1');
    check('mem fixture: regenerated skeleton chain re-resolves (boneCount 320, head index 4)', enemyRegen.boneCount === 320 && enemyRegen.boneIdx && enemyRegen.boneIdx.head === 4, JSON.stringify({ c: enemyRegen.boneCount, i: enemyRegen.boneIdx && enemyRegen.boneIdx.head }));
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

    // 9. Skeleton selection: entity Skeleton component (+0xa1 -> comps[idx]) preferred over the model _skeleton
    //    attribute; other component slots scanned; head bone optional (neck + 0.22 m model +Y fallback).
    const entities3 = pyDict([
        ['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['ph1', phAv.ptr], ['bot1', botAv.ptr], ['unit1', unitAv.ptr],
        ['mate1', mateAv.ptr], ['enemy2', enemy2Av.ptr], ['costume1', costumeAv.ptr],
        ['fallback1', fallbackAv.ptr], ['scan1', scanAv.ptr], ['dm1', dmAv.ptr],
        ['partial1', partialPlusFullAv.ptr], ['partial2', partialOnlyAv.ptr]
    ]);
    const lookup3 = pyDict([
        ['CombatAvatar', pyDict([['enemy1', enemyAv.ptr], ['ph1', phAv.ptr], ['enemy2', enemy2Av.ptr], ['mate1', mateAv.ptr],
            ['costume1', costumeAv.ptr], ['fallback1', fallbackAv.ptr], ['scan1', scanAv.ptr], ['dm1', dmAv.ptr],
            ['partial1', partialPlusFullAv.ptr], ['partial2', partialOnlyAv.ptr]])],
        ['PlayerCombatAvatar', pyDict([['self1', selfAv.ptr]])],
        ['HelenBattleRoyaleRobot', pyDict([['bot1', botAv.ptr]])],
        ['BattleUnitAvatar', pyDict([['unit1', unitAv.ptr]])],
    ]);
    // robot1 is ONLY in space.robots (not entities/lookup_entities): proves the robots enumeration path.
    const robots3 = pyDict([['robot1', robotAv.ptr]]);
    img.u64(spaceObj.slots.avatars, pyDict([['self1', selfAv.ptr], ['mate1', mateAv.ptr]]));
    img.u64(spaceObj.slots.entities, entities3);
    img.u64(spaceObj.slots.lookup_entities, lookup3);
    img.u64(spaceObj.slots.robots, robots3);
    // Several new rigs are discovered here; boneMapFor rate-limits new rig parses to one per 250 ms and
    // resolveSkeleton retries after 1 s, so advance time enough for all of them (costume, tiny attr, robot, 30-bone).
    tick(100); tick(1200); tick(1200); tick(1200); tick(1200); tick(1200); tick(1200);
    st = status();
    const costumeInfo = entById(st, 'costume1'), fallbackInfo = entById(st, 'fallback1'), scanInfo = entById(st, 'scan1');
    const dmInfo = entById(st, 'dm1'), robotInfo = entById(st, 'robot1');
    check('mem fixture: skeleton component (+0xa1 comps[idx]) preferred over a smaller _skeleton attribute',
        costumeInfo && costumeInfo.boneCount === 319 && costumeInfo.skeletonSource === 'comp' && costumeInfo.boneCount !== 6,
        JSON.stringify(costumeInfo && { c: costumeInfo.boneCount, s: costumeInfo.skeletonSource }));
    check('mem fixture: costume rig without a head bone resolves head=-1 and neck from the biped names',
        costumeInfo && costumeInfo.boneIdx && costumeInfo.boneIdx.head === -1 && costumeInfo.boneIdx.neck === 8 && costumeInfo.boneIdx.lhand === 11,
        JSON.stringify(costumeInfo && costumeInfo.boneIdx));
    const costumeDraw = st.drawnItems.find((d) => d.id === 'costume1');
    check('mem fixture: head is estimated from neck + 0.22 m model +Y for the headless rig',
        !!costumeDraw && costumeDraw.bones === 15 && costumeDraw.headApprox === true && costumeDraw.box && costumeDraw.box.t < costumeDraw.box.b,
        JSON.stringify(costumeDraw && { h: costumeDraw.headApprox, b: costumeDraw.bones, box: costumeDraw.box }));
    // head world y = entity y 1 + neck local y 1.4 + 0.22 = 2.62; camera origin y=1, depth 17, fov 60, LH 402 -> 167.82
    const costumeHeadChain = scene().ops.filter((o) => o.t === 'poly' && o.pts.length === 6 && o.pts[0] === o.pts[2] && o.pts[2] === o.pts[4] &&
        Math.abs(o.pts[0] - 437) < 0.2 && Math.abs(o.pts[1] - 167.82) < 0.5 && Math.abs(o.pts[3] - 172.33) < 0.5);
    check('mem fixture: synthetic head is the endpoint of the head->neck->pelvis line (x=437, y~167.8 -> neck ~172.3) and has a red head circle',
        costumeHeadChain.length > 0 && scene().ops.some((o) => o.t === 'circle' && o.c.indexOf('rgba(255,59,48,') === 0),
        scene().ops.filter((o) => o.t === 'poly' && o.pts.length === 6 && Math.abs(o.pts[0] - 437) < 0.2).slice(0, 8).map((o) => o.pts.join(',')).join(' | '));
    check('mem fixture: rigs with a head bone do not set headApprox',
        st.drawnItems.filter((d) => d.id === 'enemy1' || d.id === 'mate1').every((d) => d.headApprox === false));
    check('mem fixture: missing/invalid entity component falls back to the _skeleton attribute',
        fallbackInfo && fallbackInfo.boneCount === 320 && fallbackInfo.skeletonSource === 'attr' && fallbackInfo.boneIdx.head === 8,
        JSON.stringify(fallbackInfo && { c: fallbackInfo.boneCount, s: fallbackInfo.skeletonSource }));
    check('mem fixture: a tiny component at +0xa1 is rejected and the full biped skeleton is found in the slot scan',
        scanInfo && scanInfo.boneCount === 320 && scanInfo.skeletonSource === 'comp-scan' && scanInfo.boneIdx.head === 8,
        JSON.stringify(scanInfo && { c: scanInfo.boneCount, s: scanInfo.skeletonSource, h: scanInfo.boneIdx && scanInfo.boneIdx.head }));
    check('mem fixture: DeathMatchModel is accepted and _skeleton=NoneType still uses the entity component skeleton',
        dmInfo && dmInfo.modelResolved === true && dmInfo.hasModel === true && dmInfo.type === 'CombatAvatar' &&
        dmInfo.boneCount === 320 && dmInfo.skeletonSource === 'comp' && dmInfo.boneIdx && dmInfo.boneIdx.head === 8 &&
        dmInfo.propMapOk === false && dmInfo.propHealth === -1 && dmInfo.faction === -1,
        JSON.stringify(dmInfo && { mr: dmInfo.modelResolved, c: dmInfo.boneCount, s: dmInfo.skeletonSource, p: dmInfo.propMapOk }));
    check('mem fixture: space.robots is enumerated and HelenBattleRoyaleModel bots resolve via the component skeleton',
        robotInfo && robotInfo.kind === 'bot' && robotInfo.type === 'HelenBattleRoyaleRobot' && robotInfo.baseBot === true &&
        robotInfo.modelResolved === true && robotInfo.boneCount === 59 && robotInfo.skeletonSource === 'comp' &&
        robotInfo.boneIdx && robotInfo.boneIdx.head === 3 && st.py.robotsDictEntries === 1,
        JSON.stringify({ robot: robotInfo && { k: robotInfo.kind, mr: robotInfo.modelResolved, c: robotInfo.boneCount, s: robotInfo.skeletonSource }, robots: st.py.robotsDictEntries }));
    const robotDraw = st.drawnItems.find((d) => d.id === 'robot1');
    check('mem fixture: bot from space.robots is drawn as a bot with pink dashed corners',
        !!robotDraw && robotDraw.kind === 'bot' &&
        scene().ops.some((o) => o.t === 'corners' && Array.isArray(o.dash) && o.dash[0] === 4 && o.dash[1] === 3 &&
            typeof o.c === 'string' && o.c.indexOf('rgba(255,45,149,') === 0),
        JSON.stringify(robotDraw && { k: robotDraw.kind, box: robotDraw.box }));

    // 9a. v1.1.9 skeleton validation: 30-bone rigs below SKEL_MAJOR_MIN_BONES=40 are rejected; low-bone full rigs
    //     (>= 40 bones with biped markers, e.g. the 59-bone robot above) are accepted.
    const ppfInfo = entById(st, 'partial1'), poInfo = entById(st, 'partial2');
    check('mem fixture: 30-bone sub-threshold skeleton is rejected; the full rig in another component slot wins (comp-scan)',
        ppfInfo && ppfInfo.boneCount === 320 && ppfInfo.skeletonSource === 'comp-scan' && ppfInfo.boneIdx && ppfInfo.boneIdx.head === 8,
        JSON.stringify(ppfInfo && { c: ppfInfo.boneCount, s: ppfInfo.skeletonSource }));
    const poDraw = st.drawnItems.find((d) => d.id === 'partial2');
    check('mem fixture: sub-threshold-only skeleton is never adopted (boneCount 0, box fallback, no bones drawn)',
        poInfo && poInfo.boneCount === 0 && poInfo.hasSkeleton === false && poInfo.skeletonSource === '' &&
        !!poDraw && poDraw.bones === 0 && poDraw.box && poDraw.box.b > poDraw.box.t,
        JSON.stringify({ c: poInfo && poInfo.boneCount, s: poInfo && poInfo.skeletonSource, d: poDraw && { b: poDraw.bones, box: poDraw.box } }));
    // Repair: replace the partial Skeleton component with a full 320-bone rig -> retried after 1 s and resolved.
    img.u64(partialOnlyModel.compsArr + 8, skelFull.actor);
    tick(1500);
    st = status();
    const poFixed = entById(st, 'partial2');
    check('mem fixture: rejected skeleton is retried after 1 s and resolves once the full biped rig is available',
        poFixed && poFixed.boneCount === 320 && poFixed.skeletonSource === 'comp' && poFixed.boneIdx && poFixed.boneIdx.head === 8 &&
        st.drawnItems.some((d) => d.id === 'partial2' && d.bones === 15),
        JSON.stringify(poFixed && { c: poFixed.boneCount, s: poFixed.skeletonSource }));

    // 9b. v1.0.6 update-cost optimisation: bone-local cache (read at boneHz, re-projected every tick with the latest
    //     entity world/rot), read diagnostics in diag, and identical-scene overlay.draw skip.
    sandbox.espResetConfig(); sandbox.espSetConfig({ showBones: true, showNames: true, useTeamPalette: false, showHeadMarker: false });
    tick(300);                                          // toggle reset -> resolve models/skeletons and read all 15 locals
    st = status();
    const refreshReads = st.diag.readCalls, refreshSkelReads = st.diag.skelReads, refreshCount = st.diag.skelRefreshed;
    check('v1.0.6: bone-refresh tick reads 14-15 locals per drawn entity and reports diag counters',
        st.diag.boneHz === 20 && st.diag.boneIntervalMs >= 50 && refreshCount >= 5 &&
        refreshSkelReads >= 14 * refreshCount && st.diag.skelCached === 0 &&
        typeof st.loop.ms === 'number' && st.diag.skelReadTotal >= refreshSkelReads,
        JSON.stringify(st.diag));
    tick(20);                                           // 20 ms < 50 ms -> cached locals, zero bone-local reads
    st = status();
    const cachedReads = st.diag.readCalls, cachedSkelReads = st.diag.skelReads, cachedCount = st.diag.skelCached;
    check('v1.0.6: cached tick skips all bone-local reads and performs fewer total reads than a refresh tick',
        cachedSkelReads === 0 && st.diag.skelRefreshed === 0 && cachedCount >= 3 &&
        cachedReads <= refreshReads - 15 && st.diag.readCallsAvg > 0 && st.diag.readCallsMax >= refreshReads,
        JSON.stringify({ refreshReads, cachedReads, refreshSkelReads, cachedSkelReads, cachedCount, avg: st.diag.readCallsAvg }));
    // Cached locals are re-transformed with the latest entity world every tick (smooth positions, no extra reads).
    const enemyBoxBefore = (st.drawnItems.find((d) => d.id === 'enemy1') || {}).box;
    img.f32(enemyNewModel.ent + 0x7C + 4, 3);           // enemy1 world y 2 -> 3
    let enemyAfter = null, enemyBoxAfter = null, moved = false, cachedSkel = 0;
    for (let k = 0; k < 4 && !moved; k++) {
        tick(15);
        st = status();
        enemyAfter = entById(st, 'enemy1');
        enemyBoxAfter = (st.drawnItems.find((d) => d.id === 'enemy1') || {}).box;
        cachedSkel = st.diag.skelReads;
        if (enemyAfter && enemyAfter.world && near(enemyAfter.world[1], 3, 0.01) &&
            enemyBoxBefore && enemyBoxAfter && enemyBoxBefore.t - enemyBoxAfter.t > 10) moved = true;
    }
    check('v1.0.6: cached bone locals re-project with the latest entity world on a cached tick (box moves up, no bone reads)',
        !!(enemyAfter && enemyAfter.world && near(enemyAfter.world[1], 3, 0.01)) && cachedSkel === 0 &&
        !!enemyBoxBefore && !!enemyBoxAfter && enemyBoxBefore.t - enemyBoxAfter.t > 10,
        JSON.stringify({ before: enemyBoxBefore && enemyBoxBefore.t, after: enemyBoxAfter && enemyBoxAfter.t, skel: cachedSkel }));
    img.f32(enemyNewModel.ent + 0x7C + 4, 2);           // restore enemy1 world y
    tick(300);                                          // >= bone interval since the last refresh -> reads again
    st = status();
    check('v1.0.6: bone locals refresh again after the 50 ms bone interval',
        st.diag.skelReads >= 14 * st.diag.skelRefreshed && st.diag.skelRefreshed >= 5, JSON.stringify(st.diag));
    // Identical-scene draw skip (static / lobby). Demo scenes are never skipped.
    sandbox.espSetConfig({ showProgress: false });      // progress text contains loop Hz (fake-clock dependent)
    tick(100);
    st = status();
    const drawCount0 = st.diag.draws, skip0 = st.diag.drawSkipped;
    tick(5);                                            // static scene, 5 ms -> identical ops
    st = status();
    check('v1.0.6: identical scene skips overlay.draw (draws unchanged, skipped increments)',
        st.diag.draws === drawCount0 && st.diag.drawSkipped === skip0 + 1 &&
        st.draw.skipped === st.diag.drawSkipped && st.draw.draws === st.diag.draws,
        JSON.stringify({ d0: drawCount0, d: st.diag.draws, s0: skip0, s: st.diag.drawSkipped }));
    sandbox.espSetConfig({ boxStyle: 'box' }); tick(5);
    st = status();
    check('v1.0.6: a changed scene draws again after a skipped tick',
        st.diag.draws === drawCount0 + 1 && st.diag.drawSkipped === skip0 + 1, JSON.stringify({ d: st.diag.draws, s: st.diag.drawSkipped }));
    sandbox.espSetConfig({ boxStyle: 'corners' }); tick(5);
    sandbox.espDemo(true); tick(5); tick(5);
    st = status();
    check('v1.0.6: demo scenes are never skipped by the identical-scene optimisation',
        st.diag.draws === drawCount0 + 4 && st.diag.drawSkipped === skip0 + 1, JSON.stringify({ d: st.diag.draws, s: st.diag.drawSkipped }));
    sandbox.espDemo(false);

    // 10. JS overlay auto-recovery: 3 consecutive draw failures / stale renderer rotation / 5 s status log.
    sandbox.espResetConfig(); sandbox.espSetConfig({ showBones: true, showNames: true, useTeamPalette: false });
    const resetsBefore = sandbox.overlay._resetCount;
    sandbox.overlay._drawFail = 3;
    // Change the scene between ticks so overlay.draw is actually attempted (identical scenes are skipped).
    sandbox.espSetConfig({ boxStyle: 'box' }); tick(50);
    sandbox.espSetConfig({ boxStyle: 'corners' }); tick(50);
    sandbox.espSetConfig({ boxStyle: 'box' }); tick(50);
    st = status();
    check('mem fixture: 3 consecutive overlay.draw failures trigger overlay.reset()+show() recovery',
        sandbox.overlay._resetCount === resetsBefore + 1 && sandbox.overlay._shown === true &&
        st.draw && st.draw.recoverCount === 1 && st.draw.lastRecoverWhy.indexOf('draw fail') === 0,
        JSON.stringify(st.draw));
    check('mem fixture: recovery log is emitted once with the reason',
        logs.filter((l) => l.indexOf('[KnivesESP] overlay recovered #1 (draw fail') === 0).length === 1,
        logs.filter((l) => l.indexOf('recovered') >= 0).join(' | '));
    const drawsAfterRecover = draws.length;
    tick(50);
    check('mem fixture: draws pause for 1.2 s after recovery so the fresh WebView can load', draws.length === drawsAfterRecover);
    tick(1300);
    check('mem fixture: draws resume after the recovery pause', draws.length > drawsAfterRecover);
    sandbox.overlay._statusOverride = { shown: true, titleSeen: true, renderRotation: 0, fps: 59.8, drawFps: 59.5, ops: 40, lastTickAgeMs: 16, lastLinkTickAgeMs: 10, displayLinkTicks: 30, driver: 'CADisplayLink', displayLinkValid: true };
    tick(1100); tick(1100); tick(1100);
    st = status();
    check('mem fixture: stale renderer rotation (>1.5 s) triggers recovery too',
        st.draw && st.draw.recoverCount === 2 && st.draw.lastRecoverWhy.indexOf('stale render rot=0') === 0,
        JSON.stringify(st.draw));
    sandbox.overlay._statusOverride = null;
    tick(1500);
    logs.length = 0;
    tick(5100);
    tick(100);
    const statusLogs = logs.filter((l) => l.indexOf('[KnivesESP] engine=') === 0);
    check('mem fixture: periodic status log is throttled to every 5 s',
        statusLogs.length === 1 && statusLogs[0].indexOf('recovers=2') >= 0, statusLogs.join(' | '));

    // fixes17: a CADisplayLink that has never ticked (background app; overlay.status titleSeen=true but fps=0, ops=0,
    // renderRotation=0 initial, lastTickAgeMs=-1) must NOT be treated as a stale renderer rotation. Otherwise JS
    // reset()+show() loops every 1.5 s and keeps rebuilding the native renderer.
    const recBeforeNoTick = status().draw.recoverCount;
    const logBeforeNoTick = logs.length;
    sandbox.overlay._statusOverride = { shown: true, titleSeen: true, renderRotation: 0, fps: 0, drawFps: 0, ops: 0,
        lastTickAgeMs: -1, lastLinkTickAgeMs: -1, displayLinkTicks: 0, driver: 'CADisplayLink', displayLinkValid: true };
    // The title string in this fixture still parses as fps=59.8; nativeTickedFromStatus must rely on overlay.status().
    tick(1100); tick(1100); tick(1100); tick(1100);
    const stNoTick = status();
    check('mem fixture fixes17: native not ticked yet (overlay.status fps=0/ops=0/lastTickAgeMs=-1, titleSeen=true) never triggers stale-rotation recovery',
        stNoTick.draw.recoverCount === recBeforeNoTick && stNoTick.draw.recoverStreak === 2 &&
        stNoTick.render.nativeStarted === false && stNoTick.render.driver === 'CADisplayLink' &&
        !logs.slice(logBeforeNoTick).some((l) => l.indexOf('[KnivesESP] overlay recovered') === 0),
        JSON.stringify({ draw: stNoTick.draw, render: { fps: stNoTick.render.fps, nativeStarted: stNoTick.render.nativeStarted, driver: stNoTick.render.driver }, logs: logs.slice(logBeforeNoTick).filter((l) => l.indexOf('recovered') >= 0) }));
    // Once the native renderer actually ticks (fps>0 / lastTickAgeMs>=0) a genuinely stale renderRotation triggers
    // one recovery, and consecutive recoveries back off exponentially instead of looping.
    sandbox.overlay._statusOverride = { shown: true, titleSeen: true, renderRotation: 0, fps: 59.8, drawFps: 59.5, ops: 40,
        lastTickAgeMs: 16, lastLinkTickAgeMs: 10, displayLinkTicks: 30, driver: 'CADisplayLink', displayLinkValid: true };
    const recBeforeStale = status().draw.recoverCount;
    tick(1100); tick(1100); tick(1100);
    const stStale1 = status();
    check('mem fixture fixes17: native ticking + stale renderRotation still triggers recovery (timer/link healthy path)',
        stStale1.draw.recoverCount === recBeforeStale + 1 && stStale1.draw.recoverStreak === 3 &&
        stStale1.draw.recoverBackoffMs === 12000 && stStale1.draw.lastRecoverWhy.indexOf('stale render rot=0') === 0 &&
        stStale1.render.nativeStarted === true,
        JSON.stringify({ draw: stStale1.draw, nativeStarted: stStale1.render.nativeStarted }));
    tick(1100); tick(1100); tick(1100); tick(1100); tick(1100);
    const stStale2 = status();
    check('mem fixture fixes17: repeated stale-rotation recoveries back off (1.5s -> 3s -> 6s -> 12s -> 15s cap) with no rapid recover loop',
        stStale2.draw.recoverCount === recBeforeStale + 1 && stStale2.draw.recoverStreak === 3 &&
        stStale2.draw.recoverBackoffMs === 12000 &&
        /RECOVER_MAX_INTERVAL_MS = 15000/.test(tweakCode) && /RECOVER_STREAK_RESET_MS = 20000/.test(tweakCode),
        JSON.stringify(stStale2.draw));
    sandbox.overlay._statusOverride = null;
    tick(2000);
    tick(100);   // inside the 150 ms gather throttle window: leaves the next late-entity test its usual 100 ms phase

    // fixes12: a newly appearing placeholder CombatAvatar is polled at 250 ms, resolves quickly after the real
    // model syncs, and diagnostics report the detection latency (no 1.5-2.5 s blind window).
    const lateAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', GOBJ.ptr]]);
    const lateModel = buildModel([4, 1, -12], [0, 0, 0], skelMain);
    img.u64(spaceObj.slots.avatars, pyDict([['self1', selfAv.ptr]]));
    img.u64(spaceObj.slots.entities, pyDict([['self1', selfAv.ptr], ['late1', lateAv.ptr]]));
    img.u64(spaceObj.slots.lookup_entities, pyDict([['CombatAvatar', pyDict([['late1', lateAv.ptr]])],
        ['PlayerCombatAvatar', pyDict([['self1', selfAv.ptr]])]]));
    img.u64(spaceObj.slots.robots, pyDict([]));
    sandbox.espResetConfig(); sandbox.espSetConfig({ showBones: true, showNames: true, useTeamPalette: false });
    tick(30); tick(30); tick(30);
    let stLate = status();
    const latePend = entById(stLate, 'late1');
    check('mem fixture: new placeholder CombatAvatar is registered as pending/unresolved within ~100 ms',
        !!latePend && latePend.modelResolved === false && stLate.detect && stLate.detect.unresolved >= 1,
        JSON.stringify({ e: latePend && { mr: latePend.modelResolved }, detect: stLate.detect }));
    img.u64(lateAv.slots.model, lateModel.ptr);
    tick(100); tick(100); tick(100); tick(100);
    stLate = status();
    const lateInfo = entById(stLate, 'late1');
    check('mem fixture: new placeholder resolves to the real model within ~400 ms via 250 ms static polling',
        !!lateInfo && lateInfo.modelResolved === true && lateInfo.hasWorld === true &&
        stLate.drawnItems.some((d) => d.id === 'late1') &&
        lateInfo.resolveDelayMs >= 0 && lateInfo.resolveDelayMs < 600 &&
        stLate.detect && stLate.detect.lastDelayMs >= 0 && stLate.detect.lastDelayMs < 600,
        JSON.stringify({ e: lateInfo && { mr: lateInfo.modelResolved, rd: lateInfo.resolveDelayMs }, detect: stLate.detect, drawn: stLate.drawnItems.map((d) => d.id) }));

    // ---- Fixes16: candidate collapse recovery, stale dict/space caches, dict cache TTL, delete -> add ----
    const readU64At = (a) => { const b = img.read(a, 8); return Number(new DataView(b.buffer, b.byteOffset, 8).getBigUint64(0, true)); };
    const setDictEntryValue = (d, index, valPtr) => {
        const keys = readU64At(d + 0x20);
        const e = keys + 0x28 + index * 16;   // pyDict: kind 1 unicode-key entries, log2Index 3 (8 index bytes), stride 16
        img.u64(e + 8, valPtr);
    };
    function buildAoiWorld(rows) {
        const av = pyDict(rows.filter((r) => r[0] === 'self1' || r[0] === 'mate1'));
        const ent = pyDict(rows);
        const combat = pyDict(rows.filter((r) => r[0] !== 'self1' && r[0] !== 'bot1'));
        const lookup = pyDict([
            ['CombatAvatar', combat],
            ['PlayerCombatAvatar', pyDict([['self1', selfAv.ptr]])],
            ['HelenBattleRoyaleRobot', pyDict([['bot1', botAv.ptr]])],
        ]);
        const robots = pyDict([]);
        return { avatars: av, entities: ent, lookup: lookup, robots: robots, combatDict: combat };
    }
    function setSpaceWorld(w) {
        img.u64(spaceObj.slots.avatars, w.avatars);
        img.u64(spaceObj.slots.entities, w.entities);
        img.u64(spaceObj.slots.lookup_entities, w.lookup);
        img.u64(spaceObj.slots.robots, w.robots);
    }
    const baseRows = [['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['mate1', mateAv.ptr], ['bot1', botAv.ptr],
        ['ph1', phAv.ptr], ['enemy2', enemy2Av.ptr], ['unit1', unitAv.ptr]];
    // Healthy baseline: 7 candidates (self1 + 1 team + 3 enemies + 2 bots), drawn on screen.
    const recWorld1 = buildAoiWorld(baseRows);
    setSpaceWorld(recWorld1);
    tick(100); tick(100); tick(100); tick(100); tick(100); tick(1600); tick(100);
    let recSt = status();
    const recBase = recSt.detect.recoveryCount;
    check('mem fixture fixes16: healthy baseline for collapse recovery (7 avatars, drawn, detect diagnostics exposed)',
        recSt.stats.avatars === 7 && recSt.stats.drawn >= 5 && recSt.detect.lastHealthyAvatars === 7 &&
        typeof recSt.detect.prevAvatars === 'number' && recSt.py && typeof recSt.py.entitiesDictEntries === 'number' &&
        recSt.py.entitiesDictEntries === 7 && recSt.py.avatarsDictEntries === 2 &&
        recSt.detect.recoveryCooldownMs === 1600 && recSt.detect.recoveryWindowMs === 20000,
        JSON.stringify({ stats: recSt.stats, detect: recSt.detect, py: { a: recSt.py.avatarsDictEntries, e: recSt.py.entitiesDictEntries } }));

    // B1: stale dict pointers + stale space-slot cache (old dicts look recycled with keys=0; the real space slots
    // already point at fresh dicts). The next tick sees avatars 7 -> 0 while self/py/cam are alive: recovery clears
    // the caches, re-resolves genv/space, re-collects slots and immediately gathers the fresh dicts in the same tick.
    const recFresh = buildAoiWorld(baseRows);
    setSpaceWorld(recFresh);
    for (const d of [recWorld1.avatars, recWorld1.entities, recWorld1.lookup, recWorld1.robots]) img.u64(d + 0x20, 0);
    vm.runInContext('spaceState.slots = null; spaceState.lastCollectAt = ' + (clock.now + 100000) + ';', sandbox);
    const recLog1 = logs.length;
    tick(200);
    let recSt1 = status();
    const recLogs1 = logs.slice(recLog1);
    check('mem fixture fixes16: stale dict/space caches (7 -> 0) trigger candidate collapse recovery and recover in the same tick',
        recSt1.stats.avatars === 7 && recSt1.drawnItems.length >= 5 &&
        recSt1.detect.recoveryCount === recBase + 1 &&
        /^candidate collapse: avatars 7 -> 0 \(pending=0, unresolved=0, kind=(pending\+unresolved-only|avatars<=2), attempt=1\)/.test(recSt1.detect.lastRecoveryReason) &&
        recSt1.detect.prevAvatars === 7 && recSt1.detect.lastAvatars === 7 && recSt1.detect.lastHealthyAvatars === 7 &&
        recSt1.detect.recoveryPending === false && recSt1.detect.nextRecoveryInMs === 0 &&
        /^gather returned 7 candidates in \d+ms/.test(recSt1.detect.lastRecoveryResult) &&
        recSt1.py.entitiesDictEntries === 7 && recSt1.py.avatarsDictEntries === 2 && recSt1.py.lookupDictEntries === 3 &&
        recLogs1.some((l) => l.indexOf('[KnivesESP] candidate collapse: avatars 7 -> 0, forcing space/dict rescan') === 0) &&
        recLogs1.some((l) => l.indexOf('[KnivesESP] candidate recovery: gather returned 7 candidates immediately') === 0),
        JSON.stringify({ stats: recSt1.stats, detect: recSt1.detect, logs: recLogs1.filter((l) => l.indexOf('candidate') >= 0) }));

    // B2: if the rescan still returns nothing, retry with a cooldown (1.6 s) and exponential backoff instead of
    // re-solving every tick. The recovery eventually succeeds when fresh dicts appear and the stale space slot cache
    // is bypassed again.
    tick(1600);   // healthy ticks: advance past the cooldown, keep baseline 7 / lastHealthyAt fresh
    const recLog2 = logs.length;
    for (const d of [recFresh.avatars, recFresh.entities, recFresh.lookup, recFresh.robots]) img.u64(d + 0x20, 0);
    tick(200);
    let recSt2 = status();
    check('mem fixture fixes16: failed rescan schedules a retry with cooldown+backoff (no per-tick rescan)',
        recSt2.stats.avatars === 0 && recSt2.detect.recoveryCount === recBase + 2 &&
        recSt2.detect.recoveryPending === true && recSt2.detect.recoveryFailedAttempts === 1 &&
        recSt2.detect.nextRecoveryInMs > 1200 && recSt2.detect.nextRecoveryInMs <= 1600 &&
        /rescan returned 0 candidates; retry in 1600ms \(failedAttempts=1\)/.test(recSt2.detect.lastRecoveryResult) &&
        recSt2.detect.prevAvatars === 7 &&
        logs.slice(recLog2).some((l) => l.indexOf('[KnivesESP] candidate recovery: no candidates after rescan; retry in 1600ms (attempt 1, backoff=400ms)') === 0),
        JSON.stringify({ stats: recSt2.stats, detect: recSt2.detect, logs: logs.slice(recLog2).filter((l) => l.indexOf('candidate') >= 0) }));
    tick(300); tick(300); tick(300);
    recSt2 = status();
    check('mem fixture fixes16: while waiting for the retry, ticks do not force another rescan',
        recSt2.detect.recoveryCount === recBase + 2 && recSt2.detect.recoveryPending === true, JSON.stringify(recSt2.detect));
    tick(800);   // >= 1600 ms since attempt #1 -> attempt #2 fails; failedAttempts=2, backoff=800, delay=1600
    let recSt2b = status();
    check('mem fixture fixes16: retry #2 after cooldown fails and schedules next retry (failedAttempts=2, next~1600ms)',
        recSt2b.detect.recoveryCount === recBase + 3 && recSt2b.detect.recoveryFailedAttempts === 2 &&
        recSt2b.detect.recoveryPending === true && recSt2b.detect.nextRecoveryInMs > 1200 && recSt2b.detect.nextRecoveryInMs <= 1600 &&
        /retry in 1600ms \(failedAttempts=2\)/.test(recSt2b.detect.lastRecoveryResult), JSON.stringify(recSt2b.detect));
    tick(1650);  // attempt #3 fails: failedAttempts=3, backoff=1600, delay=1600
    let recSt2c = status();
    tick(1650);  // attempt #4 fails: failedAttempts=4, backoff=3200, delay=3200 (exponential backoff visible)
    let recSt2d = status();
    check('mem fixture fixes16: exponential backoff grows the retry delay after repeated failures (failedAttempts=4, next~3200ms)',
        recSt2c.detect.recoveryFailedAttempts === 3 && recSt2c.detect.recoveryCount === recBase + 4 &&
        recSt2d.detect.recoveryFailedAttempts === 4 && recSt2d.detect.recoveryCount === recBase + 5 &&
        recSt2d.detect.recoveryPending === true && recSt2d.detect.nextRecoveryInMs > 2800 && recSt2d.detect.nextRecoveryInMs <= 3200 &&
        /retry in 3200ms \(failedAttempts=4\)/.test(recSt2d.detect.lastRecoveryResult),
        JSON.stringify({ c: recSt2c.detect, d: recSt2d.detect }));
    // Fresh dicts appear and the stale slot cache is bypassed again; ticks before nextRecoveryAt must not rescan.
    tick(1000); tick(1000);
    const recFresh2 = buildAoiWorld(baseRows);
    setSpaceWorld(recFresh2);
    vm.runInContext('spaceState.slots = null; spaceState.lastCollectAt = ' + (clock.now + 100000) + ';', sandbox);
    tick(300); tick(300);
    let recSt2e = status();
    check('mem fixture fixes16: during the longer backoff window no retry/rescan happens and candidates stay collapsed (0)',
        recSt2e.detect.recoveryCount === recBase + 5 && recSt2e.stats.avatars === 0, JSON.stringify({ d: recSt2e.detect, s: recSt2e.stats }));
    const recLog3 = logs.length;
    tick(800);   // >= nextRecoveryAt -> recovery attempt #5 resets caches/space and gathers the fresh dicts
    // The long collapse pruned the old entityCache records, so the 7 returned candidates are registered through the
    // normal NEW_RECORD_BUDGET=2/tick path over the next 3 ticks.
    tick(0); tick(0); tick(0);
    let recSt3 = status();
    check('mem fixture fixes16: scheduled retry recovers after backoff when fresh space dicts become readable',
        recSt3.stats.avatars === 7 && recSt3.detect.recoveryCount === recBase + 6 &&
        recSt3.detect.recoveryPending === false && recSt3.detect.recoveryFailedAttempts === 0 &&
        recSt3.detect.recoveryAttempts === 0 && recSt3.detect.nextRecoveryInMs === 0 &&
        /^gather returned 7 candidates in \d+ms/.test(recSt3.detect.lastRecoveryResult) &&
        recSt3.detect.lastAvatars === 7 && recSt3.detect.lastHealthyAvatars === 7 &&
        logs.slice(recLog3).some((l) => l.indexOf('[KnivesESP] candidate collapse: avatars 7 -> 0, forcing space/dict rescan') === 0) &&
        logs.slice(recLog3).some((l) => l.indexOf('[KnivesESP] candidate recovery: gather returned 7 candidates immediately') === 0),
        JSON.stringify({ stats: recSt3.stats, detect: recSt3.detect, logs: logs.slice(recLog3).filter((l) => l.indexOf('candidate') >= 0) }));

    // B3: delete one avatar and add a brand-new one (normal AOI churn, count stays 7 -> no collapse recovery). The new
    // CombatAvatar is registered/resolved immediately (250 ms static polling) and drawn; the removed one is not drawn
    // after the 1.2 s freshness window.
    const addModel = buildModel([3, 1, -11], [0, 0, 0], skelMain);
    const newAv = inlineObj(T.CombatAvatar, [['is_in_team', FALSE], ['ori_name', 0], ['model', addModel.ptr]]);
    const rows3 = [['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['mate1', mateAv.ptr], ['bot1', botAv.ptr],
        ['ph1', phAv.ptr], ['enemy2', enemy2Av.ptr], ['new1', newAv.ptr]];
    const recWorld3 = buildAoiWorld(rows3);
    setSpaceWorld(recWorld3);
    tick(50); tick(100); tick(100); tick(150);
    const stAddEarly = status();
    const addEnt = entById(stAddEarly, 'new1');
    tick(1300);
    const stAdd = status();
    check('mem fixture fixes16: delete -> add: new CombatAvatar resolves/draws promptly and removed avatar disappears without collapse recovery',
        !!addEnt && addEnt.modelResolved === true && addEnt.hasWorld === true &&
        stAddEarly.drawnItems.some((d) => d.id === 'new1') &&
        stAdd.stats.avatars === 7 && stAdd.drawnItems.some((d) => d.id === 'new1') &&
        !stAdd.drawnItems.some((d) => d.id === 'unit1') &&
        stAdd.detect.recoveryCount === recBase + 6 && stAdd.detect.recoveryPending === false,
        JSON.stringify({ early: addEnt && { mr: addEnt.modelResolved, rd: addEnt.resolveDelayMs, hw: addEnt.hasWorld }, earlyDrawn: stAddEarly.drawnItems.map((d) => d.id), stats: stAdd.stats, drawn: stAdd.drawnItems.map((d) => d.id), rec: stAdd.detect.recoveryCount }));

    // B4: dict cache TTL. Mutate the mate1 entries to self in avatars/entities/lookup_entities in place WITHOUT bumping
    // dict version/keys/values/used (a missed version update / reused dict pointer). Within the 2 s TTL the old cached
    // snapshot is still used; after the TTL the dicts are re-scanned, candidateCache rebuilds on the new scanSeq and
    // mate1 disappears (candidate 7 -> 6) without triggering collapse recovery.
    setDictEntryValue(recWorld3.avatars, 1, selfAv.ptr);   // [self1, mate1] -> [self1, self1]
    setDictEntryValue(recWorld3.entities, 2, selfAv.ptr);  // [self1, enemy1, mate1, ...] -> self1
    setDictEntryValue(recWorld3.combatDict, 1, selfAv.ptr); // CombatAvatar [enemy1, mate1, ph1, enemy2, new1] -> self1
    tick(200);   // > gather throttle (150 ms), < dict TTL (2000 ms): cached entries still list mate1
    const stTtlBefore = status();
    tick(2100);  // > 2 s TTL: every dict is re-scanned; candidateCache rebuilds; mate1 is gone
    const stTtlAfter = status();
    check('mem fixture fixes16: dict cache TTL re-scans in-place-mutated dicts after 2 s and candidateCache rebuilds (mate1 disappears, no collapse recovery)',
        stTtlBefore.stats.avatars === 7 && stTtlBefore.drawnItems.some((d) => d.id === 'mate1') &&
        stTtlAfter.stats.avatars === 6 && stTtlAfter.detect.lastAvatars === 6 &&
        !stTtlAfter.drawnItems.some((d) => d.id === 'mate1') &&
        stTtlAfter.entities.some((e) => e.id === 'mate1' && e.lastSeenAgeMs > 1200) &&
        stTtlAfter.detect.recoveryCount === recBase + 6 &&
        stTtlAfter.py.dictCacheTtlMs === 2000 && stTtlAfter.py.dictScanCacheSize >= 3,
        JSON.stringify({ before: stTtlBefore.stats, after: stTtlAfter.stats, afterDrawn: stTtlAfter.drawnItems.map((d) => d.id), py: { ttl: stTtlAfter.py.dictCacheTtlMs, scans: stTtlAfter.py.dictScanCacheSize }, rec: stTtlAfter.detect.recoveryCount }));

    // B5: updateSpace no longer keeps the previous dict pointer when a slot value becomes NULL (0): the pointer is
    // cleared and slots are re-collected, so a removed space attribute cannot stay pinned to a stale dict.
    img.u64(spaceObj.slots.lookup_entities, 0);
    tick(300);
    const stNullSlot = status();
    img.u64(spaceObj.slots.lookup_entities, recWorld3.lookup);
    tick(300);
    const stRestoredSlot = status();
    check('mem fixture fixes16: updateSpace clears a NULL slot value instead of keeping a stale dict pointer, and picks the pointer up again when restored',
        stNullSlot.py.lookupDict === '' && stNullSlot.py.lookupDictEntries === 0 &&
        stNullSlot.stats.avatars === 6 && stNullSlot.detect.recoveryCount === recBase + 6 &&
        /^0x/.test(stRestoredSlot.py.lookupDict) && stRestoredSlot.py.lookupDictEntries === 3 &&
        stRestoredSlot.stats.avatars === 6,
        JSON.stringify({ nullSlot: { lookup: stNullSlot.py.lookupDict, entries: stNullSlot.py.lookupDictEntries, stats: stNullSlot.stats }, restored: { lookup: stRestoredSlot.py.lookupDict, entries: stRestoredSlot.py.lookupDictEntries, stats: stRestoredSlot.stats } }));

    // B6: gradual decay. 6 avatars -> 3 avatars is not a collapse yet (baseline peak 6 is kept, lastHealthyAt refreshed),
    // then 3 -> 2 (self + bot still in lookup) is <=2 and within the healthy window, so the collapse recovery still
    // triggers using the last healthy peak (avatars 6 -> 2) instead of losing the baseline at 3.
    setSpaceWorld(buildAoiWorld([['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['bot1', botAv.ptr]]));
    tick(200); tick(200);
    const stDecay = status();
    const decayLog = logs.length;
    setSpaceWorld(buildAoiWorld([['self1', selfAv.ptr]]));
    tick(200);
    const stDecayRec = status();
    check('mem fixture fixes16: gradual decay (6 -> 3 -> 2) keeps the >=4 healthy peak baseline and still triggers recovery at <=2',
        stDecay.stats.avatars === 3 && stDecay.detect.lastHealthyAvatars === 6 && stDecay.detect.recoveryCount === recBase + 6 &&
        stDecayRec.stats.avatars === 2 && stDecayRec.detect.recoveryCount === recBase + 7 &&
        /^candidate collapse: avatars 6 -> 2 \(/.test(stDecayRec.detect.lastRecoveryReason) &&
        stDecayRec.detect.prevAvatars === 3 && stDecayRec.detect.lastAvatars === 2 &&
        logs.slice(decayLog).some((l) => l.indexOf('[KnivesESP] candidate collapse: avatars 6 -> 2, forcing space/dict rescan') === 0),
        JSON.stringify({ decay: stDecay.stats, rec: stDecayRec.stats, detect: stDecayRec.detect, logs: logs.slice(decayLog).filter((l) => l.indexOf('candidate') >= 0) }));

    // ---- Fixes18/19: async read loop (updateHz 120) publishes the newest scene every read tick (no 15 ms thinning) ----
    // Demo scenes change every tick, so every publish calls overlay.draw. With updateHz=120 (8.5 ms ticks) the read
    // loop runs 12 ticks and builds/publishes 12 scenes immediately (latest overwrite; JS publishCoalesced stays 0);
    // the read loop itself is never blocked by drawing. Native/WebView still coalesce/send latest-only at their side.
    sandbox.overlay._statusOverride = { shown: true, mode: 'native', renderer: 'native', driver: 'CADisplayLink', titleSeen: true,
        fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40, lastTickAgeMs: -1, renderRotation: 90 };
    sandbox.espDemo(true);
    sandbox.espSetConfig({ updateHz: 120, showProgress: false });
    tick(0);
    const pubBase = status();
    const drawsPub0 = draws.length;
    for (let i = 0; i < 12; i++) tick(8.5);
    const pubSt = status();
    const pubDraws = draws.length - drawsPub0;
    const pubScene = draws[draws.length - 1];
    check('mem fixture fixes19: updateHz=120 read loop publishes every tick (12 built and 12 published scenes, 0 JS coalesce, publish interval 0) and scenes carry loopHz',
        pubDraws === 12 && pubSt.draw.builtScenes - pubBase.draw.builtScenes === 12 &&
        pubSt.draw.publishedScenes - pubBase.draw.publishedScenes === 12 &&
        pubSt.draw.publishCoalesced - pubBase.draw.publishCoalesced === 0 &&
        pubSt.loop.ticks - pubBase.loop.ticks === 12 &&
        pubSt.render.publishMaxHz === 60 && pubSt.render.publishIntervalMs === 0 &&
        pubSt.render.builtScenes === pubSt.draw.builtScenes && pubSt.render.publishedScenes === pubSt.draw.publishedScenes &&
        pubSt.render.publishCoalesced === pubSt.draw.publishCoalesced &&
        !!pubScene && typeof pubScene.loopHz === 'number' && pubSt.render.pendingPublish === false,
        JSON.stringify({ draws: pubDraws, base: { b: pubBase.draw.builtScenes, p: pubBase.draw.publishedScenes, c: pubBase.draw.publishCoalesced, t: pubBase.loop.ticks }, now: { b: pubSt.draw.builtScenes, p: pubSt.draw.publishedScenes, c: pubSt.draw.publishCoalesced, t: pubSt.loop.ticks }, r: { hz: pubSt.render.publishMaxHz, iv: pubSt.render.publishIntervalMs } }));
    // Low-latency publish: 3 more 8.5 ms ticks publish 3 scenes immediately; the pending slot is never left behind.
    const drawsEvery0 = draws.length, builtEvery0 = pubSt.draw.builtScenes, pubEvery0 = pubSt.draw.publishedScenes, coalEvery0 = pubSt.draw.publishCoalesced;
    tick(8.5); tick(8.5); tick(8.5);
    const pubEvery = status();
    check('mem fixture fixes19: publish every read tick (no 15ms thinning): 3 ticks at 8.5ms -> 3 immediate draws, 0 JS coalesce, no pending scene left',
        draws.length === drawsEvery0 + 3 && pubEvery.draw.builtScenes === builtEvery0 + 3 &&
        pubEvery.draw.publishedScenes === pubEvery0 + 3 && pubEvery.draw.publishCoalesced === coalEvery0 &&
        pubEvery.render.publishIntervalMs === 0 && pubEvery.render.pendingPublish === false,
        JSON.stringify({ d: draws.length - drawsEvery0, b: pubEvery.draw.builtScenes - builtEvery0, p: pubEvery.draw.publishedScenes - pubEvery0, c: pubEvery.draw.publishCoalesced - coalEvery0, pend: pubEvery.render.pendingPublish }));
    // fixes19 old-native webview fallback: without sendEngine, publishes go directly through overlay.eval
    // (completionHandler:nil path) instead of the completion-gated fixes18 draw_json; overlay.draw is not called.
    const drawsOld0 = draws.length, evalOld0 = sandbox.overlay._evalCalls.length;
    const recoverOld0 = status().draw.recoverCount;
    sandbox.overlay._statusOverride = { shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF', titleSeen: true,
        fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40, lastTickAgeMs: -1, renderRotation: 90 };
    sandbox.espSetConfig({ updateHz: 60 });
    tick(520);
    const evalSt = status();
    const lastEval = sandbox.overlay._evalCalls[sandbox.overlay._evalCalls.length - 1] || '';
    check('mem fixture fixes19: old fixes18 webview status (no sendEngine) sends newest scene through overlay.eval(window.__frame(...)) immediately (no completion gating, overlay.draw untouched)',
        sandbox.overlay._evalCalls.length === evalOld0 + 1 && draws.length === drawsOld0 &&
        /^window\.__frame\(\{/.test(lastEval) && /"loopHz":/.test(lastEval) && /"ops":\[/.test(lastEval) &&
        evalSt.render.sendEngine === '' && evalSt.draw.publishedScenes >= 1 &&
        evalSt.draw.recoverCount === recoverOld0 && evalSt.draw.failStreak === 0,
        JSON.stringify({ evals: sandbox.overlay._evalCalls.length - evalOld0, draws: draws.length - drawsOld0, head: lastEval.slice(0, 40), st: evalSt.draw }));
    // new native webview status: the latency hotfix eval route is still the official WebView path (completionHandler:nil);
    // overlay.draw is only the fallback, so eval is used and draw is not called.
    const drawsNew0 = draws.length, evalNew0 = sandbox.overlay._evalCalls.length;
    sandbox.overlay._statusOverride = { shown: true, mode: 'webview', renderer: 'webview', driver: 'rAF', titleSeen: true,
        sendEngine: 'latest-60hz-nil-completion', engine: 'latest-scene-coalesce',
        fps: 59.8, drawFps: 59.5, targetFps: 60, ops: 40, lastTickAgeMs: -1, renderRotation: 90 };
    tick(520);
    const newSt = status();
    check('mem fixture fixes19: new native WebView status (sendEngine=latest-60hz-nil-completion) still publishes via overlay.eval(window.__frame(...)) direct (latency hotfix) and does not call overlay.draw',
        draws.length === drawsNew0 && sandbox.overlay._evalCalls.length === evalNew0 + 1 &&
        newSt.render.sendEngine === 'latest-60hz-nil-completion' && newSt.render.inFlight === false &&
        newSt.render.pendingPublish === false &&
        /^window\.__frame\(\{/.test(sandbox.overlay._evalCalls[sandbox.overlay._evalCalls.length - 1] || ''),
        JSON.stringify({ draws: draws.length - drawsNew0, evals: sandbox.overlay._evalCalls.length - evalNew0, rend: newSt.render }));
    sandbox.espDemo(false);
    sandbox.espResetConfig();
    sandbox.overlay._statusOverride = null;
    tick(20);

    // ---- Fixes19 prediction integration (fake memory: moving camera origin + moving enemy1) ----
    sandbox.espSetConfig({ predictionMs: 0, updateHz: 60, showProgress: false });
    setSpaceWorld(buildAoiWorld([['self1', selfAv.ptr], ['enemy1', enemyAv.ptr]]));
    img.f32(cam + 0x7C, 0);
    img.f32(enemyNewModel.ent + 0x7C + 4, 2);
    tick(200); tick(200);
    sandbox.espSetConfig({ predictionMs: 35, updateHz: 60, showProgress: false });
    vm.runInContext('resetCameraPrediction("test", 0); predictionStats.entityResetCount = 0;', sandbox);
    let camFx = 0;
    for (let k = 1; k <= 4; k++) {
        camFx += 0.06;                                      // 3.6 m/s at 60 Hz
        img.f32(cam + 0x7C, camFx);
        img.f32(enemyNewModel.ent + 0x7C + 4, 2 + k * 0.05); // enemy1 y moves +3 m/s
        tick(16.67);
    }
    let pst = status();
    const pen = entById(pst, 'enemy1');
    const camP = pst.cam && pst.cam.predicted;
    check('mem fixture fixes19 prediction integration: moving camera origin + enemy velocity are EMA-estimated; camera/entity projections lead raw while raw cam/world/distance stay raw',
        pst.predictEnabled === true && pst.predictMs === 35 && pst.prediction.cameraPredicted === true &&
        pst.prediction.camOriginSpeed > 1 && !!camP && camP.origin[0] > pst.cam.origin[0] &&
        Math.abs(pst.cam.origin[0] - (3 + camFx)) < 1e-3 &&
        !!pen && pen.velValid === true && pen.predActive === true && pen.predWorld[1] > pen.world[1] &&
        Math.abs(pen.world[1] - (2 + 4 * 0.05)) < 0.02 &&
        pst.prediction.entityPredicted >= 1 && pst.prediction.entityResetCount === 0 &&
        pst.render.predictEnabled === true && pst.render.predictMs === 35 &&
        pst.draw.predictEnabled === true && pst.draw.predictedEntities >= 1,
        JSON.stringify({ cam: pst.cam && { o: pst.cam.origin, p: camP && camP.origin }, pred: pst.prediction, enemy: pen && { world: pen.world, predWorld: pen.predWorld, vel: pen.vel, velValid: pen.velValid, predActive: pen.predActive, rawOnScreen: pen.rawOnScreen } }));
    sandbox.espSetConfig({ predictionMs: 0 });
    img.f32(cam + 0x7C, camFx + 0.06);
    img.f32(enemyNewModel.ent + 0x7C + 4, 2 + 5 * 0.05);
    tick(16.67);
    pst = status();
    const penOff = entById(pst, 'enemy1');
    check('mem fixture fixes19 prediction: predictionMs=0 disables camera/entity prediction (predActive false, raw/w2s raw, cameraPredicted false) and status reports predictEnabled=false',
        pst.predictEnabled === false && pst.prediction.enabled === false && pst.prediction.cameraPredicted === false &&
        pst.cam && !pst.cam.predicted && !!penOff && penOff.velValid === false && penOff.predActive === false &&
        Math.abs(penOff.predWorld[1] - penOff.world[1]) < 1e-6 && pst.prediction.entityPredicted === 0 &&
        pst.render.predictEnabled === false && pst.render.predictMs === 0,
        JSON.stringify({ pred: pst.prediction, camPred: pst.cam && pst.cam.predicted, enemy: penOff && { w: penOff.predWorld, world: penOff.world, velValid: penOff.velValid, predActive: penOff.predActive } }));
    sandbox.espResetConfig();

    // 8. AutoAim v1.1.19 memory fixture: safe centre drag + recenter, predicted base + lead, PD control + calibration,
    //    UI pause, ADS continue, switching/cycle/clear/override, physical touch, no-progress guard, filters/dead.
    img.u64(enemyAv.slots.model, enemyModel.ptr); bumpDict(enemyAv);
    img.f64(enemyProps.slots.health, 75.0); img.f64(enemyProps.slots.max_health, 100.0); img.s64(enemyProps.slots.is_dying, 0);
    img.f32(cam + 0x7C, 0); img.f32(cam + 0x80, 1); img.f32(cam + 0x84, 0);
    img.f32(cam + 0x46C, 60);
    setFixtureCam(Math.PI, 0);
    setSpaceWorld(buildAoiWorld([['self1', selfAv.ptr], ['enemy1', enemyAv.ptr], ['mate1', mateAv.ptr], ['bot1', botAv.ptr]]));
    touchLog.length = 0; touchMock.down = false; touchMock.failNext = ''; touchMock.downs = 0; touchMock.moves = 0; touchMock.ups = 0; touchMock.cancels = 0;
    touchMock.physicalActive = false; touchMock.simulateCamera = true; touchMock.camYaw = Math.PI; touchMock.camPitch = 0; touchMock.lastMoveX = undefined; touchMock.lastMoveY = undefined;
    delete sandbox.autoAimUiOpen; delete sandbox.autoAimUiOpenProvider;
    sandbox.espSetConfig({ predictionMs: 0, autoAim: true, autoAimRadius: 400, autoAimShowCircle: true, autoAimTargetPoint: 'head',
        autoAimIncludeBots: false, autoAimIncludeDowned: false, visibleCheck: false,
        autoAimDeadzonePt: 6, autoAimStickyPx: 0, autoAimPauseOnUi: true, autoAimPauseOnAds: false,
        autoAimMaxAngularStepDeg: 1.5, autoAimLead: true, autoAimBulletSpeed: 800, autoAimLeadMaxMs: 1200, autoAimGravity: 0,
        updateHz: 60, showBones: false, showHpBar: false, showNames: false, useTeamPalette: false, hideBots: false, showTeam: true, showHeadMarker: true });
    tick(1600); tick(20); tick(20);
    let aaSt = status(), aa = aaSt.autoAim;
    const baseX = 0.50 * 874, baseY = 0.50 * 402;
    const safeXMin = 0.35 * 874, safeXMax = 0.65 * 874, safeYMin = 0.30 * 402, safeYMax = 0.70 * 402;
    check('mem autoAim: LocalConfig read (sight_sensitivity=85/schemes), default drag base centre 0.50/0.50, finger id 6, locked circle',
        aa.readOk === true && aa.settings.sight_sensitivity === 85 && aa.settings.new_lookaround_sensitivity === 100 &&
        aa.schemes && aa.schemes.my_sensitivity && aa.schemes.my_sensitivity.sight_sensitivity_2x === 50 &&
        aa.sensitivityKey === 'sight_sensitivity' && aa.sensitivity === 85 && aa.ads === false &&
        Math.abs(aa.gainYaw + 5.24705e-3) < 1e-6 && Math.abs(aa.gainYawDegPerPt + 0.3006) < 0.002 &&
        aa.target && aa.target.id === 'enemy1' && aa.locked === true && aa.visibleCheckEnabled === false &&
        aa.touchFingerId === 6 && aa.fingerId === 6 && aa.maxDragPt === 120 && aa.noTargetGraceMs === 500 &&
        Math.abs(aa.dragBase.x - baseX) < 0.05 && Math.abs(aa.dragBase.y - baseY) < 0.05 &&
        Math.abs(aa.safeRect.xMin - safeXMin) < 0.05 && Math.abs(aa.safeRect.yMin - safeYMin) < 0.05 &&
        scene().ops.some((o) => o.t === 'circle' && o.r === 400 && o.c.indexOf('rgba(255,214,10,') === 0),
        JSON.stringify({ ok: aa.readOk, s: aa.sensitivity, base: aa.dragBase, finger: aa.touchFingerId, t: aa.target && aa.target.id }));
    check('mem autoAim v1.1.26 feedback: locked target draws a lock-colour ring (r=9) + filled dot at the aim point, stats line shows AIM ロック中, preset defaults to カスタム',
        scene().ops.some((o) => o.t === 'circle' && o.r === 9 && o.c.indexOf('rgba(255,214,10,') === 0) &&
        scene().ops.some((o) => o.t === 'circle' && o.r === 1.6 && o.fill === true && o.c.indexOf('rgba(255,214,10,') === 0) &&
        sandbox.autoAimStatusLabel() === 'ロック中' &&
        scene().ops.some((o) => o.t === 'text' && /\| AIM ロック中$/.test(o.s || '')) &&
        aaSt.config.autoAimPreset === 'カスタム' && aaSt.autoAim.preset === 'カスタム',
        JSON.stringify({ label: sandbox.autoAimStatusLabel(), rings: scene().ops.filter((o) => o.t === 'circle' && o.r === 9).length,
            stats: (scene().ops.find((o) => o.t === 'text' && /players\s+\d+fps/.test(o.s || '')) || {}).s }));
    const down0 = touchLog.find((e) => e.m === 'down');
    check('mem autoAim: continuous drag uses reserved finger 6, holds down across moves toward target, every finger coordinate inside ±120pt / central safe rect',
        touchMock.down === true && aa.touchDown === true && aa.touchBridgeAvailable === true &&
        aa.moves > 0 && aa.failures === 0 && down0 && down0.id === 6 && Math.abs(down0.x - baseX) < 0.05 && Math.abs(down0.y - baseY) < 0.05 &&
        touchLog.filter((e) => e.m === 'move' && e.id === 6).length >= 1 &&
        touchLog.filter((e) => typeof e.x === 'number').every((e) => e.x >= safeXMin - 0.01 && e.x <= safeXMax + 0.01 && e.y >= safeYMin - 0.01 && e.y <= safeYMax + 0.01 &&
            Math.abs(e.x - baseX) <= 120.01 && Math.abs(e.y - baseY) <= 120.01),
        JSON.stringify({ down: down0, moves: aa.moves, tail: touchLog.slice(-4) }));
    check('mem autoAim: predicted-world/lead diagnostics (predictionMs=0 -> world base; static target lead 0; bulletSpeed pref 800)',
        aa.usesPredictedWorld === false && aa.baseWorldSource === 'world' && aa.lead && aa.lead.enabled === true &&
        aa.lead.bulletSpeed === 800 && aa.lead.bulletSpeedSource === 'pref' && aa.lead.velValid === false && aa.lead.leadM === 0 &&
        aa.lead.distance > 0 && aa.lead.flightMs > 0 && aa.target.world && aa.target.baseWorld &&
        Math.abs(aa.target.world[0] - aa.target.baseWorld[0]) < 1e-6 && Math.abs(aa.target.world[1] - aa.target.baseWorld[1]) < 1e-6,
        JSON.stringify({ lead: aa.lead, base: aa.baseWorldSource, pred: aa.usesPredictedWorld }));
    check('mem autoAim PD control: raw-feedback absolute caps (pixel step hypot <= 8px, angular <= 1.5deg/tick), diagnostics present',
        aa.maxStepPx === 8 && aa.maxAngularStepDeg === 1.5 && Math.abs(aa.lastAngularCmdDeg[0]) <= 1.5001 && Math.abs(aa.lastAngularCmdDeg[1]) <= 1.5001 &&
        Math.sqrt(aa.lastCmdPx[0] * aa.lastCmdPx[0] + aa.lastCmdPx[1] * aa.lastCmdPx[1]) <= 8.01 && aa.lastCmdMagPx <= 8.0001 &&
        aa.overrideEnabled === false && aa.userOverrideMs === 0 && aa.overrideReason === '' &&
        aa.rawVsPredCam && aa.rawVsPredCam.usingRawFeedback === true && typeof aa.overshootCount === 'number' && typeof aa.signFlips === 'number' &&
        typeof aa.errEmaYawDeg === 'number' && typeof aa.settleMs === 'number' && typeof aa.calibAccepted === 'number' && typeof aa.calibRejected === 'number',
        JSON.stringify({ cmd: aa.lastAngularCmdDeg, ang: aa.maxAngularStepDeg, osc: aa.overshootCount, raw: aa.rawVsPredCam }));

    // Safe drag: maxDragPt=20 -> up + re-down at base when the next move would exceed the safe limit, then continue.
    const logStart = touchLog.length, upsBeforeRe = touchMock.ups, movesBeforeRe = touchMock.moves, downsBeforeRe = touchMock.downs;
    sandbox.espSetConfig({ autoAimMaxDragPt: 20 });
    for (let i = 0; i < 14; i++) tick(20);
    aa = status().autoAim;
    const recenterEvents = [];
    const segLog = touchLog.slice(logStart);
    for (let i = 1; i < segLog.length; i++) if (segLog[i].m === 'down' && segLog[i - 1].m === 'up') recenterEvents.push(segLog[i]);
    const firstDownIdx = segLog.findIndex((e) => e.m === 'down' && Math.abs(e.x - baseX) < 0.05 && Math.abs(e.y - baseY) < 0.05);
    const postRebaseLog = firstDownIdx >= 0 ? segLog.slice(firstDownIdx) : segLog;
    check('mem autoAim safe drag: maxDragPt=20 triggers up->down at centre base (recenter), keeps tracking, never leaves ±20pt/central safe rect',
        aa.maxDragPt === 20 && aa.recenters >= 1 && aa.recenterCount === aa.recenters && aa.downCount === touchMock.downs &&
        aa.releaseCount >= aa.recenters && aa.lastReleaseReason === 'drag-limit' && aa.lastContinuousMs > 0 && touchMock.downs > downsBeforeRe &&
        touchMock.ups > upsBeforeRe && recenterEvents.length >= 1 &&
        recenterEvents.every((e) => Math.abs(e.x - baseX) < 0.05 && Math.abs(e.y - baseY) < 0.05) &&
        postRebaseLog.every((e) => typeof e.x !== 'number' || (e.x >= safeXMin - 0.01 && e.x <= safeXMax + 0.01 && e.y >= safeYMin - 0.01 && e.y <= safeYMax + 0.01 &&
            Math.abs(e.x - baseX) <= 20.01 && Math.abs(e.y - baseY) <= 20.01)) &&
        touchMock.moves > movesBeforeRe &&
        Math.abs(aa.dragPos.x - baseX) <= 20.01 && Math.abs(aa.dragPos.y - baseY) <= 20.01,
        JSON.stringify({ recenters: aa.recenters, events: recenterEvents.length, log: segLog.slice(0, 14), cur: aa.dragPos, ey: aa.errorYawDeg, ep: aa.errorPitchDeg, p: aa.pauseReason, camPitch: touchMock.camPitch }));
    sandbox.espSetConfig({ autoAimMaxDragPt: 120 });
    for (let i = 0; i < 12; i++) tick(20);
    aa = status().autoAim;
    check('mem autoAim PD convergence (simulated camera): settles within ~1deg without sustained overshoot, no no-progress release',
        Math.abs(aa.errorYawDeg) < 1.0 && Math.abs(aa.errorPitchDeg) < 1.0 && aa.noProgressCount === 0 && aa.overshootCount <= 2 &&
        aa.target && aa.target.id === 'enemy1' && aa.locked === true,
        JSON.stringify({ ey: aa.errorYawDeg, ep: aa.errorPitchDeg, osc: aa.overshootCount, np: aa.noProgressCount, t: aa.target && aa.target.id }));

    // Continuous drag: keep ONE touch down through a long deadzone/tracking hold (no periodic max-hold or idle release).
    img.f32(cam + 0x7C, 0.7);
    for (let i = 0; i < 20 && !touchMock.down; i++) tick(20);
    aa = status().autoAim;
    const holdDowns = touchMock.downs, holdUps = touchMock.ups, holdReleases = aa.releaseCount, holdRecenters = aa.recenters;
    for (let i = 0; i < 36; i++) tick(100);
    aa = status().autoAim;
    check('mem autoAim continuous drag hold: 3.6s deadzone/tracking keeps the SAME single touch down (no max-hold/deadzone-idle release), continuousMs>=3500 and counters unchanged',
        touchMock.down === true && aa.touchDown === true && touchMock.downs === holdDowns && aa.downCount === holdDowns &&
        touchMock.ups === holdUps && aa.releaseCount === holdReleases && aa.recenters === holdRecenters &&
        aa.continuousMs >= 3500 && aa.lastContinuousMs >= 0 && aa.target && aa.target.id === 'enemy1' && aa.locked === true &&
        Math.abs(aa.errorYawDeg) < 1.5 && Math.abs(aa.errorPitchDeg) < 1.5,
        JSON.stringify({ down: aa.touchDown, downs: touchMock.downs - holdDowns, ups: touchMock.ups - holdUps, rel: aa.releaseCount - holdReleases, cont: aa.continuousMs, t: aa.target && aa.target.id }));
    img.f32(cam + 0x7C, 0);
    tick(40);

    // ADS/FOV default: keep touch held, settle 150ms, then continue with 2x sensitivity key/bucket.
    const logStartAds = touchLog.length, upsBeforeAds = touchMock.ups, downBeforeAds = touchMock.down, downsBeforeAds = touchMock.downs;
    img.f32(cam + 0x46C, 20);
    sandbox.autoAimSetFovMap([{ key: '2x', fov: 20, tolerance: 2 }]);
    tick(20);
    aa = status().autoAim;
    check('mem autoAim ADS continue (default pauseOnAds=false): FOV/ADS switch keeps touch (no up), chooses 2x key, enters 150ms settle with circle/target kept',
        aa.ads === true && aa.sight === '2x' && aa.sensitivityKey === 'sight_sensitivity_2x' && aa.sensitivity === 50 &&
        Math.abs(aa.gainYaw + 6.173e-3 * 0.5) < 1e-6 && aa.adsSettling === true && aa.paused === true && aa.pauseReason === 'ads_settling' &&
        touchMock.ups === upsBeforeAds && touchMock.down === downBeforeAds && touchMock.downs === downsBeforeAds && aa.downCount === downsBeforeAds && aa.target && aa.target.id === 'enemy1' &&
        touchLog.slice(logStartAds).every((e) => e.m !== 'up'),
        JSON.stringify({ ads: aa.ads, sight: aa.sight, k: aa.sensitivityKey, settling: aa.adsSettling, ups: touchMock.ups - upsBeforeAds, down: aa.touchDown }));
    tick(100); tick(100); tick(100);
    aa = status().autoAim;
    check('mem autoAim ADS continue: after settle it resumes tracking under 2x bucket without releasing the finger',
        aa.ads === true && aa.sensitivityKey === 'sight_sensitivity_2x' && aa.adsSettling === false && aa.target && aa.target.id === 'enemy1' &&
        touchMock.ups === upsBeforeAds && (aa.touchDown === downBeforeAds || aa.touchDown === true) &&
        aa.lead && aa.lead.appliedInAds === true && aa.lead.adsSight === '2x' && aa.lead.adsSightSource === 'fov-map' &&
        aa.lead.bucket === aa.bucket && aa.adsSightSource === 'fov-map' && aa.bucket.indexOf('ads:2x:') === 0,
        JSON.stringify({ settling: aa.adsSettling, k: aa.sensitivityKey, ups: touchMock.ups - upsBeforeAds, down: aa.touchDown, lead: aa.lead && { applied: aa.lead.appliedInAds, adsSight: aa.lead.adsSight, src: aa.lead.adsSightSource, bucket: aa.bucket } }));
    // Sensitivity-key change (ADS firing key) must keep the same held touch and only switch key/bucket/settle.
    const downsBeforeSens = touchMock.downs, upsBeforeSens = touchMock.ups, baseBeforeSens = [aa.dragBase.x, aa.dragBase.y], upAtBeforeSens = aa.downDiag && aa.downDiag.at;
    sandbox.autoAimSetInputState({ firing: true });
    tick(20);
    aa = status().autoAim;
    check('mem autoAim ADS firing sensitivity-key switch: keeps the SAME touch (no up/down), switches to fire_sensitivity_2x bucket and settles',
        aa.ads === true && aa.sensitivityKey === 'fire_sensitivity_2x' && aa.adsSettling === true &&
        touchMock.downs === downsBeforeSens && touchMock.ups === upsBeforeSens && aa.touchDown === true && touchMock.down === true &&
        aa.target && aa.target.id === 'enemy1' && Math.abs(aa.dragBase.x - baseBeforeSens[0]) < 0.05 &&
        aa.downDiag && aa.downDiag.at === upAtBeforeSens,
        JSON.stringify({ key: aa.sensitivityKey, settling: aa.adsSettling, downs: touchMock.downs - downsBeforeSens, ups: touchMock.ups - upsBeforeSens, down: aa.touchDown, t: aa.target && aa.target.id }));
    tick(100); tick(100); tick(100);
    sandbox.autoAimSetInputState({ firing: false });
    tick(20);
    aa = status().autoAim;
    check('mem autoAim ADS firing OFF: keeps the same touch and returns to sight_sensitivity_2x bucket without up/down',
        aa.ads === true && aa.sensitivityKey === 'sight_sensitivity_2x' && aa.adsSettling === true &&
        touchMock.downs === downsBeforeSens && touchMock.ups === upsBeforeSens && aa.touchDown === true && touchMock.down === true &&
        aa.target && aa.target.id === 'enemy1',
        JSON.stringify({ key: aa.sensitivityKey, settling: aa.adsSettling, downs: touchMock.downs - downsBeforeSens, ups: touchMock.ups - upsBeforeSens, down: aa.touchDown }));
    tick(100); tick(100); tick(100);
    // Legacy pause-on-ADS option releases on FOV change and resumes after settle.
    sandbox.espSetConfig({ autoAimPauseOnAds: true });
    tick(300); tick(100);
    const upsBeforeAdsPause = touchMock.ups;
    img.f32(cam + 0x46C, 30);
    tick(20);
    aa = status().autoAim;
    const pauseAdsReleased = aa.paused && aa.pauseReason === 'ads_settling' && touchMock.ups > upsBeforeAdsPause || touchMock.down === false;
    tick(100); tick(100); tick(100);
    aa = status().autoAim;
    check('mem autoAim ADS pause option (autoAimPauseOnAds=true): FOV change releases touch, then re-acquires after settle',
        pauseAdsReleased && aa.ads === true && aa.adsSettling === false && aa.target && aa.target.id === 'enemy1' && aa.pauseReason !== 'ads_settling',
        JSON.stringify({ rel: pauseAdsReleased, ads: aa.ads, settling: aa.adsSettling, t: aa.target && aa.target.id }));
    img.f32(cam + 0x46C, 60);
    sandbox.autoAimSetFovMap([]);
    sandbox.espSetConfig({ autoAimPauseOnAds: false });
    for (let i = 0; i < 10; i++) tick(20);
    aa = status().autoAim;
    check('mem autoAim: hip FOV restores sight_sensitivity=85 without ADS state',
        aa.ads === false && aa.adsState === 'hip' && aa.sensitivityKey === 'sight_sensitivity' && aa.sensitivity === 85 && aa.adsSettling === false,
        JSON.stringify({ ads: aa.ads, k: aa.sensitivityKey, s: aa.sensitivity }));

    // No-target grace (autoAimNoTargetGraceMs default 500): brief target loss keeps the SAME touch down so the drag
    // continues seamlessly when a valid candidate returns; grace expiry releases with residual 0.
    img.f32(cam + 0x7C, 0.7);
    for (let i = 0; i < 20 && !touchMock.down; i++) tick(20);
    aa = status().autoAim;
    const yawPreGrace = touchMock.camYaw, pitchPreGrace = touchMock.camPitch;
    const downsPreGrace = touchMock.downs, upsPreGrace = touchMock.ups, relPreGrace = aa.releaseCount;
    const basePreGrace = [aa.dragBase.x, aa.dragBase.y], downAtPreGrace = aa.downDiag && aa.downDiag.at;
    setFixtureCam(yawPreGrace + 0.95, pitchPreGrace);
    tick(20);
    aa = status().autoAim;
    check('mem autoAim no-target grace (default 500ms): target out of circle briefly keeps the SAME touch down (no release, pauseReason no_target_grace)',
        aa.target === null && aa.touchDown === true && touchMock.down === true && aa.pauseReason === 'no_target_grace' &&
        aa.noTargetGraceActive === true && aa.noTargetGraceMs === 500 && aa.noTargetGraceRemainingMs > 0 && aa.noTargetGraceRemainingMs <= 500 &&
        touchMock.downs === downsPreGrace && touchMock.ups === upsPreGrace && aa.downCount === downsPreGrace &&
        Math.abs(aa.dragBase.x - basePreGrace[0]) < 0.05 && aa.downDiag && aa.downDiag.at === downAtPreGrace,
        JSON.stringify({ t: aa.target, down: aa.touchDown, p: aa.pauseReason, grace: [aa.noTargetGraceMs, aa.noTargetGraceRemainingMs], downs: touchMock.downs - downsPreGrace, ups: touchMock.ups - upsPreGrace }));
    tick(100); tick(100);
    aa = status().autoAim;
    const graceHeld = aa.touchDown === true && touchMock.down === true && aa.pauseReason === 'no_target_grace' && touchMock.downs === downsPreGrace && touchMock.ups === upsPreGrace;
    setFixtureCam(yawPreGrace, pitchPreGrace);
    tick(20);
    aa = status().autoAim;
    check('mem autoAim no-target grace: valid target returns within grace -> same touch continues (no up/down, same base/downDiag) and tracking resumes',
        graceHeld && aa.target && aa.target.id === 'enemy1' && aa.touchDown === true && touchMock.down === true &&
        touchMock.downs === downsPreGrace && touchMock.ups === upsPreGrace && aa.downDiag && aa.downDiag.at === downAtPreGrace &&
        Math.abs(aa.dragBase.x - basePreGrace[0]) < 0.05 && aa.locked === true,
        JSON.stringify({ held: graceHeld, t: aa.target && aa.target.id, down: aa.touchDown, downs: touchMock.downs - downsPreGrace, ups: touchMock.ups - upsPreGrace }));
    const yawGrace2 = touchMock.camYaw, pitchGrace2 = touchMock.camPitch;
    setFixtureCam(yawGrace2 + 0.95, pitchGrace2);
    for (let i = 0; i < 7; i++) tick(100);
    aa = status().autoAim;
    check('mem autoAim no-target grace exceeded (>500ms): releases touch safely (residual 0), lastReleaseReason=no-target, grace inactive',
        aa.target === null && aa.touchDown === false && touchMock.down === false && aa.noTargetGraceActive === false &&
        touchMock.ups > upsPreGrace && aa.releaseCount > relPreGrace && aa.lastReleaseReason === 'no-target' &&
        (aa.pauseReason === 'out_of_circle' || aa.pauseReason === 'no_target'),
        JSON.stringify({ t: aa.target, down: aa.touchDown, p: aa.pauseReason, why: aa.lastReleaseReason, ups: touchMock.ups - upsPreGrace }));
    setFixtureCam(yawGrace2, pitchGrace2);
    tick(40); tick(40);
    img.f32(cam + 0x7C, 0);
    tick(20); tick(20);
    aa = status().autoAim;
    check('mem autoAim after grace release: target reacquired with a single new down (normal tracking resumes, residual never stuck)',
        aa.target && aa.target.id === 'enemy1' && aa.touchDown === true && touchMock.down === true && touchMock.downs === downsPreGrace + 1,
        JSON.stringify({ t: aa.target && aa.target.id, down: aa.touchDown, downs: touchMock.downs - downsPreGrace }));
    img.f32(cam + 0x7C, 0);
    tick(40);

    // UI pause via shared hook: hide circle + release immediately, resume when closed; pref OFF ignores.
    sandbox.autoAimUiOpen = true;
    tick(20);
    aaSt = status(); aa = aaSt.autoAim;
    check('mem autoAim UI pause: uiOpen=true releases finger immediately, hides circle, clears target, pausedReason=ui_open',
        aa.uiOpen === true && aa.uiKnown === true && aa.uiSource === 'global.autoAimUiOpen' && aa.paused === true &&
        aa.pauseReason === 'ui_open' && aa.autoAimPausedReason === 'ui_open' && aa.touchDown === false && touchMock.down === false &&
        aa.target === null && !scene().ops.some((o) => o.t === 'circle' && o.r === 400) && aa.circle.shown === false,
        JSON.stringify({ ui: aa.uiOpen, p: aa.pauseReason, down: aa.touchDown, circle: aa.circle.shown, ops: scene().ops.filter((o) => o.t === 'circle').length }));
    sandbox.autoAimUiOpen = false;
    tick(60); tick(60);
    aa = status().autoAim;
    check('mem autoAim UI pause: when UI closes, circle returns and nearest valid target is re-locked',
        aa.uiOpen === false && aa.pauseReason !== 'ui_open' && scene().ops.some((o) => o.t === 'circle' && o.r === 400) &&
        aa.target && aa.target.id === 'enemy1' && aa.locked === true,
        JSON.stringify({ ui: aa.uiOpen, p: aa.pauseReason, t: aa.target && aa.target.id }));
    const aaRingLocked = scene().ops.find((o) => o.t === 'circle' && o.r === 400);
    const aaDotLocked = scene().ops.find((o) => o.t === 'circle' && o.fill === true && o.r === 2.6 && Math.abs(o.x - 437) < 0.01 && Math.abs(o.y - 201) < 0.01);
    check('mem autoAim reticle (locked): solid ring in autoAimLockColor (alpha 0.92, lw 1.6, no dash) + filled centre dot r=2.6 (alpha 0.95)',
        !!aaRingLocked && !aaRingLocked.dash && aaRingLocked.lw === 1.6 && aaRingLocked.c === 'rgba(255,214,10,0.92)' &&
        !!aaDotLocked && aaDotLocked.c === 'rgba(255,214,10,0.95)',
        JSON.stringify({ ring: aaRingLocked, dot: aaDotLocked }));
    sandbox.espSetConfig({ autoAimPauseOnUi: false });
    tick(100); tick(100);
    sandbox.autoAimUiOpen = true;
    tick(40);
    aa = status().autoAim;
    check('mem autoAim UI pause: autoAimPauseOnUi=false ignores uiOpen (keeps circle/target)',
        aa.uiOpen === true && aa.pauseReason !== 'ui_open' && scene().ops.some((o) => o.t === 'circle' && o.r === 400) && aa.target && aa.target.id === 'enemy1',
        JSON.stringify({ ui: aa.uiOpen, p: aa.pauseReason, t: aa.target && aa.target.id }));
    delete sandbox.autoAimUiOpen;
    sandbox.espSetConfig({ autoAimPauseOnUi: true });
    tick(100); tick(100);

    // Physical touch is DIAGNOSTIC ONLY (v1.1.21): holding fire / movement pad / ADS physical touch must NOT
    // pause or release AutoAim. AutoAim keeps tracking with its small per-tick cap. Camera-diff user override is
    // an optional explicit pref (default OFF = 0ms).
    function forceTouchDown() {
        if (touchMock.down) return true;
        img.f32(cam + 0x7C, 0.0);
        tick(20);
        img.f32(cam + 0x7C, 0.6);
        for (let i = 0; i < 12 && !touchMock.down; i++) tick(20);
        return touchMock.down;
    }
    forceTouchDown();
    const movesBeforePhys = touchMock.moves, upsBeforePhys = touchMock.ups;
    touchMock.physicalActive = true;
    tick(20); tick(120);
    aa = status().autoAim;
    const physMoved = touchMock.moves - movesBeforePhys;
    check('mem autoAim physical touch is diagnostic only: physicalActive=true keeps AutoAim down/tracking (no physical_touch pause/release/up), moves stay capped',
        aa.physicalActive === true && aa.physicalTouchDetected === true && aa.physicalTouchCount === 1 &&
        aa.physicalFingerIds && aa.physicalFingerIds[0] === 9 && aa.physicalDetect && aa.physicalDetect.source === 'mock' &&
        aa.pauseReason !== 'physical_touch' && aa.pauseReason !== 'physical_cooldown' &&
        aa.target && aa.target.id === 'enemy1' && aa.locked === true && aa.touchDown === true && touchMock.down === true &&
        physMoved >= 1 && touchMock.ups === upsBeforePhys &&
        aa.downDiag && Math.abs(aa.downDiag.x - baseX) < 0.05 && aa.downDiag.firstMoveAt > 0 &&
        aa.downDiag.expectedDeg && aa.downDiag.measuredDeg &&
        Math.sqrt(aa.lastCmdPx[0] * aa.lastCmdPx[0] + aa.lastCmdPx[1] * aa.lastCmdPx[1]) <= 8.01 && aa.lastCmdMagPx <= 8.0001,
        JSON.stringify({ phys: aa.physicalActive, count: aa.physicalTouchCount, p: aa.pauseReason, down: aa.touchDown, target: aa.target && aa.target.id, moved: physMoved, ups: touchMock.ups - upsBeforePhys, diag: aa.downDiag, cmd: aa.lastCmdPx }));
    touchMock.physicalActive = false;
    tick(20); tick(40);
    aa = status().autoAim;
    check('mem autoAim physical touch released: no physical_cooldown pause or physical_touch switchReason; tracking continues normally',
        aa.physicalActive === false && aa.pauseReason !== 'physical_cooldown' && aa.pauseReason !== 'physical_touch' &&
        aa.switchReason !== 'physical_touch' && aa.target && aa.target.id === 'enemy1' && aa.locked === true,
        JSON.stringify({ phys: aa.physicalActive, p: aa.pauseReason, r: aa.switchReason, t: aa.target && aa.target.id }));

    // Default OFF user override: external camera rotation (human drag) must not pause/release AutoAim; it keeps
    // assisting with small moves and re-picks the nearest candidate every tick (sticky 0).
    img.f32(cam + 0x7C, 0.9);
    tick(20); tick(20);
    const yawBefore = touchMock.camYaw, pitchBefore = touchMock.camPitch;
    const movesBeforeDrag = touchMock.moves, upsBeforeDrag = touchMock.ups;
    setFixtureCam(yawBefore + 0.12, pitchBefore);
    tick(20); tick(20);
    aa = status().autoAim;
    check('mem autoAim human camera drag (default userOverrideMs=0): AutoAim is NOT paused/released (no user_override), keeps target and capped moves',
        aa.overrideEnabled === false && aa.userOverrideEnabled === false && aa.userOverrideActive === false && aa.userOverrideCount === 0 &&
        aa.pauseReason !== 'user_override' && touchMock.down === true && aa.touchDown === true &&
        aa.target && aa.locked === true && touchMock.moves > movesBeforeDrag && touchMock.ups === upsBeforeDrag &&
        Math.sqrt(aa.lastCmdPx[0] * aa.lastCmdPx[0] + aa.lastCmdPx[1] * aa.lastCmdPx[1]) <= 8.01,
        JSON.stringify({ enabled: aa.overrideEnabled, uo: aa.userOverrideActive, p: aa.pauseReason, down: aa.touchDown, t: aa.target && aa.target.id, moved: touchMock.moves - movesBeforeDrag, ups: touchMock.ups - upsBeforeDrag, cmd: aa.lastCmdPx }));
    // Continuous human "aim march": external camera movement every tick must never stop AutoAim (no override pause);
    // AutoAim keeps assisting with <=8px / <=1.5deg per tick and re-picks the nearest valid candidate each tick.
    const marchStartMoves = touchMock.moves;
    let marchCapOk = true, marchNoOverride = true, marchMaxPx = 0, marchMaxAng = 0, marchMaxMagField = 0, marchBad = '';
    for (let i = 0; i < 12; i++) {
        setFixtureCam(touchMock.camYaw + (i % 2 === 0 ? 0.04 : -0.04), touchMock.camPitch + (i % 3 === 0 ? -0.02 : 0.015));
        tick(20);
        const ms = status().autoAim;
        if (ms.userOverrideActive || ms.userOverrideCount !== 0 || ms.pauseReason === 'user_override' || ms.overrideEnabled !== false) marchNoOverride = false;
        const mpx = Math.sqrt(ms.lastCmdPx[0] * ms.lastCmdPx[0] + ms.lastCmdPx[1] * ms.lastCmdPx[1]);
        const mang = Math.max(Math.abs(ms.lastAngularCmdDeg[0]), Math.abs(ms.lastAngularCmdDeg[1]));
        marchMaxPx = Math.max(marchMaxPx, mpx); marchMaxAng = Math.max(marchMaxAng, mang); marchMaxMagField = Math.max(marchMaxMagField, ms.lastCmdMagPx || 0);
        if (mpx > 8.01 || mang > 1.5001 || ms.lastCmdMagPx > 8.0001) { marchCapOk = false; marchBad += ` px=${mpx.toFixed(3)} ang=${mang.toFixed(3)} mag=${ms.lastCmdMagPx} cmd=${JSON.stringify(ms.lastCmdPx)};`; }
    }
    aa = status().autoAim;
    const marchMoves = touchMock.moves - marchStartMoves;
    check('mem autoAim human aim march (external camera rotation every tick, default override OFF): never pauses/stops, continues capped tracking (<=8px, <=1.5deg per tick) on nearest valid target',
        marchNoOverride && marchCapOk && aa.userOverrideCount === 0 && aa.userOverrideActive === false &&
        aa.pauseReason !== 'user_override' && aa.target && aa.locked === true && marchMoves >= 6 &&
        Math.sqrt(aa.lastCmdPx[0] * aa.lastCmdPx[0] + aa.lastCmdPx[1] * aa.lastCmdPx[1]) <= 8.01,
        JSON.stringify({ noUO: marchNoOverride, cap: marchCapOk, moved: marchMoves, t: aa.target && aa.target.id, p: aa.pauseReason, cmd: aa.lastCmdPx, maxPx: marchMaxPx, maxAng: marchMaxAng, maxMagField: marchMaxMagField, bad: marchBad.slice(0, 300) }));

    // Human externally rotates camera toward another enemy/bot: nearest candidate switches naturally while AutoAim
    // keeps running (no user_override stop), sticky=0, and continues capped moves.
    sandbox.espSetConfig({ autoAimIncludeBots: true });
    img.f32(cam + 0x7C, 0);
    setFixtureCam(Math.PI, 0);
    for (let i = 0; i < 10; i++) tick(20);
    aa = status().autoAim;
    const preSwitchId = aa.target && aa.target.id;
    const stBotNow = status();
    const botEntNow = stBotNow.entities.find((e) => e.id === 'bot1');
    const dxs = (botEntNow && botEntNow.headPoint ? botEntNow.headPoint[0] : 396.8) - 437;
    const dys = (botEntNow && botEntNow.headPoint ? botEntNow.headPoint[1] : 180) - 201;
    const deltaYawRad = (dxs * (aa.gainYawDegPerPt || -0.3006)) * Math.PI / 180;
    const deltaPitchRad = (dys * (aa.gainPitchDegPerPt || -0.10958)) * Math.PI / 180;
    const movesBeforeSwitch = touchMock.moves, upsBeforeSwitch = touchMock.ups, downsBeforeSwitch = touchMock.downs;
    const baseBeforeSwitch = [aa.dragBase.x, aa.dragBase.y], downAtBeforeSwitch = aa.downDiag && aa.downDiag.at;
    setFixtureCam(touchMock.camYaw + deltaYawRad, touchMock.camPitch + deltaPitchRad);
    tick(20); tick(20);
    aa = status().autoAim;
    check('mem autoAim human drag switches target naturally: camera moved to bot center -> nearest valid candidate becomes bot, no user_override pause, moves continue',
        aa.overrideEnabled === false && aa.userOverrideActive === false && aa.userOverrideCount === 0 &&
        aa.pauseReason !== 'user_override' && aa.target && aa.target.id === 'bot1' &&
        preSwitchId && preSwitchId !== 'bot1' && aa.switchReason !== 'user_override' && aa.locked === true &&
        touchMock.down === true && aa.touchDown === true && touchMock.moves >= movesBeforeSwitch &&
        touchMock.downs === downsBeforeSwitch && touchMock.ups === upsBeforeSwitch && aa.downCount === downsBeforeSwitch &&
        aa.downDiag && aa.downDiag.at === downAtBeforeSwitch &&
        Math.abs(aa.dragBase.x - baseBeforeSwitch[0]) < 0.05 && Math.abs(aa.dragBase.y - baseBeforeSwitch[1]) < 0.05 &&
        Math.sqrt(aa.lastCmdPx[0] * aa.lastCmdPx[0] + aa.lastCmdPx[1] * aa.lastCmdPx[1]) <= 8.01,
        JSON.stringify({ before: preSwitchId, t: aa.target && aa.target.id, r: aa.switchReason, p: aa.pauseReason, uo: aa.userOverrideActive, delta: [dxs, dys], cmd: aa.lastCmdPx, downs: touchMock.downs - downsBeforeSwitch, ups: touchMock.ups - upsBeforeSwitch }));
    sandbox.espSetConfig({ autoAimIncludeBots: false });
    img.f32(cam + 0x7C, 0);
    setFixtureCam(Math.PI, 0);
    for (let i = 0; i < 8; i++) tick(20);

    // Optional explicit override pref (>0) still pauses/releases on unexplained camera delta and re-locks after.
    sandbox.espSetConfig({ autoAimUserOverrideMs: 300 });
    forceTouchDown();
    const yawBeforeOpt = touchMock.camYaw, pitchBeforeOpt = touchMock.camPitch, upsBeforeOpt = touchMock.ups;
    setFixtureCam(yawBeforeOpt + 0.12, pitchBeforeOpt);
    tick(20);
    aa = status().autoAim;
    check('mem autoAim optional user override (autoAimUserOverrideMs=300): unexplained rotation releases/pauses with diagnostics; after expiry re-locks nearest',
        aa.overrideEnabled === true && aa.userOverrideActive === true && aa.paused === true && aa.pauseReason === 'user_override' &&
        aa.touchDown === false && touchMock.down === false && touchMock.ups > upsBeforeOpt && aa.target === null &&
        aa.userOverrideCount >= 1 && !!aa.overrideReason && !!aa.overrideExpected && !!aa.overrideMeasured && !!aa.overrideCheck,
        JSON.stringify({ en: aa.overrideEnabled, uo: aa.userOverrideActive, p: aa.pauseReason, reason: aa.overrideReason, exp: aa.overrideExpected, meas: aa.overrideMeasured }));
    tick(150);
    aa = status().autoAim;
    const optStill = aa.userOverrideActive === true && aa.pauseReason === 'user_override' && touchMock.down === false;
    setFixtureCam(yawBeforeOpt, pitchBeforeOpt);
    tick(160); tick(60);
    aa = status().autoAim;
    check('mem autoAim optional user override: after autoAimUserOverrideMs it re-locks nearest (switchReason user_override)',
        optStill && aa.userOverrideActive === false && aa.target && aa.locked === true && aa.switchReason === 'user_override',
        JSON.stringify({ still: optStill, t: aa.target && aa.target.id, r: aa.switchReason, uo: aa.userOverrideActive }));
    sandbox.espSetConfig({ autoAimUserOverrideMs: 0 });
    tick(60); tick(60);
    aa = status().autoAim;
    check('mem autoAim optional user override switched back OFF: overrideEnabled=false, continues tracking without pause',
        aa.overrideEnabled === false && aa.pauseReason !== 'user_override' && aa.target && aa.locked === true,
        JSON.stringify({ en: aa.overrideEnabled, p: aa.pauseReason, t: aa.target && aa.target.id }));


    // No-progress guard: moves sent but camera does not respond -> release/backoff, no runaway; recovers when camera responds.
    touchMock.simulateCamera = false;
    img.f32(cam + 0x7C, 0.8);
    const movesBeforeNP = touchMock.moves, upsBeforeNP = touchMock.ups;
    for (let i = 0; i < 14 && status().autoAim.noProgressCount === 0; i++) tick(20);
    aa = status().autoAim;
    check('mem autoAim no-progress guard: moves without camera response trigger release, control reset and 500ms backoff (no runaway saturation)',
        aa.noProgressCount >= 1 && aa.paused === true && aa.pauseReason === 'no_progress' && aa.touchDown === false && touchMock.down === false &&
        touchMock.ups > upsBeforeNP && aa.noProgressBackoffRemainingMs > 0 && aa.target === null,
        JSON.stringify({ np: aa.noProgressCount, p: aa.pauseReason, rem: aa.noProgressBackoffRemainingMs, down: aa.touchDown, moves: touchMock.moves - movesBeforeNP }));
    const movesDuringNP = touchMock.moves;
    tick(100);
    check('mem autoAim no-progress guard: during backoff no further synthetic moves are sent', touchMock.moves === movesDuringNP && touchMock.down === false);
    touchMock.simulateCamera = true;
    tick(500); tick(100); tick(100);
    aa = status().autoAim;
    check('mem autoAim no-progress guard: camera response restored -> re-locks after backoff and resumes tracking',
        aa.noProgressBackoffRemainingMs === 0 && aa.target && aa.target.id === 'enemy1' && aa.locked === true,
        JSON.stringify({ rem: aa.noProgressBackoffRemainingMs, t: aa.target && aa.target.id, r: aa.switchReason }));

    // Touch move failure: release/cancel fallback, backoff, recover.
    img.f32(cam + 0x7C, 1.8);
    tick(20);
    const upsBeforeFail = touchMock.ups;
    const movesBeforeFail = touchMock.moves, downsBeforeFail = touchMock.downs, failsBefore = status().autoAim.failures;
    touchMock.failNext = 'move';
    tick(20);
    aa = status().autoAim;
    const failSnap = { down: aa.touchDown, mockDown: touchMock.down, fail: aa.failures - failsBefore, err: aa.lastError, next: touchMock.failNext, moves: touchMock.moves - movesBeforeFail };
    const failRejected = aa.touchDown === false && touchMock.down === false && aa.failures > failsBefore && aa.lastError.indexOf('touch.move') >= 0;
    tick(20);
    const noRetry = touchMock.down === false;
    tick(380); tick(100);
    aa = status().autoAim;
    check('mem autoAim touch.move failure: releases with no residual finger, records error, backs off, then retries and recovers',
        failRejected && noRetry && aa.touchDown === true && touchMock.down === true && aa.downs > downsBeforeFail && aa.moves > movesBeforeFail,
        JSON.stringify({ fail: failRejected, noRetry: noRetry, down: aa.touchDown, moves: aa.moves - movesBeforeFail, snap: failSnap }));

    // Target switching: immediate closer switch (sticky 0), manual cycle/clear helpers, and closer_center switch when nearest changes.
    sandbox.espSetConfig({ autoAimIncludeBots: true, autoAimIncludeBots: true, autoAimIncludeDowned: false });
    img.f32(cam + 0x7C, 0);
    for (let i = 0; i < 8; i++) tick(20);
    aa = status().autoAim;
    const firstId = aa.target && aa.target.id;
    let cyc = sandbox.autoAimCycleTarget();
    check('mem autoAim manual cycle: autoAimCycleTarget() clears current target, increments manualCycleCount, excludes it for 2s (switchReason manual)',
        cyc.manualCycleCount === 1 && cyc.target === null && cyc.switchReason === 'manual',
        JSON.stringify({ n: cyc.manualCycleCount, r: cyc.switchReason || cyc.lastSwitchReason, t: cyc.target && cyc.target.id }));
    for (let i = 0; i < 6; i++) tick(20);
    aa = status().autoAim;
    check('mem autoAim manual cycle: next valid in-circle candidate (bot) is selected after cycle with manual reason',
        !!firstId && aa.target && aa.target.id !== firstId && aa.switchReason === 'manual' && aa.locked === true,
        JSON.stringify({ first: firstId, t: aa.target && aa.target.id, r: aa.switchReason }));
    const cleared = sandbox.autoAimClearTarget();
    check('mem autoAim manual clear: autoAimClearTarget() clears target immediately, increments manualClearCount, case rule manual',
        cleared.manualClearCount === 1 && cleared.target === null && cleared.switchReason === 'manual',
        JSON.stringify({ n: cleared.manualClearCount, r: cleared.switchReason, t: cleared.target }));
    tick(20);
    aa = status().autoAim;
    const clearHeld = aa.target === null && aa.paused === true && aa.pauseReason === 'manual_clear';
    for (let i = 0; i < 35; i++) tick(20);
    aa = status().autoAim;
    check('mem autoAim manual clear: remains cleared briefly then re-locks nearest valid candidate; switching stays enabled (sticky 0)',
        clearHeld && aa.target && aa.locked === true && aa.stickyPx === 0 && aa.targetSwitchCount >= 2,
        JSON.stringify({ held: clearHeld, t: aa.target && aa.target.id, sw: aa.targetSwitchCount, sticky: aa.stickyPx }));
    sandbox.espSetConfig({ autoAimIncludeBots: false, autoAimIncludeBots: false });
    for (let i = 0; i < 8; i++) tick(20);

    // Downed / dead / visible filters.
    img.s64(enemyProps.slots.is_dying, 1);
    tick(520); tick(120); tick(120); tick(300); tick(300);
    aa = status().autoAim;
    let eDown = entById(status(), 'enemy1');
    check('mem autoAim: downed target (is_dying=1) excluded with includeDowned=false and finger released',
        eDown && eDown.downed === true && eDown.isDying === true && eDown.alive === true && eDown.dead === false &&
        aa.includeDowned === false && aa.target === null && aa.locked === false && aa.touchDown === false && touchMock.down === false &&
        aa.candidatesExcludedDowned >= 1,
        JSON.stringify({ e: eDown && { d: eDown.downed, a: eDown.alive }, t: aa.target, c: aa.candidatesExcludedDowned }));
    sandbox.espSetConfig({ autoAimIncludeDowned: true, autoAimIncludeBots: false });
    tick(400); tick(100); tick(100);
    aa = status().autoAim;
    check('mem autoAim: includeDowned=true includes the downed target (targetDowned=true)',
        aa.includeDowned === true && aa.target && aa.target.id === 'enemy1' && aa.targetDowned === true && aa.targetAlive === true,
        JSON.stringify({ t: aa.target && aa.target.id, d: aa.targetDowned }));
    img.f64(enemyProps.slots.health, 0.0); img.s64(enemyProps.slots.is_dying, 0);
    tick(520); tick(110); tick(110); tick(110); tick(110); tick(60); tick(200); tick(200);
    aaSt = status(); aa = aaSt.autoAim; eDown = entById(aaSt, 'enemy1');
    check('mem autoAim/ESP: confirmed dead HP=0 is excluded from AutoAim and ESP draw/stats (showHpBar/showNames OFF)',
        eDown && eDown.alive === false && eDown.dead === true && eDown.downed === false &&
        aa.target === null && aa.locked === false && aa.touchDown === false && touchMock.down === false && aa.candidatesExcludedDead >= 1 &&
        !aaSt.drawnItems.some((d) => d.id === 'enemy1') && aaSt.stats.excludedDead >= 1,
        JSON.stringify({ e: eDown && { a: eDown.alive, d: eDown.dead }, t: aa.target, espDead: aaSt.stats.excludedDead }));
    img.f64(enemyProps.slots.health, 75.0);
    for (let i = 0; i < 8; i++) tick(80);
    aa = status().autoAim; eDown = entById(status(), 'enemy1');
    check('mem autoAim/ESP: positive HP restores alive/drawn and AutoAim re-acquires the target',
        eDown && eDown.alive === true && eDown.dead === false && aa.target && aa.target.id === 'enemy1',
        JSON.stringify({ alive: eDown && eDown.alive, t: aa.target && aa.target.id }));
    sandbox.visibleCheckAvailable = () => true;
    sandbox.visibleCheckEntity = () => false;
    sandbox.espSetConfig({ visibleCheck: true, autoAimIncludeDowned: false });
    tick(400); tick(100); tick(100); tick(350); tick(200);
    aa = status().autoAim;
    check('mem autoAim/visibleCheck: oracle active + all hidden -> no target, visibleCheckActive, candidatesExcludedHidden>=1, touch released',
        aa.visibleCheckEnabled === true && aa.visibleCheckActive === true && aa.visibleSystemAvailable === true &&
        aa.target === null && aa.locked === false && aa.touchDown === false && touchMock.down === false &&
        aa.candidatesExcludedHidden >= 1 && aa.candidatesValid >= 1,
        JSON.stringify({ act: aa.visibleCheckActive, t: aa.target, h: aa.candidatesExcludedHidden, down: aa.touchDown }));
    sandbox.visibleCheckEntity = () => true;
    tick(100); tick(100);
    aa = status().autoAim;
    check('mem autoAim/visibleCheck: visible=true oracle selects targetVisible=true',
        aa.visibleCheckActive === true && aa.target && aa.target.id === 'enemy1' && aa.targetVisible === true && aa.target.visible === true,
        JSON.stringify({ t: aa.target && aa.target.id, tv: aa.targetVisible }));
    delete sandbox.visibleCheckEntity; delete sandbox.visibleCheckAvailable;
    sandbox.espSetConfig({ visibleCheck: false });
    tick(300); tick(100);
    aa = status().autoAim;
    check('mem autoAim/visibleCheck: OFF ignores oracle and re-acquires', aa.visibleCheckEnabled === false && aa.visibleCheckActive === false && aa.target && aa.target.id === 'enemy1',
        JSON.stringify({ en: aa.visibleCheckEnabled, t: aa.target && aa.target.id }));

    // v1.1.23: release is id6-only up + id6-only cancel retry; NEVER cancel-all (physical/other finger safety).
    for (let i = 0; i < 8 && !touchMock.down; i++) tick(20);
    if (!touchMock.down) forceTouchDown();
    const logRelStart = touchLog.length;
    const cancelsBeforeRel = touchMock.cancels;
    touchMock.physicalActive = true;
    sandbox.autoAimUiOpen = true;
    tick(20);
    aa = status().autoAim;
    const upRel = touchLog.slice(logRelStart).filter((e) => e.m === 'up');
    const cancelRel = touchLog.slice(logRelStart).filter((e) => e.m === 'cancel');
    check('mem autoAim release (UI pause): up is id6-only with finite current coords, no cancel-all, physicalActive unaffected; status lastUpAt/lastCancelAt/cancelAllCount',
        aa.touchDown === false && aa.pauseReason === 'ui_open' && aa.lastReleaseReason === 'ui_open' &&
        aa.physicalActive === true && touchMock.physicalActive === true && aa.physicalTouchDetected === true &&
        aa.cancelAllCount === 0 && aa.lastUpAt > 0 && aa.lastUpOk === true && aa.lastUpId === 6 &&
        upRel.length >= 1 && upRel.every((e) => e.id === 6 && Number.isFinite(e.x) && Number.isFinite(e.y) &&
            e.x >= safeXMin - 0.01 && e.x <= safeXMax + 0.01 && e.y >= safeYMin - 0.01 && e.y <= safeYMax + 0.01) &&
        cancelRel.length === 0 && touchMock.cancels === cancelsBeforeRel,
        JSON.stringify({ up: upRel.slice(-1), cancels: cancelRel.length, cancelAll: aa.cancelAllCount, phys: aa.physicalActive, lastUp: [aa.lastUpAt, aa.lastUpOk, aa.lastUpId], why: aa.lastReleaseReason }));
    delete sandbox.autoAimUiOpen;
    tick(60); tick(60);
    if (!touchMock.down) forceTouchDown();
    touchMock.failNext = 'up';
    sandbox.autoAimUiOpen = true;
    tick(20);
    aa = status().autoAim;
    const lastCancel = touchLog.slice().reverse().find((e) => e.m === 'cancel');
    check('mem autoAim release (up failure): retries id6-only cancel, no cancel-all, lastCancelAt/lastCancelOk set, physicalActive preserved',
        aa.touchDown === false && aa.pauseReason === 'ui_open' && aa.lastReleaseReason === 'ui_open' &&
        aa.lastUpOk === false && aa.lastCancelOk === true && aa.lastCancelAt > 0 && aa.lastCancelId === 6 &&
        aa.cancelAllCount === 0 && touchMock.cancels === cancelsBeforeRel + 1 &&
        lastCancel && lastCancel.opts && lastCancel.opts.id === 6 &&
        !touchLog.some((e) => e.m === 'cancel' && (!e.opts || e.opts.id === undefined || e.opts.all === true)) &&
        touchMock.physicalActive === true && aa.physicalActive === true && touchMock.down === false,
        JSON.stringify({ up: aa.lastUpOk, cancel: aa.lastCancelOk, lastCancel, cancelAll: aa.cancelAllCount, phys: aa.physicalActive, down: touchMock.down }));
    delete sandbox.autoAimUiOpen;
    tick(60); tick(60);
    if (!touchMock.down) forceTouchDown();
    touchMock.failNext = 'up'; touchMock.failCancelNext = true;
    sandbox.autoAimUiOpen = true;
    tick(20);
    aa = status().autoAim;
    const downsAfterFail = touchMock.downs;
    check('mem autoAim release (up+cancel both fail): no cancel-all fallback, local release + cooldown, error recorded, physicalActive untouched',
        aa.touchDown === false && aa.lastUpOk === false && aa.lastCancelOk === false && aa.lastReleaseReason === 'ui_open' &&
        aa.pauseReason === 'ui_open' && aa.cancelAllCount === 0 &&
        aa.lastError.indexOf('touch.up:') >= 0 && aa.lastError.indexOf('touch.cancel:') >= 0 &&
        !touchLog.some((e) => e.m === 'cancel' && (!e.opts || e.opts.id === undefined || e.opts.all === true)) &&
        touchMock.physicalActive === true && aa.physicalActive === true,
        JSON.stringify({ up: aa.lastUpOk, cancel: aa.lastCancelOk, err: aa.lastError, cancelAll: aa.cancelAllCount, phys: aa.physicalActive }));
    delete sandbox.autoAimUiOpen;
    tick(20);
    check('mem autoAim release failure cooldown: no immediate re-down after failed up/cancel; native cleanup/backoff owns residual',
        touchMock.downs === downsAfterFail && status().autoAim.touchDown === false,
        JSON.stringify({ downs: touchMock.downs - downsAfterFail, down: status().autoAim.touchDown }));
    touchMock.down = false; touchMock.failNext = ''; touchMock.failCancelNext = false; touchMock.physicalActive = false;
    tick(400); tick(100);
    const allUpEvents = touchLog.filter((e) => e.m === 'up');
    const allCancelEvents = touchLog.filter((e) => e.m === 'cancel');
    check('mem autoAim all touch releases are id6-only: every up has id6 + finite coords, every cancel has {id:6}, no cancel-all ever, cancelAllCount=0',
        allUpEvents.length >= 3 && allUpEvents.every((e) => e.id === 6 && Number.isFinite(e.x) && Number.isFinite(e.y)) &&
        allCancelEvents.length >= 2 && allCancelEvents.every((e) => e.opts && e.opts.id === 6 && e.opts.all !== true) &&
        status().autoAim.cancelAllCount === 0,
        JSON.stringify({ ups: allUpEvents.length, cancels: allCancelEvents.length, sampleUp: allUpEvents.slice(-2), sampleCancel: allCancelEvents.slice(-2) }));

    // OFF releases immediately and removes the circle; residual finger 0.
    forceTouchDown();
    const upsBeforeOff = touchMock.ups;
    sandbox.espSetConfig({ autoAim: false }); tick(50);
    aa = status().autoAim;
    check('mem autoAim: disabling autoAim releases the synthetic finger immediately, removes circle, residual 0',
        aa.enabled === false && aa.touchDown === false && touchMock.down === false && touchMock.ups > upsBeforeOff &&
        !scene().ops.some((o) => o.t === 'circle' && o.r === 400) && aa.paused === true && (aa.pauseReason === 'disabled' || aa.lastReleaseReason === 'disabled' || aa.lastReleaseReason === 'config'),
        JSON.stringify({ en: aa.enabled, down: aa.touchDown, p: aa.pauseReason, why: aa.lastReleaseReason }));
    sandbox.espResetConfig();
    touchMock.simulateCamera = false; touchMock.physicalActive = false;


    // 8. Detached target: mem reads are refused for other pids; engine reports no attached target when att=0.
    const mem2 = makeMem(img, PID, BASE);
    // (a) The mock itself can serve another pid only when asked; KnivesESP never asks for one.
    check('mem fixture: no failed/refused reads or out-of-range addresses were issued', mock.calls.outOfRange === 0 && mock.calls.fails === 0, JSON.stringify(mock.calls));
    // ---- Scheduler (orchestrator) integration tests on the real memory fixture ----
    // (a) heavy/slow P3 + read latency must not stall P0 camera/AutoAim/draw; (b) real skeleton slicing/cursors;
    // (d) AutoAim task error isolation + safe release; (e) snapshot consistency; (f) per-tick read cap.
    const readLatency = { ms: 0 };
    const memReadMethods = ['u8', 'u16', 'u32', 's32', 'u64', 's64', 'f32', 'f64', 'vec3f', 'readHex', 'readCString', 'readBytes'];
    const origMemFns = {};
    for (const mth of memReadMethods) {
        if (typeof mock.mem[mth] !== 'function') continue;
        origMemFns[mth] = mock.mem[mth];
        mock.mem[mth] = function () {
            if (readLatency.ms > 0) clock.now += readLatency.ms;
            return origMemFns[mth].apply(mock.mem, arguments);
        };
    }
    // Repair the corrupted bot rig and reset caches for a clean controlled scheduler fixture run.
    for (let i = 0; i < 15; i++) {
        img.f32(skelBot.localAddr(i), (i % 3) * 0.1);
        img.f32(skelBot.localAddr(i) + 4, 1.2 - i * 0.05);
        img.f32(skelBot.localAddr(i) + 8, 0);
    }
    img.u64(skelBot.actor + 0xD0, skelBot.pose);
    img.u64(skelMain.actor + 0xD0, skelMain.pose);
    sandbox.espResetConfig();
    setSpaceWorld(buildAoiWorld(baseRows));
    img.f32(cam + 0x7C, 0); img.f32(cam + 0x80, 1); img.f32(cam + 0x84, 0);
    img.f32(cam + 0x46C, 60);
    setFixtureCam(Math.PI, 0);
    img.f64(enemyProps.slots.health, 75.0); img.f64(enemyProps.slots.max_health, 100.0); img.s64(enemyProps.slots.is_dying, 0);
    touchLog.length = 0; touchMock.down = false; touchMock.failNext = ''; touchMock.failCancelNext = false;
    touchMock.downs = 0; touchMock.moves = 0; touchMock.ups = 0; touchMock.cancels = 0; touchMock.lastMoveX = undefined; touchMock.lastMoveY = undefined;
    touchMock.physicalActive = false; touchMock.simulateCamera = true; touchMock.camYaw = Math.PI; touchMock.camPitch = 0;
    delete sandbox.autoAimUiOpen; delete sandbox.autoAimUiOpenProvider; delete sandbox.visibleCheckEntity; delete sandbox.visibleCheckAvailable;
    vm.runInContext('PID = 0; BASE = 0; resetAllCaches();', sandbox);
    sandbox.espScheduler.removeTask('t.p3.heavy');
    sandbox.espScheduler.removeTask('t.snap.mut');
    sandbox.espScheduler.removeTask('t.snap.throw');
    sandbox.espScheduler.removeTask('t.p3.hog');
    sandbox.espSetConfig({ demo: false, autoAim: true, autoAimRadius: 400, autoAimShowCircle: true, autoAimTargetPoint: 'head',
        autoAimIncludeBots: false, autoAimIncludeDowned: false, visibleCheck: false,
        autoAimDeadzonePt: 6, autoAimStickyPx: 0, autoAimPauseOnUi: true, autoAimPauseOnAds: false,
        autoAimMaxAngularStepDeg: 1.5, autoAimLead: true, autoAimBulletSpeed: 800, autoAimLeadMaxMs: 1200, autoAimGravity: 0,
        updateHz: 60, showBones: true, showHeadMarker: true, showHpBar: true, showNames: true, useTeamPalette: false, hideBots: false, showTeam: true,
        predictionMs: 0, maxEntities: 24, showProgress: false, captureProtection: '通常（スクショ・録画に映る）' });
    for (let i = 0; i < 26; i++) tick(100);
    let sw = status();
    check('mem scheduler: warm-up locks AutoAim on the fixture world and scheduler reports locked-priority budgets with P0-P3 task diagnostics',
        sw.autoAim.locked === true && sw.autoAim.target && sw.autoAim.target.id === 'enemy1' && sw.autoAim.touchDown === true && touchMock.down === true &&
        sw.stats.avatars === 7 && sw.drawnItems.length >= 5 && sw.scheduler.shedding.lockPriority === true &&
        sw.scheduler.tasks['p0.target_camera'].runs >= 26 && sw.scheduler.tasks['p0.autoaim'].runs >= 26 && sw.scheduler.tasks['p0.scene'].runs >= 26 && sw.scheduler.tasks['p0.publish'].runs >= 26 &&
        sw.scheduler.tasks['p1.entities'].runs > 0 && sw.scheduler.tasks['p2.visuals'].runs > 0 && sw.scheduler.tasks['p3.candidates'].runs > 0 &&
        sw.scheduler.tasks['p2.visuals'].pending === false && sw.scheduler.budgets.p1Reads === 520 &&
        sw.scheduler.budgets.p2Reads === Math.round(1250 * 0.8) && sw.scheduler.budgets.p3Reads === Math.round(450 * 0.6) &&
        typeof sw.scheduler.tasks['p2.props'].sliceCursor === 'object' && sw.scheduler.tasks['p2.props'].sliceCursor === null &&
        sw.scheduler.tick.reads === sw.diag.readCalls && sw.scheduler.snapshot.records >= 7 && sw.scheduler.snapshot.commits > 0 && sw.diag.scheduler &&
        sw.diag.scheduler.lockPriority === true && sw.diag.scheduler.msP0 === sw.scheduler.tick.msP0,
        JSON.stringify({ aa: sw.autoAim && { l: sw.autoAim.locked, t: sw.autoAim.target && sw.autoAim.target.id, down: sw.autoAim.touchDown }, stats: sw.stats, drawn: sw.drawnItems && sw.drawnItems.length,
            budgets: sw.scheduler && sw.scheduler.budgets, pending: sw.scheduler && sw.scheduler.tasks['p2.visuals'].pending, lock: sw.scheduler && sw.scheduler.shedding.lockPriority }));

    // (a) Heavy P3 task + read latency (0.4 ms per memory read): P0 camera/AutoAim/scene keep running every tick,
    // P3 is sliced/shed, and the tick work time stays bounded.
    sandbox.__schedBurn1 = vm.runInContext('(function () { u64(' + (cam + 0x7C) + '); })', sandbox);
    let heavyCount = 0;
    sandbox.espScheduler.defineTask({ name: 't.p3.heavy', priority: 3, intervalMs: 0, budgetMs: 20, maxReads: 400, sliceable: true,
        run: (now, ctx) => {
            for (let k = 0; k < 300; k++) {
                sandbox.__schedBurn1(); heavyCount++;
                ctx.setCursor('h=' + heavyCount);
                if (ctx.step()) { ctx.yield('budget'); return sandbox.espScheduler.continueToken; }
            }
            return true;
        } });
    readLatency.ms = 0.4;
    const latBase = status();
    const lat0 = { built: latBase.draw.builtScenes, downs: touchMock.downs, ups: touchMock.ups, failures: latBase.autoAim.failures, camRuns: latBase.scheduler.tasks['p0.target_camera'].runs,
        aaRuns: latBase.scheduler.tasks['p0.autoaim'].runs, sceneRuns: latBase.scheduler.tasks['p0.scene'].runs, moves: latBase.autoAim.moves };
    let latAllCamOk = true, latAutoEvery = true, latSceneEvery = true, latLockedDown = true, latDrawn = true, latFailZero = true;
    let latP0Max = 0, latWorkMax = 0, latP3ReadsMax = 0, latTickReadsMax = 0, latAnyPending = false, latAnyShed = false, latLevelMax = 0, latHeavyHits = 0, latP3MsMax = 0;
    for (let i = 0; i < 14; i++) {
        tick(16);
        const st = status(), sc = st.scheduler, tk = sc.tasks;
        if (!st.cam || !(st.cam.w > 0) || st.cam.error) latAllCamOk = false;
        if (tk['p0.target_camera'].runs !== lat0.camRuns + i + 1) latAutoEvery = false;
        if (tk['p0.autoaim'].runs !== lat0.aaRuns + i + 1) latAutoEvery = false;
        if (tk['p0.scene'].runs !== lat0.sceneRuns + i + 1 || sc.tick.msP0 < 0) latSceneEvery = false;
        if (!(st.autoAim.locked === true && st.autoAim.target && st.autoAim.target.id === 'enemy1' && st.autoAim.touchDown === true && touchMock.down === true)) latLockedDown = false;
        if (st.drawnItems.length < 1) latDrawn = false;
        if (st.autoAim.failures !== lat0.failures || touchMock.downs !== lat0.downs || touchMock.ups !== lat0.ups) latFailZero = false;
        latP0Max = Math.max(latP0Max, sc.tick.msP0);
        latWorkMax = Math.max(latWorkMax, sc.tick.workMs);
        latP3ReadsMax = Math.max(latP3ReadsMax, sc.tick.readsP3);
        latP3MsMax = Math.max(latP3MsMax, sc.tick.msP3);
        latTickReadsMax = Math.max(latTickReadsMax, st.diag.readCalls);
        if (tk['t.p3.heavy'].pending) latAnyPending = true;
        latHeavyHits = tk['t.p3.heavy'].budgetHits;
        if (sc.shedding.active) latAnyShed = true;
        latLevelMax = Math.max(latLevelMax, sc.shedding.level);
    }
    check('mem scheduler (a): under heavy P3 + 0.4ms read latency, P0 camera/AutoAim/scene run every tick, AutoAim stays locked/holding the same finger, P0/P3 time and tick reads stay bounded, and P3 yields/sheds',
        latAllCamOk && latAutoEvery && latSceneEvery && latLockedDown && latDrawn && latFailZero &&
        latP0Max <= 16 && latWorkMax <= 40 && latP3MsMax <= 6 && latP3ReadsMax <= 80 && latTickReadsMax <= 2700 &&
        latAnyPending === true && latHeavyHits >= 2 && (latAnyShed || latLevelMax >= 1) && heavyCount > 5,
        JSON.stringify({ camOk: latAllCamOk, every: latAutoEvery, scene: latSceneEvery, lockedDown: latLockedDown, drawn: latDrawn, failZero: latFailZero,
            p0Max: Math.round(latP0Max * 100) / 100, workMax: Math.round(latWorkMax * 100) / 100, p3MsMax: Math.round(latP3MsMax * 100) / 100, p3ReadsMax: latP3ReadsMax, tickReadsMax: latTickReadsMax,
            pending: latAnyPending, hits: latHeavyHits, shed: latAnyShed, levelMax: latLevelMax, heavyCount }));
    // Read latency removed, heavy P3 task disabled: watchdog recovers to level 0 and P2/P3 resume.
    readLatency.ms = 0;
    sandbox.espScheduler.removeTask('t.p3.heavy');
    for (let i = 0; i < 26; i++) tick(16);
    sw = status();
    check('mem scheduler (a2): watchdog restores level 0 after fast ticks (restoreCount) and P2/P3/skeleton work resumes with AutoAim still locked',
        sw.scheduler.shedding.level === 0 && sw.scheduler.shedding.active === false && sw.scheduler.shedding.restoreCount >= 1 &&
        !sw.scheduler.tasks['t.p3.heavy'] && sw.scheduler.tasks['p2.visuals'].pending === false && sw.scheduler.tasks['p2.props'].runs > 0 &&
        sw.autoAim.locked === true && sw.autoAim.touchDown === true && touchMock.down === true && sw.drawnItems.length >= 5 &&
        sw.scheduler.tasks['p1.entities'].lastReads > 0 && sw.stats.avatars === 7,
        JSON.stringify({ shed: sw.scheduler.shedding, aa: { l: sw.autoAim.locked, d: sw.autoAim.touchDown }, drawn: sw.drawnItems.length, stats: sw.stats, p1r: sw.scheduler.tasks['p1.entities'].lastReads }));

    // (b) Real built-in slicing: a forced skeleton/model reset under latency yields mid-scan (bone-map/bone-local
    // cursor), keeps the scene/AutoAim running from committed snapshots, and completes across ticks with bones 15.
    readLatency.ms = 0.8;
    sandbox.espSetConfig({ showBones: false });
    tick(20);
    sandbox.espSetConfig({ showBones: true });
    let slicePendingSeen = false, sliceCursorSeen = null, sliceBuiltOk = true, sliceAutoOk = true;
    let sliceBuilt0 = status().draw.builtScenes;
    for (let i = 0; i < 8; i++) {
        tick(20);
        const st = status(), tv = st.scheduler.tasks['p2.visuals'];
        if (tv.pending) { slicePendingSeen = true; if (!sliceCursorSeen && tv.sliceCursor) sliceCursorSeen = tv.sliceCursor; }
        if (st.draw.builtScenes !== sliceBuilt0 + i + 1) sliceBuiltOk = false;
        if (!(st.autoAim.locked === true && st.autoAim.touchDown === true && touchMock.down === true)) sliceAutoOk = false;
    }
    const sliceMid = status();
    readLatency.ms = 0;
    let sliceTicks = 0;
    while (status().scheduler.tasks['p2.visuals'].pending && sliceTicks++ < 80) tick(30);
    for (let i = 0; i < 10; i++) tick(120);
    const sliceDone = status();
    check('mem scheduler (b): forced skeleton re-resolution under latency slices built-in bone work with a cursor, keeps P0 scene/AutoAim publishing, then resumes to complete bones without losing data',
        slicePendingSeen && !!sliceCursorSeen && /^(bonemap:|bonelocals:|visuals:|headrig:|props)/.test(sliceCursorSeen) &&
        sliceBuiltOk && sliceAutoOk && sliceMid.scheduler.tasks['p2.visuals'].budgetHits >= 1 &&
        sliceDone.scheduler.tasks['p2.visuals'].pending === false && sliceDone.drawnItems.length >= 5 &&
        sliceDone.drawnItems.some((d) => d.id === 'enemy1' && d.bones === 15) && sliceDone.drawnItems.every((d) => d.box && d.box.b > d.box.t) &&
        sliceDone.autoAim.locked === true && sliceDone.autoAim.touchDown === true &&
        sliceDone.scheduler.snapshot.commits > sliceMid.scheduler.snapshot.commits,
        JSON.stringify({ pending: slicePendingSeen, cursor: sliceCursorSeen, builtOk: sliceBuiltOk, autoOk: sliceAutoOk, midHits: sliceMid.scheduler.tasks['p2.visuals'].budgetHits, sliceTicks,
            pendingAfter: sliceDone.scheduler.tasks['p2.visuals'].pending, drawn: sliceDone.drawnItems.map((d) => d.id + ':' + (d.bones || 0)), commits: [sliceMid.scheduler.snapshot.commits, sliceDone.scheduler.snapshot.commits] }));

    // (e) Snapshot consistency: working-record mutation without commit is invisible to P0 scene/AutoAim until the
    // task commits; old snapshot objects stay immutable and generation numbers are monotonic.
    const schSnapProbe = vm.runInContext('(function () { var o = null; entityCache.forEach(function (r, k) { if (r.id === "enemy1" && r.snap) o = { ptr: k, gen: r.snap.gen, name: r.snap.name, hp: r.snap.hp }; }); return o; })()', sandbox);
    vm.runInContext('globalThis.__snapCommit = function (ptr) { commitSnapshot(entityCache.get(ptr), Date.now(), "props"); };', sandbox);
    vm.runInContext('globalThis.__snapSet = function (ptr, name, hp) { var r = entityCache.get(ptr); r.name = name; r.propName = name; r.hp = hp; };', sandbox);
    const schSnapOldRef = vm.runInContext('entityCache.get(' + schSnapProbe.ptr + ').snap', sandbox);
    let schSnapMutPhase = 0;
    sandbox.espScheduler.defineTask({ name: 't.snap.mut', priority: 2, intervalMs: 0, budgetMs: 1, deadlineMs: 0, run: () => {
        if (schSnapMutPhase === 0) { schSnapMutPhase = 1; sandbox.__snapSet(schSnapProbe.ptr, 'MUTATED_NAME', 0.11); return true; }
        if (schSnapMutPhase === 1) { schSnapMutPhase = 2; sandbox.__snapCommit(schSnapProbe.ptr); return true; }
        return true;
    } });
    tick(20);
    const schSnap1 = status();
    const schSnap1Ent = entById(schSnap1, 'enemy1');
    const schScen1 = scene();
    const schOldRefStillOld = schSnapOldRef.name === schSnapProbe.name && schSnapOldRef.hp === schSnapProbe.hp && schSnapOldRef.gen === schSnapProbe.gen;
    const schSnapAfter1 = vm.runInContext('(function () { var r = entityCache.get(' + schSnapProbe.ptr + '); return { gen: r.snap.gen, name: r.snap.name, hp: r.snap.hp, sameObj: r.snap === ' + 'undefined' + ' }; })()', sandbox);
    const schSceneNames1 = schScen1.ops.filter((o) => o.t === 'text').map((o) => o.s);
    const schDrawn1 = schSnap1.drawnItems.find((d) => d.id === 'enemy1');
    tick(20);
    const schSnap2 = status();
    const schSnapAfter2 = vm.runInContext('(function () { var r = entityCache.get(' + schSnapProbe.ptr + '); return { gen: r.snap.gen, name: r.snap.name, hp: r.snap.hp }; })()', sandbox);
    const schScen2 = scene();
    const schSceneNames2 = schScen2.ops.filter((o) => o.t === 'text').map((o) => o.s);
    const schDrawn2 = schSnap2.drawnItems.find((d) => d.id === 'enemy1');
    sandbox.espScheduler.removeTask('t.snap.mut');
    check('mem scheduler (e): an uncommitted working-record mutation is invisible to P0 scene/AutoAim (old snapshot kept, still immutable), and becomes visible only after commit with a higher generation',
        schSnapProbe && schSnapProbe.name === 'EnemyOne' && schOldRefStillOld &&
        schSnapAfter1.name === 'EnemyOne' && schSnapAfter1.gen > schSnapProbe.gen && schSnapAfter1.hp === schSnapProbe.hp &&
        schSnap1Ent && schSnap1Ent.name === 'MUTATED_NAME' &&
        schDrawn1 && schDrawn1.name === 'EnemyOne' && schSceneNames1.indexOf('MUTATED_NAME') < 0 &&
        schSnapAfter2.name === 'MUTATED_NAME' && schSnapAfter2.gen > schSnapAfter1.gen && near(schSnapAfter2.hp, 0.11, 1e-6) &&
        schDrawn2 && schDrawn2.name === 'MUTATED_NAME' && schSceneNames2.indexOf('MUTATED_NAME') >= 0 && schOldRefStillOld,
        JSON.stringify({ probe: schSnapProbe, after1: schSnapAfter1, after2: schSnapAfter2, oldRef: { name: schSnapOldRef.name, hp: schSnapOldRef.hp, gen: schSnapOldRef.gen }, schDrawn1: schDrawn1 && schDrawn1.name, schDrawn2: schDrawn2 && schDrawn2.name, schSceneNames1, schSceneNames2 }));
    // Restore the mutated working fields to the committed values for the remaining checks.
    vm.runInContext('(function () { var r = entityCache.get(' + schSnapProbe.ptr + '); r.name = "' + schSnapProbe.name + '"; r.propName = "' + schSnapProbe.name + '"; r.hp = ' + schSnapProbe.hp + '; commitSnapshot(r, Date.now(), "props"); })()', sandbox);
    tick(20);

    // (d) AutoAim task failure isolation: exception releases the reserved finger safely, loop/P0 scene/camera keep running.
    if (!touchMock.down) {
        img.f32(cam + 0x7C, 0.0); tick(20); img.f32(cam + 0x7C, 0.6);
        for (let i = 0; i < 16 && !touchMock.down; i++) tick(20);
    }
    const preIsolate = status();
    vm.runInContext('var __origAutoAimRun = SCHED.byName["p0.autoaim"].run;', sandbox);
    sandbox.espScheduler.defineTask({ name: 'p0.autoaim', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 1.2, maxReads: 48, run: () => { throw new Error('autoaim-boom'); } });
    const iso0 = { downs: touchMock.downs, ups: touchMock.ups, built: preIsolate.draw.builtScenes, camRuns: preIsolate.scheduler.tasks['p0.target_camera'].runs, cancelAll: preIsolate.autoAim.cancelAllCount };
    const cancelLogBefore = touchLog.filter((e) => e.m === 'cancel').length;
    tick(20);
    const iso1 = status(), aa1 = iso1.autoAim, t1 = iso1.scheduler.tasks;
    const upIso = touchLog.slice().reverse().find((e) => e.m === 'up');
    check('mem scheduler (d): a throwing p0.autoaim task is isolated: finger is released safely as id6-only up (no cancel-all), error/backoff recorded, and camera/scene/P1 tasks keep running',
        touchMock.down === false && aa1.touchDown === false && aa1.lastReleaseReason === 'autoaim-error' && aa1.pauseReason === 'error' &&
        aa1.lastError.indexOf('autoaim task error') === 0 && aa1.lastError.indexOf('autoaim-boom') >= 0 &&
        touchMock.ups > iso0.ups && upIso && upIso.id === 6 && Number.isFinite(upIso.x) && Number.isFinite(upIso.y) &&
        aa1.cancelAllCount === 0 && touchLog.filter((e) => e.m === 'cancel').length === cancelLogBefore &&
        t1['p0.autoaim'].errors === 1 && t1['p0.autoaim'].backoffUntil > clock.now && t1['p0.autoaim'].lastError.indexOf('autoaim-boom') >= 0 &&
        iso1.cam && iso1.cam.w > 0 && !iso1.cam.error && t1['p0.target_camera'].runs === iso0.camRuns + 1 &&
        iso1.draw.builtScenes === iso0.built + 1 && iso1.scheduler.tasks['p0.scene'].runs >= preIsolate.scheduler.tasks['p0.scene'].runs + 1 &&
        iso1.drawnItems.length >= 5 && iso1.lastTickError === '' && iso1.scheduler.tick.errors >= 1,
        JSON.stringify({ down: touchMock.down, aa: { td: aa1.touchDown, why: aa1.lastReleaseReason, p: aa1.pauseReason, err: aa1.lastError, cancelAll: aa1.cancelAllCount }, upIso,
            task: { errors: t1['p0.autoaim'].errors, backoff: t1['p0.autoaim'].backoffUntil - clock.now, lastError: t1['p0.autoaim'].lastError }, built: iso1.draw.builtScenes - iso0.built, drawn: iso1.drawnItems.length }));
    tick(20);   // still inside 100ms backoff: skipped, no touch, loop continues
    const iso2 = status();
    check('mem scheduler (d2): while p0.autoaim is in backoff it is skipped, the finger stays released, and P0/P1/P0.post tasks keep completing',
        iso2.scheduler.tasks['p0.autoaim'].skipped >= 1 && touchMock.down === false && iso2.autoAim.touchDown === false &&
        iso2.draw.builtScenes === iso0.built + 2 && iso2.scheduler.tasks['p0.target_camera'].runs === iso0.camRuns + 2 &&
        iso2.scheduler.tasks['p0.publish'].runs >= preIsolate.scheduler.tasks['p0.publish'].runs + 2 && iso2.lastTickError === '',
        JSON.stringify({ skipped: iso2.scheduler.tasks['p0.autoaim'].skipped, built: iso2.draw.builtScenes - iso0.built, cam: iso2.scheduler.tasks['p0.target_camera'].runs - iso0.camRuns }));
    vm.runInContext('espScheduler.defineTask({ name: "p0.autoaim", priority: 0, phase: "pre", intervalMs: 0, budgetMs: 1.2, maxReads: 48, run: __origAutoAimRun });', sandbox);
    setFixtureCam(touchMock.camYaw + 0.12, touchMock.camPitch + 0.02);
    for (let i = 0; i < 12 && !touchMock.down; i++) tick(60);
    const iso3 = status();
    check('mem scheduler (d3): after restoring p0.autoaim it re-locks the nearest target and resumes single-finger tracking (cancelAllCount stays 0)',
        iso3.autoAim.locked === true && iso3.autoAim.target && !!iso3.autoAim.target.id && iso3.autoAim.touchDown === true && touchMock.down === true &&
        iso3.autoAim.cancelAllCount === 0 && iso3.drawnItems.length >= 5,
        JSON.stringify({ locked: iso3.autoAim.locked, t: iso3.autoAim.target && iso3.autoAim.target.id, down: touchMock.down, cancelAll: iso3.autoAim.cancelAllCount }));

    // (f) Per-tick read cap with a low cap + a greedy P3 task: every tick stays within schedTotalReads while P0 keeps running.
    readLatency.ms = 0;
    sandbox.espSetConfig({ schedTotalReads: 520, schedP0ReserveReads: 160, schedP1Reads: 180, schedP2Reads: 140, schedP3Reads: 140, schedHardMargin: 32 });
    let hogDone = 0;
    sandbox.espScheduler.defineTask({ name: 't.p3.hog', priority: 3, intervalMs: 0, budgetMs: 20, maxReads: 1000, sliceable: true, run: (now, ctx) => {
        while (hogDone < 2000) {
            sandbox.__schedBurn1(); hogDone++;
            ctx.setCursor('g=' + hogDone);
            if (ctx.step()) { ctx.yield('budget'); return sandbox.espScheduler.continueToken; }
        }
        return true;
    } });
    let capAllWithin = true, capMax = 0, capP0Every = true, capSceneEvery = true, capAutoOk = true;
    const cap0 = status();
    const capStart = { built: cap0.draw.builtScenes, camRuns: cap0.scheduler.tasks['p0.target_camera'].runs, aaRuns: cap0.scheduler.tasks['p0.autoaim'].runs };
    for (let i = 0; i < 8; i++) {
        tick(16);
        const st = status();
        capMax = Math.max(capMax, st.diag.readCalls);
        if (st.diag.readCalls > 520) capAllWithin = false;
        if (st.scheduler.tasks['p0.target_camera'].runs !== capStart.camRuns + i + 1 || st.scheduler.tasks['p0.autoaim'].runs !== capStart.aaRuns + i + 1) capP0Every = false;
        if (st.draw.builtScenes !== capStart.built + i + 1) capSceneEvery = false;
        if (!(st.autoAim.locked === true && st.autoAim.touchDown === true && touchMock.down === true && st.drawnItems.length >= 1)) capAutoOk = false;
    }
    const capEnd = status();
    check('mem scheduler (f): with a 520-read per-tick cap and a greedy P3 task, every tick stays <= cap, P3 is sliced with cursors, and P0 camera/AutoAim/scene still run every tick',
        capAllWithin && capMax <= 520 && capMax > 0 && hogDone > 0 && hogDone < 2000 && capP0Every && capSceneEvery && capAutoOk &&
        capEnd.scheduler.tasks['t.p3.hog'].budgetHits >= 2 && capEnd.scheduler.tasks['t.p3.hog'].pending === true &&
        capEnd.scheduler.budgets.totalReads === 520 && capEnd.scheduler.readCap.totalReads === 520 &&
        capEnd.scheduler.tick.reads === capEnd.diag.readCalls,
        JSON.stringify({ capAllWithin, capMax, hogDone, p0Every: capP0Every, sceneEvery: capSceneEvery, autoOk: capAutoOk, hogHits: capEnd.scheduler.tasks['t.p3.hog'].budgetHits,
            pending: capEnd.scheduler.tasks['t.p3.hog'].pending, budgets: capEnd.scheduler.budgets, tick: capEnd.scheduler.tick }));
    sandbox.espScheduler.removeTask('t.p3.hog');
    // Restore default scheduler budgets for any subsequent checks.
    sandbox.espSetConfig({ schedTotalReads: 2700, schedP0ReserveReads: 260, schedP1Reads: 520, schedP2Reads: 1250, schedP3Reads: 450, schedHardMargin: 64 });
    readLatency.ms = 0;
    void mem2;
}

module.exports = { runMemoryTests };
