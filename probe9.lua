local p = game:GetService("Players").LocalPlayer
local function grep(name, pats, max)
  local s = p.PlayerScripts:FindFirstChild(name)
  if not s then return { "no " .. name } end
  local ok, src = pcall(decompile, s)
  if not ok then return { "decompile err" } end
  local out = {}
  for line in string.gmatch(src, "[^\n]+") do
    local t = string.gsub(line, "^%s+", "")
    if #t > 0 then
      for _, pat in ipairs(pats) do
        if string.find(t, pat, 1, true) then
          if #t > 130 then t = string.sub(t, 1, 130) end
          out[#out + 1] = t
          break
        end
      end
    end
    if #out >= max then break end
  end
  return out
end
local out = {}
out.gather = grep("Gather", { "FireServer", ":Fire(", "ProximityPrompt", "InputBegan", "KeyCode", "MouseButton1", "pickup", "Pickup" }, 14)
return out
