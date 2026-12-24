-- loader.lua — one-line executor bootstrap for the Astra Roblox dump stack.
--
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/loader.lua"))()
--
-- Loads, from this repo:
--   1. simplespy.lua   — SimpleSpy remote spy UI
--   2. darkdex.lua     — DarkDex instance explorer UI
--   3. discovery.lua   — game dumper + remote spy -> local webhook (mcp_server.py)
--
-- Webhook target defaults to http://127.0.0.1:8765 (the local MCP server on the PC).
-- Override with _G.RB_BASE = "http://<host>:8765" before calling this script.
-- Press F7 in game to force a fresh dump.

local REPO = "https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/"
local BASE = _G.RB_BASE or "http://127.0.0.1:8765"
_G.RB_ENDPOINT = BASE .. "/ingest"
_G.RB_EVENTS_ENDPOINT = BASE .. "/events"

local function notify(text)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = "Astra dump",
      Text = text,
      Duration = 4,
    })
  end)
  print("[astra] " .. text)
end

local function run(entry, label)
  local ok, src = pcall(function() return game:HttpGet(REPO .. entry, true) end)
  if not ok or type(src) ~= "string" or #src == 0 then
    notify("fetch failed: " .. label)
    return false
  end
  local ok2, err = pcall(function() loadstring(src)() end)
  if not ok2 then
    notify(label .. " error: " .. tostring(err):sub(1, 120))
    return false
  end
  return true
end

run("simplespy.lua", "SimpleSpy")
run("darkdex.lua", "DarkDex")
run("discovery.lua", "discovery")

-- F7 -> force a fresh dump on demand
pcall(function()
  local UIS = game:GetService("UserInputService")
  UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.F7 and type(_G.RB_DUMP) == "function" then
      local ok, d = pcall(_G.RB_DUMP)
      if ok and d and d.counts then
        notify(("dump sent: %d instances, %d prompts, %d remotes, %d ui"):format(
          d.counts.instances or 0, d.counts.prompts or 0, d.counts.remotes or 0, d.counts.ui or 0))
      else
        notify("dump failed")
      end
    end
  end)
end)

if type(_G.RB_FLUSH) == "function" then pcall(_G.RB_FLUSH) end
notify("loaded (F7 = dump) -> " .. BASE)
