local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local Gather = RS.Remotes.Gather
local out = {}
local function root() local c = p.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local drops = workspace:FindFirstChild("Drops")
local r = root()
if not r then return { err = "no char" } end
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and v.node.kind == "tree" then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if not best then return { err = "no tree" } end
local node = best.node
out.id = tostring(node.id)
out.pos = string.format("%.0f,%.0f,%.0f", node.cf.Position.X, node.cf.Position.Y, node.cf.Position.Z)
out.d0 = drops and #drops:GetChildren() or -1
-- stand at 2.5 studs in front, looking at the tree
local pos = node.cf.Position
r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + node.cf.LookVector * 2.5, pos)
task.wait(0.3)
for i = 1, 14 do
  pcall(function() Gather:FireServer("hit", node.id, 3) end)
  task.wait(0.4)
end
out.d1 = drops and #drops:GetChildren() or -1
local cur = PN.live[node.id]
out.alive = cur ~= nil
if cur then
  out.keys = {}
  for k, v in pairs(cur) do if #out.keys < 8 then out.keys[#out.keys + 1] = tostring(k) .. ":" .. type(v) end end
end
out.dead = (cur == nil) and "yes" or "no"
return out
