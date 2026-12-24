local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local drops = workspace:FindFirstChild("Drops")
local logDrop, ld = nil, 1e9
if drops and r then
  for _, d in ipairs(drops:GetChildren()) do
    if string.lower(d.Name) == "log" then
      local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
      if part then local dd = (part.Position - r.Position).Magnitude if dd < ld then ld, logDrop = dd, part end end
    end
  end
end
out.logDist = math.floor(ld)
if logDrop then
  local st = logDrop.Position + Vector3.new(0, 3, 0)
  local cur = r.Position
  for i = 1, 8 do r.CFrame = CFrame.new(cur:Lerp(st, i / 8)) task.wait(0.05) end
  task.wait(0.2)
  pcall(function() RS.Remotes.Gather:FireServer("take", logDrop) end)
  task.wait(0.6)
  out.afterTake = "Carrying=" .. tostring(p.Character:GetAttribute("Carrying")) .. " Held=" .. tostring(p.Character:GetAttribute("Held"))
  pcall(function() RS.Remotes.Gather:FireServer("hold", "Log") end)
  task.wait(0.4)
  out.afterHold = "Carrying=" .. tostring(p.Character:GetAttribute("Carrying")) .. " Held=" .. tostring(p.Character:GetAttribute("Held"))
end
if type(_G.RB_INV) == "table" then local t = {} for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end out.inv = table.concat(t, ", ") end
return out
