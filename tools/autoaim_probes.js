// AutoAim research probes for KnivesESP's persistent JSContext (read-only memory access only).
// This file is NOT a tweak and does not run by itself. Breaker loads it with MCP
//   script_eval {"name":"com.34306.knivesesp","code":"<contents of this file>"}
// (or pastes the functions) and then evaluates the __aa* functions.
// All offsets were verified against CPython 3.14.0 (Windows embeddable) layouts and the
// game's xdebugpy runtime header; device results are still required before trusting values.
//
// Usage order:
//   1) load sections A (object/dict helpers)
//   2) load sections B/C/D/E (probes; they call the A helpers)
//   3) __aaPlayerSet()        -> PlayerAvatar instance attrs, MRO hits (setting descriptor), extra C fields, setting_cache
//      __aaSysLocalConfig()   -> xdebugpy header -> sys.modules -> gclient.config -> LocalConfig attrs/values
//      __aaRawSnap()          -> direct ICamera read (bypasses espStatus().cam tick cache)
//      __aaDelta(a.matrix,b.matrix) -> dYaw/dPitch/rotation vector
//      __aaGenvState()        -> genv.is_fps_mode / fps_mode / gyroscope / input types
//
// ---------------------------------------------------------------------------
// A. CPython 3.14 object / dict helpers
// ---------------------------------------------------------------------------
globalThis.__aaDict = function (dictPtr, rx, maxN) {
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
    var lim = Math.min(nentries, maxN || 16384), CH = 128, got = 0;
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) { out.partial = true; break; }
      for (var j = 0; j < cnt; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = keyNameOf(kp); if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = out.split ? (isPtr(vals) ? u64(vals + 8 + 8 * (st + j)) : 0) : le64(eb, j * stride + valOff);
        if (!isPtr(vp)) { if (rx) out.entries.push({ k: nm, type: 'null' }); continue; }
        var vn = typeName(vp), num = pyNumber(vp);
        out.entries.push({ k: nm, ptr: '0x' + vp.toString(16), type: vn, num: num !== null ? num : undefined, str: vn === 'str' ? pyUnicode(vp, 80) : undefined });
        if (++got >= 400) { out.truncated = true; st = lim; break; }
      }
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__aaInline = function (obj, rx) {
  try {
    var t = typeInfo(obj); if (!t || !isPtr(t.htKeys)) return { ok: false, why: 'no htKeys' };
    var keys = t.htKeys, kh = blob(keys + 0x08, 0x20), vh = blob(obj + t.basicsize, 4);
    if (!kh || !vh) return { ok: false, why: 'hdr' };
    var log2i = kh[1], kind = kh[2], nentries = le64(kh, 0x10), cap = vh[0], valid = vh[3];
    var out = { ok: true, kind: kind, nentries: nentries, capacity: cap, valid: valid, entries: [] };
    if (!valid) return out;
    var ea = keys + 0x20 + Math.pow(2, log2i), stride = kind === 0 ? 24 : 16, keyOff = kind === 0 ? 8 : 0;
    var lim = Math.min(nentries, cap), CH = 128, got = 0;
    for (var st = 0; st < lim; st += CH) {
      var cnt = Math.min(CH, lim - st), eb = blob(ea + st * stride, cnt * stride);
      if (!eb) { out.partial = true; break; }
      for (var j = 0; j < cnt; j++) {
        var kp = le64(eb, j * stride + keyOff); if (!isPtr(kp)) continue;
        var nm = keyNameOf(kp); if (nm === null || (rx && !rx.test(nm))) continue;
        var vp = u64(obj + t.basicsize + 8 + 8 * (st + j));
        if (!isPtr(vp)) { if (rx) out.entries.push({ k: nm, type: 'null' }); continue; }
        var vn = typeName(vp), num = pyNumber(vp);
        out.entries.push({ k: nm, ptr: '0x' + vp.toString(16), type: vn, num: num !== null ? num : undefined, str: vn === 'str' ? pyUnicode(vp, 80) : undefined });
        if (++got >= 400) { out.truncated = true; st = lim; break; }
      }
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__aaObj = function (obj, rxStr) {
  try {
    var rx = rxStr ? new RegExp(rxStr, 'i') : null;
    if (!isPtr(obj)) return { ok: false, why: 'bad obj' };
    var t = typeInfo(obj); if (!t) return { ok: false, why: 'no type' };
    var out = { ok: true, type: t.name, flags: t.flags, basicsize: t.basicsize, dictoffset: t.dictoffset,
      tpDict: t.tpDict ? '0x' + t.tpDict.toString(16) : '0', htKeys: t.htKeys ? '0x' + t.htKeys.toString(16) : '0', source: '', entries: [] };
    if (t.flags & 0x10) {
      var d = u64(obj - 0x18);
      if (isPtr(d)) { var r = __aaDict(d, rx, 16384); out.source = 'managed-dict'; out.entries = r.entries || []; out.used = r.used; out.kind = r.kind; out.nentries = r.nentries; out.partial = r.partial; return out; }
      if ((t.flags & 0x04) && isPtr(t.htKeys)) { var r2 = __aaInline(obj, rx); out.source = 'inline-values'; out.entries = r2.entries || []; out.nentries = r2.nentries; out.capacity = r2.capacity; out.valid = r2.valid; out.partial = r2.partial; return out; }
      out.source = 'managed-empty'; return out;
    }
    if (t.dictoffset > 0) {
      var dd = u64(obj + t.dictoffset);
      if (isPtr(dd)) { var r3 = __aaDict(dd, rx, 16384); out.source = 'dict@+0x' + t.dictoffset.toString(16); out.entries = r3.entries || []; out.used = r3.used; out.kind = r3.kind; out.nentries = r3.nentries; out.partial = r3.partial; return out; }
      out.source = 'dict-null'; return out;
    }
    out.source = 'no-python-dict'; return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__aaMro = function (tp, rxStr) {
  try {
    var rx = new RegExp(rxStr || '^setting$|setting_cache|sens|myconfig|config', 'i');
    if (!isPtr(tp)) return { ok: false, why: 'bad tp' };
    var mro = u64(tp + 0x158), out = { ok: true, classes: [], hits: [] };
    if (!isPtr(mro)) return out;
    var mt = typeName(mro), n = 0, ip = 0;
    if (mt === 'tuple') { n = u64(mro + 0x10) || 0; ip = mro + 0x20; } // CPython 3.14 tuple: ob_hash @+0x18, ob_item @+0x20
    else if (mt === 'list') { n = u64(mro + 0x10) || 0; ip = u64(mro + 0x18); }
    else { out.why = 'mro type ' + mt; return out; }
    for (var i = 0; i < n && i < 32; i++) {
      var ctp = u64(ip + 8 * i); if (!isPtr(ctp)) continue;
      var np = u64(ctp + 0x18), cname = isPtr(np) ? (cstr(np, 80) || '?') : '?';
      var d = u64(ctp + 0x108), cls = { name: cname, tpDict: d ? '0x' + d.toString(16) : '0', used: -1, nentries: -1, kind: -1, matched: [] };
      if (isPtr(d)) {
        var r = __aaDict(d, rx, 16384);
        cls.used = r.used; cls.nentries = r.nentries; cls.kind = r.kind; cls.partial = r.partial;
        (r.entries || []).forEach(function (e) { cls.matched.push(e); out.hits.push({ cls: cname, k: e.k, ptr: e.ptr, type: e.type, num: e.num, str: e.str }); });
      }
      out.classes.push(cls);
    }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__aaDesc = function (vp) {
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

// ---------------------------------------------------------------------------
// B. PlayerAvatar / setting_cache / MRO probe
// ---------------------------------------------------------------------------
globalThis.__aaPlayerSet = function () {
  try {
    if (typeof py === 'undefined' || !py.ok || !py.genv) return { ok: false, why: 'py not ready' };
    var ps = py.slots && py.slots['player'], p = ps ? slotGet(ps) : null;
    if (!isPtr(p)) { var tmp = {}; if (instanceCollect(py.genv, ['player'], tmp) && tmp['player']) p = slotGet(tmp['player']); }
    if (!isPtr(p)) return { ok: false, why: 'genv.player not found' };
    var t = typeInfo(p), out = { ok: true, player: '0x' + p.toString(16), type: t ? t.name : '' };
    out.attrs = __aaObj(p, 'setting|sens|config|option|myconfig|cache|client|user');
    var mro = __aaMro(t.tp, '^setting$|setting_cache|sens|myconfig|config');
    out.mroClasses = mro.classes;
    out.mroHits = mro.hits.map(function (h) { var rec = Object.assign({}, h); if (/^setting/.test(h.k)) rec.descriptor = __aaDesc(parseInt(h.ptr, 16)); return rec; });
    out.extraFields = [];
    if (t) for (var off = 0x18; off < t.basicsize && off < 0x80; off += 8) {
      var q = u64(p + off), rec = { off: '0x' + off.toString(16), raw: q === null ? 'null' : '0x' + (q || 0).toString(16) };
      if (typeof q === 'number' && q > 0x100000000 && q < 0x800000000000) { try { rec.type = typeName(q); } catch (e) { rec.type = '?'; } }
      out.extraFields.push(rec);
    }
    var sc = {};
    instanceCollect(p, ['setting_cache', 'local_myconfig_sensitivity', 'local_myconfig_pickup'], sc);
    out.slots = {};
    Object.keys(sc).forEach(function (k) {
      var v = slotGet(sc[k]);
      out.slots[k] = v ? { ptr: '0x' + v.toString(16), type: typeName(v), num: pyNumber(v), str: typeName(v) === 'str' ? pyUnicode(v, 80) : undefined } : null;
    });
    if (sc['setting_cache']) { var scp = slotGet(sc['setting_cache']); if (isPtr(scp)) { out.settingCacheType = typeName(scp); out.settingCacheAttrs = __aaObj(scp, null); } }
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

// ---------------------------------------------------------------------------
// C. xdebugpy runtime header -> sys.modules -> gclient.config -> LocalConfig
// ---------------------------------------------------------------------------
globalThis.__aaSysLocalConfig = function () {
  try {
    if (typeof BASE === 'undefined' || !BASE) return { ok: false, why: 'no BASE' };
    var rt = BASE + RVA_PY_RUNTIME;
    var headOff = u64(rt + 0x28), bOff = u64(rt + 0x70), sdOff = u64(rt + 0x68), mOff = u64(rt + 0x60);
    if (!isPtr(rt) || !(headOff > 0x100 && headOff < 0x10000) || !(bOff > 0x100 && bOff < 0x10000)) return { ok: false, why: 'bad rt header' };
    var interp = u64(rt + headOff), builtinsDict = u64(interp + bOff);
    var sysdict = u64(interp + (sdOff || (bOff - 8))), modules = u64(interp + (mOff || (bOff + 8)));
    var out = { ok: true, headOff: headOff, builtinsOff: bOff, sysdictOff: sdOff, modulesOff: mOff,
      builtinsType: typeName(builtinsDict), sysdictType: typeName(sysdict), modulesType: typeName(modules) };
    if (typeName(modules) !== 'dict') { var alt = u64(interp + bOff + 8); out.altModulesType = typeName(alt); if (typeName(alt) === 'dict') { modules = alt; out.modulesSource = 'builtinsOff+8'; } }
    if (typeName(sysdict) === 'dict') {
      var sm = dictFind(sysdict, 'modules'), smp = sm ? slotGet(sm) : null;
      out.sysModulesFromSysdict = smp ? typeName(smp) + '@0x' + smp.toString(16) : null;
      if (typeName(smp) === 'dict') { out.sysModulesMatches = smp === modules; modules = smp; out.modulesSource = 'sysdict.modules'; }
    }
    if (typeName(modules) !== 'dict') return Object.assign(out, { ok: false, why: 'modules not found' });
    var mh = blob(modules + 0x10, 8); out.moduleUsed = mh ? le64(mh, 0) : -1;
    var mod = null, ms = dictFind(modules, 'gclient.config'); mod = ms ? slotGet(ms) : null;
    if (!isPtr(mod) || typeName(mod) !== 'module') {
      var gs = dictFind(modules, 'gclient'), pkg = gs ? slotGet(gs) : null;
      out.gclientPkg = pkg ? typeName(pkg) + '@0x' + pkg.toString(16) : null;
      if (isPtr(pkg) && typeName(pkg) === 'module') {
        var pd = u64(pkg + 0x10), cm = isPtr(pd) ? dictFind(pd, 'config') : null, cmo = cm ? slotGet(cm) : null;
        out.gclientPkgConfig = cmo ? typeName(cmo) + '@0x' + cmo.toString(16) : null;
        if (isPtr(cmo) && typeName(cmo) === 'module') mod = cmo;
      }
    }
    if (!isPtr(mod) || typeName(mod) !== 'module') {
      // Fallback: scan sys.modules keys matching gclient/config and look for a module whose dict has LocalConfig.
      var cand = __aaDict(modules, /(^|\.)config($|\.)|^gclient($|\.)/, 16384), tried = [];
      (cand.entries || []).forEach(function (e) {
        if (isPtr(mod) || e.type !== 'module') { tried.push(e.k); return; }
        var cp = parseInt(e.ptr, 16), cpd = u64(cp + 0x10);
        if (typeName(cpd) === 'dict') {
          var cl = dictFind(cpd, 'LocalConfig');
          if (cl && isPtr(slotGet(cl))) { mod = cp; out.configModuleName = e.k; }
        }
        tried.push(e.k);
      });
      out.moduleFallbackCandidates = tried.slice(0, 60);
    }
    if (!isPtr(mod)) return Object.assign(out, { ok: false, why: 'gclient.config module not found' });
    var md = u64(mod + 0x10); out.configModuleDictType = typeName(md);
    if (typeName(md) !== 'dict') return Object.assign(out, { ok: false, why: 'md_dict not dict' });
    var ls = dictFind(md, 'LocalConfig'), lc = ls ? slotGet(ls) : null;
    out.localConfig = lc ? typeName(lc) + '@0x' + lc.toString(16) : null;
    if (!isPtr(lc)) return Object.assign(out, { ok: false, why: 'LocalConfig not found' });
    out.localConfigAttrs = __aaObj(lc, 'sensitivity|sight|lookaround|option|setting');
    var lct = typeInfo(lc);
    if (lct) out.localConfigMro = __aaMro(lct.tp, 'sensitivity|sight|lookaround|setting').hits.map(function (h) {
      var rec = Object.assign({}, h);
      if (/sensitivity|sight|lookaround/.test(h.k)) rec.descriptor = __aaDesc(parseInt(h.ptr, 16));
      return rec;
    });
    var keys = ['sight_sensitivity', 'new_lookaround_sensitivity', 'sight_sensitivity_reddot', 'sight_sensitivity_2x', 'sight_sensitivity_4x', 'sight_sensitivity_8x', 'sight_sensitivity_12x', 'fire_sensitivity', 'left_fire_sensitivity', 'sight_sensitivity_mode', 'sight_sensitivity_house_mode', 'player_sensitivity_option'], vals = {};
    keys.forEach(function (k) {
      var sl = {}; if (instanceCollect(lc, [k], sl) && sl[k]) { var v = slotGet(sl[k]), num = pyNumber(v); vals[k] = num !== null ? num : (pyUnicode(v, 80) || ('<' + typeName(v) + '>')); }
    });
    out.localConfigValues = vals;
    return out;
  } catch (e) { return { ok: false, error: String(e) }; }
};

// ---------------------------------------------------------------------------
// D. Raw camera snapshot (independent of the ESP tick cache) and delta math
// ---------------------------------------------------------------------------
globalThis.__aaRawSnap = function () {
  try {
    if (typeof camPtr === 'undefined' || !camPtr || !isPtr(camPtr)) return { ok: false, why: 'no camPtr' };
    var ob = blob(camPtr + 0x7C, 12), ib = blob(camPtr + 0x18C, 12), wb = blob(camPtr + 0x420, 4), fb = blob(camPtr + 0x430, 1), mb = blob(camPtr + 0x434, 48), vb = blob(camPtr + 0x46C, 4);
    if (!ob || !ib || !wb || !fb || !mb || !vb) return { ok: false, why: 'cam fields unreadable' };
    var m = f32sAt(mb, 0, 12), fov = f32sAt(vb, 0, 1)[0];
    var org = addInt3(f32sAt(ob, 0, 3), le32(ib, 0), le32(ib, 4), le32(ib, 8)); // sentinel/int32 handling matches updateCamera()
    var fx = -m[2], fy = -m[5], fz = -m[8], n = Math.sqrt(fx * fx + fy * fy + fz * fz) || 1;
    return { ok: true, t: Date.now(), fov: fov, w: wb[0] | (wb[1] << 8), h: wb[2] | (wb[3] << 8), flag430: fb[0],
      f464: mem.f32(PID, camPtr + 0x464), f468: mem.u8(PID, camPtr + 0x468), flag431: mem.u8(PID, camPtr + 0x431),
      yawDeg: Math.atan2(fx, fz) * 180 / Math.PI, pitchDeg: Math.asin(Math.max(-1, Math.min(1, fy / n))) * 180 / Math.PI,
      fwd: [fx / n, fy / n, fz / n], matrix: m, origin: org };
  } catch (e) { return { ok: false, error: String(e) }; }
};

globalThis.__aaDelta = function (a, b) {
  try {
    var A0 = mat3FromCamM(a), A1 = mat3FromCamM(b), rv = mat3Log(mat3Mul(mat3Transpose(A1), A0));
    var f0 = [-a[2], -a[5], -a[8]], f1 = [-b[2], -b[5], -b[8]];
    var n0 = Math.sqrt(f0[0]*f0[0]+f0[1]*f0[1]+f0[2]*f0[2]) || 1, n1 = Math.sqrt(f1[0]*f1[0]+f1[1]*f1[1]+f1[2]*f1[2]) || 1;
    var y0 = Math.atan2(f0[0], f0[2]), y1 = Math.atan2(f1[0], f1[2]), dy = y1 - y0;
    while (dy > Math.PI) dy -= 2 * Math.PI; while (dy < -Math.PI) dy += 2 * Math.PI;
    return { dYawDeg: dy * 180 / Math.PI, dPitchDeg: (Math.asin(Math.max(-1, Math.min(1, f1[1]/n1))) - Math.asin(Math.max(-1, Math.min(1, f0[1]/n0)))) * 180 / Math.PI,
      rvecDeg: [rv[0] * 180 / Math.PI, rv[1] * 180 / Math.PI, rv[2] * 180 / Math.PI], dPitchUpDeg: rv[0] * 180 / Math.PI, dYawLeftDeg: rv[1] * 180 / Math.PI };
  } catch (e) { return { ok: false, error: String(e) }; }
};

// ---------------------------------------------------------------------------
// E. genv mode flags (is_fps_mode / fps_mode / gyroscope / input)
// ---------------------------------------------------------------------------
globalThis.__aaGenvState = function () {
  try {
    var out = {};
    if (typeof py === 'undefined' || !py.ok || !py.genv) return { ok: false, why: 'py not ready' };
    var s = {};
    instanceCollect(py.genv, ['is_fps_mode', 'fps_mode', 'gyroscope', 'player_input', 'input', 'touch_recorder'], s);
    Object.keys(s).forEach(function (k) {
      var v = slotGet(s[k]);
      out[k] = v ? { ptr: '0x' + v.toString(16), type: typeName(v), num: pyNumber(v), truthy: pyTruthy(v) } : null;
    });
    return { ok: true, attrs: out };
  } catch (e) { return { ok: false, error: String(e) }; }
};
