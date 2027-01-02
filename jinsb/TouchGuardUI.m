// TouchGuardUI.m - Tweaks page for the TouchGuard ("タッチバグ遮断") ghost-touch blocker.
//
// Pushed from the Tweaks tab for the compiled tweak "TouchGuard" (PrefsUI.m). Independent from ESP and every
// other tweak: its settings live in pref.TouchGuard.* (Prefs.m schema) and its circles / detection results are
// managed through jinsb/TouchGuard.h on rl_tweak_queue(). The page polls touchguard_status() every 0.5 s while it
// is visible (recording countdown, auto-stop, detection results, active/window state).
#import "TouchGuardUI.h"
#import "TouchGuard.h"
#import "Prefs.h"
#import "Bridge.h"
#import <math.h>

static NSString *const kTGTweakID = @"TouchGuard";

static BOOL TGPrefBool(NSString *key, BOOL def) {
    id v = prefs_get(kTGTweakID, key);
    return [v respondsToSelector:@selector(boolValue)] ? [v boolValue] : def;
}

static double TGPrefDouble(NSString *key, double def) {
    id v = prefs_get(kTGTweakID, key);
    if (![v respondsToSelector:@selector(doubleValue)]) return def;
    double d = [v doubleValue];
    return isfinite(d) ? d : def;
}

static NSString *TGNumberText(double v, double step) {
    return step >= 1 ? [NSString stringWithFormat:@"%.0f", v] : [NSString stringWithFormat:@"%.1f", v];
}

static NSDictionary *TGStatusDictionary(NSDictionary *st) {
    return [st isKindOfClass:NSDictionary.class] ? st : @{};
}

// ---------------- one circle editor ----------------
@interface TouchGuardCircleViewController : UITableViewController
@property (nonatomic, assign) NSInteger circleIndex;
@property (nonatomic, assign) double x, y, r;
@property (nonatomic, assign) double naturalW, naturalH;
@property (nonatomic, assign) BOOL loaded;
@property (nonatomic, assign) BOOL deleted;
@property (nonatomic, copy) NSString *loadError;
- (instancetype)initWithCircleIndex:(NSInteger)index;
@end

@implementation TouchGuardCircleViewController

- (instancetype)initWithCircleIndex:(NSInteger)index {
    if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) {
        _circleIndex = index;
        _naturalW = 810.0;
        _naturalH = 1080.0;
        _r = 24.0;
        self.title = [NSString stringWithFormat:@"遮断枠 %ld", (long)(index + 1)];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadCircle];
}

- (void)loadCircle {
    NSInteger idx = self.circleIndex;
    __weak typeof(self) weakSelf = self;
    dispatch_async(rl_tweak_queue(), ^{
        NSDictionary *st = nil;
        @try { st = touchguard_status(); } @catch (id e) { st = @{@"error": [NSString stringWithFormat:@"%@", e]}; }
        st = TGStatusDictionary(st);
        NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
        NSDictionary *c = (idx >= 0 && idx < (NSInteger)circles.count && [circles[idx] isKindOfClass:NSDictionary.class]) ? circles[idx] : nil;
        double nw = [st[@"naturalWidth"] doubleValue], nh = [st[@"naturalHeight"] doubleValue];
        dispatch_async(dispatch_get_main_queue(), ^{
            TouchGuardCircleViewController *me = weakSelf;
            if (!me || me.deleted) return;
            if (!c) {
                me.loadError = @"この遮断枠は削除されました。";
                [me.tableView reloadData];
                return;
            }
            me.x = [c[@"x"] doubleValue];
            me.y = [c[@"y"] doubleValue];
            me.r = [c[@"r"] doubleValue];
            if (nw > 1.0 && nh > 1.0) { me.naturalW = MAX(nw, 320.0); me.naturalH = MAX(nh, 480.0); }
            me.loaded = YES;
            me.loadError = nil;
            [me.tableView reloadData];
        });
    });
}

- (void)pushUpdate {
    double x = self.x, y = self.y, r = self.r;
    NSInteger idx = self.circleIndex;
    __weak typeof(self) weakSelf = self;
    dispatch_async(rl_tweak_queue(), ^{
        NSString *err = nil;
        BOOL ok = NO;
        @try { ok = touchguard_update_circle(idx, x, y, r, &err); } @catch (id e) { ok = NO; err = [NSString stringWithFormat:@"%@", e]; }
        if (!ok) {
            NSString *msg = err ?: @"遮断枠を更新できませんでした";
            dispatch_async(dispatch_get_main_queue(), ^{
                TouchGuardCircleViewController *me = weakSelf;
                if (!me || me.deleted || !me.view.window) return;
                UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"遮断枠を更新できません" message:msg preferredStyle:UIAlertControllerStyleAlert];
                [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
                [me presentViewController:ac animated:YES completion:nil];
            });
        }
    });
}

- (UITableViewCell *)sliderCellWithTitle:(NSString *)title value:(double)value min:(double)lo max:(double)hi step:(double)step handler:(void (^)(double v))handler {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.text = nil;
    UILabel *titleLabel = [UILabel new], *shown = [UILabel new];
    UISlider *slider = [UISlider new];
    titleLabel.text = title;
    titleLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    titleLabel.numberOfLines = 0;
    shown.text = TGNumberText(value, step);
    shown.textColor = UIColor.secondaryLabelColor;
    shown.font = [UIFont monospacedDigitSystemFontOfSize:17 weight:UIFontWeightRegular];
    [shown setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    slider.minimumValue = (float)lo;
    slider.maximumValue = (float)hi;
    slider.value = (float)value;
    [slider addAction:[UIAction actionWithHandler:^(UIAction *a) {
        UISlider *s = (UISlider *)a.sender;
        double v = round(s.value / step) * step;
        v = MIN(hi, MAX(lo, v));
        shown.text = TGNumberText(v, step);
        handler(v);
    }] forControlEvents:UIControlEventValueChanged];
    UIStackView *top = [[UIStackView alloc] initWithArrangedSubviews:@[titleLabel, shown]];
    top.spacing = 8;
    UIStackView *all = [[UIStackView alloc] initWithArrangedSubviews:@[top, slider]];
    all.axis = UILayoutConstraintAxisVertical;
    all.spacing = 6;
    all.translatesAutoresizingMaskIntoConstraints = NO;
    [cell.contentView addSubview:all];
    UILayoutGuide *g = cell.contentView.layoutMarginsGuide;
    [NSLayoutConstraint activateConstraints:@[
        [all.topAnchor constraintEqualToAnchor:g.topAnchor constant:2],
        [all.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-2],
        [all.leadingAnchor constraintEqualToAnchor:g.leadingAnchor],
        [all.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
    return cell;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv {
    return self.loaded ? 3 : 1;
}

- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s {
    if (!self.loaded) return 1;
    if (s == 0) return 3;
    return 1;
}

- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s {
    if (!self.loaded) return nil;
    if (s == 0) return @"位置と半径（半分の辺長・自然座標 pt）";
    if (s == 1) return @"座標系";
    return nil;
}

- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (!self.loaded) return nil;
    if (s == 0) return @"スライダーは 1pt 単位。変更はすぐに遮断ウィンドウへ反映され、デバッグ枠が ON なら塗りつぶし＋輪郭も動きます。";
    if (s == 1) return @"X/Y はデバイス自然向き（ポートレート）の pt 座標です。画面の向きを変えても同じ液晶上の物理位置を遮断します。";
    return @"削除すると遮断枠リストから除去されます。";
}

- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    if (!self.loaded) {
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.textLabel.numberOfLines = 0;
        cell.textLabel.text = self.loadError ?: @"読み込み中...";
        cell.textLabel.textColor = self.loadError ? UIColor.systemRedColor : UIColor.secondaryLabelColor;
        return cell;
    }
    __weak typeof(self) weakSelf = self;
    if (ip.section == 0) {
        if (ip.row == 0) {
            return [self sliderCellWithTitle:@"X（自然座標 pt）" value:self.x min:0 max:self.naturalW step:1 handler:^(double v) {
                TouchGuardCircleViewController *me = weakSelf;
                if (!me) return;
                me.x = v;
                [me pushUpdate];
            }];
        }
        if (ip.row == 1) {
            return [self sliderCellWithTitle:@"Y（自然座標 pt）" value:self.y min:0 max:self.naturalH step:1 handler:^(double v) {
                TouchGuardCircleViewController *me = weakSelf;
                if (!me) return;
                me.y = v;
                [me pushUpdate];
            }];
        }
        return [self sliderCellWithTitle:@"半径（半分の辺長） (pt)" value:self.r min:4 max:160 step:1 handler:^(double v) {
            TouchGuardCircleViewController *me = weakSelf;
            if (!me) return;
            me.r = v;
            [me pushUpdate];
        }];
    }
    if (ip.section == 1) {
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.textLabel.numberOfLines = 0;
        cell.textLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
        cell.textLabel.textColor = UIColor.secondaryLabelColor;
        cell.textLabel.text = [NSString stringWithFormat:@"中心 (%.1f, %.1f) pt ・ 半径（半分の辺長） %.1f pt\n四角の吸収範囲は x±r, y±r です。自然向き %.0f×%.0f pt の座標で保存されています。", self.x, self.y, self.r, self.naturalW, self.naturalH];
        return cell;
    }
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.textLabel.text = @"この遮断枠を削除";
    cell.textLabel.textColor = UIColor.systemRedColor;
    cell.textLabel.textAlignment = NSTextAlignmentCenter;
    cell.selectionStyle = UITableViewCellSelectionStyleDefault;
    return cell;
}

- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    if (!self.loaded || ip.section != 2) return;
    __weak typeof(self) weakSelf = self;
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"遮断枠を削除" message:[NSString stringWithFormat:@"枠 %ld を削除します。", (long)(self.circleIndex + 1)] preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
    [ac addAction:[UIAlertAction actionWithTitle:@"削除" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
        TouchGuardCircleViewController *me = weakSelf;
        if (!me) return;
        NSInteger idx = me.circleIndex;
        dispatch_async(rl_tweak_queue(), ^{
            @try { touchguard_remove_circle(idx); } @catch (id e) {}
            dispatch_async(dispatch_get_main_queue(), ^{
                TouchGuardCircleViewController *m = weakSelf;
                if (!m) return;
                m.deleted = YES;
                [m.navigationController popViewControllerAnimated:YES];
            });
        });
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}
@end

// ---------------- TouchGuard settings page ----------------
@interface TouchGuardPrefsViewController ()
@property (nonatomic, strong) NSDictionary *status;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, assign) BOOL refreshInFlight;
@property (nonatomic, copy) NSString *structureKey;
@property (nonatomic, copy) NSString *statusText;
@property (nonatomic, copy) NSString *recordText;
@property (nonatomic, assign) BOOL showDiagnostics;          // developer details: hidden by default, user can expand
@end

@implementation TouchGuardPrefsViewController

- (instancetype)init {
    return [super initWithStyle:UITableViewStyleInsetGrouped];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"タッチバグ遮断";
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"初期化" style:UIBarButtonItemStylePlain target:self action:@selector(resetDefaults)];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshNow];
    if (!self.timer) {
        __weak typeof(self) weakSelf = self;
        self.timer = [NSTimer scheduledTimerWithTimeInterval:0.5 repeats:YES block:^(NSTimer *t) {
            [weakSelf refreshNow];
        }];
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.timer invalidate];
    self.timer = nil;
}

- (void)resetDefaults {
    __weak typeof(self) weakSelf = self;
        UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"初期化" message:@"タッチバグ遮断の設定・遮断枠・検出結果をすべて初期値に戻します。" preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
    [ac addAction:[UIAlertAction actionWithTitle:@"初期化" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
        prefs_reset(kTGTweakID);
        dispatch_async(rl_tweak_queue(), ^{
            @try { touchguard_refresh(); } @catch (id e) {}
            dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
        });
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (void)refreshNow {
    if (self.refreshInFlight) return;
    self.refreshInFlight = YES;
    __weak typeof(self) weakSelf = self;
    dispatch_async(rl_tweak_queue(), ^{
        NSDictionary *st = nil;
        @try { st = touchguard_status(); } @catch (id e) { st = @{@"ok": @NO, @"error": [NSString stringWithFormat:@"%@", e]}; }
        st = TGStatusDictionary(st);
        dispatch_async(dispatch_get_main_queue(), ^{
            TouchGuardPrefsViewController *me = weakSelf;
            if (!me) return;
            me.refreshInFlight = NO;
            [me applyStatus:st];
        });
    });
}

- (void)applyStatus:(NSDictionary *)st {
    self.status = st;
    NSString *mode = [st[@"mode"] isKindOfClass:NSString.class] ? st[@"mode"] : @"off";
    NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
    NSDictionary *det = [st[@"detection"] isKindOfClass:NSDictionary.class] ? st[@"detection"] : @{};
    NSArray *clusters = [det[@"clusters"] isKindOfClass:NSArray.class] ? det[@"clusters"] : @[];
    NSString *key = [NSString stringWithFormat:@"%@|%lu|%lu|%d|%d|%d|%d|%d|%d|%@", mode,
                     (unsigned long)circles.count, (unsigned long)clusters.count,
                     [st[@"installed"] boolValue], [st[@"injected"] boolValue], [st[@"windowShown"] boolValue],
                     [st[@"failsafe"] boolValue], [st[@"debugRings"] boolValue], [st[@"enabled"] boolValue],
                     [st[@"lastError"] isKindOfClass:NSString.class] ? st[@"lastError"] : @""];
    BOOL structural = !self.structureKey || ![self.structureKey isEqualToString:key];
    if (structural) {
        self.structureKey = key;
        self.statusText = [self statusTextFor:st];
        self.recordText = [self recordDetailTextFor:st];
        [self.tableView reloadData];
        return;
    }
    NSString *sText = [self statusTextFor:st];
    NSString *rText = [self recordDetailTextFor:st];
    if (![sText isEqualToString:self.statusText ?: @""] || ![rText isEqualToString:self.recordText ?: @""]) {
        self.statusText = sText;
        self.recordText = rText;
        [self.tableView reloadSections:[NSIndexSet indexSetWithIndex:0] withRowAnimation:UITableViewRowAnimationNone];
    }
}

- (NSString *)recordDetailTextFor:(NSDictionary *)st {
    if ([st[@"recording"] boolValue]) {
        return [NSString stringWithFormat:@"残り %.0f 秒 / 捕捉 %lld 件（%.0f 秒で自動停止・画面操作は無効・途中停止は MCP touchguard stop / JS）",
                [st[@"recordRemaining"] doubleValue], [st[@"recordedTouches"] longLongValue],
                [st[@"recordSeconds"] doubleValue] > 0 ? [st[@"recordSeconds"] doubleValue] : TGPrefDouble(@"recordSeconds", 45.0)];
    }
    double secs = [st[@"recordSeconds"] doubleValue] > 0 ? [st[@"recordSeconds"] doubleValue] : TGPrefDouble(@"recordSeconds", 45.0);
    return [NSString stringWithFormat:@"%.0f 秒間タッチを記録して頻発位置を検出（自動停止・録画中は画面操作できません）", secs];
}

- (NSString *)statusTextFor:(NSDictionary *)st {
    if (![st[@"installed"] boolValue]) {
        return @"TouchGuard が読み込まれていません。Tweaks の TouchGuard スイッチを ON にして Inject してください。";
    }
    if (![st[@"injected"] boolValue]) {
        return @"未 Inject: Log タブで Inject を実行してください。";
    }
    NSString *mode = [st[@"mode"] isKindOfClass:NSString.class] ? st[@"mode"] : @"off";
    NSString *modeJP = @"待機（遮断オフ）";
    if ([mode isEqualToString:@"recording"]) modeJP = @"レコーディング中";
    else if ([mode isEqualToString:@"blocking"]) modeJP = @"遮断中";
    else if ([st[@"failsafe"] boolValue]) modeJP = @"フェイルセーフ（素通し）";
    NSInteger n = [st[@"circleCount"] integerValue];
    BOOL shown = [st[@"windowShown"] boolValue];
    NSInteger bWin = [st[@"blockerWindows"] integerValue], bShown = [st[@"blockerWindowsShown"] integerValue];
    long long bHit = [st[@"blockerHitTests"] longLongValue], bTouch = [st[@"blockerTouches"] longLongValue];
    NSString *winMode = [st[@"windowMode"] isEqualToString:@"rotated"] ? @"rotated" : @"natural";
    NSInteger rot = [st[@"rotation"] integerValue];
    double nw = [st[@"naturalWidth"] doubleValue], nh = [st[@"naturalHeight"] doubleValue];
    NSInteger absorbed = [st[@"hitAbsorb"] integerValue], passed = [st[@"hitPass"] integerValue], blocked = [st[@"blockedTouches"] integerValue];
    NSDictionary *det = [st[@"detection"] isKindOfClass:NSDictionary.class] ? st[@"detection"] : @{};
    NSInteger clusters = [det[@"clusters"] isKindOfClass:NSArray.class] ? (NSInteger)[det[@"clusters"] count] : 0;
    BOOL debug = [st[@"debugRings"] boolValue];
    BOOL rec = [st[@"recording"] boolValue];
    NSMutableArray *lines = [NSMutableArray array];
    [lines addObject:[NSString stringWithFormat:@"状態: %@", modeJP]];
    [lines addObject:[NSString stringWithFormat:@"遮断枠: %ld 個（デバッグ枠: %@）", (long)n, debug ? @"ON" : @"OFF"]];
    [lines addObject:[NSString stringWithFormat:@"遮断ウィンドウ: %@（%ld/%ld 個が作動中）", shown ? @"表示中" : @"非表示", (long)bShown, (long)bWin]];
    [lines addObject:[NSString stringWithFormat:@"座標: 自然 %.0f×%.0f pt・画面回転 %ld°（%@）", nw, nh, (long)rot, winMode]];
    [lines addObject:[NSString stringWithFormat:@"検出: 候補 %ld 個・枠内で吸収 %ld 回 / 枠外へ通過 %ld 回 / 遮断したタッチ %ld 回", (long)clusters, (long)absorbed, (long)passed, (long)blocked]];
    if (rec) {
        [lines addObject:[NSString stringWithFormat:@"レコーディング: 残り %.0f 秒・捕捉 %lld 件（ドロップ %lld / 重複 %lld）",
                               [st[@"recordRemaining"] doubleValue], [st[@"recordedTouches"] longLongValue],
                               [st[@"recordedDropped"] longLongValue], [st[@"recordedDuplicates"] longLongValue]]];
    }
    if (self.showDiagnostics) {
        NSString *hook = [st[@"sendEventHookActive"] boolValue] ? @"ON" : ([st[@"sendEventHookInstalled"] boolValue] ? @"待機" : @"未使用");
        [lines addObject:[NSString stringWithFormat:@"遮断方式: 四角の塗りつぶし（%@）・遮断窓ヒット %lld / 遮断タッチ %lld・捕捉用ウィンドウ: %@（passive=%@）",
                               [st[@"blockerHitMode"] isKindOfClass:NSString.class] ? st[@"blockerHitMode"] : @"filled-square",
                               bHit, bTouch, [st[@"windowPassive"] boolValue] ? @"待機" : @"操作可能", [st[@"windowPassive"] boolValue] ? @"YES" : @"NO"]];
        [lines addObject:[NSString stringWithFormat:@"捕捉内訳: hitTest %lld / touchesBegan %lld（コールバック %lld）/ sendEvent %lld・ドロップ %lld / 重複 %lld・ヒットテスト %lld・送信イベント %lld・フック %@",
                               [st[@"hitRecorded"] longLongValue], [st[@"touchRecorded"] longLongValue], [st[@"touchCallbacks"] longLongValue],
                               [st[@"sendEventRecorded"] longLongValue], [st[@"recordedDropped"] longLongValue], [st[@"recordedDuplicates"] longLongValue],
                               [st[@"hitTests"] longLongValue], [st[@"sendEventEvents"] longLongValue], hook]];
        [lines addObject:[NSString stringWithFormat:@"遮断ウィンドウ: %@（レベル %.0f）・捕捉/デバッグ窓: %@（%@）",
                               @"TouchGuardBlockWindow", [st[@"blockerLevel"] doubleValue], st[@"windowClass"] ?: @"TouchGuardWindow", shown ? @"表示中" : @"非表示"]];
    }
    NSString *err = [st[@"lastError"] isKindOfClass:NSString.class] ? st[@"lastError"] : @"";
    if (err.length) [lines addObject:[NSString stringWithFormat:@"エラー: %@", err]];
    return [lines componentsJoinedByString:@"\n"];
}

- (void)showAlertWithTitle:(NSString *)title message:(NSString *)message {
    if (!self.view.window) return;
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
}

// ---------------- table helpers ----------------
- (UITableViewCell *)switchCellWithTitle:(NSString *)title on:(BOOL)on handler:(void (^)(BOOL on))handler {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.text = title;
    cell.textLabel.numberOfLines = 0;
    UISwitch *sw = [UISwitch new];
    sw.on = on;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { handler(((UISwitch *)a.sender).on); }] forControlEvents:UIControlEventValueChanged];
    cell.accessoryView = sw;
    return cell;
}

- (UITableViewCell *)sliderCellWithTitle:(NSString *)title value:(double)value min:(double)lo max:(double)hi step:(double)step handler:(void (^)(double v))handler {
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.textLabel.text = nil;
    UILabel *titleLabel = [UILabel new], *shown = [UILabel new];
    UISlider *slider = [UISlider new];
    titleLabel.text = title;
    titleLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    titleLabel.numberOfLines = 0;
    shown.text = TGNumberText(value, step);
    shown.textColor = UIColor.secondaryLabelColor;
    shown.font = [UIFont monospacedDigitSystemFontOfSize:17 weight:UIFontWeightRegular];
    [shown setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    slider.minimumValue = (float)lo;
    slider.maximumValue = (float)hi;
    slider.value = (float)value;
    [slider addAction:[UIAction actionWithHandler:^(UIAction *a) {
        UISlider *s = (UISlider *)a.sender;
        double v = round(s.value / step) * step;
        v = MIN(hi, MAX(lo, v));
        shown.text = TGNumberText(v, step);
        handler(v);
    }] forControlEvents:UIControlEventValueChanged];
    UIStackView *top = [[UIStackView alloc] initWithArrangedSubviews:@[titleLabel, shown]];
    top.spacing = 8;
    UIStackView *all = [[UIStackView alloc] initWithArrangedSubviews:@[top, slider]];
    all.axis = UILayoutConstraintAxisVertical;
    all.spacing = 6;
    all.translatesAutoresizingMaskIntoConstraints = NO;
    [cell.contentView addSubview:all];
    UILayoutGuide *g = cell.contentView.layoutMarginsGuide;
    [NSLayoutConstraint activateConstraints:@[
        [all.topAnchor constraintEqualToAnchor:g.topAnchor constant:2],
        [all.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-2],
        [all.leadingAnchor constraintEqualToAnchor:g.leadingAnchor],
        [all.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
    return cell;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv {
    return 4;
}

- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s {
    NSDictionary *st = self.status ?: @{};
    if (s == 0) return 5;
    if (s == 1) {
        NSDictionary *det = [st[@"detection"] isKindOfClass:NSDictionary.class] ? st[@"detection"] : @{};
        NSArray *clusters = [det[@"clusters"] isKindOfClass:NSArray.class] ? det[@"clusters"] : @[];
        return clusters.count ? (NSInteger)clusters.count + 1 : 1;
    }
    if (s == 2) {
        NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
        return (NSInteger)circles.count + 2;
    }
    return 5;
}

- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s {
    switch (s) {
        case 0: return @"操作";
        case 1: return @"検出結果（件数順）";
        case 2: return @"遮断枠";
        default: return @"検出設定";
    }
}

- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    switch (s) {
        case 0:
        return @"「遮断を有効」にすると遮断枠（四角）の内側だけタッチを吸収し、枠外は下の画面（ESP オーバーレイ・ゲーム・ホーム画面）へそのまま通します。遮断枠が 0 個のとき・オフのときはウィンドウ自体を表示せず完全に素通しします。\nレコーディングは設定時間で自動停止し、録画中は画面タップをすべて記録に使うため画面の操作はできません（途中停止は MCP の touchguard stop または JS から）。録画中は画面上部に残り秒数のバッジが表示されます。\nデバッグ枠（半透明の赤い塗り＋緑の枠）は「遮断を有効」ON・遮断枠 1 個以上のときに表示されます（録画中も表示）。";
        case 1:
        return @"レコーディング終了時に頻発位置をクラスタリングし、件数が多い順に表示して候補枠（中心＋半径＝半分の辺長、正方形は x±r, y±r）を自動作成します（自動追加 ON のとき）。既存の遮断枠と近い候補は重複追加しません。";
        case 2:
        return @"座標はデバイス自然向き（ポートレート）の pt 座標で保存します。画面を回転しても同じ液晶上の物理位置を遮断します。枠をタップすると位置・半径（半分の辺長）を 1pt 単位で微調整・削除できます。左スワイプでも削除できます。";
        default:
        return @"クラスタリング: 記録したタッチ点をクラスタリング半径以内でまとめ、最小検出件数以上のクラスタだけを候補にします。候補枠の半径（半分の辺長）は「候補枠の半径」以上、クラスタのばらつき＋6pt（上限 160pt）として決まります。設定・遮断枠・検出結果は pref.TouchGuard.* に保存され、respring / 再起動後も保持されます。";
    }
}

- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSDictionary *st = self.status ?: @{};
    NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
    NSDictionary *det = [st[@"detection"] isKindOfClass:NSDictionary.class] ? st[@"detection"] : @{};
    NSArray *clusters = [det[@"clusters"] isKindOfClass:NSArray.class] ? det[@"clusters"] : @[];
    __weak typeof(self) weakSelf = self;
    if (ip.section == 0) {
        if (ip.row == 0) {
        return [self switchCellWithTitle:@"遮断を有効（遮断枠の内側のタッチを吸収）" on:[st[@"enabled"] boolValue] handler:^(BOOL v) {
                prefs_set(kTGTweakID, @"enabled", @(v));
                [weakSelf refreshNow];
            }];
        }
        if (ip.row == 1) {
            BOOL rec = [st[@"recording"] boolValue];
            UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
            cell.textLabel.text = rec ? @"■ レコーディング停止" : @"● レコーディング開始";
            cell.textLabel.textColor = rec ? UIColor.systemRedColor : tv.tintColor;
            cell.detailTextLabel.text = self.recordText ?: [self recordDetailTextFor:st];
            cell.detailTextLabel.numberOfLines = 0;
            cell.detailTextLabel.textColor = UIColor.secondaryLabelColor;
            cell.selectionStyle = UITableViewCellSelectionStyleDefault;
            return cell;
        }
        if (ip.row == 2) {
            UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
            cell.textLabel.text = self.statusText ?: [self statusTextFor:st];
            cell.textLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
            cell.textLabel.textColor = UIColor.secondaryLabelColor;
            cell.textLabel.numberOfLines = 0;
            return cell;
        }
        if (ip.row == 3) {
            return [self switchCellWithTitle:@"デバッグ枠を表示（遮断枠を赤い塗り＋緑の枠で表示・既定 OFF）" on:[st[@"debugRings"] boolValue] handler:^(BOOL v) {
                prefs_set(kTGTweakID, @"debugRings", @(v));
                [weakSelf refreshNow];
            }];
        }
        return [self switchCellWithTitle:@"開発者向け詳細を表示（診断情報）" on:self.showDiagnostics handler:^(BOOL v) {
            TouchGuardPrefsViewController *me = weakSelf;
            if (!me) return;
            me.showDiagnostics = v;
            me.structureKey = nil;
            [me applyStatus:me.status ?: @{}];
            (void)v;
        }];
    }
    if (ip.section == 1) {
        if (clusters.count == 0) {
            UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
            cell.textLabel.text = @"まだ検出結果がありません";
            cell.detailTextLabel.text = @"「レコーディング開始」でタッチ座標を記録し、頻発する位置を自動検出します。";
            cell.detailTextLabel.numberOfLines = 0;
            cell.detailTextLabel.textColor = UIColor.secondaryLabelColor;
            return cell;
        }
        if (ip.row >= (NSInteger)clusters.count) {
            UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
        cell.textLabel.text = @"検出候補を遮断枠に追加";
            cell.textLabel.textColor = tv.tintColor;
            cell.selectionStyle = UITableViewCellSelectionStyleDefault;
            return cell;
        }
        NSDictionary *c = clusters[ip.row];
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.textLabel.numberOfLines = 0;
        cell.textLabel.text = [NSString stringWithFormat:@"検出候補 %ld: %ld 回タップ・中心 (%.1f, %.1f)・半径（半分の辺長） %.0fpt・ばらつき %.1fpt",
                               (long)(ip.row + 1), (long)[c[@"count"] integerValue], [c[@"x"] doubleValue], [c[@"y"] doubleValue],
                               [c[@"r"] doubleValue], [c[@"spread"] doubleValue]];
        BOOL added = [c[@"added"] boolValue], exists = [c[@"exists"] boolValue];
        cell.detailTextLabel.text = added ? @"遮断枠に追加済み" : (exists ? @"既存の遮断枠と重複するため追加せず" : @"未追加（「検出候補を遮断枠に追加」で追加）");
        cell.detailTextLabel.textColor = added ? UIColor.systemGreenColor : UIColor.secondaryLabelColor;
        return cell;
    }
    if (ip.section == 2) {
        if (ip.row < (NSInteger)circles.count) {
            NSDictionary *c = circles[ip.row];
            UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
            cell.textLabel.text = [NSString stringWithFormat:@"遮断枠 %ld: 中心 (%.1f, %.1f)・半径（半分の辺長） %.0fpt",
                                   (long)(ip.row + 1), [c[@"x"] doubleValue], [c[@"y"] doubleValue], [c[@"r"] doubleValue]];
            cell.detailTextLabel.text = @"タップで位置・半径を微調整 / 削除（左スワイプでも削除）";
            cell.detailTextLabel.textColor = UIColor.secondaryLabelColor;
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
            cell.selectionStyle = UITableViewCellSelectionStyleDefault;
            return cell;
        }
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
        if (ip.row == (NSInteger)circles.count) {
        cell.textLabel.text = @"＋ 手動追加（画面中央に枠を追加）";
            cell.textLabel.textColor = tv.tintColor;
            cell.selectionStyle = UITableViewCellSelectionStyleDefault;
        } else {
            cell.textLabel.text = @"全消去";
            cell.textLabel.textColor = circles.count ? UIColor.systemRedColor : UIColor.tertiaryLabelColor;
            cell.selectionStyle = circles.count ? UITableViewCellSelectionStyleDefault : UITableViewCellSelectionStyleNone;
        }
        return cell;
    }
    if (ip.row == 0) {
        return [self switchCellWithTitle:@"検出候補を自動追加（重複は追加しない）" on:TGPrefBool(@"autoAdd", YES) handler:^(BOOL v) {
            prefs_set(kTGTweakID, @"autoAdd", @(v));
            [weakSelf refreshNow];
        }];
    }
    if (ip.row == 1) {
        double def = 45;
        return [self sliderCellWithTitle:@"レコーディング時間 (秒)" value:TGPrefDouble(@"recordSeconds", def) min:10 max:120 step:5 handler:^(double v) {
            if (fabs(v - TGPrefDouble(@"recordSeconds", def)) < 1e-6) return;
            prefs_set(kTGTweakID, @"recordSeconds", @(v));
        }];
    }
    if (ip.row == 2) {
        double def = 24;
        return [self sliderCellWithTitle:@"クラスタリング半径 (pt)" value:TGPrefDouble(@"clusterRadius", def) min:6 max:80 step:1 handler:^(double v) {
            if (fabs(v - TGPrefDouble(@"clusterRadius", def)) < 1e-6) return;
            prefs_set(kTGTweakID, @"clusterRadius", @(v));
        }];
    }
    if (ip.row == 3) {
        double def = 3;
        return [self sliderCellWithTitle:@"最小検出件数 (件)" value:TGPrefDouble(@"minCount", def) min:1 max:30 step:1 handler:^(double v) {
            if (fabs(v - TGPrefDouble(@"minCount", def)) < 1e-6) return;
            prefs_set(kTGTweakID, @"minCount", @(v));
        }];
    }
    double def = 24;
        return [self sliderCellWithTitle:@"候補枠の半径（半分の辺長） (pt)" value:TGPrefDouble(@"circleRadius", def) min:6 max:120 step:1 handler:^(double v) {
        if (fabs(v - TGPrefDouble(@"circleRadius", def)) < 1e-6) return;
        prefs_set(kTGTweakID, @"circleRadius", @(v));
    }];
}

- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    NSDictionary *st = self.status ?: @{};
    NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
    NSDictionary *det = [st[@"detection"] isKindOfClass:NSDictionary.class] ? st[@"detection"] : @{};
    NSArray *clusters = [det[@"clusters"] isKindOfClass:NSArray.class] ? det[@"clusters"] : @[];
    __weak typeof(self) weakSelf = self;
    if (ip.section == 0) {
        if (ip.row != 1) return;
        if (![st[@"installed"] boolValue]) {
            [self showAlertWithTitle:@"TouchGuard が読み込まれていません" message:@"Tweaks の TouchGuard スイッチを ON にして Inject してください。"];
            return;
        }
        if (!g_rl_ready) {
            [self showAlertWithTitle:@"未 Inject" message:@"Log タブで Inject を実行してからレコーディングしてください。"];
            return;
        }
        BOOL rec = [st[@"recording"] boolValue];
        dispatch_async(rl_tweak_queue(), ^{
            NSString *err = nil;
            if (rec) {
                @try { touchguard_stop_recording(YES); } @catch (id e) {}
            } else {
                BOOL ok = NO;
                @try { ok = touchguard_start_recording(&err); } @catch (id e) { ok = NO; err = [NSString stringWithFormat:@"%@", e]; }
                if (!ok) {
                    NSString *msg = err ?: @"レコーディングを開始できませんでした";
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf showAlertWithTitle:@"レコーディング開始に失敗" message:msg];
                    });
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
        });
        return;
    }
    if (ip.section == 1) {
        if (clusters.count > 0 && ip.row >= (NSInteger)clusters.count) {
            dispatch_async(rl_tweak_queue(), ^{
                @try { touchguard_apply_detection_to_circles(); } @catch (id e) {}
                dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
            });
        }
        return;
    }
    if (ip.section == 2) {
        if (ip.row < (NSInteger)circles.count) {
            TouchGuardCircleViewController *page = [[TouchGuardCircleViewController alloc] initWithCircleIndex:ip.row];
            page.title = [NSString stringWithFormat:@"遮断枠 %ld", (long)(ip.row + 1)];
            [self.navigationController pushViewController:page animated:YES];
            return;
        }
        if (ip.row == (NSInteger)circles.count) {
            double w = [st[@"naturalWidth"] doubleValue], h = [st[@"naturalHeight"] doubleValue];
            if (w < 2.0 || h < 2.0) { w = 402.0; h = 874.0; }
            double r = TGPrefDouble(@"circleRadius", 24.0);
            dispatch_async(rl_tweak_queue(), ^{
                NSString *err = nil;
                BOOL ok = NO;
                @try { ok = touchguard_add_circle(w / 2.0, h / 2.0, r, &err); } @catch (id e) { ok = NO; err = [NSString stringWithFormat:@"%@", e]; }
                if (!ok) {
                NSString *msg = err ?: @"遮断枠を追加できませんでした";
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf showAlertWithTitle:@"手動追加に失敗" message:msg];
                    });
                }
                dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
            });
            return;
        }
        if (circles.count > 0) {
            UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"遮断枠を全消去" message:[NSString stringWithFormat:@"%lu 個の遮断枠をすべて削除します。", (unsigned long)circles.count] preferredStyle:UIAlertControllerStyleAlert];
            [ac addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
            [ac addAction:[UIAlertAction actionWithTitle:@"全消去" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
                dispatch_async(rl_tweak_queue(), ^{
                    @try { touchguard_clear_circles(); } @catch (id e) {}
                    dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
                });
            }]];
            [self presentViewController:ac animated:YES completion:nil];
        }
    }
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)tv trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)ip {
    if (ip.section != 2) return nil;
    NSDictionary *st = self.status ?: @{};
    NSArray *circles = [st[@"circles"] isKindOfClass:NSArray.class] ? st[@"circles"] : @[];
    if (ip.row >= (NSInteger)circles.count) return nil;
    NSInteger index = ip.row;
    __weak typeof(self) weakSelf = self;
    UIContextualAction *del = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:@"削除" handler:^(UIContextualAction *a, UIView *v, void (^done)(BOOL)) {
        dispatch_async(rl_tweak_queue(), ^{
            @try { touchguard_remove_circle(index); } @catch (id e) {}
            dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf refreshNow]; });
        });
        done(YES);
    }];
    return [UISwipeActionsConfiguration configurationWithActions:@[del]];
}

@end
