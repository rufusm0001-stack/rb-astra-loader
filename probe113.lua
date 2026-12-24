local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local drops = workspace:FindFirstChild("Drops")
local logDrop = nil
if drops then for _, d in ipairs(drops:GetChildren()) do if string.lower(d.Name) == "log" then logDrop = d break end end end
out.logDrop = logDrop and logDrop:IsA("BasePart") and "part" or (logDrop and logDrop.ClassName or "nil")
if logDrop then
  pcall(function() RS.Remotes.Gather:FireServer("take", logDrop) end)
  task.wait(0.5)
  out.afterTake = "Carrying=" .. tostring(p.Character:GetAttribute("Carrying")) .. " Held=" .. tostring(p.Character:GetAttribute("Held"))
end
-- find nearest forge feed prompt
local best, bestd, bestModel = nil, 1e9, nil
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and m:GetAttribute("Blueprint") ~= true then
    for _, d in ipairs(m:GetDescendants()) do
      if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then
        local pp = posOf(d)
        if pp and r then local dd = (pp - r.Position).Magnitude if dd < bestd then bestd, best, bestModel = dd, pp, m end end
      end
    end
  end
end
out.feedPrompt = best and (bestModel.Name .. " d=" .. math.floor(bestd)) or "none"
if best and r then
  local st = Vector3.new(best.X, best.Y + 3, best.Z)
  local cur = r.Position
  for i = 1, 6 do
    local np = cur:Lerp(st, i / 6)
    r.CFrame = CFrame.new(np)
    task.wait(0.06)
  end
  task.wait(0.2)
  local fp
  for _, d in ipairs(bestModel:GetDescendants()) do if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then fp = d end end
  out.feedEnabled = fp and tostring(fp.Enabled) or "nil"
  if fp then pcall(fireproximityprompt, fp) end
  task.wait(0.6)
  out.litAfter = tostring(bestModel:GetAttribute("Lit")) .. " Burn=" .. tostring(bestModel:GetAttribute("Burn"))
  local fp2 = bestModel:GetDescendants()
  for _, d in ipairs(fp2) do if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then out.feedObj = tostring(d.ObjectText) end end
  out.carryAfter = "Carrying=" .. tostring(p.Character:GetAttribute("Carrying")) .. " Held=" .. tostring(p.Character:GetAttribute("Held"))
end
return out
