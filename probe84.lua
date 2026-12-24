local p = game:GetService("Players").LocalPlayer
local Planet = require(game:GetService("ReplicatedStorage").Shared.Planet)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { samples = {} }
local pl = Planet.list[2]
local dir = pl.spawn.Unit
local target = pl.center + dir * (pl.radius + 30)
out.target = tostring(target)
r.CFrame = CFrame.new(target)
for i = 1, 8 do
  task.wait(0.25)
  local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  out.samples[#out.samples + 1] = rr and string.format("%.0f", (rr.Position - target).Magnitude) or "nochar"
end
local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
out.endPos = rr and tostring(rr.Position) or "nil"
return out
