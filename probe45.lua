local ok, C = pcall(require, game:GetService("ReplicatedStorage").Shared:WaitForChild("Combat"))
if not ok or type(C) ~= "table" then return { err = tostring(C) } end
local out = { steps = {} }
for k, v in pairs(C) do
  if type(v) == "number" then
    if #out.steps < 25 then out.steps[#out.steps + 1] = k .. "=" .. tostring(v) end
  elseif type(v) == "table" then
    if type(v.step) == "number" and #out.steps < 35 then out.steps[#out.steps + 1] = k .. ".step=" .. tostring(v.step) end
  end
end
local p = game:GetService("Players").LocalPlayer
local c = p.Character
if c then
  out.tools = {}
  for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") then out.tools[#out.tools + 1] = t.Name end end
  local bp = p:FindFirstChild("Backpack")
  if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") and #out.tools < 10 then out.tools[#out.tools + 1] = "bp:" .. t.Name end end end
  out.attack = c:GetAttribute("AttackUntil")
end
return out
