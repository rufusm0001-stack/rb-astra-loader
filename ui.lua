-- ui.lua — adapter: loads ui_premium.lua (designed by gpt-6.3) and wires the Astra bridge
-- and the dynamic _G.RB_FEATURES list into its pages.
-- Feature spec: { id, type = toggle|slider|range|dropdown|pill|button|section|keybind|theme,
--   tab = FARM|COMBAT|PLAYER|MISC (default FARM), label, description, default, value, min, max, step,
--   minValue, maxValue, options, onEnable, onDisable, onChange, onClick, code }
-- Action code runs via loadstring; _G.RB_LAST_VALUE holds the control value.

local RB = _G.RB or {}
local CONFIG = RB.config or _G.RB_CONFIG or {}
local REPO = "https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/"

if type(_G.RB_UI_DESTROY) == "function" then pcall(_G.RB_UI_DESTROY) end

local function uiLog(msg)
  if type(RB.log) == "function" then pcall(RB.log, msg) else print("[astra ui] " .. tostring(msg)) end
end

local srcPanel = _G.RB_UI_PANEL_SOURCE
if type(srcPanel) ~= "string" then
  local ok, res = pcall(function() return game:HttpGet(REPO .. "ui_premium.lua", true) end)
  if ok then srcPanel = res end
end
if type(srcPanel) ~= "string" or #srcPanel == 0 then
  uiLog("ui_premium fetch failed")
  return
end
local chunk, cerr = loadstring(srcPanel)
if not chunk then
  uiLog("ui_premium load failed: " .. tostring(cerr))
  return
end
local okPanel, Panel = pcall(chunk)
if not okPanel or type(Panel) ~= "table" or type(Panel.BuildGui) ~= "function" then
  uiLog("ui_premium error: " .. tostring(Panel))
  return
end

local parent
pcall(function() if gethui then parent = gethui() end end)
if not parent then pcall(function() parent = game:GetService("CoreGui") end) end
if not parent then
  local lp = game:GetService("Players").LocalPlayer
  parent = lp and (lp:FindFirstChild("PlayerGui") or lp:WaitForChild("PlayerGui", 5))
end

local api = Panel.BuildGui(parent)
if not api then
  uiLog("panel build failed")
  return
end

local ALIVE = true
local PAGES = {
  { id = "farm", label = "Farm", icon = "target", alias = "FARM" },
  { id = "combat", label = "Combat", icon = "bolt", alias = "COMBAT" },
  { id = "player", label = "Player", icon = "eye", alias = "PLAYER" },
  { id = "misc", label = "Misc", icon = "layers", alias = "MISC" },
}
local ALIAS = { FARM = "farm", COMBAT = "combat", PLAYER = "player", MISC = "misc" }
for _, p in ipairs(PAGES) do pcall(function() api:addPage(p.id, { label = p.label, icon = p.icon }) end) end

local function runAction(code, value)
  if type(code) ~= "string" or code == "" then return end
  local fn = loadstring(code)
  if not fn then return end
  _G.RB_LAST_VALUE = value
  local ok, err = pcall(fn)
  if not ok then uiLog("feature error: " .. tostring(err)) end
end

local function pageOf(f)
  local t = tostring(f.tab or f.category or "FARM"):upper()
  return ALIAS[t] or "misc"
end

local function addFeatureControl(f)
  local pageId = pageOf(f)
  local kind = f.type or "toggle"
  local desc = f.description or ""
  local spec = {
    id = f.id, type = kind, label = f.label or f.id, description = desc,
    default = f.default, value = f.value,
    min = f.min, max = f.max, step = f.step,
    minValue = f.minValue, maxValue = f.maxValue,
    options = f.options,
    onClick = function() runAction(f.onClick or f.code, true) end,
    onChange = function(v)
      if f.onChange or f.code then runAction(f.onChange or f.code, v) end
    end,
    onEnable = function() runAction(f.onEnable or f.code, true) end,
    onDisable = function() runAction(f.onDisable, false) end,
  }
  if kind == "button" then
    spec.onChange = nil
    spec.onEnable = nil
    spec.onDisable = nil
  elseif kind == "toggle" then
    spec.onClick = nil
  elseif kind == "dropdown" or kind == "pill" or kind == "keybind" or kind == "range" then
    spec.onClick = nil
  elseif kind == "section" or kind == "theme" then
    spec.onClick = nil
    spec.onChange = function(v) runAction(f.onChange or f.code, v) end
  end
  local row, err = api:addControl(pageId, spec)
  if not row and err then uiLog("addControl " .. tostring(f.id) .. ": " .. tostring(err)) end
end

local function addBridgeControls()
  local function c(spec) pcall(function() api:addControl("misc", spec) end) end
  c({
    id = "rb_spy", type = "toggle", label = "Remote spy",
    description = "Hook FireServer / InvokeServer calls",
    default = (RB.spy_state and RB.spy_state()) or CONFIG.spy ~= false,
    onEnable = function() if RB.spy_start then RB.spy_start() end end,
    onDisable = function() if RB.spy_stop then RB.spy_stop() end end,
  })
  c({
    id = "rb_cmd", type = "toggle", label = "Command bridge",
    description = "Allow queued commands to execute",
    default = CONFIG.commands ~= false,
    onEnable = function() CONFIG.commands = true end,
    onDisable = function() CONFIG.commands = false end,
  })
  c({
    id = "rb_dump_every", type = "slider", label = "Auto-dump interval", description = "Seconds (0 = off)",
    min = 0, max = 120, step = 1, value = CONFIG.dump_every or 0,
    onChange = function(v) CONFIG.dump_every = v end,
  })
  c({
    id = "rb_depth", type = "slider", label = "Max depth", description = "Instance tree crawl depth",
    min = 1, max = 8, step = 1, value = CONFIG.max_depth or 5,
    onChange = function(v) CONFIG.max_depth = v end,
  })
  c({
    id = "rb_inst", type = "slider", label = "Max instances", description = "Instance dump limit",
    min = 500, max = 20000, step = 500, value = CONFIG.max_instances or 6000,
    onChange = function(v) CONFIG.max_instances = math.floor(v) end,
  })
  c({
    id = "rb_parts", type = "slider", label = "Part cap", description = "BasePart dump limit",
    min = 0, max = 4000, step = 100, value = CONFIG.max_parts or 1500,
    onChange = function(v) CONFIG.max_parts = math.floor(v) end,
  })
  c({
    id = "rb_dumpnow", type = "button", label = "DUMP NOW (F7)", description = "Send a fresh game dump",
    onClick = function() if RB.dump then RB.dump() end end,
  })
  c({
    id = "rb_flush", type = "button", label = "FLUSH SPY", description = "Send queued spy events",
    onClick = function() if RB.flush then RB.flush() end end,
  })
  c({
    id = "rb_clearlog", type = "button", label = "CLEAR LOG", description = "Clear the activity log",
    onClick = function()
      local l = RB.logs
      if type(l) == "table" then for i = #l, 1, -1 do l[i] = nil end end
      lastLogCount = 0
    end,
  })
end

local lastLogCount = 0
local function rebuildFeatures()
  if not ALIVE then return end
  for _, p in ipairs(PAGES) do pcall(function() api:clearPage(p.id) end) end
  local list = _G.RB_FEATURES
  if type(list) == "table" then
    for _, f in ipairs(list) do
      if type(f) == "table" then pcall(addFeatureControl, f) end
    end
  end
  addBridgeControls()
end

_G.RB_UI_REBUILD = rebuildFeatures
pcall(rebuildFeatures)

local conn = task.spawn(function()
  while ALIVE do
    task.wait(0.5)
    if not ALIVE then break end
    local s = RB.stats or {}
    pcall(function()
      api:setStats(("%d inst · %d prompts · %d remotes · spy %d"):format(
        s.instances or 0, s.prompts or 0, s.remotes or 0, s.events or 0))
      api:setStatus(("dump %s"):format(s.last_dump and os.date("%H:%M:%S", s.last_dump) or "--:--"))
    end)
    local logs = RB.logs
    if type(logs) == "table" then
      if #logs > lastLogCount then
        for i = lastLogCount + 1, #logs do pcall(function() api:addLog(logs[i]) end) end
        lastLogCount = #logs
      elseif #logs < lastLogCount then
        lastLogCount = #logs
      end
    end
  end
end)

local function cleanup()
  ALIVE = false
  if conn then pcall(task.cancel, conn) end
  pcall(function() if api and api.destroy then api:destroy() end end)
  _G.RB_UI_DESTROY = nil
  _G.RB_UI_REBUILD = nil
  _G.RB_UI = nil
end
_G.RB_UI_DESTROY = cleanup
_G.RB_UI = { destroy = cleanup, root = api.gui, api = api }
