local p = game:GetService("Players").LocalPlayer
local out = {}
local c = p.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
out.before = { inmenu = p:GetAttribute("InMenu"), life = c and c:GetAttribute("LifeId"), hp = h and h.Health, gene = c and c:GetAttribute("Gene"), strength = c and c:GetAttribute("Strength") }
local R = game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Respawn")
pcall(function() R:FireServer() end)
task.wait(2)
out.after_respawn = { inmenu = p:GetAttribute("InMenu"), life = p.Character and p.Character:GetAttribute("LifeId"), samechar = (p.Character == c), dropping = p:GetAttribute("DroppingIn") }
local c2 = p.Character
if c2 == c then
  local h2 = c2:FindFirstChildOfClass("Humanoid")
  if h2 then pcall(function() h2.Health = 0 end) end
  task.wait(2)
  out.after_kill = { inmenu = p:GetAttribute("InMenu"), life = p.Character and p.Character:GetAttribute("LifeId"), samechar = (p.Character == c2), hp = p.Character and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health }
end
local names = {}
local pg = p:FindFirstChild("PlayerGui")
if pg then for _, g in ipairs(pg:GetChildren()) do if g:IsA("ScreenGui") and g.Enabled then names[#names + 1] = g.Name end end end
out.guis = names
return out
