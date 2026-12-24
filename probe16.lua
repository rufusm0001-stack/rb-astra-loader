local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local out = {}
out.keys = {}
for k, v in pairs(PN) do out.keys[#out.keys + 1] = tostring(k) .. ":" .. type(v) end
out.kinds = {}
for k in pairs(PN.Kinds or {}) do out.kinds[#out.kinds + 1] = tostring(k) end
local n = 0
for _ in pairs(PN.live or {}) do n = n + 1 end
out.live_n = n
if PN.live then
  local c = 0
  for id, v in pairs(PN.live) do
    c = c + 1
    if c == 1 then
      out.sample_id = tostring(id)
      out.sample = {}
      if type(v) == "table" then
        for k2, v2 in pairs(v) do
          if #out.sample < 12 then out.sample[#out.sample + 1] = tostring(k2) .. "=" .. tostring(v2) end
        end
      else out.sample[1] = tostring(v) end
    end
  end
end
return out
