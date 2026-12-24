local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { ys = {} }
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "rock" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
out.rockDist = math.floor(bestd)
if best and r then
  local nid = best.node.id
  local npos = best.node.cf.Position
  _G.RB_CFG_NODE_KIND = "rock"
  _G.RB_CFG_GATHER_DELAY = 180
  local spec
  for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
  if spec then
    local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
    local start = r.Position
    local minY, maxY = start.Y, start.Y
    for i = 1, 18 do
      task.wait(0.15)
      local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
      if rr then
        if rr.Position.Y < minY then minY = rr.Position.Y end
        if rr.Position.Y > maxY then maxY = rr.Position.Y end
      end
      if PN.live[nid] == nil then out.fellAt = i * 0.15 break end
    end
    local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    if rr then
      out.endDistToRock = math.floor((rr.Position - npos).Magnitude)
      out.yMinusStart = math.floor((rr.Position.Y - start.Y) * 10) / 10
      out.maxYDev = math.floor((maxY - start.Y) * 10) / 10
      out.minYDev = math.floor((minY - start.Y) * 10) / 10
    end
    if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
    out.dead = PN.live[nid] == nil
  end
end
_G.RB_CFG_NODE_KIND = "All"
return out
