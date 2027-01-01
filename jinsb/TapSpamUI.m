// TapSpamUI.m - Tweaks page for the TapSpam ("長押し連打ボタン") floating auto-tap button.
//
// Pushed from the Tweaks tab for the compiled tweak "TapSpam" (PrefsUI.m). All settings live in
// pref.TapSpam.* (Prefs.m schema) and are edited directly with prefs_set(); the compiled tweak listens to
// rl_pref_changed("TapSpam") and applies them (including showing/hiding the button and aborting any active
// hold safely). Sliders edit size/opacity/delay/hold/jitter/tolerance/drag threshold/max hold; choice rows
// cycle through circle/rounded/square, baseRateHz and maxRateHz on tap; "位置をリセット" clears x/y.
#import "TapSpamUI.h"
#import "Prefs.h"
#import <math.h>

static NSString *const kTSPrefTweak = @"TapSpam";

static id TSPrefGet(NSString *key) { return prefs_get(kTSPrefTweak, key); }

static double TSPrefDouble(NSString *key, double def) {
    id v = TSPrefGet(key);
    if ([v isKindOfClass:NSNumber.class]) {
        double d = [v doubleValue];
        return isfinite(d) ? d : def;
    }
    if ([v isKindOfClass:NSString.class]) {
        double d = [(NSString *)v doubleValue];
        return isfinite(d) ? d : def;
    }
    return def;
}

static BOOL TSPrefBool(NSString *key, BOOL def) {
    id v = TSPrefGet(key);
    if ([v isKindOfClass:NSNumber.class]) return [v boolValue] ? YES : NO;
    if ([v isKindOfClass:NSString.class]) {
        NSString *t = [(NSString *)v lowercaseString];
        if ([t isEqualToString:@"1"] || [t isEqualToString:@"true"] || [t isEqualToString:@"yes"] || [t isEqualToString:@"on"]) return YES;
        if ([t isEqualToString:@"0"] || [t isEqualToString:@"false"] || [t isEqualToString:@"no"] || [t isEqualToString:@"off"]) return NO;
    }
    return def;
}

static NSString *TSPrefString(NSString *key, NSString *def) {
    id v = TSPrefGet(key);
    if ([v isKindOfClass:NSString.class] && [(NSString *)v length]) return (NSString *)v;
    if ([v isKindOfClass:NSNumber.class]) return [v stringValue];
    return def;
}

@interface TapSpamPrefsViewController ()
@property (nonatomic, strong) NSArray<NSString *> *shapes;
@property (nonatomic, strong) NSArray<NSString *> *baseChoices;
@property (nonatomic, strong) NSArray<NSString *> *maxChoices;
@end

@implementation TapSpamPrefsViewController

- (instancetype)init {
    if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) {
        self.title = @"連打ボタン（TapSpam）";
        _shapes = @[@"circle", @"rounded", @"square"];
        _baseChoices = @[@"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30"];
        _maxChoices = @[@"5", @"8", @"10", @"12", @"15", @"20", @"25", @"30", @"35", @"40"];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return 4; }

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) return 3;                 // enabled, position reset, position info
    if (section == 1) return 8;                 // size, shape, opacity, delay, hold, jitter, drag, maxHold
    if (section == 2) return 3;                 // baseRate, maxRate, tolerance
    return 1;                                   // note
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if (section == 0) return @"ボタン";
    if (section == 1) return @"ボタンの形・長押し";
    if (section == 2) return @"連打レート";
    return @"説明";
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == 2) return @"各タップの間隔は「基本レート ± 許容差」の範囲でランダムに選ばれ、上限レートを超えません（許容差 0% は固定間隔）。基本レート 30Hz＋許容差 50% でも上限 40Hz を超えません。";
    return nil;
}

static NSArray<NSString *> *TSChoicesForRow(NSInteger row, TapSpamPrefsViewController *me) {
    if (row == 0) return me.baseChoices;
    if (row == 1) return me.maxChoices;
    return nil;
}

static NSString *TSValueTextForRow(NSInteger section, NSInteger row, TapSpamPrefsViewController *me) {
    if (section == 0) {
        if (row == 1) return @"既定の右下へ戻す";
        if (row == 2) {
            id x = TSPrefGet(@"x"), y = TSPrefGet(@"y");
            if ((x == nil || ([x isKindOfClass:NSString.class] && ![(NSString *)x length])) &&
                (y == nil || ([y isKindOfClass:NSString.class] && ![(NSString *)y length]))) return @"自動（右下）";
            return [NSString stringWithFormat:@"自然座標 (%.0f, %.0f) pt", TSPrefDouble(@"x", 0), TSPrefDouble(@"y", 0)];
        }
        return @"";
    }
    if (section == 1) {
        switch (row) {
            case 0: return [NSString stringWithFormat:@"%.0f pt（44〜240）", TSPrefDouble(@"buttonSizePt", 72)];
            case 1: return [NSString stringWithFormat:@"%@（タップで切替）", TSPrefString(@"shape", @"circle")];
            case 2: return [NSString stringWithFormat:@"%.2f（0.15〜1.0）", TSPrefDouble(@"opacity", 0.65)];
            case 3: return [NSString stringWithFormat:@"%.0f ms（50〜2000）", TSPrefDouble(@"longPressDelayMs", 250)];
            case 4: return [NSString stringWithFormat:@"%.0f ms（2〜100）", TSPrefDouble(@"tapHoldMs", 15)];
            case 5: return [NSString stringWithFormat:@"±%.1f ms（0〜10）", TSPrefDouble(@"jitterMs", 1)];
            case 6: return [NSString stringWithFormat:@"%.0f pt（4〜50）", TSPrefDouble(@"dragThresholdPt", 12)];
            case 7: return [NSString stringWithFormat:@"%.0f ms（0=無制限）", TSPrefDouble(@"maxHoldMs", 0)];
        }
        return @"";
    }
    if (section == 2) {
        if (row == 0) return [NSString stringWithFormat:@"%@ Hz（タップで切替）", TSPrefString(@"baseRateHz", @"15")];
        if (row == 1) return [NSString stringWithFormat:@"%@ Hz（タップで切替）", TSPrefString(@"maxRateHz", @"25")];
        if (row == 2) return [NSString stringWithFormat:@"%.0f %%（0〜50）", TSPrefDouble(@"rateTolerance", 20)];
    }
    return @"";
}

static NSString *TSTitleForRow(NSInteger section, NSInteger row) {
    if (section == 0) {
        if (row == 0) return @"連打ボタンを表示";
        if (row == 1) return @"ボタン位置";
        if (row == 2) return @"現在の位置";
    }
    if (section == 1) {
        switch (row) {
            case 0: return @"ボタンのサイズ";
            case 1: return @"ボタンの形";
            case 2: return @"不透明度";
            case 3: return @"長押し開始まで";
            case 4: return @"タップ押下時間 (tapHoldMs)";
            case 5: return @"微小ジッター";
            case 6: return @"ドラッグ判定距離";
            case 7: return @"連打の最大継続時間";
        }
    }
    if (section == 2) {
        if (row == 0) return @"基本レート (baseRateHz)";
        if (row == 1) return @"レート上限 (maxRateHz)";
        if (row == 2) return @"レート許容差 (rateTolerance)";
    }
    return @"";
}

- (UISlider *)sliderForSection:(NSInteger)section row:(NSInteger)row {
    UISlider *sl = [[UISlider alloc] initWithFrame:CGRectMake(0, 0, 150, 32)];
    sl.continuous = NO;
    sl.tag = section * 100 + row;
    if (section == 1) {
        switch (row) {
            case 0: sl.minimumValue = 44; sl.maximumValue = 240; sl.value = (float)TSPrefDouble(@"buttonSizePt", 72); break;
            case 2: sl.minimumValue = 0.15f; sl.maximumValue = 1.0f; sl.value = (float)TSPrefDouble(@"opacity", 0.65); break;
            case 3: sl.minimumValue = 50; sl.maximumValue = 2000; sl.value = (float)TSPrefDouble(@"longPressDelayMs", 250); break;
            case 4: sl.minimumValue = 2; sl.maximumValue = 100; sl.value = (float)TSPrefDouble(@"tapHoldMs", 15); break;
            case 5: sl.minimumValue = 0; sl.maximumValue = 10; sl.value = (float)TSPrefDouble(@"jitterMs", 1); break;
            case 6: sl.minimumValue = 4; sl.maximumValue = 50; sl.value = (float)TSPrefDouble(@"dragThresholdPt", 12); break;
            case 7: sl.minimumValue = 0; sl.maximumValue = 60000; sl.value = (float)TSPrefDouble(@"maxHoldMs", 0); break;
        }
    } else if (section == 2 && row == 2) {
        sl.minimumValue = 0; sl.maximumValue = 50; sl.value = (float)TSPrefDouble(@"rateTolerance", 20);
    }
    [sl addTarget:self action:@selector(sliderChanged:) forControlEvents:UIControlEventValueChanged];
    return sl;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellID = @"TapSpamCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellID];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellID];
    cell.accessoryView = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
    cell.selectionStyle = UITableViewCellSelectionStyleDefault;
    cell.imageView.image = nil;
    NSInteger s = indexPath.section, r = indexPath.row;
    if (s == 3) {
        cell.textLabel.text = @"長押し連打ボタン（TapSpam）";
        cell.detailTextLabel.text = @"ボタンを長押ししている間だけ、ボタンの範囲内のランダムな座標を連打します。押下中はボタンが新規タッチを通すので、射撃ボタンの上に置いて長押しすると下のゲームが連打されます。短押しは何もせず、ドラッグでボタンを移動、指を離すと即停止し、未 up の合成タッチは必ず cancel/up されます。位置・サイズ・形・基本レート・上限・許容差・tapHoldMs などは保存され、MCP tapspam からも変更できます。";
        cell.detailTextLabel.numberOfLines = 0;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        return cell;
    }
    cell.detailTextLabel.numberOfLines = 1;
    cell.textLabel.text = TSTitleForRow(s, r);
    cell.detailTextLabel.text = TSValueTextForRow(s, r, self);
    if (s == 0 && r == 0) {
        UISwitch *sw = [[UISwitch alloc] initWithFrame:CGRectZero];
        sw.on = TSPrefBool(@"enabled", NO);
        [sw addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == 1 && (r == 0 || r == 2 || r == 3 || r == 4 || r == 5 || r == 6 || r == 7)) {
        cell.accessoryView = [self sliderForSection:s row:r];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == 2 && r == 2) {
        cell.accessoryView = [self sliderForSection:s row:r];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == 0 && r == 2) {
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else {
        cell.accessoryType = (s == 1 && r == 1) || (s == 2 && (r == 0 || r == 1)) ? UITableViewCellAccessoryDisclosureIndicator : UITableViewCellAccessoryNone;
        if (s == 0 && r == 1) cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    return cell;
}

- (void)switchChanged:(UISwitch *)sender {
    prefs_set(kTSPrefTweak, @"enabled", @(sender.on));
}

- (void)sliderChanged:(UISlider *)sender {
    NSInteger s = sender.tag / 100, r = sender.tag % 100;
    NSString *key = nil; double value = sender.value;
    if (s == 1) {
        switch (r) {
            case 0: key = @"buttonSizePt"; value = roundf(sender.value / 4.0f) * 4.0f; sender.value = (float)value; break;
            case 2: key = @"opacity"; value = roundf(sender.value * 20.0f) / 20.0f; sender.value = (float)value; break;
            case 3: key = @"longPressDelayMs"; value = roundf(sender.value / 10.0f) * 10.0f; sender.value = (float)value; break;
            case 4: key = @"tapHoldMs"; value = roundf(sender.value); sender.value = (float)value; break;
            case 5: key = @"jitterMs"; value = roundf(sender.value * 2.0f) / 2.0f; sender.value = (float)value; break;
            case 6: key = @"dragThresholdPt"; value = roundf(sender.value); sender.value = (float)value; break;
            case 7: key = @"maxHoldMs"; value = roundf(sender.value / 500.0f) * 500.0f; sender.value = (float)value; break;
        }
    } else if (s == 2 && r == 2) {
        key = @"rateTolerance"; value = roundf(sender.value / 5.0f) * 5.0f; sender.value = (float)value;
    }
    if (!key) return;
    prefs_set(kTSPrefTweak, key, @(value));
    [self.tableView reloadData];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSInteger s = indexPath.section, r = indexPath.row;
    if (s == 0 && r == 1) {
        prefs_set(kTSPrefTweak, @"x", nil);
        prefs_set(kTSPrefTweak, @"y", nil);
        [self.tableView reloadData];
        return;
    }
    if (s == 1 && r == 1) {
        NSArray<NSString *> *opts = self.shapes;
        NSString *cur = TSPrefString(@"shape", @"circle");
        NSUInteger idx = [opts indexOfObject:cur];
        NSString *next = opts[(idx == NSNotFound ? 0 : idx + 1) % opts.count];
        prefs_set(kTSPrefTweak, @"shape", next);
        [self.tableView reloadData];
        return;
    }
    if (s == 2 && (r == 0 || r == 1)) {
        NSArray<NSString *> *opts = TSChoicesForRow(r, self);
        NSString *key = r == 0 ? @"baseRateHz" : @"maxRateHz";
        NSString *cur = TSPrefString(key, r == 0 ? @"15" : @"25");
        double curVal = [cur doubleValue];
        NSUInteger best = 0; double bestDiff = 1e9;
        for (NSUInteger i = 0; i < opts.count; i++) {
            double d = fabs([opts[i] doubleValue] - curVal);
            if (d < bestDiff) { bestDiff = d; best = i; }
        }
        NSString *next = opts[(best + 1) % opts.count];
        prefs_set(kTSPrefTweak, key, next);
        [self.tableView reloadData];
        return;
    }
}

@end
