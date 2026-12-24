local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local out = { ev = {} }
local function invCount(key)
  local inv = _G.RB_INV
  if type(inv) ~= "table" then return -1 end
  local total = 0
  for _, e in ipairs(inv) do
    if type(e) == "table" and tostring(e.key) == key then total = total + (tonumber(e.n) or 0) end
  end
  return total
end
out.before = invCount("CopperOre")
local Container = RS.Remotes.Container
local c = Container.OnClientEvent:Connect(function(a1, a2, a3, a4)
  if #out.ev < 10 then out.ev[#out.ev + 1] = tostring(a1) .. "|" .. tostring(a2) .. "|" .. tostring(a3) end
end)
pcall(function() Container:FireServer("take", "x522", "CopperOre", 1) end)
task.wait(1.2)
c:Disconnect()
out.after = invCount("CopperOre")
out.pos = tostring(p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character.HumanoidRootPart.Position)
return out
