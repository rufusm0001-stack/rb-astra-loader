local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { samples = {} }
if not r then return { err = "no char" } end
out.pos = string.format("%.1f,%.1f,%.1f", r.Position.X, r.Position.Y, r.Position.Z)
local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
local ex = { p.Character }
for _, nm in ipairs({ "PlanetLife", "Drops", "Buildings" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end
params.FilterDescendantsInstances = ex
local function gy(x, z)
  local h = workspace:Raycast(Vector3.new(x, r.Position.Y + 80, z), Vector3.new(0, -160, 0), params)
  return h and h.Position.Y or nil, h
end
local g0, h0 = gy(r.Position.X, r.Position.Z)
out.g0 = g0 and string.format("dy=%.2f mat=%s parent=%s", g0 - r.Position.Y, tostring(h0.Material), tostring(h0.Instance.Parent and h0.Instance.Parent.Name)) or "nil"
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do if type(v) == "table" and v.node and (v.node.kind == "tree" or v.node.kind == "rock") then local d = (v.node.cf.Position - r.Position).Magnitude if d < bestd then bestd, best = d, v end end end
if best then
  local dir = best.node.cf.Position - r.Position
  dir = Vector3.new(dir.X, 0, dir.Z).Unit
  out.node = best.node.kind .. " d=" .. math.floor(bestd)
  for i = 1, 6 do
    local step = i * 5
    local x = r.Position.X + dir.X * step
    local z = r.Position.Z + dir.Z * step
    local g = gy(x, z)
    out.samples[#out.samples + 1] = string.format("step%d dy=%.2f", step, g and (g - r.Position.Y) or -999)
  end
end
return out
