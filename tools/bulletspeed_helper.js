// Bullet-speed runtime helper + AutoAim provider adapter for KnivesESP's persistent JSContext.
// READ-ONLY. Does not call game methods or write memory. Safe to load without tools/bulletspeed_probe.js:
// it carries its own compact CPython-heap readers and asiocore property-map reader (same layouts as
// KnivesESP tweak.js / autoaim_probes.js / bulletspeed_probe.js).
//
// Device-verified path (iPad13,4 / v20.0, 2027-01-02):
//   combat_player (PlayerCombatAvatar) instance dict has `model` (BattleRoyaleModel) but no weapon keys;
//   `combat_player` asiocore prop `cur_weapon_guid` = string guid, prop `equip_mgr` = CEquipmentMgr*;
//   model managed dict has `_current_weapon_guid`, `weapon_dict` (dict guid -> WeaponInfo), `cur_weapon_info`
//   (WeaponInfo).  In game Python, model.weapon_dict[guid].equip_proto / equip_mgr.equip_dict[guid].equip_proto
//   expose bullet_speed / original_shoot_speed / gravity / air_damping / shoot_speed.
// This helper therefore tries, in order:
//   1) model.cur_weapon_info / model.weapon_dict[guid]  (WeaponInfo attrs / embedded dict scan) -> equip_proto
//   2) combat_player.prop.equip_mgr (CEquipmentMgr) -> equip_dict (instance dict / member / embedded dict) -> equip -> equip_proto
//   3) static base-weapon table (tools/weapon_bullet_speed_table.json embedded below) by item_id/name
//   4) otherwise returns ok:false; provider returns null so AutoAim falls back to its pref (800 m/s).
//
// Load with MCP script_eval:
//   script_eval {"name":"com.34306.knivesesp","code":"<contents of this file>"}
//   script_eval {"name":"com.34306.knivesesp","code":"__bsInstallProvider()"}
//
// Public functions:
//   __bsBulletSpeedInfo()              -> full info object (see below)
//   autoAimWeaponBulletSpeedInfo()     -> {weaponId, weaponName, bulletSpeed, source, ...extra}
//   autoAimWeaponBulletSpeedProvider(rec) -> {speed, source, weapon, weaponId} compatible with
//                                          AutoAim's autoAimWeaponBulletSpeed() hook (KnivesESP v1.1.20 / 5dd48d2),
//                                          or null when unavailable (AutoAim falls back to cfg pref).
//   __bsInstallProvider() / __bsUninstallProvider()
//   __bsSetSpeedField('bullet_speed' | 'original_shoot_speed')   (default bullet_speed)
//   __bsSetTtl(ms)                     -> cache TTL for weapon/equip reads (default 500 ms)
//   __bsWeaponDebug()                  -> resolution diagnostics (paths tried, guid source, model keys, etc.)
//
// Returned info:
//   { ok, weaponId, weaponName, bulletSpeed, source, field,
//     originalShootSpeed, bulletSpeedField, gravity, airDamping, shootSpeed, capacity,
//     gunType, modelId, sightGraph, guid, itemId, equipPtr, protoType, sourcePath, error }
//
// Static data / field semantics / device procedure: BULLETSPEED.md.
// ---------------------------------------------------------------------------

globalThis.__bsw = globalThis.__bsw || {
  cp: 0, model: 0, modelAt: 0, equipMgr: 0, equipMgrAt: 0, equipDict: 0, equipDictAt: 0,
  speedField: 'bullet_speed', ttlMs: 500, indexTtlMs: 2000, lastError: '',
  cache: { guid: '', at: 0, info: null }, lastScan: 0, debug: {}
};

// --- compact CPython 3.14 heap readers --------------------------------------------------------------------
globalThis.__bswKeyName = function (kp) {
  try { var nm = keyNameOf(kp); if (nm === null) nm = pyUnicode(kp, 128); return nm; } catch (e) { return null; }
};

globalThis.__bswDict = function (dictPtr, rx, maxN) {
  try {
    if (!isPtr(dictPtr)) return null;
    var h = blob(dictPtr + 0x10, 0x20); if (!h) return null;
    var used = le64(h, 0), keys = le64(h, 0x10), vals = le64(h, 0x18);
    if (!isPtr(keys)) return { used: used, entries: [] };
    var kh = blob(keys + 0x08, 0x20); if (!kh) return null;
    var log2i = kh[1], kind = kh[2], nentries = le64(kh, 0x10);
    var ea = keys + 0x20 + Math.pow(2, log2i), stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0, valOff = kind === 0 ? 16 : 8;
    var split = !!vals || kind === 2, lim = Math.min(nentries, maxN || 512), CH = 128, out = [];
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) break;
      for (var j = 0; j < cnt; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = __bswKeyName(kp); if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = split ? (isPtr(vals) ? u64(vals + 8 + 8 * (st + j)) : 0) : le64(eb, j * stride + valOff);
        out.push({ k: nm, ptr: isPtr(vp) ? vp : 0, type: isPtr(vp) ? typeName(vp) : 'null',
          num: isPtr(vp) ? pyNumber(vp) : null, str: isPtr(vp) && typeName(vp) === 'str' ? pyUnicode(vp, 128) : null });
      }
    }
    return { used: used, entries: out };
  } catch (e) { return null; }
};

globalThis.__bswInline = function (obj, rx, maxN) {
  try {
    var t = typeInfo(obj); if (!t || !isPtr(t.htKeys)) return null;
    var keys = t.htKeys, kh = blob(keys + 0x08, 0x20), vh = blob(obj + t.basicsize, 4);
    if (!kh || !vh) return null;
    var log2i = kh[1], kind = kh[2], nentries = le64(kh, 0x10), cap = vh[0], valid = vh[3];
    if (!valid) return { entries: [] };
    var ea = keys + 0x20 + Math.pow(2, log2i), stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0;
    var lim = Math.min(nentries, cap, maxN || 512), CH = 128, out = [];
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) break;
      for (var j = 0; j < cnt; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = __bswKeyName(kp); if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = u64(obj + t.basicsize + 8 + 8 * (st + j));
        out.push({ k: nm, ptr: isPtr(vp) ? vp : 0, type: isPtr(vp) ? typeName(vp) : 'null',
          num: isPtr(vp) ? pyNumber(vp) : null, str: isPtr(vp) && typeName(vp) === 'str' ? pyUnicode(vp, 128) : null });
      }
    }
    return { entries: out };
  } catch (e) { return null; }
};

// Returns { key: {ptr,type,num,str} } for attrs matching rxStr.
globalThis.__bswObjMap = function (objPtr, rxStr, maxN) {
  try {
    if (!isPtr(objPtr)) return {};
    var rx = rxStr ? new RegExp(rxStr, 'i') : null;
    var t = typeInfo(objPtr); if (!t) return {};
    var r = null;
    if (t.name === 'dict') {
      r = __bswDict(objPtr, rx, maxN || 512);
    } else if (t.flags & 0x10) {
      var d = u64(objPtr - 0x18);
      if (isPtr(d)) r = __bswDict(d, rx, maxN || 512);
      else if ((t.flags & 0x04) && isPtr(t.htKeys)) r = __bswInline(objPtr, rx, maxN || 512);
    } else if (t.dictoffset > 0) {
      var dd = u64(objPtr + t.dictoffset);
      if (isPtr(dd)) r = __bswDict(dd, rx, maxN || 512);
    }
    var m = {};
    if (r && r.entries) for (var i = 0; i < r.entries.length; i++) { var e = r.entries[i]; m[e.k] = e; }
    return m;
  } catch (e) { return {}; }
};

// All keys/values of a plain Python dict (or [] when objPtr is not a dict). For diagnostics.
globalThis.__bswDictEntries = function (dictPtr, rx, maxN) {
  try {
    if (!isPtr(dictPtr) || typeName(dictPtr) !== 'dict') return [];
    var r = __bswDict(dictPtr, rx || null, maxN || 256);
    return r && r.entries ? r.entries : [];
  } catch (e) { return []; }
};

globalThis.__bswSlot = function (objPtr, key) {
  try {
    if (!isPtr(objPtr)) return 0;
    var sl = {}; instanceCollect(objPtr, [key], sl);
    var v = sl[key] ? slotGet(sl[key]) : null;
    return isPtr(v) ? v : 0;
  } catch (e) { return 0; }
};

// Minimal MRO descriptor reader: find a member_descriptor on the object's MRO and read its C field.
// Returns {ptr,num,type,offset,descriptorType,getRva} or null.
globalThis.__bswMroMember = function (objPtr, keyName) {
  try {
    if (!isPtr(objPtr)) return null;
    var t = typeInfo(objPtr); if (!t) return null;
    var mro = u64(t.tp + 0x158); if (!isPtr(mro)) return null;
    var mt = typeName(mro), n = 0, ip = 0;
    if (mt === 'tuple') { n = u64(mro + 0x10) || 0; ip = mro + 0x20; }
    else if (mt === 'list') { n = u64(mro + 0x10) || 0; ip = u64(mro + 0x18); }
    else return null;
    for (var i = 0; i < n && i < 24; i++) {
      var ctp = u64(ip + 8 * i); if (!isPtr(ctp)) continue;
      var d = u64(ctp + 0x108); if (!isPtr(d)) continue;
      var r = __bswDict(d, new RegExp('^' + keyName + '$'), 8); if (!r || !r.entries || !r.entries.length) continue;
      var vp = r.entries[0].ptr; if (!isPtr(vp)) continue;
      var dt = typeName(vp);
      if (dt === 'member_descriptor') {
        var md = u64(vp + 0x28); if (!isPtr(md)) continue;
        var off = s64(md + 0x10), mtype = u32(md + 8);
        if (off !== null && off >= 0 && off <= 0x4000) {
          if (mtype === 6 || mtype === 16) { var pv = u64(objPtr + off); return pv ? { ptr: pv, type: typeName(pv), offset: off, descriptorType: dt } : null; }
          if (mtype === 17 || mtype === 18) return { num: u64(objPtr + off), offset: off, descriptorType: dt };
          if (mtype === 1 || mtype === 2 || mtype === 11 || mtype === 12) return { num: u32(objPtr + off), offset: off, descriptorType: dt };
          if (mtype === 0 || mtype === 9 || mtype === 10) return { num: u16(objPtr + off), offset: off, descriptorType: dt };
          if (mtype === 7 || mtype === 8 || mtype === 14) return { num: u8(objPtr + off), offset: off, descriptorType: dt };
        }
      } else if (dt === 'getset_descriptor') {
        var gs = u64(vp + 0x28); if (!isPtr(gs)) continue;
        var getf = u64(gs + 8);
        return { descriptorType: dt, getRva: (isPtr(getf) && BASE) ? (getf - BASE) : null, offset: null };
      } else if (dt === 'property') {
        var gf = u64(vp + 0x10);
        return { descriptorType: dt, getRva: (isPtr(gf) && BASE) ? (gf - BASE) : null, offset: null };
      }
    }
    return null;
  } catch (e) { return null; }
};

// --- asiocore entity property map reader (same verified chain as KnivesESP tweak.js) -------------------------
//   E+0x20 -> ds -> ds+0x20 -> shared -> shared+0x10 -> P1
//   P1+0x18 -> V (+0x18 slot array 16B, +0x20 end); P1+0x00 -> P2 -> P2+0x20 -> P3 (props_type)
//   P3+0x10 buckets, +0x18 nbuckets, +0x28 count; map node 32B {next, hash, key(PyUnicode*), prop_info*}
//   prop_info: +0x00 slot u32, +0x04 flags u32, +0x30 type_desc (+0x08 declared tag)
//   slot 16B: +0x00 payload, +0x08 tag: 0 int64/bool, 1 IEEE double, 2/5 libc++ std::string*, 3/4 PyObject*/custom
globalThis.__bswPropResolveChain = function (E) {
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
    return { E: E, ds: ds, P1: P1, V: V, arr: arr, slots: slots, P2: P2, P3: P3, vt: vt, count: count, nb: nb, buckets: buckets };
  } catch (e) { return null; }
};

globalThis.__bswUtf8 = function (bytes) {
  try {
    var n = bytes.length, s = '', i = 0;
    while (i < n) {
      var c = bytes[i++];
      if (c < 0x80) { s += String.fromCharCode(c); continue; }
      var c1, c2, c3, cp;
      if (c >= 0xC0 && c < 0xE0 && i < n) {
        c1 = bytes[i++]; cp = ((c & 0x1F) << 6) | (c1 & 0x3F);
      } else if (c >= 0xE0 && c < 0xF0 && i + 1 < n) {
        c1 = bytes[i++]; c2 = bytes[i++]; cp = ((c & 0x0F) << 12) | ((c1 & 0x3F) << 6) | (c2 & 0x3F);
      } else if (c >= 0xF0 && i + 2 < n) {
        c1 = bytes[i++]; c2 = bytes[i++]; c3 = bytes[i++]; cp = ((c & 0x07) << 18) | ((c1 & 0x3F) << 12) | ((c2 & 0x3F) << 6) | (c3 & 0x3F);
        if (cp >= 0x10000 && String.fromCodePoint) { cp -= 0x10000; s += String.fromCharCode(0xD800 | (cp >> 10), 0xDC00 | (cp & 0x3FF)); continue; }
      } else { s += '\uFFFD'; continue; }
      s += String.fromCharCode(cp);
    }
    return s;
  } catch (e) { return ''; }
};

globalThis.__bswPropCppStringAt = function (p) {
  try {
    if (!isPtr(p)) return null;
    var h = blob(p, 0x18); if (!h) return null;
    var flag = h[0x17], data = p, ln;
    if (flag & 0x80) { data = le64(h, 0); ln = le64(h, 8); } else { ln = flag & 0x7F; }
    if (!(ln >= 0) || ln > 512 || !isPtr(data)) return null;
    if (ln === 0) return '';
    var bytes = blob(data, ln); if (!bytes) return null;
    return __bswUtf8(bytes);
  } catch (e) { return null; }
};

globalThis.__bswPropReadSlot = function (chain, ent) {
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
      value = __bswPropCppStringAt(payload);
    } else if (tag === 3 || tag === 4) {
      value = payload;
    }
    return { value: value, tag: tag, declaredTag: ent.tdTag, slot: ent.slot, flags: ent.flags, isPtrValue: (tag === 3 || tag === 4) };
  } catch (e) { return null; }
};

// Scan asiocore properties matching rxStr; returns {ok,hits:[{name, tag, value, ptr, type}]}.
globalThis.__bswPropGet = function (E, rxStr, maxHits) {
  try {
    var rx = (rxStr && rxStr !== '*') ? new RegExp(rxStr, 'i') : null;
    var chain = __bswPropResolveChain(E);
    if (!chain) return { ok: false, why: 'prop chain unresolved', hits: [] };
    var bb = blob(chain.buckets, chain.nb * 8); if (!bb) return { ok: false, why: 'buckets unreadable', hits: [] };
    var limit = maxHits || 24, seen = new Set(), hits = [], nodes = 0;
    for (var bi = 0; bi < chain.nb && hits.length < limit; bi++) {
      var node = le64(bb, bi * 8), guard = 0;
      while (isPtr(node) && !seen.has(node) && guard < 5000 && hits.length < limit) {
        seen.add(node); guard++; nodes++;
        var qw = blob(node, 0x20); if (!qw) break;
        var nxt = le64(qw, 0), key = le64(qw, 0x10), pi = le64(qw, 0x18);
        if (!isPtr(key) || !isPtr(pi)) break;
        var name = __bswKeyName(key);
        if (name !== null && (!rx || rx.test(name))) {
          var piq = blob(pi, 8), td = u64(pi + 0x30), tdTag = null;
          if (isPtr(td)) { var tb = u8(td + 8); if (tb !== null) tdTag = tb; }
          var ent = piq ? { slot: le32(piq, 0), flags: le32(piq, 4), tdTag: tdTag } : null;
          var rd = __bswPropReadSlot(chain, ent);
          var hit = { name: name, declaredTag: tdTag, slot: ent ? ent.slot : null, flags: ent ? ent.flags : null };
          if (rd) {
            hit.tag = rd.tag; hit.value = rd.value;
            if (rd.isPtrValue) { hit.ptr = rd.value; hit.type = isPtr(rd.value) ? objTypeName(rd.value) : ''; }
          }
          hits.push(hit);
        }
        node = nxt;
      }
    }
    return { ok: true, slots: chain.slots, count: chain.count, nodes: nodes, hits: hits };
  } catch (e) { return { ok: false, error: String(e), hits: [] }; }
};

globalThis.__bswPropPtr = function (E, nameRx) {
  try {
    var r = __bswPropGet(E, nameRx, 8);
    if (!r || !r.ok || !r.hits) return 0;
    for (var i = 0; i < r.hits.length; i++) if (isPtr(r.hits[i].ptr)) return r.hits[i].ptr;
    return 0;
  } catch (e) { return 0; }
};

globalThis.__bswPropValue = function (E, nameRx) {
  try {
    var r = __bswPropGet(E, nameRx, 8);
    if (!r || !r.ok || !r.hits || !r.hits.length) return null;
    var h = r.hits[0];
    if (isPtr(h.ptr)) return { name: h.name, value: h.ptr, ptr: h.ptr, type: h.type, tag: h.tag };
    return { name: h.name, value: h.value, type: h.tag === 2 || h.tag === 5 ? 'str' : 'scalar', tag: h.tag };
  } catch (e) { return null; }
};

// --- resolution helpers ------------------------------------------------------------------------------------
globalThis.__bswResolveCombatPlayer = function () {
  try {
    if (typeof py === 'undefined') return 0;
    if (!py.ok && typeof resolvePython === 'function') { try { resolvePython(Date.now()); } catch (e0) {} }
    if (!py.ok || !isPtr(py.genv)) return 0;
    var sl = py.slots && py.slots['combat_player'] ? slotGet(py.slots['combat_player']) : null;
    if (isPtr(sl)) return sl;
    var slots = {}; instanceCollect(py.genv, ['combat_player'], slots);
    var v = slots['combat_player'] ? slotGet(slots['combat_player']) : null;
    return isPtr(v) ? v : 0;
  } catch (e) { return 0; }
};

globalThis.__bswResolveModel = function (cp, now, force) {
  var w = __bsw;
  if (!isPtr(cp)) return 0;
  if (!force && isPtr(w.model) && (now - w.modelAt) < w.indexTtlMs) return w.model;
  w.modelAt = now;
  var p = __bswSlot(cp, 'model');
  if (!isPtr(p)) { var m = __bswObjMap(cp, '^model$', 16384); if (m.model && isPtr(m.model.ptr)) p = m.model.ptr; }
  if (!isPtr(p)) { var md = __bswMroMember(cp, 'model'); if (md && isPtr(md.ptr)) p = md.ptr; }
  if (!isPtr(p)) p = __bswPropPtr(cp, '^model$');
  w.model = isPtr(p) ? p : 0;
  return w.model;
};

globalThis.__bswReadGuid = function (cp) {
  try {
    var w = __bsw;
    // 1) combat_player instance dict
    var m = __bswObjMap(cp, '^(cur_weapon_guid|current_weapon_guid|weapon_guid)$', 16384);
    var e = m.cur_weapon_guid || m.current_weapon_guid || m.weapon_guid;
    if (e && e.type !== 'null') return { key: 'instance.' + e.k, value: e.num !== null ? e.num : e.str, type: e.type };
    // 2) combat_player MRO member descriptor
    var cd = __bswMroMember(cp, 'cur_weapon_guid');
    if (cd && cd.num !== undefined) return { key: 'member.cur_weapon_guid', value: cd.num, type: 'member' };
    if (cd && cd.ptr) { var pn = pyNumber(cd.ptr); if (pn !== null) return { key: 'member.cur_weapon_guid', value: pn, type: 'member' }; }
    // 3) model attributes (device-verified managed dict: _current_weapon_guid; also current_weapon_guid in AI code)
    var model = __bswResolveModel(cp, Date.now(), false);
    if (isPtr(model)) {
      var mm = __bswObjMap(model, '^(_current_weapon_guid|current_weapon_guid|cur_weapon_guid|weapon_guid)$', 8192);
      var me = mm._current_weapon_guid || mm.current_weapon_guid || mm.cur_weapon_guid || mm.weapon_guid;
      if (me && me.type !== 'null' && (me.str || me.num !== null)) return { key: 'model.' + me.k, value: me.num !== null ? me.num : me.str, type: me.type };
      var md = __bswMroMember(model, 'current_weapon_guid');
      if (md && md.ptr) { var pn2 = pyNumber(md.ptr); if (pn2 !== null) return { key: 'model.member.current_weapon_guid', value: pn2, type: 'member' }; }
      if (md && md.num !== undefined) return { key: 'model.member.current_weapon_guid', value: md.num, type: 'member' };
      var mp = __bswPropValue(model, '^(_current_weapon_guid|current_weapon_guid|cur_weapon_guid)$');
      if (mp && mp.value !== null && mp.value !== undefined) return { key: 'model.prop.' + mp.name, value: mp.value, type: 'prop' };
    }
    // 4) asiocore property on combat_player (device-verified: prop cur_weapon_guid = "azfoAkIaqQ+IDI7e")
    var pr = __bswPropGet(cp, '^(cur_weapon_guid|current_weapon_guid|weapon_guid|last_gun_guid)$', 8);
    if (pr && pr.ok && pr.hits && pr.hits.length) {
      var best = null, fallback = null;
      for (var i = 0; i < pr.hits.length; i++) {
        var h = pr.hits[i];
        if (!(h.name === 'cur_weapon_guid' || h.name === 'current_weapon_guid' || h.name === 'weapon_guid')) { fallback = h; continue; }
        if (h.value !== null && h.value !== undefined && h.value !== '') { best = h; break; }
      }
      var pick = best || fallback;
      if (pick && pick.value !== null && pick.value !== undefined) return { key: 'prop.' + pick.name, value: pick.value, type: 'prop', tag: pick.tag };
    }
    return null;
  } catch (e) { return null; }
};

globalThis.__bswResolveEquipMgr = function (cp, now, force) {
  var w = __bsw;
  if (!isPtr(cp)) return 0;
  if (!force && isPtr(w.equipMgr) && w.cp === cp && (now - w.equipMgrAt) < w.indexTtlMs) return w.equipMgr;
  w.cp = cp; w.equipMgrAt = now; w.equipDict = 0;
  var p = 0, src = '';
  var m = __bswObjMap(cp, '^equip_mgr$', 16384);
  if (m.equip_mgr && isPtr(m.equip_mgr.ptr)) { p = m.equip_mgr.ptr; src = 'instance'; }
  if (!isPtr(p)) { var md = __bswMroMember(cp, 'equip_mgr'); if (md && isPtr(md.ptr)) { p = md.ptr; src = 'member_descriptor'; } }
  if (!isPtr(p)) { var pp = __bswPropValue(cp, '^equip_mgr$'); if (pp && isPtr(pp.ptr)) { p = pp.ptr; src = 'prop.' + pp.name; } }
  w.equipMgr = isPtr(p) ? p : 0;
  w.debug.equipMgrSource = src;
  if (!w.equipMgr) w.lastError = 'equip_mgr not reachable (instance dict / member descriptor / prop)';
  return w.equipMgr;
};

// Candidate dicts that may hold guid -> equip (equip_mgr.equip_dict attr / member / embedded pointer).
globalThis.__bswEquipDictCandidates = function (now, force) {
  var w = __bsw;
  if (!isPtr(w.equipMgr)) return [];
  if (!force && w.equipDictCandidates && (now - w.equipDictAt) < w.indexTtlMs) return w.equipDictCandidates;
  w.equipDictAt = now;
  var out = [], seen = new Set(), mgr = w.equipMgr;
  function add(p, src) { if (isPtr(p) && typeName(p) === 'dict' && !seen.has(p)) { seen.add(p); out.push({ ptr: p, src: src }); } }
  var m = __bswObjMap(mgr, '^equip_dict$', 256);
  if (m.equip_dict && isPtr(m.equip_dict.ptr)) add(m.equip_dict.ptr, 'instance.equip_dict');
  var md = __bswMroMember(mgr, 'equip_dict');
  if (md && isPtr(md.ptr)) add(md.ptr, 'member.equip_dict');
  if (md && md.getRva !== undefined && md.getRva !== null) w.debug.equipDictDescriptor = md;
  // Embedded pointer scan for Cython/C struct fields holding the dict.
  for (var off = 0; off <= 0x200; off += 8) {
    var q = u64(mgr + off); if (!isPtr(q) || typeName(q) !== 'dict') continue;
    var r = __bswDict(q, null, 8);
    if (r && r.entries && r.entries.length) add(q, 'embedded+0x' + off.toString(16));
  }
  w.equipDictCandidates = out;
  w.equipDict = out.length ? out[0].ptr : 0;
  if (!out.length) w.lastError = 'equip_dict not reachable from equip_mgr';
  return out;
};

// Scan first maxOff bytes of a C/Python object for pointers to Python dicts matching rx.
globalThis.__bswEmbeddedDicts = function (objPtr, rx, maxN, maxOff) {
  var out = [], seen = new Set();
  try {
    if (!isPtr(objPtr)) return out;
    var lim = maxOff || 0x200;
    for (var off = 0; off <= lim; off += 8) {
      var q = u64(objPtr + off); if (!isPtr(q) || seen.has(q)) continue;
      if (typeName(q) !== 'dict') continue;
      seen.add(q);
      var r = __bswDict(q, rx || null, maxN || 512);
      if (r && r.entries && r.entries.length) out.push({ off: off, ptr: q, entries: r.entries });
      if (out.length >= 6) break;
    }
  } catch (e) {}
  return out;
};

// Read equip_proto (and item proto/name) from a CEquipment or WeaponInfo object.
globalThis.__bswEquipProto = function (equipPtr, depth) {
  try {
    if (!isPtr(equipPtr)) return { epPtr: 0, epType: '', proto: {}, attrs: {}, weaponName: '', itemId: null, modelId: null, source: '' };
    var a = __bswObjMap(equipPtr, '^(equip_proto|proto|weapon_guid|guid|item_id|equip_id|ammo|ammo_extra|max_ammo|skin_id|is_tmp_equip|weapon)$', 256);
    var ep = a.equip_proto && isPtr(a.equip_proto.ptr) ? a.equip_proto.ptr : 0;
    var epSrc = ep ? 'instance.equip_proto' : '';
    if (!isPtr(ep)) { var md = __bswMroMember(equipPtr, 'equip_proto'); if (md && isPtr(md.ptr)) { ep = md.ptr; epSrc = 'member.equip_proto'; } }
    var rx = /^(bullet_speed|original_shoot_speed|air_damping|gravity|shoot_speed|shoot_speed_semi_auto|capacity|gun_type|model_id|item_id|sight_graph|id|bullet_speed_parts|default_shoot_mode)$/;
    var proto = {};
    // If the object itself is (or contains) a dict with bullet_speed (unlikely but cheap): check embedded pointers.
    if (!isPtr(ep)) {
      var emb = __bswEmbeddedDicts(equipPtr, rx, 512, 0x200);
      if (emb.length) { ep = emb[0].ptr; epSrc = 'embedded+0x' + emb[0].off.toString(16); }
    }
    var epType = isPtr(ep) ? typeName(ep) : '';
    if (isPtr(ep)) {
      var r = null;
      if (epType === 'dict') r = __bswDict(ep, rx, 512);
      else {
        var om = __bswObjMap(ep, rx.source, 256), re = [];
        for (var k in om) if (om[k] && om[k].type !== 'null') re.push(om[k]);
        if (re.length) r = { entries: re };
        else {
          var emb2 = __bswEmbeddedDicts(ep, rx, 512, 0x100);
          if (emb2.length) r = { entries: emb2[0].entries };
        }
      }
      if (r && r.entries) for (var i = 0; i < r.entries.length; i++) {
        var e = r.entries[i];
        proto[e.k] = e.type === 'str' ? e.str : (e.num !== null ? e.num : null);
      }
    }
    // item proto / display name
    var name = '', itemProto = {};
    var protoItem = a.proto && isPtr(a.proto.ptr) ? a.proto.ptr : 0;
    if (!isPtr(protoItem)) {
      // Cython getset descriptors are not readable externally; look for an embedded item-proto dict.
      var embItem = __bswEmbeddedDicts(equipPtr, '^(name|short_desc|equip_id|item_id)$', 64, 0x200);
      for (var ei = 0; ei < embItem.length; ei++) {
        var hasName = false;
        for (var ej = 0; ej < embItem[ei].entries.length; ej++) if (embItem[ei].entries[ej].k === 'name' || embItem[ei].entries[ej].k === 'short_desc') { hasName = true; break; }
        if (hasName) { protoItem = embItem[ei].ptr; break; }
      }
    }
    if (isPtr(protoItem)) {
      var nrx = /^(name|short_desc|gun_type|item_id|equip_id|type)$/;
      var pn = null;
      if (typeName(protoItem) === 'dict') pn = __bswDict(protoItem, nrx, 256);
      else {
        var pom = __bswObjMap(protoItem, nrx.source, 64), arr = [];
        for (var k2 in pom) arr.push(pom[k2]);
        if (arr.length) pn = { entries: arr };
        else { var emb3 = __bswEmbeddedDicts(protoItem, nrx, 64, 0x100); if (emb3.length) pn = { entries: emb3[0].entries }; }
      }
      if (pn && pn.entries) for (var j = 0; j < pn.entries.length; j++) {
        var pe = pn.entries[j];
        itemProto[pe.k] = pe.type === 'str' ? pe.str : (pe.num !== null ? pe.num : null);
        if (pe.k === 'name' && pe.str) name = pe.str;
      }
      if (!name && itemProto.short_desc) name = String(itemProto.short_desc);
    }
    var itemId = a.item_id && a.item_id.num !== null ? a.item_id.num : (proto.item_id !== undefined ? proto.item_id : (itemProto.item_id !== undefined ? itemProto.item_id : null));
    var equipId = a.equip_id && a.equip_id.num !== null ? a.equip_id.num : (proto.equip_id !== undefined ? proto.equip_id : (itemProto.equip_id !== undefined ? itemProto.equip_id : null));
    var modelId = proto.model_id !== undefined ? proto.model_id : (itemProto.model_id !== undefined ? itemProto.model_id : null);
    return { epPtr: isPtr(ep) ? ep : 0, epType: epType, epSource: epSrc, proto: proto, attrs: a, weaponName: name, itemProto: itemProto, itemId: itemId, equipId: equipId, modelId: modelId };
  } catch (e) { return { epPtr: 0, epType: '', epSource: '', proto: {}, attrs: {}, weaponName: '', itemProto: {}, itemId: null, equipId: null, modelId: null, error: String(e) }; }
};

// --- static fallback table (base weapons; generated from tools/weapon_bullet_speed_table.json) --------------
globalThis.__bswTableLookup = function (itemId, name, modelId, equipId) {
  try {
    var T = globalThis.__bswWeaponTable;
    if (!T || !T.rows) return null;
    if (!T._byItem || !T._byName || !T._byEquip) {
      T._byItem = {}; T._byName = {}; T._byEquip = {};
      for (var i = 0; i < T.rows.length; i++) {
        var r = T.rows[i]; // [item_id, name, bullet, orig, gravity, damping, shoot, capacity, gunType, modelId, equipId]
        if (r[0] !== null && r[0] !== undefined) T._byItem[String(r[0])] = r;
        if (r[1]) T._byName[String(r[1]).toLowerCase()] = r;
        if (r[10] !== null && r[10] !== undefined) T._byEquip[String(r[10])] = r;
      }
    }
    var row = null;
    if (itemId !== null && itemId !== undefined && T._byItem[String(itemId)]) row = T._byItem[String(itemId)];
    if (!row && equipId !== null && equipId !== undefined && T._byEquip[String(equipId)]) row = T._byEquip[String(equipId)];
    if (!row && name) { var key = String(name).toLowerCase().replace(/^\s+|\s+$/g, ''); if (T._byName[key]) row = T._byName[key]; }
    if (!row && modelId !== null && modelId !== undefined) {
      for (var k in T._byItem) { if (T._byItem[k][9] === modelId) { row = T._byItem[k]; break; } }
    }
    if (!row) return null;
    return { itemId: row[0], weaponName: row[1], bullet_speed: row[2], original_shoot_speed: row[3], gravity: row[4], air_damping: row[5],
      shoot_speed: row[6], capacity: row[7], gun_type: row[8], model_id: row[9], equip_id: row[10] };
  } catch (e) { return null; }
};

// --- weapon / equip resolution ----------------------------------------------------------------------------
// Inspect model.weapon_dict and model.cur_weapon_info (device-verified accessible as managed-dict attrs).
globalThis.__bswModelWeapon = function (cp, guidKey, now) {
  var out = { model: 0, modelKeys: {}, weaponDict: 0, weaponDictEntries: 0, weaponDictEntry: 0, curWeaponInfo: 0, curInfoProto: null, info: null, source: '' };
  try {
    var model = __bswResolveModel(cp, now, false);
    out.model = model;
    if (!isPtr(model)) return out;
    var mk = __bswObjMap(model, '^(weapon_dict|cur_weapon_info|_current_weapon_guid|current_weapon_guid|cur_weapon_guid)$', 8192);
    out.modelKeys = mk;
    var ci = mk.cur_weapon_info && isPtr(mk.cur_weapon_info.ptr) ? mk.cur_weapon_info.ptr : 0;
    out.curWeaponInfo = ci;
    function infoGuidMatches(ptr, info) {
      try {
        if (!guidKey) return true;
        var a = __bswObjMap(ptr, '^(weapon_guid|guid)$', 64);
        var g = a.weapon_guid || a.guid;
        if (g && g.type !== 'null') {
          var gv = g.num !== null ? g.num : g.str;
          if (gv !== null && gv !== undefined && String(gv) !== '') return String(gv) === guidKey;
        }
      } catch (e) {}
      return null; // unknown
    }
    // weapon_dict: guid -> WeaponInfo (keys are guid strings; check exact key first when guid is known)
    var wd = mk.weapon_dict && isPtr(mk.weapon_dict.ptr) ? mk.weapon_dict.ptr : 0;
    out.weaponDict = wd;
    var candidate = 0, dictEnts = [];
    if (isPtr(wd) && typeName(wd) === 'dict') {
      dictEnts = __bswDictEntries(wd, null, 256);
      out.weaponDictEntries = dictEnts.length;
      for (var i = 0; i < dictEnts.length; i++) {
        var e = dictEnts[i];
        if (guidKey && e.k === guidKey) { candidate = e.ptr; break; }
        if (!candidate && isPtr(e.ptr)) {
          var mm2 = infoGuidMatches(e.ptr, null);
          if (mm2 === true) candidate = e.ptr;
        }
      }
      if (!candidate && (!guidKey || dictEnts.length === 1) && dictEnts.length >= 1 && isPtr(dictEnts[0].ptr)) candidate = dictEnts[0].ptr;
    }
    // When guid is known, the guid-keyed weapon_dict entry is authoritative (cur_weapon_info may lag during a switch).
    if (guidKey && isPtr(candidate)) {
      out.weaponDictEntry = candidate;
      var p2 = __bswEquipProto(candidate);
      if (p2 && p2.proto && typeof p2.proto.bullet_speed === 'number') { out.info = p2; out.source = 'model.weapon_dict[' + guidKey + ']'; return out; }
    }
    // cur_weapon_info (device: WeaponInfo@... directly available); skip only when its weapon_guid is readable and mismatches.
    if (isPtr(ci)) {
      var cm = infoGuidMatches(ci, null);
      if (cm !== false) {
        var p1 = __bswEquipProto(ci);
        out.curInfoProto = p1;
        if (p1 && p1.proto && typeof p1.proto.bullet_speed === 'number') { out.info = p1; out.source = 'model.cur_weapon_info'; return out; }
      }
    }
    // No guid (or guid-keyed lookup failed): try remaining weapon_dict candidates.
    if (!guidKey && isPtr(candidate)) {
      out.weaponDictEntry = candidate;
      var p3 = __bswEquipProto(candidate);
      if (p3 && p3.proto && typeof p3.proto.bullet_speed === 'number') { out.info = p3; out.source = 'model.weapon_dict[first]'; return out; }
    }
    if (isPtr(candidate)) {
      var p4 = __bswEquipProto(candidate);
      if (p4 && p4.proto && typeof p4.proto.bullet_speed === 'number') { out.info = p4; out.source = 'model.weapon_dict[' + (guidKey || '?') + ']'; return out; }
    }
    if (!guidKey) {
      for (var di = 0; di < dictEnts.length; di++) {
        if (!isPtr(dictEnts[di].ptr)) continue;
        var p5 = __bswEquipProto(dictEnts[di].ptr);
        if (p5 && p5.proto && typeof p5.proto.bullet_speed === 'number') {
          out.weaponDictEntry = dictEnts[di].ptr;
          out.info = p5; out.source = 'model.weapon_dict[' + dictEnts[di].k + ']'; return out;
        }
      }
    }
    return out;
  } catch (e) { out.error = String(e); return out; }
};

globalThis.__bswEquipMgrWeapon = function (cp, guidKey, now, force) {
  var out = { equipMgr: 0, candidates: [], info: null, source: '', tried: [] };
  try {
    var em = __bswResolveEquipMgr(cp, now, force);
    out.equipMgr = em;
    if (!isPtr(em)) return out;
    var cands = __bswEquipDictCandidates(now, force);
    out.candidates = cands;
    for (var ci = 0; ci < cands.length && !out.info; ci++) {
      var ents = __bswDictEntries(cands[ci].ptr, null, 512);
      out.tried.push({ src: cands[ci].src, n: ents.length });
      var fallback = 0, fallbackCount = 0;
      for (var i = 0; i < ents.length; i++) {
        var e = ents[i]; if (!isPtr(e.ptr)) continue;
        var matched = false;
        if (guidKey && e.k === guidKey) matched = true;
        else {
          var a = __bswObjMap(e.ptr, '^(guid|weapon_guid)$', 64);
          var g = a.guid || a.weapon_guid;
          if (g && g.type !== 'null') { var gv = g.num !== null ? g.num : g.str; if (gv !== null && gv !== undefined && String(gv) === guidKey) matched = true; }
        }
        if (matched) {
          var p = __bswEquipProto(e.ptr);
          if (p && p.proto && typeof p.proto.bullet_speed === 'number') { out.info = p; out.source = 'equip_mgr.' + cands[ci].src + '[' + e.k + ']'; return out; }
          out.tried.push({ matchedPtr: '0x' + e.ptr.toString(16), protoKeys: p ? Object.keys(p.proto || {}).length : 0, epType: p ? p.epType : '' });
        } else if (isPtr(e.ptr)) {
          // Keep one gun-like fallback only when guid is unavailable.
          if (!guidKey) {
            var p3 = __bswEquipProto(e.ptr);
            if (p3 && p3.proto && typeof p3.proto.bullet_speed === 'number' && p3.proto.gun_type !== undefined && p3.proto.gun_type !== 0) { fallbackCount++; if (!fallback) fallback = e.ptr; }
          }
        }
      }
      if (!guidKey && fallback && fallbackCount === 1) {
        var pf = __bswEquipProto(fallback);
        if (pf && pf.proto && typeof pf.proto.bullet_speed === 'number') { out.info = pf; out.source = 'equip_mgr.' + cands[ci].src + '[single-gun]'; return out; }
      }
    }
    return out;
  } catch (e) { out.error = String(e); return out; }
};

globalThis.__bsBulletSpeedInfo = function () {
  var w = __bsw;
  try {
    var now = Date.now();
    var cp = __bswResolveCombatPlayer();
    w.lastScan = now;
    if (!isPtr(cp)) { w.lastError = 'combat_player not reachable (py.ok=' + (typeof py !== 'undefined' && py.ok) + ')'; return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError }; }
    var g = __bswReadGuid(cp);
    var guidKey = g && g.value !== null && g.value !== undefined ? String(g.value) : '';
    if (w.cache && w.cache.guid === guidKey && w.cache.at && (now - w.cache.at) < w.ttlMs && w.cache.info) return w.cache.info;
    w.debug = { cp: '0x' + cp.toString(16), guid: guidKey, guidSource: g ? g.key : null, paths: [] };

    var found = null, path = '', srcDetail = '', weaponNameFallback = '', sourceInfo = null;
    // Path M: model.cur_weapon_info / model.weapon_dict
    var mw = __bswModelWeapon(cp, guidKey, now);
    w.debug.model = mw.model ? '0x' + mw.model.toString(16) : '0';
    w.debug.modelKeys = Object.keys(mw.modelKeys || {});
    w.debug.weaponDict = mw.weaponDict ? '0x' + mw.weaponDict.toString(16) : '0';
    w.debug.weaponDictEntries = mw.weaponDictEntries;
    w.debug.modelPath = { source: mw.source, error: mw.error || '' };
    w.debug.paths.push('model');
    if (mw.info) { found = mw.info; path = mw.source; }
    // Path E: combat_player.prop.equip_mgr -> equip_dict
    if (!found) {
      var ew = __bswEquipMgrWeapon(cp, guidKey, now, false);
      w.debug.equipMgr = ew.equipMgr ? '0x' + ew.equipMgr.toString(16) : '0';
      w.debug.equipMgrSource = w.debug.equipMgrSource || '';
      w.debug.equipDictCandidates = (ew.candidates || []).map(function (c) { return { ptr: '0x' + c.ptr.toString(16), src: c.src }; });
      w.debug.equipPath = { source: ew.source, tried: ew.tried, error: ew.error || '' };
      w.debug.paths.push('equip_mgr');
      if (ew.info) { found = ew.info; path = ew.source; }
      else if (mw.curInfoProto) sourceInfo = mw.curInfoProto;
    }
    if (!found && mw.curInfoProto) sourceInfo = mw.curInfoProto;
    var proto = {}, attrs = {}, weaponName = '', itemId = null, equipId = null, modelId = null, epType = '', epPtr = 0;
    if (found) {
      proto = found.proto || {}; attrs = found.attrs || {}; weaponName = found.weaponName || '';
      itemId = found.itemId !== undefined ? found.itemId : null; equipId = found.equipId !== undefined ? found.equipId : null; modelId = found.modelId !== undefined ? found.modelId : null;
      epType = found.epType || ''; epPtr = found.epPtr || 0;
    } else if (sourceInfo) {
      proto = sourceInfo.proto || {}; attrs = sourceInfo.attrs || {}; weaponName = sourceInfo.weaponName || '';
      itemId = sourceInfo.itemId !== undefined ? sourceInfo.itemId : null; equipId = sourceInfo.equipId !== undefined ? sourceInfo.equipId : null; modelId = sourceInfo.modelId !== undefined ? sourceInfo.modelId : null;
      epType = sourceInfo.epType || ''; epPtr = sourceInfo.epPtr || 0;
    }
    var field = w.speedField === 'original_shoot_speed' ? 'original_shoot_speed' : 'bullet_speed';
    var speed = proto[field];
    if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) {
      var other = field === 'bullet_speed' ? 'original_shoot_speed' : 'bullet_speed';
      if (typeof proto[other] === 'number' && isFinite(proto[other]) && proto[other] > 0) { field = other; speed = proto[other]; }
    }
    var source = 'equip_proto.' + field, usedTable = null;
    // Path T: static table fallback by item_id / name / model_id
    if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) {
      var tr = __bswTableLookup(itemId, weaponName, modelId, equipId);
      if (tr) {
        usedTable = tr;
        if (!weaponName) weaponName = tr.weaponName || '';
        field = w.speedField === 'original_shoot_speed' ? 'original_shoot_speed' : 'bullet_speed';
        speed = tr[field];
        if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) { field = field === 'bullet_speed' ? 'original_shoot_speed' : 'bullet_speed'; speed = tr[field]; }
        source = 'table.' + field;
        path = 'table';
        w.debug.paths.push('table');
      }
    }
    // Enrich display name from the static table when the item proto / name was not readable.
    if (!weaponName) {
      var nmr = __bswTableLookup(itemId, '', modelId, equipId);
      if (nmr && nmr.weaponName) weaponName = nmr.weaponName;
    }
    if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) {
      w.lastError = 'bullet_speed not readable (guid=' + (guidKey || '?') + ', paths=' + w.debug.paths.join('+') + ', protoKeys=' + Object.keys(proto).length + ', modelPath=' + JSON.stringify(w.debug.modelPath) + ')';
      return { ok: false, weaponId: itemId !== null ? String(itemId) : '', weaponName: weaponName || '', bulletSpeed: null, source: 'unavailable', error: w.lastError, guid: guidKey, guidSource: g ? g.key : null, debug: w.debug };
    }
    var srcProto = usedTable || proto;
    var effItemId = itemId !== null ? itemId : (usedTable && usedTable.itemId !== null && usedTable.itemId !== undefined ? usedTable.itemId : null);
    var info = {
      ok: true,
      weaponId: effItemId !== null ? String(effItemId) : (modelId !== null ? String(modelId) : ''),
      weaponName: weaponName || '',
      bulletSpeed: speed,
      source: source,
      field: field,
      bulletSpeedField: srcProto.bullet_speed,
      originalShootSpeed: srcProto.original_shoot_speed,
      gravity: srcProto.gravity,
      airDamping: srcProto.air_damping,
      shootSpeed: srcProto.shoot_speed,
      capacity: srcProto.capacity,
      gunType: srcProto.gun_type,
      modelId: modelId !== null ? modelId : (srcProto.model_id !== undefined ? srcProto.model_id : null),
      sightGraph: srcProto.sight_graph,
      guid: guidKey || '',
      itemId: itemId,
      equipPtr: epPtr ? '0x' + epPtr.toString(16) : '0',
      protoType: epType,
      sourcePath: path,
      itemProto: usedTable ? { name: usedTable.weaponName, table: true } : undefined,
      // keep the raw proto keys compact but only numeric/string fields of interest are above
      protoKeys: Object.keys(proto).length
    };
    w.cache = { guid: guidKey, at: now, info: info };
    w.lastError = '';
    return info;
  } catch (e) {
    w.lastError = String(e);
    return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError, debug: w.debug };
  }
};

// Task-spec shape: { weaponId, weaponName, bulletSpeed, source } (+ diagnostic extras).
globalThis.autoAimWeaponBulletSpeedInfo = function () {
  var r = __bsBulletSpeedInfo();
  if (!r || !r.ok) return { weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: r && r.error };
  return { weaponId: r.weaponId, weaponName: r.weaponName, bulletSpeed: r.bulletSpeed, source: r.source,
    field: r.field, originalShootSpeed: r.originalShootSpeed, gravity: r.gravity, airDamping: r.airDamping,
    shootSpeed: r.shootSpeed, capacity: r.capacity, gunType: r.gunType, modelId: r.modelId, guid: r.guid, itemId: r.itemId, sourcePath: r.sourcePath };
};

// Adapter for AutoAim's autoAimWeaponBulletSpeed(rec) hook (KnivesESP v1.1.20): expects {speed, source, weapon, weaponId}.
// Returns null when unavailable so AutoAim falls back to its cfg pref / own provider.
globalThis.autoAimWeaponBulletSpeedProvider = function (rec) {
  var r = __bsBulletSpeedInfo();
  if (!r || !r.ok || !(typeof r.bulletSpeed === 'number' && isFinite(r.bulletSpeed) && r.bulletSpeed >= 50 && r.bulletSpeed <= 3000)) return null;
  return { speed: r.bulletSpeed, source: r.source, weapon: r.weaponName || '', weaponId: r.weaponId || '',
    field: r.field, originalShootSpeed: r.originalShootSpeed, gravity: r.gravity, airDamping: r.airDamping,
    shootSpeed: r.shootSpeed, capacity: r.capacity, gunType: r.gunType, guid: r.guid, itemId: r.itemId, sourcePath: r.sourcePath };
};

globalThis.__bsInstallProvider = function () {
  try {
    var r = __bsBulletSpeedInfo();
    return { installed: true, ok: !!(r && r.ok), info: r };
  } catch (e) { return { installed: false, error: String(e) }; }
};

globalThis.__bsUninstallProvider = function () {
  try { delete globalThis.autoAimWeaponBulletSpeedProvider; } catch (e) { globalThis.autoAimWeaponBulletSpeedProvider = null; }
  return { installed: false };
};

globalThis.__bsSetSpeedField = function (field) {
  __bsw.speedField = field === 'original_shoot_speed' ? 'original_shoot_speed' : 'bullet_speed';
  __bsw.cache = { guid: '', at: 0, info: null };
  return { speedField: __bsw.speedField };
};

globalThis.__bsSetTtl = function (ms) {
  __bsw.ttlMs = Math.max(50, Math.min(5000, Number(ms) || 500));
  __bsw.indexTtlMs = Math.max(250, Math.min(10000, __bsw.ttlMs * 4));
  return { ttlMs: __bsw.ttlMs, indexTtlMs: __bsw.indexTtlMs };
};

// Diagnostics: everything the helper tried, without relying on the large probe file.
globalThis.__bsWeaponDebug = function () {
  var now = Date.now();
  var cp = __bswResolveCombatPlayer();
  var out = { ok: !!isPtr(cp), cp: cp ? '0x' + cp.toString(16) : '0', cpType: cp ? typeName(cp) : '', at: now };
  if (!isPtr(cp)) return out;
  try {
    out.cpAttrs = __bswObjMap(cp, 'weapon|equip|gun|ammo|bullet|cur_|current|model|item|shoot|fire|hand|arm|durab', 16384);
    out.cpProps = __bswPropGet(cp, 'weapon|equip|gun|ammo|bullet|cur_|current|item|shoot|fire|hand|arm|durab|guid', 64);
    var model = __bswResolveModel(cp, now, true);
    out.model = model ? '0x' + model.toString(16) : '0';
    if (isPtr(model)) {
      out.modelType = typeName(model);
      out.modelAttrs = __bswObjMap(model, 'weapon|equip|gun|ammo|bullet|cur_|current|model|item|shoot|fire|hand|arm|durab', 8192);
      var mw = __bswModelWeapon(cp, '', now);
      out.modelWeapon = { source: mw.source, weaponDictEntries: mw.weaponDictEntries, curWeaponInfo: mw.curWeaponInfo ? '0x' + mw.curWeaponInfo.toString(16) : '0', curInfoProtoKeys: mw.curInfoProto ? Object.keys(mw.curInfoProto.proto || {}) : [], curInfoEpType: mw.curInfoProto ? mw.curInfoProto.epType : '', curInfoAttrs: mw.curInfoProto ? Object.keys(mw.curInfoProto.attrs || {}) : [] };
    }
    var em = __bswResolveEquipMgr(cp, now, true);
    out.equipMgr = em ? '0x' + em.toString(16) : '0';
    out.equipMgrSource = __bsw.debug.equipMgrSource || '';
    if (isPtr(em)) {
      out.equipMgrAttrs = __bswObjMap(em, 'equip|dict|data|weapon|item', 512);
      out.equipMgrEmbedded = __bswEmbeddedDicts(em, null, 16, 0x200).map(function (d) { return { off: '0x' + d.off.toString(16), ptr: '0x' + d.ptr.toString(16), n: d.entries.length, keys: d.entries.slice(0, 6).map(function (e) { return e.k; }) }; });
      var cands = __bswEquipDictCandidates(now, true);
      out.equipDictCandidates = cands.map(function (c) { return { src: c.src, ptr: '0x' + c.ptr.toString(16), n: __bswDictEntries(c.ptr, null, 64).length }; });
    }
    var info = __bsBulletSpeedInfo();
    out.info = info;
    out.lastError = __bsw.lastError;
    return out;
  } catch (e) { out.error = String(e); return out; }
};

// --- embedded static base-weapon table (generated from tools/weapon_bullet_speed_table.json) ---
// [item_id, name, bullet_speed, original_shoot_speed, gravity, air_damping, shoot_speed, capacity, gun_type, model_id, equip_id]
globalThis.__bswWeaponTable = {"rows":[[62103,"40350 (Season 11 Cyberpunk Dyed Weapon MK5)",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[62118,"40350 (Season 11 Cyberpunk Dyed Weapon P90)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[62108,"40350 (Season 11 Cyberpunk Dyed Weapon SVD)",1200.0,800.0,4.0,0.0,0.1,10,1,13011,45],[62113,"40350(Season 11 Cyberpunk Dyed Weapon Type 81)",850.0,600.0,12.0,0.0,0.135,30,1,11038,12],[68500,"40350(Season 11 Cyberpunk Dyed Weapon Type 81)Enjoy Edition",400.0,300.0,12.0,0.0,0.055,40,8,11048,39],[68502,"40350(Season 11 Cyberpunk Dyed Weapon Type 81)Flagship Edition",400.0,300.0,12.0,0.0,0.055,40,8,11048,39],[4016,"81 Assault Rifle",715.0,600.0,12.0,0.0,0.1,30,1,8805,4016],[81,"ADS Amphibious Rifle",550.0,500.0,12.0,0.0015,0.1,30,1,11035,81],[231,"AEK-97 Rifle",870.0,500.0,12.0,0.0,0.083,30,1,11073,231],[9231,"AEK97 Rifle - Early Test Version",870.0,500.0,12.0,0.0,0.083,30,1,11073,9231],[1,"AK-47",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[198,"AK-47",715.0,600.0,12.0,0.0,0.1,30,1,11001,198],[99001,"AK-47 Rifle - Early Test Version",870.0,600.0,12.0,0.0,0.094,30,1,11001,9005],[30,"AK14",750.0,600.0,12.0,0.0,0.094,30,1,11055,92],[8125,"AK14",750.0,600.0,12.0,0.0,0.1,30,1,11055,8125],[99030,"AK14 Rifle - Early Test Version",750.0,600.0,12.0,0.0,0.094,30,1,11055,9001],[27,"AKAlpha",760.0,500.0,12.0,0.0,0.094,30,1,1103,17],[204,"AKAlpha",760.0,500.0,12.0,0.0,0.1,30,1,1103,204],[99027,"AKAlpha Rifle - Early Test Version",760.0,500.0,12.0,0.0,0.094,30,1,1103,9017],[22186,"An anti-battleship bazooka weapon.",715.0,600.0,12.0,0.0,0.1,1,16,1309,9091],[183,"Anti-aircraft Machine Gun",200.0,500.0,12.0,0.0,0.5,50,3,51001,180],[184,"Anti-tank Cannon",1400.0,600.0,12.0,0.0,0.1,1,null,51002,184],[82,"APS Amphibious Rifle",450.0,500.0,12.0,0.0015,0.1,15,1,11036,82],[8060,"APS Amphibious Rifle",450.0,500.0,12.0,0.0015,0.1,30,1,11036,8060],[62296,"AR-18 Frog Adventures",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[62297,"AR-18 Frog Adventures(1 Day)",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[62298,"AR-18 Frog Adventures(3 Days)",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[62300,"AR-18 Frog Adventures(30 Days)",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[62299,"AR-18 Frog Adventures(7 Days)",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[25,"AR18 Rifle",880.0,500.0,12.0,0.0,0.092,30,1,10062,13],[99025,"AR18 Rifle - Early Test Version",880.0,500.0,12.0,0.0,0.092,30,1,10062,9013],[6,"AUG",715.0,500.0,12.0,0.0,0.073,42,1,11006,9],[8058,"AUG Rifle",715.0,500.0,12.0,0.0,0.086,42,1,11006,8058],[333000037,"AUG Rifle",715.0,500.0,12.0,0.0,0.075,42,1,11006,353000037],[181,"AUG rifle 10x",715.0,500.0,12.0,0.0,0.086,42,1,11006,116],[182,"AUG rifle 9x",715.0,500.0,12.0,0.0,0.086,42,1,11006,117],[42,"AWM",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[199,"AWM",910.0,900.0,3.0,0.0,1.85,5,10,11020,199],[333000077,"AWM",910.0,900.0,3.0,0.0,2.0,5,10,13005,353000077],[53,"Barrett Sniper Rifle",1300.0,900.0,2.0,0.0,2.5,5,23,11061,55],[922183,"Beach Anti-aircraft Machine Gun",1000.0,500.0,12.0,0.0,0.5,200,3,51001,340000180],[66167,"Black shadow",870.0,500.0,12.0,0.0,0.08,30,1,11053,16],[65379,"Blood Manipulation I(3 Days)",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65128,"Blood Manipulation II",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65132,"Blood Manipulation VI",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65130,"Blood Manipulation Ⅳ",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65127,"Blood Operation I",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65129,"Blood Operation III",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65131,"Blood Operation V",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[65133,"Blood Operation VII",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[66919,"Chainsaw Beat II",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66922,"Chainsaw Beat V",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66923,"Chainsaw Beat VI",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66920,"Chainsaw Beat Ⅲ",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66921,"Chainsaw Beat Ⅳ",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[67172,"Chainsaw Dance VII(3 Days)",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66918,"Chainsaw Jump Ⅰ",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66924,"Chainsaw Jump Ⅶ",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[66915,"Chainsaw Man V",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[65378,"Chainsaw Roar I(3 Days)",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65226,"Chainsaw Roar V",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65228,"Chainsaw Roar VII",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[66911,"Chainsaw Strike I",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[66912,"Chainsaw Strike II",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[66913,"Chainsaw Strike III",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[66914,"Chainsaw Strike IV",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[66916,"Chainsaw Strike VI",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[66917,"Chainsaw Strike VII",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[67171,"Chainsaw Strike Ⅶ(3 Days)",1600.0,900.0,3.0,0.0,1.6,5,10,13005,42],[965002,"Combination Shot",850.0,500.0,12.0,0.0,0.083,30,32,11068,965002],[47,"Crossbow",800.0,500.0,0.0,0.0,0.35,1,1,11033,47],[9049,"CS/LR-4 Beta Version",1200.0,900.0,4.0,0.0,1.75,5,10,13003,9051],[49,"CS/LR-4 Sniper System",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[8071,"CS/LR-4 Sniper System",910.0,900.0,4.0,0.0,1.85,5,10,11026,8071],[8129,"CS/LR-4 Sniper System",1200.0,900.0,4.0,0.0,1.75,5,10,13003,8129],[333000063,"CS/LR-4 Sniper System",910.0,900.0,4.0,0.0,2.16,5,10,13003,353000063],[99049,"CS/LR-4 Sniper System - Early Test Version",1200.0,900.0,4.0,0.0,1.92,5,10,13003,9052],[62095,"CS/LR-4(1 Day)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[62096,"CS/LR-4(3 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[62098,"CS/LR-4(30 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[62097,"CS/LR-4(7 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61952,"CS/LR-4-2 machine",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61953,"CS/LR-4-2 unit (1 day)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61954,"CS/LR-4-2 unit (3 days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61956,"CS/LR-4-2 unit (30 days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61955,"CS/LR-4-2 unit (7 days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[66953,"Curse Contract III",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66957,"Curse Contract VII",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[67173,"Curse Contract Ⅶ(3 Days)",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66954,"Curse Pact IV",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66952,"Curse Pact Ⅱ",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66956,"Curse Pact Ⅵ",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66951,"Cursed Contract I",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[66955,"Cursed Pact V",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[99383,"Demon Impaler lv.4",900.0,500.0,12.0,0.0,0.087,70,1,130299,350000008],[333000131,"Dual Desert Eagles",450.0,350.0,0.0,0.0,0.3,14,24,11067,353000131],[400001001,"Dual TMP",450.0,null,null,null,0.057,40,20,11057,400001001],[86,"Dual TMP SMG",450.0,350.0,0.0,0.0,0.057,26,20,11057,93],[333000096,"Dual TMP SMG",450.0,350.0,0.0,0.0,0.055,28,20,11057,353000096],[9086,"Dual TMP SMG - Preview Test Version",450.0,350.0,0.0,0.0,0.057,26,20,11057,993],[60,"Dual-wield Desert Eagle",450.0,350.0,0.0,0.0,0.3,14,24,11067,95],[333000252,"Duo Desert Eagle",450.0,350.0,0.0,0.0,0.3,14,24,11067,353000317],[542,"EMP Device",715.0,600.0,12.0,0.0,0.1,1,16,399,483],[61633,"Eva Crossover Event Unit-01 QBZ-95 Awakening",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[61630,"Eva Crossover Event Unit-01 QBZ-95 I",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[61631,"Eva Crossover Event Unit-01 QBZ-95 II",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[61632,"Eva Crossover Event Unit-01 QBZ-95 III",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[54,"Explosive Bow",760.0,880.0,9.0,0.0,0.37,6,21,11058,54],[400002001,"Explosive Bow",760.0,null,null,null,0.37,15,21,11058,400002001],[1100553,"Explosive Bow - Wedding",760.0,880.0,9.0,0.0,0.37,6,21,131316,481],[964952,"Firework Gatling",400.0,880.0,0.0,0.0,0.04,220,18,910000001,360000082],[3100039,"Firework Gatling - Deluxe Edition III",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100036,"Firework Gatling - Flagship Edition",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100035,"Firework Gatling - Progressive Edition",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100037,"Firework Gatling Deluxe Edition I",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100038,"Firework Gatling Deluxe Edition II",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100034,"Firework Gatling Enjoyment Edition",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[3100033,"Firework Gatling Pioneer Edition",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[964946,"Fireworks Gatling",400.0,880.0,0.0,0.0,0.04,220,18,910000001,360000076],[9007,"Fireworks Gun",250.0,200.0,12.0,0.0,0.11,1,3,10067,173],[99500,"Flamethrower",880.0,500.0,12.0,0.0,0.1,300,1,11063,351000001],[9005,"Flare Gun",250.0,200.0,12.0,0.0,0.11,1,3,10067,137],[965001,"Fool's Gun",850.0,500.0,12.0,0.0,0.083,30,1,11068,965001],[65381,"Fox Contract I(3 Days)",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65211,"Fox Contract II",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65213,"Fox Contract IV",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65214,"Fox Contract V",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65210,"Fox Contract Ⅰ",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65212,"Fox Pact III",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65216,"Fox Pact VII",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[65215,"Fox Pact Ⅵ",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[109,"G36C",800.0,500.0,12.0,0.0,0.076,30,1,11071,99],[400006001,"G36C",800.0,null,null,null,0.076,50,1,11071,400006001],[8124,"G36C Rifle",800.0,500.0,12.0,0.0,0.078,30,1,11071,8124],[334000352,"G36C Rifle",800.0,500.0,12.0,0.0,0.076,30,1,11071,360000074],[56,"Gatling Machine Gun",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[333000110,"Gatling Machine Gun",400.0,880.0,0.0,0.0,0.04,220,18,11056,353000110],[57,"Gatling Machine Gun (Pickup)",400.0,880.0,0.0,0.0,0.04,200,18,11056,57],[9003,"Grappling Gun",250.0,200.0,12.0,0.0,0.11,7,3,1095,112],[26,"HK50 Rifle",870.0,500.0,12.0,0.0,0.08,30,1,11053,16],[8051,"HK50 Rifle",870.0,500.0,12.0,0.0,0.096,30,1,11002,8051],[99031,"HK50 Rifle - Beta Version",870.0,500.0,12.0,0.0,0.08,30,1,11053,9016],[210,"Homing Flash Grenade",250.0,200.0,12.0,0.0,0.11,1,3,1307,4065],[8072,"Howa Golden Bear Sniper Rifle",910.0,900.0,4.0,0.0,1.85,5,10,11050,8072],[333000310,"Legendary Weapon - Cash Blaster",450.0,350.0,0.0,0.0,0.3,14,24,132945,353000439],[230,"LSR-8 Sniper Rifle",6001.0,900.0,3.0,0.0,0.9,5,10,11072,230],[8,"M16A4",880.0,500.0,12.0,0.0,0.084,30,1,11007,10],[8053,"M16A4",880.0,500.0,12.0,0.0,0.086,30,1,11007,8053],[51,"M1891 Sniper Rifle",880.0,880.0,9.0,0.0,1.4,5,10,10064,88],[8067,"M1891 Sniper Rifle",760.0,880.0,9.0,0.0,1.9,5,10,10064,8067],[9004,"M1917",250.0,200.0,12.0,0.0,0.8,6,8,10065,15],[7114,"M1917 Revolver",400.0,200.0,0.0,0.0,0.4,6,3,10065,142],[41,"M24",1000.0,830.0,7.0,0.0,1.6,5,10,11019,41],[8070,"M24",790.0,830.0,7.0,0.0,1.8,5,10,11019,8070],[8130,"M24",910.0,830.0,7.0,0.0,1.92,5,10,11019,8130],[9041,"M24 Sniper Rifle - Advance Test Version",1000.0,830.0,7.0,0.0,1.6,5,10,11019,9041],[232,"M249",900.0,500.0,12.0,0.0,0.083,65,1,11074,232],[4018,"M27",880.0,500.0,12.0,0.0,0.096,30,1,8799,4018],[68448,"M27 - Speed Passion Enjoy Edition",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[68450,"M27 - Speed Passion Flagship Edition",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[68449,"M27 - Speed Passion Pioneer Edition",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[68447,"M27 - Speed Passion Vanguard Edition",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[5,"M27 Rifle",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[196,"M27 Rifle",880.0,500.0,12.0,0.0,0.096,30,1,11005,196],[8117,"M27 Rifle",880.0,500.0,12.0,0.0,0.087,30,1,100000001,8117],[99005,"M27 Rifle - Early Test Version",880.0,500.0,12.0,0.0,0.084,30,1,100000001,9008],[62085,"M27(1 Day)",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[62086,"M27(3 Days)",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[62088,"M27(30 Days)",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[62087,"M27(7 Days)",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[1000009,"M27-shadertest8",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[1000010,"M27-shadertest9",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[50,"M300 Sniper Rifle",1050.0,900.0,4.0,0.0,1.1,5,10,11050,83],[99050,"M300 Sniper Rifle - Early Test Version",1050.0,900.0,4.0,0.0,1.1,5,10,11050,9083],[3,"M4A1",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[197,"M4A1",880.0,500.0,12.0,0.0,0.086,30,1,11003,197],[333000156,"M4A1",850.0,500.0,12.0,0.0,0.083,30,1,11068,353000156],[333000284,"M4A1",880.0,500.0,12.0,0.0,0.087,30,1,11003,353000411],[61937,"M4A1 - Unit-02 Enjoy Edition",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[61938,"M4A1 - Unit-02 Flagship Edition",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[9016,"M4A1 Rifle - Early Test Version",880.0,500.0,12.0,0.0,0.084,32,1,11003,9003],[61936,"M4A1-2 Pioneer Edition",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[333000026,"M4A4",850.0,500.0,12.0,0.0,0.083,30,1,11068,353000026],[87,"M4A4 Rifle",850.0,500.0,12.0,0.0,0.083,30,1,11068,96],[21,"M860",360.0,200.0,0.0,0.0,0.45,5,11,11008,21],[7108,"M860",450.0,200.0,0.0,0.0,0.5,5,1,11008,141],[8083,"M860",360.0,200.0,0.0,0.0,0.75,5,11,11008,8083],[8138,"M860",360.0,200.0,0.0,0.0,0.6,5,11,11008,8138],[99021,"M860 Shotgun - Early Test Version",360.0,200.0,0.0,0.0,0.45,5,11,11008,9021],[23,"M88C Shotgun",360.0,200.0,0.0,0.0,0.8,4,12,11010,23],[193,"M88C Shotgun",360.0,200.0,0.0,0.0,0.75,2,12,11010,193],[99023,"M88C Shotgun - Early Test Version",360.0,200.0,0.0,0.0,0.25,2,12,11010,9023],[44,"Mauser Sniper Rifle",1000.0,880.0,9.0,0.0,1.75,5,10,11022,44],[8068,"Mauser Sniper Rifle",760.0,880.0,9.0,0.0,1.9,5,10,11022,8068],[333000042,"Mauser Sniper Rifle",760.0,880.0,9.0,0.0,2.16,5,10,11022,353000042],[9044,"Mauser Sniper Rifle - Advance Test Version",1000.0,880.0,9.0,0.0,1.75,5,10,11022,9044],[28,"MC-X",715.0,500.0,12.0,0.0,0.094,30,1,1018,18],[8062,"MC-X",715.0,500.0,12.0,0.0,0.1,30,1,1018,8062],[99028,"MC-X Rifle - Early Test Version",715.0,500.0,12.0,0.0,0.094,30,1,1018,9018],[9008,"Mech Summoner",250.0,200.0,12.0,0.0,0.11,1,3,10067,174],[70340,"MK43",350.0,500.0,0.0,0.0,0.048,50,3,1072,34],[34,"MK43 machine gun",350.0,500.0,0.0,0.0,0.048,50,3,1072,34],[32,"MK5",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[8075,"MK5",300.0,300.0,12.0,0.0,0.055,20,8,11014,8075],[8133,"MK5",400.0,300.0,12.0,0.0,0.048,24,8,11014,8133],[9032,"MK5 - Early Test Version",400.0,300.0,12.0,0.0,0.047,24,8,11014,9032],[68441,"MK5 - Speed Passion Enjoy Edition",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[68443,"MK5 - Speed Passion Flagship Edition",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[68442,"MK5 - Speed Passion Pioneer Edition",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[68440,"MK5 - Speed Passion Vanguard Edition",400.0,300.0,12.0,0.0,0.047,24,8,11014,32],[36,"MK60",900.0,500.0,0.0,0.0,0.08,60,1,13015,36],[201,"MK60",900.0,500.0,0.0,0.0,0.075,60,1,11032,201],[900036,"MK60",900.0,500.0,0.0,0.0,0.08,120,1,13015,340000036],[333000103,"MK60",900.0,500.0,0.0,0.0,0.08,80,1,13015,353000103],[58,"MK60 Machine Gun (Camel)",900.0,500.0,0.0,0.0,0.15,100,1,13015,58],[31,"MP5",400.0,300.0,12.0,0.0,0.063,30,3,11013,31],[195,"MP5",400.0,300.0,12.0,0.0,0.092,30,3,11013,195],[8080,"MP5",400.0,300.0,12.0,0.0,0.092,40,3,11013,8080],[333000082,"MP5",400.0,300.0,12.0,0.0,0.066,30,3,11013,353000082],[400005001,"MP5",870.0,null,null,null,0.063,50,3,11013,400005001],[9031,"MP5 - Early Test Version",400.0,300.0,12.0,0.0,0.063,30,3,11013,9031],[9002,"P9 Pistol",250.0,200.0,12.0,0.0,0.34,7,8,11011,11],[39,"P90",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[8077,"P90",300.0,300.0,12.0,0.0,0.075,40,8,11051,8077],[8132,"P90 SMG",300.0,300.0,12.0,0.0,0.059,50,8,11051,8132],[9039,"P90 SMG - Advance Test Version",400.0,300.0,12.0,0.0,0.057,50,8,11051,9084],[62090,"P90(1 Day)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[62091,"P90(3 Days)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[62093,"P90(30 Days)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[62092,"P90(7 Days)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[136,"P90-for gameplay",300.0,300.0,12.0,0.0,0.075,50,8,90447,130],[99382,"Piercing AK47 lv.3",715.0,600.0,12.0,0.0,0.1,60,1,132306,350000007],[99380,"Piercing Rifle lv.1",880.0,500.0,12.0,0.0,0.087,50,1,603113,350000005],[99381,"Piercing Rifle lv.2",880.0,500.0,12.0,0.0,0.087,50,1,95623,350000006],[65221,"Pochita Bark Bark!!!",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[65380,"Pochita woof woof!!!(3 Days)",400.0,300.0,12.0,0.0,0.057,50,8,11051,84],[230295,"Portal Gun",250.0,200.0,12.0,0.0,0.11,10,3,230837,504],[66748,"Power of Hardening",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[67031,"Power of Hardening (3 Days)",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65138,"Power's Dance V",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65135,"Power's Movement Ⅱ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65136,"Power's Movement Ⅲ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65139,"Power's Movement Ⅵ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65134,"Power's Surge Ⅰ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65137,"Power's Surge Ⅳ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[65140,"Power's Surge Ⅶ",880.0,500.0,12.0,0.0,0.084,32,1,11003,3],[333000175,"PP2000",400.0,300.0,12.0,0.0,0.057,40,3,1099,353000175],[400003001,"PP2000",400.0,null,null,null,0.057,60,3,1099,400003001],[33400212,"PP2000 Healing Gun",400.0,300.0,12.0,0.0,0.057,40,3,1099,353200228],[88,"PP2000 Medic Gun",400.0,300.0,12.0,0.0,0.057,40,3,1099,97],[9088,"PP2000 Medic Gun - Early Test Version",400.0,300.0,12.0,0.0,0.057,40,3,1099,9097],[48,"QBU-88 Sniper Rifle",800.0,700.0,3.0,0.0,0.09,10,1,11025,48],[99048,"QBU-88 Sniper Rifle - Beta Version",800.0,700.0,3.0,0.0,0.09,10,1,11025,9048],[37,"QBZ-95 LMG",900.0,500.0,0.0,0.0,0.101,50,1,11037,37],[192,"QBZ-95 LMG",900.0,500.0,0.0,0.0,0.14,100,1,11037,192],[8050,"QBZ-95 LMG",900.0,500.0,0.0,0.0,0.14,30,1,11037,8050],[333000304,"QBZ-95 LMG",900.0,500.0,0.0,0.0,0.101,70,1,11037,353000423],[4,"QBZ-95 Rifle",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[4017,"QBZ-95 rifle",900.0,500.0,12.0,0.0,0.086,30,1,8802,4017],[8057,"QBZ-95 Rifle",900.0,500.0,12.0,0.0,0.086,30,1,11004,8057],[8113,"QBZ-95 rifle",900.0,500.0,12.0,0.0,0.085,45,1,11004,8113],[333000032,"QBZ-95 rifle",900.0,500.0,12.0,0.0,0.087,30,1,11004,353000032],[400007001,"QBZ-95 rifle",900.0,null,null,null,0.085,50,1,11004,400007001],[38,"QCW-05",400.0,300.0,12.0,0.0,0.055,40,8,11048,39],[99038,"QCW-05 - Beta Test Version",400.0,300.0,12.0,0.0,0.055,40,8,11048,9039],[99250,"Rifle Lv. 1",880.0,500.0,12.0,0.0,0.092,30,1,10062,100000011],[99251,"Rifle Lv. 2",880.0,500.0,12.0,0.0,0.087,30,1,11003,100000012],[99252,"Rifle Lv. 3",880.0,500.0,12.0,0.0,0.087,30,1,100000001,100000013],[99393,"Rimuru Gatling Machine Gun",400.0,880.0,0.0,0.0,0.04,200,18,11056,350000018],[29,"RN94",880.0,500.0,12.0,0.0,0.09,30,1,1304,91],[8123,"RN94",880.0,500.0,12.0,0.0,0.1,30,1,1304,8123],[99029,"RN94 - Beta Version",880.0,500.0,12.0,0.0,0.085,30,1,1304,9229],[65229,"Roar of Chainsaw I",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65222,"Roar of Chainsaw I",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65230,"Roar of Chainsaw II",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65223,"Roar of Chainsaw II",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65231,"Roar of Chainsaw III",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65224,"Roar of Chainsaw III",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65232,"Roar of Chainsaw IV",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65225,"Roar of Chainsaw IV",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65233,"Roar of Chainsaw V",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65234,"Roar of Chainsaw VI",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[65227,"Roar of Chainsaw VI",400.0,880.0,0.0,0.0,0.04,200,18,11056,56],[65235,"Roar of Chainsaw VII",880.0,500.0,12.0,0.0,0.084,30,1,100000001,8],[22181,"RPG Bazooka",715.0,600.0,12.0,0.0,0.1,1,16,1015,89],[963523,"RPG Bazooka (Boss)",715.0,600.0,12.0,0.0,0.1,1,16,1015,353200225],[43,"S-TRG",760.0,880.0,12.0,0.0,1.9,5,1,1063,43],[400004001,"SACR-H",870.0,null,null,null,0.09,50,1,11070,400004001],[89,"SACR-H Rifle",870.0,500.0,12.0,0.0,0.09,30,1,11070,98],[2,"SACR-L Rifle",870.0,500.0,12.0,0.0,0.086,30,1,11002,6],[203,"SACR-L Rifle",870.0,500.0,12.0,0.0,0.096,30,1,11002,203],[99002,"SACR-L Rifle - Early Test Version",870.0,500.0,12.0,0.0,0.086,30,1,11002,9006],[4015,"SACR-L Rifle - Green Field",870.0,500.0,12.0,0.0,0.096,30,1,8796,4015],[199989,"Sampling Gun",250.0,200.0,12.0,0.0,0.11,999,3,230238,503],[61961,"School Breeze(1 Day)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61962,"School Breeze(3 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61964,"School Breeze(30 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[61963,"School Breeze(7 Days)",1200.0,900.0,4.0,0.0,1.92,5,10,13003,51],[99379,"Shock Flamethrower lv.4",880.0,500.0,12.0,0.0,0.1,50,1,98192,350000004],[99376,"Shock Gun lv.1",360.0,200.0,0.0,0.0,0.6,20,11,99414,350000001],[99377,"Shock Gun lv.2",360.0,200.0,0.0,0.0,0.6,25,12,132073,350000002],[99378,"Shock Gun lv.3",350.0,200.0,0.0,0.0,0.25,30,1,96522,350000003],[99360,"Shotgun Lv. 1",360.0,200.0,0.0,0.0,0.6,5,11,11008,100000110],[99361,"Shotgun Lv. 2",360.0,200.0,0.0,0.0,0.6,8,12,11010,100000111],[99362,"Shotgun Lv. 3",350.0,200.0,0.0,0.0,0.25,10,1,11009,100000112],[1000011,"Shotgun Test",350.0,200.0,0.0,0.0,0.2,8,1,11009,22],[22,"SK12",350.0,200.0,0.0,0.0,0.2,8,1,11009,22],[8084,"SK12",350.0,200.0,0.0,0.0,0.25,5,1,11009,8084],[963519,"SK12 (boss)",350.0,200.0,0.0,0.0,0.25,5,1,11009,353200224],[99022,"SK12 - Early Test Version",350.0,200.0,0.0,0.0,0.2,8,1,11009,9022],[135,"SK12 - Mode Use",350.0,200.0,0.0,0.0,0.25,5,1,90450,129],[99254,"SMG Lv. 1",300.0,300.0,12.0,0.0,0.059,50,8,11051,100000015],[99255,"SMG Lv. 2",400.0,300.0,12.0,0.0,0.055,40,8,11048,100000016],[99256,"SMG Lv. 3",400.0,300.0,12.0,0.0,0.055,50,3,11013,100000017],[99257,"Sniper Rifle Lv. 1",760.0,880.0,9.0,0.0,1.6,5,10,11022,100000018],[99258,"Sniper Rifle Lv. 2",910.0,900.0,4.0,0.0,1.6,8,10,13003,100000019],[99259,"Sniper Rifle Lv. 3",910.0,900.0,3.0,0.0,1.3,10,10,13005,100000020],[190,"Speedboat Machine Gun",350.0,500.0,0.0,0.0,0.048,50,3,100587,190],[99253,"Standard Weapon (SMG)",350.0,300.0,12.0,0.0,0.052,30,3,13000,100000014],[45,"SVD SR",1200.0,800.0,4.0,0.0,0.1,10,1,13011,45],[200,"SVD SR",800.0,800.0,4.0,0.0,0.09,10,1,11023,200],[8131,"SVD SR",950.0,800.0,4.0,0.0,0.1,10,1,13011,8131],[178,"Tank",350.0,500.0,0.0,0.0,0.048,1,3,100524,178],[179,"Tank Machine Gun",350.0,500.0,0.0,0.0,0.07,100,3,100523,179],[554,"Tank Wars - Faction B Heavy Cannon",350.0,500.0,0.0,0.0,0.048,1,3,229905,497],[553,"Tank Wars - Heavy Cannon",350.0,500.0,0.0,0.0,0.048,1,3,229905,495],[552,"Tank Wars - Light Cannon",350.0,500.0,0.0,0.0,0.048,1,3,229901,494],[551,"Tank Wars - Tank",350.0,500.0,0.0,0.0,0.048,1,3,229856,488],[85,"Thompson SMG",450.0,350.0,12.0,0.0,0.065,35,3,13008,87],[8079,"Thompson SMG",450.0,350.0,12.0,0.0,0.065,40,3,10063,8079],[4203,"Toy Soldier AK-47 Rifle",715.0,600.0,12.0,0.0,0.1,30,1,10101,8101],[4202,"Toy Soldier M27 Rifle",880.0,500.0,12.0,0.0,0.096,30,1,10100,8100],[7127,"Tranquilizer Crossbow",50.0,50.0,0.0,0.0,3.8,1,1,60026,160],[52,"Type 56 Sniper Rifle",760.0,880.0,9.0,0.0,0.085,10,10,1101,53],[8066,"Type 56 Sniper Rifle",760.0,880.0,9.0,0.0,0.85,10,10,1101,8066],[99052,"Type 56 Sniper Rifle - Beta Version",760.0,880.0,9.0,0.0,0.085,10,10,1101,9053],[62142,"Type 81 Meliodas(1 Day)",850.0,600.0,12.0,0.0,0.135,30,1,11038,12],[62143,"Type 81 Meliodas(3 Days)",850.0,600.0,12.0,0.0,0.135,30,1,11038,12],[62145,"Type 81 Meliodas(30 Days)",850.0,600.0,12.0,0.0,0.135,30,1,11038,12],[62144,"Type 81 Meliodas(7 Days)",850.0,600.0,12.0,0.0,0.135,30,1,11038,12],[-10009,"Type 81 Rifle",850.0,600.0,12.0,0.0,0.135,30,1,-11038,-10012],[202,"Type 81 Rifle",715.0,600.0,12.0,0.0,0.1,30,1,11038,202],[8119,"Type 81 Rifle",850.0,600.0,12.0,0.0,0.15,30,1,11038,8119],[99009,"Type 81 Rifle - Beta Test Version",850.0,600.0,12.0,0.0,0.135,30,1,11038,9012],[33,"UZI",350.0,300.0,12.0,0.0,0.048,30,3,13000,33],[9033,"UZI - Early Test Version",350.0,300.0,12.0,0.0,0.048,30,3,13000,9033],[105,"UZI/Shield",350.0,300.0,12.0,0.0,0.048,25,6,13000,105],[46,"Val Sniper Rifle",950.0,500.0,0.0,0.0,0.08,15,1,13018,46],[8065,"Val Sniper Rifle",700.0,500.0,0.0,0.0,0.086,10,1,11024,8065],[333000056,"Val Sniper Rifle",950.0,500.0,0.0,0.0,0.086,15,1,13018,353000056],[99046,"VAL Sniper Rifle - Beta Version",950.0,500.0,0.0,0.0,0.08,15,1,13018,9046],[9027,"Vertical Maneuvering Equipment",250.0,200.0,12.0,0.0,0.11,null,25,428,215],[64467,"ゴールデンクマ：ロビン",1050.0,900.0,4.0,0.0,1.1,5,10,11050,83],[66228,"不用翻译",715.0,600.0,12.0,0.0,0.094,30,1,11001,5],[66291,"不用翻译",900.0,500.0,12.0,0.0,0.085,45,1,11004,7],[66227,"不用翻译",360.0,200.0,0.0,0.0,0.8,4,12,11010,23],[66456,"不用翻译",900.0,500.0,0.0,0.0,0.101,50,1,11037,37],[66281,"不用翻译",880.0,500.0,12.0,0.0,0.09,30,1,1304,91]]};
