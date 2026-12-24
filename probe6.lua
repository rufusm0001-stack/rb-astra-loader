local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
local pl = workspace:FindFirstChild("PlanetLife")
if pl then
  out.pl = {}
  for i, c in ipairs(pl:GetChildren()) do
    if i <= 6 then out.pl[i] = c.ClassName .. ":" .. c.Name end
  end
end
local drops = workspace:FindFirstChild("Drops")
if drops and h then
  local d = nil
  for _, x in ipairs(drops:GetChildren()) do
    if x:IsA("BasePart") then d = x break end
  end
  if d then
    out.target = d.Name
    out.before = #drops:GetChildren()
    h.CFrame = CFrame.new(d.Position + Vector3.new(0, 3, 0))
    task.wait(1.5)
    out.after = #drops:GetChildren()
    out.alive = d.Parent ~= nil
    out.dist = math.floor((d.Position - h.Position).Magnitude)
  end
end
return out
