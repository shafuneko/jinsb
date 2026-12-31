// CarrierGuardian.h - SpringBoard-resident guardian for the KRW socket carrier.
//
// The 42-bit socket carrier plants an app-owned locked page in a socket's mbuf header. If jinsb dies (crash,
// SIGKILL, OS kill) while the carrier is active, the kernel's socket teardown (sbflush) touches that leftover
// header and panics. The guardian keeps a duplicate of the carrier page (file-backed MAP_SHARED), the two carrier
// sockets (SCM_RIGHTS) and the queue restore calls in SpringBoard itself: when this app ends, SpringBoard's
// dead-man process-exit source writes the restore header into the shared page, sends the final queue restore
// through the duplicated socket, closes its copies and unmaps/unlinks the files. Normal teardown (Stop KRW)
// restores the queue in this app and disarms the guardian before closing its own sockets.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// YES when the dead-man exit channel exists (Inject + hooks ready, not loopback).
BOOL carrier_guardian_available(void);

// Arm the guardian for the socket carrier that was just installed. `pagePath`/`pageFD` are the file-backed carrier
// page (0x4000 bytes) mapped at `page`; `fds` are the carrier socket pair; `savedQueue`, `kernelSocket` and
// `pageAlias` are the values from the carrier setup. On failure returns NO with *error (caller must abandon the
// socket carrier and stay on ANE).
BOOL carrier_guardian_arm(const char *pagePath, int pageFD, const int fds[2], const void *page,
                          uint64_t kernelSocket, const uint64_t savedQueue[6], uint64_t pageAlias,
                          NSString * _Nullable * _Nullable error);

// Normal teardown: the queue has already been restored by this app. Ask SpringBoard to close its duplicate
// descriptors and forget the exit calls, then release the shared state file.
void carrier_guardian_disarm(void);

BOOL carrier_guardian_active(void);
NSDictionary *carrier_guardian_status(void);

// Emergency restore while SpringBoard itself is about to exit/respring (called from a hook while this app is
// still alive): the registered handler closes the socket carrier on this side (restore + close + unmap).
void carrier_guardian_set_emergency_handler(int (* _Nullable handler)(void));
void carrier_guardian_emergency_restore(void);

NS_ASSUME_NONNULL_END
