local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
out.alive = _G.RB_T_gear_auto ~= nil
out.armourAlive = _G.RB_T_best_armour ~= nil
out.tier = tostring(_G.RB_CFG_GEAR_TIER)
out.job = tostring(p:GetAttribute("Job"))
out.pos = r and string.format("%.0f,%.0f,%.0f", r.Position.X, r.Position.Y, r.Position.Z) or "nil"
out.vel = r and string.format("%.0f,%.0f,%.0f", r.AssemblyLinearVelocity.X, r.AssemblyLinearVelocity.Y, r.AssemblyLinearVelocity.Z) or "nil"
if type(_G.RB_INV) == "table" then
  local t = {}
  for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end
  out.inv = table.concat(t, ", ")
end
if p.Character then
  local tools = {}
  for _, t in ipairs(p.Character:GetChildren()) do if t:IsA("Tool") then tools[#tools + 1] = "C:" .. t.Name end end
  local bp = p:FindFirstChild("Backpack")
  if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then tools[#tools + 1] = "B:" .. t.Name end end end
  out.tools = table.concat(tools, ", ")
  local a = {}
  for k, v in pairs(p.Character:GetAttributes()) do if #a < 20 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end
  out.cattrs = table.concat(a, ",")
end
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 26), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
