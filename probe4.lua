local p = game:GetService("Players").LocalPlayer
local hp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local trunks = {}
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("Model") and string.lower(d.Name):find("trunk") then
    trunks[#trunks + 1] = d.Name .. "(" .. #d:GetChildren() .. ")"
    if #trunks >= 8 then break end
  end
end
out.trunks = trunks
local t = workspace:FindFirstChild("Trunks926002")
if t then
  out.t_children = {}
  local n = 0
  for _, c in ipairs(t:GetChildren()) do
    n = n + 1
    if n <= 7 then
      local a = {}
      for k, v in pairs(c:GetAttributes()) do a[#a + 1] = k .. "=" .. tostring(v) end
      local parts = {}
      local pos = nil
      if c:IsA("Model") then
        if c.PrimaryPart then pos = c.PrimaryPart.Position end
        for _, x in ipairs(c:GetChildren()) do if #parts < 5 then parts[#parts + 1] = x.ClassName .. ":" .. x.Name end end
      elseif c:IsA("BasePart") then
        parts[1] = c.ClassName
        pos = c.Position
      else
        parts[1] = c.ClassName
      end
      out.t_children[#out.t_children + 1] = c.ClassName .. ":" .. c.Name .. " attrs={" .. table.concat(a, ",") .. "} kids={" .. table.concat(parts, ",") .. "} pos=" .. (pos and string.format("%.0f,%.0f,%.0f", pos.X, pos.Y, pos.Z) or "?")
    end
  end
end
if hp then
  out.near = {}
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("BasePart") then
      local dist = (d.Position - hp.Position).Magnitude
      if dist < 30 and #out.near < 12 then
        out.near[#out.near + 1] = d.ClassName .. ":" .. d.Name .. "@" .. tostring(d.Parent and d.Parent.Name) .. " d=" .. math.floor(dist)
      end
    end
  end
end
return out
