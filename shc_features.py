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
  for _, m in ipairs(res:GetChildren()) do
    local rt = m:GetAttribute("ResourceType")
    if rt == "Wheat" or rt == "PlantFiber" or m.Name == "Wheat" or m.Name == "Plant fiber" then
      for _, d in ipairs(m:GetDescendants()) do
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
local function dropsFolder() local w = world() return w and w:FindFirstChild("Drops") end
local function dropCarried()
  local c = char() if not c then return false end
  local va = remote("VillageAction")
  local dropped = false
  for _ = 1, 4 do
    local carry = c:GetAttribute("Carrying")
    if carry == nil or carry == false or carry == "" or carry == 0 or carry == "0" then break end
    if va then pcall(function() va:InvokeServer("drop", nil, carry) end) end
    dropped = true
    task.wait(0.12)
  end
  return dropped
end
local function collectDrops(radius, step, skipHeavy)
  local f = dropsFolder() local r = hrp()
  if not f or not r then return 0 end
  local list = {}
  for _, d in ipairs(f:GetChildren()) do
    local bp = partOf(d)
    if bp then
      local pp = d:FindFirstChildWhichIsA("ProximityPrompt", true)
      local skip = false
      if pp and skipHeavy then
        local o = tostring(pp.ObjectText):lower()
        if o == "log" or o == "large rock" or o == "big stone" then skip = true end
      end
      if not skip then
        local dist = (bp.Position - r.Position).Magnitude
        if dist <= radius then list[#list + 1] = {bp, dist} end
      end
    end
  end
  table.sort(list, function(a, b) return a[2] < b[2] end)
  local n = 0
  for _, e in ipairs(list) do
    if e[1].Parent then
      pcall(tpTo, e[1].Position)
      local d = e[1]:FindFirstAncestorOfClass("Model") or e[1]
      local pp = d:FindFirstChildWhichIsA("ProximityPrompt", true)
      if pp and pp.Enabled then task.wait(0.05) pcall(firePrompt, pp) end
      n = n + 1
      task.wait(step or 0.05)
    end
  end
  return n
end
local function makeLabel(adorn, offsetY)
  local bb = Instance.new("BillboardGui")
  bb.Size = UDim2.fromOffset(230, 46) bb.StudsOffset = Vector3.new(0, offsetY or 3, 0)
  bb.AlwaysOnTop = true bb.LightInfluence = 0 bb.MaxDistance = 100000 bb.ResetOnSpawn = false
  bb.Adornee = adorn bb.Parent = adorn
  local tl = Instance.new("TextLabel")
  tl.Size = UDim2.fromScale(1, 1) tl.BackgroundColor3 = Color3.new(0, 0, 0)
  tl.BackgroundTransparency = _G.RB_CFG_ESP_PILL and 0.45 or 1
  tl.TextColor3 = Color3.new(1, 1, 1) tl.TextStrokeColor3 = Color3.new(0, 0, 0) tl.TextStrokeTransparency = 0
  tl.Font = Enum.Font.GothamBold tl.TextSize = clamp(num(_G.RB_CFG_ESP_TEXT, 14), 8, 28) tl.TextWrapped = true
  tl.Parent = bb
  local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 8) c.Parent = tl
  return bb, tl
end
local function styleLabel(tl)
  tl.BackgroundTransparency = _G.RB_CFG_ESP_PILL and 0.45 or 1
  tl.TextSize = clamp(num(_G.RB_CFG_ESP_TEXT, 14), 8, 28)
end
local function combatTargets(mode)
  local out = {}
  local me = char()
  for _, o in ipairs(Players:GetPlayers()) do
    local c = o.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if o ~= plr and h and r and h.Health > 0 then out[#out + 1] = {model = c, hum = h, root = r, name = o.Name, kind = "player"} end
  end
  if mode == "All humanoids" then
    local an = workspace:FindFirstChild("SHC_Animals")
    if an then
      for _, m in ipairs(an:GetChildren()) do
        local h = m:FindFirstChildOfClass("Humanoid")
        local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
        if m ~= me and h and r and h.Health > 0 then out[#out + 1] = {model = m, hum = h, root = r, name = m.Name, kind = "npc"} end
      end
    end
  end
  return out
end
local function nearestTarget(range, mode)
  local r = hrp() if not r then return nil end
  local best, bd = nil, range
  for _, t in ipairs(combatTargets(mode)) do
    local d = (t.root.Position - r.Position).Magnitude
    if d <= bd then best, bd = t, d end
  end
  return best, bd
end
local function faceTo(pos)
  local r = hrp() if not r then return end
  local flat = Vector3.new(pos.X, r.Position.Y, pos.Z)
  if (flat - r.Position).Magnitude > 0.1 then r.CFrame = CFrame.lookAt(r.Position, flat) end
end
local function punchAct(act)
  _G.RB_KA_COMBO = ((_G.RB_KA_COMBO or 0) % 5) + 1
  _G.RB_KA_SEQ = (_G.RB_KA_SEQ or 0) + 1
  act:FireServer("punch", _G.RB_KA_COMBO, _G.RB_KA_SEQ)
end
local function jutsuAct(act, mode, pos)
  local slot
  if mode == "Jutsu cycle" then
    _G.RB_KA_JUTSU_SLOT = ((_G.RB_KA_JUTSU_SLOT or 0) % 4) + 1
    slot = _G.RB_KA_JUTSU_SLOT
  else
    slot = clamp(num(_G.RB_CFG_KA_JUTSU, 1), 1, 4)
  end
  act:FireServer("jutsu", slot, pos)
end
local function attackOnce(t, mode)
  local act = remote("Act") if not act then error("Act remote missing") end
  faceTo(t.root.Position)
  if mode == "Punch + Jutsu" then
    punchAct(act)
    jutsuAct(act, "Jutsu", t.root.Position)
  elseif mode == "Jutsu" or mode == "Jutsu cycle" or mode == "Jutsu slot 1" then
    jutsuAct(act, mode, t.root.Position)
  else
    punchAct(act)
  end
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
          task.wait(0.25)
        end
      end
      pcall(collectDrops, radius, 0.04, true)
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
    description="Fast loop: teleports through every SHC_World.Drops item in harvest radius, nearest first.", default=False,
    onEnable=r"""
stopTask("RB_T_autopickup")
_G.RB_T_autopickup = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local radius = clamp(num(_G.RB_CFG_HARVEST_RADIUS, 150), 20, 2000)
      local n = collectDrops(radius, 0.03, true)
      task.wait(n > 0 and 0.05 or 0.2)
    end)
    if not ok then log("autopickup: " .. tostring(e)) task.wait(1) end
  end
end)
log("autopickup on")
""",
    onDisable=r"""stopTask("RB_T_autopickup") log("autopickup off")""")

section("sec_insta", "AUTOFARM", "Insta hit")
add(id="insta_hit_nodes", type="toggle", tab="AUTOFARM", label="Insta hit trees / rocks",
    description="Every tick punches (Act punch combo) the nearest resource node in range and auto-picks drops. "
                "Harvest combo grants +10% loot at 5 hits and +25% at 10 hits.", default=False,
    onEnable=r"""
stopTask("RB_T_insta")
_G.RB_T_insta = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local w = world() local res = w and w:FindFirstChild("Resources") local r = hrp()
      if not res or not r then return end
      local kind = _G.RB_CFG_INSTA_KIND or "All"
      local range = clamp(num(_G.RB_CFG_INSTA_RANGE, 15), 5, 150)
      local best, bd = nil, range
      for _, m in ipairs(res:GetChildren()) do
        local rt = m:GetAttribute("ResourceType")
        local ore = m:GetAttribute("Ore") or ""
        local want = false
        if kind == "All" then want = (rt == "Tree" or rt == "Stone")
        elseif kind == "Trees" then want = (rt == "Tree")
        elseif kind == "Rocks" then want = (rt == "Stone" and ore == "")
        elseif kind == "Ore" then want = (rt == "Stone" and ore ~= "") end
        if want and not m:GetAttribute("GiantTree") then
          local okp, pv = pcall(function() return m:GetPivot().Position end)
          if okp then
            local d = (pv - r.Position).Magnitude
            if d <= bd then best, bd = m, d end
          end
        end
      end
      if best then
        local cc = char()
        local carry = cc and cc:GetAttribute("Carrying")
        if carry and carry ~= "" and carry ~= 0 and os.clock() - (_G.RB_INSTA_DROP or 0) > 0.8 then
          _G.RB_INSTA_DROP = os.clock()
          dropCarried()
        end
        local part = best:FindFirstChild("Trunk") or best:FindFirstChild("Stone ledge") or best:FindFirstChild("Mineral seam") or best:FindFirstChildWhichIsA("BasePart")
        local pos = part and part.Position or best:GetPivot().Position
        local sz = part and part.Size or Vector3.new(4, 4, 4)
        local stand = Vector3.new(pos.X + math.max(sz.X, sz.Z) / 2 + 2, pos.Y - sz.Y / 2 + 3, pos.Z)
        local rr = hrp()
        if rr then
          rr.AssemblyLinearVelocity = Vector3.zero
          rr.CFrame = CFrame.lookAt(stand, Vector3.new(pos.X, stand.Y, pos.Z))
        end
        local act = remote("Act") if not act then error("Act remote missing") end
        _G.RB_KA_COMBO = ((_G.RB_KA_COMBO or 0) % 5) + 1
        _G.RB_KA_SEQ = (_G.RB_KA_SEQ or 0) + 1
        act:FireServer("punch", _G.RB_KA_COMBO, _G.RB_KA_SEQ)
        _G.RB_INSTA_LAST = os.clock()
      end
      if os.clock() - (_G.RB_INSTA_PICK or 0) > 1.0 then
        _G.RB_INSTA_PICK = os.clock()
        pcall(collectDrops, 40, 0.02, true)
      end
    end)
    if not ok then log("insta: " .. tostring(e)) task.wait(1) end
    task.wait(clamp(num(_G.RB_CFG_INSTA_DELAY, 250), 50, 1000) / 1000)
  end
end)
log("insta hit on")
""",
    onDisable=r"""stopTask("RB_T_insta") log("insta hit off")""")
add(id="insta_hit_delay", type="slider", tab="AUTOFARM", label="Insta hit delay (ms)",
    min=50, max=1000, step=10, default=250,
    onChange=r"""_G.RB_CFG_INSTA_DELAY = clamp(num(_G.RB_LAST_VALUE, 250), 50, 1000)""")
add(id="insta_hit_range", type="slider", tab="AUTOFARM", label="Insta hit range",
    min=5, max=150, step=1, default=15,
    onChange=r"""_G.RB_CFG_INSTA_RANGE = clamp(num(_G.RB_LAST_VALUE, 15), 5, 150)""")
add(id="insta_hit_kind", type="dropdown", tab="AUTOFARM", label="Insta hit target",
    options=["All", "Trees", "Rocks", "Ore"], default="All",
    onChange=r"""_G.RB_CFG_INSTA_KIND = tostring(_G.RB_LAST_VALUE or "All")""")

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

# ---------------------------------------------------------------- AUTO HEAL
HEAL_ORDER = '{"Ramen","CookedMeat","Apple","Berries","CactusFruit","RawMeat"}'
HEAL_DO = r"""
local function foodList()
  local order = %s
  local c = char()
  local m = c and c:FindFirstChild("SHC_Materials")
  if not m then return nil end
  for _, id in ipairs(order) do
    if (m:GetAttribute(id) or 0) > 0 then return id, c end
  end
  return nil, c
end
""" % HEAL_ORDER
section("sec_heal", "PLAYER", "Auto heal")
add(id="auto_heal", type="toggle", tab="PLAYER", label="Auto heal (eat best food)",
    description="Loop: if HP below the HP % slider or Hunger below the hunger slider, uses the best food in "
                "SHC_Materials via VillageAction('use', nil, foodId). Logs the server reply.", default=False,
    onEnable=HEAL_DO + r"""
stopTask("RB_T_autoheal")
_G.RB_T_autoheal = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local c = char() local h = hum()
      if not c or not h then return end
      local frac = h.Health / math.max(h.MaxHealth, 1)
      local hpThresh = clamp(num(_G.RB_CFG_HEAL_HP, 60), 5, 100) / 100
      local hunger = tonumber(c:GetAttribute("Hunger")) or 100
      local hungerThresh = clamp(num(_G.RB_CFG_HEAL_HUNGER, 40), 0, 100)
      if frac < hpThresh or hunger < hungerThresh then
        local id = foodList()
        if not id then
          if not _G.RB_HEAL_NOWARN or os.clock() - _G.RB_HEAL_NOWARN > 15 then
            _G.RB_HEAL_NOWARN = os.clock()
            log(("autoheal: hp=%d%% hunger=%d no food in bag"):format(math.floor(frac * 100), math.floor(hunger)))
          end
          return
        end
        local f = remote("VillageAction")
        if not f then return end
        local ok2, res, msg = pcall(f.InvokeServer, f, "use", nil, id)
        log(("autoheal: use %s -> %s %s (hp=%d%% hunger=%d)"):format(id, tostring(ok2 and res), tostring(msg), math.floor(frac * 100), math.floor(hunger)))
        task.wait(1.2)
      end
    end)
    if not ok then log("autoheal: " .. tostring(e)) task.wait(1) end
    task.wait(0.6)
  end
end)
log("auto heal on")
""",
    onDisable=r"""stopTask("RB_T_autoheal") log("auto heal off")""")
add(id="heal_hp", type="slider", tab="PLAYER", label="Auto heal: HP threshold (%)", min=5, max=100, step=5, default=60,
    onChange=r"""_G.RB_CFG_HEAL_HP = clamp(num(_G.RB_LAST_VALUE, 60), 5, 100)""")
add(id="heal_hunger", type="slider", tab="PLAYER", label="Auto heal: hunger threshold", min=0, max=100, step=5, default=40,
    onChange=r"""_G.RB_CFG_HEAL_HUNGER = clamp(num(_G.RB_LAST_VALUE, 40), 0, 100)""")
add(id="eat_now", type="button", tab="PLAYER", label="Eat best food now", onClick=HEAL_DO + r"""
local id = foodList()
if not id then log("eat: no food in SHC_Materials (Ramen/CookedMeat/Apple/Berries/CactusFruit/RawMeat)") return end
local f = remote("VillageAction") if not f then log("VillageAction missing") return end
local ok, res, msg = pcall(f.InvokeServer, f, "use", nil, id)
log(("eat: %s -> %s %s"):format(id, tostring(ok and res), tostring(msg)))
""")
add(id="heal_hospital", type="button", tab="PLAYER", label="Lie on hospital table",
    description="Finds the nearest 'Lie down' hospital medical table prompt and fires it.", onClick=r"""
local best, bd = nil, math.huge
local r = hrp()
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("ProximityPrompt") and d.Enabled then
    local a = tostring(d.ActionText):lower()
    local o = tostring(d.ObjectText):lower()
    if (a:find("lie down") or o:find("medical table") or o:find("hospital")) and not a:find("take down") then
      local p = promptPos(d)
      if p and r then local dist = (p - r.Position).Magnitude if dist < bd then best, bd = d, dist end
      elseif not best then best = d end
    end
  end
end
if not best then log("no hospital table prompt found") return end
local pos = promptPos(best)
if pos then tpTo(pos) task.wait(0.4) end
firePrompt(best)
log("hospital: fired " .. tostring(best.ActionText) .. " | " .. tostring(best.ObjectText))
""")
section("sec_cheats", "PLAYER", "Survival cheats")
add(id="inf_health", type="toggle", tab="PLAYER", label="Infinite health (client keep full)",
    description="Keeps Humanoid.Health at MaxHealth every 0.2s. Client-side; if the server owns damage it may snap back.",
    default=False, onEnable=r"""
stopTask("RB_T_infhp")
_G.RB_T_infhp = task.spawn(function()
  while true do
    pcall(function() local h = hum() if h and h.Health < h.MaxHealth then h.Health = h.MaxHealth end end)
    task.wait(0.2)
  end
end)
log("inf health on")
""", onDisable=r"""stopTask("RB_T_infhp") log("inf health off")""")
add(id="no_hunger", type="toggle", tab="PLAYER", label="No hunger (keep Hunger at 100)",
    description="Sets Character attribute Hunger=100 every 0.5s client-side.", default=False, onEnable=r"""
stopTask("RB_T_nohunger")
_G.RB_T_nohunger = task.spawn(function()
  while true do
    pcall(function() local c = char() if c then c:SetAttribute("Hunger", 100) end end)
    task.wait(0.5)
  end
end)
log("no hunger on")
""", onDisable=r"""stopTask("RB_T_nohunger") log("no hunger off")""")
add(id="inf_chakra", type="toggle", tab="PLAYER", label="Infinite chakra (keep at max)",
    description="Sets Character attribute Chakra to MaxChakra every 0.5s client-side.", default=False, onEnable=r"""
stopTask("RB_T_infchakra")
_G.RB_T_infchakra = task.spawn(function()
  while true do
    pcall(function()
      local c = char()
      if c then
        local mx = tonumber(c:GetAttribute("MaxChakra")) or 100
        if (tonumber(c:GetAttribute("Chakra")) or 0) < mx then c:SetAttribute("Chakra", mx) end
      end
    end)
    task.wait(0.5)
  end
end)
log("infinite chakra on")
""", onDisable=r"""stopTask("RB_T_infchakra") log("infinite chakra off")""")

# ---------------------------------------------------------------- MOVEMENT
RESET_MOVE = r"""
stopTask("RB_T_noclip") stopConn("RB_C_jumpboost") stopConn("RB_C_infjump") stopConn("RB_C_fly") stopConn("RB_C_cfrun")
_G.RB_CFG_WALKSPEED = nil _G.RB_CFG_JUMPPOWER = nil
local h = hum()
if h then h.WalkSpeed = 16 h.UseJumpPower = true h.JumpPower = 45 h.PlatformStand = false h.MoveDirection = Vector3.zero end
local c = char()
if c then for _, d in ipairs(c:GetDescendants()) do if d:IsA("BasePart") and _G.RB_NOCLIP_ORIG and _G.RB_NOCLIP_ORIG[d] ~= nil then d.CanCollide = _G.RB_NOCLIP_ORIG[d] end end end
_G.RB_NOCLIP_ORIG = nil
log("movement reset")
"""
section("sec_move", "MOVEMENT", "Movement")
add(id="walkspeed", type="slider", tab="MOVEMENT", label="WalkSpeed (CFrame run)", min=16, max=250, step=1, default=16,
    description="Working speed: moves you along camera-relative WASD with CFrame while holding W/A/S/D + plays the "
                "run animation. 16 = off. (Server keeps resetting Humanoid.WalkSpeed to 16, so this drives CFrame.)",
    onChange=r"""
local v = clamp(num(_G.RB_LAST_VALUE, 16), 16, 250)
_G.RB_CFG_WALKSPEED = v
stopConn("RB_C_cfrun")
if v > 16 then
  local UIS = game:GetService("UserInputService")
  local RunS = game:GetService("RunService")
  _G.RB_C_cfrun = RunS.Heartbeat:Connect(function(dt)
    pcall(function()
      local r = hrp() local cam = workspace.CurrentCamera local h = hum()
      if not r or not cam then return end
      if UIS:GetFocusedTextBox() then return end
      local look = cam.CFrame.LookVector local right = cam.CFrame.RightVector
      look = Vector3.new(look.X, 0, look.Z) right = Vector3.new(right.X, 0, right.Z)
      local dir = Vector3.zero
      if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + look end
      if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - look end
      if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + right end
      if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - right end
      if dir.Magnitude < 0.01 then
        if h then pcall(function() h.MoveDirection = Vector3.zero end) end
        return
      end
      dir = dir.Unit
      local sp = clamp(num(_G.RB_CFG_WALKSPEED, 16), 16, 250)
      local vel = r.AssemblyLinearVelocity
      r.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0)
      r.CFrame = r.CFrame + dir * sp * math.min(dt, 0.1)
      if h then
        pcall(function()
          h.MoveDirection = dir
          local st = h:GetState()
          if st ~= Enum.HumanoidStateType.Jumping and st ~= Enum.HumanoidStateType.Freefall then
            h:ChangeState(Enum.HumanoidStateType.Running)
          end
        end)
      end
    end)
  end)
end
log("walkspeed CFrame run: " .. tostring(v) .. (v > 16 and " on" or " off"))
""")
add(id="jumppower", type="slider", tab="MOVEMENT", label="Jump boost", min=45, max=400, step=5, default=45,
    description="Game forces JumpPower=45 every frame, so above 45 each jump instead sets your upward velocity.",
    onChange=r"""
local v = clamp(num(_G.RB_LAST_VALUE, 45), 45, 400)
_G.RB_CFG_JUMPPOWER = v
stopConn("RB_C_jumpboost")
if v > 45 then
  _G.RB_C_jumpboost = game:GetService("UserInputService").JumpRequest:Connect(function()
    pcall(function()
      local r = hrp() local h = hum()
      if not r or not h then return end
      local vel = r.AssemblyLinearVelocity
      r.AssemblyLinearVelocity = Vector3.new(vel.X, math.max(vel.Y, v), vel.Z)
      pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end)
  end)
end
""")
add(id="infjump", type="toggle", tab="MOVEMENT", label="Infinite jump", default=False,
    description="Every jump request sets upward velocity (midair too) and forces the Jumping state.",
    onEnable=r"""
stopConn("RB_C_infjump")
_G.RB_C_infjump = game:GetService("UserInputService").JumpRequest:Connect(function()
  pcall(function()
    local r = hrp() local h = hum()
    if not r or not h then return end
    local v = math.max(clamp(num(_G.RB_CFG_JUMPPOWER, 45), 45, 400), 60)
    local vel = r.AssemblyLinearVelocity
    r.AssemblyLinearVelocity = Vector3.new(vel.X, v, vel.Z)
    h:ChangeState(Enum.HumanoidStateType.Jumping)
  end)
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
section("sec_dupe", "EXPLOIT", "Dupes / glitches")
add(id="dupe_storage", type="button", tab="EXPLOIT", label="Dupe probe: storage put/takeout race",
    description="Finds the village Storage station, puts 1 disposable item (Rope/Torch/Stick) in, then fires two "
                "takeout calls at once and logs the server responses + inventory counts. Safe diagnostic.",
    onClick=r"""
local va = remote("VillageAction")
if not va then log("VillageAction missing") return end
local function invCounts()
  local c = char() local m = c and c:FindFirstChild("SHC_Materials")
  local t = {}
  if m then for k, v in pairs(m:GetAttributes()) do if type(v) == "number" and v > 0 then t[k] = v end end end
  return t
end
local storage
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("Model") and d:GetAttribute("StationType") == "Storage" then storage = d break end
end
if not storage then log("no Storage station found") return end
local inv = invCounts()
local pick
for _, k in ipairs({"Torch", "Stick", "Rope", "PlantFiber"}) do if (inv[k] or 0) > 0 then pick = k break end end
if not pick then log("dupe probe: no disposable item in inventory (need Torch/Stick/Rope/PlantFiber)") return end
local r = hrp()
local pos = storage:GetPivot().Position
if r then tpTo(pos + Vector3.new(0, 0, 5)) end
task.wait(0.5)
log(("dupe probe: item=%s have=%d storage=%s"):format(pick, inv[pick], storage:GetFullName():sub(-60)))
local function call(...)
  local p = table.pack(pcall(va.InvokeServer, va, ...))
  return tostring(p[1]) .. "|" .. tostring(p[2]) .. "|" .. tostring(p[3])
end
local before = invCounts()[pick] or 0
log("put -> " .. call("put", storage, pick, 1))
task.wait(0.35)
local mid = invCounts()[pick] or 0
local outs = {}
local okA, resA, resB
task.spawn(function() okA = table.pack(pcall(va.InvokeServer, va, "takeout", storage, pick, 1)) end)
task.spawn(function() resB = table.pack(pcall(va.InvokeServer, va, "takeout", storage, pick, 1)) end)
task.wait(1.0)
local after = invCounts()[pick] or 0
log(("dupe probe: %s before=%d afterPut=%d afterDoubleTakeout=%d (dup if +%d)"):format(pick, before, mid, after, after - before))
log("takeA -> " .. tostring(okA and (tostring(okA[1]) .. "|" .. tostring(okA[2]) .. "|" .. tostring(okA[3])) or "nil"))
log("takeB -> " .. tostring(resB and (tostring(resB[1]) .. "|" .. tostring(resB[2]) .. "|" .. tostring(resB[3])) or "nil"))
""")
add(id="dupe_craft_race", type="button", tab="EXPLOIT", label="Dupe probe: double craft race (Rope)",
    description="If you have >=2 PlantFiber, finds a CraftingTable and fires two Rope crafts at once; logs replies "
                "and Rope count delta. Diagnostic only.",
    onClick=r"""
local va = remote("VillageAction")
if not va then log("VillageAction missing") return end
local c = char() local m = c and c:FindFirstChild("SHC_Materials")
if not m then log("no SHC_Materials") return end
local fiber = m:GetAttribute("PlantFiber") or 0
local rope0 = m:GetAttribute("Rope") or 0
if fiber < 2 then log(("craft race: need >=2 PlantFiber (have %d)"):format(fiber)) return end
local ct
for _, d in ipairs(workspace:GetDescendants()) do
  if d:IsA("Model") and d:GetAttribute("StationType") == "CraftingTable" then ct = d break end
end
if not ct then log("no CraftingTable found") return end
local r = hrp()
local pos = ct:GetPivot().Position
if r then tpTo(pos + Vector3.new(0, 0, 5)) end
task.wait(0.5)
local a, b
task.spawn(function() a = table.pack(pcall(va.InvokeServer, va, "craft", ct, "Rope")) end)
task.spawn(function() b = table.pack(pcall(va.InvokeServer, va, "craft", ct, "Rope")) end)
task.wait(1.2)
local rope1 = m:GetAttribute("Rope") or 0
local fiber1 = m:GetAttribute("PlantFiber") or 0
log(("craft race: fiber %d->%d rope %d->%d"):format(fiber, fiber1, rope0, rope1))
log("craftA -> " .. tostring(a and (tostring(a[1]).."|"..tostring(a[2]).."|"..tostring(a[3])) or "nil"))
log("craftB -> " .. tostring(b and (tostring(b[1]).."|"..tostring(b[2]).."|"..tostring(b[3])) or "nil"))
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
    description="Highlight + label: name, studs, [player], health.",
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
        local h = c and c:FindFirstChildOfClass("Humanoid")
        if o ~= plr and orp and me then
          local d = (orp.Position - me.Position).Magnitude
          if d <= range then
            seen[o] = true
            local e = _G.RB_ESP_P[o]
            if not e or not e.hl.Parent or e.hl.Parent ~= c or not e.bb.Parent then
              if e then pcall(function() e.hl:Destroy() e.bb:Destroy() end) end
              local hl = Instance.new("Highlight") hl.FillTransparency = 0.7 hl.FillColor = Color3.fromRGB(255, 60, 60) hl.OutlineColor = Color3.new(1, 1, 1) hl.Parent = c
              local bb, tl = makeLabel(orp, 3.5)
              e = {hl = hl, bb = bb, tl = tl} _G.RB_ESP_P[o] = e
            end
            styleLabel(e.tl)
            local hp = h and ("%d/%d HP"):format(math.floor(h.Health), math.floor(h.MaxHealth)) or "? HP"
            e.tl.Text = ("%s  %d studs [player]\n%s"):format(o.DisplayName ~= o.Name and (o.DisplayName .. " @" .. o.Name) or o.Name, d, hp)
            local frac = h and h.MaxHealth > 0 and h.Health / h.MaxHealth or 1
            e.tl.TextColor3 = Color3.fromRGB(255, math.floor(80 + 175 * frac), math.floor(80 + 175 * frac))
          end
        end
      end
      for o, e in pairs(_G.RB_ESP_P) do
        if not seen[o] then pcall(function() e.hl:Destroy() e.bb:Destroy() end) _G.RB_ESP_P[o] = nil end
      end
    end)
    task.wait(0.3)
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
    description="Label: ObjectText, studs, [node].",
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
          local d = pos and (pos - me.Position).Magnitude
          if par and d and d <= range then
            seen[p] = true
            local e = _G.RB_ESP_N[p]
            if not e or not e.bb.Parent then
              if e then pcall(function() e.hl:Destroy() e.bb:Destroy() end) end
              local adorn = partOf(par)
              local hl = Instance.new("Highlight") hl.FillTransparency = 0.6 hl.FillColor = (p.ObjectText == "Wheat") and Color3.fromRGB(255, 220, 60) or Color3.fromRGB(80, 220, 120) hl.Adornee = par hl.Parent = par
              local bb, tl = makeLabel(adorn or par, 2.5)
              e = {hl = hl, bb = bb, tl = tl} _G.RB_ESP_N[p] = e
            end
            styleLabel(e.tl)
            e.tl.TextColor3 = (p.ObjectText == "Wheat") and Color3.fromRGB(255, 230, 110) or Color3.fromRGB(140, 255, 160)
            e.tl.Text = ("%s  %d studs [node]"):format(p.ObjectText ~= "" and p.ObjectText or "Harvest", d)
          end
        end
      end
      for p, e in pairs(_G.RB_ESP_N) do
        if not seen[p] then pcall(function() e.hl:Destroy() e.bb:Destroy() end) _G.RB_ESP_N[p] = nil end
      end
    end)
    task.wait(0.5)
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
add(id="esp_drops", type="toggle", tab="ESP", label="ESP drops", default=False,
    description="Label on SHC_World.Drops items: name, studs, [drop].",
    onEnable=r"""
stopTask("RB_T_espdrops")
_G.RB_ESP_D = _G.RB_ESP_D or {}
_G.RB_T_espdrops = task.spawn(function()
  while true do
    pcall(function()
      local me = hrp() local f = dropsFolder()
      local range = clamp(num(_G.RB_CFG_ESP_RANGE, 500), 50, 5000)
      local seen = {}
      if me and f then
        for _, dr in ipairs(f:GetChildren()) do
          local bp = partOf(dr)
          local d = bp and (bp.Position - me.Position).Magnitude
          if d and d <= range then
            seen[dr] = true
            local e = _G.RB_ESP_D[dr]
            if not e or not e.bb.Parent then
              local bb, tl = makeLabel(bp, 1.5)
              tl.TextColor3 = Color3.fromRGB(120, 200, 255)
              e = {bb = bb, tl = tl} _G.RB_ESP_D[dr] = e
            end
            styleLabel(e.tl)
            e.tl.Text = ("%s  %d studs [drop]"):format(dr:GetAttribute("Item") or dr.Name, d)
          end
        end
      end
      for dr, e in pairs(_G.RB_ESP_D) do
        if not seen[dr] then pcall(function() e.bb:Destroy() end) _G.RB_ESP_D[dr] = nil end
      end
    end)
    task.wait(0.5)
  end
end)
log("drop esp on")
""",
    onDisable=r"""
stopTask("RB_T_espdrops")
for _, e in pairs(_G.RB_ESP_D or {}) do pcall(function() e.bb:Destroy() end) end
_G.RB_ESP_D = nil
log("drop esp off")
""")
add(id="esp_range", type="slider", tab="ESP", label="ESP range", min=50, max=5000, step=50, default=500,
    onChange=r"""_G.RB_CFG_ESP_RANGE = clamp(num(_G.RB_LAST_VALUE, 500), 50, 5000)""")
add(id="esp_text", type="slider", tab="ESP", label="ESP text size", min=8, max=28, step=1, default=14,
    onChange=r"""_G.RB_CFG_ESP_TEXT = clamp(num(_G.RB_LAST_VALUE, 14), 8, 28)""")
add(id="esp_pill", type="toggle", tab="ESP", label="ESP background pill", default=False,
    onEnable=r"""_G.RB_CFG_ESP_PILL = true""", onDisable=r"""_G.RB_CFG_ESP_PILL = false""")

# ---------------------------------------------------------------- COMBAT
HITBOX_PARTS = '{"HumanoidRootPart","Torso","UpperTorso","LowerTorso","Head","Left Arm","Right Arm","Left Leg","Right Leg"}'
section("sec_hitbox", "COMBAT", "Hitbox")
add(id="hitbox", type="toggle", tab="COMBAT", label="Hitbox expander", default=False,
    description="Scales other players' body parts + accessory handles (client-side). Restored on disable.",
    onEnable=r"""
stopTask("RB_T_hitbox")
_G.RB_HITBOX_ORIG = _G.RB_HITBOX_ORIG or {}
local NAMES = {}
for _, n in ipairs(""" + HITBOX_PARTS + r""") do NAMES[n] = true end
_G.RB_T_hitbox = task.spawn(function()
  while true do
    pcall(function()
      local m = clamp(num(_G.RB_CFG_HITBOX_MULT, 2), 1, 6)
      for _, o in ipairs(Players:GetPlayers()) do
        local c = o ~= plr and o.Character
        if c then
          for _, d in ipairs(c:GetDescendants()) do
            if d:IsA("BasePart") and (NAMES[d.Name] or (d.Name == "Handle" and d.Parent and d.Parent:IsA("Accessory"))) then
              local orig = _G.RB_HITBOX_ORIG[d]
              if not orig then orig = {Size = d.Size, CanCollide = d.CanCollide, Massless = d.Massless} _G.RB_HITBOX_ORIG[d] = orig end
              local want = orig.Size * m
              if d.Size ~= want then d.Massless = true d.CanCollide = false d.Size = want end
            end
          end
        end
      end
    end)
    task.wait(1)
  end
end)
log("hitbox on")
""",
    onDisable=r"""
stopTask("RB_T_hitbox")
local n = 0
for part, o in pairs(_G.RB_HITBOX_ORIG or {}) do
  if part and part.Parent then pcall(function() part.Size = o.Size part.CanCollide = o.CanCollide part.Massless = o.Massless end) n = n + 1 end
end
_G.RB_HITBOX_ORIG = nil
log("hitbox off, restored " .. n)
""")
add(id="hitbox_mult", type="slider", tab="COMBAT", label="Hitbox multiplier", min=1, max=20, step=0.5, default=2,
    onChange=r"""_G.RB_CFG_HITBOX_MULT = clamp(num(_G.RB_LAST_VALUE, 2), 1, 20)""")

section("sec_aura", "COMBAT", "Kill Aura")
add(id="killaura", type="toggle", tab="COMBAT", label="Kill Aura", default=False,
    description="Fires SHC Act (punch combo or jutsu slot 1) at the nearest target in range.",
    onEnable=r"""
stopTask("RB_T_killaura")
_G.RB_T_killaura = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local mode = _G.RB_CFG_KA_MODE or "Punch"
      local range = clamp(num(_G.RB_CFG_KA_RANGE, 25), 5, 300)
      local tmode = _G.RB_CFG_KA_TARGET or "Players"
      if _G.RB_CFG_KA_MULTI then
        local r = hrp()
        if r then
          for _, t in ipairs(combatTargets(tmode)) do
            if (t.root.Position - r.Position).Magnitude <= range then
              pcall(attackOnce, t, mode)
            end
          end
        end
      else
        local t = nearestTarget(range, tmode)
        if t then attackOnce(t, mode) end
      end
    end)
    if not ok then log("killaura: " .. tostring(e)) task.wait(1) end
    task.wait(clamp(num(_G.RB_CFG_KA_DELAY, 250), 20, 5000) / 1000)
  end
end)
log("kill aura on")
""",
    onDisable=r"""stopTask("RB_T_killaura") log("kill aura off")""")
add(id="ka_range", type="slider", tab="COMBAT", label="Aura range", min=5, max=300, step=1, default=25,
    onChange=r"""_G.RB_CFG_KA_RANGE = clamp(num(_G.RB_LAST_VALUE, 25), 5, 300)""")
add(id="ka_delay", type="slider", tab="COMBAT", label="Aura delay (ms)", min=20, max=2000, step=10, default=250,
    onChange=r"""_G.RB_CFG_KA_DELAY = clamp(num(_G.RB_LAST_VALUE, 250), 20, 2000)""")
add(id="ka_mode", type="dropdown", tab="COMBAT", label="Aura mode",
    options=["Punch", "Jutsu", "Jutsu cycle", "Punch + Jutsu"], default="Punch",
    onChange=r"""_G.RB_CFG_KA_MODE = tostring(_G.RB_LAST_VALUE or "Punch")""")
add(id="ka_jutsu", type="dropdown", tab="COMBAT", label="Jutsu slot", options=["1", "2", "3", "4"], default="1",
    onChange=r"""_G.RB_CFG_KA_JUTSU = tonumber(_G.RB_LAST_VALUE or 1)""")
add(id="ka_multi", type="toggle", tab="COMBAT", label="Multi-target aura", default=False,
    description="Hits every target in range each cycle instead of only the nearest.",
    onEnable=r"""_G.RB_CFG_KA_MULTI = true log("multi-target on")""",
    onDisable=r"""_G.RB_CFG_KA_MULTI = false log("multi-target off")""")
add(id="ka_target", type="dropdown", tab="COMBAT", label="Aura targets", options=["Players", "All humanoids"], default="Players",
    onChange=r"""_G.RB_CFG_KA_TARGET = tostring(_G.RB_LAST_VALUE or "Players")""")
add(id="autopunch", type="toggle", tab="COMBAT", label="Auto punch", default=False,
    description="Punches forward continuously (no target needed), using the aura delay.",
    onEnable=r"""
stopTask("RB_T_autopunch")
_G.RB_T_autopunch = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local act = remote("Act") if not act then error("Act remote missing") end
      _G.RB_KA_COMBO = ((_G.RB_KA_COMBO or 0) % 5) + 1
      _G.RB_KA_SEQ = (_G.RB_KA_SEQ or 0) + 1
      act:FireServer("punch", _G.RB_KA_COMBO, _G.RB_KA_SEQ)
    end)
    if not ok then log("autopunch: " .. tostring(e)) task.wait(1) end
    task.wait(clamp(num(_G.RB_CFG_KA_DELAY, 250), 50, 5000) / 1000)
  end
end)
log("auto punch on")
""",
    onDisable=r"""stopTask("RB_T_autopunch") log("auto punch off")""")

# ---------------------------------------------------------------- TIER PROGRESSION
# Data: _shc_src/VillageCatalog.json (embedded fallback; live require(RS.SHC.VillageCatalog) preferred).
# Measured live 2026-12-25: VillageAction("craft", station, id) -> true,"Crafted Rope";
# VillageAction("job", jobBoard, id) -> true,"Joined as Warrior"; smith recipes need a station with
# attribute Smithy=true (Cloud: Buildings.Armoury.CraftingTable); all station Tier attrs seen = 2.
# Verified raw sources: Plant fiber/Wheat = Harvest prompt; Tree (punch via Act) -> Log/Stick/Sapling
# drops; plain Boulder (punch) -> SmallRock/Rock drops; drops picked with their "Pick up" prompt.
# Unverified (gated): Leather, Bone, TannedHide, ores/ingots (cow took no punch damage, IronOre
# boulder did not break from 45 punches).
_CAT = json.load(open(os.path.join(HERE, "_shc_src", "VillageCatalog.json"), encoding="utf-8"))
_REC = {r["id"]: {k: r[k] for k in ("cost", "job", "tier", "smith", "meeting") if k in r} for r in _CAT["recipes"]}
TIER_GOALS = {
    "Tier 1": ("Basic tools", ["Rope", "Torch", "Axe", "Pickaxe", "RepairHammer"]),
    "Tier 2": ("Wood/leather kit", ["WoodArmour", "FiberVest", "Kunai", "Axe", "Pickaxe"]),
    "Tier 3": ("Bone/iron kit", ["BoneArmour", "FiberVest", "IronAxe", "IronPickaxe", "Katana"]),
    "Tier 4": ("Warring States loadout", ["WarringArmour", "FiberVest", "EyeArm", "Katana", "IronAxe", "IronPickaxe"]),
}
for _t, (_n, _items) in TIER_GOALS.items():
    assert all(i in _REC for i in _items), _t
TIER_DESC = "; ".join("%s %s: %s" % (t, n, ", ".join(_CAT["labels"].get(i, i) for i in items))
                      for t, (n, items) in TIER_GOALS.items())
TIER_DESC += ". Ladder tiers are goal sets, not station tiers: real station Tier max is 2 (Axe/Pickaxe/Kunai/" \
             "Cloth/Bone/Warring need T2 bench); smith items need an Armoury bench. No helmet exists in the catalogue."

TIER_LIB = r"""
local TIER_RECIPES = __REC__
local TIER_LABELS = __LABELS__
local TIER_GOALS = __GOALS__
local RAW_SOURCE = {PlantFiber = "fiber", Wheat = "wheat", Stick = "tree", Log = "tree", Sapling = "tree", SmallRock = "stone", Rock = "stone", Bone = "cow", IronOre = "mine", CrimsonOre = "mine", IronIngot = "smelt", CrimsonIngot = "smelt", Leather = "leather", TannedHide = "tan"}
local CARRY = {Log = true, Rock = true}
local function lbl(id) return TIER_LABELS[id] or tostring(id) end
local function tierRecipes()
  if _G.RB_TIER_REC then return _G.RB_TIER_REC end
  local rec = {}
  local ok, cat = pcall(function() return require(RS:WaitForChild("SHC", 2):WaitForChild("VillageCatalog", 2)) end)
  if ok and type(cat) == "table" and type(cat.recipes) == "table" then
    for _, e in pairs(cat.recipes) do
      if type(e) == "table" and type(e.id) == "string" and type(e.cost) == "table" then
        rec[e.id] = {cost = e.cost, job = e.job, tier = tonumber(e.tier), smith = e.smith, meeting = e.meeting}
      end
    end
  end
  if next(rec) == nil then rec = TIER_RECIPES end
  _G.RB_TIER_REC = rec
  return rec
end
local function tierGoals() local g = TIER_GOALS[_G.RB_CFG_TIER or "Tier 4"] or TIER_GOALS["Tier 4"] return g end
local function tierInv()
  local t = {}
  local c = char()
  local m = c and c:FindFirstChild("SHC_Materials")
  if m then for k, v in pairs(m:GetAttributes()) do if type(v) == "number" and v > 0 then t[k] = v end end end
  if c then
    local rec = tierRecipes()
    for k, v in pairs(c:GetAttributes()) do
      if type(v) == "string" and v ~= "" and k ~= "Job" and (k == "Equipped" or k == "Carrying" or rec[v]) and not (m and m:GetAttribute(v)) then
        t[v] = (t[v] or 0) + 1
      end
    end
  end
  return t
end
local function tierPlan(goals)
  local rec = tierRecipes()
  local inv = tierInv()
  local have = {}
  for k, v in pairs(inv) do have[k] = v end
  local P = {goals = {}, inter = {}, raw = {}, gross = {}, order = {}, jobs = {}, smith = false, meeting = false, maxTier = 1, inv = inv, goalSet = {}}
  local seen = {}
  local function expand(id, n, depth)
    if n <= 0 or depth > 12 then return end
    P.gross[id] = (P.gross[id] or 0) + n
    local use = math.min(have[id] or 0, n)
    have[id] = (have[id] or 0) - use
    local rem = n - use
    if rem <= 0 then return end
    local r = rec[id]
    if r then
      P.inter[id] = (P.inter[id] or 0) + rem
      if r.job then P.jobs[r.job] = true end
      if r.smith then P.smith = true end
      if r.meeting then P.meeting = true end
      if (r.tier or 1) > P.maxTier then P.maxTier = r.tier end
      for m, cnt in pairs(r.cost) do expand(m, cnt * rem, depth + 1) end
      if not seen[id] then seen[id] = true P.order[#P.order + 1] = id end
    else
      P.raw[id] = (P.raw[id] or 0) + rem
    end
  end
  for _, g in ipairs(goals[2]) do
    P.goalSet[g] = true
    local ok = (have[g] or 0) > 0
    if ok then have[g] = have[g] - 1 end
    P.goals[#P.goals + 1] = {id = g, ok = ok}
    if not ok then expand(g, 1, 0) end
  end
  return P
end
local function tierNote(msg)
  local now = os.clock()
  if _G.RB_TIER_NOTE ~= msg or now - (_G.RB_TIER_NOTE_T or 0) > 20 then
    _G.RB_TIER_NOTE, _G.RB_TIER_NOTE_T = msg, now
    log("tier: " .. msg)
  end
  _G.RB_TIER_STATUS = msg
end
local function myVillage()
  local w = world() local vs = w and w:FindFirstChild("Villages")
  local c = char()
  if not vs or not c then return nil end
  local id = tostring(c:GetAttribute("Village") or "")
  for _, v in ipairs(vs:GetChildren()) do if tostring(v:GetAttribute("VillageId")) == id then return v end end
  return nil
end
local function tierStations()
  if _G.RB_TIER_ST and os.clock() - (_G.RB_TIER_ST_T or 0) < 10 then return _G.RB_TIER_ST end
  local out = {}
  local w = world() local vs = w and w:FindFirstChild("Villages")
  local mine = myVillage()
  if vs then
    for _, v in ipairs(vs:GetChildren()) do
      for _, d in ipairs(v:GetDescendants()) do
        local st = d:IsA("Model") and d:GetAttribute("StationType")
        if st then
          out[#out + 1] = {m = d, type = st, tier = tonumber(d:GetAttribute("Tier")) or 1, smith = d:GetAttribute("Smithy") == true, mine = (v == mine), village = v.Name}
        end
      end
    end
  end
  _G.RB_TIER_ST, _G.RB_TIER_ST_T = out, os.clock()
  return out
end
local function findStation(kind, minTier, smith)
  local best
  for _, s in ipairs(tierStations()) do
    if s.m.Parent and s.type == kind and s.tier >= (minTier or 1) and (not smith or s.smith) then
      if not best or (s.mine and not best.mine) or (s.mine == best.mine and s.tier > best.tier) then best = s end
    end
  end
  return best
end
local function va(...)
  local f = remote("VillageAction")
  if not f then return false, "VillageAction remote missing" end
  local p = table.pack(pcall(f.InvokeServer, f, ...))
  if not p[1] then return false, tostring(p[2]) end
  return p[2], p[3]
end
local function goStation(s)
  local pos = s.m:GetPivot().Position
  tpTo(pos + Vector3.new(0, 0, 5))
  task.wait(0.5)
end
local function ensureJob(job)
  local c = char() if not c then return false end
  if c:GetAttribute("Job") == job then return true end
  local jb = findStation("JobBoard", 1)
  if not jb then tierNote("no JobBoard found for job " .. job) return false end
  if not _G.RB_TIER_JOB0 then _G.RB_TIER_JOB0 = c:GetAttribute("Job") end
  goStation(jb)
  local ok, msg = va("job", jb.m, job)
  log(("tier: job %s -> %s %s"):format(job, tostring(ok), tostring(msg)))
  task.wait(0.4)
  return c:GetAttribute("Job") == job
end
local function restoreJob()
  local j0 = _G.RB_TIER_JOB0
  local c = char()
  if j0 and c and c:GetAttribute("Job") ~= j0 then ensureJob(j0) end
  _G.RB_TIER_JOB0 = nil
end
local function craftStationFor(r)
  return findStation("CraftingTable", r.tier or 1, r.smith)
end
local function tryCraft(P)
  local rec = tierRecipes()
  for _, id in ipairs(P.order) do
    local r = rec[id]
    local can = true
    for m, cnt in pairs(r.cost) do if (P.inv[m] or 0) < cnt then can = false break end end
    if can then
      if r.meeting then
        tierNote(lbl(id) .. " needs a Meeting Room desk - skipped")
      else
        local st = craftStationFor(r)
        if not st then
          tierNote(("no station for %s (tier %d%s)"):format(lbl(id), r.tier or 1, r.smith and ", Armoury smithy" or ""))
        else
          if r.job and not ensureJob(r.job) then
            tierNote("could not switch job to " .. r.job)
          else
            goStation(st)
            local ok, msg = va("craft", st.m, id)
            _G.RB_TIER_LAST = ("%s @ %s/%s: %s %s"):format(lbl(id), st.village, st.m.Name, tostring(ok), tostring(msg))
            log("tier: craft " .. _G.RB_TIER_LAST)
            task.wait(0.5)
            return true
          end
        end
      end
    end
  end
  return false
end
local function pickupNear(center, radius)
  local f = dropsFolder() if not f then return 0 end
  local n = 0
  for _, d in ipairs(f:GetChildren()) do
    local pp = d:FindFirstChildWhichIsA("ProximityPrompt", true)
    local p = partOf(d)
    local c = char()
    if pp and p and pp.Enabled and (p.Position - center).Magnitude <= radius then
      local o = tostring(pp.ObjectText):lower()
      local heavy = (o == "log" or o == "large rock" or o == "big stone")
      local busy = CARRY[d.Name] and c and (c:GetAttribute("Carrying") or "") ~= ""
      if not busy and not heavy then
        tpTo(p.Position) task.wait(0.06) pcall(firePrompt, pp) task.wait(0.1) n = n + 1
      end
    end
  end
  return n
end
local function equipTool(id)
  local c = char()
  local m = c and c:FindFirstChild("SHC_Materials")
  if not m or (m:GetAttribute(id) or 0) <= 0 then return false end
  pcall(va, "equip", nil, id)
  task.wait(0.15)
  return true
end
local function ensureTool(...)
  for _, id in ipairs({...}) do if equipTool(id) then return true end end
  return false
end
local function punchOnce()
  local a = remote("Act") if not a then error("Act remote missing") end
  _G.RB_KA_COMBO = ((_G.RB_KA_COMBO or 0) % 5) + 1
  _G.RB_KA_SEQ = (_G.RB_KA_SEQ or 0) + 1
  a:FireServer("punch", _G.RB_KA_COMBO, _G.RB_KA_SEQ)
end
local function nearestNode(rt)
  local w = world() local res = w and w:FindFirstChild("Resources")
  local r = hrp()
  if not res or not r then return nil end
  local best, bd = nil, math.huge
  for _, m in ipairs(res:GetChildren()) do
    if m:GetAttribute("ResourceType") == rt and not m:GetAttribute("GiantTree") and (rt ~= "Stone" or (m:GetAttribute("Ore") or "") == "") then
      local ok, pv = pcall(function() return m:GetPivot().Position end)
      if ok then local d = (pv - r.Position).Magnitude if d < bd then best, bd = m, d end end
    end
  end
  return best, bd
end
local function punchNode(rt)
  local m = nearestNode(rt)
  if not m then tierNote("no " .. rt .. " node found") return false end
  local part = m:FindFirstChild("Trunk") or m:FindFirstChild("Stone ledge") or m:FindFirstChild("Mineral seam") or m:FindFirstChildWhichIsA("BasePart")
  if not part then return false end
  dropCarried()
  if rt == "Tree" then ensureTool("IronAxe", "Axe") else ensureTool("IronPickaxe", "Pickaxe") end
  local tp = part.Position
  local baseY = part.Position.Y - part.Size.Y / 2 + 3
  local stand = Vector3.new(tp.X + math.max(part.Size.X, part.Size.Z) / 2 + 2, baseY, tp.Z)
  for _ = 1, 60 do
    if not m.Parent or _G.RB_TIER_STOP then break end
    local r = hrp() if not r then break end
    r.AssemblyLinearVelocity = Vector3.zero
    r.CFrame = CFrame.lookAt(stand, Vector3.new(tp.X, stand.Y, tp.Z))
    punchOnce()
    task.wait(0.24)
  end
  task.wait(0.35)
  pickupNear(tp, 45)
  return true
end
local function findPrompt(actionPat, objPat)
  local best, bd = nil, math.huge
  local r = hrp()
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") and d.Enabled then
      local a = tostring(d.ActionText):lower()
      local o = tostring(d.ObjectText):lower()
      if a:find(actionPat, 1, true) and (not objPat or o:find(objPat, 1, true)) then
        local p = promptPos(d)
        if p and r then
          local dist = (p - r.Position).Magnitude
          if dist < bd then best, bd = d, dist end
        elseif not best then best = d end
      end
    end
  end
  return best, bd
end
local function fireAt(p, wait)
  if not p then return false end
  local pos = promptPos(p)
  local r = hrp()
  if pos and r and (pos - r.Position).Magnitude > 8 then tpTo(pos) task.wait(0.3) end
  pcall(firePrompt, p)
  task.wait(wait or 0.5)
  return true
end
local function gatherCow()
  local an = workspace:FindFirstChild("SHC_Animals")
  if not an then tierNote("no SHC_Animals") return false end
  local best, bd = nil, math.huge
  local r = hrp()
  for _, m in ipairs(an:GetChildren()) do
    local h = m:FindFirstChildOfClass("Humanoid")
    local p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
    if h and p and h.Health > 0 and r then
      local d = (p.Position - r.Position).Magnitude
      if d < bd then best, bd = m, d end
    end
  end
  if not best then tierNote("no cow found") return false end
  local part = best:FindFirstChild("HumanoidRootPart") or best.PrimaryPart or best:FindFirstChildWhichIsA("BasePart")
  local tp = part.Position
  local stand = tp + Vector3.new(3, 0, 0)
  _G.RB_TIER_STOP = false
  dropCarried()
  for _ = 1, 80 do
    if not best.Parent or _G.RB_TIER_STOP then break end
    local h = best:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then break end
    local rr = hrp() if not rr then break end
    rr.AssemblyLinearVelocity = Vector3.zero
    rr.CFrame = CFrame.lookAt(stand, tp)
    punchOnce()
    task.wait(0.24)
  end
  task.wait(0.4)
  pickupNear(tp, 60)
  return true
end
local function gatherMine(id)
  local w = world() local res = w and w:FindFirstChild("Resources")
  local r = hrp()
  if not res or not r then return false end
  if not equipTool("IronPickaxe") then equipTool("Pickaxe") end
  dropCarried()
  local best, bd = nil, math.huge
  for _, m in ipairs(res:GetChildren()) do
    if (m:GetAttribute("Ore") or "") == id then
      local okp, pv = pcall(function() return m:GetPivot().Position end)
      if okp then local d = (pv - r.Position).Magnitude if d < bd then best, bd = m, d end end
    end
  end
  if not best then tierNote("no " .. id .. " ore node found") return false end
  local part = best:FindFirstChild("Mineral seam") or best:FindFirstChild("Stone ledge") or best:FindFirstChildWhichIsA("BasePart")
  local tp = part and part.Position or best:GetPivot().Position
  local stand = Vector3.new(tp.X + 4, tp.Y, tp.Z)
  for _ = 1, 80 do
    if not best.Parent or _G.RB_TIER_STOP then break end
    local rr = hrp() if not rr then break end
    rr.AssemblyLinearVelocity = Vector3.zero
    rr.CFrame = CFrame.lookAt(stand, tp)
    punchOnce()
    task.wait(0.24)
  end
  task.wait(0.4)
  pickupNear(tp, 45)
  return true
end
local function gatherSmelt(id)
  local sm = findPrompt("smelt raw ore")
  if not sm then tierNote("no Smelter prompt found") return false end
  local obj = tostring(sm.ObjectText)
  local have = tonumber(obj:match("(%d+)/%d+")) or 0
  if have < 10 then
    local add = findPrompt("add wood", "smelter")
    if add then fireAt(add, 0.4) end
  end
  fireAt(sm, 1.0)
  local fm = findPrompt("hammer an ingot")
  if fm then fireAt(fm, 0.8) end
  task.wait(0.6)
  local inv = tierInv()
  local cnt = inv[id] or 0
  if cnt > (_G.RB_SMELT_LAST or 0) then _G.RB_SMELT_LAST = cnt return true end
  tierNote("smelt chain for " .. id .. " produced nothing yet")
  return false
end
local function gather(src, id)
  if src == "fiber" or src == "wheat" then
    local p = nearestPrompt(src == "fiber" and "Plant Fiber" or "Wheat", math.huge)
    if not p then tierNote("no " .. src .. " harvest prompt loaded") return false end
    local pos = promptPos(p)
    tpTo(pos) task.wait(0.2) firePrompt(p) task.wait(0.3)
    pickupNear(pos, 25)
    return true
  elseif src == "tree" then return punchNode("Tree")
  elseif src == "stone" then return punchNode("Stone")
  elseif src == "cow" then return gatherCow()
  elseif src == "mine" then return gatherMine(id)
  elseif src == "smelt" then return gatherSmelt(id)
  elseif src == "leather" then
    local p = findPrompt("make leather")
    if not p then tierNote("no Loom 'Make leather' prompt found") return false end
    fireAt(p, 0.8) return true
  elseif src == "tan" then
    local p = findPrompt("tan")
    if not p then tierNote("no tanning prompt found") return false end
    fireAt(p, 0.8) return true
  end
  return false
end
local function tierStep(allowGather)
  local goals = tierGoals()
  local P = tierPlan(goals)
  _G.RB_TIER_PLAN = P
  if #P.order == 0 then tierNote(goals[1] .. ": complete") return "done" end
  if tryCraft(P) then return "craft" end
  if not allowGather then tierNote("nothing craftable yet") return "need" end
  local keys = {}
  for id in pairs(P.raw) do keys[#keys + 1] = id end
  table.sort(keys, function(a, b)
    local pa, pb = RAW_SOURCE[a] and 0 or 1, RAW_SOURCE[b] and 0 or 1
    if pa ~= pb then return pa < pb end
    return a < b
  end)
  local unknown = {}
  for _, id in ipairs(keys) do
    local src = RAW_SOURCE[id]
    _G.RB_TIER_FAIL = _G.RB_TIER_FAIL or {}
    local cool = src and (_G.RB_TIER_FAIL[src] or 0) > os.clock()
    if src and not cool and not (CARRY[id] and (char() and (char():GetAttribute("Carrying") or "") ~= "")) then
      tierNote(("gathering %s (%s, need %d more)"):format(lbl(id), src, P.raw[id]))
      if not gather(src, id) then _G.RB_TIER_FAIL[src] = os.clock() + 30 end
      return "gather"
    elseif not src then unknown[#unknown + 1] = lbl(id) end
  end
  tierNote("blocked: no verified source for " .. table.concat(unknown, ", "))
  return "blocked"
end
"""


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


def _tier_lib():
    gl = {t: [n, items] for t, (n, items) in TIER_GOALS.items()}
    return (TIER_LIB.replace("__REC__", lua_literal(_REC))
            .replace("__LABELS__", lua_literal(_CAT["labels"]))
            .replace("__GOALS__", lua_literal(gl)))


def tier(body):
    return _tier_lib() + "\n" + body


CHECKLIST_BODY = r"""
local function render()
  local goals = tierGoals()
  local P = tierPlan(goals)
  local rec = tierRecipes()
  local c = char()
  local ON, OFF, DIM = "#7CFC7C", "#FF8C1A", "#9A9A9A"
  local function box(ok) return ok and ('<font color="' .. ON .. '">[x]</font>') or ('<font color="' .. OFF .. '">[ ]</font>') end
  local L = {}
  L[#L + 1] = ('<b><font color="#FF8C1A">%s</font> - %s</b>'):format(_G.RB_CFG_TIER or "Tier 4", goals[1])
  L[#L + 1] = ('<font color="%s">job %s</font>'):format(DIM, tostring(c and c:GetAttribute("Job") or "?"))
  L[#L + 1] = "<b>GOAL ITEMS</b>"
  local done = 0
  for _, g in ipairs(P.goals) do
    if g.ok then done = done + 1 end
    local r = rec[g.id] or {}
    local tag = (r.smith and " smithy" or "") .. (r.job and (" " .. r.job) or "")
    L[#L + 1] = (" %s %s<font color=\"%s\">%s</font>"):format(box(g.ok), lbl(g.id), DIM, tag)
  end
  local function section(title, tbl, skipGoals)
    local keys = {}
    for id, n in pairs(tbl) do if n > 0 and not (skipGoals and P.goalSet[id]) then keys[#keys + 1] = id end end
    if #keys == 0 then return end
    table.sort(keys)
    L[#L + 1] = "<b>" .. title .. "</b>"
    for _, id in ipairs(keys) do
      local have, need = P.inv[id] or 0, P.gross[id] or 0
      local extra = ""
      if title == "RAW" then
        local s = RAW_SOURCE[id]
        extra = s and (" (" .. s .. ")") or ' <font color="#FF5050">(no verified source)</font>'
      elseif rec[id] then
        local parts = {}
        for m, cnt in pairs(rec[id].cost) do parts[#parts + 1] = cnt .. " " .. lbl(m) end
        extra = ' <font color="' .. DIM .. '">&lt;- ' .. table.concat(parts, ", ") .. "</font>"
      end
      L[#L + 1] = (" %s %s %d/%d%s"):format(box(have >= need), lbl(id), have, need, extra)
    end
  end
  section("INTERMEDIATES", P.inter, true)
  section("RAW", P.raw, false)
  L[#L + 1] = "<b>STATIONS / JOBS</b>"
  local ct = findStation("CraftingTable", P.maxTier, false)
  L[#L + 1] = (" %s Crafting bench T%d%s"):format(box(ct ~= nil), P.maxTier, ct and (" (" .. ct.village .. ")") or "")
  if P.smith then
    local sm = findStation("CraftingTable", 1, true)
    L[#L + 1] = (" %s Armoury smithy bench%s"):format(box(sm ~= nil), sm and (" (" .. sm.village .. ")") or "")
  end
  if P.meeting then L[#L + 1] = " " .. box(false) .. " Meeting Room desk" end
  local jobs = {}
  for j in pairs(P.jobs) do jobs[#jobs + 1] = j end
  table.sort(jobs)
  for _, j in ipairs(jobs) do
    local jb = findStation("JobBoard", 1)
    L[#L + 1] = (" %s Job %s (board %s)"):format(box(c and c:GetAttribute("Job") == j), j, jb and "found" or "missing")
  end
  L[#L + 1] = ('<font color="%s">%d/%d goals  -  %s</font>'):format(DIM, done, #P.goals, tostring(_G.RB_TIER_STATUS or "idle"))
  return table.concat(L, "\n")
end
local function build()
  local old = _G.RB_TIER_GUI
  if old then pcall(function() old:Destroy() end) end
  local parentOk, parent = pcall(function() return (gethui and gethui()) or game:GetService("CoreGui") end)
  if not parentOk or not parent then parent = plr:WaitForChild("PlayerGui") end
  local sg = Instance.new("ScreenGui")
  sg.Name = "RB_TierChecklist" sg.ResetOnSpawn = false sg.IgnoreGuiInset = true sg.DisplayOrder = 50
  local fr = Instance.new("Frame")
  fr.Name = "Panel" fr.Size = UDim2.fromOffset(330, 40) fr.AutomaticSize = Enum.AutomaticSize.Y
  fr.Position = _G.RB_TIER_GUI_POS or UDim2.new(1, -350, 0, 80)
  fr.BackgroundColor3 = Color3.fromRGB(14, 14, 16) fr.BackgroundTransparency = 0.12 fr.BorderSizePixel = 0 fr.Parent = sg
  local cr = Instance.new("UICorner") cr.CornerRadius = UDim.new(0, 8) cr.Parent = fr
  local st = Instance.new("UIStroke") st.Color = Color3.fromRGB(255, 120, 20) st.Thickness = 1.5 st.Parent = fr
  local pad = Instance.new("UIPadding")
  pad.PaddingTop = UDim.new(0, 26) pad.PaddingBottom = UDim.new(0, 8) pad.PaddingLeft = UDim.new(0, 10) pad.PaddingRight = UDim.new(0, 10) pad.Parent = fr
  local bar = Instance.new("TextButton")
  bar.Name = "Drag" bar.AutoButtonColor = false bar.Text = "  TIER CHECKLIST  (drag)" bar.TextXAlignment = Enum.TextXAlignment.Left
  bar.Font = Enum.Font.GothamBold bar.TextSize = 13 bar.TextColor3 = Color3.fromRGB(14, 14, 16)
  bar.BackgroundColor3 = Color3.fromRGB(255, 120, 20) bar.BorderSizePixel = 0
  bar.Size = UDim2.new(1, 20, 0, 20) bar.Position = UDim2.fromOffset(-10, -26) bar.Parent = fr
  local tl = Instance.new("TextLabel")
  tl.Name = "Body" tl.BackgroundTransparency = 1 tl.RichText = true tl.TextWrapped = true
  tl.TextXAlignment = Enum.TextXAlignment.Left tl.TextYAlignment = Enum.TextYAlignment.Top
  tl.Font = Enum.Font.Code tl.TextSize = 13 tl.TextColor3 = Color3.fromRGB(235, 235, 235)
  tl.Size = UDim2.new(1, 0, 0, 0) tl.AutomaticSize = Enum.AutomaticSize.Y tl.Text = "..." tl.Parent = fr
  local UIS = game:GetService("UserInputService")
  local dragging, startPos, startMouse
  bar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
      dragging, startPos, startMouse = true, fr.Position, i.Position
    end
  end)
  UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
      local d = i.Position - startMouse
      fr.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
      _G.RB_TIER_GUI_POS = fr.Position
    end
  end)
  UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
  sg.Parent = parent
  _G.RB_TIER_GUI = sg
  return tl
end
stopTask("RB_T_tier_hud") stopConn("RB_C_tier_respawn") stopConn("RB_C_tier_mats")
local label = build()
local dirty = true
local function hookMats()
  stopConn("RB_C_tier_mats")
  local c = char() local m = c and c:FindFirstChild("SHC_Materials")
  if m then _G.RB_C_tier_mats = m.AttributeChanged:Connect(function() dirty = true end) end
end
hookMats()
_G.RB_C_tier_respawn = plr.CharacterAdded:Connect(function()
  task.wait(1)
  if _G.RB_T_tier_hud then label = build() hookMats() dirty = true end
end)
_G.RB_T_tier_hud = task.spawn(function()
  local last = 0
  while true do
    if dirty or os.clock() - last >= 1 then
      dirty, last = false, os.clock()
      local ok, txt = pcall(render)
      if label and label.Parent then label.Text = ok and txt or ("render error: " .. tostring(txt)) end
    end
    task.wait(0.2)
  end
end)
log("tier checklist on")
"""

CHECKLIST_OFF = r"""
stopTask("RB_T_tier_hud") stopConn("RB_C_tier_respawn") stopConn("RB_C_tier_mats")
local g = _G.RB_TIER_GUI if g then pcall(function() g:Destroy() end) end
_G.RB_TIER_GUI = nil
log("tier checklist off")
"""

TIER_LOOP = r"""
stopTask("__KEY__")
_G.RB_TIER_STOP = false
_G.RB_TIER_HOME = _G.RB_TIER_HOME or (hrp() and hrp().CFrame)
_G.__KEY__ = task.spawn(function()
  while true do
    local ok, res = pcall(function()
      if __DEFEND__ and _G.RB_CFG_TIER_DEFEND then
        local t = nearestTarget(14, "Players")
        if t then for _ = 1, 3 do attackOnce(t, "Punch") task.wait(0.25) end end
      end
      return tierStep(__GATHER__)
    end)
    if not ok then log("__NAME__: " .. tostring(res)) task.wait(1.5)
    elseif res == "done" then log("__NAME__: goal complete") break
    elseif res == "craft" then task.wait(0.4)
    elseif res == "gather" then task.wait(0.3)
    else task.wait(__IDLE__) end
  end
  _G.__KEY__ = nil
  pcall(restoreJob)
  local h = _G.RB_TIER_HOME
  if h and not _G.RB_T_tier_auto and not _G.RB_T_tier_craft and hrp() then hrp().CFrame = h _G.RB_TIER_HOME = nil end
end)
log("__NAME__ on (" .. tostring(_G.RB_CFG_TIER or "Tier 4") .. ")")
"""


def tier_loop(key, name, gather, idle, defend):
    return (TIER_LOOP.replace("__KEY__", key).replace("__NAME__", name)
            .replace("__GATHER__", "true" if gather else "false")
            .replace("__DEFEND__", "true" if defend else "false").replace("__IDLE__", str(idle)))


def tier_stop(key, name):
    return r"""
stopTask("%s")
if not _G.RB_T_tier_auto and not _G.RB_T_tier_craft then _G.RB_TIER_STOP = true end
pcall(restoreJob)
local h = _G.RB_TIER_HOME
if h and not _G.RB_T_tier_auto and not _G.RB_T_tier_craft and hrp() then hrp().CFrame = h _G.RB_TIER_HOME = nil end
log("%s off")
""" % (key, name)


section("sec_tier", "AUTOFARM", "Tier progression")
add(id="tier_target", type="dropdown", tab="AUTOFARM", label="Tier goal",
    options=["Tier 1", "Tier 2", "Tier 3", "Tier 4"], default="Tier 4", description=TIER_DESC,
    onChange=r"""_G.RB_CFG_TIER = tostring(_G.RB_LAST_VALUE or "Tier 4") log("tier goal: " .. _G.RB_CFG_TIER)""")
add(id="tier_craft_all", type="toggle", tab="AUTOFARM", label="Craft all missing (no gathering)",
    description="Crafts every missing piece of the tier goal that current materials allow, deepest first "
                "(Rope before Wood armour). Switches job at the JobBoard when a recipe needs it, restores it on stop.",
    default=False, onEnable=tier(tier_loop("RB_T_tier_craft", "tier craft", False, 2, False)),
    onDisable=tier(tier_stop("RB_T_tier_craft", "tier craft")))
add(id="tier_auto", type="toggle", tab="AUTOFARM", label="Tier autofarm (gather + craft)",
    description="Full loop toward the tier goal: craft what is affordable, else gather a missing raw "
                "(fiber/wheat prompts, punch trees for Log/Stick, punch boulders for Small rock, pick up drops). "
                "Leather, bone, hide, ores and ingots have no verified source and block with a log line.",
    default=False, onEnable=tier(tier_loop("RB_T_tier_auto", "tier auto", True, 3, True)),
    onDisable=tier(tier_stop("RB_T_tier_auto", "tier auto")))
add(id="tier_defend", type="toggle", tab="AUTOFARM", label="Tier autofarm: punch back nearby players",
    description="While Tier autofarm runs, punches (Act punch) any player within 14 studs before each step.",
    default=False, onChange=r"""_G.RB_CFG_TIER_DEFEND = (_G.RB_LAST_VALUE == true)""")
add(id="tier_checklist", type="toggle", tab="AUTOFARM", label="Tier checklist HUD",
    description="Live draggable checklist: goal items, intermediates and raw materials (have/need, recursive "
                "deficits only), stations and jobs. Updates every second and on inventory change.",
    default=False, onEnable=tier(CHECKLIST_BODY), onDisable=CHECKLIST_OFF)
add(id="tier_plan_log", type="button", tab="AUTOFARM", label="Log tier plan",
    onClick=tier(r"""
local goals = tierGoals()
local P = tierPlan(goals)
local g, r, i = {}, {}, {}
for _, e in ipairs(P.goals) do g[#g + 1] = (e.ok and "[x] " or "[ ] ") .. lbl(e.id) end
for id, n in pairs(P.raw) do r[#r + 1] = lbl(id) .. " " .. (P.inv[id] or 0) .. "/" .. (P.gross[id] or 0) .. (RAW_SOURCE[id] and "" or "?") end
for id, n in pairs(P.inter) do if not P.goalSet[id] then i[#i + 1] = lbl(id) .. " x" .. n end end
log(("%s %s | goals: %s"):format(_G.RB_CFG_TIER or "Tier 4", goals[1], table.concat(g, ", ")))
log("craft order: " .. table.concat(P.order, " > "))
log("intermediates: " .. table.concat(i, ", "))
log("raw deficits: " .. table.concat(r, ", "))
"""))

# ---------------------------------------------------------------- GEAR
GEAR_LISTS = {
    "Axe": '{"IronAxe","Axe"}',
    "Pickaxe": '{"IronPickaxe","Pickaxe"}',
    "Armour": '{"WarringArmour","IronArmour","BoneArmour","WoodArmour","LeatherArmour","FiberVest"}',
}
GEAR_EQ = r"""
local function gearInv()
  local c = char() local m = c and c:FindFirstChild("SHC_Materials") local t = {}
  if m then for k, v in pairs(m:GetAttributes()) do if type(v) == "number" and v > 0 then t[k] = v end end end
  return t, c
end
local function bestGear(kind)
  local lists = {Axe = %s, Pickaxe = %s, Armour = %s}
  local inv = gearInv()
  for _, id in ipairs(lists[kind] or {}) do if (inv[id] or 0) > 0 then return id end end
end
""" % (GEAR_LISTS["Axe"], GEAR_LISTS["Pickaxe"], GEAR_LISTS["Armour"])
section("sec_gear", "GEAR", "Tools & armour")
add(id="equip_axe", type="button", tab="GEAR", label="Equip best axe", onClick=GEAR_EQ + r"""
local id = bestGear("Axe")
if not id then log("equip axe: no Axe/IronAxe in SHC_Materials") return end
local va = remote("VillageAction") if not va then log("VillageAction missing") return end
local ok, res, msg = pcall(va.InvokeServer, va, "equip", nil, id)
log(("equip axe: %s -> %s %s"):format(id, tostring(ok and res), tostring(msg)))
""")
add(id="equip_pickaxe", type="button", tab="GEAR", label="Equip best pickaxe", onClick=GEAR_EQ + r"""
local id = bestGear("Pickaxe")
if not id then log("equip pickaxe: no Pickaxe/IronPickaxe in SHC_Materials") return end
local va = remote("VillageAction") if not va then log("VillageAction missing") return end
local ok, res, msg = pcall(va.InvokeServer, va, "equip", nil, id)
log(("equip pickaxe: %s -> %s %s"):format(id, tostring(ok and res), tostring(msg)))
""")
add(id="equip_armour", type="button", tab="GEAR", label="Equip best armour", onClick=GEAR_EQ + r"""
local id = bestGear("Armour")
if not id then log("equip armour: no armour in SHC_Materials") return end
local va = remote("VillageAction") if not va then log("VillageAction missing") return end
local ok, res, msg = pcall(va.InvokeServer, va, "equip", nil, id)
log(("equip armour: %s -> %s %s"):format(id, tostring(ok and res), tostring(msg)))
""")
add(id="auto_equip_gear", type="toggle", tab="GEAR", label="Auto equip best gear",
    description="Every 2s equips the best owned axe, pickaxe and armour (if not already Equipped) and logs the reply.", default=False,
    onEnable=GEAR_EQ + r"""
stopTask("RB_T_autogear")
_G.RB_T_autogear = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local inv, c = gearInv()
      local va = remote("VillageAction")
      if not c or not va then return end
      local eq = tostring(c:GetAttribute("Equipped") or "")
      for _, kind in ipairs({"Pickaxe", "Axe", "Armour"}) do
        local id = bestGear(kind)
        if id and eq ~= id then
          local list = ({Axe = {"IronAxe", "Axe"}, Pickaxe = {"IronPickaxe", "Pickaxe"}, Armour = {"WarringArmour", "IronArmour", "BoneArmour", "WoodArmour", "LeatherArmour", "FiberVest"}})[kind]
          local better = true
          if eq ~= "" and eq ~= id then
            for _, sid in ipairs(list) do
              if sid == id then break end
              if sid == eq then better = false break end
            end
          end
          if better then
            local ok2, res, msg = pcall(va.InvokeServer, va, "equip", nil, id)
            log(("autogear: %s -> %s %s"):format(id, tostring(ok2 and res), tostring(msg)))
            task.wait(0.4)
          end
        end
      end
    end)
    if not ok then log("autogear: " .. tostring(e)) task.wait(1) end
    task.wait(2.0)
  end
end)
log("auto equip gear on")
""",
    onDisable=r"""stopTask("RB_T_autogear") log("auto equip gear off")""")

# ---------------------------------------------------------------- TRAITS
section("sec_traits", "TRAITS", "Life reroll")
add(id="trait_goal", type="dropdown", tab="TRAITS", label="Trait goal",
    options=["Any", "kageChild", "eightGates", "Taijutsu body", "Ninjutsu body", "All 5 elements"], default="kageChild",
    onChange=r"""_G.RB_CFG_TRAIT_GOAL = tostring(_G.RB_LAST_VALUE or "kageChild")""")
add(id="traits_log", type="button", tab="TRAITS", label="Log traits & rerolls", onClick=r"""
local c = char()
log(("traits: Rerolls=%s Traits=%s Elements=%s"):format(tostring(plr:GetAttribute("Rerolls")), tostring(c and c:GetAttribute("Traits")), tostring(c and c:GetAttribute("Elements"))))
""")
add(id="traits_auto_reroll", type="toggle", tab="TRAITS", label="Auto reroll life until trait goal",
    description="Invokes Reroll while Rerolls > 0 until the selected goal appears in Traits/Elements; stops when matched or out.", default=False,
    onEnable=r"""
stopTask("RB_T_traits")
_G.RB_T_traits = task.spawn(function()
  while true do
    local ok, e = pcall(function()
      local c = char()
      if not c then return end
      local goal = _G.RB_CFG_TRAIT_GOAL or "kageChild"
      local t = tostring(c:GetAttribute("Traits") or "")
      local el = tostring(c:GetAttribute("Elements") or "")
      local function hasAll5()
        for _, n in ipairs({"Fire", "Wind", "Water", "Earth", "Lightning"}) do if not el:find(n, 1, true) then return false end end
        return true
      end
      local done = false
      if goal == "Any" then done = true
      elseif goal == "kageChild" then done = t:find('"kageChild":true', 1, true) ~= nil
      elseif goal == "eightGates" then done = t:find('"eightGates":true', 1, true) ~= nil
      elseif goal == "Taijutsu body" then done = t:find('"body":"Taijutsu"', 1, true) ~= nil
      elseif goal == "Ninjutsu body" then done = t:find('"body":"Ninjutsu"', 1, true) ~= nil
      elseif goal == "All 5 elements" then done = hasAll5() end
      if done then
        log("traits: goal reached: " .. goal)
        stopTask("RB_T_traits")
        return
      end
      local rr = tonumber(plr:GetAttribute("Rerolls")) or 0
      if rr <= 0 then
        log("traits: out of rerolls (" .. tostring(rr) .. ")")
        stopTask("RB_T_traits")
        return
      end
      local r = remote("Reroll")
      if not r then log("traits: Reroll remote missing") stopTask("RB_T_traits") return end
      local ok2, res = pcall(function() return r:InvokeServer() end)
      log(("traits: reroll -> %s (left %s)"):format(tostring(res), tostring(rr - 1)))
    end)
    if not ok then log("traits: " .. tostring(e)) task.wait(1) end
    task.wait(1.8)
  end
end)
log("auto reroll traits on")
""",
    onDisable=r"""stopTask("RB_T_traits") log("auto reroll traits off")""")

TABS = ("AUTOFARM", "COMBAT", "PLAYER", "MOVEMENT", "EXPLOIT", "GEAR", "TRAITS", "TELEPORT", "ESP")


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
