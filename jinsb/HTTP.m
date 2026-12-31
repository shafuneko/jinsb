// HTTP.m - small LAN HTTP server of jinsb for remote feasibility tests (see HTTP.h).
//
// This app cannot be attached to with lldb or a shell on a stock device; the owner runs it from a Mac/PC on the same
// network. A tiny POSIX-socket HTTP server (one detached pthread per connection) exposes the log, the state of the
// bootstrap and a few test actions. It is independent of the injection: /ping, /status and /logs work before Inject.
#import "HTTP.h"
#import "Bridge.h"
#import "Inject.h"
#import "ViewController.h"
#import "Feasibility.h"
#import <UIKit/UIKit.h>
#include <arpa/inet.h>
#include <errno.h>
#include <ifaddrs.h>
#include <net/if.h>
#include <netinet/in.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/sysctl.h>
#include <sys/time.h>
#include <unistd.h>

extern void mw_openInWindow(NSString *bundleID) __attribute__((weak_import));      // MilkyWay tweak (Tweak.x)

static int g_http_fd = -1;
static uint16_t g_http_port = 8765;
static char g_http_token[33];
static BOOL g_http_running = NO;
static _Atomic unsigned long g_http_requests;
static NSString *g_http_last_action;
static NSObject *g_http_lock;

// ---------------- helpers ----------------
static NSString *http_version(void) {
    NSString *v = [NSBundle.mainBundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"];
    NSString *b = [NSBundle.mainBundle objectForInfoDictionaryKey:@"CFBundleVersion"];
    return b.length ? [NSString stringWithFormat:@"%@ (%@)", v ?: @"?", b] : (v ?: @"?");
}

static NSString *http_machine(void) {
    char m[64] = {0}; size_t n = sizeof m - 1; sysctlbyname("hw.machine", m, &n, NULL, 0); return @(m);
}

static NSData *http_json_data(id obj) {
    if (![NSJSONSerialization isValidJSONObject:obj]) obj = @{ @"ok": @NO, @"error": @"internal: response is not JSON" };
    NSData *d = [NSJSONSerialization dataWithJSONObject:obj options:0 error:NULL];
    return d ?: [@"{\"ok\":false,\"error\":\"json encoding failed\"}" dataUsingEncoding:NSUTF8StringEncoding];
}

static BOOL http_send_all(int fd, const void *buf, size_t len) {
    const uint8_t *p = buf; size_t off = 0;
    while (off < len) {
        ssize_t n = send(fd, p + off, len - off, 0);
        if (n <= 0) { if (n < 0 && errno == EINTR) continue; return NO; }
        off += (size_t)n;
    }
    return YES;
}

static void http_respond(int fd, int code, const char *reason, NSString *type, NSData *body) {
    NSString *h = [NSString stringWithFormat:@"HTTP/1.1 %d %s\r\nContent-Type: %@\r\nContent-Length: %lu\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n",
                   code, reason, type, (unsigned long)body.length];
    NSData *hd = [h dataUsingEncoding:NSUTF8StringEncoding];
    if (!http_send_all(fd, hd.bytes, hd.length)) return;
    if (body.length) http_send_all(fd, body.bytes, body.length);
}

static void http_json(int fd, int code, const char *reason, id obj) {
    http_respond(fd, code, reason, @"application/json; charset=utf-8", http_json_data(obj));
}

static void http_text(int fd, int code, const char *reason, NSString *text) {
    NSData *b = [text dataUsingEncoding:NSUTF8StringEncoding] ?: [NSData data];
    http_respond(fd, code, reason, @"text/plain; charset=utf-8", b);
}

// ---------------- URLs / token ----------------
static int http_bind(uint16_t port) {
    int fd = socket(AF_INET, SOCK_STREAM, 0); if (fd < 0) return -1;
    int one = 1; setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    struct sockaddr_in a; memset(&a, 0, sizeof a);
    a.sin_family = AF_INET; a.sin_port = htons(port); a.sin_addr.s_addr = htonl(INADDR_ANY);
    if (bind(fd, (struct sockaddr *)&a, sizeof a) != 0 || listen(fd, 16) != 0) { close(fd); return -1; }
    return fd;
}

NSArray<NSString *> *http_urls(void) {
    if (!g_http_running) return @[];
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    struct ifaddrs *ifa = NULL; if (getifaddrs(&ifa) != 0) return @[];
    for (struct ifaddrs *p = ifa; p; p = p->ifa_next) {
        if (!p->ifa_addr || p->ifa_addr->sa_family != AF_INET) continue;
        if (!(p->ifa_flags & IFF_UP) || (p->ifa_flags & IFF_LOOPBACK)) continue;
        char buf[INET_ADDRSTRLEN]; struct sockaddr_in *sin = (struct sockaddr_in *)(void *)p->ifa_addr;
        if (!inet_ntop(AF_INET, &sin->sin_addr, buf, sizeof buf)) continue;
        NSString *u = [NSString stringWithFormat:@"http://%s:%u", buf, g_http_port];
        if ([out containsObject:u]) continue;
        if (p->ifa_name && !strcmp(p->ifa_name, "en0") && out.count) [out insertObject:u atIndex:0]; else [out addObject:u];
    }
    freeifaddrs(ifa);
    return out;
}

NSString *http_url(void) {
    if (!g_http_running) return @"-";
    NSString *u = [http_urls() firstObject];
    return u.length ? u : [NSString stringWithFormat:@"http://<device-ip>:%u", g_http_port];
}

NSString *http_token(void) { return g_http_running ? @(g_http_token) : @""; }
BOOL http_is_running(void) { return g_http_running; }

NSString *http_ui_text(void) {
    if (!g_http_running) return @"HTTP server: off";
    NSArray<NSString *> *urls = http_urls();
    NSString *u = urls.count ? [urls componentsJoinedByString:@"  "] : [NSString stringWithFormat:@"http://<device-ip>:%u", g_http_port];
    return [NSString stringWithFormat:@"HTTP  %@\nToken %@  (Authorization: Bearer <token>)", u, http_token()];
}

// ---------------- actions that need the tweak queue ----------------
// Runs block() on rl_tweak_queue() (where tweak code and its calls into SpringBoard belong) and waits for its result.
static NSDictionary *http_on_tweak_queue(NSDictionary *(^block)(void), NSTimeInterval timeout) {
    if (!g_rl_ready) return @{ @"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first" };
    if (!block) return @{ @"ok": @NO, @"error": @"no block" };
    __block NSDictionary *result = nil;
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    dispatch_async(rl_tweak_queue(), ^{
        @try { result = block(); }
        @catch (id e) { result = @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"exception: %@", e] }; }
        dispatch_semaphore_signal(sem);
    });
    if (dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeout * NSEC_PER_SEC)))) return @{ @"ok": @NO, @"error": @"timeout waiting for the tweak queue" };
    return result ?: @{ @"ok": @YES };
}

// ---------------- request parsing ----------------
static NSString *http_url_decode(NSString *s) {
    if (!s.length) return @"";
    NSData *d = [s dataUsingEncoding:NSUTF8StringEncoding]; const uint8_t *b = d.bytes; NSMutableData *o = [NSMutableData dataWithLength:d.length]; uint8_t *p = o.mutableBytes; NSUInteger n = 0;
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

static NSDictionary<NSString *, NSString *> *http_parse_query(NSString *q) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary]; if (!q.length) return d;
    for (NSString *pair in [q componentsSeparatedByString:@"&"]) {
        if (!pair.length) continue;
        NSRange eq = [pair rangeOfString:@"="];
        NSString *k = eq.location == NSNotFound ? pair : [pair substringToIndex:eq.location];
        NSString *v = eq.location == NSNotFound ? @"" : [pair substringFromIndex:eq.location + 1];
        d[http_url_decode(k)] = http_url_decode(v);
    }
    return d;
}

static BOOL http_auth_ok(NSDictionary<NSString *, NSString *> *headers, NSDictionary<NSString *, NSString *> *query) {
    if (!g_http_running || !g_http_token[0]) return NO;
    NSString *want = @(g_http_token), *auth = headers[@"authorization"];
    if ([auth isKindOfClass:NSString.class]) {
        if ([auth isEqualToString:want]) return YES;
        if ([auth hasPrefix:@"Bearer "] && [[auth substringFromIndex:7] isEqualToString:want]) return YES;
    }
    NSString *x = headers[@"x-feas-token"]; if ([x isKindOfClass:NSString.class] && [x isEqualToString:want]) return YES;
    NSString *qt = query[@"token"]; if ([qt isKindOfClass:NSString.class] && [qt isEqualToString:want]) return YES;
    return NO;
}

// ---------------- handlers ----------------
static NSDictionary *http_status(BOOL hooks) {
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    UIDevice *dev = UIDevice.currentDevice;
    d[@"ok"] = @YES;
    d[@"app"] = @{
        @"bundle": NSBundle.mainBundle.bundleIdentifier ?: @"", @"version": http_version(), @"pid": @(getpid()),
        @"device": http_machine(), @"system": [NSString stringWithFormat:@"%@ %@", dev.systemName, dev.systemVersion],
        @"http_urls": http_urls() ?: @[], @"http_port": @(g_http_port), @"requests": @(atomic_load(&g_http_requests)),
    };
    d[@"bootstrap"] = inj_status() ?: @{};
    NSMutableDictionary *bridge = [NSMutableDictionary dictionary];
    bridge[@"ready"] = @(g_rl_ready != 0);
    bridge[@"keepalive"] = @(g_rl_keepalive != 0);
    if (g_rl_ready && hooks) bridge[@"hooks"] = rl_hook_stats() ?: @"";
    d[@"bridge"] = bridge;
    NSMutableArray *names = [NSMutableArray array];
    for (NSString *name in rl_tweak_names()) [names addObject:@{ @"name": name, @"on": @(rl_tweak_on(name)) }];
    d[@"tweaks"] = names;
    if (g_rl_ready) {
        NSDictionary *fs = nil;
        if (&feas_status) fs = http_on_tweak_queue(^{ return feas_status(); }, 3.0);
        if (fs) d[@"feasibility"] = fs;
    }
    @synchronized (g_http_lock) { d[@"last_action"] = g_http_last_action ?: @""; }
    return d;
}

static void http_handle_logs(int fd, NSDictionary<NSString *, NSString *> *query) {
    NSInteger tail = query[@"tail"] ? [query[@"tail"] integerValue] : 200;
    if (tail < 1) tail = 1;
    if (tail > 50000) tail = 50000;
    BOOL asJSON = [query[@"format"] isEqualToString:@"json"];
    BOOL fromFile = [query[@"all"] boolValue] || [query[@"source"] isEqualToString:@"file"];
    NSString *text = nil;
    if (fromFile) {
        NSString *path = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"jinsb_log.txt"];
        text = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:nil];
    }
    if (!text) text = app_log_text() ?: @"";
    NSArray<NSString *> *lines = [text componentsSeparatedByString:@"\n"];
    if (lines.count && [lines.lastObject length] == 0) lines = [lines subarrayWithRange:NSMakeRange(0, lines.count - 1)];
    NSUInteger total = lines.count, start = total > (NSUInteger)tail ? total - (NSUInteger)tail : 0;
    NSArray<NSString *> *out = [lines subarrayWithRange:NSMakeRange(start, total - start)];
    if (asJSON) http_json(fd, 200, "OK", @{ @"ok": @YES, @"total_lines": @(total), @"tail": @(tail), @"lines": out });
    else http_text(fd, 200, "OK", out.count ? [[out componentsJoinedByString:@"\n"] stringByAppendingString:@"\n"] : @"");
}

static NSDictionary *http_no_feasibility(void) {
    return @{ @"ok": @NO, @"error": @"Feasibility tweak is not linked into this build" };
}

static BOOL http_bool(NSDictionary *req, NSString *key, BOOL def) {
    id v = req[key];
    return [v isKindOfClass:NSNumber.class] ? [v boolValue] : def;
}

static NSDictionary *http_action(NSDictionary *req) {
    NSString *action = [req[@"action"] isKindOfClass:NSString.class] ? req[@"action"] : nil;
    if (!action.length) return @{ @"ok": @NO, @"error": @"missing \"action\"" };
    @synchronized (g_http_lock) { g_http_last_action = [NSString stringWithFormat:@"%@ @%.0f", action, [NSDate date].timeIntervalSince1970]; }
    rl_log(@"[http] POST /action %@", action);
    if ([action isEqualToString:@"ping"]) return @{ @"ok": @YES, @"action": action, @"pong": @YES };
    if ([action isEqualToString:@"log"]) {
        NSString *m = [req[@"message"] isKindOfClass:NSString.class] ? req[@"message"] : nil;
        if (!m.length) return @{ @"ok": @NO, @"error": @"message is required" };
        rl_log(@"[http] note: %@", m);
        return @{ @"ok": @YES, @"action": action };
    }
    if ([action isEqualToString:@"toggle_tweak"]) {
        NSString *name = [req[@"name"] isKindOfClass:NSString.class] ? req[@"name"] : nil;
        if (!name.length) return @{ @"ok": @NO, @"error": @"name is required" };
        if (![rl_tweak_names() containsObject:name]) return @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"no compiled tweak named %@", name], @"tweaks": rl_tweak_names() ?: @[] };
        BOOL on = req[@"on"] ? http_bool(req, @"on", NO) : !rl_tweak_on(name);
        rl_tweak_set(name, on);
        NSMutableDictionary *res = [@{ @"ok": @YES, @"action": action, @"name": name, @"on": @(on), @"applied_now": @NO,
                                       @"note": @"switch saved for the next Inject (close and reopen jinsb, then tap Inject)" } mutableCopy];
        if ([name isEqualToString:@"Feasibility"]) {
            if (g_rl_ready && &feas_set_enabled) {
                NSDictionary *r = http_on_tweak_queue(^{ return feas_set_enabled(on); }, 5.0);
                res[@"applied_now"] = @YES; res[@"result"] = r ?: @{}; res[@"note"] = @"Feasibility overlay applied now; switch saved for the next Inject";
            } else if (!g_rl_ready) res[@"note"] = @"not injected yet: the switch applies when you tap Inject";
        }
        rl_log(@"[http] toggle_tweak %@ -> %s%@", name, on ? "on" : "off", [res[@"applied_now"] boolValue] ? @" (applied now)" : @" (next Inject)");
        return res;
    }
    if ([action isEqualToString:@"open_float"]) {
        NSString *bundle = [req[@"bundle"] isKindOfClass:NSString.class] ? req[@"bundle"] : nil;
        if (!bundle.length) return @{ @"ok": @NO, @"error": @"bundle is required" };
        if (!g_rl_ready) return @{ @"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first" };
        if (!rl_tweak_on(@"MilkyWay")) return @{ @"ok": @NO, @"error": @"MilkyWay tweak is switched off; enable it in the Tweaks tab, reopen jinsb and Inject" };
        dispatch_async(rl_tweak_queue(), ^{
            @try {
                if (&feas_open_float) { NSDictionary *r = feas_open_float(bundle); rl_log(@"[http] open_float %@ requested: %@", bundle, r ?: @{}); }
                else if (&mw_openInWindow) { rl_log(@"[feas] open_float %@ (MilkyWay mw_openInWindow)", bundle); mw_openInWindow(bundle); }
                else rl_log(@"[feas] open_float %@: neither feas_open_float nor mw_openInWindow is linked", bundle);
            } @catch (id e) { rl_log(@"[feas] open_float exception: %@", e); }
        });
        return @{ @"ok": @YES, @"action": action, @"bundle": bundle, @"status": @"scheduled", @"note": @"follow /logs for [feas] lines and poll /status" };
    }
    if ([action hasPrefix:@"feas_"]) {
        if (!g_rl_ready) return @{ @"ok": @NO, @"error": @"not injected: tap Inject on the Log tab first" };
        NSDictionary *r = nil;
        if ([action isEqualToString:@"feas_status"]) {
            if (!&feas_status) return http_no_feasibility();
            r = http_on_tweak_queue(^{ return feas_status(); }, 3.0);
        } else if ([action isEqualToString:@"feas_square"]) {
            if (!&feas_square_set) return http_no_feasibility();
            BOOL on = http_bool(req, @"on", YES);
            r = http_on_tweak_queue(^{ return feas_square_set(on); }, 5.0);
        } else if ([action isEqualToString:@"feas_hud"]) {
            if (!&feas_hud_set) return http_no_feasibility();
            BOOL on = http_bool(req, @"on", YES);
            NSString *engine = [req[@"engine"] isKindOfClass:NSString.class] ? req[@"engine"] : @"auto";
            r = http_on_tweak_queue(^{ return feas_hud_set(on, engine); }, 10.0);
        } else if ([action isEqualToString:@"feas_probe"]) {
            if (!&feas_probe) return http_no_feasibility();
            r = http_on_tweak_queue(^{ return feas_probe(); }, 8.0);
        } else if ([action isEqualToString:@"feas_reset"]) {
            if (!&feas_reset) return http_no_feasibility();
            r = http_on_tweak_queue(^{ return feas_reset(); }, 5.0);
        } else {
            return @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"unknown action \"%@\"", action] };
        }
        BOOL ok = r[@"ok"] ? [r[@"ok"] boolValue] : YES;
        NSMutableDictionary *out = [NSMutableDictionary dictionaryWithDictionary:@{ @"ok": @(ok), @"action": action, @"result": r ?: @{} }];
        if (r[@"ok"] && ![r[@"ok"] boolValue]) out[@"error"] = r[@"error"] ?: @"action failed";
        return out;
    }
    return @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"unknown action \"%@\"", action],
              @"actions": @[@"ping", @"log", @"toggle_tweak", @"open_float", @"feas_status", @"feas_square", @"feas_hud", @"feas_probe", @"feas_reset"] };
}

static NSDictionary *http_help(void) {
    return @{
        @"ok": @YES, @"app": @"jinsb", @"version": http_version(),
        @"auth": @"Authorization: Bearer <token> (token on the Log tab, or /logs with ?token=)",
        @"endpoints": @{
            @"GET /ping": @"reachability",
            @"GET /status": @"app, bootstrap offsets/state, bridge, tweaks, Feasibility state (?hooks=1 adds hook stats)",
            @"GET /logs?tail=N": @"app log, last N lines, plain text (&format=json, &all=1 for the file of all runs)",
            @"POST /action": @{
                @"ping": @{}, @"log": @{ @"message": @"text" },
                @"toggle_tweak": @{ @"name": @"Feasibility", @"on": @YES },
                @"open_float": @{ @"bundle": @"com.apple.mobilesafari" },
                @"feas_square": @{ @"on": @YES },
                @"feas_hud": @{ @"on": @YES, @"engine": @"auto|webview|shapes" },
                @"feas_probe": @{}, @"feas_reset": @{}, @"feas_status": @{},
            },
        },
    };
}

// ---------------- connection handling ----------------
static void http_handle_connection(int fd) {
    NSMutableData *buf = [NSMutableData data];
    NSData *sep = [@"\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding];
    NSRange hr = { NSNotFound, 0 }; uint8_t tmp[4096];
    while (buf.length < 128 * 1024) {
        ssize_t n = recv(fd, tmp, sizeof tmp, 0);
        if (n <= 0) break;
        [buf appendBytes:tmp length:(NSUInteger)n];
        hr = [buf rangeOfData:sep options:0 range:NSMakeRange(0, buf.length)];
        if (hr.location != NSNotFound) break;
    }
    if (hr.location == NSNotFound) { http_json(fd, 400, "Bad Request", @{ @"ok": @NO, @"error": @"incomplete HTTP request" }); return; }

    NSUInteger headerEnd = hr.location + hr.length;
    NSString *head = [[NSString alloc] initWithData:[buf subdataWithRange:NSMakeRange(0, hr.location)] encoding:NSISOLatin1StringEncoding];
    if (!head.length) { http_json(fd, 400, "Bad Request", @{ @"ok": @NO, @"error": @"empty HTTP request" }); return; }
    NSArray<NSString *> *lines = [head componentsSeparatedByString:@"\r\n"];
    NSArray<NSString *> *first = [lines.firstObject componentsSeparatedByString:@" "];
    if (first.count < 2) { http_json(fd, 400, "Bad Request", @{ @"ok": @NO, @"error": @"bad request line" }); return; }
    NSString *method = first[0], *target = first[1];
    NSMutableDictionary<NSString *, NSString *> *headers = [NSMutableDictionary dictionary];
    for (NSUInteger i = 1; i < lines.count; i++) {
        NSRange c = [lines[i] rangeOfString:@":"];
        if (c.location == NSNotFound) continue;
        NSString *k = [[lines[i] substringToIndex:c.location] lowercaseString];
        NSString *v = [[lines[i] substringFromIndex:c.location + 1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        if (k.length) headers[k] = v;
    }
    NSRange qm = [target rangeOfString:@"?"];
    NSString *path = qm.location == NSNotFound ? target : [target substringToIndex:qm.location];
    NSString *qstr = qm.location == NSNotFound ? @"" : [target substringFromIndex:qm.location + 1];
    NSDictionary<NSString *, NSString *> *query = http_parse_query(qstr);

    NSData *body = nil;
    if ([method isEqualToString:@"POST"] || [method isEqualToString:@"PUT"]) {
        NSInteger contentLength = [headers[@"content-length"] integerValue];
        if (contentLength < 0 || contentLength > 1024 * 1024) { http_json(fd, 413, "Payload Too Large", @{ @"ok": @NO, @"error": @"request body is too large (max 1 MiB)" }); return; }
        NSMutableData *b = [NSMutableData dataWithData:[buf subdataWithRange:NSMakeRange(headerEnd, buf.length - headerEnd)]];
        if (b.length > (NSUInteger)contentLength) [b setLength:(NSUInteger)contentLength];
        while (b.length < (NSUInteger)contentLength) {
            size_t want = sizeof tmp; if ((NSUInteger)contentLength - b.length < want) want = (NSUInteger)contentLength - b.length;
            ssize_t n = recv(fd, tmp, want, 0);
            if (n <= 0) break;
            [b appendBytes:tmp length:(NSUInteger)n];
        }
        if (b.length != (NSUInteger)contentLength) { http_json(fd, 400, "Bad Request", @{ @"ok": @NO, @"error": @"incomplete request body" }); return; }
        body = b;
    }

    atomic_fetch_add(&g_http_requests, 1);
    if (!http_auth_ok(headers, query)) {
        http_json(fd, 401, "Unauthorized", @{ @"ok": @NO, @"error": @"unauthorized: send Authorization: Bearer <token> (URL and token are shown on the Log tab of jinsb)" });
        return;
    }
    if ([method isEqualToString:@"GET"] && [path isEqualToString:@"/"]) { http_json(fd, 200, "OK", http_help()); return; }
    if ([method isEqualToString:@"GET"] && [path isEqualToString:@"/ping"]) {
        http_json(fd, 200, "OK", @{ @"ok": @YES, @"pong": @YES, @"app": @"jinsb", @"version": http_version(), @"time": @([NSDate date].timeIntervalSince1970) }); return;
    }
    if ([method isEqualToString:@"GET"] && [path isEqualToString:@"/status"]) {
        BOOL hooks = [query[@"hooks"] boolValue];
        http_json(fd, 200, "OK", http_status(hooks)); return;
    }
    if ([method isEqualToString:@"GET"] && [path isEqualToString:@"/logs"]) { http_handle_logs(fd, query); return; }
    if ([path isEqualToString:@"/action"]) {
        if (![method isEqualToString:@"POST"]) { http_json(fd, 405, "Method Not Allowed", @{ @"ok": @NO, @"error": @"use POST /action with a JSON body" }); return; }
        id obj = nil; NSError *err = nil;
        if (body.length) obj = [NSJSONSerialization JSONObjectWithData:body options:0 error:&err];
        if (![obj isKindOfClass:NSDictionary.class]) {
            http_json(fd, 400, "Bad Request", @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"body must be a JSON object%@%@", err ? @": " : @"", err.localizedDescription ?: @""] }); return;
        }
        NSDictionary *res = nil;
        @try { res = http_action(obj); }
        @catch (id e) { res = @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"exception: %@", e] }; }
        http_json(fd, 200, "OK", res); return;
    }
    http_json(fd, 404, "Not Found", @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"no such endpoint: %@ %@", method, path] });
}

static void *http_conn_thread(void *arg) {
    int fd = (int)(intptr_t)arg;
    @autoreleasepool {
        @try { http_handle_connection(fd); }
        @catch (id e) { http_json(fd, 500, "Internal Server Error", @{ @"ok": @NO, @"error": [NSString stringWithFormat:@"exception: %@", e] }); }
        close(fd);
    }
    return NULL;
}

static void *http_accept_thread(void *unused) {
    (void)unused;
    while (g_http_fd >= 0) {
        struct sockaddr_in c; socklen_t cl = sizeof c;
        int cfd = accept(g_http_fd, (struct sockaddr *)(void *)&c, &cl);
        if (cfd < 0) { if (errno == EINTR) continue; usleep(100000); continue; }
        struct timeval rtv = { .tv_sec = 5, .tv_usec = 0 }; setsockopt(cfd, SOL_SOCKET, SO_RCVTIMEO, &rtv, sizeof rtv);
        struct timeval stv = { .tv_sec = 10, .tv_usec = 0 }; setsockopt(cfd, SOL_SOCKET, SO_SNDTIMEO, &stv, sizeof stv);
        pthread_t t;
        if (pthread_create(&t, NULL, http_conn_thread, (void *)(intptr_t)cfd) == 0) pthread_detach(t);
        else { http_json(cfd, 503, "Service Unavailable", @{ @"ok": @NO, @"error": @"no thread for connection" }); close(cfd); }
    }
    return NULL;
}

void http_start_if_needed(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        if (!g_http_lock) g_http_lock = [NSObject new];
        NSArray<NSString *> *args = NSProcessInfo.processInfo.arguments;
        if ([args containsObject:@"nohttp"] || [args containsObject:@"http=off"]) { rl_log(@"[http] disabled by launch argument"); return; }
        uint16_t want = 8765;
        for (NSString *a in args) if ([a hasPrefix:@"httpport="]) { int p = [[a substringFromIndex:9] intValue]; if (p >= 1024 && p <= 65535) want = (uint16_t)p; }
        uint8_t raw[16]; arc4random_buf(raw, sizeof raw);
        for (int i = 0; i < 16; i++) snprintf(g_http_token + i * 2, 3, "%02x", raw[i]);
        g_http_token[32] = 0;
        int fd = -1; uint16_t port = want;
        for (int i = 0; i < 10 && fd < 0; i++) {
            uint16_t p = (uint16_t)(want + i); if (p < 1024) continue;
            fd = http_bind(p);
            if (fd >= 0) port = p; else rl_log(@"[http] bind 0.0.0.0:%u failed: %s", p, strerror(errno));
        }
        if (fd < 0) { rl_log(@"[http] server not started: no free port from %u", want); return; }
        g_http_fd = fd; g_http_port = port; g_http_running = YES;
        pthread_t t;
        if (pthread_create(&t, NULL, http_accept_thread, NULL) != 0) { g_http_running = NO; g_http_fd = -1; close(fd); rl_log(@"[http] accept thread could not start: %s", strerror(errno)); return; }
        pthread_detach(t);
        NSArray<NSString *> *urls = http_urls();
        rl_log(@"[http] listening on %@ (0.0.0.0:%u) | Authorization: Bearer %@", urls.count ? [urls componentsJoinedByString:@" "] : [NSString stringWithFormat:@"http://<device-ip>:%u", port], port, @(g_http_token));
        rl_log(@"[http] endpoints: GET /ping /status /logs?tail=N  POST /action (JSON)");
    });
}
