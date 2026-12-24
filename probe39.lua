local p = game:GetService("Players").LocalPlayer
local R = game:GetService("ReplicatedStorage").Remotes
local out = {}
local b = workspace:FindFirstChild("Buildings")
local sb = nil
if b then for _, c in ipairs(b:GetChildren()) do if string.find(c.Name, "StorageBox") then sb = c break end end end
local root = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
if sb and root then
  out.sb = sb.Name
  out.sb_id = sb:GetAttribute("Id")
  local cf = sb:GetAttribute("CF")
  if typeof(cf) == "CFrame" then root.CFrame = cf + Vector3.new(0, 5, 0) else
    local part = sb.PrimaryPart or sb:FindFirstChildWhichIsA("BasePart", true)
    if part then root.CFrame = part.CFrame + Vector3.new(0, 5, 0) end
  end
  task.wait(0.4)
  local Container = R:FindFirstChild("Container")
  out.events = {}
  local conn = Container.OnClientEvent:Connect(function(a1, a2, a3, a4)
    if #out.events < 6 then out.events[#out.events + 1] = tostring(a1) .. "|" .. tostring(a2) .. "|" .. tostring(a3) .. "|" .. tostring(a4) end
  end)
  for _, id in ipairs({ "s" .. tostring(out.sb_id), tostring(out.sb_id), "x" .. tostring(out.sb_id), "s" .. tostring(p.UserId) }) do
    pcall(function() Container:FireServer("take", id, "*", "all") end)
    task.wait(0.35)
  end
  task.wait(0.5)
  conn:Disconnect()
end
local Build = R:FindFirstChild("Buildings")
local forge = b and (b:FindFirstChild("Forge27") or b:FindFirstChildWhichIsA("Model"))
if forge then
  out.bname = forge.Name
  out.bid = forge:GetAttribute("Id")
  out.before = forge:GetAttribute("HP")
  if Build and out.bid then
    pcall(function() Build:FireServer("hit", out.bid, 10) end)
    task.wait(0.5)
    out.after = forge:GetAttribute("HP")
  end
end
return out
