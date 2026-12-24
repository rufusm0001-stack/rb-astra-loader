-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.TownHall
-- Decompile time: 29.22 ms

local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Planet = require(Shared:WaitForChild("Planet"))
local PlanetNodes = require(Shared:WaitForChild("PlanetNodes"))
local TownHall = require(Shared:WaitForChild("TownHall"))
local BuildPlans = require(Shared:WaitForChild("BuildPlans"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local Keybinds = require(Shared:WaitForChild("Keybinds"))
local Sfx = require(Shared:WaitForChild("Sfx"))
local PlanetShape = require(Shared:WaitForChild("PlanetShape"))
local LocalPlayer = Players.LocalPlayer
local u1029 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("TownHall")
local Nations = ReplicatedStorage:WaitForChild("Nations")

local function toast(a1) -- Line: 40; types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(a1)
    end
end

local function myNation() -- Line: 48; upvalues: LocalPlayer (val), Nations (val)
    local Attribute = LocalPlayer:GetAttribute("Nation")

    if type(Attribute) == "number" then
        return (Nations:FindFirstChild((tostring(Attribute))))
    end

    return nil
end

local function stillAsked() -- Line: 54; upvalues: LocalPlayer (val), Nations (val)
    local Attribute = LocalPlayer:GetAttribute("Nation")
    local v1 = if type(Attribute) ~= "number" then
        nil
    else
        Nations:FindFirstChild((tostring(Attribute)))
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if (v1:GetAttribute("LeaderId")) == LocalPlayer.UserId then
            v2 = v1:GetAttribute("Hall") == nil
        end
    end

    return v2
end

local Ruins = ReplicatedStorage:WaitForChild("Ruins")
local u103 = false

local function refreshHalls() -- Line: 63; upvalues: PlanetNodes (val), Nations (val), Ruins (val), u103 (ref)
    local Attribute, Attribute_2, Attribute_3, Attribute_4, halls_2, halls_3, v1
    table.clear(PlanetNodes.halls)

    for i, j in Nations:GetChildren() do
        Attribute_3 = j:GetAttribute("Hall")

        if typeof(Attribute_3) == "CFrame" then
            Attribute_4 = j:GetAttribute("Planet")
            halls_3 = PlanetNodes.halls
            v1 = PlanetNodes.halls[Attribute_4] or {}
            halls_3[Attribute_4] = v1

            table.insert(PlanetNodes.halls[Attribute_4], Attribute_3)
        end
    end

    for k, n in Ruins:GetChildren() do
        Attribute = n:GetAttribute("At")

        if n:GetAttribute("Hall") == true and typeof(Attribute) == "CFrame" then
            Attribute_2 = n:GetAttribute("Planet")
            halls_2 = PlanetNodes.halls
            v1 = PlanetNodes.halls[Attribute_2] or {}
            halls_2[Attribute_2] = v1

            table.insert(PlanetNodes.halls[Attribute_2], Attribute)
        end
    end

    if u103 then
        return
    end

    u103 = true
    task.defer(function() -- Line: 85; upvalues: u103 (upval)
        u103 = false
        local RedrawPlants = _G.RedrawPlants

        if RedrawPlants then
            RedrawPlants()
        end
    end)
end

for i, j in Nations:GetChildren() do
    (j:GetAttributeChangedSignal("Hall")):Connect(refreshHalls)
end

Ruins.ChildAdded:Connect(function(a1) -- Line: 96; upvalues: refreshHalls (val)
    (a1:GetAttributeChangedSignal("At")):Connect(refreshHalls)
    refreshHalls()
end)

Ruins.ChildRemoved:Connect(refreshHalls)
refreshHalls()

local u131 = nil

for k, n in Nations:GetChildren() do
    for m, i5 in {"Hall", "LeaderId"} do
        (n:GetAttributeChangedSignal(i5)):Connect(function()
            -- Line: 106
            -- upvalues: u131 (ref), n (val), LocalPlayer (val), Nations (val)
            if u131 then
                local v1 = n
                local Attribute = LocalPlayer:GetAttribute("Nation")
                local v2 = if type(Attribute) ~= "number" then
                    nil
                else
                    Nations:FindFirstChild((tostring(Attribute)))

                if v1 == v2 then
                    local Attribute_2 = LocalPlayer:GetAttribute("Nation")
                    v2 = if type(Attribute_2) ~= "number" then
                        nil
                    else
                        Nations:FindFirstChild((tostring(Attribute_2)))
                    v1 = false

                    if v2 ~= nil then
                        v1 = false

                        if (v2:GetAttribute("LeaderId")) == LocalPlayer.UserId then
                            v1 = v2:GetAttribute("Hall") == nil
                        end
                    end

                    if not v1 then
                        u131()
                    end
                end
            end
        end)
    end
end

local function font(a1) -- Line: 116
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local function spaced(a1) -- Line: 119; types: a1: string
    return (string.gsub(a1, "(.)", "%1 ")):sub(1, -2)
end

local u151 = Color3.new(1, 1, 1)
local u156 = Color3.fromRGB(8, 8, 10)
local v1 = Color3.fromRGB(150, 150, 156)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TownHall"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 20
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

for i6, i7 in {"MutantCard", "Transition"} do
    (LocalPlayer:GetAttributeChangedSignal(i7)):Connect(function()
        -- Line: 133
        -- upvalues: ScreenGui (val), LocalPlayer (val)
        local v1 = false

        if LocalPlayer:GetAttribute("MutantCard") ~= true then
            v1 = LocalPlayer:GetAttribute("Transition") ~= true
        end

        ScreenGui.Enabled = v1
    end)
end

local function text(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 138
    -- types: a1: userdata, a2: string, a4: number, a5: CFrame, a6: CFrame, a7: userdata
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = a5
    TextLabel.Size = a6
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", a3)
    TextLabel.Text = a2
    TextLabel.TextColor3 = a7
    TextLabel.TextSize = a4
    TextLabel.TextWrapped = true
    TextLabel.TextXAlignment = a8 or Enum.TextXAlignment.Left
    TextLabel.Parent = a1

    return TextLabel
end

local function button(a1, a2, a3, a4)
    -- Line: 153
    -- upvalues: u151 (val), u156 (val)
    -- types: a1: userdata, a2: string, a3: boolean, a4: userdata
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Size = UDim2.fromOffset(a4.X, a4.Y)
    TextButton.BackgroundColor3 = if not a3 then u156 else u151
    TextButton.BackgroundTransparency = if not a3 then 0.25 else 0
    local SemiBold = if not a3 then Enum.FontWeight.Medium else Enum.FontWeight.SemiBold
    TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    TextButton.Text = (string.gsub(a2, "(.)", "%1 ")):sub(1, -2)
    TextButton.TextColor3 = if not a3 then u151 else u156
    TextButton.TextSize = if not a3 then 14 else 16
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 2)
    UICorner.Parent = TextButton

    if not a3 then
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = u151
        UIStroke.Transparency = 0.6
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Parent = TextButton
    end

    TextButton.Parent = a1

    return TextButton
end

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = u156
Frame.BackgroundTransparency = 1
Frame.BorderSizePixel = 0
Frame.Visible = false
Frame.Parent = ScreenGui
local Frame_2 = Instance.new("Frame")
Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
Frame_2.Position = UDim2.fromScale(0.5, 0.5)
Frame_2.Size = UDim2.fromOffset(600, 300)
Frame_2.BackgroundColor3 = u156
Frame_2.BackgroundTransparency = 0.08
Frame_2.Parent = Frame
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 4)
UICorner.Parent = Frame_2
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = u151
UIStroke.Transparency = 0.6
UIStroke.Parent = Frame_2
local UIScale = Instance.new("UIScale")
UIScale.Scale = UIStyle.fitScale(600, 300, 1, 0.8)
UIScale.Parent = Frame_2
local Medium = Enum.FontWeight.Medium
local v2 = UDim2.fromOffset(40, 34)
local v3 = UDim2.new(1, -80, 0, 18)
local u252 = Instance.new("TextLabel")
u252.BackgroundTransparency = 1
u252.Position = v2
u252.Size = v3
u252.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
u252.Text = ""
u252.TextColor3 = u151
u252.TextSize = 12
u252.TextWrapped = true
u252.TextXAlignment = Enum.TextXAlignment.Left
u252.Parent = Frame_2
u252.TextTransparency = 0.45
local v4 = (string.gsub("PLACE YOUR TOWN HALL", "(.)", "%1 ")):sub(1, -2)
local Light = Enum.FontWeight.Light
v3 = UDim2.fromOffset(40, 56)
local v5 = UDim2.new(1, -80, 0, 42)
local TextLabel = Instance.new("TextLabel")
TextLabel.BackgroundTransparency = 1
TextLabel.Position = v3
TextLabel.Size = v5
TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Light)
TextLabel.Text = v4
TextLabel.TextColor3 = u151
TextLabel.TextSize = 30
TextLabel.TextWrapped = true
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Parent = Frame_2
local Regular = Enum.FontWeight.Regular
v2 = UDim2.fromOffset(40, 112)
v3 = UDim2.new(1, -80, 0, 70)
local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.Position = v2
TextLabel_2.Size = v3
TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Regular)
TextLabel_2.Text = "Your people need a home. Find flat ground and build your town hall."
TextLabel_2.TextColor3 = v1
TextLabel_2.TextSize = 15
TextLabel_2.TextWrapped = true
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.Parent = Frame_2
v1 = button(Frame_2, "LATER", false, Vector2.new(140, 50))
v1.Position = UDim2.new(0, 40, 1, -84)
local u343 = button(Frame_2, "PLACE IT", true, Vector2.new(220, 50))
u343.AnchorPoint = Vector2.new(1, 0)
u343.Position = UDim2.new(1, -40, 1, -84)
local u362 = button(ScreenGui, "PLACE TOWN HALL", true, Vector2.new(230, 40))
u362.AnchorPoint = Vector2.new(0.5, 0)
u362.Position = UDim2.new(0.5, 0, 0, 70)
u362.TextSize = 13
u362.Visible = false
local Frame_3 = Instance.new("Frame")
Frame_3.AnchorPoint = Vector2.new(0.5, 1)
v5 = if not UIStyle.isTouch() then
    UDim2.new(0.5, 0, 1, -150)
else
    UDim2.new(0.5, 0, 1, -6)
Frame_3.Position = v5

local function barSize() -- Line: 225; upvalues: UIStyle (val)
    local X = workspace.CurrentCamera.ViewportSize.X
    return UDim2.fromOffset(math.min(if not UIStyle.isTouch() then 520 else 420, (if not (X > 100) then 700 else X) - 24), 96)
end

local X = workspace.CurrentCamera.ViewportSize.X
local fromOffset = UDim2.fromOffset
local v6 = (if not (X > 100) then 700 else X) - 24
Frame_3.Size = fromOffset(math.min(if not UIStyle.isTouch() then 520 else 420, v6), 96)
Frame_3.BackgroundTransparency = 1
Frame_3.Visible = false
Frame_3.Parent = ScreenGui
local Frame_4 = Instance.new("Frame")
Frame_4.AnchorPoint = Vector2.new(0.5, 0.5)
Frame_4.Position = UDim2.fromScale(0.5, 0.5)
Frame_4.Size = UDim2.fromOffset(8, 8)
Frame_4.BackgroundColor3 = u151
Frame_4.Visible = false
Frame_4.Parent = ScreenGui
local UICorner_2 = Instance.new("UICorner")
UICorner_2.CornerRadius = UDim.new(0.5, 0)
UICorner_2.Parent = Frame_4
local UIStroke_2 = Instance.new("UIStroke")
UIStroke_2.Color = u156
UIStroke_2.Thickness = 1.5
UIStroke_2.Parent = Frame_4

;(Frame:GetPropertyChangedSignal("Visible")):Connect(function()
    -- Line: 251
    -- upvalues: UIStyle (val), Frame (val), Frame_2 (val), u343 (val), u362 (val)
    UIStyle.panelOpen(
        Frame.Visible,
        "hallCard",
        Frame_2,
        u343,
        nil,
        function() -- Line: 252; upvalues: Frame (upval), u362 (upval)
            Frame.Visible = false
            u362.Visible = true
        end
    )
end)

;(Frame_3:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 257; upvalues: UIStyle (val), Frame_3 (val)
    UIStyle.panelOpen(Frame_3.Visible, "hallPlace")
end)

local SemiBold = Enum.FontWeight.SemiBold
local v7 = UDim2.fromOffset(0, 0)
local v8 = UDim2.new(1, 0, 0, 22)
local Center = Enum.TextXAlignment.Center
local u509 = Instance.new("TextLabel")
u509.BackgroundTransparency = 1
u509.Position = v7
u509.Size = v8
u509.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
u509.Text = ""
u509.TextColor3 = u151
u509.TextSize = 16
u509.TextWrapped = true
u509.TextXAlignment = Center or Enum.TextXAlignment.Left
u509.Parent = Frame_3
u509.TextStrokeTransparency = 0.6

local function touchNow() -- Line: 262; upvalues: UIStyle (val)
    return UIStyle.isTouch()
end

v8 = if not UIStyle.isTouch() then
    "Click to place   ·   "
        .. (Keybinds.label("placeRotate"))
            .. " to turn 90°   ·   " .. (Keybinds.label("remove")) .. " to cancel"
else
    "Aim with the middle of the screen"
local Medium_2 = Enum.FontWeight.Medium
local v9 = UDim2.fromOffset(0, 24)
local v10 = UDim2.new(1, 0, 0, 18)
local Center_2 = Enum.TextXAlignment.Center
local u559 = Instance.new("TextLabel")
u559.BackgroundTransparency = 1
u559.Position = v9
u559.Size = v10
u559.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium_2)
u559.Text = v8
u559.TextColor3 = u151
u559.TextSize = 13
u559.TextWrapped = true
u559.TextXAlignment = Center_2 or Enum.TextXAlignment.Left
u559.Parent = Frame_3
u559.TextTransparency = 0.3
u559.TextStrokeTransparency = 0.7
local u581 = Instance.new("Frame")
u581.BackgroundTransparency = 1
u581.Position = UDim2.fromOffset(0, 50)
u581.Size = UDim2.new(1, 0, 0, 44)
u581.Parent = Frame_3
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = u581
v8 = button(u581, "CANCEL", false, Vector2.new(120, 44))
v6 = button(u581, "TURN", false, Vector2.new(120, 44))
local u634 = button(u581, "PLACE", true, Vector2.new(160, 44))
local u635 = false
local u636 = nil
local u637 = 0
local u638 = nil
local u639 = 0
local u640 = nil
local u641 = nil
local u642 = nil
local u643 = -1
local u644 = nil

local function rootPart() -- Line: 297; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local u654 = RaycastParams.new()
u654.FilterType = Enum.RaycastFilterType.Exclude

local function aimPoint() -- Line: 306; upvalues: UIStyle (val), UserInputService (val), u654 (val)
    local CurrentCamera = workspace.CurrentCamera
    local MouseLocation = if UIStyle.isTouch() then
        CurrentCamera.ViewportSize / 2
    else
        if not UIStyle.GamepadUI.isPad() then
            UserInputService:GetMouseLocation()
        else
            CurrentCamera.ViewportSize / 2
    local v1 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
    local v2 = workspace:Raycast(v1.Origin, v1.Direction * 600, u654)

    return v2 and v2.Position
end

local function update()
    -- Line: 314
    -- upvalues: LocalPlayer (val), aimPoint (val), u636 (ref), u640 (ref), u641 (ref), u509 (val), Planet (val)
    -- upvalues: u642 (ref), u637 (ref), u643 (ref), u639 (ref), u638 (ref), TownHall (val), Nations (val)
    -- upvalues: PlanetNodes (val), BuildPlans (val), u634 (val)
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
    local v2 = aimPoint()

    if v1 and v2 and u636 then
        local v3 = Planet.nearest(v1.Position)

        if not u642 or 0.5 < (v2 - u642).Magnitude or u637 ~= u643 then
            local v4 = u637
            u642 = v2
            u643 = v4
            local Unit = (v2 - v3.center).Unit
            u639 = u637
            u638 = Unit
            local v5, v6 = TownHall.site(v3, Unit, u639)
            local Attribute = LocalPlayer:GetAttribute("Nation")
            v4 = if type(Attribute) ~= "number" then
                nil
            else
                Nations:FindFirstChild((tostring(Attribute)))

            if not v4 then
                if v5 and TownHall.REACH < (v5.Position - v1.Position).Magnitude then
                    v5 = nil
                    v6 = "Too far away"
                end
            elseif Planet.list[v4:GetAttribute("Planet")] ~= v3 then
                v5 = nil
                v6 = "Build it on your home planet"
            elseif v5 and TownHall.REACH < (v5.Position - v1.Position).Magnitude then
                v5 = nil
                v6 = "Too far away"
            end

            u640 = v5
            u641 = v6
        end

        v1 = u640
            or PlanetNodes.baseAt(v3, u638, (v2 - v3.center).Magnitude - v3.radius, u639)
        local placeBlueprint = BuildPlans.placeBlueprint
        local v7 = u640 ~= nil

        placeBlueprint(u636, v1, v7)

        u636.Parent = workspace
        u509.Text = not u640 and u641 or ""
        u634.BackgroundTransparency = if not u640 then 0.6 else 0

        return
    end

    if u636 then
        u636.Parent = nil
    end

    u640 = nil
    u641 = "Aim at the ground"
    u509.Text = u641
end

local function stopPlacing(a1)
    -- Line: 349
    -- upvalues: u635 (ref), u644 (ref), u636 (ref), ContextActionService (val), Keybinds (val), Frame_3 (val)
    -- upvalues: Frame_4 (val), u362 (val)
    -- types: a1: boolean
    if not u635 then
        return
    end

    u635 = false

    if u644 then
        u644:Disconnect()

        u644 = nil
    end

    if u636 then
        u636:Destroy()

        u636 = nil
    end

    ContextActionService:UnbindAction("HallPlace")
    Keybinds.unbind("HallTurn")

    Frame_3.Visible = false
    Frame_4.Visible = false
    u362.Visible = a1
end

local function faceYaw() -- Line: 379; upvalues: LocalPlayer (val), Planet (val), PlanetNodes (val), u638 (ref)
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")

    if not v1 then
        return nil
    end

    local v2 = Planet.nearest(v1.Position)
    v2 = (PlanetNodes.baseAt(v2, u638 or (v1.Position - v2.center).Unit, 0, 0)):VectorToObjectSpace(workspace.CurrentCamera.CFrame.LookVector)

    if (math.abs(v2.X)) + math.abs(v2.Z) < 0.001 then
        return nil
    end

    return (math.atan2(v2.X, v2.Z))
end

local function startPlacing()
    -- Line: 397
    -- upvalues: u635 (ref), LocalPlayer (val), PlanetShape (val), Planet (val), Frame (val), u362 (val), Frame_3 (val)
    -- upvalues: UIStyle (val), u581 (val), u559 (val), Keybinds (val), Frame_4 (val), u636 (ref), BuildPlans (val)
    -- upvalues: TownHall (val), u654 (val), u642 (ref), u643 (ref), u638 (ref), u637 (ref), faceYaw (val)
    -- upvalues: ContextActionService (val), u640 (ref), u1029 (val), u639 (ref), u641 (ref), stopPlacing (val)
    -- upvalues: u644 (ref), RunService (val), update (val)
    if u635 then
        return
    end

    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
    local biome = v1 and PlanetShape.get(Planet.nearest(v1.Position)).cfg.biome

    if not biome then
        return
    end

    u635 = true
    Frame.Visible = false
    u362.Visible = false
    local X = workspace.CurrentCamera.ViewportSize.X
    local fromOffset = UDim2.fromOffset
    local v2 = (if not (X > 100) then 700 else X) - 24
    Frame_3.Size = fromOffset(math.min(if not UIStyle.isTouch() then 520 else 420, v2), 96)
    Frame_3.Visible = true
    u581.Visible = UIStyle.isTouch()
    u559.Text = if not UIStyle.isTouch() then
        "Click to place   ·   "
            .. (Keybinds.label("placeRotate"))
                .. " to turn 90°   ·   " .. (Keybinds.label("remove")) .. " to cancel"
    else
        "Aim with the middle of the screen"
    u559.Visible = not UIStyle.isTouch()
    local v3 = UIStyle.GamepadUI.isPad()
    Frame_4.Visible = v3 or UIStyle.isTouch()

    if v3 then
        local cap = UIStyle.GamepadUI.cap
        u559.Text = string.format("Aim with the middle of the screen   ·   %s place   ·   %s turn 90°   ·   %s cancel", cap(Enum.KeyCode.ButtonR2), cap(Enum.KeyCode.ButtonY), cap(Enum.KeyCode.ButtonB))
    end

    u559.TextSize = if not v3 then 13 else 17
    u636 = BuildPlans.blueprintFrom(TownHall.build(CFrame.identity, biome), false)
    u654.FilterDescendantsInstances = {LocalPlayer.Character, u636}
    u642 = nil
    u643 = -1
    u638 = nil
    u637 = math.floor(((faceYaw()) or 0) / 1.5707963267948966 + 0.5) * 1.5707963267948966
    local v4 = Enum.ContextActionPriority.High.Value + 100
    local MouseButton1 = Enum.UserInputType.MouseButton1
    local ButtonR2 = Enum.KeyCode.ButtonR2

    ContextActionService:BindActionAtPriority(
        "HallPlace",
        function(a1, a2) -- Line: 428; upvalues: u640 (upval), u638 (upval), u1029 (upval), u639 (upval), u641 (upval)
            if a2 == Enum.UserInputState.Begin then
                if not u640 or not u638 then
                    local v1 = u641 or "Can't build here"
                    local ShowToast = _G.ShowToast

                    if ShowToast then
                        ShowToast(v1)
                    end
                else
                    u1029:FireServer("place", u638, u639)
                end
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        v4,
        MouseButton1,
        ButtonR2
    )

    local bind = Keybinds.bind
    local v5 = Enum.ContextActionPriority.High.Value + 100

    bind(
        "HallTurn",
        {"placeRotate", "remove"},
        function(a1, a2, a3)
            -- Line: 434
            -- upvalues: Keybinds (upval), UIStyle (upval), stopPlacing (upval), u637 (upval)
            if Keybinds.fromPad(a3) and UIStyle.GamepadUI.anyOpen() then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                if Keybinds.match(a3, "remove") then
                    stopPlacing(true)
                elseif a3.KeyCode ~= Enum.KeyCode.ButtonB then
                    u637 = (u637 + 1.5707963267948966) % 6.283185307179586
                else
                    stopPlacing(true)
                end
            end

            return Enum.ContextActionResult.Sink
        end,
        v5,
        Enum.KeyCode.ButtonY,
        Enum.KeyCode.ButtonB
    )

    u644 = RunService.RenderStepped:Connect(update)
end

local function fighting() -- Line: 452; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = true

        if Character:GetAttribute("InCombat") ~= true then
            if Character:GetAttribute("Form") == nil then
                v1 = true

                if Character:GetAttribute("Transforming") == nil then
                    v1 = true

                    if Character:GetAttribute("Downed") == nil then
                        v1 = Character:GetAttribute("CarriedBy") ~= nil
                    end
                end
            else
                v1 = true

                if Character:GetAttribute("Form") == "Flyer" then
                    v1 = true

                    if Character:GetAttribute("Transforming") == nil then
                        v1 = true

                        if Character:GetAttribute("Downed") == nil then
                            v1 = Character:GetAttribute("CarriedBy") ~= nil
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function showCard(a1)
    -- Line: 457
    -- upvalues: u635 (ref), Frame (val), fighting (val), u362 (val), u252 (val), UIStyle (val), UIScale (val)
    -- upvalues: TweenService (val)
    -- types: a1: string
    if u635 then
        return
    end

    task.spawn(function() -- Line: 461; upvalues: Frame (upval), fighting (upval), u362 (upval)
        repeat
            task.wait(0.25)
        until not Frame.Visible or fighting()

        if Frame.Visible then
            Frame.Visible = false
            u362.Visible = true
        end
    end)

    u252.Text = (string.gsub(string.upper("YOU FOUNDED " .. a1), "(.)", "%1 ")):sub(1, -2)
    Frame.Visible = true
    u362.Visible = false
    local v1 = UIStyle.fitScale(600, 300, 1, 0.8)
    UIScale.Scale = 0.92 * v1

    TweenService:Create(
        UIScale,
        TweenInfo.new(0.35, Enum.EasingStyle.Back),
        {Scale = v1}
    ):Play()
end

u343.Activated:Connect(startPlacing)

v1.Activated:Connect(function() -- Line: 479; upvalues: Frame (val), u362 (val)
    Frame.Visible = false
    u362.Visible = true
end)

u362.Activated:Connect(startPlacing)

local v11 = Enum.ContextActionPriority.High.Value + 60
local v12 = Enum.KeyCode.DPadRight

ContextActionService:BindActionAtPriority(
    "HallPill",
    function(a1, a2, a3) -- Line: 485; upvalues: u362 (val), u635 (ref), UIStyle (val), startPlacing (val)
        local Character = game:GetService("Players").LocalPlayer.Character

        if u362.Visible and not u635 and not UIStyle.GamepadUI.anyOpen() then
            if Character and Character:GetAttribute("Form") ~= nil then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                startPlacing()
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    v11,
    v12
)

local function pillText() -- Line: 495; upvalues: LocalPlayer (val), UIStyle (val), u362 (val)
    local Character = LocalPlayer.Character
    local v1 = UIStyle.GamepadUI.isPad()
        and not (Character and Character:GetAttribute("Form") ~= nil)

    LocalPlayer:SetAttribute("HallPill", if not u362.Visible then nil else true)

    u362.Text = ((string.gsub("PLACE TOWN HALL", "(.)", "%1 ")):sub(1, -2))
        .. (if not v1 then
            ""
        else
            "    " .. UIStyle.GamepadUI.cap(Enum.KeyCode.DPadRight))
    u362.Size = UDim2.fromOffset(if not v1 then 230 else 290, 40)
end

;(u362:GetPropertyChangedSignal("Visible")):Connect(pillText)
UIStyle.GamepadUI.onChange(pillText)
pillText()

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 505; upvalues: pillText (val); types: a1: userdata
    (a1:GetAttributeChangedSignal("Form")):Connect(pillText)
    pillText()
end)

if LocalPlayer.Character then
    (LocalPlayer.Character:GetAttributeChangedSignal("Form")):Connect(pillText)
    pillText()
end

v8.Activated:Connect(function() -- Line: 513; upvalues: stopPlacing (val)
    stopPlacing(true)
end)

v6.Activated:Connect(function() -- Line: 393; upvalues: u637 (ref)
    u637 = (u637 + 1.5707963267948966) % 6.283185307179586
end)

u634.Activated:Connect(function() -- Line: 369; upvalues: u640 (ref), u638 (ref), u1029 (val), u639 (ref), u641 (ref)
    if u640 and u638 then
        u1029:FireServer("place", u638, u639)
        return
    end

    local v1 = u641 or "Can't build here"
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(v1)
    end
end)

local u857 = {Tools = "Tool crafting isn't open yet"}
local u858 = nil

function v6() -- Line: 527; upvalues: UIStyle (val), Frame (val)
    return UIStyle.GamepadUI.isPad()
        and UIStyle.GamepadUI.anyOpen() and not Frame.Visible
end

local u862 = 0

u1029.OnClientEvent:Connect(function(a1, a2)
    -- Line: 531
    -- upvalues: u858 (ref), u862 (ref), LocalPlayer (val), fighting (val), UIStyle (val), Frame (val), Nations (val)
    -- upvalues: showCard (val), u640 (ref), Sfx (val), stopPlacing (val), u362 (val), u857 (val)
    -- types: a1: string
    local OpenBuilding, OpenJobs, ShowToast, v1

    if a1 == "prompt" then
        u858 = if type(a2) ~= "string" then "your civilization" else a2
        u862 = u862 + 1
        local v2 = u862

        while true do
            if v2 == u862 and u858 then
                if LocalPlayer:GetAttribute("InMenu")
                    or LocalPlayer:GetAttribute("DroppingIn")
                    or fighting() then
                    task.wait(0.25)
                    continue
                else
                    v1 = UIStyle.GamepadUI.isPad()
                        and UIStyle.GamepadUI.anyOpen() and not Frame.Visible

                    if v1 then
                        task.wait(0.25)
                        continue
                    end
                end
            end

            task.wait(1)

            if v2 ~= u862 or not u858 then
                break
            end

            if not fighting() then
                v1 = UIStyle.GamepadUI.isPad()
                    and UIStyle.GamepadUI.anyOpen() and not Frame.Visible

                if not v1 then
                    break
                end
            end
        end

        if v2 == u862 and u858 then
            local Attribute = LocalPlayer:GetAttribute("Nation")
            local v3 = if type(Attribute) ~= "number" then
                nil
            else
                Nations:FindFirstChild((tostring(Attribute)))
            v1 = false

            if v3 ~= nil then
                v1 = false

                if (v3:GetAttribute("LeaderId")) == LocalPlayer.UserId then
                    v1 = v3:GetAttribute("Hall") == nil
                end
            end

            if v1 then
                showCard(u858)
                return
            end
        end

        return
    end

    if a1 == "placed" then
        u858 = nil

        if u640 then
            Sfx.at(Sfx.BuildPlace, u640.Position)
        end

        stopPlacing(false)

        Frame.Visible = false
        u362.Visible = false

        return
    end

    if a1 ~= "station" then
        if a1 == "toast" then
            local ShowToast_2 = _G.ShowToast

            if ShowToast_2 then
                ShowToast_2(a2)
            end
        end

        return
    end

    local OpenCrafting = _G.OpenCrafting

    if a2 ~= "Tools" and a2 ~= "Smith" and a2 ~= "BioLab" and a2 ~= "Bounty" then
        OpenBuilding = _G.OpenBuilding

        if a2 == "Building" and OpenBuilding then
            OpenBuilding()
            return
        end

        OpenJobs = _G.OpenJobs

        if a2 == "Jobs" and OpenJobs then
            OpenJobs()
            return
        end

        v1 = u857[a2] or "Coming soon"
        ShowToast = _G.ShowToast

        if not ShowToast then
            return
        end

        ShowToast(v1)

        return
    end

    if OpenCrafting then
        OpenCrafting(a2)
        return
    end

    OpenBuilding = _G.OpenBuilding

    if a2 == "Building" and OpenBuilding then
        OpenBuilding()
        return
    end

    OpenJobs = _G.OpenJobs

    if a2 == "Jobs" and OpenJobs then
        OpenJobs()
        return
    end

    v1 = u857[a2] or "Coming soon"
    ShowToast = _G.ShowToast

    if not ShowToast then
        return
    end

    ShowToast(v1)
end)

function v8() -- Line: 576; upvalues: u858 (ref), stopPlacing (val), Frame (val), u362 (val)
    u858 = nil
    stopPlacing(false)

    Frame.Visible = false
    u362.Visible = false
end

u131 = v8

LocalPlayer.CharacterRemoving:Connect(v8)

v8 = Instance.new("BindableFunction")
v8.Name = "Test"
v8.Parent = ScreenGui

function v8.OnInvoke(a1, a2, a3)
    -- Line: 590
    -- upvalues: startPlacing (val), stopPlacing (val), u1029 (val), u640 (ref), u638 (ref), u639 (ref), u641 (ref)
    -- upvalues: u635 (ref), Frame (val), u362 (val)
    -- types: a1: string
    if a1 == "start" then
        startPlacing()
    elseif a1 == "stop" then
        stopPlacing(true)
    elseif a1 == "place" then
        u1029:FireServer("place", a2, a3)
    elseif a1 == "click" then
        if not u640 or not u638 then
            local v1 = u641 or "Can't build here"
            local ShowToast = _G.ShowToast

            if ShowToast then
                ShowToast(v1)
            end
        else
            u1029:FireServer("place", u638, u639)
        end
    end

    return {
        placing = u635,
        ok = u640 ~= nil,
        why = u641,
        card = Frame.Visible,
        pill = u362.Visible,
        yaw = u639,
    }
end

local u910 = workspace:WaitForChild("TownHalls")

local function crystalFx(a1, a2) -- Line: 612; types: a1: userdata, a2: vector
    local Color = a1.Color
    local v1 = Color:Lerp(Color3.new(1, 1, 1), 0.6)
    local v2 = math.max(a1.Size.X, a1.Size.Y, a1.Size.Z)

    local function em(a1, a2) -- Line: 616; types: a1: userdata, a2: table
        local ParticleEmitter = Instance.new("ParticleEmitter")
        ParticleEmitter.Enabled = false
        ParticleEmitter.LightEmission = 1
        ParticleEmitter.LightInfluence = 0
        ParticleEmitter.Speed = NumberRange.new(0)

        for i, j in a2 do
            ParticleEmitter[i] = j
        end

        ParticleEmitter.Parent = a1

        return ParticleEmitter
    end

    local function ns(...) -- Line: 628
        local v1 = {...}
        local v2 = {}
        local v3 = #v1

        for i = 1, v3, 2 do
            table.insert(v2, (NumberSequenceKeypoint.new(v1[i], v1[i + 1])))
        end

        return NumberSequence.new(v2)
    end

    local Attachment = Instance.new("Attachment")
    Attachment.Name = "CrystalFx"
    Attachment.Parent = a1
    local v3 = {}
    local v4 = {
        Texture = "rbxassetid://73723962094116",
        LockedToPart = true,
        Rate = 2.5,
        Brightness = 1.4,
        ZOffset = -0.5,
        Lifetime = NumberRange.new(1.4, 1.8),
        Color = ColorSequence.new(Color),
        Size = ns(0, v2 * 2.2, 0.5, v2 * 2.9, 1, v2 * 2.5),
        Transparency = ns(0, 1, 0.35, 0.74, 0.65, 0.74, 1, 1),
    }
    local v5 = Instance.new("ParticleEmitter")
    v5.Enabled = false
    v5.LightEmission = 1
    v5.LightInfluence = 0
    v5.Speed = NumberRange.new(0)

    for i, j in v4 do
        v5[i] = j
    end

    v5.Parent = Attachment
    v3.halo = v5
    v4 = {
        Texture = "rbxassetid://90431684950883",
        LockedToPart = true,
        Rate = 1.6,
        Brightness = 3,
        ZOffset = 1,
        Lifetime = NumberRange.new(0.22, 0.3),
        Rotation = NumberRange.new(-20, 20),
        Color = ColorSequence.new(v1),
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        Size = ns(0, 0, 0.25, v2 * 0.85, 1, 0),
        Transparency = ns(0, 0.05, 1, 0.5),
    }
    v5 = Instance.new("ParticleEmitter")
    v5.Enabled = false
    v5.LightEmission = 1
    v5.LightInfluence = 0
    v5.Speed = NumberRange.new(0)

    for k, n in v4 do
        v5[k] = n
    end

    v5.Parent = a1
    v3.glint = v5
    v4 = {
        Texture = "rbxassetid://73723962094116",
        Rate = 3,
        Drag = 1,
        Brightness = 2,
        Lifetime = NumberRange.new(1.2, 2),
        Speed = NumberRange.new(0.6, 1.4),
        SpreadAngle = Vector2.new(180, 180),
        Acceleration = a2 * 0.8,
        Color = ColorSequence.new(v1, Color),
        Size = ns(0, 0.2, 1, 0),
        Transparency = ns(0, 0.15, 0.7, 0.35, 1, 1),
    }
    v5 = Instance.new("ParticleEmitter")
    v5.Enabled = false
    v5.LightEmission = 1
    v5.LightInfluence = 0
    v5.Speed = NumberRange.new(0)

    for m, i5 in v4 do
        v5[m] = i5
    end

    v5.Parent = a1
    v3.mote = v5

    return v3
end

local u912 = {}
local u913 = {}
local u914 = 0
local u915 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 658
    -- upvalues: u914 (ref), u912 (val), u913 (val), u910 (val), crystalFx (val), u915 (ref)
    local base_3, core, v1, v2, v3, v4, v5
    local Position = workspace.CurrentCamera.CFrame.Position
    u914 = u914 - a1

    if u914 <= 0 then
        local Attribute_2, base, fx, v6, v7, v8
        u914 = 1

        table.clear(u912)

        for i in u913 do
            if i.Parent == nil then
                u913[i] = nil
            end
        end

        for j, k in u910:GetChildren() do
            if k:IsA("Model")
                and not k:GetAttribute("Blueprint")
                and not k:GetAttribute("Building")
                and (k:GetPivot().Position - Position).Magnitude < 220 then
                v6 = u913[k]

                if not v6 then
                    v6 = {up = k:GetPivot().UpVector}
                    v6.lamps = {}
                    v6.seed = k:GetPivot().Position.X % 97
                    v6.follow = {}
                    v6.shards = {}
                    v7 = nil

                    for n, m in k:GetDescendants() do
                        if not m:IsA("BasePart") then
                            if m:IsA("PointLight") and m.Parent and m.Parent.Name == "Lamp" then
                                table.insert(v6.lamps, m)
                            end
                        elseif m.Name == "Core" or m.Name == "CoreGlow" or m.Name == "Shard" then
                            Attribute_2 = m:GetAttribute("BaseCF")

                            if typeof(Attribute_2) ~= "CFrame" then
                                Attribute_2 = m.CFrame
                                m:SetAttribute("BaseCF", Attribute_2)
                            end

                            if m.Name == "Core" then
                                v6.core = m
                                v6.base = Attribute_2
                                v6.glow = m:FindFirstChildOfClass("PointLight")
                            elseif m.Name ~= "CoreGlow" then
                                table.insert(
                                    v6.shards,
                                    {part = m, base = Attribute_2}
                                )
                            else
                                v7 = m
                            end
                        elseif m:IsA("PointLight") and m.Parent and m.Parent.Name == "Lamp" then
                            table.insert(v6.lamps, m)
                        end
                    end

                    if v7 and v6.base then
                        table.insert(
                            v6.follow,
                            {
                                part = v7,
                                rel = v6.base:ToObjectSpace((v7:GetAttribute("BaseCF"))),
                            }
                        )
                    end

                    u912[k] = v6

                    if v6.core then
                        v6.fx = crystalFx(v6.core, v6.up)
                        u913[k] = v6
                    end
                elseif not v6.core then
                    v6 = {up = k:GetPivot().UpVector}
                    v6.lamps = {}
                    v6.seed = k:GetPivot().Position.X % 97
                    v6.follow = {}
                    v6.shards = {}
                    v7 = nil

                    for i5, i6 in k:GetDescendants() do
                        if not i6:IsA("BasePart") then
                            if i6:IsA("PointLight") and i6.Parent and i6.Parent.Name == "Lamp" then
                                table.insert(v6.lamps, i6)
                            end
                        elseif i6.Name == "Core" or i6.Name == "CoreGlow" or i6.Name == "Shard" then
                            Attribute_2 = i6:GetAttribute("BaseCF")

                            if typeof(Attribute_2) ~= "CFrame" then
                                Attribute_2 = i6.CFrame
                                i6:SetAttribute("BaseCF", Attribute_2)
                            end

                            if i6.Name == "Core" then
                                v6.core = i6
                                v6.base = Attribute_2
                                v6.glow = i6:FindFirstChildOfClass("PointLight")
                            elseif i6.Name ~= "CoreGlow" then
                                table.insert(
                                    v6.shards,
                                    {part = i6, base = Attribute_2}
                                )
                            else
                                v7 = i6
                            end
                        elseif i6:IsA("PointLight") and i6.Parent and i6.Parent.Name == "Lamp" then
                            table.insert(v6.lamps, i6)
                        end
                    end

                    if v7 and v6.base then
                        table.insert(
                            v6.follow,
                            {
                                part = v7,
                                rel = v6.base:ToObjectSpace((v7:GetAttribute("BaseCF"))),
                            }
                        )
                    end

                    u912[k] = v6

                    if v6.core then
                        v6.fx = crystalFx(v6.core, v6.up)
                        u913[k] = v6
                    end
                elseif not v6.core.Parent then
                    v6 = {up = k:GetPivot().UpVector}
                    v6.lamps = {}
                    v6.seed = k:GetPivot().Position.X % 97
                    v6.follow = {}
                    v6.shards = {}
                    v7 = nil

                    for i7, i8 in k:GetDescendants() do
                        if not i8:IsA("BasePart") then
                            if i8:IsA("PointLight") and i8.Parent and i8.Parent.Name == "Lamp" then
                                table.insert(v6.lamps, i8)
                            end
                        elseif i8.Name == "Core" or i8.Name == "CoreGlow" or i8.Name == "Shard" then
                            Attribute_2 = i8:GetAttribute("BaseCF")

                            if typeof(Attribute_2) ~= "CFrame" then
                                Attribute_2 = i8.CFrame
                                i8:SetAttribute("BaseCF", Attribute_2)
                            end

                            if i8.Name == "Core" then
                                v6.core = i8
                                v6.base = Attribute_2
                                v6.glow = i8:FindFirstChildOfClass("PointLight")
                            elseif i8.Name ~= "CoreGlow" then
                                table.insert(
                                    v6.shards,
                                    {part = i8, base = Attribute_2}
                                )
                            else
                                v7 = i8
                            end
                        elseif i8:IsA("PointLight") and i8.Parent and i8.Parent.Name == "Lamp" then
                            table.insert(v6.lamps, i8)
                        end
                    end

                    if v7 and v6.base then
                        table.insert(
                            v6.follow,
                            {
                                part = v7,
                                rel = v6.base:ToObjectSpace((v7:GetAttribute("BaseCF"))),
                            }
                        )
                    end

                    u912[k] = v6

                    if v6.core then
                        v6.fx = crystalFx(v6.core, v6.up)
                        u913[k] = v6
                    end
                else
                    u912[k] = v6
                end
            end
        end

        local v9 = nil
        v5 = nil

        for i9, i10 in u913, v9, v5 do
            fx = i10.fx
            base = i10.base

            if fx and base then
                v1 = u912[i9] ~= nil and (base.Position - Position).Magnitude < 110

                if fx.halo.Enabled ~= v8 then
                    fx.halo.Enabled = v8
                end

                if fx.near ~= v1 then
                    fx.near = v1
                    fx.glint.Enabled = v1
                    fx.mote.Enabled = v1
                end
            end
        end
    end

    if next(u912) == nil then
        return
    end

    local v10 = os.clock()
    u915 = u915 - a1

    if u915 <= 0 then
        u915 = 0.06666666666666667
    end

    v5 = nil
    local v11 = nil

    for i11, i12 in u912, v5, v11 do
        core = i12.core
        base_3 = i12.base

        if core and base_3 and core.Parent then
            core.CFrame = (CFrame.new(base_3.Position + i12.up * ((math.sin(v10 * 1.5 + i12.seed)) * 0.35)))
                * CFrame.fromAxisAngle(i12.up, v10 * 0.8 + i12.seed)
                * base_3.Rotation

            for i13, i14 in i12.follow do
                i14.part.CFrame = core.CFrame * i14.rel
            end

            v1 = CFrame.fromAxisAngle(i12.up, -v10 * 0.5)

            for i15, i16 in i12.shards do
                v2 = v1 * (i16.base.Position - base_3.Position)
                v3 = i12.up * (math.sin(v10 * 2 + i15 * 2.1) * 0.3)
                i16.part.CFrame = (CFrame.new(base_3.Position + v2 + v3))
                    * CFrame.fromAxisAngle(i12.up, v10 * 1.7 + i15)
                    * i16.base.Rotation
            end

            if i12.glow then
                i12.glow.Brightness = math.sin(v10 * 2.2 + i12.seed) * 0.25 + 0.6
            end
        end

        if v4 then
            for i17, i18 in i12.lamps do
                i18.Brightness = 0.85 + math.noise(v10 * 4, i12.seed + i17 * 13) * 0.18
            end
        end
    end
end)

local CollectionService = game:GetService("CollectionService")

local function syncDeposit(a1) -- Line: 764; upvalues: LocalPlayer (val); types: a1: userdata
    if not a1:IsA("ProximityPrompt") then
        return
    end

    local Character = LocalPlayer.Character
    local v1 = a1:FindFirstAncestorWhichIsA("Model")

    while v1 do
        if v1:GetAttribute("Nation") ~= nil then
            break
        end

        v1 = v1:FindFirstAncestorWhichIsA("Model")
    end

    local v2 = false

    if Character ~= nil then
        v2 = false

        if Character:GetAttribute("CanDeposit") == true then
            v2 = false

            if v1 ~= nil then
                v2 = (v1:GetAttribute("Nation")) == LocalPlayer:GetAttribute("Nation")
            end
        end
    end

    a1.Enabled = v2
end

local function syncAllDeposits() -- Line: 776; upvalues: CollectionService (val), syncDeposit (val)
    for i, j in CollectionService:GetTagged("DepositPrompt") do
        syncDeposit(j)
    end
end

;(CollectionService:GetInstanceAddedSignal("DepositPrompt")):Connect(syncDeposit)

local u937 = nil
LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 783
    -- upvalues: u937 (ref), syncAllDeposits (val), CollectionService (val), syncDeposit (val)
    -- types: a1: userdata
    if u937 then
        u937:Disconnect()
    end

    u937 = (a1:GetAttributeChangedSignal("CanDeposit")):Connect(syncAllDeposits)

    for i, j in CollectionService:GetTagged("DepositPrompt") do
        syncDeposit(j)
    end
end)

if LocalPlayer.Character then
    local v13 = LocalPlayer.Character

    if u937 then
        u937:Disconnect()
    end

    u937 = ((v13:GetAttributeChangedSignal("CanDeposit")):Connect(syncAllDeposits))

    for i8, i9 in CollectionService:GetTagged("DepositPrompt") do
        syncDeposit(i9)
    end
end

;(LocalPlayer:GetAttributeChangedSignal("Nation")):Connect(syncAllDeposits)