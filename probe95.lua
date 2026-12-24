local p = game:GetService("Players").LocalPlayer
local out = { samples = {}, logs = {} }
out.gearAlive = _G.RB_T_gear_auto ~= nil
out.gatherAlive = _G.RB_T_farm_gather ~= nil
out.tier = tostring(_G.RB_CFG_GEAR_TIER)
out.travel = tostring(_G.RB_CFG_TRAVEL)
local function pos()
  local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  return r and r.Position or nil
end
local start = pos()
for i = 1, 24 do
  task.wait(0.3)
  local cur = pos()
  if cur and i % 3 == 0 then
    out.samples[#out.samples + 1] = string.format("t=%.1f pos=%.0f,%.0f,%.0f", i * 0.3, cur.X, cur.Y, cur.Z)
  end
end
local logs = (_G.RB and _G.RB.logs) or {}
for i = math.max(1, #logs - 28), #logs do out.logs[#out.logs + 1] = tostring(logs[i]) end
out.logs = table.concat(out.logs, " | ")
local inv = {}
if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then inv[#inv + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end end
out.inv = table.concat(inv, ", ")
local cur = pos()
if cur then
  local drops = workspace:FindFirstChild("Drops")
  local near = {}
  if drops then
    for _, d in ipairs(drops:GetChildren()) do
      local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
      if part then
        local dist = (part.Position - cur).Magnitude
        if dist < 90 then near[#near + 1] = d.Name .. "@" .. math.floor(dist) end
      end
    end
  end
  table.sort(near)
  out.nearDrops = table.concat(near, ", ")
end
out.carry = tostring(p.Character and p.Character:GetAttribute("Carrying"))
out.held = tostring(p.Character and p.Character:GetAttribute("Held"))
out.aliveEnd = _G.RB_T_gear_auto ~= nil
return out
