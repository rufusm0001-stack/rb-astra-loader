local p = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local out = {}
out.inmenu = tostring(p:GetAttribute("InMenu"))
local ch = p.Character
local h = ch and ch:FindFirstChildOfClass("Humanoid")
local r = ch and ch:FindFirstChild("HumanoidRootPart")
out.pos = r and tostring(r.Position) or "nil"
if h then
  out.jumpBefore = string.format("UseJumpPower=%s JumpPower=%.1f JumpHeight=%.1f WalkSpeed=%.1f", tostring(h.UseJumpPower), h.JumpPower, h.JumpHeight, h.WalkSpeed)
  local ok = pcall(function() h.UseJumpPower = true; h.JumpPower = 250 end)
  task.wait(0.5)
  out.jumpSet = tostring(ok) .. " -> " .. string.format("UseJumpPower=%s JumpPower=%.1f JumpHeight=%.1f", tostring(h.UseJumpPower), h.JumpPower, h.JumpHeight)
  out.jumpAttrs = {}
  for _, k in ipairs({ "MoveSpeed", "JumpPower", "JumpHeight", "RigScale", "Carrying", "StunUntil", "Exo" }) do
    out.jumpAttrs[k] = tostring(ch:GetAttribute(k)) .. "/" .. tostring(p:GetAttribute(k))
  end
end
-- workspace roots
out.ws = {}
for _, d in ipairs(workspace:GetChildren()) do
  if #out.ws < 20 then out.ws[#out.ws + 1] = d.Name .. ":" .. d.ClassName .. (d:IsA("Folder") and (":" .. #d:GetChildren()) or "") end
end
if r then
  local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances = { ch }
  local hit = workspace:Raycast(r.Position + Vector3.new(0, 5, 0), Vector3.new(0, -30, 0), params)
  out.groundHit = hit and (hit.Instance.Name .. ":" .. hit.Instance.ClassName .. ":" .. tostring(hit.Instance.Parent and hit.Instance.Parent.Name) .. ":mat=" .. tostring(hit.Material) .. ":r=" .. string.format("%.1f", (hit.Position - r.Position).Magnitude)) or "none"
  local hit2 = workspace:Raycast(r.Position + Vector3.new(0, 100, 0), Vector3.new(0, -400, 0), params)
  out.hitFrom100 = hit2 and (hit2.Instance.Name .. ":" .. hit2.Instance.ClassName .. ":" .. tostring(hit2.Instance.Parent and hit2.Instance.Parent.Name) .. ":dy=" .. string.format("%.1f", hit2.Position.Y - r.Position.Y)) or "none"
end
-- gear items
local okI, Items = pcall(function() return require(RS.Shared:WaitForChild("Items")) end)
if okI and type(Items) == "table" and Items.def then
  local list = {}
  for k, d in pairs(Items.def) do
    if type(d) == "table" and (d.at or d.tab == "Tools" or d.tab == "Weapons" or d.tab == "Armour" or d.tab == "Armor" or d.wear or d.melee or d.slash or d.swing) then
      local cost = ""
      if d.cost then
        local cs = {}
        for _, c in ipairs(d.cost) do cs[#cs + 1] = tostring(c[1]) .. "x" .. tostring(c[2]) end
        cost = table.concat(cs, "+")
      end
      list[#list + 1] = string.format("%s|%s|at=%s|stage=%s|tab=%s|melee=%s|wear=%s|cost=%s", tostring(k), tostring(d.name), tostring(d.at), tostring(d.stage or d.smith), tostring(d.tab), tostring(d.melee), tostring(d.wear), cost)
    end
  end
  table.sort(list)
  out.items = list
end
return out
