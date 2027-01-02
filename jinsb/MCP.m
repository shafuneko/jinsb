// MCP.m - see MCP.h.
//
// LAN MCP server for jinsb: POSIX sockets, one detached pthread per connection, Streamable HTTP JSON-RPC 2.0.
// The HTTP/JSON-RPC shell and tool-result conventions follow krw-engine-v2 v3-clean engine/mcp_server.m
// (GPL-3.0), extended with jinsb's tweak/app tools, the persistent KRW memory engine (MemoryEngine.h), the
// SpringBoard HUD overlay API (OverlayHUD.h) and screenshots via jinsb's Bridge (rl_screenshot).
#import "MCP.h"
#import "AppInject.h"
#import "Bridge.h"
#import "Inject.h"
#import "Kernel.h"
#import "KeepRunning.h"
#import "LastCall.h"
#import "MemoryEngine.h"
#import "OverlayHUD.h"
#import "EspDemo.h"
#import "TouchGuard.h"
#import "TouchInject.h"
#import "TapSpam.h"
#import "Prefs.h"
#import "Sources.h"
#import "Script.h"
#import "AppLog.h"
#import <JavaScriptCore/JavaScriptCore.h>
#import <UIKit/UIKit.h>
#import <arpa/inet.h>
#import <errno.h>
#import <ifaddrs.h>
#import <math.h>
#import <net/if.h>
#import <netinet/in.h>
#import <pthread.h>
#import <stdatomic.h>
#import <stdlib.h>
#import <string.h>
#import <sys/socket.h>
#import <sys/sysctl.h>
#import <sys/time.h>
#import <time.h>
#import <unistd.h>

extern void app_log(const char *line);
extern NSString *app_log_text(void);
extern int jinsb_inject_now(void);
extern void respring_present(UIViewController *host);
extern int g_inj_ready;
extern int g_inj_local;
extern int g_rl_ready;
extern int g_rl_keepalive;
extern NSString *rl_NSStringFromClass(Class cls);

static const size_t kMCPMaxHeaderBytes = 64 * 1024;
static const size_t kMCPMaxBodyBytes = 8 * 1024 * 1024;
static const NSUInteger kMCPMaxReadLength = 65536;
static const int kMCPMaxClients = 16;
static _Atomic int gMCPClients;
static _Atomic int gMCPEvalRunning;
static _Atomic unsigned long gMCPToolCalls, gMCPToolErrors;
static double gMCPLastErrorLogAt;
static unsigned long gMCPErrorLogSuppressed;

#pragma mark - Small helpers

static NSString *MCPJSONString(id object) {
    if (!object) return nil;
    if (![NSJSONSerialization isValidJSONObject:object]) return nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:object options:0 error:NULL];
    if (!data) return nil;
    return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
}

static NSString *MCPStringArg(NSDictionary *arguments, NSString *key) {
    id value = arguments[key];
    if ([value isKindOfClass:NSString.class]) return value;
    if ([value isKindOfClass:NSNumber.class]) return [value stringValue];
    return nil;
}

static NSString *MCPStringArgAny(NSDictionary *arguments, NSArray<NSString *> *keys) {
    for (NSString *key in keys) {
        NSString *v = MCPStringArg(arguments, key);
        if (v.length) return v;
    }
    return nil;
}

static BOOL MCPHasArg(NSDictionary *arguments, NSString *key) {
    id value = arguments[key];
    return value != nil && ![value isKindOfClass:NSNull.class];
}

static NSInteger MCPIntegerArg(NSDictionary *arguments, NSString *key, NSInteger fallback) {
    id value = arguments[key];
    if ([value isKindOfClass:NSNumber.class]) return [value integerValue];
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if ([t hasPrefix:@"0x"] || [t hasPrefix:@"0X"]) return (NSInteger)strtoull(t.UTF8String, NULL, 0);
        return (NSInteger)[t integerValue];
    }
    return fallback;
}

static uint64_t MCPUInt64Arg(NSDictionary *arguments, NSString *key, uint64_t fallback) {
    id value = arguments[key];
    if ([value isKindOfClass:NSNumber.class]) return [value unsignedLongLongValue];
    if ([value isKindOfClass:NSString.class]) {
        uint64_t parsed = 0;
        if (jinsb_parse_address((NSString *)value, &parsed)) return parsed;
        return fallback;
    }
    return fallback;
}

static BOOL MCPBoolArg(NSDictionary *arguments, NSString *key, BOOL fallback) {
    id value = arguments[key];
    if ([value isKindOfClass:NSNumber.class]) return [value boolValue];
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value lowercaseString];
        if ([t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"] || [t isEqualToString:@"1"]) return YES;
        if ([t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"] || [t isEqualToString:@"0"]) return NO;
    }
    return fallback;
}

static double MCPDoubleArg(NSDictionary *arguments, NSString *key, double fallback, BOOL *present) {
    id value = arguments[key];
    if (present) *present = NO;
    if ([value isKindOfClass:NSNumber.class]) { if (present) *present = YES; return [value doubleValue]; }
    if ([value isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)value stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (!t.length) return fallback;
        char *end = NULL;
        double d = strtod(t.UTF8String, &end);
        if (end && *end == '\0') { if (present) *present = YES; return d; }
    }
    return fallback;
}

static BOOL MCPParseAddressArg(NSDictionary *arguments, NSArray<NSString *> *keys, uint64_t *address) {
    for (NSString *key in keys) {
        id raw = arguments[key];
        if ([raw isKindOfClass:NSNumber.class]) { *address = [raw unsignedLongLongValue]; return YES; }
        if ([raw isKindOfClass:NSString.class] && jinsb_parse_address(raw, address)) return YES;
    }
    return NO;
}

static NSString *MCPNormalizeColor(id raw) {
    if ([raw isKindOfClass:NSNumber.class]) {
        uint64_t v = [raw unsignedLongLongValue];
        if (v <= 0xFFFFFFULL) return [NSString stringWithFormat:@"#%06llX", (unsigned long long)v];
        return [NSString stringWithFormat:@"#%08llX", (unsigned long long)(v & 0xFFFFFFFFULL)];
    }
    if (![raw isKindOfClass:NSString.class]) return nil;
    NSString *t = [(NSString *)raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([t hasPrefix:@"#"]) t = [t substringFromIndex:1];
    else if ([t hasPrefix:@"0x"] || [t hasPrefix:@"0X"]) t = [t substringFromIndex:2];
    if (t.length != 6 && t.length != 8) return nil;
    NSCharacterSet *notHex = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789abcdefABCDEF"] invertedSet];
    if ([t rangeOfCharacterFromSet:notHex].location != NSNotFound) return nil;
    return [@"#" stringByAppendingString:t.uppercaseString];
}

static NSData *MCPParseHexData(NSString *text) {
    if (![text isKindOfClass:NSString.class]) return nil;
    NSString *t = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([t hasPrefix:@"0x"] || [t hasPrefix:@"0X"]) t = [t substringFromIndex:2];
    NSMutableString *clean = [NSMutableString stringWithCapacity:t.length];
    for (NSUInteger i = 0; i < t.length; i++) {
        unichar c = [t characterAtIndex:i];
        if (c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == ':' || c == ',' || c == '_' || c == '-') continue;
        [clean appendFormat:@"%C", c];
    }
    if (clean.length == 0 || (clean.length % 2) != 0 || clean.length > 2 * 1024 * 1024) return nil;
    NSCharacterSet *notHex = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789abcdefABCDEF"] invertedSet];
    if ([clean rangeOfCharacterFromSet:notHex].location != NSNotFound) return nil;
    NSMutableData *data = [NSMutableData dataWithCapacity:clean.length / 2];
    for (NSUInteger i = 0; i < clean.length; i += 2) {
        unsigned int byte = 0;
        NSScanner *scanner = [NSScanner scannerWithString:[clean substringWithRange:NSMakeRange(i, 2)]];
        if (![scanner scanHexInt:&byte]) return nil;
        uint8_t b = (uint8_t)byte;
        [data appendBytes:&b length:1];
    }
    return data;
}

static NSString *MCPDocsPath(NSString *name) {
    NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    return [docs stringByAppendingPathComponent:name];
}

static double MCPNowMs(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1e6;
}

#pragma mark - Tool result helpers

static NSDictionary *MCPErrorDict(NSString *message) {
    return @{@"ok": @NO, @"error": message ?: @"error"};
}

static NSDictionary *MCPResult(id payload, BOOL isError) {
    if (!payload) payload = @{@"ok": @NO, @"error": @"no result"};
    if (![NSJSONSerialization isValidJSONObject:payload]) {
        payload = @{@"ok": @NO, @"error": @"internal: response is not JSON"};
        isError = YES;
    }
    NSString *text = MCPJSONString(payload) ?: @"{}";
    NSDictionary *structured = [payload isKindOfClass:NSDictionary.class] ? payload : @{@"result": payload};
    return @{
        @"content": @[@{@"type": @"text", @"text": text}],
        @"structuredContent": structured,
        @"isError": @(isError),
    };
}

// Runs block on the tweak queue (where Bridge/RLTweak calls belong) and waits for its result.
static NSDictionary *MCPOnTweakQueue(NSDictionary *(^block)(void), NSTimeInterval timeout) {
    if (!g_rl_ready) return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    if (!block) return MCPErrorDict(@"internal: no block");
    if (rl_on_tweak_thread()) {
        @try { return block() ?: @{@"ok": @YES}; }
        @catch (id e) { return MCPErrorDict([NSString stringWithFormat:@"exception: %@", e]); }
    }
    __block NSDictionary *result = nil;
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    dispatch_async(rl_tweak_queue(), ^{
        @try { result = block(); }
        @catch (id e) { result = MCPErrorDict([NSString stringWithFormat:@"exception: %@", e]); }
        dispatch_semaphore_signal(sem);
    });
    if (dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeout * NSEC_PER_SEC))) != 0) {
        return MCPErrorDict([NSString stringWithFormat:@"timeout waiting for the tweak queue (%.0f s)", timeout]);
    }
    return result ?: @{@"ok": @YES};
}

#pragma mark - Screenshot helpers

static NSLock *MCPScreenshotLock(void) {
    static NSLock *lock;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ lock = [NSLock new]; lock.name = @"jinsb.mcp.screenshot"; });
    return lock;
}

static NSData *MCPCaptureScreenPNG(int mode, int index, NSString *display, int width, int height, NSString **error) {
    if (error) *error = nil;
    NSString *path = MCPDocsPath(@"mcp_screenshot.png");
    NSLock *lock = MCPScreenshotLock();
    [lock lock];
    NSData *png = nil;
    @try {
        __block int rc = -1;
        NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
            [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
            if (mode == 2 && display.length && width > 0 && height > 0) rc = rl_screenshot_display(display, width, height, path);
            else if (mode == 1) rc = rl_screenshot_screen(index, path);
            else rc = rl_screenshot(path);
            return @{@"ok": @(rc == 0)};
        }, 20.0);
        if (![r[@"ok"] boolValue]) {
            if (error) *error = r[@"error"] ?: @"screenshot failed (SpringBoard call channel unavailable?)";
            return nil;
        }
        png = [NSData dataWithContentsOfFile:path];
        if (!png.length) {
            if (error) *error = @"screenshot file was not written";
            return nil;
        }
    } @finally {
        [lock unlock];
    }
    return png;
}

static NSArray<NSNumber *> *MCPPNGDimensions(NSData *png) {
    if (png.length < 24) return @[@0, @0];
    const uint8_t *b = png.bytes;
    if (b[0] != 0x89 || b[1] != 0x50 || b[2] != 0x4e || b[3] != 0x47) return @[@0, @0];
    uint32_t w = ((uint32_t)b[16] << 24) | ((uint32_t)b[17] << 16) | ((uint32_t)b[18] << 8) | b[19];
    uint32_t h = ((uint32_t)b[20] << 24) | ((uint32_t)b[21] << 16) | ((uint32_t)b[22] << 8) | b[23];
    return @[@(w), @(h)];
}

#pragma mark - Tool implementations: basic

static NSDictionary *MCPToolGetLogs(NSDictionary *arguments, BOOL *isError) {
    NSInteger tail = MCPIntegerArg(arguments, @"tail", 0);
    if (tail <= 0) tail = MCPIntegerArg(arguments, @"count", 0);
    if (tail <= 0) tail = MCPIntegerArg(arguments, @"limit", 0);
    if (tail <= 0) tail = MCPIntegerArg(arguments, @"lines", 0);
    if (tail <= 0) tail = 200;
    if (tail > 2000) tail = 2000;
    NSString *file = MCPStringArg(arguments, @"file");
    NSString *source = @"memory";
    NSString *text = nil;
    if (file.length) {
        NSString *name = file;
        if ([name isEqualToString:@"current"]) name = @"jinsb_log.txt";
        else if ([name isEqualToString:@"old"] || [name isEqualToString:@"previous"]) name = @"jinsb_log_old.txt";
        if ([name containsString:@"/"] || [name containsString:@"\\"] || [name hasPrefix:@"."] || name.length > 80) {
            *isError = YES;
            return MCPErrorDict(@"file must be a plain file name in Documents (jinsb_log.txt, jinsb_log_old.txt, ...)");
        }
        NSString *path = MCPDocsPath(name);
        NSError *readError = nil;
        text = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:&readError];
        if (!text) {
            *isError = YES;
            return MCPErrorDict([NSString stringWithFormat:@"cannot read %@: %@", name, readError.localizedDescription ?: @"missing"]);
        }
        source = path;
    } else {
        text = app_log_text() ?: @"";
    }
    NSArray<NSString *> *all = [text componentsSeparatedByString:@"\n"];
    NSMutableArray<NSString *> *lines = [NSMutableArray arrayWithArray:all];
    if (lines.count && [lines.lastObject length] == 0) [lines removeLastObject];
    NSUInteger total = lines.count;
    NSRange range = total > (NSUInteger)tail ? NSMakeRange(total - (NSUInteger)tail, (NSUInteger)tail) : NSMakeRange(0, total);
    NSArray<NSString *> *slice = [lines subarrayWithRange:range];
    return @{@"ok": @YES, @"lines": slice, @"count": @(slice.count), @"total": @(total), @"tail": @(tail), @"source": source,
             @"logLevel": @(app_log_level()), @"logDropped": @((double)app_log_dropped())};
}

static NSDictionary *MCPTweaksPayload(void) {
    NSMutableArray *tweaks = [NSMutableArray array];
    for (NSString *name in rl_tweak_names()) {
        [tweaks addObject:@{@"name": name, @"kind": @"compiled", @"enabled": @(rl_tweak_on(name) ? YES : NO), @"fits": @(rl_tweak_fits(name) ? YES : NO)}];
    }
    NSMutableArray *scripts = [NSMutableArray array];
    for (NSDictionary *p in sources_installed()) {
        if (![p isKindOfClass:NSDictionary.class]) continue;
        NSString *identifier = p[@"id"];
        if (![identifier isKindOfClass:NSString.class] || !identifier.length) continue;
        NSMutableDictionary *row = [NSMutableDictionary dictionary];
        row[@"id"] = identifier;
        row[@"name"] = p[@"name"] ?: identifier;
        row[@"kind"] = p[@"script"] ? @"script-source" : @"source";
        if (p[@"app"]) row[@"app"] = p[@"app"];
        row[@"enabled"] = @(rl_tweak_on(identifier) ? YES : NO);
        row[@"running"] = @(tweak_script_is_running(identifier) ? YES : NO);
        [scripts addObject:row];
    }
    return @{@"tweaks": tweaks, @"scripts": scripts};
}

static NSDictionary *MCPToolJinsbStatus(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    NSDictionary *info = NSBundle.mainBundle.infoDictionary ?: @{};
    char machine[64] = {0};
    size_t machineSize = sizeof machine - 1;
    sysctlbyname("hw.machine", machine, &machineSize, NULL, 0);
    UIDevice *dev = UIDevice.currentDevice;
    d[@"app"] = @{
        @"name": @"jinsb",
        @"bundle": NSBundle.mainBundle.bundleIdentifier ?: @"",
        @"version": info[@"CFBundleShortVersionString"] ?: @"",
        @"base": @"upstream jinsb 2.6.0 (388ee8c)",
        @"fork": @"fixes17 (KnivesESP v1.1.15)",
        @"build": info[@"CFBundleVersion"] ?: @"",
        @"pid": @(getpid()),
        @"device": @(machine),
        @"system": [NSString stringWithFormat:@"%@ %@", dev.systemName ?: @"iOS", dev.systemVersion ?: @""],
    };
    d[@"bootstrap"] = inj_status() ?: @{};
    NSMutableDictionary *bridge = [NSMutableDictionary dictionary];
    bridge[@"injected"] = @(g_inj_ready != 0);
    bridge[@"ready"] = @(g_rl_ready != 0);
    bridge[@"keepalive"] = @(g_rl_keepalive != 0);
    bridge[@"local"] = @(g_inj_local != 0);
    if (g_rl_ready) bridge[@"hooks"] = rl_hook_stats() ?: @"";
    d[@"bridge"] = bridge;
    d[@"tweaks"] = MCPTweaksPayload();
    d[@"engine"] = jinsb_engine_status();
    if (g_rl_ready) {
        NSDictionary *combined = MCPOnTweakQueue(^NSDictionary *{
            return @{@"overlay": overlay_hud_status() ?: @{}, @"esp_demo": esp_demo_status() ?: @{},
                     @"touchguard": touchguard_status() ?: @{}, @"touch_inject": touchinject_status() ?: @{},
                     @"tapspam": tapspam_status() ?: @{}};
        }, 2.0);
        d[@"overlay"] = combined[@"overlay"] ?: @{@"ok": @NO, @"error": @"overlay status unavailable"};
        d[@"esp_demo"] = combined[@"esp_demo"] ?: @{@"ok": @NO, @"error": @"esp_demo status unavailable"};
        d[@"touchguard"] = combined[@"touchguard"] ?: @{@"ok": @NO, @"error": @"touchguard status unavailable"};
        d[@"touch_inject"] = combined[@"touch_inject"] ?: @{@"ok": @NO, @"error": @"touch_inject status unavailable"};
        d[@"tapspam"] = combined[@"tapspam"] ?: @{@"ok": @NO, @"error": @"tapspam status unavailable"};
    } else {
        d[@"overlay"] = @{@"ok": @YES, @"injected": @NO, @"shown": @NO, @"note": @"not injected"};
        d[@"esp_demo"] = @{@"ok": @YES, @"injected": @NO, @"running": @NO, @"note": @"not injected"};
        d[@"touchguard"] = @{@"ok": @YES, @"injected": @NO, @"installed": @(rl_tweak_on(@"TouchGuard") ? YES : NO), @"note": @"not injected"};
        d[@"touch_inject"] = @{@"ok": @YES, @"injected": @NO, @"installed": @(rl_tweak_on(@"TouchInject") ? YES : NO), @"note": @"not injected"};
        d[@"tapspam"] = @{@"ok": @YES, @"injected": @NO, @"installed": @(rl_tweak_on(@"TapSpam") ? YES : NO), @"note": @"not injected"};
    }
    JinsbMCP *server = [JinsbMCP shared];
    d[@"mcp"] = @{
        @"running": @(server.running ? YES : NO),
        @"port": @(server.port),
        @"url": server.primaryURL ?: @"",
        @"urls": server.urls ?: @[],
        @"screenshotUrl": server.screenshotURL ?: @"",
        @"toolCalls": @((double)atomic_load(&gMCPToolCalls)),
        @"toolErrors": @((double)atomic_load(&gMCPToolErrors)),
    };
    d[@"memory"] = @{@"footprint_mb": @(jinsb_phys_footprint_mb()), @"eval_busy": @(atomic_load(&gMCPEvalRunning)), @"clients": @(atomic_load(&gMCPClients))};
    d[@"log"] = @{@"level": @(app_log_level()), @"name": (app_log_level() == 0 ? @"quiet" : (app_log_level() == 1 ? @"info" : @"debug")),
                  @"dropped": @((double)app_log_dropped()), @"pending_bytes": @((double)app_log_pending_bytes())};
    return d;
}

static NSDictionary *MCPToolListTweaks(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    (void)isError;
    NSDictionary *p = MCPTweaksPayload();
    NSMutableDictionary *d = [p mutableCopy];
    d[@"ok"] = @YES;
    d[@"count"] = @([(NSArray *)p[@"tweaks"] count] + [(NSArray *)p[@"scripts"] count]);
    return d;
}

static NSDictionary *MCPToolSetTweak(NSDictionary *arguments, BOOL *isError) {
    NSString *name = MCPStringArg(arguments, @"name");
    if (!name.length) { *isError = YES; return MCPErrorDict(@"name is required"); }
    if (!MCPHasArg(arguments, @"enabled")) { *isError = YES; return MCPErrorDict(@"enabled (true/false) is required"); }
    BOOL enabled = MCPBoolArg(arguments, @"enabled", NO);
    BOOL compiled = [rl_tweak_names() containsObject:name];
    NSDictionary *package = sources_installed_package(name);
    if (!compiled && !package) {
        *isError = YES;
        return MCPErrorDict([NSString stringWithFormat:@"unknown tweak: %@ (see list_tweaks)", name]);
    }
    rl_tweak_set(name, enabled);
    NSString *note = nil;
    if (package) {
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ tweak_script_set_active(name, enabled); });
        note = @"script tweak switch applied (running scripts update immediately)";
    } else {
        note = @"saved; compiled tweak constructors run at Inject, so close/reopen jinsb and tap Inject (or run_action inject) to apply";
    }
    rl_log(@"[mcp] set_tweak %@ = %@", name, enabled ? @"on" : @"off");
    return @{@"ok": @YES, @"name": name, @"enabled": @(enabled ? YES : NO), @"kind": package ? @"script" : @"compiled", @"note": note};
}

static NSDictionary *MCPToolListApps(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSArray<TargetApp *> *apps = app_list();
    NSMutableArray *rows = [NSMutableArray array];
    for (TargetApp *a in apps) {
        [rows addObject:@{@"bundle": a.bundle ?: @"", @"name": a.name ?: @"", @"executable": a.executable ?: @""}];
    }
    return @{@"ok": @YES, @"apps": rows, @"count": @(rows.count)};
}

static NSDictionary *MCPToolInjectApp(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *bundle = MCPStringArgAny(arguments, @[@"bundle", @"bundle_id", @"bundleId", @"app"]);
    if (!bundle.length) { *isError = YES; return MCPErrorDict(@"bundle is required"); }
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    __block NSString *failure = nil;
    __block BOOL finished = NO;
    app_inject(bundle, ^(NSString *error) {
        failure = error;
        finished = YES;
        dispatch_semaphore_signal(sem);
    });
    if (dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, 100 * NSEC_PER_SEC)) != 0) {
        return @{@"ok": @NO, @"bundle": bundle, @"error": @"inject_app is still running in the background; check get_logs", @"finished": @(finished), @"running": @(app_is_running_tweaks(bundle) ? YES : NO)};
    }
    BOOL running = app_is_running_tweaks(bundle);
    if (failure) {
        *isError = YES;
        return @{@"ok": @NO, @"bundle": bundle, @"error": failure, @"running": @(running)};
    }
    return @{@"ok": @YES, @"bundle": bundle, @"running": @(running), @"note": @"tweaks run in the app until it is closed"};
}

static NSDictionary *MCPViewsAction(NSDictionary *arguments, BOOL *isError) {
    NSString *cls = MCPStringArgAny(arguments, @[@"class", @"className", @"name"]);
    if (!cls.length) { *isError = YES; return MCPErrorDict(@"args.class is required"); }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        NSArray *views = rl_find_views(cls.UTF8String);
        NSMutableArray *rows = [NSMutableArray array];
        NSUInteger n = 0;
        for (id o in views) {
            if (n++ >= 32) break;
            @try {
                UIView *v = (UIView *)o;
                CGRect f = v.frame;
                CGRect wf = [v convertRect:v.bounds toView:nil];
                [rows addObject:@{
                    @"class": rl_NSStringFromClass([v class]) ?: cls,
                    @"frame": [NSString stringWithFormat:@"{{%.1f,%.1f},{%.1f,%.1f}}", f.origin.x, f.origin.y, f.size.width, f.size.height],
                    @"windowFrame": [NSString stringWithFormat:@"{{%.1f,%.1f},{%.1f,%.1f}}", wf.origin.x, wf.origin.y, wf.size.width, wf.size.height],
                    @"hidden": @((BOOL)v.hidden),
                    @"alpha": @((double)v.alpha),
                    @"inWindow": @(v.window != nil ? YES : NO),
                }];
            } @catch (id e) {
                [rows addObject:@{@"error": [NSString stringWithFormat:@"%@", e]}];
            }
        }
        return @{@"ok": @YES, @"class": cls, @"views": rows, @"count": @(rows.count), @"total": @(views.count)};
    }, 5.0);
    if (![r[@"ok"] boolValue]) { *isError = YES; return r; }
    return r;
}

static NSDictionary *MCPToolEspDemo(NSDictionary *arguments, BOOL *isError);
static NSDictionary *MCPToolMemBench(NSDictionary *arguments, BOOL *isError);

static void MCPAutoAttachGameIfStale(NSMutableDictionary *out) {
    NSDictionary *target = jinsb_engine_target_status();     // validates attached pid; clears stale
    if ([target[@"attached"] boolValue]) return;
    NSString *attachError = nil;
    NSDictionary *attached = jinsb_engine_attach_game(&attachError);
    if (attached) {
        out[@"attach"] = attached;
        out[@"autoAttached"] = @YES;
    } else {
        out[@"autoAttachError"] = attachError ?: @"Game process not running";
    }
}

static NSDictionary *MCPToolRunAction(NSDictionary *arguments, BOOL *isError) {
    NSString *action = [[MCPStringArg(arguments, @"action") ?: @"" lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSDictionary *args = [arguments[@"args"] isKindOfClass:NSDictionary.class] ? arguments[@"args"] : @{};
    if (!action.length) { *isError = YES; return MCPErrorDict(@"action is required (inject, respring, keepalive, stop_engine, run_exploit, views)"); }
    if ([action isEqualToString:@"inject"]) {
        if (!g_rl_ready) keep_injecting(YES);
        int rc = jinsb_inject_now();
        if (rc == 0) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ if (inj_target_alive()) keep_settled(); });
        BOOL ok = (rc == 0 || rc == 1);
        if (!ok) *isError = YES;
        return @{@"ok": @(ok), @"action": @"inject", @"result": rc == 0 ? @"injected" : rc == 1 ? @"already injected" : rc == -2 ? @"busy (another injection is in progress)" : @"failed",
                 @"bridgeReady": @(g_rl_ready != 0), @"bootstrap": inj_status() ?: @{}};
    }
    if ([action isEqualToString:@"respring"]) {
        keep_stopping();
        last_call_stop((int)g_inj_sbpid);
        dispatch_async(dispatch_get_main_queue(), ^{
            UIViewController *host = nil;
            for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
                if (![s isKindOfClass:UIWindowScene.class]) continue;
                for (UIWindow *w in ((UIWindowScene *)s).windows) {
                    if (w.isKeyWindow && w.rootViewController) { host = w.rootViewController; break; }
                }
                if (host) break;
            }
            if (!host) host = UIApplication.sharedApplication.keyWindow.rootViewController;
            if (host) respring_present(host);
            else app_log("[mcp] run_action respring: no host view controller");
        });
        return @{@"ok": @YES, @"action": @"respring", @"note": @"SpringBoard respring requested (the app's hooks leave until the next Inject)"};
    }
    if ([action isEqualToString:@"keepalive"]) {
        if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first"); }
        int rc = rl_keepalive();
        return @{@"ok": @(rc == 0), @"action": @"keepalive", @"held": @(rc == 0), @"keepalive": @(g_rl_keepalive != 0)};
    }
    if ([action isEqualToString:@"stop_engine"] || [action isEqualToString:@"stop_exploit"] || [action isEqualToString:@"stop_krw"] ||
        [action isEqualToString:@"stop"]) {
        int rc = jinsb_engine_stop();
        return @{@"ok": @(rc == 0), @"action": action, @"engine": jinsb_engine_status()};
    }
    if ([action isEqualToString:@"run_exploit"] || [action isEqualToString:@"start_engine"]) {
        NSString *error = nil;
        int rc = jinsb_engine_start(&error);
        if (rc != 0) {
            *isError = YES;
            return @{@"ok": @NO, @"action": action, @"error": error ?: @"run_exploit failed", @"engine": jinsb_engine_status()};
        }
        NSMutableDictionary *out = [@{@"ok": @YES, @"action": action} mutableCopy];
        MCPAutoAttachGameIfStale(out);
        out[@"engine"] = jinsb_engine_status();
        return out;
    }
    if ([action isEqualToString:@"attach_game"] || [action isEqualToString:@"reattach_game"] || [action isEqualToString:@"reattach"]) {
        NSString *attachError = nil;
        NSDictionary *attached = jinsb_engine_attach_game(&attachError);
        if (!attached) {
            *isError = YES;
            return @{@"ok": @NO, @"action": action, @"error": attachError ?: @"Game process not running", @"engine": jinsb_engine_status()};
        }
        return @{@"ok": @YES, @"action": action, @"attached": attached, @"engine": jinsb_engine_status()};
    }
    if ([action isEqualToString:@"views"] || [action isEqualToString:@"dump_views"]) {
        return MCPViewsAction(args, isError);
    }
    if ([action isEqualToString:@"screenshot"]) {
        NSString *error = nil;
        NSData *png = MCPCaptureScreenPNG(0, 0, nil, 0, 0, &error);
        if (!png) { *isError = YES; return MCPErrorDict(error ?: @"screenshot failed"); }
        return @{@"ok": @YES, @"action": @"screenshot", @"bytes": @(png.length), @"url": [JinsbMCP shared].screenshotURL ?: @""};
    }
    if ([action isEqualToString:@"esp_demo"] || [action isEqualToString:@"espdemo"]) {
        NSMutableDictionary *merged = [args mutableCopy] ?: [NSMutableDictionary dictionary];
        // allow `run_action {"action":"esp_demo","enabled":true,"mode":"canvas"}` as well as args:{...}
        for (NSString *key in @[@"enabled", @"mode", @"entities", @"fps", @"stats"]) {
            if (arguments[key] != nil && ![arguments[key] isKindOfClass:NSNull.class] && merged[key] == nil) merged[key] = arguments[key];
        }
        NSDictionary *r = MCPToolEspDemo(merged, isError);
        NSMutableDictionary *out = [r mutableCopy] ?: [NSMutableDictionary dictionary];
        out[@"action"] = @"esp_demo";
        return out;
    }
    if ([action isEqualToString:@"mem_bench"] || [action isEqualToString:@"bench"]) {
        NSMutableDictionary *merged = [args mutableCopy] ?: [NSMutableDictionary dictionary];
        for (NSString *key in @[@"pid", @"reads", @"count", @"pages", @"pageReads", @"scanBytes", @"maxBytes"]) {
            if (arguments[key] != nil && ![arguments[key] isKindOfClass:NSNull.class] && merged[key] == nil) merged[key] = arguments[key];
        }
        NSDictionary *r = MCPToolMemBench(merged, isError);
        NSMutableDictionary *out = [r mutableCopy] ?: [NSMutableDictionary dictionary];
        out[@"action"] = @"mem_bench";
        return out;
    }
    if ([action isEqualToString:@"loglevel"] || [action isEqualToString:@"log_level"]) {
        id raw = arguments[@"level"] ?: args[@"level"];
        int lvl = app_log_level();
        if ([raw isKindOfClass:NSNumber.class]) lvl = [raw intValue];
        else if ([raw isKindOfClass:NSString.class]) {
            NSString *l = [[(NSString *)raw lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
            if ([l isEqualToString:@"quiet"] || [l isEqualToString:@"warn"] || [l isEqualToString:@"off"] || [l isEqualToString:@"silent"]) lvl = 0;
            else if ([l isEqualToString:@"info"] || [l isEqualToString:@"normal"]) lvl = 1;
            else if ([l isEqualToString:@"debug"] || [l isEqualToString:@"verbose"]) lvl = 2;
            else lvl = [l intValue];
        }
        if (lvl < 0) lvl = 0;
        if (lvl > 2) lvl = 2;
        app_log_set_level(lvl);
        return @{@"ok": @YES, @"action": @"loglevel", @"level": @(lvl), @"name": (lvl == 0 ? @"quiet" : (lvl == 1 ? @"info" : @"debug")), @"dropped": @((double)app_log_dropped())};
    }
    *isError = YES;
    return MCPErrorDict([NSString stringWithFormat:@"unknown action: %@ (supported: inject, respring, keepalive, stop_engine, run_exploit, views, screenshot, esp_demo, loglevel, mem_bench)", action]);
}

static NSDictionary *MCPToolEvalJS(NSDictionary *arguments, BOOL *isError) {
    NSString *code = MCPStringArg(arguments, @"code");
    if (!code.length) code = MCPStringArg(arguments, @"script");
    if (!code.length) { *isError = YES; return MCPErrorDict(@"code is required"); }
    NSInteger timeoutMs = MCPIntegerArg(arguments, @"timeout_ms", 5000);
    if (timeoutMs <= 0) timeoutMs = 5000;
    if (timeoutMs < 50) timeoutMs = 50;
    if (timeoutMs > 60000) timeoutMs = 60000;
    // Bound the number of abandoned timed-out evaluations: a runaway JS loop cannot be killed, so each
    // one keeps its thread and context; refuse new evaluations while two are still running.
    if (atomic_fetch_add(&gMCPEvalRunning, 1) >= 2) {
        atomic_fetch_sub(&gMCPEvalRunning, 1);
        *isError = YES;
        return MCPErrorDict(@"eval_js busy: two earlier evaluations (probably timed out) are still running");
    }
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    __block NSDictionary *result = nil;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        @autoreleasepool {
            double t0 = CFAbsoluteTimeGetCurrent();
            NSMutableDictionary *r = [NSMutableDictionary dictionary];
            @try {
                JSContext *ctx = [[JSContext alloc] init];
                __block int logged = 0;
                ctx[@"__jinsb_log"] = ^(NSString *msg) {
                    if (logged++ < 200) app_log([[NSString stringWithFormat:@"[mcp][eval_js] %@", msg ?: @""] UTF8String]);
                };
                NSString *prelude = @"function log(){var a=[];for(var i=0;i<arguments.length;i++){var v=arguments[i];a.push(typeof v==='string'?v:(function(){try{return JSON.stringify(v)}catch(e){return String(v)}})());}__jinsb_log(a.join(' '));} var print=log; var console={log:log,warn:log,error:log,info:log,debug:log};";
                [ctx evaluateScript:prelude];
                ctx.exception = nil;
                JSValue *value = [ctx evaluateScript:code];
                if (ctx.exception) {
                    JSValue *ex = ctx.exception;
                    r[@"ok"] = @NO;
                    r[@"exception"] = ex ? [NSString stringWithFormat:@"%@", ex] : @"JavaScript exception";
                    @try {
                        if (ex.isObject) {
                            JSValue *stack = ex[@"stack"];
                            if (stack && !stack.isUndefined && stack.isString) r[@"stack"] = stack.toString;
                        }
                    } @catch (id e2) {}
                    r[@"timedOut"] = @NO;
                    r[@"elapsed_ms"] = @((CFAbsoluteTimeGetCurrent() - t0) * 1000.0);
                    ctx.exception = nil;
                } else {
                    NSString *type = @"undefined", *text = @"undefined";
                    id jsonValue = nil;
                    if (!value || value.isUndefined) {
                        type = @"undefined"; text = @"undefined";
                    } else if (value.isNull) {
                        type = @"null"; text = @"null"; jsonValue = [NSNull null];
                    } else if (value.isBoolean) {
                        type = @"boolean"; text = value.toBool ? @"true" : @"false"; jsonValue = @(value.toBool);
                    } else if (value.isNumber) {
                        type = @"number"; text = [value toString];
                        double d = value.toDouble;
                        if (isfinite(d)) jsonValue = @(d);
                    } else if (value.isString) {
                        type = @"string"; text = value.toString; jsonValue = text;
                    } else {
                        type = @"object";
                        @try {
                            JSValue *j = [ctx[@"JSON"] invokeMethod:@"stringify" withArguments:@[value]];
                            if (j && j.isString) {
                                text = j.toString;
                                NSData *jd = [text dataUsingEncoding:NSUTF8StringEncoding];
                                if (jd) {
                                    id parsed = [NSJSONSerialization JSONObjectWithData:jd options:NSJSONReadingFragmentsAllowed error:NULL];
                                    if (parsed) jsonValue = parsed;
                                }
                            } else {
                                text = [value toString] ?: @"undefined";
                            }
                        } @catch (id e2) {
                            text = [value toString] ?: @"undefined";
                        }
                    }
                    r[@"ok"] = @YES;
                    r[@"result"] = text ?: @"";
                    r[@"type"] = type;
                    r[@"timedOut"] = @NO;
                    r[@"elapsed_ms"] = @((CFAbsoluteTimeGetCurrent() - t0) * 1000.0);
                    if (jsonValue) r[@"value"] = jsonValue;
                }
            } @catch (id e) {
                r[@"ok"] = @NO;
                r[@"exception"] = [NSString stringWithFormat:@"%@", e];
                r[@"timedOut"] = @NO;
                r[@"elapsed_ms"] = @((CFAbsoluteTimeGetCurrent() - t0) * 1000.0);
            }
            result = [r copy];
        }
        dispatch_semaphore_signal(sem);
        atomic_fetch_sub(&gMCPEvalRunning, 1);
    });
    if (dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)timeoutMs * NSEC_PER_MSEC)) != 0) {
        *isError = YES;
        return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"eval_js timed out after %ld ms", (long)timeoutMs], @"timedOut": @YES};
    }
    NSDictionary *out = result ?: @{@"ok": @NO, @"error": @"eval_js produced no result"};
    if (![out[@"ok"] boolValue]) *isError = YES;
    return out;
}

#pragma mark - Tool implementations: memory engine

static NSDictionary *MCPToolRunExploit(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSString *error = nil;
    int rc = jinsb_engine_start(&error);
    NSMutableDictionary *d = [jinsb_engine_status() mutableCopy];
    d[@"ok"] = @(rc == 0);
    if (rc != 0) {
        *isError = YES;
        d[@"error"] = error ?: @"run_exploit failed";
    } else {
        MCPAutoAttachGameIfStale(d);
        NSDictionary *st = jinsb_engine_status();
        for (NSString *k in @[@"attachedPid", @"attachedName", @"target", @"attachedVerified", @"staleAttachCleared", @"staleReason", @"autoAttachDesired", @"lastError"]) {
            if (st[k] != nil) d[k] = st[k];
        }
    }
    return d;
}

static NSDictionary *MCPToolStopExploit(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    (void)isError;
    int rc = jinsb_engine_stop();
    NSMutableDictionary *d = [jinsb_engine_status() mutableCopy];
    d[@"ok"] = @(rc == 0);
    d[@"stopped"] = @YES;
    if (rc != 0) d[@"error"] = @"krw_deinit did not report success; check get_logs";
    return d;
}

static NSDictionary *MCPToolEngineStatus(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    (void)isError;
    return jinsb_engine_status();
}

static NSDictionary *MCPToolListProcesses(NSDictionary *arguments, BOOL *isError) {
    NSString *search = MCPStringArgAny(arguments, @[@"search", @"filter", @"query"]);
    NSString *error = nil;
    NSArray<NSDictionary *> *list = jinsb_engine_process_list(search, &error);
    if (!list) { *isError = YES; return MCPErrorDict(error ?: @"process listing failed"); }
    return @{@"ok": @YES, @"processes": list, @"count": @(list.count), @"source": @"allproc"};
}

static NSDictionary *MCPToolAttach(NSDictionary *arguments, BOOL *isError) {
    NSString *error = nil;
    id rawPid = arguments[@"pid"];
    BOOL hasPid = rawPid != nil && ![rawPid isKindOfClass:NSNull.class] &&
                  !([rawPid isKindOfClass:NSString.class] && ![(NSString *)rawPid length]);
    NSString *name = nil;
    for (NSString *key in @[@"name", @"process", @"app", @"bundle"]) {
        id v = arguments[key];
        if ([v isKindOfClass:NSString.class] && [(NSString *)v length]) { name = v; break; }
    }
    NSDictionary *r = nil;
    if (!hasPid && name.length && [name caseInsensitiveCompare:@"Game"] == NSOrderedSame) {
        // Always pick the current/newest Game process (case-insensitive, several pids -> newest), never a stale attach.
        r = jinsb_engine_attach_game(&error);
    } else {
        r = jinsb_engine_attach(arguments, &error);
    }
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"attach failed"); }
    return r;
}

static NSDictionary *MCPToolListRegions(NSDictionary *arguments, BOOL *isError) {
    pid_t pid = (pid_t)MCPIntegerArg(arguments, @"pid", 0);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_regions(pid, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"region listing failed"); }
    return r;
}

static NSDictionary *MCPToolReadMemory(NSDictionary *arguments, BOOL *isError) {
    uint64_t address = 0;
    if (!MCPParseAddressArg(arguments, @[@"addr", @"address"], &address)) { *isError = YES; return MCPErrorDict(@"addr must be a hex (0x...) or decimal address"); }
    NSInteger length = MCPIntegerArg(arguments, @"length", 0);
    if (length <= 0) length = MCPIntegerArg(arguments, @"size", 0);
    if (length <= 0) length = MCPIntegerArg(arguments, @"len", 0);
    if (length <= 0 || (NSUInteger)length > kMCPMaxReadLength) { *isError = YES; return MCPErrorDict(@"length must be 1..65536"); }
    pid_t pid = (pid_t)MCPIntegerArg(arguments, @"pid", 0);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_read_memory(address, (uint64_t)length, pid, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"memory read failed"); }
    return r;
}

static NSDictionary *MCPToolGetValue(NSDictionary *arguments, BOOL *isError) {
    uint64_t address = 0;
    if (!MCPParseAddressArg(arguments, @[@"addr", @"address"], &address)) { *isError = YES; return MCPErrorDict(@"addr must be a hex (0x...) or decimal address"); }
    NSString *type = MCPStringArg(arguments, @"type");
    if (!type.length) { *isError = YES; return MCPErrorDict(@"type is required (I8/U8/I16/U16/I32/U32/I64/U64/F32/F64)"); }
    pid_t pid = (pid_t)MCPIntegerArg(arguments, @"pid", 0);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_get_value(address, type, pid, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"get_value failed"); }
    return r;
}

static NSDictionary *MCPToolWriteGate(NSDictionary *arguments, BOOL *isError) {
    if (!MCPHasArg(arguments, @"enabled")) { *isError = YES; return MCPErrorDict(@"enabled (true/false) is required"); }
    BOOL enabled = MCPBoolArg(arguments, @"enabled", NO);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_set_write_gate(enabled, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"write_gate failed"); }
    return r;
}

static NSDictionary *MCPToolSetValue(NSDictionary *arguments, BOOL *isError) {
    uint64_t address = 0;
    if (!MCPParseAddressArg(arguments, @[@"addr", @"address"], &address)) { *isError = YES; return MCPErrorDict(@"addr must be a hex (0x...) or decimal address"); }
    NSString *type = MCPStringArg(arguments, @"type");
    if (!type.length) { *isError = YES; return MCPErrorDict(@"type is required (I8/U8/I16/U16/I32/U32/I64/U64/F32/F64)"); }
    id rawValue = arguments[@"value"];
    if (rawValue == nil || [rawValue isKindOfClass:NSNull.class]) { *isError = YES; return MCPErrorDict(@"value is required"); }
    NSString *valueText = nil;
    if ([rawValue isKindOfClass:NSString.class]) valueText = rawValue;
    else if ([rawValue isKindOfClass:NSNumber.class]) {
        NSString *upper = [type uppercaseString];
        if ([upper isEqualToString:@"U64"] || [upper isEqualToString:@"I64"]) {
            valueText = [NSString stringWithFormat:@"%lld", [rawValue longLongValue]];
        } else if ([upper isEqualToString:@"F32"] || [upper isEqualToString:@"F64"]) {
            valueText = [NSString stringWithFormat:@"%.17g", [rawValue doubleValue]];
        } else {
            valueText = [NSString stringWithFormat:@"%lld", [rawValue longLongValue]];
        }
    } else { *isError = YES; return MCPErrorDict(@"value must be a string or number"); }
    pid_t pid = (pid_t)MCPIntegerArg(arguments, @"pid", 0);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_set_value(address, valueText, type, pid, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"set_value failed"); }
    return r;
}

static NSDictionary *MCPToolWriteMemory(NSDictionary *arguments, BOOL *isError) {
    uint64_t address = 0;
    if (!MCPParseAddressArg(arguments, @[@"addr", @"address"], &address)) { *isError = YES; return MCPErrorDict(@"addr must be a hex (0x...) or decimal address"); }
    NSString *hex = MCPStringArg(arguments, @"hexdata") ?: MCPStringArg(arguments, @"hex");
    NSData *data = MCPParseHexData(hex);
    if (!data) { *isError = YES; return MCPErrorDict(@"hexdata must be an even number of hex digits (e.g. \"01 02 0a ff\")"); }
    pid_t pid = (pid_t)MCPIntegerArg(arguments, @"pid", 0);
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_write_memory(address, data, pid, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"write_memory failed"); }
    return r;
}

static NSString *MCPValueText(id raw) {
    if ([raw isKindOfClass:NSString.class]) return raw;
    if ([raw isKindOfClass:NSNumber.class]) {
        const char *t = [(NSNumber *)raw objCType];
        if (t && (t[0] == 'd' || t[0] == 'f')) return [NSString stringWithFormat:@"%.17g", [raw doubleValue]];
        return [NSString stringWithFormat:@"%lld", [raw longLongValue]];
    }
    return nil;
}

static NSDictionary *MCPToolScanNumber(NSDictionary *arguments, BOOL *isError) {
    NSString *value = MCPValueText(arguments[@"value"]);
    if (!value.length) { *isError = YES; return MCPErrorDict(@"value is required (exact number or range a~b)"); }
    NSString *type = MCPStringArg(arguments, @"type");
    if (!type.length) { *isError = YES; return MCPErrorDict(@"type is required (I8/U8/I16/U16/I32/U32/I64/U64/F32/F64)"); }
    NSString *start = MCPStringArg(arguments, @"start");
    NSString *end = MCPStringArg(arguments, @"end");
    uint64_t maxBytes = MCPUInt64Arg(arguments, @"maxBytes", 0);
    if (maxBytes == 0) maxBytes = MCPUInt64Arg(arguments, @"max_bytes", 0);
    NSString *mode = MCPStringArg(arguments, @"mode");
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_scan_number(value, type, start, end, maxBytes, mode, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"scan_number failed"); }
    return r;
}

static NSDictionary *MCPToolGetResults(NSDictionary *arguments, BOOL *isError) {
    (void)isError;
    NSInteger count = MCPIntegerArg(arguments, @"count", 0);
    if (count <= 0) count = MCPIntegerArg(arguments, @"limit", 0);
    if (count <= 0) count = 100;
    NSInteger offset = MCPIntegerArg(arguments, @"offset", 0);
    if (offset <= 0) offset = MCPIntegerArg(arguments, @"skip", 0);
    return jinsb_engine_get_results(count, offset);
}

static NSDictionary *MCPToolClearResults(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    (void)isError;
    return jinsb_engine_clear_results();
}

static NSDictionary *MCPToolMemBench(NSDictionary *arguments, BOOL *isError) {
    NSString *error = nil;
    NSDictionary *r = jinsb_engine_benchmark(arguments, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"memory benchmark failed"); }
    return r;
}

#pragma mark - Tool implementations: overlay / HUD

static NSDictionary *MCPHudCommandResult(NSString *name, int rc) {
    NSDictionary *counts = overlay_hud_stage_counts();
    if (rc < 0) {
        NSString *reason = overlay_hud_last_error();
        return @{@"ok": @NO, @"tool": name, @"error": reason.length ? reason : @"hud command failed", @"staged": counts ?: @{}};
    }
    if (rc == 0) {
        return @{@"ok": @NO, @"tool": name, @"error": [NSString stringWithFormat:@"%@ rejected by the HUD stage (invalid geometry/color/text or limit reached)", name], @"staged": counts ?: @{}};
    }
    return @{@"ok": @YES, @"tool": name, @"accepted": @YES, @"staged": counts ?: @{}};
}

static NSDictionary *MCPToolOverlayShow(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_show();
        if (rc != 0) {
            NSString *reason = overlay_hud_last_error();
            return @{@"ok": @NO, @"error": reason.length ? reason : @"overlay_show failed"};
        }
        return overlay_hud_status();
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolOverlayHide(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_hide();
        if (rc < 0) return @{@"ok": @NO, @"error": overlay_hud_last_error() ?: @"overlay_hide failed"};
        return @{@"ok": @YES, @"shown": @NO, @"staged": overlay_hud_stage_counts() ?: @{}, @"window": [NSNull null]};
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudClear(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_clear();
        if (rc < 0) return @{@"ok": @NO, @"error": overlay_hud_last_error() ?: @"hud_clear failed"};
        return @{@"ok": @YES, @"shown": @(overlay_hud_is_shown() ? YES : NO), @"staged": overlay_hud_stage_counts() ?: @{}};
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudRect(NSDictionary *arguments, BOOL *isError) {
    BOOL px = NO, py = NO, pw = NO, ph = NO, pt = NO;
    double x = MCPDoubleArg(arguments, @"x", 0, &px);
    double y = MCPDoubleArg(arguments, @"y", 0, &py);
    double w = MCPDoubleArg(arguments, @"w", 0, &pw);
    if (!pw) w = MCPDoubleArg(arguments, @"width", 0, &pw);
    double h = MCPDoubleArg(arguments, @"h", 0, &ph);
    if (!ph) h = MCPDoubleArg(arguments, @"height", 0, &ph);
    if (!px || !py || !pw || !ph) { *isError = YES; return MCPErrorDict(@"x, y, w, h (numbers) are required"); }
    double thickness = MCPDoubleArg(arguments, @"thickness", 1.5, &pt);
    BOOL fill = MCPBoolArg(arguments, @"fill", NO);
    if (MCPHasArg(arguments, @"filled")) fill = MCPBoolArg(arguments, @"filled", fill);
    id rawColor = MCPHasArg(arguments, @"color") ? arguments[@"color"] : nil;
    NSString *color = rawColor ? MCPNormalizeColor(rawColor) : @"#FFFFFF";
    if (!color) { *isError = YES; return MCPErrorDict(@"color must be #RRGGBB, #RRGGBBAA, 0xRRGGBB[AA] or an integer 0xRRGGBB[AA]"); }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_rect(x, y, w, h, color.UTF8String, thickness, pt ? 1 : 0, fill ? 1 : 0);
        return MCPHudCommandResult(@"hud_rect", rc);
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudLine(NSDictionary *arguments, BOOL *isError) {
    BOOL p1 = NO, p2 = NO, p3 = NO, p4 = NO, pt = NO;
    double x1 = MCPDoubleArg(arguments, @"x1", 0, &p1);
    double y1 = MCPDoubleArg(arguments, @"y1", 0, &p2);
    double x2 = MCPDoubleArg(arguments, @"x2", 0, &p3);
    double y2 = MCPDoubleArg(arguments, @"y2", 0, &p4);
    if (!p1 || !p2 || !p3 || !p4) { *isError = YES; return MCPErrorDict(@"x1, y1, x2, y2 (numbers) are required"); }
    double thickness = MCPDoubleArg(arguments, @"thickness", 1.5, &pt);
    id rawColor = MCPHasArg(arguments, @"color") ? arguments[@"color"] : nil;
    NSString *color = rawColor ? MCPNormalizeColor(rawColor) : @"#FFFFFF";
    if (!color) { *isError = YES; return MCPErrorDict(@"color must be #RRGGBB, #RRGGBBAA, 0xRRGGBB[AA] or an integer 0xRRGGBB[AA]"); }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_line(x1, y1, x2, y2, color.UTF8String, thickness, pt ? 1 : 0);
        return MCPHudCommandResult(@"hud_line", rc);
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudCircle(NSDictionary *arguments, BOOL *isError) {
    BOOL pcx = NO, pcy = NO, pr = NO, pt = NO;
    double cx = MCPDoubleArg(arguments, @"cx", 0, &pcx);
    if (!pcx) cx = MCPDoubleArg(arguments, @"x", 0, &pcx);
    double cy = MCPDoubleArg(arguments, @"cy", 0, &pcy);
    if (!pcy) cy = MCPDoubleArg(arguments, @"y", 0, &pcy);
    double radius = MCPDoubleArg(arguments, @"r", 0, &pr);
    if (!pr) radius = MCPDoubleArg(arguments, @"radius", 0, &pr);
    if (!pcx || !pcy || !pr) { *isError = YES; return MCPErrorDict(@"cx, cy, r (numbers) are required"); }
    double thickness = MCPDoubleArg(arguments, @"thickness", 1.5, &pt);
    BOOL fill = MCPBoolArg(arguments, @"fill", NO);
    if (MCPHasArg(arguments, @"filled")) fill = MCPBoolArg(arguments, @"filled", fill);
    id rawColor = MCPHasArg(arguments, @"color") ? arguments[@"color"] : nil;
    NSString *color = rawColor ? MCPNormalizeColor(rawColor) : @"#FFFFFF";
    if (!color) { *isError = YES; return MCPErrorDict(@"color must be #RRGGBB, #RRGGBBAA, 0xRRGGBB[AA] or an integer 0xRRGGBB[AA]"); }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_circle(cx, cy, radius, color.UTF8String, thickness, pt ? 1 : 0, fill ? 1 : 0);
        return MCPHudCommandResult(@"hud_circle", rc);
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudText(NSDictionary *arguments, BOOL *isError) {
    BOOL px = NO, py = NO, ps = NO;
    double x = MCPDoubleArg(arguments, @"x", 0, &px);
    double y = MCPDoubleArg(arguments, @"y", 0, &py);
    NSString *text = MCPStringArg(arguments, @"text");
    if (!px || !py || !text.length) { *isError = YES; return MCPErrorDict(@"x, y (numbers) and a non-empty text are required"); }
    double size = MCPDoubleArg(arguments, @"size", 12.0, &ps);
    if (size <= 0) size = 12.0;
    id rawColor = MCPHasArg(arguments, @"color") ? arguments[@"color"] : nil;
    NSString *color = rawColor ? MCPNormalizeColor(rawColor) : @"#FFFFFF";
    if (!color) { *isError = YES; return MCPErrorDict(@"color must be #RRGGBB, #RRGGBBAA, 0xRRGGBB[AA] or an integer 0xRRGGBB[AA]"); }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        int rc = overlay_hud_text(x, y, text.UTF8String, color.UTF8String, size, ps ? 1 : 0);
        return MCPHudCommandResult(@"hud_text", rc);
    }, 10.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudCommit(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        double t0 = MCPNowMs();
        int rc = overlay_hud_commit();
        double ms = MCPNowMs() - t0;
        if (rc < 0) {
            NSString *reason = overlay_hud_last_error();
            return @{@"ok": @NO, @"error": reason.length ? reason : @"hud_commit failed", @"staged": overlay_hud_stage_counts() ?: @{}, @"elapsed_ms": @(ms)};
        }
        NSDictionary *staged = overlay_hud_stage_counts() ?: @{};
        return @{@"ok": @YES, @"drawn": @(rc), @"staged": staged, @"shown": @(overlay_hud_is_shown() ? YES : NO), @"elapsed_ms": @(ms)};
    }, 15.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolHudStatus(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        NSMutableDictionary *d = [overlay_hud_status() mutableCopy];
        d[@"ok"] = @YES;
        d[@"esp_demo"] = esp_demo_status() ?: @{};
        return d;
    }, 5.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolScreenshot(NSDictionary *arguments, BOOL *isError) {
    int mode = 0;
    int index = 0;
    NSString *display = MCPStringArg(arguments, @"display");
    if (display.length) mode = 2;
    else if (MCPHasArg(arguments, @"screen") || MCPHasArg(arguments, @"index")) {
        mode = 1;
        index = (int)MCPIntegerArg(arguments, @"screen", MCPIntegerArg(arguments, @"index", 0));
        if (index <= 0) mode = 0;
    }
    int width = (int)MCPIntegerArg(arguments, @"width", 0);
    int height = (int)MCPIntegerArg(arguments, @"height", 0);
    if (mode == 2 && (width <= 0 || height <= 0)) {
        *isError = YES;
        return MCPErrorDict(@"display capture requires width and height (pixels), e.g. display=Main width=1206 height=2622");
    }
    BOOL inlinePng = MCPBoolArg(arguments, @"inline", YES);
    if (MCPHasArg(arguments, @"base64")) inlinePng = MCPBoolArg(arguments, @"base64", inlinePng);
    NSString *error = nil;
    NSData *png = MCPCaptureScreenPNG(mode, index, display, width, height, &error);
    if (!png) { *isError = YES; return MCPErrorDict(error ?: @"screenshot failed"); }
    NSArray<NSNumber *> *dims = MCPPNGDimensions(png);
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"mime"] = @"image/png";
    d[@"path"] = MCPDocsPath(@"mcp_screenshot.png");
    d[@"bytes"] = @(png.length);
    d[@"width"] = dims[0];
    d[@"height"] = dims[1];
    d[@"url"] = [JinsbMCP shared].screenshotURL ?: @"";
    d[@"source"] = mode == 2 ? @"display" : mode == 1 ? @"screen" : @"main";
    if (inlinePng) {
        if (png.length <= 8 * 1024 * 1024) d[@"base64"] = [png base64EncodedStringWithOptions:0] ?: @"";
        else d[@"base64Omitted"] = @"PNG is larger than 8 MiB; fetch the url or set inline=false";
    }
    return d;
}

// ---- EspDemo (dummy-data ESP overlay: modes canvas / layers / image / scene, FPS measurement) ----
static NSDictionary *MCPToolEspDemo(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) {
        BOOL enabled = MCPBoolArg(arguments, @"enabled", NO);
        if (!enabled) return @{@"ok": @YES, @"running": @NO, @"injected": @NO, @"note": @"not injected; nothing to stop"};
        *isError = YES;
        return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})");
    }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        return esp_demo_handle(arguments ?: @{}) ?: MCPErrorDict(@"esp_demo returned no result");
    }, 15.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolEspDemoStatus(NSDictionary *arguments, BOOL *isError) {
    (void)arguments;
    if (!g_rl_ready) {
        return @{@"ok": @YES, @"injected": @NO, @"running": @NO, @"mode": @"",
        @"modes": @[@"canvas", @"layers", @"image", @"scene"], @"sceneImplemented": @NO, @"note": @"not injected"};
    }
    NSDictionary *r = MCPOnTweakQueue(^NSDictionary *{
        NSMutableDictionary *d = [esp_demo_status() mutableCopy];
        d[@"ok"] = @YES;
        return d;
    }, 5.0);
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

// ---- persistent script engine (load/eval/status/stop scripts with mem + overlay APIs; the ESP is a script) ----
static NSDictionary *MCPToolScriptLoad(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *error = nil;
    NSDictionary *r = script_control_load(arguments ?: @{}, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"script_load failed"); }
    if (![r[@"ok"] boolValue]) *isError = YES;
    app_log([[NSString stringWithFormat:@"[mcp] script_load %@ -> %@ (%@)", r[@"id"] ?: @"?", [r[@"ok"] boolValue] ? @"ok" : @"error", error ?: @""] UTF8String]);
    return r;
}

static NSDictionary *MCPToolScriptEval(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *error = nil;
    NSDictionary *r = script_control_eval(arguments ?: @{}, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"script_eval failed"); }
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

static NSDictionary *MCPToolScriptStatus(NSDictionary *arguments, BOOL *isError) {
    (void)isError;
    return script_control_status(arguments ?: @{}) ?: MCPErrorDict(@"script_status failed");
}

static NSDictionary *MCPToolScriptStop(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *error = nil;
    NSDictionary *r = script_control_stop(arguments ?: @{}, &error);
    if (!r) { *isError = YES; return MCPErrorDict(error ?: @"script_stop failed"); }
    if (![r[@"ok"] boolValue]) *isError = YES;
    return r;
}

// ---- TouchGuard (compiled tweak "TouchGuard" / タッチバグ遮断: ghost-touch blocker) ----
static NSDictionary *MCPToolTouchGuard(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *action = [[MCPStringArg(arguments, @"action") ?: @"status" lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    double x = MCPDoubleArg(arguments, @"x", 0, NULL), y = MCPDoubleArg(arguments, @"y", 0, NULL), r = MCPDoubleArg(arguments, @"r", 24, NULL);
    NSInteger index = MCPIntegerArg(arguments, @"index", -1);
    NSDictionary *result = MCPOnTweakQueue(^NSDictionary *{
        NSString *err = nil;
        NSMutableDictionary *out = nil;
        @try {
            if ([action isEqualToString:@"status"]) {
                return touchguard_status();
            } else if ([action isEqualToString:@"refresh"]) {
                touchguard_refresh();
                return touchguard_status();
            } else if ([action isEqualToString:@"start"] || [action isEqualToString:@"start_recording"] || [action isEqualToString:@"record_start"]) {
                BOOL ok = touchguard_start_recording(&err);
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"started"] = @(ok);
                if (!ok) { out[@"ok"] = @NO; out[@"error"] = err ?: @"recording could not start"; }
                return out;
            } else if ([action isEqualToString:@"stop"] || [action isEqualToString:@"stop_recording"] || [action isEqualToString:@"record_stop"]) {
                NSDictionary *stop = touchguard_stop_recording(YES);
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"stop"] = stop ?: @{};
                if (![stop[@"ok"] boolValue]) out[@"ok"] = @NO;
                return out;
            } else if ([action isEqualToString:@"set_enabled"] || [action isEqualToString:@"enable"]) {
                prefs_set(@"TouchGuard", @"enabled", @(MCPBoolArg(arguments, @"enabled", NO)));
                touchguard_refresh();
                return touchguard_status();
            } else if ([action isEqualToString:@"set_debug"] || [action isEqualToString:@"debug"]) {
                prefs_set(@"TouchGuard", @"debugRings", @(MCPBoolArg(arguments, @"enabled", NO)));
                touchguard_refresh();
                return touchguard_status();
            } else if ([action isEqualToString:@"add"] || [action isEqualToString:@"add_circle"] || [action isEqualToString:@"add_square"]) {
                BOOL ok = touchguard_add_circle(x, y, r, &err);
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"added"] = @(ok);
                if (!ok) { out[@"ok"] = @NO; out[@"error"] = err ?: @"add_circle failed"; }
                return out;
            } else if ([action isEqualToString:@"update"] || [action isEqualToString:@"update_circle"] || [action isEqualToString:@"update_square"]) {
                BOOL ok = touchguard_update_circle(index, x, y, r, &err);
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                if (!ok) { out[@"ok"] = @NO; out[@"error"] = err ?: @"update_circle failed"; }
                return out;
            } else if ([action isEqualToString:@"remove"] || [action isEqualToString:@"remove_circle"] || [action isEqualToString:@"remove_square"]) {
                BOOL ok = touchguard_remove_circle(index);
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"removed"] = @(ok);
                if (!ok) { out[@"ok"] = @NO; out[@"error"] = [NSString stringWithFormat:@"no square at index %ld", (long)index]; }
                return out;
            } else if ([action isEqualToString:@"clear"] || [action isEqualToString:@"clear_circles"] || [action isEqualToString:@"clear_squares"]) {
                NSInteger removed = touchguard_clear_circles();
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"removed"] = @(removed);
                return out;
            } else if ([action isEqualToString:@"apply_detection"] || [action isEqualToString:@"apply"]) {
                NSInteger added = touchguard_apply_detection_to_circles();
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"added"] = @(added);
                return out;
            } else if ([action isEqualToString:@"set_pref"]) {
                NSString *key = MCPStringArg(arguments, @"key");
                id value = arguments[@"value"];
                if (!key.length || value == nil) {
                    err = @"key and value are required";
                } else if ([@[@"enabled", @"debugRings", @"autoAdd"] containsObject:key]) {
                    BOOL b = MCPBoolArg(arguments, @"value", NO);
                    prefs_set(@"TouchGuard", key, @(b));
                    touchguard_refresh();
                    return touchguard_status();
                } else if ([@[@"recordSeconds", @"clusterRadius", @"minCount", @"circleRadius"] containsObject:key]) {
                    BOOL present = NO;
                    double d = MCPDoubleArg(arguments, @"value", 0, &present);
                    if (present) {
                        prefs_set(@"TouchGuard", key, @(d));
                        touchguard_refresh();
                        return touchguard_status();
                    }
                    err = @"value must be a number";
                } else {
                    err = @"unknown pref key (enabled, debugRings, autoAdd, recordSeconds, clusterRadius, minCount, circleRadius)";
                }
                out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
                out[@"ok"] = @NO;
                out[@"error"] = err ?: @"set_pref failed";
                return out;
            }
            out = [NSMutableDictionary dictionaryWithDictionary:touchguard_status()];
            out[@"ok"] = @NO;
            out[@"error"] = [NSString stringWithFormat:@"unknown action: %@ (status, refresh, start, stop, set_enabled, set_debug, add_circle/add_square, update_circle/update_square, remove_circle/remove_square, clear_circles/clear_squares, apply_detection, set_pref)", action];
            return out;
        } @catch (id e) {
            return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"touchguard exception: %@", e]};
        }
    }, 10.0);
    if (!result) { *isError = YES; return MCPErrorDict(@"touchguard returned no result"); }
    if (![result[@"ok"] boolValue]) *isError = YES;
    return result;
}

// ---- TouchInject (compiled tweak "TouchInject" / 合成タッチ注入: synthetic touch injection) ----
static NSDictionary *MCPToolTouchInject(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *action = [[MCPStringArg(arguments, @"action") ?: @"status" lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *space = MCPStringArg(arguments, @"space");
    NSString *api = MCPStringArg(arguments, @"api");
    NSString *apiLower = [[api ?: @"" stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString];
    if ([apiLower isEqualToString:@"bks_send"] || [apiLower isEqualToString:@"bks"] || [apiLower isEqualToString:@"bkks"] || [apiLower isEqualToString:@"bks_focused"]) {
        *isError = YES;
        return @{@"ok": @NO, @"api": @"", @"coords": @{}, @"logTag": @"[touchinject]",
                 @"error": @"api bks_send is disabled: calling BKSHIDEventSendToFocusedProcess(event) without digitizer-info/context binding crashed jinsb on iPad13,4 / iOS 27.2.1; nothing was sent. Use iohid_local or iohid_sb (auto)"};
    }
    int finger = (int)MCPIntegerArg(arguments, @"id", 0);
    BOOL hasIdArg = MCPHasArg(arguments, @"id");
    BOOL presentX = NO, presentY = NO;
    double x = MCPDoubleArg(arguments, @"x", 0, &presentX);
    double y = MCPDoubleArg(arguments, @"y", 0, &presentY);
    double dx = MCPDoubleArg(arguments, @"dx", 0, NULL);
    double dy = MCPDoubleArg(arguments, @"dy", 0, NULL);
    double fromDx = MCPDoubleArg(arguments, @"fromDx", -60.0, NULL);
    double fromDy = MCPDoubleArg(arguments, @"fromDy", 0.0, NULL);
    double toDx = MCPDoubleArg(arguments, @"toDx", 60.0, NULL);
    double toDy = MCPDoubleArg(arguments, @"toDy", 0.0, NULL);
    int dragSteps = (int)MCPIntegerArg(arguments, @"steps", 4);
    double stepMs = MCPDoubleArg(arguments, @"stepMs", 30.0, NULL);
    double duration = MCPDoubleArg(arguments, @"durationMs", 30.0, NULL);
    if (!MCPHasArg(arguments, @"durationMs")) duration = MCPDoubleArg(arguments, @"duration", 30.0, NULL);
    BOOL hasSender = NO;
    uint64_t senderOverride = 0;
    id senderValue = arguments[@"senderId"];
    if ([senderValue isKindOfClass:NSNumber.class]) { senderOverride = [senderValue unsignedLongLongValue]; hasSender = YES; }
    else if ([senderValue isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)senderValue stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        if (t.length) { senderOverride = strtoull(t.UTF8String, NULL, 0); hasSender = YES; }
    }
    NSMutableDictionary *touchConfigOpts = [NSMutableDictionary dictionary];
    if (hasSender) touchConfigOpts[@"senderId"] = [NSString stringWithFormat:@"0x%llx", (unsigned long long)senderOverride];
    if (MCPHasArg(arguments, @"handIndex")) touchConfigOpts[@"handIndex"] = @(MCPIntegerArg(arguments, @"handIndex", 99));
    if (MCPHasArg(arguments, @"handIdentity")) touchConfigOpts[@"handIdentity"] = @(MCPIntegerArg(arguments, @"handIdentity", 0x100));
    if (MCPHasArg(arguments, @"includeActive")) touchConfigOpts[@"includeActive"] = @(MCPBoolArg(arguments, @"includeActive", YES) ? YES : NO);
    NSDictionary *result = MCPOnTweakQueue(^NSDictionary *{
        @try {
            if (touchConfigOpts.count) (void)touchinject_config(touchConfigOpts);
            if ([action isEqualToString:@"status"]) return touchinject_status();
            if ([action isEqualToString:@"test_show"] || [action isEqualToString:@"show_test"] || [action isEqualToString:@"show_test_view"]) {
                return touchinject_test_view(YES);
            }
            if ([action isEqualToString:@"test_hide"] || [action isEqualToString:@"hide_test"] || [action isEqualToString:@"hide_test_view"]) {
                return touchinject_test_view(NO);
            }
            if ([action isEqualToString:@"test_tap"] || [action isEqualToString:@"tap_test"]) {
                if (MCPHasArg(arguments, @"dx") || MCPHasArg(arguments, @"dy")) {
                    return touchinject_test_tap_at(api, dx, dy);
                }
                return touchinject_test_tap(api);
            }
            if ([action isEqualToString:@"test_drag"] || [action isEqualToString:@"drag_test"]) {
                return touchinject_test_drag(api, fromDx, fromDy, toDx, toDy, dragSteps, stepMs);
            }
            if ([action isEqualToString:@"config"] || [action isEqualToString:@"set_sender"]) {
                return touchinject_config(touchConfigOpts);
            }
            if ([action isEqualToString:@"tap"]) {
                if (!presentX || !presentY) {
                    return @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": @"x and y are required for tap", @"logTag": @"[touchinject]"};
                }
                return touchinject_tap_ex(x, y, duration, finger, space, api);
            }
            if ([action isEqualToString:@"down"] || [action isEqualToString:@"move"] || [action isEqualToString:@"up"]) {
                if (!presentX || !presentY) {
                    return @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": [NSString stringWithFormat:@"x and y are required for %@", action], @"logTag": @"[touchinject]"};
                }
                return touchinject_phase(action, x, y, finger, space, api);
            }
            if ([action isEqualToString:@"cancel_all"] || [action isEqualToString:@"cancelall"] || [action isEqualToString:@"release_all"] || [action isEqualToString:@"release"]) {
                return touchinject_cancel_all(api);
            }
            if ([action isEqualToString:@"cancel"]) {
                if (!hasIdArg || MCPBoolArg(arguments, @"all", NO)) {
                    // No finger id (or all=true): cancel only currently active synthetic fingers
                    // (active-only; zero HID events when none are down; never blind up/cancel for ids 0..7
                    // and never touch physical fingers). Local synthetic state is reset.
                    return touchinject_cancel_all(api);
                }
                if (!presentX || !presentY) {
                    // reuse the finger's last upright position, else the upright screen centre
                    return touchinject_phase(@"cancel", NAN, NAN, finger, space, api);
                }
                return touchinject_phase(@"cancel", x, y, finger, space, api);
            }
            NSMutableDictionary *out = [NSMutableDictionary dictionaryWithDictionary:@{@"ok": @NO, @"api": @"", @"coords": @{}, @"logTag": @"[touchinject]"}];
            out[@"error"] = [NSString stringWithFormat:@"unknown action: %@ (status, tap, down, move, up, cancel, cancel_all, test_show, test_hide, test_tap, test_drag, config)", action];
            return out;
        } @catch (id e) {
            return @{@"ok": @NO, @"api": @"", @"coords": @{}, @"error": [NSString stringWithFormat:@"touch_inject exception: %@", e], @"logTag": @"[touchinject]"};
        }
    }, 15.0);
    if (!result) { *isError = YES; return MCPErrorDict(@"touch_inject returned no result"); }
    if (![result[@"ok"] boolValue]) *isError = YES;
    return result;
}

// ---- TapSpam (compiled tweak "TapSpam" / 長押し連打ボタン: long-press auto-tap button) ----
static NSDictionary *MCPToolTapSpam(NSDictionary *arguments, BOOL *isError) {
    if (!g_rl_ready) { *isError = YES; return MCPErrorDict(@"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"); }
    NSString *action = [[MCPStringArg(arguments, @"action") ?: @"status" lowercaseString] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSDictionary *result = MCPOnTweakQueue(^NSDictionary *{
        @try {
            if ([action isEqualToString:@"status"]) return tapspam_status();
            if ([action isEqualToString:@"show"]) return tapspam_set_enabled(YES);
            if ([action isEqualToString:@"hide"]) return tapspam_set_enabled(NO);
            if ([action isEqualToString:@"enable"]) {
                BOOL en = MCPHasArg(arguments, @"enabled") ? MCPBoolArg(arguments, @"enabled", YES) : YES;
                return tapspam_set_enabled(en);
            }
            if ([action isEqualToString:@"config"]) {
                NSMutableDictionary *opts = [arguments mutableCopy];
                [opts removeObjectForKey:@"action"];
                return tapspam_config(opts);
            }
            if ([action isEqualToString:@"center"]) {
                NSMutableDictionary *opts = [NSMutableDictionary dictionary];
                if (MCPHasArg(arguments, @"x") || MCPHasArg(arguments, @"y")) {
                    if (MCPHasArg(arguments, @"x")) opts[@"x"] = arguments[@"x"];
                    if (MCPHasArg(arguments, @"y")) opts[@"y"] = arguments[@"y"];
                    NSString *sp = MCPStringArg(arguments, @"space");
                    if (sp.length) opts[@"space"] = sp;
                } else {
                    opts[@"center"] = @YES;
                }
                NSDictionary *r = tapspam_config(opts);
                NSMutableDictionary *out = [r mutableCopy];
                out[@"action"] = @"center";
                return out;
            }
            if ([action isEqualToString:@"reset"] || [action isEqualToString:@"reset_position"]) return tapspam_reset_position();
            if ([action isEqualToString:@"simulate"]) {
                double d = MCPDoubleArg(arguments, @"durationMs", 1500.0, NULL);
                if (!MCPHasArg(arguments, @"durationMs")) d = MCPDoubleArg(arguments, @"duration", 1500.0, NULL);
                return tapspam_simulate(d);
            }
            if ([action isEqualToString:@"cancel"] || [action isEqualToString:@"stop"]) return tapspam_cancel();
            return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"unknown action: %@ (status, show, hide, enable, config, center, reset, simulate, cancel)", action], @"logTag": @"[tapspam]"};
        } @catch (id e) {
            return @{@"ok": @NO, @"error": [NSString stringWithFormat:@"tapspam exception: %@", e], @"logTag": @"[tapspam]"};
        }
    }, 15.0);
    if (!result) { *isError = YES; return MCPErrorDict(@"tapspam returned no result"); }
    if (![result[@"ok"] boolValue]) *isError = YES;
    return result;
}

#pragma mark - Tool registry

typedef NSDictionary *(^MCPToolBlock)(NSDictionary *arguments, BOOL *isError);

static NSMutableArray<NSDictionary *> *gMCPToolDefs;
static NSMutableDictionary<NSString *, MCPToolBlock> *gMCPToolHandlers;

static NSDictionary *MCPToolSchema(NSString *name, NSString *description, NSDictionary *properties, NSArray<NSString *> *required) {
    NSMutableDictionary *schema = [NSMutableDictionary dictionaryWithDictionary:@{@"type": @"object", @"properties": properties ?: @{}}];
    if (required.count) schema[@"required"] = required;
    return @{@"name": name, @"description": description, @"inputSchema": schema};
}

static void MCPRegisterTool(NSString *name, NSString *description, NSDictionary *properties, NSArray<NSString *> *required, MCPToolBlock handler) {
    [gMCPToolDefs addObject:MCPToolSchema(name, description, properties, required)];
    if (handler) gMCPToolHandlers[name] = [handler copy];
}

static NSDictionary *MCPAddrProp(void) { return @{@"type": @"string", @"description": @"Address, hex (0x...) or decimal"}; }
static NSDictionary *MCPPidProp(void) { return @{@"type": @"integer", @"description": @"Process id (defaults to the attached process)"}; }
static NSDictionary *MCPColorProp(void) { return @{@"type": @"string", @"description": @"#RRGGBB or #RRGGBBAA (0xRRGGBB[AA] and integers also accepted); default #FFFFFF"}; }

static void MCPRegisterTools(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gMCPToolDefs = [NSMutableArray array];
        gMCPToolHandlers = [NSMutableDictionary dictionary];

        // ---- basic ----
        MCPRegisterTool(@"get_logs",
            @"Recent jinsb log lines. tail defaults to 200 (max 2000). Without file: the in-memory log; with file: a file in Documents (jinsb_log.txt, jinsb_log_old.txt, ...).",
            @{@"tail": @{@"type": @"integer", @"description": @"Number of trailing lines (default 200, max 2000)"},
              @"count": @{@"type": @"integer", @"description": @"Alias of tail"},
              @"file": @{@"type": @"string", @"description": @"Optional file name in Documents (e.g. jinsb_log.txt)"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolGetLogs(a, e); });
        MCPRegisterTool(@"jinsb_status",
            @"Overall jinsb state: app/device info, bootstrap (inj_discover offsets, last failure), bridge (injected/ready/keepalive/hooks), tweaks, persistent KRW memory engine status, overlay/HUD status and MCP server URL/port.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolJinsbStatus(a, e); });
        MCPRegisterTool(@"list_tweaks",
            @"List compiled tweaks (2nd, NetHUD, MilkyWay, ...) with enabled/fits state and installed script tweaks/sources with enabled/running state.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolListTweaks(a, e); });
        MCPRegisterTool(@"set_tweak",
            @"Enable/disable a compiled tweak or an installed script tweak. Compiled tweaks' constructors run at Inject, so a compiled switch takes effect on the next Inject (close/reopen jinsb, then Inject); script tweaks update immediately.",
            @{@"name": @{@"type": @"string"}, @"enabled": @{@"type": @"boolean"}},
            @[@"name", @"enabled"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolSetTweak(a, e); });
        MCPRegisterTool(@"list_apps",
            @"List installed user apps known to SpringBoard (bundle, name, executable). Requires the bridge (Inject).",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolListApps(a, e); });
        MCPRegisterTool(@"inject_app",
            @"Enter an ordinary app with jinsb's app-engine injection (same as the Apps tab's Inject); blocks until done (up to 100 s). Requires the bridge (Inject).",
            @{@"bundle": @{@"type": @"string", @"description": @"Bundle identifier, e.g. com.example.game"}},
            @[@"bundle"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolInjectApp(a, e); });
        MCPRegisterTool(@"run_action",
            @"Run a jinsb action: inject (bootstrap + bridge + tweaks; stops an open KRW memory session first), respring, keepalive, stop_engine (alias stop_exploit), run_exploit, views {class}, screenshot, esp_demo, loglevel {level: quiet|info|debug or 0|1|2}, mem_bench (alias bench; memory-engine benchmark).",
            @{@"action": @{@"type": @"string", @"enum": @[@"inject", @"respring", @"keepalive", @"stop_engine", @"stop_exploit", @"stop_krw", @"stop", @"run_exploit", @"start_engine", @"views", @"screenshot", @"esp_demo", @"loglevel", @"mem_bench", @"bench"]},
              @"enabled": @{@"type": @"boolean"}, @"mode": @{@"type": @"string"}, @"entities": @{@"type": @"integer"},
              @"fps": @{@"type": @"integer"}, @"stats": @{@"type": @"boolean"},
              @"level": @{@"type": @"string", @"description": @"Log level for loglevel action: quiet/warn/off (0, critical only), info/normal (1, default), debug/verbose (2, per-call lines)"},
              @"pid": @{@"type": @"integer"}, @"reads": @{@"type": @"integer"},
              @"pages": @{@"type": @"integer"}, @"scanBytes": @{@"type": @"integer"},
              @"args": @{@"type": @"object", @"description": @"Action arguments (e.g. {class:\"SBFooView\"} for views)"}},
            @[@"action"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolRunAction(a, e); });
        MCPRegisterTool(@"eval_js",
            @"Evaluate JavaScript in a fresh in-app JavaScriptCore context (log()/console.log() write to the jinsb log; JSON/standard JS available). Returns the value (string/JSON) or the exception/stack; timeout_ms defaults to 5000 (50..60000).",
            @{@"code": @{@"type": @"string"},
              @"timeout_ms": @{@"type": @"integer", @"description": @"Timeout in milliseconds (default 5000, max 60000)"}},
            @[@"code"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolEvalJS(a, e); });

        // ---- persistent KRW memory session (run_exploit / stop_exploit ...) ----
        MCPRegisterTool(@"run_exploit",
            @"Start and KEEP OPEN a persistent Terminus KRW session for memory reference (blocking; first run may download the kernelcache). Write gate starts closed. Close it with stop_exploit before closing the app (a crash with the session open can panic the kernel). The Log tab's Start KRW button starts the same persistent session and auto-attaches the process Game when it is running.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolRunExploit(a, e); });
        MCPRegisterTool(@"stop_exploit",
            @"Stop the persistent KRW session (krw_deinit after ending the bulk read session), clear scan results, attached target and close the write gate. Call this before closing/force-quitting the app.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolStopExploit(a, e); });
        MCPRegisterTool(@"engine_status",
            @"Persistent KRW memory engine status: kernel_ready/krwReady, kernelBase, kernelSlide, carrier, socketCarrier, bulkRead, vaBits, apertureReady, attached target (pid/name/uid/gid/kaddr), writeGate, scan state, result count, perf timings (timings: krwInitMs/sessionStartMs/listProcessesMs/attachMs/listRegionsMs/readMemoryMs/getValueMs/scanMs/scanThroughputMBps) and the last mem_bench result (bench).",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolEngineStatus(a, e); });
        MCPRegisterTool(@"list_processes",
            @"List running processes from the kernel allproc list: pid, name, uid, gid, kaddr, nameSource. Optional search filters case-insensitively over name, pid, uid, gid or kaddr.",
            @{@"search": @{@"type": @"string", @"description": @"Optional substring filter"},
              @"filter": @{@"type": @"string", @"description": @"Alias of search"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolListProcesses(a, e); });
        MCPRegisterTool(@"attach",
            @"Attach to a process by pid or name (exact then case-insensitive; duplicate names require pid). Memory/scan tools then default to it. Clears scan results. The Log tab's Start KRW button auto-attaches Game after opening the KRW session.",
            @{@"pid": @{@"type": @"integer"},
              @"name": @{@"type": @"string", @"description": @"Process name, e.g. SpringBoard or the game name"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolAttach(a, e); });
        MCPRegisterTool(@"list_regions",
            @"List vm_map regions (start/end/size/prot/protString/isSubMap) and detected Mach-O modules of the target process (attached or pid).",
            @{@"pid": MCPPidProp()}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolListRegions(a, e); });
        MCPRegisterTool(@"read_memory",
            @"Read process memory (1..65536 bytes) at a user VA (attached or pid), or kernel memory at a validated kernel VA. Returns hex, ASCII dump and base64.",
            @{@"addr": MCPAddrProp(), @"length": @{@"type": @"integer", @"description": @"1..65536 bytes"}, @"pid": MCPPidProp()},
            @[@"addr", @"length"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolReadMemory(a, e); });
        MCPRegisterTool(@"get_value",
            @"Read a typed value (I8/U8/I16/U16/I32/U32/I64/U64/F32/F64) at a user VA (attached or pid) or a validated kernel VA.",
            @{@"addr": MCPAddrProp(), @"type": @{@"type": @"string", @"description": @"I8..F64"}, @"pid": MCPPidProp()},
            @[@"addr", @"type"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolGetValue(a, e); });
        MCPRegisterTool(@"write_gate",
            @"Open or close the memory write gate (default OFF). Opening runs a pm_write/readback self-test on jinsb's own marker first; if it fails the gate stays closed. set_value/write_memory are refused while closed.",
            @{@"enabled": @{@"type": @"boolean"}},
            @[@"enabled"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolWriteGate(a, e); });
        MCPRegisterTool(@"set_value",
            @"Write a typed value (I8..F64) to target process memory and verify by readback. Requires the write gate to be open. User virtual addresses only.",
            @{@"addr": MCPAddrProp(), @"value": @{@"type": @"string", @"description": @"Value or range target (number or string)"},
              @"type": @{@"type": @"string"}, @"pid": MCPPidProp()},
            @[@"addr", @"value", @"type"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolSetValue(a, e); });
        MCPRegisterTool(@"write_memory",
            @"Write hex bytes (e.g. \"01 02 0a ff\") to target process memory and verify by readback. Requires the write gate to be open.",
            @{@"addr": MCPAddrProp(), @"hexdata": @{@"type": @"string"}, @"pid": MCPPidProp()},
            @[@"addr", @"hexdata"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolWriteMemory(a, e); });
        MCPRegisterTool(@"scan_number",
            @"H5GG-style value scan of the attached process's writable regions for an exact value or range a~b (types I8..F64). mode=auto (default): first call scans, later calls refine; mode=new clears then scans; mode=next forces refine. start/end bound the VA range; maxBytes bounds bytes read (default 16 MiB, max 256 MiB); 90 s limit; 200k result cap.",
            @{@"value": @{@"type": @"string", @"description": @"Exact value or range a~b"},
              @"type": @{@"type": @"string", @"description": @"I8/U8/I16/U16/I32/U32/I64/U64/F32/F64"},
              @"start": @{@"type": @"string", @"description": @"Hex/decimal start (default 0x0)"},
              @"end": @{@"type": @"string", @"description": @"Hex/decimal end (default 0x8000000000)"},
              @"maxBytes": @{@"type": @"integer", @"description": @"Scan byte budget (default 16 MiB, max 256 MiB)"},
              @"mode": @{@"type": @"string", @"enum": @[@"auto", @"new", @"next"]}},
            @[@"value", @"type"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScanNumber(a, e); });
        MCPRegisterTool(@"get_results",
            @"Return current scan candidates [{address, value, type}] (count default 100, max 10000; offset default 0).",
            @{@"count": @{@"type": @"integer"}, @"offset": @{@"type": @"integer"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolGetResults(a, e); });
        MCPRegisterTool(@"clear_results",
            @"Clear scan results so the next scan_number starts fresh.", @{}, @[],
            ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolClearResults(a, e); });
        MCPRegisterTool(@"mem_bench",
            @"Read-only memory-engine benchmark (defaults to jinsb's own pid, so no attach is needed). Measures raw KRW carrier reads (kernelRead8 / kernelRead64), page-table walk (pageWalk), 16 KiB page read throughput (pageRead16K), the full 64-byte process read path (readMemory64), and a bounded I32=1 first scan (scan; existing scan results are saved and restored). Args: pid, reads (default 100 on socket / 5 on ANE), pages (default 16 / 1), scanBytes (default 1 MiB on socket / 16 KiB on ANE; 16 MiB max, 64 KiB max on ANE). Results are also cached in engine_status.bench and logged as [mng] mem_bench.",
            @{@"pid": @{@"type": @"integer", @"description": @"Process id (default: jinsb's own pid)"},
              @"reads": @{@"type": @"integer", @"description": @"Iterations per read/walk measurement (default 100 on socket, 5 on ANE)"},
              @"count": @{@"type": @"integer", @"description": @"Alias of reads"},
              @"pages": @{@"type": @"integer", @"description": @"16 KiB page reads (default 16 on socket, 1 on ANE)"},
              @"scanBytes": @{@"type": @"integer", @"description": @"Scan byte budget (default 1 MiB on socket, 16 KiB on ANE)"},
              @"maxBytes": @{@"type": @"integer", @"description": @"Alias of scanBytes"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolMemBench(a, e); });

        // ---- overlay / HUD ----
        MCPRegisterTool(@"overlay_show",
            @"Create/show the full-screen transparent, touch-through overlay window in SpringBoard (UIWindow level Alert+5; -hitTest:withEvent: returns nil and userInteractionEnabled=NO). Requires Inject (bridge ready).",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolOverlayShow(a, e); });
        MCPRegisterTool(@"overlay_hide",
            @"Hide and remove the overlay window and its layers.", @{}, @[],
            ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolOverlayHide(a, e); });
        MCPRegisterTool(@"hud_clear",
            @"Clear staged HUD primitives and hide all rendered layers (call overlay_show first).", @{}, @[],
            ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudClear(a, e); });
        NSDictionary *rectProps = @{@"x": @{@"type": @"number"}, @"y": @{@"type": @"number"}, @"w": @{@"type": @"number"}, @"h": @{@"type": @"number"},
                                    @"color": MCPColorProp(), @"thickness": @{@"type": @"number", @"description": @"Outline thickness (default 1.5)"},
                                    @"fill": @{@"type": @"boolean", @"description": @"true = filled box (default false = outline)"}};
        MCPRegisterTool(@"hud_rect",
            @"Stage an outlined (default) or filled rectangle for the SpringBoard overlay HUD. Coordinates are screen points. Call hud_commit to render.",
            rectProps, @[@"x", @"y", @"w", @"h"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudRect(a, e); });
        MCPRegisterTool(@"hud_box",
            @"Alias of hud_rect (outline box by default).", rectProps, @[@"x", @"y", @"w", @"h"],
            ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudRect(a, e); });
        MCPRegisterTool(@"hud_line",
            @"Stage a line from (x1,y1) to (x2,y2) in screen points for the HUD. Call hud_commit to render.",
            @{@"x1": @{@"type": @"number"}, @"y1": @{@"type": @"number"}, @"x2": @{@"type": @"number"}, @"y2": @{@"type": @"number"},
              @"color": MCPColorProp(), @"thickness": @{@"type": @"number", @"description": @"Line thickness (default 1.5)"}},
            @[@"x1", @"y1", @"x2", @"y2"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudLine(a, e); });
        MCPRegisterTool(@"hud_text",
            @"Stage a text label at (x,y) in screen points for the HUD. size defaults to 12. Call hud_commit to render.",
            @{@"x": @{@"type": @"number"}, @"y": @{@"type": @"number"}, @"text": @{@"type": @"string"},
              @"color": MCPColorProp(), @"size": @{@"type": @"number", @"description": @"Font size in points (default 12)"}},
            @[@"x", @"y", @"text"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudText(a, e); });
        MCPRegisterTool(@"hud_circle",
            @"Stage an outlined (default) or filled circle at center (cx,cy) with radius r in screen points. Call hud_commit to render.",
            @{@"cx": @{@"type": @"number"}, @"cy": @{@"type": @"number"}, @"r": @{@"type": @"number"},
              @"color": MCPColorProp(), @"thickness": @{@"type": @"number", @"description": @"Outline thickness (default 1.5)"},
              @"fill": @{@"type": @"boolean"}},
            @[@"cx", @"cy", @"r"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudCircle(a, e); });
        MCPRegisterTool(@"hud_commit",
            @"Render all staged HUD primitives to SpringBoard in one batch (reuses pooled CAShapeLayer/CATextLayer objects; implicit animations disabled). Returns drawn counts and elapsed_ms.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudCommit(a, e); });
        MCPRegisterTool(@"hud_status",
            @"Overlay/HUD status: shown, staged counts, rendered counts, layer pool usage, window id/frame/level/hidden, userInteractionEnabled and hitTest passthrough probe, lastError.",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolHudStatus(a, e); });

        // ---- screenshot ----
        MCPRegisterTool(@"screenshot",
            @"Capture the whole screen as PNG through SpringBoard (_UICreateScreenUIImage + UIImagePNGRepresentation, jinsb's rl_screenshot). Returns width/height/bytes, a LAN URL (GET /screenshot.png, token required) and base64 by default (inline=false or base64=false to omit). Optional screen=<index> or display=<name> width=<px> height=<px> for a second display.",
            @{@"inline": @{@"type": @"boolean", @"description": @"Include base64 PNG in the result (default true; omitted if PNG > 8 MiB)"},
              @"base64": @{@"type": @"boolean", @"description": @"Alias of inline"},
              @"screen": @{@"type": @"integer", @"description": @"[UIScreen screens][index] (optional)"},
              @"display": @{@"type": @"string", @"description": @"CADisplay name for rl_screenshot_display (optional)"},
              @"width": @{@"type": @"integer"}, @"height": @{@"type": @"integer"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScreenshot(a, e); });

        // ---- EspDemo (dummy-data ESP overlay, rendering-mode FPS comparison) ----
        MCPRegisterTool(@"esp_demo",
    @"Start/stop/configure the dummy-data ESP overlay demo and switch its rendering mode for on-device FPS comparison. modes: canvas (SpringBoard WKWebView + HTML canvas; data pushed per frame with evaluateJavaScript; falls back to layers if WebKit cannot be loaded in SpringBoard), layers (one SpringBoard UIView/UILabel/CAShapeLayer set per entity updated through the RLTweak/Bridge pump every frame; remote-call baseline), image (app-side CoreGraphics bitmap -> PNG -> one CALayer.contents update per frame; Bridge NSData limit 256 KiB, auto-downscales), scene (NOT IMPLEMENTED / 未実装: investigation-only stub, returns ok:false and unimplemented:true). canvas/layers/image are full-screen transparent and fully touch-through: the window is SpringBoard's AXUIPassiveWindow when available (else EspDemoWindow with remote hitTest/pointInside forced to nil/NO), and every subview/WKWebView/scrollView is recursively userInteractionEnabled=NO. They draw moving dummy entities (box, snap line, name/distance, HP bar) plus an FPS/draw-ms/entity-count readout and log [espdemo] mode=.. fps=.. frame_ms=.. draw_ms=.. entities=.. every second. Requires Inject (bridge ready).",
            @{@"enabled": @{@"type": @"boolean", @"description": @"true = start/keep running, false = stop. Omitted: keep current state (cmds with only mode/entities start when stopped)."},
  @"mode": @{@"type": @"string", @"enum": @[@"canvas", @"layers", @"image", @"scene"], @"description": @"Rendering mode (default canvas; scene is NOT IMPLEMENTED / investigation-only stub)"},
              @"entities": @{@"type": @"integer", @"description": @"Dummy entity count 1..200 (default 50)"},
              @"fps": @{@"type": @"integer", @"description": @"App-side target frame rate 5..120 (default 60)"},
              @"stats": @{@"type": @"boolean", @"description": @"Draw the small FPS/draw-ms/entity-count readout in the overlay corner (default true)"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolEspDemo(a, e); });
        MCPRegisterTool(@"esp_demo_status",
  @"EspDemo status: running, mode/requestedMode, entities, targetFps, fps, frame_ms, draw_ms, loop_fps, render_ms/encode_ms/xfer_ms/send_ms, js_fps/js_draw_ms, png_bytes/image_scale, canvas_ready/canvas_error/fallback, lastError, frames, dropped_sends/send_ewma_ms/footprint_mb, sceneImplemented, overlay window touch-through verification (remoteClass, isAXUIPassiveWindow, forcedHitTestNil, hitTestRemoteNil, hitTestTarget, hitTestImpl/uiWindowHitTestImpl, ignoresHitTestIvar, root/webview/scroll interaction flags) and mode availability (scene unimplemented).",
            @{}, @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolEspDemoStatus(a, e); });

        // ---- persistent script engine with read-only memory + generic canvas overlay (ESP is a script) ----
        MCPRegisterTool(@"script_load",
            @"Load, replace, or update a persistent script in jinsb's script engine (NOT a fresh JSContext): the script keeps running with its own JSContext and gets the usual script APIs (cls/obj/hook/views/after/every/pref/onSwitch/log/device) plus `mem` (read-only game memory through the persistent KRW engine: engineReady/attachedPid/attachedName/pid(name)/module(pid,name)/u8/u16/u32/s32/u64/s64/f32/f64/vec3f/readBytes/readHex/readCString/status) and `overlay` (generic SpringBoard canvas overlay: show/hide/draw(scene)/loadHTML/eval/title/orientation/status). Give source/code/script or url; the source is installed as a script package (id/name default com.34306.knivesesp; prefs array optional) so it survives restarts and appears in the Tweaks tab, then immediately reloaded/starts (enabled=false stops it instead). This is the IPA-free update path for the ESP script. Requires Inject.",
            @{@"id": @{@"type": @"string", @"description": @"Package / script identifier (letters, digits, . - _; default com.34306.knivesesp)"},
              @"name": @{@"type": @"string", @"description": @"Identifier (or display name when title is omitted)"},
              @"title": @{@"type": @"string", @"description": @"Display name in the Tweaks tab"},
              @"source": @{@"type": @"string", @"description": @"JavaScript source text (aliases: code, script)"},
              @"code": @{@"type": @"string", @"description": @"Alias of source"},
              @"script": @{@"type": @"string", @"description": @"Alias of source"},
              @"url": @{@"type": @"string", @"description": @"Download the JavaScript from this http(s) URL instead of source"},
              @"install": @{@"type": @"boolean", @"description": @"Store as an installed script package (Sources; default true). false = ephemeral runtime script only"},
              @"enabled": @{@"type": @"boolean", @"description": @"Enable/start the script (default true); false installs/stops it"},
              @"start": @{@"type": @"boolean", @"description": @"Alias of enabled"},
              @"version": @{@"type": @"string", @"description": @"Optional version string (default 99.<unix>.<n>)"},
              @"prefs": @{@"type": @"array", @"description": @"Optional Tweaks prefs schema rows (switch/slider/text/choice/note) for pref(key) in the script"},
              @"description": @{@"type": @"string"}, @"author": @{@"type": @"string"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScriptLoad(a, e); });
        MCPRegisterTool(@"script_eval",
            @"Evaluate JavaScript in an existing persistent script context (not a fresh JSContext): `name` selects a loaded script's context (it can call the script's own globals and has mem/overlay APIs); omit name to use the persistent 'console' context (which also has mem/overlay APIs). Returns the JSON/string result or the exception.",
            @{@"name": @{@"type": @"string", @"description": @"Loaded script identifier (default: console)"},
              @"id": @{@"type": @"string", @"description": @"Alias of name"},
              @"code": @{@"type": @"string", @"description": @"JavaScript code to evaluate"},
              @"source": @{@"type": @"string", @"description": @"Alias of code"},
              @"script": @{@"type": @"string", @"description": @"Alias of code"}},
            @[@"code"], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScriptEval(a, e); });
        MCPRegisterTool(@"script_status",
            @"Persistent script engine status: bridge/injected/engine state, installed script packages and their runtime (enabled/active/running, script_bytes, hooks/fixed/timers/switches, lastError, startedAt, mcp flag), and the generic canvas overlay status (shown/ready/htmlMode/owner/title/fps/draw_ms/ops/pushes/dropped/send_ewma_ms/viewport/orientation/window touch-through verification). Args: name/id optional to focus (all scripts are listed).",
            @{@"name": @{@"type": @"string"}, @"id": @{@"type": @"string"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScriptStatus(a, e); });
        MCPRegisterTool(@"script_stop",
            @"Stop a persistent script (removes its live JSContext, cancels its timers, restores always() methods, hides the canvas overlay if it owns it). Args: name or id required; uninstall=true also removes its installed package from Sources.",
            @{@"name": @{@"type": @"string"}, @"id": @{@"type": @"string"}, @"uninstall": @{@"type": @"boolean"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolScriptStop(a, e); });

        // ---- TouchGuard ghost-touch blocker (compiled tweak "TouchGuard") ----
        MCPRegisterTool(@"touchguard",
            @"TouchGuard (タッチバグ遮断, compiled tweak \"TouchGuard\") ghost-touch blocker: filled per-square SpringBoard blocker windows (TouchGuardBlockWindow + TouchGuardFillView, level Alert + 12, above the ESP overlay at Alert + 5) absorb touches inside the configured squares and pass all other touches through (the visible fill/outline and the absorption area are the same square). Blocking squares are stored in natural portrait points as center (x,y) and half-side r (square = x±r, y±r); legacy pref/action names (circles, circleRadius, add_circle, ...) are kept for compatibility. Actions: status | refresh | start (start_recording/record_start: capture-all recording for recordSeconds, default 45 s; while recording every screen tap is recorded and swallowed, so the device screen cannot be operated, and a countdown badge is shown at the top of the screen) | stop (stop_recording/record_stop: stops early or after the automatic stop; clusters the recorded points, stores detection results and auto-adds candidates when autoAdd is ON) | set_enabled {enabled} | set_debug {enabled} (debug red fill + green outline; visible while enabled with >=1 square or while recording) | add_circle/add_square {x,y,r} | update_circle/update_square {index,x,y,r} | remove_circle/remove_square {index} | clear_circles/clear_squares | apply_detection | set_pref {key,value: enabled/debugRings/autoAdd/recordSeconds/clusterRadius/minCount/circleRadius}. Requires Inject and the TouchGuard tweak switch ON. Settings persist in pref.TouchGuard.*; logs use [touchguard].",
            @{@"action": @{@"type": @"string", @"description": @"status, refresh, start, stop, set_enabled, set_debug, add_circle/add_square, update_circle/update_square, remove_circle/remove_square, clear_circles/clear_squares, apply_detection, set_pref (default status)"},
              @"enabled": @{@"type": @"boolean", @"description": @"For set_enabled / set_debug"},
              @"x": @{@"type": @"number", @"description": @"Blocking square center X in natural portrait points"},
              @"y": @{@"type": @"number", @"description": @"Blocking square center Y in natural portrait points"},
              @"r": @{@"type": @"number", @"description": @"Blocking square half-side in points (default 24; square = x±r, y±r)"},
              @"index": @{@"type": @"integer", @"description": @"Blocking square index for update_circle/update_square / remove_circle/remove_square"},
              @"key": @{@"type": @"string", @"description": @"Pref key for set_pref"},
              @"value": @{@"description": @"Pref value for set_pref (boolean or number)"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolTouchGuard(a, e); });

        // ---- TouchInject synthetic touch injection (compiled tweak "TouchInject") ----
        MCPRegisterTool(@"touch_inject",
            @"TouchInject (合成タッチ注入, compiled tweak \"TouchInject\") synthetic system-wide touch injection from SpringBoard (no game injection; KnivesESP stays read-only). Actions: status (includes downFingers/maxDownMs/residualDown/initCleanup, plus physicalActive/physicalTouchCount/physicalFingerIds/physicalDetect/reservedIds/fingerMap for physical-vs-synthetic separation; reserved finger ids: 5=TapSpam, 6=AutoAim, 7=extra, 0=default) | tap {x,y} (down -> wait durationMs (default 30) -> up; always sends up/cancel cleanup on error) | down {x,y} | move {x,y} | up {x,y} | cancel {id optional}: with id cancels that synthetic finger; without id, with all:true, or via cancel_all cancels ONLY currently active synthetic fingers (up+cancel, state reset, never physical fingers, no blind events for inactive ids 0..7) | cancel_all | test_show (shows the orange test box in the screen centre; its label shows 受信 count and last phase/point) | test_hide | test_tap {dx,dy optional offsets inside the test box; reports deliveredToTestView + matchedTestPoint + testView.lastPoint} | test_drag {fromDx,fromDy,toDx,toDy,steps,stepMs; reports movedDelta + deliveredMoved + matchedEndPoint; always releases on failure} | config {senderId, handIndex, handIdentity, includeActive} (A/B defaults: handIndex 99, handIdentity 0x100, includeActive true; pass them explicitly to restore defaults). x,y default to upright logical points (ESP scene coordinates, e.g. 1194x834 landscape on iPad13,4); space: \"upright\" (default) | \"natural\" (natural portrait points) | \"normalized\" (0..1 of the upright display). id = finger index 0..7 (default 0). api: \"auto\" (default; ONLY iohid_local -> iohid_sb, both verified on device) | \"iohid_local\" | \"iohid_sb\" | \"sb_enqueue\" (experimental manual-only, does not deliver); api \"bks_send\" is DISABLED and rejected (it crashed jinsb on iOS 27.2.1). On Inject/load TouchInject sends up+cancel for all synthetic fingers to clear residual downs from earlier sessions. senderId optionally pins the HID sender ID (0 = auto-discover AppleMultitouchDevice registry entry ID). Returns ok, api (used), coords (converted raw HID normalized x/y + natural/upright points + rotation + senderId), error and diagnostics. Logs use [touchinject]. Requires Inject and the TouchInject tweak switch ON (default ON).",
@{@"action": @{@"type": @"string", @"description": @"status, tap, down, move, up, cancel (id given: that synthetic finger; id omitted/all:true: active synthetic fingers only, never physical; no blind 0..7 events), cancel_all, test_show, test_hide, test_tap, test_drag, config (default status)"},
              @"x": @{@"type": @"number", @"description": @"X in the selected space (default upright logical points, ESP scene coordinates)"},
              @"y": @{@"type": @"number", @"description": @"Y in the selected space (default upright logical points, ESP scene coordinates)"},
              @"dx": @{@"type": @"number", @"description": @"test_tap: upright X offset from the test view centre (clamped inside the test rectangle)"},
              @"dy": @{@"type": @"number", @"description": @"test_tap: upright Y offset from the test view centre (clamped inside the test rectangle)"},
              @"fromDx": @{@"type": @"number", @"description": @"test_drag: start X offset from the test view centre (default -60)"},
              @"fromDy": @{@"type": @"number", @"description": @"test_drag: start Y offset from the test view centre (default 0)"},
              @"toDx": @{@"type": @"number", @"description": @"test_drag: end X offset from the test view centre (default 60)"},
              @"toDy": @{@"type": @"number", @"description": @"test_drag: end Y offset from the test view centre (default 0)"},
              @"steps": @{@"type": @"integer", @"description": @"test_drag: number of interpolated move events (default 4, 1..20)"},
              @"stepMs": @{@"type": @"number", @"description": @"test_drag: delay between phases in ms (default 30, 5..1000)"},
              @"space": @{@"type": @"string", @"description": @"upright (default) | natural | normalized"},
              @"durationMs": @{@"type": @"number", @"description": @"Tap down-up hold in ms (default 30, clamped 1..5000)"},
              @"id": @{@"type": @"integer", @"description": @"Finger id 0..7 (default 0 for tap/down/move/up; for cancel, omitting id cancels only currently active synthetic fingers — never physical fingers; IOHID index = id+1, identity = id+3; reserved: 5=TapSpam, 6=AutoAim, 7=extra so synthetic fingers do not collide with physical fingers)"},
              @"all": @{@"type": @"boolean", @"description": @"cancel: true acts like omitting id / cancel_all: cancels only currently active synthetic fingers (never physical fingers, no blind events for inactive ids)"},
@"api": @{@"type": @"string", @"description": @"auto (default; iohid_local -> iohid_sb only) | iohid_local | iohid_sb | sb_enqueue (experimental manual-only; bks_send is disabled and rejected)"},
@"senderId": @{@"type": @"string", @"description": @"Optional override for the HID sender ID (decimal or 0x hex; 0 = auto-discover)"},
@"handIndex": @{@"type": @"integer", @"description": @"Synthetic digitizer hand/collection index (default 99; distinct from the physical hand 0/1; config/status)"},
@"handIdentity": @{@"type": @"integer", @"description": @"Synthetic digitizer hand/collection identity (default 256/0x100; distinct from the physical hand identity 1; config/status)"},
@"includeActive": @{@"type": @"boolean", @"description": @"true (default): every synthetic hand event includes all active synthetic fingers; false: only the changed finger (A/B test)"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolTouchInject(a, e); });

        // ---- TapSpam long-press auto-tap floating button (compiled tweak "TapSpam") ----
        MCPRegisterTool(@"tapspam",
            @"TapSpam (長押し連打ボタン, compiled tweak \"TapSpam\"): floating SpringBoard button (level Alert+15=2015, above TouchGuard/ESP; shown only when enabled) with labels 連打 / 待機 (waiting for long press) / 連打中 / 移動 / 停止 and a small hint sub-label (長押しで連打, wait progress %, 指を離すと停止). While long-pressed it spams random taps strictly inside the button shape at the button's screen position through TouchInject's safe path (iohid_local -> iohid_sb; no game injection). While a physical finger holds the button, the capture window is parked off-screen (so synthetic taps pass through to the game below; the button reappears when the finger is released); simulate hides it temporarily. Release/cancel stops immediately and ALWAYS releases a pending synthetic down per-finger: cancel then up on finger id 5 only, never cancel_all (physical/other fingers untouched). Short press does nothing; drag moves the button and saves pref.TapSpam.x/y (natural points; MCP/status report upright points). Rate: baseRateHz (5..30) ± rateTolerance (0..50%, default 20) capped at maxRateHz (base..40), each tap interval randomised in the band (+ tiny jitterMs kept inside the band; tolerance 0 = fixed interval), tapHoldMs ± small variation. Coordinates randomised per tap inside circle (uniform disk) / rounded / square button of buttonSizePt (44..240, default 72), converted upright and clamped to the screen; lastPoints + measured rate/point spread in status. Actions: status | show | hide | enable {enabled} | config {enabled, x, y, space, center, resetPosition, buttonSizePt/buttonSize, shape(circle|rounded|square), opacity, longPressDelayMs (50..3000, default 250), baseRateHz, maxRateHz, rateTolerance/rateTolerancePct, tapHoldMs (1..200, default 15), jitterMs, dragThresholdPt, maxHoldMs/durationMs (0 = no user limit; hard 60 s safety cap)} | center {x?,y?} | reset | simulate {durationMs (100..10000, default 1500; async simulated hold)} | cancel. status includes button center/size/shape/spamRange, config, counts, measured rate/coordinate stats, lastPoints, holding/spamActive/passThrough, residual fingers (TouchInject downFingers/residualDown), initCleanup, lastError. Logs use [tapspam].",
            @{@"action": @{@"type": @"string", @"description": @"status, show, hide, enable, config, center, reset, simulate, cancel (default status)"},
              @"enabled": @{@"type": @"boolean", @"description": @"enable/show: true to show the button, false to hide it"},
              @"x": @{@"type": @"number", @"description": @"config/center: button centre X (upright logical points unless space natural)"},
              @"y": @{@"type": @"number", @"description": @"config/center: button centre Y (upright logical points unless space natural)"},
              @"space": @{@"type": @"string", @"description": @"config position space: upright (default) | natural"},
              @"center": @{@"type": @"boolean", @"description": @"config: true moves the button to the upright display centre"},
              @"resetPosition": @{@"type": @"boolean", @"description": @"config: true returns the button to the default bottom-right"},
              @"buttonSizePt": @{@"type": @"number", @"description": @"Button/window/hit-test/spam-range size in pt (44..240, default 72); alias buttonSize"},
              @"buttonSize": @{@"type": @"number", @"description": @"Alias of buttonSizePt"},
              @"shape": @{@"type": @"string", @"description": @"circle (uniform disk spam points, default) | rounded | square"},
              @"opacity": @{@"type": @"number", @"description": @"Button opacity 0.15..1.0 (default 0.65)"},
              @"longPressDelayMs": @{@"type": @"number", @"description": @"Hold time before spamming starts (50..3000 ms, default 250)"},
              @"baseRateHz": @{@"type": @"number", @"description": @"Base spam rate (5..30 Hz, default 15; choices 5/8/10/12/15/20/25/30)"},
              @"maxRateHz": @{@"type": @"number", @"description": @"Hard rate cap (base..40 Hz, default 25)"},
              @"rateTolerance": @{@"type": @"number", @"description": @"Rate tolerance percent 0..50 (default 20); each tap interval is randomised in base*(1±tol), capped at maxRateHz"},
              @"rateTolerancePct": @{@"type": @"number", @"description": @"Alias of rateTolerance"},
              @"tapHoldMs": @{@"type": @"number", @"description": @"Synthetic tap down-up hold in ms (1..200, default 15) with small ± variation"},
              @"jitterMs": @{@"type": @"number", @"description": @"Tiny interval jitter in ms (0..10, default 1), kept inside the rate band"},
              @"dragThresholdPt": @{@"type": @"number", @"description": @"Move distance that turns a press into drag (4..50 pt, default 12)"},
              @"maxHoldMs": @{@"type": @"number", @"description": @"Maximum spam duration in ms (0 = no user limit; hard 60 s safety cap); alias durationMs"},
              @"durationMs": @{@"type": @"number", @"description": @"Alias of maxHoldMs in config; simulate: hold duration (100..10000, default 1500)"}},
            @[], ^NSDictionary *(NSDictionary *a, BOOL *e) { return MCPToolTapSpam(a, e); });
    });
}

static NSDictionary *MCPCallTool(NSString *toolName, NSDictionary *arguments, BOOL *isError) {
    MCPRegisterTools();
    MCPToolBlock block = gMCPToolHandlers[toolName];
    if (!block) {
        *isError = YES;
        return MCPResult(MCPErrorDict([NSString stringWithFormat:@"unknown tool: %@", toolName]), YES);
    }
    double t0 = MCPNowMs();
    NSDictionary *payload = nil;
    @try {
        payload = block(arguments ?: @{}, isError);
    } @catch (id e) {
        *isError = YES;
        payload = MCPErrorDict([NSString stringWithFormat:@"tool exception: %@", e]);
    }
    if (!payload) payload = MCPErrorDict(@"tool returned no result");
    double elapsed = MCPNowMs() - t0;
    atomic_fetch_add(&gMCPToolCalls, 1);
    if (*isError) atomic_fetch_add(&gMCPToolErrors, 1);
    int logLevel = app_log_level();
    if (logLevel >= 2) {
        app_log([[NSString stringWithFormat:@"[mcp] tools/call %@ -> %@ (%.0f ms)", toolName, (*isError ? @"error" : @"ok"), elapsed] UTF8String]);
    } else if (*isError) {
        // Tool errors are worth a line, but rate-limited to one per second (hot polling loops stay quiet).
        static pthread_mutex_t errLogLock = PTHREAD_MUTEX_INITIALIZER;
        double now = CFAbsoluteTimeGetCurrent();
        BOOL logNow = NO;
        unsigned long suppressed = 0;
        pthread_mutex_lock(&errLogLock);
        if (now - gMCPLastErrorLogAt >= 1.0) { gMCPLastErrorLogAt = now; suppressed = gMCPErrorLogSuppressed; gMCPErrorLogSuppressed = 0; logNow = YES; }
        else gMCPErrorLogSuppressed++;
        pthread_mutex_unlock(&errLogLock);
        if (logNow) {
            id errText = payload[@"error"];
            NSString *why = [errText isKindOfClass:NSString.class] ? errText : @"";
            if (why.length > 120) why = [[why substringToIndex:120] stringByAppendingString:@"..."];
            app_log([[NSString stringWithFormat:@"[mcp] tools/call %@ -> error (%.0f ms) %@%@", toolName, elapsed, why, suppressed > 0 ? [NSString stringWithFormat:@" [suppressed %lu]", suppressed] : @""] UTF8String]);
        }
    }
    return MCPResult(payload, *isError);
}

#pragma mark - JSON-RPC 2.0

static NSString *MCPJSONRPCError(id requestID, NSInteger code, NSString *message) {
    return MCPJSONString(@{@"jsonrpc": @"2.0", @"id": requestID ?: NSNull.null, @"error": @{@"code": @(code), @"message": message ?: @"error"}});
}

static NSString *MCPHandleOneRequest(NSDictionary *request) {
    BOOL hasID = request[@"id"] != nil;
    id requestID = hasID ? request[@"id"] : NSNull.null;
    NSString *method = [request[@"method"] isKindOfClass:NSString.class] ? request[@"method"] : nil;
    id params = request[@"params"];
    if (!method || !([request[@"jsonrpc"] isEqual:@"2.0"])) {
        if (!hasID) return nil;
        return MCPJSONRPCError(requestID, -32600, @"Invalid Request");
    }
    if ([method hasPrefix:@"notifications/"] || !hasID) return nil;
    id result = nil;
    NSDictionary *errorObject = nil;
    if ([method isEqualToString:@"initialize"]) {
        NSString *protocol = @"2025-06-18";
        if ([params isKindOfClass:NSDictionary.class] && [params[@"protocolVersion"] isKindOfClass:NSString.class]) {
            protocol = params[@"protocolVersion"];
        }
        NSString *version = NSBundle.mainBundle.infoDictionary[@"CFBundleShortVersionString"] ?: @"2.0";
        result = @{
            @"protocolVersion": protocol,
            @"capabilities": @{@"tools": @{@"listChanged": @NO}},
            @"serverInfo": @{@"name": @"jinsb", @"version": [NSString stringWithFormat:@"%@-mcp", version]},
            @"instructions": @"jinsb MCP server (iOS SpringBoard injection + persistent Terminus KRW memory reference + overlay HUD + screenshots + EspDemo + persistent script engine). Call jinsb_status first. Inject/tweaks/overlay/screenshot/script tools need the bridge (run_action inject or the Log tab's Inject button); memory tools need run_exploit or the Log tab's Start KRW button (which also auto-attaches Game when it is running; stop with stop_exploit / Stop KRW before closing the app). Write gate is OFF by default (write_gate {enabled:true} runs a self-test). HUD: overlay_show, hud_clear, hud_rect/hud_line/hud_text/hud_circle, hud_commit, hud_status, screenshot. Memory: list_processes, attach, list_regions, read_memory, get_value, scan_number, get_results, clear_results, write_gate, set_value. EspDemo (dummy): esp_demo, esp_demo_status. Persistent scripts (mem read-only + overlay canvas APIs; ESP is a script: Knives Out ESP): script_load, script_eval, script_status, script_stop.",
        };
    } else if ([method isEqualToString:@"ping"]) {
        result = @{};
    } else if ([method isEqualToString:@"tools/list"]) {
        MCPRegisterTools();
        result = @{@"tools": [gMCPToolDefs copy]};
    } else if ([method isEqualToString:@"tools/call"]) {
        if (![params isKindOfClass:NSDictionary.class] || ![params[@"name"] isKindOfClass:NSString.class]) {
            errorObject = @{@"code": @-32602, @"message": @"Invalid params"};
        } else {
            NSString *toolName = params[@"name"];
            NSDictionary *arguments = [params[@"arguments"] isKindOfClass:NSDictionary.class] ? params[@"arguments"] : @{};
            BOOL isError = NO;
            result = MCPCallTool(toolName, arguments, &isError);
        }
    } else {
        errorObject = @{@"code": @-32601, @"message": [NSString stringWithFormat:@"Method not found: %@", method]};
    }
    if (errorObject) return MCPJSONString(@{@"jsonrpc": @"2.0", @"id": requestID ?: NSNull.null, @"error": errorObject});
    return MCPJSONString(@{@"jsonrpc": @"2.0", @"id": requestID ?: NSNull.null, @"result": result ?: @{}});
}

NSString *JinsbMCPHandleJSONRPC(NSString *body) {
    NSData *data = [body dataUsingEncoding:NSUTF8StringEncoding];
    NSError *parseError = nil;
    id object = data ? [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingFragmentsAllowed error:&parseError] : nil;
    if (!object) return MCPJSONRPCError(nil, -32700, @"Parse error");
    if ([object isKindOfClass:NSArray.class]) {
        NSArray *batch = object;
        if (batch.count == 0) return MCPJSONRPCError(nil, -32600, @"Invalid Request");
        NSMutableArray *responses = [NSMutableArray array];
        for (id item in batch) {
            if (![item isKindOfClass:NSDictionary.class]) {
                NSString *err = MCPJSONRPCError(nil, -32600, @"Invalid Request");
                if (err) [responses addObject:err];
                continue;
            }
            NSString *resp = MCPHandleOneRequest(item);
            if (resp) [responses addObject:resp];
        }
        if (!responses.count) return nil;
        return [@"[" stringByAppendingString:[[responses componentsJoinedByString:@","] stringByAppendingString:@"]"]];
    }
    if (![object isKindOfClass:NSDictionary.class]) return MCPJSONRPCError(nil, -32600, @"Invalid Request");
    return MCPHandleOneRequest(object);
}

#pragma mark - HTTP server

static int MCPWriteAll(int fd, const void *buffer, size_t length) {
    const uint8_t *bytes = buffer;
    size_t done = 0;
    while (done < length) {
        ssize_t written = send(fd, bytes + done, length - done, 0);
        if (written < 0) { if (errno == EINTR) continue; return -1; }
        if (written == 0) return -1;
        done += (size_t)written;
    }
    return 0;
}

static BOOL MCPTokensEqual(NSString *expected, NSString *provided) {
    if (!expected.length || !provided.length) return NO;
    NSData *a = [expected dataUsingEncoding:NSUTF8StringEncoding];
    NSData *b = [provided dataUsingEncoding:NSUTF8StringEncoding];
    if (a.length != b.length) return NO;
    const uint8_t *pa = a.bytes, *pb = b.bytes;
    uint8_t diff = 0;
    for (NSUInteger i = 0; i < a.length; ++i) diff |= (uint8_t)(pa[i] ^ pb[i]);
    return diff == 0;
}

static NSString *MCPURLDecode(NSString *s) {
    if (!s.length) return @"";
    NSData *d = [s dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *b = d.bytes;
    NSMutableData *o = [NSMutableData dataWithLength:d.length];
    uint8_t *p = o.mutableBytes;
    NSUInteger n = 0;
    for (NSUInteger i = 0; i < d.length; i++) {
        if (b[i] == '%' && i + 2 < d.length) {
            int hi = b[i + 1], lo = b[i + 2];
            hi = hi >= '0' && hi <= '9' ? hi - '0' : hi >= 'a' && hi <= 'f' ? hi - 'a' + 10 : hi >= 'A' && hi <= 'F' ? hi - 'A' + 10 : -1;
            lo = lo >= '0' && lo <= '9' ? lo - '0' : lo >= 'a' && lo <= 'f' ? lo - 'a' + 10 : lo >= 'A' && lo <= 'F' ? lo - 'A' + 10 : -1;
            if (hi >= 0 && lo >= 0) { p[n++] = (uint8_t)((hi << 4) | lo); i += 2; continue; }
        }
        if (b[i] == '+') { p[n++] = ' '; continue; }
        p[n++] = b[i];
    }
    [o setLength:n];
    return [[NSString alloc] initWithData:o encoding:NSUTF8StringEncoding] ?: s;
}

typedef struct {
    int listenFD;
    __unsafe_unretained JinsbMCP *server;
    NSUInteger generation;
} MCPAcceptArgs;

typedef struct {
    int fd;
    __unsafe_unretained JinsbMCP *server;
} MCPClientArgs;

@interface JinsbMCP ()
@property (nonatomic, readwrite, getter=isRunning) BOOL running;
@property (nonatomic, readwrite) uint16_t port;
@property (nonatomic, copy, readwrite) NSString *token;
@property (nonatomic, assign) int listenFD;
@property (nonatomic, assign) NSUInteger generation;
@property (nonatomic, strong) NSLock *stateLock;
- (void)acceptLoopWithFD:(int)fd generation:(NSUInteger)generation;
- (BOOL)isCurrentFD:(int)fd generation:(NSUInteger)generation;
- (void)handleClient:(int)client;
@end

static void *MCPAcceptThreadMain(void *arg) {
    @autoreleasepool {
        MCPAcceptArgs *context = (MCPAcceptArgs *)arg;
        int fd = context->listenFD;
        JinsbMCP *server = context->server;
        NSUInteger generation = context->generation;
        free(context);
        [server acceptLoopWithFD:fd generation:generation];
    }
    return NULL;
}

static void *MCPClientThreadMain(void *arg) {
    @autoreleasepool {
        MCPClientArgs *context = (MCPClientArgs *)arg;
        int fd = context->fd;
        JinsbMCP *server = context->server;
        free(context);
        [server handleClient:fd];
        close(fd);
        atomic_fetch_sub(&gMCPClients, 1);
    }
    return NULL;
}

static NSString *MCPLocalIPv4AddressText(void) {
    struct ifaddrs *interfaces = NULL;
    if (getifaddrs(&interfaces) != 0 || !interfaces) return @"127.0.0.1";
    NSString *fallback = nil, *preferred = nil;
    for (struct ifaddrs *entry = interfaces; entry; entry = entry->ifa_next) {
        if (!entry->ifa_addr || entry->ifa_addr->sa_family != AF_INET) continue;
        if ((entry->ifa_flags & IFF_LOOPBACK) != 0) continue;
        if ((entry->ifa_flags & IFF_UP) == 0) continue;
        char address[INET_ADDRSTRLEN] = {0};
        struct sockaddr_in *sa = (struct sockaddr_in *)entry->ifa_addr;
        if (!inet_ntop(AF_INET, &sa->sin_addr, address, sizeof(address))) continue;
        NSString *text = [NSString stringWithUTF8String:address];
        if (!text.length) continue;
        if (entry->ifa_name && strcmp(entry->ifa_name, "en0") == 0) { preferred = text; break; }
        if (!fallback) fallback = text;
    }
    freeifaddrs(interfaces);
    return preferred ?: fallback ?: @"127.0.0.1";
}

static NSArray<NSString *> *MCPLocalIPv4Addresses(void) {
    struct ifaddrs *interfaces = NULL;
    if (getifaddrs(&interfaces) != 0 || !interfaces) return @[];
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    for (struct ifaddrs *entry = interfaces; entry; entry = entry->ifa_next) {
        if (!entry->ifa_addr || entry->ifa_addr->sa_family != AF_INET) continue;
        if ((entry->ifa_flags & IFF_LOOPBACK) != 0) continue;
        if ((entry->ifa_flags & IFF_UP) == 0) continue;
        char address[INET_ADDRSTRLEN] = {0};
        struct sockaddr_in *sa = (struct sockaddr_in *)entry->ifa_addr;
        if (!inet_ntop(AF_INET, &sa->sin_addr, address, sizeof(address))) continue;
        NSString *text = [NSString stringWithUTF8String:address];
        if (!text.length || [out containsObject:text]) continue;
        if (entry->ifa_name && strcmp(entry->ifa_name, "en0") == 0 && out.count) [out insertObject:text atIndex:0];
        else [out addObject:text];
    }
    freeifaddrs(interfaces);
    return out;
}

@implementation JinsbMCP

+ (instancetype)shared {
    static JinsbMCP *server;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ server = [[JinsbMCP alloc] init]; });
    return server;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _stateLock = [NSLock new];
        _listenFD = -1;
        _port = 8765;
        uint8_t randomBytes[16] = {0};
        arc4random_buf(randomBytes, sizeof(randomBytes));
        NSMutableString *token = [NSMutableString stringWithCapacity:32];
        for (int i = 0; i < 16; ++i) [token appendFormat:@"%02x", randomBytes[i]];
        _token = [token copy];
    }
    return self;
}

+ (NSString *)localIPv4Address {
    return MCPLocalIPv4AddressText();
}

- (NSArray<NSString *> *)urls {
    if (!self.running) return @[];
    uint16_t port = self.port ?: 8765;
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    for (NSString *ip in MCPLocalIPv4Addresses()) {
        [out addObject:[NSString stringWithFormat:@"http://%@:%u/mcp", ip, (unsigned)port]];
    }
    return out;
}

- (NSString *)primaryURL {
    uint16_t port = self.port ?: 8765;
    NSString *url = [self.urls firstObject];
    return url.length ? url : [NSString stringWithFormat:@"http://<device-ip>:%u/mcp", (unsigned)port];
}

- (NSString *)screenshotURL {
    uint16_t port = self.port ?: 8765;
    NSString *url = [self.urls firstObject];
    if (url.length) return [url stringByReplacingOccurrencesOfString:@"/mcp" withString:@"/screenshot.png"];
    return [NSString stringWithFormat:@"http://<device-ip>:%u/screenshot.png", (unsigned)port];
}

- (NSString *)uiText {
    if (!self.running) return @"MCP server: off";
    NSArray<NSString *> *urls = [self urls];
    NSString *url = urls.count ? [urls componentsJoinedByString:@"  "] : [NSString stringWithFormat:@"http://<device-ip>:%u/mcp", (unsigned)self.port];
    NSString *shot = [urls.count ? urls.firstObject : @"" stringByReplacingOccurrencesOfString:@"/mcp" withString:@"/screenshot.png"];
    return [NSString stringWithFormat:@"MCP  %@  (POST, Bearer / X-API-Key)\nToken %@%@", url, self.token,
            shot.length ? [NSString stringWithFormat:@"   Shot %@", shot] : @""];
}

- (NSString *)usageText {
    return [NSString stringWithFormat:@"jinsb MCP server\nEndpoint: POST %@\nAuth: Authorization: Bearer <token> or X-API-Key: <token>\nScreenshot: GET %@\nJSON-RPC 2.0: initialize, ping, tools/list, tools/call; notifications get HTTP 204.\n",
            [self primaryURL], [self screenshotURL]];
}

- (void)startIfNeeded {
    NSArray<NSString *> *args = NSProcessInfo.processInfo.arguments;
    if ([args containsObject:@"nomcp"] || [args containsObject:@"nohttp"] || [args containsObject:@"mcp=off"] || [args containsObject:@"http=off"]) {
        app_log("[mcp] server disabled by launch argument (nomcp/nohttp/mcp=off/http=off)");
        return;
    }
    uint16_t wanted = 8765;
    for (NSString *a in args) {
        if ([a hasPrefix:@"mcpport="]) {
            int p = atoi([a substringFromIndex:8].UTF8String);
            if (p > 0 && p < 65536) wanted = (uint16_t)p;
        }
    }
    [self.stateLock lock];
    @try {
        if (self.running) return;
        int fd = socket(AF_INET, SOCK_STREAM, 0);
        if (fd < 0) { app_log([[NSString stringWithFormat:@"[mcp] socket() failed: %s", strerror(errno)] UTF8String]); return; }
        int reuse = 1;
        setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &reuse, sizeof(reuse));
        struct sockaddr_in addr = {0};
        addr.sin_len = sizeof(addr);
        addr.sin_family = AF_INET;
        addr.sin_addr.s_addr = htonl(INADDR_ANY);
        addr.sin_port = htons(wanted);
        if (wanted == 0 || bind(fd, (struct sockaddr *)&addr, sizeof(addr)) != 0) {
            if (wanted != 0) close(fd);
            fd = socket(AF_INET, SOCK_STREAM, 0);
            if (fd < 0) { app_log("[mcp] socket() failed for ephemeral port"); return; }
            setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &reuse, sizeof(reuse));
            memset(&addr, 0, sizeof(addr));
            addr.sin_len = sizeof(addr);
            addr.sin_family = AF_INET;
            addr.sin_addr.s_addr = htonl(INADDR_ANY);
            addr.sin_port = htons(0);
            if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) != 0) {
                app_log([[NSString stringWithFormat:@"[mcp] bind failed (port %u: %s; ephemeral: %s)", (unsigned)wanted, strerror(errno), strerror(errno)] UTF8String]);
                close(fd);
                return;
            }
            struct sockaddr_in bound = {0};
            socklen_t blen = sizeof(bound);
            if (getsockname(fd, (struct sockaddr *)&bound, &blen) != 0) {
                app_log("[mcp] getsockname failed after ephemeral bind");
                close(fd);
                return;
            }
            addr.sin_port = bound.sin_port;
        }
        if (listen(fd, 16) != 0) {
            app_log([[NSString stringWithFormat:@"[mcp] listen() failed: %s", strerror(errno)] UTF8String]);
            close(fd);
            return;
        }
        uint16_t actualPort = ntohs(addr.sin_port);
        self.listenFD = fd;
        self.port = actualPort;
        self.running = YES;
        self.generation = self.generation + 1;
        NSUInteger generation = self.generation;
        MCPAcceptArgs *context = (MCPAcceptArgs *)malloc(sizeof(*context));
        if (!context) { self.running = NO; self.listenFD = -1; close(fd); return; }
        context->listenFD = fd;
        context->server = self;
        context->generation = generation;
        pthread_attr_t attributes;
        pthread_attr_init(&attributes);
        pthread_attr_setdetachstate(&attributes, PTHREAD_CREATE_DETACHED);
        pthread_t thread;
        int created = pthread_create(&thread, &attributes, MCPAcceptThreadMain, context);
        pthread_attr_destroy(&attributes);
        if (created != 0) {
            free(context);
            self.running = NO;
            self.listenFD = -1;
            close(fd);
            app_log("[mcp] pthread_create failed for accept thread");
            return;
        }
        NSString *displayURL = [self primaryURL];
        NSString *logLine = [NSString stringWithFormat:@"[mcp] server listening on %@ (0.0.0.0:%u) token=%@", displayURL, (unsigned)actualPort, self.token];
        app_log(logLine.UTF8String);
    } @finally {
        [self.stateLock unlock];
    }
}

- (void)stop {
    [self.stateLock lock];
    BOOL wasRunning = self.running;
    self.running = NO;
    self.generation = self.generation + 1;
    int fd = self.listenFD;
    self.listenFD = -1;
    [self.stateLock unlock];
    if (fd >= 0) { shutdown(fd, SHUT_RDWR); close(fd); }
    if (wasRunning) app_log("[mcp] server stopped");
}

- (BOOL)isCurrentFD:(int)fd generation:(NSUInteger)generation {
    [self.stateLock lock];
    @try { return self.running && self.listenFD == fd && self.generation == generation; }
    @finally { [self.stateLock unlock]; }
}

- (void)acceptLoopWithFD:(int)listenFD generation:(NSUInteger)generation {
    for (;;) {
        @autoreleasepool {
            if (![self isCurrentFD:listenFD generation:generation]) break;
            struct sockaddr_in clientAddress = {0};
            socklen_t clientLength = sizeof(clientAddress);
            int client = accept(listenFD, (struct sockaddr *)&clientAddress, &clientLength);
            if (client < 0) {
                if (errno == EINTR) continue;
                if (![self isCurrentFD:listenFD generation:generation]) break;
                usleep(50000);
                continue;
            }
            struct timeval recvTimeout = {.tv_sec = 15, .tv_usec = 0};
            struct timeval sendTimeout = {.tv_sec = 300, .tv_usec = 0};
            int noSigPipe = 1;
            setsockopt(client, SOL_SOCKET, SO_NOSIGPIPE, &noSigPipe, sizeof(noSigPipe));
            setsockopt(client, SOL_SOCKET, SO_RCVTIMEO, &recvTimeout, sizeof(recvTimeout));
            setsockopt(client, SOL_SOCKET, SO_SNDTIMEO, &sendTimeout, sizeof(sendTimeout));
            if (atomic_fetch_add(&gMCPClients, 1) >= kMCPMaxClients) {
                atomic_fetch_sub(&gMCPClients, 1);
                close(client);
                continue;
            }
            MCPClientArgs *args = (MCPClientArgs *)malloc(sizeof(*args));
            if (!args) { atomic_fetch_sub(&gMCPClients, 1); close(client); continue; }
            args->fd = client;
            args->server = self;
            pthread_attr_t attributes;
            pthread_attr_init(&attributes);
            pthread_attr_setdetachstate(&attributes, PTHREAD_CREATE_DETACHED);
            pthread_t thread;
            int created = pthread_create(&thread, &attributes, MCPClientThreadMain, args);
            pthread_attr_destroy(&attributes);
            if (created != 0) { free(args); atomic_fetch_sub(&gMCPClients, 1); close(client); }
        }
    }
}

- (void)sendResponse:(int)client status:(int)status reason:(NSString *)reason contentType:(NSString *)contentType body:(NSData *)body extraHeaders:(NSString *)extraHeaders {
    NSMutableString *headers = [NSMutableString stringWithFormat:@"HTTP/1.1 %d %@\r\nContent-Length: %lu\r\nConnection: close\r\n", status, reason, (unsigned long)body.length];
    if (contentType.length) [headers appendFormat:@"Content-Type: %@\r\n", contentType];
    if (extraHeaders.length) [headers appendString:extraHeaders];
    [headers appendString:@"\r\n"];
    NSData *headerData = [headers dataUsingEncoding:NSUTF8StringEncoding];
    MCPWriteAll(client, headerData.bytes, headerData.length);
    if (body.length) MCPWriteAll(client, body.bytes, body.length);
}

- (void)handleClient:(int)client {
    NSMutableData *requestData = [NSMutableData data];
    uint8_t buffer[4096];
    NSData *headerTerminator = [@"\r\n\r\n" dataUsingEncoding:NSASCIIStringEncoding];
    NSRange headerRange = NSMakeRange(NSNotFound, 0);
    while (requestData.length <= kMCPMaxHeaderBytes) {
        ssize_t received = recv(client, buffer, sizeof(buffer), 0);
        if (received <= 0) return;
        [requestData appendBytes:buffer length:(NSUInteger)received];
        headerRange = [requestData rangeOfData:headerTerminator options:0 range:NSMakeRange(0, requestData.length)];
        if (headerRange.location != NSNotFound) break;
    }
    if (headerRange.location == NSNotFound) {
        NSData *body = [@"{\"error\":\"bad request\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:400 reason:@"Bad Request" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSData *headerData = [requestData subdataWithRange:NSMakeRange(0, headerRange.location)];
    NSString *headerText = [[NSString alloc] initWithData:headerData encoding:NSUTF8StringEncoding];
    if (!headerText) headerText = [[NSString alloc] initWithData:headerData encoding:NSISOLatin1StringEncoding];
    NSArray<NSString *> *lines = [headerText componentsSeparatedByString:@"\r\n"];
    if (lines.count == 0) {
        NSData *body = [@"{\"error\":\"bad request\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:400 reason:@"Bad Request" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSArray<NSString *> *requestLine = [lines[0] componentsSeparatedByString:@" "];
    if (requestLine.count < 2) {
        NSData *body = [@"{\"error\":\"bad request\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:400 reason:@"Bad Request" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSString *method = requestLine[0];
    NSString *fullPath = requestLine.count >= 3 ? requestLine[1] : @"/";
    NSString *path = fullPath;
    NSString *query = @"";
    NSRange queryRange = [path rangeOfString:@"?"];
    if (queryRange.location != NSNotFound) {
        query = [path substringFromIndex:queryRange.location + 1];
        path = [path substringToIndex:queryRange.location];
    }
    NSMutableDictionary<NSString *, NSString *> *headers = [NSMutableDictionary dictionary];
    for (NSUInteger i = 1; i < lines.count; ++i) {
        NSRange colon = [lines[i] rangeOfString:@":"];
        if (colon.location == NSNotFound) continue;
        NSString *key = [[lines[i] substringToIndex:colon.location] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]].lowercaseString;
        NSString *value = [[lines[i] substringFromIndex:colon.location + 1] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        if (key.length) headers[key] = value;
    }
    NSString *expectHeader = headers[@"expect"];
    if (expectHeader && [expectHeader caseInsensitiveCompare:@"100-continue"] == NSOrderedSame) {
        MCPWriteAll(client, "HTTP/1.1 100 Continue\r\n\r\n", 25);
    }
    NSUInteger contentLength = (NSUInteger)[headers[@"content-length"] integerValue];
    if (contentLength > kMCPMaxBodyBytes) {
        NSData *body = [@"{\"error\":\"payload too large\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:413 reason:@"Payload Too Large" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSUInteger bodyStart = headerRange.location + headerRange.length;
    NSMutableData *bodyData = [NSMutableData data];
    if (requestData.length > bodyStart) {
        [bodyData appendData:[requestData subdataWithRange:NSMakeRange(bodyStart, requestData.length - bodyStart)]];
    }
    while (bodyData.length < contentLength) {
        ssize_t received = recv(client, buffer, MIN(sizeof(buffer), contentLength - bodyData.length), 0);
        if (received <= 0) break;
        [bodyData appendBytes:buffer length:(NSUInteger)received];
    }
    if (bodyData.length > contentLength) [bodyData setLength:contentLength];

    if ([method isEqualToString:@"OPTIONS"]) {
        [self sendResponse:client status:204 reason:@"No Content" contentType:nil body:[NSData data] extraHeaders:@"Allow: GET, POST, OPTIONS\r\n"];
        return;
    }

    // Authentication: Authorization: Bearer <token> or X-API-Key: <token>; ?token= for GET helpers.
    NSString *authorization = headers[@"authorization"];
    NSString *provided = nil;
    if ([authorization.lowercaseString hasPrefix:@"bearer "]) {
        provided = [[authorization substringFromIndex:7] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    }
    if (!provided.length) provided = [headers[@"x-api-key"] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    if (!provided.length && [method isEqualToString:@"GET"] && query.length) {
        for (NSString *pair in [query componentsSeparatedByString:@"&"]) {
            NSRange eq = [pair rangeOfString:@"="];
            if (eq.location == NSNotFound) continue;
            if ([[pair substringToIndex:eq.location] isEqualToString:@"token"]) {
                provided = MCPURLDecode([pair substringFromIndex:eq.location + 1]);
                break;
            }
        }
    }
    if (!MCPTokensEqual(self.token, provided)) {
        NSData *body = [@"{\"error\":\"unauthorized\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:401 reason:@"Unauthorized" contentType:@"application/json" body:body extraHeaders:@"WWW-Authenticate: Bearer\r\n"];
        return;
    }

    if ([method isEqualToString:@"GET"] && ([path isEqualToString:@"/"] || [path isEqualToString:@"/mcp"])) {
        if ([path isEqualToString:@"/mcp"]) {
            NSData *body = [@"{\"error\":\"use POST /mcp with JSON-RPC 2.0\"}" dataUsingEncoding:NSUTF8StringEncoding];
            [self sendResponse:client status:405 reason:@"Method Not Allowed" contentType:@"application/json" body:body extraHeaders:@"Allow: POST, OPTIONS\r\n"];
            return;
        }
        NSData *body = [[self usageText] dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:200 reason:@"OK" contentType:@"text/plain; charset=utf-8" body:body extraHeaders:nil];
        return;
    }
    if ([method isEqualToString:@"GET"] && ([path isEqualToString:@"/screenshot.png"] || [path isEqualToString:@"/screenshot"])) {
        NSString *error = nil;
        NSData *png = MCPCaptureScreenPNG(0, 0, nil, 0, 0, &error);
        if (!png) {
            NSDictionary *err = MCPErrorDict(error ?: @"screenshot failed");
            NSData *body = [MCPJSONString(err) dataUsingEncoding:NSUTF8StringEncoding] ?: [NSData data];
            [self sendResponse:client status:502 reason:@"Bad Gateway" contentType:@"application/json" body:body extraHeaders:nil];
            return;
        }
        [self sendResponse:client status:200 reason:@"OK" contentType:@"image/png" body:png extraHeaders:@"Cache-Control: no-store\r\n"];
        return;
    }
    if (![method isEqualToString:@"POST"] || ![path isEqualToString:@"/mcp"]) {
        NSData *body = [@"{\"error\":\"not found\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:404 reason:@"Not Found" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSString *requestBody = [[NSString alloc] initWithData:bodyData encoding:NSUTF8StringEncoding];
    if (!requestBody) {
        NSData *body = [@"{\"error\":\"invalid utf-8\"}" dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:400 reason:@"Bad Request" contentType:@"application/json" body:body extraHeaders:nil];
        return;
    }
    NSString *responseBody = nil;
    @try {
        responseBody = JinsbMCPHandleJSONRPC(requestBody);
    } @catch (NSException *exception) {
        app_log([[NSString stringWithFormat:@"[mcp] handler exception: %@", exception] UTF8String]);
        responseBody = @"{\"jsonrpc\":\"2.0\",\"id\":null,\"error\":{\"code\":-32603,\"message\":\"Internal error\"}}";
    }
    if (!responseBody) {
        [self sendResponse:client status:204 reason:@"No Content" contentType:nil body:[NSData data] extraHeaders:nil];
        return;
    }
    NSString *accept = headers[@"accept"].lowercaseString ?: @"";
    BOOL wantsSSE = [accept containsString:@"text/event-stream"] && ![accept containsString:@"application/json"];
    if (wantsSSE) {
        NSString *sse = [NSString stringWithFormat:@"event: message\ndata: %@\n\n", responseBody];
        NSData *body = [sse dataUsingEncoding:NSUTF8StringEncoding];
        [self sendResponse:client status:200 reason:@"OK" contentType:@"text/event-stream" body:body extraHeaders:@"Cache-Control: no-store\r\n"];
        return;
    }
    NSData *body = [responseBody dataUsingEncoding:NSUTF8StringEncoding];
    [self sendResponse:client status:200 reason:@"OK" contentType:@"application/json; charset=utf-8" body:body extraHeaders:@"Cache-Control: no-store\r\n"];
}

@end
