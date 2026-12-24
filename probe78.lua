local p = game:GetService("Players").LocalPlayer
local out = { boxes = {} }
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "esp_players" then spec = f break end end
if spec then
  local fn = loadstring(spec.onEnable); if fn then pcall(fn) end
  task.wait(0.8)
  local gui = _G.RB_ESP_PLAYERS
  if gui then
    out.inset = tostring(gui.IgnoreGuiInset)
    local cam = workspace.CurrentCamera
    for _, d in ipairs(gui:GetChildren()) do
      if d:IsA("Frame") and d.Visible and d.Size.X.Offset > 5 then
        local pos = d.Position
        out.boxes[#out.boxes + 1] = string.format("x=%.0f y=%.0f w=%.0f h=%.0f", pos.X.Offset, pos.Y.Offset, d.Size.X.Offset, d.Size.Y.Offset)
        if #out.boxes >= 4 then break end
      end
    end
  end
  if type(spec.onDisable) == "string" then local df = loadstring(spec.onDisable); if df then pcall(df) end end
end
-- autolock test after FOV filter
local al
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "combat_autolock" then al = f break end end
if al then
  _G.RB_CFG_LOCK_RANGE = 300
  _G.RB_CFG_FOV_SIZE = 900
  local fn = loadstring(al.onEnable); if fn then pcall(fn) end
  task.wait(0.8)
  out.aimTarget = _G.RB_AIM_TARGET and tostring(_G.RB_AIM_TARGET.Parent) or "nil"
  pcall(function() game:GetService("RunService"):UnbindFromRenderStep("rb_autolock") end)
  _G.RB_AIM_TARGET = nil _G.RB_AIM_ROT = nil
end
return out
