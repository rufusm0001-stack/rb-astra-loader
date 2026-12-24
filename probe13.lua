local p = game:GetService("Players").LocalPlayer
local out = {}
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if ok then
  local i = string.find(src, 'FireServer("hit"', 1, true)
  if i then out.hit = string.sub(src, math.max(1, i - 1200), i + 900) else out.hit = "nf" end
end
local PN = game:GetService("ReplicatedStorage").Shared:FindFirstChild("PlanetNodes")
if PN then
  local ok2, pn = pcall(decompile, PN)
  if ok2 then
    out.pn_len = #pn
    out.pn_head = string.sub(pn, 1, 1500)
  else out.pn_err = tostring(pn):sub(1, 120) end
else out.pn = "missing" end
return out
