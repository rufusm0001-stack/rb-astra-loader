-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Character
-- Decompile time: 173.31 ms

local __real_registers = {}
local v10, v15, v16, v17, v18
__real_registers[20] = game:GetService("Players")
__real_registers[21] = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
__real_registers[22] = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local MarketplaceService = game:GetService("MarketplaceService")
local GuiService = game:GetService("GuiService")
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
__real_registers[23] = __real_registers[21]:WaitForChild("Shared")
local SpinTraits = require(__real_registers[23]:WaitForChild("SpinTraits"))
local SpinReel = require(__real_registers[23]:WaitForChild("SpinReel"))
__real_registers[24] = require(__real_registers[23]:WaitForChild("TraitArt"))
local TraitStage = require(__real_registers[23]:WaitForChild("TraitStage"))
local UIStyle = require(__real_registers[23]:WaitForChild("UIStyle"))
local FXBudget = require(__real_registers[23]:WaitForChild("FXBudget"))
local Keybinds = require(__real_registers[23]:WaitForChild("Keybinds"))
local Sfx = require(__real_registers[23]:WaitForChild("Sfx"))
local u4055 = (__real_registers[21]:WaitForChild("Remotes")):WaitForChild("SpinTraits")
local LocalPlayer = __real_registers[20].LocalPlayer
local __G = _G
local WHITE = UIStyle.WHITE
local INK = UIStyle.INK
local GREY = UIStyle.GREY
local BODY = UIStyle.BODY
local spaced = UIStyle.spaced
local byId = SpinTraits.byId
local FontWeight = Enum.FontWeight
local REEL = SpinTraits.REEL
local u471 = 960
local u475 = 540
local u4088 = 150
local u4091 = false
local u4094 = nil
local u4097 = false
local u4100 = false
local u4103 = false
local u4106 = false
local u4109 = "idle"
local u4112 = Random.new()
local u4115 = nil
local u4118 = 0

local function tierColor(a1) -- Line: 68; upvalues: byId (val), SpinTraits (val), WHITE (val); types: a1: string?
    local v1 = a1 and byId[a1]

    if v1 then
        return SpinTraits.TIER_COLOR[v1.tier]
    end

    return WHITE
end

local function roomColor(a1)
    -- Line: 72
    -- upvalues: TraitStage (val), byId (val), SpinTraits (val), WHITE (val)
    -- types: a1: string?
    local v1
    local color = TraitStage.color

    if a1 and color then
        local v2 = color(a1)

        if v2 then
            return v2
        end

        v1 = a1 and byId[a1]

        if v1 then
            return SpinTraits.TIER_COLOR[v1.tier]
        end

        return WHITE
    end

    v1 = a1 and byId[a1]

    if v1 then
        return SpinTraits.TIER_COLOR[v1.tier]
    end

    return WHITE
end

local function precious(a1) -- Line: 76; upvalues: byId (val), SpinTraits (val); types: a1: string?
    local v1 = a1 and byId[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = SpinTraits.PRECIOUS[v1.tier] == true
    end

    return v2
end

local function percent(a1) -- Line: 80; types: a1: number
    return string.gsub(string.gsub(string.format("%.3f", a1), "0+$", ""), "%.$", "")
        .. "%"
end

local function odds() -- Line: 85; upvalues: u4094 (ref), SpinTraits (val)
    local v1 = {}
    local v2 = u4094

    if v2 then
        for i, j in v2.slots do
            if j.id ~= "" then
                v1[j.id] = true
            end
        end
    end

    return SpinTraits.oddsFor(v1)
end

local u4124 = nil
local u4127 = {}
local u142 = 0
local u4130 = nil
local u144 = {id = 9117280800, volume = 2.3, region = {0.15, 0.3}}

local function sound(a1, a2, a3)
    -- Line: 104
    -- upvalues: u4124 (ref), SoundService (val), Sfx (val), u4112 (val)
    -- types: a2: number, a3: number?
    local v1 = u4124

    if not v1 then
        v1 = Instance.new("Folder")
        v1.Name = "CharacterSounds"
        v1.Parent = SoundService
        u4124 = v1
    end

    local Sound = Instance.new("Sound")
    Sfx.apply(Sound, a1, a2)

    Sound.PlaybackSpeed = (a1.speed or 1) * (a3 or u4112:NextNumber(0.92, 1.08))
    Sound.TimePosition = if not a1.region then 0 else a1.region[1]
    Sound.Parent = v1

    return Sound
end

local function play(a1, a2, a3) -- Line: 119; upvalues: sound (val); types: a2: number, a3: number?
    if a1 then
        local u7 = sound(a1, a2, a3)
        u7.Ended:Once(function() -- Line: 122; upvalues: u7 (val)
            u7:Destroy()
        end)

        u7:Play()
        task.delay(6, u7.Destroy, u7)
    end
end

local function tick_(a1)
    -- Line: 129
    -- upvalues: u142 (ref), u4127 (val), sound (val), u144 (val), u4112 (val)
    -- types: a1: number
    u142 = u142 % 4 + 1
    local v1 = u4127[u142]

    if not v1 or not v1.Parent then
        v1 = sound(u144, 0.6)
        u4127[u142] = v1
    end

    v1.PlaybackSpeed = a1 * 0.5 + 0.85 + u4112:NextNumber(-0.02, 0.02)
    v1.TimePosition = if not u144.region then 0 else u144.region[1]

    v1:Play()
end

local function hush() -- Line: 140; upvalues: u4130 (ref), u4127 (val), u4124 (ref)
    if u4130 then
        u4130:Destroy()

        u4130 = nil
    end

    table.clear(u4127)

    if u4124 then
        u4124:Destroy()

        u4124 = nil
    end
end

local u4142 = nil
local u4145 = false
local u4148 = nil
local u4151 = 0
local u4154 = false
local u4157 = nil
local u4160 = false
local piece = __real_registers[24].piece
local flat = __real_registers[24].flat
__real_registers[25] = LocalPlayer:WaitForChild("PlayerGui")

local function v31(a1, a2, a3) -- Line: 163; types: a1: userdata, a2: number, a3: table
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = a2
    local v1 = {}
    local v2 = #a3

    for i = 1, v2, 2 do
        table.insert(v1, (NumberSequenceKeypoint.new(a3[i], a3[i + 1])))
    end

    UIGradient.Transparency = NumberSequence.new(v1)
    UIGradient.Parent = a1

    return UIGradient
end

local function v32(a1, a2, a3, a4, a5)
    -- Line: 174
    -- types: a1: userdata, a2: string, a3: UDim2, a4: number, a5: number
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = a3
    Frame.BackgroundTransparency = a4
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a5
    Frame.Parent = a1

    return Frame
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CharacterBack"
ScreenGui.ScreenInsets = Enum.ScreenInsets.None
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 38
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false
ScreenGui.Parent = __real_registers[25]
local Frame = Instance.new("Frame")
Frame.Name = "Shade"
Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = INK
Frame.BackgroundTransparency = 1
Frame.BorderSizePixel = 0
Frame.ZIndex = 1
Frame.Parent = ScreenGui
local TextButton = Instance.new("TextButton")
TextButton.Name = "Block"
TextButton.Size = UDim2.fromScale(1, 1)
TextButton.BackgroundTransparency = 1
TextButton.Text = ""
TextButton.AutoButtonColor = false
TextButton.Selectable = false
TextButton.ZIndex = 1
TextButton.Parent = ScreenGui
__real_registers[26] = Instance.new("Frame")
__real_registers[26].Name = "EdgeR"
__real_registers[26].Size = UDim2.fromScale(1, 1)
__real_registers[26].BackgroundColor3 = INK
__real_registers[26].BackgroundTransparency = 0
__real_registers[26].BorderSizePixel = 0
__real_registers[26].ZIndex = 2
__real_registers[26].Parent = ScreenGui
__real_registers[27] = Instance.new("Frame")
__real_registers[27].Name = "EdgeL"
__real_registers[27].Size = UDim2.fromScale(1, 1)
__real_registers[27].BackgroundColor3 = INK
__real_registers[27].BackgroundTransparency = 0
__real_registers[27].BorderSizePixel = 0
__real_registers[27].ZIndex = 2
__real_registers[27].Parent = ScreenGui
__real_registers[28] = Instance.new("Frame")
__real_registers[28].Name = "EdgeB"
__real_registers[28].Size = UDim2.fromScale(1, 1)
__real_registers[28].BackgroundColor3 = INK
__real_registers[28].BackgroundTransparency = 0
__real_registers[28].BorderSizePixel = 0
__real_registers[28].ZIndex = 2
__real_registers[28].Parent = ScreenGui

v31(
    __real_registers[26],
    0,
    {0, 1, 0.55, 0.5, 1, 0.15}
)

do
    __real_registers[29] = Vector2.new(1, 0)
    __real_registers[30] = UDim2.fromScale(1, 0)
    __real_registers[31] = UDim2.fromScale(0.5, 1)
    __real_registers[26].AnchorPoint = __real_registers[29]
    __real_registers[26].Position = __real_registers[30]
    __real_registers[26].Size = __real_registers[31]

    v31(
        __real_registers[27],
        0,
        {0, 0.4, 1, 1}
    )

    __real_registers[27].Size = UDim2.fromScale(0.16, 1)
    v31(
        __real_registers[28],
        90,
        {0, 1, 0.6, 0.5, 1, 0.12}
    )

    __real_registers[27] = Instance.new("Frame")
    __real_registers[27].Name = "EdgeT"
    __real_registers[27].Size = UDim2.fromScale(1, 1)
    __real_registers[27].BackgroundColor3 = INK
    __real_registers[27].BackgroundTransparency = 0
    __real_registers[27].BorderSizePixel = 0
    __real_registers[27].ZIndex = 2
    __real_registers[27].Parent = ScreenGui

    v31(
        __real_registers[27],
        90,
        {0, 0.12, 0.5, 0.45, 1, 1}
    )

    __real_registers[27].Size = UDim2.fromScale(1, 0.26)
    __real_registers[29] = Vector2.new(0, 1)
    __real_registers[30] = UDim2.fromScale(0, 1)
    __real_registers[31] = UDim2.fromScale(1, 0.32)
    __real_registers[28].AnchorPoint = __real_registers[29]
    __real_registers[28].Position = __real_registers[30]
    __real_registers[28].Size = __real_registers[31]
end

local Frame_2 = Instance.new("Frame")
Frame_2.Name = "Sweep"
Frame_2.Size = UDim2.fromScale(1, 1)
Frame_2.BackgroundColor3 = WHITE
Frame_2.BackgroundTransparency = 1
Frame_2.BorderSizePixel = 0
Frame_2.ZIndex = 3
Frame_2.Parent = ScreenGui

v31(
    Frame_2,
    0,
    {0, 1, 0.5, 0, 1, 1}
)

__real_registers[28] = Color3.new()
local u4177 = Instance.new("Frame")
u4177.Name = "Dark"
u4177.Size = UDim2.fromScale(1, 1)
u4177.BackgroundColor3 = __real_registers[28]
u4177.BackgroundTransparency = 1
u4177.BorderSizePixel = 0
u4177.ZIndex = 4
u4177.Parent = ScreenGui
local u4180 = piece(ScreenGui, "soft", 5, WHITE, 1)
u4180.Name = "Glare"
u4180.AnchorPoint = Vector2.new(0.5, 0.5)
local Frame_3 = Instance.new("Frame")
Frame_3.Name = "Flash"
Frame_3.Size = UDim2.fromScale(1, 1)
Frame_3.BackgroundColor3 = WHITE
Frame_3.BackgroundTransparency = 1
Frame_3.BorderSizePixel = 0
Frame_3.ZIndex = 6
Frame_3.Parent = ScreenGui
local u380 = {}

for i = 1, 6 do
    __real_registers[17] = Instance.new("Frame")
    __real_registers[17].Name = "Streak"
    __real_registers[17].Size = UDim2.fromScale(1, 1)
    __real_registers[17].BackgroundColor3 = WHITE
    __real_registers[17].BackgroundTransparency = 0.7
    __real_registers[17].BorderSizePixel = 0
    __real_registers[17].ZIndex = 3
    __real_registers[17].Parent = ScreenGui
    __real_registers[18] = UDim2.new
    __real_registers[19] = if i % 3 ~= 0 then 2 else 3
    __real_registers[17].Size = __real_registers[18](i * 0.03 + 0.16, 0, 0, __real_registers[19])
    __real_registers[17].Visible = false

    v31(
        __real_registers[17],
        0,
        {0, 0.1, 1, 1}
    )

    __real_registers[18] = {f = __real_registers[17], y = i / 7, v = i * 0.17 + 1.1, x = i / 6}
    u380[i] = __real_registers[18]
end

local ScreenGui_2 = Instance.new("ScreenGui")
ScreenGui_2.Name = "Character"
ScreenGui_2.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
ScreenGui_2.ResetOnSpawn = false
ScreenGui_2.DisplayOrder = 40
ScreenGui_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui_2.Enabled = false
ScreenGui_2.Parent = __real_registers[25]
local u3581 = Instance.new("Frame")
u3581.Name = "Canvas"
u3581.AnchorPoint = Vector2.new(0.5, 0.5)
u3581.Position = UDim2.fromScale(0.5, 0.5)
u3581.Size = UDim2.fromOffset(u471, u475)
u3581.BackgroundTransparency = 1
u3581.Parent = ScreenGui_2
local UIScale = Instance.new("UIScale")
UIScale.Parent = u3581
local u3725 = UIStyle.menuKit(1)
local u492 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

__real_registers[18] = function(a1, a2, a3, a4, a5, a6)
    -- Line: 250
    -- upvalues: TweenService (val)
    -- types: a1: userdata, a2: number, a3: table, a6: number?
    local v1 = TweenService:Create(a1, TweenInfo.new(a2, a4 or Enum.EasingStyle.Quad, a5 or Enum.EasingDirection.Out, 0, false, a6 or 0), a3)
    v1:Play()

    return v1
end

local u3738 = 15
local u3751 = 11
local u1586 = {}
local u1375 = {}

local function v39(a1, a2, a3, a4, a5)
    -- Line: 258
    -- upvalues: UIStyle (val), u1375 (val), u1586 (val)
    -- types: a1: userdata, a2: number, a4: UDim2, a5: boolean?
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.FontFace = UIStyle.font(a3)
    TextLabel.TextColor3 = a4
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.TextWrapped = true
    TextLabel.Text = ""
    TextLabel.ZIndex = 4
    TextLabel.Parent = a1

    if a5 then
        u1375[TextLabel] = a2
        return TextLabel
    end

    u1586[TextLabel] = a2

    return TextLabel
end

local function v40(a1) -- Line: 277; types: a1: userdata
    a1.TextXAlignment = Enum.TextXAlignment.Center
    a1.TextWrapped = false
end

local function v41(a1, a2, a3, a4, a5)
    -- Line: 280
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number
    a1.Position = UDim2.fromOffset(a2, a3)
    a1.Size = UDim2.fromOffset(a4, a5)
end

local function v42(a1, a2, a3) -- Line: 284; upvalues: INK (val); types: a1: string, a2: userdata, a3: number
    local v1 = Instance.new("Frame")
    v1.Name = a1
    v1.Size = UDim2.fromScale(1, 1)
    v1.BackgroundColor3 = INK
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = a3
    v1.Parent = a2

    return v1
end

local Frame_4 = Instance.new("Frame")
Frame_4.Name = "Page"
Frame_4.Size = UDim2.fromScale(1, 1)
Frame_4.BackgroundColor3 = INK
Frame_4.BackgroundTransparency = 1
Frame_4.BorderSizePixel = 0
Frame_4.ZIndex = 1
Frame_4.Parent = u3581
local u3794 = Instance.new("Frame")
u3794.Name = "Side"
u3794.Size = UDim2.fromScale(1, 1)
u3794.BackgroundColor3 = INK
u3794.BackgroundTransparency = 1
u3794.BorderSizePixel = 0
u3794.ZIndex = 3
u3794.Parent = Frame_4
local u1594 = Instance.new("Frame")
u1594.Name = "Slots"
u1594.Size = UDim2.fromScale(1, 1)
u1594.BackgroundColor3 = INK
u1594.BackgroundTransparency = 1
u1594.BorderSizePixel = 0
u1594.ZIndex = 3
u1594.Parent = Frame_4
local Frame_5 = Instance.new("Frame")
Frame_5.Name = "Bar"
Frame_5.Size = UDim2.fromScale(1, 1)
Frame_5.BackgroundColor3 = INK
Frame_5.BackgroundTransparency = 1
Frame_5.BorderSizePixel = 0
Frame_5.ZIndex = 2
Frame_5.Parent = Frame_4

local function plate(a1, a2)
    -- Line: 292
    -- upvalues: piece (val), WHITE (val), INK (val), u3725 (val), TweenService (val), u492 (val)
    -- types: a1: userdata, a2: boolean
    a1.Text = ""
    a1.AutoButtonColor = false
    a1.BackgroundTransparency = 1
    local u26 = piece(a1, "fill", 1, if not a2 then INK else WHITE, if not a2 then 0.3 else 0, 0.3)
    local u51 = piece(a1, "line", 2, if not a2 then WHITE else INK, if not a2 then 0.35 else 0.75, 0.3)

    u3725.feel(
        a1,
        1.03,
        function(a1) -- Line: 298; upvalues: a2 (val), TweenService (upval), u51 (val), u492 (upval), u26 (val)
            if not a2 then
                local v1 = u492
                TweenService:Create(
                    u51,
                    v1,
                    {ImageTransparency = if not a1 then 0.35 else 0}
                ):Play()

                v1 = u492
                TweenService:Create(
                    u26,
                    v1,
                    {ImageTransparency = if not a1 then 0.3 else 0.1}
                ):Play()
            end
        end
    )

    return {fill = u26, line = u51}
end

local Frame_6 = Instance.new("Frame")
Frame_6.Name = "Head"
Frame_6.Size = UDim2.fromScale(1, 1)
Frame_6.BackgroundColor3 = INK
Frame_6.BackgroundTransparency = 1
Frame_6.BorderSizePixel = 0
Frame_6.ZIndex = 5
Frame_6.Parent = u3581
Frame_6.AnchorPoint = Vector2.new(0.5, 0)
local u3824 = {}
u3824.scale = Instance.new("UIScale")
u3824.tint = Instance.new("UIGradient")
u3824.band = piece(Frame_6, "soft", 1, INK, 0.05)
u3824.tag = piece(Frame_6, "fill", 2, WHITE, 0, 0.16)
__real_registers[32] = FontWeight.SemiBold
__real_registers[33] = Instance.new("TextLabel")
__real_registers[33].BackgroundTransparency = 1
__real_registers[33].BorderSizePixel = 0
__real_registers[33].FontFace = UIStyle.font(__real_registers[32])
__real_registers[33].TextColor3 = GREY
__real_registers[33].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[33].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[33].TextWrapped = true
__real_registers[33].Text = ""
__real_registers[33].ZIndex = 4
__real_registers[33].Parent = Frame_6
u1586[__real_registers[33]] = 1
u3824.small = __real_registers[33]
__real_registers[32] = FontWeight.Heavy
__real_registers[33] = Instance.new("TextLabel")
__real_registers[33].BackgroundTransparency = 1
__real_registers[33].BorderSizePixel = 0
__real_registers[33].FontFace = UIStyle.font(__real_registers[32])
__real_registers[33].TextColor3 = WHITE
__real_registers[33].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[33].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[33].TextWrapped = true
__real_registers[33].Text = ""
__real_registers[33].ZIndex = 4
__real_registers[33].Parent = Frame_6
u1586[__real_registers[33]] = 2
u3824.name = __real_registers[33]
__real_registers[32] = FontWeight.Medium
__real_registers[33] = Instance.new("TextLabel")
__real_registers[33].BackgroundTransparency = 1
__real_registers[33].BorderSizePixel = 0
__real_registers[33].FontFace = UIStyle.font(__real_registers[32])
__real_registers[33].TextColor3 = BODY
__real_registers[33].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[33].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[33].TextWrapped = true
__real_registers[33].Text = ""
__real_registers[33].ZIndex = 4
__real_registers[33].Parent = Frame_6
u1586[__real_registers[33]] = 1
u3824.desc = __real_registers[33]
__real_registers[33] = {}
__real_registers[32] = Instance.new("Frame")
__real_registers[32].Name = "LineL"
__real_registers[32].Size = UDim2.fromScale(1, 1)
__real_registers[32].BackgroundColor3 = WHITE
__real_registers[32].BackgroundTransparency = 0
__real_registers[32].BorderSizePixel = 0
__real_registers[32].ZIndex = 2
__real_registers[32].Parent = Frame_6
__real_registers[34] = Instance.new("Frame")
__real_registers[34].Name = "LineR"
__real_registers[34].Size = UDim2.fromScale(1, 1)
__real_registers[34].BackgroundColor3 = WHITE
__real_registers[34].BackgroundTransparency = 0
__real_registers[34].BorderSizePixel = 0
__real_registers[34].ZIndex = 2
__real_registers[34].Parent = Frame_6
__real_registers[33][1] = __real_registers[32]
__real_registers[33][2] = __real_registers[34]
u3824.lines = __real_registers[33]
u3824.scale.Parent = Frame_6
u3824.tag.Name = "Tag"
__real_registers[32] = u3824.tag
__real_registers[34] = FontWeight.Heavy
__real_registers[33] = Instance.new("TextLabel")
__real_registers[33].BackgroundTransparency = 1
__real_registers[33].BorderSizePixel = 0
__real_registers[33].FontFace = UIStyle.font(__real_registers[34])
__real_registers[33].TextColor3 = INK
__real_registers[33].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[33].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[33].TextWrapped = true
__real_registers[33].Text = ""
__real_registers[33].ZIndex = 4
__real_registers[33].Parent = __real_registers[32]
u1586[__real_registers[33]] = 1
u3824.tagText = __real_registers[33]
u1586[u3824.name] = nil
u3824.tagText.Size = UDim2.fromScale(1, 1)

for j, k in {u3824.tagText, u3824.small, u3824.name, u3824.desc} do
    k.TextXAlignment = Enum.TextXAlignment.Center
    k.TextWrapped = false
end

__real_registers[33] = u3824.desc
__real_registers[32] = u3824.desc

do
    __real_registers[35] = Enum.TextYAlignment.Top
    __real_registers[33].TextWrapped = true
    __real_registers[32].TextYAlignment = __real_registers[35]
end

for n, m in {u3824.small, u3824.name, u3824.desc} do
    m.TextStrokeColor3 = INK
    m.TextStrokeTransparency = 0.55
end

u3824.tint.Rotation = 90
u3824.tint.Parent = u3824.name

v31(
    u3824.lines[1],
    0,
    {0, 1, 1, 0.1}
)

v31(
    u3824.lines[2],
    0,
    {0, 0.1, 1, 1}
)

local TextButton_2 = Instance.new("TextButton")
TextButton_2.Name = "Close"
TextButton_2.ZIndex = 6

plate(TextButton_2, false)

TextButton_2.Parent = Frame_4
__real_registers[34] = FontWeight.Heavy
local u3848 = Instance.new("TextLabel")
u3848.BackgroundTransparency = 1
u3848.BorderSizePixel = 0
u3848.FontFace = UIStyle.font(__real_registers[34])
u3848.TextColor3 = WHITE
u3848.TextXAlignment = Enum.TextXAlignment.Left
u3848.TextYAlignment = Enum.TextYAlignment.Center
u3848.TextWrapped = true
u3848.Text = ""
u3848.ZIndex = 4
u3848.Parent = TextButton_2
u1586[u3848] = 1.15
u3848.Size = UDim2.fromScale(1, 1)
u3848.TextXAlignment = Enum.TextXAlignment.Center
u3848.TextWrapped = false
local Frame_7 = Instance.new("Frame")
Frame_7.Name = "Chances"
Frame_7.Size = UDim2.fromScale(1, 1)
Frame_7.BackgroundColor3 = INK
Frame_7.BackgroundTransparency = 1
Frame_7.BorderSizePixel = 0
Frame_7.ZIndex = 2
Frame_7.Parent = u3794

piece(Frame_7, "fill", 1, INK, 0.3, 0.4)
piece(Frame_7, "line", 5, WHITE, 0.45, 0.4)

local u3872 = {}
__real_registers[36] = Instance.new("Frame")
__real_registers[36].Name = "Hat"
__real_registers[36].Size = UDim2.fromScale(1, 1)
__real_registers[36].BackgroundColor3 = WHITE
__real_registers[36].BackgroundTransparency = 0
__real_registers[36].BorderSizePixel = 0
__real_registers[36].ZIndex = 2
__real_registers[36].Parent = Frame_7
u3872.hat = __real_registers[36]
u3872.glow = piece(Frame_7, "glow", 1, WHITE, 0.15, 0.2)
u3872.line = piece(Frame_7, "line", 4, WHITE, 0, 0.3)

v31(
    u3872.hat,
    0,
    {0, 0.82, 1, 0.98}
)

__real_registers[37] = u3872.hat
__real_registers[36] = Instance.new("Frame")
__real_registers[36].Name = "Bar"
__real_registers[36].Size = UDim2.fromScale(1, 1)
__real_registers[36].BackgroundColor3 = WHITE
__real_registers[36].BackgroundTransparency = 0
__real_registers[36].BorderSizePixel = 0
__real_registers[36].ZIndex = 3
__real_registers[36].Parent = __real_registers[37]
__real_registers[36].Size = UDim2.new(0, 3, 1, 0)
__real_registers[37] = u3872.hat
__real_registers[38] = FontWeight.Bold
__real_registers[36] = Instance.new("TextLabel")
__real_registers[36].BackgroundTransparency = 1
__real_registers[36].BorderSizePixel = 0
__real_registers[36].FontFace = UIStyle.font(__real_registers[38])
__real_registers[36].TextColor3 = WHITE
__real_registers[36].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[36].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[36].TextWrapped = true
__real_registers[36].Text = ""
__real_registers[36].ZIndex = 4
__real_registers[36].Parent = __real_registers[37]
u1586[__real_registers[36]] = 1
u3872.title = __real_registers[36]
u3872.title.Text = spaced("Chances")
u3872.title.TextWrapped = false
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Name = "List"
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.ScrollBarImageColor3 = WHITE
ScrollingFrame.ScrollBarImageTransparency = 0.55
ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame.Selectable = false
ScrollingFrame.ZIndex = 3
ScrollingFrame.Parent = Frame_7
__real_registers[38] = FontWeight.SemiBold
__real_registers[37] = Instance.new("TextLabel")
__real_registers[37].BackgroundTransparency = 1
__real_registers[37].BorderSizePixel = 0
__real_registers[37].FontFace = UIStyle.font(__real_registers[38])
__real_registers[37].TextColor3 = GREY
__real_registers[37].TextXAlignment = Enum.TextXAlignment.Left
__real_registers[37].TextYAlignment = Enum.TextYAlignment.Center
__real_registers[37].TextWrapped = true
__real_registers[37].Text = ""
__real_registers[37].ZIndex = 4
__real_registers[37].Parent = Frame_7
u1375[__real_registers[37]] = 1
u3872.even = __real_registers[37]
u3872.even.Text = "Traits of one rarity are equally likely."
__real_registers[37] = u3872.even
__real_registers[37].TextXAlignment = Enum.TextXAlignment.Center
__real_registers[37].TextWrapped = false
local u3886 = {}
local u943 = {}
local u3896 = 50
local u3904 = 30

local function u946() -- Line: 375
end

local function u1386() -- Line: 376
end

do
    __real_registers[39] = u3872.glow
    __real_registers[40] = u3872.line
    __real_registers[41] = Vector2.new(0.5, 0.5)
    __real_registers[42] = Vector2.new(0.5, 0.5)
    __real_registers[39].AnchorPoint = __real_registers[41]
    __real_registers[40].AnchorPoint = __real_registers[42]
    __real_registers[39] = u3872.glow
    __real_registers[40] = u3872.line
    __real_registers[39].Visible = false
    __real_registers[40].Visible = false
end

local u962 = nil
local u3921 = nil

local function focus()
    -- Line: 381
    -- upvalues: u962 (ref), u4148 (ref), u943 (val), u3921 (ref), TweenService (val), u492 (val), u3896 (ref)
    -- upvalues: u3872 (val), byId (val), SpinTraits (val), WHITE (val)
    local v1 = u962 or (if not u4148 then nil else u943[u4148])

    if v1 == u3921 then
        return
    end

    if u3921 then
        u3921.hit.ZIndex = 3
        TweenService:Create(
            u3921.img,
            u492,
            {Size = UDim2.fromOffset(u3896, u3896)}
        ):Play()
    end

    u3921 = v1
    local glow = u3872.glow
    local line = u3872.line
    local v2 = v1 ~= nil
    local v3 = v1 ~= nil
    glow.Visible = v2
    line.Visible = v3

    if v1 then
        local v4 = u3896 * 1.14
        v1.hit.ZIndex = 4
        local glow_2 = u3872.glow
        local line_2 = u3872.line
        local hit = v1.hit
        local hit_2 = v1.hit
        glow_2.Parent = hit
        line_2.Parent = hit_2
        local glow_3 = u3872.glow
        local line_3 = u3872.line
        local Position = v1.img.Position
        local Position_2 = v1.img.Position
        glow_3.Position = Position
        line_3.Position = Position_2
        local glow_4 = u3872.glow
        local line_4 = u3872.line
        v3 = UDim2.fromOffset(v4 + 24, v4 + 24)
        local v5 = UDim2.fromOffset(v4 + 6, v4 + 6)
        glow_4.Size = v3
        line_4.Size = v5
        local glow_5 = u3872.glow
        local id = v1.id
        v5 = id and byId[id]
        glow_5.ImageColor3 = if not v5 then WHITE else SpinTraits.TIER_COLOR[v5.tier]

        TweenService:Create(
            v1.img,
            u492,
            {Size = UDim2.fromOffset(v4, v4)}
        ):Play()
    end
end

for i5 = #SpinTraits.TIERS, 1, -1 do
    __real_registers[1] = SpinTraits.TIERS[i5]
    __real_registers[2] = SpinTraits.TIER_COLOR[__real_registers[1]]
    __real_registers[3] = Instance.new("Frame")
    __real_registers[3].Name = __real_registers[1]
    __real_registers[3].Size = UDim2.fromScale(1, 1)
    __real_registers[3].BackgroundColor3 = INK
    __real_registers[3].BackgroundTransparency = 1
    __real_registers[3].BorderSizePixel = 0
    __real_registers[3].ZIndex = 3
    __real_registers[3].Parent = ScrollingFrame
    __real_registers[3].ClipsDescendants = true
    __real_registers[5] = Instance.new("Frame")
    __real_registers[5].Name = "Back"
    __real_registers[5].Size = UDim2.fromScale(1, 1)
    __real_registers[5].BackgroundColor3 = __real_registers[2]
    __real_registers[5].BackgroundTransparency = 0
    __real_registers[5].BorderSizePixel = 0
    __real_registers[5].ZIndex = 1
    __real_registers[5].Parent = __real_registers[3]

    v31(
        __real_registers[5],
        0,
        {0, 0.8, 0.6, 0.93, 1, 1}
    )

    __real_registers[4] = Instance.new("TextButton")
    __real_registers[4].Name = "Top"
    __real_registers[4].Text = ""
    __real_registers[4].AutoButtonColor = false
    __real_registers[4].BackgroundColor3 = __real_registers[2]
    __real_registers[4].BackgroundTransparency = 0
    __real_registers[4].BorderSizePixel = 0
    __real_registers[4].ZIndex = 5
    __real_registers[4].Parent = __real_registers[3]
    local u1036 = v31(
        __real_registers[4],
        0,
        {0, 0.55, 0.55, 0.82, 1, 0.95}
    )
    __real_registers[6] = Instance.new("Frame")
    __real_registers[6].Name = "Bar"
    __real_registers[6].Size = UDim2.fromScale(1, 1)
    __real_registers[6].BackgroundColor3 = __real_registers[2]
    __real_registers[6].BackgroundTransparency = 0
    __real_registers[6].BorderSizePixel = 0
    __real_registers[6].ZIndex = 2
    __real_registers[6].Parent = __real_registers[4]
    __real_registers[6].Size = UDim2.new(0, 4, 1, 0)
    __real_registers[6] = piece(__real_registers[4], "tip", 3, __real_registers[2]:Lerp(WHITE, 0.5), 0)
    __real_registers[6].AnchorPoint = Vector2.new(0.5, 0.5)
    local u1338 = {
        open = true,
        h = 90,
        y = 0,
        f = __real_registers[3],
        top = __real_registers[4],
        arrow = __real_registers[6],
    }
    __real_registers[9] = FontWeight.Heavy
    v10 = __real_registers[2]:Lerp(WHITE, 0.8)
    __real_registers[8] = Instance.new("TextLabel")
    __real_registers[8].BackgroundTransparency = 1
    __real_registers[8].BorderSizePixel = 0
    __real_registers[8].FontFace = UIStyle.font(__real_registers[9])
    __real_registers[8].TextColor3 = v10
    __real_registers[8].TextXAlignment = Enum.TextXAlignment.Left
    __real_registers[8].TextYAlignment = Enum.TextYAlignment.Center
    __real_registers[8].TextWrapped = true
    __real_registers[8].Text = ""
    __real_registers[8].ZIndex = 4
    __real_registers[8].Parent = __real_registers[4]
    u1375[__real_registers[8]] = 1.25
    u1338.name = __real_registers[8]
    __real_registers[9] = FontWeight.Heavy
    __real_registers[8] = Instance.new("TextLabel")
    __real_registers[8].BackgroundTransparency = 1
    __real_registers[8].BorderSizePixel = 0
    __real_registers[8].FontFace = UIStyle.font(__real_registers[9])
    __real_registers[8].TextColor3 = WHITE
    __real_registers[8].TextXAlignment = Enum.TextXAlignment.Left
    __real_registers[8].TextYAlignment = Enum.TextYAlignment.Center
    __real_registers[8].TextWrapped = true
    __real_registers[8].Text = ""
    __real_registers[8].ZIndex = 4
    __real_registers[8].Parent = __real_registers[4]
    u1375[__real_registers[8]] = 1.25
    u1338.chance = __real_registers[8]
    u1338.tier = __real_registers[1]
    u1338.color = __real_registers[2]
    u1338.tiles = {}
    u1338.name.Text = string.upper(__real_registers[1])
    __real_registers[8] = u1338.name
    __real_registers[9] = u1338.chance
    __real_registers[8].TextWrapped = false
    __real_registers[9].TextWrapped = false
    u1338.chance.TextXAlignment = Enum.TextXAlignment.Right

    if SpinTraits.PRECIOUS[__real_registers[1]] then
        v10 = __real_registers[2]:Lerp(WHITE, 0.4)
        __real_registers[9] = Instance.new("Frame")
        __real_registers[9].Name = "Shine"
        __real_registers[9].Size = UDim2.fromScale(1, 1)
        __real_registers[9].BackgroundColor3 = v10
        __real_registers[9].BackgroundTransparency = 0
        __real_registers[9].BorderSizePixel = 0
        __real_registers[9].ZIndex = 6
        __real_registers[9].Parent = __real_registers[3]
        __real_registers[6] = v31(
            __real_registers[9],
            20,
            {0, 1, 0.42, 1, 0.5, 0.78, 0.58, 1, 1, 1}
        )
        __real_registers[6].Offset = Vector2.new(-1, 0)
        u1338.shine = __real_registers[6]
    end

    for i6, i7 in {MouseEnter = true, SelectionGained = true, MouseLeave = false, SelectionLost = false} do
        __real_registers[4][i6]:Connect(function() -- Line: 431; upvalues: u1036 (val), i7 (val)
            u1036.Offset = Vector2.new(if not i7 then 0 else 0.45, 0)
        end)
    end

    __real_registers[4].Activated:Connect(function() -- Line: 435; upvalues: u1386 (ref), u1338 (val)
        u1386(u1338)
    end)

    __real_registers[9] = nil
    v10 = nil

    for i8, i9 in SpinTraits.LIST, __real_registers[9], v10 do
        if i9.tier == __real_registers[1] then
            __real_registers[4] = Instance.new("TextButton")
            __real_registers[4].Name = i9.id
            __real_registers[4].BackgroundTransparency = 1
            __real_registers[4].Text = ""
            __real_registers[4].ZIndex = 3
            __real_registers[4].Parent = __real_registers[3]
            __real_registers[2] = Instance.new("ImageLabel")
            __real_registers[2].Name = "Icon"
            __real_registers[2].BackgroundTransparency = 1
            __real_registers[2].AnchorPoint = Vector2.new(0.5, 0.5)
            __real_registers[2].ZIndex = 2
            __real_registers[2].Parent = __real_registers[4]

            flat(__real_registers[2], i9.id)

            v15 = FontWeight.SemiBold
            __real_registers[12] = Instance.new("TextLabel")
            __real_registers[12].BackgroundTransparency = 1
            __real_registers[12].BorderSizePixel = 0
            __real_registers[12].FontFace = UIStyle.font(v15)
            __real_registers[12].TextColor3 = BODY
            __real_registers[12].TextXAlignment = Enum.TextXAlignment.Left
            __real_registers[12].TextYAlignment = Enum.TextYAlignment.Center
            __real_registers[12].TextWrapped = true
            __real_registers[12].Text = ""
            __real_registers[12].ZIndex = 4
            __real_registers[12].Parent = __real_registers[4]
            u1375[__real_registers[12]] = 1
            v15 = FontWeight.Heavy
            __real_registers[13] = Instance.new("TextLabel")
            __real_registers[13].BackgroundTransparency = 1
            __real_registers[13].BorderSizePixel = 0
            __real_registers[13].FontFace = UIStyle.font(v15)
            __real_registers[13].TextColor3 = INK
            __real_registers[13].TextXAlignment = Enum.TextXAlignment.Left
            __real_registers[13].TextYAlignment = Enum.TextYAlignment.Center
            __real_registers[13].TextWrapped = true
            __real_registers[13].Text = ""
            __real_registers[13].ZIndex = 4
            __real_registers[13].Parent = __real_registers[4]
            u1375[__real_registers[13]] = 1
            __real_registers[12].Text = i9.name
            __real_registers[12].TextXAlignment = Enum.TextXAlignment.Center
            __real_registers[12].TextYAlignment = Enum.TextYAlignment.Top
            __real_registers[13].TextXAlignment = Enum.TextXAlignment.Center
            __real_registers[13].TextWrapped = false
            __real_registers[13].BackgroundTransparency = 0
            __real_registers[13].ZIndex = 5
            local u1277 = {
                hit = __real_registers[4],
                img = __real_registers[2],
                name = __real_registers[12],
                mark = __real_registers[13],
            }
            u1277.id = i9.id
            u943[i9.id] = u1277

            table.insert(u1338.tiles, u1277)

            for i10, i11 in {MouseEnter = true, SelectionGained = true, MouseLeave = false, SelectionLost = false} do
                __real_registers[4][i10]:Connect(function()
                    -- Line: 466
                    -- upvalues: i11 (val), UIStyle (val), u962 (ref), u1277 (val), focus (val)
                    if i11 and UIStyle.isTouch() then
                        return
                    end

                    if i11 then
                        u962 = u1277
                    elseif u962 == u1277 then
                        u962 = nil
                    end

                    focus()
                end)
            end

            __real_registers[4].Activated:Connect(function() -- Line: 477; upvalues: u946 (ref), i9 (val)
                u946(i9.id)
            end)
        end
    end

    table.insert(u3886, u1338)
end

local function stack(a1)
    -- Line: 484
    -- upvalues: u3886 (val), u3904 (ref), u4103 (ref), TweenService (val), u4109 (ref), ScrollingFrame (val)
    -- types: a1: boolean
    local Position, Size, f_2, f_3, h, hit, open, v1, v2, v3, v4
    local v5 = 0
    local v6 = nil
    local v7 = nil

    for i, j in u3886, v6, v7 do
        h = if not j.open then u3904 else j.h
        v4 = {Position = UDim2.fromOffset(0, v5), Size = UDim2.new(1, -6, 0, h)}

        if not v1 or u4103 then
            f_2 = j.f
            f_3 = j.f
            Position = v4.Position
            Size = v4.Size
            f_2.Position = Position
            f_3.Size = Size
        else
            TweenService:Create(j.f, TweenInfo.new(0.22, Enum.EasingStyle.Quad), v4):Play()
        end

        v2 = nil
        v3 = nil

        for k, n in j.tiles, v2, v3 do
            hit = n.hit
            open = j.open and u4109 == "idle"
            hit.Selectable = open
            n.hit.Active = j.open
        end

        j.y = v5
        v5 = v5 + (h + 4)
    end

    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v5 - 4)
end

local function v54(a1) -- Line: 503; types: a1: table
    a1.arrow.Rotation = 0
    local arrow = a1.arrow
    local arrow_2 = a1.arrow
    local v1 = Vector2.new(640, if not a1.open then 64 else 128)
    local v2 = Vector2.new(64, if not a1.open then 64 else -64)
    arrow.ImageRectOffset = v1
    arrow_2.ImageRectSize = v2
end

function u1386(a1) -- Line: 507; upvalues: stack (val), u4103 (ref), TweenService (val); types: a1: table
    a1.open = not a1.open
    stack(true)

    if not u4103 then
        local v1 = TweenService:Create(
            a1.arrow,
            TweenInfo.new(0.22, Enum.EasingStyle.Quad),
            {Rotation = 180}
        )
        v1.Completed:Once(function() -- Line: 515; upvalues: a1 (val)
            local v1 = a1
            v1.arrow.Rotation = 0
            local arrow = v1.arrow
            local arrow_2 = v1.arrow
            local v2 = Vector2.new(640, if not v1.open then 64 else 128)
            local v3 = Vector2.new(64, if not v1.open then 64 else -64)
            arrow.ImageRectOffset = v2
            arrow_2.ImageRectSize = v3
        end)

        v1:Play()

        return
    end

    a1.arrow.Rotation = 0
    local arrow = a1.arrow
    local arrow_2 = a1.arrow
    local v2 = Vector2.new(640, if not a1.open then 64 else 128)
    local v3 = Vector2.new(64, if not a1.open then 64 else -64)
    arrow.ImageRectOffset = v2
    arrow_2.ImageRectSize = v3
end

local u1432 = {}

local function u1433() -- Line: 524
end

__real_registers[2] = SpinTraits.MAX_SLOTS

for i12 = 1, __real_registers[2] do
    __real_registers[5] = Instance.new("TextButton")
    __real_registers[5].Name = "Slot" .. i12
    __real_registers[5].ZIndex = 3
    __real_registers[6] = piece(__real_registers[5], "glow", 0, WHITE, 0.2, 0.2)
    __real_registers[7] = Vector2.new(0.5, 0.5)
    __real_registers[8] = UDim2.fromScale(0.5, 0.5)
    __real_registers[9] = UDim2.new(1, 24, 1, 24)
    __real_registers[6].AnchorPoint = __real_registers[7]
    __real_registers[6].Position = __real_registers[8]
    __real_registers[6].Size = __real_registers[9]
    __real_registers[7] = plate(__real_registers[5], false)
    __real_registers[5].Parent = u1594
    __real_registers[8] = Instance.new("Frame")
    __real_registers[8].Name = "Tint"
    __real_registers[8].Size = UDim2.fromScale(1, 1)
    __real_registers[8].BackgroundColor3 = WHITE
    __real_registers[8].BackgroundTransparency = 0
    __real_registers[8].BorderSizePixel = 0
    __real_registers[8].ZIndex = 1
    __real_registers[8].Parent = __real_registers[5]
    __real_registers[9] = UDim2.fromOffset(4, 4)
    v10 = UDim2.new(1, -8, 1, -8)
    __real_registers[8].Position = __real_registers[9]
    __real_registers[8].Size = v10

    v31(
        __real_registers[8],
        0,
        {0, 0.55, 1, 0.92}
    )

    __real_registers[9] = Instance.new("ImageLabel")
    __real_registers[9].Name = "Icon"
    __real_registers[9].BackgroundTransparency = 1
    __real_registers[9].ZIndex = 3
    __real_registers[9].Parent = __real_registers[5]
    __real_registers[10] = {
        b = __real_registers[5],
        plate = __real_registers[7],
        glow = __real_registers[6],
        tint = __real_registers[8],
        img = __real_registers[9],
        none = piece(__real_registers[5], "man", 3, WHITE, 0.72),
    }
    __real_registers[12] = FontWeight.Heavy
    __real_registers[11] = Instance.new("TextLabel")
    __real_registers[11].BackgroundTransparency = 1
    __real_registers[11].BorderSizePixel = 0
    __real_registers[11].FontFace = UIStyle.font(__real_registers[12])
    __real_registers[11].TextColor3 = WHITE
    __real_registers[11].TextXAlignment = Enum.TextXAlignment.Left
    __real_registers[11].TextYAlignment = Enum.TextYAlignment.Center
    __real_registers[11].TextWrapped = true
    __real_registers[11].Text = ""
    __real_registers[11].ZIndex = 4
    __real_registers[11].Parent = __real_registers[5]
    u1375[__real_registers[11]] = 1.1
    __real_registers[10].top = __real_registers[11]
    __real_registers[12] = FontWeight.Heavy
    __real_registers[11] = Instance.new("TextLabel")
    __real_registers[11].BackgroundTransparency = 1
    __real_registers[11].BorderSizePixel = 0
    __real_registers[11].FontFace = UIStyle.font(__real_registers[12])
    __real_registers[11].TextColor3 = WHITE
    __real_registers[11].TextXAlignment = Enum.TextXAlignment.Left
    __real_registers[11].TextYAlignment = Enum.TextYAlignment.Center
    __real_registers[11].TextWrapped = true
    __real_registers[11].Text = ""
    __real_registers[11].ZIndex = 4
    __real_registers[11].Parent = __real_registers[5]
    u1586[__real_registers[11]] = 1.15
    __real_registers[10].name = __real_registers[11]
    u1432[i12] = __real_registers[10]
    __real_registers[10] = u1432[i12].top
    __real_registers[10].TextXAlignment = Enum.TextXAlignment.Center
    __real_registers[10].TextWrapped = false
    u1432[i12].name.TextWrapped = false

    __real_registers[5].Activated:Connect(function() -- Line: 545; upvalues: u1433 (ref), i12 (val)
        u1433(i12)
    end)
end

local Frame_8 = Instance.new("Frame")
Frame_8.Name = "Reel"
Frame_8.Size = UDim2.fromScale(1, 1)
Frame_8.BackgroundColor3 = INK
Frame_8.BackgroundTransparency = 1
Frame_8.BorderSizePixel = 0
Frame_8.ZIndex = 2
Frame_8.Parent = Frame_4
Frame_8.Visible = false
local u1625 = {}
__real_registers[4] = Instance.new("Frame")
__real_registers[4].Name = "Band"
__real_registers[4].Size = UDim2.fromScale(1, 1)
__real_registers[4].BackgroundColor3 = INK
__real_registers[4].BackgroundTransparency = 0
__real_registers[4].BorderSizePixel = 0
__real_registers[4].ZIndex = 1
__real_registers[4].Parent = Frame_8
u1625.band = __real_registers[4]
__real_registers[4] = Instance.new("Frame")
__real_registers[4].Name = "Marker"
__real_registers[4].Size = UDim2.fromScale(1, 1)
__real_registers[4].BackgroundColor3 = INK
__real_registers[4].BackgroundTransparency = 1
__real_registers[4].BorderSizePixel = 0
__real_registers[4].ZIndex = 8
__real_registers[4].Parent = Frame_8
u1625.box = __real_registers[4]
u1625.glow = piece(Frame_8, "glow", 2, WHITE, 0.4, 0.45)
u1625.tips = {}
__real_registers[7] = {0, 1, 0.25, 0.3, 0.75, 0.3, 1, 1}

v31(u1625.band, 0, __real_registers[7])

u1625.band.AnchorPoint = Vector2.new(0.5, 0.5)

for i13 = 0, 1 do
    __real_registers[8] = u1625.band
    __real_registers[7] = Instance.new("Frame")
    __real_registers[7].Name = "Rail"
    __real_registers[7].Size = UDim2.fromScale(1, 1)
    __real_registers[7].BackgroundColor3 = WHITE
    __real_registers[7].BackgroundTransparency = 0
    __real_registers[7].BorderSizePixel = 0
    __real_registers[7].ZIndex = 2
    __real_registers[7].Parent = __real_registers[8]
    __real_registers[8] = Vector2.new(0, i13)
    __real_registers[9] = UDim2.fromScale(0, i13)
    v10 = UDim2.new(1, 0, 0, 2)
    __real_registers[7].AnchorPoint = __real_registers[8]
    __real_registers[7].Position = __real_registers[9]
    __real_registers[7].Size = v10

    v31(
        __real_registers[7],
        0,
        {0, 1, 0.5, 0.35, 1, 1}
    )
end

local u1729 = {}

for i14 = 1, 9 do
    __real_registers[7] = Instance.new("ImageLabel")
    __real_registers[7].Name = "Card"
    __real_registers[7].BackgroundTransparency = 1
    __real_registers[7].AnchorPoint = Vector2.new(0.5, 0.5)
    __real_registers[7].Parent = Frame_8
    u1729[i14] = {at = -1, t = -1, f = __real_registers[7]}
end

__real_registers[4] = u1625.box
__real_registers[5] = u1625.box
__real_registers[6] = Vector2.new(0.5, 0.5)
__real_registers[7] = UDim2.fromScale(0.5, 0.5)
__real_registers[4].AnchorPoint = __real_registers[6]
__real_registers[5].Position = __real_registers[7]
u1625.line = piece(u1625.box, "line", 2, WHITE, 0, 0.6)
u1625.tips = {piece(u1625.box, "tip", 3, WHITE, 0), (piece(u1625.box, "tip", 3, WHITE, 0))}
__real_registers[4] = u1625.tips[1]
__real_registers[5] = u1625.tips[1]
__real_registers[6] = Vector2.new(0.5, 0.6)
__real_registers[7] = UDim2.fromScale(0.5, 0)
__real_registers[4].AnchorPoint = __real_registers[6]
__real_registers[5].Position = __real_registers[7]
__real_registers[4] = u1625.tips[2]
__real_registers[5] = u1625.tips[2]
__real_registers[6] = u1625.tips[2]
__real_registers[7] = Vector2.new(0.5, 0.4)
__real_registers[8] = UDim2.fromScale(0.5, 1)
__real_registers[4].AnchorPoint = __real_registers[7]
__real_registers[5].Position = __real_registers[8]
__real_registers[6].Rotation = 180
__real_registers[4] = u1625.glow
__real_registers[5] = u1625.glow
__real_registers[6] = Vector2.new(0.5, 0.5)
__real_registers[7] = UDim2.fromScale(0.5, 0.5)
__real_registers[4].AnchorPoint = __real_registers[6]
__real_registers[5].Position = __real_registers[7]
local Frame_9 = Instance.new("Frame")
Frame_9.Name = "Buttons"
Frame_9.Size = UDim2.fromScale(1, 1)
Frame_9.BackgroundColor3 = INK
Frame_9.BackgroundTransparency = 1
Frame_9.BorderSizePixel = 0
Frame_9.ZIndex = 1
Frame_9.Parent = Frame_5
local u1862 = {}
local u1863 = {
    "AUTO",
    "AUTOBUY",
    "UNTIL",
    "STOP",
    "SPIN",
    "GET",
    "PACKBACK",
    "KEEP",
    "SKIP",
    "KEEPIT",
    "SURE",
    "PICKBACK",
}
local u1876 = (-1 / 0)
local u1877 = false

__real_registers[22].InputBegan:Connect(function(a1) -- Line: 585; upvalues: u1876 (ref); types: a1: userdata
    local KeyCode = a1.KeyCode
    local UserInputType = a1.UserInputType

    if UserInputType == Enum.UserInputType.MouseButton1
        or UserInputType == Enum.UserInputType.Touch
        or KeyCode == Enum.KeyCode.ButtonA
        or KeyCode == Enum.KeyCode.Return
        or KeyCode == Enum.KeyCode.KeypadEnter then
        u1876 = os.clock()
    end
end)

__real_registers[22] = function(a1, a2, a3, a4)
    -- Line: 591
    -- upvalues: plate (val), Frame_9 (val), FontWeight (val), INK (val), WHITE (val), UIStyle (val), u1586 (val)
    -- upvalues: u1862 (val), u1877 (ref), u1876 (ref)
    -- types: a1: string, a2: number, a3: boolean, a4: function
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a1
    TextButton.ZIndex = 4
    TextButton.Visible = false
    local v1 = plate(TextButton, a3)
    TextButton.Parent = Frame_9
    local Heavy = if not a3 then FontWeight.Bold else FontWeight.Heavy
    local v2 = Instance.new("TextLabel")
    v2.BackgroundTransparency = 1
    v2.BorderSizePixel = 0
    v2.FontFace = UIStyle.font(Heavy)
    v2.TextColor3 = if not a3 then WHITE else INK
    v2.TextXAlignment = Enum.TextXAlignment.Left
    v2.TextYAlignment = Enum.TextYAlignment.Center
    v2.TextWrapped = true
    v2.Text = ""
    v2.ZIndex = 4
    v2.Parent = TextButton
    u1586[v2] = if not a3 then 1.05 else 1.7
    local Bold = FontWeight.Bold
    local WARM = UIStyle.WARM
    local v3 = Instance.new("TextLabel")
    v3.BackgroundTransparency = 1
    v3.BorderSizePixel = 0
    v3.FontFace = UIStyle.font(Bold)
    v3.TextColor3 = WARM
    v3.TextXAlignment = Enum.TextXAlignment.Left
    v3.TextYAlignment = Enum.TextYAlignment.Center
    v3.TextWrapped = true
    v3.Text = ""
    v3.ZIndex = 4
    v3.Parent = TextButton
    u1586[v3] = 1
    v2.TextXAlignment = Enum.TextXAlignment.Center
    v2.TextWrapped = false
    v3.TextXAlignment = Enum.TextXAlignment.Center
    v3.TextWrapped = false
    local u74 = {
        armAt = 0,
        b = TextButton,
        l = v2,
        sub = v3,
        plate = v1,
        fn = a4,
        w = a2,
        solid = a3,
    }
    u1862[a1] = u74

    TextButton.Activated:Connect(function()
        -- Line: 603
        -- upvalues: TextButton (val), u74 (val), u1877 (upval), u1876 (upval), a4 (val)
        if TextButton.Visible and u74.armAt <= (os.clock()) then
            if u1877 or u74.armAt <= u1876 then
                a4()
            end
        end
    end)
end

local function label(a1, a2) -- Line: 609; types: a1: table, a2: string
    local v1, v2 = string.match(a2, "^([^\n]*)\n(.*)$")
    local l = a1.l
    local sub = a1.sub
    l.Text = v1 or a2
    sub.Text = v2 or ""
    local l_2 = a1.l
    local fromScale = UDim2.fromScale
    local v3 = if not v2 then 1 else 0.56
    l_2.Size = fromScale(if a1.b.Name ~= "SPIN" then 1 else 0.74, v3)
    a1.l.TextYAlignment = if not v2 then
        Enum.TextYAlignment.Center
    else
        Enum.TextYAlignment.Bottom
    local sub_2 = a1.sub
    local sub_3 = a1.sub
    local v4 = UDim2.fromScale(0, 0.56)
    v3 = UDim2.fromScale(1, 0.4)
    sub_2.Position = v4
    sub_3.Size = v3
    a1.sub.TextYAlignment = Enum.TextYAlignment.Top
end

__real_registers[10] = FontWeight.SemiBold
local u1922 = Instance.new("TextLabel")
u1922.BackgroundTransparency = 1
u1922.BorderSizePixel = 0
u1922.FontFace = UIStyle.font(__real_registers[10])
u1922.TextColor3 = BODY
u1922.TextXAlignment = Enum.TextXAlignment.Left
u1922.TextYAlignment = Enum.TextYAlignment.Center
u1922.TextWrapped = true
u1922.Text = ""
u1922.ZIndex = 4
u1922.Parent = Frame_4
u1586[u1922] = 1
u1922.TextXAlignment = Enum.TextXAlignment.Center
u1922.BackgroundColor3 = INK
u1922.ZIndex = 6

UIStyle.corner(u1922, 3)

__real_registers[11] = FontWeight.SemiBold
local u1955 = Instance.new("TextLabel")
u1955.BackgroundTransparency = 1
u1955.BorderSizePixel = 0
u1955.FontFace = UIStyle.font(__real_registers[11])
u1955.TextColor3 = BODY
u1955.TextXAlignment = Enum.TextXAlignment.Left
u1955.TextYAlignment = Enum.TextYAlignment.Center
u1955.TextWrapped = true
u1955.Text = ""
u1955.ZIndex = 4
u1955.Parent = Frame_5
u1586[u1955] = 1

do
    local Frame_10 = Instance.new("Frame")
    Frame_10.Name = "Packs"
    Frame_10.Size = UDim2.fromScale(1, 1)
    Frame_10.BackgroundColor3 = INK
    Frame_10.BackgroundTransparency = 1
    Frame_10.BorderSizePixel = 0
    Frame_10.ZIndex = 3
    Frame_10.Parent = Frame_4
    Frame_10.Visible = false
    local u1979 = {b = {}, l = {}}

    for i15, i16 in SpinTraits.SPINS do
        v16 = Instance.new("TextButton")
        v16.Name = "Pack" .. i16.n
        v16.ZIndex = 4

        plate(v16, false)

        v16.Parent = Frame_10
        v17 = v39(v16, 1.1, FontWeight.Bold, WHITE)
        v17.Size = UDim2.fromScale(1, 1)
        v17.TextXAlignment = Enum.TextXAlignment.Center
        v18 = u1979.b
        __real_registers[14] = u1979.l
        v18[i15] = v16
        __real_registers[14][i15] = v17

        v16.Activated:Connect(function() -- Line: 638; upvalues: u4055 (val), i15 (val)
            u4055:FireServer("buy", "spin" .. i15)
        end)
    end

    local u1998 = {}
    v15 = Instance.new("Frame")
    v15.Name = "Fx"
    v15.Size = UDim2.fromScale(1, 1)
    v15.BackgroundColor3 = INK
    v15.BackgroundTransparency = 1
    v15.BorderSizePixel = 0
    v15.ZIndex = 8
    v15.Parent = u3581
    u1998.fx = v15
    u1998.rings = {}
    u1998.bits = {star = {}, shard = {}}
    v15 = Vector2.new(0.5, 0.5)
    __real_registers[43] = u1998.fx
    __real_registers[44] = Instance.new("Frame")
    __real_registers[44].Name = "Hero"
    __real_registers[44].Size = UDim2.fromScale(1, 1)
    __real_registers[44].BackgroundColor3 = INK
    __real_registers[44].BackgroundTransparency = 1
    __real_registers[44].BorderSizePixel = 0
    __real_registers[44].ZIndex = 5
    __real_registers[44].Parent = __real_registers[43]
    __real_registers[43] = piece(u1998.fx, "crack", 3, WHITE, 1)
    u1998.hero = __real_registers[44]
    u1998.cracks = __real_registers[43]
    __real_registers[44] = u1998.hero
    __real_registers[43] = u1998.hero
    __real_registers[44].AnchorPoint = v15
    __real_registers[43].Visible = false
    __real_registers[44] = piece(u1998.hero, "rays", 1, WHITE, 1)
    __real_registers[43] = piece(u1998.hero, "glow", 2, WHITE, 1, 0.5)
    u1998.rays = __real_registers[44]
    u1998.glow = __real_registers[43]
    __real_registers[44] = u1998.rays
    __real_registers[43] = u1998.rays
    __real_registers[45] = UDim2.fromScale(0.5, 0.5)
    __real_registers[44].AnchorPoint = v15
    __real_registers[43].Position = __real_registers[45]
    __real_registers[44] = u1998.glow
    __real_registers[43] = u1998.glow
    __real_registers[45] = u1998.glow
    v16 = UDim2.fromScale(0.5, 0.5)
    v17 = UDim2.new(1, 60, 1, 60)
    __real_registers[44].AnchorPoint = v15
    __real_registers[43].Position = v16
    __real_registers[45].Size = v17
    u1998.still = Instance.new("ImageLabel")
    __real_registers[44] = u1998.still
    __real_registers[43] = u1998.still
    __real_registers[45] = u1998.still
    v16 = u1998.still
    v18 = UDim2.fromScale(1, 1)
    __real_registers[46] = u1998.hero
    __real_registers[44].BackgroundTransparency = 1
    __real_registers[43].Size = v18
    __real_registers[45].ZIndex = 3
    v16.Parent = __real_registers[46]
    u1998.art = __real_registers[24].new(u1998.hero, 4)
    u1998.art.root.Size = UDim2.fromScale(1, 1)

    for i17 = 1, 3 do
        v16 = piece(u1998.fx, "ring", 4, WHITE, 1)
        v16.AnchorPoint = v15
        v16.Visible = false
        u1998.rings[i17] = v16
    end

    __real_registers[44] = u1998.cracks
    __real_registers[43] = u1998.cracks
    __real_registers[44].AnchorPoint = v15
    __real_registers[43].Visible = false

    local function fxOff() -- Line: 666; upvalues: u1998 (val), u4180 (val)
        local hero = u1998.hero
        local cracks = u1998.cracks
        hero.Visible = false
        cracks.Visible = false

        for i, j in u1998.rings do
            j.Visible = false
        end

        local v1 = nil
        local v2 = nil

        for k, n in u1998.bits, v1, v2 do
            for m, i5 in n do
                i5.Visible = false
            end
        end

        u4180.ImageTransparency = 1
    end

    local u2136 = {}
    local u2137 = false
    local u2138 = nil

    local function prices()
        -- Line: 682
        -- upvalues: u2137 (ref), MarketplaceService (val), u2136 (val), u2138 (ref), SpinTraits (val)
        if u2137 then
            return
        end

        u2137 = true

        local function ask(a1, a2)
            -- Line: 687
            -- upvalues: MarketplaceService (upval), u2136 (upval), u2138 (upval)
            -- types: a1: number
            task.spawn(function()
                -- Line: 688
                -- upvalues: MarketplaceService (upval), a1 (val), a2 (val), u2136 (upval), u2138 (upval)
                local success, err = pcall(function()
                    -- Line: 689
                    -- upvalues: MarketplaceService (upval), a1 (upval), a2 (upval)
                    return MarketplaceService:GetProductInfoAsync(a1, a2)
                end)

                if success and type(err) == "table" and type(err.PriceInRobux) == "number" then
                    u2136[a1] = err.PriceInRobux
                    u2138()
                end
            end)
        end

        for i, j in SpinTraits.SPINS do
            local id_3 = j.id
            local Product = Enum.InfoType.Product

            task.spawn(function()
                -- Line: 688
                -- upvalues: MarketplaceService (upval), id_3 (val), Product (val), u2136 (upval), u2138 (upval)
                local success, err = pcall(function()
                    -- Line: 689
                    -- upvalues: MarketplaceService (upval), id_3 (upval), Product (upval)
                    return MarketplaceService:GetProductInfoAsync(id_3, Product)
                end)

                if success and type(err) == "table" and type(err.PriceInRobux) == "number" then
                    u2136[id_3] = err.PriceInRobux
                    u2138()
                end
            end)
        end

        for k, n in SpinTraits.SLOT_PASS do
            local id_2 = n.id
            local GamePass_2 = Enum.InfoType.GamePass

            task.spawn(function()
                -- Line: 688
                -- upvalues: MarketplaceService (upval), id_2 (val), GamePass_2 (val), u2136 (upval), u2138 (upval)
                local success, err = pcall(function()
                    -- Line: 689
                    -- upvalues: MarketplaceService (upval), id_2 (upval), GamePass_2 (upval)
                    return MarketplaceService:GetProductInfoAsync(id_2, GamePass_2)
                end)

                if success and type(err) == "table" and type(err.PriceInRobux) == "number" then
                    u2136[id_2] = err.PriceInRobux
                    u2138()
                end
            end)
        end

        local id = SpinTraits.AUTO_PASS.id
        local GamePass = Enum.InfoType.GamePass

        task.spawn(function()
            -- Line: 688
            -- upvalues: MarketplaceService (upval), id (val), GamePass (val), u2136 (upval), u2138 (upval)
            local success, err = pcall(function()
                -- Line: 689
                -- upvalues: MarketplaceService (upval), id (upval), GamePass (upval)
                return MarketplaceService:GetProductInfoAsync(id, GamePass)
            end)

            if success and type(err) == "table" and type(err.PriceInRobux) == "number" then
                u2136[id] = err.PriceInRobux
                u2138()
            end
        end)
    end

    __real_registers[45] = function(a1) -- Line: 706; upvalues: u2136 (val); types: a1: table
        local robux = u2136[a1.id] or a1.robux
        return "R$ " .. tostring(robux)
    end

    local u2147 = {
        him = 400,
        mid = 400,
        half = 300,
        bh = 56,
        big = 74,
        headY = 0,
        headBottom = 100,
        headW = 600,
        rowsTop = 480,
        x0 = 724,
        colW = 236,
        slotY = 470,
        sh = 66,
        name = 40,
        small = false,
        closeX = 0,
        roomy = true,
        side = {him = 400, mid = 400, half = 300, headW = 600},
    }
    local u2149 = nil
    local u2150 = 0
    local u2151 = ""
    local u2154 = SpinTraits.AUTO.stops[1]
    local u2155 = ""
    local u2156 = 0
    local u2157 = false

    local function openSlots() -- Line: 720; upvalues: u4094 (ref)
        local v1 = {}

        for i, j in if not u4094 then {} else u4094.slots do
            if j.open then
                table.insert(v1, i)
            end
        end

        return v1
    end

    local function show(a1, a2, a3, a4)
        -- Line: 729
        -- upvalues: u1862 (val), label (val)
        -- types: a1: string, a2: boolean, a3: string?, a4: number?
        local u5 = u1862[a1]

        if a2 and not u5.b.Visible then
            u5.armAt = os.clock() + (a4 or 0.35)

            if a4 then
                u5.l.TextTransparency = 0.7
                task.delay(
                    a4,
                    function() -- Line: 735; upvalues: u5 (val)
                        u5.l.TextTransparency = 0
                    end
                )
            end
        end

        u5.b.Visible = a2
        u5.b.Selectable = a2

        if a3 then
            label(u5, a3)
        end
    end

    local function select_(a1)
        -- Line: 746
        -- upvalues: u4097 (ref), UIStyle (val), GuiService (val)
        -- types: a1: userdata?
        if a1 and u4097 and UIStyle.GamepadUI.isPad() then
            task.defer(function() -- Line: 748; upvalues: u4097 (upval), a1 (val), GuiService (upval)
                if u4097 and a1.Visible then
                    GuiService.SelectedObject = a1
                end
            end)
        end
    end

    local function rolling() -- Line: 755; upvalues: u4109 (ref)
        local v1 = true

        if u4109 ~= "roll" then
            v1 = true

            if u4109 ~= "reveal" then
                v1 = u4109 == "wait"
            end
        end

        return v1
    end

    local function active() -- Line: 759; upvalues: u4094 (ref)
        local v1 = u4094
        local v2 = v1 and v1.slots[v1.on]

        if v2 and v2.id ~= "" then
            return v2.id
        end

        return nil
    end

    local function reeling() -- Line: 764; upvalues: u4109 (ref), u2149 (ref)
        local v1 = true

        if u4109 ~= "roll" then
            v1 = true

            if u4109 ~= "auto" then
                v1 = true

                if u4109 ~= "reveal" then
                    v1 = false

                    if u4109 == "wait" then
                        v1 = u2149 == nil
                    end
                end
            end
        end

        return v1
    end

    local function words(a1, a2, a3, a4, a5)
        -- Line: 768
        -- upvalues: u2147 (val), u3738 (ref), u3824 (val), WHITE (val), INK (val)
        -- types: a1: string, a2: string?, a3: string, a4: string, a5: UDim2
        local v1, v2
        local headW = u2147.headW
        local v3 = u3738 * 1.45
        local tag = u3824.tag
        local tagText = u3824.tagText
        local small = u3824.small
        local v4 = a2 ~= nil
        local v5 = string.upper(a2 or "")
        tag.Visible = v4
        tagText.Text = v5
        small.Text = a1
        u3824.tag.ImageColor3 = a5
        local v6 = if not a2 then 0 else #a2 * u3738 * 0.68 + u3738 * 1.3
        local v7 = #a1 * u3738 * 0.55
        v5 = headW - v6 - v7
        local v8 = (v5 - (if not a2 then 0 else if a1 == "" then 0 else u3738 * 0.6)) / 2
        local tag_2 = u3824.tag
        tag_2.Position = UDim2.fromOffset(v8, 0)
        tag_2.Size = UDim2.fromOffset(v6, v3)
        local small_2 = u3824.small
        small_2.Position = UDim2.fromOffset(if not a2 then 0 else v8 + v6 + u3738 * 0.6 - 12, 0)
        small_2.Size = UDim2.fromOffset(if not a2 then headW else v7 + 24, v3)
        local name = u3824.name
        local desc = u3824.desc
        name.Text = a3
        desc.Text = a4
        v8 = math.floor((math.clamp((headW - u3738 * 3) / (math.max(#a3, 1) * 0.6), u3738 * 1.5, u2147.name)))
        u3824.name.TextSize = v8
        u3824.tint.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, a5:Lerp(WHITE, 0.8)),
            ColorSequenceKeypoint.new(0.45, a5:Lerp(WHITE, 0.15)),
            (ColorSequenceKeypoint.new(1, a5:Lerp(INK, 0.25))),
        })
        local band = u3824.band
        v5 = true

        if a3 == "" then
            v5 = a4 ~= ""
        end

        band.Visible = v5
        v7 = (headW - #a3 * v8 * 0.6) / 2 - 10
        v5 = nil
        local v9 = nil

        for i, j in u3824.lines, v5, v9 do
            v1 = false

            if a3 ~= "" then
                v1 = v7 > 24
            end

            j.Visible = v1
            j.BackgroundColor3 = v10
            v1 = if i ~= 1 then headW - v7 else 0
            v2 = v3 + u2147.name * 0.62
            j.Position = UDim2.fromOffset(v1, v2)
            j.Size = UDim2.fromOffset(v7, 2)
        end
    end

    local function headline()
        -- Line: 789
        -- upvalues: u4094 (ref), odds (val), byId (val), u2149 (ref), u4109 (ref), u4157 (ref), words (val)
        -- upvalues: SpinTraits (val), WHITE (val), u2151 (ref), u2150 (ref), openSlots (val), u4148 (ref)
        local id_3, v1, v2, v3, v4, v5, v6, v7
        local v8 = u4094
        local u2 = odds()

        local function top(a1) -- Line: 792; upvalues: u2 (val); types: a1: string
            if 0 < u2[a1] then
                return string.gsub(string.gsub(string.format("%.3f", u2[a1]), "0+$", ""), "%.$", "")
                    .. "%"
            end

            return "YOURS"
        end

        local function tier(a1) -- Line: 795; upvalues: byId (upval); types: a1: string
            return byId[a1].tier
        end

        local v9 = u2149

        if u4109 == "reveal" and u4157 then
            v6 = u4157
            v5 = if not (0 < u2[v6]) then
                "YOURS"
            else
                string.gsub(string.gsub(string.format("%.3f", u2[v6]), "0+$", ""), "%.$", "")
                    .. "%"
            local tier_2 = byId[u4157].tier
            local name = byId[u4157].name
            local desc = byId[u4157].desc
            v2 = u4157
            v3 = v2 and byId[v2]

            words(v5, tier_2, name, desc, if not v3 then WHITE else SpinTraits.TIER_COLOR[v3.tier])

            return
        end

        if v9 then
            v4 = true

            if u4109 ~= "roll" then
                v4 = true

                if u4109 ~= "auto" then
                    v4 = true

                    if u4109 ~= "reveal" then
                        v4 = false

                        if u4109 == "wait" then
                            v4 = u2149 == nil
                        end
                    end
                end
            end

            if not v4 then
                v4 = byId[v9]

                if u4109 ~= "sure" then
                    v5 = openSlots()
                    local id_2 = if not v8 then
                        ""
                    else
                        if #v5 ~= 1 then "" else v8.slots[v5[1]].id
                    v7 = if not (0 < u2[v9]) then
                        "YOURS"
                    else
                        string.gsub(string.gsub(string.format("%.3f", u2[v9]), "0+$", ""), "%.$", "")
                            .. "%"
                    local tier_5 = v4.tier
                    local name_2 = v4.name
                    local desc_2 = v4.desc
                    v3 = desc_2
                        .. (if u4109 ~= "pick" then
                            if id_2 == "" then
                                ""
                            else
                                "\nKeeping it replaces " .. byId[id_2].name .. "."
                        else
                            "\nChoose a slot. The trait in it goes.")
                    local v10 = v9 and byId[v9]

                    words(v7, tier_5, name_2, v3, if not v10 then WHITE else SpinTraits.TIER_COLOR[v10.tier])

                    return
                end

                if u2151 == "skip" then
                    local tier_3 = v4.tier
                    v7 = "Skip " .. v4.name .. "?"
                    v1 = "Are you sure you want to skip " .. v4.name .. "? You'll lose it."
                    v3 = v9 and byId[v9]

                    words("ARE YOU SURE?", tier_3, v7, v1, if not v3 then WHITE else SpinTraits.TIER_COLOR[v3.tier])

                    return
                end

                local id = v8.slots[u2150].id
                local tier_4 = byId[id].tier
                v1 = "Replace " .. byId[id].name .. "?"
                v2 = "You'll lose " .. byId[id].name .. ". " .. v4.name .. " takes its place."
                local v11 = id and byId[id]

                words("ARE YOU SURE?", tier_4, v1, v2, if not v11 then WHITE else SpinTraits.TIER_COLOR[v11.tier])

                return
            end
        end

        v4 = true

        if u4109 ~= "roll" then
            v4 = true

            if u4109 ~= "auto" then
                v4 = true

                if u4109 ~= "reveal" then
                    v4 = false

                    if u4109 == "wait" then
                        v4 = u2149 == nil
                    end
                end
            end
        end

        if v4 then
            if u4109 ~= "wait" then
                return
            end

            words("SPINNING", nil, "", "", WHITE)

            return
        end

        if u4109 == "packs" then
            words("", nil, "Get spins", "Every spin rolls the chances in the list.", WHITE)
            return
        end

        if u4148 then
            v7 = u4148
            local v12 = if not (0 < u2[v7]) then
                "YOURS"
            else
                string.gsub(string.gsub(string.format("%.3f", u2[v7]), "0+$", ""), "%.$", "")
                    .. "%"
            local tier_6 = byId[u4148].tier
            local name_3 = byId[u4148].name
            local desc_3 = byId[u4148].desc
            v2 = u4148
            v3 = v2 and byId[v2]
            v1 = if not v3 then WHITE else SpinTraits.TIER_COLOR[v3.tier]

            words("PREVIEW  ·  " .. v12, tier_6, name_3, desc_3, v1)

            return
        end

        if not v8 then
            words("", nil, "", "Loading your traits...", WHITE)
            return
        end

        v5 = u4094
        v6 = v5 and v5.slots[v5.on]

        if not (if not v6 then nil else if v6.id == "" then nil else v6.id) then
            words("YOUR TRAIT", nil, "None yet", "Spin to get one. Press any trait in the list to see it on you.", WHITE)
            return
        end

        local tier_7 = byId[id_3].tier
        local name_4 = byId[id_3].name
        local desc_4 = byId[id_3].desc
        v3 = id_3 and byId[id_3]

        words("YOUR TRAIT", tier_7, name_4, desc_4, if not v3 then WHITE else SpinTraits.TIER_COLOR[v3.tier])
    end

    local function outfit()
        -- Line: 835
        -- upvalues: u4142 (ref), u4109 (ref), u4148 (ref), u2149 (ref), u4094 (ref), TraitStage (val), byId (val)
        -- upvalues: SpinTraits (val), WHITE (val)
        local v1 = u4142

        if v1 then
            local v2 = true

            if u4109 ~= "roll" then
                v2 = true

                if u4109 ~= "reveal" then
                    v2 = u4109 == "wait"
                end
            end

            if not v2 and u4109 ~= "auto" then
                local v3, v4
                local id = u4148

                if not id then
                    id = u2149

                    if not id then
                        local v5 = u4094
                        v3 = v5 and v5.slots[v5.on]
                        id = if not v3 then nil else if v3.id == "" then nil else v3.id
                    end
                end

                v1.wear(id)

                local tint = v1.tint
                local color = TraitStage.color

                if not id or not color then
                    v4 = id and byId[id]
                    v3 = if not v4 then WHITE else SpinTraits.TIER_COLOR[v4.tier]
                else
                    v3 = color(id)

                    if not v3 then
                        v4 = id and byId[id]
                        v3 = if not v4 then WHITE else SpinTraits.TIER_COLOR[v4.tier]
                    end
                end

                tint(v3, if not id then 0 else 0.4)
            end
        end
    end

    local function sideHidden()
        -- Line: 843
        -- upvalues: u4160 (ref), u4091 (ref), u4109 (ref), u2149 (ref), u4154 (ref)
        local v1 = u4160

        if not v1 then
            v1 = u4091

            if v1 then
                v1 = true

                if u4109 ~= "roll" then
                    v1 = true

                    if u4109 ~= "auto" then
                        v1 = true

                        if u4109 ~= "reveal" then
                            v1 = false

                            if u4109 == "wait" then
                                v1 = u2149 == nil
                            end
                        end
                    end
                end

                if not v1 then
                    v1 = u4154
                end
            end
        end

        return v1
    end

    local function aim(a1)
        -- Line: 846
        -- upvalues: u4142 (ref), ScreenGui (val), u3581 (val), UIScale (val), u2147 (val), u4091 (ref), u3738 (ref)
        -- upvalues: u4103 (ref), Frame_10 (val), u4160 (ref), u4109 (ref), u2149 (ref), u4154 (ref), u471 (ref)
        -- types: a1: boolean?
        local v1 = u4142
        local AbsoluteSize = ScreenGui.AbsoluteSize

        if v1 and not (AbsoluteSize.X < 10) then
            local v2 = u3581.AbsolutePosition - ScreenGui.AbsolutePosition
            local Scale = UIScale.Scale
            local rowsTop = u2147.rowsTop
            local v3 = rowsTop - (if not u4091 then -4 else u3738 * 1.5 + 6)

            if not u4103 and Frame_10.Visible then
                v3 = Frame_10.Position.Y.Offset + 60
            end

            local v4 = u4160

            if not v4 then
                v4 = u4091

                if v4 then
                    v4 = true

                    if u4109 ~= "roll" then
                        v4 = true

                        if u4109 ~= "auto" then
                            v4 = true

                            if u4109 ~= "reveal" then
                                v4 = false

                                if u4109 == "wait" then
                                    v4 = u2149 == nil
                                end
                            end
                        end
                    end

                    if not v4 then
                        v4 = u4154
                    end
                end
            end

            local him = if not v4 then u2147.him else u471 / 2
            local v5 = math.max(u2147.headBottom, v3 - 1.36 * (if v4 then 2 * him else if u4091 then u2147.x0 - 4 else 2 * him))

            v1.lens((v2.X + him * Scale) / AbsoluteSize.X, (v2.Y + v5 * Scale) / AbsoluteSize.Y, (v2.Y + v3 * Scale) / AbsoluteSize.Y, a1)
        end
    end

    local function place()
        -- Line: 863
        -- upvalues: u2147 (val), u4160 (ref), u471 (ref), u4091 (ref), TextButton_2 (val), Frame_6 (val), u3738 (ref)
        -- upvalues: u3824 (val)
        local v1, v2
        local side = u2147.side
        local him = side.him
        local mid = side.mid
        local half = side.half
        local headW = side.headW
        u2147.him = him
        u2147.mid = mid
        u2147.half = half
        u2147.headW = headW

        if u4160 then
            v1 = u471 / 2
            v2 = u471 / 2
            local v3 = math.min(360, u471 / 2 - 4)
            u2147.him = v1
            u2147.mid = v2
            u2147.half = v3
            local v4 = if not u4091 then
                math.min(u2147.half, u471 / 2 - 60) * 2
            else
                u471 - 8
            u2147.headW = v4
        end

        TextButton_2.Position = UDim2.fromOffset(if not u4160 then u2147.closeX else u471 - TextButton_2.Size.X.Offset - 2, TextButton_2.Position.Y.Offset)
        local v5 = UDim2.fromOffset(u2147.mid, u2147.headY)
        v1 = UDim2.fromOffset(u2147.headW, u3738 * 9)
        Frame_6.Position = v5
        Frame_6.Size = v1
        local v6 = u3738 * 1.45
        local name = u3824.name
        local headW_3 = u2147.headW
        v5 = u2147.name * 1.2
        name.Position = UDim2.fromOffset(0, v6)
        name.Size = UDim2.fromOffset(headW_3, v5)
        local band = u3824.band
        local band_2 = u3824.band
        v5 = UDim2.fromOffset(-u2147.headW * 0.1, -u3738 * 2)
        v1 = UDim2.fromOffset(u2147.headW * 1.2, u3738 * 7 + u2147.name * 1.17)
        band.Position = v5
        band_2.Size = v1
        local v7 = math.max(u2147.headW, u2147.half * 2)
        local desc = u3824.desc
        v5 = (u2147.headW - v7) / 2
        v1 = v6 + u3738 * 0.15 + u2147.name * 1.17
        v2 = u3738 * 4.6
        desc.Position = UDim2.fromOffset(v5, v1)
        desc.Size = UDim2.fromOffset(v7, v2)
    end

    local u2250 = {}
    u2250.frame = piece(Frame_9, "line", 3, WHITE, 0.1, 0.42)
    u2250.GOLD = Color3.fromRGB(255, 205, 84)

    local function arrange()
        -- Line: 881
        -- upvalues: u3738 (ref), u1863 (val), u1862 (val), u2147 (val), u475 (ref), u4091 (ref), u2250 (val)
        -- upvalues: u1955 (val), u4088 (ref), Frame_8 (val), u1625 (val), u1922 (val), u4109 (ref), u2149 (ref)
        -- upvalues: Frame_10 (val), u1979 (val)
        local b_3, bh_2, fromOffset_3, v1, v2, v3, v4, v5, v6
        local u483 = math.clamp(u3738 / 15, 1, 1.35)
        local v7 = {}
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in u1863, v9, v10 do
            v6 = u1862[j]

            if v6.b.Visible then
                table.insert(if j == "AUTO" then v8 else if j == "AUTOBUY" then v8 else if j ~= "UNTIL" then v7 else v8, v6)
            end
        end

        local function row(a1, a2, a3)
            -- Line: 890
            -- upvalues: u483 (val), u2147 (upval)
            -- types: a1: table, a2: number, a3: number
            local b, v1, v2
            local v3 = 0
            local v4 = (#a1 - 1) * 10

            for i, j in a1 do
                v3 = v3 + j.w * u483
            end

            local v5 = math.min(1, (u2147.half * 2 - v4) / (math.max(v3, 1)))
            local v6 = u2147.mid - (v3 * v5 + v4) / 2

            for k, n in a1 do
                b = n.b
                v1 = math.floor(v6)
                v2 = math.floor(n.w * u483 * v5)
                b.Position = UDim2.fromOffset(v1, a2)
                b.Size = UDim2.fromOffset(v2, a3)
                v6 = v6 + (n.w * u483 * v5 + 10)
            end

            return v6
        end

        v9 = u475 - u2147.big - 8
        v10 = row(v7, v9, u2147.big)
        v7 = u4091 or u2147.mid * 2 - v10 - 6 < u2147.bh * 1.7

        if not v7 then
            v5 = math.floor((math.min(u483 * 176, u2147.mid * 2 - v10 - 6)))

            for k, n in v8 do
                b_3 = n.b
                v3 = u475 - 4 - u2147.bh - (#v8 - k) * (u2147.bh + 8)
                bh_2 = u2147.bh
                b_3.Position = UDim2.fromOffset(0, v3)
                b_3.Size = UDim2.fromOffset(v5, bh_2)
            end
        elseif not (#v8 > 0) then
            v5 = math.floor((math.min(u483 * 176, u2147.mid * 2 - v10 - 6)))

            for m, i5 in v8 do
                b_3 = i5.b
                v3 = u475 - 4 - u2147.bh - (#v8 - m) * (u2147.bh + 8)
                bh_2 = u2147.bh
                b_3.Position = UDim2.fromOffset(0, v3)
                b_3.Size = UDim2.fromOffset(v5, bh_2)
            end
        else
            v9 = v9 - (u2147.bh + 12)
            row(v8, v9, u2147.bh)
        end

        u2147.rowsTop = v9 - 4
        local b = u1862.SPIN.b
        u2250.frame.Visible = b.Visible
        u2250.frame.AnchorPoint = Vector2.new(0.5, 0.5)
        u2250.frame.Position = b.Position
            + UDim2.fromOffset(b.Size.X.Offset / 2, u2147.big / 2)
        u2250.frame.Size = b.Size + UDim2.fromOffset(14, 14)
        local v11 = u2147.x0 - 20 - v10
        v5 = u2147.mid * 2 - v10 + 10
        local Offset = if not (#v8 > 0) then
            0
        else
            if v7 then 0 else v8[1].b.Size.X.Offset
        v6 = u2147
        local v12 = not u4091

        if v12 then
            v12 = true

            if not (u3738 * 7 <= v11) then
                v1 = v5 - 26 - Offset
                v12 = u3738 * 7 <= v1
            end
        end

        v6.roomy = v12
        u1955.TextXAlignment = if not (u3738 * 7 <= v11) then
            Enum.TextXAlignment.Right
        else
            Enum.TextXAlignment.Left

        if not (u3738 * 7 <= v11) then
            v12 = Offset + 10
            v1 = u475 - u2147.big - 8
            v2 = math.max(v5 - 26 - Offset, 10)
            local big_2 = u2147.big
            u1955.Position = UDim2.fromOffset(v12, v1)
            u1955.Size = UDim2.fromOffset(v2, big_2)
        else
            v12 = v10 + 8
            v1 = u475 - u2147.big - 8
            local big = u2147.big
            u1955.Position = UDim2.fromOffset(v12, v1)
            u1955.Size = UDim2.fromOffset(v11, big)
        end

        local v13 = u2147.half * 2
        v2 = v13 / (if not u4091 then 3.7 else 2.7)
        v13 = (u2147.rowsTop - u2147.headBottom) * 0.56
        u4088 = math.floor((math.min(if not u4091 then 176 else 190, v2, v13)))
        v12 = u2147.mid - u2147.half
        v1 = u2147.rowsTop - 14 - u4088
        v2 = u2147.half * 2
        v13 = u4088
        Frame_8.Position = UDim2.fromOffset(v12, v1)
        Frame_8.Size = UDim2.fromOffset(v2, v13)
        local band = u1625.band
        local band_2 = u1625.band
        v1 = UDim2.fromScale(0.5, 0.5)
        v2 = UDim2.new(1, if not u4091 then 60 else 0, 0.86, 0)
        band.Position = v1
        band_2.Size = v2
        u1625.glow.Size = UDim2.fromOffset(u4088 + 54, u4088 + 54)

        for i6, i7 in u1625.tips do
            fromOffset_3 = UDim2.fromOffset
            v4 = u4088 * 0.2
            i7.Size = fromOffset_3(v4, u4088 * 0.2)
        end

        local v14 = u3738 * (if not u4091 then 2.7 else 1.5)
        v6 = u1922
        v12 = u2147.mid - u2147.half
        v3 = true

        if u4109 ~= "roll" then
            v3 = true

            if u4109 ~= "auto" then
                v3 = true

                if u4109 ~= "reveal" then
                    v3 = false

                    if u4109 == "wait" then
                        v3 = u2149 == nil
                    end
                end
            end
        end

        v1 = (if not v3 then v9 else Frame_8.Position.Y.Offset - 12) - v14 - 5
        v2 = u2147.half * 2
        v6.Position = UDim2.fromOffset(v12, v1)
        v6.Size = UDim2.fromOffset(v2, v14)
        v14 = math.max(u2147.bh, 50)
        v12 = u2147.mid - u2147.half
        v1 = v9 - u3738 * 1.4 - 14 - v14 * 2
        v2 = u2147.half * 2
        v13 = v14 * 2 + 8
        Frame_10.Position = UDim2.fromOffset(v12, v1)
        Frame_10.Size = UDim2.fromOffset(v2, v13)
        v5 = (u2147.half * 2 - 16) / 3

        for i8, i9 in u1979.b do
            v3 = (i8 - 1) % 3 * (v5 + 8)
            v4 = (i8 - 1) // 3 * (v14 + 8)
            i9.Position = UDim2.fromOffset(v3, v4)
            i9.Size = UDim2.fromOffset(v5, v14)
        end
    end

    local u2293 = {}
    local u2295 = {}

    local function loop(a1, a2, a3, a4, a5, a6)
        -- Line: 955
        -- upvalues: u2295 (val), TweenService (val)
        -- types: a1: string, a2: boolean, a3: userdata, a4: userdata, a5: table, a6: table
        if a2 == (u2295[a1] ~= nil) then
            return
        end

        if a2 then
            for k, n in a5 do
                a3[k] = n
            end

            u2295[a1] = (TweenService:Create(a3, a4, a6))
            u2295[a1]:Play()

            return
        end

        u2295[a1]:Cancel()

        u2295[a1] = nil

        for i, j in a5 do
            a3[i] = j
        end
    end

    local function u2300(a1, a2)
        -- Line: 972
        -- upvalues: loop (val), u2250 (val), u3886 (val)
        -- types: a1: boolean, a2: boolean
        local EasingStyle = Enum.EasingStyle
        loop(
            "spin",
            a1 and a2,
            u2250.frame,
            TweenInfo.new(1.1, EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            {ImageTransparency = 0.1},
            {ImageTransparency = 0.7}
        )

        loop(
            "gold",
            a1,
            u2250.gold,
            TweenInfo.new(1.1, EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 2.6),
            {Offset = Vector2.new(-1, 0)},
            {Offset = Vector2.new(1, 0)}
        )

        loop(
            "sheen",
            a1 and a2,
            u2250.sheen,
            TweenInfo.new(1.1, EasingStyle.Quad, Enum.EasingDirection.InOut, -1, false, 1.6),
            {Offset = Vector2.new(-1, 0)},
            {Offset = Vector2.new(1, 0)}
        )

        for i, j in u3886 do
            if j.shine then
                loop(
                    j.tier,
                    a1,
                    j.shine,
                    TweenInfo.new(2.4, EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, i * 0.5 + 1.4),
                    {Offset = Vector2.new(-1, 0)},
                    {Offset = Vector2.new(1, 0)}
                )
            end
        end
    end

    local function paintSlots(a1)
        -- Line: 985
        -- upvalues: u4094 (ref), SpinTraits (val), u1432 (val), u2147 (val), byId (val), WHITE (val), GREY (val)
        -- upvalues: flat (val), u3751 (ref), INK (val), BODY (val), u3738 (ref), u2136 (val), u4109 (ref), u2250 (val)
        -- types: a1: boolean
        local b, b_2, glow, glow_2, id, img, img_2, img_3, name_4, none, none_4, none_5, robux, top, top_2, top_4,
            top_5, top_7, top_8, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
        local v16 = u4094
        local v17 = {}
        local MAX_SLOTS = SpinTraits.MAX_SLOTS

        for i = 1, MAX_SLOTS do
            v15 = v16 and v16.slots[i]

            if not v15 then
                if not v16 and i == 1 then
                    table.insert(v17, i)
                end
            elseif v15.open or v16.paidSlots or not v16 and i == 1 then
                table.insert(v17, i)
            end

            u1432[i].b.Visible = false
        end

        local v18 = (u2147.colW - (#v17 - 1) * 8) / #v17
        local sh = u2147.sh
        v15 = nil
        local v19 = nil

        for j, k in v17, v15, v19 do
            v1 = u1432[k]
            v3 = byId[(if not v16 then {open = true, id = ""} else v16.slots[k]).id]

            if not v3 then
                v4 = GREY
            else
                id = v2.id
                v6 = id and byId[id]
                v4 = if not v6 then WHITE else SpinTraits.TIER_COLOR[v6.tier]
            end

            v1.b.Visible = not a1
            b = v1.b
            b.Position = UDim2.fromOffset(u2147.x0 + (j - 1) * (v18 + 8), u2147.slotY)
            b.Size = UDim2.fromOffset(v18, sh)

            if v3 then
                flat(v1.img, v2.id)
            end

            v5 = false

            if v16 ~= nil then
                v5 = false

                if v16.on == k then
                    v5 = v3 ~= nil
                end
            end

            v6 = #v17 == 1
            v7 = v3 ~= nil
            img = v1.img
            none = v1.none
            img.Visible = v7
            none.Visible = not v7
            v1.none.ImageRectOffset = Vector2.new(if not v2.open then 384 else 256, 0)
            v1.none.ImageTransparency = if not v2.open then 0.4 else 0.7
            v1.tint.BackgroundColor3 = v4
            v1.tint.Visible = v7
            glow = v1.glow
            glow_2 = v1.glow
            glow.Visible = v5
            glow_2.ImageColor3 = v4
            v1.plate.line.ImageColor3 = if not v5 then WHITE else v4:Lerp(WHITE, 0.35)
            v8 = sh - 8
            v9 = u3751 * 1.5
            top = v1.top
            top_2 = v1.top
            top.BackgroundColor3 = INK
            top_2.BackgroundTransparency = 1
            img_2 = v1.img
            img_2.Position = UDim2.fromOffset(5, 4)
            img_2.Size = UDim2.fromOffset(v8, v8)
            v1.name.Visible = v6
            v1.name.Text = if not v3 then
                if not v2.open then "Locked" else "Empty slot"
            else
                v3.name
            v1.name.TextColor3 = if not v3 then BODY else v4:Lerp(WHITE, 0.4)
            v1.top.TextXAlignment = if not v6 then
                Enum.TextXAlignment.Center
            else
                Enum.TextXAlignment.Left

            if v6 then
                none_4 = v1.none
                none_4.Position = UDim2.fromOffset(5, 4)
                none_4.Size = UDim2.fromOffset(v8, v8)
                name_4 = v1.name
                v11 = v8 + 15
                v12 = sh / 2 - u3738 * 1.4
                v13 = v18 - v8 - 19
                v14 = u3738 * 1.4
                name_4.Position = UDim2.fromOffset(v11, v12)
                name_4.Size = UDim2.fromOffset(v13, v14)
                top_4 = v1.top
                v11 = v8 + 15
                v12 = sh / 2
                v13 = v18 - v8 - 19
                v14 = u3738 * 1.3
                top_4.Position = UDim2.fromOffset(v11, v12)
                top_4.Size = UDim2.fromOffset(v13, v14)
            elseif not v7 then
                v10 = sh - v9 - 6
                none_5 = v1.none
                none_5.Position = UDim2.fromOffset((v18 - v10) / 2, 3)
                none_5.Size = UDim2.fromOffset(v10, v10)
                top_7 = v1.top
                v12 = sh - v9 - 4
                v13 = v18 - 6
                top_7.Position = UDim2.fromOffset(3, v12)
                top_7.Size = UDim2.fromOffset(v13, v9)
            else
                img_3 = v1.img
                img_3.Position = UDim2.fromOffset(if not (v18 - v8 - 10 < u3751 * 2.9) then 5 else (v18 - v8) / 2, 4)
                img_3.Size = UDim2.fromOffset(v8, v8)
                top_5 = v1.top
                v12 = if not v4 then 0 else sh - 6 - u3751 * 1.2
                v14 = if not v4 then sh else u3751 * 1.2
                top_5.Position = UDim2.fromOffset(if not v4 then v8 + 6 else (v18 - v8) / 2 + 2, v12)
                top_5.Size = UDim2.fromOffset(if not v4 then v18 - v8 - 10 else v8 - 4, v14)
                v11 = if not v4 then 1 else 0.1
                v1.top.BackgroundTransparency = v11
            end

            top_8 = v1.top

            if v2.open then
                v11 = if u4109 ~= "pick" then
                    if not v5 then
                        if not v3 then if not v6 then "EMPTY" else "Spin to fill it" else "USE"
                    else
                        "ON"
                else
                    "HERE"
            else
                v12 = SpinTraits.SLOT_PASS[k]
                robux = u2136[v12.id] or v12.robux
                v11 = "R$ " .. tostring(robux)
            end

            top_8.Text = v11
            v1.top.TextColor3 = if v2.open then
                if v5 then
                    WHITE
                else
                    if u4109 ~= "pick" then if not v3 then GREY else BODY else WHITE
            else
                u2250.GOLD
            b_2 = v1.b
            v12 = true

            if u4109 ~= "roll" then
                v12 = true

                if u4109 ~= "reveal" then
                    v12 = u4109 == "wait"
                end
            end

            b_2.Selectable = not v12
        end
    end

    function u2138()
        -- Line: 1041
        -- upvalues: u4094 (ref), u4097 (ref), u4109 (ref), u3848 (val), TextButton_2 (val), UIStyle (val), u2147 (val)
        -- upvalues: __G (val), show (val), spaced (val), u1862 (val), label (val), SpinTraits (val), u2136 (val)
        -- upvalues: u2154 (ref), u2149 (ref), WHITE (val), u2250 (val), u2151 (ref), u4160 (ref), place (val)
        -- upvalues: u4103 (ref), u3794 (val), u1594 (val), u2293 (val), TweenService (val), arrange (val)
        -- upvalues: Frame_8 (val), Frame_10 (val), u1955 (val), u4091 (ref), u1922 (val), u2156 (ref), u2155 (ref)
        -- upvalues: headline (val), u4154 (ref), Frame_7 (val), odds (val), u3886 (val), INK (val), focus (val)
        -- upvalues: paintSlots (val), u1979 (val), u2300 (ref), u4106 (ref), outfit (val), aim (val)
        local hit, n, open, robux_3, v1, v2, v3, v4
        local v5 = u4094

        if not u4097 then
            return
        end

        local v6 = true

        if u4109 ~= "roll" then
            v6 = true

            if u4109 ~= "reveal" then
                v6 = u4109 == "wait"
            end
        end

        local v7 = not v6
        u3848.TextTransparency = if not v7 then 0.75 else 0
        TextButton_2.Selectable = v7
        v6 = u3848
        v6.Text = (if not UIStyle.GamepadUI.isPad() then
            ""
        else
            (UIStyle.GamepadUI.cap(Enum.KeyCode.ButtonB)) .. "   ")
            .. (if not u2147.small then
                "EXIT TO "
                    .. (if not __G.MenuStage then
                        "GAME"
                    else
                        if not __G.MenuStage.on then "GAME" else "MENU")
            else
                "EXIT")
        v7 = false

        if v5 ~= nil then
            v7 = v5.inf == true
        end

        local spins = if not v5 then 0 else if not v7 then v5.spins else (1 / 0)
        local v8 = false

        if u4109 == "idle" then
            v8 = false

            if v5 ~= nil then
                v8 = v5.result == nil
            end
        end

        local v9 = v8 and spins > 0
        show("STOP", u4109 == "auto", spaced("Stop"))

        local auto = v8 and v5.auto
        local AUTO = u1862.AUTO

        if auto and not AUTO.b.Visible then
            AUTO.armAt = os.clock() + 0.35
        end

        AUTO.b.Visible = auto
        AUTO.b.Selectable = auto

        label(AUTO, "AUTO SPIN")

        local paidSlots = v8 and not v5.auto and v5.paidSlots
        local AUTO_PASS = SpinTraits.AUTO_PASS
        local robux = u2136[AUTO_PASS.id] or AUTO_PASS.robux
        local v10 = "AUTO SPIN\n" .. "R$ " .. tostring(robux)
        local AUTOBUY = u1862.AUTOBUY

        if paidSlots and not AUTOBUY.b.Visible then
            AUTOBUY.armAt = os.clock() + 0.35
        end

        AUTOBUY.b.Visible = paidSlots
        AUTOBUY.b.Selectable = paidSlots

        if v10 then
            label(AUTOBUY, v10)
        end

        local auto_2 = v8 and v5.auto
        v10 = "STOP AT\n" .. (string.upper(u2154)) .. (if u2154 ~= "Mythic" then " +" else "")
        local UNTIL = u1862.UNTIL

        if auto_2 and not UNTIL.b.Visible then
            UNTIL.armAt = os.clock() + 0.35
        end

        UNTIL.b.Visible = auto_2
        UNTIL.b.Selectable = auto_2

        if v10 then
            label(UNTIL, v10)
        end

        u1862.UNTIL.sub.TextColor3 = SpinTraits.TIER_COLOR[u2154]
        local v11 = true

        if u4109 ~= "idle" then
            v11 = true

            if u4109 ~= "roll" then
                v11 = true

                if u4109 ~= "reveal" then
                    v11 = u4109 == "wait"
                end
            end

            if v11 then
                v10 = false

                if u4109 == "wait" then
                    v10 = u2149
                end

                v11 = not v10
            end
        end

        local Spin = if v5 ~= nil then spaced("Spin") else "LOADING"
        local SPIN = u1862.SPIN

        if v11 and not SPIN.b.Visible then
            SPIN.armAt = os.clock() + 0.35
        end

        SPIN.b.Visible = v11
        SPIN.b.Selectable = v11

        if Spin then
            label(SPIN, Spin)
        end

        local SPIN_2 = u1862.SPIN
        local v12 = if not v9 then 0.55 else 0
        SPIN_2.l.TextTransparency = v12
        SPIN_2.plate.fill.ImageColor3 = if not v9 then Color3.fromRGB(150, 150, 156) else WHITE
        local b = SPIN_2.b
        local v13 = true

        if u4109 ~= "roll" then
            v13 = true

            if u4109 ~= "reveal" then
                v13 = u4109 == "wait"
            end
        end

        b.Selectable = not v13
        local count = u2250.count
        local left = u2250.left
        count.Text = if not v5 then "" else if not v7 then tostring(spins) else "∞"
        left.Text = if not v5 then "" else "LEFT"
        local paid = v8 and v5.paid
        local v14 = SpinTraits.SPINS[1]
        local robux_2 = u2136[v14.id] or v14.robux
        v12 = "BUY SPINS\nFROM " .. "R$ " .. tostring(robux_2)
        local GET = u1862.GET

        if paid and not GET.b.Visible then
            GET.armAt = os.clock() + 0.35
        end

        GET.b.Visible = paid
        GET.b.Selectable = paid

        if v12 then
            label(GET, v12)
        end

        v10 = u4109 == "packs"
        local PACKBACK = u1862.PACKBACK

        if v10 and not PACKBACK.b.Visible then
            PACKBACK.armAt = os.clock() + 0.35
        end

        PACKBACK.b.Visible = v10
        PACKBACK.b.Selectable = v10

        label(PACKBACK, "BACK")
        show("KEEP", u4109 == "choice", spaced("Keep"))
        show("SKIP", u4109 == "choice", spaced("Skip"))

        v10 = u4109 == "sure"
        v12 = if u2151 ~= "skip" then "GO BACK" else "KEEP IT"
        local KEEPIT = u1862.KEEPIT

        if v10 and not KEEPIT.b.Visible then
            KEEPIT.armAt = os.clock() + 0.35
        end

        KEEPIT.b.Visible = v10
        KEEPIT.b.Selectable = v10

        if v12 then
            label(KEEPIT, v12)
        end

        local v15 = if u2151 ~= "skip" then "REPLACE" else "SKIP"
        show("SURE", u4109 == "sure", v15, 0.7)

        v10 = u4109 == "pick"
        local PICKBACK = u1862.PICKBACK

        if v10 and not PICKBACK.b.Visible then
            PICKBACK.armAt = os.clock() + 0.35
        end

        PICKBACK.b.Visible = v10
        PICKBACK.b.Selectable = v10

        label(PICKBACK, "BACK")

        if u4160 and u4109 ~= "reveal" and u4109 ~= "choice" and u4109 ~= "sure" then
            local Quint, fromOffset, v16, v17, v18

            if u4109 ~= "wait" then
                u4160 = false
                place()

                if not u4103 then
                    v10 = {u3794, u1594}
                    v12 = nil
                    v13 = nil

                    for i, j in v10, v12, v13 do
                        fromOffset = UDim2.fromOffset
                        v1 = u2147.colW + 40
                        j.Position = fromOffset(v1, 0)
                        v17 = {Position = UDim2.new()}
                        Quint = Enum.EasingStyle.Quint
                        v18 = TweenInfo.new(0.4, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
                        v16 = TweenService:Create(j, v18, v17)

                        v16:Play()
                        table.insert(u2293, v16)
                    end
                end
            elseif not u2149 then
                u4160 = false
                place()

                if not u4103 then
                    v10 = {u3794, u1594}
                    v12 = nil
                    v13 = nil

                    for k, n2 in v10, v12, v13 do
                        fromOffset = UDim2.fromOffset
                        v1 = u2147.colW + 40
                        n2.Position = fromOffset(v1, 0)
                        v17 = {Position = UDim2.new()}
                        Quint = Enum.EasingStyle.Quint
                        v18 = TweenInfo.new(0.4, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
                        v16 = TweenService:Create(n2, v18, v17)

                        v16:Play()
                        table.insert(u2293, v16)
                    end
                end
            end
        end

        arrange()

        v12 = true

        if u4109 ~= "roll" then
            v12 = true

            if u4109 ~= "auto" then
                v12 = true

                if u4109 ~= "reveal" then
                    v12 = false

                    if u4109 == "wait" then
                        v12 = u2149 == nil
                    end
                end
            end
        end

        Frame_8.Visible = v12
        Frame_10.Visible = u4109 == "packs"
        v10 = if not v5 then 0 else math.max(0, v5.switchAt - (workspace:GetServerTimeNow()))
        v12 = if not v7 then
            spins .. (if spins ~= 1 then " spins left" else " spin left")
        else
            "Spins never run out"
        v13 = ""
        v15 = ""

        if v5 then
            if v5.full then
                v13 = "Free spins"
                v15 = "full"
            elseif not (v10 > 0) then
                v13 = "Next free spin"
                v15 = (math.max(1, (math.ceil(v5.nextIn / 60)))) .. " min"
            else
                v13 = "Switch again in"
                v15 = (math.ceil(v10)) .. " s"
            end
        end

        v10 = false

        if v5 ~= nil then
            v10 = true

            if u4109 ~= "idle" then
                v10 = u4109 == "packs"
            end
        end

        u1955.Text = if not v10 then
            if u4109 ~= "auto" then "" else if u4091 then "" else v12
        else
            if not u2147.roomy then
                if u4109 ~= "auto" then "" else if u4091 then "" else v12
            else
                v13 .. "\n" .. v15
        u1922.Text = if not (os.clock() - u2156 < 5) then
            if u4109 ~= "auto" then
                if not v10 then "" else if u2147.roomy then "" else v13 .. ": " .. v15
            else
                if u4091 then
                    v12 .. ". Stops at " .. u2154 .. " or better."
                else
                    if u2154 ~= "Mythic" then
                        "Skips anything under " .. (string.upper(u2154)) .. "."
                    else
                        "Stops only at a MYTHIC. Skips Legendaries too."
        else
            if u2155 ~= "" then
                u2155
            else
                if u4109 ~= "auto" then
                    if not v10 then "" else if u2147.roomy then "" else v13 .. ": " .. v15
                else
                    if u4091 then
                        v12 .. ". Stops at " .. u2154 .. " or better."
                    else
                        if u2154 ~= "Mythic" then
                            "Skips anything under " .. (string.upper(u2154)) .. "."
                        else
                            "Stops only at a MYTHIC. Skips Legendaries too."
        u1922.BackgroundTransparency = if u1922.Text == "" then
            1
        else
            if not v10 then
                0.35
            else
                if u2147.roomy then 0.35 else if u1922.Text == u2155 then 0.35 else 1

        headline()

        v15 = u4160

        if not v15 then
            v15 = u4091

            if v15 then
                v15 = true

                if u4109 ~= "roll" then
                    v15 = true

                    if u4109 ~= "auto" then
                        v15 = true

                        if u4109 ~= "reveal" then
                            v15 = false

                            if u4109 == "wait" then
                                v15 = u2149 == nil
                            end
                        end
                    end
                end

                if not v15 then
                    v15 = u4154
                end
            end
        end

        Frame_7.Visible = not v15
        v13 = odds()
        local v19 = nil
        v1 = nil

        for m, i5 in u3886, v19, v1 do
            v12 = 0
            v2 = nil
            v3 = nil

            for i6, i7 in i5.tiles, v2, v3 do
                v10 = v13[i7.id]
                v12 = v12 + v10
                v7 = u4094
                v5 = v7 and v7.slots[v7.on]
                v6 = (if not v5 then nil else if v5.id == "" then nil else v5.id) == i7.id
                i7.mark.Visible = v10 <= 0
                v4 = if not v6 then "YOURS" else "ON"
                i7.mark.Text = v4
                i7.mark.BackgroundColor3 = if not v6 then INK else i5.color
                v4 = if not v6 then WHITE else INK
                i7.mark.TextColor3 = v4
                hit = i7.hit
                open = i5.open and u4109 == "idle"
                hit.Selectable = open
            end

            i5.top.Selectable = u4109 == "idle"
            i5.chance.Text = if not (v12 > 0) then
                "all yours"
            else
                string.gsub(string.gsub(string.format("%.3f", v12), "0+$", ""), "%.$", "")
                    .. "%"
        end

        focus()
        paintSlots(v15 or u4091 and u4109 == "packs")

        v19 = nil
        v1 = nil

        for i8, i9 in u1979.l, v19, v1 do
            v15 = SpinTraits.SPINS[i8]
            n = v15.n
            robux_3 = u2136[v15.id] or v15.robux
            i9.Text = n .. " SPINS\n" .. "R$ " .. tostring(robux_3)
        end

        u2300(not u4103 and not u4106, v9)
        outfit()
        aim(u4103)
    end

    local function v59(a1) -- Line: 1136; upvalues: u2155 (ref), u2156 (ref), u2138 (ref); types: a1: string
        local v1 = os.clock()
        u2155 = a1
        u2156 = v1

        u2138()
        task.delay(5.1, u2138)
    end

    local function v60(a1, a2)
        -- Line: 1141
        -- upvalues: u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
        -- types: a1: string, a2: string?
        u4109 = a1
        u2138()

        local v1 = a2 and u1862[a2]

        if v1 then
            local b = v1.b

            if b and u4097 and UIStyle.GamepadUI.isPad() then
                task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                    if u4097 and b.Visible then
                        GuiService.SelectedObject = b
                    end
                end)
            end
        end
    end

    local u2347 = nil
    local u2348 = 0
    local u2349 = WHITE

    local function draw(a1, a2, a3)
        -- Line: 1155
        -- upvalues: u1729 (val), flat (val), u4088 (ref), u2348 (ref), u1625 (val)
        -- types: a1: table, a2: number, a3: number
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
        local v12 = math.floor(a2) - 4
        local v13 = v12 + 8

        for i = v12, v13 do
            v9 = u1729[i % 9 + 1]
            v10 = a1[i]
            v9.f.Visible = v10 ~= nil

            if v10 then
                if v9.at ~= i then
                    v9.at = i
                    flat(v9.f, v10)
                end

                v11 = i - v1
                v2 = math.abs(v11)
                v3 = math.min(v2, 1)
                v4 = math.max(v2 - 1, 0)
                v6 = u4088 * (1 - v3 * 0.32 - v4 * 0.1)
                v5 = v6 * (if not (v2 < 0.5) then 1 else u2348 * 0.05 + 1)
                v6 = u4088 * (v3 * 0.93 + v4 * 0.62) * math.sign(v11)
                v7 = math.max(0.1, 1 - (v8 * 0.22 + 0.34) * v3 - v4 * 0.16)
                v9.f.Position = UDim2.new(0.5, v6, 0.5, u4088 * 0.05 * v3)
                v9.f.Size = UDim2.fromOffset(v5, v5)
                v9.f.Rotation = v3 * 4 * math.sign(v11) + v4 * 2 * math.sign(v11)
                v9.f.ImageColor3 = Color3.new(v7, v7, v7)
                v9.f.ZIndex = 7 - math.min(4, (math.floor(v2 + 0.5)))
                v7 = math.clamp((v2 - 2.6) / 1.2, 0, 1)

                if v7 ~= v9.t then
                    v9.t = v7
                    v9.f.ImageTransparency = v7
                end
            end
        end

        v12 = u4088 + 16 + u2348 * u4088 * 0.1
        u1625.box.Size = UDim2.fromOffset(v12, v12)
    end

    local function mark(a1) -- Line: 1187; upvalues: u2349 (ref), u1625 (val), WHITE (val); types: a1: UDim2
        u2349 = a1
        u1625.line.ImageColor3 = a1:Lerp(WHITE, 0.35)
        u1625.glow.ImageColor3 = a1
        local v1 = u1625.tips[1]
        local v2 = u1625.tips[2]
        v1.ImageColor3 = a1
        v2.ImageColor3 = a1
    end

    local function still()
        -- Line: 1193
        -- upvalues: SpinReel (val), odds (val), u4112 (val), u1729 (val), u2348 (ref), WHITE (val), u2349 (ref)
        -- upvalues: u1625 (val), draw (val)
        local v1, v2 = SpinReel.cards("Boxer", odds(), false, false, true, u4112)

        for i, j in u1729 do
            j.at = -1
        end

        u2348 = 0
        u2349 = WHITE
        u1625.line.ImageColor3 = WHITE:Lerp(WHITE, 0.35)
        u1625.glow.ImageColor3 = WHITE
        local v3 = u1625.tips[1]
        local v4 = u1625.tips[2]
        v3.ImageColor3 = WHITE
        v4.ImageColor3 = WHITE

        draw(v1, v2, 0)
    end

    local function settle() -- Line: 1202; upvalues: u4148 (ref), u4142 (ref), WHITE (val)
        u4148 = nil

        if u4142 then
            u4142.tint(WHITE, 0)
            u4142.rest()
        end
    end

    function u946(a1)
        -- Line: 1209
        -- upvalues: u4142 (ref), u4109 (ref), u4148 (ref), u4151 (ref), u4154 (ref), u2138 (ref), u3824 (val)
        -- upvalues: u4103 (ref), TweenService (val)
        -- types: a1: string
        local v1 = u4142

        if u4109 == "idle" and v1 then
            local v2 = (os.clock()) + 4
            u4148 = a1
            u4151 = v2

            v1.wear(a1)
            v1.show(a1)
            v1.punch(0.008)

            u4154 = v1.playing() ~= nil
            u2138()

            local v3 = if not u4103 then 1.08 else 1
            u3824.scale.Scale = v3
            local scale_2 = u3824.scale
            local Back = Enum.EasingStyle.Back
            local new = TweenInfo.new

            TweenService:Create(
                scale_2,
                new(0.25, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                {Scale = 1}
            ):Play()
        end
    end

    local function pop() -- Line: 1223; upvalues: u3824 (val), u4103 (ref), TweenService (val)
        local v1 = if not u4103 then 1.3 else 1
        u3824.scale.Scale = v1
        local scale_2 = u3824.scale
        local Back = Enum.EasingStyle.Back
        local new = TweenInfo.new

        TweenService:Create(
            scale_2,
            new(0.4, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {Scale = 1}
        ):Play()
    end

    local function start(a1, a2)
        -- Line: 1228
        -- upvalues: u4115 (ref), SpinTraits (val), SpinReel (val), u4112 (val), odds (val), u1729 (val), u4103 (ref)
        -- upvalues: u2347 (ref), REEL (val), u4157 (ref), fxOff (val), u1625 (val), flat (val), u1998 (val)
        -- upvalues: ContentProvider (val), u4142 (ref), WHITE (val), u4130 (ref), sound (val)
        -- types: a1: string, a2: boolean
        local v1 = u4115

        if not v1 or SpinTraits.HYPE.again < os.clock() - v1.seen then
            u4115 = (SpinReel.start(u4112, os.clock()))
        end

        local v2, v3 = SpinReel.next(v1, u4112, os.clock())
        local v4, v5, v6 = SpinReel.cards(a1, odds(), v2, v3, a2, u4112)

        for i, j in u1729 do
            j.at = -1
            j.t = -1
        end

        v3 = if not a2 then if not u4103 then 5 else v5 - 14 else 4
        local v7 = {t = 0, passed = false, ids = v4, stop = v5}
        v7.big = if not v6 then nil else if not (v3 + 1 < v6) then nil else v6
        v7.from = math.min(v3, v5 - 4)
        local auto = if not a2 then REEL.roll else REEL.auto
        v7.len = auto
        v7.won = a1
        v7.short = a2
        v7.last = v3
        u2347 = v7
        u4157 = nil

        fxOff()

        local box = u1625.box
        local glow = u1625.glow
        local band = u1625.band
        box.Visible = true
        glow.Visible = true
        band.Visible = true

        flat(u1998.still, a1)
        u1998.art.set(a1)

        task.spawn(function() -- Line: 1246; upvalues: ContentProvider (upval), u1998 (upval)
            pcall(ContentProvider.PreloadAsync, ContentProvider, (u1998.art.root:GetChildren()))
        end)

        if not a2 then
            if u4142 then
                u4142.tint(WHITE, 0)
                u4142.shot(-9, 0.95, 0.8)
            end

            if not u4130 then
                u4130 = sound(
                    {
                        id = 9119462099,
                        volume = 1.1,
                        loop = true,
                        speed = 0.6,
                        region = {2, 17},
                    },
                    0.01,
                    1
                )
                u4130:Play()
            end
        end
    end

    local function choice(a1)
        -- Line: 1262
        -- upvalues: u2149 (ref), u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
        -- types: a1: string
        u2149 = a1
        u4109 = "choice"

        u2138()

        local KEEP = u1862.KEEP

        if KEEP then
            local b = KEEP.b

            if b and u4097 and UIStyle.GamepadUI.isPad() then
                task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                    if u4097 and b.Visible then
                        GuiService.SelectedObject = b
                    end
                end)
            end
        end
    end

    local function v61(a1, a2)
        -- Line: 1270
        -- upvalues: u1998 (val), piece (val), WHITE (val)
        -- types: a1: string, a2: number
        local v1 = u1998.bits[a1][a2]

        if not v1 then
            local fx = u1998.fx
            local v2 = if a1 ~= "shard" then 6 else 7
            v1 = piece(fx, if a1 ~= "shard" then a1 else "shard" .. (a2 - 1) % 4 + 1, v2, WHITE, 1)
            v1.AnchorPoint = Vector2.new(0.5, 0.5)
            u1998.bits[a1][a2] = v1
        end

        return v1
    end

    local function v62(a1, a2)
        -- Line: 1279
        -- upvalues: u4103 (ref), Frame_3 (val), TweenService (val)
        -- types: a1: UDim2, a2: number
        if u4103 then
            return
        end

        Frame_3.BackgroundColor3 = a1
        Frame_3.BackgroundTransparency = a2

        TweenService:Create(
            Frame_3,
            TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {BackgroundTransparency = 1}
        ):Play()
    end

    local u2391 = {}

    for i18, i19 in SpinTraits.TIERS do
        u2391[i19] = i18
    end

    local function ring(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 1291
        -- upvalues: u1998 (val), TweenService (val)
        -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: UDim2, a7: number, a8: number
        local u10 = u1998.rings[a1]
        u10.Visible = true
        u10.ImageColor3 = a6
        local v1 = UDim2.fromOffset(a2, a3)
        local v2 = UDim2.fromOffset(a4, a4)
        local v3 = if not (a8 > 0) then 0 else 1
        u10.Position = v1
        u10.Size = v2
        u10.ImageTransparency = v3

        task.delay(
            a8,
            function() -- Line: 1296; upvalues: u10 (val), a7 (val), a5 (val), TweenService (upval)
                u10.ImageTransparency = 0
                local v1 = {Size = UDim2.fromOffset(a5, a5)}
                local Quint = Enum.EasingStyle.Quint
                local v2 = TweenService
                local new = TweenInfo.new

                v2:Create(u10, new(a7, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v1):Play()

                local Quad_2 = Enum.EasingStyle.Quad
                local In = Enum.EasingDirection.In
                local v3 = TweenService
                local new_2 = TweenInfo.new

                v3:Create(
                    u10,
                    new_2(a7, Quad_2 or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out, 0, false, 0),
                    {ImageTransparency = 1}
                ):Play()
            end
        )
    end

    local function v63(a1, a2)
        -- Line: 1302
        -- upvalues: u3581 (val), ScreenGui (val), UIScale (val)
        -- types: a1: number, a2: number
        local v1 = u3581.AbsolutePosition - ScreenGui.AbsolutePosition
        local Scale = UIScale.Scale

        return UDim2.fromOffset(v1.X + a1 * Scale, v1.Y + a2 * Scale)
    end

    local function boom(a1, a2, a3, a4)
        -- Line: 1307
        -- upvalues: u4142 (ref), u4103 (ref), ScreenGui (val), u4180 (val), u3581 (val), UIScale (val)
        -- upvalues: TweenService (val), ring (val), u4088 (ref), WHITE (val), u4106 (ref), u1998 (val), piece (val)
        -- upvalues: u4112 (val)
        -- types: a1: number, a2: number, a3: UDim2, a4: number
        local In, Quad_2, Quint, fromOffset_3, new, new_2, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = u4142

        if v9 and v9.burst then
            v9.burst(a3, a4)
        end

        if u4103 then
            return
        end

        local AbsoluteSize = ScreenGui.AbsoluteSize
        local v10 = (math.max(AbsoluteSize.X, AbsoluteSize.Y)) * (a4 * 0.22 + 0.7)
        u4180.ImageColor3 = a3
        local v11 = u3581.AbsolutePosition - ScreenGui.AbsolutePosition
        local Scale = UIScale.Scale
        local v12 = UDim2.fromOffset(v11.X + a1 * Scale, v11.Y + a2 * Scale)
        v11 = UDim2.fromOffset(v10, v10)
        u4180.Position = v12
        u4180.Size = v11
        u4180.ImageTransparency = math.max(0.62 - a4 * 0.09, 0.2)
        local v13 = a4 * 0.14 + 0.5

        TweenService:Create(
            u4180,
            TweenInfo.new(v13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            {ImageTransparency = 1}
        ):Play()

        ring(1, a1, a2, u4088 * 0.7, u4088 * (a4 * 0.35 + 1.9), a3:Lerp(WHITE, 0.3), a4 * 0.05 + 0.5, 0)

        if a4 >= 3 then
            ring(2, a1, a2, u4088 * 0.5, u4088 * (a4 * 0.45 + 2.6), a3, a4 * 0.06 + 0.6, 0.09)
        end

        local v14 = {6, 8, 12, 16, 22, 28}
        v9 = v14[a4]

        for i = 1, if not u4106 then v9 else v9 // 2 do
            v11 = u1998.bits.star[i]

            if not v11 then
                v11 = piece(u1998.fx, "star", 6, WHITE, 1)
                v11.AnchorPoint = Vector2.new(0.5, 0.5)
                u1998.bits.star[i] = v11
            end

            v2 = (i + u4112:NextNumber(-0.3, 0.3)) / v9 * 3.141592653589793
            v1 = v2 * (if not u4106 then 2 else 4)
            v2 = u4088 * (v15 * 0.2 + 0.75) * u4112:NextNumber(0.65, 1.15)
            v3 = (u4112:NextNumber(0.11, 0.2)) * u4088
            v4 = (u4112:NextNumber(0.45, 0.65)) + v15 * 0.07
            v11.Visible = true
            v11.ImageColor3 = if i % 3 ~= 0 then v16 else WHITE
            v11.ImageTransparency = 0
            v11.Rotation = 0
            fromOffset_3 = UDim2.fromOffset
            v7 = math.cos(v1)
            v6 = v17 + v7 * u4088 * 0.45
            v8 = math.sin(v1)
            v5 = fromOffset_3(v6, v18 + v8 * u4088 * 0.45)
            v6 = UDim2.fromOffset(v3, v3)
            v11.Position = v5
            v11.Size = v6
            v5 = {
                Position = UDim2.fromOffset(v17 + math.cos(v1) * v2, v18 + math.sin(v1) * v2 + u4088 * 0.12),
            }
            Quint = Enum.EasingStyle.Quint
            new = TweenInfo.new

            TweenService:Create(v11, new(v4, Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v5):Play()

            v5 = {Rotation = 90, Size = UDim2.fromOffset(0, 0)}
            Quad_2 = Enum.EasingStyle.Quad
            In = Enum.EasingDirection.In
            new_2 = TweenInfo.new

            TweenService:Create(v11, new_2(v4, Quad_2 or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out, 0, false, 0), v5):Play()
        end
    end

    local function v64(a1) -- Line: 1340; upvalues: u4088 (ref); types: a1: number
        return UDim2.fromOffset(u4088 * a1, u4088 * a1)
    end

    local function u2419(a1)
        -- Line: 1344
        -- upvalues: u4094 (ref), byId (val), u2391 (val), SpinTraits (val), WHITE (val), u4130 (ref), u2349 (ref)
        -- upvalues: u1625 (val), u2348 (ref), u4118 (ref), Frame_8 (val), u4109 (ref), u2157 (ref), u2154 (ref)
        -- upvalues: play (val), Sfx (val), u4103 (ref), ring (val), u4088 (ref), u4157 (ref), u2138 (ref), words (val)
        -- upvalues: u1729 (val), TweenService (val), Frame_4 (val), u4160 (ref), place (val), aim (val), u471 (ref)
        -- upvalues: u4177 (val), u1998 (val), u4106 (ref), piece (val), u4112 (val), Frame_3 (val), boom (val)
        -- upvalues: u4142 (ref), u2147 (val), u3738 (ref), headline (val), u3824 (val), TraitStage (val), u2149 (ref)
        -- upvalues: u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
        -- types: a1: string
        local Back, Back_2, Back_3, In, In_2, KEEP, Linear, Out, Out_2, Quad, Quad_2, Quad_3, Quad_4, Quad_5, Quad_6,
            Quad_7, Quad_8, Quad_9, Quint, b, band, bass, box, color, cracks, cracks_2, cracks_3, cracks_4,
            fromOffset_4, fromScale, glow, glow_2, glow_3, hero, hero_2, hero_3, hero_4, hero_5, hero_6, hold, jump,
            new, new_2, new_3, new_4, new_5, new_6, new_7, rays, rays_2, rays_3, rays_4, rays_5, rays_6, rays_7,
            scale, scale_2, shot, thump_2, tint_2, u1653, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
            v15, v16, v17, v18, v19, v20, v21, v22, v23
        local dispatch = 0

        while true do
            if dispatch < 130 then
                if dispatch < 65 then
                    if dispatch < 24 then
                        if dispatch < 12 then
                            if dispatch < 6 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        v2 = u4094
                                        v13 = byId[a1]
                                        v17 = u2391[v13.tier]
                                        v19 = a1
                                        dispatch = if not v19 then 2 else 1
                                    elseif dispatch < 2 then
                                        v19 = byId[a1]
                                        dispatch = 2
                                    else
                                        dispatch = if not v19 then 4 else 3
                                    end
                                elseif dispatch < 4 then
                                    v18 = SpinTraits.TIER_COLOR[v19.tier]
                                    dispatch = 5
                                elseif dispatch < 5 then
                                    v18 = WHITE
                                    dispatch = 5
                                else
                                    dispatch = if not u4130 then 7 else 6
                                end
                            elseif dispatch < 9 then
                                if dispatch < 7 then
                                    u4130:Destroy()

                                    u4130 = nil
                                    dispatch = 7
                                elseif dispatch < 8 then
                                    u2349 = v18
                                    u1625.line.ImageColor3 = v18:Lerp(WHITE, 0.35)
                                    u1625.glow.ImageColor3 = v18
                                    v19 = u1625.tips[1]
                                    v20 = u1625.tips[2]
                                    v19.ImageColor3 = v18
                                    v20.ImageColor3 = v18
                                    u2348 = 1
                                    u1653 = u4118
                                    v20 = Frame_8.Position.X.Offset
                                        + Frame_8.Size.X.Offset / 2
                                    v21 = Frame_8.Position.Y.Offset
                                        + Frame_8.Size.Y.Offset / 2
                                    dispatch = if u4109 ~= "auto" then 16 else 8
                                else
                                    dispatch = if not u2157 then 16 else 9
                                end
                            else
                                dispatch = if dispatch < 10 then
                                    if not (u2391[v13.tier] < u2391[u2154]) then 16 else 10
                                else
                                    if dispatch < 11 then
                                        if not v2 then 16 else 11
                                    else
                                        if 0 < v2.spins then 13 else 12
                            end
                        elseif dispatch < 18 then
                            if dispatch < 15 then
                                if dispatch < 13 then
                                    dispatch = if not v2.inf then 16 else 13
                                elseif dispatch < 14 then
                                    play(Sfx.Boom.thump, 0.35)

                                    dispatch = if u4103 then 15 else 14
                                else
                                    ring(1, v20, v21, u4088 * 0.7, u4088 * 1.7, v18, 0.4, 0)

                                    dispatch = 15
                                end
                            elseif dispatch < 16 then
                                return
                            elseif dispatch < 17 then
                                function hold(a1)
                                    -- Line: 1364
                                    -- upvalues: u4118 (upval), u1653 (val)
                                    -- types: a1: number
                                    task.wait(a1)
                                    return u4118 == u1653
                                end

                                dispatch = if v17 == 6 then 18 else 17
                            else
                                v22 = false
                                dispatch = 19
                            end
                        elseif dispatch < 21 then
                            if dispatch < 19 then
                                v22 = true
                                dispatch = 19
                            elseif dispatch < 20 then
                                dispatch = if v17 == 5 then 21 else 20
                            else
                                v23 = false
                                dispatch = 22
                            end
                        elseif dispatch < 22 then
                            v23 = true
                            dispatch = 22
                        elseif dispatch < 23 then
                            dispatch = if v17 >= 4 then 24 else 23
                        else
                            v3 = false
                            dispatch = 25
                        end
                    elseif dispatch < 38 then
                        if dispatch < 30 then
                            if dispatch < 27 then
                                if dispatch < 25 then
                                    v3 = true
                                    dispatch = 25
                                elseif dispatch < 26 then
                                    u4157 = a1
                                    u4109 = "reveal"

                                    u2138()
                                    words("", nil, "", "", WHITE)

                                    dispatch = if not v3 then 27 else 26
                                else
                                    v5 = 0.22
                                    dispatch = 28
                                end
                            elseif dispatch < 28 then
                                v5 = 0.06
                                dispatch = 28
                            elseif dispatch < 29 then
                                task.wait(v5)

                                dispatch = if u4118 == u1653 then 30 else 29
                            else
                                v4 = false
                                dispatch = 31
                            end
                        elseif dispatch < 33 then
                            if dispatch < 31 then
                                v4 = true
                                dispatch = 31
                            else
                                if not (dispatch < 32) then
                                    return
                                end

                                dispatch = if v4 then 33 else 32
                            end
                        elseif dispatch < 36 then
                            box = u1625.box
                            glow = u1625.glow
                            band = u1625.band
                            box.Visible = false
                            glow.Visible = false
                            band.Visible = false
                            v4 = u1729
                            v5 = nil
                            v6 = nil
                            local dispatchExit = nil

                            for i8, i9 in v4, v5, v6 do
                                local dispatch2 = 34

                                while true do
                                    i9.t = -1
                                    TweenService:Create(
                                        i9.f,
                                        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                        {ImageTransparency = 1}
                                    ):Play()
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 36
                        elseif dispatch < 37 then
                            v4 = v20
                            dispatch = if not v3 then 38 else 37
                        else
                            Frame_4.Visible = false
                            u4160 = true

                            place()
                            words("", nil, "", "", WHITE)
                            aim(u4103)

                            v20 = u471 / 2
                            dispatch = 38
                        end
                    elseif dispatch < 44 then
                        if dispatch < 41 then
                            if dispatch < 39 then
                                dispatch = if not v22 then 83 else 39
                            elseif dispatch < 40 then
                                v5 = u4177
                                dispatch = if not u4103 then 41 else 40
                            else
                                v6 = 0.4
                                dispatch = 42
                            end
                        elseif dispatch < 42 then
                            v6 = 0
                            dispatch = 42
                        elseif dispatch < 43 then
                            v5.BackgroundTransparency = v6
                            task.wait(0.32)

                            dispatch = if u4118 == u1653 then 44 else 43
                        else
                            v5 = false
                            dispatch = 45
                        end
                    elseif dispatch < 47 then
                        if dispatch < 45 then
                            v5 = true
                            dispatch = 45
                        else
                            if not (dispatch < 46) then
                                return
                            end

                            dispatch = if v5 then 47 else 46
                        end
                    elseif dispatch < 63 then
                        if not (dispatch < 61) then
                            return
                        end

                        u1998.cracks.Visible = true
                        cracks = u1998.cracks
                        cracks_2 = u1998.cracks
                        v7 = UDim2.fromOffset(v20, v21 - u4088 * 0.35)
                        v8 = v18:Lerp(WHITE, 0.25)
                        cracks.Position = v7
                        cracks_2.ImageColor3 = v8
                        local dispatchExit2 = nil

                        for i10 = 1, 3 do
                            local dispatch3 = 48

                            while true do
                                if dispatch3 < 54 then
                                    if dispatch3 < 51 then
                                        if dispatch3 < 49 then
                                            v11 = {1.1, 2, 3.4}
                                            v8 = u4088 * v11[i10]
                                            u1998.cracks.Size = UDim2.fromOffset(v8, v8)
                                            cracks_3 = u1998.cracks
                                            dispatch3 = if not u4103 then 50 else 49
                                        else
                                            v10 = if dispatch3 < 50 then 0.5 else 0
                                            dispatch3 = 51
                                        end
                                    elseif dispatch3 < 52 then
                                        cracks_3.ImageTransparency = v10
                                        cracks_4 = u1998.cracks
                                        v10 = {}
                                        dispatch3 = if i10 ~= 3 then 53 else 52
                                    else
                                        v11 = if dispatch3 < 53 then 0.1 else 0.35
                                        dispatch3 = 54
                                    end
                                elseif dispatch3 < 57 then
                                    if dispatch3 < 55 then
                                        v10.ImageTransparency = v11
                                        TweenService:Create(cracks_4, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v10):Play()
                                        play(Sfx.Boom.thump, i10 * 0.2 + 0.4, i10 * 0.12 + 0.8)

                                        dispatch3 = if i10 ~= 3 then 56 else 55
                                    else
                                        v10 = if dispatch3 < 56 then 0.12 else 0.2
                                        dispatch3 = 57
                                    end
                                elseif not (dispatch3 < 59) then
                                    if not (dispatch3 < 60) then
                                        if not v9 then
                                            return
                                        end

                                        break
                                    end

                                    v9 = true
                                    dispatch3 = 60
                                elseif dispatch3 < 58 then
                                    task.wait(v10)

                                    dispatch3 = if u4118 == u1653 then 59 else 58
                                else
                                    v9 = false
                                    dispatch3 = 60
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        if not dispatchExit2 then end

                        dispatch = 63
                    elseif dispatch < 64 then
                        u1998.cracks.Visible = false
                        dispatch = if u4103 then 83 else 64
                    else
                        dispatch = if not u4106 then 66 else 65
                    end
                elseif dispatch < 105 then
                    if dispatch < 92 then
                        if dispatch < 86 then
                            if dispatch < 83 then
                                if dispatch < 66 then
                                    v5 = 6
                                    dispatch = 67
                                elseif dispatch < 67 then
                                    v5 = 12
                                    dispatch = 67
                                else
                                    local dispatchExit3 = nil

                                    for i11 = 1, v5 do
                                        local dispatch4 = 68

                                        while true do
                                            if dispatch4 < 75 then
                                                if dispatch4 < 71 then
                                                    if dispatch4 < 69 then
                                                        v8 = u1998.bits.shard[i11]
                                                        dispatch4 = if v8 then 70 else 69
                                                    elseif dispatch4 < 70 then
                                                        v8 = piece(u1998.fx, "shard" .. (i11 - 1) % 4 + 1, 7, WHITE, 1)
                                                        v8.AnchorPoint = Vector2.new(0.5, 0.5)
                                                        u1998.bits.shard[i11] = v8
                                                        dispatch4 = 70
                                                    else
                                                        dispatch4 = if not u4106 then 72 else 71
                                                    end
                                                elseif dispatch4 < 73 then
                                                    v14 = if dispatch4 < 72 then 6 else 12
                                                    dispatch4 = 73
                                                elseif dispatch4 < 74 then
                                                    v9 = i11 / v14 * 3.141592653589793 * 2
                                                        + u4112:NextNumber(-0.2, 0.2)
                                                    v10 = u4088 * u4112:NextNumber(2.4, 3.8)
                                                    v11 = u4088 * u4112:NextNumber(0.35, 0.8)
                                                    v8.Visible = true
                                                    dispatch4 = if i11 % 3 ~= 0 then 75 else 74
                                                else
                                                    v12 = v18
                                                    dispatch4 = 76
                                                end
                                            elseif dispatch4 < 78 then
                                                if dispatch4 < 76 then
                                                    v12 = Color3.fromRGB(22, 20, 24)
                                                    dispatch4 = 76
                                                elseif dispatch4 < 77 then
                                                    v8.ImageColor3 = v12
                                                    v8.ImageTransparency = 0
                                                    v8.Rotation = u4112:NextNumber(0, 360)
                                                    v12 = UDim2.fromOffset(v20 + (math.cos(v9)) * u4088 * 0.4, v21 - u4088 * 0.35 + (math.sin(v9)) * u4088 * 0.4)
                                                    v14 = UDim2.fromOffset(v11, v11)
                                                    v8.Position = v12
                                                    v8.Size = v14
                                                    v12 = {Position = UDim2.fromOffset(v20 + math.cos(v9) * v10, v21 + math.sin(v9) * v10), Rotation = v8.Rotation + u4112:NextNumber(-160, 160), Size = UDim2.fromOffset(v11 * 1.5, v11 * 1.5)}
                                                    Quint = Enum.EasingStyle.Quint
                                                    v15 = TweenService
                                                    new = TweenInfo.new
                                                    Quad = Quint
                                                    dispatch4 = if Quad then 78 else 77
                                                else
                                                    Quad = Enum.EasingStyle.Quad
                                                    dispatch4 = 78
                                                end
                                            elseif not (dispatch4 < 80) then
                                                if not (dispatch4 < 81) then
                                                    Out = Enum.EasingDirection.Out
                                                    break
                                                end

                                                Out = In

                                                if Out then
                                                    break
                                                else
                                                    dispatch4 = 81
                                                end
                                            elseif dispatch4 < 79 then
                                                v15:Create(v8, new(0.75, Quad, Enum.EasingDirection.Out, 0, false, 0), v12):Play()

                                                v12 = {ImageTransparency = 1}
                                                Quad_2 = Enum.EasingStyle.Quad
                                                In = Enum.EasingDirection.In
                                                v16 = TweenService
                                                new_2 = TweenInfo.new
                                                Quad_3 = Quad_2
                                                dispatch4 = if Quad_3 then 80 else 79
                                            else
                                                Quad_3 = Enum.EasingStyle.Quad
                                                dispatch4 = 80
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end

                                        v16:Create(v8, new_2(0.75, Quad_3, Out, 0, false, 0), v12):Play()
                                    end

                                    if not dispatchExit3 then end

                                    dispatch = 83
                                end
                            elseif dispatch < 84 then
                                v7 = u4088
                                dispatch = if not v3 then 85 else 84
                            else
                                v8 = if dispatch < 85 then 0.35 else 0.12
                                dispatch = 86
                            end
                        elseif dispatch < 89 then
                            if dispatch < 87 then
                                v5 = v21 - v7 * v8
                                v6 = 1 + 0.07 * v17
                                hero = u1998.hero
                                hero_2 = u1998.hero
                                hero.Visible = true
                                hero_2.Rotation = 0
                                hero_3 = u1998.hero
                                hero_4 = u1998.hero
                                fromOffset_4 = UDim2.fromOffset
                                dispatch = if not v22 then 88 else 87
                            else
                                v10 = if dispatch < 88 then v20 else v4
                                dispatch = 89
                            end
                        elseif dispatch < 90 then
                            dispatch = if not v22 then 91 else 90
                        else
                            v11 = if dispatch < 91 then v5 else v21
                            dispatch = 92
                        end
                    elseif dispatch < 98 then
                        if dispatch < 95 then
                            if dispatch < 93 then
                                v9 = fromOffset_4(v10, v11)
                                dispatch = if not u4103 then 94 else 93
                            elseif dispatch < 94 then
                                v11 = v6
                                dispatch = 97
                            else
                                dispatch = if not v22 then 96 else 95
                            end
                        elseif dispatch < 96 then
                            v11 = 1.9
                            dispatch = 97
                        elseif dispatch < 97 then
                            v11 = 1
                            dispatch = 97
                        else
                            v12 = UDim2.fromOffset(u4088 * v11, u4088 * v11)
                            hero_3.Position = v9
                            hero_4.Size = v12
                            glow_2 = u1998.glow
                            glow_3 = u1998.glow
                            v9 = 0.35 - 0.04 * v17
                            glow_2.ImageColor3 = v18
                            glow_3.ImageTransparency = v9
                            rays = u1998.rays
                            dispatch = if v17 >= 4 then 99 else 98
                        end
                    elseif dispatch < 101 then
                        if dispatch < 99 then
                            v8 = false
                            dispatch = 100
                        elseif dispatch < 100 then
                            v8 = true
                            dispatch = 100
                        else
                            rays.Visible = v8
                            dispatch = if not (v17 >= 4) then 126 else 101
                        end
                    elseif dispatch < 103 then
                        if dispatch < 102 then
                            rays_2 = u1998.rays
                            dispatch = if not v23 then 103 else 102
                        else
                            v8 = SpinTraits.TIER_COLOR.Legendary:Lerp(WHITE, 0.2)
                            dispatch = 104
                        end
                    elseif dispatch < 104 then
                        v8 = v18
                        dispatch = 104
                    else
                        rays_2.ImageColor3 = v8
                        rays_3 = u1998.rays
                        dispatch = if not v22 then 106 else 105
                    end
                elseif dispatch < 117 then
                    if dispatch < 111 then
                        if dispatch < 108 then
                            if dispatch < 106 then
                                v8 = 0.05
                                dispatch = 109
                            elseif dispatch < 107 then
                                dispatch = if not v23 then 108 else 107
                            else
                                v8 = 0.12
                                dispatch = 109
                            end
                        elseif dispatch < 109 then
                            v8 = 0.5
                            dispatch = 109
                        elseif dispatch < 110 then
                            rays_3.ImageTransparency = v8
                            dispatch = if not v22 then 111 else 110
                        else
                            v4 = 5
                            dispatch = 114
                        end
                    elseif dispatch < 114 then
                        if dispatch < 112 then
                            dispatch = if not v23 then 113 else 112
                        else
                            v4 = if dispatch < 113 then 4 else 2.8
                            dispatch = 114
                        end
                    elseif dispatch < 115 then
                        rays_4 = u1998.rays
                        rays_5 = u1998.rays
                        fromScale = UDim2.fromScale
                        dispatch = if not u4103 then 116 else 115
                    else
                        v10 = if dispatch < 116 then v4 else 0.8
                        dispatch = 117
                    end
                elseif dispatch < 123 then
                    if dispatch < 120 then
                        if dispatch < 118 then
                            dispatch = if not u4103 then 119 else 118
                        else
                            v11 = if dispatch < 119 then v4 else 0.8
                            dispatch = 120
                        end
                    elseif dispatch < 121 then
                        rays_4.Size = (fromScale(v10, v11))
                        rays_5.Rotation = 0
                        dispatch = if u4103 then 126 else 121
                    elseif dispatch < 122 then
                        rays_6 = u1998.rays
                        v8 = {Size = UDim2.fromScale(v4, v4)}
                        Back = Enum.EasingStyle.Back
                        v10 = TweenService
                        new_3 = TweenInfo.new
                        Quad_4 = Back
                        dispatch = if Quad_4 then 123 else 122
                    else
                        Quad_4 = Enum.EasingStyle.Quad
                        dispatch = 123
                    end
                elseif dispatch < 126 then
                    if dispatch < 124 then
                        v10:Create(rays_6, new_3(0.5, Quad_4, Enum.EasingDirection.Out, 0, false, 0), v8):Play()

                        rays_7 = u1998.rays
                        v8 = {Rotation = 50}
                        Linear = Enum.EasingStyle.Linear
                        v10 = TweenService
                        new_4 = TweenInfo.new
                        Quad_5 = Linear
                        dispatch = if Quad_5 then 125 else 124
                    elseif dispatch < 125 then
                        Quad_5 = Enum.EasingStyle.Quad
                        dispatch = 125
                    else
                        v10:Create(rays_7, new_4(3, Quad_5, Enum.EasingDirection.Out, 0, false, 0), v8):Play()

                        dispatch = 126
                    end
                elseif dispatch < 128 then
                    if dispatch < 127 then
                        hero_5 = u1998.hero
                        v8 = {Position = UDim2.fromOffset(v20, v5)}
                        v8.Size = UDim2.fromOffset(u4088 * v6, u4088 * v6)
                        Back_2 = Enum.EasingStyle.Back
                        v10 = TweenService
                        new_5 = TweenInfo.new
                        Quad_6 = Back_2
                        dispatch = if Quad_6 then 128 else 127
                    else
                        Quad_6 = Enum.EasingStyle.Quad
                        dispatch = 128
                    end
                elseif dispatch < 129 then
                    v10:Create(hero_5, new_5(0.32, Quad_6, Enum.EasingDirection.Out, 0, false, 0), v8):Play()

                    v7 = u4177
                    v8 = {}
                    dispatch = if not v3 then 131 else 129
                else
                    dispatch = if u4103 then 131 else 130
                end
            elseif dispatch < 179 then
                if dispatch < 154 then
                    if dispatch < 142 then
                        if dispatch < 136 then
                            if dispatch < 133 then
                                if dispatch < 131 then
                                    v9 = 0.55
                                    dispatch = 132
                                elseif dispatch < 132 then
                                    v9 = 1
                                    dispatch = 132
                                else
                                    v8.BackgroundTransparency = v9
                                    TweenService:Create(v7, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v8):Play()

                                    dispatch = if v22 then 134 else 133
                                end
                            elseif dispatch < 134 then
                                dispatch = if not v23 then 140 else 134
                            elseif dispatch < 135 then
                                dispatch = if not v22 then 136 else 135
                            else
                                v7 = 0.4
                                dispatch = 137
                            end
                        elseif dispatch < 139 then
                            if dispatch < 137 then
                                v7 = 0.45
                                dispatch = 137
                            else
                                dispatch = if dispatch < 138 then if not u4103 then 139 else 138 else 140
                            end
                        elseif dispatch < 140 then
                            Frame_3.BackgroundColor3 = v18
                            Frame_3.BackgroundTransparency = v7

                            TweenService:Create(
                                Frame_3,
                                TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                                {BackgroundTransparency = 1}
                            ):Play()

                            dispatch = 140
                        elseif dispatch < 141 then
                            boom(v20, v5, v18, v17)

                            dispatch = if not u4142 then 143 else 141
                        else
                            v10 = {0.4, 0.45, 0.5, 0.65, 0.85, 1}
                            u4142.tint(v18, v10[v17])

                            v9 = {0.01, 0.012, 0.016, 0.025, 0.035, 0.05}
                            u4142.punch(v9[v17])

                            dispatch = if v3 then 143 else 142
                        end
                    elseif dispatch < 148 then
                        if dispatch < 145 then
                            if dispatch < 143 then
                                u4142.shot(0, 1, 4)

                                dispatch = 143
                            elseif dispatch < 144 then
                                v7 = play
                                thump_2 = Sfx.Boom.thump
                                dispatch = if not v3 then 145 else 144
                            else
                                v9 = 1
                                dispatch = 146
                            end
                        elseif dispatch < 146 then
                            v9 = 0.8
                            dispatch = 146
                        elseif dispatch < 147 then
                            v7(thump_2, v9)

                            dispatch = if not (v17 <= 3) then 148 else 147
                        else
                            play(Sfx.Fight.glint[1], 0.3 + 0.15 * v17)

                            dispatch = 154
                        end
                    elseif dispatch < 151 then
                        if dispatch < 149 then
                            v7 = play
                            bass = Sfx.Boom.bass
                            dispatch = if not v22 then 150 else 149
                        elseif dispatch < 150 then
                            v9 = 1
                            dispatch = 153
                        else
                            dispatch = if not v23 then 152 else 151
                        end
                    elseif dispatch < 152 then
                        v9 = 0.8
                        dispatch = 153
                    elseif dispatch < 153 then
                        v9 = 0.5
                        dispatch = 153
                    else
                        v7(bass, v9)

                        dispatch = 154
                    end
                elseif dispatch < 166 then
                    if dispatch < 160 then
                        if dispatch < 157 then
                            if dispatch < 155 then
                                dispatch = if v23 then 156 else 155
                            elseif dispatch < 156 then
                                dispatch = if not v22 then 157 else 156
                            else
                                play(Sfx.Boom.ring, 1)

                                dispatch = 157
                            end
                        elseif dispatch < 158 then
                            dispatch = if not v22 then 159 else 158
                        elseif dispatch < 159 then
                            play(Sfx.Boom.body, 0.8)

                            dispatch = 159
                        else
                            v9 = {0.3, 0.34, 0.45, 0.6, 1, 1.15}
                            task.wait(v9[v17])

                            dispatch = if u4118 == u1653 then 161 else 160
                        end
                    elseif dispatch < 163 then
                        if dispatch < 161 then
                            v7 = false
                            dispatch = 162
                        elseif dispatch < 162 then
                            v7 = true
                            dispatch = 162
                        else
                            dispatch = if v7 then 164 else 163
                        end
                    elseif dispatch < 164 then
                        return
                    elseif dispatch < 165 then
                        dispatch = if not v3 then 166 else 165
                    else
                        v5 = 0.3
                        dispatch = 167
                    end
                elseif dispatch < 172 then
                    if dispatch < 169 then
                        if dispatch < 167 then
                            v5 = 0.22
                            dispatch = 167
                        elseif dispatch < 168 then
                            v20 = u2147.headY + u3738 * 1.45 + u2147.name * 0.6
                            hero_6 = u1998.hero
                            v8 = {Position = UDim2.fromOffset(u2147.mid, v20)}
                            v8.Size = UDim2.fromOffset(u4088 * 0.25, u4088 * 0.25)
                            dispatch = if not u4103 then 169 else 168
                        else
                            v9 = 0
                            dispatch = 170
                        end
                    elseif dispatch < 170 then
                        v9 = -14
                        dispatch = 170
                    elseif dispatch < 171 then
                        v8.Rotation = v9
                        Quad_7 = Enum.EasingStyle.Quad
                        In_2 = Enum.EasingDirection.In
                        v11 = TweenService
                        new_6 = TweenInfo.new
                        Quad_8 = Quad_7
                        dispatch = if Quad_8 then 172 else 171
                    else
                        Quad_8 = Enum.EasingStyle.Quad
                        dispatch = 172
                    end
                elseif dispatch < 175 then
                    if dispatch < 173 then
                        Out_2 = In_2
                        dispatch = if Out_2 then 174 else 173
                    elseif dispatch < 174 then
                        Out_2 = Enum.EasingDirection.Out
                        dispatch = 174
                    else
                        v11:Create(hero_6, new_6(v5, Quad_8, Out_2, 0, false, 0), v8):Play()

                        TweenService:Create(
                            u1998.rays,
                            TweenInfo.new(v5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        TweenService:Create(
                            u4177,
                            TweenInfo.new(v5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {BackgroundTransparency = 1}
                        ):Play()

                        task.wait(v5)

                        dispatch = if u4118 == u1653 then 176 else 175
                    end
                elseif not (dispatch < 177) then
                    if not (dispatch < 178) then
                        return
                    end

                    dispatch = if v7 then 179 else 178
                else
                    v7 = not (dispatch < 176)
                    dispatch = 177
                end
            elseif dispatch < 204 then
                if dispatch < 191 then
                    if dispatch < 185 then
                        if dispatch < 182 then
                            if dispatch < 180 then
                                u1998.hero.Visible = false
                                headline()

                                scale = u3824.scale
                                dispatch = if not u4103 then 181 else 180
                            else
                                v8 = if dispatch < 181 then 1 else 1.3
                                dispatch = 182
                            end
                        elseif dispatch < 183 then
                            scale.Scale = v8
                            scale_2 = u3824.scale
                            v8 = {Scale = 1}
                            Back_3 = Enum.EasingStyle.Back
                            v10 = TweenService
                            new_7 = TweenInfo.new
                            Quad_9 = Back_3
                            dispatch = if Quad_9 then 184 else 183
                        elseif dispatch < 184 then
                            Quad_9 = Enum.EasingStyle.Quad
                            dispatch = 184
                        else
                            v10:Create(scale_2, new_7(0.4, Quad_9, Enum.EasingDirection.Out, 0, false, 0), v8):Play()

                            dispatch = if u4103 then 186 else 185
                        end
                    elseif dispatch < 188 then
                        if dispatch < 186 then
                            ring(3, u2147.mid, v20, u4088 * 0.4, u4088 * 1.6, v18, 0.4, 0)

                            dispatch = 186
                        elseif dispatch < 187 then
                            v20 = u4142
                            dispatch = if not v20 then 218 else 187
                        else
                            dispatch = if not v3 then 204 else 188
                        end
                    elseif dispatch < 189 then
                        jump = v20.jump
                        dispatch = if not v22 then 190 else 189
                    elseif dispatch < 190 then
                        v8 = 38
                        dispatch = 193
                    else
                        dispatch = if not v23 then 192 else 191
                    end
                elseif dispatch < 197 then
                    if dispatch < 194 then
                        if dispatch < 192 then
                            v8 = -32
                            dispatch = 193
                        elseif dispatch < 193 then
                            v8 = -16
                            dispatch = 193
                        else
                            dispatch = if not v22 then 195 else 194
                        end
                    elseif dispatch < 195 then
                        v9 = 0.6
                        dispatch = 198
                    elseif dispatch < 196 then
                        dispatch = if not v23 then 197 else 196
                    else
                        v9 = 0.7
                        dispatch = 198
                    end
                elseif dispatch < 200 then
                    if dispatch < 198 then
                        v9 = 0.82
                        dispatch = 198
                    elseif dispatch < 199 then
                        jump(v8, v9)

                        shot = v20.shot
                        dispatch = if not v22 then 200 else 199
                    else
                        v10 = 2
                        dispatch = 203
                    end
                elseif dispatch < 202 then
                    if dispatch < 201 then
                        dispatch = if not v23 then 202 else 201
                    else
                        v10 = 2.2
                        dispatch = 203
                    end
                elseif dispatch < 203 then
                    v10 = 3
                    dispatch = 203
                else
                    shot(0, 1, v10)

                    dispatch = 204
                end
            elseif dispatch < 216 then
                if dispatch < 210 then
                    if dispatch < 207 then
                        if dispatch < 205 then
                            v20.wear(v1)
                            v20.show(v1)

                            tint_2 = v20.tint
                            color = TraitStage.color
                            dispatch = if not v1 then 212 else 205
                        elseif dispatch < 206 then
                            dispatch = if not color then 212 else 206
                        else
                            v8 = color(v1)
                            dispatch = if v8 then 217 else 207
                        end
                    elseif dispatch < 208 then
                        v9 = v1
                        dispatch = if not v9 then 209 else 208
                    elseif dispatch < 209 then
                        v9 = byId[v1]
                        dispatch = 209
                    else
                        dispatch = if not v9 then 211 else 210
                    end
                elseif dispatch < 213 then
                    if dispatch < 211 then
                        v8 = SpinTraits.TIER_COLOR[v9.tier]
                        dispatch = 217
                    elseif dispatch < 212 then
                        v8 = WHITE
                        dispatch = 217
                    else
                        v9 = v1
                        dispatch = if not v9 then 214 else 213
                    end
                elseif dispatch < 214 then
                    v9 = byId[v1]
                    dispatch = 214
                elseif dispatch < 215 then
                    dispatch = if not v9 then 216 else 215
                else
                    v8 = SpinTraits.TIER_COLOR[v9.tier]
                    dispatch = 217
                end
            elseif dispatch < 222 then
                if dispatch < 219 then
                    if dispatch < 217 then
                        v8 = WHITE
                        dispatch = 217
                    elseif dispatch < 218 then
                        tint_2(v8, 0.5)

                        dispatch = 218
                    else
                        v9 = {0.3, 0.3, 0.4, 0.7, 1.4, 1.7}
                        task.wait(v9[v17])

                        dispatch = if u4118 == u1653 then 220 else 219
                    end
                elseif dispatch < 220 then
                    v7 = false
                    dispatch = 221
                elseif dispatch < 221 then
                    v7 = true
                    dispatch = 221
                else
                    dispatch = if v7 then 223 else 222
                end
            elseif dispatch < 225 then
                if dispatch < 223 then
                    return
                elseif dispatch < 224 then
                    Frame_4.Visible = true
                    u2149 = v1
                    u4109 = "choice"

                    u2138()

                    KEEP = u1862.KEEP
                    dispatch = if not KEEP then 228 else 224
                else
                    b = KEEP.b
                    dispatch = if not b then 228 else 225
                end
            elseif dispatch < 227 then
                dispatch = if dispatch < 226 then
                    if not u4097 then 228 else 226
                else
                    if not UIStyle.GamepadUI.isPad() then 228 else 227
            else
                if not (dispatch < 228) then
                    return
                end

                task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                    if u4097 and b.Visible then
                        GuiService.SelectedObject = b
                    end
                end)

                dispatch = 228
            end
        end
    end

    local u2456 = 0

    local function step(a1)
        -- Line: 1504
        -- upvalues: u4142 (ref), u4154 (ref), u4151 (ref), u2138 (ref), u4148 (ref), u1998 (val), u2456 (ref)
        -- upvalues: u4103 (ref), FXBudget (val), u2347 (ref), u2348 (ref), SpinReel (val), tick_ (val), byId (val)
        -- upvalues: SpinTraits (val), WHITE (val), u2349 (ref), u1625 (val), u4109 (ref), words (val), draw (val)
        -- upvalues: u4130 (ref), u4177 (val), Frame_8 (val), ScreenGui (val), u380 (val), u4106 (ref), u4088 (ref)
        -- upvalues: UIScale (val), play (val), Sfx (val), Frame_2 (val), TweenService (val), u2419 (ref)
        -- types: a1: number
        local v1, v2, v3, v4, v5, v6
        local u388 = u4142

        if u388 then
            u388.step(a1)

            local v7 = u388.playing() ~= nil

            if v7 ~= u4154 then
                u4154 = v7
                u4151 = os.clock() + 2.6

                u2138()
            elseif u4148 then
                v2 = os.clock()

                if u4151 + (if not v7 then 0 else 10) < v2 then
                    u4148 = nil
                    u2138()
                end
            end
        end

        if u1998.hero.Visible then
            u2456 = u2456 + a1
            local step = u1998.art.step
            v3 = u2456
            v4 = not u4103 and not FXBudget.lowGraphics()

            step(math.sin(u2456 * 1.6) * 1.2, v3, v4)
        end

        local u309 = u2347

        if not u309 then
            return
        end

        u309.t = u309.t + math.min(a1, 0.1)
        u2348 = u2348 * math.exp(-a1 * 13)
        v2, v3 = SpinReel.curve(u309.t / u309.len)
        v4 = u309.from + (u309.stop - u309.from) * v2
        local v8 = if not u309.short then 1 - math.clamp(v3 * 5, 0, 1) else 0
        local v9 = math.floor(v4 + 0.5)

        if v9 ~= u309.last then
            u309.last = v9
            u2348 = if not u4103 then 0.35 + 0.65 * v2 else 0

            tick_(v2)

            v5 = u309.ids[v9]

            if v5 then
                v1 = v5 and byId[v5]
                u2349 = if not v1 then WHITE else SpinTraits.TIER_COLOR[v1.tier]
                local v10 = WHITE
                u1625.line.ImageColor3 = v6:Lerp(v10, 0.35)
                u1625.glow.ImageColor3 = v6
                v1 = u1625.tips[1]
                local v11 = u1625.tips[2]
                v1.ImageColor3 = v6
                v11.ImageColor3 = v6

                if u4109 == "roll" or u4109 == "auto" then
                    v1 = if not u309.short then "SPINNING" else "AUTO SPIN"
                    local tier = byId[v5].tier
                    local name = byId[v5].name
                    local v12 = v5 and byId[v5]

                    words(v1, tier, name, "", if not v12 then WHITE else SpinTraits.TIER_COLOR[v12.tier])
                end
            end
        end

        draw(u309.ids, v4, v8)

        if u4130 then
            u4130.Volume = 0.55 * v3
            u4130.PlaybackSpeed = 0.45 + 0.6 * v3
        end

        if not u4103 then
            u4177.BackgroundTransparency = 1 - v8 * 0.45
            v9 = Frame_8.AbsolutePosition.Y - ScreenGui.AbsolutePosition.Y
            v6 = nil
            v1 = nil

            for i, j in u380, v6, v1 do
                v2 = false

                if v3 > 0.1 then
                    v2 = not u4106 or i <= 3
                end

                j.f.Visible = v2

                if v2 then
                    j.x = (j.x - a1 * j.v * v3 * 1.9) % 1.4
                    j.f.Position = UDim2.new(j.x - 0.35, 0, 0, v9 + u4088 * UIScale.Scale * j.y)
                    j.f.BackgroundTransparency = 1 - 0.6 * v3
                    j.f.BackgroundColor3 = u2349
                end
            end
        end

        local big = u309.big

        if big and not u309.passed and big - 1.5 <= v4 then
            u309.passed = true
            v5 = u309.ids[big]
            v6 = v5 and byId[v5]
            v3 = if not v6 then WHITE else SpinTraits.TIER_COLOR[v6.tier]

            play(Sfx.Fight.swingHeavy[1], 0.9)

            if not u4103 then
                Frame_2.BackgroundColor3 = v3
                Frame_2.BackgroundTransparency = 0.6
                Frame_2.Position = UDim2.fromScale(0.7, 0)
                v6 = {BackgroundTransparency = 1, Position = UDim2.fromScale(-0.8, 0)}

                TweenService:Create(Frame_2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v6):Play()

                if u388 then
                    u388.tint(v3, 0.7)

                    task.delay(
                        0.4,
                        function()
                            -- Line: 1575
                            -- upvalues: u4142 (upval), u388 (val), u2347 (upval), u309 (val), WHITE (upval)
                            if u4142 == u388 and u2347 == u309 then
                                u388.tint(WHITE, 0)
                            end
                        end
                    )
                end
            end
        end

        if u309.len <= u309.t then
            u2347 = nil

            for k, n in u380 do
                n.f.Visible = false
            end

            task.spawn(u2419, u309.won)
        end
    end

    local u2468 = 0

    local function v65()
        -- Line: 1593
        -- upvalues: u4109 (ref), u2468 (ref), u2138 (ref), u4097 (ref), u4055 (val), u2155 (ref), u2156 (ref)
        u4109 = "wait"
        u2468 = u2468 + 1
        local u3 = u2468

        u2138()

        task.delay(
            8,
            function()
                -- Line: 1598
                -- upvalues: u3 (val), u2468 (upval), u4109 (upval), u4097 (upval), u4055 (upval), u2155 (upval)
                -- upvalues: u2156 (upval), u2138 (upval)
                if u3 == u2468 and u4109 == "wait" and u4097 then
                    u4109 = "idle"
                    u4055:FireServer("state")

                    local v1 = os.clock()
                    u2155 = "No answer from the server. Try again."
                    u2156 = v1

                    u2138()
                    task.delay(5.1, u2138)
                end
            end
        )
    end

    local function put_(a1)
        -- Line: 1623
        -- upvalues: u4094 (ref), u2149 (ref), u2150 (ref), byId (val), SpinTraits (val), u4109 (ref), u2151 (ref)
        -- upvalues: u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val), u2468 (ref), u4055 (val)
        -- upvalues: u2155 (ref), u2156 (ref)
        -- types: a1: number
        local v1 = u4094
        local v2 = u2149

        if v1 and v2 then
            u2150 = a1
            local id = v1.slots[a1].id
            v2 = id and byId[id]
            local v3 = false

            if v2 ~= nil then
                v3 = SpinTraits.PRECIOUS[v2.tier] == true
            end

            if v3 and u4109 ~= "sure" then
                u2151 = "keep"
                u4109 = "sure"

                u2138()

                local KEEPIT = u1862.KEEPIT

                if KEEPIT then
                    local b = KEEPIT.b

                    if b and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                            if u4097 and b.Visible then
                                GuiService.SelectedObject = b
                            end
                        end)
                    end
                end

                return
            end

            u4109 = "wait"
            u2468 = u2468 + 1
            local u37 = u2468

            u2138()

            task.delay(
                8,
                function()
                    -- Line: 1598
                    -- upvalues: u37 (val), u2468 (upval), u4109 (upval), u4097 (upval), u4055 (upval), u2155 (upval)
                    -- upvalues: u2156 (upval), u2138 (upval)
                    if u37 == u2468 and u4109 == "wait" and u4097 then
                        u4109 = "idle"
                        u4055:FireServer("state")

                        local v1 = os.clock()
                        u2155 = "No answer from the server. Try again."
                        u2156 = v1

                        u2138()
                        task.delay(5.1, u2138)
                    end
                end
            )

            u4055:FireServer("keep", a1, true)
        end
    end

    function u1433(a1)
        -- Line: 1659
        -- upvalues: u4094 (ref), u4109 (ref), u1877 (ref), u1876 (ref), put_ (val), u4055 (val), u946 (ref)
        -- types: a1: number
        local v1 = u4094

        if v1 then
            local v2 = true

            if u4109 ~= "roll" then
                v2 = true

                if u4109 ~= "reveal" then
                    v2 = u4109 == "wait"
                end
            end

            if not v2 and u4109 ~= "auto" then
                v2 = v1.slots[a1]

                if u4109 == "pick" then
                    if not v2.open then
                        return
                    end

                    if not u1877 and not (u1876 > 0.35) then
                        return
                    end

                    put_(a1)

                    return
                end

                if u4109 ~= "idle" and u4109 ~= "choice" then
                    return
                end

                if not v2.open then
                    u4055:FireServer("buy", "slot" .. a1)
                    return
                end

                if v2.id ~= "" then
                    if v1.on ~= a1 then
                        u4055:FireServer("on", a1)
                    end

                    u946(v2.id)
                end
            end
        end
    end

    __real_registers[22](
        "AUTO",
        140,
        false,
        function()
            -- Line: 1680
            -- upvalues: u4094 (ref), u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val)
            -- upvalues: GuiService (val), u2155 (ref), u2156 (ref), u4148 (ref), u4142 (ref), WHITE (val), still (val)
            -- upvalues: u2157 (ref), u4055 (val), u2154 (ref)
            local v1 = u4094

            if u4109 == "idle" and v1 and v1.auto and not v1.result then
                if v1.spins <= 0 and not v1.inf then
                    if v1.paid then
                        u4109 = "packs"
                        u2138()

                        local PACKBACK = u1862.PACKBACK

                        if PACKBACK then
                            local b = PACKBACK.b

                            if b and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b (val), GuiService (upval)
                                    if u4097 and b.Visible then
                                        GuiService.SelectedObject = b
                                    end
                                end)
                            end
                        end
                    end

                    local v2 = os.clock()
                    u2155 = "No spins left."
                    u2156 = v2

                    u2138()
                    task.delay(5.1, u2138)

                    return
                end

                u4148 = nil

                if u4142 then
                    u4142.tint(WHITE, 0)
                    u4142.rest()
                end

                still()

                u2157 = true
                u4109 = "auto"

                u2138()

                local b_2 = u1862.STOP.b

                if b_2 and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_2 (val), GuiService (upval)
                        if u4097 and b_2.Visible then
                            GuiService.SelectedObject = b_2
                        end
                    end)
                end

                u4055:FireServer("auto", true, u2154)
            end
        end
    )

    __real_registers[22](
        "AUTOBUY",
        150,
        false,
        function() -- Line: 1699; upvalues: u4055 (val)
            u4055:FireServer("buy", "auto")
        end
    )

    __real_registers[22](
        "UNTIL",
        170,
        false,
        function() -- Line: 1702; upvalues: SpinTraits (val), u2154 (ref), u2138 (ref)
            local stops = SpinTraits.AUTO.stops
            u2154 = stops[(table.find(stops, u2154) or 1) % #stops + 1]

            u2138()
        end
    )

    __real_registers[22](
        "SPIN",
        290,
        true,
        function()
            -- Line: 1606
            -- upvalues: u4094 (ref), u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val)
            -- upvalues: GuiService (val), u2155 (ref), u2156 (ref), u4148 (ref), u4142 (ref), WHITE (val), still (val)
            -- upvalues: u2468 (ref), u4055 (val)
            local v1 = u4094

            if u4109 == "idle" and v1 and not v1.result then
                if v1.spins <= 0 and not v1.inf then
                    if v1.paid then
                        u4109 = "packs"
                        u2138()

                        local PACKBACK = u1862.PACKBACK

                        if PACKBACK then
                            local b = PACKBACK.b

                            if b and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b (val), GuiService (upval)
                                    if u4097 and b.Visible then
                                        GuiService.SelectedObject = b
                                    end
                                end)
                            end
                        end
                    end

                    local v2 = os.clock()
                    u2155 = "No spins left. You earn one for every 30 min you play, and for bounties."
                    u2156 = v2

                    u2138()
                    task.delay(5.1, u2138)

                    return
                end

                u4148 = nil

                if u4142 then
                    u4142.tint(WHITE, 0)
                    u4142.rest()
                end

                still()

                u4109 = "wait"
                u2468 = u2468 + 1
                local u45 = u2468

                u2138()

                task.delay(
                    8,
                    function()
                        -- Line: 1598
                        -- upvalues: u45 (val), u2468 (upval), u4109 (upval), u4097 (upval), u4055 (upval)
                        -- upvalues: u2155 (upval), u2156 (upval), u2138 (upval)
                        if u45 == u2468 and u4109 == "wait" and u4097 then
                            u4109 = "idle"
                            u4055:FireServer("state")

                            local v1 = os.clock()
                            u2155 = "No answer from the server. Try again."
                            u2156 = v1

                            u2138()
                            task.delay(5.1, u2138)
                        end
                    end
                )

                u4055:FireServer("spin")
            end
        end
    )

    v63 = u1862.SPIN
    v63.l.Name = "Word"
    u2250.sheen = Instance.new("UIGradient")
    u2250.sheen.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(226, 226, 232)),
        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(226, 226, 232)),
        ColorSequenceKeypoint.new(0.5, WHITE),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(226, 226, 232)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(226, 226, 232))),
    })
    u2250.sheen.Rotation = 20
    u2250.sheen.Offset = Vector2.new(-1, 0)
    u2250.sheen.Parent = v63.plate.fill
    u2250.chip = piece(v63.b, "fill", 3, INK, 0, 0.24)
    u2250.chip.Name = "Chip"
    __real_registers[47] = u2250.chip
    __real_registers[48] = u2250.chip
    __real_registers[49] = Vector2.new(1, 0.5)
    __real_registers[50] = UDim2.new(1, -5, 0.5, 0)
    __real_registers[47].AnchorPoint = __real_registers[49]
    __real_registers[48].Position = __real_registers[50]
    __real_registers[47] = v39(u2250.chip, 1.6, FontWeight.Heavy, WHITE)
    __real_registers[48] = v39(u2250.chip, 1, FontWeight.Bold, GREY)
    u2250.count = __real_registers[47]
    u2250.left = __real_registers[48]
    __real_registers[47] = u2250.count
    __real_registers[48] = u2250.count
    __real_registers[49] = UDim2.fromScale(0, 0.1)
    __real_registers[50] = UDim2.fromScale(1, 0.5)
    __real_registers[47].Position = __real_registers[49]
    __real_registers[48].Size = __real_registers[50]
    __real_registers[47] = u2250.left
    __real_registers[48] = u2250.left
    __real_registers[49] = UDim2.fromScale(0, 0.58)
    __real_registers[50] = UDim2.fromScale(1, 0.3)
    __real_registers[47].Position = __real_registers[49]
    __real_registers[48].Size = __real_registers[50]

    v40(u2250.count)
    v40(u2250.left)

    __real_registers[22](
        "GET",
        170,
        true,
        function()
            -- Line: 1725
            -- upvalues: u4094 (ref), u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val)
            -- upvalues: GuiService (val)
            if u4094 and u4094.paid then
                u4109 = "packs"
                u2138()

                local PACKBACK = u1862.PACKBACK

                if PACKBACK then
                    local b = PACKBACK.b

                    if b and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                            if u4097 and b.Visible then
                                GuiService.SelectedObject = b
                            end
                        end)
                    end
                end
            end
        end
    )

    __real_registers[47] = u1862.GET
    __real_registers[47].plate.fill.ImageColor3 = u2250.GOLD
    __real_registers[47].sub.TextColor3 = INK
    __real_registers[48] = __real_registers[47].l
    __real_registers[49] = __real_registers[47].sub
    u1586[__real_registers[48]] = 1.3
    u1586[__real_registers[49]] = 1
    u1862.AUTOBUY.sub.TextColor3 = u2250.GOLD
    u2250.gold = Instance.new("UIGradient")
    u2250.gold.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(236, 236, 236)),
        ColorSequenceKeypoint.new(0.42, Color3.fromRGB(236, 236, 236)),
        ColorSequenceKeypoint.new(0.5, WHITE),
        ColorSequenceKeypoint.new(0.58, Color3.fromRGB(236, 236, 236)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 236, 236))),
    })
    u2250.gold.Rotation = 20
    u2250.gold.Offset = Vector2.new(-1, 0)
    u2250.gold.Parent = __real_registers[47].plate.fill

    __real_registers[22](
        "PACKBACK",
        170,
        false,
        function()
            -- Line: 1742
            -- upvalues: u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
            u4109 = "idle"
            u2138()

            local SPIN = u1862.SPIN

            if SPIN then
                local b = SPIN.b

                if b and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                        if u4097 and b.Visible then
                            GuiService.SelectedObject = b
                        end
                    end)
                end
            end
        end
    )

    __real_registers[22](
        "STOP",
        240,
        true,
        function() -- Line: 1745; upvalues: u4055 (val), u1862 (val), label (val)
            u4055:FireServer("auto", false)

            local STOP = u1862.STOP

            if not STOP.b.Visible then
                STOP.armAt = os.clock() + 0.35
            end

            STOP.b.Visible = true
            STOP.b.Selectable = true

            label(STOP, "STOPPING")
        end
    )

    __real_registers[22](
        "KEEP",
        220,
        true,
        function()
            -- Line: 1638
            -- upvalues: u4094 (ref), u4109 (ref), openSlots (val), put_ (val), u2138 (ref), u1432 (val), u4097 (ref)
            -- upvalues: UIStyle (val), GuiService (val)
            local v1 = u4094

            if u4109 == "choice" and v1 then
                local v2 = openSlots()

                for i, j in v2 do
                    if v1.slots[j].id == "" then
                        put_(j)
                        return
                    end
                end

                if #v2 == 1 then
                    put_(v2[1])
                    return
                end

                u4109 = "pick"
                u2138()

                local b = u1432[v2[1]].b

                if b and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                        if u4097 and b.Visible then
                            GuiService.SelectedObject = b
                        end
                    end)
                end
            end
        end
    )

    __real_registers[22](
        "SKIP",
        160,
        false,
        function()
            -- Line: 1750
            -- upvalues: u4109 (ref), u2149 (ref), byId (val), SpinTraits (val), u2151 (ref), u2138 (ref), u1862 (val)
            -- upvalues: u4097 (ref), UIStyle (val), GuiService (val), u2468 (ref), u4055 (val), u2155 (ref)
            -- upvalues: u2156 (ref)
            if u4109 == "choice" and u2149 then
                local v1 = u2149
                local v2 = v1 and byId[v1]
                local v3 = false

                if v2 ~= nil then
                    v3 = SpinTraits.PRECIOUS[v2.tier] == true
                end

                if not v3 then
                    u4109 = "wait"
                    u2468 = u2468 + 1
                    local u33 = u2468

                    u2138()

                    task.delay(
                        8,
                        function()
                            -- Line: 1598
                            -- upvalues: u33 (val), u2468 (upval), u4109 (upval), u4097 (upval), u4055 (upval)
                            -- upvalues: u2155 (upval), u2156 (upval), u2138 (upval)
                            if u33 == u2468 and u4109 == "wait" and u4097 then
                                u4109 = "idle"
                                u4055:FireServer("state")

                                local v1 = os.clock()
                                u2155 = "No answer from the server. Try again."
                                u2156 = v1

                                u2138()
                                task.delay(5.1, u2138)
                            end
                        end
                    )

                    u4055:FireServer("skip", false)

                    return
                end

                u2151 = "skip"
                u4109 = "sure"

                u2138()

                local KEEPIT = u1862.KEEPIT

                if KEEPIT then
                    local b = KEEPIT.b

                    if b and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                            if u4097 and b.Visible then
                                GuiService.SelectedObject = b
                            end
                        end)
                    end
                end
            end
        end
    )

    __real_registers[22](
        "KEEPIT",
        220,
        true,
        function()
            -- Line: 1762
            -- upvalues: u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
            u4109 = "choice"
            u2138()

            local KEEP = u1862.KEEP

            if KEEP then
                local b = KEEP.b

                if b and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                        if u4097 and b.Visible then
                            GuiService.SelectedObject = b
                        end
                    end)
                end
            end
        end
    )

    __real_registers[22](
        "SURE",
        160,
        false,
        function()
            -- Line: 1765
            -- upvalues: u4109 (ref), u2151 (ref), u2468 (ref), u2138 (ref), u4097 (ref), u4055 (val), u2155 (ref)
            -- upvalues: u2156 (ref), put_ (val), u2150 (ref)
            if u4109 ~= "sure" then
                return
            end

            if u2151 ~= "skip" then
                put_(u2150)
                return
            end

            u4109 = "wait"
            u2468 = u2468 + 1
            local u5 = u2468

            u2138()

            task.delay(
                8,
                function()
                    -- Line: 1598
                    -- upvalues: u5 (val), u2468 (upval), u4109 (upval), u4097 (upval), u4055 (upval), u2155 (upval)
                    -- upvalues: u2156 (upval), u2138 (upval)
                    if u5 == u2468 and u4109 == "wait" and u4097 then
                        u4109 = "idle"
                        u4055:FireServer("state")

                        local v1 = os.clock()
                        u2155 = "No answer from the server. Try again."
                        u2156 = v1

                        u2138()
                        task.delay(5.1, u2138)
                    end
                end
            )

            u4055:FireServer("skip", true)
        end
    )

    __real_registers[22](
        "PICKBACK",
        170,
        false,
        function()
            -- Line: 1776
            -- upvalues: u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val)
            u4109 = "choice"
            u2138()

            local KEEP = u1862.KEEP

            if KEEP then
                local b = KEEP.b

                if b and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                        if u4097 and b.Visible then
                            GuiService.SelectedObject = b
                        end
                    end)
                end
            end
        end
    )

    local function fit()
        -- Line: 1781
        -- upvalues: ScreenGui_2 (val), u2293 (val), u3794 (val), u1594 (val), Frame_5 (val), u4091 (ref), u471 (ref)
        -- upvalues: u475 (ref), u3581 (val), UIScale (val), u3725 (val), u3738 (ref), u3751 (ref), u1586 (val)
        -- upvalues: u1375 (val), UIStyle (val), u2147 (val), u3904 (ref), u3872 (val), TextButton_2 (val)
        -- upvalues: Frame_7 (val), ScrollingFrame (val), u3896 (ref), u3886 (val), stack (val), u3921 (ref)
        -- upvalues: place (val), u2250 (val), u2138 (ref)
        local arrow, arrow_2, arrow_3, arrow_4, chance, chance_2, colW, hit, img, img_2, mark, name, name_2, name_3,
            top, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        local AbsoluteSize = ScreenGui_2.AbsoluteSize

        if AbsoluteSize.X < 10 then
            return
        end

        for i, j in u2293 do
            j:Cancel()
        end

        table.clear(u2293)

        for k, n in {u3794, u1594, Frame_5} do
            n.Position = UDim2.new()
        end

        local Y = AbsoluteSize.Y
        u4091 = AbsoluteSize.X * 1.15 < Y
        local v14 = if not ((math.min(AbsoluteSize.X, AbsoluteSize.Y)) <= 500) then
            Vector2.new(24, 24)
        else
            Vector2.new(8, 2)
        local v15 = AbsoluteSize - v14
        v14 = math.clamp(math.min(v15.X / (if not u4091 then 960 else 440), v15.Y / (if not u4091 then 540 else 860)), 0.4, 1.4)
        local v16 = math.floor(v15.X / v14)
        local v17 = math.floor(v15.Y / v14)
        u471 = v16
        u475 = v17
        u3581.Size = UDim2.fromOffset(u471, u475)
        UIScale.Scale = v14

        u3725.resize(v14)

        v16 = math.max(15, (math.ceil(12 / v14)))
        v17 = math.max(11, (math.ceil(12 / v14)))
        u3738 = v16
        u3751 = v17

        for m, i5 in u1586 do
            v13 = u3738 * i5
            m.TextSize = math.floor(v13)
        end

        for i6, i7 in u1375 do
            v13 = u3751
            v2 = math.floor(u3751 * i7)
            i6.TextSize = math.max(v13, v2)
        end

        v15 = UIStyle.minHit(v14)
        v14 = math.max(v15, 44)
        u2147.small = v1
        u2147.bh = math.max(v15, 52)
        u2147.big = math.max(math.ceil(v15 * 1.12), 74)
        u2147.name = u3738 * (if not v1 then 2.8 else 2.2)
        u2147.headY = if not u4091 then 2 else v14 - u3738 * 1.45
        u2147.headBottom = u2147.headY + u3738 * 1.45 + u2147.name * 1.15 + u3738 * 1.7
        v16 = v1 and not u4091
        v17 = if not v16 then 7 else 4
        u2147.sh = if not v1 then math.max(v15, 60) else v15
        u3904 = if not UIStyle.isTouch() then math.max(28, u3751 * 2.3) else v15
        local v18 = u471 * (if not u4091 then 0.42 else 0.56)
        u2147.colW = math.ceil((math.clamp((if not v1 then u3751 * 5.4 else u3751 * 4.6) * 4 + v17 * 2 + 6, 0, v18)))
        u2147.x0 = u471 - u2147.colW
        local v19 = not u4091 and not v16
        u3872.hat.Visible = v19
        local hat_2 = u3872.hat
        v19 = u2147.colW - 12
        local v20 = v14 * 0.72
        hat_2.Position = UDim2.fromOffset(6, 6)
        hat_2.Size = UDim2.fromOffset(v19, v20)
        local title = u3872.title
        local title_2 = u3872.title
        v20 = UDim2.fromOffset(14, 0)
        v13 = UDim2.new(1, -20, 1, 0)
        title.Position = v20
        title_2.Size = v13

        if v16 then
            colW = math.max(v14 * 1.7, u3738 * 4.4)
        elseif not u4091 then
            colW = u2147.colW
        else
            v19 = u3738 * (if not v1 then 8.5 else 5)
            colW = math.max(v14 * 1.7, v19)
        end

        local v21 = TextButton_2
        v21.Position = UDim2.fromOffset(if not v16 then u471 - colW else u2147.x0 - colW - 8, 0)
        v21.Size = UDim2.fromOffset(colW, v14)
        u2147.closeX = TextButton_2.Position.X.Offset
        local v22 = if not u4091 then
            if not v16 then v14 + 8 else 0
        else
            u2147.headBottom + u3738 * 0.4
        v19 = u475 - u2147.sh
        v21 = v19 - (if not v16 then 8 else 4)

        if u4091 then
            v19 = u475 - u2147.big - 8
            v21 = math.min(v19 - u2147.bh - 12 - u3738 * 1.5 - 12 - u2147.sh - 8, v19 - u3738 * 1.4 - 20 - (math.max(u2147.bh, 50)) * 2)
        end

        v19 = if not u3872.hat.Visible then v17 else v14 * 0.72 + 12
        v20 = u3751
        v2 = #u3872.even.Text * u3751 * 0.52
        v14 = v20 * (if not (u2147.colW - v17 * 2 < v2) then 1.4 else 2.3)
        u3872.even.TextWrapped = true
        local x0 = u2147.x0
        local colW_2 = u2147.colW
        v18 = v21 - v22
        Frame_7.Position = UDim2.fromOffset(x0, v22)
        Frame_7.Size = UDim2.fromOffset(colW_2, v18)
        v13 = u2147.colW - v17 * 2 + 3
        v2 = v21 - v22 - v19 - v14 - 3
        ScrollingFrame.Position = UDim2.fromOffset(v17, v19)
        ScrollingFrame.Size = UDim2.fromOffset(v13, v2)
        local even = u3872.even
        v13 = v21 - v22 - v14 - 3
        v2 = u2147.colW - v17 * 2
        even.Position = UDim2.fromOffset(v17, v13)
        even.Size = UDim2.fromOffset(v2, v14)
        v19 = u2147.colW - v17 * 2 - 3
        v18 = math.min(v19 / 4 - (if not v1 then 8 else 4), ScrollingFrame.Size.Y.Offset / #u3886 - 4 - u3904 - u3751 * 1.3 - 9, 84)
        local v23 = if not v1 then 48 else 0
        u3896 = math.floor((math.max(if not v1 then 0 else v15 * 0.96, v18, v23)))
        v13 = nil
        v2 = nil

        for i8, i9 in u3886, v13, v2 do
            top = i9.top
            v4 = u3904
            top.Position = UDim2.fromOffset(0, 0)
            top.Size = UDim2.fromOffset(v19, v4)
            i9.top.Size = UDim2.new(1, 0, 0, u3904)
            name = i9.name
            v4 = v19 * 0.6
            v5 = u3904
            name.Position = UDim2.fromOffset(13, 0)
            name.Size = UDim2.fromOffset(v4, v5)
            arrow = i9.arrow
            arrow_2 = i9.arrow
            v5 = UDim2.new(1, -u3751 * 1.1, 0.5, 0)
            v6 = UDim2.fromOffset(u3751 * 1.5, u3751 * 1.5)
            arrow.Position = v5
            arrow_2.Size = v6
            chance = i9.chance
            chance_2 = i9.chance
            v5 = UDim2.new(0.5, 0, 0, 0)
            v6 = UDim2.new(0.5, -u3751 * 2.2, 1, 0)
            chance.Position = v5
            chance_2.Size = v6
            i9.arrow.Rotation = 0
            arrow_3 = i9.arrow
            arrow_4 = i9.arrow
            v5 = Vector2.new(640, if not i9.open then 64 else 128)
            v6 = Vector2.new(64, if not i9.open then 64 else -64)
            arrow_3.ImageRectOffset = v5
            arrow_4.ImageRectSize = v6
            v22 = #i9.tiles
            v14 = 2
                < (if not v1 then
                    v22
                else
                    if not u4091 then v22 else if not (v22 > 3) then v22 else 2)
            v3 = v19 / v17
            v4 = u3751 * (if not v14 then 1.2 else 2.1)
            v15 = u3896 + 5 + 3 + v4 + 4
            v6 = u3904
            v8 = v22 / v17
            i9.h = v6 + v15 * math.ceil(v8)
            v6 = nil
            v7 = nil

            for i10, i11 in i9.tiles, v6, v7 do
                hit = i11.hit
                hit.Position = UDim2.fromOffset((i10 - 1) % v17 * v3, u3904 + (i10 - 1) // v17 * v15)
                hit.Size = UDim2.fromOffset(v3, v15)
                img = i11.img
                img_2 = i11.img
                v10 = UDim2.fromOffset(v3 / 2, u3896 / 2 + 5)
                v11 = UDim2.fromOffset(u3896, u3896)
                img.Position = v10
                img_2.Size = v11
                i11.name.TextWrapped = v14
                name_2 = i11.name
                name_2.Position = UDim2.fromOffset(if not v14 then -9 else 0, u3896 + 5 + 3)
                name_2.Size = UDim2.fromOffset(if not v14 then v3 + 18 else v3, v4)

                if i10 == 1 and v17 > 3 and not v14 then
                    name_3 = i11.name
                    v9 = u3896 + 5 + 3
                    v10 = v3 + 13
                    name_3.Position = UDim2.fromOffset(5, v9)
                    name_3.Size = UDim2.fromOffset(v10, v4)
                    i11.name.TextXAlignment = Enum.TextXAlignment.Left
                end

                mark = i11.mark
                v9 = (v3 - u3896) / 2 + 2
                v10 = u3896 + 5 - u3751 * 1.2 - 2
                v11 = u3896 - 4
                v12 = u3751 * 1.2
                mark.Position = UDim2.fromOffset(v9, v10)
                mark.Size = UDim2.fromOffset(v11, v12)
            end
        end

        stack(false)

        u2147.slotY = v21 + (if not v16 then 8 else 4)
        u3921 = nil
        local side = u2147.side

        if not u4091 then
            v20 = if not v16 then
                math.min(u471 / 2, (math.max(u2147.x0 / 2 + 6, u2147.x0 - 14 - 265)))
            else
                u2147.x0 / 2 + 6
            side.him = v20
            side.mid = side.him
            side.half = math.min(360, side.him - 4, u2147.x0 - 14 - side.him)
            local half = side.half
            v23 = if not v16 then u2147.x0 - 14 else u2147.closeX - 8
            side.headW = math.min(half, v23 - side.him) * 2
        else
            v20 = u2147.x0 / 2
            v13 = u471 / 2
            v2 = u471 / 2 - 4
            v18 = u471 - 8
            side.him = v20
            side.mid = v13
            side.half = v2
            side.headW = v18
        end

        place()

        u2250.chip.Size = UDim2.new(0.27, 0, 1, -10)
        u2138()
    end

    local function enterAll()
        -- Line: 1890
        -- upvalues: u4103 (ref), u2293 (val), TweenService (val), u3794 (val), u2147 (val), TextButton_2 (val)
        -- upvalues: u3886 (val), u1594 (val), Frame_6 (val), Frame_5 (val)
        if u4103 then
            return
        end

        local function glide(a1, a2, a3, a4, a5)
            -- Line: 1894
            -- upvalues: u2293 (upval), TweenService (upval)
            -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number
            local Position = a1.Position
            a1.Position = Position + UDim2.fromOffset(a2, a3)
            local Quint = Enum.EasingStyle.Quint
            local Out = Enum.EasingDirection.Out
            local v1 = TweenService:Create(
                a1,
                TweenInfo.new(a4, Quint or Enum.EasingStyle.Quad, Out or Enum.EasingDirection.Out, 0, false, a5 or 0),
                {Position = Position}
            )

            v1:Play()
            table.insert(u2293, v1)
        end

        glide(u3794, u2147.colW + 40, 0, 0.45, 0)
        glide(TextButton_2, u2147.colW + 40, 0, 0.45, 0)

        for i, j in u3886 do
            glide(j.f, u2147.colW, 0, 0.4, i * 0.05 + 0.08)
        end

        glide(u1594, u2147.colW + 40, 0, 0.45, 0.3)
        glide(Frame_6, 0, -160, 0.45, 0.1)
        glide(Frame_5, 0, 200, 0.45, 0.16)
    end

    ;(ScreenGui_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 1908
        -- upvalues: u4097 (ref), fit (val), aim (val)
        if u4097 then
            fit()
            aim(true)
        end
    end)

    local u2777 = {}
    local u2778 = nil
    local u2779 = {
        "InShip",
        "Exo",
        "InMech",
        "RigFly",
        "ShipSeat",
        "Form",
        "Transforming",
        "Downed",
        "CarriedBy",
        "Strapped",
        "LabSeat",
        "STFly",
        "Ragdoll",
    }

    local function onFoot() -- Line: 1917; upvalues: LocalPlayer (val), u2779 (val)
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Character
            and Humanoid
            and not (Humanoid.Health <= 0)
            and LocalPlayer:GetAttribute("DroppingIn") ~= true
            and Character:GetAttribute("InCombat") ~= true then
            local v1

            for i, j in u2779 do
                v1 = Character:GetAttribute(j)

                if v1 ~= nil and v1 ~= false then
                    return false
                end
            end

            return true
        end

        return false
    end

    local function allowed() -- Line: 1931; upvalues: LocalPlayer (val), u4145 (ref), onFoot (val)
        local Attribute = LocalPlayer:GetAttribute("Rejoin")
        local v1 = not LocalPlayer:GetAttribute("Loading")

        if v1 then
            if u4145 then
                v1 = not table.find(
                    {"offer", "going", "returning", "inside", "hole", "builds", "window"},
                    Attribute
                )

                if v1 then
                    v1 = true

                    if LocalPlayer:GetAttribute("InMenu") ~= true then
                        v1 = onFoot()
                    end
                end
            else
                v1 = false

                if LocalPlayer:GetAttribute("Transition") ~= true then
                    v1 = not table.find(
                        {"offer", "going", "returning", "inside", "hole", "builds", "window"},
                        Attribute
                    )

                    if v1 then
                        v1 = true

                        if LocalPlayer:GetAttribute("InMenu") ~= true then
                            v1 = onFoot()
                        end
                    end
                end
            end
        end

        return v1
    end

    local u2797 = nil
    local u2798 = {fov = 70, cf = CFrame.identity}

    local function borrow()
        -- Line: 1941
        -- upvalues: u2798 (ref), u4145 (ref), u2797 (ref), LocalPlayer (val), RunService (val), u4142 (ref)
        local CurrentCamera = workspace.CurrentCamera
        u2798 = {cf = CurrentCamera.CFrame, fov = CurrentCamera.FieldOfView}
        u4145 = true

        pcall(function() -- Line: 1945; upvalues: u2797 (upval), LocalPlayer (upval)
            u2797 = require(((LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("PlayerModule"))):GetControls()
            u2797:Disable()
        end)

        for i, j in {"CamAway", "CursorFree", "Transition"} do
            LocalPlayer:SetAttribute(j, true)
        end

        RunService:BindToRenderStep(
            "CharacterCam",
            Enum.RenderPriority.Last.Value + 2,
            function() -- Line: 1952; upvalues: u4142 (upval), CurrentCamera (val)
                local v1 = u4142

                if v1 then
                    CurrentCamera.CameraType = Enum.CameraType.Scriptable
                    local v2, v3 = v1.view()
                    CurrentCamera.CFrame = v2
                    CurrentCamera.FieldOfView = v3
                end
            end
        )
    end

    local function giveBack()
        -- Line: 1960
        -- upvalues: u4145 (ref), RunService (val), u2798 (ref), LocalPlayer (val), u2797 (ref)
        if not u4145 then
            return
        end

        u4145 = false
        RunService:UnbindFromRenderStep("CharacterCam")

        local CurrentCamera = workspace.CurrentCamera
        CurrentCamera.FieldOfView = u2798.fov

        if LocalPlayer:GetAttribute("InMenu") ~= true then
            CurrentCamera.CFrame = u2798.cf

            if u2797 then
                u2797:Enable()
            end
        end

        for i, j in {"CamAway", "CursorFree", "Transition"} do
            LocalPlayer:SetAttribute(j, nil)
        end
    end

    local function shut(a1)
        -- Line: 1980
        -- upvalues: u4097 (ref), u4118 (ref), u4109 (ref), u2157 (ref), u4055 (val), u2347 (ref), u2149 (ref)
        -- upvalues: u4157 (ref), u4148 (ref), u4154 (ref), u2777 (val), ContextActionService (val), u4130 (ref)
        -- upvalues: u4127 (val), u4124 (ref), u4142 (ref), giveBack (val), __G (val), u2300 (ref), fxOff (val)
        -- upvalues: u962 (ref), u4160 (ref), u2293 (val), ScreenGui_2 (val), Frame_4 (val), Frame_6 (val)
        -- upvalues: TextButton (val), Frame_3 (val), Frame_2 (val), Frame (val), u380 (val), UIStyle (val), u4177 (val)
        -- upvalues: TweenService (val), ScreenGui (val), u2778 (ref)
        -- types: a1: boolean
        if not u4097 then
            return
        end

        u4097 = false
        u4118 = u4118 + 1

        if u4109 == "auto" or u2157 then
            u4055:FireServer("auto", false)
        end

        u2157 = false
        u2347 = nil
        u2149 = nil
        u4157 = nil
        u4148 = nil
        u4154 = false
        u4109 = "idle"

        for i, j in u2777 do
            j:Disconnect()
        end

        table.clear(u2777)
        ContextActionService:UnbindAction("CharacterKeys")

        if u4130 then
            u4130:Destroy()

            u4130 = nil
        end

        table.clear(u4127)

        if u4124 then
            u4124:Destroy()

            u4124 = nil
        end

        local v1 = u4142
        u4142 = nil

        giveBack()

        local MenuStage = __G.MenuStage

        if MenuStage and MenuStage.cam then
            MenuStage.cam = nil
            MenuStage.hide(false)
        end

        if v1 then
            v1.close()
        end

        u2300(false, false)
        fxOff()

        u962 = nil
        u4160 = false

        for k, n in u2293 do
            n:Cancel()
        end

        ScreenGui_2.Enabled = false
        Frame_4.Visible = true
        Frame_6.Visible = true
        TextButton.Visible = false
        Frame_3.BackgroundTransparency = 1
        Frame_2.BackgroundTransparency = 1
        Frame.BackgroundTransparency = 1

        for m, i5 in u380 do
            i5.f.Visible = false
        end

        UIStyle.panelOpen(false, "character")

        if not a1 then
            ScreenGui.Enabled = false
        else
            u4177.BackgroundTransparency = 0
            TweenService:Create(
                u4177,
                TweenInfo.new(0.25),
                {BackgroundTransparency = 1}
            ):Play()

            local u129 = u4118
            task.delay(
                0.3,
                function() -- Line: 2026; upvalues: u4118 (upval), u129 (val), ScreenGui (upval)
                    if u4118 == u129 then
                        ScreenGui.Enabled = false
                    end
                end
            )
        end

        v1 = u2778
        u2778 = nil

        if a1 and v1 then
            task.defer(v1)
        end
    end

    local function goBack()
        -- Line: 2040
        -- upvalues: u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val), GuiService (val), shut (val)
        local v1 = true

        if u4109 ~= "roll" then
            v1 = true

            if u4109 ~= "reveal" then
                v1 = u4109 == "wait"
            end
        end

        if v1 then
            return
        end

        if u4109 ~= "sure" and u4109 ~= "pick" then
            if u4109 ~= "packs" then
                shut(true)
                return
            end

            u4109 = "idle"
            u2138()

            local SPIN = u1862.SPIN

            if SPIN then
                local b = SPIN.b

                if b and u4097 and UIStyle.GamepadUI.isPad() then
                    task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                        if u4097 and b.Visible then
                            GuiService.SelectedObject = b
                        end
                    end)
                    return
                end
            end

            return
        end

        u4109 = "choice"
        u2138()

        local KEEP = u1862.KEEP

        if KEEP then
            local b_2 = KEEP.b

            if b_2 and u4097 and UIStyle.GamepadUI.isPad() then
                task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_2 (val), GuiService (upval)
                    if u4097 and b_2.Visible then
                        GuiService.SelectedObject = b_2
                    end
                end)
            end
        end
    end

    TextButton_2.Activated:Connect(function() -- Line: 2051; upvalues: u4109 (ref), shut (val)
        local v1 = true

        if u4109 ~= "roll" then
            v1 = true

            if u4109 ~= "reveal" then
                v1 = u4109 == "wait"
            end
        end

        if not v1 then
            shut(true)
        end
    end)

    local function enter(a1)
        -- Line: 2057
        -- upvalues: TraitStage (val), u4103 (ref), u4106 (ref), u4142 (ref), borrow (val), __G (val), Frame (val)
        -- upvalues: u3886 (val), ScrollingFrame (val), ScreenGui_2 (val), fit (val), aim (val), enterAll (val)
        -- upvalues: UIStyle (val), u3581 (val), u1862 (val), TextButton_2 (val), goBack (val), TweenService (val)
        -- upvalues: u4177 (val)
        -- types: a1: boolean
        local success, err = pcall(
            TraitStage.open,
            {menu = not a1, calm = u4103, lite = u4106}
        )

        if not success then
            warn("Character: no set: " .. tostring(err))

            Frame.BackgroundTransparency = 0.08
        else
            u4142 = err

            if not a1 then
                local MenuStage = __G.MenuStage

                if MenuStage then
                    MenuStage.hide(true)

                    function MenuStage.cam() -- Line: 2067; upvalues: u4142 (upval)
                        local v1 = u4142
                        local CurrentCamera = workspace.CurrentCamera

                        if v1 then
                            return v1.view()
                        end

                        return CurrentCamera.CFrame, CurrentCamera.FieldOfView
                    end
                end
            else
                borrow()
            end
        end

        for i, j in u3886 do
            j.open = true
        end

        ScrollingFrame.CanvasPosition = Vector2.zero
        ScreenGui_2.Enabled = true

        fit()
        aim(true)
        enterAll()

        if u4142 then
            u4142.step(0)
        end

        UIStyle.panelOpen(
            true,
            "character",
            u3581,
            function() -- Line: 2092; upvalues: u1862 (upval), TextButton_2 (upval)
                for i, j in {"KEEPIT", "KEEP", "STOP", "PACKBACK", "PICKBACK", "SPIN"} do
                    if u1862[j].b.Visible then
                        return u1862[j].b
                    end
                end

                return TextButton_2
            end,
            nil,
            goBack
        )

        TweenService:Create(
            u4177,
            TweenInfo.new(0.3),
            {BackgroundTransparency = 1}
        ):Play()
    end

    local function open(a1, a2)
        -- Line: 2102
        -- upvalues: u4097 (ref), allowed (val), LocalPlayer (val), UIStyle (val), u4100 (ref), u2778 (ref), u4118 (ref)
        -- upvalues: u4103 (ref), GuiService (val), u4106 (ref), FXBudget (val), u4109 (ref), u2149 (ref), u2155 (ref)
        -- upvalues: TextButton (val), ScreenGui (val), u4177 (val), TweenService (val), enter (val), u2777 (val)
        -- upvalues: RunService (val), step (val), shut (val), u2779 (val), Keybinds (val), ContextActionService (val)
        -- upvalues: u4055 (val), u4094 (ref), u2138 (ref), u1862 (val)
        -- types: a1: userdata?, a2: function?
        if not u4097 and allowed() then
            local u11 = LocalPlayer:GetAttribute("InMenu") ~= true

            if u11 and UIStyle.GamepadUI.anyOpen() then
                return false
            end

            u4097 = true
            u4100 = u11
            u2778 = a2
            u4118 = u4118 + 1
            local u24 = u4118
            local ReducedMotionEnabled = true

            if LocalPlayer:GetAttribute("ReduceFlashing") ~= true then
                ReducedMotionEnabled = GuiService.ReducedMotionEnabled
            end

            u4103 = ReducedMotionEnabled
            u4106 = FXBudget.reduced()
            u4109 = "idle"
            u2149 = nil
            u2155 = ""
            TextButton.Visible = true
            ScreenGui.Enabled = true
            u4177.BackgroundTransparency = 1

            TweenService:Create(
                u4177,
                TweenInfo.new(0.12),
                {BackgroundTransparency = 0}
            ):Play()

            task.delay(
                0.14,
                function() -- Line: 2119; upvalues: u4118 (upval), u24 (val), enter (upval), u11 (val)
                    if u4118 == u24 then
                        enter(u11)
                    end
                end
            )

            table.insert(u2777, (RunService.RenderStepped:Connect(step)))

            local function check()
                -- Line: 2125
                -- upvalues: allowed (upval), u4100 (upval), LocalPlayer (upval), shut (upval)
                if not allowed() then
                    shut(false)
                else
                    local v1 = u4100

                    if v1 == (LocalPlayer:GetAttribute("InMenu") == true) then
                        shut(false)
                    end
                end
            end

            local v1 = {"InMenu", "Loading", "Transition", "Rejoin", "DroppingIn"}

            for i, j in v1 do
                table.insert(u2777, ((LocalPlayer:GetAttributeChangedSignal(j)):Connect(check)))
            end

            table.insert(
                u2777,
                (LocalPlayer.CharacterAdded:Connect(function() -- Line: 2133; upvalues: shut (upval)
                    shut(false)
                end))
            )

            if a1 then
                table.insert(
                    u2777,
                    (a1.AncestryChanged:Connect(function()
                        -- Line: 2137
                        -- upvalues: a1 (val), LocalPlayer (upval), shut (upval)
                        if not a1:IsDescendantOf(LocalPlayer) then
                            shut(false)
                        end
                    end))
                )
            end

            if u11 then
                local v2
                local Character = LocalPlayer.Character

                for k, n in u2779 do
                    table.insert(u2777, ((Character:GetAttributeChangedSignal(n)):Connect(check)))
                end

                table.insert(u2777, ((Character:GetAttributeChangedSignal("InCombat")):Connect(check)))

                local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                table.insert(u2777, (Humanoid.Died:Connect(check)))

                local Health = Humanoid.Health
                table.insert(
                    u2777,
                    ((Humanoid:GetPropertyChangedSignal("Health")):Connect(function()
                        -- Line: 2152
                        -- upvalues: Humanoid (val), Health (ref), shut (upval)
                        if Humanoid.Health < Health - 3 then
                            shut(false)
                        end

                        Health = Humanoid.Health
                    end))
                )

                v1 = {}

                for m, i5 in Keybinds.list() do
                    v2 = Keybinds.get(i5.id)

                    if i5.id ~= "character"
                        and not i5.admin
                        and i5.scope ~= "vehicle"
                        and v2 ~= Enum.KeyCode.Unknown
                        and v2 ~= Keybinds.get("character")
                        and not Keybinds.MOUSE[v2]
                        and not table.find(v1, v2) then
                        table.insert(v1, v2)
                    end
                end

                v2 = Enum.ContextActionPriority.High.Value + 140
                local v3 = table.unpack(v1)

                ContextActionService:BindActionAtPriority(
                    "CharacterKeys",
                    function(a1, a2) -- Line: 2167
                        if a2 == Enum.UserInputState.Begin then
                            return Enum.ContextActionResult.Sink
                        end

                        return Enum.ContextActionResult.Pass
                    end,
                    false,
                    v2,
                    v3
                )
            end

            u4055:FireServer("state")

            local v4 = u4094

            if v4 and v4.result then
                u2149 = v4.result
                u4109 = "choice"

                u2138()

                local KEEP = u1862.KEEP

                if KEEP then
                    local b = KEEP.b

                    if b and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                            if u4097 and b.Visible then
                                GuiService.SelectedObject = b
                            end
                        end)
                    end
                end
            end

            return true
        end

        return false
    end

    __G.OpenCharacter = open

    u4055.OnClientEvent:Connect(function(a1, a2, a3, a4)
        -- Line: 2180
        -- upvalues: u4094 (ref), u4097 (ref), prices (val), u4109 (ref), u2149 (ref), u2138 (ref), u1862 (val)
        -- upvalues: UIStyle (val), GuiService (val), byId (val), u2468 (ref), start (val), u2157 (ref), u4118 (ref)
        -- upvalues: u2347 (ref), u2151 (ref), u2150 (ref), u2155 (ref), u2156 (ref), __G (val)
        local v1, v2

        if a1 == "state" then
            v1 = a2

            if not u4097 then
                return
            end

            if v1 and v1.paidSlots then
                prices()
            end

            if v1 and not v1.autoOn and u4109 ~= "auto" then
                v2 = true

                if u4109 ~= "roll" then
                    v2 = true

                    if u4109 ~= "reveal" then
                        v2 = u4109 == "wait"
                    end
                end

                if not v2 and v1.result and u2149 ~= v1.result then
                    u2149 = v1.result
                    u4109 = "choice"

                    u2138()

                    local KEEP = u1862.KEEP

                    if KEEP then
                        local b = KEEP.b

                        if b and u4097 and UIStyle.GamepadUI.isPad() then
                            task.defer(function() -- Line: 748; upvalues: u4097 (upval), b (val), GuiService (upval)
                                if u4097 and b.Visible then
                                    GuiService.SelectedObject = b
                                end
                            end)
                        end
                    end

                    return
                end
            end

            if u4109 == "wait" and v1 and not v1.result and u2149 then
                u2149 = nil
                u4109 = "idle"

                u2138()

                local SPIN = u1862.SPIN

                if SPIN then
                    local b_2 = SPIN.b

                    if b_2 and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_2 (val), GuiService (upval)
                            if u4097 and b_2.Visible then
                                GuiService.SelectedObject = b_2
                            end
                        end)
                    end
                end

                return
            end

            if u4109 == "wait" and v1 and v1.result and u2149 then
                u4109 = "choice"
                u2138()

                local KEEP_2 = u1862.KEEP

                if KEEP_2 then
                    local b_3 = KEEP_2.b

                    if b_3 and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_3 (val), GuiService (upval)
                            if u4097 and b_3.Visible then
                                GuiService.SelectedObject = b_3
                            end
                        end)
                    end
                end

                return
            end

            if u4109 ~= "choice" and u4109 ~= "sure" and u4109 ~= "pick" then
                u2138()
                return
            end

            if v1 and not v1.result then
                u2149 = nil
                u4109 = "idle"

                u2138()

                local SPIN_2 = u1862.SPIN

                if SPIN_2 then
                    local b_4 = SPIN_2.b

                    if b_4 and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_4 (val), GuiService (upval)
                            if u4097 and b_4.Visible then
                                GuiService.SelectedObject = b_4
                            end
                        end)
                    end
                end

                return
            end

            u2138()

            return
        end

        if a1 == "spun" and type(a2) == "string" and byId[a2] then
            v1 = u4094

            if v1 then
                v1.spins = a3
                v1.result = a2
            end

            if not u4097 then
                return
            end

            u2468 = u2468 + 1
            u2149 = nil

            if a4 ~= true then
                u4109 = "roll"
            end

            start(a2, a4 == true)
            u2138()

            return
        end

        if a1 ~= "auto" then
            if a1 == "sure" then
                if u4097 and u2149 then
                    u2151 = a2
                    u2150 = if type(a4) ~= "number" then u2150 else a4
                    u4109 = "sure"

                    u2138()

                    local KEEPIT = u1862.KEEPIT

                    if KEEPIT then
                        local b_7 = KEEPIT.b

                        if b_7 and u4097 and UIStyle.GamepadUI.isPad() then
                            task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_7 (val), GuiService (upval)
                                if u4097 and b_7.Visible then
                                    GuiService.SelectedObject = b_7
                                end
                            end)
                            return
                        end
                    end
                end

                return
            end

            if a1 == "no" and type(a2) == "string" then
                if u4097 then
                    if u4109 == "wait" then
                        u4109 = if not u2149 then "idle" else "choice"
                    end

                    v1 = os.clock()
                    u2155 = a2
                    u2156 = v1

                    u2138()
                    task.delay(5.1, u2138)

                    return
                end

                if type(__G.ShowToast) == "function" then
                    __G.ShowToast(a2)
                end
            end

            return
        end

        u2157 = a2 == true

        if a2 ~= true and u4097 and u4109 == "auto" then
            v1 = u4118

            while u2347 do
                if u4118 ~= v1 then
                    break
                end

                task.wait()
            end

            if u4118 == v1 and u4109 == "auto" then
                v2 = u4094

                if v2 and v2.result then
                    u2149 = v2.result
                    u4109 = "choice"

                    u2138()

                    local KEEP_3 = u1862.KEEP

                    if KEEP_3 then
                        local b_5 = KEEP_3.b

                        if b_5 and u4097 and UIStyle.GamepadUI.isPad() then
                            task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_5 (val), GuiService (upval)
                                if u4097 and b_5.Visible then
                                    GuiService.SelectedObject = b_5
                                end
                            end)
                            return
                        end
                    end

                    return
                end

                u4109 = "idle"
                u2138()

                local SPIN_3 = u1862.SPIN

                if SPIN_3 then
                    local b_6 = SPIN_3.b

                    if b_6 and u4097 and UIStyle.GamepadUI.isPad() then
                        task.defer(function() -- Line: 748; upvalues: u4097 (upval), b_6 (val), GuiService (upval)
                            if u4097 and b_6.Visible then
                                GuiService.SelectedObject = b_6
                            end
                        end)
                    end
                end
            end
        end
    end)

    Keybinds.bind(
        "CharacterToggle",
        "character",
        function(a1, a2)
            -- Line: 2257
            -- upvalues: u4097 (ref), u4100 (ref), u4109 (ref), u2138 (ref), u1862 (val), UIStyle (val)
            -- upvalues: GuiService (val), shut (val), LocalPlayer (val), open (val)
            if a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            if not u4097 then
                if LocalPlayer:GetAttribute("InMenu") ~= true and open(nil, nil) then
                    return Enum.ContextActionResult.Sink
                end

                return Enum.ContextActionResult.Pass
            end

            if u4100 then
                local v1 = true

                if u4109 ~= "roll" then
                    v1 = true

                    if u4109 ~= "reveal" then
                        v1 = u4109 == "wait"
                    end
                end

                if not v1 then
                    if u4109 == "sure" or u4109 == "pick" then
                        u4109 = "choice"
                        u2138()

                        local KEEP = u1862.KEEP

                        if KEEP then
                            local b_2 = KEEP.b

                            if b_2 and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b_2 (val), GuiService (upval)
                                    if u4097 and b_2.Visible then
                                        GuiService.SelectedObject = b_2
                                    end
                                end)
                            end
                        end
                    elseif u4109 ~= "packs" then
                        shut(true)
                    else
                        u4109 = "idle"
                        u2138()

                        local SPIN = u1862.SPIN

                        if SPIN then
                            local b = SPIN.b

                            if b and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b (val), GuiService (upval)
                                    if u4097 and b.Visible then
                                        GuiService.SelectedObject = b
                                    end
                                end)
                            end
                        end
                    end
                end
            end

            return Enum.ContextActionResult.Sink
        end
    )

    task.delay(
        6,
        function() -- Line: 2270; upvalues: ContentProvider (val), u4180 (val), u3886 (val)
            pcall(
                ContentProvider.PreloadAsync,
                ContentProvider,
                {u4180, u3886[1].tiles[1].img}
            )
        end
    )

    if RunService:IsStudio() then
        __real_registers[51] = Instance.new("BindableFunction")
        __real_registers[51].Name = "Test"

        __real_registers[51].OnInvoke = function(a1, a2)
            -- Line: 2278
            -- upvalues: open (val), shut (val), u4109 (ref), u2138 (ref), u1862 (val), u4097 (ref), UIStyle (val)
            -- upvalues: GuiService (val), byId (val), u946 (ref), u1877 (ref), u1433 (ref), u2149 (ref), u1922 (val)
            -- upvalues: UIScale (val), u3824 (val), u4148 (ref), u4142 (ref), u3581 (val)
            -- types: a1: string
            local Parent, Text_3, buttons, v1, v2, v3, v4, v5

            if a1 == "open" then
                open(nil, nil)
            elseif a1 == "close" then
                shut(true)
            elseif a1 == "back" then
                v2 = true

                if u4109 ~= "roll" then
                    v2 = true

                    if u4109 ~= "reveal" then
                        v2 = u4109 == "wait"
                    end
                end

                if not v2 then
                    if u4109 == "sure" or u4109 == "pick" then
                        u4109 = "choice"
                        u2138()

                        local KEEP = u1862.KEEP

                        if KEEP then
                            local b_2 = KEEP.b

                            if b_2 and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b_2 (val), GuiService (upval)
                                    if u4097 and b_2.Visible then
                                        GuiService.SelectedObject = b_2
                                    end
                                end)
                            end
                        end
                    elseif u4109 ~= "packs" then
                        shut(true)
                    else
                        u4109 = "idle"
                        u2138()

                        local SPIN = u1862.SPIN

                        if SPIN then
                            local b = SPIN.b

                            if b and u4097 and UIStyle.GamepadUI.isPad() then
                                task.defer(function()
                                    -- Line: 748
                                    -- upvalues: u4097 (upval), b (val), GuiService (upval)
                                    if u4097 and b.Visible then
                                        GuiService.SelectedObject = b
                                    end
                                end)
                            end
                        end
                    end
                end
            elseif a1 ~= "show" or type(a2) ~= "string" then
                if a1 == "press" and type(a2) == "string" then
                    u1877 = true
                    v2 = tonumber((string.match(a2, "^Slot(%d)$")))
                    v3 = u1862[a2]

                    if v2 then
                        u1433(v2)
                    elseif v3 and v3.b.Visible and v3.armAt <= (os.clock()) then
                        v3.fn()
                    end

                    u1877 = false
                end
            elseif byId[a2] then
                u946(a2)
            elseif a1 == "press" and type(a2) == "string" then
                u1877 = true
                v2 = tonumber((string.match(a2, "^Slot(%d)$")))
                v3 = u1862[a2]

                if v2 then
                    u1433(v2)
                elseif v3 and v3.b.Visible and v3.armAt <= (os.clock()) then
                    v3.fn()
                end

                u1877 = false
            end

            v2 = {}
            v2.open = u4097
            v2.mode = u4109
            v2.offered = u2149
            v2.note = u1922.Text
            v2.scale = UIScale.Scale
            v2.name = u3824.name.Text
            v2.preview = u4148
            v2.playing = if not u4142 then nil else u4142.playing()
            v3 = false

            if u4142 ~= nil then
                v3 = u4142.ready()
            end

            v2.ready = v3
            v2.buttons = {}
            v2.cut = {}
            v2.small = {}
            local v6 = nil
            local v7 = nil

            for i, j in u1862, v6, v7 do
                if j.b.Visible then
                    buttons = v2.buttons
                    v5 = {}
                    Text_3 = j.l.Text
                    v5.text = Text_3
                        .. (if j.sub.Text == "" then "" else "\n" .. j.sub.Text)
                    v1 = os.clock()
                    v5.armed = j.armAt <= v1
                    v5.h = j.b.AbsoluteSize.Y
                    buttons[i] = v5
                end
            end

            for k, n in u3581:GetDescendants() do
                if n:IsA("TextLabel") then
                    if n.Text ~= "" then
                        v4 = true
                        Parent = n

                        while Parent do
                            if Parent == u3581 then
                                break
                            end

                            v4 = v4 and (not Parent:IsA("GuiObject") or Parent.Visible)
                            Parent = Parent.Parent
                        end

                        if v4 and not n.TextFits then
                            table.insert(v2.cut, n.Text)
                        end

                        if v4 and n.TextSize * UIScale.Scale < 11.5 then
                            table.insert(v2.small, n.Text)
                        end
                    end
                elseif n:IsA("TextButton") and n.Text ~= "" then
                    v4 = true
                    Parent = n

                    while Parent do
                        if Parent == u3581 then
                            break
                        end

                        v4 = v4 and (not Parent:IsA("GuiObject") or Parent.Visible)
                        Parent = Parent.Parent
                    end

                    if v4 and not n.TextFits then
                        table.insert(v2.cut, n.Text)
                    end

                    if v4 and n.TextSize * UIScale.Scale < 11.5 then
                        table.insert(v2.small, n.Text)
                    end
                end
            end

            return v2
        end

        __real_registers[51].Parent = ScreenGui_2
    end
end