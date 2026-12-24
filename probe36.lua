local p = game:GetService("Players").LocalPlayer
local out = {}
local function findBtn(want)
  local mm = p.PlayerGui:FindFirstChild("MainMenu")
  if not mm then return nil end
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextButton") and d.Visible then
      local t = string.gsub(tostring(d.Text or ""), "%s+", "")
      if t == want then return d end
    end
  end
end
local b = findBtn("ENTER") or findBtn("PLAY")
out.first = b and string.gsub(b.Text, "%s+", "")
if b then pcall(function() firesignal(b.Activated) end) end
task.wait(2.5)
local b2 = findBtn("ENTER")
out.second = b2 and "ENTER" or "none"
if b2 then pcall(function() firesignal(b2.Activated) end) end
task.wait(4)
out.inmenu = p:GetAttribute("InMenu")
out.char = p.Character and p.Character:GetFullName()
if p.Character then out.life = p.Character:GetAttribute("LifeId") end
return out
