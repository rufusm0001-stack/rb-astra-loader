local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { samples = {} }
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "rock" and r then
    local cf = v.node.cf
    if typeof(cf) ~= "CFrame" then cf = nil end
    if cf then
      local d = (cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
end
out.rockDist = math.floor(bestd)
if best then
  local nid = best.node.id
  _G.RB_CFG_NODE_KIND = "rock"
  _G.RB_CFG_GATHER_DELAY = 180
  local spec
  for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
  if spec and spec.onEnable then
    local fn = loadstring(spec.onEnable)
    if fn then pcall(fn) end
    local prev = r.Position
    for i = 1, 16 do
      task.wait(0.2)
      local cur = p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character.HumanoidRootPart.Position
      if cur then
        if i <= 4 then out.samples[#out.samples + 1] = string.format("%.1f", (cur - prev).Magnitude) end
        prev = cur
      end
      if PN.live[nid] == nil then out.felledAtSec = i * 0.2 break end
    end
    if _G.RB_T_farm_gather then pcall(task.cancel, _G.RB_T_farm_gather) _G.RB_T_farm_gather = nil end
    out.dead = PN.live[nid] == nil
  end
end
return out
