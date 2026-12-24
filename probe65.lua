local p = game:GetService("Players").LocalPlayer
local out = { attrs = {}, btns = {}, nations = {} }
for _, k in ipairs({ "Nation", "Placed", "InMenu", "Gender", "SpawnWait1", "SpawnWait2", "SpawnWait3", "SpawnWait4", "PickRefused", "PickRefusedWhy", "Transition", "Rejoin", "Job", "SpinTraits", "Name" }) do
  local ok, v = pcall(function() return p:GetAttribute(k) end)
  out.attrs[k] = tostring(v) .. (type(v) == "number" and (" (d=" .. tostring(math.floor(v - workspace:GetServerTimeNow())) .. ")") or "")
end
local pg = p:FindFirstChild("PlayerGui")
for _, g in ipairs(pg:GetChildren()) do
  if g:IsA("ScreenGui") and (string.find(string.lower(g.Name), "menu") or string.find(string.lower(g.Name), "main") or string.find(string.lower(g.Name), "play") or g:FindFirstChild("Test", true)) then
    out.gui = tostring(g.Name) .. " en=" .. tostring(g.Enabled)
    for _, d in ipairs(g:GetDescendants()) do
      if d:IsA("TextButton") and #out.btns < 30 then
        out.btns[#out.btns + 1] = string.gsub(tostring(d.Text or ""), "%s+", "") .. "|vis=" .. tostring(d.Visible) .. "|abs=" .. tostring(d.AbsolutePosition)
      end
    end
  end
end
local nf = game:GetService("ReplicatedStorage"):FindFirstChild("Nations") or workspace:FindFirstChild("Nations")
if not nf then
  -- find in workspace
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("Folder") and string.lower(d.Name) == "nations" then nf = d break end
  end
end
if nf then
  for _, n in ipairs(nf:GetChildren()) do
    if #out.nations < 8 then out.nations[#out.nations + 1] = n.Name .. ":" .. tostring(n:GetAttribute("Name")) .. ":planet=" .. tostring(n:GetAttribute("Planet")) end
  end
end
return out
