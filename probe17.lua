local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local out = {}
out.kinds = {}
for k in pairs(PN.Kinds or {}) do out.kinds[#out.kinds + 1] = tostring(k) end
local c = 0
for id, v in pairs(PN.live) do
  c = c + 1
  if c == 1 then
    out.id = tostring(id)
    local n = v.node
    out.node = {}
    if type(n) == "table" then
      for k2, v2 in pairs(n) do
        if #out.node < 14 then out.node[#out.node + 1] = tostring(k2) .. "=" .. (type(v2) == "table" and "{}" or tostring(v2)) end
      end
    end
    local parts = v.parts
    out.parts_type = type(parts)
    if type(parts) == "table" then
      out.parts_n = #parts
      local first = parts[1]
      if typeof(first) == "Instance" then out.p1 = first.ClassName .. ":" .. first.Name .. "@" .. tostring(first.Parent and first.Parent.Name) end
    end
  end
  if c >= 1 then break end
end
return out
