local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local out = { ev = {}, inv = nil }
local conn = RS.Remotes.Gather.OnClientEvent:Connect(function(a1, a2)
  if a1 == "inv" then
    out.inv = a2
    return
  end
  if #out.ev < 20 then out.ev[#out.ev + 1] = tostring(a1) .. ":" .. tostring(type(a2) == "table" and ("tbl:" .. #a2) or a2):sub(1, 30) end
end)
-- find Test BindableFunction
local testFn
for _, root in ipairs({ game:GetService("CoreGui"), p:FindFirstChild("PlayerGui") }) do
  for _, g in ipairs(root:GetChildren()) do
    local f = g:FindFirstChild("Test", true)
    if f and f:IsA("BindableFunction") then testFn = f break end
  end
  if testFn then break end
end
out.hasTest = testFn ~= nil
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do
  if v.node and v.node.kind == "tree" and r then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < bestd then bestd, best = d, v end
  end
end
if best and r then
  local nid = best.node.id
  out.tree = tostring(nid)
  out.kind = best.node.kind
  local pos = best.node.cf.Position
  r.CFrame = CFrame.lookAt(pos + Vector3.new(0, 3, 0) + best.node.cf.LookVector * 2.2, pos)
  task.wait(0.3)
  local guis = {}
  for _, g in ipairs(game:GetService("CoreGui"):GetChildren()) do
    if g:IsA("ScreenGui") then guis[#guis + 1] = { g = g, en = g.Enabled }; g.Enabled = false end
  end
  for _, g in ipairs(p:FindFirstChild("PlayerGui"):GetChildren()) do
    if g:IsA("ScreenGui") and (string.find(g.Name, "RB") or string.find(g.Name, "Cinder")) then guis[#guis + 1] = { g = g, en = g.Enabled }; g.Enabled = false end
  end
  task.wait(0.1)
  out.track = {}
  for i = 1, 14 do
    pcall(mouse1click)
    task.wait(0.4)
    local alive = PN.live[nid] ~= nil
    local cr = testFn and select(2, pcall(function() return testFn:Invoke("cracks", nid) end))
    out.track[#out.track + 1] = tostring(alive and "A" or "D") .. "/" .. tostring(cr)
    if not alive then break end
  end
  out.dead = PN.live[nid] == nil
  for _, x in ipairs(guis) do pcall(function() x.g.Enabled = x.en end) end
  task.wait(0.7)
  local drops = workspace:FindFirstChild("Drops")
  local dn, dd = nil, 1e9
  if drops and r then
    for _, d in ipairs(drops:GetChildren()) do
      local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
      if part then
        local dist = (part.Position - r.Position).Magnitude
        if dist < dd then dd, dn = dist, d end
      end
    end
  end
  out.dropNear = dn and (dn.Name .. "|" .. dn.ClassName .. "|d=" .. math.floor(dd)) or "none"
  if dn then
    local d0 = #drops:GetChildren()
    pcall(function() RS.Remotes.Gather:FireServer("take", dn) end)
    task.wait(0.6)
    out.dropsBefore, out.dropsAfter = d0, #drops:GetChildren()
    out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying"))
  end
end
task.wait(0.4)
conn:Disconnect()
if type(out.inv) == "table" then
  local keys = {}
  for k, v in pairs(out.inv) do keys[#keys + 1] = tostring(k) .. "=" .. tostring(v) end
  out.inv = table.concat(keys, ",")
end
return out
