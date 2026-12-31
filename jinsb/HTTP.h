// HTTP.h - small LAN HTTP server of jinsb (HTTP.m).
//
// Started once at launch: listens on 0.0.0.0:8765 (next free port if busy) with a random bearer token for this run.
// The URL and token are shown on the Log tab and logged as "[http] ..." lines.
//   GET  /ping                 reachability
//   GET  /status               app, bootstrap (offsets, last failure), bridge, tweaks, Feasibility state
//   GET  /logs?tail=N          app log, last N lines (plain text; &format=json for {"lines":[...]}; &all=1 from file)
//   POST /action               JSON body, "action": ping | log | toggle_tweak | open_float | feas_*
// Every request needs "Authorization: Bearer <token>" (or X-Feas-Token / ?token=).
#import <Foundation/Foundation.h>

void http_start_if_needed(void);       // no-op with launch argument "nohttp" or "http=off"
BOOL http_is_running(void);
NSArray<NSString *> *http_urls(void);  // LAN URLs, e.g. http://192.168.1.20:8765
NSString *http_url(void);              // first LAN URL (or "-" when the server is off)
NSString *http_token(void);            // random 32-hex-digit token of this run ("" when off)
NSString *http_ui_text(void);          // two lines for the Log tab: URL(s) and token
