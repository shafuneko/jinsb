#import "krw.h"

NS_ASSUME_NONNULL_BEGIN

// Demo-only carrier controls. Bulk begin and end must remain paired. On a
// socket target, the pair temporarily uses the acknowledged ANE cache and
// restores the socket before it returns to normal buffer reads and writes.
FOUNDATION_EXPORT int krw_kread_bulk_session_begin(void);
FOUNDATION_EXPORT int krw_kread_bulk_session_end(void);
FOUNDATION_EXPORT int krw_kwrite64_observed(uint64_t kaddr, uint64_t value);
FOUNDATION_EXPORT int krw_kmax64(uint64_t kaddr, uint64_t value);
FOUNDATION_EXPORT int krw_kwrite64_exact(uint64_t kaddr, uint64_t value);
FOUNDATION_EXPORT int krw_transport_quiesce(uint32_t timeout_ms);
// Emergency socket carrier restore from a SpringBoard exit/respring hook (called on this app's hook thread).
FOUNDATION_EXPORT int krw_guardian_emergency_close(void);
// [fixes9] Inject bootstrap phase: Kernel.m kernel_run marks its temporary KRW session as Inject phase. In that
// phase sandbox extensions and the SpringBoard bridge/hooks do not exist yet, so 42-bit targets may use the ANE
// carrier for the short-lived Inject session. Persistent sessions (MemoryEngine Start KRW / MCP run_exploit) leave
// this NO and therefore still require the socket carrier + CarrierGuardian on 42-bit (no silent ANE fallback).
FOUNDATION_EXPORT void krw_set_inject_phase(BOOL enabled);
FOUNDATION_EXPORT BOOL krw_is_inject_phase(void);

NS_ASSUME_NONNULL_END
