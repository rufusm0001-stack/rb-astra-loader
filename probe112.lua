local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { variants = {}, forges = {}, blacksmith = {} }
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and (v.node.kind == "ore" or v.node.kind == "crystal") then
    local key = v.node.kind .. ":" .. tostring(v.node.variant)
    out.variants[key] = (out.variants[key] or 0) + 1
  end
end
local drops = workspace:FindFirstChild("Drops")
local logDrops = 0
if drops then for _, d in ipairs(drops:GetChildren()) do if string.lower(d.Name) == "log" then logDrops = logDrops + 1 end end end
out.logDrops = logDrops
if r then
  for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and m:GetAttribute("Blueprint") ~= true then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos and #out.forges < 6 then
        local lit = m:GetAttribute("Lit"); local burn = m:GetAttribute("Burn")
        local pr = {}
        for _, d in ipairs(m:GetDescendants()) do if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then pr[#pr + 1] = tostring(d.ObjectText) end end
        out.forges[#out.forges + 1] = string.format("%s d=%d Lit=%s Burn=%s feed=%s", m.Name, math.floor((pos.Position - r.Position).Magnitude), tostring(lit), tostring(burn), table.concat(pr, ";"))
      end
    elseif m:IsA("Model") and string.find(string.lower(m.Name), "blacksmith", 1, true) and m:GetAttribute("Blueprint") ~= true then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos and #out.blacksmith < 4 then
        local up = {}
        for _, d in ipairs(m:GetDescendants()) do if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("upgrade") then up[#up + 1] = string.lower(tostring(d.ActionText)) .. " | " .. tostring(d.ObjectText) end end
        out.blacksmith[#out.blacksmith + 1] = string.format("%s d=%d Lv=%s upgrades=%s", m.Name, math.floor((pos.Position - r.Position).Magnitude), tostring(m:GetAttribute("Level")), table.concat(up, " || "))
      end
    end
  end
end
out.pattrs = { Job = tostring(p:GetAttribute("Job")), Nation = tostring(p:GetAttribute("Nation")) }
return out
