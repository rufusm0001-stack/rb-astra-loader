"""make_features.py — builds the feature specs for the in-game panel and queues a `ui` command
into rb_commands.json (the file-backed command queue read by the executor)."""
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
COMMANDS = os.path.join(HERE, "rb_commands.json")
FEATURES_FILE = os.path.join(HERE, "features.json")

# Which game (Roblox place id) this feature set belongs to.
# Old game (planets/gather/blacksmith): 140112916084750
# New game (SHC): 136461034864876
# Override: py -3 make_features.py --place 136461034864876
DEFAULT_PLACE = "140112916084750"
PLACE = DEFAULT_PLACE
if "--place" in sys.argv:
    _i = sys.argv.index("--place")
    if _i + 1 < len(sys.argv):
        PLACE = sys.argv[_i + 1]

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
local function gameGlobals()
  if type(getrenv) == "function" then
    local ok, env = pcall(getrenv)
    if ok and type(env) == "table" then
      if type(env._G) == "table" then return env._G end
      return env
    end
  end
  return _G
end
local function invNow()
  local inv = _G.RB_INV
  if type(inv) ~= "table" then
    local gg = gameGlobals()
    if type(gg) == "table" and type(gg.GatherBag) == "table" then inv = gg.GatherBag; _G.RB_INV = inv end
  end
  return inv
end
local function gatherSelectedKey()
  if type(getrenv) == "function" then
    local ok, env = pcall(getrenv)
    local g = ok and type(env) == "table" and env._G
    if type(g) == "table" and type(g.GatherSelected) == "function" then
      local ok2, v = pcall(g.GatherSelected)
      if ok2 then return v end
    end
  end
end
local function pressSlot(i)
  local kcs = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five, Enum.KeyCode.Six, Enum.KeyCode.Seven, Enum.KeyCode.Eight, Enum.KeyCode.Nine }
  local kc = kcs[i]
  if not kc then return false end
  local VIM = game:GetService("VirtualInputManager")
  pcall(function() VIM:SendKeyEvent(true, kc, false, game) end)
  task.wait(0.06)
  pcall(function() VIM:SendKeyEvent(false, kc, false, game) end)
  task.wait(0.22)
  return true
end
local function hotbarSlotOf(key)
  local ord = _G.RB_HOTBAR_ORDER
  if type(ord) == "table" then
    for i, k in ipairs(ord) do if tostring(k) == tostring(key) then return i end end
  end
  local inv = invNow()
  if type(inv) == "table" then
    for i, e in ipairs(inv) do if type(e) == "table" and tostring(e.key) == tostring(key) then return i end end
  end
  return nil
end
local function selectHotbarKey(key)
  if not key then return false end
  if gatherSelectedKey() == key then return true end
  local slotN = hotbarSlotOf(key)
  if slotN then
    pressSlot(slotN)
    task.wait(0.1)
    if gatherSelectedKey() == key then return true end
  end
  local c = char()
  if c and tostring(c:GetAttribute("Held") or "") == key then return true end
  return false
end
local function clearHotbarSelection()
  local cur = gatherSelectedKey()
  if cur ~= nil then
    local slotN = hotbarSlotOf(cur)
    if slotN then pressSlot(slotN); task.wait(0.1) end
    if gatherSelectedKey() ~= nil then
      for _ = 1, 2 do pcall(function() Gather:FireServer("hold", nil) end); task.wait(0.12) end
    end
  end
end
local function combatAttack()
  local gg = gameGlobals()
  if type(gg.CombatAttack) == "function" then
    local ok, res = pcall(gg.CombatAttack)
    if ok then return true end
  end
  return false
end
local function gatherHitAt(cf, step)
  local gg = gameGlobals()
  if type(gg.GatherHit) ~= "function" then return false end
  local pos = cf.Position
  local dummy = Instance.new("Part")
  dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
  dummy.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + cf.LookVector * 1.5, pos + Vector3.new(0, 2, 0))
  dummy.Parent = workspace
  local ok = pcall(gg.GatherHit, step or 3, dummy)
  dummy:Destroy()
  return ok
end
local function groundYAt(x, z, refY)
  do
    local pc = RaycastParams.new()
    pc.FilterType = Enum.RaycastFilterType.Exclude
    local cex = { plr.Character }
    for _, nm in ipairs({ "Drops", "PlanetLife" }) do local fn = workspace:FindFirstChild(nm); if fn then cex[#cex + 1] = fn end end
    pc.FilterDescendantsInstances = cex
    local hc = workspace:Raycast(Vector3.new(x, refY + 3, z), Vector3.new(0, -10, 0), pc)
    if hc then return hc.Position.Y end
  end
  local function cast(excludeLife)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ex = { plr.Character }
    for _, nm in ipairs({ "Drops", "Buildings" }) do
      local fn = workspace:FindFirstChild(nm)
      if fn then ex[#ex + 1] = fn end
    end
    if excludeLife then
      local life = workspace:FindFirstChild("PlanetLife")
      if life then ex[#ex + 1] = life end
    end
    params.FilterDescendantsInstances = ex
    return workspace:Raycast(Vector3.new(x, refY + 80, z), Vector3.new(0, -160, 0), params)
  end
  local hit = cast(true)
  if hit then return hit.Position.Y end
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances = { plr.Character }
  local h2 = workspace:Raycast(Vector3.new(x, refY + 6, z), Vector3.new(0, -20, 0), params)
  if h2 then return h2.Position.Y end
  return nil
end
local function walkMoveTo(dest)
  local hh = hum()
  local rr = hrp()
  if not hh or not rr then return false end
  local PathSvc = game:GetService("PathfindingService")
  local okC = pcall(function()
    local path = PathSvc:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 6, Costs = { Water = 20 } })
    local okP = pcall(function() path:ComputePathAsync(rr.Position, dest) end)
    if not okP or path.Status ~= Enum.PathStatus.Success then return false end
    local wps = path:GetWaypoints()
    for i = 2, #wps do
      local wp = wps[i]
      local t0 = os.clock()
      local last = hrp() and hrp().Position or rr.Position
      while os.clock() - t0 < 9 do
        local r2 = hrp()
        local h2 = hum()
        if not r2 or not h2 then return false end
        if Vector3.new(r2.Position.X - wp.Position.X, 0, r2.Position.Z - wp.Position.Z).Magnitude < 2.6 then break end
        pcall(function() h2:MoveTo(wp.Position) end)
        if wp.Action == Enum.PathWaypointAction.Jump then pcall(function() h2.Jump = true end) end
        task.wait(0.15)
        local r3 = hrp()
        if r3 and (r3.Position - last).Magnitude < 0.06 then pcall(function() h2.Jump = true end) end
        if r3 then last = r3.Position end
      end
    end
  end)
  local r4 = hrp()
  if r4 and Vector3.new(r4.Position.X - dest.X, 0, r4.Position.Z - dest.Z).Magnitude < 5 then return true end
  if type(_G.RB.log) == "function" then _G.RB.log("travel: pathfind fallback walking straight") end
  local t0 = os.clock()
  local lastPos = rr.Position
  local stuckT = 0
  while os.clock() - t0 < 15 do
    local r2 = hrp()
    local h2 = hum()
    if not r2 or not h2 then return false end
    if Vector3.new(r2.Position.X - dest.X, 0, r2.Position.Z - dest.Z).Magnitude < 2.5 then return true end
    pcall(function() h2:MoveTo(dest) end)
    task.wait(0.2)
    local r3 = hrp()
    if r3 then
      if (r3.Position - lastPos).Magnitude < 0.06 then stuckT = stuckT + 1; if stuckT >= 4 then stuckT = 0; pcall(function() h2.Jump = true end) task.wait(0.2) end else stuckT = 0 end
      lastPos = r3.Position
    end
  end
  return false
end
local function travelTo(dest, speed)
  local r0 = hrp()
  if not r0 or not dest then return false end
  do
    local hh = hum()
    if hh and hh.MaxHealth > 0 and (hh.Health / hh.MaxHealth) < 0.3 then
      if type(_G.RB.log) == "function" then _G.RB.log("travel: low HP - movement cancelled") end
      return false
    end
  end
  local function finish(ok)
    local r = hrp()
    if r then pcall(function() r.Anchored = false; r.AssemblyLinearVelocity = Vector3.zero end) end
    return ok
  end
  r0.Anchored = true
  local tStart = os.clock()
  local hhStart = hum()
  local hpStart = hhStart and hhStart.Health or nil
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  do
    local ex = { r0.Parent }
    for _, nm in ipairs({ "PlanetLife", "Drops" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end
    params.FilterDescendantsInstances = ex
  end
  local maxT = r0.Position.Y
  local rayTop = math.max(r0.Position.Y, dest.Y) + 1200
  local flatTot = Vector3.new(dest.X - r0.Position.X, 0, dest.Z - r0.Position.Z).Magnitude
  local nSamp = math.clamp(math.ceil(flatTot / 20), 4, 40)
  for i = 0, nSamp do
    local t = i / nSamp
    local x = r0.Position.X + (dest.X - r0.Position.X) * t
    local z = r0.Position.Z + (dest.Z - r0.Position.Z) * t
    local hit = workspace:Raycast(Vector3.new(x, rayTop, z), Vector3.new(0, -3000, 0), params)
    if hit and hit.Position.Y > maxT then maxT = hit.Position.Y end
  end
  local cruiseY = math.max(dest.Y + 5, maxT + 5)
  local lastT = os.clock()
  local lastDbg = 0
  local progPos, progT = r0.Position, os.clock()
  local prevDescendY = nil
  local prevDescendT = nil
  local lastTouchT = os.clock()
  local function attackedNow()
    local hhN = hum()
    return hpStart ~= nil and hhN ~= nil and hhN.MaxHealth > 0 and (hhN.Health < hpStart - 5 or (hhN.Health / hhN.MaxHealth) < 0.45)
  end
  while os.clock() - tStart < 75 do
    local rr = hrp()
    if not rr then return false end
    local cur = rr.Position
    local nowT = os.clock()
    local dt = math.clamp(nowT - lastT, 0.001, 0.5)
    lastT = nowT
    if nowT - lastDbg > 10 and type(_G.RB.log) == "function" then
      lastDbg = nowT
      local fd = Vector3.new(dest.X - cur.X, 0, dest.Z - cur.Z).Magnitude
      _G.RB.log(("TRAVELDBG cur=(%.0f,%.0f,%.0f) dest=(%.0f,%.0f,%.0f) fd=%.1f cruise=%.0f dt=%.3f"):format(cur.X, cur.Y, cur.Z, dest.X, dest.Y, dest.Z, fd, cruiseY, dt))
    end
    if (cur - progPos).Magnitude > 0.6 then progPos = cur; progT = nowT end
    if nowT - progT > 3.0 then
      if type(_G.RB.log) == "function" then _G.RB.log("travel: no progress (stuck) - abort") end
      return finish(false)
    end
    if attackedNow() then
      if type(_G.RB.log) == "function" then _G.RB.log("travel: ATTACKED - escaping to Town Hall") end
      _G.RB_ATTACKED = os.clock()
      _G.RB_ABORT = true
      local thPos = nil
      local ths = workspace:FindFirstChild("TownHalls")
      if ths then
        for _, m in ipairs(ths:GetDescendants()) do
          if m:IsA("Model") then
            local bp = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if bp then thPos = bp.Position break end
          elseif m:IsA("BasePart") then thPos = m.Position break end
        end
      end
      local safeY = math.max(cur.Y, thPos and thPos.Y or cur.Y) + 80
      local tE = os.clock()
      while os.clock() - tE < 8 do
        local re = hrp()
        if not re then break end
        if re.Position.Y >= safeY then break end
        local p = re.Position
        pcall(function() re.CFrame = CFrame.new(p.X, math.min(safeY, p.Y + 160 * 0.05), p.Z) * (re.CFrame - re.CFrame.Position) end)
        task.wait(0.05)
      end
      if thPos then
        local tE2 = os.clock()
        while os.clock() - tE2 < 12 do
          local re = hrp()
          if not re then break end
          local p = re.Position
          local fl = Vector3.new(thPos.X - p.X, 0, thPos.Z - p.Z)
          if fl.Magnitude < 4 then break end
          local d2 = fl.Unit
          pcall(function() re.CFrame = CFrame.new(p + d2 * math.min(fl.Magnitude, 110 * 0.05)) * (re.CFrame - re.CFrame.Position) end)
          task.wait(0.05)
        end
        local tE3 = os.clock()
        local tgtY = thPos.Y + 8
        while os.clock() - tE3 < 10 do
          local re = hrp()
          if not re then break end
          local p = re.Position
          if p.Y <= tgtY + 0.5 then break end
          pcall(function() re.CFrame = CFrame.new(p.X, math.max(tgtY, p.Y - 110 * 0.05), p.Z) * (re.CFrame - re.CFrame.Position) end)
          task.wait(0.05)
        end
      end
      return finish(false)
    end
    local to = Vector3.new(dest.X - cur.X, 0, dest.Z - cur.Z)
    local d = to.Magnitude
    if d <= 2 then
      if cur.Y > dest.Y + 1.0 then
        if prevDescendT == nil then prevDescendT = nowT; prevDescendY = cur.Y end
        if cur.Y < prevDescendY - 0.01 then
          prevDescendY = cur.Y
          prevDescendT = nowT
        end
        if nowT - prevDescendT > 0.9 then
          if type(_G.RB.log) == "function" then _G.RB.log("travel: descend clamped at Y=" .. string.format("%.0f", cur.Y) .. " (dest Y=" .. string.format("%.0f", dest.Y) .. ") - abort") end
          return finish(false)
        end
        local ny = math.max(dest.Y, cur.Y - 40 * dt)
        pcall(function() rr.CFrame = CFrame.new(cur.X, ny, cur.Z) * (rr.CFrame - rr.CFrame.Position) end)
      else
        return finish(true)
      end
    else
      prevDescendT = nil
      prevDescendY = nil
      local dir = to / d
      local sp = 140
      if d < 10 then sp = 28 elseif d < 28 then sp = 45 end
      local step = math.min(d, sp * dt)
      local nx0, nz0 = cur.X + dir.X * step, cur.Z + dir.Z * step
      local targetY = cur.Y
      local gh = workspace:Raycast(Vector3.new(nx0, cur.Y + 220, nz0), Vector3.new(0, -700, 0), params)
      if gh then
        local gy = gh.Position.Y
        if nowT - lastTouchT > 2 then
          targetY = gy + 1.5
          lastTouchT = nowT
        else
          targetY = gy + 5
        end
        local maxDY = 45 * dt
        local dy = targetY - cur.Y
        if dy > maxDY then targetY = cur.Y + maxDY elseif dy < -maxDY then targetY = cur.Y - maxDY end
        if math.abs((gy + 5) - cur.Y) > 25 then nx0, nz0 = cur.X, cur.Z end
      end
      local np = Vector3.new(nx0, targetY, nz0)
      pcall(function() rr.CFrame = CFrame.lookAt(np, np + dir) end)
    end
    pcall(function() rr.AssemblyLinearVelocity = Vector3.zero end)
    task.wait()
  end
  return finish(false)
end
local function overWin()
  local ui = _G.RB_UI
  local win = ui and ui.api and ui.api.window
  if not win or not win.Parent then return false end
  local mp = game:GetService("UserInputService"):GetMouseLocation()
  local ap, as = win.AbsolutePosition, win.AbsoluteSize
  return mp.X >= ap.X and mp.Y >= ap.Y and mp.X <= ap.X + as.X and mp.Y <= ap.Y + as.Y
end
local function clickWorld()
  if type(mouse1click) ~= "function" then return false end
  if overWin() then
    local ui = _G.RB_UI
    local g = ui and ui.api and ui.api.gui
    local was = g and g.Enabled
    if g then pcall(function() g.Enabled = false end) end
    task.wait(0.02)
    local ok = pcall(mouse1click)
    task.wait(0.02)
    if g then pcall(function() g.Enabled = was end) end
    return ok
  end
  return pcall(mouse1click)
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
    default="All", options=["All", "tree", "bush", "rock", "ore", "crystal", "fiber", "food", "crop"],
    onChange=r"_G.RB_CFG_NODE_KIND = _G.RB_LAST_VALUE")

add(id="farm_auto_gather", type="toggle", tab="FARM", label="Auto gather nodes (real swing / prompts)",
    description="Faces node at working distance, punches/swings trees & crystal (CombatAttack), gathers rock/ore via GatherHit, harvests fiber/food/crop with E prompt, collects drops then next node",
    default=False,
    onEnable=COMMON + REQUIRE_PN + r"""
local Planet = require(game:GetService("ReplicatedStorage").Shared.Planet)
local function kindOk(kind)
  local want = _G.RB_CFG_NODE_KIND or "All"
  return want == "All" or kind == tostring(want)
end
local function elevDiff(pos, rootPos)
  local ok, c = pcall(function() return Planet.nearest(pos).center end)
  if not ok or not c then return 0 end
  return math.abs((pos - c).Magnitude - (rootPos - c).Magnitude)
end
local AGItems = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("Items"))
local AGdefs = AGItems.def or AGItems
local function gatherPickLevel()
  local lv = 0
  local function scanKey(k)
    local l = string.lower(tostring(k or "")):gsub("%s+", "")
    if l:find("crystalpickaxe") or l:find("starmetalpickaxe") then lv = math.max(lv, 3)
    elseif l:find("ironpickaxe") then lv = math.max(lv, 2)
    elseif l:find("pickaxe") then lv = math.max(lv, 1) end
  end
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and (tonumber(e.n) or 0) > 0 then scanKey(e.key) end
    end
  end
  local c = char()
  if c then scanKey(c:GetAttribute("Held")) end
  return lv
end
local function equipGatherTool(kind)
  local want = (kind == "tree") and "axe" or "pickaxe"
  local inv = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then inv[tostring(e.key)] = true end end
  end
  local best, bestS = nil, 0
  for key, _ in pairs(inv) do
    local d = AGdefs[key] or {}
    local nm = string.lower(tostring(d.name or key))
    if nm:find(want) then
      local sc = tonumber(d.power) or 1
      if nm:find("starmetal") then sc = sc + 4 elseif nm:find("crystal") then sc = sc + 3 elseif nm:find("iron") then sc = sc + 2 elseif nm:find("copper") then sc = sc + 1 end
      if sc > bestS then bestS, best = sc, key end
    end
  end
  local c = char()
  if c and (tonumber(c:GetAttribute("Carrying")) or 0) > 0 then
    pcall(function() Gather:FireServer("drop", true) end)
    task.wait(0.25)
  end
  if kind == "tree" and not best then
    clearHotbarSelection()
    return
  end
  if best then
    if type(_G.RB_ENSURE_HOTBAR) == "function" then pcall(_G.RB_ENSURE_HOTBAR) end
    local sel = selectHotbarKey(best)
    task.wait(0.12)
    c = char()
    if not (sel and c and tostring(c:GetAttribute("Held") or "") == best) then
      for _ = 1, 4 do
        pcall(function() Gather:FireServer("hold", best) end)
        task.wait(0.16)
        c = char()
        if c and tostring(c:GetAttribute("Held") or "") == best then break end
      end
    end
  end
end
local function isCarryDrop(d)
  local nm = tostring(d.Name)
  local def = PN.Items and PN.Items[nm]
  if def and def.carry then return true end
  local l = string.lower(nm)
  return string.find(l, "big") ~= nil or l == "log" or string.find(l, "boulder") ~= nil
end
local function nodeExtent(v)
  local maxr = 0
  if type(v) == "table" and v.parts and v.node then
    for _, e in ipairs(v.parts) do
      local p = e.part or e
      if typeof(p) == "Instance" and p:IsA("BasePart") then
        local rel = p.Position - v.node.cf.Position
        local r = math.sqrt(rel.X * rel.X + rel.Z * rel.Z) + math.max(p.Size.X, p.Size.Z) * 0.5
        if r > maxr then maxr = r end
      end
    end
  end
  return maxr
end
local function instantTake(part)
  if not part or not part.Parent then return false end
  pcall(function() Gather:FireServer("take", part) end)
  task.wait(0.08)
  if part.Parent then
    local rr = hrp()
    if rr then travelTo(part.Position + Vector3.new(0, 3, 0)) end
    pcall(function() Gather:FireServer("take", part) end)
    task.wait(0.16)
  end
  return not part.Parent
end
local function waitCollect(pos, timeout)
  if _G.RB_CFG_GATHER_PICKUP == false then return 0 end
  local deadline = os.clock() + (timeout or 7)
  local idleStart = nil
  local taken = 0
  while os.clock() < deadline do
    local root = hrp()
    if not root then break end
    local drops = workspace:FindFirstChild("Drops")
    local target, bestd = nil, 1e9
    if drops then
      for _, d in ipairs(drops:GetChildren()) do
        if not isCarryDrop(d) then
          local part = partOf(d)
          if part and (part.Position - pos).Magnitude < 90 then
            local dd = (part.Position - root.Position).Magnitude
            if dd < bestd then bestd, target = dd, part end
          end
        end
      end
    end
    if target then
      instantTake(target)
      taken = taken + 1
      task.wait(0.12)
      idleStart = nil
    else
      if not idleStart then idleStart = os.clock() end
      if taken > 0 and os.clock() - idleStart > 0.7 then break end
      if taken == 0 and os.clock() - idleStart > 2.0 then break end
      task.wait(0.15)
    end
  end
  if taken > 0 and type(_G.RB.log) == "function" then _G.RB.log("gather: collected " .. tostring(taken) .. " drops") end
  return taken
end
local function collectNear(root, radius, maxN)
  local drops = workspace:FindFirstChild("Drops")
  if not drops then return 0 end
  local n = 0
  for _, d in ipairs(drops:GetChildren()) do
    if n >= (maxN or 3) then break end
    if not isCarryDrop(d) then
      local part = partOf(d)
      if part and (part.Position - root.Position).Magnitude < (radius or 90) then
        instantTake(part)
        task.wait(0.1)
        n = n + 1
      end
    end
  end
  return n
end
-- cancel other movers / previous instance so toggling never double-runs
for _, tn in ipairs({ "RB_T_farm_gather", "RB_T_gear_auto", "RB_T_farm_drops", "RB_T_farm_prompts", "RB_T_build_feed", "RB_T_build_place", "RB_T_build_upgrade" }) do
  local t = _G[tn]
  if t then pcall(task.cancel, t); _G[tn] = nil; _G.RB_CFG_GEARAUTO_ON = false end
end
_G.RB_CFG_GATHER_ON = true
if type(_G.RB.log) == "function" then _G.RB.log("auto gather: started (other movers cancelled)") end
_G.RB_T_farm_gather = task.spawn(function()
  local okMain, errMain = xpcall(function()
  local lastId, lastPos = nil, nil
  while true do
    local root = hrp()
    if root then
      -- if the node we were hitting died asynchronously, wait for its drops and collect them before moving on
      if lastId and PN.live[lastId] == nil then
        task.wait(0.25)
        waitCollect(lastPos, 7.0)
        lastId = nil
      end
      if _G.RB_CFG_GATHER_PICKUP ~= false then collectNear(root, 70, 2) end
      _G.RB_BAD_NODES = _G.RB_BAD_NODES or {}
      local bad = _G.RB_BAD_NODES
      local nowT = os.clock()
      local best, bestd = nil, 1e9
      local bestAny, bestAnyD = nil, 1e9
      for id, v in pairs(PN.live) do
        if type(v) == "table" and v.node and kindOk(v.node.kind) and not (bad[id] and bad[id] > nowT) then
          local skip = false
          if v.node.kind == "crystal" or v.node.kind == "ore" then
            local need = 0
            pcall(function() need = PN.mineNeed and PN.mineNeed(v.node) or 0 end)
            local have = gatherPickLevel()
            if (tonumber(need) or 0) > have then skip = true end
          end
          if not skip then
            local npos = v.node.cf.Position
            local d = (npos - root.Position).Magnitude
            if d < bestAnyD then bestAnyD, bestAny = d, v end
            if elevDiff(npos, root.Position) <= 12 then
              if d < bestd then bestd, best = d, v end
            end
          end
        end
      end
      best = best or bestAny
      if best then
        local node = best.node
        local pos = node.cf.Position
        local kind = node.kind
        local ch = char()
        local carrying = ch and ch:GetAttribute("Carrying")
        if carrying and carrying ~= 0 and carrying ~= false then
          pcall(function() Gather:FireServer("drop", true) end)
          task.wait(0.4)
        end
        local reach = 3
        pcall(function() reach = PN.reach and PN.reach(node) or reach end)
        local ext = nodeExtent(best)
        local standDist = 2.4
        if kind == "rock" or kind == "ore" then
          standDist = math.clamp(ext + 2.5, 6, 14)
        elseif kind == "crystal" then
          standDist = math.clamp(ext + 2.0, 3.0, 8)
        elseif kind == "fiber" or kind == "food" or kind == "crop" or kind == "bush" then
          standDist = math.clamp((reach or 4) - 1.0, 2.5, 5)
        end
        local stand = pos + node.cf.LookVector * standDist
        local gyS = groundYAt(stand.X, stand.Z, pos.Y + 10)
        stand = Vector3.new(stand.X, (gyS or pos.Y) + 2.5, stand.Z)
        local rr = hrp()
        local dH = 999
        if rr then
          dH = Vector3.new(stand.X - rr.Position.X, 0, stand.Z - rr.Position.Z).Magnitude
        end
        local unreachable = false
        if dH > 2.6 then
          if not travelTo(stand) then
            bad[node.id] = os.clock() + 25
            if type(_G.RB.log) == "function" then _G.RB.log("gather: skipped unreachable " .. tostring(kind) .. " node") end
            task.wait(0.2)
            unreachable = true
          end
        end
        if not unreachable then
        lastId, lastPos = node.id, pos
        rr = hrp()
        if rr then pcall(function() rr.CFrame = CFrame.lookAt(rr.Position, pos) end) end
        task.wait(0.08)
        if kind == "tree" or kind == "crystal" or kind == "rock" or kind == "ore" then
          equipGatherTool(kind)
          local okg, gg = pcall(getrenv)
          gg = okg and type(gg) == "table" and gg._G or nil
          local dummy = Instance.new("Part")
          dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
          dummy.CFrame = CFrame.lookAt(pos + Vector3.new(0, 2, 0) + node.cf.LookVector * 1.5, pos + Vector3.new(0, 2, 0))
          dummy.Parent = workspace
          local targets = { { node = node } }
          local rp = hrp()
          if rp then
            for id2, v2 in pairs(PN.live) do
              if type(v2) == "table" and v2.node and v2.node.id ~= node.id and kindOk(v2.node.kind) then
                local k2 = v2.node.kind
                if k2 == "tree" or k2 == "crystal" or k2 == "rock" or k2 == "ore" then
                  local okSkip = false
                  if k2 == "crystal" or k2 == "ore" then
                    local need = 0
                    pcall(function() need = PN.mineNeed and PN.mineNeed(v2.node) or 0 end)
                    if (tonumber(need) or 0) > gatherPickLevel() then okSkip = true end
                  end
                  if not okSkip then
                    local reach2 = 3
                    pcall(function() reach2 = PN.reach and PN.reach(v2.node) or reach2 end)
                    if (v2.node.cf.Position - rp.Position).Magnitude <= (tonumber(reach2) or 3) + 4 then targets[#targets + 1] = v2 end
                  end
                end
              end
            end
          end
          if #targets > 1 and type(_G.RB.log) == "function" then _G.RB.log("gather: multi-hit " .. tostring(#targets)) end
          local hitBudget, lastHitT, hitsDone = 0, os.clock(), 0
          while hitsDone < 500 do
            local nowH = os.clock()
            hitBudget = math.min(hitBudget + (nowH - lastHitT), 0.4)
            lastHitT = nowH
            local anyAlive = false
            local did = 0
            while hitBudget >= 0.035 and hitsDone < 500 and did < 10 do
              hitBudget = hitBudget - 0.035
              for _, tgt in ipairs(targets) do
                local nd = tgt.node
                if PN.live[nd.id] ~= nil then
                  anyAlive = true
                  local tp2 = nd.cf.Position
                  dummy.CFrame = CFrame.lookAt(tp2 + Vector3.new(0, 2, 0) + nd.cf.LookVector * 1.5, tp2 + Vector3.new(0, 2, 0))
                  if gg and type(gg.GatherHit) == "function" then
                    pcall(gg.GatherHit, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5), dummy)
                  else
                    pcall(function() Gather:FireServer("hit", nd.id, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5)) end)
                  end
                  hitsDone = hitsDone + 1
                  did = did + 1
                end
              end
            end
            local aliveNow = false
            for _, tgt in ipairs(targets) do if PN.live[tgt.node.id] ~= nil then aliveNow = true break end end
            if not aliveNow then break end
            task.wait()
          end
          dummy:Destroy()
        else
          local bestP, bestPD = nil, 14
          for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
              local at = string.lower(tostring(d.ActionText or ""))
              if (at:find("pick up") or at:find("pick berries") or at:find("harvest") or at:find("reed")) and not at:find("job") then
                local pp = promptPos(d)
                if pp then
                  local pd = (pp - pos).Magnitude
                  if pd < bestPD then bestPD, bestP = pd, d end
                end
              end
            end
          end
          if bestP then
            local pp = promptPos(bestP)
            if pp then travelTo(pp + Vector3.new(0, 3, 0)) end
            for pickN = 1, 3 do
              firePrompt(bestP)
              task.wait(0.28)
            end
          else
            local okg, gg = pcall(getrenv)
            gg = okg and type(gg) == "table" and gg._G or nil
            if gg and type(gg.GatherPickDo) == "function" then
              task.wait(0.35)
              pcall(gg.GatherPickDo)
            end
          end
        end
        task.wait(0.05)
        -- if the node just died, wait for drops to spawn then collect all around it before moving on
        if PN.live[node.id] == nil then
          if _G.RB_CFG_GATHER_PICKUP ~= false then
            task.wait(0.3)
            waitCollect(pos, 7.0)
          end
          lastId = nil
        end
        end
      else
        task.wait(0.4)
      end
    else
      task.wait(0.3)
    end
  end
  end, debug.traceback)
  if not okMain and type(_G.RB.log) == "function" then _G.RB.log("auto gather ERROR: " .. tostring(errMain):sub(1, 180)) end
end)
""",
    onDisable=r"if _G.RB_T_farm_gather then pcall(task.cancel, _G.RB_T_farm_gather) _G.RB_T_farm_gather = nil end _G.RB_CFG_GATHER_ON = false")

add(id="farm_gather_pickup", type="toggle", tab="FARM", label="Gather: auto pick up drops too",
    description="While auto gather is on, takes nearby drops before moving to the next node", default=True,
    onEnable=r"_G.RB_CFG_GATHER_PICKUP = true", onDisable=r"_G.RB_CFG_GATHER_PICKUP = false")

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
              travelTo(pp + Vector3.new(0, 4, 0))
              task.wait(0.1)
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
    description="Third argument sent to Gather hit (1-5; server ignores >5)", min=1, max=5, step=1, default=3,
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
        travelTo(best.Position + Vector3.new(0, 3, 0))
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

sect("FARM", "Food")
add(id="eat_threshold", type="slider", tab="FARM", label="Auto eat / food hunger threshold",
    description="Eat or gather food when Hunger is at or below this", min=5, max=80, step=5, default=35,
    onChange=r"_G.RB_CFG_EAT_THRESHOLD = _G.RB_LAST_VALUE")

add(id="auto_eat", type="toggle", tab="FARM", label="Auto eat (best food in inventory when hungry)",
    description="Eats highest-food item in inventory (Cooked Meat 18, Roasted 15, Trail Food 20, etc.) when Hunger <= threshold", default=False,
    onEnable=COMMON + REQUIRE_PN + r"""
local function hungerNow()
  local ch = char()
  return tonumber(ch and ch:GetAttribute("Hunger")) or tonumber(plr:GetAttribute("Hunger")) or 100
end
_G.RB_T_auto_eat = task.spawn(function()
  while true do
    local ch = char()
    if ch then
      local hunger = hungerNow()
      local th = tonumber(_G.RB_CFG_EAT_THRESHOLD) or 35
      if hunger <= th and not ch:GetAttribute("Carrying") then
        local bestKey, bestFood = nil, 0
        if type(invNow()) == "table" then
          for _, e in ipairs(invNow()) do
            if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then
              local def = PN.Items and PN.Items[e.key]
              local fv = def and tonumber(def.food) or 0
              if fv > bestFood then bestFood, bestKey = fv, e.key end
            end
          end
        end
        if bestKey then
          pcall(function() Gather:FireServer("hold", bestKey) end)
          task.wait(0.12)
          pcall(function() Gather:FireServer("eat", bestKey) end)
          if type(_G.RB.log) == "function" then _G.RB.log("auto eat: " .. tostring(bestKey) .. " (hunger " .. math.floor(hunger) .. ")") end
          task.wait(1.05)
        else
          task.wait(0.8)
        end
      else
        task.wait(0.8)
      end
    else
      task.wait(0.7)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_auto_eat then pcall(task.cancel, _G.RB_T_auto_eat) _G.RB_T_auto_eat = nil end")

add(id="auto_food", type="toggle", tab="FARM", label="Auto food (harvest berries/mushrooms/crops when hungry & none in bag)",
    description="When Hunger <= threshold and no food in inventory: goes to nearest food/bush/crop node, fires the harvest prompt and takes the drops", default=False,
    onEnable=COMMON + REQUIRE_PN + r"""
local function hungerNow()
  local ch = char()
  return tonumber(ch and ch:GetAttribute("Hunger")) or tonumber(plr:GetAttribute("Hunger")) or 100
end
local function hasFoodInInv()
  if type(invNow()) ~= "table" then return false end
  for _, e in ipairs(invNow()) do
    if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then
      local def = PN.Items and PN.Items[e.key]
      if def and tonumber(def.food) then return true end
    end
  end
  return false
end
_G.RB_T_auto_food = task.spawn(function()
  while true do
    local root = hrp()
    if root then
      local th = tonumber(_G.RB_CFG_EAT_THRESHOLD) or 35
      if hungerNow() <= th + 5 and not hasFoodInInv() then
        local best, bestd = nil, 1e9
        for id, v in pairs(PN.live) do
          if type(v) == "table" and v.node then
            local k = v.node.kind
            if k == "food" or k == "bush" or k == "crop" then
              local d = (v.node.cf.Position - root.Position).Magnitude
              if d < bestd then bestd, best = d, v end
            end
          end
        end
        if best then
          local npos = best.node.cf.Position
          local rr = hrp()
          local dH = rr and Vector3.new(npos.X - rr.Position.X, 0, npos.Z - rr.Position.Z).Magnitude or 999
          if dH > 3.2 then travelTo(Vector3.new(npos.X, npos.Y + 3, npos.Z)) end
          local bestP, bestPD = nil, 16
          for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
              local at = string.lower(tostring(d.ActionText or ""))
              if (at:find("pick") or at:find("harvest") or at:find("reed")) and not at:find("job") then
                local pp = promptPos(d)
                if pp then
                  local pd = (pp - npos).Magnitude
                  if pd < bestPD then bestPD, bestP = pd, d end
                end
              end
            end
          end
          if bestP then
            local pp = promptPos(bestP)
            if pp then
              local rr2 = hrp()
              local dH2 = rr2 and Vector3.new(pp.X - rr2.Position.X, 0, pp.Z - rr2.Position.Z).Magnitude or 999
              if dH2 > 2.6 then travelTo(Vector3.new(pp.X, pp.Y + 3, pp.Z)) end
            end
            firePrompt(bestP)
            task.wait(0.4)
            local drops = workspace:FindFirstChild("Drops")
            if drops then
              for _, d in ipairs(drops:GetChildren()) do
                local part = partOf(d)
                if part and (part.Position - npos).Magnitude < 40 then
                  pcall(function() Gather:FireServer("take", part) end)
                  task.wait(0.06)
                end
              end
            end
            task.wait(0.5)
            if type(_G.RB.log) == "function" then _G.RB.log("auto food: harvested " .. tostring(best.node.kind)) end
          else
            task.wait(1.0)
          end
        else
          task.wait(1.2)
        end
      else
        task.wait(0.9)
      end
    else
      task.wait(0.8)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_auto_food then pcall(task.cancel, _G.RB_T_auto_food) _G.RB_T_auto_food = nil end")

sect("FARM", "Overlay")
add(id="farm_checklist", type="toggle", tab="FARM", label="Farm checklist overlay",
    description="Own toggle: top-left card with selected gear tier items + materials still needed; auto-updates with tier, inventory and which farm mode is running", default=True,
    onEnable=COMMON + r"""
local Items = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("Items"))
local defs = Items.def or Items
local TIERS = {
  ["Tier 1"] = { "StoneAxe", "StonePickaxe", "ThrowingSpear", "WoodenHelmet", "WoodenChestplate" },
  ["Tier 2"] = { "IronPickaxe" },
  ["Tier 3"] = { "CrystalAxe", "CrystalPickaxe" },
  ["Tier 4"] = { "SteelAxe", "SteelPickaxe", "StarforgeHammer", "SteelSword", "SteelBlade", "SteelHelmet", "SteelChestplate", "SteelShoulderGuns", "StarfallRig" },
  ["Tier 5"] = { "ShadeHood", "ShadeSuit", "Hushfang", "StarfallRig", "TrackerBand", "BountyTablet" },
}
local function tierKey()
  local s = tostring(_G.RB_CFG_GEAR_TIER or "Tier 1")
  for k in pairs(TIERS) do if string.sub(s, 1, #k) == k then return k end end
  return "Tier 1"
end
local parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
if _G.RB_FARMCHK then pcall(function() _G.RB_FARMCHK:Destroy() end) _G.RB_FARMCHK = nil end
local gui = Instance.new("ScreenGui"); gui.Name = "RB_FarmChecklist"; gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = parent
_G.RB_FARMCHK = gui
local frame = Instance.new("Frame")
frame.Position = UDim2.fromOffset(12, 58); frame.Size = UDim2.fromOffset(306, 260)
frame.BackgroundColor3 = Color3.fromRGB(13, 13, 17); frame.BackgroundTransparency = 0.08
frame.BorderSizePixel = 0; frame.Active = false; frame.Visible = false; frame.Parent = gui
local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(0, 8); cr.Parent = frame
local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(255, 145, 60); stroke.Thickness = 1.4; stroke.Transparency = 0.3; stroke.Parent = frame
local accent = Instance.new("Frame"); accent.Position = UDim2.fromOffset(0, 10); accent.Size = UDim2.fromOffset(3, 26)
accent.BackgroundColor3 = Color3.fromRGB(255, 145, 60); accent.BorderSizePixel = 0; accent.Parent = frame
local cr2 = Instance.new("UICorner"); cr2.CornerRadius = UDim.new(0, 2); cr2.Parent = accent
local title = Instance.new("TextLabel"); title.BackgroundTransparency = 1; title.Position = UDim2.fromOffset(14, 7); title.Size = UDim2.new(0.6, -14, 0, 18)
title.Text = "AUTO FARM"; title.Font = Enum.Font.GothamBold; title.TextSize = 14; title.TextColor3 = Color3.fromRGB(255, 170, 75)
title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = frame
local tierLabel = Instance.new("TextLabel"); tierLabel.BackgroundTransparency = 1; tierLabel.Position = UDim2.fromOffset(0, 8); tierLabel.Size = UDim2.new(0.4, -12, 0, 16)
tierLabel.Text = "TIER 1"; tierLabel.Font = Enum.Font.GothamBold; tierLabel.TextSize = 12; tierLabel.TextColor3 = Color3.fromRGB(235, 235, 240)
tierLabel.TextXAlignment = Enum.TextXAlignment.Right; tierLabel.Parent = frame
local sub = Instance.new("TextLabel"); sub.BackgroundTransparency = 1; sub.Position = UDim2.fromOffset(14, 24); sub.Size = UDim2.new(1, -28, 0, 14)
sub.Text = "checklist"; sub.Font = Enum.Font.GothamMedium; sub.TextSize = 10; sub.TextColor3 = Color3.fromRGB(140, 140, 150)
sub.TextXAlignment = Enum.TextXAlignment.Left; sub.Parent = frame
local div = Instance.new("Frame"); div.Position = UDim2.fromOffset(12, 42); div.Size = UDim2.new(1, -24, 0, 1)
div.BackgroundColor3 = Color3.fromRGB(255, 145, 60); div.BackgroundTransparency = 0.65; div.BorderSizePixel = 0; div.Parent = frame
local body = Instance.new("TextLabel"); body.BackgroundTransparency = 1; body.RichText = true; body.Position = UDim2.fromOffset(14, 48); body.Size = UDim2.new(1, -26, 1, -66)
body.Text = ""; body.Font = Enum.Font.GothamMedium; body.TextSize = 13; body.TextColor3 = Color3.fromRGB(238, 238, 242)
body.TextXAlignment = Enum.TextXAlignment.Left; body.TextYAlignment = Enum.TextYAlignment.Top; body.Parent = frame
local footer = Instance.new("TextLabel"); footer.BackgroundTransparency = 1; footer.Position = UDim2.new(0, 14, 1, -18); footer.Size = UDim2.new(1, -28, 0, 14)
footer.Text = ""; footer.RichText = true; footer.Font = Enum.Font.GothamMedium; footer.TextSize = 10; footer.TextColor3 = Color3.fromRGB(140, 140, 150)
footer.TextXAlignment = Enum.TextXAlignment.Left; footer.Parent = frame
local function hasTool(key)
  local nm = string.lower(string.gsub(tostring(defs[key] and defs[key].name or key), " ", ""))
  local c = plr.Character
  if c then
    for k, v in pairs(c:GetAttributes()) do
      if type(k) == "string" and string.sub(k, 1, 4) == "Wear" and type(v) == "string" then
        if v == key or string.lower(string.gsub(v, " ", "")) == nm then return true end
      end
    end
  end
  return false
end
_G.RB_C_farmchk = game:GetService("RunService").Heartbeat:Connect(function()
  local vis = (_G.RB_CFG_GATHER_ON or _G.RB_CFG_GEARAUTO_ON) and true or false
  if frame.Visible ~= vis then frame.Visible = vis end
  if not vis then return end
  local now = os.clock()
  if _G.RB_CHK_NEXT and now < _G.RB_CHK_NEXT then return end
  _G.RB_CHK_NEXT = now + 0.4
  local counts = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and e.key then
        local k = tostring(e.key)
        counts[k] = (counts[k] or 0) + (tonumber(e.n) or 0)
      end
    end
  end
  local tier = tierKey()
  local lines = {}
  local pool = {}
  for k, v in pairs(counts) do pool[k] = v end
  local roots, nodeMap = {}, {}
  local function addNode(parent, mat, depth, short)
    local key = (parent and parent.key or "root") .. ">" .. mat
    local n = nodeMap[key]
    if not n then
      n = { mat = mat, depth = depth, left = 0, children = {}, key = key }
      nodeMap[key] = n
      if parent then table.insert(parent.children, n) else table.insert(roots, n) end
    end
    n.left = n.left + short
    return n
  end
  local function consume(mat, qty, depth, parent)
    if qty <= 0 then return end
    local have = pool[mat] or 0
    local use = math.min(have, qty)
    pool[mat] = have - use
    local short = qty - use
    if short <= 0 then return end
    local node = addNode(parent, mat, depth, short)
    local d = defs[mat]
    if d and type(d.cost) == "table" and depth < 4 then
      for _, c in ipairs(d.cost) do consume(tostring(c[1]), (tonumber(c[2]) or 1) * short, depth + 1, node) end
    end
  end
  local haveCount, totalCount = 0, 0
  local itemLines = {}
  for _, key in ipairs(TIERS[tier] or {}) do
    totalCount = totalCount + 1
    local have = (counts[key] or 0) > 0 or hasTool(key)
    if have then haveCount = haveCount + 1 end
    local name = tostring(defs[key] and defs[key].name or key)
    if have then
      itemLines[#itemLines + 1] = '<font color="#7DFF9B">●</font> <font color="#F2F2F5">' .. name .. '</font>'
    else
      itemLines[#itemLines + 1] = '<font color="#6E6E78">○</font> <font color="#B9B9C2">' .. name .. '</font>'
      if defs[key] and type(defs[key].cost) == "table" then
        for _, c in ipairs(defs[key].cost) do consume(tostring(c[1]), tonumber(c[2]) or 1, 0, nil) end
      end
    end
  end
  local flat = {}
  local function flatten(list, depth)
    table.sort(list, function(a, b) return a.left > b.left end)
    for _, n in ipairs(list) do
      flat[#flat + 1] = { mat = n.mat, depth = depth, left = n.left }
      if #n.children > 0 then flatten(n.children, depth + 1) end
    end
  end
  -- required mining tool for crystal/starmetal parts
  local needPick = 0
  local seenScan = {}
  local function scanCosts(key, depth)
    if depth > 4 or seenScan[key] then return end
    seenScan[key] = true
    local d = defs[key]
    if not d or type(d.cost) ~= "table" then return end
    for _, c in ipairs(d.cost) do
      local cm = tostring(c[1])
      if cm == "CrystalShard" then needPick = math.max(needPick, 2)
      elseif cm == "SteelOre" or cm == "SteelIngot" then needPick = math.max(needPick, 3) end
      if defs[cm] and type(defs[cm].cost) == "table" then scanCosts(cm, depth + 1) end
    end
  end
  for _, key in ipairs(TIERS[tier] or {}) do
    if not ((counts[key] or 0) > 0 or hasTool(key)) then scanCosts(key, 0) end
  end
  local toolKey = nil
  if needPick >= 3 then toolKey = "CrystalPickaxe"
  elseif needPick == 2 then toolKey = "IronPickaxe" end
  local toolHave, toolName = true, ""
  if toolKey then
    toolHave = (counts[toolKey] or 0) > 0 or hasTool(toolKey)
    toolName = tostring(defs[toolKey] and defs[toolKey].name or toolKey)
    if not toolHave then consume(toolKey, 1, 0) end
  end
  flatten(roots, 0)
  local rows = flat
  lines[#lines + 1] = '<font color="#FFAA4A"><b>ITEMS</b></font>  <font color="#8C8C96">' .. haveCount .. '/' .. totalCount .. '</font>'
  for _, l in ipairs(itemLines) do lines[#lines + 1] = l end
  if toolKey then
    lines[#lines + 1] = ""
    lines[#lines + 1] = '<font color="#FFAA4A"><b>TOOL NEEDED</b></font>'
    if toolHave then
      lines[#lines + 1] = '<font color="#7DFF9B">●</font> <font color="#F2F2F5">' .. toolName .. ' (have)</font>'
    else
      lines[#lines + 1] = '<font color="#FF8A8A">○</font> <font color="#FFB3B3">' .. toolName .. ' (need for Crystal Shard / Starmetal)</font>'
    end
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = '<font color="#FFAA4A"><b>MATERIALS LEFT</b></font>'
  if #rows == 0 then
    lines[#lines + 1] = '<font color="#7DFF9B">● All materials ready</font>'
  else
    for i, m in ipairs(rows) do
      if i > 14 then lines[#lines + 1] = '<font color="#8C8C96">+ ' .. tostring(#rows - 14) .. ' more…</font>' break end
      if m.depth > 0 then
        lines[#lines + 1] = '<font color="#8C8C96">    ↳ </font><font color="#D9D9DF">' .. m.mat .. '</font>  <font color="#FFD166"><b>x' .. tostring(m.left) .. '</b></font>'
      else
        lines[#lines + 1] = '<font color="#8C8C96">●</font> <font color="#F2F2F5">' .. m.mat .. '</font>   <font color="#FFD166"><b>x' .. tostring(m.left) .. '</b></font>'
      end
    end
  end
  body.Text = table.concat(lines, "\n")
  tierLabel.Text = string.upper(tier)
  local g = _G.RB_CFG_GATHER_ON and '<font color="#7DFF9B">ON</font>' or '<font color="#6E6E78">off</font>'
  local ga = _G.RB_CFG_GEARAUTO_ON and '<font color="#7DFF9B">ON</font>' or '<font color="#6E6E78">off</font>'
  footer.Text = "auto gather " .. g .. "   ·   gear auto " .. ga
  local h = 66 + (#lines) * 16 + 14
  if h < 120 then h = 120 end
  frame.Size = UDim2.fromOffset(306, h)
end)
""",
    onDisable=r"if _G.RB_C_farmchk then pcall(function() _G.RB_C_farmchk:Disconnect() end) _G.RB_C_farmchk = nil end if _G.RB_FARMCHK then pcall(function() _G.RB_FARMCHK:Destroy() end) _G.RB_FARMCHK = nil end _G.RB_CHK_NEXT = nil")

sect("FARM", "Jobs")
add(id="farm_job_name", type="dropdown", tab="FARM", label="Job to take",
    description="Fired through the Jobs remote (no walking to the board)", default="Harvester",
    options=["Harvester", "Engineer", "Farmer", "Hunter", "Tailor", "Warrior", "Barber", "Bounty Hunter"],
    onChange=r"_G.RB_CFG_JOB = _G.RB_LAST_VALUE")

add(id="farm_auto_job", type="toggle", tab="FARM", label="Take job (remote, instant)",
    description="Fires Jobs:FireServer('take', job) - toggle on again to re-take", default=False,
    onEnable=COMMON + r"""
local Jobs = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Jobs")
local job = _G.RB_CFG_JOB or "Harvester"
pcall(function() Jobs:FireServer("take", job) end)
if type(_G.RB.log) == "function" then _G.RB.log("job: take " .. job) end
""",
    onDisable=r"")

# ------------------------------------------------------------------ COMBAT
sect("COMBAT", "Attacks")
add(id="combat_auto_swing", type="toggle", tab="COMBAT", label="Auto swing (equipped tool - game CombatAttack, no clicks)",
    description="Equips a tool and triggers the game's own CombatAttack (tool swing + Gather hit + FX) without mouse clicks", default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_swing = task.spawn(function()
  while true do
    local c = char(); local h = hum()
    if h and c then
      local tool = h:FindFirstChildOfClass("Tool")
      if not tool then
        local bp = plr:FindFirstChild("Backpack")
        tool = bp and bp:FindFirstChildWhichIsA("Tool")
        if tool then pcall(function() h:EquipTool(tool) end) task.wait(0.15) end
      end
      if tool then
        if not combatAttack() then pcall(function() tool:Activate() end) end
      end
    end
    task.wait(0.28 + math.random() * 0.1)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_swing then pcall(task.cancel, _G.RB_T_combat_swing) _G.RB_T_combat_swing = nil end")

add(id="combat_auto_punch", type="toggle", tab="COMBAT", label="Auto punch (game CombatAttack - no clicks)",
    description="Calls the game's CombatAttack directly - no mouse clicks, never touches any UI", default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_punch = task.spawn(function()
  while true do
    if not combatAttack() then
      pcall(function() game:GetService("ReplicatedStorage").Remotes.AnimAction:FireServer("PunchJab") end)
    end
    task.wait((tonumber(_G.RB_CFG_PUNCH_DELAY) or 180) / 1000)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_punch then pcall(task.cancel, _G.RB_T_combat_punch) _G.RB_T_combat_punch = nil end")

add(id="combat_punch_delay", type="slider", tab="COMBAT", label="Punch delay (ms)", min=80, max=600, step=20, default=180,
    onChange=r"_G.RB_CFG_PUNCH_DELAY = _G.RB_LAST_VALUE")

add(id="combat_killaura", type="toggle", tab="COMBAT", label="Kill aura (auto face + step in + CombatAttack)",
    description="Finds nearest player in range, faces them, moves within fist reach and attacks via game CombatAttack - no aim from you, no clicks", default=False,
    onEnable=COMMON + r"""
_G.RB_T_combat_aura = task.spawn(function()
  local plrs = game:GetService("Players")
  local lastLog = 0
  while true do
    local c = char(); local h = hum(); local r = hrp()
    if h and c and r then
      local range = tonumber(_G.RB_CFG_KILLAURA_RANGE) or 40
      local best, bestd = nil, range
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
        local r2 = hrp()
        if r2 then
          local to = best.Position - r2.Position
          local dist = to.Magnitude
          local flat = Vector3.new(to.X, 0, to.Z)
          if flat.Magnitude > 0.05 then
            pcall(function() r2.CFrame = CFrame.lookAt(r2.Position, r2.Position + flat.Unit) end)
          end
          if dist > 4.5 then
            local model = best.Parent
            local Combat = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat")
            local AnimAction = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("AnimAction")
            local step = math.random(1, 3)
            pcall(function() Combat:FireServer("hit", step, { model }) end)
            pcall(function() AnimAction:FireServer("PunchJab") end)
          else
            if not combatAttack() then
              lastLog = lastLog + 1
              if lastLog % 40 == 1 and type(_G.RB.log) == "function" then _G.RB.log("killaura: CombatAttack not found") end
            end
          end
        end
      end
    end
    task.wait(0.32)
  end
end)
""",
    onDisable=r"if _G.RB_T_combat_aura then pcall(task.cancel, _G.RB_T_combat_aura) _G.RB_T_combat_aura = nil end")

add(id="combat_killaura_range", type="slider", tab="COMBAT", label="Kill aura range", min=10, max=120, step=5, default=40,
    onChange=r"_G.RB_CFG_KILLAURA_RANGE = _G.RB_LAST_VALUE")

AIM_CORE = r"""
local plrs = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local KEYMAP = { R = Enum.KeyCode.R, T = Enum.KeyCode.T, Q = Enum.KeyCode.Q, E = Enum.KeyCode.E, F = Enum.KeyCode.F, C = Enum.KeyCode.C, X = Enum.KeyCode.X, V = Enum.KeyCode.V, G = Enum.KeyCode.G }
local function aimActive()
  local k = tostring(_G.RB_CFG_AIM_KEY or "Always")
  if k == "Always" then return true end
  if k == "MouseButton2" then return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end
  local kc = KEYMAP[k]
  if not kc then return false end
  return UIS:IsKeyDown(kc)
end
local function findAimTarget(me)
  local range = tonumber(_G.RB_CFG_LOCK_RANGE) or 150
  local mode = tostring(_G.RB_CFG_AIM_TARGET or "Players")
  local best, bestd = nil, range
  local function consider(c)
    local pr = c:FindFirstChild("HumanoidRootPart")
    local ph = c:FindFirstChildOfClass("Humanoid")
    if pr and ph and ph.Health > 0 then
      local d = (pr.Position - me.Position).Magnitude
      if d < bestd then bestd, best = d, pr end
    end
  end
  local cam2 = workspace.CurrentCamera
  local fovR = (tonumber(_G.RB_CFG_FOV_SIZE) or 250) / 2
  local vs = cam2 and cam2.ViewportSize
  local cx0, cy0 = vs and vs.X / 2 or 0, vs and vs.Y / 2 or 0
  local function inFov(pos)
    if not cam2 then return true end
    local sp = cam2:WorldToViewportPoint(pos)
    if sp.Z <= 0 then return false end
    local dx, dy = sp.X - cx0, sp.Y - cy0
    return (dx * dx + dy * dy) <= fovR * fovR
  end
  if mode == "Players" or mode == "Both" then
    for _, p in ipairs(plrs:GetPlayers()) do
      if p ~= plr and p.Character then
        local pr0 = p.Character:FindFirstChild("HumanoidRootPart")
        if pr0 and inFov(pr0.Position) then consider(p.Character) end
      end
    end
  end
  if mode == "Animals" or mode == "Both" then
    for _, nm in ipairs({ "Animals", "Mobs", "Creatures", "Critters" }) do
      local folder = workspace:FindFirstChild(nm)
      if folder then
        for _, m in ipairs(folder:GetDescendants()) do
          if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") then
            local pr0 = m:FindFirstChild("HumanoidRootPart")
            if pr0 and inFov(pr0.Position) then consider(m) end
          end
        end
      end
    end
  end
  return best
end
local lastAimT = os.clock()
local function aimCamStep()
  local cam = workspace.CurrentCamera
  local me = hrp()
  local now = os.clock()
  lastAimT = now
  if not me then _G.RB_AIM_TARGET = nil return nil, false, cam end
  if not aimActive() then _G.RB_AIM_TARGET = nil return nil, false, cam end
  local target = findAimTarget(me)
  _G.RB_AIM_TARGET = target
  if target then
    local d = target.Position - me.Position
    local flat = Vector3.new(d.X, 0, d.Z)
    if flat.Magnitude > 0.05 then
      flat = flat.Unit
      pcall(function() me.CFrame = CFrame.lookAt(me.Position, me.Position + flat) end)
    end
  end
  return target, true, cam
end
"""

add(id="combat_ranged", type="toggle", tab="COMBAT", label="Ranged aimbot (spear / bow / guns)",
    description="Smooth camera aim at target while activation key is held; auto-activates ranged tool", default=False,
    onEnable=COMMON + AIM_CORE + r"""
local function step()
  local target, active = aimCamStep()
  if not target or not active then return end
  local h = hum()
  if not h then return end
  local tool = h:FindFirstChildOfClass("Tool")
  local function isRanged(n) n = string.lower(n); return n:find("spear") or n:find("bow") or n:find("gun") or n:find("rifle") or n:find("shoulder") or n:find("blade") end
  if not (tool and isRanged(tool.Name)) then
    local bp = plr:FindFirstChild("Backpack")
    if bp then
      for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") and isRanged(t.Name) then pcall(function() h:EquipTool(t) end) break end
      end
    end
    return
  end
  if not _G.RB_RANGED_NEXT or os.clock() >= _G.RB_RANGED_NEXT then
    _G.RB_RANGED_NEXT = os.clock() + 0.4
    pcall(function() tool:Activate() end)
    clickWorld()
  end
end
pcall(function() RS:UnbindFromRenderStep("rb_ranged") end)
RS:BindToRenderStep("rb_ranged", Enum.RenderPriority.Camera.Value + 1, step)
""",
    onDisable=r"pcall(function() game:GetService('RunService'):UnbindFromRenderStep('rb_ranged') end) _G.RB_AIM_TARGET = nil")

add(id="combat_autolock", type="toggle", tab="COMBAT", label="Auto lock target (smooth camera aim)",
    description="Smoothly rotates your CAMERA toward the nearest target while the activation key is held", default=False,
    onEnable=COMMON + AIM_CORE + r"""
local function step()
  aimCamStep()
end
pcall(function() RS:UnbindFromRenderStep("rb_autolock") end)
RS:BindToRenderStep("rb_autolock", Enum.RenderPriority.Camera.Value + 1, step)
""",
    onDisable=r"pcall(function() game:GetService('RunService'):UnbindFromRenderStep('rb_autolock') end) _G.RB_AIM_TARGET = nil")

add(id="combat_aim_key", type="dropdown", tab="COMBAT", label="Aim activation button",
    description="Hold this button to aim / lock (Always = always on)", default="Always",
    options=["Always", "R", "T", "Q", "E", "F", "C", "X", "V", "G", "MouseButton2"],
    onChange=r"_G.RB_CFG_AIM_KEY = _G.RB_LAST_VALUE")

add(id="combat_aim_target", type="dropdown", tab="COMBAT", label="Aim target",
    description="What the camera lock/aimbot selects", default="Players",
    options=["Players", "Animals", "Both"],
    onChange=r"_G.RB_CFG_AIM_TARGET = _G.RB_LAST_VALUE")

add(id="combat_aim_smooth", type="slider", tab="COMBAT", label="Aim smoothness / speed",
    description="1 = slow smooth drag, 30 = snappy", min=1, max=30, step=1, default=12,
    onChange=r"_G.RB_CFG_AIM_SMOOTH = _G.RB_LAST_VALUE")

add(id="combat_lockrange", type="slider", tab="COMBAT", label="Lock range", min=20, max=500, step=10, default=150,
    onChange=r"_G.RB_CFG_LOCK_RANGE = _G.RB_LAST_VALUE")

FOV_CODE = r"""
local plr = game:GetService("Players").LocalPlayer
local function fovGui()
  local g = _G.RB_FOV_GUI
  if g and g.Parent then return g end
  local parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:FindFirstChild("PlayerGui")
  g = Instance.new("ScreenGui"); g.Name = "RB_FOV"; g.ResetOnSpawn = false; g.IgnoreGuiInset = true
  g.Parent = parent
  local c = Instance.new("Frame"); c.Name = "Circle"; c.AnchorPoint = Vector2.new(0.5, 0.5); c.Position = UDim2.fromScale(0.5, 0.5)
  c.BackgroundTransparency = 1; c.BorderSizePixel = 0; c.Active = false; c.Parent = g
  local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(1, 0); corner.Parent = c
  local st = Instance.new("UIStroke"); st.Thickness = 2; st.Color = Color3.fromRGB(255, 255, 255); st.Transparency = 0.25; st.Parent = c
  local dot = Instance.new("Frame"); dot.AnchorPoint = Vector2.new(0.5, 0.5); dot.Position = UDim2.fromScale(0.5, 0.5)
  dot.Size = UDim2.fromOffset(4, 4); dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255); dot.BorderSizePixel = 0; dot.Parent = c
  local dc = Instance.new("UICorner"); dc.CornerRadius = UDim.new(1, 0); dc.Parent = dot
  _G.RB_FOV_GUI = g
  return g
end
local function fovDraw()
  local g = fovGui()
  local c = g:FindFirstChild("Circle")
  if c then
    local sz = math.clamp(tonumber(_G.RB_CFG_FOV_SIZE) or 250, 50, 1000)
    c.Size = UDim2.fromOffset(sz, sz)
  end
end
"""
add(id="combat_fov", type="toggle", tab="COMBAT", label="FOV circle (aimbot lock visual)",
    description="Draws a circle centered on your screen; size set by slider", default=False,
    onEnable=COMMON + FOV_CODE + r"""
fovDraw()
""",
    onDisable=r"if _G.RB_FOV_GUI then pcall(function() _G.RB_FOV_GUI:Destroy() end) _G.RB_FOV_GUI = nil end")

add(id="combat_fov_size", type="slider", tab="COMBAT", label="FOV circle size", min=50, max=1000, step=10, default=250,
    onChange=FOV_CODE + r"""
_G.RB_CFG_FOV_SIZE = _G.RB_LAST_VALUE
if _G.RB_FOV_GUI and _G.RB_FOV_GUI.Parent then fovDraw() end
""")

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
      if h.WalkSpeed ~= 16 then h.WalkSpeed = 16 end
      local jp = tonumber(_G.RB_CFG_JUMP)
      if jp and jp > 0 then h.UseJumpPower = true; h.JumpPower = jp end
    end
  end)
end
"""

sect("PLAYER", "Character")
add(id="player_speed", type="slider", tab="PLAYER", label="Walk speed (CFrame boosted run)",
    description="Runs at normal speed + a CFrame boost along your move direction, grounded + upright, physics still active", min=16, max=300, step=1, default=16,
    onChange=r"""
local plr = game:GetService("Players").LocalPlayer
local v = tonumber(_G.RB_LAST_VALUE) or 16
_G.RB_CFG_SPEED = v
_G.RB_CFG_CFWALK = v
local c = plr.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if h then h.WalkSpeed = 16 end

local RS = game:GetService("RunService")
local function startCframeWalk()
  if _G.RB_C_cframewalk then pcall(function() _G.RB_C_cframewalk:Disconnect() end) end
  _G.RB_C_cframewalk = RS.Heartbeat:Connect(function(dt)
    local ch = plr.Character
    local hh = ch and ch:FindFirstChildOfClass("Humanoid")
    local r = ch and ch:FindFirstChild("HumanoidRootPart")
    if not (hh and r) then return end
    if hh.WalkSpeed ~= 16 then hh.WalkSpeed = 16 end
    local sp = tonumber(_G.RB_CFG_CFWALK) or 16
    if sp <= 16 then return end
    local md = hh.MoveDirection
    if not md or md.Magnitude < 0.01 then return end
    local flat = Vector3.new(md.X, 0, md.Z)
    if flat.Magnitude < 0.01 then return end
    flat = flat.Unit
    local pos = r.Position
    local newPos = pos + flat * ((sp - 16) * dt)
    local state = hh:GetState()
    local grounded = state == Enum.HumanoidStateType.Running or state == Enum.HumanoidStateType.RunningNoPhysics or state == Enum.HumanoidStateType.Landed or state == Enum.HumanoidStateType.Idle or state == Enum.HumanoidStateType.Climbing
    if grounded then
      local params = RaycastParams.new()
      params.FilterType = Enum.RaycastFilterType.Exclude
      params.FilterDescendantsInstances = { ch }
      local hit = workspace:Raycast(pos + Vector3.new(0, 3, 0), Vector3.new(0, -30, 0), params)
      local hit2 = workspace:Raycast(newPos + Vector3.new(0, 3, 0), Vector3.new(0, -30, 0), params)
      if hit and hit2 then
        local keep = pos.Y - hit.Position.Y
        local wantY = hit2.Position.Y + keep
        newPos = Vector3.new(newPos.X, pos.Y + (wantY - pos.Y) * 0.65, newPos.Z)
      end
    end
    local rot = r.CFrame - pos
    r.CFrame = CFrame.new(newPos) * rot
  end)
end

if v > 16 then startCframeWalk() else
  if _G.RB_C_cframewalk then pcall(function() _G.RB_C_cframewalk:Disconnect() end) _G.RB_C_cframewalk = nil end
end
""")

add(id="player_jump", type="slider", tab="PLAYER", label="Jump power", description="Boosted jump (JumpPower + vertical velocity on jump)", min=50, max=500, step=5, default=50,
    onChange=r"""
local plr = game:GetService("Players").LocalPlayer
local v = tonumber(_G.RB_LAST_VALUE) or 50
_G.RB_CFG_JUMP = v
local RS = game:GetService("RunService")
if not _G.RB_C_STATLOOP then
  _G.RB_C_STATLOOP = RS.Heartbeat:Connect(function()
    local cc = plr.Character
    local hh0 = cc and cc:FindFirstChildOfClass("Humanoid")
    if hh0 then
      if hh0.WalkSpeed ~= 16 then hh0.WalkSpeed = 16 end
      local jp0 = tonumber(_G.RB_CFG_JUMP)
      if jp0 and jp0 > 0 then hh0.UseJumpPower = true; hh0.JumpPower = jp0 end
    end
  end)
end
local c = plr.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
if h then h.UseJumpPower = true; h.JumpPower = v end
local UIS = game:GetService("UserInputService")
if _G.RB_C_jumpboost then pcall(function() _G.RB_C_jumpboost:Disconnect() end) end
_G.RB_C_jumpboost = UIS.JumpRequest:Connect(function()
  local ch = plr.Character
  local hh = ch and ch:FindFirstChildOfClass("Humanoid")
  local rr = ch and ch:FindFirstChild("HumanoidRootPart")
  if not (hh and rr) then return end
  if hh.Health <= 0 then return end
  local jp = tonumber(_G.RB_CFG_JUMP) or 50
  if jp <= 50 then
    pcall(function() hh.Jump = true end)
    return
  end
  local grounded = hh.FloorMaterial ~= Enum.Material.Air
  if grounded then
    hh.UseJumpPower = true; hh.JumpPower = jp
    pcall(function() hh.Jump = true end)
    task.defer(function()
      local r2 = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
      if r2 then
        local up = r2.CFrame.UpVector
        local vel = r2.AssemblyLinearVelocity
        local along = vel:Dot(up)
        local tangent = vel - up * along
        r2.AssemblyLinearVelocity = tangent + up * math.max(along, jp + 2)
      end
    end)
  end
end)
""")

add(id="player_reset_stats", type="button", tab="PLAYER", label="Reset speed & jump",
    description="Walk speed 16, CFrame walk off, jump 50",
    onClick=r"""
local plr = game:GetService("Players").LocalPlayer
_G.RB_CFG_SPEED = 16
_G.RB_CFG_CFWALK = 16
_G.RB_CFG_JUMP = 50
if _G.RB_C_cframewalk then pcall(function() _G.RB_C_cframewalk:Disconnect() end) _G.RB_C_cframewalk = nil end
if _G.RB_C_jumpboost then pcall(function() _G.RB_C_jumpboost:Disconnect() end) _G.RB_C_jumpboost = nil end
local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
if h then h.WalkSpeed = 16; h.UseJumpPower = true; h.JumpPower = 50 end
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
  local sawOwner = false
  for _ = 1, 8 do
    anc = anc.Parent
    if not anc then break end
    local o = anc:GetAttribute("Owner")
    if o ~= nil then
      sawOwner = true
      return o == plr.UserId
    end
  end
  -- no Owner attr: check explicit placed-by / built-by user attrs only (never nation/faction)
  anc = prompt
  for _ = 1, 8 do
    anc = anc.Parent
    if not anc then break end
    for _, key in ipairs({ "PlacedBy", "BuiltBy", "Builder", "FinishedBy", "ForgedBy" }) do
      local v = anc:GetAttribute(key)
      if type(v) == "number" and v == plr.UserId then return true end
    end
  end
  return false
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
              travelTo(part.Position + Vector3.new(0, 3, 0))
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
            travelTo(best.node.cf.Position + Vector3.new(0, 4, 0))
            pcall(function() Gather:FireServer("hit", best.node.id, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5)) end)
          end
        end
      end
      local pp = promptPos(prompt)
      if pp then
        travelTo(pp + Vector3.new(0, 3, 0))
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

add(id="build_auto_upgrade", type="toggle", tab="BUILD", label="Auto upgrade station (Upgrade to Lv N prompt)",
    description="Walks to the nearest 'Upgrade to Lv N' prompt (bench / forge / smith) and fires it with E; needs materials", default=False,
    onEnable=COMMON + r"""
local function upgradePromptNear(r, maxd)
  local best, bestd = nil, maxd or 150
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") and d.Enabled then
      local at = string.lower(tostring(d.ActionText or ""))
      if at:find("upgrade to lv") then
        local pp = promptPos(d)
        if pp then
          local dist = (pp - r.Position).Magnitude
          if dist < bestd then bestd, best = dist, d end
        end
      end
    end
  end
  return best, bestd
end
_G.RB_T_build_upgrade = task.spawn(function()
  while true do
    local r = hrp()
    if r then
      local pr, dist = upgradePromptNear(r, 150)
      if pr then
        local pp = promptPos(pr)
        if pp and dist > 25 then
          travelTo(pp + Vector3.new(0, 4, 0))
        end
        if type(_G.RB.log) == "function" then _G.RB.log("upgrade: " .. tostring(pr.ActionText)) end
        firePrompt(pr)
        task.wait(2.5)
      else
        task.wait(1.5)
      end
    else
      task.wait(1)
    end
  end
end)
""",
    onDisable=r"if _G.RB_T_build_upgrade then pcall(task.cancel, _G.RB_T_build_upgrade) _G.RB_T_build_upgrade = nil end")

add(id="build_place_item", type="dropdown", tab="BUILD", label="Bench to place (auto place)",
    description="Plan to ghost-place at your Building Table", default="CraftingTable",
    options=["CraftingTable", "BuildingTable", "Blacksmith", "Forge", "Campfire"],
    onChange=r"_G.RB_CFG_PLACE_ITEM = _G.RB_LAST_VALUE")

add(id="build_auto_place", type="toggle", tab="BUILD", label="Auto place bench (ghost + click)",
    description="Teleports to your Building Table, starts the plan, aims at the ground and clicks to place (server still checks mats/stage)", default=False,
    onEnable=COMMON + r"""
local BuildPlans = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("BuildPlans"))
local function findBuildTest()
  local roots = {}
  pcall(function() if gethui then roots[#roots + 1] = gethui() end end)
  pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
  pcall(function() roots[#roots + 1] = plr:FindFirstChild("PlayerGui") end)
  local seen = {}
  for _, root in ipairs(roots) do
    if root then
      for _, g in ipairs(root:GetChildren()) do
        if not seen[g] then
          seen[g] = true
          for _, d in ipairs(g:GetDescendants()) do
            if d:IsA("BindableFunction") and d.Name == "Test" then
              local ok, res = pcall(function() return d:Invoke("status") end)
              if ok and type(res) == "string" and res:find("placing=") then return d end
            end
          end
        end
      end
    end
  end
end
local function planKeyFor(want)
  local w = string.lower(string.gsub(tostring(want or ""), "%s+", ""))
  local def = BuildPlans.def or {}
  for k, v in pairs(def) do
    local n = string.lower(string.gsub(tostring(v.name or k), "%s+", ""))
    local kk = string.lower(string.gsub(tostring(k), "%s+", ""))
    if kk == w or n == w or n:find(w, 1, true) or kk:find(w, 1, true) then return k end
  end
  if def[want] then return want end
end
local function tpToModel(prefix)
  local folder = workspace:FindFirstChild("Buildings") or workspace
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), prefix, 1, true) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      local r = hrp()
      if part and r then travelTo(part.Position + Vector3.new(0, 5, 0)); return m end
    end
  end
end
local function groundAhead(root, dist)
  local p = root.Position + root.CFrame.LookVector * dist
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances = { plr.Character }
  local hit = workspace:Raycast(p + Vector3.new(0, 30, 0), Vector3.new(0, -80, 0), params)
  if hit then return hit.Position end
  return p
end
_G.RB_T_build_place = task.spawn(function()
  task.wait(0.5)
  local tf = findBuildTest()
  if not tf then
    if type(_G.RB.log) == "function" then _G.RB.log("place: Building plans handler not found - open Building Table once") end
    return
  end
  local want = _G.RB_CFG_PLACE_ITEM or "CraftingTable"
  local key = planKeyFor(want)
  if not key then if type(_G.RB.log) == "function" then _G.RB.log("place: no plan key for " .. want) end return end
  if type(_G.RB.log) == "function" then _G.RB.log("place: plan " .. tostring(key)) end
  tpToModel("buildingtable")
  local root = hrp()
  if not root then return end
  pcall(function() tf:Invoke("start", key) end)
  task.wait(0.25)
  for _, d in ipairs({ 8, 10, 12, 6, 14, 18 }) do
    root = hrp()
    if root then
      local gp = groundAhead(root, d)
      pcall(function() tf:Invoke("aim", gp) end)
      task.wait(0.45)
      local st = select(2, pcall(function() return tf:Invoke("status") end))
      if type(st) == "string" and st:find("ok=true") then
        pcall(function() tf:Invoke("click") end)
        task.wait(1.2)
        if type(_G.RB.log) == "function" then _G.RB.log("place: clicked d=" .. d .. " | " .. st) end
        break
      else
        if type(_G.RB.log) == "function" then _G.RB.log("place d=" .. d .. ": " .. tostring(st)) end
      end
    end
    task.wait(0.3)
  end
  pcall(function() tf:Invoke("stop") end)
end)
""",
    onDisable=r"if _G.RB_T_build_place then pcall(task.cancel, _G.RB_T_build_place) _G.RB_T_build_place = nil end")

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

add(id="traits_faction", type="dropdown", tab="TRAITS", label="Faction to pick after reroll",
    description="Auto = current nation (waits spawn cooldown; falls back to an open faction if full)", default="Auto (my nation)",
    options=["Auto (my nation)", "Wazzan's", "himdelers", "KORKO GREAT EMPIRE", "Viltrumite"],
    onChange=r"_G.RB_CFG_FACTION = _G.RB_LAST_VALUE")

add(id="traits_faction_refresh", type="button", tab="TRAITS", label="Refresh faction list (live nations)",
    onClick=r"""
local RS = game:GetService("ReplicatedStorage")
local nf = RS:FindFirstChild("Nations") or workspace:FindFirstChild("Nations")
local list = {}
if nf then
  for _, n in ipairs(nf:GetChildren()) do
    list[#list + 1] = { id = tonumber(n.Name) or 999, name = tostring(n:GetAttribute("Name") or n.Name) }
  end
end
table.sort(list, function(a, b) return a.id < b.id end)
local opts = { "Auto (my nation)" }
for _, x in ipairs(list) do opts[#opts + 1] = x.name end
for _, f in ipairs(_G.RB_FEATURES or {}) do
  if f.id == "traits_faction" then f.options = opts end
end
if type(_G.RB_UI_REBUILD) == "function" then pcall(_G.RB_UI_REBUILD) end
if type(_G.RB.log) == "function" then _G.RB.log("factions: " .. table.concat(opts, ", ")) end
""")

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
      local function norm(s) return string.upper((string.gsub(tostring(s or ""), "%s+", ""))) end
      local function inGame() return plr.Character ~= nil and not plr:GetAttribute("InMenu") end
      local function menuGui()
        local pg = plr:FindFirstChild("PlayerGui")
        return pg and pg:FindFirstChild("MainMenu")
      end
      local function findBtn(txt, visibleOnly)
        local mm = menuGui(); if not mm then return nil end
        local w = norm(txt)
        for _, d in ipairs(mm:GetDescendants()) do
          if d:IsA("TextButton") and ((not visibleOnly) or d.Visible) and norm(d.Text) == w then return d end
        end
      end
      local function clickEl(el)
        if not el then return false end
        pcall(function() firesignal(el.Activated) end)
        return true
      end
      local nationsFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Nations") or workspace:FindFirstChild("Nations")
      local nationNames = {}
      if nationsFolder then
        for _, n in ipairs(nationsFolder:GetChildren()) do
          local id = tonumber(n.Name)
          if id then nationNames[id] = tostring(n:GetAttribute("Name") or n.Name) end
        end
      end
      local function nationIdByName(name)
        local w = norm(name)
        for id, nm in pairs(nationNames) do if norm(nm) == w then return id end end
      end
      local function seatCards()
        local mm = menuGui(); if not mm then return {} end
        local list = {}
        for _, d in ipairs(mm:GetDescendants()) do
          if d:IsA("TextButton") and d.Size and d.Size.X.Offset == 205 and d.Size.Y.Offset == 330 then
            local texts = {}
            for _, lab in ipairs(d:GetDescendants()) do
              if lab:IsA("TextLabel") then
                local t = string.gsub(tostring(lab.Text or ""), "%s+", " ")
                if #t > 0 then texts[#texts + 1] = t end
              end
            end
            list[#list + 1] = { b = d, texts = texts, x = d.AbsolutePosition.X }
          end
        end
        table.sort(list, function(a, b) return a.x < b.x end)
        return list
      end
      local function cardNation(s)
        for _, t in ipairs(s.texts) do
          local u = norm(t)
          for id, nm in pairs(nationNames) do if norm(nm) == u then return id end end
        end
      end
      local function cardStatus(s)
        local st = ""
        for _, t in ipairs(s.texts) do
          local l = string.lower(t)
          if string.find(l, "seat") or string.find(l, "open to you") then st = t end
        end
        return st
      end
      local function desiredNation()
        local sel = tostring(_G.RB_CFG_FACTION or "Auto (my nation)")
        if string.find(string.lower(sel), "auto") then return tonumber(plr:GetAttribute("Nation")) or 1 end
        return nationIdByName(sel) or tonumber(plr:GetAttribute("Nation")) or 1
      end
      local function pickSeat(cards, prefId)
        local chosen
        for _, s in ipairs(cards) do if cardNation(s) == prefId then chosen = s break end end
        local isAuto = string.find(string.lower(tostring(_G.RB_CFG_FACTION or "auto")), "auto") ~= nil
        if chosen and string.find(string.lower(cardStatus(chosen)), "no seats") then chosen = nil end
        if not chosen and isAuto then
          for _, s in ipairs(cards) do
            if string.find(string.lower(cardStatus(s)), "seats open") then chosen = s break end
          end
        end
        if not chosen then
          for _, s in ipairs(cards) do
            if string.find(string.lower(cardStatus(s)), "seats open") then chosen = s break end
          end
        end
        if not chosen then chosen = cards[prefId] or cards[1] end
        return chosen
      end
      local function tryEnterViaUI()
        for attempt = 1, 6 do
          if inGame() then return true end
          local play = findBtn("PLAY", true)
          if play then clickEl(play) task.wait(0.9) end
          local cards = seatCards()
          if #cards > 0 then
            local chosen = pickSeat(cards, desiredNation())
            local st = chosen and cardStatus(chosen) or ""
            local low = string.lower(st)
            if string.find(low, "open to you in") then
              local secs = tonumber(string.match(st, "(%d+)%s*s")) or 20
              if type(_G.RB.log) == "function" then _G.RB.log("reroll: waiting " .. tostring(secs) .. "s for faction seat") end
              task.wait(secs + 1.5)
              local play2 = findBtn("PLAY", true)
              if play2 then clickEl(play2) task.wait(0.8) end
              cards = seatCards()
              chosen = pickSeat(cards, desiredNation())
            end
            if chosen then
              clickEl(chosen.b)
              task.wait(0.7)
            end
            local eb = findBtn("ENTER", true) or findBtn("ENTER", false)
            if eb then clickEl(eb) end
            for _ = 1, 18 do if inGame() then break end task.wait(0.5) end
            if inGame() then return true end
          else
            task.wait(0.6)
          end
        end
        return inGame()
      end
      if not tryEnterViaUI() then
        local nation = desiredNation()
        local gender = tostring(plr:GetAttribute("Gender") or "Boy")
        if type(_G.RB.log) == "function" then _G.RB.log("reroll: UI enter failed, remote fallback nation=" .. tostring(nation)) end
        pcall(function() Remotes:WaitForChild("Analytics"):FireServer("play") end)
        task.wait(0.3)
        pcall(function() Remotes:WaitForChild("PickNation"):FireServer(nation, "", gender) end)
        for _ = 1, 12 do if inGame() then break end task.wait(0.5) end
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
    "Tier 1 (Stone tools + Wooden armour)",
    "Tier 2 (Copper/Iron tools, weapons, armour)",
    "Tier 3 (Crystal tools + Smith Lv1)",
    "Tier 4 (Starmetal tools/weapons/armour + Riftblade + Starfall Rig)",
    "Tier 5 (Bounty: Shade Hood/Suit, Hushfang, Tracker Band, Bounty Tablet)",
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
  "Tier 3: Crystal Axe/Pickaxe (Crystal Shard + ingots)",
  "Tier 4: Starmetal Axe/Pickaxe/Starforge Hammer/Sword/Riftblade/Helmet/Chestplate/Shoulder Rotaries + Starfall Rig (Smith Lv2)",
  "Tier 5: Shade Hood/Suit, Hushfang, Tracker Band, Bounty Tablet, Starfall Rig (Bounty station)",
  "Stations: Tools -> Crafting Table, Smith -> Blacksmith, Bounty -> Bounty station, ingots -> Forge Smelt + Anvil Hammer",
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
  ["Tier 1"] = { "StoneAxe", "StonePickaxe", "ThrowingSpear", "WoodenHelmet", "WoodenChestplate" },
  ["Tier 2"] = { "IronPickaxe" },
  ["Tier 3"] = { "CrystalAxe", "CrystalPickaxe" },
  ["Tier 4"] = { "SteelAxe", "SteelPickaxe", "StarforgeHammer", "SteelSword", "SteelBlade", "SteelHelmet", "SteelChestplate", "SteelShoulderGuns", "StarfallRig" },
  ["Tier 5"] = { "ShadeHood", "ShadeSuit", "Hushfang", "StarfallRig", "TrackerBand", "BountyTablet" },
}
local function tierKey()
  local s = tostring(_G.RB_CFG_GEAR_TIER or "Tier 1")
  for k in pairs(TIERS) do if string.sub(s, 1, #k) == k then return k end end
  return "Tier 1"
end
local function root() local c = plr.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = plr.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function invNow()
  local inv = _G.RB_INV
  if type(inv) ~= "table" and type(getrenv) == "function" then
    local ok, env = pcall(getrenv)
    local g = ok and type(env) == "table" and (env._G or env)
    if type(g) == "table" and type(g.GatherBag) == "table" then inv = g.GatherBag; _G.RB_INV = inv end
  end
  return inv
end
local function groundYAt(x, z, refY)
  do
    local pc = RaycastParams.new()
    pc.FilterType = Enum.RaycastFilterType.Exclude
    local cex = { plr.Character }
    for _, nm in ipairs({ "Drops", "PlanetLife" }) do local fn = workspace:FindFirstChild(nm); if fn then cex[#cex + 1] = fn end end
    pc.FilterDescendantsInstances = cex
    local hc = workspace:Raycast(Vector3.new(x, refY + 3, z), Vector3.new(0, -10, 0), pc)
    if hc then return hc.Position.Y end
  end
  local function cast(excludeLife)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ex = { plr.Character }
    for _, nm in ipairs({ "Drops", "Buildings" }) do
      local fn = workspace:FindFirstChild(nm)
      if fn then ex[#ex + 1] = fn end
    end
    if excludeLife then
      local life = workspace:FindFirstChild("PlanetLife")
      if life then ex[#ex + 1] = life end
    end
    params.FilterDescendantsInstances = ex
    return workspace:Raycast(Vector3.new(x, refY + 80, z), Vector3.new(0, -160, 0), params)
  end
  local hit = cast(true)
  if hit then return hit.Position.Y end
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances = { plr.Character }
  local h2 = workspace:Raycast(Vector3.new(x, refY + 6, z), Vector3.new(0, -20, 0), params)
  if h2 then return h2.Position.Y end
  return nil
end
local function walkMoveToPos(dest)
  local hh = hum()
  local rr = root()
  if not hh or not rr then return false end
  local PathSvc = game:GetService("PathfindingService")
  local okC = pcall(function()
    local path = PathSvc:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 6, Costs = { Water = 20 } })
    local okP = pcall(function() path:ComputePathAsync(rr.Position, dest) end)
    if not okP or path.Status ~= Enum.PathStatus.Success then return false end
    local wps = path:GetWaypoints()
    for i = 2, #wps do
      local wp = wps[i]
      local t0 = os.clock()
      local last = root() and root().Position or rr.Position
      while os.clock() - t0 < 9 do
        local r2 = root()
        local h2 = hum()
        if not r2 or not h2 then return false end
        if Vector3.new(r2.Position.X - wp.Position.X, 0, r2.Position.Z - wp.Position.Z).Magnitude < 2.6 then break end
        pcall(function() h2:MoveTo(wp.Position) end)
        if wp.Action == Enum.PathWaypointAction.Jump then pcall(function() h2.Jump = true end) end
        task.wait(0.15)
        local r3 = root()
        if r3 and (r3.Position - last).Magnitude < 0.06 then pcall(function() h2.Jump = true end) end
        if r3 then last = r3.Position end
      end
    end
  end)
  local r4 = root()
  if r4 and Vector3.new(r4.Position.X - dest.X, 0, r4.Position.Z - dest.Z).Magnitude < 5 then return true end
  if type(_G.RB.log) == "function" then _G.RB.log("gear travel: pathfind fallback walking straight") end
  local t0 = os.clock()
  local lastPos = rr.Position
  local stuckT = 0
  while os.clock() - t0 < 15 do
    local r2 = root()
    local h2 = hum()
    if not r2 or not h2 then return false end
    if Vector3.new(r2.Position.X - dest.X, 0, r2.Position.Z - dest.Z).Magnitude < 2.5 then return true end
    pcall(function() h2:MoveTo(dest) end)
    task.wait(0.2)
    local r3 = root()
    if r3 then
      if (r3.Position - lastPos).Magnitude < 0.06 then stuckT = stuckT + 1; if stuckT >= 4 then stuckT = 0; pcall(function() h2.Jump = true end) task.wait(0.2) end else stuckT = 0 end
      lastPos = r3.Position
    end
  end
  return false
end
local function travelToPos(dest, speed)
  local r0 = root()
  if not r0 or not dest then return false end
  do
    local hh = hum()
    if hh and hh.MaxHealth > 0 and (hh.Health / hh.MaxHealth) < 0.3 then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: low HP - movement cancelled") end
      return false
    end
  end
  local function finish(ok)
    local r = root()
    if r then pcall(function() r.Anchored = false; r.AssemblyLinearVelocity = Vector3.zero end) end
    return ok
  end
  r0.Anchored = true
  local tStart = os.clock()
  local hhStart = hum()
  local hpStart = hhStart and hhStart.Health or nil
  local params = RaycastParams.new()
  params.FilterType = Enum.RaycastFilterType.Exclude
  do
    local ex = { r0.Parent }
    for _, nm in ipairs({ "PlanetLife", "Drops" }) do local f = workspace:FindFirstChild(nm); if f then ex[#ex + 1] = f end end
    params.FilterDescendantsInstances = ex
  end
  local maxT = r0.Position.Y
  local rayTop = math.max(r0.Position.Y, dest.Y) + 1200
  local flatTot = Vector3.new(dest.X - r0.Position.X, 0, dest.Z - r0.Position.Z).Magnitude
  local nSamp = math.clamp(math.ceil(flatTot / 20), 4, 40)
  for i = 0, nSamp do
    local t = i / nSamp
    local x = r0.Position.X + (dest.X - r0.Position.X) * t
    local z = r0.Position.Z + (dest.Z - r0.Position.Z) * t
    local hit = workspace:Raycast(Vector3.new(x, rayTop, z), Vector3.new(0, -3000, 0), params)
    if hit and hit.Position.Y > maxT then maxT = hit.Position.Y end
  end
  local cruiseY = math.max(dest.Y + 5, maxT + 5)
  local lastT = os.clock()
  local lastDbg = 0
  local progPos, progT = r0.Position, os.clock()
  local prevDescendY = nil
  local prevDescendT = nil
  local lastTouchT = os.clock()
  local function attackedNow()
    local hhN = hum()
    return hpStart ~= nil and hhN ~= nil and hhN.MaxHealth > 0 and (hhN.Health < hpStart - 5 or (hhN.Health / hhN.MaxHealth) < 0.45)
  end
  while os.clock() - tStart < 75 do
    local rr = root()
    if not rr then return false end
    local cur = rr.Position
    local nowT = os.clock()
    local dt = math.clamp(nowT - lastT, 0.001, 0.5)
    lastT = nowT
    if nowT - lastDbg > 10 and type(_G.RB.log) == "function" then
      lastDbg = nowT
      local fd = Vector3.new(dest.X - cur.X, 0, dest.Z - cur.Z).Magnitude
      _G.RB.log(("TRAVELDBG cur=(%.0f,%.0f,%.0f) dest=(%.0f,%.0f,%.0f) fd=%.1f cruise=%.0f dt=%.3f"):format(cur.X, cur.Y, cur.Z, dest.X, dest.Y, dest.Z, fd, cruiseY, dt))
    end
    if (cur - progPos).Magnitude > 0.6 then progPos = cur; progT = nowT end
    if nowT - progT > 3.0 then
      if type(_G.RB.log) == "function" then _G.RB.log("travel: no progress (stuck) - abort") end
      return finish(false)
    end
    if attackedNow() then
      if type(_G.RB.log) == "function" then _G.RB.log("gear travel: ATTACKED - escaping to Town Hall") end
      _G.RB_ATTACKED = os.clock()
      _G.RB_ABORT = true
      local thPos = nil
      local ths = workspace:FindFirstChild("TownHalls")
      if ths then
        for _, m in ipairs(ths:GetDescendants()) do
          if m:IsA("Model") then
            local bp = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if bp then thPos = bp.Position break end
          elseif m:IsA("BasePart") then thPos = m.Position break end
        end
      end
      local safeY = math.max(cur.Y, thPos and thPos.Y or cur.Y) + 80
      local tE = os.clock()
      while os.clock() - tE < 8 do
        local re = root()
        if not re then break end
        if re.Position.Y >= safeY then break end
        local p = re.Position
        pcall(function() re.CFrame = CFrame.new(p.X, math.min(safeY, p.Y + 160 * 0.05), p.Z) * (re.CFrame - re.CFrame.Position) end)
        task.wait(0.05)
      end
      if thPos then
        local tE2 = os.clock()
        while os.clock() - tE2 < 12 do
          local re = root()
          if not re then break end
          local p = re.Position
          local fl = Vector3.new(thPos.X - p.X, 0, thPos.Z - p.Z)
          if fl.Magnitude < 4 then break end
          local d2 = fl.Unit
          pcall(function() re.CFrame = CFrame.new(p + d2 * math.min(fl.Magnitude, 110 * 0.05)) * (re.CFrame - re.CFrame.Position) end)
          task.wait(0.05)
        end
        local tE3 = os.clock()
        local tgtY = thPos.Y + 8
        while os.clock() - tE3 < 10 do
          local re = root()
          if not re then break end
          local p = re.Position
          if p.Y <= tgtY + 0.5 then break end
          pcall(function() re.CFrame = CFrame.new(p.X, math.max(tgtY, p.Y - 110 * 0.05), p.Z) * (re.CFrame - re.CFrame.Position) end)
          task.wait(0.05)
        end
      end
      return finish(false)
    end
    local to = Vector3.new(dest.X - cur.X, 0, dest.Z - cur.Z)
    local d = to.Magnitude
    if d <= 2 then
      if cur.Y > dest.Y + 1.0 then
        if prevDescendT == nil then prevDescendT = nowT; prevDescendY = cur.Y end
        if cur.Y < prevDescendY - 0.01 then
          prevDescendY = cur.Y
          prevDescendT = nowT
        end
        if nowT - prevDescendT > 0.9 then
          if type(_G.RB.log) == "function" then _G.RB.log("travel: descend clamped at Y=" .. string.format("%.0f", cur.Y) .. " (dest Y=" .. string.format("%.0f", dest.Y) .. ") - abort") end
          return finish(false)
        end
        local ny = math.max(dest.Y, cur.Y - 40 * dt)
        pcall(function() rr.CFrame = CFrame.new(cur.X, ny, cur.Z) * (rr.CFrame - rr.CFrame.Position) end)
      else
        return finish(true)
      end
    else
      prevDescendT = nil
      prevDescendY = nil
      local dir = to / d
      local sp = 140
      if d < 10 then sp = 28 elseif d < 28 then sp = 45 end
      local step = math.min(d, sp * dt)
      local nx0, nz0 = cur.X + dir.X * step, cur.Z + dir.Z * step
      local targetY = cur.Y
      local gh = workspace:Raycast(Vector3.new(nx0, cur.Y + 220, nz0), Vector3.new(0, -700, 0), params)
      if gh then
        local gy = gh.Position.Y
        if nowT - lastTouchT > 2 then
          targetY = gy + 1.5
          lastTouchT = nowT
        else
          targetY = gy + 5
        end
        local maxDY = 45 * dt
        local dy = targetY - cur.Y
        if dy > maxDY then targetY = cur.Y + maxDY elseif dy < -maxDY then targetY = cur.Y - maxDY end
        if math.abs((gy + 5) - cur.Y) > 25 then nx0, nz0 = cur.X, cur.Z end
      end
      local np = Vector3.new(nx0, targetY, nz0)
      pcall(function() rr.CFrame = CFrame.lookAt(np, np + dir) end)
    end
    pcall(function() rr.AssemblyLinearVelocity = Vector3.zero end)
    task.wait()
  end
  return finish(false)
end
local function norm(s) return string.lower(string.gsub(tostring(s or ""), "%s+", "")) end
local function nameFor(key) local d = defs[key]; return norm(d and d.name or key) end
local function invCount(key)
  local inv = invNow()
  if type(inv) ~= "table" then return nil end
  local wantKey = string.lower(tostring(key))
  local wantName = nameFor(key)
  local total, found = 0, false
  local function scan(t, depth)
    if depth > 5 or type(t) ~= "table" then return end
    local kk = t.key or t.Key or t.id
    local nn = t.n or t.count or t.qty or t.amount
    if type(kk) == "string" and type(nn) == "number" and (string.lower(kk) == wantKey or norm(kk) == wantName) then
      found = true; total = total + nn; return
    end
    local nm = t.name
    if type(nm) == "string" and type(nn) == "number" and norm(nm) == wantName then found = true; total = total + nn; return end
    for k, v in pairs(t) do
      if type(v) == "table" then scan(v, depth + 1)
      elseif type(k) == "string" and (string.lower(k) == wantKey or norm(k) == wantName) and type(v) == "number" then found = true; total = total + v end
    end
  end
  scan(inv, 0)
  if found then return total end
  return 0
end
local function isWornKey(key)
  local c = plr.Character
  if not c then return false end
  for k, v in pairs(c:GetAttributes()) do
    if type(k) == "string" and string.sub(k, 1, 4) == "Wear" and type(v) == "string" then
      if v == key or norm(v) == nameFor(key) then return true end
    end
  end
  return false
end
local function hasItem(key)
  if (invCount(key) or 0) > 0 then return true end
  if isWornKey(key) then return true end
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
local tpTo
local stationUpgradeInfo
local function upgradeStation(station)
  local info = stationUpgradeInfo and stationUpgradeInfo(station)
  local model = info and info.model
  if not model then return false end
  local prompt = nil
  for _, d in ipairs(model:GetDescendants()) do
    if d:IsA("ProximityPrompt") and d.Enabled and string.lower(tostring(d.ActionText or "")):find("upgrade to lv") then prompt = d break end
  end
  if not prompt then
    local m2 = tpTo(station)
    if m2 then
      model = m2
      for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled and string.lower(tostring(d.ActionText or "")):find("upgrade to lv") then prompt = d break end
      end
    end
  end
  if not prompt then return false end
  local par = prompt.Parent
  local pp = nil
  if par then
    if par:IsA("BasePart") then pp = par.Position
    elseif par:IsA("Attachment") then pp = par.WorldPosition
    else local bp = par:FindFirstChildWhichIsA("BasePart"); pp = bp and bp.Position end
  end
  local rr = root()
  if pp and rr then
    local flat = Vector3.new(rr.Position.X - pp.X, 0, rr.Position.Z - pp.Z)
    if flat.Magnitude < 0.2 then flat = Vector3.new(1, 0, 0) end
    flat = flat.Unit
    local st = pp - flat * 4
    local dH = Vector3.new(st.X - rr.Position.X, 0, st.Z - rr.Position.Z).Magnitude
    if dH > 3 or (rr.Position - pp).Magnitude > 16 then travelToPos(Vector3.new(st.X, pp.Y + 3, st.Z)) end
  end
  task.wait(0.2)
  _G.RB_UPGRADE_NEEDS = tostring(prompt.ObjectText or "")
  if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt) else
    pcall(function() if prompt.InputHoldBegin then prompt:InputHoldBegin() end end)
    task.wait(math.clamp(tonumber(prompt.HoldDuration) or 0.05, 0.02, 0.4))
    pcall(function() if prompt.InputHoldEnd then prompt:InputHoldEnd() end end)
  end
  task.wait(2.2)
  return true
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
local function realBuilding(m)
  if not m then return false end
  if m:GetAttribute("Blueprint") == true then return false end
  if m:GetAttribute("FinishedBy") == nil and m:GetAttribute("HP") == nil then return false end
  return true
end
tpTo = function(prefix)
  local r = root()
  if not r then return nil end
  do
    local hh = hum()
    if hh and hh.MaxHealth > 0 and (hh.Health / hh.MaxHealth) < 0.3 then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: low HP - movement cancelled") end
      return nil
    end
  end
  local folder = workspace:FindFirstChild("Buildings") or workspace
  local list = {}
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), prefix, 1, true) and realBuilding(m) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if part then list[#list + 1] = { m = m, part = part, d = (part.Position - r.Position).Magnitude } end
    end
  end
  table.sort(list, function(a, b) return a.d < b.d end)
  for i = 1, math.min(#list, 3) do
    local e = list[i]
    local rr = root()
    if rr then
      local flat = Vector3.new(rr.Position.X - e.part.Position.X, 0, rr.Position.Z - e.part.Position.Z)
      if flat.Magnitude < 0.2 then flat = Vector3.new(1, 0, 0) end
      local stand = e.part.Position - flat.Unit * 4
      if travelToPos(Vector3.new(stand.X, e.part.Position.Y + 5, stand.Z)) then return e.m end
    end
  end
  return nil
end
local function gpPos(d)
  local par = d.Parent
  if not par then return nil end
  if par:IsA("BasePart") then return par.Position end
  local bp = par:FindFirstChildWhichIsA("BasePart")
  return bp and bp.Position
end
local function nodeExtentV(v)
  local maxr = 0
  if type(v) == "table" and v.parts and v.node then
    for _, e in ipairs(v.parts) do
      local p = e.part or e
      if typeof(p) == "Instance" and p:IsA("BasePart") then
        local rel = p.Position - v.node.cf.Position
        local r = math.sqrt(rel.X * rel.X + rel.Z * rel.Z) + math.max(p.Size.X, p.Size.Z) * 0.5
        if r > maxr then maxr = r end
      end
    end
  end
  return maxr
end
local function isCarryDrop(d)
  local nm = tostring(d.Name)
  local def = PN.Items and PN.Items[nm]
  if def and def.carry then return true end
  local l = string.lower(nm)
  return string.find(l, "big") ~= nil or l == "log" or string.find(l, "boulder") ~= nil
end
local function instantTakeG(part)
  if not part or not part.Parent then return false end
  pcall(function() Gather:FireServer("take", part) end)
  task.wait(0.1)
  if part.Parent then
    local rr = root()
    if rr then travelToPos(part.Position + Vector3.new(0, 3, 0)) end
    pcall(function() Gather:FireServer("take", part) end)
    task.wait(0.18)
  end
  return not part.Parent
end
local function firePromptRaw(d)
  if not d then return false end
  if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d) else
    pcall(function() if d.InputHoldBegin then d:InputHoldBegin() end end)
    task.wait(math.clamp(tonumber(d.HoldDuration) or 0.05, 0.02, 0.4))
    pcall(function() if d.InputHoldEnd then d:InputHoldEnd() end end)
  end
  return true
end
local function depositHeld()
  local c = plr.Character
  if not c or (tonumber(c:GetAttribute("Carrying")) or 0) <= 0 then return false end
  local CS = game:GetService("CollectionService")
  local r = root()
  local best, bd = nil, 1e9
  for _, p in ipairs(CS:GetTagged("DepositPrompt")) do
    if p.Enabled then
      local par = p.Parent
      local pos = nil
      if par and par:IsA("Attachment") then pos = par.WorldPosition
      elseif par and par:IsA("BasePart") then pos = par.Position
      else
        local md = par and par:FindFirstAncestorWhichIsA("Model")
        if md then local bp = md.PrimaryPart or md:FindFirstChildWhichIsA("BasePart"); if bp then pos = bp.Position end end
      end
      if pos and r then
        local d = (pos - r.Position).Magnitude
        if d < bd then bd, best = d, p end
      end
    end
  end
  if not best then return false end
  local par = best.Parent
  local pos = nil
  if par and par:IsA("Attachment") then pos = par.WorldPosition elseif par and par:IsA("BasePart") then pos = par.Position end
  if not pos then return false end
  travelToPos(Vector3.new(pos.X, pos.Y + 4, pos.Z))
  task.wait(0.15)
  for _ = 1, 6 do
    local c2 = plr.Character
    if not c2 or (tonumber(c2:GetAttribute("Carrying")) or 0) <= 0 then return true end
    firePromptRaw(best)
    task.wait(0.35)
  end
  local c3 = plr.Character
  return c3 ~= nil and (tonumber(c3:GetAttribute("Carrying")) or 0) <= 0
end
local RAW_KIND = { Log = "tree", Stick = "tree", Stone = "rock", BigStone = "rock", Fiber = "fiber", IronOre = "ore", CopperOre = "ore", SteelOre = "ore", CrystalShard = "crystal" }
local RAW_VARIANT = { IronOre = "iron", CopperOre = "copper", SteelOre = "steel", BigStone = "big" }
local function pickLevel()
  local best = 0
  local function scan(cont)
    if not cont then return end
    for _, t in ipairs(cont:GetChildren()) do
      if t:IsA("Tool") then
        local l = string.lower(t.Name):gsub("%s+", "")
        if l:find("crystalpickaxe") or l:find("starmetalpickaxe") then best = math.max(best, 3)
        elseif l:find("ironpickaxe") then best = math.max(best, 2)
        elseif l:find("pickaxe") then best = math.max(best, 1) end
      end
    end
  end
  local c = plr.Character
  scan(c)
  local h = c and c:FindFirstChildOfClass("Humanoid")
  if h then scan(h) end
  scan(plr:FindFirstChild("Backpack"))
  return best
end
local canMineNode

local PlanetG = require(game:GetService("ReplicatedStorage").Shared.Planet)
local function elevDiffG(pos, rootPos)
  local ok, c = pcall(function() return PlanetG.nearest(pos).center end)
  if not ok or not c then return 0 end
  return math.abs((pos - c).Magnitude - (rootPos - c).Magnitude)
end
local function invKeys()
  local list = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then list[tostring(e.key)] = tonumber(e.n) end
    end
  end
  return list
end
local function toolScore(key, kind)
  local d = defs[key] or {}
  local name = string.lower(tostring(d.name or key))
  if kind == "pickaxe" and not name:find("pickaxe") then return 0 end
  if kind == "axe" and not name:find("axe") then return 0 end
  local sc = tonumber(d.power) or 1
  if name:find("starmetal") then sc = sc + 4
  elseif name:find("crystal") then sc = sc + 3
  elseif name:find("iron") then sc = sc + 2
  elseif name:find("copper") then sc = sc + 1 end
  return sc
end
local function gatherSelectedKey()
  if type(getrenv) == "function" then
    local ok, env = pcall(getrenv)
    local g = ok and type(env) == "table" and env._G
    if type(g) == "table" and type(g.GatherSelected) == "function" then
      local ok2, v = pcall(g.GatherSelected)
      if ok2 then return v end
    end
  end
end
local function pressSlot(i)
  local kcs = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five, Enum.KeyCode.Six, Enum.KeyCode.Seven, Enum.KeyCode.Eight, Enum.KeyCode.Nine }
  local kc = kcs[i]
  if not kc then return false end
  local VIM = game:GetService("VirtualInputManager")
  pcall(function() VIM:SendKeyEvent(true, kc, false, game) end)
  task.wait(0.06)
  pcall(function() VIM:SendKeyEvent(false, kc, false, game) end)
  task.wait(0.22)
  return true
end
local function hotbarSlotOf(key)
  local ord = _G.RB_HOTBAR_ORDER
  if type(ord) == "table" then
    for i, k in ipairs(ord) do if tostring(k) == tostring(key) then return i end end
  end
  local inv = invNow()
  if type(inv) == "table" then
    for i, e in ipairs(inv) do if type(e) == "table" and tostring(e.key) == tostring(key) then return i end end
  end
  return nil
end
local function selectHotbarKey(key)
  if not key then return false end
  if gatherSelectedKey() == key then return true end
  local slotN = hotbarSlotOf(key)
  if slotN then
    pressSlot(slotN)
    task.wait(0.1)
    if gatherSelectedKey() == key then return true end
  end
  local c = plr.Character
  if c and tostring(c:GetAttribute("Held") or "") == key then return true end
  return false
end
local function clearHotbarSelection()
  local cur = gatherSelectedKey()
  if cur ~= nil then
    local slotN = hotbarSlotOf(cur)
    if slotN then pressSlot(slotN); task.wait(0.1) end
    if gatherSelectedKey() ~= nil then
      for _ = 1, 2 do pcall(function() Gather:FireServer("hold", nil) end); task.wait(0.12) end
    end
  end
end
local function bestToolKey(kind)
  local inv = invKeys()
  local best, bestS = nil, 0
  for key, _ in pairs(inv) do
    local sc = toolScore(key, kind)
    if sc > bestS then bestS, best = sc, key end
  end
  return best
end
local function equipToolKind(kind)
  local key = bestToolKey(kind)
  if not key then return nil end
  local c = plr.Character
  if c and (tonumber(c:GetAttribute("Carrying")) or 0) > 0 then
    pcall(function() Gather:FireServer("drop", true) end)
    task.wait(0.25)
  end
  if type(_G.RB_ENSURE_HOTBAR) == "function" then pcall(_G.RB_ENSURE_HOTBAR) end
  if selectHotbarKey(key) then
    task.wait(0.15)
    c = plr.Character
    if c and tostring(c:GetAttribute("Held") or "") == key then return key end
  end
  for attempt = 1, 4 do
    pcall(function() Gather:FireServer("hold", key) end)
    task.wait(0.18)
    c = plr.Character
    if c and tostring(c:GetAttribute("Held") or "") == key then return key end
  end
  if type(_G.RB.log) == "function" then _G.RB.log("gear: could not select tool " .. tostring(key)) end
  return nil
end
local function bestPickaxe()
  local key = bestToolKey("pickaxe")
  if not key then return nil, 0 end
  return key, toolScore(key, "pickaxe")
end
canMineNode = function(v)
  local need = 0
  pcall(function() need = PN.mineNeed and PN.mineNeed(v.node) or 0 end)
  need = tonumber(need) or 0
  local lv = pickLevel()
  local _, invLv = bestPickaxe()
  if (tonumber(invLv) or 0) > lv then lv = tonumber(invLv) or lv end
  return need <= lv
end
local function equipPickaxe()
  return equipToolKind("pickaxe")
end
local function hasSteelNodes()
  for _, v in pairs(PN.live) do
    if type(v) == "table" and v.node and v.node.kind == "ore" and tostring(v.node.variant) == "steel" then return true end
  end
  return false
end
local function nearestNode(kind, wantVariant)
  local r = root()
  _G.RB_BAD_NODES = _G.RB_BAD_NODES or {}
  local bad = _G.RB_BAD_NODES
  local nowT = os.clock()
  local best, bestd = nil, 1e9
  local bestAny, bestAnyD = nil, 1e9
  for id, v in pairs(PN.live) do
    if type(v) == "table" and v.node and v.node.kind == kind and not (bad[id] and bad[id] > nowT) and (not wantVariant or tostring(v.node.variant) == wantVariant or (wantVariant == "big" and v.node.big == true)) then
      if (kind ~= "crystal" and kind ~= "ore") or canMineNode(v) then
        local d = r and (v.node.cf.Position - r.Position).Magnitude or 0
        if d < bestAnyD then bestAnyD, bestAny = d, v end
        if r and elevDiffG(v.node.cf.Position, r.Position) <= 12 then
          if d < bestd then bestd, best = d, v end
        end
      end
    end
  end
  return bestAny
end
local function itemNorm(s) return string.lower(tostring(s or "")):gsub("%s+", "") end
local function gatherRaw(name)
  local want = itemNorm(name)
  local carryWant = (PN.Items and PN.Items[name] and PN.Items[name].carry) == true
  if (name == "Stone" or name == "BigStone") and not _G.RB_NEED_PICK_BUSY then
    local hasPick = false
    if type(invNow()) == "table" then
      for _, e in ipairs(invNow()) do
        if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 and string.lower(tostring(e.key)):find("pickaxe") then hasPick = true break end
      end
    end
    if not hasPick then
      _G.RB_NEED_PICK_BUSY = true
      if type(_G.RB.log) == "function" then _G.RB.log("gather: no pickaxe - crafting StonePickaxe first") end
      pcall(function() ensureItem("StonePickaxe", 1, 1) end)
      _G.RB_NEED_PICK_BUSY = false
    end
  end
  local rr = root()
  local drops = workspace:FindFirstChild("Drops")
  if drops and rr then
    if carryWant then
      for _, d in ipairs(drops:GetChildren()) do
        if isCarryDrop(d) and itemNorm(d.Name) == want then
          local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
          if part and (part.Position - rr.Position).Magnitude < 80 then
            if (part.Position - rr.Position).Magnitude > 12 then travelToPos(part.Position + Vector3.new(0, 3, 0)) end
            pcall(function() Gather:FireServer("take", part) end)
            task.wait(0.25)
            local cc = plr.Character
            if cc then
              local carN = tonumber(cc:GetAttribute("Carrying")) or 0
              local cmax = tonumber(cc:GetAttribute("CarryMax")) or 2
              if carN > 0 then
                if carN >= cmax then depositHeld(); return true end
                return true
              end
            end
          end
        end
      end
    end
    for _, d in ipairs(drops:GetChildren()) do
      if not isCarryDrop(d) and itemNorm(d.Name) == want then
        local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
        if part and (part.Position - rr.Position).Magnitude < 140 then
          instantTakeG(part)
          task.wait(0.12)
          return true
        end
      end
    end
  end
  local kind = RAW_KIND[name]
  if not kind then return false end
  local wantVariant = RAW_VARIANT[name]
  if kind == "crystal" then
    local _, lv = bestPickaxe()
    if not lv or lv < 2 then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: need Iron Pickaxe for CrystalShard - crafting it first") end
      ensureItem("IronPickaxe", 1)
    end
  end
  if wantVariant == "steel" then
    local _, lv = bestPickaxe()
    if not lv or lv < 3 then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: need Crystal Pickaxe for Starmetal Ore - crafting it first") end
      ensureItem("CrystalPickaxe", 1)
    end
  end
  local invStart = invCount(name) or 0
  for nodeTry = 1, 3 do
    local best = nearestNode(kind, wantVariant)
    if not best then return false end
    local nid = best.node.id
    local npos = best.node.cf.Position
    local ext = nodeExtentV(best)
    local reachN = 3
    pcall(function() reachN = PN.reach and PN.reach(best.node) or reachN end)
    reachN = tonumber(reachN) or 3
    local standDist = 2.4
    if kind == "rock" or kind == "ore" then standDist = math.clamp(ext + 2.5, 6, math.min(14, reachN + 4))
    elseif kind == "crystal" then standDist = math.clamp(ext + 2.0, 3.0, math.min(8, reachN + 4))
    elseif kind == "fiber" or kind == "food" or kind == "crop" or kind == "bush" then standDist = 3.0 end
    local stand = npos + best.node.cf.LookVector * standDist
    local gyS = groundYAt(stand.X, stand.Z, npos.Y + 10)
    stand = Vector3.new(stand.X, (gyS or npos.Y) + 2.5, stand.Z)
    local rr0 = root()
    local dH = 999
    if rr0 then dH = Vector3.new(stand.X - rr0.Position.X, 0, stand.Z - rr0.Position.Z).Magnitude end
    local reachOk = true
    local rnow = root()
    local dNodeNow = rnow and (rnow.Position - npos).Magnitude or 999
    local reachLim = math.max((tonumber(reachN) or 3) + 2.5, 12)
    if dH > 2.6 and dNodeNow > reachLim then reachOk = travelToPos(stand) end
    if not reachOk and dNodeNow <= 14 then reachOk = true end
    if type(_G.RB.log) == "function" then _G.RB.log(("gather %s: node=%s dist=%.1f reach=%s standD=%.1f ok=%s"):format(tostring(name), tostring(nid), dNodeNow, tostring(reachN), dH, tostring(reachOk))) end
    if not reachOk then
      _G.RB_BAD_NODES[nid] = os.clock() + 60
      if type(_G.RB.log) == "function" then _G.RB.log("gear: unreachable " .. tostring(kind) .. " - next node") end
      task.wait(0.15)
    else
      local r1 = root()
      if r1 then pcall(function() r1.CFrame = CFrame.lookAt(r1.Position, npos) end) end
      task.wait(0.08)
      if kind == "tree" or kind == "rock" or kind == "ore" or kind == "crystal" then
        if kind == "rock" or kind == "ore" or kind == "crystal" then equipPickaxe()
        elseif kind == "tree" then
          if bestToolKey("axe") then equipToolKind("axe") else clearHotbarSelection() end
        end
        local gg = _G
        if type(getrenv) == "function" then local ok, env = pcall(getrenv); if ok and type(env) == "table" and type(env._G) == "table" then gg = env._G end end
        local dummy = Instance.new("Part")
        dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
        dummy.CFrame = CFrame.lookAt(npos + Vector3.new(0, 2, 0) + best.node.cf.LookVector * 1.5, npos + Vector3.new(0, 2, 0))
        dummy.Parent = workspace
        local targets = { best }
        local rp = root()
        if rp then
          for id2, v2 in pairs(PN.live) do
            if v2 ~= best and type(v2) == "table" and v2.node and v2.node.kind == kind and (not wantVariant or tostring(v2.node.variant) == wantVariant) then
              if (kind ~= "crystal" and kind ~= "ore") or canMineNode(v2) then
                local reach2 = 3
                pcall(function() reach2 = PN.reach and PN.reach(v2.node) or reach2 end)
                if (v2.node.cf.Position - rp.Position).Magnitude <= (tonumber(reach2) or 3) + 4 then targets[#targets + 1] = v2 end
              end
            end
          end
        end
        if #targets > 1 and type(_G.RB.log) == "function" then _G.RB.log("gear: multi-hit " .. tostring(#targets) .. " " .. kind .. " nodes") end
        do
          local cPre = plr.Character
          if cPre and (tonumber(cPre:GetAttribute("Carrying")) or 0) > 0 then
            pcall(function() Gather:FireServer("drop", true) end)
            task.wait(0.25)
          end
        end
        local hitBudget, lastHitT, hitsDone = 0, os.clock(), 0
        while hitsDone < 500 do
          local hhG = hum()
          if hhG and hhG.MaxHealth > 0 and (hhG.Health / hhG.MaxHealth) < 0.32 then
            if type(_G.RB.log) == "function" then _G.RB.log("gather: low HP - breaking off") end
            break
          end
          if (invCount(name) or 0) > invStart then break end
          local nowH = os.clock()
          hitBudget = math.min(hitBudget + (nowH - lastHitT), 0.4)
          lastHitT = nowH
          local anyAlive = false
          local did = 0
          while hitBudget >= 0.035 and hitsDone < 500 and did < 10 do
            hitBudget = hitBudget - 0.035
            for _, tgt in ipairs(targets) do
              local tid = tgt.node.id
              if PN.live[tid] ~= nil then
                anyAlive = true
                local tp2 = tgt.node.cf.Position
                dummy.CFrame = CFrame.lookAt(tp2 + Vector3.new(0, 2, 0) + tgt.node.cf.LookVector * 1.5, tp2 + Vector3.new(0, 2, 0))
                if type(gg.GatherHit) == "function" then
                  pcall(gg.GatherHit, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5), dummy)
                else
                  pcall(function() Gather:FireServer("hit", tid, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5)) end)
                end
                hitsDone = hitsDone + 1
                did = did + 1
              end
            end
          end
          local aliveNow = false
          for _, tgt in ipairs(targets) do if PN.live[tgt.node.id] ~= nil then aliveNow = true break end end
          if not aliveNow then break end
          if (invCount(name) or 0) > invStart then break end
          task.wait()
        end
        dummy:Destroy()
      else
        local bestP, bestPD = nil, 15
        for _, d in ipairs(workspace:GetDescendants()) do
          if d:IsA("ProximityPrompt") and d.Enabled then
            local at = string.lower(tostring(d.ActionText or ""))
            if (at:find("pick up") or at:find("pick berries") or at:find("harvest") or at:find("reed")) and not at:find("job") then
              local pp = gpPos(d)
              if pp then
                local pd = (pp - npos).Magnitude
                if pd < bestPD then bestPD, bestP = pd, d end
              end
            end
          end
        end
        if bestP then
          local pp = gpPos(bestP)
          if pp then
            local rr2 = root()
            local dH2 = rr2 and Vector3.new(pp.X - rr2.Position.X, 0, pp.Z - rr2.Position.Z).Magnitude or 999
            if dH2 > 2.6 then travelToPos(Vector3.new(pp.X, pp.Y + 3, pp.Z)) end
          end
          firePromptRaw(bestP)
          task.wait(0.35)
        end
        do
          local okg, gg = pcall(getrenv)
          gg = okg and type(gg) == "table" and gg._G or nil
          if gg and type(gg.GatherPickDo) == "function" then
            for pickN = 1, 3 do
              task.wait(0.28)
              pcall(gg.GatherPickDo)
            end
            task.wait(0.35)
          end
        end
      end
      -- wait for drops and collect only our item near the node (instant take)
      local got = (invCount(name) or 0) > invStart
      local deadline = os.clock() + 3.2
      while os.clock() < deadline and not got do
        if (invCount(name) or 0) > invStart then got = true; break end
        local dr = workspace:FindFirstChild("Drops")
        local took = 0
        if dr then
          for _, d in ipairs(dr:GetChildren()) do
            if isCarryDrop(d) and carryWant and itemNorm(d.Name) == want then
              local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
              if part and (part.Position - npos).Magnitude < 60 then
                local rn = root()
                if rn and (part.Position - rn.Position).Magnitude > 12 then travelToPos(part.Position + Vector3.new(0, 3, 0)) end
                pcall(function() Gather:FireServer("take", part) end)
                task.wait(0.25)
                local cc = plr.Character
                if cc then
                  local carN = tonumber(cc:GetAttribute("Carrying")) or 0
                  if carN > 0 then
                    local cmax = tonumber(cc:GetAttribute("CarryMax")) or 2
                    if carN >= cmax then depositHeld() end
                    got = true; break
                  end
                end
              end
            elseif not isCarryDrop(d) and itemNorm(d.Name) == want then
              local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
              if part and (part.Position - npos).Magnitude < 60 then
                instantTakeG(part)
                took = took + 1
                got = true
              end
            end
          end
        end
        if got and took == 0 then task.wait(0.25); if took == 0 then break end end
        task.wait(0.15)
      end
      if got then
        if carryWant then
          local cc2 = plr.Character
          local carN2 = cc2 and tonumber(cc2:GetAttribute("Carrying")) or 0
          local cmax2 = cc2 and tonumber(cc2:GetAttribute("CarryMax")) or 2
          if carN2 >= cmax2 then return true end
        else
          return true
        end
      end
      if PN.live[nid] ~= nil then _G.RB_BAD_NODES[nid] = os.clock() + 4 end
      task.wait(0.15)
    end
  end
  if carryWant then
    local cc3 = plr.Character
    if cc3 and (tonumber(cc3:GetAttribute("Carrying")) or 0) > 0 then return true end
  end
  return false
end
local INGOT_ORE = { CopperIngot = "CopperOre", IronIngot = "IronOre", SteelIngot = "SteelOre" }
local function forgeList()
  local r = root()
  if not r then return {} end
  local list = {}
  local folder = workspace:FindFirstChild("Buildings") or workspace
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), "forge", 1, true) and realBuilding(m) then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos then
        local d = (pos.Position - r.Position).Magnitude
        local smeltP, hammerP
        for _, d2 in ipairs(m:GetDescendants()) do
          if d2:IsA("ProximityPrompt") then
            local at = string.lower(tostring(d2.ActionText or ""))
            if at == "smelt" then smeltP = d2 elseif at == "hammer" then hammerP = d2 end
          end
        end
        local lit = m:GetAttribute("Lit") == true
        if smeltP or hammerP then list[#list + 1] = { model = m, d = d, smelt = smeltP, hammer = hammerP, lit = lit } end
      end
    end
  end
  table.sort(list, function(a, b)
    if a.lit ~= b.lit then return a.lit end
    return a.d < b.d
  end)
  return list
end
local function standAtPrompt(d, back)
  local r = root()
  local pp = d and gpPos(d)
  if not r or not pp then return false end
  local flat = Vector3.new(r.Position.X - pp.X, 0, r.Position.Z - pp.Z)
  if flat.Magnitude < 0.2 then flat = Vector3.new(1, 0, 0) end
  flat = flat.Unit
  local st = pp - flat * (back or 4)
  local dH = Vector3.new(st.X - r.Position.X, 0, st.Z - r.Position.Z).Magnitude
  if dH > 3 then travelToPos(Vector3.new(st.X, pp.Y + 3, st.Z)) end
  local r2 = root()
  if r2 and (r2.Position - pp).Magnitude > 16 then return false end
  return true
end
local function stationModel(prefix)
  local folder = workspace:FindFirstChild("Buildings") or workspace
  local best, bestd = nil, 1e9
  local r = root()
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), prefix, 1, true) and realBuilding(m) then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos then
        local d = r and (pos.Position - r.Position).Magnitude or 0
        if d < bestd then bestd, best = d, m end
      end
    end
  end
  return best
end
local function parseUpgradeNeeds(text)
  local list = {}
  local map = {}
  if PN.Items then
    for k, v in pairs(PN.Items) do
      if type(v) == "table" and v.name then map[itemNorm(v.name)] = k end
    end
  end
  local txt = tostring(text or ""):gsub("^%s*[Nn]eeds%s+", "")
  for seg in string.gmatch(txt, "[^,]+") do
    local qty, nm = string.match(seg, "^%s*(%d+)%s+(.+)$")
    if qty and nm then
      local key = map[itemNorm(nm)] or (nm:gsub("%s+", ""))
      list[#list + 1] = { key = key, qty = tonumber(qty) or 1 }
    end
  end
  return list
end
stationUpgradeInfo = function(station)
  local r = root()
  local folder = workspace:FindFirstChild("Buildings") or workspace
  local bestM, bestD = nil, 1e9
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), station, 1, true) and realBuilding(m) then
      local pos = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if pos then
        local d = r and (pos.Position - r.Position).Magnitude or 0
        if d < bestD then bestD, bestM = d, m end
      end
    end
  end
  if not bestM then return nil end
  local lv = tonumber(bestM:GetAttribute("Level")) or 1
  local text = nil
  for _, d in ipairs(bestM:GetDescendants()) do
    if d:IsA("ProximityPrompt") then
      local at = string.lower(tostring(d.ActionText or ""))
      if at:find("upgrade to lv") then text = tostring(d.ObjectText or "") break end
    end
  end
  return { level = lv, needsText = text, needs = parseUpgradeNeeds(text), model = bestM }
end
local HOT_FOR = { CopperOre = "HotCopperOre", IronOre = "HotIronOre", SteelOre = "HotSteel", CopperIngot = "HotCopperOre", IronIngot = "HotIronOre", SteelIngot = "HotSteel" }
local function waitPromptEnabled(pr, holdKey, tries)
  for _ = 1, (tries or 10) do
    if pr and pr.Enabled then return true end
    if holdKey then pcall(function() Gather:FireServer("hold", holdKey) end) end
    task.wait(0.15)
  end
  return pr ~= nil and pr.Enabled == true
end
local function carryingLog()
  local c = plr.Character
  if not c then return false end
  return tostring(c:GetAttribute("CarryTop") or "") == "Log" or tostring(c:GetAttribute("Held") or "") == "Log" or (tonumber(c:GetAttribute("Carrying")) or 0) > 0
end
local function lightForge(fo)
  local feedP
  for _, d in ipairs(fo.model:GetDescendants()) do
    if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("add log") then feedP = d break end
  end
  if not feedP then
    if type(_G.RB.log) == "function" then _G.RB.log("gear: no feed prompt on " .. fo.model.Name) end
    return false
  end
  if not carryingLog() then
    local drops = workspace:FindFirstChild("Drops")
    local best, bestd = nil, 1e9
    local r0 = root()
    if drops and r0 then
      for _, d in ipairs(drops:GetChildren()) do
        if string.lower(tostring(d.Name)) == "log" then
          local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
          if part then
            local dd = (part.Position - r0.Position).Magnitude
            if dd < bestd then bestd, best = dd, part end
          end
        end
      end
    end
    if best then
      travelToPos(best.Position + Vector3.new(0, 3, 0))
      pcall(function() Gather:FireServer("take", best) end)
      task.wait(0.45)
    end
    if not carryingLog() then
      -- no Log drop: chop the nearest tree for a Log
      local tree, td = nil, 1e9
      local r0b = root()
      for _, v in pairs(PN.live) do
        if type(v) == "table" and v.node and v.node.kind == "tree" and r0b then
          local d = (v.node.cf.Position - r0b.Position).Magnitude
          if d < td then td, tree = d, v end
        end
      end
      if tree then
        local npos = tree.node.cf.Position
        local r0c = root()
        if r0c then
          local st = npos + tree.node.cf.LookVector * 2.4
          travelToPos(Vector3.new(st.X, npos.Y + 3, st.Z))
          equipToolKind("axe")
          local dummy = Instance.new("Part")
          dummy.Size = Vector3.new(0.5, 0.5, 0.5); dummy.Transparency = 1; dummy.CanCollide = false; dummy.Anchored = true
          dummy.CFrame = CFrame.lookAt(npos + Vector3.new(0, 2, 0) + tree.node.cf.LookVector * 1.5, npos + Vector3.new(0, 2, 0))
          dummy.Parent = workspace
          for hitN = 1, 60 do
            if PN.live[tree.node.id] == nil then break end
            pcall(function() GatherHit = nil end)
            local okg, gg = pcall(getrenv)
            gg = okg and type(gg) == "table" and gg._G or nil
            if gg and type(gg.GatherHit) == "function" then pcall(gg.GatherHit, math.clamp(tonumber(_G.RB_CFG_HITPOWER) or 3, 1, 5), dummy) end
            task.wait(0.035)
          end
          dummy:Destroy()
          task.wait(0.45)
          local dr2 = workspace:FindFirstChild("Drops")
          if dr2 then
            for _, d in ipairs(dr2:GetChildren()) do
              if string.lower(tostring(d.Name)) == "log" then
                local part = d:IsA("BasePart") and d or (d:IsA("Model") and (d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")))
                if part and (part.Position - npos).Magnitude < 90 then
                  travelToPos(part.Position + Vector3.new(0, 3, 0))
                  pcall(function() Gather:FireServer("take", part) end)
                  task.wait(0.45)
                  break
                end
              end
            end
          end
        end
      end
    end
  end
  if not carryingLog() then
    if type(_G.RB.log) == "function" then _G.RB.log("gear: need a Log to light " .. fo.model.Name .. " (no Log drop nearby)") end
    return false
  end
  local okStand = standAtPrompt(feedP, 2.5)
  task.wait(0.25)
  for _ = 1, 10 do if feedP.Enabled then break end task.wait(0.15) end
  if not okStand or not feedP.Enabled then
    if type(_G.RB.log) == "function" then _G.RB.log("gear: cannot feed " .. fo.model.Name .. " (near=" .. tostring(okStand) .. " enabled=" .. tostring(feedP.Enabled) .. ")") end
    return false
  end
  firePromptRaw(feedP)
  for _ = 1, 12 do
    task.wait(0.2)
    if fo.model:GetAttribute("Lit") == true then break end
  end
  local litOk = fo.model:GetAttribute("Lit") == true
  if type(_G.RB.log) == "function" then _G.RB.log("gear: fed Log to " .. fo.model.Name .. " -> Lit=" .. tostring(litOk)) end
  return litOk
end
local function smeltIngot(oreKey, ingotKey)
  local hotKey = HOT_FOR[oreKey] or (ingotKey == "IronIngot" and "HotIronOre") or (ingotKey == "CopperIngot" and "HotCopperOre") or "HotSteel"
  local before = invCount(ingotKey) or 0
  local function gotMore() return (invCount(ingotKey) or 0) > before end
  local fl = forgeList()
  if #fl == 0 then
    if type(_G.RB.log) == "function" then _G.RB.log("gear: no forge found for " .. tostring(ingotKey)) end
    return false
  end
  for i = 1, math.min(#fl, 4) do
    local fo = fl[i]
    local ab = fo.model:GetAttribute("AnvilBy")
    if ab ~= nil and ab ~= plr.UserId then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: anvil busy at " .. fo.model.Name .. " - next forge") end
    else
      local lit = fo.model:GetAttribute("Lit") == true
      if not lit and fo.smelt then
        if lightForge(fo) then
          lit = true
          fo.lit = true
          fo.d = 0 -- prefer this forge now
        elseif type(_G.RB.log) == "function" then
          _G.RB.log("gear: forge " .. fo.model.Name .. " is not lit - trying next")
        end
      end
      if lit then
        if (invCount(hotKey) or 0) <= 0 and fo.smelt then
          pcall(function() Gather:FireServer("hold", oreKey) end)
          task.wait(0.2)
          standAtPrompt(fo.smelt, 2.5)
          task.wait(0.15)
          for smT = 1, 2 do
            if (invCount(hotKey) or 0) > 0 or gotMore() then break end
            local en = waitPromptEnabled(fo.smelt, oreKey, 8)
            if en then
              firePromptRaw(fo.smelt)
              if type(_G.RB.log) == "function" then _G.RB.log("gear: smelt " .. tostring(oreKey) .. " fired (" .. fo.model.Name .. ") try " .. tostring(smT)) end
            else
              if type(_G.RB.log) == "function" then _G.RB.log("gear: Smelt prompt disabled (held=" .. tostring(plr.Character and plr.Character:GetAttribute("Held")) .. ") at " .. fo.model.Name) end
              pcall(function() Gather:FireServer("hold", oreKey) end)
            end
            local w0 = os.clock()
            while os.clock() - w0 < 3.2 and (invCount(hotKey) or 0) <= 0 and not gotMore() do task.wait(0.2) end
          end
        end
        if gotMore() then return true end
        if (invCount(hotKey) or 0) > 0 then
          if type(_G.RB.log) == "function" then _G.RB.log("gear: hammering " .. tostring(hotKey)) end
          pcall(function() Gather:FireServer("hold", hotKey) end)
          task.wait(0.2)
          if fo.hammer then
            standAtPrompt(fo.hammer, 2.5)
            task.wait(0.15)
            local hen = waitPromptEnabled(fo.hammer, hotKey, 8)
            if not hen and type(_G.RB.log) == "function" then _G.RB.log("gear: Hammer prompt disabled at " .. fo.model.Name) end
            local hitsNeeded = 4
            pcall(function()
              local BP = require(RS.Shared:WaitForChild("BuildPlans"))
              if BP and BP.FORGE and tonumber(BP.FORGE.hits) then hitsNeeded = tonumber(BP.FORGE.hits) end
            end)
            for k = 1, hitsNeeded + 8 do
              if fo.hammer.Enabled == false then pcall(function() Gather:FireServer("hold", hotKey) end) task.wait(0.15) end
              firePromptRaw(fo.hammer)
              task.wait(0.42)
              if gotMore() then
                if type(_G.RB.log) == "function" then _G.RB.log("gear: hammered " .. tostring(hotKey) .. " -> " .. tostring(ingotKey)) end
                return true
              end
            end
            if type(_G.RB.log) == "function" then _G.RB.log("gear: hammering " .. tostring(hotKey) .. " gave no ingot (anvil busy?)") end
          end
        end
        if gotMore() then return true end
      end
    end
  end
  return gotMore()
end
local ensureItem
ensureItem = function(key, depth, wantQty)
  depth = depth or 0
  wantQty = tonumber(wantQty) or 1
  if depth > 4 or not key then return false end
  local def = defs[key] or {}
  if wantQty <= 1 then
    if hasItem(key) then return true end
  else
    if (invCount(key) or 0) >= wantQty then return true end
  end
  if def.job and tostring(plr:GetAttribute("Job") or "") ~= tostring(def.job) then
    local Jobs = RS:WaitForChild("Remotes"):WaitForChild("Jobs")
    -- need to be at the Job Board for the job change to be accepted
    local jp, jpd = nil, 1e9
    for _, d in ipairs(workspace:GetDescendants()) do
      if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("pick a job") then
        local pp = gpPos(d)
        if pp then
          local r0 = root()
          local dd = r0 and (pp - r0.Position).Magnitude or 1e9
          if dd < jpd then jpd, jp = dd, pp end
        end
      end
    end
    if jp and jpd > 10 then
      if not travelToPos(Vector3.new(jp.X, jp.Y + 3, jp.Z)) then
        local r0 = root()
        if r0 and jpd < 400 then r0.CFrame = CFrame.new(Vector3.new(jp.X, jp.Y + 3, jp.Z)) end
      end
      task.wait(0.25)
    end
    pcall(function() Jobs:FireServer("take", def.job) end)
    if type(_G.RB.log) == "function" then _G.RB.log("gear: taking job " .. tostring(def.job) .. " for " .. tostring(key)) end
    for _ = 1, 15 do
      if tostring(plr:GetAttribute("Job") or "") == tostring(def.job) then break end
      task.wait(0.2)
    end
    if tostring(plr:GetAttribute("Job") or "") ~= tostring(def.job) then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: job change to " .. tostring(def.job) .. " failed (have " .. tostring(plr:GetAttribute("Job")) .. ")") end
      return false
    end
  end
  if INGOT_ORE[key] then
    local ore = INGOT_ORE[key]
    if ore == "SteelOre" and (invCount("SteelOre") or 0) <= 0 and (invCount("SteelIngot") or 0) < wantQty and not hasSteelNodes() then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: no Starmetal Ore on this planet - fly to another planet (SteelIngot needs it)") end
      return false
    end
    if not bestPickaxe() then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: crafting Stone Pickaxe first for faster ore mining") end
      ensureItem("StonePickaxe", depth + 1)
    end
    for attempt = 1, math.max(3, wantQty * 2) do
      if (invCount(key) or 0) >= wantQty then return true end
      if wantQty <= 1 and hasItem(key) then return true end
      if (invCount(ore) or 0) <= 0 then gatherRaw(ore); task.wait(0.25) end
      if (invCount(ore) or 0) <= 0 then gatherRaw(ore); task.wait(0.25) end
      if smeltIngot(ore, key) then task.wait(0.2) end
      task.wait(0.3)
    end
    return (invCount(key) or 0) >= wantQty or (wantQty <= 1 and hasItem(key))
  end
  if def.cost then
    local station = "craftingtable"
    if def.at == "Smith" then station = "blacksmith"
    elseif def.at == "Bounty" then station = "bounty" end
    local stationLabel = (station == "blacksmith" and "Blacksmith") or (station == "bounty" and "Bounty station") or "Crafting Table"
    if not stationModel(station) then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: no " .. stationLabel .. " found - place one first (needed for " .. tostring(key) .. ")") end
      return false
    end
    do
      local needLvPre = def.smith or def.stage
      if needLvPre then
        local lvPre = 0
        local folderP = workspace:FindFirstChild("Buildings")
        if folderP then
          for _, m in ipairs(folderP:GetChildren()) do
            if string.find(string.lower(m.Name), station, 1, true) and realBuilding(m) then lvPre = math.max(lvPre, tonumber(m:GetAttribute("Level")) or 0) end
          end
        end
        if lvPre < needLvPre then
          if type(_G.RB.log) == "function" then _G.RB.log(("%s needs Lv %d %s (have Lv %d) - trying upgrade"):format(key, needLvPre, station, lvPre)) end
          upgradeStation(station)
          local folderP2 = workspace:FindFirstChild("Buildings")
          if folderP2 then
            for _, m in ipairs(folderP2:GetChildren()) do
              if string.find(string.lower(m.Name), station, 1, true) and realBuilding(m) then lvPre = math.max(lvPre, tonumber(m:GetAttribute("Level")) or 0) end
            end
          end
          if lvPre < needLvPre then
            if type(_G.RB.log) == "function" then _G.RB.log(("%s still Lv %d/%d - upgrade needs: %s"):format(station, lvPre, needLvPre, tostring(_G.RB_UPGRADE_NEEDS or "?"))) end
            return false
          end
        end
      end
    end
    for _, c in ipairs(def.cost) do
      local mat, qty = c[1], c[2] or 1
      local tries = 0
      while tries < 14 do
        tries = tries + 1
        local haveNow = invCount(mat) or 0
        if haveNow >= qty then break end
        local okG = false
        if INGOT_ORE[mat] then okG = ensureItem(mat, depth + 1, qty)
        elseif defs[mat] and defs[mat].cost then okG = ensureItem(mat, depth + 1, qty)
        else okG = gatherRaw(mat) end
        task.wait(0.16)
        if not okG then break end
      end
    end
    local model = tpTo(station)
    if not model and station == "bounty" then model = tpTo("blacksmith") end
    if not model then
      if type(_G.RB.log) == "function" then _G.RB.log("gear: could not reach " .. stationLabel .. " for " .. tostring(key)) end
      return false
    end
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
        if type(_G.RB.log) == "function" then _G.RB.log(("%s needs Lv %d %s (have Lv %d) - trying upgrade prompt"):format(key, needLv, station, lv)) end
        upgradeStation(station)
        local folder2 = workspace:FindFirstChild("Buildings")
        if folder2 then
          for _, m in ipairs(folder2:GetChildren()) do
            if string.find(string.lower(m.Name), station, 1, true) then lv = tonumber(m:GetAttribute("Level")) or lv end
          end
        end
        if lv < needLv then
          if type(_G.RB.log) == "function" then _G.RB.log(("%s still Lv %d/%d - upgrade needs: %s"):format(station, lv, needLv, tostring(_G.RB_UPGRADE_NEEDS or "?"))) end
        end
      end
    end
    local needCraft = math.max(1, wantQty - (invCount(key) or 0))
    for craftI = 1, math.min(needCraft, 20) do
      if (invCount(key) or 0) >= wantQty or (wantQty <= 1 and hasItem(key)) then break end
      pcall(function() Gather:FireServer("craft", key) end)
      task.wait(0.8)
    end
    return (invCount(key) or 0) >= wantQty or (wantQty <= 1 and hasItem(key))
  end
  gatherRaw(key)
  return (invCount(key) or 0) >= wantQty or (wantQty <= 1 and hasItem(key))
end
"""

add(id="gear_best_armour", type="toggle", tab="GEAR", label="Auto equip best armour (auto-on)",
    description="Always wears the best armour you own per slot using Gather wear (Head/Torso/Under/Back/Shoulders/...); re-wears after respawn and when new armour is crafted", default=True,
    onEnable=COMMON + r"""
local Items = require(game:GetService("ReplicatedStorage").Shared:WaitForChild("Items"))
local defs = Items.def or Items
local Gather = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Gather")
local defByNorm = {}
for k, d in pairs(defs) do
  if type(d) == "table" then
    local nm = string.lower(string.gsub(tostring(d.name or k), "%s+", ""))
    defByNorm[nm] = d
  end
end
local function isArmour(d)
  if not d then return false end
  local w = tostring(d.wear or ""):lower()
  if w ~= "" then return true end
  if tonumber(d.armour) then return true end
  return false
end
local function scoreFor(d, key)
  local s = tonumber(d.armour) or 0
  if s <= 0 then
    local l = string.lower(tostring(d.name or key))
    if l:find("starmetal") or l:find("shade") or l:find("starfall") or l:find("ravager") or l:find("skitter") or l:find("nightstalker") or l:find("dreadhorn") then s = 0.5
    elseif l:find("iron") then s = 0.3
    elseif l:find("copper") then s = 0.2
    elseif l:find("wooden") or l:find("bone") or l:find("leather") then s = 0.1 end
  end
  return s
end
local function wornMap()
  local m = {}
  local c = plr.Character
  if c then
    for k, v in pairs(c:GetAttributes()) do
      if type(k) == "string" and string.sub(k, 1, 4) == "Wear" and type(v) == "string" then
        m[string.sub(k, 5)] = v
      end
    end
  end
  return m
end
local function applyBestArmour()
  if not plr.Character then return end
  local inv = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then inv[tostring(e.key)] = tonumber(e.n) end
    end
  end
  local worn = wornMap()
  local best = {}
  local function consider(key)
    local d = defs[key] or defByNorm[string.lower(string.gsub(tostring(key), "%s+", ""))]
    if not d or not isArmour(d) then return end
    local slot = tostring(d.wear or "Torso")
    local sc = scoreFor(d, key)
    if not best[slot] or sc > best[slot].score then best[slot] = { key = key, score = sc } end
  end
  for key, _ in pairs(inv) do consider(key) end
  for slot, key in pairs(worn) do consider(key) end
  for slot, e in pairs(best) do
    local cur = worn[slot]
    local curNorm = cur and string.lower(string.gsub(tostring(cur), "%s+", "")) or ""
    local wantNorm = string.lower(string.gsub(tostring(e.key), "%s+", ""))
    if curNorm ~= wantNorm then
      pcall(function() Gather:FireServer("wear", e.key) end)
      if type(_G.RB.log) == "function" then _G.RB.log("armour: wear " .. tostring(e.key) .. " (" .. tostring(slot) .. ")") end
      task.wait(0.35)
    end
  end
end
_G.RB_T_best_armour = task.spawn(function()
  while true do
    pcall(applyBestArmour)
    task.wait(1.5)
  end
end)
""",
    onDisable=r"if _G.RB_T_best_armour then pcall(task.cancel, _G.RB_T_best_armour) _G.RB_T_best_armour = nil end")

GEAR_MAIN_BODY = r"""
for _, t in ipairs(_G.RB_GEAR_RUNNERS or {}) do pcall(task.cancel, t) end
_G.RB_GEAR_RUNNERS = {}
for _, tn in ipairs({ "RB_T_gear_auto", "RB_T_farm_gather", "RB_T_farm_drops", "RB_T_farm_prompts", "RB_T_build_feed", "RB_T_build_place", "RB_T_build_upgrade", "RB_T_auto_food" }) do
  local t = _G[tn]
  if t then pcall(task.cancel, t); _G[tn] = nil end
end
do
  local ch0 = plr.Character
  local r0 = ch0 and ch0:FindFirstChild("HumanoidRootPart")
  if r0 and r0.Anchored then pcall(function() r0.Anchored = false end) end
end
_G.RB_CFG_GATHER_ON = false
_G.RB_CFG_GEARAUTO_ON = true
if type(_G.RB.log) == "function" then _G.RB.log("gear auto: started (other movers cancelled)") end
local function autoGear()
  if not plr.Character then return end
  local t = tierKey()
  local inv = invKeys()
  local function inTierKey(key, tk)
    for _, k in ipairs(TIERS[tk] or {}) do if k == key then return true end end
    return false
  end
  local ordered = { t, "Tier 4", "Tier 3", "Tier 2", "Tier 1" }
  local held = tostring(plr.Character:GetAttribute("Held") or "")
  local wantP = bestToolKey("pickaxe")
  if wantP and held ~= wantP then
    for _ = 1, 3 do
      pcall(function() Gather:FireServer("hold", wantP) end)
      task.wait(0.18)
      held = tostring(plr.Character and plr.Character:GetAttribute("Held") or "")
      if held == wantP then break end
    end
  end
end
local function directTierNeeds(tk)
  local need = {}
  for _, k in ipairs(TIERS[tk] or {}) do
    local d = defs[k]
    if d and type(d.cost) == "table" then
      for _, c in ipairs(d.cost) do
        local m = tostring(c[1])
        if m ~= "SteelIngot" then need[m] = (need[m] or 0) + (tonumber(c[2]) or 1) end
      end
    end
  end
  return need
end
local function ensureHotbar()
  local entries = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then entries[#entries + 1] = tostring(e.key) end
    end
  end
  if #entries == 0 then return end
  local bestP = bestToolKey("pickaxe")
  local bestA = bestToolKey("axe")
  local obsolete = {}
  for _, k in ipairs(entries) do
    local scP = toolScore(k, "pickaxe")
    if scP > 0 and bestP and k ~= bestP and scP < toolScore(bestP, "pickaxe") then obsolete[k] = true end
    local scA = toolScore(k, "axe")
    if scA > 0 and bestA and k ~= bestA and scA < toolScore(bestA, "axe") then obsolete[k] = true end
  end
  for k, _ in pairs(obsolete) do
    for _ = 1, 2 do
      pcall(function() Gather:FireServer("hold", k) end)
      task.wait(0.25)
      local c = plr.Character
      if c and tostring(c:GetAttribute("Held") or "") == k then
        pcall(function() Gather:FireServer("dropKey") end)
        task.wait(0.4)
        break
      end
    end
  end
  local order = {}
  local seen = {}
  local function add(k) if k and not seen[k] then seen[k] = true; order[#order + 1] = k end end
  add(bestP); add(bestA)
  local fresh = {}
  if type(invNow()) == "table" then
    for _, e in ipairs(invNow()) do
      if type(e) == "table" and e.key and (tonumber(e.n) or 0) > 0 then fresh[#fresh + 1] = tostring(e.key) end
    end
  end
  for _, k in ipairs(fresh) do if not obsolete[k] then add(k) end end
  if #order > 0 then
    local same = (#fresh == #order)
    if same then for i = 1, #order do if fresh[i] ~= order[i] then same = false break end end end
    if not same then pcall(function() Gather:FireServer("order", order) end); task.wait(0.25) end
    _G.RB_HOTBAR_ORDER = order
  end
end
_G.RB_ENSURE_HOTBAR = ensureHotbar
local function autoUpgradeStation(station, targetLv)
  for up = 1, 4 do
    local info = stationUpgradeInfo(station)
    if not info then return false end
    if info.level >= targetLv then return true end
    if #info.needs == 0 then
      if type(_G.RB.log) == "function" then _G.RB.log(station .. ": no upgrade needs parsed (" .. tostring(info.needsText) .. ")") end
      return false
    end
    if type(_G.RB.log) == "function" then _G.RB.log(("%s Lv %d/%d needs: %s"):format(station, info.level, targetLv, tostring(info.needsText))) end
    for _, need in ipairs(info.needs) do
      local key, qty = need.key, need.qty
      if key == "Log" or key == "BigStone" then
        local doneN, guard = 0, 0
        while doneN < qty and guard < qty * 4 + 8 do
          guard = guard + 1
          local cc = plr.Character
          if cc and (tonumber(cc:GetAttribute("Carrying")) or 0) > 0 then
            local cmax = tonumber(cc:GetAttribute("CarryMax")) or 2
            if (tonumber(cc:GetAttribute("Carrying")) or 0) >= cmax then depositHeld() end
          end
          local okG = gatherRaw(key)
          if okG then doneN = doneN + 1 end
          if type(_G.RB.log) == "function" then _G.RB.log(("upgrade %s: %s %s -> %d/%d"):format(station, key, okG and "ok" or "miss", doneN, qty)) end
          task.wait(0.1)
        end
        depositHeld()
        if type(_G.RB.log) == "function" then _G.RB.log(("%s deposit %s %d/%d"):format(station, key, doneN, qty)) end
      else
        ensureItem(key, 0, qty)
        if type(_G.RB.log) == "function" then _G.RB.log(("%s mat %s %d/%d"):format(station, key, tostring(invCount(key) or 0), qty)) end
      end
    end
    upgradeStation(station)
    local info2 = stationUpgradeInfo(station)
    local lv2 = info2 and info2.level or -1
    if type(_G.RB.log) == "function" then _G.RB.log(("%s upgrade -> Lv %d"):format(station, lv2)) end
    if lv2 <= info.level then
      if type(_G.RB.log) == "function" then _G.RB.log(station .. ": upgrade did not apply (missing mats or prompt)") end
      return false
    end
  end
  local info3 = stationUpgradeInfo(station)
  return info3 and info3.level >= targetLv
end
local function townHallPos()
  local ths = workspace:FindFirstChild("TownHalls")
  if not ths then return nil end
  for _, m in ipairs(ths:GetDescendants()) do
    local bp = nil
    if m:IsA("Model") then bp = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart") end
    if not bp and m:IsA("BasePart") then bp = m end
    if bp then return bp.Position end
  end
end
local function fleeToTownHall()
  local th = townHallPos()
  local r0 = root()
  if not th or not r0 then return false end
  pcall(function() r0.Anchored = false end)
  local safeY = math.max(r0.Position.Y, th.Y) + 60
  local t0 = os.clock()
  while os.clock() - t0 < 6 do
    local r = root(); if not r then break end
    if r.Position.Y >= safeY then break end
    local p = r.Position
    pcall(function() r.CFrame = CFrame.new(p.X, math.min(safeY, p.Y + 8), p.Z) * (r.CFrame - r.CFrame.Position) end)
    task.wait(0.05)
  end
  t0 = os.clock()
  while os.clock() - t0 < 8 do
    local r = root(); if not r then break end
    local p = r.Position
    local fl = Vector3.new(th.X - p.X, 0, th.Z - p.Z)
    if fl.Magnitude < 6 then break end
    local d2 = fl.Unit
    pcall(function() r.CFrame = CFrame.new(p + d2 * math.min(fl.Magnitude, 5.5)) * (r.CFrame - r.CFrame.Position) end)
    task.wait(0.05)
  end
  t0 = os.clock()
  while os.clock() - t0 < 6 do
    local r = root(); if not r then break end
    local p = r.Position
    if p.Y <= th.Y + 4 then break end
    pcall(function() r.CFrame = CFrame.new(p.X, math.max(th.Y + 4, p.Y - 5.5), p.Z) * (r.CFrame - r.CFrame.Position) end)
    task.wait(0.05)
  end
  return true
end
local function takeJob(jobName)
  if tostring(plr:GetAttribute("Job") or "") == tostring(jobName) then return true end
  local Jobs = RS:WaitForChild("Remotes"):WaitForChild("Jobs")
  local jp, jpd = nil, 1e9
  for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("ProximityPrompt") and string.lower(tostring(d.ActionText or "")):find("pick a job") then
      local pp = gpPos(d)
      if pp then
        local r0 = root()
        local dd = r0 and (pp - r0.Position).Magnitude or 1e9
        if dd < jpd then jpd, jp = dd, pp end
      end
    end
  end
  if jp and jpd > 10 then
    if not travelToPos(Vector3.new(jp.X, jp.Y + 3, jp.Z)) then
      local r0 = root()
      if r0 and jpd < 400 then r0.CFrame = CFrame.new(Vector3.new(jp.X, jp.Y + 3, jp.Z)) end
    end
    task.wait(0.25)
  end
  pcall(function() Jobs:FireServer("take", jobName) end)
  if type(_G.RB.log) == "function" then _G.RB.log("gear: taking job " .. tostring(jobName) .. " (was " .. tostring(plr:GetAttribute("Job")) .. ")") end
  for _ = 1, 15 do
    if tostring(plr:GetAttribute("Job") or "") == tostring(jobName) then return true end
    task.wait(0.2)
  end
  if type(_G.RB.log) == "function" then _G.RB.log("gear: job change to " .. tostring(jobName) .. " failed (have " .. tostring(plr:GetAttribute("Job")) .. ")") end
  return false
end
local function findBuildTest()
  local roots = {}
  pcall(function() if gethui then roots[#roots + 1] = gethui() end end)
  pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
  pcall(function() roots[#roots + 1] = plr:FindFirstChild("PlayerGui") end)
  local seen = {}
  for _, rt in ipairs(roots) do
    if rt then
      for _, g in ipairs(rt:GetChildren()) do
        if not seen[g] then
          seen[g] = true
          for _, d in ipairs(g:GetDescendants()) do
            if d:IsA("BindableFunction") and d.Name == "Test" then
              local ok, res = pcall(function() return d:Invoke("status") end)
              if ok and type(res) == "string" and res:find("placing=") then return d end
            end
          end
        end
      end
    end
  end
end
local function baseVec()
  local b = _G.RB_BASE_POS
  if type(b) == "table" and tonumber(b.x) then return Vector3.new(tonumber(b.x), tonumber(b.y), tonumber(b.z)) end
  local r = root()
  if r then
    _G.RB_BASE_POS = { x = r.Position.X, y = r.Position.Y, z = r.Position.Z }
    return r.Position
  end
end
local function nearStation(prefix, base, radius)
  local folder = workspace:FindFirstChild("Buildings") or workspace
  local real, plan, realD = nil, nil, 1e9
  for _, m in ipairs(folder:GetDescendants()) do
    if m:IsA("Model") and string.find(string.lower(m.Name), string.lower(prefix), 1, true) then
      local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      if part then
        local d = (part.Position - base).Magnitude
        if d <= radius then
          local isPlan = m:GetAttribute("Blueprint") == true or string.find(string.lower(m.Name), "plan", 1, true) ~= nil
          if isPlan then
            if not plan then plan = m end
          elseif realBuilding(m) then
            if d < realD then realD = d; real = m end
          end
        end
      end
    end
  end
  return real, plan
end
local function placeStation(planKey, base)
  local tf = findBuildTest()
  if not tf then return false end
  do
    local r0 = root()
    if not r0 then return false end
    if (r0.Position - base).Magnitude > 12 then travelToPos(base + Vector3.new(0, 3, 0)) end
  end
  pcall(function() tf:Invoke("open") end)
  task.wait(0.2)
  pcall(function() tf:Invoke("start", planKey) end)
  task.wait(0.4)
  local placed = false
  for _, d in ipairs({ 10, 14, 20, 8, 6, 24 }) do
    for a = 0, 7 do
      local ang = a * 0.785
      local gp = base + Vector3.new(math.cos(ang), 0, math.sin(ang)) * d
      local hit = workspace:Raycast(gp + Vector3.new(0, 60, 0), Vector3.new(0, -200, 0))
      if hit then gp = hit.Position end
      pcall(function() tf:Invoke("aim", gp) end)
      task.wait(0.38)
      local st = select(2, pcall(function() return tf:Invoke("status") end))
      if type(st) == "string" and st:find("ok=true") then
        pcall(function() tf:Invoke("click") end)
        task.wait(1.2)
        placed = true
        break
      end
    end
    if placed then break end
  end
  pcall(function() tf:Invoke("stop") end)
  return placed
end
local function planItemKey(nm)
  local want = itemNorm(nm)
  if PN.Items then
    for k, v in pairs(PN.Items) do
      if type(v) == "table" and itemNorm(v.name or k) == want then return k end
    end
  end
end
local function feedPlanModel(model)
  for pass = 1, 80 do
    if not model or not model.Parent then return true end
    local pr, text = nil, ""
    for _, d in ipairs(model:GetDescendants()) do
      if d:IsA("ProximityPrompt") and d.Enabled then
        local at = string.lower(tostring(d.ActionText or ""))
        if at:find("add materials") or at:find("add log") or at:find("add stone") or at:find("feed") then
          pr = d
          text = tostring(d.ObjectText or "")
          break
        end
      end
    end
    if not pr then
      if model:GetAttribute("Blueprint") ~= true then return true end
      task.wait(0.6)
    else
      local need = string.match(text, "needs%s+%d+%s+([^,]+)")
      if need then need = string.gsub(need, "%s+$", "") end
      local key = need and planItemKey(need) or nil
      if key then
        local carry = PN.Items and PN.Items[key] and PN.Items[key].carry == true
        if carry then
          local c0 = plr.Character
          local carrying = c0 and tonumber(c0:GetAttribute("Carrying")) or 0
          if (carrying or 0) <= 0 then
            local okG = gatherRaw(key)
            if type(_G.RB.log) == "function" then _G.RB.log("feed: gather " .. tostring(key) .. " ok=" .. tostring(okG) .. " carrying=" .. tostring(plr.Character and plr.Character:GetAttribute("Carrying"))) end
            task.wait(0.2)
          end
        else
          if (invCount(key) or 0) <= 0 then
            ensureItem(key, 0, 1)
            task.wait(0.2)
          end
        end
        local pp = gpPos(pr)
        if pp then
          local r = root()
          if r and (r.Position - pp).Magnitude > 6 then travelToPos(Vector3.new(pp.X, pp.Y + 2, pp.Z)) end
          task.wait(0.15)
          firePromptRaw(pr)
          task.wait(0.5)
          if type(_G.RB.log) == "function" then _G.RB.log("feed: fired " .. tostring(pr.ActionText) .. " carrying=" .. tostring(plr.Character and plr.Character:GetAttribute("Carrying"))) end
        end
      else
        task.wait(0.4)
      end
    end
  end
  return model ~= nil and model.Parent ~= nil and model:GetAttribute("Blueprint") ~= true
end
local function ensureBaseStations()
  local base = baseVec()
  if not base then return end
  local bt = tostring(_G.RB_CFG_BASE_TIER or "Tier 2")
  local stations = { "BuildingTable", "CraftingTable" }
  local needLv = 1
  if string.sub(bt, 1, 6) == "Tier 2" then
    stations = { "BuildingTable", "CraftingTable", "Forge", "Blacksmith" }
    needLv = 2
  elseif string.sub(bt, 1, 6) == "Tier 3" then
    stations = { "BuildingTable", "CraftingTable", "Forge", "Blacksmith" }
    needLv = 3
  end
  for _, stName in ipairs(stations) do
    local real, plan = nearStation(stName, base, 300)
    if not real then
      if plan then
        if type(_G.RB.log) == "function" then _G.RB.log("base: feeding plan " .. tostring(plan.Name)) end
        feedPlanModel(plan)
      else
        if type(_G.RB.log) == "function" then _G.RB.log("base: no " .. stName .. " within 300 - building it") end
        if not takeJob("Engineer") then
          if type(_G.RB.log) == "function" then _G.RB.log("base: need Engineer job to place " .. stName) end
          return
        end
        if placeStation(stName, base) then
          local _, newPlan = nearStation(stName, base, 300)
          if newPlan then feedPlanModel(newPlan) end
        else
          if type(_G.RB.log) == "function" then _G.RB.log("base: could not place " .. stName .. " plan (need Building Table GUI)") end
          return
        end
      end
      local doneReal = nearStation(stName, base, 300)
      if type(_G.RB.log) == "function" then _G.RB.log("base: " .. stName .. " done=" .. tostring(doneReal ~= nil)) end
    end
  end
  do
    local bs = nearStation("Blacksmith", base, 300)
    if bs then
      local lvl = tonumber(bs:GetAttribute("Level")) or 1
      if lvl < needLv then
        if type(_G.RB.log) == "function" then _G.RB.log(("base: Blacksmith Lv %d < %d - upgrading"):format(lvl, needLv)) end
        pcall(function() autoUpgradeStation("blacksmith", needLv) end)
      end
    end
  end
end
local function gearMain()
  local t = tierKey()
  _G.RB_ABORT = false
  if type(_G.RB.log) == "function" then _G.RB.log("gear auto: start " .. t) end
  local passes, lastDone = 0, -1
  while true do
    if _G.RB_ABORT then
      _G.RB_ABORT = false
      if type(_G.RB.log) == "function" then _G.RB.log("gear auto: stopped after attack escape") end
      break
    end
    do
      local ch = plr.Character
      local hh = ch and ch:FindFirstChildOfClass("Humanoid")
      if hh and hh.MaxHealth > 0 and (hh.Health / hh.MaxHealth) < 0.35 then
        if type(_G.RB.log) == "function" then _G.RB.log("gear auto: low HP (" .. math.floor(hh.Health) .. "/" .. math.floor(hh.MaxHealth) .. ") - fleeing to Town Hall") end
        for _, k in ipairs({ "RB_T_farm_gather", "RB_T_farm_drops", "RB_T_farm_prompts" }) do
          if _G[k] then pcall(task.cancel, _G[k]); _G[k] = nil end
        end
        pcall(fleeToTownHall)
        break
      end
    end
    local curT = tierKey()
    if curT ~= t then
      t = curT; passes = 0; lastDone = -1
      if type(_G.RB.log) == "function" then _G.RB.log("gear auto: switching to " .. t) end
    end
    passes = passes + 1
    pcall(autoGear)
    do
      local noPick = not (hasItem("StonePickaxe") or hasItem("CopperPickaxe") or hasItem("IronPickaxe") or hasItem("CrystalPickaxe") or hasItem("SteelPickaxe"))
      local noAxe = not (hasItem("StoneAxe") or hasItem("CopperAxe") or hasItem("IronAxe") or hasItem("CrystalAxe") or hasItem("SteelAxe"))
      if noPick then
        if type(_G.RB.log) == "function" then _G.RB.log("gear: no pickaxe - crafting StonePickaxe first") end
        ensureItem("StonePickaxe", 0, 1)
        ensureHotbar()
      end
      if noAxe then
        if type(_G.RB.log) == "function" then _G.RB.log("gear: no axe - crafting StoneAxe first (wood)") end
        ensureItem("StoneAxe", 0, 1)
        ensureHotbar()
      end
    end
    if _G.RB_CFG_BASE_BUILD == true and not _G.RB_T_base_build then pcall(ensureBaseStations) end
    local blockTierLoop = false
    if t == "Tier 4" then
      if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: ensuring CrystalPickaxe (auto-upgrade Blacksmith) + recipe mats") end
      ensureItem("IronPickaxe", 0, 1)
      ensureHotbar()
      if not hasItem("CrystalPickaxe") then
        local bi = stationUpgradeInfo and stationUpgradeInfo("blacksmith")
        if bi then
          if type(_G.RB.log) == "function" then _G.RB.log(("tier 4 prep: Blacksmith Lv %d - target Lv 3"):format(bi.level)) end
          if bi.level < 3 then
            autoUpgradeStation("blacksmith", 3)
            ensureHotbar()
          end
        else
          if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: no Blacksmith found") end
        end
        if not hasItem("CrystalPickaxe") then
          ensureItem("CrystalPickaxe", 0, 1)
        end
        if hasItem("CrystalPickaxe") then
          ensureHotbar()
          if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: CrystalPickaxe ready") end
        else
          if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: waiting on CrystalPickaxe (Blacksmith Lv3 / upgrade mats)") end
          blockTierLoop = true
        end
      end
      if not blockTierLoop then
        local needs = directTierNeeds(t)
        local order = {}
        for mat, qty in pairs(needs) do order[#order + 1] = { mat = mat, qty = qty } end
        table.sort(order, function(a, b) return a.qty > b.qty end)
        for _, e in ipairs(order) do
          local haveNow = invCount(e.mat) or 0
          if haveNow < e.qty then
            local okP = ensureItem(e.mat, 0, e.qty)
            if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: " .. e.mat .. " -> " .. tostring(invCount(e.mat) or 0) .. "/" .. tostring(e.qty) .. (okP and " ok" or " pending")) end
          end
        end
        local missT = {}
        if not hasItem("IronPickaxe") then missT[#missT + 1] = "IronPickaxe" end
        if not hasItem("CrystalPickaxe") then missT[#missT + 1] = "CrystalPickaxe" end
        local missM = {}
        for mat, qty in pairs(needs) do
          local h = invCount(mat) or 0
          if h < qty then missM[#missM + 1] = mat .. " " .. h .. "/" .. qty end
        end
        if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prep: tools=" .. (#missT > 0 and table.concat(missT, ",") or "ok") .. " mats=" .. (#missM > 0 and table.concat(missM, ", ") or "ok")) end
        if #missT == 0 and #missM == 0 then
          if type(_G.RB.log) == "function" then _G.RB.log("tier 4 prereqs ready! blocker: SteelIngot x91 needs Starmetal Ore from another planet") end
          break
        end
      end
    end
    if not blockTierLoop then
      local done = 0
      for _, key in ipairs(TIERS[t] or {}) do
        local ok = ensureItem(key, 0)
        if ok then done = done + 1 end
        if type(_G.RB.log) == "function" then _G.RB.log("gear auto: " .. key .. " -> " .. (ok and "ok" or "not yet")) end
        task.wait(0.25)
      end
      if type(_G.RB.log) == "function" then _G.RB.log(("gear auto: pass %d %d/%d"):format(passes, done, #(TIERS[t] or {}))) end
      if done == #(TIERS[t] or {}) then break end
      if done <= lastDone and passes >= 3 then
        if type(_G.RB.log) == "function" then _G.RB.log("gear auto: stuck (mats/bench) - stopping; toggle again later") end
        break
      end
      lastDone = done
      task.wait(1)
    else
      task.wait(1)
    end
  end
end
"""

add(id="base_set", type="button", tab="GEAR", label="Set farm base = my position",
    description="Records your current position as the base spot; stations (Building Table, Crafting Table, Forge, Blacksmith) are kept/built within 300 studs of it",
    onClick=COMMON + r"""
local r = hrp()
if r then
  _G.RB_BASE_POS = { x = r.Position.X, y = r.Position.Y, z = r.Position.Z }
  if type(_G.RB.log) == "function" then _G.RB.log(("base set: %.0f, %.0f, %.0f"):format(r.Position.X, r.Position.Y, r.Position.Z)) end
else
  if type(_G.RB.log) == "function" then _G.RB.log("base: no character") end
end
""")

add(id="base_build_tier", type="dropdown", tab="GEAR", label="Base build tier",
    description="Which stations the base builder sets up: Tier 1 = Building Table + Crafting Table; Tier 2 = + Forge + Blacksmith Lv2; Tier 3 = + Blacksmith Lv3",
    default="Tier 2 (Forge + Blacksmith Lv2)",
    options=["Tier 1 (Crafting Table)", "Tier 2 (Forge + Blacksmith Lv2)", "Tier 3 (Blacksmith Lv3)"],
    onChange=r"_G.RB_CFG_BASE_TIER = _G.RB_LAST_VALUE")

add(id="gear_base_build", type="toggle", tab="GEAR", label="Build base stations within 300 studs",
    description="Runs on its own: if Building Table / Crafting Table / Forge / Blacksmith is missing within 300 studs of the base, places the plan and feeds Log/Big Stone/materials automatically (set base first)", default=False,
    onEnable=GEAR_TIERS_CODE + GEAR_MAIN_BODY + r"""
_G.RB_CFG_BASE_BUILD = true
if _G.RB_T_base_build then pcall(task.cancel, _G.RB_T_base_build); _G.RB_T_base_build = nil end
_G.RB_T_base_build = task.spawn(function()
  while true do
    if _G.RB_CFG_BASE_BUILD == false then break end
    local ok, err = xpcall(ensureBaseStations, debug.traceback)
    if not ok and type(_G.RB.log) == "function" then _G.RB.log("base build ERROR: " .. tostring(err):sub(1, 200)) end
    task.wait(5)
  end
end)
""",
    onDisable=r"if _G.RB_T_base_build then pcall(task.cancel, _G.RB_T_base_build); _G.RB_T_base_build = nil end _G.RB_CFG_BASE_BUILD = false")

add(id="gear_auto_tier", type="toggle", tab="GEAR", label="Auto farm + craft selected tier gear",
    description="Gathers raw mats/nodes, smelts ingots, crafts intermediates and the tier items (logs progress; warns if a bench needs upgrading)", default=False,
    onEnable=GEAR_TIERS_CODE + GEAR_MAIN_BODY + r"""_G.RB_GEAR_API = { gatherRaw = gatherRaw, ensureItem = function(k, d, q) return ensureItem(k, d or 0, q or 1) end, upgradeStation = upgradeStation, tpTo = tpTo, invCount = invCount, stationModel = stationModel, nearestNode = nearestNode, equipPickaxe = equipPickaxe, travelToPos = travelToPos }
_G.RB_GEAR_RUNNERS = _G.RB_GEAR_RUNNERS or {}
_G.RB_T_gear_auto = task.spawn(function()
  local ok, err = xpcall(gearMain, debug.traceback)
  if not ok and type(_G.RB.log) == "function" then _G.RB.log("gear auto ERROR: " .. tostring(err)) end
end)
table.insert(_G.RB_GEAR_RUNNERS, _G.RB_T_gear_auto)
""",
    onDisable=r"for _, t in ipairs(_G.RB_GEAR_RUNNERS or {}) do pcall(task.cancel, t) end _G.RB_GEAR_RUNNERS = {} if _G.RB_T_gear_auto then pcall(task.cancel, _G.RB_T_gear_auto) _G.RB_T_gear_auto = nil end local c0 = game:GetService('Players').LocalPlayer.Character local r0 = c0 and c0:FindFirstChild('HumanoidRootPart') if r0 and r0.Anchored then pcall(function() r0.Anchored = false end) end _G.RB_CFG_GEARAUTO_ON = false")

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

sect("TELEPORT", "Planets")
PLANET_OPTIONS = [
    "1: Wazzan's", "2: himdelers", "3: KORKO GREAT EMPIRE", "4: Viltrumite",
    "5: Resource 2500", "6: Resource 3000", "7: Deadly 1800", "8: Resource 3000",
    "9: Deadly 1800", "10: Deadly 3000", "11: Deadly 1500",
]
add(id="tp_planet_sel", type="dropdown", tab="TELEPORT", label="Planet to teleport to",
    description="Direct teleport attempt to planet surface (server anti-cheat may rescue you back; log says blocked)", default=PLANET_OPTIONS[0],
    options=PLANET_OPTIONS, onChange=r"_G.RB_CFG_PLANET = _G.RB_LAST_VALUE")
add(id="tp_planet_go", type="button", tab="TELEPORT", label="Teleport: selected planet (direct)",
    onClick=COMMON + r"""
local sel = tostring(_G.RB_CFG_PLANET or "1")
local idx = tonumber(string.match(sel, "^(%d+)")) or 1
local Planet = require(game:GetService("ReplicatedStorage").Shared.Planet)
local p = Planet.list and Planet.list[idx]
if not p then
  if type(_G.RB.log) == "function" then _G.RB.log("planet: invalid index " .. tostring(idx)) end
  return
end
local r = hrp()
if not r then
  if type(_G.RB.log) == "function" then _G.RB.log("planet: no character (be in game, not lobby)") end
  return
end
local dir = p.spawn
if typeof(dir) ~= "Vector3" then dir = Vector3.new(0, 1, 0) end
if dir.Magnitude < 0.001 then dir = Vector3.new(0, 1, 0) end
dir = dir.Unit
local target = p.center + dir * (p.radius + 30)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { plr.Character }
local hit = workspace:Raycast(target + dir * 200, -dir * 500, params)
local finalPos = hit and (hit.Position + dir * 4) or target
local function doTp()
  local rr = hrp()
  if rr then
    pcall(function() rr.AssemblyLinearVelocity = Vector3.zero end)
    pcall(function() rr.CFrame = CFrame.new(finalPos) end)
  end
end
doTp()
task.wait(0.25)
local r2 = hrp()
if r2 and (r2.Position - finalPos).Magnitude > 150 then
  doTp()
  task.wait(0.5)
end
local r3 = hrp()
if type(_G.RB.log) == "function" then
  if r3 and (r3.Position - finalPos).Magnitude > 300 then
    _G.RB.log("planet: tp rubberbanded/blocked (server moved you back) " .. sel)
  else
    _G.RB.log("planet: tp " .. sel .. " -> " .. tostring(finalPos))
  end
end
""")

sect("TELEPORT", "Buildings")
for fid, label, prefix, folder in [
    ("tp_craft", "Crafting Table", "craftingtable", "Buildings"),
    ("tp_btable", "Building Table", "buildingtable", "Buildings"),
    ("tp_forge", "Forge", "forge", "Buildings"),
    ("tp_blacksmith", "Blacksmith", "blacksmith", "Buildings"),
    ("tp_townhall", "Town Hall", "townhall", "TownHalls"),
]:
    add(id=fid, type="button", tab="TELEPORT", label="Teleport: " + label,
        onClick=TP_FUNCTION + 'tpBuilding("%s", "%s")\n' % (prefix, folder))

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
  bush = Color3.fromRGB(120, 255, 190),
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
local function espRangePlayers()
  return tonumber(_G.RB_CFG_ESP_RANGE_P) or 600
end
local function espRangeNodes()
  return tonumber(_G.RB_CFG_ESP_RANGE_N) or 600
end
"""

sect("ESP", "Targets")
add(id="esp_players", type="toggle", tab="ESP", label="ESP: players (glow + box + health)",
    description="Highlight through walls + box fitted to the character body + health bar + name", default=False,
    onEnable=ESP_COMMON + r"""
if _G.RB_C_esp_players then pcall(function() _G.RB_C_esp_players:Disconnect() end) _G.RB_C_esp_players = nil end
do
  local roots = {}
  pcall(function() if gethui then roots[#roots + 1] = gethui() end end)
  pcall(function() roots[#roots + 1] = game:GetService("CoreGui") end)
  pcall(function() roots[#roots + 1] = plr:FindFirstChild("PlayerGui") end)
  for _, root in ipairs(roots) do
    if root then
      for _, g in ipairs(root:GetChildren()) do
        if g:IsA("ScreenGui") and (g.Name == "RB_PlayerESP" or g.Name == "RB_NodeESP" or g.Name == "RB_DropESP") then pcall(function() g:Destroy() end) end
      end
    end
  end
end
_G.RB_ESP_PLAYERS = nil
local gui = _G.RB_ESP_PLAYERS
if not gui or not gui.Parent then
  gui = Instance.new("ScreenGui"); gui.Name = "RB_PlayerESP"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true
  gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
  _G.RB_ESP_PLAYERS = gui
end
local slots = {}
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
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.72; hl.OutlineTransparency = 0; hl.Parent = gui; hl.Enabled = false
  return { holder = holder, fill = fill, bx = bx, st = st, bar = bar, tag = tag, hl = hl }
end
local BODY_NAMES = { Head = true, UpperTorso = true, LowerTorso = true, Torso = true, LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true, RightLowerArm = true, RightHand = true, LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true }
local function bboxScreen(cam, char)
  local minX, maxX, minY, maxY = math.huge, -math.huge, math.huge, -math.huge
  local any = false
  local function addPart(part)
    if not (part and part:IsA("BasePart") and part.Transparency < 1) then return end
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
  for _, ch in ipairs(char:GetChildren()) do
    if ch:IsA("BasePart") and BODY_NAMES[ch.Name] then addPart(ch) end
  end
  if not any then
    for _, part in ipairs(char:GetDescendants()) do
      if part:IsA("BasePart") and part.Transparency < 1 and not part:FindFirstAncestorOfClass("Accessory") and not part:FindFirstAncestorOfClass("Tool") then addPart(part) end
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
  local range = espRangePlayers()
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
            local color = Color3.fromRGB(130, 205, 255)
            if _G.RB_CFG_ESP_RAINBOW then color = espColor(nil) end
            local w, bh = maxX - minX, maxY - minY
            it.holder.Visible = true
            it.holder.Position = UDim2.new(0, minX, 0, minY)
            it.holder.Size = UDim2.fromOffset(w, bh)
            it.fill.BackgroundTransparency = fillT
            it.st.Color = color
            it.tag.TextColor3 = Color3.fromRGB(255, 255, 255)
            it.tag.Text = string.format("%s %d [%d]", tostring(p.Name), math.floor(h.Health + 0.5), math.floor(dist + 0.5))
            local ratio = math.clamp(h.Health / math.max(h.MaxHealth, 1), 0, 1)
            it.bar.Size = UDim2.new(1, 0, ratio, 0)
            if it.hl.Adornee ~= p.Character then it.hl.Adornee = p.Character end
            it.hl.Enabled = true
            it.hl.FillColor = color
            it.hl.OutlineColor = color
          end
        end
      end
    end
  end
  for i = n + 1, #slots do
    slots[i].holder.Visible = false
    slots[i].hl.Enabled = false
  end
end)
""",
    onDisable=r"if _G.RB_C_esp_players then pcall(function() _G.RB_C_esp_players:Disconnect() end) _G.RB_C_esp_players = nil end if _G.RB_ESP_PLAYERS then pcall(function() _G.RB_ESP_PLAYERS:Destroy() end) _G.RB_ESP_PLAYERS = nil end")

add(id="esp_drops", type="toggle", tab="ESP", label="ESP: drops (glow through walls + names)",
    description="Highlight glow on drops with name + distance label; per-item colours", default=False,
    onEnable=ESP_COMMON + r"""
if _G.RB_C_esp_drops then pcall(function() _G.RB_C_esp_drops:Disconnect() end) _G.RB_C_esp_drops = nil end
if _G.RB_ESP_DROPS then pcall(function() _G.RB_ESP_DROPS:Destroy() end) _G.RB_ESP_DROPS = nil end
local function partOf(d)
  if d:IsA("BasePart") then return d end
  if d:IsA("Model") then return d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart") end
end
local gui = Instance.new("ScreenGui"); gui.Name = "RB_DropESP"; gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
_G.RB_ESP_DROPS = gui
local slots = {}
local function makeSlot()
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.6; hl.OutlineTransparency = 0; hl.Parent = gui; hl.Enabled = false
  local bb = Instance.new("BillboardGui"); bb.AlwaysOnTop = true; bb.Size = UDim2.fromOffset(120, 18)
  bb.StudsOffset = Vector3.new(0, 2, 0); bb.Enabled = false; bb.Parent = gui
  local lab = Instance.new("TextLabel"); lab.BackgroundTransparency = 1; lab.Size = UDim2.fromScale(1, 1)
  lab.TextSize = 12; lab.Font = Enum.Font.GothamBold; lab.TextColor3 = Color3.fromRGB(255, 255, 255); lab.TextStrokeTransparency = 0.25; lab.Parent = bb
  return { hl = hl, bb = bb, lab = lab }
end
_G.RB_C_esp_drops = game:GetService("RunService").RenderStepped:Connect(function()
  local drops = workspace:FindFirstChild("Drops")
  local root = hrp(); local rp = root and root.Position
  local n = 0
  local range = espRangePlayers()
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
          it.lab.TextColor3 = Color3.fromRGB(255, 255, 255)
          it.lab.Text = string.format("%s [%d]", tostring(d.Name), math.floor(dist + 0.5))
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
    description="Highlight glow + floating label on resource nodes within the NODES range", default=False,
    onEnable=ESP_COMMON + r"""
if _G.RB_C_esp_nodes then pcall(function() _G.RB_C_esp_nodes:Disconnect() end) _G.RB_C_esp_nodes = nil end
if _G.RB_ESP_NODES then pcall(function() _G.RB_ESP_NODES:Destroy() end) _G.RB_ESP_NODES = nil end
local PN = require(game:GetService("ReplicatedStorage").Shared.PlanetNodes)
local gui = Instance.new("ScreenGui"); gui.Name = "RB_NodeESP"; gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
_G.RB_ESP_NODES = gui
local slots = {}
local function firstPart(v)
  local best, bestScore = nil, -1e18
  local kind = v.node and v.node.kind
  if v.parts then
    for _, e in ipairs(v.parts) do
      local p = e.part or e
      if typeof(p) == "Instance" and p:IsA("BasePart") and p.Parent then
        local score
        if kind == "tree" or kind == "bush" then
          score = p.Position.Y + p.Size.Y * 0.25
        else
          score = p.Size.X * p.Size.Y * p.Size.Z
        end
        if score > bestScore then bestScore, best = score, p end
      end
    end
  end
  return best
end
local function makeSlot()
  local hl = Instance.new("Highlight"); hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  hl.FillTransparency = 0.65; hl.OutlineTransparency = 0.05; hl.Parent = gui; hl.Enabled = false
  local bb = Instance.new("BillboardGui"); bb.AlwaysOnTop = true; bb.Size = UDim2.fromOffset(120, 18)
  bb.StudsOffset = Vector3.new(0, 3, 0); bb.Enabled = false; bb.Parent = gui
  local lab = Instance.new("TextLabel"); lab.BackgroundTransparency = 1; lab.Size = UDim2.fromScale(1, 1)
  lab.TextSize = 12; lab.Font = Enum.Font.GothamBold; lab.TextColor3 = Color3.fromRGB(255, 255, 255); lab.TextStrokeTransparency = 0.25; lab.Parent = bb
  return { hl = hl, bb = bb, lab = lab }
end
_G.RB_C_esp_nodes = game:GetService("RunService").RenderStepped:Connect(function()
  local root = hrp(); local rp = root and root.Position
  local n = 0
  local range = espRangeNodes()
  if rp then
    local want = _G.RB_CFG_ESP_NODE_KIND or "All"
    local perItem = _G.RB_CFG_ESP_ITEMCOLORS ~= false
    for id, v in pairs(PN.live) do
      if n >= 150 then break end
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
            it.lab.TextColor3 = Color3.fromRGB(255, 255, 255)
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
add(id="esp_item_colors", type="toggle", tab="ESP", label="Per-item / per-kind colours", description="Different colour for each item name / node kind", default=True,
    onEnable=r"_G.RB_CFG_ESP_ITEMCOLORS = true", onDisable=r"_G.RB_CFG_ESP_ITEMCOLORS = false")
add(id="esp_color", type="dropdown", tab="ESP", label="ESP color (when per-item off / rainbow off)", default="Red",
    options=["Red", "Orange", "Gold", "White", "Cyan", "Purple"],
    onChange=r"_G.RB_CFG_ESP_COLOR = _G.RB_LAST_VALUE")
add(id="esp_rainbow", type="toggle", tab="ESP", label="Rainbow ESP", description="Cycles the ESP color", default=False,
    onEnable=r"_G.RB_CFG_ESP_RAINBOW = true", onDisable=r"_G.RB_CFG_ESP_RAINBOW = false")
add(id="esp_range_players", type="slider", tab="ESP", label="ESP range: players / drops", min=50, max=2000, step=25, default=600,
    onChange=r"_G.RB_CFG_ESP_RANGE_P = _G.RB_LAST_VALUE")
add(id="esp_range_nodes", type="slider", tab="ESP", label="ESP range: resource nodes only", min=50, max=2000, step=25, default=600,
    onChange=r"_G.RB_CFG_ESP_RANGE_N = _G.RB_LAST_VALUE")
add(id="esp_node_kind", type="dropdown", tab="ESP", label="Node ESP kind",
    description="Which node kinds the node ESP shows", default="All",
    options=["All", "tree", "bush", "rock", "ore", "crystal", "fiber", "food", "crop"],
    onChange=r"_G.RB_CFG_ESP_NODE_KIND = _G.RB_LAST_VALUE")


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
    os.makedirs(os.path.join(HERE, "games"), exist_ok=True)
    with open(os.path.join(HERE, "games", PLACE + ".lua"), "w", encoding="utf-8") as f:
        f.write("return {features=" + lua_literal(FEATURES) + "}\n")
    with open(os.path.join(HERE, "games", PLACE + ".json"), "w", encoding="utf-8") as f:
        json.dump(FEATURES, f, ensure_ascii=False, indent=1)
    if PLACE == DEFAULT_PLACE:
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
    cmds.append({"id": nid, "kind": "ui", "place": PLACE, "features": FEATURES})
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
