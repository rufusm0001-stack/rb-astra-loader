local hs = game:GetService("HttpService")
local p = game:GetService("Players").LocalPlayer
local files = {}
local names = { "Gather", "Combat", "Jobs", "Character", "CharacterAnimator" }
for _, n in ipairs(names) do
  local s = p.PlayerScripts:FindFirstChild(n)
  if s then
    local ok, src = pcall(decompile, s)
    if ok then files[n] = src end
  end
end
local PN = game:GetService("ReplicatedStorage").Shared:FindFirstChild("PlanetNodes")
if PN then
  local ok, src = pcall(decompile, PN)
  if ok then files["PlanetNodes"] = src end
end
local J = hs:JSONEncode({ kind = "decompile", files = files })
local req = (syn and syn.request) or http_request or request
local ok, res = pcall(req, { Url = "http://127.0.0.1:8765/events", Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = J })
return { ok = ok, size = #J }
