local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local Gather = game:GetService("ReplicatedStorage").Remotes.Gather
local out = {}
local function nearestTree()
  local best, bestd, tid = nil, 1e9, nil
  if not h then return nil, nil, 1e9 end
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local dist = (v.node.cf.Position - h.Position).Magnitude
      if dist < bestd then bestd, tid, best = dist, id, v end
    end
  end
  return best, tid, bestd
end
local function hitTest(power, maxHits)
  local node, id = nearestTree()
  if not node then return -1 end
  h.CFrame = CFrame.new(node.node.cf.Position + Vector3.new(0, 4, 0))
  task.wait(0.25)
  local hits = 0
  for i = 1, maxHits do
    hits = hits + 1
    pcall(function() Gather:FireServer("hit", node.node.id, power) end)
    task.wait(0.4)
    if PN.live[id] == nil then break end
  end
  return hits
end
out.p3 = hitTest(3, 12)
out.p99 = hitTest(99, 5)
out.p500 = hitTest(500, 3)
return out
