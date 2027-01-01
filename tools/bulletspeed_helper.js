// Bullet-speed runtime helper + AutoAim provider adapter for KnivesESP's persistent JSContext.
// READ-ONLY. Does not call game methods or write memory. Safe to load without tools/bulletspeed_probe.js:
// it carries its own compact CPython-heap readers (same layouts as KnivesESP tweak.js / autoaim_probes.js).
//
// Load with MCP script_eval AFTER the probe confirmed which path works on the device:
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
//   __bsSetSpeedField('bullet_speed' | 'original_shoot_speed')
//   __bsSetTtl(ms)                     -> cache TTL for weapon/equip reads (default 500 ms)
//
// Returned info:
//   { ok, weaponId, weaponName, bulletSpeed, source, field,
//     originalShootSpeed, bulletSpeedField, gravity, airDamping, shootSpeed, capacity,
//     gunType, modelId, sightGraph, guid, itemId, equipPtr, protoType, itemProto, error }
//
// Static data / field semantics / device procedure: BULLETSPEED.md.
// ---------------------------------------------------------------------------

globalThis.__bsw = globalThis.__bsw || {
  cp: 0, equipMgr: 0, equipDict: 0, equipMgrAt: 0, equipDictAt: 0,
  speedField: 'bullet_speed', ttlMs: 500, indexTtlMs: 2000, lastError: '',
  cache: { guid: '', at: 0, info: null }, lastScan: 0
};

// --- compact CPython 3.14 heap readers --------------------------------------------------------------------
globalThis.__bswKeyName = function (kp) {
  try { var nm = keyNameOf(kp); if (nm === null) nm = pyUnicode(kp, 96); return nm; } catch (e) { return null; }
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
          num: isPtr(vp) ? pyNumber(vp) : null, str: isPtr(vp) && typeName(vp) === 'str' ? pyUnicode(vp, 120) : null });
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
          num: isPtr(vp) ? pyNumber(vp) : null, str: isPtr(vp) && typeName(vp) === 'str' ? pyUnicode(vp, 120) : null });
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

globalThis.__bswSlot = function (objPtr, key) {
  try {
    if (!isPtr(objPtr)) return 0;
    var sl = {}; instanceCollect(objPtr, [key], sl);
    var v = sl[key] ? slotGet(sl[key]) : null;
    return isPtr(v) ? v : 0;
  } catch (e) { return 0; }
};

// Minimal MRO descriptor reader: find a member_descriptor on the object's MRO and read its C field.
// Returns {ptr,num,type,offset,descriptorType,getRva} or null. Handles Python/extension types with tp_mro.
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

// --- weapon / equip resolution ----------------------------------------------------------------------------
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

globalThis.__bswReadGuid = function (cp) {
  try {
    var m = __bswObjMap(cp, '^(cur_weapon_guid|current_weapon_guid)$', 16384);
    var e = m.cur_weapon_guid || m.current_weapon_guid;
    if (e && e.type !== 'null') return { key: e.k, value: e.num !== null ? e.num : e.str, type: e.type };
    var model = __bswSlot(cp, 'model');
    if (isPtr(model)) {
      var mm = __bswObjMap(model, '^(current_weapon_guid|cur_weapon_guid)$', 4096);
      var me = mm.current_weapon_guid || mm.cur_weapon_guid;
      if (me && me.type !== 'null') return { key: 'model.' + me.k, value: me.num !== null ? me.num : me.str, type: me.type };
      var md = __bswMroMember(model, 'current_weapon_guid');
      if (md && md.num !== undefined) return { key: 'model.member.current_weapon_guid', value: md.num, type: 'member' };
    }
    // Descriptor fallback on the combat player itself (member_descriptor only).
    var cd = __bswMroMember(cp, 'cur_weapon_guid');
    if (cd && cd.num !== undefined) return { key: 'member.cur_weapon_guid', value: cd.num, type: 'member' };
    if (cd && cd.ptr) {
      var pn = pyNumber(cd.ptr);
      if (pn !== null) return { key: 'member.cur_weapon_guid', value: pn, type: 'member' };
    }
    // Optional: if the probe JS is loaded, try asiocore entity properties.
    if (typeof __bsPropScan === 'function') {
      var ps = __bsPropScan(cp, '^(cur_weapon_guid|current_weapon_guid|weapon_guid)$', 8);
      if (ps && ps.hits && ps.hits.length) {
        var h = ps.hits[0];
        return { key: 'prop.' + h.name, value: h.value, type: 'prop' };
      }
    }
    return null;
  } catch (e) { return null; }
};

globalThis.__bswResolveEquipMgr = function (cp, now, force) {
  var w = __bsw;
  if (!isPtr(cp)) return 0;
  if (!force && isPtr(w.equipMgr) && w.cp === cp && (now - w.equipMgrAt) < w.indexTtlMs) return w.equipMgr;
  w.cp = cp; w.equipMgrAt = now; w.equipDict = 0;
  var m = __bswObjMap(cp, '^equip_mgr$', 16384);
  var p = m.equip_mgr && m.equip_mgr.ptr ? m.equip_mgr.ptr : 0;
  if (!isPtr(p)) { var md = __bswMroMember(cp, 'equip_mgr'); if (md && md.ptr) p = md.ptr; }
  w.equipMgr = isPtr(p) ? p : 0;
  if (!w.equipMgr) w.lastError = 'equip_mgr not reachable (instance dict / member descriptor / prop)';
  return w.equipMgr;
};

globalThis.__bswResolveEquipDict = function (now, force) {
  var w = __bsw;
  if (!isPtr(w.equipMgr)) return 0;
  if (!force && isPtr(w.equipDict) && (now - w.equipDictAt) < w.indexTtlMs) return w.equipDict;
  w.equipDictAt = now;
  var m = __bswObjMap(w.equipMgr, '^equip_dict$', 16);
  var p = m.equip_dict && m.equip_dict.ptr ? m.equip_dict.ptr : 0;
  if (!isPtr(p)) { var md = __bswMroMember(w.equipMgr, 'equip_dict'); if (md && md.ptr) p = md.ptr; }
  // Embedded dict-pointer fallback for Cython objects whose attribute is a C field.
  if (!isPtr(p)) {
    for (var off = 0; off <= 0x100; off += 8) {
      var q = u64(w.equipMgr + off); if (!isPtr(q) || typeName(q) !== 'dict') continue;
      var probe = __bswDict(q, null, 8);
      if (probe && probe.entries && probe.entries.length) { p = q; break; }
    }
  }
  w.equipDict = isPtr(p) ? p : 0;
  if (!w.equipDict) w.lastError = 'equip_dict not reachable from equip_mgr';
  return w.equipDict;
};

globalThis.__bswEquipProto = function (equipPtr) {
  try {
    var a = __bswObjMap(equipPtr, '^(guid|item_id|equip_proto|proto|ammo|max_ammo|ammo_extra|skin_id)$', 64);
    var ep = a.equip_proto && a.equip_proto.ptr ? a.equip_proto.ptr : 0;
    if (!isPtr(ep)) { var md = __bswMroMember(equipPtr, 'equip_proto'); if (md && md.ptr) ep = md.ptr; }
    if (!isPtr(ep)) {
      // C wrapper holding a dict pointer: scan first 0x100 bytes for a dict that contains bullet_speed.
      for (var off = 0; off <= 0x100; off += 8) {
        var q = u64(equipPtr + off); if (!isPtr(q) || typeName(q) !== 'dict') continue;
        var pr = __bswDict(q, /^(bullet_speed|original_shoot_speed)$/, 512);
        if (pr && pr.entries && pr.entries.length) { ep = q; break; }
      }
    }
    var epType = isPtr(ep) ? typeName(ep) : '';
    var proto = {};
    if (isPtr(ep)) {
      var rx = /^(bullet_speed|original_shoot_speed|air_damping|gravity|shoot_speed|capacity|gun_type|model_id|item_id|sight_graph|id|bullet_speed_parts|default_shoot_mode$)/;
      var r = null;
      if (epType === 'dict') r = __bswDict(ep, rx, 256);
      if ((!r || !r.entries || !r.entries.length) && epType !== 'dict') {
        var om = __bswObjMap(ep, rx.source, 256);
        var re = [];
        for (var k in om) if (om[k] && om[k].type !== 'null') re.push(om[k]);
        r = { entries: re };
      }
      if (!r || !r.entries || !r.entries.length) {
        // Embedded dict inside a C wrapper.
        for (var off2 = 0; off2 <= 0x100 && (!r || !r.entries || !r.entries.length); off2 += 8) {
          var q2 = u64(ep + off2); if (!isPtr(q2) || typeName(q2) !== 'dict') continue;
          var r2 = __bswDict(q2, rx, 256);
          if (r2 && r2.entries && r2.entries.length) r = r2;
        }
      }
      if (r && r.entries) for (var i = 0; i < r.entries.length; i++) {
        var e = r.entries[i];
        proto[e.k] = e.type === 'str' ? e.str : (e.num !== null ? e.num : null);
      }
    }
    var name = '';
    var protoItem = a.proto && a.proto.ptr ? a.proto.ptr : 0;
    if (isPtr(protoItem)) {
      var pn = null;
      if (typeName(protoItem) === 'dict') pn = __bswDict(protoItem, /^(name|short_desc)$/, 256);
      else {
        var pom = __bswObjMap(protoItem, '^(name|short_desc)$', 8), arr = [];
        for (var k2 in pom) arr.push(pom[k2]);
        pn = { entries: arr };
      }
      if (pn && pn.entries) for (var j = 0; j < pn.entries.length; j++) if (pn.entries[j].k === 'name' && pn.entries[j].str) name = pn.entries[j].str;
    }
    return { epPtr: isPtr(ep) ? ep : 0, epType: epType, proto: proto, attrs: a, weaponName: name };
  } catch (e) { return { epPtr: 0, epType: '', proto: {}, attrs: {}, weaponName: '', error: String(e) }; }
};

globalThis.__bsBulletSpeedInfo = function () {
  var w = __bsw;
  try {
    var now = Date.now();
    var cp = __bswResolveCombatPlayer();
    w.lastScan = now;
    if (!isPtr(cp)) { w.lastError = 'combat_player not reachable (py.ok=' + (typeof py !== 'undefined' && py.ok) + ')'; return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError }; }
    var g = __bswReadGuid(cp);
    var guidKey = g ? String(g.value) : '';
    if (w.cache && w.cache.guid === guidKey && w.cache.at && (now - w.cache.at) < w.ttlMs && w.cache.info) return w.cache.info;
    var em = __bswResolveEquipMgr(cp, now, false);
    if (!isPtr(em)) return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError, guidSource: g ? g.key : null };
    var ed = __bswResolveEquipDict(now, false);
    if (!isPtr(ed)) return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError, guidSource: g ? g.key : null };
    var ents = __bswDict(ed, null, 1024);
    var entries = (ents && ents.entries) || [];
    var chosen = null, chosenGuid = null, scanned = 0, gunLike = 0;
    for (var i = 0; i < entries.length; i++) {
      var ent = entries[i]; if (!isPtr(ent.ptr)) continue;
      scanned++;
      var a = __bswObjMap(ent.ptr, '^(guid|item_id)$', 16);
      var eg = a.guid && a.guid.num !== null ? a.guid.num : (a.guid && a.guid.str !== null ? a.guid.str : null);
      var match = false;
      if (guidKey !== '' && eg !== null && String(eg) === guidKey) match = true;
      if (match) { chosen = ent.ptr; chosenGuid = eg; break; }
    }
    if (!chosen) {
      // Fallback: if no cur guid is readable, only proceed when exactly one equip looks like a gun with bullet_speed.
      for (var j = 0; j < entries.length; j++) {
        var ep0 = entries[j].ptr; if (!isPtr(ep0)) continue;
        var pr0 = __bswEquipProto(ep0);
        if (pr0 && pr0.proto && typeof pr0.proto.bullet_speed === 'number' && pr0.proto.bullet_speed > 0) {
          var gt = pr0.proto.gun_type;
          if (gt === 1 || gt === 3 || gt === 6 || gt === 8 || gt === 10 || gt === 11 || gt === 12 || gt === 18 || gt === 20 || gt === 21 || gt === 23 || gt === 24) { gunLike++; if (!chosen) { chosen = ep0; chosenGuid = null; } }
        }
      }
      if (gunLike > 1) chosen = null; // ambiguous (primary + secondary) without cur guid -> do not guess
    }
    if (!chosen) {
      w.lastError = 'current weapon equip not matched (guid=' + (guidKey || 'unknown') + ', equips=' + scanned + ', gunLike=' + gunLike + ')';
      return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError, guid: guidKey, guidSource: g ? g.key : null };
    }
    var pr = __bswEquipProto(chosen);
    var proto = pr.proto || {};
    var field = w.speedField === 'original_shoot_speed' ? 'original_shoot_speed' : 'bullet_speed';
    var speed = proto[field];
    if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) {
      var other = field === 'bullet_speed' ? 'original_shoot_speed' : 'bullet_speed';
      if (typeof proto[other] === 'number' && isFinite(proto[other]) && proto[other] > 0) { field = other; speed = proto[other]; }
    }
    if (!(typeof speed === 'number' && isFinite(speed) && speed > 0)) {
      w.lastError = 'equip_proto readable but bullet_speed/original_shoot_speed missing (protoType=' + pr.epType + ', keys=' + Object.keys(proto).length + ')';
      return { ok: false, weaponId: '', weaponName: pr.weaponName || '', bulletSpeed: null, source: 'unavailable', error: w.lastError, protoType: pr.epType, guid: guidKey };
    }
    var attrs = pr.attrs || {};
    var itemId = attrs.item_id && attrs.item_id.num !== null ? attrs.item_id.num : (proto.item_id !== undefined ? proto.item_id : null);
    var modelId = proto.model_id !== undefined ? proto.model_id : null;
    var info = {
      ok: true,
      weaponId: itemId !== null ? String(itemId) : (modelId !== null ? String(modelId) : ''),
      weaponName: pr.weaponName || '',
      bulletSpeed: speed,
      source: 'equip_proto.' + field,
      field: field,
      bulletSpeedField: proto.bullet_speed,
      originalShootSpeed: proto.original_shoot_speed,
      gravity: proto.gravity,
      airDamping: proto.air_damping,
      shootSpeed: proto.shoot_speed,
      capacity: proto.capacity,
      gunType: proto.gun_type,
      modelId: modelId,
      sightGraph: proto.sight_graph,
      guid: chosenGuid !== null ? String(chosenGuid) : (guidKey || ''),
      itemId: itemId,
      equipPtr: '0x' + chosen.toString(16),
      protoType: pr.epType,
      itemProto: proto
    };
    w.cache = { guid: guidKey, at: now, info: info };
    w.lastError = '';
    return info;
  } catch (e) {
    w.lastError = String(e);
    return { ok: false, weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: w.lastError };
  }
};

// Task-spec shape: { weaponId, weaponName, bulletSpeed, source } (+ diagnostic extras).
globalThis.autoAimWeaponBulletSpeedInfo = function () {
  var r = __bsBulletSpeedInfo();
  if (!r || !r.ok) return { weaponId: '', weaponName: '', bulletSpeed: null, source: 'unavailable', error: r && r.error };
  return { weaponId: r.weaponId, weaponName: r.weaponName, bulletSpeed: r.bulletSpeed, source: r.source,
    field: r.field, originalShootSpeed: r.originalShootSpeed, gravity: r.gravity, airDamping: r.airDamping,
    shootSpeed: r.shootSpeed, capacity: r.capacity, gunType: r.gunType, modelId: r.modelId, guid: r.guid, itemId: r.itemId };
};

// Adapter for polyp's autoAimWeaponBulletSpeed(rec) hook (commit 64c3b6f): expects {speed, source, weapon, weaponId}.
// Returns null when unavailable so AutoAim falls back to its cfg pref / own provider.
globalThis.autoAimWeaponBulletSpeedProvider = function (rec) {
  var r = __bsBulletSpeedInfo();
  if (!r || !r.ok || !(typeof r.bulletSpeed === 'number' && isFinite(r.bulletSpeed) && r.bulletSpeed >= 50 && r.bulletSpeed <= 3000)) return null;
  return { speed: r.bulletSpeed, source: r.source, weapon: r.weaponName || '', weaponId: r.weaponId || '',
    field: r.field, originalShootSpeed: r.originalShootSpeed, gravity: r.gravity, airDamping: r.airDamping,
    shootSpeed: r.shootSpeed, capacity: r.capacity, gunType: r.gunType, guid: r.guid, itemId: r.itemId };
};

globalThis.__bsInstallProvider = function () {
  try {
    globalThis.autoAimWeaponBulletSpeedProvider = globalThis.autoAimWeaponBulletSpeedProvider;
    globalThis.autoAimWeaponBulletSpeedInfo = globalThis.autoAimWeaponBulletSpeedInfo;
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
