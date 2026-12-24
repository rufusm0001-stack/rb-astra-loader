# rb-astra-loader

Executor-side Roblox discovery + command bridge -> local webhook/MCP -> Astra (Codex).

## Executor (in-game)

One line:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/loader.lua"))()
```

Loads `discovery.lua` (dump + remote spy + command bridge) which then loads `ui.lua` from this repo.

- **F7** — force a fresh dump
- **UI** — Astra Dragonforge window (red/black medieval theme, draggable): remote spy toggle,
  command bridge toggle, auto-dump interval, max depth, max instances, part cap, dump/flush buttons, event log
- Webhook target defaults to `http://127.0.0.1:8765`; override with `_G.RB_BASE` before loading

## PC side (webhook + MCP)

```bash
py -3 mcp_server.py                 # webhook http://127.0.0.1:8765 + MCP over stdio
py -3 mcp_server.py --print-summary  # quick summary of latest dump
```

Endpoints:
- `POST /ingest` — full dump -> `rb_dump.json`
- `POST /events` — spy batches -> `rb_events.jsonl`
- `POST /result` — command results -> `rb_results.jsonl`
- `GET /commands?since=N` — Lua-literal list of queued commands (discovery polls this)
- `GET /summary` `/dump` `/events` `/status`

MCP tools:
- `rb_summary`, `rb_search_instances`, `rb_prompts`, `rb_remotes`, `rb_ui`, `rb_events`
- `rb_queue_command` — kinds: `dump`, `fire` (RemoteEvent:FireServer(path,args)),
  `invoke` (RemoteFunction:InvokeServer(path,args)), `exec` (run Lua in the executor, returns result),
  `set` (update discovery config keys), `ui` (replace the in-game FEATURES section:
  `features: [{id, type: toggle|slider|button, label, default, min, max, step, onEnable, onDisable, onChange, onClick}]`
  — action code runs via loadstring with `_G.RB_LAST_VALUE` set)
- `rb_command_results` — results posted back by the executor

Codex config (`~/.codex/config.toml`):

```toml
[mcp_servers.roblox_dump]
command = "py"
args = ["-3", "C:\\Users\\rmcd9\\jb-harness\\rb_script\\mcp_server.py"]
```

## Files

- `discovery.lua` — dump (tree/prompts/remotes/UI/player), namecall spy, command poll/execute, ui loader
- `ui.lua` — Astra Dragonforge GUI (sliders, toggles, animated bands, embers, dragon sigil)
- `loader.lua` — one-line bootstrap
- `mcp_server.py` — webhook + MCP stdio server
- runtime data: `rb_dump.json`, `rb_events.jsonl`, `rb_results.jsonl` (gitignored)

## Updating

Edit files in this repo, commit and push. The executor fetches the fresh copies on next load.
