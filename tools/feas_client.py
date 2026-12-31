#!/usr/bin/env python3
"""feas_client.py - small client for the LAN HTTP server of the jinsb feasibility build (see FEASIBILITY.md).

The URL and the random token of a run are shown on the app's Log tab (and in the "[http] listening on ..." log line).

    python3 tools/feas_client.py --url http://192.168.1.23:8765 --token <token> ping
    python3 tools/feas_client.py ... status
    python3 tools/feas_client.py ... logs 80
    python3 tools/feas_client.py ... action '{"action":"feas_square","on":true}'
    python3 tools/feas_client.py ... test-basic
    python3 tools/feas_client.py ... test-float com.apple.mobilesafari

JINSB_URL and JINSB_TOKEN are used when --url / --token are not given.
"""
import argparse
import json
import os
import sys
import time
import urllib.error
import urllib.request


def request(base, token, method, path, body=None, timeout=20):
    url = base.rstrip("/") + path
    data = None
    headers = {"Authorization": "Bearer " + token, "Accept": "*/*"}
    if body is not None:
        data = json.dumps(body).encode("utf-8")
        headers["Content-Type"] = "application/json"
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            raw = r.read()
            return r.status, r.headers.get("Content-Type", ""), raw
    except urllib.error.HTTPError as e:
        return e.code, e.headers.get("Content-Type", ""), e.read()
    except Exception as e:  # connection refused, timeout, ...
        print(f"request {method} {path} failed: {e}", file=sys.stderr)
        return 0, "", b""


def get_text(base, token, path):
    code, _, raw = request(base, token, "GET", path)
    text = raw.decode("utf-8", "replace")
    if code != 200:
        print(f"HTTP {code}: {text}", file=sys.stderr)
    return text


def get_json(base, token, path):
    text = get_text(base, token, path)
    try:
        return json.loads(text) if text else None
    except ValueError:
        print(text, file=sys.stderr)
        return None


def post_action(base, token, action, **fields):
    body = {"action": action}
    body.update({k: v for k, v in fields.items() if v is not None})
    code, _, raw = request(base, token, "POST", "/action", body)
    text = raw.decode("utf-8", "replace")
    try:
        out = json.loads(text) if text else None
    except ValueError:
        out = None
    print(f"POST /action {json.dumps(body)} -> HTTP {code}")
    print(json.dumps(out, indent=1, ensure_ascii=False) if out is not None else text)
    return out or {}


def show_new_logs(base, token, state):
    lines = get_text(base, token, "/logs?tail=5000").splitlines()
    start = state.get("count", 0)
    if start > len(lines):
        start = 0
    for line in lines[start:]:
        if any(tag in line for tag in ("[feas]", "[http]", "[TWEAK]", "[INJ]", "[BRIDGE] keep-alive")):
            print(line)
    state["count"] = len(lines)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--url", default=os.environ.get("JINSB_URL"), help="e.g. http://192.168.1.23:8765")
    ap.add_argument("--token", default=os.environ.get("JINSB_TOKEN"), help="bearer token shown on the Log tab")
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("ping")
    sub.add_parser("status")
    p_logs = sub.add_parser("logs")
    p_logs.add_argument("tail", nargs="?", type=int, default=80)
    p_logs.add_argument("--all", action="store_true", help="read Documents/jinsb_log.txt (all runs) instead of memory")
    p_act = sub.add_parser("action")
    p_act.add_argument("body", help="JSON object, e.g. '{\"action\":\"feas_probe\"}'")
    sub.add_parser("test-basic", help="square + shapes HUD + probe, then print [feas] logs")
    p_float = sub.add_parser("test-float", help="open an app in a MilkyWay floating window, then print [feas] logs")
    p_float.add_argument("bundle", nargs="?", default="com.apple.mobilesafari")
    args = ap.parse_args()
    if not args.url or not args.token:
        ap.error("--url and --token are required (or set JINSB_URL and JINSB_TOKEN)")
    base, token = args.url, args.token

    if args.cmd == "ping":
        print(get_text(base, token, "/ping"), end="")
    elif args.cmd == "status":
        st = get_json(base, token, "/status")
        if st is not None:
            print(json.dumps(st, indent=1, ensure_ascii=False))
    elif args.cmd == "logs":
        q = f"/logs?tail={args.tail}" + ("&all=1" if args.all else "")
        print(get_text(base, token, q), end="")
    elif args.cmd == "action":
        try:
            body = json.loads(args.body)
        except ValueError as e:
            ap.error(f"action body is not JSON: {e}")
        post_action(base, token, body.get("action", ""), **{k: v for k, v in body.items() if k != "action"})
    elif args.cmd == "test-basic":
        st = get_json(base, token, "/status") or {}
        if not st.get("bridge", {}).get("ready"):
            print("bridge is not ready: launch jinsb, open the Log tab, tap Inject first")
            sys.exit(1)
        state = {}
        show_new_logs(base, token, state)
        post_action(base, token, "feas_reset")
        time.sleep(0.3)
        post_action(base, token, "feas_square", on=True)
        time.sleep(0.5)
        post_action(base, token, "feas_hud", on=True, engine="shapes")
        time.sleep(0.5)
        post_action(base, token, "feas_probe")
        time.sleep(0.5)
        show_new_logs(base, token, state)
        post_action(base, token, "feas_status")
    elif args.cmd == "test-float":
        st = get_json(base, token, "/status") or {}
        if not st.get("bridge", {}).get("ready"):
            print("bridge is not ready: launch jinsb, open the Log tab, tap Inject first")
            sys.exit(1)
        state = {}
        show_new_logs(base, token, state)
        post_action(base, token, "open_float", bundle=args.bundle)
        for _ in range(9):
            time.sleep(1.0)
            show_new_logs(base, token, state)
        print(json.dumps((get_json(base, token, "/status") or {}).get("feasibility", {}), indent=1, ensure_ascii=False))


if __name__ == "__main__":
    main()
