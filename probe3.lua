local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
local out = {}
local function attrs(o) local t = {} for k, v in pairs(o:GetAttributes()) do t[#t + 1] = k .. "=" .. tostring(v) end return t end
out.ac = p.Character and attrs(p.Character) or {}
local hasTree = {}
for _, d in ipairs(workspace:GetDescendants()) do
  local n = string.lower(d.Name)
  if n:find("tree") or n:find("trunk") or n:find("stump") then
    if #hasTree < 6 then hasTree[#hasTree + 1] = d.ClassName .. ":" .. d.Name .. "@" .. tostring(d.Parent and d.Parent.Name) end
  end
end
out.trees = hasTree
if h then
  local old = p:GetAttribute("MoveSpeed")
  p:SetAttribute("MoveSpeed", 60)
  task.wait(0.7)
  out.ms_attr = h.WalkSpeed
  p:SetAttribute("MoveSpeed", old)
  task.wait(0.2)
  out.ms_restored = h.WalkSpeed
  local RS = game:GetService("RunService")
  local c = RS.Heartbeat:Connect(function() h.WalkSpeed = 80; h.UseJumpPower = true; h.JumpPower = 200 end)
  task.wait(1.0)
  out.wsl = h.WalkSpeed
  out.jpl = h.JumpPower
  c:Disconnect()
  h.WalkSpeed = 16
  h.JumpPower = 50
end
return out
