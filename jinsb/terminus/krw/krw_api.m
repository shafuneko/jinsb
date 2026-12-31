#import "krw_api_internal.h"

static KRWContext *gContext;
static krw_log_block_t gLogger;
static NSString *gLastError = @"";
static const NSTimeInterval KRWTransportQuiesceTimeout = 180.0;

KRWContext *KRWAPIContext(void) {
    return gContext;
}

void KRWAPIClearError(void) {
    gLastError = @"";
}

NSRecursiveLock *KRWAPILock(void) {
    static NSRecursiveLock *lock;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        lock = [NSRecursiveLock new];
        lock.name = @"Terminus.krw";
    });
    return lock;
}

static void KRWAPILog(NSString *message) {
    if (gLogger) gLogger(message ?: @"");
}

// Initialization can fail after a temporary read session redirects a cache,
// after ANE work starts, or after the socket carrier owns kernel state. Restore
// cache pointers, drain ANE work, then release the selected carrier in that
// order. A failed step retains the context for krw_deinit or the next krw_init.
static BOOL KRWAPICleanupContext(NSString **details) {
    if (!gContext) return YES;

    NSError *bulkError = nil;
    if (![gContext endBulkSessionIfActiveWithError:&bulkError]) {
        if (details) {
            *details = [NSString stringWithFormat:@"bulk: %@",
                bulkError.localizedDescription ?: @"restore failed"];
        }
        return NO;
    }

    NSError *quiesceError = nil;
    if (![gContext quiesceTransportWithTimeout:KRWTransportQuiesceTimeout
                                         error:&quiesceError]) {
        if (details) {
            *details = [NSString stringWithFormat:@"transport: %@",
                quiesceError.localizedDescription ?: @"drain failed"];
        }
        return NO;
    }

    NSError *teardownError = nil;
    if (![gContext teardownWithError:&teardownError]) {
        if (details) {
            *details = [NSString stringWithFormat:@"carrier: %@",
                teardownError.localizedDescription ?: @"restore failed"];
        }
        return NO;
    }

    gContext.ready = NO;
    gContext = nil;
    return YES;
}

static int KRWAPIFailInitialization(KRWStatus status, NSString *message) {
    NSString *cleanupDetails = nil;
    if (!KRWAPICleanupContext(&cleanupDetails)) {
        message = [message stringByAppendingFormat:@"; cleanup incomplete: %@",
            cleanupDetails ?: @"unknown failure"];
    }
    return KRWAPISetError(status, message);
}

int KRWAPISetError(KRWStatus status, NSString *message) {
    gLastError = [message copy] ?: @"unknown KRW error";
    KRWAPILog([NSString stringWithFormat:@"KRW error %ld: %@",
        (long)status, gLastError]);
    return (int)status;
}

int KRWAPIValidateBuffer(uint64_t address,
                         const void *buffer,
                         size_t size,
                         NSString *operation) {
    if (!gContext.primitiveActive) {
        return KRWAPISetError(KRWStatusNotReady, @"KRW is not initialized");
    }
    if (size == 0) return KRWStatusOK;
    if (!buffer) {
        return KRWAPISetError(KRWStatusInvalidArgument,
            [NSString stringWithFormat:@"%@ buffer is null", operation]);
    }

    uint64_t end = 0;
    if (!KRWIsCanonicalKernelAddress(address) ||
        __builtin_add_overflow(address, (uint64_t)size - 1, &end) ||
        !KRWIsCanonicalKernelAddress(end)) {
        return KRWAPISetError(KRWStatusOutOfRange,
            [NSString stringWithFormat:
                @"%@ range %@+0x%zx is not canonical kernel memory",
                operation, KRWHex64(address), size]);
    }
    return KRWStatusOK;
}

int krw_init(krw_log_block_t logger) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        if (logger) gLogger = [logger copy];
        if (gContext.primitiveActive) {
            KRWAPIClearError();
            return KRWStatusOK;
        }
        if (gContext) {
            NSString *cleanupDetails = nil;
            if (!KRWAPICleanupContext(&cleanupDetails)) {
                return KRWAPISetError(KRWStatusNotReady,
                    [NSString stringWithFormat:
                        @"previous KRW setup cleanup is incomplete: %@",
                        cleanupDetails ?: @"unknown failure"]);
            }
        }
        gContext = [[KRWContext alloc] initWithLogger:gLogger];

        NSError *error = nil;
        if (![gContext initializeWithError:&error]) {
            return KRWAPIFailInitialization(KRWStatusPrimitiveFailed,
                error.localizedDescription ?: gContext.lastError);
        }
        if (!gContext.ready) {
            return KRWAPIFailInitialization(KRWStatusNotReady,
                @"KRW initialization returned not-ready");
        }

        if (![gContext activatePrimitiveWithError:&error]) {
            NSString *message = error.localizedDescription ?:
                gContext.lastError ?: @"KRW primitive activation failed";
            return KRWAPIFailInitialization(KRWStatusPrimitiveFailed, message);
        }

        KRWAPIClearError();
        KRWAPILog([NSString stringWithFormat:
            @"KRW ready: slide=%@ base=%@", KRWHex64(gContext.slide),
            KRWHex64(gContext.runtimeKernelBase)]);
        return KRWStatusOK;
    } @finally {
        [lock unlock];
    }
}

int krw_deinit(void) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        NSString *cleanupDetails = nil;
        if (!KRWAPICleanupContext(&cleanupDetails)) {
            return KRWAPISetError(KRWStatusPrimitiveFailed,
                [NSString stringWithFormat:@"KRW cleanup incomplete: %@",
                    cleanupDetails ?: @"unknown failure"]);
        }
        KRWAPILog(@"KRW stopped");
        gLogger = nil;
        KRWAPIClearError();
        return KRWStatusOK;
    } @finally {
        [lock unlock];
    }
}

int krw_kreadbuf(uint64_t address, void *output, size_t size) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        int status = KRWAPIValidateBuffer(address, output, size, @"kreadbuf");
        if (status != KRWStatusOK || size == 0) return status;

        NSError *error = nil;
        if (![gContext readAtAddress:address output:output size:size
                               error:&error]) {
            return KRWAPISetError(KRWStatusPrimitiveFailed,
                [NSString stringWithFormat:@"kreadbuf %@ failed: %@",
                    KRWHex64(address),
                    error.localizedDescription ?: gContext.lastError]);
        }
        KRWAPIClearError();
        return KRWStatusOK;
    } @finally {
        [lock unlock];
    }
}

int krw_kwritebuf(uint64_t address, const void *input, size_t size) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        int status = KRWAPIValidateBuffer(address, input, size, @"kwritebuf");
        if (status != KRWStatusOK || size == 0) return status;

        NSError *error = nil;
        if (![gContext writeAtAddress:address input:input size:size
                                error:&error]) {
            return KRWAPISetError(KRWStatusPrimitiveFailed,
                [NSString stringWithFormat:@"kwritebuf %@ failed: %@",
                    KRWHex64(address),
                    error.localizedDescription ?: gContext.lastError]);
        }
        KRWAPIClearError();
        return KRWStatusOK;
    } @finally {
        [lock unlock];
    }
}

BOOL krw_is_ready(void) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        return gContext.primitiveActive;
    } @finally {
        [lock unlock];
    }
}

KRWInfo krw_info(void) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        KRWInfo info = {0};
        if (!gContext.primitiveActive) return info;
        info.kernelSlide = gContext.slide;
        info.kernelBase = gContext.runtimeKernelBase;
        return info;
    } @finally {
        [lock unlock];
    }
}

NSString *krw_last_error(void) {
    NSRecursiveLock *lock = KRWAPILock();
    [lock lock];
    @try {
        return [gLastError copy] ?: @"";
    } @finally {
        [lock unlock];
    }
}

// Emergency socket carrier restore from a SpringBoard exit/respring hook. The queue restore uses only the local
// descriptors and the shared page (no SpringBoard round trip); carrier_guardian_disarm skips its remote cleanup
// while the guardian's exit-hook flag is set, so SpringBoard may be on its way down.
int krw_guardian_emergency_close(void) {
    NSRecursiveLock *lock = KRWAPILock();
    // Non-blocking: a running read/write holds this lock while it pumps to SpringBoard's main thread, and that thread
    // may be the one waiting for this hook to finish (respring/termination). Skipping is safer than deadlocking
    // SpringBoard's exit; the dead-man exit restore and termination hooks still cover the app's own exit.
    if (![lock tryLock]) {
        KRWAPILog(@"guardian emergency close skipped: KRW lock is busy");
        return KRWStatusPrimitiveFailed;
    }
    @try {
        KRWContext *context = KRWAPIContext();
        if (!context) return KRWStatusOK;
        NSError *error = nil;
        BOOL ok = [context closeStableSocketCarrierWithError:&error];
        if (!ok) {
            KRWAPILog([NSString stringWithFormat:@"guardian emergency close failed: %@",
                       error.localizedDescription ?: context.lastError ?: @"unknown"]);
            return KRWStatusPrimitiveFailed;
        }
        KRWAPILog(@"guardian emergency close: socket carrier restored");
        return KRWStatusOK;
    } @finally {
        [lock unlock];
    }
}
