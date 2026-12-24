local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local genv = getrenv()._G
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and (v.node.kind == "tree" or v.node.kind == "rock") and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if best then
  local nid = best.node.id
  out.node = best.node.kind .. ":" .. tostring(nid) .. " d=" .. math.floor(bestd)
  local pos = best.node.cf.Position
  local dummy = Instance.new("Part")
  dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
  dummy.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 1.5, pos + Vector3.new(0, 2, 0))
  dummy.Parent = workspace
  out.first = {}
  for i = 1, 30 do
    local ok, res = pcall(function() return genv.GatherHit(3, dummy) end)
    if i <= 3 then out.first[#out.first + 1] = tostring(ok) .. ":" .. tostring(res) end
    task.wait(0.12)
    if PN.live[nid] == nil then out.felledAt = i break end
  end
  out.dead = PN.live[nid] == nil
  dummy:Destroy()
end
return out
