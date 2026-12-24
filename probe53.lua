local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local Gather = RS.Remotes.Gather
local out = {}
local drops = workspace:FindFirstChild("Drops")
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
if drops and r then
  local d = nil
  for _, x in ipairs(drops:GetChildren()) do if x:IsA("BasePart") then d = x break end end
  if d then
    r.CFrame = CFrame.new(d.Position + Vector3.new(0, 3, 0))
    task.wait(0.2)
    pcall(function() Gather:FireServer("take", d) end)
    task.wait(0.7)
  end
end
local bag = _G.GatherBag
out.type = type(bag)
if type(bag) == "table" then
  out.n = 0
  out.sample = {}
  for k, v in pairs(bag) do
    out.n = out.n + 1
    if #out.sample < 8 then out.sample[#out.sample + 1] = tostring(k) .. ":" .. type(v) .. (type(v) == "table" and ("{" .. #v .. "}") or ("=" .. tostring(v))) end
  end
end
return out
