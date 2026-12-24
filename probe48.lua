local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local Gather = RS.Remotes.Gather
local out = {}
local function root() local c = p.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function nearestTree(r)
  local best, bestd = nil, 1e9
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local d = (v.node.cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
  return best
end
local powers = { 0, 1, 6, 7, 8, 10, 11, 15, 16, 22 }
for _, pw in ipairs(powers) do
  local r = root()
  if not r then break end
  local v = nearestTree(r)
  if not v then break end
  local pos = v.node.cf.Position
  r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + v.node.cf.LookVector * 2.5, pos)
  task.wait(0.2)
  for i = 1, 5 do
    pcall(function() Gather:FireServer("hit", v.node.id, pw) end)
    task.wait(0.3)
    if PN.live[v.node.id] == nil then break end
  end
  out[#out + 1] = tostring(pw) .. ":" .. (PN.live[v.node.id] == nil and "DEAD" or "alive")
end
return out
