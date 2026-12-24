-- ui.lua — Astra Dragonforge: medieval red/black UI for the executor bridge.
-- Sliders, toggles, animated background, rising embers and a floating dragon sigil.

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local RB = _G.RB or {}
local CONFIG = RB.config or _G.RB_CONFIG or {}

if type(_G.RB_UI_DESTROY) == "function" then
  pcall(_G.RB_UI_DESTROY)
end

local parent
pcall(function() if gethui then parent = gethui() end end)
if not parent then pcall(function() parent = game:GetService("CoreGui") end) end
if not parent then
  local lp = game:GetService("Players").LocalPlayer
  parent = lp and (lp:FindFirstChild("PlayerGui") or lp:WaitForChild("PlayerGui", 5))
end

local C = {
  bg = Color3.fromRGB(8, 5, 6),
  panel = Color3.fromRGB(17, 9, 10),
  panel2 = Color3.fromRGB(30, 13, 14),
  red = Color3.fromRGB(150, 20, 18),
  redBright = Color3.fromRGB(255, 46, 30),
  ember = Color3.fromRGB(255, 122, 24),
  gold = Color3.fromRGB(212, 160, 23),
  text = Color3.fromRGB(243, 230, 216),
  muted = Color3.fromRGB(158, 125, 112),
}

local FONT_TITLE = Enum.Font.Fantasy
local FONT_BODY = Enum.Font.Garamond
local FONT_MONO = Enum.Font.Code

local function new(cls, props, parentObj)
  local o = Instance.new(cls)
  local p = parentObj
  for k, v in pairs(props or {}) do
    if k == "Parent" then p = v else o[k] = v end
  end
  if p then o.Parent = p end
  return o
end

local function tween(obj, props, secs, style, dir)
  local info = TweenInfo.new(secs or 0.25, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
  local t = TweenService:Create(obj, info, props)
  t:Play()
  return t
end

local gui = new("ScreenGui", {
  Name = "AstraDragonforge",
  IgnoreGuiInset = true,
  ResetOnSpawn = false,
  DisplayOrder = 999,
  ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
  Parent = parent,
})

local connections = {}
local alive = true

local function track(conn)
  connections[#connections + 1] = conn
  return conn
end

-- ============================================================ animated bg
local bg = new("Frame", {
  Size = UDim2.fromScale(1, 1),
  BackgroundColor3 = Color3.fromRGB(4, 2, 3),
  BackgroundTransparency = 0.15,
  BorderSizePixel = 0,
  ZIndex = 1,
  Parent = gui,
})
bg.Visible = false -- never cover the game screen with a fullscreen backdrop

local vignette = new("ImageLabel", {
  Size = UDim2.fromScale(1, 1),
  BackgroundTransparency = 1,
  Image = "rbxassetid://8992230677", -- soft radial vignette (falls back to empty if unavailable)
  ImageColor3 = Color3.fromRGB(0, 0, 0),
  ImageTransparency = 0.35,
  ZIndex = 2,
  Parent = bg,
})

local bands = {}
local BAND_COUNT = 9
for i = 1, BAND_COUNT do
  local b = new("Frame", {
    Size = UDim2.new(0.38, 0, 2.4, 0),
    Position = UDim2.new(-0.4 + (i / BAND_COUNT) * 1.6, 0, -0.6, 0),
    Rotation = 22,
    BackgroundColor3 = (i % 2 == 0) and C.red or C.ember,
    BackgroundTransparency = 0.93 + math.random() * 0.04,
    BorderSizePixel = 0,
    ZIndex = 1,
    Parent = bg,
  })
  local g = new("UIGradient", {
    Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 0, 0)),
      ColorSequenceKeypoint.new(0.5, C.redBright),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 0, 0)),
    }),
    Transparency = NumberSequence.new({
      NumberSequenceKeypoint.new(0, 1),
      NumberSequenceKeypoint.new(0.5, 0),
      NumberSequenceKeypoint.new(1, 1),
    }),
    Parent = b,
  })
  bands[#bands + 1] = { frame = b, grad = g, base = b.Position.X.Scale, phase = i * 0.9, speed = 0.04 + math.random() * 0.05 }
end

-- embers
local embers = {}
local EMBER_COUNT = 34
for i = 1, EMBER_COUNT do
  local size = 3 + math.random() * 5
  local e = new("Frame", {
    Size = UDim2.fromOffset(size, size),
    BackgroundColor3 = (i % 3 == 0) and C.gold or C.ember,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Rotation = 45,
    ZIndex = 2,
    Parent = bg,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, e)
  embers[#embers + 1] = {
    frame = e,
    x = math.random(),
    y = math.random() * 1.2,
    speed = 0.03 + math.random() * 0.09,
    drift = 0.006 + math.random() * 0.02,
    phase = math.random() * math.pi * 2,
    size = size,
  }
end

-- ================================================================ window
local W, H = 560, 640
local win = new("Frame", {
  Size = UDim2.fromOffset(W, H),
  Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2),
  BackgroundColor3 = C.panel,
  BorderSizePixel = 0,
  ClipsDescendants = true,
  ZIndex = 5,
  Parent = gui,
})
new("UICorner", { CornerRadius = UDim.new(0, 12) }, win)
local stroke = new("UIStroke", { Color = C.red, Thickness = 1.6, Transparency = 0.15 }, win)
new("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 10, 11)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 4, 5)),
  }),
  Rotation = 90,
}, win)

-- header
local HEADER_H = 78
local header = new("Frame", {
  Size = UDim2.new(1, 0, 0, HEADER_H),
  BackgroundColor3 = Color3.fromRGB(30, 8, 8),
  BorderSizePixel = 0,
  ZIndex = 6,
  Parent = win,
})
new("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(118, 14, 12)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(42, 8, 8)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 4, 5)),
  }),
  Rotation = 0,
}, header)
new("Frame", {
  Size = UDim2.new(1, 0, 0, 2),
  Position = UDim2.new(0, 0, 1, -2),
  BackgroundColor3 = C.gold,
  BackgroundTransparency = 0.35,
  BorderSizePixel = 0,
  ZIndex = 7,
  Parent = header,
})

local dragon = new("TextLabel", {
  Text = "🐉",
  Font = FONT_TITLE,
  TextSize = 52,
  TextColor3 = C.redBright,
  BackgroundTransparency = 1,
  Size = UDim2.fromOffset(72, 72),
  Position = UDim2.new(0, 12, 0, 6),
  Rotation = -8,
  ZIndex = 8,
  Parent = header,
})
new("UIStroke", { Color = Color3.fromRGB(35, 0, 0), Thickness = 2, Transparency = 0.2 }, dragon)
new("UIGradient", {
  Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 190, 70)),
    ColorSequenceKeypoint.new(0.5, C.redBright),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 0, 0)),
  }),
  Rotation = 90,
}, dragon)

local title = new("TextLabel", {
  Text = "ASTRA · DRAGONFORGE",
  Font = FONT_TITLE,
  TextSize = 24,
  TextColor3 = C.text,
  TextXAlignment = Enum.TextXAlignment.Left,
  BackgroundTransparency = 1,
  Size = UDim2.new(1, -180, 0, 30),
  Position = UDim2.new(0, 88, 0, 14),
  ZIndex = 8,
  Parent = header,
})
new("UIStroke", { Color = Color3.fromRGB(10, 0, 0), Thickness = 1.5, Transparency = 0.2 }, title)

new("TextLabel", {
  Text = "discovery bridge  ·  fire remotes  ·  read the game",
  Font = FONT_BODY,
  TextSize = 15,
  TextColor3 = C.gold,
  TextTransparency = 0.15,
  TextXAlignment = Enum.TextXAlignment.Left,
  BackgroundTransparency = 1,
  Size = UDim2.new(1, -180, 0, 20),
  Position = UDim2.new(0, 88, 0, 46),
  ZIndex = 8,
  Parent = header,
})

local minimizeBtn = new("TextButton", {
  Text = "—",
  Font = FONT_BODY,
  TextSize = 22,
  TextColor3 = C.text,
  BackgroundColor3 = Color3.fromRGB(30, 10, 10),
  BackgroundTransparency = 0.3,
  AutoButtonColor = false,
  Size = UDim2.fromOffset(30, 26),
  Position = UDim2.new(1, -72, 0, 12),
  ZIndex = 9,
  Parent = header,
})
new("UICorner", { CornerRadius = UDim.new(0, 6) }, minimizeBtn)

local closeBtn = new("TextButton", {
  Text = "✕",
  Font = FONT_BODY,
  TextSize = 20,
  TextColor3 = C.text,
  BackgroundColor3 = Color3.fromRGB(90, 12, 12),
  BackgroundTransparency = 0.2,
  AutoButtonColor = false,
  Size = UDim2.fromOffset(30, 26),
  Position = UDim2.new(1, -38, 0, 12),
  ZIndex = 9,
  Parent = header,
})
new("UICorner", { CornerRadius = UDim.new(0, 6) }, closeBtn)

-- drag
do
  local dragging, dragStart, startPos = false, nil, nil
  track(header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = true
      dragStart = input.Position
      startPos = win.Position
    end
  end))
  track(UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
      local d = input.Position - dragStart
      win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
  end))
  track(UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = false
    end
  end))
end

-- body
local body = new("ScrollingFrame", {
  Size = UDim2.new(1, 0, 1, -HEADER_H),
  Position = UDim2.new(0, 0, 0, HEADER_H),
  BackgroundTransparency = 1,
  BorderSizePixel = 0,
  ScrollBarThickness = 4,
  ScrollBarImageColor3 = C.red,
  CanvasSize = UDim2.new(0, 0, 0, 760),
  ZIndex = 6,
  Parent = win,
})

local status = new("TextLabel", {
  Text = "connecting...",
  Font = FONT_MONO,
  TextSize = 13,
  TextColor3 = C.muted,
  TextXAlignment = Enum.TextXAlignment.Left,
  BackgroundTransparency = 1,
  Size = UDim2.new(1, -32, 0, 18),
  Position = UDim2.new(0, 16, 0, 10),
  ZIndex = 7,
  Parent = body,
})

local divider1 = new("Frame", {
  Size = UDim2.new(1, -32, 0, 1),
  Position = UDim2.new(0, 16, 0, 32),
  BackgroundColor3 = C.red,
  BackgroundTransparency = 0.55,
  BorderSizePixel = 0,
  ZIndex = 7,
  Parent = body,
})

-- section header helper
local function sectionLabel(text, y)
  local l = new("TextLabel", {
    Text = text,
    Font = FONT_TITLE,
    TextSize = 15,
    TextColor3 = C.redBright,
    TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -32, 0, 20),
    Position = UDim2.new(0, 16, 0, y),
    ZIndex = 7,
    Parent = body,
  })
  return l
end

-- toggle widget
local function makeToggle(y, label, get, set)
  local row = new("Frame", {
    Size = UDim2.new(1, -32, 0, 36),
    Position = UDim2.new(0, 16, 0, y),
    BackgroundTransparency = 1,
    ZIndex = 7,
    Parent = body,
  })
  new("TextLabel", {
    Text = label,
    Font = FONT_BODY,
    TextSize = 17,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -70, 1, 0),
    ZIndex = 7,
    Parent = row,
  })
  local pill = new("Frame", {
    Size = UDim2.fromOffset(52, 26),
    Position = UDim2.new(1, -52, 0.5, -13),
    BackgroundColor3 = Color3.fromRGB(40, 22, 22),
    BorderSizePixel = 0,
    ZIndex = 8,
    Parent = row,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, pill)
  local pstroke = new("UIStroke", { Color = C.red, Thickness = 1, Transparency = 0.5 }, pill)
  local knob = new("Frame", {
    Size = UDim2.fromOffset(20, 20),
    Position = UDim2.new(0, 3, 0.5, -10),
    BackgroundColor3 = C.muted,
    BorderSizePixel = 0,
    ZIndex = 9,
    Parent = pill,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

  local on = get and get() and true or false
  local function apply(animate)
    local props = {
      Position = on and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10),
    }
    local kprops = { BackgroundColor3 = on and C.ember or C.muted }
    local pprops = { BackgroundColor3 = on and C.red or Color3.fromRGB(40, 22, 22) }
    local sprops = { Transparency = on and 0.05 or 0.5 }
    if animate then
      tween(knob, props, 0.18)
      tween(knob, kprops, 0.18)
      tween(pill, pprops, 0.18)
      tween(pstroke, sprops, 0.18)
    else
      knob.Position = props.Position; knob.BackgroundColor3 = kprops.BackgroundColor3
      pill.BackgroundColor3 = pprops.BackgroundColor3; pstroke.Transparency = sprops.Transparency
    end
  end
  apply(false)

  local btn = new("TextButton", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "",
    ZIndex = 10,
    Parent = row,
  })
  btn.MouseButton1Click:Connect(function()
    on = not on
    apply(true)
    if set then pcall(set, on) end
  end)
  row.MouseEnter:Connect(function() tween(pill, { BackgroundTransparency = 0.0 }, 0.12) end)
  row.MouseLeave:Connect(function() tween(pill, { BackgroundTransparency = 0.0 }, 0.12) end)
  return row
end

-- slider widget
local function makeSlider(y, label, min, max, step, get, set, fmt)
  local row = new("Frame", {
    Size = UDim2.new(1, -32, 0, 46),
    Position = UDim2.new(0, 16, 0, y),
    BackgroundTransparency = 1,
    ZIndex = 7,
    Parent = body,
  })
  new("TextLabel", {
    Text = label,
    Font = FONT_BODY,
    TextSize = 16,
    TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left,
    BackgroundTransparency = 1,
    Size = UDim2.new(0.7, 0, 0, 20),
    ZIndex = 7,
    Parent = row,
  })
  local valLabel = new("TextLabel", {
    Text = "",
    Font = FONT_MONO,
    TextSize = 14,
    TextColor3 = C.gold,
    TextXAlignment = Enum.TextXAlignment.Right,
    BackgroundTransparency = 1,
    Size = UDim2.new(0.3, 0, 0, 20),
    Position = UDim2.new(0.7, 0, 0, 0),
    ZIndex = 7,
    Parent = row,
  })
  local track_ = new("Frame", {
    Size = UDim2.new(1, 0, 0, 10),
    Position = UDim2.new(0, 0, 0, 28),
    BackgroundColor3 = Color3.fromRGB(40, 22, 22),
    BorderSizePixel = 0,
    ZIndex = 7,
    Parent = row,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, track_)
  new("UIStroke", { Color = C.red, Thickness = 1, Transparency = 0.6 }, track_)
  local fill = new("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = C.red,
    BorderSizePixel = 0,
    ZIndex = 8,
    Parent = track_,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
  new("UIGradient", {
    Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, C.red),
      ColorSequenceKeypoint.new(1, C.ember),
    }),
    Parent = fill,
  })
  local knob = new("Frame", {
    Size = UDim2.fromOffset(16, 16),
    Position = UDim2.new(0, -8, 0.5, -8),
    BackgroundColor3 = C.text,
    BorderSizePixel = 0,
    ZIndex = 9,
    Parent = track_,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
  new("UIStroke", { Color = C.red, Thickness = 1.5 }, knob)

  local value = tonumber(get and get() or min) or min
  local dragging = false

  local function apply(v, fire)
    v = math.clamp(v, min, max)
    if step and step > 0 then v = min + math.floor((v - min) / step + 0.5) * step end
    v = math.clamp(v, min, max)
    value = v
    local frac = (max > min) and ((v - min) / (max - min)) or 0
    fill.Size = UDim2.new(frac, 0, 1, 0)
    knob.Position = UDim2.new(frac, -8, 0.5, -8)
    valLabel.Text = fmt and fmt(v) or tostring(v)
    if fire and set then pcall(set, v) end
  end
  apply(value, false)

  local function fromX(mouseX)
    local x = (mouseX - track_.AbsolutePosition.X) / math.max(1, track_.AbsoluteSize.X)
    apply(min + x * (max - min), true)
  end

  local hit = new("TextButton", {
    Size = UDim2.new(1, 0, 0, 26),
    Position = UDim2.new(0, 0, 0, 20),
    BackgroundTransparency = 1,
    Text = "",
    ZIndex = 10,
    Parent = row,
  })
  hit.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = true
      fromX(input.Position.X)
    end
  end)
  track(UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
      fromX(input.Position.X)
    end
  end))
  track(UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
      dragging = false
    end
  end))
  return row
end

-- button widget
local function makeButton(x, y, w, h, text, onClick, accent)
  local b = new("TextButton", {
    Text = text,
    Font = FONT_TITLE,
    TextSize = 15,
    TextColor3 = C.text,
    BackgroundColor3 = accent and C.red or Color3.fromRGB(42, 14, 14),
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Size = UDim2.fromOffset(w, h),
    Position = UDim2.fromOffset(x, y),
    ZIndex = 8,
    Parent = body,
  })
  new("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
  local bs = new("UIStroke", { Color = C.red, Thickness = 1.2, Transparency = 0.3 }, b)
  new("UIGradient", {
    Color = ColorSequence.new({
      ColorSequenceKeypoint.new(0, accent and Color3.fromRGB(170, 26, 20) or Color3.fromRGB(52, 16, 16)),
      ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 8, 9)),
    }),
    Rotation = 90,
  }, b)
  b.MouseEnter:Connect(function()
    tween(b, { BackgroundColor3 = Color3.fromRGB(140, 22, 18) }, 0.12)
    tween(bs, { Transparency = 0.0 }, 0.12)
  end)
  b.MouseLeave:Connect(function()
    tween(b, { BackgroundColor3 = accent and C.red or Color3.fromRGB(42, 14, 14) }, 0.12)
    tween(bs, { Transparency = 0.3 }, 0.12)
  end)
  b.MouseButton1Click:Connect(function()
    if onClick then pcall(onClick) end
  end)
  return b
end

-- ================================================================ controls
local y = 42
sectionLabel("BRIDGE", y); y = y + 22
makeToggle(y, "Remote spy  (hook FireServer / InvokeServer)", function()
  return (RB.spy_state and RB.spy_state()) or CONFIG.spy
end, function(on)
  if on then if RB.spy_start then RB.spy_start() end else if RB.spy_stop then RB.spy_stop() end end
end)
y = y + 40

makeToggle(y, "Command bridge  (Astra can queue commands)", function()
  return CONFIG.commands ~= false
end, function(on) CONFIG.commands = on end)
y = y + 46

sectionLabel("DUMP", y); y = y + 22
makeSlider(y, "Auto-dump interval (s)", 0, 120, 1, function() return CONFIG.dump_every or 0 end,
  function(v) CONFIG.dump_every = v end, function(v) return (v <= 0) and "off" or (tostring(v) .. "s") end)
y = y + 48
makeSlider(y, "Max depth", 1, 8, 1, function() return CONFIG.max_depth or 5 end,
  function(v) CONFIG.max_depth = v end)
y = y + 48
makeSlider(y, "Max instances", 500, 20000, 500, function() return CONFIG.max_instances or 6000 end,
  function(v) CONFIG.max_instances = math.floor(v) end, function(v) return tostring(math.floor(v)) end)
y = y + 48
makeSlider(y, "Part cap", 0, 4000, 100, function() return CONFIG.max_parts or 1500 end,
  function(v) CONFIG.max_parts = math.floor(v) end, function(v) return tostring(math.floor(v)) end)
y = y + 54

makeButton(16, y, 160, 34, "⚔  DUMP NOW", function()
  if RB.dump then RB.dump() end
end, true)
makeButton(190, y, 160, 34, "✦  FLUSH SPY", function()
  if RB.flush then RB.flush() end
end)
makeButton(364, y, 160, 34, "↻  CLEAR LOG", function()
  local l = RB.logs
  if type(l) == "table" then for i = #l, 1, -1 do l[i] = nil end end
end)
y = y + 46

sectionLabel("EVENTS", y); y = y + 20
local logBox = new("ScrollingFrame", {
  Size = UDim2.new(1, -32, 0, 92),
  Position = UDim2.new(0, 16, 0, y),
  BackgroundColor3 = Color3.fromRGB(10, 5, 6),
  BorderSizePixel = 0,
  ScrollBarThickness = 3,
  ScrollBarImageColor3 = C.red,
  CanvasSize = UDim2.new(0, 0, 0, 0),
  ZIndex = 7,
  Parent = body,
})
new("UICorner", { CornerRadius = UDim.new(0, 8) }, logBox)
new("UIStroke", { Color = C.red, Thickness = 1, Transparency = 0.6 }, logBox)

local logLabel = new("TextLabel", {
  Text = "",
  Font = FONT_MONO,
  TextSize = 12,
  TextColor3 = C.muted,
  TextXAlignment = Enum.TextXAlignment.Left,
  TextYAlignment = Enum.TextYAlignment.Top,
  TextWrapped = true,
  BackgroundTransparency = 1,
  Size = UDim2.new(1, -12, 0, 0),
  Position = UDim2.new(0, 6, 0, 4),
  ZIndex = 8,
  Parent = logBox,
})

-- ============================================================ features (pushed by Astra)
local featStartY = y + 104
sectionLabel("FEATURES  ·  pushed by Astra", featStartY)
local featHost = new("Frame", {
  Size = UDim2.new(1, -32, 0, 0),
  Position = UDim2.new(0, 16, 0, featStartY + 22),
  BackgroundTransparency = 1,
  ZIndex = 7,
  Parent = body,
})

local featureConns = {}
local function runAction(code, value)
  if type(code) ~= "string" or code == "" then return end
  local fn = loadstring(code)
  if not fn then return end
  _G.RB_LAST_VALUE = value
  local ok, err = pcall(fn)
  if not ok and type(RB.log) == "function" then RB.log("feature error: " .. tostring(err)) end
end

local function buildFeature(f, fy)
  local labelText = tostring(f.label or f.id or "feature")
  local kind = f.type or "toggle"
  if kind == "button" then
    local b = new("TextButton", {
      Text = labelText, Font = FONT_TITLE, TextSize = 15, TextColor3 = C.text,
      BackgroundColor3 = Color3.fromRGB(70, 18, 16), AutoButtonColor = false,
      BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 32),
      Position = UDim2.new(0, 0, 0, fy), ZIndex = 8, Parent = featHost,
    })
    new("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
    new("UIStroke", { Color = C.red, Thickness = 1, Transparency = 0.4 }, b)
    b.MouseEnter:Connect(function() tween(b, { BackgroundColor3 = Color3.fromRGB(150, 26, 20) }, 0.12) end)
    b.MouseLeave:Connect(function() tween(b, { BackgroundColor3 = Color3.fromRGB(70, 18, 16) }, 0.12) end)
    b.MouseButton1Click:Connect(function() runAction(f.onClick or f.code, true) end)
    return 38
  end

  local rowH = (kind == "slider") and 44 or 34
  local row = new("Frame", {
    Size = UDim2.new(1, 0, 0, rowH),
    Position = UDim2.new(0, 0, 0, fy), BackgroundTransparency = 1, ZIndex = 7, Parent = featHost,
  })
  new("TextLabel", {
    Text = labelText, Font = FONT_BODY, TextSize = 16, TextColor3 = C.text,
    TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
    Size = UDim2.new(1, -70, 0, 22), ZIndex = 7, Parent = row,
  })

  if kind == "slider" then
    local minV, maxV = tonumber(f.min) or 0, tonumber(f.max) or 100
    local stepV = tonumber(f.step) or 1
    local value = math.clamp(tonumber(f.default or f.value) or minV, minV, maxV)
    local valLabel = new("TextLabel", {
      Text = tostring(value), Font = FONT_MONO, TextSize = 14, TextColor3 = C.gold,
      TextXAlignment = Enum.TextXAlignment.Right, BackgroundTransparency = 1,
      Size = UDim2.new(0.3, 0, 0, 20), Position = UDim2.new(0.7, 0, 0, 0), ZIndex = 7, Parent = row,
    })
    local trackF = new("Frame", {
      Size = UDim2.new(1, 0, 0, 8), Position = UDim2.new(0, 0, 0, 28),
      BackgroundColor3 = Color3.fromRGB(40, 22, 22), BorderSizePixel = 0, ZIndex = 7, Parent = row,
    })
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, trackF)
    local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.red, BorderSizePixel = 0, ZIndex = 8, Parent = trackF })
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
    local knob = new("Frame", {
      Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, -7, 0.5, -7),
      BackgroundColor3 = C.text, BorderSizePixel = 0, ZIndex = 9, Parent = trackF,
    })
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
    local function apply(v, fire)
      v = math.clamp(v, minV, maxV)
      if stepV > 0 then v = minV + math.floor((v - minV) / stepV + 0.5) * stepV end
      v = math.clamp(v, minV, maxV)
      value = v
      local frac = (maxV > minV) and ((v - minV) / (maxV - minV)) or 0
      fill.Size = UDim2.new(frac, 0, 1, 0)
      knob.Position = UDim2.new(frac, -7, 0.5, -7)
      valLabel.Text = (math.floor(v) == v) and tostring(math.floor(v)) or string.format("%.2f", v)
      if fire then runAction(f.onChange or f.code, v) end
    end
    apply(value, false)
    local dragging = false
    local function fromX(mx)
      local x = (mx - trackF.AbsolutePosition.X) / math.max(1, trackF.AbsoluteSize.X)
      apply(minV + x * (maxV - minV), true)
    end
    local hit = new("TextButton", {
      Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 20),
      BackgroundTransparency = 1, Text = "", ZIndex = 10, Parent = row,
    })
    featureConns[#featureConns + 1] = hit.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; fromX(input.Position.X)
      end
    end)
    featureConns[#featureConns + 1] = UIS.InputChanged:Connect(function(input)
      if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        fromX(input.Position.X)
      end
    end)
    featureConns[#featureConns + 1] = UIS.InputEnded:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
      end
    end)
    return 46
  end

  -- toggle
  local on = (f.default == true) or (f.value == true)
  local pill = new("Frame", {
    Size = UDim2.fromOffset(48, 24), Position = UDim2.new(1, -48, 0, 2),
    BackgroundColor3 = on and C.red or Color3.fromRGB(40, 22, 22), BorderSizePixel = 0, ZIndex = 8, Parent = row,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, pill)
  local knob = new("Frame", {
    Size = UDim2.fromOffset(18, 18), Position = on and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
    BackgroundColor3 = on and C.ember or C.muted, BorderSizePixel = 0, ZIndex = 9, Parent = pill,
  })
  new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
  local function apply(onv, animate)
    local kp = { Position = onv and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9), BackgroundColor3 = onv and C.ember or C.muted }
    local pp = { BackgroundColor3 = onv and C.red or Color3.fromRGB(40, 22, 22) }
    if animate then
      tween(knob, kp, 0.16); tween(pill, pp, 0.16)
    else
      knob.Position = kp.Position; knob.BackgroundColor3 = kp.BackgroundColor3; pill.BackgroundColor3 = pp.BackgroundColor3
    end
  end
  local btn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 10, Parent = row })
  btn.MouseButton1Click:Connect(function()
    on = not on
    apply(on, true)
    if on then runAction(f.onEnable or f.code, true) else runAction(f.onDisable, false) end
  end)
  return 36
end

local function rebuildFeatures()
  for _, c in ipairs(featureConns) do pcall(function() c:Disconnect() end) end
  featureConns = {}
  for _, ch in ipairs(featHost:GetChildren()) do pcall(function() ch:Destroy() end) end
  local fy = 0
  local list = _G.RB_FEATURES
  if type(list) ~= "table" or #list == 0 then
    new("TextLabel", {
      Text = "no features yet — Astra pushes them here",
      Font = FONT_BODY, TextSize = 14, TextColor3 = C.muted, TextXAlignment = Enum.TextXAlignment.Left,
      BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), ZIndex = 7, Parent = featHost,
    })
    fy = 26
  else
    for _, f in ipairs(list) do
      if type(f) == "table" then
        local ok, h = pcall(buildFeature, f, fy)
        if ok and type(h) == "number" then fy = fy + h end
      end
    end
  end
  featHost.Size = UDim2.new(1, -32, 0, fy)
  body.CanvasSize = UDim2.new(0, 0, 0, featHost.Position.Y.Offset + fy + 16)
end

_G.RB_UI_REBUILD = rebuildFeatures
pcall(rebuildFeatures)

-- status/log loop
task.defer(function()
  while alive do
    task.wait(0.4)
    if not alive then break end
    local s = RB.stats or {}
    status.Text = ("dump %s  ·  %d inst  %d prompts  %d remotes  %d ui  ·  spy %d"):format(
      s.last_dump and os.date("%H:%M:%S", s.last_dump) or "--:--",
      s.instances or 0, s.prompts or 0, s.remotes or 0, s.ui or 0, s.events or 0)
    local logs = RB.logs
    if type(logs) == "table" then
      local n = #logs
      local from = math.max(1, n - 8)
      local lines = {}
      for i = from, n do lines[#lines + 1] = logs[i] end
      local text = table.concat(lines, "\n")
      if logLabel.Text ~= text then
        logLabel.Text = text
        logLabel.Size = UDim2.new(1, -12, 0, math.max(1, #lines) * 15)
        logBox.CanvasSize = UDim2.new(0, 0, 0, math.max(1, #lines) * 15 + 8)
        logBox.CanvasPosition = Vector2.new(0, math.max(0, logBox.CanvasSize.Y.Offset - logBox.AbsoluteSize.Y))
      end
    end
  end
end)

-- ================================================================ animations
local t0 = os.clock()
track(RunService.RenderStepped:Connect(function(dt)
  if not alive then return end
  local t = os.clock() - t0

  -- moving diagonal red bands
  for i, b in ipairs(bands) do
    local x = b.base + math.sin(t * b.speed + b.phase) * 0.14
    b.frame.Position = UDim2.new(x, 0, -0.6 + math.cos(t * b.speed * 0.7 + b.phase) * 0.05, 0)
    b.grad.Offset = Vector2.new((t * 0.05 * (i % 2 == 0 and 1 or -1)) % 1, 0)
  end

  -- rising embers
  for i, e in ipairs(embers) do
    e.y = e.y - e.speed * dt
    if e.y < -0.05 then
      e.y = 1.08
      e.x = math.random()
    end
    local sway = math.sin(t * 1.3 + e.phase) * e.drift
    e.frame.Position = UDim2.new(e.x + sway, 0, e.y, 0)
    e.frame.BackgroundTransparency = math.clamp(0.15 + (1.08 - e.y) * 0.35, 0.15, 0.92)
    e.frame.Size = UDim2.fromOffset(e.size * (0.8 + 0.25 * math.sin(t * 3 + e.phase)), e.size)
  end

  -- floating dragon sigil + pulsing title
  dragon.Position = UDim2.new(0, 12, 0, 6 + math.sin(t * 1.6) * 3)
  dragon.Rotation = -8 + math.sin(t * 1.1) * 3
  local pulse = 0.55 + 0.45 * math.sin(t * 2.0)
  stroke.Color = Color3.fromRGB(math.floor(120 + 100 * pulse), 20, 18)
  stroke.Transparency = 0.15 + 0.15 * (1 - pulse)
end))

-- buttons
minimizeBtn.MouseButton1Click:Connect(function()
  local min = body.Visible
  body.Visible = not min
  local target = min and UDim2.fromOffset(W, HEADER_H + 2) or UDim2.fromOffset(W, H)
  tween(win, { Size = target }, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end)
closeBtn.MouseButton1Click:Connect(function()
  if type(_G.RB_UI_DESTROY) == "function" then _G.RB_UI_DESTROY() end
end)

-- open animation
win.Size = UDim2.fromOffset(W, 1)
tween(win, { Size = UDim2.fromOffset(W, H) }, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

local function cleanup()
  alive = false
  for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
  connections = {}
  for _, c in ipairs(featureConns) do pcall(function() c:Disconnect() end) end
  featureConns = {}
  if gui then pcall(function() gui:Destroy() end) end
  _G.RB_UI_DESTROY = nil
  _G.RB_UI_REBUILD = nil
end
_G.RB_UI_DESTROY = cleanup
_G.RB_UI = { destroy = cleanup, root = win }
