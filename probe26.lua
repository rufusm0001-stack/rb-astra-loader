local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local drops = workspace:FindFirstChild("Drops")
local Gather = game:GetService("ReplicatedStorage").Remotes.Gather
if drops and h then
  local d = nil
  for _, x in ipairs(drops:GetChildren()) do if x:IsA("BasePart") then d = x break end end
  if d then
    out.db = #drops:GetChildren()
    h.CFrame = CFrame.new(d.Position + Vector3.new(0, 3, 0))
    task.wait(0.3)
    pcall(function() Gather:FireServer("take", d) end)
    task.wait(0.8)
    out.da = #drops:GetChildren()
    out.d_alive = d.Parent ~= nil
  end
end
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local best, bestd, tid = nil, 1e9, nil
if h then
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local dist = (v.node.cf.Position - h.Position).Magnitude
      if dist < bestd then bestd, tid, best = dist, id, v end
    end
  end
end
out.tid = tid
out.tdist = bestd and math.floor(bestd)
if best and h and drops then
  local pos = best.node.cf.Position
  h.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0))
  task.wait(0.3)
  out.d_before = #drops:GetChildren()
  pcall(function() Gather:FireServer("hit", best.node.id, 3) end)
  task.wait(1.0)
  out.still = PN.live[tid] ~= nil
  out.d_after = #drops:GetChildren()
end
return out
