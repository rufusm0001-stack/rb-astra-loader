local p = game:GetService("Players").LocalPlayer
local out = {}
_G.RB_CFG_NODE_KIND = "tree"
_G.RB_CFG_GATHER_DELAY = 200
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
local takes = 0
local RS = game:GetService("ReplicatedStorage")
local c = RS.Remotes.Gather.OnClientEvent:Connect(function(a1) end)
task.wait(9)
if _G.RB_T_farm_gather then pcall(task.cancel, _G.RB_T_farm_gather) _G.RB_T_farm_gather = nil end
_G.RB_CFG_GATHER_ON = false
local t = {}
local logs = (_G.RB and _G.RB.logs) or {}
for i = math.max(1, #logs - 8), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
_G.RB_CFG_NODE_KIND = "All"
local inv = {}
if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then inv[#inv + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end end
out.inv = table.concat(inv, ", ")
return out
