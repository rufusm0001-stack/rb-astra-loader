local p = game:GetService("Players").LocalPlayer
local r = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
local out = { fire = type(fireproximityprompt) }
local inv = _G.RB_INV
if type(inv) == "table" then
  local t = {}
  for k, v in pairs(inv) do
    if type(v) == "table" then
      local s = {}
      for k2, v2 in pairs(v) do
        if #s < 4 then s[#s + 1] = tostring(k2) .. ":" .. (type(v2) == "table" and ("{" .. tostring(v2.key or v2[1]) .. "," .. tostring(v2.n or v2.count or v2[2]) .. "}") or tostring(v2)) end
      end
      t[#t + 1] = tostring(k) .. "=tbl(" .. (v.key and ("key=" .. tostring(v.key) .. ",n=" .. tostring(v.n) .. ",name=" .. tostring(v.name)) or table.concat(s, ";")) .. ")"
    else
      t[#t + 1] = tostring(k) .. "=" .. tostring(v)
    end
  end
  out.inv = table.concat(t, " | ")
else
  out.inv = type(inv)
end
out.attrs = {}
for _, k in ipairs({ "Nation", "Gender", "InMenu", "Job", "SpinTraits" }) do
  out.attrs[k] = tostring(p:GetAttribute(k)) .. "/c:" .. tostring(p.Character and p.Character:GetAttribute(k))
end
-- nearest upgrade-to-lv prompt
local best, bestd = nil, 150
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and d.Enabled and string.lower(tostring(d.ActionText or "")):find("upgrade to lv") then
    local par = d.Parent
    local pos = par and par:IsA("BasePart") and par.Position
    if pos and r then local dist = (pos - r.Position).Magnitude if dist < bestd then bestd, best = dist, d end end
  end
end
if best then
  out.prompt = tostring(best.ActionText) .. " d=" .. math.floor(bestd)
  local model = best
  local lvBefore, name = nil, nil
  for _ = 1, 6 do model = model.Parent if not model then break end if model:GetAttribute("Level") ~= nil then lvBefore = model:GetAttribute("Level"); name = model.Name break end end
  out.model, out.lvBefore = tostring(name), tostring(lvBefore)
  pcall(fireproximityprompt, best)
  task.wait(2.5)
  out.lvAfter = tostring(model and model:GetAttribute("Level"))
  out.msg = "fired"
else
  out.msg = "no prompt near"
end
return out
