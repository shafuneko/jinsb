// MemoryEngine.h - persistent Terminus KRW session + process-memory reference engine for the LAN MCP server.
//
// jinsb's original kernel session (Kernel.m: kernel_run) is opened for the bootstrap only and closed at the end.
// This engine keeps one KRW session open for MCP (run_exploit / stop_exploit), so agents can list processes,
// attach, walk vm_map regions, read/write target memory, and scan values. The memory/process/scan mechanics are
// ported from krw-engine-v2 (branch v3-clean: engine_mem.m, engine_process.m, pm_walk.c, h5gg_engine.m; GPL-3.0),
// adapted to jinsb's terminus/krw API and krw_ext process layout.
//
// SAFETY: while this session is open the socket carrier (when used) keeps kernel receive-queue state rewritten.
// A crash or force-quit of the app can leave it behind and panic the kernel (sbflush). Always close it with
// jinsb_engine_stop() (UI "Stop KRW", MCP stop_exploit / run_action stop_engine) before closing the app.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// ---- persistent KRW session (serialized with Kernel.m's kernel_run via kernel_session_lock) ----
int  jinsb_engine_start(NSString * _Nullable * _Nullable error);   // blocking; 0 = session ready
int  jinsb_engine_stop(void);                                      // blocking; 0 = closed (or was not open)
int  jinsb_engine_stop_if_running(void);                           // called before Inject's kernel_run
BOOL jinsb_engine_running(void);                                   // 1 while the KRW session is open
NSString *jinsb_engine_carrier_name(void);                         // "socket" / "ane+bulk" / "ane" / "none"
NSDictionary *jinsb_engine_status(void);                           // snapshot; does not wait for a scan
BOOL jinsb_engine_is_busy(void);                                   // start/stop in progress

// ---- write gate (default OFF; enabling runs a pm write/readback self-test on our own marker) ----
BOOL jinsb_engine_write_gate_enabled(void);
NSDictionary *jinsb_engine_set_write_gate(BOOL enabled, NSString * _Nullable * _Nullable error);

// ---- processes ----
NSArray<NSDictionary *> * _Nullable jinsb_engine_process_list(NSString * _Nullable search,
                                                              NSString * _Nullable * _Nullable error);
NSDictionary * _Nullable jinsb_engine_attach(NSDictionary *arguments, NSString * _Nullable * _Nullable error);
// Find the running process named "Game" (exact name; case-insensitive fallback; newest pid when several) and attach
// to it through jinsb_engine_attach. Used by the Log tab's Start KRW button after a successful start. Returns the
// attach dictionary, or nil with *error (e.g. "process Game is not running") when Game is absent or attach fails.
// [fixes8] Bounded auto-attach: the process walk has an 8 s deadline (ANE is slow) and stops promptly when
// jinsb_engine_stop() sets the stop request, so Start KRW UI and Stop KRW are never blocked by auto-attach.
NSDictionary * _Nullable jinsb_engine_attach_game(NSString * _Nullable * _Nullable error);
NSDictionary *jinsb_engine_target_status(void);
pid_t jinsb_engine_attached_pid(void);

// ---- fast read-only helper for in-process consumers (ESP) ----
// Reads raw bytes from a process's user address space through the same page-table walk and carrier as
// read_memory, but with the target's pmap context cached between calls and without the hex/base64 result
// dictionary or the per-read log line. Caller supplies the buffer; pid <= 0 uses the attached target.
// Read-only: never writes. Thread-safe (serialized by the engine lock). Never call from a signal handler.
BOOL jinsb_engine_read_fast(pid_t pid, uint64_t address, void *output, size_t length,
                            NSString * _Nullable * _Nullable error);

// ---- memory of the attached / given process (pid <= 0 uses the attached target) ----
NSDictionary * _Nullable jinsb_engine_regions(pid_t pid, NSString * _Nullable * _Nullable error);
NSDictionary * _Nullable jinsb_engine_read_memory(uint64_t address, uint64_t length, pid_t pid,
                                                  NSString * _Nullable * _Nullable error);
NSDictionary * _Nullable jinsb_engine_get_value(uint64_t address, NSString *type, pid_t pid,
                                                NSString * _Nullable * _Nullable error);
NSDictionary * _Nullable jinsb_engine_set_value(uint64_t address, NSString *value, NSString *type, pid_t pid,
                                                NSString * _Nullable * _Nullable error);
NSDictionary * _Nullable jinsb_engine_write_memory(uint64_t address, NSData *data, pid_t pid,
                                                   NSString * _Nullable * _Nullable error);

// ---- scanner (H5GG searchNumber semantics: first scan / next scan, I8..F64, exact or lo~hi range) ----
NSDictionary * _Nullable jinsb_engine_scan_number(NSString *value, NSString *type, NSString * _Nullable start,
                                                  NSString * _Nullable end, uint64_t maxBytes,
                                                  NSString * _Nullable mode,
                                                  NSString * _Nullable * _Nullable error);
NSDictionary *jinsb_engine_get_results(NSInteger count, NSInteger offset);
NSDictionary *jinsb_engine_clear_results(void);

// ---- simple carrier / page-walk / read / scan benchmark (read-only; defaults to jinsb's own pid) ----
NSDictionary * _Nullable jinsb_engine_benchmark(NSDictionary * _Nullable arguments,
                                                NSString * _Nullable * _Nullable error);

// ---- helpers shared with the MCP layer ----
BOOL jinsb_parse_address(NSString * _Nullable text, uint64_t *address);
NSDictionary *jinsb_engine_last_error_dict(NSString *message);

NS_ASSUME_NONNULL_END
