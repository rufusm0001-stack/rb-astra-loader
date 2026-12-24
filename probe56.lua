local p = game:GetService("Players").LocalPlayer
local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { firePrompt = type(fireproximityprompt), near = {}, stations = {}, drops = {} }
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") then
    local par = d.Parent
    local pos = par and par:IsA("BasePart") and par.Position
    local dist = root and pos and math.floor((pos - root.Position).Magnitude) or -1
    if dist >= 0 and dist < 300 then
      out.near[#out.near + 1] = string.format("%s|%s|dist=%d|parent=%s", d.Name, tostring(d.ActionText), dist, tostring(par and par.Name))
    end
  end
end
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("Model") and d:GetAttribute("Level") ~= nil then
    if #out.stations < 12 then
      local attrs = {}
      for k, v in pairs(d:GetAttributes()) do attrs[#attrs + 1] = k .. "=" .. tostring(v) end
      out.stations[#out.stations + 1] = d.Name .. " {" .. table.concat(attrs, ",") .. "}"
    end
  end
end
local drops = workspace:FindFirstChild("Drops")
if drops then for _, d in ipairs(drops:GetChildren()) do if #out.drops < 10 then out.drops[#out.drops + 1] = d.Name .. ":" .. d.ClassName end end end
out.pos = root and tostring(root.Position)
out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying")) .. "/held=" .. tostring(p.Character and p.Character:GetAttribute("Held"))
return out
