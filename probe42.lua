local hs = game:GetService("HttpService")
local Items = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("Items"))
local out = {}
local defs = Items.def or Items
for k, v in pairs(defs) do
  if type(v) == "table" and v.name then
    out[k] = { name = v.name, tab = v.tab, stage = v.stage, at = v.at, smith = v.smith, cost = v.cost, carry = v.carry, armour = v.armour, melee = v.melee, desc = type(v.desc) == "string" and string.sub(v.desc, 1, 60) or nil }
  end
end
local J = hs:JSONEncode({ kind = "itemsdump", defs = out })
local req = (syn and syn.request) or http_request or request
local ok, res = pcall(req, { Url = "http://127.0.0.1:8765/events", Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = J })
return { ok = ok, size = #J, n = (function() local c = 0 for _ in pairs(out) do c = c + 1 end return c end)() }
