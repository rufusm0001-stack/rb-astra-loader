local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local Gather = RS.Remotes.Gather
local out = { ev = {} }
local conn = Gather.OnClientEvent:Connect(function(a1, a2, a3)
  if #out.ev < 12 then
    local s = tostring(a1)
    if a1 == "inv" then s = s .. ":" .. type(a2)
    elseif a1 == "toast" then s = s .. ":" .. tostring(a2)
    else s = s .. ":" .. tostring(a2) .. "," .. tostring(a3) end
    out.ev[#out.ev + 1] = s
  end
end)
local bag = _G.GatherBag
if type(bag) == "table" then
  out.bag_keys = {}
  for k, v in pairs(bag) do if #out.bag_keys < 10 then out.bag_keys[#out.bag_keys + 1] = tostring(k) .. "=" .. (type(v) == "table" and "{" .. #v .. "}" or tostring(v)) end end
end
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local ch = p.Character
if ch then
  out.carry = ch:GetAttribute("Carrying")
  out.held = ch:GetAttribute("Held")
  out.attack = ch:GetAttribute("AttackUntil")
end
local best, bestd = nil, 1e9
if r then
  for id, v in pairs(PN.live) do
    if v.node and v.node.kind == "tree" then
      local d = (v.node.cf.Position - r.Position).Magnitude
      if d < bestd then bestd, best = d, v end
    end
  end
end
if best and r then
  local pos = best.node.cf.Position
  r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + best.node.cf.LookVector * 2.5, pos)
  task.wait(0.2)
  for i = 1, 6 do
    pcall(function() Gather:FireServer("hit", best.node.id, 11) end)
    task.wait(0.35)
  end
  out.alive = PN.live[best.node.id] ~= nil
end
task.wait(0.4)
conn:Disconnect()
return out
