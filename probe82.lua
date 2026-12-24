local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local out = { track = {} }
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "rock" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
out.rock = best and (tostring(best.node.id) .. " d=" .. math.floor(bestd)) or "none"
if best then
  local nid = best.node.id
  local npos = best.node.cf.Position
  _G.RB_CFG_NODE_KIND = "rock"
  _G.RB_CFG_GATHER_DELAY = 180
  local spec
  for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
  local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
  for i = 1, 10 do
    task.wait(0.5)
    local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    if rr then
      out.track[#out.track + 1] = string.format("d=%d alive=%s y=%.0f", math.floor((rr.Position - npos).Magnitude), tostring(PN.live[nid] ~= nil), rr.Position.Y)
    end
  end
  if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
  out.dead = PN.live[nid] == nil
end
_G.RB_CFG_NODE_KIND = "All"
return out
