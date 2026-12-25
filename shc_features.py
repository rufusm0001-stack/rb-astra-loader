"""shc_features.py - standalone feature generator for the SHC panel.

Writes features.json + features.lua and queues a `ui` command in rb_commands.json
(same queue format as make_features.py). Run: py -3 shc_features.py
"""
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMMANDS = os.path.join(HERE, "rb_commands.json")
GAMES_DIR = os.path.join(HERE, "games")
DEFAULT_PLACE = "136461034864876"  # SHC
PLACE = DEFAULT_PLACE
if "--place" in sys.argv:
    _i = sys.argv.index("--place")
    if _i + 1 < len(sys.argv):
        PLACE = sys.argv[_i + 1]
FEATURES_FILE = os.path.join(GAMES_DIR, PLACE + ".json")
LUA_FILE = os.path.join(GAMES_DIR, PLACE + ".lua")

# Shared helpers prepended to every snippet (each snippet is its own loadstring chunk).
COMMON = r"""
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local plr = Players.LocalPlayer
local function log(m) local RB = _G.RB if RB and type(RB.log) == "function" then pcall(RB.log, tostring(m)) else print("[shc] " .. tostring(m)) end end
local function char() return plr.Character end
local function hrp() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = char() return c and c:FindFirstChildOfClass("Humanoid") end
local function num(v, d) v = tonumber(v) if v == nil or v ~= v then return d end return v end
local function clamp(v, a, b) if v < a then return a end if v > b then return b end return v end
local function remote(name) local s = RS:FindFirstChild("SHC") local r = s and s:FindFirstChild("Remotes") return r and r:FindFirstChild(name) end
local function world() return workspace:FindFirstChild("SHC_World") end
local function partOf(d)
  if d:IsA("BasePart") then return d end
  if d:IsA("Model") then return d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart", true) end
  return nil
end
local function promptPos(p)
  local par = p.Parent
  if not par then return nil end
  local bp = partOf(par)
  if bp then return bp.Position end
  if par:IsA("Attachment") then return par.WorldPosition end
  return nil
end
local function harvestPrompts(kind)
  local out = {}
  local w = world() local res = w and w:FindFirstChild("Resources")
  if not res then return out end
  for _, folderName in ipairs({"Wheat", "Plant fiber"}) do
    local f = res:FindFirstChild(folderName)
    if f then
      for _, d in ipairs(f:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.ActionText == "Harvest" and d.Enabled then
          if kind == nil or kind == "All" or d.ObjectText == kind then out[#out + 1] = d end
        end
      end
    end
  end
  return out
end
local function nearestPrompt(kind, radius)
  local r = hrp() if not r then return nil end
  local best, bd = nil, radius or math.huge
  for _, p in ipairs(harvestPrompts(kind)) do
    local pos = promptPos(p)
    if pos then
      local d = (pos - r.Position).Magnitude
      if d < bd then best, bd = p, d end
    end
  end
  return best, bd
end
local function tpTo(pos)
  local r = hrp() if not r or not pos then return false end
  r.AssemblyLinearVelocity = Vector3.zero
  r.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
  return true
end
local function firePrompt(p)
  if type(fireproximityprompt) == "function" then
    local ok = pcall(fireproximityprompt, p)
    if ok then return true end
  end
  p:InputHoldBegin()
  task.wait(math.max(p.HoldDuration, 0) + 0.1)
  p:InputHoldEnd()
  return true
end
local function nearestPlayer()
  local r = hrp() if not r then return nil end
  local best, bd = nil, math.huge
  for _, o in ipairs(Players:GetPlayers()) do
    if o ~= plr and o.Character then
      local orp = o.Character:FindFirstChild("HumanoidRootPart")
      if orp then
        local d = (orp.Position - r.Position).Magnitude
        if d < bd then best, bd = o, d end
      end
    end
  end
  return best, bd
end
local function stopTask(key)
  local t = _G[key]
  if t then pcall(task.cancel, t) end
  _G[key] = nil
end
local function stopConn(key)
  local c = _G[key]
  if c then pcall(function() c:Disconnect() end) end
  _G[key] = nil
end
"""


def act(body):
    """Wrap a snippet body with COMMON helpers and a pcall that logs errors."""
    return COMMON + "\nlocal __ok, __e = pcall(function()\n" + body.strip() + \
        "\nend)\nif not __ok then log(\"error: \" .. tostring(__e)) end\n"


FEATURES = []


def add(**kw):
    for k in ("onEnable", "onDisable", "onChange", "onClick"):
        if k in kw:
            kw[k] = act(kw[k])
    FEATURES.append(kw)


def section(fid, tab, label):
    add(id=fid, type="section", tab=tab, label=label)


# ---------------------------------------------------------------- AUTOFARM
section("sec_harvest", "AUTOFARM", "Harvest")
add(id="autoharvest", type="toggle", tab="AUTOFARM", label="Auto harvest",
    description="Loop: nearest Harvest prompt in radius, approach, fire, wait delay.", default=False,
    onEnable=r"""
stopTask("RB_T_autoharvest")
_G.RB_T_autoharvest = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local kind = _G.RB_CFG_HARVEST_KIND or "All"
      local radius = clamp(num(_G.RB_CFG_HARVEST_RADIUS, 150), 20, 2000)
      local delay = clamp(num(_G.RB_CFG_HARVEST_DELAY, 400), 50, 10000) / 1000
      local p = nearestPrompt(kind, radius)
      local r = hrp()
      if p and r then
        local pos = promptPos(p)
        if pos then
          if _G.RB_CFG_HARVEST_TP then
            tpTo(pos)
          else
            local h = hum()
            if h then
              h:MoveTo(pos)
              local t0 = os.clock()
              while os.clock() - t0 < 8 do
                local rr = hrp()
                if not rr or (rr.Position - pos).Magnitude <= math.max(p.MaxActivationDistance - 1, 4) then break end
                task.wait(0.1)
              end
            end
          end
          task.wait(0.15)
          firePrompt(p)
        end
      end
      task.wait(delay)
    end)
    if not ok then log("autoharvest: " .. tostring(e)) task.wait(1) end
  end
end)
log("autoharvest on")
""",
    onDisable=r"""stopTask("RB_T_autoharvest") log("autoharvest off")""")
add(id="harvest_kind", type="dropdown", tab="AUTOFARM", label="Harvest kind",
    options=["All", "Wheat", "Plant Fiber"], default="All",
    onChange=r"""_G.RB_CFG_HARVEST_KIND = tostring(_G.RB_LAST_VALUE or "All")""")
add(id="harvest_radius", type="slider", tab="AUTOFARM", label="Harvest radius",
    min=20, max=2000, step=10, default=150,
    onChange=r"""_G.RB_CFG_HARVEST_RADIUS = clamp(num(_G.RB_LAST_VALUE, 150), 20, 2000)""")
add(id="harvest_delay", type="slider", tab="AUTOFARM", label="Harvest delay (ms)",
    min=50, max=5000, step=50, default=400,
    onChange=r"""_G.RB_CFG_HARVEST_DELAY = clamp(num(_G.RB_LAST_VALUE, 400), 50, 5000)""")
add(id="harvest_approach", type="dropdown", tab="AUTOFARM", label="Approach",
    options=["Walk", "Teleport"], default="Walk",
    onChange=r"""_G.RB_CFG_HARVEST_TP = (_G.RB_LAST_VALUE == "Teleport")""")
add(id="harvest_once", type="button", tab="AUTOFARM", label="Harvest one nearest now",
    onClick=r"""
local p, d = nearestPrompt(_G.RB_CFG_HARVEST_KIND or "All", clamp(num(_G.RB_CFG_HARVEST_RADIUS, 150), 20, 2000))
if not p then log("no harvest prompt in radius") return end
tpTo(promptPos(p))
task.wait(0.2)
firePrompt(p)
log(("harvested %s at %.0f studs"):format(p.ObjectText, d))
""")
section("sec_drops", "AUTOFARM", "Drops")
add(id="autopickup", type="toggle", tab="AUTOFARM", label="Pick up nearby drops",
    description="Teleports onto parts under SHC_World.Drops within harvest radius.", default=False,
    onEnable=r"""
stopTask("RB_T_autopickup")
_G.RB_T_autopickup = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local w = world() local drops = w and w:FindFirstChild("Drops")
      local r = hrp()
      if drops and r then
        local radius = clamp(num(_G.RB_CFG_HARVEST_RADIUS, 150), 20, 2000)
        for _, d in ipairs(drops:GetChildren()) do
          local bp = partOf(d)
          local rr = hrp()
          if bp and rr and (bp.Position - rr.Position).Magnitude <= radius then
            tpTo(bp.Position)
            task.wait(0.3)
          end
        end
      end
      task.wait(1)
    end)
    if not ok then log("autopickup: " .. tostring(e)) task.wait(1) end
  end
end)
log("autopickup on")
""",
    onDisable=r"""stopTask("RB_T_autopickup") log("autopickup off")""")

# ---------------------------------------------------------------- PLAYER
STATS_BODY = r"""
local c = char()
local function a(o, k) if not o then return "nil" end return tostring(o:GetAttribute(k)) end
log(("XP=%s LifeXP=%s Rerolls=%s PickRerolls=%s VillageId=%s"):format(a(plr,"XP"), a(plr,"LifeXP"), a(plr,"Rerolls"), a(plr,"PickRerolls"), a(plr,"VillageId")))
log(("Chakra=%s/%s Str=%s Hunger=%s Element=%s Village=%s Job=%s Age=%s"):format(a(c,"Chakra"), a(c,"MaxChakra"), a(c,"Str"), a(c,"Hunger"), a(c,"Element"), a(c,"Village"), a(c,"Job"), a(c,"Age")))
log(("Traits=%s EyesOwned=%s Generation=%s Carrying=%s"):format(a(c,"Traits"), a(c,"EyesOwned"), a(c,"Generation"), a(c,"Carrying")))
"""
REROLL_BODY = r"""
local r = remote("Reroll") if not r then log("Reroll remote missing") return end
log("Reroll -> " .. tostring(r:InvokeServer()))
"""
RESPAWN_BODY = r"""
local r = remote("Respawn") if not r then log("Respawn remote missing") return end
r:FireServer() log("Respawn fired")
"""
section("sec_status", "PLAYER", "Status")
add(id="log_stats", type="button", tab="PLAYER", label="Log stats", onClick=STATS_BODY)
add(id="respawn", type="button", tab="PLAYER", label="Respawn", onClick=RESPAWN_BODY)
add(id="copy_pos", type="button", tab="PLAYER", label="Copy position", onClick=r"""
local r = hrp() if not r then log("no HumanoidRootPart") return end
local p = r.Position
local s = ("Vector3.new(%.1f, %.1f, %.1f)"):format(p.X, p.Y, p.Z)
if type(setclipboard) == "function" then setclipboard(s) log("copied " .. s) else log("pos " .. s) end
""")
add(id="reroll_life", type="button", tab="PLAYER", label="Reroll life",
    description="Consumes a reroll.", onClick=REROLL_BODY)
section("sec_misc", "PLAYER", "Misc")
add(id="antiafk", type="toggle", tab="PLAYER", label="Anti-AFK",
    description="Simulated click on Idled + small nudge every 60s.", default=False,
    onEnable=r"""
stopConn("RB_C_antiafk") stopTask("RB_T_antiafk")
local VU = game:GetService("VirtualUser")
_G.RB_C_antiafk = plr.Idled:Connect(function()
  pcall(function() VU:CaptureController() VU:ClickButton2(Vector2.new()) end)
end)
_G.RB_T_antiafk = task.spawn(function()
  while true do
    task.wait(60)
    pcall(function()
      local h = hum()
      if h then h.Jump = true end
    end)
  end
end)
log("anti-afk on")
""",
    onDisable=r"""stopConn("RB_C_antiafk") stopTask("RB_T_antiafk") log("anti-afk off")""")

# ---------------------------------------------------------------- MOVEMENT
RESET_MOVE = r"""
stopTask("RB_T_walkspeed") stopTask("RB_T_noclip") stopConn("RB_C_infjump") stopConn("RB_C_fly")
_G.RB_CFG_WALKSPEED = nil _G.RB_CFG_JUMPPOWER = nil
local h = hum()
if h then h.WalkSpeed = 16 h.UseJumpPower = true h.JumpPower = 50 h.PlatformStand = false end
local c = char()
if c then for _, d in ipairs(c:GetDescendants()) do if d:IsA("BasePart") and _G.RB_NOCLIP_ORIG and _G.RB_NOCLIP_ORIG[d] ~= nil then d.CanCollide = _G.RB_NOCLIP_ORIG[d] end end end
_G.RB_NOCLIP_ORIG = nil
log("movement reset")
"""
section("sec_move", "MOVEMENT", "Movement")
add(id="walkspeed", type="slider", tab="MOVEMENT", label="WalkSpeed", min=16, max=250, step=1, default=16,
    description="Kept applied every 0.25s while above 16.",
    onChange=r"""
local v = clamp(num(_G.RB_LAST_VALUE, 16), 16, 250)
_G.RB_CFG_WALKSPEED = v
local h = hum() if h then h.WalkSpeed = v end
stopTask("RB_T_walkspeed")
if v > 16 then
  _G.RB_T_walkspeed = task.spawn(function()
    while true do
      pcall(function() local hh = hum() if hh and _G.RB_CFG_WALKSPEED and hh.WalkSpeed ~= _G.RB_CFG_WALKSPEED then hh.WalkSpeed = _G.RB_CFG_WALKSPEED end end)
      task.wait(0.25)
    end
  end)
end
""")
add(id="jumppower", type="slider", tab="MOVEMENT", label="JumpPower", min=50, max=300, step=5, default=50,
    onChange=r"""
local v = clamp(num(_G.RB_LAST_VALUE, 50), 50, 300)
_G.RB_CFG_JUMPPOWER = v
local h = hum() if h then h.UseJumpPower = true h.JumpPower = v end
""")
add(id="infjump", type="toggle", tab="MOVEMENT", label="Infinite jump", default=False,
    onEnable=r"""
stopConn("RB_C_infjump")
_G.RB_C_infjump = game:GetService("UserInputService").JumpRequest:Connect(function()
  pcall(function() local h = hum() if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end)
end)
log("infinite jump on")
""",
    onDisable=r"""stopConn("RB_C_infjump") log("infinite jump off")""")
add(id="noclip", type="toggle", tab="MOVEMENT", label="Noclip", default=False,
    onEnable=r"""
stopTask("RB_T_noclip")
_G.RB_NOCLIP_ORIG = _G.RB_NOCLIP_ORIG or setmetatable({}, {__mode = "k"})
_G.RB_T_noclip = task.spawn(function()
  local RunS = game:GetService("RunService")
  while true do
    pcall(function()
      local c = char()
      if c then
        for _, d in ipairs(c:GetDescendants()) do
          if d:IsA("BasePart") and d.CanCollide then
            if _G.RB_NOCLIP_ORIG[d] == nil then _G.RB_NOCLIP_ORIG[d] = true end
            d.CanCollide = false
          end
        end
      end
    end)
    RunS.Stepped:Wait()
  end
end)
log("noclip on")
""",
    onDisable=r"""
stopTask("RB_T_noclip")
local orig = _G.RB_NOCLIP_ORIG
if orig then for part, v in pairs(orig) do if part and part.Parent then part.CanCollide = v end end end
_G.RB_NOCLIP_ORIG = nil
log("noclip off")
""")
add(id="fly", type="toggle", tab="MOVEMENT", label="Fly (WASD, Space up, Ctrl down)", default=False,
    description="CFrame flight relative to camera; speed from fly speed slider.",
    onEnable=r"""
stopConn("RB_C_fly")
local UIS = game:GetService("UserInputService")
local h = hum() if h then h.PlatformStand = true end
_G.RB_C_fly = game:GetService("RunService").Heartbeat:Connect(function(dt)
  pcall(function()
    local r = hrp() local cam = workspace.CurrentCamera
    if not r or not cam then return end
    local cf = cam.CFrame
    local dir = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.yAxis end
    if dir.Magnitude > 0 then dir = dir.Unit end
    local speed = clamp(num(_G.RB_CFG_FLYSPEED, 60), 10, 300)
    r.AssemblyLinearVelocity = Vector3.zero
    r.CFrame = CFrame.new(r.Position + dir * speed * math.min(dt, 0.1)) * (cf - cf.Position)
  end)
end)
log("fly on")
""",
    onDisable=r"""
stopConn("RB_C_fly")
local h = hum() if h then h.PlatformStand = false h:ChangeState(Enum.HumanoidStateType.GettingUp) end
log("fly off")
""")
add(id="flyspeed", type="slider", tab="MOVEMENT", label="Fly speed", min=10, max=300, step=5, default=60,
    onChange=r"""_G.RB_CFG_FLYSPEED = clamp(num(_G.RB_LAST_VALUE, 60), 10, 300)""")
add(id="stop_move", type="button", tab="MOVEMENT", label="Stop movement mods", onClick=RESET_MOVE)

# ---------------------------------------------------------------- EXPLOIT
section("sec_remotes", "EXPLOIT", "Remotes")
add(id="x_reroll", type="button", tab="EXPLOIT", label="Reroll life (remote)", onClick=REROLL_BODY)
add(id="x_respawn", type="button", tab="EXPLOIT", label="Respawn (remote)", onClick=RESPAWN_BODY)
add(id="tk_target", type="dropdown", tab="EXPLOIT", label="TeamKill target",
    options=["Nearest player", "Random player"], default="Nearest player",
    onChange=r"""_G.RB_CFG_TK_MODE = tostring(_G.RB_LAST_VALUE or "Nearest player")""")
add(id="tk_fire", type="button", tab="EXPLOIT", label="TeamKill selected", onClick=r"""
local r = remote("TeamKill") if not r then log("TeamKill remote missing") return end
local target
if _G.RB_CFG_TK_MODE == "Random player" then
  local list = {}
  for _, o in ipairs(Players:GetPlayers()) do if o ~= plr then list[#list + 1] = o end end
  if #list > 0 then target = list[math.random(1, #list)] end
else
  target = nearestPlayer()
end
if not target then log("no target player") return end
log("TeamKill " .. target.Name .. " -> " .. tostring(r:InvokeServer(target.Name)))
""")
section("sec_info", "EXPLOIT", "Info")
add(id="x_dump", type="button", tab="EXPLOIT", label="Dump attr summary to log", onClick=r"""
local function dump(o, tag)
  if not o then log(tag .. ": nil") return end
  local keys = {}
  for k, v in pairs(o:GetAttributes()) do keys[#keys + 1] = k .. "=" .. tostring(v) end
  table.sort(keys)
  log(tag .. ": " .. table.concat(keys, " "))
end
dump(plr, "player") dump(char(), "char")
""")

# ---------------------------------------------------------------- TELEPORT
def tp_prompt(kind):
    return r"""
local p, d = nearestPrompt(%s, math.huge)
if not p then log("no prompt found") return end
tpTo(promptPos(p)) log(("tp to %%s (%%.0f studs)"):format(p.ObjectText, d))
""" % json.dumps(kind)


section("sec_tp", "TELEPORT", "Resources")
add(id="tp_harvest", type="button", tab="TELEPORT", label="TP nearest Harvest prompt", onClick=tp_prompt("All"))
add(id="tp_wheat", type="button", tab="TELEPORT", label="TP nearest Wheat", onClick=tp_prompt("Wheat"))
add(id="tp_fiber", type="button", tab="TELEPORT", label="TP nearest Plant Fiber", onClick=tp_prompt("Plant Fiber"))
section("sec_tp_world", "TELEPORT", "World")
add(id="tp_spawn", type="button", tab="TELEPORT", label="TP spawn", onClick=r"""
local w = world() local sp = w and w:FindFirstChild("Spawns")
local first = sp and sp:GetChildren()[1]
local bp = first and partOf(first)
if not bp then log("no spawn part under SHC_World.Spawns") return end
tpTo(bp.Position) log("tp to spawn " .. first.Name)
""")

# ---------------------------------------------------------------- ESP
section("sec_esp", "ESP", "ESP")
add(id="esp_players", type="toggle", tab="ESP", label="ESP players", default=False,
    onEnable=r"""
stopTask("RB_T_espplayers")
_G.RB_ESP_P = _G.RB_ESP_P or {}
_G.RB_T_espplayers = task.spawn(function()
  while true do
    pcall(function()
      local me = hrp()
      local range = clamp(num(_G.RB_CFG_ESP_RANGE, 500), 50, 5000)
      local seen = {}
      for _, o in ipairs(Players:GetPlayers()) do
        local c = o.Character
        local orp = c and c:FindFirstChild("HumanoidRootPart")
        if o ~= plr and orp and me then
          local d = (orp.Position - me.Position).Magnitude
          if d <= range then
            seen[o] = true
            local e = _G.RB_ESP_P[o]
            if not e or not e.hl.Parent or e.hl.Parent ~= c then
              if e then pcall(function() e.hl:Destroy() e.bb:Destroy() end) end
              local hl = Instance.new("Highlight") hl.FillTransparency = 0.7 hl.FillColor = Color3.fromRGB(255, 60, 60) hl.Parent = c
              local bb = Instance.new("BillboardGui") bb.Size = UDim2.fromOffset(200, 30) bb.StudsOffset = Vector3.new(0, 3, 0) bb.AlwaysOnTop = true bb.Adornee = orp bb.Parent = orp
              local tl = Instance.new("TextLabel") tl.Size = UDim2.fromScale(1, 1) tl.BackgroundTransparency = 1 tl.TextColor3 = Color3.new(1, 1, 1) tl.TextStrokeTransparency = 0 tl.TextScaled = true tl.Parent = bb
              e = {hl = hl, bb = bb, tl = tl} _G.RB_ESP_P[o] = e
            end
            e.tl.Text = ("%s [%.0f]"):format(o.Name, d)
          end
        end
      end
      for o, e in pairs(_G.RB_ESP_P) do
        if not seen[o] then pcall(function() e.hl:Destroy() e.bb:Destroy() end) _G.RB_ESP_P[o] = nil end
      end
    end)
    task.wait(0.5)
  end
end)
log("player esp on")
""",
    onDisable=r"""
stopTask("RB_T_espplayers")
for o, e in pairs(_G.RB_ESP_P or {}) do pcall(function() e.hl:Destroy() e.bb:Destroy() end) end
_G.RB_ESP_P = nil
log("player esp off")
""")
add(id="esp_nodes", type="toggle", tab="ESP", label="ESP harvest nodes", default=False,
    onEnable=r"""
stopTask("RB_T_espnodes")
_G.RB_ESP_N = _G.RB_ESP_N or {}
_G.RB_T_espnodes = task.spawn(function()
  while true do
    pcall(function()
      local me = hrp()
      local range = clamp(num(_G.RB_CFG_ESP_RANGE, 500), 50, 5000)
      local seen = {}
      if me then
        for _, p in ipairs(harvestPrompts("All")) do
          local par = p.Parent
          local pos = promptPos(p)
          if par and pos and (pos - me.Position).Magnitude <= range then
            seen[p] = true
            if not _G.RB_ESP_N[p] then
              local adorn = partOf(par)
              local hl = Instance.new("Highlight") hl.FillTransparency = 0.6 hl.FillColor = (p.ObjectText == "Wheat") and Color3.fromRGB(255, 220, 60) or Color3.fromRGB(80, 220, 120) hl.Adornee = par hl.Parent = par
              local bb = Instance.new("BillboardGui") bb.Size = UDim2.fromOffset(120, 20) bb.StudsOffset = Vector3.new(0, 2, 0) bb.AlwaysOnTop = true bb.Adornee = adorn bb.Parent = adorn or par
              local tl = Instance.new("TextLabel") tl.Size = UDim2.fromScale(1, 1) tl.BackgroundTransparency = 1 tl.TextColor3 = Color3.new(1, 1, 1) tl.TextStrokeTransparency = 0 tl.TextScaled = true tl.Text = p.ObjectText tl.Parent = bb
              _G.RB_ESP_N[p] = {hl = hl, bb = bb}
            end
          end
        end
      end
      for p, e in pairs(_G.RB_ESP_N) do
        if not seen[p] then pcall(function() e.hl:Destroy() e.bb:Destroy() end) _G.RB_ESP_N[p] = nil end
      end
    end)
    task.wait(1)
  end
end)
log("node esp on")
""",
    onDisable=r"""
stopTask("RB_T_espnodes")
for p, e in pairs(_G.RB_ESP_N or {}) do pcall(function() e.hl:Destroy() e.bb:Destroy() end) end
_G.RB_ESP_N = nil
log("node esp off")
""")
add(id="esp_range", type="slider", tab="ESP", label="ESP range", min=50, max=5000, step=50, default=500,
    onChange=r"""_G.RB_CFG_ESP_RANGE = clamp(num(_G.RB_LAST_VALUE, 500), 50, 5000)""")

# COMBAT / BUILD / GEAR / TRAITS intentionally empty: no verified remotes/data for them.

TABS = ("AUTOFARM", "COMBAT", "PLAYER", "MOVEMENT", "EXPLOIT", "BUILD", "GEAR", "TRAITS", "TELEPORT", "ESP")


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


def main():
    ids = [f["id"] for f in FEATURES]
    assert len(ids) == len(set(ids)), "duplicate feature id"
    assert all(f["tab"] in TABS for f in FEATURES)
    os.makedirs(GAMES_DIR, exist_ok=True)
    with open(FEATURES_FILE, "w", encoding="utf-8") as f:
        json.dump(FEATURES, f, ensure_ascii=False, indent=1)
    with open(LUA_FILE, "w", encoding="utf-8") as f:
        f.write("return {features=" + lua_literal(FEATURES) + "}\n")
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
    for _try in range(20):
        try:
            with open(tmp, "w", encoding="utf-8") as f:
                json.dump(cmds, f, ensure_ascii=False)
            os.replace(tmp, COMMANDS)
            break
        except PermissionError:
            time.sleep(0.15)
    controls = [f for f in FEATURES if f["type"] != "section"]
    print("place:", PLACE, "features:", len(FEATURES), "controls:", len(controls), "queued ui command id", nid)
    for t in TABS:
        print("  %-9s %d" % (t, sum(1 for f in controls if f["tab"] == t)))


if __name__ == "__main__":
    main()
