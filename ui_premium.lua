-- ModuleScript, client only. Example in a LocalScript:
-- local ui = require(script.Parent.ui_premium).BuildGui(game.Players.LocalPlayer.PlayerGui)
-- ui:addPage("display", {label = "Display", icon = "eye"})
-- ui:addControl("display", {type = "toggle", label = "Bloom", onChange = print})
-- ui:addControl("display", {type = "theme", label = "Appearance"})
--
-- Use colon calls. The first page is selected automatically. A section owns
-- subsequent rows until the next section (set section=false to opt a row out).
-- A section's boolean is its expanded state. A range returns a table such as
-- {minValue = 3, maxValue = 4.5}. A dropdown returns its option's value.
-- addControl returns a handle with :getValue(), :setValue(v) and .frame.
-- Initialization is silent. Changes call onChange, then toggle hooks if applicable.
-- Buttons call onClick. Keybinds and pills display values without binding input.
-- Click the status strip to view recent logs. Close hides the panel. Use :show()
-- to reopen it, or :destroy() to release the GUI and its input connections.

local TweenService = game:GetService("TweenService")
local Input = game:GetService("UserInputService")
local Panel = {}
local rgb, xy, pos = Color3.fromRGB, UDim2.fromOffset, UDim2.new
local bold, normal = Enum.Font.GothamBold, Enum.Font.Gotham
local themes = {
    Ember = {
        base = rgb(10,6,7), side = rgb(16,9,10), card = rgb(27,14,15),
        field = rgb(42,20,20), hover = rgb(66,26,22), edge = rgb(92,38,30),
        text = rgb(245,231,214), sub = rgb(178,142,128), accent = rgb(198,32,24),
        tint = rgb(86,24,20), bright = rgb(255,146,58),
    },
    Blood = {
        base = rgb(6,3,4), side = rgb(12,6,7), card = rgb(22,10,11),
        field = rgb(38,16,17), hover = rgb(70,20,18), edge = rgb(110,36,28),
        text = rgb(255,240,224), sub = rgb(170,130,118), accent = rgb(160,18,16),
        tint = rgb(72,16,14), bright = rgb(255,96,44),
    },
    Ash = {
        base = rgb(10,9,9), side = rgb(16,14,14), card = rgb(26,22,22),
        field = rgb(38,32,32), hover = rgb(58,46,44), edge = rgb(90,70,64),
        text = rgb(248,242,234), sub = rgb(170,158,148), accent = rgb(180,86,30),
        tint = rgb(70,42,24), bright = rgb(255,182,84),
    },
}
local white = rgb(255,255,255)

local function make(class, parent, props)
    local obj = Instance.new(class)
    for key, value in pairs(props or {}) do obj[key] = value end
    obj.Parent = parent
    return obj
end

local function animate(obj, props, duration)
    local tween = TweenService:Create(obj, TweenInfo.new(duration or 0.15, Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local function round(obj, radius)
    return make("UICorner", obj, {CornerRadius = UDim.new(0, radius)})
end

local function call(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, err = pcall(fn, ...)
    if not ok then warn("[Premium] " .. tostring(err)) end
end

local function pointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function number(v, fallback)
    local n = tonumber(v)
    if n and n == n and math.abs(n) < math.huge then return n end
    return fallback
end

function Panel.BuildGui(parent)
    local gui = make("ScreenGui", parent, {
        Name = "PremiumSettings", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    local api = {gui = gui}
    local pages, current, drag, popup = {}, nil, nil, nil
    local palette, themeName = themes.Ember, "Ember"
    local bindings, themeRows, logs = {}, {}, {}
    local compact, minimized, dead = false, false, false
    local W, H = 890, 584
    local function bind(obj, prop, token, smooth)
        if not bindings[obj] then
            bindings[obj] = {}
            obj.Destroying:Connect(function() bindings[obj] = nil end)
        end
        bindings[obj][prop] = token
        local color = palette[token] or token
        if smooth then animate(obj, {[prop] = color}) else obj[prop] = color end
        return obj
    end
    local function box(parentObj, name, at, size, token, radius, class)
        local o = make(class or "Frame", parentObj, {
            Name = name, Position = at, Size = size, BorderSizePixel = 0,
            BackgroundTransparency = token and 0 or 1,
        })
        if token then bind(o, "BackgroundColor3", token) end
        if radius then round(o, radius) end
        return o
    end
    local function outline(obj, token)
        return bind(make("UIStroke", obj, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Thickness = 1, Transparency = 0.32}), "Color", token or "edge")
    end
    local function label(parentObj, str, at, size, fontSize, token, heavy, alignment)
        local o = box(parentObj, "Label", at, size, nil, nil, "TextLabel")
        o.Text, o.Font, o.TextSize = tostring(str), heavy and bold or normal, fontSize
        o.TextXAlignment = alignment or Enum.TextXAlignment.Left
        o.TextTruncate = Enum.TextTruncate.AtEnd
        return bind(o, "TextColor3", token or "text")
    end
    local center, right = Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
    local full = UDim2.fromScale(1,1)
    local function button(parentObj, name, at, size, token, radius, fn)
        local b = box(parentObj, name, at, size, token, radius, "TextButton")
        b.Text, b.AutoButtonColor = "", false
        if fn then b.Activated:Connect(fn) end
        if token then
            local over, down = false, false
            local function paint()
                local base = b:GetAttribute("Base") or token
                bind(b, "BackgroundColor3", down and "accent" or (over and "hover" or base), true)
            end
            b.MouseEnter:Connect(function() over = true paint() end)
            b.MouseLeave:Connect(function() over, down = false,false paint() end)
            b.InputBegan:Connect(function(i) if pointer(i) then down = true paint() end end)
            b.InputEnded:Connect(function(i) if pointer(i) then down = false paint() end end)
            b:GetAttributeChangedSignal("Base"):Connect(paint)
        end
        return b
    end
    local function scroll(parentObj, at, size, gap)
        local s = box(parentObj, "List", at, size, nil, nil, "ScrollingFrame")
        s.CanvasSize, s.AutomaticCanvasSize = xy(0,0), Enum.AutomaticSize.Y
        s.ScrollingDirection, s.ScrollBarThickness = Enum.ScrollingDirection.Y, 3
        s.ClipsDescendants = true
        bind(s, "ScrollBarImageColor3", "edge")
        make("UIListLayout", s, {Padding = UDim.new(0,gap), SortOrder = Enum.SortOrder.LayoutOrder})
        make("UIPadding", s, {PaddingTop = UDim.new(0,2), PaddingLeft = UDim.new(0,2),
            PaddingBottom = UDim.new(0,6)})
        return s
    end

    -- Draw icons from rounded strokes in a 20 x 20 coordinate system.
    local function icon(parentObj, name, x, y, token)
        local root = box(parentObj, "Icon", xy(x,y), xy(20,20))
        local parts = {}
        local function line(a,b,c,d)
            local len = math.sqrt((c-a)^2 + (d-b)^2)
            local o = box(root,"Stroke",xy((a+c)/2,(b+d)/2),xy(len+1,2),token,1)
            o.AnchorPoint, o.Rotation = Vector2.new(.5,.5), math.deg(math.atan2(d-b,c-a))
            parts[o] = "BackgroundColor3"
        end
        local function ring(cx,cy,r)
            local s = outline(box(root,"Ring",xy(cx-r,cy-r),xy(2*r,2*r),nil,r),token)
            s.Transparency, s.Thickness = 0, 1.7
            parts[s] = "Color"
        end
        local function path(t)
            for k = 1,#t-3,2 do line(t[k],t[k+1],t[k+2],t[k+3]) end
        end
        if name == "target" then
            ring(10,10,7) ring(10,10,2)
            line(1,10,5,10) line(15,10,19,10) line(10,1,10,5) line(10,15,10,19)
        elseif name == "bolt" then path({12,1,3,12,9,12,8,19,17,8,11,8,12,1})
        elseif name == "eye" then path({1,10,5,5,10,4,15,5,19,10,15,15,10,16,5,15,1,10}) ring(10,10,3)
        elseif name == "layers" then path({1,7,10,2,19,7,10,12,1,7}) path({2,12,10,17,18,12})
        elseif name == "search" then ring(8,8,6) line(13,13,18,18)
        elseif name == "close" then line(4,4,16,16) line(4,16,16,4)
        elseif name == "expand" then path({3,9,3,3,9,3}) path({11,17,17,17,17,11})
        elseif name == "minus" then line(4,10,16,10)
        elseif name == "check" then path({3,10,8,15,17,5})
        elseif name == "down" then path({5,8,10,13,15,8})
        else
            ring(10,10,6) ring(10,10,2)
            for k = 1,8 do
                local a = k*math.pi/4
                local u,v = math.cos(a), math.sin(a)
                line(10+6*u,10+6*v,10+9*u,10+9*v)
            end
        end
        return function(color)
            for o,prop in pairs(parts) do bind(o,prop,color,true) end
        end, root
    end

    local viewport = box(gui,"Viewport",xy(0,0),full)
    local window = box(viewport,"Window",UDim2.fromScale(.5,.5),xy(W,H),"base",18)
    window.AnchorPoint, window.ClipsDescendants, window.Active = Vector2.new(.5,.5), true, true
    outline(window)
    local scale = make("UIScale",window)
    local quickPaint
    local function dismiss()
        quickPaint = nil
        if popup then popup:Destroy() popup = nil end
    end
    local function place(x,y)
        local size = viewport.AbsoluteSize
        local dx = math.min(size.X/2,W*scale.Scale/2)
        local dy = math.min(size.Y/2,(minimized and 70 or H)*scale.Scale/2)
        window.Position = xy(math.clamp(x,dx,size.X-dx),math.clamp(y,dy,size.Y-dy))
    end
    local function fit(opening)
        local size = viewport.AbsoluteSize
        if size.X <= 0 or size.Y <= 0 then return end
        local target = math.max(.01,math.min(compact and .84 or 1,(size.X-18)/W,(size.Y-18)/H))
        scale.Scale = target
        local p = window.Position
        place(p.X.Scale*size.X+p.X.Offset,p.Y.Scale*size.Y+p.Y.Offset)
        if opening then scale.Scale = target*.92 end
        animate(scale,{Scale = target},.24)
    end
    viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() dismiss() fit(false) end)

    local haze = box(window,"Ambient",xy(0,0),full)
    haze.ClipsDescendants = true
    for k=1,9 do
        local glow = box(haze,"Halo",xy(370-20*k,86-12*k),xy(40*k,24*k),"accent",180)
        glow.BackgroundTransparency = .985
        TweenService:Create(glow,TweenInfo.new(3+k*.1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
            {Position = xy(500-20*k,120-12*k)}):Play()
    end
    for k=1,26 do
        local dot = box(haze,"Dust",xy(210+(k*97)%650,90+(k*137)%440),xy(4,4),"bright",2)
        dot.BackgroundTransparency = .45
        TweenService:Create(dot,TweenInfo.new(2+k%5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
            {Position = dot.Position+xy(12,-36), BackgroundTransparency = .96}):Play()
    end
    local side = box(window,"Sidebar",xy(0,0),xy(204,H),"side",18)
    box(side,"Divider",xy(203,0),xy(1,H),"edge")
    local logo = box(side,"Emblem",xy(18,17),xy(36,36),"accent",11)
    label(logo,"🐉",xy(0,0),xy(36,36),24,"text",true,center)
    label(side,"Dragonforge",xy(63,13),xy(130,26),17,"text",true)
    label(side,"Order of the Crimson Flame",xy(63,37),xy(138,17),10,"sub")
    label(side,"WORKSPACE",xy(22,88),xy(160,18),11,"sub",true)
    local nav = scroll(side,xy(12,117),xy(182,397),5)
    local status = button(side,"Activity",xy(14,527),xy(175,40),"field",10)
    box(status,"Indicator",xy(13,17),xy(7,7),"bright",4)
    local statusText = label(status,"Ready",xy(29,0),xy(137,40),12,"text",true)
    local bar = box(window,"Header",xy(204,0),xy(686,70))
    local grip = box(window,"Drag",xy(0,0),xy(445,70))
    grip.ZIndex, grip.Active = 4,true
    bar.ZIndex = 3
    local title = label(bar,"Settings",xy(22,0),xy(226,70),18,"text",true)
    local searchBox = box(bar,"Search",xy(251,16),xy(245,38),"field",11)
    outline(searchBox)
    icon(searchBox,"search",11,9,"sub")
    local search = box(searchBox,"Input",xy(40,0),xy(195,38),nil,nil,"TextBox")
    search.Text, search.PlaceholderText, search.ClearTextOnFocus = "", "Search element", false
    search.Font, search.TextSize, search.TextXAlignment = normal,14,Enum.TextXAlignment.Left
    bind(search,"TextColor3","text") bind(search,"PlaceholderColor3","sub")
    local content = box(window,"Pages",xy(224,77),xy(650,450))
    local stats = label(window,"FPS  —        Ping  —        Position  —",xy(228,537),xy(638,36),12,"sub")
    box(window,"Rule",xy(225,531),xy(640,1),"edge")
    local function modal(name,x,y,w,h)
        dismiss()
        popup = box(window,"Overlay",xy(0,0),full)
        popup.ZIndex = 10
        button(popup,"Dismiss",xy(0,0),full,nil,nil,dismiss)
        local panel = box(popup,name,xy(x,y),xy(w,h),"card",12)
        panel.ZIndex = 2
        panel.Active, panel.ClipsDescendants = true,true
        outline(panel)
        panel.Size = xy(w,0)
        animate(panel,{Size = xy(w,h)},.17)
        return panel
    end
    status.Activated:Connect(function()
        local panel = modal("Activity",15,208,430,308)
        label(panel,"Activity",xy(16,8),xy(400,34),16,"text",true)
        local list = scroll(panel,xy(14,46),xy(406,250),6)
        if #logs == 0 then label(list,"No activity yet",xy(0,0),xy(380,30),13,"sub") end
        for i=#logs,1,-1 do
            local item = label(list,logs[i],xy(0,0),xy(388,22),13,"sub")
            item.TextWrapped, item.TextTruncate, item.AutomaticSize = true,Enum.TextTruncate.None,Enum.AutomaticSize.Y
            item.LayoutOrder = -i
        end
    end)

    local function setTheme(name, notify)
        if not themes[name] or themeName == name then return end
        themeName, palette = name, themes[name]
        for obj, props in pairs(bindings) do
            if obj.Parent then
                for prop, token in pairs(props) do bind(obj,prop,token,true) end
            end
        end
        for row in pairs(themeRows) do row.paint() end
        if quickPaint then quickPaint() end
        if notify then
            for row in pairs(themeRows) do call(row.spec.onChange,name) end
        end
    end
    local function themeButtons(parentObj,x,y)
        local buttons = {}
        for i,name in ipairs({"Ember","Blood","Ash"}) do
            local b = button(parentObj,name,xy(x+(i-1)*86,y),xy(81,32),"field",9,function()
                setTheme(name,true)
            end)
            label(b,name,xy(0,0),full,12,"text",true,center)
            buttons[name] = b
        end
        return function()
            for name,b in pairs(buttons) do
                b:SetAttribute("Base",name == themeName and "accent" or "field")
            end
        end
    end
    local function headerButton(name,x,fn)
        local b = button(bar,name,xy(x,18),xy(34,34),"side",10,fn)
        icon(b,name,7,7,"sub")
        return b
    end
    local function minimize(value)
        drag = nil
        dismiss()
        minimized = value
        side.Size = xy(204,value and 70 or H)
        nav.Visible, status.Visible, content.Visible, stats.Visible = not value,not value,not value,not value
        animate(window,{Size = xy(W,value and 70 or H)},.2)
        fit(false)
    end
    headerButton("gear",510,function()
        if minimized then minimize(false) end
        local panel = modal("Appearance",590,61,280,96)
        label(panel,"Appearance",xy(14,7),xy(250,30),14,"text",true)
        quickPaint = themeButtons(panel,14,46)
        quickPaint()
    end)
    headerButton("expand",548,function()
        if minimized then minimize(false) else compact = not compact fit(false) end
    end)
    headerButton("minus",586,function() minimize(not minimized) end)
    function api:hide()
        dismiss()
        drag, gui.Enabled = nil,false
    end
    function api:show()
        gui.Enabled = true
        minimize(false)
        fit(true)
    end
    headerButton("close",624,function() api:hide() end)
    grip.InputBegan:Connect(function(i)
        if not pointer(i) then return end
        local start, origin = i.Position, window.Position
        drag = {input = i, move = function(p)
            place(origin.X.Offset+p.X-start.X,origin.Y.Offset+p.Y-start.Y)
        end}
    end)
    local moved = Input.InputChanged:Connect(function(i)
        if drag and (i == drag.input or (drag.input.UserInputType == Enum.UserInputType.MouseButton1
            and i.UserInputType == Enum.UserInputType.MouseMovement)) then
            drag.move(i.Position)
        end
    end)
    local ended = Input.InputEnded:Connect(function(i)
        if drag and (i == drag.input or (i.UserInputType == Enum.UserInputType.MouseButton1
            and drag.input.UserInputType == i.UserInputType)) then drag = nil end
    end)
    gui.Destroying:Connect(function()
        dead, drag = true,nil
        moved:Disconnect()
        ended:Disconnect()
    end)
    function api:destroy()
        if not dead then gui:Destroy() end
    end
    function api:setStatus(text) statusText.Text = tostring(text or "") end
    function api:setStats(text) stats.Text = tostring(text or "") end
    function api:addLog(line)
        table.insert(logs,tostring(line))
        if #logs > 100 then table.remove(logs,1) end
    end
    local function filter()
        if not current then return end
        local q = string.lower(search.Text)
        local matches, first, count = {}, nil,0
        for _,row in ipairs(current.rows) do
            local hit = string.find(row.name:lower(),q,1,true) ~= nil
            local group = row.group
            if q ~= "" and group and group.name:lower():find(q,1,true) then hit = true end
            if hit and (q ~= "" or not group or group.value) then
                matches[row] = true
                if group then matches[group] = true end
                first, count = first or row.name,count+1
            end
        end
        for _,row in ipairs(current.rows) do row.frame.Visible = matches[row] == true end
        current.empty.Visible = count == 0
        current.empty.Text = q == "" and "No settings yet" or "No matching settings"
        title.Text = current.name .. ((q ~= "" and first) and ("  →  "..first) or "")
    end
    search:GetPropertyChangedSignal("Text"):Connect(function()
        dismiss()
        if current then current.list.CanvasPosition = Vector2.zero end
        filter()
    end)
    function api:setSearch(text) search.Text = tostring(text or "") end
    function api:setPage(id)
        local page = pages[id]
        if not page then return false end
        dismiss()
        drag, current = nil,page
        for _,p in pairs(pages) do
            local selected = p == page
            p.list.Visible, p.indicator.Visible = selected,selected
            p.nav:SetAttribute("Base",selected and "tint" or "side")
            p.tint(selected and "bright" or "sub")
            bind(p.caption,"TextColor3",selected and "text" or "sub",true)
        end
        filter()
        page.list.Position = xy(0,6)
        animate(page.list,{Position = xy(0,0)})
        return true
    end
    local pageCount = 0
    function api:addPage(id,info)
        if id == nil or pages[id] then return false end
        info = info or {}
        pageCount = pageCount+1
        local p = {name = tostring(info.label or id), rows = {}, ids = {}}
        pages[id] = p
        p.nav = button(nav,"Page",xy(0,0),xy(172,44),"side",11,function() api:setPage(id) end)
        p.nav.LayoutOrder = pageCount
        p.indicator = box(p.nav,"Active",xy(0,11),xy(3,22),"accent",2)
        p.tint = icon(p.nav,info.icon or "layers",14,12,"sub")
        p.caption = label(p.nav,p.name,xy(46,0),xy(118,44),14,"sub",true)
        p.list = scroll(content,xy(0,0),full,9)
        p.empty = label(p.list,"No settings yet",xy(0,0),xy(630,80),14,"sub",false,center)
        p.list.Visible, p.indicator.Visible = false,false
        if not current then self:setPage(id) end
        return true
    end
    function api:clearPage(id)
        local p = pages[id]
        if not p then return false end
        if p == current then dismiss() drag = nil end
        for _,row in ipairs(p.rows) do
            themeRows[row], row.removed = nil,true
            row.frame:Destroy()
        end
        p.rows, p.ids, p.group = {},{},nil
        p.list.CanvasPosition = Vector2.zero
        filter()
        return true
    end
    local widths = {toggle=90,slider=270,range=270,dropdown=218,pill=190,button=64,
        section=60,keybind=140,theme=278}
    local function same(a,b)
        return a.minValue == b.minValue and a.maxValue == b.maxValue
    end
    local function rangeCopy(v)
        return {minValue=v.minValue,maxValue=v.maxValue}
    end
    local function slider(row,dual)
        local spec, card = row.spec,row.frame
        local lo,hi = number(spec.min,0),number(spec.max,100)
        if hi < lo then lo,hi = hi,lo end
        local step = number(spec.step,1)
        if step <= 0 then step = 1 end
        local function snap(v, fallback)
            local n = math.clamp(number(v,fallback),lo,hi)
            if n == hi then return hi end
            return math.clamp(lo+math.floor((n-lo)/step+.5)*step,lo,hi)
        end
        row.normalize = function(v)
            if not dual then return snap(v,lo) end
            v = type(v) == "table" and v or {}
            local a = snap(v.minValue or v[1] or spec.minValue,lo)
            local b = snap(v.maxValue or v[2] or spec.maxValue,hi)
            return {minValue=math.min(a,b),maxValue=math.max(a,b)}
        end
        local places = dual and 1 or 0
        for _,n in ipairs({step,lo,hi}) do
            local frac = string.format("%.8f",n):gsub("0+$",""):match("%.(%d+)")
            places = math.max(places,frac and #frac or 0)
        end
        local function fmt(n) return string.format("%."..places.."f",n) end
        local readout = label(card,"",xy(380,9),xy(234,20),13,"bright",true,right)
        local hit = button(card,"Adjust",xy(374,28),xy(248,36))
        local track = box(hit,"Track",xy(8,15),xy(232,6),"edge",3)
        local fill = box(track,"Fill",xy(0,0),full,"accent",3)
        local function knob()
            local k = box(track,"Thumb",xy(0,0),xy(14,14),white,7)
            k.AnchorPoint = Vector2.new(.5,.5)
            outline(k,"accent")
            return k
        end
        local left, last = dual and knob(),knob()
        local function ratio(n) return hi == lo and 0 or (n-lo)/(hi-lo) end
        row.paint = function()
            local v = row.value
            local a,b = dual and ratio(v.minValue) or 0,ratio(dual and v.maxValue or v)
            fill.Position, fill.Size = UDim2.fromScale(a,0),UDim2.fromScale(b-a,1)
            if left then left.Position = UDim2.fromScale(a,.5) end
            last.Position = UDim2.fromScale(b,.5)
            readout.Text = dual and (fmt(v.minValue).." ↔ "..fmt(v.maxValue)) or fmt(v)
        end
        hit.InputBegan:Connect(function(i)
            if not pointer(i) then return end
            local function at(p)
                local f = math.clamp((p.X-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)
                return lo+(hi-lo)*f
            end
            local initial, pick = at(i.Position),nil
            if dual then
                local a,b = row.value.minValue,row.value.maxValue
                if a ~= b or initial ~= a then pick = initial < (a+b)/2 end
            end
            local function move(p)
                local n = at(p)
                if not dual then row:setValue(n) return end
                local a,b = row.value.minValue,row.value.maxValue
                if pick == nil then
                    if n == a then return end
                    pick = n < a
                end
                if pick then a = math.min(n,b) else b = math.max(n,a) end
                row:setValue({minValue=a,maxValue=b})
            end
            drag = {input=i,move=move}
            move(i.Position)
        end)
    end

    local function dropdown(row)
        local options = {}
        for _,item in ipairs(row.spec.options or {}) do
            local value,caption = item,item
            if type(item) == "table" then
                value,caption = item.value,item.label
                if value == nil then value = caption end
                if caption == nil then caption = value end
            end
            if value ~= nil then table.insert(options,{value=value,label=tostring(caption)}) end
        end
        local function find(v)
            for _,item in ipairs(options) do if item.value == v then return item end end
        end
        row.normalize = function(v)
            if find(v) then return v end
            if row.value ~= nil then return row.value end
            if options[1] then return options[1].value end
        end
        local field = button(row.frame,"Select",xy(422,17),xy(196,36),"field",12)
        outline(field)
        local caption = label(field,"",xy(13,0),xy(146,36),13,"text",true)
        icon(field,"down",165,8,"sub")
        row.paint = function()
            local item = find(row.value)
            caption.Text = item and item.label or "No options"
        end
        field.Activated:Connect(function()
            if #options == 0 then return end
            local offset = (field.AbsolutePosition-window.AbsolutePosition)/scale.Scale
            local h = math.min(6,#options)*38+12
            local y = offset.Y+42
            if y+h > H-10 then y = offset.Y-h-6 end
            local panel = modal("Options",offset.X-24,y,220,h)
            local list = scroll(panel,xy(4,3),xy(212,h-6),2)
            for i,item in ipairs(options) do
                local selected = item.value == row.value
                local b = button(list,"Option",xy(0,0),xy(202,36),selected and "tint" or "card",8,function()
                    dismiss()
                    row:setValue(item.value)
                end)
                b.LayoutOrder = i
                label(b,item.label,xy(10,0),xy(160,36),13,selected and "bright" or "text",selected)
                if selected then icon(b,"check",174,8,"bright") end
            end
        end)
    end
    local function toggle(row)
        local b = button(row.frame,"Toggle",xy(551,12),xy(74,46))
        local halo = box(b,"Glow",xy(5,4),xy(64,38),"accent",19)
        local track = box(b,"Switch",xy(10,9),xy(54,28),"edge",14)
        local thumb = box(track,"Thumb",xy(4,4),xy(20,20),white,10)
        row.normalize = function(v) return v == true end
        row.paint = function(initial)
            local on = row.value
            bind(track,"BackgroundColor3",on and "accent" or "edge",not initial)
            local x,t = on and 30 or 4,on and .8 or 1
            if initial then
                thumb.Position, halo.BackgroundTransparency = xy(x,4),t
            else
                animate(thumb,{Position=xy(x,4)},.19)
                animate(halo,{BackgroundTransparency=t},.19)
            end
        end
        b.Activated:Connect(function() row:setValue(not row.value) end)
        b.MouseEnter:Connect(function() animate(track,{BackgroundTransparency=.15}) end)
        b.MouseLeave:Connect(function() animate(track,{BackgroundTransparency=0}) end)
    end
    local function section(row)
        local b = button(row.frame,"Expand",xy(0,0),full)
        local _,arrow = icon(b,"down",592,14,"bright")
        row.normalize = function(v) return v ~= false end
        row.paint = function(initial)
            local rotation = row.value and 0 or -90
            if initial then arrow.Rotation = rotation else animate(arrow,{Rotation=rotation}) end
            filter()
        end
        b.Activated:Connect(function()
            if search.Text ~= "" then search.Text = "" end
            row:setValue(not row.value)
        end)
    end
    function api:addControl(pageId,spec)
        local page = pages[pageId]
        if not page or type(spec) ~= "table" or not widths[spec.type] then
            return nil,"Unknown page or control type"
        end
        if spec.id ~= nil and page.ids[spec.id] then return nil,"Duplicate control id" end
        local kind = spec.type
        local isSection, isKey = kind == "section",kind == "keybind"
        local height = isSection and 48 or (isKey and 54 or 70)
        local row = {name=tostring(spec.label or spec.id or kind),spec=spec}
        if isSection then page.group = row elseif spec.section ~= false then row.group = page.group end
        if spec.id ~= nil then page.ids[spec.id] = row end
        table.insert(page.rows,row)
        local card = box(page.list,tostring(spec.id or kind),xy(0,0),xy(638,height),
            isSection and "tint" or "card",13)
        card.LayoutOrder, row.frame = #page.rows,card
        outline(card,isSection and "accent" or "edge")
        local x = row.group and 30 or 18
        if row.group then box(card,"Indent",xy(13,15),xy(2,height-30),"edge",1) end
        local available = 638-widths[kind]-x
        local desc = tostring(spec.description or "")
        label(card,row.name,xy(x,desc == "" and 0 or height/2-21),
            xy(available,desc == "" and height or 22),15,isSection and "bright" or "text",true)
        if desc ~= "" then
            label(card,desc,xy(x,height/2+2),xy(available,18),12,"sub")
        end
        function row:getValue()
            if kind == "theme" then return themeName end
            if kind == "range" then return rangeCopy(self.value) end
            return self.value
        end
        function row:setValue(v)
            if dead or self.removed or kind == "button" then return false end
            if kind == "theme" then
                if not themes[v] or v == themeName then return false end
                setTheme(v,true)
                return true
            end
            local nextValue = self.normalize(v)
            if self.value == nextValue or (kind == "range" and same(self.value,nextValue)) then return false end
            self.value = nextValue
            self.paint(false)
            call(spec.onChange,self:getValue())
            if kind == "toggle" then
                if nextValue then call(spec.onEnable) else call(spec.onDisable) end
            end
            return true
        end
        local v = spec.value
        if v == nil then v = spec.default end
        if kind == "toggle" then toggle(row)
        elseif kind == "slider" or kind == "range" then slider(row,kind == "range")
        elseif kind == "dropdown" then dropdown(row)
        elseif isSection then section(row)
        elseif kind == "theme" then
            row.paint = themeButtons(card,365,19)
            themeRows[row] = true
            if themes[v] then setTheme(v,false) end
        elseif kind == "button" then
            local b = button(card,"Context",xy(578,17),xy(40,36),"field",10,function() call(spec.onClick) end)
            for i=0,2 do box(b,"Dot",xy(10+8*i,16),xy(4,4),"text",2) end
        else
            local w = isKey and 110 or 160
            local pill = box(card,"Value",xy(618-w,(height-30)/2),xy(w,30),isKey and "field" or "tint",10)
            outline(pill)
            local value = label(pill,"",xy(6,0),xy(w-12,30),13,isKey and "text" or "bright",true,center)
            row.normalize = function(n) return n end
            row.paint = function()
                local n = row.value
                if typeof(n) == "EnumItem" then n = n.Name end
                value.Text = n == nil and "—" or tostring(n)
            end
        end
        if row.normalize then row.value = row.normalize(v) end
        if row.paint then row.paint(true) end
        filter()
        return row
    end
    fit(true)
    return api
end

return Panel
