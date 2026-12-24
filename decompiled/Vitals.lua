-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Vitals
-- Decompile time: 13.36 ms

local new_3, u522, v1, v2
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Hunger = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Hunger"))
local UIStyle = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("UIStyle"))
local LocalPlayer = Players.LocalPlayer
local u55 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
local v3 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
local u64 = Color3.new(0, 0, 0)
local u69 = Color3.fromRGB(10, 12, 15)
local u482 = Color3.new(1, 1, 1)
local u606 = Color3.fromRGB(236, 84, 76)
local v4 = Color3.fromRGB(214, 228, 242)
local u535 = Color3.fromRGB(232, 172, 98)
local u767 = Color3.fromRGB(255, 132, 64)
local u759 = Color3.fromRGB(255, 84, 72)
local CONFIG = Hunger.CONFIG

for i, j in {Enum.CoreGuiType.Health, Enum.CoreGuiType.PlayerList} do
    task.spawn(function() -- Line: 51; upvalues: StarterGui (val), j (val)
        for i = 1, 10 do
            if pcall(StarterGui.SetCoreGuiEnabled, StarterGui, j, false) then
                return
            end

            task.wait(1)
        end
    end)
end

local function new(a1, a2, a3) -- Line: 61; types: a1: string, a2: table, a3: table?
    local v1 = Instance.new(a1)

    for i, j in a2 do
        if i ~= "Parent" then
            v1[i] = j
        end
    end

    for k, n in a3 or {} do
        n.Parent = v1
    end

    if a2.Parent then
        v1.Parent = a2.Parent
    end

    return v1
end

local function box(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 76
    -- upvalues: new (val)
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number, a6: userdata, a7: number?, a8: number?
    return (new(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(a2, a3),
            Size = UDim2.fromOffset(a4, a5),
            Rotation = a8 or 0,
            BackgroundColor3 = a6,
            ZIndex = a7 or 3,
            Parent = a1,
        }
    ))
end

local function dot(a1, a2, a3, a4, a5, a6)
    -- Line: 88
    -- upvalues: box (val), new (val)
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: userdata, a6: number?
    local v1 = box(a1, a2, a3, a4, a4, a5, a6)
    new(
        "UICorner",
        {CornerRadius = UDim.new(1, 0), Parent = v1}
    )

    return v1
end

local function label(a1, a2)
    -- Line: 93
    -- upvalues: new (val), u55 (val), u482 (val), u64 (val)
    -- types: a1: userdata, a2: table
    local v1 = new(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0.45,
            ZIndex = 5,
            Text = "",
            FontFace = u55,
            TextColor3 = u482,
            TextStrokeColor3 = u64,
            Parent = a1,
        }
    )

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local v5 = new(
    "ScreenGui",
    {
        Name = "VitalsHud",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        Parent = LocalPlayer:WaitForChild("PlayerGui"),
    }
)
local v6 = {
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Visible = false,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 16, 1, -16),
    Size = UDim2.fromOffset(262, 72),
    BackgroundColor3 = u64,
    Parent = v5,
}
local v7 = {}
local v8 = {}
local new_2 = NumberSequence.new
local v9 = {
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.7, 0.2),
    (NumberSequenceKeypoint.new(1, 0.75)),
}
v8.Transparency = new_2(v9)
v7[1] = (new("UIGradient", v8))
local u474 = new("Frame", v6, v7)
local u642 = new(
    "UIScale",
    {Parent = u474}
)
local v10 = box(u474, 1, 36, 2, 72, u482, 2)
v10.AnchorPoint = Vector2.new(0.5, 0.5)

box(u474, 9, 71, 16, 2, u482, 2)
box(u474, 9, 1, 16, 2, u482, 2)

local u636 = label(
    u474,
    {
        TextSize = 12,
        Visible = false,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 2, 0, -4),
        Size = UDim2.fromOffset(262, 14),
        TextColor3 = u767,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)

local function track(a1, a2, a3)
    -- Line: 163
    -- upvalues: new (val), u69 (val), u474 (val), u482 (val), box (val)
    -- types: a1: number, a2: number, a3: number
    local v1 = new(
        "Frame",
        {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 2,
            Position = UDim2.fromOffset(44, a1),
            Size = UDim2.fromOffset(a2, a3),
            BackgroundColor3 = u69,
            Parent = u474,
        }
    )
    local v2 = new(
        "UIStroke",
        {
            Transparency = 0.55,
            Thickness = 1,
            Color = u482,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = v1,
        }
    )
    local v3 = box(u474, a2 + 44 + 4, a1 + a3 / 2, 1.5, a3 + 6, u482, 2, 22)
    v3.BackgroundTransparency = 0.35

    return v1, v2
end

local function fillOf(a1, a2, a3)
    -- Line: 185
    -- upvalues: new (val), u482 (val)
    -- types: a1: userdata, a2: userdata, a3: number
    return (new(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = a2,
            ZIndex = a3,
            Parent = a1,
        },
        {
            (new(
                "UIGradient",
                {
                    Rotation = 90,
                    Color = ColorSequence.new(u482, Color3.fromRGB(165, 165, 165)),
                }
            )),
        }
    ))
end

box(u474, 23, 11, 11, 6, u482)
box(u474, 23, 14, 7.8, 7.8, u482, 3, 45)

local u736 = {}

for k = 1, 5 do
    v9 = new(
        "Frame",
        {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 2,
            Position = UDim2.fromOffset((k - 1) * 33.4 + 44, 9),
            Size = UDim2.fromOffset(30.4, 8),
            BackgroundColor3 = u69,
            Parent = u474,
        },
        {
            (new(
                "UIStroke",
                {
                    Transparency = 0.6,
                    Thickness = 1,
                    Color = u482,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }
            )),
        }
    )
    u736[k] = (fillOf(v9, v4, 3))
end

local u630 = label(
    u474,
    {
        TextSize = 12,
        Position = UDim2.fromOffset(216, 6),
        Size = UDim2.fromOffset(40, 14),
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)
local u610 = box(u474, 23, 38, 24, 24, u482, 3)
local u614 = box(u474, 35, 38, 11, 11, u482, 3, 45)

box(u474, 23, 38, 14, 4, u64, 4)
box(u474, 23, 38, 4, 14, u64, 4)

local v11, u602 = track(28, 208, 20)
local u596 = new(
    "Frame",
    {
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = u482,
        Parent = v11,
    }
)
local u714 = fillOf(v11, u606, 4)

for n = 1, 9 do
    v1 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0),
    }
    new_3 = UDim2.new
    v2 = if n ~= 5 then 9 else 0
    v1.Position = new_3(n / 10, 0, 0, v2)
    v1.Size = UDim2.new(0, 1, if n ~= 5 then 0.55 else 1, 0)
    v1.BackgroundColor3 = u64
    v1.Parent = v11

    new("Frame", v1)
end

local u462 = label(
    v11,
    {
        TextSize = 15,
        RichText = true,
        TextStrokeTransparency = 0.25,
        ZIndex = 6,
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.new(1, -16, 1, 0),
        FontFace = v3,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)
local u463 = {}
local v12 = dot(u474, 25, 59, 10, u482)
local v13 = box(u474, 19, 65, 3, 8, u482, 3, 45)
local v14 = dot(u474, 16, 66, 4, u482)
u463[1] = v12
u463[2] = v13
u463[3] = v14
u463[4] = (dot(u474, 18, 68, 4, u482))
v12, u522 = track(57, 164, 6)
local u539 = fillOf(v12, u535, 3)
local u553 = label(
    u474,
    {
        TextSize = 12,
        Position = UDim2.fromOffset(216, 53),
        Size = UDim2.fromOffset(40, 14),
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)
local u559 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u565 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u574 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.4)
local u582 = TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)

local function setFill(a1, a2, a3, a4)
    -- Line: 296
    -- upvalues: TweenService (val), u559 (val)
    -- types: a1: userdata, a2: number, a3: boolean?, a4: userdata?
    local v1 = math.clamp(a2, 0, 1)
    local v2 = UDim2.fromScale(v1, 1)

    if not a3 then
        TweenService:Create(
            a1,
            a4 or u559,
            {Size = v2}
        ):Play()
    else
        a1.Size = v2
    end

    a1.Visible = v1 > 0.005
end

local u591 = nil

local function setGhost(a1, a2)
    -- Line: 308
    -- upvalues: u591 (ref), TweenService (val), u596 (val), u574 (val)
    -- types: a1: number, a2: boolean
    if u591 then
        u591:Cancel()

        u591 = nil
    end

    local v1 = UDim2.fromScale(math.clamp(a1, 0, 1), 1)

    if not a2 then
        u596.Size = v1
        return
    end

    local v2 = TweenService:Create(
        u596,
        u574,
        {Size = v1}
    )
    u591 = v2

    v2:Play()
end

local u597 = nil

local function setLow(a1)
    -- Line: 324
    -- upvalues: u597 (ref), u602 (val), u606 (val), u610 (val), u614 (val), TweenService (val), u582 (val), u482 (val)
    -- types: a1: boolean
    if a1 == (u597 ~= nil) then
        return
    end

    if u597 then
        u597:Cancel()

        u597 = nil
    end

    if not a1 then
        u602.Color = u482
        u602.Thickness = 1
        u602.Transparency = 0.55
        u610.BackgroundColor3 = u482
        u614.BackgroundColor3 = u482

        return
    end

    u602.Color = u606
    u602.Thickness = 2
    u602.Transparency = 0
    u610.BackgroundColor3 = u606
    u614.BackgroundColor3 = u606
    local v1 = TweenService:Create(
        u602,
        u582,
        {Transparency = 0.85}
    )
    u597 = v1

    v1:Play()
end

local u615 = nil
local u616 = ""

local function setHungry(a1, a2)
    -- Line: 347
    -- upvalues: u616 (ref), u615 (ref), u463 (val), u482 (val), u522 (val), TweenService (val)
    -- types: a1: userdata?, a2: boolean
    local v1

    if (if not a1 then "" else if not a2 then "low" else "starve") == u616 then
        return
    end

    u616 = v1

    if u615 then
        u615:Cancel()

        u615 = nil
    end

    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in u463, v2, v3 do
        j.BackgroundColor3 = v4 or u482
    end

    if not v4 then
        u522.Color = u482
        u522.Thickness = 1
        u522.Transparency = 0.55

        return
    end

    u522.Color = v4
    u522.Thickness = 2
    u522.Transparency = 0
    v1 = TweenService:Create(
        u522,
        TweenInfo.new(if not v5 then 0.9 else 0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {Transparency = 0.85}
    )
    u615 = v1

    v1:Play()
end

local function flash(a1, a2)
    -- Line: 374
    -- upvalues: u482 (val), TweenService (val)
    -- types: a1: userdata, a2: userdata
    a1.BackgroundColor3 = u482
    TweenService:Create(
        a1,
        TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {BackgroundColor3 = a2}
    ):Play()
end

local function place()
    -- Line: 382
    -- upvalues: UIStyle (val), u630 (val), u553 (val), u636 (val), u462 (val), u642 (val), u474 (val)
    local v1
    local v2 = UIStyle.isTouch()
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = if not CurrentCamera then
        Vector2.new(1280, 720)
    else
        CurrentCamera.ViewportSize
    u630.TextSize = if not v2 then 12 else 16
    u553.TextSize = v1
    u636.TextSize = v1
    u462.TextSize = if not v2 then 15 else 17

    u462:SetAttribute("Sub", if not v2 then 11 else 14)

    if not v2 then
        u642.Scale = math.clamp(math.min(ViewportSize.X / 900, ViewportSize.Y / 640), 0.9, 1.3)
        u474.AnchorPoint = Vector2.new(0, 1)
        u474.Position = UDim2.new(0, 16, 1, -16)
        u636.AnchorPoint = Vector2.new(0, 1)
        u636.Position = UDim2.new(0, 2, 0, -4)

        return
    end

    local v3, v4, v5 = UIStyle.vitalsTouch()
    u642.Scale = v5
    u474.AnchorPoint = Vector2.new(0, 0)
    u474.Position = UDim2.new(0, v3, 0, v4)
    u636.AnchorPoint = Vector2.new(0, 0)
    u636.Position = UDim2.new(0, 2, 1, 4)
end

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(place)
;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(place)

local u673 = nil
;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 409
    -- upvalues: u673 (ref), place (val)
    if u673 then
        u673:Disconnect()
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        u673 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(place)
    end

    place()
end)

if u673 then
    u673:Disconnect()
end

local CurrentCamera = workspace.CurrentCamera

if CurrentCamera then
    u673 = ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(place))
end

place()

local u702 = -1
local u703 = -1

local function paintHealth(a1, a2)
    -- Line: 424
    -- upvalues: u462 (val), u702 (ref), u703 (ref), setFill (val), u714 (val), u565 (val), u559 (val), setGhost (val)
    -- upvalues: flash (val), u606 (val), setLow (val)
    -- types: a1: userdata, a2: boolean?
    local v1 = math.max(a1.MaxHealth, 1)
    local v2 = math.max(a1.Health, 0)
    local v3 = v2 / v1
    u462.Text = string.format("%d<font size=\"%d\" transparency=\"0.35\"> / %d</font>", math.ceil(v2 - 0.001), u462:GetAttribute("Sub") or 11, (math.round(v1)))
    local v4 = not a2

    if v4 then
        v4 = false

        if u702 >= 0 then
            v4 = false

            if v2 < u702 - 0.5 then
                v4 = v1 == u703
            end
        end
    end

    setFill(u714, v3, a2, if not v4 then u559 else u565)
    setGhost(v3, v4)

    if v4 then
        flash(u714, u606)
    end

    local v5 = false

    if v3 < 0.25 then
        v5 = v2 > 0
    end

    setLow(v5)

    u702 = v2
    u703 = v1
end

local function paintArmour(a1, a2)
    -- Line: 443
    -- upvalues: u630 (val), u736 (val), setFill (val)
    -- types: a1: userdata, a2: boolean?
    local v1, v2
    local Attribute = a1:GetAttribute("Armour")
    u630.Text = string.format("%d%%", (math.round((if type(Attribute) ~= "number" then 0 else if Attribute ~= Attribute then 0 else math.clamp(Attribute, 0, 0.8)) * 100)))
    u630.TextTransparency = if not (v2 > 0) then 0.5 else 0
    local v3 = v2 / 0.8 * 5

    for i, j in u736 do
        v1 = v3 - (i - 1)
        setFill(j, v1, a2)
    end
end

local function paintHunger(a1, a2)
    -- Line: 453
    -- upvalues: CONFIG (val), u553 (val), setFill (val), u539 (val), u759 (val), u767 (val), u535 (val), u482 (val)
    -- upvalues: u636 (val), setHungry (val)
    -- types: a1: userdata, a2: boolean?
    local MAX_2, v1
    local Attribute = a1:GetAttribute("Hunger")
    u553.Text = string.format("%d", (math.round(if type(Attribute) ~= "number" or Attribute ~= Attribute then CONFIG.MAX else math.clamp(Attribute, 0, CONFIG.MAX))))

    setFill(u539, MAX_2 / CONFIG.MAX, a2)

    u539.BackgroundColor3 = if not (MAX_2 <= 0) then
        if not (MAX_2 < CONFIG.LOW) then u535 else u767
    else
        u759
    u553.TextColor3 = if not (MAX_2 < CONFIG.LOW) then u482 else v1
    u636.Visible = MAX_2 < CONFIG.LOW
    u636.Text = if not (MAX_2 <= 0) then "Hungry - no healing until you eat" else "Starving - eat something"
    u636.TextColor3 = v1

    setHungry(if not (MAX_2 < CONFIG.LOW) then nil else v1, MAX_2 <= 0)
end

local function paintShown() -- Line: 467; upvalues: LocalPlayer (val), u474 (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = false

        if Character:FindFirstChildOfClass("Humanoid") ~= nil then
            v1 = false

            if LocalPlayer:GetAttribute("Loading") ~= true then
                v1 = false

                if LocalPlayer:GetAttribute("InMenu") ~= true then
                    v1 = false

                    if LocalPlayer:GetAttribute("Transition") ~= true then
                        v1 = Character:GetAttribute("InShip") == nil
                    end
                end
            end
        end
    end

    u474.Visible = v1
end

;(LocalPlayer:GetAttributeChangedSignal("Loading")):Connect(paintShown)
;(LocalPlayer:GetAttributeChangedSignal("InMenu")):Connect(paintShown)
;(LocalPlayer:GetAttributeChangedSignal("Transition")):Connect(paintShown)

local u811 = {}

local function hookChar(a1)
    -- Line: 481
    -- upvalues: u811 (val), LocalPlayer (val), u702 (ref), u714 (val), u606 (val), paintHealth (val), paintArmour (val)
    -- upvalues: paintHunger (val), paintShown (val)
    -- types: a1: userdata
    for i, j in u811 do
        j:Disconnect()
    end

    table.clear(u811)

    local Humanoid = a1:WaitForChild("Humanoid", 10)

    if Humanoid and LocalPlayer.Character == a1 then
        u702 = -1
        u714.BackgroundColor3 = u606

        paintHealth(Humanoid, true)
        paintArmour(a1, true)
        paintHunger(a1, true)

        table.insert(
            u811,
            (Humanoid.HealthChanged:Connect(function() -- Line: 497; upvalues: paintHealth (upval), Humanoid (val)
                paintHealth(Humanoid)
            end))
        )

        table.insert(
            u811,
            ((Humanoid:GetPropertyChangedSignal("MaxHealth")):Connect(function()
                -- Line: 503
                -- upvalues: paintHealth (upval), Humanoid (val)
                paintHealth(Humanoid)
            end))
        )

        table.insert(
            u811,
            ((a1:GetAttributeChangedSignal("Armour")):Connect(function()
                -- Line: 509
                -- upvalues: paintArmour (upval), a1 (val)
                paintArmour(a1)
            end))
        )

        table.insert(
            u811,
            ((a1:GetAttributeChangedSignal("Hunger")):Connect(function()
                -- Line: 515
                -- upvalues: paintHunger (upval), a1 (val)
                paintHunger(a1)
            end))
        )

        table.insert(u811, ((a1:GetAttributeChangedSignal("InShip")):Connect(paintShown)))
        paintShown()
    end
end

LocalPlayer.CharacterAdded:Connect(hookChar)

LocalPlayer.CharacterRemoving:Connect(function() -- Line: 523; upvalues: u474 (val)
    u474.Visible = false
end)

if LocalPlayer.Character then
    task.spawn(hookChar, LocalPlayer.Character)
end