local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local out = { events = {}, test = {} }
local conns = {}
table.insert(conns, RS.Remotes.Gather.OnClientEvent:Connect(function(a1, a2)
  if #out.events < 15 then out.events[#out.events + 1] = tostring(a1) .. ":" .. (type(a2) == "table" and ("table:" .. tostring(#a2)) or tostring(a2)):sub(1, 40) end
end))
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and v.node.kind == "tree" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
out.tree = best and best.node.id or nil
out.treeDist = math.floor(bestd)
if best and r then
  local pos = best.node.cf.Position
  r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + best.node.cf.LookVector * 2.2, pos)
  task.wait(0.25)
  local guis = {}
  for _, root in ipairs({ game:GetService("CoreGui"), p:FindFirstChild("PlayerGui") }) do
    for _, g in ipairs(root:GetChildren()) do
      if g:IsA("ScreenGui") and (string.find(g.Name, "RB") or string.find(g.Name, "Cinder") or string.find(g.Name, "Panel")) then
        guis[#guis + 1] = { g = g, en = g.Enabled }
        g.Enabled = false
      end
    end
  end
  out.guis = #guis
  task.wait(0.1)
  for i = 1, 4 do
    pcall(mouse1click)
    task.wait(0.45)
    local v = best.node.id and PN.live[best.node.id]
    out.test[#out.test + 1] = v and "alive" or "dead"
  end
  for _, x in ipairs(guis) do pcall(function() x.g.Enabled = x.en end) end
  out.dead = best.node.id and PN.live[best.node.id] == nil
end
local drops = workspace:FindFirstChild("Drops")
out.dropCount = drops and #drops:GetChildren() or -1
task.wait(0.6)
for _, c in ipairs(conns) do c:Disconnect() end
return out
