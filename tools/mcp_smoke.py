#!/usr/bin/env python3
"""Smoke-test client for the jinsb MCP server (mcp-overlay branch).

Usage:
    python tools/mcp_smoke.py http://<iphone-ip>:8765/mcp <token> [--full]

Python standard library only (Windows-friendly). Read-only by default; --full also exercises
eval_js, overlay_show / hud_* / screenshot (needs Inject) and memory tools only if the user
opts in with --memory (run_exploit / stop_exploit and read-only queries; no writes).
"""
import argparse
import json
import sys
import urllib.error
import urllib.request

REQUIRED_TOOLS = [
    # basic
    "get_logs", "jinsb_status", "list_tweaks", "set_tweak", "list_apps", "inject_app",
    "run_action", "eval_js",
    # memory reference
    "run_exploit", "stop_exploit", "engine_status", "list_processes", "attach",
    "list_regions", "read_memory", "get_value", "write_gate", "set_value",
    "scan_number", "get_results", "clear_results", "mem_bench",
    # overlay / HUD
    "overlay_show", "overlay_hide", "hud_clear", "hud_rect", "hud_box", "hud_line",
    "hud_text", "hud_circle", "hud_commit", "hud_status",
    # screenshot
    "screenshot",
    # dummy ESP demo
    "esp_demo", "esp_demo_status",
]


def post(url, token, payload, header="Authorization", timeout=60):
    data = json.dumps(payload).encode("utf-8")
    headers = {
        "Content-Type": "application/json",
        "Accept": "application/json, text/event-stream",
    }
    if header == "Authorization":
        headers["Authorization"] = "Bearer " + token
    else:
        headers["X-API-Key"] = token
    req = urllib.request.Request(url, data=data, headers=headers, method="POST")
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            body = resp.read().decode("utf-8")
            return resp.status, (json.loads(body) if body else None)
    except urllib.error.HTTPError as e:
        body = e.read().decode("utf-8", "replace")
        return e.code, body


def rpc(url, token, request_id, method, params=None, header="Authorization", timeout=60):
    payload = {"jsonrpc": "2.0", "id": request_id, "method": method}
    if params is not None:
        payload["params"] = params
    return post(url, token, payload, header=header, timeout=timeout)


def call_tool(url, token, request_id, name, arguments=None, timeout=60):
    status, response = rpc(
        url, token, request_id, "tools/call",
        {"name": name, "arguments": arguments or {}}, timeout=timeout)
    if status != 200 or not isinstance(response, dict):
        return status, response, None
    result = response.get("result", {})
    content = result.get("content", [])
    text = content[0].get("text", "") if content else ""
    structured = result.get("structuredContent")
    return status, response, (text, bool(result.get("isError")), structured)


def parse_json_maybe(text):
    try:
        return json.loads(text)
    except Exception:
        return None


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("url")
    parser.add_argument("token")
    parser.add_argument("--full", action="store_true",
                        help="also test eval_js, overlay/HUD, screenshot and jinsb_status overlay")
    parser.add_argument("--memory", action="store_true",
                        help="also run run_exploit / engine_status / list_processes and stop_exploit")
    parser.add_argument("--keep-open", action="store_true",
                        help="with --memory: do not call stop_exploit at the end")
    parser.add_argument("--esp", action="store_true",
                        help="with --full: also start the dummy EspDemo (canvas) for ~2 s, print status/FPS, then stop")
    args = parser.parse_args()

    failures = 0

    def check(label, condition, detail=""):
        nonlocal failures
        print(("PASS" if condition else "FAIL"), label, detail if not condition else "")
        if not condition:
            failures += 1

    # 401 without a valid token.
    status, body = rpc(args.url, "wrong-token", 1, "ping")
    check("rejects bad token with 401", status == 401, f"status={status} body={body}")

    status, response = rpc(args.url, args.token, 1, "initialize", {
        "protocolVersion": "2025-06-18",
        "capabilities": {},
        "clientInfo": {"name": "jinsb-mcp-smoke", "version": "1"},
    })
    check("initialize", status == 200 and isinstance(response, dict) and "result" in response,
          f"status={status} response={response}")
    if status != 200 or not isinstance(response, dict) or "result" not in response:
        sys.exit(1)
    check("initialize serverInfo", "serverInfo" in response["result"])

    status, response = post(args.url, args.token,
                            {"jsonrpc": "2.0", "method": "notifications/initialized"})
    check("notifications/initialized 204", status == 204, f"status={status}")

    status, response = rpc(args.url, args.token, 2, "ping", header="X-API-Key")
    check("ping with X-API-Key", status == 200 and isinstance(response, dict) and response.get("result") == {},
          f"status={status} response={response}")

    status, response = rpc(args.url, args.token, 3, "tools/list")
    tools = [t["name"] for t in response.get("result", {}).get("tools", [])] if isinstance(response, dict) else []
    missing = [name for name in REQUIRED_TOOLS if name not in tools]
    check(f"tools/list contains all {len(REQUIRED_TOOLS)} required tools", not missing, f"missing={missing} tools={tools}")

    status, response = rpc(args.url, args.token, 4, "unknown/method")
    check("unknown method -32601",
          isinstance(response, dict) and response.get("error", {}).get("code") == -32601,
          f"response={response}")

    status, _, result = call_tool(args.url, args.token, 5, "jinsb_status")
    check("jinsb_status", status == 200 and result is not None and not result[1],
          f"status={status} result={result}")
    if result is not None and not result[1]:
        payload = result[2] or parse_json_maybe(result[0]) or {}
        check("jinsb_status has mcp.url", bool(payload.get("mcp", {}).get("url")),
              f"mcp={payload.get('mcp')}")

    status, _, result = call_tool(args.url, args.token, 6, "get_logs", {"tail": 5})
    check("get_logs", status == 200 and result is not None and not result[1],
          f"status={status} result={result}")

    status, _, result = call_tool(args.url, args.token, 7, "list_tweaks")
    check("list_tweaks", status == 200 and result is not None and not result[1],
          f"status={status} result={result}")

    status, _, result = call_tool(args.url, args.token, 8, "engine_status")
    check("engine_status", status == 200 and result is not None and not result[1],
          f"status={status} result={result}")
    status, _, result = call_tool(args.url, args.token, 9, "esp_demo_status")
    check("esp_demo_status", status == 200 and result is not None and not result[1],
          f"status={status} result={result}")

    if args.full:
        status, _, result = call_tool(args.url, args.token, 20, "eval_js", {"code": "6*7"})
        ok = status == 200 and result is not None and not result[1]
        check("eval_js 6*7", ok and "42" in result[0], f"status={status} result={result}")
        status, _, result = call_tool(args.url, args.token, 21, "eval_js", {"code": "throw new Error('boom')"})
        check("eval_js exception is reported", status == 200 and result is not None and ("boom" in result[0]),
              f"status={status} result={result}")

        # HUD overlay (needs Inject / bridge ready). Check jinsb_status first.
        _, _, st = call_tool(args.url, args.token, 22, "jinsb_status")
        st_payload = (st[2] or parse_json_maybe(st[0]) or {}) if st else {}
        if not st_payload.get("bridge", {}).get("ready"):
            print("SKIP overlay/HUD/screenshot: bridge is not ready (tap Inject on the Log tab first)")
        else:
            status, _, result = call_tool(args.url, args.token, 23, "overlay_show")
            check("overlay_show", status == 200 and result is not None and not result[1],
                  f"status={status} result={result}")
            status, _, result = call_tool(args.url, args.token, 24, "hud_clear")
            check("hud_clear", status == 200 and result is not None and not result[1],
                  f"status={status} result={result}")
            for rid, (name, a) in enumerate([
                ("hud_rect", {"x": 40, "y": 160, "w": 160, "h": 80, "color": "#FF3B30", "thickness": 3}),
                ("hud_box", {"x": 220, "y": 160, "w": 120, "h": 60, "color": "#30D158"}),
                ("hud_line", {"x1": 40, "y1": 280, "x2": 320, "y2": 380, "color": "#0A84FF"}),
                ("hud_circle", {"cx": 240, "cy": 440, "r": 28, "color": "#BF5AF2", "fill": True}),
                ("hud_text", {"x": 40, "y": 120, "text": "jinsb mcp hud", "color": "#FFFFFF", "size": 18}),
            ], start=25):
                status, _, result = call_tool(args.url, args.token, rid, name, a)
                check(name, status == 200 and result is not None and not result[1],
                      f"status={status} result={result}")
            status, _, result = call_tool(args.url, args.token, 31, "hud_commit")
            check("hud_commit", status == 200 and result is not None and not result[1],
                  f"status={status} result={result}")
            status, _, result = call_tool(args.url, args.token, 32, "hud_status")
            check("hud_status", status == 200 and result is not None and not result[1],
                  f"status={status} result={result}")
            if result is not None and not result[1]:
                payload = result[2] or parse_json_maybe(result[0]) or {}
                check("hud_status passthrough", payload.get("passthrough") is True,
                      f"payload={payload}")
            status, _, result = call_tool(args.url, args.token, 33, "screenshot", {"inline": False}, timeout=60)
            ok = status == 200 and result is not None and not result[1]
            check("screenshot (inline=false)", ok and "screenshot.png" in result[0],
                  f"status={status} result={result}")
            if ok:
                payload = result[2] or parse_json_maybe(result[0]) or {}
                url = payload.get("url", "")
                if url.startswith("http"):
                    try:
                        req = urllib.request.Request(url, headers={"Authorization": "Bearer " + args.token})
                        with urllib.request.urlopen(req, timeout=60) as resp:
                            png = resp.read()
                        check("GET /screenshot.png PNG", png[:8] == b"\x89PNG\r\n\x1a\n" and len(png) > 1000,
                              f"bytes={len(png)}")
                    except Exception as e:  # noqa: BLE001
                        check("GET /screenshot.png PNG", False, f"error={e}")
            if args.esp:
                status, _, result = call_tool(args.url, args.token, 34, "esp_demo", {
                    "enabled": True, "mode": "canvas", "entities": 50, "fps": 60, "stats": True})
                check("esp_demo start (canvas)", status == 200 and result is not None and not result[1],
                      f"status={status} result={result}")
                import time
                time.sleep(2.2)
                status, _, result = call_tool(args.url, args.token, 35, "esp_demo_status")
                ok = status == 200 and result is not None and not result[1]
                payload = (result[2] or parse_json_maybe(result[0]) or {}) if result else {}
                check("esp_demo running with fps", ok and payload.get("running") is True,
                      f"status={status} payload={str(payload)[:500]}")
                print("esp_demo_status:", json.dumps(payload, ensure_ascii=False)[:1200])
                status, _, result = call_tool(args.url, args.token, 36, "get_logs", {"tail": 8})
                check("espdemo log lines", status == 200 and result is not None and "[espdemo]" in result[0],
                      f"status={status} result={str(result)[:500]}")
                status, _, result = call_tool(args.url, args.token, 37, "esp_demo", {"enabled": False})
                check("esp_demo stop", status == 200 and result is not None and not result[1],
                      f"status={status} result={result}")

    if args.memory:
        status, _, result = call_tool(args.url, args.token, 40, "run_exploit", timeout=300)
        check("run_exploit", status == 200 and result is not None and not result[1],
              f"status={status} result={result}")
        status, _, result = call_tool(args.url, args.token, 41, "engine_status")
        check("engine_status krwReady", status == 200 and result is not None and not result[1] and '"krwReady":true' in result[0],
              f"status={status} result={result}")
        status, _, result = call_tool(args.url, args.token, 45, "mem_bench",
                                      {"reads": 20, "pages": 4, "scanBytes": 262144}, timeout=120)
        check("mem_bench", status == 200 and result is not None and not result[1] and '"carrier"' in result[0],
              f"status={status} result={str(result)[:500]}")
        status, _, result = call_tool(args.url, args.token, 42, "list_processes")
        check("list_processes", status == 200 and result is not None and not result[1],
              f"status={status} result={result}")
        if result is not None and not result[1]:
            payload = result[2] or parse_json_maybe(result[0]) or {}
            procs = payload.get("processes", [])
            check("list_processes non-empty", bool(procs), f"payload={str(payload)[:300]}")
        status, _, result = call_tool(args.url, args.token, 43, "list_regions")
        check("list_regions (no target yet is handled or ok)",
              status == 200 and result is not None, f"status={status} result={result}")
        if not args.keep_open:
            status, _, result = call_tool(args.url, args.token, 44, "stop_exploit", timeout=120)
            check("stop_exploit", status == 200 and result is not None and not result[1],
                  f"status={status} result={result}")
        else:
            print("KEEP-OPEN: stop_exploit was not called; remember to run it (or Stop KRW) before closing the app")

    print("failures:", failures)
    sys.exit(1 if failures else 0)


if __name__ == "__main__":
    main()
