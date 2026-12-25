-- discovery.lua — Roblox executor bridge for Astra.
-- Dumps the client-side game tree/prompts/remotes/UI/player to the local webhook,
-- spies RemoteEvent/RemoteFunction calls, and polls a command queue so Astra can
-- fire remotes, run Lua and request dumps and see the results.

local CONFIG = {
  base = _G.RB_BASE or "http://127.0.0.1:8765",
  max_depth = 5,
  max_instances = 6000,
  max_parts = 1500,
  spy = true,
  commands = true,
  ui = false,               -- no GUI by default; Astra can push features later (ui command loads it)
  dump_every = 0,           -- seconds; 0 = only on load / F7 / command
  command_poll = 1.5,
  flush_every = 2.0,
}
if type(_G.RB_UNLOAD) == 'function' then pcall(_G.RB_UNLOAD)
elseif _G.RB and type(_G.RB.unload) == 'function' then pcall(_G.RB.unload) end
if type(_G.RB_CONFIG) == "table" then
  for k, v in pairs(_G.RB_CONFIG) do CONFIG[k] = v end
end
_G.RB_CONFIG = CONFIG
local alive = true
local f7_conn = nil
local REPO = _G.RB_REPO_BASE or "https://raw.githubusercontent.com/rufusm0001-stack/rb-astra-loader/main/"

local LOG_MAX = 500
local logs = {}
local stats = { instances = 0, prompts = 0, remotes = 0, ui = 0, events = 0, last_dump = 0 }

local function log(msg)
  local line = ("[%s] %s"):format(os.date("%H:%M:%S"), tostring(msg):sub(1, 160))
  logs[#logs + 1] = line
  if #logs > LOG_MAX then table.remove(logs, 1) end
  print("[astra] " .. line)
end

local function notify(text)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = "Astra Dragonforge",
      Text = tostring(text):sub(1, 150),
      Duration = 4,
    })
  end)
end

-- ---------------------------------------------------------------- json encode
local function json_escape(s)
  s = s:gsub('[%c"\\]', function(c)
    if c == '"' then return '\\"' end
    if c == '\\' then return '\\\\' end
    if c == '\n' then return '\\n' end
    if c == '\r' then return '\\r' end
    if c == '\t' then return '\\t' end
    return string.format('\\u%04x', c:byte())
  end)
  return s
end

local function encode(v, depth, seen)
  depth = depth or 0
  if depth > 8 then return 'null' end
  local t = type(v)
  if t == 'nil' then return 'null'
  elseif t == 'boolean' then return v and 'true' or 'false'
  elseif t == 'number' then
    if v ~= v or v == math.huge or v == -math.huge then return 'null' end
    if math.type and math.type(v) == 'integer' then return tostring(v) end
    return string.format('%.6g', v)
  elseif t == 'string' then return '"' .. json_escape(v) .. '"'
  elseif t == 'table' then
    seen = seen or {}
    if seen[v] then return '"<cycle>"' end
    seen[v] = true
    local is_arr = true
    local n = 0
    for k in pairs(v) do
      n = n + 1
      if type(k) ~= 'number' or k < 1 or k % 1 ~= 0 then is_arr = false end
    end
    local out = {}
    if is_arr then
      for i = 1, n do out[i] = encode(v[i], depth + 1, seen) end
      seen[v] = nil
      return '[' .. table.concat(out, ',') .. ']'
    else
      for k, val in pairs(v) do
        if type(k) == 'string' or type(k) == 'number' then
          out[#out + 1] = encode(tostring(k), depth + 1, seen) .. ':' .. encode(val, depth + 1, seen)
        end
      end
      seen[v] = nil
      return '{' .. table.concat(out, ',') .. '}'
    end
  else
    return '"<' .. t .. '>"'
  end
end

-- -------------------------------------------------------------------- http
local http_fn = nil
local http_fn_name = nil
do
  local genv = (type(getgenv) == 'function' and getgenv()) or {}
  local candidates = {
    { 'syn.request', syn and syn.request },
    { 'http_request', http_request },
    { 'request', request },
    { 'fluxus.request', fluxus and fluxus.request },
    { 'krnl.request', krnl and krnl.request },
    { 'http.request', http and http.request },
    { 'huge.request', huge and huge.request },
    { 'getgenv().request', genv.request },
    { 'getgenv().http_request', genv.http_request },
    { 'http_request_async', http_request_async },
  }
  for _, c in ipairs(candidates) do
    if type(c[2]) == 'function' then http_fn = c[2]; http_fn_name = c[1]; break end
  end
end

local function http_request(url, method, body)
  local req = {
    Url = url, Method = method or 'GET',
    Headers = { ['Content-Type'] = 'application/json' },
    Body = body,
  }
  if http_fn then
    local ok, res = pcall(http_fn, req)
    if ok then
      if type(res) == 'table' then return res.Body or res.body or '' end
      return type(res) == 'string' and res or ''
    end
    -- fall through to HttpService on failure
  end
  local ok2, res2 = pcall(function()
    local hs = game:GetService('HttpService')
    return hs:RequestAsync(req)
  end)
  if ok2 and type(res2) == 'table' then
    return res2.Body or ''
  end
  return nil, tostring(res2 or 'no http function in this executor')
end

local function post(path, payload)
  local url = CONFIG.base .. path
  local body, err = http_request(url, 'POST', encode(payload))
  if body ~= nil then return true end
  if type(writefile) == 'function' then pcall(writefile, 'rb_last_payload.json', encode(payload)) end
  return false, err or 'no http function in this executor'
end

-- ---------------------------------------------------------------- helpers
local function safe_get(obj, prop)
  local ok, v = pcall(function() return obj[prop] end)
  if ok and (type(v) == 'string' or type(v) == 'number' or type(v) == 'boolean') then return v end
  return nil
end

local function pos_of(obj)
  local ok, v = pcall(function()
    if obj:IsA('BasePart') then return obj.Position end
    if obj:IsA('Model') and obj.PrimaryPart then return obj.PrimaryPart.Position end
  end)
  if ok and typeof and typeof(v) == 'Vector3' then
    return { x = v.X, y = v.Y, z = v.Z }
  end
  if ok and type(v) == 'table' and v.X then return { x = v.X, y = v.Y, z = v.Z } end
  return nil
end

local function path_of(inst)
  local ok, p = pcall(function() return inst:GetFullName() end)
  return ok and p or tostring(inst)
end

local function resolve_path(path)
  if type(path) ~= 'string' or path == '' then return nil end
  local parts = string.split(path, '.')
  local cur = game
  for i, name in ipairs(parts) do
    if i == 1 then
      local ok, svc = pcall(function() return game:GetService(name) end)
      cur = (ok and svc) or cur:FindFirstChild(name)
    else
      cur = cur and cur:FindFirstChild(name)
    end
    if not cur then return nil end
  end
  return cur
end

-- ---------------------------------------------------------------- tree crawl
local function collect()
  local out = {
    ts = os.time(), instances = {}, remotes = {}, prompts = {}, ui = {},
    player = nil, counts = {},
  }
  local n = 0
  local parts = 0

  local function add(inst, depth)
    if n >= CONFIG.max_instances then return end
    local cls = inst.ClassName
    local rec = { path = path_of(inst), class = cls, name = safe_get(inst, 'Name'), depth = depth }
    if inst:IsA('BasePart') then
      if parts >= CONFIG.max_parts then
        out.instances[#out.instances + 1] = { path = rec.path, class = cls, name = rec.name, depth = depth, skipped = 'part_cap' }
        return
      end
      parts = parts + 1
      rec.pos = pos_of(inst)
      rec.anchored = safe_get(inst, 'Anchored')
      rec.transparency = safe_get(inst, 'Transparency')
    elseif inst:IsA('Model') then
      rec.pos = pos_of(inst)
    elseif inst:IsA('ProximityPrompt') then
      rec.action_text = safe_get(inst, 'ActionText')
      rec.object_text = safe_get(inst, 'ObjectText')
      rec.hold_duration = safe_get(inst, 'HoldDuration')
      rec.max_distance = safe_get(inst, 'MaxActivationDistance')
      rec.enabled = safe_get(inst, 'Enabled')
      rec.pos = pos_of(inst.Parent)
      out.prompts[#out.prompts + 1] = rec
    elseif inst:IsA('ClickDetector') then
      rec.max_distance = safe_get(inst, 'MaxActivationDistance')
      rec.pos = pos_of(inst.Parent)
      out.prompts[#out.prompts + 1] = rec
    elseif inst:IsA('RemoteEvent') or inst:IsA('RemoteFunction') or inst:IsA('BindableEvent') or inst:IsA('BindableFunction') then
      out.remotes[#out.remotes + 1] = { path = rec.path, class = cls, name = rec.name }
    elseif inst:IsA('TextButton') or inst:IsA('ImageButton') or inst:IsA('TextLabel') or inst:IsA('ImageLabel') then
      rec.text = safe_get(inst, 'Text')
      rec.visible = safe_get(inst, 'Visible')
      rec.pos = pos_of(inst)
      out.ui[#out.ui + 1] = rec
    elseif inst:IsA('Humanoid') then
      rec.health = safe_get(inst, 'Health')
      rec.max_health = safe_get(inst, 'MaxHealth')
    elseif inst:IsA('Tool') then
      rec.tool = true
    end
    out.instances[#out.instances + 1] = rec
    n = n + 1
    if depth >= CONFIG.max_depth then return end
    local ok, kids = pcall(function() return inst:GetChildren() end)
    if ok then
      for _, k in ipairs(kids) do add(k, depth + 1) end
    end
  end

  local svc_names = {
    'Workspace', 'Players', 'ReplicatedStorage', 'ReplicatedFirst', 'Lighting',
    'StarterGui', 'StarterPack', 'StarterPlayer', 'Teams', 'SoundService', 'Chat',
  }
  for _, name in ipairs(svc_names) do
    local ok, svc = pcall(function() return game:GetService(name) end)
    if ok and svc then add(svc, 0) end
  end

  local ok, players = pcall(function() return game:GetService('Players') end)
  if ok and players then
    local okp, lp = pcall(function() return players.LocalPlayer end)
    if okp and lp then
      local rec = {
        name = safe_get(lp, 'Name'),
        display_name = safe_get(lp, 'DisplayName'),
        user_id = safe_get(lp, 'UserId'),
      }
      local okt, team = pcall(function() return lp.Team and lp.Team.Name end)
      if okt then rec.team = team end
      local okc, char = pcall(function() return lp.Character end)
      if okc and char then
        rec.character = path_of(char)
        local hok, hrp = pcall(function() return char:FindFirstChild('HumanoidRootPart') end)
        if hok and hrp then rec.pos = pos_of(hrp) end
        local hh, hum = pcall(function() return char:FindFirstChildOfClass('Humanoid') end)
        if hh and hum then
          rec.health = safe_get(hum, 'Health')
          rec.max_health = safe_get(hum, 'MaxHealth')
        end
      end
      out.player = rec
      local okpg, pg = pcall(function() return lp:FindFirstChild('PlayerGui') end)
      if okpg and pg then add(pg, 0) end
    end
  end

  out.counts = { instances = n, parts = parts, prompts = #out.prompts, remotes = #out.remotes, ui = #out.ui }
  stats.instances, stats.prompts, stats.remotes, stats.ui = n, #out.prompts, #out.remotes, #out.ui
  stats.last_dump = os.time()
  return out
end

local function dump()
  local d = collect()
  local ok, err = post('/ingest', d)
  if ok then
    log(("dump sent: %d inst, %d prompts, %d remotes, %d ui"):format(
      d.counts.instances, d.counts.prompts, d.counts.remotes, d.counts.ui))
    notify(("dump sent: %d inst"):format(d.counts.instances))
  else
    log("dump post failed: " .. tostring(err))
    notify("dump failed: " .. tostring(err))
  end
  return d
end

-- ---------------------------------------------------------------- remote spy
local spy_queue = {}
local spy_installed = false
local spy_old_namecall = nil
local spy_enabled = CONFIG.spy

local function install_spy()
  if spy_installed or not hookmetamethod then return end
  spy_installed = true
  local ok = pcall(function()
    spy_old_namecall = hookmetamethod(game, '__namecall', function(self, ...)
      if spy_enabled then
        local method = getnamecallmethod()
        if method == 'FireServer' or method == 'InvokeServer' then
          local args = table.pack(...)
          local list = {}
          for i = 1, args.n do list[i] = args[i] end
          spy_queue[#spy_queue + 1] = {
            ts = os.time(), kind = 'remote', method = method,
            path = path_of(self), class = self.ClassName, args = list,
          }
          stats.events = stats.events + 1
        elseif method == 'Fire' and self:IsA('ProximityPrompt') then
          spy_queue[#spy_queue + 1] = { ts = os.time(), kind = 'prompt', path = path_of(self) }
          stats.events = stats.events + 1
        end
      end
      return spy_old_namecall(self, ...)
    end)
  end)
  if not ok then spy_installed = false end
end

local function flush_events()
  if #spy_queue == 0 then return end
  local batch = spy_queue
  spy_queue = {}
  post('/events', { ts = os.time(), events = batch })
end

-- ---------------------------------------------------------------- commands
local load_ui
local last_command_id = nil
local function command_result(id, ok, result)
  post('/result', { id = id, ok = ok, result = tostring(result or ''):sub(1, 20000), ts = os.time() })
end

local function execute_command(cmd)
  local kind = cmd.kind
  if kind == 'dump' then
    dump()
    command_result(cmd.id, true, 'dump sent')
  elseif kind == 'fire' or kind == 'invoke' then
    local inst = resolve_path(cmd.path)
    if not inst then
      command_result(cmd.id, false, 'instance not found: ' .. tostring(cmd.path))
      return
    end
    local method = cmd.method
    if not method then
      method = (kind == 'invoke') and 'InvokeServer' or 'FireServer'
    end
    if type(inst[method]) ~= 'function' then
      command_result(cmd.id, false, 'method not callable: ' .. tostring(method))
      return
    end
    local args = cmd.args or {}
    local ok, res = pcall(function() return inst[method](inst, table.unpack(args)) end)
    command_result(cmd.id, ok, ok and ('ok: ' .. encode(res)) or ('error: ' .. tostring(res)))
    log(("cmd #%d %s %s -> %s"):format(cmd.id, method, tostring(cmd.path), ok and 'ok' or 'error'))
  elseif kind == 'exec' then
    local fn, lerr = loadstring(cmd.code or '')
    if not fn then
      command_result(cmd.id, false, 'loadstring failed: ' .. tostring(lerr))
      return
    end
    local ok, res = pcall(fn)
    command_result(cmd.id, ok, ok and encode(res) or tostring(res))
    log(("cmd #%d exec -> %s"):format(cmd.id, ok and 'ok' or 'error'))
  elseif kind == 'set' then
    for k, v in pairs(cmd.config or {}) do CONFIG[k] = v end
    command_result(cmd.id, true, 'config updated')
  elseif kind == 'ui' then
    if cmd.place and tostring(cmd.place) ~= tostring(game.PlaceId) then
      command_result(cmd.id, true, 'skipped ui for place ' .. tostring(cmd.place) .. ' (this game is ' .. tostring(game.PlaceId) .. ')')
      return
    end
    _G.RB_FEATURES = cmd.features or {}
    CONFIG.ui = true
    local ok, err = true, nil
    if type(_G.RB_UI_REBUILD) ~= 'function' and load_ui then load_ui() end
    if type(_G.RB_UI_REBUILD) == 'function' then
      ok, err = pcall(_G.RB_UI_REBUILD)
    end
    command_result(cmd.id, ok, ok and ('features: ' .. tostring(#_G.RB_FEATURES)) or tostring(err))
    log(("cmd #%d ui features=%d"):format(cmd.id, #_G.RB_FEATURES))
  else
    command_result(cmd.id, false, 'unknown command kind: ' .. tostring(kind))
  end
end

local function poll_commands()
  if not CONFIG.commands then return end
  if last_command_id == nil then
    local pbody = http_request(CONFIG.base .. '/commands?peek=1', 'GET')
    if type(pbody) == 'string' and pbody ~= '' then
      local pchunk = loadstring(pbody)
      local pok, pdata = pcall(pchunk or function() return nil end)
      if pok and type(pdata) == 'table' then last_command_id = tonumber(pdata.last) or 0 end
    end
    return
  end
  local body = http_request(CONFIG.base .. '/commands?since=' .. tostring(last_command_id), 'GET')
  if type(body) ~= 'string' or body == '' then return end
  local chunk = loadstring(body)
  local ok, data = pcall(chunk or function() return nil end)
  if not ok or type(data) ~= 'table' then return end
  last_command_id = tonumber(data.last) or last_command_id
  for _, cmd in ipairs(data.commands or {}) do
    pcall(execute_command, cmd)
  end
end

-- ---------------------------------------------------------------- UI file
load_ui = function()
  if not CONFIG.ui then return end
  local src
  if _G.RB_UI_SOURCE then src = _G.RB_UI_SOURCE
  else
    local base = CONFIG.ui_url or (REPO .. "view.lua")
    local ok, res = pcall(function() return game:HttpGet(base, true) end)
    if ok then src = res end
  end
  if type(src) == 'string' and #src > 0 and loadstring then
    local ok, err = pcall(function() loadstring(src)() end)
    if not ok then
      log("ui error: " .. tostring(err))
      notify("ui error: " .. tostring(err))
    end
  else
    notify("ui load failed (no source)")
  end
end

-- ---------------------------------------------------------------- public API
_G.RB = {
  config = CONFIG,
  logs = logs,
  stats = stats,
  log = log,
  dump = dump,
  spy_start = function()
    spy_enabled = true; CONFIG.spy = true; install_spy()
  end,
  spy_stop = function()
    spy_enabled = false; CONFIG.spy = false
  end,
  spy_state = function() return spy_enabled end,
  flush = flush_events,
  execute = execute_command,
  poll = poll_commands,
}
_G.RB_DUMP = dump
_G.RB_FLUSH = flush_events
_G.RB_UI_DESTROY = _G.RB_UI_DESTROY

install_spy()
log("http backend: " .. tostring(http_fn_name or "HttpService:RequestAsync fallback"))
dump()

task.defer(function()
  while alive do
    task.wait(CONFIG.flush_every)
    pcall(flush_events)
  end
end)

task.defer(function()
  while alive do
    task.wait(CONFIG.command_poll)
    pcall(poll_commands)
    if CONFIG.dump_every and CONFIG.dump_every > 0 and (os.time() - stats.last_dump) >= CONFIG.dump_every then
      pcall(dump)
    end
  end
end)

local function applyFeatLua(body)
  if type(body) ~= 'string' or body == '' then return false end
  local luchunk = loadstring(body)
  local luok, ludata = pcall(luchunk or function() return nil end)
  if luok and type(ludata) == 'table' and type(ludata.features) == 'table' then
    _G.RB_FEATURES = ludata.features
    CONFIG.ui = true
    return true
  end
  return false
end
local PLACE = tostring(game.PlaceId)
_G.RB_GAME_PLACE = PLACE
local oklu, lubody = pcall(function() return http_request(CONFIG.base .. '/latest_ui?place=' .. PLACE, 'GET') end)
local gotFeat = false
if oklu and type(lubody) == 'string' and #lubody > 0 then gotFeat = applyFeatLua(lubody) end
if not gotFeat then
  local fok, fbody = pcall(function() return game:HttpGet(REPO .. 'games/' .. PLACE .. '.lua', true) end)
  if fok and type(fbody) == 'string' and #fbody > 0 then gotFeat = applyFeatLua(fbody) end
end
if not gotFeat then
  local fok, fbody = pcall(function() return game:HttpGet(REPO .. 'features.lua', true) end)
  if fok then gotFeat = applyFeatLua(fbody) end
end
load_ui()
pcall(function()
  local UIS = game:GetService("UserInputService")
  f7_conn = UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.F7 then
      pcall(dump)
    end
  end)
end)

local function unload()
  alive = false
  spy_enabled = false
  CONFIG.commands = false
  CONFIG.spy = false
  CONFIG.dump_every = 0
  if f7_conn then pcall(function() f7_conn:Disconnect() end) f7_conn = nil end
  if spy_installed and spy_old_namecall then pcall(function() hookmetamethod(game, '__namecall', spy_old_namecall) end) end
  local keys = {}
  for k, v in pairs(_G) do
    if type(k) == 'string' and (k:sub(1, 5) == 'RB_T_' or k:sub(1, 5) == 'RB_C_') then
      keys[#keys + 1] = { k, v }
    end
  end
  for _, kv in ipairs(keys) do
    local k, v = kv[1], kv[2]
    if k:sub(1, 5) == 'RB_T_' then pcall(task.cancel, v)
    else pcall(function() if v and v.Disconnect then v:Disconnect() end end) end
    _G[k] = nil
  end
  if type(_G.RB_UI_DESTROY) == 'function' then pcall(_G.RB_UI_DESTROY) end
  local names = { DragonPanel = true, PremiumSettings = true, Dragonforge = true, AstraDragonforge = true, AstraForge = true }
  local function clean(root)
    if not root then return end
    for _, ch in ipairs(root:GetChildren()) do
      local n = ch.Name
      if type(n) == 'string' and (names[n] or n:sub(1, 3) == 'RB_') then pcall(function() ch:Destroy() end) end
    end
  end
  pcall(function() if gethui then clean(gethui()) end end)
  pcall(function() clean(game:GetService('CoreGui')) end)
  pcall(function() local lp = game:GetService('Players').LocalPlayer; clean(lp and lp:FindFirstChild('PlayerGui')) end)
  local gkeys = {}
  for k in pairs(_G) do
    if type(k) == 'string' and (k:sub(1, 3) == 'RB_' or k == 'PANEL' or k == 'CarryPill') then gkeys[#gkeys + 1] = k end
  end
  for _, k in ipairs(gkeys) do _G[k] = nil end
  pcall(function() print('[astra] unloaded') end)
end
_G.RB_UNLOAD = unload
if _G.RB then _G.RB.unload = unload end
log("bridge ready")
