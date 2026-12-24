local p = game:GetService("Players").LocalPlayer
local out = {}
local mm = p.PlayerGui:FindFirstChild("MainMenu")
if mm then
  out.buttons = {}
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextButton") then
      local t = string.gsub(tostring(d.Text or ""), "%s+", "")
      if #t > 0 and #out.buttons < 20 then out.buttons[#out.buttons + 1] = t .. " [" .. d.Name .. "]" end
    end
  end
end
out.wait4 = p:GetAttribute("SpawnWait4")
out.wait3 = p:GetAttribute("SpawnWait3")
return out
