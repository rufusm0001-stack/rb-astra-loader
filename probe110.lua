local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { held = tostring(p.Character and p.Character:GetAttribute("Held")), alive = _G.RB_T_gear_auto ~= nil, pos = r and string.format("%.0f,%.0f,%.0f", r.Position.X, r.Position.Y, r.Position.Z) or "nil" }
if type(_G.RB_INV) == "table" then local t = {} for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end out.inv = table.concat(t, ", ") end
local best, bestd = nil, 1e9
if r then
  for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and m:GetAttribute("Blueprint") ~= true then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos then local d = (pos.Position - r.Position).Magnitude; if d < bestd then bestd, best = d, m end end
    end
  end
end
if best then
  local a = {}
  for k, v in pairs(best:GetAttributes()) do if #a < 18 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end
  out.forge = best.Name .. " d=" .. math.floor(bestd) .. " {" .. table.concat(a, ",") .. "}"
  local ps = {}
  for _, d2 in ipairs(best:GetDescendants()) do if d2:IsA("ProximityPrompt") then ps[#ps + 1] = tostring(d2.ActionText) .. ":en=" .. tostring(d2.Enabled) end end
  out.prompts = table.concat(ps, " | ")
end
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 8), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
