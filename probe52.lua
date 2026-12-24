local p = game:GetService("Players").LocalPlayer
local out = {}
local bag = _G.GatherBag
out.type = type(bag)
if type(bag) == "table" then
  out.keys = {}
  for k, v in pairs(bag) do
    if #out.keys < 12 then
      out.keys[#out.keys + 1] = tostring(k) .. ":" .. type(v) .. (type(v) == "table" and ("{" .. #v .. "}") or ("=" .. tostring(v)))
    end
    if type(v) == "table" then
      out.sample_key = tostring(k)
      out.sample = {}
      for k2, v2 in pairs(v) do
        if #out.sample < 6 then out.sample[#out.sample + 1] = tostring(k2) .. "=" .. tostring(v2) end
      end
      break
    end
  end
end
return out
