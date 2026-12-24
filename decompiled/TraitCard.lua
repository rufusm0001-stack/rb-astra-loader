-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.TraitCard
-- Decompile time: 29.83 ms

local Frame_9, v1, v2
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local u35 = require(Shared:WaitForChild("Traits"))
local Sfx = require(Shared:WaitForChild("Sfx"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local LocalPlayer = Players.LocalPlayer
local INK = UIStyle.INK
local WHITE = UIStyle.WHITE
local GREY = UIStyle.GREY
local WARM = UIStyle.WARM
local DANGER = UIStyle.DANGER
local u58 = Color3.fromRGB(236, 158, 148)
local u61 = UIStyle.font(Enum.FontWeight.Heavy)
local u64 = UIStyle.font(Enum.FontWeight.Bold)
local u67 = UIStyle.font(Enum.FontWeight.SemiBold)
local u68 = {
    Titanborn = true,
    PaleKin = true,
    Starmarked = true,
    Silverhair = true,
    Emberhair = true,
    Ashen = true,
    Sunkissed = true,
    Freckled = true,
}

local function info(a1, a2, a3, a4) -- Line: 75; types: a1: number, a4: number?
    return TweenInfo.new(a1, a2, a3, 0, false, a4 or 0)
end

local function after(a1, a2) -- Line: 78; upvalues: info (val); types: a1: number, a2: number
    return info(a1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, a2)
end

local Quint = Enum.EasingStyle.Quint
local Quad = Enum.EasingStyle.Quad
local Out = Enum.EasingDirection.Out
local InOut = Enum.EasingDirection.InOut
local u82 = TweenInfo.new(0.42, Quint, Out, 0, false, 0)
local Back = Enum.EasingStyle.Back
local u92 = TweenInfo.new(0.45, Back, Out, 0, false, 0)
local In = Enum.EasingDirection.In
local u102 = TweenInfo.new(0.3, Quad, In, 0, false, 0)
local In_2 = Enum.EasingDirection.In
local u112 = TweenInfo.new(0.45, Quad, In_2, 0, false, 0)
local Quad_2 = Enum.EasingStyle.Quad
local Out_2 = Enum.EasingDirection.Out
local u123 = TweenInfo.new(0.25, Quad_2, Out_2, 0, false, 0)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TraitCard"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 5
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u136 = {}

local function tw(a1, a2, a3)
    -- Line: 99
    -- upvalues: TweenService (val), u136 (val)
    -- types: a1: userdata, a2: userdata, a3: table
    local v1 = TweenService:Create(a1, a2, a3)
    v1:Play()
    table.insert(u136, v1)

    return v1
end

local function frame(a1, a2, a3, a4) -- Line: 106; types: a1: userdata, a2: userdata, a3: number, a4: number
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a2
    Frame.BackgroundTransparency = a3
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a4
    Frame.Parent = a1

    return Frame
end

local function rect(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 116
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number, a6: userdata, a7: number, a8: number
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a6
    Frame.BackgroundTransparency = a7
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a8
    Frame.Parent = a1
    Frame.Position = UDim2.fromOffset(a2, a3)
    Frame.Size = UDim2.fromOffset(a4, a5)

    return Frame
end

local function text(a1, a2, a3, a4) -- Line: 123; types: a1: userdata, a2: userdata, a3: userdata, a4: number
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = a2
    TextLabel.TextColor3 = a3
    TextLabel.TextSize = a4
    TextLabel.TextTransparency = 1
    TextLabel.Text = ""
    TextLabel.Parent = a1

    return TextLabel
end

local function band(a1, a2, a3) -- Line: 136; types: a1: userdata, a2: number, a3: number
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = a2
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - a3, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(a3 + 0.5, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Offset = Vector2.new(-1.1, 0)
    UIGradient.Parent = a1

    return UIGradient
end

local u146 = Vector2.new(-1.1, 0)
local u150 = Vector2.new(1.1, 0)
local TextButton = Instance.new("TextButton")
TextButton.Name = "Box"
TextButton.AnchorPoint = Vector2.new(0.5, 0)
TextButton.Size = UDim2.fromOffset(460, 140)
TextButton.BackgroundTransparency = 1
TextButton.BorderSizePixel = 0
TextButton.AutoButtonColor = false
TextButton.Selectable = false
TextButton.Text = ""
TextButton.Visible = false
TextButton.Parent = ScreenGui
local UIScale = Instance.new("UIScale")
UIScale.Parent = TextButton
local CanvasGroup = Instance.new("CanvasGroup")
CanvasGroup.Name = "Chrome"
CanvasGroup.BackgroundTransparency = 1
CanvasGroup.Size = UDim2.fromScale(1, 1)
CanvasGroup.ZIndex = 1
CanvasGroup.Parent = TextButton
local Frame_6 = Instance.new("Frame")
Frame_6.BackgroundColor3 = INK
Frame_6.BackgroundTransparency = 0
Frame_6.BorderSizePixel = 0
Frame_6.ZIndex = 1
Frame_6.Parent = CanvasGroup
Frame_6.Position = UDim2.fromOffset(15, 0)
Frame_6.Size = UDim2.fromOffset(445, 17)
local Frame_7 = Instance.new("Frame")
Frame_7.BackgroundColor3 = INK
Frame_7.BackgroundTransparency = 0
Frame_7.BorderSizePixel = 0
Frame_7.ZIndex = 1
Frame_7.Parent = CanvasGroup
Frame_7.Position = UDim2.fromOffset(0, 16)
Frame_7.Size = UDim2.fromOffset(460, 108)
local Frame_8 = Instance.new("Frame")
Frame_8.BackgroundColor3 = INK
Frame_8.BackgroundTransparency = 0
Frame_8.BorderSizePixel = 0
Frame_8.ZIndex = 1
Frame_8.Parent = CanvasGroup
Frame_8.Position = UDim2.fromOffset(0, 123)
Frame_8.Size = UDim2.fromOffset(445, 17)

local function chamfer(a1, a2, a3, a4)
    -- Line: 178
    -- upvalues: CanvasGroup (val), INK (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.ClipsDescendants = true
    Frame.Position = UDim2.fromOffset(a1, a2)
    Frame.Size = UDim2.fromOffset(16, 16)
    Frame.ZIndex = 1
    Frame.Parent = CanvasGroup
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = INK
    v1.BackgroundTransparency = 0
    v1.BorderSizePixel = 0
    v1.ZIndex = 1
    v1.Parent = Frame
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromOffset(a3, a4)
    v1.Size = UDim2.fromOffset(22.627416997969522, 22.627416997969522)
    v1.Rotation = 45
end

chamfer(0, 0, 16, 16)
chamfer(444, 124, 0, 0)

for i = 2, 138, 4 do
    v1 = math.max(0, 16 - i)
    v2 = 460 - (math.max(0, i - 124)) - v1
    Frame_9 = Instance.new("Frame")
    Frame_9.BackgroundColor3 = WHITE
    Frame_9.BackgroundTransparency = 0.955
    Frame_9.BorderSizePixel = 0
    Frame_9.ZIndex = 2
    Frame_9.Parent = CanvasGroup
    Frame_9.Position = UDim2.fromOffset(v1, i)
    Frame_9.Size = UDim2.fromOffset(v2, 1)
end

local Frame = Instance.new("Frame")
Frame.BackgroundColor3 = WHITE
Frame.BackgroundTransparency = 0.86
Frame.BorderSizePixel = 0
Frame.ZIndex = 3
Frame.Parent = CanvasGroup
Frame.Position = UDim2.fromOffset(16, 0)
Frame.Size = UDim2.fromOffset(428, 140)
local u296 = band(Frame, 20, 0.07)

local function diag(a1, a2, a3, a4, a5)
    -- Line: 204
    -- upvalues: CanvasGroup (val)
    -- types: a1: number, a2: number, a3: number, a4: userdata, a5: number
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = a4
    v1.BackgroundTransparency = a5
    v1.BorderSizePixel = 0
    v1.ZIndex = 4
    v1.Parent = CanvasGroup
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromOffset(a1, a2)
    v1.Size = UDim2.fromOffset(23.627416997969522, a3)
    v1.Rotation = -45

    return v1
end

local Frame_10 = Instance.new("Frame")
Frame_10.BackgroundColor3 = WHITE
Frame_10.BackgroundTransparency = 0
Frame_10.BorderSizePixel = 0
Frame_10.ZIndex = 4
Frame_10.Parent = CanvasGroup
Frame_10.Position = UDim2.fromOffset(16, 0)
Frame_10.Size = UDim2.fromOffset(444, 2)

diag(8, 8, 2, WHITE, 0)

local Frame_11 = Instance.new("Frame")
Frame_11.BackgroundColor3 = WHITE
Frame_11.BackgroundTransparency = 0.7
Frame_11.BorderSizePixel = 0
Frame_11.ZIndex = 4
Frame_11.Parent = CanvasGroup
Frame_11.Position = UDim2.fromOffset(459, 0)
Frame_11.Size = UDim2.fromOffset(1, 124)
local Frame_12 = Instance.new("Frame")
Frame_12.BackgroundColor3 = WHITE
Frame_12.BackgroundTransparency = 0.7
Frame_12.BorderSizePixel = 0
Frame_12.ZIndex = 4
Frame_12.Parent = CanvasGroup
Frame_12.Position = UDim2.fromOffset(0, 139)
Frame_12.Size = UDim2.fromOffset(444, 1)
local Frame_2 = Instance.new("Frame")
Frame_2.BackgroundColor3 = WHITE
Frame_2.BackgroundTransparency = 0
Frame_2.BorderSizePixel = 0
Frame_2.ZIndex = 4
Frame_2.Parent = CanvasGroup
Frame_2.Position = UDim2.fromOffset(0, 15)
Frame_2.Size = UDim2.fromOffset(3, 125)
local u367 = diag(452, 132, 2, WHITE, 0)
local v3 = if not UIStyle.isTouch() then 12 else 15
local u377 = Instance.new("TextLabel")
u377.BackgroundTransparency = 1
u377.FontFace = u64
u377.TextColor3 = WHITE
u377.TextSize = v3
u377.TextTransparency = 1
u377.Text = ""
u377.Parent = TextButton
u377.Size = UDim2.fromOffset(220, 16)
u377.TextXAlignment = Enum.TextXAlignment.Left
u377.Text = UIStyle.spaced("Your genes")
u377.ZIndex = 2
local v4 = if not UIStyle.isTouch() then 12 else 15
local u406 = Instance.new("TextLabel")
u406.BackgroundTransparency = 1
u406.FontFace = u64
u406.TextColor3 = GREY
u406.TextSize = v4
u406.TextTransparency = 1
u406.Text = ""
u406.Parent = TextButton
u406.AnchorPoint = Vector2.new(1, 0)
u406.Position = UDim2.fromOffset(442, 7)
u406.Size = UDim2.fromOffset(90, 16)
u406.TextXAlignment = Enum.TextXAlignment.Right
u406.RichText = true
u406.ZIndex = 2
local Frame_3 = Instance.new("Frame")
Frame_3.BackgroundColor3 = WHITE
Frame_3.BackgroundTransparency = 1
Frame_3.BorderSizePixel = 0
Frame_3.ZIndex = 2
Frame_3.Parent = TextButton
Frame_3.Position = UDim2.fromOffset(16, 29)
Frame_3.Size = UDim2.fromOffset(0, 1)
local Frame_4 = Instance.new("Frame")
Frame_4.BackgroundColor3 = WHITE
Frame_4.BackgroundTransparency = 1
Frame_4.BorderSizePixel = 0
Frame_4.ZIndex = 3
Frame_4.Parent = TextButton
Frame_4.Position = UDim2.fromOffset(16, 28.5)
Frame_4.Size = UDim2.fromOffset(0, 2)
local Frame_5 = Instance.new("Frame")
Frame_5.BackgroundColor3 = WARM
Frame_5.BackgroundTransparency = 1
Frame_5.BorderSizePixel = 0
Frame_5.ZIndex = 3
Frame_5.Parent = TextButton
Frame_5.Position = UDim2.fromOffset(16, 0)
Frame_5.Size = UDim2.fromOffset(70, 2)
local v5 = Instance.new("UIGradient")
v5.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    (NumberSequenceKeypoint.new(1, 1)),
})
v5.Parent = Frame_5
local u501 = Instance.new("Frame")
u501.Name = "Stage"
u501.BackgroundTransparency = 1
u501.Position = UDim2.fromOffset(12, 32)
u501.Size = UDim2.fromOffset(436, 100)
u501.ClipsDescendants = true
u501.ZIndex = 2
u501.Parent = TextButton

local function slot()
    -- Line: 259
    -- upvalues: u501 (val), INK (val), UIStyle (val), WHITE (val), u35 (val), band (val), u64 (val), GREY (val)
    -- upvalues: u61 (val), u67 (val)
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Parent = u501
    local Frame_2 = Instance.new("Frame")
    Frame_2.BackgroundTransparency = 1
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.new(0, 34, 0.5, 0)
    Frame_2.Size = UDim2.fromOffset(50, 50)
    Frame_2.Parent = Frame
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame_2
    local v1 = Instance.new("Frame")
    v1.BackgroundColor3 = INK
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = 1
    v1.Parent = Frame_2
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, 0.5)
    v1.Size = UDim2.fromScale(0.86, 0.86)
    local v2 = UIStyle.stroke(v1, 1)
    v2.Thickness = 1.5
    local v3 = Instance.new("Frame")
    v3.BackgroundColor3 = WHITE
    v3.BackgroundTransparency = 1
    v3.BorderSizePixel = 0
    v3.ZIndex = 2
    v3.Parent = Frame_2
    v3.Size = UDim2.fromScale(1, 1)

    UIStyle.corner(v3, UIStyle.RADIUS_SMALL)

    local v4 = UIStyle.stroke(v3, 1)
    v4.Thickness = 1.5
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = UDim2.fromScale(0.74, 0.74)
    ImageLabel.Image = u35.ICON_ATLAS
    ImageLabel.ImageTransparency = 1
    ImageLabel.ZIndex = 1
    ImageLabel.Parent = v3
    local v5 = Instance.new("Frame")
    v5.BackgroundColor3 = WHITE
    v5.BackgroundTransparency = 0.25
    v5.BorderSizePixel = 0
    v5.ZIndex = 2
    v5.Parent = v3
    v5.Size = UDim2.fromScale(1, 1)

    UIStyle.corner(v5, UIStyle.RADIUS_SMALL)

    local v6 = band(v5, 45, 0.12)
    v5 = Instance.new("TextLabel")
    v5.BackgroundTransparency = 1
    v5.FontFace = u64
    v5.TextColor3 = GREY
    v5.TextSize = 11
    v5.TextTransparency = 1
    v5.Text = ""
    v5.Parent = Frame
    v5.AutomaticSize = Enum.AutomaticSize.X
    v5.Size = UDim2.fromOffset(0, 16)
    v5.BackgroundColor3 = INK
    v5.BackgroundTransparency = 1

    UIStyle.corner(v5, UIStyle.RADIUS_SMALL)

    local v7 = UIStyle.stroke(v5, 1, GREY)
    local UIPadding = Instance.new("UIPadding")
    local v8 = UDim.new(0, 7)
    local v9 = UDim.new(0, 7)
    UIPadding.PaddingLeft = v8
    UIPadding.PaddingRight = v9
    UIPadding.Parent = v5
    local v10 = Instance.new("TextLabel")
    v10.BackgroundTransparency = 1
    v10.FontFace = u61
    v10.TextColor3 = WHITE
    v10.TextSize = 28
    v10.TextTransparency = 1
    v10.Text = ""
    v10.Parent = Frame
    v10.TextScaled = true
    v10.TextXAlignment = Enum.TextXAlignment.Left
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = 30
    UITextSizeConstraint.MinTextSize = 14
    UITextSizeConstraint.Parent = v10
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.45, 0),
        NumberSequenceKeypoint.new(0.55, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Parent = v10
    v9 = Instance.new("Frame")
    v9.BackgroundColor3 = WHITE
    v9.BackgroundTransparency = 1
    v9.BorderSizePixel = 0
    v9.ZIndex = 1
    v9.Parent = Frame
    v9.Position = UDim2.fromOffset(76, 63)
    local v11 = Instance.new("TextLabel")
    v11.BackgroundTransparency = 1
    v11.FontFace = u67
    v11.TextColor3 = GREY
    v11.TextSize = 14
    v11.TextTransparency = 1
    v11.Text = ""
    v11.Parent = Frame
    v11.Size = UDim2.fromOffset(356, 18)
    v11.TextXAlignment = Enum.TextXAlignment.Left
    v11.TextTruncate = Enum.TextTruncate.AtEnd

    return {
        root = Frame,
        holder = Frame_2,
        holderScale = UIScale,
        diamond = v1,
        diamondStroke = v2,
        emblem = v3,
        emblemStroke = v4,
        icon = ImageLabel,
        glintGrad = v6,
        tag = v5,
        tagStroke = v7,
        name = v10,
        nameGrad = UIGradient,
        underline = v9,
        desc = v11,
    }
end

local u534 = {}
u534[1] = (slot())
u534[2] = (slot())
local u542 = Instance.new("Frame")
u542.Name = "Summary"
u542.BackgroundTransparency = 1
u542.Size = UDim2.fromScale(1, 1)
u542.Parent = u501
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = u542
local u560 = {}

local function cell(a1)
    -- Line: 351
    -- upvalues: u560 (val), u542 (val), WHITE (val), UIStyle (val), u35 (val), u64 (val)
    -- types: a1: number
    local v1 = u560[a1]

    if v1 then
        return v1
    end

    v1 = Instance.new("Frame")
    v1.BackgroundColor3 = WHITE
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = 1
    v1.Parent = u542
    v1.LayoutOrder = a1

    UIStyle.corner(v1, UIStyle.RADIUS_SMALL)

    local v2 = UIStyle.stroke(v1, 1)
    v2.Thickness = 1.5
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = v1
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = UDim2.fromScale(0.74, 0.74)
    ImageLabel.Image = u35.ICON_ATLAS
    ImageLabel.Parent = v1
    local v3 = Instance.new("TextLabel")
    v3.BackgroundTransparency = 1
    v3.FontFace = u64
    v3.TextColor3 = WHITE
    v3.TextSize = 11
    v3.TextTransparency = 1
    v3.Text = ""
    v3.Parent = v1
    v3.AnchorPoint = Vector2.new(1, 1)
    v3.Position = UDim2.new(1, 8, 1, 6)
    v3.Size = UDim2.fromOffset(34, 14)
    v3.TextXAlignment = Enum.TextXAlignment.Right
    v3.TextStrokeColor3 = Color3.new(0, 0, 0)
    v3.TextStrokeTransparency = 1
    v3.ZIndex = 2
    local v4 = {
        box = v1,
        stroke = v2,
        scale = UIScale,
        icon = ImageLabel,
        badge = v3,
    }
    u560[a1] = v4

    return v4
end

local function sound(a1, a2, a3) -- Line: 384; upvalues: Sfx (val), ScreenGui (val); types: a1: string, a3: number
    local Sound = Instance.new("Sound")
    Sound.Name = a1

    Sfx.apply(Sound, a2, a3)

    Sound.Parent = ScreenGui

    return Sound
end

local SeatLock = Sfx.Ships.SeatLock
local u576 = Instance.new("Sound")
u576.Name = "TraitTick"

Sfx.apply(u576, SeatLock, 0.8)

u576.Parent = ScreenGui
local v6 = Sfx.HeavyWhoosh[2]
local u588 = Instance.new("Sound")
u588.Name = "TraitWhoosh"

Sfx.apply(u588, v6, 0.45)

u588.Parent = ScreenGui
local thump = Sfx.HeavyImpact.thump
local u600 = Instance.new("Sound")
u600.Name = "TraitThump"

Sfx.apply(u600, thump, 0.5)

u600.Parent = ScreenGui

local function play(a1, a2) -- Line: 394; types: a1: userdata, a2: number
    a1.PlaybackSpeed = a2
    a1.TimePosition = 0

    a1:Play()
end

local function hideSlot(a1) -- Line: 401; upvalues: u146 (val); types: a1: table
    a1.root.Position = UDim2.fromOffset(0, 0)
    local name = a1.name
    local desc = a1.desc
    local tag = a1.tag
    name.TextTransparency = 1
    desc.TextTransparency = 1
    tag.TextTransparency = 1
    local tag_2 = a1.tag
    local tagStroke = a1.tagStroke
    tag_2.BackgroundTransparency = 1
    tagStroke.Transparency = 1
    local icon = a1.icon
    local emblem = a1.emblem
    icon.ImageTransparency = 1
    emblem.BackgroundTransparency = 1
    local emblemStroke = a1.emblemStroke
    local diamondStroke = a1.diamondStroke
    emblemStroke.Transparency = 1
    diamondStroke.Transparency = 1
    a1.underline.BackgroundTransparency = 1
    a1.glintGrad.Offset = u146
end

local function clear()
    -- Line: 411
    -- upvalues: u136 (val), TextButton (val), u542 (val), CanvasGroup (val), u296 (val), u146 (val), Frame_2 (val)
    -- upvalues: u367 (val), WHITE (val), u377 (val), u406 (val), Frame_3 (val), Frame_4 (val), Frame_5 (val)
    -- upvalues: u534 (val), hideSlot (val), u560 (val)
    for i, j in u136 do
        j:Cancel()
    end

    table.clear(u136)

    TextButton.Visible = false
    u542.Visible = false
    CanvasGroup.GroupTransparency = 1
    u296.Offset = u146
    Frame_2.BackgroundColor3 = WHITE
    u367.BackgroundColor3 = WHITE
    u377.TextTransparency = 1
    u406.TextTransparency = 1
    local v1 = UDim2.fromOffset(0, 1)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Size = v1
    v1 = UDim2.fromOffset(0, 2)
    Frame_4.BackgroundTransparency = 1
    Frame_4.Size = v1
    Frame_5.BackgroundTransparency = 1

    for k, n in u534 do
        hideSlot(n)
    end

    for m, i5 in u560 do
        i5.box.Visible = false
    end
end

clear()

local function topY() -- Line: 434; upvalues: GuiService (val)
    return math.max(GuiService.TopbarInset.Max.Y, 80) + 8
end

local function fit() -- Line: 438; upvalues: Workspace (val), UIScale (val), UIStyle (val)
    local CurrentCamera = Workspace.CurrentCamera
    local ViewportSize = if not CurrentCamera then
        Vector2.new(1280, 720)
    else
        CurrentCamera.ViewportSize
    local v1 = math.min(ViewportSize.X / 1000, ViewportSize.Y / 640)
    local v2 = UIStyle.GamepadUI.tvBoost()
    UIScale.Scale = math.clamp(v1, if not UIStyle.isTouch() then 0.55 else 0.8, v2)
end

local function sweep(a1, a2)
    -- Line: 445
    -- upvalues: Frame (val), u296 (val), u146 (val), Quad (val), InOut (val), u150 (val), TweenService (val)
    -- upvalues: u136 (val)
    -- types: a1: userdata, a2: number
    Frame.BackgroundColor3 = a1
    Frame.BackgroundTransparency = a2
    u296.Offset = u146
    local v1 = TweenService:Create(
        u296,
        TweenInfo.new(0.55, Quad, InOut, 0, false, 0.12),
        {Offset = u150}
    )

    v1:Play()
    table.insert(u136, v1)
end

local function reveal(a1, a2, a3, a4)
    -- Line: 452
    -- upvalues: u35 (val), u68 (val), DANGER (val), WARM (val), WHITE (val), hideSlot (val), u82 (val)
    -- upvalues: TweenService (val), u136 (val), u58 (val), Quint (val), Out (val), UIStyle (val), INK (val), GREY (val)
    -- upvalues: u92 (val), Quad (val), InOut (val), u150 (val), Frame_2 (val), u123 (val), u367 (val), Frame (val)
    -- upvalues: u296 (val), u146 (val), Frame_5 (val), Frame_4 (val), u588 (val), u576 (val), u600 (val)
    -- types: a1: table, a3: number, a4: string?
    local v1
    local v2 = false

    if a2 ~= nil then
        v2 = u35.DOWNSIDE[a2.id] == true
    end

    local v3 = not v2

    if v3 then
        v3 = false

        if a2 ~= nil then
            v3 = u68[a2.id] == true
        end
    end

    local v4 = if not v2 then if not v3 then WHITE else WARM else DANGER
    hideSlot(a1)

    a1.root.Position = UDim2.fromOffset(44, 0)
    local root = a1.root
    local v5 = {Position = UDim2.fromOffset(0, 0)}
    local v6 = TweenService:Create(root, u82, v5)

    v6:Play()
    table.insert(u136, v6)

    a1.name.Text = a4
        or (if not a2 then
            ""
        else
            (string.upper(a2.name))
                .. (if not (a3 > 1) then "" else string.format("  x%g", a3)))
    local v7 = if not v2 then WHITE else u58
    a1.name.TextColor3 = v7

    if not a2 then
        local name_5 = a1.name
        local name_6 = a1.name
        v5 = UDim2.fromOffset(0, 34)
        v6 = UDim2.fromOffset(436, 32)
        name_5.Position = v5
        name_6.Size = v6
        a1.name.TextXAlignment = Enum.TextXAlignment.Center
    else
        local name_3 = a1.name
        local name_4 = a1.name
        v5 = UDim2.fromOffset(76, 28)
        v6 = UDim2.fromOffset(356, 32)
        name_3.Position = v5
        name_4.Size = v6
        a1.name.TextXAlignment = Enum.TextXAlignment.Left
    end

    a1.name.TextTransparency = 0
    a1.nameGrad.Offset = Vector2.new(-0.6, 0)
    v6 = TweenService:Create(
        a1.nameGrad,
        TweenInfo.new(0.5, Quint, Out, 0, false, 0.04),
        {Offset = Vector2.new(0.6, 0)}
    )

    v6:Play()
    table.insert(u136, v6)

    if not a2 then
        return
    end

    v5 = if not v2 then if not v3 then "Common" else "Rare" else "Flaw"
    a1.tag.Text = UIStyle.spaced(v5)
    v7 = if not v2 then if not v3 then INK else WARM else DANGER
    a1.tag.BackgroundColor3 = v7
    v7 = if not v3 then if not v2 then GREY else WHITE else INK
    a1.tag.TextColor3 = v7
    a1.tag.Position = UDim2.fromOffset(88, 9)
    local tag_4 = a1.tag
    local Quad_2 = Enum.EasingStyle.Quad
    local Out_2 = Enum.EasingDirection.Out
    v7 = TweenInfo.new(0.3, Quad_2, Out_2, 0, false, 0.1)
    v5 = {TextTransparency = 0, Position = UDim2.fromOffset(76, 9)}
    v5.BackgroundTransparency = if v2 then 0 else if not v3 then 0.3 else 0
    v6 = TweenService:Create(tag_4, v7, v5)

    v6:Play()
    table.insert(u136, v6)

    if not v2 and not v3 then
        local tagStroke = a1.tagStroke
        local Quad_3 = Enum.EasingStyle.Quad
        local Out_3 = Enum.EasingDirection.Out
        v6 = TweenService:Create(
            tagStroke,
            TweenInfo.new(0.3, Quad_3, Out_3, 0, false, 0.1),
            {Transparency = 0.5}
        )

        v6:Play()
        table.insert(u136, v6)
    end

    a1.underline.BackgroundColor3 = v4
    a1.underline.BackgroundTransparency = 0
    a1.underline.Size = UDim2.fromOffset(0, 2)
    v6 = TweenService:Create(
        a1.underline,
        TweenInfo.new(0.4, Quint, Out, 0, false, 0.18),
        {Size = UDim2.fromOffset(56, 2)}
    )

    v6:Play()
    table.insert(u136, v6)

    a1.desc.Text = a2.desc
    a1.desc.Position = UDim2.fromOffset(76, 73)
    local desc = a1.desc
    local Quad_4 = Enum.EasingStyle.Quad
    local Out_4 = Enum.EasingDirection.Out
    v7 = TweenInfo.new(0.35, Quad_4, Out_4, 0, false, 0.22)
    v5 = {TextTransparency = 0, Position = UDim2.fromOffset(76, 69)}
    v6 = TweenService:Create(desc, v7, v5)

    v6:Play()
    table.insert(u136, v6)

    v1, v7 = u35.icon(a2.id)

    if v1 and v7 then
        local icon = a1.icon
        local icon_2 = a1.icon
        icon.ImageRectOffset = v1
        icon_2.ImageRectSize = v7
    end

    v6 = if not v2 then WHITE else u58
    a1.icon.ImageColor3 = v6
    local emblemStroke = a1.emblemStroke
    local diamondStroke = a1.diamondStroke
    emblemStroke.Color = v4
    diamondStroke.Color = v4
    a1.holderScale.Scale = 0.55
    v7 = TweenService:Create(
        a1.holderScale,
        u92,
        {Scale = 1}
    )

    v7:Play()
    table.insert(u136, v7)

    local emblem = a1.emblem
    local Quad_5 = Enum.EasingStyle.Quad
    local Out_5 = Enum.EasingDirection.Out
    v1 = TweenService:Create(
        emblem,
        TweenInfo.new(0.25, Quad_5, Out_5, 0, false, 0),
        {BackgroundTransparency = 0.92}
    )

    v1:Play()
    table.insert(u136, v1)

    local emblemStroke_2 = a1.emblemStroke
    local Quad_6 = Enum.EasingStyle.Quad
    local Out_6 = Enum.EasingDirection.Out
    local v8 = TweenService:Create(
        emblemStroke_2,
        TweenInfo.new(0.25, Quad_6, Out_6, 0, false, 0),
        {Transparency = if v2 then 0.15 else if not v3 then 0.45 else 0.15}
    )

    v8:Play()
    table.insert(u136, v8)

    local icon_4 = a1.icon
    local Quad_7 = Enum.EasingStyle.Quad
    local Out_7 = Enum.EasingDirection.Out
    v8 = TweenService:Create(
        icon_4,
        TweenInfo.new(0.2, Quad_7, Out_7, 0, false, 0.05),
        {ImageTransparency = 0}
    )

    v8:Play()
    table.insert(u136, v8)

    a1.diamond.Rotation = 0
    v8 = TweenService:Create(
        a1.diamond,
        TweenInfo.new(0.6, Quint, Out, 0, false, 0.05),
        {Rotation = 45}
    )

    v8:Play()
    table.insert(u136, v8)

    local diamondStroke_2 = a1.diamondStroke
    local Quad_8 = Enum.EasingStyle.Quad
    local Out_8 = Enum.EasingDirection.Out
    v8 = TweenService:Create(
        diamondStroke_2,
        TweenInfo.new(0.3, Quad_8, Out_8, 0, false, 0.05),
        {Transparency = if v2 then 0.35 else if not v3 then 0.65 else 0.35}
    )

    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        a1.glintGrad,
        TweenInfo.new(0.45, Quad, InOut, 0, false, 0.3),
        {Offset = u150}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        Frame_2,
        u123,
        {BackgroundColor3 = v4}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        u367,
        u123,
        {BackgroundColor3 = v4}
    )
    v8:Play()
    table.insert(u136, v8)

    if not v2 then
        Frame.BackgroundColor3 = if not v3 then WHITE else WARM
        Frame.BackgroundTransparency = if not v3 then 0.86 else 0.72
        u296.Offset = u146
        local v9 = TweenService:Create(
            u296,
            TweenInfo.new(0.55, Quad, InOut, 0, false, 0.12),
            {Offset = u150}
        )

        v9:Play()
        table.insert(u136, v9)
    end

    if v3 then
        Frame_5.Position = UDim2.fromOffset(16, 0)
        Frame_5.BackgroundTransparency = 0
        local Quart = Enum.EasingStyle.Quart
        v8 = TweenService:Create(
            Frame_5,
            TweenInfo.new(0.6, Quart, InOut, 0, false, 0.1),
            {Position = UDim2.fromOffset(390, 0)}
        )

        v8:Play()
        table.insert(u136, v8)

        local Quad_9 = Enum.EasingStyle.Quad
        local Out_9 = Enum.EasingDirection.Out
        v8 = TweenService:Create(
            Frame_5,
            TweenInfo.new(0.2, Quad_9, Out_9, 0, false, 0.6),
            {BackgroundTransparency = 1}
        )

        v8:Play()
        table.insert(u136, v8)
    end

    Frame_4.BackgroundColor3 = v4
    Frame_4.BackgroundTransparency = 0
    Frame_4.Size = UDim2.fromOffset(0, 2)
    v4 = TweenService:Create(
        Frame_4,
        TweenInfo.new(1.7, Enum.EasingStyle.Linear),
        {Size = UDim2.fromOffset(428, 2)}
    )

    v4:Play()
    table.insert(u136, v4)

    u588.PlaybackSpeed = 1.3
    u588.TimePosition = 0

    u588:Play()

    if not v2 then
        v5 = u576
        v5.PlaybackSpeed = if not v3 then 0.95 else 1.15
        v5.TimePosition = 0

        v5:Play()

        return
    end

    u576.PlaybackSpeed = 0.75
    u576.TimePosition = 0

    u576:Play()

    u600.PlaybackSpeed = 0.9
    u600.TimePosition = 0

    u600:Play()
end

local function leave(a1, a2) -- Line: 539; upvalues: TweenService (val), u136 (val); types: a1: table, a2: userdata
    local v1 = TweenService:Create(
        a1.root,
        a2,
        {Position = UDim2.fromOffset(-50, 0)}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.name,
        a2,
        {TextTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.desc,
        a2,
        {TextTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.tag,
        a2,
        {TextTransparency = 1, BackgroundTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.tagStroke,
        a2,
        {Transparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.underline,
        a2,
        {BackgroundTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.icon,
        a2,
        {ImageTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.emblem,
        a2,
        {BackgroundTransparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.emblemStroke,
        a2,
        {Transparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)

    v1 = TweenService:Create(
        a1.diamondStroke,
        a2,
        {Transparency = 1}
    )
    v1:Play()
    table.insert(u136, v1)
end

local u696 = 0
local u697 = false
local u698 = false
local u699 = 0

local function hold(a1, a2)
    -- Line: 559
    -- upvalues: u698 (ref), u699 (ref), u696 (ref)
    -- types: a1: number, a2: number
    u698 = false
    u699 = os.clock()

    while os.clock() - u699 < a1 do
        if u698 or u696 ~= a2 then
            break
        end

        task.wait()
    end

    u698 = false

    return u696 == a2
end

local function show(a1, a2)
    -- Line: 569
    -- upvalues: u696 (ref), clear (val), fit (val), u35 (val), u697 (ref), GuiService (val), TextButton (val)
    -- upvalues: Out (val), TweenService (val), u136 (val), CanvasGroup (val), UIStyle (val), u377 (val), Quint (val)
    -- upvalues: u406 (val), Frame_3 (val), hold (val), reveal (val), u534 (val), u576 (val), leave (val), u102 (val)
    -- upvalues: Frame_4 (val), u123 (val), Frame_2 (val), WHITE (val), u367 (val), cell (val), u68 (val), DANGER (val)
    -- upvalues: WARM (val), u58 (val), u542 (val), Frame (val), u296 (val), u146 (val), Quad (val), InOut (val)
    -- upvalues: u150 (val), u112 (val), u560 (val)
    -- types: a1: userdata
    local Back_2, MutantCard, Out_4, Out_5, Out_6, Out_7, Quad_4, Quad_5, Quad_6, Quad_7, badge_3, badge_4, badge_5,
        box_2, icon_2, icon_3, icon_5, scale, stroke_3, v1, v2, v3, v4, v5, v6, v7, v8
    u696 = u696 + 1
    local v9 = u696

    clear()
    fit()

    local v10 = {}

    for i, j in u35.LIST do
        v8 = a2[j.id]

        if v8 then
            table.insert(
                v10,
                {d = j, lv = v8}
            )
        end
    end

    local v11 = #v10
    u697 = true
    local v12 = math.max(GuiService.TopbarInset.Max.Y, 80) + 8
    TextButton.Position = UDim2.new(0.5, 0, 0, v12 - 28)
    TextButton.Visible = true
    local Back = Enum.EasingStyle.Back
    v8 = TweenService:Create(
        TextButton,
        TweenInfo.new(0.5, Back, Out, 0, false, 0),
        {Position = UDim2.new(0.5, 0, 0, v12)}
    )

    v8:Play()
    table.insert(u136, v8)

    local Quad_2 = Enum.EasingStyle.Quad
    local Out_2 = Enum.EasingDirection.Out
    v8 = TweenService:Create(
        CanvasGroup,
        TweenInfo.new(0.3, Quad_2, Out_2, 0, false, 0),
        {GroupTransparency = UIStyle.PANEL_T}
    )

    v8:Play()
    table.insert(u136, v8)

    u377.Position = UDim2.fromOffset(8, 7)
    v8 = TweenService:Create(
        u377,
        TweenInfo.new(0.45, Quint, Out, 0, false, 0.1),
        {TextTransparency = 0, Position = UDim2.fromOffset(20, 7)}
    )

    v8:Play()
    table.insert(u136, v8)

    u406.Text = if not (v11 > 0) then "" else string.format("1  /  %d", v11)
    local Quad_3 = Enum.EasingStyle.Quad
    local Out_3 = Enum.EasingDirection.Out
    v8 = TweenService:Create(
        u406,
        TweenInfo.new(0.3, Quad_3, Out_3, 0, false, 0.2),
        {TextTransparency = 0}
    )

    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        Frame_3,
        TweenInfo.new(0.6, Quint, Out, 0, false, 0.15),
        {BackgroundTransparency = 0.82, Size = UDim2.fromOffset(428, 1)}
    )
    v8:Play()
    table.insert(u136, v8)

    if not hold(0.55, v9) then
        return
    end

    if v11 == 0 then
        reveal(u534[1], nil, 1, UIStyle.spaced("No notable genes"))

        u576.PlaybackSpeed = 0.9
        u576.TimePosition = 0

        u576:Play()

        if not hold(2.2, v9) then
            return
        end

        v11 = TweenService:Create(
            TextButton,
            u112,
            {Position = UDim2.new(0.5, 0, 0, v12 - 16)}
        )
        v11:Play()
        table.insert(u136, v11)

        v12 = TweenService:Create(
            CanvasGroup,
            u112,
            {GroupTransparency = 1}
        )
        v12:Play()
        table.insert(u136, v12)

        v10 = TweenService:Create(
            u377,
            u112,
            {TextTransparency = 1}
        )
        v10:Play()
        table.insert(u136, v10)

        v8 = TweenService:Create(
            u406,
            u112,
            {TextTransparency = 1}
        )
        v8:Play()
        table.insert(u136, v8)

        v8 = TweenService:Create(
            Frame_3,
            u112,
            {BackgroundTransparency = 1}
        )
        v8:Play()
        table.insert(u136, v8)

        v8 = TweenService:Create(
            Frame_4,
            u112,
            {BackgroundTransparency = 1}
        )
        v8:Play()
        table.insert(u136, v8)

        for i10, i11 in u534 do
            leave(i11, u112)
        end

        for i12, i13 in u560 do
            v3 = TweenService:Create(
                i13.box,
                u112,
                {BackgroundTransparency = 1}
            )
            v3:Play()
            table.insert(u136, v3)

            v3 = TweenService:Create(
                i13.stroke,
                u112,
                {Transparency = 1}
            )
            v3:Play()
            table.insert(u136, v3)

            v3 = TweenService:Create(
                i13.icon,
                u112,
                {ImageTransparency = 1}
            )
            v3:Play()
            table.insert(u136, v3)

            v3 = TweenService:Create(
                i13.badge,
                u112,
                {TextTransparency = 1, TextStrokeTransparency = 1}
            )
            v3:Play()
            table.insert(u136, v3)
        end

        if not hold(0.45, v9) then
            return
        end

        u697 = false
        clear()

        MutantCard = _G.MutantCard

        if MutantCard then
            local v13
            MutantCard(v13)
        end

        return
    end

    local v14 = nil
    local v15 = nil

    for k, n in v10, v14, v15 do
        if k > 1 then
            leave(u534[(k - 2) % 2 + 1], u102)
        end

        u406.Text = string.format("<font color=\"#FFFFFF\">%d</font>  /  %d", k, v11)
        reveal(u534[(k - 1) % 2 + 1], n.d, n.lv)

        if not hold(1.7, v9) then
            return
        end
    end

    leave(u534[(v11 - 1) % 2 + 1], u102)

    v8 = TweenService:Create(
        Frame_4,
        u123,
        {BackgroundTransparency = 1}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        Frame_2,
        u123,
        {BackgroundColor3 = WHITE}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        u367,
        u123,
        {BackgroundColor3 = WHITE}
    )
    v8:Play()
    table.insert(u136, v8)

    u406.Text = string.format("%d  /  %d", v11, v11)
    local v16 = math.min(44, (math.floor((436 - (v11 - 1) * 10) / v11)))
    v15 = nil
    v8 = nil

    for m, i5 in v10, v15, v8 do
        v1 = cell(m)
        v3 = not (u35.DOWNSIDE[i5.d.id] == true) and u68[i5.d.id] == true
        v4, v5 = u35.icon(i5.d.id)

        if v4 and v5 then
            icon_2 = v1.icon
            icon_3 = v1.icon
            icon_2.ImageRectOffset = v4
            icon_3.ImageRectSize = v5
        end

        v1.box.Size = UDim2.fromOffset(v16, v16)
        v1.box.BackgroundTransparency = 1
        v6 = if not v2 then if not v3 then WHITE else WARM else DANGER
        v1.stroke.Color = v6
        v1.stroke.Transparency = 1
        v6 = if not v2 then WHITE else u58
        v1.icon.ImageColor3 = v6
        v1.icon.ImageTransparency = 1
        v1.badge.Text = if not (1 < i5.lv) then "" else string.format("x%g", i5.lv)
        badge_3 = v1.badge
        badge_4 = v1.badge
        badge_3.TextTransparency = 1
        badge_4.TextStrokeTransparency = 1
        v1.scale.Scale = 0.4
        v1.box.Visible = true
        v5 = (m - 1) * 0.06 + 0.15
        scale = v1.scale
        Back_2 = Enum.EasingStyle.Back
        v4 = TweenService:Create(
            scale,
            TweenInfo.new(0.4, Back_2, Out, 0, false, v5 or 0),
            {Scale = 1}
        )

        v4:Play()
        table.insert(u136, v4)

        box_2 = v1.box
        Quad_4 = Enum.EasingStyle.Quad
        Out_4 = Enum.EasingDirection.Out
        v7 = TweenService:Create(
            box_2,
            TweenInfo.new(0.2, Quad_4, Out_4, 0, false, v5 or 0),
            {BackgroundTransparency = 0.92}
        )

        v7:Play()
        table.insert(u136, v7)

        stroke_3 = v1.stroke
        Quad_5 = Enum.EasingStyle.Quad
        Out_5 = Enum.EasingDirection.Out
        v7 = TweenService:Create(
            stroke_3,
            TweenInfo.new(0.2, Quad_5, Out_5, 0, false, v5 or 0),
            {Transparency = if v2 then 0.2 else if not v3 then 0.5 else 0.2}
        )

        v7:Play()
        table.insert(u136, v7)

        icon_5 = v1.icon
        Quad_6 = Enum.EasingStyle.Quad
        Out_6 = Enum.EasingDirection.Out
        v3 = TweenService:Create(
            icon_5,
            TweenInfo.new(0.2, Quad_6, Out_6, 0, false, v5 or 0),
            {ImageTransparency = 0}
        )

        v3:Play()
        table.insert(u136, v3)

        badge_5 = v1.badge
        Quad_7 = Enum.EasingStyle.Quad
        Out_7 = Enum.EasingDirection.Out
        v2 = TweenService:Create(
            badge_5,
            TweenInfo.new(0.2, Quad_7, Out_7, 0, false, v5 or 0),
            {TextTransparency = 0, TextStrokeTransparency = 0.4}
        )

        v2:Play()
        table.insert(u136, v2)
    end

    u542.Visible = true
    Frame.BackgroundColor3 = WHITE
    Frame.BackgroundTransparency = 0.86
    u296.Offset = u146
    v16 = TweenService:Create(
        u296,
        TweenInfo.new(0.55, Quad, InOut, 0, false, 0.12),
        {Offset = u150}
    )

    v16:Play()
    table.insert(u136, v16)

    u576.PlaybackSpeed = 1.05
    u576.TimePosition = 0

    u576:Play()

    if not hold(2.8, v9) then
        return
    end

    v11 = TweenService:Create(
        TextButton,
        u112,
        {Position = UDim2.new(0.5, 0, 0, v12 - 16)}
    )
    v11:Play()
    table.insert(u136, v11)

    v12 = TweenService:Create(
        CanvasGroup,
        u112,
        {GroupTransparency = 1}
    )
    v12:Play()
    table.insert(u136, v12)

    v10 = TweenService:Create(
        u377,
        u112,
        {TextTransparency = 1}
    )
    v10:Play()
    table.insert(u136, v10)

    v8 = TweenService:Create(
        u406,
        u112,
        {TextTransparency = 1}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        Frame_3,
        u112,
        {BackgroundTransparency = 1}
    )
    v8:Play()
    table.insert(u136, v8)

    v8 = TweenService:Create(
        Frame_4,
        u112,
        {BackgroundTransparency = 1}
    )
    v8:Play()
    table.insert(u136, v8)

    for i6, i7 in u534 do
        leave(i7, u112)
    end

    for i8, i9 in u560 do
        v3 = TweenService:Create(
            i9.box,
            u112,
            {BackgroundTransparency = 1}
        )
        v3:Play()
        table.insert(u136, v3)

        v3 = TweenService:Create(
            i9.stroke,
            u112,
            {Transparency = 1}
        )
        v3:Play()
        table.insert(u136, v3)

        v3 = TweenService:Create(
            i9.icon,
            u112,
            {ImageTransparency = 1}
        )
        v3:Play()
        table.insert(u136, v3)

        v3 = TweenService:Create(
            i9.badge,
            u112,
            {TextTransparency = 1, TextStrokeTransparency = 1}
        )
        v3:Play()
        table.insert(u136, v3)
    end

    if not hold(0.45, v9) then
        return
    end

    u697 = false
    clear()

    MutantCard = _G.MutantCard

    if MutantCard then
        MutantCard(a1)
    end
end

TextButton.Activated:Connect(function() -- Line: 681; upvalues: u697 (ref), u699 (ref), u698 (ref)
    if u697 and 0.25 < os.clock() - u699 then
        u698 = true
    end
end)

local function inWorld() -- Line: 687; upvalues: LocalPlayer (val)
    local v1 = false

    if LocalPlayer:GetAttribute("InMenu") ~= true then
        v1 = LocalPlayer:GetAttribute("Loading") ~= true
    end

    return v1
end

local u720 = 0

local function queue(a1)
    -- Line: 693
    -- upvalues: u720 (ref), LocalPlayer (val), show (val), u35 (val)
    -- types: a1: userdata
    u720 = u720 + 1
    local u3 = u720

    task.spawn(function()
        -- Line: 696
        -- upvalues: LocalPlayer (upval), u720 (upval), u3 (val), a1 (val), show (upval), u35 (upval)
        local v1
        task.wait(0.5)

        while true do
            v1 = false

            if LocalPlayer:GetAttribute("InMenu") ~= true then
                v1 = LocalPlayer:GetAttribute("Loading") ~= true
            end

            if v1 or u720 ~= u3 or LocalPlayer.Character ~= a1 then
                break
            end

            task.wait(0.5)
        end

        if u720 == u3 and LocalPlayer.Character == a1 and a1:GetAttribute("BornAt") ~= nil then
            show(a1, u35.decode(a1:GetAttribute("Traits")))
        end
    end)
end

LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 707
    -- upvalues: u696 (ref), u697 (ref), clear (val), u720 (ref), LocalPlayer (val), show (val), u35 (val)
    -- types: a1: userdata
    u696 = u696 + 1
    u697 = false

    clear()

    ;(a1:GetAttributeChangedSignal("Traits")):Connect(function()
        -- Line: 711
        -- upvalues: a1 (val), u720 (upval), LocalPlayer (upval), show (upval), u35 (upval)
        local u0 = a1
        u720 = u720 + 1
        local u3 = u720

        task.spawn(function()
            -- Line: 696
            -- upvalues: LocalPlayer (upval), u720 (upval), u3 (val), u0 (val), show (upval), u35 (upval)
            local v1
            task.wait(0.5)

            while true do
                v1 = false

                if LocalPlayer:GetAttribute("InMenu") ~= true then
                    v1 = LocalPlayer:GetAttribute("Loading") ~= true
                end

                if v1 or u720 ~= u3 or LocalPlayer.Character ~= u0 then
                    break
                end

                task.wait(0.5)
            end

            if u720 == u3 and LocalPlayer.Character == u0 and u0:GetAttribute("BornAt") ~= nil then
                show(u0, u35.decode(u0:GetAttribute("Traits")))
            end
        end)
    end)
end)

if LocalPlayer.Character then
    local Character = LocalPlayer.Character
    u696 = u696 + 1
    u697 = false

    clear()

    ;(Character:GetAttributeChangedSignal("Traits")):Connect(function()
        -- Line: 711
        -- upvalues: Character (val), u720 (ref), LocalPlayer (val), show (val), u35 (val)
        local u0 = Character
        u720 = u720 + 1
        local u3 = u720

        task.spawn(function()
            -- Line: 696
            -- upvalues: LocalPlayer (upval), u720 (upval), u3 (val), u0 (val), show (upval), u35 (upval)
            local v1
            task.wait(0.5)

            while true do
                v1 = false

                if LocalPlayer:GetAttribute("InMenu") ~= true then
                    v1 = LocalPlayer:GetAttribute("Loading") ~= true
                end

                if v1 or u720 ~= u3 or LocalPlayer.Character ~= u0 then
                    break
                end

                task.wait(0.5)
            end

            if u720 == u3 and LocalPlayer.Character == u0 and u0:GetAttribute("BornAt") ~= nil then
                show(u0, u35.decode(u0:GetAttribute("Traits")))
            end
        end)
    end)
end