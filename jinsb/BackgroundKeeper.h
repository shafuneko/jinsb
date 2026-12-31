// BackgroundKeeper.h - keeps jinsb alive in the background while a KRW session is open.
//
// Primary mechanism: CoreLocation background updates (UIBackgroundModes location, low accuracy, 50 m filter) with
// the location usage prompts in Info.plist. When location is unavailable, denied or does not deliver updates
// (Wi-Fi-only iPads), a silent AVAudioPlayer loop is used as fallback if UIBackgroundModes audio is present.
// Alongside it a periodic timer re-checks / reacquires the SpringBoard process assertions (RBSAssertion /
// BKSProcessAssertion) and renews the UIApplication background task. Signals and lifecycle notifications are logged
// with the memory footprint and keep-alive validity so the next unexpected exit can be diagnosed.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Modes stored in NSUserDefaults "backgroundKeeperMode": "location" (default), "audio", "none".
NSString *jinsb_background_keeper_mode(void);
void jinsb_background_keeper_set_mode(NSString *mode);
void jinsb_background_keeper_start(void);     // KRW session opened (safe from any thread)
void jinsb_background_keeper_stop(void);      // KRW session closed / Inject / terminate
NSDictionary *jinsb_background_keeper_status(void);
void jinsb_background_keeper_setup_signals(void);   // install signal/notification reason logging once
void jinsb_background_keeper_log_event(const char *event);   // lifecycle reason log

NS_ASSUME_NONNULL_END
