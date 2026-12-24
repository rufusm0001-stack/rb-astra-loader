local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { forges = {} }
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local list = {}
for _, m in ipairs(workspace:GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "forge") then
    local pos = m:GetPivot().Position
    local dist = r and (pos - r.Position).Magnitude or 1e9
    list[#list + 1] = { m = m, d = dist }
  end
end
table.sort(list, function(a, b) return a.d < b.d end)
for i = 1, math.min(3, #list) do
  local m = list[i].m
  local ps = {}
  for _, d in ipairs(m:GetDescendants()) do
    if d:IsA("ProximityPrompt") then
      local pp = posOf(d)
      ps[#ps + 1] = tostring(d.Name) .. "|" .. tostring(d.ActionText) .. "|en=" .. tostring(d.Enabled) .. "|d=" .. tostring(pp and r and math.floor((pp - r.Position).Magnitude) or -1)
    end
  end
  out.forges[#out.forges + 1] = m.Name .. " modelDist=" .. math.floor(list[i].d) .. " {" .. table.concat(ps, ", ") .. "}"
end
out.pos = r and tostring(r.Position) or "nil"
local n = 0
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and string.find(string.lower(tostring(d.ActionText or "")), "smelt") then
    n = n + 1
    local pp = posOf(d)
    if n <= 4 then out["smelt" .. n] = tostring(d.Name) .. "|" .. tostring(d.ActionText) .. "|en=" .. tostring(d.Enabled) .. "|d=" .. tostring(pp and r and math.floor((pp - r.Position).Magnitude) or -1) end
  end
end
out.smeltTotal = n
return out
