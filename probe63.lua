local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local genv = getrenv()._G
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { gh = type(genv.GatherHit), ca = type(genv.CombatAttack), gu = type(genv.GatherUse), fu = type(fireproximityprompt) }
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and v.node.kind == "tree" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if best then
  local nid = best.node.id
  out.tree = tostring(nid) .. " d=" .. math.floor(bestd)
  local pos = best.node.cf.Position
  local cf = CFrame.lookAt(pos + Vector3.new(0, 2, 0), pos)
  local t0 = os.clock()
  local hits = 0
  for i = 1, 30 do
    local ok, res = pcall(function() return genv.GatherHit(3, cf) end)
    hits = hits + 1
    task.wait(0.12)
    if PN.live[nid] == nil then out.felledAt = i break end
  end
  out.hits = hits
  out.dead = PN.live[nid] == nil
  out.took = os.clock() - t0
  -- try take a drop near node
  task.wait(0.4)
  local drops = workspace:FindFirstChild("Drops")
  if drops then
    local dn, dd = nil, 1e9
    for _, d in ipairs(drops:GetChildren()) do
      local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
      if part then local dist = (part.Position - pos).Magnitude if dist < dd then dd, dn = dist, d end end
    end
    if dn and dd < 40 then
      out.drop = dn.Name .. " d=" .. math.floor(dd)
      local before = #drops:GetChildren()
      pcall(function() RS.Remotes.Gather:FireServer("take", dn) end)
      task.wait(0.4)
      out.dropsDelta = before - #drops:GetChildren()
    end
  end
end
return out
