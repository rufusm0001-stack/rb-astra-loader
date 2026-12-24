local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local fnStart = 0
local pos = 1
while true do
  local a = string.find(src, "GatherHit(", pos, true)
  if not a then break end
  fnStart = a
  pos = a + 8
end
return string.sub(src, fnStart + 1500, fnStart + 3600)
