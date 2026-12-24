local out = {}
local ids = {}
for _, f in ipairs(_G.RB_FEATURES or {}) do
  if f.type ~= "section" then ids[#ids + 1] = f.id end
  if f.id == "esp_node_kind" then out.nodeKindDefault = f.default end
end
out.count = #ids
local found = {}
for _, id in ipairs({ "player_cframe_speed", "player_cframe_value", "player_respawn", "player_reset_stats", "travel_speed", "killaura_range", "combat_killaura", "combat_auto_punch" }) do
  local has = false
  for _, x in ipairs(ids) do if x == id then has = true break end end
  found[#found + 1] = id .. "=" .. tostring(has)
end
out.ids = table.concat(found, ", ")
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "combat_auto_punch" then spec = f break end end
if spec and spec.onEnable then
  local fn = loadstring(spec.onEnable)
  if fn then pcall(fn) out.punchLoaded = true end
  task.wait(1.4)
  if _G.RB_T_combat_punch then pcall(task.cancel, _G.RB_T_combat_punch) _G.RB_T_combat_punch = nil end
end
out.hasCA = type(_G.RB_FEATURES)
return out
