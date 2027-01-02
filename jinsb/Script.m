//  Script.m - see Script.h.
//
//  What a script sees (prelude below):
//    cls("SBFooView")                      a class of SpringBoard (null if it does not exist)
//    obj.setAlpha_(0.5)   obj.call("setAlpha:", 0.5)      a message; "_" stands for ":" (as many as there are arguments)
//    hook("SBFooView", "layoutSubviews", (self, orig, ...args) => { orig(); ... })     "+" before the class name: class method
//    views("SBFooView")                    the views of that class in SpringBoard's windows
//    after(seconds, fn)   every(seconds, fn)              timers (every returns a function that stops it)
//    pref("key")   onPrefs(fn)             the tweak's settings (package.json "prefs")
//    setPref("key", value)                 changes one of them, as if the user had
//    onSwitch(on => ...)                   the tweak's switch in the Tweaks tab went on or off
//    whenGone(obj, "setHidden:", 0)        a message SpringBoard sends itself when this app is gone
//    log(...)                              the app's log
//    traffic()   post("name")             bytes [received, sent] since the start of the device; a Darwin notification
//    device                                { model, system, width, height, scale, duo }
//  Values: objects of SpringBoard are wrapped; strings, numbers, arrays and dictionaries are copied; a struct is a flat
//  array of its numbers (a CGRect is [x, y, width, height]).
#import "Script.h"
#import "Bridge.h"
#import "Inject.h"
#import "Prefs.h"
#import "Sources.h"
#import "ScriptCanvas.h"
#import "TouchGuard.h"
#ifndef RL_APP_ENGINE
#import "TouchInject.h"
#endif
#import "MemoryEngine.h"
#import "Resident.h"
#import "LastCall.h"
#import <UIKit/UIKit.h>
#import <JavaScriptCore/JavaScriptCore.h>
#import <math.h>
#import <stdlib.h>
#import <string.h>
extern id rl_object_for_pointer(const void *remote);       // TweakRT.m
#include <objc/runtime.h>
#include <sys/utsname.h>
#include <sys/socket.h>
#include <net/if.h>
#include <ifaddrs.h>
#include <notify.h>

Class rl_object_getClass(id obj);                       // TweakRT.m
Method rl_class_getInstanceMethod(Class cls, SEL sel);
void rl_when_app_gone(id target, SEL selector, NSUInteger argument);

// An object handed to JavaScript. JavaScriptCore asks an object what it is (isKindOfClass: ...) before it wraps it;
// for a proxy every such question would be a call into SpringBoard. The box is an ordinary local object.
@interface JSBox : NSObject
@property (nonatomic, strong) id obj;
@end
@implementation JSBox
@end

@interface ScriptTweak : NSObject
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, strong) JSContext *context;
@property (nonatomic) BOOL active;
@property (nonatomic, strong) NSMutableArray *fixed;     // methods answered by a constant (always())
@property (nonatomic, strong) NSMutableArray *keep;      // hook records
@property (nonatomic, strong) NSMutableArray *timers;    // every() timers (cancelled when the script is stopped)
@property (nonatomic, strong) NSMutableArray<JSValue *> *switches;      // onSwitch handlers
@property (nonatomic, copy) NSString *lastError;         // last JS exception (start / timer / hook / eval)
@property (nonatomic) NSUInteger scriptLength;
@property (nonatomic) NSTimeInterval startedAt;
@end
@implementation ScriptTweak
@end

static JSVirtualMachine *gVM; static NSMutableDictionary<NSString *, ScriptTweak *> *gTweaks;
static void once(void) { static dispatch_once_t t; dispatch_once(&t, ^{ gVM = [JSVirtualMachine new]; gTweaks = [NSMutableDictionary dictionary]; }); }
static void fail(JSContext *c, NSString *format, ...) NS_FORMAT_FUNCTION(2, 3);
static void fail(JSContext *c, NSString *format, ...) {
    va_list ap; va_start(ap, format); NSString *m = [[NSString alloc] initWithFormat:format arguments:ap]; va_end(ap);
    c.exception = [JSValue valueWithNewErrorFromMessage:m inContext:c];
}

// ---------------- values ----------------
static const char *skip_qualifiers(const char *t) { while (*t && strchr("rnNoORV", *t)) t++; return t; }
// The numbers of a struct encoding, in order: type character and offset of each.
typedef struct { char type; size_t offset; } field_t;
static const char *flatten(const char *t, size_t base, field_t *out, int *n, int max, size_t *size, size_t *align) {
    t = skip_qualifiers(t);
    if (*t == '{') {
        const char *p = t + 1; while (*p && *p != '=' && *p != '}') p++;
        if (*p != '=') return NULL; p++;
        size_t off = 0, al = 1;
        while (*p && *p != '}') {
            if (*p == '"') { p++; while (*p && *p != '"') p++; if (*p) p++; continue; }       // a field name of an extended encoding
            size_t fs = 0, fa = 1; NSUInteger s2 = 0, a2 = 0; @try { NSGetSizeAndAlignment(p, &s2, &a2); } @catch (id e) { return NULL; }
            fa = a2 ?: 1; off = (off + fa - 1) / fa * fa;
            const char *next = flatten(p, base + off, out, n, max, &fs, &fa); if (!next) return NULL;
            off += s2; if (a2 > al) al = a2; p = next;
        }
        if (*p != '}') return NULL;
        if (size) *size = (off + al - 1) / al * al; if (align) *align = al; return p + 1;
    }
    if (!strchr("cislqCISLQBfd", *t) || *n >= max) return NULL;
    NSUInteger s = 0, a = 0; NSGetSizeAndAlignment(t, &s, &a);
    out[(*n)++] = (field_t){ *t, base }; if (size) *size = s; if (align) *align = a; return t + 1;
}
static double num_get(char type, const void *p) {
    switch (type) {
        case 'c': return *(const int8_t *)p; case 'i': return *(const int32_t *)p; case 's': return *(const int16_t *)p; case 'l': return *(const int32_t *)p;
        case 'q': return (double)*(const int64_t *)p; case 'C': return *(const uint8_t *)p; case 'I': return *(const uint32_t *)p; case 'S': return *(const uint16_t *)p;
        case 'L': return *(const uint32_t *)p; case 'Q': return (double)*(const uint64_t *)p; case 'B': return *(const uint8_t *)p != 0; case 'f': return *(const float *)p; case 'd': return *(const double *)p;
    }
    return 0;
}
static void num_set(char type, void *p, double v) {
    switch (type) {
        case 'c': *(int8_t *)p = (int8_t)v; break; case 'i': case 'l': *(int32_t *)p = (int32_t)v; break; case 's': *(int16_t *)p = (int16_t)v; break;
        case 'q': *(int64_t *)p = (int64_t)v; break; case 'C': *(uint8_t *)p = (uint8_t)v; break; case 'I': case 'L': *(uint32_t *)p = (uint32_t)v; break;
        case 'S': *(uint16_t *)p = (uint16_t)v; break; case 'Q': *(uint64_t *)p = (uint64_t)v; break; case 'B': *(uint8_t *)p = v != 0; break;
        case 'f': *(float *)p = (float)v; break; case 'd': *(double *)p = v; break;
    }
}

// A pointer that is no object (CGColor, CGPath, ...). As a JavaScript number it would be rounded: iPhones with memory
// tagging have a tag in the top bits, which is more than the 53 bits a double keeps, and SpringBoard then crashed on a
// slightly wrong address. So such a value goes through the script as an opaque object.
@interface JSPtr : NSObject
@property (nonatomic) uintptr_t p;
@end
@implementation JSPtr
- (NSString *)description { return [NSString stringWithFormat:@"0x%lx", (unsigned long)_p]; }
@end
static JSValue *ptr_to_js(uintptr_t p, JSContext *c) {
    if (p < (1ull << 53)) return [JSValue valueWithDouble:(double)p inContext:c];
    JSPtr *o = [JSPtr new]; o.p = p; return [JSValue valueWithObject:o inContext:c];
}
static JSPtr *js_to_ptr(JSValue *v) { if (!v || !v.isObject || v.isNull || v.isArray) return nil; id o = v.toObject; return [o isKindOfClass:JSPtr.class] ? o : nil; }

static JSValue *obj_to_js(id o, JSContext *c) {
    if (!o || o == NSNull.null) return [JSValue valueWithNullInContext:c];
    if (!rl_as_proxy(o) && !object_isClass(o)) {
        if ([o isKindOfClass:NSString.class]) return [JSValue valueWithObject:[o copy] inContext:c];
        if ([o isKindOfClass:NSNumber.class]) return CFGetTypeID((__bridge CFTypeRef)o) == CFBooleanGetTypeID() ? [JSValue valueWithBool:[o boolValue] inContext:c] : [JSValue valueWithDouble:[o doubleValue] inContext:c];
        if ([o isKindOfClass:NSArray.class]) { JSValue *a = [JSValue valueWithNewArrayInContext:c]; NSUInteger i = 0; for (id e in (NSArray *)o) a[i++] = obj_to_js(e, c); return a; }
        if ([o isKindOfClass:NSDictionary.class]) { JSValue *d = [JSValue valueWithNewObjectInContext:c]; for (id k in (NSDictionary *)o) d[[k description]] = obj_to_js(((NSDictionary *)o)[k], c); return d; }
    }
    JSBox *box = [JSBox new]; box.obj = o;
    return [c[@"__wrap"] callWithArguments:@[[JSValue valueWithObject:box inContext:c]]];
}
static id js_to_obj(JSValue *v) {
    if (!v || v.isNull || v.isUndefined) return nil;
    if (v.isString) return v.toString;
    if (v.isBoolean) return @(v.toBool);
    if (v.isNumber) return v.toNumber;
    if (v.isArray) { NSMutableArray *a = [NSMutableArray array]; NSUInteger n = [v[@"length"] toUInt32]; for (NSUInteger i = 0; i < n; i++) [a addObject:js_to_obj(v[i]) ?: NSNull.null]; return a; }
    if (v.isObject) {
        JSPtr *ptr = js_to_ptr(v); if (ptr) return rl_object_for_pointer((const void *)ptr.p);
        JSValue *h = v[@"__h"];
        if (h && !h.isUndefined) { id box = h.toObject; return [box isKindOfClass:JSBox.class] ? ((JSBox *)box).obj : nil; }
        id box = v.toObject; if ([box isKindOfClass:JSBox.class]) return ((JSBox *)box).obj;
        if ([box isKindOfClass:NSDictionary.class]) { NSMutableDictionary *d = [NSMutableDictionary dictionary]; for (NSString *k in [v.context[@"Object"] invokeMethod:@"keys" withArguments:@[v]].toArray) d[k] = js_to_obj(v[k]) ?: NSNull.null; return d; }
    }
    return nil;
}

// One value of Objective-C type `type` at `buf` -> JavaScript.
static JSValue *to_js(const char *type, const void *buf, JSContext *c, int family) {
    type = skip_qualifiers(type);
    switch (*type) {
        case 'v': return [JSValue valueWithUndefinedInContext:c];
        case '@': case '#': { void *raw = *(void *const *)buf; id o = family ? (__bridge_transfer id)raw : (__bridge id)raw; return obj_to_js(o, c); }
        case ':': { SEL s = *(SEL const *)buf; return s ? [JSValue valueWithObject:@(sel_getName(s)) inContext:c] : [JSValue valueWithNullInContext:c]; }
        case '*': { const char *s = *(const char *const *)buf; return s ? [JSValue valueWithObject:@(s) inContext:c] : [JSValue valueWithNullInContext:c]; }
        case '^': case '?': return ptr_to_js(*(const uintptr_t *)buf, c);
        case 'B': return [JSValue valueWithBool:*(const uint8_t *)buf != 0 inContext:c];
        case '{': { field_t f[32]; int n = 0; if (!flatten(type, 0, f, &n, 32, NULL, NULL)) return [JSValue valueWithNullInContext:c];
            JSValue *a = [JSValue valueWithNewArrayInContext:c]; for (int i = 0; i < n; i++) a[i] = @(num_get(f[i].type, (const uint8_t *)buf + f[i].offset)); return a; }
        default: return strchr("cislqCISLQfd", *type) ? [JSValue valueWithDouble:num_get(*type, buf) inContext:c] : [JSValue valueWithNullInContext:c];
    }
}
// JavaScript -> one value of type `type` at `buf` (zeroed by the caller). Objects made on the way go to `keep`.
static BOOL from_js(JSValue *v, const char *type, void *buf, NSMutableArray *keep) {
    type = skip_qualifiers(type);
    switch (*type) {
        case 'v': return YES;
        case '@': { if (type[1] == '?' && v.isObject && !v.isNull) return NO;        // a block
            id o = js_to_obj(v); if (o) [keep addObject:o]; *(void **)buf = (__bridge void *)o; return YES; }
        case '#': { id o = v.isString ? (id)rl_getClass(v.toString.UTF8String) : js_to_obj(v); *(void **)buf = (__bridge void *)o; return YES; }
        case ':': { *(SEL *)buf = v.isString ? sel_registerName(v.toString.UTF8String) : NULL; return YES; }
        case '*': { NSString *s = v.isNull || v.isUndefined ? nil : v.toString; if (s) [keep addObject:s]; *(const char **)buf = s.UTF8String; return YES; }
        case '^': case '?': { JSPtr *ptr = js_to_ptr(v); *(uintptr_t *)buf = ptr ? ptr.p : v.isNumber ? (uintptr_t)v.toDouble : 0; return YES; }
        case '{': { field_t f[32]; int n = 0; if (!flatten(type, 0, f, &n, 32, NULL, NULL) || !v.isArray) return NO;
            for (int i = 0; i < n; i++) num_set(f[i].type, (uint8_t *)buf + f[i].offset, [v[i] toDouble]); return YES; }
        default: if (!strchr("cislqCISLQBfd", *type)) return NO;
            num_set(*type, buf, v.isBoolean ? v.toBool : v.toDouble); return YES;
    }
}

// ---------------- messages ----------------
// The selector a script means by `name` with `n` arguments. A name with ":" is taken as it is. Else "_" stands for
// ":" - but names have underscores of their own (sbh_removeGlass, _setFoo:), so exactly n of them become colons: the
// last one, and n - 1 of the others (not the leading ones), in the first combination the object has a method for.
static BOOL has_method(id obj, NSString *name) { return [obj respondsToSelector:sel_registerName(name.UTF8String)]; }
static NSString *pick(id obj, NSMutableString *work, NSArray<NSNumber *> *inner, NSUInteger from, NSUInteger left) {
    if (!left) return has_method(obj, work) ? [work copy] : nil;
    for (NSUInteger i = from; i + left <= inner.count; i++) {
        NSRange r = NSMakeRange(inner[i].unsignedIntegerValue, 1); [work replaceCharactersInRange:r withString:@":"];
        NSString *hit = pick(obj, work, inner, i + 1, left - 1); if (hit) return hit;
        [work replaceCharactersInRange:r withString:@"_"];
    }
    return nil;
}
static NSString *selector_for(id obj, NSString *name, NSUInteger n) {
    if ([name containsString:@":"] || ![name containsString:@"_"]) return name;
    if (!n) return name;
    if (![name hasSuffix:@"_"]) return name;
    NSMutableString *work = [name mutableCopy]; [work replaceCharactersInRange:NSMakeRange(work.length - 1, 1) withString:@":"];
    NSMutableArray *inner = [NSMutableArray array]; NSUInteger lead = 0; while (lead < name.length && [name characterAtIndex:lead] == '_') lead++;
    for (NSUInteger i = lead; i + 1 < name.length; i++) if ([name characterAtIndex:i] == '_') [inner addObject:@(i)];
    if (inner.count < n - 1) return work;
    return pick(obj, work, inner, 0, n - 1) ?: work;
}
static JSValue *js_send(JSContext *c, JSValue *target, NSString *name, JSValue *args) {
    id obj = js_to_obj(target); if (!obj) return [JSValue valueWithNullInContext:c];
    NSUInteger given = args.isArray ? [args[@"length"] toUInt32] : 0; name = selector_for(obj, name, given);
    SEL sel = sel_registerName(name.UTF8String); NSMethodSignature *sig = nil;
    @try { sig = [obj methodSignatureForSelector:sel]; } @catch (id e) {}
    if (!sig) { fail(c, @"no method %@", name); return nil; }
    NSUInteger n = sig.numberOfArguments - 2;
    if (given != n) { fail(c, @"%@ takes %lu argument(s), %lu given", name, (unsigned long)n, (unsigned long)given); return nil; }
    NSInvocation *inv = [NSInvocation invocationWithMethodSignature:sig]; inv.selector = sel; NSMutableArray *keep = [NSMutableArray array];
    for (NSUInteger i = 0; i < n; i++) {
        const char *t = [sig getArgumentTypeAtIndex:i + 2]; NSUInteger size = 0; NSGetSizeAndAlignment(t, &size, NULL);
        NSMutableData *b = [NSMutableData dataWithLength:MAX(size, 16)];
        if (!from_js(args[i], t, b.mutableBytes, keep)) { fail(c, @"%@: argument %lu (type %s) cannot be given from a script", name, (unsigned long)i + 1, t); return nil; }
        [inv setArgument:b.mutableBytes atIndex:i + 2];
    }
    int family = rl_sel_family(name.UTF8String);
    if (family == 2) CFRetain((__bridge CFTypeRef)obj);                 // init consumes its receiver
    rl_refused = NULL;
    uint64_t began = clock_gettime_nsec_np(CLOCK_UPTIME_RAW); id raised = nil;
#ifndef RL_APP_ENGINE
    last_call outer = last_call_begin(c.name.UTF8String, name.UTF8String, (int)g_inj_sbpid);
#endif
    @try { [inv invokeWithTarget:obj]; } @catch (id e) { raised = e; }
    // a message that got no answer: the log names the script (the bridge only knows the message)
    double took = (clock_gettime_nsec_np(CLOCK_UPTIME_RAW) - began) / 1e9; BOOL ended = took > 1 && !inj_target_alive();
    if (took > 5 || ended) rl_log(@"[JS %@] %@ took %.0f s%@", c.name, name, took, ended ? [NSString stringWithFormat:@", and %@ has ended", inj_target_bundle() ?: @"SpringBoard"] : @"");
#ifndef RL_APP_ENGINE
    if (!ended) last_call_end(&outer);
    else if (last_call_ended()) { NSDictionary *info = @{ @"who": c.name ?: @"", @"what": name }; dispatch_async(dispatch_get_main_queue(), ^{ [NSNotificationCenter.defaultCenter postNotificationName:LastCallEnded object:nil userInfo:info]; }); }
#endif
    if (raised) { fail(c, @"%@: %@", name, raised); return nil; }
    if (rl_refused) { fail(c, @"%@: %s", name, rl_refused); rl_refused = NULL; return nil; }
    const char *rt = skip_qualifiers(sig.methodReturnType); if (*rt == 'v') return [JSValue valueWithUndefinedInContext:c];
    NSMutableData *r = [NSMutableData dataWithLength:MAX(sig.methodReturnLength, 16)]; [inv getReturnValue:r.mutableBytes];
    return to_js(rt, r.bytes, c, *rt == '@' ? family : 0);
}

// ---------------- hooks ----------------
@interface ScriptHook : NSObject
@property (nonatomic, weak) ScriptTweak *tweak;
@property (nonatomic, strong) JSValue *fn;
@property (nonatomic, copy) NSString *name;
@end
@implementation ScriptHook
@end

// One argument between the registers of a call (Bridge.h, rl_layout) and a value of its type. An NSInvocation
// cannot carry the registers: its frame is signed, and bytes copied into it make it "corrupt".
static void arg_get(const rl_slot *s, const uint8_t *frame, uint8_t *value) {
    if (s->kind == RL_INT) memcpy(value, &RL_X(frame, s->reg), 8 * (size_t)MAX(1, s->n));
    else if (s->kind == RL_FP) for (int k = 0; k < s->n; k++) memcpy(value + k * s->elem, RL_Q(frame, s->reg + k), s->elem);
    else if (s->kind == RL_INDIRECT && RL_X(frame, s->reg)) memcpy(value, (const void *)RL_X(frame, s->reg), s->size);
}
static void arg_set(const rl_slot *s, uint8_t *frame, const uint8_t *value, NSMutableArray *keep) {
    if (s->kind == RL_INT) memcpy(&RL_X(frame, s->reg), value, 8 * (size_t)MAX(1, s->n));
    else if (s->kind == RL_FP) for (int k = 0; k < s->n; k++) { memset(RL_Q(frame, s->reg + k), 0, 16); memcpy(RL_Q(frame, s->reg + k), value + k * s->elem, s->elem); }
    else if (s->kind == RL_INDIRECT) { NSData *copy = [NSData dataWithBytes:value length:s->size]; [keep addObject:copy]; RL_X(frame, s->reg) = (uint64_t)copy.bytes; }
}
// the result registers of a call, as one value of the return type
static void ret_value(const rl_layout *L, const uint8_t *ret, const void *stret, uint8_t *out) {
    if (L->ret.kind == RL_INT) memcpy(out, ret, 16);
    else if (L->ret.kind == RL_FP) for (int k = 0; k < L->ret.n; k++) memcpy(out + k * L->ret.elem, RL_Q(ret, k), L->ret.elem);
    else if (L->ret.kind == RL_INDIRECT && stret) memcpy(out, stret, L->ret.size);
}
static void js_hook(void *vctx, const char *types, int token, uint8_t *frame, uint8_t *ret) {
    ScriptHook *hk = (__bridge ScriptHook *)vctx; ScriptTweak *tw = hk.tweak; const rl_layout *L = rl_layout_for(types);
    NSMethodSignature *sig = [NSMethodSignature signatureWithObjCTypes:types];
    if (!tw.active || !L || !L->ok || (int)sig.numberOfArguments != L->nargs) { rl_hook_orig(token, frame, ret); return; }
    JSContext *c = tw.context; int family = rl_sel_family(hk.name.UTF8String);
    NSMutableArray *args = [NSMutableArray array]; NSMutableArray *keep = [NSMutableArray array];
    [args addObject:obj_to_js((__bridge id)(void *)RL_X(frame, 0), c)];
    __block BOOL called = NO; NSMutableData *lastData = [NSMutableData dataWithLength:RL_FRAME]; uint8_t *last = lastData.mutableBytes; NSMutableData *lastStret = L->ret.kind == RL_INDIRECT ? [NSMutableData dataWithLength:L->ret.size] : nil;
    const char *rt = skip_qualifiers(sig.methodReturnType);
    JSValue *orig = [JSValue valueWithObject:^JSValue *(void) {
        NSArray<JSValue *> *given = [JSContext currentArguments]; JSContext *cc = [JSContext currentContext];
        uint8_t f2[RL_FRAME]; memcpy(f2, frame, RL_FRAME);
        for (NSUInteger i = 0; i < given.count && i + 2 < sig.numberOfArguments; i++) {
            const char *t = [sig getArgumentTypeAtIndex:i + 2]; uint8_t value[256] = {0};
            if (L->arg[i + 2].size > sizeof value || !from_js(given[i], t, value, keep)) { fail(cc, @"orig: argument %lu (type %s) cannot be given from a script", (unsigned long)i + 1, t); return nil; }
            arg_set(&L->arg[i + 2], f2, value, keep);
        }
        if (lastStret) RL_X(f2, 8) = (uint64_t)lastStret.mutableBytes;
        [lastData self];                    // (the block keeps the buffer `last` points into)
        rl_hook_orig(token, f2, last); called = YES;
        uint8_t value[256] = {0}; ret_value(L, last, lastStret.bytes, value);
        return *rt == 'v' ? [JSValue valueWithUndefinedInContext:cc] : to_js(rt, value, cc, 0);
    } inContext:c];
    [args addObject:orig];
    for (NSUInteger i = 2; i < sig.numberOfArguments; i++) {
        const char *t = [sig getArgumentTypeAtIndex:i]; uint8_t value[256] = {0};
        if (L->arg[i].size <= sizeof value) arg_get(&L->arg[i], frame, value);
        [args addObject:to_js(t, value, c, 0)];
    }
    JSValue *result = [hk.fn callWithArguments:args];
    if (c.exception) { rl_log(@"[JS %@] %@: %@", tw.identifier, hk.name, c.exception); c.exception = nil; result = nil; }
    // No value from the script (it failed, or it forgot `return orig()`): what the original gave, calling it if needed.
    if (*rt != 'v' && (!result || result.isUndefined)) {
        if (!called) rl_hook_orig(token, frame, last), called = YES;
        memcpy(ret, last, RL_FRAME); if (lastStret && RL_X(frame, 8)) memcpy((void *)RL_X(frame, 8), lastStret.bytes, L->ret.size);
        return;
    }
    if (*rt == 'v') { if (!result && !called) rl_hook_orig(token, frame, ret); return; }
    uint8_t value[256] = {0};
    if (!from_js(result, rt, value, keep)) { rl_log(@"[JS %@] %@: the returned value does not fit the type %s", tw.identifier, hk.name, rt); if (!called) rl_hook_orig(token, frame, last); memcpy(ret, last, RL_FRAME); return; }
    if (L->ret.kind == RL_INT) { memcpy(ret, value, 16);
        if (*rt == '@') { id o = (__bridge id)*(void **)value; if (o) { CFAutorelease(CFBridgingRetain(o)); if (family) CFRetain((__bridge CFTypeRef)o); } } }
    else if (L->ret.kind == RL_FP) for (int k = 0; k < L->ret.n; k++) memcpy(RL_Q(ret, k), value + k * L->ret.elem, L->ret.elem);
    else if (L->ret.kind == RL_INDIRECT && RL_X(frame, 8)) memcpy((void *)RL_X(frame, 8), value, L->ret.size);
}

// ---------------- a tweak's context ----------------
static NSString *const kPrelude = @""
"function __wrap(h) {"
"  return new Proxy({ __h: h }, { get(t, k) {"
"    if (k === '__h') return h;"
"    if (k === 'call') return (s, ...a) => __send(h, s, a);"
"    if (k === 'toString' || k === Symbol.toPrimitive) return () => String(__send(h, 'description', []));"
"    if (typeof k !== 'string' || k === 'then' || k === 'toJSON') return undefined;"
"    return (...a) => __send(h, k, a);"
"  } });"
"}"
"function cls(name) { return __cls(name); }"
"function hook(c, sel, fn) { return __hook(String(c), String(sel), fn); }"
"function always(c, sel, v) { return __always(String(c), String(sel), v ? 1 : 0); }"
"function filter(c, sel, n, format) { return __filter(String(c), String(sel), Number(n), String(format)); }"
"function views(name) { return __views(String(name)); }"
"function after(seconds, fn) { __after(seconds, fn, false); }"
"function every(seconds, fn) { return __after(seconds, fn, true); }"
"function pref(key) { return __pref(String(key)); }"
"function onPrefs(fn) { __onPrefs(fn); }"
"function setPref(key, value) { __setPref(String(key), value); }"
"function onSwitch(fn) { __onSwitch(fn); }"
"function traffic() { return __traffic(); }"
"function post(name) { __post(String(name)); }"
"function whenGone(obj, sel, arg) { __gone(obj, String(sel), arg || 0); }"
"function log(...a) { __log(a.map(x => typeof x === 'string' ? x : (x && x.__h ? String(x) : JSON.stringify(x))).join(' ')); }";

static void run_guarded(ScriptTweak *tw, NSString *what, void (^block)(void)) {
    @autoreleasepool { @try { block(); } @catch (id e) { tw.lastError = [NSString stringWithFormat:@"%@: %@", what, e]; rl_log(@"[JS %@] %@: %@", tw.identifier, what, e); }
        if (tw.context.exception) { NSString *m = [tw.context.exception toString] ?: @"exception"; tw.lastError = [NSString stringWithFormat:@"%@: %@", what, m]; rl_log(@"[JS %@] %@: %@", tw.identifier, what, m); tw.context.exception = nil; } }
}

// ---------------- always(): a method replaced by a constant ----------------
// The method's implementation becomes a function the target already has that returns 0 or 1. No code of this app takes
// part in the call: it works on every thread, costs nothing, and stays when this app goes away.
@interface ScriptFixed : NSObject { @public uint64_t cls, sel, types, orig, imp; BOOL wanted, on, filter; int token; }
@end
@implementation ScriptFixed
@end
static uint64_t constant_function(int one) {
    Class c = one ? object_getClass(NSData.class) : NSObject.class; SEL s = one ? @selector(supportsSecureCoding) : @selector(isProxy);
    const uint32_t *f = (const uint32_t *)((uint64_t)class_getMethodImplementation(c, s) & 0x7fffffffffull);
    if (*f == 0xd503245f) f++;                                   // bti c
    return f[0] == (one ? 0x52800020u : 0x52800000u) && f[1] == 0xd65f03c0u ? g_pump_sign(inj_there((uint64_t)f)) : 0;       // mov w0, #n ; ret
}
static void fixed_apply(ScriptTweak *tw, ScriptFixed *f) {
    BOOL on = tw.active && f->wanted; if (on == f->on || !g_rl_ready) return; if (f->filter) { rl_filter_set(f->token, on); f->on = on; return; }
    rl_c("class_replaceMethod", 4, f->cls, f->sel, on ? f->imp : f->orig, f->types); f->on = on;
}
static ScriptFixed *fixed_make(ScriptTweak *tw, NSString *cname, NSString *sname, int one) {
    BOOL meta = [cname hasPrefix:@"+"]; if (meta || [cname hasPrefix:@"-"]) cname = [cname substringFromIndex:1];
    uint64_t c = rl_class(cname.UTF8String), s = rl_sel(sname.UTF8String); if (c && meta) c = rl_c("object_getClass", 1, c);
    uint64_t m = c ? rl_c("class_getInstanceMethod", 2, c, s) : 0; if (!m) { rl_log(@"[JS %@] always: %c[%@ %@] does not exist", tw.identifier, meta ? '+' : '-', cname, sname); return nil; }
    ScriptFixed *f = [ScriptFixed new]; f->cls = c; f->sel = s; f->types = rl_c("method_getTypeEncoding", 1, m); f->orig = rl_c("method_getImplementation", 1, m); f->imp = constant_function(one); f->wanted = YES;
    NSString *t = rl_string(f->types); unichar r = t.length ? [t characterAtIndex:0] : 0;
    if (!f->orig || !f->imp || !r || !strchr(one ? "Bc" : "vBcCsSiIlLqQ@#*^", r)) { rl_log(@"[JS %@] always: %@ returns \"%@\", which %d does not fit", tw.identifier, sname, t, one); return nil; }
    [tw.fixed addObject:f]; fixed_apply(tw, f); return f;
}

// ---------------- mem / overlay bindings (read-only memory + generic canvas overlay) ----------------
#ifndef RL_APP_ENGINE
static uint64_t script_addr(JSValue *v) {
    if (!v || v.isNull || v.isUndefined) return 0;
    if (v.isNumber) {
        double d = v.toDouble;
        return d > 0 ? (uint64_t)d : 0;
    }
    if (v.isString) { const char *s = v.toString.UTF8String; return s ? strtoull(s, NULL, 0) : 0; }
    JSPtr *p = js_to_ptr(v);
    return p ? p.p : 0;
}

static pid_t script_pid(JSValue *v) {
    uint64_t p = script_addr(v);
    if (p > 0 && p < 0x80000000ULL) return (pid_t)p;
    return jinsb_engine_attached_pid();
}

// mem.* / overlay.* read helpers only ever touch the MCP-attached target process (Game or another user app
// attached explicitly with the attach tool). Without this guard a script could pass any pid (SpringBoard,
// system daemons) to the kernel read primitive; reads of other pids return null instead.
static BOOL mem_pid_is_target(pid_t pid) {
    pid_t attached = jinsb_engine_attached_pid();
    return pid > 0 && attached > 0 && pid == attached;
}

static NSString *script_hex_encode(const uint8_t *bytes, NSUInteger n) {
    static const char hex[] = "0123456789abcdef";
    char *buf = (char *)malloc(n * 2 + 1);
    if (!buf) return nil;
    for (NSUInteger i = 0; i < n; i++) { buf[2 * i] = hex[bytes[i] >> 4]; buf[2 * i + 1] = hex[bytes[i] & 15]; }
    buf[2 * n] = 0;
    NSString *s = [[NSString alloc] initWithBytes:buf length:2 * n encoding:NSASCIIStringEncoding];
    free(buf);
    return s;
}

static pid_t script_mem_pid_lookup(NSString *name) {
    if (!name.length) return 0;
    static NSString *cacheName; static pid_t cachePid; static NSTimeInterval cacheTime;
    NSTimeInterval now = NSDate.date.timeIntervalSince1970;
    if (cacheName && [cacheName isEqualToString:name] && now - cacheTime < (cachePid > 0 ? 2.0 : 0.5)) return cachePid;
    NSString *err = nil;
    NSArray<NSDictionary *> *list = jinsb_engine_process_list(name, &err);
    pid_t found = 0;
    for (NSDictionary *e in list) {
        if ([e[@"name"] isKindOfClass:NSString.class] && [e[@"name"] isEqualToString:name]) { found = (pid_t)[e[@"pid"] intValue]; break; }
    }
    cacheName = [name copy]; cachePid = found; cacheTime = now;
    return found;
}

static NSDictionary *script_mem_module_lookup(pid_t pid, NSString *name) {
    if (pid <= 0) pid = jinsb_engine_attached_pid();
    if (!mem_pid_is_target(pid) || !name.length) return nil;
    static NSMutableDictionary *cache; static dispatch_once_t once; dispatch_once(&once, ^{ cache = [NSMutableDictionary dictionary]; });
    NSString *key = [NSString stringWithFormat:@"%d|%@", (int)pid, name];
    NSTimeInterval now = NSDate.date.timeIntervalSince1970;
    id hit = nil;
    @synchronized (cache) { hit = cache[key]; if (hit && now - [hit[@"t"] doubleValue] < 5.0) return hit[@"v"] == NSNull.null ? nil : hit[@"v"]; }
    NSString *err = nil;
    NSDictionary *regions = jinsb_engine_regions(pid, &err);
    NSDictionary *found = nil;
    if (regions) {
        for (NSDictionary *m in regions[@"modules"] ?: @[]) {
            NSString *mn = m[@"name"];
            if (![mn isKindOfClass:NSString.class]) continue;
            if ([mn isEqualToString:name] || [mn hasSuffix:[@"/" stringByAppendingString:name]]) {
                NSString *startText = [m[@"start"] isKindOfClass:NSString.class] ? m[@"start"] : nil;
                NSString *endText = [m[@"end"] isKindOfClass:NSString.class] ? m[@"end"] : nil;
                uint64_t start = startText ? strtoull(startText.UTF8String, NULL, 0) : 0;
                uint64_t end = endText ? strtoull(endText.UTF8String, NULL, 0) : 0;
                if (!start) continue;
                found = @{@"name": mn, @"start": @(start), @"end": @(end), @"isMain": @([m[@"isMain"] boolValue] ? YES : NO)};
                break;
            }
        }
    }
    @synchronized (cache) { cache[key] = @{@"t": @(now), @"v": found ?: NSNull.null}; }
    return found;
}

// ---------------- touch JS API (synthetic touch injection through the compiled TouchInject tweak) ----------------
// Exposes touch.down/move/up/cancel/tap/status to persistent scripts. All calls run on rl_tweak_queue (script timers /
// script_eval) and go through the same touchinject_* entry points as MCP touch_inject (safe APIs: iohid_local ->
// iohid_sb; bks_send is rejected by TouchInject). Per-script finger ownership lets stop/reload/switch-off release
// only this script's synthetic fingers one by one. Never use an all-finger cancel fallback: a synthetic
// up/cancel must only ever target that script's own synthetic finger id and never a physical finger.
static NSMutableDictionary<NSString *, NSMutableSet<NSNumber *> *> *gScriptTouchFingers;

static NSMutableDictionary *script_touch_fingers(void) {
    if (!gScriptTouchFingers) gScriptTouchFingers = [NSMutableDictionary dictionary];
    return gScriptTouchFingers;
}
static void script_touch_owner_add(NSString *identifier, int finger) {
    if (!identifier.length || finger < 0 || finger > 7) return;
    @synchronized (script_touch_fingers()) {
        NSMutableSet *set = gScriptTouchFingers[identifier];
        if (!set) { set = [NSMutableSet set]; gScriptTouchFingers[identifier] = set; }
        [set addObject:@(finger)];
    }
}
static void script_touch_owner_remove(NSString *identifier, int finger) {
    if (!identifier.length) return;
    @synchronized (script_touch_fingers()) {
        NSMutableSet *set = gScriptTouchFingers[identifier];
        [set removeObject:@(finger)];
        if (!set.count) [gScriptTouchFingers removeObjectForKey:identifier];
    }
}
static void script_touch_owner_clear_all(void) {
    @synchronized (script_touch_fingers()) { [gScriptTouchFingers removeAllObjects]; }
}
static void script_touch_release_owner(NSString *identifier) {
#ifndef RL_APP_ENGINE
    if (!identifier.length) return;
    NSMutableSet *set = nil;
    @synchronized (script_touch_fingers()) { set = [gScriptTouchFingers[identifier] copy]; [gScriptTouchFingers removeObjectForKey:identifier]; }
    if (!set.count || !g_rl_ready) return;
    for (NSNumber *n in set) {
        @try { (void)touchinject_phase(@"cancel", NAN, NAN, n.intValue, nil, nil); }
        @catch (id e) {}
    }
#endif
}
void script_touch_release_all(void) {
#ifndef RL_APP_ENGINE
    if (!g_rl_ready) return;
    dispatch_block_t rel = ^{
        NSMutableSet *all = [NSMutableSet set];
        @synchronized (script_touch_fingers()) { for (NSMutableSet *s in gScriptTouchFingers.allValues) [all unionSet:s]; [gScriptTouchFingers removeAllObjects]; }
        if (!all.count) return;
        for (NSNumber *n in all) {
            @try { (void)touchinject_phase(@"cancel", NAN, NAN, n.intValue, nil, nil); }
            @catch (id e) {}
        }
    };
    if (rl_on_tweak_thread()) rel();
    else {
        dispatch_semaphore_t sem = dispatch_semaphore_create(0);
        dispatch_async(rl_tweak_queue(), ^{ @autoreleasepool { rel(); dispatch_semaphore_signal(sem); } });
        dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)));
    }
#endif
}
static BOOL script_touch_api_disabled(NSString *api) {
    NSString *a = [[(api ?: @"") stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString];
    return [a isEqualToString:@"bks_send"] || [a isEqualToString:@"bks"] || [a isEqualToString:@"bkks"] || [a isEqualToString:@"bks_focused"];
}
static void script_touch_opts(JSValue *opts, int *finger, BOOL *hasFinger, NSString **api, NSString **space, double *durationMs, BOOL *all) {
    *finger = 0; *hasFinger = NO; *api = nil; *space = nil; *durationMs = NAN; *all = NO;
    if (!opts || !opts.isObject || opts.isNull || opts.isUndefined) return;
    @try {
        JSValue *f = opts[@"id"];
        if (!f || f.isUndefined || f.isNull) f = opts[@"finger"];
        if (!f || f.isUndefined || f.isNull) f = opts[@"fingerId"];
        if (f && !f.isUndefined && !f.isNull) {
            if (f.isNumber) { *finger = (int)f.toInt32; *hasFinger = YES; }
            else if (f.isString) { *finger = (int)strtol(f.toString.UTF8String, NULL, 0); *hasFinger = YES; }
        }
        JSValue *a = opts[@"api"]; if (a && a.isString && a.toString.length) *api = a.toString;
        JSValue *s = opts[@"space"]; if (s && s.isString && s.toString.length) *space = s.toString;
        JSValue *d = opts[@"durationMs"]; if (!d || d.isUndefined || d.isNull) d = opts[@"duration"];
        if (d && d.isNumber) *durationMs = d.toDouble;
        JSValue *al = opts[@"all"]; if (al && al.isBoolean) *all = al.toBool;
    } @catch (id e) {}
}
static NSDictionary *script_touch_compact(NSDictionary *r, NSString *phase, double fx, double fy) {
    if (![r isKindOfClass:NSDictionary.class]) return @{@"ok": @NO, @"api": @"", @"error": @"touch returned no result", @"action": phase ?: @""};
    NSDictionary *coords = [r[@"coords"] isKindOfClass:NSDictionary.class] ? r[@"coords"] : @{};
    NSMutableDictionary *o = [NSMutableDictionary dictionary];
    o[@"ok"] = @([r[@"ok"] boolValue]);
    o[@"api"] = [r[@"api"] isKindOfClass:NSString.class] ? r[@"api"] : @"";
    o[@"error"] = [r[@"error"] isKindOfClass:NSString.class] ? r[@"error"] : @"";
    o[@"action"] = [r[@"action"] isKindOfClass:NSString.class] ? r[@"action"] : (phase ?: @"");
    id ux = coords[@"uprightX"], uy = coords[@"uprightY"];
    if ([ux isKindOfClass:NSNumber.class]) o[@"x"] = ux; else if (isfinite(fx)) o[@"x"] = @(fx);
    if ([uy isKindOfClass:NSNumber.class]) o[@"y"] = uy; else if (isfinite(fy)) o[@"y"] = @(fy);
    for (NSString *k in @[@"fingerId", @"sent", @"counts", @"released", @"residualRisk", @"cleanupOk", @"cleanupError"]) {
        if (r[k] != nil) o[k] = r[k];
    }
    return o;
}
static JSValue *script_touch_error(JSContext *mc, NSString *msg) {
    return obj_to_js(@{@"ok": @NO, @"api": @"", @"error": msg ?: @"touch error"}, mc);
}
static void script_bind_touch(JSContext *c, NSString *identifier) {
    JSValue *touch = [JSValue valueWithNewObjectInContext:c];
    touch[@"available"] = ^BOOL(void) { return g_rl_ready ? YES : NO; };
    touch[@"down"] = ^JSValue *(JSValue *xV, JSValue *yV, JSValue *opts) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return script_touch_error(mc, @"bridge is not ready (Inject first)");
        if (!xV.isNumber || !yV.isNumber) return script_touch_error(mc, @"x and y must be numbers (upright logical points)");
        int finger = 0; BOOL hasFinger = NO, all = NO; NSString *api = nil, *space = nil; double dur = NAN;
        script_touch_opts(opts, &finger, &hasFinger, &api, &space, &dur, &all);
        if (finger < 0 || finger > 7) return script_touch_error(mc, @"finger id must be 0..7");
        if (script_touch_api_disabled(api)) return script_touch_error(mc, @"api bks_send is disabled; use auto / iohid_local / iohid_sb");
        @try {
            NSDictionary *r = touchinject_phase(@"down", xV.toDouble, yV.toDouble, finger, space, api);
            NSDictionary *o = script_touch_compact(r, @"down", xV.toDouble, yV.toDouble);
            if ([o[@"ok"] boolValue]) script_touch_owner_add(identifier, finger);
            return obj_to_js(o, mc);
        } @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.down exception: %@", e]); }
    };
    touch[@"move"] = ^JSValue *(JSValue *xV, JSValue *yV, JSValue *opts) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return script_touch_error(mc, @"bridge is not ready (Inject first)");
        if (!xV.isNumber || !yV.isNumber) return script_touch_error(mc, @"x and y must be numbers (upright logical points)");
        int finger = 0; BOOL hasFinger = NO, all = NO; NSString *api = nil, *space = nil; double dur = NAN;
        script_touch_opts(opts, &finger, &hasFinger, &api, &space, &dur, &all);
        if (finger < 0 || finger > 7) return script_touch_error(mc, @"finger id must be 0..7");
        if (script_touch_api_disabled(api)) return script_touch_error(mc, @"api bks_send is disabled; use auto / iohid_local / iohid_sb");
        @try {
            NSDictionary *r = touchinject_phase(@"move", xV.toDouble, yV.toDouble, finger, space, api);
            return obj_to_js(script_touch_compact(r, @"move", xV.toDouble, yV.toDouble), mc);
        } @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.move exception: %@", e]); }
    };
    touch[@"up"] = ^JSValue *(JSValue *xV, JSValue *yV, JSValue *opts) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return script_touch_error(mc, @"bridge is not ready (Inject first)");
        if (!xV.isNumber || !yV.isNumber) return script_touch_error(mc, @"x and y must be numbers (upright logical points)");
        int finger = 0; BOOL hasFinger = NO, all = NO; NSString *api = nil, *space = nil; double dur = NAN;
        script_touch_opts(opts, &finger, &hasFinger, &api, &space, &dur, &all);
        if (finger < 0 || finger > 7) return script_touch_error(mc, @"finger id must be 0..7");
        if (script_touch_api_disabled(api)) return script_touch_error(mc, @"api bks_send is disabled; use auto / iohid_local / iohid_sb");
        @try {
            NSDictionary *r = touchinject_phase(@"up", xV.toDouble, yV.toDouble, finger, space, api);
            NSDictionary *o = script_touch_compact(r, @"up", xV.toDouble, yV.toDouble);
            if ([o[@"ok"] boolValue]) script_touch_owner_remove(identifier, finger);
            return obj_to_js(o, mc);
        } @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.up exception: %@", e]); }
    };
    touch[@"cancel"] = ^JSValue *(JSValue *opts) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return script_touch_error(mc, @"bridge is not ready (Inject first)");
        int finger = 0; BOOL hasFinger = NO, all = NO; NSString *api = nil, *space = nil; double dur = NAN;
        script_touch_opts(opts, &finger, &hasFinger, &api, &space, &dur, &all);
        if (finger < 0 || finger > 7) return script_touch_error(mc, @"finger id must be 0..7");
        if (script_touch_api_disabled(api)) return script_touch_error(mc, @"api bks_send is disabled; use auto / iohid_local / iohid_sb");
        @try {
            if (!all && hasFinger) {
                NSDictionary *r = touchinject_phase(@"cancel", NAN, NAN, finger, space, api);
                if ([r[@"ok"] boolValue]) script_touch_owner_remove(identifier, finger);
                return obj_to_js(script_touch_compact(r, @"cancel", NAN, NAN), mc);
            }
            // No id / all:true cancels only the synthetic fingers owned by this script, one by one.
            // Global all-finger cancel is never used by the JS API.
            NSMutableSet *owned = [NSMutableSet set];
            @synchronized (script_touch_fingers()) {
                NSMutableSet *set = gScriptTouchFingers[identifier];
                if (set) { [owned unionSet:set]; [gScriptTouchFingers removeObjectForKey:identifier]; }
            }
            NSMutableArray *rows = [NSMutableArray array];
            int sent = 0, errors = 0;
            for (NSNumber *n in owned) {
                NSDictionary *r = touchinject_phase(@"cancel", NAN, NAN, n.intValue, space, api);
                BOOL ok = [r[@"ok"] boolValue];
                if (ok) sent++; else errors++;
                [rows addObject:@{@"id": n, @"ok": @(ok ? YES : NO),
                                  @"error": [r[@"error"] isKindOfClass:NSString.class] ? r[@"error"] : @"",
                                  @"api": [r[@"api"] isKindOfClass:NSString.class] ? r[@"api"] : @""}];
            }
            BOOL okAll = errors == 0 ? YES : NO;
            NSDictionary *out = @{@"ok": @(okAll), @"action": @"cancel", @"scope": @"owned",
                                  @"fingerCount": @(owned.count), @"sent": @(sent), @"errors": @(errors),
                                  @"fingers": rows, @"api": @"",
                                  @"error": okAll ? @"" : [NSString stringWithFormat:@"owned finger cancel failed (%d of %d)", errors, (int)owned.count]};
            return obj_to_js(out, mc);
        } @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.cancel exception: %@", e]); }
    };
    touch[@"tap"] = ^JSValue *(JSValue *xV, JSValue *yV, JSValue *durV) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return script_touch_error(mc, @"bridge is not ready (Inject first)");
        if (!xV.isNumber || !yV.isNumber) return script_touch_error(mc, @"x and y must be numbers (upright logical points)");
        double dur = (durV && durV.isNumber) ? durV.toDouble : 30.0;
        @try {
            NSDictionary *r = touchinject_tap_ex(xV.toDouble, yV.toDouble, dur, 0, nil, nil);
            NSDictionary *o = script_touch_compact(r, @"tap", xV.toDouble, yV.toDouble);
            return obj_to_js(o, mc);
        } @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.tap exception: %@", e]); }
    };
    touch[@"status"] = ^JSValue *(void) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return obj_to_js(@{@"ok": @NO, @"installed": @NO, @"error": @"bridge is not ready (Inject first)"}, mc);
        @try { return obj_to_js(touchinject_status() ?: @{@"ok": @NO, @"error": @"status unavailable"}, mc); }
        @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.status exception: %@", e]); }
    };
    // Fast physical-touch check (non-synthetic finger down; reserved synthetic ids excluded). AutoAim can
    // call touch.physicalActive() every tick and release its synthetic finger immediately when true.
    touch[@"physicalActive"] = ^BOOL(void) {
        if (!g_rl_ready) return NO;
        @try { return touchinject_physical_active() ? YES : NO; } @catch (id e) { return NO; }
    };
    touch[@"physicalStatus"] = ^JSValue *(void) {
        JSContext *mc = [JSContext currentContext];
        if (!g_rl_ready) return obj_to_js(@{@"ok": @NO, @"error": @"bridge is not ready (Inject first)"}, mc);
        @try { return obj_to_js(touchinject_physical_status() ?: @{@"ok": @NO, @"error": @"physical status unavailable"}, mc); }
        @catch (id e) { return script_touch_error(mc, [NSString stringWithFormat:@"touch.physicalStatus exception: %@", e]); }
    };
    c[@"touch"] = touch;
    // JS wrappers keep the block arity exact (opts / durationMs are optional in the public API): the Objective-C
    // blocks always receive all arguments (e.g. touch.cancel() -> cancel({}), touch.tap(x,y) -> tap(x,y,30)).
    @try {
        [c evaluateScript:
            @"(function(){var t=touch;if(!t)return;"
             "var d=t.down,m=t.move,u=t.up,c=t.cancel,p=t.tap;"
             "t.down=function(x,y,o){return d(x,y,o||{});};"
             "t.move=function(x,y,o){return m(x,y,o||{});};"
             "t.up=function(x,y,o){return u(x,y,o||{});};"
             "t.cancel=function(o){return c(o||{});};"
             "t.tap=function(x,y,ms){return p(x,y,ms===undefined?30:ms);};"
             "})();"];
    } @catch (id e) {}
}

static void script_bind_mem_overlay(JSContext *c, NSString *identifier) {
    JSValue *mem = [JSValue valueWithNewObjectInContext:c];
    mem[@"engineReady"] = ^BOOL(void) { return jinsb_engine_running() ? YES : NO; };
    mem[@"attachedPid"] = ^double(void) { return (double)jinsb_engine_attached_pid(); };
    mem[@"attachedName"] = ^NSString *(void) {
        NSDictionary *t = jinsb_engine_target_status();
        id n = t[@"name"];
        return [n isKindOfClass:NSString.class] ? n : @"";
    };
    mem[@"pid"] = ^double(NSString *name) { return (double)script_mem_pid_lookup(name); };
    mem[@"module"] = ^JSValue *(JSValue *pidV, NSString *name) {
        JSContext *mc = [JSContext currentContext];
        NSString *modName = [name isKindOfClass:NSString.class] ? name : nil;
        pid_t pid = 0;
        if (!modName.length && pidV && pidV.isString) {
            // single-argument form: mem.module("Game")
            NSString *proc = pidV.toString;
            NSDictionary *t = jinsb_engine_target_status();
            if ([t[@"name"] isKindOfClass:NSString.class] && [t[@"name"] isEqualToString:proc]) pid = jinsb_engine_attached_pid();
            else pid = script_mem_pid_lookup(proc);
            modName = [proc hasPrefix:@"/"] ? proc : [@"/" stringByAppendingString:proc];
        } else {
            pid = script_pid(pidV);
        }
        NSDictionary *m = script_mem_module_lookup(pid, modName);
        return m ? obj_to_js(m, mc) : [JSValue valueWithNullInContext:mc];
    };
    mem[@"moduleBase"] = ^double(NSString *name) {
        if (![name isKindOfClass:NSString.class] || !name.length) return 0;
        NSDictionary *t = jinsb_engine_target_status();
        pid_t pid = 0;
        if ([t[@"name"] isKindOfClass:NSString.class] && [t[@"name"] isEqualToString:name]) pid = jinsb_engine_attached_pid();
        else pid = script_mem_pid_lookup(name);
        if (pid <= 0) return 0;
        NSString *path = [name hasPrefix:@"/"] ? name : [@"/" stringByAppendingString:name];
        NSDictionary *m = script_mem_module_lookup(pid, path);
        return m ? [m[@"start"] doubleValue] : 0;
    };
    mem[@"status"] = ^JSValue *(void) {
        JSContext *mc = [JSContext currentContext];
        NSDictionary *t = jinsb_engine_target_status();
        NSDictionary *engine = jinsb_engine_status() ?: @{};
        id n = t[@"name"];
        NSString *carrier = [engine[@"carrier"] isKindOfClass:NSString.class] ? engine[@"carrier"] : @"";
        NSDictionary *d = @{@"engineReady": @(jinsb_engine_running() ? YES : NO), @"attachedPid": @((double)jinsb_engine_attached_pid()), @"attachedName": [n isKindOfClass:NSString.class] ? n : @"",
                            @"carrier": carrier, @"socketCarrier": @([engine[@"socketCarrier"] boolValue] ? YES : NO), @"bulkRead": @([engine[@"bulkRead"] boolValue] ? YES : NO)};
        return obj_to_js(d, mc);
    };
    // Read helpers accept both (pid, addr) and the convenience form (addr) for the attached process.
    #define SCRIPT_MEM_ARGS(pidVar, addrVar) \
        pid_t pidVar; uint64_t addrVar; \
        if (!addrV || addrV.isUndefined || addrV.isNull) { pidVar = jinsb_engine_attached_pid(); addrVar = script_addr(pidV); } \
        else { pidVar = script_pid(pidV); addrVar = script_addr(addrV); }
    #define SCRIPT_MEM_NUM(key, T, EXPR) mem[key] = ^JSValue *(JSValue *pidV, JSValue *addrV) { \
        JSContext *mc = [JSContext currentContext]; \
        SCRIPT_MEM_ARGS(pid, addr) \
        if (!mem_pid_is_target(pid) || !addr) return [JSValue valueWithNullInContext:mc]; \
        T v = 0; \
        if (!jinsb_engine_read_fast(pid, addr, &v, sizeof v, NULL)) return [JSValue valueWithNullInContext:mc]; \
        return [JSValue valueWithDouble:(double)(EXPR) inContext:mc]; };
    SCRIPT_MEM_NUM(@"u8", uint8_t, v)
    SCRIPT_MEM_NUM(@"u16", uint16_t, v)
    SCRIPT_MEM_NUM(@"u32", uint32_t, v)
    SCRIPT_MEM_NUM(@"s32", int32_t, v)
    SCRIPT_MEM_NUM(@"u64", uint64_t, v)
    SCRIPT_MEM_NUM(@"s64", int64_t, v)
    SCRIPT_MEM_NUM(@"f32", float, v)
    SCRIPT_MEM_NUM(@"f64", double, v)
    #undef SCRIPT_MEM_NUM
    mem[@"vec3f"] = ^JSValue *(JSValue *pidV, JSValue *addrV) {
        JSContext *mc = [JSContext currentContext];
        SCRIPT_MEM_ARGS(pid, addr)
        float v[3] = {0, 0, 0};
        if (!mem_pid_is_target(pid) || !addr || !jinsb_engine_read_fast(pid, addr, v, sizeof v, NULL)) return [JSValue valueWithNullInContext:mc];
        JSValue *a = [JSValue valueWithNewArrayInContext:mc];
        a[0] = @((double)v[0]); a[1] = @((double)v[1]); a[2] = @((double)v[2]);
        return a;
    };
    mem[@"readBytes"] = ^JSValue *(JSValue *pidV, JSValue *addrV, JSValue *lenV) {
        JSContext *mc = [JSContext currentContext];
        pid_t pid; uint64_t addr; double lenD;
        if (!lenV || lenV.isUndefined || lenV.isNull) {
            pid = jinsb_engine_attached_pid(); addr = script_addr(pidV);
            lenD = (addrV && addrV.isNumber) ? addrV.toDouble : -1;
        } else { pid = script_pid(pidV); addr = script_addr(addrV); lenD = lenV.toDouble; }
        if (!mem_pid_is_target(pid) || !addr || lenD < 0 || lenD > 65536) return [JSValue valueWithNullInContext:mc];
        NSUInteger len = (NSUInteger)lenD;
        if (!len) return [JSValue valueWithNewArrayInContext:mc];
        uint8_t *buf = (uint8_t *)malloc(len);
        if (!buf) return [JSValue valueWithNullInContext:mc];
        BOOL ok = jinsb_engine_read_fast(pid, addr, buf, len, NULL);
        if (!ok) { free(buf); return [JSValue valueWithNullInContext:mc]; }
        JSValue *a = [JSValue valueWithNewArrayInContext:mc];
        for (NSUInteger i = 0; i < len; i++) a[i] = @(buf[i]);
        free(buf);
        return a;
    };
    mem[@"readHex"] = ^NSString *(JSValue *pidV, JSValue *addrV, JSValue *lenV) {
        pid_t pid; uint64_t addr; double lenD;
        if (!lenV || lenV.isUndefined || lenV.isNull) {
            pid = jinsb_engine_attached_pid(); addr = script_addr(pidV);
            lenD = (addrV && addrV.isNumber) ? addrV.toDouble : -1;
        } else { pid = script_pid(pidV); addr = script_addr(addrV); lenD = lenV.toDouble; }
        if (!mem_pid_is_target(pid) || !addr || lenD < 0 || lenD > 524288) return nil;
        NSUInteger len = (NSUInteger)lenD;
        if (!len) return @"";
        uint8_t *buf = (uint8_t *)malloc(len);
        if (!buf) return nil;
        NSString *out = nil;
        if (jinsb_engine_read_fast(pid, addr, buf, len, NULL)) out = script_hex_encode(buf, len);
        free(buf);
        return out;
    };
    mem[@"readCString"] = ^NSString *(JSValue *pidV, JSValue *addrV, JSValue *maxV) {
        pid_t pid; uint64_t addr; double maxD = 256;
        if (!maxV || maxV.isUndefined || maxV.isNull) {
            pid = jinsb_engine_attached_pid(); addr = script_addr(pidV);
            if (addrV && addrV.isNumber) maxD = addrV.toDouble;
        } else { pid = script_pid(pidV); addr = script_addr(addrV); maxD = maxV.toDouble; }
        NSUInteger maxLen = (maxD > 0 && maxD <= 4096) ? (NSUInteger)maxD : 256;
        if (!mem_pid_is_target(pid) || !addr) return nil;
        uint8_t *buf = (uint8_t *)malloc(maxLen + 1);
        if (!buf) return nil;
        NSString *out = nil;
        if (jinsb_engine_read_fast(pid, addr, buf, maxLen, NULL)) {
            buf[maxLen] = 0;
            NSUInteger n = 0; while (n < maxLen && buf[n]) n++;
            out = [[NSString alloc] initWithBytes:buf length:n encoding:NSUTF8StringEncoding];
            if (!out) out = [[NSString alloc] initWithBytes:buf length:n encoding:NSISOLatin1StringEncoding];
        }
        free(buf);
        return out;
    };
    #undef SCRIPT_MEM_ARGS
    c[@"mem"] = mem;

    JSValue *overlay = [JSValue valueWithNewObjectInContext:c];
    overlay[@"show"] = ^BOOL(void) {
        script_canvas_set_owner(identifier);
        NSString *err = nil;
        BOOL ok = script_canvas_show(&err);
        if (!ok) rl_log(@"[JS %@] overlay.show: %@", identifier, err ?: @"failed");
        return ok;
    };
    overlay[@"hide"] = ^{ script_canvas_hide(); };
    overlay[@"reset"] = ^{ script_canvas_reset(); };
    overlay[@"shown"] = ^BOOL(void) { return script_canvas_shown() ? YES : NO; };
    overlay[@"draw"] = ^BOOL(JSValue *scene) {
        JSContext *mc = [JSContext currentContext];
        NSString *json = nil;
        if (scene.isString) json = scene.toString;
        else if (scene.isObject) {
            JSValue *s = [mc[@"JSON"] invokeMethod:@"stringify" withArguments:@[scene]];
            if (mc.exception) { mc.exception = nil; return NO; }
            if (s && s.isString) json = s.toString;
        }
        if (!json.length) return NO;
        script_canvas_set_owner(identifier);
        NSString *err = nil;
        BOOL ok = script_canvas_draw_json(json, &err);
        if (!ok && !(err && [err hasPrefix:@"dropped"])) {
            static int logged;
            if (logged++ < 5) rl_log(@"[JS %@] overlay.draw: %@", identifier, err ?: @"failed");
        }
        return ok;
    };
    overlay[@"loadHTML"] = ^BOOL(NSString *html) {
        script_canvas_set_owner(identifier);
        NSString *err = nil;
        BOOL ok = script_canvas_load_html(html, &err);
        if (!ok) rl_log(@"[JS %@] overlay.loadHTML: %@", identifier, err ?: @"failed");
        return ok;
    };
    overlay[@"eval"] = ^BOOL(NSString *js) {
        script_canvas_set_owner(identifier);
        NSString *err = nil;
        return script_canvas_eval(js, &err) ? YES : NO;
    };
    overlay[@"setRecordMode"] = ^(NSString *mode) {
        script_canvas_set_record_mode(mode);
    };
    overlay[@"recordMode"] = ^NSString *(void) { return script_canvas_record_mode() ?: @""; };
    overlay[@"setPresentMode"] = ^(NSString *mode) {
        script_canvas_set_present_mode(mode);
    };
    overlay[@"presentMode"] = ^NSString *(void) { return script_canvas_present_mode() ?: @""; };
    overlay[@"setRendererMode"] = ^(NSString *mode) {
        script_canvas_set_renderer_mode(mode);
    };
    overlay[@"rendererMode"] = ^NSString *(void) { return script_canvas_renderer_mode() ?: @""; };
    overlay[@"setCaptureProtection"] = ^(NSString *mode) {
        script_canvas_set_capture_protection(mode);
    };
    overlay[@"captureProtection"] = ^NSString *(void) { return script_canvas_capture_protection() ?: @""; };
    overlay[@"setCaptureProtectionMethod"] = ^(NSString *method) {
        script_canvas_set_capture_protection_method(method);
    };
    overlay[@"captureProtectionMethod"] = ^NSString *(void) { return script_canvas_capture_protection_method() ?: @""; };
    overlay[@"title"] = ^NSString *(void) { return script_canvas_title() ?: @""; };
    overlay[@"orientation"] = ^JSValue *(void) { return obj_to_js(script_canvas_orientation(), [JSContext currentContext]); };
    overlay[@"status"] = ^JSValue *(void) { return obj_to_js(script_canvas_status(), [JSContext currentContext]); };
    c[@"overlay"] = overlay;

    // TouchGuard (ghost-touch blocker) primitive API for the Sources script package com.shafuneko.touchguard.
    // The compiled TouchGuard tweak owns the SpringBoard window / hit test / capture buffer; the script owns the
    // runtime configuration, recording session, clustering, circle list, persistence and settings UI.
    JSValue *tg = [JSValue valueWithNewObjectInContext:c];
    tg[@"available"] = ^BOOL(void) { return touchguard_primitive_available() ? YES : NO; };
    tg[@"configure"] = ^JSValue *(JSValue *config) {
        JSContext *mc = [JSContext currentContext];
        NSString *json = nil;
        if (config && config.isString) json = config.toString;
        else if (config && config.isObject) {
            @try {
                JSValue *s = [mc[@"JSON"] invokeMethod:@"stringify" withArguments:@[config]];
                if (!mc.exception && s && s.isString) json = s.toString;
            } @catch (id e) { json = nil; }
            if (mc.exception) mc.exception = nil;
        }
        NSDictionary *cfg = nil;
        if (json.length) {
            NSData *d = [json dataUsingEncoding:NSUTF8StringEncoding];
            id o = d ? [NSJSONSerialization JSONObjectWithData:d options:0 error:NULL] : nil;
            if ([o isKindOfClass:NSDictionary.class]) cfg = (NSDictionary *)o;
        }
        return obj_to_js(touchguard_primitive_configure(identifier, cfg ?: @{}) ?: @{}, mc);
    };
    tg[@"start"] = ^JSValue *(double maxSeconds) {
        return obj_to_js(touchguard_primitive_start_recording(maxSeconds) ?: @{}, [JSContext currentContext]);
    };
    tg[@"stop"] = ^JSValue *(void) {
        return obj_to_js(touchguard_primitive_stop_recording() ?: @{}, [JSContext currentContext]);
    };
    tg[@"takePoints"] = ^JSValue *(void) {
        return obj_to_js(touchguard_primitive_take_points() ?: @{}, [JSContext currentContext]);
    };
    tg[@"release"] = ^{ touchguard_primitive_release(identifier); };
    tg[@"status"] = ^JSValue *(void) {
        return obj_to_js(touchguard_status() ?: @{}, [JSContext currentContext]);
    };
    c[@"touchguard"] = tg;
    script_bind_touch(c, identifier);
}
#endif // !RL_APP_ENGINE

static ScriptTweak *make_tweak(NSString *identifier) {
    once(); ScriptTweak *tw = [ScriptTweak new]; tw.identifier = identifier; tw.active = YES; tw.keep = [NSMutableArray array]; tw.switches = [NSMutableArray array]; tw.fixed = [NSMutableArray array]; tw.timers = [NSMutableArray array]; tw.startedAt = NSDate.date.timeIntervalSince1970;
    JSContext *c = [[JSContext alloc] initWithVirtualMachine:gVM]; tw.context = c; c.name = identifier; __weak ScriptTweak *weak = tw;
    c.exceptionHandler = ^(JSContext *cc, JSValue *e) { cc.exception = e; };
    c[@"__log"] = ^(NSString *line) { rl_log(@"[JS %@] %@", identifier, line); };
    c[@"__send"] = ^JSValue *(JSValue *target, NSString *name, JSValue *args) { return js_send([JSContext currentContext], target, name, args); };
    c[@"__cls"] = ^JSValue *(NSString *name) { JSContext *cc = [JSContext currentContext]; Class k = rl_getClass(name.UTF8String);
        if (!k) return [JSValue valueWithNullInContext:cc];
        RLProxy *p = rl_as_proxy((id)k); if (p && !p.remote) return [JSValue valueWithNullInContext:cc];
        return obj_to_js((id)k, cc); };
    c[@"__hook"] = ^BOOL(NSString *cname, NSString *sname, JSValue *fn) {
        JSContext *cc = [JSContext currentContext]; ScriptTweak *t = weak; if (!t || !fn.isObject) return NO;
        BOOL meta = [cname hasPrefix:@"+"]; if (meta || [cname hasPrefix:@"-"]) cname = [cname substringFromIndex:1];
        Class k = rl_getClass(cname.UTF8String); RLProxy *p = rl_as_proxy((id)k);
        if (!k || !p || !p.remote) { rl_log(@"[JS %@] hook: SpringBoard has no class %@", identifier, cname); return NO; }
        Class target = meta ? rl_object_getClass((id)k) : k; SEL sel = sel_registerName(sname.UTF8String);
        if (!target || !rl_class_getInstanceMethod(target, sel)) { rl_log(@"[JS %@] hook: %c[%@ %@] does not exist", identifier, meta ? '+' : '-', cname, sname); return NO; }
        ScriptHook *hk = [ScriptHook new]; hk.tweak = t; hk.fn = fn; hk.name = sname; [t.keep addObject:hk];
        int token = rl_hook_generic(target, sel, js_hook, (__bridge void *)hk);
        if (token < 0) { rl_log(@"[JS %@] hook: %c[%@ %@] could not be hooked", identifier, meta ? '+' : '-', cname, sname); return NO; }
        (void)cc; return YES; };
    // filter(): an array argument goes through an NSPredicate in the target itself, on whatever thread the method is called
    c[@"__filter"] = ^JSValue *(NSString *cname, NSString *sname, int n, NSString *format) {
        JSContext *cc = [JSContext currentContext]; ScriptTweak *t = weak; ScriptFixed *f = nil; BOOL meta = [cname hasPrefix:@"+"]; NSString *plain = meta || [cname hasPrefix:@"-"] ? [cname substringFromIndex:1] : cname;
        @try { [NSPredicate predicateWithFormat:format]; } @catch (id e) { rl_log(@"[JS %@] filter: %@", t.identifier, e); format = nil; }
        Class k = format ? rl_getClass(plain.UTF8String) : Nil; if (k && meta) k = object_getClass(k); if (format && !k) rl_log(@"[JS %@] filter: class %@ does not exist", t.identifier, plain);
        int token = k && t ? rl_hook_filter(k, sel_registerName(sname.UTF8String), n, format.UTF8String) : -1;
        if (token >= 0) { f = [ScriptFixed new]; f->filter = YES; f->token = token; f->wanted = f->on = YES; [t.fixed addObject:f]; fixed_apply(t, f); }
        return [JSValue valueWithObject:^(BOOL on) { ScriptTweak *t2 = weak; if (!f || !t2) return; f->wanted = on; fixed_apply(t2, f); } inContext:cc]; };
    c[@"__always"] = ^JSValue *(NSString *cname, NSString *sname, int one) {
        JSContext *cc = [JSContext currentContext]; ScriptTweak *t = weak; ScriptFixed *f = t ? fixed_make(t, cname, sname, one) : nil;
        return [JSValue valueWithObject:^(BOOL on) { ScriptTweak *t2 = weak; if (!f || !t2) return; f->wanted = on; fixed_apply(t2, f); } inContext:cc]; };
    c[@"__views"] = ^JSValue *(NSString *name) { JSContext *cc = [JSContext currentContext]; JSValue *a = [JSValue valueWithNewArrayInContext:cc]; NSUInteger i = 0;
        for (id v in rl_find_views(name.UTF8String)) a[i++] = obj_to_js(v, cc); return a; };
    c[@"__pref"] = ^JSValue *(NSString *key) { return obj_to_js(prefs_get(identifier, key), [JSContext currentContext]); };
    c[@"__setPref"] = ^(NSString *key, JSValue *v) { id value = v.isBoolean ? @(v.toBool) : v.isNumber ? v.toNumber : v.isString ? v.toString : nil; BOOL known = NO;
        for (NSDictionary *r in prefs_schema(identifier)) known |= [r[@"key"] isEqual:key]; if (value && known) prefs_set(identifier, key, value); else rl_log(@"[JS %@] setPref: %@", identifier, known ? @"a text, a number or true/false is needed" : @"no such setting"); };
    c[@"__onPrefs"] = ^(JSValue *fn) { ScriptTweak *t = weak; if (!t || !fn.isObject) return; [t.keep addObject:fn];
        rl_pref_changed(identifier.UTF8String, ^{ dispatch_async(rl_tweak_queue(), ^{ ScriptTweak *t2 = weak; if (t2.active && g_rl_ready) run_guarded(t2, @"onPrefs", ^{ [fn callWithArguments:@[]]; }); }); }); };
    c[@"__onSwitch"] = ^(JSValue *fn) { ScriptTweak *t = weak; if (t && fn.isObject) [t.switches addObject:fn]; };
    c[@"__gone"] = ^(JSValue *target, NSString *sel, double arg) { id o = js_to_obj(target); if (o) rl_when_app_gone(o, sel_registerName(sel.UTF8String), (NSUInteger)arg); };
    c[@"__post"] = ^(NSString *name) { notify_post(name.UTF8String); };
    c[@"__traffic"] = ^NSArray *{       // (what goes through a tunnel or from phone to phone is counted on the link below)
        double got = 0, sent = 0; struct ifaddrs *list = NULL; if (getifaddrs(&list)) return @[@0, @0];
        for (struct ifaddrs *i = list; i; i = i->ifa_next) { const char *n = i->ifa_name; if (!n || !i->ifa_addr || i->ifa_addr->sa_family != AF_LINK || !i->ifa_data) continue;
            if (!strncmp(n, "lo", 2) || !strncmp(n, "utun", 4) || !strncmp(n, "awdl", 4) || !strncmp(n, "llw", 3) || !strncmp(n, "ipsec", 5)) continue;
            const struct if_data *d = i->ifa_data; got += d->ifi_ibytes; sent += d->ifi_obytes; }
        freeifaddrs(list); return @[@(got), @(sent)]; };
    c[@"__after"] = ^JSValue *(double seconds, JSValue *fn, BOOL repeat) {
        JSContext *cc = [JSContext currentContext]; ScriptTweak *t = weak; if (!t || !fn.isObject) return [JSValue valueWithUndefinedInContext:cc];
        if (seconds < 0.004) seconds = 0.004;       // up to 250 Hz (the old 20 ms floor capped every() at 50 Hz)
        if (!repeat) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(seconds * NSEC_PER_SEC)), rl_tweak_queue(), ^{ ScriptTweak *t2 = weak; if (t2.active && g_rl_ready) run_guarded(t2, @"after", ^{ [fn callWithArguments:@[]]; }); }); return [JSValue valueWithUndefinedInContext:cc]; }
        dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, rl_tweak_queue());
        dispatch_source_set_timer(timer, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(seconds * NSEC_PER_SEC)), (uint64_t)(seconds * NSEC_PER_SEC), (uint64_t)(seconds * NSEC_PER_SEC / 10));
        dispatch_block_t turn = ^{ ScriptTweak *t2 = weak; if (t2.active && g_rl_ready) run_guarded(t2, @"every", ^{ [fn callWithArguments:@[]]; }); };
#ifndef RL_APP_ENGINE
        extern dispatch_block_t jinsb_resting(dispatch_source_t source, dispatch_block_t block); turn = jinsb_resting(timer, turn);        // (rests while the display is off)
#endif
        dispatch_source_set_event_handler(timer, turn);
        dispatch_resume(timer); [t.keep addObject:timer];
        [t.timers addObject:timer];
        return [JSValue valueWithObject:^{ dispatch_source_cancel(timer); } inContext:cc]; };
    struct utsname u; uname(&u); CGRect b = UIScreen.mainScreen.bounds;
    c[@"device"] = @{ @"model": @(u.machine), @"system": UIDevice.currentDevice.systemVersion ?: @"", @"width": @(b.size.width), @"height": @(b.size.height), @"scale": @(UIScreen.mainScreen.scale), @"maxFps": @((double)UIScreen.mainScreen.maximumFramesPerSecond), @"duo": rl_device_is_duo() ? @YES : @NO };
#ifndef RL_APP_ENGINE
    script_bind_mem_overlay(c, identifier);
#endif
    [c evaluateScript:kPrelude];
    return tw;
}

// Fork integration with upstream 2.6.0's resident engine (Resident.m): source scripts (installed through Sources or
// loaded with MCP script_load, including KnivesESP) stay in jinsb's persistent script engine because they rely on
// fork-only bindings (mem.* read-only KRW memory, overlay.* native ScriptCanvas) and on MCP script_load / script_eval /
// script_status / script_stop. Only compiled built-in tweaks that ship a stay.js (2nd, ClipLog, NetHUD, RealActionButton,
// Themes) start in SpringBoard through TweakRT.m's rl_resident_builtin() -> rl_resident_start(). Never route a source
// script into resident.js: it has no mem/overlay APIs and would partially hook SpringBoard before failing.
static BOOL start(NSString *identifier, NSString *script) {
    once(); if (!g_rl_ready || !script.length) return NO;
    @synchronized (gTweaks) { if (gTweaks[identifier]) { gTweaks[identifier].active = YES; return YES; } }
    ScriptTweak *tw = make_tweak(identifier); tw.scriptLength = script.length; tw.startedAt = NSDate.date.timeIntervalSince1970; @synchronized (gTweaks) { gTweaks[identifier] = tw; }
    void (^run)(void) = ^{ run_guarded(tw, @"start", ^{ [tw.context evaluateScript:script withSourceURL:[NSURL URLWithString:[NSString stringWithFormat:@"jinsb://%@/tweak.js", identifier]]]; }); };
    if (rl_on_tweak_thread()) run(); else dispatch_sync(rl_tweak_queue(), run);
    rl_log(@"[JS %@] started", identifier);
    return YES;
}

// "app" in package.json: the bundle identifier of the app the script is for; without it the script is SpringBoard's.
static BOOL for_this_target(NSDictionary *p) {
    NSString *app = [p[@"app"] isKindOfClass:NSString.class] && [p[@"app"] length] ? p[@"app"] : nil;
#ifdef RL_APP_ENGINE
    return [app isEqualToString:inj_target_bundle()];
#else
    return app == nil;
#endif
}
BOOL script_start(NSString *identifier) { NSDictionary *p = sources_installed_package(identifier); return p && for_this_target(p) && rl_device_fits(p[@"only"]) ? start(identifier, p[@"script"]) : NO; }
void script_adopt(void) {
    // what an earlier run of this app left in the target goes on, unless it was switched off or removed in the meantime
    NSMutableArray *on = [NSMutableArray array];
    // Fork: source scripts run in jinsb's own engine (see start()); only compiled built-ins with stay.js are adopted here.
    // Any source script an earlier build left resident is stopped by stopOthers (not in `on`).
#ifndef RL_APP_ENGINE
    if (rl_resident_wanted()) for (NSString *name in rl_tweak_names()) if (rl_resident_builtin(name) && rl_tweak_on(name)) [on addObject:name];
#endif
    rl_resident_adopt(on);
}
void script_start_all(void) {
    for (NSDictionary *p in sources_installed()) {
        if (!for_this_target(p)) continue;
        if (!rl_device_fits(p[@"only"])) rl_log(@"[JS %@] is not for this device", p[@"id"]);
        else if (rl_tweak_on(p[@"id"])) start(p[@"id"], p[@"script"]);
    }
}
void script_set_active(NSString *identifier, BOOL active) {
    once(); if (rl_resident_has(identifier)) {
        if (active && !rl_resident_is_active(identifier)) dispatch_async(rl_tweak_queue(), ^{ @autoreleasepool { if (!script_start(identifier)) rl_resident_set_active(identifier, YES); } });      // (on again: with the script as it is installed now)
        else rl_resident_set_active(identifier, active);
        return; }
    ScriptTweak *tw; @synchronized (gTweaks) { tw = gTweaks[identifier]; }
    if (tw) {
        if (tw.active == active) return;
        tw.active = active; rl_log(@"[JS %@] %@", identifier, active ? @"on" : @"off (its hooks pass the calls on)");
        // the script puts back what it changed (off) or applies it again (on)
        void (^tell)(void) = ^{ for (ScriptFixed *f in tw.fixed) fixed_apply(tw, f);
#ifndef RL_APP_ENGINE
            if (!active && [script_canvas_owner() isEqualToString:identifier]) script_canvas_hide();
            if (!active) touchguard_primitive_release(identifier);
            if (!active) script_touch_release_owner(identifier);
#endif
            if (g_rl_ready) for (JSValue *fn in [tw.switches copy]) run_guarded(tw, @"onSwitch", ^{ [fn callWithArguments:@[@(active)]]; }); };
        if (rl_on_tweak_thread()) tell(); else dispatch_async(rl_tweak_queue(), tell);
    }
    else if (active) script_start(identifier);
}
BOOL script_is_loaded(NSString *identifier) { once(); if (rl_resident_has(identifier)) return YES; @synchronized (gTweaks) { return gTweaks[identifier] != nil; } }
BOOL script_is_running(NSString *identifier) { once(); if (rl_resident_has(identifier)) return rl_resident_is_active(identifier); @synchronized (gTweaks) { return gTweaks[identifier].active; } }

NSString *script_eval(NSString *code) {
    once(); if (!g_rl_ready) return @"the bridge is not ready (Inject first)";
    if ([code hasPrefix:@"@"]) return rl_resident_eval([code substringFromIndex:1]);      // in the engine that lives in the target
    ScriptTweak *tw; @synchronized (gTweaks) { tw = gTweaks[@"console"]; if (!tw) gTweaks[@"console"] = tw = make_tweak(@"console"); }
    __block NSString *out = nil;
    void (^run)(void) = ^{ @autoreleasepool { JSValue *v = nil; @try { v = [tw.context evaluateScript:code]; } @catch (id e) { out = [NSString stringWithFormat:@"exception: %@", e]; return; }
        if (tw.context.exception) { out = [NSString stringWithFormat:@"error: %@", tw.context.exception]; tw.context.exception = nil; return; }
        if (v.isObject && !v.isArray && !v[@"__h"].isUndefined) out = [v invokeMethod:@"toString" withArguments:@[]].toString;
        else { JSValue *j = [tw.context[@"JSON"] invokeMethod:@"stringify" withArguments:@[v]]; out = j.isUndefined ? v.toString : j.toString; tw.context.exception = nil; } } };
    if (rl_on_tweak_thread()) run(); else dispatch_sync(rl_tweak_queue(), run);
    return out ?: @"undefined";
}

// ---------------- persistent script engine control (MCP script_load / script_eval / script_status / script_stop) ----------------
#ifndef RL_APP_ENGINE
static BOOL script_bool_arg(id v, BOOL fallback) {
    if ([v isKindOfClass:NSNumber.class]) return [v boolValue];
    if ([v isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)v lowercaseString];
        if ([t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"] || [t isEqualToString:@"1"]) return YES;
        if ([t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"] || [t isEqualToString:@"0"]) return NO;
    }
    return fallback;
}

static NSString *script_sanitize_id(NSString *raw) {
    if (![raw isKindOfClass:NSString.class]) return @"com.34306.knivesesp";
    NSMutableString *m = [NSMutableString string];
    NSCharacterSet *ok = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_"];
    for (NSUInteger i = 0; i < raw.length && m.length < 100; i++) {
        unichar ch = [raw characterAtIndex:i];
        if ([ok characterIsMember:ch]) [m appendFormat:@"%C", ch];
        else if (m.length && [[m substringFromIndex:m.length - 1] isEqualToString:@"-"]) continue;
        else [m appendString:@"-"];
    }
    while (m.length && ([m hasPrefix:@"."] || [m hasSuffix:@"-"])) {
        if ([m hasPrefix:@"."]) [m deleteCharactersInRange:NSMakeRange(0, 1)];
        else [m deleteCharactersInRange:NSMakeRange(m.length - 1, 1)];
    }
    return m.length ? [m copy] : @"com.34306.knivesesp";
}

static NSData *script_fetch_url(NSString *url, NSUInteger limit, NSString **error) {
    if (error) *error = nil;
    if (![url isKindOfClass:NSString.class] || !url.length) { if (error) *error = @"missing url"; return nil; }
    NSURL *u = [NSURL URLWithString:url];
    if (!u || !([u.scheme isEqualToString:@"https"] || [u.scheme isEqualToString:@"http"])) { if (error) *error = @"url must be http(s)"; return nil; }
    NSURLSessionConfiguration *cfg = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    cfg.timeoutIntervalForRequest = 20;
    cfg.requestCachePolicy = NSURLRequestReloadIgnoringLocalCacheData;
    NSURLSession *s = [NSURLSession sessionWithConfiguration:cfg];
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    __block NSData *out = nil;
    __block NSString *errText = nil;
    [[s dataTaskWithURL:u completionHandler:^(NSData *data, NSURLResponse *response, NSError *e) {
        NSInteger code = [response isKindOfClass:NSHTTPURLResponse.class] ? ((NSHTTPURLResponse *)response).statusCode : 0;
        if (e) errText = e.localizedDescription;
        else if (code != 200) errText = [NSString stringWithFormat:@"the server answered %ld", (long)code];
        else if (data.length > limit) errText = @"the file is too large";
        else out = data;
        dispatch_semaphore_signal(sem);
    }] resume];
    if (dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(25 * NSEC_PER_SEC))) != 0) errText = @"timeout";
    [s finishTasksAndInvalidate];
    if (!out && error) *error = errText ?: @"download failed";
    return out;
}

static BOOL script_sync_on_queue(void (^block)(void), double timeout) {
    if (!block) return YES;
    if (rl_on_tweak_thread()) { block(); return YES; }
    dispatch_semaphore_t sem = dispatch_semaphore_create(0);
    dispatch_async(rl_tweak_queue(), ^{ @autoreleasepool { block(); dispatch_semaphore_signal(sem); } });
    return dispatch_semaphore_wait(sem, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeout * NSEC_PER_SEC))) == 0;
}

static void script_stop_on_queue(NSString *identifier) {
    if (!identifier.length) return;
#ifndef RL_APP_ENGINE
    touchguard_primitive_release(identifier);
    script_touch_release_owner(identifier);
#endif
    ScriptTweak *tw = nil;
    @synchronized (gTweaks) { tw = gTweaks[identifier]; if (tw) [gTweaks removeObjectForKey:identifier]; }
    if (!tw) {
        if ([script_canvas_owner() isEqualToString:identifier]) script_canvas_reset();
        return;
    }
    tw.active = NO;
    for (ScriptFixed *f in tw.fixed) fixed_apply(tw, f);
    for (id timer in tw.timers) { if (timer) dispatch_source_cancel((dispatch_source_t)timer); }
    [tw.timers removeAllObjects];
    for (JSValue *fn in [tw.switches copy]) { @try { [fn callWithArguments:@[@NO]]; } @catch (id e) {} }
    if ([script_canvas_owner() isEqualToString:identifier]) script_canvas_reset();
    // Hooks registered in Hook.m keep the ScriptHook (ctx) alive; retiring a tweak that installed hooks keeps
    // those hook records valid (its `active` flag is NO, so they pass calls through). Scripts without hooks are released.
    BOOL hasHooks = NO;
    for (id o in tw.keep) { if ([o isKindOfClass:ScriptHook.class]) { hasHooks = YES; break; } }
    if (hasHooks) {
        static NSMutableArray *retired; static dispatch_once_t once;
        dispatch_once(&once, ^{ retired = [NSMutableArray array]; });
        @synchronized (retired) { [retired addObject:tw]; }
    }
    rl_log(@"[JS %@] stopped", identifier);
}

void script_stop_instance(NSString *identifier) {
    once();
    if (!identifier.length) return;
    if (rl_resident_has(identifier)) { rl_resident_stop(identifier); return; }
    script_sync_on_queue(^{ script_stop_on_queue(identifier); }, 10.0);
}

// Stops the old instance (timers cancelled, overlay reset if owned, always() restored), evaluates the new source
// in a fresh JSContext. A syntax/runtime error during the top-level evaluation is reported through errorOut and
// the broken instance is stopped again instead of staying registered as active with no timer.
static BOOL reload_script_checked(NSString *identifier, NSString *script, NSString **errorOut) {
    once();
    if (errorOut) *errorOut = nil;
    if (!identifier.length || !script.length || !g_rl_ready) {
        if (errorOut) *errorOut = !g_rl_ready ? @"the bridge is not ready (Inject first)" : @"empty script";
        return NO;
    }
    __block BOOL ok = NO;
    __block NSString *failure = nil;
    if (!script_sync_on_queue(^{
        script_stop_on_queue(identifier);
        ScriptTweak *tw = make_tweak(identifier);
        tw.scriptLength = script.length;
        tw.startedAt = NSDate.date.timeIntervalSince1970;
        @synchronized (gTweaks) { gTweaks[identifier] = tw; }
        run_guarded(tw, @"start", ^{
            [tw.context evaluateScript:script withSourceURL:[NSURL URLWithString:[NSString stringWithFormat:@"jinsb://%@/tweak.js", identifier]]];
        });
        if (tw.lastError.length) {
            failure = tw.lastError;
            script_stop_on_queue(identifier);
            rl_log(@"[JS %@] start failed: %@", identifier, failure);
        } else {
            rl_log(@"[JS %@] started (%lu chars)", identifier, (unsigned long)script.length);
            ok = YES;
        }
    }, 15.0)) {
        if (errorOut) *errorOut = @"timeout waiting for the script queue";
        rl_log(@"[JS %@] reload: timeout waiting for the script queue", identifier);
        return NO;
    }
    if (!ok && errorOut) *errorOut = failure ?: @"start failed";
    return ok;
}

BOOL script_reload(NSString *identifier, NSString *script) {
    return reload_script_checked(identifier, script, NULL);
}

// tw.keep also holds timers, switch handlers and prefs callbacks; report only real hook registrations.
static long hook_count_of(ScriptTweak *tw) {
    long n = 0;
    for (id o in tw.keep) if ([o isKindOfClass:ScriptHook.class]) n++;
    return n;
}

static NSDictionary *script_status_on_queue(void) {
    NSMutableArray *rows = [NSMutableArray array];
    NSMutableSet *seen = [NSMutableSet set];
    for (NSDictionary *p in sources_installed()) {
        id sid = p[@"id"];
        if (![sid isKindOfClass:NSString.class] || ![p[@"script"] isKindOfClass:NSString.class]) continue;
        [seen addObject:sid];
        ScriptTweak *tw = nil;
        @synchronized (gTweaks) { tw = gTweaks[sid]; }
        [rows addObject:@{
            @"id": sid, @"name": [p[@"name"] isKindOfClass:NSString.class] ? p[@"name"] : sid,
            @"version": [p[@"version"] isKindOfClass:NSString.class] ? p[@"version"] : @"",
            @"installed": @YES, @"enabled": @(rl_tweak_on(sid) ? YES : NO),
            @"active": @((tw && tw.active) ? YES : NO), @"running": @((tw && tw.active) ? YES : NO),
            @"script_bytes": @((unsigned long)(tw ? tw.scriptLength : [p[@"script"] length])),
            @"hooks": @(tw ? hook_count_of(tw) : 0L), @"fixed": @(tw ? (long)tw.fixed.count : 0L),
            @"timers": @(tw ? (long)tw.timers.count : 0L), @"switches": @(tw ? (long)tw.switches.count : 0L),
            @"lastError": (tw && tw.lastError) ? tw.lastError : @"",
            @"startedAt": @(tw ? tw.startedAt : 0.0), @"mcp": @([p[@"mcp"] boolValue] ? YES : NO),
        }];
    }
    NSMutableArray *runtime = [NSMutableArray array];
    @synchronized (gTweaks) { [runtime addObjectsFromArray:gTweaks.allKeys]; }
    for (NSString *sid in runtime) {
        if ([seen containsObject:sid] || [sid isEqualToString:@"console"]) continue;
        ScriptTweak *tw = nil;
        @synchronized (gTweaks) { tw = gTweaks[sid]; }
        if (!tw) continue;
        [rows addObject:@{
            @"id": sid, @"name": sid, @"version": @"runtime", @"installed": @NO,
            @"enabled": @(rl_tweak_on(sid) ? YES : NO),
            @"active": @(tw.active ? YES : NO), @"running": @(tw.active ? YES : NO),
            @"script_bytes": @((unsigned long)tw.scriptLength),
            @"hooks": @(hook_count_of(tw)), @"fixed": @((long)tw.fixed.count),
            @"timers": @((long)tw.timers.count), @"switches": @((long)tw.switches.count),
            @"lastError": tw.lastError ?: @"", @"startedAt": @(tw.startedAt), @"mcp": @NO,
        }];
    }
    NSDictionary *engine = jinsb_engine_status() ?: @{};
    NSDictionary *target = jinsb_engine_target_status() ?: @{};
    return @{
        @"ok": @YES,
        @"bridgeReady": @(g_rl_ready != 0 ? YES : NO),
        @"injected": @((g_rl_ready != 0 && g_inj_ready != 0) ? YES : NO),
        @"engineReady": @(jinsb_engine_running() ? YES : NO),
        @"engineCarrier": [engine[@"carrier"] isKindOfClass:NSString.class] ? engine[@"carrier"] : @"",
        @"target": target,
        @"scripts": rows,
        @"overlay": script_canvas_status() ?: @{},
    };
}

NSDictionary *script_control_status(NSDictionary *arguments) {
    once();
    (void)arguments;
    if (!g_rl_ready) {
        return @{@"ok": @YES, @"bridgeReady": @NO, @"injected": @NO, @"engineReady": @(jinsb_engine_running() ? YES : NO),
                 @"scripts": @[], @"overlay": @{}, @"note": @"bridge not ready (Inject first); installed scripts start when enabled"};
    }
    __block NSDictionary *out = nil;
    if (!script_sync_on_queue(^{ out = script_status_on_queue(); }, 6.0)) {
        return @{@"ok": @NO, @"error": @"timeout waiting for the script queue"};
    }
    return out ?: @{@"ok": @NO, @"error": @"no script status"};
}

NSDictionary *script_control_stop(NSDictionary *arguments, NSString **error) {
    once();
    if (error) *error = nil;
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    NSString *identifier = [arguments[@"id"] isKindOfClass:NSString.class] ? arguments[@"id"] : ([arguments[@"name"] isKindOfClass:NSString.class] ? arguments[@"name"] : nil);
    if (!identifier.length) { if (error) *error = @"name or id is required"; return nil; }
    BOOL uninstall = script_bool_arg(arguments[@"uninstall"], NO);
    script_stop_instance(identifier);
    rl_tweak_set(identifier, NO);
    if (uninstall) {
        sources_uninstall(identifier);
    }
    return @{@"ok": @YES, @"id": identifier, @"stopped": @YES, @"uninstalled": @(uninstall ? YES : NO),
             @"running": @(script_is_running(identifier) ? YES : NO)};
}

NSDictionary *script_control_eval(NSDictionary *arguments, NSString **error) {
    once();
    if (error) *error = nil;
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    if (!g_rl_ready) { if (error) *error = @"the bridge is not ready (Inject first)"; return nil; }
    NSString *identifier = [arguments[@"name"] isKindOfClass:NSString.class] && [arguments[@"name"] length] ? arguments[@"name"]
                         : ([arguments[@"id"] isKindOfClass:NSString.class] && [arguments[@"id"] length] ? arguments[@"id"] : @"console");
    NSString *code = nil;
    for (NSString *k in @[@"code", @"source", @"script"]) {
        if ([arguments[k] isKindOfClass:NSString.class] && [arguments[k] length]) { code = arguments[k]; break; }
    }
    if (!code.length) { if (error) *error = @"code is required"; return nil; }
    __block NSString *result = nil;
    __block NSString *exception = nil;
    __block BOOL found = NO;
    double t0 = CFAbsoluteTimeGetCurrent();
    BOOL synced = script_sync_on_queue(^{
        ScriptTweak *tw = nil;
        @synchronized (gTweaks) {
            tw = gTweaks[identifier];
            if (!tw && [identifier isEqualToString:@"console"]) { tw = make_tweak(@"console"); gTweaks[@"console"] = tw; }
        }
        if (!tw) { exception = [NSString stringWithFormat:@"no persistent script named %@ (load it with script_load first)", identifier]; return; }
        found = YES;
        @try {
            tw.lastError = nil;
            JSValue *v = [tw.context evaluateScript:code];
            if (tw.context.exception) {
                exception = [tw.context.exception toString] ?: @"exception";
                tw.lastError = [NSString stringWithFormat:@"eval: %@", exception];
                tw.context.exception = nil;
            } else if (v.isObject && !v.isArray && !v[@"__h"].isUndefined) {
                result = [v invokeMethod:@"toString" withArguments:@[]].toString;
            } else {
                JSValue *j = [tw.context[@"JSON"] invokeMethod:@"stringify" withArguments:@[v]];
                result = j.isUndefined ? (v.isUndefined ? @"undefined" : v.toString) : j.toString;
                tw.context.exception = nil;
            }
        } @catch (id e) { exception = [NSString stringWithFormat:@"%@", e]; tw.lastError = [NSString stringWithFormat:@"eval: %@", exception]; }
    }, 10.0);
    double elapsed = (CFAbsoluteTimeGetCurrent() - t0) * 1000.0;
    if (!synced) { if (error) *error = @"timeout waiting for the script queue"; return nil; }
    if (!found) { if (error) *error = exception ?: @"script not found"; return nil; }
    if (exception) {
        if (error) *error = exception;
        return @{@"ok": @NO, @"name": identifier, @"error": exception ?: @"", @"elapsed_ms": @(elapsed)};
    }
    return @{@"ok": @YES, @"name": identifier, @"result": result ?: @"undefined", @"elapsed_ms": @(elapsed)};
}

NSDictionary *script_control_load(NSDictionary *arguments, NSString **error) {
    once();
    if (error) *error = nil;
    if (!arguments || ![arguments isKindOfClass:NSDictionary.class]) arguments = @{};
    if (!g_rl_ready) { if (error) *error = @"the bridge is not ready (Inject first)"; return nil; }
    id rawId = arguments[@"id"] ?: arguments[@"name"];
    NSString *rawIdText = [rawId isKindOfClass:NSString.class] ? rawId : (rawId ? [rawId description] : @"");
    NSString *identifier = rawIdText.length ? script_sanitize_id(rawIdText) : @"com.34306.knivesesp";
    NSString *displayName = [arguments[@"title"] isKindOfClass:NSString.class] && [arguments[@"title"] length] ? arguments[@"title"]
                          : ([arguments[@"name"] isKindOfClass:NSString.class] && [arguments[@"name"] length] ? arguments[@"name"] : identifier);
    NSString *source = nil;
    for (NSString *k in @[@"source", @"code", @"script"]) {
        if ([arguments[k] isKindOfClass:NSString.class] && [arguments[k] length]) { source = arguments[k]; break; }
    }
    NSString *urlUsed = nil;
    NSDictionary *pkgMeta = nil;
    NSString *pkgURLUsed = nil;
    if ([arguments[@"package"] isKindOfClass:NSDictionary.class]) pkgMeta = arguments[@"package"];
    else if ([arguments[@"meta"] isKindOfClass:NSDictionary.class]) pkgMeta = arguments[@"meta"];
    if (!source.length && [arguments[@"url"] isKindOfClass:NSString.class] && [arguments[@"url"] length]) {
        NSString *fetchError = nil;
        NSData *data = script_fetch_url(arguments[@"url"], 2 * 1024 * 1024, &fetchError);
        if (!data) { if (error) *error = [NSString stringWithFormat:@"download failed: %@", fetchError ?: @"?"]; return nil; }
        id obj = nil;
        @try { obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil]; } @catch (id e) { obj = nil; }
        if ([obj isKindOfClass:NSDictionary.class] && [obj[@"script"] isKindOfClass:NSString.class] && [obj[@"script"] length]) {
            // The URL is a source package JSON (e.g. esp-repo/packages/<id>-<version>.json): use its script + prefs.
            pkgMeta = obj;
            source = obj[@"script"];
        } else {
            source = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            if (!source.length) { if (error) *error = @"downloaded script is not UTF-8 text"; return nil; }
        }
        urlUsed = arguments[@"url"];
    }
    if (!source.length) { if (error) *error = @"source (or code/script) or url is required"; return nil; }
    // Metadata/prefs sync for script_load: explicit prefs/package/meta arguments, a package JSON URL, or the sibling
    // package.json of a downloaded tweak.js. This keeps Sources' installed package (Tweaks prefs schema) up to date.
    NSString *pkgURL = [arguments[@"package_url"] isKindOfClass:NSString.class] ? arguments[@"package_url"] : nil;
    if (!pkgMeta && !pkgURL.length && urlUsed.length) {
        NSURL *u = [NSURL URLWithString:urlUsed];
        if (u && u.pathExtension.length) {
            NSURL *sib = [[u URLByDeletingLastPathComponent] URLByAppendingPathComponent:@"package.json"];
            if (sib) pkgURL = sib.absoluteString;
        }
    }
    if (!pkgMeta && pkgURL.length) {
        NSString *metaError = nil;
        NSData *md = script_fetch_url(pkgURL, 512 * 1024, &metaError);
        NSDictionary *d = md ? [NSJSONSerialization JSONObjectWithData:md options:0 error:nil] : nil;
        if ([d isKindOfClass:NSDictionary.class]) { pkgMeta = d; pkgURLUsed = pkgURL; }
        else if (urlUsed) rl_log(@"[JS %@] script_load: package metadata not available (%@): %@", identifier, pkgURL, metaError ?: @"not a package JSON");
    }
    BOOL install = arguments[@"install"] == nil ? YES : script_bool_arg(arguments[@"install"], YES);
    BOOL enabled = arguments[@"enabled"] != nil ? script_bool_arg(arguments[@"enabled"], YES)
                 : (arguments[@"start"] != nil ? script_bool_arg(arguments[@"start"], YES) : YES);
    NSDictionary *existing = install ? sources_installed_package(identifier) : nil;
    NSString *explicitTitle = [arguments[@"title"] isKindOfClass:NSString.class] && [arguments[@"title"] length] ? arguments[@"title"] : nil;
    NSString *explicitName = [arguments[@"name"] isKindOfClass:NSString.class] && [arguments[@"name"] length] ? arguments[@"name"] : nil;
    if (explicitTitle) displayName = explicitTitle;
    else if (explicitName) displayName = explicitName;
    else if ([pkgMeta[@"name"] isKindOfClass:NSString.class] && [pkgMeta[@"name"] length]) displayName = pkgMeta[@"name"];
    else if ([existing[@"name"] isKindOfClass:NSString.class] && [existing[@"name"] length]) displayName = existing[@"name"];
    else displayName = identifier;
    static int loadSerial;
    loadSerial++;
    NSString *version = nil;
    if ([arguments[@"version"] isKindOfClass:NSString.class] && [arguments[@"version"] length]) version = arguments[@"version"];
    else if ([pkgMeta[@"version"] isKindOfClass:NSString.class] && [pkgMeta[@"version"] length]) version = pkgMeta[@"version"];
    else version = [NSString stringWithFormat:@"99.%lld.%d", (long long)NSDate.date.timeIntervalSince1970, loadSerial];
    BOOL installed = NO;
    NSArray *storedPrefs = @[];
    if (install) {
        NSArray *prefs = [arguments[@"prefs"] isKindOfClass:NSArray.class] ? arguments[@"prefs"]
                        : ([pkgMeta[@"prefs"] isKindOfClass:NSArray.class] ? pkgMeta[@"prefs"]
                        : ([existing[@"prefs"] isKindOfClass:NSArray.class] ? existing[@"prefs"] : @[]));
        storedPrefs = prefs;
        NSMutableDictionary *pkg = [NSMutableDictionary dictionary];
        pkg[@"id"] = identifier;
        pkg[@"name"] = displayName;
        pkg[@"version"] = version;
        NSString *desc = [arguments[@"description"] isKindOfClass:NSString.class] ? arguments[@"description"]
                       : ([pkgMeta[@"description"] isKindOfClass:NSString.class] ? pkgMeta[@"description"]
                       : ([existing[@"description"] isKindOfClass:NSString.class] ? existing[@"description"] : @"Loaded by MCP script_load (updatable without reinstalling the IPA)"));
        pkg[@"description"] = desc;
        NSString *auth = [arguments[@"author"] isKindOfClass:NSString.class] ? arguments[@"author"]
                       : ([pkgMeta[@"author"] isKindOfClass:NSString.class] ? pkgMeta[@"author"]
                       : ([existing[@"author"] isKindOfClass:NSString.class] ? existing[@"author"] : @"mcp"));
        pkg[@"author"] = auth;
        pkg[@"section"] = [pkgMeta[@"section"] isKindOfClass:NSString.class] && [pkgMeta[@"section"] length] ? pkgMeta[@"section"] : @"Tweaks";
        pkg[@"script"] = source;
        pkg[@"prefs"] = prefs;
        pkg[@"prefs_count"] = @(prefs.count);
        pkg[@"mcp"] = @YES;
        if (urlUsed) pkg[@"url"] = urlUsed;
        if (pkgURLUsed) pkg[@"package_url"] = pkgURLUsed;
        if ([pkgMeta[@"icon"] isKindOfClass:NSString.class] && !existing[@"iconData"]) pkg[@"icon"] = pkgMeta[@"icon"];
        NSString *storeError = nil;
        if (!sources_store_script_package(pkg, enabled, &storeError)) {
            if (error) *error = [NSString stringWithFormat:@"install failed: %@", storeError ?: @"?"];
            return nil;
        }
        installed = YES;
        rl_log(@"[JS %@] script_load synced Sources package %@ (%@, prefs=%lu%@)", identifier, version, displayName,
              (unsigned long)prefs.count, pkgMeta ? @", metadata" : @"");
    } else {
        rl_tweak_set(identifier, enabled);
    }
    BOOL started = NO;
    if (enabled) {
        NSString *startError = nil;
        started = reload_script_checked(identifier, source, &startError);
        if (!started) {
            // Do not leave a broken package switched on (it would be retried and fail at every Inject).
            if (installed) rl_tweak_set(identifier, NO);
            NSString *message = [NSString stringWithFormat:@"script could not be started: %@", startError ?: @"unknown error"];
            if (error) *error = message;
            return @{@"ok": @NO, @"id": identifier, @"installed": @(installed ? YES : NO), @"enabled": @NO, @"started": @NO, @"error": message};
        }
    } else {
        script_stop_instance(identifier);
    }
    NSMutableDictionary *d = [NSMutableDictionary dictionary];
    d[@"ok"] = @YES;
    d[@"id"] = identifier;
    d[@"name"] = displayName;
    d[@"version"] = version;
    d[@"installed"] = @(installed ? YES : NO);
    d[@"enabled"] = @(enabled ? YES : NO);
    d[@"started"] = @(started ? YES : NO);
    d[@"script_bytes"] = @(source.length);
    d[@"prefs_count"] = @(storedPrefs.count);
    if (urlUsed) d[@"url"] = urlUsed;
    d[@"status"] = script_control_status(@{@"id": identifier}) ?: @{};
    return d;
}
#endif // !RL_APP_ENGINE
