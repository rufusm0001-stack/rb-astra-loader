-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.PromptUI
-- Decompile time: 16.14 ms

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local PromptIcons = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("PromptIcons"))
local PlanetNodes = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("PlanetNodes"))
local GamepadUI = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("GamepadUI"))
local Keybinds = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Keybinds"))
local PassInfo = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("PassInfo"))
local LocalPlayer = Players.LocalPlayer

local function objectOf(a1) -- Line: 34; upvalues: PassInfo (val), LocalPlayer (val); types: a1: userdata
    local Attribute = a1:GetAttribute("HalfText")

    if type(Attribute) == "string" and PassInfo.owns(LocalPlayer, "MasterBuilder") then
        return Attribute
    end

    return a1.ObjectText
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Prompts"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u95 = Color3.new(1, 1, 1)
local u100 = Color3.fromRGB(10, 10, 12)
local u105 = Color3.fromRGB(176, 176, 182)

local function font(a1) -- Line: 46
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local function corner(a1, a2) -- Line: 49; types: a1: userdata, a2: number
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, a2)
    UICorner.Parent = a1
end

local function info(a1, a2, a3) -- Line: 59; types: a1: number
    return TweenInfo.new(a1, a2 or Enum.EasingStyle.Quad, a3 or Enum.EasingDirection.Out)
end

local u109 = {}
local u110 = {}
local u111 = false

local function play(a1, a2, a3, a4, a5)
    -- Line: 96
    -- upvalues: TweenService (val)
    -- types: a1: table, a2: string, a3: userdata, a4: userdata, a5: table
    local v1 = a1.tw[a2]

    if v1 then
        v1:Cancel()
    end

    v1 = TweenService:Create(a3, a4, a5)
    a1.tw[a2] = v1

    v1:Play()
end

local function sweep(a1) -- Line: 105; upvalues: TweenService (val); types: a1: table
    a1.sg.Offset = Vector2.new(-1, 0)
    local sg = a1.sg
    local Sine = Enum.EasingStyle.Sine
    local InOut = Enum.EasingDirection.InOut
    local v1 = TweenInfo.new(0.55, Sine or Enum.EasingStyle.Quad, InOut or Enum.EasingDirection.Out)
    local v2 = {Offset = Vector2.new(1, 0)}
    local sweep = a1.tw.sweep

    if sweep then
        sweep:Cancel()
    end

    local v3 = TweenService:Create(sg, v1, v2)
    a1.tw.sweep = v3

    v3:Play()
end

local function build()
    -- Line: 110
    -- upvalues: u100 (val), u95 (val), u105 (val), UserInputService (val), GamepadUI (val), ScreenGui (val)
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "Prompt"
    BillboardGui.AlwaysOnTop = true
    BillboardGui.LightInfluence = 0
    local CurrentCamera = workspace.CurrentCamera
    BillboardGui.Size = UDim2.fromOffset(if not CurrentCamera then 520 else math.min(520, CurrentCamera.ViewportSize.X * 0.9), 78)
    BillboardGui.StudsOffset = Vector3.new(0, 1.2000000476837158, 0)
    BillboardGui.ResetOnSpawn = false
    BillboardGui.Enabled = false
    local CanvasGroup = Instance.new("CanvasGroup")
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
    CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 12)
    CanvasGroup.Size = UDim2.fromOffset(0, 58)
    CanvasGroup.AutomaticSize = Enum.AutomaticSize.X
    CanvasGroup.BackgroundColor3 = u100
    CanvasGroup.BackgroundTransparency = 0.22
    CanvasGroup.GroupTransparency = 1
    CanvasGroup.Parent = BillboardGui
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = CanvasGroup
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromOffset(0, 58)
    Frame.AutomaticSize = Enum.AutomaticSize.X
    Frame.Parent = CanvasGroup
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 9)
    UIPadding.PaddingRight = UDim.new(0, 16)
    UIPadding.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.Padding = UDim.new(0, 12)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = u95
    UIStroke.Transparency = 0.8
    UIStroke.Thickness = 1.2
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = CanvasGroup
    local Frame_2 = Instance.new("Frame")
    Frame_2.Size = UDim2.fromScale(1, 1)
    Frame_2.BackgroundColor3 = u95
    Frame_2.BackgroundTransparency = 0
    Frame_2.ZIndex = 5
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 20
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.42, 1),
        NumberSequenceKeypoint.new(0.5, 0.82),
        NumberSequenceKeypoint.new(0.58, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Offset = Vector2.new(-1, 0)
    UIGradient.Parent = Frame_2
    Frame_2.Parent = CanvasGroup
    local v1 = Instance.new("Frame")
    v1.LayoutOrder = 1
    v1.Size = UDim2.fromOffset(40, 40)
    v1.BackgroundColor3 = u95
    v1.BackgroundTransparency = 0
    v1.Parent = Frame
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0, 7)
    UICorner_2.Parent = v1
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Color = u95
    UIStroke_2.Thickness = 2
    UIStroke_2.Transparency = 0.6
    UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke_2.Parent = v1
    local Frame_3 = Instance.new("Frame")
    Frame_3.AnchorPoint = Vector2.new(0, 1)
    Frame_3.Position = UDim2.fromScale(0, 1)
    Frame_3.Size = UDim2.fromScale(1, 0)
    Frame_3.BackgroundColor3 = u105
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = v1
    local UICorner_3 = Instance.new("UICorner")
    UICorner_3.CornerRadius = UDim.new(0, 7)
    UICorner_3.Parent = Frame_3
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    local Bold = Enum.FontWeight.Bold
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Bold)
    TextLabel.TextColor3 = u100
    TextLabel.TextSize = 19
    TextLabel.ZIndex = 2
    TextLabel.Parent = v1
    local Frame_4 = Instance.new("Frame")
    Frame_4.LayoutOrder = 2
    Frame_4.BackgroundTransparency = 1
    Frame_4.Size = UDim2.fromOffset(0, 58)
    Frame_4.AutomaticSize = Enum.AutomaticSize.X
    Frame_4.Parent = Frame
    local v2 = Instance.new("UIListLayout")
    v2.FillDirection = Enum.FillDirection.Vertical
    v2.VerticalAlignment = Enum.VerticalAlignment.Center
    v2.Padding = UDim.new(0, 1)
    v2.SortOrder = Enum.SortOrder.LayoutOrder
    v2.Parent = Frame_4
    v2 = Instance.new("Frame")
    v2.LayoutOrder = 1
    v2.BackgroundTransparency = 1
    v2.Size = UDim2.fromOffset(0, 16)
    v2.AutomaticSize = Enum.AutomaticSize.XY
    v2.Parent = Frame_4
    local UIListLayout_2 = Instance.new("UIListLayout")
    UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout_2.Padding = UDim.new(0, 5)
    UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout_2.Parent = v2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.LayoutOrder = 1
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.fromOffset(15, 15)
    ImageLabel.ImageColor3 = u105
    ImageLabel.Parent = v2
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.LayoutOrder = 2
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Size = UDim2.fromOffset(0, 16)
    TextLabel_2.AutomaticSize = Enum.AutomaticSize.XY
    TextLabel_2.TextWrapped = true
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.MaxSize = Vector2.new(math.max(160, BillboardGui.Size.X.Offset - 130), 34)
    UISizeConstraint.Parent = TextLabel_2
    local SemiBold = Enum.FontWeight.SemiBold
    TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    TextLabel_2.TextColor3 = u105
    TextLabel_2.TextSize = if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        13
    else
        if not GamepadUI.isPad() then 11 else 13
    TextLabel_2.Parent = v2
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.LayoutOrder = 2
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.Size = UDim2.fromOffset(0, 24)
    TextLabel_3.AutomaticSize = Enum.AutomaticSize.X
    local SemiBold_2 = Enum.FontWeight.SemiBold
    TextLabel_3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold_2)
    TextLabel_3.TextColor3 = u95
    TextLabel_3.TextSize = 19
    TextLabel_3.Parent = Frame_4
    local v3 = Instance.new("Frame")
    v3.AnchorPoint = Vector2.new(0, 1)
    v3.Position = UDim2.fromScale(0, 1)
    v3.Size = UDim2.new(0, 0, 0, 3)
    v3.BackgroundColor3 = u95
    v3.BorderSizePixel = 0
    v3.ZIndex = 4
    v3.Parent = CanvasGroup
    local TextButton = Instance.new("TextButton")
    TextButton.BackgroundTransparency = 1
    TextButton.TextTransparency = 1
    TextButton.Text = ""
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.ZIndex = 6
    TextButton.Visible = false
    TextButton.Parent = CanvasGroup
    local u348 = {
        down = false,
        bill = BillboardGui,
        root = CanvasGroup,
        sg = UIGradient,
        key = v1,
        keyStroke = UIStroke_2,
        fill = Frame_3,
        label = TextLabel,
        icon = ImageLabel,
        top = v2,
        object = TextLabel_2,
        action = TextLabel_3,
        bar = v3,
        tap = TextButton,
    }
    u348.tw = {}
    u348.hold = {}

    TextButton.InputBegan:Connect(function(a1) -- Line: 299; upvalues: u348 (val)
        local prompt = u348.prompt

        if prompt and not u348.down and a1.UserInputState ~= Enum.UserInputState.Change then
            if a1.UserInputType == Enum.UserInputType.Touch
                or a1.UserInputType == Enum.UserInputType.MouseButton1 then
                u348.down = true
                prompt:InputHoldBegin()
            end
        end
    end)

    TextButton.InputEnded:Connect(function(a1) -- Line: 307; upvalues: u348 (val)
        local prompt = u348.prompt

        if u348.down then
            if a1.UserInputType == Enum.UserInputType.Touch
                or a1.UserInputType == Enum.UserInputType.MouseButton1 then
                u348.down = false

                if prompt then
                    prompt:InputHoldEnd()
                end
            end
        end
    end)

    BillboardGui.Parent = ScreenGui

    return u348
end

local function keyText(a1, a2) -- Line: 320; upvalues: GamepadUI (val), Keybinds (val); types: a1: userdata
    if a2 == Enum.ProximityPromptInputType.Touch then
        if 0 < a1.HoldDuration then
            return "HOLD"
        end

        return "TAP"
    end

    if a2 ~= Enum.ProximityPromptInputType.Gamepad and not GamepadUI.isPad() then
        return Keybinds.keyLabel(Keybinds.applyPrompt(a1))
    end

    Keybinds.applyPrompt(a1)

    return GamepadUI.cap(a1.GamepadKeyCode)
end

local function setInput(a1, a2, a3)
    -- Line: 331
    -- upvalues: keyText (val), GamepadUI (val)
    -- types: a1: table, a2: userdata
    local v1 = keyText(a2, a3)
    a1.label.Text = v1
    local v2 = utf8.len(v1) or #v1
    a1.label.TextSize = if not (v2 > 2) then 19 else 14
    a1.object.TextSize = if a3 ~= Enum.ProximityPromptInputType.Keyboard then
        13
    else
        if not GamepadUI.isPad() then 11 else 13
    a1.key.Size = UDim2.fromOffset(math.max(40, 16 + 10 * v2), 40)
    local ClickablePrompt = true

    if a3 ~= Enum.ProximityPromptInputType.Touch then
        ClickablePrompt = a2.ClickablePrompt
    end

    a1.tap.Visible = ClickablePrompt
    a1.bill.Active = ClickablePrompt
end

local function iconFor(a1) -- Line: 343; upvalues: PromptIcons (val); types: a1: userdata
    local Attribute = a1:GetAttribute("Icon")
    return (if type(Attribute) ~= "string" then nil else PromptIcons[Attribute])
        or PromptIcons.hand
end

local function stopHold(a1, a2) -- Line: 348; upvalues: TweenService (val); types: a1: table, a2: number
    for i, j in a1.hold do
        j:Cancel()
    end

    table.clear(a1.hold)

    local fill = a1.fill
    local v1 = TweenInfo.new(a2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v2 = {Size = UDim2.fromScale(1, 0)}
    local fill_2 = a1.tw.fill

    if fill_2 then
        fill_2:Cancel()
    end

    local v3 = TweenService:Create(fill, v1, v2)
    a1.tw.fill = v3

    v3:Play()

    local bar = a1.bar
    v1 = TweenInfo.new(a2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    v2 = {Size = UDim2.new(0, 0, 0, 3)}
    local bar_2 = a1.tw.bar

    if bar_2 then
        bar_2:Cancel()
    end

    v3 = TweenService:Create(bar, v1, v2)
    a1.tw.bar = v3

    v3:Play()
end

local function release(a1) -- Line: 357; upvalues: u110 (val); types: a1: table
    a1.bill.Enabled = false
    a1.bill.Adornee = nil

    if #u110 < 6 then
        table.insert(u110, a1)
        return
    end

    a1.bill:Destroy()
end

local function hide(a1)
    -- Line: 367
    -- upvalues: u109 (val), u111 (ref), stopHold (val), TweenService (val), u110 (val)
    -- types: a1: userdata
    local v1 = u109[a1]

    if not v1 then
        return
    end

    u109[a1] = nil
    u111 = true

    for i, j in v1.conns do
        j:Disconnect()
    end

    local panel = v1.panel
    panel.prompt = nil

    if panel.down then
        panel.down = false
        pcall(a1.InputHoldEnd, a1)
    end

    panel.tap.Visible = false
    panel.bill.Active = false

    stopHold(panel, 0.12)

    local root = panel.root
    local Quad = Enum.EasingStyle.Quad
    local In = Enum.EasingDirection.In
    local v2 = TweenInfo.new(0.16, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out)
    local v3 = {GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 10)}
    local move = panel.tw.move

    if move then
        move:Cancel()
    end

    v1 = TweenService:Create(root, v2, v3)
    panel.tw.move = v1

    v1:Play()

    task.delay(
        0.18,
        function() -- Line: 390; upvalues: panel (val), u110 (upval)
            if panel.prompt == nil then
                panel.bill.Enabled = false
                panel.bill.Adornee = nil

                if #u110 < 6 then
                    table.insert(u110, panel)
                    return
                end

                panel.bill:Destroy()
            end
        end
    )
end

local u121 = nil
local u122 = 0

local function spot(a1) -- Line: 403; types: a1: userdata
    local Parent = a1.Parent

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    if Parent and Parent:IsA("BasePart") then
        return Parent.Position
    end

    return nil
end

local u124 = {}

local function stack() -- Line: 413; upvalues: u124 (val), u109 (val), UserInputService (val)
    local Parent, Parent_2, WorldPosition, bill, n, v1
    table.clear(u124)

    for i, j in u109 do
        table.insert(u124, j)
    end

    if #u124 == 1 and u124[1].slot == 0 then
        return
    end

    local u22 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
    table.sort(
        u124,
        function(a1, a2) -- Line: 422; upvalues: u22 (val)
            if u22 then
                return a1.prompt.ActionText < a2.prompt.ActionText
            end

            return a1.prompt.KeyboardKeyCode.Value < a2.prompt.KeyboardKeyCode.Value
        end
    )

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for k, n2 in u124, v3, v4 do
        Parent = n2.prompt.Parent
        WorldPosition = if not Parent then
            if not Parent then nil else if not Parent:IsA("BasePart") then nil else Parent.Position
        else
            if not Parent:IsA("Attachment") then
                if not Parent then
                    nil
                else
                    if not Parent:IsA("BasePart") then nil else Parent.Position
            else
                Parent.WorldPosition

        if WorldPosition then
            v1 = nil

            for m, i5 in v2 do
                if (i5.pos - WorldPosition).Magnitude < 6 then
                    v1 = i5
                    break
                end
            end

            Parent_2 = n2.prompt.Parent
            n = 0

            if not v1 then
                table.insert(
                    v2,
                    {n = 0, pos = WorldPosition, adornee = Parent_2}
                )
            else
                v1.n = v1.n + 1
                n = v1.n
                Parent_2 = v1.adornee
            end

            bill = n2.panel.bill

            if bill.Adornee ~= Parent_2 then
                bill.Adornee = Parent_2
            end

            if n2.slot ~= n then
                n2.slot = n
                bill.SizeOffset = Vector2.new(0, -n * 0.8205128205128205)
            end
        end
    end
end

local function step() -- Line: 462; upvalues: u109 (val), u121 (ref), hide (val), u111 (ref), u122 (ref), stack (val)
    local _workspace, v1, v2

    if next(u109) == nil then
        if u121 then
            u121:Disconnect()

            u121 = nil
        end

        return
    end

    local v3 = os.clock()
    local v4 = nil
    local v5 = nil

    for i, j in u109, v4, v5 do
        if j.preview then
            v1 = v3 - j.t0
            v2 = (math.sin(v1 * 3) + 1) / 2
            j.panel.keyStroke.Thickness = v2 * 2.5 + 1.5
            j.panel.keyStroke.Transparency = v2 * 0.45 + 0.45
            j.panel.icon.Rotation = math.sin(v1 * 2.2) * 8
        else
            _workspace = workspace

            if i:IsDescendantOf(_workspace) then
                v1 = v3 - j.t0
                v2 = (math.sin(v1 * 3) + 1) / 2
                j.panel.keyStroke.Thickness = v2 * 2.5 + 1.5
                j.panel.keyStroke.Transparency = v2 * 0.45 + 0.45
                j.panel.icon.Rotation = math.sin(v1 * 2.2) * 8
            else
                hide(i)
            end
        end
    end

    if u111 or 0.25 < v3 - u122 then
        u111 = false
        u122 = v3

        stack()
    end
end

local function show(a1, a2, a3)
    -- Line: 491
    -- upvalues: hide (val), u110 (val), build (val), setInput (val), u100 (val), PromptIcons (val), PassInfo (val)
    -- upvalues: LocalPlayer (val), TweenService (val), sweep (val), u109 (val), u111 (ref), u121 (ref)
    -- upvalues: RunService (val), step (val), stopHold (val)
    -- types: a1: userdata, a3: boolean?
    hide(a1)

    local u10 = table.remove(u110)

    if not u10 then
        u10 = build()
    end

    for i, j in u10.tw do
        j:Cancel()
    end

    table.clear(u10.tw)

    for k, n in u10.hold do
        n:Cancel()
    end

    table.clear(u10.hold)

    u10.prompt = a1
    u10.down = false

    setInput(u10, a1, a2)

    u10.fill.Size = UDim2.fromScale(1, 0)
    u10.bar.Size = UDim2.new(0, 0, 0, 3)
    u10.root.Position = UDim2.new(0.5, 0, 0.5, 12)
    u10.root.GroupTransparency = 1
    u10.root.BackgroundColor3 = u100
    u10.sg.Offset = Vector2.new(-1, 0)
    local icon = u10.icon
    local Attribute = a1:GetAttribute("Icon")
    icon.Image = (if type(Attribute) ~= "string" then nil else PromptIcons[Attribute])
        or PromptIcons.hand
    u10.icon.Rotation = 0
    local object = u10.object
    local upper = string.upper
    local Attribute_2 = a1:GetAttribute("HalfText")
    object.Text = upper(if type(Attribute_2) ~= "string" then a1.ObjectText else if not PassInfo.owns(LocalPlayer, "MasterBuilder") then a1.ObjectText else Attribute_2)
    u10.top.Visible = a1.ObjectText ~= ""
    u10.action.Text = a1.ActionText
    u10.bill.SizeOffset = Vector2.zero
    u10.bill.Adornee = a1.Parent
    u10.bill.Enabled = true
    local root_2 = u10.root
    local Back = Enum.EasingStyle.Back
    local v1 = TweenInfo.new(0.26, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v2 = {GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5)}
    local move = u10.tw.move

    if move then
        move:Cancel()
    end

    local v3 = TweenService:Create(root_2, v1, v2)
    u10.tw.move = v3

    v3:Play()

    task.delay(
        0.12,
        function() -- Line: 522; upvalues: u10 (val), a1 (val), sweep (upval)
            if u10.prompt == a1 then
                sweep(u10)
            end
        end
    )

    local v4 = {
        slot = 0,
        prompt = a1,
        panel = u10,
        input = a2,
        t0 = os.clock(),
        conns = {},
        preview = a3 == true,
    }
    u109[a1] = v4
    u111 = true

    if not u121 then
        u121 = RunService.RenderStepped:Connect(step)
    end

    local function press() -- Line: 535; upvalues: u10 (val), TweenService (upval), u100 (upval), sweep (upval)
        local Offset = u10.key.Size.X.Offset
        u10.key.Size = UDim2.fromOffset(Offset, 34)
        local v1 = u10
        local key = u10.key
        local Back = Enum.EasingStyle.Back
        local v2 = TweenInfo.new(0.22, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v3 = {Size = UDim2.fromOffset(Offset, 40)}
        local key_2 = v1.tw.key

        if key_2 then
            key_2:Cancel()
        end

        local v4 = TweenService:Create(key, v2, v3)
        v1.tw.key = v4

        v4:Play()

        u10.root.BackgroundColor3 = Color3.fromRGB(70, 70, 76)
        v1 = u10
        local root = u10.root
        v2 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local flash = v1.tw.flash

        if flash then
            flash:Cancel()
        end

        local v5 = TweenService:Create(
            root,
            v2,
            {BackgroundColor3 = u100}
        )
        v1.tw.flash = v5

        v5:Play()
        sweep(u10)
    end

    local conns = v4.conns

    table.insert(
        conns,
        (a1.Triggered:Connect(function() -- Line: 544; upvalues: press (val), stopHold (upval), u10 (val)
            press()
            stopHold(u10, 0.2)
        end))
    )

    table.insert(
        conns,
        (a1.PromptButtonHoldBegan:Connect(function() -- Line: 548; upvalues: a1 (val), u10 (val), TweenService (upval)
            if 0 < a1.HoldDuration then
                for i, j in u10.hold do
                    j:Cancel()
                end

                local v1 = TweenInfo.new(a1.HoldDuration, Enum.EasingStyle.Linear)
                u10.fill.Size = UDim2.fromScale(1, 0)
                u10.bar.Size = UDim2.new(0, 0, 0, 3)
                u10.hold = {
                    TweenService:Create(
                        u10.fill,
                        v1,
                        {Size = UDim2.fromScale(1, 1)}
                    ),
                    (TweenService:Create(
                        u10.bar,
                        v1,
                        {Size = UDim2.new(1, 0, 0, 3)}
                    )),
                }

                for k, n in u10.hold do
                    n:Play()
                end
            end
        end))
    )

    table.insert(
        conns,
        (a1.PromptButtonHoldEnded:Connect(function() -- Line: 565; upvalues: stopHold (upval), u10 (val)
            stopHold(u10, 0.15)
        end))
    )

    table.insert(
        conns,
        ((a1:GetPropertyChangedSignal("KeyboardKeyCode")):Connect(function()
            -- Line: 568
            -- upvalues: u109 (upval), a1 (val), setInput (upval), u10 (val)
            local v1 = u109[a1]

            if v1 and not v1.preview then
                setInput(u10, a1, v1.input)
            end
        end))
    )

    table.insert(
        conns,
        ((a1:GetPropertyChangedSignal("ActionText")):Connect(function() -- Line: 574; upvalues: u10 (val), a1 (val)
            u10.action.Text = a1.ActionText
        end))
    )

    local function said() -- Line: 577; upvalues: u10 (val), a1 (val), PassInfo (upval), LocalPlayer (upval)
        local object = u10.object
        local upper = string.upper
        local v1 = a1
        local Attribute = v1:GetAttribute("HalfText")
        object.Text = upper(if type(Attribute) ~= "string" then v1.ObjectText else if not PassInfo.owns(LocalPlayer, "MasterBuilder") then v1.ObjectText else Attribute)
        u10.top.Visible = a1.ObjectText ~= ""
    end

    table.insert(conns, ((a1:GetPropertyChangedSignal("ObjectText")):Connect(said)))
    table.insert(conns, ((a1:GetAttributeChangedSignal("HalfText")):Connect(said)))
    table.insert(conns, ((LocalPlayer:GetAttributeChangedSignal("Passes")):Connect(said)))

    table.insert(
        conns,
        ((a1:GetAttributeChangedSignal("Icon")):Connect(function()
            -- Line: 584
            -- upvalues: u10 (val), a1 (val), PromptIcons (upval)
            local icon = u10.icon
            local Attribute = a1:GetAttribute("Icon")
            icon.Image = (if type(Attribute) ~= "string" then nil else PromptIcons[Attribute])
                or PromptIcons.hand
        end))
    )

    table.insert(
        conns,
        (a1.PromptHidden:Connect(function() -- Line: 587; upvalues: hide (upval), a1 (val)
            hide(a1)
        end))
    )
end

local function promptPos(a1) -- Line: 596; types: a1: userdata
    local Parent = a1.Parent

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    if Parent and Parent:IsA("BasePart") then
        return Parent.Position
    end

    return nil
end

local function walled(a1)
    -- Line: 605
    -- upvalues: LocalPlayer (val), ReplicatedStorage (val), PlanetNodes (val)
    -- types: a1: userdata
    local Parent = a1.Parent
    local WorldPosition = if not Parent then
        if not Parent then nil else if not Parent:IsA("BasePart") then nil else Parent.Position
    else
        if not Parent:IsA("Attachment") then
            if not Parent then nil else if not Parent:IsA("BasePart") then nil else Parent.Position
        else
            Parent.WorldPosition
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if WorldPosition and HumanoidRootPart then
        local v1 = nil

        if a1:HasTag("BuildRemove") then
            local v2 = a1:FindFirstAncestorOfClass("Model")
            local Attribute = v2 and v2:GetAttribute("Id")
            v2 = ReplicatedStorage:FindFirstChild("Structures")
            local v3 = Attribute and v2 and v2:FindFirstChild((tostring(Attribute)))
            local v4 = v3 and v3:GetAttribute("CF")
            v1 = if typeof(v4) ~= "CFrame" then nil else v4
        end

        return not PlanetNodes.canReach(HumanoidRootPart.Position, WorldPosition, v1)
    end

    return false
end

local u130 = {}
local u131 = false

local function mute(a1) -- Line: 625; upvalues: u130 (val), u131 (ref), walled (val); types: a1: userdata
    u130[a1] = a1.MaxActivationDistance
    a1.MaxActivationDistance = 0

    if u131 then
        return
    end

    u131 = true
    task.spawn(function() -- Line: 632; upvalues: u130 (upval), walled (upval), u131 (upval)
        while next(u130) do
            task.wait(0.25)

            for i, j in u130 do
                if not i.Parent then
                    u130[i] = nil
                elseif not walled(i) then
                    u130[i] = nil
                    i.MaxActivationDistance = j
                end
            end
        end

        u131 = false
    end)
end

ProximityPromptService.PromptShown:Connect(function(a1, a2)
    -- Line: 648
    -- upvalues: walled (val), u130 (val), u131 (ref), show (val)
    if a1.Style ~= Enum.ProximityPromptStyle.Custom then
        return
    end

    if not walled(a1) then
        show(a1, a2)
        return
    end

    u130[a1] = a1.MaxActivationDistance
    a1.MaxActivationDistance = 0

    if u131 then
        return
    end

    u131 = true
    task.spawn(function() -- Line: 632; upvalues: u130 (upval), walled (upval), u131 (upval)
        while next(u130) do
            task.wait(0.25)

            for i, j in u130 do
                if not i.Parent then
                    u130[i] = nil
                elseif not walled(i) then
                    u130[i] = nil
                    i.MaxActivationDistance = j
                end
            end
        end

        u131 = false
    end)
end)

local function promptInput(a1) -- Line: 660
    if a1 == Enum.UserInputType.Touch then
        return Enum.ProximityPromptInputType.Touch
    end

    if string.sub(a1.Name, 1, 7) == "Gamepad" then
        return Enum.ProximityPromptInputType.Gamepad
    end

    if a1 ~= Enum.UserInputType.Keyboard and string.sub(a1.Name, 1, 5) ~= "Mouse" then
        return nil
    end

    return Enum.ProximityPromptInputType.Keyboard
end

UserInputService.LastInputTypeChanged:Connect(function(a1)
    -- Line: 670
    -- upvalues: promptInput (val), u109 (val), setInput (val)
    local v1 = promptInput(a1)

    if not v1 then
        return
    end

    for i, j in u109 do
        if j.input ~= v1 and not j.preview then
            j.input = v1
            setInput(j.panel, i, v1)
        end
    end
end)

local BindableFunction = Instance.new("BindableFunction")
BindableFunction.Name = "Test"
BindableFunction.Parent = ScreenGui
local u148 = nil

function BindableFunction.OnInvoke(a1, a2, a3, a4, a5)
    -- Line: 689
    -- upvalues: u148 (ref), hide (val), show (val), u109 (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?, a5: number?
    local v1

    if a1 ~= "preview" and a1 ~= "hide" then
        v1 = 0

        for i in u109 do
            v1 = v1 + 1
        end

        return v1
    end

    if u148 then
        hide(u148)

        local Parent = u148.Parent

        if Parent then
            Parent:Destroy()
        end

        u148 = nil
    end

    if a1 == "hide" then
        return nil
    end

    local Part = Instance.new("Part")
    local ProximityPrompt = Instance.new("ProximityPrompt")
    ProximityPrompt.ActionText = a3 or "Craft tools"
    ProximityPrompt.ObjectText = a4 or "Tool Crafting Table"
    ProximityPrompt.HoldDuration = a5 or 0

    ProximityPrompt:SetAttribute("Icon", a2 or "hammer")

    ProximityPrompt.Parent = Part
    u148 = ProximityPrompt

    show(ProximityPrompt, Enum.ProximityPromptInputType.Keyboard, true)

    v1 = u109[ProximityPrompt]

    return v1 and v1.panel.bill
end