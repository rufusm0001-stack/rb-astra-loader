local out = {}
local found = {}
for _, d in ipairs(workspace:GetDescendants()) do
  local n = string.lower(d.Name)
  if n:find("tree") or n:find("pine") or n:find("oak") or n:find("fir") or n:find("spruce") or n:find("bush") or n:find("plant") then
    if #found < 12 then found[#found + 1] = d.ClassName .. ":" .. d.Name .. "@" .. tostring(d.Parent and d.Parent.Name) end
  end
end
out.found = found
local pl = workspace:FindFirstChild("PlanetLife")
if pl then
  out.pl = {}
  out.pl_n = #pl:GetChildren()
  for i, c in ipairs(pl:GetChildren()) do
    if i <= 8 then out.pl[#out.pl + 1] = c.ClassName .. ":" .. c.Name end
  end
end
local drops = workspace:FindFirstChild("Drops")
out.drops = {}
if drops then
  out.drops_n = #drops:GetChildren()
  for i, d in ipairs(drops:GetChildren()) do
    if i <= 5 then
      local a = {}
      for k, v in pairs(d:GetAttributes()) do a[#a + 1] = k .. "=" .. tostring(v) end
      local extra = ""
      if d:IsA("BasePart") then
        extra = string.format(" size=%.1f,%.1f,%.1f canTouch=%s canCollide=%s", d.Size.X, d.Size.Y, d.Size.Z, tostring(d.CanTouch), tostring(d.CanCollide))
      end
      out.drops[#out.drops + 1] = d.ClassName .. ":" .. d.Name .. " kids=" .. #d:GetChildren() .. "" .. extra .. " attrs={" .. table.concat(a, ",") .. "}"
    end
  end
end
return out
