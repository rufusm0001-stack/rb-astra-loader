"""make_features.py — builds the feature specs for the in-game panel and queues a `ui` command
into rb_commands.json (the file-backed command queue read by the executor)."""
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
  task.wait(math.clamp(tonumber(p.HoldDuration) or 0.05, 0.02, 0.4))
  pcall(function() if p.InputHoldEnd then p:InputHoldEnd() end end)
end
"""

REQUIRE_PN = r"""
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
"""

FEATURES = []


def add(**kw):
    FEATURES.append(kw)


def sect(tab, label):
    FEATURES.append({"id": "sec_" + label.lower().replace(" ", "_"), "type": "section", "tab": tab, "label": label})


# ------------------------------------------------------------------ FARM
sect("FARM", "Harvest")
add(id="farm_kind", type="dropdown", tab="FARM", label="Gather node kind",
    description="Which resource nodes to target",
    default="tree", options=["tree", "rock", "ore", "crystal", "fiber", "food", "crop", "All"],
    onChange=r"_G.RB_CFG_NODE_KIND = _G.RB_LAST_VALUE")

add(id="farm_auto_gather", type="toggle", tab="FARM", label="Auto gather nodes (hit / pick)",
    description="Teleports to nearest node of the selected kind and hits it",
    default=False,
    onEnable=COMMON + REQUIRE_PN + r"""
local function kindOk(kind)
  local want = _G.RB_CFG_NODE_KIND or "tree"
  return want == "All" or kind == tostring(want)
end
_G.RB_T_farm_gather = task.spawn(function()
  while true do
    local root = hrp()
    if root then
      local best, bestd = nil, 1e9
      for id, v in pairs(PN.live) do
        if v.node and kindOk(v.node.kind) then
          local d = (v.node.cf.Position - root.Position).Magnitude
          if d < bestd then bestd, best = d, v end
        end
      end
      if best then
        local node = best.node
        root.CFrame = CFrame.new(node.cf.Position + Vector3.new(0, 4, 0))
        task.wait(0.16)
        local kind = node.kind
        if kind == "tree" or kind == "rock" or kind == "ore" or kind == "crystal" then
          local ch = char()
          if ch and (tonumber(ch:GetAttribute("Carrying")) or 0) > 0 then
            pcall(function() Gather:FireServer("drop", true) end)
            task.wait(0.45)
          end
          local power = tonumber(_G.RB_CFG_HITPOWER) or 3
          pcall(function() Gather:FireServer("hit", node.id, power) end)
        else
          for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
              local at = string.lower(tostring(d.ActionText or ""))
              if (at:find("pick up") or at:find("pick berries") or at:find("harvest")) and not at:find("job") then firePrompt(d) break end
            end
          end
        end
        local delay = (tonumber(_G.RB_CFG_GATHER_DELAY) or 250) / 1000
        task.wait(delay + math.random() * 0.1)
      else
        task.wait(0.4)
      end
    else
      task.wait(0.3)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_gather then pcall(task.cancel, _G.RB_T_farm_gather) _G.RB_T_farm_gather = nil end")

add(id="farm_auto_prompts", type="toggle", tab="FARM", label="Auto fire nearby pick / harvest prompts",
    description="Berries, crops, reeds - fires Pick up / Pick berries / Harvest prompts near you",
    default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_prompts = task.spawn(function()
  while true do
    local r = hrp()
    if r then
      for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
          local at = string.lower(tostring(d.ActionText or ""))
          if (at:find("pick up") or at:find("pick berries") or at:find("harvest")) and not at:find("job") then
            local pp = promptPos(d)
            if pp and (pp - r.Position).Magnitude < 40 then
              r.CFrame = CFrame.new(pp + Vector3.new(0, 4, 0))
              task.wait(0.12)
              firePrompt(d)
            end
          end
        end
      end
    end
    task.wait(0.7 + math.random() * 0.4)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_prompts then pcall(task.cancel, _G.RB_T_farm_prompts) _G.RB_T_farm_prompts = nil end")

add(id="farm_gather_delay", type="slider", tab="FARM", label="Gather delay (ms)",
    description="Pause between hits", min=100, max=1000, step=50, default=250,
    onChange=r"_G.RB_CFG_GATHER_DELAY = _G.RB_LAST_VALUE")

add(id="farm_hit_power", type="slider", tab="FARM", label="Hit power arg",
    description="Third argument sent to Gather hit (1-20)", min=1, max=20, step=1, default=3,
    onChange=r"_G.RB_CFG_HITPOWER = _G.RB_LAST_VALUE")

sect("FARM", "Drops")
add(id="farm_drop_filter", type="dropdown", tab="FARM", label="Drops to collect",
    description="Only collect drops with this item name (or All)",
    default="All", options=["All", "Log", "Stick", "Stone", "IronOre", "BigStone", "Fiber", "Sapling", "Skull", "LootBag"],
    onChange=r"_G.RB_CFG_DROP_FILTER = _G.RB_LAST_VALUE")

add(id="farm_auto_drops", type="toggle", tab="FARM", label="Auto pick up drops",
    description="Teleport to nearest matching drop and take it",
    default=False,
    onEnable=COMMON + r"""
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
_G.RB_T_farm_drops = task.spawn(function()
  while true do
    local h = hrp(); local drops = workspace:FindFirstChild("Drops")
    local flt = _G.RB_CFG_DROP_FILTER or "All"
    if h and drops then
      local best, bestd = nil, 1e9
      for _, d in ipairs(drops:GetChildren()) do
        if flt == "All" or tostring(d.Name) == tostring(flt) then
          local part = partOf(d)
          if part then
            local dist = (part.Position - h.Position).Magnitude
            if dist < bestd then bestd, best = dist, part end
          end
        end
      end
      if best and bestd < 400 then
        h.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0))
        task.wait(0.12)
        pcall(function() Gather:FireServer("take", best) end)
        task.wait(0.22 + math.random() * 0.12)
      else
        task.wait(0.35)
      end
    else
      task.wait(0.3)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_drops then pcall(task.cancel, _G.RB_T_farm_drops) _G.RB_T_farm_drops = nil end")

add(id="farm_tp_drop", type="button", tab="FARM", label="Teleport to nearest selected drop",
    description="Uses the Drops to collect filter",
    onClick=COMMON + r"""
local h = hrp(); local drops = workspace:FindFirstChild("Drops")
local flt = _G.RB_CFG_DROP_FILTER or "All"
if h and drops then
  local best, bestd = nil, 1e9
  for _, d in ipairs(drops:GetChildren()) do
    if flt == "All" or tostring(d.Name) == tostring(flt) then
      local part = partOf(d)
      if part then
        local dist = (part.Position - h.Position).Magnitude
        if dist < bestd then bestd, best = dist, part end
      end
    end
  end
  if best then h.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0)) end
end
""")

sect("FARM", "Jobs")
add(id="farm_auto_job", type="toggle", tab="FARM", label="Auto Job Board (teleport + pick job)",
    description="Fires the nearest 'Pick a job' prompt", default=False,
    onEnable=COMMON + r"""
_G.RB_T_farm_job = task.spawn(function()
  while true do
    local target = nil
    for _, d in ipairs(workspace:GetDescendants()) do
      if d:IsA("ProximityPrompt") and d.Enabled then
        local at = string.lower(tostring(d.ActionText or ""))
        if at:find("pick a job") then target = d break end
      end
    end
    if target then
      local r = hrp()
      local pp = promptPos(target)
      if r and pp then r.CFrame = CFrame.new(pp + Vector3.new(0, 5, 0)) end
      task.wait(0.25)
      firePrompt(target)
    end
    task.wait(5)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_job then pcall(task.cancel, _G.RB_T_farm_job) _G.RB_T_farm_job = nil end")

# ------------------------------------------------------------------ COMBAT
sect("COMBAT", "Attacks")
add(id="combat_auto_swing", type="toggle", tab="COMBAT", label="Auto swing (equipped tool)",
    description="Activates the equipped tool and clicks only when the cursor is not over the panel", default=False,
    onEnable=COMMON + r"""
local UIS = game:GetService("UserInputService")
local function overWin()
  local ui = _G.RB_UI
  local win = ui and ui.api and ui.api.window
  if not win or not win.Parent then return false end
  local mp = UIS:GetMouseLocation()
  local ap, as = win.AbsolutePosition, win.AbsoluteSize
  return mp.X >= ap.X and mp.Y >= ap.Y and mp.X <= ap.X + as.X and mp.Y <= ap.Y + as.Y
end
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
      if tool then
        pcall(function() tool:Activate() end)
        if type(mouse1click) == "function" and not overWin() then pcall(mouse1click) end
      end
    end
    task.wait(0.3 + math.random() * 0.15)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_swing then pcall(task.cancel, _G.RB_T_combat_swing) _G.RB_T_combat_swing = nil end")

add(id="combat_auto_punch", type="toggle", tab="COMBAT", label="Auto punch (remote - no mouse clicks)",
    description="Fires the punch action directly; never clicks the UI", default=False,
    onEnable=COMMON + r"""
local AnimAction = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("AnimAction")
_G.RB_T_combat_punch = task.spawn(function()
  while true do
    pcall(function() if AnimAction then AnimAction:FireServer("PunchJab") end end)
    task.wait((tonumber(_G.RB_CFG_PUNCH_DELAY) or 180) / 1000)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_punch then pcall(task.cancel, _G.RB_T_combat_punch) _G.RB_T_combat_punch = nil end")

add(id="combat_punch_delay", type="slider", tab="COMBAT", label="Punch delay (ms)", min=80, max=600, step=20, default=180,
    onChange=r"_G.RB_CFG_PUNCH_DELAY = _G.RB_LAST_VALUE")

add(id="combat_killaura", type="toggle", tab="COMBAT", label="Kill aura (swing at nearby players)",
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

add(id="combat_ranged", type="toggle", tab="COMBAT", label="Ranged aimbot (spear / bow / guns)",
    description="Camera-aims the nearest player and activates the ranged tool", default=False,
    onEnable=COMMON + r"""
local plrs = game:GetService("Players")
local RS = game:GetService("RunService")
local function step()
  local cam = workspace.CurrentCamera
  local me = hrp()
  if not cam or not me then return end
  local range = tonumber(_G.RB_CFG_LOCK_RANGE) or 150
  local best, bestd = nil, range
  for _, p in ipairs(plrs:GetPlayers()) do
    if p ~= plr and p.Character then
      local pr = p.Character:FindFirstChild("HumanoidRootPart")
      local ph = p.Character:FindFirstChildOfClass("Humanoid")
      if pr and ph and ph.Health > 0 then
        local d = (pr.Position - me.Position).Magnitude
        if d < bestd then bestd, best = d, pr end
      end
    end
  end
  if best then
    pcall(function() cam.CFrame = CFrame.lookAt(cam.CFrame.Position, best.Position) end)
    local h = hum()
    local tool = h and h:FindFirstChildOfClass("Tool")
    if tool then
      local n = string.lower(tool.Name)
      if n:find("spear") or n:find("bow") or n:find("gun") or n:find("rifle") or n:find("shoulder") then
        if not _G.RB_RANGED_NEXT or os.clock() >= _G.RB_RANGED_NEXT then
          _G.RB_RANGED_NEXT = os.clock() + 0.45
          pcall(function() tool:Activate() end)
        end
      end
    end
  end
end
pcall(function() RS:UnbindFromRenderStep("rb_ranged") end)
RS:BindToRenderStep("rb_ranged", Enum.RenderPriority.Camera.Value + 1, step)
""",
    onDisable=r"pcall(function() game:GetService('RunService'):UnbindFromRenderStep('rb_ranged') end)")

add(id="combat_autolock", type="toggle", tab="COMBAT", label="Auto lock target (camera aim)",
    description="Rotates your CAMERA to keep the nearest player centred - does not move your character", default=False,
    onEnable=COMMON + r"""
local plrs = game:GetService("Players")
local RS = game:GetService("RunService")
local function step()
  local cam = workspace.CurrentCamera
  local me = hrp()
  if not cam or not me then return end
  local range = tonumber(_G.RB_CFG_LOCK_RANGE) or 150
  local best, bestd = nil, range
  for _, p in ipairs(plrs:GetPlayers()) do
    if p ~= plr and p.Character then
      local pr = p.Character:FindFirstChild("HumanoidRootPart")
      local ph = p.Character:FindFirstChildOfClass("Humanoid")
      if pr and ph and ph.Health > 0 then
        local d = (pr.Position - me.Position).Magnitude
        if d < bestd then bestd, best = d, pr end
      end
    end
  end
  if best then
    local eye = cam.CFrame.Position
    pcall(function() cam.CFrame = CFrame.lookAt(eye, best.Position) end)
  end
end
pcall(function() RS:UnbindFromRenderStep("rb_autolock") end)
RS:BindToRenderStep("rb_autolock", Enum.RenderPriority.Camera.Value + 1, step)
""",
    onDisable=r"pcall(function() game:GetService('RunService'):UnbindFromRenderStep('rb_autolock') end)")

add(id="combat_lockrange", type="slider", tab="COMBAT", label="Lock range", min=20, max=500, step=10, default=150,
    onChange=r"_G.RB_CFG_LOCK_RANGE = _G.RB_LAST_VALUE")

sect("COMBAT", "Movement")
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
STAT_LOOP = r"""
local plr = game:GetService("Players").LocalPlayer
local RS = game:GetService("RunService")
if not _G.RB_C_STATLOOP then
  _G.RB_C_STATLOOP = RS.Heartbeat:Connect(function()
    local c = plr.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then
      local sp = tonumber(_G.RB_CFG_SPEED)
      if sp and sp > 0 then h.WalkSpeed = sp end
      local jp = tonumber(_G.RB_CFG_JUMP)
      if jp and jp > 0 then h.UseJumpPower = true; h.JumpPower = jp end
    end
  end)
end
"""

sect("PLAYER", "Character")
add(id="player_speed", type="slider", tab="PLAYER", label="Walk speed", description="Enforced every frame", min=16, max=300, step=1, default=16,
    onChange=r"""
local v = _G.RB_LAST_VALUE
_G.RB_CFG_SPEED = v
""" + STAT_LOOP + r"""
local c = plr.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if h then h.WalkSpeed = v end
""")

add(id="player_jump", type="slider", tab="PLAYER", label="Jump power", description="Enforced every frame", min=50, max=500, step=5, default=50,
    onChange=r"""
local v = _G.RB_LAST_VALUE
_G.RB_CFG_JUMP = v
""" + STAT_LOOP + r"""
local c = plr.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if h then h.UseJumpPower = true; h.JumpPower = v end
""")

add(id="player_reset_stats", type="button", tab="PLAYER", label="Reset speed & jump",
    onClick=r"""
_G.RB_CFG_SPEED = 16
_G.RB_CFG_JUMP = 50
local p = game:GetService("Players").LocalPlayer
local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
if h then h.WalkSpeed = 16; h.JumpPower = 50 end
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

add(id="player_cframe_speed", type="toggle", tab="PLAYER", label="CFrame walk speed (bypass)",
    description="Moves your root by CFrame each frame while you hold a move key", default=False,
    onEnable=COMMON + r"""
local RS = game:GetService("RunService")
if _G.RB_C_cframewalk then pcall(function() _G.RB_C_cframewalk:Disconnect() end) end
_G.RB_C_cframewalk = RS.Heartbeat:Connect(function(dt)
  local h = hum(); local r = hrp()
  if h and r then
    local md = h.MoveDirection
    local sp = tonumber(_G.RB_CFG_CFWALK) or 80
    if md and md.Magnitude > 0.01 then
      r.CFrame = r.CFrame + md.Unit * sp * dt
    end
  end
end)
""",
    onDisable=r"if _G.RB_C_cframewalk then pcall(function() _G.RB_C_cframewalk:Disconnect() end) _G.RB_C_cframewalk = nil end")

add(id="player_cframe_value", type="slider", tab="PLAYER", label="CFrame walk speed", min=16, max=400, step=2, default=80,
    onChange=r"_G.RB_CFG_CFWALK = _G.RB_LAST_VALUE")

add(id="player_infjump", type="toggle", tab="PLAYER", label="Infinite jump",
    description="Auto-jumps whenever you press jump", default=False,
    onEnable=COMMON + r"""
local UIS = game:GetService("UserInputService")
if _G.RB_C_infjump then pcall(function() _G.RB_C_infjump:Disconnect() end) end
_G.RB_C_infjump = UIS.JumpRequest:Connect(function()
  local h = hum()
  if h then pcall(function() h.Jump = true end) end
end)
""",
    onDisable=r"if _G.RB_C_infjump then pcall(function() _G.RB_C_infjump:Disconnect() end) _G.RB_C_infjump = nil end")

add(id="player_drop_carry", type="button", tab="PLAYER", label="Drop carried items (arms full fix)",
    description="Fires Gather drop so you can chop again",
    onClick=r"""
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
pcall(function() Gather:FireServer("drop", true) end)
""")

add(id="player_copy_pos", type="button", tab="PLAYER", label="Copy position to clipboard",
    onClick=COMMON + r"""
local r = hrp()
if r then
  local p = r.Position
  local text = string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
  if type(setclipboard) == "function" then pcall(setclipboard, text) else print(text) end
end
""")

# ------------------------------------------------------------------ BUILD
sect("BUILD", "Auto feed")
add(id="build_filter", type="dropdown", tab="BUILD", label="Build site filter",
    description="Only feed sites whose prompt mentions this", default="All",
    options=["All", "Banner", "Statue", "Cruiser", "Forge", "Campfire", "Ship", "Turret", "House"],
    onChange=r"_G.RB_CFG_BUILD_FILTER = _G.RB_LAST_VALUE")

add(id="build_mine", type="toggle", tab="BUILD", label="Only my sites (Owner = me)", default=False,
    onEnable=r"_G.RB_CFG_BUILD_MINE = true",
    onDisable=r"_G.RB_CFG_BUILD_MINE = false")

add(id="build_auto_feed", type="toggle", tab="BUILD", label="Auto complete build sites",
    description="Watches 'Add materials / Add log / Feed' prompts, collects what the text says it needs, teleports and feeds it",
    default=False,
    onEnable=COMMON + REQUIRE_PN + r"""
local function siteOwnerOk(prompt)
  if not _G.RB_CFG_BUILD_MINE then return true end
  local anc = prompt
  for _ = 1, 6 do
    anc = anc.Parent
    if not anc then break end
    local o = anc:GetAttribute("Owner")
    if o ~= nil then return o == plr.UserId end
  end
  return true
end
local function findSite()
  local flt = _G.RB_CFG_BUILD_FILTER or "All"
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") and d.Enabled then
      local at = string.lower(tostring(d.ActionText or ""))
      if at:find("add materials") or at:find("add log") or at:find("feed") then
        local obj = tostring(d.ObjectText or "")
        if flt == "All" or string.find(string.lower(obj), string.lower(flt), 1, true) then
          if siteOwnerOk(d) then return d end
        end
      end
    end
  end
end
local function itemKind(item)
  local s = string.lower(item or "")
  if s:find("log") or s:find("wood") or s:find("stick") or s:find("timber") then return "tree" end
  if s:find("stone") or s:find("rock") then return "rock" end
  if s:find("ore") or s:find("iron") or s:find("copper") or s:find("steel") then return "ore" end
  if s:find("fiber") or s:find("cloth") or s:find("reed") then return "fiber" end
  if s:find("crystal") then return "crystal" end
end
_G.RB_T_build_feed = task.spawn(function()
  while true do
    local root = hrp()
    local prompt = findSite()
    if root and prompt then
      local obj = tostring(prompt.ObjectText or "")
      local needItem = string.match(obj, "needs%s+%d+%s+(.+)")
      if needItem then needItem = string.gsub(needItem, "%s+$", "") end
      local took = false
      local drops = workspace:FindFirstChild("Drops")
      if drops and needItem then
        for _, d in ipairs(drops:GetChildren()) do
          if string.find(string.lower(tostring(d.Name)), string.lower(needItem), 1, true) then
            local part = partOf(d)
            if part then
              root.CFrame = CFrame.new(part.Position + Vector3.new(0, 3, 0))
              task.wait(0.12)
              pcall(function() Gather:FireServer("take", part) end)
              took = true
              break
            end
          end
        end
      end
      if not took and needItem then
        local kind = itemKind(needItem)
        if kind then
          local best, bestd = nil, 1e9
          for id, v in pairs(PN.live) do
            if v.node and v.node.kind == kind then
              local d = (v.node.cf.Position - root.Position).Magnitude
              if d < bestd then bestd, best = d, v end
            end
          end
          if best then
            root.CFrame = CFrame.new(best.node.cf.Position + Vector3.new(0, 4, 0))
            task.wait(0.15)
            pcall(function() Gather:FireServer("hit", best.node.id, tonumber(_G.RB_CFG_HITPOWER) or 3) end)
          end
        end
      end
      local pp = promptPos(prompt)
      if pp then
        root.CFrame = CFrame.new(pp + Vector3.new(0, 3, 0))
        task.wait(0.15)
        firePrompt(prompt)
      end
      task.wait(0.35)
    else
      task.wait(0.6)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_build_feed then pcall(task.cancel, _G.RB_T_build_feed) _G.RB_T_build_feed = nil end")

add(id="build_prompts", type="toggle", tab="BUILD", label="Auto fire nearby build prompts",
    description="Fires Craft tools / Building plans / Smelt / Hammer prompts when close", default=False,
    onEnable=COMMON + r"""
_G.RB_T_build_prompts = task.spawn(function()
  while true do
    local r = hrp()
    if r then
      for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
          local at = string.lower(tostring(d.ActionText or ""))
          if at:find("craft") or at:find("building plans") or at:find("smelt") or at:find("hammer") then
            local pp = promptPos(d)
            if pp and (pp - r.Position).Magnitude < 25 then
              firePrompt(d)
            end
          end
        end
      end
    end
    task.wait(1.2 + math.random() * 0.5)
  end
end)
""",
    onDisable=r"if _G.RB_T_build_prompts then pcall(task.cancel, _G.RB_T_build_prompts) _G.RB_T_build_prompts = nil end")

# ------------------------------------------------------------------ TRAITS
sect("TRAITS", "Life reroll")
add(id="traits_slot1", type="dropdown", tab="TRAITS", label="Trait goal 1  (Ignore = grey / no care)",
    description="Need at least one trait of this tier", default="Legendary",
    options=["Ignore", "Rare", "Epic", "Legendary", "Mythic"],
    onChange=r"_G.RB_CFG_SLOT1 = _G.RB_LAST_VALUE")
add(id="traits_slot2", type="dropdown", tab="TRAITS", label="Trait goal 2  (Ignore = grey / no care)",
    description="Second required trait tier", default="Ignore",
    options=["Ignore", "Rare", "Epic", "Legendary", "Mythic"],
    onChange=r"_G.RB_CFG_SLOT2 = _G.RB_LAST_VALUE")
add(id="traits_slot3", type="dropdown", tab="TRAITS", label="Trait goal 3  (Ignore = grey / no care)",
    description="Third required trait tier", default="Ignore",
    options=["Ignore", "Rare", "Epic", "Legendary", "Mythic"],
    onChange=r"_G.RB_CFG_SLOT3 = _G.RB_LAST_VALUE")

add(id="traits_reroll", type="toggle", tab="TRAITS", label="Auto reroll life until trait goals pass",
    description="Checks the 3 trait goals against the spin traits of the life; else Respawn -> ENTER -> repeat", default=False,
    onEnable=r"""
local plr = game:GetService("Players").LocalPlayer
local Remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
local Respawn = Remotes:WaitForChild("Respawn")
local STM = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("SpinTraits"))
local TIER_ORDER = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6 }
local traitTier = {}
for _, t in ipairs(STM.LIST or {}) do traitTier[t.id] = t.tier end
local function findBtn(want)
  local pg = plr:FindFirstChild("PlayerGui")
  local mm = pg and pg:FindFirstChild("MainMenu")
  if not mm then return nil end
  for _, d in ipairs(mm:GetDescendants()) do
    if d:IsA("TextButton") and d.Visible then
      local t = string.gsub(tostring(d.Text or ""), "%s+", "")
      if t == want then return d end
    end
  end
end
local function waitSpawnTimer()
  local now = os.time()
  local latest = 0
  for k, v in pairs(plr:GetAttributes()) do
    if type(k) == "string" and string.sub(k, 1, 9) == "SpawnWait" and type(v) == "number" and v > latest then latest = v end
  end
  if latest > now then task.wait(math.min(latest - now + 1, 120)) end
end
local function clickBtn(name)
  local b = findBtn(name)
  if not b then return false end
  local ok = pcall(function() firesignal(b.Activated) end)
  if ok then return true end
  if type(mousemoveabs) == "function" and type(mouse1click) == "function" then
    local pos = b.AbsolutePosition + b.AbsoluteSize / 2
    pcall(function() mousemoveabs(pos.X, pos.Y) end)
    task.wait(0.15)
    pcall(mouse1click)
    return true
  end
  return false
end
local function spinTiers(c)
  local raw = tostring(c:GetAttribute("SpinTraits") or "")
  local tiers = {}
  for w in string.gmatch(raw, "[^,%s;]+") do
    local id = string.gsub(w, "%+$", "")
    tiers[#tiers + 1] = traitTier[id] or "Common"
  end
  return tiers
end
local function goalPass(c)
  local reqs = {}
  local defaults = { "Legendary", "Ignore", "Ignore" }
  for i, key in ipairs({ "RB_CFG_SLOT1", "RB_CFG_SLOT2", "RB_CFG_SLOT3" }) do
    local v = _G[key]
    if v == nil then v = defaults[i] end
    if v and v ~= "Ignore" and v ~= "Any" then reqs[#reqs + 1] = v end
  end
  if #reqs == 0 then return true, "no goals (keeping)" end
  table.sort(reqs, function(a, b) return (TIER_ORDER[a] or 0) > (TIER_ORDER[b] or 0) end)
  local avail = spinTiers(c)
  for _, req in ipairs(reqs) do
    local found = nil
    for i, v in ipairs(avail) do
      if (TIER_ORDER[v] or 0) >= (TIER_ORDER[req] or 0) then found = i break end
    end
    if not found then
      return false, "need " .. table.concat(reqs, "+") .. ", have [" .. table.concat(avail, ",") .. "]"
    end
    table.remove(avail, found)
  end
  return true, "goals passed"
end
_G.RB_T_traits_reroll = task.spawn(function()
  while true do
    local c = plr.Character
    local inMenu = plr:GetAttribute("InMenu")
    if c and not inMenu then
      local ok, why = goalPass(c)
      if ok then
        if type(_G.RB.log) == "function" then _G.RB.log("reroll: " .. why .. " - keeping") end
        break
      end
      if type(_G.RB.log) == "function" then _G.RB.log("reroll: " .. why .. " - back to menu") end
      pcall(function() Respawn:FireServer() end)
      task.wait(2.5)
    else
      waitSpawnTimer()
      if not clickBtn("ENTER") then clickBtn("PLAY") task.wait(1) clickBtn("ENTER") end
      for _ = 1, 24 do
        if plr.Character and not plr:GetAttribute("InMenu") then break end
        task.wait(0.5)
      end
      if not (plr.Character and not plr:GetAttribute("InMenu")) then
        clickBtn("ENTER")
        task.wait(2)
      end
      task.wait(1)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_traits_reroll then pcall(task.cancel, _G.RB_T_traits_reroll) _G.RB_T_traits_reroll = nil end")

sect("TRAITS", "Spin")
add(id="traits_tier", type="dropdown", tab="TRAITS", label="Auto-spin stop tier",
    description="Stop auto spin at this tier or better", default="Epic",
    options=["Epic", "Legendary", "Mythic"],
    onChange=r"_G.RB_CFG_TIER = _G.RB_LAST_VALUE")

add(id="traits_auto_spin", type="toggle", tab="TRAITS", label="Auto spin traits (game auto-spin)",
    description="Uses SpinTraits auto mode until the selected tier", default=False,
    onEnable=r"""
local ST = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("SpinTraits")
ST:FireServer("auto", true, _G.RB_CFG_TIER or "Epic")
""",
    onDisable=r"""
local ST = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("SpinTraits")
pcall(function() ST:FireServer("auto", false) end)
""")

add(id="traits_spin_spam", type="toggle", tab="TRAITS", label="Spin spam (single spin loop)",
    description="Fires SpinTraits spin repeatedly", default=False,
    onEnable=r"""
local ST = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("SpinTraits")
_G.RB_T_traits_spin = task.spawn(function()
  while true do
    pcall(function() ST:FireServer("spin") end)
    task.wait((tonumber(_G.RB_CFG_SPIN_DELAY) or 500) / 1000 + math.random() * 0.1)
  end
end)
""",
    onDisable=r"if _G.RB_T_traits_spin then pcall(task.cancel, _G.RB_T_traits_spin) _G.RB_T_traits_spin = nil end")

add(id="traits_spin_delay", type="slider", tab="TRAITS", label="Spin spam delay (ms)", min=200, max=2000, step=100, default=500,
    onChange=r"_G.RB_CFG_SPIN_DELAY = _G.RB_LAST_VALUE")

# ------------------------------------------------------------------ GEAR
sect("GEAR", "Tier loadout")
GEAR_TIER_OPTIONS = [
    "Tier 1 (Stone Axe, Pickaxe, Spear, Wooden Armour)",
    "Tier 2 (Copper/Iron Axe, Pickaxe, Sword, Spear, Armour)",
    "Tier 3 (Crystal/Starmetal Axe, Pickaxe, Sword, Blade, Armour)",
]
add(id="gear_tier", type="dropdown", tab="GEAR", label="Gear tier (items in brackets)",
    description="Pick the loadout tier to equip / farm",
    default=GEAR_TIER_OPTIONS[0], options=GEAR_TIER_OPTIONS,
    onChange=r"_G.RB_CFG_GEAR_TIER = _G.RB_LAST_VALUE")

add(id="gear_help", type="button", tab="GEAR", label="Tier item help (logs full list)",
    onClick=r"""
local lines = {
  "Tier 1: Stone Axe, Stone Pickaxe, Throwing Spear, Wooden Helmet, Wooden Chestplate (Stick/Stone/Rope)",
  "Tier 2: Copper/Iron Axe + Pickaxe, Iron Spear/Sword, Copper/Iron Helmet + Chestplate, Iron Chainmail (Ingots + Rope)",
  "Tier 3: Crystal Axe/Pickaxe, Starmetal Axe/Pickaxe/Sword/Riftblade, Starmetal Helmet/Chestplate (IronIngot/SteelIngot + CrystalShard + PowerCell)",
  "Stations: Tools -> Crafting Table, Weapons/Armour -> Blacksmith (stage 3 needs Lv 2 bench), ingots -> Forge Smelt + Anvil Hammer",
}
for _, ln in ipairs(lines) do
  if type(_G.RB.log) == "function" then _G.RB.log(ln) end
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Gear tiers", Text = ln, Duration = 6 })
  end)
end
""")

GEAR_TIERS_CODE = r"""
local plr = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local Items = require(RS.Shared:WaitForChild("Items"))
local defs = Items.def or Items
local Gather = RS:WaitForChild("Remotes"):WaitForChild("Gather")
local PN = require(RS.Shared:WaitForChild("PlanetNodes"))
local TIERS = {
  ["Tier 1"] = { "StoneAxe", "StonePickaxe", "WoodenHelmet", "WoodenChestplate" },
  ["Tier 2"] = { "CopperAxe", "CopperPickaxe", "IronAxe", "IronPickaxe", "IronSpear", "IronSword", "CopperHelmet", "CopperChestplate", "IronChainmail", "IronHelmet", "IronChestplate" },
  ["Tier 3"] = { "CrystalAxe", "CrystalPickaxe", "SteelAxe", "SteelPickaxe", "SteelSword", "SteelBlade", "SteelHelmet", "SteelChestplate" },
}
local function tierKey()
  local s = tostring(_G.RB_CFG_GEAR_TIER or "Tier 1")
  for k in pairs(TIERS) do if string.sub(s, 1, #k) == k then return k end end
  return "Tier 1"
end
local function root() local c = plr.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = plr.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function norm(s) return string.lower(string.gsub(tostring(s or ""), "%s+", "")) end
local function nameFor(key) local d = defs[key]; return norm(d and d.name or key) end
local function hasItem(key)
  local nm = nameFor(key)
  local c = plr.Character
  local bp = plr:FindFirstChild("Backpack")
  for _, cont in ipairs({ c, bp }) do
    if cont then
      for _, t in ipairs(cont:GetChildren()) do
        if t:IsA("Tool") and string.find(norm(t.Name), nm, 1, true) then return true end
      end
    end
  end
  return false
end
local function tierNames(t)
  local names = {}
  for _, k in ipairs(TIERS[t] or {}) do names[#names + 1] = nameFor(k) end
  return names
end
local function isTierTool(name)
  local n = norm(name)
  for _, nm in ipairs(tierNames(tierKey())) do
    if string.find(n, nm, 1, true) or string.find(nm, n, 1, true) then return true end
  end
  return false
end
local function tpTo(prefix)
  local folder = workspace:FindFirstChild("Buildings") or workspace
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), prefix, 1, true) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      local r = root()
      if part and r then r.CFrame = CFrame.new(part.Position + Vector3.new(0, 5, 0)); task.wait(0.35); return m end
    end
  end
end
local function firePromptMatch(pat)
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") and d.Enabled and string.find(string.lower(tostring(d.ActionText or "")), pat, 1, true) then
      local par = d.Parent
      local pp = par and (par:IsA("BasePart") and par.Position or (par.FindFirstChildWhichIsA and par:FindFirstChildWhichIsA(par, "BasePart") and par:FindFirstChildWhichIsA(par, "BasePart").Position))
      local r = root()
      if pp and r then r.CFrame = CFrame.new(pp + Vector3.new(0, 4, 0)); task.wait(0.2) end
      if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d) else
        pcall(function() if d.InputHoldBegin then d:InputHoldBegin() end end)
        task.wait(math.clamp(tonumber(d.HoldDuration) or 0.05, 0.02, 0.4))
        pcall(function() if d.InputHoldEnd then d:InputHoldEnd() end end)
      end
      return true
    end
  end
  return false
end
local RAW_KIND = { Log = "tree", Stick = "tree", Stone = "rock", BigStone = "rock", Fiber = "fiber", IronOre = "ore", CopperOre = "ore", SteelOre = "ore", CrystalShard = "crystal" }
local function gatherRaw(name)
  local drops = workspace:FindFirstChild("Drops")
  if drops then
    for _, d in ipairs(drops:GetChildren()) do
      if string.find(string.lower(tostring(d.Name)), string.lower(name), 1, true) then
        local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
        local r = root()
        if part and r then
          r.CFrame = CFrame.new(part.Position + Vector3.new(0, 3, 0))
          task.wait(0.15)
          pcall(function() Gather:FireServer("take", part) end)
          task.wait(0.25)
          return true
        end
      end
    end
  end
  local kind = RAW_KIND[name]
  if kind then
    local r = root()
    local best, bestd = nil, 1e9
    for id, v in pairs(PN.live) do
      if v.node and v.node.kind == kind then
        local d = r and (v.node.cf.Position - r.Position).Magnitude or 0
        if d < bestd then bestd, best = d, v end
      end
    end
    if best and r then
      r.CFrame = CFrame.new(best.node.cf.Position + Vector3.new(0, 4, 0))
      task.wait(0.2)
      if kind == "tree" or kind == "rock" or kind == "ore" or kind == "crystal" then
        local c0 = plr.Character
        if c0 and (tonumber(c0:GetAttribute("Carrying")) or 0) > 0 then
          pcall(function() Gather:FireServer("drop", true) end)
          task.wait(0.45)
        end
        pcall(function() Gather:FireServer("hit", best.node.id, tonumber(_G.RB_CFG_HITPOWER) or 3) end)
      else
        firePromptMatch("pick berries")
        firePromptMatch("pick up")
        firePromptMatch("harvest")
      end
      task.wait(0.4)
      return true
    end
  end
  return false
end
local INGOT_ORE = { CopperIngot = "CopperOre", IronIngot = "IronOre", SteelIngot = "SteelOre" }
local ensureItem
ensureItem = function(key, depth)
  depth = depth or 0
  if depth > 4 or not key then return false end
  local def = defs[key] or {}
  if hasItem(key) then return true end
  if INGOT_ORE[key] then
    for _ = 1, 3 do gatherRaw(INGOT_ORE[key]) task.wait(0.1) end
    tpTo("forge")
    firePromptMatch("smelt")
    task.wait(0.7)
    firePromptMatch("hammer")
    task.wait(0.5)
    return hasItem(key)
  end
  if def.cost then
    for _, c in ipairs(def.cost) do
      local mat, qty = c[1], c[2] or 1
      for _ = 1, math.min(qty, 6) do
        if INGOT_ORE[mat] then ensureItem(mat, depth + 1)
        elseif defs[mat] and defs[mat].cost then ensureItem(mat, depth + 1)
        else gatherRaw(mat) end
        task.wait(0.12)
      end
    end
    local station = (def.at == "Smith") and "blacksmith" or "craftingtable"
    if def.tab == "Tools" or def.at == nil then station = "craftingtable" end
    local model = tpTo(station)
    local needLv = def.smith or def.stage
    if needLv then
      local lv = 0
      local folder = workspace:FindFirstChild("Buildings")
      if folder then
        for _, m in ipairs(folder:GetChildren()) do
          if string.find(string.lower(m.Name), station, 1, true) then lv = tonumber(m:GetAttribute("Level")) or lv end
        end
      end
      if lv < needLv then
        if type(_G.RB.log) == "function" then _G.RB.log(("%s needs Lv %d %s (have Lv %d) - upgrade the bench first"):format(key, needLv, station, lv)) end
      end
    end
    pcall(function() Gather:FireServer("craft", key) end)
    task.wait(0.8)
    return hasItem(key)
  end
  gatherRaw(key)
  return hasItem(key)
end
"""

add(id="gear_auto_equip", type="toggle", tab="GEAR", label="Auto equip tier weapon/tool",
    description="Keeps a tool from the selected tier equipped", default=False,
    onEnable=GEAR_TIERS_CODE + r"""
_G.RB_T_gear_equip = task.spawn(function()
  while true do
    local c = plr.Character; local h = hum()
    if h and c then
      local cur = h:FindFirstChildOfClass("Tool")
      if not (cur and isTierTool(cur.Name)) then
        local bp = plr:FindFirstChild("Backpack")
        local pick = nil
        if bp then
          for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and isTierTool(t.Name) then pick = t break end
          end
        end
        if pick then pcall(function() h:EquipTool(pick) end) end
      end
    end
    task.wait(0.8)
  end
end)
""",
    onDisable=r"if _G.RB_T_gear_equip then pcall(task.cancel, _G.RB_T_gear_equip) _G.RB_T_gear_equip = nil end")

add(id="gear_auto_armor", type="toggle", tab="GEAR", label="Auto wear tier armour",
    description="Equips + activates armour from the selected tier", default=False,
    onEnable=GEAR_TIERS_CODE + r"""
_G.RB_T_gear_armor = task.spawn(function()
  while true do
    local c = plr.Character; local h = hum()
    if h and c then
      local bp = plr:FindFirstChild("Backpack")
      if bp then
        for _, t in ipairs(bp:GetChildren()) do
          if t:IsA("Tool") and isTierTool(t.Name) then
            local n = string.lower(t.Name)
            if string.find(n, "helmet", 1, true) or string.find(n, "chestplate", 1, true) or string.find(n, "chainmail", 1, true) or string.find(n, "vest", 1, true) or string.find(n, "hood", 1, true) or string.find(n, "suit", 1, true) then
              pcall(function() h:EquipTool(t) end)
              task.wait(0.25)
              pcall(function() t:Activate() end)
              task.wait(0.35)
            end
          end
        end
      end
    end
    task.wait(2.5)
  end
end)
""",
    onDisable=r"if _G.RB_T_gear_armor then pcall(task.cancel, _G.RB_T_gear_armor) _G.RB_T_gear_armor = nil end")

add(id="gear_auto_tier", type="toggle", tab="GEAR", label="Auto farm + craft selected tier gear",
    description="Gathers raw mats/nodes, smelts ingots, crafts intermediates and the tier items (logs progress; warns if a bench needs upgrading)", default=False,
    onEnable=GEAR_TIERS_CODE + r"""
_G.RB_T_gear_auto = task.spawn(function()
  local t = tierKey()
  if type(_G.RB.log) == "function" then _G.RB.log("gear auto: start " .. t) end
  for _, key in ipairs(TIERS[t] or {}) do
    local ok = ensureItem(key, 0)
    if type(_G.RB.log) == "function" then _G.RB.log("gear auto: " .. key .. " -> " .. (ok and "ok" or "not yet (need mats/bench)")) end
    task.wait(0.3)
  end
  if type(_G.RB.log) == "function" then _G.RB.log("gear auto: pass done " .. t) end
end)
""",
    onDisable=r"if _G.RB_T_gear_auto then pcall(task.cancel, _G.RB_T_gear_auto) _G.RB_T_gear_auto = nil end")

add(id="gear_craft_item", type="dropdown", tab="GEAR", label="Craft single item",
    description="Pick what to craft at a station", default="StoneAxe",
    options=["StoneAxe", "StonePickaxe", "WoodenHelmet", "WoodenChestplate", "CopperAxe", "CopperPickaxe", "IronAxe", "IronPickaxe", "IronSword", "IronChainmail", "IronHelmet", "IronChestplate", "SteelChestplate", "SteelHelmet"],
    onChange=r"_G.RB_CFG_CRAFT = _G.RB_LAST_VALUE")

add(id="gear_craft_now", type="button", tab="GEAR", label="Craft selected item (teleports to station)",
    onClick=COMMON + r"""
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
local item = _G.RB_CFG_CRAFT or "StoneAxe"
local tools = { StoneAxe = true, StonePickaxe = true, WoodenHelmet = true, WoodenChestplate = true }
local station = tools[item] and "craftingtable" or "blacksmith"
local folder = workspace:FindFirstChild("Buildings")
local target = nil
if folder then
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), station, 1, true) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if part then target = part break end
    end
  end
end
local r = hrp()
if target and r then
  r.CFrame = CFrame.new(target.Position + Vector3.new(0, 6, 0))
  task.wait(0.5)
end
pcall(function() Gather:FireServer("craft", item) end)
""")

# ------------------------------------------------------------------ TELEPORT
TP_FUNCTION = r"""
local plr = game:GetService("Players").LocalPlayer
local function teleportToPos(pos)
  local c = plr.Character
  local r = c and c:FindFirstChild("HumanoidRootPart")
  if r and pos then r.CFrame = CFrame.new(pos + Vector3.new(0, 6, 0)) end
end
local function findBuilding(prefix, folderName)
  local folder = workspace:FindFirstChild(folderName or "Buildings") or workspace
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), prefix, 1, true) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if part then return part end
    end
  end
end
local function tpBuilding(prefix, folderName)
  local part = findBuilding(prefix, folderName)
  if part then teleportToPos(part.Position) end
end
"""

sect("TELEPORT", "Buildings")
for fid, label, prefix, folder in [
    ("tp_job", "Job Board", "jobboard", "Buildings"),
    ("tp_craft", "Crafting Table", "craftingtable", "Buildings"),
    ("tp_btable", "Building Table", "buildingtable", "Buildings"),
    ("tp_forge", "Forge", "forge", "Buildings"),
    ("tp_blacksmith", "Blacksmith", "blacksmith", "Buildings"),
    ("tp_campfire", "Campfire", "campfire", "Buildings"),
    ("tp_shipyard", "Shipyard", "shipyard", "Buildings"),
    ("tp_townhall", "Town Hall", "townhall", "TownHalls"),
]:
    add(id=fid, type="button", tab="TELEPORT", label="Teleport: " + label,
        onClick=TP_FUNCTION + 'tpBuilding("%s", "%s")\n' % (prefix, folder))

sect("TELEPORT", "Coordinates")
add(id="tp_job_coord", type="button", tab="TELEPORT", label="Teleport: Job Board coords",
    onClick=TP_FUNCTION + "teleportToPos(Vector3.new(-14968, 27504, -15646))\n")
add(id="tp_craft_coord", type="button", tab="TELEPORT", label="Teleport: Crafting Table coords",
    onClick=TP_FUNCTION + "teleportToPos(Vector3.new(-14033, 26476, -15254))\n")
add(id="tp_drop_any", type="button", tab="TELEPORT", label="Teleport: nearest drop (any)",
    onClick=COMMON + r"""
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
  if best then h.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0)) end
end
""")

# ------------------------------------------------------------------ ESP
ESP_COMMON = r"""
local plr = game:GetService("Players").LocalPlayer
local function hrp() local c = plr.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local COLORS = {
  Red = Color3.fromRGB(255, 60, 50), Orange = Color3.fromRGB(255, 140, 50), Gold = Color3.fromRGB(255, 210, 80),
  White = Color3.fromRGB(255, 255, 255), Cyan = Color3.fromRGB(90, 220, 255), Purple = Color3.fromRGB(200, 100, 255),
}
local KIND_COLORS = {
  tree = Color3.fromRGB(255, 170, 60), rock = Color3.fromRGB(200, 200, 210),
  ore = Color3.fromRGB(110, 200, 255), crystal = Color3.fromRGB(255, 90, 255),
  fiber = Color3.fromRGB(160, 255, 120), food = Color3.fromRGB(255, 90, 90), crop = Color3.fromRGB(255, 230, 90),
}
local function nameColor(name)
  local h = 0
  for i = 1, #name do h = (h * 31 + string.byte(name, i)) % 360 end
  return Color3.fromHSV(h / 360, 0.75, 1)
end
local function espColor(name)
  if _G.RB_CFG_ESP_RAINBOW then
    return Color3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1)
  end
  if name and _G.RB_CFG_ESP_ITEMCOLORS ~= false then return nameColor(tostring(name)) end
  return COLORS[_G.RB_CFG_ESP_COLOR or "Red"] or COLORS.Red
end
local function espRange()
  return tonumber(_G.RB_CFG_ESP_RANGE) or 600
end
"""

sect("ESP", "Targets")
add(id="esp_players", type="toggle", tab="ESP", label="ESP: players (glow + box + skeleton + health)",
    description="Highlight through walls + box fitted to full body + skeleton lines + health bar + name", default=False,
    onEnable=ESP_COMMON + r"""
local gui = _G.RB_ESP_PLAYERS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_PlayerESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_PLAYERS = gui
end
local slots = {}
local function mkLine()
  local f = Instance.new("Frame"); f.BackgroundColor3 = Color3.fromRGB(255, 255, 255); f.BorderSizePixel = 0
  f.AnchorPoint = Vector2.new(0.5, 0.5); f.Visible = false; f.Parent = gui; f.ZIndex = 5
  return f
end
local function makeSlot()
  local holder = Instance.new("Frame"); holder.BackgroundTransparency = 1; holder.Visible = false; holder.Parent = gui; holder.ZIndex = 2
  local fill = Instance.new("Frame"); fill.Size = UDim2.fromScale(1, 1); fill.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  fill.BackgroundTransparency = 0.75; fill.BorderSizePixel = 0; fill.Parent = holder; fill.ZIndex = 2
  local bx = Instance.new("Frame"); bx.BackgroundTransparency = 1; bx.Size = UDim2.fromScale(1, 1); bx.BorderSizePixel = 0; bx.Parent = holder; bx.ZIndex = 3
  local st = Instance.new("UIStroke"); st.Thickness = 1.6; st.Transparency = 0.05; st.Parent = bx
  local barBg = Instance.new("Frame"); barBg.Size = UDim2.new(0, 3, 1, 0); barBg.Position = UDim2.new(0, -6, 0, 0)
  barBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20); barBg.BorderSizePixel = 0; barBg.Parent = holder; barBg.ZIndex = 3
  local bar = Instance.new("Frame"); bar.Size = UDim2.new(1, 0, 1, 0); bar.AnchorPoint = Vector2.new(0, 1)
  bar.Position = UDim2.new(0, 0, 1, 0); bar.BackgroundColor3 = Color3.fromRGB(80, 230, 90); bar.BorderSizePixel = 0; bar.Parent = barBg
  local tag = Instance.new("TextLabel"); tag.BackgroundTransparency = 1; tag.Size = UDim2.new(1, 140, 0, 16)
  tag.Position = UDim2.new(0.5, -70, 0, -18); tag.TextSize = 12; tag.Font = Enum.Font.GothamBold
  tag.TextStrokeTransparency = 0.3; tag.Parent = holder; tag.ZIndex = 4
  local lines = {}
  for i = 1, 6 do lines[i] = mkLine() end
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.72; hl.OutlineTransparency = 0; hl.Parent = gui; hl.Enabled = false
  return { holder = holder, fill = fill, bx = bx, st = st, bar = bar, tag = tag, lines = lines, hl = hl, char = nil }
end
local function lineBetween(f, a, b, color)
  if not a or not b then f.Visible = false return end
  local dx, dy = b.X - a.X, b.Y - a.Y
  local len = math.sqrt(dx * dx + dy * dy)
  if len < 2 then f.Visible = false return end
  f.Visible = true
  f.Position = UDim2.new(0, (a.X + b.X) / 2, 0, (a.Y + b.Y) / 2)
  f.Size = UDim2.fromOffset(len, 2)
  f.Rotation = math.deg(math.atan2(dy, dx))
  f.BackgroundColor3 = color
end
local function bboxScreen(cam, char)
  local minX, maxX, minY, maxY = math.huge, -math.huge, math.huge, -math.huge
  local any = false
  for _, part in ipairs(char:GetDescendants()) do
    if part:IsA("BasePart") and part.Transparency < 1 then
      local cf, sz = part.CFrame, part.Size
      for _, sx in ipairs({ -0.5, 0.5 }) do
        for _, sy in ipairs({ -0.5, 0.5 }) do
          for _, szn in ipairs({ -0.5, 0.5 }) do
            local w = cf * Vector3.new(sx * sz.X, sy * sz.Y, szn * sz.Z)
            local sp, on = cam:WorldToViewportPoint(w)
            if sp.Z > 0 and on then
              any = true
              if sp.X < minX then minX = sp.X end
              if sp.X > maxX then maxX = sp.X end
              if sp.Y < minY then minY = sp.Y end
              if sp.Y > maxY then maxY = sp.Y end
            end
          end
        end
      end
    end
  end
  if not any then return nil end
  return minX, minY, maxX, maxY
end
_G.RB_C_esp_players = game:GetService("RunService").RenderStepped:Connect(function()
  local plrs = game:GetService("Players")
  local cam = workspace.CurrentCamera
  local me = hrp()
  local n = 0
  local fillT = 1 - math.clamp(tonumber(_G.RB_CFG_ESP_FILL) or 0.25, 0, 0.95)
  local skelOn = _G.RB_CFG_ESP_SKEL ~= false
  local range = espRange()
  if cam then
    for _, p in ipairs(plrs:GetPlayers()) do
      if p ~= plr and p.Character then
        local r = p.Character:FindFirstChild("HumanoidRootPart")
        local h = p.Character:FindFirstChildOfClass("Humanoid")
        local dist = me and r and (r.Position - me.Position).Magnitude or 0
        if r and h and h.Health > 0 and dist <= range then
          local minX, minY, maxX, maxY = bboxScreen(cam, p.Character)
          if minX then
            n = n + 1
            local it = slots[n]
            if not it then it = makeSlot(); slots[n] = it end
            local color = espColor(p.Name)
            local w, bh = maxX - minX, maxY - minY
            it.holder.Visible = true
            it.holder.Position = UDim2.new(0, minX, 0, minY)
            it.holder.Size = UDim2.fromOffset(w, bh)
            it.fill.BackgroundTransparency = fillT
            it.st.Color = color
            it.tag.TextColor3 = color
            it.tag.Text = string.format("%s %d [%d]", tostring(p.Name), math.floor(h.Health + 0.5), math.floor(dist + 0.5))
            local ratio = math.clamp(h.Health / math.max(h.MaxHealth, 1), 0, 1)
            it.bar.Size = UDim2.new(1, 0, ratio, 0)
            if it.hl.Adornee ~= p.Character then it.hl.Adornee = p.Character end
            it.hl.Enabled = true
            it.hl.FillColor = color
            it.hl.OutlineColor = color
            local L = it.lines
            if skelOn then
              local function sp(name)
                local part = p.Character:FindFirstChild(name)
                if part and part:IsA("BasePart") then
                  local sv, on = cam:WorldToViewportPoint(part.Position)
                  if sv.Z > 0 and on then return sv end
                end
              end
              local head = sp("Head")
              local torso = sp("UpperTorso") or sp("Torso") or sp("LowerTorso")
              local la = sp("LeftUpperArm") or sp("Left Arm")
              local ra = sp("RightUpperArm") or sp("Right Arm")
              local ll = sp("LeftUpperLeg") or sp("Left Leg")
              local rl = sp("RightUpperLeg") or sp("Right Leg")
              lineBetween(L[1], head, torso, color)
              lineBetween(L[2], torso, la, color)
              lineBetween(L[3], torso, ra, color)
              lineBetween(L[4], torso, ll, color)
              lineBetween(L[5], torso, rl, color)
              L[6].Visible = false
            else
              for _, ln in ipairs(L) do ln.Visible = false end
            end
          end
        end
      end
    end
  end
  for i = n + 1, #slots do
    slots[i].holder.Visible = false
    slots[i].hl.Enabled = false
    for _, ln in ipairs(slots[i].lines) do ln.Visible = false end
  end
end)
""",
    onDisable=r"if _G.RB_C_esp_players then pcall(function() _G.RB_C_esp_players:Disconnect() end) _G.RB_C_esp_players = nil end if _G.RB_ESP_PLAYERS then pcall(function() _G.RB_ESP_PLAYERS:Destroy() end) _G.RB_ESP_PLAYERS = nil end")

add(id="esp_drops", type="toggle", tab="ESP", label="ESP: drops (glow through walls + names)",
    description="Highlight glow on drops with name + distance label; per-item colours", default=False,
    onEnable=ESP_COMMON + r"""
local function partOf(d)
  if d:IsA("BasePart") then return d end
  if d:IsA("Model") then return d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart") end
end
local gui = _G.RB_ESP_DROPS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_DropESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_DROPS = gui
end
local slots = {}
local function makeSlot()
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.6; hl.OutlineTransparency = 0; hl.Parent = gui; hl.Enabled = false
  local bb = Instance.new("BillboardGui"); bb.AlwaysOnTop = true; bb.Size = UDim2.fromOffset(120, 18)
  bb.StudsOffset = Vector3.new(0, 2, 0); bb.Enabled = false; bb.Parent = gui
  local lab = Instance.new("TextLabel"); lab.BackgroundTransparency = 1; lab.Size = UDim2.fromScale(1, 1)
  lab.TextSize = 12; lab.Font = Enum.Font.GothamBold; lab.TextStrokeTransparency = 0.25; lab.Parent = bb
  return { hl = hl, bb = bb, lab = lab, part = nil }
end
_G.RB_C_esp_drops = game:GetService("RunService").RenderStepped:Connect(function()
  local drops = workspace:FindFirstChild("Drops")
  local root = hrp(); local rp = root and root.Position
  local n = 0
  local range = espRange()
  if drops and rp then
    for _, d in ipairs(drops:GetChildren()) do
      local part = partOf(d)
      if part then
        local dist = (part.Position - rp).Magnitude
        if dist <= range then
          n = n + 1
          local it = slots[n]; if not it then it = makeSlot(); slots[n] = it end
          local color = espColor(d.Name)
          it.hl.Enabled = true
          if it.hl.Adornee ~= part then it.hl.Adornee = part end
          it.hl.FillColor = color
          it.hl.OutlineColor = color
          if it.bb.Adornee ~= part then it.bb.Adornee = part end
          it.bb.Enabled = true
          it.lab.TextColor3 = color
          it.lab.Text = string.format("%s [%d]", tostring(d.Name), math.floor(dist + 0.5))
          it.part = part
        end
      end
    end
  end
  for i = n + 1, #slots do
    slots[i].hl.Enabled = false
    slots[i].bb.Enabled = false
  end
end)
""",
    onDisable=r"if _G.RB_C_esp_drops then pcall(function() _G.RB_C_esp_drops:Disconnect() end) _G.RB_C_esp_drops = nil end if _G.RB_ESP_DROPS then pcall(function() _G.RB_ESP_DROPS:Destroy() end) _G.RB_ESP_DROPS = nil end")

add(id="esp_nodes", type="toggle", tab="ESP", label="ESP: resource nodes (glow + name labels)",
    description="Highlight glow + floating label on resource nodes within range", default=False,
    onEnable=ESP_COMMON + r"""
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local gui = _G.RB_ESP_NODES
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_NodeESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_NODES = gui
end
local slots = {}
local function firstPart(v)
  if v.parts then
    for _, e in ipairs(v.parts) do
      local p = e.part or e
      if typeof(p) == "Instance" and p:IsA("BasePart") and p.Parent then return p end
    end
  end
end
local function makeSlot()
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.65; hl.OutlineTransparency = 0.05; hl.Parent = gui; hl.Enabled = false
  local bb = Instance.new("BillboardGui"); bb.AlwaysOnTop = true; bb.Size = UDim2.fromOffset(120, 18)
  bb.StudsOffset = Vector3.new(0, 3, 0); bb.Enabled = false; bb.Parent = gui
  local lab = Instance.new("TextLabel"); lab.BackgroundTransparency = 1; lab.Size = UDim2.fromScale(1, 1)
  lab.TextSize = 12; lab.Font = Enum.Font.GothamBold; lab.TextStrokeTransparency = 0.25; lab.Parent = bb
  return { hl = hl, bb = bb, lab = lab }
end
_G.RB_C_esp_nodes = game:GetService("RunService").RenderStepped:Connect(function()
  local root = hrp(); local rp = root and root.Position
  local n = 0
  local range = espRange()
  if rp then
    local want = _G.RB_CFG_NODE_KIND or "tree"
    local perItem = _G.RB_CFG_ESP_ITEMCOLORS ~= false
    for id, v in pairs(PN.live) do
      if n >= 120 then break end
      if v.node and (want == "All" or v.node.kind == want) then
        local dist = (v.node.cf.Position - rp).Magnitude
        if dist <= range then
          local part = firstPart(v)
          if part then
            n = n + 1
            local it = slots[n]; if not it then it = makeSlot(); slots[n] = it end
            local color = KIND_COLORS[v.node.kind] or Color3.fromRGB(255, 255, 255)
            if _G.RB_CFG_ESP_RAINBOW then color = espColor(nil) elseif not perItem then color = espColor(nil) end
            it.hl.Enabled = true
            if it.hl.Adornee ~= part then it.hl.Adornee = part end
            it.hl.FillColor = color
            it.hl.OutlineColor = color
            it.bb.Enabled = true
            if it.bb.Adornee ~= part then it.bb.Adornee = part end
            it.lab.TextColor3 = color
            it.lab.Text = string.format("%s [%d]", tostring(v.node.kind), math.floor(dist + 0.5))
          end
        end
      end
    end
  end
  for i = n + 1, #slots do
    slots[i].hl.Enabled = false
    slots[i].bb.Enabled = false
  end
end)
""",
    onDisable=r"if _G.RB_C_esp_nodes then pcall(function() _G.RB_C_esp_nodes:Disconnect() end) _G.RB_C_esp_nodes = nil end if _G.RB_ESP_NODES then pcall(function() _G.RB_ESP_NODES:Destroy() end) _G.RB_ESP_NODES = nil end")

sect("ESP", "Style")
add(id="esp_fill", type="slider", tab="ESP", label="Box fill opacity", description="Black fill inside player ESP boxes", min=0, max=0.9, step=0.05, default=0.25,
    onChange=r"_G.RB_CFG_ESP_FILL = _G.RB_LAST_VALUE")
add(id="esp_skeleton", type="toggle", tab="ESP", label="Skeleton lines (players)", default=True,
    onEnable=r"_G.RB_CFG_ESP_SKEL = true", onDisable=r"_G.RB_CFG_ESP_SKEL = false")
add(id="esp_item_colors", type="toggle", tab="ESP", label="Per-item / per-kind colours", description="Different colour for each item name / node kind", default=True,
    onEnable=r"_G.RB_CFG_ESP_ITEMCOLORS = true", onDisable=r"_G.RB_CFG_ESP_ITEMCOLORS = false")
add(id="esp_color", type="dropdown", tab="ESP", label="ESP color (when per-item off / rainbow off)", default="Red",
    options=["Red", "Orange", "Gold", "White", "Cyan", "Purple"],
    onChange=r"_G.RB_CFG_ESP_COLOR = _G.RB_LAST_VALUE")
add(id="esp_rainbow", type="toggle", tab="ESP", label="Rainbow ESP", description="Cycles the ESP color", default=False,
    onEnable=r"_G.RB_CFG_ESP_RAINBOW = true", onDisable=r"_G.RB_CFG_ESP_RAINBOW = false")
add(id="esp_range", type="slider", tab="ESP", label="ESP range", min=50, max=2000, step=25, default=600,
    onChange=r"_G.RB_CFG_ESP_RANGE = _G.RB_LAST_VALUE")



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
    with open(FEATURES_FILE, "w", encoding="utf-8") as f:
        json.dump(FEATURES, f, ensure_ascii=False, indent=1)
    with open(os.path.join(HERE, "features.lua"), "w", encoding="utf-8") as f:
        f.write("return {features=" + lua_literal(FEATURES) + "}\n")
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
    for t in ("FARM", "COMBAT", "PLAYER", "BUILD", "TRAITS", "GEAR", "TELEPORT", "ESP"):
        print(" ", t, [f["id"] for f in FEATURES if f.get("tab") == t])


if __name__ == "__main__":
    main()
