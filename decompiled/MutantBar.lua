-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.MutantBar
-- Decompile time: 17.42 ms

local Center, Frame, frame, paint, v1, v2, v3, v4, v5, v6, v7, v8, v9
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local BruteSpace = require(Shared:WaitForChild("BruteSpace"))
local MutantSkill = require(Shared:WaitForChild("MutantSkill"))
local MobileButtons = require(Shared:WaitForChild("MobileButtons"))
local GamepadUI = require(Shared:WaitForChild("GamepadUI"))
local Keybinds = require(Shared:WaitForChild("Keybinds"))
local u468 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Mutant")
local LocalPlayer = Players.LocalPlayer
local u465 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
local u474 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
local GatherBar = nil

for i = 1, 150 do
    GatherBar = _G.GatherBar

    if GatherBar then
        break
    end

    task.wait(0.2)
end

if not GatherBar then
    warn("MutantBar: no hotbar (_G.GatherBar)")
    return
end

local function label(a1, a2, a3, a4, a5, a6)
    -- Line: 45
    -- upvalues: u465 (val)
    -- types: a1: userdata, a2: string, a3: userdata, a4: userdata, a6: userdata?
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = a3
    TextLabel.Size = a4
    TextLabel.FontFace = a6 or u465
    TextLabel.Text = a2
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.5
    TextLabel.TextXAlignment = a5
    TextLabel.TextScaled = true
    TextLabel.Parent = a1

    return TextLabel
end

local function tile(a1, a2, a3)
    -- Line: 61
    -- upvalues: u465 (val), u474 (val), GatherBar (ref)
    -- types: a1: number, a2: string, a3: string
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.fromOffset(70, 70)
    Frame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
    Frame.BackgroundTransparency = 0.3
    Frame.LayoutOrder = a1
    Frame.Visible = false
    local v1 = Instance.new("UICorner", Frame)
    v1.CornerRadius = UDim.new(0, 8)
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Transparency = 0.85
    UIStroke.Parent = Frame
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame
    local v2 = UDim2.fromOffset(5, 3)
    local v3 = UDim2.fromOffset(20, 13)
    local Left = Enum.TextXAlignment.Left
    local v4 = Instance.new("TextLabel")
    v4.BackgroundTransparency = 1
    v4.Position = v2
    v4.Size = v3
    v4.FontFace = u465
    v4.Text = a2
    v4.TextColor3 = Color3.new(1, 1, 1)
    v4.TextStrokeTransparency = 0.5
    v4.TextXAlignment = Left
    v4.TextScaled = true
    v4.Parent = Frame
    v3 = UDim2.new(0, 3, 1, -15)
    local v5 = UDim2.new(1, -6, 0, 12)
    local Center = Enum.TextXAlignment.Center
    v2 = Instance.new("TextLabel")
    v2.BackgroundTransparency = 1
    v2.Position = v3
    v2.Size = v5
    v2.FontFace = u465
    v2.Text = a3
    v2.TextColor3 = Color3.new(1, 1, 1)
    v2.TextStrokeTransparency = 0.5
    v2.TextXAlignment = Center
    v2.TextScaled = true
    v2.Parent = Frame
    v2.TextColor3 = Color3.fromRGB(210, 215, 222)
    local TextButton = Instance.new("TextButton")
    TextButton.BackgroundTransparency = 1
    TextButton.Text = ""
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.ZIndex = 5
    TextButton.Parent = Frame
    local v6 = UDim2.new(0, 4, 0.5, -19)
    local v7 = UDim2.new(1, -8, 0, 32)
    local Center_2 = Enum.TextXAlignment.Center
    v5 = Instance.new("TextLabel")
    v5.BackgroundTransparency = 1
    v5.Position = v6
    v5.Size = v7
    v5.FontFace = u474 or u465
    v5.Text = ""
    v5.TextColor3 = Color3.new(1, 1, 1)
    v5.TextStrokeTransparency = 0.5
    v5.TextXAlignment = Center_2
    v5.TextScaled = true
    v5.Parent = Frame
    v5.Visible = false
    v5.ZIndex = 4
    Frame.Parent = GatherBar

    return {
        frame = Frame,
        stroke = UIStroke,
        scale = UIScale,
        texts = {v4, v2},
        marks = {},
        hit = TextButton,
        count = v5,
    }
end

local function dim(a1, a2) -- Line: 91; types: a1: table, a2: number
    for i, j in a1.texts do
        j.TextTransparency = a2
        j.TextStrokeTransparency = a2 * 0.5 + 0.5
    end

    for k, n in a1.marks do
        n.BackgroundTransparency = a2
    end
end

local function secs(a1) -- Line: 102; types: a1: number
    if a1 > 0 then
        return (tostring((math.ceil(a1))))
    end

    return nil
end

local function cool(a1, a2, a3, a4) -- Line: 105; types: a1: table, a2: number, a3: userdata?, a4: string?
    local v1
    local v2 = if not (a2 > 0) then nil else tostring((math.ceil(a2)))
    a1.count.Visible = v2 ~= nil
    a1.count.Text = v2 or ""
    local v3 = nil
    local v4 = nil
    local v5 = a3

    for i, j in a1.marks, v3, v4 do
        v1 = v2 == nil
        j.Visible = v1
    end

    if v5 then
        v5.Visible = v2 == nil
        v6.texts[2].Text = if not v2 then "" else if not v7 then "" else string.upper(v7)
    end
end

local function bump(a1, a2) -- Line: 118; upvalues: TweenService (val); types: a1: table, a2: number
    a1.scale.Scale = a2
    TweenService:Create(
        a1.scale,
        TweenInfo.new(0.2, Enum.EasingStyle.Back),
        {Scale = 1}
    ):Play()
end

local u478 = tile(-10, Keybinds.label("rage"), MutantSkill.NAME)

for j = -1, 1 do
    Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.new(0.5, j * 11, 0.5, -5)
    Frame.Size = UDim2.fromOffset(4, 30 - math.abs(j) * 6)
    Frame.Rotation = 18
    Frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame.BorderSizePixel = 0
    v2 = Instance.new("UICorner", Frame)
    v2.CornerRadius = UDim.new(1, 0)
    Frame.Parent = u478.frame

    table.insert(u478.marks, Frame)
end

local u479 = {}
local v10 = nil
local v11 = nil

for k, n in MutantSkill.MOVES, v10, v11 do
    v3 = tile(900 + k, n.key, "")
    frame = v3.frame
    v6 = string.upper(n.name)
    v7 = UDim2.new(0, 6, 0.5, -11)
    v8 = UDim2.new(1, -12, 0, 16)
    Center = Enum.TextXAlignment.Center
    v4 = Instance.new("TextLabel")
    v4.BackgroundTransparency = 1
    v4.Position = v7
    v4.Size = v8
    v4.FontFace = u474 or u465
    v4.Text = v6
    v4.TextColor3 = Color3.new(1, 1, 1)
    v4.TextStrokeTransparency = 0.5
    v4.TextXAlignment = Center
    v4.TextScaled = true
    v4.Parent = frame

    table.insert(v3.texts, v4)

    v5 = if not n.todo then 0 else 0.6

    for m, i5 in v3.texts do
        i5.TextTransparency = v5
        i5.TextStrokeTransparency = v5 * 0.5 + 0.5
    end

    for i6, i7 in v3.marks do
        i7.BackgroundTransparency = v5
    end

    v3.hit.Activated:Connect(function() -- Line: 145; upvalues: n (val)
        local v1 = _G[n.run]

        if type(v1) == "function" then
            v1(n.id)
        end
    end)

    u479[k] = v3
end

local u184 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local u185 = {}

local function glow(a1, a2)
    -- Line: 157
    -- upvalues: u185 (val), TweenService (val), u184 (val)
    -- types: a1: table, a2: boolean
    local v1

    if a2 == (u185[a1] ~= nil) then
        return
    end

    local v2 = u185[a1]

    if v2 then
        u185[a1] = nil
        v2:Cancel()

        local stroke = a1.stroke
        local stroke_2 = a1.stroke
        local stroke_3 = a1.stroke
        v1 = Color3.new(1, 1, 1)
        stroke.Transparency = 0.85
        stroke_2.Thickness = 1
        stroke_3.Color = v1

        return
    end

    local stroke_4 = a1.stroke
    local stroke_5 = a1.stroke
    local stroke_6 = a1.stroke
    v1 = Color3.fromRGB(120, 235, 255)
    stroke_4.Transparency = 0
    stroke_5.Thickness = 2
    stroke_6.Color = v1
    local v3 = TweenService:Create(
        a1.stroke,
        u184,
        {Thickness = 4, Transparency = 0.35}
    )
    u185[a1] = v3

    v3:Play()
end

local u188 = false
local u189 = nil
local u193 = MutantSkill.lookOf(nil)
local u194 = 0
local u195 = false
local u196 = false

local function u197() -- Line: 183
end

function paint()
    -- Line: 184
    -- upvalues: LocalPlayer (val), u188 (ref), u189 (ref), MutantSkill (val), u193 (ref), u478 (val), u196 (ref)
    -- upvalues: u479 (val), u195 (ref), cool (val), glow (val), u197 (ref), u194 (ref), paint (val)
    local v1, v2, v3
    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("Form")
    u188 = Attribute ~= nil
    u189 = if type(Attribute) ~= "string" then nil else Attribute
    local v4 = false

    if Character ~= nil then
        v4 = false

        if MutantSkill.formOf(Character:GetAttribute("Mutation")) ~= nil then
            v4 = not MutantSkill.secret(Character)
        end
    end

    u193 = MutantSkill.lookOf(Attribute or (if not v4 then nil else if not Character then nil else Character:GetAttribute("Mutation")))
    u478.texts[2].Text = u193.skill
    u196 = v4 or u188
    u478.frame.Visible = u196
    local v5 = nil
    local v6 = nil

    for i, j in u479, v5, v6 do
        j.frame.Visible = MutantSkill.MOVES[i].form == u189
    end

    v5 = if not u188 then 0.85 else 0
    u478.stroke.Transparency = v5
    v5 = if not u188 then 1 else 2.5
    u478.stroke.Thickness = v5
    local Attribute_3 = LocalPlayer:GetAttribute("MutantReadyAt")
    local v7 = if type(Attribute_3) ~= "number" then 0 else Attribute_3 - workspace:GetServerTimeNow()

    if u188 then
        v7 = 0
    end

    v4 = if not (v7 > 0) then 1 else v7 % 1
    local v8 = v7 > 0
    v5 = u478
    local v9 = if not (v7 > 0) then nil else tostring((math.ceil(v7)))
    v5.count.Visible = v9 ~= nil
    v5.count.Text = v9 or ""
    local v10 = nil
    local v11 = nil

    for k, n in v5.marks, v10, v11 do
        v3 = v9 == nil
        n.Visible = v3
    end

    v5 = false

    if Character ~= nil then
        v5 = Character:GetAttribute("Transforming") ~= nil
    end

    v6 = u478
    v9 = if not (v7 > 0) then
        if not v5 then 0 else 0.65
    else
        if not u188 then 0.65 else if not v5 then 0 else 0.65

    for m, i5 in v6.texts do
        i5.TextTransparency = v9
        i5.TextStrokeTransparency = v9 * 0.5 + 0.5
    end

    for i6, i7 in v6.marks do
        i7.BackgroundTransparency = v9
    end

    v9 = nil
    local v12 = nil

    for i8, i9 in MutantSkill.MOVES, v9, v12 do
        v5 = LocalPlayer:GetAttribute(i9.ready)
        v7 = if type(v5) ~= "number" then 0 else v5 - workspace:GetServerTimeNow()

        if u479[i8] then
            v1 = u479[i8]
            v2 = if v7 > 0 then 0.65 else if not u195 then 0 else 0.65

            for i10, i11 in v1.texts do
                i11.TextTransparency = v2
                i11.TextStrokeTransparency = v2 * 0.5 + 0.5
            end

            for i12, i13 in v1.marks do
                i13.BackgroundTransparency = v2
            end

            cool(u479[i8], v7, u479[i8].texts[3], i9.name)

            if i9.id == "WingCarry" then
                v5 = false

                if Character ~= nil then
                    v5 = Character:GetAttribute("WingCarry") == nil
                end

                v1 = u479[i8].texts[3]
                v1.Text = if not v5 then "DROP" else string.upper(i9.name)
                v2 = u479[i8]
                v3 = v5

                if v3 then
                    v3 = false

                    if v7 <= 0 then
                        v3 = not u195 and u189 == i9.form
                    end
                end

                glow(v2, v3)
            end

            if v7 > 0 and i9.form == u189 then
                v8 = true
                v4 = math.min(v4, v7 % 1)
            end
        end
    end

    u197()

    u194 = u194 + 1

    if v8 then
        local u200 = u194
        task.delay(
            v4 + 0.02,
            function() -- Line: 230; upvalues: u194 (upval), u200 (val), paint (upval)
                if u194 == u200 then
                    paint()
                end
            end
        )
    end
end

local function press() -- Line: 238; upvalues: LocalPlayer (val), u196 (ref), bump (val), u478 (val), u468 (val)
    if not LocalPlayer:GetAttribute("InMenu") and u196 then
        bump(u478, 0.88)
        u468:FireServer("skill")
    end
end

u478.hit.Activated:Connect(press)

local v12 = {"onFoot", "combat", "brute"}
MobileButtons.register(
    "rage",
    {
        label = "RAGE",
        kind = "tap",
        slot = 6,
        small = 3,
        priority = 56,
        contexts = v12,
        onPress = press,
        whileDowned = function() -- Line: 252; upvalues: LocalPlayer (val), MutantSkill (val)
            local Character = LocalPlayer.Character
            local v1 = false

            if Character ~= nil then
                if Character:GetAttribute("Strapped") == true then
                    v1 = false

                    if MutantSkill.formOf(Character:GetAttribute("Mutation")) ~= nil then
                        v1 = not MutantSkill.secret(Character)
                    end
                else
                    v1 = false

                    if Character:GetAttribute("LabSeat") == true then
                        v1 = false

                        if MutantSkill.formOf(Character:GetAttribute("Mutation")) ~= nil then
                            v1 = not MutantSkill.secret(Character)
                        end
                    end
                end
            end

            return v1
        end,
    }
)

MobileButtons.register(
    "quake",
    {
        label = "RAMP",
        kind = "tap",
        slot = 5,
        priority = 55,
        contexts = v12,
        onPress = function() -- Line: 257
            local BruteMove = _G.BruteMove

            if type(BruteMove) == "function" then
                BruteMove("Special2")
            end
        end,
    }
)

function u197()
    -- Line: 263
    -- upvalues: MobileButtons (val), u479 (val), MutantSkill (val), u189 (ref), u478 (val), u196 (ref)
    -- upvalues: LocalPlayer (val), u188 (ref), u193 (ref), u195 (ref)
    local bind, frame_2, setState_2, v1, v2, v3, v4
    local v5 = MobileButtons.isTouch()
    local v6 = nil
    local v7 = nil

    for i, j in u479, v6, v7 do
        frame_2 = j.frame
        v3 = false

        if MutantSkill.MOVES[i].form == u189 then
            v3 = not v5
        end

        frame_2.Visible = v3
    end

    u478.texts[1].Visible = not v5
    v6 = u196 and not v5
    u478.frame.Visible = v6

    if not u196 then
        MobileButtons.hide("rage")
    else
        MobileButtons.show("rage")
    end

    local Attribute = LocalPlayer:GetAttribute("MutantReadyAt")
    local v8 = if type(Attribute) ~= "number" then 0 else Attribute - workspace:GetServerTimeNow()
    local Character = LocalPlayer.Character
    v6 = false

    if Character ~= nil then
        v6 = Character:GetAttribute("Transforming") ~= nil
    end

    local setState = MobileButtons.setState
    local v9 = {dim = v8 > 0 and not u188 or v6, active = u188}
    v9.label = if not u188 then
        (if not (v8 > 0) then nil else tostring((math.ceil(v8)))) or u193.touch
    else
        "END"

    setState("rage", v9)

    local v10 = nil
    v9 = nil

    for k, n in MutantSkill.MOVES, v10, v9 do
        v6 = LocalPlayer:GetAttribute(n.ready)
        v8 = if type(v6) ~= "number" then 0 else v6 - workspace:GetServerTimeNow()
        setState_2 = MobileButtons.setState
        bind = n.bind
        v1 = {}
        v2 = true

        if not (v8 > 0) then
            v2 = u195
        end

        v1.dim = v2
        v2 = false

        if n.id == "WingCarry" then
            v2 = false

            if v8 <= 0 then
                v2 = not u195

                if v2 then
                    v2 = false

                    if u189 == n.form then
                        v2 = false

                        if Character ~= nil then
                            v2 = Character:GetAttribute("WingCarry") == nil
                        end
                    end
                end
            end
        end

        v1.active = v2
        v1.label = (if not (v8 > 0) then nil else tostring((math.ceil(v8))))
            or (if n.id ~= "WingCarry" then
                n.touch
            else
                if not Character then
                    n.touch
                else
                    if Character:GetAttribute("WingCarry") == nil then n.touch else "DROP")

        setState_2(bind, v1)
    end

    v5 = false
    v10 = nil
    v9 = nil

    for m, i5 in MutantSkill.MOVES, v10, v9 do
        v4 = v5

        if not v4 then
            v4 = false

            if i5.id == "Special2" then
                v4 = not i5.todo
            end
        end

        v5 = v4
    end

    if v5 and u189 == "Brute" then
        MobileButtons.show("quake")
        return
    end

    MobileButtons.hide("quake")
end

MobileButtons.hide("quake")
u197()

GamepadUI.onChange(function() -- Line: 297; upvalues: u197 (ref)
    u197()
end)

Keybinds.bind(
    "MutantSkill",
    "rage",
    function(a1, a2) -- Line: 301; upvalues: u196 (ref), LocalPlayer (val), bump (val), u478 (val), u468 (val)
        if a2 == Enum.UserInputState.Begin
            and u196
            and not LocalPlayer:GetAttribute("InMenu")
            and u196 then
            bump(u478, 0.88)
            u468:FireServer("skill")
        end

        return Enum.ContextActionResult.Pass
    end
)

Keybinds.bindPad(
    "MutantSkillPad",
    "rage",
    function(a1, a2, a3)
        -- Line: 310
        -- upvalues: u196 (ref), GamepadUI (val), LocalPlayer (val), bump (val), u478 (val), u468 (val)
        if u196
            and not GamepadUI.promptOn(a3.KeyCode)
            and not LocalPlayer:GetAttribute("InMenu")
            and not GamepadUI.anyOpen() then
            if a2 == Enum.UserInputState.Begin
                and not LocalPlayer:GetAttribute("InMenu")
                and u196 then
                bump(u478, 0.88)
                u468:FireServer("skill")
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end
)

local function paintKeys()
    -- Line: 320
    -- upvalues: GamepadUI (val), u478 (val), Keybinds (val), MutantSkill (val), u479 (val)
    local v1, v2, v3
    local v4 = GamepadUI.isPad()
    local v5 = u478.texts[1]
    local rage = if not v4 then Keybinds.label("rage") else Keybinds.padLabel("rage")
    v5.Text = rage
    local v6 = nil
    local v7 = nil

    for i, j in MutantSkill.MOVES, v6, v7 do
        v1 = u479[i]

        if v1 then
            v2 = v1.texts[1]
            v3 = if not v4 then
                Keybinds.label(j.bind)
            else
                Keybinds.padLabel(j.bind)
            v2.Text = v3
        end
    end
end

paintKeys()
GamepadUI.onChange(paintKeys)

Keybinds.onChanged(function() -- Line: 332; upvalues: paintKeys (val)
    paintKeys()
end)

local u257 = nil

local function bindSpecials()
    -- Line: 338
    -- upvalues: u189 (ref), u257 (ref), Keybinds (val), MutantSkill (val), GamepadUI (val), LocalPlayer (val)
    if u189 == u257 then
        return
    end

    if u257 then
        Keybinds.unbind("MutantMoves")
    end

    u257 = u189
    local u8 = {}
    local v1 = nil

    for i, j in MutantSkill.MOVES, v1 do
        if j.form == u189 and j.input then
            table.insert(u8, j)
        end
    end

    if #u8 > 0 then
        local v2 = {}
        v1 = {}

        for k, n in u8 do
            table.insert(v1, n.bind)
            table.insert(v2, n.pad)
        end

        Keybinds.bind(
            "MutantMoves",
            v1,
            function(a1, a2, a3)
                -- Line: 359
                -- upvalues: GamepadUI (upval), u8 (val), Keybinds (upval), LocalPlayer (upval)
                if GamepadUI.anyOpen() and GamepadUI.isPad() then
                    return Enum.ContextActionResult.Pass
                end

                local v1 = nil

                if a3.UserInputType ~= Enum.UserInputType.Keyboard then
                    for i, j in u8 do
                        if j.pad == a3.KeyCode then
                            v1 = j
                        end
                    end
                end

                for k, n in u8 do
                    if Keybinds.match(a3, n.bind) then
                        v1 = n
                    end
                end

                local v2 = if not v1 then nil else _G[v1.run]

                if a2 == Enum.UserInputState.Begin
                    and v1
                    and type(v2) == "function"
                    and not LocalPlayer:GetAttribute("InMenu") then
                    v2(v1.id)
                end

                if a3.UserInputType == Enum.UserInputType.Keyboard then
                    return Enum.ContextActionResult.Pass
                end

                return Enum.ContextActionResult.Sink
            end,
            nil,
            table.unpack(v2)
        )
    end
end

u468.OnClientEvent:Connect(function(a1, a2) -- Line: 385; upvalues: u478 (val); types: a1: string
    if a1 == "no" then
        local ShowToast = _G.ShowToast

        if a2 ~= "flying" then
            if a2 == "hyper" and type(ShowToast) == "function" then
                ShowToast("Stop lightspeed first to change back")
            end
        elseif type(ShowToast) == "function" then
            ShowToast("Land first to change back")
        elseif a2 == "hyper" and type(ShowToast) == "function" then
            ShowToast("Stop lightspeed first to change back")
        end

        local frame = u478.frame
        local Position = frame.Position

        for i, j in {-5, 4, -2, 0} do
            task.delay(
                i * 0.04,
                function() -- Line: 396; upvalues: frame (val), Position (val), j (val)
                    frame.Position = Position + UDim2.fromOffset(j, 0)
                end
            )
        end
    end
end)

local function seatLock(a1) -- Line: 404; upvalues: u188 (ref); types: a1: userdata?
    local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, not u188)
    end
end

local u265 = {}

local function onCharacter(a1)
    -- Line: 412
    -- upvalues: u265 (val), u188 (ref), paint (val), bindSpecials (val), bump (val), u478 (val)
    -- types: a1: userdata?
    for i, j in u265 do
        j:Disconnect()
    end

    table.clear(u265)

    if a1 then
        for k, n in {
            "Form",
            "FormEndsAt",
            "Mutation",
            "Transforming",
            "Strapped",
            "Super",
            "MutantAwoke",
            "MutantPending",
            "WingCarry",
        } do
            table.insert(
                u265,
                ((a1:GetAttributeChangedSignal(n)):Connect(function()
                    -- Line: 419
                    -- upvalues: u188 (upval), paint (upval), bindSpecials (upval), a1 (val), bump (upval), u478 (upval)
                    local v1 = u188
                    paint()
                    bindSpecials()

                    local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")

                    if Humanoid then
                        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, not u188)
                    end

                    if u188 ~= v1 then
                        bump(u478, if not u188 then 1.1 else 1.2)
                    end
                end))
            )
        end
    end

    paint()
    bindSpecials()

    local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, not u188)
    end
end

LocalPlayer.CharacterAdded:Connect(onCharacter)
;(LocalPlayer:GetAttributeChangedSignal("MutantReadyAt")):Connect(paint)

for i8, i9 in MutantSkill.MOVES do
    (LocalPlayer:GetAttributeChangedSignal(i9.ready)):Connect(paint)
end

onCharacter(LocalPlayer.Character)

task.spawn(function() -- Line: 440; upvalues: LocalPlayer (val), u188 (ref), BruteSpace (val), u195 (ref), paint (val)
    local Character, v1

    while true do
        task.wait(0.5)

        Character = LocalPlayer.Character
        v1 = u188

        if v1 then
            v1 = false

            if Character ~= nil then
                v1 = BruteSpace.barred(Character:GetPivot().Position)
            end
        end

        if v1 ~= u195 then
            u195 = v1
            paint()
        end
    end
end)