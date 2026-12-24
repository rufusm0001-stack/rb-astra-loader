local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
if not s then return "no Gather" end
local ok, src = pcall(function() return decompile(s) end)
if not ok then return "decompile err: " .. tostring(src) end
return { len = #src, head = string.sub(src, 1, 3400) }
