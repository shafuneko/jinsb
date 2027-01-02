// KnivesESP - canvas ESP overlay for 荒野行動 (App Store process "Game") as an updatable jinsb script.
// Runs in jinsb's persistent script engine with the generic `mem` (read-only KRW memory) and `overlay`
// (SpringBoard transparent canvas overlay) APIs. No game-process injection; no writes.
//
// Chains (confirmed 2026-12-31 on iOS 27.2.1 / Game):
//   /Game base            mem.module(pid, "/Game").start
//   camera                base+0x6E6C968 -> +0x40 -> +0x58 -> +0x248 = ICamera; matrix f32[12] +0x434,
//                         fov +0x46C, w/h u16 +0x420/+0x422, origin f32[3] +0x7C; W2S as grampus report 66.
//   Python heap           _PyRuntime base+0x6CDB9C0 ("xdebugpy", version 0x030E00F0) -> headOff +0x28 ->
//                         interp -> builtins (+builtinsOff) dict -> ['genv'] (ClientEnv) -> space / combat_player.
//   entities (AOI)        space.entities (CombatAvatar / PlayerCombatAvatar / PlayerAvatar / robots),
//                         space.avatars (dynamic subset), space.robots (bot models) and
//                         space.lookup_entities[typeName] index; duplicate pointers are merged. Avatar models
//                         are any *Model class (BattleRoyaleModel, DeathMatchModel, HelenBattleRoyaleModel, ...);
//                         GObject/NoneType placeholders are skipped and retried.
//   world position        avatar.model (*Model) -> attr 'model' (IEntity Python wrapper 48B) ->
//                         wrapper+0x20 = PyIEntity -> +0x18 = native Messiah::IEntity ->
//                         float3 pos @+0x7C + int3 correction @+0x18C (all 0x7fffffff = 0), rotation 3x3
//                         column-major f32 @+0x58..+0x7B.
//   bones                 native IEntity +0x40 = component array, +0xa0..+0xaf = signed component slots
//                         (0x80|idx -> comps[idx]); +0xa1 is the canonical Skeleton component, with the model
//                         attr '_skeleton' (ActorComponent wrapper 48B -> +0x20 PyActorComponent -> +0x18 native
//                         ActorComponent) as a fallback when it is present and not NoneType (DeathMatchModel has
//                         _skeleton=None). Candidates are validated by vptr (+ /Game) and chain:
//                         +0xD0 poseCtx -> +0xA8 boneholder -> +0x10 begin / +0x18 end; bone entry stride 0xA0;
//                         local translation f32[3] @entry+0x54; binfo @entry+0x88 (stride 0x88); binfo+0x58 =
//                         name record (stride 0x40; length = u32 @+0x0C (upper 32 bits of +0x08), chars @+0x18).
//                         The skeleton with biped Pelvis/Neck/Spine markers is preferred (small attachment
//                         skeletons are rejected). bone world = R_entity * local_translation + entity world pos.
//                         Head bone is optional: prefer biped Head / FACIAL_head / *head* names, else estimate
//                         the head from neck local + 0.22 m along model-space +Y transformed by R_entity.
//                         Bone indices differ per rig -> resolve by name; re-validate the chain and retry after
//                         a skeleton regeneration or unreadable pose.
//   team                  remote CombatAvatar attr is_in_team (bool); bots: type name, class dict flags
//                         (IsRobot/IsBattleRoyalRobot via the type MRO) and instance robot flags.
//   HP / names / faction  asiocore entity properties (read-only): E+0x20 -> ds -> +0x20 shared -> +0x10 P1;
//                         P1+0x18 -> V (area_map_custom_fix_props_simple: +0x18 slot array of 16B entries,
//                         +0x20 end); P1+0x00 -> P2 -> +0x20 P3 (area_prop_index_obj::props_type: +0x10 buckets,
//                         +0x18 nbuckets, +0x28 count). Map node {next, hash, key(PyUnicode*), prop_info*};
//                         prop_info +0x00 u32 slot, +0x04 flags, +0x30 type_desc (+0x08 declared tag). Slot
//                         +0x00 payload, +0x08 tag: 0=int64/bool, 1=double, 2/5=libc++ std::string*, 3/4=PyObject*.
//                         health/max_health (double), faction (int, -1=unset), name/role_id/head_url (tag 2
//                         string), is_dying (int). Map scan is cached per class (P3); health is re-read per tick.
//   palette / style       teammates always teammateColor (green), bots botColor (#FF2D95, dashed/translucent),
//                         enemies enemyColor or team palette (enemies only); thin lines/corners, thin snap,
//                         2 pt HP bar; bones are a stick figure drawn only with lines (head->neck->pelvis spine,
//                         shoulders/arms, hips/legs; alpha 0.85, 0.7-1.0 pt, no head circle); default updateHz 30;
//                         one-line stats (players + FPS + breakdown) at statsPosition (topLeft default / topRight /
//                         topCenter), size 9. Prefs titles/options are Japanese; old English values stay accepted.
//   render rate           renderFps (default 60; auto = device maximum refresh rate; 60 / 90 / 120, capped to the
//                         device's maximumFramesPerSecond) is sent as scene.targetFps; the ScriptCanvas renderer keeps
//                         requestAnimationFrame at the display rate (120 Hz ProMotion with Info.plist
//                         CADisableMinimumFrameDurationOnPhone + preferredFrameRateRange) and throttles canvas
//                         draws to targetFps; frames without a new scene are not redrawn. updateHz (data/read rate)
//                         is 5..120, default 30; boneHz stays 20.
//   update cost           camera/positions/boxes/snap lines every tick; bone local reads are cached per entity
//                         and refreshed at boneHz (default 20 Hz, <= 15 Hz at updateHz 30); cached locals are
//                         re-transformed with the latest entity pos/rot every tick. Identical scenes (non-demo,
//                         static/lobby) skip overlay.draw. espStatus().diag exposes readCalls/tick, skelReads,
//                         skelCached, skelRefreshed, draws/drawSkipped, requested/actual Hz and loop ms;
//                         espStatus().render exposes rAF fps, drawFps, targetFps, requested renderFps and
//                         maximumFramesPerSecond; espStatus().engine exposes the KRW carrier (socket / ane+bulk)
//                         and recommendedUpdateHz (15 on ANE, 30 on socket).
//   skeleton validation   only full biped rigs are adopted (>= 128 bones + Pelvis/Neck/Spine + limb markers);
//                         small/other component skeletons (50/80 bones) are rejected, retried after 1 s and
//                         fall back to the box meanwhile.
//   bot names             asiocore std::string names are decoded as strict UTF-8 first; on invalid UTF-8 the
//                         bytes are decoded as Shift-JIS (TextDecoder('shift_jis') when available, else a
//                         built-in kana/ASCII table); player names stay UTF-8.
//   recovery              overlay.draw failures (3 consecutive / 1.5 s without success) or a stale renderer
//                         rotation trigger overlay.reset()+overlay.show() (rate-limited, 1.2 s pause after);
//                         periodic status log every 5 s, recovery log rate-limited to 5 s.
//
// The script owns all ESP logic and visuals; the native side only provides mem + overlay. Update it with
// MCP script_load {url|source,...} or through a jinsb Source (repo.json) - no IPA reinstall needed.

var RVA_ENGINE = 0x6E6C968;
var RVA_PY_RUNTIME = 0x6CDB9C0;
var PY_VERSION = 0x030E00F0;
var WORLD_TO_M = 1.0;          // IEntity transform units look like metres (camera-foot ~3, head-foot ~1.4)
var ENTITY_HEIGHT = 1.8;

// ---------------------------------------------------------------------------------------------------------
// Small helpers
// ---------------------------------------------------------------------------------------------------------
var HEXV = new Uint8Array(256);
(function () {
    var s = '0123456789abcdef';
    for (var i = 0; i < s.length; i++) { HEXV[s.charCodeAt(i)] = i; HEXV[s.toUpperCase().charCodeAt(i)] = i; }
})();

function hexToBytes(h) {
    var n = h.length >> 1, b = new Uint8Array(n);
    for (var i = 0; i < n; i++) b[i] = (HEXV[h.charCodeAt(2 * i)] << 4) | HEXV[h.charCodeAt(2 * i + 1)];
    return b;
}
function le32(b, o) { return (b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24)) >>> 0; }
function le64(b, o) { return le32(b, o) + le32(b, o + 4) * 4294967296; }
function f32sAt(b, o, n) {
    var dv = new DataView(b.buffer, b.byteOffset + o, n * 4), a = new Array(n);
    for (var i = 0; i < n; i++) a[i] = dv.getFloat32(i * 4, true);
    return a;
}
function isPtr(p) { return typeof p === 'number' && isFinite(p) && p > 0x1000 && p <= 0x7fffffffff; }
function fin(v) { return typeof v === 'number' && isFinite(v); }
function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
function pad4(v) { var n = Math.round(v * 10000) / 10000; return n; }
function jstr(v) {
    if (v === null || v === undefined) return '';
    var s = String(v), out = '';
    for (var i = 0; i < s.length; i++) {
        var c = s.charAt(i), code = s.charCodeAt(i);
        if (c === '"' || c === '\\') out += '\\' + c;
        else if (c === '\n') out += '\\n';
        else if (c === '\r') out += '\\r';
        else if (c === '\t') out += '\\t';
        else if (code < 0x20) out += ' ';
        else out += c;
    }
    return out;
}

// ---------------------------------------------------------------------------------------------------------
// Memory wrappers (read-only) + per-tick read accounting (every JS -> native mem call counts as one read)
// ---------------------------------------------------------------------------------------------------------
var PID = 0, BASE = 0;
var readCounter = 0, skelReadCounter = 0;
function u8(a) { if (!isPtr(a)) return null; readCounter++; return mem.u8(PID, a); }
function u16(a) { if (!isPtr(a)) return null; readCounter++; return mem.u16(PID, a); }
function u32(a) { if (!isPtr(a)) return null; readCounter++; return mem.u32(PID, a); }
function s32(a) { if (!isPtr(a)) return null; readCounter++; return mem.s32(PID, a); }
function u64(a) { if (!isPtr(a)) return null; readCounter++; return mem.u64(PID, a); }
function s64(a) { if (!isPtr(a)) return null; readCounter++; return mem.s64(PID, a); }
function f32v(a) { if (!isPtr(a)) return null; readCounter++; return mem.f32(PID, a); }
function f64v(a) { if (!isPtr(a)) return null; readCounter++; return mem.f64(PID, a); }
function vec3f(a) { if (!isPtr(a)) return null; readCounter++; return mem.vec3f(PID, a); }
function cstr(a, n) { if (!isPtr(a)) return null; readCounter++; return mem.readCString(PID, a, n || 64); }
function blob(a, len) {
    if (!isPtr(a) || !(len > 0)) return null;
    readCounter++;
    var h = mem.readHex(PID, a, len);
    if (h === null || h === undefined || h.length < len * 2) return null;
    return hexToBytes(h);
}

// ---------------------------------------------------------------------------------------------------------
// Python 3.14 heap reader
// ---------------------------------------------------------------------------------------------------------
var typeCache = {};
var keyNameCache = new Map();
var dictScanCache = new Map();
var DICT_CACHE_TTL_MS = 2000;          // re-scan every dict at least every 2 s even if version/keys/values/used look equal
var DICT_CACHE_SUSPICIOUS_TTL_MS = 250; // inconsistent headers (stale/reused memory?) are re-checked quickly
var dictScanSeq = 0;
var stats = { reads: 0 };

function typeInfoAt(tp) {
    if (!isPtr(tp)) return null;
    var t = typeCache[tp];
    if (t) return t;
    var namePtr = u64(tp + 0x18);
    if (!isPtr(namePtr)) return null;
    var name = cstr(namePtr, 48) || '';
    var flags = u64(tp + 0xA8); if (flags === null) return null;
    var basicsize = s64(tp + 0x20); if (basicsize === null) basicsize = 0;
    var dictoffset = s64(tp + 0x120); if (dictoffset === null) dictoffset = 0;
    var tpDictRaw = u64(tp + 0x108); if (tpDictRaw === null) return null;   // do not cache a half-read type
    var tpDict = tpDictRaw || 0;
    var htKeys = 0;
    if ((flags & 0x10) && (flags & 0x200)) htKeys = u64(tp + 0x370) || 0;
    t = { tp: tp, name: name, flags: flags, basicsize: basicsize, dictoffset: dictoffset, tpDict: tpDict, htKeys: htKeys };
    typeCache[tp] = t;
    return t;
}
function typeInfo(obj) {
    if (!isPtr(obj)) return null;
    var tp = u64(obj + 8);
    return isPtr(tp) ? typeInfoAt(tp) : null;
}
function typeName(obj) { var t = typeInfo(obj); return t ? t.name : ''; }

function pyUnicode(ptr, maxLen) {
    if (!isPtr(ptr)) return null;
    var t = typeInfo(ptr);
    if (!t || t.name !== 'str') return null;
    var hdr = blob(ptr + 0x10, 0x18);
    if (!hdr) return null;
    var len = le64(hdr, 0), state = le32(hdr, 0x10);
    if (len < 0 || len > (maxLen || 256)) return null;
    var kind = (state >> 2) & 7, compact = (state >> 5) & 1, ascii = (state >> 6) & 1;
    if (kind !== 1 && kind !== 2 && kind !== 4) return null;
    if (len === 0) return '';
    var addr;
    if (compact && ascii) { addr = ptr + 0x28; kind = 1; }
    else if (compact) addr = ptr + 0x38;
    else { addr = u64(ptr + 0x38); if (!isPtr(addr)) return null; }
    var bytes = blob(addr, len * kind);
    if (!bytes) return null;
    var s = '';
    if (kind === 1) {
        for (var i = 0; i < len; i++) s += String.fromCharCode(bytes[i]);
    } else if (kind === 2) {
        for (var j = 0; j + 1 < bytes.length; j += 2) s += String.fromCharCode(bytes[j] | (bytes[j + 1] << 8));
    } else {
        for (var k = 0; k + 3 < bytes.length; k += 4) {
            var cp = le32(bytes, k);
            if (cp >= 0 && cp <= 0x10FFFF) {
                if (String.fromCodePoint) s += String.fromCodePoint(cp);
                else s += String.fromCharCode(cp & 0xFFFF);
            }
        }
    }
    return s;
}

function pyNumber(ptr) {
    if (!isPtr(ptr)) return null;
    var t = typeInfo(ptr);
    if (!t) return null;
    if (t.name === 'float') return f64v(ptr + 0x10);
    if (t.name === 'bool') { var b = u8(ptr + 0x18); return b === null ? null : (b ? 1 : 0); }
    if (t.name === 'int') {
        var tag = u64(ptr + 0x10);
        if (tag === null) return null;
        var sc = tag & 3;
        if (sc === 1) return 0;
        if (sc !== 0 && sc !== 2) return null;
        var sign = 1 - sc, compact = tag < 16, nd = compact ? 1 : Math.floor(tag / 8);
        if (nd < 1 || nd > 4) return null;
        var db = blob(ptr + 0x18, nd * 4);
        if (!db) return null;
        var val = 0;
        for (var i = nd - 1; i >= 0; i--) val = val * 1073741824 + (le32(db, i * 4) & 0x3FFFFFFF);
        return sign * val;
    }
    return null;
}
function pyTruthy(ptr) { var v = pyNumber(ptr); return v === null ? null : v !== 0; }

function pyVec3(ptr) {
    if (!isPtr(ptr)) return null;
    var t = typeInfo(ptr);
    if (!t) return null;
    if (t.name !== 'list' && t.name !== 'tuple') return null;
    var n = u64(ptr + 0x10);
    if (n === null || n < 3 || n > 8) return null;
    var items = t.name === 'list' ? u64(ptr + 0x18) : ptr + 0x18;
    if (!isPtr(items)) return null;
    var b = blob(items, 24);
    if (!b) return null;
    var out = [0, 0, 0];
    for (var i = 0; i < 3; i++) {
        var v = pyNumber(le64(b, i * 8));
        if (v === null || !fin(v)) return null;
        out[i] = v;
    }
    return out;
}

function keyNameOf(keyPtr) {
    if (!isPtr(keyPtr)) return null;
    if (keyNameCache.has(keyPtr)) return keyNameCache.get(keyPtr);
    var n = null;
    var incl = blob(keyPtr + 0x10, 0x38);
    if (incl) {
        var len = le64(incl, 0), state = le32(incl, 0x10);
        var kind = (state >> 2) & 7, compact = (state >> 5) & 1, ascii = (state >> 6) & 1;
        if (kind === 1 && compact && ascii && len <= 0x20) {
            var s = '';
            for (var i = 0; i < len; i++) s += String.fromCharCode(incl[0x18 + i]);
            n = s;
        }
    }
    if (n === null) {
        var tn = typeName(keyPtr);
        if (tn === 'str') n = pyUnicode(keyPtr, 256);
    }
    if (keyNameCache.size > 4096) keyNameCache.clear();
    keyNameCache.set(keyPtr, n);
    return n;
}

// Scan a PyDictKeysObject (+ optional split PyDictValues) for wanted attribute names.
function scanDictEntries(keysPtr, valuesPtr, wanted, slots) {
    if (!isPtr(keysPtr)) return 0;
    var kh = blob(keysPtr + 0x08, 0x20);
    if (!kh) return 0;
    var log2Index = kh[1], kind = kh[2], nentries = le64(kh, 0x10);
    if (log2Index > 20 || nentries < 0 || nentries > 8192) return 0;
    var entriesAddr = keysPtr + 0x20 + Math.pow(2, log2Index);
    var wi = {};
    for (var w = 0; w < wanted.length; w++) wi[wanted[w]] = true;
    var remaining = wanted.length;
    var split = !!valuesPtr || kind === 2;
    var capacity = 0, valid = 0;
    if (split && isPtr(valuesPtr)) {
        var vh = blob(valuesPtr, 4);
        if (vh) { capacity = vh[0]; valid = vh[3]; }
    }
    var n = Math.min(nentries, 8192);
    if (!split) {
        var stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0, valOff = kind === 0 ? 16 : 8;
        var eb = blob(entriesAddr, n * stride);
        if (!eb) return 0;
        for (var i = 0; i < n && remaining > 0; i++) {
            var keyPtr = le64(eb, i * stride + keyOff);
            if (!isPtr(keyPtr)) continue;
            var name = keyNameOf(keyPtr);
            if (name === null || !wi[name] || slots[name]) continue;
            slots[name] = { keyObj: keyPtr, keySlot: entriesAddr + i * stride + keyOff, valSlot: entriesAddr + i * stride + valOff, valid: true };
            remaining--;
        }
    } else {
        if (!valid || !capacity) return 0;
        var eb2 = blob(entriesAddr, n * 16);
        if (!eb2) return 0;
        var m = Math.min(n, capacity);
        for (var j = 0; j < m && remaining > 0; j++) {
            var keyPtr2 = le64(eb2, j * 16);
            if (!isPtr(keyPtr2)) continue;
            var name2 = keyNameOf(keyPtr2);
            if (name2 === null || !wi[name2] || slots[name2]) continue;
            slots[name2] = { keyObj: keyPtr2, keySlot: entriesAddr + j * 16, valSlot: valuesPtr + 8 + 8 * j, valid: true };
            remaining--;
        }
    }
    return wanted.length - remaining;
}

function dictCollect(dictPtr, wanted, slots) {
    if (!isPtr(dictPtr)) return 0;
    var hdr = blob(dictPtr + 0x10, 0x20);
    if (!hdr) return 0;
    var keys = le64(hdr, 0x10), values = le64(hdr, 0x18);
    if (!isPtr(keys)) return 0;
    return scanDictEntries(keys, values, wanted, slots);
}

function dictFind(dictPtr, name) {
    var slots = {};
    dictCollect(dictPtr, [name], slots);
    return slots[name] || null;
}

function instanceCollect(obj, wanted, slots) {
    if (!isPtr(obj)) return 0;
    var t = typeInfo(obj);
    if (!t) return 0;
    if (t.flags & 0x10) {
        var d = u64(obj - 0x18);
        if (isPtr(d)) return dictCollect(d, wanted, slots);
        if ((t.flags & 0x04) && isPtr(t.htKeys)) return scanDictEntries(t.htKeys, obj + t.basicsize, wanted, slots);
        return 0;
    }
    if (t.dictoffset > 0 && t.dictoffset < 0x10000) {
        var dd = u64(obj + t.dictoffset);
        if (isPtr(dd)) return dictCollect(dd, wanted, slots);
    }
    return 0;
}

function slotGet(slot) {
    if (!slot || !slot.valid) return null;
    var k = u64(slot.keySlot);
    if (k !== slot.keyObj) { slot.valid = false; return null; }
    return u64(slot.valSlot);
}

// All live values of a dict, cached by PyDictObject ma_version_tag + keys + values pointers + used, with a TTL
// (DICT_CACHE_TTL_MS = 2 s). A version bump normally invalidates immediately, but a stale/reused dict pointer or a
// missed version update must not pin an old snapshot forever: after the TTL the dict is re-scanned. Inconsistent
// headers (used > nentries, used > 0 with no keys/entries) are marked suspicious and only cached briefly so a
// recycled pointer cannot look healthy. Each rescan gets a new scanSeq so candidateCache rebuilds its list too
// (reusing cached type names by value+key, so unchanged entries cost no extra type reads).
function dictEntries(dictPtr) {
    if (!isPtr(dictPtr)) return null;
    var hdr = blob(dictPtr + 0x10, 0x20);
    if (!hdr) return null;
    var used = le64(hdr, 0), version = le64(hdr, 8), keys = le64(hdr, 0x10), values = le64(hdr, 0x18);
    var now = Date.now();
    var cached = dictScanCache.get(dictPtr);
    if (cached && cached.version === version && cached.keys === keys && cached.values === values && cached.used === used &&
        (now - cached.at) < (cached.ttl || DICT_CACHE_TTL_MS)) return cached;
    var out = { used: used, version: version, keys: keys, values: values, nentries: 0, kind: 0, entries: [],
        at: now, ttl: DICT_CACHE_TTL_MS, scanSeq: ++dictScanSeq, corrupt: false, suspicious: false };
    if (!(used >= 0 && used <= 100000) || (used > 0 && !isPtr(keys))) {
        out.corrupt = true; out.suspicious = true; out.ttl = DICT_CACHE_SUSPICIOUS_TTL_MS;
    }
    if (isPtr(keys)) {
        var kh = blob(keys + 0x08, 0x20);
        if (kh) {
            var log2Index = kh[1], kind = kh[2], nentries = le64(kh, 0x10);
            out.kind = kind;
            out.nentries = nentries;
            if (log2Index <= 20 && nentries >= 0 && nentries <= 4096 && !(used > nentries) && !(used > 0 && nentries === 0)) {
                var entriesAddr = keys + 0x20 + Math.pow(2, log2Index);
                var split = !!values || kind === 2;
                var capacity = 0, valid = 0;
                if (split && isPtr(values)) {
                    var vh = blob(values, 4);
                    if (vh) { capacity = vh[0]; valid = vh[3]; }
                }
                var n = Math.min(nentries, 2048);
                if (!split) {
                    var stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0, valOff = kind === 0 ? 16 : 8;
                    var eb = blob(entriesAddr, n * stride);
                    if (eb) {
                        for (var i = 0; i < n; i++) {
                            var kp = le64(eb, i * stride + keyOff), vp = le64(eb, i * stride + valOff);
                            if (isPtr(vp)) out.entries.push({ key: kp, val: vp });
                        }
                    }
                } else if (valid && capacity) {
                    var eb2 = blob(entriesAddr, n * 16);
                    var m = Math.min(n, capacity);
                    var vb = isPtr(values) ? blob(values + 8, m * 8) : null;
                    if (eb2 && vb) {
                        for (var j = 0; j < m; j++) {
                            var kp2 = le64(eb2, j * 16), vp2 = le64(vb, j * 8);
                            if (isPtr(vp2)) out.entries.push({ key: kp2, val: vp2 });
                        }
                    }
                }
            } else {
                out.suspicious = true;
            }
        } else {
            out.suspicious = true;
        }
    }
    if (out.suspicious || (used > 0 && out.entries.length === 0)) {
        out.suspicious = true;
        out.ttl = DICT_CACHE_SUSPICIOUS_TTL_MS;
    }
    dictScanCache.set(dictPtr, out);
    if (dictScanCache.size > 256) { var oldestDict = dictScanCache.keys().next().value; if (oldestDict !== undefined) dictScanCache.delete(oldestDict); }
    return out;
}

// ---------------------------------------------------------------------------------------------------------
// Configuration (Tweaks prefs + runtime overrides through espSetConfig)
// ---------------------------------------------------------------------------------------------------------
var CONFIG_DEFAULTS = {
    demo: false, rotation: 'auto', boxStyle: 'corners',
    showBox: true, showBones: false, showHpBar: true, showSnapline: true,
    showNames: false, showDistance: false, labelBackdrop: true, hideBots: false, showTeam: true,
    showStats: true, showBreakdown: true, showProgress: true, useTeamPalette: false,
    enemyColor: '#FFFFFF', teammateColor: '#30D158', botColor: '#FF2D95',
    palette: '#FFFFFF,#FF453A,#FF9F0A,#FFD60A,#64D2FF,#BF5AF2,#5AC8FA',
    maxEntities: 24, maxDistance: 500, distanceTopN: 5, updateHz: 60, renderFps: '60',
    boneHz: 20, statsPosition: 'topLeft', lineWidth: 1.0, snaplineWidth: 1.0, showHeadMarker: true, predictionMs: 35,
    headFill: false, headColor: '#FF3B30', captureProtection: '通常（スクショ・録画に映る）', captureProtectionMethod: '自動',
    autoAim: false, autoAimRadius: 140, autoAimShowCircle: true, autoAimTargetPoint: 'head',
    autoAimIncludeBots: true, autoAimIncludeDowned: false, autoAimMaxStepPx: 8, autoAimDeadzonePt: 6,
    autoAimDragX: 0.50, autoAimDragY: 0.50, autoAimMaxDragPt: 120, autoAimNoTargetGraceMs: 500,
    autoAimStickyPx: 0, autoAimPauseOnUi: true, autoAimPauseOnAds: false,
    autoAimMaxAngularStepDeg: 1.5, autoAimUserOverrideMs: 0,
    autoAimLead: true, autoAimBulletSpeed: 800, autoAimLeadMaxMs: 1200, autoAimGravity: 0,
    autoAimColor: '#00E5FF', autoAimLockColor: '#FFD60A', visibleCheck: true, autoAimPreset: 'カスタム'
};
var cfg = {};
var overrides = {};
var palette = ['#FFFFFF'];
var legacyDragXMigrated = false, legacyDragYMigrated = false;

// AutoAim tuning presets (Tweaks: autoAimPreset). Selecting one applies the tuning keys below together; every
// preset keeps the human-priority safety limits (maxStepPx <= 8 pt, maxAngularStepDeg <= 1.5 deg per tick).
// カスタム (default) changes nothing, so the existing defaults and behaviour stay exactly the same.
var AUTO_AIM_PRESETS = {
    '控えめ': { autoAimRadius: 110, autoAimMaxStepPx: 5, autoAimMaxAngularStepDeg: 1.0, autoAimDeadzonePt: 8, autoAimStickyPx: 8, autoAimNoTargetGraceMs: 350, autoAimMaxDragPt: 100 },
    '標準': { autoAimRadius: 140, autoAimMaxStepPx: 8, autoAimMaxAngularStepDeg: 1.5, autoAimDeadzonePt: 6, autoAimStickyPx: 0, autoAimNoTargetGraceMs: 500, autoAimMaxDragPt: 120 },
    '強め': { autoAimRadius: 180, autoAimMaxStepPx: 8, autoAimMaxAngularStepDeg: 1.5, autoAimDeadzonePt: 4, autoAimStickyPx: 0, autoAimNoTargetGraceMs: 800, autoAimMaxDragPt: 150 }
};
var AUTO_AIM_PRESET_KEYS = ['autoAimRadius', 'autoAimMaxStepPx', 'autoAimMaxAngularStepDeg', 'autoAimDeadzonePt',
    'autoAimStickyPx', 'autoAimNoTargetGraceMs', 'autoAimMaxDragPt'];
var autoAimPresetSeen = null, autoAimPresetAppliedSig = '';

function pbool(k, d) {
    var v = pref(k);
    if (v === true) return true;
    if (v === false) return false;
    if (typeof v === 'number') return v !== 0;
    if (typeof v === 'string') {
        var s = v.toLowerCase();
        if (s === 'true' || s === '1' || s === 'yes' || s === 'on') return true;
        if (s === 'false' || s === '0' || s === 'no' || s === 'off') return false;
    }
    return d;
}
function pnum(k, d) {
    var v = pref(k);
    var n = typeof v === 'number' ? v : parseFloat(v);
    return isFinite(n) ? n : d;
}
function pstr(k, d) {
    var v = pref(k);
    return (typeof v === 'string' && v.length) ? v : d;
}
function validColor(s, def) {
    if (typeof s !== 'string') return def;
    s = s.replace(/\s+/g, '');
    if (/^#[0-9a-fA-F]{3}$/.test(s) || /^#[0-9a-fA-F]{6}$/.test(s) || /^#[0-9a-fA-F]{6}[0-9a-fA-F]{2}$/.test(s)) return s;
    return def;
}
function parsePalette(s, def) {
    var parts = String(s || '').split(','), out = [];
    for (var i = 0; i < parts.length; i++) {
        var c = validColor(parts[i], null);
        if (c) out.push(c);
    }
    if (!out.length) out = [validColor(def, '#FFFFFF') || '#FFFFFF'];
    return out;
}
// Choice prefs are shown with Japanese labels (the prefs UI stores the selected label), while older installs may
// still hold the previous English values and espSetConfig overrides / tests use the canonical English identifiers.
// Normalize both to the internal canonical values: rotation auto|0|90|180|270, boxStyle corners|box,
// statsPosition topLeft|topCenter|topRight.
function normRotation(v) {
    if (typeof v === 'number') v = String(v);
    if (v === 'auto' || v === '自動') return 'auto';
    return (v === '0' || v === '90' || v === '180' || v === '270') ? v : 'auto';
}
function normBoxStyle(v) {
    if (v === 'box' || v === '四角枠' || v === '四角') return 'box';
    if (v === 'corners' || v === 'コーナー枠' || v === 'コーナー') return 'corners';
    return 'corners';
}
function normStatsPosition(v) {
    if (v === 'topRight' || v === '右上') return 'topRight';
    if (v === 'topCenter' || v === '中央上' || v === '上中央' || v === '中央') return 'topCenter';
    if (v === 'topLeft' || v === '左上') return 'topLeft';
    return 'topLeft';
}
function normCaptureProtection(v) {
    if (v === '保護（実験的・要実機確認）' || v === '保護（未対応・通常描画）' || v === '保護（スクショ・画面録画に映らない）' ||
        v === '保護' || v === 'protect' || v === 'protected' || v === true) {
        return '保護（実験的・要実機確認）';
    }
    return '通常（スクショ・録画に映る）';
}
function normAutoAimTargetPoint(v) {
    if (v === 'body' || v === '胴体' || v === '体' || v === '胸' || v === 'center') return 'body';
    return 'head';
}
function normAutoAimPreset(v) {
    if (typeof v !== 'string') return 'カスタム';
    var s = v.replace(/\s+/g, '');
    if (s === '控えめ' || s === '弱め' || s === 'low' || s === 'soft') return '控えめ';
    if (s === '標準' || s === 'ふつう' || s === '普通' || s === 'standard' || s === 'normal') return '標準';
    if (s === '強め' || s === '強' || s === 'high' || s === 'strong') return '強め';
    return 'カスタム';
}
function autoAimPresetSig(p) {
    var out = [];
    for (var i = 0; i < AUTO_AIM_PRESET_KEYS.length; i++) {
        var k = AUTO_AIM_PRESET_KEYS[i];
        var v = (overrides && Object.prototype.hasOwnProperty.call(overrides, k)) ? overrides[k] : pref(k);
        if (v === undefined || v === null || v === '') v = CONFIG_DEFAULTS[k];
        out.push(String(v));
    }
    return out.join(',');
}
function autoAimPresetTargetSig(p) {
    var preset = AUTO_AIM_PRESETS[p];
    if (!preset) return '';
    var out = [];
    for (var i = 0; i < AUTO_AIM_PRESET_KEYS.length; i++) out.push(String(preset[AUTO_AIM_PRESET_KEYS[i]]));
    return out.join(',');
}
function applyAutoAimPresetToPrefs(p) {
    var preset = AUTO_AIM_PRESETS[p];
    if (!preset) return false;
    for (var k in preset) {
        if (Object.prototype.hasOwnProperty.call(preset, k)) {
            try { if (typeof setPref === 'function') setPref(k, preset[k]); } catch (e) {}
        }
    }
    return true;
}
function autoAimSyncPresetOnLoad() {
    var p = cfg.autoAimPreset || 'カスタム';
    autoAimPresetSeen = p;
    autoAimPresetAppliedSig = p === 'カスタム' ? '' : autoAimPresetSig(p);
    if (p !== 'カスタム' && AUTO_AIM_PRESETS[p] && autoAimPresetSig(p) !== autoAimPresetTargetSig(p)) {
        // Stored preset whose values were edited individually: treat it as custom without touching those values.
        cfg.autoAimPreset = 'カスタム'; autoAimPresetSeen = 'カスタム'; autoAimPresetAppliedSig = '';
        try { if (typeof setPref === 'function') setPref('autoAimPreset', 'カスタム'); } catch (eP) {}
    }
}
function autoAimHandlePresetOnPrefs() {
    var p = cfg.autoAimPreset || 'カスタム';
    if (p !== 'カスタム' && !AUTO_AIM_PRESETS[p]) p = 'カスタム';
    if (p !== autoAimPresetSeen) {
        autoAimPresetSeen = p;
        if (p === 'カスタム') { autoAimPresetAppliedSig = ''; return; }
        applyAutoAimPresetToPrefs(p);
        loadConfig();
        autoAimPresetAppliedSig = autoAimPresetTargetSig(p);
        return;
    }
    if (p !== 'カスタム' && autoAimPresetAppliedSig && autoAimPresetSig(p) !== autoAimPresetAppliedSig) {
        // A tuning slider/field was changed by hand after applying a preset: the selector returns to カスタム.
        autoAimPresetSeen = 'カスタム'; autoAimPresetAppliedSig = '';
        try { if (typeof setPref === 'function') setPref('autoAimPreset', 'カスタム'); } catch (eP2) {}
        loadConfig();
    }
}
// captureProtectionMethod: the prefs choice stores 自動 or the canonical English method token. Older/aliased values
// and espSetConfig overrides are normalized to the same canonical token; unknown values fall back to 自動 (auto =
// safe normal rendering, never an experimental overlay composition).
var CAPTURE_METHOD_OPTIONS = ['自動', 'textfield', 'textfield_fr', 'textfield_key', 'textfield_reparent',
    'textfield_root_reparent', 'textfield_sublayer', 'textfield_subview', 'textfield_pixel', 'textfield_behind',
    'textfield_multi', 'window_mask', 'filters', 'all', 'window', 'layersecure'];
function normCaptureProtectionMethod(v) {
    if (v === undefined || v === null) return '自動';
    if (typeof v !== 'string') {
        if (v === true) return '自動';
        v = String(v);
    }
    var s = v.trim();
    if (!s) return '自動';
    var l = s.toLowerCase();
    if (l === 'auto' || l === 'normal' || l === 'none' || s === '自動') return '自動';
    var aliases = {
        securetextfield: 'textfield', textfieldfr: 'textfield_fr', textfieldkey: 'textfield_key',
        textfieldreparent: 'textfield_reparent', root_reparent: 'textfield_root_reparent',
        textfieldrootreparent: 'textfield_root_reparent', sublayer: 'textfield_sublayer',
        textfieldsublayer: 'textfield_sublayer', subview: 'textfield_subview',
        textfieldsubview: 'textfield_subview', pixel: 'textfield_pixel', textfieldpixel: 'textfield_pixel',
        behind: 'textfield_behind', textfieldbehind: 'textfield_behind', multi: 'textfield_multi',
        textfieldmulti: 'textfield_multi', mask: 'window_mask', windowmask: 'window_mask',
        filter: 'filters', layer: 'layersecure', secure: 'window', '_setsecure:': 'window'
    };
    if (aliases.hasOwnProperty(l)) l = aliases[l];
    return CAPTURE_METHOD_OPTIONS.indexOf(l) >= 0 ? l : '自動';
}
// renderFps: 'auto' (device maximum refresh rate) or an explicit fps (15..240; capped to the display maximum
// when the scene is built). Japanese label 自動 and numeric overrides are accepted; old values stay valid.
function normRenderFps(v) {
    if (typeof v === 'number') v = String(v);
    if (v === undefined || v === null || v === '' || v === 'auto' || v === '自動') return 'auto';
    var n = parseFloat(v);
    if (!isFinite(n) || n <= 0) return 'auto';
    n = Math.round(n);
    if (n < 15) n = 15;
    if (n > 240) n = 240;
    return String(n);
}
function loadConfig() {
    var prevShowBones = cfg ? cfg.showBones : undefined;
    var prevShowHeadMarker = cfg ? cfg.showHeadMarker : undefined;
    var c = {};
    c.demo = pbool('demo', CONFIG_DEFAULTS.demo);
    c.rotation = normRotation(pstr('rotation', CONFIG_DEFAULTS.rotation));
    c.boxStyle = normBoxStyle(pstr('boxStyle', CONFIG_DEFAULTS.boxStyle));
    c.showBox = pbool('showBox', CONFIG_DEFAULTS.showBox);
    c.showBones = pbool('showBones', CONFIG_DEFAULTS.showBones);
    c.showHpBar = pbool('showHpBar', CONFIG_DEFAULTS.showHpBar);
    c.showSnapline = pbool('showSnapline', CONFIG_DEFAULTS.showSnapline);
    c.showNames = pbool('showNames', CONFIG_DEFAULTS.showNames);
    c.showDistance = pbool('showDistance', CONFIG_DEFAULTS.showDistance);
    c.labelBackdrop = pbool('labelBackdrop', CONFIG_DEFAULTS.labelBackdrop);
    c.hideBots = pbool('hideBots', CONFIG_DEFAULTS.hideBots);
    c.showTeam = pbool('showTeam', CONFIG_DEFAULTS.showTeam);
    c.showStats = pbool('showStats', CONFIG_DEFAULTS.showStats);
    c.showBreakdown = pbool('showBreakdown', CONFIG_DEFAULTS.showBreakdown);
    c.showProgress = pbool('showProgress', CONFIG_DEFAULTS.showProgress);
    c.useTeamPalette = pbool('useTeamPalette', CONFIG_DEFAULTS.useTeamPalette);
    c.enemyColor = validColor(pstr('enemyColor', CONFIG_DEFAULTS.enemyColor), '#FFFFFF');
    c.teammateColor = validColor(pstr('teammateColor', CONFIG_DEFAULTS.teammateColor), '#30D158');
    c.botColor = validColor(pstr('botColor', CONFIG_DEFAULTS.botColor), '#FF2D95');
    c.palette = pstr('palette', CONFIG_DEFAULTS.palette);
    c.maxEntities = clamp(Math.round(pnum('maxEntities', CONFIG_DEFAULTS.maxEntities)), 1, 64);
    c.maxDistance = clamp(Math.round(pnum('maxDistance', CONFIG_DEFAULTS.maxDistance)), 0, 5000);
    c.distanceTopN = clamp(Math.round(pnum('distanceTopN', CONFIG_DEFAULTS.distanceTopN)), 1, 32);
    c.updateHz = clamp(Math.round(pnum('updateHz', CONFIG_DEFAULTS.updateHz)), 5, 120);
    var rfPref = pref('renderFps');
    c.renderFps = normRenderFps((rfPref === undefined || rfPref === null || rfPref === '') ? CONFIG_DEFAULTS.renderFps : rfPref);
    c.boneHz = clamp(Math.round(pnum('boneHz', CONFIG_DEFAULTS.boneHz)), 1, 60);
    c.lineWidth = clamp(pnum('lineWidth', CONFIG_DEFAULTS.lineWidth), 0.25, 5);
    c.snaplineWidth = clamp(pnum('snaplineWidth', CONFIG_DEFAULTS.snaplineWidth), 0.25, 10);
    c.showHeadMarker = pbool('showHeadMarker', CONFIG_DEFAULTS.showHeadMarker);
    c.predictionMs = clamp(Math.round(pnum('predictionMs', CONFIG_DEFAULTS.predictionMs)), 0, 80);
    c.headFill = pbool('headFill', CONFIG_DEFAULTS.headFill);
    c.headColor = validColor(pstr('headColor', CONFIG_DEFAULTS.headColor), '#FF3B30');
    c.statsPosition = normStatsPosition(pstr('statsPosition', CONFIG_DEFAULTS.statsPosition));
    c.captureProtection = normCaptureProtection(pstr('captureProtection', CONFIG_DEFAULTS.captureProtection));
    c.captureProtectionMethod = normCaptureProtectionMethod(pstr('captureProtectionMethod', CONFIG_DEFAULTS.captureProtectionMethod));
    c.autoAim = pbool('autoAim', CONFIG_DEFAULTS.autoAim);
    c.autoAimPreset = normAutoAimPreset(pstr('autoAimPreset', CONFIG_DEFAULTS.autoAimPreset));
    c.autoAimRadius = clamp(Math.round(pnum('autoAimRadius', CONFIG_DEFAULTS.autoAimRadius)), 30, 400);
    c.autoAimShowCircle = pbool('autoAimShowCircle', CONFIG_DEFAULTS.autoAimShowCircle);
    c.autoAimTargetPoint = normAutoAimTargetPoint(pstr('autoAimTargetPoint', CONFIG_DEFAULTS.autoAimTargetPoint));
    c.autoAimIncludeBots = pbool('autoAimIncludeBots', CONFIG_DEFAULTS.autoAimIncludeBots);
    c.autoAimIncludeDowned = pbool('autoAimIncludeDowned', CONFIG_DEFAULTS.autoAimIncludeDowned);
    c.autoAimMaxStepPx = clamp(Math.round(pnum('autoAimMaxStepPx', CONFIG_DEFAULTS.autoAimMaxStepPx)), 4, 80);
    c.autoAimDeadzonePt = clamp(Math.round(pnum('autoAimDeadzonePt', CONFIG_DEFAULTS.autoAimDeadzonePt)), 1, 30);
    // Drag start defaults to the screen centre (away from the movement pad / exit / edges). Stored old defaults
    // (0.62/0.42) and any out-of-safe-rect values are migrated/clamped into AUTO_AIM_SAFE_RECT on load.
    var dragXP = pnum('autoAimDragX', CONFIG_DEFAULTS.autoAimDragX);
    var dragYP = pnum('autoAimDragY', CONFIG_DEFAULTS.autoAimDragY);
    // Migrate X and Y independently: an owner environment can hold X=0.50 (already new default) with Y=0.42
    // (old default), or the reverse. Each old default maps to 0.50 individually.
    if (Math.abs(dragXP - 0.62) < 0.005) { dragXP = 0.50; legacyDragXMigrated = true; }
    if (Math.abs(dragYP - 0.42) < 0.005) { dragYP = 0.50; legacyDragYMigrated = true; }
    c.autoAimDragX = clamp(dragXP, AUTO_AIM_SAFE_RECT.xMin, AUTO_AIM_SAFE_RECT.xMax);
    c.autoAimDragY = clamp(dragYP, AUTO_AIM_SAFE_RECT.yMin, AUTO_AIM_SAFE_RECT.yMax);
    c.autoAimMaxDragPt = clamp(Math.round(pnum('autoAimMaxDragPt', CONFIG_DEFAULTS.autoAimMaxDragPt)), 20, 160);
    c.autoAimNoTargetGraceMs = clamp(Math.round(pnum('autoAimNoTargetGraceMs', CONFIG_DEFAULTS.autoAimNoTargetGraceMs)), 0, 2000);
    c.autoAimStickyPx = clamp(Math.round(pnum('autoAimStickyPx', CONFIG_DEFAULTS.autoAimStickyPx)), 0, 60);
    c.autoAimPauseOnUi = pbool('autoAimPauseOnUi', CONFIG_DEFAULTS.autoAimPauseOnUi);
    c.autoAimPauseOnAds = pbool('autoAimPauseOnAds', CONFIG_DEFAULTS.autoAimPauseOnAds);
    c.autoAimMaxAngularStepDeg = clamp(pnum('autoAimMaxAngularStepDeg', CONFIG_DEFAULTS.autoAimMaxAngularStepDeg), 0.2, 5);
    c.autoAimUserOverrideMs = clamp(Math.round(pnum('autoAimUserOverrideMs', CONFIG_DEFAULTS.autoAimUserOverrideMs)), 0, 2000);
    c.autoAimLead = pbool('autoAimLead', CONFIG_DEFAULTS.autoAimLead);
    c.autoAimBulletSpeed = clamp(Math.round(pnum('autoAimBulletSpeed', CONFIG_DEFAULTS.autoAimBulletSpeed)), 100, 2000);
    c.autoAimLeadMaxMs = clamp(Math.round(pnum('autoAimLeadMaxMs', CONFIG_DEFAULTS.autoAimLeadMaxMs)), 100, 3000);
    c.autoAimGravity = clamp(pnum('autoAimGravity', CONFIG_DEFAULTS.autoAimGravity), 0, 20);
    c.autoAimColor = validColor(pstr('autoAimColor', CONFIG_DEFAULTS.autoAimColor), '#00E5FF');
    c.autoAimLockColor = validColor(pstr('autoAimLockColor', CONFIG_DEFAULTS.autoAimLockColor), '#FFD60A');
    c.visibleCheck = pbool('visibleCheck', CONFIG_DEFAULTS.visibleCheck);
    c.autoAimPreset = normAutoAimPreset(c.autoAimPreset);
    for (var k in overrides) {
        if (overrides.hasOwnProperty(k)) c[k] = overrides[k];
    }
    c.autoAimPreset = normAutoAimPreset(c.autoAimPreset);
    c.rotation = normRotation(c.rotation);
    c.boxStyle = normBoxStyle(c.boxStyle);
    c.enemyColor = validColor(c.enemyColor, '#FFFFFF');
    c.teammateColor = validColor(c.teammateColor, '#30D158');
    c.botColor = validColor(c.botColor, '#FF2D95');
    c.maxEntities = clamp(Math.round(c.maxEntities || 24), 1, 64);
    c.maxDistance = clamp(Math.round(c.maxDistance || 0), 0, 5000);
    c.distanceTopN = clamp(Math.round(c.distanceTopN || 5), 1, 32);
    c.updateHz = clamp(Math.round(c.updateHz || 60), 5, 120);
    c.renderFps = normRenderFps(c.renderFps);
    c.boneHz = clamp(Math.round(c.boneHz || 20), 1, 60);
    c.lineWidth = clamp(Number(c.lineWidth) || 1, 0.25, 5);
    c.snaplineWidth = clamp(fin(Number(c.snaplineWidth)) ? Number(c.snaplineWidth) : 1, 0.25, 10);
    c.predictionMs = clamp(Math.round(Number(c.predictionMs) || 0), 0, 80);
    c.showHeadMarker = !!c.showHeadMarker;
    c.headFill = !!c.headFill;
    c.headColor = validColor(c.headColor, '#FF3B30');
    c.statsPosition = normStatsPosition(c.statsPosition);
    c.captureProtection = normCaptureProtection(c.captureProtection);
    c.captureProtectionMethod = normCaptureProtectionMethod(c.captureProtectionMethod);
    c.autoAim = !!c.autoAim;
    c.autoAimRadius = clamp(Math.round(Number(c.autoAimRadius) || 140), 30, 400);
    c.autoAimShowCircle = !!c.autoAimShowCircle;
    c.autoAimTargetPoint = normAutoAimTargetPoint(c.autoAimTargetPoint);
    c.autoAimIncludeBots = !!c.autoAimIncludeBots;
    c.autoAimIncludeDowned = !!c.autoAimIncludeDowned;
    c.autoAimMaxStepPx = clamp(Math.round(Number(c.autoAimMaxStepPx) || 8), 4, 80);
    c.autoAimDeadzonePt = clamp(Math.round(Number(c.autoAimDeadzonePt) || 6), 1, 30);
    c.autoAimDragX = clamp(fin(Number(c.autoAimDragX)) ? Number(c.autoAimDragX) : 0.50, AUTO_AIM_SAFE_RECT.xMin, AUTO_AIM_SAFE_RECT.xMax);
    c.autoAimDragY = clamp(fin(Number(c.autoAimDragY)) ? Number(c.autoAimDragY) : 0.50, AUTO_AIM_SAFE_RECT.yMin, AUTO_AIM_SAFE_RECT.yMax);
    c.autoAimMaxDragPt = clamp(Math.round(fin(Number(c.autoAimMaxDragPt)) ? Number(c.autoAimMaxDragPt) : 120), 20, 160);
    c.autoAimNoTargetGraceMs = clamp(Math.round(fin(Number(c.autoAimNoTargetGraceMs)) ? Number(c.autoAimNoTargetGraceMs) : 500), 0, 2000);
    c.autoAimStickyPx = clamp(Math.round(fin(Number(c.autoAimStickyPx)) ? Number(c.autoAimStickyPx) : 0), 0, 60);
    c.autoAimPauseOnUi = !!c.autoAimPauseOnUi;
    c.autoAimPauseOnAds = !!c.autoAimPauseOnAds;
    c.autoAimMaxAngularStepDeg = clamp(fin(Number(c.autoAimMaxAngularStepDeg)) ? Number(c.autoAimMaxAngularStepDeg) : 1.5, 0.2, 5);
    c.autoAimUserOverrideMs = clamp(Math.round(fin(Number(c.autoAimUserOverrideMs)) ? Number(c.autoAimUserOverrideMs) : 0), 0, 2000);
    c.autoAimLead = !!c.autoAimLead;
    c.autoAimBulletSpeed = clamp(Math.round(fin(Number(c.autoAimBulletSpeed)) ? Number(c.autoAimBulletSpeed) : 800), 100, 2000);
    c.autoAimLeadMaxMs = clamp(Math.round(fin(Number(c.autoAimLeadMaxMs)) ? Number(c.autoAimLeadMaxMs) : 1200), 100, 3000);
    c.autoAimGravity = clamp(fin(Number(c.autoAimGravity)) ? Number(c.autoAimGravity) : 0, 0, 20);
    c.autoAimColor = validColor(c.autoAimColor, '#00E5FF');
    c.autoAimLockColor = validColor(c.autoAimLockColor, '#FFD60A');
    c.visibleCheck = !!c.visibleCheck;
    c.labelBackdrop = !!c.labelBackdrop;
    palette = parsePalette(c.palette, CONFIG_DEFAULTS.palette);
    cfg = c;
    cfgVer++;
    if (typeof SCHED !== 'undefined' && SCHED && SCHED.byName) {
        var __sn = ['p2.props', 'p2.visuals', 'p1.aim_refresh'];
        for (var __si = 0; __si < __sn.length; __si++) {
            var __st = SCHED.byName[__sn[__si]];
            if (__st && __st.state) { __st.state.list = null; __st.state.i = 0; }
        }
        if (prevShowBones !== c.showBones || (!c.showBones && prevShowHeadMarker !== c.showHeadMarker)) {
            BONEMAP_SCAN = null; HEAD_RIG_SCAN = null;
        }
    }
    if (c.predictionMs <= 0) { try { resetCameraPrediction('prediction off', Date.now()); } catch (eP) {} }
    renderInfo.lastTitleAt = 0;
    updatePropNeeds();
    updateAttrNeeds();
    // Config changes take effect on the next tick: reset static/property throttles and (when showBones toggled)
    // the model/skeleton resolution, so gated reads start or stop immediately.
    if (typeof entityCache !== 'undefined' && entityCache) {
        entityCache.forEach(function (r) {
            r.lastStatic = 0; r.lastPropsRead = 0; r.lastHealthRead = 0; r.propWantKey = '';
            // Drop cached prop/display state so newly enabled props are read and disabled props disappear.
            r.propChain = null; r.propMapOk = false; r.propMapNames = null;
            r.hasHp = false; r.propHealth = null; r.propMaxHealth = null;
            r.propName = ''; r.name = ''; r.roleId = ''; r.headUrl = ''; r.isDying = false; r.downed = false; r.downedKnown = false;
            r.faction = null; r.hasTeam = false; r.team = 0; r.teamFromFaction = false;
            if (!c.showBones) {
                r.headPoint = null; r.headLocal = null; r.neckLocal = null; r.headLocalReady = false; r.headLocalAt = 0;
                r.headOnlyBegin = 0; r.headOnlyCount = 0; r.lastHeadChainCheck = 0; r.lastHeadSkelTry = 0;
                r.skeletonNative = 0; r.boneBegin = 0; r.boneCount = 0; r.headApprox = false;
            }
            if (prevShowBones !== c.showBones || (!c.showBones && prevShowHeadMarker !== c.showHeadMarker)) {
                resetModelResolution(r);
                r.headPoint = null; r.headLocal = null; r.neckLocal = null; r.headLocalReady = false; r.headLocalAt = 0;
                r.boneRefresh = null;
            }
        });
    }
    return c;
}

// ---------------------------------------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------------------------------------
var cam = { valid: false, w: 0, h: 0, fov: 0, ox: 0, oy: 0, oz: 0, m: [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0], flag430: 0 };
// fixes19 prediction state. Raw cam/world stay untouched (distance/filtering/verification); camPred is used only
// by w2s()/buildEntityVisual() projection. camPredState holds EMA origin velocity (m/s) and world-space angular
// velocity (axis-angle vector, rad/s) derived from consecutive raw camera samples.
var PRED_MAX_MS = 80;
var PRED_MAX_ORIGIN_SPEED = 40.0;   // m/s clamp for predicted camera origin velocity
var PRED_MAX_ANG_SPEED = 12.0;      // rad/s clamp for angular velocity (~688 deg/s)
var PRED_MAX_LEAD_ANGLE = 0.45;     // rad (~26 deg) max extrapolation at the configured lead
var PRED_MAX_ENTITY_SPEED = 30.0;   // m/s clamp for entity velocity
var PRED_MAX_ENTITY_MOVE = 3.0;     // m clamp for entity lead displacement
var PRED_ORIGIN_TAU = 0.035, PRED_ANGLE_TAU = 0.030; // EMA time constants (s)
var PRED_ORIGIN_JUMP_M = 12.0;      // reset origin velocity on jumps > 12 m
var PRED_ORIGIN_JUMP_SPEED = 50.0;  // reset on instantaneous speed > 50 m/s
var PRED_ANGLE_JUMP_RAD = 1.2;      // reset angular velocity on > ~69 deg per sample
var PRED_ANGLE_JUMP_SPEED = 25.0;   // reset on > 25 rad/s
var PRED_WORLD_STALE_MS = 250.0;    // no entity prediction when the raw world read is older than this
var camPred = {
    active: false, valid: false, ox: 0, oy: 0, oz: 0,
    m: [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0], w: 0, h: 0, fov: 0,
    originSpeed: 0, angularSpeed: 0
};
var camPredState = {
    ready: false, hasOrigin: false, hasAng: false, lastAt: 0,
    lastO: [0, 0, 0], lastR: [1, 0, 0, 0, 1, 0, 0, 0, 1],
    velO: [0, 0, 0], angVel: [0, 0, 0],
    resetCount: 0, originResets: 0, angleResets: 0,
    lastResetReason: '', lastResetAt: 0, predictedTicks: 0
};
var predictionStats = { entityPredicted: 0, entityResetCount: 0, entityVelValid: 0, lastLeadMs: 0 };
var camPtr = 0, camChainAt = 0;
var py = { ok: false, runtime: 0, interp: 0, builtins: 0, genv: 0, slots: null, lastTry: 0, lastCollect: 0, lastError: '', resolveState: null, resolvePending: false };
// AutoAim (v1.1.18): circle/candidate diagnostics + closed-loop synthetic drag through the persistent-script
// `touch` bridge. Settings come from gclient.config.LocalConfig via sys.modules.
// Device measurements 2027-01-02 (sight_sensitivity=85, 240pt horizontal):
//   forward dYaw=-72.153deg -> 0.3006 deg/pt = 5.247e-3 rad/pt -> k100=6.173e-3 rad/pt (0.3536 deg/pt)
//   reverse dYaw=+67.996deg -> 0.2833 deg/pt = 4.945e-3 rad/pt -> k100=5.817e-3 rad/pt (0.3333 deg/pt)
// kPitch100 is tentative (80pt vertical @ sens85 -> 8.756deg, one sample).
var AUTO_AIM_KEYS = [
    'sight_sensitivity', 'new_lookaround_sensitivity',
    'sight_sensitivity_reddot', 'sight_sensitivity_2x', 'sight_sensitivity_4x', 'sight_sensitivity_8x', 'sight_sensitivity_12x',
    'fire_sensitivity', 'fire_sensitivity_reddot', 'fire_sensitivity_2x', 'fire_sensitivity_4x', 'fire_sensitivity_8x', 'fire_sensitivity_12x',
    'left_fire_sensitivity', 'left_fire_sensitivity_reddot', 'left_fire_sensitivity_2x', 'left_fire_sensitivity_4x', 'left_fire_sensitivity_8x', 'left_fire_sensitivity_12x',
    'gyroscope_sensitivity', 'gyroscope_shoot_sensitivity', 'gyroscope_ob_sensitivity',
    'sight_sensitivity_mode', 'sight_sensitivity_house_mode', 'player_sensitivity_option', 'sensitivity_config_info'
];
var AUTO_AIM_K_YAW100 = 6.173e-3;        // rad/pt at sight_sensitivity=100 (device forward 240pt trial at 85%)
var AUTO_AIM_K_PITCH100 = 2.25e-3;       // rad/pt at 100% (tentative vertical sample)
var AUTO_AIM_SIGN_X = -1, AUTO_AIM_SIGN_Y = -1;
var AUTO_AIM_FINGER_ID = 6;              // reserved high id (TapSpam/simple taps use 0; native touch coexistence work reserves 6)
var AUTO_AIM_MAX_DRAG_PX = 120;
// Central safe rectangle (fractions of upright logical screen): the drag base and every finger position are kept
// inside it. It avoids the movement pad / exit / fire / chat buttons, overlay blockers and edge/home gestures.
var AUTO_AIM_SAFE_RECT = { xMin: 0.35, xMax: 0.65, yMin: 0.30, yMax: 0.70 };
var AUTO_AIM_IDLE_RELEASE_MS = 0;        // v1.1.22: deadzone/idle release disabled; one touch stays down while target is valid
var AUTO_AIM_MAX_HOLD_MS = 0;            // v1.1.22: periodic max-hold release disabled (0 = unlimited continuous drag)
var AUTO_AIM_ANGLE_DEADZONE_DEG = 0.5;   // angular deadzone (in addition to autoAimDeadzonePt)
var AUTO_AIM_CTRL_KP = 0.42, AUTO_AIM_CTRL_KD = 0.60, AUTO_AIM_CTRL_KI = 0.02;
var AUTO_AIM_CTRL_INT_CLAMP_DEG = 0.5;
var AUTO_AIM_ADS_SETTLE_MS = 150;        // wait after FOV/ADS change before resuming moves (touch stays held)
var AUTO_AIM_OVERRIDE_OVERSHOOT_FACTOR = 1.25, AUTO_AIM_OVERRIDE_OVERSHOOT_ADD_DEG = 0.15;
var AUTO_AIM_OVERRIDE_WRONG_DIR_DEG = 0.10, AUTO_AIM_OVERRIDE_NON_CMD_DEG = 0.10, AUTO_AIM_OVERRIDE_IDLE_DEG = 0.20;
var AUTO_AIM_LEAD_MAX_FLIGHT_MS = 1500, AUTO_AIM_LEAD_MAX_SPEED = 30, AUTO_AIM_LEAD_TELEPORT_SPEED = 45, AUTO_AIM_MAX_LEAD_M = 50;
var AUTO_AIM_UI_PROBE_TTL_MS = 300;
var AUTO_AIM_NO_PROGRESS_MS = 160;       // move sent but camera/error does not respond this long -> release/backoff
var AUTO_AIM_NO_PROGRESS_BACKOFF_MS = 500;
var AUTO_AIM_CAL_MIN_ACC_PX = 4;
var AUTO_AIM_CAL_WINDOW_MS = 140;
var AUTO_AIM_CAL_MIN_ANGLE_DEG = 0.08;
var AUTO_AIM_ADS_FOV_DROP_DEG = 2.0;
var AUTO_AIM_READ_TTL_MS = 2000, AUTO_AIM_SCHEME_TTL_MS = 10000, AUTO_AIM_RESOLVE_RETRY_MS = 5000;
var AUTO_AIM_CAL_ALPHA = 0.35, AUTO_AIM_CAL_STALE_MS = 300000;
var autoAim = {
    ok: false, lastTryAt: 0, lastReadAt: 0, lastResolveAt: 0, readCount: 0, lastError: '', resolveError: '',
    modules: 0, configModule: 0, localConfig: 0,
    settings: {}, settingTypes: {}, schemeInfo: 0, schemes: null, schemesAt: 0, schemesError: '',
    fov: 0, hipFov: 0, ads: false, sight: 'hip', sightSource: 'hip', activeKey: 'sight_sensitivity', sensPct: 100, sensSource: 'default',
    input: { firing: false, leftFire: false },
    kYaw100: AUTO_AIM_K_YAW100, kPitch100: AUTO_AIM_K_PITCH100, signX: AUTO_AIM_SIGN_X, signY: AUTO_AIM_SIGN_Y,
    gYaw: 0, gPitch: 0, gYawDeg: 0, gPitchDeg: 0, gYawEff: 0, gPitchEff: 0, gYawEffDeg: 0, gPitchEffDeg: 0,
    bucket: '', buckets: {},
    cal: { samples: 0, rejects: 0, zeros: 0, lastAcceptedAt: 0, lastRejectAt: 0, lastRejectReason: '', lastResidualDeg: 0, lastMeasuredYawDegPerPt: 0, lastMeasuredPitchDegPerPt: 0 },
    ctl: { intYawDeg: 0, intPitchDeg: 0, intYawPx: 0, intPitchPx: 0, lastAt: 0, lastErrYawPx: 0, lastErrPitchPx: 0, steps: 0, lastCmdPx: [0, 0], lastErrYawDeg: 0, lastErrPitchDeg: 0 },
    target: null, targetId: '', lastTargetId: '', targetVisible: null, locked: false, lockedAt: 0,
    errorYawDeg: 0, errorPitchDeg: 0, errPxYaw: 0, errPxPitch: 0, inDeadzone: false,
    counts: { valid: 0, visible: 0, hidden: 0, unknown: 0, excludedDead: 0, excludedDowned: 0, excludedTeam: 0, excludedBot: 0, outside: 0, entities: 0 },
    visibleCheckEnabled: false, visibleCheckActive: false, visibleSystemAvailable: false,
    touchDown: false, touchApi: '', fingerId: AUTO_AIM_FINGER_ID, baseX: 0, baseY: 0, curX: 0, curY: 0, offX: 0, offY: 0,
    baseCfg: '', recenters: 0, lastRecenterAt: 0, noTargetSince: 0, lastContinuousMs: 0,
    moves: 0, downs: 0, ups: 0, failures: 0, touchDownAt: 0, lastMoveAt: 0, lastMovePx: [0, 0],
    lastReleaseReason: '', releaseCount: 0, touchBridgeAvailable: false,
    lastUpAt: 0, lastCancelAt: 0, lastUpOk: null, lastCancelOk: null, cancelAllCount: 0,
    calAcc: null, lastGainUpdateAt: 0, gainUpdateCount: 0,
    adsState: 'hip', lastFov: 0, lastSensKey: '', lastSensPct: 0, adsChangeCount: 0,
    fovSettleUntil: 0, fovChangeCount: 0, adsSettling: false, adsSince: 0,
    paused: false, pauseReason: '', uiOpen: false, uiKnown: false, uiSource: '', uiFields: {}, uiCheckedAt: 0, uiProbedAt: 0,
    userOverrideActive: false, userOverrideUntil: 0, userOverrideCount: 0, lastOverrideAt: 0, overrideReacquire: false,
    lastSwitchReason: '', targetSwitchCount: 0, stickyHeld: false, stickyPx: 0,
    manualExcludeId: '', manualExcludeUntil: 0, manualClearUntil: 0, manualCycleCount: 0, manualClearCount: 0,
    ctrlScale: 1, prevErrYawDeg: 0, prevErrPitchDeg: 0, overshootCount: 0, signFlips: 0,
    settleStartAt: 0, settleMs: 0, errEmaYawDeg: 0, errEmaPitchDeg: 0, lastAngularCmdDeg: [0, 0],
    zeroResponseTicks: 0, camStep: null, lastCamM: null, lastCamAt: 0, lead: null,
    physicalActive: false, physStatusAt: 0, physStatusActive: false, physStatusValueAt: 0,
    physicalTouchCount: 0, physicalFingerIds: [], physicalDetect: null, physicalSource: 'none', physicalLastActiveAt: 0,
    physDetailAt: 0, lastDown: null,
    physicalReleaseAt: 0, noProgressSince: 0, noProgressCount: 0, noProgressBackoffUntil: 0, lastNoProgressAt: 0,
    overrideReason: '', overrideCheck: null, overrideExpected: null, overrideMeasured: null,
    manualSwitchPending: false, usesPredictedWorld: false, baseWorldSource: 'world', switchReason: '', touchFingerId: AUTO_AIM_FINGER_ID,
    circle: { x: 0, y: 0, r: 140, show: false, color: '#00E5FF', lockedColor: '#FFD60A' },
    weaponSpeed: null
};
var autoAimFovMap = [];
var spaceState = { obj: 0, slots: null, avatarsDict: 0, entitiesDict: 0, lookupDict: 0, robotsDict: 0, lastCollectAt: 0 };
var selfState = { obj: 0, slots: null, modelObj: 0, native: 0, world: null, ok: false, lastScan: 0, lastResolve: 0 };
var entityCache = new Map();
var candidateCache = new Map();
var typeMetaCache = new Map();
var boneMapCache = new Map(); boneNameByBp = new Map();
var boneNameByBp = new Map();
var lastNewBoneMapAt = 0, candidateGatherAt = 0, candidateGatherList = [];
var lastBoneLogAt = 0;
var skeletonLogged = false;
var lastPidCheck = 0, lastBaseCheck = 0, lastPid = 0;
var lastErrors = { engine: '', cam: '', py: '', entity: '' };
var engineInfo = { carrier: '', socket: false, bulk: false, lastPollAt: 0 };
var rotationState = { rot: 90, lastLandscape: 90, logicalW: 874, logicalH: 402, windowW: 402, windowH: 874, source: 'none', device: 0, statusBar: 0, deviceMaxFps: 60 };
var lastOri = null;
var entityStats = { avatars: 0, team: 0, enemy: 0, bot: 0, detected: 0, drawn: 0, inFront: 0, onScreen: 0, self: 0, pending: 0, unresolved: 0 };
var detectStats = { resolvedCount: 0, delaySum: 0, delayMaxMs: 0, lastDelayMs: -1,
    recoveryCount: 0, recoveryAttempts: 0, recoveryFailedAttempts: 0, recoveryPending: false,
    lastRecoveryReason: '', lastRecoveryAt: 0, lastCollapseAt: 0, nextRecoveryAt: 0, lastRecoveryResult: '',
    prevAvatars: 0, lastAvatars: 0, lastHealthyAvatars: 0, lastHealthyAt: 0 };
var renderInfo = { fps: 0, draw: 0, ops: 0, title: '', lastTitleAt: 0, drawFps: 0, targetFps: 0,
    native: null, renderScale: 0, jsBuildMs: 0, jsDrawMs: 0, jsStringifyMs: 0, sceneBytes: 0 };
var recordInfo = { recording: false, captureProtection: '通常（スクショ・録画に映る）', captureProtected: false, captureConfigured: false, captureVerified: false, captureSupported: false, captureDisabled: true, visible: true, renderer: '', driver: '', driverReason: '', displayLinkValid: false, lastTickAgeMs: -1, displayLinkTicks: 0, displayLinkProbe: false, displayLinkSilentRecreates: 0, driverFallbackCount: 0, driverRunloop: '', lastLinkTickAgeMs: -1, nativeStarted: false, mode: '', engine: '', sendEngine: '', htmlMode: '', pushes: 0, sends: 0, evalSceneSends: 0, coalesced: 0, sceneSeq: 0, sentSeq: 0, pending: false, inFlight: false, scheduled: false, delayedSends: 0, sendTimeouts: 0, lastSceneAgeMs: -1, loopHz: 0, sendRttMs: 0, sendEwmaMs: 0, lastSendMs: 0, lastSendAgeMs: -1, method: '', methodHint: '', firstResponder: false, windowKey: false, fieldAlpha: 0, fieldHidden: true, fieldFrame: '', fieldCount: 0, fieldTextLen: 0, inputViewEmpty: false, hierarchy: '', fieldInfo: '', fieldMode: '', windowLayerReparented: false, canvasReparented: false, layerReparentKind: '', mask: '', maskApplied: false, windowSetter: '', layerSetter: '', filters: '', restore: '', note: '', candidates: '' };
var lastLogAt = 0, tickCount = 0, loopMsAvg = 0, loopFps = 0, progressText = '';
var lastTickTime = 0, timerStop = null, started = false, lastTickError = '';
var krwWaiting = false, krwWaitLogged = false;
function krwIsReady() { try { return typeof mem !== 'undefined' && mem && typeof mem.engineReady === 'function' && !!mem.engineReady(); } catch (e) { return false; } }
var readStats = { lastReads: 0, lastSkelReads: 0, readsAvg: 0, readsMax: 0, skelReadsAvg: 0, skelReadsMax: 0,
    lastSkelRefresh: 0, lastSkelCached: 0, lastHeadRefresh: 0, lastHeadOnlyReads: 0, headOnlyReads: 0,
    headOnlyReadsAvg: 0, headOnlyRefreshes: 0, refreshes: 0, headRefreshes: 0, cacheHits: 0 };
var drawCount = 0, drawSkipped = 0, lastSceneKey = '', lastSceneDrawnOk = false, lastDrawSkippedAt = 0;
// Scheduler slice states (orchestrator): candidate gather cursor, prop class-map build cursor, skeleton scans.
var cfgVer = 0;
var candidateGatherState = null, PROP_MAP_STATE = null, BONEMAP_SCAN = null, HEAD_RIG_SCAN = null;
var activeCandidatePtrs = new Set();

function resetAllCaches() {
    typeCache = {};
    keyNameCache = new Map();
    dictScanCache = new Map();
    typeMetaCache = new Map();
    candidateCache = new Map();
    boneMapCache = new Map();
    entityCache = new Map();
    PROP_CLASS_MAPS = new Map();
    py = { ok: false, runtime: 0, interp: 0, builtins: 0, genv: 0, slots: null, lastTry: 0, lastCollect: 0, lastError: '', resolveState: null, resolvePending: false };
    spaceState = { obj: 0, slots: null, avatarsDict: 0, entitiesDict: 0, lookupDict: 0, robotsDict: 0, lastCollectAt: 0 };
    selfState = { obj: 0, slots: null, modelObj: 0, native: 0, world: null, ok: false, lastScan: 0, lastResolve: 0 };
    camPtr = 0;
    camChainAt = 0;
    cam.valid = false;
    candidateGatherState = null; candidateGatherAt = 0; candidateGatherList = [];
    activeCandidatePtrs = new Set();
    PROP_MAP_STATE = null; BONEMAP_SCAN = null; HEAD_RIG_SCAN = null;
    if (typeof SCHED !== 'undefined' && SCHED && SCHED.byName) {
        var __names = ['p2.props', 'p2.visuals', 'p1.aim_refresh', 'p3.candidates', 'p3.recovery'];
        for (var __i = 0; __i < __names.length; __i++) {
            var __t = SCHED.byName[__names[__i]];
            if (__t && __t.state) {
                __t.state.list = null; __t.state.i = 0; __t.state.scan = null; __t.state.recover = null;
                if (__names[__i] === 'p3.candidates') __t.state.gather = null;
            }
        }
    }
    resetCameraPrediction('resetAllCaches', Date.now());
    predictionStats.entityPredicted = 0; predictionStats.entityVelValid = 0;
    skeletonLogged = false;
    lastSceneKey = ''; lastSceneDrawnOk = false;
}

function toHex(n) { return '0x' + Math.floor(n).toString(16); }

// ---------------------------------------------------------------------------------------------------------
// Target, camera, Python root / space, self
// ---------------------------------------------------------------------------------------------------------
function ensureTarget(now) {
    lastErrors.engine = '';
    if (!mem.engineReady()) { PID = 0; BASE = 0; lastErrors.engine = 'KRW session not running (MCP run_exploit)'; return false; }
    if (!PID || now - lastPidCheck > (PID ? 2000 : 500)) {
        lastPidCheck = now;
        // attachedName() triggers the native allproc liveness check (stale attached pids are cleared and Game is
        // auto-reattached by the engine); read it BEFORE attachedPid() so a stale pid cannot be reused.
        var name = mem.attachedName();
        var att = mem.attachedPid();
        var p = 0;
        if (att > 0 && name === 'Game') p = att;
        else if (att > 0) lastErrors.engine = 'attached target is ' + (name || '?') + ', not Game';
        else lastErrors.engine = 'Game process not running or no attached target (stale attach cleared; auto re-attaching Game)';
        if (p !== PID) { PID = p; BASE = 0; resetAllCaches(); }
    }
    if (!PID) { if (!lastErrors.engine) lastErrors.engine = 'Game process not running or no attached target'; return false; }
    if (!BASE || now - lastBaseCheck > 2000) {
        lastBaseCheck = now;
        if (BASE) {
            var cookie = cstr(BASE + RVA_PY_RUNTIME, 8);
            if (cookie !== 'xdebugpy') { BASE = 0; resetAllCaches(); }
        }
        if (!BASE) {
            var m = mem.module(PID, '/Game');
            if (m && m.start) { BASE = m.start; resetAllCaches(); }
            else {
                // Distinguish a dead/stale Game target from a live Game whose /Game module is missing.
                var nNow = mem.attachedName();
                var pNow = mem.attachedPid();
                if (nNow !== 'Game' || pNow !== PID) {
                    PID = 0; BASE = 0; resetAllCaches();
                    lastErrors.engine = 'Game process not running (stale attach cleared; auto re-attaching Game)';
                } else {
                    lastErrors.engine = '/Game module not found (pid ' + PID + ', Game is running)';
                }
                return false;
            }
        }
    }
    return BASE > 0;
}

function updateCamera(now) {
    lastErrors.cam = '';
    cam.valid = false;
    if (!BASE) { lastErrors.cam = 'no base'; resetCameraPrediction('no base', now); return; }
    if (!camPtr || now - camChainAt > 3000) {
        camChainAt = now;
        var prevCamPtr = camPtr;
        var eng = u64(BASE + RVA_ENGINE);
        var gp = isPtr(eng) ? u64(eng + 0x40) : null;
        var cp = isPtr(gp) ? u64(gp + 0x58) : null;
        var cptr = isPtr(cp) ? u64(cp + 0x248) : null;
        camPtr = isPtr(cptr) ? cptr : 0;
        if (camPtr !== prevCamPtr) resetCameraPrediction('camera pointer changed', now);
        if (!camPtr) { lastErrors.cam = 'camera chain NULL'; resetCameraPrediction('camera chain NULL', now); return; }
    }
    // Small field reads instead of one 1016-byte blob: the socket carrier copies <= 8 bytes per recv, so a
    // large blob costs 127 recvs/tick while these six reads total 81 bytes (~16 recvs).
    var orgBuf = blob(camPtr + 0x7C, 12), intBuf = blob(camPtr + 0x18C, 12);
    var whBuf = blob(camPtr + 0x420, 4), flagBuf = blob(camPtr + 0x430, 1);
    var matBuf = blob(camPtr + 0x434, 48), fovBuf = blob(camPtr + 0x46C, 4);
    if (!orgBuf || !intBuf || !whBuf || !flagBuf || !matBuf || !fovBuf) {
        camPtr = 0; lastErrors.cam = 'camera fields unreadable'; resetCameraPrediction('camera fields unreadable', now); return;
    }
    var org = addInt3(f32sAt(orgBuf, 0, 3), le32(intBuf, 0), le32(intBuf, 4), le32(intBuf, 8));
    var w = whBuf[0] | (whBuf[1] << 8), h = whBuf[2] | (whBuf[3] << 8);
    var flag = flagBuf[0];
    var mat = f32sAt(matBuf, 0, 12);
    var fov = f32sAt(fovBuf, 0, 1)[0];
    var ok = w > 0 && h > 0 && w <= 8192 && h <= 8192 && fov > 1 && fov < 179 && fin(org[0]) && fin(org[1]) && fin(org[2]);
    if (ok && (Math.abs(org[0]) > 1e7 || Math.abs(org[1]) > 1e7 || Math.abs(org[2]) > 1e7)) ok = false;
    for (var i = 0; i < 12 && ok; i++) if (!fin(mat[i])) ok = false;
    if (!ok) { lastErrors.cam = 'camera fields out of range'; resetCameraPrediction('camera fields out of range', now); return; }
    if (flag === 1) { lastErrors.cam = 'camera identity state (flag430=1)'; resetCameraPrediction('camera identity state (flag430=1)', now); return; }
    cam.valid = true;
    cam.w = w; cam.h = h; cam.fov = fov;
    cam.ox = org[0]; cam.oy = org[1]; cam.oz = org[2];
    cam.m = mat; cam.flag430 = flag;
    updateCameraPrediction(now);
}

function addInt3(f, ix, iy, iz) {
    // int32 world-position integer part (float3 + int3); each 0x7fffffff component is a "not set" sentinel.
    var sx = ix === 0x7fffffff ? 0 : (ix | 0);
    var sy = iy === 0x7fffffff ? 0 : (iy | 0);
    var sz = iz === 0x7fffffff ? 0 : (iz | 0);
    return [f[0] + sx, f[1] + sy, f[2] + sz];
}

// ---- fixes19 prediction math: 3x3 rotations (row-major), SO(3) log/exp, EMA velocity, predicted camera ----
function mat3Mul(a, b) {
    return [
        a[0]*b[0]+a[1]*b[3]+a[2]*b[6], a[0]*b[1]+a[1]*b[4]+a[2]*b[7], a[0]*b[2]+a[1]*b[5]+a[2]*b[8],
        a[3]*b[0]+a[4]*b[3]+a[5]*b[6], a[3]*b[1]+a[4]*b[4]+a[5]*b[7], a[3]*b[2]+a[4]*b[5]+a[5]*b[8],
        a[6]*b[0]+a[7]*b[3]+a[8]*b[6], a[6]*b[1]+a[7]*b[4]+a[8]*b[7], a[6]*b[2]+a[7]*b[5]+a[8]*b[8]
    ];
}
function mat3Transpose(a) { return [a[0], a[3], a[6], a[1], a[4], a[7], a[2], a[5], a[8]]; }
// w2s m layout is [R00,R10,R20, R01,R11,R21, R02,R12,R22, ...] (column-major camera rotation).
function mat3FromCamM(m) { return [m[0], m[3], m[6], m[1], m[4], m[7], m[2], m[5], m[8]]; }
function camMFromMat3(R, baseM) {
    var m = [R[0], R[3], R[6], R[1], R[4], R[7], R[2], R[5], R[8], 0, 0, 0];
    if (baseM && baseM.length >= 12) { m[9] = baseM[9]; m[10] = baseM[10]; m[11] = baseM[11]; }
    return m;
}
function mat3Normalize(R) {
    var c0 = [R[0], R[3], R[6]], c1 = [R[1], R[4], R[7]];
    var n0 = Math.sqrt(c0[0]*c0[0]+c0[1]*c0[1]+c0[2]*c0[2]);
    if (!(n0 > 1e-9) || !fin(n0)) return [1,0,0,0,1,0,0,0,1];
    c0 = [c0[0]/n0, c0[1]/n0, c0[2]/n0];
    var d = c0[0]*c1[0]+c0[1]*c1[1]+c0[2]*c1[2];
    c1 = [c1[0]-d*c0[0], c1[1]-d*c0[1], c1[2]-d*c0[2]];
    var n1 = Math.sqrt(c1[0]*c1[0]+c1[1]*c1[1]+c1[2]*c1[2]);
    if (!(n1 > 1e-9) || !fin(n1)) return [1,0,0,0,1,0,0,0,1];
    c1 = [c1[0]/n1, c1[1]/n1, c1[2]/n1];
    var c2 = [c0[1]*c1[2]-c0[2]*c1[1], c0[2]*c1[0]-c0[0]*c1[2], c0[0]*c1[1]-c0[1]*c1[0]];
    return [c0[0], c1[0], c2[0], c0[1], c1[1], c2[1], c0[2], c1[2], c2[2]];
}
// Rotation vector (axis * angle, radians) for R = exp([w]x) (row-major).
function mat3Log(R) {
    var tr = R[0] + R[4] + R[8];
    var cosA = (tr - 1) / 2;
    if (cosA > 1) cosA = 1;
    if (cosA < -1) cosA = -1;
    var angle = Math.acos(cosA);
    var vx = R[7] - R[5], vy = R[2] - R[6], vz = R[3] - R[1];
    var s = Math.sqrt(vx*vx + vy*vy + vz*vz) / 2;
    if (angle < 1e-6) return [vx / 2, vy / 2, vz / 2];
    if (s > 1e-6) {
        var k = angle / (2 * s);
        return [vx * k, vy * k, vz * k];
    }
    // Near 180 deg: recover axis from the symmetric part and pick signs from the skew part.
    var ax = Math.sqrt(Math.max(0, (R[0] + 1) / 2));
    var ay = Math.sqrt(Math.max(0, (R[4] + 1) / 2));
    var az = Math.sqrt(Math.max(0, (R[8] + 1) / 2));
    if (R[1] < 0) ay = -ay;
    if (R[2] < 0) az = -az;
    return [ax * angle, ay * angle, az * angle];
}
function expSO3(v) {
    var a = Math.sqrt(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]);
    if (!(a > 1e-9) || !fin(a)) return [1,0,0,0,1,0,0,0,1];
    var x = v[0]/a, y = v[1]/a, z = v[2]/a;
    var c = Math.cos(a), s = Math.sin(a), t = 1 - c;
    return [
        t*x*x + c,     t*x*y - s*z, t*x*z + s*y,
        t*x*y + s*z,   t*y*y + c,   t*y*z - s*x,
        t*x*z - s*y,   t*y*z + s*x, t*z*z + c
    ];
}
function resetCameraPrediction(reason, now) {
    var st = camPredState;
    var had = st.ready || st.hasOrigin || st.hasAng || camPred.active ||
        st.velO[0] !== 0 || st.velO[1] !== 0 || st.velO[2] !== 0 ||
        st.angVel[0] !== 0 || st.angVel[1] !== 0 || st.angVel[2] !== 0;
    st.ready = false; st.hasOrigin = false; st.hasAng = false; st.lastAt = 0;
    st.velO = [0, 0, 0]; st.angVel = [0, 0, 0];
    camPred.active = false; camPred.valid = false;
    camPred.originSpeed = 0; camPred.angularSpeed = 0;
    st.lastResetAt = now || 0;
    if (reason) st.lastResetReason = reason;
    if (had) st.resetCount++;
}
function updateCameraPrediction(now) {
    // Called after a successful raw camera read. Raw cam.* is never modified; camPred is the extrapolated camera.
    var ms = cfg.predictionMs || 0;
    predictionStats.lastLeadMs = ms;
    if (!(ms > 0) || !cam.valid || cam.flag430 === 1 || !BASE) {
        resetCameraPrediction(!(ms > 0) ? 'prediction off'
            : (cam.flag430 === 1 ? 'camera identity state (flag430=1)' : 'camera invalid'), now);
        return;
    }
    var st = camPredState;
    var org = [cam.ox, cam.oy, cam.oz];
    var Rcur = mat3FromCamM(cam.m);
    if (!st.ready || !st.lastAt) {
        st.lastO = org; st.lastR = Rcur; st.lastAt = now;
        st.ready = true; st.hasOrigin = false; st.hasAng = false;
        st.velO = [0, 0, 0]; st.angVel = [0, 0, 0];
        camPred.active = false; camPred.valid = false;
        return;
    }
    var dt = (now - st.lastAt) / 1000;
    if (!(dt > 0) || dt > 0.5) {
        resetCameraPrediction('camera sample gap dt=' + dt.toFixed(3), now);
        st.lastO = org; st.lastR = Rcur; st.lastAt = now; st.ready = true;
        return;
    }
    var dx = org[0] - st.lastO[0], dy = org[1] - st.lastO[1], dz = org[2] - st.lastO[2];
    var dist = Math.sqrt(dx*dx + dy*dy + dz*dz);
    var speed = dist / dt;
    var instV = [dx / dt, dy / dt, dz / dt];
    var Rrel = mat3Mul(Rcur, mat3Transpose(st.lastR));
    var rvec = mat3Log(Rrel);
    var ang = Math.sqrt(rvec[0]*rvec[0] + rvec[1]*rvec[1] + rvec[2]*rvec[2]);
    var angSpeed = ang / dt;
    var originReset = false, angleReset = false;
    if (!fin(dist) || !fin(ang) || dist > PRED_ORIGIN_JUMP_M || speed > PRED_ORIGIN_JUMP_SPEED) {
        // Teleport / respawn / camera switch: reset origin and angular velocity, project raw this tick.
        st.velO = [0, 0, 0]; st.angVel = [0, 0, 0];
        st.hasOrigin = false; st.hasAng = false;
        st.originResets++; st.resetCount++;
        st.lastResetReason = 'origin jump';
        originReset = true; angleReset = true;
    } else if (!fin(angSpeed) || ang > PRED_ANGLE_JUMP_RAD || angSpeed > PRED_ANGLE_JUMP_SPEED) {
        // View snap / camera cut: reset angular velocity; origin velocity may continue smoothly.
        st.angVel = [0, 0, 0]; st.hasAng = false;
        st.angleResets++; st.resetCount++;
        st.lastResetReason = 'angle jump';
        angleReset = true;
        var aO1 = 1 - Math.exp(-dt / PRED_ORIGIN_TAU);
        if (aO1 < 0.08) aO1 = 0.08;
        if (aO1 > 0.85) aO1 = 0.85;
        if (!st.hasOrigin) { st.velO = instV; st.hasOrigin = true; }
        else if (dist < 0.002) { st.velO = [st.velO[0]*0.4, st.velO[1]*0.4, st.velO[2]*0.4]; }
        else for (var c = 0; c < 3; c++) st.velO[c] += (instV[c] - st.velO[c]) * aO1;
    } else {
        var aO2 = 1 - Math.exp(-dt / PRED_ORIGIN_TAU);
        if (aO2 < 0.08) aO2 = 0.08;
        if (aO2 > 0.85) aO2 = 0.85;
        if (!st.hasOrigin) { st.velO = instV; st.hasOrigin = true; }
        else if (dist < 0.002) { st.velO = [st.velO[0]*0.45, st.velO[1]*0.45, st.velO[2]*0.45]; }
        else for (var c2 = 0; c2 < 3; c2++) st.velO[c2] += (instV[c2] - st.velO[c2]) * aO2;
        var aA = 1 - Math.exp(-dt / PRED_ANGLE_TAU);
        if (aA < 0.10) aA = 0.10;
        if (aA > 0.85) aA = 0.85;
        if (ang < 0.0004) {
            st.angVel = [st.angVel[0]*0.4, st.angVel[1]*0.4, st.angVel[2]*0.4];
            st.hasAng = true;
        } else {
            var instW = [rvec[0]/dt, rvec[1]/dt, rvec[2]/dt];
            var ws = Math.sqrt(instW[0]*instW[0] + instW[1]*instW[1] + instW[2]*instW[2]);
            if (ws > PRED_MAX_ANG_SPEED) {
                var kw = PRED_MAX_ANG_SPEED / ws;
                instW[0] *= kw; instW[1] *= kw; instW[2] *= kw;
            }
            if (!st.hasAng) { st.angVel = instW; st.hasAng = true; }
            else for (var c3 = 0; c3 < 3; c3++) st.angVel[c3] += (instW[c3] - st.angVel[c3]) * aA;
        }
    }
    // Clamp origin velocity and angular velocity.
    var vso = Math.sqrt(st.velO[0]*st.velO[0] + st.velO[1]*st.velO[1] + st.velO[2]*st.velO[2]);
    if (vso > PRED_MAX_ORIGIN_SPEED) {
        var ko = PRED_MAX_ORIGIN_SPEED / vso;
        st.velO = [st.velO[0]*ko, st.velO[1]*ko, st.velO[2]*ko];
        vso = PRED_MAX_ORIGIN_SPEED;
    }
    var wsa = Math.sqrt(st.angVel[0]*st.angVel[0] + st.angVel[1]*st.angVel[1] + st.angVel[2]*st.angVel[2]);
    if (wsa > PRED_MAX_ANG_SPEED) {
        var ka = PRED_MAX_ANG_SPEED / wsa;
        st.angVel = [st.angVel[0]*ka, st.angVel[1]*ka, st.angVel[2]*ka];
        wsa = PRED_MAX_ANG_SPEED;
    }
    // Dead-zone so a stopped camera settles to exactly zero (no sub-millimetre jitter / scene changes while static).
    if (vso < 0.02) { st.velO = [0, 0, 0]; vso = 0; }
    if (wsa < 0.005) { st.angVel = [0, 0, 0]; wsa = 0; }
    st.lastO = org; st.lastR = Rcur; st.lastAt = now;
    var leadSec = ms / 1000;
    if (originReset || angleReset) {
        camPred.active = false; camPred.valid = false;
        camPred.originSpeed = vso; camPred.angularSpeed = wsa;
        return;
    }
    var oxp = org[0] + st.velO[0] * leadSec;
    var oyp = org[1] + st.velO[1] * leadSec;
    var ozp = org[2] + st.velO[2] * leadSec;
    var lv = [st.angVel[0] * leadSec, st.angVel[1] * leadSec, st.angVel[2] * leadSec];
    var langle = Math.sqrt(lv[0]*lv[0] + lv[1]*lv[1] + lv[2]*lv[2]);
    if (langle > PRED_MAX_LEAD_ANGLE) {
        var kl = PRED_MAX_LEAD_ANGLE / langle;
        lv[0] *= kl; lv[1] *= kl; lv[2] *= kl;
    }
    var Rdelta = expSO3(lv);
    var Rpred = mat3Normalize(mat3Mul(Rdelta, Rcur));
    camPred.ox = oxp; camPred.oy = oyp; camPred.oz = ozp;
    camPred.m = camMFromMat3(Rpred, cam.m);
    camPred.w = cam.w; camPred.h = cam.h; camPred.fov = cam.fov;
    camPred.originSpeed = vso; camPred.angularSpeed = wsa;
    camPred.active = true; camPred.valid = true;
    st.predictedTicks++;
}

function w2sWithCam(c, wx, wy, wz) {
    if (!fin(wx) || !fin(wy) || !fin(wz)) return null;
    var m = c.m;
    var lx = wx - c.ox, ly = wy - c.oy, lz = wz - c.oz;
    var vx = lx * m[0] + ly * m[3] + lz * m[6];
    var vy = lx * m[1] + ly * m[4] + lz * m[7];
    var vz = lx * m[2] + ly * m[5] + lz * m[8];
    var av = Math.abs(vz); if (av < 1e-4) av = 1e-4;
    var nx = vx / av, ny = vy / av;
    var cot = 1 / Math.tan(c.fov * Math.PI / 360);
    var px = 0.5 * (c.w + (c.h * nx) * cot);
    var pyv = 0.5 * (c.h - (c.h * ny) * cot);
    return { u: px / c.w, v: pyv / c.h, vz: vz, inFront: vz < 0, depth: av };
}
// Raw projection (raw camera; verification/diagnostics). w2s() uses the predicted camera when active (fixes19);
// entity prediction is applied by the caller before w2s(); distance/filtering/verification always use raw cam/world.
function w2sRaw(wx, wy, wz) {
    if (!cam.valid || cam.flag430 === 1) return null;
    return w2sWithCam(cam, wx, wy, wz);
}
function w2s(wx, wy, wz) {
    if (!cam.valid || cam.flag430 === 1) return null;
    var c = (cfg.predictionMs > 0 && camPred.active && camPred.valid) ? camPred : cam;
    return w2sWithCam(c, wx, wy, wz);
}

// ---------------------------------------------------------------------------------------------------------
// AutoAim (v1.1.18): shared filters, LocalConfig sensitivity reader, gain model, calibration, target picker.
// ---------------------------------------------------------------------------------------------------------
// State filters shared with future VisibleCheck / ESP work. Unknown downed state is treated as "not downed"
// (normal target); confirmed dead is always excluded. Visibility is only enforced when cfg.visibleCheck is ON
// AND a visibility oracle is actually available (rec.visible/rec.vis or global visibleCheckEntity/visibleCheck).
function aimEntityDead(rec) {
    if (!rec) return true;
    if (rec.alive === false) return true;
    if (rec.dead === true || rec.isDead === true || rec.deadConfirmed === true) return true;
    return false;
}
function aimEntityDowned(rec) {
    if (!rec) return false;
    if (rec.downed === true || rec.isDying === true) return true;
    if (rec.downedState === 'downed' || rec.downedState === 1) return true;
    return false;
}
function aimEntityVisible(rec) {
    var none = { available: false, visible: null, source: '' };
    if (!rec) return none;
    // Shared contract for the VisibleCheck implementation (no unverified memory fields are guessed here):
    //   rec.visible = true|false, or rec.vis = true|false|{visible, available/known}
    //   optional globalThis.visibleCheckEntity(rec) -> true|false|null|{visible, available/known}
    //   optional globalThis.visibleCheckAvailable() / boolean -> true when the oracle is active (null = unknown)
    var v = rec.visible;
    if (typeof v === 'boolean') return { available: true, visible: v, source: 'rec.visible' };
    if (typeof v === 'number' && fin(v)) return { available: true, visible: v !== 0, source: 'rec.visible' };
    var vis = rec.vis;
    if (typeof vis === 'boolean') return { available: true, visible: vis, source: 'rec.vis' };
    if (typeof vis === 'number' && fin(vis)) return { available: true, visible: vis !== 0, source: 'rec.vis' };
    if (vis && typeof vis === 'object') {
        if (vis.available === false || vis.known === false || vis.valid === false) return { available: false, visible: null, source: 'rec.vis-unavailable' };
        if (typeof vis.visible === 'boolean') return { available: true, visible: vis.visible, source: 'rec.vis.visible' };
        if (typeof vis.visible === 'number' && fin(vis.visible)) return { available: true, visible: vis.visible !== 0, source: 'rec.vis.visible' };
        if (vis.available === true) return { available: true, visible: null, source: 'rec.vis-unknown' };
    }
    if (rec.visibleKnown === false || rec.visKnown === false) return { available: false, visible: null, source: 'rec.vis-unknown' };
    if (typeof rec.visState === 'string') {
        if (rec.visState === 'visible') return { available: true, visible: true, source: 'rec.visState' };
        if (rec.visState === 'hidden' || rec.visState === 'invisible') return { available: true, visible: false, source: 'rec.visState' };
    }
    try {
        var g = (typeof globalThis !== 'undefined') ? globalThis : null;
        if (g) {
            var fn = (typeof g.visibleCheckEntity === 'function') ? g.visibleCheckEntity : ((g.visibleCheck && typeof g.visibleCheck.evaluate === 'function') ? g.visibleCheck.evaluate : null);
            if (fn) {
                var r = fn(rec);
                if (typeof r === 'boolean') return { available: true, visible: r, source: 'visibleCheckEntity' };
                if (typeof r === 'number' && fin(r)) return { available: true, visible: r !== 0, source: 'visibleCheckEntity' };
                if (r && typeof r === 'object') {
                    if (r.available === false || r.known === false) return { available: false, visible: null, source: 'visibleCheckEntity' };
                    if (typeof r.visible === 'boolean') return { available: true, visible: r.visible, source: 'visibleCheckEntity' };
                    if (typeof r.visible === 'number' && fin(r.visible)) return { available: true, visible: r.visible !== 0, source: 'visibleCheckEntity' };
                }
                if (r === null || r === undefined) {
                    if (aimVisibilitySystemGlobal()) return { available: true, visible: null, source: 'visibleCheckEntity-unknown' };
                }
            }
            if (g.visibleCheck && g.visibleCheck.available === true && !fn) return { available: true, visible: null, source: 'visibleCheck-unknown' };
        }
    } catch (e) {}
    return none;
}
function aimVisibilitySystemGlobal() {
    try {
        var g = (typeof globalThis !== 'undefined') ? globalThis : null;
        if (!g) return false;
        if (typeof g.visibleCheckAvailable === 'function') return !!g.visibleCheckAvailable();
        if (typeof g.visibleCheckAvailable === 'boolean') return g.visibleCheckAvailable;
        if (g.visibleCheck && typeof g.visibleCheck.available === 'boolean') return g.visibleCheck.available;
    } catch (e) {}
    return false;
}

// ---- LocalConfig sensitivity reader (sys.modules -> gclient.config) ----
function autoAimReadSchemes(infoPtr, now) {
    autoAim.schemesAt = now;
    try {
        var de = dictEntries(infoPtr);
        if (!de || !de.entries) { autoAim.schemesError = 'sensitivity_config_info unreadable'; autoAim.schemes = null; return; }
        var out = {}, n = Math.min(de.entries.length, 8);
        var re = /^(sight_sensitivity|fire_sensitivity|left_fire_sensitivity|new_lookaround_sensitivity|gyroscope_sensitivity|gyroscope_shoot_sensitivity)/;
        for (var i = 0; i < n; i++) {
            var sk = keyNameOf(de.entries[i].key); if (!sk) continue;
            var sp = de.entries[i].val;
            if (!isPtr(sp) || typeName(sp) !== 'dict') continue;
            var sd = dictEntries(sp), map = {};
            if (sd && sd.entries) {
                for (var j = 0; j < sd.entries.length; j++) {
                    var k = keyNameOf(sd.entries[j].key); if (!k || !re.test(k)) continue;
                    var num = pyNumber(sd.entries[j].val);
                    if (num !== null && fin(num)) map[k] = num;
                }
            }
            out[sk] = map;
        }
        autoAim.schemes = out; autoAim.schemesError = '';
    } catch (e) { autoAim.schemesError = String(e); }
}
function autoAimRefreshSettings(now, force) {
    if (!isPtr(autoAim.localConfig)) return false;
    if (!force && autoAim.ok && now - autoAim.lastReadAt < AUTO_AIM_READ_TTL_MS) return true;
    autoAim.lastTryAt = now;
    var slots = {};
    try { instanceCollect(autoAim.localConfig, AUTO_AIM_KEYS, slots); } catch (e) { autoAim.lastError = String(e); autoAim.ok = false; return false; }
    var settings = {}, types = {}, found = 0;
    for (var i = 0; i < AUTO_AIM_KEYS.length; i++) {
        var k = AUTO_AIM_KEYS[i], sl = slots[k];
        if (!sl) continue;
        var v = slotGet(sl);
        if (!v) continue;
        var num = pyNumber(v);
        if (num !== null && fin(num)) { settings[k] = num; found++; }
        else { types[k] = typeName(v) || '?'; if (k !== 'sensitivity_config_info') found++; }
    }
    if (!found) { autoAim.lastError = 'LocalConfig attrs unreadable'; autoAim.ok = false; return false; }
    autoAim.settings = settings; autoAim.settingTypes = types;
    autoAim.ok = true; autoAim.lastReadAt = now; autoAim.readCount++; autoAim.lastError = '';
    var infoSlot = slots['sensitivity_config_info'];
    if (infoSlot) {
        var ip = slotGet(infoSlot);
        if (isPtr(ip) && typeName(ip) === 'dict') {
            autoAim.schemeInfo = ip;
            if (!autoAim.schemes || now - autoAim.schemesAt >= AUTO_AIM_SCHEME_TTL_MS) autoAimReadSchemes(ip, now);
        } else { autoAim.schemeInfo = 0; autoAim.schemes = null; }
    } else { autoAim.schemeInfo = 0; autoAim.schemes = null; }
    return true;
}
function autoAimResolveConfig(now) {
    autoAim.lastResolveAt = now;
    autoAim.resolveError = '';
    if (!BASE || !py.ok) { autoAim.resolveError = 'py not ready'; return false; }
    var rt = BASE + RVA_PY_RUNTIME;
    var headOff = u64(rt + 0x28), bOff = u64(rt + 0x70), sdOff = u64(rt + 0x68), mOff = u64(rt + 0x60);
    if (!(headOff > 0x100 && headOff < 0x10000) || !(bOff > 0x100 && bOff < 0x10000)) { autoAim.resolveError = 'bad _PyRuntime header'; return false; }
    var interp = u64(rt + headOff);
    if (!isPtr(interp)) { autoAim.resolveError = 'interp unavailable'; return false; }
    var modules = u64(interp + ((mOff > 0x100 && mOff < 0x10000) ? mOff : (bOff + 8)));
    if (typeName(modules) !== 'dict') {
        var altM = u64(interp + bOff + 8);
        if (typeName(altM) === 'dict') modules = altM;
    }
    var sysd = u64(interp + ((sdOff > 0x100 && sdOff < 0x10000) ? sdOff : (bOff - 8)));
    if (typeName(sysd) === 'dict') {
        var sm = dictFind(sysd, 'modules');
        if (sm) { var smp = slotGet(sm); if (typeName(smp) === 'dict') modules = smp; }
    }
    if (typeName(modules) !== 'dict') { autoAim.resolveError = 'sys.modules unavailable'; return false; }
    autoAim.modules = modules;
    var mod = null;
    var ms = dictFind(modules, 'gclient.config');
    if (ms) mod = slotGet(ms);
    if (!isPtr(mod) || typeName(mod) !== 'module') {
        var gm = dictFind(modules, 'gclient'), pkg = gm ? slotGet(gm) : null;
        if (isPtr(pkg) && typeName(pkg) === 'module') {
            var pd = u64(pkg + 0x10);
            if (isPtr(pd) && typeName(pd) === 'dict') {
                var cm = dictFind(pd, 'config'), cmo = cm ? slotGet(cm) : null;
                if (isPtr(cmo) && typeName(cmo) === 'module') mod = cmo;
            }
        }
    }
    if (!isPtr(mod) || typeName(mod) !== 'module') { autoAim.resolveError = 'gclient.config module not found'; return false; }
    var md = u64(mod + 0x10);
    if (!isPtr(md) || typeName(md) !== 'dict') { autoAim.resolveError = 'config module dict unreadable'; return false; }
    var ls = dictFind(md, 'LocalConfig'), lc = ls ? slotGet(ls) : null;
    if (!isPtr(lc)) { autoAim.resolveError = 'LocalConfig missing'; return false; }
    autoAim.configModule = mod; autoAim.localConfig = lc;
    return autoAimRefreshSettings(now, true);
}
function autoAimEnsure(now) {
    if (cfg.demo || !py.ok || !BASE) return false;
    if (autoAim.localConfig) {
        if (!isPtr(autoAim.localConfig)) autoAim.localConfig = 0;
        else return autoAimRefreshSettings(now, false);
    }
    if (autoAim.lastResolveAt && now - autoAim.lastResolveAt < AUTO_AIM_RESOLVE_RETRY_MS) return false;
    return autoAimResolveConfig(now);
}

function autoAimSightForState(ads, f) {
    if (!ads) return { sight: 'hip', source: 'hip' };
    if (autoAimFovMap.length && f > 0) {
        var best = null, bestDiff = 1e9;
        for (var i = 0; i < autoAimFovMap.length; i++) {
            var m = autoAimFovMap[i];
            if (!m || !m.key || !fin(m.fov)) continue;
            var d = Math.abs(m.fov - f);
            if (d < bestDiff) { bestDiff = d; best = m; }
        }
        if (best && bestDiff <= (fin(best.tolerance) ? best.tolerance : 3)) return { sight: best.key, source: 'fov-map' };
    }
    return { sight: 'ads', source: 'ads-fov-unmapped' };
}
function autoAimSelectKey() {
    var settings = autoAim.settings || {}, ads = autoAim.ads, sight = autoAim.sight, input = autoAim.input || {};
    var known = (sight === 'reddot' || sight === '2x' || sight === '4x' || sight === '8x' || sight === '12x');
    var suffix = known ? '_' + sight : '';
    var cand = [];
    if (!ads) cand.push(['sight_sensitivity', 'hip']);
    else {
        if (input.leftFire && known) cand.push(['left_fire_sensitivity' + suffix, 'left-fire']);
        else if (input.firing && known) cand.push(['fire_sensitivity' + suffix, 'fire']);
        if (known) cand.push(['sight_sensitivity' + suffix, 'ads']);
        cand.push(['sight_sensitivity', known ? 'ads-fallback-base' : (sight === 'ads' ? 'ads-unmapped-base' : 'ads')]);
    }
    for (var i = 0; i < cand.length; i++) {
        var k = cand[i][0];
        if (Object.prototype.hasOwnProperty.call(settings, k) && fin(settings[k]) && settings[k] > 0) {
            return { key: k, sens: settings[k], source: cand[i][1] };
        }
    }
    return { key: 'sight_sensitivity', sens: 100, source: 'default-100' };
}
function autoAimBucketKey() {
    var f = autoAim.fov ? (Math.round(autoAim.fov * 2) / 2) : 0;
    var mode = (autoAim.settings && autoAim.settings.sight_sensitivity_mode) || 0;
    var house = (autoAim.settings && autoAim.settings.sight_sensitivity_house_mode) || 0;
    return (autoAim.ads ? 'ads' : 'hip') + ':' + autoAim.sight + ':' + autoAim.activeKey + ':f' + f + ':m' + mode + ':h' + house;
}
function autoAimBucketObj(key) {
    if (!key) key = autoAim.bucket || autoAimBucketKey();
    var b = autoAim.buckets[key];
    if (!b) {
        b = { scaleYaw: 1, scalePitch: 1, samplesYaw: 0, samplesPitch: 0, rejects: 0, zeros: 0, lastAt: 0, lastYawDegPerPt: 0, lastPitchDegPerPt: 0 };
        autoAim.buckets[key] = b;
    }
    return b;
}
function autoAimApplyGains() {
    var s = (fin(autoAim.sensPct) && autoAim.sensPct > 0 ? autoAim.sensPct : 100) / 100;
    autoAim.gYaw = autoAim.signX * autoAim.kYaw100 * s;
    autoAim.gPitch = autoAim.signY * autoAim.kPitch100 * s;
    autoAim.gYawDeg = autoAim.gYaw * 180 / Math.PI;
    autoAim.gPitchDeg = autoAim.gPitch * 180 / Math.PI;
    autoAim.bucket = autoAimBucketKey();
    var b = autoAim.buckets[autoAim.bucket];
    var syS = (b && fin(b.scaleYaw)) ? b.scaleYaw : 1, spS = (b && fin(b.scalePitch)) ? b.scalePitch : 1;
    autoAim.gYawEff = autoAim.gYaw * syS; autoAim.gPitchEff = autoAim.gPitch * spS;
    autoAim.gYawEffDeg = autoAim.gYawEff * 180 / Math.PI; autoAim.gPitchEffDeg = autoAim.gPitchEff * 180 / Math.PI;
}

// ---- Weapon bullet speed hook + ballistic lead (predicted world base; latency lead is already in baseWorld) ----
function autoAimWeaponBulletSpeed(rec) {
    var speed = cfg.autoAimBulletSpeed, source = 'pref', weapon = '', weaponId = '';
    try {
        var g = (typeof globalThis !== 'undefined') ? globalThis : null;
        var fn = g ? (typeof g.autoAimWeaponBulletSpeedProvider === 'function' ? g.autoAimWeaponBulletSpeedProvider :
            (typeof g.autoAimWeaponBulletSpeed === 'function' ? g.autoAimWeaponBulletSpeed : null)) : null;
        if (fn) {
            var r = fn(rec);
            if (typeof r === 'number' && fin(r) && r >= 50 && r <= 3000) { speed = r; source = 'hook'; }
            else if (r && typeof r === 'object' && fin(r.speed) && r.speed >= 50 && r.speed <= 3000) {
                speed = r.speed; source = r.source || 'hook';
                weapon = r.weapon || r.weaponName || '';
                weaponId = (r.weaponId !== undefined && r.weaponId !== null) ? String(r.weaponId) : '';
            }
        }
    } catch (e) {}
    speed = clamp(speed, 100, 2000);
    return { speed: speed, source: source, weapon: weapon, weaponId: weaponId };
}
// Pure lead calculation: baseWorld is the ESP latency-predicted aim point (predWorld + head/body offset). Add only
// the flight-time lead v * tFlight once (no extra latency term), with flight/speed/lead caps and optional gravity.
function autoAimComputeLead(baseWorld, rec, origin, opts) {
    opts = opts || {};
    var out = {
        enabled: opts.enabled !== false, bulletSpeed: 800, bulletSpeedSource: opts.bulletSpeedSource || 'pref',
        weapon: opts.weapon || '', weaponId: opts.weaponId || '', distance: 0, flightMs: 0, leadMs: 0, flightClamped: false,
        targetVelSpeed: 0, velValid: false, leadM: 0, leadVec: [0, 0, 0], leadClamped: false, gravityDropM: 0,
        baseAimWorld: baseWorld ? [baseWorld[0], baseWorld[1], baseWorld[2]] : null,
        aimWorld: baseWorld ? [baseWorld[0], baseWorld[1], baseWorld[2]] : null,
        latencyPredicted: !!(rec && rec.predActive && rec.predWorld)
    };
    if (!baseWorld || !fin(baseWorld[0]) || !fin(baseWorld[1]) || !fin(baseWorld[2])) return out;
    var org = origin || [0, 0, 0];
    var dx = baseWorld[0] - org[0], dy = baseWorld[1] - org[1], dz = baseWorld[2] - org[2];
    var d = Math.sqrt(dx * dx + dy * dy + dz * dz);
    out.distance = d;
    var speed = clamp(fin(opts.bulletSpeed) ? opts.bulletSpeed : cfg.autoAimBulletSpeed, 100, 2000);
    out.bulletSpeed = speed;
    var flightMs = d > 0 ? (d / speed) * 1000 : 0;
    out.flightMs = Math.round(flightMs * 100) / 100;
    var maxMs = fin(opts.leadMaxMs) ? opts.leadMaxMs : cfg.autoAimLeadMaxMs;
    maxMs = clamp(maxMs, 0, AUTO_AIM_LEAD_MAX_FLIGHT_MS);
    var leadMs = Math.min(flightMs, maxMs);
    out.leadMs = Math.round(leadMs * 100) / 100;
    out.flightClamped = flightMs > leadMs + 0.001;
    var vx = 0, vy = 0, vz = 0, velValid = false;
    if (rec && rec.vel && fin(rec.vel[0]) && fin(rec.vel[1]) && fin(rec.vel[2])) {
        var raw = Math.sqrt(rec.vel[0] * rec.vel[0] + rec.vel[1] * rec.vel[1] + rec.vel[2] * rec.vel[2]);
        out.targetVelSpeed = Math.round(raw * 1000) / 1000;
        if (rec.velValid === true && raw >= 0.05 && raw <= AUTO_AIM_LEAD_TELEPORT_SPEED) {
            var k = raw > AUTO_AIM_LEAD_MAX_SPEED ? AUTO_AIM_LEAD_MAX_SPEED / raw : 1;
            vx = rec.vel[0] * k; vy = rec.vel[1] * k; vz = rec.vel[2] * k; velValid = true;
        }
    }
    out.velValid = velValid;
    if (!out.enabled || !velValid) return out;
    var t = leadMs / 1000;
    var lx = vx * t, ly = vy * t, lz = vz * t, lm = Math.sqrt(lx * lx + ly * ly + lz * lz);
    if (lm > AUTO_AIM_MAX_LEAD_M) {
        var kl = AUTO_AIM_MAX_LEAD_M / lm; lx *= kl; ly *= kl; lz *= kl; lm = AUTO_AIM_MAX_LEAD_M; out.leadClamped = true;
    }
    out.leadVec = [lx, ly, lz]; out.leadM = Math.round(lm * 1000) / 1000;
    var grav = clamp(fin(opts.gravity) ? opts.gravity : cfg.autoAimGravity, 0, 20);
    var drop = grav > 0 ? 0.5 * grav * t * t : 0;
    out.gravityDropM = Math.round(drop * 1000) / 1000;
    out.aimWorld = [baseWorld[0] + lx, baseWorld[1] + ly + drop, baseWorld[2] + lz];
    return out;
}
// Game-UI-open probe. No unverified memory offsets are guessed: optional global hooks are authoritative; otherwise
// only numeric instance attributes of genv/player/combat_player/input/player_input with explicit UI-like names are
// read (e.g. is_watching, is_ui_open, inventory_open ...). ui_state is exposed for diagnostics but not adopted.
var AUTO_AIM_UI_ATTRS = ['is_watching', 'watch_type', 'watching_avatarid', 'is_ui_open', 'ui_open', 'ui_state',
    'inventory_open', 'is_inventory_open', 'show_inventory', 'is_show_ui', 'show_ui', 'in_map', 'is_map_open', 'map_open',
    'is_paused', 'in_pause', 'is_result_open', 'show_result', 'is_observe', 'is_observing'];
var AUTO_AIM_UI_OPEN_ATTRS = {
    is_watching: 1, is_ui_open: 1, ui_open: 1, inventory_open: 1, is_inventory_open: 1, show_inventory: 1,
    is_show_ui: 1, show_ui: 1, in_map: 1, is_map_open: 1, map_open: 1, is_paused: 1, in_pause: 1,
    is_result_open: 1, show_result: 1, is_observe: 1, is_observing: 1
};
// Fast global-hook probe (pure JS, no memory reads): evaluated every tick inside P0 so {autoAimUiOpen} /
// autoAimUiOpenProvider changes take effect immediately. The heavy instance-attribute probe is P2 (ui_probe).
function autoAimUiProbeHook(now) {
    var open = false, known = false, source = '', fields = {};
    try {
        var g = (typeof globalThis !== 'undefined') ? globalThis : null;
        if (g) {
            if (typeof g.autoAimUiOpenProvider === 'function') {
                var rr = g.autoAimUiOpenProvider();
                if (typeof rr === 'boolean') { open = rr; known = true; source = 'global.autoAimUiOpenProvider'; }
                else if (rr && typeof rr === 'object' && (typeof rr.open === 'boolean' || rr.known === true)) {
                    open = !!rr.open; known = rr.known !== false; source = rr.source || 'global.autoAimUiOpenProvider';
                }
            } else if (typeof g.autoAimUiOpen === 'boolean') { open = g.autoAimUiOpen; known = true; source = 'global.autoAimUiOpen'; }
        }
    } catch (eU) {}
    if (!known) return false;
    autoAim.uiProbedAt = now;
    autoAim.uiFields = fields; autoAim.uiOpen = open; autoAim.uiKnown = true; autoAim.uiSource = source;
    return true;
}
function autoAimUiProbeFast(now) {
    autoAimUiProbeHook(now);
    return autoAim.uiOpen;
}
// Heavy memory probe (P2 task): instance attributes of genv/player/combat_player/input every TTL (300 ms).
function autoAimUiProbeMem(now) {
    if (autoAimUiProbeHook(now)) return autoAim.uiOpen;
    if (now - (autoAim.uiProbedAt || 0) < AUTO_AIM_UI_PROBE_TTL_MS) return autoAim.uiOpen;
    autoAim.uiProbedAt = now;
    var open = false, known = false, source = '', fields = {};
    if (!known && py.ok) {
        var targets = [];
        if (isPtr(py.genv)) targets.push({ name: 'genv', ptr: py.genv });
        var pl = (py.slots && py.slots['player']) ? slotGet(py.slots['player']) : 0;
        if (isPtr(pl)) targets.push({ name: 'player', ptr: pl });
        var cp = (py.slots && py.slots['combat_player']) ? slotGet(py.slots['combat_player']) : 0;
        if (isPtr(cp) && cp !== pl) targets.push({ name: 'combat_player', ptr: cp });
        if (now - (autoAim.uiInputsAt || 0) > 2000) {
            autoAim.uiInputsAt = now;
            var ss = {};
            try { instanceCollect(py.genv, ['input', 'player_input'], ss); } catch (eI) {}
            autoAim.uiInputs = [];
            for (var q = 0; q < 2; q++) {
                var kk = q === 0 ? 'input' : 'player_input';
                if (ss[kk]) { var vv = slotGet(ss[kk]); if (isPtr(vv) && autoAim.uiInputs.indexOf(vv) < 0) autoAim.uiInputs.push(vv); }
            }
        }
        if (autoAim.uiInputs) for (var u = 0; u < autoAim.uiInputs.length; u++) targets.push({ name: 'input' + u, ptr: autoAim.uiInputs[u] });
        for (var t = 0; t < targets.length; t++) {
            var slots = {};
            try { instanceCollect(targets[t].ptr, AUTO_AIM_UI_ATTRS, slots); } catch (eC) { continue; }
            for (var an in slots) {
                if (!Object.prototype.hasOwnProperty.call(slots, an)) continue;
                var val = slotGet(slots[an]);
                var num = val ? pyNumber(val) : null;
                if (num === null || !fin(num)) continue;
                fields[targets[t].name + '.' + an] = num;
                if (AUTO_AIM_UI_OPEN_ATTRS[an]) {
                    known = true;
                    if (num !== 0) { open = true; source = targets[t].name + '.' + an; }
                    else if (!source) source = targets[t].name + '.' + an;
                }
            }
        }
    }
    autoAim.uiFields = fields; autoAim.uiOpen = open; autoAim.uiKnown = known; autoAim.uiSource = source;
    return open;
}
function autoAimUiProbe(now) {
    if (autoAimUiProbeHook(now)) return autoAim.uiOpen;
    return autoAimUiProbeMem(now);
}

// ---- Gain calibration (EMA per state bucket) ----
function autoAimCalSample(dxPx, dyPx, dYawDeg, dPitchDeg, opts) {
    opts = opts || {};
    var sens = (fin(opts.sensPct) && opts.sensPct > 0) ? opts.sensPct : (fin(autoAim.sensPct) && autoAim.sensPct > 0 ? autoAim.sensPct : 100);
    var bucketKey = opts.bucket || autoAim.bucket || autoAimBucketKey();
    var axis = opts.axis || ((Math.abs(dxPx) >= Math.abs(dyPx)) ? 'yaw' : 'pitch');
    var b = autoAimBucketObj(bucketKey);
    var now = fin(opts.now) ? opts.now : Date.now();
    var kY = fin(opts.kYaw100) ? opts.kYaw100 : autoAim.kYaw100;
    var kP = fin(opts.kPitch100) ? opts.kPitch100 : autoAim.kPitch100;
    var sx = fin(opts.signX) ? opts.signX : autoAim.signX, sy = fin(opts.signY) ? opts.signY : autoAim.signY;
    var alpha = fin(opts.alpha) ? opts.alpha : AUTO_AIM_CAL_ALPHA;
    dxPx = fin(dxPx) ? dxPx : 0; dyPx = fin(dyPx) ? dyPx : 0;
    dYawDeg = fin(dYawDeg) ? dYawDeg : 0; dPitchDeg = fin(dPitchDeg) ? dPitchDeg : 0;
    function reject(reason, zero) {
        if (zero) { autoAim.cal.zeros++; b.zeros++; }
        autoAim.cal.rejects++; b.rejects++; autoAim.cal.lastRejectAt = now; autoAim.cal.lastRejectReason = reason;
        return { accepted: false, reason: reason, axis: axis, bucket: bucketKey, sensPct: sens };
    }
    if (axis === 'yaw') {
        if (Math.abs(dxPx) < 2.5) return reject('drag-too-small');
        if (Math.abs(dYawDeg) < AUTO_AIM_CAL_MIN_ANGLE_DEG) return reject('no-response', true);
        if (!opts.allowCrossAxis && Math.abs(dPitchDeg) > 0.35 * Math.abs(dYawDeg) + 0.15) return reject('cross-axis');
        var gSigned = (dYawDeg * Math.PI / 180) / dxPx;
        if (gSigned * sx <= 0) return reject('sign-mismatch');
        var baseMag = kY * sens / 100, mag = Math.abs(gSigned), ratio = baseMag > 0 ? mag / baseMag : 0;
        if (!(ratio >= 0.35 && ratio <= 2.5)) return reject('out-of-range');
        if (b.samplesYaw > 0 && Math.abs(ratio - b.scaleYaw) / b.scaleYaw > 0.5) return reject('outlier');
        b.scaleYaw = clamp(b.scaleYaw * (1 - alpha) + ratio * alpha, 0.25, 4);
        b.samplesYaw++; b.lastAt = now; b.lastYawDegPerPt = dYawDeg / dxPx;
        autoAim.cal.samples++; autoAim.cal.lastAcceptedAt = now; autoAim.cal.lastRejectReason = '';
        autoAim.cal.lastMeasuredYawDegPerPt = dYawDeg / dxPx;
        if (fin(opts.residualDeg)) autoAim.cal.lastResidualDeg = opts.residualDeg;
        autoAimApplyGains();
        return { accepted: true, axis: axis, bucket: bucketKey, ratio: ratio, scaleYaw: b.scaleYaw, scalePitch: b.scalePitch,
            gYawDegPerPt: dYawDeg / dxPx, sensPct: sens, kYaw100: kY, kPitch100: kP };
    }
    if (Math.abs(dyPx) < 2.5) return reject('drag-too-small');
    if (Math.abs(dPitchDeg) < AUTO_AIM_CAL_MIN_ANGLE_DEG) return reject('no-response', true);
    if (!opts.allowCrossAxis && Math.abs(dYawDeg) > 0.35 * Math.abs(dPitchDeg) + 0.15) return reject('cross-axis');
    var gSignedP = (dPitchDeg * Math.PI / 180) / dyPx;
    if (gSignedP * sy <= 0) return reject('sign-mismatch');
    var baseP = kP * sens / 100, magP = Math.abs(gSignedP), ratioP = baseP > 0 ? magP / baseP : 0;
    if (!(ratioP >= 0.2 && ratioP <= 5)) return reject('out-of-range');
    if (b.samplesPitch > 0 && Math.abs(ratioP - b.scalePitch) / b.scalePitch > 0.5) return reject('outlier');
    b.scalePitch = clamp(b.scalePitch * (1 - alpha) + ratioP * alpha, 0.2, 5);
    b.samplesPitch++; b.lastAt = now; b.lastPitchDegPerPt = dPitchDeg / dyPx;
    autoAim.cal.samples++; autoAim.cal.lastAcceptedAt = now; autoAim.cal.lastRejectReason = '';
    autoAim.cal.lastMeasuredPitchDegPerPt = dPitchDeg / dyPx;
    if (fin(opts.residualDeg)) autoAim.cal.lastResidualDeg = opts.residualDeg;
    autoAimApplyGains();
    return { accepted: true, axis: 'pitch', bucket: bucketKey, ratio: ratioP, scaleYaw: b.scaleYaw, scalePitch: b.scalePitch,
        gPitchDegPerPt: dPitchDeg / dyPx, sensPct: sens, kYaw100: kY, kPitch100: kP };
}
function autoAimCamDelta(m0, m1) {
    try {
        var A0 = mat3FromCamM(m0), A1 = mat3FromCamM(m1);
        var R = mat3Mul(mat3Transpose(A0), A1);
        // R is the inverse of the camera's world rotation (w2s view matrix convention); negate so rvec[0] is the
        // actual camera pitch change (deg up positive) and rvec[1] the actual yaw change (atan2(fx,fz) delta,
        // left positive / right negative). This keeps calibration signs and PD damping aligned with drag results.
        var rv = mat3Log(mat3Normalize(R));
        return [-rv[0], -rv[1], -rv[2]];
    } catch (e) { return [0, 0, 0]; }
}
function autoAimPlanDrag(dYawDeg, dPitchDeg, opts) {
    opts = opts || {};
    var sens = (fin(opts.sensPct) && opts.sensPct > 0) ? opts.sensPct : (fin(autoAim.sensPct) ? autoAim.sensPct : 100);
    var kY = fin(opts.kYaw100) ? opts.kYaw100 : autoAim.kYaw100;
    var kP = fin(opts.kPitch100) ? opts.kPitch100 : autoAim.kPitch100;
    var sx = fin(opts.signX) ? opts.signX : autoAim.signX, sy = fin(opts.signY) ? opts.signY : autoAim.signY;
    var bucketKey = opts.bucket || autoAim.bucket || autoAimBucketKey();
    var b = autoAim.buckets[bucketKey] || null;
    var syS = fin(opts.scaleYaw) ? opts.scaleYaw : (b && fin(b.scaleYaw) ? b.scaleYaw : 1);
    var spS = fin(opts.scalePitch) ? opts.scalePitch : (b && fin(b.scalePitch) ? b.scalePitch : 1);
    var gY = sx * kY * sens / 100 * syS, gP = sy * kP * sens / 100 * spS;
    dYawDeg = fin(dYawDeg) ? dYawDeg : 0; dPitchDeg = fin(dPitchDeg) ? dPitchDeg : 0;
    var errPxYaw = gY !== 0 ? (dYawDeg * Math.PI / 180) / gY : 0;
    var errPxPitch = gP !== 0 ? (dPitchDeg * Math.PI / 180) / gP : 0;
    var dz = fin(opts.deadzonePt) ? opts.deadzonePt : cfg.autoAimDeadzonePt;
    var angDz = fin(opts.angleDeadzoneDeg) ? opts.angleDeadzoneDeg : AUTO_AIM_ANGLE_DEADZONE_DEG;
    var maxStep = fin(opts.maxStepPx) ? opts.maxStepPx : cfg.autoAimMaxStepPx;
    var deadYaw = Math.abs(errPxYaw) < dz && Math.abs(dYawDeg) < angDz;
    var deadPitch = Math.abs(errPxPitch) < dz && Math.abs(dPitchDeg) < angDz;
    var rawYaw = deadYaw ? 0 : errPxYaw, rawPitch = deadPitch ? 0 : errPxPitch;
    return {
        dxPx: clamp(rawYaw, -maxStep, maxStep), dyPx: clamp(rawPitch, -maxStep, maxStep),
        errPxYaw: errPxYaw, errPxPitch: errPxPitch, deadYaw: deadYaw, deadPitch: deadPitch, deadzone: deadYaw && deadPitch,
        clampedX: Math.abs(rawYaw) > maxStep, clampedY: Math.abs(rawPitch) > maxStep, deadzonePt: dz, angleDeadzoneDeg: angDz, maxStepPx: maxStep,
        sensPct: sens, activeKey: autoAim.activeKey, bucket: bucketKey, scaleYaw: syS, scalePitch: spS,
        gYaw: gY, gPitch: gP, gYawDegPerPt: gY * 180 / Math.PI, gPitchDegPerPt: gP * 180 / Math.PI
    };
}
// PD + tiny anti-windup I controller in the angular domain, with per-tick angular step limits, raw-camera angular
// velocity damping, angular+px deadzone, and zero-response boost for the touch acceleration dead zone.
function autoAimControlStep(errYawDeg, errPitchDeg, camStepYawDeg, camStepPitchDeg, dtMs, opts) {
    opts = opts || {};
    var sens = (fin(opts.sensPct) && opts.sensPct > 0) ? opts.sensPct : (fin(autoAim.sensPct) ? autoAim.sensPct : 100);
    var kY = fin(opts.kYaw100) ? opts.kYaw100 : autoAim.kYaw100;
    var kP = fin(opts.kPitch100) ? opts.kPitch100 : autoAim.kPitch100;
    var sx = fin(opts.signX) ? opts.signX : autoAim.signX, sy = fin(opts.signY) ? opts.signY : autoAim.signY;
    var bucketKey = opts.bucket || autoAim.bucket || autoAimBucketKey();
    var b = autoAim.buckets[bucketKey] || null;
    var syS = fin(opts.scaleYaw) ? opts.scaleYaw : (b && fin(b.scaleYaw) ? b.scaleYaw : 1);
    var spS = fin(opts.scalePitch) ? opts.scalePitch : (b && fin(b.scalePitch) ? b.scalePitch : 1);
    var gY = sx * kY * sens / 100 * syS, gP = sy * kP * sens / 100 * spS;
    var gYdeg = gY * 180 / Math.PI, gPdeg = gP * 180 / Math.PI;
    errYawDeg = fin(errYawDeg) ? errYawDeg : 0; errPitchDeg = fin(errPitchDeg) ? errPitchDeg : 0;
    var errPxYaw = gYdeg !== 0 ? errYawDeg / gYdeg : 0;
    var errPxPitch = gPdeg !== 0 ? errPitchDeg / gPdeg : 0;
    var pxDz = fin(opts.deadzonePt) ? opts.deadzonePt : cfg.autoAimDeadzonePt;
    var angDz = fin(opts.angleDeadzoneDeg) ? opts.angleDeadzoneDeg : AUTO_AIM_ANGLE_DEADZONE_DEG;
    var deadYaw = Math.abs(errYawDeg) < angDz && Math.abs(errPxYaw) < pxDz;
    var deadPitch = Math.abs(errPitchDeg) < angDz && Math.abs(errPxPitch) < pxDz;
    var ctl = opts.ctl || autoAim.ctl;
    var dt = (fin(dtMs) && dtMs > 0) ? dtMs : 16.6667;
    var dtSec = Math.max(0.004, dt / 1000);
    var kp = fin(opts.kp) ? opts.kp : AUTO_AIM_CTRL_KP;
    var kd = fin(opts.kd) ? opts.kd : AUTO_AIM_CTRL_KD;
    var ki = fin(opts.ki) ? opts.ki : AUTO_AIM_CTRL_KI;
    var ctrlScale = fin(opts.ctrlScale) ? opts.ctrlScale : (fin(autoAim.ctrlScale) ? autoAim.ctrlScale : 1);
    if (deadYaw || (ctl.lastErrYawDeg !== 0 && errYawDeg * ctl.lastErrYawDeg < 0)) ctl.intYawDeg = 0;
    else ctl.intYawDeg = clamp((ctl.intYawDeg || 0) + errYawDeg * dtSec, -AUTO_AIM_CTRL_INT_CLAMP_DEG, AUTO_AIM_CTRL_INT_CLAMP_DEG);
    if (deadPitch || (ctl.lastErrPitchDeg !== 0 && errPitchDeg * ctl.lastErrPitchDeg < 0)) ctl.intPitchDeg = 0;
    else ctl.intPitchDeg = clamp((ctl.intPitchDeg || 0) + errPitchDeg * dtSec, -AUTO_AIM_CTRL_INT_CLAMP_DEG, AUTO_AIM_CTRL_INT_CLAMP_DEG);
    var camYaw = fin(camStepYawDeg) ? camStepYawDeg : 0;
    var camPitch = fin(camStepPitchDeg) ? camStepPitchDeg : 0;
    var maxAng = clamp(fin(opts.maxAngularStepDeg) ? opts.maxAngularStepDeg : cfg.autoAimMaxAngularStepDeg, 0.2, 5);
    var boost = clamp(fin(opts.zeroBoost) ? opts.zeroBoost : (1 + Math.min(0.5, Math.max(0, autoAim.zeroResponseTicks || 0) * 0.08)), 1, 1.6);
    // Absolute per-tick caps: zero-response boost may accelerate small-error response up to the cap, but it can
    // NEVER push angular movement beyond autoAimMaxAngularStepDeg or pixel movement beyond autoAimMaxStepPx.
    var effMaxAng = maxAng;
    var uYawDeg = deadYaw ? 0 : (kp * errYawDeg - kd * camYaw + ki * ctl.intYawDeg) * ctrlScale * boost;
    var uPitchDeg = deadPitch ? 0 : (kp * errPitchDeg - kd * camPitch + ki * ctl.intPitchDeg) * ctrlScale * boost;
    var satYaw = Math.abs(uYawDeg) > effMaxAng, satPitch = Math.abs(uPitchDeg) > effMaxAng;
    var cmdYawDeg = clamp(uYawDeg, -effMaxAng, effMaxAng);
    var cmdPitchDeg = clamp(uPitchDeg, -effMaxAng, effMaxAng);
    var dxPx = gYdeg !== 0 ? cmdYawDeg / gYdeg : 0;
    var dyPx = gPdeg !== 0 ? cmdPitchDeg / gPdeg : 0;
    var maxPx = fin(opts.maxStepPx) ? opts.maxStepPx : cfg.autoAimMaxStepPx;
    var clampedX = Math.abs(dxPx) > maxPx, clampedY = Math.abs(dyPx) > maxPx;
    dxPx = clamp(dxPx, -maxPx, maxPx); dyPx = clamp(dyPx, -maxPx, maxPx);
    var moveMag = Math.sqrt(dxPx * dxPx + dyPx * dyPx);
    var clampedMag = moveMag > maxPx + 1e-9;
    if (clampedMag) { var magScale = maxPx / moveMag; dxPx *= magScale; dyPx *= magScale; }
    var finalMagPx = Math.sqrt(dxPx * dxPx + dyPx * dyPx);
    var outYawDeg = dxPx * gYdeg, outPitchDeg = dyPx * gPdeg;
    ctl.lastErrYawDeg = errYawDeg; ctl.lastErrPitchDeg = errPitchDeg;
    ctl.lastErrYawPx = errPxYaw; ctl.lastErrPitchPx = errPxPitch;
    ctl.lastCmdPx = [dxPx, dyPx]; ctl.steps++; ctl.lastAt = Date.now();
    ctl.intYawPx = gYdeg !== 0 ? ctl.intYawDeg / gYdeg : 0;
    ctl.intPitchPx = gPdeg !== 0 ? ctl.intPitchDeg / gPdeg : 0;
    if (satYaw || clampedX || clampedMag) ctl.intYawDeg *= 0.5;
    if (satPitch || clampedY || clampedMag) ctl.intPitchDeg *= 0.5;
    return {
        dxPx: dxPx, dyPx: dyPx, cmdYawDeg: cmdYawDeg, cmdPitchDeg: cmdPitchDeg, outYawDeg: outYawDeg, outPitchDeg: outPitchDeg,
        rawCmdYawDeg: uYawDeg, rawCmdPitchDeg: uPitchDeg,
        errYawDeg: errYawDeg, errPitchDeg: errPitchDeg, errPxYaw: errPxYaw, errPxPitch: errPxPitch,
        deadYaw: deadYaw, deadPitch: deadPitch, inDeadzone: deadYaw && deadPitch,
        saturated: satYaw || satPitch, clampedX: clampedX, clampedY: clampedY, clampedMag: clampedMag,
        maxStepPx: maxPx, moveMagPx: Math.round(finalMagPx * 1000) / 1000,
        camStepYawDeg: camYaw, camStepPitchDeg: camPitch, maxAngularStepDeg: effMaxAng, baseMaxAngularStepDeg: maxAng,
        zeroBoost: boost, ctrlScale: ctrlScale, kp: kp, kd: kd, ki: ki,
        sensPct: sens, activeKey: autoAim.activeKey, bucket: bucketKey, scaleYaw: syS, scalePitch: spS,
        gYaw: gY, gPitch: gP, gYawDegPerPt: gYdeg, gPitchDegPerPt: gPdeg,
        deadzonePt: pxDz, angleDeadzoneDeg: angDz, ctl: ctl
    };
}
function autoAimControlPlan(errYawDeg, errPitchDeg, dtMs, opts) {
    opts = opts || {};
    var cy = fin(opts.camStepYawDeg) ? opts.camStepYawDeg : (fin(opts.camStepYaw) ? opts.camStepYaw : 0);
    var cp = fin(opts.camStepPitchDeg) ? opts.camStepPitchDeg : (fin(opts.camStepPitch) ? opts.camStepPitch : 0);
    return autoAimControlStep(errYawDeg, errPitchDeg, cy, cp, dtMs, opts);
}

// ---- Target selection (pure; shared by AutoAim and tests) ----
function autoAimPickTarget(cands, opts) {
    opts = opts || {};
    var cx = fin(opts.centerX) ? opts.centerX : 0, cy = fin(opts.centerY) ? opts.centerY : 0;
    var radius = fin(opts.radius) ? opts.radius : 140;
    var includeBots = opts.includeBots !== false;
    var includeDowned = !!opts.includeDowned;
    var visibleCheckEnabled = opts.visibleCheck !== false;
    var currentId = (opts.currentTargetId !== undefined && opts.currentTargetId !== null) ? String(opts.currentTargetId) : '';
    var excludeId = opts.excludeTargetId ? String(opts.excludeTargetId) : '';
    var stickyPx = fin(opts.stickyPx) ? Math.max(0, opts.stickyPx) : 0;
    var counts = { valid: 0, visible: 0, hidden: 0, unknown: 0, excludedDead: 0, excludedDowned: 0, excludedTeam: 0, excludedBot: 0, excludedManual: 0, outside: 0, entities: 0 };
    var currentReason = '', currentSeen = false;
    var prepared = [], systemAvailable = (opts.visibleSystemAvailable === true) || aimVisibilitySystemGlobal();
    for (var i = 0; i < (cands ? cands.length : 0); i++) {
        var c = cands[i];
        if (!c) continue;
        counts.entities++;
        var rec = c.rec || c;
        var cid = String(c.id !== undefined ? c.id : (rec.id !== undefined ? rec.id : ''));
        if (c.isSelf === true || c.self === true || rec.isSelf === true) continue;
        if (cid && cid === excludeId) { counts.excludedManual++; if (cid === currentId) currentReason = 'manual'; continue; }
        if (c.isTeammate === true || c.kind === 'team' || rec.isTeammate === true || rec.kind === 'team') { counts.excludedTeam++; if (cid === currentId) currentReason = 'lost'; continue; }
        var isBot = c.isBot === true || c.kind === 'bot' || rec.isBot === true;
        if (isBot && !includeBots) { counts.excludedBot++; if (cid === currentId) currentReason = 'lost'; continue; }
        if (aimEntityDead(rec) || c.dead === true) { counts.excludedDead++; if (cid === currentId) currentReason = 'dead'; continue; }
        if (!includeDowned && (aimEntityDowned(rec) || c.downed === true)) { counts.excludedDowned++; if (cid === currentId) currentReason = 'downed'; continue; }
        var p = c.aimPoint || c.screen || c.point;
        if (!p || !fin(p.x) || !fin(p.y)) { if (cid === currentId) currentReason = 'lost'; continue; }
        var dist = Math.sqrt((p.x - cx) * (p.x - cx) + (p.y - cy) * (p.y - cy));
        if (!(dist <= radius + 1e-6)) { counts.outside++; if (cid === currentId) currentReason = 'out_of_circle'; continue; }
        var vis;
        if (c.visible !== undefined) vis = { available: true, visible: !!c.visible, source: 'candidate' };
        else if (c.vis !== undefined) vis = aimEntityVisible({ vis: c.vis });
        else vis = aimEntityVisible(rec);
        if (vis && vis.available) systemAvailable = true;
        if (cid === currentId) currentSeen = true;
        prepared.push({ c: c, rec: rec, id: cid, dist: dist, vis: vis, isBot: isBot });
    }
    var visibleCheckActive = visibleCheckEnabled && systemAvailable;
    var pool = [];
    for (var j = 0; j < prepared.length; j++) {
        var it = prepared[j];
        if (visibleCheckActive) {
            if (it.vis && it.vis.available && it.vis.visible === true) { counts.visible++; pool.push(it); }
            else if (it.vis && it.vis.available && it.vis.visible === false) { counts.hidden++; if (it.id === currentId) currentReason = 'invisible'; }
            else { counts.unknown++; if (it.id === currentId) currentReason = 'invisible'; }
        } else pool.push(it);
    }
    counts.valid = prepared.length;
    pool.sort(function (a, b) {
        if (Math.abs(a.dist - b.dist) > 0.01) return a.dist - b.dist;
        var ad = fin(a.c.depth) ? a.c.depth : 1e9, bd = fin(b.c.depth) ? b.c.depth : 1e9;
        if (ad !== bd) return ad - bd;
        var ae = fin(a.c.dist) ? a.c.dist : 1e9, be = fin(b.c.dist) ? b.c.dist : 1e9;
        if (ae !== be) return ae - be;
        return String(a.c.id || a.rec.id || '').localeCompare(String(b.c.id || b.rec.id || ''));
    });
    var nearest = pool.length ? pool[0] : null;
    var currentIt = null;
    if (currentId) { for (var q = 0; q < pool.length; q++) if (pool[q].id === currentId) { currentIt = pool[q]; break; } }
    var target = nearest, switchReason = 'initial', stickyHeld = false;
    if (currentId) {
        if (currentIt && currentIt === nearest) { target = currentIt; switchReason = 'current_nearest'; }
        else if (currentIt) {
            if (stickyPx > 0 && nearest && nearest.dist > currentIt.dist - stickyPx + 1e-9) {
                target = currentIt; switchReason = 'sticky_hold'; stickyHeld = true;
            } else {
                target = nearest; switchReason = 'closer_center';
            }
        } else {
            target = nearest; switchReason = currentReason || (currentSeen ? 'current_invalid' : 'lost');
        }
    } else if (!nearest) switchReason = 'none';
    return {
        target: target, counts: counts, visibleCheckActive: visibleCheckActive,
        visibleSystemAvailable: systemAvailable, centerX: cx, centerY: cy, radius: radius,
        switchReason: switchReason, stickyHeld: stickyHeld, currentId: currentId,
        nearestId: nearest ? nearest.id : '', targetId: target ? target.id : ''
    };
}

// ---- Engine/candidates/control/status ----
function autoAimAimWorld(rec, now) {
    var baseW = (rec.predActive && rec.predWorld) ? rec.predWorld : rec.world;
    if (!baseW || !fin(baseW[0]) || !fin(baseW[1]) || !fin(baseW[2])) return null;
    var up = [0, 1, 0];
    if (rec.rot && rec.rot.length >= 9) {
        var ux = rec.rot[3], uy = rec.rot[4], uz = rec.rot[5];
        if (fin(ux) && fin(uy) && fin(uz)) {
            var n = Math.sqrt(ux * ux + uy * uy + uz * uz);
            if (n > 1e-6) up = [ux / n, uy / n, uz / n];
        }
    }
    var part = (cfg.autoAimTargetPoint === 'body') ? 'body' : 'head';
    if (part === 'body') {
        if (rec.headLocal && rec.rot && fin(rec.headLocal[0]) && fin(rec.headLocal[1]) && fin(rec.headLocal[2])) {
            var ly = clamp(rec.headLocal[1] * 0.62, 0.7, 1.4);
            return { world: boneWorld(rec.rot, baseW, [rec.headLocal[0] * 0.35, ly, rec.headLocal[2] * 0.35]), part: 'body' };
        }
        return { world: [baseW[0] + up[0] * 1.05, baseW[1] + up[1] * 1.05, baseW[2] + up[2] * 1.05], part: 'body' };
    }
    if (rec.headLocal && rec.rot && fin(rec.headLocal[0]) && fin(rec.headLocal[1]) && fin(rec.headLocal[2]) &&
        fin(rec.rot[0]) && fin(rec.rot[4]) && fin(rec.rot[8])) {
        var hw = boneWorld(rec.rot, baseW, rec.headLocal);
        if (fin(hw[0]) && fin(hw[1]) && fin(hw[2])) return { world: hw, part: 'head' };
    }
    return { world: [baseW[0] + up[0] * 1.65, baseW[1] + up[1] * 1.65, baseW[2] + up[2] * 1.65], part: 'head' };
}
function autoAimBuildCandidates(now, LW, LH, centerX, centerY) {
    var out = [], radius = cfg.autoAimRadius;
    entityCache.forEach(function (rec) {
        // P0 control reads ONLY the last atomically committed record snapshot: background slices may be mid-update
        // on the working record, but the published snapshot stays consistent (previous valid data keeps AutoAim going).
        var s = rec && rec.snap;
        if (!s || s.isSelf || !s.resolved || !s.modelResolved || !s.hasWorld || !s.world) return;
        if (!s.lastSeen || now - s.lastSeen > 1200) return;
        if (s.isTeammate === true) return;
        if (s.isBot && !cfg.autoAimIncludeBots) {
            out.push({ rec: s, id: s.id, type: s.typeName, isBot: true, isTeammate: false, kind: 'bot', aimPoint: null });
            return;
        }
        var aw = autoAimAimWorld(s, now);
        if (!aw) return;
        var pr = w2s(aw.world[0], aw.world[1], aw.world[2]);
        if (!pr || !pr.inFront || !fin(pr.u) || !fin(pr.v)) return;
        var px = pr.u * LW, py = pr.v * LH;
        var dist = Math.sqrt((px - centerX) * (px - centerX) + (py - centerY) * (py - centerY));
        // Property/health reads for in-circle or dead/dying candidates are done by P2 props / P1 aim_refresh.
        out.push({
            rec: s, id: s.id, type: s.typeName, isBot: !!s.isBot, isTeammate: !!s.isTeammate, isSelf: !!s.isSelf,
            kind: s.isBot ? 'bot' : (s.isTeammate ? 'team' : 'enemy'),
            aimPoint: { x: px, y: py }, baseAimWorld: aw.world, aimWorld: aw.world, part: aw.part, depth: pr.depth, dist: rec.dist,
            predActive: !!s.predActive, predWorldUsed: !!(s.predActive && s.predWorld && s.world),
            worldSource: (s.predActive && s.predWorld && s.world) ? 'predWorld' : 'world'
        });
    });
    return out;
}
function autoAimRawError(world) {
    if (!cam.valid || cam.flag430 === 1 || !world) return null;
    var m = cam.m;
    var fx = -m[2], fy = -m[5], fz = -m[8];
    var fn = Math.sqrt(fx * fx + fy * fy + fz * fz);
    if (!(fn > 1e-9)) return null;
    fx /= fn; fy /= fn; fz /= fn;
    var tx = world[0] - cam.ox, ty = world[1] - cam.oy, tz = world[2] - cam.oz;
    var tn = Math.sqrt(tx * tx + ty * ty + tz * tz);
    if (!(tn > 1e-6)) return null;
    tx /= tn; ty /= tn; tz /= tn;
    var errYaw = (Math.atan2(tx, tz) - Math.atan2(fx, fz)) * 180 / Math.PI;
    while (errYaw > 180) errYaw -= 360;
    while (errYaw < -180) errYaw += 360;
    var errPitch = (Math.asin(clamp(ty, -1, 1)) - Math.asin(clamp(fy, -1, 1))) * 180 / Math.PI;
    return { errYawDeg: errYaw, errPitchDeg: errPitch, targetDist: tn };
}
function autoAimTouchCall(method, args) {
    var __t0 = Date.now();
    try {
        if (typeof touch === 'undefined' || !touch || typeof touch[method] !== 'function') return { ok: false, error: 'touch.' + method + ' unavailable' };
        // AutoAim must never issue a cancel-all: touch.cancel({}) / {all:true} would cancel other fingers
        // (including physical/other synthetic fingers). Only the reserved AutoAim finger id is allowed.
        if (method === 'cancel') {
            var copts = (args && args[0]) ? args[0] : null;
            if (!copts || copts.id === undefined || copts.id === null || copts.id !== autoAim.fingerId || copts.all === true) {
                return { ok: false, error: 'AutoAim cancel is restricted to its reserved finger id (cancel-all disabled)' };
            }
        }
        var r = touch[method].apply(touch, args || []);
        // Native touch bridge timing (P0 critical path): exposes slow native/IOHID dispatch in status/diagnostics.
        var __ms = Math.max(0, Date.now() - __t0);
        autoAim.touchCallCount = (autoAim.touchCallCount || 0) + 1;
        autoAim.touchCallLastMs = __ms;
        autoAim.touchCallTotalMs = (autoAim.touchCallTotalMs || 0) + __ms;
        if (__ms > (autoAim.touchCallMaxMs || 0)) autoAim.touchCallMaxMs = __ms;
        return (r && typeof r === 'object') ? r : { ok: false, error: 'touch.' + method + ' returned no result' };
    } catch (e) { return { ok: false, error: String(e) }; }
}
function autoAimReleaseTouch(reason) {
    if (!autoAim.touchDown) { autoAim.lastReleaseReason = reason || autoAim.lastReleaseReason; autoAim.ctl.intYawPx = 0; autoAim.ctl.intPitchPx = 0; return true; }
    var nowRel = Date.now();
    if (autoAim.touchDownAt) autoAim.lastContinuousMs = Math.max(0, nowRel - autoAim.touchDownAt);
    var upX = autoAim.curX, upY = autoAim.curY, fid = autoAim.fingerId;
    var r = autoAimTouchCall('up', [upX, upY, { id: fid }]);
    autoAim.lastUpAt = nowRel; autoAim.lastUpOk = !!(r && r.ok);
    var ok = !!(r && r.ok);
    if (!ok) {
        autoAim.failures++; autoAim.lastError = 'touch.up: ' + ((r && r.error) || 'failed');
        // Retry only the reserved finger 6 with an id-scoped cancel. Never cancel-all ({}) because that
        // could affect physical/other synthetic fingers; if even this fails, mark released locally and
        // let native owner/cleanup handle any residual synthetic finger after the cooldown.
        var c = autoAimTouchCall('cancel', [{ id: fid }]);
        autoAim.lastCancelAt = Date.now(); autoAim.lastCancelOk = !!(c && c.ok);
        if (!(c && c.ok)) {
            autoAim.failures++; autoAim.lastError += ' / touch.cancel: ' + ((c && c.error) || 'failed');
            autoAim.nextTouchTryAt = Math.max(autoAim.nextTouchTryAt || 0, Date.now() + 300);
        }
    }
    autoAim.touchDown = false; autoAim.ups++; autoAim.lastReleaseReason = reason || ''; autoAim.releaseCount++;
    autoAim.curX = autoAim.baseX; autoAim.curY = autoAim.baseY; autoAim.offX = 0; autoAim.offY = 0;
    autoAim.ctl.intYawPx = 0; autoAim.ctl.intPitchPx = 0; autoAim.calAcc = null; autoAim.touchDownAt = 0;
    autoAim.noTargetSince = 0;
    return ok;
}
function autoAimSafeRectPx(LW, LH) {
    return {
        xMin: LW * AUTO_AIM_SAFE_RECT.xMin, xMax: LW * AUTO_AIM_SAFE_RECT.xMax,
        yMin: LH * AUTO_AIM_SAFE_RECT.yMin, yMax: LH * AUTO_AIM_SAFE_RECT.yMax,
        xMinFrac: AUTO_AIM_SAFE_RECT.xMin, xMaxFrac: AUTO_AIM_SAFE_RECT.xMax,
        yMinFrac: AUTO_AIM_SAFE_RECT.yMin, yMaxFrac: AUTO_AIM_SAFE_RECT.yMax
    };
}
function autoAimBasePoint(LW, LH) {
    var sr = autoAimSafeRectPx(LW, LH);
    return { x: clamp(cfg.autoAimDragX * LW, sr.xMin, sr.xMax), y: clamp(cfg.autoAimDragY * LH, sr.yMin, sr.yMax) };
}
function autoAimDragBounds(baseX, baseY, LW, LH, maxDrag) {
    var sr = autoAimSafeRectPx(LW, LH);
    var md = clamp(fin(maxDrag) ? maxDrag : cfg.autoAimMaxDragPt, 20, 160);
    return {
        baseX: baseX, baseY: baseY, maxDragPt: md,
        xMin: Math.max(sr.xMin, baseX - md), xMax: Math.min(sr.xMax, baseX + md),
        yMin: Math.max(sr.yMin, baseY - md), yMax: Math.min(sr.yMax, baseY + md),
        safeRect: sr
    };
}
function autoAimCfgKey(LW, LH) {
    return cfg.autoAimDragX + ',' + cfg.autoAimDragY + ',' + cfg.autoAimMaxDragPt + ',' + LW + ',' + LH;
}
function autoAimBeginTouch(now, LW, LH) {
    var bp = autoAimBasePoint(LW, LH);
    var bx = bp.x, by = bp.y;
    autoAim.baseX = bx; autoAim.baseY = by; autoAim.curX = bx; autoAim.curY = by; autoAim.offX = 0; autoAim.offY = 0;
    var r = autoAimTouchCall('down', [bx, by, { id: autoAim.fingerId }]);
    if (!(r && r.ok)) {
        autoAim.failures++; autoAim.lastError = 'touch.down: ' + ((r && r.error) || 'failed');
        autoAim.touchDown = false; return false;
    }
    autoAim.touchDown = true; autoAim.touchApi = (typeof r.api === 'string' && r.api) ? r.api : ''; autoAim.downs++;
    autoAim.touchDownAt = now; autoAim.lastMoveAt = now; autoAim.ctl.intYawPx = 0; autoAim.ctl.intPitchPx = 0;
    autoAim.calAcc = null; autoAim.lastError = ''; autoAim.baseCfg = autoAimCfgKey(LW, LH);
    autoAim.lastMovePx = [0, 0];
    autoAim.noTargetSince = 0;
    autoAim.lastDown = { at: now, x: bx, y: by, baseX: bx, baseY: by, firstMoveAt: 0, movePx: [0, 0], expectedDeg: { yaw: 0, pitch: 0 }, measuredDeg: { yaw: 0, pitch: 0 }, anomaly: null, reason: '' };
    return true;
}
// Safe recenter: up at the current position, then down again at the central base (offsets reset to 0). Used when
// the next move would leave ±autoAimMaxDragPt or the central safe rectangle. If up fails, release/cancel to keep
// zero residual fingers and retry after the backoff instead of re-downing over an unreleased touch.
function autoAimRecenterTouch(now, LW, LH, reason) {
    if (!autoAim.touchDown) return false;
    var oldContinuous = autoAim.touchDownAt ? Math.max(0, now - autoAim.touchDownAt) : 0;
    var upr = autoAimTouchCall('up', [autoAim.curX, autoAim.curY, { id: autoAim.fingerId }]);
    autoAim.lastUpAt = now; autoAim.lastUpOk = !!(upr && upr.ok);
    if (!(upr && upr.ok)) {
        autoAim.failures++; autoAim.lastError = 'recenter up: ' + ((upr && upr.error) || 'failed');
        autoAimReleaseTouch('recenter-up-failed');
        autoAim.nextTouchTryAt = now + 300;
        return false;
    }
    autoAim.ups++; autoAim.releaseCount++; autoAim.lastContinuousMs = oldContinuous; autoAim.touchDown = false; autoAim.noTargetSince = 0;
    var bp = autoAimBasePoint(LW, LH);
    autoAim.baseX = bp.x; autoAim.baseY = bp.y; autoAim.curX = bp.x; autoAim.curY = bp.y; autoAim.offX = 0; autoAim.offY = 0;
    autoAim.ctl.intYawPx = 0; autoAim.ctl.intPitchPx = 0; autoAim.calAcc = null;
    var r = autoAimTouchCall('down', [bp.x, bp.y, { id: autoAim.fingerId }]);
    if (!(r && r.ok)) {
        autoAim.failures++; autoAim.lastError = 'recenter down: ' + ((r && r.error) || 'failed');
        autoAim.touchDown = false; autoAim.nextTouchTryAt = now + 300;
        return false;
    }
    autoAim.touchDown = true; autoAim.downs++; autoAim.recenters++; autoAim.touchDownAt = now; autoAim.lastMoveAt = now;
    autoAim.touchApi = (typeof r.api === 'string' && r.api) ? r.api : autoAim.touchApi;
    autoAim.lastReleaseReason = reason || 'recenter'; autoAim.lastRecenterAt = now;
    autoAim.baseCfg = autoAimCfgKey(LW, LH); autoAim.lastError = '';
    autoAim.lastMovePx = [0, 0];
    autoAim.lastDown = { at: now, x: bp.x, y: bp.y, baseX: bp.x, baseY: bp.y, firstMoveAt: 0, movePx: [0, 0], expectedDeg: { yaw: 0, pitch: 0 }, measuredDeg: { yaw: 0, pitch: 0 }, anomaly: null, reason: '' };
    return true;
}
function autoAimEvaluateCalAcc(now) {
    var acc = autoAim.calAcc;
    if (!acc) return;
    if (!cam.valid || cam.flag430 === 1) { autoAim.calAcc = null; return; }
    var elapsed = now - acc.t0;
    if (elapsed < 110) return;
    var rv = autoAimCamDelta(acc.m0, cam.m);
    var dYawDeg = rv[1] * 180 / Math.PI, dPitchDeg = rv[0] * 180 / Math.PI;
    var aDx = Math.abs(acc.dx), aDy = Math.abs(acc.dy);
    if (aDx + aDy <= 0.01) { autoAim.calAcc = null; return; }
    var noAngle = Math.abs(dYawDeg) < 0.02 && Math.abs(dPitchDeg) < 0.02;
    // Wait for the camera to react to the accumulated moves; only judge at the end of a ~140-220 ms window so
    // touch acceleration/smoothing latency does not produce a false low-gain sample.
    var enough = (aDx >= 4 || aDy >= 4 || elapsed >= AUTO_AIM_CAL_WINDOW_MS + 60);
    if (!enough) return;
    if (noAngle) {
        if (elapsed < AUTO_AIM_CAL_WINDOW_MS + 80) return;
        // Long window with zero camera response: record one zero-response diagnostic and start a new window.
        if (aDx >= aDy && aDx >= 2) autoAimCalSample(acc.dx, 0, 0, 0, { axis: 'yaw', bucket: acc.bucket, sensPct: acc.sensPct, now: now });
        else if (aDy >= 2) autoAimCalSample(0, acc.dy, 0, 0, { axis: 'pitch', bucket: acc.bucket, sensPct: acc.sensPct, now: now });
        autoAim.calAcc = null;
        return;
    }
    var updated = false;
    if (aDx >= 3 && Math.abs(dYawDeg) >= AUTO_AIM_CAL_MIN_ANGLE_DEG) {
        var r = autoAimCalSample(acc.dx, 0, dYawDeg, 0, { axis: 'yaw', bucket: acc.bucket, sensPct: acc.sensPct, now: now, allowCrossAxis: true });
        updated = updated || !!(r && r.accepted);
    }
    if (aDy >= 3 && Math.abs(dPitchDeg) >= AUTO_AIM_CAL_MIN_ANGLE_DEG) {
        var r2 = autoAimCalSample(0, acc.dy, 0, dPitchDeg, { axis: 'pitch', bucket: acc.bucket, sensPct: acc.sensPct, now: now, allowCrossAxis: true });
        updated = updated || !!(r2 && r2.accepted);
    }
    if (updated) {
        autoAim.lastGainUpdateAt = now; autoAim.gainUpdateCount++;
        autoAim.calibAcceptedCount = autoAim.cal.samples;
    }
    autoAim.calAcc = null;
}
function autoAimUpdateAdsFlags(now) {
    if (!cam.valid || !camPtr) return;
    if (now - (autoAim.lastAdsFlagAt || 0) < 2000) return;
    autoAim.lastAdsFlagAt = now;
    try { autoAim.f464 = f32v(camPtr + 0x464); autoAim.f468 = u8(camPtr + 0x468); } catch (e) {}
}
function updateAutoAim(now) {
    autoAim.touchBridgeAvailable = !!(typeof touch !== 'undefined' && touch && typeof touch.down === 'function' && typeof touch.move === 'function' && typeof touch.up === 'function');
    var f = (cam.valid && cam.flag430 !== 1) ? cam.fov : 0;
    autoAim.fov = f;
    if (f > 5 && f < 179) { if (!autoAim.hipFov || f > autoAim.hipFov + 0.05) autoAim.hipFov = f; }
    var ads = autoAim.hipFov > 0 && f > 0 && (autoAim.hipFov - f) > AUTO_AIM_ADS_FOV_DROP_DEG;
    autoAim.ads = ads;
    var si = autoAimSightForState(ads, f);
    autoAim.sight = si.sight; autoAim.sightSource = si.source;
    var newAdsState = ads ? ('ads:' + si.sight) : 'hip';
    var fovChanged = false;
    if (autoAim.lastFov && f && Math.abs(f - autoAim.lastFov) > 0.75) {
        fovChanged = true; autoAim.fovChangeCount++;
        autoAim.fovSettleUntil = now + AUTO_AIM_ADS_SETTLE_MS;
        autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.calAcc = null; autoAim.zeroResponseTicks = 0;
        if (cfg.autoAimPauseOnAds && autoAim.touchDown) { autoAimReleaseTouch('fov-change'); autoAim.skipControlTick = true; }
    }
    autoAim.lastFov = f;
    if (autoAim.adsState !== newAdsState) {
        fovChanged = true; autoAim.adsChangeCount++; autoAim.adsSince = now;
        autoAim.fovSettleUntil = now + AUTO_AIM_ADS_SETTLE_MS;
        autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.calAcc = null; autoAim.zeroResponseTicks = 0;
        if (cfg.autoAimPauseOnAds && autoAim.touchDown) { autoAimReleaseTouch('ads-change'); autoAim.skipControlTick = true; }
        autoAim.adsState = newAdsState;
    }
    autoAim.adsSettling = now < autoAim.fovSettleUntil;
    // LocalConfig/sensitivity/scheme reads are a P2 task (aim_config); P0 only applies the cached settings here.
    var ki = autoAimSelectKey();
    autoAim.activeKey = ki.key; autoAim.sensPct = ki.sens; autoAim.sensSource = ki.source;
    autoAimApplyGains();
    if (autoAim.lastSensKey && (autoAim.lastSensKey !== autoAim.activeKey || Math.abs((autoAim.lastSensPct || 0) - autoAim.sensPct) > 0.01)) {
        autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.calAcc = null;
        // ADS/site key switches change the sensitivity key as part of the FOV transition: keep the held touch and
        // resume after the short FOV settle (unless autoAimPauseOnAds asks for the legacy release-on-ADS behavior).
        if (!fovChanged) {
            autoAim.fovSettleUntil = now + AUTO_AIM_ADS_SETTLE_MS;
            // Keep the same held touch when only the sensitivity key changes (firing/ADS/state switch) unless the
            // explicit legacy autoAimPauseOnAds option is ON; otherwise only the bucket/settle changes.
            if (cfg.autoAimPauseOnAds && autoAim.touchDown) { autoAimReleaseTouch('sensitivity-change'); autoAim.skipControlTick = true; }
        }
    }
    autoAim.lastSensKey = autoAim.activeKey; autoAim.lastSensPct = autoAim.sensPct;
    if (cam.valid && cam.flag430 !== 1) {
        if (autoAim.lastCamM && autoAim.lastCamAt) {
            var dtc = Math.max(1, now - autoAim.lastCamAt);
            var rv = autoAimCamDelta(autoAim.lastCamM, cam.m);
            autoAim.camStep = {
                yawDeg: rv[1] * 180 / Math.PI, pitchDeg: rv[0] * 180 / Math.PI,
                angDeg: Math.sqrt(rv[0] * rv[0] + rv[1] * rv[1]) * 180 / Math.PI, dtMs: dtc, at: now
            };
        }
        autoAim.lastCamM = cam.m.slice(); autoAim.lastCamAt = now;
    } else { autoAim.camStep = null; autoAim.lastCamM = null; autoAim.lastCamAt = 0; }
    if (!cfg.autoAim && autoAim.touchDown) autoAimReleaseTouch('disabled');
    // ADS flag reads (cam+0x464/+0x468) are refreshed by the P2 aim_config task; P0 reads the cached values.
}
// AutoAim reticle style (drawing only; the aim loop, 8pt/1.5deg caps and finger-id6 handling are untouched):
// unlocked = soft dashed ring + small centre dot (searching), locked = solid stronger ring + larger filled centre
// dot in the lock colour. The ring keeps the caller's exact centre/radius/colour/lw so status/diagnostics agree.
function autoAimPushCircle(ops, cx, cy, r, color, lw) {
    if (!cfg.autoAim || !cfg.autoAimShowCircle) return;
    var locked = (color === cfg.autoAimLockColor) || ((lw || 0) >= 1.5);
    var ring = { t: 'circle', x: pad4(cx), y: pad4(cy), r: pad4(r), c: rgba(color, locked ? 0.92 : 0.58), lw: pad4(lw || 1.25) };
    if (!locked) ring.dash = [6, 4];
    ops.push(ring);
    ops.push({ t: 'circle', x: pad4(cx), y: pad4(cy), r: locked ? 2.6 : 1.6, c: rgba(color, locked ? 0.95 : 0.72), fill: true });
}
// Short Japanese state label for the ESP stats line (only added when AutoAim is ON). It makes pause reasons
// (UI open / engine waiting / touch unavailable / ...) visible without reading autoAimStatus diagnostics.
function autoAimStatusLabel() {
    if (!cfg.autoAim) return '';
    if (!autoAim.paused) return autoAim.locked ? 'ロック中' : '待機';
    var r = autoAim.pauseReason || '';
    if (r === 'ui_open') return '休止(UI表示中)';
    if (r === 'engine_not_ready' || r === 'engine-not-ready') return '休止(エンジン待ち)';
    if (r === 'camera_invalid') return '休止(カメラ待ち)';
    if (r === 'touch_unavailable' || r === 'touch_failed') return '休止(タッチ不可)';
    if (r === 'touch_backoff') return '休止(再試行待ち)';
    if (r === 'no_progress') return '休止(応答なし)';
    if (r === 'ads_settling') return 'ADS待機';
    if (r === 'user_override') return '操作中';
    if (r === 'no_target_grace') return 'ターゲット待ち';
    if (r === 'manual_clear') return 'クリア';
    if (r === 'settled') return autoAim.locked ? 'ロック中' : '待機';
    if (r === 'disabled') return 'OFF';
    return '待機';
}
// Locked target emphasis: a small ring + centre dot on the (lead-corrected) aim point, in autoAimLockColor.
function autoAimLockMarkerOps(ops, x, y, color, alpha) {
    if (!ops || !fin(x) || !fin(y)) return false;
    var col = color || cfg.autoAimLockColor || '#FFD60A';
    var a = fin(alpha) ? alpha : 0.95;
    ops.push({ t: 'circle', x: pad4(x), y: pad4(y), r: 9, c: rgba(col, a), lw: 1.5 });
    ops.push({ t: 'circle', x: pad4(x), y: pad4(y), r: 1.6, c: rgba(col, a), lw: 0, fill: true });
    return true;
}
function autoAimTargetMarkerPoint(chosen, lead, LW, LH) {
    if (lead && lead.aimWorld && cam.valid) {
        var pr = w2s(lead.aimWorld[0], lead.aimWorld[1], lead.aimWorld[2]);
        if (pr && pr.inFront && fin(pr.u) && fin(pr.v)) return { x: pr.u * LW, y: pr.v * LH };
    }
    var ap = chosen && chosen.c && chosen.c.aimPoint;
    if (ap && fin(ap.x) && fin(ap.y)) return { x: ap.x, y: ap.y };
    return null;
}
function autoAimDrawCircleOnly(now, ops, LW, LH) {
    autoAim.circle.x = LW / 2; autoAim.circle.y = LH / 2; autoAim.circle.r = cfg.autoAimRadius;
    autoAim.circle.show = !!(cfg.autoAim && cfg.autoAimShowCircle);
    autoAim.circle.color = cfg.autoAimColor; autoAim.circle.lockedColor = cfg.autoAimLockColor;
    if (autoAim.touchDown) autoAimReleaseTouch('demo');
    autoAim.target = null; autoAim.targetId = ''; autoAim.targetVisible = null; autoAim.locked = false;
    autoAim.counts = { valid: 0, visible: 0, hidden: 0, unknown: 0, excludedDead: 0, excludedDowned: 0, excludedTeam: 0, excludedBot: 0, outside: 0, entities: 0 };
    if (cfg.autoAimShowCircle) autoAimPushCircle(ops, LW / 2, LH / 2, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
}
function autoAimCompactPhysicalDetect(d) {
    if (!d || typeof d !== 'object') return null;
    var out = {
        source: String(d.source || 'none'), active: !!d.active,
        touchCount: fin(d.touchCount) ? d.touchCount : 0,
        lastActivityAt: fin(d.lastActivityAt) ? d.lastActivityAt : 0,
        error: String(d.error || '')
    };
    try {
        if (d.hidMonitor && typeof d.hidMonitor === 'object') {
            var hm = d.hidMonitor;
            out.hidMonitor = {
                events: fin(hm.events) ? hm.events : 0, digitizerEvents: fin(hm.digitizerEvents) ? hm.digitizerEvents : 0,
                fingerEvents: fin(hm.fingerEvents) ? hm.fingerEvents : 0, adds: fin(hm.adds) ? hm.adds : 0,
                removes: fin(hm.removes) ? hm.removes : 0, updates: fin(hm.updates) ? hm.updates : 0,
                lastEventAt: fin(hm.lastEventAt) ? hm.lastEventAt : 0, error: String(hm.error || '')
            };
        }
        if (d.enqueueHook && typeof d.enqueueHook === 'object') {
            var eq = d.enqueueHook;
            out.enqueueHook = {
                events: fin(eq.events) ? eq.events : 0, digitizerEvents: fin(eq.digitizerEvents) ? eq.digitizerEvents : 0,
                fingerEvents: fin(eq.fingerEvents) ? eq.fingerEvents : 0, error: String(eq.error || '')
            };
        }
        if (d.tracker && typeof d.tracker === 'object') {
            out.tracker = {
                count: fin(d.tracker.count) ? d.tracker.count : 0, adds: fin(d.tracker.adds) ? d.tracker.adds : 0,
                removes: fin(d.tracker.removes) ? d.tracker.removes : 0
            };
        }
    } catch (eC) {}
    return out;
}
// Rich physical-touch diagnostic snapshot (native touch bridge): P1 task (100 ms throttle). Not needed for the
// per-tick active flag (autoAimPhysicalActive calls the cheap touch.physicalActive() getter in P0).
function autoAimPhysicalStatusProbe(now) {
    try {
        if (typeof touch === 'undefined' || !touch) return;
        if (now - (autoAim.physStatusAt || 0) < 100) return;
        autoAim.physStatusAt = now;
        var st = null;
        try {
            if (typeof touch.physicalStatus === 'function') st = touch.physicalStatus();
            else if (typeof touch.status === 'function') st = touch.status();
        } catch (eS) { st = null; }
        if (st && typeof st === 'object') {
            if (typeof st.physicalActive === 'boolean') { autoAim.physStatusActive = st.physicalActive; autoAim.physStatusValueAt = now; }
            else if (st.physical && typeof st.physical.active === 'boolean') { autoAim.physStatusActive = st.physical.active; autoAim.physStatusValueAt = now; }
            else if (st.active === true) { autoAim.physStatusActive = true; autoAim.physStatusValueAt = now; }
            autoAim.physicalTouchCount = fin(st.physicalTouchCount) ? st.physicalTouchCount : (st.physicalFingers && st.physicalFingers.length ? st.physicalFingers.length : 0);
            autoAim.physicalFingerIds = Array.isArray(st.physicalFingerIds) ? st.physicalFingerIds.slice() : [];
            var det = autoAimCompactPhysicalDetect(st.physicalDetect);
            if (det) {
                autoAim.physicalDetect = det;
                autoAim.physicalSource = det.source || (autoAim.physicalFingerIds.length ? 'touch_status' : 'none');
            }
        }
    } catch (e) {}
}
function autoAimPhysicalActive(now) {
    var active = false;
    try {
        var g = (typeof globalThis !== 'undefined') ? globalThis : null;
        var hasFast = false;
        if (typeof touch !== 'undefined' && touch) {
            if (typeof touch.physicalActive === 'function') {
                try {
                    var r = touch.physicalActive();
                    if (typeof r === 'boolean') { active = r; hasFast = true; }
                    else if (r && typeof r === 'object') {
                        if (typeof r.active === 'boolean') { active = r.active; hasFast = true; }
                        else if (typeof r.physicalActive === 'boolean') { active = r.physicalActive; hasFast = true; }
                    }
                } catch (eF) {}
            }
        }
        if (!hasFast && autoAim.physStatusValueAt && now - autoAim.physStatusValueAt < 350) active = !!autoAim.physStatusActive;
        if (g) {
            if (typeof g.autoAimPhysicalActive === 'function') { try { var gr = g.autoAimPhysicalActive(); if (gr === true || (gr && gr.active === true)) active = true; } catch (eG) {} }
            else if (g.autoAimPhysicalActive === true) active = true;
        }
    } catch (e) {}
    autoAim.physicalActive = active;
    if (active) autoAim.physicalLastActiveAt = now;
    return active;
}
// Pure anomaly check: compare measured raw-camera rotation (deg) with the rotation expected from the last synthetic
// move (lastMovePx * effective gain). Detects overshoot beyond expected, wrong direction, non-commanded axis movement
// and idle camera movement (physical drag while AutoAim is not driving). Lag (same direction, smaller rotation) is OK.
function autoAimOverrideAnomaly(measYawDeg, measPitchDeg, expYawDeg, expPitchDeg, dtMs, opts) {
    opts = opts || {};
    var dtScale = clamp((fin(dtMs) && dtMs > 0 ? dtMs : 16.7) / 16.7, 0.6, 2.5);
    var factor = fin(opts.overshootFactor) ? opts.overshootFactor : AUTO_AIM_OVERRIDE_OVERSHOOT_FACTOR;
    var add = fin(opts.overshootAddDeg) ? opts.overshootAddDeg : AUTO_AIM_OVERRIDE_OVERSHOOT_ADD_DEG;
    var wrong = fin(opts.wrongDirDeg) ? opts.wrongDirDeg : AUTO_AIM_OVERRIDE_WRONG_DIR_DEG;
    var nonCmd = fin(opts.nonCommandedDeg) ? opts.nonCommandedDeg : AUTO_AIM_OVERRIDE_NON_CMD_DEG;
    var idle = fin(opts.idleDeg) ? opts.idleDeg : AUTO_AIM_OVERRIDE_IDLE_DEG;
    var mY = fin(measYawDeg) ? measYawDeg : 0, mP = fin(measPitchDeg) ? measPitchDeg : 0;
    var eY = fin(expYawDeg) ? expYawDeg : 0, eP = fin(expPitchDeg) ? expPitchDeg : 0;
    var bothIdle = Math.abs(eY) < 0.03 && Math.abs(eP) < 0.03;
    function axis(name, m, e) {
        var aM = Math.abs(m), aE = Math.abs(e);
        if (aE < 0.03) {
            if (bothIdle) return aM > idle * dtScale ? name + '_idle' : '';
            return aM > nonCmd * dtScale ? name + '_non_commanded' : '';
        }
        if (m * e < 0 && aM > (wrong * dtScale + 0.08 * aE)) return name + '_wrong_direction';
        if (aM > aE * factor + add * dtScale) return name + '_overshoot';
        return '';
    }
    var rY = axis('yaw', mY, eY), rP = axis('pitch', mP, eP);
    return {
        trigger: !!(rY || rP), reason: rY || rP || '',
        expected: { yaw: Math.round(eY * 1000) / 1000, pitch: Math.round(eP * 1000) / 1000 },
        measured: { yaw: Math.round(mY * 1000) / 1000, pitch: Math.round(mP * 1000) / 1000 },
        residual: { yaw: Math.round((mY - eY) * 1000) / 1000, pitch: Math.round((mP - eP) * 1000) / 1000 },
        dtScale: Math.round(dtScale * 1000) / 1000
    };
}
function autoAimDetectUserOverride(now) {
    if (cfg.autoAimUserOverrideMs <= 0 || !autoAim.camStep) return false;
    if (autoAim.adsSettling || autoAim.skipControlTick) return false;
    if (now - (autoAim.lastOverrideAt || 0) < 450) return false;
    var mY = autoAim.camStep.yawDeg || 0, mP = autoAim.camStep.pitchDeg || 0;
    var eY = 0, eP = 0;
    if (autoAim.lastMoveAt && now - autoAim.lastMoveAt <= 160 && autoAim.lastMovePx) {
        eY = autoAim.lastMovePx[0] * (autoAim.gYawEffDeg || autoAim.gYawDeg || 0);
        eP = autoAim.lastMovePx[1] * (autoAim.gPitchEffDeg || autoAim.gPitchDeg || 0);
    }
    // Gain mismatch grace: ADS sight unmapped / bucket not yet calibrated can legitimately make the effective gain
    // differ from our model by up to ~2x; use a wider overshoot allowance until the bucket has an accepted sample.
    var b = autoAim.buckets[autoAim.bucket] || null;
    var calibrated = !!(b && (b.samplesYaw + b.samplesPitch) > 0);
    var adsMapped = !autoAim.ads || (autoAim.sightSource === 'fov-map' && autoAim.sight !== 'ads');
    var factor = calibrated ? (adsMapped ? 1.25 : 1.6) : (adsMapped ? 1.9 : 2.8);
    var check = autoAimOverrideAnomaly(mY, mP, eY, eP, autoAim.camStep.dtMs, { overshootFactor: factor, overshootAddDeg: 0.15 });
    autoAim.overrideCheck = check;
    autoAim.overrideExpected = check.expected; autoAim.overrideMeasured = check.measured;
    if (!check.trigger) return false;
    autoAim.overrideReason = check.reason;
    autoAim.userOverrideActive = true;
    autoAim.userOverrideUntil = now + cfg.autoAimUserOverrideMs;
    autoAim.userOverrideCount = (autoAim.userOverrideCount || 0) + 1;
    autoAim.lastOverrideAt = now;
    autoAim.overrideReacquire = true;
    autoAim.lastSwitchReason = 'user_override';
    autoAim.target = null; autoAim.targetId = ''; autoAim.locked = false; autoAim.targetVisible = null;
    autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.ctl.lastErrYawDeg = 0; autoAim.ctl.lastErrPitchDeg = 0;
    autoAim.ctl.lastCmdPx = [0, 0]; autoAim.lastCmdPx = [0, 0]; autoAim.lastAngularCmdDeg = [0, 0];
    autoAim.prevErrYawDeg = 0; autoAim.prevErrPitchDeg = 0; autoAim.zeroResponseTicks = 0; autoAim.calAcc = null; autoAim.noProgressSince = 0;
    autoAim.lastMovePx = [0, 0]; autoAim.lastMoveAt = 0;
    if (autoAim.touchDown) autoAimReleaseTouch('user_override');
    return true;
}
function autoAimTick(now, ops, LW, LH) {
    var centerX = LW / 2, centerY = LH / 2;
    autoAim.circle.x = centerX; autoAim.circle.y = centerY; autoAim.circle.r = cfg.autoAimRadius;
    autoAim.circle.show = !!(cfg.autoAim && cfg.autoAimShowCircle);
    autoAim.circle.color = cfg.autoAimColor; autoAim.circle.lockedColor = cfg.autoAimLockColor;
    autoAim.paused = false; autoAim.pauseReason = ''; autoAim.autoAimPausedReason = '';
    autoAim.touchFingerId = autoAim.fingerId;
    updateAutoAim(now);
    autoAimUiProbeFast(now);
    var emptyCounts = { valid: 0, visible: 0, hidden: 0, unknown: 0, excludedDead: 0, excludedDowned: 0, excludedTeam: 0, excludedBot: 0, excludedManual: 0, outside: 0, entities: 0 };
    function clearTarget() {
        autoAim.target = null; autoAim.targetId = ''; autoAim.targetVisible = null; autoAim.locked = false; autoAim.inDeadzone = false;
        autoAim.errorYawDeg = 0; autoAim.errorPitchDeg = 0; autoAim.errPxYaw = 0; autoAim.errPxPitch = 0;
    }
    function pause(reason) { autoAim.paused = true; autoAim.pauseReason = reason; autoAim.autoAimPausedReason = reason; }
    function resetCtrl() {
        autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.ctl.lastErrYawDeg = 0; autoAim.ctl.lastErrPitchDeg = 0;
        autoAim.prevErrYawDeg = 0; autoAim.prevErrPitchDeg = 0; autoAim.zeroResponseTicks = 0; autoAim.calAcc = null; autoAim.noProgressSince = 0;
    }
    if (!cfg.autoAim) {
        clearTarget(); autoAim.counts = emptyCounts; autoAim.visibleCheckEnabled = !!cfg.visibleCheck; autoAim.visibleCheckActive = false;
        autoAim.circle.show = false; pause('disabled');
        if (autoAim.touchDown) autoAimReleaseTouch('disabled');
        return;
    }
    if (autoAim.touchDown && autoAim.baseCfg !== autoAimCfgKey(LW, LH)) autoAimReleaseTouch('config-change');
    // 1. Physical touch detection is DIAGNOSTIC ONLY (v1.1.21): physical firing/movement/ADS must not pause AutoAim.
    //    AutoAim keeps tracking with the small per-tick movement cap; human camera drag outruns it and the nearest
    //    valid candidate is re-picked every tick. Optional user override (autoAimUserOverrideMs > 0) remains available.
    autoAimPhysicalActive(now);
    // 2. Game UI open (inventory/map/settings/pause/result): hide circle + release immediately.
    if (cfg.autoAimPauseOnUi && autoAim.uiOpen) {
        if (autoAim.touchDown) autoAimReleaseTouch('ui_open');
        clearTarget(); resetCtrl(); autoAim.counts = emptyCounts;
        autoAim.circle.show = false; pause('ui_open');
        return;
    }
    var engineOk = (typeof mem !== 'undefined' && mem && typeof mem.engineReady === 'function' && mem.engineReady() && PID > 0 && BASE > 0 && py.ok);
    if (!engineOk || !cam.valid || cam.flag430 === 1) {
        clearTarget(); autoAim.counts = emptyCounts;
        if (autoAim.touchDown) autoAimReleaseTouch(!engineOk ? 'engine-not-ready' : 'camera-invalid');
        resetCtrl(); pause(!engineOk ? 'engine_not_ready' : 'camera_invalid');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    if (autoAim.skipControlTick) {
        autoAim.skipControlTick = false; clearTarget(); resetCtrl(); pause('ads_settling');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    // 3. Optional user override: DISABLED by default (autoAimUserOverrideMs default 0). Only an explicit pref > 0
    //    pauses/releases on camera-delta anomalies; the default policy is to keep assisting with a capped step so
    //    the human can aim/drag and switch targets naturally.
    if (cfg.autoAimUserOverrideMs <= 0) {
        if (autoAim.userOverrideActive) { autoAim.userOverrideActive = false; autoAim.userOverrideUntil = 0; clearTarget(); resetCtrl(); }
        autoAim.overrideReacquire = false;
    } else {
        if (autoAim.userOverrideActive) {
            if (now < autoAim.userOverrideUntil) {
                if (autoAim.touchDown) autoAimReleaseTouch('user_override');
                clearTarget(); pause('user_override');
                autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
                return;
            }
            autoAim.userOverrideActive = false; autoAim.overrideReacquire = true; clearTarget(); resetCtrl();
        }
        if (autoAimDetectUserOverride(now)) {
            pause('user_override');
            autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
            return;
        }
    }
    // 4. No-progress backoff (moves sent but camera/error not responding).
    if (autoAim.noProgressBackoffUntil && now < autoAim.noProgressBackoffUntil) {
        if (autoAim.touchDown) autoAimReleaseTouch('no_progress');
        clearTarget(); pause('no_progress');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    autoAim.adsSettling = now < autoAim.fovSettleUntil;
    if (cfg.autoAimPauseOnAds && autoAim.adsSettling) {
        if (autoAim.touchDown) autoAimReleaseTouch('ads-paused');
        clearTarget(); resetCtrl(); pause('ads_settling');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    if (autoAim.manualClearUntil && now < autoAim.manualClearUntil) {
        // Manual clear is a short suppression (default 500ms). Keep the held touch down so tracking resumes on
        // the same finger after the suppression (continuous drag); only no-target grace/other safety releases up.
        clearTarget(); pause('manual_clear');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    if (autoAim.manualExcludeUntil && now > autoAim.manualExcludeUntil) { autoAim.manualExcludeId = ''; autoAim.manualExcludeUntil = 0; }
    if (!autoAim.adsSettling) autoAimEvaluateCalAcc(now);
    var prevId = autoAim.targetId;
    var cands = autoAimBuildCandidates(now, LW, LH, centerX, centerY);
    var picked = autoAimPickTarget(cands, {
        centerX: centerX, centerY: centerY, radius: cfg.autoAimRadius, includeBots: !!cfg.autoAimIncludeBots,
        includeDowned: !!cfg.autoAimIncludeDowned, visibleCheck: !!cfg.visibleCheck, visibleSystemAvailable: aimVisibilitySystemGlobal(),
        currentTargetId: autoAim.overrideReacquire ? '' : prevId, stickyPx: cfg.autoAimStickyPx,
        excludeTargetId: autoAim.manualExcludeId
    });
    autoAim.counts = picked.counts;
    autoAim.visibleCheckEnabled = !!cfg.visibleCheck; autoAim.visibleCheckActive = picked.visibleCheckActive; autoAim.visibleSystemAvailable = picked.visibleSystemAvailable;
    autoAim.stickyPx = cfg.autoAimStickyPx; autoAim.stickyHeld = !!picked.stickyHeld;
    var chosen = picked.target;
    var newId = chosen ? String(chosen.c.id || chosen.c.type || '?') : '';
    var switchReason = picked.switchReason || 'none';
    if (autoAim.overrideReacquire && chosen) {
        switchReason = autoAim.lastSwitchReason === 'physical_touch' ? 'physical_touch' : 'user_override';
        autoAim.overrideReacquire = false;
    }
    if (autoAim.manualSwitchPending && chosen) { switchReason = 'manual'; autoAim.manualSwitchPending = false; }
    if (newId && newId !== prevId) {
        autoAim.targetSwitchCount = (autoAim.targetSwitchCount || 0) + 1;
        autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.prevErrYawDeg = 0; autoAim.prevErrPitchDeg = 0;
        autoAim.zeroResponseTicks = 0; autoAim.calAcc = null; autoAim.ctrlScale = 1;
        autoAim.lockedAt = now; autoAim.lastTargetId = newId;
    }
    var idChanged = newId !== prevId;
    if (idChanged || !prevId || (!chosen && prevId)) {
        autoAim.lastSwitchReason = switchReason;
    }
    autoAim.switchReason = autoAim.lastSwitchReason || switchReason;
    if (!chosen) {
        clearTarget();
        resetCtrl();
        var graceMs = Math.max(0, cfg.autoAimNoTargetGraceMs || 0);
        if (autoAim.touchDown && graceMs > 0) {
            if (!autoAim.noTargetSince) autoAim.noTargetSince = now;
            if (now - autoAim.noTargetSince < graceMs) {
                pause('no_target_grace');
                autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
                return;
            }
        }
        autoAim.noTargetSince = 0;
        if (autoAim.touchDown) autoAimReleaseTouch('no-target');
        pause(switchReason === 'out_of_circle' ? 'out_of_circle' : 'no_target');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
        return;
    }
    autoAim.noTargetSince = 0;
    autoAim.target = chosen; autoAim.targetId = newId; autoAim.locked = true;
    autoAim.targetVisible = (chosen.vis && chosen.vis.available) ? chosen.vis.visible : null;
    // 5. Ballistic lead: base aim point is the ESP latency-predicted world; add v*tFlight once.
    var wsc = autoAim.weaponSpeed;
    var wid = chosen.rec.id || '';
    var wpn = (wsc && wsc.targetId === wid && now - wsc.at <= 500) ? wsc : autoAimWeaponBulletSpeed(chosen.rec);
    var baseAim = chosen.c.baseAimWorld || chosen.c.aimWorld;
    var lead = autoAimComputeLead(baseAim, chosen.rec, [cam.ox, cam.oy, cam.oz], {
        enabled: cfg.autoAimLead, bulletSpeed: wpn.speed, bulletSpeedSource: wpn.source, weapon: wpn.weapon, weaponId: wpn.weaponId,
        leadMaxMs: cfg.autoAimLeadMaxMs, gravity: cfg.autoAimGravity
    });
    lead.latencyPredicted = !!(chosen.c.predWorldUsed || chosen.c.predActive);
    lead.inAds = !!autoAim.ads;
    lead.ads = !!autoAim.ads;
    lead.adsSight = autoAim.sight;
    lead.adsSightSource = autoAim.sightSource;
    lead.bucket = autoAim.bucket;
    lead.adsSettling = !!autoAim.adsSettling;
    lead.appliedInAds = !!(autoAim.ads && lead.enabled && !cfg.autoAimPauseOnAds);
    autoAim.lead = lead; autoAim.usesPredictedWorld = !!lead.latencyPredicted;
    autoAim.baseWorldSource = chosen.c.worldSource || 'world';
    chosen.c.aimWorld = lead.aimWorld;
    var rawErr = autoAimRawError(lead.aimWorld);
    if (!rawErr) {
        clearTarget();
        if (autoAim.touchDown) autoAimReleaseTouch('camera-invalid');
        resetCtrl(); pause('camera_invalid');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    // Locked target emphasis (ring + dot on the aim point). Drawn after the raw error check so it only appears
    // while the target is actually locked/tracked.
    var mp = autoAimTargetMarkerPoint(chosen, lead, LW, LH);
    if (mp) autoAimLockMarkerOps(ops, mp.x, mp.y, cfg.autoAimLockColor, 0.95);
    autoAim.errorYawDeg = rawErr.errYawDeg; autoAim.errorPitchDeg = rawErr.errPitchDeg;
    autoAim.errEmaYawDeg = autoAim.errEmaYawDeg ? autoAim.errEmaYawDeg * 0.8 + rawErr.errYawDeg * 0.2 : rawErr.errYawDeg;
    autoAim.errEmaPitchDeg = autoAim.errEmaPitchDeg ? autoAim.errEmaPitchDeg * 0.8 + rawErr.errPitchDeg * 0.2 : rawErr.errPitchDeg;
    var dt = autoAim.lastTickAt ? clamp(now - autoAim.lastTickAt, 1, 100) : 16.7;
    autoAim.lastTickAt = now;
    // Overshoot / sign-flip detection: reduce command scale immediately.
    if (autoAim.prevErrYawDeg !== 0 || autoAim.prevErrPitchDeg !== 0) {
        var flipY = autoAim.prevErrYawDeg !== 0 && rawErr.errYawDeg * autoAim.prevErrYawDeg < 0 &&
            Math.abs(autoAim.prevErrYawDeg) > AUTO_AIM_ANGLE_DEADZONE_DEG && Math.abs(rawErr.errYawDeg) > AUTO_AIM_ANGLE_DEADZONE_DEG;
        var flipP = autoAim.prevErrPitchDeg !== 0 && rawErr.errPitchDeg * autoAim.prevErrPitchDeg < 0 &&
            Math.abs(autoAim.prevErrPitchDeg) > AUTO_AIM_ANGLE_DEADZONE_DEG && Math.abs(rawErr.errPitchDeg) > AUTO_AIM_ANGLE_DEADZONE_DEG;
        if (flipY || flipP) {
            autoAim.overshootCount = (autoAim.overshootCount || 0) + 1;
            autoAim.signFlips = (autoAim.signFlips || 0) + 1;
            autoAim.ctrlScale = clamp((autoAim.ctrlScale || 1) * 0.8, 0.35, 1);
            autoAim.zeroResponseTicks = 0;
            autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0;
        } else if (Math.abs(rawErr.errYawDeg) < 1.2 && Math.abs(rawErr.errPitchDeg) < 1.2) {
            autoAim.ctrlScale = clamp((autoAim.ctrlScale || 1) + 0.01, 0.35, 1);
        }
    }
    var camYawStep = autoAim.camStep ? autoAim.camStep.yawDeg : 0;
    var camPitchStep = autoAim.camStep ? autoAim.camStep.pitchDeg : 0;
    if (autoAim.touchDown && autoAim.lastDown && !autoAim.lastDown.firstMoveAt && autoAim.camStep &&
        autoAim.lastMoveAt && autoAim.lastMoveAt >= autoAim.lastDown.at && autoAim.lastMovePx &&
        (Math.abs(autoAim.lastMovePx[0]) + Math.abs(autoAim.lastMovePx[1]) > 0.01)) {
        var ldCheckExpYaw = autoAim.lastMovePx[0] * (autoAim.gYawEffDeg || autoAim.gYawDeg || 0);
        var ldCheckExpPitch = autoAim.lastMovePx[1] * (autoAim.gPitchEffDeg || autoAim.gPitchDeg || 0);
        var ldCheck = autoAimOverrideAnomaly(camYawStep, camPitchStep, ldCheckExpYaw, ldCheckExpPitch, autoAim.camStep.dtMs, {});
        autoAim.lastDown.firstMoveAt = now;
        autoAim.lastDown.movePx = [Math.round(autoAim.lastMovePx[0] * 100) / 100, Math.round(autoAim.lastMovePx[1] * 100) / 100];
        autoAim.lastDown.expectedDeg = { yaw: Math.round(ldCheckExpYaw * 1000) / 1000, pitch: Math.round(ldCheckExpPitch * 1000) / 1000 };
        autoAim.lastDown.measuredDeg = { yaw: Math.round(camYawStep * 1000) / 1000, pitch: Math.round(camPitchStep * 1000) / 1000 };
        autoAim.lastDown.anomaly = !!ldCheck.trigger; autoAim.lastDown.reason = ldCheck.reason || '';
    }
    var plan = autoAimControlStep(rawErr.errYawDeg, rawErr.errPitchDeg, camYawStep, camPitchStep, dt);
    autoAim.errPxYaw = plan.errPxYaw; autoAim.errPxPitch = plan.errPxPitch; autoAim.inDeadzone = !!plan.inDeadzone;
    autoAim.ctl = plan.ctl || autoAim.ctl;
    autoAim.lastCmdPx = [plan.dxPx, plan.dyPx];
    autoAim.lastAngularCmdDeg = [Math.round(plan.outYawDeg * 1000) / 1000, Math.round(plan.outPitchDeg * 1000) / 1000];
    autoAim.prevErrYawDeg = rawErr.errYawDeg; autoAim.prevErrPitchDeg = rawErr.errPitchDeg;
    autoAim.settleMs = (autoAim.inDeadzone && autoAim.settleStartAt) ? Math.max(0, now - autoAim.settleStartAt) : 0;
    if (autoAim.inDeadzone && !autoAim.settleStartAt) autoAim.settleStartAt = now;
    if (!autoAim.inDeadzone) autoAim.settleStartAt = 0;
    // No-progress / zero-response guard: sent moves but the raw camera did not rotate as expected.
    var moveRecent = autoAim.lastMoveAt && now - autoAim.lastMoveAt <= Math.max(60, dt * 1.8);
    var expDeg = 0;
    if (moveRecent && autoAim.lastMovePx) expDeg = Math.abs(autoAim.lastMovePx[0] * (autoAim.gYawEffDeg || 0)) + Math.abs(autoAim.lastMovePx[1] * (autoAim.gPitchEffDeg || 0));
    var respDeg = Math.abs(camYawStep) + Math.abs(camPitchStep);
    var zeroResp = !!(moveRecent && expDeg > 0.08 && respDeg < Math.max(0.03, expDeg * 0.12));
    if (zeroResp) {
        autoAim.zeroResponseTicks = (autoAim.zeroResponseTicks || 0) + 1;
        if (!autoAim.noProgressSince || autoAim.inDeadzone) autoAim.noProgressSince = now;
        if (now - autoAim.noProgressSince >= AUTO_AIM_NO_PROGRESS_MS) {
            autoAim.noProgressCount = (autoAim.noProgressCount || 0) + 1; autoAim.lastNoProgressAt = now;
            autoAim.noProgressBackoffUntil = now + AUTO_AIM_NO_PROGRESS_BACKOFF_MS;
            if (autoAim.touchDown) autoAimReleaseTouch('no-progress');
            clearTarget(); resetCtrl(); pause('no_progress');
            autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimColor, 1.25);
            return;
        }
    } else {
        autoAim.zeroResponseTicks = Math.max(0, (autoAim.zeroResponseTicks || 0) - 1);
        if (autoAim.noProgressSince && (respDeg > 0.05 || autoAim.inDeadzone)) autoAim.noProgressSince = 0;
    }
    // ADS settle (default continue): keep the finger held, skip moves for the short settle, then resume on new bucket.
    if (autoAim.adsSettling) {
        pause('ads_settling');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (plan.inDeadzone) {
        // Keep the finger down while the target stays valid (no deadzone-idle release); only stop sending moves.
        pause('settled');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (!autoAim.touchBridgeAvailable) {
        autoAim.lastError = 'touch bridge unavailable'; pause('touch_unavailable');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (now < (autoAim.nextTouchTryAt || 0)) {
        pause('touch_backoff');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (Math.abs(plan.dxPx) < 0.05 && Math.abs(plan.dyPx) < 0.05) {
        pause('settled');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (!autoAim.touchDown) {
        if (!autoAimBeginTouch(now, LW, LH)) {
            autoAim.nextTouchTryAt = now + 300; pause('touch_backoff');
            autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
            return;
        }
    }
    var db = autoAimDragBounds(autoAim.baseX, autoAim.baseY, LW, LH, cfg.autoAimMaxDragPt);
    var curOutside = autoAim.curX < db.xMin - 0.01 || autoAim.curX > db.xMax + 0.01 || autoAim.curY < db.yMin - 0.01 || autoAim.curY > db.yMax + 0.01;
    var wantX = autoAim.curX + plan.dxPx, wantY = autoAim.curY + plan.dyPx;
    var wantOutside = wantX < db.xMin - 0.01 || wantX > db.xMax + 0.01 || wantY < db.yMin - 0.01 || wantY > db.yMax + 0.01;
    var offFromBase = Math.abs(autoAim.curX - autoAim.baseX) + Math.abs(autoAim.curY - autoAim.baseY);
    if (curOutside || (wantOutside && offFromBase > 0.5)) {
        autoAimRecenterTouch(now, LW, LH, curOutside ? 'safe-rect' : 'drag-limit');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (!autoAim.calAcc && cam.valid) autoAim.calAcc = { t0: now, m0: cam.m.slice(), dx: 0, dy: 0, bucket: autoAim.bucket, sensPct: autoAim.sensPct };
    var nx = clamp(wantX, db.xMin, db.xMax), ny = clamp(wantY, db.yMin, db.yMax);
    var adx = nx - autoAim.curX, ady = ny - autoAim.curY;
    if (Math.abs(adx) < 0.01 && Math.abs(ady) < 0.01) {
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    if (!autoAim.calAcc) autoAim.calAcc = { t0: now, m0: cam.m.slice(), dx: 0, dy: 0, bucket: autoAim.bucket, sensPct: autoAim.sensPct };
    var mv = autoAimTouchCall('move', [nx, ny, { id: autoAim.fingerId }]);
    if (!(mv && mv.ok)) {
        autoAim.failures++; autoAim.lastError = 'touch.move: ' + ((mv && mv.error) || 'failed');
        autoAim.nextTouchTryAt = now + 300;
        autoAimReleaseTouch('move-failed');
        resetCtrl(); pause('touch_failed');
        autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
        return;
    }
    autoAim.curX = nx; autoAim.curY = ny; autoAim.offX = nx - autoAim.baseX; autoAim.offY = ny - autoAim.baseY;
    autoAim.moves++; autoAim.lastMoveAt = now; autoAim.lastMovePx = [adx, ady];
    autoAim.touchApi = (typeof mv.api === 'string' && mv.api) ? mv.api : autoAim.touchApi;
    if (autoAim.calAcc) { autoAim.calAcc.dx += adx; autoAim.calAcc.dy += ady; }
    autoAimPushCircle(ops, centerX, centerY, cfg.autoAimRadius, cfg.autoAimLockColor, 1.6);
}
function autoAimCycleTarget() {
    var now = Date.now();
    var cur = autoAim.targetId || (autoAim.target && autoAim.target.c ? String(autoAim.target.c.id || '') : '');
    if (cur) { autoAim.manualExcludeId = cur; autoAim.manualExcludeUntil = now + 2000; }
    autoAim.manualCycleCount = (autoAim.manualCycleCount || 0) + 1;
    autoAim.manualSwitchPending = true;
    autoAim.target = null; autoAim.targetId = ''; autoAim.targetVisible = null; autoAim.locked = false;
    autoAim.lastSwitchReason = 'manual'; autoAim.switchReason = 'manual';
    autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.zeroResponseTicks = 0; autoAim.calAcc = null;
    return buildAutoAimStatus(now);
}
function autoAimClearTarget() {
    var now = Date.now();
    autoAim.manualClearCount = (autoAim.manualClearCount || 0) + 1;
    autoAim.manualSwitchPending = true;
    autoAim.manualClearUntil = now + 500;
    autoAim.manualExcludeId = ''; autoAim.manualExcludeUntil = 0;
    autoAim.target = null; autoAim.targetId = ''; autoAim.targetVisible = null; autoAim.locked = false; autoAim.inDeadzone = false;
    autoAim.lastSwitchReason = 'manual'; autoAim.switchReason = 'manual';
    autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.zeroResponseTicks = 0; autoAim.calAcc = null;
    return buildAutoAimStatus(now);
}

function autoAimResetCalibration() {
    autoAim.buckets = {}; autoAim.kYaw100 = AUTO_AIM_K_YAW100; autoAim.kPitch100 = AUTO_AIM_K_PITCH100;
    autoAim.cal = { samples: 0, rejects: 0, zeros: 0, lastAcceptedAt: 0, lastRejectAt: 0, lastRejectReason: '', lastResidualDeg: 0, lastMeasuredYawDegPerPt: 0, lastMeasuredPitchDegPerPt: 0 };
    autoAim.calAcc = null; autoAim.gainUpdateCount = 0; autoAim.lastGainUpdateAt = 0;
    autoAimApplyGains();
    return buildAutoAimStatus(Date.now());
}
function autoAimResetPI() {
    autoAim.ctl.intYawDeg = 0; autoAim.ctl.intPitchDeg = 0; autoAim.ctl.intYawPx = 0; autoAim.ctl.intPitchPx = 0;
    autoAim.ctl.lastErrYawPx = 0; autoAim.ctl.lastErrPitchPx = 0; autoAim.ctl.lastErrYawDeg = 0; autoAim.ctl.lastErrPitchDeg = 0;
    return { intYawDeg: 0, intPitchDeg: 0 };
}
function autoAimSetFovMap(list) {
    var out = [];
    if (list && list.length) {
        for (var i = 0; i < list.length; i++) {
            var x = list[i];
            if (x && typeof x.key === 'string' && fin(x.fov)) out.push({ key: x.key, fov: x.fov, tolerance: fin(x.tolerance) ? x.tolerance : 3 });
        }
    }
    autoAimFovMap = out;
    autoAimApplyGains();
    return { fovMap: autoAimFovMap.slice() };
}
function autoAimSetInputState(st) {
    if (st && typeof st === 'object') {
        if (st.firing !== undefined) autoAim.input.firing = !!st.firing;
        if (st.leftFire !== undefined) autoAim.input.leftFire = !!st.leftFire;
    }
    autoAimApplyGains();
    return { firing: !!autoAim.input.firing, leftFire: !!autoAim.input.leftFire };
}
function buildAutoAimStatus(now) {
    if (!cfg.demo && py.ok && !autoAim.localConfig && now - (autoAim.lastResolveAt || 0) >= AUTO_AIM_RESOLVE_RETRY_MS) {
        try { autoAimResolveConfig(now); } catch (eR) {}
    } else if (autoAim.localConfig && now - autoAim.lastReadAt >= AUTO_AIM_READ_TTL_MS) {
        try { autoAimRefreshSettings(now, false); } catch (eR2) {}
    }
    autoAimApplyGains();
    try { autoAimUiProbe(now); } catch (eUP) {}
    var ctl = autoAim.ctl, b = autoAim.buckets[autoAim.bucket] || null, t = autoAim.target, tc = t ? t.c : null;
    var bucketSamples = b ? (b.samplesYaw + b.samplesPitch) : 0;
    var calState = 'uncalibrated';
    if (!autoAim.ok && cfg.autoAim) calState = 'no-settings';
    else if (bucketSamples > 0) {
        var age = b.lastAt ? Math.max(0, now - b.lastAt) : 0;
        calState = age > AUTO_AIM_CAL_STALE_MS ? 'stale' : ((autoAim.cal.lastRejectAt > autoAim.cal.lastAcceptedAt && now - autoAim.cal.lastRejectAt < 5000) ? 'degraded' : 'valid');
    } else if (autoAim.cal.samples > 0) calState = 'needs-bucket-cal';
    var settingsCopy = {}, bucketsCopy = {};
    for (var k in autoAim.settings) if (Object.prototype.hasOwnProperty.call(autoAim.settings, k)) settingsCopy[k] = autoAim.settings[k];
    for (var bk in autoAim.buckets) if (Object.prototype.hasOwnProperty.call(autoAim.buckets, bk)) {
        var bb = autoAim.buckets[bk];
        bucketsCopy[bk] = { scaleYaw: Math.round(bb.scaleYaw * 10000) / 10000, scalePitch: Math.round(bb.scalePitch * 10000) / 10000,
            samplesYaw: bb.samplesYaw, samplesPitch: bb.samplesPitch, rejects: bb.rejects, zeros: bb.zeros, lastAt: bb.lastAt };
    }
    var wp = rotationState.logicalW || 0, hp = rotationState.logicalH || 0;
    var srNow = (wp > 0 && hp > 0) ? autoAimSafeRectPx(wp, hp) : null;
    var bpNow = (wp > 0 && hp > 0) ? autoAimBasePoint(wp, hp) : { x: autoAim.baseX, y: autoAim.baseY };
    var dbNow = (wp > 0 && hp > 0) ? autoAimDragBounds(bpNow.x, bpNow.y, wp, hp, cfg.autoAimMaxDragPt) : null;
    var target = tc ? {
        id: tc.id, type: tc.type, kind: tc.kind, part: tc.part,
        distCenter: Math.round((t.dist || 0) * 10) / 10,
        screen: tc.aimPoint ? [Math.round(tc.aimPoint.x * 10) / 10, Math.round(tc.aimPoint.y * 10) / 10] : null,
        world: tc.aimWorld ? [Math.round(tc.aimWorld[0] * 100) / 100, Math.round(tc.aimWorld[1] * 100) / 100, Math.round(tc.aimWorld[2] * 100) / 100] : null,
        baseWorld: tc.baseAimWorld ? [Math.round(tc.baseAimWorld[0] * 100) / 100, Math.round(tc.baseAimWorld[1] * 100) / 100, Math.round(tc.baseAimWorld[2] * 100) / 100] : null,
        depth: fin(tc.depth) ? Math.round(tc.depth * 100) / 100 : -1, dist: fin(tc.dist) ? Math.round(tc.dist * 10) / 10 : -1,
        visible: autoAim.targetVisible, alive: !aimEntityDead(t.rec), downed: aimEntityDowned(t.rec), isDying: !!t.rec.isDying,
        onScreen: !!t.rec.onScreen, visSource: (t.vis && t.vis.source) || '',
        worldSource: tc.worldSource || 'world', predActive: !!tc.predActive, predWorldUsed: !!tc.predWorldUsed
    } : null;
    var leadOut = null;
    if (autoAim.lead) {
        var ld = autoAim.lead;
        leadOut = {
            enabled: !!ld.enabled, bulletSpeed: ld.bulletSpeed, bulletSpeedSource: ld.bulletSpeedSource,
            weapon: ld.weapon || '', weaponId: ld.weaponId || '',
            distance: Math.round((ld.distance || 0) * 100) / 100,
            flightMs: ld.flightMs, leadMs: ld.leadMs, flightClamped: !!ld.flightClamped,
            targetVelSpeed: ld.targetVelSpeed, velValid: !!ld.velValid,
            leadM: ld.leadM, leadVec: ld.leadVec ? [Math.round(ld.leadVec[0] * 1000) / 1000, Math.round(ld.leadVec[1] * 1000) / 1000, Math.round(ld.leadVec[2] * 1000) / 1000] : [0, 0, 0],
            leadClamped: !!ld.leadClamped, gravityDropM: ld.gravityDropM,
            baseAimWorld: ld.baseAimWorld ? [Math.round(ld.baseAimWorld[0] * 100) / 100, Math.round(ld.baseAimWorld[1] * 100) / 100, Math.round(ld.baseAimWorld[2] * 100) / 100] : null,
            aimWorld: ld.aimWorld ? [Math.round(ld.aimWorld[0] * 100) / 100, Math.round(ld.aimWorld[1] * 100) / 100, Math.round(ld.aimWorld[2] * 100) / 100] : null,
            latencyPredicted: !!ld.latencyPredicted,
            inAds: !!ld.inAds, ads: !!ld.ads, adsSight: ld.adsSight || '', adsSightSource: ld.adsSightSource || '',
            bucket: ld.bucket || '', adsSettling: !!ld.adsSettling, appliedInAds: !!ld.appliedInAds
        };
    }
    var uoActive = !!(autoAim.userOverrideActive && now < autoAim.userOverrideUntil);
    var physCool = autoAim.physicalCooldownUntil && now < autoAim.physicalCooldownUntil ? Math.max(0, autoAim.physicalCooldownUntil - now) : 0;
    var npRemain = autoAim.noProgressBackoffUntil && now < autoAim.noProgressBackoffUntil ? Math.max(0, autoAim.noProgressBackoffUntil - now) : 0;
    var continuousMs = (autoAim.touchDown && autoAim.touchDownAt) ? Math.max(0, now - autoAim.touchDownAt) : 0;
    var noTargetGraceRemain = (autoAim.touchDown && autoAim.noTargetSince && cfg.autoAimNoTargetGraceMs > 0) ? Math.max(0, cfg.autoAimNoTargetGraceMs - (now - autoAim.noTargetSince)) : 0;
    var adsRemain = autoAim.fovSettleUntil && now < autoAim.fovSettleUntil ? Math.max(0, autoAim.fovSettleUntil - now) : 0;
    var manualExRemain = autoAim.manualExcludeUntil && now < autoAim.manualExcludeUntil ? Math.max(0, autoAim.manualExcludeUntil - now) : 0;
    var manualClearRemain = autoAim.manualClearUntil && now < autoAim.manualClearUntil ? Math.max(0, autoAim.manualClearUntil - now) : 0;
    var camPredActive = false;
    try { camPredActive = !!(typeof camPred !== 'undefined' && camPred && camPred.active && camPred.valid); } catch (eCP) {}
    return {
        enabled: !!cfg.autoAim, radius: cfg.autoAimRadius, showCircle: !!cfg.autoAimShowCircle,
        preset: cfg.autoAimPreset || 'カスタム',
        paused: !!autoAim.paused, pauseReason: autoAim.pauseReason || '', autoAimPausedReason: autoAim.autoAimPausedReason || autoAim.pauseReason || '',
        uiOpen: !!autoAim.uiOpen, uiKnown: !!autoAim.uiKnown, uiSource: autoAim.uiSource || '', uiFields: autoAim.uiFields || {},
        pauseOnUi: !!cfg.autoAimPauseOnUi, pauseOnAds: !!cfg.autoAimPauseOnAds,
        adsSightSource: autoAim.sightSource || '', adsSight: autoAim.sight || '',
        overrideReason: autoAim.overrideReason || '', overrideExpected: autoAim.overrideExpected || null,
        overrideMeasured: autoAim.overrideMeasured || null, overrideCheck: autoAim.overrideCheck || null,
        overrideEnabled: cfg.autoAimUserOverrideMs > 0, userOverrideEnabled: cfg.autoAimUserOverrideMs > 0,
        physicalActive: !!autoAim.physicalActive, physicalTouchDetected: !!autoAim.physicalActive,
        physicalTouchCount: autoAim.physicalTouchCount || 0, physicalFingerIds: autoAim.physicalFingerIds || [],
        physicalDetect: autoAim.physicalDetect || null, physicalSource: autoAim.physicalSource || 'none',
        physicalLastActiveAt: autoAim.physicalLastActiveAt || 0, physicalCooldownRemainingMs: Math.round(physCool),
        downDiag: autoAim.lastDown || null, lastCmdMagPx: Math.round(Math.sqrt((autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[0] : 0) * (autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[0] : 0) + (autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[1] : 0) * (autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[1] : 0)) * 1000) / 1000,
        touchDown: !!autoAim.touchDown, continuousMs: Math.round(continuousMs), lastContinuousMs: Math.round(autoAim.lastContinuousMs || 0),
        downCount: autoAim.downs, recenterCount: autoAim.recenters || 0, releaseCount: autoAim.releaseCount || 0,
        noTargetGraceMs: cfg.autoAimNoTargetGraceMs, noTargetGraceRemainingMs: Math.round(noTargetGraceRemain),
        noTargetGraceActive: !!(autoAim.touchDown && autoAim.noTargetSince),
        userOverrideActive: uoActive, userOverrideRemainingMs: uoActive ? Math.max(0, autoAim.userOverrideUntil - now) : 0,
        userOverrideMs: cfg.autoAimUserOverrideMs, userOverrideCount: autoAim.userOverrideCount || 0, lastOverrideAt: autoAim.lastOverrideAt || 0,
        adsSettling: !!autoAim.adsSettling, adsSettleRemainingMs: Math.round(adsRemain), fovChangeCount: autoAim.fovChangeCount || 0, adsSince: autoAim.adsSince || 0,
        stickyPx: cfg.autoAimStickyPx, stickyHeld: !!autoAim.stickyHeld,
        switchReason: autoAim.lastSwitchReason || '', targetSwitchCount: autoAim.targetSwitchCount || 0,
        manualCycleCount: autoAim.manualCycleCount || 0, manualClearCount: autoAim.manualClearCount || 0,
        manualExcludeId: autoAim.manualExcludeId || '', manualExcludeRemainingMs: Math.round(manualExRemain), manualClearRemainingMs: Math.round(manualClearRemain),
        touchFingerId: autoAim.fingerId, touchBridgeAvailable: !!autoAim.touchBridgeAvailable,
        touchCallMs: {
            calls: autoAim.touchCallCount || 0, lastMs: autoAim.touchCallLastMs || 0, maxMs: autoAim.touchCallMaxMs || 0,
            avgMs: autoAim.touchCallCount ? Math.round((autoAim.touchCallTotalMs || 0) / autoAim.touchCallCount * 1000) / 1000 : 0
        },
        usesPredictedWorld: !!autoAim.usesPredictedWorld, baseWorldSource: autoAim.baseWorldSource || 'world', lead: leadOut,
        circle: {
            centerX: Math.round(autoAim.circle.x * 10) / 10, centerY: Math.round(autoAim.circle.y * 10) / 10,
            x: autoAim.circle.x, y: autoAim.circle.y, r: autoAim.circle.r, shown: !!autoAim.circle.show,
            color: autoAim.circle.color, lockedColor: autoAim.circle.lockedColor
        },
        target: target,
        targetId: autoAim.targetId, targetVisible: autoAim.targetVisible, locked: !!autoAim.locked, lockedAt: autoAim.lockedAt || 0,
        targetAlive: target ? target.alive : null, targetDowned: target ? target.downed : null,
        errorYawDeg: Math.round(autoAim.errorYawDeg * 1000) / 1000, errorPitchDeg: Math.round(autoAim.errorPitchDeg * 1000) / 1000,
        errorPxYaw: Math.round(autoAim.errPxYaw * 100) / 100, errorPxPitch: Math.round(autoAim.errPxPitch * 100) / 100,
        inDeadzone: !!autoAim.inDeadzone, deadzonePt: cfg.autoAimDeadzonePt, maxStepPx: cfg.autoAimMaxStepPx,
        lastCmdPx: [Math.round((autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[0] : 0) * 100) / 100, Math.round((autoAim.ctl.lastCmdPx ? autoAim.ctl.lastCmdPx[1] : 0) * 100) / 100],
        ctl: {
            intYawDeg: Math.round((ctl.intYawDeg || 0) * 1000) / 1000, intPitchDeg: Math.round((ctl.intPitchDeg || 0) * 1000) / 1000,
            intYawPx: Math.round((ctl.intYawPx || 0) * 100) / 100, intPitchPx: Math.round((ctl.intPitchPx || 0) * 100) / 100,
            steps: ctl.steps, lastAt: ctl.lastAt || 0
        },
        overshootCount: autoAim.overshootCount || 0, signFlips: autoAim.signFlips || 0, settleMs: Math.round(autoAim.settleMs || 0),
        lastAngularCmdDeg: autoAim.lastAngularCmdDeg || [0, 0], maxAngularStepDeg: cfg.autoAimMaxAngularStepDeg,
        rawVsPredCam: {
            rawValid: !!cam.valid, rawFov: cam.fov, predActive: camPredActive,
            predFov: camPredActive ? camPred.fov : null, usingRawFeedback: true
        },
        calibAccepted: autoAim.cal.samples, calibRejected: autoAim.cal.rejects,
        errEmaYawDeg: Math.round((autoAim.errEmaYawDeg || 0) * 1000) / 1000, errEmaPitchDeg: Math.round((autoAim.errEmaPitchDeg || 0) * 1000) / 1000,
        zeroResponseTicks: autoAim.zeroResponseTicks || 0,
        zeroBoost: Math.round((1 + Math.min(0.5, Math.max(0, autoAim.zeroResponseTicks || 0) * 0.08)) * 1000) / 1000,
        ctrlScale: Math.round((autoAim.ctrlScale || 1) * 1000) / 1000,
        noProgressCount: autoAim.noProgressCount || 0, noProgressBackoffRemainingMs: Math.round(npRemain),
        lastCamStepDeg: autoAim.camStep ? { yaw: Math.round(autoAim.camStep.yawDeg * 1000) / 1000, pitch: Math.round(autoAim.camStep.pitchDeg * 1000) / 1000 } : null,
        leadEnabled: !!cfg.autoAimLead, bulletSpeed: cfg.autoAimBulletSpeed, leadMaxMs: cfg.autoAimLeadMaxMs, gravity: cfg.autoAimGravity,
        maxDragPt: cfg.autoAimMaxDragPt, recenters: autoAim.recenters || 0,
        sensitivity: autoAim.sensPct, sensitivityKey: autoAim.activeKey, sensitivitySource: autoAim.sensSource,
        settings: settingsCopy, settingTypes: autoAim.settingTypes, schemes: autoAim.schemes, schemesError: autoAim.schemesError || '',
        fov: autoAim.fov, hipFov: autoAim.hipFov, ads: !!autoAim.ads, adsState: autoAim.adsState, sight: autoAim.sight, sightSource: autoAim.sightSource,
        camF464: (autoAim.f464 === undefined ? null : autoAim.f464), camF468: (autoAim.f468 === undefined ? null : autoAim.f468),
        gainYaw: autoAim.gYawEff, gainPitch: autoAim.gPitchEff,
        gainYawDegPerPt: autoAim.gYawEffDeg, gainPitchDegPerPt: autoAim.gPitchEffDeg,
        kYaw100: autoAim.kYaw100, kPitch100: autoAim.kPitch100, signX: autoAim.signX, signY: autoAim.signY,
        bucket: autoAim.bucket, bucketScale: b ? { yaw: Math.round(b.scaleYaw * 10000) / 10000, pitch: Math.round(b.scalePitch * 10000) / 10000 } : null,
        buckets: bucketsCopy,
        touchDown: !!autoAim.touchDown, touchBridgeAvailable: !!autoAim.touchBridgeAvailable, touchApi: autoAim.touchApi || '',
        fingerId: autoAim.fingerId, lastReleaseReason: autoAim.lastReleaseReason || '',
        lastUpAt: autoAim.lastUpAt || 0, lastCancelAt: autoAim.lastCancelAt || 0,
        lastUpOk: autoAim.lastUpOk, lastCancelOk: autoAim.lastCancelOk,
        lastUpId: autoAim.fingerId, lastCancelId: autoAim.fingerId,
        cancelAllCount: autoAim.cancelAllCount || 0,
        dragPointBase: { x: autoAim.baseX, y: autoAim.baseY, prefX: cfg.autoAimDragX, prefY: cfg.autoAimDragY },
        dragPoint: { x: autoAim.curX, y: autoAim.curY, offX: autoAim.offX, offY: autoAim.offY },
        dragBase: { x: Math.round(bpNow.x * 100) / 100, y: Math.round(bpNow.y * 100) / 100, prefX: cfg.autoAimDragX, prefY: cfg.autoAimDragY },
        dragPos: { x: Math.round(autoAim.curX * 100) / 100, y: Math.round(autoAim.curY * 100) / 100 },
        dragOffset: { x: Math.round(autoAim.offX * 100) / 100, y: Math.round(autoAim.offY * 100) / 100 },
        maxDragPt: cfg.autoAimMaxDragPt, recenters: autoAim.recenters || 0, lastRecenterAt: autoAim.lastRecenterAt || 0,
        safeRect: srNow ? {
            xMin: Math.round(srNow.xMin * 100) / 100, xMax: Math.round(srNow.xMax * 100) / 100,
            yMin: Math.round(srNow.yMin * 100) / 100, yMax: Math.round(srNow.yMax * 100) / 100,
            xMinFrac: srNow.xMinFrac, xMaxFrac: srNow.xMaxFrac, yMinFrac: srNow.yMinFrac, yMaxFrac: srNow.yMaxFrac,
            screenW: wp, screenH: hp
        } : null,
        dragLimit: dbNow ? {
            xMin: Math.round(dbNow.xMin * 100) / 100, xMax: Math.round(dbNow.xMax * 100) / 100,
            yMin: Math.round(dbNow.yMin * 100) / 100, yMax: Math.round(dbNow.yMax * 100) / 100,
            maxDragPt: dbNow.maxDragPt
        } : null,
        moves: autoAim.moves, downs: autoAim.downs, ups: autoAim.ups, failures: autoAim.failures,
        visibleCheckEnabled: !!cfg.visibleCheck, visibleCheckActive: !!autoAim.visibleCheckActive,
        visibleSystemAvailable: !!autoAim.visibleSystemAvailable, includeBots: !!cfg.autoAimIncludeBots, includeDowned: !!cfg.autoAimIncludeDowned,
        candidatesValid: autoAim.counts.valid, candidatesVisible: autoAim.counts.visible,
        candidatesExcludedHidden: autoAim.counts.hidden, candidatesExcludedUnknown: autoAim.counts.unknown,
        candidatesExcludedDead: autoAim.counts.excludedDead, candidatesExcludedDowned: autoAim.counts.excludedDowned,
        candidatesExcludedTeam: autoAim.counts.excludedTeam, candidatesExcludedBot: autoAim.counts.excludedBot,
        candidatesOutside: autoAim.counts.outside, candidatesEntities: autoAim.counts.entities,
        calibration: {
            state: calState, samples: autoAim.cal.samples, rejects: autoAim.cal.rejects, zeros: autoAim.cal.zeros,
            lastAcceptedAt: autoAim.cal.lastAcceptedAt, lastRejectAt: autoAim.cal.lastRejectAt, lastRejectReason: autoAim.cal.lastRejectReason,
            lastMeasuredYawDegPerPt: autoAim.cal.lastMeasuredYawDegPerPt, lastMeasuredPitchDegPerPt: autoAim.cal.lastMeasuredPitchDegPerPt,
            gainUpdateCount: autoAim.gainUpdateCount, lastGainUpdateAt: autoAim.lastGainUpdateAt || 0
        },
        readOk: !!autoAim.ok, readAgeMs: autoAim.lastReadAt ? Math.max(0, now - autoAim.lastReadAt) : -1, readCount: autoAim.readCount,
        localConfig: autoAim.localConfig ? '0x' + autoAim.localConfig.toString(16) : '',
        modules: autoAim.modules ? '0x' + autoAim.modules.toString(16) : '',
        resolveError: autoAim.resolveError || '', lastError: autoAim.lastError || ''
    };
}

var GENV_ATTRS = ['player', 'combat_player', 'space', 'camera'];
// Chunked PyDict lookup with a resumable cursor (used for builtins['genv'] during Python heap resolution). Reads
// entries in <=192-entry chunks so a huge builtins dict never exceeds the read-size cap and can be sliced across
// ticks by the scheduler budget. Returns the slot, null when not found, or ORCH_PENDING_MAP when ctx yielded.
function dictFindSlice(dictPtr, name, state, ctx) {
    if (!isPtr(dictPtr)) return null;
    if (!state.find) {
        var hdr = blob(dictPtr + 0x10, 0x20);
        if (!hdr) return null;
        var keys = le64(hdr, 0x10), values = le64(hdr, 0x18);
        if (!isPtr(keys)) return null;
        var kh = blob(keys + 0x08, 0x20);
        if (!kh) return null;
        var log2Index = kh[1], kind = kh[2], nentries = le64(kh, 0x10);
        if (log2Index > 20 || nentries < 0 || nentries > 8192) return null;
        var entriesAddr = keys + 0x20 + Math.pow(2, log2Index);
        var split = !!values || kind === 2;
        var capacity = 0, valid = 0;
        if (split && isPtr(values)) { var vh = blob(values, 4); if (vh) { capacity = vh[0]; valid = vh[3]; } }
        var n = Math.min(nentries, 8192);
        if (split && (!valid || !capacity)) return null;
        if (split) n = Math.min(n, capacity);
        state.find = { split: split, n: n, i: 0, kind: kind, values: values, entriesAddr: entriesAddr,
            stride: kind === 0 ? 24 : 16, chunkStart: -1, chunkN: 0, eb: null, vb: null };
    }
    var f = state.find;
    var CHUNK = 192;
    for (; f.i < f.n; f.i++) {
        if (f.i < f.chunkStart || f.i >= f.chunkStart + f.chunkN) {
            if (ctx && ctx.items > 0 && (ctx.remainingReads() < 4 || ctx.hardReadsLeft() < 4)) { state.cursor = f.i; return ORCH_PENDING_MAP; }
            f.chunkStart = f.i;
            f.chunkN = Math.min(CHUNK, f.n - f.i);
            if (!f.split) {
                f.eb = blob(f.entriesAddr + f.i * f.stride, f.chunkN * f.stride);
                if (!f.eb) return null;
            } else {
                f.eb = blob(f.entriesAddr + f.i * 16, f.chunkN * 16);
                f.vb = isPtr(f.values) ? blob(f.values + 8 + 8 * f.i, f.chunkN * 8) : null;
                if (!f.eb || !f.vb) return null;
            }
        }
        var off = f.i - f.chunkStart;
        var kp, keySlot, valSlot;
        if (!f.split) {
            kp = le64(f.eb, off * f.stride + (f.stride === 24 ? 8 : 0));
            keySlot = f.entriesAddr + f.i * f.stride + (f.stride === 24 ? 8 : 0);
            valSlot = f.entriesAddr + f.i * f.stride + (f.stride - 8);
        } else {
            kp = le64(f.eb, off * 16);
            keySlot = f.entriesAddr + f.i * 16;
            valSlot = f.values + 8 + 8 * f.i;
        }
        if (!isPtr(kp)) { if (ctx && ctx.step()) { state.cursor = f.i + 1; return ORCH_PENDING_MAP; } continue; }
        var nm = keyNameOf(kp);
        if (nm !== name) {
            if (nm === null) {
                nm = pyUnicode(kp, 128);
                if (nm === name) return { keyObj: kp, keySlot: keySlot, valSlot: valSlot, valid: true };
            }
            if (ctx && ctx.step()) { state.cursor = f.i + 1; return ORCH_PENDING_MAP; }
            continue;
        }
        if (ctx) ctx.step();
        return { keyObj: kp, keySlot: keySlot, valSlot: valSlot, valid: true };
    }
    return null;
}
function resolvePython(now, ctx) {
    lastErrors.py = '';
    if (!BASE) return false;
    if (py.ok) return true;
    if (!py.resolveState) {
        if (now - py.lastTry < 1000) return false;
        py.lastTry = now;
        var rt = BASE + RVA_PY_RUNTIME;
        if (cstr(rt, 8) !== 'xdebugpy') { lastErrors.py = 'bad _PyRuntime cookie'; return false; }
        var version = u64(rt + 0x08);
        if (version !== PY_VERSION) { lastErrors.py = 'CPython version mismatch'; return false; }
        var headOff = u64(rt + 0x28), builtinsOff = u64(rt + 0x70);
        if (!(headOff > 0x100 && headOff < 0x10000) || !(builtinsOff > 0x100 && builtinsOff < 0x10000)) { lastErrors.py = 'bad debug offsets'; return false; }
        var interp = u64(rt + headOff);
        if (!isPtr(interp)) { lastErrors.py = 'interp NULL'; return false; }
        var builtins = u64(interp + builtinsOff);
        if (!isPtr(builtins) || typeName(builtins) !== 'dict') { lastErrors.py = 'builtins not a dict'; return false; }
        py.resolveState = { builtins: builtins, interp: interp, rt: rt, find: null, cursor: 0 };
    }
    var rs = py.resolveState;
    var gs = dictFindSlice(rs.builtins, 'genv', rs, ctx);
    if (gs === ORCH_PENDING_MAP) { py.resolvePending = true; return false; }
    py.resolvePending = false;
    py.resolveState = null;
    var genv = slotGet(gs);
    if (!isPtr(genv)) { lastErrors.py = 'builtins[genv] missing'; return false; }
    var slots = {};
    instanceCollect(genv, GENV_ATTRS, slots);
    if (!slots['space'] && !slots['combat_player']) { lastErrors.py = 'genv attrs missing'; return false; }
    py.ok = true; py.runtime = rs.rt; py.interp = rs.interp; py.builtins = rs.builtins; py.genv = genv; py.slots = slots; py.lastCollect = now;
    return true;
}

function readGenvPointers(now) {
    if (!py.ok || !py.slots) return;
    // Attribute slots are (key object ptr, value slot) pairs inside the instance's dict; a dict resize or
    // materialisation of inline values can move them. Refresh them every 2 s so values never go stale.
    if (now - (py.lastCollect || 0) > 2000 && isPtr(py.genv)) {
        py.lastCollect = now;
        var fresh = {};
        instanceCollect(py.genv, GENV_ATTRS, fresh);
        if (fresh['space'] || fresh['combat_player']) py.slots = fresh;
        else {
            // The genv attribute dict could not be collected (moved/reused memory): force a full PY re-resolve.
            py.ok = false; py.slots = null; py.lastTry = 0; py.lastCollect = 0; py.resolveState = null; py.resolvePending = false;
            return;
        }
    }
    var needPyResolve = false;
    if (py.slots['combat_player']) {
        var v = slotGet(py.slots['combat_player']);
        if (v === null) {
            // Unreadable/invalidated slot: never keep the old self pointer; force a PY re-resolve (rate-limited by py.lastTry).
            selfState.obj = 0; selfState.slots = null; selfState.modelObj = 0; selfState.native = 0; selfState.world = null; selfState.ok = false;
            resetCameraPrediction('self pointer null', now);
            needPyResolve = true;
        } else if (v !== selfState.obj) {
            selfState.obj = isPtr(v) ? v : 0; selfState.slots = null; selfState.modelObj = 0; selfState.native = 0; selfState.world = null; selfState.lastResolve = 0;
            resetCameraPrediction('self pointer changed', now);
        }
    }
    if (py.slots['space']) {
        var s = slotGet(py.slots['space']);
        if (s === null) {
            // Same as self: a NULL/unreadable space slot means the cached space pointers are no longer trustworthy.
            spaceState.obj = 0; spaceState.slots = null; spaceState.avatarsDict = 0; spaceState.entitiesDict = 0;
            spaceState.lookupDict = 0; spaceState.robotsDict = 0; spaceState.lastCollectAt = 0;
            resetCameraPrediction('space pointer null', now);
            candidateCache = new Map();
            dictScanCache = new Map();
            keyNameCache = new Map();
            needPyResolve = true;
        } else if (s !== spaceState.obj) {
            spaceState.obj = isPtr(s) ? s : 0;
            spaceState.slots = null; spaceState.avatarsDict = 0; spaceState.entitiesDict = 0; spaceState.lookupDict = 0; spaceState.robotsDict = 0; spaceState.lastCollectAt = 0;
            resetCameraPrediction('space pointer changed', now);
            candidateCache = new Map();
            dictScanCache = new Map();
            keyNameCache = new Map();
        }
    }
    for (var k in py.slots) {
        if (py.slots.hasOwnProperty(k) && py.slots[k] && py.slots[k].valid === false) {
            py.ok = false; py.slots = null; py.lastTry = 0; py.resolveState = null; py.resolvePending = false; break;
        }
    }
    if (needPyResolve) { py.ok = false; py.slots = null; py.lastTry = 0; py.lastCollect = 0; py.resolveState = null; py.resolvePending = false; }
}

var SPACE_ATTRS = ['avatars', 'entities', 'lookup_entities', 'robots'];
function updateSpace(now) {
    if (!isPtr(spaceState.obj)) return;
    if (!spaceState.slots || now - spaceState.lastCollectAt > 1000) {
        if (!spaceState.slots && now - spaceState.lastCollectAt < 250) return;
        spaceState.lastCollectAt = now;
        var fresh = {};
        instanceCollect(spaceState.obj, SPACE_ATTRS, fresh);
        spaceState.slots = fresh;
    }
    var names = ['avatars', 'entities', 'lookup_entities', 'robots'];
    var props = ['avatarsDict', 'entitiesDict', 'lookupDict', 'robotsDict'];
    for (var i = 0; i < names.length; i++) {
        var slot = spaceState.slots[names[i]];
        if (!slot) { spaceState[props[i]] = 0; continue; }
        var v = slotGet(slot);
        if (!isPtr(v)) {
            // Never keep a previous dict pointer when the slot value is NULL/unreadable: that pinned a stale dict
            // after the game moved/unset the attribute (candidate collapse). Zero it and refresh the slots soon.
            spaceState[props[i]] = 0;
            if (slot && slot.valid === false) spaceState.lastCollectAt = 0;
            else spaceState.lastCollectAt = now - 750;      // re-collect slots in ~250 ms, not every tick
            continue;
        }
        spaceState[props[i]] = v;
    }
}

function updateSelf(now) {
    selfState.ok = false;
    if (!py.ok || !isPtr(selfState.obj)) { selfState.world = null; return; }
    if (!selfState.slots || now - selfState.lastScan > 1000) {
        if (!selfState.slots && now - selfState.lastScan < 250) return;
        selfState.lastScan = now;
        var fresh = {};
        instanceCollect(selfState.obj, ['model', 'id', 'name', 'ori_name'], fresh);
        selfState.slots = fresh;
    }
    var mslot = selfState.slots['model'];
    var mo = mslot ? slotGet(mslot) : null;
    if (mo === null) {
        if (mslot && mslot.valid === false) { selfState.slots = null; selfState.lastScan = 0; }
        selfState.world = null;
        return;
    }
    if (!isPtr(mo)) { selfState.world = null; return; }
    if (mo !== selfState.modelObj) {
        selfState.modelObj = mo;
        selfState.native = 0;
        selfState.lastResolve = 0;
        selfState.world = null;
        resetCameraPrediction('self model changed', now);
    }
    if (!isPtr(selfState.native)) {
        if (now - selfState.lastResolve < 1000) { selfState.world = null; return; }
        selfState.lastResolve = now;
        if (!isSupportedModelType(objTypeName(mo))) { selfState.world = null; return; }
        var mslots = {};
        instanceCollect(mo, ['model'], mslots);
        var wrapper = mslots['model'] ? slotGet(mslots['model']) : null;
        var native = isPtr(wrapper) ? resolveNativeFromWrapper(wrapper) : 0;
        if (!isPtr(native)) { selfState.world = null; return; }
        selfState.native = native;
    }
    var tr = readEntityWorld(selfState.native);
    if (tr) { selfState.world = tr.pos; selfState.ok = true; }
    else selfState.world = null;
}

// ---------------------------------------------------------------------------------------------------------
// Entity model / skeleton helpers
// ---------------------------------------------------------------------------------------------------------
function resolveNativeFromWrapper(wrapper) {
    if (!isPtr(wrapper)) return 0;
    // _skeleton can be Python NoneType on some models (e.g. DeathMatchModel): the entity component chain is used
    // instead, so do not follow Python singleton memory as if it were a wrapper.
    var wtn = objTypeName(wrapper);
    if (wtn === 'NoneType' || wtn === 'None' || wtn === 'GObject') return 0;
    var pyObj = u64(wrapper + 0x20);
    if (!isPtr(pyObj)) return 0;
    var native = u64(pyObj + 0x18);
    return isPtr(native) ? native : 0;
}

// Any *Model class is a usable avatar model (BattleRoyaleModel, DeathMatchModel, HelenBattleRoyaleModel, ...);
// placeholders are GObject / NoneType / None.
function isSupportedModelType(tn) {
    return !!tn && tn !== 'GObject' && tn !== 'NoneType' && tn !== 'None' && tn.indexOf('Model') >= 0;
}

function readEntityWorld(native) {
    // Two small reads: rotation float[9] + position float3 at +0x58 (48 B) and the int3 correction at +0x18C (12 B).
    // (The socket carrier copies <= 8 B per recv; reading the 320-byte span between them wasted ~32 recvs/entity/tick.)
    var b = blob(native + 0x58, 0x30), ib = blob(native + 0x18C, 12);
    if (!b || !ib) return null;
    var f = f32sAt(b, 0, 12);
    var pos = addInt3([f[9], f[10], f[11]], le32(ib, 0), le32(ib, 4), le32(ib, 8));
    var x = pos[0], y = pos[1], z = pos[2];
    if (!fin(x) || !fin(y) || !fin(z)) return null;
    for (var i = 0; i < 9; i++) if (!fin(f[i])) return null;
    if (Math.abs(x) > 1e7 || Math.abs(y) > 1e7 || Math.abs(z) > 1e7) return null;
    return { pos: [x, y, z], rot: [f[0], f[1], f[2], f[3], f[4], f[5], f[6], f[7], f[8]] };
}

function boneWorld(rot, pos, local) {
    // rot is float[9] @ native+0x58, column-major (col0 = rot[0..2], col1 = rot[3..5], col2 = rot[6..8]);
    // world = R * local + entity world position (verified live by fluke / piddock).
    return [
        rot[0] * local[0] + rot[3] * local[1] + rot[6] * local[2] + pos[0],
        rot[1] * local[0] + rot[4] * local[1] + rot[7] * local[2] + pos[1],
        rot[2] * local[0] + rot[5] * local[1] + rot[8] * local[2] + pos[2]
    ];
}

function sideMatchesKey(key, word, side) {
    if (side !== 'l' && side !== 'r') return true;
    var sideWords = side === 'l' ? [' l ', 'left', '_l_', '.l.'] : [' r ', 'right', '_r_', '.r.'];
    for (var s = 0; s < sideWords.length; s++) if (key.indexOf(sideWords[s]) >= 0) return true;
    // Rig names may also run the side letter into the joint ("biped rupperarm", "biped lupperarm").
    var wi = key.indexOf(word);
    if (wi > 0) {
        var prefix = key.slice(0, wi).replace(/[\s_.-]+$/, '');
        var m = prefix.match(/(?:^|[^a-z])(left|right|l|r)$/);
        if (m && ((side === 'l' && (m[1] === 'l' || m[1] === 'left')) || (side === 'r' && (m[1] === 'r' || m[1] === 'right')))) return true;
    }
    return false;
}

function pickBone(map, names, word, side) {
    for (var i = 0; i < names.length; i++) if (map.hasOwnProperty(names[i])) return map[names[i]];
    if (word) {
        for (var key in map) {
            if (!map.hasOwnProperty(key) || key.indexOf(word) < 0) continue;
            if (sideMatchesKey(key, word, side)) return map[key];
        }
    }
    return -1;
}

// Head bone names vary by rig: biped Head, FACIAL_head (real match rigs), or no head bone at all on some costume
// skeletons. Rank canonical names first, then token "head" matches, ignoring IK/socket/attachment helpers.
function headBoneScore(key) {
    if (key === 'biped head') return 0;
    if (key === 'facial_head' || key === 'biped_head' || key === 'head' || key === 'facial head') return 1;
    if (/(^|[^a-z])(ik|socket|attach|attachment|weapon|fx)([^a-z]|$)/.test(key)) return 99;
    if (/(^|[^a-z])head([^a-z0-9]|$)/.test(key)) return 2;
    if (key.indexOf('head') >= 0) return 3;
    return 99;
}
function pickHeadBone(map) {
    var best = -1, bestScore = 99;
    for (var key in map) {
        if (!map.hasOwnProperty(key)) continue;
        var sc = headBoneScore(key);
        if (sc < bestScore) { bestScore = sc; best = map[key]; }
    }
    return best;
}

function pickBones(m) {
    var b = {};
    b.head = pickHeadBone(m);
    b.neck = pickBone(m, ['biped neck', 'facial_neck'], 'neck', '');
    b.pelvis = pickBone(m, ['biped pelvis', 'pelvis'], 'pelvis', '');
    b.lsh = pickBone(m, ['biped l upperarm', 'biped left upperarm', 'biped lupperarm', 'biped l shoulder', 'biped l clavicle', 'biped lclavicle'], 'upperarm', 'l');
    if (b.lsh < 0) b.lsh = pickBone(m, ['biped l shoulder', 'biped l clavicle'], 'shoulder', 'l');
    b.rsh = pickBone(m, ['biped r upperarm', 'biped right upperarm', 'biped rupperarm', 'biped r shoulder', 'biped r clavicle', 'biped rclavicle'], 'upperarm', 'r');
    if (b.rsh < 0) b.rsh = pickBone(m, ['biped r shoulder', 'biped r clavicle'], 'shoulder', 'r');
    b.lel = pickBone(m, ['biped l forearm', 'biped lforearm', 'biped l forearms', 'biped l lowerarm', 'biped l elbow'], 'forearm', 'l');
    if (b.lel < 0) b.lel = pickBone(m, ['biped l lowerarm', 'biped l elbow'], 'lowerarm', 'l');
    b.rel = pickBone(m, ['biped r forearm', 'biped rforearm', 'biped r forearms', 'biped r lowerarm', 'biped r elbow'], 'forearm', 'r');
    if (b.rel < 0) b.rel = pickBone(m, ['biped r lowerarm', 'biped r elbow'], 'lowerarm', 'r');
    b.lhand = pickBone(m, ['biped l hand', 'biped lhand', 'biped l wrist'], 'hand', 'l');
    b.rhand = pickBone(m, ['biped r hand', 'biped rhand', 'biped r wrist'], 'hand', 'r');
    b.lhip = pickBone(m, ['biped l thigh', 'biped lthigh', 'biped l upperleg', 'biped l hip'], 'thigh', 'l');
    if (b.lhip < 0) b.lhip = pickBone(m, ['biped l hip', 'biped l upperleg'], 'hip', 'l');
    b.rhip = pickBone(m, ['biped r thigh', 'biped rthigh', 'biped r upperleg', 'biped r hip'], 'thigh', 'r');
    if (b.rhip < 0) b.rhip = pickBone(m, ['biped r hip', 'biped r upperleg'], 'hip', 'r');
    b.lknee = pickBone(m, ['biped l calf', 'biped lcalf', 'biped l shin', 'biped l knee', 'biped l lowerleg'], 'calf', 'l');
    if (b.lknee < 0) b.lknee = pickBone(m, ['biped l lowerleg', 'biped l shin', 'biped l knee'], 'lowerleg', 'l');
    b.rknee = pickBone(m, ['biped r calf', 'biped rcalf', 'biped r shin', 'biped r knee', 'biped r lowerleg'], 'calf', 'r');
    if (b.rknee < 0) b.rknee = pickBone(m, ['biped r lowerleg', 'biped r shin', 'biped r knee'], 'lowerleg', 'r');
    b.lfoot = pickBone(m, ['biped l foot', 'biped lfoot', 'biped l ankle'], 'foot', 'l');
    b.rfoot = pickBone(m, ['biped r foot', 'biped rfoot', 'biped r ankle'], 'foot', 'r');
    return b;
}

var SKEL_VPTR_RVA = 0x5AA6980;      // Messiah::ActorComponent (SkeletonComponent) vtable RVA (live vptr = base + RVA)
var SKEL_CHAIN_MIN = 4, SKEL_CHAIN_MAX = 512;
// A real full biped rig has ~317-334 bones. Partial / unloaded / other-component skeletons observed on some
// individuals have 50-92 bones (or no biped names); they must never be adopted (validated below).
var SKEL_MAJOR_MIN_BONES = 40;   // low-bone full-biped rigs (e.g. 59/72 bones) still contain all 15 key joints
var HEAD_NECK_OFFSET_Y = 0.22;      // model-space +Y (m) above the neck when the rig has no head bone

// Shared skeleton validation: vptr sanity (+ /Game) + poseCtx (+0xD0) -> holder (+0xA8) -> begin/end
// (+0x10/+0x18), stride 0xA0, plausible bone count. Returns null for non-skeleton components/garbage.
function skeletonChainFor(skel) {
    if (!isPtr(skel)) return null;
    var vt = u64(skel);
    if (!isPtr(vt)) return null;
    if (BASE && (vt < BASE || vt >= BASE + 0x20000000)) return null;
    var pose = u64(skel + 0xD0);
    if (!isPtr(pose)) return null;
    var holder = u64(pose + 0xA8);
    if (!isPtr(holder)) return null;
    var he = blob(holder + 0x10, 0x10);
    if (!he) return null;
    var begin = le64(he, 0), end = le64(he, 8);
    if (!isPtr(begin) || !isPtr(end) || end <= begin) return null;
    var span = end - begin;
    if (span % 0xA0 !== 0) return null;
    var count = Math.floor(span / 0xA0);
    if (count < SKEL_CHAIN_MIN || count > SKEL_CHAIN_MAX) return null;
    return { skel: skel, begin: begin, count: count, vptr: vt, knownVptr: BASE > 0 && (vt - BASE) === SKEL_VPTR_RVA };
}
function skeletonChain(rec) { return skeletonChainFor(rec.skeletonNative); }

function boneNameMarkers(map) {
    var mk = { head: false, neck: false, pelvis: false, spine: false, thigh: false, calf: false, foot: false,
        upperarm: false, forearm: false, hand: false };
    for (var k in map) {
        if (!map.hasOwnProperty(k)) continue;
        if (headBoneScore(k) < 99) mk.head = true;
        if (k === 'biped neck' || /(^|[^a-z])neck([^a-z]|$)/.test(k)) mk.neck = true;
        if (k === 'biped pelvis' || /(^|[^a-z])pelvis([^a-z]|$)/.test(k)) mk.pelvis = true;
        if (/^biped spine\d*$/.test(k) || /(^|[^a-z])spine[0-9]*([^a-z]|$)/.test(k)) mk.spine = true;
        if (k.indexOf('thigh') >= 0 || k.indexOf('upperleg') >= 0) mk.thigh = true;
        if (k.indexOf('calf') >= 0 || k.indexOf('lowerleg') >= 0) mk.calf = true;
        if (k.indexOf('foot') >= 0) mk.foot = true;
        if (k.indexOf('upperarm') >= 0 || k.indexOf('shoulder') >= 0) mk.upperarm = true;
        if (k.indexOf('forearm') >= 0 || k.indexOf('lowerarm') >= 0) mk.forearm = true;
        if (k.indexOf('hand') >= 0 && k.indexOf('handle') < 0) mk.hand = true;
    }
    return mk;
}
function boneMapScore(info) {
    var mk = info.markers, s = 0;
    if (mk.pelvis) s += 8;
    if (mk.neck) s += 6;
    if (mk.spine) s += 4;
    if (mk.head) s += 5;
    if (mk.upperarm) s += 2;
    if (mk.forearm) s += 2;
    if (mk.hand) s += 2;
    if (mk.thigh) s += 2;
    if (mk.calf) s += 2;
    if (mk.foot) s += 2;
    if (info.idx && info.idx.head >= 0) s += 2;
    return s;
}

// Parse the binfo / name-record arrays of one skeleton; cached by the binfo array pointer (shared by skeletons of
// the same character model). bone indices differ per rig -> always resolve by name.
// Name of one bone from its binfo struct: binfo+0x58 -> name record, record+0x0C = length, +0x18 = chars.
// Cached by binfo pointer (the same rigs share binfo structs across skeletons/avatars).
function boneNameForBinfo(bp) {
    if (!isPtr(bp)) return '';
    var hit = boneNameByBp.get(bp);
    if (hit !== undefined) return hit;
    var nm = '';
    var nrec = u64(bp + 0x58);
    if (isPtr(nrec)) {
        // One 0x34-byte read covers length (+0x0C) and the inline name chars (+0x18..+0x40, max 0x28 bytes):
        // saves one socket read per bone compared with separate length/chars reads.
        var lb = blob(nrec + 0x0C, 0x34);
        if (lb) {
            var len = le32(lb, 0);
            if (len > 0 && len <= 0x28) {
                for (var c = 0; c < len && (0x0C + c) < lb.length; c++) {
                    var chc = lb[0x0C + c];
                    if (!chc) break;
                    nm += String.fromCharCode(chc);
                }
            }
        }
    }
    nm = nm.replace(/^\s+|\s+$/g, '');
    boneNameByBp.set(bp, nm);
    return nm;
}

// Parse the bone names of one skeleton. The bone array entries are 0xA0 bytes; each entry has its own binfo
// pointer at +0x88 (binfos are NOT one contiguous array indexed by i*0x88). Names are cached by binfo pointer.
function boneMapJointsComplete(map) {
    var t = pickBones(map);
    return t.head >= 0 && t.neck >= 0 && t.pelvis >= 0 && t.lsh >= 0 && t.rsh >= 0 && t.lel >= 0 && t.rel >= 0 &&
        t.lhand >= 0 && t.rhand >= 0 && t.lhip >= 0 && t.rhip >= 0 && t.lknee >= 0 && t.rknee >= 0 &&
        t.lfoot >= 0 && t.rfoot >= 0;
}
function boneMapFinishScan(s) {
    var begin = s.begin, count = s.count, map = s.map, all = s.all;
    if (!all.length) return null;
    var idx = pickBones(map);
    var info = { map: map, idx: idx, count: count, all: all, markers: null, score: 0, major: false };
    info.markers = boneNameMarkers(map);
    info.score = boneMapScore(info);
    var mk = info.markers;
    // Full biped rig: enough bones + torso core + arms/legs markers (with v1.0.5-style fallback when a rig lacks
    // limb names: accept a large torso-bearing skeleton and draw whatever joints exist, head fallback from neck).
    info.major = count >= SKEL_MAJOR_MIN_BONES &&
        (mk.pelvis || mk.neck || mk.spine) &&
        ((mk.pelvis && mk.neck && mk.spine && (mk.upperarm || mk.forearm || mk.hand) && (mk.thigh || mk.calf || mk.foot)) ||
         (count >= 150 && (mk.pelvis || mk.spine) && mk.neck));
    boneMapCache.set(begin, info);
    if (Date.now() - lastBoneLogAt > 5000) {
        lastBoneLogAt = Date.now();
        var biped = [];
        for (var q = 0; q < all.length && biped.length < 24; q++) {
            var ln = all[q].toLowerCase();
            if (ln.indexOf('biped') >= 0 || ln.indexOf('facial') >= 0 || ln.indexOf('head') >= 0) biped.push(all[q]);
        }
        log('[KnivesESP] skeleton bones=' + count + ' begin=0x' + begin.toString(16) + ' head=' + idx.head
            + ' neck=' + idx.neck + ' pelvis=' + idx.pelvis + ' lhip=' + idx.lhip + ' lfoot=' + idx.lfoot
            + ' major=' + (info.major ? 1 : 0) + ' score=' + info.score + ' markers=' + JSON.stringify(mk)
            + ' names=[' + biped.join(', ') + ']');
    }
    return info;
}
// Sliceable bone-name parser: one rig at a time (rate-limited to one new rig per 250 ms), resumable via the
// BONEMAP_SCAN cursor. With ctx, yields ORCH_PENDING_MAP when the slice read/ms budget is spent and resumes on the
// next tick/slice; without ctx (legacy synchronous callers) it runs to completion in one call.
function boneMapFor(begin, count) {
    var cached = boneMapCache.get(begin);
    if (cached && cached.count === count) return cached;
    var ctx = (arguments.length >= 4) ? arguments[3] : null;
    var nowArg = (arguments.length >= 3 && typeof arguments[2] === 'number' && fin(arguments[2])) ? arguments[2] : Date.now();
    var s = BONEMAP_SCAN;
    if (s && (s.begin !== begin || s.count !== count)) {
        // Another rig scan is in progress (or was abandoned): do not start a second new rig in the same slice.
        if (ctx) return ORCH_PENDING_MAP;
        var finInfo = boneMapFinishScan(s);
        BONEMAP_SCAN = null;
        var c2 = boneMapCache.get(begin);
        if (c2 && c2.count === count) return c2;
        if (!finInfo && s.begin !== begin) { /* fall through to start requested rig */ }
        s = null;
    }
    if (!s) {
        // Never parse several new rigs in the same tick/instant (a fresh rig reads one binfo/name record per bone).
        if (nowArg - lastNewBoneMapAt < 250) return null;
        lastNewBoneMapAt = nowArg;
        s = BONEMAP_SCAN = { begin: begin, count: count, i: 0, map: {}, all: [], startedAt: nowArg };
    }
    // One 8-byte read per bone for its binfo pointer (a 5 KiB chunk would cost hundreds of 8-byte socket recvs).
    while (s.i < s.count) {
        if (ctx && ctx.items > 0 && (ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8 || ctx.shouldYield())) {
            ctx.setCursor('bonemap:' + s.i + '/' + s.count);
            return ORCH_PENDING_MAP;
        }
        var ii = s.i;
        var bp = u64(begin + ii * 0xA0 + 0x88);
        if (isPtr(bp)) {
            var nm = boneNameForBinfo(bp);
            if (nm.length) {
                var lk = nm.toLowerCase();
                if (!s.map.hasOwnProperty(lk)) s.map[lk] = ii;
                if (s.all.length < 500) s.all.push(nm);
            }
        }
        s.i = ii + 1;
        // Early exit once every joint used by the stick figure + tight box has been found (limb bones can be
        // far into 300-bone rigs, so most rigs stop well before the end).
        if (ii >= 32 && (ii & 15) === 0 && boneMapJointsComplete(s.map)) break;
        if (ctx && ctx.step()) {
            ctx.setCursor('bonemap:' + s.i + '/' + s.count);
            return ORCH_PENDING_MAP;
        }
    }
    var info = boneMapFinishScan(s);
    BONEMAP_SCAN = null;
    return info;
}

// Canonical skeleton component: native entity +0xa1 is a signed slot byte (0x80|idx) indexing the component
// pointer array at +0x40. The model's `_skeleton` attribute is kept as a fallback.
function entityPrimarySkeleton(rec) {
    if (!isPtr(rec.native)) return 0;
    var b = u8(rec.native + 0xA1);
    if (b === null) return 0;
    var idx = b & 0x7F;
    if (idx > 0x3F) return 0;
    var comps = u64(rec.native + 0x40);
    if (!isPtr(comps)) return 0;
    var sk = u64(comps + idx * 8);
    return isPtr(sk) ? sk : 0;
}
function entityOtherSkeletons(rec, primary) {
    var out = [];
    if (!isPtr(rec.native)) return out;
    var comps = u64(rec.native + 0x40);
    if (!isPtr(comps)) return out;
    var bb = blob(rec.native + 0xA0, 0x10);
    if (!bb) return out;
    for (var i = 0; i < 0x10; i++) {
        if (!(bb[i] & 0x80)) continue;
        var idx = bb[i] & 0x7F;
        if (idx > 0x3F) continue;
        var sk = u64(comps + idx * 8);
        if (isPtr(sk) && sk !== primary && out.indexOf(sk) < 0) out.push(sk);
    }
    return out;
}
function skeletonCandidateInfo(skel, now, ctx) {
    var ch = skeletonChainFor(skel);
    if (!ch) return null;
    var info = (ctx || now !== undefined) ? boneMapFor(ch.begin, ch.count, now === undefined ? Date.now() : now, ctx) : boneMapFor(ch.begin, ch.count);
    if (info === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    return { skel: skel, ch: ch, info: info, major: !!(info && info.major), score: info ? info.score : 0,
        known: ch.knownVptr ? 1 : 0, count: ch.count };
}
function betterSkeleton(a, b) {
    if (!b) return true;
    if (a.major !== b.major) return a.major;
    if (a.score !== b.score) return a.score > b.score;
    if (a.known !== b.known) return a.known > b.known;
    if (a.count !== b.count) return a.count > b.count;
    return false;
}
function chooseSkeletonNative(rec, attrNative, primary, others, now, ctx) {
    if (primary === undefined) primary = entityPrimarySkeleton(rec);
    var list = [];
    var best = null;
    function consider(sk) {
        if (!isPtr(sk)) return;
        for (var i = 0; i < list.length; i++) if (list[i] === sk) return;
        list.push(sk);
        var ci = skeletonCandidateInfo(sk, now, ctx);
        if (ci === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
        // Only validated full biped rigs are accepted; a smaller/partial skeleton is skipped (never a fallback).
        if (ci && ci.major && betterSkeleton(ci, best)) best = ci;
        return true;
    }
    // The entity's Skeleton component is canonical; the `_skeleton` attribute is the fallback and can point to a
    // smaller attachment skeleton on some costumes.
    if (consider(primary) === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    if (consider(attrNative) === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    // Also scan the other component slots: some rigs keep the full biped skeleton in a different slot than +0xa1
    // or expose a tiny secondary skeleton there. Biped Pelvis/Neck/Spine + limb markers + full count win.
    if (others === undefined) others = entityOtherSkeletons(rec, primary);
    for (var j = 0; j < others.length; j++) if (consider(others[j]) === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    return (best && best.skel) ? best.skel : 0;
}
function skeletonSourceFor(rec, skel) {
    if (!isPtr(skel)) return '';
    if (skel === rec.skeletonCompNative) return 'comp';
    if (skel === rec.skeletonAttrNative) return 'attr';
    return 'comp-scan';
}

// The entity component / _skeleton attribute can be recreated; re-read them from the model dict slots when the
// chain is missing or when validateSkeleton asks (throttled), and re-choose if the candidate pointers changed.
function refreshSkeletonNative(rec, now, force, ctx) {
    if (!isPtr(rec.modelObj)) return;
    if (!rec.modelSlots || now - (rec.lastModelSlots || 0) >= 1000) {
        rec.lastModelSlots = now;
        var fresh = {};
        instanceCollect(rec.modelObj, ['model', '_skeleton'], fresh);
        if (fresh['_skeleton'] || !rec.modelSlots) rec.modelSlots = fresh;
    }
    var slot = rec.modelSlots['_skeleton'];
    var sw = slot ? slotGet(slot) : null;
    if (sw === null && slot && slot.valid === false) {
        rec.modelSlots = null;
        if (force || now - (rec.lastModelSlots || 0) >= 250) {
            rec.lastModelSlots = now;
            var fresh2 = {};
            instanceCollect(rec.modelObj, ['model', '_skeleton'], fresh2);
            rec.modelSlots = fresh2;
            slot = fresh2['_skeleton'];
            sw = slot ? slotGet(slot) : null;
        }
    }
    var wrapper = isPtr(sw) ? sw : 0;
    var attrNative = wrapper ? resolveNativeFromWrapper(wrapper) : 0;
    var primary = entityPrimarySkeleton(rec);
    var others = entityOtherSkeletons(rec, primary);
    var sig = wrapper + ':' + attrNative + ':' + primary + ':' + others.join(',');
    if (!force && isPtr(rec.skeletonNative) && rec.skelSig === sig) return;
    rec.skelSig = sig;
    rec.skeletonWrapper = wrapper;
    rec.skeletonAttrNative = attrNative;
    rec.skeletonCompNative = primary;
    var best = chooseSkeletonNative(rec, attrNative, primary, others, now, ctx);
    if (best === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    if (best !== rec.skeletonNative) {
        rec.skeletonNative = best;
        rec.skeletonSource = skeletonSourceFor(rec, best);
        rec.lastSkelTry = 0;
        invalidateSkeleton(rec);
    }
    return true;
}

function invalidateSkeleton(rec) {
    rec.boneResolved = false;
    rec.boneBegin = 0; rec.boneCount = 0;
    rec.boneIdx = null; rec.boneMap = null;
    // Keep lastSkelTry: a broken/unloaded skeleton is retried at most once per second (resolveSkeleton), not every
    // tick. Callers that changed the candidate (refreshSkeletonNative/resetModelResolution/entityResolveModel) clear it.
    rec.lastSkelCheck = 0;
    rec.headApprox = false;
    rec.headLocal = null; rec.neckLocal = null; rec.headLocalReady = false; rec.headLocalAt = 0; rec.headPoint = null;
    rec.headOnlyBegin = 0; rec.headOnlyCount = 0; rec.lastHeadChainCheck = 0; rec.lastHeadSkelTry = 0;
    rec.boneOrder = null;
    rec.boneLocals = null; rec.boneLocalAt = 0; rec.boneLocalReady = false;
    rec.boneRefresh = null;
}

// Skeletons are regenerated during a match (holder/bones move, old pointers become invalid). Re-validate the
// chain once a second and drop the cached pointers when the holder/count changed or the rig is no longer a
// full biped rig (e.g. an unloaded 50/80-bone skeleton); it is then re-chosen or retried after 1 s (box fallback).
function validateSkeleton(rec, now, ctx) {
    if (now - (rec.lastSkelCheck || 0) < 1000) return;
    rec.lastSkelCheck = now;
    var rs = refreshSkeletonNative(rec, now, false, ctx);
    if (rs === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    if (!isPtr(rec.skeletonNative) || !rec.boneResolved) return;
    var ch = skeletonChain(rec);
    if (!ch || ch.begin !== rec.boneBegin || ch.count !== rec.boneCount || ch.count < SKEL_MAJOR_MIN_BONES) {
        invalidateSkeleton(rec);
    }
    return true;
}

function resolveSkeleton(rec, now, ctx) {
    if (rec.boneResolved) return true;
    var resuming = !!BONEMAP_SCAN;
    if (rec.lastSkelTry && now - rec.lastSkelTry < 1000 && !resuming) return false;
    rec.lastSkelTry = now;
    if (!isPtr(rec.skeletonNative)) {
        var r0 = refreshSkeletonNative(rec, now, true, ctx);
        if (r0 === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    }
    if (!isPtr(rec.skeletonNative)) return false;
    var ch = skeletonChain(rec);
    if (!ch) {
        var r1 = refreshSkeletonNative(rec, now, true, ctx);
        if (r1 === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
        if (!isPtr(rec.skeletonNative)) return false;
        ch = skeletonChain(rec);
        if (!ch) return false;
    }
    var info = boneMapFor(ch.begin, ch.count, now, ctx);
    if (info === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    if (!info || !info.major) return false;      // reject small / non-biped rigs; retried after 1 s
    var idx = info.idx;
    rec.boneBegin = ch.begin; rec.boneCount = ch.count;
    rec.boneMap = info.map; rec.boneIdx = idx;
    rec.boneOrder = [idx.head, idx.neck, idx.pelvis, idx.lsh, idx.lel, idx.lhand, idx.rsh, idx.rel, idx.rhand,
        idx.lhip, idx.lknee, idx.lfoot, idx.rhip, idx.rknee, idx.rfoot];
    rec.boneResolved = true;
    return true;
}

function readBoneLocal(rec, idx) {
    if (idx < 0 || !isPtr(rec.boneBegin) || idx >= rec.boneCount) return null;
    skelReadCounter++;
    var b = blob(rec.boneBegin + idx * 0xA0 + 0x54, 12);
    if (!b) return null;
    var f = f32sAt(b, 0, 3);
    // A regenerated skeleton can leave NaN/absurd values in the old bone array: reject them.
    if (!fin(f[0]) || !fin(f[1]) || !fin(f[2])) return null;
    if (Math.abs(f[0]) > 256 || Math.abs(f[1]) > 256 || Math.abs(f[2]) > 256) return null;
    return f;
}

// Bone local coordinate cache: the 15 local translations are re-read at boneHz (default 20 Hz, clamped to the tick
// rate) and re-transformed with the latest entity world position/rotation every tick. This removes the dominant
// per-tick read cost (15 reads/entity) while entity boxes and skeletons still follow moving players every tick.
function boneIntervalMs() {
    var hz = Math.min(Math.max(1, cfg.boneHz || 20), Math.max(1, cfg.updateHz || 60));
    var base = 1000 / hz;
    // With many detected avatars and/or a slow loop, refresh cached bones less often (positions/boxes still use
    // the latest entity transform every tick). Keeps read load bounded for 20+ avatar matches at 120 Hz.
    var load = Math.max(1, (entityStats.detected || 0) / 6);
    var slow = (loopMsAvg > 30) ? 2 : 1;
    // When bone lines are hidden only the tight box needs the skeleton shape: refresh the cached joints less often.
    var mult = cfg.showBones ? 1 : 2.5;
    return Math.min(1500, base * Math.min(4, load) * slow * mult);
}
// Head/neck are always refreshed at the normal boneHz rate even when showBones is OFF or the other 13 joints are
// stretched by boneIntervalMs(): the head marker needs the real head/neck pose, not only the box top.
function headIntervalMs() {
    var hz = Math.min(Math.max(1, cfg.boneHz || 20), Math.max(1, cfg.updateHz || 60));
    return 1000 / hz;
}
function refreshBoneLocals(rec, now, ctx) {
    var order = rec.boneOrder, idx = rec.boneIdx;
    if (!order || !idx || !isPtr(rec.boneBegin)) return false;
    var br = rec.boneRefresh;
    if (!br) br = rec.boneRefresh = { i: 0, locals: new Array(order.length), badLocals: 0, good: 0 };
    while (br.i < order.length) {
        if (ctx && ctx.items > 0 && (ctx.remainingReads() < 6 || ctx.hardReadsLeft() < 6 || ctx.shouldYield())) {
            ctx.setCursor('bonelocals:' + br.i + '/' + order.length);
            return ORCH_PENDING_MAP;
        }
        var i = br.i, loc = readBoneLocal(rec, order[i]);
        if (!loc) {
            if (order[i] >= 0) br.badLocals++;
            br.locals[i] = null;
        } else {
            br.locals[i] = loc;
            br.good++;
        }
        br.i = i + 1;
        if (ctx && ctx.step()) {
            ctx.setCursor('bonelocals:' + br.i + '/' + order.length);
            return ORCH_PENDING_MAP;
        }
    }
    var locals = br.locals, badLocals = br.badLocals, good = br.good;
    rec.boneRefresh = null;
    rec.boneLocalAt = now;
    readStats.refreshes++;
    if (badLocals >= 8 || good === 0) {
        // Most bone reads were unreadable/NaN/absurd: the bone array or pose context is stale.
        rec.boneLocals = null; rec.boneLocalReady = false;
        invalidateSkeleton(rec);
        return false;
    }
    rec.boneLocals = locals;
    rec.boneLocalReady = true;
    // Keep the head cache in sync with the full refresh (head bone, or neck + HEAD_NECK_OFFSET_Y fallback).
    var headLocal = order[0] >= 0 ? locals[0] : null;
    var neckLocal = order[1] >= 0 ? locals[1] : null;
    var headApprox = false;
    if (!headLocal && neckLocal) {
        headLocal = [neckLocal[0], neckLocal[1] + HEAD_NECK_OFFSET_Y, neckLocal[2]];
        headApprox = true;
    }
    if (headLocal) {
        rec.headLocal = headLocal; rec.neckLocal = neckLocal;
        rec.headLocalAt = now; rec.headLocalReady = true; rec.headApprox = headApprox;
    }
    return true;
}
// Read only the two joints needed for the head marker (head + neck). Called at headIntervalMs() when the full
// 15-joint cache is not due yet (especially showBones=false, where the full cache is refreshed 2.5x slower).
function refreshHeadLocals(rec, now) {
    var idx = rec.boneIdx;
    if (!idx || !isPtr(rec.boneBegin)) return false;
    readStats.headRefreshes++;
    var head = idx.head >= 0 ? readBoneLocal(rec, idx.head) : null;
    var neck = idx.neck >= 0 ? readBoneLocal(rec, idx.neck) : null;
    var approx = false;
    if (!head && neck) {
        head = [neck[0], neck[1] + HEAD_NECK_OFFSET_Y, neck[2]];
        approx = true;
    }
    rec.neckLocal = neck;
    rec.headLocal = head;
    rec.headApprox = !!approx;
    rec.headLocalAt = now;
    rec.headLocalReady = !!head;
    return !!head;
}

// ---------------------------------------------------------------------------------------------------------
// Head-only lightweight skeleton path (showBones=false, the default): resolve only the skeleton chain
// (comp -> poseCtx -> holder -> begin/count), scan bone entries by binfo/name until the first head-like bone
// (biped Head / FACIAL_head / *head*) and cache the index per rig (keyed by the bone array begin pointer), then
// read ONLY the head local (12 B) at 15-20 Hz. If no head bone exists, remember the neck index and read only the
// neck local, estimating head = neck + HEAD_NECK_OFFSET_Y. No 15-joint bone cache, no full boneMapFor scan.
// ---------------------------------------------------------------------------------------------------------
var headRigCache = new Map();
var lastNewHeadRigAt = 0;
function headOnlyIntervalMs() {
    var hz = (entityStats && (entityStats.detected || 0) > 8) ? 15 : 20;
    hz = Math.min(hz, Math.max(1, cfg.updateHz || 60));
    return 1000 / Math.max(1, hz);
}
function finishHeadRigScan(s) {
    var info = { begin: s.begin, count: s.count, head: s.head, neck: s.neck, at: s.at };
    headRigCache.set(s.begin, info);
    if (headRigCache.size > 128) { var oldest = headRigCache.keys().next().value; if (oldest !== undefined) headRigCache.delete(oldest); }
    return info;
}
function scanHeadRig(begin, count, now) {
    var ctx = (arguments.length >= 4) ? arguments[3] : null;
    var key = begin;
    var hit = headRigCache.get(key);
    if (hit && hit.count === count) return hit;
    var s = HEAD_RIG_SCAN;
    if (s && (s.begin !== begin || s.count !== count)) {
        if (ctx) return ORCH_PENDING_MAP;
        finishHeadRigScan(s);
        HEAD_RIG_SCAN = null;
        hit = headRigCache.get(key);
        if (hit && hit.count === count) return hit;
        s = null;
    }
    if (!s) {
        if (now - lastNewHeadRigAt < 250) return null;       // rate-limit new rig scans
        lastNewHeadRigAt = now;
        s = HEAD_RIG_SCAN = { begin: begin, count: count, i: 0, head: -1, neck: -1, bestScore: 99, at: now };
    }
    while (s.i < s.count) {
        if (ctx && ctx.items > 0 && (ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8 || ctx.shouldYield())) {
            ctx.setCursor('headrig:' + s.i + '/' + s.count);
            return ORCH_PENDING_MAP;
        }
        var ii = s.i;
        var bp = u64(begin + ii * 0xA0 + 0x88);
        s.i = ii + 1;
        var nm = isPtr(bp) ? boneNameForBinfo(bp) : '';
        if (nm) {
            var lk = nm.toLowerCase();
            if (s.neck < 0 && /(^|[^a-z])neck([^a-z]|$)/.test(lk)) s.neck = ii;
            var sc = headBoneScore(lk);
            if (sc < s.bestScore) { s.bestScore = sc; s.head = ii; }
            if (sc <= 3) { s.i = s.count; break; }        // first head-like bone found: early stop
        }
        if (ctx && ctx.step()) {
            ctx.setCursor('headrig:' + s.i + '/' + s.count);
            return ORCH_PENDING_MAP;
        }
    }
    var info = finishHeadRigScan(s);
    HEAD_RIG_SCAN = null;
    return info;
}
function resolveHeadOnlySkeleton(rec, now) {
    if (!rec.modelObj || !isPtr(rec.native)) return false;
    if (isPtr(rec.skeletonNative) && rec.headOnlyBegin && rec.headOnlyCount &&
        now - (rec.lastHeadChainCheck || 0) < 1000) return true;
    if (!isPtr(rec.skeletonNative) && now - (rec.lastHeadSkelTry || 0) < 1000) return false;
    rec.lastHeadChainCheck = now;
    if (isPtr(rec.skeletonNative)) {
        var ch0 = skeletonChainFor(rec.skeletonNative);
        if (ch0 && ch0.begin === rec.headOnlyBegin && ch0.count === rec.headOnlyCount) return true;
        rec.lastHeadSkelTry = 0;
    }
    if (now - (rec.lastHeadSkelTry || 0) < 1000) return false;
    rec.lastHeadSkelTry = now;
    var mslots = rec.modelSlots;
    if (!mslots) {
        mslots = {};
        instanceCollect(rec.modelObj, ['model', '_skeleton'], mslots);
        rec.modelSlots = mslots;
    }
    var sw = mslots['_skeleton'] ? slotGet(mslots['_skeleton']) : null;
    var attrNative = isPtr(sw) ? resolveNativeFromWrapper(sw) : 0;
    var primary = entityPrimarySkeleton(rec);
    var cands = [primary, attrNative];
    if (!isPtr(primary) && !isPtr(attrNative)) {
        var others = entityOtherSkeletons(rec, 0);
        for (var k = 0; k < others.length; k++) cands.push(others[k]);
    }
    var chosen = 0, chosenChain = null, fallback = 0, fallbackChain = null;
    for (var i = 0; i < cands.length; i++) {
        var sk = cands[i];
        if (!isPtr(sk)) continue;
        var ch = skeletonChainFor(sk);
        if (!ch) continue;
        if (!fallback) { fallback = sk; fallbackChain = ch; }
        if (ch.count >= SKEL_MAJOR_MIN_BONES) { chosen = sk; chosenChain = ch; break; }
    }
    if (!chosen && fallback) { chosen = fallback; chosenChain = fallbackChain; }
    if (!chosen || !chosenChain) {
        rec.skeletonNative = 0; rec.skeletonSource = ''; rec.headOnlyBegin = 0; rec.headOnlyCount = 0;
        rec.boneBegin = 0; rec.boneCount = 0;
        rec.headLocal = null; rec.headLocalReady = false; rec.headPoint = null;
        return false;
    }
    rec.skeletonNative = chosen;
    rec.skeletonSource = skeletonSourceFor(rec, chosen);
    rec.headOnlyBegin = chosenChain.begin;
    rec.headOnlyCount = chosenChain.count;
    rec.boneBegin = chosenChain.begin;
    rec.boneCount = chosenChain.count;
    rec.headLocal = null; rec.neckLocal = null; rec.headLocalReady = false; rec.headLocalAt = 0;
    rec.headApprox = false; rec.headPoint = null;
    return true;
}
function refreshHeadOnlyLocal(rec, now, idx) {
    var head = null, neck = null, reads = 0;
    if (idx.head >= 0) { head = readBoneLocal(rec, idx.head); reads++; }
    var usedNeck = false;
    if (!head && idx.neck >= 0) {
        neck = readBoneLocal(rec, idx.neck); reads++;
        if (neck) { head = [neck[0], neck[1] + HEAD_NECK_OFFSET_Y, neck[2]]; usedNeck = true; }
    }
    rec.neckLocal = neck;
    rec.headLocal = head;
    rec.headApprox = usedNeck;
    rec.headLocalAt = now;
    rec.headLocalReady = !!head;
    readStats.lastHeadOnlyReads += reads;
    readStats.headOnlyReads += reads;
    readStats.headOnlyRefreshes++;
    return !!head;
}

// ---------------------------------------------------------------------------------------------------------
// asiocore entity properties (read-only): HP, name, faction, role_id, head_url, is_dying ...
// Chain (verified offline against the live Game memory layout, see worker-h report):
//   E+0x20 -> ds (0x28B entity data) -> ds+0x20 -> shared -> shared+0x10 -> P1
//   P1+0x18 -> V (area_map_custom_fix_props_simple: +0x18 slot array of 16B, +0x20 end)
//   P1+0x00 -> P2 -> P2+0x20 -> P3 (area_prop_index_obj::props_type)
//     P3+0x10 buckets, +0x18 nbuckets, +0x28 count (== slots)
//   map node (32B): { next, hash, key(PyUnicode*), prop_info* }
//   prop_info: +0x00 u32 slot, +0x04 u32 flags, +0x30 type_desc* (+0x08 declared tag)
//   slot (16B): +0x00 payload, +0x08 runtime tag:
//     0 = int64/bool, 1 = IEEE double, 2/5 = libc++ std::string*, 3/4 = CustomList/CustomMap/PyObject*
// NOTE: tag 2/5 payload is a 24-byte libc++ std::string object, NOT a PyUnicode: decode with propCppStringAt().
// ---------------------------------------------------------------------------------------------------------
// Dynamic property needs (fixes11 read gating): health/max_health only when showHpBar is ON, name/role/head/is_dying
// only when showNames is ON, faction only when useTeamPalette is ON. When none are needed the prop chain, class
// map and slot reads are skipped completely.
var PROP_WANT = [];
var PROP_WANT_KEY = '';
function updatePropNeeds() {
    var want = [];
    // Alive/dead/downed state is always tracked (even with HP bars/names OFF): dead players are excluded from
    // ESP draw/statistics immediately and AutoAim never targets dead (or downed unless enabled) entities.
    want.push('health', 'max_health', 'is_dying');
    if (cfg.showNames) want.push('name', 'ai_config_name', 'role_id', 'head_url');
    if (cfg.useTeamPalette) want.push('faction');
    PROP_WANT = want;
    PROP_WANT_KEY = want.join(',');
}
var PROP_CHAIN_TTL_MS = 3000;
var PROP_VTABLE_RVA_P3 = 0x5A712E0;   // area_prop_index_obj::props_type, live vptr - /Game base
var PROP_CLASS_MAPS = new Map();      // P3 -> {count, nb, names, nodes, at, ok}
var PROP_STATS = { mapBuilds: 0, mapFails: 0, chainFails: 0, slotReads: 0, healthReads: 0, healthFails: 0 };

// Decode a libc++ std::string at p (alternate layout: short data at p, size/flag byte at p+0x17; long form has
// data = u64(p), size = u64(p+8) and bit 7 set in byte p+0x17). Payload bytes are decoded as strict UTF-8 first
// (player names are UTF-8). When that fails the bytes are decoded as CP932/Shift-JIS (some bot names are stored
// in Shift-JIS): TextDecoder('shift_jis') when the JS engine has it, else a built-in ASCII/kana/digit table.
// Only when both fail is the lenient UTF-8 decoder (U+FFFD replacement) used, like before.
var SJIS_HIRA = '\u3041\u3042\u3043\u3044\u3045\u3046\u3047\u3048\u3049\u304a\u304b\u304c\u304d\u304e\u304f\u3050\u3051\u3052\u3053\u3054\u3055\u3056\u3057\u3058\u3059\u305a\u305b\u305c\u305d\u305e\u305f\u3060\u3061\u3062\u3063\u3064\u3065\u3066\u3067\u3068\u3069\u306a\u306b\u306c\u306d\u306e\u306f\u3070\u3071\u3072\u3073\u3074\u3075\u3076\u3077\u3078\u3079\u307a\u307b\u307c\u307d\u307e\u307f\u3080\u3081\u3082\u3083\u3084\u3085\u3086\u3087\u3088\u3089\u308a\u308b\u308c\u308d\u308e\u308f\u3090\u3091\u3092\u3093';
var SJIS_KATA = '\u30a1\u30a2\u30a3\u30a4\u30a5\u30a6\u30a7\u30a8\u30a9\u30aa\u30ab\u30ac\u30ad\u30ae\u30af\u30b0\u30b1\u30b2\u30b3\u30b4\u30b5\u30b6\u30b7\u30b8\u30b9\u30ba\u30bb\u30bc\u30bd\u30be\u30bf\u30c0\u30c1\u30c2\u30c3\u30c4\u30c5\u30c6\u30c7\u30c8\u30c9\u30ca\u30cb\u30cc\u30cd\u30ce\u30cf\u30d0\u30d1\u30d2\u30d3\u30d4\u30d5\u30d6\u30d7\u30d8\u30d9\u30da\u30db\u30dc\u30dd\u30de\u30df\u30e0\u30e1\u30e2\u30e3\u30e4\u30e5\u30e6\u30e7\u30e8\u30e9\u30ea\u30eb\u30ec\u30ed\u30ee\u30ef\u30f0\u30f1\u30f2\u30f3\u30f4\u30f5\u30f6';
var sjisDecoder = null, sjisDecoderInit = false;
function shiftJISDecoder() {
    if (sjisDecoderInit) return sjisDecoder;
    sjisDecoderInit = true;
    try { if (typeof TextDecoder === 'function') sjisDecoder = new TextDecoder('shift_jis', { fatal: true }); }
    catch (e) { sjisDecoder = null; }
    return sjisDecoder;
}
// Strict UTF-8 (RFC 3629): returns null on any invalid, overlong, surrogate or out-of-range sequence.
function decodeUTF8Strict(bytes) {
    var n = bytes.length, s = '', i = 0;
    while (i < n) {
        var c = bytes[i++];
        if (c < 0x80) { s += String.fromCharCode(c); continue; }
        var c1, c2, c3, cp;
        if (c >= 0xC2 && c <= 0xDF) {
            if (i >= n) return null;
            c1 = bytes[i++];
            if ((c1 & 0xC0) !== 0x80) return null;
            cp = ((c & 0x1F) << 6) | (c1 & 0x3F);
        } else if (c >= 0xE0 && c <= 0xEF) {
            if (i + 1 >= n) return null;
            c1 = bytes[i++]; c2 = bytes[i++];
            if ((c1 & 0xC0) !== 0x80 || (c2 & 0xC0) !== 0x80) return null;
            if (c === 0xE0 && c1 < 0xA0) return null;             // overlong
            if (c === 0xED && c1 >= 0xA0) return null;             // UTF-16 surrogates
            cp = ((c & 0x0F) << 12) | ((c1 & 0x3F) << 6) | (c2 & 0x3F);
        } else if (c >= 0xF0 && c <= 0xF4) {
            if (i + 2 >= n) return null;
            c1 = bytes[i++]; c2 = bytes[i++]; c3 = bytes[i++];
            if ((c1 & 0xC0) !== 0x80 || (c2 & 0xC0) !== 0x80 || (c3 & 0xC0) !== 0x80) return null;
            if (c === 0xF0 && c1 < 0x90) return null;              // overlong
            if (c === 0xF4 && c1 >= 0x90) return null;              // > U+10FFFF
            cp = ((c & 0x07) << 18) | ((c1 & 0x3F) << 12) | ((c2 & 0x3F) << 6) | (c3 & 0x3F);
            if (cp < 0x10000 || cp > 0x10FFFF) return null;
            cp -= 0x10000;
            s += String.fromCharCode(0xD800 | (cp >> 10), 0xDC00 | (cp & 0x3FF));
            continue;
        } else return null;
        s += String.fromCharCode(cp);
    }
    return s;
}
function decodeUTF8Lenient(bytes) {
    var s = '', i = 0;
    while (i < bytes.length) {
        var c = bytes[i++];
        if (c < 0x80) { s += String.fromCharCode(c); }
        else if (c >= 0xC0 && c < 0xE0 && i < bytes.length) {
            s += String.fromCharCode(((c & 0x1F) << 6) | (bytes[i++] & 0x3F));
        } else if (c >= 0xE0 && c < 0xF0 && i + 1 < bytes.length) {
            s += String.fromCharCode(((c & 0x0F) << 12) | ((bytes[i] & 0x3F) << 6) | (bytes[i + 1] & 0x3F));
            i += 2;
        } else if (c >= 0xF0 && i + 2 < bytes.length) {
            var cp = ((c & 0x07) << 18) | ((bytes[i] & 0x3F) << 12) | ((bytes[i + 1] & 0x3F) << 6) | (bytes[i + 2] & 0x3F);
            i += 3;
            if (cp >= 0x10000 && String.fromCodePoint) {
                cp -= 0x10000;
                s += String.fromCharCode(0xD800 | (cp >> 10), 0xDC00 | (cp & 0x3FF));
            } else { s += '\uFFFD'; }
        } else { s += '\uFFFD'; }
    }
    return s;
}
function sjisDoubleByteFallback(code) {
    if (code === 0x8140) return '\u3000';
    if (code === 0x8141) return '\u3001';
    if (code === 0x8142) return '\u3002';
    if (code === 0x8145) return '\u30FB';
    if (code === 0x815B) return '\u30FC';
    if (code === 0x815C) return '\u2015';
    if (code === 0x815D) return '\u2010';
    if (code >= 0x824F && code <= 0x8258) return String.fromCharCode(0xFF10 + (code - 0x824F));
    if (code >= 0x8260 && code <= 0x8279) return String.fromCharCode(0xFF21 + (code - 0x8260));
    if (code >= 0x8281 && code <= 0x829A) return String.fromCharCode(0xFF41 + (code - 0x8281));
    if (code >= 0x829F && code <= 0x82F1) return SJIS_HIRA.charAt(code - 0x829F);
    if (code >= 0x8340 && code <= 0x8396) return SJIS_KATA.charAt(code - 0x8340);
    return '\uFFFD';
}
function decodeShiftJISFallback(bytes) {
    var n = bytes.length, s = '', i = 0;
    while (i < n) {
        var b = bytes[i++];
        if (b < 0x80) { s += String.fromCharCode(b); continue; }
        if (b >= 0xA1 && b <= 0xDF) { s += String.fromCharCode(0xFF61 + (b - 0xA1)); continue; }
        if ((b >= 0x81 && b <= 0x9F) || (b >= 0xE0 && b <= 0xFC)) {
            if (i >= n) return null;
            var b2 = bytes[i++];
            if (!((b2 >= 0x40 && b2 <= 0x7E) || (b2 >= 0x80 && b2 <= 0xFC))) return null;
            s += sjisDoubleByteFallback((b << 8) | b2);
            continue;
        }
        return null;
    }
    return s;
}
function decodeShiftJIS(bytes) {
    if (!bytes || !bytes.length) return '';
    var dec = shiftJISDecoder();
    if (dec) { try { return dec.decode(bytes); } catch (e) {} }
    return decodeShiftJISFallback(bytes);
}
function propCppStringAt(p) {
    if (!isPtr(p)) return null;
    var h = blob(p, 0x18);
    if (!h) return null;
    var flag = h[0x17], data = p, ln;
    if (flag & 0x80) { data = le64(h, 0); ln = le64(h, 8); }
    else { ln = flag & 0x7F; }
    if (!(ln >= 0) || ln > 256 || !isPtr(data)) return null;
    if (ln === 0) return '';
    var bytes = blob(data, ln);
    if (!bytes) return null;
    var strict = decodeUTF8Strict(bytes);
    if (strict !== null) return strict;
    var sjis = decodeShiftJIS(bytes);
    if (sjis !== null) return sjis;
    return decodeUTF8Lenient(bytes);
}

function propResolveChain(E) {
    if (!isPtr(E)) return null;
    var ds = u64(E + 0x20);
    if (!isPtr(ds)) return null;
    var shared = u64(ds + 0x20);
    if (!isPtr(shared)) return null;
    var P1 = u64(shared + 0x10);
    if (!isPtr(P1)) return null;
    var V = u64(P1 + 0x18), P2 = u64(P1 + 0x00);
    if (!isPtr(V) || !isPtr(P2)) return null;
    var arr = u64(V + 0x18), end = u64(V + 0x20);
    if (!isPtr(arr) || !isPtr(end) || end <= arr) return null;
    var slots = Math.floor((end - arr) / 16);
    if (slots < 1 || slots > 8192) return null;
    var P3 = u64(P2 + 0x20);
    if (!isPtr(P3)) return null;
    var vt = u64(P3 + 8);
    if (BASE && isPtr(vt) && (vt - BASE) !== PROP_VTABLE_RVA_P3) return null;
    var count = u64(P3 + 0x28), nb = u64(P3 + 0x18), buckets = u64(P3 + 0x10);
    if (!isPtr(buckets) || !nb || nb > 20000 || count !== slots) return null;
    return { E: E, ds: ds, shared: shared, P1: P1, V: V, arr: arr, slots: slots, P2: P2, P3: P3,
        count: count, nb: nb, buckets: buckets, at: Date.now() };
}

// Traverse the class property-index hash map once per class (P3) and cache only the wanted names.
// Sliceable class property-index hash map walk. Cached per P3; a build in progress is stored in PROP_MAP_STATE with
// bucket/chain cursors and resumed on the next slice/tick (returns ORCH_PENDING_MAP when ctx yields).
function propClassMap(P3, nb, buckets, count) {
    var ctx = (arguments.length >= 6) ? arguments[5] : null;
    var wantKey = PROP_WANT_KEY;
    if (!wantKey) return { count: count, nb: nb, wantKey: '', names: {}, nodes: 0, ok: false, at: Date.now() };
    var hit = PROP_CLASS_MAPS.get(P3);
    if (hit && hit.count === count && hit.nb === nb && hit.wantKey === wantKey && (hit.ok || Date.now() - hit.at < 5000)) return hit;
    var nowMs = Date.now();
    var st = PROP_MAP_STATE;
    if (!st || st.P3 !== P3 || st.nb !== nb || st.buckets !== buckets || st.count !== count || st.wantKey !== wantKey) {
        if (ctx && (ctx.remainingReads() < 12 || ctx.hardReadsLeft() < 12)) {
            if (!ctx.yieldReason) ctx.yield('reads');
            return ORCH_PENDING_MAP;
        }
        var info = { count: count, nb: nb, wantKey: wantKey, names: {}, nodes: 0, ok: false, at: nowMs };
        var bb = blob(buckets, nb * 8);
        if (!bb) {
            PROP_STATS.mapFails++;
            PROP_CLASS_MAPS.set(P3, info);
            return info;
        }
        var want = {};
        for (var w = 0; w < PROP_WANT.length; w++) want[PROP_WANT[w]] = true;
        st = PROP_MAP_STATE = { P3: P3, nb: nb, buckets: buckets, count: count, wantKey: wantKey, bb: bb, want: want,
            remaining: PROP_WANT.length, seen: new Set(), bi: 0, node: 0, chain: 0, info: info };
    }
    if (ctx && (ctx.shouldYield() || ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8)) return ORCH_PENDING_MAP;
    var info = st.info;
    while (st.bi < st.nb && st.remaining > 0) {
        var node = st.node;
        if (!node) {
            node = le64(st.bb, st.bi * 8);
            if (!isPtr(node)) { st.bi++; continue; }
        }
        while (isPtr(node) && !st.seen.has(node) && st.chain < 4000) {
            st.seen.add(node); st.chain++; info.nodes++;
            var qw = blob(node, 0x20);
            if (!qw) { node = 0; break; }
            var nxt = le64(qw, 0), key = le64(qw, 0x10), pi = le64(qw, 0x18);
            if (!isPtr(key) || !isPtr(pi)) { node = 0; break; }
            var name = keyNameOf(key);
            if (name === null) name = pyUnicode(key, 96);
            if (name !== null && st.want[name] && !info.names[name]) {
                var piq = blob(pi, 8);
                if (piq) {
                    var td = u64(pi + 0x30);
                    var tdTag = null;
                    if (isPtr(td)) { var tb = u8(td + 8); if (tb !== null) tdTag = tb; }
                    info.names[name] = { slot: le32(piq, 0), flags: le32(piq, 4), tdTag: tdTag };
                    st.remaining--;
                    PROP_STATS.slotReads++;
                }
            }
            node = nxt;
            st.node = node;
            if (st.remaining <= 0) break;
            if (ctx && ctx.step()) {
                st.node = node;
                ctx.setCursor('propmap:' + st.bi + ':' + st.chain);
                return ORCH_PENDING_MAP;
            }
        }
        if (st.remaining <= 0) break;
        // Chain ended (null/garbage/cycle) or hit the 4000-node cap: advance to the next bucket.
        if (!isPtr(node) || st.seen.has(node) || st.chain >= 4000) { st.node = 0; st.bi++; }
        if (ctx && (ctx.shouldYield() || ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8)) {
            ctx.setCursor('propmap:' + st.bi + ':' + st.chain);
            return ORCH_PENDING_MAP;
        }
    }
    // Usable when at least one of the currently needed properties was found.
    info.ok = Object.keys(info.names).length > 0;
    if (!info.ok) PROP_STATS.mapFails++;
    PROP_STATS.mapBuilds++;
    PROP_CLASS_MAPS.set(P3, info);
    if (PROP_CLASS_MAPS.size > 16) { var first = PROP_CLASS_MAPS.keys().next().value; PROP_CLASS_MAPS.delete(first); }
    PROP_MAP_STATE = null;
    return info;
}

// Read one slot. Returns {value, tag, slot, declaredTag, flags} or null.
function propReadSlot(chain, ent) {
    if (!ent || ent.slot === undefined || ent.slot >= chain.slots) return null;
    var raw = blob(chain.arr + ent.slot * 16, 16);
    if (!raw) return null;
    var tag = raw[8], payload = le64(raw, 0), value = null;
    if (tag === 0) {
        var lo = le32(raw, 0), hi = le32(raw, 4);
        value = hi >= 0x80000000 ? (hi - 4294967296) * 4294967296 + lo : hi * 4294967296 + lo;
    } else if (tag === 1) {
        var dv = new DataView(raw.buffer, raw.byteOffset, 8);
        value = dv.getFloat64(0, true);
    } else if (tag === 2 || tag === 5) {
        value = propCppStringAt(payload);
    } else if (tag === 3 || tag === 4) {
        value = { ptr: payload, type: payload ? objTypeName(payload) : '' };
    }
    return { value: value, tag: tag, declaredTag: ent.tdTag, slot: ent.slot, flags: ent.flags };
}

function propEnsureChain(rec, now) {
    if (rec.propChain && (now - rec.propChain.at) < PROP_CHAIN_TTL_MS) return true;
    var ch = propResolveChain(rec.ptr);
    if (!ch) { rec.propChain = null; PROP_STATS.chainFails++; return false; }
    rec.propChain = ch;
    return true;
}

function applyHealthReading(rec, hp, mhp, nowMs) {
    if (hp === null || hp === undefined || !fin(hp)) {
        rec.hasHp = false; rec.propHealth = null; rec.propMaxHealth = null;
        return;
    }
    if (nowMs === undefined || nowMs === null) nowMs = Date.now();
    rec.propHealth = hp;
    rec.propMaxHealth = (mhp !== null && mhp !== undefined && fin(mhp)) ? mhp : null;
    if (hp > 0) {
        rec.zeroHpSince = 0;
        rec.hasHp = true;
        rec.alive = true;
        if (rec.propMaxHealth !== null && rec.propMaxHealth > 0) rec.hp = clamp(hp / rec.propMaxHealth, 0, 1);
        else rec.hp = 1;
        return;
    }
    // HP == 0: treat as dead only after it has been stably 0 for 300 ms and the record is at least 300 ms old;
    // a just-spawned entity can report 0/null health for a moment while its properties sync. Once confirmed,
    // ESP/AutoAim exclude the entity immediately (no extra 1 s draw delay).
    if (!rec.zeroHpSince) rec.zeroHpSince = nowMs;
    var stableZero = (nowMs - rec.zeroHpSince) >= 300 && (nowMs - (rec.initAt || 0)) >= 300;
    rec.hasHp = true; rec.hp = 0;
    rec.alive = !stableZero;
    if (stableZero) rec.deadAt = rec.deadAt || nowMs;
}

// Called every second from entityStaticUpdate(): refresh the chain, class map and the slow-changing properties.
function entityPropsUpdate(rec, now, ctx) {
    var wantNames = !!cfg.showNames, wantTeam = !!cfg.useTeamPalette;
    if (!propEnsureChain(rec, now)) {
        rec.propChain = null; rec.propMapOk = false; rec.propMapNames = null;
        rec.hasHp = false; rec.propHealth = null; rec.propMaxHealth = null;
        rec.propName = ''; rec.name = wantNames ? (rec.oriName || '') : '';
        rec.roleId = ''; rec.headUrl = ''; rec.isDying = false; rec.downed = false; rec.downedKnown = false;
        rec.faction = null; rec.hasTeam = false; rec.team = 0; rec.teamFromFaction = false;
        return;
    }
    var ch = rec.propChain;
    var cm = propClassMap(ch.P3, ch.nb, ch.buckets, ch.count, now, ctx || null);
    if (cm === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
    rec.propMapOk = cm.ok; rec.propMapNames = cm.names;
    if (!cm.ok) {
        rec.hasHp = false; rec.propHealth = null; rec.propMaxHealth = null;
        rec.propName = ''; rec.name = wantNames ? (rec.oriName || '') : '';
        rec.roleId = ''; rec.headUrl = ''; rec.isDying = false; rec.downed = false; rec.downedKnown = false;
        rec.faction = null; rec.hasTeam = false; rec.team = 0; rec.teamFromFaction = false;
        return;
    }
    var names = cm.names;
    // health / max_health / is_dying are always read (state tracking for fast death exclusion + AutoAim).
    var hs = propReadSlot(ch, names['health']);
    var ms = propReadSlot(ch, names['max_health']);
    var hp = (hs && typeof hs.value === 'number' && fin(hs.value)) ? hs.value : null;
    var mhp = (ms && typeof ms.value === 'number' && fin(ms.value)) ? ms.value : null;
    if (hs) PROP_STATS.healthReads++;
    applyHealthReading(rec, hp, mhp, now);
    rec.lastHealthRead = now;
    var ds = propReadSlot(ch, names['is_dying']);
    if (ds && typeof ds.value === 'number' && fin(ds.value)) {
        rec.isDying = ds.value !== 0; rec.downed = rec.isDying; rec.downedKnown = true;
    } else {
        rec.isDying = false; rec.downed = false; rec.downedKnown = false;
    }
    if (wantTeam) {
        // faction (int, default -1 = unset): palette key when >= 0; fall back to instance attrs (team/faction)
        // which entityStaticUpdate only collects when useTeamPalette is ON.
        rec.faction = null; rec.hasTeam = false; rec.team = 0; rec.teamFromFaction = false;
        var fs = propReadSlot(ch, names['faction']);
        if (fs && typeof fs.value === 'number' && fin(fs.value)) {
            rec.faction = Math.round(fs.value);
            if (fs.value >= 0) { rec.hasTeam = true; rec.team = Math.round(fs.value); rec.teamFromFaction = true; }
        }
        if (rec.faction === null && rec.attrFaction !== null && rec.attrFaction !== undefined) {
            rec.faction = rec.attrFaction;
            if (rec.faction >= 0) { rec.hasTeam = true; rec.team = rec.faction; rec.teamFromFaction = true; }
        } else if (rec.faction === null && rec.attrTeam !== null && rec.attrTeam !== undefined && rec.attrTeam >= 0) {
            rec.hasTeam = true; rec.team = rec.attrTeam;
        }
    } else {
        rec.faction = null; rec.hasTeam = false; rec.team = 0; rec.teamFromFaction = false;
    }
    if (wantNames) {
        // name (tag 2 std::string), then ai_config_name (bots), then instance-dict ori_name.
        var propName = '';
        var ns = propReadSlot(ch, names['name']);
        if (ns && typeof ns.value === 'string' && ns.value.length) propName = ns.value.slice(0, 64);
        if (!propName) {
            var as = propReadSlot(ch, names['ai_config_name']);
            if (as && typeof as.value === 'string' && as.value.length) propName = as.value.slice(0, 64);
        }
        rec.propName = propName;
        rec.name = propName || rec.oriName || '';
        var rs = propReadSlot(ch, names['role_id']);
        rec.roleId = (rs && typeof rs.value === 'string') ? rs.value.slice(0, 64) : '';
        var us = propReadSlot(ch, names['head_url']);
        rec.headUrl = (us && typeof us.value === 'string') ? us.value.slice(0, 128) : '';
    } else {
        rec.propName = ''; rec.name = ''; rec.roleId = ''; rec.headUrl = '';
    }
}

// Per-tick HP read (2 x 16-byte slot reads; cheap enough for 10-20 Hz). Returns null when the chain/map is not
// ready or the health slot is missing/unreadable.
function entityReadHealth(rec, now) {
    var ch = rec.propChain;
    if (!ch || !rec.propMapOk || !rec.propMapNames) return null;
    var ent = rec.propMapNames['health'];
    if (!ent) { PROP_STATS.healthFails++; return null; }
    var hs = propReadSlot(ch, ent);
    if (!hs || typeof hs.value !== 'number' || !fin(hs.value)) { PROP_STATS.healthFails++; return null; }
    var ms = rec.propMapNames['max_health'] ? propReadSlot(ch, rec.propMapNames['max_health']) : null;
    PROP_STATS.healthReads++;
    var ds = rec.propMapNames['is_dying'] ? propReadSlot(ch, rec.propMapNames['is_dying']) : null;
    return {
        hp: hs.value, max: (ms && typeof ms.value === 'number' && fin(ms.value)) ? ms.value : null,
        downedKnown: !!(ds && typeof ds.value === 'number' && fin(ds.value)),
        isDying: !!(ds && typeof ds.value === 'number' && fin(ds.value) && ds.value !== 0)
    };
}

function refreshEntityHealth(rec) {
    var h = entityReadHealth(rec, 0);
    if (!h) return;
    applyHealthReading(rec, h.hp, h.max, Date.now());
    if (h.downedKnown) { rec.isDying = h.isDying; rec.downed = h.isDying; rec.downedKnown = true; }
}

// ---------------------------------------------------------------------------------------------------------
// Entity records
// ---------------------------------------------------------------------------------------------------------
// HP / name / faction are asiocore entity properties (see the property block above); only real instance-dict
// attributes are collected here.
// Instance attributes are collected differentially (fixes11): always model / is_in_team / id / bot flags;
// ori_name only when showNames is ON; team/faction candidates only when useTeamPalette is ON.
var ENT_ATTRS_BASE = ['is_in_team', 'model', 'is_robot', 'IsRobot', 'robot', 'is_bot', 'IsBot',
    'IsAvatar', 'IsPlayer', 'id'];
var ENT_ATTRS = ENT_ATTRS_BASE.slice();
function updateAttrNeeds() {
    var a = ENT_ATTRS_BASE.slice();
    if (cfg.showNames) a.push('ori_name');
    if (cfg.useTeamPalette) a.push('team', 'faction');
    ENT_ATTRS = a;
}
var lastDrawnItems = [];

function isAvatarTypeName(n) {
    if (!n) return false;
    if (n === 'CombatAvatar' || n === 'PlayerCombatAvatar' || n === 'PlayerAvatar') return true;
    if (n.indexOf('Avatar') >= 0 && n.indexOf('Component') < 0 && n.indexOf('Model') < 0 && n.indexOf('Info') < 0 && n.indexOf('Widget') < 0) return true;
    if (n.indexOf('Robot') >= 0 || n.indexOf('robot') >= 0) return true;
    return false;
}

function objTypeName(obj) {
    if (!isPtr(obj)) return '';
    // Read ob_type every time: Python recycles heap addresses, so caching a type name by object address can
    // return a stale type for a new object at the same address (type names themselves stay cached by type ptr).
    var tp = u64(obj + 8);
    if (!isPtr(tp)) return '';
    var t = typeInfoAt(tp);
    return t ? t.name : '';
}

// Class-level boolean flags (CombatAvatar: IsAvatar True / IsRobot False, HelenBattleRoyaleRobot: IsRobot True,
// IsBattleRoyalRobot True, ...). They live in the type dicts, not in the instance dict, so walk the type MRO
// (tp_base @+0x100) once per type and cache the booleans. is_human_robot is a property (not a plain bool) and
// cannot be evaluated without calling into the game, so it is ignored here.
var META_ATTRS = ['IsRobot', 'IsBattleRoyalRobot', 'IsAvatar', 'IsPlayer', 'is_human_robot', 'IsCombatAvatar'];
function typeMetaForType(tp) {
    if (!isPtr(tp)) return null;
    if (typeMetaCache.has(tp)) return typeMetaCache.get(tp);
    var found = {};
    var cur = tp;
    var classesRead = 0;
    for (var depth = 0; isPtr(cur) && depth < 8; depth++) {
        var t = typeInfoAt(cur);
        if (!t || !isPtr(t.tpDict)) break;
        var slots = {};
        var got = dictCollect(t.tpDict, META_ATTRS, slots);
        if (got > 0) classesRead++;
        for (var i = 0; i < META_ATTRS.length; i++) {
            var k = META_ATTRS[i];
            if (found.hasOwnProperty(k) || k === 'is_human_robot') continue;
            var slot = slots[k];
            if (!slot) continue;
            var v = slotGet(slot);
            if (!isPtr(v)) continue;
            var vt = typeInfo(v);
            if (!vt || vt.name !== 'bool') continue;      // a property/getset descriptor: not a constant flag
            var b = pyTruthy(v);
            if (b !== null) found[k] = !!b;
        }
        var base = u64(cur + 0x100);
        if (!isPtr(base) || base === cur) break;
        cur = base;
    }
    var meta = {
        isRobot: found.IsRobot === true,
        isBattleRobot: found.IsBattleRoyalRobot === true,
        isAvatar: found.hasOwnProperty('IsAvatar') ? found.IsAvatar : null,
        isPlayer: found.IsPlayer === true
    };
    if (classesRead > 0) typeMetaCache.set(tp, meta);   // only cache when a class dict was actually read
    return meta;
}
function typeMetaFor(obj) {
    if (!isPtr(obj)) return null;
    var tp = u64(obj + 8);
    return isPtr(tp) ? typeMetaForType(tp) : null;
}

function avatarCandidatesFromDict(dictPtr, maxEntries) {
    if (!isPtr(dictPtr)) return [];
    var entries = dictEntries(dictPtr);
    if (!entries) return [];
    var hit = candidateCache.get(dictPtr);
    if (hit && hit.scanSeq === entries.scanSeq && hit.version === entries.version && hit.keys === entries.keys && hit.values === entries.values && hit.used === entries.used) return hit.avatars;
    var arr = [];
    var byVal = new Map();
    var prev = hit && hit.byVal ? hit.byVal : null;
    var n = Math.min(entries.entries.length, maxEntries);
    for (var i = 0; i < n; i++) {
        var e = entries.entries[i];
        if (!isPtr(e.val)) continue;
        // The same value pointer + key object in the dict means the same live object, so its type is unchanged
        // and need not be re-read. New/changed entries read ob_type (one fast read) to detect recycled addresses.
        var old = prev ? prev.get(e.val) : null;
        var tn = (old && old.key === e.key) ? old.tn : objTypeName(e.val);
        byVal.set(e.val, { key: e.key, tn: tn });
        if (!isAvatarTypeName(tn)) continue;
        arr.push({ ptr: e.val, key: e.key, typeName: tn });
    }
    candidateCache.set(dictPtr, { version: entries.version, keys: entries.keys, values: entries.values, used: entries.used, scanSeq: entries.scanSeq, avatars: arr, byVal: byVal, at: Date.now() });
    if (candidateCache.size > 128) { var oldestCand = candidateCache.keys().next().value; if (oldestCand !== undefined) candidateCache.delete(oldestCand); }
    return arr;
}

// Candidate enumeration (P3) as a resumable step machine: AOI dicts + lookup_entities index are scanned at ~10 Hz
// (150 ms throttle, same as before) with per-entry cursors so large dicts / many entity entries are sliced across
// ticks by the scheduler budget. The previous complete candidate list stays published until a new pass completes.
var GATHER_SRC_DEFS = [
    { key: 'avatarsDict', max: 64 },
    { key: 'entitiesDict', max: 1024 },
    { key: 'robotsDict', max: 256 }
];
function gatherSourceStart(dictPtr, maxEntries, g) {
    if (!isPtr(dictPtr)) return null;
    var entries = dictEntries(dictPtr);
    if (!entries) return null;
    var hit = candidateCache.get(dictPtr);
    if (hit && hit.scanSeq === entries.scanSeq && hit.version === entries.version && hit.keys === entries.keys && hit.values === entries.values && hit.used === entries.used) {
        var arr = hit.avatars || [];
        for (var a = 0; a < arr.length; a++) {
            var c0 = arr[a];
            if (!c0 || !isPtr(c0.ptr) || g.seen.has(c0.ptr)) continue;
            g.seen.add(c0.ptr);
            g.out.push(c0);
        }
        return null;
    }
    return { kind: 'dict', dictPtr: dictPtr, maxEntries: maxEntries, entries: entries, i: 0, arr: [], byVal: new Map(),
        prev: hit && hit.byVal ? hit.byVal : null, at: Date.now() };
}
function gatherCandidatesStep(now, ctx) {
    // Gather the AOI object list at ~10 Hz instead of every tick: option dict headers/entries cost many small reads.
    if (!candidateGatherState && candidateGatherList.length && (now - candidateGatherAt) < 150) return true;
    var g = candidateGatherState;
    if (!g) g = candidateGatherState = { out: [], seen: new Set(), phase: 'dicts', srcIdx: 0, cur: null, lookupEntries: null, lookupI: 0, startedAt: now };
    function pushCand(ptr, key, tn) {
        if (!isPtr(ptr) || g.seen.has(ptr)) return;
        g.seen.add(ptr);
        g.out.push({ ptr: ptr, key: key, typeName: tn });
    }
    while (true) {
        if (g.cur) {
            var src = g.cur;
            var lim = Math.min(src.entries.entries.length, src.maxEntries);
            while (src.i < lim) {
                if (ctx && ctx.items > 0 && (ctx.remainingReads() < 4 || ctx.hardReadsLeft() < 4)) {
                    if (!ctx.yieldReason) ctx.yield('reads');
                    ctx.setCursor('gather:' + g.phase + ':' + g.srcIdx + ':' + src.i);
                    return ORCH_CONTINUE;
                }
                var e = src.entries.entries[src.i];
                if (isPtr(e.val)) {
                    // The same value pointer + key object in the dict means the same live object, so its type is
                    // unchanged and need not be re-read. New/changed entries read ob_type (one fast read).
                    var old = src.prev ? src.prev.get(e.val) : null;
                    var tn = (old && old.key === e.key) ? old.tn : objTypeName(e.val);
                    src.byVal.set(e.val, { key: e.key, tn: tn });
                    if (isAvatarTypeName(tn)) {
                        src.arr.push({ ptr: e.val, key: e.key, typeName: tn });
                        pushCand(e.val, e.key, tn);
                    }
                }
                src.i++;
                if (ctx && ctx.step()) {
                    ctx.setCursor('gather:' + g.phase + ':' + g.srcIdx + ':' + src.i);
                    return ORCH_CONTINUE;
                }
            }
            candidateCache.set(src.dictPtr, { version: src.entries.version, keys: src.entries.keys, values: src.entries.values, used: src.entries.used, scanSeq: src.entries.scanSeq, avatars: src.arr, byVal: src.byVal, at: Date.now() });
            if (candidateCache.size > 128) { var oldestCand = candidateCache.keys().next().value; if (oldestCand !== undefined) candidateCache.delete(oldestCand); }
            g.cur = null;
            continue;
        }
        if (g.phase === 'dicts') {
            if (g.srcIdx < GATHER_SRC_DEFS.length) {
                var def = GATHER_SRC_DEFS[g.srcIdx];
                g.srcIdx++;
                g.cur = gatherSourceStart(spaceState[def.key], def.max, g);
                continue;
            }
            // space.lookup_entities is a defaultdict(type name -> {id: entity}) index of the same AOI entities.
            g.phase = 'lookup';
            g.lookupI = 0;
            g.lookupEntries = [];
            if (isPtr(spaceState.lookupDict)) {
                var lk = dictEntries(spaceState.lookupDict);
                if (lk && lk.entries) g.lookupEntries = lk.entries.slice();
            }
            if (ctx && ctx.step()) { ctx.setCursor('gather:lookup:0'); return ORCH_CONTINUE; }
            continue;
        }
        if (g.phase === 'lookup') {
            if (g.lookupI >= g.lookupEntries.length) { g.phase = 'done'; continue; }
            var le = g.lookupEntries[g.lookupI];
            g.lookupI++;
            if (isPtr(le.val)) {
                if (ctx && ctx.items > 0 && (ctx.remainingReads() < 4 || ctx.hardReadsLeft() < 4)) {
                    g.lookupI--;
                    if (!ctx.yieldReason) ctx.yield('reads');
                    ctx.setCursor('gather:lookup:' + g.lookupI);
                    return ORCH_CONTINUE;
                }
                var kn = keyNameOf(le.key);
                if (kn && isAvatarTypeName(kn)) {
                    if (ctx && ctx.step()) { g.lookupI--; ctx.setCursor('gather:lookup:' + g.lookupI); return ORCH_CONTINUE; }
                    g.cur = gatherSourceStart(le.val, 1024, g);
                } else if (ctx && ctx.step()) { ctx.setCursor('gather:lookup:' + g.lookupI); return ORCH_CONTINUE; }
            }
            continue;
        }
        break;
    }
    // Always cache the latest result (including an empty list) for the 150 ms throttle window: an empty scan must
    // not fall back to returning a previous non-empty list, and repeated empty ticks must not rescan every tick.
    candidateGatherAt = Date.now();
    candidateGatherList = g.out;
    activeCandidatePtrs = new Set();
    for (var __a = 0; __a < g.out.length; __a++) activeCandidatePtrs.add(g.out[__a].ptr);
    candidateGatherState = null;
    return true;
}
function gatherCandidates() {
    // Legacy synchronous wrapper (recovery helpers/status/tests): run the step machine to completion.
    var guard = 0;
    while (gatherCandidatesStep(Date.now(), null) !== true) { if (++guard > 16) break; }
    return candidateGatherList;
}

function isSelfAvatar(ptr, tn) {
    if (isPtr(selfState.obj) && ptr === selfState.obj) return true;
    if (tn === 'PlayerCombatAvatar' || tn === 'PlayerAvatar') return true;
    return false;
}

function initRecord(cand) {
    var tn = cand.typeName || objTypeName(cand.ptr);
    // Self types are never drawn or classified, so skip scanning their (very large) class dicts.
    var meta = (tn === 'PlayerCombatAvatar' || tn === 'PlayerAvatar') ? null : typeMetaFor(cand.ptr);
    var nameRobot = (tn.indexOf('Robot') >= 0 || tn.indexOf('robot') >= 0 || tn.indexOf('Bot') >= 0);
    var metaRobot = !!(meta && (meta.isRobot || meta.isBattleRobot));
    var rec = {
        ptr: cand.ptr, key: cand.key || 0, typeName: tn, id: '',
        slots: {}, resolved: false, initAt: Date.now(), firstSeenAt: Date.now(), resolvedAt: 0, resolveDelayMs: -1, zeroHpSince: 0,
        isSelf: isSelfAvatar(cand.ptr, tn),
        baseBot: nameRobot || metaRobot, robotFlag: false, isBot: nameRobot || metaRobot,
        isTeammate: false, isEnemy: false, inTeamKnown: false, isInTeam: false,
        hasTeam: false, team: 0, name: '', oriName: '', hasHp: false, hp: 0, alive: true,
        propChain: null, propMapOk: false, propMapNames: null, propHealth: null, propMaxHealth: null,
        propName: '', faction: null, teamFromFaction: false, roleId: '', headUrl: '', isDying: false, downed: false, downedKnown: false, deadAt: 0, lastHealthRead: 0,
        lastPropsRead: 0, propWantKey: '', attrTeam: null, attrFaction: null,
        modelRaw: 0, modelObj: 0, modelSlots: null, modelResolved: false, lastModelTry: 0, lastModelSlots: 0,
        wrapperPtr: 0, native: 0, rot: null,
        skeletonWrapper: 0, skeletonNative: 0, skeletonAttrNative: 0, skeletonCompNative: 0,
        skeletonSource: '', skelSig: '', headApprox: false,
        boneBegin: 0, boneCount: 0, boneIdx: null, boneResolved: false,
        boneMap: null, boneOrder: null, boneLocals: null, boneLocalAt: 0, boneLocalReady: false,
        lastSkelTry: 0, lastSkelCheck: 0,
        lastStatic: 0, hasWorld: false, world: null, worldAt: 0, vel: [0, 0, 0], velValid: false, velResetAt: 0, velResetReason: '',
        predWorld: null, predActive: false, projRaw: null, rawInFront: false, rawOnScreen: false, rawOnScreenMargin: false,
        dist: 0, proj: null, inFront: false, onScreen: false, onScreenMargin: false,
        lastSeen: Date.now()
    };
    if (isPtr(cand.key)) {
        var kn = keyNameOf(cand.key);
        if (typeof kn === 'string') rec.id = kn;
    }
    if (!rec.id) rec.id = 'av_' + cand.ptr.toString(16);
    entityCache.set(cand.ptr, rec);
    return rec;
}

function resetModelResolution(rec) {
    rec.modelResolved = false;
    rec.lastModelTry = 0;
    rec.modelObj = 0; rec.modelSlots = null;
    rec.wrapperPtr = 0; rec.native = 0;
    rec.skeletonWrapper = 0; rec.skeletonNative = 0; rec.skeletonAttrNative = 0; rec.skeletonCompNative = 0;
    rec.skeletonSource = ''; rec.skelSig = '';
    invalidateSkeleton(rec);
    rec.lastSkelTry = 0;
}

function entityStaticUpdate(rec, now) {
    // New or unresolved entities: re-collect model/is_in_team slots every 250 ms so a placeholder that is replaced by
    // the real *Model is resolved immediately instead of waiting up to 1.5-2.5 s for the slow static refresh.
    var unresolvedNow = !rec.modelResolved || !isPtr(rec.native) || !rec.hasWorld;
    var newFast = (now - (rec.initAt || now)) < 3000;
    var staticInterval = (unresolvedNow || newFast) ? 250 : 1500;
    if (now - (rec.lastStatic || 0) < staticInterval) return;
    rec.lastStatic = now;
    // Re-collect the attribute slots once a second. The instance dict can resize or turn inline values into a
    // materialised __dict__, which moves the value slots; a cached (key pointer, value slot) pair would then
    // silently return stale values or fail forever.
    rec.slots = {};
    instanceCollect(rec.ptr, ENT_ATTRS, rec.slots);
    var slots = rec.slots;
    function sv(name) { return slots[name] ? slotGet(slots[name]) : null; }
    rec.inTeamKnown = false; rec.isInTeam = false; rec.robotFlag = false;
    var v = sv('is_in_team');
    if (v !== null && isPtr(v)) {
        var b = pyTruthy(v);
        if (b !== null) { rec.inTeamKnown = true; rec.isInTeam = b; }
    }
    // Re-read the model attribute every second: placeholders (GObject/NoneType) or a swapped model must trigger a
    // fresh resolution; the Python type is verified again in entityResolveModel.
    v = sv('model');
    var mv = isPtr(v) ? v : 0;
    if (mv !== rec.modelRaw) { resetModelResolution(rec); rec.modelRaw = mv; }
    if (!rec.modelResolved) rec.lastModelTry = 0;   // fresh slots -> try model resolution immediately this tick
    if (cfg.showNames) {
        v = sv('ori_name');
        if (v !== null && isPtr(v)) {
            if (typeName(v) === 'str') {
                var os = pyUnicode(v, 64);
                if (os) rec.oriName = os;
            }
        }
    } else {
        rec.oriName = ''; rec.name = ''; rec.propName = '';
    }
    rec.attrTeam = null; rec.attrFaction = null;
    if (cfg.useTeamPalette) {
        v = sv('team');
        if (v !== null && isPtr(v)) { var tv = pyNumber(v); if (tv !== null) rec.attrTeam = Math.round(tv); }
        v = sv('faction');
        if (v !== null && isPtr(v)) { var fvAttr = pyNumber(v); if (fvAttr !== null) rec.attrFaction = Math.round(fvAttr); }
    }
    var rkeys = ['is_robot', 'IsRobot', 'robot', 'is_bot', 'IsBot'];
    for (var k = 0; k < rkeys.length; k++) {
        v = sv(rkeys[k]);
        if (v === null || !isPtr(v)) continue;
        var rb = pyTruthy(v);
        if (rb !== null) { rec.robotFlag = rb; if (rb) rec.isBot = true; }
    }
    rec.isBot = rec.baseBot || rec.robotFlag;
    rec.isSelf = isSelfAvatar(rec.ptr, rec.typeName);
    rec.isTeammate = !rec.isSelf && !rec.isBot && rec.inTeamKnown && rec.isInTeam;
    rec.isEnemy = !rec.isSelf && !rec.isBot && !rec.isTeammate;
}

function entityResolveModel(rec, now) {
    if (rec.modelResolved) return;
    if (now - (rec.lastModelTry || 0) < 250) return;
    rec.lastModelTry = now;
    var mo = rec.slots['model'] ? slotGet(rec.slots['model']) : null;
    if (!isPtr(mo)) return;
    // Placeholder CombatAvatar entries carry a GObject/NoneType model until synchronised: skip and retry later.
    // Any *Model (BattleRoyaleModel, DeathMatchModel, HelenBattleRoyaleModel, ...) is accepted.
    if (!isSupportedModelType(objTypeName(mo))) return;
    var mslots = {};
    var headWantedNow = cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0;
    instanceCollect(mo, (cfg.showBones || headWantedNow) ? ['model', '_skeleton'] : ['model'], mslots);
    rec.modelSlots = mslots;
    var wrapper = mslots['model'] ? slotGet(mslots['model']) : null;
    if (!isPtr(wrapper)) return;
    var native = resolveNativeFromWrapper(wrapper);
    if (!isPtr(native)) return;
    rec.modelObj = mo;
    rec.modelRaw = mo;
    rec.wrapperPtr = wrapper;
    rec.native = native;
    // Skeleton pointers are resolved lazily only when the entity is actually drawn (buildEntityVisual ->
    // validateSkeleton/resolveSkeleton or resolveHeadOnlySkeleton); non-drawn AOI avatars do no skeleton reads.
    rec.skeletonWrapper = 0; rec.skeletonAttrNative = 0; rec.skeletonCompNative = 0;
    rec.skeletonNative = 0;
    rec.skeletonSource = '';
    rec.skelSig = '';
    invalidateSkeleton(rec);
    rec.lastSkelTry = 0;
    rec.modelResolved = true;
    if (!rec.resolvedAt) {
        rec.resolvedAt = now;
        rec.resolveDelayMs = Math.max(0, now - (rec.firstSeenAt || rec.initAt || now));
        detectStats.resolvedCount++;
        detectStats.delaySum += rec.resolveDelayMs;
        detectStats.lastDelayMs = rec.resolveDelayMs;
        if (rec.resolveDelayMs > detectStats.delayMaxMs) detectStats.delayMaxMs = rec.resolveDelayMs;
    }
}

var NEW_RECORD_BUDGET = 2;
// Candidate collapse recovery (fixes16). On device the AOI candidate list occasionally collapsed from many avatars
// to 1/unresolved while self, Python and the camera were still readable (stale space/dict pointers or a missed
// cache invalidation). When a tick drops from a recent healthy resolved count (>=4) to <=2 (or only
// pending+unresolved candidates) with self/py/cam alive, clear the candidate/dict/key caches, re-resolve
// genv/space and re-run gatherCandidates() right away. If candidates still do not come back, retry with a cooldown
// (>=1.6 s) and exponential backoff (bounded by a 20 s window since the last healthy count) instead of re-solving
// every tick. The normal 250 ms new-entity polling is unchanged.
var CANDIDATE_RECOVERY_MIN_BASELINE = 4;
var CANDIDATE_RECOVERY_COLLAPSE_MAX = 2;
var CANDIDATE_RECOVERY_COOLDOWN_MS = 1600;
var CANDIDATE_RECOVERY_RETRY_BASE_MS = 400;
var CANDIDATE_RECOVERY_RETRY_MAX_MS = 4000;
var CANDIDATE_RECOVERY_WINDOW_MS = 20000;

function detectSelfAlive() {
    // self is "living" as long as the genv combat_player object pointer is resolved and PY/camera were readable
    // last tick; the self model/world may itself be one of the unresolved candidates during a collapse.
    return !!(py.ok && cam.valid && isPtr(selfState.obj));
}

function candidateCollapseKind(st) {
    if (!st) return '';
    if (st.avatars === 0 && (st.pending + st.unresolved) > 0) return 'pending+unresolved-only';
    if (st.avatars <= CANDIDATE_RECOVERY_COLLAPSE_MAX) return 'avatars<=' + CANDIDATE_RECOVERY_COLLAPSE_MAX;
    return '';
}

function detectRecoveryReset() {
    detectStats.recoveryPending = false;
    detectStats.recoveryFailedAttempts = 0;
    detectStats.recoveryAttempts = 0;
    detectStats.nextRecoveryAt = 0;
}

function forceCandidateRescan(now) {
    // 1. Drop every candidate/dict/key-name cache.
    candidateGatherList = []; candidateGatherAt = 0;
    candidateCache = new Map();
    dictScanCache = new Map();
    keyNameCache = new Map();
    // 2. Forget genv/space/self slot caches so they are re-collected from memory.
    py.ok = false; py.slots = null; py.lastTry = 0; py.lastCollect = 0; py.resolveState = null; py.resolvePending = false;
    spaceState.obj = 0; spaceState.slots = null; spaceState.avatarsDict = 0; spaceState.entitiesDict = 0;
    spaceState.lookupDict = 0; spaceState.robotsDict = 0; spaceState.lastCollectAt = 0;
    selfState.slots = null; selfState.lastScan = 0;
    // 3. Re-resolve PY/genv/space in place and gather candidates immediately.
    if (!resolvePython(now)) return [];
    readGenvPointers(now);
    updateSpace(now);
    candidateGatherList = []; candidateGatherAt = 0;
    return gatherCandidates();
}

function maybeRecoverCandidateCollapse(now, st) {
    var baseline = detectStats.lastHealthyAvatars;
    var healthyAge = detectStats.lastHealthyAt ? (now - detectStats.lastHealthyAt) : -1;
    var kind = candidateCollapseKind(st);
    if (baseline < CANDIDATE_RECOVERY_MIN_BASELINE || !kind) return null;
    if (healthyAge < 0 || healthyAge > CANDIDATE_RECOVERY_WINDOW_MS) return null;
    if (!detectSelfAlive()) return null;
    if (now - detectStats.lastRecoveryAt < CANDIDATE_RECOVERY_COOLDOWN_MS) return null;
    if (detectStats.nextRecoveryAt && now < detectStats.nextRecoveryAt) return null;
    detectStats.lastRecoveryAt = now;
    detectStats.recoveryCount++;
    detectStats.recoveryAttempts++;
    detectStats.lastCollapseAt = now;
    detectStats.lastRecoveryReason = 'candidate collapse: avatars ' + baseline + ' -> ' + st.avatars +
        ' (pending=' + st.pending + ', unresolved=' + st.unresolved + ', kind=' + kind + ', attempt=' + detectStats.recoveryAttempts + ')';
    log('[KnivesESP] candidate collapse: avatars ' + baseline + ' -> ' + st.avatars +
        ', forcing space/dict rescan (pending=' + st.pending + ', unresolved=' + st.unresolved + ', kind=' + kind + ', attempt=' + detectStats.recoveryAttempts + ')');
    var t0 = Date.now();
    var fresh = [];
    try { fresh = forceCandidateRescan(now); } catch (e) {
        fresh = [];
        detectStats.lastRecoveryResult = 'rescan error: ' + String(e);
    }
    if (fresh && fresh.length) {
        detectStats.recoveryPending = false;
        detectStats.recoveryFailedAttempts = 0;
        detectStats.nextRecoveryAt = 0;
        detectStats.lastRecoveryResult = 'gather returned ' + fresh.length + ' candidates in ' + Math.max(0, Date.now() - t0) + 'ms';
        log('[KnivesESP] candidate recovery: gather returned ' + fresh.length + ' candidates immediately (attempt ' + detectStats.recoveryAttempts + ')');
        return { recovered: true, candidates: fresh };
    }
    detectStats.recoveryFailedAttempts++;
    var backoff = Math.min(CANDIDATE_RECOVERY_RETRY_MAX_MS, CANDIDATE_RECOVERY_RETRY_BASE_MS * Math.pow(2, detectStats.recoveryFailedAttempts - 1));
    var delay = Math.max(CANDIDATE_RECOVERY_COOLDOWN_MS, backoff);
    detectStats.nextRecoveryAt = now + delay;
    detectStats.recoveryPending = true;
    detectStats.lastRecoveryResult = 'rescan returned 0 candidates; retry in ' + delay + 'ms (failedAttempts=' + detectStats.recoveryFailedAttempts + ')';
    log('[KnivesESP] candidate recovery: no candidates after rescan; retry in ' + delay + 'ms (attempt ' + detectStats.recoveryAttempts + ', backoff=' + backoff + 'ms)');
    return { recovered: false, candidates: null, retryInMs: delay };
}

// fixes19 entity velocity estimation from raw world reads (position at read time). EMA-smoothed world units/s;
// teleport/respawn/large jump resets velocity, stopping decays it. Prediction is applied only at draw/projection time
// for on-screen / near (<80 m) targets; rec.world stays raw for distance, filtering and verification.
function resetEntityVelocity(rec, reason, now) {
    if (rec && rec.velValid) predictionStats.entityResetCount++;
    if (!rec) return;
    rec.vel = [0, 0, 0]; rec.velValid = false;
    rec.velResetAt = now || 0; rec.velResetReason = reason || '';
    rec.predWorld = null; rec.predActive = false;
}
function updateEntityVelocity(rec, pos, now) {
    var ms = cfg.predictionMs || 0;
    if (!(ms > 0)) {
        rec.world = pos; rec.worldAt = now; rec.hasWorld = true; rec.vel = [0, 0, 0]; rec.velValid = false;
        rec.predWorld = pos; rec.predActive = false;
        return;
    }
    if (!rec.hasWorld || !rec.world || !rec.worldAt) {
        rec.world = pos; rec.worldAt = now; rec.hasWorld = true; rec.vel = [0, 0, 0]; rec.velValid = false;
        rec.predWorld = pos; rec.predActive = false;
        return;
    }
    var dt = (now - rec.worldAt) / 1000;
    if (!(dt > 0) || dt > 0.5) {
        resetEntityVelocity(rec, 'sample gap', now);
        rec.world = pos; rec.worldAt = now; rec.hasWorld = true;
        return;
    }
    var dx = pos[0] - rec.world[0], dy = pos[1] - rec.world[1], dz = pos[2] - rec.world[2];
    var dist = Math.sqrt(dx*dx + dy*dy + dz*dz);
    var speed = dist / dt;
    if (!fin(dist) || dist > 15.0 || speed > 40.0) {
        // Teleport / respawn / big jump: drop velocity and wait for 2 fresh samples.
        resetEntityVelocity(rec, 'teleport/jump', now);
        rec.world = pos; rec.worldAt = now; rec.hasWorld = true;
        return;
    }
    var inst = [dx / dt, dy / dt, dz / dt];
    if (!rec.velValid || !rec.vel) {
        rec.vel = inst; rec.velValid = true;
    } else {
        var alpha = 1 - Math.exp(-dt / 0.045);
        if (alpha < 0.08) alpha = 0.08;
        if (alpha > 0.85) alpha = 0.85;
        if (dist < 0.003) {
            // Stopped: decay quickly instead of predicting a phantom slide.
            rec.vel = [rec.vel[0] * 0.25, rec.vel[1] * 0.25, rec.vel[2] * 0.25];
            var spStop = Math.sqrt(rec.vel[0]*rec.vel[0] + rec.vel[1]*rec.vel[1] + rec.vel[2]*rec.vel[2]);
            if (spStop < 2.0) { rec.vel = [0, 0, 0]; rec.velValid = false; }
        } else {
            for (var i = 0; i < 3; i++) rec.vel[i] += (inst[i] - rec.vel[i]) * alpha;
        }
    }
    var sp = Math.sqrt(rec.vel[0]*rec.vel[0] + rec.vel[1]*rec.vel[1] + rec.vel[2]*rec.vel[2]);
    if (sp > PRED_MAX_ENTITY_SPEED) {
        var k = PRED_MAX_ENTITY_SPEED / sp;
        rec.vel = [rec.vel[0]*k, rec.vel[1]*k, rec.vel[2]*k];
    }
    rec.world = pos; rec.worldAt = now; rec.hasWorld = true;
}
function predictEntityWorld(rec, now, allowPred) {
    rec.predWorld = rec.world; rec.predActive = false;
    if (!allowPred || !rec.world || !rec.velValid || !rec.vel || !rec.worldAt) return rec.world;
    var ms = cfg.predictionMs || 0;
    if (!(ms > 0)) return rec.world;
    var age = now - rec.worldAt;
    if (!(age >= 0) || age > PRED_WORLD_STALE_MS) return rec.world;
    var lead = ms / 1000;
    var dx = rec.vel[0] * lead, dy = rec.vel[1] * lead, dz = rec.vel[2] * lead;
    var len = Math.sqrt(dx*dx + dy*dy + dz*dz);
    if (len > PRED_MAX_ENTITY_MOVE) {
        var k = PRED_MAX_ENTITY_MOVE / len;
        dx *= k; dy *= k; dz *= k;
    }
    rec.predWorld = [rec.world[0] + dx, rec.world[1] + dy, rec.world[2] + dz];
    rec.predActive = true;
    return rec.predWorld;
}

function scanEntityCandidates(cands, now) {
    var budget = NEW_RECORD_BUDGET;
    predictionStats.entityPredicted = 0;
    predictionStats.entityVelValid = 0;
    var st = { avatars: 0, team: 0, enemy: 0, bot: 0, detected: 0, drawn: 0, inFront: 0, onScreen: 0, self: 0, pending: 0, unresolved: 0 };
    var seen = new Map();
    for (var i = 0; i < cands.length; i++) {
        var c = cands[i];
        var rec = entityCache.get(c.ptr);
        if (rec && (rec.key !== (c.key || 0) || rec.typeName !== c.typeName)) {
            // Same heap address, different dict entry/type: Python recycled the object pointer.
            if (rec.key) keyNameCache.delete(rec.key);
            entityCache.delete(c.ptr);
            rec = null;
        }
        if (!rec) {
            if (budget <= 0) { st.pending++; continue; }
            budget--;
            rec = initRecord(c);
            rec.resolved = true;
            rec.slots = {};
        }
        if (!rec.resolved) { st.pending++; continue; }
        seen.set(rec.ptr, 1);
        rec.lastSeen = now;
        entityStaticUpdate(rec, now);
        if (!rec.modelResolved) entityResolveModel(rec, now);
        if (!rec.modelResolved || !isPtr(rec.native)) {
            // Not a supported *Model yet (placeholder) or the wrapper has not resolved: never count or draw it.
            rec.hasWorld = false; rec.proj = null; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
            resetEntityVelocity(rec, 'unresolved', now);
            st.unresolved++;
            continue;
        }
        // Stagger native world reads: at high updateHz with a crowd, reading every avatar every tick dominates the
        // socket read budget. Each avatar's transform updates every worldStride ticks (and less often when far and
        // off-screen); projection/box/position still follow the current camera every tick from the cached world.
        var worldStride = (loopMsAvg > 45) ? 4 : ((loopMsAvg > 16 || cands.length > 6 || cfg.updateHz > 60) ? 2 : 1);
        // fixes19 latency: on-screen / near (<80 m) targets read raw world every tick; thin out only far/off-screen.
        if (rec.onScreen || (rec.dist > 0 && rec.dist < 80)) worldStride = 1;
        else if (rec.dist > 150 && !rec.onScreen) worldStride *= 2;
        if (!rec.hasWorld || worldStride <= 1 || ((tickCount + i) % worldStride) === 0) {
            var tr = readEntityWorld(rec.native);
            if (tr) {
                updateEntityVelocity(rec, tr.pos, now);
                rec.rot = tr.rot; rec.hasWorld = true;
            } else {
                resetEntityVelocity(rec, 'read fail', now);
                rec.hasWorld = false;
            }
        }
        if (rec.hasWorld && cam.valid) {
            // Raw projection/distance (raw cam + raw world) are kept for gating, distance labels and verification;
            // drawing/projection uses the predicted camera and (for on-screen/near targets) predicted entity world.
            var rawProj = w2sRaw(rec.world[0], rec.world[1], rec.world[2]);
            var rawOnScreen = false, rawMargin = false, rawInFront = false, rawDist = 0;
            if (rawProj) {
                rawInFront = rawProj.inFront;
                rawOnScreen = rawInFront && rawProj.u >= 0 && rawProj.u <= 1 && rawProj.v >= 0 && rawProj.v <= 1;
                rawMargin = rawInFront && rawProj.u >= -0.2 && rawProj.u <= 1.2 && rawProj.v >= -0.2 && rawProj.v <= 1.2;
                var rdx = rec.world[0] - cam.ox, rdy = rec.world[1] - cam.oy, rdz = rec.world[2] - cam.oz;
                rawDist = Math.sqrt(rdx * rdx + rdy * rdy + rdz * rdz) * WORLD_TO_M;
            }
            var allowPred = rawOnScreen || (rawDist > 0 && rawDist < 80);
            var predW = predictEntityWorld(rec, now, allowPred);
            var predProj = w2s(predW[0], predW[1], predW[2]);
            if (predProj) {
                rec.proj = predProj; rec.projRaw = rawProj;
                rec.rawInFront = rawInFront; rec.rawOnScreen = rawOnScreen; rec.rawOnScreenMargin = rawMargin;
                rec.dist = rawDist;
                rec.inFront = predProj.inFront;
                rec.onScreen = rec.inFront && predProj.u >= 0 && predProj.u <= 1 && predProj.v >= 0 && predProj.v <= 1;
                rec.onScreenMargin = rec.inFront && predProj.u >= -0.2 && predProj.u <= 1.2 && predProj.v >= -0.2 && predProj.v <= 1.2;
                if (rec.predActive) predictionStats.entityPredicted++;
                if (rec.velValid) predictionStats.entityVelValid++;
            } else {
                rec.proj = null; rec.projRaw = rawProj; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
                rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
            }
        } else {
            rec.proj = null; rec.projRaw = null; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
            rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
        }
        st.avatars++;
        if (rec.isSelf) st.self++;
        else if (rec.isBot) st.bot++;
        else if (rec.isTeammate) st.team++;
        else st.enemy++;
        if (rec.inFront) st.inFront++;
        if (rec.onScreen) st.onScreen++;
    }
    st.detected = st.team + st.enemy + st.bot;
    return { stats: st, seen: seen };
}

function updateEntities(now) {
    var prevAvatars = entityStats ? entityStats.avatars : 0;
    var cands = gatherCandidates();
    var res = scanEntityCandidates(cands, now);
    var st = res.stats;
    var rec = maybeRecoverCandidateCollapse(now, st);
    if (rec && rec.recovered && rec.candidates && rec.candidates.length) {
        res = scanEntityCandidates(rec.candidates, now);
        st = res.stats;
    }
    st.detected = st.team + st.enemy + st.bot;
    entityStats = st;
    detectStats.prevAvatars = prevAvatars;
    detectStats.lastAvatars = st.avatars;
    if (st.avatars > CANDIDATE_RECOVERY_COLLAPSE_MAX) {
        // Keep the last healthy peak (>=4) as the collapse baseline even if the count first decays to 3; refresh the
        // healthy timestamp for any non-collapsed count so a gradual 7 -> 3 -> 1 drop still triggers recovery.
        if (st.avatars >= CANDIDATE_RECOVERY_MIN_BASELINE || detectStats.lastHealthyAvatars < CANDIDATE_RECOVERY_MIN_BASELINE) detectStats.lastHealthyAvatars = st.avatars;
        detectStats.lastHealthyAt = now;
        if (detectStats.recoveryPending || detectStats.recoveryFailedAttempts || detectStats.recoveryAttempts) detectRecoveryReset();
    }
    var seen = res.seen;
    var dead = [];
    entityCache.forEach(function (r, k) {
        if (!seen.has(k) && now - (r.lastSeen || 0) > 3000) dead.push(k);
    });
    for (var d = 0; d < dead.length; d++) {
        var deadRec = entityCache.get(dead[d]);
        if (deadRec && deadRec.key) keyNameCache.delete(deadRec.key);
        entityCache.delete(dead[d]);
    }
}

// Compute the screen box and projected skeleton points (logical upright screen coordinates).
function buildEntityVisual(rec, now) {
    if (!rec.proj || !rec.world) return null;
    // fixes19: bone/head/box projections use the predicted world position when active (rec.world stays raw).
    var baseW = (rec.predActive && rec.predWorld) ? rec.predWorld : rec.world;
    var LW = rotationState.logicalW, LH = rotationState.logicalH;
    var p = rec.proj;
    var feetX = p.u * LW, feetY = p.v * LH;
    var box = null, bonePts = null, headPoint = null;
    var headWanted = cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0;
    // The skeleton is always used for the box (not only when bones are drawn); validate its chain once a second
    // so a regenerated skeleton or a recycled pose pointer is re-resolved instead of drawing garbage.
    if (cfg.showBones) {
        validateSkeleton(rec, now);
        if (isPtr(rec.skeletonNative) && !rec.boneResolved) resolveSkeleton(rec, now);
        if (rec.boneResolved && rec.boneIdx && isPtr(rec.boneBegin) && rec.rot) {
            // Bone locals are cached: re-read only when the cache is empty or boneIntervalMs() elapsed; otherwise
            // reuse the cached locals and re-transform them with the latest entity rot/world (smooth every tick).
            var bInt = boneIntervalMs();
            if ((rec.dist || 0) > 150) bInt *= 2;
            var due = !rec.boneLocalReady || (now - (rec.boneLocalAt || 0)) >= bInt - 0.5;
            if (due) {
                readStats.lastSkelRefresh++;
                refreshBoneLocals(rec, now);
            } else if (rec.boneLocalReady) {
                readStats.lastSkelCached++;
                readStats.cacheHits++;
            }
            // The head/neck cache is refreshed at normal boneHz even when the full 15-joint cache is stretched
            // (showBones=false) or not due yet. This keeps the head marker on the real head bone/FACIAL_head/neck
            // estimate instead of falling back to the box top.
            if (headWanted && !due && (!rec.headLocalReady || (now - (rec.headLocalAt || 0)) >= headIntervalMs() - 0.5)) {
                readStats.lastHeadRefresh++;
                refreshHeadLocals(rec, now);
            }
            if (headWanted && rec.headLocal && rec.rot && baseW) {
                var hw0 = boneWorld(rec.rot, baseW, rec.headLocal);
                var hpr0 = w2s(hw0[0], hw0[1], hw0[2]);
                if (hpr0 && hpr0.inFront) headPoint = { x: hpr0.u * LW, y: hpr0.v * LH };
            }
            if (rec.boneResolved && rec.boneLocalReady && rec.boneLocals && rec.boneOrder && rec.boneIdx) {
                var idx = rec.boneIdx, order = rec.boneOrder, locals = rec.boneLocals;
                var screen = [], okAny = false, neckLocal = null;
                for (var i = 0; i < order.length; i++) {
                    var loc = locals[i];
                    if (!loc) { screen.push(null); continue; }
                    if (idx.neck >= 0 && order[i] === idx.neck) neckLocal = loc;
                    var w = boneWorld(rec.rot, baseW, loc);
                    var pr = w2s(w[0], w[1], w[2]);
                    if (pr && pr.inFront) { screen.push({ x: pr.u * LW, y: pr.v * LH }); okAny = true; }
                    else screen.push(null);
                }
                // Some costume rigs have no head bone at all (only biped Neck + FACIAL_* bones): estimate the head
                // as neck local + HEAD_NECK_OFFSET_Y along model-space +Y and transform it with R_entity like any
                // other joint (works upright, crouched and prone because local +Y follows the entity rotation).
                if (!screen[0] && idx.neck >= 0 && neckLocal) {
                    var hl = [neckLocal[0], neckLocal[1] + HEAD_NECK_OFFSET_Y, neckLocal[2]];
                    var hw = boneWorld(rec.rot, baseW, hl);
                    var hpr = w2s(hw[0], hw[1], hw[2]);
                    if (hpr && hpr.inFront) {
                        screen[0] = { x: hpr.u * LW, y: hpr.v * LH };
                        okAny = true;
                        rec.headApprox = true;
                    }
                }
                if (!screen[4] && screen[3] && screen[5]) screen[4] = { x: (screen[3].x + screen[5].x) / 2, y: (screen[3].y + screen[5].y) / 2 };
                if (!screen[7] && screen[6] && screen[8]) screen[7] = { x: (screen[6].x + screen[8].x) / 2, y: (screen[6].y + screen[8].y) / 2 };
                if (headPoint && !screen[0]) screen[0] = headPoint;
                if (okAny) {
                    bonePts = screen;
                    var minX = 1e9, maxX = -1e9, minY = 1e9, maxY = -1e9, cnt = 0;
                    for (var s = 0; s < screen.length; s++) {
                        if (!screen[s]) continue;
                        var q = screen[s];
                        if (q.x < minX) minX = q.x;
                        if (q.x > maxX) maxX = q.x;
                        if (q.y < minY) minY = q.y;
                        if (q.y > maxY) maxY = q.y;
                        cnt++;
                    }
                    if (cnt >= 3 && maxY > minY) {
                        // Tight bone-based box: smallest box that contains the whole body (head, shoulders, arms,
                        // waist, legs) with only ~1-2 pt visual padding. No aspect/height inflation.
                        var padX = 1.5, padT = 1.5, padB = 1.0;
                        box = { l: minX - padX, r: maxX + padX, t: minY - padT, b: maxY + padB };
                    }
                }
            }
        }
    }
    // Entity-height fallback only when no skeleton box exists at all (unresolved rig). Otherwise the box is
    // always the tight bone-based box above, so the shape follows the body at every distance.
    if (!cfg.showBones && headWanted) {
        // Head-only lightweight path: resolve the skeleton chain and only the head (or neck fallback) bone.
        // No 15-joint cache / full boneMap; box remains the entity-height fallback below.
        if (rec.rot && baseW && resolveHeadOnlySkeleton(rec, now)) {
            var hch = skeletonChainFor(rec.skeletonNative);
            if (hch && hch.begin === rec.headOnlyBegin && hch.count === rec.headOnlyCount) {
                var hidx = scanHeadRig(hch.begin, hch.count, now);
                if (hidx && (hidx.head >= 0 || hidx.neck >= 0)) {
                    var hInt = headOnlyIntervalMs();
                    if ((rec.dist || 0) > 120) hInt *= 1.5;
                    if (!rec.headLocalReady || (now - (rec.headLocalAt || 0)) >= hInt - 0.5) {
                        readStats.lastHeadOnlyRefresh++;
                        refreshHeadOnlyLocal(rec, now, hidx);
                    }
                    if (rec.headLocal) {
                        var hwOnly = boneWorld(rec.rot, baseW, rec.headLocal);
                        var hpOnly = w2s(hwOnly[0], hwOnly[1], hwOnly[2]);
                        if (hpOnly && hpOnly.inFront) headPoint = { x: hpOnly.u * LW, y: hpOnly.v * LH };
                    }
                }
            }
        }
    }
    if (!box) {
        var cot = 1 / Math.tan(cam.fov * Math.PI / 360);
        var depth = Math.max(p.depth, 0.5);
        var hn = 0.5 * ENTITY_HEIGHT * cot / depth;
        var wn = hn * (52 / 180) * (cam.h / cam.w);
        var heightPx = hn * LH, widthPx = Math.max(2, wn * LW);
        // showBones=false: no skeleton reads at all; keep a sensible minimum box for far/low-depth projections.
        if (heightPx < 6) heightPx = 6;
        if (widthPx < 3) widthPx = 3;
        box = { l: feetX - widthPx / 2, r: feetX + widthPx / 2, t: feetY - heightPx, b: feetY };
    }
    rec.headPoint = headPoint;
    return { box: box, bones: bonePts, headPoint: headPoint, headApprox: !!rec.headApprox };
}

// ---------------------------------------------------------------------------------------------------------
// Drawing (logical upright screen coordinates; the native renderer applies the rotation)
// ---------------------------------------------------------------------------------------------------------
function rgba(hex, alpha) {
    hex = String(hex || '#FFFFFF');
    if (hex.charAt(0) === '#') hex = hex.slice(1);
    if (hex.length === 3) hex = hex.charAt(0) + hex.charAt(0) + hex.charAt(1) + hex.charAt(1) + hex.charAt(2) + hex.charAt(2);
    var r = parseInt(hex.slice(0, 2), 16), g = parseInt(hex.slice(2, 4), 16), b = parseInt(hex.slice(4, 6), 16);
    if (isNaN(r) || isNaN(g) || isNaN(b)) { r = 255; g = 255; b = 255; }
    if (alpha < 0) alpha = 0;
    if (alpha > 1) alpha = 1;
    return 'rgba(' + r + ',' + g + ',' + b + ',' + (Math.round(alpha * 100) / 100) + ')';
}

// ---------------------------------------------------------------------------------------------------------
// ESP visual style (v1.1.26 "HUD polish"). One place for every spacing/typography constant so the entity box,
// HP bar, below-box label cluster, stats HUD and AutoAim reticle share the same rhythm. See ESP_STYLE.md.
//   Information hierarchy: box/corners + bones + head marker (primary) > HP + name + distance (secondary) >
//   snapline (tertiary) > stats/progress/AutoAim chrome. Painter order is far -> near so the nearest target and
//   its labels stay on top in a crowd.
//   Label cluster below the box: box bottom -> (HP bar: gap 3, track 3 pt, fill 2 pt) -> gap 3 -> dark chip ->
//   name (11 pt semibold) -> 1 pt line gap -> distance (9 pt mono "NNm", secondary alpha).
//   Labels stay centred on the box, clamped horizontally inside the screen (4 pt margin), flip above the box
//   (clearing the head marker by 2*radius + 3 pt) when the screen bottom would clip them, and only clamp as a
//   last resort. Long names are ellipsized at 16 display cells (CJK = 2 cells); widths are estimated and passed
//   as text maxw so the renderer never lets a label overflow its chip or squash unpredictably.
// ---------------------------------------------------------------------------------------------------------
var ESP_HP_GAP = 3, ESP_HP_H = 3, ESP_HP_FILL_H = 2, ESP_HP_INSET = 0.5;
var ESP_LABEL_GAP = 3, ESP_LABEL_PAD_X = 4, ESP_LABEL_PAD_Y = 2, ESP_LABEL_LINE_GAP = 1;
var ESP_NAME_SIZE = 11, ESP_NAME_SLOT = 13, ESP_NAME_BASE = 10;
var ESP_DIST_SIZE = 9, ESP_DIST_SLOT = 11, ESP_DIST_BASE = 8.5;
var ESP_NAME_MAX_CELLS = 16, ESP_SAFE_MARGIN = 4;
var ESP_ABOVE_GAP = 3;
var ESP_HUD_STATS_SIZE = 10, ESP_HUD_STATS_BASE = 8, ESP_HUD_STATS_SLOT = 12;
var ESP_HUD_PROG_SIZE = 9, ESP_HUD_PROG_BASE = 9, ESP_HUD_PROG_SLOT = 12;
var ESP_HUD_PAD_X = 5, ESP_HUD_PAD_Y = 2, ESP_HUD_EDGE = 2;

// Snapline endpoint: the target's head side (same clamp as the head marker), or the top-centre of the box when
// no valid head point is available. It must never attach to the box bottom (feet) or to the label cluster.
function snaplineEndPoint(it) {
    if (!it || !it.box) return null;
    var b = it.box, w = b.r - b.l, h = b.b - b.t;
    if (!(w > 0) || !(h > 0)) return { x: (b.l + b.r) / 2, y: b.t };
    var hp = it.headPoint;
    if (hp && fin(hp.x) && fin(hp.y)) {
        var hr = clamp(h * 0.072, 2.2, 14);
        if (w > 0.5) hr = clamp(Math.min(h * 0.072, w * 0.42), 2.2, 14);
        return { x: clamp(hp.x, b.l - hr, b.r + hr), y: clamp(hp.y, b.t - hr, b.t + h * 0.5) };
    }
    return { x: (b.l + b.r) / 2, y: b.t };
}
// Head marker radius shared by the marker itself, snapline endpoint clamp and label flip clearance.
function headMarkerRadius(b) {
    var w = b.r - b.l, h = b.b - b.t;
    var hr = clamp(h * 0.072, 2.2, 14);
    if (w > 0.5) hr = clamp(Math.min(h * 0.072, w * 0.42), 2.2, 14);
    return hr;
}
function espWideChar(code) {
    return (code >= 0x1100 && code <= 0x115f) || (code >= 0x2e80 && code <= 0xa4cf) ||
        (code >= 0xac00 && code <= 0xd7a3) || (code >= 0xf900 && code <= 0xfaff) ||
        (code >= 0xfe30 && code <= 0xfe4f) || (code >= 0xff00 && code <= 0xff60) || (code >= 0xffe0 && code <= 0xffe6);
}
// Conservative text width estimate (no DOM/canvas measureText in the script engine). The renderers receive the
// same value as maxw, so a slightly low estimate can only condense text inside its chip, never overflow it.
function espCharWidth(ch, size, mono, bold) {
    var code = ch.charCodeAt(0);
    if (mono) return espWideChar(code) ? size * 1.0 : size * 0.602;
    var f;
    if (espWideChar(code)) f = 1.0;
    else if (code === 32) f = 0.28;
    else if ('ilI.,:;!\'|'.indexOf(ch) >= 0) f = 0.28;
    else if ('fjrt()-[]/'.indexOf(ch) >= 0) f = 0.38;
    else if (code >= 48 && code <= 57) f = 0.57;
    else if (code >= 65 && code <= 90) f = (code === 87 || code === 77) ? 0.92 : 0.70;
    else if ('mw@%'.indexOf(ch) >= 0) f = 0.90;
    else if (code === 0x2026) f = 0.90;
    else f = 0.55;
    return size * f * (bold ? 1.04 : 1.0);
}
function espTextWidth(s, size, mono, bold) {
    s = String(s == null ? '' : s);
    var w = 0;
    for (var i = 0; i < s.length; i++) w += espCharWidth(s.charAt(i), size, mono, bold);
    return w;
}
function espCellCount(s) {
    var n = 0;
    for (var i = 0; i < s.length; i++) n += espWideChar(s.charCodeAt(i)) ? 2 : 1;
    return n;
}
// Names are limited to ESP_NAME_MAX_CELLS display cells (CJK counts 2) and ellipsized instead of hard-sliced.
function truncateLabel(s, maxCells) {
    s = String(s == null ? '' : s).replace(/[\r\n\t]+/g, ' ').replace(/^\s+|\s+$/g, '');
    if (!(maxCells > 0)) maxCells = ESP_NAME_MAX_CELLS;
    if (espCellCount(s) <= maxCells) return s;
    var out = '', used = 0, limit = maxCells - 1;
    for (var i = 0; i < s.length; i++) {
        var ch = s.charAt(i), cw = espWideChar(s.charCodeAt(i)) ? 2 : 1;
        if (used + cw > limit) break;
        out += ch;
        used += cw;
    }
    return out + '\u2026';
}
// Pure geometry for the below-box label cluster (also exposed as globalThis.espLabelLayout for host tests).
// Returns null when neither name nor distance is drawn.
function computeLabelLayout(b, LW, LH, o) {
    var nameStr = o.showNames ? truncateLabel(o.name, ESP_NAME_MAX_CELLS) : '';
    var hasName = !!nameStr;
    var distStr = (o.showDistance && o.distText && fin(o.dist) && o.dist > 0) ? (Math.round(o.dist) + 'm') : '';
    var hasDist = !!distStr;
    if (!hasName && !hasDist) return null;
    var estName = hasName ? espTextWidth(nameStr, ESP_NAME_SIZE, false, true) : 0;
    var estDist = hasDist ? espTextWidth(distStr, ESP_DIST_SIZE, true, true) : 0;
    var textMaxW = Math.ceil(Math.max(estName, estDist)) + 1;
    var maxChipW = Math.max(8, LW - 2 * ESP_SAFE_MARGIN);
    var chipW = Math.min(textMaxW + 2 * ESP_LABEL_PAD_X, maxChipW);
    var maxw = Math.max(4, chipW - 2 * ESP_LABEL_PAD_X);
    var chipH = 2 * ESP_LABEL_PAD_Y + ((hasName && hasDist) ? (ESP_NAME_SLOT + ESP_DIST_SLOT + ESP_LABEL_LINE_GAP) : (hasName ? ESP_NAME_SLOT : ESP_DIST_SLOT));
    var safeTop = ESP_SAFE_MARGIN, safeBottom = LH - ESP_SAFE_MARGIN;
    var belowTop = b.b + (o.hpDrawn ? (ESP_HP_GAP + ESP_HP_H + ESP_LABEL_GAP) : ESP_LABEL_GAP);
    var aboveClear = o.showHeadMarker ? 2 * headMarkerRadius(b) : 0;
    var aboveTop = b.t - ESP_ABOVE_GAP - aboveClear - chipH;
    var placement, chipY;
    if (belowTop + chipH <= safeBottom) { placement = 'below'; chipY = belowTop; }
    else if (aboveTop >= safeTop) { placement = 'above'; chipY = aboveTop; }
    else { placement = 'clamped'; chipY = clamp(belowTop, safeTop, Math.max(safeTop, safeBottom - chipH)); }
    var minCx = ESP_SAFE_MARGIN + chipW / 2, maxCx = LW - ESP_SAFE_MARGIN - chipW / 2;
    var lblCx = (maxCx >= minCx) ? clamp(o.cx, minCx, maxCx) : LW / 2;
    var nameY = 0, distY = 0;
    if (hasName && hasDist) {
        nameY = chipY + ESP_LABEL_PAD_Y + ESP_NAME_BASE;
        distY = chipY + ESP_LABEL_PAD_Y + ESP_NAME_SLOT + ESP_LABEL_LINE_GAP + ESP_DIST_BASE;
    } else if (hasName) {
        nameY = chipY + ESP_LABEL_PAD_Y + ESP_NAME_BASE;
    } else {
        distY = chipY + ESP_LABEL_PAD_Y + ESP_DIST_BASE;
    }
    return {
        placement: placement, cx: lblCx, chipX: lblCx - chipW / 2, chipY: chipY, chipW: chipW, chipH: chipH,
        hasName: hasName, hasDist: hasDist, nameS: nameStr, nameX: lblCx, nameY: nameY, nameSize: ESP_NAME_SIZE,
        distS: distStr, distX: lblCx, distY: distY, distSize: ESP_DIST_SIZE, maxw: maxw,
        headRadius: headMarkerRadius(b)
    };
}
// Host-test / diagnostics entry point: layout for a box under the current cfg or explicit overrides.
function espLabelLayout(box, LW, LH, over) {
    over = over || {};
    var showNames = over.showNames !== undefined ? !!over.showNames : !!cfg.showNames;
    var showDistance = over.showDistance !== undefined ? !!over.showDistance : !!cfg.showDistance;
    var showHpBar = over.showHpBar !== undefined ? !!over.showHpBar : !!cfg.showHpBar;
    var showHeadMarker = over.showHeadMarker !== undefined ? !!over.showHeadMarker : (cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0);
    var hasHp = over.hasHp !== undefined ? !!over.hasHp : true;
    return computeLabelLayout(box, LW, LH, {
        cx: over.cx !== undefined ? over.cx : (box.l + box.r) / 2,
        hpDrawn: showHpBar && hasHp, showHeadMarker: showHeadMarker, showNames: showNames, showDistance: showDistance,
        name: over.name !== undefined ? over.name : 'Player',
        dist: over.dist !== undefined ? over.dist : 42,
        distText: over.distText !== undefined ? !!over.distText : true
    });
}

function drawEntitiesOps(items, ops, LW, LH) {
    var maxD = cfg.maxDistance > 0 ? cfg.maxDistance : 300;
    var lwm = clamp(cfg.lineWidth || 1, 0.25, 5);
    var snaplineW = clamp(fin(Number(cfg.snaplineWidth)) ? Number(cfg.snaplineWidth) : 1.0, 0.25, 10);
    var labelBackdrop = !(cfg.labelBackdrop === false || cfg.labelBackdrop === 0);
    // Painter order far -> near: the nearest target (and its labels) is drawn last, on top of crowded far ones.
    for (var i = items.length - 1; i >= 0; i--) {
        var it = items[i], b = it.box;
        if (!b || !(b.r > b.l) || !(b.b > b.t)) continue;
        var w = b.r - b.l, h = b.b - b.t;
        var df = (it.dist > 0) ? clamp(it.dist / maxD, 0, 1) : 0.25;
        var alpha = 1 - 0.45 * df;                      // 1.00 near -> 0.55 at maxDistance
        if (it.isBot) alpha *= 0.80;                    // bots are translucent, also dashed (non-colour cue)
        var lw = (0.70 + 0.35 * (1 - df)) * lwm;        // 1.05 near -> 0.70 far (x lineWidth)
        if (it.isBot) lw *= 0.9;
        var base;
        if (it.isBot) base = cfg.botColor;
        else if (it.isTeammate) base = cfg.teammateColor;
        else base = (cfg.useTeamPalette && it.hasTeam) ? palette[Math.abs(it.team) % palette.length] : cfg.enemyColor;
        var dash = it.isBot ? [4, 3] : null;
        var cx = (b.l + b.r) / 2;
        if (cfg.showSnapline) {
            // Start = top centre of the screen; end = target head side (head marker clamp) or box top centre.
            var sp = snaplineEndPoint(it) || { x: cx, y: b.t };
            var snapOp = { t: 'line', x1: pad4(LW / 2), y1: 0, x2: pad4(sp.x), y2: pad4(sp.y), c: rgba(base, 0.28 * alpha), lw: pad4(snaplineW) };
            if (dash) snapOp.dash = [4, 3];
            ops.push(snapOp);
        }
        if (cfg.showBox) {
            if (cfg.boxStyle === 'box') {
                var rectOp = { t: 'rect', x: pad4(b.l), y: pad4(b.t), w: pad4(w), h: pad4(h), c: rgba(base, alpha), lw: pad4(lw) };
                if (dash) rectOp.dash = dash;
                ops.push(rectOp);
            } else {
                var corOp = { t: 'corners', x: pad4(b.l), y: pad4(b.t), w: pad4(w), h: pad4(h), c: rgba(base, alpha), lw: pad4(lw), len: pad4(clamp(Math.min(w * 0.28, h * 0.12), 4.5, 12)) };
                if (dash) corOp.dash = dash;
                ops.push(corOp);
            }
        }
        if (cfg.showBones && it.bones && it.bones.length >= 15) {
            // Stick-figure skeleton in 3 polylines (was 6): spine head(0)->neck(1)->pelvis(2); arms
            // hand(5)->elbow(4)->shoulder(3)->neck(1)->shoulder(6)->elbow(7)->hand(8); legs
            // foot(11)->knee(10)->hip(9)->pelvis(2)->hip(12)->knee(13)->foot(14). Identical segments, half the ops.
            var pts = it.bones;
            var chains = [[0, 1, 2], [5, 4, 3, 1, 6, 7, 8], [11, 10, 9, 2, 12, 13, 14]];
            var bc = rgba(base, 0.82 * alpha);
            var blw = pad4(clamp(lw * 0.9, 0.55 * lwm, 0.95 * lwm));
            for (var c = 0; c < chains.length; c++) {
                var ch = chains[c], poly = [];
                for (var k = 0; k < ch.length; k++) {
                    var p = pts[ch[k]];
                    if (!p) continue;
                    poly.push(pad4(p.x));
                    poly.push(pad4(p.y));
                }
                if (poly.length >= 4) ops.push({ t: 'poly', pts: poly, c: bc, lw: blw });
            }
        }
        // Head marker is independent of showBones: it uses the real head point (head bone / FACIAL_head / neck +
        // HEAD_NECK_OFFSET_Y estimate refreshed at headIntervalMs even when showBones=false) and only falls back to
        // the top of the box when the skeleton is truly unresolved. Color and fill are separate settings (default
        // red #FF3B30, outline only; headFill paints the circle). Same clamp as snaplineEndPoint: the snapline
        // always lands on the head-side marker.
        var headShown = cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0;
        var hr = headMarkerRadius(b);
        if (headShown) {
            var hcx, hcy, hp0 = it.headPoint;
            if (hp0 && fin(hp0.x) && fin(hp0.y)) {
                var hsp = snaplineEndPoint(it);
                hcx = hsp.x; hcy = hsp.y;
            } else {
                hcx = cx; hcy = clamp(b.t + hr * 0.9, b.t - hr, b.t + h * 0.5);
            }
            var hcol = cfg.headColor || '#FF3B30';
            var hfill = !!cfg.headFill;
            var headOp = {
                t: 'circle', x: pad4(hcx), y: pad4(hcy), r: pad4(hr), c: rgba(hcol, alpha),
                lw: pad4(hfill ? 0 : clamp(lw * 1.15, 0.85 * lwm, 1.25 * lwm))
            };
            if (hfill) headOp.fill = true;
            ops.push(headOp);
        }
        // HP bar: 3 pt black track + 2 pt inset fill directly under the box (b.b + 3 .. b.b + 6).
        var hpDrawn = !!(cfg.showHpBar && it.hasHp);
        if (hpDrawn) {
            var hp = clamp(it.hp, 0, 1), by = b.b + ESP_HP_GAP;
            ops.push({ t: 'rect', x: pad4(b.l), y: pad4(by), w: pad4(w), h: ESP_HP_H, c: rgba('#000000', 0.55), fill: true });
            var hpCol = hp > 0.5 ? '#30D158' : (hp > 0.25 ? '#FFD60A' : '#FF453A');
            var fillW = (w - 2 * ESP_HP_INSET) * hp;
            if (fillW > 0.5) ops.push({ t: 'rect', x: pad4(b.l + ESP_HP_INSET), y: pad4(by + ESP_HP_INSET), w: pad4(fillW), h: ESP_HP_FILL_H, c: rgba(hpCol, alpha), fill: true });
        }
        // Below-box label cluster: dark chip (optional) + name (primary) + distance (secondary).
        var lay = computeLabelLayout(b, LW, LH, {
            cx: cx, hpDrawn: hpDrawn, showHeadMarker: headShown, showNames: cfg.showNames,
            showDistance: cfg.showDistance, name: it.name, dist: it.dist, distText: it.distText
        });
        if (lay) {
            var labelAlpha = clamp(0.60 + 0.40 * alpha, 0, 1);
            if (labelBackdrop) {
                var chipA = 0.42 * (0.65 + 0.35 * alpha);
                ops.push({ t: 'rect', x: pad4(lay.chipX), y: pad4(lay.chipY), w: pad4(lay.chipW), h: pad4(lay.chipH), c: rgba('#000000', chipA), fill: true });
            }
            if (lay.hasName) {
                ops.push({ t: 'text', x: pad4(lay.nameX), y: pad4(lay.nameY), s: lay.nameS, size: lay.nameSize, c: rgba('#FFFFFF', labelAlpha), align: 'center', weight: '600', shadow: true, maxw: pad4(lay.maxw) });
            }
            if (lay.hasDist) {
                ops.push({ t: 'text', x: pad4(lay.distX), y: pad4(lay.distY), s: lay.distS, size: lay.distSize, c: rgba('#FFFFFF', labelAlpha * 0.88), align: 'center', weight: '600', mono: true, shadow: true, maxw: pad4(lay.maxw) });
            }
        }
    }
}

function pollRenderTitle(now) {
    if (now - renderInfo.lastTitleAt < 500) return;
    renderInfo.lastTitleAt = now;
    var t = overlay.title() || '';
    renderInfo.title = t;
    var parts = t.split(';');
    for (var i = 0; i < parts.length; i++) {
        var kv = parts[i].split('=');
        if (kv.length < 2) continue;
        var k = kv[0], v = parseFloat(kv[1]);
        if (k === 'fps' && isFinite(v)) renderInfo.fps = v;
        else if (k === 'dfps' && isFinite(v)) renderInfo.drawFps = v;
        else if (k === 'tfps' && isFinite(v)) renderInfo.targetFps = v;
        else if (k === 'draw' && isFinite(v)) renderInfo.draw = v;
        else if (k === 'ops' && isFinite(v)) renderInfo.ops = v;
    }
    try {
        var os = (typeof overlay.status === 'function') ? overlay.status() : null;
        if (os && typeof os === 'object') {
            recordInfo.recording = !!os.recording;
            recordInfo.captureProtection = (typeof os.captureProtection === 'string' && os.captureProtection) ? os.captureProtection : cfg.captureProtection;
            recordInfo.captureProtected = !!os.captureProtected;
            recordInfo.captureConfigured = (typeof os.captureConfigured === 'boolean') ? os.captureConfigured : !!os.captureProtected;
            recordInfo.captureVerified = !!os.captureVerified;
            recordInfo.captureSupported = !!os.captureSupported;
            recordInfo.captureDisabled = os.captureDisabled !== false;
            recordInfo.firstResponder = !!os.captureFirstResponder;
            recordInfo.windowKey = !!os.captureWindowKey;
            recordInfo.methodHint = os.captureMethodHint || os.captureProtectionMethod || '';
            recordInfo.fieldAlpha = (typeof os.captureFieldAlpha === 'number') ? os.captureFieldAlpha : 0;
            recordInfo.fieldHidden = (typeof os.captureFieldHidden === 'boolean') ? os.captureFieldHidden : true;
            recordInfo.fieldFrame = os.captureFieldFrame || '';
            recordInfo.fieldCount = (typeof os.captureFieldCount === 'number') ? os.captureFieldCount : 0;
            recordInfo.fieldTextLen = (typeof os.captureFieldTextLen === 'number') ? os.captureFieldTextLen : 0;
            recordInfo.inputViewEmpty = !!os.captureFieldInputViewEmpty;
            recordInfo.hierarchy = os.captureHierarchy || '';
            recordInfo.fieldInfo = os.captureFieldInfo || '';
            recordInfo.fieldMode = os.captureFieldMode || '';
            recordInfo.windowLayerReparented = !!os.captureWindowLayerReparented;
            recordInfo.canvasReparented = !!os.captureCanvasReparented;
            recordInfo.layerReparentKind = os.captureLayerReparentKind || '';
            recordInfo.mask = os.captureMask || '';
            recordInfo.maskApplied = !!os.captureMaskApplied;
            recordInfo.windowSetter = os.captureWindowSetter || '';
            recordInfo.layerSetter = os.captureLayerSetter || '';
            recordInfo.filters = os.captureFilters || '';
            recordInfo.restore = os.captureRestore || '';
            recordInfo.note = os.captureNote || '';
            recordInfo.candidates = os.captureCandidates || '';
            recordInfo.driverReason = os.driverReason || '';
            recordInfo.displayLinkValid = !!os.displayLinkValid;
            recordInfo.lastTickAgeMs = (typeof os.lastTickAgeMs === 'number') ? os.lastTickAgeMs : -1;
            recordInfo.displayLinkTicks = (typeof os.displayLinkTicks === 'number') ? os.displayLinkTicks : 0;
            recordInfo.displayLinkProbe = !!os.displayLinkProbe;
            recordInfo.displayLinkSilentRecreates = (typeof os.displayLinkSilentRecreates === 'number') ? os.displayLinkSilentRecreates : 0;
            recordInfo.driverFallbackCount = (typeof os.driverFallbackCount === 'number') ? os.driverFallbackCount : 0;
            recordInfo.driverRunloop = os.driverRunloop || '';
            recordInfo.lastLinkTickAgeMs = (typeof os.lastLinkTickAgeMs === 'number') ? os.lastLinkTickAgeMs : -1;
            recordInfo.nativeStarted = nativeTickedFromStatus(os);
            recordInfo.visible = (typeof os.visible === 'boolean') ? os.visible : true;
            recordInfo.renderer = os.renderer || os.mode || '';
            recordInfo.driver = os.driver || '';
            recordInfo.mode = os.mode || '';
            recordInfo.engine = os.engine || '';
            recordInfo.sendEngine = os.sendEngine || '';
            recordInfo.htmlMode = os.htmlMode || '';
            recordInfo.pushes = (typeof os.pushes === 'number') ? os.pushes : 0;
            recordInfo.sends = (typeof os.sends === 'number') ? os.sends : 0;
            recordInfo.evalSceneSends = (typeof os.evalSceneSends === 'number') ? os.evalSceneSends : 0;
            recordInfo.coalesced = (typeof os.coalesced === 'number') ? os.coalesced : 0;
            recordInfo.sceneSeq = (typeof os.sceneSeq === 'number') ? os.sceneSeq : 0;
            recordInfo.sentSeq = (typeof os.sentSeq === 'number') ? os.sentSeq : 0;
            recordInfo.pending = !!os.pending;
            recordInfo.inFlight = !!os.inFlight;
            recordInfo.scheduled = !!os.scheduled;
            recordInfo.delayedSends = (typeof os.delayedSends === 'number') ? os.delayedSends : 0;
            recordInfo.sendTimeouts = (typeof os.send_timeouts === 'number') ? os.send_timeouts : 0;
            recordInfo.lastSceneAgeMs = (typeof os.last_scene_age_ms === 'number') ? os.last_scene_age_ms : -1;
            recordInfo.loopHz = (typeof os.loopHz === 'number') ? os.loopHz : 0;
            recordInfo.sendRttMs = (typeof os.send_rtt_ms === 'number') ? os.send_rtt_ms : 0;
            recordInfo.sendEwmaMs = (typeof os.send_ewma_ms === 'number') ? os.send_ewma_ms : 0;
            recordInfo.lastSendMs = (typeof os.last_send_ms === 'number') ? os.last_send_ms : 0;
            recordInfo.lastSendAgeMs = (typeof os.last_send_age_ms === 'number') ? os.last_send_age_ms : -1;
            if (typeof os.fps === 'number') renderInfo.fps = os.fps;
            if (typeof os.drawFps === 'number') renderInfo.drawFps = os.drawFps;
            if (typeof os.targetFps === 'number') renderInfo.targetFps = os.targetFps;
            if (typeof os.ops === 'number') renderInfo.ops = os.ops;
            recordInfo.method = os.captureMethod || os.recordMethod || '';
            if (os.native && typeof os.native === 'object') renderInfo.native = os.native;
            if (typeof os.renderScale === 'number' && os.renderScale > 0) renderInfo.renderScale = os.renderScale;
            else if (os.native && typeof os.native.renderScale === 'number') renderInfo.renderScale = os.native.renderScale;
        }
    } catch (e) {}
}

function addChromeOps(ops, LW, LH, progress, now) {
    var fps = renderInfo.fps > 0 ? renderInfo.fps : loopFps;
    if (cfg.showStats) {
        var n = entityStats.detected;
        var stText = n + ' players  ' + Math.round(fps) + 'fps';
        if (cfg.showBreakdown) stText += ' | team ' + entityStats.team + ' | enemy ' + entityStats.enemy + ' | bot ' + entityStats.bot;
        if (cfg.autoAim) { var aimLabel = autoAimStatusLabel(); if (aimLabel) stText += ' | AIM ' + aimLabel; }
        // One compact line (no second centre line: the game compass / team HUD lives there). Same anchors as
        // before (left x=8 y=12 / right x=LW-8 y=12 / centre x=LW/2 y=14) with size 10 semibold on a soft dark
        // chip so it stays readable over bright sky/grass. Chip = estimated text width + 2*5 pt padding.
        var stPadEdge = ESP_SAFE_MARGIN - 1;          // chip sits 3 pt from the screen edge (text stays at 8 pt)
        var stChipMaxW = Math.max(16, LW - 2 * stPadEdge);
        var stChipW = Math.min(Math.ceil(espTextWidth(stText, ESP_HUD_STATS_SIZE, false, true)) + 2 * ESP_HUD_PAD_X + 1, stChipMaxW);
        var stChipH = 2 * ESP_HUD_PAD_Y + ESP_HUD_STATS_SLOT;
        var stX = 8, stY = 12, stAlign = 'left', stChipX = stX - ESP_HUD_PAD_X, stChipY = stY - ESP_HUD_STATS_BASE - ESP_HUD_PAD_Y;
        if (cfg.statsPosition === 'topRight') {
            stX = LW - 8; stAlign = 'right';
            stChipX = stX + ESP_HUD_PAD_X - stChipW; stChipY = stY - ESP_HUD_STATS_BASE - ESP_HUD_PAD_Y;
        } else if (cfg.statsPosition === 'topCenter') {
            stX = LW / 2; stY = 14; stAlign = 'center';
            stChipX = stX - stChipW / 2; stChipY = stY - ESP_HUD_STATS_BASE - ESP_HUD_PAD_Y;
        }
        ops.push({ t: 'rect', x: pad4(stChipX), y: pad4(stChipY), w: pad4(stChipW), h: pad4(stChipH), c: 'rgba(0,0,0,0.38)', fill: true });
        ops.push({ t: 'text', x: pad4(stX), y: stY, s: stText, size: ESP_HUD_STATS_SIZE, c: 'rgba(255,255,255,0.95)', align: stAlign, weight: '600', shadow: true, maxw: pad4(stChipW - 2 * ESP_HUD_PAD_X) });
    }
    if (cfg.showProgress && progress) {
        // Progress stays mono (stable width) at x=8 / baseline LH-8 on a subtle dark chip; long lines condense
        // inside the chip (maxw) instead of spilling past the screen edge.
        var prChipW = Math.min(Math.ceil(espTextWidth(progress, ESP_HUD_PROG_SIZE, true, false)) + 2 * ESP_HUD_PAD_X + 1, Math.max(16, LW - 2 * ESP_HUD_EDGE));
        var prChipH = 2 * ESP_HUD_PAD_Y + ESP_HUD_PROG_SLOT;
        var prBaseline = LH - 8;
        var prChipY = prBaseline - ESP_HUD_PROG_BASE - ESP_HUD_PAD_Y;
        ops.push({ t: 'rect', x: pad4(8 - ESP_HUD_PAD_X), y: pad4(prChipY), w: pad4(prChipW), h: pad4(prChipH), c: 'rgba(0,0,0,0.34)', fill: true });
        ops.push({ t: 'text', x: 8, y: pad4(prBaseline), s: progress, size: ESP_HUD_PROG_SIZE, c: 'rgba(255,255,255,0.84)', align: 'left', weight: '500', mono: true, shadow: true, maxw: pad4(prChipW - 2 * ESP_HUD_PAD_X) });
    }
}

function buildDemoItems(now, LW, LH) {
    var t = now / 1000;
    var kinds = ['team', 'enemy', 'enemy', 'team', 'enemy', 'bot', 'enemy', 'enemy'];
    var list = [];
    for (var i = 0; i < 8; i++) {
        var kind = kinds[i];
        var cx = LW * (0.12 + 0.76 * (0.5 + 0.42 * Math.sin(t * 0.6 + i * 1.31)));
        var feet = LH * (0.48 + 0.44 * (0.5 + 0.45 * Math.cos(t * 0.45 + i * 0.77)));
        var h = LH * (0.10 + 0.035 * ((i % 4) + 1));
        var w = Math.max(8, h * 0.34);
        var box = { l: cx - w / 2, r: cx + w / 2, t: feet - h, b: feet };
        var mid = cx, top = box.t, bot = box.b, bw = w, bh = h;
        var bones = [
            { x: mid, y: top + 0.09 * bh }, { x: mid, y: top + 0.19 * bh }, { x: mid, y: top + 0.52 * bh },
            { x: mid - 0.34 * bw, y: top + 0.23 * bh }, { x: mid - 0.42 * bw, y: top + 0.38 * bh }, { x: mid - 0.36 * bw, y: top + 0.52 * bh },
            { x: mid + 0.34 * bw, y: top + 0.23 * bh }, { x: mid + 0.42 * bw, y: top + 0.38 * bh }, { x: mid + 0.36 * bw, y: top + 0.52 * bh },
            { x: mid - 0.18 * bw, y: top + 0.54 * bh }, { x: mid - 0.22 * bw, y: top + 0.76 * bh }, { x: mid - 0.20 * bw, y: bot },
            { x: mid + 0.18 * bw, y: top + 0.54 * bh }, { x: mid + 0.22 * bw, y: top + 0.76 * bh }, { x: mid + 0.20 * bw, y: bot }
        ];
        var dist = 18 + i * 22 + 6 * Math.sin(t * 0.9 + i);
        // One demo name is intentionally long to exercise the 16-cell ellipsis + chip fit in the renderer test.
        var dispName = (kind === 'team' ? 'Ally' : kind === 'bot' ? 'Bot' : 'Enemy') + (i + 1);
        if (i === 2) dispName = 'Enemy3_LongDisplayName';
        list.push({
            isBot: kind === 'bot', isTeammate: kind === 'team', isEnemy: kind === 'enemy', hasTeam: true, team: i % 3,
            box: box, bones: bones, hasHp: true, hp: clamp(0.35 + 0.6 * (0.5 + 0.5 * Math.sin(t * 1.1 + i * 1.1)), 0, 1),
            name: dispName, dist: dist, distText: i < cfg.distanceTopN
        });
    }
    return list;
}

// Props/HP/name/faction are read for draw candidates and AutoAim circle candidates. HP/is_dying state is always
// read (even with showHpBar/showNames OFF) so confirmed dead entities leave ESP/AutoAim immediately; names/faction
// are only read when their display/team-palette settings need them.
// Sliceable variant used by the P2 props task: returns ORCH_PENDING_MAP when the class-map build yielded (the
// record's working props are left untouched and the caller retries the same record on the next slice).
function updateDrawCandidatePropsStep(rec, now, ctx) {
    if (rec.propWantKey !== PROP_WANT_KEY || now - (rec.lastPropsRead || 0) >= 1500) {
        var upd = entityPropsUpdate(rec, now, ctx || null);
        if (upd === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
        rec.propWantKey = PROP_WANT_KEY;
        rec.lastPropsRead = now;
    }
    // Poll faster once HP=0 is seen so death is confirmed after the 300 ms stable-zero guard (~400 ms total),
    // instead of waiting for the old 1 s record-age / draw-skip delays.
    var interval = (rec.zeroHpSince || rec.propHealth === 0) ? 100 : 500;
    if (now - (rec.lastHealthRead || 0) > interval) {
        rec.lastHealthRead = now;
        refreshEntityHealth(rec);
    }
    return true;
}
function updateDrawCandidateProps(rec, now) {
    updateDrawCandidatePropsStep(rec, now, null);
}

function buildOps(now) {
    var ops = [];
    var LW = rotationState.logicalW, LH = rotationState.logicalH;
    lastDrawnItems = [];
    if (cfg.demo) {
        var demos = buildDemoItems(now, LW, LH);
        var filtered = [];
        for (var df = 0; df < demos.length; df++) {
            if (cfg.hideBots && demos[df].isBot) continue;
            if (!cfg.showTeam && demos[df].isTeammate) continue;
            if (cfg.maxDistance > 0 && demos[df].dist > cfg.maxDistance) continue;
            filtered.push(demos[df]);
        }
        demos = filtered;
        var st = { avatars: demos.length + 1, team: 0, enemy: 0, bot: 0, detected: 0, drawn: demos.length, inFront: demos.length, onScreen: demos.length, self: 1, pending: 0, unresolved: 0 };
        for (var d = 0; d < demos.length; d++) {
            if (demos[d].isBot) st.bot++;
            else if (demos[d].isTeammate) st.team++;
            else st.enemy++;
            lastDrawnItems.push({ id: demos[d].name, type: 'Demo', kind: demos[d].isBot ? 'bot' : (demos[d].isTeammate ? 'team' : 'enemy'), dist: Math.round(demos[d].dist), box: demos[d].box, bones: true, hp: Math.round(demos[d].hp * 100) / 100 });
        }
        st.detected = st.team + st.enemy + st.bot;
        entityStats = st;
        drawEntitiesOps(demos, ops, LW, LH);
        autoAimDrawCircleOnly(now, ops, LW, LH);
        addChromeOps(ops, LW, LH, 'ESP: demo data (renderer test) / avatars ' + st.avatars + ' (team ' + st.team + ', enemy ' + st.enemy + ', bot ' + st.bot + ')', now);
        return ops;
    }
    // P0 rendering consumes ONLY atomically committed, immutable record snapshots (rec.snap) and recomputes the
    // projection/box purely from the current camera: no memory reads happen in the P0 scene-build path.
    var candidates = collectDrawCandidateRecords(now);
    var items = [];
    var excludedDead = 0;
    for (var i = 0; i < candidates.length && items.length < cfg.maxEntities; i++) {
        var ci = candidates[i], rr = ci.s;
        // Confirmed dead (alive=false is only set after the stable-zero + min-age guard): exclude immediately
        // from drawing/statistics and do not let it consume one of the maxEntities slots.
        if (aimEntityDead(rr)) { excludedDead++; continue; }
        var vis = computeEntityVisualFromSnap(rr, now, ci.view);
        if (!vis || !vis.box) continue;
        var wrec = entityCache.get(rr.ptr);
        if (wrec) wrec.headPoint = vis.headPoint;
        items.push({
            isBot: rr.isBot, isTeammate: rr.isTeammate, isEnemy: rr.isEnemy, hasTeam: rr.hasTeam, team: rr.team,
            box: vis.box, bones: vis.bones, hp: rr.hp, hasHp: rr.hasHp, name: rr.name, dist: ci.view.dist, distText: i < cfg.distanceTopN,
            headPoint: vis.headPoint, headApprox: !!vis.headApprox, faction: rr.faction
        });
        lastDrawnItems.push({
            id: rr.id, type: rr.typeName, kind: rr.isBot ? 'bot' : (rr.isTeammate ? 'team' : 'enemy'),
            dist: Math.round(ci.view.dist * 10) / 10, box: vis.box, bones: vis.bones ? vis.bones.length : 0,
            hasHp: rr.hasHp, hp: rr.hasHp ? Math.round(rr.hp * 100) / 100 : -1, name: rr.name || '',
            headPoint: vis.headPoint ? [pad4(vis.headPoint.x), pad4(vis.headPoint.y)] : null,
            headApprox: !!vis.headApprox, faction: rr.faction, propMapOk: !!rr.propMapOk
        });
    }
    entityStats.drawn = items.length;
    entityStats.excludedDead = excludedDead;
    drawEntitiesOps(items, ops, LW, LH);
    // AutoAim control already ran in the P0 pre phase (touch safety + target selection). Its circle op is appended
    // here so the op order stays identical to the previous synchronous pipeline (entities -> AutoAim -> chrome).
    var autoOps = (SCHED && SCHED.rt && SCHED.rt.autoOps) ? SCHED.rt.autoOps : null;
    if (autoOps) for (var ao = 0; ao < autoOps.length; ao++) ops.push(autoOps[ao]);
    var engOk = mem.engineReady() && PID > 0;
    var camOk = cam.valid;
    var avOk = py.ok && spaceState.obj > 0;
    var posOk = selfState.ok;
    var prog = 'ESP: engine ' + (engOk ? 'OK' : 'NO') + ' / cam ' + (camOk ? 'OK' : 'NO') + ' / pos ' + (posOk ? 'OK' : (selfState.obj ? 'NO' : '-'))
        + ' / avatars ' + (avOk ? (entityStats.avatars + ' (team ' + entityStats.team + ', enemy ' + entityStats.enemy + ', bot ' + entityStats.bot + ')') : '?');
    if (entityStats.unresolved > 0) prog += ' / unresolved ' + entityStats.unresolved;
    if (lastErrors.engine) prog += ' [' + lastErrors.engine + ']';
    else if (lastErrors.py) prog += ' [' + lastErrors.py + ']';
    else if (lastErrors.cam) prog += ' [' + lastErrors.cam + ']';
    prog += ' / loop ' + (loopFps > 0 ? loopFps.toFixed(0) : '?') + 'Hz';
    addChromeOps(ops, LW, LH, prog, now);
    return ops;
}

// ---------------------------------------------------------------------------------------------------------
// Snapshot layer: background tasks mutate working entity records; P0 readers (AutoAim control, scene build) only
// ever read the last atomically committed snapshot object (rec.snap). A slice that throws or yields mid-record
// leaves the previous snapshot untouched, so AutoAim/draw keep working on the last valid data.
// ---------------------------------------------------------------------------------------------------------
function commitSnapshot(rec, now, groups) {
    if (!rec) return null;
    if (now === undefined) now = Date.now();
    var prev = rec.snap;
    var g = groups || 'all';
    var all = (g === 'all') || !prev;
    var s;
    if (prev) {
        s = {};
        for (var k in prev) if (Object.prototype.hasOwnProperty.call(prev, k)) s[k] = prev[k];
        s.gen = (prev.gen || 0) + 1;
        s.at = now;
    } else {
        s = { gen: 1, at: now, ptr: rec.ptr, id: rec.id, typeName: rec.typeName, initAt: rec.initAt || 0, resolvedAt: rec.resolvedAt || 0 };
    }
    var gs = {};
    var parts = String(g).split(',');
    for (var p = 0; p < parts.length; p++) gs[parts[p]] = true;
    if (all) { gs.pos = gs.static = gs.props = gs.visual = gs.seen = true; }
    if (gs.pos) {
        s.hasWorld = !!rec.hasWorld;
        s.world = rec.world ? [rec.world[0], rec.world[1], rec.world[2]] : null;
        s.rot = rec.rot ? [rec.rot[0], rec.rot[1], rec.rot[2], rec.rot[3], rec.rot[4], rec.rot[5], rec.rot[6], rec.rot[7], rec.rot[8]] : null;
        s.vel = rec.vel ? [rec.vel[0], rec.vel[1], rec.vel[2]] : null;
        s.velValid = !!rec.velValid;
        s.predWorld = rec.predWorld ? [rec.predWorld[0], rec.predWorld[1], rec.predWorld[2]] : (rec.world ? [rec.world[0], rec.world[1], rec.world[2]] : null);
        s.predActive = !!rec.predActive;
        s.dist = rec.dist || 0;
        s.proj = rec.proj || null;
        s.projRaw = rec.projRaw || null;
        s.inFront = !!rec.inFront;
        s.onScreen = !!rec.onScreen;
        s.onScreenMargin = !!rec.onScreenMargin;
        s.rawInFront = !!rec.rawInFront;
        s.rawOnScreen = !!rec.rawOnScreen;
        s.rawOnScreenMargin = !!rec.rawOnScreenMargin;
    }
    if (gs.static) {
        s.resolved = !!rec.resolved;
        s.modelResolved = !!rec.modelResolved;
        s.isSelf = !!rec.isSelf;
        s.isBot = !!rec.isBot;
        s.isTeammate = !!rec.isTeammate;
        s.isEnemy = !!rec.isEnemy;
        s.baseBot = !!rec.baseBot;
        s.robotFlag = !!rec.robotFlag;
        s.inTeamKnown = !!rec.inTeamKnown;
        s.isInTeam = !!rec.isInTeam;
        s.oriName = rec.oriName || '';
        s.id = rec.id;
        s.typeName = rec.typeName;
        s.visible = rec.visible;
        s.vis = rec.vis;
        s.visibleKnown = rec.visibleKnown;
        s.visKnown = rec.visKnown;
        s.visState = rec.visState;
    }
    if (gs.props) {
        s.alive = rec.alive !== false;
        s.dead = aimEntityDead(rec);
        s.downed = aimEntityDowned(rec);
        s.downedKnown = !!rec.downedKnown;
        s.downedState = rec.downedState;
        s.isDying = !!rec.isDying;
        s.hasHp = !!rec.hasHp;
        s.hp = rec.hp;
        s.propHealth = (rec.propHealth === undefined ? null : rec.propHealth);
        s.propMaxHealth = (rec.propMaxHealth === undefined ? null : rec.propMaxHealth);
        s.name = rec.name || '';
        s.propName = rec.propName || '';
        s.faction = (rec.faction === undefined ? null : rec.faction);
        s.hasTeam = !!rec.hasTeam;
        s.team = rec.team || 0;
        s.teamFromFaction = !!rec.teamFromFaction;
        s.roleId = rec.roleId || '';
        s.headUrl = rec.headUrl || '';
        s.propMapOk = !!rec.propMapOk;
        s.propChainOk = !!rec.propChain;
    }
    if (gs.visual) {
        s.headLocal = rec.headLocal ? [rec.headLocal[0], rec.headLocal[1], rec.headLocal[2]] : null;
        s.neckLocal = rec.neckLocal ? [rec.neckLocal[0], rec.neckLocal[1], rec.neckLocal[2]] : null;
        s.headLocalReady = !!rec.headLocalReady;
        s.headLocalAt = rec.headLocalAt || 0;
        s.headApprox = !!rec.headApprox;
        s.skeletonNative = rec.skeletonNative || 0;
        s.skeletonSource = rec.skeletonSource || '';
        s.boneResolved = !!rec.boneResolved;
        s.boneBegin = rec.boneBegin || 0;
        s.boneCount = rec.boneCount || 0;
        if (rec.boneIdx) {
            var bi = {};
            for (var bk in rec.boneIdx) if (Object.prototype.hasOwnProperty.call(rec.boneIdx, bk)) bi[bk] = rec.boneIdx[bk];
            s.boneIdx = bi;
        } else s.boneIdx = null;
        s.boneOrder = rec.boneOrder ? rec.boneOrder.slice() : null;
        s.boneLocals = rec.boneLocals ? rec.boneLocals.map(function (v) { return v ? [v[0], v[1], v[2]] : null; }) : null;
        s.boneLocalReady = !!rec.boneLocalReady;
        s.boneLocalAt = rec.boneLocalAt || 0;
        s.headOnlyBegin = rec.headOnlyBegin || 0;
        s.headOnlyCount = rec.headOnlyCount || 0;
    }
    if (gs.seen) s.lastSeen = rec.lastSeen || 0;
    rec.snap = s;
    rec.snapGen = s.gen;
    SCHED.snapStats.commits++;
    SCHED.snapStats.lastGen = s.gen;
    return s;
}

// Pure projection of a snapshot with the CURRENT camera (raw + predicted camera via w2s), mirroring the old
// scanEntityCandidates math without any memory reads.
function computeSnapshotProjection(s, now) {
    if (!s || !s.hasWorld || !s.world || !cam.valid) return null;
    var w = s.world;
    var rawProj = w2sRaw(w[0], w[1], w[2]);
    var rawOnScreen = false, rawMargin = false, rawInFront = false, rawDist = 0;
    if (rawProj) {
        rawInFront = rawProj.inFront;
        rawOnScreen = rawInFront && rawProj.u >= 0 && rawProj.u <= 1 && rawProj.v >= 0 && rawProj.v <= 1;
        rawMargin = rawInFront && rawProj.u >= -0.2 && rawProj.u <= 1.2 && rawProj.v >= -0.2 && rawProj.v <= 1.2;
        var rdx = w[0] - cam.ox, rdy = w[1] - cam.oy, rdz = w[2] - cam.oz;
        rawDist = Math.sqrt(rdx * rdx + rdy * rdy + rdz * rdz) * WORLD_TO_M;
    }
    var predW = (s.predActive && s.predWorld) ? s.predWorld : w;
    var predProj = w2s(predW[0], predW[1], predW[2]);
    var view = { proj: predProj || null, projRaw: rawProj || null, rawInFront: rawInFront, rawOnScreen: rawOnScreen,
        rawOnScreenMargin: rawMargin, dist: rawDist, inFront: false, onScreen: false, onScreenMargin: false };
    if (predProj) {
        view.inFront = predProj.inFront;
        view.onScreen = predProj.inFront && predProj.u >= 0 && predProj.u <= 1 && predProj.v >= 0 && predProj.v <= 1;
        view.onScreenMargin = predProj.inFront && predProj.u >= -0.2 && predProj.u <= 1.2 && predProj.v >= -0.2 && predProj.v <= 1.2;
    }
    return view;
}

// Draw candidate selection from committed snapshots (sorted by distance to camera, filters identical to buildOps).
function collectDrawCandidateRecords(now, forBackground) {
    var out = [];
    entityCache.forEach(function (rec) {
        var s = rec && rec.snap;
        if (!s) return;
        if (!s.resolved || !s.modelResolved || !s.hasWorld || !s.world) return;
        // Avatars that left the AOI dicts keep their last projection for a short cache lifetime; never draw a
        // stale ghost after they disappeared from the candidate lists.
        if (forBackground) {
            // Background prop/visual refresh follows the latest completed candidate gather (active set), so a fake
            // clock jump / deferred P3 slice does not drop entities from P2 just because snapshot.lastSeen is old.
            if (!activeCandidatePtrs.has(s.ptr)) return;
        } else if (!s.lastSeen || now - s.lastSeen > 1200) return;
        if (s.isSelf) return;
        if (cfg.hideBots && s.isBot) return;
        if (!cfg.showTeam && s.isTeammate) return;
        var view = computeSnapshotProjection(s, now);
        if (!view || !view.proj || !view.inFront || !view.onScreenMargin) return;
        if (cfg.maxDistance > 0 && view.dist > cfg.maxDistance) return;
        out.push({ rec: rec, s: s, view: view });
    });
    out.sort(function (a, b) { return a.view.dist - b.view.dist; });
    return out;
}

// Entity records whose props/health the AutoAim pipeline needs refreshed (inside aim circle+margin or already
// dead/dying), mirroring the old updateDrawCandidateProps call inside autoAimBuildCandidates.
function collectAimCandidateRecords(now, forBackground) {
    var out = [];
    if (!cfg.autoAim) return out;
    var LW = rotationState.logicalW, LH = rotationState.logicalH;
    var cx = LW / 2, cy = LH / 2, radius = cfg.autoAimRadius;
    entityCache.forEach(function (rec) {
        var s = rec && rec.snap;
        if (!s || !s.resolved || !s.modelResolved || !s.hasWorld || !s.world) return;
        if (forBackground) { if (!activeCandidatePtrs.has(s.ptr)) return; }
        else if (!s.lastSeen || now - s.lastSeen > 1200) return;
        if (s.isSelf || s.isTeammate === true) return;
        if (s.isBot && !cfg.autoAimIncludeBots) return;
        var aw = autoAimAimWorld(s, now);
        if (!aw) return;
        var pr = w2s(aw.world[0], aw.world[1], aw.world[2]);
        if (!pr || !pr.inFront || !fin(pr.u) || !fin(pr.v)) return;
        var px = pr.u * LW, py = pr.v * LH;
        var dist = Math.sqrt((px - cx) * (px - cx) + (py - cy) * (py - cy));
        if (dist <= radius + 80 || s.alive === false || s.isDying === true) out.push(rec);
    });
    return out;
}

// Draw candidates (live ones up to maxEntities, dead encountered first still refreshed) + AutoAim candidates.
function collectPropCandidateRecords(now) {
    var out = [], seen = new Set();
    var list = collectDrawCandidateRecords(now, true);
    var live = 0;
    for (var i = 0; i < list.length && live < cfg.maxEntities; i++) {
        var it = list[i];
        if (!it.rec || seen.has(it.rec.ptr)) continue;
        seen.add(it.rec.ptr);
        out.push(it.rec);
        if (!aimEntityDead(it.s)) live++;
    }
    var aim = collectAimCandidateRecords(now, true);
    for (var j = 0; j < aim.length; j++) {
        var r = aim[j];
        if (!r || seen.has(r.ptr)) continue;
        seen.add(r.ptr);
        out.push(r);
    }
    return out;
}

// Pure box / bone / head projection from a committed snapshot and the current camera. Mirrors buildEntityVisual
// math exactly (tight bone-box, head marker from real head local or neck+0.22m estimate, entity-height fallback).
function computeEntityVisualFromSnap(s, now, viewArg) {
    if (!s || !s.world) return null;
    var view = viewArg || computeSnapshotProjection(s, now);
    if (!view || !view.proj) return null;
    var LW = rotationState.logicalW, LH = rotationState.logicalH;
    var p = view.proj;
    var feetX = p.u * LW, feetY = p.v * LH;
    var box = null, bonePts = null, headPoint = null;
    var headWanted = cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0;
    if (cfg.showBones) {
        if (s.boneResolved && s.boneIdx && isPtr(s.boneBegin) && s.rot) {
            if (headWanted && s.headLocal && s.rot && s.world) {
                var hw0 = boneWorld(s.rot, s.world, s.headLocal);
                var hpr0 = w2s(hw0[0], hw0[1], hw0[2]);
                if (hpr0 && hpr0.inFront) headPoint = { x: hpr0.u * LW, y: hpr0.v * LH };
            }
            if (s.boneResolved && s.boneLocalReady && s.boneLocals && s.boneOrder && s.boneIdx) {
                var idx = s.boneIdx, order = s.boneOrder, locals = s.boneLocals;
                var screen = [], okAny = false, neckLocal = null;
                for (var i = 0; i < order.length; i++) {
                    var loc = locals[i];
                    if (!loc) { screen.push(null); continue; }
                    if (idx.neck >= 0 && order[i] === idx.neck) neckLocal = loc;
                    var w = boneWorld(s.rot, s.world, loc);
                    var pr = w2s(w[0], w[1], w[2]);
                    if (pr && pr.inFront) { screen.push({ x: pr.u * LW, y: pr.v * LH }); okAny = true; }
                    else screen.push(null);
                }
                // Some costume rigs have no head bone at all (only biped Neck + FACIAL_* bones): estimate the head
                // as neck local + HEAD_NECK_OFFSET_Y along model-space +Y and transform it with R_entity.
                if (!screen[0] && idx.neck >= 0 && neckLocal) {
                    var hl = [neckLocal[0], neckLocal[1] + HEAD_NECK_OFFSET_Y, neckLocal[2]];
                    var hw = boneWorld(s.rot, s.world, hl);
                    var hpr = w2s(hw[0], hw[1], hw[2]);
                    if (hpr && hpr.inFront) {
                        screen[0] = { x: hpr.u * LW, y: hpr.v * LH };
                        okAny = true;
                    }
                }
                if (!screen[4] && screen[3] && screen[5]) screen[4] = { x: (screen[3].x + screen[5].x) / 2, y: (screen[3].y + screen[5].y) / 2 };
                if (!screen[7] && screen[6] && screen[8]) screen[7] = { x: (screen[6].x + screen[8].x) / 2, y: (screen[6].y + screen[8].y) / 2 };
                if (headPoint && !screen[0]) screen[0] = headPoint;
                if (okAny) {
                    bonePts = screen;
                    var minX = 1e9, maxX = -1e9, minY = 1e9, maxY = -1e9, cnt = 0;
                    for (var q = 0; q < screen.length; q++) {
                        if (!screen[q]) continue;
                        var qq = screen[q];
                        if (qq.x < minX) minX = qq.x;
                        if (qq.x > maxX) maxX = qq.x;
                        if (qq.y < minY) minY = qq.y;
                        if (qq.y > maxY) maxY = qq.y;
                        cnt++;
                    }
                    if (cnt >= 3 && maxY > minY) {
                        var padX = 1.5, padT = 1.5, padB = 1.0;
                        box = { l: minX - padX, r: maxX + padX, t: minY - padT, b: maxY + padB };
                    }
                }
            }
        }
    }
    if (!cfg.showBones && headWanted) {
        // Head-only lightweight path: head local (real head bone or neck + 0.22 m estimate) refreshed by P2 visuals.
        if (s.rot && s.world && s.headLocal && s.headLocalReady) {
            var hwOnly = boneWorld(s.rot, s.world, s.headLocal);
            var hpOnly = w2s(hwOnly[0], hwOnly[1], hwOnly[2]);
            if (hpOnly && hpOnly.inFront) headPoint = { x: hpOnly.u * LW, y: hpOnly.v * LH };
        }
    }
    if (!box) {
        var cot = 1 / Math.tan(cam.fov * Math.PI / 360);
        var depth = Math.max(p.depth, 0.5);
        var hn = 0.5 * ENTITY_HEIGHT * cot / depth;
        var wn = hn * (52 / 180) * (cam.h / cam.w);
        var heightPx = hn * LH, widthPx = Math.max(2, wn * LW);
        if (heightPx < 6) heightPx = 6;
        if (widthPx < 3) widthPx = 3;
        box = { l: feetX - widthPx / 2, r: feetX + widthPx / 2, t: feetY - heightPx, b: feetY };
    }
    return { box: box, bones: bonePts, headPoint: headPoint, headApprox: !!s.headApprox, proj: p, dist: view.dist };
}

// ---------------------------------------------------------------------------------------------------------
// Cooperative per-feature orchestrator (scheduler): priority classes P0..P3, per-tick read/ms budgets, slice
// cursors, failure isolation/backoff, lag watchdog with P2/P3 shedding, and espStatus().scheduler diagnostics.
// ---------------------------------------------------------------------------------------------------------
var ORCH_CONTINUE = { orchContinue: true };
var ORCH_PENDING_MAP = { orchPending: true };
var SCHED = {
    enabled: true, tick: 0, tasks: [], byName: {}, startedAt: 0,
    snapStats: { commits: 0, lastGen: 0 },
    limits: {
        totalReads: 2700, p0ReserveReads: 260, p1Reads: 520, p2Reads: 1250, p3Reads: 450,
        bgMsFrac: 0.42, maxSliceMs: 2.4, hardMarginReads: 64, p0PostReserveReads: 24
    },
    adapt: { level: 0, slowStreak: 0, fastStreak: 0, shedCount: 0, restoreCount: 0, lastShedAt: 0, lastRestoreAt: 0, reason: '',
             autoAimLocked: false, lockPriority: false, p1Rate: 1, p2Rate: 1, p3Rate: 1, p2Paused: false, p3Paused: false,
             p1ReadScale: 1, p2ReadScale: 1, p3ReadScale: 1, lastSlowTrigger: false },
    lastTick: { reads: 0, readsP0: 0, readsP1: 0, readsP2: 0, readsP3: 0, msP0: 0, msP1: 0, msP2: 0, msP3: 0, workMs: 0,
        readsMax: 0, deferred: 0, skipped: 0, budgetHits: 0, errors: 0, shed: false, capHit: false,
        readsBudgetTotal: 0, p0Reserve: 0, p1ReadsBudget: 0, p2ReadsBudget: 0, p3ReadsBudget: 0,
        p1MsBudget: 0, p2MsBudget: 0, p3MsBudget: 0, bgMsBudget: 0, readCapTotal: 0, hardCapMargin: 64 },
    ewma: { p0Ms: 0, p1Ms: 0, p2Ms: 0, p3Ms: 0, readsP0: 0, readsP1: 0, readsP2: 0, readsP3: 0, workMs: 0,
        p0MsMax: 0, p1MsMax: 0, p2MsMax: 0, p3MsMax: 0, readsP0Max: 0, readsP1Max: 0, readsP2Max: 0, readsP3Max: 0 },
    budgets: null, rt: null, prevAvatarsAtTick: 0, pendingRecovery: null, lastPeriodMs: 16.7, slowThresholdMs: 9, lastReadCap: 0
};
function round1(v) { return Math.round((v || 0) * 10) / 10; }
function round2(v) { return Math.round((v || 0) * 100) / 100; }
function round3(v) { return Math.round((v || 0) * 1000) / 1000; }
function schedLimit(k, d) {
    if (typeof overrides !== 'undefined' && overrides && Object.prototype.hasOwnProperty.call(overrides, k)) {
        var ov = overrides[k];
        if (typeof ov === 'number' && fin(ov)) return ov;
    }
    if (typeof cfg !== 'undefined' && cfg && typeof cfg[k] === 'number' && fin(cfg[k])) return cfg[k];
    return d;
}
function schedFlag(k, d) {
    if (typeof overrides !== 'undefined' && overrides && Object.prototype.hasOwnProperty.call(overrides, k)) {
        var ov = overrides[k];
        if (typeof ov === 'boolean' || typeof ov === 'number') return ov !== false && ov !== 0;
    }
    return !!d;
}
function schedBaseLimits() {
    var L = SCHED.limits, enabled = schedFlag('schedEnabled', true);
    var total = clamp(Math.round(schedLimit('schedTotalReads', L.totalReads)), 160, 60000);
    var p0Res = clamp(Math.round(schedLimit('schedP0ReserveReads', L.p0ReserveReads)), 24, Math.max(24, total - 120));
    var p1 = Math.max(0, Math.round(schedLimit('schedP1Reads', L.p1Reads)));
    var p2 = Math.max(0, Math.round(schedLimit('schedP2Reads', L.p2Reads)));
    var p3 = Math.max(0, Math.round(schedLimit('schedP3Reads', L.p3Reads)));
    var margin = clamp(Math.round(schedLimit('schedHardMargin', L.hardMarginReads)), 8, 512);
    if (!enabled) { p1 = 6000; p2 = 6000; p3 = 6000; total = 40000; p0Res = 1000; margin = 8; }
    var bgCap = Math.max(0, total - p0Res);
    var sum = p1 + p2 + p3;
    if (sum > bgCap && sum > 0) { var k = bgCap / sum; p1 = Math.floor(p1 * k); p2 = Math.floor(p2 * k); p3 = Math.floor(p3 * k); }
    var period = 1000 / clamp(Math.round(cfg.updateHz || 60), 5, 120);
    var bgMsFrac = L.bgMsFrac;
    var p1Ms = Math.min(L.maxSliceMs, period * bgMsFrac * 0.42);
    var p2Ms = Math.min(L.maxSliceMs, period * bgMsFrac * 0.32);
    var p3Ms = Math.min(L.maxSliceMs, period * bgMsFrac * 0.32);
    return { enabled: enabled, total: total, p0Reserve: p0Res, p1: p1, p2: p2, p3: p3, p1Ms: p1Ms, p2Ms: p2Ms, p3Ms: p3Ms,
        period: period, bgMs: p1Ms + p2Ms + p3Ms, hardMargin: margin, p0PostReserve: L.p0PostReserveReads };
}
function schedComputeBudgets(now) {
    var b = schedBaseLimits(), ad = SCHED.adapt;
    var locked = !!(typeof autoAim !== 'undefined' && autoAim && (autoAim.locked || autoAim.touchDown));
    ad.autoAimLocked = locked;
    var p1r = b.p1, p2r = b.p2, p3r = b.p3, p1m = b.p1Ms, p2m = b.p2Ms, p3m = b.p3Ms;
    var p1Rate = 1, p2Rate = 1, p3Rate = 1, p2Paused = false, p3Paused = false;
    var s2 = 1, s3 = 1;
    if (ad.level === 1) { p2Rate = 1.5; p3Rate = 2.5; s2 = 0.8; s3 = 0.6; p2m *= 0.8; p3m *= 0.6; }
    else if (ad.level === 2) { p2Rate = 2.5; p3Rate = 4; s2 = 0.55; s3 = 0.25; p2m *= 0.6; p3m *= 0.35; }
    else if (ad.level >= 3) { p2Rate = 4; p3Paused = true; s2 = 0.25; s3 = 0; p2m *= 0.35; p3m = 0; }
    ad.lockPriority = locked;
    if (locked) {
        // AutoAim locked/held: prioritise P0/P1 — keep P1 full, trim P2/P3 read budgets and run them less often.
        s2 *= 0.8; s3 *= 0.6; p2Rate *= 1.2; p3Rate *= 1.35;
        if (p3Paused) s3 = 0;
    }
    if (!b.enabled) { p1r = b.p1; p2r = b.p2; p3r = b.p3; p1m = b.p1Ms; p2m = b.p2Ms; p3m = b.p3Ms; p1Rate = p2Rate = p3Rate = 1; p2Paused = p3Paused = false; s2 = s3 = 1; }
    ad.p1Rate = p1Rate; ad.p2Rate = p2Rate; ad.p3Rate = p3Rate; ad.p1ReadScale = 1; ad.p2ReadScale = s2; ad.p3ReadScale = s3;
    ad.p2Paused = p2Paused; ad.p3Paused = p3Paused;
    SCHED.enabled = b.enabled;
    SCHED.budgets = { enabled: b.enabled, total: b.total, p0Reserve: b.p0Reserve, p1: Math.round(p1r * 1), p2: Math.round(p2r * s2), p3: Math.round(p3r * s3),
        p1Ms: p1m, p2Ms: p2m, p3Ms: p3m, bgMs: p1m + p2m + p3m, period: b.period, hardMargin: b.hardMargin, p0PostReserve: b.p0PostReserve };
    SCHED.lastPeriodMs = b.period;
    SCHED.slowThresholdMs = Math.max(2.0, Math.min(b.period * 0.55, 12));
    return SCHED.budgets;
}
function schedUpdateWatchdog(now) {
    var ad = SCHED.adapt, b = schedBaseLimits(), L = SCHED.lastTick;
    var period = b.period;
    var work = L.workMs || 0;
    var readsAvg = readStats.readsAvg || 0;
    var workThr = Math.max(2.0, Math.min(period * 0.55, 12));
    var workHigh = work > workThr;
    var loopHigh = loopMsAvg > Math.max(period * 1.5, period + 4) && work > 1.2;
    var readsHigh = readsAvg > b.total * 0.7;
    var slow = b.enabled && (workHigh || loopHigh || readsHigh);
    var fast = b.enabled && !slow && work <= Math.max(1.0, period * 0.35) && readsAvg <= b.total * 0.5;
    if (!b.enabled) { ad.level = 0; ad.slowStreak = 0; ad.fastStreak = 0; ad.reason = 'disabled'; ad.lastSlowTrigger = false; return; }
    if (slow) {
        ad.slowStreak++; ad.fastStreak = 0; ad.lastSlowTrigger = true;
        ad.reason = workHigh ? ('workMs ' + round2(work) + ' > ' + round2(workThr)) : (loopHigh ? ('loopMs ' + round2(loopMsAvg) + ' slow') : ('readsAvg ' + round1(readsAvg) + ' high'));
        if (ad.level < 3 && (workHigh || ad.slowStreak >= 2 || loopHigh || readsHigh)) {
            ad.level++; ad.shedCount++; ad.lastShedAt = now;
        }
    } else {
        ad.slowStreak = 0; ad.lastSlowTrigger = false;
        if (ad.level > 0) {
            if (fast) ad.fastStreak++;
            if (ad.fastStreak >= 6) { ad.level--; ad.fastStreak = 0; ad.restoreCount++; ad.lastRestoreAt = now; ad.reason = 'restored'; }
        } else ad.fastStreak = 0;
    }
}
function makeTaskRecord(def) {
    return {
        name: String(def.name), priority: def.priority | 0, phase: def.phase || ((def.priority | 0) === 0 ? 'post' : 'bg'),
        intervalMs: Math.max(0, Number(def.intervalMs) || 0), budgetMs: Math.max(0, Number(def.budgetMs) || 0),
        maxReads: def.maxReads === undefined ? 0 : Math.max(0, Number(def.maxReads) || 0),
        deadlineMs: Math.max(0, Number(def.deadlineMs) || 0), sliceable: !!def.sliceable,
        run: def.run, enabled: def.enabled !== false,
        backoffMs: Math.max(0, Number(def.backoffMs) || 100), backoffMaxMs: Math.max(0, Number(def.backoffMaxMs) || 5000),
        maxErrors: Math.max(1, Number(def.maxErrors) || 6), errorDisableMs: Math.max(0, Number(def.errorDisableMs) || 15000),
        pending: false, cursor: null, sliceCursor: null, disabled: false, disabledUntil: 0, disabledReason: '',
        lastRunAt: 0, lastDoneAt: 0, consecutiveErrors: 0, state: {},
        stats: { runs: 0, slices: 0, completed: 0, budgetHits: 0, deferred: 0, skipped: 0, errors: 0, timeouts: 0, deadlineMisses: 0,
            lastMs: 0, avgMs: 0, maxMs: 0, lastReads: 0, readsAvg: 0, readsMax: 0, backoffUntil: 0, lastError: '', lastYieldReason: '',
            sliceCursor: null, consecutiveErrors: 0 }
    };
}
function defineSchedulerTask(def) {
    if (!def || typeof def.run !== 'function' || !def.name) return null;
    if (SCHED.byName[String(def.name)]) removeSchedulerTask(String(def.name));
    var t = makeTaskRecord(def);
    SCHED.tasks.push(t);
    SCHED.byName[t.name] = t;
    return t;
}
function removeSchedulerTask(name) {
    var t = SCHED.byName[name];
    if (!t) return false;
    t.enabled = false;
    delete SCHED.byName[name];
    for (var i = SCHED.tasks.length - 1; i >= 0; i--) if (SCHED.tasks[i] === t) SCHED.tasks.splice(i, 1);
    return true;
}
function schedTaskInterval(t, ad) {
    if (!t.intervalMs) return 0;
    var rate = t.priority === 2 ? ad.p2Rate : (t.priority === 3 ? ad.p3Rate : 1);
    return t.intervalMs * rate;
}
function schedTaskDue(t, now, ad) {
    if (t.pending) return true;
    if (!t.intervalMs) return true;
    if (!t.lastRunAt) return true;
    return (now - t.lastRunAt) >= schedTaskInterval(t, ad) - 0.0001;
}
function schedEffectiveDeadline(t, now, ad) {
    if (!t.deadlineMs) return Infinity;
    var last = t.lastDoneAt || t.lastRunAt || 0;
    return last + schedTaskInterval(t, ad) + t.deadlineMs;
}
function schedCheckDeadline(t, now, ad) {
    if (!t.deadlineMs) return;
    var last = t.lastDoneAt || t.lastRunAt || 0;
    if (now - last > schedTaskInterval(t, ad) + t.deadlineMs) t.stats.deadlineMisses++;
}
function schedRunTask(t, now, opts) {
    var st = t.stats, rt = SCHED.rt;
    var readsStart = readCounter, startMs = Date.now();
    var ctx = {
        name: t.name, priority: t.priority, now: now, tick: SCHED.tick, task: t, state: t.state,
        maxReads: opts.maxReads || 0, maxMs: opts.maxMs || 0, deadlineAt: opts.deadlineAt || 0,
        items: 0, yieldReason: '', cursor: null, isP0: !!opts.isP0,
        readsUsed: function () { return readCounter - readsStart; },
        elapsedMs: function () { return Date.now() - startMs; },
        remainingReads: function () { return this.maxReads > 0 ? Math.max(0, this.maxReads - (readCounter - readsStart)) : 1e9; },
        hardReadsLeft: function () { return opts.hardReadCap ? Math.max(0, opts.hardReadCap - (readCounter - opts.tickReads0)) : 1e9; },
        setCursor: function (c) { this.cursor = c; t.sliceCursor = c; st.sliceCursor = c; },
        yield: function (reason) {
            if (!this.yieldReason) this.yieldReason = reason || 'yield';
            if (opts.hardReadCap && (opts.hardReadCap - (readCounter - opts.tickReads0)) <= 16) {
                this.yieldReason = 'tickReads';
                if (rt) rt.capHit = true;
            }
            return ORCH_CONTINUE;
        },
        shouldYield: function () {
            if (this.yieldReason) return true;
            if (opts.hardReadCap && (opts.hardReadCap - (readCounter - opts.tickReads0)) <= 0) { this.yieldReason = 'tickReads'; if (rt) rt.capHit = true; return true; }
            if (this.maxReads > 0 && (readCounter - readsStart) >= this.maxReads) { this.yieldReason = 'reads'; return true; }
            if (this.maxMs > 0 && (Date.now() - startMs) >= this.maxMs) { this.yieldReason = 'time'; return true; }
            if (this.deadlineAt && Date.now() >= this.deadlineAt) { this.yieldReason = 'deadline'; return true; }
            return false;
        },
        step: function (n) { this.items += (n === undefined ? 1 : n); return this.shouldYield(); }
    };
    var threw = null, res;
    try { res = t.run(now, ctx); } catch (e) { threw = e; }
    var elapsed = Math.max(0, Date.now() - startMs), reads = readCounter - readsStart;
    if (rt) {
        rt.phaseReads[t.priority] = (rt.phaseReads[t.priority] || 0) + reads;
        rt.phaseMs[t.priority] = (rt.phaseMs[t.priority] || 0) + elapsed;
    }
    st.lastMs = elapsed;
    st.avgMs = st.avgMs ? st.avgMs * 0.85 + elapsed * 0.15 : elapsed;
    if (elapsed > st.maxMs) st.maxMs = elapsed;
    st.lastReads = reads;
    st.readsAvg = st.readsAvg ? st.readsAvg * 0.85 + reads * 0.15 : reads;
    if (reads > st.readsMax) st.readsMax = reads;
    st.runs++; st.slices = st.runs;
    t.lastRunAt = now;
    if (threw) {
        st.errors++; st.consecutiveErrors = (st.consecutiveErrors || 0) + 1; t.consecutiveErrors = st.consecutiveErrors;
        st.lastError = String(threw); st.lastYieldReason = 'error';
        st.backoffUntil = now + Math.min(t.backoffMaxMs, t.backoffMs * Math.pow(2, Math.min(10, st.consecutiveErrors - 1)));
        if (st.consecutiveErrors >= t.maxErrors) {
            t.disabled = true; t.disabledUntil = now + t.errorDisableMs;
            t.disabledReason = 'errors=' + st.consecutiveErrors + ' last=' + st.lastError;
            st.backoffUntil = Math.max(st.backoffUntil, t.disabledUntil);
        }
        if (rt) { rt.errors++; rt.phaseErrors = (rt.phaseErrors || 0) + 1; }
        // Failure isolation: AutoAim control errors always release the reserved finger and clear the target.
        if (t.name === 'p0.autoaim') {
            try {
                if (autoAim.touchDown) autoAimReleaseTouch('autoaim-error');
                autoAim.target = null; autoAim.targetId = ''; autoAim.locked = false;
                autoAim.paused = true; autoAim.pauseReason = 'error'; autoAim.lastError = 'autoaim task error: ' + st.lastError;
            } catch (e2) {}
        }
        if (t.name === 'p0.target_camera') { cam.valid = false; }
        return 'error';
    }
    var continued = (res === ORCH_CONTINUE || res === false);
    if (!continued && opts.maxMs > 0 && elapsed > opts.maxMs * 2 + 6) {
        st.timeouts++;
        if (!opts.isP0) {
            st.backoffUntil = Math.max(st.backoffUntil, now + Math.min(t.backoffMaxMs, t.backoffMs * Math.pow(2, Math.min(6, st.timeouts - 1))));
            st.lastYieldReason = 'timeout';
        }
    }
    if (continued) {
        t.pending = true;
        st.budgetHits++; st.deferred++;
        st.lastYieldReason = ctx.yieldReason || 'yield';
        if (ctx.cursor !== null && ctx.cursor !== undefined) { t.sliceCursor = ctx.cursor; st.sliceCursor = ctx.cursor; }
        if (rt) { rt.budgetHits++; rt.deferred++; if (rt.phaseBudgetHits !== undefined) rt.phaseBudgetHits++; }
        return 'continue';
    }
    t.pending = false; t.cursor = null; t.sliceCursor = null; st.sliceCursor = null; st.lastYieldReason = '';
    st.completed++;
    t.lastDoneAt = now;
    t.consecutiveErrors = 0; st.consecutiveErrors = 0;
    if (t.disabled && now >= t.disabledUntil) { t.disabled = false; t.disabledReason = ''; }
    return 'done';
}
function schedRunPhase(phase, now) {
    var i, j, list = [];
    for (i = 0; i < SCHED.tasks.length; i++) { if (SCHED.tasks[i].phase === phase) list.push(SCHED.tasks[i]); }
    var rt = SCHED.rt;
    for (j = 0; j < list.length; j++) {
        var t = list[j];
        if (!t.enabled) continue;
        var st = t.stats;
        if (t.disabledUntil && now >= t.disabledUntil) { t.disabled = false; t.disabledReason = ''; st.backoffUntil = 0; }
        if (t.disabled || (st.backoffUntil && now < st.backoffUntil)) {
            st.skipped++; rt.skipped++; rt.phaseSkipped = (rt.phaseSkipped || 0) + 1;
            if (t.name === 'p0.autoaim') { try { if (autoAim.touchDown) autoAimReleaseTouch('autoaim-backoff'); } catch (eAB) {} }
            continue;
        }
        schedRunTask(t, now, { maxReads: t.maxReads || 0, maxMs: t.budgetMs || 0, isP0: true, hardReadCap: 0, tickReads0: rt.reads0, deadlineAt: 0 });
    }
}
function schedRunBackground(now) {
    var b = SCHED.budgets, rt = SCHED.rt, ad = SCHED.adapt;
    if (!b) return;
    var tickReadsStart = rt.reads0;
    var hardCap = b.total - (b.p0PostReserve + b.hardMargin);
    for (var pr = 1; pr <= 3; pr++) {
        var rate = pr === 2 ? ad.p2Rate : (pr === 3 ? ad.p3Rate : 1);
        var paused = (pr === 2 && ad.p2Paused) || (pr === 3 && ad.p3Paused);
        var priBudget = pr === 1 ? b.p1 : (pr === 2 ? b.p2 : b.p3);
        var priMs = pr === 1 ? b.p1Ms : (pr === 2 ? b.p2Ms : b.p3Ms);
        var priReadsStart = readCounter;
        var priStartMs = Date.now();
        // Gather due tasks of this priority: pending first, then earliest effective deadline, then most overdue,
        // then definition order (priority + deadline/interval ordering).
        var due = [];
        for (var i = 0; i < SCHED.tasks.length; i++) {
            var tt = SCHED.tasks[i];
            if (tt.phase !== 'bg' || tt.priority !== pr || !tt.enabled) continue;
            if (!schedTaskDue(tt, now, ad)) continue;
            var effIv = schedTaskInterval(tt, ad);
            due.push({ t: tt, idx: i, deadlineAt: schedEffectiveDeadline(tt, now, ad),
                overdue: tt.pending ? 1e9 : (now - (tt.lastRunAt || 0) - effIv) });
        }
        due.sort(function (a, c) {
            if (a.t.pending !== c.t.pending) return a.t.pending ? -1 : 1;
            if (a.deadlineAt !== c.deadlineAt) return a.deadlineAt - c.deadlineAt;
            if (a.overdue !== c.overdue) return c.overdue - a.overdue;
            return a.idx - c.idx;
        });
        for (var d = 0; d < due.length; d++) {
            var t = due[d].t, st = t.stats;
            if (t.disabledUntil && now >= t.disabledUntil) { t.disabled = false; t.disabledReason = ''; st.backoffUntil = 0; }
            if (t.disabled || (st.backoffUntil && now < st.backoffUntil)) {
                st.skipped++; rt.skipped++; rt.phaseSkipped = (rt.phaseSkipped || 0) + 1;
                continue;
            }
            if (paused) {
                st.skipped++; st.deferred++; rt.skipped++; rt.deferred++; rt.phaseSkipped = (rt.phaseSkipped || 0) + 1;
                schedCheckDeadline(t, now, ad);
                continue;
            }
            var readsUsedPri = readCounter - priReadsStart;
            var readsUsedTotal = readCounter - tickReadsStart;
            var hardLeft = hardCap - readsUsedTotal;
            var priLeft = priBudget - readsUsedPri;
            var nowMs = Date.now();
            var sliceMsLeft = priMs - (nowMs - priStartMs);
            var sliceReads = Math.min(t.maxReads > 0 ? t.maxReads : priBudget, priLeft, hardLeft);
            if (sliceReads <= 0 || sliceMsLeft <= 0) {
                st.deferred++; st.skipped++; rt.deferred++; rt.skipped++; rt.phaseSkipped = (rt.phaseSkipped || 0) + 1;
                if (hardLeft <= 0) rt.capHit = true;
                schedCheckDeadline(t, now, ad);
                continue;
            }
            var sliceMs = Math.min(t.budgetMs > 0 ? t.budgetMs : sliceMsLeft, sliceMsLeft);
            schedRunTask(t, now, { maxReads: sliceReads, maxMs: sliceMs, isP0: false, hardReadCap: hardCap, tickReads0: tickReadsStart, deadlineAt: 0 });
        }
    }
}
function schedBeginTick(now, shown) {
    SCHED.tick++;
    if (!SCHED.startedAt) SCHED.startedAt = now;
    SCHED.rt = {
        now: now, startMs: now, reads0: readCounter, skel0: skelReadCounter, shown: !!shown,
        targetOk: false, autoOps: [], scene: null, sceneKey: '', sceneJson: '',
        phaseReads: [0, 0, 0, 0], phaseMs: [0, 0, 0, 0],
        deferred: 0, skipped: 0, budgetHits: 0, errors: 0, phaseSkipped: 0, phaseBudgetHits: 0, phaseErrors: 0, capHit: false
    };
    SCHED.prevAvatarsAtTick = entityStats ? (entityStats.avatars || 0) : 0;
    schedUpdateWatchdog(now);
    schedComputeBudgets(now);
}
function schedEndTick(now) {
    var rt = SCHED.rt, L = SCHED.lastTick, b = SCHED.budgets || {};
    if (!rt) return;
    var totalMs = Math.max(0, Date.now() - rt.startMs);
    L.reads = readCounter - rt.reads0;
    L.readsP0 = rt.phaseReads[0]; L.readsP1 = rt.phaseReads[1]; L.readsP2 = rt.phaseReads[2]; L.readsP3 = rt.phaseReads[3];
    L.msP0 = rt.phaseMs[0]; L.msP1 = rt.phaseMs[1]; L.msP2 = rt.phaseMs[2]; L.msP3 = rt.phaseMs[3];
    L.workMs = totalMs;
    L.deferred = rt.deferred; L.skipped = rt.skipped; L.budgetHits = rt.budgetHits; L.errors = rt.errors;
    L.p0Reserve = b.p0Reserve || 0; L.p1ReadsBudget = b.p1 || 0; L.p2ReadsBudget = b.p2 || 0; L.p3ReadsBudget = b.p3 || 0;
    L.p1MsBudget = b.p1Ms || 0; L.p2MsBudget = b.p2Ms || 0; L.p3MsBudget = b.p3Ms || 0; L.bgMsBudget = b.bgMs || 0;
    L.readsBudgetTotal = b.total || 0; L.readCapTotal = b.total || 0; L.hardCapMargin = b.hardMargin || 0;
    if (L.reads > (L.readsMax || 0)) L.readsMax = L.reads;
    L.capHit = !!rt.capHit;
    L.shed = SCHED.adapt.level > 0;
    var E = SCHED.ewma, k = 0.15;
    E.p0Ms = E.p0Ms ? E.p0Ms * (1 - k) + L.msP0 * k : L.msP0;
    E.p1Ms = E.p1Ms ? E.p1Ms * (1 - k) + L.msP1 * k : L.msP1;
    E.p2Ms = E.p2Ms ? E.p2Ms * (1 - k) + L.msP2 * k : L.msP2;
    E.p3Ms = E.p3Ms ? E.p3Ms * (1 - k) + L.msP3 * k : L.msP3;
    E.readsP0 = E.readsP0 ? E.readsP0 * (1 - k) + L.readsP0 * k : L.readsP0;
    E.readsP1 = E.readsP1 ? E.readsP1 * (1 - k) + L.readsP1 * k : L.readsP1;
    E.readsP2 = E.readsP2 ? E.readsP2 * (1 - k) + L.readsP2 * k : L.readsP2;
    E.readsP3 = E.readsP3 ? E.readsP3 * (1 - k) + L.readsP3 * k : L.readsP3;
    E.workMs = E.workMs ? E.workMs * (1 - k) + L.workMs * k : L.workMs;
    if (L.msP0 > E.p0MsMax) E.p0MsMax = L.msP0;
    if (L.msP1 > E.p1MsMax) E.p1MsMax = L.msP1;
    if (L.msP2 > E.p2MsMax) E.p2MsMax = L.msP2;
    if (L.msP3 > E.p3MsMax) E.p3MsMax = L.msP3;
    if (L.readsP0 > E.readsP0Max) E.readsP0Max = L.readsP0;
    if (L.readsP1 > E.readsP1Max) E.readsP1Max = L.readsP1;
    if (L.readsP2 > E.readsP2Max) E.readsP2Max = L.readsP2;
    if (L.readsP3 > E.readsP3Max) E.readsP3Max = L.readsP3;
}
function buildSchedulerStatus(now) {
    var ad = SCHED.adapt, L = SCHED.lastTick, E = SCHED.ewma, b = SCHED.budgets || {};
    var tasks = {}, list = [];
    for (var i = 0; i < SCHED.tasks.length; i++) {
        var t = SCHED.tasks[i], st = t.stats;
        var effIv = schedTaskInterval(t, ad);
        var rec = {
            name: t.name, priority: t.priority, phase: t.phase, intervalMs: t.intervalMs, effectiveIntervalMs: round2(effIv),
            budgetMs: t.budgetMs, maxReads: t.maxReads, deadlineMs: t.deadlineMs, sliceable: !!t.sliceable, enabled: !!t.enabled,
            runs: st.runs, slices: st.slices, completed: st.completed,
            avgMs: round3(st.avgMs), maxMs: round3(st.maxMs), lastMs: round3(st.lastMs),
            lastReads: st.lastReads, readsAvg: round1(st.readsAvg), readsMax: st.readsMax,
            budgetHits: st.budgetHits, deferred: st.deferred, skipped: st.skipped, errors: st.errors, timeouts: st.timeouts,
            deadlineMisses: st.deadlineMisses, backoffUntil: st.backoffUntil,
            backoffRemainingMs: st.backoffUntil ? Math.max(0, Math.round(st.backoffUntil - now)) : 0,
            disabled: !!t.disabled || (t.disabledUntil > now), disabledReason: t.disabledReason || '',
            lastRunAt: t.lastRunAt, lastRunAgeMs: t.lastRunAt ? Math.max(0, now - t.lastRunAt) : -1,
            lastDoneAt: t.lastDoneAt, lastDoneAgeMs: t.lastDoneAt ? Math.max(0, now - t.lastDoneAt) : -1,
            pending: !!t.pending, sliceCursor: (st.sliceCursor === undefined ? null : st.sliceCursor),
            lastYieldReason: st.lastYieldReason || '', lastError: st.lastError || '',
            due: schedTaskDue(t, now, ad)
        };
        tasks[t.name] = rec;
        list.push(rec);
    }
    return {
        enabled: !!b.enabled, tick: SCHED.tick, tickAt: SCHED.rt ? SCHED.rt.now : 0,
        tasks: tasks, list: list,
        budgets: {
            totalReads: b.total || 0, p0ReserveReads: b.p0Reserve || 0, hardMarginReads: b.hardMargin || 0,
            p1Reads: b.p1 || 0, p2Reads: b.p2 || 0, p3Reads: b.p3 || 0,
            p1Ms: round3(b.p1Ms || 0), p2Ms: round3(b.p2Ms || 0), p3Ms: round3(b.p3Ms || 0), bgMs: round3(b.bgMs || 0),
            periodMs: round2(SCHED.lastPeriodMs || 0)
        },
        tick: {
            reads: L.reads, readsP0: L.readsP0, readsP1: L.readsP1, readsP2: L.readsP2, readsP3: L.readsP3,
            msP0: round3(L.msP0), msP1: round3(L.msP1), msP2: round3(L.msP2), msP3: round3(L.msP3), workMs: round3(L.workMs),
            readsMax: L.readsMax, deferred: L.deferred, skipped: L.skipped, budgetHits: L.budgetHits, errors: L.errors, capHit: !!L.capHit
        },
        ewma: {
            p0Ms: round3(E.p0Ms), p1Ms: round3(E.p1Ms), p2Ms: round3(E.p2Ms), p3Ms: round3(E.p3Ms), workMs: round3(E.workMs),
            p0MsMax: round3(E.p0MsMax), p1MsMax: round3(E.p1MsMax), p2MsMax: round3(E.p2MsMax), p3MsMax: round3(E.p3MsMax),
            readsP0: round1(E.readsP0), readsP1: round1(E.readsP1), readsP2: round1(E.readsP2), readsP3: round1(E.readsP3),
            readsP0Max: E.readsP0Max, readsP1Max: E.readsP1Max, readsP2Max: E.readsP2Max, readsP3Max: E.readsP3Max
        },
        shedding: {
            active: ad.level > 0, level: ad.level, reason: ad.reason || '', autoAimLocked: !!ad.autoAimLocked, lockPriority: !!ad.lockPriority,
            p1Rate: ad.p1Rate, p2Rate: round2(ad.p2Rate), p3Rate: round2(ad.p3Rate), p2Paused: !!ad.p2Paused, p3Paused: !!ad.p3Paused,
            p2ReadScale: round2(ad.p2ReadScale), p3ReadScale: round2(ad.p3ReadScale),
            shedCount: ad.shedCount, restoreCount: ad.restoreCount,
            lastShedAgeMs: ad.lastShedAt ? Math.max(0, now - ad.lastShedAt) : -1,
            lastRestoreAgeMs: ad.lastRestoreAt ? Math.max(0, now - ad.lastRestoreAt) : -1
        },
        watchdog: {
            level: ad.level, slowStreak: ad.slowStreak, fastStreak: ad.fastStreak, lastReason: ad.reason || '', lastSlowTrigger: !!ad.lastSlowTrigger,
            periodMs: round2(SCHED.lastPeriodMs || 0), slowThresholdMs: round2(SCHED.slowThresholdMs || 0),
            workMs: round3(L.workMs), loopMsAvg: round2(loopMsAvg), readsAvg: round1(readStats.readsAvg), autoAimLocked: !!ad.autoAimLocked
        },
        readCap: { totalReads: b.total || 0, tickReads: L.reads, hardCapHit: !!L.capHit, extraLimit: (b.total || 0) },
        snapshot: { commits: SCHED.snapStats.commits, records: entityCache.size, lastGen: SCHED.snapStats.lastGen,
            tasksPending: (function () { var n = 0; for (var k = 0; k < SCHED.tasks.length; k++) if (SCHED.tasks[k].pending) n++; return n; })() },
        diag: SCHED.diagSnapshot || null
    };
}
function schedDiagSummary(now) {
    var S = buildSchedulerStatus(now);
    var pendingNames = [];
    for (var i = 0; i < S.list.length; i++) if (S.list[i].pending) pendingNames.push(S.list[i].name);
    return {
        enabled: S.enabled, level: S.shedding.level, shed: S.shedding.active, reason: S.shedding.reason,
        p2Paused: S.shedding.p2Paused, p3Paused: S.shedding.p3Paused, autoAimLocked: S.shedding.autoAimLocked, lockPriority: S.shedding.lockPriority,
        readsP0: S.tick.readsP0, readsP1: S.tick.readsP1, readsP2: S.tick.readsP2, readsP3: S.tick.readsP3,
        msP0: S.tick.msP0, msP1: S.tick.msP1, msP2: S.tick.msP2, msP3: S.tick.msP3, workMs: S.tick.workMs,
        budgetHits: S.tick.budgetHits, deferred: S.tick.deferred, skipped: S.tick.skipped, errors: S.tick.errors, capHit: S.tick.capHit,
        readsBudget: S.budgets.totalReads, pending: pendingNames
    };
}

// ---- Entity candidate scan / recovery step machines (P3) ----
function emptyEntityStats() {
    return { avatars: 0, team: 0, enemy: 0, bot: 0, detected: 0, drawn: 0, inFront: 0, onScreen: 0, self: 0, pending: 0, unresolved: 0, excludedDead: 0 };
}
function newCandidateScanState(list) {
    return { list: list || [], i: 0, newBudget: NEW_RECORD_BUDGET, seen: new Map(), counts: emptyEntityStats() };
}
function applyEntityStatsBookkeeping(st, now) {
    st.detected = st.team + st.enemy + st.bot;
    if (st.excludedDead === undefined) st.excludedDead = 0;
    st.drawn = 0;
    entityStats = st;
    detectStats.prevAvatars = SCHED.prevAvatarsAtTick || 0;
    detectStats.lastAvatars = st.avatars;
    if (st.avatars > CANDIDATE_RECOVERY_COLLAPSE_MAX) {
        // Keep the last healthy peak (>=4) as the collapse baseline even if the count first decays to 3; refresh the
        // healthy timestamp for any non-collapsed count so a gradual 7 -> 3 -> 1 drop still triggers recovery.
        if (st.avatars >= CANDIDATE_RECOVERY_MIN_BASELINE || detectStats.lastHealthyAvatars < CANDIDATE_RECOVERY_MIN_BASELINE) detectStats.lastHealthyAvatars = st.avatars;
        detectStats.lastHealthyAt = now;
        if (detectStats.recoveryPending || detectStats.recoveryFailedAttempts || detectStats.recoveryAttempts) detectRecoveryReset();
    }
}
function cleanupUnseen(now, seen) {
    var dead = [];
    entityCache.forEach(function (r, k) {
        if (!seen.has(k) && now - (r.lastSeen || 0) > 3000) dead.push(k);
    });
    for (var d = 0; d < dead.length; d++) {
        var deadRec = entityCache.get(dead[d]);
        if (deadRec && deadRec.key) keyNameCache.delete(deadRec.key);
        entityCache.delete(dead[d]);
    }
}
// Register/recycle/static-update/model-resolve every candidate in a list with a resumable index cursor. Returns
// true when the pass is complete, ORCH_CONTINUE when the slice budget ran out (state.i carries over).
function scanCandidateListStep(scan, now, ctx) {
    var cands = scan.list, st = scan.counts;
    while (scan.i < cands.length) {
        if (ctx && ctx.items > 0 && (ctx.remainingReads() < 12 || ctx.hardReadsLeft() < 12)) {
            if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 12 ? 'tickReads' : 'reads');
            return ORCH_CONTINUE;
        }
        var c = cands[scan.i];
        if (!c || !isPtr(c.ptr)) { scan.i++; continue; }
        var rec = entityCache.get(c.ptr);
        if (rec && (rec.key !== (c.key || 0) || rec.typeName !== c.typeName)) {
            // Same heap address, different dict entry/type: Python recycled the object pointer.
            if (rec.key) keyNameCache.delete(rec.key);
            entityCache.delete(c.ptr);
            rec = null;
        }
        var isNewRec = false;
        if (!rec) {
            if (scan.newBudget <= 0) {
                st.pending++;
                scan.i++;
                if (ctx && ctx.step()) return ORCH_CONTINUE;
                continue;
            }
            scan.newBudget--;
            rec = initRecord(c);
            rec.resolved = true;
            rec.slots = {};
            isNewRec = true;
        }
        if (!rec.resolved) {
            st.pending++;
            scan.i++;
            if (ctx && ctx.step()) return ORCH_CONTINUE;
            continue;
        }
        scan.seen.set(rec.ptr, 1);
        rec.lastSeen = now;
        var groups = isNewRec ? 'all' : 'seen';
        if (!rec.modelResolved || !isPtr(rec.native)) {
            // Unresolved entity resolution (P3): placeholders/new records are retried here (throttled internally by
            // entityStaticUpdate/entityResolveModel), and never counted/drawn until a supported model resolves.
            entityStaticUpdate(rec, now);
            entityResolveModel(rec, now);
            if (groups !== 'all') groups = 'seen,static,pos';
        }
        if (!rec.modelResolved || !isPtr(rec.native)) {
            rec.hasWorld = false; rec.proj = null; rec.projRaw = null; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
            rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
            resetEntityVelocity(rec, 'unresolved', now);
            commitSnapshot(rec, now, groups === 'seen,static,pos' ? 'pos,static,seen' : groups);
            st.unresolved++;
        } else {
            commitSnapshot(rec, now, groups === 'seen,static,pos' ? 'pos,static,seen' : groups);
            st.avatars++;
            if (rec.isSelf) st.self++;
            else if (rec.isBot) st.bot++;
            else if (rec.isTeammate) st.team++;
            else st.enemy++;
            var s = rec.snap;
            if (s) {
                var view = computeSnapshotProjection(s, now);
                if (view && view.proj) {
                    if (view.inFront) st.inFront++;
                    if (view.onScreen) st.onScreen++;
                }
            }
        }
        scan.i++;
        if (ctx && ctx.step()) return ORCH_CONTINUE;
    }
    st.detected = st.team + st.enemy + st.bot;
    return true;
}
function finalizeRecoveryTask(task, rs, now) {
    var fresh = rs.fresh || [];
    if (fresh.length) {
        var st = rs.scan ? rs.scan.counts : null;
        if (rs.scan && rs.scan.seen) cleanupUnseen(now, rs.scan.seen);
        if (st) applyEntityStatsBookkeeping(st, now);
        detectStats.recoveryPending = false;
        detectStats.recoveryFailedAttempts = 0;
        detectStats.nextRecoveryAt = 0;
        detectStats.lastRecoveryResult = 'gather returned ' + fresh.length + ' candidates in ' + Math.max(0, Date.now() - rs.t0) + 'ms';
        log('[KnivesESP] candidate recovery: gather returned ' + fresh.length + ' candidates immediately (attempt ' + detectStats.recoveryAttempts + ')');
    } else {
        detectStats.recoveryFailedAttempts++;
        var backoff = Math.min(CANDIDATE_RECOVERY_RETRY_MAX_MS, CANDIDATE_RECOVERY_RETRY_BASE_MS * Math.pow(2, detectStats.recoveryFailedAttempts - 1));
        var delay = Math.max(CANDIDATE_RECOVERY_COOLDOWN_MS, backoff);
        detectStats.nextRecoveryAt = now + delay;
        detectStats.recoveryPending = true;
        detectStats.lastRecoveryResult = 'rescan returned 0 candidates; retry in ' + delay + 'ms (failedAttempts=' + detectStats.recoveryFailedAttempts + ')';
        log('[KnivesESP] candidate recovery: no candidates after rescan; retry in ' + delay + 'ms (attempt ' + detectStats.recoveryAttempts + ', backoff=' + backoff + 'ms)');
        SCHED.pendingRecovery = null;
    }
    task.state.recover = null;
}
// P2 read-only visual refresh (skeleton chain validation, bone-map/head-rig scans, bone/head local cache refresh)
// extracted from the old synchronous buildEntityVisual. Sliceable: returns ORCH_PENDING_MAP when a cursor yielded.
function updateEntityVisualReads(rec, now, ctx) {
    var headWanted = cfg.showHeadMarker !== false && cfg.showHeadMarker !== 0;
    // The skeleton is always used for the box (not only when bones are drawn); validate its chain once a second
    // so a regenerated skeleton or a recycled pose pointer is re-resolved instead of drawing garbage.
    if (cfg.showBones) {
        var vs = validateSkeleton(rec, now, ctx);
        if (vs === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
        if (isPtr(rec.skeletonNative) && !rec.boneResolved) {
            var rs = resolveSkeleton(rec, now, ctx);
            if (rs === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
        }
        if (rec.boneResolved && rec.boneIdx && isPtr(rec.boneBegin) && rec.rot) {
            var bInt = boneIntervalMs();
            if ((rec.dist || 0) > 150) bInt *= 2;
            var due = !rec.boneLocalReady || (now - (rec.boneLocalAt || 0)) >= bInt - 0.5;
            if (due) {
                var bl = refreshBoneLocals(rec, now, ctx);
                if (bl === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
                readStats.lastSkelRefresh++;
            } else if (rec.boneLocalReady) {
                readStats.lastSkelCached++;
                readStats.cacheHits++;
            }
            // The head/neck cache is refreshed at normal boneHz even when the full 15-joint cache is not due yet.
            if (headWanted && !due && (!rec.headLocalReady || (now - (rec.headLocalAt || 0)) >= headIntervalMs() - 0.5)) {
                readStats.lastHeadRefresh++;
                refreshHeadLocals(rec, now);
            }
        }
    }
    if (!cfg.showBones && headWanted) {
        // Head-only lightweight path: resolve the skeleton chain and only the head (or neck fallback) bone.
        if (rec.rot && rec.world && resolveHeadOnlySkeleton(rec, now)) {
            var hch = skeletonChainFor(rec.skeletonNative);
            if (hch && hch.begin === rec.headOnlyBegin && hch.count === rec.headOnlyCount) {
                var hidx = scanHeadRig(hch.begin, hch.count, now, ctx);
                if (hidx === ORCH_PENDING_MAP) return ORCH_PENDING_MAP;
                if (hidx && (hidx.head >= 0 || hidx.neck >= 0)) {
                    var hInt = headOnlyIntervalMs();
                    if ((rec.dist || 0) > 120) hInt *= 1.5;
                    if (!rec.headLocalReady || (now - (rec.headLocalAt || 0)) >= hInt - 0.5) {
                        readStats.lastHeadOnlyRefresh++;
                        refreshHeadOnlyLocal(rec, now, hidx);
                    }
                }
            }
        }
    }
    return true;
}

// ---- P0 pre tasks (always run every tick; protected reserve; never starved by P1-P3) ----
function schedTaskP0Frame(now, ctx) {
    var rt = SCHED.rt;
    // Retry a failed overlay.show() at most every 2 s: without this a missing WebKit / not-injected state would
    // call (and log) show at the full tick rate.
    var shown = overlay.shown();
    if (!shown && now - lastShowTryAt > 2000) {
        lastShowTryAt = now;
        try { overlay.show(); } catch (e) {}
        shown = overlay.shown();
    }
    rt.shown = shown;
    updateOrientation();
    try { if (typeof overlay.setCaptureProtection === 'function') overlay.setCaptureProtection(cfg.captureProtection); } catch (e0) {}
    try { if (typeof overlay.setCaptureProtectionMethod === 'function') overlay.setCaptureProtectionMethod((cfg.captureProtectionMethod === '自動') ? 'auto' : cfg.captureProtectionMethod); } catch (e0m) {}
    return true;
}
function schedTaskP0TargetCamera(now, ctx) {
    if (cfg.demo) { SCHED.rt.targetOk = false; return true; }
    // Engine target liveness + /Game base (cheap, 500 ms / 2 s throttled inside) then the P0 camera read.
    if (!ensureTarget(now)) { SCHED.rt.targetOk = false; return true; }
    SCHED.rt.targetOk = true;
    updateCamera(now);
    return true;
}
function schedTaskP0SpaceSelf(now, ctx) {
    if (cfg.demo) return true;
    if (!SCHED.rt.targetOk) { entityStats = emptyEntityStats(); return true; }
    // Python heap resolution is sliced (builtins['genv'] dict scan cursor); P3 py_resolve resumes any remainder.
    if (resolvePython(now, ctx)) {
        readGenvPointers(now);
        updateSpace(now);
        updateSelf(now);
    } else if (!py.resolvePending) {
        entityStats = emptyEntityStats();
    }
    return true;
}
function schedTaskP0AutoAim(now, ctx) {
    if (cfg.demo) return true;
    autoAimTick(now, SCHED.rt.autoOps, rotationState.logicalW, rotationState.logicalH);
    return true;
}

// ---- P1 high-frequency tasks ----
function schedTaskP1Touch(now, ctx) {
    if (cfg.demo) return true;
    if (cfg.autoAim) autoAimPhysicalStatusProbe(now);
    return true;
}
function schedTaskP1Entities(now, ctx) {
    if (cfg.demo || !SCHED.rt.targetOk) return true;
    var task = SCHED.byName['p1.entities'], stt = task.state;
    if (!stt.pass) {
        stt.pass = { list: candidateGatherList || [], i: 0 };
        predictionStats.entityPredicted = 0; predictionStats.entityVelValid = 0;
    }
    var pass = stt.pass, cands = pass.list;
    while (pass.i < cands.length) {
        if (ctx.items > 0 && (ctx.remainingReads() < 12 || ctx.hardReadsLeft() < 12)) {
            if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 12 ? 'tickReads' : 'reads');
            ctx.setCursor('entities:' + pass.i + '/' + cands.length);
            return ORCH_CONTINUE;
        }
        var i = pass.i, c = cands[i];
        pass.i = i + 1;
        if (!c || !isPtr(c.ptr)) continue;
        var rec = entityCache.get(c.ptr);
        if (!rec || !rec.resolved) continue;
        if (rec.key !== (c.key || 0) || rec.typeName !== c.typeName) continue; // recycled pointer: P3 re-registers
        entityStaticUpdate(rec, now);
        if (!rec.modelResolved) entityResolveModel(rec, now);
        if (!rec.modelResolved || !isPtr(rec.native)) {
            // Not a supported *Model yet (placeholder) or the wrapper has not resolved: never count or draw it.
            rec.hasWorld = false; rec.proj = null; rec.projRaw = null; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
            rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
            resetEntityVelocity(rec, 'unresolved', now);
            commitSnapshot(rec, now, 'pos,static');
            if (ctx.step()) { ctx.setCursor('entities:' + pass.i + '/' + cands.length); return ORCH_CONTINUE; }
            continue;
        }
        // Stagger native world reads: at high updateHz with a crowd, reading every avatar every tick dominates the
        // socket read budget. Each avatar's transform updates every worldStride ticks (and less often when far and
        // off-screen); projection/box/position still follow the current camera every tick from the cached world.
        var worldStride = (loopMsAvg > 45) ? 4 : ((loopMsAvg > 16 || cands.length > 6 || cfg.updateHz > 60) ? 2 : 1);
        // fixes19 latency: on-screen / near (<80 m) targets read raw world every tick; thin out only far/off-screen.
        if (rec.onScreen || (rec.dist > 0 && rec.dist < 80)) worldStride = 1;
        else if (rec.dist > 150 && !rec.onScreen) worldStride *= 2;
        if (!rec.hasWorld || worldStride <= 1 || ((tickCount + i) % worldStride) === 0) {
            var tr = readEntityWorld(rec.native);
            if (tr) {
                updateEntityVelocity(rec, tr.pos, now);
                rec.rot = tr.rot; rec.hasWorld = true;
            } else {
                resetEntityVelocity(rec, 'read fail', now);
                rec.hasWorld = false;
            }
        }
        if (rec.hasWorld && cam.valid) {
            // Raw projection/distance (raw cam + raw world) are kept for gating, distance labels and verification;
            // drawing/projection uses the predicted camera and (for on-screen/near targets) predicted entity world.
            var rawProj = w2sRaw(rec.world[0], rec.world[1], rec.world[2]);
            var rawOnScreen = false, rawMargin = false, rawInFront = false, rawDist = 0;
            if (rawProj) {
                rawInFront = rawProj.inFront;
                rawOnScreen = rawInFront && rawProj.u >= 0 && rawProj.u <= 1 && rawProj.v >= 0 && rawProj.v <= 1;
                rawMargin = rawInFront && rawProj.u >= -0.2 && rawProj.u <= 1.2 && rawProj.v >= -0.2 && rawProj.v <= 1.2;
                var rdx = rec.world[0] - cam.ox, rdy = rec.world[1] - cam.oy, rdz = rec.world[2] - cam.oz;
                rawDist = Math.sqrt(rdx * rdx + rdy * rdy + rdz * rdz) * WORLD_TO_M;
            }
            var allowPred = rawOnScreen || (rawDist > 0 && rawDist < 80);
            var predW = predictEntityWorld(rec, now, allowPred);
            var predProj = w2s(predW[0], predW[1], predW[2]);
            if (predProj) {
                rec.proj = predProj; rec.projRaw = rawProj;
                rec.rawInFront = rawInFront; rec.rawOnScreen = rawOnScreen; rec.rawOnScreenMargin = rawMargin;
                rec.dist = rawDist;
                rec.inFront = predProj.inFront;
                rec.onScreen = rec.inFront && predProj.u >= 0 && predProj.u <= 1 && predProj.v >= 0 && predProj.v <= 1;
                rec.onScreenMargin = rec.inFront && predProj.u >= -0.2 && predProj.u <= 1.2 && predProj.v >= -0.2 && predProj.v <= 1.2;
                if (rec.predActive) predictionStats.entityPredicted++;
                if (rec.velValid) predictionStats.entityVelValid++;
            } else {
                rec.proj = null; rec.projRaw = rawProj; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
                rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
            }
        } else {
            rec.proj = null; rec.projRaw = null; rec.inFront = false; rec.onScreen = false; rec.onScreenMargin = false;
            rec.dist = 0; rec.predActive = false; rec.predWorld = rec.world;
        }
        commitSnapshot(rec, now, 'pos,static');
        if (ctx.step()) { ctx.setCursor('entities:' + pass.i + '/' + cands.length); return ORCH_CONTINUE; }
    }
    stt.pass = null;
    return true;
}
function schedTaskP1AimRefresh(now, ctx) {
    if (cfg.demo || !SCHED.rt.targetOk || !cfg.autoAim) return true;
    var task = SCHED.byName['p1.aim_refresh'], stt = task.state;
    if (!stt.list || stt.tick !== SCHED.tick || stt.ver !== cfgVer) {
        stt.tick = SCHED.tick; stt.ver = cfgVer;
        stt.list = collectAimCandidateRecords(now, true); stt.i = 0;
    }
    while (stt.i < stt.list.length) {
        var rec = stt.list[stt.i];
        if (!rec || !rec.modelResolved || !isPtr(rec.native)) { stt.i++; continue; }
        var interval = (rec.zeroHpSince || rec.propHealth === 0) ? 100 : 500;
        if (rec.propChain && rec.propMapOk && rec.propMapNames && now - (rec.lastHealthRead || 0) > interval) {
            if (ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8) {
                if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 8 ? 'tickReads' : 'reads');
                ctx.setCursor('aim:' + stt.i + '/' + stt.list.length);
                return ORCH_CONTINUE;
            }
            rec.lastHealthRead = now;
            refreshEntityHealth(rec);
            commitSnapshot(rec, now, 'props');
        }
        stt.i++;
        if (ctx.step()) { ctx.setCursor('aim:' + stt.i + '/' + stt.list.length); return ORCH_CONTINUE; }
    }
    stt.list = null; stt.i = 0;
    return true;
}

// ---- P2 mid-priority tasks ----
function schedTaskP2Props(now, ctx) {
    if (cfg.demo || !SCHED.rt.targetOk) return true;
    var task = SCHED.byName['p2.props'], stt = task.state;
    if (!stt.list || stt.ver !== cfgVer) {
        stt.list = collectPropCandidateRecords(now); stt.i = 0; stt.ver = cfgVer;
    }
    while (stt.i < stt.list.length) {
        var rec = stt.list[stt.i];
        if (!rec || !rec.resolved) { stt.i++; continue; }
        if (ctx.remainingReads() < 30 || ctx.hardReadsLeft() < 30) {
            if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 30 ? 'tickReads' : 'reads');
            ctx.setCursor('props:' + stt.i + '/' + stt.list.length);
            return ORCH_CONTINUE;
        }
        var upd = updateDrawCandidatePropsStep(rec, now, ctx);
        if (upd === ORCH_PENDING_MAP) {
            if (!ctx.yieldReason) ctx.yield('reads');
            ctx.setCursor('props-map:' + stt.i + '/' + stt.list.length);
            return ORCH_CONTINUE;
        }
        commitSnapshot(rec, now, 'props');
        stt.i++;
        if (ctx.step()) { ctx.setCursor('props:' + stt.i + '/' + stt.list.length); return ORCH_CONTINUE; }
    }
    stt.list = null; stt.i = 0;
    return true;
}
function schedTaskP2Visuals(now, ctx) {
    if (cfg.demo || !SCHED.rt.targetOk) return true;
    var task = SCHED.byName['p2.visuals'], stt = task.state;
    if (!stt.list || stt.ver !== cfgVer) {
        var vis = collectDrawCandidateRecords(now, true), arr = [];
        for (var i = 0; i < vis.length && arr.length < cfg.maxEntities; i++) {
            if (aimEntityDead(vis[i].s)) continue;
            if (vis[i].rec) arr.push(vis[i].rec);
        }
        stt.list = arr; stt.i = 0; stt.ver = cfgVer;
    }
    while (stt.i < stt.list.length) {
        var rec = stt.list[stt.i];
        if (!rec || !rec.modelResolved || !isPtr(rec.native) || !rec.hasWorld || !rec.rot || !rec.world) { stt.i++; continue; }
        if (ctx.remainingReads() < 8 || ctx.hardReadsLeft() < 8) {
            if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 8 ? 'tickReads' : 'reads');
            ctx.setCursor('visuals:' + stt.i + '/' + stt.list.length);
            return ORCH_CONTINUE;
        }
        var vr = updateEntityVisualReads(rec, now, ctx);
        if (vr === ORCH_PENDING_MAP || vr === ORCH_CONTINUE) {
            if (!ctx.yieldReason) ctx.yield('reads');
            ctx.setCursor('visuals:' + stt.i + '/' + stt.list.length);
            return ORCH_CONTINUE;
        }
        commitSnapshot(rec, now, 'visual');
        stt.i++;
        if (ctx.step()) { ctx.setCursor('visuals:' + stt.i + '/' + stt.list.length); return ORCH_CONTINUE; }
    }
    stt.list = null; stt.i = 0;
    return true;
}
function schedTaskP2AimConfig(now, ctx) {
    if (cfg.demo) return true;
    if (cfg.autoAim && py.ok) {
        if (autoAim.localConfig && !isPtr(autoAim.localConfig)) { autoAim.localConfig = 0; autoAim.ok = false; }
        var needCfg = false;
        if (autoAim.localConfig) {
            if (!autoAim.ok || now - autoAim.lastReadAt >= AUTO_AIM_READ_TTL_MS) needCfg = true;
        } else if (!autoAim.lastResolveAt || now - autoAim.lastResolveAt >= AUTO_AIM_RESOLVE_RETRY_MS) needCfg = true;
        if (needCfg) {
            if (ctx.remainingReads() < 48 || ctx.hardReadsLeft() < 48) {
                if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 48 ? 'tickReads' : 'reads');
                ctx.setCursor('aimcfg');
                return ORCH_CONTINUE;
            }
            if (autoAim.localConfig) autoAimRefreshSettings(now, false);
            else autoAimResolveConfig(now);
        }
        // Scheme search (sensitivity_config_info sub-dicts) is tracked separately so a budget-deferred scheme scan
        // is retried on the next slice even after the LocalConfig settings refresh succeeded.
        if (autoAim.localConfig && autoAim.schemeInfo && (!autoAim.schemes || now - autoAim.schemesAt >= AUTO_AIM_SCHEME_TTL_MS)) {
            if (ctx.remainingReads() < 32 || ctx.hardReadsLeft() < 32) {
                if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 32 ? 'tickReads' : 'reads');
                ctx.setCursor('aimschemes');
                return ORCH_CONTINUE;
            }
            autoAimReadSchemes(autoAim.schemeInfo, now);
        }
    }
    if (SCHED.rt.targetOk) autoAimUpdateAdsFlags(now);
    return true;
}
function schedTaskP2UiProbe(now, ctx) {
    if (cfg.demo) return true;
    if (autoAimUiProbeHook(now)) return true;
    if (now - (autoAim.uiProbedAt || 0) < AUTO_AIM_UI_PROBE_TTL_MS) return true;
    if (!py.ok) return true;
    if (ctx.remainingReads() < 24 || ctx.hardReadsLeft() < 24) {
        if (!ctx.yieldReason) ctx.yield(ctx.hardReadsLeft() < 24 ? 'tickReads' : 'reads');
        ctx.setCursor('uiprobe');
        return ORCH_CONTINUE;
    }
    autoAimUiProbeMem(now);
    return true;
}
function schedTaskP2WeaponSpeed(now, ctx) {
    if (cfg.demo) return true;
    var t = autoAim.target;
    if (!t || !t.rec) { autoAim.weaponSpeed = null; return true; }
    var ws = autoAimWeaponBulletSpeed(t.rec);
    autoAim.weaponSpeed = { targetId: (t.rec.id || ''), speed: ws.speed, source: ws.source, weapon: ws.weapon, weaponId: ws.weaponId, at: now };
    return true;
}
function schedTaskP2RenderProbe(now, ctx) {
    pollRenderTitle(now);
    // Engine carrier diagnostics (refreshed every 2 s, demo or not): "socket" on MTE iPhones, "ane+bulk" on
    // 42-bit non-MTE iPads (ANE carrier is slower, see espStatus().engine.recommendedUpdateHz).
    if (now - (engineInfo.lastPollAt || 0) > 2000) {
        engineInfo.lastPollAt = now;
        try {
            var es = (typeof mem.status === 'function') ? mem.status() : null;
            if (es) {
                engineInfo.carrier = (typeof es.carrier === 'string') ? es.carrier : '';
                engineInfo.socket = !!es.socketCarrier;
                engineInfo.bulk = !!es.bulkRead;
            }
        } catch (e3) {}
    }
    return true;
}

// ---- P3 background tasks ----
function schedTaskP3PyResolve(now, ctx) {
    if (cfg.demo || !BASE || py.ok || !py.resolvePending) return true;
    resolvePython(now, ctx);
    if (py.resolvePending) {
        ctx.setCursor('py:' + (py.resolveState && py.resolveState.cursor !== undefined ? py.resolveState.cursor : 0));
        return ORCH_CONTINUE;
    }
    return true;
}
function schedTaskP3Candidates(now, ctx) {
    if (cfg.demo) return true;
    var task = SCHED.byName['p3.candidates'], stt = task.state;
    if (!stt.scan) {
        var gdone = gatherCandidatesStep(now, ctx);
        if (gdone !== true) { ctx.setCursor('gather'); return ORCH_CONTINUE; }
        stt.scan = newCandidateScanState(candidateGatherList || []);
    }
    var sdone = scanCandidateListStep(stt.scan, now, ctx);
    if (sdone !== true) { ctx.setCursor('scan:' + stt.scan.i + '/' + stt.scan.list.length); return ORCH_CONTINUE; }
    var scan = stt.scan;
    stt.scan = null;
    if (scan.seen) cleanupUnseen(now, scan.seen);
    applyEntityStatsBookkeeping(scan.counts, now);
    SCHED.pendingRecovery = { st: scan.counts };
    return true;
}
function schedTaskP3Recovery(now, ctx) {
    if (cfg.demo) return true;
    var task = SCHED.byName['p3.recovery'];
    var rs = task.state.recover;
    if (!rs) {
        var pr = SCHED.pendingRecovery;
        SCHED.pendingRecovery = null;
        if (!pr) return true;
        var st0 = pr.st;
        var baseline = detectStats.lastHealthyAvatars;
        var healthyAge = detectStats.lastHealthyAt ? (now - detectStats.lastHealthyAt) : -1;
        var kind = candidateCollapseKind(st0);
        if (baseline < CANDIDATE_RECOVERY_MIN_BASELINE || !kind) return true;
        if (healthyAge < 0 || healthyAge > CANDIDATE_RECOVERY_WINDOW_MS) return true;
        if (!detectSelfAlive()) return true;
        if (now - detectStats.lastRecoveryAt < CANDIDATE_RECOVERY_COOLDOWN_MS) return true;
        if (detectStats.nextRecoveryAt && now < detectStats.nextRecoveryAt) return true;
        detectStats.lastRecoveryAt = now;
        detectStats.recoveryCount++;
        detectStats.recoveryAttempts++;
        detectStats.lastCollapseAt = now;
        detectStats.lastRecoveryReason = 'candidate collapse: avatars ' + baseline + ' -> ' + st0.avatars +
            ' (pending=' + st0.pending + ', unresolved=' + st0.unresolved + ', kind=' + kind + ', attempt=' + detectStats.recoveryAttempts + ')';
        log('[KnivesESP] candidate collapse: avatars ' + baseline + ' -> ' + st0.avatars +
            ', forcing space/dict rescan (pending=' + st0.pending + ', unresolved=' + st0.unresolved + ', kind=' + kind + ', attempt=' + detectStats.recoveryAttempts + ')');
        rs = { phase: 'caches', t0: Date.now() };
        task.state.recover = rs;
        // 1. Drop every candidate/dict/key-name cache. 2. Forget genv/space/self slot caches.
        candidateGatherList = []; candidateGatherAt = 0; candidateGatherState = null;
        activeCandidatePtrs = new Set();
        candidateCache = new Map();
        dictScanCache = new Map();
        keyNameCache = new Map();
        py.ok = false; py.slots = null; py.lastTry = 0; py.lastCollect = 0; py.resolveState = null; py.resolvePending = false;
        spaceState.obj = 0; spaceState.slots = null; spaceState.avatarsDict = 0; spaceState.entitiesDict = 0;
        spaceState.lookupDict = 0; spaceState.robotsDict = 0; spaceState.lastCollectAt = 0;
        selfState.slots = null; selfState.lastScan = 0;
        rs.phase = 'py';
    }
    while (rs) {
        if (rs.phase === 'py') {
            if (!BASE) { rs.fresh = []; rs.phase = 'finalize'; continue; }
            var okPy = resolvePython(now, ctx);
            if (py.resolvePending) { if (!ctx.yieldReason) ctx.yield('budget'); ctx.setCursor('recover:py'); return ORCH_CONTINUE; }
            if (!okPy) { rs.fresh = []; rs.phase = 'finalize'; continue; }
            rs.phase = 'genv';
        } else if (rs.phase === 'genv') {
            readGenvPointers(now);
            rs.phase = 'space';
        } else if (rs.phase === 'space') {
            updateSpace(now);
            rs.phase = 'gather';
            candidateGatherList = []; candidateGatherAt = 0; candidateGatherState = null;
        } else if (rs.phase === 'gather') {
            var gdone = gatherCandidatesStep(now, ctx);
            if (gdone !== true) { if (!ctx.yieldReason) ctx.yield('budget'); ctx.setCursor('recover:gather'); return ORCH_CONTINUE; }
            rs.fresh = (candidateGatherList || []).slice();
            if (rs.fresh.length) { rs.scan = newCandidateScanState(rs.fresh); rs.phase = 'rescan'; }
            else rs.phase = 'finalize';
            continue;
        } else if (rs.phase === 'rescan') {
            var sdone = scanCandidateListStep(rs.scan, now, ctx);
            if (sdone !== true) { if (!ctx.yieldReason) ctx.yield('budget'); ctx.setCursor('recover:scan:' + rs.scan.i + '/' + rs.fresh.length); return ORCH_CONTINUE; }
            rs.phase = 'finalize';
            continue;
        } else if (rs.phase === 'finalize') {
            finalizeRecoveryTask(task, rs, now);
            return true;
        } else break;
        if (ctx.shouldYield()) { if (!ctx.yieldReason) ctx.yield('budget'); ctx.setCursor('recover:' + rs.phase); return ORCH_CONTINUE; }
    }
    task.state.recover = null;
    return true;
}
function schedTaskP3Diag(now, ctx) {
    SCHED.diagSnapshot = {
        at: now, tickCount: tickCount, readTotal: readCounter, skelReadTotal: skelReadCounter,
        entityCache: entityCache.size, dictScanCache: dictScanCache.size, candidateCache: candidateCache.size,
        typeCache: (function () { var n = 0; for (var k in typeCache) if (Object.prototype.hasOwnProperty.call(typeCache, k)) n++; return n; })(),
        keyNameCache: keyNameCache.size, boneMapCache: boneMapCache.size, headRigCache: headRigCache.size,
        candidateGatherList: candidateGatherList.length, schedulerTasks: SCHED.tasks.length
    };
    return true;
}

// ---- P0 post tasks (always run; protected; scene build, publish, frame stats/watchdog log) ----
function schedTaskP0Scene(now, ctx) {
    var rt = SCHED.rt;
    var tJs0 = Date.now();
    var ops = buildOps(now);
    var scene = { rotation: rotationState.rot, ops: ops, targetFps: resolveRenderFps(), loopHz: Math.round(loopFps * 10) / 10 };
    // sceneKey excludes loopHz so identical static scenes still skip the overlay.draw push.
    var tStr0 = Date.now();
    var sceneKey = JSON.stringify({ rotation: scene.rotation, ops: ops, targetFps: scene.targetFps });
    // Reuse the key JSON as the WebView eval payload (append loopHz before the closing brace): one big
    // JSON.stringify per tick instead of two.
    var sceneJson = (sceneKey.length > 1 && sceneKey.charAt(sceneKey.length - 1) === '}')
        ? (sceneKey.slice(0, -1) + ',"loopHz":' + scene.loopHz + '}') : JSON.stringify(scene);
    var strMs = Math.max(0, Date.now() - tStr0);
    renderInfo.jsStringifyMs = renderInfo.jsStringifyMs ? renderInfo.jsStringifyMs * 0.8 + strMs * 0.2 : strMs;
    var jsBuildMs = Math.max(0, Date.now() - tJs0);
    renderInfo.jsBuildMs = renderInfo.jsBuildMs ? renderInfo.jsBuildMs * 0.8 + jsBuildMs * 0.2 : jsBuildMs;
    renderInfo.sceneBytes = sceneKey.length;
    rt.scene = scene; rt.sceneKey = sceneKey; rt.sceneJson = sceneJson;
    return true;
}
var sceneJsonCache = { scene: null, json: '' };
function schedTaskP0Publish(now, ctx) {
    var rt = SCHED.rt;
    var scene = rt.scene, sceneKey = rt.sceneKey;
    if (!scene) return true;
    sceneJsonCache.scene = scene; sceneJsonCache.json = rt.sceneJson || '';
    if (!lastDrawOkAt) lastDrawOkAt = now;
    // Latest-scene publish (fixes19 latency): publish every read tick (no 15 ms thinning; overlay.eval/draw sends
    // the newest scene, WebView __frame overwrites latestScene and renders immediately; native draw_json keeps its
    // 60 Hz send slot and coalesces pending scenes, so only the latest is ever displayed and no old queue builds).
    publishPendingScene = scene;
    publishPendingKey = sceneKey;
    publishPendingAt = now;
    builtScenes++;
    // CANVAS_PUBLISH_MIN_MS=0 -> publishDue is always true (every read tick publishes the newest scene).
    var publishIntervalMs = CANVAS_PUBLISH_MIN_MS;
    var publishDue = !lastPublishAt || (now - lastPublishAt) >= publishIntervalMs;
    var shown = !!rt.shown;
    if (!publishDue) {
        publishCoalesced++;
    } else {
        lastPublishAt = now;
        lastPublishAttemptAt = now;
        var pubScene = publishPendingScene, pubKey = publishPendingKey;
        publishPendingScene = null; publishPendingKey = '';
        var paused = now < recoverPauseUntil;
        if (!shown) {
            drawFailStreak = 0;
            lastDrawOkAt = now;
            lastSceneDrawnOk = false;                   // a later overlay.show() starts with a fresh canvas
        } else if (paused) {
            drawFailStreak = 0;
            lastDrawOkAt = now;
        } else if (!cfg.demo && lastSceneDrawnOk && pubKey === lastSceneKey && pubKey.length <= 65536) {
            // Identical scene (demo off, static/lobby): the canvas already shows this exact scene, skip the push.
            drawSkipped++;
            lastDrawSkippedAt = now;
            drawFailStreak = 0;
            lastDrawOkAt = now;
        } else {
            var tDraw0 = Date.now();
            var ok = publishSceneToOverlay(pubScene);
            var jsDrawMs = Math.max(0, Date.now() - tDraw0);
            renderInfo.jsDrawMs = renderInfo.jsDrawMs ? renderInfo.jsDrawMs * 0.8 + jsDrawMs * 0.2 : jsDrawMs;
            if (ok) {
                drawFailStreak = 0;
                lastDrawOkAt = now;
                lastSceneKey = pubKey;
                lastSceneDrawnOk = true;
                drawCount++;
                publishedScenes++;
            } else {
                lastSceneDrawnOk = false;
                drawFailStreak++;
                if (drawFailStreak >= RECOVER_FAIL_STREAK || now - lastDrawOkAt > RECOVER_STALE_OK_MS) {
                    recoverOverlay(now, 'draw fail/drop streak=' + drawFailStreak);
                }
                if (now - lastDropLogAt > STATUS_LOG_INTERVAL_MS) {
                    lastDropLogAt = now;
                    log('[KnivesESP] overlay.draw failed/dropped (ops=' + pubScene.ops.length + ')');
                }
            }
        }
    }
    if (shown && now >= recoverPauseUntil && now - lastTitleCheckAt > 1000) {
        lastTitleCheckAt = now;
        try {
            var ocs = (typeof overlay.status === 'function') ? overlay.status() : null;
            if (ocs && ocs.titleSeen && nativeTickedFromStatus(ocs) &&
                typeof ocs.renderRotation === 'number' && ocs.renderRotation !== rotationState.rot) {
                if (!lastTitleBadSince) lastTitleBadSince = now;
                else if (now - lastTitleBadSince > TITLE_ROT_STALE_MS) {
                    recoverOverlay(now, 'stale render rot=' + ocs.renderRotation + ' want=' + rotationState.rot);
                }
            } else {
                lastTitleBadSince = 0;
            }
        } catch (e2) {}
    }
    return true;
}
function schedTaskP0Stats(now, ctx) {
    var rt = SCHED.rt;
    var dt = lastTickTime ? (now - lastTickTime) : 0;
    lastTickTime = now;
    if (dt > 0 && dt < 5000) { loopMsAvg = loopMsAvg ? loopMsAvg * 0.85 + dt * 0.15 : dt; loopFps = loopMsAvg > 0 ? 1000 / loopMsAvg : 0; }
    tickCount++;
    var tickReads = readCounter - rt.reads0, tickSkel = skelReadCounter - rt.skel0;
    readStats.lastReads = tickReads; readStats.lastSkelReads = tickSkel;
    readStats.readsAvg = readStats.readsAvg ? readStats.readsAvg * 0.8 + tickReads * 0.2 : tickReads;
    if (tickReads > readStats.readsMax) readStats.readsMax = tickReads;
    readStats.skelReadsAvg = readStats.skelReadsAvg ? readStats.skelReadsAvg * 0.8 + tickSkel * 0.2 : tickSkel;
    readStats.headOnlyReadsAvg = readStats.headOnlyReadsAvg ? readStats.headOnlyReadsAvg * 0.8 + readStats.lastHeadOnlyReads * 0.2 : readStats.lastHeadOnlyReads;
    if (tickSkel > readStats.skelReadsMax) readStats.skelReadsMax = tickSkel;
    if (now - lastLogAt >= STATUS_LOG_INTERVAL_MS) {
        lastLogAt = now;
        log('[KnivesESP] engine=' + (mem.engineReady() ? 'OK' : 'NO') + ' cam=' + (cam.valid ? 'OK' : 'NO')
            + ' pos=' + (selfState.ok ? 'OK' : '-') + ' avatars=' + entityStats.avatars + ' team=' + entityStats.team
            + ' enemy=' + entityStats.enemy + ' bot=' + entityStats.bot + ' drawn=' + entityStats.drawn
            + ' pending=' + entityStats.pending + ' unresolved=' + (entityStats.unresolved || 0) + ' fps=' + (renderInfo.fps || 0).toFixed(1)
            + ' loop=' + loopFps.toFixed(1) + ' reqHz=' + cfg.updateHz + ' reads=' + readStats.lastReads + ' skel=' + readStats.lastSkelReads
            + ' headAvg=' + (Math.round(readStats.headOnlyReadsAvg * 10) / 10) + ' headOnly=' + (cfg.showBones ? 0 : 1)
            + (renderInfo.native ? (' drawMs=' + (Math.round((renderInfo.native.drawMs || 0) * 100) / 100) + ' drawRender=' + (Math.round((renderInfo.native.renderMs || 0) * 100) / 100) + ' drawClear=' + (Math.round((renderInfo.native.clearMs || 0) * 100) / 100) + ' drawPresent=' + (Math.round((renderInfo.native.presentMs || 0) * 100) / 100) + ' present=' + (renderInfo.native.presentMode || '?')) : '')
            + ' drv=' + (recordInfo.driver || '?') + ' dl=' + (recordInfo.displayLinkValid ? 1 : 0)
            + ' dlTicks=' + (recordInfo.displayLinkTicks || 0) + ' fb=' + (recordInfo.driverFallbackCount || 0) + ' probe=' + (recordInfo.displayLinkProbe ? 1 : 0)
            + (recordInfo.driverReason ? (' drvWhy=' + recordInfo.driverReason) : '')
            + ' draws=' + drawCount + ' skipped=' + drawSkipped + ' carrier=' + (engineInfo.carrier || '?')
            + ' mode=' + (recordInfo.mode || '?') + ' sendEng=' + (recordInfo.sendEngine || '?') + ' dfps=' + (renderInfo.drawFps || 0).toFixed(1) + ' tfps=' + (renderInfo.targetFps || 0)
            + ' push=' + (recordInfo.pushes || 0) + ' send=' + (recordInfo.sends || 0) + ' evsend=' + (recordInfo.evalSceneSends || 0) + ' coal=' + (recordInfo.coalesced || 0)
            + ' seq=' + (recordInfo.sceneSeq || 0) + ' pend=' + (recordInfo.pending ? 1 : 0) + ' flight=' + (recordInfo.inFlight ? 1 : 0)
            + ' lage=' + (Math.round((recordInfo.lastSceneAgeMs || -1) * 10) / 10) + ' lhz=' + (recordInfo.loopHz || 0)
            + ' pred=' + cfg.predictionMs + 'ms/ent=' + predictionStats.entityPredicted + '/camPred=' + ((cfg.predictionMs > 0 && camPred.active) ? 1 : 0)
            + '/camO=' + (Math.round((camPred.originSpeed || 0) * 10) / 10) + '/camW=' + (Math.round((camPred.angularSpeed || 0) * 100) / 100)
            + '/camRst=' + camPredState.resetCount + '/entRst=' + predictionStats.entityResetCount
            + ' rot=' + rotationState.rot + ' demo=' + (cfg.demo ? 1 : 0)
            + ' recovers=' + recoverCount + (lastRecoverWhy ? ' [' + lastRecoverWhy + ']' : '')
            + ' avRecover=' + detectStats.recoveryCount + ' prevAv=' + detectStats.prevAvatars
            + ' avDict=' + (spaceState.avatarsDict ? (dictEntries(spaceState.avatarsDict) || { entries: [] }).entries.length : 0)
            + ' entDict=' + (spaceState.entitiesDict ? (dictEntries(spaceState.entitiesDict) || { entries: [] }).entries.length : 0)
            + (detectStats.lastRecoveryReason ? ' avRecoverWhy=[' + detectStats.lastRecoveryReason + ']' : '')
            + ' propMap=' + PROP_STATS.mapBuilds + '/' + PROP_STATS.mapFails
            + ' sched[lvl=' + SCHED.adapt.level + ' p0=' + round2(rt.phaseMs[0]) + 'ms p1=' + round2(rt.phaseMs[1]) + 'ms p2=' + round2(rt.phaseMs[2]) + 'ms p3=' + round2(rt.phaseMs[3]) + 'ms r=' + rt.phaseReads[0] + '/' + rt.phaseReads[1] + '/' + rt.phaseReads[2] + '/' + rt.phaseReads[3] + ' bud=' + rt.budgetHits + ' def=' + rt.deferred + ' skip=' + rt.skipped + ' err=' + rt.errors + ']'
            + (lastErrors.engine ? ' err=' + lastErrors.engine : '') + (lastErrors.py ? ' pyerr=' + lastErrors.py : '')
            + (lastErrors.cam ? ' camerr=' + lastErrors.cam : ''));
    }
    return true;
}

// ---- Task registration: P0 (pre/post), P1/P2/P3 (background) ----
function setupScheduler() {
    // P0 pre: frame/orientation -> engine target + camera -> python/space/self -> AutoAim control/touch.
    defineSchedulerTask({ name: 'p0.frame', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 0.6, maxReads: 16, run: schedTaskP0Frame });
    defineSchedulerTask({ name: 'p0.target_camera', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 0.6, maxReads: 24, deadlineMs: 0, run: schedTaskP0TargetCamera });
    defineSchedulerTask({ name: 'p0.space_self', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 0.8, maxReads: 96, sliceable: true, run: schedTaskP0SpaceSelf });
    defineSchedulerTask({ name: 'p0.autoaim', priority: 0, phase: 'pre', intervalMs: 0, budgetMs: 1.2, maxReads: 48, deadlineMs: 0, run: schedTaskP0AutoAim });
    // P1 high frequency.
    defineSchedulerTask({ name: 'p1.touch', priority: 1, intervalMs: 0, budgetMs: 0.3, maxReads: 0, deadlineMs: 120, run: schedTaskP1Touch });
    defineSchedulerTask({ name: 'p1.entities', priority: 1, intervalMs: 0, budgetMs: 1.6, maxReads: 520, sliceable: true, deadlineMs: 100, run: schedTaskP1Entities });
    defineSchedulerTask({ name: 'p1.aim_refresh', priority: 1, intervalMs: 0, budgetMs: 0.8, maxReads: 120, sliceable: true, deadlineMs: 120, run: schedTaskP1AimRefresh });
    // P2 mid.
    defineSchedulerTask({ name: 'p2.props', priority: 2, intervalMs: 0, budgetMs: 2.0, maxReads: 480, sliceable: true, deadlineMs: 200, run: schedTaskP2Props });
    defineSchedulerTask({ name: 'p2.visuals', priority: 2, intervalMs: 0, budgetMs: 2.0, maxReads: 560, sliceable: true, deadlineMs: 200, run: schedTaskP2Visuals });
    defineSchedulerTask({ name: 'p2.aim_config', priority: 2, intervalMs: 0, budgetMs: 0.8, maxReads: 140, sliceable: true, deadlineMs: 400, run: schedTaskP2AimConfig });
    defineSchedulerTask({ name: 'p2.ui_probe', priority: 2, intervalMs: 0, budgetMs: 0.6, maxReads: 90, sliceable: false, deadlineMs: 400, run: schedTaskP2UiProbe });
    defineSchedulerTask({ name: 'p2.weapon_speed', priority: 2, intervalMs: 100, budgetMs: 0.4, maxReads: 40, deadlineMs: 300, run: schedTaskP2WeaponSpeed });
    defineSchedulerTask({ name: 'p2.render_probe', priority: 2, intervalMs: 0, budgetMs: 0.4, maxReads: 0, deadlineMs: 400, run: schedTaskP2RenderProbe });
    // P3 background.
    defineSchedulerTask({ name: 'p3.py_resolve', priority: 3, intervalMs: 0, budgetMs: 1.6, maxReads: 280, sliceable: true, deadlineMs: 600, run: schedTaskP3PyResolve });
    defineSchedulerTask({ name: 'p3.candidates', priority: 3, intervalMs: 0, budgetMs: 2.0, maxReads: 460, sliceable: true, deadlineMs: 500, run: schedTaskP3Candidates });
    defineSchedulerTask({ name: 'p3.recovery', priority: 3, intervalMs: 0, budgetMs: 2.2, maxReads: 420, sliceable: true, deadlineMs: 1200, backoffMs: 1600, backoffMaxMs: 4000, run: schedTaskP3Recovery });
    defineSchedulerTask({ name: 'p3.diag', priority: 3, intervalMs: 1000, budgetMs: 0.3, maxReads: 8, deadlineMs: 3000, backoffMs: 1000, backoffMaxMs: 8000, run: schedTaskP3Diag });
    // P0 post: render/publish/frame stats (never skipped by background budgets).
    defineSchedulerTask({ name: 'p0.scene', priority: 0, phase: 'post', intervalMs: 0, budgetMs: 1.8, maxReads: 8, run: schedTaskP0Scene });
    defineSchedulerTask({ name: 'p0.publish', priority: 0, phase: 'post', intervalMs: 0, budgetMs: 2.2, maxReads: 4, run: schedTaskP0Publish });
    defineSchedulerTask({ name: 'p0.stats', priority: 0, phase: 'post', intervalMs: 0, budgetMs: 0.5, maxReads: 8, run: schedTaskP0Stats });
}

// ---------------------------------------------------------------------------------------------------------
// Orientation, tick and public control functions
// ---------------------------------------------------------------------------------------------------------
function updateOrientation() {
    var o = null;
    try { o = overlay.orientation(); } catch (e) { o = null; }
    lastOri = o;
    var rot = 90;
    if (cfg.rotation && cfg.rotation !== 'auto') {
        var fixed = parseInt(cfg.rotation, 10);
        if (fixed === 0 || fixed === 90 || fixed === 180 || fixed === 270) rot = fixed;
    } else {
        rot = (o && typeof o.rotation === 'number') ? o.rotation : 90;
        if (cam.valid) {
            var landscapeCam = cam.w > cam.h;
            if (landscapeCam && (rot === 0 || rot === 180)) rot = (rotationState.lastLandscape === 270) ? 270 : 90;
            else if (!landscapeCam && (rot === 90 || rot === 270)) rot = 0;
            if (rot === 90 || rot === 270) rotationState.lastLandscape = rot;
        }
    }
    if (rot !== 0 && rot !== 90 && rot !== 180 && rot !== 270) rot = 0;
    var ww = (o && o.windowWidth > 1) ? o.windowWidth : 402;
    var wh = (o && o.windowHeight > 1) ? o.windowHeight : 874;
    rotationState.rot = rot;
    rotationState.windowW = ww;
    rotationState.windowH = wh;
    rotationState.logicalW = (rot === 90 || rot === 270) ? wh : ww;
    rotationState.logicalH = (rot === 90 || rot === 270) ? ww : wh;
    rotationState.source = o ? o.source : 'none';
    rotationState.device = o ? o.deviceOrientation : 0;
    rotationState.statusBar = o ? o.statusBarOrientation : 0;
    var maxFps = (o && typeof o.maximumFramesPerSecond === 'number' && o.maximumFramesPerSecond > 0) ? Math.round(o.maximumFramesPerSecond) : 60;
    rotationState.deviceMaxFps = maxFps > 0 ? maxFps : 60;
}
// Draw-rate target for the ScriptCanvas Canvas (WKWebView) renderer: stable 60 fps cap. renderFps 'auto' = 60;
// explicit 15..240 is capped to 60 (the Canvas rAF renderer itself also caps at 60); lower values throttle the canvas.
function resolveRenderFps() {
    var maxFps = rotationState.deviceMaxFps > 0 ? rotationState.deviceMaxFps : 60;
    if (maxFps > 60) maxFps = 60;       // Canvas stable 60 fps (ProMotion 120 is not used by the WebView canvas)
    var want = cfg.renderFps;
    var target;
    if (want === undefined || want === null || want === '' || want === 'auto' || want === '自動') target = maxFps;
    else {
        target = parseFloat(want);
        if (!isFinite(target) || target <= 0) target = maxFps;
        else target = Math.round(target);
    }
    if (target > maxFps) target = maxFps;
    if (target < 15) target = 15;
    return target;
}

var lastErrLogAt = 0, lastDropLogAt = 0, dropLogSuppressed = 0, lastShowTryAt = 0;
// fixes18 async pipeline: reads/update + scene build run at updateHz (5..120); latest scene only. fixes19 latency:
// publish on every read tick (CANVAS_PUBLISH_MIN_MS=0; no 15 ms publish thinning) so the newest scene reaches the
// Canvas immediately; the WebView __frame handler overwrites latestScene and draws immediately (4 ms min gap), and
// the native side still caps evaluateJavaScript sends at 60 Hz (latest-only). Old-scene queues are never built.
var CANVAS_PUBLISH_MAX_HZ = 60;
var CANVAS_PUBLISH_MIN_MS = 0;            // latency hotfix: publish every read tick; latest overwrite
var publishPendingScene = null, publishPendingKey = '', publishPendingAt = 0, lastPublishAt = 0;
var publishCoalesced = 0, builtScenes = 0, publishedScenes = 0, lastPublishAttemptAt = 0;

// fixes19 latency: WebView renderer detection (renderInfo is refreshed every 500 ms; when it is still empty right
// after startup, ask overlay.status() once) and the formal scene publish route:
//  - WebView (all native builds, fixes18/19): send the newest scene directly via overlay.eval() with
//    window.__frame(sceneJson) (completionHandler:nil, no draw_json send-slot wait), matching the verified MCP
//    latency hotfix; the WebView __frame handler overwrites latestScene and renders immediately. sceneJson is the
//    single JSON.stringify payload produced by the P0 scene task (sceneKey JSON + loopHz), so no duplicate stringify
//    happens per tick. Native script_canvas_eval tracks these scene frames in pushes/sends/evalSceneSends/sceneSeq.
//  - non-WebView (experimental native renderer / overlays without eval): overlay.draw(scene) (fixes19 draw_json is
//    non-blocking, evaluateJavaScript:completionHandler:nil, latest-scene <=60Hz coalescing).
//  - overlay.eval() failure falls back to overlay.draw(); overlay.draw() failure on WebView falls back to eval.
function isWebviewRenderer() {
    if (recordInfo.renderer === 'webview' || recordInfo.mode === 'webview') return true;
    if (recordInfo.renderer === 'native' || recordInfo.mode === 'native') return false;
    try {
        var st = (typeof overlay.status === 'function') ? overlay.status() : null;
        if (st && typeof st === 'object') {
            if (typeof st.mode === 'string' && st.mode) recordInfo.mode = st.mode;
            if (typeof st.renderer === 'string' && st.renderer) recordInfo.renderer = st.renderer;
            if (typeof st.sendEngine === 'string') recordInfo.sendEngine = st.sendEngine;
            return recordInfo.renderer === 'webview' || recordInfo.mode === 'webview';
        }
    } catch (e) {}
    return false;
}

function publishSceneToOverlay(scene) {
    // Reuse the single JSON.stringify produced by the P0 scene task (sceneKey + loopHz); only fall back to
    // stringifying here when called directly without the cache.
    var json = (sceneJsonCache && sceneJsonCache.scene === scene && sceneJsonCache.json) ? sceneJsonCache.json : JSON.stringify(scene);
    var webview = isWebviewRenderer();
    var evalAvailable = (typeof overlay.eval === 'function');
    if (webview && evalAvailable) {
        try {
            if (overlay.eval('window.__frame(' + json + ');')) return true;
        } catch (eEv) {}
    }
    var ok = false;
    try { ok = !!overlay.draw(scene); } catch (eDr) { ok = false; }
    if (!ok && webview && evalAvailable) {
        try { ok = !!overlay.eval('window.__frame(' + json + ');'); } catch (e2) {}
    }
    return ok;
}
var drawFailStreak = 0, lastDrawOkAt = 0, lastRecoverAt = 0, recoverCount = 0, lastRecoverLogAt = 0, recoverStreak = 0;
var lastRecoverWhy = '', recoverPauseUntil = 0, lastTitleCheckAt = 0, lastTitleBadSince = 0;
var RECOVER_MIN_INTERVAL_MS = 1500;   // first recovery: at most one overlay rebuild per 1.5 s
var RECOVER_MAX_INTERVAL_MS = 15000;  // consecutive recoveries back off up to 15 s
var RECOVER_STREAK_RESET_MS = 20000;  // no recovery for this long -> streak resets to the minimum interval
var RECOVER_FAIL_STREAK = 3;          // consecutive overlay.draw failures
var RECOVER_STALE_OK_MS = 1500;       // no successful draw for this long while shown
var RECOVER_PAUSE_MS = 1200;          // pause draws while the fresh WKWebView loads
var TITLE_ROT_STALE_MS = 1500;        // renderer rotation stuck at the wrong value
var STATUS_LOG_INTERVAL_MS = 5000;    // periodic status log (was 1 s)

// True when the native renderer has delivered at least one frame tick (or scene/draw) since its last setup/
// recreate. overlay.status() right after titleSeen can still show the initial renderRotation=0 with fps=0,
// lastTickAgeMs=-1 and ops=0 when CADisplayLink has never fired; that must never be treated as a stale rotation.
function nativeTickedFromStatus(os) {
    if (!os || typeof os !== 'object') return false;
    var fps = (typeof os.fps === 'number') ? os.fps : 0;
    var dfps = (typeof os.drawFps === 'number') ? os.drawFps : 0;
    var age = (typeof os.lastTickAgeMs === 'number') ? os.lastTickAgeMs : -1;
    // lastTickAgeMs >= 0 means the native renderer has ticked at least once since its last setup/recreate. When it is
    // -1 (or absent), only a live title fps counts (compatibility with status objects without the tick-age field).
    if (age < 0) return !!(fps > 0 || dfps > 0);
    return true;
}

function recoverIntervalMs() {
    var n = Math.min(4, Math.max(0, recoverStreak));
    return Math.min(RECOVER_MAX_INTERVAL_MS, RECOVER_MIN_INTERVAL_MS * Math.pow(2, n));
}

// Last-resort JS recovery. The native ScriptCanvas backpressure no longer latches (probe + EWMA decay), so this
// only fires for a genuinely broken/hung WebView: draw failures, a WebView that stopped accepting scenes, or a
// renderer whose rotation stayed stale. Consecutive recoveries back off exponentially (1.5s, 3s, 6s, 12s, 15s cap)
// so a native driver problem can never turn into a reset/show loop; the stale-rotation check also requires that the
// native renderer has actually ticked at least once (see nativeTickedFromStatus in tick()).
function recoverOverlay(now, why) {
    if (lastRecoverAt && now - lastRecoverAt > RECOVER_STREAK_RESET_MS) recoverStreak = 0;
    if (lastRecoverAt && now - lastRecoverAt < recoverIntervalMs()) return;
    lastRecoverAt = now;
    recoverStreak++;
    drawFailStreak = 0;
    lastDrawOkAt = now;
    lastTitleBadSince = 0;
    recoverCount++;
    lastRecoverWhy = why;
    recoverPauseUntil = now + RECOVER_PAUSE_MS;
    lastSceneDrawnOk = false; lastSceneKey = '';       // the fresh WebView must receive the next scene
    publishPendingScene = null; publishPendingKey = ''; lastPublishAt = 0;
    try { overlay.reset(); overlay.show(); } catch (e) {}
    if (now - lastRecoverLogAt >= STATUS_LOG_INTERVAL_MS) {
        lastRecoverLogAt = now;
        log('[KnivesESP] overlay recovered #' + recoverCount + ' (' + why + ')');
    }
}

function tick() {
    var now = Date.now();
    var reads0 = readCounter, skel0 = skelReadCounter;
    readStats.lastSkelRefresh = 0; readStats.lastSkelCached = 0;
    readStats.lastHeadOnlyReads = 0; readStats.lastHeadOnlyRefresh = 0;
    try {
        // ESP needs the KRW session: stay completely paused (hidden, no reads/draw/logs) until Start KRW.
        if (!cfg.demo && !krwIsReady()) {
            if (!krwWaiting) {
                krwWaiting = true;
                started = false;
                PID = 0; BASE = 0;
                try { resetAllCaches(); } catch (eR) {}
                lastErrors.engine = ''; lastErrors.cam = ''; lastErrors.py = ''; lastErrors.entity = '';
                cam.valid = false; selfState.ok = false;
                entityStats = { avatars: 0, team: 0, enemy: 0, bot: 0, detected: 0, drawn: 0, inFront: 0, onScreen: 0, self: 0, pending: 0, unresolved: 0 };
                lastSceneDrawnOk = false; lastSceneKey = '';
                try { if (autoAim.touchDown) autoAimReleaseTouch('engine-not-ready'); } catch (eAA) {}
                try { if (overlay.shown()) overlay.hide(); } catch (eH) {}
                try { scheduleTimer(); } catch (eT) {}
                if (!krwWaitLogged) {
                    krwWaitLogged = true;
                    log('[KnivesESP] KRW session not started yet: ESP paused until Start KRW');
                }
            }
            return;
        }
        if (krwWaiting) {
            krwWaiting = false;
            krwWaitLogged = false;
            started = false;
            log(cfg.demo ? '[KnivesESP] demo mode: starting ESP' : '[KnivesESP] KRW session ready: starting ESP');
            try { scheduleTimer(); } catch (eT2) {}
        }
        if (!started) started = true;
        // Cooperative orchestration pump (per tick):
        //   P0 pre  : frame/orientation -> engine target + camera -> python/space/self -> AutoAim control/touch
        //   P1-P3   : budgeted cooperative background tasks (read/ms slices, cursors, backoff, shedding)
        //   P0 post : scene build from committed snapshots -> latest-scene publish -> frame stats/log
        schedBeginTick(now, false);
        schedRunPhase('pre', now);
        schedRunBackground(now);
        schedRunPhase('post', now);
        schedEndTick(now);
    } catch (e) {
        lastTickError = String(e);
        if (now - lastErrLogAt > 2000) {
            lastErrLogAt = now;
            log('[KnivesESP] tick error: ' + lastTickError);
        }
    }
}

function scheduleTimer() {
    if (timerStop) { try { timerStop(); } catch (e) {} timerStop = null; }
    // While waiting for KRW just poll engineReady() at 5 Hz instead of the full update rate.
    var hz = (!cfg.demo && krwWaiting) ? 5 : clamp(Math.round(cfg.updateHz || 60), 5, 120);
    timerStop = every(1 / hz, tick);
}

function cfgSummary() {
    return {
        demo: cfg.demo, rotation: cfg.rotation, boxStyle: cfg.boxStyle,
        showBox: cfg.showBox, showBones: cfg.showBones, showHpBar: cfg.showHpBar, showSnapline: cfg.showSnapline,
        showNames: cfg.showNames, showDistance: cfg.showDistance, labelBackdrop: !!cfg.labelBackdrop, hideBots: cfg.hideBots, showTeam: cfg.showTeam,
        showStats: cfg.showStats, showBreakdown: cfg.showBreakdown, showProgress: cfg.showProgress, useTeamPalette: cfg.useTeamPalette,
        enemyColor: cfg.enemyColor, teammateColor: cfg.teammateColor, botColor: cfg.botColor, palette: palette,
        maxEntities: cfg.maxEntities, maxDistance: cfg.maxDistance, distanceTopN: cfg.distanceTopN, updateHz: cfg.updateHz,
          renderFps: cfg.renderFps, boneHz: cfg.boneHz, lineWidth: cfg.lineWidth, snaplineWidth: cfg.snaplineWidth, showHeadMarker: cfg.showHeadMarker,
          predictionMs: cfg.predictionMs,
        headFill: cfg.headFill, headColor: cfg.headColor, statsPosition: cfg.statsPosition, captureProtection: cfg.captureProtection,
        captureProtectionMethod: cfg.captureProtectionMethod,
        autoAim: !!cfg.autoAim, autoAimRadius: cfg.autoAimRadius, autoAimShowCircle: !!cfg.autoAimShowCircle,
        autoAimPreset: cfg.autoAimPreset || 'カスタム',
        autoAimTargetPoint: cfg.autoAimTargetPoint, autoAimIncludeBots: !!cfg.autoAimIncludeBots, autoAimIncludeDowned: !!cfg.autoAimIncludeDowned,
        autoAimMaxStepPx: cfg.autoAimMaxStepPx, autoAimDeadzonePt: cfg.autoAimDeadzonePt,
        autoAimDragX: cfg.autoAimDragX, autoAimDragY: cfg.autoAimDragY, autoAimMaxDragPt: cfg.autoAimMaxDragPt,
        autoAimNoTargetGraceMs: cfg.autoAimNoTargetGraceMs,
        autoAimStickyPx: cfg.autoAimStickyPx, autoAimPauseOnUi: !!cfg.autoAimPauseOnUi, autoAimPauseOnAds: !!cfg.autoAimPauseOnAds,
        autoAimMaxAngularStepDeg: cfg.autoAimMaxAngularStepDeg, autoAimUserOverrideMs: cfg.autoAimUserOverrideMs,
        autoAimLead: !!cfg.autoAimLead, autoAimBulletSpeed: cfg.autoAimBulletSpeed, autoAimLeadMaxMs: cfg.autoAimLeadMaxMs, autoAimGravity: cfg.autoAimGravity,
        autoAimColor: cfg.autoAimColor, autoAimLockColor: cfg.autoAimLockColor, visibleCheck: !!cfg.visibleCheck,
        overrides: overrides
    };
}

function buildStatus() {
    var ents = [];
    entityCache.forEach(function (r, k) {
        if (ents.length >= 64) return;
        ents.push({
            ptr: '0x' + k.toString(16), id: r.id, type: r.typeName, self: !!r.isSelf,
            kind: r.isSelf ? 'self' : (r.isBot ? 'bot' : (r.isTeammate ? 'team' : 'enemy')),
            inTeamKnown: r.inTeamKnown, isInTeam: r.isInTeam, hasTeam: r.hasTeam, teamId: r.team,
            name: r.name || '', oriName: r.oriName || '', resolved: r.resolved, hasWorld: !!r.hasWorld,
            world: r.world ? [Math.round(r.world[0] * 100) / 100, Math.round(r.world[1] * 100) / 100, Math.round(r.world[2] * 100) / 100] : null,
            predWorld: r.predWorld ? [Math.round(r.predWorld[0] * 100) / 100, Math.round(r.predWorld[1] * 100) / 100, Math.round(r.predWorld[2] * 100) / 100] : null,
            vel: r.vel ? [Math.round(r.vel[0] * 100) / 100, Math.round(r.vel[1] * 100) / 100, Math.round(r.vel[2] * 100) / 100] : null,
            velValid: !!r.velValid, predActive: !!r.predActive,
            rawOnScreen: !!r.rawOnScreen, rawInFront: !!r.rawInFront,
            dist: r.dist ? Math.round(r.dist * 10) / 10 : 0, inFront: !!r.inFront, onScreen: !!r.onScreen,
            hasModel: isPtr(r.native), hasSkeleton: !!(r.boneResolved && isPtr(r.skeletonNative)),
            headOnlySkeleton: !cfg.showBones && isPtr(r.skeletonNative),
            headPoint: r.headPoint ? [Math.round(r.headPoint.x * 10) / 10, Math.round(r.headPoint.y * 10) / 10] : null,
            boneCount: r.boneResolved ? (r.boneCount || 0) : 0,
            skeletonSource: r.skeletonSource || '', headApprox: !!r.headApprox,
            boneIdx: r.boneIdx || null, hasHp: r.hasHp, hp: r.hasHp ? Math.round(r.hp * 1000) / 1000 : -1, alive: r.alive,
            propChainOk: !!r.propChain, propMapOk: !!r.propMapOk,
            propName: r.propName || '', faction: (r.faction === null || r.faction === undefined) ? -1 : r.faction,
            propHealth: (r.propHealth === null || r.propHealth === undefined) ? -1 : r.propHealth,
            propMaxHealth: (r.propMaxHealth === null || r.propMaxHealth === undefined) ? -1 : r.propMaxHealth,
            roleId: r.roleId || '', headUrl: r.headUrl || '', isDying: !!r.isDying, downed: !!r.downed, downedKnown: !!r.downedKnown, dead: aimEntityDead(r),
            modelResolved: !!r.modelResolved, lastSeenAgeMs: r.lastSeen ? Math.max(0, Date.now() - r.lastSeen) : -1,
            resolveDelayMs: r.resolveDelayMs >= 0 ? r.resolveDelayMs : -1,
            firstSeenAgeMs: r.firstSeenAt ? Math.max(0, Date.now() - r.firstSeenAt) : -1,
            baseBot: !!r.baseBot, robotFlag: !!r.robotFlag,
            boneCached: !!r.boneLocalReady, boneCacheAgeMs: (r.boneLocalReady && r.boneLocalAt) ? Math.max(0, Date.now() - r.boneLocalAt) : -1
        });
    });
    return {
        script: 'KnivesESP',
        pid: PID, base: BASE ? '0x' + BASE.toString(16) : '', engineOK: mem.engineReady(),
        predictMs: cfg.predictionMs, predictEnabled: cfg.predictionMs > 0,
        prediction: {
            enabled: cfg.predictionMs > 0, ms: cfg.predictionMs, maxMs: PRED_MAX_MS,
            entityPredicted: predictionStats.entityPredicted, entityVelValid: predictionStats.entityVelValid,
            entityResetCount: predictionStats.entityResetCount,
            cameraPredicted: !!(cfg.predictionMs > 0 && camPred.active && camPred.valid),
            camOriginSpeed: Math.round((camPred.originSpeed || 0) * 100) / 100,
            camAngularSpeed: Math.round((camPred.angularSpeed || 0) * 100) / 100,
            camOriginVel: camPredState.velO ? [Math.round(camPredState.velO[0] * 100) / 100, Math.round(camPredState.velO[1] * 100) / 100, Math.round(camPredState.velO[2] * 100) / 100] : [0, 0, 0],
            camAngVel: camPredState.angVel ? [Math.round(camPredState.angVel[0] * 1000) / 1000, Math.round(camPredState.angVel[1] * 1000) / 1000, Math.round(camPredState.angVel[2] * 1000) / 1000] : [0, 0, 0],
            camResetCount: camPredState.resetCount, camOriginResets: camPredState.originResets, camAngleResets: camPredState.angleResets,
            camResetReason: camPredState.lastResetReason || '', camPredictedTicks: camPredState.predictedTicks,
            maxOriginSpeed: PRED_MAX_ORIGIN_SPEED, maxAngularSpeed: PRED_MAX_ANG_SPEED, maxLeadAngle: PRED_MAX_LEAD_ANGLE,
            maxEntitySpeed: PRED_MAX_ENTITY_SPEED, maxEntityMove: PRED_MAX_ENTITY_MOVE,
            predictedCam: camPred.valid ? { active: !!camPred.active, origin: [camPred.ox, camPred.oy, camPred.oz], matrix: camPred.m }
                : { active: false, origin: null, matrix: null }
        },
        cam: cam.valid ? { w: cam.w, h: cam.h, fov: cam.fov, origin: [cam.ox, cam.oy, cam.oz], matrix: cam.m, flag430: cam.flag430,
            predicted: (cfg.predictionMs > 0 && camPred.active && camPred.valid) ? { origin: [camPred.ox, camPred.oy, camPred.oz], matrix: camPred.m, originSpeed: camPred.originSpeed, angularSpeed: camPred.angularSpeed } : null } : { valid: false, error: lastErrors.cam },
        py: {
            ok: py.ok, interp: py.interp ? '0x' + py.interp.toString(16) : '', builtins: py.builtins ? '0x' + py.builtins.toString(16) : '',
            genv: py.genv ? '0x' + py.genv.toString(16) : '', space: spaceState.obj ? '0x' + spaceState.obj.toString(16) : '',
            avatarsDict: spaceState.avatarsDict ? '0x' + spaceState.avatarsDict.toString(16) : '',
            entitiesDict: spaceState.entitiesDict ? '0x' + spaceState.entitiesDict.toString(16) : '',
            lookupDict: spaceState.lookupDict ? '0x' + spaceState.lookupDict.toString(16) : '',
            robotsDict: spaceState.robotsDict ? '0x' + spaceState.robotsDict.toString(16) : '',
            avatarsDictEntries: spaceState.avatarsDict ? (dictEntries(spaceState.avatarsDict) || { entries: [] }).entries.length : 0,
            entitiesDictEntries: spaceState.entitiesDict ? (dictEntries(spaceState.entitiesDict) || { entries: [] }).entries.length : 0,
            robotsDictEntries: spaceState.robotsDict ? (dictEntries(spaceState.robotsDict) || { entries: [] }).entries.length : 0,
            lookupDictEntries: spaceState.lookupDict ? (dictEntries(spaceState.lookupDict) || { entries: [] }).entries.length : 0,
            dictScanCacheSize: dictScanCache.size, candidateCacheSize: candidateCache.size,
            candidateGatherListLength: candidateGatherList.length,
            spaceSlotAgeMs: spaceState.lastCollectAt ? Math.max(0, Date.now() - spaceState.lastCollectAt) : -1,
            dictCacheTtlMs: DICT_CACHE_TTL_MS,
            error: lastErrors.py
        },
        self: { obj: selfState.obj ? '0x' + selfState.obj.toString(16) : '', native: selfState.native ? '0x' + selfState.native.toString(16) : '', world: selfState.world, ok: selfState.ok },
        stats: entityStats,
        detect: {
            pending: entityStats.pending, unresolved: entityStats.unresolved,
            resolved: detectStats.resolvedCount,
            delayAvgMs: detectStats.resolvedCount ? Math.round(detectStats.delaySum / detectStats.resolvedCount * 10) / 10 : 0,
            delayMaxMs: Math.round(detectStats.delayMaxMs * 10) / 10,
            lastDelayMs: detectStats.lastDelayMs,
            recoveryCount: detectStats.recoveryCount,
            recoveryAttempts: detectStats.recoveryAttempts,
            recoveryFailedAttempts: detectStats.recoveryFailedAttempts,
            recoveryPending: !!detectStats.recoveryPending,
            lastRecoveryReason: detectStats.lastRecoveryReason,
            lastRecoveryResult: detectStats.lastRecoveryResult,
            lastRecoveryAgeMs: detectStats.lastRecoveryAt ? Math.max(0, Date.now() - detectStats.lastRecoveryAt) : -1,
            nextRecoveryInMs: detectStats.nextRecoveryAt ? Math.max(0, detectStats.nextRecoveryAt - Date.now()) : 0,
            prevAvatars: detectStats.prevAvatars,
            lastAvatars: detectStats.lastAvatars,
            lastHealthyAvatars: detectStats.lastHealthyAvatars,
            lastHealthyAgeMs: detectStats.lastHealthyAt ? Math.max(0, Date.now() - detectStats.lastHealthyAt) : -1,
            recoveryCooldownMs: CANDIDATE_RECOVERY_COOLDOWN_MS,
            recoveryWindowMs: CANDIDATE_RECOVERY_WINDOW_MS
        },
        propStats: {
            mapBuilds: PROP_STATS.mapBuilds, mapFails: PROP_STATS.mapFails, chainFails: PROP_STATS.chainFails,
            slotReads: PROP_STATS.slotReads, healthReads: PROP_STATS.healthReads, healthFails: PROP_STATS.healthFails,
            classMaps: PROP_CLASS_MAPS.size, wanted: PROP_WANT.slice(), attrKeys: ENT_ATTRS.slice()
        },
        draw: {
            failStreak: drawFailStreak, lastOkAgeMs: lastDrawOkAt ? Math.max(0, Date.now() - lastDrawOkAt) : -1,
            recoverCount: recoverCount, lastRecoverWhy: lastRecoverWhy,
            recoverStreak: recoverStreak, recoverBackoffMs: recoverIntervalMs(),
            lastRecoverAgeMs: lastRecoverAt ? Math.max(0, Date.now() - lastRecoverAt) : -1,
            pausedUntilAgeMs: recoverPauseUntil ? Math.max(0, recoverPauseUntil - Date.now()) : 0,
            draws: drawCount, skipped: drawSkipped,
            builtScenes: builtScenes, publishedScenes: publishedScenes, publishCoalesced: publishCoalesced,
            publishMaxHz: CANVAS_PUBLISH_MAX_HZ,
            lastPublishAgeMs: lastPublishAttemptAt ? Math.max(0, Date.now() - lastPublishAttemptAt) : -1,
            predictMs: cfg.predictionMs, predictEnabled: cfg.predictionMs > 0,
            predictedEntities: predictionStats.entityPredicted,
            lastSkippedAgeMs: lastDrawSkippedAt ? Math.max(0, Date.now() - lastDrawSkippedAt) : -1,
            lastSceneBytes: lastSceneKey.length
        },
        diag: {
            readCalls: readStats.lastReads, readCallsAvg: Math.round(readStats.readsAvg * 10) / 10, readCallsMax: readStats.readsMax,
            skelReads: readStats.lastSkelReads, skelReadsAvg: Math.round(readStats.skelReadsAvg * 10) / 10, skelReadsMax: readStats.skelReadsMax,
            skelRefreshed: readStats.lastSkelRefresh, skelCached: readStats.lastSkelCached,
            skelRefreshes: readStats.refreshes, skelCacheHits: readStats.cacheHits,
            headRefreshes: readStats.headRefreshes, lastHeadRefresh: readStats.lastHeadRefresh,
            headOnlyMode: !cfg.showBones, headReadsAvg: Math.round(readStats.headOnlyReadsAvg * 10) / 10,
            headOnlyReads: readStats.lastHeadOnlyReads, headOnlyRefreshes: readStats.headOnlyRefreshes,
            lastHeadOnlyRefresh: readStats.lastHeadOnlyRefresh,
            boneHz: cfg.boneHz, boneIntervalMs: Math.round(boneIntervalMs() * 100) / 100,
            requestedHz: cfg.updateHz, actualHz: Math.round(loopFps * 10) / 10, loopMs: Math.round(loopMsAvg * 100) / 100,
            drawSkipped: drawSkipped, draws: drawCount, readTotal: readCounter, skelReadTotal: skelReadCounter,
            publishMaxHz: CANVAS_PUBLISH_MAX_HZ, builtScenes: builtScenes, publishedScenes: publishedScenes,
            publishCoalesced: publishCoalesced, loopHz: Math.round(loopFps * 10) / 10,
            predictMs: cfg.predictionMs, predictedEntities: predictionStats.entityPredicted,
            cameraPredicted: !!(cfg.predictionMs > 0 && camPred.active && camPred.valid),
            scheduler: schedDiagSummary(Date.now())
        },
        drawnItems: lastDrawnItems.slice(0, 32),
        orientation: {
            rot: rotationState.rot, rotation: rotationState.rot, logicalW: rotationState.logicalW, logicalH: rotationState.logicalH,
            windowW: rotationState.windowW, windowH: rotationState.windowH, source: rotationState.source,
            device: rotationState.device, statusBar: rotationState.statusBar, lastOrientation: lastOri,
            maximumFramesPerSecond: rotationState.deviceMaxFps
        },
        render: {
            fps: renderInfo.fps, draw: renderInfo.draw, ops: renderInfo.ops, title: renderInfo.title, lastTitleAt: renderInfo.lastTitleAt,
            drawFps: renderInfo.drawFps, rendererTargetFps: renderInfo.targetFps,
            predictMs: cfg.predictionMs, predictEnabled: cfg.predictionMs > 0,
            targetFps: resolveRenderFps(), requestedFps: cfg.renderFps, maximumFramesPerSecond: rotationState.deviceMaxFps,
            renderScale: renderInfo.renderScale || 0, jsBuildMs: Math.round(renderInfo.jsBuildMs * 100) / 100,
            jsDrawMs: Math.round(renderInfo.jsDrawMs * 100) / 100, native: renderInfo.native || null,
            jsStringifyMs: Math.round((renderInfo.jsStringifyMs || 0) * 100) / 100, sceneBytes: renderInfo.sceneBytes || 0,
            driver: recordInfo.driver || '', driverReason: recordInfo.driverReason || '',
            displayLinkValid: !!recordInfo.displayLinkValid, lastTickAgeMs: recordInfo.lastTickAgeMs,
            nativeStarted: !!recordInfo.nativeStarted,
            displayLinkTicks: recordInfo.displayLinkTicks || 0,
            displayLinkProbe: !!recordInfo.displayLinkProbe,
            displayLinkSilentRecreates: recordInfo.displayLinkSilentRecreates || 0,
            driverFallbackCount: recordInfo.driverFallbackCount || 0,
            driverRunloop: recordInfo.driverRunloop || '',
            lastLinkTickAgeMs: recordInfo.lastLinkTickAgeMs,
            mode: recordInfo.mode || recordInfo.renderer || '', renderer: recordInfo.renderer || recordInfo.mode || '',
            engine: recordInfo.engine || '', sendEngine: recordInfo.sendEngine || '', htmlMode: recordInfo.htmlMode || '',
            pushes: recordInfo.pushes || 0, sends: recordInfo.sends || 0, evalSceneSends: recordInfo.evalSceneSends || 0, coalesced: recordInfo.coalesced || 0,
            sceneSeq: recordInfo.sceneSeq || 0, sentSeq: recordInfo.sentSeq || 0,
            pending: !!recordInfo.pending, inFlight: !!recordInfo.inFlight,
            scheduled: !!recordInfo.scheduled, delayedSends: recordInfo.delayedSends || 0,
            sendTimeouts: recordInfo.sendTimeouts || 0, lastSceneAgeMs: recordInfo.lastSceneAgeMs,
            loopHz: recordInfo.loopHz || 0, sendRttMs: recordInfo.sendRttMs || 0,
            sendEwmaMs: recordInfo.sendEwmaMs || 0, lastSendMs: recordInfo.lastSendMs || 0,
            lastSendAgeMs: recordInfo.lastSendAgeMs,
            publishMaxHz: CANVAS_PUBLISH_MAX_HZ, publishIntervalMs: CANVAS_PUBLISH_MIN_MS,
            builtScenes: builtScenes, publishedScenes: publishedScenes, publishCoalesced: publishCoalesced,
            pendingPublish: !!publishPendingScene,
            lastPublishAgeMs: lastPublishAttemptAt ? Math.max(0, Date.now() - lastPublishAttemptAt) : -1
        },
        capture: {
            mode: cfg.captureProtection,
            protected: !!recordInfo.captureProtected,
            configured: !!recordInfo.captureConfigured,
            verified: !!recordInfo.captureVerified,
            supported: !!recordInfo.captureSupported,
            disabled: recordInfo.captureDisabled !== false,
            nativeMode: recordInfo.captureProtection || '',
            recording: !!recordInfo.recording,
            visible: recordInfo.visible !== false,
            renderer: recordInfo.renderer || '',
            driver: recordInfo.driver || '',
            method: recordInfo.method || '',
            methodHint: recordInfo.methodHint || cfg.captureProtectionMethod || '自動',
            configMethod: cfg.captureProtectionMethod || '自動',
            firstResponder: !!recordInfo.firstResponder,
            windowKey: !!recordInfo.windowKey,
            fieldAlpha: recordInfo.fieldAlpha || 0,
            fieldHidden: recordInfo.fieldHidden !== false,
            fieldFrame: recordInfo.fieldFrame || '',
            fieldCount: recordInfo.fieldCount || 0,
            fieldTextLen: recordInfo.fieldTextLen || 0,
            inputViewEmpty: !!recordInfo.inputViewEmpty,
            hierarchy: recordInfo.hierarchy || '',
            fieldInfo: recordInfo.fieldInfo || '',
            fieldMode: recordInfo.fieldMode || '',
            windowLayerReparented: !!recordInfo.windowLayerReparented,
            canvasReparented: !!recordInfo.canvasReparented,
            layerReparentKind: recordInfo.layerReparentKind || '',
            mask: recordInfo.mask || '',
            maskApplied: !!recordInfo.maskApplied,
            windowSetter: recordInfo.windowSetter || '',
            layerSetter: recordInfo.layerSetter || '',
            filters: recordInfo.filters || '',
            restore: recordInfo.restore || '',
            note: recordInfo.note || '',
            candidates: recordInfo.candidates || ''
        },
        loop: { fps: Math.round(loopFps * 10) / 10, ms: Math.round(loopMsAvg * 100) / 100, ticks: tickCount, requestedHz: cfg.updateHz, actualHz: Math.round(loopFps * 10) / 10 },
        engine: {
            carrier: engineInfo.carrier || '',
            socketCarrier: !!engineInfo.socket,
            bulkRead: !!engineInfo.bulk,
            ane: engineInfo.carrier === 'ane' || engineInfo.carrier === 'ane+bulk',
            recommendedUpdateHz: (engineInfo.carrier === 'ane' || engineInfo.carrier === 'ane+bulk') ? 15 : 30
        },
        errors: lastErrors, lastTickError: lastTickError,
        autoAim: buildAutoAimStatus(Date.now()),
        scheduler: buildSchedulerStatus(Date.now()),
        config: cfgSummary(), entities: ents
    };
}

globalThis.espSetConfig = function (obj) {
    if (obj && typeof obj === 'object') {
        for (var k in obj) if (obj.hasOwnProperty(k)) overrides[k] = obj[k];
        loadConfig();
        if (!cfg.autoAim && autoAim.touchDown) autoAimReleaseTouch('config');
        scheduleTimer();
    }
    return cfgSummary();
};
globalThis.espResetConfig = function () {
    overrides = {};
    loadConfig();
    if (!cfg.autoAim && autoAim.touchDown) autoAimReleaseTouch('config');
    scheduleTimer();
    return cfgSummary();
};
globalThis.espDemo = function (on) {
    overrides.demo = !!on;
    loadConfig();
    if ((!cfg.autoAim || cfg.demo) && autoAim.touchDown) autoAimReleaseTouch(cfg.demo ? 'demo' : 'config');
    return cfgSummary();
};
globalThis.autoAimStatus = function () { try { return buildAutoAimStatus(Date.now()); } catch (e) { return { error: String(e) }; } };
globalThis.autoAimPickTarget = autoAimPickTarget;
globalThis.autoAimPlanDrag = autoAimPlanDrag;
globalThis.autoAimControlPlan = autoAimControlPlan;
globalThis.autoAimControlStep = autoAimControlStep;
globalThis.autoAimComputeLead = autoAimComputeLead;
globalThis.autoAimWeaponBulletSpeed = autoAimWeaponBulletSpeed;
globalThis.autoAimCycleTarget = autoAimCycleTarget;
globalThis.autoAimClearTarget = autoAimClearTarget;
globalThis.autoAimOverrideAnomaly = autoAimOverrideAnomaly;
globalThis.snaplineEndPoint = snaplineEndPoint;
globalThis.espLabelLayout = espLabelLayout;
globalThis.espTextWidth = espTextWidth;
globalThis.espDrawItems = drawEntitiesOps;
globalThis.autoAimCalSample = autoAimCalSample;
globalThis.autoAimResetCalibration = autoAimResetCalibration;
globalThis.autoAimResetPI = autoAimResetPI;
globalThis.autoAimSetFovMap = autoAimSetFovMap;
globalThis.autoAimSetInputState = autoAimSetInputState;
globalThis.autoAimStatusLabel = autoAimStatusLabel;
globalThis.autoAimLockMarkerOps = autoAimLockMarkerOps;
globalThis.autoAimPresetNames = function () { return ['カスタム', '控えめ', '標準', '強め']; };
globalThis.autoAimApplyPreset = function (name) {
    var p = normAutoAimPreset(name);
    try { if (typeof setPref === 'function') setPref('autoAimPreset', p); } catch (eP) {}
    if (p !== 'カスタム' && AUTO_AIM_PRESETS[p]) {
        applyAutoAimPresetToPrefs(p);
        autoAimPresetSeen = p; autoAimPresetAppliedSig = autoAimPresetTargetSig(p);
    } else {
        autoAimPresetSeen = 'カスタム'; autoAimPresetAppliedSig = '';
    }
    loadConfig();
    if (cfg.autoAimPreset !== p) {
        try { if (typeof setPref === 'function') setPref('autoAimPreset', p); } catch (eP2) {}
        cfg.autoAimPreset = p;
    }
    if (!cfg.autoAim && autoAim.touchDown) autoAimReleaseTouch('config');
    scheduleTimer();
    return cfgSummary();
};
globalThis.aimEntityVisible = aimEntityVisible;
globalThis.aimEntityDead = aimEntityDead;
globalThis.aimEntityDowned = aimEntityDowned;
globalThis.espStatus = function () {
    try { return buildStatus(); } catch (e) { return { script: 'KnivesESP', error: String(e), lastTickError: lastTickError }; }
};
// Scheduler observability / extension API: espStatus().scheduler is the primary diagnostics view; this mirror is
// useful for MCP probing and host tests (define/remove synthetic tasks, read task stats without the full status).
globalThis.espScheduler = {
    status: function () { try { return buildSchedulerStatus(Date.now()); } catch (e) { return { error: String(e) }; } },
    defineTask: function (def) { try { var t = defineSchedulerTask(def); return t ? { name: t.name, priority: t.priority } : null; } catch (e) { return { error: String(e) }; } },
    removeTask: function (name) { return removeSchedulerTask(String(name)); },
    setEnabled: function (name, on) { var t = SCHED.byName[String(name)]; if (!t) return false; t.enabled = !!on; return true; },
    continueToken: ORCH_CONTINUE
};

// ---------------------------------------------------------------------------------------------------------
// Start
// ---------------------------------------------------------------------------------------------------------
setupScheduler();
loadConfig();
autoAimSyncPresetOnLoad();
// Persist migrated drag defaults so the old stored 0.62/0.42 axes do not reappear in other code paths / after reload.
if ((legacyDragXMigrated || legacyDragYMigrated) && typeof setPref === 'function') {
    try { if (legacyDragXMigrated) setPref('autoAimDragX', 0.50); } catch (eMX) {}
    try { if (legacyDragYMigrated) setPref('autoAimDragY', 0.50); } catch (eMY) {}
}
onPrefs(function () {
    loadConfig();
    autoAimHandlePresetOnPrefs();
    if (!cfg.autoAim && autoAim.touchDown) autoAimReleaseTouch('disabled');
    scheduleTimer();
});
onSwitch(function (on) {
    lastSceneDrawnOk = false; lastSceneKey = '';
    if (on) { if (cfg.demo || krwIsReady()) { try { overlay.show(); } catch (e) {} } }
    else {
        try { if (autoAim.touchDown) autoAimReleaseTouch('switch-off'); } catch (eT) {}
        try { overlay.hide(); } catch (e) {}
    }
});
// Do not show anything before KRW is started (unless demo mode): the script stays dormant and auto-starts on Start KRW.
if (!cfg.demo && !krwIsReady()) {
    krwWaiting = true;
    try { if (overlay.shown()) overlay.hide(); } catch (e) {}
}
if (cfg.demo || krwIsReady()) { try { overlay.show(); } catch (e) {} }
scheduleTimer();
log('[KnivesESP] script loaded (overlay=' + (overlay.shown() ? 'shown' : 'hidden') + ', demo=' + (cfg.demo ? 1 : 0) + ', waitingKrw=' + (krwWaiting ? 1 : 0) + ', updateHz=' + cfg.updateHz + ', boneHz=' + cfg.boneHz + ', stats=' + cfg.statsPosition + ')');
