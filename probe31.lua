local p = game:GetService("Players").LocalPlayer
local out = {}
local shared = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
local mod = shared and shared:FindFirstChild("SpinTraits")
out.found = mod ~= nil
if mod then
  local ok, m = pcall(require, mod)
  if ok and type(m) == "table" then
    out.tiers = m.TIERS
    out.stops = m.AUTO and m.AUTO.stops
    local names = {}
    for k in pairs(m) do if #names < 20 then names[#names + 1] = tostring(k) end end
    out.keys = names
  else out.err = tostring(m):sub(1, 120) end
end
local c = p.Character
if c then
  out.attrs = {}
  for _, k in ipairs({ "Traits", "Gene", "PowerGene", "Strength", "RigScale", "LifeId", "LifeKind", "Gender", "FamilyName" }) do
    out.attrs[k] = c:GetAttribute(k)
  end
end
out.remotes = {}
for _, n in ipairs({ "Respawn", "SpinTraits", "Succession", "Jobs", "Crafting", "Container", "Combat", "Buildings", "TownHall", "Work" }) do
  local r = game:GetService("ReplicatedStorage").Remotes:FindFirstChild(n)
  out.remotes[n] = r and r.ClassName or "nil"
end
return out
