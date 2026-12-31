// MCP.h - LAN MCP server (Streamable HTTP / JSON-RPC 2.0) for jinsb (MCP.m).
//
// POST /mcp speaks MCP over Streamable HTTP (JSON-RPC 2.0: initialize, ping, tools/list, tools/call).
// Auth: Authorization: Bearer <token> or X-API-Key: <token> (per-launch random token, 32 hex chars).
// GET /screenshot.png returns a fresh full-screen PNG (same token; ?token=... is also accepted).
// GET / gives usage text; GET /mcp is 405; OPTIONS is 204. Responses are JSON (or SSE if a client asks only
// for text/event-stream). The URL and the token are printed in the log line "[mcp] server listening ..." and
// shown on the app's Log tab.
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JinsbMCP : NSObject

+ (instancetype)shared;

@property (nonatomic, readonly, getter=isRunning) BOOL running;
@property (nonatomic, readonly) uint16_t port;
@property (nonatomic, copy, readonly) NSString *token;

- (void)startIfNeeded;                       // launch args: nomcp / nohttp / http=off switch it off; mcpport=NNNN
- (void)stop;
- (NSArray<NSString *> *)urls;               // current http://<lan-ip>:<port>/mcp URLs
- (NSString *)primaryURL;                    // first URL, or http://<device-ip>:<port>/mcp
- (NSString *)screenshotURL;                 // http://<lan-ip>:<port>/screenshot.png
- (NSString *)uiText;                        // compact status text for the Log tab header
- (NSString *)usageText;                     // GET / text
+ (NSString *)localIPv4Address;              // en0 preferred, else first up non-loopback IPv4, else 127.0.0.1

@end

/// Handles one JSON-RPC request body. Returns the JSON response string, or nil for notifications (HTTP 204).
FOUNDATION_EXPORT NSString * _Nullable JinsbMCPHandleJSONRPC(NSString *body);

NS_ASSUME_NONNULL_END
