local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { players = {} }
for _, q in ipairs(game:GetService("Players"):GetPlayers()) do
  if q ~= p and q.Character then
    local qr = q.Character:FindFirstChild("HumanoidRootPart")
    local qh = q.Character:FindFirstChildOfClass("Humanoid")
    if qr and qh and r then
      out.players[#out.players + 1] = q.Name .. " d=" .. math.floor((qr.Position - r.Position).Magnitude) .. " hp=" .. math.floor(qh.Health)
    end
  end
end
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "combat_autolock" then spec = f break end end
if spec and spec.onEnable then
  _G.RB_CFG_LOCK_RANGE = 300
  local cam = workspace.CurrentCamera
  local before = cam.CFrame.LookVector
  local fn = loadstring(spec.onEnable)
  if fn then pcall(fn) end
  task.wait(1.0)
  local tgt = _G.RB_AIM_TARGET
  local after = cam.CFrame.LookVector
  out.target = tgt and tostring(tgt.Parent) or "nil"
  out.angle = math.deg(math.acos(math.clamp(before:Dot(after), -1, 1)))
  if tgt then
    local want = (tgt.Position - cam.CFrame.Position).Unit
    out.errDeg = math.deg(math.acos(math.clamp(want:Dot(after), -1, 1)))
  end
  pcall(function() game:GetService("RunService"):UnbindFromRenderStep("rb_autolock") end)
  _G.RB_AIM_TARGET = nil
end
return out
