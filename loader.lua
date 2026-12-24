-- loader.lua — one-line executor bootstrap for Astra Dragonforge.
--
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/loader.lua"))()
--
-- Loads discovery.lua (dump + remote spy + command bridge + reloads ui.lua itself).
-- Optional: _G.RB_BASE = "http://127.0.0.1:8765" before calling.

local REPO = "https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/"
local BASE = _G.RB_BASE or "http://127.0.0.1:8765"
_G.RB_BASE = BASE
_G.RB_ENDPOINT = BASE .. "/ingest"
_G.RB_EVENTS_ENDPOINT = BASE .. "/events"

local function notify(text)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = "Astra Dragonforge",
      Text = text,
      Duration = 4,
    })
  end)
  print("[astra] " .. text)
end

local ok, src = pcall(function() return game:HttpGet(REPO .. "discovery.lua", true) end)
if not ok or type(src) ~= "string" or #src == 0 then
  notify("discovery.lua fetch failed")
  return
end
local ok2, err = pcall(function() loadstring(src)() end)
if not ok2 then
  notify("discovery error: " .. tostring(err):sub(1, 120))
  return
end
notify("bridge online (F7 = dump, UI open)")
