local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
out.gearAlive = _G.RB_T_gear_auto ~= nil
out.gatherAlive = _G.RB_T_farm_gather ~= nil
out.tier = tostring(_G.RB_CFG_GEAR_TIER)
out.job = tostring(p:GetAttribute("Job"))
out.held = tostring(p.Character and p.Character:GetAttribute("Held"))
out.pos = r and string.format("%.0f,%.0f,%.0f", r.Position.X, r.Position.Y, r.Position.Z) or "nil"
out.runners = _G.RB_GEAR_RUNNERS and #_G.RB_GEAR_RUNNERS or -1
if type(_G.RB_INV) == "table" then local t = {} for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end out.inv = table.concat(t, ", ") end
local b = {}
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and (string.find(string.lower(m.Name), "blacksmith", 1, true) or string.find(string.lower(m.Name), "craftingtable", 1, true) or string.find(string.lower(m.Name), "forge", 1, true)) then
    if m:GetAttribute("Blueprint") ~= true and #b < 8 then b[#b + 1] = m.Name .. " Lv" .. tostring(m:GetAttribute("Level")) .. " Lit=" .. tostring(m:GetAttribute("Lit")) end
  end
end
out.buildings = table.concat(b, " | ")
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 24), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
