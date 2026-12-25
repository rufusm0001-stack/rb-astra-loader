"""mcp_server.py — local webhook + MCP stdio server for the Roblox executor discovery script.

HTTP (default 127.0.0.1:8765):
  POST /ingest   <- discovery.lua full game dump (rb_dump.json)
  POST /events   <- discovery.lua remote spy batches (rb_events.jsonl)
  GET  /summary  /dump /status /events

MCP over stdio (JSON-RPC 2.0, newline-delimited): tools for reading the dump:
  rb_summary, rb_search_instances, rb_prompts, rb_remotes, rb_ui, rb_events
"""
import argparse
import json
import os
import sys
import threading
import time
from collections import Counter
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs

HERE = os.path.dirname(os.path.abspath(__file__))
DATA_DIR = HERE
DUMP_FILE = os.path.join(DATA_DIR, "rb_dump.json")
EVENTS_FILE = os.path.join(DATA_DIR, "rb_events.jsonl")
RESULTS_FILE = os.path.join(DATA_DIR, "rb_results.jsonl")
COMMANDS_FILE = os.path.join(DATA_DIR, "rb_commands.json")

_lock = threading.Lock()
_commands = []          # legacy (in-memory) kept unused; queue lives in COMMANDS_FILE
_next_id = [0]          # boxed counter


def _load_commands_file():
    try:
        with open(COMMANDS_FILE, encoding="utf-8") as f:
            data = json.load(f)
        return data if isinstance(data, list) else []
    except Exception:
        return []


def _save_commands_file(cmds):
    if len(cmds) > 500:
        cmds = cmds[-500:]
    tmp = COMMANDS_FILE + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(cmds, f, ensure_ascii=False)
    os.replace(tmp, COMMANDS_FILE)


def _lua_literal(o):
    if o is None:
        return "nil"
    if isinstance(o, bool):
        return "true" if o else "false"
    if isinstance(o, (int, float)):
        return repr(o)
    if isinstance(o, str):
        return json.dumps(o, ensure_ascii=False)
    if isinstance(o, (list, tuple)):
        return "{" + ",".join(_lua_literal(x) for x in o) + "}"
    if isinstance(o, dict):
        return "{" + ",".join("[%s]=%s" % (_lua_literal(k), _lua_literal(v)) for k, v in o.items()) + "}"
    return _lua_literal(str(o))


def _queue_command(args):
    kind = args.get("kind") or "dump"
    if kind not in ("dump", "fire", "invoke", "exec", "set", "ui"):
        return {"error": "kind must be dump|fire|invoke|exec|set|ui"}
    with _lock:
        cmds = _load_commands_file()
        nid = max([int(c.get("id") or 0) for c in cmds] + [int(time.time())]) + 1
        cmd = {"id": nid, "kind": kind}
        if kind in ("fire", "invoke"):
            cmd["path"] = args.get("path") or ""
            if args.get("method"):
                cmd["method"] = args["method"]
            cmd["args"] = args.get("args") if isinstance(args.get("args"), list) else []
        elif kind == "exec":
            cmd["code"] = args.get("code") or ""
        elif kind == "set":
            cfg = args.get("config")
            cmd["config"] = cfg if isinstance(cfg, dict) else {}
        elif kind == "ui":
            feats = args.get("features")
            cmd["features"] = feats if isinstance(feats, list) else []
        cmds.append(cmd)
        _save_commands_file(cmds)
    return {"queued": cmd}


def _command_results(args):
    limit = int(args.get("limit") or 20)
    out = []
    try:
        with open(RESULTS_FILE, encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if line:
                    try:
                        out.append(json.loads(line))
                    except Exception:
                        pass
    except FileNotFoundError:
        pass
    return out[-limit:]


def _load_dump():
    try:
        with open(DUMP_FILE, encoding="utf-8") as f:
            return json.load(f)
    except Exception:
        return None


def _load_events(limit=None):
    events = []
    try:
        with open(EVENTS_FILE, encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                try:
                    events.append(json.loads(line))
                except Exception:
                    continue
    except FileNotFoundError:
        return []
    if limit is not None and limit > 0:
        events = events[-limit:]
    return events


def _find_all(dump, section):
    return dump.get(section) or []


def _search_instances(args):
    dump = _load_dump() or {}
    q = (args.get("query") or "").lower()
    cf = (args.get("class_filter") or "").lower()
    limit = int(args.get("limit") or 50)
    out = []
    for inst in _find_all(dump, "instances"):
        path = (inst.get("path") or "").lower()
        cls = (inst.get("class") or "").lower()
        name = (inst.get("name") or "").lower()
        if cf and cf not in cls:
            continue
        if q and q not in path and q not in name and q not in cls:
            continue
        out.append(inst)
        if len(out) >= limit:
            break
    return out


def _summary():
    dump = _load_dump()
    if not dump:
        return {"error": "no dump yet — run discovery.lua in the executor"}
    inst = dump.get("instances") or []
    classes = Counter(i.get("class") for i in inst)
    return {
        "ts": dump.get("ts"),
        "player": dump.get("player"),
        "counts": dump.get("counts"),
        "top_classes": classes.most_common(25),
        "prompts": (dump.get("prompts") or [])[:30],
        "remotes": (dump.get("remotes") or [])[:80],
        "ui_count": len(dump.get("ui") or []),
        "events_count": len(_load_events()),
    }


def _events(args):
    limit = int(args.get("limit") or 50)
    q = (args.get("query") or "").lower()
    out = []
    for ev in _load_events(limit=None if not q else None):
        s = json.dumps(ev).lower()
        if q and q not in s:
            continue
        out.append(ev)
    return out[-limit:]


def _tool_text(obj):
    return json.dumps(obj, indent=1, ensure_ascii=False)


TOOLS = {
    "rb_summary": {
        "description": "Summary of the latest Roblox game dump: player, counts, top classes, prompts, remotes",
        "inputSchema": {"type": "object", "properties": {}},
        "fn": lambda a: _summary(),
    },
    "rb_search_instances": {
        "description": "Search dumped Roblox instances by substring (path/name/class) and class filter",
        "inputSchema": {
            "type": "object",
            "properties": {
                "query": {"type": "string"},
                "class_filter": {"type": "string"},
                "limit": {"type": "integer", "default": 50},
            },
        },
        "fn": _search_instances,
    },
    "rb_prompts": {
        "description": "List ProximityPrompts and ClickDetectors from the dump",
        "inputSchema": {"type": "object", "properties": {"limit": {"type": "integer", "default": 100}}},
        "fn": lambda a: _find_all(_load_dump() or {}, "prompts")[: int(a.get("limit") or 100)],
    },
    "rb_remotes": {
        "description": "List RemoteEvents / RemoteFunctions / Bindable events from the dump",
        "inputSchema": {"type": "object", "properties": {"limit": {"type": "integer", "default": 200}}},
        "fn": lambda a: _find_all(_load_dump() or {}, "remotes")[: int(a.get("limit") or 200)],
    },
    "rb_ui": {
        "description": "List dumped UI buttons and labels (TextButton / ImageButton / TextLabel / ImageLabel)",
        "inputSchema": {
            "type": "object",
            "properties": {"query": {"type": "string"}, "limit": {"type": "integer", "default": 100}},
        },
        "fn": lambda a: [
            u
            for u in _find_all(_load_dump() or {}, "ui")
            if not a.get("query") or a["query"].lower() in json.dumps(u).lower()
        ][: int(a.get("limit") or 100)],
    },
    "rb_events": {
        "description": "Recent RemoteEvent / RemoteFunction calls captured by the remote spy",
        "inputSchema": {
            "type": "object",
            "properties": {"query": {"type": "string"}, "limit": {"type": "integer", "default": 50}},
        },
        "fn": _events,
    },
    "rb_queue_command": {
        "description": "Queue a command for the in-game executor script. kinds: dump (request a fresh dump); "
                       "fire (RemoteEvent:FireServer(path, args)); invoke (RemoteFunction:InvokeServer(path, args)); "
                       "exec (run Lua code in the executor, result returned); set (update discovery config, e.g. max_depth); "
                       "ui (replace the in-game GUI feature list — items {id, type: toggle|slider|button, label, default, "
                       "min, max, step, code|onEnable|onDisable|onChange|onClick} where code runs via loadstring with _G.RB_LAST_VALUE set).",
        "inputSchema": {
            "type": "object",
            "properties": {
                "kind": {"type": "string", "enum": ["dump", "fire", "invoke", "exec", "set", "ui"]},
                "path": {"type": "string", "description": "Instance full path (dot separated), e.g. ReplicatedStorage.Remotes.Farm"},
                "method": {"type": "string", "description": "Override method name for fire/invoke"},
                "args": {"type": "array", "description": "Arguments for fire/invoke"},
                "code": {"type": "string", "description": "Lua source for kind=exec"},
                "config": {"type": "object", "description": "Config keys for kind=set"},
                "features": {
                    "type": "array",
                    "description": "Feature specs for kind=ui: {id, type: toggle|slider|button, label, default, min, max, step, code/onEnable/onDisable/onChange/onClick}",
                },
            },
            "required": ["kind"],
        },
        "fn": _queue_command,
    },
    "rb_command_results": {
        "description": "Results posted back by the executor script for queued commands",
        "inputSchema": {"type": "object", "properties": {"limit": {"type": "integer", "default": 20}}},
        "fn": _command_results,
    },
}


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def _json(self, obj, code=200):
        data = json.dumps(obj).encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        print("[http]", self.command, self.path, file=sys.stderr, flush=True)
        if self.path == "/status":
            self._json({"dump": os.path.exists(DUMP_FILE), "summary": _summary()})
        elif self.path == "/dump":
            self._json(_load_dump() or {})
        elif self.path == "/events":
            self._json(_load_events(limit=200))
        elif self.path == "/latest_ui" or self.path.startswith("/latest_ui?"):
            place = None
            if "?" in self.path:
                qs = parse_qs(self.path.split("?", 1)[1])
                place = (qs.get("place") or [None])[0]
            with _lock:
                allc = _load_commands_file()
            feats = None
            for c in reversed(allc):
                if c.get("kind") == "ui" and isinstance(c.get("features"), list):
                    if place and str(c.get("place") or "") != str(place):
                        continue
                    feats = c["features"]
                    break
            if feats is None:
                data = b""
                self.send_response(404)
            else:
                data = ("return " + _lua_literal({"features": feats})).encode("utf-8")
                self.send_response(200)
            self.send_header("Content-Type", "text/plain; charset=utf-8")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)
        elif self.path.startswith("/commands"):
            since = 0
            peek = False
            if "?" in self.path:
                qs = parse_qs(self.path.split("?", 1)[1])
                try:
                    since = int((qs.get("since") or ["0"])[0])
                except Exception:
                    since = 0
                peek = (qs.get("peek") or ["0"])[0] == "1"
            with _lock:
                allc = _load_commands_file()
                cmds = [] if peek else [c for c in allc if int(c.get("id") or 0) > since]
                last = max([int(c.get("id") or 0) for c in allc] + [since])
            body = "return " + _lua_literal({"last": last, "commands": cmds})
            data = body.encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/plain; charset=utf-8")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)
        else:
            self._json({"error": "not found"}, 404)

    def do_POST(self):
        print("[http]", self.command, self.path, file=sys.stderr, flush=True)
        n = int(self.headers.get("Content-Length", 0) or 0)
        body = self.rfile.read(n) if n else b""
        try:
            payload = json.loads(body.decode("utf-8") or "{}")
        except Exception as e:
            self._json({"error": "bad json: %s" % e}, 400)
            return
        with _lock:
            if self.path == "/ingest":
                tmp = DUMP_FILE + ".tmp"
                with open(tmp, "w", encoding="utf-8") as f:
                    json.dump(payload, f, ensure_ascii=False)
                os.replace(tmp, DUMP_FILE)
                self._json({"ok": True, "instances": len(payload.get("instances") or [])})
            elif self.path == "/events":
                with open(EVENTS_FILE, "a", encoding="utf-8") as f:
                    if "events" in payload and isinstance(payload.get("events"), list):
                        for ev in payload["events"]:
                            f.write(json.dumps(ev, ensure_ascii=False) + "\n")
                    else:
                        f.write(json.dumps(payload, ensure_ascii=False) + "\n")
                self._json({"ok": True})
            elif self.path == "/result":
                with open(RESULTS_FILE, "a", encoding="utf-8") as f:
                    f.write(json.dumps(payload, ensure_ascii=False) + "\n")
                self._json({"ok": True})
            else:
                self._json({"error": "not found"}, 404)


def start_http(host, port):
    try:
        srv = ThreadingHTTPServer((host, port), Handler)
    except OSError as e:
        print("webhook port %d unavailable (%s); MCP stdio still works" % (port, e), file=sys.stderr)
        return None
    t = threading.Thread(target=srv.serve_forever, daemon=True)
    t.start()
    return srv


def mcp_loop():
    def reply(obj):
        sys.stdout.write(json.dumps(obj) + "\n")
        sys.stdout.flush()

    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            msg = json.loads(line)
        except Exception:
            continue
        mid = msg.get("id")
        method = msg.get("method")
        params = msg.get("params") or {}
        if method == "initialize":
            reply({
                "jsonrpc": "2.0", "id": mid,
                "result": {
                    "protocolVersion": params.get("protocolVersion") or "2025-06-18",
                    "capabilities": {"tools": {}},
                    "serverInfo": {"name": "roblox-dump-mcp", "version": "1.0.0"},
                },
            })
        elif method in ("notifications/initialized", "initialized"):
            continue
        elif method == "ping":
            reply({"jsonrpc": "2.0", "id": mid, "result": {}})
        elif method == "tools/list":
            reply({
                "jsonrpc": "2.0", "id": mid,
                "result": {
                    "tools": [
                        {"name": n, "description": t["description"], "inputSchema": t["inputSchema"]}
                        for n, t in TOOLS.items()
                    ]
                },
            })
        elif method == "tools/call":
            name = params.get("name")
            args = params.get("arguments") or {}
            t = TOOLS.get(name)
            if not t:
                reply({"jsonrpc": "2.0", "id": mid, "error": {"code": -32602, "message": "unknown tool %s" % name}})
                continue
            try:
                result = t["fn"](args)
                reply({
                    "jsonrpc": "2.0", "id": mid,
                    "result": {"content": [{"type": "text", "text": _tool_text(result)}], "isError": False},
                })
            except Exception as e:
                reply({
                    "jsonrpc": "2.0", "id": mid,
                    "result": {"content": [{"type": "text", "text": "error: %s" % e}], "isError": True},
                })
        elif method == "resources/list":
            reply({"jsonrpc": "2.0", "id": mid, "result": {"resources": []}})
        elif method == "prompts/list":
            reply({"jsonrpc": "2.0", "id": mid, "result": {"prompts": []}})
        elif mid is not None:
            reply({"jsonrpc": "2.0", "id": mid, "error": {"code": -32601, "message": "method not found: %s" % method}})


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=8765)
    ap.add_argument("--data-dir", default=HERE)
    ap.add_argument("--print-summary", action="store_true")
    ap.add_argument("--stdio-only", action="store_true")
    a = ap.parse_args()
    global DATA_DIR, DUMP_FILE, EVENTS_FILE, RESULTS_FILE, COMMANDS_FILE
    DATA_DIR = a.data_dir
    DUMP_FILE = os.path.join(DATA_DIR, "rb_dump.json")
    EVENTS_FILE = os.path.join(DATA_DIR, "rb_events.jsonl")
    RESULTS_FILE = os.path.join(DATA_DIR, "rb_results.jsonl")
    COMMANDS_FILE = os.path.join(DATA_DIR, "rb_commands.json")
    if a.print_summary:
        print(json.dumps(_summary(), indent=1))
        return
    if not a.stdio_only:
        start_http(a.host, a.port)
        print("webhook listening on http://%s:%d (POST /ingest, POST /events)" % (a.host, a.port), file=sys.stderr)
    mcp_loop()


if __name__ == "__main__":
    main()
