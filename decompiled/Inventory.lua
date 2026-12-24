-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Inventory
-- Decompile time: 13.64 ms

local Frame_2, v1, v2
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local ContextActionService = game:GetService("ContextActionService")
local Container = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Container")
local Sfx = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Sfx"))
local UIStyle = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("UIStyle"))
local LocalPlayer = Players.LocalPlayer
local u550 = Color3.new(1, 1, 1)
local v3 = Color3.fromRGB(8, 8, 10)
local u593 = Color3.fromRGB(150, 150, 156)
local u69 = Color3.fromRGB(96, 96, 102)
local u73 = Vector2.new(88, 104)
local u596 = {1, 5, 10, "all"}

local function font(a1) -- Line: 28
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local function spaced(a1) -- Line: 31; types: a1: string
    return (string.gsub(string.upper(a1), "(.)", "%1 ")):sub(1, -2)
end

local function label(a1, a2, a3, a4, a5)
    -- Line: 34
    -- upvalues: UIStyle (val)
    -- types: a1: userdata, a2: string, a4: number, a5: userdata
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", a3)
    TextLabel.Text = a2
    TextLabel.TextColor3 = a5
    TextLabel.TextSize = if not UIStyle.isTouch() then a4 else math.max(a4, 15)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = a1

    return TextLabel
end

local function button(a1, a2, a3, a4)
    -- Line: 45
    -- upvalues: u550 (val), UIStyle (val)
    -- types: a1: userdata, a2: string, a3: number, a4: number
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Size = UDim2.fromOffset(a3, a4)
    TextButton.BackgroundColor3 = u550
    TextButton.BackgroundTransparency = 1
    local SemiBold = Enum.FontWeight.SemiBold
    TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    TextButton.Text = (string.gsub(string.upper(a2), "(.)", "%1 ")):sub(1, -2)
    TextButton.TextSize = if not UIStyle.isTouch() then 12 else 16
    TextButton.TextColor3 = u550
    TextButton.Parent = a1
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 2)
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = u550
    UIStroke.Transparency = 0.7
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = TextButton

    return TextButton, UIStroke
end

local function flash(a1) -- Line: 64; upvalues: TweenService (val); types: a1: userdata
    a1.BackgroundTransparency = 0.2
    TweenService:Create(
        a1,
        TweenInfo.new(0.25),
        {BackgroundTransparency = 1}
    ):Play()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Inventory"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 30
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = v3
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
CanvasGroup.Size = UDim2.fromOffset(880, 560)
CanvasGroup.BackgroundColor3 = v3
CanvasGroup.BackgroundTransparency = 0.12
CanvasGroup.BorderSizePixel = 0
CanvasGroup.Parent = ScreenGui
local v4 = Instance.new("UICorner", CanvasGroup)
v4.CornerRadius = UDim.new(0, 4)
v3 = Instance.new("UIStroke")
v3.Color = u550
v3.Transparency = 0.78
v3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v3.Parent = CanvasGroup
local u588 = Instance.new("UIScale")
u588.Parent = CanvasGroup
local Medium = Enum.FontWeight.Medium
local u624 = Instance.new("TextLabel")
u624.BackgroundTransparency = 1
u624.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
u624.Text = ""
u624.TextColor3 = u593
u624.TextSize = if not UIStyle.isTouch() then 11 else 15
u624.TextXAlignment = Enum.TextXAlignment.Left
u624.Parent = CanvasGroup
u624.TextSize = if not UIStyle.isTouch() then 11 else 17
u624.Position = UDim2.fromOffset(36, 26)
u624.Size = UDim2.fromOffset(400, 14)
local SemiBold = Enum.FontWeight.SemiBold
local u630 = Instance.new("TextLabel")
u630.BackgroundTransparency = 1
u630.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
u630.Text = ""
u630.TextColor3 = u550
u630.TextSize = if not UIStyle.isTouch() then 24 else 24
u630.TextXAlignment = Enum.TextXAlignment.Left
u630.Parent = CanvasGroup
u630.Position = UDim2.fromOffset(36, 42)
u630.Size = UDim2.fromOffset(700, 30)
local TextButton = Instance.new("TextButton")
TextButton.AnchorPoint = Vector2.new(1, 0)
TextButton.Position = UDim2.new(1, -24, 0, 26)
TextButton.Size = UDim2.fromOffset(40, 40)
TextButton.BackgroundTransparency = 1
TextButton.Text = ""
TextButton.Parent = CanvasGroup

for i, j in {45, -45} do
    Frame_2 = Instance.new("Frame")
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.fromScale(0.5, 0.5)
    Frame_2.Size = UDim2.fromOffset(20, 2)
    Frame_2.Rotation = j
    Frame_2.BackgroundColor3 = u550
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = TextButton
end

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = u550
UIStroke.Transparency = 0.7
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Parent = TextButton
local v5 = Instance.new("UICorner", TextButton)
v5.CornerRadius = UDim.new(0, 2)
local u643 = (function()
    -- Line: 146
    -- upvalues: CanvasGroup (val), u550 (val), UIStyle (val), button (val), u73 (val), u69 (val)
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Parent = CanvasGroup
    local SemiBold = Enum.FontWeight.SemiBold
    local v1 = Instance.new("TextLabel")
    v1.BackgroundTransparency = 1
    v1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    v1.Text = ""
    v1.TextColor3 = u550
    v1.TextSize = if not UIStyle.isTouch() then 12 else 15
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.Parent = Frame
    v1.Size = UDim2.new(1, -120, 0, 30)
    local v2 = if not UIStyle.isTouch() then 28 else 36
    local v3 = button(Frame, "", if not UIStyle.isTouch() then 110 else 130, v2)
    v3.AnchorPoint = Vector2.new(1, 0)
    v3.Position = UDim2.new(1, -8, 0, 1)
    local Frame_2 = Instance.new("Frame")
    Frame_2.Position = UDim2.fromOffset(0, 36)
    Frame_2.Size = UDim2.new(1, -8, 0, 1)
    Frame_2.BackgroundColor3 = u550
    Frame_2.BackgroundTransparency = 0.85
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = Frame
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Position = UDim2.fromOffset(0, 46)
    ScrollingFrame.Size = UDim2.new(1, 0, 1, -46)
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.ScrollBarThickness = 3
    ScrollingFrame.ScrollBarImageColor3 = u550
    ScrollingFrame.ScrollBarImageTransparency = 0.6
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    ScrollingFrame.CanvasSize = UDim2.new()
    ScrollingFrame.Selectable = false
    ScrollingFrame.Parent = Frame
    local UIGridLayout = Instance.new("UIGridLayout")
    UIGridLayout.CellSize = UDim2.fromOffset(u73.X, u73.Y)
    UIGridLayout.CellPadding = UDim2.fromOffset(8, 8)
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIGridLayout.Parent = ScrollingFrame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, 2)
    UIPadding.PaddingLeft = UDim.new(0, 2)
    UIPadding.Parent = ScrollingFrame
    local Medium = Enum.FontWeight.Medium
    local v4 = Instance.new("TextLabel")
    v4.BackgroundTransparency = 1
    v4.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
    v4.Text = ""
    v4.TextColor3 = u69
    v4.TextSize = if not UIStyle.isTouch() then 13 else 15
    v4.TextXAlignment = Enum.TextXAlignment.Left
    v4.Parent = Frame
    v4.Position = UDim2.fromOffset(0, 50)
    v4.Size = UDim2.new(1, 0, 0, 20)

    return {
        frame = Frame,
        head = v1,
        all = v3,
        grid = ScrollingFrame,
        empty = v4,
    }
end)()
u643.frame.Position = UDim2.fromOffset(36, 96)
u643.frame.Size = UDim2.new(1, -64, 1, -170)
local v6 = Instance.new("Frame")
v6.AnchorPoint = Vector2.new(0, 1)
v6.Position = UDim2.new(0, 36, 1, -24)
v6.Size = UDim2.new(1, -72, 0, 40)
v6.BackgroundTransparency = 1
v6.Parent = CanvasGroup
local Medium_2 = Enum.FontWeight.Medium
local u647 = Instance.new("TextLabel")
u647.BackgroundTransparency = 1
u647.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium_2)
u647.Text = ""
u647.TextColor3 = u593
u647.TextSize = if not UIStyle.isTouch() then 13 else 15
u647.TextXAlignment = Enum.TextXAlignment.Left
u647.Parent = v6
u647.Size = UDim2.new(1, -420, 1, 0)
local SemiBold_2 = Enum.FontWeight.SemiBold
local u650 = Instance.new("TextLabel")
u650.BackgroundTransparency = 1
u650.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold_2)
u650.Text = ""
u650.TextColor3 = u550
u650.TextSize = if not UIStyle.isTouch() then 12 else 15
u650.TextXAlignment = Enum.TextXAlignment.Left
u650.Parent = v6
u650.AnchorPoint = Vector2.new(1, 0)
u650.Position = UDim2.new(1, -330, 0, 0)
u650.Size = UDim2.fromOffset(80, 40)
u650.TextXAlignment = Enum.TextXAlignment.Right
local u546 = {}
local v7 = nil
local v8 = nil

for k, n in u596, v7, v8 do
    v2 = if not UIStyle.isTouch() then 40 else 56
    v1 = button(v6, if n ~= "all" then tostring(n) else "All", if not UIStyle.isTouch() then 70 else 76, v2)
    v1.AnchorPoint = Vector2.new(1, 0)
    v1.Position = UDim2.new(1, -(4 - k) * 80, 0, 0)
    u546[k] = v1
end

local u396 = nil
local u397 = false
local u398 = false
local u399 = {}
local u400 = nil
local u401 = nil
local u402 = nil
local u403 = {}
local u404 = {}
local u405 = nil
local u406 = 1

local function padCell() -- Line: 229; upvalues: u400 (ref), u403 (val), u405 (ref), u404 (val), u406 (ref)
    return (if not u400 then nil else u403[u400])
        or (if not u405 then nil else u403[u405]) or u404[math.min(u406, #u404)]
end

local function findStack(a1, a2) -- Line: 233; types: a1: table, a2: string
    for i, j in a1 do
        if j.key == a2 then
            return j
        end
    end

    return nil
end

local function cell(a1, a2, a3)
    -- Line: 242
    -- upvalues: u550 (val), u400 (ref), UIStyle (val), u593 (val), u403 (val), u404 (val), u405 (ref), u406 (ref)
    -- upvalues: u402 (ref), u546 (val)
    -- types: a1: userdata, a2: table, a3: number
    local v1
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Text = ""
    TextButton.BackgroundColor3 = u550
    TextButton.BackgroundTransparency = 0.95
    TextButton.LayoutOrder = a3
    TextButton.Parent = a1
    local v2 = Instance.new("UICorner", TextButton)
    v2.CornerRadius = UDim.new(0, 3)
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = u550
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local u26 = u400 == a2.key
    UIStroke.Transparency = if not u26 then 0.88 else 0
    UIStroke.Thickness = if not u26 then 1 else 1.5
    UIStroke.Parent = TextButton
    v2 = Instance.new("Frame")
    v2.BackgroundTransparency = 1
    v2.Position = UDim2.fromOffset(12, 8)
    v2.Size = UDim2.fromOffset(64, 64)
    v2.Parent = TextButton
    local ItemIcon = _G.ItemIcon

    if ItemIcon then
        v1 = ItemIcon(v2, a2.key, a2.color)
        v1.Size = UDim2.fromScale(1, 1)
        v1.Position = UDim2.new()
    end

    v1 = "x" .. a2.n
    local SemiBold = Enum.FontWeight.SemiBold
    local v3 = Instance.new("TextLabel")
    v3.BackgroundTransparency = 1
    v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    v3.Text = v1
    v3.TextColor3 = u550
    v3.TextSize = if not UIStyle.isTouch() then 12 else 15
    v3.TextXAlignment = Enum.TextXAlignment.Left
    v3.Parent = TextButton
    v3.AnchorPoint = Vector2.new(1, 0)
    v3.Position = UDim2.new(1, -6, 0, 4)
    v3.Size = UDim2.fromOffset(50, 14)
    v3.TextXAlignment = Enum.TextXAlignment.Right
    local name = a2.name
    local Medium = Enum.FontWeight.Medium
    v3 = Instance.new("TextLabel")
    v3.BackgroundTransparency = 1
    v3.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
    v3.Text = name
    v3.TextColor3 = u593
    v3.TextSize = if not UIStyle.isTouch() then 11 else 15
    v3.TextXAlignment = Enum.TextXAlignment.Left
    v3.Parent = TextButton
    v3.Position = UDim2.new(0, 4, 1, -26)
    v3.Size = UDim2.new(1, -8, 0, 20)
    v3.TextXAlignment = Enum.TextXAlignment.Center
    v3.TextScaled = true
    v2 = Instance.new("UITextSizeConstraint")
    v2.MaxTextSize = 11
    v2.Parent = v3
    u403[a2.key] = TextButton
    u404[a3] = TextButton

    TextButton.SelectionGained:Connect(function()
        -- Line: 283
        -- upvalues: u405 (upval), u406 (upval), a2 (val), a3 (val)
        u405 = a2.key
        u406 = a3
    end)

    TextButton.Activated:Connect(function()
        -- Line: 286
        -- upvalues: UIStyle (upval), u400 (upval), u26 (val), a2 (val), u402 (upval), u546 (upval)
        local v1 = UIStyle.GamepadUI.isPad()
        u400 = if not u26 then a2.key else if v1 then a2.key else nil

        u402()

        if v1 then
            UIStyle.GamepadUI.select(u546[1])
        end
    end)
end

local function fill(a1, a2, a3)
    -- Line: 296
    -- upvalues: u403 (val), u404 (val), cell (val)
    -- types: a1: table, a2: table, a3: string
    for i, j in a1.grid:GetChildren() do
        if j:IsA("GuiObject") then
            j:Destroy()
        end
    end

    table.clear(u403)
    table.clear(u404)

    local v1 = 0

    for k, n in a2 do
        cell(a1.grid, n, k)

        v1 = v1 + n.n
    end

    a1.empty.Text = if #a2 ~= 0 then "" else a3

    return v1
end

function u402()
    -- Line: 313
    -- upvalues: u400 (ref), u399 (ref), fill (val), u643 (val), u397 (ref), u398 (ref), UIStyle (val), u647 (val)
    -- upvalues: u650 (val), u546 (val), u403 (val)
    local v1, v2, v3, v4

    if u400 then
        v2 = u400
        v3 = u399

        for i, j in v3 do
            if j.key == v2 then
                if not j then
                    u400 = nil
                end

                v3 = if u397 then
                    "Empty. Deposit logs, stones, ore and food at the crate."
                else
                    if not u398 then
                        "Empty."
                    else
                        "Empty. Hold something and press "
                            .. (UIStyle.GamepadUI.hint(require(((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Keybinds")).label("interact2"), Enum.KeyCode.DPadUp))
                                .. " at the chest to put it in."
                v1 = fill(u643, u399, v3)
                u643.head.Text = ((string.gsub(string.upper(if u397 then "Stored" else if not u398 then "In the bag" else "Stored"), "(.)", "%1 ")):sub(1, -2))
                    .. "   " .. v1
                u643.all.Text = (string.gsub(string.upper("Take all"), "(.)", "%1 ")):sub(1, -2)
                u643.all.Visible = v1 > 0
                v1 = u400

                if v1 then
                    v2 = u400
                    v3 = u399

                    for k, n in v3 do
                        if n.key == v2 then
                            v1 = n

                            if not v1 then
                                u647.Text = "Pick a stack to take it."
                                u650.Text = ""
                            else
                                u647.Text = v1.name .. "  x" .. v1.n
                                u650.Text = (string.gsub(string.upper("Take"), "(.)", "%1 ")):sub(1, -2)
                            end

                            v2 = nil
                            v3 = nil

                            for m, i5 in u546, v2, v3 do
                                v4 = v1 ~= nil
                                i5.Visible = v4
                                v4 = if not u400 then nil else u403[u400]
                                i5.NextSelectionUp = v4
                            end

                            return
                        end
                    end

                    v1 = nil
                end

                if not v1 then
                    u647.Text = "Pick a stack to take it."
                    u650.Text = ""
                else
                    u647.Text = v1.name .. "  x" .. v1.n
                    u650.Text = (string.gsub(string.upper("Take"), "(.)", "%1 ")):sub(1, -2)
                end

                v2 = nil
                v3 = nil

                for i6, i7 in u546, v2, v3 do
                    v4 = v1 ~= nil
                    i7.Visible = v4
                    v4 = if not u400 then nil else u403[u400]
                    i7.NextSelectionUp = v4
                end

                return
            end
        end

        if true then
            u400 = nil
        end
    end

    v3 = if u397 then
        "Empty. Deposit logs, stones, ore and food at the crate."
    else
        if not u398 then
            "Empty."
        else
            "Empty. Hold something and press "
                .. (UIStyle.GamepadUI.hint(require(((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("Keybinds")).label("interact2"), Enum.KeyCode.DPadUp))
                    .. " at the chest to put it in."
    v1 = fill(u643, u399, v3)
    u643.head.Text = ((string.gsub(string.upper(if u397 then "Stored" else if not u398 then "In the bag" else "Stored"), "(.)", "%1 ")):sub(1, -2))
        .. "   " .. v1
    u643.all.Text = (string.gsub(string.upper("Take all"), "(.)", "%1 ")):sub(1, -2)
    u643.all.Visible = v1 > 0
    v1 = u400

    if v1 then
        v2 = u400
        v3 = u399

        for i8, i9 in v3 do
            if i9.key == v2 then
                v1 = i9

                if not v1 then
                    u647.Text = "Pick a stack to take it."
                    u650.Text = ""
                else
                    u647.Text = v1.name .. "  x" .. v1.n
                    u650.Text = (string.gsub(string.upper("Take"), "(.)", "%1 ")):sub(1, -2)
                end

                v2 = nil
                v3 = nil

                for i10, i11 in u546, v2, v3 do
                    v4 = v1 ~= nil
                    i11.Visible = v4
                    v4 = if not u400 then nil else u403[u400]
                    i11.NextSelectionUp = v4
                end

                return
            end
        end

        v1 = nil
    end

    if not v1 then
        u647.Text = "Pick a stack to take it."
        u650.Text = ""
    else
        u647.Text = v1.name .. "  x" .. v1.n
        u650.Text = (string.gsub(string.upper("Take"), "(.)", "%1 ")):sub(1, -2)
    end

    v2 = nil
    v3 = nil

    for i12, i13 in u546, v2, v3 do
        v4 = v1 ~= nil
        i13.Visible = v4
        v4 = if not u400 then nil else u403[u400]
        i13.NextSelectionUp = v4
    end
end

local function send(a1, a2, a3) -- Line: 335; upvalues: u396 (ref), Container (val); types: a1: string, a2: string
    if u396 then
        Container:FireServer(a1, u396, a2, a3)
    end
end

for m, i5 in u546 do
    i5.Activated:Connect(function()
        -- Line: 342
        -- upvalues: u400 (ref), i5 (val), TweenService (val), u596 (val), m (val), u396 (ref), Container (val)
        if u400 then
            i5.BackgroundTransparency = 0.2
            TweenService:Create(
                i5,
                TweenInfo.new(0.25),
                {BackgroundTransparency = 1}
            ):Play()

            local v1 = u400
            local v2 = u596[m]

            if u396 then
                Container:FireServer("take", u396, v1, v2)
            end
        end
    end)
end

u643.all.Activated:Connect(function()
    -- Line: 349
    -- upvalues: u643 (val), TweenService (val), u396 (ref), Container (val)
    local all = u643.all
    all.BackgroundTransparency = 0.2

    TweenService:Create(
        all,
        TweenInfo.new(0.25),
        {BackgroundTransparency = 1}
    ):Play()

    if u396 then
        Container:FireServer("take", u396, "*", "all")
    end
end)

local function hide()
    -- Line: 355
    -- upvalues: u396 (ref), Container (val), u400 (ref), UIStyle (val), ContextActionService (val), TweenService (val)
    -- upvalues: CanvasGroup (val), Frame (val), ScreenGui (val)
    if not u396 then
        return
    end

    Container:FireServer("close", u396)

    u396 = nil
    u400 = nil

    UIStyle.panelOpen(false, "inventory")
    ContextActionService:UnbindAction("InventoryClose")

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

    v1.Completed:Once(function() -- Line: 367; upvalues: u396 (upval), ScreenGui (upval)
        if not u396 then
            ScreenGui.Enabled = false
        end
    end)
end

TextButton.Activated:Connect(hide)
UIStyle.tapOutside(ScreenGui, hide, CanvasGroup)

Container.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 376
    -- upvalues: u396 (ref), hide (val), Container (val), u397 (ref), u398 (ref), u399 (ref), u624 (val), u630 (val)
    -- upvalues: u400 (ref), u405 (ref), u406 (ref), UIStyle (val), u588 (val), CanvasGroup (val), TextButton (val)
    -- upvalues: padCell (val), LocalPlayer (val), u401 (ref), Sfx (val), ScreenGui (val), Frame (val)
    -- upvalues: TweenService (val), ContextActionService (val), u402 (ref)
    -- types: a1: string, a2: string, a3: string?
    local v1

    if a1 == "close" then
        if u396 == a2 then
            hide()
        end

        return
    end

    if a1 ~= "view" then
        return
    end

    if u396 ~= a2 and u396 then
        Container:FireServer("close", u396)
    end

    u396 = a2
    u397 = string.sub(a2, 1, 1) == "s"
    local v2 = string.sub(a2, 1, 2) == "xd"
    local v3 = false

    if string.sub(a2, 1, 1) == "x" then
        v3 = not v2
    end

    u398 = v3
    u399 = a4
    u624.Text = (string.gsub(string.upper(if not u397 then if not u398 then if not v2 then "Dropped bag" else "Downed" else "Your nation" else "Town hall"), "(.)", "%1 ")):sub(1, -2)
    u630.Text = (string.gsub(string.upper(a3 or ""), "(.)", "%1 ")):sub(1, -2)

    if v1 then
        local v4
        u400 = nil
        u405 = nil
        u406 = 1
        v3, v4 = UIStyle.fitTall(880, 560, 0.85)
        u588.Scale = v3
        CanvasGroup.Size = UDim2.fromOffset(880, v4)
        v2 = if not UIStyle.isTouch() then 40 else UIStyle.minHit(u588.Scale) + 4
        TextButton.Size = UDim2.fromOffset(v2, v2)
        TextButton.Position = UDim2.new(1, -16, 0, 14)

        UIStyle.panelOpen(true, "inventory", CanvasGroup, padCell)

        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        u401 = UIStyle.GamepadUI.spot(HumanoidRootPart)

        if HumanoidRootPart and not u397 and not u398 then
            Sfx.at(Sfx.Pickup, HumanoidRootPart.Position)
        end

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
            "InventoryClose",
            function(a1, a2) -- Line: 423; upvalues: hide (upval)
                if a2 == Enum.UserInputState.Begin then
                    hide()
                end

                return Enum.ContextActionResult.Sink
            end,
            false,
            Backspace,
            ButtonB
        )
    end

    u402()
end)

task.spawn(function() -- Line: 434; upvalues: u396 (ref), LocalPlayer (val), UIStyle (val), u401 (ref), hide (val)
    local Character, HumanoidRootPart

    while true do
        task.wait(0.25)

        if u396 then
            Character = LocalPlayer.Character
            HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if not HumanoidRootPart or UIStyle.GamepadUI.left(u401, HumanoidRootPart, 12) then
                hide()
            end
        end
    end
end)