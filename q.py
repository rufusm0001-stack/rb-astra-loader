"""q.py — quick queue helper for the rb_commands.json command queue.
Usage:
  py -3 q.py exec --file probe.lua
  py -3 q.py exec "return 1+1"
  py -3 q.py dump
  py -3 q.py set --config '{"max_instances":12000}'
  py -3 q.py results [N]
"""
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
CMDS = os.path.join(HERE, "rb_commands.json")
RES = os.path.join(HERE, "rb_results.jsonl")


def queue(kind, **kw):
    try:
        cmds = json.load(open(CMDS, encoding="utf-8"))
        if not isinstance(cmds, list):
            cmds = []
    except Exception:
        cmds = []
    nid = max([int(c.get("id") or 0) for c in cmds] + [int(time.time())]) + 1
    cmd = {"id": nid, "kind": kind}
    cmd.update(kw)
    cmds.append(cmd)
    tmp = CMDS + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(cmds, f, ensure_ascii=False)
    for _try in range(20):
        try:
            os.replace(tmp, CMDS)
            break
        except PermissionError:
            time.sleep(0.15)
    else:
        raise
    return nid


def results(n=10):
    out = []
    try:
        for line in open(RES, encoding="utf-8"):
            line = line.strip()
            if line:
                try:
                    out.append(json.loads(line))
                except Exception:
                    pass
    except FileNotFoundError:
        pass
    return out[-n:]


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return
    a = sys.argv[1:]
    if a[0] == "results":
        n = int(a[1]) if len(a) > 1 else 10
        for r in results(n):
            print(json.dumps(r, ensure_ascii=False)[:2000])
        return
    kind = a[0]
    rest = a[1:]
    if kind == "dump":
        print("queued", queue("dump"))
        return
    if kind == "set" and rest and rest[0] == "--config":
        print("queued", queue("set", config=json.loads(rest[1])))
        return
    if kind == "exec":
        if not rest:
            print("need code")
            return
        if rest[0] == "--file":
            code = open(rest[1], encoding="utf-8").read()
        else:
            code = rest[0]
        print("queued", queue("exec", code=code))
        return
    if kind == "fire" or kind == "invoke":
        kw = {"path": rest[0]}
        if "--args" in rest:
            kw["args"] = json.loads(rest[rest.index("--args") + 1])
        print("queued", queue(kind, **kw))
        return
    print("unknown args", a)


if __name__ == "__main__":
    main()
