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
"""

REQUIRE_PN = r"""
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
"""

FEATURES = []


def add(**kw):
    FEATURES.append(kw)


# ------------------------------------------------------------------ FARM
add(id="farm_kind", type="dropdown", tab="FARM", label="Gather node kind",
    description="Which resource nodes to target / ESP",
    default="tree", options=["tree", "rock", "ore", "crystal", "fiber", "food", "crop", "All"],
    onChange=r"_G.RB_CFG_NODE_KIND = _G.RB_LAST_VALUE")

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
          local power = tonumber(_G.RB_CFG_HITPOWER) or 3
          pcall(function() Gather:FireServer("hit", node.id, power) end)
        else
          local prompt = nil
          for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
              local at = string.lower(tostring(d.ActionText or ""))
              if at:find("pick") or at:find("harvest") then prompt = d break end
            end
          end
          if prompt and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt) end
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

add(id="farm_gather_delay", type="slider", tab="FARM", label="Gather delay (ms)",
    description="Pause between hits", min=100, max=1000, step=50, default=250,
    onChange=r"_G.RB_CFG_GATHER_DELAY = _G.RB_LAST_VALUE")

add(id="farm_hit_power", type="slider", tab="FARM", label="Hit power arg",
    description="Third argument sent to Gather hit (1-20)", min=1, max=20, step=1, default=3,
    onChange=r"_G.RB_CFG_HITPOWER = _G.RB_LAST_VALUE")

add(id="farm_node_esp", type="toggle", tab="FARM", label="ESP: resource nodes (kind + distance)",
    description="Labels on tree / rock / ore / crystal nodes from PlanetNodes", default=False,
    onEnable=COMMON + r"""
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local gui = _G.RB_ESP_NODES
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_NodeESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_NODES = gui
end
local slots = {}
local COLORS = {
  tree = Color3.fromRGB(255, 170, 60), rock = Color3.fromRGB(190, 190, 200),
  ore = Color3.fromRGB(120, 200, 255), crystal = Color3.fromRGB(255, 90, 255),
  fiber = Color3.fromRGB(160, 255, 120), food = Color3.fromRGB(255, 90, 90), crop = Color3.fromRGB(255, 230, 90),
}
local function makeSlot()
  local l = Instance.new("TextLabel"); l.BackgroundTransparency = 1; l.Size = UDim2.fromOffset(110, 14)
  l.TextSize = 11; l.Font = Enum.Font.Code; l.TextStrokeTransparency = 0.4; l.Visible = false; l.Parent = gui
  return l
end
local cam = workspace.CurrentCamera
_G.RB_C_farm_nodeesp = game:GetService("RunService").RenderStepped:Connect(function()
  local root = hrp(); local rp = root and root.Position; local n = 0
  if cam and rp then
    local want = _G.RB_CFG_NODE_KIND or "tree"
    for id, v in pairs(PN.live) do
      if n >= 50 then break end
      if v.node and (want == "All" or v.node.kind == want) then
        local pos = v.node.cf.Position
        local d = (pos - rp).Magnitude
        if d < 300 then
          local sp, on = cam:WorldToViewportPoint(pos)
          if on then
            n = n + 1
            local it = slots[n]; if not it then it = makeSlot(); slots[n] = it end
            it.Visible = true
            it.Position = UDim2.new(0, sp.X - 55, 0, sp.Y - 16)
            it.TextColor3 = COLORS[v.node.kind] or Color3.fromRGB(255, 255, 255)
            it.Text = string.format("%s [%d]", tostring(v.node.kind), math.floor(d))
          end
        end
      end
    end
  end
  for i = n + 1, #slots do slots[i].Visible = false end
end)
""",
    onDisable=r"if _G.RB_C_farm_nodeesp then pcall(function() _G.RB_C_farm_nodeesp:Disconnect() end) _G.RB_C_farm_nodeesp = nil end if _G.RB_ESP_NODES then pcall(function() _G.RB_ESP_NODES:Destroy() end) _G.RB_ESP_NODES = nil end")

add(id="farm_drop_esp", type="toggle", tab="FARM", label="ESP: drops (boxes)",
    description="Boxes with item name and distance", default=False,
    onEnable=COMMON + r"""
local gui = _G.RB_ESP_DROPS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_DropESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_DROPS = gui
end
local slots = {}
local function makeSlot()
  local holder = Instance.new("Frame"); holder.BackgroundTransparency = 1; holder.Visible = false; holder.Parent = gui
  local bx = Instance.new("Frame"); bx.BackgroundTransparency = 1; bx.Size = UDim2.fromScale(1, 1)
  bx.BorderSizePixel = 0; bx.Parent = holder
  local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(255, 140, 40); st.Thickness = 1.5
  st.Transparency = 0.1; st.Parent = bx
  local tag = Instance.new("TextLabel"); tag.BackgroundTransparency = 1; tag.Size = UDim2.new(1, 80, 0, 14)
  tag.Position = UDim2.new(0.5, -40, 0, -16); tag.TextColor3 = Color3.fromRGB(255, 200, 100)
  tag.TextSize = 11; tag.Font = Enum.Font.Code; tag.TextStrokeTransparency = 0.4; tag.Parent = holder
  return { holder = holder, bx = bx, tag = tag }
end
local cam = workspace.CurrentCamera
_G.RB_C_farm_dropesp = game:GetService("RunService").RenderStepped:Connect(function()
  local drops = workspace:FindFirstChild("Drops")
  local root = hrp(); local rp = root and root.Position
  local n = 0
  if drops and cam then
    for _, d in ipairs(drops:GetChildren()) do
      if n >= 60 then break end
      local part = partOf(d)
      if part then
        local p = part.Position
        local ok1, top = pcall(function() return cam:WorldToViewportPoint(p + Vector3.new(0, 1.5, 0)) end)
        local ok2, bot = pcall(function() return cam:WorldToViewportPoint(p - Vector3.new(0, 1.5, 0)) end)
        if ok1 and ok2 and top.Z > 0 and bot.Z > 0 then
          n = n + 1
          local it = slots[n]
          if not it then it = makeSlot(); slots[n] = it end
          it.holder.Visible = true
          local h = math.clamp(math.abs(bot.Y - top.Y), 16, 260)
          local w = math.clamp(h * 0.6, 16, 150)
          local cx, cy = (top.X + bot.X) / 2, (top.Y + bot.Y) / 2
          it.holder.Position = UDim2.new(0, cx - w / 2, 0, cy - h / 2)
          it.holder.Size = UDim2.fromOffset(w, h)
          local dist = rp and (p - rp).Magnitude or 0
          it.tag.Text = string.format("%s [%d]", tostring(d.Name), math.floor(dist + 0.5))
        end
      end
    end
  end
  for i = n + 1, #slots do slots[i].holder.Visible = false end
end)
""",
    onDisable=r"if _G.RB_C_farm_dropesp then pcall(function() _G.RB_C_farm_dropesp:Disconnect() end) _G.RB_C_farm_dropesp = nil end if _G.RB_ESP_DROPS then pcall(function() _G.RB_ESP_DROPS:Destroy() end) _G.RB_ESP_DROPS = nil end")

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

add(id="farm_auto_job", type="toggle", tab="FARM", label="Auto Job Board (teleport + pick job)",
    description="Fires the nearest 'Pick a job' prompt", default=False,
    onEnable=COMMON + r"""
local function firePrompt(p)
  if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, p) return end
  pcall(function() if p.InputHoldBegin then p:InputHoldBegin() end end)
  task.wait(math.clamp(tonumber(p.HoldDuration) or 0.05, 0.02, 0.5))
  pcall(function() if p.InputHoldEnd then p:InputHoldEnd() end end)
end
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
      local par = target.Parent
      local bf = par and (par:IsA("BasePart") and par or par:FindFirstChildWhichIsA("BasePart"))
      if r and bf then r.CFrame = CFrame.new(bf.Position + Vector3.new(0, 5, 0)) end
      task.wait(0.25)
      firePrompt(target)
    end
    task.wait(5)
  end
end)
""",
    onDisable=r"if _G.RB_T_farm_job then pcall(task.cancel, _G.RB_T_farm_job) _G.RB_T_farm_job = nil end")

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
add(id="misc_esp_players", type="toggle", tab="MISC", label="ESP: players (boxes + health)",
    description="Box outlines, name, health and distance", default=False,
    onEnable=COMMON + r"""
local gui = _G.RB_ESP_PLAYERS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_PlayerESP"; gui.ResetOnSpawn = false
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_PLAYERS = gui
end
local slots = {}
local function makeSlot()
  local holder = Instance.new("Frame"); holder.BackgroundTransparency = 1; holder.Visible = false; holder.Parent = gui
  local bx = Instance.new("Frame"); bx.BackgroundTransparency = 1; bx.Size = UDim2.fromScale(1, 1)
  bx.BorderSizePixel = 0; bx.Parent = holder
  local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(255, 70, 50); st.Thickness = 1.5
  st.Transparency = 0.05; st.Parent = bx
  local barBg = Instance.new("Frame"); barBg.Size = UDim2.new(0, 3, 1, 0); barBg.Position = UDim2.new(0, -6, 0, 0)
  barBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20); barBg.BorderSizePixel = 0; barBg.Parent = holder
  local bar = Instance.new("Frame"); bar.Size = UDim2.new(1, 0, 1, 0); bar.AnchorPoint = Vector2.new(0, 1)
  bar.Position = UDim2.new(0, 0, 1, 0); bar.BackgroundColor3 = Color3.fromRGB(80, 230, 90); bar.BorderSizePixel = 0; bar.Parent = barBg
  local tag = Instance.new("TextLabel"); tag.BackgroundTransparency = 1; tag.Size = UDim2.new(1, 100, 0, 16)
  tag.Position = UDim2.new(0.5, -50, 0, -18); tag.TextColor3 = Color3.fromRGB(255, 120, 100)
  tag.TextSize = 12; tag.Font = Enum.Font.Code; tag.TextStrokeTransparency = 0.4; tag.Parent = holder
  return { holder = holder, bx = bx, tag = tag, bar = bar }
end
_G.RB_C_misc_espplayers = game:GetService("RunService").RenderStepped:Connect(function()
  local plrs = game:GetService("Players")
  local cam = workspace.CurrentCamera
  local me = hrp()
  local n = 0
  if cam then
    for _, p in ipairs(plrs:GetPlayers()) do
      if p ~= plr and p.Character then
        local r = p.Character:FindFirstChild("HumanoidRootPart")
        local h = p.Character:FindFirstChildOfClass("Humanoid")
        if r and h and h.Health > 0 then
          local ok1, top = pcall(function() return cam:WorldToViewportPoint(r.Position + Vector3.new(0, 2.4, 0)) end)
          local ok2, bot = pcall(function() return cam:WorldToViewportPoint(r.Position - Vector3.new(0, 3.0, 0)) end)
          if ok1 and ok2 and top.Z > 0 and bot.Z > 0 then
            n = n + 1
            local it = slots[n]
            if not it then it = makeSlot(); slots[n] = it end
            it.holder.Visible = true
            local bh = math.clamp(math.abs(bot.Y - top.Y), 24, 400)
            local bw = math.clamp(bh * 0.42, 14, 220)
            local cx, cy = (top.X + bot.X) / 2, (top.Y + bot.Y) / 2
            it.holder.Position = UDim2.new(0, cx - bw / 2, 0, cy - bh / 2)
            it.holder.Size = UDim2.fromOffset(bw, bh)
            local ratio = math.clamp(h.Health / math.max(h.MaxHealth, 1), 0, 1)
            it.bar.Size = UDim2.new(1, 0, ratio, 0)
            local dist = me and (r.Position - me.Position).Magnitude or 0
            it.tag.Text = string.format("%s %d [%d]", tostring(p.Name), math.floor(h.Health + 0.5), math.floor(dist + 0.5))
          end
        end
      end
    end
  end
  for i = n + 1, #slots do slots[i].holder.Visible = false end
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
