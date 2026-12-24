-- Require from a LocalScript and pass a PlayerGui to BuildGui.
local TweenService = game:GetService("TweenService")
local Input = game:GetService("UserInputService")

local Panel = {}
local W, H, HEADER = 526, 480, 78
local tabs = { "FARM", "COMBAT", "PLAYER", "MISC" }
local rgb, px, rel = Color3.fromRGB, UDim2.fromOffset, UDim2.fromScale
local ivory, muted = rgb(255, 237, 215), rgb(192, 158, 155)
local flame, gold, wine = rgb(255, 68, 53), rgb(255, 179, 104), rgb(105, 32, 40)
local black, card = rgb(13, 9, 13), rgb(33, 17, 23)
local bold = Enum.Font.GothamBold

local function make(class, parent, props)
    local obj = Instance.new(class)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function box(parent, name, position, size, color, radius, clickable)
    local obj = make(clickable and "TextButton" or "Frame", parent, {
        Name = name, Position = position, Size = size, BorderSizePixel = 0,
        BackgroundColor3 = color or black, BackgroundTransparency = color and 0 or 1,
    })
    if clickable then
        obj.AutoButtonColor = false
        obj.Text = ""
    end
    if radius then
        make("UICorner", obj, { CornerRadius = UDim.new(0, radius) })
    end
    return obj
end

local function outline(parent, color, transparency)
    return make("UIStroke", parent, {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = color, Transparency = transparency or 0, Thickness = 1,
    })
end

local function label(parent, value, position, size, fontSize, color, font, align)
    return make("TextLabel", parent, {
        Name = "Caption", Text = value, Position = position, Size = size,
        BackgroundTransparency = 1, TextSize = fontSize, TextColor3 = color,
        Font = font or Enum.Font.Gotham, TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = align or Enum.TextXAlignment.Left,
    })
end

local function animate(obj, seconds, props)
    local tween = TweenService:Create(obj, TweenInfo.new(seconds, Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local function button(parent, name, caption, position, size, base)
    local b = box(parent, name, position, size, base, 8, true)
    b.Text, b.TextSize, b.Font, b.TextColor3 = caption, 15, bold, ivory
    b.TextTruncate = Enum.TextTruncate.AtEnd
    outline(b, flame, 0.63)
    local scale = make("UIScale", b, { Scale = 1 })
    local hover = false
    local function paint()
        animate(b, 0.15, { BackgroundColor3 = hover and rgb(145, 34, 42) or base })
        animate(scale, 0.13, { Scale = 1 })
    end
    b.MouseEnter:Connect(function() hover = true paint() end)
    b.MouseLeave:Connect(function() hover = false paint() end)
    b.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            animate(scale, 0.08, { Scale = 0.975 })
            animate(b, 0.08, { BackgroundColor3 = rgb(189, 46, 40) })
        end
    end)
    b.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            paint()
        end
    end)
    return b
end

local function finite(value, fallback)
    local n = tonumber(value)
    if n and n > -math.huge and n < math.huge then return n end
    return fallback
end

local function invoke(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok then warn("[Dragon Panel]", err) end
end

function Panel.BuildGui(parent)
    assert(typeof(parent) == "Instance", "BuildGui expects a GUI parent")
    local gui = make("ScreenGui", parent, {
        Name = "DragonPanel", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    local api = { gui = gui }
    local alive, minimized, moved = true, false, false
    local pages, tabButtons, loops, connections = {}, {}, {}, {}
    local selected, drag = "FARM", nil
    local window = box(gui, "Obsidian", px(0, 0), px(W, HEADER), black, 15)
    window.Active, window.ClipsDescendants = true, true
    outline(window, rgb(173, 53, 48))
    local scale = make("UIScale", window, { Scale = 1 })
    local function place(x, y)
        local view = gui.AbsoluteSize
        local width, height = W * scale.Scale, H * scale.Scale
        window.Position = px(math.clamp(x, 0, math.max(0, view.X - width)),
            math.clamp(y, 0, math.max(0, view.Y - height)))
    end
    local function fit()
        local view = gui.AbsoluteSize
        if view.X <= 0 or view.Y <= 0 then return end
        scale.Scale = math.clamp(math.min((view.X - 16) / W, (view.Y - 16) / H), 0.05, 1)
        if moved then
            place(window.Position.X.Offset, window.Position.Y.Offset)
        else
            place((view.X - W * scale.Scale) / 2, (view.Y - H * scale.Scale) / 2)
        end
    end
    gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
    fit()

    -- Only the gradient rotates. Both clipping ancestors stay axis-aligned.
    local fx = box(window, "Embers", px(3, 3), px(W - 6, H - 6))
    fx.ClipsDescendants = true
    local function loop(obj, seconds, props, reverse)
        local t = TweenService:Create(obj, TweenInfo.new(seconds, Enum.EasingStyle.Linear,
            Enum.EasingDirection.InOut, -1, reverse or false), props)
        table.insert(loops, t)
        t:Play()
    end
    local band = box(fx, "Firelight", rel(0, 0), rel(1, 1), rgb(173, 20, 22), 13)
    local keys = {}
    for i, opacity in ipairs({ 0, 0.18, 0.03, 0.32, 0.04, 0.13, 0, 0.23, 0 }) do
        keys[i] = NumberSequenceKeypoint.new((i - 1) / 8, 1 - opacity)
    end
    local gradient = make("UIGradient", band, {
        Rotation = 34, Transparency = NumberSequence.new(keys), Offset = Vector2.new(-0.32, 0),
    })
    loop(gradient, 8, { Offset = Vector2.new(0.32, 0) }, true)
    local rng = Random.new()
    for i = 1, 30 do
        local x, y = rng:NextInteger(12, W - 20), rng:NextInteger(90, H + 40)
        local spark = box(fx, "Spark", px(x, y), px(2, rng:NextInteger(2, 5)),
            i % 3 == 0 and gold or flame, 2)
        spark.BackgroundTransparency = 0.35
        loop(spark, rng:NextNumber(4, 9), {
            Position = px(x + rng:NextInteger(-30, 30), -8), BackgroundTransparency = 1,
        })
    end

    local header = box(window, "DragHandle", px(0, 0), px(W - 100, HEADER))
    header.Active = true
    local crest = box(header, "Dragon", px(16, 12), px(54, 54), rgb(66, 15, 22), 27)
    outline(crest, gold, 0.35)
    label(crest, "🐉", px(0, 0), rel(1, 1), 35, ivory, bold, Enum.TextXAlignment.Center)
    label(header, "DRAGONFALL", px(84, 10), px(320, 34), 26, ivory, Enum.Font.Antique)
    label(header, "✦   ORDER OF THE CRIMSON FLAME", px(85, 42), px(330, 20), 11, gold, bold)
    local minimize = button(window, "Minimize", "−", px(W - 92, 21), px(34, 34), card)
    local close = button(window, "Close", "×", px(W - 49, 21), px(34, 34), wine)
    minimize.TextSize, close.TextSize = 21, 21
    local body = box(window, "Body", px(0, HEADER), px(W, H - HEADER))
    local bar = box(body, "Tabs", px(16, 0), px(W - 32, 40), rgb(22, 11, 16), 8)
    local line = box(bar, "Underline", px(12, 37), UDim2.new(0.25, -24, 0, 3), flame, 2)
    line.ZIndex = 2
    outline(line, flame, 0.6)
    local section = label(body, "", px(20, 44), px(W - 40, 30), 12, gold, bold)
    local footer = box(body, "Chronicle", px(16, 334), px(W - 32, 56), black, 8)
    footer.BackgroundTransparency = 0.16
    outline(footer, wine, 0.4)
    local status = label(footer, "Ready", px(13, 4), px(W - 58, 23), 13, gold, bold)
    local log = label(footer, "", px(13, 27), px(W - 58, 22), 12, muted, Enum.Font.Code)
    local history = {}
    api.logs = history

    local function selectTab(name, index)
        selected, drag = name, nil
        section.Text = "◆   " .. name .. "   /   CONTROLS"
        for key, page in pairs(pages) do
            page.Visible = key == name
            animate(tabButtons[key], 0.15, { TextColor3 = key == name and ivory or muted })
        end
        animate(line, 0.22, { Position = UDim2.new((index - 1) / 4, 12, 0, 37) })
    end
    for i, name in ipairs(tabs) do
        local b = box(bar, name, rel((i - 1) / 4, 0), rel(0.25, 1), nil, 8, true)
        tabButtons[name] = b
        b.Text, b.Font, b.TextSize, b.TextColor3 = name, bold, 13, muted
        b.BackgroundColor3 = wine
        b.MouseEnter:Connect(function()
            animate(b, 0.14, { BackgroundTransparency = 0.56, TextColor3 = ivory })
        end)
        b.MouseLeave:Connect(function()
            animate(b, 0.14, { BackgroundTransparency = 1, TextColor3 = selected == name and ivory or muted })
        end)
        b.Activated:Connect(function() selectTab(name, i) end)
        local page = make("ScrollingFrame", body, {
            Name = name, Position = px(16, 75), Size = px(W - 32, 248),
            BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
            CanvasSize = px(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
            ScrollBarImageColor3 = flame, ClipsDescendants = true,
        })
        pages[name] = page
        make("UIListLayout", page, { Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder })
        make("UIPadding", page, { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9) })
    end
    selectTab("FARM", 1)

    -- A single captured pointer serves every slider and the title bar.
    local function capture(input, owner, update)
        local touch = input.UserInputType == Enum.UserInputType.Touch
        if drag or (not touch and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
        drag = { input = input, touch = touch, owner = owner, update = update }
        update(input.Position)
    end
    header.InputBegan:Connect(function(input)
        local start, origin = input.Position, window.Position
        capture(input, header, function(pos)
            moved = true
            place(origin.X.Offset + pos.X - start.X, origin.Y.Offset + pos.Y - start.Y)
        end)
    end)
    connections[1] = Input.InputChanged:Connect(function(input)
        if drag and (input == drag.input or (not drag.touch
            and input.UserInputType == Enum.UserInputType.MouseMovement)) then
            if drag.owner:IsDescendantOf(gui) then drag.update(input.Position) else drag = nil end
        end
    end)
    connections[2] = Input.InputEnded:Connect(function(input)
        if drag and (input == drag.input or (not drag.touch
            and input.UserInputType == Enum.UserInputType.MouseButton1)) then drag = nil end
    end)
    connections[3] = Input.WindowFocusReleased:Connect(function() drag = nil end)
    gui.Destroying:Connect(function()
        alive, drag = false, nil
        for _, c in ipairs(connections) do c:Disconnect() end
        for _, t in ipairs(loops) do t:Cancel() end
        if _G.PANEL == api then _G.PANEL = nil end
    end)
    close.Activated:Connect(function() gui:Destroy() end)
    minimize.Activated:Connect(function()
        minimized, drag = not minimized, nil
        minimize.Text = minimized and "+" or "−"
        body.Visible = not minimized
        animate(window, 0.22, { Size = px(W, minimized and HEADER or H) })
    end)

    local function pageFor(tab)
        return type(tab) == "string" and pages[string.upper(tab)] or nil
    end
    local function rowFor(page, spec, height)
        local row = box(page, tostring(spec.id or "Control"), px(0, 0),
            UDim2.new(1, 0, 0, height), card, 9)
        row.BackgroundTransparency = 0.12
        outline(row, wine, 0.35)
        label(row, tostring(spec.label or spec.id or "Control"), px(14, 0),
            UDim2.new(1, -115, 0, math.min(height, 42)), 14, ivory, bold)
        return row
    end
    local methods = {}
    function methods.addToggle(tab, spec)
        local page = pageFor(tab)
        if not page or type(spec) ~= "table" then return end
        local row = rowFor(page, spec, 42)
        local switch = box(row, "Switch", UDim2.new(1, -65, 0, 10), px(50, 22), black, 11)
        local halo = outline(switch, flame)
        halo.Thickness = 3
        local knob = box(switch, "Knob", px(3, 3), px(16, 16), ivory, 8)
        local hit = box(row, "Toggle", px(0, 0), rel(1, 1), nil, nil, true)
        local on = spec.value
        if on == nil then on = spec.default end
        on = on == true
        local function paint()
            row:SetAttribute("Value", on)
            animate(switch, 0.18, { BackgroundColor3 = on and rgb(199, 34, 39) or rgb(65, 46, 51) })
            animate(halo, 0.18, { Transparency = on and 0.57 or 1 })
            animate(knob, 0.18, { Position = px(on and 31 or 3, 3), BackgroundColor3 = on and ivory or muted })
        end
        paint()
        hit.Activated:Connect(function()
            on = not on
            paint()
            local state = on
            if state then invoke(spec.onEnable) else invoke(spec.onDisable) end
            invoke(spec.onChange, state)
        end)
        return row
    end

    function methods.addSlider(tab, spec)
        local page = pageFor(tab)
        if not page or type(spec) ~= "table" then return end
        local low, high = finite(spec.min, 0), finite(spec.max, 100)
        if high < low then low, high = high, low end
        local step = finite(spec.step, 1)
        if step <= 0 then step = 1 end
        local span = high - low
        local row = rowFor(page, spec, 70)
        local readout = label(row, "", UDim2.new(1, -107, 0, 0), px(93, 42), 14, gold, bold,
            Enum.TextXAlignment.Right)
        local track = box(row, "Track", px(18, 48), UDim2.new(1, -36, 0, 6), rgb(74, 42, 48), 3)
        local fill = box(track, "Fill", px(0, 0), rel(0, 1), flame, 3)
        local knob = box(track, "Knob", px(0, 0), px(14, 14), ivory, 7)
        knob.AnchorPoint = Vector2.new(0.5, 0.5)
        outline(knob, flame)
        local hit = box(row, "Drag", px(6, 33), UDim2.new(1, -12, 0, 36), nil, nil, true)
        local value
        local function set(raw, notify)
            raw = math.clamp(raw, low, high)
            local n = low + math.floor((raw - low) / step + 0.5) * step
            if raw == high or math.abs(high - raw) < math.abs(n - raw) then n = high end
            n = math.clamp(n, low, high)
            if n == value then return end
            value = n
            local ratio = span > 0 and (n - low) / span or 0
            fill.Size, knob.Position = rel(ratio, 1), rel(ratio, 0.5)
            readout.Text = string.format("%.10g", n)
            row:SetAttribute("Value", n)
            if notify then invoke(spec.onChange, n) end
        end
        set(finite(spec.value, finite(spec.default, low)), false)
        hit.InputBegan:Connect(function(input)
            capture(input, row, function(pos)
                local fraction = (pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X)
                set(low + span * math.clamp(fraction, 0, 1), true)
            end)
        end)
        return row
    end

    function methods.addButton(tab, spec)
        local page = pageFor(tab)
        if not page or type(spec) ~= "table" then return end
        local b = button(page, tostring(spec.id or "Action"), tostring(spec.label or spec.id or "Action"),
            px(0, 0), UDim2.new(1, 0, 0, 42), rgb(91, 22, 31))
        b.Activated:Connect(function() invoke(spec.onClick) end)
        return b
    end
    function methods.clearTab(tab)
        local page = pageFor(tab)
        if not page then return end
        if drag and drag.owner:IsDescendantOf(page) then drag = nil end
        for _, child in ipairs(page:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        page.CanvasPosition = Vector2.new(0, 0)
    end
    function methods.setStatus(text)
        status.Text = tostring(text or "")
    end
    function methods.addLog(lineText)
        local entry = tostring(lineText or "")
        if #history >= 100 then table.remove(history, 1) end
        table.insert(history, entry)
        log.Text = "> " .. entry
    end
    -- Both panel.addToggle(...) and panel:addToggle(...) are supported.
    for name, fn in pairs(methods) do
        api[name] = function(first, ...)
            if not alive then return end
            local ok, result
            if first == api then ok, result = pcall(fn, ...)
            else ok, result = pcall(fn, first, ...) end
            if ok then return result end
            warn("[Dragon Panel]", name, result)
        end
    end
    _G.PANEL = api
    animate(window, 0.32, { Size = px(W, H) })
    return api
end

return Panel
