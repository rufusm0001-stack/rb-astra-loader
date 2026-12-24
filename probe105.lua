local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { tables = {} }
out.alive = _G.RB_T_gear_auto ~= nil
out.pos = r and string.format("%.0f,%.0f,%.0f", r.Position.X, r.Position.Y, r.Position.Z) or "nil"
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 14), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
local list = {}
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "craftingtable", 1, true) then
    local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
    if pos and r then
      local a = {}
      for k, v in pairs(m:GetAttributes()) do if #a < 12 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end
      list[#list + 1] = { d = (pos.Position - r.Position).Magnitude, txt = m.Name .. " d=" .. math.floor((pos.Position - r.Position).Magnitude) .. " {" .. table.concat(a, ",") .. "}" }
    end
  end
end
table.sort(list, function(a, b) return a.d < b.d end)
for i = 1, math.min(4, #list) do out.tables[#out.tables + 1] = list[i].txt end
return out
