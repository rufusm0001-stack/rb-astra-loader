local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
if not r then return { err = "no char" } end
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local best, bestd = nil, 1e9
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("pick a job") then
    local pp = posOf(d)
    if pp then local dd = (pp - r.Position).Magnitude if dd < bestd then bestd, best = dd, d end end
  end
end
out.promptDist = best and math.floor(bestd) or -1
if best then
  local pp = posOf(best)
  r.CFrame = CFrame.new(Vector3.new(pp.X, pp.Y + 3, pp.Z))
  task.wait(0.3)
  local Jobs = game:GetService("ReplicatedStorage").Remotes.Jobs
  local evs = {}
  local c = game:GetService("ReplicatedStorage").Remotes.ServerNotice.OnClientEvent:Connect(function(a1, a2) if #evs < 5 then evs[#evs + 1] = tostring(a1) .. ":" .. tostring(a2) end end)
  pcall(function() Jobs:FireServer("take", "Warrior") end)
  task.wait(0.4)
  pcall(function() fireproximityprompt(best) end)
  task.wait(0.6)
  pcall(function() Jobs:FireServer("take", "Warrior") end)
  task.wait(1.0)
  c:Disconnect()
  out.evs = table.concat(evs, " | ")
end
out.job = tostring(p:GetAttribute("Job"))
return out
