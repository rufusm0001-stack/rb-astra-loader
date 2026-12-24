local p = game:GetService("Players").LocalPlayer
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if not ok then return "err" end
local out = {}
local function scan(pat, max)
  local r = {}
  for line in string.gmatch(src, "[^\n]+") do
    local t = string.gsub(line, "^%s+", "")
    if string.find(t, pat, 1, true) then
      if #t > 140 then t = string.sub(t, 1, 140) end
      r[#r + 1] = t
      if #r >= max then break end
    end
  end
  return r
end
out.tags = scan("GetTagged", 8)
out.attrs = scan("GetAttribute", 8)
out.node = scan("node", 14)
out.gather_ref = scan("Gather", 6)
return out
