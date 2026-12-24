local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local Gather = RS.Remotes.Gather
local out = {}
local function root() local c = p.Character; return c and c:FindFirstChild("HumanoidRootPart") end
pcall(function() Gather:FireServer("drop", true) end)
task.wait(0.8)
local r = root()
if r then
  local best, bestd = nil, 1e9
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local d = (v.node.cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
  if best then
    local pos = best.node.cf.Position
    r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + best.node.cf.LookVector * 2.5, pos)
    task.wait(0.2)
    for i = 1, 80 do
      pcall(function() Gather:FireServer("hit", best.node.id, 3) end)
      task.wait(0.2)
      if PN.live[best.node.id] == nil then out.died = i break end
    end
    out.alive = PN.live[best.node.id] ~= nil
  end
end
return out
