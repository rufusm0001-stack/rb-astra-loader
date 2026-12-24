local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local attrs = {}
for k, v in pairs(p.Character:GetAttributes()) do if tostring(k):find("Carry") or tostring(k) == "Held" then attrs[#attrs + 1] = tostring(k) .. "=" .. tostring(v) end end
out.cattrs = table.concat(attrs, ",")
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local bp, bd, bm = nil, 1e9, nil
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and m:GetAttribute("Blueprint") ~= true then
    for _, d in ipairs(m:GetDescendants()) do
      if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then
        local pp = posOf(d)
        if pp and r then local dd = (pp - r.Position).Magnitude if dd < bd then bd, bp, bm = dd, pp, m end end
      end
    end
  end
end
out.feedDist = math.floor(bd)
if bp and r then
  local cur = r.Position
  local steps = math.ceil(bd / 15)
  for i = 1, steps do
    local np = cur:Lerp(Vector3.new(bp.X, bp.Y + 3, bp.Z), i / steps)
    r.CFrame = CFrame.new(np)
    task.wait(0.08)
  end
  task.wait(0.3)
  local fp
  for _, d in ipairs(bm:GetDescendants()) do if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then fp = d end end
  out.en = fp and tostring(fp.Enabled) or "nil"
  out.objBefore = fp and tostring(fp.ObjectText) or ""
  if fp then pcall(fireproximityprompt, fp) end
  task.wait(0.7)
  out.litAfter = tostring(bm:GetAttribute("Lit")) .. " Burn=" .. tostring(bm:GetAttribute("Burn"))
  out.objAfter = fp and tostring(fp.ObjectText) or ""
  out.carryAfter = "Carrying=" .. tostring(p.Character:GetAttribute("Carrying")) .. " CarryTop=" .. tostring(p.Character:GetAttribute("CarryTop"))
end
return out
