-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Succession
-- Decompile time: 10.61 ms

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Names = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Names"))
local UIStyle = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("UIStyle"))
local LocalPlayer = Players.LocalPlayer
local Succession = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Succession")
local Nations = ReplicatedStorage:WaitForChild("Nations")
local u53 = Color3.new(1, 1, 1)
local u58 = Color3.fromRGB(8, 8, 10)

local function toast(a1) -- Line: 29; types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(a1)
    end
end

local function leaderOf(a1) -- Line: 36; upvalues: Players (val); types: a1: userdata
    local Attribute = a1:GetAttribute("LeaderId")

    if type(Attribute) == "number" and Attribute ~= 0 then
        return (Players:GetPlayerByUserId(Attribute))
    end

    return nil
end

local function myNation() -- Line: 41; upvalues: LocalPlayer (val), Nations (val)
    local Attribute = LocalPlayer:GetAttribute("Nation")

    if type(Attribute) == "number" then
        return (Nations:FindFirstChild((tostring(Attribute))))
    end

    return nil
end

local Folder = Instance.new("Folder")
Folder.Name = "LeaderGlows"
Folder.Parent = workspace
local u67 = {}

local function watchNation(a1)
    -- Line: 55
    -- upvalues: UIStyle (val), u53 (val), Folder (val), Players (val), LocalPlayer (val), u67 (val)
    -- types: a1: userdata
    local Highlight = Instance.new("Highlight")
    Highlight.Name = "Leader" .. a1.Name
    local v1 = UIStyle.NATIONS[tonumber(a1.Name) or 0]
    local u17 = if not v1 then u53 else Color3.fromHex(v1)
    Highlight.FillColor = u17
    Highlight.OutlineColor = u17:Lerp(u53, 0.35)
    local u25 = nil

    local function lit() -- Line: 63; upvalues: Highlight (val), u25 (ref), u17 (val), u53 (upval)
        local Adornee = Highlight.Adornee
        local HumanoidRootPart = Adornee and Adornee:FindFirstChild("HumanoidRootPart")

        if u25 and u25.Parent == HumanoidRootPart and HumanoidRootPart then
            return
        end

        if u25 then
            u25:Destroy()

            u25 = nil
        end

        if HumanoidRootPart then
            local v1 = Instance.new("PointLight")
            v1.Name = "LeaderLight"
            v1.Color = u17:Lerp(u53, 0.3)
            v1.Brightness = 1.6
            v1.Range = 14
            v1.Shadows = false
            v1.Parent = HumanoidRootPart
            u25 = v1
        end
    end

    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Enabled = false
    Highlight.Parent = Folder
    local u30 = {hl = Highlight, lit = lit}
    u30.conns = {}

    function u30.rewire() -- Line: 86
    end

    local function update()
        -- Line: 87
        -- upvalues: a1 (val), Players (upval), LocalPlayer (upval), Highlight (val), lit (val)
        local v1
        local Attribute = a1:GetAttribute("LeaderId")
        local v2 = if type(Attribute) ~= "number" then
            nil
        else
            if Attribute == 0 then nil else Players:GetPlayerByUserId(Attribute)
        local Character = v2 and v2.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local v3 = false

        if Character ~= nil then
            v3 = false

            if Humanoid ~= nil then
                v3 = false

                if 0 < Humanoid.Health then
                    v3 = Character:GetAttribute("Cloaked") ~= true
                end
            end
        end

        Highlight.FillTransparency = if not (v2 == LocalPlayer) then 0.6 else 0.92
        Highlight.OutlineTransparency = if not v1 then 0 else 0.3
        Highlight.Adornee = if not v3 then nil else Character
        Highlight.Enabled = v3

        lit()
    end

    local function watchChar(a1) -- Line: 99; upvalues: update (val), u30 (val); types: a1: userdata
        update()

        local Humanoid = a1:FindFirstChildOfClass("Humanoid") or a1:WaitForChild("Humanoid", 5)

        if Humanoid and Humanoid:IsA("Humanoid") then
            table.insert(u30.conns, (Humanoid.Died:Connect(update)))
        end

        table.insert(u30.conns, ((a1:GetAttributeChangedSignal("Cloaked")):Connect(update)))
        update()
    end

    function u30.rewire() -- Line: 108; upvalues: u30 (val), a1 (val), Players (upval), watchChar (val), update (val)
        for i, j in u30.conns do
            j:Disconnect()
        end

        table.clear(u30.conns)

        local Attribute = a1:GetAttribute("LeaderId")
        local v1 = if type(Attribute) ~= "number" then
            nil
        else
            if Attribute == 0 then nil else Players:GetPlayerByUserId(Attribute)

        if v1 then
            table.insert(
                u30.conns,
                (v1.CharacterAdded:Connect(function(a1) -- Line: 115; upvalues: watchChar (upval)
                    task.spawn(watchChar, a1)
                end))
            )

            table.insert(
                u30.conns,
                (v1.CharacterRemoving:Connect(function() -- Line: 118; upvalues: update (upval)
                    task.defer(update)
                end))
            )

            if v1.Character then
                task.spawn(watchChar, v1.Character)
            end
        end

        update()
    end

    ;(a1:GetAttributeChangedSignal("LeaderId")):Connect(u30.rewire)
    u30.rewire()
    table.insert(u67, u30)
end

for i, j in Nations:GetChildren() do
    watchNation(j)
end

task.spawn(function() -- Line: 134; upvalues: u67 (val), LocalPlayer (val)
    local Adornee, AlwaysOnTop, CurrentCamera, v1, v2, v3

    while true do
        CurrentCamera = workspace.CurrentCamera
        v1 = nil
        v2 = nil

        for i, j in u67, v1, v2 do
            Adornee = j.hl.Adornee

            if Adornee and Adornee:IsA("Model") and CurrentCamera then
                j.lit()

                v3 = false

                if Adornee ~= LocalPlayer.Character then
                    v3 = (Adornee:GetPivot().Position - CurrentCamera.CFrame.Position).Magnitude
                        < 500
                end

                AlwaysOnTop = if not v3 then
                    Enum.HighlightDepthMode.Occluded
                else
                    Enum.HighlightDepthMode.AlwaysOnTop

                if j.hl.DepthMode ~= AlwaysOnTop then
                    j.hl.DepthMode = AlwaysOnTop
                end
            end
        end

        task.wait(0.5)
    end
end)

Players.PlayerAdded:Connect(function() -- Line: 151; upvalues: u67 (val)
    for i, j in u67 do
        j.rewire()
    end
end)

local function syncPrompt(a1) -- Line: 158; upvalues: LocalPlayer (val), Nations (val); types: a1: userdata
    if not a1:IsA("ProximityPrompt") then
        return
    end

    local v1 = a1:FindFirstAncestorWhichIsA("Model")

    while v1 do
        if v1:GetAttribute("Nation") ~= nil then
            break
        end

        v1 = v1:FindFirstAncestorWhichIsA("Model")
    end

    local Attribute = LocalPlayer:GetAttribute("Nation")
    local v2 = if type(Attribute) ~= "number" then
        nil
    else
        Nations:FindFirstChild((tostring(Attribute)))
    local v3 = false

    if v1 ~= nil then
        v3 = false

        if v2 ~= nil then
            v3 = false

            if (v1:GetAttribute("Nation")) == LocalPlayer:GetAttribute("Nation") then
                v3 = (v2:GetAttribute("LeaderId")) == LocalPlayer.UserId
            end
        end
    end

    a1.Enabled = v3
end

local function syncPrompts() -- Line: 170; upvalues: CollectionService (val), syncPrompt (val)
    for i, j in CollectionService:GetTagged("HeirPrompt") do
        syncPrompt(j)
    end
end

;(CollectionService:GetInstanceAddedSignal("HeirPrompt")):Connect(syncPrompt)
;(LocalPlayer:GetAttributeChangedSignal("Nation")):Connect(syncPrompts)

for k, n in Nations:GetChildren() do
    (n:GetAttributeChangedSignal("LeaderId")):Connect(syncPrompts)
end

for m, i5 in CollectionService:GetTagged("HeirPrompt") do
    syncPrompt(i5)
end

local function font(a1) -- Line: 183
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HeirPick"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
ScreenGui.DisplayOrder = 35
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.Size = UDim2.fromOffset(400, 380)
Frame.BackgroundColor3 = u58
Frame.BackgroundTransparency = 0.12
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
local UIScale = Instance.new("UIScale")
UIScale.Parent = Frame
local v1 = Instance.new("UICorner", Frame)
v1.CornerRadius = UDim.new(0, 4)
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = u53
UIStroke.Transparency = 0.78
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Parent = Frame
local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.Position = UDim2.fromOffset(28, 20)
TextLabel_2.Size = UDim2.fromOffset(344, 24)
local SemiBold = Enum.FontWeight.SemiBold
TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
TextLabel_2.Text = "N A M E   Y O U R   H E I R"
TextLabel_2.TextColor3 = u53
TextLabel_2.TextSize = 15
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.Parent = Frame
local TextLabel = Instance.new("TextLabel")
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.fromOffset(28, 46)
TextLabel.Size = UDim2.fromOffset(344, 32)
local Regular = Enum.FontWeight.Regular
TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Regular)
TextLabel.Text = "They lead when you die. With no heir: one of your children, else anyone."
TextLabel.TextColor3 = u53
TextLabel.TextTransparency = 0.4
TextLabel.TextSize = 12
TextLabel.TextWrapped = true
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.TextYAlignment = Enum.TextYAlignment.Top
TextLabel.Parent = Frame
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Position = UDim2.fromOffset(28, 86)
ScrollingFrame.Size = UDim2.fromOffset(344, 220)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.Selectable = false
ScrollingFrame.Parent = Frame
local UIPadding = Instance.new("UIPadding")
local v2 = UDim.new(0, 2)
local v3 = UDim.new(0, 2)
local v4 = UDim.new(0, 2)
UIPadding.PaddingLeft = v2
UIPadding.PaddingTop = v3
UIPadding.PaddingRight = v4
UIPadding.Parent = ScrollingFrame
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame

local function button(a1, a2, a3)
    -- Line: 253
    -- upvalues: UIStyle (val), u53 (val), u58 (val), Frame (val)
    -- types: a1: string, a2: number, a3: boolean
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Position = UDim2.fromOffset(a2, if not UIStyle.isTouch() then 322 else 326)
    TextButton.Size = UDim2.fromOffset(120, if not UIStyle.isTouch() then 38 else 48)
    TextButton.BackgroundColor3 = u53
    TextButton.BackgroundTransparency = if not a3 then 1 else 0
    local SemiBold = Enum.FontWeight.SemiBold
    TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    TextButton.Text = a1
    TextButton.TextColor3 = if not a3 then u53 else u58
    TextButton.TextSize = if not UIStyle.isTouch() then 13 else 15
    TextButton.Parent = Frame
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 2)

    if not a3 then
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = u53
        UIStroke.Transparency = 0.6
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Parent = TextButton
    end

    return TextButton
end

v2 = button("N O   H E I R", 124, false)
v3 = button("C L O S E", 252, false)
local u286 = nil

local function rootPos() -- Line: 279; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return HumanoidRootPart and HumanoidRootPart.Position
end

local function close() -- Line: 284; upvalues: ScreenGui (val), u286 (ref), UIStyle (val)
    ScreenGui.Enabled = false
    u286 = nil

    UIStyle.panelOpen(false, "succession")
end

UIStyle.tapOutside(ScreenGui, close, Frame)

local function choose(a1, a2)
    -- Line: 290
    -- upvalues: Succession (val), ScreenGui (val), u286 (ref), UIStyle (val)
    -- types: a1: number, a2: string?
    Succession:FireServer("heir", a1)

    local v1 = if not a2 then "No heir named: your children come first, else anyone" else a2 .. " is your heir"
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(v1)
    end

    ScreenGui.Enabled = false
    u286 = nil

    UIStyle.panelOpen(false, "succession")
end

local function open()
    -- Line: 296
    -- upvalues: ScrollingFrame (val), LocalPlayer (val), Nations (val), Players (val), Names (val), UIStyle (val)
    -- upvalues: u53 (val), u58 (val), Succession (val), ScreenGui (val), u286 (ref), TextLabel (val), UIScale (val)
    -- upvalues: Frame (val), close (val)
    local Character_3, Humanoid, Medium, TextButton, v1, v2, v3

    for i, j in ScrollingFrame:GetChildren() do
        if j:IsA("TextButton") then
            j:Destroy()
        end
    end

    local Attribute = LocalPlayer:GetAttribute("Nation")
    local v4 = if type(Attribute) ~= "number" then
        nil
    else
        Nations:FindFirstChild((tostring(Attribute)))
    local Attribute_2 = v4 and v4:GetAttribute("HeirId")
    local Character = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("LifeId")
    local v5 = 0

    for k, n in Players:GetPlayers() do
        Character_3 = n.Character
        Humanoid = Character_3 and Character_3:FindFirstChildOfClass("Humanoid")

        if n ~= LocalPlayer
            and (n:GetAttribute("Nation")) == LocalPlayer:GetAttribute("Nation")
            and Character_3
            and Humanoid
            and 0 < Humanoid.Health
            and Character_3:GetAttribute("BornAt") ~= nil then
            v1 = false

            if Character ~= nil then
                v1 = Character_3:GetAttribute("ParentLife") == Character
            end

            v2 = Attribute_2 == n.UserId
            local u141 = Names.of(n)
            TextButton = Instance.new("TextButton")
            TextButton.AutoButtonColor = true
            TextButton.Size = UDim2.new(1, -8, 0, if not UIStyle.isTouch() then 36 else 44)
            TextButton.BackgroundColor3 = u53
            TextButton.BackgroundTransparency = if not v2 then 0.9 else 0
            Medium = Enum.FontWeight.Medium
            TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
            TextButton.Text = u141
                .. (if not v1 then "" else "   ·   your child") .. (if not v2 then "" else "   ·   heir")
            TextButton.TextColor3 = if not v2 then u53 else u58
            TextButton.TextSize = 15
            TextButton.LayoutOrder = if not v1 then 1 else 0
            TextButton.Parent = ScrollingFrame
            v3 = Instance.new("UICorner", TextButton)
            v3.CornerRadius = UDim.new(0, 2)

            TextButton.Activated:Connect(function()
                -- Line: 326
                -- upvalues: n (val), u141 (val), Succession (upval), ScreenGui (upval), u286 (upval), UIStyle (upval)
                local UserId = n.UserId
                Succession:FireServer("heir", UserId)

                local v1 = if not u141 then
                    "No heir named: your children come first, else anyone"
                else
                    u141 .. " is your heir"
                local ShowToast = _G.ShowToast

                if ShowToast then
                    ShowToast(v1)
                end

                ScreenGui.Enabled = false
                u286 = nil

                UIStyle.panelOpen(false, "succession")
            end)

            v5 = v5 + 1
        end
    end

    TextLabel.Text = if v5 ~= 0 then
        "They lead when you die. With no heir: one of your children, else anyone."
    else
        "Nobody else in your nation is alive to name yet."
    local Character_2 = LocalPlayer.Character
    local v6 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")
    u286 = v6 and v6.Position
    UIScale.Scale = UIStyle.fitScale(400, 380, 1, 0.85)

    UIStyle.panelOpen(true, "succession", Frame, nil, nil, close)

    ScreenGui.Enabled = true
end

v2.Activated:Connect(function() -- Line: 340; upvalues: Succession (val), ScreenGui (val), u286 (ref), UIStyle (val)
    Succession:FireServer("heir", 0)

    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast("No heir named: your children come first, else anyone")
    end

    ScreenGui.Enabled = false
    u286 = nil

    UIStyle.panelOpen(false, "succession")
end)

v3.Activated:Connect(close)

Succession.OnClientEvent:Connect(function(a1) -- Line: 344; upvalues: open (val)
    if a1 == "pick" then
        open()
    end
end)

LocalPlayer.CharacterRemoving:Connect(close)

task.spawn(function()
    -- Line: 350
    -- upvalues: ScreenGui (val), u286 (ref), LocalPlayer (val), Nations (val), UIStyle (val)
    local Attribute, Character, HumanoidRootPart, Position, v1, v2

    while true do
        task.wait(0.25)

        if ScreenGui.Enabled then
            v1 = u286
            Character = LocalPlayer.Character
            HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            Position = HumanoidRootPart and HumanoidRootPart.Position
            Attribute = LocalPlayer:GetAttribute("Nation")
            v2 = if type(Attribute) ~= "number" then
                nil
            else
                Nations:FindFirstChild((tostring(Attribute)))

            if not Position then
                ScreenGui.Enabled = false
                u286 = nil

                UIStyle.panelOpen(false, "succession")
            elseif not v1 then
                if not v2 or (v2:GetAttribute("LeaderId")) ~= LocalPlayer.UserId then
                    ScreenGui.Enabled = false
                    u286 = nil

                    UIStyle.panelOpen(false, "succession")
                end
            elseif 12 < (Position - v1).Magnitude
                or not v2
                or (v2:GetAttribute("LeaderId")) ~= LocalPlayer.UserId then
                ScreenGui.Enabled = false
                u286 = nil

                UIStyle.panelOpen(false, "succession")
            end
        end
    end
end)

v3 = Instance.new("BindableFunction")
v3.Name = "Test"
v3.Parent = ScreenGui

function v3.OnInvoke(a1, a2)
    -- Line: 367
    -- upvalues: open (val), Succession (val), ScreenGui (val), u286 (ref), UIStyle (val), u67 (val)
    -- types: a1: string
    if a1 == "open" then
        open()
    elseif a1 == "heir" and type(a2) == "number" then
        Succession:FireServer("heir", a2)

        local ShowToast = _G.ShowToast

        if ShowToast then
            ShowToast("No heir named: your children come first, else anyone")
        end

        ScreenGui.Enabled = false
        u286 = nil

        UIStyle.panelOpen(false, "succession")
    end

    local v1 = {}

    for i, j in u67 do
        if j.hl.Enabled and j.hl.Adornee then
            table.insert(v1, j.hl.Name .. "=" .. (j.hl.Adornee:GetFullName()))
        end
    end

    return {open = ScreenGui.Enabled, glows = v1}
end