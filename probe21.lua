local p = game:GetService("Players").LocalPlayer
local out = {}
local names = { "Combat", "Character", "CharacterAnimator", "BuildingWork", "Jobs", "Gather" }
for _, nm in ipairs(names) do
  local s = p.PlayerScripts:FindFirstChild(nm)
  if s then
    local ok, src = pcall(decompile, s)
    if ok then
      for line in string.gmatch(src, "[^\n]+") do
        if string.find(line, "GatherHit", 1, true) then
          local t = string.gsub(line, "^%s+", "")
          if #t > 150 then t = string.sub(t, 1, 150) end
          out[#out + 1] = nm .. ": " .. t
          if #out >= 10 then break end
        end
      end
    end
  end
  if #out >= 10 then break end
end
return out
