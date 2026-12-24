local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local i = string.find(src, 'FireServer("hit"', 1, true)
local fnStart = 0
local pos = 1
while true do
  local a = string.find(src, "function", pos, true)
  if not a or a > i then break end
  fnStart = a
  pos = a + 8
end
local out = {}
out.fn = string.sub(src, math.max(1, fnStart - 40), fnStart + 260)
return out
