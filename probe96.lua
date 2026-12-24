local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
if not r then return { err = "no char" } end
local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
local ex = { p.Character }
for _, nm in ipairs({ "PlanetLife", "Drops", "Buildings" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end
params.FilterDescendantsInstances = ex
local function gy(x, z)
  local h = workspace:Raycast(Vector3.new(x, r.Position.Y + 80, z), Vector3.new(0, -160, 0), params)
  return h and h.Position.Y or nil, h
end
local g0, h0 = gy(r.Position.X, r.Position.Z)
out.g0 = g0 and string.format("dy=%.2f mat=%s", g0 - r.Position.Y, tostring(h0.Material)) or "nil"
out.s = {}
for i = 1, 6 do
  local ang = i * 1.047
  local x = r.Position.X + math.cos(ang) * 5
  local z = r.Position.Z + math.sin(ang) * 5
  local g = gy(x, z)
  out.s[#out.s + 1] = string.format("a%d dy=%.2f", i, g and (g - r.Position.Y) or -999)
end
-- nearest crafting table and its pos
local best, bestd = nil, 1e9
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "craftingtable", 1, true) then
    local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
    if pos then local d = (pos.Position - r.Position).Magnitude if d < bestd then bestd, best = d, pos end end
  end
end
out.table = best and string.format("dist=%.0f pos=%.0f,%.0f,%.0f", bestd, best.Position.X, best.Position.Y, best.Position.Z) or "none"
return out
