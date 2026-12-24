local p = game:GetService("Players").LocalPlayer
local ok, src = pcall(decompile, p.PlayerScripts:FindFirstChild("Gather"))
if not ok then return "err" end
local out = {}
local function around(pat, before, after, max)
  local r = {}
  local pos = 1
  while #r < max do
    local i = string.find(src, pat, pos, true)
    if not i then break end
    local t = string.sub(src, math.max(1, i - before), i + after)
    t = string.gsub(t, "\n", " / ")
    if #t > 520 then t = string.sub(t, 1, 520) end
    r[#r + 1] = t
    pos = i + #pat
  end
  return r
end
out.from = around('GetAttribute("From")', 120, 360, 1)
out.hold = around('FireServer("hold"', 200, 120, 1)
out.drop = around('FireServer("drop"', 160, 120, 1)
out.order = around('FireServer("order"', 200, 120, 1)
return out
