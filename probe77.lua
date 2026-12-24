local p = game:GetService("Players").LocalPlayer
local out = {}
local function findSpec(id) for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == id then return f end end end
-- enable esp_nodes briefly
local spec = findSpec("esp_nodes")
if spec then
  local fn = loadstring(spec.onEnable)
  if fn then pcall(fn) end
  task.wait(0.8)
  local gui = _G.RB_ESP_NODES
  local hl, labs, boxes = 0, 0, 0
  local kinds = {}
  if gui then
    for _, d in ipairs(gui:GetChildren()) do
      if d:IsA("Highlight") and d.Enabled then
        hl = hl + 1
        local a = d.Adornee
        if a and hl <= 5 then out["hl" .. hl] = a.Name .. "|" .. a.Parent.Name .. "|y=" .. math.floor(a.Position.Y) end
      end
      if d:IsA("BillboardGui") and d.Enabled then
        if d.Size.Y.Offset == 18 then labs = labs + 1 else boxes = boxes + 1 end
      end
    end
  end
  out.nodesHl, out.labels, out.boxes = hl, labs, boxes
  if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
end
-- planet teleport math check
local Planet = require(game:GetService("ReplicatedStorage").Shared.Planet)
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
out.planetCheck = {}
for _, idx in ipairs({ 1, 5, 7 }) do
  local pl = Planet.list[idx]
  if pl and r then
    local dir = (typeof(pl.spawn) == "Vector3" and pl.spawn.Magnitude > 0.001) and pl.spawn.Unit or Vector3.new(0, 1, 0)
    local target = pl.center + dir * (pl.radius + 6)
    local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { p.Character }
    local hit = workspace:Raycast(target + dir * 200, -dir * 500, params)
    out.planetCheck[#out.planetCheck + 1] = idx .. ":hit=" .. (hit and tostring(math.floor((hit.Position - pl.center).Magnitude)) or "no") .. " radius=" .. tostring(pl.radius)
  end
end
return out
