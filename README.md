# rb-astra-loader

Executor-side Roblox discovery (DarkDex + SimpleSpy + custom dumper) -> local webhook -> MCP tools for Codex/Astra.

## Executor (in-game)

One line in any executor (client):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/loader.lua"))()
```

Optional: point at another webhook host first:

```lua
_G.RB_BASE = "http://127.0.0.1:8765"
loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/loader.lua"))()
```

What it loads from this repo:
- `simplespy.lua` — SimpleSpy remote spy UI (upstream: 78n/SimpleSpy)
- `darkdex.lua` — DarkDex Remastered instance explorer UI (upstream: perfectusmim1/darkdex-remastered)
- `discovery.lua` — game dumper + remote spy; POSTs the tree/prompts/remotes/UI/player to the local
  webhook and streams RemoteEvent/RemoteFunction calls (`FireServer` / `InvokeServer`)
- `loader.lua` — runs the three above and binds **F7** to force a fresh dump

## PC side (webhook + MCP)

```bash
py -3 mcp_server.py                 # webhook on http://127.0.0.1:8765 + MCP over stdio
py -3 mcp_server.py --print-summary  # quick summary of the latest dump
```

HTTP endpoints: `POST /ingest` (full dump -> `rb_dump.json`), `POST /events` (spy batches -> `rb_events.jsonl`),
`GET /summary`, `GET /dump`, `GET /events`, `GET /status`.

MCP tools: `rb_summary`, `rb_search_instances`, `rb_prompts`, `rb_remotes`, `rb_ui`, `rb_events`.

Codex config (`~/.codex/config.toml`):

```toml
[mcp_servers.roblox_dump]
command = "py"
args = ["-3", "C:\\Users\\rmcd9\\jb-harness\\rb_script\\mcp_server.py"]
```

## Files written locally

- `rb_dump.json` — latest game dump (overwritten on each dump)
- `rb_events.jsonl` — appended remote call events

## Updating

Edit files in this repo, commit and push. The executor fetches the fresh copies on next load.
