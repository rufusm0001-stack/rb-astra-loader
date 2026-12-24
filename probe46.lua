local ok, C = pcall(require, game:GetService("ReplicatedStorage").Shared:WaitForChild("Combat"))
if not ok then return { err = tostring(C) } end
local out = {}
for k, v in pairs(C) do
  if type(v) == "number" and (string.find(string.upper(tostring(k)), "STEP") or string.find(string.upper(tostring(k)), "FIST")) then
    out[#out + 1] = tostring(k) .. "=" .. tostring(v)
  end
end
return out
