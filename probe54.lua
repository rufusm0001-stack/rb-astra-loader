local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local out = {}
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
out.hasGatherHit = type(_G.GatherHit)
out.bagType = type(_G.GatherBag)
if type(_G.GatherBag) == "table" then
  out.bagK = {}
  for k, v in pairs(_G.GatherBag) do if #out.bagK < 10 then out.bagK[#out.bagK + 1] = tostring(k) .. ":" .. type(v) end end
end
-- container b-id test
local Container = RS.Remotes.Container
local evs = {}
local conn = Container.OnClientEvent:Connect(function(a1, a2, a3)
  if #evs < 12 then evs[#evs + 1] = tostring(a1) .. "|" .. tostring(a2) .. "|" .. tostring(a3) end
end)
for i = 1, 8 do
  local id = "b" .. tostring(300 + i)
  pcall(function() Container:FireServer("take", id, "*", "all") end)
  task.wait(0.15)
end
task.wait(0.4)
conn:Disconnect()
out.containerEvents = evs
-- GatherHit test on nearest tree
if r and type(_G.GatherHit) == "function" then
  local best, bestd = nil, 1e9
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local d = (v.node.cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
  if best then
    pcall(function() RS.Remotes.Gather:FireServer("drop", true) end)
    task.wait(0.5)
    local c0 = p.Character
    if c0 and (tonumber(c0:GetAttribute("Carrying")) or 0) > 0 then
      pcall(function() RS.Remotes.Gather:FireServer("drop", true) end)
      task.wait(0.5)
    end
    local pos = best.node.cf.Position
    r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + best.node.cf.LookVector * 2.5, pos)
    task.wait(0.2)
    local anim = RS.Remotes.AnimAction
    local target = CFrame.lookAt(r.Position, pos)
    for i = 1, 6 do
      pcall(function() anim:FireServer("ToolSwing") end)
      local ok, res = pcall(function() return _G.GatherHit(3, target) end)
      if i == 1 then out.ghResult = tostring(ok) .. ":" .. tostring(res) end
      task.wait(0.4)
      if PN.live[best.node.id] == nil then out.ghDied = i break end
    end
    out.ghAlive = PN.live[best.node.id] ~= nil
  end
end
return out
