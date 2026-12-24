local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local Gather = RS.Remotes.Gather
local out = {}
local function ch() return p.Character end
local function root() local c = ch(); return c and c:FindFirstChild("HumanoidRootPart") end
out.carry0 = ch() and ch():GetAttribute("Carrying")
pcall(function() Gather:FireServer("drop", true) end)
task.wait(0.8)
out.carry1 = ch() and ch():GetAttribute("Carrying")
local r = root()
local drops = workspace:FindFirstChild("Drops")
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
    out.d0 = drops and #drops:GetChildren() or -1
    for i = 1, 40 do
      pcall(function() Gather:FireServer("hit", best.node.id, 3) end)
      task.wait(0.22)
      if PN.live[best.node.id] == nil then out.died_at = i break end
    end
    out.alive = PN.live[best.node.id] ~= nil
    out.d1 = drops and #drops:GetChildren() or -1
  end
end
return out
