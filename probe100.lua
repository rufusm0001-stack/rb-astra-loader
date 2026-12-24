local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local gg = getrenv()._G
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
if not r or type(gg.GatherHit) ~= "function" then return { err = "no char/gh" } end
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node and v.node.kind == "tree" then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if not best then return { err = "no tree" } end
local nid = best.node.id
local pos = best.node.cf.Position
local dummy = Instance.new("Part")
dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
dummy.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 1.5, pos + Vector3.new(0, 2, 0))
dummy.Parent = workspace
local t0 = os.clock()
local hits = 0
for i = 1, 60 do
  if PN.live[nid] == nil then break end
  pcall(gg.GatherHit, 3, dummy)
  hits = hits + 1
  task.wait(0.03)
end
out.dist = math.floor(bestd)
out.hits = hits
out.time = math.floor((os.clock() - t0) * 100) / 100
out.dead = PN.live[nid] == nil
dummy:Destroy()
return out
