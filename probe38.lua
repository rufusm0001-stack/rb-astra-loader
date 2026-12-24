local p = game:GetService("Players").LocalPlayer
local R = game:GetService("ReplicatedStorage").Remotes
local Container = R:FindFirstChild("Container")
local out = { events = {} }
local conn = Container.OnClientEvent:Connect(function(a1, a2, a3, a4)
  if #out.events < 10 then out.events[#out.events + 1] = tostring(a1) .. "|" .. tostring(a2) .. "|" .. tostring(a3) .. "|" .. tostring(a4) end
end)
local tries = { "s223", "s4", "x4", "sStorageBox223", "sTownHall", "s1", "x1", "s0" }
for _, id in ipairs(tries) do
  pcall(function() Container:FireServer("take", id, "*", "all") end)
  task.wait(0.25)
end
task.wait(0.6)
conn:Disconnect()
local b = workspace:FindFirstChild("Buildings")
local forge = b and b:FindFirstChild("Forge27")
if forge then
  local Build = R:FindFirstChild("Buildings")
  local id = forge:GetAttribute("Id")
  out.forge_before = forge:GetAttribute("HP")
  if Build and id then
    pcall(function() Build:FireServer("hit", id, 1) end)
    task.wait(0.5)
    out.forge_after1 = forge:GetAttribute("HP")
    pcall(function() Build:FireServer("hit", id, 1500) end)
    task.wait(0.5)
    out.forge_after2 = forge:GetAttribute("HP")
  end
end
return out
