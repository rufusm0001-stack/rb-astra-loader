local p = game:GetService("Players").LocalPlayer
local out = {}
local shared = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
if shared then
  local mods = {}
  for _, c in ipairs(shared:GetChildren()) do
    if c:IsA("ModuleScript") and (string.find(string.lower(c.Name), "node") or string.find(string.lower(c.Name), "planet") or string.find(string.lower(c.Name), "tree") or string.find(string.lower(c.Name), "gather")) then
      mods[#mods + 1] = c.Name
    end
  end
  out.mods = mods
end
local s = p.PlayerScripts:FindFirstChild("Gather")
local ok, src = pcall(decompile, s)
if ok then
  local r = {}
  local pos = 1
  while #r < 8 do
    local i = string.find(src, "PlanetNodes", pos, true)
    if not i then break end
    r[#r + 1] = string.sub(src, math.max(1, i - 120), i + 180)
    pos = i + 12
  end
  out.pn = r
  local function rx(pat, max)
    local t = {}
    for line in string.gmatch(src, "[^\n]+") do
      if string.find(line, pat, 1, true) then t[#t + 1] = string.gsub(line, "^%s+", "") if #t >= max then break end end
    end
    return t
  end
  out.nodes = rx("node_2", 8)
end
return out
