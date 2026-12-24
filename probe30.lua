local hs = game:GetService("HttpService")
local p = game:GetService("Players").LocalPlayer
local names = { "Succession", "TraitCard", "SpinTraitFX", "SpinMoves", "MutantBar", "MutantCard", "ResetToMenu", "MainMenu", "Vitals", "Buildings", "BuildingWork", "Jobs", "Crafting", "TownHall", "Inventory", "Movement", "PromptUI" }
local files = {}
for _, n in ipairs(names) do
  local s = p.PlayerScripts:FindFirstChild(n)
  if s then
    local ok, src = pcall(decompile, s)
    if ok then files[n] = src end
  end
end
local J = hs:JSONEncode({ kind = "decompile2", files = files })
local req = (syn and syn.request) or http_request or request
local ok, res = pcall(req, { Url = "http://127.0.0.1:8765/events", Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = J })
return { ok = ok, size = #J }
