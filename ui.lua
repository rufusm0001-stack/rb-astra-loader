-- ui.lua — adapter: loads ui_panel.lua (designed by gpt-6.3) and wires the Astra bridge
-- and the dynamic _G.RB_FEATURES list into its tabs.
-- Feature spec: { id, type = toggle|slider|button, tab = FARM|COMBAT|PLAYER|MISC (default FARM),
--   label, default, min, max, step, onEnable, onDisable, onChange, onClick, code }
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
  local ok, res = pcall(function() return game:HttpGet(REPO .. "ui_panel.lua", true) end)
  if ok then srcPanel = res end
end
if type(srcPanel) ~= "string" or #srcPanel == 0 then
  uiLog("ui_panel fetch failed")
  return
end
local chunk, cerr = loadstring(srcPanel)
if not chunk then
  uiLog("ui_panel load failed: " .. tostring(cerr))
  return
end
local okPanel, Panel = pcall(chunk)
if not okPanel or type(Panel) ~= "table" or type(Panel.BuildGui) ~= "function" then
  uiLog("ui_panel error: " .. tostring(Panel))
  return
end

local parent
pcall(function() if gethui then parent = gethui() end end)
if not parent then pcall(function() parent = game:GetService("CoreGui") end) end
if not parent then
  local lp = game:GetService("Players").LocalPlayer
  parent = lp and (lp:FindFirstChild("PlayerGui") or lp:WaitForChild("PlayerGui", 5))
end

local panel = Panel.BuildGui(parent)
if not panel then
  uiLog("panel build failed")
  return
end

local ALIVE = true
local FEATURE_TABS = { "FARM", "COMBAT", "PLAYER", "MISC" }

local function runAction(code, value)
  if type(code) ~= "string" or code == "" then return end
  local fn = loadstring(code)
  if not fn then return end
  _G.RB_LAST_VALUE = value
  local ok, err = pcall(fn)
  if not ok then uiLog("feature error: " .. tostring(err)) end
end

local function specTab(f)
  local t = tostring(f.tab or f.category or "FARM"):upper()
  if t ~= "FARM" and t ~= "COMBAT" and t ~= "PLAYER" and t ~= "MISC" then t = "MISC" end
  return t
end

local function addFeatureControl(f)
  local tab = specTab(f)
  local kind = f.type or "toggle"
  if kind == "slider" then
    panel.addSlider(tab, {
      id = f.id, label = f.label or f.id,
      min = f.min, max = f.max, step = f.step,
      value = f.default or f.value,
      onChange = function(v) runAction(f.onChange or f.code, v) end,
    })
  elseif kind == "button" then
    panel.addButton(tab, {
      id = f.id, label = f.label or f.id,
      onClick = function() runAction(f.onClick or f.code, true) end,
    })
  else
    panel.addToggle(tab, {
      id = f.id, label = f.label or f.id,
      default = f.default or f.value,
      onEnable = function() runAction(f.onEnable or f.code, true) end,
      onDisable = function() runAction(f.onDisable, false) end,
    })
  end
end

local function addBridgeControls()
  panel.addToggle("MISC", {
    id = "rb_spy", label = "Remote spy",
    default = (RB.spy_state and RB.spy_state()) or CONFIG.spy ~= false,
    onEnable = function() if RB.spy_start then RB.spy_start() end end,
    onDisable = function() if RB.spy_stop then RB.spy_stop() end end,
  })
  panel.addToggle("MISC", {
    id = "rb_cmd", label = "Command bridge",
    default = CONFIG.commands ~= false,
    onEnable = function() CONFIG.commands = true end,
    onDisable = function() CONFIG.commands = false end,
  })
  panel.addSlider("MISC", {
    id = "rb_dump_every", label = "Auto-dump (s)", min = 0, max = 120, step = 1,
    value = CONFIG.dump_every or 0,
    onChange = function(v) CONFIG.dump_every = v end,
  })
  panel.addSlider("MISC", {
    id = "rb_depth", label = "Max depth", min = 1, max = 8, step = 1,
    value = CONFIG.max_depth or 5,
    onChange = function(v) CONFIG.max_depth = v end,
  })
  panel.addSlider("MISC", {
    id = "rb_inst", label = "Max instances", min = 500, max = 20000, step = 500,
    value = CONFIG.max_instances or 6000,
    onChange = function(v) CONFIG.max_instances = math.floor(v) end,
  })
  panel.addSlider("MISC", {
    id = "rb_parts", label = "Part cap", min = 0, max = 4000, step = 100,
    value = CONFIG.max_parts or 1500,
    onChange = function(v) CONFIG.max_parts = math.floor(v) end,
  })
  panel.addButton("MISC", {
    id = "rb_dumpnow", label = "DUMP NOW (F7)",
    onClick = function() if RB.dump then RB.dump() end end,
  })
  panel.addButton("MISC", {
    id = "rb_flush", label = "FLUSH SPY",
    onClick = function() if RB.flush then RB.flush() end end,
  })
  panel.addButton("MISC", {
    id = "rb_clearlog", label = "CLEAR LOG",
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
  for _, t in ipairs(FEATURE_TABS) do panel.clearTab(t) end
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

-- status + log forwarding
local conn = task.spawn(function()
  while ALIVE do
    task.wait(0.5)
    if not ALIVE then break end
    local s = RB.stats or {}
    panel.setStatus(("dump %s · %d inst · %d prompts · %d remotes · %d ui · spy %d"):format(
      s.last_dump and os.date("%H:%M:%S", s.last_dump) or "--:--",
      s.instances or 0, s.prompts or 0, s.remotes or 0, s.ui or 0, s.events or 0))
    local logs = RB.logs
    if type(logs) == "table" then
      if #logs > lastLogCount then
        for i = lastLogCount + 1, #logs do panel.addLog(logs[i]) end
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
  if panel and panel.gui then pcall(function() panel.gui:Destroy() end) end
  _G.RB_UI_DESTROY = nil
  _G.RB_UI_REBUILD = nil
  _G.RB_UI = nil
end
_G.RB_UI_DESTROY = cleanup
_G.RB_UI = { destroy = cleanup, root = panel.gui }
