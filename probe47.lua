local C = require(game:GetService("ReplicatedStorage").Shared.Combat)
local out = {}
for k, v in pairs(C) do
  if type(v) == "number" and #out < 70 then out[#out + 1] = tostring(k) .. "=" .. tostring(v) end
end
return out
