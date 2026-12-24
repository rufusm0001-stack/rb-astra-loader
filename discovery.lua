-- rb_script/discovery.lua — executor-side game dumper + remote spy -> local webhook.
-- Run this in a Roblox executor inside the game. It POSTs a JSON dump and a live
-- stream of RemoteEvent/RemoteFunction calls to the local MCP server
-- (mcp_server.py, default http://127.0.0.1:8765).

local CONFIG = {
  endpoint = _G.RB_ENDPOINT or "http://127.0.0.1:8765/ingest",
  events_endpoint = _G.RB_EVENTS_ENDPOINT or "http://127.0.0.1:8765/events",
  max_depth = 5,
  max_instances = 6000,
  max_parts = 1500,
  spy = true,
  flush_every = 2.0,
  redump_on_demand = true,
}

local http_post = nil
do
  local candidates = {
    (syn and syn.request),
    (http_request),
    (request),
    (fluxus and fluxus.request),
    (krnl and krnl.request),
    (http and http.request),
    (huge and huge.request),
  }
  for _, fn in ipairs(candidates) do
    if type(fn) == "function" then http_post = fn break end
  end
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

local function post(url, payload)
  local body = encode(payload)
  if http_post then
    local ok, res = pcall(http_post, {
      Url = url, Method = 'POST',
      Headers = { ['Content-Type'] = 'application/json' },
      Body = body,
    })
    if ok then return true, res end
    return false, tostring(res)
  end
  if type(writefile) == 'function' then
    pcall(writefile, 'rb_last_payload.json', body)
  end
  return false, 'no http function in this executor'
end

-- ------------------------------------------------------------------ helpers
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

-- --------------------------------------------------------------- tree crawl
local function collect()
  local out = {
    ts = os.time(),
    instances = {},
    remotes = {},
    prompts = {},
    ui = {},
    player = nil,
    counts = {},
  }
  local n = 0
  local parts = 0

  local function add(inst, depth)
    if n >= CONFIG.max_instances then return false end
    local cls = inst.ClassName
    local rec = {
      path = path_of(inst),
      class = cls,
      name = safe_get(inst, 'Name'),
      depth = depth,
    }
    if inst:IsA('BasePart') then
      if parts >= CONFIG.max_parts then return true end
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
    if depth >= CONFIG.max_depth then return true end
    local ok, kids = pcall(function() return inst:GetChildren() end)
    if ok then
      for _, k in ipairs(kids) do add(k, depth + 1) end
    end
    return true
  end

  local svc_names = {
    'Workspace', 'Players', 'ReplicatedStorage', 'ReplicatedFirst', 'Lighting',
    'StarterGui', 'StarterPack', 'StarterPlayer', 'Teams', 'SoundService', 'Chat',
  }
  for _, name in ipairs(svc_names) do
    local ok, svc = pcall(function() return game:GetService(name) end)
    if ok and svc then
      add(svc, 0)
    end
  end

  local ok, players = pcall(function() return game:GetService('Players') end)
  if ok and players then
    local okp, lp = pcall(function() return players.LocalPlayer end)
    if okp and lp then
      local rec = {
        name = safe_get(lp, 'Name'),
        display_name = safe_get(lp, 'DisplayName'),
        user_id = safe_get(lp, 'UserId'),
        team = nil,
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
  return out
end

-- ---------------------------------------------------------------- remote spy
local spy_queue = {}
local spy_running = false
local spy_conns = {}

local function push_event(ev)
  spy_queue[#spy_queue + 1] = ev
end

local function start_spy()
  if spy_running then return end
  spy_running = true
  local ok, err = pcall(function()
    local oldNamecall
    oldNamecall = hookmetamethod(game, '__namecall', function(self, ...)
      local method = getnamecallmethod()
      if method == 'FireServer' or method == 'InvokeServer' then
        local args = table.pack(...)
        local ok2, serialized = pcall(function()
          local list = {}
          for i = 1, args.n do list[i] = args[i] end
          return list
        end)
        push_event({
          ts = os.time(),
          kind = 'remote',
          method = method,
          path = path_of(self),
          class = self.ClassName,
          args = ok2 and serialized or {},
        })
      elseif method == 'Fire' and self:IsA('ProximityPrompt') then
        push_event({ ts = os.time(), kind = 'prompt', path = path_of(self), args = {} })
      end
      return oldNamecall(self, ...)
    end)
    spy_conns[#spy_conns + 1] = oldNamecall
  end)
  if not ok then spy_running = false end
end

local function flush_events()
  if #spy_queue == 0 then return end
  local batch = spy_queue
  spy_queue = {}
  post(CONFIG.events_endpoint, { ts = os.time(), events = batch })
end

local function loop()
  if CONFIG.spy then pcall(start_spy) end
  pcall(function() post(CONFIG.endpoint, collect()) end)
  local ok, task_mod = pcall(function() return task end)
  if ok and task_mod and task_mod.spawn then
    task_mod.spawn(function()
      while true do
        task_mod.wait(CONFIG.flush_every)
        pcall(flush_events)
      end
    end)
  end
end

-- Public API for the console
_G.RB_DUMP = function()
  local d = collect()
  post(CONFIG.endpoint, d)
  return d
end
_G.RB_SPY_START = start_spy
_G.RB_FLUSH = flush_events

if task and task.spawn then
  task.spawn(loop)
else
  spawn(loop)
end

return { dump = _G.RB_DUMP, spy_start = start_spy }
