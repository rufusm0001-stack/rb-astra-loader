"""make_features.py — builds the feature specs for the in-game panel and queues a `ui` command
into rb_commands.json (the file-backed command queue read by the executors)."""
import json
import os
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMMANDS = os.path.join(HERE, "rb_commands.json")
FEATURES_FILE = os.path.join(HERE, "features.json")

COMMON = r"""
local plr = game:GetService("Players").LocalPlayer
local function char() return plr.Character end
local function hrp() local c = char(); return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = char(); return c and c:FindFirstChildOfClass("Humanoid") end
local function partOf(d)
  if d:IsA("BasePart") then return d end
  if d:IsA("Model") then return d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart") end
end
local function promptPos(p)
  local par = p.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bf = par:FindFirstChildWhichIsA("BasePart")
  return bf and bf.Position
end
local function firePrompt(p)
  if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, p) return end
  pcall(function() if p.InputHoldBegin then p:InputHoldBegin() end end)
  task.wait(math.clamp(tonumber(p.HoldDuration) or 0.05, 0.02, 0.5))
  pcall(function() if p.InputHoldEnd then p:InputHoldEnd() end end)
end
local function nearestPrompt(matcher, maxDist)
  local root = hrp(); if not root then return nil, nil end
  local best, bestd, bestpos = nil, maxDist or 30, nil
  for _, p in ipairs(workspace:GetDescendants()) do
    if p:IsA("ProximityPrompt") and p.Enabled then
      local at = string.lower(tostring(p.ActionText or ""))
      if matcher(at) then
        local pp = promptPos(p)
        if pp then
          local d = (pp - root.Position).Magnitude
          if d < bestd then best, bestd, bestpos = p, d, pp end
        end
      end
    end
  end
  return best, bestpos
end
"""

FEATURES = []


def add(**kw):
    FEATURES.append(kw)


# ------------------------------------------------------------------ FARM
add(id="farm_auto_drops", type="toggle", tab="FARM", label="Auto-collect drops (Workspace.Drops)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_drops = task.spawn(function()
  while true do
    local h = hrp(); local drops = workspace:FindFirstChild("Drops")
    if h and drops then
      local best, bestd = nil, 1e9
      for _, d in ipairs(drops:GetChildren()) do
        local part = partOf(d)
        if part then
          local dist = (part.Position - h.Position).Magnitude
          if dist < bestd then bestd, best = dist, part end
        end
      end
      if best and bestd < 400 then h.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0)) end
    end
    task.wait(0.35 + math.random() * 0.2)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_drops then pcall(task.cancel, _G.RB_T_farm_drops) _G.RB_T_farm_drops = nil end")

add(id="farm_auto_chop", type="toggle", tab="FARM", label="Auto gather / chop (equip tool + swing + prompts)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_chop = task.spawn(function()
  local tick = 0
  while true do
    tick = tick + 1
    local c = char(); local h = hum()
    if h and c then
      local tool = h:FindFirstChildOfClass("Tool")
      if not tool then
        local bp = plr:FindFirstChild("Backpack")
        tool = bp and bp:FindFirstChildWhichIsA("Tool")
        if tool then pcall(function() h:EquipTool(tool) end) end
      end
      if tool then pcall(function() tool:Activate() end) end
      if tick % 3 == 0 then
        local p, pp = nearestPrompt(function(at)
          return at:find("chop") or at:find("gather") or at:find("harvest") or at:find("mine") or at:find("cut") or at:find("dig")
        end, 25)
        if p and pp then
          local r = hrp(); if r then r.CFrame = CFrame.new(pp + Vector3.new(0, 6, 0)) end
          firePrompt(p)
        end
      end
    end
    task.wait(0.45 + math.random() * 0.25)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_chop then pcall(task.cancel, _G.RB_T_farm_chop) _G.RB_T_farm_chop = nil end")

add(id="farm_auto_job", type="toggle", tab="FARM", label="Auto Job Board (teleport + pick job)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_job = task.spawn(function()
  while true do
    local p, pp = nearestPrompt(function(at) return at:find("pick a job") or at:find("job") end, 400)
    if p and pp then
      local r = hrp(); if r then r.CFrame = CFrame.new(pp + Vector3.new(0, 6, 0)) end
      task.wait(0.4)
      firePrompt(p)
    end
    task.wait(4)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_job then pcall(task.cancel, _G.RB_T_farm_job) _G.RB_T_farm_job = nil end")

add(id="farm_auto_collect_prompts", type="toggle", tab="FARM", label="Auto fire nearby prompts (collect / harvest)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_prompts = task.spawn(function()
  while true do
    local r = hrp()
    if r then
      for _, p in ipairs(workspace:GetDescendants()) do
        if p:IsA("ProximityPrompt") and p.Enabled and (p.MaxActivationDistance or 10) >= 1 then
          local pp = promptPos(p)
          if pp and (pp - r.Position).Magnitude < 14 then
            local at = string.lower(tostring(p.ActionText or ""))
            local ot = string.lower(tostring(p.ObjectText or ""))
            if at:find("collect") or at:find("pick") or at:find("take") or at:find("gather") or at:find("loot") or ot:find("drop") then
              firePrompt(p)
            end
          end
        end
      end
    end
    task.wait(0.8 + math.random() * 0.5)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_prompts then pcall(task.cancel, _G.RB_T_farm_prompts) _G.RB_T_farm_prompts = nil end")

add(id="farm_drop_esp", type="toggle", tab="FARM", label="ESP: drops (names + distance)",
    default=False,
    onEnable=COMMON + r"""
local gui = _G.RB_ESP_DROPS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_DropESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_DROPS = gui
end
local boxes = {}
local cam = workspace.CurrentCamera
_G.RB_C_farm_dropesp = game:GetService("RunService").RenderStepped:Connect(function()
  local drops = workspace:FindFirstChild("Drops")
  local n = 0
  local root = hrp(); local rp = root and root.Position
  if drops and cam then
    for _, d in ipairs(drops:GetChildren()) do
      if n >= 40 then break end
      local part = partOf(d)
      if part then
        local sp, on = cam:WorldToViewportPoint(part.Position)
        if on then
          n = n + 1
          local b = boxes[n]
          if not b then
            b = Instance.new("TextLabel"); b.Size = UDim2.fromOffset(120, 14)
            b.BackgroundTransparency = 1; b.TextColor3 = Color3.fromRGB(255, 140, 40)
            b.TextSize = 11; b.Font = Enum.Font.Code; b.TextStrokeTransparency = 0.4; b.Parent = gui
            boxes[n] = b
          end
          b.Visible = true
          b.Position = UDim2.new(0, sp.X - 60, 0, sp.Y - 7)
          local dist = rp and (part.Position - rp).Magnitude or 0
          b.Text = string.format("%s [%d]", tostring(d.Name), math.floor(dist + 0.5))
        end
      end
    end
  end
  for i = n + 1, #boxes do boxes[i].Visible = false end
end)
""",
    onDisable=r"if _G.RB_C_farm_dropesp then pcall(function() _G.RB_C_farm_dropesp:Disconnect() end) _G.RB_C_farm_dropesp = nil end if _G.RB_ESP_DROPS then pcall(function() _G.RB_ESP_DROPS:Destroy() end) _G.RB_ESP_DROPS = nil end")

# ------------------------------------------------------------------ COMBAT
add(id="combat_auto_swing", type="toggle", tab="COMBAT", label="Auto swing / attack (activate tool)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_swing = task.spawn(function()
  while true do
    local c = char(); local h = hum()
    if h and c then
      local tool = h:FindFirstChildOfClass("Tool")
      if not tool then
        local bp = plr:FindFirstChild("Backpack")
        tool = bp and bp:FindFirstChildWhichIsA("Tool")
        if tool then pcall(function() h:EquipTool(tool) end) end
      end
      if tool then pcall(function() tool:Activate() end) end
    end
    task.wait(0.3 + math.random() * 0.15)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_swing then pcall(task.cancel, _G.RB_T_combat_swing) _G.RB_T_combat_swing = nil end")

add(id="combat_killaura", type="toggle", tab="COMBAT", label="Kill aura (face + swing at nearby players)",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_aura = task.spawn(function()
  local plrs = game:GetService("Players")
  while true do
    local c = char(); local h = hum(); local r = hrp()
    if h and c and r then
      local best, bestd = nil, 16
      for _, p in ipairs(plrs:GetPlayers()) do
        if p ~= plr and p.Character then
          local pr = p.Character:FindFirstChild("HumanoidRootPart")
          local ph = p.Character:FindFirstChildOfClass("Humanoid")
          if pr and ph and ph.Health > 0 then
            local d = (pr.Position - r.Position).Magnitude
            if d < bestd then bestd, best = d, pr end
          end
        end
      end
      if best then
        local tool = h:FindFirstChildOfClass("Tool")
        if tool then pcall(function() tool:Activate() end) end
      end
    end
    task.wait(0.25 + math.random() * 0.1)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_aura then pcall(task.cancel, _G.RB_T_combat_aura) _G.RB_T_combat_aura = nil end")

add(id="combat_noclip", type="toggle", tab="COMBAT", label="Noclip",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_noclip = task.spawn(function()
  while true do
    local c = char()
    if c then
      for _, d in ipairs(c:GetDescendants()) do
        if d:IsA("BasePart") then pcall(function() d.CanCollide = false end) end
      end
    end
    task.wait(0.1)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_noclip then pcall(task.cancel, _G.RB_T_combat_noclip) _G.RB_T_combat_noclip = nil end")

add(id="combat_fly", type="toggle", tab="COMBAT", label="Fly (WASD + Space/Ctrl, CFrame)",
    default=False,
    onEnable=COMMON + r"""
local UIS = game:GetService("UserInputService")
_G.RB_T_combat_fly = task.spawn(function()
  while true do
    local c = char(); local r = hrp(); local h = hum()
    if r and c and h then
      h.PlatformStand = true
      local cam = workspace.CurrentCamera
      if cam then
        local move = Vector3.new(0, 0, 0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then move = move + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then move = move - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.new(0, 1, 0) end
        if move.Magnitude > 0 then
          local sp = tonumber(_G.RB_CFG_FLYSPEED) or 60
          r.CFrame = r.CFrame + move.Unit * sp * (1 / 60)
        end
      end
    end
    task.wait()
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_fly then pcall(task.cancel, _G.RB_T_combat_fly) _G.RB_T_combat_fly = nil end local p = game:GetService('Players').LocalPlayer local h = p.Character and p.Character:FindFirstChildOfClass('Humanoid') if h then h.PlatformStand = false end")

add(id="combat_flyspeed", type="slider", tab="COMBAT", label="Fly speed", min=20, max=300, step=10, default=60,
    onChange=r"_G.RB_CFG_FLYSPEED = _G.RB_LAST_VALUE")

add(id="combat_tp_player", type="button", tab="COMBAT", label="Teleport to nearest player",
    onClick=COMMON + r"""
local plrs = game:GetService("Players")
local root = hrp()
if root then
  local best, bestd = nil, 1e9
  for _, p in ipairs(plrs:GetPlayers()) do
    if p ~= plr and p.Character then
      local pr = p.Character:FindFirstChild("HumanoidRootPart")
      if pr then
        local d = (pr.Position - root.Position).Magnitude
        if d < bestd then bestd, best = d, pr end
      end
    end
  end
  if best then root.CFrame = CFrame.new(best.Position + Vector3.new(0, 4, 4)) end
end
""")

# ------------------------------------------------------------------ PLAYER
add(id="player_speed", type="slider", tab="PLAYER", label="Walk speed (Humanoid.WalkSpeed)", min=16, max=300, step=1, default=16,
    onChange=COMMON + r"""
local v = _G.RB_LAST_VALUE
_G.RB_CFG_SPEED = v
local h = hum()
if h then pcall(function() h.WalkSpeed = v end) end
""")

add(id="player_speedlock", type="toggle", tab="PLAYER", label="Speed lock (re-apply after respawn)", default=False,
    onEnable=COMMON + r"""
_G.RB_T_player_speedlock = task.spawn(function()
  while true do
    local v = tonumber(_G.RB_CFG_SPEED) or 16
    local h = hum()
    if h and math.abs(h.WalkSpeed - v) > 0.5 then pcall(function() h.WalkSpeed = v end) end
    task.wait(0.5)
  end
end)
""",
    onDisable=r"if _G.RB_T_player_speedlock then pcall(task.cancel, _G.RB_T_player_speedlock) _G.RB_T_player_speedlock = nil end")

add(id="player_jump", type="slider", tab="PLAYER", label="Jump power", min=50, max=500, step=5, default=50,
    onChange=COMMON + r"""
local v = _G.RB_LAST_VALUE
_G.RB_CFG_JUMP = v
local h = hum()
if h then pcall(function() h.UseJumpPower = true; h.JumpPower = v end) end
""")

add(id="player_tp_job", type="button", tab="PLAYER", label="Teleport: Job Board",
    onClick=COMMON + r"""
local r = hrp()
if r then r.CFrame = CFrame.new(-14968, 27510, -15646) end
""")

add(id="player_tp_craft", type="button", tab="PLAYER", label="Teleport: Crafting Table",
    onClick=COMMON + r"""
local r = hrp()
if r then r.CFrame = CFrame.new(-14033, 26482, -15254) end
""")

add(id="player_tp_townhall", type="button", tab="PLAYER", label="Teleport: Town Hall",
    onClick=COMMON + r"""
local r = hrp()
local th = workspace:FindFirstChild("TownHalls")
if th and r then
  local model = th:FindFirstChildWhichIsA("Model", true) or th:FindFirstChildWhichIsA("Model")
  local part = model and (model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true))
  if part then r.CFrame = CFrame.new(part.Position + Vector3.new(0, 12, 0)) end
end
""")

add(id="player_respawn", type="button", tab="PLAYER", label="Respawn (reset character)",
    onClick=COMMON + r"""
local h = hum()
if h then h.Health = 0 end
""")

add(id="player_antiafk", type="toggle", tab="PLAYER", label="Anti-AFK (tiny jiggle)", default=False,
    onEnable=COMMON + r"""
_G.RB_T_player_antiafk = task.spawn(function()
  while true do
    local r = hrp()
    if r then
      local cf = r.CFrame
      r.CFrame = cf * CFrame.new(0, 0.05, 0)
      task.wait(0.4)
      r.CFrame = cf
    end
    task.wait(25 + math.random() * 10)
  end
end)
""",
    onDisable=r"if _G.RB_T_player_antiafk then pcall(task.cancel, _G.RB_T_player_antiafk) _G.RB_T_player_antiafk = nil end")

# ------------------------------------------------------------------ MISC
add(id="misc_esp_players", type="toggle", tab="MISC", label="ESP: players (name + health)", default=False,
    onEnable=COMMON + r"""
local gui = _G.RB_ESP_PLAYERS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_PlayerESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_PLAYERS = gui
end
local boxes = {}
_G.RB_C_misc_espplayers = game:GetService("RunService").RenderStepped:Connect(function()
  local plrs = game:GetService("Players")
  local cam = workspace.CurrentCamera
  local n = 0
  if cam then
    for _, p in ipairs(plrs:GetPlayers()) do
      if p ~= plr and p.Character then
        local r = p.Character:FindFirstChild("HumanoidRootPart")
        local h = p.Character:FindFirstChildOfClass("Humanoid")
        if r and h then
          local head = r.Position + Vector3.new(0, 2, 0)
          local sp, on = cam:WorldToViewportPoint(head)
          if on then
            n = n + 1
            local b = boxes[n]
            if not b then
              b = Instance.new("TextLabel"); b.Size = UDim2.fromOffset(140, 16)
              b.BackgroundTransparency = 1; b.TextSize = 12; b.Font = Enum.Font.Code
              b.TextStrokeTransparency = 0.4; b.TextColor3 = Color3.fromRGB(255, 70, 50); b.Parent = gui
              boxes[n] = b
            end
            b.Visible = true
            b.Position = UDim2.new(0, sp.X - 70, 0, sp.Y - 8)
            local d = hrp() and (r.Position - hrp().Position).Magnitude or 0
            b.Text = string.format("%s %d [%d]", tostring(p.Name), math.floor(h.Health + 0.5), math.floor(d + 0.5))
          end
        end
      end
    end
  end
  for i = n + 1, #boxes do boxes[i].Visible = false end
end)
""",
    onDisable=r"if _G.RB_C_misc_espplayers then pcall(function() _G.RB_C_misc_espplayers:Disconnect() end) _G.RB_C_misc_espplayers = nil end if _G.RB_ESP_PLAYERS then pcall(function() _G.RB_ESP_PLAYERS:Destroy() end) _G.RB_ESP_PLAYERS = nil end")

add(id="misc_copy_pos", type="button", tab="MISC", label="Copy position to clipboard",
    onClick=COMMON + r"""
local r = hrp()
if r then
  local p = r.Position
  local text = string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
  if type(setclipboard) == "function" then pcall(setclipboard, text) else print(text) end
end
""")


def main():
    with open(FEATURES_FILE, "w", encoding="utf-8") as f:
        json.dump(FEATURES, f, ensure_ascii=False, indent=1)
    try:
        with open(COMMANDS, encoding="utf-8") as f:
            cmds = json.load(f)
        if not isinstance(cmds, list):
            cmds = []
    except Exception:
        cmds = []
    nid = max([int(c.get("id") or 0) for c in cmds] + [int(time.time())]) + 1
    cmds.append({"id": nid, "kind": "ui", "features": FEATURES})
    if len(cmds) > 500:
        cmds = cmds[-500:]
    tmp = COMMANDS + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(cmds, f, ensure_ascii=False)
    os.replace(tmp, COMMANDS)
    print("features:", len(FEATURES), "queued ui command id", nid)
    for t in ("FARM", "COMBAT", "PLAYER", "MISC"):
        print(" ", t, [f["id"] for f in FEATURES if f.get("tab") == t])


if __name__ == "__main__":
    main()
