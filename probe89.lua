local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { steps = {} }
local function log(...) out.steps[#out.steps + 1] = table.concat({ ... }, " ") end
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local function invCount(key)
  local total = 0
  if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" and tostring(e.key) == key then total = total + (tonumber(e.n) or 0) end end end
  return total
end
local smelt, hammer
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and d.Enabled and r then
    local at = string.lower(tostring(d.ActionText or ""))
    local pos = posOf(d)
    if pos and (at == "smelt" or at == "hammer") then
      local dist = (pos - r.Position).Magnitude
      if at == "smelt" and (not smelt or dist < smelt.dist) then smelt = { p = d, pos = pos, dist = dist } end
      if at == "hammer" and (not hammer or dist < hammer.dist) then hammer = { p = d, pos = pos, dist = dist } end
    end
  end
end
out.smelt = smelt and (math.floor(smelt.dist) .. "m hold=" .. tostring(smelt.p.HoldDuration) .. " obj=" .. tostring(smelt.p.ObjectText)) or "none"
out.hammer = hammer and (math.floor(hammer.dist) .. "m hold=" .. tostring(hammer.p.HoldDuration)) or "none"
out.invStart = "IronOre=" .. tostring(invCount("IronOre")) .. " IronIngot=" .. tostring(invCount("IronIngot")) .. " CopperOre=" .. tostring(invCount("CopperOre"))
local function forgeOf(pr)
  local f = pr
  for _ = 1, 9 do
    f = f.Parent
    if not f then return nil end
    if f:GetAttribute("AnvilHits") ~= nil or f:GetAttribute("AnvilHot") ~= nil or string.find(string.lower(f.Name), "forge") then return f end
  end
end
if smelt then
  local f = forgeOf(smelt.p)
  out.forge = f and f.Name or "nil"
  if f then
    local a = {}
    for k, v in pairs(f:GetAttributes()) do if #a < 18 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end
    out.forgeAttrs = table.concat(a, ",")
  end
  if r then r.CFrame = CFrame.new(smelt.pos + Vector3.new(0, 3, 0)); task.wait(0.3) end
  pcall(fireproximityprompt, smelt.p)
  log("fired smelt")
  for i = 1, 6 do
    task.wait(0.5)
    local a2 = {}
    if f then for _, k in ipairs({ "AnvilHot", "AnvilHits", "Work", "Lit", "Burn", "AnvilBy", "AnvilMetal", "WorkOre" }) do local v = f:GetAttribute(k) if v ~= nil then a2[#a2 + 1] = k .. "=" .. tostring(v) end end end
    log("t+" .. tostring(i * 0.5) .. " " .. table.concat(a2, ","))
  end
  out.invAfterSmelt = "IronOre=" .. tostring(invCount("IronOre")) .. " IronIngot=" .. tostring(invCount("IronIngot")) .. " CopperOre=" .. tostring(invCount("CopperOre"))
end
if hammer then
  if r then r.CFrame = CFrame.new(hammer.pos + Vector3.new(0, 3, 0)); task.wait(0.3) end
  local fm = forgeOf(hammer.p)
  out.anvilModel = fm and fm.Name or "nil"
  local a = {}
  if fm then for k, v in pairs(fm:GetAttributes()) do if #a < 18 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end end
  out.anvilAttrs = table.concat(a, ",")
  for i = 1, 12 do
    pcall(fireproximityprompt, hammer.p)
    task.wait(0.45)
    local v = fm and fm:GetAttribute("AnvilHits") or nil
    local hot = fm and fm:GetAttribute("AnvilHot") or nil
    if i <= 6 or i == 12 then log("hammer" .. i .. " hits=" .. tostring(v) .. " hot=" .. tostring(hot)) end
    if invCount("IronIngot") > 0 then log("ingot at hammer" .. i) break end
  end
end
out.invEnd = "IronOre=" .. tostring(invCount("IronOre")) .. " IronIngot=" .. tostring(invCount("IronIngot")) .. " CopperIngot=" .. tostring(invCount("CopperIngot"))
return out
