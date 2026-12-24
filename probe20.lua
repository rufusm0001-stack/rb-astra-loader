local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local out = {}
for line in string.gmatch(src, "[^\n]+") do
  if string.find(line, "GatherHit", 1, true) then
    local t = string.gsub(line, "^%s+", "")
    if #t > 160 then t = string.sub(t, 1, 160) end
    out[#out + 1] = t
    if #out >= 12 then break end
  end
end
return out
