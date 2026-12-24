local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local Gather = game:GetService("ReplicatedStorage").Remotes.Gather
local drops = workspace:FindFirstChild("Drops")
local out = {}
local function nearestTree(skip)
  local best, bestd, tid = nil, 1e9, nil
  if not h then return nil, nil end
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" and id ~= skip then
      local dist = (v.node.cf.Position - h.Position).Magnitude
      if dist < bestd then bestd, tid, best = dist, id, v end
    end
  end
  return best, tid
end
local t1, id1 = nearestTree(nil)
if t1 then
  h.CFrame = CFrame.new(t1.node.cf.Position + Vector3.new(0, 4, 0))
  task.wait(0.3)
  out.d1 = #drops:GetChildren()
  for i = 1, 25 do
    pcall(function() Gather:FireServer("hit", t1.node.id, 3) end)
    task.wait(0.35)
    if PN.live[id1] == nil then out.dead1 = i break end
  end
  out.alive1 = PN.live[id1] ~= nil
  out.d1a = #drops:GetChildren()
end
local t2, id2 = nearestTree(id1)
if t2 then
  h.CFrame = CFrame.new(t2.node.cf.Position + Vector3.new(0, 4, 0))
  task.wait(0.3)
  out.d2 = #drops:GetChildren()
  for i = 1, 5 do
    pcall(function() Gather:FireServer("hit", t2.node.id, 50) end)
    task.wait(0.7)
    if PN.live[id2] == nil then out.dead2 = i break end
  end
  out.alive2 = PN.live[id2] ~= nil
  out.d2a = #drops:GetChildren()
end
return out
