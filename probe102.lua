local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local gg = getrenv()._G
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local used = {}
local out = {}
local function tryTree(label, waitS)
  local best, bestd = nil, 1e9
  for id, v in pairs(PN.live) do
    if type(v) == "table" and v.node and v.node.kind == "tree" and not used[id] then
      local d = (v.node.cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
  if not best then out[label] = "no tree" return end
  used[best.node.id] = true
  local nid = best.node.id
  local pos = best.node.cf.Position
  local dummy = Instance.new("Part")
  dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
  dummy.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 1.5, pos + Vector3.new(0, 2, 0))
  dummy.Parent = workspace
  local t0 = os.clock()
  local hits = 0
  for i = 1, 26 do
    if PN.live[nid] == nil then break end
    pcall(gg.GatherHit, 3, dummy)
    hits = hits + 1
    task.wait(waitS)
  end
  local dt = math.floor((os.clock() - t0) * 100) / 100
  local dead = PN.live[nid] == nil
  dummy:Destroy()
  out[label] = string.format("w=%.2f hits=%d time=%.2f dead=%s", waitS, hits, dt, tostring(dead))
end
tryTree("a", 0.11)
task.wait(0.3)
tryTree("b", 0.13)
task.wait(0.3)
tryTree("c", 0.16)
return out
