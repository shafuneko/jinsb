// MemoryEngine.m - see MemoryEngine.h.
//
// Ported/adapted from krw-engine-v2 branch v3-clean (GPL-3.0, derived from Terminus / KRW Engine):
//   engine/engine_mem.m (page tables, physical aperture, pm_read/pm_write, vm_map regions),
//   engine/engine_process.m + proc_util.c (allproc walk, names, credentials, search),
//   engine/pm_walk.c (42-bit page-table walk),
//   engine/h5gg_engine.m (I8..F64 scan, first/next, results, get/set value).
// jinsb-specific adaptation: Terminus session is jinsb's own terminus/krw (krw_init/krw_kreadbuf/krw_kwritebuf/
// krw_deinit), the process layout comes from krw_ext.m's krw_process_layout (KPF), and the physical-aperture
// globals come from krw_ext.m's krw_physical_aperture_globals.
#import "MemoryEngine.h"
#import "Kernel.h"
#import "krw.h"
#import "krw_ext.h"
#import "krw_private.h"
#import "pm_walk.h"
#import "BackgroundKeeper.h"

#import <UIKit/UIKit.h>
#import <errno.h>
#import <mach-o/loader.h>
#import <mach/mach_time.h>
#import <math.h>
#import <pthread.h>
#import <stdarg.h>
#import <stdatomic.h>
#import <stdlib.h>
#import <string.h>
#import <sys/sysctl.h>
#import <unistd.h>

extern void app_log(const char *line);

typedef NS_ENUM(NSInteger, MEEngineType) {
    MEEngineTypeError = 0,
    MEEngineTypeI8 = 1,
    MEEngineTypeU8 = 2,
    MEEngineTypeI16 = 3,
    MEEngineTypeU16 = 4,
    MEEngineTypeI32 = 5,
    MEEngineTypeU32 = 6,
    MEEngineTypeI64 = 7,
    MEEngineTypeU64 = 8,
    MEEngineTypeF32 = 9,
    MEEngineTypeF64 = 10,
};

static const NSUInteger kMEMaxResults = 200000;
static const NSUInteger kMEGetResultsLimit = 10000;
static const uint64_t kMEDefaultScanBudget = 16ULL << 20;
static const uint64_t kMEMaxScanBudget = 256ULL << 20;
static const uint64_t kMEScanChunkSize = 1ULL << 20;
static const uint64_t kMEScanTimeLimitMs = 90ULL * 1000ULL;
static const uint64_t kMEPageSize = 0x4000ULL;
static const uint64_t kMEPageMask = 0x3fffULL;
static const uint64_t kMETableMask = 0x0000ffffffffc000ULL;
static const uint64_t kMEBlockMask = 0x0000fffffe000000ULL;
static const uint64_t kMEBlockOffsetMask = 0x1ffffffULL;
static const uint64_t kMETagMask = 0x0f00000000000000ULL;
static const uint64_t kMEUserVAMax = 0x7fffffffffULL;
static const uint64_t kMEUserAddressLimit = 0x10000000000ULL;
static const uint64_t kMEAperturePrefix = 0xfffffdULL;
static const uint64_t kMEPmapRootVAOffset = 0;
static const uint64_t kMEPmapRootPAOffset = 8;
static const uint64_t kMEProcROTaskOffset = 8;
static const uint64_t kMETaskMapOffset = 0x28;
static const uint64_t kMEVMMapPmapOffset = 0x58;
static const uint32_t kMEProcMaxPid = 99999;
static const uint32_t kMEProcMaxWalk = 16384;
static const NSUInteger kMEProcessMaxResults = 2048;
static const uint32_t kMEProcCommOffset = 0x55c;   // struct proc p_comm (iPhone18,3 / 24B156 profile, v3-clean)
static const uint32_t kMEProcNameOffset = 0x56d;   // struct proc p_name
static const uint64_t kMEProcPidHashLink = 0xa0;   // struct proc p_pidhashlink (24B156 / v3-clean)
static const uint64_t kMEProcROUcredOffset = 0x30; // struct proc_ro p_ucred (fallback when KPF layout lacks it)
static const uint64_t kMEUcredUIDOffset = 0x18;
static const uint64_t kMEUcredGIDOffset = 0x28;
static const uint64_t kMEProcPUIDOffset = 0x28;
static const uint64_t kMEProcPGIDOffset = 0x2c;
static const uint64_t kMEMaxTransfer = 1ULL << 20;

// vm_map / vm_map_entry layout of the iOS 27 (xnu-13432) 24B156 kernel (same as v3-clean engine_mem.m):
//   vm_map: header +0, hdr.links.next +0, nentries +0x28, pmap +0x58
//   entry: links.next +0x8, start +0x10, end +0x18, object word +0x28, compacted flags +0x38 (prot bits 4..6)
static const uint64_t kMERegionMapHdrOffset = 0x0;
static const uint64_t kMERegionMapHdrNextOffset = 0x0;
static const uint64_t kMERegionMapHdrNEntriesOffset = 0x28;
static const uint64_t kMERegionEntryNextOffset = 0x08;
static const uint64_t kMERegionEntryStartOffset = 0x10;
static const uint64_t kMERegionEntryEndOffset = 0x18;
static const uint64_t kMERegionEntryObjectOffset = 0x28;
static const uint64_t kMERegionEntryFlagsOffset = 0x38;
static const uint64_t kMERegionEntryProtShift = 4;
static const uint64_t kMERegionEntryProtMask = 0x7;
static const uint32_t kMERegionMaxRegions = 2000000;

static NSRecursiveLock *gOpLock;
static pthread_mutex_t gStateLock = PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t gResultsLock = PTHREAD_MUTEX_INITIALIZER;
static _Atomic BOOL gReady, gBulk, gSocket, gWriteGate, gBusy, gStopRequested, gApertureOK, gLayoutOK;
static _Atomic uint64_t gSessionEpoch;      // bumped when the KRW session starts/stops: drops cached read contexts
static KRWProcessLayout gLayout;
static KRWInfo gInfo;
static uint32_t gVaBits;
static uint64_t gApertureCountAddress, gApertureTableAddress;
static uint64_t gSelfProc, gSelfTask;
static _Atomic uint64_t gPidHashDescriptorAddress;
static pid_t gAttachedPid;
static NSString *gAttachedName;
static uint32_t gAttachedUid, gAttachedGid;
static uint64_t gAttachedKaddr;
static double gAttachVerifyAt;
static pid_t gAttachVerifyPid;
static BOOL gAttachVerifyOk;
static _Atomic BOOL gAutoAttachDesired, gAutoReattachRunning;
static double gLastAutoReattachAt;
static dispatch_queue_t gReattachQueue;
static NSString *gLastStaleAttachReason;
static NSString *gLastError;
static NSString *gCarrierText;
static volatile double gStartTime;

// Performance metrics reported by engine_status and the mem_bench tool.
// All fields are written under gStateLock (operations themselves are
// serialized by gOpLock).
typedef struct {
    double krwInitMs;
    double sessionStartMs;
    double layoutMs;
    double bulkBeginMs;
    double stopMs;
    double listProcessesMs;
    uint64_t listProcessesKreadCalls;
    double attachMs;
    double listRegionsMs;
    double readMemoryMs;
    double getValueMs;
    double scanMs;
    double scanMBps;
    double resolveMs;
    double rangeReadMs;
    uint64_t lastReadBytes;
    uint64_t lastScanBytes;
    uint64_t lastKreadCalls;
    uint64_t lastKreadBytes;
} METimings;
static METimings gTimings;
static NSDictionary *gLastBench;

static uint64_t *gResults;
static NSUInteger gResultCount, gResultCap;
static BOOL gFirstSearchDone;
static MEEngineType gLastSearchType;
static uint64_t gScanBudget;

typedef struct {
    MEEngineType type;
    BOOL isFloat;
    BOOL isUnsigned;
    int64_t loI, hiI;
    uint64_t loU, hiU;
    float loF, hiF;
    double loD, hiD;
} MEMatch;

typedef struct {
    uint64_t physicalStart;
    uint64_t virtualStart;
    uint64_t pageCount;
    BOOL loaded;
} MEApertureRange;

typedef struct {
    uint32_t vaBits;
    uint64_t countPointerAddress;
    uint64_t tablePointerAddress;
    uint64_t tablePointer;
    unsigned rangeCount;
    BOOL rangeCountLoaded;
    MEApertureRange ranges[64];
    KREWalkState walk;
} MEContext;

static MEContext gFastContext;              // jinsb_engine_read_fast: cached target context (guarded by gOpLock)
static pid_t gFastContextPid;
static uint64_t gFastContextEpoch;
static BOOL gFastContextValid;

static void MELog(NSString *format, ...) NS_FORMAT_FUNCTION(1, 2);
static void MELog(NSString *format, ...) {
    va_list ap;
    va_start(ap, format);
    NSString *s = [[NSString alloc] initWithFormat:format arguments:ap];
    va_end(ap);
    app_log(s.UTF8String ?: "?");
}

static double MEDoubleMs(void) {
    static mach_timebase_info_data_t timebase;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ mach_timebase_info(&timebase); });
    return (double)mach_absolute_time() * (double)timebase.numer /
        (double)timebase.denom / 1000000.0;
}

static void MEInit(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gOpLock = [NSRecursiveLock new];
        gOpLock.name = @"jinsb.memory.engine";
        gLastError = @"";
        gCarrierText = @"none";
        gScanBudget = kMEDefaultScanBudget;
        gLastSearchType = MEEngineTypeI32;
        memset(&gLayout, 0, sizeof gLayout);
        memset(&gInfo, 0, sizeof gInfo);
    });
}

static BOOL MEFail(NSString **error, NSString *message) {
    if (error) *error = message;
    return NO;
}

static BOOL MEAllProcFind(pid_t wanted, uint64_t *procOut, NSDictionary **entryOut);
static BOOL MEValidateAttachedTarget(pid_t *pidOut, NSString **reasonOut);
static void MEClearStaleAttach(pid_t stalePid, NSString *reason);
static void MEMaybeScheduleAutoReattach(NSString *reason);
static BOOL MEMapPhysicalAny(MEContext *context, uint64_t physical, uint64_t *alias, NSString **error);
static BOOL MEMapPhysical(MEContext *context, uint64_t physical, uint64_t *alias, NSString **error);

static void MESetLastError(NSString *message) {
    pthread_mutex_lock(&gStateLock);
    gLastError = [message copy] ?: @"";
    pthread_mutex_unlock(&gStateLock);
}

static NSString *MEHex(uint64_t value) {
    return [NSString stringWithFormat:@"0x%llx", (unsigned long long)value];
}

BOOL jinsb_parse_address(NSString *text, uint64_t *address) {
    if (!text || !address) return NO;
    NSString *trimmed = [[text description] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0 || trimmed.length > 64) return NO;
    const char *c = trimmed.UTF8String;
    if (trimmed.length >= 2 && (c[0] == '0' && (c[1] == 'x' || c[1] == 'X'))) {
        errno = 0;
        char *end = NULL;
        unsigned long long v = strtoull(c + 2, &end, 16);
        if (errno == ERANGE || !end || end == c + 2 || *end != '\0') return NO;
        *address = (uint64_t)v;
        return YES;
    }
    errno = 0;
    char *end = NULL;
    unsigned long long v = strtoull(c, &end, 10);
    if (errno == 0 && end && end != c && *end == '\0') { *address = (uint64_t)v; return YES; }
    errno = 0;
    end = NULL;
    v = strtoull(c, &end, 16);
    if (errno == ERANGE || !end || end == c || *end != '\0') return NO;
    *address = (uint64_t)v;
    return YES;
}

#pragma mark - Pointers and kernel reads

static uint32_t MEKernelVABits(uint64_t kernelBase) {
    uint64_t top = kernelBase >> 40;
    if (top == 0xffffff) return 39;
    if (top == 0xfffffe) return 42;
    return 47;
}

static uint64_t MECanonicalize(uint64_t raw, uint32_t bits) {
    if (bits != 39 && bits != 42 && bits != 47) return 0;
    const uint64_t mask = (UINT64_C(1) << bits) - 1;
    uint64_t value = raw & mask;
    if (value & (UINT64_C(1) << (bits - 1))) value |= ~mask;
    return value;
}

static uint64_t MEPointerForAccess(uint64_t raw, uint32_t bits) {
    const uint64_t canonical = MECanonicalize(raw, bits);
    return bits == 42 ? (canonical & ~kMETagMask) | (raw & kMETagMask) : canonical;
}

static BOOL MEIsKernelPointer(uint64_t value, uint32_t bits) {
    const uint64_t canonical = MECanonicalize(value, bits);
    if (!canonical) return NO;
    if (bits == 39) {
        const uint64_t top = canonical >> 32;
        return top >= UINT64_C(0xffffffc0) && top <= UINT64_C(0xfffffff0);
    }
    if (bits == 42) {
        const uint64_t top = canonical >> 32;
        return top >= UINT64_C(0xfffffc00) && top <= UINT64_C(0xfffffeff);
    }
    return (canonical >> 48) == 0xffff && canonical >= UINT64_C(0xffff800000000000);
}

static BOOL MEIsAperturePointer(uint64_t value, uint32_t bits) {
    return bits == 42 && value != 0 && value != UINT64_MAX && (value >> 40) == kMEAperturePrefix;
}

static BOOL MEIsMappingPointer(uint64_t value, uint32_t bits) {
    return MEIsAperturePointer(value, bits) || MEIsKernelPointer(value, bits);
}

static uint64_t MEMappingPointer(uint64_t raw, uint32_t bits) {
    return MEIsAperturePointer(raw, bits) ? raw : MEPointerForAccess(raw, bits);
}

// Every engine kernel read goes through this counter so status/bench can report
// how many krw_kreadbuf calls (and bytes) each operation needed.
static _Atomic uint64_t gKreadCalls, gKreadBytes;
static _Atomic uint64_t gReadMemoryCalls, gReadMemoryFailures, gGetValueCalls, gGetValueFailures;
static _Atomic uint64_t gFastReadCalls, gFastReadFailures, gFastReadBytes;
static int MEKReadStatus(uint64_t address, void *output, size_t size) {
    atomic_fetch_add_explicit(&gKreadCalls, 1, memory_order_relaxed);
    atomic_fetch_add_explicit(&gKreadBytes, (uint64_t)size, memory_order_relaxed);
    return krw_kreadbuf(address, output, size);
}

static BOOL MERead64(uint64_t address, uint64_t *value) {
    return MEKReadStatus(address, value, sizeof(*value)) == KRWStatusOK;
}

static BOOL MERead32(uint64_t address, uint32_t *value) {
    return MEKReadStatus(address, value, sizeof(*value)) == KRWStatusOK;
}

static BOOL MEReadPointerBits(uint64_t address, uint32_t bits, uint64_t *value) {
    uint64_t raw = 0;
    if (!MERead64(address, &raw)) return NO;
    uint64_t resolved = MEPointerForAccess(raw, bits);
    if (!MEIsKernelPointer(resolved, bits)) return NO;
    *value = resolved;
    return YES;
}

#pragma mark - Session state helpers

static BOOL MESnapshotReady(void) { return atomic_load_explicit(&gReady, memory_order_acquire); }

static BOOL MEParsePIDArg(id raw, pid_t *out) {
    if (!out) return NO;
    if ([raw isKindOfClass:NSNumber.class]) {
        long long v = [raw longLongValue];
        if (v < 0 || v > 0x7fffffff) return NO;
        *out = (pid_t)v;
        return YES;
    }
    if ([raw isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (!t.length) return NO;
        long long v = strtoll(t.UTF8String, NULL, 0);
        if (v < 0 || v > 0x7fffffff) return NO;
        *out = (pid_t)v;
        return YES;
    }
    return NO;
}

static BOOL MEResolveTargetPid(pid_t pid, pid_t *out, NSString **error) {
    if (pid <= 0) {
        pthread_mutex_lock(&gStateLock);
        pid = gAttachedPid;
        pthread_mutex_unlock(&gStateLock);
    }
    if (pid <= 0) return MEFail(error, @"no target process attached (call attach first or pass pid)");
    if (out) *out = pid;
    return YES;
}

#pragma mark - Physical aperture and page tables

static BOOL MEResolveContext(pid_t pid, MEContext *context, uint64_t *taskOut, uint64_t *mapOut, uint64_t *procOut,
                             NSString **error) {
    if (error) *error = nil;
    if (!MESnapshotReady()) return MEFail(error, @"KRW session is not running; call run_exploit first");
    if (!context) return MEFail(error, @"internal: no context");
    pthread_mutex_lock(&gStateLock);
    KRWProcessLayout layout = gLayout;
    uint32_t bits = gVaBits;
    BOOL apertureOK = atomic_load(&gApertureOK);
    uint64_t countAddress = gApertureCountAddress, tableAddress = gApertureTableAddress;
    pthread_mutex_unlock(&gStateLock);
    if (bits != 42) {
        return MEFail(error, [NSString stringWithFormat:
            @"process memory requires the 42-bit kernel target (this kernel is %u-bit); only list_processes works here",
            bits]);
    }
    if (pid <= 0) {
        return MEFail(error, @"kernel_task (pid 0) has no user address space; attach an app process such as SpringBoard or the game");
    }
    memset(context, 0, sizeof(*context));
    context->vaBits = bits;
    uint64_t proc = 0;
    if (!MEAllProcFind(pid, &proc, NULL)) {
        pthread_mutex_lock(&gStateLock);
        BOOL wasAttached = (gAttachedPid == pid);
        NSString *attachedName = [gAttachedName copy];
        pthread_mutex_unlock(&gStateLock);
        if (wasAttached) {
            NSString *why = [NSString stringWithFormat:@"Game process not running (stale attach: PID %d %@ was not found in allproc)",
                             pid, attachedName ?: @"Game"];
            MEClearStaleAttach(pid, why);
            return MEFail(error, why);
        }
        return MEFail(error, [NSString stringWithFormat:@"PID %d was not found in allproc", pid]);
    }
    uint64_t procRO = 0, task = 0, map = 0;
    if (!MEReadPointerBits(proc + layout.procROOffset, bits, &procRO) ||
        !MEReadPointerBits(procRO + kMEProcROTaskOffset, bits, &task) ||
        !MEReadPointerBits(task + kMETaskMapOffset, bits, &map)) {
        return MEFail(error, [NSString stringWithFormat:@"proc 0x%016llx -> proc_ro -> task -> map did not resolve", proc]);
    }
    if (!apertureOK || !countAddress || !tableAddress) {
        return MEFail(error, @"physical aperture is unavailable (the kernel layout did not resolve the socket aperture globals)");
    }
    context->countPointerAddress = countAddress;
    context->tablePointerAddress = tableAddress;

    uint64_t pmap = 0, rawRootVA = 0, rawRootPA = 0;
    if (!MEReadPointerBits(map + kMEVMMapPmapOffset, bits, &pmap) ||
        !MERead64(pmap + kMEPmapRootVAOffset, &rawRootVA) ||
        !MERead64(pmap + kMEPmapRootPAOffset, &rawRootPA)) {
        return MEFail(error, [NSString stringWithFormat:@"task 0x%016llx map/pmap root did not resolve", task]);
    }
    if (!rawRootVA && !rawRootPA) return MEFail(error, @"pmap root is empty");
    krewalk_state_init(&context->walk, bits);
    if (rawRootVA) {
        krewalk_add_root(&context->walk, MEMappingPointer(rawRootVA, bits));
    }
    if (rawRootPA) {
        uint64_t alias = 0;
        if (MEMapPhysicalAny(context, rawRootPA, &alias, NULL)) krewalk_add_root(&context->walk, alias);
        uint64_t pageAlias = 0;
        if (MEMapPhysical(context, rawRootPA & kMETableMask, &pageAlias, NULL)) krewalk_add_root(&context->walk, pageAlias);
    }
    if (context->walk.root_count == 0) {
        return MEFail(error, [NSString stringWithFormat:@"pmap root is invalid raw=0x%016llx pa=0x%016llx", rawRootVA, rawRootPA]);
    }
    if (taskOut) *taskOut = task;
    if (mapOut) *mapOut = map;
    if (procOut) *procOut = proc;
    return YES;
}

static BOOL MELoadApertureRanges(MEContext *context, NSString **error) {
    if (context->rangeCountLoaded) return YES;
    uint64_t countPointer = 0, countWord = 0, tablePointer = 0;
    if (!MEReadPointerBits(context->countPointerAddress, context->vaBits, &countPointer) ||
        !MERead64(countPointer, &countWord) ||
        !MEReadPointerBits(context->tablePointerAddress, context->vaBits, &tablePointer)) {
        return MEFail(error, @"physical-aperture globals could not be read");
    }
    if (countWord == 0 || countWord > 64) {
        return MEFail(error, [NSString stringWithFormat:@"physical-aperture range count is invalid: %llu", (unsigned long long)countWord]);
    }
    if (!MEIsMappingPointer(tablePointer, context->vaBits)) {
        return MEFail(error, @"physical-aperture range table pointer is invalid");
    }
    context->tablePointer = tablePointer;
    context->rangeCount = (unsigned)countWord;
    context->rangeCountLoaded = YES;
    return YES;
}

static BOOL MEMapPhysicalAny(MEContext *context, uint64_t physical, uint64_t *alias, NSString **error) {
    if (!physical || (physical >> 48) != 0) {
        return MEFail(error, [NSString stringWithFormat:@"physical address 0x%016llx is invalid", (unsigned long long)physical]);
    }
    uint64_t pagePhysical = physical & ~kMEPageMask;
    uint64_t pageOffset = physical & kMEPageMask;
    if (!MELoadApertureRanges(context, error)) return NO;
    for (unsigned index = 0; index < context->rangeCount; ++index) {
        MEApertureRange *range = &context->ranges[index];
        uint64_t entry = context->tablePointer + (uint64_t)index * 24;
        if (!range->loaded) {
            uint64_t start = 0, virtualStartRaw = 0, pageCount = 0;
            if (!MERead64(entry, &start) || !MERead64(entry + 8, &virtualStartRaw) || !MERead64(entry + 16, &pageCount)) {
                return MEFail(error, @"physical-aperture range entry could not be read");
            }
            uint64_t virtualStart = MEMappingPointer(virtualStartRaw, context->vaBits);
            if (!MEIsMappingPointer(virtualStart, context->vaBits) || (virtualStart & kMEPageMask) != 0) {
                return MEFail(error, @"physical-aperture mapped start is invalid");
            }
            range->physicalStart = start;
            range->virtualStart = virtualStart;
            range->pageCount = pageCount;
            range->loaded = YES;
        }
        uint64_t span = 0, end = 0;
        if (!range->physicalStart || (range->physicalStart & kMEPageMask) != 0 || range->pageCount == 0 ||
            range->pageCount > 0x100000 ||
            __builtin_mul_overflow(range->pageCount, kMEPageSize, &span) ||
            __builtin_add_overflow(range->physicalStart, span, &end)) {
            return MEFail(error, @"physical-aperture range bounds are invalid");
        }
        if (pagePhysical < range->physicalStart || pagePhysical >= end) continue;
        uint64_t mapped = 0;
        if (__builtin_add_overflow(range->virtualStart, pagePhysical - range->physicalStart, &mapped) ||
            __builtin_add_overflow(mapped, pageOffset, &mapped) ||
            !MEIsMappingPointer(mapped, context->vaBits)) {
            return MEFail(error, @"physical-aperture alias is outside the kernel space");
        }
        if (alias) *alias = mapped;
        return YES;
    }
    return MEFail(error, [NSString stringWithFormat:@"physical page 0x%016llx is absent from the aperture ranges", (unsigned long long)pagePhysical]);
}

static BOOL MEMapPhysical(MEContext *context, uint64_t physical, uint64_t *alias, NSString **error) {
    if (!physical || (physical & kMEPageMask) != 0) {
        return MEFail(error, [NSString stringWithFormat:@"physical address 0x%016llx is not a 16 KiB page", (unsigned long long)physical]);
    }
    return MEMapPhysicalAny(context, physical, alias, error);
}

static uint64_t MEMWalkRead64(void *rawContext, uint64_t address, uint64_t *value) {
    (void)rawContext;
    return MERead64(address, value) ? 1 : 0;
}

static int MEMWalkMapPhysical(void *rawContext, uint64_t physical, uint64_t *alias) {
    MEContext *context = rawContext;
    return MEMapPhysicalAny(context, physical, alias, NULL) ? 0 : -1;
}

static BOOL METranslate(MEContext *context, uint64_t va, uint64_t *physical, NSString **error) {
    KREWalkOps ops = { .read64 = MEMWalkRead64, .map_physical = MEMWalkMapPhysical, .ctx = context };
    uint64_t result = 0;
    int status = krewalk_translate(&context->walk, &ops, va, &result);
    if (status != KREWALK_OK) {
        return MEFail(error, [NSString stringWithFormat:@"page-table walk failed for 0x%016llx: %s", (unsigned long long)va, krewalk_error_string(status)]);
    }
    if (physical) *physical = result;
    return YES;
}

static BOOL MEReadRangeWithContext(MEContext *context, uint64_t address, size_t length, void *output, NSString **error) {
    uint8_t *bytes = output;
    size_t done = 0;
    while (done < length) {
        uint64_t va = address + done;
        size_t pageOffset = (size_t)(va & kMEPageMask);
        size_t chunk = length - done;
        size_t room = (size_t)(kMEPageSize - pageOffset);
        if (chunk > room) chunk = room;
        uint64_t physical = 0, pageAlias = 0;
        NSString *stepError = nil;
        if (!METranslate(context, va, &physical, &stepError) ||
            !MEMapPhysical(context, physical & ~kMEPageMask, &pageAlias, &stepError)) {
            if (error) *error = stepError ?: @"page translation failed";
            return NO;
        }
        if (MEKReadStatus(pageAlias + pageOffset, bytes + done, chunk) != KRWStatusOK) {
            if (error) *error = [NSString stringWithFormat:@"page read at 0x%016llx failed: %@", (unsigned long long)va, krw_last_error()];
            return NO;
        }
        done += chunk;
    }
    return YES;
}

static BOOL MEUserReadWithContext(MEContext *context, uint64_t address, size_t length, NSData **output, NSString **error) {
    if (length == 0) { if (output) *output = [NSData data]; return YES; }
    uint64_t end = 0;
    if (__builtin_add_overflow(address, (uint64_t)length - 1, &end) || address < 0x1000 || end > kMEUserVAMax) {
        return MEFail(error, @"address range is not a user virtual address");
    }
    NSMutableData *data = [NSMutableData dataWithLength:length];
    if (!data) return MEFail(error, @"allocation failed");
    if (!MEReadRangeWithContext(context, address, length, data.mutableBytes, error)) return NO;
    if (output) *output = [data copy];
    return YES;
}

static BOOL MEUserWriteWithContext(MEContext *context, uint64_t address, const void *input, size_t length, NSString **error) {
    const uint8_t *bytes = input;
    size_t done = 0;
    uint8_t verify[0x4000];
    while (done < length) {
        uint64_t va = address + done;
        size_t pageOffset = (size_t)(va & kMEPageMask);
        size_t chunk = length - done;
        size_t room = (size_t)(kMEPageSize - pageOffset);
        if (chunk > room) chunk = room;
        uint64_t physical = 0, pageAlias = 0;
        NSString *stepError = nil;
        if (!METranslate(context, va, &physical, &stepError) ||
            !MEMapPhysical(context, physical & ~kMEPageMask, &pageAlias, &stepError)) {
            if (error) *error = stepError ?: @"page translation failed";
            return NO;
        }
        uint64_t alias = pageAlias + pageOffset;
        if (krw_kwritebuf(alias, bytes + done, chunk) != KRWStatusOK) {
            if (error) *error = [NSString stringWithFormat:@"page write at 0x%016llx failed: %@", (unsigned long long)va, krw_last_error()];
            return NO;
        }
        if (MEKReadStatus(alias, verify, chunk) != KRWStatusOK || memcmp(verify, bytes + done, chunk) != 0) {
            if (error) *error = [NSString stringWithFormat:@"write readback mismatch at 0x%016llx", (unsigned long long)va];
            return NO;
        }
        done += chunk;
    }
    return YES;
}

// Raw process memory read (user VA, or validated kernel VA when address >= 0xffff000000000000).
static BOOL MERead(pid_t pid, uint64_t address, size_t length, NSData **output, NSString **error) {
    if (output) *output = nil;
    if (error) *error = nil;
    if (!MESnapshotReady()) return MEFail(error, @"KRW session is not running; call run_exploit first");
    if (length == 0) { if (output) *output = [NSData data]; return YES; }
    if (length > kMEMaxTransfer) return MEFail(error, @"length exceeds the 1 MiB transfer limit");
    uint64_t end = 0;
    if (__builtin_add_overflow(address, (uint64_t)length - 1, &end)) return MEFail(error, @"address range overflows");
    uint64_t kreadCallsBefore = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t kreadBytesBefore = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);

    if (address >= UINT64_C(0xffff000000000000)) {
        pthread_mutex_lock(&gStateLock);
        uint32_t bits = gVaBits;
        pthread_mutex_unlock(&gStateLock);
        if (!MEIsKernelPointer(address, bits) || !MEIsKernelPointer(end, bits)) {
            return MEFail(error, @"kernel address range is outside the kernel VA space (refused to avoid a panic)");
        }
        NSMutableData *data = [NSMutableData dataWithLength:length];
        if (!data) return MEFail(error, @"allocation failed");
        double kernelStart = MEDoubleMs();
        int status = MEKReadStatus(address, data.mutableBytes, length);
        double kernelMs = MEDoubleMs() - kernelStart;
        if (status != KRWStatusOK) {
            return MEFail(error, [NSString stringWithFormat:@"kernel read at 0x%016llx failed: %@", (unsigned long long)address, krw_last_error()]);
        }
        pthread_mutex_lock(&gStateLock);
        gTimings.resolveMs = 0;
        gTimings.rangeReadMs = kernelMs;
        gTimings.lastReadBytes = length;
        gTimings.lastKreadCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - kreadCallsBefore;
        gTimings.lastKreadBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - kreadBytesBefore;
        pthread_mutex_unlock(&gStateLock);
        if (output) *output = [data copy];
        return YES;
    }
    if (end > kMEUserVAMax) return MEFail(error, @"address range is not a user virtual address");
    MEContext context;
    double resolveStart = MEDoubleMs();
    if (!MEResolveContext(pid, &context, NULL, NULL, NULL, error)) return NO;
    double readStart = MEDoubleMs();
    NSMutableData *data = [NSMutableData dataWithLength:length];
    if (!data) return MEFail(error, @"allocation failed");
    if (!MEReadRangeWithContext(&context, address, length, data.mutableBytes, error)) return NO;
    double readEnd = MEDoubleMs();
    pthread_mutex_lock(&gStateLock);
    gTimings.resolveMs = readStart - resolveStart;
    gTimings.rangeReadMs = readEnd - readStart;
    gTimings.lastReadBytes = length;
    gTimings.lastKreadCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - kreadCallsBefore;
    gTimings.lastKreadBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - kreadBytesBefore;
    pthread_mutex_unlock(&gStateLock);
    if (output) *output = [data copy];
    return YES;
}

static BOOL MEMReadWithContext(MEContext *context, uint64_t address, size_t length, NSData **output, NSString **error) {
    if (output) *output = nil;
    if (length > kMEMaxTransfer) return MEFail(error, @"length exceeds the 1 MiB transfer limit");
    NSMutableData *data = [NSMutableData dataWithLength:length];
    if (!data) return MEFail(error, @"allocation failed");
    if (!MEReadRangeWithContext(context, address, length, data.mutableBytes, error)) return NO;
    if (output) *output = [data copy];
    return YES;
}

static BOOL MEMWriteInternal(pid_t pid, uint64_t address, NSData *data, BOOL checkGate, NSString **error) {
    if (error) *error = nil;
    if (checkGate && !atomic_load_explicit(&gWriteGate, memory_order_acquire)) {
        return MEFail(error, @"read-only: write gate is closed (call write_gate {enabled:true} first)");
    }
    if (!data) return MEFail(error, @"missing write data");
    size_t length = data.length;
    if (length == 0) return YES;
    if (!MESnapshotReady()) return MEFail(error, @"KRW session is not running; call run_exploit first");
    if (length > kMEMaxTransfer) return MEFail(error, @"length exceeds the 1 MiB transfer limit");
    uint64_t end = 0;
    if (__builtin_add_overflow(address, (uint64_t)length - 1, &end)) return MEFail(error, @"address range overflows");
    if (address < 0x1000 || end > kMEUserVAMax) return MEFail(error, @"pm_write accepts user virtual addresses only");
    MEContext context;
    if (!MEResolveContext(pid, &context, NULL, NULL, NULL, error)) return NO;
    return MEUserWriteWithContext(&context, address, data.bytes, length, error);
}

static BOOL MEReadBatch(pid_t pid, const uint64_t *addresses, size_t count, size_t size, uint8_t *output8, uint8_t *ok) {
    if (!addresses || !output8 || !ok) return NO;
    memset(ok, 0, count);
    if (count == 0 || size == 0 || size > 8 || !MESnapshotReady()) return NO;
    MEContext context;
    if (!MEResolveContext(pid, &context, NULL, NULL, NULL, NULL)) return NO;
    for (size_t i = 0; i < count; ++i) {
        uint64_t address = addresses[i];
        uint64_t end = 0;
        if (__builtin_add_overflow(address, (uint64_t)size - 1, &end) || address < 0x1000 || end > kMEUserVAMax) continue;
        uint8_t *destination = output8 + i * 8;
        memset(destination, 0, 8);
        if (MEReadRangeWithContext(&context, address, size, destination, NULL)) ok[i] = 1;
    }
    return YES;
}

#pragma mark - Process list (allproc walk)

static size_t MEProcNameValidLength(const uint8_t *bytes, size_t size, size_t maxLen) {
    if (!bytes || size == 0 || maxLen == 0) return 0;
    if (bytes[0] < 0x20 || bytes[0] > 0x7e) return 0;
    size_t len = 0;
    while (len < size && bytes[len] != 0) {
        if (bytes[len] < 0x20 || bytes[len] > 0x7e) return 0;
        ++len;
    }
    if (len == 0 || len > maxLen) return 0;
    if (len == size) return 0;
    return len;
}

static NSString *MEProcNameAtOffset(uint64_t proc, uint32_t offset, size_t maxLen, NSString *source, NSString **sourceOut) {
    if (offset == 0) return nil;
    uint8_t raw[33] = {0};
    if (MEKReadStatus(proc + offset, raw, sizeof(raw)) != KRWStatusOK) return nil;
    size_t length = MEProcNameValidLength(raw, sizeof(raw), maxLen);
    if (length == 0) return nil;
    NSString *name = [[NSString alloc] initWithBytes:raw length:length encoding:NSUTF8StringEncoding];
    if (!name.length) return nil;
    if (sourceOut) *sourceOut = source;
    return name;
}

static NSString *MEProcReadName(uint64_t proc, NSString **sourceOut) {
    NSString *name = MEProcNameAtOffset(proc, kMEProcCommOffset, 16, @"p_comm", sourceOut);
    if (name) return name;
    name = MEProcNameAtOffset(proc, kMEProcNameOffset, 32, @"p_name", sourceOut);
    if (name) return name;
    if (sourceOut) *sourceOut = @"unknown";
    return nil;
}

static BOOL MEProcReadCredentials(uint64_t proc, uint32_t *uidOut, uint32_t *gidOut) {
    uint32_t bits = gVaBits;
    uint32_t uid = 0, gid = 0;
    BOOL have = NO;
    uint64_t procRO = 0, ucred = 0;
    uint64_t credOffset = gLayout.procROCredOffset ? gLayout.procROCredOffset : kMEProcROUcredOffset;
    if (gLayout.procROOffset && MEReadPointerBits(proc + gLayout.procROOffset, bits, &procRO) &&
        MEReadPointerBits(procRO + credOffset, bits, &ucred) &&
        MEKReadStatus(ucred + kMEUcredUIDOffset, &uid, sizeof(uid)) == KRWStatusOK &&
        MEKReadStatus(ucred + kMEUcredGIDOffset, &gid, sizeof(gid)) == KRWStatusOK) {
        have = YES;
    }
    if (!have) {
        if (MEKReadStatus(proc + kMEProcPUIDOffset, &uid, sizeof(uid)) == KRWStatusOK &&
            MEKReadStatus(proc + kMEProcPGIDOffset, &gid, sizeof(gid)) == KRWStatusOK) {
            have = YES;
        }
    }
    if (!have) return NO;
    if (uidOut) *uidOut = uid;
    if (gidOut) *gidOut = gid;
    return YES;
}

static NSDictionary *MEProcEntry(uint64_t proc) {
    uint32_t pid = UINT32_MAX;
    if (MEKReadStatus(proc + gLayout.procPidOffset, &pid, sizeof(pid)) != KRWStatusOK) return nil;
    if (pid == 0 || pid > kMEProcMaxPid) return nil;
    NSString *source = nil;
    NSString *name = MEProcReadName(proc, &source);
    if (!name.length) {
        name = [NSString stringWithFormat:@"pid_%u", pid];
        source = @"pid";
    }
    uint32_t uid = 0, gid = 0;
    MEProcReadCredentials(proc, &uid, &gid);
    return @{
        @"pid": @(pid),
        @"name": name,
        @"uid": @(uid),
        @"gid": @(gid),
        @"kaddr": MEHex(proc),
        @"nameSource": source ?: @"unknown",
    };
}

// The kernel's process hash table uses the same 32-bit mixer as Terminus's
// socket carrier. A bucket link points 0xa0 bytes into its struct proc; the
// PID is verified at proc + procPidOffset before accepting a bucket entry.
static uint32_t MEPIDHash(uint32_t pid) {
    pid ^= pid >> 16;
    pid *= UINT32_C(0x7feb352d);
    pid ^= pid >> 15;
    pid *= UINT32_C(0x846ca68b);
    pid ^= pid >> 16;
    return pid;
}

static BOOL MEPIDHashFind(pid_t wanted, uint32_t bits, uint64_t *procOut) {
    uint64_t descriptorAddress = atomic_load(&gPidHashDescriptorAddress);
    if (!descriptorAddress || wanted <= 0) return NO;
    uint64_t descriptor = 0;
    if (!MERead64(descriptorAddress, &descriptor)) return NO;
    unsigned shift = (unsigned)((descriptor >> 48) & 0xff);
    if (shift < 32 || shift > 63) return NO;
    uint64_t mask = UINT64_MAX >> shift;
    if (mask < 7 || mask > UINT32_MAX || (mask & (mask + 1)) != 0 || mask + 1 > 65536) return NO;
    uint64_t table = MEPointerForAccess(descriptor, bits);
    if (!MEIsKernelPointer(table, bits) || (table & 7) != 0) return NO;
    uint64_t index = MEPIDHash((uint32_t)wanted) & mask;
    uint64_t rawLink = 0;
    if (!MERead64(table + index * 8, &rawLink)) return NO;
    for (unsigned depth = 0; depth < 64 && rawLink; ++depth) {
        uint64_t link = MEPointerForAccess(rawLink, bits);
        if (!MEIsKernelPointer(link, bits) || link < kMEProcPidHashLink) return NO;
        uint64_t proc = link - kMEProcPidHashLink;
        uint32_t pid = UINT32_MAX;
        if (!MERead32(proc + gLayout.procPidOffset, &pid)) return NO;
        if ((pid_t)pid == wanted) {
            if (procOut) *procOut = proc;
            return YES;
        }
        uint64_t nextRaw = 0;
        if (!MERead64(link, &nextRaw)) return NO;
        rawLink = nextRaw;
    }
    return NO;
}

// Resolve `wanted` through the PID hash (a handful of reads) and fall back to
// the allproc list walk when the descriptor is unavailable or misses.
static BOOL MEAllProcFind(pid_t wanted, uint64_t *procOut, NSDictionary **entryOut) {
    if (wanted <= 0) return NO;
    uint32_t bits = gVaBits;
    uint64_t proc = 0;
    if (MEPIDHashFind(wanted, bits, &proc) && proc && MEIsKernelPointer(proc, bits)) {
        if (procOut) *procOut = proc;
        if (entryOut) *entryOut = MEProcEntry(proc);
        return YES;
    }
    uint64_t unslid = gLayout.allproc;
    if (!unslid) return NO;
    uint64_t allprocAddress = unslid + gInfo.kernelSlide;
    uint64_t raw = 0;
    if (MEKReadStatus(allprocAddress, &raw, 8) != KRWStatusOK) return NO;
    proc = MEPointerForAccess(raw, bits);
    if (!proc || !MEIsKernelPointer(proc, bits)) return NO;
    for (uint32_t step = 0; step < kMEProcMaxWalk && proc; ++step) {
        if (atomic_load(&gStopRequested)) return NO;
        if (!MEIsKernelPointer(proc, bits)) return NO;
        uint32_t pid = UINT32_MAX;
        if (MEKReadStatus(proc + gLayout.procPidOffset, &pid, sizeof(pid)) != KRWStatusOK) return NO;
        if ((pid_t)pid == wanted) {
            if (procOut) *procOut = proc;
            if (entryOut) *entryOut = MEProcEntry(proc);
            return YES;
        }
        uint64_t nextRaw = 0;
        if (MEKReadStatus(proc, &nextRaw, 8) != KRWStatusOK) return NO;
        uint64_t next = MEPointerForAccess(nextRaw, bits);
        if (!next || !MEIsKernelPointer(next, bits)) return NO;
        proc = next;
    }
    return NO;
}

// ---- stale attach detection + automatic Game re-attach (fixes14) ----
// An attached pid can disappear when Game restarts (e.g. old pid 1552 -> new pid 2187). The engine must never keep
// returning a stale target: verify against allproc, clear the attached state, and auto-attach the current "Game".
static void MEMaybeScheduleAutoReattach(NSString *reason) {
    if (!MESnapshotReady() || !atomic_load(&gAutoAttachDesired)) return;
    if (jinsb_engine_attached_pid() > 0) return;
    if (atomic_load(&gAutoReattachRunning) || jinsb_engine_is_busy()) return;
    double now = MEDoubleMs();
    if (now - gLastAutoReattachAt < 2000.0) return;
    gLastAutoReattachAt = now;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gReattachQueue = dispatch_queue_create("com.shafuneko.jinsb.engine.reattach", DISPATCH_QUEUE_SERIAL);
    });
    if (atomic_exchange(&gAutoReattachRunning, YES)) return;
    NSString *why = [reason copy] ?: @"";
    dispatch_async(gReattachQueue, ^{
        @autoreleasepool {
            if (MESnapshotReady() && jinsb_engine_attached_pid() <= 0 && !jinsb_engine_is_busy()) {
                NSString *err = nil;
                MELog(@"[mng] auto re-attach Game triggered (%@) ...", why);
                NSDictionary *att = jinsb_engine_attach_game(&err);
                if (att) MELog(@"[mng] auto re-attach Game succeeded: %@ pid=%@", att[@"name"] ?: @"Game", att[@"pid"] ?: @0);
                else MELog(@"[mng] auto re-attach Game failed: %@ (will retry when Game is running)", err ?: @"Game process not running");
            }
            atomic_store(&gAutoReattachRunning, NO);
        }
    });
}

static void MEClearStaleAttach(pid_t stalePid, NSString *reason) {
    if (stalePid <= 0) return;
    NSString *oldName = nil;
    BOOL cleared = NO;
    pthread_mutex_lock(&gStateLock);
    if (gAttachedPid == stalePid) {
        oldName = [gAttachedName copy];
        gAttachedPid = 0; gAttachedName = nil; gAttachedUid = 0; gAttachedGid = 0; gAttachedKaddr = 0;
        gFastContextValid = NO;
        gLastError = [reason copy];
        gAttachVerifyPid = 0; gAttachVerifyOk = NO;
        gLastStaleAttachReason = [reason copy];
        cleared = YES;
    }
    pthread_mutex_unlock(&gStateLock);
    if (!cleared) return;
    MELog(@"[mng] stale attach cleared: pid %d (%@): %@; auto-attach Game will run", stalePid, oldName ?: @"?", reason ?: @"gone");
    if (!oldName.length || [oldName caseInsensitiveCompare:@"Game"] == NSOrderedSame) {
        atomic_store(&gAutoAttachDesired, YES);
        MEMaybeScheduleAutoReattach(reason ?: @"stale Game attach");
    }
}

static BOOL MEValidateAttachedTarget(pid_t *pidOut, NSString **reasonOut) {
    if (reasonOut) *reasonOut = nil;
    if (pidOut) *pidOut = 0;
    if (!MESnapshotReady()) return NO;
    pthread_mutex_lock(&gStateLock);
    pid_t pid = gAttachedPid;
    NSString *name = [gAttachedName copy];
    double now = MEDoubleMs();
    if (pid <= 0) { pthread_mutex_unlock(&gStateLock); return NO; }
    if (gAttachVerifyPid == pid && now - gAttachVerifyAt < 1000.0) {
        BOOL ok = gAttachVerifyOk;
        pthread_mutex_unlock(&gStateLock);
        if (ok && pidOut) *pidOut = pid;
        return ok;
    }
    pthread_mutex_unlock(&gStateLock);
    BOOL alive = NO;
    NSString *why = nil;
    NSDictionary *entry = nil;
    [gOpLock lock];
    @try {
        if (!MESnapshotReady()) {
            why = @"KRW session is not running";
        } else {
            uint64_t proc = 0;
            if (MEAllProcFind(pid, &proc, &entry)) {
                NSString *cur = entry[@"name"] ?: @"";
                if (name.length && cur.length && [cur caseInsensitiveCompare:name] != NSOrderedSame) {
                    why = [NSString stringWithFormat:@"attached pid %d is now %@ (expected %@); stale attach cleared", pid, cur, name];
                } else {
                    alive = YES;
                }
            } else {
                why = [NSString stringWithFormat:@"Game process not running (stale attach: PID %d %@ was not found in allproc)", pid, name ?: @"?"];
            }
        }
    } @finally { [gOpLock unlock]; }
    if (alive && entry) {
        pthread_mutex_lock(&gStateLock);
        if (gAttachedPid == pid) {
            gAttachedUid = [entry[@"uid"] unsignedIntValue];
            gAttachedGid = [entry[@"gid"] unsignedIntValue];
            gAttachedKaddr = strtoull([entry[@"kaddr"] UTF8String], NULL, 0);
        }
        gAttachVerifyAt = MEDoubleMs(); gAttachVerifyPid = pid; gAttachVerifyOk = YES;
        pthread_mutex_unlock(&gStateLock);
        if (pidOut) *pidOut = pid;
        return YES;
    }
    pthread_mutex_lock(&gStateLock);
    gAttachVerifyAt = MEDoubleMs(); gAttachVerifyPid = pid; gAttachVerifyOk = NO;
    pthread_mutex_unlock(&gStateLock);
    if (reasonOut) *reasonOut = why;
    MEClearStaleAttach(pid, why ?: @"attached process is gone");
    return NO;
}

static NSArray<NSDictionary *> *MEProcessListInternal(NSString *search, double timeoutSeconds, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    const double deadlineMs = timeoutSeconds > 0 ? MEDoubleMs() + timeoutSeconds * 1000.0 : 0;
    BOOL timedOut = NO, stopRequested = NO;
    double listStart = MEDoubleMs();
    uint64_t listCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    [gOpLock lock];
    @try {
        uint32_t bits = gVaBits;
        uint64_t unslid = gLayout.allproc;
        if (!unslid) { MEFail(error, @"process layout is unavailable"); return nil; }
        uint64_t raw = 0;
        if (MEKReadStatus(unslid + gInfo.kernelSlide, &raw, 8) != KRWStatusOK) {
            MEFail(error, [NSString stringWithFormat:@"allproc at 0x%llx could not be read", (unsigned long long)(unslid + gInfo.kernelSlide)]);
            return nil;
        }
        uint64_t proc = MEPointerForAccess(raw, bits);
        if (!proc || !MEIsKernelPointer(proc, bits)) {
            MEFail(error, [NSString stringWithFormat:@"allproc head pointer 0x%llx is invalid", (unsigned long long)raw]);
            return nil;
        }
        NSMutableArray<NSDictionary *> *out = [NSMutableArray array];
        NSMutableSet<NSString *> *seenProc = [NSMutableSet set];
        NSMutableSet<NSString *> *seenPid = [NSMutableSet set];
        for (uint32_t step = 0; step < kMEProcMaxWalk && proc; ++step) {
            if (atomic_load(&gStopRequested)) { stopRequested = YES; break; }
            if (deadlineMs > 0 && MEDoubleMs() >= deadlineMs) { timedOut = YES; break; }
            if (!MEIsKernelPointer(proc, bits)) break;
            NSString *procKey = [NSString stringWithFormat:@"%llu", (unsigned long long)proc];
            if ([seenProc containsObject:procKey]) break;
            [seenProc addObject:procKey];
            NSDictionary *entry = MEProcEntry(proc);
            if (entry) {
                NSString *pidKey = [NSString stringWithFormat:@"%@", entry[@"pid"]];
                if (![seenPid containsObject:pidKey]) {
                    [seenPid addObject:pidKey];
                    if (out.count < kMEProcessMaxResults) [out addObject:entry];
                }
            }
            uint64_t nextRaw = 0;
            if (MEKReadStatus(proc, &nextRaw, 8) != KRWStatusOK) break;
            uint64_t next = MEPointerForAccess(nextRaw, bits);
            if (!next || !MEIsKernelPointer(next, bits)) break;
            proc = next;
        }
        if (timedOut) {
            MEFail(error, [NSString stringWithFormat:
                @"process listing timed out after %.1f s (ANE carrier is slow; auto-attach skipped, attach manually later)",
                timeoutSeconds]);
            return nil;
        }
        if (stopRequested) {
            MEFail(error, @"process listing interrupted by stop request");
            return nil;
        }
        NSString *trimmed = [search isKindOfClass:NSString.class] ? [search stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] : @"";
        NSArray<NSDictionary *> *filtered = out;
        if (trimmed.length) {
            NSMutableArray *f = [NSMutableArray array];
            for (NSDictionary *e in out) {
                NSString *name = e[@"name"] ?: @"";
                NSString *hay = [NSString stringWithFormat:@"%@ %@ %@ %@ %@", name, e[@"pid"], e[@"uid"], e[@"gid"], e[@"kaddr"]];
                if ([hay rangeOfString:trimmed options:NSCaseInsensitiveSearch].location != NSNotFound) [f addObject:e];
            }
            filtered = f;
        }
        return [filtered sortedArrayUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
            uint32_t pa = [a[@"pid"] unsignedIntValue], pb = [b[@"pid"] unsignedIntValue];
            if (pa < pb) return NSOrderedAscending;
            if (pa > pb) return NSOrderedDescending;
            return NSOrderedSame;
        }];
    } @finally {
        [gOpLock unlock];
        double elapsed = MEDoubleMs() - listStart;
        uint64_t calls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - listCalls0;
        pthread_mutex_lock(&gStateLock);
        gTimings.listProcessesMs = elapsed;
        gTimings.listProcessesKreadCalls = calls;
        pthread_mutex_unlock(&gStateLock);
    }
}

NSArray<NSDictionary *> *jinsb_engine_process_list(NSString *search, NSString **error) {
    return MEProcessListInternal(search, 0, error);
}

NSDictionary *jinsb_engine_attach(NSDictionary *arguments, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    double attachStart = MEDoubleMs();
    uint64_t attachCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t attachBytes0 = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);
    [gOpLock lock];
    @try {
        if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    id rawPid = arguments[@"pid"];
    if (rawPid == nil || [rawPid isKindOfClass:NSNull.class]) rawPid = nil;
    NSString *name = nil;
    for (NSString *key in @[@"name", @"process", @"app", @"bundle"]) {
        id v = arguments[key];
        if ([v isKindOfClass:NSString.class] && [(NSString *)v length]) { name = v; break; }
    }
    pid_t wantedPid = 0;
    BOOL havePid = NO;
    if (rawPid != nil) {
        if (!MEParsePIDArg(rawPid, &wantedPid) || wantedPid <= 0) {
            MEFail(error, @"kernel_task (pid 0) and invalid pids are not supported; pass an app process pid or name");
            return nil;
        }
        havePid = YES;
    }
    if (!havePid && !name.length) { MEFail(error, @"pid or name is required"); return nil; }
    NSDictionary *match = nil;
    NSArray<NSDictionary *> *list = nil;
    double lookupMs = 0;
    if (havePid) {
        double lookupStart = MEDoubleMs();
        uint64_t procAddr = 0;
        NSDictionary *entry = nil;
        if (MEAllProcFind(wantedPid, &procAddr, &entry) && entry) {
            match = entry;
            list = @[entry];
        }
        lookupMs = MEDoubleMs() - lookupStart;
    }
    if (!match) {
        NSString *listError = nil;
        double listStart = MEDoubleMs();
        list = jinsb_engine_process_list(nil, &listError);
        lookupMs = MEDoubleMs() - listStart;
        if (!list) { if (error) *error = listError ?: @"process listing failed"; return nil; }
        if (havePid) {
            for (NSDictionary *e in list) if ([e[@"pid"] intValue] == (int)wantedPid) { match = e; break; }
            if (!match) {
                pthread_mutex_lock(&gStateLock);
                BOOL wasAttached = (gAttachedPid == wantedPid);
                NSString *oldName = [gAttachedName copy];
                pthread_mutex_unlock(&gStateLock);
                if (wasAttached) {
                    NSString *why = [NSString stringWithFormat:@"Game process not running (stale attach: PID %d %@ was not found in allproc)", wantedPid, oldName ?: @"Game"];
                    MEClearStaleAttach(wantedPid, why);
                    MEFail(error, why);
                    return nil;
                }
                MEFail(error, [NSString stringWithFormat:@"pid %d was not found in allproc (process may have exited; use name Game for newest pid)", wantedPid]);
                return nil;
            }
        } else {
        NSString *trimmed = [name stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        NSMutableArray<NSDictionary *> *exact = [NSMutableArray array], *folded = [NSMutableArray array];
        for (NSDictionary *e in list) {
            NSString *n = e[@"name"] ?: @"";
            if ([n isEqualToString:trimmed]) [exact addObject:e];
            else if ([n caseInsensitiveCompare:trimmed] == NSOrderedSame) [folded addObject:e];
        }
        NSArray *hits = exact.count ? exact : folded;
        if (hits.count == 0) { MEFail(error, [NSString stringWithFormat:@"no process named %@", trimmed]); return nil; }
        if (hits.count > 1) {
            NSMutableArray<NSString *> *pids = [NSMutableArray array];
            for (NSDictionary *e in hits) [pids addObject:[e[@"pid"] stringValue]];
            MEFail(error, [NSString stringWithFormat:@"several processes named %@ (pids %@); pass pid", trimmed, [pids componentsJoinedByString:@", "]]);
            return nil;
        }
        match = hits.firstObject;
        }
    }
    BOOL matchedIsGame = [match[@"name"] caseInsensitiveCompare:@"Game"] == NSOrderedSame;
    pthread_mutex_lock(&gStateLock);
    gAttachedPid = (pid_t)[match[@"pid"] intValue];
    gAttachedName = [match[@"name"] copy];
    gAttachedUid = [match[@"uid"] unsignedIntValue];
    gAttachedGid = [match[@"gid"] unsignedIntValue];
    gAttachedKaddr = strtoull([match[@"kaddr"] UTF8String], NULL, 0);
    gAttachVerifyAt = MEDoubleMs();
    gAttachVerifyPid = gAttachedPid;
    gAttachVerifyOk = YES;
    gLastStaleAttachReason = nil;
    pthread_mutex_unlock(&gStateLock);
    atomic_store(&gAutoAttachDesired, matchedIsGame ? YES : NO);
    jinsb_engine_clear_results();
    double attachMs = MEDoubleMs() - attachStart;
    uint64_t attachCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - attachCalls0;
    uint64_t attachBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - attachBytes0;
    pthread_mutex_lock(&gStateLock);
    gTimings.attachMs = attachMs;
    gTimings.lastKreadCalls = attachCalls;
    gTimings.lastKreadBytes = attachBytes;
    pthread_mutex_unlock(&gStateLock);
    MELog(@"[mng] attach pid=%d name=%@ uid=%u gid=%u kaddr=%@ in %.2f ms (lookup %.2f ms, %lu processes, %llu kreads)",
          [match[@"pid"] intValue], match[@"name"] ?: @"?", [match[@"uid"] unsignedIntValue],
          [match[@"gid"] unsignedIntValue], match[@"kaddr"], attachMs, lookupMs, (unsigned long)list.count,
          (unsigned long long)attachCalls);
    return @{
        @"ok": @YES,
        @"pid": match[@"pid"],
        @"name": match[@"name"],
        @"uid": match[@"uid"],
        @"gid": match[@"gid"],
        @"kaddr": match[@"kaddr"],
        @"nameSource": match[@"nameSource"],
        @"elapsedMs": @(attachMs),
        @"lookupMs": @(lookupMs),
        @"processCount": @(list.count),
        @"directLookup": @(list.count == 1),
        @"kreadCalls": @(attachCalls),
        @"kreadBytes": @(attachBytes),
    };
    } @finally {
        [gOpLock unlock];
    }
}

// Start KRW helper: search the allproc list for the game process "Game" (exact name first, then case-insensitive;
// if several exact matches exist use the newest / largest pid) and attach to that pid with jinsb_engine_attach.
// [fixes8] Bounded: the process walk has an 8 s deadline, and Stop KRW sets gStopRequested which breaks the walk
// on the next process so a slow ANE session never freezes the Start/Stop UI or the Stop KRW teardown.
static const double kMEAttachGameTimeoutS = 8.0;
NSDictionary *jinsb_engine_attach_game(NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    double startedMs = MEDoubleMs();
    NSString *carrier = jinsb_engine_carrier_name();
    MELog(@"[mng] attach_game: searching Game (timeout %.1f s, carrier=%@%@)", kMEAttachGameTimeoutS, carrier,
          [carrier hasPrefix:@"ane"] ? @", ANE slow" : @"");
    atomic_store(&gAutoAttachDesired, YES);
    NSString *listError = nil;
    NSArray<NSDictionary *> *list = MEProcessListInternal(@"Game", kMEAttachGameTimeoutS, &listError);
    if (!list) {
        NSString *msg = listError ?: @"process listing failed";
        MELog(@"[mng] attach_game: auto-attach skipped (%@, %.0f ms, carrier=%@)", msg, MEDoubleMs() - startedMs, carrier);
        MEFail(error, msg);
        return nil;
    }
    NSDictionary *exact = nil, *folded = nil;
    NSMutableArray<NSString *> *exactPids = [NSMutableArray array];
    int bestPid = -1;
    for (NSDictionary *e in list) {
        NSString *n = [e[@"name"] isKindOfClass:NSString.class] ? e[@"name"] : @"";
        if ([n isEqualToString:@"Game"]) {
            int pid = [e[@"pid"] intValue];
            [exactPids addObject:[@(pid) stringValue]];
            if (pid > bestPid) { bestPid = pid; exact = e; }
        } else if (!folded && [n caseInsensitiveCompare:@"Game"] == NSOrderedSame) {
            folded = e;
        }
    }
    NSDictionary *match = exact ?: folded;
    if (!match) {
        NSMutableArray<NSString *> *names = [NSMutableArray array];
        for (NSDictionary *e in list) { NSString *n = e[@"name"] ?: @""; if (n.length && [names indexOfObject:n] == NSNotFound) [names addObject:n]; }
        MELog(@"[mng] attach_game: Game process not running (processes seen: %lu, sample: %@)", (unsigned long)list.count,
              [[names subarrayWithRange:NSMakeRange(0, MIN((NSUInteger)10, names.count))] componentsJoinedByString:@","]);
        MEFail(error, @"Game process not running");
        return nil;
    }
    if (exactPids.count > 1) {
        MELog(@"[mng] attach_game: several processes named Game (pids %@); using pid %@", [exactPids componentsJoinedByString:@", "], match[@"pid"]);
    }
    NSDictionary *attached = jinsb_engine_attach(@{@"pid": match[@"pid"]}, error);
    if (attached) MELog(@"[mng] attach_game: attached %@ pid=%@ (carrier=%@, %.0f ms)", attached[@"name"] ?: @"Game",
                        attached[@"pid"] ?: @0, carrier, MEDoubleMs() - startedMs);
    else MELog(@"[mng] attach_game: attach failed (%@, %.0f ms, carrier=%@)", (error && *error) ? *error : @"unknown",
               MEDoubleMs() - startedMs, carrier);
    return attached;
}

NSDictionary *jinsb_engine_target_status(void) {
    MEInit();
    NSString *staleReason = nil;
    pid_t verified = 0;
    BOOL alive = MEValidateAttachedTarget(&verified, &staleReason);
    if (!alive) {
        if (MESnapshotReady()) MEMaybeScheduleAutoReattach(staleReason ?: @"no attached target");
        return @{ @"attached": @NO, @"staleCleared": @(staleReason != nil ? YES : NO),
                  @"staleReason": staleReason ?: @"", @"verified": @NO,
                  @"autoAttachDesired": @(atomic_load(&gAutoAttachDesired) ? YES : NO) };
    }
    pthread_mutex_lock(&gStateLock);
    pid_t pid = gAttachedPid;
    NSString *name = gAttachedName;
    uint32_t uid = gAttachedUid, gid = gAttachedGid;
    uint64_t kaddr = gAttachedKaddr;
    pthread_mutex_unlock(&gStateLock);
    if (pid <= 0) return @{ @"attached": @NO };
    return @{ @"attached": @YES, @"verified": @YES, @"pid": @(pid), @"name": name ?: @"", @"uid": @(uid), @"gid": @(gid), @"kaddr": MEHex(kaddr) };
}

pid_t jinsb_engine_attached_pid(void) {
    MEInit();
    pthread_mutex_lock(&gStateLock);
    pid_t pid = gAttachedPid;
    pthread_mutex_unlock(&gStateLock);
    return pid;
}

BOOL jinsb_engine_read_fast(pid_t pid, uint64_t address, void *output, size_t length, NSString **error) {
    MEInit();
    if (error) *error = nil;
    atomic_fetch_add_explicit(&gFastReadCalls, 1, memory_order_relaxed);
    if (!output && length) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return MEFail(error, @"missing output buffer"); }
    if (length == 0) return YES;
    if (length > kMEMaxTransfer) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return MEFail(error, @"length exceeds the 1 MiB transfer limit"); }
    if (!MESnapshotReady()) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return MEFail(error, @"KRW session is not running; call run_exploit first"); }
    uint64_t end = 0;
    if (__builtin_add_overflow(address, (uint64_t)length - 1, &end) || address < 0x1000 || end > kMEUserVAMax) {
        atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed);
        return MEFail(error, @"address range is not a user virtual address");
    }
    [gOpLock lock];
    @try {
        if (!MESnapshotReady()) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return MEFail(error, @"KRW session is not running; call run_exploit first"); }
        pid_t target = 0;
        if (!MEResolveTargetPid(pid, &target, error)) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return NO; }
        uint64_t epoch = atomic_load_explicit(&gSessionEpoch, memory_order_acquire);
        if (!gFastContextValid || gFastContextPid != target || gFastContextEpoch != epoch) {
            gFastContextValid = NO;
            MEContext context;
            if (!MEResolveContext(target, &context, NULL, NULL, NULL, error)) { atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed); return NO; }
            gFastContext = context;
            gFastContextPid = target;
            gFastContextEpoch = epoch;
            gFastContextValid = YES;
        }
        if (!MEReadRangeWithContext(&gFastContext, address, length, output, error)) {
            gFastContextValid = NO;         // the pmap may have changed: re-resolve on the next call
            atomic_fetch_add_explicit(&gFastReadFailures, 1, memory_order_relaxed);
            return NO;
        }
        atomic_fetch_add_explicit(&gFastReadBytes, (uint64_t)length, memory_order_relaxed);
        return YES;
    } @finally {
        [gOpLock unlock];
    }
}

#pragma mark - Regions and modules

static NSString *MEProtectionString(uint32_t prot) {
    char text[4] = {'-', '-', '-'};
    if (prot & 1) text[0] = 'r';
    if (prot & 2) text[1] = 'w';
    if (prot & 4) text[2] = 'x';
    return [[NSString alloc] initWithBytes:text length:3 encoding:NSASCIIStringEncoding];
}

static BOOL MEReadRegions(MEContext *context, uint64_t map, NSArray<NSDictionary *> **out, NSString **error) {
    uint64_t sentinel = map + kMERegionMapHdrOffset;
    uint32_t nentries = 0;
    if (!MERead32(map + kMERegionMapHdrNEntriesOffset, &nentries) || nentries > kMERegionMaxRegions) {
        return MEFail(error, @"vm_map header did not validate");
    }
    uint64_t entry = 0;
    if (!MEReadPointerBits(map + kMERegionMapHdrNextOffset, context->vaBits, &entry)) {
        return MEFail(error, @"vm_map first entry pointer is invalid");
    }
    NSMutableArray<NSDictionary *> *regions = [NSMutableArray array];
    uint64_t limit = (uint64_t)nentries + 16;
    if (limit < 16) limit = 16;
    if (limit > kMERegionMaxRegions) limit = kMERegionMaxRegions;
    uint64_t previousAddress = 0;
    for (uint64_t index = 0; index < limit; ++index) {
        if (!entry || entry == sentinel) break;
        if (!MEIsKernelPointer(entry, context->vaBits)) {
            if (regions.count == 0) return MEFail(error, @"vm_map entry pointer did not validate");
            break;
        }
        uint64_t start = 0, end = 0, next = 0;
        uint32_t flags = 0, objectBits = 0;
        if (!MERead64(entry + kMERegionEntryStartOffset, &start) ||
            !MERead64(entry + kMERegionEntryEndOffset, &end) ||
            !MERead32(entry + kMERegionEntryFlagsOffset, &flags) ||
            !MERead32(entry + kMERegionEntryObjectOffset, &objectBits)) {
            if (regions.count == 0) return MEFail(error, @"vm_map entry fields were unreadable");
            break;
        }
        if (start < 0x1000 || start >= end || end > kMEUserAddressLimit) {
            if (regions.count == 0) {
                return MEFail(error, [NSString stringWithFormat:@"vm_map entry bounds did not validate (0x%016llx-0x%016llx)", (unsigned long long)start, (unsigned long long)end]);
            }
            break;
        }
        uint32_t prot = (uint32_t)((flags >> kMERegionEntryProtShift) & kMERegionEntryProtMask);
        [regions addObject:@{
            @"start": MEHex(start),
            @"end": MEHex(end),
            @"startNum": @(start),
            @"endNum": @(end),
            @"size": @(end - start),
            @"prot": @(prot),
            @"protString": MEProtectionString(prot),
            @"isSubMap": @((objectBits & 3U) == 3U),
        }];
        if (!MEReadPointerBits(entry + kMERegionEntryNextOffset, context->vaBits, &next) || next == entry || next == previousAddress) break;
        previousAddress = entry;
        entry = next;
    }
    if (out) *out = [regions copy];
    return YES;
}

static NSArray<NSDictionary *> *MEBuildModules(MEContext *context, pid_t pid, NSString *processName, NSArray<NSDictionary *> *regions) {
    NSMutableArray<NSDictionary *> *modules = [NSMutableArray array];
    NSMutableSet<NSString *> *seenStarts = [NSMutableSet set];
    for (NSDictionary *region in regions) {
        uint64_t base = [region[@"startNum"] unsignedLongLongValue];
        uint32_t prot = [region[@"prot"] unsignedIntValue];
        if ((prot & 1U) == 0 || base < 0x1000) continue;
        NSData *headerData = nil;
        if (!MEMReadWithContext(context, base, 32, &headerData, NULL) || headerData.length < 32) continue;
        const uint8_t *header = headerData.bytes;
        uint32_t magic = 0, filetype = 0, ncmds = 0, sizeofcmds = 0;
        memcpy(&magic, header, 4);
        if (magic != MH_MAGIC_64) continue;
        memcpy(&filetype, header + 12, 4);
        memcpy(&ncmds, header + 16, 4);
        memcpy(&sizeofcmds, header + 20, 4);
        if (ncmds == 0 || ncmds > 20000 || sizeofcmds < 8 || sizeofcmds > (1U << 20)) continue;
        NSData *commands = nil;
        if (!MEMReadWithContext(context, base + 32, sizeofcmds, &commands, NULL) || commands.length != sizeofcmds) continue;
        const uint8_t *bytes = commands.bytes;
        size_t length = commands.length;
        uint64_t vmEnd = 0;
        int64_t headerVaddr = -1;
        BOOL multiHeader = NO;
        NSString *dylibPath = nil;
        size_t offset = 0;
        for (uint32_t index = 0; index < ncmds && offset + 8 <= length; ++index) {
            uint32_t cmd = 0, cmdsize = 0;
            memcpy(&cmd, bytes + offset, 4);
            memcpy(&cmdsize, bytes + offset + 4, 4);
            if (cmdsize < 8 || offset + cmdsize > length) break;
            if (cmd == LC_SEGMENT_64 && cmdsize >= 72) {
                uint64_t vmaddr = 0, vmsize = 0, fileoff = 0, filesize = 0;
                memcpy(&vmaddr, bytes + offset + 24, 8);
                memcpy(&vmsize, bytes + offset + 32, 8);
                memcpy(&fileoff, bytes + offset + 40, 8);
                memcpy(&filesize, bytes + offset + 48, 8);
                if (fileoff == 0 && filesize > 0) {
                    if (headerVaddr != -1) { multiHeader = YES; break; }
                    headerVaddr = (int64_t)vmaddr;
                }
                if (vmsize && vmEnd < vmaddr + vmsize) vmEnd = vmaddr + vmsize;
            } else if (cmd == LC_ID_DYLIB && cmdsize >= 24 && !dylibPath) {
                uint32_t nameOffset = 0;
                memcpy(&nameOffset, bytes + offset + 8, 4);
                if (nameOffset < cmdsize) {
                    const char *nameBytes = (const char *)(bytes + offset + nameOffset);
                    size_t maxLength = cmdsize - nameOffset;
                    size_t nameLength = strnlen(nameBytes, maxLength);
                    if (nameLength > 0 && nameLength < maxLength) {
                        NSString *path = [[NSString alloc] initWithBytes:nameBytes length:nameLength encoding:NSUTF8StringEncoding];
                        if (path.length) dylibPath = path;
                    }
                }
            }
            offset += cmdsize;
        }
        if (multiHeader || vmEnd == 0 || headerVaddr < 0) continue;
        if (vmEnd <= (uint64_t)headerVaddr) continue;
        uint64_t size = vmEnd - (uint64_t)headerVaddr;
        if (size == 0 || size > (1ULL << 32)) continue;
        NSString *key = [NSString stringWithFormat:@"%llu", (unsigned long long)base];
        if ([seenStarts containsObject:key]) continue;
        [seenStarts addObject:key];
        BOOL isMain = (filetype == MH_EXECUTE);
        NSString *name = dylibPath;
        if (!name.length) name = isMain ? [@"/" stringByAppendingString:processName.length ? processName : @"main"] : @"<Unknown>";
        [modules addObject:@{@"name": name, @"start": MEHex(base), @"end": MEHex(base + size), @"filetype": @(filetype), @"isMain": @(isMain)}];
    }
    [modules sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
        BOOL ma = [a[@"isMain"] boolValue], mb = [b[@"isMain"] boolValue];
        if (ma != mb) return ma ? NSOrderedAscending : NSOrderedDescending;
        uint64_t sa = strtoull([a[@"start"] UTF8String], NULL, 0), sb = strtoull([b[@"start"] UTF8String], NULL, 0);
        return sa < sb ? NSOrderedAscending : sa > sb ? NSOrderedDescending : NSOrderedSame;
    }];
    (void)pid;
    return [modules copy];
}

NSDictionary *jinsb_engine_regions(pid_t pid, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    double regionsStart = MEDoubleMs();
    uint64_t regionsCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t regionsBytes0 = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);
    [gOpLock lock];
    @try {
        pid_t target = 0;
        if (!MEResolveTargetPid(pid, &target, error)) return nil;
        MEContext context;
        uint64_t map = 0;
        double resolveStart = MEDoubleMs();
        if (!MEResolveContext(target, &context, NULL, &map, NULL, error)) return nil;
        double resolveMs = MEDoubleMs() - resolveStart;
        NSArray<NSDictionary *> *regions = nil;
        double walkStart = MEDoubleMs();
        if (!MEReadRegions(&context, map, &regions, error)) return nil;
        double walkMs = MEDoubleMs() - walkStart;
        NSString *processName = nil;
        pthread_mutex_lock(&gStateLock);
        processName = gAttachedName;
        pthread_mutex_unlock(&gStateLock);
        double modulesStart = MEDoubleMs();
        NSArray<NSDictionary *> *modules = MEBuildModules(&context, target, processName, regions);
        double modulesMs = MEDoubleMs() - modulesStart;
        double regionsMs = MEDoubleMs() - regionsStart;
        uint64_t regionsCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - regionsCalls0;
        uint64_t regionsBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - regionsBytes0;
        pthread_mutex_lock(&gStateLock);
        gTimings.listRegionsMs = regionsMs;
        gTimings.resolveMs = resolveMs;
        gTimings.lastKreadCalls = regionsCalls;
        gTimings.lastKreadBytes = regionsBytes;
        pthread_mutex_unlock(&gStateLock);
        MELog(@"[mng] list_regions pid=%d -> %lu regions, %lu modules in %.2f ms (resolve %.2f, vm_map %.2f, modules %.2f, %llu kreads)",
              (int)target, (unsigned long)regions.count, (unsigned long)modules.count,
              regionsMs, resolveMs, walkMs, modulesMs, (unsigned long long)regionsCalls);
        return @{@"ok": @YES, @"pid": @(target), @"regions": regions, @"modules": modules ?: @[],
                 @"count": @(regions.count), @"moduleCount": @(modules.count),
                 @"elapsedMs": @(regionsMs), @"resolveMs": @(resolveMs),
                 @"walkMs": @(walkMs), @"modulesMs": @(modulesMs),
                 @"kreadCalls": @(regionsCalls), @"kreadBytes": @(regionsBytes)};
    } @finally {
        [gOpLock unlock];
    }
}

#pragma mark - Read / write / values

static NSString *MEAsciiDump(NSData *data, NSUInteger maxBytes) {
    const uint8_t *bytes = data.bytes;
    NSUInteger length = MIN(data.length, maxBytes);
    NSMutableString *ascii = [NSMutableString string];
    for (NSUInteger offset = 0; offset < length; offset += 16) {
        NSUInteger count = MIN((NSUInteger)16, length - offset);
        [ascii appendFormat:@"%08lx  ", (unsigned long)offset];
        for (NSUInteger i = 0; i < count; ++i) {
            uint8_t c = bytes[offset + i];
            [ascii appendFormat:@"%c", (c >= 0x20 && c <= 0x7e) ? (char)c : '.'];
        }
        [ascii appendString:@"\n"];
    }
    if (data.length > maxBytes) [ascii appendFormat:@"... (%lu more bytes)\n", (unsigned long)(data.length - maxBytes)];
    return ascii;
}

NSDictionary *jinsb_engine_read_memory(uint64_t address, uint64_t length, pid_t pid, NSString **error) {
    MEInit();
    if (error) *error = nil;
    atomic_fetch_add_explicit(&gReadMemoryCalls, 1, memory_order_relaxed);
    if (!MESnapshotReady()) { atomic_fetch_add_explicit(&gReadMemoryFailures, 1, memory_order_relaxed); MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    if (length == 0 || length > 65536) { atomic_fetch_add_explicit(&gReadMemoryFailures, 1, memory_order_relaxed); MEFail(error, @"length must be 1..65536"); return nil; }
    double readStart = MEDoubleMs();
    uint64_t readCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t readBytes0 = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);
    [gOpLock lock];
    BOOL meReadOk = NO;
    @try {
        NSData *data = nil;
        if (address >= UINT64_C(0xffff000000000000)) {
            if (!MERead(0, address, (size_t)length, &data, error)) return nil;
        } else {
            pid_t target = 0;
            if (!MEResolveTargetPid(pid, &target, error)) return nil;
            if (!MERead(target, address, (size_t)length, &data, error)) return nil;
        }
        const uint8_t *bytes = data.bytes;
        NSMutableString *hex = [NSMutableString stringWithCapacity:data.length * 2];
        for (NSUInteger i = 0; i < data.length; ++i) [hex appendFormat:@"%02x", bytes[i]];
        double readMs = MEDoubleMs() - readStart;
        uint64_t readCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - readCalls0;
        uint64_t readBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - readBytes0;
        pthread_mutex_lock(&gStateLock);
        gTimings.readMemoryMs = readMs;
        gTimings.lastKreadCalls = readCalls;
        gTimings.lastKreadBytes = readBytes;
        double resolveMs = gTimings.resolveMs;
        double rangeMs = gTimings.rangeReadMs;
        pthread_mutex_unlock(&gStateLock);
        meReadOk = YES;
        return @{
            @"ok": @YES,
            @"address": MEHex(address),
            @"length": @(data.length),
            @"hex": hex,
            @"ascii": MEAsciiDump(data, 4096),
            @"base64": [data base64EncodedStringWithOptions:0] ?: @"",
            @"elapsedMs": @(readMs),
            @"resolveMs": @(resolveMs),
            @"rangeReadMs": @(rangeMs),
            @"kreadCalls": @(readCalls),
            @"kreadBytes": @(readBytes),
        };
    } @finally {
        [gOpLock unlock];
        if (!meReadOk) atomic_fetch_add_explicit(&gReadMemoryFailures, 1, memory_order_relaxed);
    }
}

static size_t METypeSize(MEEngineType type) {
    switch (type) {
        case MEEngineTypeI8: case MEEngineTypeU8: return 1;
        case MEEngineTypeI16: case MEEngineTypeU16: return 2;
        case MEEngineTypeI32: case MEEngineTypeU32: case MEEngineTypeF32: return 4;
        case MEEngineTypeI64: case MEEngineTypeU64: case MEEngineTypeF64: return 8;
        default: return 0;
    }
}

static NSString *METypeName(MEEngineType type) {
    switch (type) {
        case MEEngineTypeI8: return @"I8";
        case MEEngineTypeU8: return @"U8";
        case MEEngineTypeI16: return @"I16";
        case MEEngineTypeU16: return @"U16";
        case MEEngineTypeI32: return @"I32";
        case MEEngineTypeU32: return @"U32";
        case MEEngineTypeI64: return @"I64";
        case MEEngineTypeU64: return @"U64";
        case MEEngineTypeF32: return @"F32";
        case MEEngineTypeF64: return @"F64";
        default: return @"";
    }
}

static BOOL METypeFromString(NSString *text, MEEngineType *type) {
    if (!text || ![text isKindOfClass:NSString.class]) return NO;
    NSString *upper = [[text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] uppercaseString];
    if ([upper hasPrefix:@"0X"]) upper = [upper substringFromIndex:2];
    static NSDictionary<NSString *, NSNumber *> *map;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        map = @{@"I8": @(MEEngineTypeI8), @"U8": @(MEEngineTypeU8), @"I16": @(MEEngineTypeI16), @"U16": @(MEEngineTypeU16),
                @"I32": @(MEEngineTypeI32), @"U32": @(MEEngineTypeU32), @"I64": @(MEEngineTypeI64), @"U64": @(MEEngineTypeU64),
                @"F32": @(MEEngineTypeF32), @"F64": @(MEEngineTypeF64), @"FLOAT": @(MEEngineTypeF32), @"DOUBLE": @(MEEngineTypeF64),
                @"INT8": @(MEEngineTypeI8), @"UINT8": @(MEEngineTypeU8), @"INT16": @(MEEngineTypeI16), @"UINT16": @(MEEngineTypeU16),
                @"INT32": @(MEEngineTypeI32), @"UINT32": @(MEEngineTypeU32), @"INT64": @(MEEngineTypeI64), @"UINT64": @(MEEngineTypeU64)};
    });
    NSNumber *v = map[upper];
    if (!v) return NO;
    if (type) *type = (MEEngineType)v.integerValue;
    return YES;
}

static NSString *METrim(NSString *text) {
    if (!text || ![text isKindOfClass:NSString.class]) return @"";
    return [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
}

static BOOL MEParseSigned(NSString *text, int64_t *out) {
    NSString *trimmed = METrim(text);
    if (trimmed.length == 0 || trimmed.length > 64) return NO;
    const char *c = trimmed.UTF8String;
    int base = ([trimmed hasPrefix:@"0x"] || [trimmed hasPrefix:@"0X"]) ? 16 : 10;
    errno = 0;
    char *end = NULL;
    long long value = strtoll(c, &end, base);
    if (errno == ERANGE || !end || end == c || *end != '\0') return NO;
    *out = (int64_t)value;
    return YES;
}

static BOOL MEParseUnsigned(NSString *text, uint64_t *out) {
    NSString *trimmed = METrim(text);
    if (trimmed.length == 0 || trimmed.length > 64) return NO;
    const char *c = trimmed.UTF8String;
    int base = ([trimmed hasPrefix:@"0x"] || [trimmed hasPrefix:@"0X"]) ? 16 : 10;
    errno = 0;
    char *end = NULL;
    unsigned long long value = strtoull(c, &end, base);
    if (errno == ERANGE || !end || end == c || *end != '\0') return NO;
    *out = (uint64_t)value;
    return YES;
}

static BOOL MEParseDouble(NSString *text, double *out) {
    NSString *trimmed = METrim(text);
    if (trimmed.length == 0 || trimmed.length > 128) return NO;
    const char *c = trimmed.UTF8String;
    errno = 0;
    char *end = NULL;
    double value = strtod(c, &end);
    if (errno == ERANGE || !end || end == c || *end != '\0') return NO;
    *out = value;
    return YES;
}

static BOOL MEParseFloat(NSString *text, float *out) {
    NSString *trimmed = METrim(text);
    if (trimmed.length == 0 || trimmed.length > 128) return NO;
    const char *c = trimmed.UTF8String;
    errno = 0;
    char *end = NULL;
    float value = strtof(c, &end);
    if (errno == ERANGE || !end || end == c || *end != '\0') return NO;
    *out = value;
    return YES;
}

static BOOL MEParseTarget(NSString *value, NSString *typeText, MEMatch *match, NSString **error) {
    memset(match, 0, sizeof(*match));
    MEEngineType type = MEEngineTypeError;
    if (!METypeFromString(typeText, &type)) {
        return MEFail(error, [NSString stringWithFormat:@"unsupported value type: %@", typeText ?: @"(null)"]);
    }
    match->type = type;
    match->isFloat = (type == MEEngineTypeF32 || type == MEEngineTypeF64);
    match->isUnsigned = (type == MEEngineTypeU8 || type == MEEngineTypeU16 || type == MEEngineTypeU32 || type == MEEngineTypeU64);
    NSString *trimmed = METrim(value);
    if (trimmed.length == 0 || trimmed.length > 160) return MEFail(error, @"missing search value");
    NSArray<NSString *> *parts = [trimmed componentsSeparatedByCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"~～"]];
    if (parts.count == 0 || parts.count > 2) return MEFail(error, @"invalid value range");
    NSString *first = METrim(parts[0]);
    NSString *second = parts.count == 2 ? METrim(parts[1]) : first;
    if (first.length == 0 || second.length == 0) return MEFail(error, @"invalid value range");
    if (type == MEEngineTypeF32) {
        float a = 0, b = 0;
        if (!MEParseFloat(first, &a) || !MEParseFloat(second, &b)) return MEFail(error, @"F32 value could not be parsed");
        match->loF = a; match->hiF = b;
        return YES;
    }
    if (type == MEEngineTypeF64) {
        double a = 0, b = 0;
        if (!MEParseDouble(first, &a) || !MEParseDouble(second, &b)) return MEFail(error, @"F64 value could not be parsed");
        match->loD = a; match->hiD = b;
        return YES;
    }
    if (match->isUnsigned) {
        uint64_t a = 0, b = 0;
        if (!MEParseUnsigned(first, &a) || !MEParseUnsigned(second, &b)) return MEFail(error, @"unsigned value could not be parsed");
        match->loU = a; match->hiU = b;
        return YES;
    }
    int64_t a = 0, b = 0;
    if (!MEParseSigned(first, &a) || !MEParseSigned(second, &b)) return MEFail(error, @"signed value could not be parsed");
    match->loI = a; match->hiI = b;
    return YES;
}

static BOOL MEParseValueBytes(NSString *value, MEEngineType type, uint8_t out[8], NSString **error) {
    memset(out, 0, 8);
    NSString *trimmed = METrim(value);
    if (trimmed.length == 0 || trimmed.length > 128) return MEFail(error, @"missing value");
    if ([trimmed rangeOfCharacterFromSet:[NSCharacterSet characterSetWithCharactersInString:@"~～"]].location != NSNotFound) {
        return MEFail(error, @"a single value is required here");
    }
    switch (type) {
        case MEEngineTypeI8: { int64_t v = 0; if (!MEParseSigned(trimmed, &v)) break; int8_t x = (int8_t)v; memcpy(out, &x, 1); return YES; }
        case MEEngineTypeU8: { uint64_t v = 0; if (!MEParseUnsigned(trimmed, &v)) break; uint8_t x = (uint8_t)v; memcpy(out, &x, 1); return YES; }
        case MEEngineTypeI16: { int64_t v = 0; if (!MEParseSigned(trimmed, &v)) break; int16_t x = (int16_t)v; memcpy(out, &x, 2); return YES; }
        case MEEngineTypeU16: { uint64_t v = 0; if (!MEParseUnsigned(trimmed, &v)) break; uint16_t x = (uint16_t)v; memcpy(out, &x, 2); return YES; }
        case MEEngineTypeI32: { int64_t v = 0; if (!MEParseSigned(trimmed, &v)) break; int32_t x = (int32_t)v; memcpy(out, &x, 4); return YES; }
        case MEEngineTypeU32: { uint64_t v = 0; if (!MEParseUnsigned(trimmed, &v)) break; uint32_t x = (uint32_t)v; memcpy(out, &x, 4); return YES; }
        case MEEngineTypeI64: { int64_t v = 0; if (!MEParseSigned(trimmed, &v)) break; memcpy(out, &v, 8); return YES; }
        case MEEngineTypeU64: { uint64_t v = 0; if (!MEParseUnsigned(trimmed, &v)) break; memcpy(out, &v, 8); return YES; }
        case MEEngineTypeF32: { float v = 0; if (!MEParseFloat(trimmed, &v)) break; memcpy(out, &v, 4); return YES; }
        case MEEngineTypeF64: { double v = 0; if (!MEParseDouble(trimmed, &v)) break; memcpy(out, &v, 8); return YES; }
        default: break;
    }
    return MEFail(error, [NSString stringWithFormat:@"value does not match type %@", METypeName(type)]);
}

static NSString *MEFormatValue(const uint8_t *bytes, MEEngineType type) {
    switch (type) {
        case MEEngineTypeI8: { int8_t v = 0; memcpy(&v, bytes, 1); return [NSString stringWithFormat:@"%d", (int)v]; }
        case MEEngineTypeU8: return [NSString stringWithFormat:@"%u", (unsigned)bytes[0]];
        case MEEngineTypeI16: { int16_t v = 0; memcpy(&v, bytes, 2); return [NSString stringWithFormat:@"%d", (int)v]; }
        case MEEngineTypeU16: { uint16_t v = 0; memcpy(&v, bytes, 2); return [NSString stringWithFormat:@"%u", (unsigned)v]; }
        case MEEngineTypeI32: { int32_t v = 0; memcpy(&v, bytes, 4); return [NSString stringWithFormat:@"%d", v]; }
        case MEEngineTypeU32: { uint32_t v = 0; memcpy(&v, bytes, 4); return [NSString stringWithFormat:@"%u", v]; }
        case MEEngineTypeI64: { int64_t v = 0; memcpy(&v, bytes, 8); return [NSString stringWithFormat:@"%lld", v]; }
        case MEEngineTypeU64: { uint64_t v = 0; memcpy(&v, bytes, 8); return [NSString stringWithFormat:@"%llu", v]; }
        case MEEngineTypeF32: {
            uint32_t bits = 0; memcpy(&bits, bytes, 4); float v = 0; memcpy(&v, bytes, 4);
            NSString *fmt = (bits && fabsf(v) < 1.0f) ? @"%g" : @"%f";
            return [NSString stringWithFormat:fmt, v];
        }
        case MEEngineTypeF64: {
            uint64_t bits = 0; memcpy(&bits, bytes, 8); double v = 0; memcpy(&v, bytes, 8);
            NSString *fmt = (bits && fabs(v) < 1.0) ? @"%g" : @"%f";
            return [NSString stringWithFormat:fmt, v];
        }
        default: return @"";
    }
}

static id MENumericValue(const uint8_t *bytes, MEEngineType type) {
    switch (type) {
        case MEEngineTypeI8: { int8_t v = 0; memcpy(&v, bytes, 1); return @(v); }
        case MEEngineTypeU8: return @(bytes[0]);
        case MEEngineTypeI16: { int16_t v = 0; memcpy(&v, bytes, 2); return @(v); }
        case MEEngineTypeU16: { uint16_t v = 0; memcpy(&v, bytes, 2); return @(v); }
        case MEEngineTypeI32: { int32_t v = 0; memcpy(&v, bytes, 4); return @(v); }
        case MEEngineTypeU32: { uint32_t v = 0; memcpy(&v, bytes, 4); return @(v); }
        case MEEngineTypeF32: { float v = 0; memcpy(&v, bytes, 4); return isfinite(v) ? @((double)v) : (id)[NSNull null]; }
        case MEEngineTypeF64: { double v = 0; memcpy(&v, bytes, 8); return isfinite(v) ? @(v) : (id)[NSNull null]; }
        default: return [NSNull null];
    }
}

static BOOL MEMatches(const MEMatch *match, const uint8_t *p) {
    switch (match->type) {
        case MEEngineTypeI8: { int8_t v = 0; memcpy(&v, p, 1); return v >= match->loI && v <= match->hiI; }
        case MEEngineTypeU8: return p[0] >= match->loU && p[0] <= match->hiU;
        case MEEngineTypeI16: { int16_t v = 0; memcpy(&v, p, 2); return v >= match->loI && v <= match->hiI; }
        case MEEngineTypeU16: { uint16_t v = 0; memcpy(&v, p, 2); return v >= match->loU && v <= match->hiU; }
        case MEEngineTypeI32: { int32_t v = 0; memcpy(&v, p, 4); return v >= match->loI && v <= match->hiI; }
        case MEEngineTypeU32: { uint32_t v = 0; memcpy(&v, p, 4); return v >= match->loU && v <= match->hiU; }
        case MEEngineTypeI64: { int64_t v = 0; memcpy(&v, p, 8); return v >= match->loI && v <= match->hiI; }
        case MEEngineTypeU64: { uint64_t v = 0; memcpy(&v, p, 8); return v >= match->loU && v <= match->hiU; }
        case MEEngineTypeF32: { float v = 0; memcpy(&v, p, 4); return v >= match->loF && v <= match->hiF; }
        case MEEngineTypeF64: { double v = 0; memcpy(&v, p, 8); return v >= match->loD && v <= match->hiD; }
        default: return NO;
    }
}

NSDictionary *jinsb_engine_get_value(uint64_t address, NSString *typeText, pid_t pid, NSString **error) {
    MEInit();
    if (error) *error = nil;
    atomic_fetch_add_explicit(&gGetValueCalls, 1, memory_order_relaxed);
    if (!MESnapshotReady()) { atomic_fetch_add_explicit(&gGetValueFailures, 1, memory_order_relaxed); MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    MEEngineType type = MEEngineTypeError;
    if (!METypeFromString(typeText, &type)) { atomic_fetch_add_explicit(&gGetValueFailures, 1, memory_order_relaxed); MEFail(error, @"unsupported value type (use I8/U8/I16/U16/I32/U32/I64/U64/F32/F64)"); return nil; }
    size_t valueSize = METypeSize(type);
    double valueStart = MEDoubleMs();
    uint64_t valueCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t valueBytes0 = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);
    [gOpLock lock];
    BOOL meValueOk = NO;
    @try {
        NSData *data = nil;
        if (address >= UINT64_C(0xffff000000000000)) {
            if (!MERead(0, address, valueSize, &data, error)) return nil;
        } else {
            pid_t target = 0;
            if (!MEResolveTargetPid(pid, &target, error)) return nil;
            if (!MERead(target, address, valueSize, &data, error)) return nil;
        }
        if (data.length < valueSize) { MEFail(error, @"memory read failed"); return nil; }
        NSString *formatted = MEFormatValue(data.bytes, type);
        double valueMs = MEDoubleMs() - valueStart;
        uint64_t valueCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - valueCalls0;
        uint64_t valueBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - valueBytes0;
        pthread_mutex_lock(&gStateLock);
        gTimings.getValueMs = valueMs;
        gTimings.lastKreadCalls = valueCalls;
        gTimings.lastKreadBytes = valueBytes;
        double resolveMs = gTimings.resolveMs;
        double rangeMs = gTimings.rangeReadMs;
        pthread_mutex_unlock(&gStateLock);
        meValueOk = YES;
        return @{
            @"ok": @YES,
            @"address": MEHex(address),
            @"type": METypeName(type),
            @"value": formatted ?: @"",
            @"formatted": formatted ?: @"",
            @"number": MENumericValue(data.bytes, type) ?: [NSNull null],
            @"size": @(valueSize),
            @"elapsedMs": @(valueMs),
            @"resolveMs": @(resolveMs),
            @"rangeReadMs": @(rangeMs),
            @"kreadCalls": @(valueCalls),
            @"kreadBytes": @(valueBytes),
        };
    } @finally {
        [gOpLock unlock];
        if (!meValueOk) atomic_fetch_add_explicit(&gGetValueFailures, 1, memory_order_relaxed);
    }
}

NSDictionary *jinsb_engine_set_value(uint64_t address, NSString *value, NSString *typeText, pid_t pid, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!atomic_load(&gWriteGate)) { MEFail(error, @"read-only: write gate is closed (call write_gate {enabled:true} first)"); return nil; }
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    MEEngineType type = MEEngineTypeError;
    if (!METypeFromString(typeText, &type)) { MEFail(error, @"unsupported value type (use I8/U8/I16/U16/I32/U32/I64/U64/F32/F64)"); return nil; }
    size_t valueSize = METypeSize(type);
    uint8_t bytes[8] = {0};
    if (!MEParseValueBytes(value, type, bytes, error)) return nil;
    [gOpLock lock];
    @try {
        pid_t target = 0;
        if (!MEResolveTargetPid(pid, &target, error)) return nil;
        NSData *payload = [NSData dataWithBytes:bytes length:valueSize];
        if (!MEMWriteInternal(target, address, payload, YES, error)) return nil;
        NSString *formatted = MEFormatValue(bytes, type);
        MELog(@"[mng] set_value pid=%d addr=%llx %@=%@", (int)target, (unsigned long long)address, METypeName(type), formatted);
        return @{
            @"ok": @YES,
            @"pid": @(target),
            @"address": MEHex(address),
            @"type": METypeName(type),
            @"value": formatted ?: @"",
            @"formatted": formatted ?: @"",
            @"verified": @YES,
        };
    } @finally {
        [gOpLock unlock];
    }
}

NSDictionary *jinsb_engine_write_memory(uint64_t address, NSData *data, pid_t pid, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!atomic_load(&gWriteGate)) { MEFail(error, @"read-only: write gate is closed (call write_gate {enabled:true} first)"); return nil; }
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    if (!data.length || data.length > kMEMaxTransfer) { MEFail(error, @"data must be 1..1048576 bytes"); return nil; }
    [gOpLock lock];
    @try {
        pid_t target = 0;
        if (!MEResolveTargetPid(pid, &target, error)) return nil;
        if (!MEMWriteInternal(target, address, data, YES, error)) return nil;
        MELog(@"[mng] write_memory pid=%d addr=%llx length=%lu", (int)target, (unsigned long long)address, (unsigned long)data.length);
        return @{@"ok": @YES, @"pid": @(target), @"address": MEHex(address), @"length": @(data.length), @"verified": @YES};
    } @finally {
        [gOpLock unlock];
    }
}

#pragma mark - Scanner

static uint64_t MENowMs(void) {
    static mach_timebase_info_data_t timebase;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ mach_timebase_info(&timebase); });
    uint64_t ticks = mach_absolute_time();
    __uint128_t nanoseconds = (__uint128_t)ticks * timebase.numer / timebase.denom;
    return (uint64_t)(nanoseconds / 1000000ULL);
}

static BOOL MEAppendResultLocked(uint64_t address) {
    if (gResultCount >= kMEMaxResults) return NO;
    if (gResultCount == gResultCap) {
        NSUInteger capacity = gResultCap ? gResultCap * 2 : 1024;
        if (capacity > kMEMaxResults) capacity = kMEMaxResults;
        uint64_t *grown = realloc(gResults, capacity * sizeof(uint64_t));
        if (!grown) return NO;
        gResults = grown;
        gResultCap = capacity;
    }
    gResults[gResultCount++] = address;
    return YES;
}

static void MEResetResultsLocked(void) {
    free(gResults);
    gResults = NULL;
    gResultCount = 0;
    gResultCap = 0;
    gFirstSearchDone = NO;
}

static void MEClearResultsInternal(void) {
    pthread_mutex_lock(&gResultsLock);
    MEResetResultsLocked();
    pthread_mutex_unlock(&gResultsLock);
}

static BOOL MEScanBufferLocked(uint64_t base, const uint8_t *buffer, size_t length, size_t valueSize, const MEMatch *match, BOOL *capReached) {
    size_t index = (size_t)((valueSize - (base & (valueSize - 1))) & (valueSize - 1));
    for (; index + valueSize <= length; index += valueSize) {
        if (MEMatches(match, buffer + index)) {
            pthread_mutex_lock(&gResultsLock);
            BOOL appended = MEAppendResultLocked(base + index);
            pthread_mutex_unlock(&gResultsLock);
            if (!appended) { if (capReached) *capReached = YES; return NO; }
        }
    }
    return YES;
}

static NSDictionary *MEFirstScanLocked(pid_t pid, const MEMatch *match, uint64_t from, uint64_t to, uint64_t maxBytes, NSString **error) {
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    if (pid <= 0) { MEFail(error, @"no target process attached"); return nil; }
    if (to <= from || from >= kMEUserAddressLimit) { MEFail(error, @"invalid search range"); return nil; }
    size_t valueSize = METypeSize(match->type);
    if (valueSize == 0) { MEFail(error, @"unsupported value type"); return nil; }
    double scanBegin = MEDoubleMs();
    uint64_t scanCallsBegin = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    MEContext context;
    uint64_t map = 0;
    if (!MEResolveContext(pid, &context, NULL, &map, NULL, error)) return nil;
    double scanResolved = MEDoubleMs();
    uint64_t scanCallsResolved = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    NSArray<NSDictionary *> *regions = nil;
    if (!MEReadRegions(&context, map, &regions, error)) return nil;
    double scanRegions = MEDoubleMs();
    uint64_t scanCallsRegions = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t budget = maxBytes ? maxBytes : gScanBudget;
    if (budget > kMEMaxScanBudget) budget = kMEMaxScanBudget;
    if (budget < kMEPageSize) budget = kMEPageSize;
    budget &= ~(kMEPageSize - 1);

    MEClearResultsInternal();
    uint64_t started = MENowMs();
    BOOL truncated = NO, stop = NO, capReached = NO;
    uint64_t bytesScanned = 0, pagesRead = 0, pagesSkipped = 0;
    NSUInteger regionsConsidered = 0;

    for (NSDictionary *region in regions) {
        if (stop || atomic_load(&gStopRequested)) { if (atomic_load(&gStopRequested)) truncated = YES; break; }
        uint64_t regionStart = [region[@"startNum"] unsignedLongLongValue];
        uint64_t regionEnd = [region[@"endNum"] unsignedLongLongValue];
        uint32_t prot = [region[@"prot"] unsignedIntValue];
        if ((prot & 2U) == 0) continue;  // H5GG scans writable regions only
        uint64_t scanStart = regionStart > from ? regionStart : from;
        uint64_t scanEnd = regionEnd < to ? regionEnd : to;
        if (scanStart >= scanEnd) continue;
        regionsConsidered++;
        scanStart = (scanStart + valueSize - 1) & ~((uint64_t)valueSize - 1);
        uint64_t cursor = scanStart;
        while (cursor < scanEnd && !stop) {
            if (atomic_load(&gStopRequested)) { truncated = YES; stop = YES; break; }
            if (MENowMs() - started >= kMEScanTimeLimitMs) { truncated = YES; stop = YES; break; }
            uint64_t remainingBudget = budget > bytesScanned ? budget - bytesScanned : 0;
            if (remainingBudget < valueSize) { truncated = YES; stop = YES; break; }
            uint64_t chunk = scanEnd - cursor;
            if (chunk > kMEScanChunkSize) chunk = kMEScanChunkSize;
            if (chunk > remainingBudget) chunk = remainingBudget;
            chunk &= ~((uint64_t)valueSize - 1);
            if (chunk < valueSize) { truncated = YES; stop = YES; break; }
            NSString *readError = nil;
            NSMutableData *buffer = [NSMutableData dataWithLength:(NSUInteger)chunk];
            if (buffer && MEReadRangeWithContext(&context, cursor, (size_t)chunk, buffer.mutableBytes, &readError)) {
                bytesScanned += chunk;
                pagesRead += (chunk + kMEPageSize - 1) / kMEPageSize;
                if (!MEScanBufferLocked(cursor, buffer.bytes, (size_t)buffer.length, valueSize, match, &capReached)) { truncated = YES; stop = YES; break; }
                cursor += chunk;
            } else {
                // One page at a time so one unmapped page does not drop the whole chunk.
                uint64_t targetEnd = cursor + chunk;
                uint64_t pos = cursor;
                while (pos < targetEnd && !stop) {
                    if (atomic_load(&gStopRequested)) { truncated = YES; stop = YES; break; }
                    if (MENowMs() - started >= kMEScanTimeLimitMs) { truncated = YES; stop = YES; break; }
                    uint64_t remBudget = budget > bytesScanned ? budget - bytesScanned : 0;
                    if (remBudget < valueSize) { truncated = YES; stop = YES; break; }
                    uint64_t inPage = kMEPageSize - (pos & kMEPageMask);
                    uint64_t pageLen = targetEnd - pos;
                    if (pageLen > inPage) pageLen = inPage;
                    if (pageLen > remBudget) pageLen = remBudget;
                    pageLen &= ~((uint64_t)valueSize - 1);
                    if (pageLen < valueSize) { truncated = YES; stop = YES; break; }
                    NSMutableData *pageBuffer = [NSMutableData dataWithLength:(NSUInteger)pageLen];
                    if (pageBuffer && MEReadRangeWithContext(&context, pos, (size_t)pageLen, pageBuffer.mutableBytes, NULL)) {
                        bytesScanned += pageLen;
                        pagesRead++;
                        if (!MEScanBufferLocked(pos, pageBuffer.bytes, (size_t)pageBuffer.length, valueSize, match, &capReached)) { truncated = YES; stop = YES; break; }
                    } else {
                        pagesSkipped++;
                    }
                    pos += pageLen;
                }
                cursor = pos;
            }
        }
    }
    pthread_mutex_lock(&gResultsLock);
    gFirstSearchDone = YES;
    gLastSearchType = match->type;
    NSUInteger count = gResultCount;
    pthread_mutex_unlock(&gResultsLock);
    if (capReached) truncated = YES;
    double scanEnd = MEDoubleMs();
    uint64_t scanCallsEnd = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    return @{
        @"count": @(count),
        @"total": @(count),
        @"truncated": @(truncated),
        @"firstScan": @YES,
        @"bytesScanned": @(bytesScanned),
        @"pagesRead": @(pagesRead),
        @"pagesSkipped": @(pagesSkipped),
        @"regions": @(regionsConsidered),
        @"budget": @(budget),
        @"resolveMs": @(scanResolved - scanBegin),
        @"regionWalkMs": @(scanRegions - scanResolved),
        @"scanMs": @(scanEnd - scanRegions),
        @"elapsedMs": @(scanEnd - scanBegin),
        @"resolveKreadCalls": @(scanCallsResolved - scanCallsBegin),
        @"regionWalkKreadCalls": @(scanCallsRegions - scanCallsResolved),
        @"scanKreadCalls": @(scanCallsEnd - scanCallsRegions),
    };
}

static NSDictionary *MENextScanLocked(pid_t pid, const MEMatch *match, NSString **error) {
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    if (pid <= 0) { MEFail(error, @"no target process attached"); return nil; }
    size_t valueSize = METypeSize(match->type);
    if (valueSize == 0) { MEFail(error, @"unsupported value type"); return nil; }
    pthread_mutex_lock(&gResultsLock);
    NSUInteger oldCount = gResultCount;
    pthread_mutex_unlock(&gResultsLock);
    if (oldCount == 0) {
        pthread_mutex_lock(&gResultsLock);
        gLastSearchType = match->type;
        pthread_mutex_unlock(&gResultsLock);
        return @{@"count": @0, @"total": @0, @"truncated": @NO, @"firstScan": @NO};
    }
    uint64_t *copy = malloc(oldCount * sizeof(uint64_t));
    if (!copy) { MEFail(error, @"scanner allocation failed"); return nil; }
    pthread_mutex_lock(&gResultsLock);
    oldCount = MIN(oldCount, gResultCount);
    if (oldCount) memcpy(copy, gResults, oldCount * sizeof(uint64_t));
    pthread_mutex_unlock(&gResultsLock);
    const NSUInteger batchSize = 4096;
    uint64_t *batchAddresses = malloc(batchSize * sizeof(uint64_t));
    uint8_t *batchOutput = malloc(batchSize * 8);
    uint8_t *batchOK = malloc(batchSize);
    uint64_t *kept = malloc(oldCount * sizeof(uint64_t));
    if (!batchAddresses || !batchOutput || !batchOK || !kept) {
        free(copy); free(batchAddresses); free(batchOutput); free(batchOK); free(kept);
        MEFail(error, @"scanner allocation failed");
        return nil;
    }
    uint64_t started = MENowMs();
    BOOL truncated = NO, batchFailed = NO;
    NSUInteger newCount = 0;
    for (NSUInteger offset = 0; offset < oldCount; offset += batchSize) {
        if (atomic_load(&gStopRequested) || MENowMs() - started >= kMEScanTimeLimitMs) { truncated = YES; break; }
        NSUInteger count = oldCount - offset;
        if (count > batchSize) count = batchSize;
        memcpy(batchAddresses, copy + offset, count * sizeof(uint64_t));
        if (!MEReadBatch(pid, batchAddresses, count, valueSize, batchOutput, batchOK)) {
            batchFailed = YES;
            break;
        }
        for (NSUInteger index = 0; index < count; ++index) {
            if (batchOK[index] && MEMatches(match, batchOutput + index * 8)) kept[newCount++] = batchAddresses[index];
        }
    }
    free(copy); free(batchAddresses); free(batchOutput); free(batchOK);
    if (batchFailed) {
        free(kept);
        MEFail(error, @"next scan: target page tables could not be resolved");
        return nil;
    }
    pthread_mutex_lock(&gResultsLock);
    if (gResults && newCount) memcpy(gResults, kept, newCount * sizeof(uint64_t));
    gResultCount = newCount;
    gLastSearchType = match->type;
    pthread_mutex_unlock(&gResultsLock);
    free(kept);
    return @{@"count": @(newCount), @"total": @(newCount), @"truncated": @(truncated), @"firstScan": @NO};
}

NSDictionary *jinsb_engine_scan_number(NSString *value, NSString *type, NSString *start, NSString *end, uint64_t maxBytes, NSString *mode, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    NSString *requested = mode.length ? [mode lowercaseString] : @"auto";
    if (![requested isEqualToString:@"auto"] && ![requested isEqualToString:@"new"] && ![requested isEqualToString:@"next"]) {
        MEFail(error, @"mode must be auto, new or next");
        return nil;
    }
    double scanStart = MEDoubleMs();
    uint64_t scanKreadCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
    uint64_t scanKreadBytes0 = atomic_load_explicit(&gKreadBytes, memory_order_relaxed);
    [gOpLock lock];
    @try {
        pid_t pid = 0;
        if (!MEResolveTargetPid(0, &pid, error)) return nil;
        MEMatch match;
        if (!MEParseTarget(value, type, &match, error)) return nil;
        pthread_mutex_lock(&gResultsLock);
        BOOL firstDone = gFirstSearchDone;
        pthread_mutex_unlock(&gResultsLock);
        NSDictionary *stats = nil;
        BOOL first = NO;
        if ([requested isEqualToString:@"new"]) {
            MEClearResultsInternal();
            first = YES;
        } else if ([requested isEqualToString:@"next"]) {
            if (!firstDone) { MEFail(error, @"no previous scan; call scan_number first (mode auto or new)"); return nil; }
            first = NO;
        } else {
            first = !firstDone;
        }
        if (first) {
            uint64_t from = 0, to = 0;
            NSString *fromText = METrim(start), *toText = METrim(end);
            if (!fromText.length) fromText = @"0x0";
            if (!toText.length) toText = @"0x8000000000";
            if (!jinsb_parse_address(fromText, &from) || !jinsb_parse_address(toText, &to) || to <= from) {
                MEFail(error, @"invalid search range (hex 0x... or decimal)");
                return nil;
            }
            stats = MEFirstScanLocked(pid, &match, from, to, maxBytes, error);
        } else {
            stats = MENextScanLocked(pid, &match, error);
        }
        if (!stats) return nil;
        NSMutableDictionary *out = [stats mutableCopy];
        out[@"type"] = METypeName(match.type);
        out[@"value"] = value ?: @"";
        out[@"mode"] = requested;
        out[@"pid"] = @(pid);
        pthread_mutex_lock(&gResultsLock);
        out[@"total"] = @(gResultCount);
        pthread_mutex_unlock(&gResultsLock);
        double scanElapsedMs = MEDoubleMs() - scanStart;
        uint64_t scanKreadCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - scanKreadCalls0;
        uint64_t scanKreadBytes = atomic_load_explicit(&gKreadBytes, memory_order_relaxed) - scanKreadBytes0;
        uint64_t bytesScanned = [out[@"bytesScanned"] unsignedLongLongValue];
        double scanMBps = scanElapsedMs > 0.05 && bytesScanned > 0
            ? ((double)bytesScanned / (scanElapsedMs / 1000.0)) / 1048576.0 : 0.0;
        out[@"elapsedMs"] = @(scanElapsedMs);
        out[@"throughputMBps"] = @(scanMBps);
        out[@"kreadCalls"] = @(scanKreadCalls);
        out[@"kreadBytes"] = @(scanKreadBytes);
        pthread_mutex_lock(&gStateLock);
        gTimings.scanMs = scanElapsedMs;
        gTimings.scanMBps = scanMBps;
        gTimings.lastScanBytes = bytesScanned;
        gTimings.lastKreadCalls = scanKreadCalls;
        gTimings.lastKreadBytes = scanKreadBytes;
        pthread_mutex_unlock(&gStateLock);
        MELog(@"[mng] scan_number %@=%@ -> %@ hit(s), %llu bytes in %.1f ms (%.2f MB/s, %llu kreads, %s)%@",
              METypeName(match.type), value ?: @"", out[@"count"],
              (unsigned long long)bytesScanned, scanElapsedMs, scanMBps,
              (unsigned long long)scanKreadCalls,
              [requested isEqualToString:@"next"] ? "refine" : "first scan",
              [out[@"truncated"] boolValue] ? @" (incomplete: budget/time/cap)" : @"");
        return out;
    } @finally {
        [gOpLock unlock];
    }
}

NSDictionary *jinsb_engine_get_results(NSInteger maxCount, NSInteger skipCount) {
    MEInit();
    if (skipCount < 0) skipCount = 0;
    if (maxCount < 0) maxCount = 0;
    if (maxCount == 0) maxCount = 100;
    if (maxCount > (NSInteger)kMEGetResultsLimit) maxCount = (NSInteger)kMEGetResultsLimit;
    pid_t pid = 0;
    pthread_mutex_lock(&gStateLock);
    pid = gAttachedPid;
    pthread_mutex_unlock(&gStateLock);
    pthread_mutex_lock(&gResultsLock);
    MEEngineType type = gLastSearchType;
    NSUInteger total = gResultCount;
    if (pid <= 0 || !MESnapshotReady() || (NSUInteger)skipCount >= total) {
        pthread_mutex_unlock(&gResultsLock);
        return @{@"ok": @YES, @"results": @[], @"count": @0, @"total": @(total), @"offset": @(skipCount), @"type": METypeName(type)};
    }
    NSUInteger count = (NSUInteger)maxCount;
    if ((NSUInteger)skipCount + count > total) count = total - (NSUInteger)skipCount;
    uint64_t *addresses = malloc(count * sizeof(uint64_t));
    if (!addresses) { pthread_mutex_unlock(&gResultsLock); return @{@"ok": @NO, @"error": @"allocation failed", @"results": @[], @"count": @0, @"total": @(total)}; }
    memcpy(addresses, gResults + skipCount, count * sizeof(uint64_t));
    pthread_mutex_unlock(&gResultsLock);
    size_t valueSize = METypeSize(type);
    uint8_t *output = malloc(count * 8);
    uint8_t *ok = malloc(count);
    NSMutableArray<NSDictionary *> *rows = [NSMutableArray arrayWithCapacity:count];
    if (output && ok && valueSize > 0) {
        MEReadBatch(pid, addresses, count, valueSize, output, ok);
        for (NSUInteger index = 0; index < count; ++index) {
            NSString *value = ok[index] ? MEFormatValue(output + index * 8, type) : @"";
            [rows addObject:@{@"address": [NSString stringWithFormat:@"0x%llX", (unsigned long long)addresses[index]], @"value": value ?: @"", @"type": METypeName(type)}];
        }
    }
    free(addresses); free(output); free(ok);
    return @{@"ok": @YES, @"results": rows, @"count": @(rows.count), @"total": @(total), @"offset": @(skipCount), @"type": METypeName(type)};
}

NSDictionary *jinsb_engine_clear_results(void) {
    MEInit();
    pthread_mutex_lock(&gResultsLock);
    MEResetResultsLocked();
    pthread_mutex_unlock(&gResultsLock);
    return @{@"ok": @YES, @"count": @0, @"total": @0};
}

// Small, self-contained benchmark for Breaker/owner verification over MCP.
// Defaults to jinsb's own process (safe: read-only). It measures the raw KRW
// carrier latency, the page-table walk, a 16 KiB page read, the full 64-byte
// process read path, and an I32=1 first scan over a bounded byte budget.
// Scan results are saved and restored around the benchmark.
static uint64_t gBenchMarker[8] = {
    0x4a696e7362555345ULL, 0x1122334455667788ULL, 0x0f0e0d0c0b0a0908ULL,
    0x8070605040302010ULL, 1, 2, 3, 4,
};

NSDictionary *jinsb_engine_benchmark(NSDictionary *arguments, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!MESnapshotReady()) { MEFail(error, @"KRW session is not running; call run_exploit first"); return nil; }
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    BOOL onSocket = atomic_load(&gSocket) ? YES : NO;

    id rawReads = arguments[@"reads"] ?: arguments[@"count"];
    NSInteger reads = [rawReads respondsToSelector:@selector(longLongValue)] ? (NSInteger)[rawReads longLongValue] : 0;
    if (reads <= 0) reads = onSocket ? 100 : 5;
    NSInteger maxReads = onSocket ? 5000 : 20;
    if (reads > maxReads) reads = maxReads;

    id rawPages = arguments[@"pages"] ?: arguments[@"pageReads"];
    NSInteger pages = [rawPages respondsToSelector:@selector(longLongValue)] ? (NSInteger)[rawPages longLongValue] : 0;
    if (pages <= 0) pages = onSocket ? 16 : 1;
    if (pages > 512) pages = 512;

    id rawScan = arguments[@"scanBytes"] ?: arguments[@"maxBytes"];
    long long requestedScan = [rawScan respondsToSelector:@selector(longLongValue)] ? [rawScan longLongValue] : 0;
    uint64_t scanBytes = requestedScan > 0 ? (uint64_t)requestedScan : 0;
    if (scanBytes == 0) scanBytes = onSocket ? (1ULL << 20) : kMEPageSize;
    if (scanBytes > (16ULL << 20)) scanBytes = 16ULL << 20;
    if (!onSocket && scanBytes > (64ULL << 10)) scanBytes = 64ULL << 10;
    scanBytes &= ~(uint64_t)(kMEPageSize - 1);

    id rawPid = arguments[@"pid"];
    long long requestedPid = [rawPid respondsToSelector:@selector(longLongValue)] ? [rawPid longLongValue] : 0;
    pid_t benchPid = requestedPid > 0 ? (pid_t)requestedPid : getpid();

    [gOpLock lock];
    NSMutableDictionary *result = [NSMutableDictionary dictionary];
    @try {
        double t0 = MEDoubleMs();
        MEContext context;
        uint64_t map = 0;
        if (!MEResolveContext(benchPid, &context, NULL, &map, NULL, error)) return nil;
        double resolveMs = MEDoubleMs() - t0;
        result[@"ok"] = @YES;
        result[@"pid"] = @(benchPid);
        result[@"carrier"] = atomic_load(&gSocket) ? @"socket" : (atomic_load(&gBulk) ? @"ane+bulk" : @"ane");
        result[@"reads"] = @(reads);
        result[@"pages"] = @(pages);
        result[@"resolveMs"] = @(resolveMs);

        uint64_t targetVA = 0;
        if (benchPid == getpid()) {
            targetVA = (uint64_t)(uintptr_t)&gBenchMarker;
        } else {
            NSArray<NSDictionary *> *regions = nil;
            if (MEReadRegions(&context, map, &regions, NULL)) {
                for (NSDictionary *region in regions) {
                    if (([region[@"prot"] unsignedIntValue] & 1U) == 0) continue;
                    uint64_t start = [region[@"startNum"] unsignedLongLongValue];
                    uint64_t end = [region[@"endNum"] unsignedLongLongValue];
                    if (start >= 0x1000 && end >= start + 64) { targetVA = start; break; }
                }
            }
        }
        if (targetVA) result[@"targetVA"] = MEHex(targetVA);

        // 1. Raw KRW carrier reads (no process walk, no page-table walk).
        uint64_t kernel8Addr = gLayout.allproc ? gLayout.allproc + gInfo.kernelSlide : 0;
        if (kernel8Addr) {
            uint64_t successes = 0;
            double start = MEDoubleMs();
            for (NSInteger i = 0; i < reads; ++i) {
                uint64_t value = 0;
                if (MEKReadStatus(kernel8Addr, &value, sizeof(value)) == KRWStatusOK) ++successes;
            }
            double elapsed = MEDoubleMs() - start;
            result[@"kernelRead8"] = @{
                @"addr": MEHex(kernel8Addr), @"count": @(reads), @"ok": @(successes),
                @"totalMs": @(elapsed), @"usPerRead": @(reads ? elapsed * 1000.0 / reads : 0.0),
                @"kreadCalls": @(reads),
            };
        }
        uint64_t kernel64Addr = gSelfProc ? gSelfProc : kernel8Addr;
        if (kernel64Addr) {
            uint8_t buffer[64];
            uint64_t successes = 0;
            double start = MEDoubleMs();
            for (NSInteger i = 0; i < reads; ++i) {
                if (MEKReadStatus(kernel64Addr, buffer, sizeof(buffer)) == KRWStatusOK) ++successes;
            }
            double elapsed = MEDoubleMs() - start;
            result[@"kernelRead64"] = @{
                @"addr": MEHex(kernel64Addr), @"count": @(reads), @"ok": @(successes),
                @"totalMs": @(elapsed), @"usPerRead": @(reads ? elapsed * 1000.0 / reads : 0.0),
                @"kreadCalls": @(reads),
            };
        }

        if (targetVA) {
            // 2. Page-table walk on the target address.
            uint64_t walkVA = targetVA & ~kMEPageMask;
            uint64_t physical = 0, walkOK = 0;
            uint64_t walkCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
            double walkStart = MEDoubleMs();
            for (NSInteger i = 0; i < reads; ++i) {
                uint64_t p = 0;
                if (METranslate(&context, walkVA, &p, NULL)) { physical = p; ++walkOK; }
            }
            double walkMs = MEDoubleMs() - walkStart;
            uint64_t walkCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - walkCalls0;
            result[@"pageWalk"] = @{
                @"va": MEHex(walkVA), @"count": @(reads), @"ok": @(walkOK),
                @"totalMs": @(walkMs), @"usPerWalk": @(reads ? walkMs * 1000.0 / reads : 0.0),
                @"kreadCalls": @(walkCalls),
                @"kreadCallsPerWalk": @(reads ? (double)walkCalls / (double)reads : 0.0),
            };

            // 3. 16 KiB page reads through the physical-aperture alias.
            uint64_t alias = 0;
            if (walkOK && MEMapPhysical(&context, physical & ~kMEPageMask, &alias, NULL)) {
                NSMutableData *pageData = [NSMutableData dataWithLength:(NSUInteger)kMEPageSize];
                uint64_t pageOK = 0;
                uint64_t pageCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
                double pageStart = MEDoubleMs();
                for (NSInteger i = 0; i < pages; ++i) {
                    if (pageData && MEKReadStatus(alias, pageData.mutableBytes, (size_t)kMEPageSize) == KRWStatusOK) ++pageOK;
                }
                double pageMs = MEDoubleMs() - pageStart;
                uint64_t pageCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - pageCalls0;
                double mbps = pageMs > 0.05 ? ((double)pageOK * (double)kMEPageSize / (pageMs / 1000.0)) / 1048576.0 : 0.0;
                result[@"pageRead16K"] = @{
                    @"alias": MEHex(alias), @"pages": @(pages), @"ok": @(pageOK),
                    @"totalMs": @(pageMs), @"mbps": @(mbps),
                    @"kreadCalls": @(pageCalls),
                    @"kreadCallsPerPage": @(pages ? (double)pageCalls / (double)pages : 0.0),
                };
            } else {
                result[@"pageRead16K"] = @{@"error": @"page translate or physical map failed"};
            }

            // 4. Full 64-byte process read path (resolve + page walk + kread).
            uint64_t readOK = 0;
            double readSum = 0, readMin = 0, readMax = 0;
            uint64_t readCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
            for (NSInteger i = 0; i < reads; ++i) {
                NSData *data = nil;
                double readStart = MEDoubleMs();
                BOOL ok = MERead(benchPid, targetVA, 64, &data, NULL) && data.length == 64;
                double readMs = MEDoubleMs() - readStart;
                if (!ok) continue;
                ++readOK;
                readSum += readMs;
                if (readOK == 1 || readMs < readMin) readMin = readMs;
                if (readMs > readMax) readMax = readMs;
            }
            double readAvg = readOK ? readSum / (double)readOK : 0.0;
            uint64_t readCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - readCalls0;
            result[@"readMemory64"] = @{
                @"count": @(reads), @"ok": @(readOK), @"avgMs": @(readAvg),
                @"minMs": @(readMin), @"maxMs": @(readMax),
                @"kreadCalls": @(readCalls),
                @"kreadCallsPerRead": @(readOK ? (double)readCalls / (double)readOK : 0.0),
            };

            // 5. Bounded I32=1 first scan (results restored afterwards).
            if (scanBytes >= kMEPageSize) {
                pthread_mutex_lock(&gResultsLock);
                NSUInteger savedCount = gResultCount;
                uint64_t *savedResults = (savedCount && gResults) ? malloc(savedCount * sizeof(uint64_t)) : NULL;
                if (savedResults) memcpy(savedResults, gResults, savedCount * sizeof(uint64_t));
                BOOL savedFirstDone = gFirstSearchDone;
                MEEngineType savedType = gLastSearchType;
                pthread_mutex_unlock(&gResultsLock);
                if (savedCount && !savedResults) savedCount = 0;

                MEMatch match;
                memset(&match, 0, sizeof(match));
                match.type = MEEngineTypeI32;
                match.loI = 1;
                match.hiI = 1;
                NSString *scanError = nil;
                uint64_t scanCalls0 = atomic_load_explicit(&gKreadCalls, memory_order_relaxed);
                double scanStart = MEDoubleMs();
                NSDictionary *stats = MEFirstScanLocked(benchPid, &match, 0, kMEUserAddressLimit, scanBytes, &scanError);
                double scanMs = MEDoubleMs() - scanStart;
                uint64_t scanCalls = atomic_load_explicit(&gKreadCalls, memory_order_relaxed) - scanCalls0;

                pthread_mutex_lock(&gResultsLock);
                free(gResults);
                gResults = savedResults;
                gResultCount = savedResults ? savedCount : 0;
                gResultCap = savedResults ? savedCount : 0;
                gFirstSearchDone = savedFirstDone;
                gLastSearchType = savedType;
                pthread_mutex_unlock(&gResultsLock);

                if (stats) {
                    uint64_t bytes = [stats[@"bytesScanned"] unsignedLongLongValue];
                    double mbps = scanMs > 0.05 && bytes ? ((double)bytes / (scanMs / 1000.0)) / 1048576.0 : 0.0;
                    result[@"scan"] = @{
                        @"ok": @YES, @"budget": stats[@"budget"] ?: @(scanBytes),
                        @"bytesScanned": @(bytes), @"pagesRead": stats[@"pagesRead"] ?: @0,
                        @"hits": stats[@"count"] ?: @0, @"truncated": stats[@"truncated"] ?: @NO,
                        @"regionWalkMs": stats[@"regionWalkMs"] ?: @0,
                        @"kreadCalls": @(scanCalls),
                        @"resolveKreadCalls": stats[@"resolveKreadCalls"] ?: @0,
                        @"regionWalkKreadCalls": stats[@"regionWalkKreadCalls"] ?: @0,
                        @"scanKreadCalls": stats[@"scanKreadCalls"] ?: @0,
                        @"ms": @(scanMs), @"mbps": @(mbps),
                    };
                    pthread_mutex_lock(&gStateLock);
                    gTimings.scanMs = scanMs;
                    gTimings.scanMBps = mbps;
                    gTimings.lastScanBytes = bytes;
                    pthread_mutex_unlock(&gStateLock);
                } else {
                    result[@"scan"] = @{@"ok": @NO, @"error": scanError ?: @"scan failed", @"ms": @(scanMs)};
                }
            }
        }

        pthread_mutex_lock(&gStateLock);
        gTimings.resolveMs = resolveMs;
        NSDictionary *readMetrics = result[@"readMemory64"];
        if (readMetrics) gTimings.readMemoryMs = [readMetrics[@"avgMs"] doubleValue];
        gLastBench = [result copy];
        pthread_mutex_unlock(&gStateLock);

        NSDictionary *k8 = result[@"kernelRead8"], *k64 = result[@"kernelRead64"], *walk = result[@"pageWalk"];
        NSDictionary *page = result[@"pageRead16K"], *r64 = result[@"readMemory64"], *scan = result[@"scan"];
        MELog(@"[mng] mem_bench carrier=%@ pid=%d: kread8=%.1f us, kread64=%.1f us, resolve=%.2f ms, walk=%.1f us, page16k=%.2f MB/s, read64=%.2f ms (min %.2f/max %.2f), scan=%llu B in %.1f ms (%.2f MB/s)",
              result[@"carrier"], (int)benchPid,
              k8 ? [k8[@"usPerRead"] doubleValue] : 0.0,
              k64 ? [k64[@"usPerRead"] doubleValue] : 0.0,
              resolveMs,
              walk ? [walk[@"usPerWalk"] doubleValue] : 0.0,
              page ? [page[@"mbps"] doubleValue] : 0.0,
              r64 ? [r64[@"avgMs"] doubleValue] : 0.0,
              r64 ? [r64[@"minMs"] doubleValue] : 0.0,
              r64 ? [r64[@"maxMs"] doubleValue] : 0.0,
              scan ? [scan[@"bytesScanned"] unsignedLongLongValue] : 0ULL,
              scan ? [scan[@"ms"] doubleValue] : 0.0,
              scan ? [scan[@"mbps"] doubleValue] : 0.0);
        return [result copy];
    } @finally {
        [gOpLock unlock];
    }
}

#pragma mark - Session lifecycle

int jinsb_engine_start(NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (MESnapshotReady()) return 0;
    if (atomic_exchange(&gBusy, YES)) { if (error) *error = @"another exploit operation is in progress"; return -1; }
    [gOpLock lock];
    int rc = -1;
    @try {
        if (atomic_load(&gReady)) { rc = 0; return 0; }
        atomic_store(&gStopRequested, NO);
        double t0 = CFAbsoluteTimeGetCurrent();
        gStartTime = t0;
        MELog(@"[mng] starting persistent KRW session (run_exploit) ...");
        UIApplication *app = UIApplication.sharedApplication;
        __block UIBackgroundTaskIdentifier bg = UIBackgroundTaskInvalid;
        bg = [app beginBackgroundTaskWithName:@"KRW memory session" expirationHandler:^{
            MELog(@"[K] background time is over while the KRW memory session is open");
            [app endBackgroundTask:bg];
            bg = UIBackgroundTaskInvalid;
        }];
        krw_log_block_t logger = ^(NSString *line) {
            if ([line hasPrefix:@"KASLR DISCLOSURE"]) return;
            if ([line hasPrefix:@"KASLR downloading"]) {
                MELog(@"[K] downloading the kernelcache of this iOS version (about 25 MB, only the first time), please wait");
            }
            MELog(@"[K] %6.2f %@", CFAbsoluteTimeGetCurrent() - t0, line);
        };
        kernel_session_lock();
        BOOL opened = NO, bulkOpen = NO, failed = NO;
        NSString *failure = nil;
        @try {
            NSUserDefaults *ud = NSUserDefaults.standardUserDefaults;
            gKRWExtGenericS9 = [ud boolForKey:@"krw.genericS9"];
            double krwStart = MEDoubleMs();
            int s = krw_init(logger);
            if (s != KRWStatusOK && !gKRWExtGenericS9 && [[krw_last_error() description] containsString:@"did not reach the pinned post-store failure: loaded=1"]) {
                MELog(@"[K] the native zero model loaded completely on this device (%@): trying the generic models", krw_last_error());
                gKRWExtGenericS9 = 1;
                s = krw_init(logger);
                if (s == KRWStatusOK) [ud setBool:YES forKey:@"krw.genericS9"]; else gKRWExtGenericS9 = 0;
            }
            double krwInitMs = MEDoubleMs() - krwStart;
            if (s != KRWStatusOK) {
                failure = [NSString stringWithFormat:@"kernel read/write not available (%d): %@", s, krw_last_error()];
                failed = YES;
            } else {
                opened = YES;
                KRWInfo info = krw_info();
                BOOL socket = krw_ext_socket_carrier();
                KRWProcessLayout layout;
                memset(&layout, 0, sizeof layout);
                double layoutStart = MEDoubleMs();
                if (!krw_process_layout(&layout)) {
                    failure = [NSString stringWithFormat:@"no process layout for this kernel (%@)", krw_ext_last_error()];
                    failed = YES;
                } else {
                    double layoutMs = MEDoubleMs() - layoutStart;
                    double bulkStart = MEDoubleMs();
                    if (!socket) {
                        if (krw_kread_bulk_session_begin() == KRWStatusOK) bulkOpen = YES;
                        else MELog(@"[K] fast bulk reads are not available on this device (%@); continuing with plain reads", krw_last_error());
                    }
                    double bulkBeginMs = socket ? 0.0 : MEDoubleMs() - bulkStart;
                    uint64_t countAddr = 0, tableAddr = 0;
                    BOOL aperture = krw_physical_aperture_globals(&countAddr, &tableAddr) == KRWStatusOK;
                    uint64_t pidHashAddr = 0;
                    BOOL pidHash = krw_pid_hash_descriptor(&pidHashAddr) == KRWStatusOK && pidHashAddr != 0;
                    uint32_t bits = MEKernelVABits(info.kernelBase);
                    pthread_mutex_lock(&gStateLock);
                    gInfo = info;
                    gLayout = layout;
                    gVaBits = bits;
                    gApertureCountAddress = countAddr;
                    gApertureTableAddress = tableAddr;
                    gSelfProc = 0;
                    gSelfTask = 0;
                    gAttachedPid = 0;
                    gAttachedName = nil;
                    gAttachedUid = 0;
                    gAttachedGid = 0;
                    gAttachedKaddr = 0;
                    gAttachVerifyPid = 0; gAttachVerifyOk = NO; gLastStaleAttachReason = nil;
                    atomic_store(&gAutoAttachDesired, NO);
                    atomic_store(&gAutoReattachRunning, NO);
                    gLastError = @"";
                    gCarrierText = socket ? @"socket" : (bulkOpen ? @"ane+bulk" : @"ane");
                    pthread_mutex_unlock(&gStateLock);
                    atomic_store(&gBulk, bulkOpen);
                    atomic_store(&gSocket, socket);
                    atomic_store(&gApertureOK, aperture);
                    atomic_store(&gPidHashDescriptorAddress, pidHash ? pidHashAddr : 0);
                    atomic_store(&gLayoutOK, YES);
                    atomic_store(&gWriteGate, NO);
                    MEClearResultsInternal();
                    if (aperture && bits == 42) {
                        uint64_t selfProc = 0;
                        if (MEAllProcFind(getpid(), &selfProc, NULL)) {
                            uint64_t ro = 0, task = 0;
                            if (MEReadPointerBits(selfProc + layout.procROOffset, bits, &ro) &&
                                MEReadPointerBits(ro + kMEProcROTaskOffset, bits, &task)) {
                                pthread_mutex_lock(&gStateLock);
                                gSelfProc = selfProc;
                                gSelfTask = task;
                                pthread_mutex_unlock(&gStateLock);
                            }
                        }
                    }
                    atomic_store(&gReady, YES);
                    atomic_fetch_add_explicit(&gSessionEpoch, 1, memory_order_release);
                    rc = 0;
                    double sessionMs = (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
                    pthread_mutex_lock(&gStateLock);
                    gTimings.krwInitMs = krwInitMs;
                    gTimings.sessionStartMs = sessionMs;
                    gTimings.layoutMs = layoutMs;
                    gTimings.bulkBeginMs = bulkBeginMs;
                    pthread_mutex_unlock(&gStateLock);
                    MELog(@"[K] persistent KRW session ready: slide 0x%llx, %s carrier, %u-bit VA, allproc 0x%llx, pid+0x%x, proc_ro+0x%x, aperture %s, pidhash %s (krw_init %.0f ms, layout %.1f ms, bulk %.1f ms, session %.0f ms)",
                          (unsigned long long)info.kernelSlide, gCarrierText.UTF8String, bits,
                          (unsigned long long)layout.allproc, layout.procPidOffset, layout.procROOffset, aperture ? "ok" : "unavailable",
                          pidHash ? "ok" : "unavailable",
                          krwInitMs, layoutMs, bulkBeginMs, sessionMs);
                    MELog(@"[mng] WARNING: the persistent KRW session stays open (carrier: %@). A crash or force-quit now can leave the carrier behind and panic the kernel (sbflush); tap Stop KRW on the Log tab or call MCP stop_exploit before closing jinsb.", gCarrierText);
                    jinsb_background_keeper_start();
                }
            }
        } @finally {
            if (failed || failure) {
                if (bulkOpen) { krw_kread_bulk_session_end(); atomic_store(&gBulk, NO); }
                if (opened) {
                    int closed = krw_deinit();
                    MELog(@"[K] kernel session closed after failure (%d)", closed);
                }
                pthread_mutex_lock(&gStateLock);
                memset(&gInfo, 0, sizeof gInfo);
                memset(&gLayout, 0, sizeof gLayout);
                gVaBits = 0;
                gApertureCountAddress = 0;
                gApertureTableAddress = 0;
                gCarrierText = @"none";
                pthread_mutex_unlock(&gStateLock);
                atomic_store(&gApertureOK, NO);
                atomic_store(&gPidHashDescriptorAddress, 0);
                atomic_store(&gLayoutOK, NO);
                atomic_store(&gReady, NO);
                NSString *message = failure ?: @"kernel read/write is not available";
                MELog(@"[K] RESULT: %@", message);
                MESetLastError(message);
                if (error) *error = message;
                rc = -1;
                jinsb_background_keeper_stop();
            }
            kernel_session_unlock();
            if (bg != UIBackgroundTaskInvalid) [app endBackgroundTask:bg];
        }
    } @finally {
        atomic_store(&gBusy, NO);
        [gOpLock unlock];
    }
    return rc;
}

int jinsb_engine_stop(void) {
    MEInit();
    atomic_store(&gStopRequested, YES);
    jinsb_background_keeper_stop();
    [gOpLock lock];
    int rc = 0;
    @try {
        if (!atomic_load(&gReady)) {
            atomic_store(&gStopRequested, NO);
            return 0;
        }
        kernel_session_lock();
        @try {
            double stopStart = MEDoubleMs();
            if (atomic_load(&gBulk)) {
                int ended = krw_kread_bulk_session_end();
                MELog(@"[K] bulk read session ended (%d)", ended);
                atomic_store(&gBulk, NO);
            }
            int closed = krw_deinit();
            double stopMs = MEDoubleMs() - stopStart;
            pthread_mutex_lock(&gStateLock);
            gTimings.stopMs = stopMs;
            pthread_mutex_unlock(&gStateLock);
            MELog(@"[K] persistent KRW session closed (krw_deinit=%d, %.1f ms)", closed, stopMs);
            if (closed != KRWStatusOK) rc = -1;
            atomic_store(&gReady, NO);
            atomic_fetch_add_explicit(&gSessionEpoch, 1, memory_order_release);
            gFastContextValid = NO;
            atomic_store(&gWriteGate, NO);
            atomic_store(&gApertureOK, NO);
            atomic_store(&gPidHashDescriptorAddress, 0);
            atomic_store(&gLayoutOK, NO);
            atomic_store(&gBulk, NO);
            atomic_store(&gSocket, NO);
            pthread_mutex_lock(&gStateLock);
            memset(&gInfo, 0, sizeof gInfo);
            memset(&gLayout, 0, sizeof gLayout);
            gVaBits = 0;
            gApertureCountAddress = 0;
            gApertureTableAddress = 0;
            gSelfProc = 0;
            gSelfTask = 0;
            gAttachedPid = 0;
            gAttachedName = nil;
            gAttachedUid = 0;
            gAttachedGid = 0;
            gAttachedKaddr = 0;
            gAttachVerifyPid = 0; gAttachVerifyOk = NO; gLastStaleAttachReason = nil;
            atomic_store(&gAutoAttachDesired, NO);
            atomic_store(&gAutoReattachRunning, NO);
            gCarrierText = @"none";
            gLastError = @"";
            pthread_mutex_unlock(&gStateLock);
            MEClearResultsInternal();
            MELog(@"[mng] stop_exploit: kernel state restored; write gate closed");
        } @finally {
            kernel_session_unlock();
        }
    } @finally {
        atomic_store(&gStopRequested, NO);
        [gOpLock unlock];
    }
    return rc;
}

int jinsb_engine_stop_if_running(void) {
    MEInit();
    if (!atomic_load(&gReady) && !atomic_load(&gBusy)) return 0;
    MELog(@"[mng] closing the persistent KRW memory session before Inject");
    return jinsb_engine_stop();
}

BOOL jinsb_engine_running(void) { MEInit(); return atomic_load(&gReady) ? YES : NO; }
NSString *jinsb_engine_carrier_name(void) {
    MEInit();
    pthread_mutex_lock(&gStateLock);
    NSString *s = [gCarrierText copy] ?: @"none";
    pthread_mutex_unlock(&gStateLock);
    return s;
}
BOOL jinsb_engine_is_busy(void) { MEInit(); return atomic_load(&gBusy) ? YES : NO; }
BOOL jinsb_engine_write_gate_enabled(void) { MEInit(); return atomic_load(&gWriteGate) ? YES : NO; }

NSDictionary *jinsb_engine_set_write_gate(BOOL enabled, NSString **error) {
    MEInit();
    if (error) *error = nil;
    if (!enabled) {
        atomic_store(&gWriteGate, NO);
        MELog(@"[mng] write gate closed");
        return @{@"ok": @YES, @"enabled": @NO, @"writeEnabled": @NO, @"readOnly": @YES};
    }
    [gOpLock lock];
    @try {
        if (!atomic_load(&gReady)) {
            MEFail(error, @"KRW session is not running; call run_exploit first");
            return nil;
        }
        if (gVaBits != 42 || !atomic_load(&gApertureOK)) {
            MEFail(error, @"write self-test needs the 42-bit physical aperture, which is unavailable on this kernel");
            return nil;
        }
        static volatile uint64_t marker = 0x4a696e7362555345ULL;   // "JinsbUSE"
        uint64_t address = (uint64_t)(uintptr_t)&marker;
        uint64_t original = marker;
        NSString *reason = nil;
        NSData *readBack = nil;
        if (!MERead(getpid(), address, 8, &readBack, &reason) || readBack.length != 8 || memcmp(readBack.bytes, &original, 8) != 0) {
            NSString *message = [NSString stringWithFormat:@"pm_write self-test read failed: %@", reason ?: @"mismatch"];
            MESetLastError(message);
            if (error) *error = message;
            return nil;
        }
        uint64_t changed = original ^ 0x0101010101010101ULL;
        NSData *changedData = [NSData dataWithBytes:&changed length:8];
        if (!MEMWriteInternal(getpid(), address, changedData, NO, &reason) || marker != changed) {
            NSString *message = [NSString stringWithFormat:@"pm_write self-test write failed: %@", reason ?: @"marker unchanged"];
            /* restore best effort */
            NSData *restore = [NSData dataWithBytes:&original length:8];
            MEMWriteInternal(getpid(), address, restore, NO, NULL);
            MESetLastError(message);
            if (error) *error = message;
            return nil;
        }
        NSData *restore = [NSData dataWithBytes:&original length:8];
        if (!MEMWriteInternal(getpid(), address, restore, NO, &reason) || marker != original) {
            NSString *message = [NSString stringWithFormat:@"pm_write self-test restore failed: %@", reason ?: @"marker mismatch"];
            MESetLastError(message);
            if (error) *error = message;
            return nil;
        }
        atomic_store(&gWriteGate, YES);
        MELog(@"[mng] write gate opened (pm_write readback self-test passed on own marker)");
        return @{@"ok": @YES, @"enabled": @YES, @"writeEnabled": @YES, @"readOnly": @NO, @"selfTest": @"passed"};
    } @finally {
        [gOpLock unlock];
    }
}

NSDictionary *jinsb_engine_status(void) {
    MEInit();
    NSString *staleReason = nil;
    if (MESnapshotReady() && jinsb_engine_attached_pid() > 0) MEValidateAttachedTarget(NULL, &staleReason);
    if (MESnapshotReady() && jinsb_engine_attached_pid() <= 0) MEMaybeScheduleAutoReattach(staleReason ?: @"engine status");
    KRWInfo info;
    uint32_t bits;
    BOOL bulk, socket, gate, aperture, layoutOK;
    uint64_t countAddr, tableAddr, selfProc, selfTask, attachedKaddr;
    pid_t attachedPid;
    NSString *attachedName, *lastError, *carrier;
    METimings timings;
    NSDictionary *bench = nil;
    pthread_mutex_lock(&gStateLock);
    info = gInfo;
    bits = gVaBits;
    countAddr = gApertureCountAddress;
    tableAddr = gApertureTableAddress;
    selfProc = gSelfProc;
    selfTask = gSelfTask;
    attachedPid = gAttachedPid;
    attachedName = gAttachedName;
    uint32_t auid = gAttachedUid, agid = gAttachedGid;
    attachedKaddr = gAttachedKaddr;
    lastError = gLastError;
    carrier = gCarrierText;
    timings = gTimings;
    bench = gLastBench;
    pthread_mutex_unlock(&gStateLock);
    bulk = atomic_load(&gBulk);
    socket = atomic_load(&gSocket);
    gate = atomic_load(&gWriteGate);
    aperture = atomic_load(&gApertureOK);
    layoutOK = atomic_load(&gLayoutOK);
    BOOL ready = MESnapshotReady();
    pthread_mutex_lock(&gResultsLock);
    NSUInteger count = gResultCount;
    BOOL firstDone = gFirstSearchDone;
    MEEngineType lastType = gLastSearchType;
    uint64_t budget = gScanBudget;
    pthread_mutex_unlock(&gResultsLock);
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"busy"] = @(atomic_load(&gBusy) ? YES : NO);
    d[@"ready"] = @(ready);
    d[@"krwReady"] = @(ready);
    d[@"kernelReady"] = @(ready);
    d[@"kernel_ready"] = @(ready);
    d[@"kernelBase"] = MEHex(ready ? info.kernelBase : 0);
    d[@"kernelSlide"] = MEHex(ready ? info.kernelSlide : 0);
    d[@"vaBits"] = @(bits);
    d[@"carrier"] = carrier ?: @"none";
    d[@"socketCarrier"] = @(socket);
    d[@"bulkRead"] = @(bulk);
    d[@"layoutReady"] = @(layoutOK);
    d[@"apertureReady"] = @(aperture);
    d[@"apertureCountPointer"] = MEHex(countAddr);
    d[@"apertureTablePointer"] = MEHex(tableAddr);
    d[@"selfProc"] = MEHex(selfProc);
    d[@"selfTask"] = MEHex(selfTask);
    d[@"attachedPid"] = @(attachedPid);
    d[@"attachedName"] = attachedName ?: @"";
    d[@"attachedUid"] = @(auid);
    d[@"attachedGid"] = @(agid);
    d[@"attachedKaddr"] = MEHex(attachedKaddr);
    d[@"attachedVerified"] = @(attachedPid > 0 ? YES : NO);
    d[@"staleAttachCleared"] = @(staleReason != nil ? YES : NO);
    d[@"staleReason"] = staleReason ?: (gLastStaleAttachReason ?: @"");
    d[@"autoAttachDesired"] = @(atomic_load(&gAutoAttachDesired) ? YES : NO);
    d[@"target"] = attachedPid > 0 ? @{@"pid": @(attachedPid), @"name": attachedName ?: @"", @"uid": @(auid), @"gid": @(agid), @"kaddr": MEHex(attachedKaddr)} : @{};
    d[@"writeGate"] = @(gate);
    d[@"writeEnabled"] = @(gate);
    d[@"readOnly"] = @(!gate);
    d[@"scan"] = @{@"firstDone": @(firstDone), @"type": METypeName(lastType), @"count": @(count), @"budget": @(budget)};
    d[@"resultCount"] = @(count);
    d[@"lastError"] = lastError ?: @"";
    d[@"background"] = jinsb_background_keeper_status();
    d[@"timings"] = @{
        @"krwInitMs": @(timings.krwInitMs),
        @"sessionStartMs": @(timings.sessionStartMs),
        @"layoutMs": @(timings.layoutMs),
        @"bulkBeginMs": @(timings.bulkBeginMs),
        @"stopMs": @(timings.stopMs),
        @"listProcessesMs": @(timings.listProcessesMs),
        @"listProcessesKreadCalls": @(timings.listProcessesKreadCalls),
        @"attachMs": @(timings.attachMs),
        @"listRegionsMs": @(timings.listRegionsMs),
        @"readMemoryMs": @(timings.readMemoryMs),
        @"getValueMs": @(timings.getValueMs),
        @"scanMs": @(timings.scanMs),
        @"scanThroughputMBps": @(timings.scanMBps),
        @"resolveMs": @(timings.resolveMs),
        @"rangeReadMs": @(timings.rangeReadMs),
        @"lastReadBytes": @(timings.lastReadBytes),
        @"lastScanBytes": @(timings.lastScanBytes),
        @"lastKreadCalls": @(timings.lastKreadCalls),
        @"lastKreadBytes": @(timings.lastKreadBytes),
        @"kreadCallsTotal": @(atomic_load_explicit(&gKreadCalls, memory_order_relaxed)),
        @"kreadBytesTotal": @(atomic_load_explicit(&gKreadBytes, memory_order_relaxed)),
        @"readMemoryCalls": @(atomic_load_explicit(&gReadMemoryCalls, memory_order_relaxed)),
        @"readMemoryFailures": @(atomic_load_explicit(&gReadMemoryFailures, memory_order_relaxed)),
        @"getValueCalls": @(atomic_load_explicit(&gGetValueCalls, memory_order_relaxed)),
        @"getValueFailures": @(atomic_load_explicit(&gGetValueFailures, memory_order_relaxed)),
        @"fastReadCalls": @(atomic_load_explicit(&gFastReadCalls, memory_order_relaxed)),
        @"fastReadFailures": @(atomic_load_explicit(&gFastReadFailures, memory_order_relaxed)),
        @"fastReadBytes": @(atomic_load_explicit(&gFastReadBytes, memory_order_relaxed)),
    };
    if (bench) d[@"bench"] = bench;
    return d;
}
