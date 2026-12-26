"""make_features_combat.py - combat-only feature set for the WW2 team-FPS game (place 86277251633288).

Writes games/86277251633288.lua + .json, and queues a place-tagged `ui` command so the
in-game loader (multi-game core) loads this spec only when game.PlaceId == 86277251633288.

Run:  py -3 make_features_combat.py            (builds + queues ui)
      py -3 make_features_combat.py --noqueue (builds files only)
"""
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMMANDS = os.path.join(HERE, "rb_commands.json")
GAMES = os.path.join(HERE, "games")
PLACE = "86277251633288"


def lua_literal(o):
    if o is None:
        return "nil"
    if isinstance(o, bool):
        return "true" if o else "false"
    if isinstance(o, (int, float)):
        return repr(o)
    if isinstance(o, str):
        return json.dumps(o, ensure_ascii=False)
    if isinstance(o, (list, tuple)):
        return "{" + ",".join(lua_literal(x) for x in o) + "}"
    if isinstance(o, dict):
        return "{" + ",".join("[%s]=%s" % (lua_literal(k), lua_literal(v)) for k, v in o.items()) + "}"
    return lua_literal(str(o))


CORE = r"""
local plr = game:GetService("Players").LocalPlayer
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local COLORS = {
  Red = Color3.fromRGB(255, 60, 60), Green = Color3.fromRGB(60, 255, 90), Cyan = Color3.fromRGB(0, 220, 255),
  Yellow = Color3.fromRGB(255, 230, 60), Magenta = Color3.fromRGB(255, 60, 255), White = Color3.fromRGB(255, 255, 255),
  Orange = Color3.fromRGB(255, 150, 40), Blue = Color3.fromRGB(70, 130, 255), Pink = Color3.fromRGB(255, 120, 180),
}
local function col(name, def)
  return COLORS[tostring(name or "")] or COLORS[def or "Cyan"]
end
local function cfg(name, def)
  local v = _G["RB_CFG_" .. name]
  if v == nil then return def end
  return v
end
local keyMap = {
  ["Right Mouse"] = Enum.UserInputType.MouseButton2, ["Left Mouse"] = Enum.UserInputType.MouseButton1,
  ["E"] = Enum.KeyCode.E, ["Q"] = Enum.KeyCode.Q, ["C"] = Enum.KeyCode.C, ["Shift"] = Enum.KeyCode.LeftShift,
}
local held = {}
UIS.InputBegan:Connect(function(i) held[i.UserInputType] = true held[i.KeyCode] = true end)
UIS.InputEnded:Connect(function(i) held[i.UserInputType] = false held[i.KeyCode] = false end)
local function keyDown(name)
  local k = keyMap[tostring(name or "")]
  if not k then return false end
  return held[k] == true
end
local function cam() return workspace.CurrentCamera end
local function targets(teamCheck)
  local out = {}
  for _, p in ipairs(Players:GetPlayers()) do
    if p ~= plr and p.Character then
      local hum = p.Character:FindFirstChildOfClass("Humanoid")
      local hrp = p.Character:FindFirstChild("HumanoidRootPart")
      if hum and hum.Health > 0 and hrp then
        local skip = false
        if teamCheck and plr.Team and p.Team and plr.Team == p.Team then skip = true end
        if not skip then out[#out + 1] = { pl = p, char = p.Character, hum = hum, hrp = hrp } end
      end
    end
  end
  return out
end
local function posOf(t, which)
  local c = t.char
  local part
  if which == "Torso" then part = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso") or t.hrp
  else part = c:FindFirstChild("Head") or t.hrp end
  return part and part.Position or t.hrp.Position
end
local function visible(from, to, char)
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances = { plr.Character, char, workspace.CurrentCamera }
  local d = to - from
  local hit = workspace:Raycast(from, d, params)
  return hit == nil or hit.Instance:IsDescendantOf(char) or hit.Distance >= d.Magnitude - 1
end
local function w2s(p)
  local c = workspace.CurrentCamera
  if not c then return nil end
  local v, on = c:WorldToViewportPoint(p)
  if not on then return nil end
  return Vector2.new(v.X, v.Y), v.Z
end
local function fovDist(p)
  local c = workspace.CurrentCamera
  if not c then return nil end
  local s = w2s(p)
  if not s then return nil end
  local vs = c.ViewportSize
  return (s - Vector2.new(vs.X * 0.5, vs.Y * 0.5)).Magnitude
end
local function toolOf()
  local c = plr.Character
  if not c then return nil end
  return c:FindFirstChildOfClass("Tool") or (plr:FindFirstChildOfClass("Backpack") and plr.Backpack:FindFirstChildOfClass("Tool"))
end
"""

COLORS_OPTIONS = ["Red", "Green", "Cyan", "Yellow", "Magenta", "White", "Orange", "Blue", "Pink"]

FEATURES = []


def add(**kw):
    FEATURES.append(kw)


def sect(tab, label):
    FEATURES.append({"id": "sec_" + label.lower().replace(" ", "_"), "type": "section", "tab": tab, "label": label})


# ===================================================================== ESP
sect("ESP", "Visuals")
add(id="esp_master", type="toggle", tab="ESP", label="ESP master", default=False,
    description="Draw ESP for enemy players (box, glow, name, health, distance)",
    onEnable=CORE + r"""
if _G.RB_T_esp then pcall(task.cancel, _G.RB_T_esp) _G.RB_T_esp = nil end
local CAN_DRAW = type(Drawing) == "table"
local objs = {}
local hls = {}
local function setv(o, v)
  if o and o.Visible ~= v then pcall(function() o.Visible = v end) end
end
local function clearObj(o)
  if not o then return end
  setv(o.box, false) setv(o.fill, false) setv(o.name, false) setv(o.hpbg, false) setv(o.hp, false) setv(o.dist, false)
end
local function newObj()
  local o = {}
  if CAN_DRAW then
    o.box = Drawing.new("Square") o.box.Thickness = 1.5 o.box.Filled = false
    o.fill = Drawing.new("Square") o.fill.Filled = true o.fill.Thickness = 0
    o.name = Drawing.new("Text") o.name.Center = true o.name.Outline = true
    o.dist = Drawing.new("Text") o.dist.Center = true o.dist.Outline = true
    o.hpbg = Drawing.new("Square") o.hpbg.Filled = true o.hpbg.Thickness = 0
    o.hp = Drawing.new("Square") o.hp.Filled = true o.hp.Thickness = 0
  end
  return o
end
_G.RB_T_esp = task.spawn(function()
  while true do
    task.wait()
    local c = workspace.CurrentCamera
    local alive = {}
    local teamCheck = cfg("ESP_TEAMCHECK", true) ~= false
    local maxd = tonumber(cfg("ESP_MAXDIST", 900)) or 900
    local boxOn = cfg("ESP_BOXES", true) ~= false
    local corner = cfg("ESP_CORNER", true) ~= false
    local boxCol = col(cfg("ESP_BOX_COLOR", "Cyan"))
    local boxAlpha = (tonumber(cfg("ESP_BOX_OPACITY", 100)) or 100) / 100
    local fillOn = cfg("ESP_FILL", false) == true
    local fillAlpha = (tonumber(cfg("ESP_FILL_OPACITY", 15)) or 15) / 100
    local glowOn = cfg("ESP_GLOW", true) ~= false
    local glowCol = col(cfg("ESP_GLOW_COLOR", "Cyan"))
    local glowAlpha = (tonumber(cfg("ESP_GLOW_OPACITY", 45)) or 45) / 100
    local textOn = cfg("ESP_TEXT", true) ~= false
    local nameOn = cfg("ESP_NAME", true) ~= false
    local hpOn = cfg("ESP_HEALTH", true) ~= false
    local distOn = cfg("ESP_DISTANCE", true) ~= false
    local textCol = col(cfg("ESP_TEXT_COLOR", "White"))
    local textSize = tonumber(cfg("ESP_TEXT_SIZE", 13)) or 13
    if c then
      for _, t in ipairs(targets(teamCheck)) do
        local hrp = t.hrp
        local dist = (hrp.Position - c.CFrame.Position).Magnitude
        if dist <= maxd then
          local head = t.char:FindFirstChild("Head")
          local topP = (head and head.Position or hrp.Position) + Vector3.new(0, 0.6, 0)
          local botP = hrp.Position - Vector3.new(0, 3, 0)
          local sTop = w2s(topP)
          local sBot = w2s(botP)
          if sTop and sBot then
            local h = math.abs(sBot.Y - sTop.Y)
            local w = math.max(10, h * 0.55)
            local x = sTop.X - w * 0.5
            local y = math.min(sTop.Y, sBot.Y)
            local o = objs[t.pl]
            if not o then o = newObj() objs[t.pl] = o end
            if boxOn and CAN_DRAW and o.box then
              o.box.Visible = true
              o.box.Color = boxCol
              o.box.Transparency = boxAlpha
              o.box.Size = Vector2.new(w, h)
              o.box.Position = Vector2.new(x, y)
              o.box.Thickness = corner and 2 or 1.5
            elseif o.box then o.box.Visible = false end
            if fillOn and CAN_DRAW and o.fill then
              o.fill.Visible = true
              o.fill.Color = boxCol
              o.fill.Transparency = fillAlpha
              o.fill.Size = Vector2.new(w, h)
              o.fill.Position = Vector2.new(x, y)
            elseif o.fill then o.fill.Visible = false end
            if hpOn and CAN_DRAW and o.hp and o.hpbg then
              local frac = math.clamp(t.hum.Health / math.max(1, t.hum.MaxHealth), 0, 1)
              local hh = h * frac
              o.hpbg.Visible = true
              o.hpbg.Color = Color3.new(0, 0, 0)
              o.hpbg.Transparency = 0.6
              o.hpbg.Size = Vector2.new(4, h)
              o.hpbg.Position = Vector2.new(x - 7, y)
              o.hp.Visible = true
              o.hp.Color = Color3.fromRGB(60, 255, 90)
              o.hp.Transparency = 0.1
              o.hp.Size = Vector2.new(4, hh)
              o.hp.Position = Vector2.new(x - 7, y + (h - hh))
            else
              setv(o.hp, false) setv(o.hpbg, false)
            end
            if textOn and CAN_DRAW and o.name then
              o.name.Visible = nameOn
              o.name.Color = textCol
              o.name.Size = textSize
              o.name.Text = t.pl.Name
              o.name.Position = Vector2.new(sTop.X, y - textSize - 2)
            elseif o.name then o.name.Visible = false end
            if textOn and distOn and CAN_DRAW and o.dist then
              o.dist.Visible = true
              o.dist.Color = textCol
              o.dist.Size = math.max(10, textSize - 2)
              o.dist.Text = string.format("%dm", math.floor(dist))
              o.dist.Position = Vector2.new(sTop.X, y + h + 2)
            elseif o.dist then o.dist.Visible = false end
            alive[t.pl] = true
            -- glow via Highlight
            if glowOn then
              local hl = hls[t.pl]
              if not hl or hl.Parent ~= t.char then
                if hl then pcall(function() hl:Destroy() end) end
                hl = Instance.new("Highlight")
                hl.Name = "RB_Glow"
                hl.Parent = t.char
                hls[t.pl] = hl
              end
              hl.FillColor = glowCol
              hl.OutlineColor = glowCol
              hl.FillTransparency = 1 - glowAlpha
              hl.OutlineTransparency = 0.1
              hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
              hl.Enabled = true
            else
              local hl = hls[t.pl]
              if hl then pcall(function() hl:Destroy() end) hls[t.pl] = nil end
            end
          end
        end
      end
    end
    for pl, o in pairs(objs) do
      if not alive[pl] then clearObj(o) end
    end
    if not glowOn then
      for pl, hl in pairs(hls) do pcall(function() hl:Destroy() end) hls[pl] = nil end
    end
  end
end)
""",
    onDisable=r"""
if _G.RB_T_esp then pcall(task.cancel, _G.RB_T_esp) _G.RB_T_esp = nil end
pcall(function()
  for _, ch in ipairs(workspace:GetChildren()) do
    for _, d in ipairs(ch:GetDescendants()) do
      if d.Name == "RB_Glow" and d:IsA("Highlight") then d:Destroy() end
    end
  end
  for _, g in ipairs(game.Players.LocalPlayer.PlayerGui:GetChildren()) do end
end)
""")

add(id="esp_teamcheck", type="toggle", tab="ESP", label="Team check (skip teammates)", default=True,
    onEnable=r"_G.RB_CFG_ESP_TEAMCHECK = true", onDisable=r"_G.RB_CFG_ESP_TEAMCHECK = false")
add(id="esp_maxdist", type="slider", tab="ESP", label="ESP max distance", min=100, max=2000, step=50, default=900,
    onChange=r"_G.RB_CFG_ESP_MAXDIST = _G.RB_LAST_VALUE")
add(id="esp_boxes", type="toggle", tab="ESP", label="Draw boxes", default=True,
    onEnable=r"_G.RB_CFG_ESP_BOXES = true", onDisable=r"_G.RB_CFG_ESP_BOXES = false")
add(id="esp_corner", type="toggle", tab="ESP", label="Thicker box outline", default=True,
    onEnable=r"_G.RB_CFG_ESP_CORNER = true", onDisable=r"_G.RB_CFG_ESP_CORNER = false")
add(id="esp_box_color", type="dropdown", tab="ESP", label="Box colour", default="Cyan", options=COLORS_OPTIONS,
    onChange=r"_G.RB_CFG_ESP_BOX_COLOR = _G.RB_LAST_VALUE")
add(id="esp_box_opacity", type="slider", tab="ESP", label="Box opacity", min=10, max=100, step=5, default=100,
    onChange=r"_G.RB_CFG_ESP_BOX_OPACITY = _G.RB_LAST_VALUE")
add(id="esp_fill", type="toggle", tab="ESP", label="Box fill", default=False,
    onEnable=r"_G.RB_CFG_ESP_FILL = true", onDisable=r"_G.RB_CFG_ESP_FILL = false")
add(id="esp_fill_opacity", type="slider", tab="ESP", label="Fill opacity", min=0, max=100, step=5, default=15,
    onChange=r"_G.RB_CFG_ESP_FILL_OPACITY = _G.RB_LAST_VALUE")
add(id="esp_glow", type="toggle", tab="ESP", label="Glow (Highlight)", default=True,
    onEnable=r"_G.RB_CFG_ESP_GLOW = true", onDisable=r"_G.RB_CFG_ESP_GLOW = false")
add(id="esp_glow_color", type="dropdown", tab="ESP", label="Glow colour", default="Cyan", options=COLORS_OPTIONS,
    onChange=r"_G.RB_CFG_ESP_GLOW_COLOR = _G.RB_LAST_VALUE")
add(id="esp_glow_opacity", type="slider", tab="ESP", label="Glow strength", min=0, max=100, step=5, default=45,
    onChange=r"_G.RB_CFG_ESP_GLOW_OPACITY = _G.RB_LAST_VALUE")
add(id="esp_text", type="toggle", tab="ESP", label="Draw text (name/distance)", default=True,
    onEnable=r"_G.RB_CFG_ESP_TEXT = true", onDisable=r"_G.RB_CFG_ESP_TEXT = false")
add(id="esp_name", type="toggle", tab="ESP", label="Name text", default=True,
    onEnable=r"_G.RB_CFG_ESP_NAME = true", onDisable=r"_G.RB_CFG_ESP_NAME = false")
add(id="esp_health", type="toggle", tab="ESP", label="Health bar", default=True,
    onEnable=r"_G.RB_CFG_ESP_HEALTH = true", onDisable=r"_G.RB_CFG_ESP_HEALTH = false")
add(id="esp_distance", type="toggle", tab="ESP", label="Distance text", default=True,
    onEnable=r"_G.RB_CFG_ESP_DISTANCE = true", onDisable=r"_G.RB_CFG_ESP_DISTANCE = false")
add(id="esp_text_color", type="dropdown", tab="ESP", label="Text colour", default="White", options=COLORS_OPTIONS,
    onChange=r"_G.RB_CFG_ESP_TEXT_COLOR = _G.RB_LAST_VALUE")
add(id="esp_text_size", type="slider", tab="ESP", label="Text size", min=8, max=22, step=1, default=13,
    onChange=r"_G.RB_CFG_ESP_TEXT_SIZE = _G.RB_LAST_VALUE")

# ===================================================================== COMBAT
sect("COMBAT", "Aimbot")
add(id="aim_master", type="toggle", tab="COMBAT", label="Aimbot", default=False,
    description="Camera aim lock on nearest enemy inside FOV while aim key is held",
    onEnable=CORE + r"""
if _G.RB_T_aim then pcall(task.cancel, _G.RB_T_aim) _G.RB_T_aim = nil end
if _G.RB_AIM_BIND then pcall(function() RunService:UnbindFromRenderStep("rb_aim") end) end
local circle
local CAN_DRAW = type(Drawing) == "table"
if CAN_DRAW then circle = Drawing.new("Circle") circle.Thickness = 1.5 circle.Filled = false circle.Visible = false end
local function pick()
  local c = workspace.CurrentCamera
  if not c then return nil end
  local fov = tonumber(cfg("AIM_FOV", 150)) or 150
  local best, bestd, bestPos = nil, fov, nil
  for _, t in ipairs(targets(cfg("AIM_TEAMCHECK", true) ~= false)) do
    local p = posOf(t, tostring(cfg("AIM_PART", "Head")))
    local d = fovDist(p)
    if d and d < bestd then
      if cfg("AIM_WALLCHECK", true) == false or visible(c.CFrame.Position, p, t.char) then
        bestd, best, bestPos = d, t, p
      end
    end
  end
  return best, bestPos
end
local function onStep()
  local c = workspace.CurrentCamera
  if not c then return end
  local fov = tonumber(cfg("AIM_FOV", 150)) or 150
  if circle then
    circle.Visible = cfg("AIM_FOV_CIRCLE", true) ~= false
    local vs = c.ViewportSize
    circle.Position = Vector2.new(vs.X * 0.5, vs.Y * 0.5)
    circle.Radius = fov
    circle.Color = col(cfg("AIM_FOV_COLOR", "White"))
  end
  if keyDown(cfg("AIM_KEY", "Right Mouse")) then
    local t, p = pick()
    if p then
      local smooth = tonumber(cfg("AIM_SMOOTH", 25)) or 25
      local snap = (tonumber(cfg("AIM_SNAP", 100)) or 100) / 100
      local want = CFrame.lookAt(c.CFrame.Position, p)
      local alpha = math.clamp((1 - (smooth - 1) / 99), 0.01, 1) * snap
      c.CFrame = c.CFrame:Lerp(want, alpha)
    end
  end
end
_G.RB_AIM_BIND = true
RunService:BindToRenderStep("rb_aim", Enum.RenderPriority.Camera.Value + 1, onStep)
""",
    onDisable=r"""
if _G.RB_AIM_BIND then pcall(function() RunService:UnbindFromRenderStep("rb_aim") end) _G.RB_AIM_BIND = nil end
""")

add(id="aim_key", type="dropdown", tab="COMBAT", label="Aim key", default="Right Mouse",
    options=["Right Mouse", "Left Mouse", "E", "Q", "C", "Shift"],
    onChange=r"_G.RB_CFG_AIM_KEY = _G.RB_LAST_VALUE")
add(id="aim_part", type="dropdown", tab="COMBAT", label="Aim part", default="Head",
    options=["Head", "Torso"],
    onChange=r"_G.RB_CFG_AIM_PART = _G.RB_LAST_VALUE")
add(id="aim_fov", type="slider", tab="COMBAT", label="Aim FOV radius (px)", min=10, max=600, step=5, default=150,
    onChange=r"_G.RB_CFG_AIM_FOV = _G.RB_LAST_VALUE")
add(id="aim_smooth", type="slider", tab="COMBAT", label="Smoothness (1 fast - 100 slow)", min=1, max=100, step=1, default=25,
    onChange=r"_G.RB_CFG_AIM_SMOOTH = _G.RB_LAST_VALUE")
add(id="aim_snap", type="slider", tab="COMBAT", label="Snap strength %", min=1, max=100, step=1, default=100,
    onChange=r"_G.RB_CFG_AIM_SNAP = _G.RB_LAST_VALUE")
add(id="aim_fov_circle", type="toggle", tab="COMBAT", label="Draw FOV circle", default=True,
    onEnable=r"_G.RB_CFG_AIM_FOV_CIRCLE = true", onDisable=r"_G.RB_CFG_AIM_FOV_CIRCLE = false")
add(id="aim_fov_color", type="dropdown", tab="COMBAT", label="FOV circle colour", default="White", options=COLORS_OPTIONS,
    onChange=r"_G.RB_CFG_AIM_FOV_COLOR = _G.RB_LAST_VALUE")
add(id="aim_wallcheck", type="toggle", tab="COMBAT", label="Wall check", default=True,
    onEnable=r"_G.RB_CFG_AIM_WALLCHECK = true", onDisable=r"_G.RB_CFG_AIM_WALLCHECK = false")
add(id="aim_teamcheck", type="toggle", tab="COMBAT", label="Team check", default=True,
    onEnable=r"_G.RB_CFG_AIM_TEAMCHECK = true", onDisable=r"_G.RB_CFG_AIM_TEAMCHECK = false")

sect("COMBAT", "Triggerbot")
add(id="trig_master", type="toggle", tab="COMBAT", label="Triggerbot", default=False,
    description="Auto fires the equipped weapon when an enemy is within trigger FOV (optional wall/team checks)",
    onEnable=CORE + r"""
if _G.RB_T_trig then pcall(task.cancel, _G.RB_T_trig) _G.RB_T_trig = nil end
_G.RB_T_trig = task.spawn(function()
  local last = 0
  while true do
    pcall(function()
      local c = workspace.CurrentCamera
      local ch = plr.Character
      if c and ch then
        local fov = tonumber(cfg("TRIG_FOV", 30)) or 30
        local hitT = nil
        for _, t in ipairs(targets(cfg("TRIG_TEAMCHECK", true) ~= false)) do
          local p = posOf(t, "Head")
          local d = fovDist(p)
          if d and d <= fov then
            if cfg("TRIG_WALLCHECK", true) == false or visible(c.CFrame.Position, p, t.char) then
              hitT = t
              break
            end
          end
        end
        if hitT then
          local delay = (tonumber(cfg("TRIG_DELAY", 60)) or 60) / 1000
          if os.clock() - last >= delay then
            local tool = ch:FindFirstChildOfClass("Tool")
            if tool then
              last = os.clock()
              pcall(function() tool:Activate() end)
            end
          end
        end
      end
    end)
    task.wait()
  end
end)
""",
    onDisable=r"if _G.RB_T_trig then pcall(task.cancel, _G.RB_T_trig) _G.RB_T_trig = nil end")

add(id="trig_fov", type="slider", tab="COMBAT", label="Trigger FOV radius (px)", min=5, max=200, step=5, default=30,
    onChange=r"_G.RB_CFG_TRIG_FOV = _G.RB_LAST_VALUE")
add(id="trig_delay", type="slider", tab="COMBAT", label="Trigger delay (ms)", min=0, max=400, step=10, default=60,
    onChange=r"_G.RB_CFG_TRIG_DELAY = _G.RB_LAST_VALUE")
add(id="trig_wallcheck", type="toggle", tab="COMBAT", label="Trigger wall check", default=True,
    onEnable=r"_G.RB_CFG_TRIG_WALLCHECK = true", onDisable=r"_G.RB_CFG_TRIG_WALLCHECK = false")
add(id="trig_teamcheck", type="toggle", tab="COMBAT", label="Trigger team check", default=True,
    onEnable=r"_G.RB_CFG_TRIG_TEAMCHECK = true", onDisable=r"_G.RB_CFG_TRIG_TEAMCHECK = false")

# ===================================================================== EXPLOIT
sect("EXPLOIT", "Silent aim")
add(id="silent_master", type="toggle", tab="EXPLOIT", label="Silent aim (redirect Fire target)", default=False,
    description="Hooks WeaponAction:FireServer - the 'Fire' aim point is replaced with the nearest enemy part (server does the raycast from your origin)",
    onEnable=CORE + r"""
local RS = game:GetService("ReplicatedStorage")
local WA = RS:FindFirstChild("WeaponAction")
if not WA then if type(_G.RB.log) == "function" then _G.RB.log("silent: WeaponAction not found") end return end
if _G.RB_SILENT_OLD then pcall(function() hookmetamethod(game, "__namecall", _G.RB_SILENT_OLD) end) end
local function nearest(teamCheck, maxdist)
  local c = workspace.CurrentCamera
  if not c then return nil end
  local cp = c.CFrame.Position
  local best, bestd, bestPos = nil, maxdist or 700, nil
  for _, t in ipairs(targets(teamCheck)) do
    local p = posOf(t, tostring(cfg("SILENT_PART", "Head")))
    local d = (p - cp).Magnitude
    if d < bestd then bestd, best, bestPos = d, t, p end
  end
  return bestPos
end
local old
old = hookmetamethod(game, "__namecall", function(self, ...)
  local method = getnamecallmethod()
  if method == "FireServer" and self == WA and not checkcaller() then
    local args = table.pack(...)
    if args[1] and args[2] == "Fire" then
      local p = nearest(cfg("SILENT_TEAMCHECK", true) ~= false, tonumber(cfg("SILENT_MAXDIST", 700)) or 700)
      if p then args[3] = p end
      return old(self, table.unpack(args, 1, args.n))
    end
  end
  return old(self, ...)
end)
_G.RB_SILENT_OLD = old
if type(_G.RB.log) == "function" then _G.RB.log("silent aim hook installed") end
""",
    onDisable=r"""
if _G.RB_SILENT_OLD then pcall(function() hookmetamethod(game, "__namecall", _G.RB_SILENT_OLD) end) _G.RB_SILENT_OLD = nil end
""")
add(id="silent_part", type="dropdown", tab="EXPLOIT", label="Silent aim part", default="Head", options=["Head", "Torso"],
    onChange=r"_G.RB_CFG_SILENT_PART = _G.RB_LAST_VALUE")
add(id="silent_maxdist", type="slider", tab="EXPLOIT", label="Silent aim max distance", min=100, max=1500, step=50, default=700,
    onChange=r"_G.RB_CFG_SILENT_MAXDIST = _G.RB_LAST_VALUE")
add(id="silent_teamcheck", type="toggle", tab="EXPLOIT", label="Silent aim team check", default=True,
    onEnable=r"_G.RB_CFG_SILENT_TEAMCHECK = true", onDisable=r"_G.RB_CFG_SILENT_TEAMCHECK = false")

sect("EXPLOIT", "Magic bullets")
add(id="magic_master", type="toggle", tab="EXPLOIT", label="Magic bullets (direct Fire at target)", default=False,
    description="While held LMB with a weapon equipped: sends WeaponAction FireServer directly at the nearest enemy part (uses ShotPattern.getOrigin for the origin)",
    onEnable=CORE + r"""
if _G.RB_T_magic then pcall(task.cancel, _G.RB_T_magic) _G.RB_T_magic = nil end
local RS = game:GetService("ReplicatedStorage")
local WA = RS:FindFirstChild("WeaponAction")
local SP = RS:FindFirstChild("ShotPattern")
if not WA then if type(_G.RB.log) == "function" then _G.RB.log("magic: WeaponAction not found") end return end
_G.RB_T_magic = task.spawn(function()
  local last = 0
  while true do
    task.wait()
    pcall(function()
      if not keyDown("Left Mouse") then return end
      local ch = plr.Character
      if not ch then return end
      local tool = ch:FindFirstChildOfClass("Tool")
      if not tool then return end
      local c = workspace.CurrentCamera
      if not c then return end
      local maxd = tonumber(cfg("MAGIC_MAXDIST", 700)) or 700
      local best, bestd, bestPos = nil, maxd, nil
      for _, t in ipairs(targets(cfg("MAGIC_TEAMCHECK", true) ~= false)) do
        local p = posOf(t, tostring(cfg("MAGIC_PART", "Head")))
        local d = (p - c.CFrame.Position).Magnitude
        if d < bestd then bestd, best, bestPos = d, t, p end
      end
      if not bestPos then return end
      if os.clock() - last < 0.08 then return end
      last = os.clock()
      local origin = c.CFrame.Position
      if SP then
        local ok, o = pcall(function()
          local hrp = ch:FindFirstChild("HumanoidRootPart")
          local hum = ch:FindFirstChildOfClass("Humanoid")
          return require(SP).getOrigin(tool, hrp, hum)
        end)
        if ok and typeof(o) == "Vector3" then origin = o end
      end
      WA:FireServer(tool, "Fire", bestPos, origin)
    end)
  end
end)
""",
    onDisable=r"if _G.RB_T_magic then pcall(task.cancel, _G.RB_T_magic) _G.RB_T_magic = nil end")
add(id="magic_part", type="dropdown", tab="EXPLOIT", label="Magic aim part", default="Head", options=["Head", "Torso"],
    onChange=r"_G.RB_CFG_MAGIC_PART = _G.RB_LAST_VALUE")
add(id="magic_maxdist", type="slider", tab="EXPLOIT", label="Magic max distance", min=100, max=2000, step=50, default=700,
    onChange=r"_G.RB_CFG_MAGIC_MAXDIST = _G.RB_LAST_VALUE")
add(id="magic_teamcheck", type="toggle", tab="EXPLOIT", label="Magic team check", default=True,
    onEnable=r"_G.RB_CFG_MAGIC_TEAMCHECK = true", onDisable=r"_G.RB_CFG_MAGIC_TEAMCHECK = false")

# ===================================================================== MOVEMENT
sect("MOVEMENT", "Glitches")
add(id="mv_speed", type="slider", tab="MOVEMENT", label="Walk speed", min=16, max=250, step=2, default=16,
    onChange=CORE + r"""
if _G.RB_T_speed then pcall(task.cancel, _G.RB_T_speed) _G.RB_T_speed = nil end
local spd = tonumber(_G.RB_LAST_VALUE) or 16
if spd <= 16 then return end
_G.RB_T_speed = task.spawn(function()
  while true do
    local ch = plr.Character
    local h = ch and ch:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = spd end
    task.wait(0.15)
  end
end)
""")
add(id="mv_jump", type="slider", tab="MOVEMENT", label="Jump power", min=50, max=400, step=5, default=50,
    onChange=CORE + r"""
if _G.RB_T_jump then pcall(task.cancel, _G.RB_T_jump) _G.RB_T_jump = nil end
local jp = tonumber(_G.RB_LAST_VALUE) or 50
if jp <= 50 then return end
_G.RB_T_jump = task.spawn(function()
  while true do
    local ch = plr.Character
    local h = ch and ch:FindFirstChildOfClass("Humanoid")
    if h then
      h.UseJumpPower = true
      h.JumpPower = jp
    end
    task.wait(0.15)
  end
end)
""")
add(id="mv_infjump", type="toggle", tab="MOVEMENT", label="Infinite jump", default=False,
    onEnable=CORE + r"""
if _G.RB_T_infjump then pcall(task.cancel, _G.RB_T_infjump) _G.RB_T_infjump = nil end
_G.RB_T_infjump = task.spawn(function()
  while true do
    local ch = plr.Character
    local h = ch and ch:FindFirstChildOfClass("Humanoid")
    if h and h:GetState() ~= Enum.HumanoidStateType.Jumping and keyDown("Shift") then
      pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end
    task.wait(0.05)
  end
end)
""",
    onDisable=r"if _G.RB_T_infjump then pcall(task.cancel, _G.RB_T_infjump) _G.RB_T_infjump = nil end")

add(id="mv_noclip", type="toggle", tab="MOVEMENT", label="Noclip", default=False,
    onEnable=CORE + r"""
if _G.RB_T_noclip then pcall(task.cancel, _G.RB_T_noclip) _G.RB_T_noclip = nil end
_G.RB_T_noclip = task.spawn(function()
  while true do
    local ch = plr.Character
    if ch then
      for _, p in ipairs(ch:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
      end
    end
    task.wait(0.1)
  end
end)
""",
    onDisable=CORE + r"""
if _G.RB_T_noclip then pcall(task.cancel, _G.RB_T_noclip) _G.RB_T_noclip = nil end
local ch = plr.Character
if ch then
  for _, p in ipairs(ch:GetDescendants()) do
    if p:IsA("BasePart") then p.CanCollide = true end
  end
end
""")


def main():
    os.makedirs(GAMES, exist_ok=True)
    with open(os.path.join(GAMES, PLACE + ".lua"), "w", encoding="utf-8") as f:
        f.write("return {features=" + lua_literal(FEATURES) + "}\n")
    with open(os.path.join(GAMES, PLACE + ".json"), "w", encoding="utf-8") as f:
        json.dump(FEATURES, f, ensure_ascii=False, indent=1)
    print("wrote games/%s.lua  features=%d" % (PLACE, len(FEATURES)))
    if "--noqueue" in sys.argv:
        return
    try:
        with open(COMMANDS, encoding="utf-8") as f:
            cmds = json.load(f)
        if not isinstance(cmds, list):
            cmds = []
    except Exception:
        cmds = []
    nid = max([int(c.get("id") or 0) for c in cmds] + [int(time.time())]) + 1
    cmds.append({"id": nid, "kind": "ui", "place": PLACE, "features": FEATURES})
    if len(cmds) > 500:
        cmds = cmds[-500:]
    tmp = COMMANDS + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(cmds, f, ensure_ascii=False)
    for _ in range(60):
        try:
            os.replace(tmp, COMMANDS)
            break
        except PermissionError:
            time.sleep(0.25)
    print("queued ui command id", nid, "place", PLACE)


if __name__ == "__main__":
    main()
