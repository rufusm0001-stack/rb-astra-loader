local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local i = string.find(src, '"hit"', 1, true)
if not i then return "not found" end
return { len = #src, pos = i, ctx = string.sub(src, math.max(1, i - 1100), i + 1100) }
