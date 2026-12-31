// CarrierGuardian.m - see CarrierGuardian.h.
//
// State file (0x4000, /private/var/tmp/jinsb_guardian_<pid>_<n>.bin) is mapped in both this app and SpringBoard:
// the exit-restore calls below read the header template, the final queue words and the log/path strings from it,
// and reference SpringBoard's own mappings of itself and of the file-backed carrier page.
#import "CarrierGuardian.h"
#import "Inject.h"
#import "Bridge.h"
#import "Pump.h"

#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <errno.h>
#import <fcntl.h>
#import <signal.h>
#import <stdarg.h>
#import <stdatomic.h>
#import <stddef.h>
#import <stdint.h>
#import <stdio.h>
#import <string.h>
#import <sys/mman.h>
#import <sys/socket.h>
#import <sys/stat.h>
#import <sys/un.h>
#import <unistd.h>

extern int g_inj_local;
extern Class rl_getClass(const char *name);
extern Method rl_class_getInstanceMethod(Class cls, SEL sel);

// Layout of the fake mbuf header the socket carrier keeps at page+0x100 (0x48 bytes, same as KRWSocketMessageHeader).
typedef struct {
    uint64_t next;
    uint64_t nextPacket;
    uint64_t data;
    int32_t length;
    uint16_t type;
    uint16_t flags;
    uint64_t extentData;
    uint64_t extentFree;
    uint32_t extentSize;
    uint32_t extentPadding;
    uint64_t extentArgument;
    uint64_t extentReference;
} GuardianSocketHeader;
_Static_assert(sizeof(GuardianSocketHeader) == 0x48, "socket message header size");

enum {
    G_PAGE_SIZE = 0x4000,
    G_OFF_MAGIC = 0x000,          // uint32 magic, pid, seq (diagnostics)
    G_OFF_HEADER_TPL = 0x100,     // GuardianSocketHeader template written into page+0x100 on restore
    G_OFF_FINAL_QUEUE = 0x180,    // uint64_t finalQueue[6]
    G_OFF_RECV_IOV = 0x1C0,       // struct iovec for SpringBoard's recvmsg
    G_OFF_RECV_CTRL = 0x200,      // cmsg control buffer (SCM_RIGHTS fds arrive here)
    G_OFF_RECV_MSG = 0x280,       // struct msghdr for SpringBoard's recvmsg
    G_OFF_RECV_BYTE = 0x300,      // 1-byte receive buffer
    G_OFF_SOCKADDR = 0x340,       // struct sockaddr_un for SpringBoard's connect
    G_OFF_LOG = 0x440,            // log message written by SpringBoard on restore
    G_OFF_CARRIER_PATH = 0x540,   // page file path (for unlink after restore)
    G_OFF_STATE_PATH = 0x5C0,     // state file path (for unlink after restore; 2 * 128 bytes)
};
#define G_MAGIC 0x4A534742u

static pthread_mutex_t gGuardianLock = PTHREAD_MUTEX_INITIALIZER;
static int gGuardianActive;
static int gExitHookActive;
static int (*gEmergencyHandler)(void);

static int gStateFD = -1;
static void *gStateL = MAP_FAILED;
static uint64_t gStateT, gPageT;
static int gSBFD[2] = { -1, -1 };
static int gSBStateFD = -1, gSBCarrierFD = -1, gSBLogFD = -1;
static char gStatePath[160], gCarrierPath[160];
static uint64_t gKernelSocket, gPageAlias;
static int gCallCount;
static _Atomic unsigned gGuardianSeq;

static uint64_t g_call(const char *fn, int n, ...) {
    uint64_t a[8] = {0};
    va_list ap; va_start(ap, n);
    for (int i = 0; i < n && i < 8; i++) a[i] = va_arg(ap, uint64_t);
    va_end(ap);
    return pump_callv(&g_pumpB, pump_fn(fn), a, 0);
}

static void g_install_sb_hooks(void);

static void g_close_sb(int fd) {
    if (fd >= 0) g_call("close", 1, (uint64_t)fd);
}

// SpringBoard is alive and the background pump can still be used? (A dead or respringing SpringBoard must not
// block normal teardown for 10 s per pump call.)
static BOOL g_sb_alive(void) {
    if (g_inj_local || !g_rl_ready || !g_pumpB.T || !g_inj_sbpid) return NO;
    if (kill((pid_t)g_inj_sbpid, 0) != 0 && errno == ESRCH) return NO;
    return YES;
}

BOOL carrier_guardian_available(void) {
    if (g_inj_local) return NO;
    if (!g_rl_ready || !g_pumpB.T) return NO;
    return rl_guardian_available() ? YES : NO;
}

BOOL carrier_guardian_active(void) { return gGuardianActive ? YES : NO; }

static void g_cleanup_remote(int sbStateFd, int sbCarrierFd, int sbLogFd, int sbF0, int sbF1,
                             uint64_t stateT, uint64_t pageT) {
    rl_guardian_clear_calls();
    g_close_sb(sbF0);
    g_close_sb(sbF1);
    g_close_sb(sbLogFd);
    g_close_sb(sbCarrierFd);
    if (pageT) g_call("munmap", 2, pageT, (uint64_t)G_PAGE_SIZE);
    g_close_sb(sbStateFd);
    if (stateT) g_call("munmap", 2, stateT, (uint64_t)G_PAGE_SIZE);
}

BOOL carrier_guardian_arm(const char *pagePath, int pageFD, const int fds[2], const void *page,
                          uint64_t kernelSocket, const uint64_t savedQueue[6], uint64_t pageAlias,
                          NSString **error) {
    (void)pageFD;
    pthread_mutex_lock(&gGuardianLock);
    if (error) *error = nil;
    if (gGuardianActive) { pthread_mutex_unlock(&gGuardianLock); return YES; }
    char errbuf[256] = {0};
    char statePath[160] = {0}, sockPath[160] = {0};
    int stateFD = -1, lfd = -1, cfd = -1, sbSock = -1, sbLogFD = -1, sbStateFD = -1, sbCarrierFD = -1;
    int sbF0 = -1, sbF1 = -1;
    void *stateL = MAP_FAILED;
    uint64_t stateT = 0, pageT = 0;
    BOOL ok = NO;
    if (!pagePath || !pagePath[0] || !page || !fds || fds[0] < 0 || fds[1] < 0) {
        snprintf(errbuf, sizeof errbuf, "invalid carrier arguments");
        goto cleanup;
    }
    if (!carrier_guardian_available()) {
        snprintf(errbuf, sizeof errbuf, "dead-man exit channel unavailable (hooks not set up or loopback mode)");
        goto cleanup;
    }
    unsigned seq = atomic_fetch_add(&gGuardianSeq, 1) + 1;
    snprintf(statePath, sizeof statePath, "/private/var/tmp/jinsb_guardian_%d_%u.bin", (int)getpid(), seq);
    snprintf(sockPath, sizeof sockPath, "/private/var/tmp/jinsb_guard_%d_%u.sock", (int)getpid(), seq);
    unlink(statePath); unlink(sockPath);
    stateFD = open(statePath, O_RDWR | O_CREAT | O_TRUNC, 0666);
    if (stateFD < 0) { snprintf(errbuf, sizeof errbuf, "state file open failed errno=%d", errno); goto cleanup; }
    fchmod(stateFD, 0666);
    if (ftruncate(stateFD, G_PAGE_SIZE) != 0) { snprintf(errbuf, sizeof errbuf, "state file truncate failed errno=%d", errno); goto cleanup; }
    stateL = mmap(NULL, G_PAGE_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, stateFD, 0);
    if (stateL == MAP_FAILED) { stateL = MAP_FAILED; snprintf(errbuf, sizeof errbuf, "state file mmap failed errno=%d", errno); goto cleanup; }
    memset(stateL, 0, G_PAGE_SIZE);

    // Map the state file in SpringBoard (background pump: plain libc calls in SpringBoard).
    uint64_t pathT = 0;
    char *spath = pump_scratch(&g_pumpB, strlen(statePath) + 1, &pathT);
    if (!spath) { snprintf(errbuf, sizeof errbuf, "pump scratch unavailable for state path"); goto cleanup; }
    memcpy(spath, statePath, strlen(statePath) + 1);
    int64_t rfd = (int64_t)g_call("open", 3, pathT, (uint64_t)O_RDWR, 0ull);
    if (rfd <= 0) { snprintf(errbuf, sizeof errbuf, "SpringBoard could not open state file (ret=%lld errno=%d)", (long long)rfd, errno); goto cleanup; }
    sbStateFD = (int)rfd;
    uint64_t st = g_call("mmap", 6, 0ull, (uint64_t)G_PAGE_SIZE, 3ull /* RW */, 1ull /* MAP_SHARED */, (uint64_t)sbStateFD, 0ull);
    if (!st || st == ~0ULL) { snprintf(errbuf, sizeof errbuf, "SpringBoard could not map state file (ret=0x%llx)", (unsigned long long)st); goto cleanup; }
    stateT = st;

    // Map the file-backed carrier page in SpringBoard (same physical page the kernel sees through pageAlias).
    uint64_t carrierPathT = 0;
    char *cpath = pump_scratch(&g_pumpB, strlen(pagePath) + 1, &carrierPathT);
    if (!cpath) { snprintf(errbuf, sizeof errbuf, "pump scratch unavailable for carrier path"); goto cleanup; }
    memcpy(cpath, pagePath, strlen(pagePath) + 1);
    int64_t pcfd = (int64_t)g_call("open", 3, carrierPathT, (uint64_t)O_RDWR, 0ull);
    if (pcfd <= 0) { snprintf(errbuf, sizeof errbuf, "SpringBoard could not open carrier page file (ret=%lld errno=%d)", (long long)pcfd, errno); goto cleanup; }
    sbCarrierFD = (int)pcfd;
    uint64_t pt = g_call("mmap", 6, 0ull, (uint64_t)G_PAGE_SIZE, 3ull, 1ull, (uint64_t)sbCarrierFD, 0ull);
    if (!pt || pt == ~0ULL) { snprintf(errbuf, sizeof errbuf, "SpringBoard could not map carrier page file (ret=0x%llx)", (unsigned long long)pt); goto cleanup; }
    pageT = pt;

    // Transfer the two carrier socket descriptors to SpringBoard over an AF_UNIX pathname socket with SCM_RIGHTS.
    struct sockaddr_un addr;
    memset(&addr, 0, sizeof addr);
    addr.sun_family = AF_UNIX;
    strlcpy(addr.sun_path, sockPath, sizeof addr.sun_path);
    socklen_t addrlen = (socklen_t)(offsetof(struct sockaddr_un, sun_path) + strlen(sockPath) + 1);
    addr.sun_len = (uint8_t)addrlen;
    memcpy((uint8_t *)stateL + G_OFF_SOCKADDR, &addr, sizeof addr);
    lfd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (lfd < 0) { snprintf(errbuf, sizeof errbuf, "guardian listener socket failed errno=%d", errno); goto cleanup; }
    if (bind(lfd, (struct sockaddr *)&addr, addrlen) != 0) { snprintf(errbuf, sizeof errbuf, "guardian bind failed errno=%d", errno); goto cleanup; }
    chmod(sockPath, 0666);
    if (listen(lfd, 1) != 0) { snprintf(errbuf, sizeof errbuf, "guardian listen failed errno=%d", errno); goto cleanup; }
    int64_t sbs = (int64_t)g_call("socket", 3, (uint64_t)AF_UNIX, (uint64_t)SOCK_STREAM, 0ull);
    if (sbs < 0) { snprintf(errbuf, sizeof errbuf, "SpringBoard socket failed (ret=%lld)", (long long)sbs); goto cleanup; }
    sbSock = (int)sbs;
    __sync_synchronize();
    int64_t cr = (int64_t)g_call("connect", 3, (uint64_t)sbSock, stateT + G_OFF_SOCKADDR, (uint64_t)addrlen);
    if ((int)cr != 0) { snprintf(errbuf, sizeof errbuf, "SpringBoard connect failed (ret=%lld errno=%d)", (long long)cr, errno); goto cleanup; }
    cfd = accept(lfd, NULL, NULL);
    if (cfd < 0) { snprintf(errbuf, sizeof errbuf, "guardian accept failed errno=%d", errno); goto cleanup; }

    // recvmsg structures live in the shared state file (pointers are SpringBoard addresses).
    struct iovec *riov = (struct iovec *)((uint8_t *)stateL + G_OFF_RECV_IOV);
    riov->iov_base = (void *)(uintptr_t)(stateT + G_OFF_RECV_BYTE);
    riov->iov_len = 1;
    struct msghdr *rmh = (struct msghdr *)((uint8_t *)stateL + G_OFF_RECV_MSG);
    memset(rmh, 0, sizeof *rmh);
    rmh->msg_iov = (struct iovec *)(uintptr_t)(stateT + G_OFF_RECV_IOV);
    rmh->msg_iovlen = 1;
    rmh->msg_control = (void *)(uintptr_t)(stateT + G_OFF_RECV_CTRL);
    rmh->msg_controllen = 128;
    char dummy = 0x47;
    struct iovec siov = { &dummy, 1 };
    char sctrl[CMSG_SPACE(sizeof(int) * 2)];
    memset(sctrl, 0, sizeof sctrl);
    struct msghdr smh;
    memset(&smh, 0, sizeof smh);
    smh.msg_iov = &siov; smh.msg_iovlen = 1;
    smh.msg_control = sctrl; smh.msg_controllen = sizeof sctrl;
    struct cmsghdr *cm = CMSG_FIRSTHDR(&smh);
    if (!cm) { snprintf(errbuf, sizeof errbuf, "SCM_RIGHTS control header unavailable"); goto cleanup; }
    cm->cmsg_level = SOL_SOCKET; cm->cmsg_type = SCM_RIGHTS;
    cm->cmsg_len = CMSG_LEN(sizeof(int) * 2);
    int sendFds[2] = { fds[0], fds[1] };
    memcpy(CMSG_DATA(cm), sendFds, sizeof sendFds);
    ssize_t sent = sendmsg(cfd, &smh, 0);
    if (sent != 1) { snprintf(errbuf, sizeof errbuf, "SCM_RIGHTS sendmsg failed (%zd errno=%d)", sent, errno); goto cleanup; }
    int64_t rv = (int64_t)g_call("recvmsg", 3, (uint64_t)sbSock, stateT + G_OFF_RECV_MSG, 0ull);
    if ((int)rv != 1) { snprintf(errbuf, sizeof errbuf, "SpringBoard recvmsg failed (ret=%lld)", (long long)rv); goto cleanup; }
    struct cmsghdr *rcm = (struct cmsghdr *)((uint8_t *)stateL + G_OFF_RECV_CTRL);
    if (rcm->cmsg_len < CMSG_LEN(sizeof(int) * 2) || rcm->cmsg_level != SOL_SOCKET || rcm->cmsg_type != SCM_RIGHTS) {
        snprintf(errbuf, sizeof errbuf, "SpringBoard did not receive the carrier descriptors");
        goto cleanup;
    }
    int recvFds[2] = { -1, -1 };
    memcpy(recvFds, CMSG_DATA(rcm), sizeof recvFds);
    if (recvFds[0] < 0 || recvFds[1] < 0) { snprintf(errbuf, sizeof errbuf, "received invalid descriptors (%d, %d)", recvFds[0], recvFds[1]); goto cleanup; }
    sbF0 = recvFds[0]; sbF1 = recvFds[1];
    close(cfd); cfd = -1;
    close(lfd); lfd = -1;
    unlink(sockPath);
    g_close_sb(sbSock); sbSock = -1;

    // Log file descriptor in SpringBoard (best effort: only used by the exit-restore call).
    const char *logPath = "/private/var/tmp/jinsb_guardian.log";
    uint64_t logPathT = 0;
    char *lpath = pump_scratch(&g_pumpB, strlen(logPath) + 1, &logPathT);
    if (lpath) {
        memcpy(lpath, logPath, strlen(logPath) + 1);
        int64_t lfd2 = (int64_t)g_call("open", 3, logPathT, (uint64_t)(O_WRONLY | O_CREAT | O_APPEND), 0666ull);
        if (lfd2 > 0) sbLogFD = (int)lfd2;
    }

    // Fill the restore template in the shared state file.
    GuardianSocketHeader *tpl = (GuardianSocketHeader *)((uint8_t *)stateL + G_OFF_HEADER_TPL);
    memcpy(tpl, (const uint8_t *)page + 0x100, sizeof *tpl);
    tpl->data = kernelSocket + 0x70;
    tpl->extentData = kernelSocket + 0x70;
    tpl->length = 0;
    tpl->extentSize = (uint32_t)(sizeof(uint64_t) * 6);
    uint64_t *fq = (uint64_t *)((uint8_t *)stateL + G_OFF_FINAL_QUEUE);
    memcpy(fq, savedQueue, sizeof(uint64_t) * 6);
    fq[0] = (savedQueue[0] & UINT64_C(0xffffffff00000000)) | (uint32_t)(0U - (uint32_t)(sizeof(uint64_t) * 6));
    char *logMsg = (char *)((uint8_t *)stateL + G_OFF_LOG);
    snprintf(logMsg, 0xF0, "[guardian] socket carrier restored after jinsb exit (pid %d, socket 0x%llx, page 0x%llx)\n",
             (int)getpid(), (unsigned long long)kernelSocket, (unsigned long long)pageAlias);
    size_t logLen = strlen(logMsg);
    strlcpy((char *)stateL + G_OFF_CARRIER_PATH, pagePath, 128);
    strlcpy((char *)stateL + G_OFF_STATE_PATH, statePath, 128);
    uint32_t *magic = (uint32_t *)((uint8_t *)stateL + G_OFF_MAGIC);
    magic[0] = G_MAGIC; magic[1] = (uint32_t)getpid(); magic[2] = seq;
    __sync_synchronize();

    // Exit-restore calls: identical to -[KRWContext closeStableSocketCarrierWithError:] (header write, final
    // queue send, empty-queue check) plus closing SpringBoard's duplicates and unlinking/unmapping the files.
    const char *fns[16];
    uint64_t args[16][7];
    memset(args, 0, sizeof args);
    int n = 0;
#define G_ADD(FN, A0, A1, A2, A3) do { if (n < 16) { fns[n] = (FN); args[n][0] = (uint64_t)(A0); args[n][1] = (uint64_t)(A1); args[n][2] = (uint64_t)(A2); args[n][3] = (uint64_t)(A3); n++; } } while (0)
    G_ADD("memcpy", pageT + 0x100, stateT + G_OFF_HEADER_TPL, sizeof(GuardianSocketHeader), 0);
    G_ADD("send", (uint64_t)sbF0, stateT + G_OFF_FINAL_QUEUE, 48, (uint64_t)MSG_DONTWAIT);
    G_ADD("recv", (uint64_t)sbF1, stateT + G_OFF_RECV_BYTE, 1, (uint64_t)MSG_DONTWAIT);
    if (sbLogFD > 0) G_ADD("write", (uint64_t)sbLogFD, stateT + G_OFF_LOG, logLen, 0);
    G_ADD("close", (uint64_t)sbF0, 0, 0, 0);
    G_ADD("close", (uint64_t)sbF1, 0, 0, 0);
    G_ADD("close", (uint64_t)sbCarrierFD, 0, 0, 0);
    G_ADD("munmap", pageT, G_PAGE_SIZE, 0, 0);
    G_ADD("unlink", stateT + G_OFF_CARRIER_PATH, 0, 0, 0);
    G_ADD("unlink", stateT + G_OFF_STATE_PATH, 0, 0, 0);
    G_ADD("close", (uint64_t)sbStateFD, 0, 0, 0);
    G_ADD("munmap", stateT, G_PAGE_SIZE, 0, 0);
    if (sbLogFD > 0) G_ADD("close", (uint64_t)sbLogFD, 0, 0, 0);
#undef G_ADD
    int rc = rl_guardian_set_calls(fns, &args[0][0], n);
    if (rc != 0) { snprintf(errbuf, sizeof errbuf, "SpringBoard guardian call list rejected (%d)", rc); goto cleanup; }

    // Keep the local state.
    gStateFD = stateFD; stateFD = -1;
    gStateL = stateL;
    gStateT = stateT;
    gPageT = pageT;
    gSBFD[0] = sbF0; gSBFD[1] = sbF1;
    gSBStateFD = sbStateFD; gSBCarrierFD = sbCarrierFD; gSBLogFD = sbLogFD;
    strlcpy(gStatePath, statePath, sizeof gStatePath);
    strlcpy(gCarrierPath, pagePath, sizeof gCarrierPath);
    gKernelSocket = kernelSocket; gPageAlias = pageAlias;
    gCallCount = n;
    gGuardianActive = 1;
    g_install_sb_hooks();
    ok = YES;
    rl_log(@"[guardian] socket carrier guardian armed: fds %d/%d -> SpringBoard %d/%d, socket 0x%llx, page 0x%llx, calls=%d",
           fds[0], fds[1], sbF0, sbF1, (unsigned long long)kernelSocket, (unsigned long long)pageAlias, n);

cleanup:
    if (!ok) {
        if (stateL != MAP_FAILED) { munmap(stateL, G_PAGE_SIZE); stateL = MAP_FAILED; }
        if (stateFD >= 0) close(stateFD);
        if (cfd >= 0) close(cfd);
        if (lfd >= 0) close(lfd);
        if (sbSock >= 0) g_close_sb(sbSock);
        unlink(sockPath);
        if (stateT || sbStateFD >= 0 || sbCarrierFD >= 0 || sbF0 >= 0 || sbF1 >= 0 || pageT)
            g_cleanup_remote(sbStateFD, sbCarrierFD, sbLogFD, sbF0, sbF1, stateT, pageT);
        unlink(statePath);
        if (error) *error = [NSString stringWithFormat:@"carrier guardian: %s", errbuf[0] ? errbuf : "setup failed"];
    }
    pthread_mutex_unlock(&gGuardianLock);
    return ok ? YES : NO;
}

void carrier_guardian_disarm(void) {
    pthread_mutex_lock(&gGuardianLock);
    if (!gGuardianActive) { pthread_mutex_unlock(&gGuardianLock); return; }
    BOOL remote = !gExitHookActive && g_sb_alive();
    if (remote) {
        // The queue was restored by this app already: clear the exit calls first, then drop SpringBoard's copies.
        rl_guardian_clear_calls();
        g_close_sb(gSBLogFD);
        g_close_sb(gSBFD[0]);
        g_close_sb(gSBFD[1]);
        g_close_sb(gSBCarrierFD);
        if (gPageT) g_call("munmap", 2, gPageT, (uint64_t)G_PAGE_SIZE);
        g_close_sb(gSBStateFD);
        if (gStateT) g_call("munmap", 2, gStateT, (uint64_t)G_PAGE_SIZE);
    }
    if (gStateL != MAP_FAILED) munmap(gStateL, G_PAGE_SIZE);
    if (gStateFD >= 0) close(gStateFD);
    if (gStatePath[0]) unlink(gStatePath);
    gStateL = MAP_FAILED; gStateFD = -1; gStateT = 0; gPageT = 0;
    gSBFD[0] = gSBFD[1] = -1; gSBStateFD = gSBCarrierFD = gSBLogFD = -1;
    gStatePath[0] = gCarrierPath[0] = 0;
    gGuardianActive = 0; gCallCount = 0;
    rl_log(@"[guardian] socket carrier guardian disarmed%s", remote ? "" : " (SpringBoard not reachable)");
    pthread_mutex_unlock(&gGuardianLock);
}

void carrier_guardian_set_emergency_handler(int (*handler)(void)) { gEmergencyHandler = handler; }

void carrier_guardian_emergency_restore(void) {
    if (!gGuardianActive) return;
    gExitHookActive = 1;
    rl_log(@"[guardian] SpringBoard is exiting/respringing: restoring the socket carrier now");
    int rc = -1;
    if (gEmergencyHandler) rc = gEmergencyHandler();
    rl_log(@"[guardian] emergency restore %s", rc == 0 ? "succeeded" : "failed");
    gExitHookActive = 0;
}

static void guardian_sb_exit_hook(void *ctx, const char *types, int token, uint8_t *frame, uint8_t *ret) {
    (void)ctx; (void)types;
    @try { carrier_guardian_emergency_restore(); } @catch (id e) {}
    rl_hook_orig(token, frame, ret);
}

static void g_install_sb_hooks(void) {
    static int done;
    if (done) return;
    done = 1;
    if (!rl_hooks_available()) { rl_log(@"[guardian] SpringBoard exit hooks skipped: hooks unavailable"); return; }
    static const char *const classes[] = { "SpringBoard", "SBUIController", "SBApplication" };
    static const char *const selectors[] = { "applicationWillTerminate:", "_respring", "respring", "respringFromSource:", "rebootNow", "terminateWithStatus:" };
    int hooked = 0;
    for (size_t c = 0; c < sizeof classes / sizeof classes[0]; c++) {
        Class cls = rl_getClass(classes[c]);
        if (!cls) continue;
        for (size_t s = 0; s < sizeof selectors / sizeof selectors[0]; s++) {
            SEL sel = sel_registerName(selectors[s]);
            if (!rl_class_getInstanceMethod(cls, sel)) continue;
            int token = rl_hook_generic(cls, sel, guardian_sb_exit_hook, NULL);
            if (token >= 0) { hooked++; rl_log(@"[guardian] hooked -[%s %s] for respring/exit restore", classes[c], selectors[s]); }
        }
    }
    rl_log(@"[guardian] SpringBoard exit hooks installed: %d", hooked);
}

NSDictionary *carrier_guardian_status(void) {
    return @{ @"active": @(gGuardianActive ? YES : NO), @"available": @(carrier_guardian_available() ? YES : NO),
              @"calls": @(gCallCount), @"kernelSocket": @(gKernelSocket), @"pageAlias": @(gPageAlias),
              @"sbState": @(gStateT), @"sbPage": @(gPageT), @"sbFd0": @(gSBFD[0]), @"sbFd1": @(gSBFD[1]),
              @"path": [NSString stringWithUTF8String:gCarrierPath] ?: @"",
              @"statePath": [NSString stringWithUTF8String:gStatePath] ?: @"" };
}
