// TapSpamUI.m - Tweaks page for the TapSpam ("長押し連打ボタン") floating auto-tap button.
//
// Pushed from the Tweaks tab for the compiled tweak "TapSpam" (PrefsUI.m). All settings live in
// pref.TapSpam.* (Prefs.m schema) and are edited directly with prefs_set(); the compiled tweak listens to
// rl_pref_changed("TapSpam") and applies them (including showing/hiding the button and aborting any active
// hold safely). Sliders edit size/opacity/delay/hold/jitter/tolerance/drag threshold/max hold; choice rows
// cycle through circle/rounded/square, baseRateHz and maxRateHz on tap; "おすすめ設定" applies a coherent
// preset (標準/強め/控えめ); "位置をリセット" clears x/y. Labels are Japanese with units; value ranges match
// the C core (longPressDelayMs 50..3000, tapHoldMs 1..200).
#import "TapSpamUI.h"
#import "Prefs.h"
#import <math.h>

static NSString *const kTSPrefTweak = @"TapSpam";

enum { TSSectionButton = 0, TSSectionPresets = 1, TSSectionShape = 2, TSSectionRate = 3, TSSectionAbout = 4, TSSectionCount = 5 };
enum { TSPresetStandard = 0, TSPresetStrong = 1, TSPresetGentle = 2 };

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

static NSString *TSShapeLabel(NSString *shape) {
    if ([shape isEqualToString:@"rounded"]) return @"角丸（rounded）";
    if ([shape isEqualToString:@"square"]) return @"四角（square）";
    return @"丸（circle）";
}

// Preset values. Only tuning keys are touched: enabled and the button position are kept.
static NSDictionary<NSString *, id> *TSPresetValues(NSInteger preset) {
    if (preset == TSPresetStrong) {
        return @{ @"buttonSizePt": @84, @"opacity": @0.75, @"longPressDelayMs": @180, @"baseRateHz": @"20", @"maxRateHz": @"30",
                  @"rateTolerance": @25, @"tapHoldMs": @12, @"jitterMs": @1, @"dragThresholdPt": @12, @"maxHoldMs": @0 };
    }
    if (preset == TSPresetGentle) {
        return @{ @"buttonSizePt": @64, @"opacity": @0.55, @"longPressDelayMs": @350, @"baseRateHz": @"8", @"maxRateHz": @"12",
                  @"rateTolerance": @15, @"tapHoldMs": @15, @"jitterMs": @1, @"dragThresholdPt": @14, @"maxHoldMs": @0 };
    }
    return @{ @"buttonSizePt": @72, @"shape": @"circle", @"opacity": @0.65, @"longPressDelayMs": @250, @"baseRateHz": @"15", @"maxRateHz": @"25",
              @"rateTolerance": @20, @"tapHoldMs": @15, @"jitterMs": @1, @"dragThresholdPt": @12, @"maxHoldMs": @0 };
}

static BOOL TSPresetMatches(NSInteger preset) {
    NSDictionary<NSString *, id> *values = TSPresetValues(preset);
    for (NSString *key in values) {
        id want = values[key];
        if ([key isEqualToString:@"shape"]) {
            if (![TSPrefString(key, @"circle") isEqualToString:(NSString *)want]) return NO;
            continue;
        }
        if ([want isKindOfClass:NSString.class]) {
            NSString *ws = (NSString *)want;
            if ([TSPrefString(key, ws) doubleValue] != [ws doubleValue]) return NO;
        } else {
            double wd = [want doubleValue];
            if (fabs(TSPrefDouble(key, wd) - wd) > 0.001) return NO;
        }
    }
    return YES;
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

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return TSSectionCount; }

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == TSSectionButton) return 3;                 // enabled, position reset, position info
    if (section == TSSectionPresets) return 3;                // 標準 / 強め / 控えめ
    if (section == TSSectionShape) return 8;                  // size, shape, opacity, delay, hold, jitter, drag, maxHold
    if (section == TSSectionRate) return 3;                   // baseRate, maxRate, tolerance
    return 1;                                                 // note
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    switch (section) {
        case TSSectionButton: return @"ボタン";
        case TSSectionPresets: return @"おすすめ設定";
        case TSSectionShape: return @"ボタンの形・長押し";
        case TSSectionRate: return @"連打レート";
        default: return @"説明";
    }
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    if (section == TSSectionButton) {
        return @"「連打ボタンを表示」を ON にすると Inject 後に画面へ表示されます。長押し中は下のゲームへタップを通すため、ボタンは一時的に画面外へ退避して見えなくなります（指を離すと元の位置に戻ります）。短押しは何もせず、ドラッグで移動できます。";
    }
    if (section == TSSectionPresets) {
        return @"押すと下の設定（サイズ・長押し時間・レート・許容差など）をまとめて変更します。表示スイッチとボタン位置は変わりません。適用後も個別に調整できます。";
    }
    if (section == TSSectionShape) {
        return @"タップ押下時間が長いと、その分だけ実効レートが下がることがあります（既定の 15ms なら通常は影響しません）。連打の最大継続時間 0 は無制限ですが、安全上限として 60 秒で自動停止します。";
    }
    if (section == TSSectionRate) {
        double base = [TSPrefString(@"baseRateHz", @"15") doubleValue];
        double max = [TSPrefString(@"maxRateHz", @"25") doubleValue];
        double tol = TSPrefDouble(@"rateTolerance", 20);
        double cap = fmax(max, base);              // the tweak clamps maxRateHz >= baseRateHz
        double lo = base * (1.0 - tol / 100.0);
        double hi = fmax(lo, fmin(base * (1.0 + tol / 100.0), cap));
        return [NSString stringWithFormat:@"現在の実効レート: %.1f〜%.1f Hz（上限 %.0f Hz）。各タップの間隔はこの範囲でランダムに選ばれ、上限を超えません（許容差 0%% は固定間隔）。", lo, hi, cap];
    }
    return nil;
}

static NSArray<NSString *> *TSChoicesForRow(NSInteger row, TapSpamPrefsViewController *me) {
    if (row == 0) return me.baseChoices;
    if (row == 1) return me.maxChoices;
    return nil;
}

static NSString *TSPresetTitle(NSInteger preset) {
    if (preset == TSPresetStrong) return @"強め（連打を速く）";
    if (preset == TSPresetGentle) return @"控えめ（やさしく）";
    return @"標準（おすすめ）";
}

static NSString *TSPresetDetail(NSInteger preset) {
    if (preset == TSPresetStrong) return @"サイズ 84pt・長押し 180ms・基本 20Hz / 上限 30Hz・許容差 25%・押下 12ms";
    if (preset == TSPresetGentle) return @"サイズ 64pt・長押し 350ms・基本 8Hz / 上限 12Hz・許容差 15%・押下 15ms";
    return @"サイズ 72pt・長押し 250ms・基本 15Hz / 上限 25Hz・許容差 20%・押下 15ms";
}

static NSString *TSValueTextForRow(NSInteger section, NSInteger row, TapSpamPrefsViewController *me) {
    if (section == TSSectionButton) {
        if (row == 1) return @"既定の右下へ戻す";
        if (row == 2) {
            id x = TSPrefGet(@"x"), y = TSPrefGet(@"y");
            if ((x == nil || ([x isKindOfClass:NSString.class] && ![(NSString *)x length])) &&
                (y == nil || ([y isKindOfClass:NSString.class] && ![(NSString *)y length]))) return @"自動（右下）";
            return [NSString stringWithFormat:@"自然座標 (%.0f, %.0f) pt", TSPrefDouble(@"x", 0), TSPrefDouble(@"y", 0)];
        }
        return @"";
    }
    if (section == TSSectionPresets) {
        return TSPresetMatches(row) ? @"適用中" : TSPresetDetail(row);
    }
    if (section == TSSectionShape) {
        switch (row) {
            case 0: return [NSString stringWithFormat:@"%.0f pt（44〜240）", TSPrefDouble(@"buttonSizePt", 72)];
            case 1: return [NSString stringWithFormat:@"%@（タップで切替）", TSShapeLabel(TSPrefString(@"shape", @"circle"))];
            case 2: return [NSString stringWithFormat:@"%.2f（0.15〜1.0）", TSPrefDouble(@"opacity", 0.65)];
            case 3: return [NSString stringWithFormat:@"%.0f ms（50〜3000）", TSPrefDouble(@"longPressDelayMs", 250)];
            case 4: return [NSString stringWithFormat:@"%.0f ms（1〜200）", TSPrefDouble(@"tapHoldMs", 15)];
            case 5: return [NSString stringWithFormat:@"±%.1f ms（0〜10）", TSPrefDouble(@"jitterMs", 1)];
            case 6: return [NSString stringWithFormat:@"%.0f pt（4〜50）", TSPrefDouble(@"dragThresholdPt", 12)];
            case 7: {
                double v = TSPrefDouble(@"maxHoldMs", 0);
                return v <= 0 ? @"0 ms = 無制限（安全上限 60 秒）" : [NSString stringWithFormat:@"%.0f ms（安全上限 60 秒）", v];
            }
        }
        return @"";
    }
    if (section == TSSectionRate) {
        if (row == 0) return [NSString stringWithFormat:@"%@ Hz（タップで切替）", TSPrefString(@"baseRateHz", @"15")];
        if (row == 1) return [NSString stringWithFormat:@"%@ Hz（タップで切替）", TSPrefString(@"maxRateHz", @"25")];
        if (row == 2) return [NSString stringWithFormat:@"%.0f %%（0〜50）", TSPrefDouble(@"rateTolerance", 20)];
    }
    return @"";
}

static NSString *TSTitleForRow(NSInteger section, NSInteger row) {
    if (section == TSSectionButton) {
        if (row == 0) return @"連打ボタンを表示";
        if (row == 1) return @"ボタン位置";
        if (row == 2) return @"現在の位置";
    }
    if (section == TSSectionPresets) return TSPresetTitle(row);
    if (section == TSSectionShape) {
        switch (row) {
            case 0: return @"ボタンのサイズ";
            case 1: return @"ボタンの形";
            case 2: return @"不透明度";
            case 3: return @"長押し開始まで";
            case 4: return @"タップ押下時間";
            case 5: return @"微小ジッター";
            case 6: return @"ドラッグ判定距離";
            case 7: return @"連打の最大継続時間";
        }
    }
    if (section == TSSectionRate) {
        if (row == 0) return @"基本レート";
        if (row == 1) return @"レート上限";
        if (row == 2) return @"レート許容差";
    }
    return @"";
}

- (UISlider *)sliderForSection:(NSInteger)section row:(NSInteger)row {
    UISlider *sl = [[UISlider alloc] initWithFrame:CGRectMake(0, 0, 150, 32)];
    sl.continuous = NO;
    sl.tag = section * 100 + row;
    if (section == TSSectionShape) {
        switch (row) {
            case 0: sl.minimumValue = 44; sl.maximumValue = 240; sl.value = (float)TSPrefDouble(@"buttonSizePt", 72); break;
            case 2: sl.minimumValue = 0.15f; sl.maximumValue = 1.0f; sl.value = (float)TSPrefDouble(@"opacity", 0.65); break;
            case 3: sl.minimumValue = 50; sl.maximumValue = 3000; sl.value = (float)TSPrefDouble(@"longPressDelayMs", 250); break;
            case 4: sl.minimumValue = 1; sl.maximumValue = 200; sl.value = (float)TSPrefDouble(@"tapHoldMs", 15); break;
            case 5: sl.minimumValue = 0; sl.maximumValue = 10; sl.value = (float)TSPrefDouble(@"jitterMs", 1); break;
            case 6: sl.minimumValue = 4; sl.maximumValue = 50; sl.value = (float)TSPrefDouble(@"dragThresholdPt", 12); break;
            case 7: sl.minimumValue = 0; sl.maximumValue = 60000; sl.value = (float)TSPrefDouble(@"maxHoldMs", 0); break;
        }
    } else if (section == TSSectionRate && row == 2) {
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
    cell.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    NSInteger s = indexPath.section, r = indexPath.row;
    if (s == TSSectionAbout) {
        cell.textLabel.text = @"長押し連打ボタン（TapSpam）";
        cell.detailTextLabel.text = @"ボタンを長押ししている間だけ、ボタンの範囲内のランダムな座標を連打します。押下中はボタンが新規タッチを通すので、射撃ボタンの上に置いて長押しすると下のゲームが連打されます。短押しは何もせず、ドラッグでボタンを移動、指を離すと即停止し、未 up の合成タッチは必ず cancel/up されます。位置・サイズ・形・基本レート・上限・許容差・タップ押下時間などは保存され、MCP tapspam からも変更できます。";
        cell.detailTextLabel.numberOfLines = 0;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        return cell;
    }
    cell.detailTextLabel.numberOfLines = (s == TSSectionPresets) ? 0 : 1;
    cell.textLabel.text = TSTitleForRow(s, r);
    cell.detailTextLabel.text = TSValueTextForRow(s, r, self);
    if (s == TSSectionButton && r == 0) {
        UISwitch *sw = [[UISwitch alloc] initWithFrame:CGRectZero];
        sw.on = TSPrefBool(@"enabled", NO);
        [sw addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == TSSectionShape && (r == 0 || r == 2 || r == 3 || r == 4 || r == 5 || r == 6 || r == 7)) {
        cell.accessoryView = [self sliderForSection:s row:r];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == TSSectionRate && r == 2) {
        cell.accessoryView = [self sliderForSection:s row:r];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == TSSectionButton && r == 2) {
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    } else if (s == TSSectionPresets) {
        cell.accessoryType = TSPresetMatches(r) ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone;
        if (TSPresetMatches(r)) cell.detailTextLabel.textColor = tableView.tintColor;
    } else {
        cell.accessoryType = (s == TSSectionShape && r == 1) || (s == TSSectionRate && (r == 0 || r == 1)) ? UITableViewCellAccessoryDisclosureIndicator : UITableViewCellAccessoryNone;
        if (s == TSSectionButton && r == 1) cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    return cell;
}

- (void)switchChanged:(UISwitch *)sender {
    prefs_set(kTSPrefTweak, @"enabled", @(sender.on));
}

- (void)sliderChanged:(UISlider *)sender {
    NSInteger s = sender.tag / 100, r = sender.tag % 100;
    NSString *key = nil; double value = sender.value;
    if (s == TSSectionShape) {
        switch (r) {
            case 0: key = @"buttonSizePt"; value = roundf(sender.value / 4.0f) * 4.0f; sender.value = (float)value; break;
            case 2: key = @"opacity"; value = roundf(sender.value * 20.0f) / 20.0f; sender.value = (float)value; break;
            case 3: key = @"longPressDelayMs"; value = roundf(sender.value / 10.0f) * 10.0f; sender.value = (float)value; break;
            case 4: key = @"tapHoldMs"; value = roundf(sender.value); sender.value = (float)value; break;
            case 5: key = @"jitterMs"; value = roundf(sender.value * 2.0f) / 2.0f; sender.value = (float)value; break;
            case 6: key = @"dragThresholdPt"; value = roundf(sender.value); sender.value = (float)value; break;
            case 7: key = @"maxHoldMs"; value = roundf(sender.value / 500.0f) * 500.0f; sender.value = (float)value; break;
        }
    } else if (s == TSSectionRate && r == 2) {
        key = @"rateTolerance"; value = roundf(sender.value / 5.0f) * 5.0f; sender.value = (float)value;
    }
    if (!key) return;
    prefs_set(kTSPrefTweak, key, @(value));
    [self.tableView reloadData];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSInteger s = indexPath.section, r = indexPath.row;
    if (s == TSSectionPresets) {
        NSDictionary<NSString *, id> *values = TSPresetValues(r);
        for (NSString *key in values) prefs_set(kTSPrefTweak, key, values[key]);
        [tableView reloadData];
        return;
    }
    if (s == TSSectionButton && r == 1) {
        prefs_set(kTSPrefTweak, @"x", nil);
        prefs_set(kTSPrefTweak, @"y", nil);
        [tableView reloadData];
        return;
    }
    if (s == TSSectionShape && r == 1) {
        NSArray<NSString *> *opts = self.shapes;
        NSString *cur = TSPrefString(@"shape", @"circle");
        NSUInteger idx = [opts indexOfObject:cur];
        NSString *next = opts[(idx == NSNotFound ? 0 : idx + 1) % opts.count];
        prefs_set(kTSPrefTweak, @"shape", next);
        [tableView reloadData];
        return;
    }
    if (s == TSSectionRate && (r == 0 || r == 1)) {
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
        [tableView reloadData];
        return;
    }
}

@end
