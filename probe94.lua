local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local PN = require(RS.Shared.PlanetNodes)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { log = {} }
local function groundYAt(x, z, refY)
  local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
  local ex = { p.Character }
  for _, nm in ipairs({ "Drops", "Buildings" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end
  local life = workspace:FindFirstChild("PlanetLife"); if life then ex[#ex + 1] = life end
  params.FilterDescendantsInstances = ex
  local h = workspace:Raycast(Vector3.new(x, refY + 80, z), Vector3.new(0, -160, 0), params)
  if h then return h.Position.Y end
  local p2 = RaycastParams.new(); p2.FilterType = Enum.RaycastFilterType.Exclude; p2.FilterDescendantsInstances = { p.Character }
  local h2 = workspace:Raycast(Vector3.new(x, refY + 6, z), Vector3.new(0, -20, 0), p2)
  return h2 and h2.Position.Y or nil
end
local best, bestd = nil, 1e9
for id, v in pairs(PN.live) do if type(v) == "table" and v.node and v.node.kind == "tree" then local d = (v.node.cf.Position - r.Position).Magnitude if d < bestd then bestd, best = d, v end end end
if not best then return { err = "no tree" } end
local dest = best.node.cf.Position + best.node.cf.LookVector * 2.4
dest = Vector3.new(dest.X, best.node.cf.Position.Y + 3, dest.Z)
local speed = 220
local tPrev = os.clock()
for n = 1, 60 do
  local rr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
  if not rr then break end
  local cur = rr.Position
  local to = dest - cur
  local flatTo = Vector3.new(to.X, 0, to.Z)
  local d = flatTo.Magnitude
  if d < 2.0 then out.reached = n break end
  local tNow = os.clock(); local dtStep = math.clamp(tNow - tPrev, 0.001, 0.05); tPrev = tNow
  local stepLen = math.min(d, math.min(math.max(speed * dtStep * 1.1, 0.5), 5))
  local dir = flatTo / d
  local g0 = groundYAt(cur.X, cur.Z, cur.Y) or (cur.Y - 3)
  local np = cur + dir * stepLen
  local gy = groundYAt(np.X, np.Z, cur.Y)
  local dg = gy and (gy - g0) or 0
  local maxUp = 30 * dtStep; local maxDown = 40 * dtStep
  if n <= 12 then out.log[#out.log + 1] = string.format("n%d d=%.1f step=%.2f dg=%.2f up=%.2f dn=%.2f gy=%s", n, d, stepLen, dg, maxUp, maxDown, gy and string.format("%.2f", gy - cur.Y) or "nil") end
  if gy and (dg > maxUp or -dg > maxDown) then
    local ratio = 1
    if dg > maxUp then ratio = math.min(ratio, maxUp / dg) end
    if -dg > maxDown then ratio = math.min(ratio, maxDown / (-dg)) end
    local s2 = stepLen * ratio
    if n <= 12 then out.log[#out.log + 1] = "  scale ratio=" .. string.format("%.2f", ratio) .. " s2=" .. string.format("%.2f", s2) end
    if s2 < 0.05 then out.abort = n break end
    local np2 = cur + dir * s2
    local gy2 = groundYAt(np2.X, np2.Z, cur.Y)
    if gy2 then
      dg = gy2 - g0
      if dg > maxUp * 1.4 or -dg > maxDown * 1.4 then out.abort = n break end
      np = np2
    end
  end
  local newPos = Vector3.new(np.X, cur.Y + dg, np.Z)
  pcall(function() rr.CFrame = CFrame.lookAt(newPos, newPos + dir) end)
  pcall(function() rr.AssemblyLinearVelocity = Vector3.zero end)
  task.wait()
end
return out
