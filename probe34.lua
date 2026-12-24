local p = game:GetService("Players").LocalPlayer
local out = {}
local mm = p.PlayerGui:FindFirstChild("MainMenu")
if mm then
  out.buttons = {}
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextButton") then
      local t = string.gsub(tostring(d.Text or ""), "%s+", "")
      if #t > 0 and #out.buttons < 15 then out.buttons[#out.buttons + 1] = t .. " [" .. d.Name .. "]" end
    end
  end
  out.labels = {}
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextLabel") then
      local t = string.gsub(tostring(d.Text or ""), "%s+", "")
      if #t > 0 and #t < 40 and #out.labels < 15 then out.labels[#out.labels + 1] = t end
    end
  end
end
out.attrs = {}
for k, v in pairs(p:GetAttributes()) do if #out.attrs < 20 then out.attrs[#out.attrs + 1] = k .. "=" .. tostring(v) end end
return out
