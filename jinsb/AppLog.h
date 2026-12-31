// AppLog.h - app log levels, batching and flush helpers (implemented in ViewController.m).
//
// The log is kept in memory (Log tab / MCP get_logs) immediately, and written to Documents/jinsb_log.txt on a
// background batch (every ~0.35 s) so hot paths never block on the file. Crash-safe lines ([INJ] / === / [HOOK]
// / [K] / kernel warnings) are still written and fsynced immediately. Levels: 0 = quiet (critical lines only),
// 1 = normal (default; no per-read / per-MCP-call lines), 2 = debug (verbose lines re-enabled).
#import <Foundation/Foundation.h>

extern NSString *const AppLogDidChange;

int app_log_level(void);
void app_log_set_level(int level);          // 0 quiet, 1 normal, 2 debug (stored in NSUserDefaults "log.level")
unsigned long app_log_dropped(void);        // lines dropped by level or buffer limits
void app_log_flush(void);                   // flush the pending batch now (termination paths)
unsigned long app_log_pending_bytes(void);
