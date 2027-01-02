//  PrefsUI.m - the "Tweaks" tab: every tweak compiled into the app with its switch, and a page of settings for the
//  tweaks that have some (Prefs.m).
#import "Prefs.h"
#import "Bridge.h"
#import "Sources.h"
#import "Script.h"
#import "AppInject.h"
#import "Resident.h"
#import "TouchGuardUI.h"
#import "TapSpamUI.h"

// ---------------- one tweak's settings ----------------
@interface TweakPrefsViewController () <UITextFieldDelegate>
@property (nonatomic, copy) NSString *tweak;
@property (nonatomic, strong) id defaultsObserver;
@property (nonatomic, strong) NSTimer *externalReloadTimer;
@property (nonatomic) BOOL dirty;
@end

// A control the user is holding (slider / switch) or a text field being edited: leave the page alone until it ends.
static BOOL tg_control_active(UIView *v) {
    if (!v) return NO;
    if ([v isKindOfClass:UIControl.class] && ((UIControl *)v).isTracking) return YES;
    if ([v isKindOfClass:UITextField.class] && ((UITextField *)v).isFirstResponder) return YES;
    for (UIView *s in v.subviews) if (tg_control_active(s)) return YES;
    return NO;
}

// A NOTE row with a 【...】 heading starts a real table section (KnivesESP / TouchGuard JS schema). Older tweaks
// with one explanatory NOTE at the end keep it as the section footer. Long explanations show only their first
// sentence until the user opens "詳しい説明を見る", so a page never turns into one wall of text.
static NSString *pref_note_heading(NSString *title) {
    if (![title isKindOfClass:NSString.class] || title.length < 3) return nil;
    if (![title hasPrefix:@"【"]) return nil;
    NSRange close = [title rangeOfString:@"】"];
    if (close.location == NSNotFound || close.location < 2) return nil;
    return [title substringWithRange:NSMakeRange(1, close.location - 1)];
}
static NSString *pref_note_summary(NSString *body) {
    NSString *s = [body stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!s.length) return @"";
    NSRange dot = [s rangeOfString:@"。"];
    if (dot.location != NSNotFound && dot.location + dot.length <= 110) s = [s substringToIndex:dot.location + dot.length];
    if (s.length > 100) s = [[s substringToIndex:99] stringByAppendingString:@"…"];
    return s;
}

@implementation TweakPrefsViewController {
    NSArray<NSDictionary *> *_rows;
    NSArray<NSDictionary *> *_sections;
    NSMutableSet<NSNumber *> *_expanded;
}
- (instancetype)initWithTweak:(NSString *)tweak {
    if ((self = [super initWithStyle:UITableViewStyleInsetGrouped])) {
        _tweak = [tweak copy]; _rows = prefs_schema(tweak) ?: @[];
        _expanded = [NSMutableSet set];
        self.title = tweak;
        [self buildSections];
    }
    return self;
}
- (void)buildSections {
    NSMutableArray<NSMutableDictionary *> *all = [NSMutableArray array];
    NSMutableDictionary *cur = nil;
    for (NSDictionary *r in _rows) {
        if ([r[@"kind"] integerValue] == PrefNote) {
            NSString *title = [r[@"title"] isKindOfClass:NSString.class] ? r[@"title"] : @"";
            NSString *heading = pref_note_heading(title);
            if (heading) {
                NSRange close = [title rangeOfString:@"】"];
                NSString *body = [[title substringFromIndex:close.location + close.length] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
                cur = [@{ @"header": heading, @"note": body ?: @"", @"rows": [NSMutableArray array] } mutableCopy];
                [all addObject:cur];
            } else if (cur) {
                NSString *prev = [cur[@"note"] isKindOfClass:NSString.class] ? cur[@"note"] : @"";
                cur[@"note"] = prev.length ? [prev stringByAppendingFormat:@"\n\n%@", title] : title;
            } else {
                cur = [@{ @"header": @"", @"note": title, @"rows": [NSMutableArray array] } mutableCopy];
                [all addObject:cur];
            }
        } else {
            if (!cur) {
                cur = [@{ @"header": @"", @"note": @"", @"rows": [NSMutableArray array] } mutableCopy];
                [all addObject:cur];
            }
            [cur[@"rows"] addObject:r];
        }
    }
    // A trailing NOTE without settings (the classic single-footer schema) joins the previous section as footer
    // text. A heading-only NOTE (e.g. an overview at the top of a JS package) stays as its own short section.
    NSMutableArray<NSDictionary *> *out = [NSMutableArray array];
    for (NSMutableDictionary *s in all) {
        if (![s[@"rows"] count]) {
            NSString *header = [s[@"header"] isKindOfClass:NSString.class] ? s[@"header"] : @"";
            if (!header.length && out.count) {
                NSMutableDictionary *prev = [out.lastObject mutableCopy];
                NSString *note = s[@"note"] ?: @"";
                if (note.length) {
                    NSString *pn = [prev[@"note"] isKindOfClass:NSString.class] ? prev[@"note"] : @"";
                    prev[@"note"] = pn.length ? [pn stringByAppendingFormat:@"\n\n%@", note] : note;
                }
                [out replaceObjectAtIndex:out.count - 1 withObject:[prev copy]];
                continue;
            }
            if (!header.length && ![(NSString *)s[@"note"] length]) continue;
        }
        [out addObject:[s copy]];
    }
    _sections = out;
}
- (NSString *)noteForSection:(NSDictionary *)sec {
    return [sec[@"note"] isKindOfClass:NSString.class] ? sec[@"note"] : @"";
}
- (BOOL)noteIsCollapsible:(NSDictionary *)sec {
    NSString *note = [self noteForSection:sec];
    if (note.length <= 110) return NO;
    NSString *summary = pref_note_summary(note);
    return summary.length + 12 < note.length;
}
- (NSArray<NSDictionary *> *)rowsInSection:(NSInteger)s {
    NSDictionary *sec = _sections[s];
    NSMutableArray<NSDictionary *> *rows = [NSMutableArray arrayWithArray:sec[@"rows"]];
    if ([self noteIsCollapsible:sec]) {
        BOOL open = [_expanded containsObject:@(s)];
        [rows addObject:@{ @"kind": @(-1), @"section": @(s), @"title": open ? @"説明を閉じる" : @"詳しい説明を見る" }];
    }
    return rows;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:T(@"Defaults") style:UIBarButtonItemStylePlain target:self action:@selector(defaults)];
}
- (void)defaults {
    [self.view endEditing:YES]; UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Reset all settings of this tweak?") message:nil preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Reset") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *x) { prefs_reset(self->_tweak); [self.tableView reloadData]; }]];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.dirty = NO;
    if (!self.defaultsObserver) {
        __weak typeof(self) me = self;
        self.defaultsObserver = [NSNotificationCenter.defaultCenter addObserverForName:NSUserDefaultsDidChangeNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
            TweakPrefsViewController *s = me; if (s) s.dirty = YES;         // (a script changed a setting, e.g. TouchGuard JS status/circles)
        }];
    }
    if (!self.externalReloadTimer) {
        __weak typeof(self) me = self;
        self.externalReloadTimer = [NSTimer scheduledTimerWithTimeInterval:0.35 repeats:YES block:^(NSTimer *t) {
            TweakPrefsViewController *s = me;
            if (!s || !s.isViewLoaded || s.view.window == nil || !s.dirty) return;
            if (tg_control_active(s.view)) return;                            // do not reload under the user's finger
            s.dirty = NO;
            [s.tableView reloadData];
        }];
    }
}
- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (self.defaultsObserver) { [NSNotificationCenter.defaultCenter removeObserver:self.defaultsObserver]; self.defaultsObserver = nil; }
    [self.externalReloadTimer invalidate]; self.externalReloadTimer = nil;
}
- (void)dealloc {
    if (_defaultsObserver) [NSNotificationCenter.defaultCenter removeObserver:_defaultsObserver];
    [_externalReloadTimer invalidate];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return (NSInteger)_sections.count; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return (NSInteger)[self rowsInSection:s].count; }
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s {
    if (s < 0 || s >= (NSInteger)_sections.count) return nil;
    NSDictionary *sec = _sections[(NSUInteger)s];
    id headerValue = sec[@"header"];
    if (![headerValue isKindOfClass:NSString.class] || ![(NSString *)headerValue length]) return nil;
    return T((NSString *)headerValue);
}
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (s >= (NSInteger)_sections.count) return nil;
    NSDictionary *sec = _sections[s];
    NSString *note = [self noteForSection:sec];
    if (!note.length) return nil;
    if ([self noteIsCollapsible:sec] && ![_expanded containsObject:@(s)]) {
        return [pref_note_summary(note) stringByAppendingString:@"…"];
    }
    return note;
}
static NSString *number_text(double v, double step) {       // as many decimals as the step has
    int n = 0; for (double s = step; n < 3 && fabs(s - round(s)) > 1e-6; s *= 10) n++;
    return [NSString stringWithFormat:@"%.*f", n, v];
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSDictionary *r = [self rowsInSection:ip.section][ip.row]; PrefKind kind = [r[@"kind"] integerValue];
    if (kind == (PrefKind)-1) {
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
        cell.textLabel.text = r[@"title"]; cell.textLabel.textColor = tv.tintColor;
        cell.selectionStyle = UITableViewCellSelectionStyleDefault;
        return cell;
    }
    NSString *key = r[@"key"]; id value = prefs_get(_tweak, key);
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.selectionStyle = UITableViewCellSelectionStyleNone; cell.textLabel.text = T(r[@"title"]); cell.textLabel.numberOfLines = 0;
    __weak typeof(self) me = self; NSString *tweak = _tweak;
    if (kind == PrefSwitch) {
        UISwitch *sw = [UISwitch new]; sw.on = [value boolValue];
        [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { prefs_set(tweak, key, @(((UISwitch *)a.sender).on)); }] forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
    } else if (kind == PrefSlider) {
        // title and value on the first line, the slider under them
        double lo = [r[@"min"] doubleValue], hi = [r[@"max"] doubleValue], step = [r[@"step"] doubleValue] ?: 1;
        cell.textLabel.text = nil;
        UILabel *title = [UILabel new], *shown = [UILabel new]; UISlider *slider = [UISlider new];
        title.text = T(r[@"title"]); title.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody]; title.numberOfLines = 0;
        shown.text = number_text([value doubleValue], step); shown.textColor = UIColor.secondaryLabelColor; shown.font = [UIFont monospacedDigitSystemFontOfSize:17 weight:UIFontWeightRegular];
        [shown setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        slider.minimumValue = lo; slider.maximumValue = hi; slider.value = [value doubleValue];
        [slider addAction:[UIAction actionWithHandler:^(UIAction *a) { UISlider *s = a.sender; double v = round(s.value / step) * step; v = MIN(hi, MAX(lo, v));
            if (fabs(v - [prefs_get(tweak, key) doubleValue]) < 1e-6) return;
            shown.text = number_text(v, step); prefs_set(tweak, key, @(v)); }] forControlEvents:UIControlEventValueChanged];
        [slider addAction:[UIAction actionWithHandler:^(UIAction *a) { UISlider *s = a.sender; [s setValue:[prefs_get(tweak, key) doubleValue] animated:YES]; }] forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside];
        UIStackView *top = [[UIStackView alloc] initWithArrangedSubviews:@[title, shown]]; top.spacing = 8;
        UIStackView *all = [[UIStackView alloc] initWithArrangedSubviews:@[top, slider]]; all.axis = UILayoutConstraintAxisVertical; all.spacing = 6; all.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:all]; UILayoutGuide *g = cell.contentView.layoutMarginsGuide;
        [NSLayoutConstraint activateConstraints:@[[all.topAnchor constraintEqualToAnchor:g.topAnchor constant:2], [all.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-2],
            [all.leadingAnchor constraintEqualToAnchor:g.leadingAnchor], [all.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
    } else if (kind == PrefText) {
        NSString *text = [value description] ?: @"";
        BOOL multiline = text.length > 48 || [text rangeOfCharacterFromSet:NSCharacterSet.newlineCharacterSet].location != NSNotFound;
        if (multiline) {        // script-written status/log text (e.g. TouchGuard JS): read-only multi-line label, never an editable field
            cell.textLabel.text = nil; cell.selectionStyle = UITableViewCellSelectionStyleNone;
            UILabel *label = [UILabel new]; label.numberOfLines = 0;
            label.font = [UIFont monospacedSystemFontOfSize:11 weight:UIFontWeightRegular];
            label.textColor = UIColor.secondaryLabelColor;
            label.text = text.length ? text : @"（空）";
            label.translatesAutoresizingMaskIntoConstraints = NO;
            [cell.contentView addSubview:label]; UILayoutGuide *g = cell.contentView.layoutMarginsGuide;
            [NSLayoutConstraint activateConstraints:@[[label.topAnchor constraintEqualToAnchor:g.topAnchor constant:4], [label.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-4],
                [label.leadingAnchor constraintEqualToAnchor:g.leadingAnchor], [label.trailingAnchor constraintEqualToAnchor:g.trailingAnchor]]];
            return cell;
        }
        UITextField *field = [[UITextField alloc] initWithFrame:CGRectMake(0, 0, 190, 34)]; field.text = [value description]; field.placeholder = [r[@"default"] description];
        field.textAlignment = NSTextAlignmentRight; field.autocorrectionType = UITextAutocorrectionTypeNo; field.autocapitalizationType = UITextAutocapitalizationTypeNone; field.spellCheckingType = UITextSpellCheckingTypeNo;
        field.returnKeyType = UIReturnKeyDone; field.clearButtonMode = UITextFieldViewModeWhileEditing; field.delegate = self; field.textColor = UIColor.secondaryLabelColor;
        [field addAction:[UIAction actionWithHandler:^(UIAction *a) { UITextField *f = a.sender; prefs_set(tweak, key, f.text.length ? f.text : nil); if (!f.text.length) f.text = [prefs_get(tweak, key) description]; }] forControlEvents:UIControlEventEditingDidEnd];
        cell.accessoryView = field;
    } else if (kind == PrefChoice) {
        // a pop-up button: the options as a menu, the chosen one as its title
        NSMutableArray *items = [NSMutableArray array]; NSString *now = [value description];
        UIButtonConfiguration *conf = [UIButtonConfiguration plainButtonConfiguration]; conf.contentInsets = NSDirectionalEdgeInsetsMake(6, 6, 6, 0);
        UIButton *button = [UIButton buttonWithConfiguration:conf primaryAction:nil];
        for (NSString *option in r[@"options"]) { UIAction *a = [UIAction actionWithTitle:T(option) image:nil identifier:nil handler:^(UIAction *act) { prefs_set(tweak, key, option); [me.tableView reloadData]; }];
            a.state = [option isEqualToString:now] ? UIMenuElementStateOn : UIMenuElementStateOff; [items addObject:a]; }
        button.menu = [UIMenu menuWithChildren:items]; button.showsMenuAsPrimaryAction = YES; button.changesSelectionAsPrimaryAction = YES;
        [button sizeToFit]; CGRect f = button.frame; f.size.width = MIN(MAX(f.size.width, 60), 220); f.size.height = 36; button.frame = f;
        cell.accessoryView = button;
    }
    return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES];
    NSDictionary *r = [self rowsInSection:ip.section][ip.row];
    if ([r[@"kind"] integerValue] != (PrefKind)-1) return;
    NSNumber *s = r[@"section"];
    if ([_expanded containsObject:s]) [_expanded removeObject:s]; else [_expanded addObject:s];
    [tv reloadSections:[NSIndexSet indexSetWithIndex:ip.section] withRowAnimation:UITableViewRowAnimationAutomatic];
}
- (BOOL)textFieldShouldReturn:(UITextField *)field { [field resignFirstResponder]; return YES; }
@end

// ---------------- the list of tweaks ----------------
// The tweaks that are on, and under them one row that opens the list of those that are off. Both hold the tweaks compiled
// into the app and the ones installed from sources (Sources.m). A tweak of the second kind is known by its package
// identifier; its row shows the package's name and icon.
static NSString *const kShowOff = @"showTweaksThatAreOff";
static UIImage *tweak_icon(UIImage *image) {        // 32 pt; nil: a placeholder, so that all names begin at the same place
    CGRect r = CGRectMake(0, 0, 32, 32);
    return [[[UIGraphicsImageRenderer alloc] initWithSize:r.size] imageWithActions:^(UIGraphicsImageRendererContext *x) {
        [[UIBezierPath bezierPathWithRoundedRect:r cornerRadius:7] addClip]; if (image) { [image drawInRect:r]; return; }
        [UIColor.tertiarySystemFillColor setFill]; UIRectFill(r);
        UIImage *s = [[UIImage systemImageNamed:@"puzzlepiece.extension" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:15]] imageWithTintColor:UIColor.secondaryLabelColor];
        [s drawAtPoint:CGPointMake((32 - s.size.width) / 2, (32 - s.size.height) / 2)]; }];
}
@interface TweaksViewController () <UISearchResultsUpdating>
@end
@implementation TweaksViewController { NSArray<NSString *> *_names, *_on, *_off; NSArray<NSDictionary *> *_installed; NSDictionary<NSString *, NSDictionary *> *_packages; NSString *_query; }
- (instancetype)init { return [super initWithStyle:UITableViewStyleInsetGrouped]; }
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = T(@"Tweaks");
    NSMutableArray *a = [NSMutableArray array]; for (NSString *n in rl_tweak_names()) if (![n isEqualToString:@"selftest"] && rl_tweak_fits(n)) [a addObject:n]; _names = a;
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(reload) name:SourcesChanged object:nil];
    UISearchController *s = search_field(self, nil, self, T(@"Search installed tweaks")); self.tableView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    for (NSString *arg in NSProcessInfo.processInfo.arguments) if ([arg hasPrefix:@"search="]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{ s.active = YES; s.searchBar.text = [arg substringFromIndex:7]; });
}
- (void)updateSearchResultsForSearchController:(UISearchController *)s {
    NSString *q = [s.searchBar.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet]; if ([q isEqual:_query ?: @""]) return; _query = q.length ? q : nil; [self sort]; [self.tableView reloadData]; }
// Turning everything off and on again: to find out whether a tweak causes a problem. What was on is kept until then.
static NSString *const kWereOn = @"tweaksWereOn";
- (NSArray<NSString *> *)shown { return [_names arrayByAddingObjectsFromArray:[_installed valueForKey:@"id"] ?: @[]]; }
- (NSArray<NSString *> *)on { return [[self shown] filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return rl_tweak_on(n); }]]; }
- (NSDictionary *)package:(NSString *)name { return name ? _packages[name] : nil; }
- (NSString *)title:(NSString *)name { return [self package:name][@"name"] ?: name; }
- (void)sort {
    NSArray *all = [[self shown] sortedArrayUsingComparator:^NSComparisonResult(NSString *a, NSString *b) { return [[self title:a] localizedCaseInsensitiveCompare:[self title:b]]; }];
    if (_query) all = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { NSDictionary *p = [self package:n]; return sources_match(p ? sources_words(p) : n, self->_query); }]];
    _on = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return rl_tweak_on(n); }]];
    _off = [all filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(NSString *n, id b) { return !rl_tweak_on(n); }]];
}
- (void)moved {            // a switch was changed: its row goes to the other list
    NSArray *on = _on, *off = _off; [self sort]; if ([on isEqual:_on] && [off isEqual:_off]) return;
    [UIView transitionWithView:self.tableView duration:0.25 options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction animations:^{ [self.tableView reloadData]; } completion:nil];
}
- (BOOL)open { return _query || !_on.count || [NSUserDefaults.standardUserDefaults boolForKey:kShowOff]; }       // (nothing is on: nothing to hide the others for)
- (NSString *)tweakAt:(NSIndexPath *)ip { return !ip.section ? (_on.count ? _on[ip.row] : nil) : ip.row ? _off[ip.row - 1] : nil; }      // nil: the row that opens the list, or "no tweak is on"
- (void)showAllButton {
    BOOL any = [self on].count > 0, back = !any && [NSUserDefaults.standardUserDefaults arrayForKey:kWereOn].count > 0;
    self.navigationItem.rightBarButtonItem = any || back ? [[UIBarButtonItem alloc] initWithTitle:any ? T(@"Turn All Off") : T(@"Turn Back On") style:UIBarButtonItemStylePlain target:self action:any ? @selector(allOff) : @selector(backOn)] : nil;
}
- (void)set:(NSArray<NSString *> *)names on:(BOOL)on {
    NSArray *scripts = [_installed valueForKey:@"id"];
    for (NSString *n in names) { rl_tweak_set(n, on); BOOL script = [scripts containsObject:n]; dispatch_async(rl_tweak_queue(), ^{ if (script) tweak_script_set_active(n, on); else rl_tweak_switched(n, on); }); }
    [self reload];
}
- (void)allOff {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:T(@"Turn off all tweaks?") message:T(@"Built-in tweaks that are already running stay until jinsb is closed. You can turn the same tweaks back on here.") preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Turn All Off") style:UIAlertActionStyleDefault handler:^(UIAlertAction *x) { NSArray *on = [self on]; [NSUserDefaults.standardUserDefaults setObject:on forKey:kWereOn]; [self set:on on:NO]; }]];
    [a addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]]; [self presentViewController:a animated:YES completion:nil];
}
- (void)backOn {
    NSArray *shown = [self shown]; NSMutableArray *names = [NSMutableArray array]; for (NSString *n in [NSUserDefaults.standardUserDefaults arrayForKey:kWereOn]) if ([shown containsObject:n]) [names addObject:n];
    [NSUserDefaults.standardUserDefaults removeObjectForKey:kWereOn]; [self set:names on:YES];
}
- (void)reload {
    NSMutableArray *a = [NSMutableArray array]; for (NSDictionary *p in sources_installed()) if (rl_device_fits(p[@"only"]) && !p[@"app"]) [a addObject:p];       // (tweaks for an app: "Apps" tab)
    _installed = a; _packages = [NSDictionary dictionaryWithObjects:a forKeys:[a valueForKey:@"id"]]; [self sort]; [self.tableView reloadData]; [self showAllButton];
}
- (void)viewWillAppear:(BOOL)animated { [super viewWillAppear:animated]; [self reload]; }
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tv { return _off.count ? 2 : 1; }
- (NSInteger)tableView:(UITableView *)tv numberOfRowsInSection:(NSInteger)s { return s ? ([self open] ? _off.count + 1 : 1) : MAX(1, _on.count); }
- (NSString *)tableView:(UITableView *)tv titleForHeaderInSection:(NSInteger)s { return s ? nil : T(@"On"); }
- (NSString *)tableView:(UITableView *)tv titleForFooterInSection:(NSInteger)s {
    if (s != [self numberOfSectionsInTableView:tv] - 1) return nil;
    return rl_resident_wanted() ? [NSString stringWithFormat:@"%@\n\n%@", T(@"2nd, NetHUD, ClipLog, RealActionButton and Themes stay without this app where that is possible, and then follow their switch at once. For the others a switch chooses what the next Inject starts, and a running one stays until this app ends. Settings apply at once."), T(@"A tweak from a source starts and stops with its switch. Swipe a row to remove it.")]
                                : T(@"Built-in tweaks start with the next Inject and run until jinsb is closed. Tweaks from sources start and stop with their switch. Swipe one of those to remove it.");
}
- (UITableViewCell *)tableView:(UITableView *)tv cellForRowAtIndexPath:(NSIndexPath *)ip {
    NSString *name = [self tweakAt:ip]; if (!name) {
        UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:nil];
        if (!ip.section) { cell.textLabel.text = !_query ? T(@"No tweak is on") : _off.count ? T(@"None of them is on") : T(@"Nothing found."); cell.textLabel.textColor = UIColor.secondaryLabelColor; cell.selectionStyle = UITableViewCellSelectionStyleNone; return cell; }
        BOOL open = [self open]; cell.textLabel.text = T(@"Off"); cell.detailTextLabel.text = @(_off.count).stringValue; if (!_on.count || _query) { cell.selectionStyle = UITableViewCellSelectionStyleNone; return cell; }
        UIImageView *arrow = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:open ? @"chevron.down" : @"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightSemibold]]];
        arrow.tintColor = UIColor.tertiaryLabelColor; cell.accessoryView = arrow; cell.accessibilityTraits |= UIAccessibilityTraitButton; cell.accessibilityValue = [NSString stringWithFormat:@"%lu, %@", (unsigned long)_off.count, open ? T(@"expanded") : T(@"collapsed")]; return cell; }
    NSDictionary *package = [self package:name]; BOOL settings = prefs_schema(name).count > 0;
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    cell.textLabel.text = package ? (package[@"name"] ?: name) : ([name isEqualToString:@"TouchGuard"] ? @"タッチバグ遮断" : ([name isEqualToString:@"TapSpam"] ? @"連打ボタン（TapSpam）" : name));
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@%@", package ? package[@"version"] ?: @"" : T(@"Built in"), settings ? [@" · " stringByAppendingString:T(@"Settings")] : @""]; cell.detailTextLabel.textColor = UIColor.secondaryLabelColor; cell.imageView.image = tweak_icon(nil);
    cell.selectionStyle = settings ? UITableViewCellSelectionStyleDefault : UITableViewCellSelectionStyleNone;
    if (package) { __weak UITableViewCell *weak = cell; sources_icon(package, ^(UIImage *image) { if (image) weak.imageView.image = tweak_icon(image); }); }
    UISwitch *sw = [UISwitch new]; sw.on = rl_tweak_on(name);
    __weak typeof(self) me = self;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) { BOOL on = ((UISwitch *)a.sender).on; rl_tweak_set(name, on); [me showAllButton];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [me moved]; });       // (once the switch has moved)
        dispatch_async(rl_tweak_queue(), ^{ if (package) tweak_script_set_active(name, on); else rl_tweak_switched(name, on); }); }] forControlEvents:UIControlEventValueChanged];
    if (settings) {          // the switch, and a chevron beside it
        UIImageView *chevron = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightSemibold]]];
        chevron.tintColor = UIColor.tertiaryLabelColor;
        UIStackView *both = [[UIStackView alloc] initWithArrangedSubviews:@[sw, chevron]]; both.spacing = 10; both.alignment = UIStackViewAlignmentCenter;
        CGSize size = [both systemLayoutSizeFittingSize:UILayoutFittingCompressedSize]; both.frame = (CGRect){CGPointZero, size}; cell.accessoryView = both;
    } else cell.accessoryView = sw;
    return cell;
}
- (void)tableView:(UITableView *)tv didSelectRowAtIndexPath:(NSIndexPath *)ip {
    [tv deselectRowAtIndexPath:ip animated:YES]; NSString *name = [self tweakAt:ip];
    if (!name) { if (!ip.section || !_on.count || _query) return; [NSUserDefaults.standardUserDefaults setBool:![self open] forKey:kShowOff]; [tv reloadSections:[NSIndexSet indexSetWithIndex:1] withRowAnimation:UITableViewRowAnimationFade]; return; }
    if (!prefs_schema(name).count) return;
    if ([name isEqualToString:@"TouchGuard"]) {
        [self.navigationController pushViewController:[[TouchGuardPrefsViewController alloc] init] animated:YES];
        return;
    }
    if ([name isEqualToString:@"TapSpam"]) {
        [self.navigationController pushViewController:[[TapSpamPrefsViewController alloc] init] animated:YES];
        return;
    }
    TweakPrefsViewController *page = [[TweakPrefsViewController alloc] initWithTweak:name]; page.title = [self title:name];
    [self.navigationController pushViewController:page animated:YES];
}
- (UIContextMenuConfiguration *)tableView:(UITableView *)tv contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)ip point:(CGPoint)point {
    return source_menu([self package:[self tweakAt:ip]][@"source"], self, [tv cellForRowAtIndexPath:ip]);
}
- (BOOL)tableView:(UITableView *)tv canEditRowAtIndexPath:(NSIndexPath *)ip { return [self package:[self tweakAt:ip]] != nil; }
- (UISwipeActionsConfiguration *)tableView:(UITableView *)tv trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)ip {
    NSString *identifier = [self package:[self tweakAt:ip]][@"id"]; if (!identifier) return nil;
    return [UISwipeActionsConfiguration configurationWithActions:@[[UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:T(@"Remove") handler:^(UIContextualAction *a, UIView *v, void (^done)(BOOL)) { sources_uninstall(identifier); done(YES); }]]];
}
@end
