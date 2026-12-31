// BackgroundKeeper.m - see BackgroundKeeper.h.
#import "BackgroundKeeper.h"
#import "Bridge.h"
#import "AppLog.h"

#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>
#import <AVFoundation/AVFoundation.h>
#import <math.h>
#import <signal.h>
#import <fcntl.h>
#import <stdarg.h>
#import <stdio.h>
#import <string.h>
#import <unistd.h>
#import <sys/stat.h>

extern void app_log(const char *line);
extern int jinsb_phys_footprint_mb(void);
extern int g_rl_keepalive;

static NSString *const kBgModeKey = @"backgroundKeeperMode";
static dispatch_queue_t gKeeperQ;
static dispatch_source_t gKeeperTimer;
static int gSignalLogFD = -1;
static BOOL gLifecycleSetup;
static NSMutableArray *gObserverTokens;

// printf-style wrapper around the single-argument app_log().
static void bk_log(const char *fmt, ...) {
    char buf[1024];
    va_list ap; va_start(ap, fmt);
    vsnprintf(buf, sizeof buf, fmt, ap);
    va_end(ap);
    app_log(buf);
}

static NSString *bk_auth_text(CLAuthorizationStatus st) {
    switch (st) {
        case kCLAuthorizationStatusNotDetermined: return @"notDetermined";
        case kCLAuthorizationStatusRestricted: return @"restricted";
        case kCLAuthorizationStatusDenied: return @"denied";
        case kCLAuthorizationStatusAuthorizedAlways: return @"always";
        case kCLAuthorizationStatusAuthorizedWhenInUse: return @"whenInUse";
        default: return @"unknown";
    }
}

// 0.1 s of 8 kHz mono 16-bit PCM (silent) as an in-memory WAV, looped by AVAudioPlayer at volume 0.001.
static NSData *bk_silent_wav(void) {
    const uint32_t rate = 8000, samples = 800, dataSize = samples * 2;
    NSMutableData *d = [NSMutableData dataWithLength:44 + dataSize];
    uint8_t *p = d.mutableBytes;
    if (!p) return nil;
    memcpy(p, "RIFF", 4); uint32_t riff = 36 + dataSize; memcpy(p + 4, &riff, 4); memcpy(p + 8, "WAVEfmt ", 8);
    uint32_t fmt = 16, fmtSize = 16; uint16_t pcm = 1, ch = 1, bits = 16, block = 2;
    memcpy(p + 16, &fmt, 4); memcpy(p + 20, &pcm, 2); memcpy(p + 22, &ch, 2);
    memcpy(p + 24, &rate, 4); uint32_t byteRate = rate * 2; memcpy(p + 28, &byteRate, 4);
    memcpy(p + 32, &block, 2); memcpy(p + 34, &bits, 2);
    memcpy(p + 36, "data", 4); memcpy(p + 40, &dataSize, 4);
    (void)fmtSize;
    return d;
}

@interface JinsbBgKeeper : NSObject <CLLocationManagerDelegate>
@property (nonatomic, strong, nullable) CLLocationManager *loc;
@property (nonatomic, strong, nullable) AVAudioPlayer *audio;
@property (nonatomic, assign) BOOL running, locationActive, audioActive, askedAlways, loggedNoUpdates, lastKeepaliveValid;
@property (nonatomic, assign) UIBackgroundTaskIdentifier bgTask;
@property (nonatomic, assign) CFAbsoluteTime startedAt, lastLocationAt, lastBgRenewAt, lastAudioLogAt;
@property (nonatomic, assign) int updates, checks;
@property (nonatomic, copy) NSString *mode, *authText, *lastError;
@end

@implementation JinsbBgKeeper
+ (instancetype)shared {
    static JinsbBgKeeper *k; static dispatch_once_t once;
    dispatch_once(&once, ^{ k = [JinsbBgKeeper new]; k.bgTask = UIBackgroundTaskInvalid; k.mode = @"location"; k.authText = @"unknown"; k.lastError = @""; });
    return k;
}
- (void)beginBgTaskIfNeeded {
    if (self.bgTask != UIBackgroundTaskInvalid) return;
    UIApplication *app = UIApplication.sharedApplication;
    __weak typeof(self) ws = self;
    self.bgTask = [app beginBackgroundTaskWithName:@"KRW background keeper" expirationHandler:^{
        JinsbBgKeeper *ss = ws; if (!ss) return;
        bk_log("[KEEPALIVE] background task expired; renewing while the KRW session stays open");
        ss.bgTask = UIBackgroundTaskInvalid;
        if (ss.running) dispatch_async(dispatch_get_main_queue(), ^{ [ss beginBgTaskIfNeeded]; });
    }];
    self.lastBgRenewAt = CFAbsoluteTimeGetCurrent();
}
- (void)renewBgTaskIfNeeded {
    if (!self.running) return;
    CFAbsoluteTime now = CFAbsoluteTimeGetCurrent();
    if (self.bgTask != UIBackgroundTaskInvalid && now - self.lastBgRenewAt < 20.0) return;
    if (self.bgTask != UIBackgroundTaskInvalid) { [UIApplication.sharedApplication endBackgroundTask:self.bgTask]; self.bgTask = UIBackgroundTaskInvalid; }
    self.bgTask = [UIApplication.sharedApplication beginBackgroundTaskWithName:@"KRW background keeper" expirationHandler:^{
        bk_log("[KEEPALIVE] background task expired; renewing while the KRW session stays open");
        JinsbBgKeeper *ss = [JinsbBgKeeper shared]; ss.bgTask = UIBackgroundTaskInvalid;
        if (ss.running) dispatch_async(dispatch_get_main_queue(), ^{ [ss beginBgTaskIfNeeded]; });
    }];
    self.lastBgRenewAt = now;
    bk_log("[KEEPALIVE] background task renewed (task=%ld, footprint=%d MB, keepalive=%s)", (long)self.bgTask, jinsb_phys_footprint_mb(),
            rl_keepalive_valid() ? "held" : "missing");
}
- (void)startAudio {
    if (self.audioActive) return;
    @try {
        AVAudioSession *session = AVAudioSession.sharedInstance;
        NSError *err = nil;
        if (![session setCategory:AVAudioSessionCategoryPlayback mode:AVAudioSessionModeDefault options:AVAudioSessionCategoryOptionMixWithOthers error:&err])
            bk_log("[KEEPALIVE] audio category failed: %s", err.localizedDescription.UTF8String ?: "?");
        if (![session setActive:YES error:&err])
            bk_log("[KEEPALIVE] audio session activate failed: %s", err.localizedDescription.UTF8String ?: "?");
        NSData *wav = bk_silent_wav();
        AVAudioPlayer *player = wav ? [[AVAudioPlayer alloc] initWithData:wav error:&err] : nil;
        if (!player) { self.lastError = err.localizedDescription ?: @"audio player"; bk_log("[KEEPALIVE] silent audio player failed: %s", self.lastError.UTF8String); return; }
        player.numberOfLoops = -1; player.volume = 0.001f;
        [player prepareToPlay];
        if (![player play]) { bk_log("[KEEPALIVE] silent audio play failed"); return; }
        self.audio = player; self.audioActive = YES;
        bk_log("[KEEPALIVE] audio fallback active (silent loop, mode=%s)", self.mode.UTF8String ?: "?");
    } @catch (id e) { app_log([[NSString stringWithFormat:@"[KEEPALIVE] audio fallback exception: %@", e] UTF8String]); }
}
- (void)stopAudio {
    if (self.audio) { @try { [self.audio stop]; } @catch (id e) {} self.audio = nil; }
    if (self.audioActive) {
        self.audioActive = NO;
        @try { [AVAudioSession.sharedInstance setActive:NO withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:nil]; } @catch (id e) {}
        bk_log("[KEEPALIVE] audio fallback stopped");
    }
}
- (void)startLocation {
    if (![CLLocationManager locationServicesEnabled]) {
        self.authText = @"services-off";
        bk_log("[KEEPALIVE] location services are off -> fallback audio");
        [self startAudio];
        return;
    }
    CLLocationManager *m = self.loc;
    if (!m) {
        m = [CLLocationManager new];
        self.loc = m; m.delegate = self;
        m.desiredAccuracy = kCLLocationAccuracyKilometer;
        m.distanceFilter = 50;
        m.pausesLocationUpdatesAutomatically = NO;
        m.activityType = CLActivityTypeOther;
        @try {
            m.allowsBackgroundLocationUpdates = YES;
            m.showsBackgroundLocationIndicator = YES;
        } @catch (id e) { app_log([[NSString stringWithFormat:@"[KEEPALIVE] background location setup: %@", e] UTF8String]); }
    }
    CLAuthorizationStatus st = m.authorizationStatus;
    self.authText = bk_auth_text(st);
    bk_log("[KEEPALIVE] location authorization=%s (%ld)", self.authText.UTF8String, (long)st);
    if (st == kCLAuthorizationStatusNotDetermined) {
        bk_log("[KEEPALIVE] location permission needed: requesting Always authorization - 位置情報の許可が必要です（ダイアログで「常に許可」を選んでください）");
        [m requestAlwaysAuthorization];
        [self startAudio];      // interim survival while the permission dialog is pending
        return;
    }
    if (st == kCLAuthorizationStatusAuthorizedAlways || st == kCLAuthorizationStatusAuthorizedWhenInUse) {
        [m startUpdatingLocation];
        bk_log("[KEEPALIVE] location updates started (auth=%s)", self.authText.UTF8String);
        if (st == kCLAuthorizationStatusAuthorizedWhenInUse && !self.askedAlways) {
            self.askedAlways = YES;
            bk_log("[KEEPALIVE] requesting Always authorization for background updates");
            [m requestAlwaysAuthorization];
        }
        return;
    }
    bk_log("[KEEPALIVE] location permission denied/restricted (auth=%s) -> fallback audio", self.authText.UTF8String);
    [self startAudio];
}
- (void)startNow {
    NSString *mode = jinsb_background_keeper_mode();
    if (self.running) {
        if ([mode isEqualToString:self.mode]) return;
        bk_log("[KEEPALIVE] mode changed %s -> %s: restarting keeper", self.mode.UTF8String, mode.UTF8String);
        [self stopLocationAndAudio];
        self.mode = mode;
        [self applyMode];
        return;
    }
    self.mode = mode; self.running = YES;
    self.startedAt = CFAbsoluteTimeGetCurrent(); self.updates = 0;
    self.locationActive = NO; self.audioActive = NO; self.loggedNoUpdates = NO; self.askedAlways = NO;
    self.lastLocationAt = 0; self.lastBgRenewAt = 0; self.checks = 0; self.lastKeepaliveValid = NO;
    self.lastError = @"";
    bk_log("[KEEPALIVE] background keeper start: mode=%s footprint=%d MB appState=%ld keepalive=%s",
            self.mode.UTF8String, jinsb_phys_footprint_mb(), (long)UIApplication.sharedApplication.applicationState, rl_keepalive_state().UTF8String);
    [self beginBgTaskIfNeeded];
    [self applyMode];
    if (!gKeeperQ) gKeeperQ = dispatch_queue_create("jinsb.bgkeeper", DISPATCH_QUEUE_SERIAL);
    if (gKeeperTimer) { dispatch_source_cancel(gKeeperTimer); gKeeperTimer = nil; }
    gKeeperTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, gKeeperQ);
    dispatch_source_set_timer(gKeeperTimer, dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), 3 * NSEC_PER_SEC, NSEC_PER_SEC / 2);
    __weak typeof(self) ws = self;
    dispatch_source_set_event_handler(gKeeperTimer, ^{ [ws tick]; });
    dispatch_resume(gKeeperTimer);
}
- (void)applyMode {
    if ([self.mode isEqualToString:@"location"]) [self startLocation];
    else if ([self.mode isEqualToString:@"audio"]) [self startAudio];
    else bk_log("[KEEPALIVE] mode=none: only the process assertions keep jinsb alive");
}
- (void)stopLocationAndAudio {
    if (self.loc) { @try { [self.loc stopUpdatingLocation]; } @catch (id e) {} }
    [self stopAudio];
    self.locationActive = NO;
}
- (void)stopNow {
    BOOL was = self.running;
    self.running = NO;
    [self stopLocationAndAudio];
    if (gKeeperTimer) { dispatch_source_cancel(gKeeperTimer); gKeeperTimer = nil; }
    if (self.bgTask != UIBackgroundTaskInvalid) { [UIApplication.sharedApplication endBackgroundTask:self.bgTask]; self.bgTask = UIBackgroundTaskInvalid; }
    if (was) bk_log("[KEEPALIVE] background keeper stopped (mode=%s locationUpdates=%d audio=%d footprint=%d MB)",
                     self.mode.UTF8String, self.updates, self.audioActive ? 1 : 0, jinsb_phys_footprint_mb());
}
- (void)tick {
    if (!self.running) return;
    int rc = rl_keepalive_refresh();
    BOOL valid = rl_keepalive_valid() != 0;
    self.checks++;
    if (rc != 0 || valid != self.lastKeepaliveValid || self.checks % 5 == 0) {
        bk_log("[KEEPALIVE] check: keepalive=%s %s footprint=%d MB location=%d (%d updates, age=%.0fs) audio=%d",
                valid ? "held" : "missing", rl_keepalive_state().UTF8String, jinsb_phys_footprint_mb(),
                self.locationActive ? 1 : 0, self.updates,
                self.lastLocationAt > 0 ? CFAbsoluteTimeGetCurrent() - self.lastLocationAt : -1.0, self.audioActive ? 1 : 0);
    }
    self.lastKeepaliveValid = valid;
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!self.running) return;
        [self renewBgTaskIfNeeded];
        if ([self.mode isEqualToString:@"location"] && !self.locationActive && !self.loggedNoUpdates &&
            CFAbsoluteTimeGetCurrent() - self.startedAt > 12.0) {
            self.loggedNoUpdates = YES;
            bk_log("[KEEPALIVE] no location updates after 12s (Wi-Fi-only iPad or location unavailable): falling back to audio/assertions");
            [self startAudio];
        }
    });
}
- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager {
    CLAuthorizationStatus st = manager.authorizationStatus;
    self.authText = bk_auth_text(st);
    bk_log("[KEEPALIVE] location authorization changed: %s (%ld)", self.authText.UTF8String, (long)st);
    if (!self.running) return;
    if (st == kCLAuthorizationStatusAuthorizedAlways || st == kCLAuthorizationStatusAuthorizedWhenInUse) {
        [manager startUpdatingLocation];
        bk_log("[KEEPALIVE] location updates started (auth=%s)", self.authText.UTF8String);
    } else if (st == kCLAuthorizationStatusDenied || st == kCLAuthorizationStatusRestricted) {
        bk_log("[KEEPALIVE] location permission denied/restricted (auth=%s) -> fallback audio", self.authText.UTF8String);
        [self startAudio];
    }
}
- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray<CLLocation *> *)locations {
    if (!self.running) return;
    self.updates += 1;
    self.lastLocationAt = CFAbsoluteTimeGetCurrent();
    if (!self.locationActive) {
        self.locationActive = YES;
        bk_log("[KEEPALIVE] location updates active auth=%s", self.authText.UTF8String);
        if (self.audioActive && [self.mode isEqualToString:@"location"]) {
            bk_log("[KEEPALIVE] location is delivering updates: stopping the audio fallback");
            [self stopAudio];
        }
    } else if (self.updates % 20 == 1) {
        bk_log("[KEEPALIVE] location updates continuing (%d)", self.updates);
    }
}
- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error {
    self.lastError = error.localizedDescription ?: @"location error";
    bk_log("[KEEPALIVE] location error: %s (code=%ld)", self.lastError.UTF8String, (long)error.code);
    if (error.code == kCLErrorDenied && self.running) {
        bk_log("[KEEPALIVE] location denied -> fallback audio");
        [self startAudio];
    }
}
@end

NSString *jinsb_background_keeper_mode(void) {
    id v = [NSUserDefaults.standardUserDefaults objectForKey:kBgModeKey];
    if ([v isKindOfClass:NSString.class]) {
        if ([v isEqualToString:@"location"] || [v isEqualToString:@"audio"] || [v isEqualToString:@"none"]) return v;
    }
    return @"location";
}
void jinsb_background_keeper_set_mode(NSString *mode) {
    if (![mode isEqualToString:@"location"] && ![mode isEqualToString:@"audio"] && ![mode isEqualToString:@"none"]) mode = @"location";
    [NSUserDefaults.standardUserDefaults setObject:mode forKey:kBgModeKey];
    if ([NSThread isMainThread]) {
        if (JinsbBgKeeper.shared.running) [JinsbBgKeeper.shared startNow];
    } else {
        dispatch_async(dispatch_get_main_queue(), ^{ if (JinsbBgKeeper.shared.running) [JinsbBgKeeper.shared startNow]; });
    }
}
void jinsb_background_keeper_start(void) {
    dispatch_async(dispatch_get_main_queue(), ^{ [JinsbBgKeeper.shared startNow]; });
}
void jinsb_background_keeper_stop(void) {
    if ([NSThread isMainThread]) [JinsbBgKeeper.shared stopNow];
    else dispatch_async(dispatch_get_main_queue(), ^{ [JinsbBgKeeper.shared stopNow]; });
}
NSDictionary *jinsb_background_keeper_status(void) {
    JinsbBgKeeper *k = JinsbBgKeeper.shared;
    return @{ @"running": @(k.running ? YES : NO), @"mode": jinsb_background_keeper_mode(),
              @"authorization": k.authText ?: @"unknown", @"locationActive": @(k.locationActive ? YES : NO),
              @"audioActive": @(k.audioActive ? YES : NO), @"updates": @(k.updates),
              @"checks": @(k.checks), @"keepaliveValid": @(rl_keepalive_valid() ? YES : NO),
              @"keepaliveState": rl_keepalive_state() ?: @"", @"backgroundTask": @((long)k.bgTask),
              @"updatesAgeMs": k.lastLocationAt > 0 ? @((CFAbsoluteTimeGetCurrent() - k.lastLocationAt) * 1000.0) : @(-1),
              @"footprintMB": @(jinsb_phys_footprint_mb()), @"lastError": k.lastError ?: @"" };
}

// ---------------- reason logging for unexpected exits ----------------
static void bk_signal_handler(int sig) {
    const char *msg = "[KEEPALIVE] fatal signal received\n";
    switch (sig) {
        case SIGABRT: msg = "[KEEPALIVE] fatal signal SIGABRT received\n"; break;
        case SIGSEGV: msg = "[KEEPALIVE] fatal signal SIGSEGV received\n"; break;
        case SIGBUS: msg = "[KEEPALIVE] fatal signal SIGBUS received\n"; break;
        case SIGILL: msg = "[KEEPALIVE] fatal signal SIGILL received\n"; break;
        case SIGFPE: msg = "[KEEPALIVE] fatal signal SIGFPE received\n"; break;
        case SIGTRAP: msg = "[KEEPALIVE] fatal signal SIGTRAP received\n"; break;
        default: break;
    }
    if (gSignalLogFD >= 0) {
        size_t n = 0; while (msg[n] && n < 63) n++;
        ssize_t written = write(gSignalLogFD, msg, n);
        (void)written;
    }
    signal(sig, SIG_DFL);
    raise(sig);
}
void jinsb_background_keeper_log_event(const char *event) {
    long state = [NSThread isMainThread] ? (long)UIApplication.sharedApplication.applicationState : -1;
    bk_log("[KEEPALIVE] event=%s state=%ld footprint=%d MB %s keeper=%s mode=%s",
            event ?: "?", state, jinsb_phys_footprint_mb(),
            rl_keepalive_state().UTF8String, JinsbBgKeeper.shared.running ? "on" : "off",
            jinsb_background_keeper_mode().UTF8String);
}
void jinsb_background_keeper_setup_signals(void) {
    if (gLifecycleSetup) return;
    gLifecycleSetup = YES;
    if (gSignalLogFD < 0) {
        NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
        NSString *path = docs ? [docs stringByAppendingPathComponent:@"jinsb_log.txt"] : nil;
        if (path.length) gSignalLogFD = open(path.fileSystemRepresentation, O_WRONLY | O_CREAT | O_APPEND, 0644);
    }
    struct sigaction sa;
    memset(&sa, 0, sizeof sa);
    sa.sa_handler = bk_signal_handler;
    sigemptyset(&sa.sa_mask);
    sa.sa_flags = SA_RESETHAND;
    const int sigs[] = { SIGABRT, SIGSEGV, SIGBUS, SIGILL, SIGFPE, SIGTRAP };
    for (size_t i = 0; i < sizeof sigs / sizeof sigs[0]; i++) sigaction(sigs[i], &sa, NULL);
    if (!gObserverTokens) gObserverTokens = [NSMutableArray array];
    NSArray<NSString *> *names = @[ UIApplicationDidEnterBackgroundNotification, UIApplicationWillEnterForegroundNotification ];
    for (NSString *name in names) {
        id token = [NSNotificationCenter.defaultCenter addObserverForName:name object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
            NSString *ev = [name isEqualToString:UIApplicationDidEnterBackgroundNotification] ? @"didEnterBackground" : @"willEnterForeground";
            jinsb_background_keeper_log_event(ev.UTF8String);
        }];
        if (token) [gObserverTokens addObject:token];
    }
    bk_log("[KEEPALIVE] reason logging installed (fatal signals -> Documents/jinsb_log.txt, lifecycle notifications)");
}
