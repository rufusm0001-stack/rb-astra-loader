local p = game:GetService("Players").LocalPlayer
local out = { ids = {} }
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.type ~= "section" then out.ids[#out.ids + 1] = f.id end end
out.count = #out.ids
local function has(id) for _, x in ipairs(out.ids) do if x == id then return true end end return false end
out.hasChecklist = has("farm_checklist"); out.hasReset = has("player_reset_stats"); out.hasJump = has("player_jump")
-- overlay smoke: enable checklist spec + fake gather flag for 1s
_G.RB_CFG_GEAR_TIER = "Tier 3 (Crystal tools + Smith Lv1)"
_G.RB_CFG_GATHER_ON = true
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "farm_checklist" then spec = f break end end
if spec then
  local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
  task.wait(0.8)
  local gui = _G.RB_FARMCHK
  local fr = gui and gui:FindFirstChildWhichIsA("Frame")
  out.overlayVisible = fr and tostring(fr.Visible) or "nil"
  if fr then
    local body
    for _, d in ipairs(fr:GetChildren()) do if d:IsA("TextLabel") and d.Position.Y.Offset > 20 then body = d end end
    out.overlayText = body and body.Text or "none"
  end
  if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
end
_G.RB_CFG_GATHER_ON = false
-- inventory
local t = {}
if type(_G.RB_INV) == "table" then for _, e in ipairs(_G.RB_INV) do if type(e) == "table" then t[#t + 1] = tostring(e.key) .. " x" .. tostring(e.n) end end end
out.inv = table.concat(t, ", ")
out.inmenu = tostring(p:GetAttribute("InMenu"))
return out
