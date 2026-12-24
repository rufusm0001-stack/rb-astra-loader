local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local function attrs(inst)
  local t = {}
  for k, v in pairs(inst:GetAttributes()) do t[#t + 1] = tostring(k) .. "=" .. tostring(v) end
  return table.concat(t, ",")
end
out.pattrs0 = attrs(p)
out.cattrs0 = p.Character and attrs(p.Character) or "nil"
local Gather = RS.Remotes.Gather
pcall(function() Gather:FireServer("hold", "StonePickaxe") end)
task.wait(0.4)
out.heldAfterHold = tostring(p.Character and p.Character:GetAttribute("Held"))
pcall(function() Gather:FireServer("wear", "WoodenHelmet") end)
task.wait(0.6)
out.heldAfterWear = tostring(p.Character and p.Character:GetAttribute("Held"))
out.pattrs1 = attrs(p)
out.cattrs1 = p.Character and attrs(p.Character) or "nil"
if type(_G.RB_INV) == "table" then local t = {} for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end out.inv = table.concat(t, ", ") end
return out
