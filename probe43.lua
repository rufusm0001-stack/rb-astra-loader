local p = game:GetService("Players").LocalPlayer
local out = {}
local ok, prof = pcall(function() return game:GetService("ReplicatedStorage").Remotes.Profile:InvokeServer() end)
out.ok = ok
if ok and type(prof) == "table" then
  out.top = {}
  for k, v in pairs(prof) do
    local t = type(v)
    if t == "table" then
      local n = 0
      local sample = {}
      for k2 in pairs(v) do n = n + 1 if #sample < 4 then sample[#sample + 1] = tostring(k2) end end
      out.top[#out.top + 1] = k .. "={" .. n .. ":" .. table.concat(sample, ",") .. "}"
    else
      out.top[#out.top + 1] = k .. "=" .. tostring(v)
    end
  end
else
  out.err = tostring(prof):sub(1, 120)
end
return out
