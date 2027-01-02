// Host-side unit test for tools/bulletspeed_helper.js + tools/bulletspeed_probe.js.
// Simulates the real-device heap layout observed on iPad13,4 / v20.0 (2027-01-02):
//   PlayerCombatAvatar instance dict only has `model`; asiocore props hold
//   `cur_weapon_guid` (libc++ std::string), `last_gun_guid`, `equip_mgr` (CEquipmentMgr*);
//   BattleRoyaleModel managed-dict holds `_current_weapon_guid`, `weapon_dict` (dict), `cur_weapon_info`.
// Run: node tools/test_bulletspeed_helper.js
'use strict';
const fs = require('fs');
const path = require('path');
const vm = require('vm');

const BUF = new ArrayBuffer(2 << 20);
const DV = new DataView(BUF);
const w8 = (a, v) => DV.setUint8(a, v & 0xff);
const w32 = (a, v) => DV.setUint32(a, v >>> 0, true);
const w64 = (a, v) => { DV.setUint32(a, v >>> 0, true); DV.setUint32(a + 4, Math.floor(v / 4294967296), true); };
let nextAddr = 0x10000;
const alloc = n => { const a = nextAddr; nextAddr += Math.ceil(n / 16) * 16; return a; };
const types = new Map(), objTp = new Map();
const makeType = (name, flags, basicsize, dictoffset) => { const tp = alloc(0x200); const info = { tp, name, flags, basicsize, dictoffset, tpDict: 0x5555, htKeys: 0 }; types.set(tp, info); return info; };
const T_CP = makeType('PlayerCombatAvatar', 0x5600, 40, 16);
const T_GENV = makeType('ClientEnv', 0x5600, 40, 16);
const T_MODEL = makeType('BattleRoyaleModel', 0x561C, 40, -1);
const T_MGR = makeType('CEquipmentMgr', 0x5600, 40, 16);
const T_EQUIP = makeType('CEquipment', 0x5600, 40, 16);
const T_WINFO = makeType('WeaponInfo', 0x5600, 40, 16);
const T_INT = makeType('int', 0x5600, 28, -1), T_FLOAT = makeType('float', 0x5600, 24, -1), T_STR = makeType('str', 0x5600, 48, -1);
const T_DICT = makeType('dict', 0x5600, 48, -1);

const pyVals = new Map(), names = new Map();
let nextScalar = 0x90000;
const pyInt = n => { const p = nextScalar; nextScalar += 16; objTp.set(p, T_INT.tp); pyVals.set(p, n); return p; };
const pyFloat = n => { const p = nextScalar; nextScalar += 16; objTp.set(p, T_FLOAT.tp); pyVals.set(p, n); return p; };
const pyStr = s => { const p = nextScalar; nextScalar += 16; objTp.set(p, T_STR.tp); pyVals.set(p, s); return p; };
const key = s => { const p = pyStr(s); names.set(p, s); return p; };

function makeObj(tp, managed) {
  const base = alloc(0x140);
  const obj = managed ? base + 0x20 : base;
  objTp.set(obj, tp);
  w64(obj + 8, tp);
  return obj;
}
function makeDict(entries) {
  const d = alloc(0x40); objTp.set(d, T_DICT.tp);
  const n = entries.length;
  let log2i = 0; while ((1 << log2i) < Math.max(2, n * 2)) log2i++;
  const keys = alloc(0x40 + (1 << log2i) + n * 16 + 0x20);
  w8(keys + 0x09, log2i); w8(keys + 0x0a, 1); w64(keys + 0x18, n);
  const ea = keys + 0x20 + (1 << log2i);
  for (let i = 0; i < n; i++) {
    w64(ea + i * 16, key(entries[i][0]));
    w64(ea + i * 16 + 8, entries[i][1]);
  }
  w64(d + 0x10, n); w64(d + 0x20, keys); w64(d + 0x28, 0);
  return d;
}
const instRegistry = new Map();
function setDictOn(obj, entries) {
  const d = makeDict(entries);
  w64(obj + 16, d);
  instRegistry.set(obj, new Map(entries));
  return d;
}
function setManagedDictOn(obj, entries) {
  const d = makeDict(entries);
  w64(obj - 0x18, d);
  instRegistry.set(obj, new Map(entries));
  return d;
}
function dictObj(entries) { const d = makeDict(entries); instRegistry.set(d, new Map(entries)); return d; }
function cppString(s) {
  const bytes = Buffer.from(s, 'utf8');
  const data = alloc(bytes.length + 8);
  for (let i = 0; i < bytes.length; i++) w8(data + i, bytes[i]);
  w8(data + bytes.length, 0);
  const p = alloc(0x28);
  w64(p, data); w64(p + 8, bytes.length); w8(p + 0x17, 0x80);
  return p;
}
const toDictEntries = o => Object.keys(o).map(k => [k, typeof o[k] === 'string' ? pyStr(o[k]) : (Number.isInteger(o[k]) ? pyInt(o[k]) : pyFloat(o[k]))]);

// ---- heap: M4A1 + AK-47 ----
const genv = makeObj(T_GENV.tp, false);
const cp = makeObj(T_CP.tp, false);
const model = makeObj(T_MODEL.tp, true);
const GUID1 = 'azfoAkIaqQ+IDI7e', GUID2 = 'BBBBBBBBBBBBBBBB';
const eqM4 = { bullet_speed: 880.0, original_shoot_speed: 500.0, air_damping: 0.0, gravity: 12.0, shoot_speed: 0.084, capacity: 32, gun_type: 1, model_id: 11003, item_id: 3, sight_graph: 'm4_Sight.graph', id: 3 };
const eqAK = { bullet_speed: 715.0, original_shoot_speed: 600.0, gravity: 12.0, air_damping: 0.0, shoot_speed: 0.1, capacity: 30, gun_type: 1, model_id: 11001, item_id: 198 };
const protoM4 = dictObj(toDictEntries(eqM4));
const itemProtoM4 = dictObj([['name', pyStr('M4A1')], ['short_desc', pyStr('5.56mm')], ['item_id', pyInt(3)]]);
const protoAK = dictObj(toDictEntries(eqAK));
const winfo1 = makeObj(T_WINFO.tp, false);
setDictOn(winfo1, [['weapon_guid', pyStr(GUID1)], ['equip_proto', protoM4], ['proto', itemProtoM4], ['ammo', pyInt(42)], ['ammo_extra', pyInt(65)]]);
const winfo2 = makeObj(T_WINFO.tp, false);
setDictOn(winfo2, [['weapon_guid', pyStr(GUID2)], ['equip_proto', protoAK], ['ammo', pyInt(10)]]);
const weaponDict = dictObj([[GUID1, winfo1], [GUID2, winfo2]]);
setManagedDictOn(model, [['_current_weapon_guid', pyStr(GUID1)], ['weapon_dict', weaponDict], ['cur_weapon_info', winfo1], ['gun_type', pyInt(2)], ['is_shooting_pose', pyInt(0)]]);

const mgr = makeObj(T_MGR.tp, false);
const equip1 = makeObj(T_EQUIP.tp, false);
setDictOn(equip1, [['guid', pyStr(GUID1)], ['item_id', pyInt(3)], ['equip_proto', protoM4], ['proto', itemProtoM4], ['ammo', pyInt(42)]]);
const equip2 = makeObj(T_EQUIP.tp, false);
setDictOn(equip2, [['guid', pyStr(GUID2)], ['item_id', pyInt(198)], ['equip_proto', protoAK]]);
const equipDict = dictObj([[GUID1, equip1], [GUID2, equip2]]);
setDictOn(mgr, [['equip_dict', equipDict]]);
setDictOn(cp, [['model', model]]);
setDictOn(genv, [['combat_player', cp], ['player', 0], ['space', 0], ['camera', 0]]);

function buildProps(E, props) {
  const n = props.length;
  const ds = alloc(0x40), shared = alloc(0x40), P1 = alloc(0x40), P2 = alloc(0x40), P3 = alloc(0x40);
  w64(E + 0x20, ds); w64(ds + 0x20, shared); w64(shared + 0x10, P1);
  const arr = alloc(n * 16 + 16), V = alloc(0x40);
  w64(P1 + 0x18, V); w64(V + 0x18, arr); w64(V + 0x20, arr + n * 16);
  w64(P1 + 0x00, P2); w64(P2 + 0x20, P3);
  const nb = 8, buckets = alloc(nb * 8);
  w64(P3 + 0x08, 0x5555); w64(P3 + 0x10, buckets); w64(P3 + 0x18, nb); w64(P3 + 0x28, n);
  for (let i = 0; i < nb; i++) w64(buckets + i * 8, 0);
  for (let i = 0; i < n; i++) {
    const p = props[i];
    w64(arr + i * 16, p.payload); w8(arr + i * 16 + 8, p.tag);
    const node = alloc(0x40);
    w64(node + 0x08, i + 1); w64(node + 0x10, key(p.name));
    const pi = alloc(0x40); w32(pi + 0, i); w32(pi + 4, 0);
    const td = alloc(0x20); w8(td + 8, p.tag === 3 ? 3 : 2); w64(pi + 0x30, td);
    w64(node + 0x18, pi); w64(buckets + i * 8, node);
  }
}
buildProps(cp, [
  { name: 'cur_weapon_guid', tag: 2, payload: cppString(GUID1) },
  { name: 'last_gun_guid', tag: 2, payload: cppString(GUID1) },
  { name: 'equip_mgr', tag: 3, payload: mgr }
]);

// ---- KnivesESP globals used by helper/probe ----
globalThis.isPtr = p => typeof p === 'number' && isFinite(p) && p > 0x1000 && p <= 0x7fffffffff;
globalThis.blob = (a, len) => { if (!isPtr(a) || !(len > 0) || a + len > BUF.byteLength) return null; return new Uint8Array(BUF, a, len); };
globalThis.u8 = a => { try { return DV.getUint8(a); } catch (e) { return null; } };
globalThis.u16 = a => { try { return DV.getUint16(a, true); } catch (e) { return null; } };
globalThis.u32 = a => { try { return DV.getUint32(a, true); } catch (e) { return null; } };
globalThis.s32 = a => { try { return DV.getInt32(a, true); } catch (e) { return null; } };
globalThis.u64 = a => { try { return DV.getUint32(a, true) + DV.getUint32(a + 4, true) * 4294967296; } catch (e) { return null; } };
globalThis.s64 = a => { try { return DV.getUint32(a, true) + DV.getInt32(a + 4, true) * 4294967296; } catch (e) { return null; } };
globalThis.le32 = (b, o) => (b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24)) >>> 0;
globalThis.le64 = (b, o) => le32(b, o) + le32(b, o + 4) * 4294967296;
globalThis.typeInfo = obj => { const tp = objTp.get(obj); if (!tp) return null; return types.get(tp) || null; };
globalThis.typeName = obj => { const t = typeInfo(obj); return t ? t.name : ''; };
globalThis.pyNumber = p => { const t = typeInfo(p); if (!t) return null; if (t.name === 'int' || t.name === 'float') return pyVals.has(p) ? pyVals.get(p) : null; return null; };
globalThis.pyUnicode = (p) => { const t = typeInfo(p); if (!t || t.name !== 'str') return null; return pyVals.has(p) ? pyVals.get(p) : null; };
globalThis.keyNameOf = p => names.has(p) ? names.get(p) : null;
globalThis.objTypeName = p => typeName(p) || '?';
globalThis.instanceCollect = (obj, wanted, out) => { const m = instRegistry.get(obj); if (!m) return 0; let n = 0; for (const k of wanted) { if (m.has(k)) { out[k] = { v: m.get(k) }; n++; } } return n; };
globalThis.slotGet = sl => sl && sl.v !== undefined ? sl.v : null;
globalThis.py = { ok: true, genv, slots: { combat_player: { v: cp }, player: 0, space: 0, camera: 0 } };
globalThis.BASE = 0x100000000; globalThis.PID = 123;
globalThis.cstr = a => { let s = ''; for (let i = 0; i < 64; i++) { const c = u8(a + i); if (!c) break; s += String.fromCharCode(c); } return s; };

vm.runInThisContext(fs.readFileSync(path.join(__dirname, 'bulletspeed_helper.js'), 'utf8'), { filename: 'bulletspeed_helper.js' });
vm.runInThisContext(fs.readFileSync(path.join(__dirname, 'bulletspeed_probe.js'), 'utf8'), { filename: 'bulletspeed_probe.js' });

let fails = 0, passes = 0;
function ok(cond, name, extra) { if (cond) { passes++; } else { fails++; console.log('FAIL:', name, extra === undefined ? '' : JSON.stringify(extra)); } }
function resetCache() { __bsw.cache = { guid: '', at: 0, info: null }; __bsw.equipMgr = 0; __bsw.equipDictCandidates = null; __bsw.model = 0; }

// 1) model.weapon_dict path (device-observed layout)
resetCache();
let info = __bsBulletSpeedInfo();
ok(info.ok === true, 'model path ok', info);
ok(info.bulletSpeed === 880 && info.originalShootSpeed === 500, 'M4A1 speed 880/500', info);
ok(info.weaponName === 'M4A1' && info.weaponId === '3', 'M4A1 name/id', info);
ok(info.source === 'equip_proto.bullet_speed' && info.guid === GUID1, 'M4A1 source/guid', info);
let prov = autoAimWeaponBulletSpeedProvider({});
ok(prov && prov.speed === 880 && prov.weapon === 'M4A1' && prov.weaponId === '3' && prov.source === 'equip_proto.bullet_speed', 'provider shape', prov);

// 2) switch to GUID2 (AK-47): model._current_weapon_guid changes; stale prop/cur_weapon_info must not win
setManagedDictOn(model, [['_current_weapon_guid', pyStr(GUID2)], ['weapon_dict', weaponDict], ['cur_weapon_info', winfo1], ['gun_type', pyInt(2)]]);
resetCache();
info = __bsBulletSpeedInfo();
ok(info.ok && info.bulletSpeed === 715 && info.originalShootSpeed === 600 && info.weaponName === 'AK-47' && info.weaponId === '198', 'switch AK-47', info);

// 3) field switching
__bsSetSpeedField('original_shoot_speed');
info = __bsBulletSpeedInfo();
ok(info.ok && info.field === 'original_shoot_speed' && info.bulletSpeed === 600 && info.source === 'equip_proto.original_shoot_speed', 'original_shoot_speed field', info);
__bsSetSpeedField('bullet_speed');

// 4) prop.equip_mgr -> equip_dict path
setManagedDictOn(model, [['_current_weapon_guid', pyStr(GUID1)]]);
resetCache();
info = __bsBulletSpeedInfo();
ok(info.ok && info.bulletSpeed === 880 && info.sourcePath.indexOf('equip_mgr.') === 0, 'equip_mgr path', info);

// 5) table fallback when WeaponInfo has no equip_proto but has item_id
const winfo3 = makeObj(T_WINFO.tp, false);
setDictOn(winfo3, [['weapon_guid', pyStr(GUID1)], ['item_id', pyInt(3)]]);
const weaponDict3 = dictObj([[GUID1, winfo3]]);
setManagedDictOn(model, [['_current_weapon_guid', pyStr(GUID1)], ['weapon_dict', weaponDict3], ['cur_weapon_info', winfo3]]);
buildProps(cp, [{ name: 'cur_weapon_guid', tag: 2, payload: cppString(GUID1) }]);
resetCache();
info = __bsBulletSpeedInfo();
ok(info.ok && info.bulletSpeed === 880 && info.weaponName === 'M4A1' && info.source === 'table.bullet_speed', 'table fallback', info);

// 6) probe diagnostics on device layout (restore model with weapon_dict)
setManagedDictOn(model, [['_current_weapon_guid', pyStr(GUID1)], ['weapon_dict', weaponDict], ['cur_weapon_info', winfo1]]);
const mw = __bsModelWeaponProbe(model, 4);
ok(mw.ok === true && mw.weaponDict && mw.weaponDict.entries && mw.weaponDict.entries.length === 2, 'probe modelWeapon weapon_dict', mw && mw.weaponDict && mw.weaponDict.entries && mw.weaponDict.entries.length);
ok(mw.curWeaponInfo && mw.curWeaponInfo.type === 'WeaponInfo' && mw.curWeaponInfo.info.proto.bullet_speed === 880, 'probe modelWeapon cur_weapon_info', mw.curWeaponInfo);
const emb = __bsReadEquip(winfo1);
ok(emb.proto && emb.proto.bullet_speed === 880 && emb.weaponName === 'M4A1', 'probe readEquip WeaponInfo', emb);
const tableN = __bswWeaponTable && __bswWeaponTable.rows && __bswWeaponTable.rows.length;
ok(tableN === 358, 'embedded table rows 358', tableN);

console.log('bulletspeed helper test: ' + passes + ' PASS, ' + fails + ' FAIL');
process.exit(fails ? 1 : 0);
