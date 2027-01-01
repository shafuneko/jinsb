//  AppDelegate.m

#import "AppDelegate.h"
#import "MCP.h"
#import "AppLog.h"
#import "MemoryEngine.h"
#import "BackgroundKeeper.h"
#import "KeepRunning.h"
#import "Script.h"

extern int g_rl_ready; extern void rl_hooks_remove_all(void);
extern void app_log(const char *line);

@interface AppDelegate ()

@end

@implementation AppDelegate


// Hooks point at this app: without it SpringBoard would crash at the next hooked call, so they are removed first.
- (void)applicationWillTerminate:(UIApplication *)application {
    // An open persistent KRW session must be closed here: krw_deinit restores the kernel state (socket carrier queue).
    // Best effort: a SIGKILL/crash cannot run this hook (on 42-bit non-MTE iPads the socket carrier is not used at all,
    // so even a leftover ANE session cannot panic sbflush; see target.m socketCompatible).
    jinsb_background_keeper_log_event("applicationWillTerminate");
    jinsb_background_keeper_stop();
    if (jinsb_engine_running()) app_log("[mng] applicationWillTerminate: closing the open persistent KRW session");
    int stop = jinsb_engine_stop();
    if (stop != 0 || jinsb_engine_running()) app_log("[mng] applicationWillTerminate: KRW session close reported a failure");
    script_touch_release_all();
    if (g_rl_ready) rl_hooks_remove_all();
    app_log_flush();
}

- (void)applicationDidReceiveMemoryWarning:(UIApplication *)application {
    jinsb_background_keeper_log_event("didReceiveMemoryWarning");
}

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    signal(SIGTERM, SIG_IGN); static dispatch_source_t term; term = dispatch_source_create(DISPATCH_SOURCE_TYPE_SIGNAL, SIGTERM, 0, dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0));
    dispatch_source_set_event_handler(term, ^{
        jinsb_background_keeper_log_event("SIGTERM");
        jinsb_background_keeper_stop();
        if (jinsb_engine_running()) app_log("[mng] SIGTERM: closing the open persistent KRW session");
        int stop = jinsb_engine_stop();
        if (stop != 0 || jinsb_engine_running()) app_log("[mng] SIGTERM: KRW session close reported a failure");
        script_touch_release_all();
        if (g_rl_ready) rl_hooks_remove_all(); app_log_flush(); exit(0);
    }); dispatch_resume(term);
    [[JinsbMCP shared] startIfNeeded];       // LAN MCP server: POST /mcp (URL and per-launch token on the Log tab and in "[mcp] server listening ...")
    jinsb_background_keeper_setup_signals();
    // test aid: what the action of the Shortcuts app does, for a start without a window (devicectl ... --no-activate)
    extern void inject_in_background(void (^)(NSString *)); extern void app_log(const char *);
    if ([NSProcessInfo.processInfo.arguments containsObject:@"shortcut"]) inject_in_background(^(NSString *why) { app_log([@"[INJ] shortcut: " stringByAppendingString:why ?: @"the tweaks run"].UTF8String); });
    keep_launched();
    return YES;
}

// iOS started or woke this app because one of its downloads has ended (KeepRunning.m).
- (void)application:(UIApplication *)application handleEventsForBackgroundURLSession:(NSString *)identifier completionHandler:(void (^)(void))done { keep_session_events(identifier, done); }


#pragma mark - UISceneSession lifecycle


- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options {
    // Called when a new scene session is being created.
    // Use this method to select a configuration to create the new scene with.
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}


- (void)application:(UIApplication *)application didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {
    // Called when the user discards a scene session.
    // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
    // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
}


@end
