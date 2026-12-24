local function try(f) pcall(f) end
try(function() if _G.RB and _G.RB.config then _G.RB.config.commands = false; _G.RB.config.spy = false; _G.RB.config.ui = false; _G.RB.config.dump_every = 0 end end)
try(function() if _G.RB and _G.RB.spy_stop then _G.RB.spy_stop() end end)
try(function() if type(_G.RB_UI_DESTROY) == "function" then _G.RB_UI_DESTROY() end end)
local keys = {}
for k, v in pairs(_G) do
  if type(k) == "string" and (k:sub(1, 5) == "RB_T_" or k:sub(1, 5) == "RB_C_") then keys[#keys + 1] = { k, v } end
end
for _, kv in ipairs(keys) do
  local k, v = kv[1], kv[2]
  if k:sub(1, 5) == "RB_T_" then try(function() task.cancel(v) end)
  else try(function() if v and v.Disconnect then v:Disconnect() end end) end
  _G[k] = nil
end
local names = { DragonPanel = true, PremiumSettings = true, Dragonforge = true, AstraDragonforge = true, AstraForge = true }
local function clean(root)
  if not root then return end
  for _, ch in ipairs(root:GetChildren()) do
    local n = ch.Name
    if type(n) == "string" and (names[n] or n:sub(1, 3) == "RB_") then try(function() ch:Destroy() end) end
  end
end
try(function() if gethui then clean(gethui()) end end)
try(function() clean(game:GetService("CoreGui")) end)
try(function() local lp = game:GetService("Players").LocalPlayer; clean(lp and lp:FindFirstChild("PlayerGui")) end)
local gk = {}
for k in pairs(_G) do if type(k) == "string" and (k:sub(1, 3) == "RB_" or k == "PANEL" or k == "CarryPill") then gk[#gk + 1] = k end end
for _, k in ipairs(gk) do _G[k] = nil end
local ok, err = pcall(function()
  local src = game:HttpGet("https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/init.lua", true)
  loadstring(src)()
end)
return { nuked = true, reload = ok, err = tostring(err) }
