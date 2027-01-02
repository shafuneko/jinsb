// Bullet-speed / current-weapon research probes for KnivesESP's persistent JSContext.
// READ-ONLY: only memory reads through the existing KnivesESP helpers; never calls game methods,
// never writes memory, never touches the game's Python state.
//
// This file is NOT a tweak and does not run by itself. Load it with MCP script_eval:
//   script_eval {"name":"com.34306.knivesesp","code":"<contents of this file>"}
// then evaluate the __bs* functions (results are JSON-serializable objects).
//
// Quick start on the firing range (M4A1 selected):
//   __bsWeaponProbe()            // full survey: combat_player dict/MRO/asiocore props, equip_mgr, equips, bullet speeds
//   __bsQuick()                  // compact summary of the above
//   __bsPropScanOnSelf()         // scan asiocore entity properties for weapon/equip keys
//   __bsModelProbe()             // only combat_player.model (+ current_weapon_guid candidates)
//
// Static research results and the integration plan are in BULLETSPEED.md (repo root).
// Runtime helper / provider adapter is in tools/bulletspeed_helper.js (load after this file if needed).
//
// Conventions used from KnivesESP tweak.js globals:
//   isPtr, blob, u8, u16, u32, u64, le32, le64, typeInfo, typeName, pyNumber, pyUnicode, pyTruthy,
//   keyNameOf, objTypeName, instanceCollect, slotGet, dictEntries, py, BASE, PID
// ---------------------------------------------------------------------------

// A. Python 3.14 object / dict helpers (same layout as tools/autoaim_probes.js, names prefixed __bs)
// ---------------------------------------------------------------------------
globalThis.__bsDict = function (dictPtr, rx, maxN) {
  try {
    if (!isPtr(dictPtr)) return { ok: false, why: 'bad dict' };
    var h = blob(dictPtr + 0x10, 0x20); if (!h) return { ok: false, why: 'hdr' };
    var used = le64(h, 0), keys = le64(h, 0x10), vals = le64(h, 0x18);
    var out = { ok: true, used: used, kind: -1, nentries: -1, entries: [] };
    if (!isPtr(keys)) return out;
    var kh = blob(keys + 0x08, 0x20); if (!kh) return out;
    var log2i = kh[1], kind = kh[2], nentries = le64(kh, 0x10);
    out.kind = kind; out.nentries = nentries; out.split = !!vals || kind === 2;
    var ea = keys + 0x20 + Math.pow(2, log2i), stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0, valOff = kind === 0 ? 16 : 8;
    var limit = maxN || 4096, lim = Math.min(nentries, limit), CH = 128, got = 0;
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) { out.partial = true; break; }
      for (var j = 0; j < cnt && got < limit; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = keyNameOf(kp); if (nm === null) nm = pyUnicode(kp, 96);
        if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = out.split ? (isPtr(vals) ? u64(vals + 8 + 8 * (st + j)) : 0) : le64(eb, j * stride + valOff);
        if (!isPtr(vp)) { out.entries.push({ k: nm, type: 'null' }); got++; continue; }
        var vn = typeName(vp), num = pyNumber(vp);
        out.entries.push({ k: nm, ptr: '0x' + vp.toString(16), type: vn, num: num !== null ? num : undefined, str: vn === 'str' ? pyUnicode(vp, 160) : undefined });
        got++;
      }
    }
    if (lim < nentries) out.truncated = true;
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsKeyName = function (kp) {
  try {
    var nm = keyNameOf(kp);
    if (nm === null) nm = pyUnicode(kp, 96);
    return nm;
  } catch (e) { return null; }
};

globalThis.__bsInline = function (obj, rx, maxN) {
  try {
    var t = typeInfo(obj); if (!t || !isPtr(t.htKeys)) return { ok: false, why: 'no htKeys' };
    var keys = t.htKeys, kh = blob(keys + 0x08, 0x20), vh = blob(obj + t.basicsize, 4);
    if (!kh || !vh) return { ok: false, why: 'hdr' };
    var log2i = kh[1], kind = kh[2], nentries = le64(kh, 0x10), cap = vh[0], valid = vh[3];
    var out = { ok: true, kind: kind, nentries: nentries, capacity: cap, valid: valid, entries: [] };
    if (!valid) return out;
    var ea = keys + 0x20 + Math.pow(2, log2i), stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0;
    var limit = maxN || 4096, lim = Math.min(nentries, cap, limit), CH = 128, got = 0;
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) { out.partial = true; break; }
      for (var j = 0; j < cnt && got < limit; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = __bsKeyName(kp); if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = u64(obj + t.basicsize + 8 + 8 * (st + j));
        if (!isPtr(vp)) { out.entries.push({ k: nm, type: 'null' }); got++; continue; }
        var vn = typeName(vp), num = pyNumber(vp);
        out.entries.push({ k: nm, ptr: '0x' + vp.toString(16), type: vn, num: num !== null ? num : undefined, str: vn === 'str' ? pyUnicode(vp, 160) : undefined });
        got++;
      }
    }
    if (lim < Math.min(nentries, cap)) out.truncated = true;
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsObj = function (objPtr, rxStr, maxN) {
  try {
    var rx = (rxStr && rxStr !== '*') ? new RegExp(rxStr, 'i') : null;
    if (!isPtr(objPtr)) return { ok: false, why: 'bad obj' };
    var t = typeInfo(objPtr); if (!t) return { ok: false, why: 'no type' };
    var out = { ok: true, type: t.name, flags: t.flags, basicsize: t.basicsize, dictoffset: t.dictoffset,
      tpDict: t.tpDict ? '0x' + t.tpDict.toString(16) : '0', htKeys: t.htKeys ? '0x' + t.htKeys.toString(16) : '0', source: '', entries: [] };
    if (t.name === 'dict') {
      var rd = __bsDict(objPtr, rx, maxN || 4096);
      out.source = 'dict'; out.entries = rd.entries || []; out.used = rd.used; out.kind = rd.kind; out.nentries = rd.nentries; out.error = rd.error;
      return out;
    }
    if (t.flags & 0x10) {
      var d = u64(objPtr - 0x18);
      if (isPtr(d)) { var r = __bsDict(d, rx, maxN || 4096); out.source = 'managed-dict'; out.entries = r.entries || []; out.used = r.used; out.kind = r.kind; out.nentries = r.nentries; out.partial = r.partial; out.error = r.error; return out; }
      if ((t.flags & 0x04) && isPtr(t.htKeys)) { var r2 = __bsInline(objPtr, rx, maxN || 4096); out.source = 'inline-values'; out.entries = r2.entries || []; out.nentries = r2.nentries; out.capacity = r2.capacity; out.valid = r2.valid; out.partial = r2.partial; out.error = r2.error; return out; }
      out.source = 'managed-empty'; return out;
    }
    if (t.dictoffset > 0) {
      var dd = u64(objPtr + t.dictoffset);
      if (isPtr(dd)) { var r3 = __bsDict(dd, rx, maxN || 4096); out.source = 'dict@+0x' + t.dictoffset.toString(16); out.entries = r3.entries || []; out.used = r3.used; out.kind = r3.kind; out.nentries = r3.nentries; out.partial = r3.partial; out.error = r3.error; return out; }
      out.source = 'dict-null'; return out;
    }
    out.source = 'no-python-dict'; return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

// Compact view: { key: {ptr,type,num,str} } for a filtered object.
globalThis.__bsObjMap = function (objPtr, rxStr, maxN) {
  var o = __bsObj(objPtr, rxStr, maxN), m = {};
  if (o && o.entries) for (var i = 0; i < o.entries.length; i++) {
    var e = o.entries[i];
    m[e.k] = { ptr: e.ptr, type: e.type, num: e.num, str: e.str };
  }
  return { ok: !!(o && o.ok), type: o && o.type, source: o && o.source, entries: m, n: o && o.entries ? o.entries.length : 0, error: o && o.error };
};

globalThis.__bsMro = function (tp, rxStr) {
  try {
    var rx = (rxStr && rxStr !== '*') ? new RegExp(rxStr, 'i') : null;
    if (!isPtr(tp)) return { ok: false, why: 'bad tp' };
    var mro = u64(tp + 0x158), out = { ok: true, classes: [], hits: [] };
    if (!isPtr(mro)) return out;
    var mt = typeName(mro), n = 0, ip = 0;
    if (mt === 'tuple') { n = u64(mro + 0x10) || 0; ip = mro + 0x20; }
    else if (mt === 'list') { n = u64(mro + 0x10) || 0; ip = u64(mro + 0x18); }
    else { out.why = 'mro type ' + mt; return out; }
    for (var i = 0; i < n && i < 32; i++) {
      var ctp = u64(ip + 8 * i); if (!isPtr(ctp)) continue;
      var np = u64(ctp + 0x18), cname = isPtr(np) ? (cstr(np, 80) || '?') : '?';
      var d = u64(ctp + 0x108), cls = { name: cname, tpDict: d ? '0x' + d.toString(16) : '0', used: -1, matched: [] };
      if (isPtr(d)) {
        var r = __bsDict(d, rx, 16384);
        cls.used = r.used; cls.kind = r.kind; cls.nentries = r.nentries;
        (r.entries || []).forEach(function (e) { cls.matched.push(e); if (rx) out.hits.push({ cls: cname, k: e.k, ptr: e.ptr, type: e.type, num: e.num, str: e.str }); });
      }
      out.classes.push(cls);
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsDesc = function (vp) {
  try {
    if (!isPtr(vp)) return null;
    var dt = typeName(vp), rec = { ptr: '0x' + vp.toString(16), type: dt };
    if (dt === 'member_descriptor') {
      var md = u64(vp + 0x28);
      rec.name = isPtr(md) && isPtr(u64(md)) ? cstr(u64(md), 48) : '';
      rec.memberType = isPtr(md) ? u32(md + 8) : null; rec.offset = isPtr(md) ? s64(md + 0x10) : null; rec.flags = isPtr(md) ? u32(md + 0x18) : null;
    } else if (dt === 'getset_descriptor') {
      var gs = u64(vp + 0x28);
      rec.name = isPtr(gs) && isPtr(u64(gs)) ? cstr(u64(gs), 48) : '';
      rec.get = isPtr(gs) ? u64(gs + 8) : null; rec.set = isPtr(gs) ? u64(gs + 0x10) : null; rec.closure = isPtr(gs) ? u64(gs + 0x20) : null;
      if (typeof rec.get === 'number' && rec.get && BASE) rec.getRva = '0x' + (rec.get - BASE).toString(16);
    } else if (dt === 'property') {
      rec.get = u64(vp + 0x10); rec.set = u64(vp + 0x18);
      rec.getType = isPtr(rec.get) ? typeName(rec.get) : ''; rec.setType = isPtr(rec.set) ? typeName(rec.set) : '';
    }
    return rec;
  } catch (e) { return { error: String(e) }; }
};

// Read a C-struct field declared by member_descriptor (obj + PyMemberDef.offset).
globalThis.__bsMemberValue = function (objPtr, desc) {
  try {
    if (!isPtr(objPtr) || !desc || desc.type !== 'member_descriptor') return null;
    if (typeof desc.offset !== 'number' || desc.offset < 0 || desc.offset > 0x4000) return null;
    var p = objPtr + desc.offset, mt = desc.memberType;
    if (mt === 6 || mt === 16) { // T_OBJECT / T_OBJECT_EX
      var vp = u64(p); if (!vp) return null;
      var vt = typeName(vp), vn = pyNumber(vp);
      return { ptr: '0x' + vp.toString(16), type: vt, num: vn !== null ? vn : undefined, str: vt === 'str' ? pyUnicode(vp, 120) : undefined };
    }
    if (mt === 17 || mt === 18) return { num: u64(p) }; // T_LONGLONG / T_ULONGLONG
    if (mt === 1 || mt === 2 || mt === 11 || mt === 12) return { num: u32(p) }; // T_INT/T_LONG/T_UINT/T_ULONG
    if (mt === 0 || mt === 9 || mt === 10) return { num: u16(p) };
    if (mt === 7 || mt === 8 || mt === 14) return { num: u8(p) };
    return { raw: '0x' + (u64(p) || 0).toString(16), memberType: mt };
  } catch (e) { return null; }
};

// B. asiocore entity property map scan (copy of the verified KnivesESP chain; no PROP_WANT filter)
//    E+0x20 -> ds -> ds+0x20 -> shared -> shared+0x10 -> P1
//    P1+0x18 -> V (+0x18 slot array 16B, +0x20 end); P1+0x00 -> P2 -> P2+0x20 -> P3
//    P3: +0x10 buckets, +0x18 nbuckets, +0x28 count; map node 32B {next, hash, key(PyUnicode*), prop_info*}
//    prop_info: +0x00 slot u32, +0x04 flags u32, +0x30 type_desc (+0x08 declared tag)
//    slot 16B: +0x00 payload, +0x08 tag: 0 int64/bool, 1 f64, 2/5 libc++ std::string*, 3/4 PyObject*/custom
// ---------------------------------------------------------------------------
globalThis.__bsPropResolveChain = function (E) {
  try {
    if (!isPtr(E)) return null;
    var ds = u64(E + 0x20); if (!isPtr(ds)) return null;
    var shared = u64(ds + 0x20); if (!isPtr(shared)) return null;
    var P1 = u64(shared + 0x10); if (!isPtr(P1)) return null;
    var V = u64(P1 + 0x18), P2 = u64(P1 + 0x00);
    if (!isPtr(V) || !isPtr(P2)) return null;
    var arr = u64(V + 0x18), end = u64(V + 0x20);
    if (!isPtr(arr) || !isPtr(end) || end <= arr) return null;
    var slots = Math.floor((end - arr) / 16);
    if (slots < 1 || slots > 8192) return null;
    var P3 = u64(P2 + 0x20); if (!isPtr(P3)) return null;
    var vt = u64(P3 + 8);
    var count = u64(P3 + 0x28), nb = u64(P3 + 0x18), buckets = u64(P3 + 0x10);
    if (!isPtr(buckets) || !nb || nb > 20000 || count !== slots) return null;
    return { E: E, ds: ds, P1: P1, V: V, arr: arr, slots: slots, P2: P2, P3: P3, vt: vt, vtRva: BASE && isPtr(vt) ? (vt - BASE) : null, count: count, nb: nb, buckets: buckets };
  } catch (e) { return null; }
};

globalThis.__bsPropCppStringAt = function (p) {
  // Minimal libc++ std::string decode (short: size byte at +0x17; long: data* at +0, size at +8).
  try {
    if (!isPtr(p)) return null;
    var h = blob(p, 0x18); if (!h) return null;
    var flag = h[0x17], data = p, ln;
    if (flag & 0x80) { data = le64(h, 0); ln = le64(h, 8); } else { ln = flag & 0x7F; }
    if (!(ln >= 0) || ln > 256 || !isPtr(data)) return null;
    if (ln === 0) return '';
    if (typeof __bsDecodeUtf8 === 'function') return __bsDecodeUtf8(data, ln);
    // UTF-8 via TextDecoder when available
    var bytes = blob(data, ln); if (!bytes) return null;
    try { if (typeof TextDecoder === 'function') return new TextDecoder('utf-8').decode(bytes); } catch (e2) {}
    var s = ''; for (var i = 0; i < bytes.length; i++) s += String.fromCharCode(bytes[i]);
    return s;
  } catch (e) { return null; }
};

globalThis.__bsPropReadSlot = function (chain, ent) {
  try {
    if (!chain || !ent || ent.slot === undefined || ent.slot >= chain.slots) return null;
    var raw = blob(chain.arr + ent.slot * 16, 16); if (!raw) return null;
    var tag = raw[8], payload = le64(raw, 0), value = null;
    if (tag === 0) {
      var lo = le32(raw, 0), hi = le32(raw, 4);
      value = hi >= 0x80000000 ? (hi - 4294967296) * 4294967296 + lo : hi * 4294967296 + lo;
    } else if (tag === 1) {
      var dv = new DataView(raw.buffer, raw.byteOffset, 8);
      value = dv.getFloat64(0, true);
    } else if (tag === 2 || tag === 5) {
      value = __bsPropCppStringAt(payload);
    } else if (tag === 3 || tag === 4) {
      value = { ptr: payload ? '0x' + payload.toString(16) : '0x0', type: payload ? objTypeName(payload) : '' };
    }
    return { value: value, tag: tag, declaredTag: ent.tdTag, slot: ent.slot, flags: ent.flags };
  } catch (e) { return { error: String(e) }; }
};

// Scan ALL property names of an entity type matching rxStr (or return a small name sample when rxStr is null/'*').
globalThis.__bsPropScan = function (E, rxStr, maxHits, sampleN) {
  try {
    var rx = (rxStr && rxStr !== '*') ? new RegExp(rxStr, 'i') : null;
    var chain = __bsPropResolveChain(E);
    if (!chain) return { ok: false, why: 'prop chain unresolved' };
    var bb = blob(chain.buckets, chain.nb * 8); if (!bb) return { ok: false, why: 'buckets unreadable' };
    var limit = maxHits || 80, seen = new Set(), hits = [], sample = [], nodes = 0;
    for (var bi = 0; bi < chain.nb; bi++) {
      var node = le64(bb, bi * 8), guard = 0;
      while (isPtr(node) && !seen.has(node) && guard < 5000) {
        seen.add(node); guard++; nodes++;
        var qw = blob(node, 0x20); if (!qw) break;
        var nxt = le64(qw, 0), key = le64(qw, 0x10), pi = le64(qw, 0x18);
        if (!isPtr(key) || !isPtr(pi)) break;
        var name = __bsKeyName(key);
        if (name !== null) {
          if (rx ? rx.test(name) : (sample.length < (sampleN || 12))) {
            var piq = blob(pi, 8), td = u64(pi + 0x30), tdTag = null;
            if (isPtr(td)) { var tb = u8(td + 8); if (tb !== null) tdTag = tb; }
            var ent = piq ? { slot: le32(piq, 0), flags: le32(piq, 4), tdTag: tdTag } : null;
            if (rx) {
              if (hits.length < limit) {
                var rd = __bsPropReadSlot(chain, ent);
                hits.push({ name: name, declaredTag: tdTag, slot: ent ? ent.slot : null, flags: ent ? ent.flags : null,
                  tag: rd ? rd.tag : null, value: rd ? rd.value : null });
              }
            } else sample.push(name);
          }
        }
        node = nxt;
      }
    }
    return { ok: true, slots: chain.slots, count: chain.count, nb: chain.nb, nodes: nodes, vtRva: chain.vtRva, matches: hits.length, hits: hits, sample: sample };
  } catch (e) { return { ok: false, error: String(e) }; }
};

// C. genv / player resolution + dict-like reader
// ---------------------------------------------------------------------------
globalThis.__bsGenv = function () {
  try {
    if (typeof py !== 'undefined' && (!py.ok) && typeof resolvePython === 'function') { try { resolvePython(Date.now()); } catch (e0) {} }
    if (typeof py !== 'undefined' && py.ok && isPtr(py.genv)) return py.genv;
    return 0;
  } catch (e) { return 0; }
};

globalThis.__bsSlot = function (objPtr, key) {
  try {
    if (!isPtr(objPtr)) return null;
    var slots = {}; instanceCollect(objPtr, [key], slots);
    var sl = slots[key];
    return sl ? slotGet(sl) : null;
  } catch (e) { return null; }
};

globalThis.__bsPtrAt = function (ptr) {
  if (!isPtr(ptr)) return null;
  var t = typeName(ptr), num = pyNumber(ptr);
  return { ptr: '0x' + ptr.toString(16), type: t, num: num !== null ? num : undefined, str: t === 'str' ? pyUnicode(ptr, 160) : undefined };
};

globalThis.__bsGenvPlayer = function (name) {
  try {
    if (typeof py === 'undefined' || !py.ok || !isPtr(py.genv)) return 0;
    var sl = py.slots && py.slots[name] ? slotGet(py.slots[name]) : null;
    if (isPtr(sl)) return sl;
    var slots = {}; instanceCollect(py.genv, [name], slots);
    var v = slots[name] ? slotGet(slots[name]) : null;
    return isPtr(v) ? v : 0;
  } catch (e) { return 0; }
};

// Try to read a mapping: plain Python dict first, else object attrs, else dict pointers embedded in a C object.
globalThis.__bsReadMapping = function (valPtr, rxStr, maxN) {
  try {
    if (!isPtr(valPtr)) return { ok: false, why: 'bad ptr' };
    var tn = typeName(valPtr), rx = rxStr ? new RegExp(rxStr, 'i') : null;
    if (tn === 'dict') {
      var d = __bsDict(valPtr, rx, maxN || 512);
      return { ok: d.ok, kind: 'dict', entries: d.entries, used: d.used, error: d.error };
    }
    var o = __bsObj(valPtr, rxStr, maxN || 512);
    var out = { ok: !!(o && o.ok), kind: tn, source: o && o.source, entries: (o && o.entries) || [], error: o && o.error };
    // Heuristic: scan first 0x200 bytes of the C struct for pointers to Python dicts and read matching keys.
    if (!out.entries.length) {
      var extra = [];
      for (var off = 0; off <= 0x200; off += 8) {
        var q = u64(valPtr + off); if (!isPtr(q)) continue;
        if (typeName(q) !== 'dict') continue;
        var dd = __bsDict(q, rx, maxN || 512);
        if (dd && dd.ok && dd.entries && dd.entries.length) {
          extra.push({ off: '0x' + off.toString(16), entries: dd.entries.slice(0, 60) });
          if (extra.length >= 3) break;
        }
      }
      if (extra.length) { out.kind = tn + '+embedded-dict'; out.embedded = extra; out.entries = extra[0].entries; out.ok = true; }
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

// Scan first maxOff bytes of a C/Python object for pointers to Python dicts matching rx (returns distinct dicts).
globalThis.__bsEmbeddedDicts = function (objPtr, rxStr, maxN, maxOff) {
  var out = [], seen = new Set();
  try {
    if (!isPtr(objPtr)) return out;
    var rx = rxStr ? new RegExp(rxStr, 'i') : null, lim = maxOff || 0x200;
    for (var off = 0; off <= lim; off += 8) {
      var q = u64(objPtr + off); if (!isPtr(q) || seen.has(q) || typeName(q) !== 'dict') continue;
      seen.add(q);
      var d = __bsDict(q, rx, maxN || 512);
      if (d && d.ok && d.entries && d.entries.length) out.push({ off: '0x' + off.toString(16), ptr: '0x' + q.toString(16), dictPtr: q, entries: d.entries });
      if (out.length >= 6) break;
    }
  } catch (e) {}
  return out;
};

// Read one CEquipment object (attached to equip_mgr.equip_dict or returned by GetCurrentWeapon in-game code).
globalThis.__bsReadEquip = function (equipPtr, protoRx) {
  try {
    if (!isPtr(equipPtr)) return { ok: false, why: 'bad equip ptr' };
    var attrs = __bsObjMap(equipPtr, '^(guid|weapon_guid|item_id|equip_id|equip_proto|proto|ammo|max_ammo|ammo_extra|skin_id|durability|current_weapon_guid|shoot_mode|is_tmp_equip|weapon)$', 512);
    var res = { ok: true, ptr: '0x' + equipPtr.toString(16), type: typeName(equipPtr), attrs: attrs.entries, protoType: null, proto: null, protoKeys: 0, protoError: null, epSource: null };
    var epEntry = attrs.entries['equip_proto'];
    // If attrs are Cython/extension descriptors rather than instance-dict entries, inspect MRO descriptors.
    var etp = typeInfo(equipPtr);
    if (etp) {
      var mro = __bsMro(etp.tp, '^(equip_proto|guid|weapon_guid|item_id|equip_id|ammo|max_ammo|ammo_extra|proto|skin_id|durability|current_weapon_guid|is_tmp_equip|weapon)$');
      if (mro && mro.hits && mro.hits.length) {
        res.descriptors = mro.hits.map(function (h) {
          var vp2 = h.ptr ? parseInt(h.ptr, 16) : 0, d = __bsDesc(vp2), r = { cls: h.cls, k: h.k };
          if (d) { r.type = d.type; r.getRva = d.getRva; r.offset = d.offset; r.memberType = d.memberType; r.getType = d.getType; }
          if (d && d.type === 'member_descriptor' && d.offset >= 0) {
            var mv = __bsMemberValue(equipPtr, d);
            if (mv) r.memberValue = mv;
            if (h.k === 'equip_proto' && mv && mv.ptr) epEntry = { ptr: mv.ptr, type: mv.type };
          }
          return r;
        });
      }
    }
    var epPtr = epEntry && epEntry.ptr ? parseInt(epEntry.ptr, 16) : 0;
    if (isPtr(epPtr)) res.epSource = 'instance/dict';
    if (!isPtr(epPtr)) {
      var embProto = __bsEmbeddedDicts(equipPtr, '^(bullet_speed|original_shoot_speed|gravity|air_damping|shoot_speed)$', 256, 0x200);
      if (embProto.length) { epPtr = embProto[0].dictPtr; res.epSource = 'embedded+' + embProto[0].off; res.embeddedProtoCandidates = embProto.map(function (d) { return { off: d.off, ptr: d.ptr, n: d.entries.length, keys: d.entries.slice(0, 8).map(function (e) { return e.k; }) }; }); }
    }
    if (!isPtr(epPtr)) {
      // fallback: GetCurrentWeapon returns equip; if equip_proto is a C field not in the Python dict,
      // try __bsSlot? (instanceCollect only sees Python dict). Report absence.
      res.protoError = 'equip_proto not found in instance dict';
      return res;
    }
    res.protoType = typeName(epPtr);
    var rx = protoRx || '^(bullet_speed|original_shoot_speed|air_damping|gravity|shoot_speed|shoot_speed_semi_auto|capacity|gun_type|model_id|item_id|sight_graph|id|bullet_speed_parts|default_shoot_mode|enable_change_shoot_mode|part_list|part_show_bit)$';
    var pm = __bsReadMapping(epPtr, rx, 512);
    res.protoMapping = pm;
    var dict = {};
    if (pm && pm.entries) for (var i = 0; i < pm.entries.length; i++) {
      var e = pm.entries[i];
      dict[e.k] = e.type === 'str' ? e.str : (e.num !== undefined ? e.num : { type: e.type, ptr: e.ptr });
    }
    res.proto = dict; res.protoKeys = Object.keys(dict).length;
    if (pm && pm.error) res.protoError = pm.error;
    // Optional: item proto (equip.proto) often carries the display name / short_desc for the current item.
    var protoEntry = attrs.entries['proto'];
    var protoPtr = protoEntry && protoEntry.ptr ? parseInt(protoEntry.ptr, 16) : 0;
    if (!isPtr(protoPtr)) {
      var embItem = __bsEmbeddedDicts(equipPtr, '^(name|short_desc|equip_id|item_id)$', 64, 0x200);
      for (var ei = 0; ei < embItem.length; ei++) {
        var hasName = false;
        for (var ej = 0; ej < embItem[ei].entries.length; ej++) if (embItem[ei].entries[ej].k === 'name' || embItem[ei].entries[ej].k === 'short_desc') { hasName = true; break; }
        if (hasName) { protoPtr = embItem[ei].dictPtr; res.protoSource = 'embedded+' + embItem[ei].off; break; }
      }
    }
    if (isPtr(protoPtr)) {
      var nm = __bsReadMapping(protoPtr, '^(name|short_desc|gun_type|item_id|equip_id)$', 64);
      res.itemProtoType = typeName(protoPtr);
      if (nm && nm.entries) {
        var nd = {};
        for (var j = 0; j < nm.entries.length; j++) {
          var ne = nm.entries[j];
          nd[ne.k] = ne.type === 'str' ? ne.str : (ne.num !== undefined ? ne.num : ne.ptr);
        }
        res.itemProto = nd;
        res.weaponName = nd.name || nd.short_desc || '';
      }
    }
    return res;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsReadWeaponInfo = function (ptr) { return __bsReadEquip(ptr); };

// Inspect model.weapon_dict / model.cur_weapon_info / _current_weapon_guid (device-verified managed-dict attrs).
globalThis.__bsModelWeaponProbe = function (modelPtr, maxInfos) {
  var out = { ok: false, model: modelPtr ? '0x' + modelPtr.toString(16) : '0', modelKeys: {}, weaponDict: null, curWeaponInfo: null };
  try {
    if (!isPtr(modelPtr)) return out;
    out.ok = true;
    var mk = __bsObjMap(modelPtr, '^(weapon_dict|cur_weapon_info|_current_weapon_guid|current_weapon_guid|cur_weapon_guid|gun_type)$', 8192);
    out.modelKeys = mk;
    var mke = (mk && mk.entries) || {};
    var wd = mke.weapon_dict && mke.weapon_dict.ptr ? parseInt(mke.weapon_dict.ptr, 16) : 0;
    if (isPtr(wd)) {
      out.weaponDict = { ptr: '0x' + wd.toString(16), type: typeName(wd), entries: [] };
      if (typeName(wd) === 'dict') {
        var de = __bsDict(wd, null, maxInfos || 24);
        out.weaponDict.used = de.used; out.weaponDict.nentries = de.nentries; out.weaponDict.kind = de.kind;
        var ents = de.entries || [];
        for (var i = 0; i < ents.length && i < (maxInfos || 12); i++) {
          var e = ents[i], vp = e.ptr ? parseInt(e.ptr, 16) : 0;
          var wi = isPtr(vp) ? __bsReadEquip(vp) : { ok: false, why: 'non-ptr type=' + e.type };
          out.weaponDict.entries.push({ key: e.k, valuePtr: e.ptr, valueType: e.type, info: wi });
        }
      }
    }
    var ci = mke.cur_weapon_info && mke.cur_weapon_info.ptr ? parseInt(mke.cur_weapon_info.ptr, 16) : 0;
    if (isPtr(ci)) out.curWeaponInfo = { ptr: '0x' + ci.toString(16), type: typeName(ci), info: __bsReadEquip(ci) };
    return out;
  } catch (e) { out.error = String(e); return out; }
};

// D. Survey probes
// ---------------------------------------------------------------------------
globalThis.__bsSelf = function () {
  var genv = __bsGenv();
  var cp = __bsGenvPlayer('combat_player'), pl = __bsGenvPlayer('player'), sp = __bsGenvPlayer('space');
  return { genv: genv, combatPlayer: cp, player: pl, space: sp,
    combatPlayerPtr: cp ? '0x' + cp.toString(16) : '0', playerPtr: pl ? '0x' + pl.toString(16) : '0',
    combatPlayerType: cp ? typeName(cp) : '', playerType: pl ? typeName(pl) : '' };
};

globalThis.__bsModelProbe = function () {
  try {
    var cp = __bsGenvPlayer('combat_player');
    if (!isPtr(cp)) return { ok: false, why: 'combat_player unavailable' };
    var mp = __bsSlot(cp, 'model');
    var out = { ok: true, combatPlayer: '0x' + cp.toString(16), model: __bsPtrAt(mp) };
    if (!isPtr(mp)) return out;
    out.modelKeys = __bsObjMap(mp, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab|capacity', 8192);
    out.modelWeapon = __bsModelWeaponProbe(mp, 16);
    out.modelProps = __bsPropScan(mp, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab', 80);
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsPropScanOnSelf = function () {
  try {
    var cp = __bsGenvPlayer('combat_player');
    var out = { ok: true, combatPlayer: cp ? '0x' + cp.toString(16) : '0' };
    if (isPtr(cp)) out.combatPlayerProps = __bsPropScan(cp, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab|guid', 120);
    var pl = __bsGenvPlayer('player');
    if (isPtr(pl)) { out.player = '0x' + pl.toString(16); out.playerProps = __bsPropScan(pl, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab|guid', 120); }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__bsCollectEquips = function (equipMgrPtr, maxEquips) {
  var out = { ok: false, equipMgr: equipMgrPtr ? '0x' + equipMgrPtr.toString(16) : '0', equipMgrType: equipMgrPtr ? typeName(equipMgrPtr) : '', candidates: [] };
  try {
    if (!isPtr(equipMgrPtr)) { out.why = 'no equip_mgr ptr'; return out; }
    out.mgrAttrs = __bsObjMap(equipMgrPtr, 'equip|dict|data|guid|weapon|item', 256);
    var edEntry = out.mgrAttrs.entries && out.mgrAttrs.entries['equip_dict'];
    var edPtr = edEntry && edEntry.ptr ? parseInt(edEntry.ptr, 16) : 0;
    var mgrMro = null, etp = typeInfo(equipMgrPtr);
    if (etp) {
      mgrMro = __bsMro(etp.tp, '^(equip_dict|equip|dict|equips|weapon_dict)$');
      if (mgrMro && mgrMro.hits) {
        out.mgrDescriptors = mgrMro.hits.map(function (h) {
          var d = __bsDesc(h.ptr ? parseInt(h.ptr, 16) : 0), r = { cls: h.cls, k: h.k };
          if (d) { r.type = d.type; r.getRva = d.getRva; r.offset = d.offset; r.memberType = d.memberType; r.getType = d.getType; }
          if (d && d.type === 'member_descriptor' && d.offset >= 0) { var mv = __bsMemberValue(equipMgrPtr, d); if (mv) r.memberValue = mv; if (h.k === 'equip_dict' && mv && mv.ptr) edPtr = parseInt(mv.ptr, 16); }
          return r;
        });
      }
    }
    var cands = [];
    function addCand(p, src) { if (isPtr(p) && typeName(p) === 'dict' && !cands.some(function (c) { return c.ptr === p; })) cands.push({ ptr: p, src: src }); }
    addCand(edPtr, 'attr/member');
    var emb = __bsEmbeddedDicts(equipMgrPtr, null, 16, 0x200);
    for (var ei = 0; ei < emb.length; ei++) addCand(emb[ei].dictPtr, 'embedded+' + emb[ei].off);
    out.candidates = cands.map(function (c) { var de = __bsDict(c.ptr, null, 16); return { ptr: '0x' + c.ptr.toString(16), src: c.src, used: de ? de.used : null, keys: de && de.entries ? de.entries.slice(0, 6).map(function (e) { return e.k; }) : [] }; });
    if (!cands.length) {
      out.equipDictFallback = __bsReadMapping(equipMgrPtr, '.*', 64);
      out.why = 'equip_dict not found in equip_mgr attrs/member/embedded dicts';
      return out;
    }
    edPtr = cands[0].ptr;
    out.equipDict = '0x' + edPtr.toString(16); out.equipDictType = typeName(edPtr);
    var lim = maxEquips || 80, ent = null;
    if (typeName(edPtr) === 'dict') { ent = __bsDict(edPtr, null, lim); out.equipDictUsed = ent.used; out.equipDictEntries = ent.used; }
    else ent = __bsReadMapping(edPtr, '.*', lim);
    var list = [];
    var entries = (ent && ent.entries) || [];
    for (var i = 0; i < entries.length && list.length < lim; i++) {
      var e = entries[i], vp = e.ptr ? parseInt(e.ptr, 16) : 0;
      if (!isPtr(vp)) { list.push({ guid: e.k, err: 'non-ptr value type=' + e.type }); continue; }
      var eq = __bsReadEquip(vp);
      eq.guidKey = e.k;
      list.push(eq);
    }
    out.ok = true; out.equips = list; out.n = list.length;
    return out;
  } catch (e) { out.error = String(e); return out; }
};

globalThis.__bsWeaponProbe = function () {
  var out = { ok: true, at: Date.now() };
  try {
    var ids = __bsSelf();
    out.ids = ids;
    var cp = ids.combatPlayer, pl = ids.player;
    var rxKey = 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|backpack|durab|capacity|^model$|^id$|^name$';
    var rxMro = 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|backpack|durab';
    var rxProp = 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab|guid';
    if (isPtr(cp)) {
      out.combatPlayerTypeInfo = __bsObj(cp, rxKey, 16384);
      var t = typeInfo(cp);
      out.combatPlayerMroFiltered = __bsMro(t ? t.tp : 0, rxMro);
      // descriptor decode for filtered MRO hits
      if (out.combatPlayerMroFiltered && out.combatPlayerMroFiltered.hits) {
        out.combatPlayerDescriptors = out.combatPlayerMroFiltered.hits.map(function (h) {
          var vp = h.ptr ? parseInt(h.ptr, 16) : 0;
          var d = __bsDesc(vp);
          var r = { cls: h.cls, k: h.k };
          if (d) { r.type = d.type; r.getRva = d.getRva; r.offset = d.offset; r.memberType = d.memberType; r.getType = d.getType; }
          if (d && d.type === 'member_descriptor' && d.offset >= 0) {
            var mv = __bsMemberValue(cp, d);
            if (mv) r.memberValue = mv;
          }
          return r;
        });
      }
      out.combatPlayerProps = __bsPropScan(cp, rxProp, 120);
    }
    if (isPtr(pl)) {
      out.playerTypeInfo = __bsObj(pl, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|backpack|durab', 2048);
      var pt = typeInfo(pl);
      out.playerMroFiltered = __bsMro(pt ? pt.tp : 0, rxMro);
    }
    // model
    var mp = isPtr(cp) ? __bsSlot(cp, 'model') : null;
    out.model = __bsPtrAt(mp);
    if (isPtr(mp)) {
      out.modelKeys = __bsObjMap(mp, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab', 8192);
      out.modelWeapon = __bsModelWeaponProbe(mp, 16);
      out.modelProps = __bsPropScan(mp, rxProp, 80);
    }
    // Determine candidate current weapon guid sources
    var guidSources = {};
    function addGuid(name, v) {
      if (v === null || v === undefined) return;
      if (typeof v === 'object') { guidSources[name] = v; return; }
      guidSources[name] = v;
    }
    var cpm = __bsObjMap(cp, '^(cur_weapon_guid|last_weapon_guid|last_gun_guid|current_weapon_guid|cur_weapon|weapon|equip_mgr|equip_dict|cur_weapon_item_id|weapon_id|cur_weapon_id)$', 16384);
    out.combatPlayerWeaponAttrs = cpm;
    if (cpm.entries) {
      if (cpm.entries.cur_weapon_guid) addGuid('combat_player.cur_weapon_guid', cpm.entries.cur_weapon_guid);
      if (cpm.entries.last_weapon_guid) addGuid('combat_player.last_weapon_guid', cpm.entries.last_weapon_guid);
      if (cpm.entries.current_weapon_guid) addGuid('combat_player.current_weapon_guid', cpm.entries.current_weapon_guid);
    }
    if (out.modelKeys && out.modelKeys.entries) {
      if (out.modelKeys.entries.current_weapon_guid) addGuid('model.current_weapon_guid', out.modelKeys.entries.current_weapon_guid);
      if (out.modelKeys.entries.cur_weapon_guid) addGuid('model.cur_weapon_guid', out.modelKeys.entries.cur_weapon_guid);
      if (out.modelKeys.entries._current_weapon_guid) addGuid('model._current_weapon_guid', out.modelKeys.entries._current_weapon_guid);
    }
    // asiocore prop hits for guid / weapon
    function addPropHits(hits, label) {
      if (!hits || !hits.hits) return;
      for (var i = 0; i < hits.hits.length; i++) {
        var h = hits.hits[i];
        if (/guid|weapon|equip|gun|ammo/i.test(h.name)) guidSources[label + '.' + h.name] = h.value;
      }
    }
    addPropHits(out.combatPlayerProps, 'combat_player.prop');
    addPropHits(out.modelProps, 'model.prop');
    out.guidSources = guidSources;
    // equip_mgr
    var emPtr = 0, emSrc = '';
    if (cpm.entries && cpm.entries.equip_mgr && cpm.entries.equip_mgr.ptr) { emPtr = parseInt(cpm.entries.equip_mgr.ptr, 16); emSrc = 'combat_player instance dict'; }
    if (!isPtr(emPtr) && out.combatPlayerDescriptors) {
      for (var di = 0; di < out.combatPlayerDescriptors.length && !isPtr(emPtr); di++) {
        var dd = out.combatPlayerDescriptors[di];
        if (dd.k === 'equip_mgr' && dd.memberValue && dd.memberValue.ptr) { emPtr = parseInt(dd.memberValue.ptr, 16); emSrc = 'member_descriptor offset'; }
        // Cython getset property: we cannot call it externally; record only.
      }
    }
    if (!isPtr(emPtr) && out.playerTypeInfo && out.playerTypeInfo.entries && out.playerTypeInfo.entries.equip_mgr) {
      emPtr = parseInt(out.playerTypeInfo.entries.equip_mgr.ptr, 16); emSrc = 'genv.player instance dict';
    }
    if (!isPtr(emPtr) && out.combatPlayerProps && out.combatPlayerProps.hits) {
      for (var pi = 0; pi < out.combatPlayerProps.hits.length && !isPtr(emPtr); pi++) {
        var ph = out.combatPlayerProps.hits[pi];
        if (ph.name === 'equip_mgr' && ph.value && ph.value.ptr) { emPtr = parseInt(ph.value.ptr, 16); emSrc = 'prop.equip_mgr'; }
      }
    }
    if (isPtr(emPtr)) {
      out.equipMgr = { ptr: '0x' + emPtr.toString(16), source: emSrc, type: typeName(emPtr) };
      out.equips = __bsCollectEquips(emPtr, 60);
    } else {
      out.equipMgr = null;
    }
    out.ok = true;
    return out;
  } catch (e) { out.ok = false; out.error = String(e); return out; }
};

globalThis.__bsQuick = function () {
  try {
    var p = __bsWeaponProbe();
    var q = { ok: p.ok, error: p.error, ids: p.ids, guidSources: p.guidSources, equipMgr: p.equipMgr,
      cpKeys: (p.combatPlayerWeaponAttrs && p.combatPlayerWeaponAttrs.entries) || {}, modelKeys: p.modelKeys && p.modelKeys.entries, model: p.model,
      propHits: (p.combatPlayerProps && p.combatPlayerProps.hits) || [],
      mroHits: (p.combatPlayerDescriptors || []).map(function (x) { return { cls: x.cls, k: x.k, type: x.type, getRva: x.getRva, offset: x.offset, memberValue: x.memberValue }; }) };
    if (p.modelWeapon) {
      var mw = p.modelWeapon;
      q.modelWeapon = {
        ok: mw.ok, model: mw.model,
        curGuid: mw.modelKeys && mw.modelKeys.entries && mw.modelKeys.entries._current_weapon_guid,
        weaponDict: mw.weaponDict ? { ptr: mw.weaponDict.ptr, used: mw.weaponDict.used, entries: (mw.weaponDict.entries || []).slice(0, 4).map(function (e) {
          var pr = (e.info && e.info.proto) || {};
          return { key: e.key, valueType: e.valueType, ptr: e.valuePtr, infoType: e.info && e.info.type, protoType: e.info && e.info.protoType,
            protoKeys: e.info && e.info.protoKeys, weaponName: e.info && e.info.weaponName,
            bullet_speed: pr.bullet_speed, original_shoot_speed: pr.original_shoot_speed, gravity: pr.gravity, attrKeys: e.info && e.info.attrs ? Object.keys(e.info.attrs) : [] };
        }) } : null,
        curWeaponInfo: mw.curWeaponInfo ? (function () {
          var ci = mw.curWeaponInfo, pr = (ci.info && ci.info.proto) || {};
          return { ptr: ci.ptr, type: ci.type, protoType: ci.info && ci.info.protoType, protoKeys: ci.info && ci.info.protoKeys, weaponName: ci.info && ci.info.weaponName,
            bullet_speed: pr.bullet_speed, original_shoot_speed: pr.original_shoot_speed, gravity: pr.gravity, attrKeys: ci.info && ci.info.attrs ? Object.keys(ci.info.attrs) : [] };
        })() : null
      };
    }
    if (p.equips && p.equips.equips) {
      q.equips = p.equips.equips.map(function (e) {
        var a = e.attrs || {}, pr = e.proto || {};
        return { guidKey: e.guidKey, guid: a.guid && (a.guid.num !== undefined ? a.guid.num : a.guid.str), item_id: a.item_id && a.item_id.num, ammo: a.ammo && a.ammo.num,
          max_ammo: a.max_ammo && a.max_ammo.num, equip_ptr: e.ptr, protoType: e.protoType, protoKeys: e.protoKeys,
          weaponName: e.weaponName, itemProto: e.itemProto, epSource: e.epSource,
          bullet_speed: pr.bullet_speed, original_shoot_speed: pr.original_shoot_speed, air_damping: pr.air_damping, gravity: pr.gravity,
          shoot_speed: pr.shoot_speed, capacity: pr.capacity, gun_type: pr.gun_type, model_id: pr.model_id, sight_graph: pr.sight_graph, err: e.error || e.protoError };
      });
    }
    if (p.equips) q.equipCollect = { ok: p.equips.ok, candidates: p.equips.candidates, mgrDescriptors: p.equips.mgrDescriptors, why: p.equips.why };
    return q;
  } catch (e) { return { ok: false, error: String(e) }; }
};
