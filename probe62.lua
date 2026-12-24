local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local genv = getrenv()._G
local out = { ca = type(genv.CombatAttack), gh = type(genv.GatherHit) }
local ok, req = pcall(function() return require(RS.Shared:WaitForChild("Combat")) end)
if ok and type(req) == "table" then
  local ks = {}
  for k, v in pairs(req) do
    if type(v) == "number" and (string.upper(k):find("FIST") or string.find(k, "STEP") or k == "STRING" or k == "SWORD_STEP") then ks[#ks + 1] = k .. "=" .. v end
  end
  table.sort(ks); out.steps = table.concat(ks, ", ")
  local list = {}
  for k, v in pairs(req) do if type(v) == "table" and (k == "String" or k == "FistString" or k == "Heavy") then list[#list + 1] = k end end
  out.tables = table.concat(list, ",")
end
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
out.held = tostring(p.Character and p.Character:GetAttribute("Held"))
out.selected = tostring(genv.GatherSelected and genv.GatherSelected())
out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying"))
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and (v.node.kind == "tree" or v.node.kind == "rock") and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if best and r then
  out.node = best.node.kind .. ":" .. tostring(best.node.id) .. " d=" .. math.floor(bestd)
  local pos = best.node.cf.Position
  r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 2.2, pos)
  task.wait(0.25)
  local evs = {}
  local c = RS.Remotes.Gather.OnClientEvent:Connect(function(a1, a2) if #evs < 8 then evs[#evs + 1] = tostring(a1) .. ":" .. tostring(a2):sub(1, 16) end end)
  out.calls = {}
  for i = 1, 6 do
    local okc, resc = pcall(function() return genv.CombatAttack() end)
    out.calls[#out.calls + 1] = tostring(okc) .. ":" .. tostring(resc) .. (PN.live[best.node.id] and "/A" or "/D")
    task.wait(0.45)
    if not PN.live[best.node.id] then break end
  end
  task.wait(0.5)
  c:Disconnect()
  out.evs = evs
  out.dead = PN.live[best.node.id] == nil
end
return out
