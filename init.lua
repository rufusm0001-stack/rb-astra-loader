-- init.lua — one-line executor bootstrap for Astra Dragonforge.
--
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/init.lua"))()
--
-- Resolves the latest commit sha (GitHub API) and loads core/view/skin/features from jsDelivr pinned
-- to that sha (falls back to raw.githubusercontent). Works without the local server (UI loads from GitHub).
-- Optional: _G.RB_BASE = "http://<host>:8765" before calling.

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

-- Resolve the latest commit sha so we always fetch fresh files (raw.githubusercontent can serve stale cache)
local sha = nil
pcall(function()
  local body = game:HttpGet("https://api.github.com/repos/rufusm0001-stack/rb-astra-loader/commits/main", true)
  sha = string.match(tostring(body or ""), '"sha"%s*:%s*"([0-9a-f]+)"')
end)
local MEDIA
if sha then
  MEDIA = "https://cdn.jsdelivr.net/gh/rufusm0001-stack/rb-astra-loader@" .. sha .. "/"
else
  MEDIA = REPO
end
_G.RB_REPO_BASE = MEDIA

local function fetch(name)
  local ok, src = pcall(function() return game:HttpGet(MEDIA .. name, true) end)
  if ok and type(src) == "string" and #src > 0 then return src end
  ok, src = pcall(function() return game:HttpGet(REPO .. name, true) end)
  if ok and type(src) == "string" and #src > 0 then return src end
  return nil
end

local src = fetch("core.lua")
if not src then
  notify("core.lua fetch failed")
  return
end
local ok2, err = pcall(function() loadstring(src)() end)
if not ok2 then
  notify("core error: " .. tostring(err):sub(1, 120))
  return
end
notify("bridge online (F7 = dump)")
