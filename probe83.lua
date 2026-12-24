local p = game:GetService("Players").LocalPlayer
local Planet = require(game:GetService("ReplicatedStorage").Shared.Planet)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { samples = {} }
if not r then return { err = "no char" } end
out.start = tostring(r.Position)
out.inmenu = tostring(p:GetAttribute("InMenu"))
local pl = Planet.list[5]
local dir = pl.spawn.Unit
local target = pl.center + dir * (pl.radius + 30)
out.target = tostring(target)
r.CFrame = CFrame.new(target)
for i = 1, 8 do
  task.wait(0.25)
  local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  if rr then
    out.samples[#out.samples + 1] = string.format("%.0f", (rr.Position - target).Magnitude)
  else
    out.samples[#out.samples + 1] = "nochar"
  end
end
local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
out.endPos = rr and tostring(rr.Position) or "nil"
out.health = p.Character and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health or -1
return out
