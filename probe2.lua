local p = game:GetService("Players").LocalPlayer
local out = {}
local ps = p:FindFirstChild("PlayerScripts")
out.ps = {}
if ps then for _, x in ipairs(ps:GetChildren()) do out.ps[#out.ps + 1] = x.Name end end

local function attrs(obj)
  local t = {}
  for k, v in pairs(obj:GetAttributes()) do t[#t + 1] = k .. "=" .. tostring(v) end
  return t
end
out.attrs_p = attrs(p)
if p.Character then out.attrs_c = attrs(p.Character) end

local ok, prof = pcall(function() return game:GetService("ReplicatedStorage").Remotes.Profile:InvokeServer() end)
out.prof_ok = ok
if ok and type(prof) == "table" then
  local keys = {}
  for k, v in pairs(prof) do
    if #keys < 25 then
      if type(v) == "table" then keys[#keys + 1] = k .. "={" .. #v .. "}"
      else keys[#keys + 1] = k .. "=" .. tostring(v) end
    end
  end
  out.prof = keys
else
  out.prof_err = tostring(prof):sub(1, 160)
end

out.ws_children = {}
for _, x in ipairs(workspace:GetChildren()) do
  out.ws_children[#out.ws_children + 1] = x.ClassName .. ":" .. x.Name
  if #out.ws_children >= 45 then break end
end

local ts = {}
for _, d in ipairs(workspace:GetDescendants()) do
  local n = string.lower(d.Name)
  if n:find("tree") or n:find("trunk") or n:find("stump") or n:find("bush") then
    if #ts < 12 then ts[#ts + 1] = d.ClassName .. ":" .. d.Name .. "@" .. tostring(d.Parent and d.Parent.Name) end
  end
end
out.trees = ts

local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
if h then
  local RS = game:GetService("RunService")
  local conn = RS.Heartbeat:Connect(function()
    h.WalkSpeed = 80
    h.UseJumpPower = true
    h.JumpPower = 200
  end)
  task.wait(1.2)
  out.ws_loop = h.WalkSpeed
  out.jp_loop = h.JumpPower
  conn:Disconnect()
  h.WalkSpeed = 16
  h.JumpPower = 50
end
out.ws_now = h and h.WalkSpeed
return out
