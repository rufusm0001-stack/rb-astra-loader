local out = {}
local ids, found = {}, {}
for _, f in ipairs(_G.RB_FEATURES or {}) do
  if f.type ~= "section" then ids[#ids + 1] = f.id end
  if f.id == "esp_node_kind" then out.nodeKindDefault = f.default end
  if f.id == "travel_speed" then out.travel = f.onChange and f.default end
end
out.count = #ids
local rm = { "player_cframe_speed", "player_cframe_value", "player_respawn", "player_reset_stats", "travel_speed", "killaura_range", "combat_killaura", "combat_auto_punch" }
for _, id in ipairs(rm) do
  local has = false
  for _, x in ipairs(ids) do if x == id then has = true break end end
  found[#found + 1] = id .. "=" .. tostring(has)
end
out.ids = table.concat(found, ", ")
-- smoke auto punch 1.2s
local spec
for _, f in ipairs(_G.RB_FEATURES or {}) do if f.id == "combat_auto_punch" then spec = f break end end
local before = #((function()
  local t = {}
  for l in io.lines("rb_events.jsonl") do end
  return t
end)())
if spec and spec.onEnable then
  local fn = loadstring(spec.onEnable)
  if fn then pcall(fn) end
  task.wait(1.3)
  if _G.RB_T_combat_punch then pcall(task.cancel, _G.RB_T_combat_punch) _G.RB_T_combat_punch = nil end
  out.punchRan = true
end
return out
