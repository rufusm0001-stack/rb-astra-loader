-- view.lua — adapter: loads skin.lua (UI framework) and wires _G.RB_FEATURES into its pages.
-- Feature spec: { id, type = toggle|slider|range|dropdown|pill|button|section|keybind|theme,
--   tab = FARM|COMBAT|PLAYER|MOVEMENT|EXPLOIT|BUILD|GEAR|TRAITS|TELEPORT|ESP, label, description, default, value,
--   min, max, step, options, onEnable, onDisable, onChange, onClick, code }
-- Action code runs via loadstring; _G.RB_LAST_VALUE holds the control value.

local RB = _G.RB or {}
-- capture inventory pushes (Gather OnClientEvent "inv") into _G.RB_INV for gear checks
pcall(function()
  local G = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
  G = G and G:FindFirstChild("Gather")
  if G and not _G.RB_INV_CONN then
    _G.RB_INV_CONN = G.OnClientEvent:Connect(function(a1, a2)
      if a1 == "inv" then
        _G.RB_INV = a2
        if type(RB.log) == "function" then pcall(RB.log, "inv updated") end
      end
    end)
  end
end)
local REPO = _G.RB_REPO_BASE or "https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/"

if type(_G.RB_UI_DESTROY) == "function" then pcall(_G.RB_UI_DESTROY) end

local function uiLog(msg)
  if type(RB.log) == "function" then pcall(RB.log, msg) else print("[view] " .. tostring(msg)) end
end

local srcPanel = _G.RB_UI_PANEL_SOURCE
if type(srcPanel) ~= "string" then
  local ok, res = pcall(function() return game:HttpGet(REPO .. "skin.lua", true) end)
  if ok then srcPanel = res end
end
if type(srcPanel) ~= "string" or #srcPanel == 0 then
  uiLog("skin fetch failed")
  return
end
local chunk, cerr = loadstring(srcPanel)
if not chunk then
  uiLog("skin load failed: " .. tostring(cerr))
  return
end
local okPanel, Panel = pcall(chunk)
if not okPanel or type(Panel) ~= "table" or type(Panel.BuildGui) ~= "function" then
  uiLog("skin error: " .. tostring(Panel))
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
  "Autofarm", "Combat", "Player", "Movement", "Exploit",
  "Build", "Gear", "Traits", "Teleport", "ESP",
}
local ALIAS = {
  FARM = "Autofarm", AUTOFARM = "Autofarm", COMBAT = "Combat", PLAYER = "Player",
  MOVEMENT = "Movement", CFRAME = "Movement", WALKSPEED = "Movement", EXPLOIT = "Exploit",
  BUILD = "Build", GEAR = "Gear", TRAITS = "Traits", TELEPORT = "Teleport", ESP = "ESP",
}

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
  return ALIAS[t] or "Autofarm"
end

local function addFeatureControl(f)
  local pageId = pageOf(f)
  local kind = f.type or "toggle"
  local spec = {
    id = f.id, type = kind, label = f.label or f.id, description = f.description or "",
    default = f.default, value = f.value,
    min = f.min, max = f.max, step = f.step,
    options = f.options,
    noSection = f.noSection,
    onClick = function() runAction(f.onClick or f.code, true) end,
    onChange = function(v) if f.onChange or f.code then runAction(f.onChange or f.code, v) end end,
    onEnable = function() runAction(f.onEnable or f.code, true) end,
    onDisable = function() runAction(f.onDisable, false) end,
  }
  if kind == "button" then
    spec.onChange, spec.onEnable, spec.onDisable = nil, nil, nil
  elseif kind == "toggle" then
    spec.onClick = nil
  elseif kind == "dropdown" or kind == "pill" or kind == "keybind" or kind == "range" or kind == "section" or kind == "theme" then
    spec.onClick = nil
  end
  local handle, err = api:addControl(pageId, spec)
  if not handle and err then uiLog("addControl " .. tostring(f.id) .. ": " .. tostring(err)) end
end

local lastLogCount = 0
local function rebuildFeatures()
  if not ALIVE then return end
  for _, pid in ipairs(PAGES) do pcall(function() api:clearPage(pid) end) end
  local list = _G.RB_FEATURES
  if type(list) == "table" then
    for _, f in ipairs(list) do
      if type(f) == "table" then pcall(addFeatureControl, f) end
    end
  end
end

_G.RB_UI_REBUILD = rebuildFeatures
pcall(rebuildFeatures)
-- sync runtime config (_G.RB_CFG_*) to the values the rebuilt UI is displaying (defaults)
do
  local list = _G.RB_FEATURES
  if type(list) == "table" then
    for _, f in ipairs(list) do
      if type(f) == "table" then
        local tp = tostring(f.type or "toggle")
        if type(f.onChange) == "string" and f.onChange ~= "" and f.default ~= nil then
          if tp == "dropdown" or tp == "slider" or tp == "range" or tp == "pill" or tp == "keybind" then
            pcall(runAction, f.onChange, f.default)
          end
        end
        if tp == "toggle" and f.default == true and type(f.onEnable) == "string" and f.onEnable ~= "" then
          pcall(runAction, f.onEnable, true)
        end
      end
    end
  end
end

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
  -- stop active feature loops/connections/guis from the old load so reloads don't duplicate ESP etc.
  if type(_G.RB_FEATURES) == "table" then
    for _, f in ipairs(_G.RB_FEATURES) do
      if type(f) == "table" and type(f.onDisable) == "string" and f.onDisable ~= "" then
        local fn = loadstring(f.onDisable)
        if fn then pcall(fn) end
      end
    end
  end
  pcall(function() if api and api.destroy then api:destroy() end end)
  _G.RB_UI_DESTROY = nil
  _G.RB_UI_REBUILD = nil
  _G.RB_UI = nil
end
_G.RB_UI_DESTROY = cleanup
_G.RB_UI = { destroy = cleanup, root = api, api = api }

local function unloadAll()
  if type(_G.RB_UNLOAD) == "function" then
    pcall(_G.RB_UNLOAD)
  else
    cleanup()
  end
end
api.onClose = unloadAll
