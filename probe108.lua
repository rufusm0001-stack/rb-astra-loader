local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = {}
if not r then return { err = "no char" } end
local function posOf(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local best, bestd = nil, 1e9
for _, m in ipairs((workspace:FindFirstChild("Buildings") or workspace):GetDescendants()) do
  if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and m:GetAttribute("Blueprint") ~= true then
    local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
    if pos then local d = (pos.Position - r.Position).Magnitude if d < bestd then bestd, best = d, m end end
  end
end
if best then
  out.forge = best.Name .. " d=" .. math.floor(bestd)
  local a = {}
  for k, v in pairs(best:GetAttributes()) do if #a < 20 then a[#a + 1] = tostring(k) .. "=" .. tostring(v) end end
  out.attrs = table.concat(a, ",")
  out.prompts = {}
  for _, d in ipairs(best:GetDescendants()) do
    if d:IsA("ProximityPrompt") then
      local pp = posOf(d)
      out.prompts[#out.prompts + 1] = string.format("%s|act=%s|obj=%s|en=%s|d=%s", tostring(d.Name), tostring(d.ActionText), tostring(d.ObjectText), tostring(d.Enabled), tostring(pp and math.floor((pp - r.Position).Magnitude) or -1))
    end
  end
end
out.held = tostring(p.Character and p.Character:GetAttribute("Held"))
if type(_G.RB_INV) == "table" then local t = {} for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. "x" .. tostring(e.n) end end out.inv = table.concat(t, ", ") end
local logs = (_G.RB and _G.RB.logs) or {}
local t = {}
for i = math.max(1, #logs - 14), #logs do t[#t + 1] = tostring(logs[i]) end
out.logs = table.concat(t, " | ")
return out
