local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local gg = getrenv()._G
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { stages = {} }
if not r then return { err = "no char" } end
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "tree" then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if not best then return { err = "no tree" } end
local nid, npos = best.node.id, best.node.cf.Position
local dummy = Instance.new("Part")
dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
dummy.CFrame = CFrame.lookAt(npos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 1.5, npos + Vector3.new(0, 2, 0))
dummy.Parent = workspace
local dir = Vector3.new(r.Position.X - npos.X, 0, r.Position.Z - npos.Z)
if dir.Magnitude < 0.1 then dir = best.node.cf.LookVector end
dir = dir.Unit
for _, dist in ipairs({ 30, 24, 18, 14, 10, 6, 3 }) do
  if PN.live[nid] == nil then break end
  local st = npos + dir * dist
  r.CFrame = CFrame.lookAt(Vector3.new(st.X, npos.Y + 3, st.Z), npos)
  task.wait(0.1)
  for i = 1, 12 do
    if PN.live[nid] == nil then break end
    pcall(gg.GatherHit, 3, dummy)
    task.wait(0.035)
  end
  out.stages[#out.stages + 1] = dist .. ":" .. (PN.live[nid] == nil and "DEAD" or "alive")
end
out.dead = PN.live[nid] == nil
dummy:Destroy()
return out
