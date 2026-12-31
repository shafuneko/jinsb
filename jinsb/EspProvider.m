// EspProvider.m - see EspProvider.h.
//
// All reads go through jinsb_engine_read_fast() (read-only, cached pmap context). No writes happen here.
// The Python object reader implements the CPython 3.14 layout verified in grampus report 67:
//   PyObject: ob_refcnt +0, ob_type +8; PyTypeObject: tp_name +0x18, tp_basicsize +0x20, tp_flags +0xA8,
//   tp_dict +0x108, tp_dictoffset +0x120; PyHeapTypeObject ht_cached_keys +0x370; PyDictObject: ma_used +0x10,
//   ma_keys +0x20, ma_values +0x28; PyDictKeysObject: dk_log2_size +0x08, dk_log2_index_bytes +0x09,
//   dk_kind +0x0A, dk_nentries +0x18; entries at keys+0x20+(1<<log2_index_bytes); kind 0: 24B {hash,key,value},
//   kind 1/2: 16B {key,value}; split/managed values in PyDictValues {capacity+0, size+1, embedded+2, valid+3,
//   values+8}. Managed dict pointer at obj-0x18; inline values at obj+tp_basicsize with keys at type+0x370;
//   legacy dict pointer at obj+tp_dictoffset.
#import <Foundation/Foundation.h>
#import "MemoryEngine.h"
#import "EspProvider.h"
#include <math.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ESP_RVA_ENGINE_GLOBAL   0x6E6C968ULL
#define ESP_RVA_PY_RUNTIME      0x6CDB9C0ULL
#define ESP_PY_VERSION_WANTED   0x030E00F0ULL
#define ESP_PI                  3.14159265358979323846f
#define ESP_USER_MIN            0x1000ULL
#define ESP_USER_MAX            0x7fffffffffULL
#define ESP_NEW_AVATAR_BUDGET   1          // new avatar attribute dicts scanned per update (avoids one long stall)
#define ESP_PY_IMAGE_CAP        2048

static EspProviderStatus gStatus;
static EspEntity gEntities[ESP_MAX_ENTITIES];
static int gEntityCount;
static int gDemo;
static int gForceResolve;
static double gLastGenvTry, gLastBaseValidate, gLastPidLookup, gLastPlayerResolve;
static double gLastSpaceScan, gLastPlayerScan;

// ------------------------------------------------------------------------------------------------------------
// Read helpers (counted, read-only)
// ------------------------------------------------------------------------------------------------------------

static int esp_is_user_ptr(uint64_t p) { return p >= ESP_USER_MIN && p <= ESP_USER_MAX; }

static int esp_rd(uint64_t addr, void *out, size_t len) {
    if (!out || !len) return 0;
    gStatus.reads++;
    if (!addr || addr < ESP_USER_MIN) { gStatus.readFailures++; return 0; }
    if (jinsb_engine_read_fast((pid_t)gStatus.pid, addr, out, len, NULL)) return 1;
    gStatus.readFailures++;
    return 0;
}

static int esp_rd_u64(uint64_t addr, uint64_t *out) { return esp_rd(addr, out, 8); }
static int esp_rd_u32(uint64_t addr, uint32_t *out) { return esp_rd(addr, out, 4); }
static int esp_rd_u8(uint64_t addr, uint8_t *out) { return esp_rd(addr, out, 1); }
static int esp_rd_f32(uint64_t addr, float *out) { return esp_rd(addr, out, 4); }
static int esp_rd_f64(uint64_t addr, double *out) { return esp_rd(addr, out, 8); }

static int esp_cstr(uint64_t addr, char *out, size_t outSize) {
    if (!out || outSize == 0) return 0;
    out[0] = 0;
    if (!esp_is_user_ptr(addr)) return 0;
    char buf[80];
    size_t want = outSize - 1;
    if (want > sizeof buf - 1) want = sizeof buf - 1;
    if (!esp_rd(addr, buf, want)) return 0;
    buf[want] = 0;
    size_t n = 0;
    while (n < want && buf[n]) { out[n] = buf[n]; n++; }
    out[n] = 0;
    return 1;
}

// ------------------------------------------------------------------------------------------------------------
// CPython 3.14 object reader
// ------------------------------------------------------------------------------------------------------------

typedef struct {
    uint64_t tp;
    char name[40];
    uint64_t flags;
    int64_t basicsize;
    int64_t dictoffset;
    uint64_t tpDict;
    uint64_t htCachedKeys;
} EspPyType;

#define ESP_TYPE_CACHE 32
static EspPyType gTypeCache[ESP_TYPE_CACHE];
static int gTypeCacheCount;

static int esp_py_type(uint64_t obj, EspPyType *out) {
    uint64_t tp = 0;
    if (!esp_is_user_ptr(obj) || !out) return 0;
    if (!esp_rd(obj + 8, &tp, 8) || !esp_is_user_ptr(tp)) return 0;
    for (int i = 0; i < gTypeCacheCount; i++) {
        if (gTypeCache[i].tp == tp) { *out = gTypeCache[i]; return 1; }
    }
    EspPyType t;
    memset(&t, 0, sizeof t);
    t.tp = tp;
    uint64_t namePtr = 0;
    if (!esp_rd(tp + 0x18, &namePtr, 8) || !esp_is_user_ptr(namePtr)) return 0;
    if (!esp_cstr(namePtr, t.name, sizeof t.name)) return 0;
    if (!esp_rd(tp + 0xA8, &t.flags, 8)) return 0;
    if (!esp_rd(tp + 0x20, &t.basicsize, 8)) return 0;
    if (!esp_rd(tp + 0x120, &t.dictoffset, 8)) return 0;
    if (!esp_rd(tp + 0x108, &t.tpDict, 8)) t.tpDict = 0;
    t.htCachedKeys = 0;
    if ((t.flags & 0x10) && (t.flags & 0x200)) {
        if (!esp_rd(tp + 0x370, &t.htCachedKeys, 8)) t.htCachedKeys = 0;
    }
    if (gTypeCacheCount < ESP_TYPE_CACHE) gTypeCache[gTypeCacheCount++] = t;
    *out = t;
    return 1;
}

static int esp_py_type_name(uint64_t obj, char *out, size_t outSize) {
    EspPyType t;
    if (!out || outSize == 0) return 0;
    out[0] = 0;
    if (!esp_py_type(obj, &t)) return 0;
    snprintf(out, outSize, "%s", t.name);
    return 1;
}

static size_t esp_utf8_put(char *out, size_t outSize, size_t pos, uint32_t cp) {
    if (cp <= 0x7F) {
        if (pos + 1 < outSize) out[pos++] = (char)cp;
    } else if (cp <= 0x7FF) {
        if (pos + 2 < outSize) {
            out[pos++] = (char)(0xC0 | (cp >> 6));
            out[pos++] = (char)(0x80 | (cp & 0x3F));
        }
    } else if (cp <= 0xFFFF) {
        if (pos + 3 < outSize) {
            out[pos++] = (char)(0xE0 | (cp >> 12));
            out[pos++] = (char)(0x80 | ((cp >> 6) & 0x3F));
            out[pos++] = (char)(0x80 | (cp & 0x3F));
        }
    } else if (cp <= 0x10FFFF) {
        if (pos + 4 < outSize) {
            out[pos++] = (char)(0xF0 | (cp >> 18));
            out[pos++] = (char)(0x80 | ((cp >> 12) & 0x3F));
            out[pos++] = (char)(0x80 | ((cp >> 6) & 0x3F));
            out[pos++] = (char)(0x80 | (cp & 0x3F));
        }
    }
    return pos;
}

// Decode a PyUnicodeObject into UTF-8. Returns 1 on success (including empty strings).
static int esp_py_unicode(uint64_t ptr, char *out, size_t outSize) {
    if (!out || outSize == 0) return 0;
    out[0] = 0;
    if (!esp_is_user_ptr(ptr)) return 0;
    uint8_t hdr[0x18];
    if (!esp_rd(ptr + 0x10, hdr, sizeof hdr)) return 0;
    int64_t len = 0;
    uint32_t state = 0;
    memcpy(&len, hdr, 8);
    memcpy(&state, hdr + 0x10, 4);
    if (len < 0 || len > 1024) return 0;
    int kind = (int)((state >> 2) & 7);
    int compact = (int)((state >> 5) & 1);
    int ascii = (int)((state >> 6) & 1);
    if (kind != 1 && kind != 2 && kind != 4) return 0;
    uint64_t dataAddr = 0;
    if (compact && ascii) { dataAddr = ptr + 0x28; kind = 1; }
    else if (compact) { dataAddr = ptr + 0x38; }
    else {
        if (!esp_rd(ptr + 0x38, &dataAddr, 8) || !esp_is_user_ptr(dataAddr)) return 0;
    }
    if (len == 0) { out[0] = 0; return 1; }
    size_t need = (size_t)len * (size_t)kind;
    if (need > ESP_PY_IMAGE_CAP) return 0;
    uint8_t raw[ESP_PY_IMAGE_CAP];
    if (!esp_rd(dataAddr, raw, need)) return 0;
    size_t pos = 0;
    for (int64_t i = 0; i < len; i++) {
        uint32_t cp = 0;
        if (kind == 1) cp = raw[i];
        else if (kind == 2) {
            uint16_t u = 0;
            memcpy(&u, raw + 2 * i, 2);
            cp = u;
            if (cp >= 0xD800 && cp <= 0xDBFF && i + 1 < len) {
                uint16_t u2 = 0;
                memcpy(&u2, raw + 2 * (i + 1), 2);
                if (u2 >= 0xDC00 && u2 <= 0xDFFF) {
                    cp = 0x10000 + (((cp - 0xD800) << 10) | (u2 - 0xDC00));
                    i++;
                }
            }
        } else {
            memcpy(&cp, raw + 4 * i, 4);
        }
        pos = esp_utf8_put(out, outSize, pos, cp);
        if (pos + 5 >= outSize) break;
    }
    out[pos] = 0;
    return 1;
}

// Fast equality for ASCII dict keys: one read for most keys (header + inline data in a 64-byte window).
static int esp_py_str_eq(uint64_t ptr, const char *target) {
    if (!esp_is_user_ptr(ptr) || !target) return 0;
    uint8_t buf[0x40];
    if (!esp_rd(ptr + 0x10, buf, sizeof buf)) return 0;
    uint64_t len = 0;
    uint32_t state = 0;
    memcpy(&len, buf, 8);
    memcpy(&state, buf + 0x10, 4);
    int kind = (int)((state >> 2) & 7);
    int compact = (int)((state >> 5) & 1);
    int ascii = (int)((state >> 6) & 1);
    size_t tlen = strlen(target);
    if (len == tlen && kind == 1 && compact && ascii) {
        if (len == 0) return target[0] == 0;
        if (len <= 40) return memcmp(buf + 0x18, target, tlen) == 0;
    }
    if (len > 80) return 0;
    char tmp[96];
    if (!esp_py_unicode(ptr, tmp, sizeof tmp)) return 0;
    return strcmp(tmp, target) == 0;
}

static int esp_py_long(uint64_t ptr, int64_t *out) {
    EspPyType t;
    if (!out || !esp_py_type(ptr, &t)) return 0;
    if (strcmp(t.name, "bool") == 0) {
        uint8_t b = 0;
        if (!esp_rd(ptr + 0x18, &b, 1)) return 0;
        *out = b ? 1 : 0;
        return 1;
    }
    if (strcmp(t.name, "int") != 0 && strcmp(t.name, "long") != 0) return 0;
    uint64_t tag = 0;
    if (!esp_rd(ptr + 0x10, &tag, 8)) return 0;
    uint64_t signCode = tag & 3;
    if (signCode == 1) { *out = 0; return 1; }
    if (signCode != 0 && signCode != 2) return 0;
    int sign = 1 - (int)signCode;
    int compact = tag < (2u << 3);
    int nd = compact ? 1 : (int)(tag / 8);
    if (nd < 1 || nd > 6) return 0;
    uint32_t digits[6];
    memset(digits, 0, sizeof digits);
    if (!esp_rd(ptr + 0x18, digits, (size_t)nd * 4)) return 0;
    uint64_t val = 0;
    for (int i = nd - 1; i >= 0; i--) val = (val << 30) | (uint64_t)(digits[i] & 0x3FFFFFFFu);
    *out = sign * (int64_t)val;
    return 1;
}

static int esp_py_number(uint64_t ptr, double *out) {
    EspPyType t;
    if (!out || !esp_py_type(ptr, &t)) return 0;
    if (strcmp(t.name, "float") == 0) return esp_rd_f64(ptr + 0x10, out);
    if (strcmp(t.name, "int") == 0 || strcmp(t.name, "long") == 0 || strcmp(t.name, "bool") == 0) {
        int64_t v = 0;
        if (!esp_py_long(ptr, &v)) return 0;
        *out = (double)v;
        return 1;
    }
    return 0;
}

static int esp_py_truthy(uint64_t ptr, int *out) {
    double v = 0;
    if (!out) return 0;
    if (esp_py_number(ptr, &v)) { *out = v != 0.0; return 1; }
    return 0;
}

// Reads a 3-element Python list/tuple of numbers. Returns 1 on success.
static int esp_py_vec3(uint64_t ptr, float out[3]) {
    EspPyType t;
    if (!esp_is_user_ptr(ptr) || !esp_py_type(ptr, &t)) return 0;
    int isList = strcmp(t.name, "list") == 0, isTuple = strcmp(t.name, "tuple") == 0;
    if (!isList && !isTuple) return 0;
    int64_t n = 0;
    uint64_t items = 0;
    if (!esp_rd(ptr + 0x10, &n, 8) || n < 3 || n > 16) return 0;
    if (isList) {
        if (!esp_rd(ptr + 0x18, &items, 8) || !esp_is_user_ptr(items)) return 0;
    } else {
        items = ptr + 0x18;
    }
    uint64_t elems[3] = {0, 0, 0};
    if (!esp_rd(items, elems, sizeof elems)) return 0;
    for (int i = 0; i < 3; i++) {
        double v = 0;
        if (!esp_py_number(elems[i], &v) || !isfinite(v)) return 0;
        out[i] = (float)v;
    }
    return 1;
}

// ---- dict scanning ----

typedef struct {
    int valid;
    uint64_t keyObj;
    uint64_t keySlot;
    uint64_t valSlot;
} EspSlot;

typedef int (*EspDictVisitFn)(void *ctx, int index, uint64_t keyPtr, uint64_t keySlot, uint64_t valSlot);

typedef struct {
    uint64_t keys;
    uint64_t values;
    int kind;
    int nentries;
    uint64_t entries;
} EspDictMeta;

static int esp_dict_keys_meta(uint64_t keys, EspDictMeta *m) {
    memset(m, 0, sizeof *m);
    m->keys = keys;
    if (!esp_is_user_ptr(keys)) return 0;
    uint8_t kh[0x28];
    if (!esp_rd(keys + 0x08, kh, sizeof kh)) return 0;
    int log2 = kh[1];
    int kind = kh[2];
    int64_t ne = 0;
    memcpy(&ne, kh + 0x10, 8);
    if (log2 < 0 || log2 > 20 || ne < 0 || ne > 200000) return 0;
    m->kind = kind;
    m->nentries = (int)ne;
    m->entries = keys + 0x20 + (1ULL << log2);
    return 1;
}

static int esp_pydict_meta(uint64_t dictPtr, EspDictMeta *m) {
    memset(m, 0, sizeof *m);
    if (!esp_is_user_ptr(dictPtr)) return 0;
    uint64_t hdr[4];
    if (!esp_rd(dictPtr + 0x10, hdr, sizeof hdr)) return 0;
    uint64_t keys = hdr[2], values = hdr[3];
    if (!keys) { m->keys = 0; m->nentries = 0; return 1; }
    if (!esp_dict_keys_meta(keys, m)) return 0;
    m->values = values;
    return 1;
}

// Iterate all (key, value) slots of a dict (combined kind 0/1, or split with valuesPtr). valuesPtr may be a
// PyDictValues (capacity+0, valid+3, entries+8) from ma_values or from inline values in the object.
static int esp_dict_iterate(uint64_t keysPtr, uint64_t valuesPtr, EspDictVisitFn fn, void *ctx) {
    EspDictMeta m;
    if (!esp_dict_keys_meta(keysPtr, &m)) return 0;
    int stride, keyOff, valOff, split = 0;
    if (valuesPtr || m.kind == 2) {
        split = 1; stride = 16; keyOff = 0; valOff = 0;
    } else if (m.kind == 0) {
        stride = 24; keyOff = 8; valOff = 16;
    } else if (m.kind == 1) {
        stride = 16; keyOff = 0; valOff = 8;
    } else {
        return 0;
    }
    int capacity = 0, valid = 0;
    if (split && valuesPtr) {
        uint8_t vh[4];
        if (!esp_rd(valuesPtr, vh, 4)) return 0;
        capacity = vh[0];
        valid = vh[3];
    }
    int total = m.nentries;
    if (total > 4096) total = 4096;
    const int chunkEntries = 256;
    uint8_t buf[256 * 24];
    for (int base = 0; base < total; base += chunkEntries) {
        int count = total - base;
        if (count > chunkEntries) count = chunkEntries;
        if (!esp_rd(m.entries + (uint64_t)base * (uint64_t)stride, buf, (size_t)count * (size_t)stride)) return 0;
        for (int j = 0; j < count; j++) {
            int index = base + j;
            uint64_t keyPtr = 0;
            memcpy(&keyPtr, buf + j * stride + keyOff, 8);
            if (!keyPtr) continue;
            uint64_t keySlot = m.entries + (uint64_t)index * (uint64_t)stride + (uint64_t)keyOff;
            uint64_t valSlot = 0;
            if (split) {
                if (valuesPtr && valid && index < capacity) valSlot = valuesPtr + 8 + 8 * (uint64_t)index;
            } else {
                valSlot = m.entries + (uint64_t)index * (uint64_t)stride + (uint64_t)valOff;
            }
            if (fn(ctx, index, keyPtr, keySlot, valSlot) == 0) return 1;
        }
    }
    return 1;
}

// Find one key in a dict-like mapping and record its key/value slot addresses.
typedef struct {
    const char *name;
    EspSlot slot;
    int found;
} EspFindCtx;

static int esp_find_cb(void *raw, int index, uint64_t keyPtr, uint64_t keySlot, uint64_t valSlot) {
    (void)index;
    EspFindCtx *c = raw;
    if (!valSlot) return 1;
    if (!esp_py_str_eq(keyPtr, c->name)) return 1;
    c->slot.valid = 1;
    c->slot.keyObj = keyPtr;
    c->slot.keySlot = keySlot;
    c->slot.valSlot = valSlot;
    c->found = 1;
    return 0;
}

static int esp_pydict_find(uint64_t dictPtr, const char *name, EspSlot *out) {
    EspDictMeta m;
    if (!esp_pydict_meta(dictPtr, &m)) return 0;
    if (!m.keys || m.nentries <= 0) return 0;
    EspFindCtx c;
    memset(&c, 0, sizeof c);
    c.name = name;
    if (!esp_dict_iterate(m.keys, m.values, esp_find_cb, &c)) return 0;
    if (c.found && out) *out = c.slot;
    return c.found;
}

static int esp_pydict_find_inline(uint64_t keysPtr, uint64_t valuesPtr, const char *name, EspSlot *out) {
    if (!keysPtr || !valuesPtr) return 0;
    EspFindCtx c;
    memset(&c, 0, sizeof c);
    c.name = name;
    if (!esp_dict_iterate(keysPtr, valuesPtr, esp_find_cb, &c)) return 0;
    if (c.found && out) *out = c.slot;
    return c.found;
}

// Collect a set of wanted attribute names from an object's instance dict with a single scan.
typedef struct {
    const char *const *wanted;
    int count;
    EspSlot *slots;
    unsigned int foundMask;
} EspCollectCtx;

static int esp_collect_cb(void *raw, int index, uint64_t keyPtr, uint64_t keySlot, uint64_t valSlot) {
    (void)index;
    EspCollectCtx *c = raw;
    if (!valSlot) return 1;
    char name[48];
    if (!esp_py_unicode(keyPtr, name, sizeof name)) return 1;
    for (int i = 0; i < c->count; i++) {
        if (!c->wanted[i]) continue;
        if (strcmp(name, c->wanted[i]) == 0) {
            if (!(c->foundMask & (1u << i))) {
                EspSlot *s = &c->slots[i];
                memset(s, 0, sizeof *s);
                s->valid = 1;
                s->keyObj = keyPtr;
                s->keySlot = keySlot;
                s->valSlot = valSlot;
                c->foundMask |= (1u << i);
            }
            break;
        }
    }
    return 1;
}

static unsigned int esp_instance_collect(uint64_t obj, const char *const *wanted, int count, EspSlot *slots) {
    EspCollectCtx c;
    memset(&c, 0, sizeof c);
    c.wanted = wanted;
    c.count = count;
    c.slots = slots;
    EspPyType t;
    if (!esp_py_type(obj, &t)) return 0;
    if ((t.flags & 0x10) != 0) {                    // Py_TPFLAGS_MANAGED_DICT
        uint64_t d = 0;
        if (esp_rd(obj - 0x18, &d, 8) && esp_is_user_ptr(d)) {
            EspDictMeta m;
            if (!esp_pydict_meta(d, &m)) return 0;
            if (m.keys && m.nentries > 0) esp_dict_iterate(m.keys, m.values, esp_collect_cb, &c);
            return c.foundMask;
        }
        if ((t.flags & 0x04) != 0) {                // Py_TPFLAGS_INLINE_VALUES
            uint64_t keys = t.htCachedKeys;
            uint64_t values = obj + (uint64_t)t.basicsize;
            if (keys && esp_is_user_ptr(values)) esp_dict_iterate(keys, values, esp_collect_cb, &c);
        }
        return c.foundMask;
    }
    if (t.dictoffset > 0 && t.dictoffset < 0x10000) {   // legacy dict pointer at obj + tp_dictoffset
        uint64_t d = 0;
        if (esp_rd(obj + (uint64_t)t.dictoffset, &d, 8) && esp_is_user_ptr(d)) {
            EspDictMeta m;
            if (!esp_pydict_meta(d, &m)) return 0;
            if (m.keys && m.nentries > 0) esp_dict_iterate(m.keys, m.values, esp_collect_cb, &c);
        }
    }
    return c.foundMask;
}

// Validate a cached slot (the key object must still sit in the key slot) and read the value pointer.
static int esp_slot_get(const EspSlot *s, uint64_t *value) {
    if (!s || !s->valid || !s->keyObj || !s->keySlot || !s->valSlot || !value) return 0;
    uint64_t k = 0, v = 0;
    if (!esp_rd(s->keySlot, &k, 8) || k != s->keyObj) return 0;
    if (!esp_rd(s->valSlot, &v, 8) || !v) return 0;
    *value = v;
    return 1;
}

static int esp_slot_ptr(const EspSlot *s) { return s && s->valid; }

// ------------------------------------------------------------------------------------------------------------
// Entity attribute slots and cache
// ------------------------------------------------------------------------------------------------------------

enum {
    EA_IN_TEAM = 0, EA_ORI_NAME, EA_MODEL, EA_POSITION, EA_POS, EA_NAME, EA_PLAYER_NAME, EA_NICKNAME,
    EA_HEALTH, EA_HP, EA_MAX_HEALTH, EA_MAX_HP, EA_TEAM, EA_TEAM_ID, EA_FACTION,
    EA_IS_ROBOT, EA_ISROBOT, EA_ROBOT, EA_IS_BOT, EA_ISBOT, EA_IS_AVATAR, EA_IS_PLAYER,
    EA_COUNT
};
static const char *const kEntAttrs[EA_COUNT] = {
    "is_in_team", "ori_name", "model", "position", "pos", "name", "player_name", "nickname",
    "health", "hp", "max_health", "max_hp", "team", "team_id", "faction",
    "is_robot", "IsRobot", "robot", "is_bot", "IsBot", "IsAvatar", "IsPlayer"
};
static const unsigned int kEntAttrMaskBits[EA_COUNT] = {
    ESP_ATTR_IN_TEAM, ESP_ATTR_ORI_NAME, ESP_ATTR_MODEL, ESP_ATTR_POSITION, ESP_ATTR_POSITION,
    ESP_ATTR_NAME, ESP_ATTR_NAME, ESP_ATTR_NAME,
    ESP_ATTR_HEALTH, ESP_ATTR_HEALTH, ESP_ATTR_MAXHEALTH, ESP_ATTR_MAXHEALTH,
    ESP_ATTR_TEAM, ESP_ATTR_TEAM, ESP_ATTR_FACTION,
    ESP_ATTR_ROBOT, ESP_ATTR_ROBOT, ESP_ATTR_ROBOT, ESP_ATTR_ROBOT, ESP_ATTR_ROBOT,
    ESP_ATTR_AVATAR, ESP_ATTR_PLAYER
};

enum { GA_PLAYER = 0, GA_COMBAT_PLAYER, GA_SPACE, GA_COUNT };
static const char *const kGenvAttrs[GA_COUNT] = { "player", "combat_player", "space" };

enum { SA_AVATARS = 0, SA_ENTITIES, SA_COUNT };
static const char *const kSpaceAttrs[SA_COUNT] = { "avatars", "entities" };

enum { PA_POSITION = 0, PA_ID, PA_COUNT };
static const char *const kPlayerAttrs[PA_COUNT] = { "position", "id" };

typedef struct {
    int used;
    uint64_t avatar;
    uint64_t keyObj;
    int resolved;
    EspPyType type;
    char id[40];
    char typeName[32];
    EspSlot slots[EA_COUNT];
    EspSlot playerSlots[PA_COUNT];
    unsigned int foundMask;
    int inTeamKnown, inTeam;
    int hasTeam, team;
    int hasOriName;
    char oriName[32];
    int hasName;
    char name[48];
    int hasRobot;
    int isRobot;
    int hasAvatarFlag, isAvatarFlag, hasPlayerFlag, isPlayerFlag;
    int hasHealth, hasMaxHealth;
    double health, maxHealth;
    int hasPosition;
    EspVec3 world;
    int dynamicOK;
    uint64_t modelPtr;
    double lastStatic;
    double lastDynamic;
} EspEntCache;

static EspEntCache gEntCache[ESP_MAX_ENTITIES];

// Python / space / player state
static int gGenvOK;
static uint64_t gRuntime, gInterp, gBuiltins, gGenvObj;
static EspSlot gGenvSlots[GA_COUNT];
static unsigned int gGenvFound;
static EspSlot gSpaceSlots[SA_COUNT];
static unsigned int gSpaceFound;
static uint64_t gSpaceObj, gAvatarsDict;
static uint64_t gPlayerObj, gCombatPlayerObj;
static EspSlot gPlayerObjSlots[PA_COUNT];
static unsigned int gPlayerFound;
static uint64_t gPlayerObjCached;
static int gLocalPosOK;
static EspVec3 gLocalPos;
static double gMassResolveMs;

// collected avatar entries of the current update
static uint64_t gAvatarPtrs[ESP_MAX_ENTITIES];
static uint64_t gAvatarKeys[ESP_MAX_ENTITIES];
static int gAvatarCount;

// ------------------------------------------------------------------------------------------------------------
// Helpers
// ------------------------------------------------------------------------------------------------------------

static void esp_set_error(const char *fmt, ...) NS_FORMAT_FUNCTION(1, 2);
static void esp_set_error(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(gStatus.lastError, sizeof gStatus.lastError, fmt, ap);
    va_end(ap);
}

static void esp_clear_cache(void) {
    gGenvOK = 0;
    gRuntime = gInterp = gBuiltins = gGenvObj = 0;
    memset(gGenvSlots, 0, sizeof gGenvSlots);
    gGenvFound = 0;
    memset(gSpaceSlots, 0, sizeof gSpaceSlots);
    gSpaceFound = 0;
    gSpaceObj = 0;
    gAvatarsDict = 0;
    gPlayerObj = gCombatPlayerObj = 0;
    memset(gPlayerObjSlots, 0, sizeof gPlayerObjSlots);
    gPlayerFound = 0;
    gPlayerObjCached = 0;
    gLocalPosOK = 0;
    memset(gLocalPos, 0, sizeof gLocalPos);
    memset(gEntCache, 0, sizeof gEntCache);
    gTypeCacheCount = 0;
    memset(&gStatus.genvOK, 0, sizeof gStatus.genvOK);
    gLastGenvTry = 0;
    gLastPlayerResolve = 0;
    gLastSpaceScan = 0;
    gLastPlayerScan = 0;
}

static void esp_reset_entities(void) {
    gEntityCount = 0;
    gAvatarCount = 0;
}

static int esp_name_has_robot(const char *name) {
    if (!name) return 0;
    if (strstr(name, "Robot") || strstr(name, "robot")) return 1;
    if (strstr(name, "Bot") || strstr(name, "bot")) return 1;
    return 0;
}

static void esp_copy_name(char *dst, size_t dstSize, const char *src) {
    if (!dst || !dstSize) return;
    if (!src) { dst[0] = 0; return; }
    size_t n = strlen(src);
    if (n >= dstSize) n = dstSize - 1;
    memcpy(dst, src, n);
    dst[n] = 0;
}

// ------------------------------------------------------------------------------------------------------------
// Target / base / camera
// ------------------------------------------------------------------------------------------------------------

static void esp_resolve_target_and_base(double now) {
    if (!jinsb_engine_running()) {
        gStatus.engineReady = 0;
        gStatus.targetFound = 0;
        gStatus.baseOK = 0;
        gStatus.stage = ESP_STAGE_ENGINE;
        esp_set_error("KRW session is not running (run_exploit / run_exploit via MCP)");
        return;
    }
    gStatus.engineReady = 1;
    gStatus.stage = ESP_STAGE_TARGET;
    pid_t attached = jinsb_engine_attached_pid();
    NSDictionary *ts = jinsb_engine_target_status();
    int havePid = 0;
    int pid = 0;
    if (attached > 0 && [ts[@"name"] isKindOfClass:NSString.class] && [ts[@"name"] isEqualToString:@"Game"]) {
        pid = (int)attached;
        havePid = 1;
        esp_copy_name(gStatus.targetName, sizeof gStatus.targetName, "Game");
    } else {
        if (attached > 0 && [ts[@"name"] isKindOfClass:NSString.class]) {
            esp_copy_name(gStatus.targetName, sizeof gStatus.targetName, [(NSString *)ts[@"name"] UTF8String]);
        }
        if (now - gLastPidLookup >= 2.0 || gStatus.pid <= 0) {
            gLastPidLookup = now;
            NSString *err = nil;
            NSArray<NSDictionary *> *list = jinsb_engine_process_list(@"Game", &err);
            int found = 0;
            for (NSDictionary *e in list) {
                if ([e[@"name"] isKindOfClass:NSString.class] && [e[@"name"] isEqualToString:@"Game"]) {
                    pid = [e[@"pid"] intValue];
                    found = 1;
                    break;
                }
            }
            if (found) {
                havePid = 1;
                esp_copy_name(gStatus.targetName, sizeof gStatus.targetName, "Game");
            } else if (gStatus.pid > 0) {
                pid = gStatus.pid;     // keep the last known pid; reads will fail if the process is gone
                havePid = 1;
            }
        } else if (gStatus.pid > 0) {
            pid = gStatus.pid;
            havePid = 1;
        }
    }
    if (!havePid) {
        gStatus.targetFound = 0;
        gStatus.stage = ESP_STAGE_TARGET;
        esp_set_error("Game process not found (is 荒野行動 running?)");
        return;
    }
    if (pid != gStatus.pid) {
        gStatus.pid = pid;
        gStatus.baseOK = 0;
        gStatus.base = 0;
        esp_clear_cache();
    }
    gStatus.targetFound = 1;
    gStatus.stage = ESP_STAGE_BASE;

    // Validate the cached base once every second (cookie at _PyRuntime) before trusting it.
    if (gStatus.baseOK && now - gLastBaseValidate >= 1.0) {
        gLastBaseValidate = now;
        char cookie[8] = {0};
        if (!esp_rd(gStatus.base + ESP_RVA_PY_RUNTIME, cookie, 8) || memcmp(cookie, "xdebugpy", 8) != 0) {
            gStatus.baseOK = 0;
            gStatus.base = 0;
            esp_clear_cache();
        }
    }
    if (gStatus.baseOK) return;
    NSString *err = nil;
    NSDictionary *regions = jinsb_engine_regions((pid_t)gStatus.pid, &err);
    if (!regions) {
        esp_set_error("list_regions failed: %@", err ?: @"?");
        return;
    }
    uint64_t best = 0;
    for (NSDictionary *m in regions[@"modules"] ?: @[]) {
        NSString *name = m[@"name"];
        if (![name isKindOfClass:NSString.class]) continue;
        int isGame = [name isEqualToString:@"/Game"] || [name hasSuffix:@"/Game"];
        uint64_t start = [m[@"startNum"] isKindOfClass:NSNumber.class] ? [m[@"startNum"] unsignedLongLongValue] : 0;
        if (!start) {
            const char *s = [m[@"start"] isKindOfClass:NSString.class] ? [m[@"start"] UTF8String] : NULL;
            if (s) start = strtoull(s, NULL, 0);
        }
        if (isGame && start) { best = start; break; }
        if (!best && [m[@"isMain"] isKindOfClass:NSNumber.class] && [m[@"isMain"] boolValue] && start) best = start;
    }
    if (!best) {
        esp_set_error("/Game main module not found in regions");
        return;
    }
    gStatus.base = best;
    gStatus.baseOK = 1;
    gLastBaseValidate = now;
    esp_clear_cache();
}

static int esp_read_camera(void) {
    gStatus.camOK = 0;
    gStatus.camValid = 0;
    if (!gStatus.baseOK) return 0;
    uint64_t engine = 0, gameplay = 0, cplayer = 0, cam = 0;
    if (!esp_rd_u64(gStatus.base + ESP_RVA_ENGINE_GLOBAL, &engine) || !esp_is_user_ptr(engine)) {
        esp_set_error("ClientEngine* is NULL/unreadable at base+0x6E6C968");
        return 0;
    }
    if (!esp_rd_u64(engine + 0x40, &gameplay) || !esp_is_user_ptr(gameplay)) {
        esp_set_error("IGameplay* is NULL at engine+0x40");
        return 0;
    }
    if (!esp_rd_u64(gameplay + 0x58, &cplayer) || !esp_is_user_ptr(cplayer)) {
        esp_set_error("ClientPlayer* is NULL at gameplay+0x58");
        return 0;
    }
    if (!esp_rd_u64(cplayer + 0x248, &cam) || !esp_is_user_ptr(cam)) {
        esp_set_error("ICamera* is NULL at clientPlayer+0x248");
        return 0;
    }
    gStatus.enginePtr = engine;
    gStatus.gameplayPtr = gameplay;
    gStatus.clientPlayerPtr = cplayer;
    gStatus.cameraPtr = cam;
    uint8_t buf[0x58];
    if (!esp_rd(cam + 0x420, buf, sizeof buf)) {
        esp_set_error("camera fields unreadable at +0x420");
        return 0;
    }
    uint16_t w = 0, h = 0;
    memcpy(&w, buf + 0x00, 2);
    memcpy(&h, buf + 0x02, 2);
    gStatus.camW = w;
    gStatus.camH = h;
    gStatus.camFlag430 = buf[0x10];
    float mat[12];
    memcpy(mat, buf + 0x14, sizeof mat);
    float fov = 0, nearV = 0, farV = 0;
    memcpy(&fov, buf + 0x4C, 4);
    memcpy(&nearV, buf + 0x50, 4);
    memcpy(&farV, buf + 0x54, 4);
    float origin[3] = {0, 0, 0};
    if (!esp_rd(cam + 0x7C, origin, sizeof origin)) {
        esp_set_error("camera origin unreadable at +0x7C");
        return 0;
    }
    int finite = isfinite(fov) && isfinite(origin[0]) && isfinite(origin[1]) && isfinite(origin[2]);
    for (int i = 0; i < 12; i++) if (!isfinite(mat[i])) finite = 0;
    gStatus.camOK = 1;
    gStatus.camFov = fov;
    gStatus.camNear = nearV;
    gStatus.camFar = farV;
    gStatus.camOrigin.x = origin[0];
    gStatus.camOrigin.y = origin[1];
    gStatus.camOrigin.z = origin[2];
    memcpy(gStatus.camMatrix, mat, sizeof mat);
    int valid = finite && w > 0 && h > 0 && w <= 8192 && h <= 8192 && fov > 1.0f && fov < 179.0f;
    gStatus.camValid = valid;
    if (!valid) {
        esp_set_error("camera fields out of range (w=%d h=%d fov=%.2f finite=%d)", (int)w, (int)h, (double)fov, finite);
        return 0;
    }
    return 1;
}

static int esp_project(float wx, float wy, float wz, float *u, float *v, float *depth, int *inFront, float *dist) {
    if (!gStatus.camValid) return 0;
    const float *m = gStatus.camMatrix;
    float lx = wx - gStatus.camOrigin.x;
    float ly = wy - gStatus.camOrigin.y;
    float lz = wz - gStatus.camOrigin.z;
    if (dist) *dist = sqrtf(lx * lx + ly * ly + lz * lz);
    if (gStatus.camFlag430 == 1) return 0;
    float vx = lx * m[0] + ly * m[3] + lz * m[6];
    float vy = lx * m[1] + ly * m[4] + lz * m[7];
    float vz = lx * m[2] + ly * m[5] + lz * m[8];
    float av = fabsf(vz);
    if (av < 1e-3f) av = 1e-3f;
    float nx = vx / av, ny = vy / av;
    float w = (float)gStatus.camW, h = (float)gStatus.camH;
    float fovRad = gStatus.camFov * ESP_PI / 180.0f;
    float cot = 1.0f / tanf(fovRad * 0.5f);
    float px = 0.5f * (w + (h * nx) * cot);
    float py = 0.5f * (h - (h * ny) * cot);
    if (u) *u = px / w;
    if (v) *v = py / h;
    if (depth) *depth = av;
    if (inFront) *inFront = vz < 0.0f;
    return 1;
}

// ------------------------------------------------------------------------------------------------------------
// Python resolution
// ------------------------------------------------------------------------------------------------------------

static int esp_resolve_python(double now) {
    if (!gStatus.baseOK) return 0;
    if (gGenvOK) return 1;
    if (now - gLastGenvTry < 1.0) return 0;
    gLastGenvTry = now;
    double t0 = CFAbsoluteTimeGetCurrent();
    char cookie[8] = {0};
    if (!esp_rd(gStatus.base + ESP_RVA_PY_RUNTIME, cookie, 8) || memcmp(cookie, "xdebugpy", 8) != 0) {
        esp_set_error("bad _PyRuntime cookie at base+0x6CDB9C0");
        return 0;
    }
    uint64_t version = 0, headOff = 0, builtinsOff = 0;
    if (!esp_rd_u64(gStatus.base + ESP_RVA_PY_RUNTIME + 0x08, &version) || version != ESP_PY_VERSION_WANTED) {
        esp_set_error("CPython version mismatch at _PyRuntime+0x08: 0x%llx", (unsigned long long)version);
        return 0;
    }
    if (!esp_rd_u64(gStatus.base + ESP_RVA_PY_RUNTIME + 0x28, &headOff) || headOff < 0x100 || headOff > 0x10000) {
        esp_set_error("interpreters head offset invalid: 0x%llx", (unsigned long long)headOff);
        return 0;
    }
    if (!esp_rd_u64(gStatus.base + ESP_RVA_PY_RUNTIME + 0x70, &builtinsOff) || builtinsOff < 0x100 || builtinsOff > 0x10000) {
        esp_set_error("builtins offset invalid: 0x%llx", (unsigned long long)builtinsOff);
        return 0;
    }
    uint64_t interp = 0, builtins = 0;
    if (!esp_rd_u64(gStatus.base + ESP_RVA_PY_RUNTIME + headOff, &interp) || !esp_is_user_ptr(interp)) {
        esp_set_error("PyInterpreterState* unreadable");
        return 0;
    }
    if (!esp_rd_u64(interp + builtinsOff, &builtins) || !esp_is_user_ptr(builtins)) {
        esp_set_error("builtins dict unreadable");
        return 0;
    }
    char btype[40];
    if (!esp_py_type_name(builtins, btype, sizeof btype) || strcmp(btype, "dict") != 0) {
        esp_set_error("builtins is not a dict (%s)", btype);
        return 0;
    }
    EspSlot genvSlot;
    if (!esp_pydict_find(builtins, "genv", &genvSlot)) {
        esp_set_error("builtins['genv'] not found");
        return 0;
    }
    uint64_t genv = 0;
    if (!esp_slot_get(&genvSlot, &genv) || !esp_is_user_ptr(genv)) {
        esp_set_error("builtins['genv'] is NULL");
        return 0;
    }
    gRuntime = gStatus.base + ESP_RVA_PY_RUNTIME;
    gInterp = interp;
    gBuiltins = builtins;
    gGenvObj = genv;
    memset(gGenvSlots, 0, sizeof gGenvSlots);
    gGenvFound = esp_instance_collect(genv, kGenvAttrs, GA_COUNT, gGenvSlots);
    gStatus.runtimePtr = gRuntime;
    gStatus.interpPtr = interp;
    gStatus.builtinsPtr = builtins;
    gStatus.genvPtr = genv;
    if (!(gGenvFound & (1u << GA_SPACE)) && !(gGenvFound & (1u << GA_PLAYER))) {
        esp_set_error("genv instance attrs not found (mask=0x%x)", gGenvFound);
        return 0;
    }
    gGenvOK = 1;
    gStatus.genvOK = 1;
    gMassResolveMs += (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
    return 1;
}

static int esp_read_genv_pointers(void) {
    if (!gGenvOK) return 0;
    uint64_t v = 0;
    int ok = 0;
    if (gGenvFound & (1u << GA_PLAYER)) {
        if (esp_slot_get(&gGenvSlots[GA_PLAYER], &v)) { gPlayerObj = v; ok = 1; }
        else gGenvFound &= ~(1u << GA_PLAYER);
    }
    if (gGenvFound & (1u << GA_COMBAT_PLAYER)) {
        if (esp_slot_get(&gGenvSlots[GA_COMBAT_PLAYER], &v)) { gCombatPlayerObj = v; ok = 1; }
        else gGenvFound &= ~(1u << GA_COMBAT_PLAYER);
    }
    if (gGenvFound & (1u << GA_SPACE)) {
        if (esp_slot_get(&gGenvSlots[GA_SPACE], &v)) { if (v != gSpaceObj) { gSpaceObj = v; gSpaceFound = 0; gSpaceSlots[0].valid = 0; gAvatarsDict = 0; } ok = 1; }
        else gGenvFound &= ~(1u << GA_SPACE);
    }
    gStatus.playerObj = gPlayerObj;
    gStatus.combatPlayerObj = gCombatPlayerObj;
    gStatus.spaceObj = gSpaceObj;
    if (!(gGenvFound & ((1u << GA_SPACE) | (1u << GA_PLAYER)))) { gGenvOK = 0; gStatus.genvOK = 0; }
    return ok;
}

static int esp_read_avatars_dict(double now) {
    if (!gSpaceObj) return 0;
    if (!gSpaceFound || !(gSpaceFound & (1u << SA_AVATARS))) {
        if (now - gLastSpaceScan < 0.25) return 0;
        gLastSpaceScan = now;
        memset(gSpaceSlots, 0, sizeof gSpaceSlots);
        gSpaceFound = esp_instance_collect(gSpaceObj, kSpaceAttrs, SA_COUNT, gSpaceSlots);
        if (!(gSpaceFound & (1u << SA_AVATARS))) {
            esp_set_error("space.avatars not found");
            return 0;
        }
    }
    uint64_t av = 0;
    if (!esp_slot_get(&gSpaceSlots[SA_AVATARS], &av)) {
        gSpaceFound &= ~(1u << SA_AVATARS);
        esp_set_error("space.avatars slot changed");
        return 0;
    }
    if (!esp_is_user_ptr(av)) {
        esp_set_error("space.avatars is NULL");
        return 0;
    }
    gAvatarsDict = av;
    gStatus.avatarsDict = av;
    gStatus.spaceOK = 1;
    return 1;
}

// Local player position: genv.player (PlayerAvatar) -> position (Python list [x,y,z]).
static int esp_read_local_position(double now) {
    if (!gPlayerObj) { gLocalPosOK = 0; gStatus.posOK = 0; return 0; }
    if (gPlayerObjCached != gPlayerObj || !(gPlayerFound & (1u << PA_POSITION))) {
        if (now - gLastPlayerScan < 0.5 && gPlayerObjCached == gPlayerObj) return 0;
        gLastPlayerScan = now;
        gPlayerObjCached = gPlayerObj;
        memset(gPlayerObjSlots, 0, sizeof gPlayerObjSlots);
        gPlayerFound = esp_instance_collect(gPlayerObj, kPlayerAttrs, PA_COUNT, gPlayerObjSlots);
    }
    if (!(gPlayerFound & (1u << PA_POSITION))) { gLocalPosOK = 0; gStatus.posOK = 0; return 0; }
    uint64_t posPtr = 0;
    if (!esp_slot_get(&gPlayerObjSlots[PA_POSITION], &posPtr)) {
        gPlayerFound &= ~(1u << PA_POSITION);
        gLocalPosOK = 0; gStatus.posOK = 0;
        return 0;
    }
    float p[3];
    if (!esp_py_vec3(posPtr, p)) { gLocalPosOK = 0; gStatus.posOK = 0; return 0; }
    gLocalPos.x = p[0]; gLocalPos.y = p[1]; gLocalPos.z = p[2];
    gLocalPosOK = 1;
    gStatus.posOK = 1;
    gStatus.localPos = gLocalPos;
    return 1;
}

// ------------------------------------------------------------------------------------------------------------
// Avatar dict iteration
// ------------------------------------------------------------------------------------------------------------

typedef struct {
    int count;
    int totalEntries;
} EspAvatarCollect;

static int esp_avatar_cb(void *raw, int index, uint64_t keyPtr, uint64_t keySlot, uint64_t valSlot) {
    (void)index; (void)keySlot;
    EspAvatarCollect *c = raw;
    if (!valSlot) return 1;
    uint64_t valPtr = 0;
    if (!esp_rd_u64(valSlot, &valPtr) || !esp_is_user_ptr(valPtr)) return 1;
    c->totalEntries++;
    if (c->count < ESP_MAX_ENTITIES) {
        gAvatarPtrs[c->count] = valPtr;
        gAvatarKeys[c->count] = keyPtr;
        c->count++;
    }
    return 1;
}

static int esp_collect_avatars(void) {
    gAvatarCount = 0;
    if (!gAvatarsDict) return 0;
    EspDictMeta m;
    if (!esp_pydict_meta(gAvatarsDict, &m)) {
        esp_set_error("space.avatars is not a readable PyDictObject");
        return 0;
    }
    gStatus.avatarsKind = m.kind;
    gStatus.avatarsUsed = 0;
    gStatus.avatarsEntries = 0;
    gStatus.avatarsOK = 0;
    if (!m.keys || m.nentries <= 0) {
        gStatus.avatarsOK = 1;
        return 1;
    }
    // read ma_used for the report
    uint64_t hdr[4] = {0, 0, 0, 0};
    if (esp_rd(gAvatarsDict + 0x10, hdr, sizeof hdr)) gStatus.avatarsUsed = (int)hdr[0];
    EspAvatarCollect c;
    memset(&c, 0, sizeof c);
    if (!esp_dict_iterate(m.keys, m.values, esp_avatar_cb, &c)) {
        esp_set_error("avatars dict iteration failed");
        return 0;
    }
    gAvatarCount = c.count;
    gStatus.avatarsEntries = c.totalEntries;
    gStatus.avatarsOK = 1;
    return 1;
}

// ------------------------------------------------------------------------------------------------------------
// Per-avatar attribute reading
// ------------------------------------------------------------------------------------------------------------

static EspEntCache *esp_cache_for(uint64_t avatar) {
    for (int i = 0; i < ESP_MAX_ENTITIES; i++) if (gEntCache[i].used && gEntCache[i].avatar == avatar) return &gEntCache[i];
    for (int i = 0; i < ESP_MAX_ENTITIES; i++) {
        if (!gEntCache[i].used) {
            memset(&gEntCache[i], 0, sizeof gEntCache[i]);
            gEntCache[i].used = 1;
            gEntCache[i].avatar = avatar;
            return &gEntCache[i];
        }
    }
    return NULL;
}

static void esp_avatar_init(EspEntCache *c, uint64_t keyPtr) {
    c->resolved = 0;
    c->foundMask = 0;
    c->typeName[0] = 0;
    c->id[0] = 0;
    c->hasPosition = 0;
    c->dynamicOK = 0;
    c->inTeamKnown = c->hasTeam = c->hasOriName = c->hasName = c->hasRobot = 0;
    c->hasAvatarFlag = c->hasPlayerFlag = c->hasHealth = c->hasMaxHealth = 0;
    c->isRobot = c->isAvatarFlag = c->isPlayerFlag = c->inTeam = 0;
    c->team = 0;
    c->lastStatic = 0;
    c->lastDynamic = 0;
    c->keyObj = keyPtr;
    // id from the dict key (str or int)
    char tmp[48];
    if (keyPtr && esp_py_type_name(keyPtr, tmp, sizeof tmp)) {
        if (strcmp(tmp, "str") == 0) esp_py_unicode(keyPtr, c->id, sizeof c->id);
        else if (strcmp(tmp, "int") == 0) {
            int64_t v = 0;
            if (esp_py_long(keyPtr, &v)) snprintf(c->id, sizeof c->id, "%lld", (long long)v);
        }
    }
    if (!c->id[0]) snprintf(c->id, sizeof c->id, "av_%llx", (unsigned long long)c->avatar);
    if (esp_py_type(c->avatar, &c->type)) snprintf(c->typeName, sizeof c->typeName, "%s", c->type.name);
}

static void esp_avatar_resolve(EspEntCache *c) {
    if (c->resolved) return;
    memset(c->slots, 0, sizeof c->slots);
    c->foundMask = esp_instance_collect(c->avatar, kEntAttrs, EA_COUNT, c->slots);
    c->resolved = 1;
}

static void esp_avatar_static_update(EspEntCache *c, double now) {
    if (now - c->lastStatic < 0.5) return;
    c->lastStatic = now;
    uint64_t v = 0;
    // is_in_team
    if ((c->foundMask & (1u << EA_IN_TEAM)) && esp_slot_get(&c->slots[EA_IN_TEAM], &v)) {
        int b = 0;
        if (esp_py_truthy(v, &b)) { c->inTeamKnown = 1; c->inTeam = b; }
    }
    // ori_name
    if ((c->foundMask & (1u << EA_ORI_NAME)) && esp_slot_get(&c->slots[EA_ORI_NAME], &v)) {
        char tn[40];
        if (esp_py_type_name(v, tn, sizeof tn) && strcmp(tn, "str") == 0) {
            char s[32];
            if (esp_py_unicode(v, s, sizeof s) && s[0]) {
                c->hasOriName = 1;
                esp_copy_name(c->oriName, sizeof c->oriName, s);
            }
        }
    }
    // name attributes (first non-empty)
    static const int nameIdx[3] = { EA_NAME, EA_PLAYER_NAME, EA_NICKNAME };
    for (int i = 0; i < 3 && !c->hasName; i++) {
        int idx = nameIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        char tn[40];
        if (!esp_py_type_name(v, tn, sizeof tn) || strcmp(tn, "str") != 0) continue;
        char s[48];
        if (esp_py_unicode(v, s, sizeof s) && s[0]) {
            c->hasName = 1;
            esp_copy_name(c->name, sizeof c->name, s);
        }
    }
    // team / team_id / faction
    static const int teamIdx[3] = { EA_TEAM, EA_TEAM_ID, EA_FACTION };
    for (int i = 0; i < 3 && !c->hasTeam; i++) {
        int idx = teamIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        double d = 0;
        if (esp_py_number(v, &d) && isfinite(d)) { c->hasTeam = 1; c->team = (int)d; }
        else {
            char tn[40];
            if (esp_py_type_name(v, tn, sizeof tn) && strcmp(tn, "str") == 0) {
                char s[32];
                if (esp_py_unicode(v, s, sizeof s) && s[0]) { c->hasTeam = 1; c->team = atoi(s); }
            }
        }
    }
    // robot / avatar / player flags
    static const int robotIdx[5] = { EA_IS_ROBOT, EA_ISROBOT, EA_ROBOT, EA_IS_BOT, EA_ISBOT };
    for (int i = 0; i < 5; i++) {
        int idx = robotIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        int b = 0;
        if (esp_py_truthy(v, &b)) { c->hasRobot = 1; if (b) c->isRobot = 1; }
    }
    if (c->foundMask & (1u << EA_IS_AVATAR)) {
        if (esp_slot_get(&c->slots[EA_IS_AVATAR], &v)) { int b = 0; if (esp_py_truthy(v, &b)) { c->hasAvatarFlag = 1; c->isAvatarFlag = b; } }
    }
    if (c->foundMask & (1u << EA_IS_PLAYER)) {
        if (esp_slot_get(&c->slots[EA_IS_PLAYER], &v)) { int b = 0; if (esp_py_truthy(v, &b)) { c->hasPlayerFlag = 1; c->isPlayerFlag = b; } }
    }
    // model pointer (debug / future bone chain)
    if ((c->foundMask & (1u << EA_MODEL)) && esp_slot_get(&c->slots[EA_MODEL], &v)) c->modelPtr = v;
    if (esp_name_has_robot(c->typeName)) { c->hasRobot = 1; c->isRobot = 1; }
}

static void esp_avatar_dynamic_update(EspEntCache *c, double now) {
    (void)now;
    uint64_t v = 0;
    // position: position or pos attribute (Python list/tuple of numbers)
    c->hasPosition = 0;
    static const int posIdx[2] = { EA_POSITION, EA_POS };
    for (int i = 0; i < 2 && !c->hasPosition; i++) {
        int idx = posIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        float p[3];
        if (esp_py_vec3(v, p) && isfinite(p[0]) && isfinite(p[1]) && isfinite(p[2])) {
            c->hasPosition = 1;
            c->world.x = p[0]; c->world.y = p[1]; c->world.z = p[2];
        }
    }
    // health / max_health
    static const int hpIdx[2] = { EA_HEALTH, EA_HP };
    c->hasHealth = 0;
    for (int i = 0; i < 2 && !c->hasHealth; i++) {
        int idx = hpIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        double d = 0;
        if (esp_py_number(v, &d) && isfinite(d)) { c->hasHealth = 1; c->health = d; }
    }
    static const int mhpIdx[2] = { EA_MAX_HEALTH, EA_MAX_HP };
    c->hasMaxHealth = 0;
    for (int i = 0; i < 2 && !c->hasMaxHealth; i++) {
        int idx = mhpIdx[i];
        if (!(c->foundMask & (1u << idx))) continue;
        if (!esp_slot_get(&c->slots[idx], &v)) continue;
        double d = 0;
        if (esp_py_number(v, &d) && isfinite(d)) { c->hasMaxHealth = 1; c->maxHealth = d; }
    }
    c->dynamicOK = 1;
}

static void esp_fill_entity(EspEntity *e, EspEntCache *c, int index) {
    memset(e, 0, sizeof *e);
    e->index = index;
    esp_copy_name(e->id, sizeof e->id, c->id);
    esp_copy_name(e->typeName, sizeof e->typeName, c->typeName);
    esp_copy_name(e->className, sizeof e->className, c->typeName);
    e->avatarPtr = c->avatar;
    e->modelPtr = c->modelPtr;
    e->resolved = c->resolved;
    e->isSelf = (c->avatar == gCombatPlayerObj) || strcmp(c->typeName, "PlayerCombatAvatar") == 0 ||
                strcmp(c->typeName, "PlayerAvatar") == 0;
    e->isBot = c->isRobot ? 1 : 0;
    if (c->hasRobot && !c->isRobot) e->isBot = 0;
    // type name based robot hint
    if (esp_name_has_robot(c->typeName)) e->isBot = 1;
    e->inTeamKnown = c->inTeamKnown;
    e->isInTeam = c->inTeam;
    e->isTeammate = (!e->isSelf && c->inTeamKnown && c->inTeam) ? 1 : 0;
    e->isEnemy = (!e->isSelf && !e->isTeammate && !e->isBot) ? 1 : 0;
    if (e->isSelf) e->kind = ESP_KIND_SELF;
    else if (e->isBot) e->kind = ESP_KIND_BOT;
    else if (e->isTeammate) e->kind = ESP_KIND_TEAM;
    else e->kind = ESP_KIND_ENEMY;
    if (c->hasTeam) { e->hasTeam = 1; e->team = c->team; }
    if (c->hasOriName) { e->hasOriName = 1; esp_copy_name(e->oriName, sizeof e->oriName, c->oriName); }
    if (c->hasName) esp_copy_name(e->name, sizeof e->name, c->name);
    else if (c->hasOriName) esp_copy_name(e->name, sizeof e->name, c->oriName);
    else esp_copy_name(e->name, sizeof e->name, c->id);
    // attrMask (public bits)
    unsigned int am = 0;
    for (int i = 0; i < EA_COUNT; i++) if (c->foundMask & (1u << i)) am |= kEntAttrMaskBits[i];
    e->attrMask = am;
    // HP
    if (c->hasHealth && c->hasMaxHealth && c->maxHealth > 0.0) {
        double r = c->health / c->maxHealth;
        if (!isfinite(r)) r = 0.0;
        if (r < 0.0) r = 0.0;
        if (r > 1.0) r = 1.0;
        e->hasHp = 1;
        e->hp = (float)r;
        e->alive = c->health > 0.0;
    } else {
        e->hasHp = 0;
        e->alive = 1;
    }
    // world position / projection / box
    e->hasPosition = c->hasPosition;
    if (c->hasPosition) {
        e->world = c->world;
        float u = 0, v = 0, depth = 0, dist = 0;
        int inFront = 0;
        if (esp_project(c->world.x, c->world.y, c->world.z, &u, &v, &depth, &inFront, &dist)) {
            e->distance = dist;
            e->distanceMeters = dist * ESP_DISTANCE_SCALE;
            e->inFront = inFront;
            if (inFront && depth > 10.0f) {
                float fovRad = gStatus.camFov * ESP_PI / 180.0f;
                float cot = 1.0f / tanf(fovRad * 0.5f);
                float hn = 0.5f * ESP_ENTITY_HEIGHT_UNITS * cot / depth;
                float wn = hn * (ESP_ENTITY_WIDTH_UNITS / ESP_ENTITY_HEIGHT_UNITS) * ((float)gStatus.camH / (float)gStatus.camW);
                if (hn > 1.2f) hn = 1.2f;
                if (hn < 0.01f) hn = 0.01f;
                if (wn < 0.004f) wn = 0.004f;
                e->left = u - wn * 0.5f;
                e->right = u + wn * 0.5f;
                e->top = v - hn;
                e->bottom = v;
                int onScreen = (e->right > 0.0f && e->left < 1.0f && e->bottom > 0.0f && e->top < 1.0f);
                e->onScreen = onScreen;
                e->hasBox = onScreen ? 1 : 0;
            }
        }
    }
    // self must be alive/visible for stats; keep as is.
}

// ------------------------------------------------------------------------------------------------------------
// Demo data (renderer / orientation test without game memory)
// ------------------------------------------------------------------------------------------------------------

static void esp_demo_update(double now) {
    static const int kinds[8] = { ESP_KIND_TEAM, ESP_KIND_ENEMY, ESP_KIND_ENEMY, ESP_KIND_TEAM,
                                  ESP_KIND_ENEMY, ESP_KIND_BOT, ESP_KIND_ENEMY, ESP_KIND_ENEMY };
    static const char *names[8] = { "Ally1", "Enemy1", "Enemy2", "Ally2", "Enemy3", "Bot1", "Enemy4", "Enemy5" };
    double t = now;
    int n = 8;
    gEntityCount = 0;
    int team = 0, enemy = 0, bot = 0;
    for (int i = 0; i < n; i++) {
        EspEntity *e = &gEntities[gEntityCount++];
        memset(e, 0, sizeof *e);
        e->index = i;
        e->resolved = 1;
        snprintf(e->id, sizeof e->id, "demo_%d", i + 1);
        snprintf(e->name, sizeof e->name, "%s", names[i]);
        snprintf(e->typeName, sizeof e->typeName, "%s", kinds[i] == ESP_KIND_BOT ? "DemoRobot" : "CombatAvatar");
        snprintf(e->className, sizeof e->className, "%s", e->typeName);
        e->kind = kinds[i];
        e->isTeammate = (e->kind == ESP_KIND_TEAM);
        e->isEnemy = (e->kind == ESP_KIND_ENEMY);
        e->isBot = (e->kind == ESP_KIND_BOT);
        e->inTeamKnown = 1;
        e->isInTeam = e->isTeammate;
        e->hasTeam = 1;
        e->team = i % 3;
        e->attrMask = ESP_ATTR_POSITION | ESP_ATTR_HEALTH | ESP_ATTR_MAXHEALTH | ESP_ATTR_NAME | ESP_ATTR_IN_TEAM | ESP_ATTR_TEAM;
        float cx = 0.10f + 0.80f * (0.5f + 0.5f * sinf((float)t * 0.23f + i * 1.31f));
        float feet = 0.42f + 0.50f * (0.5f + 0.5f * cosf((float)t * 0.17f + i * 0.77f));
        float hn = 0.10f + 0.035f * (float)((i % 4) + 1);
        float wn = hn * (402.0f / 874.0f) * 0.30f;
        if (wn < 0.012f) wn = 0.012f;
        e->hasPosition = 1;
        e->world.x = 100.0f + i * 50.0f;
        e->world.y = 20.0f;
        e->world.z = 300.0f + i * 40.0f;
        float dm = 18.0f + i * 22.0f + 6.0f * sinf((float)t * 0.4f + i);
        e->distanceMeters = dm;
        e->distance = dm / ESP_DISTANCE_SCALE;
        e->inFront = 1;
        e->onScreen = 1;
        e->hasBox = 1;
        e->left = cx - wn * 0.5f;
        e->right = cx + wn * 0.5f;
        e->bottom = feet;
        e->top = feet - hn;
        e->hasHp = 1;
        e->hp = 0.35f + 0.6f * (0.5f + 0.5f * sinf((float)t * 0.5f + i * 1.1f));
        if (e->hp > 1.0f) e->hp = 1.0f;
        e->alive = 1;
        e->hasBones = 1;
        e->boneMask = (1u << ESP_BONE_COUNT) - 1u;
        float l = e->left, r = e->right, tp = e->top, bt = e->bottom, h = bt - tp, w = r - l;
        float mid = (l + r) * 0.5f;
        e->bones[ESP_BONE_HEAD].x = mid; e->bones[ESP_BONE_HEAD].y = tp + 0.09f * h;
        e->bones[ESP_BONE_NECK].x = mid; e->bones[ESP_BONE_NECK].y = tp + 0.19f * h;
        e->bones[ESP_BONE_PELVIS].x = mid; e->bones[ESP_BONE_PELVIS].y = tp + 0.52f * h;
        e->bones[ESP_BONE_LSHOULDER].x = mid - 0.34f * w; e->bones[ESP_BONE_LSHOULDER].y = tp + 0.23f * h;
        e->bones[ESP_BONE_LELBOW].x = mid - 0.42f * w; e->bones[ESP_BONE_LELBOW].y = tp + 0.38f * h;
        e->bones[ESP_BONE_LHAND].x = mid - 0.36f * w; e->bones[ESP_BONE_LHAND].y = tp + 0.52f * h;
        e->bones[ESP_BONE_RSHOULDER].x = mid + 0.34f * w; e->bones[ESP_BONE_RSHOULDER].y = tp + 0.23f * h;
        e->bones[ESP_BONE_RELBOW].x = mid + 0.42f * w; e->bones[ESP_BONE_RELBOW].y = tp + 0.38f * h;
        e->bones[ESP_BONE_RHAND].x = mid + 0.36f * w; e->bones[ESP_BONE_RHAND].y = tp + 0.52f * h;
        e->bones[ESP_BONE_LHIP].x = mid - 0.18f * w; e->bones[ESP_BONE_LHIP].y = tp + 0.54f * h;
        e->bones[ESP_BONE_LKNEE].x = mid - 0.22f * w; e->bones[ESP_BONE_LKNEE].y = tp + 0.76f * h;
        e->bones[ESP_BONE_LFOOT].x = mid - 0.20f * w; e->bones[ESP_BONE_LFOOT].y = bt;
        e->bones[ESP_BONE_RHIP].x = mid + 0.18f * w; e->bones[ESP_BONE_RHIP].y = tp + 0.54f * h;
        e->bones[ESP_BONE_RKNEE].x = mid + 0.22f * w; e->bones[ESP_BONE_RKNEE].y = tp + 0.76f * h;
        e->bones[ESP_BONE_RFOOT].x = mid + 0.20f * w; e->bones[ESP_BONE_RFOOT].y = bt;
        if (e->kind == ESP_KIND_TEAM) team++;
        else if (e->kind == ESP_KIND_BOT) bot++;
        else enemy++;
    }
    gStatus.demo = 1;
    gStatus.engineReady = jinsb_engine_running() ? 1 : 0;
    gStatus.targetFound = 1;
    gStatus.camOK = 1;
    gStatus.camValid = 1;
    gStatus.camW = 2348;
    gStatus.camH = 1080;
    gStatus.avatarsOK = 1;
    gStatus.avatarsEntries = n;
    gStatus.avatarsUsed = n;
    gStatus.selfCount = 0;
    gStatus.teamCount = team;
    gStatus.enemyCount = enemy;
    gStatus.botCount = bot;
    gStatus.detected = team + enemy + bot;
    gStatus.visible = n;
    gStatus.inFrontCount = n;
    gStatus.onScreenCount = n;
    gStatus.pendingResolve = 0;
    gStatus.stage = ESP_STAGE_DEMO;
    gStatus.lastError[0] = 0;
    snprintf(gStatus.progress, sizeof gStatus.progress,
             "ESP: demo data (renderer test) / avatars %d (team %d, enemy %d, bot %d)", n, team, enemy, bot);
}

// ------------------------------------------------------------------------------------------------------------
// Progress line
// ------------------------------------------------------------------------------------------------------------

static void esp_build_progress(void) {
    if (gDemo) return;
    const char *eng = gStatus.engineReady ? "OK" : "NO";
    const char *cam = gStatus.camValid ? "OK" : (gStatus.baseOK ? "NO" : "-");
    const char *pos = gStatus.posOK ? "OK" : "-";
    if (!gStatus.engineReady) {
        snprintf(gStatus.progress, sizeof gStatus.progress, "ESP: engine NO / cam - / pos - / avatars ?");
    } else if (!gStatus.avatarsOK) {
        snprintf(gStatus.progress, sizeof gStatus.progress, "ESP: engine %s / cam %s / pos %s / avatars ?", eng, cam, pos);
    } else {
        snprintf(gStatus.progress, sizeof gStatus.progress,
                 "ESP: engine %s / cam %s / pos %s / avatars %d (team %d, enemy %d, bot %d)",
                 eng, cam, pos, gStatus.avatarsEntries, gStatus.teamCount, gStatus.enemyCount, gStatus.botCount);
    }
}

// ------------------------------------------------------------------------------------------------------------
// Public API
// ------------------------------------------------------------------------------------------------------------

void esp_provider_reset(void) {
    memset(&gStatus, 0, sizeof gStatus);
    memset(gEntities, 0, sizeof gEntities);
    memset(gEntCache, 0, sizeof gEntCache);
    memset(gAvatarPtrs, 0, sizeof gAvatarPtrs);
    memset(gAvatarKeys, 0, sizeof gAvatarKeys);
    gEntityCount = 0;
    gAvatarCount = 0;
    gDemo = 0;
    gForceResolve = 1;
    gLastGenvTry = gLastBaseValidate = gLastPidLookup = gLastPlayerResolve = 0;
    gLastSpaceScan = gLastPlayerScan = 0;
    gMassResolveMs = 0;
    esp_clear_cache();
}

void esp_provider_set_demo(int demo) {
    if (gDemo != (demo ? 1 : 0)) {
        gDemo = demo ? 1 : 0;
        gStatus.demo = gDemo;
        esp_clear_cache();
        gEntityCount = 0;
    }
}

int esp_provider_demo(void) { return gDemo; }

void esp_provider_set_force_resolve(void) {
    gForceResolve = 1;
    gLastGenvTry = 0;
    gLastBaseValidate = 0;
    gLastPidLookup = 0;
    gLastPlayerResolve = 0;
    gLastSpaceScan = 0;
    gLastPlayerScan = 0;
    gGenvOK = 0;
    gSpaceFound = 0;
    gPlayerFound = 0;
    gPlayerObjCached = 0;
    memset(gEntCache, 0, sizeof gEntCache);
    memset(gTypeCache, 0, sizeof gTypeCache);
    gTypeCacheCount = 0;
}

int esp_provider_entity_count(void) { return gEntityCount; }
const EspEntity *esp_provider_entities(void) { return gEntities; }
const EspProviderStatus *esp_provider_status(void) { return &gStatus; }

int esp_provider_copy_entities(EspEntity *out, int maxCount) {
    if (!out || maxCount <= 0) return 0;
    int n = gEntityCount < maxCount ? gEntityCount : maxCount;
    if (n > 0) memcpy(out, gEntities, (size_t)n * sizeof(EspEntity));
    return n;
}

void esp_provider_attr_names(unsigned int mask, char *out, size_t outSize) {
    if (!out || outSize == 0) return;
    out[0] = 0;
    static const struct { unsigned int bit; const char *name; } names[] = {
        { ESP_ATTR_POSITION, "position" }, { ESP_ATTR_HEALTH, "health" }, { ESP_ATTR_MAXHEALTH, "max_health" },
        { ESP_ATTR_NAME, "name" }, { ESP_ATTR_TEAM, "team" }, { ESP_ATTR_FACTION, "faction" },
        { ESP_ATTR_IN_TEAM, "in_team" }, { ESP_ATTR_ORI_NAME, "ori_name" }, { ESP_ATTR_MODEL, "model" },
        { ESP_ATTR_ROBOT, "robot" }, { ESP_ATTR_AVATAR, "avatar" }, { ESP_ATTR_PLAYER, "player" },
    };
    size_t pos = 0;
    for (size_t i = 0; i < sizeof names / sizeof names[0]; i++) {
        if (!(mask & names[i].bit)) continue;
        if (pos && pos + 1 < outSize) out[pos++] = '|';
        size_t n = strlen(names[i].name);
        if (pos + n >= outSize) n = outSize > pos ? outSize - pos - 1 : 0;
        if (n) { memcpy(out + pos, names[i].name, n); pos += n; }
    }
    out[pos] = 0;
}

int esp_provider_update(void) {
    double t0 = CFAbsoluteTimeGetCurrent();
    gStatus.demo = gDemo;
    gStatus.reads = 0;
    gStatus.readFailures = 0;
    gStatus.lastError[0] = 0;
    gStatus.updateMs = 0;
    gEntityCount = 0;
    if (gForceResolve) {
        gForceResolve = 0;
        esp_clear_cache();
        gLastGenvTry = gLastBaseValidate = gLastPidLookup = gLastPlayerResolve = gLastSpaceScan = gLastPlayerScan = 0;
    }
    if (gDemo) {
        esp_demo_update(t0);
        gStatus.updateMs = (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
        gStatus.lastUpdateTime = t0;
        return gEntityCount;
    }

    // reset per-update derived status (keep resolved pointers for debug)
    gStatus.genvOK = gGenvOK;
    gStatus.spaceOK = 0;
    gStatus.avatarsOK = 0;
    gStatus.posOK = 0;
    gStatus.selfCount = gStatus.teamCount = gStatus.enemyCount = gStatus.botCount = 0;
    gStatus.detected = gStatus.visible = gStatus.inFrontCount = gStatus.onScreenCount = 0;
    gStatus.pendingResolve = 0;
    gStatus.avatarsEntries = 0;
    gStatus.avatarsUsed = 0;
    gStatus.avatarsKind = 0;
    gStatus.genvOK = 0;

    esp_resolve_target_and_base(t0);
    if (!gStatus.engineReady || !gStatus.targetFound) {
        gStatus.camOK = 0; gStatus.camValid = 0; gStatus.posOK = 0; gStatus.genvOK = 0;
        gStatus.avatarsOK = 0; gStatus.baseOK = 0;
        esp_build_progress();
        gStatus.updateMs = (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
        gStatus.lastUpdateTime = t0;
        return 0;
    }
    gStatus.stage = ESP_STAGE_CAMERA;
    esp_read_camera();
    gStatus.stage = ESP_STAGE_PYTHON;
    if (esp_resolve_python(t0)) {
        esp_read_genv_pointers();
        gStatus.stage = ESP_STAGE_SPACE;
        esp_read_local_position(t0);
        if (esp_read_avatars_dict(t0)) {
            gStatus.stage = ESP_STAGE_AVATARS;
            if (esp_collect_avatars()) {
                int scanned = 0;
                for (int i = 0; i < gAvatarCount; i++) {
                    uint64_t av = gAvatarPtrs[i];
                    EspEntCache *c = esp_cache_for(av);
                    if (!c) break;
                    if (!c->keyObj) esp_avatar_init(c, gAvatarKeys[i]);
                    if (!c->resolved) {
                        if (scanned >= ESP_NEW_AVATAR_BUDGET) { gStatus.pendingResolve++; continue; }
                        esp_avatar_resolve(c);
                        scanned++;
                    }
                    esp_avatar_static_update(c, t0);
                    esp_avatar_dynamic_update(c, t0);
                    EspEntity *e = &gEntities[gEntityCount++];
                    esp_fill_entity(e, c, gEntityCount - 1);
                    if (e->isSelf) gStatus.selfCount++;
                    else if (e->kind == ESP_KIND_BOT) gStatus.botCount++;
                    else if (e->kind == ESP_KIND_TEAM) gStatus.teamCount++;
                    else gStatus.enemyCount++;
                    if (e->inFront) gStatus.inFrontCount++;
                    if (e->onScreen) gStatus.onScreenCount++;
                    if (!e->isSelf && e->onScreen) gStatus.visible++;
                }
                gStatus.detected = gStatus.teamCount + gStatus.enemyCount + gStatus.botCount;
                gStatus.stage = ESP_STAGE_DONE;
            }
        }
    }
    // prune caches for avatars that are gone
    for (int i = 0; i < ESP_MAX_ENTITIES; i++) {
        if (!gEntCache[i].used) continue;
        int seen = 0;
        for (int j = 0; j < gAvatarCount; j++) if (gAvatarPtrs[j] == gEntCache[i].avatar) { seen = 1; break; }
        if (!seen) memset(&gEntCache[i], 0, sizeof gEntCache[i]);
    }
    gStatus.genvOK = gGenvOK;
    gStatus.spaceOK = gSpaceObj ? 1 : 0;
    esp_build_progress();
    gStatus.updateMs = (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
    gStatus.lastUpdateTime = t0;
    return gEntityCount;
}
