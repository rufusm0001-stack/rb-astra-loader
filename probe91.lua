local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { path = {} }
if not r then return { err = "no char" } end
local start = r.Position
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "gear_auto_tier" then spec = f break end end
local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
local minY, maxY = start.Y, start.Y
for i = 1, 30 do
  task.wait(0.2)
  local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  if rr then
    if rr.Position.Y < minY then minY = rr.Position.Y end
    if rr.Position.Y > maxY then maxY = rr.Position.Y end
    if i % 5 == 0 then out.path[#out.path + 1] = string.format("%.0f,%.0f,%.0f", rr.Position.X, rr.Position.Y, rr.Position.Z) end
  end
end
if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
out.yMinDev = math.floor((minY - start.Y) * 10) / 10
out.yMaxDev = math.floor((maxY - start.Y) * 10) / 10
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 8), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
