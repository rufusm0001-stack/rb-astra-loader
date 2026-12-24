local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { track = {}, near = {} }
local kinds = {}
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < 120 then kinds[v.node.kind] = (kinds[v.node.kind] or 0) + 1 end
  end
end
for k, n in pairs(kinds) do out.near[#out.near + 1] = k .. ":" .. n end
table.sort(out.near)
-- nearest node regardless kind
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
out.nearest = best and (best.node.kind .. " d=" .. math.floor(bestd)) or "none"
_G.RB_CFG_NODE_KIND = "All"
_G.RB_CFG_GATHER_DELAY = 200
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
local start = r.Position
local inv0 = {}
if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then inv0[e.key] = (inv0[e.key] or 0) + (e.n or 0) end end end
for i = 1, 28 do
  task.wait(0.25)
  local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  if i % 4 == 0 and rr then
    out.track[#out.track + 1] = string.format("pos=%.0f,%.0f,%.0f moved=%.0f", rr.Position.X, rr.Position.Y, rr.Position.Z, (rr.Position - start).Magnitude)
  end
end
if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
local inv1 = {}
if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then inv1[e.key] = (inv1[e.key] or 0) + (e.n or 0) end end end
local diff = {}
for k, v in pairs(inv1) do if v ~= (inv0[k] or 0) then diff[#diff + 1] = k .. ":" .. tostring(inv0[k] or 0) .. "->" .. tostring(v) end end
out.invDiff = table.concat(diff, ", ")
local logs = (_G.RB and _G.RB.logs) or {}
local lt = {}
for i = math.max(1, #logs - 6), #logs do lt[#lt + 1] = tostring(logs[i]) end
out.logs = table.concat(lt, " | ")
out.deadNearest = best and (PN.live[best.node.id] == nil) or false
_G.RB_CFG_NODE_KIND = "All"
return out
