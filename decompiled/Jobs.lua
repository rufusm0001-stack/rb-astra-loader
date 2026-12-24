-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Jobs
-- Decompile time: 21.17 ms

local Frame_3, Frame_4, Frame_5, Frame_6, Medium_3, SemiBold_2, SemiBold_3, TextButton_3, color, desc, name, setOpen,
    v1, v2, v3, v4
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Jobs = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Jobs"))
local UIStyle = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("UIStyle"))
local Bounty = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Bounty"))
local Names = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Names"))
local PassInfo = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("PassInfo"))
local Lineage = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Lineage"))
local Teams = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Teams"))
local LocalPlayer = Players.LocalPlayer
local Jobs_2 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Jobs")
local Nations = ReplicatedStorage:WaitForChild("Nations")
local u762 = Color3.new(1, 1, 1)
local u853 = Color3.fromRGB(8, 8, 10)
local u857 = Color3.fromRGB(150, 150, 156)
local v5 = Color3.fromRGB(96, 96, 102)
local u862 = Color3.fromRGB(214, 182, 136)

local function toast(a1) -- Line: 42; types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(a1)
    end
end

Jobs_2.OnClientEvent:Connect(function(a1, a2) -- Line: 48; types: a1: string
    if a1 == "toast" then
        local ShowToast = _G.ShowToast

        if ShowToast then
            ShowToast(a2)
        end
    end
end)

local function font(a1) -- Line: 54
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local function spaced(a1) -- Line: 57; types: a1: string
    return (string.gsub(string.upper(a1), "(.)", "%1 ")):sub(1, -2)
end

local function label(a1, a2, a3, a4, a5) -- Line: 60; types: a1: userdata, a2: string, a4: number, a5: userdata
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", a3)
    TextLabel.Text = a2
    TextLabel.TextColor3 = a5
    TextLabel.TextSize = a4
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Parent = a1

    return TextLabel
end

local function rootPart() -- Line: 73; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JobBoard"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 30
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = u853
Frame.BackgroundTransparency = 1
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
local UIGradient = Instance.new("UIGradient")
UIGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.6),
    NumberSequenceKeypoint.new(0.5, 0.15),
    (NumberSequenceKeypoint.new(1, 0.6)),
})
UIGradient.Parent = Frame
local TextButton_2 = Instance.new("TextButton")
TextButton_2.BackgroundTransparency = 1
TextButton_2.Text = ""
TextButton_2.Size = UDim2.fromOffset(0, 0)
TextButton_2.Modal = true
TextButton_2.Parent = ScreenGui
local CanvasGroup = Instance.new("CanvasGroup")
CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
CanvasGroup.Position = UDim2.fromScale(0.5, 0.5)
CanvasGroup.Size = UDim2.fromOffset(720, 600)
CanvasGroup.BackgroundColor3 = u853
CanvasGroup.BackgroundTransparency = 0.12
CanvasGroup.BorderSizePixel = 0
CanvasGroup.Parent = ScreenGui
local v6 = Instance.new("UICorner", CanvasGroup)
v6.CornerRadius = UDim.new(0, 4)
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = u762
UIStroke.Transparency = 0.78
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Parent = CanvasGroup
local UIScale = Instance.new("UIScale")
UIScale.Parent = CanvasGroup
local v7 = (string.gsub(string.upper("Your work"), "(.)", "%1 ")):sub(1, -2)
local Medium = Enum.FontWeight.Medium
local u885 = Instance.new("TextLabel")
u885.BackgroundTransparency = 1
u885.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
u885.Text = v7
u885.TextColor3 = u857
u885.TextSize = 11
u885.TextXAlignment = Enum.TextXAlignment.Left
u885.TextYAlignment = Enum.TextYAlignment.Center
u885.Parent = CanvasGroup
u885.Position = UDim2.fromOffset(36, 26)
u885.Size = UDim2.fromOffset(300, 14)
local v8 = (string.gsub(string.upper("Job Board"), "(.)", "%1 ")):sub(1, -2)
local SemiBold = Enum.FontWeight.SemiBold
v7 = Instance.new("TextLabel")
v7.BackgroundTransparency = 1
v7.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
v7.Text = v8
v7.TextColor3 = u762
v7.TextSize = 24
v7.TextXAlignment = Enum.TextXAlignment.Left
v7.TextYAlignment = Enum.TextYAlignment.Center
v7.Parent = CanvasGroup
v7.Position = UDim2.fromOffset(36, 42)
v7.Size = UDim2.fromOffset(500, 30)
local TextButton = Instance.new("TextButton")
TextButton.AnchorPoint = Vector2.new(1, 0)
TextButton.Position = UDim2.new(1, -24, 0, 26)
TextButton.Size = UDim2.fromOffset(40, 40)
TextButton.BackgroundTransparency = 1
TextButton.Text = ""
TextButton.Parent = CanvasGroup

for i, j in {45, -45} do
    Frame_6 = Instance.new("Frame")
    Frame_6.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_6.Position = UDim2.fromScale(0.5, 0.5)
    Frame_6.Size = UDim2.fromOffset(20, 2)
    Frame_6.Rotation = j
    Frame_6.BackgroundColor3 = u762
    Frame_6.BorderSizePixel = 0
    Frame_6.Parent = TextButton
end

local UIStroke_2 = Instance.new("UIStroke")
UIStroke_2.Color = u762
UIStroke_2.Transparency = 0.7
UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_2.Parent = TextButton
local v9 = Instance.new("UICorner", TextButton)
v9.CornerRadius = UDim.new(0, 2)
local Frame_2 = Instance.new("Frame")
Frame_2.Position = UDim2.fromOffset(36, 90)
Frame_2.Size = UDim2.new(1, -72, 0, 1)
Frame_2.BackgroundColor3 = u762
Frame_2.BackgroundTransparency = 0.85
Frame_2.BorderSizePixel = 0
Frame_2.Parent = CanvasGroup
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Position = UDim2.fromOffset(36, 98)
ScrollingFrame.Size = UDim2.new(1, -60, 1, -150)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 3
ScrollingFrame.ScrollBarImageColor3 = u762
ScrollingFrame.ScrollBarImageTransparency = 0.6
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.Selectable = false
ScrollingFrame.Parent = CanvasGroup
local UIPadding = Instance.new("UIPadding")
local v10 = UDim.new(0, 2)
local v11 = UDim.new(0, 2)
local v12 = UDim.new(0, 2)
UIPadding.PaddingLeft = v10
UIPadding.PaddingTop = v11
UIPadding.PaddingRight = v12
UIPadding.Parent = ScrollingFrame
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame
local Medium_2 = Enum.FontWeight.Medium
v11 = if not UIStyle.isTouch() then 12 else 14
v9 = Instance.new("TextLabel")
v9.BackgroundTransparency = 1
v9.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium_2)
v9.Text = "Your job lasts this life. You can switch once every 3 minutes."
v9.TextColor3 = v5
v9.TextSize = v11
v9.TextXAlignment = Enum.TextXAlignment.Left
v9.TextYAlignment = Enum.TextYAlignment.Center
v9.Parent = CanvasGroup
v9.Position = UDim2.new(0, 36, 1, -42)
v9.Size = UDim2.new(1, -72, 0, 20)
local u788 = {}
v11 = nil
v12 = nil

for k, n in Jobs.ORDER, v11, v12 do
    v5 = Jobs.def[n]
    Frame_3 = Instance.new("Frame")
    Frame_3.BackgroundTransparency = 1
    Frame_3.Size = UDim2.new(1, -8, 0, 74)
    Frame_3.LayoutOrder = k
    Frame_3.Parent = ScrollingFrame
    Frame_4 = Instance.new("Frame")
    Frame_4.AnchorPoint = Vector2.new(0, 1)
    Frame_4.Position = UDim2.fromScale(0, 1)
    Frame_4.Size = UDim2.new(1, 0, 0, 1)
    Frame_4.BackgroundColor3 = u762
    Frame_4.BackgroundTransparency = 0.92
    Frame_4.BorderSizePixel = 0
    Frame_4.Parent = Frame_3
    Frame_5 = Instance.new("Frame")
    Frame_5.Position = UDim2.fromOffset(0, 14)
    Frame_5.Size = UDim2.fromOffset(3, 46)
    Frame_5.BackgroundColor3 = v5.color
    Frame_5.BorderSizePixel = 0
    Frame_5.Parent = Frame_3
    name = v5.name
    SemiBold_2 = Enum.FontWeight.SemiBold
    color = v5.color
    v2 = Instance.new("TextLabel")
    v2.BackgroundTransparency = 1
    v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold_2)
    v2.Text = name
    v2.TextColor3 = color
    v2.TextSize = 17
    v2.TextXAlignment = Enum.TextXAlignment.Left
    v2.TextYAlignment = Enum.TextYAlignment.Center
    v2.Parent = Frame_3
    v2.Position = UDim2.fromOffset(18, 12)
    v2.Size = UDim2.fromOffset(420, 22)
    desc = v5.desc
    Medium_3 = Enum.FontWeight.Medium
    v4 = if not UIStyle.isTouch() then 12 else 14
    v2 = Instance.new("TextLabel")
    v2.BackgroundTransparency = 1
    v2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium_3)
    v2.Text = desc
    v2.TextColor3 = u857
    v2.TextSize = v4
    v2.TextXAlignment = Enum.TextXAlignment.Left
    v2.TextYAlignment = Enum.TextYAlignment.Center
    v2.Parent = Frame_3
    v2.Position = UDim2.fromOffset(18, 34)
    v2.Size = UDim2.fromOffset(470, 32)
    v2.TextWrapped = true
    v2.TextYAlignment = Enum.TextYAlignment.Top
    TextButton_3 = Instance.new("TextButton")
    TextButton_3.AutoButtonColor = false
    TextButton_3.AnchorPoint = Vector2.new(1, 0.5)
    TextButton_3.Position = UDim2.new(1, -8, 0.5, 0)
    v3 = if not UIStyle.isTouch() then
        UDim2.fromOffset(128, 38)
    else
        UDim2.fromOffset(140, 54)
    TextButton_3.Size = v3
    SemiBold_3 = Enum.FontWeight.SemiBold
    TextButton_3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold_3)
    TextButton_3.TextSize = if not UIStyle.isTouch() then 13 else 15
    TextButton_3.Parent = Frame_3
    v3 = Instance.new("UICorner", TextButton_3)
    v3.CornerRadius = UDim.new(0, 2)
    v1 = Instance.new("UIStroke")
    v1.Color = u762
    v1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v1.Parent = TextButton_3

    TextButton_3.Activated:Connect(function()
        -- Line: 233
        -- upvalues: Jobs (val), LocalPlayer (val), n (val), Jobs_2 (val)
        if (Jobs.of(LocalPlayer)) ~= n then
            Jobs_2:FireServer("take", n)
        end
    end)

    table.insert(
        u788,
        {key = n, button = TextButton_3, bstroke = v1, mark = Frame_5}
    )
end

local function waitLeft() -- Line: 242; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("JobReadyAt")

    if type(Attribute) == "number" then
        return (math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow())))))
    end

    return 0
end

local function refresh()
    -- Line: 247
    -- upvalues: Jobs (val), LocalPlayer (val), u788 (val), u762 (val), u857 (val), u853 (val)
    local button, v1, v2, v3
    local v4 = Jobs.of(LocalPlayer)
    local Attribute = LocalPlayer:GetAttribute("JobReadyAt")
    local v5 = if type(Attribute) ~= "number" then
        0
    else
        math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow()))))
    local v6 = nil
    local v7 = nil

    for i, j in u788, v6, v7 do
        v3 = not (j.key == v4) and v5 > 0
        button = j.button
        v1 = if v2 then
            (string.gsub(string.upper("Current"), "(.)", "%1 ")):sub(1, -2)
        else
            if not v3 then
                (string.gsub(string.upper("Take job"), "(.)", "%1 ")):sub(1, -2)
            else
                string.format("%d:%02d", v5 // 60, v5 % 60)
        button.Text = v1
        j.button.BackgroundColor3 = u762
        v1 = if v2 then 1 else if not v3 then 0 else 1
        j.button.BackgroundTransparency = v1
        v1 = if not v2 then if not v3 then u853 else u857 else u762
        j.button.TextColor3 = v1
        v1 = if not v2 then if not v3 then 1 else 0.8 else 0.5
        j.bstroke.Transparency = v1
    end
end

;(LocalPlayer:GetAttributeChangedSignal("Job")):Connect(refresh)
;(LocalPlayer:GetAttributeChangedSignal("JobReadyAt")):Connect(refresh)

local u460 = false
local u461 = nil

local function fit()
    -- Line: 266
    -- upvalues: UIStyle (val), UIScale (val), CanvasGroup (val), TextButton (val), u885 (val)
    local v1, v2 = UIStyle.fitTall(720, 600, 0.85)
    UIScale.Scale = v1
    CanvasGroup.Size = UDim2.fromOffset(720, v2)
    v2 = if not UIStyle.isTouch() then 40 else UIStyle.minHit(UIScale.Scale) + 4
    TextButton.Size = UDim2.fromOffset(v2, v2)
    TextButton.Position = UDim2.new(1, -16, 0, 12)
    u885.TextSize = if not UIStyle.isTouch() then 11 else 15
end

function setOpen(a1)
    -- Line: 278
    -- upvalues: u460 (ref), fit (val), UIStyle (val), CanvasGroup (val), refresh (val), LocalPlayer (val), u461 (ref)
    -- upvalues: ScreenGui (val), Frame (val), TweenService (val), ContextActionService (val), setOpen (val)
    -- types: a1: boolean
    if a1 == u460 then
        return
    end

    u460 = a1

    if not a1 then
        UIStyle.panelOpen(false, "jobs")
        ContextActionService:UnbindAction("JobsClose")

        local v1 = TweenService:Create(
            CanvasGroup,
            TweenInfo.new(0.15),
            {GroupTransparency = 1}
        )
        v1:Play()

        TweenService:Create(
            Frame,
            TweenInfo.new(0.15),
            {BackgroundTransparency = 1}
        ):Play()

        v1.Completed:Once(function() -- Line: 308; upvalues: u460 (upval), ScreenGui (upval)
            if not u460 then
                ScreenGui.Enabled = false
            end
        end)

        return
    end

    fit()
    UIStyle.panelOpen(true, "jobs", CanvasGroup)
    refresh()

    local Character = LocalPlayer.Character
    u461 = UIStyle.GamepadUI.spot(Character and Character:FindFirstChild("HumanoidRootPart"))
    ScreenGui.Enabled = true
    CanvasGroup.GroupTransparency = 1
    CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 14)
    Frame.BackgroundTransparency = 1

    TweenService:Create(
        CanvasGroup,
        TweenInfo.new(0.22, Enum.EasingStyle.Quint),
        {GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5)}
    ):Play()

    Frame.BackgroundTransparency = 1
    local Backspace = Enum.KeyCode.Backspace
    local ButtonB = Enum.KeyCode.ButtonB

    ContextActionService:BindAction(
        "JobsClose",
        function(a1, a2) -- Line: 295; upvalues: setOpen (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass
            end

            setOpen(false)

            return Enum.ContextActionResult.Sink
        end,
        false,
        Backspace,
        ButtonB
    )
end

TextButton.Activated:Connect(function() -- Line: 316; upvalues: setOpen (val)
    setOpen(false)
end)

UIStyle.tapOutside(
    ScreenGui,
    function() -- Line: 319; upvalues: setOpen (val)
        setOpen(false)
    end,
    CanvasGroup
)

local __G = _G

function __G.OpenJobs() -- Line: 323; upvalues: u460 (ref), UIStyle (val), setOpen (val)
    if u460 and UIStyle.GamepadUI.isPad() then
        return
    end

    setOpen(not u460)
end

local u496 = 5.28 * require(ReplicatedStorage.Shared:WaitForChild("SpeedsterAnim")).SIZE - 3
local u502 = Color3.fromRGB(255, 38, 38)
local u507 = Color3.fromRGB(200, 200, 206)
local u508 = {}

local function plateLabel(a1, a2, a3, a4, a5)
    -- Line: 352
    -- upvalues: u853 (val)
    -- types: a1: userdata, a2: number, a4: number, a5: userdata
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", a3)
    TextLabel.TextColor3 = a5
    TextLabel.TextSize = a4
    TextLabel.TextStrokeColor3 = u853
    TextLabel.TextStrokeTransparency = 0.55
    TextLabel.Size = UDim2.new(1, 0, 0, a4 + 3)
    TextLabel.LayoutOrder = a2
    TextLabel.Parent = a1

    return TextLabel
end

local function nationOf(a1) -- Line: 366; upvalues: Nations (val); types: a1: userdata
    local Attribute = a1:GetAttribute("Nation")

    if type(Attribute) == "number" then
        return (Nations:FindFirstChild((tostring(Attribute))))
    end

    return nil
end

local function fill(a1, a2)
    -- Line: 371
    -- upvalues: Nations (val), Teams (val), Names (val), u762 (val), PassInfo (val), Lineage (val), Jobs (val)
    -- types: a1: userdata, a2: table
    local v1, v2, v3
    local Attribute = a1:GetAttribute("Nation")
    local v4 = if type(Attribute) ~= "number" then
        nil
    else
        Nations:FindFirstChild((tostring(Attribute)))
    local Attribute_2 = v4 and v4:GetAttribute("Name")

    if type(Attribute_2) ~= "string" or Attribute_2 == "" then
        v1 = Teams.isNomad(a1)
        a2.civ.Visible = v1
        a2.civ.Text = if not v1 then "" else Teams.NOMAD
    else
        a2.civ.Visible = true
        local civ = a2.civ
        v2 = if not v4 then
            if not v4 then
                "Civilization: " .. Attribute_2
            else
                if (v4:GetAttribute("HeirId")) ~= a1.UserId then
                    "Civilization: " .. Attribute_2
                else
                    "Heir of " .. Attribute_2
        else
            if (v4:GetAttribute("LeaderId")) == a1.UserId then
                "Leader of " .. Attribute_2
            else
                if not v4 then
                    "Civilization: " .. Attribute_2
                else
                    if (v4:GetAttribute("HeirId")) ~= a1.UserId then
                        "Civilization: " .. Attribute_2
                    else
                        "Heir of " .. Attribute_2
        civ.Text = v2
    end

    a2.name.Text = Names.of(a1)
    v1 = a1:GetAttribute("NameTint")
    local Attribute_5 = a1:GetAttribute("Title")
    a2.name.TextColor3 = if typeof(v1) ~= "Color3" then u762 else v1
    local creator = a2.creator

    if PassInfo.CREATORS[a1.UserId] == true then
        v3 = a1:GetAttribute("HideCreatorTitle") ~= true
    else
        v3 = false

        if a1:GetAttribute("Creator") == true then
            v3 = a1:GetAttribute("HideCreatorTitle") ~= true
        end
    end

    creator.Visible = v3
    a2.title.Visible = type(Attribute_5) == "string"
    a2.title.Text = if type(Attribute_5) ~= "string" then
        ""
    else
        (string.gsub(string.upper(Attribute_5), "(.)", "%1 ")):sub(1, -2)
    local char = a2.char
    v1 = char and Lineage.plateText(char)
    a2.age.Visible = v1 ~= nil
    a2.age.Text = v1 or ""
    v1 = char and Lineage.ageOf(char)
    a2.nextAt = char and v1 and Lineage.whenAge(char, math.floor(v1) + 1) or (1 / 0)
    v2 = Jobs.def[Jobs.of(a1)]
    a2.job.Text = v2.name
    a2.job.TextColor3 = v2.color
end

local function plateFor(a1)
    -- Line: 402
    -- upvalues: u508 (val), plateLabel (val), u502 (val), u762 (val), u862 (val), u507 (val), LocalPlayer (val)
    -- upvalues: fill (val)
    -- types: a1: userdata
    local v1 = u508[a1]

    if v1 then
        return v1
    end

    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "Nameplate_" .. a1.Name
    BillboardGui.Size = UDim2.fromOffset(260, 120)
    BillboardGui.SizeOffset = Vector2.new(0, 0.5)
    BillboardGui.AlwaysOnTop = false
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 90
    BillboardGui.ResetOnSpawn = false
    BillboardGui.ClipsDescendants = false
    BillboardGui.Enabled = false
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIListLayout.Parent = BillboardGui
    local v2 = {
        top = 2.1,
        nextAt = (1 / 0),
        gui = BillboardGui,
        creator = plateLabel(BillboardGui, -1, Enum.FontWeight.Heavy, 22, u502),
        title = plateLabel(BillboardGui, 0, Enum.FontWeight.Bold, 12, u762),
        civ = plateLabel(BillboardGui, 1, Enum.FontWeight.Medium, 12, u862),
        name = plateLabel(BillboardGui, 2, Enum.FontWeight.Bold, 16, u762),
        age = plateLabel(BillboardGui, 3, Enum.FontWeight.Medium, 12, u507),
        job = plateLabel(BillboardGui, 4, Enum.FontWeight.SemiBold, 13, u762),
        conns = {},
    }
    v2.creator.Text = "CONTENT CREATOR"
    v2.creator.TextStrokeTransparency = 0.2
    BillboardGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    u508[a1] = v2

    fill(a1, v2)

    return v2
end

local function masked(a1) -- Line: 448; upvalues: Bounty (val); types: a1: userdata?
    if a1 and a1:GetAttribute("Form") == nil then
        local v1 = true

        if a1:GetAttribute("Cloaked") ~= true then
            v1 = false

            if (a1:GetAttribute("WearHead")) == Bounty.HOOD then
                v1 = (a1:GetAttribute("WearTorso")) == Bounty.SUIT
            end
        end

        return v1
    end

    return false
end

local function showPlate(a1, a2)
    -- Line: 455
    -- upvalues: masked (val), LocalPlayer (val), UIStyle (val)
    -- types: a1: userdata, a2: table
    local gui = a2.gui
    local names = false

    if a2.at ~= nil then
        names = false

        if a2.at.Parent ~= nil then
            names = not masked(a2.char)

            if names then
                names = true

                if a1 ~= LocalPlayer then
                    names = UIStyle.Options.get("names")
                end
            end
        end
    end

    gui.Enabled = names
end

UIStyle.Options.onChanged(function()
    -- Line: 458
    -- upvalues: u508 (val), LocalPlayer (val), masked (val), UIStyle (val)
    local gui, names
    local v1 = nil
    local v2 = nil

    for i, j in u508, v1, v2 do
        if i ~= LocalPlayer then
            gui = j.gui
            names = false

            if j.at ~= nil then
                names = false

                if j.at.Parent ~= nil then
                    names = not masked(j.char)

                    if names then
                        names = true

                        if i ~= LocalPlayer then
                            names = UIStyle.Options.get("names")
                        end
                    end
                end
            end

            gui.Enabled = names
        end
    end
end)

local function hang(a1, a2)
    -- Line: 467
    -- upvalues: plateFor (val), u508 (val), masked (val), LocalPlayer (val), UIStyle (val), u496 (val), fill (val)
    -- types: a1: userdata, a2: userdata
    local u4 = plateFor(a1)
    local HumanoidRootPart = a2:WaitForChild("HumanoidRootPart", 10)
    local Head = a2:WaitForChild("Head", 10)

    if HumanoidRootPart
        and Head
        and a2.Parent ~= nil
        and u508[a1] == u4
        and a1.Character == a2 then
        if u4.at then
            u4.at:Destroy()
        end

        local v1 = HumanoidRootPart.CFrame:PointToObjectSpace(Head.Position).Y
            + Head.Size.Y / 2

        local function scaleOf() -- Line: 479; upvalues: a2 (val)
            local Attribute = a2:GetAttribute("RigScale")

            if type(Attribute) == "number" and Attribute > 0 then
                return Attribute
            end

            return 1
        end

        local Attribute = a2:GetAttribute("RigScale")
        u4.top = v1
            / (if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute)
        local Attachment = Instance.new("Attachment")
        Attachment.Name = "NameplateAt"
        Attachment.Position = Vector3.new(0, v1 + 0.5, 0)
        Attachment.Parent = HumanoidRootPart
        u4.at = Attachment
        u4.gui.Adornee = Attachment

        for i, j in u4.conns do
            j:Disconnect()
        end

        u4.char = a2
        local gui = u4.gui
        local names = false

        if u4.at ~= nil then
            names = false

            if u4.at.Parent ~= nil then
                names = not masked(u4.char)

                if names then
                    names = true

                    if a1 ~= LocalPlayer then
                        names = UIStyle.Options.get("names")
                    end
                end
            end
        end

        gui.Enabled = names

        local function remeasure()
            -- Line: 497
            -- upvalues: u4 (val), Attachment (val), Head (val), HumanoidRootPart (val), a2 (val), u496 (upval)
            if u4.at == Attachment and Head.Parent and HumanoidRootPart.Parent then
                local Attribute = a2:GetAttribute("RigScale")
                local v1 = if type(Attribute) ~= "number" then
                    1
                else
                    if not (Attribute > 0) then 1 else Attribute

                if a2:GetAttribute("Form") == "Brute" then
                    Attachment.Position = Vector3.new(0, v1 * 5.75, 0)
                    return
                end

                if a2:GetAttribute("Form") == "Speedster" then
                    Attachment.Position = Vector3.new(0, u496 * v1, 0)
                    return
                end

                if a2:GetAttribute("Form") == "Flyer" then
                    Attachment.Position = Vector3.new(0, v1 * 8.8, 0)
                    return
                end

                Attachment.Position = Vector3.new(0, math.max(HumanoidRootPart.CFrame:PointToObjectSpace(Head.Position).Y + Head.Size.Y / 2, v1 * 2) + 0.5, 0)
            end
        end

        u4.conns = {
            (a2:GetAttributeChangedSignal("RigScale")):Connect(function() -- Line: 518; upvalues: remeasure (val)
                task.delay(0.1, remeasure)
            end),
            ((a2:GetAttributeChangedSignal("Form")):Connect(function() -- Line: 521; upvalues: remeasure (val)
                remeasure()
                task.delay(0.35, remeasure)
                task.delay(1.5, remeasure)
            end)),
        }

        for k, n in {"Cloaked", "WearHead", "WearTorso", "Form"} do
            table.insert(
                u4.conns,
                ((a2:GetAttributeChangedSignal(n)):Connect(function()
                    -- Line: 528
                    -- upvalues: a1 (val), LocalPlayer (upval), u4 (val), masked (upval), UIStyle (upval)
                    if a1 ~= LocalPlayer then
                        local gui = u4.gui
                        local names = false

                        if u4.at ~= nil then
                            names = false

                            if u4.at.Parent ~= nil then
                                names = not masked(u4.char)

                                if names then
                                    names = true

                                    if a1 ~= LocalPlayer then
                                        names = UIStyle.Options.get("names")
                                    end
                                end
                            end
                        end

                        gui.Enabled = names
                    end
                end))
            )
        end

        task.delay(1, remeasure)
        task.delay(3, remeasure)

        for m, i5 in {"BornAt", "AgeBoost", "Gene", "Gender"} do
            table.insert(
                u4.conns,
                ((a2:GetAttributeChangedSignal(i5)):Connect(function()
                    -- Line: 537
                    -- upvalues: u4 (val), a2 (val), fill (upval), a1 (val)
                    if u4.char == a2 then
                        fill(a1, u4)
                    end
                end))
            )
        end

        fill(a1, u4)
    end
end

local function watch(a1)
    -- Line: 546
    -- upvalues: plateFor (val), hang (val), u508 (val), fill (val), LocalPlayer (val), u460 (ref), refresh (val)
    -- types: a1: userdata
    plateFor(a1)

    a1.CharacterAdded:Connect(function(a1_2) -- Line: 548; upvalues: hang (upval), a1 (val)
        hang(a1, a1_2)
    end)

    a1.CharacterRemoving:Connect(function() -- Line: 551; upvalues: u508 (upval), a1 (val)
        local v1 = u508[a1]

        if v1 then
            v1.gui.Enabled = false
            v1.gui.Adornee = nil
            v1.at = nil
            v1.char = nil

            for i, j in v1.conns do
                j:Disconnect()
            end

            v1.conns = {}
        end
    end)

    for i, j in {"Job", "Nation", "CharName", "Title", "NameTint", "Creator", "HideCreatorTitle"} do
        (a1:GetAttributeChangedSignal(j)):Connect(function()
            -- Line: 565
            -- upvalues: u508 (upval), a1 (val), fill (upval), LocalPlayer (upval), j (val), u460 (upval)
            -- upvalues: refresh (upval)
            local v1 = u508[a1]

            if v1 then
                fill(a1, v1)
            end

            if a1 == LocalPlayer and j == "Job" and u460 then
                refresh()
            end
        end)
    end

    if a1.Character then
        task.spawn(hang, a1, a1.Character)
    end
end

for m, i5 in Players:GetPlayers() do
    watch(i5)
end

Players.PlayerAdded:Connect(watch)

Players.PlayerRemoving:Connect(function(a1) -- Line: 583; upvalues: u508 (val)
    local v1 = u508[a1]

    if v1 then
        for i, j in v1.conns do
            j:Disconnect()
        end

        v1.gui:Destroy()

        u508[a1] = nil
    end
end)

task.spawn(function()
    -- Line: 594
    -- upvalues: u508 (val), fill (val), hang (val), LocalPlayer (val), masked (val), UIStyle (val)
    local Character, Parent, ServerTimeNow, gui, names, v1, v2

    while true do
        task.wait(1)

        ServerTimeNow = workspace:GetServerTimeNow()
        v1 = nil
        v2 = nil

        for i, j in u508, v1, v2 do
            if j.nextAt <= ServerTimeNow then
                fill(i, j)
            end

            Character = i.Character
            Parent = Character and Character.Parent and Character:FindFirstChild("HumanoidRootPart")

            if Character and Parent and Character:FindFirstChild("Head") then
                if j.char ~= Character
                    or not j.at
                    or j.at.Parent ~= Parent
                    or j.gui.Adornee ~= j.at then
                    task.spawn(hang, i, Character)
                elseif i ~= LocalPlayer then
                    gui = j.gui
                    names = false

                    if j.at ~= nil then
                        names = false

                        if j.at.Parent ~= nil then
                            names = not masked(j.char)

                            if names then
                                names = true

                                if i ~= LocalPlayer then
                                    names = UIStyle.Options.get("names")
                                end
                            end
                        end
                    end

                    gui.Enabled = names
                end
            end
        end
    end
end)

workspace.ChildAdded:Connect(function(a1) -- Line: 619; upvalues: Players (val), u508 (val), hang (val)
    if not a1:IsA("Model") then
        return
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(a1)
    local v1 = PlayerFromCharacter and u508[PlayerFromCharacter]

    if PlayerFromCharacter and v1 then
        if not v1.at or not v1.at:IsDescendantOf(a1) then
            task.spawn(hang, PlayerFromCharacter, a1)
        end
    end
end)

for i6, i7 in Nations:GetChildren() do
    i7.AttributeChanged:Connect(function(a1) -- Line: 631; upvalues: u508 (val), fill (val)
        if a1 == "Name" then
            for i, j in u508 do
                fill(i, j)
            end
        elseif a1 == "LeaderId" then
            for k, n in u508 do
                fill(k, n)
            end
        elseif a1 == "HeirId" then
            for m, i5 in u508 do
                fill(m, i5)
            end
        end
    end)
end

local u581 = -1
task.spawn(function()
    -- Line: 641
    -- upvalues: LocalPlayer (val), u460 (ref), UIStyle (val), u461 (ref), setOpen (val), u581 (ref), refresh (val)
    -- upvalues: u508 (val), masked (val)
    local Attribute, Character, CurrentCamera, v1, v2, v3

    while true do
        task.wait(0.25)

        Character = LocalPlayer.Character
        v1 = Character and Character:FindFirstChild("HumanoidRootPart")

        if u460 then
            if not v1 or UIStyle.GamepadUI.left(u461, v1, 12) then
                setOpen(false)
            end
        end

        if not u460 then
            v1 = -1
        else
            Attribute = LocalPlayer:GetAttribute("JobReadyAt")
            v1 = if type(Attribute) ~= "number" then
                0
            else
                math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow()))))
        end

        if v1 >= 0 and v1 ~= u581 then
            u581 = v1
            refresh()
        end

        v1 = u508[LocalPlayer]

        if v1 and v1.at then
            CurrentCamera = workspace.CurrentCamera
            v3 = false

            if CurrentCamera ~= nil then
                v3 = (CurrentCamera.CFrame.Position - v1.at.WorldPosition).Magnitude < 3
            end

            v2 = not v3 and not LocalPlayer:GetAttribute("InMenu") and not masked(v1.char)

            if v1.gui.Enabled ~= v2 then
                v1.gui.Enabled = v2
            end
        end
    end
end)