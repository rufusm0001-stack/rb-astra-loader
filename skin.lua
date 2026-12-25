-- skin.lua — "Inferno" panel: deep black, charcoal and vivid orange. Self-contained, no assets.
--   local ui = Panel.BuildGui(parent)
--   ui:addControl("Autofarm", { type = "section", label = "Harvest" })
--   ui:addControl("Autofarm", { type = "toggle", label = "Auto collect", onChange = print })
-- Control types: section, toggle, slider, range, dropdown, pill, button, keybind, theme.
-- Range values are {low, high}. Keybinds store KeyCode names. RightShift hides / shows the panel.
local Panel = {}

local Input = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")

local rgb, px, dim = Color3.fromRGB, UDim2.fromOffset, UDim2.new
local REGULAR, MEDIUM, BOLD = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold
local LEFT, CENTER, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
local TOGGLE_KEY = Enum.KeyCode.RightShift

-- Layout, in design pixels (a UIScale fits it to the screen).
local W, H = 940, 620
local PAD = 10
local RAIL = 178
local TOP = 84                      -- header height, also the minimized window height
local BX = PAD + RAIL               -- content column x
local BW, BH = W - BX, H - TOP - 52 -- content column size
local CW = 704                      -- row width
local IW = CW - 4                   -- card width inside a row
local GAP = 4
local HEAD = 36                     -- section heading height
local SHEET = 310                   -- drawer height
local MAX_LOGS = 150

local ACCENTS = {
	Inferno = { rgb(255, 122, 26), rgb(255, 154, 60) },
	Ember = { rgb(255, 90, 31), rgb(255, 130, 72) },
	Amber = { rgb(255, 162, 31), rgb(255, 193, 90) },
}
local ACCENT_ORDER = { "Inferno", "Ember", "Amber" }

local PAGES = {
	{ "Autofarm", "Pick what to gather and how to collect it." },
	{ "Combat", "Targeting and combat behavior." },
	{ "Player", "Character and survival options." },
	{ "Movement", "Speed, flight and travel options." },
	{ "Exploit", "Advanced tools." },
	{ "Build", "Construction and placement tools." },
	{ "Gear", "Equipment, crafting and loadouts." },
	{ "Traits", "Trait rolls and selection." },
	{ "Teleport", "Destinations and travel." },
	{ "ESP", "Highlights and visibility." },
}

-- Vector icons on a 20-unit grid: flat lists are polylines, {x=,y=,r=} are rings.
local ICONS = {
	Autofarm = { {5,18,15,18}, {10,18,10,9}, {10,13,5,11,3,6,8,7,10,13}, {10,9,12,4,17,3,15,8,10,9} },
	Combat = { {x=10,y=10,r=6}, {10,1,10,6}, {10,14,10,19}, {1,10,6,10}, {14,10,19,10} },
	Player = { {x=10,y=6,r=3.5}, {3,18,5,13.5,10,12,15,13.5,17,18} },
	Movement = { {3,4,9,10,3,16}, {10,4,16,10,10,16} },
	Exploit = { {11,2,4,11,10,11,9,18,16,8,10,8,11,2} },
	Build = { {2,6,10,2,18,6,18,14,10,18,2,14,2,6,10,10,18,6}, {10,10,10,18} },
	Gear = { {10,2,17,5,16,12,10,18,4,12,3,5,10,2}, {7,10,9.5,12.5,13.5,7.5} },
	Traits = { {10,2,12.5,7.5,18,10,12.5,12.5,10,18,7.5,12.5,2,10,7.5,7.5,10,2} },
	Teleport = { {x=10,y=8,r=2.2}, {10,18,4.5,10,5,5,10,2,15,5,15.5,10,10,18} },
	ESP = { {1,10,5,5.5,10,4,15,5.5,19,10,15,14.5,10,16,5,14.5,1,10}, {x=10,y=10,r=2.6} },
	flame = { {10,1,15,7,16,13,13,18,7,18,4,13,6,8,8,10,10,1}, {10,12,12,15,10,18,8,15,10,12} },
	search = { {x=8.5,y=8.5,r=5.5}, {13,13,18,18} },
	close = { {5,5,15,15}, {5,15,15,5} },
	minus = { {4,10,16,10} },
	plus = { {4,10,16,10}, {10,4,10,16} },
	hide = { {4,16,16,16}, {5,6,10,11,15,6} },
	down = { {4,7,10,13,16,7} },
	up = { {4,13,10,7,16,13} },
	check = { {3,10,8,15,17,5} },
	log = { {2,5,7,10,2,15}, {10,15,18,15} },
	keys = { {1,4,19,4,19,16,1,16,1,4}, {5,8,6,8}, {10,8,11,8}, {14,8,15,8}, {6,12,14,12} },
	grip = { {5,16,16,5}, {11,16,16,11} },
}

---------------------------------------------------------------------------
-- Stateless helpers
---------------------------------------------------------------------------
local function make(kind, parent, props)
	local o = Instance.new(kind)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local function tween(o, props, t)
	local info = TweenInfo.new(t or 0.17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local a = TweenService:Create(o, info, props)
	a:Play()
	return a
end

local function frame(parent, x, y, w, h, radius, kind)
	local o = make(kind or "Frame", parent, {
		Position = px(x, y), Size = px(w, h), BackgroundTransparency = 1, BorderSizePixel = 0,
	})
	if radius then make("UICorner", o, { CornerRadius = UDim.new(0, radius) }) end
	return o
end

local function fire(fn, ...)
	if type(fn) ~= "function" then return end
	local ok, err = pcall(fn, ...)
	if not ok then warn("[Inferno] " .. tostring(err)) end
end

local function isPointer(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

-- Absolute bounds already include UIScale. Optionally intersect with a scrolling viewport.
local function inside(o, p, view)
	local a, b = o.AbsolutePosition, o.AbsoluteSize
	return (not view or inside(view, p))
		and p.X >= a.X and p.Y >= a.Y and p.X < a.X + b.X and p.Y < a.Y + b.Y
end

local function numeric(v, fallback)
	local n = tonumber(v)
	if n and n == n and math.abs(n) < math.huge then return n end
	return fallback
end

local function textHeight(str, size, font, width)
	return math.ceil(TextService:GetTextSize(str, size, font, Vector2.new(width, 100000)).Y)
end

-- Options may be plain values, {label, value} or {label=, value=}.
local function parseOptions(list)
	local out = {}
	for i, opt in ipairs(list or {}) do
		local name, value = opt, opt
		if type(opt) == "table" then
			name = opt.label or opt[1]
			value = opt.value
			if value == nil then value = opt[2] end
			if value == nil then value = name end
		end
		out[i] = { name = tostring(name or value), value = value }
	end
	return out
end

---------------------------------------------------------------------------
-- Panel
---------------------------------------------------------------------------
function Panel.BuildGui(parent)
	local api, all, order, connections, logs, loops = {}, {}, {}, {}, {}, {}
	local current, opened, capture, drag, sheetMode
	local minimized, hidden, dead = false, false, false

	-- Theme ---------------------------------------------------------------
	local theme = "Inferno"
	local colors = {}
	local bindings = {} -- instance -> { property = color key }; purged when controls are destroyed
	local themeRings = {}

	local function buildPalette()
		local accent, hi = ACCENTS[theme][1], ACCENTS[theme][2]
		local card = rgb(22, 21, 20)
		colors = {
			accent = accent, hi = hi,
			base = rgb(6, 6, 6), panel = rgb(16, 16, 16), field = rgb(11, 11, 11),
			card = card, hover = rgb(29, 26, 23), tint = card:Lerp(accent, 0.09),
			line = rgb(42, 38, 35), off = rgb(58, 53, 49),
			text = rgb(245, 240, 235), muted = rgb(154, 146, 139), ink = rgb(22, 10, 2),
		}
	end
	buildPalette()

	local function paint(o, key, prop, animate)
		prop = prop or "BackgroundColor3"
		bindings[o] = bindings[o] or {}
		bindings[o][prop] = key
		if animate then tween(o, { [prop] = colors[key] }) else o[prop] = colors[key] end
	end

	local function purge()
		for o in pairs(bindings) do
			if o.Parent == nil then bindings[o] = nil end
		end
		for i = #themeRings, 1, -1 do
			if themeRings[i].stroke.Parent == nil then table.remove(themeRings, i) end
		end
	end

	-- Themed building blocks ----------------------------------------------
	local function box(p, x, y, w, h, radius, key)
		local o = frame(p, x, y, w, h, radius)
		o.BackgroundTransparency = 0
		paint(o, key)
		return o
	end

	local function border(o, key, transparency)
		local s = make("UIStroke", o, {
			Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = transparency or 0,
		})
		paint(s, key or "line", "Color")
		return s
	end

	local function label(p, x, y, w, h, str, size, key, font, align)
		local o = frame(p, x, y, w, h, nil, "TextLabel")
		o.Text = tostring(str or "")
		o.TextSize = size
		o.Font = font or REGULAR
		o.TextTruncate = Enum.TextTruncate.AtEnd
		o.TextXAlignment = align or LEFT
		paint(o, key or "text", "TextColor3")
		return o
	end

	local function icon(p, id, x, y, size, key)
		local ic = { node = frame(p, x, y, size, size), parts = {} }
		local function part(o, prop)
			paint(o, key, prop)
			table.insert(ic.parts, { o, prop })
		end
		for _, path in ipairs(ICONS[id] or ICONS.Traits) do
			if path.r then
				local d = path.r / 10
				local ring = make("Frame", ic.node, {
					BackgroundTransparency = 1, BorderSizePixel = 0,
					Position = dim((path.x - path.r) / 20, 0, (path.y - path.r) / 20, 0), Size = dim(d, 0, d, 0),
				})
				make("UICorner", ring, { CornerRadius = UDim.new(1, 0) })
				part(make("UIStroke", ring, { Thickness = 1.5 }), "Color")
			else
				for i = 1, #path - 2, 2 do
					local a, b, c, d = path[i], path[i + 1], path[i + 2], path[i + 3]
					local line = make("Frame", ic.node, {
						BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
						Position = dim((a + c) / 40, 0, (b + d) / 40, 0),
						Size = dim(math.sqrt((c - a) ^ 2 + (d - b) ^ 2) / 20, 1, 0, 2),
						Rotation = math.deg(math.atan2(d - b, c - a)),
					})
					part(line, "BackgroundColor3")
				end
			end
		end
		return ic
	end

	local function paintIcon(ic, key, animate)
		for _, part in ipairs(ic.parts) do paint(part[1], key, part[2], animate) end
	end

	-- Transparent button with hover / press feedback.
	local function hit(p, x, y, w, h, fn)
		local b = frame(p, x, y, w, h, 8, "TextButton")
		b.Text = ""
		b.AutoButtonColor = false
		b.ZIndex = 5
		paint(b, "accent")
		local function fade(t) tween(b, { BackgroundTransparency = t }, 0.12) end
		b.MouseEnter:Connect(function() fade(0.93) end)
		b.MouseLeave:Connect(function() fade(1) end)
		b.InputBegan:Connect(function(i) if isPointer(i) then fade(0.84) end end)
		b.InputEnded:Connect(function(i) if isPointer(i) then fade(1) end end)
		if fn then b.Activated:Connect(fn) end
		return b
	end

	local function scroller(p, x, y, w, h, padding)
		local s = frame(p, x, y, w, h, nil, "ScrollingFrame")
		s.CanvasSize = px(0, 0)
		s.ScrollingDirection = Enum.ScrollingDirection.Y
		s.ScrollBarThickness = 3
		paint(s, "accent", "ScrollBarImageColor3")
		if padding then
			make("UIListLayout", s, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, padding) })
		end
		return s
	end

	-- Global signals only; instance signals die with their instance.
	local function listen(signal, fn)
		table.insert(connections, signal:Connect(fn))
	end

	-- Window shell ---------------------------------------------------------
	local gui = make("ScreenGui", parent, {
		Name = "InfernoPanel", ResetOnSpawn = false, DisplayOrder = 15,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	local root = frame(gui, 0, 0, 0, 0)
	root.Size = dim(1, 0, 1, 0)
	-- Only the shell scales; the anchor and drag deltas stay in screen pixels.
	local anchor = frame(root, 0, 0, 0, 0)
	anchor.Position = dim(0.5, 0, 0.5, 0)
	local shell = frame(anchor, 0, 0, W, H)
	shell.AnchorPoint = Vector2.new(0.5, 0.5)
	local scale = make("UIScale", shell, { Scale = 1 })

	for i = 1, 3 do -- soft orange glow
		local n = i * 5
		local g = box(shell, -n, -n, 0, 0, 16 + n, "accent")
		g.Size = dim(1, n * 2, 1, n * 2)
		g.BackgroundTransparency = 0.94 + i * 0.01
	end

	local win = box(shell, 0, 0, 0, 0, 16, "base")
	win.Size = dim(1, 0, 1, 0)
	win.ClipsDescendants = true
	win.Active = true
	border(win, "accent", 0.65)

	-- Slow glint along the top edge.
	local glint = box(win, 24, 0, W - 48, 2, nil, "hi")
	local glintFade = make("UIGradient", glint, {
		Offset = Vector2.new(-0.6, 0),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.15), NumberSequenceKeypoint.new(1, 1),
		}),
	})
	local function loop(o, seconds, props)
		local info = TweenInfo.new(seconds, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
		local a = TweenService:Create(o, info, props)
		table.insert(loops, a)
		a:Play()
	end
	loop(glintFade, 5, { Offset = Vector2.new(0.6, 0) })

	-- Rail -----------------------------------------------------------------
	local rail = box(win, PAD, PAD, RAIL, H - PAD * 2, 12, "panel")
	rail.ClipsDescendants = true
	border(rail)
	local logo = box(rail, 12, 14, 36, 36, 10, "tint")
	border(logo, "accent", 0.5)
	icon(logo, "flame", 8, 8, 20, "hi")
	label(rail, 58, 15, 112, 20, "INFERNO", 17, "text", BOLD)
	label(rail, 58, 34, 112, 14, "control panel", 11, "muted")
	local railBody = frame(rail, 0, 64, RAIL, H - PAD * 2 - 64)
	box(railBody, 12, 0, RAIL - 24, 1, nil, "line")
	local nav = scroller(railBody, 10, 10, RAIL - 18, 416, GAP)
	nav.ScrollBarThickness = 2

	-- Header ---------------------------------------------------------------
	local header = frame(win, BX, 0, BW, TOP)
	local title = label(header, 24, 14, 390, 28, "", 22, "text", BOLD)
	local subtitle = label(header, 24, 46, 306, 18, "", 12, "muted")
	local stats = label(header, 338, 50, 282, 16, "", 11, "muted", REGULAR, RIGHT)
	local status = label(header, 628, 50, 108, 16, "Ready", 11, "accent", BOLD, RIGHT)

	local searchBox = box(header, 424, 14, 208, 32, 10, "field")
	local searchLine = border(searchBox)
	icon(searchBox, "search", 10, 9, 14, "muted")
	local search = frame(searchBox, 32, 0, 168, 32, nil, "TextBox")
	search.Text = ""
	search.PlaceholderText = "Search features"
	search.ClearTextOnFocus = false
	search.ClipsDescendants = true
	search.Font = REGULAR
	search.TextSize = 13
	search.TextXAlignment = LEFT
	paint(search, "text", "TextColor3")
	paint(search, "muted", "PlaceholderColor3")

	-- Icon button; hovering explains it in the subtitle line.
	local function tool(p, id, x, y, hint, fn)
		local holder = frame(p, x, y, 28, 28)
		local t = { holder = holder, glyph = icon(holder, id, 6, 6, 16, "muted") }
		local b = hit(holder, 0, 0, 28, 28, fn)
		b.MouseEnter:Connect(function()
			paintIcon(t.glyph, "hi", true)
			if hint then subtitle.Text = hint end
		end)
		b.MouseLeave:Connect(function()
			paintIcon(t.glyph, "muted", true)
			if hint and current then subtitle.Text = current.subtitle end
		end)
		return t
	end

	-- Content, footer and drawer -------------------------------------------
	local body = frame(win, BX, TOP, BW, BH)
	body.ClipsDescendants = true

	local footer = box(win, BX, H - 44, 712, 34, 10, "panel")
	border(footer)
	local dot = box(footer, 14, 14, 7, 7, 4, "accent")
	loop(dot, 1.4, { BackgroundTransparency = 0.65 })
	local lastLog = label(footer, 32, 0, 546, 34, "No activity yet", 12, "muted")
	label(footer, 584, 0, 90, 34, "Activity log", 12, "accent", BOLD, RIGHT)
	icon(footer, "up", 684, 11, 12, "accent")

	local shade = frame(body, 0, 0, BW, BH, nil, "TextButton")
	shade.Text = ""
	shade.AutoButtonColor = false
	shade.BackgroundColor3 = rgb(0, 0, 0)
	shade.ZIndex = 10
	shade.Visible = false
	local sheet = box(body, 0, BH, BW - PAD, SHEET, 12, "panel")
	sheet.ZIndex = 11
	sheet.Active = true
	sheet.Visible = false
	border(sheet, "accent", 0.6)
	local sheetTitle = label(sheet, 18, 10, 300, 28, "", 15, "text", BOLD)
	box(sheet, 14, 46, BW - PAD - 28, 1, nil, "line")
	local sheetView = scroller(sheet, 18, 56, BW - PAD - 30, SHEET - 68)
	local sheetText = label(sheetView, 0, 0, BW - PAD - 48, 20, "", 12, "text")
	sheetText.TextWrapped = true
	sheetText.TextTruncate = Enum.TextTruncate.None
	sheetText.TextYAlignment = Enum.TextYAlignment.Top
	sheetText.LineHeight = 1.25

	local reflow, closeDrop, cancelCapture, setTheme, setPage, expand

	-- One text block instead of a row per entry keeps the log cheap.
	local sheetDirty = false
	local function refreshSheet()
		if sheetDirty or not sheetMode then return end
		sheetDirty = true
		task.defer(function()
			sheetDirty = false
			if dead or not sheetMode then return end
			local lines = {}
			if sheetMode == "log" then
				for i = #logs, 1, -1 do table.insert(lines, logs[i]) end
				if #lines == 0 then lines[1] = "No activity yet." end
			else
				for _, page in ipairs(order) do
					for _, row in ipairs(page.rows) do
						if row.kind == "keybind" then
							table.insert(lines, ("[%s]   %s / %s"):format(tostring(row.value), page.name, row.name))
						end
					end
				end
				table.insert(lines, ("[%s]   Panel / Hide or show"):format(TOGGLE_KEY.Name))
			end
			sheetText.Text = table.concat(lines, "\n")
			local height = math.ceil(textHeight(sheetText.Text, 12, REGULAR, BW - PAD - 54) * 1.3) + 8
			sheetText.Size = px(BW - PAD - 48, height)
			sheetView.CanvasSize = px(0, height)
		end)
	end

	local function showSheet(mode)
		if mode then
			closeDrop()
			cancelCapture()
			sheetTitle.Text = mode == "log" and "Activity log" or "Keybinds"
			sheetView.CanvasPosition = Vector2.new(0, 0)
			sheet.Visible = true
			shade.Visible = true
			shade.BackgroundTransparency = 1
			tween(shade, { BackgroundTransparency = 0.4 }, 0.2)
			sheet.Position = px(0, BH)
			tween(sheet, { Position = px(0, BH - SHEET) }, 0.24)
		else
			sheet.Visible = false
			shade.Visible = false
		end
		sheetMode = mode
		refreshSheet()
	end
	local function toggleSheet(mode)
		if minimized then expand() end
		if sheetMode == mode then showSheet(nil) else showSheet(mode) end
	end
	tool(sheet, "close", BW - PAD - 42, 9, nil, function() showSheet(nil) end)
	shade.Activated:Connect(function() showSheet(nil) end)
	hit(footer, 0, 0, 712, 34, function() toggleSheet("log") end)

	local function dismiss()
		closeDrop()
		cancelCapture()
		showSheet(nil)
	end

	-- Accent choices, used in the rail and by "theme" controls.
	local function swatches(p, x, y)
		for i, name in ipairs(ACCENT_ORDER) do
			local chip = frame(p, x + (i - 1) * 32, y, 22, 22, 11)
			chip.BackgroundTransparency = 0
			chip.BackgroundColor3 = ACCENTS[name][1]
			local ring = border(chip, "text", name == theme and 0 or 1)
			ring.Thickness = 2
			table.insert(themeRings, { name = name, stroke = ring })
			hit(chip, -4, -4, 30, 30, function() setTheme(name) end)
		end
	end

	box(railBody, 12, 436, RAIL - 24, 1, nil, "line")
	icon(railBody, "keys", 22, 454, 16, "muted")
	label(railBody, 48, 444, 116, 36, "Keybinds", 13, "muted", MEDIUM)
	hit(railBody, 10, 444, RAIL - 20, 36, function() toggleSheet("keys") end)
	label(railBody, 22, 486, 50, 22, "Accent", 11, "muted")
	swatches(railBody, 74, 486)
	label(railBody, 22, 513, 146, 14, "RightShift to hide", 10, "muted")

	setTheme = function(name, initializing)
		if not ACCENTS[name] or theme == name then return end
		theme = name
		buildPalette()
		purge()
		for o, props in pairs(bindings) do
			local target = {}
			for prop, key in pairs(props) do target[prop] = colors[key] end
			tween(o, target, 0.2)
		end
		for _, ring in ipairs(themeRings) do ring.stroke.Transparency = ring.name == name and 0 or 1 end
		local callbacks = {}
		for _, page in ipairs(order) do
			for _, row in ipairs(page.rows) do
				if row.kind == "theme" then
					row.value = name
					if row ~= initializing then table.insert(callbacks, row.spec.onChange) end
				end
			end
		end
		for _, fn in ipairs(callbacks) do fire(fn, name) end
	end

	-- Row layout and search ------------------------------------------------
	local function resize(row, height, animate)
		if row.height == height then return end
		row.height = height
		if row.motion then row.motion:Cancel() end
		if animate then
			row.motion = tween(row.node, { Size = px(CW, height) }, 0.19)
		else
			row.motion = nil
			row.node.Size = px(CW, height)
		end
	end

	local function matches(row, query)
		if query == "" then return true end
		return string.find(row.haystack, query, 1, true) ~= nil
			or (row.group ~= nil and string.find(row.group.haystack, query, 1, true) ~= nil)
	end

	-- Name a page that does have results when the current one has none.
	local function searchHint(query)
		for _, page in ipairs(order) do
			local n = 0
			for _, row in ipairs(page.rows) do
				if row.kind ~= "section" and matches(row, query) then n = n + 1 end
			end
			if n > 0 then
				return ("No matches here. %s has %d."):format(page.name, n)
			end
		end
		return "No matching features"
	end

	reflow = function(page, animate)
		local query = string.lower(search.Text)
		local found, total = 0, 0
		for _, r in ipairs(page.rows) do
			if r.kind == "section" then
				r.content, r.matches = 0, 0
			else
				local visible = matches(r, query)
				r.node.Visible = visible
				if visible then
					found = found + 1
					if r.group then
						r.group.matches = r.group.matches + 1
						r.group.content = r.group.content + r.height + GAP
					else
						total = total + r.height + GAP
					end
				end
			end
		end
		for _, g in ipairs(page.rows) do
			if g.kind == "section" then
				local expanded = query ~= "" or g.value ~= false
				g.node.Visible = query == "" or g.matches > 0
				g.count.Text = tostring(g.matches)
				resize(g, HEAD + (expanded and g.content or 0), animate)
				g.arrow.node.Rotation = expanded and 0 or -90
				if g.node.Visible then total = total + g.height + GAP end
			end
		end
		page.view.CanvasSize = px(0, total + 8)
		page.empty.Visible = found == 0 and (query ~= "" or #page.rows == 0)
		if page.empty.Visible then
			page.empty.Text = query == "" and "Nothing here yet. Features will show up in this tab." or searchHint(query)
		end
	end

	-- Many controls are added in one go: lay the page out once afterwards.
	local function queueReflow(page)
		if page.dirty then return end
		page.dirty = true
		task.defer(function()
			page.dirty = false
			if not dead then reflow(page, false) end
		end)
	end

	local function updateBadge(page)
		local n = 0
		for _, r in ipairs(page.rows) do
			if r.kind == "toggle" and r.value == true then n = n + 1 end
		end
		page.badge.Visible = n > 0
		page.badgeText.Text = tostring(n)
	end

	closeDrop = function()
		if not opened then return end
		local r = opened
		opened = nil
		resize(r, r.base, true)
		tween(r.arrow.node, { Rotation = 0 })
		reflow(r.page, true)
	end

	cancelCapture = function()
		if not capture then return end
		local r = capture
		capture = nil
		r.render()
	end

	-- Pages ----------------------------------------------------------------
	setPage = function(id)
		local page = all[id]
		if not page then return false end
		dismiss()
		if current and current ~= page then
			if page.slide then page.slide:Cancel() end
			page.view.Position = px(36, 6)
			page.slide = tween(page.view, { Position = px(22, 6) }, 0.2)
		end
		current = page
		title.Text = page.name
		subtitle.Text = page.subtitle
		for _, p in ipairs(order) do
			local active = p == page
			p.view.Visible = active
			p.bar.Visible = active
			tween(p.tab, { BackgroundTransparency = active and 0 or 1 })
			paint(p.caption, active and "text" or "muted", "TextColor3", true)
			paintIcon(p.glyph, active and "hi" or "muted", true)
		end
		reflow(page, false)
		return true
	end

	local function addPage(id, spec)
		spec = spec or {}
		local p = all[id]
		if not p then
			p = { rows = {}, name = tostring(id), subtitle = "Customize your preferences." }
			all[id] = p
			table.insert(order, p)
			p.tab = box(nav, 0, 0, RAIL - 22, 38, 9, "tint")
			p.tab.LayoutOrder = #order
			p.tab.BackgroundTransparency = 1
			p.bar = box(p.tab, 0, 10, 3, 18, 2, "accent")
			p.bar.Visible = false
			p.caption = label(p.tab, 42, 0, 84, 38, "", 13, "muted", MEDIUM)
			p.badge = box(p.tab, 128, 11, 20, 16, 8, "accent") -- number of toggles switched on
			p.badge.Visible = false
			p.badgeText = label(p.badge, 0, 0, 20, 16, "", 10, "ink", BOLD, CENTER)
			hit(p.tab, 0, 0, RAIL - 22, 38, function() setPage(id) end)
			nav.CanvasSize = px(0, #order * (38 + GAP) - GAP)
			p.view = scroller(body, 22, 6, CW + 10, BH - 10, GAP)
			p.view.Visible = false
			p.empty = label(p.view, 0, 0, CW, 120, "", 13, "muted", REGULAR, CENTER)
		end
		p.name = tostring(spec.label or p.name)
		p.subtitle = tostring(spec.description or spec.subtitle or p.subtitle)
		p.caption.Text = p.name
		if p.glyph then p.glyph.node:Destroy() end
		p.icon = spec.icon or p.icon or id
		p.glyph = icon(p.tab, p.icon, 14, 11, 16, "muted")
		if not current or current == p then setPage(id) end
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		if dead then return end
		closeDrop()
		cancelCapture()
		if current then
			current.view.CanvasPosition = Vector2.new(0, 0)
			reflow(current, false)
		end
	end)
	search.Focused:Connect(function()
		paint(searchLine, "accent", "Color", true)
		if minimized then expand() end
	end)
	search.FocusLost:Connect(function() paint(searchLine, "line", "Color", true) end)

	-- Dragging ---------------------------------------------------------------
	local function startDrag(i, move, row)
		if drag or not isPointer(i) then return end
		drag = { input = i, move = move, row = row }
		if row then row.page.view.ScrollingEnabled = false end
		move(i.Position)
	end
	local function stopDrag()
		if drag and drag.row then drag.row.page.view.ScrollingEnabled = true end
		drag = nil
	end

	-- Controls ---------------------------------------------------------------
	-- Each builder sets r.render and optionally r.normalize. r.mid is the card's vertical center.
	local function field(r, w)
		local base = box(r.card, IW - 18 - w, r.mid - 16, w, 32, 9, "field")
		border(base)
		return base
	end

	local builders = {}

	function builders.toggle(r)
		local track = box(r.card, IW - 64, r.mid - 12, 46, 24, 12, "off")
		local glow = border(track, "accent", 1)
		glow.Thickness = 3
		local knob = box(track, 4, 4, 16, 16, 8, "text")
		r.normalize = function(v) return v == true end
		r.render = function()
			paint(track, r.value and "accent" or "off", nil, true)
			tween(knob, { Position = px(r.value and 26 or 4, 4) })
			tween(glow, { Transparency = r.value and 0.75 or 1 })
			r.repaint()
		end
		hit(r.card, 0, 0, IW, r.base - 4, function() r.change(not r.value) end)
	end

	local function slider(r, range)
		local spec, card = r.spec, r.card
		local lo, hi = numeric(spec.min, 0), numeric(spec.max, 100)
		if hi < lo then lo, hi = hi, lo end
		local step = numeric(spec.step, range and 0.1 or 1)
		if step <= 0 then step = 1 end
		local digits = range and 1 or 0
		for _, n in ipairs({ lo, hi, step }) do
			while digits < 8 and math.abs(n * 10 ^ digits - math.floor(n * 10 ^ digits + 0.5)) > 1e-6 do
				digits = digits + 1
			end
		end
		local function fmt(v) return string.format("%." .. digits .. "f", v) end
		local function snap(v, default)
			local n = math.clamp(numeric(v, default), lo, hi)
			if n == hi then return hi end
			return math.clamp(lo + math.floor((n - lo) / step + 0.5) * step, lo, hi)
		end
		local function pos(n) return hi == lo and 0 or (n - lo) / (hi - lo) end

		local width = 220
		local track = box(card, IW - 18 - width, r.mid + 8, width, 5, 3, "off")
		local fill = box(track, 0, 0, 0, 5, 3, "accent")
		local function knob()
			local n = box(track, 0, 0, 14, 14, 7, "text")
			n.AnchorPoint = Vector2.new(0.5, 0.5)
			border(n, "accent").Thickness = 2
			return n
		end
		local first = knob()
		local last = range and knob() or nil

		-- A single slider's value can also be typed.
		local read = frame(card, IW - 18 - 120, r.mid - 24, 120, 20, nil, range and "TextLabel" or "TextBox")
		read.Font = BOLD
		read.TextSize = 13
		read.TextXAlignment = RIGHT
		read.Text = ""
		paint(read, "hi", "TextColor3")
		if not range then
			read.ClearTextOnFocus = false
			read.ZIndex = 6
			read.FocusLost:Connect(function()
				local n = tonumber(read.Text)
				if n then r.change(n) end
				if not r.removed then r.render() end
			end)
		end

		r.normalize = function(v)
			if not range then return snap(v, lo) end
			local a = type(v) == "table" and v or {}
			local l = snap(a[1] or a.minValue or a.min or a.low or spec.minValue, lo)
			local h = snap(a[2] or a.maxValue or a.max or a.high or spec.maxValue, hi)
			return { math.min(l, h), math.max(l, h) }
		end
		r.render = function()
			local v = r.value
			local a, b = 0, 0
			if range then a, b = pos(v[1]), pos(v[2]) else b = pos(v) end
			fill.Position = dim(a, 0, 0, 0)
			fill.Size = dim(b - a, 0, 1, 0)
			first.Position = dim(range and a or b, 0, 0.5, 0)
			if last then last.Position = dim(b, 0, 0.5, 0) end
			read.Text = range and (fmt(v[1]) .. " - " .. fmt(v[2])) or fmt(v)
		end

		local pad = hit(card, IW - 30 - width, r.mid - 4, width + 24, 28)
		pad.InputBegan:Connect(function(i)
			local index -- which end of a range this drag moves
			startDrag(i, function(point)
				local f = math.clamp((point.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
				local n = snap(lo + f * (hi - lo), lo)
				if not range then r.change(n) return end
				local l, h = r.value[1], r.value[2]
				if not index then
					local middle = (pos(l) + pos(h)) / 2
					index = (f < middle or middle == 1) and 1 or 2
				end
				if index == 1 then l = math.min(n, h) else h = math.max(n, l) end
				r.change({ l, h })
			end, r)
		end)
	end
	function builders.slider(r) slider(r, false) end
	function builders.range(r) slider(r, true) end

	function builders.dropdown(r)
		local base = field(r, 210)
		local selected = label(base, 12, 0, 164, 32, "", 13, "text", MEDIUM)
		r.arrow = icon(base, "down", 186, 10, 12, "accent")
		local items = parseOptions(r.spec.options)
		local height = math.max(0, math.min(#items, 5) * 34 - GAP)
		local list = scroller(r.card, IW - 228, r.base - 4, 210, height, GAP)
		list.CanvasSize = px(0, math.max(0, #items * 34 - GAP))
		for i, item in ipairs(items) do
			local card = box(list, 0, 0, 202, 30, 7, "field")
			card.LayoutOrder = i
			item.caption = label(card, 12, 0, 156, 30, item.name, 12, "text")
			item.tick = icon(card, "check", 178, 9, 12, "accent")
			hit(card, 0, 0, 202, 30, function()
				closeDrop()
				r.change(item.value)
			end)
		end
		r.normalize = function(v)
			for _, item in ipairs(items) do
				if item.value == v then return v end
			end
			if r.value ~= nil then return r.value end
			if items[1] then return items[1].value end
			return nil
		end
		r.render = function()
			selected.Text = "No options"
			for _, item in ipairs(items) do
				local on = item.value == r.value
				item.tick.node.Visible = on
				paint(item.caption, on and "hi" or "text", "TextColor3")
				if on then selected.Text = item.name end
			end
		end
		hit(base, 0, 0, 210, 32, function()
			if opened == r then closeDrop() return end
			if #items == 0 then return end
			closeDrop()
			opened = r
			resize(r, r.base + height + 10, true)
			tween(r.arrow.node, { Rotation = 180 })
			reflow(r.page, true)
			-- Once expanded, scroll the options into view.
			task.delay(0.24, function()
				if dead or opened ~= r then return end
				local view = r.page.view
				local top = r.node.AbsolutePosition.Y - view.AbsolutePosition.Y
				local bottom = top + r.node.AbsoluteSize.Y - view.AbsoluteSize.Y
				local delta = top < 0 and top or math.max(0, bottom)
				if delta ~= 0 then
					local y = math.max(0, view.CanvasPosition.Y + delta / scale.Scale)
					tween(view, { CanvasPosition = Vector2.new(0, y) })
				end
			end)
		end)
	end

	-- Shows a value; clicking cycles through options when there are any.
	function builders.pill(r)
		local base = field(r, 172)
		local caption = label(base, 8, 0, 156, 32, "", 13, "hi", BOLD, CENTER)
		local items = parseOptions(r.spec.options)
		r.render = function()
			local text = r.value == nil and "-" or tostring(r.value)
			for _, item in ipairs(items) do
				if item.value == r.value then text = item.name end
			end
			caption.Text = text
		end
		if #items > 0 then
			hit(base, 0, 0, 172, 32, function()
				local nextIndex = 1
				for i, item in ipairs(items) do
					if item.value == r.value then nextIndex = i % #items + 1 end
				end
				r.change(items[nextIndex].value)
			end)
		end
	end

	function builders.button(r)
		local w = 150
		local face = box(r.card, IW - 18 - w, r.mid - 17, w, 34, 9, "accent")
		local glow = border(face, "hi", 0.5)
		local caption = label(face, 8, 0, w - 16, 34, "", 13, "ink", BOLD, CENTER)
		local pad = frame(face, 0, 0, w, 34, 9, "TextButton")
		pad.Text = ""
		pad.AutoButtonColor = false
		local function look(key, transparency)
			paint(face, key, nil, true)
			tween(glow, { Transparency = transparency }, 0.12)
		end
		pad.MouseEnter:Connect(function() look("hi", 0) end)
		pad.MouseLeave:Connect(function() look("accent", 0.5) end)
		pad.InputBegan:Connect(function(i) if isPointer(i) then look("accent", 0) end end)
		pad.InputEnded:Connect(function(i) if isPointer(i) then look("accent", 0.5) end end)
		pad.Activated:Connect(function() fire(r.spec.onClick) end)
		r.normalize = function(v) return v == nil and "Run" or v end
		r.render = function() caption.Text = tostring(r.value) end
	end

	function builders.keybind(r)
		local base = field(r, 130)
		local line = border(base, "accent", 1)
		local caption = label(base, 8, 0, 114, 32, "", 13, "hi", BOLD, CENTER)
		r.normalize = function(v)
			if typeof(v) == "EnumItem" then return v.Name end
			return tostring(v or "Unbound")
		end
		r.render = function()
			local waiting = capture == r
			caption.Text = waiting and "Press a key" or tostring(r.value)
			line.Transparency = waiting and 0 or 1
		end
		r.captureTarget = hit(base, 0, 0, 130, 32, function()
			if capture == r then cancelCapture() return end
			cancelCapture()
			capture = r
			r.render()
		end)
	end

	function builders.theme(r)
		swatches(r.card, IW - 18 - 86, r.mid - 11)
		r.render = function() end
	end

	local function buildSection(r)
		local g = r.node
		r.content, r.matches = 0, 0
		r.page.group = r
		box(g, 2, 11, 3, 14, 2, "accent")
		local caption = string.upper(r.name)
		local bounds = TextService:GetTextSize(caption, 12, BOLD, Vector2.new(10000, HEAD))
		local textWidth = math.min(CW - 130, math.ceil(bounds.X) + 6)
		label(g, 14, 0, textWidth, HEAD, caption, 12, "text", BOLD)
		r.count = label(g, 18 + textWidth, 0, 30, HEAD, "", 11, "muted")
		local x = textWidth + 44
		box(g, x, 18, math.max(0, CW - x - 34), 1, nil, "line")
		r.arrow = icon(g, "down", CW - 22, 12, 12, "muted")
		r.stack = frame(g, 0, HEAD, CW, 0)
		r.stack.AutomaticSize = Enum.AutomaticSize.Y
		make("UIListLayout", r.stack, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, GAP) })
		r.normalize = function(v) return v ~= false end
		r.render = function() reflow(r.page, true) end
		hit(g, 0, 2, CW, HEAD - 4, function()
			closeDrop()
			if search.Text ~= "" then search.Text = "" end
			r.change(not r.value)
		end)
	end

	-- Space kept free on the right of a card for its control.
	local reserved = {
		toggle = 96, keybind = 180, button = 200, pill = 222, dropdown = 260, slider = 270, range = 270, theme = 140,
	}

	local function buildCard(r)
		local desc = tostring(r.spec.description or "")
		local width = IW - reserved[r.kind]
		local descHeight = 0
		if desc ~= "" then descHeight = math.min(44, textHeight(desc, 12, REGULAR, width - 8) + 2) end
		local inner = math.max(56, desc ~= "" and 40 + descHeight or 0)
		r.base = inner + 4
		r.mid = math.floor(inner / 2)
		resize(r, r.base, false)

		-- The card is inset so the row's clipping never cuts its stroke.
		r.card = box(r.node, 2, 2, 0, 0, 10, "card")
		r.card.Size = dim(1, -4, 1, -4)
		r.card.ClipsDescendants = true
		local line = border(r.card, "line", 0.2)
		local over = false
		r.repaint = function()
			local on = r.kind == "toggle" and r.value == true
			paint(r.card, on and "tint" or over and "hover" or "card", nil, true)
			paint(line, (on or over) and "accent" or "line", "Color", true)
			tween(line, { Transparency = (on or over) and 0.6 or 0.2 })
		end
		r.card.MouseEnter:Connect(function() over = true r.repaint() end)
		r.card.MouseLeave:Connect(function() over = false r.repaint() end)

		label(r.card, 18, desc == "" and r.mid - 10 or 9, width - 8, 20, r.name, 14, "text", MEDIUM)
		if desc ~= "" then
			local d = label(r.card, 18, 30, width - 8, descHeight, desc, 12, "muted")
			d.TextWrapped = true
			d.TextYAlignment = Enum.TextYAlignment.Top
		end
		builders[r.kind](r)
	end

	local function addControl(id, spec)
		local page = all[id]
		if not page then return nil, "unknown page " .. tostring(id) end
		if type(spec) ~= "table" then return nil, "missing control spec" end
		local kind = spec.type
		if kind ~= "section" and not (kind and builders[kind]) then
			return nil, "unknown control type " .. tostring(kind)
		end

		local r = { page = page, spec = spec, kind = kind, name = tostring(spec.label or spec.id or kind) }
		r.haystack = string.lower(r.name .. " " .. tostring(spec.description or ""))
		if kind ~= "section" and not spec.noSection then r.group = page.group end
		r.height = HEAD
		r.node = frame(r.group and r.group.stack or page.view, 0, 0, CW, HEAD)
		r.node.ClipsDescendants = true
		table.insert(page.rows, r)
		r.node.LayoutOrder = #page.rows

		local function getValue()
			if kind == "range" then return { r.value[1], r.value[2] } end
			return r.value
		end
		r.change = function(v)
			if dead or r.removed then return end
			if kind == "theme" then setTheme(v) return end
			if r.normalize then v = r.normalize(v) end
			if kind == "range" then
				if r.value[1] == v[1] and r.value[2] == v[2] then return end
			elseif v == r.value then
				return
			end
			r.value = v
			r.render()
			if kind == "toggle" then updateBadge(page) end
			if kind == "keybind" and sheetMode == "keys" then refreshSheet() end
			fire(spec.onChange, getValue())
			if kind == "toggle" then
				if v then fire(spec.onEnable) else fire(spec.onDisable) end
			end
		end

		if kind == "section" then buildSection(r) else buildCard(r) end

		-- Initial value: shown, but callbacks are not fired.
		local value = spec.value
		if value == nil then value = spec.default end
		if kind == "theme" then
			setTheme(value, r)
			value = theme
		elseif r.normalize then
			value = r.normalize(value)
		end
		r.value = value
		if kind ~= "section" then r.render() end
		if kind == "toggle" then updateBadge(page) end
		if kind == "keybind" and sheetMode == "keys" then refreshSheet() end
		queueReflow(page)

		local handle = { id = spec.id, getValue = getValue }
		function handle:setValue(v) r.change(v) end
		return handle
	end

	local function clearPage(id)
		local p = all[id]
		if not p then return end
		if opened and opened.page == p then opened = nil end
		if capture and capture.page == p then capture = nil end
		if drag and drag.row and drag.row.page == p then stopDrag() end
		for _, r in ipairs(p.rows) do r.removed = true end
		for _, r in ipairs(p.rows) do
			if not r.group then r.node:Destroy() end -- grouped rows go with their section
		end
		p.rows = {}
		p.group = nil
		p.view.CanvasPosition = Vector2.new(0, 0)
		purge()
		updateBadge(p)
		queueReflow(p)
		if sheetMode == "keys" then refreshSheet() end
	end

	-- Window placement -------------------------------------------------------
	-- offset is the window center relative to the screen center, in screen pixels.
	local offset = Vector2.new(0, 0)
	local motions = {}
	local userScale = math.clamp(tonumber(_G.RB_UI_SCALE) or 0.85, 0.35, 1.25)

	local function screenScale()
		local size = root.AbsoluteSize
		return math.min(size.X / (W + 24), size.Y / (H + 24))
	end

	local function fit(animate)
		local size = root.AbsoluteSize
		if dead or size.X <= 0 or size.Y <= 0 then return end
		local s = math.min(userScale, screenScale())
		local height = minimized and TOP or H
		scale.Scale = s
		local dx = math.max(0, (size.X - W * s) / 2)
		local dy = math.max(0, (size.Y - height * s) / 2)
		offset = Vector2.new(math.clamp(offset.X, -dx, dx), math.clamp(offset.Y, -dy, dy))
		for _, m in ipairs(motions) do m:Cancel() end
		motions = {}
		local targets = {
			{ anchor, "Position", dim(0.5, offset.X, 0.5, offset.Y) },
			{ shell, "Size", px(W, height) },
			{ rail, "Size", px(RAIL, height - PAD * 2) },
		}
		for _, t in ipairs(targets) do
			if animate == true then
				table.insert(motions, tween(t[1], { [t[2]] = t[3] }, 0.23))
			else
				t[1][t[2]] = t[3]
			end
		end
	end

	local function grab(i)
		local origin, initial = i.Position, offset
		startDrag(i, function(pos)
			offset = initial + Vector2.new(pos.X - origin.X, pos.Y - origin.Y)
			fit(false)
		end)
	end
	for _, area in ipairs({ frame(header, 0, 0, 416, TOP), frame(rail, 0, 0, RAIL, 64) }) do
		area.Active = true
		area.ZIndex = 4
		area.InputBegan:Connect(grab)
	end

	-- Corner grip: resizes the whole panel (kept in _G.RB_UI_SCALE across reloads).
	local grip = frame(win, W - 36, H - 40, 26, 26)
	icon(grip, "grip", 5, 5, 16, "muted")
	hit(grip, 0, 0, 26, 26).InputBegan:Connect(function(i)
		local origin, initial = i.Position, math.min(userScale, screenScale())
		startDrag(i, function(pos)
			local delta = (pos.X - origin.X) + (pos.Y - origin.Y)
			if delta == 0 then return end
			local top = math.max(0.4, math.min(1.25, screenScale()))
			userScale = math.clamp(initial + delta / 1100, 0.4, top)
			_G.RB_UI_SCALE = userScale
			fit(false)
		end)
	end)

	root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() fit(false) end)
	fit(false)

	-- Minimize, hide and close -----------------------------------------------
	local minTool
	local function setMinimized(value)
		if minimized == value then return end
		dismiss()
		stopDrag()
		minimized = value
		-- Keep the top edge where it is.
		local shift = (H - TOP) * scale.Scale / 2
		offset = offset + Vector2.new(0, value and -shift or shift)
		body.Visible = not value
		footer.Visible = not value
		grip.Visible = not value
		railBody.Visible = not value
		minTool.glyph.node:Destroy()
		minTool.glyph = icon(minTool.holder, value and "plus" or "minus", 6, 6, 16, "muted")
		purge()
		fit(true)
	end
	expand = function() setMinimized(false) end

	-- Small button that brings a hidden panel back (for touch screens).
	local launcher = box(root, 0, 0, 46, 46, 14, "panel")
	launcher.Position = dim(0, 14, 0.5, -23)
	launcher.Visible = false
	border(launcher, "accent", 0.3)
	icon(launcher, "flame", 12, 12, 22, "hi")

	local function setHidden(value)
		if value then
			dismiss()
			stopDrag()
			search:ReleaseFocus()
		end
		hidden = value
		anchor.Visible = not value
		launcher.Visible = value
		if not value then
			gui.Enabled = true
			fit(false)
		end
	end
	hit(launcher, 0, 0, 46, 46, function() setHidden(false) end)

	minTool = tool(header, "minus", 644, 16, "Minimize or expand", function() setMinimized(not minimized) end)
	tool(header, "hide", 676, 16, "Hide panel (RightShift)", function() setHidden(true) end)
	tool(header, "close", 708, 16, "Close and unload everything", function()
		if type(api.onClose) == "function" then fire(api.onClose) else setHidden(true) end
	end)

	-- Global input -----------------------------------------------------------
	listen(Input.InputBegan, function(i)
		if dead or not gui.Enabled then return end
		if isPointer(i) then
			if opened and not inside(opened.node, i.Position, opened.page.view) then closeDrop() end
			if capture and not inside(capture.captureTarget, i.Position, capture.page.view) then cancelCapture() end
		elseif i.UserInputType == Enum.UserInputType.Keyboard and not Input:GetFocusedTextBox() then
			local key = i.KeyCode
			if key == Enum.KeyCode.Escape then
				if not hidden then dismiss() end
			elseif capture and key ~= Enum.KeyCode.Unknown then
				local row = capture
				cancelCapture()
				row.change(key == Enum.KeyCode.Backspace and "Unbound" or key.Name)
			elseif key == TOGGLE_KEY then
				setHidden(not hidden)
			end
		end
	end)
	listen(Input.InputChanged, function(i)
		if not drag then return end
		if i == drag.input or (drag.input.UserInputType == Enum.UserInputType.MouseButton1
			and i.UserInputType == Enum.UserInputType.MouseMovement) then
			drag.move(i.Position)
		end
	end)
	listen(Input.InputEnded, function(i)
		if drag and (i == drag.input or (i.UserInputType == Enum.UserInputType.MouseButton1
			and drag.input.UserInputType == i.UserInputType)) then
			stopDrag()
		end
	end)
	listen(Input.WindowFocusReleased, stopDrag)

	local function cleanup()
		if dead then return end
		dead = true
		drag, opened, capture, current, sheetMode = nil, nil, nil, nil, nil
		for _, c in ipairs(connections) do c:Disconnect() end
		for _, a in ipairs(loops) do a:Cancel() end
		for _, m in ipairs(motions) do m:Cancel() end
		connections, loops, motions = {}, {}, {}
		bindings, themeRings, all, order, logs = {}, {}, {}, {}, {}
	end
	gui.Destroying:Connect(cleanup)

	for _, info in ipairs(PAGES) do addPage(info[1], { description = info[2] }) end

	-- Controller: supports both ui:method(...) and ui.method(...).
	local function expose(name, fn)
		api[name] = function(first, ...)
			if dead then return end
			if first == api then return fn(...) end
			return fn(first, ...)
		end
	end
	expose("addPage", addPage)
	expose("setPage", setPage)
	expose("addControl", addControl)
	expose("clearPage", clearPage)
	expose("setStatus", function(text) status.Text = tostring(text or "") end)
	expose("setStats", function(text) stats.Text = tostring(text or "") end)
	expose("setSearch", function(text) search.Text = tostring(text or "") end)
	expose("addLog", function(line)
		local text = tostring(line)
		table.insert(logs, text)
		if #logs > MAX_LOGS then table.remove(logs, 1) end
		lastLog.Text = (string.gsub(text, "%s+", " "))
		if sheetMode == "log" then refreshSheet() end
	end)
	expose("show", function() setHidden(false) end)
	expose("hide", function() setHidden(true) end)
	expose("destroy", function()
		cleanup()
		gui:Destroy()
	end)
	api.gui = gui
	api.window = win
	return api
end

return Panel
