local p = game:GetService("Players").LocalPlayer
local out = {}
for _, x in ipairs(p.PlayerScripts:GetChildren()) do out[#out + 1] = x.Name end
return out
