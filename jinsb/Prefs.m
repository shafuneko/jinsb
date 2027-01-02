//  Prefs.m - preferences of the tweaks, kept and edited in this app.
//
//  A tweak's code runs in this app (RLTweak.h), so its settings need no preference bundle and no file SpringBoard
//  has to read: the tweak asks rl_pref_*() and is told when a value changes (rl_pref_changed). What a tweak offers is
//  listed in Schema() below; the "Tweaks" tab builds its rows from that list. Values are stored in this app's
//  defaults as "pref.<tweak>.<key>"; a key without a stored value has the default of the list.
#import "Prefs.h"
#import "Bridge.h"
#import "Sources.h"
// The folders in Documents/Themes, read when the settings are first asked for. The folder is made here, so that it shows
// up in the Files app.
static NSArray<NSString *> *theme_options(void) {
    NSString *dir = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"Themes"]; NSFileManager *fm = NSFileManager.defaultManager;
    [fm createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil]; NSMutableArray *a = [NSMutableArray arrayWithObject:@"None"];
    for (NSString *n in [[fm contentsOfDirectoryAtPath:dir error:nil] sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)]) { BOOL d = NO; if ([fm fileExistsAtPath:[[dir stringByAppendingPathComponent:n] stringByAppendingPathComponent:@"IconBundles"] isDirectory:&d] && d) [a addObject:n]; }
    return a;
}
NSArray<NSString *> *jinsb_font_options(void);         // Fonts.m
NSArray<NSString *> *jinsb_keyboard_pictures(void);    // KeyboardStyle.m
NSArray<NSString *> *jinsb_cylinder_options(void);     // Cylinder/CylinderDriver.m

static NSDictionary *row(NSString *key, NSString *title, PrefKind kind, id def, NSDictionary *more) {
    NSMutableDictionary *d = [@{ @"key": key, @"title": title, @"kind": @(kind), @"default": def } mutableCopy];
    if (more) [d addEntriesFromDictionary:more];
    return d;
}
#define SW(k, t, d)                 row(k, t, PrefSwitch, @(d), nil)
#define SL(k, t, d, lo, hi, st)     row(k, t, PrefSlider, @(d), @{ @"min": @(lo), @"max": @(hi), @"step": @(st) })
#define TX(k, t, d)                 row(k, t, PrefText, d, nil)
#define CH(k, t, d, ...)            row(k, t, PrefChoice, d, @{ @"options": @[__VA_ARGS__] })
#define NOTE(t)                     row(@"", t, PrefNote, @"", nil)

static NSDictionary<NSString *, NSArray<NSDictionary *> *> *Schema(void) {
    static NSDictionary *schema; static dispatch_once_t once;
    dispatch_once(&once, ^{ schema = @{
        @"2nd": @[
            TX(@"timeFormat", @"Time format", @"HH:mm"),
            TX(@"dateFormat", @"Date format", @"E dd/MM/yyyy"),
            SL(@"timeSize", @"Time size", 15, 8, 24, 0.5),
            SL(@"dateSize", @"Date size", 8, 5, 16, 0.5),
            CH(@"timeWeight", @"Time weight", @"Semibold", @"Regular", @"Medium", @"Semibold", @"Bold"),
            NOTE(@"Formats use the Unicode date patterns: HH:mm, h:mm a, E dd/MM/yyyy, EEEE d MMM, ..."),
        ],
        @"NetHUD": @[
            CH(@"form", @"Layout", @"Automatic", @"Automatic", @"Beside the bell", @"One line at the top"),
            SL(@"fontSize", @"Text size", 9, 6, 14, 0.5),
            SL(@"topOffset", @"Distance from the top", 2, 0, 80, 1),
            NOTE(@"Automatic is \"beside the bell\" on the iPhone Duo and one line at the top elsewhere; the layout is chosen when the tweak starts. Text size and distance belong to the one-line layout and apply at once."),
        ],
        @"DuoMirror": @[
            SW(@"leftHanded", @"Dock on the left", YES),
            SW(@"moveGrid", @"Make room in the icon grid", YES),
            SW(@"reach", @"Reachability", YES),
            CH(@"reachStyle", @"Reachability moves the screen", @"Sideways (iOS 27.3)", @"Sideways (iOS 27.3)", @"Down"),
            SL(@"reachEdge", @"Width of the tap edge (pt)", 16, 8, 32, 2),
            SL(@"reachAmount", @"Lowered by (% of the screen)", 40, 20, 60, 5),
            SL(@"reachTimeout", @"Return after (s)", 8, 3, 30, 1),
            NOTE(@"The dock moves; the clock, the status items and the Dynamic Island stay where they are.\nReachability is for the cover display and moves the screen as iOS 27.3 does (152 pt sideways at 84 % size). Tap twice on the left or right edge of the screen: the screen goes to that side. Tap the black part, or the edge twice again, to return. The edge takes the touches that begin on it, so keep it narrow."),
        ],
        @"Atria": @[
            SW(@"hideLabels", @"Hide icon names on the home screen", YES),
            SW(@"hideLabelsFolders", @"Hide icon names in folders", YES),
            SW(@"hideLabelsAppLibrary", @"Hide icon names in the App Library", YES),
            SW(@"showWelcome", @"Welcome text on the first page", YES),
            SW(@"showWeatherIcon", @"Weather icon next to the welcome text", YES),
            NOTE(@"These take effect at the next injection. Everything else is set in Atria's own editor on the home screen."),
        ],
        @"RealActionButton": @[
            CH(@"single", @"One press", @"Flashlight", @"Nothing", @"As when held", @"Flashlight", @"Camera", @"Silent mode", @"Screenshot", @"Lock", @"ClipLog", @"App", @"Shortcut"),
            TX(@"singleTarget", @"App or shortcut", @""),
            CH(@"double", @"Two presses", @"Camera", @"Nothing", @"As when held", @"Flashlight", @"Camera", @"Silent mode", @"Screenshot", @"Lock", @"ClipLog", @"App", @"Shortcut"),
            TX(@"doubleTarget", @"App or shortcut", @""),
            SL(@"timeout", @"Time for the second press (s)", 0.3, 0.2, 1, 0.05),
            NOTE(@"Holding the button does what is set in iOS. For \"App\" enter the bundle identifier (com.google.ios.youtube), for \"Shortcut\" its name."),
        ],
        @"ClipLog": @[
            SW(@"images", @"Keep images", YES),
            SW(@"paste", @"Paste at once", YES),
            SW(@"late", @"Save only when the list opens (if iOS asks at every copy)", NO),
            CH(@"allow", @"When iOS asks to allow the paste", @"Show the question", @"Show the question", @"Always allow", @"Never allow"),
            CH(@"open", @"Opens with a swipe up", @"On the keyboard", @"On the keyboard", @"At the right edge", @"At the left edge", @"Off"),
            SL(@"items", @"Entries kept", 100, 20, 300, 10),
            NOTE(@"A long swipe up that starts on the keyboard opens the list over any app, or give the Action button \"ClipLog\". Tap an entry to copy it again; swipe it for favourites and delete. Everything copied is kept, passwords too, unless the app marks them. The list stays on this device, in jinsb's folder."),
        ],
        @"Themes": @[
            row(@"theme", @"Theme", PrefChoice, @"None", @{ @"options": theme_options() }),
            NOTE(@"Icon themes made for SnowBoard or Anemone. In the Files app put the theme's folder (the one with \"IconBundles\" in it) into On My iPhone > jinsb > Themes, then open this app again. Icons on the home screen, in the dock and in the App Library change; folder previews do not."),
        ],
        @"Fonts": @[
            row(@"font", @"Font", PrefChoice, @"None", @{ @"options": jinsb_font_options() }),
            SL(@"size", @"Size (%)", 100, 70, 130, 5),
            NOTE(@"The font of the home screen, the lock screen, notifications and Control Centre; no file of iOS is changed. For a font of your own put the ttf or otf file, or a folder with its regular and bold files, into On My iPhone > jinsb > Fonts in the Files app, then open this app again. Apps, the status bar clock and some texts of iOS keep their font."),
        ],
        @"KeyboardStyle": @[
            CH(@"look", @"Look", @"Black", @"Black", @"Picture", @"Colour", @"As in iOS"),
            row(@"picture", @"Picture", PrefChoice, @"None", @{ @"options": jinsb_keyboard_pictures() }),
            SL(@"dim", @"Darken the picture (%)", 40, 0, 90, 5),
            TX(@"color", @"Colour (RRGGBB)", @"1B2A4A"),
            NOTE(@"For the keyboard of all apps. In the Files app put pictures into On My iPhone > jinsb > Keyboard, then open this app again. After Inject the keyboard shows for a few seconds; keep jinsb open until it is gone. The look also stays when this tweak is turned off or jinsb is closed: choose \"As in iOS\" to take it away."),
        ],
        @"Cylinder": @[
            row(@"effect", @"Effect", PrefChoice, @"Cube", @{ @"options": jinsb_cylinder_options() }),
            NOTE(@"Swipe between home screen pages. The effect is recorded for your icon layout and recorded again when the layout changes; it stays until a respring. Effects by the authors of Cylinder and Cylinder Reborn."),
        ],
        @"EspDemo": @[
            SW(@"autoStart", @"Start dummy ESP demo at Inject", NO),
            CH(@"mode", @"Render mode", @"canvas", @"canvas", @"layers", @"image", @"scene"),
            SL(@"entities", @"Entities", 50, 5, 150, 1),
            SL(@"fps", @"Target FPS", 60, 15, 120, 1),
            SW(@"stats", @"Show FPS / draw-ms readout", YES),
            NOTE(@"Dummy-data ESP overlay for measuring overlay FPS and touch passthrough. Off by default; autoStart is off by default too (start it explicitly with MCP esp_demo; turn autoStart on to launch it at Inject with the EspDemo switch on). canvas: SpringBoard WKWebView + HTML canvas (falls back to layers if WebKit cannot be loaded). layers: one SpringBoard UIView/UILabel/CAShapeLayer set per entity through the pump (IPC baseline). image: app-side CoreGraphics bitmap, one CALayer update per frame. scene: investigation only. The orange/green/blue/purple boxes move; the small readout shows FPS, draw ms and entity count. Touches pass through to the app below. MCP: esp_demo / esp_demo_status (or run_action esp_demo)."),
        ],
        // Ghost-touch blocker ("タッチバグ遮断", tweak identifier TouchGuard). The dedicated Tweaks page
        // (TouchGuardUI.m) edits every key; blocking squares (legacy JSON key "circles") and lastDetect are JSON strings kept here so they persist with
        // the other pref.TouchGuard.* values (Prefs.m settings.plist copy included).
        @"TouchGuard": @[
            SW(@"enabled", @"遮断を有効", NO),
            SW(@"debugRings", @"デバッグ枠を表示", NO),
            SW(@"autoAdd", @"検出候補を自動追加", YES),
            SL(@"recordSeconds", @"レコーディング時間 (秒)", 45, 10, 120, 5),
            SL(@"clusterRadius", @"クラスタリング半径 (pt)", 24, 6, 80, 1),
            SL(@"minCount", @"最小検出件数", 3, 1, 30, 1),
            SL(@"circleRadius", @"候補枠の半径（半分の辺長） (pt)", 24, 6, 120, 1),
            TX(@"circles", @"遮断枠 (JSON)", @"[]"),
            TX(@"lastDetect", @"検出結果 (JSON)", @""),
            NOTE(@"ゴーストタッチ遮断（TouchGuard）: レコーディングで頻発位置を検出して遮断枠（四角）を作成し、枠内のタッチだけを吸収します。枠は中心 (x,y) と半径 r（半分の辺長）で x±r, y±r の正方形です。枠外のタッチはそのまま下へ届きます（ESP オーバーレイやゲーム操作を妨げません）。座標はデバイス自然向きの pt 座標で保存するので、画面を回転しても同じ液晶位置を遮断します。設定は Tweaks → タッチバグ遮断 の専用画面で行います。"),
        ],
        // Long-press auto-tap button ("長押し連打ボタン", tweak identifier TapSpam). The dedicated Tweaks page
        // (TapSpamUI.m) edits these keys; the button position x,y is stored in natural portrait points (empty =
        // default bottom-right). MCP tool "tapspam" edits the same prefs.
        @"TapSpam": @[
            SW(@"enabled", @"連打ボタンを表示", NO),
            TX(@"x", @"ボタンX（自然座標pt・空=自動）", @""),
            TX(@"y", @"ボタンY（自然座標pt・空=自動）", @""),
            SL(@"buttonSizePt", @"ボタンのサイズ (pt)", 72, 44, 240, 4),
            CH(@"shape", @"ボタンの形", @"circle", @"circle", @"rounded", @"square"),
            SL(@"opacity", @"ボタンの不透明度", 0.65, 0.15, 1.0, 0.05),
            SL(@"longPressDelayMs", @"長押し開始までの時間 (ms)", 250, 50, 3000, 10),
            CH(@"baseRateHz", @"基本レート (Hz)", @"15", @"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30"),
            CH(@"maxRateHz", @"レート上限 (Hz)", @"25", @"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30", @"35", @"40"),
            SL(@"rateTolerance", @"レート許容差 (%)", 20, 0, 50, 5),
            SL(@"tapHoldMs", @"タップ押下時間 (ms)", 15, 1, 200, 1),
            SL(@"jitterMs", @"微小ジッター (ms)", 1, 0, 10, 0.5),
            SL(@"dragThresholdPt", @"ドラッグ判定距離 (pt)", 12, 4, 50, 1),
            SL(@"maxHoldMs", @"連打の最大継続時間 (ms・0=無制限)", 0, 0, 60000, 500),
            NOTE(@"長押し連打ボタン（TapSpam）: 画面右下のフローティングボタンを長押ししている間だけ、ボタンの範囲内のランダムな座標を連打します（TouchInject の安全な iohid_local→iohid_sb 経路）。ボタンを押している間は新規タッチがボタンをすり抜けるので、ボタンを射撃ボタンの上に置いて長押しすると下のゲームが連打されます。物理長押し中はボタンを画面外へ一時退避し（指を離すと元に戻ります）、短押しでは何もせず、ドラッグでボタンを移動（位置は保存）。停止・指を離す・設定変更時は未 up の合成タッチを必ず cancel/up して残留ダウンを防ぎます。ボタンサイズ 44〜240pt、形 circle/rounded/square、連打座標はボタン形状の内側で毎回ランダム。基本レート 5〜30Hz、上限 base〜40Hz、許容差 0〜50% で各タップの間隔をばらつかせ、上限を超えません（許容差 0% は固定間隔）。長押し開始まで 50〜3000ms、タップ押下時間 1〜200ms（既定 15ms 前後で微小に変動）、最大継続 0=無制限（安全上限 60 秒）。設定は Tweaks → 連打ボタン（TapSpam） または MCP tapspam。"),
        ],
    }; });
    return schema;
}

// a tweak compiled into the app, else a tweak installed from a source (its package lists its settings)
NSArray<NSDictionary *> *prefs_schema(NSString *tweak) { return !tweak ? nil : Schema()[tweak] ?: sources_prefs_schema(tweak); }
static NSString *store_key(NSString *tweak, NSString *key) { return [NSString stringWithFormat:@"pref.%@.%@", tweak, key]; }
static NSDictionary *find(NSString *tweak, NSString *key) { for (NSDictionary *r in prefs_schema(tweak)) if ([r[@"key"] isEqualToString:key]) return r; return nil; }

id prefs_get(NSString *tweak, NSString *key) {
    if (!tweak || !key) return nil;
    return [NSUserDefaults.standardUserDefaults objectForKey:store_key(tweak, key)] ?: find(tweak, key)[@"default"];
}

// ---- what a tweak is told ----
static NSMutableDictionary<NSString *, NSMutableArray *> *gHandlers;
static NSMutableSet<NSString *> *gPending;
void rl_pref_changed(const char *tweak, void (^handler)(void)) {
    if (!tweak || !handler) return;
    static dispatch_once_t once; dispatch_once(&once, ^{ gHandlers = [NSMutableDictionary dictionary]; });
    @synchronized (gHandlers) { NSMutableArray *a = gHandlers[@(tweak)]; if (!a) gHandlers[@(tweak)] = a = [NSMutableArray array]; [a addObject:[handler copy]]; }
}
// A slider sends a value with every point it moves: the handlers of a tweak run once, a moment after the last one.
static void notify(NSString *tweak) {
    static dispatch_once_t once; dispatch_once(&once, ^{ gPending = [NSMutableSet set]; });
    @synchronized (gPending) { if ([gPending containsObject:tweak]) return; [gPending addObject:tweak]; }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.15 * NSEC_PER_SEC)), rl_tweak_queue(), ^{
        @synchronized (gPending) { [gPending removeObject:tweak]; }
        if (!g_rl_ready) return;                    // nothing runs in SpringBoard yet: the tweak reads the value when it starts
        NSArray *handlers; @synchronized (gHandlers) { handlers = [gHandlers[tweak] copy]; }
        for (void (^h)(void) in handlers) { @try { h(); } @catch (id e) { rl_log(@"[PREFS] exception in %@'s handler: %@", tweak, e); } }
    });
}
void prefs_set(NSString *tweak, NSString *key, id value) {
    if (!tweak || !key) return;
    if (value) [NSUserDefaults.standardUserDefaults setObject:value forKey:store_key(tweak, key)];
    else [NSUserDefaults.standardUserDefaults removeObjectForKey:store_key(tweak, key)];
    notify(tweak);
}
void prefs_reset(NSString *tweak) {
    for (NSDictionary *r in prefs_schema(tweak)) if ([r[@"key"] length]) [NSUserDefaults.standardUserDefaults removeObjectForKey:store_key(tweak, r[@"key"])];
    notify(tweak);
}

NSArray<NSDictionary *> *prefs_switches(void) {
    NSMutableArray *a = [NSMutableArray array];
    void (^add)(NSString *, NSString *) = ^(NSString *tweak, NSString *name) {
        for (NSDictionary *r in prefs_schema(tweak)) if ([r[@"kind"] integerValue] == PrefSwitch && [r[@"key"] length]) [a addObject:@{ @"tweak": tweak, @"name": name, @"key": r[@"key"], @"title": T(r[@"title"]) }];
    };
    for (NSString *t in rl_tweak_names()) if (rl_tweak_on(t)) add(t, t);
    for (NSDictionary *p in sources_installed()) if (rl_device_fits(p[@"only"]) && rl_tweak_on(p[@"id"])) add(p[@"id"], p[@"name"] ?: p[@"id"]);
    return a;
}

// ---- what a tweak asks (RLTweak.h) ----
id rl_pref(const char *tweak, const char *key) { return tweak && key ? prefs_get(@(tweak), @(key)) : nil; }
BOOL rl_pref_bool(const char *tweak, const char *key) { id v = rl_pref(tweak, key); return [v respondsToSelector:@selector(boolValue)] ? [v boolValue] : NO; }
double rl_pref_double(const char *tweak, const char *key) { id v = rl_pref(tweak, key); return [v respondsToSelector:@selector(doubleValue)] ? [v doubleValue] : 0; }
NSString *rl_pref_string(const char *tweak, const char *key) { id v = rl_pref(tweak, key); return [v isKindOfClass:NSString.class] ? v : [v description]; }
// the position of a choice among its options (0 = the first), -1 if the stored text is none of them
int rl_pref_choice(const char *tweak, const char *key) {
    if (!tweak || !key) return -1;
    NSArray *options = find(@(tweak), @(key))[@"options"]; NSString *v = rl_pref_string(tweak, key);
    NSUInteger i = v ? [options indexOfObject:v] : NSNotFound; return i == NSNotFound ? -1 : (int)i;
}

// ---- a copy of the settings in a file of our own ----
// Reported from an iPhone 11 with 27.0.1: every setting back to its default after a respring, although the app's
// folder was untouched. So the settings (switches, tweak settings, sources) are also written to a file as soon as they
// change, and what the defaults have lost is taken from there when the app starts.
static NSString *copy_path(void) { NSString *d = NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES).firstObject;
    [NSFileManager.defaultManager createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:nil]; return [d stringByAppendingPathComponent:@"settings.plist"]; }
static BOOL ours(NSString *key) { return [key hasPrefix:@"pref."] || [key hasPrefix:@"tweak."] || [key hasPrefix:@"krw."] || [key isEqualToString:@"sources"]; }
static NSDictionary *stored(void) {
    NSDictionary *all = [NSUserDefaults.standardUserDefaults persistentDomainForName:NSBundle.mainBundle.bundleIdentifier] ?: @{}; NSMutableDictionary *m = [NSMutableDictionary dictionary];
    for (NSString *k in all) if (ours(k)) m[k] = all[k]; return m;
}
void prefs_keep_copy(void) {
    static BOOL done; if (done) return; done = YES;      // (main thread: the window or a shortcut, whichever is first)
    NSDictionary *copy = [NSDictionary dictionaryWithContentsOfFile:copy_path()], *now = stored(); int restored = 0;
    for (NSString *k in copy) if (ours(k) && !now[k]) { [NSUserDefaults.standardUserDefaults setObject:copy[k] forKey:k]; restored++; }
    rl_log(@"[PREFS] %lu settings stored%@", (unsigned long)now.count, restored ? [NSString stringWithFormat:@", %d more were missing and came back from the copy", restored] : @"");
    NSMutableArray *list = [NSMutableArray array]; NSDictionary *have = stored();      // (for reports of lost settings; not the addresses of the sources)
    for (NSString *k in [have.allKeys sortedArrayUsingSelector:@selector(compare:)]) if (![k isEqualToString:@"sources"]) [list addObject:[NSString stringWithFormat:@"%@=%@", k, have[k]]];
    rl_log(@"[PREFS] %@", [list componentsJoinedByString:@", "]);
    __block NSDictionary *last = stored(); static dispatch_queue_t q; q = dispatch_queue_create("rl.settings", DISPATCH_QUEUE_SERIAL);
    [NSNotificationCenter.defaultCenter addObserverForName:NSUserDefaultsDidChangeNotification object:nil queue:nil usingBlock:^(NSNotification *n) {
        dispatch_async(q, ^{ NSDictionary *d = stored(); if ([d isEqual:last]) return; last = d; [d writeToFile:copy_path() atomically:YES]; }); }];
    dispatch_async(q, ^{ [last writeToFile:copy_path() atomically:YES]; });
}
