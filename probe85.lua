local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { track = {} }
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "tree" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
out.tree = best and (tostring(best.node.id) .. " d=" .. math.floor(bestd)) or "none"
if best then
  local nid = best.node.id
  local npos = best.node.cf.Position
  local drops = workspace:FindFirstChild("Drops")
  local function nearCount()
    local n = 0
    if drops then for _, d in ipairs(drops:GetChildren()) do local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart"))) if part and (part.Position - npos).Magnitude < 80 then n = n + 1 end end end
    return n
  end
  out.dropsBefore = nearCount()
  _G.RB_CFG_NODE_KIND = "tree"
  _G.RB_CFG_GATHER_DELAY = 200
  local spec
  for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_auto_gather" then spec = f break end end
  if spec then
    local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
    for i = 1, 24 do
      task.wait(0.25)
      local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
      if PN.live[nid] == nil and not out.deadAt then out.deadAt = i * 0.25 end
      local alive = PN.live[nid] ~= nil
      if i % 4 == 0 then out.track[#out.track + 1] = string.format("d=%d alive=%s drops=%d", rr and math.floor((rr.Position - npos).Magnitude) or -1, tostring(alive), nearCount()) end
    end
    if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
    out.dead = PN.live[nid] == nil
    out.dropsAfter = nearCount()
  end
end
_G.RB_CFG_NODE_KIND = "All"
return out
