local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { nearNodes = {}, prompts = {} }
out.gearAlive = _G.RB_T_gear_auto ~= nil
out.tier = tostring(_G.RB_CFG_GEAR_TIER)
out.job = tostring(p:GetAttribute("Job"))
out.pos = r and string.format("%.0f,%.0f,%.0f", r.Position.X, r.Position.Y, r.Position.Z) or "nil"
if not r then return out end
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
for id, v in pairs(PN.live) do
  if type(v) == "table" and v.node then
    local d = (v.node.cf.Position - r.Position).Magnitude
    if d < 80 then
      out.nearNodes[#out.nearNodes + 1] = string.format("%s id=%s d=%d variant=%s", v.node.kind, tostring(v.node.id), math.floor(d), tostring(v.node.variant))
    end
  end
end
table.sort(out.nearNodes)
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") then
    local par = d.Parent
    local pos = posOf(d)
    if pos then
      local dist = (pos - r.Position).Magnitude
      if dist < 60 then
        out.prompts[#out.prompts + 1] = string.format("%s|%s|en=%s|d=%d|parent=%s", tostring(d.Name), tostring(d.ActionText), tostring(d.Enabled), math.floor(dist), tostring(par.Name))
      end
    end
  end
end
table.sort(out.prompts)
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 16), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
