local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { alive = _G.RB_T_gear_auto ~= nil, tier = tostring(_G.RB_CFG_GEAR_TIER) }
if not r then return { err = "no char" } end
out.pos = string.format("%.1f,%.1f,%.1f", r.Position.X, r.Position.Y, r.Position.Z)
out.vel = string.format("%.0f,%.0f,%.0f", r.AssemblyLinearVelocity.X, r.AssemblyLinearVelocity.Y, r.AssemblyLinearVelocity.Z)
out.floor = tostring(p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").FloorMaterial)
local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances = { p.Character }
local h = workspace:Raycast(r.Position + Vector3.new(0, 3, 0), Vector3.new(0, -30, 0), params)
out.down = h and (string.format("dy=%.1f %s/%s/%s", h.Position.Y - r.Position.Y, h.Instance.Name, h.Instance.ClassName, tostring(h.Instance.Parent and h.Instance.Parent.Name))) or "none"
-- forward probes 8 dirs at 4 studs
out.fwd = {}
for i = 0, 7 do
  local a = i * math.pi / 4
  local x, z = r.Position.X + math.cos(a) * 4, r.Position.Z + math.sin(a) * 4
  local hc = workspace:Raycast(Vector3.new(x, r.Position.Y + 3, z), Vector3.new(0, -25, 0), params)
  out.fwd[#out.fwd + 1] = hc and string.format("%d:%.1f", i, hc.Position.Y - r.Position.Y) or (i .. ":none")
end
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 16), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
