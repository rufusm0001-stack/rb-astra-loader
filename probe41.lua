local hs = game:GetService("HttpService")
local shared = game:GetService("ReplicatedStorage"):FindFirstChild("Shared")
local files = {}
for _, nm in ipairs({ "Items", "Traits", "SpinTraits", "PassInfo", "Planet", "JobDefs", "Jobs", "Keybinds" }) do
  local m = shared:FindFirstChild(nm)
  if m then
    local ok, src = pcall(decompile, m)
    if ok then files["Shared." .. nm] = src end
  end
end
local J = hs:JSONEncode({ kind = "decompile3", files = files })
local req = (syn and syn.request) or http_request or request
local ok, res = pcall(req, { Url = "http://127.0.0.1:8765/events", Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = J })
return { ok = ok, size = #J, names = (function() local t = {} for k in pairs(files) do t[#t + 1] = k end return t end)() }
