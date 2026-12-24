local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { pos = r and tostring(r.Position) }
local drops = workspace:FindFirstChild("Drops")
local dn, dd = nil, 1e9
if drops and r then
  for _, d in ipairs(drops:GetChildren()) do
    local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
    if part then local dist = (part.Position - r.Position).Magnitude if dist < dd then dd, dn = dist, d end end
  end
end
out.drop = dn and (dn.Name .. " d=" .. math.floor(dd)) or "none"
if dn and r and dd < 500 then
  local part = dn:IsA("BasePart") and dn or (dn.PrimaryPart or dn:FindFirstChildWhichIsA("BasePart"))
  r.CFrame = CFrame.new(part.Position + Vector3.new(0, 3, 0))
  task.wait(0.12)
  pcall(function() RS.Remotes.Gather:FireServer("take", dn) end)
  task.wait(1.0)
end
out.invType = type(_G.RB_INV)
out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying"))
-- nearest upgrade prompt dist anywhere
local best, bestd = nil, 1e9
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and d.Enabled and string.lower(tostring(d.ActionText or "")):find("upgrade to lv") then
    local par = d.Parent
    local pos = par and par:IsA("BasePart") and par.Position
    if pos and r then local dist = (pos - r.Position).Magnitude if dist < bestd then bestd, best = dist, d end end
  end
end
out.upg = best and (tostring(best.ActionText) .. " d=" .. math.floor(bestd)) or "none"
if type(_G.RB_INV) == "table" then
  local t = {}
  for k, v in pairs(_G.RB_INV) do
    if type(v) == "table" then
      local s = {}
      for k2, v2 in pairs(v) do
        if #s < 6 then s[#s + 1] = tostring(k2) .. "/" .. (type(v2) == "table" and (tostring(v2.key) .. ":" .. tostring(v2.n)) or tostring(v2)) end
      end
      t[#t + 1] = tostring(k) .. "={" .. table.concat(s, ",") .. "}"
    else t[#t + 1] = tostring(k) .. "=" .. tostring(v) end
  end
  out.inv = table.concat(t, " | ")
end
return out
