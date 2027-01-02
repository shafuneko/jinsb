//  ViewController.m - the "Log" tab: a log view and two actions. (The tweaks and their settings: PrefsUI.m.)
//  Launch arguments for unattended runs: "inject", "ktest" (kernel read/write self test), "respring".
#include <stdatomic.h>
#include <sys/mount.h>
#import "ViewController.h"
#import "Inject.h"
#import "KeepRunning.h"
#import "Resident.h"
#import "Prefs.h"
#import "MCP.h"
#import "MemoryEngine.h"
#import "AppLog.h"
#import "BackgroundKeeper.h"
#import "CarrierGuardian.h"

#import "Kernel.h"
extern int inject_bootstrap(void);  // Inject.m
#import "Bridge.h"
#import "LastCall.h"
#import "Sources.h"
#include <fcntl.h>
#include <mach/mach.h>
#include <objc/message.h>
extern int g_inj_local; extern int inject_local(void); extern int g_inj_ready; extern uint64_t g_inj_sbpid; extern void rl_selftest(void);
static void inject_hook(void) { int r = inject_bootstrap(); app_log(r == 2 ? "[INJ] RESULT: target threads armed" : r ? "[INJ] RESULT: bootstrap failed" : "[INJ] RESULT: SpringBoard call channel ready"); }

#include <pthread.h>
#include <sys/stat.h>
#include <sys/sysctl.h>
#define LOG_MAX 4000000
NSString *const AppLogDidChange = @"AppLogDidChange";
static NSMutableString *gLog; static FILE *gLogFile;
static pthread_mutex_t gFileLock = PTHREAD_MUTEX_INITIALIZER;      // serializes writes to gLogFile
static pthread_mutex_t gBufLock = PTHREAD_MUTEX_INITIALIZER;       // protects gPending
static NSMutableString *gPending;
static _Atomic int gLogLevel = -1;
static _Atomic unsigned long gLogDropped;
static _Atomic int gFlushScheduled, gNotifyScheduled;
static _Atomic long gLogLastMinute;
static double gLastNotifyAt;
static NSString *Docs(void) { return NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject; }

int app_log_level(void) {
    int l = atomic_load(&gLogLevel);
    if (l < 0) {
        static dispatch_once_t once;
        dispatch_once(&once, ^{
            int def = 1;
            id v = [NSUserDefaults.standardUserDefaults objectForKey:@"log.level"];
            if ([v isKindOfClass:NSNumber.class] || [v isKindOfClass:NSString.class]) {
                int n = [v intValue];
                if (n >= 0 && n <= 2) def = n;
            }
            atomic_store(&gLogLevel, def);
        });
        l = atomic_load(&gLogLevel);
    }
    return l < 0 ? 1 : l;
}
void app_log_set_level(int level) {
    if (level < 0) level = 0;
    if (level > 2) level = 2;
    atomic_store(&gLogLevel, level);
    [NSUserDefaults.standardUserDefaults setObject:@(level) forKey:@"log.level"];
}
unsigned long app_log_dropped(void) { return atomic_load(&gLogDropped); }
unsigned long app_log_pending_bytes(void) { unsigned long n = 0; pthread_mutex_lock(&gBufLock); n = gPending ? (unsigned long)gPending.length : 0; pthread_mutex_unlock(&gBufLock); return n; }

static int app_log_is_critical(const char *line) {
    if (!line) return 0;
    if (!strncmp(line, "[INJ]", 5) || !strncmp(line, "===", 3) || !strncmp(line, "[HOOK]", 6)) return 1;
    if (!strncmp(line, "[K]", 3)) return 1;
    if (!strncmp(line, "[mng] WARNING", 13) || !strncmp(line, "[mng] stop_exploit", 18)) return 1;
    return 0;
}

// Called with gFileLock held. Bumps the file at LOG_MAX and writes an optional [TIME] line once a minute.
static void app_log_write_file_locked(const char *text, size_t len, int sync) {
    if (gLogFile && ftell(gLogFile) > LOG_MAX) { fclose(gLogFile); gLogFile = NULL; }
    if (!gLogFile) {
        NSString *f = [Docs() stringByAppendingPathComponent:@"jinsb_log.txt"]; struct stat st;
        if (!stat(f.fileSystemRepresentation, &st) && st.st_size > LOG_MAX) rename(f.fileSystemRepresentation, [Docs() stringByAppendingPathComponent:@"jinsb_log_old.txt"].fileSystemRepresentation);
        gLogFile = fopen(f.fileSystemRepresentation, "a"); if (gLogFile) fseek(gLogFile, 0, SEEK_END);
    }
    if (!gLogFile) return;
    time_t now = time(NULL); long m = now / 60;
    if (atomic_exchange(&gLogLastMinute, m) != m) {
        struct tm tm; localtime_r(&now, &tm); char t[48]; strftime(t, sizeof t, "[TIME] %Y-%m-%d %H:%M", &tm);
        fprintf(gLogFile, "%s\n", t);
    }
    if (text && len) fwrite(text, 1, len, gLogFile);
    fflush(gLogFile);
    if (sync) fcntl(fileno(gLogFile), F_FULLFSYNC);
}

static void app_log_flush_pending(int sync) {
    if (!gPending) return;
    pthread_mutex_lock(&gBufLock);
    NSString *take = [gPending copy]; [gPending setString:@""];
    pthread_mutex_unlock(&gBufLock);
    pthread_mutex_lock(&gFileLock);
    if (take.length) app_log_write_file_locked(take.UTF8String, take.length, sync);
    else if (sync && gLogFile) { fflush(gLogFile); fcntl(fileno(gLogFile), F_FULLFSYNC); }
    pthread_mutex_unlock(&gFileLock);
}

void app_log_flush(void) { app_log_flush_pending(1); }

void app_log(const char *line) {
    if (!line) return;
    static dispatch_once_t once; dispatch_once(&once, ^{ gLog = [NSMutableString string]; gPending = [NSMutableString string]; });
    int critical = app_log_is_critical(line);
    int level = app_log_level();
    if (level <= 0 && !critical) { atomic_fetch_add(&gLogDropped, 1); return; }
    NSString *s = [NSString stringWithUTF8String:line] ?: @"(non-utf8 line)";
    @synchronized (gLog) { [gLog appendFormat:@"%@\n", s]; if (gLog.length > 1500000) [gLog deleteCharactersInRange:NSMakeRange(0, 500000)]; }
    if (critical) {
        // injection/hook/kernel lines are forced to disk at once (crash-safety after a panic)
        app_log_flush_pending(0);
        pthread_mutex_lock(&gBufLock); [gPending appendString:s]; [gPending appendString:@"\n"]; pthread_mutex_unlock(&gBufLock);
        app_log_flush_pending(1);
    } else {
        int dropped = 0;
        pthread_mutex_lock(&gBufLock);
        if (gPending.length > 512 * 1024) dropped = 1;
        else { [gPending appendString:s]; [gPending appendString:@"\n"]; }
        pthread_mutex_unlock(&gBufLock);
        if (dropped) atomic_fetch_add(&gLogDropped, 1);
        else if (atomic_exchange(&gFlushScheduled, 1) == 0) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.35 * NSEC_PER_SEC)), dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
                atomic_store(&gFlushScheduled, 0);
                @autoreleasepool { app_log_flush_pending(0); }
            });
        }
    }
    // The Log tab refreshes at most 4 times a second (coalesced; no main-thread flood while hot paths log).
    if (atomic_exchange(&gNotifyScheduled, 1) == 0) {
        dispatch_async(dispatch_get_main_queue(), ^{
            double now = CFAbsoluteTimeGetCurrent();
            double wait = 0.25 - (now - gLastNotifyAt);
            if (wait > 0.005) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(wait * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    atomic_store(&gNotifyScheduled, 0); gLastNotifyAt = CFAbsoluteTimeGetCurrent();
                    [NSNotificationCenter.defaultCenter postNotificationName:AppLogDidChange object:nil];
                });
            } else {
                atomic_store(&gNotifyScheduled, 0); gLastNotifyAt = now;
                [NSNotificationCenter.defaultCenter postNotificationName:AppLogDidChange object:nil];
            }
        });
    }
    if (level >= 2) NSLog(@"[jinsb] %s", line);
}
NSString *app_log_text(void) { if (!gLog) return @""; @synchronized (gLog) { return [gLog copy]; } }

// Bootstrap + bridge (same steps as the Inject button), callable from the UI and from MCP run_action inject.
// Serialized; stops an open persistent KRW memory session first (only one Terminus session per process).
// 0 = injected and bridge ready, 1 = already injected, -2 = another injection is in progress, -1 = failed.
int jinsb_inject_now(void) {
    static _Atomic int busy;
    if (g_rl_ready) return 1;
    if (atomic_exchange(&busy, 1)) return -2;
    int rc = -1;
    app_log([[NSString stringWithFormat:@"[INJ] Inject started (Log tab / MCP): footprint %d MB", jinsb_phys_footprint_mb()] UTF8String]);
    jinsb_engine_stop_if_running();
    kernel_run(inject_hook);
    app_log([[NSString stringWithFormat:@"[INJ] kernel_run finished: footprint %d MB", jinsb_phys_footprint_mb()] UTF8String]);
    { extern int g_inj_armed, inject_target_phase2(void); if (g_inj_armed) inject_target_phase2(); }       // target mode (an ordinary app), see Inject.m
    app_log([[NSString stringWithFormat:@"[INJ] bootstrap done, starting bridge (footprint %d MB)", jinsb_phys_footprint_mb()] UTF8String]);
    // hooks go in only after the kernel session has been closed
    if (g_inj_ready && !rl_start()) { rl_keepalive(); keep_injected(); rc = 0; }
    app_log([[NSString stringWithFormat:@"[INJ] bridge %s (footprint %d MB)", rc == 0 ? "ready" : "failed", jinsb_phys_footprint_mb()] UTF8String]);
    atomic_store(&busy, 0);
    return rc;
}

// The copies of models that sessions of earlier versions left in the ANE service's storage (#68): no app may open that
// folder, but iOS has a daily job that deletes every copy whose original is gone, and SpringBoard may start it at any
// time. The job looks at everything first and deletes after that: minutes, when there is a lot.
NSString *clean_old_models(void) {        // nil: started
    if (!g_rl_ready) return T(@"Tap Inject first: SpringBoard starts the cleanup.");
    @try { id cls = (id)rl_getClass("_DASScheduler"); SEL shared = NSSelectorFromString(@"sharedScheduler"), run = NSSelectorFromString(@"forceRunActivities:");
        id das = [cls respondsToSelector:shared] ? ((id (*)(id, SEL))objc_msgSend)(cls, shared) : nil;
        if (![das respondsToSelector:run]) return T(@"This iOS version has no such cleanup.");
        ((void (*)(id, SEL, id))objc_msgSend)(das, run, @[@"com.apple.aned.danglingModelsGC"]);
    } @catch (id e) { return [e description]; }
    app_log("[CLEAN] iOS was asked to delete the old model copies. It does that by itself in the background and says nothing; copies younger than a day are kept.");
    // what can be seen from here: the free space
    struct statfs f; statfs(NSHomeDirectory().fileSystemRepresentation, &f); int64_t before = (int64_t)f.f_bavail * f.f_bsize;
    for (NSNumber *m in @[@1, @3, @5, @10]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, m.intValue * 60 * NSEC_PER_SEC), dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
        struct statfs n; statfs(NSHomeDirectory().fileSystemRepresentation, &n); int64_t now = (int64_t)n.f_bavail * n.f_bsize;
        rl_log(@"[CLEAN] after %d min: %.2f GB free, %+.2f GB since the start", m.intValue, now / 1e9, (now - before) / 1e9); });
    return nil;
}

@implementation ViewController
@end

// Two options the user can turn on: inject as soon as jinsb opens, and go to the Home Screen once the tweaks are in.
static NSString *const kInjectOnLaunch = @"injectOnLaunch";
static NSString *const kReturnHome = @"returnToHomeScreen";
// Set while an injection is in flight and for a minute after it; a relaunch that still sees it was a respring or a crash,
// so inject-on-launch waits for the user instead of walking into the same failure again.
static NSString *const kUnsettled = @"injectUnsettled";
static BOOL pref_on(NSString *key) { return [NSUserDefaults.standardUserDefaults boolForKey:key]; }
static void set_pref(NSString *key, BOOL on) { [NSUserDefaults.standardUserDefaults setBool:on forKey:key]; CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication); }
static void settled(void) { set_pref(kUnsettled, NO); keep_settled(); }
static BOOL g_unasked;       // the injection that begins now was started by KeepRunning.m

// What a report needs and people forget to say: the device, its iOS build, the tweaks from sources with their versions.
static void log_device(void) {
    char model[32] = {0}, build[32] = {0}; size_t n = sizeof model - 1; sysctlbyname("hw.machine", model, &n, NULL, 0); n = sizeof build - 1; sysctlbyname("kern.osversion", build, &n, NULL, 0);
    NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *p in sources_installed()) [a addObject:[NSString stringWithFormat:@"%@ %@%@", p[@"id"], p[@"version"] ?: @"?", rl_tweak_on(p[@"id"]) ? @"" : @" (off)"]];
    rl_log(@"[INFO] %s, iOS %@ (%s)", model, UIDevice.currentDevice.systemVersion, build);
    rl_log(@"[INFO] from sources: %@", a.count ? [a componentsJoinedByString:@", "] : @"none");
}

@interface MainViewController () <UITextViewDelegate>
@property (nonatomic, assign) BOOL reading;         // the user has scrolled up in the log: it stays where it is
@end
@interface JinsbSettingsViewController : UITableViewController
@end
@implementation JinsbSettingsViewController
- (instancetype)init { return [super initWithStyle:UITableViewStyleInsetGrouped]; }
- (void)viewDidLoad { [super viewDidLoad]; self.title = T(@"Settings");
    [NSNotificationCenter.defaultCenter addObserver:self.tableView selector:@selector(reloadData) name:UIApplicationBackgroundRefreshStatusDidChangeNotification object:nil]; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return 3; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return s == 2 ? 1 : 3; }
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return s == 2 ? T(@"Tweaks from sources") : s ? T(@"Keep running") : nil; }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (s == 2) return T(@"\"Stay without jinsb\" lets the built-in tweaks that have a SpringBoard script (2nd, NetHUD, ClipLog, RealActionButton, Themes) go on when jinsb is closed, until a respring, a restart, or the end of the app they are for. Tweaks installed from sources (including Knives Out ESP) run in jinsb's persistent script engine with the mem/overlay APIs and follow their switch at once; they need jinsb to be running. A change here counts from the next time the tweaks are started.");
    if (s) return [T(@"Swiping jinsb away in the app switcher only removes its card: it goes on in the background. When it ends all the same, or after a respring, it comes back and starts the tweaks. That takes about half a minute, sometimes a few minutes. Every start can fail or restart the iPhone, as with Inject; after a crash right after one, or several starts without a quiet hour in between, jinsb waits for you. \"Respring\" in jinsb turns the tweaks off until the next Inject.\n\nThe tweaks of an app run until that app ends. An app that cannot be swiped away keeps them.")
        stringByAppendingString:keep_can_wake() ? @"" : [@"\n\n" stringByAppendingString:T(@"Background App Refresh is off for jinsb or for all apps: iOS does not start jinsb again after a respring. Turn it on in Settings > General > Background App Refresh.")]];
    return T(@"バックグラウンド維持: KRW セッション中に jinsb がバックグラウンドで止められないようにします。位置情報（推奨）は初回に位置情報の許可ダイアログが出るので「常に許可」を選んでください。位置情報が使えない端末ではオーディオ（無音ループ）にフォールバックします。\n\nIf SpringBoard crashes during an injection or within a minute after it, jinsb waits for you to tap Inject.\n\nThe Shortcuts app has the action \"Inject\": it starts the tweaks without opening jinsb."); }
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    if (ip.section == 0 && ip.row == 2) {
        cell.textLabel.text = T(@"バックグラウンド維持");
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        NSArray<NSArray<NSString *> *> *opts = @[ @[@"location", T(@"位置情報（推奨）")], @[@"audio", T(@"オーディオ")], @[@"none", T(@"なし")] ];
        NSString *now = jinsb_background_keeper_mode();
        NSMutableArray<UIAction *> *items = [NSMutableArray array];
        __weak typeof(self) me = self;
        for (NSArray<NSString *> *o in opts) {
            UIAction *a = [UIAction actionWithTitle:o[1] image:nil identifier:nil handler:^(UIAction *act) {
                jinsb_background_keeper_set_mode(o[0]); [me.tableView reloadData];
            }];
            a.state = [o[0] isEqualToString:now] ? UIMenuElementStateOn : UIMenuElementStateOff;
            [items addObject:a];
        }
        UIButtonConfiguration *conf = [UIButtonConfiguration plainButtonConfiguration];
        UIButton *button = [UIButton buttonWithConfiguration:conf primaryAction:nil];
        button.menu = [UIMenu menuWithChildren:items]; button.showsMenuAsPrimaryAction = YES; button.changesSelectionAsPrimaryAction = YES;
        [button sizeToFit]; CGRect f = button.frame; f.size.width = MIN(MAX(f.size.width, 60), 200); f.size.height = 36; button.frame = f;
        cell.accessoryView = button;
        return cell;
    }
    cell.textLabel.numberOfLines = 0;
    NSString *key = @[@[kInjectOnLaunch, kReturnHome], @[kKeepRunning, kKeepAfterRestart, kKeepApps], @[kResident]][ip.section][ip.row];
    cell.textLabel.text = @[@[T(@"Inject on launch"), T(@"Return to Home Screen")], @[T(@"Keep the tweaks running"), T(@"Also after a restart of the iPhone"), T(@"Apps with tweaks cannot be swiped away")], @[T(@"Stay without jinsb")]][ip.section][ip.row];
    cell.selectionStyle = UITableViewCellSelectionStyleNone; UISwitch *sw = [UISwitch new]; sw.on = ip.section == 2 ? rl_resident_wanted() : pref_on(key); sw.accessibilityLabel = cell.textLabel.text;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { BOOL on = ((UISwitch *)a.sender).on; if (ip.section != 1) { set_pref(key, on); return; }
        keep_set(key, on); if (!ip.row) [tv reloadRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:1 inSection:1]] withRowAnimation:UITableViewRowAnimationNone]; }] forControlEvents:UIControlEventValueChanged]; cell.accessoryView = sw;
    if ([key isEqualToString:kKeepAfterRestart]) sw.enabled = keep_is_on(kKeepRunning);      // (it adds to the first one)
    return cell;
}
@end

@implementation MainViewController { UITextView *_tv, *_mcpView; UIButton *_startButton, *_stopButton; BOOL _krwStarting; BOOL _busy; NSString *_crashed, *_crashCall; BOOL _ended; void (^_done)(void); }
+ (instancetype)shared { static MainViewController *c; static dispatch_once_t once; dispatch_once(&once, ^{ c = [self new]; }); return c; }
- (BOOL)busy { return _busy; }
- (void)injectThen:(void (^)(void))done { void (^before)(void) = _done; _done = ^{ if (before) before(); done(); }; [self inject]; }       // (with one already running: called when that one is through)
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = @"jinsb"; self.view.backgroundColor = UIColor.systemBackgroundColor;
    // Minimal MCP info header (URL + per-launch token + Start KRW / Stop KRW). The rest of the UI is unchanged.
    _mcpView = [[UITextView alloc] initWithFrame:CGRectZero]; _mcpView.editable = NO; _mcpView.selectable = YES; _mcpView.scrollEnabled = NO;
    _mcpView.font = [UIFont monospacedSystemFontOfSize:10 weight:UIFontWeightMedium]; _mcpView.backgroundColor = UIColor.secondarySystemBackgroundColor;
    _mcpView.layer.cornerRadius = 8; _mcpView.textContainerInset = UIEdgeInsetsMake(5, 7, 5, 7); _mcpView.text = [[JinsbMCP shared] uiText];
    [self.view addSubview:_mcpView];
    // Start KRW: starts the persistent Terminus KRW session in the background (same engine as MCP run_exploit) and
    // auto-attaches the game process "Game" when it is running. Sits above Stop KRW (stop + detach).
    _startButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_startButton setTitle:@"Start KRW" forState:UIControlStateNormal];
    _startButton.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    _startButton.titleLabel.adjustsFontSizeToFitWidth = YES; _startButton.titleLabel.minimumScaleFactor = 0.75;
    _startButton.backgroundColor = UIColor.secondarySystemBackgroundColor; _startButton.layer.cornerRadius = 8;
    [_startButton addTarget:self action:@selector(startEngine) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_startButton];
    _stopButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_stopButton setTitle:@"Stop KRW" forState:UIControlStateNormal];
    _stopButton.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    _stopButton.backgroundColor = UIColor.secondarySystemBackgroundColor; _stopButton.layer.cornerRadius = 8;
    [_stopButton addTarget:self action:@selector(stopEngine) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_stopButton];
    _tv = [[UITextView alloc] initWithFrame:self.view.bounds]; _tv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _tv.editable = NO; _tv.delegate = self; _tv.font = [UIFont monospacedSystemFontOfSize:10 weight:UIFontWeightRegular]; [self.view addSubview:_tv];
    UIBarButtonItem *settingsItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"gearshape"] style:UIBarButtonItemStylePlain target:self action:@selector(openSettings)];
    settingsItem.accessibilityLabel = T(@"Settings");
    UIBarButtonItem *copyMCPItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"doc.on.doc"] style:UIBarButtonItemStylePlain target:self action:@selector(copyMCPInfo)];
    copyMCPItem.accessibilityLabel = T(@"Copy MCP URL and token");
    self.navigationItem.leftBarButtonItems = @[settingsItem, copyMCPItem];
    self.navigationItem.rightBarButtonItems = @[
        [[UIBarButtonItem alloc] initWithTitle:T(@"Inject") style:UIBarButtonItemStyleDone target:self action:@selector(inject)],
        [[UIBarButtonItem alloc] initWithTitle:T(@"Respring") style:UIBarButtonItemStylePlain target:self action:@selector(respring)],
        [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"square.and.arrow.up"] style:UIBarButtonItemStylePlain target:self action:@selector(shareLog:)],
        [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"trash"] style:UIBarButtonItemStylePlain target:self action:@selector(clean)] ];
    self.navigationItem.rightBarButtonItems[2].accessibilityLabel = T(@"Share the log"); self.navigationItem.rightBarButtonItems[3].accessibilityLabel = T(@"Clean up");
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(refresh) name:AppLogDidChange object:nil];
    // A suspended app cannot answer hooks and SpringBoard's main thread would hang in the next hooked call: without a
    // keep-alive assertion the hooks leave when the app goes to the background and come back with it.
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        if (g_rl_ready && !g_rl_keepalive && !g_inj_local) { app_log("[HOOK] going to the background without keep-alive: hooks removed until the app is opened again"); rl_hooks_remove_all(); } }];
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        if (g_rl_ready && !g_rl_keepalive && !g_inj_local) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ rl_hooks_install_pending(); }); }];
    NSArray *args = NSProcessInfo.processInfo.arguments;
    { extern const void *_dyld_get_shared_cache_range(size_t *length); size_t len = 0; const void *b = _dyld_get_shared_cache_range(&len);
      rl_log(@"[INJ] jinsb %@, this app's shared cache: 0x%llx (slide 0x%llx, %zu MB)", [NSBundle.mainBundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"], (uint64_t)b, (uint64_t)b - 0x180000000ull, len >> 20); }
    rl_log(@"[INJ] base: upstream jinsb 2.6.0 (388ee8c) + fork fixes17 (KnivesESP v1.1.15)");
    log_device();
    { extern int g_local_handoff; g_local_handoff = [args containsObject:@"handoff"]; }
    { extern int g_pump_loop; g_pump_loop = [args containsObject:@"pumploop"]; }
    if ([args containsObject:@"local"]) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{      // loopback: everything inside this app
        if (!inject_local() && !rl_start()) { rl_selftest(); app_log("=== ready ===");
            if ([args containsObject:@"cmd"]) { extern void rl_cmd_loop(void); rl_cmd_loop(); }       // the command channel against this app itself: new helpers run here before they run inside SpringBoard
        } else app_log("=== done ==="); });
    if ([args containsObject:@"inject"]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self inject]; });
    if ([args containsObject:@"ktest"]) dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ kernel_selftest(); app_log("=== done ==="); });
    if ([args containsObject:@"respring"]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self respring]; });
    // Inject on launch: only when the user asked for it, the app was opened normally (not by a launch argument), and the
    // last run did not end during or right after an injection - otherwise a tweak that takes SpringBoard down would do it
    // again before the user can turn it off.
    NSString *who = nil, *what = nil;
    if (last_call_open([NSSearchPathForDirectoriesInDomains(NSLibraryDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"last_call"], &who, &what)) {
        rl_log(@"[JS %@] SpringBoard ended in the last run while this tweak was calling %@", who, what); _crashed = who; _crashCall = what; }
    last_call_stay_open([NSSearchPathForDirectoriesInDomains(NSLibraryDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"last_call_stay"]);
    if (!_crashed && last_call_stayed(&who, &what)) { rl_log(@"[JS %@] SpringBoard ended while this tweak was calling %@", who, what); _crashed = who; _crashCall = what; }
    // (when this app outlives SpringBoard: the next time it is opened)
    [NSNotificationCenter.defaultCenter addObserverForName:LastCallEnded object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        self->_ended = YES; self->_crashed = n.userInfo[@"who"]; self->_crashCall = n.userInfo[@"what"]; [self showCrash]; }];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(showCrash) name:UIApplicationDidBecomeActiveNotification object:nil];
    BOOL byArgs = [args containsObject:@"inject"] || [args containsObject:@"local"] || [args containsObject:@"ktest"] || [args containsObject:@"respring"];
    if (pref_on(kInjectOnLaunch) && !byArgs) {
        if (_crashed) app_log("[INJ] inject on launch skipped: SpringBoard ended during a call of a tweak");
        else if (pref_on(kUnsettled)) app_log("[INJ] inject on launch skipped: the last run ended during or just after an injection");
        else dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{
            if (UIApplication.sharedApplication.applicationState != UIApplicationStateBackground) { [self inject]; return; }
            __block id seen = [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {      // started in the background, where KeepRunning.m decides: once the user opens it
                [NSNotificationCenter.defaultCenter removeObserver:seen]; seen = nil; if (!g_rl_ready && !pref_on(kUnsettled)) [self inject]; }]; });
    }
}
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    UIEdgeInsets in = self.view.safeAreaInsets; CGFloat w = self.view.bounds.size.width, h = 58, top = in.top + 6, pad = 8, bw = 78, gap = 6, bh = (h - gap) / 2;
    _mcpView.frame = CGRectMake(pad, top, w - 2 * pad - bw - 6, h);
    _startButton.frame = CGRectMake(w - pad - bw, top, bw, bh);
    _stopButton.frame = CGRectMake(w - pad - bw, top + bh + gap, bw, bh);
    _tv.frame = CGRectMake(0, top + h + 4, w, self.view.bounds.size.height - top - h - 4 - in.bottom);
}
- (void)openSettings { [self.navigationController pushViewController:[JinsbSettingsViewController new] animated:YES]; }
- (void)copyMCPInfo {          // one-tap copy of the MCP endpoint URL + per-launch token shown in the header
    NSString *info = [[JinsbMCP shared] uiText] ?: @"";
    if (!info.length) info = @"MCP server: off";
    UIPasteboard.generalPasteboard.string = info;
    [self alert:T(@"MCP info copied") text:info action:nil];
}
- (void)viewDidAppear:(BOOL)animated { [super viewDidAppear:animated]; keep_still_here(); [self showCrash]; }
- (void)showCrash {         // once, when the user looks at this page
    NSString *who = nil, *what = nil; if (!_crashed && last_call_stayed(&who, &what)) { rl_log(@"[JS %@] SpringBoard ended while this tweak was calling %@", who, what); _crashed = who; _crashCall = what; }
    NSString *identifier = _crashed; if (!identifier || !self.view.window || self.presentedViewController || UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
    _crashed = nil; if (_ended) { _ended = NO; last_call_clear(); }
    NSDictionary *p = sources_installed_package(identifier); NSString *name = [p[@"name"] isKindOfClass:NSString.class] ? p[@"name"] : identifier;
    [self alert:T(@"SpringBoard crashed") text:[NSString stringWithFormat:T(@"It happened while %@ was calling “%@”. That tweak may be the cause."), name, _crashCall]
         action:rl_tweak_on(identifier) ? [UIAlertAction actionWithTitle:T(@"Turn off this tweak") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { rl_tweak_set(identifier, NO); }] : nil];
}
- (void)scrollViewWillBeginDragging:(UIScrollView *)v { self.reading = YES; }
- (void)scrollViewDidScrollToTop:(UIScrollView *)v { self.reading = YES; }
- (void)scrollViewDidEndDragging:(UIScrollView *)v willDecelerate:(BOOL)more { if (!more) [self scrollViewDidEndDecelerating:v]; }
- (void)scrollViewDidEndDecelerating:(UIScrollView *)v {        // back at the end: new lines show again
    if (v.contentOffset.y + v.bounds.size.height - v.adjustedContentInset.bottom < v.contentSize.height - 30) return; self.reading = NO; [self refresh]; }
- (void)viewDidDisappear:(BOOL)animated { [super viewDidDisappear:animated]; self.reading = NO; [self refresh]; }
- (void)refresh {
    BOOL running = jinsb_engine_running() ? YES : NO;
    NSString *base = [[JinsbMCP shared] uiText];
    if (_krwStarting) {
        _mcpView.text = [base stringByAppendingString:@"\nKRW session STARTING - krw_init in progress (first run may download the kernelcache)"];
    } else if (running) {
        NSDictionary *target = jinsb_engine_target_status();
        NSString *where = [target[@"attached"] boolValue] ? [NSString stringWithFormat:@"target %@ pid %@", target[@"name"] ?: @"?", target[@"pid"] ?: @0] : @"no target attached";
        NSString *carrier = jinsb_engine_carrier_name();
        NSString *carrierText = [carrier hasPrefix:@"ane"] ? [NSString stringWithFormat:@"%@ (ANE slow)", carrier] : carrier;
        where = [NSString stringWithFormat:@"%@, carrier %@", where, carrierText ?: @"none"];
        _mcpView.text = [NSString stringWithFormat:@"%@\nKRW session OPEN (%@) - tap Stop KRW before closing (crash can panic kernel)", base, where];
    } else {
        _mcpView.text = base;
    }
    UIColor *stopTint = running ? UIColor.systemRedColor : UIColor.secondaryLabelColor;
    _stopButton.layer.borderWidth = 1.0; _stopButton.layer.borderColor = stopTint.CGColor;
    [_stopButton setTitleColor:stopTint forState:UIControlStateNormal];
    UIColor *startTint = _krwStarting ? UIColor.systemOrangeColor : (running ? UIColor.secondaryLabelColor : UIColor.systemBlueColor);
    _startButton.layer.borderWidth = 1.0; _startButton.layer.borderColor = startTint.CGColor;
    _startButton.enabled = !_krwStarting;
    [_startButton setTitle:(_krwStarting ? @"Starting..." : @"Start KRW") forState:UIControlStateNormal];
    [_startButton setTitleColor:startTint forState:UIControlStateNormal];
    [_startButton setTitleColor:UIColor.systemGrayColor forState:UIControlStateDisabled];
    if (!self.reading) { NSString *t = app_log_text(); if (t.length > 60000) t = [t substringFromIndex:t.length - 60000]; _tv.text = t; [_tv scrollRangeToVisible:NSMakeRange(_tv.text.length, 0)]; }
}
// Re-attach the current Game process without closing the KRW session (Start KRW on a stale target, or the alert's
// Re-attach Game button). Uses the bounded jinsb_engine_attach_game (8 s deadline on ANE, stop-request interruptible).
- (void)reattachGame {
    if (_krwStarting) return;
    _krwStarting = YES;
    [self refresh];
    app_log("[mng] Re-attach Game: searching the current Game process (KRW session stays open) ...");
    __weak typeof(self) ws = self;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSString *attachError = nil;
        NSDictionary *attached = jinsb_engine_attach_game(&attachError);
        dispatch_async(dispatch_get_main_queue(), ^{
            MainViewController *ss = ws;
            if (!ss) return;
            ss->_krwStarting = NO;
            if (attached) {
                app_log([[NSString stringWithFormat:@"[mng] Re-attach Game: attached %@ pid=%@ (carrier: %@)", attached[@"name"] ?: @"Game", attached[@"pid"] ?: @0, jinsb_engine_carrier_name()] UTF8String]);
            } else {
                app_log([[NSString stringWithFormat:@"[mng] Re-attach Game failed: %@", attachError ?: @"Game process not running"] UTF8String]);
            }
            [ss refresh];
            if (!attached) {
                UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Game process not found") message:(attachError.length ? attachError : T(@"Game process is not running. Start Game, then tap Re-attach Game or Start KRW again.")) preferredStyle:UIAlertControllerStyleAlert];
                [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]];
                [ss presentViewController:a animated:YES completion:nil];
            }
        });
    });
}
// Manual Start KRW: runs jinsb_engine_start() in the background (same persistent session as MCP run_exploit, so
// kernel_session_lock / the single-session engine keep them serialized), then auto-attaches "Game" when present.
// If the session is already running, a live Game target offers Re-attach Game; a stale/missing target automatically
// attaches the current Game process without closing the session (fixes14: Game restart recovery without Stop/Start).
- (void)startEngine {
    if (_krwStarting) return;                       // multi-launch guard: one krw_init at a time
    if (jinsb_engine_running()) {
        NSDictionary *target = jinsb_engine_target_status();    // validates attached pid against allproc (clears stale)
        BOOL targetIsGame = [target[@"attached"] boolValue] && [target[@"name"] isEqualToString:@"Game"];
        if (targetIsGame) {
            UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"KRW session is already running") message:[NSString stringWithFormat:T(@"Target %@ pid %@ is attached. Re-attach the current Game process, or tap Stop KRW first to close and restart a stale session."), target[@"name"] ?: @"?", target[@"pid"] ?: @0] preferredStyle:UIAlertControllerStyleAlert];
            [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
            __weak typeof(self) ws = self;
            [a addAction:[UIAlertAction actionWithTitle:T(@"Re-attach Game") style:UIAlertActionStyleDefault handler:^(UIAlertAction *act) { [ws reattachGame]; }]];
            [self presentViewController:a animated:YES completion:nil];
            return;
        }
        app_log("[mng] Start KRW (Log tab): session already running, target missing/stale -> re-attaching Game ...");
        [self reattachGame];
        return;
    }
    if (jinsb_engine_is_busy()) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"KRW session is busy") message:T(@"Another exploit operation is already in progress. Wait for it to finish.") preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil]; return;
    }
    _krwStarting = YES;
    [self refresh];
    app_log("[mng] Start KRW (Log tab): starting persistent KRW session ...");
    __weak typeof(self) ws = self;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSString *error = nil;
        int rc = jinsb_engine_start(&error);
        // [fixes8] The Start KRW button is released as soon as engine_start returns. Auto-attach runs afterwards
        // with its own deadline (process walk 8 s, interruptible by Stop KRW) and can never hold the UI in
        // "STARTING" or block Stop KRW on a slow ANE fallback.
        dispatch_async(dispatch_get_main_queue(), ^{
            MainViewController *ss = ws;
            if (!ss) return;
            ss->_krwStarting = NO;
            if (rc == 0) {
                NSString *carrier = jinsb_engine_carrier_name();
                BOOL slow = [carrier hasPrefix:@"ane"];
                app_log([[NSString stringWithFormat:@"[mng] Start KRW (Log tab): persistent KRW session ready (carrier: %@%@)", carrier ?: @"none", slow ? @", ANE slow" : @""] UTF8String]);
            } else {
                app_log([[NSString stringWithFormat:@"[mng] Start KRW (Log tab): failed: %@", error ?: @"unknown error"] UTF8String]);
            }
            [ss refresh];
            if (rc != 0) {
                UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Start KRW failed") message:(error.length ? error : T(@"The persistent KRW session could not be started. See the log for details.")) preferredStyle:UIAlertControllerStyleAlert];
                [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]];
                [ss presentViewController:a animated:YES completion:nil];
            }
        });
        if (rc != 0) return;
        // After a successful start, attach the game process "Game" when it exists (bounded search -> attach API).
        NSString *attachError = nil;
        NSDictionary *attached = jinsb_engine_attach_game(&attachError);
        if (attached) {
            // Already logged by attach_game; keep the explicit Start KRW line for the owner.
            dispatch_async(dispatch_get_main_queue(), ^{
                MainViewController *ss = ws;
                if (!ss) return;
                app_log([[NSString stringWithFormat:@"[mng] Start KRW (Log tab): attached %@ pid=%@ (carrier: %@)", attached[@"name"] ?: @"?", attached[@"pid"] ?: @0, jinsb_engine_carrier_name()] UTF8String]);
                [ss refresh];
            });
        } else {
            NSString *msg = attachError.length ? attachError : @"Game process not running";
            dispatch_async(dispatch_get_main_queue(), ^{
                MainViewController *ss = ws;
                if (ss) {
                    app_log([[NSString stringWithFormat:@"[mng] Start KRW (Log tab): auto-attach skipped (%@)", msg] UTF8String]);
                    [ss refresh];
                }
            });
        }
    });
}
- (void)stopEngine {
    if (_krwStarting) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"KRW session is starting") message:T(@"Wait until Start KRW finishes, then stop the session with Stop KRW.") preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil]; return;
    }
    if (!jinsb_engine_running()) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"KRW session is not running") message:T(@"Tap Start KRW, or call MCP run_exploit (or run_action run_exploit).") preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil]; return;
    }
    UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Stop KRW session?") message:T(@"krw_deinit restores the kernel state. Always stop the session before closing jinsb: a crash or force-quit with the session open can leave the carrier behind and panic the kernel.") preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    __weak typeof(self) ws = self;
    [a addAction:[UIAlertAction actionWithTitle:T(@"Stop KRW") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *act) {
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            int r = jinsb_engine_stop();
            app_log(r == 0 ? "[mng] Stop KRW (Log tab): persistent KRW session closed" : "[mng] Stop KRW (Log tab): krw_deinit reported failure, see log");
            dispatch_async(dispatch_get_main_queue(), ^{ [ws refresh]; });
        });
    }]];
    [self presentViewController:a animated:YES completion:nil];
}
// (the respring can take the app down before the system has written a setting changed a moment ago)
- (void)respring { settled(); keep_stopping(); last_call_stop((int)g_inj_sbpid); carrier_guardian_emergency_restore(); respring_present(self); }
- (void)alert:(NSString *)title text:(NSString *)text action:(UIAlertAction *)action {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:title message:text preferredStyle:UIAlertControllerStyleAlert];
    if (action) [a addAction:action]; [a addAction:[UIAlertAction actionWithTitle:action ? T(@"Cancel") : T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (void)clean {
    if (!g_rl_ready) { [self alert:T(@"Clean up") text:T(@"Tap Inject first: SpringBoard starts the cleanup.") action:nil]; return; }
    [self alert:T(@"Clean up") text:T(@"iOS deletes the files that earlier injections left in System Data. This can take several minutes.") action:[UIAlertAction actionWithTitle:T(@"Clean up") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) {
        dispatch_async(rl_tweak_queue(), ^{ NSString *why = clean_old_models(); if (why) dispatch_async(dispatch_get_main_queue(), ^{ [self alert:T(@"Clean up") text:why action:nil]; }); }); }]];
}
// The log file holds the earlier runs too: after a freeze or a restart it is the only record of the run that failed.
- (void)shareLog:(UIBarButtonItem *)item {
    NSURL *file = [NSURL fileURLWithPath:[Docs() stringByAppendingPathComponent:@"jinsb_log.txt"]];
    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[file] applicationActivities:nil];
    share.popoverPresentationController.barButtonItem = item; [self presentViewController:share animated:YES completion:nil];
}
- (void)inject {
    // A second injection into a SpringBoard whose main thread already waits on this app's hooks borrows that very
    // thread again and stops it for good: the phone freezes. Once per run of the app is all it takes.
    if (g_rl_ready && !inj_target_alive()) { [self alert:T(@"Inject") text:T(@"SpringBoard has restarted, so the tweaks have stopped. Close this app, open it again and tap Inject.") action:nil]; return; }
    if (g_rl_ready) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Already injected") message:T(@"The tweaks are running. To start other tweaks, close this app, open it again and tap Inject.") preferredStyle:UIAlertControllerStyleAlert];
        if (keep_is_on(kKeepRunning) && !g_inj_local) {       // jinsb's card cannot be swiped away then: it ends and comes back by itself
            a.message = T(@"The tweaks are running. To start other tweaks, jinsb has to start again: it closes, and the tweaks are back after about half a minute.");
            [a addAction:[UIAlertAction actionWithTitle:T(@"Start again") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { NSString *wait = keep_restart(); if (wait) [self alert:T(@"Start again") text:wait action:nil]; }]]; }
        [a addAction:[UIAlertAction actionWithTitle:keep_is_on(kKeepRunning) ? T(@"Cancel") : T(@"OK") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil]; return;
    }
    if (_busy) return; _busy = YES; set_pref(kUnsettled, YES); keep_injecting(!g_unasked); g_unasked = NO; UIApplication.sharedApplication.idleTimerDisabled = YES;      // (the display stays on while it injects)
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        int injected = jinsb_inject_now();       // kernel_run + target phase2 + rl_start + keepalive (also used by MCP run_action inject)
        NSArray *args = NSProcessInfo.processInfo.arguments;
        if (injected == 0) {
            if ([args containsObject:@"selftest"]) rl_selftest(); app_log("=== ready ===");
            rl_log(@"%@", keep_is_on(kKeepRunning) ? T(@"jinsb keeps the tweaks running, see Settings.") : rl_resident_wanted() ? T(@"Keep this app open in the background: closing it removes the tweaks that run in jinsb, and a respring removes all of them.") : T(@"Keep this app open in the background: closing it or a respring removes the tweaks."));
            if ([args containsObject:@"home"]) dispatch_async(dispatch_get_main_queue(), ^{ [UIApplication.sharedApplication performSelector:NSSelectorFromString(@"suspend")]; });
            if ([args containsObject:@"cmd"]) { extern void rl_cmd_loop(void); static dispatch_once_t once; dispatch_once(&once, ^{ dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ rl_cmd_loop(); }); }); }      // development: commands from the Mac (Cmd.m)
            if ([args containsObject:@"mwpress"]) @autoreleasepool { @try {        // test aid: the long-press action MilkyWay attaches to the app switcher's cards, sent to every card as the gesture would send it
                sleep(6);
                // the action only looks at [gesture state]: any object whose -state is 1 (UIGestureRecognizerStateBegan) will do - a paused property animator is "active" = 1
                id fake = [[(id)rl_getClass("UIViewPropertyAnimator") alloc] initWithDuration:600 curve:0 animations:nil]; [fake pauseAnimation];
                for (NSString *cn in @[@"SBAppSwitcherPageView", @"SBFluidSwitcherItemContainer"]) { NSArray *cards = rl_find_views(cn.UTF8String);
                    rl_log(@"[WATCH] %lu %@ in SpringBoard's windows; stand-in gesture state %ld", (unsigned long)cards.count, cn, (long)[(UIGestureRecognizer *)fake state]);
                    for (id card in cards) { if (rl_find_views("MWWindowView").count >= 2) break; ((void (*)(id, SEL, id))objc_msgSend)(card, NSSelectorFromString(@"mw_longPressAction:"), fake); sleep(1); }
                    if (cards.count) break; }
                sleep(6); rl_dump_views("MWWindowView"); rl_screenshot([Docs() stringByAppendingPathComponent:@"mwp.png"]);
            } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } }
            for (NSString *a in args) if ([a hasPrefix:@"mwtest="]) {       // test aid: MilkyWay's own window function for that app (which must be running), as the long-press in the app switcher would call it
                extern void mw_createWindowForApp(NSString *bundleID, NSString *sceneID) __attribute__((weak_import)); NSString *bid = [a substringFromIndex:7];
                sleep(25); rl_log(@"[WATCH] MilkyWay: window for %@", bid);
                if (&mw_createWindowForApp) dispatch_async(rl_tweak_queue(), ^{ @try { mw_createWindowForApp(bid, nil); } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } });
                sleep(10); rl_log(@"[WATCH] hook calls %@", rl_hook_stats()); rl_dump_views("MWWindowView"); rl_screenshot([Docs() stringByAppendingPathComponent:@"mw1.png"]);
                @try { id app = [(id)rl_getClass("UIApplication") sharedApplication]; SEL home = NSSelectorFromString(@"_simulateHomeButtonPress");          // to the home screen: the window must stay, with the app live in it
                    if ([app respondsToSelector:home]) { ((void (*)(id, SEL))objc_msgSend)(app, home); sleep(4); rl_screenshot([Docs() stringByAppendingPathComponent:@"mw2.png"]); } else rl_log(@"[WATCH] no _simulateHomeButtonPress here");
                } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); }
            }
            if ([args containsObject:@"mwbuttons"] || [args containsObject:@"mwclose"]) @autoreleasepool { @try {      // test aid: the buttons of MilkyWay's window, pressed the way UIKit does it (SpringBoard sends the action)
                uint64_t v = rl_find_view("MWWindowView"); id wv = v ? rl_import(v, 1, 0) : nil; if (!wv) rl_log(@"[WATCH] no MWWindowView on screen");
                int k = 0; for (NSString *name in !wv ? @[] : [args containsObject:@"mwclose"] ? @[@"closeButton"] : @[@"maxButton", @"minButton", @"minButton", @"closeButton"]) {
                    UIControl *btn = ((id (*)(id, SEL))objc_msgSend)(wv, NSSelectorFromString(name)); [btn sendActionsForControlEvents:UIControlEventTouchUpInside]; sleep(2);
                    CGRect fr = [(UIView *)wv frame]; rl_log(@"[WATCH] %@ pressed: window frame {%.0f,%.0f,%.0f,%.0f} in a window: %d", name, fr.origin.x, fr.origin.y, fr.size.width, fr.size.height, [(UIView *)wv window] != nil);
                    rl_screenshot([Docs() stringByAppendingPathComponent:[NSString stringWithFormat:@"mwb%d.png", ++k]]); }
            } @catch (id e) { rl_log(@"[WATCH] exception: %@", e); } }
            if ([args containsObject:@"watch"]) for (int i = 1; i <= 9; i++) {         // test aid: progress while the app sits in the background
                sleep(10); rl_log(@"[WATCH] %d s after ready: hook calls %@", i * 10, rl_hook_stats());
                if (i == 1) rl_poke_views("STUIStatusBarStringView");
                if (i == 2 || i == 8) { rl_dump_views("STUIStatusBarStringView"); rl_screenshot([Docs() stringByAppendingPathComponent:[NSString stringWithFormat:@"shot%d.png", i]]); }
            }
        } else if (injected == -2) app_log("[INJ] another injection is already in progress");
        else app_log("=== done ===");
        dispatch_async(dispatch_get_main_queue(), ^{ self->_busy = NO; UIApplication.sharedApplication.idleTimerDisabled = g_rl_ready && !g_rl_keepalive;
            void (^done)(void) = self->_done; self->_done = nil; if (done) done();
            if (!g_rl_ready) { settled(); return; }       // nothing is holding SpringBoard, so there is nothing to walk back into
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ if (inj_target_alive()) settled(); });       // past this, a relaunch is an ordinary one - unless SpringBoard did not live to see it
            if (g_rl_keepalive && pref_on(kReturnHome) && UIApplication.sharedApplication.applicationState == UIApplicationStateActive)
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [UIApplication.sharedApplication performSelector:NSSelectorFromString(@"suspend")]; });
        });
    });
}
@end

extern double g_inj_latest;       // Inject.m
// The action of the Shortcuts app (Shortcuts.swift): iOS has started the app in the background, without a window.
void inject_in_background_until(double latest, void (^done)(NSString *why));
void inject_in_background(void (^done)(NSString *why)) { inject_in_background_until(0, done); }
BOOL inject_is_busy(void) { return MainViewController.shared.busy; }
void inject_in_background_until(double latest, void (^done)(NSString *why)) {      // latest: see g_inj_latest; 0 = a shortcut, 16 s from now
    dispatch_async(dispatch_get_main_queue(), ^{
        prefs_keep_copy(); MainViewController *c = MainViewController.shared; BOOL unsettled = pref_on(kUnsettled);
        if (g_rl_ready) { done(nil); return; }
        if (unsettled && !c.busy) { app_log("[INJ] shortcut: skipped, the last run ended during or just after an injection"); done(T(@"jinsb was closed during an injection or right after it. Open jinsb and tap Inject.")); return; }
        app_log("[INJ] shortcut: injecting in the background");
        UIApplication *app = UIApplication.sharedApplication; __block UIBackgroundTaskIdentifier task = [app beginBackgroundTaskWithName:@"inject" expirationHandler:^{ app_log("[INJ] shortcut: iOS ends the background time"); [app endBackgroundTask:task]; task = UIBackgroundTaskInvalid; }];
        [c loadViewIfNeeded]; g_inj_latest = latest ?: CFAbsoluteTimeGetCurrent() + ([NSProcessInfo.processInfo.arguments containsObject:@"late"] ? 1 : 16);
        g_unasked = latest != 0 && !c.busy; [c injectThen:^{
            g_inj_latest = 0;
            NSString *why = nil;
            if (!g_rl_ready) why = T(@"The injection failed. Open jinsb to see the log.");
            else if (!g_rl_keepalive && app.applicationState == UIApplicationStateBackground) { rl_hooks_remove_all(); why = T(@"iOS does not let jinsb run in the background. Open jinsb instead."); }
            done(why); if (task != UIBackgroundTaskInvalid) { [app endBackgroundTask:task]; task = UIBackgroundTaskInvalid; }
        }];
    });
}
