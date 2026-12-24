local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local i = string.find(src, 'FireServer("hit"', 1, true)
if not i then return "nf" end
local sub = string.sub(src, math.max(1, i - 7000), i)
local out = {}
for line in string.gmatch(sub, "[^\n]+") do
  if string.find(line, "v20", 1, true) then
    local t = string.gsub(line, "^%s+", "")
    if #t > 150 then t = string.sub(t, 1, 150) end
    out[#out + 1] = t
  end
end
return out
