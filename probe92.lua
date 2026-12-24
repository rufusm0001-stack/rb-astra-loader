local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
if not r then return { err = "no char" } end
out.pos = string.format("%.1f,%.1f,%.1f", r.Position.X, r.Position.Y, r.Position.Z)
local function info(hit) if not hit then return "none" end local i = hit.Instance return string.format("%s|%s|%s|mat=%s|dy=%.2f", i.Name, i.ClassName, tostring(i.Parent and i.Parent.Name), tostring(hit.Material), hit.Position.Y - r.Position.Y) end
local function makeEx(excludeLife, excludeBuild)
  local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
  local ex = { p.Character }
  if excludeLife then local f = workspace:FindFirstChild("PlanetLife"); if f then ex[#ex + 1] = f end end
  if excludeBuild then for _, nm in ipairs({ "Buildings", "Drops" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end end
  params.FilterDescendantsInstances = ex
  return params
end
for _, d in ipairs({ 0, 5, 10 }) do
  local x = r.Position.X + d
  local params = makeEx(true, true)
  local high = workspace:Raycast(Vector3.new(x, r.Position.Y + 80, r.Position.Z), Vector3.new(0, -160, 0), params)
  local near = workspace:Raycast(Vector3.new(x, r.Position.Y + 5, r.Position.Z), Vector3.new(0, -20, 0), params)
  local raw = workspace:Raycast(Vector3.new(x, r.Position.Y + 80, r.Position.Z), Vector3.new(0, -160, 0), makeEx(false, false))
  out["d" .. d] = "high=" .. info(high) .. " || near=" .. info(near) .. " || rawHigh=" .. info(raw)
end
return out
