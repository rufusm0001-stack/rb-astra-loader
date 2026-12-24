-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Buildings
-- Decompile time: 47.61 ms

local v1
local CollectionService = game:GetService("CollectionService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local v2 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local v3 = ReplicatedStorage:WaitForChild("Shared")
local UIStyle = require(v3:WaitForChild("UIStyle"))
local Keybinds = require(v3:WaitForChild("Keybinds"))
local Planet = require(v3:WaitForChild("Planet"))
local PlanetShape = require(v3:WaitForChild("PlanetShape"))
local PlanetNodes = require(v3:WaitForChild("PlanetNodes"))
local BuildFX = require(v3:WaitForChild("BuildFX"))
local BuildPlans = require(v3:WaitForChild("BuildPlans"))
local Jobs = require(v3:WaitForChild("Jobs"))
local Sfx = require(v3:WaitForChild("Sfx"))
local Stage = require(v3:WaitForChild("Stage"))
local StationMenu = require(v3:WaitForChild("StationMenu"))
local PassInfo = require(v3:WaitForChild("PassInfo"))
local LocalPlayer = v2.LocalPlayer
local u125 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Buildings")
local v4 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Gather")
local Structures = ReplicatedStorage:WaitForChild("Structures")
local Nations = ReplicatedStorage:WaitForChild("Nations")
local v5 = workspace:WaitForChild("Buildings")
local WHITE = UIStyle.WHITE
local INK = UIStyle.INK

local function toast(a1) -- Line: 62; types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(a1)
    end
end

local font = UIStyle.font
local spaced = UIStyle.spaced

local function v6(a1, a2, a3, a4, a5)
    -- Line: 70
    -- upvalues: font (val), UserInputService (val)
    -- types: a1: userdata, a2: string, a4: number, a5: userdata
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = font(a3)
    TextLabel.Text = a2
    TextLabel.TextColor3 = a5
    TextLabel.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        a4
    else
        math.max(a4, 14)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.Parent = a1

    return TextLabel
end

local function rootPart() -- Line: 83; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function myBlueprint() -- Line: 90; upvalues: LocalPlayer (val), Structures (val)
    local Attribute = LocalPlayer:GetAttribute("Nation")

    for i, j in Structures:GetChildren() do
        if (j:GetAttribute("Owner")) == LocalPlayer.UserId
            and j:GetAttribute("Built") == false
            and j:GetAttribute("Nation") == Attribute then
            return j
        end
    end

    return nil
end

local function noFaction() -- Line: 100; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("Nation")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = Attribute < 0
    end

    return v1
end

local function atLimit(a1) -- Line: 105; upvalues: LocalPlayer (val), Structures (val)
    if not a1.limit then
        return false
    end

    local v1 = LocalPlayer:GetAttribute("Nation")
    local v2 = 0

    for i, j in Structures:GetChildren() do
        if (j:GetAttribute("Plan")) == a1.key and j:GetAttribute("Nation") == v1 then
            v2 = v2 + 1
        end
    end

    return a1.limit <= v2
end

local u157 = nil
local u158 = nil
local u159 = nil
local u160 = nil
local u161 = nil
local u162 = "All"
local u163 = {}
local u164 = {}
local u165 = nil

local function makeIcon(a1)
    -- Line: 134
    -- upvalues: LocalPlayer (val), PlanetShape (val), Planet (val), StationMenu (val), BuildPlans (val)
    -- types: a1: table
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")

    if v1 and not a1.model then
        local biome = (PlanetShape.get((Planet.nearest(v1.Position)))).cfg.biome
        local v2, v3 = StationMenu.viewport(a1.ui.inner, 30, 0.7)
        v1 = BuildPlans.build(a1.def.key, CFrame.identity, biome)
        local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
        local v4 = BoundingBox_2.Magnitude / 2
        a1.camCF = CFrame.lookAt(BoundingBox.Position + Vector3.new(0.6200000047683716, 0.5, -0.7799999713897705).Unit * (v4 / 0.2679491924311227 * 1.02), BoundingBox.Position)
        v3.CFrame = a1.camCF
        v1.Parent = v2
        a1.ui.icon = v2
        a1.model = v1
    end
end

local u174 = StationMenu.new({
    name = "Buildings",
    desc = false,
    tabs = BuildPlans.TABS,
    onTab = function(a1) -- Line: 155; upvalues: u162 (ref), u157 (ref); types: a1: string
        u162 = a1
        u157(true)
    end,
    onClose = function() -- Line: 159; upvalues: u159 (ref)
        u159(false)
    end,
    onAction = function() -- Line: 162; upvalues: u161 (ref)
        u161()
    end,
    icon = function(a1) -- Line: 165; upvalues: makeIcon (val), u164 (val)
        makeIcon(u164[a1.key])
    end,
})
local gui = u174.gui
local card = u174.card

u174.setTitle("Building Table")

local u184, u185 = StationMenu.viewport(u174.picture, 30, 0.7)
local u186 = {}
local u187 = {}
local u188 = {}

for i, j in BuildPlans.ORDER do
    v1 = {
        ui = u174.addTile(
            j,
            nil,
            function(a1) -- Line: 179; upvalues: u165 (ref), j (val), u157 (ref); types: a1: boolean
                if a1 or u165 ~= j then
                    u165 = j
                    u157()
                end
            end
        ),
        def = BuildPlans.def[j],
        order = i,
    }
    u163[i] = v1
    u164[j] = v1
end

local function v7(a1) -- Line: 191; upvalues: Stage (val), LocalPlayer (val)
    return (a1.stage or 1) <= Stage.station(LocalPlayer, "Building")
end

local function canPlace(a1, a2)
    -- Line: 195
    -- upvalues: Stage (val), LocalPlayer (val), Jobs (val), atLimit (val)
    -- types: a2: boolean
    if not ((a1.stage or 1) <= Stage.station(LocalPlayer, "Building")) then
        return Stage.lockText(a1.stage)
    end

    if a1.job ~= "Anyone" and not Jobs.has(LocalPlayer, a1.job) then
        return Jobs.def[a1.job].name .. " only"
    end

    if a1.team then
        local Attribute = LocalPlayer:GetAttribute("Nation")
        local v1 = false

        if type(Attribute) == "number" then
            v1 = Attribute < 0
        end

        if v1 then
            return "Factions only"
        end
    end

    if atLimit(a1) then
        return "Max " .. a1.limit
    end

    if a2 then
        return "One down"
    end

    return nil
end

local function resourceColor(a1) -- Line: 210; upvalues: PlanetNodes (val), u188 (val); types: a1: string
    local v1 = PlanetNodes.Items[a1]
    local color = u188[a1]

    if not color then
        if v1 then
            color = v1.color

            if color then
                return color
            end
        end

        if a1 == "Log" then
            return (Color3.fromRGB(120, 88, 60))
        end

        color = Color3.fromRGB(130, 130, 136)
    end

    return color
end

local function showPicked(a1)
    -- Line: 215
    -- upvalues: u165 (ref), u164 (val), u174 (val), makeIcon (val), u186 (val), u184 (val), u185 (val), Stage (val)
    -- upvalues: LocalPlayer (val), Jobs (val), PassInfo (val), u187 (val), resourceColor (val), canPlace (val)
    -- types: a1: boolean
    local v1, v2
    local v3 = u165 and u164[u165]
    u174.side.Visible = v3 ~= nil

    if not v3 then
        return
    end

    local def = v3.def
    local key = def.key

    makeIcon(v3)

    if not u186[key] and v3.model then
        u186[key] = (v3.model:Clone())
    end

    local v4 = nil
    local v5 = nil

    for i, j in u186, v4, v5 do
        v2 = if i ~= key then nil else u184
        j.Parent = v2
    end

    if v3.camCF then
        u185.CFrame = v3.camCF
    end

    local v6 = not ((def.stage or 1) <= Stage.station(LocalPlayer, "Building"))
    u174.setPicked(v3.ui, def.name)

    u174.setStats(
        if v6 then
            {{"TABLE", "LV " .. def.stage}}
        else
            if def.job == "Anyone" or not Jobs.has(LocalPlayer, def.job) then
                {}
            else
                {{string.upper(def.job)}}
    )

    u174.setCost(PassInfo.cost(def.cost, PassInfo.owns(LocalPlayer, "MasterBuilder")), u187, resourceColor)

    v6 = canPlace(def, v1)
    u174.setButton(if not v6 then "go" else "no", v6 or "Place")
end

function u157(a1)
    -- Line: 241
    -- upvalues: myBlueprint (val), u163 (val), Stage (val), LocalPlayer (val), Jobs (val), u162 (ref), u165 (ref)
    -- upvalues: u174 (val), showPicked (val)
    -- types: a1: boolean?
    local def, v1, v2, v3, v4
    local v5 = {}
    local u222 = {}
    local v6 = false
    local v7 = nil
    local v8 = nil

    for i, j in u163, v7, v8 do
        def = j.def
        v2 = not ((def.stage or 1) <= Stage.station(LocalPlayer, "Building"))
        v3 = false

        if def.job ~= "Anyone" then
            v3 = not Jobs.has(LocalPlayer, def.job)
        end

        v4 = if v2 then "locked" else if not v3 then "ready" else "locked"
        j.ui.state = v4

        if v1 then
            j.ui.hover = false
        end

        v4 = (if not v2 then 0 else 4000)
            + (if not v3 then if def.job == "Anyone" then 0 else 2000 else 3000)
        u222[j] = v4 + j.order
        v3 = true

        if u162 ~= "All" then
            v3 = def.tab == u162
        end

        j.ui.button.Visible = v3

        if v3 then
            table.insert(v5, j)

            v6 = v6 or u165 == def.key
        end
    end

    table.sort(
        v5,
        function(a1, a2) -- Line: 262; upvalues: u222 (val)
            return u222[a1] < u222[a2]
        end
    )

    if not v6 and v5[1] then
        u165 = v5[1].def.key
    end

    v6 = {}

    for k, n in v5 do
        v6[k] = n.ui
    end

    v7 = nil
    v8 = nil

    for m, i5 in u163, v7, v8 do
        u174.paint(i5.ui, u165 == i5.def.key)
    end

    u174.setTab(u162)
    u174.setShown(v6, v1)
    showPicked(myBlueprint() ~= nil)
end

function u161()
    -- Line: 280
    -- upvalues: u165 (ref), BuildPlans (val), Stage (val), LocalPlayer (val), Jobs (val), atLimit (val)
    -- upvalues: myBlueprint (val), u159 (ref), u158 (ref)
    local v1 = u165 and BuildPlans.def[u165]

    if not v1 then
        return
    end

    local v2 = (v1.stage or 1) <= Stage.station(LocalPlayer, "Building")

    if not v2 then
        v2 = "Needs a Lv " .. v1.stage .. " Building Table - upgrade it"
        local ShowToast = _G.ShowToast

        if ShowToast then
            ShowToast(v2)
        end

        return
    end

    if v1.job ~= "Anyone" and not Jobs.has(LocalPlayer, v1.job) then
        v2 = "Only "
            .. (if not string.find(v1.job, "^[AEIOU]") then "a " else "an ")
                .. v1.job .. " can place this"
        local ShowToast_2 = _G.ShowToast

        if ShowToast_2 then
            ShowToast_2(v2)
        end

        return
    end

    if v1.team then
        local Attribute = LocalPlayer:GetAttribute("Nation")
        v2 = false

        if type(Attribute) == "number" then
            v2 = Attribute < 0
        end

        if v2 then
            v2 = "Only a faction can have an " .. v1.name
            local ShowToast_3 = _G.ShowToast

            if ShowToast_3 then
                ShowToast_3(v2)
            end

            return
        end
    end

    if atLimit(v1) then
        v2 = "Your nation can only have " .. v1.limit .. " " .. v1.name .. "s"
        local ShowToast_4 = _G.ShowToast

        if ShowToast_4 then
            ShowToast_4(v2)
        end

        return
    end

    if not myBlueprint() then
        u159(false)
        u158(v1.key)

        return
    end

    local ShowToast_5 = _G.ShowToast

    if ShowToast_5 then
        ShowToast_5("Finish your blueprint first, or remove it in the player menu (Faction)")
    end
end

local u226 = false
local u227 = nil

local function padTab(a1)
    -- Line: 314
    -- upvalues: BuildPlans (val), u162 (ref), u165 (ref), u157 (ref), u164 (val), u174 (val)
    -- types: a1: number
    local TABS = BuildPlans.TABS
    u162 = TABS[((table.find(TABS, u162) or 1) - 1 + a1) % #TABS + 1]
    u165 = nil

    u157(true)

    if u165 then
        return u164[u165].ui.button
    end

    return u174.tabButtons[u162].text
end

function u159(a1)
    -- Line: 324
    -- upvalues: u226 (ref), UIStyle (val), card (val), u165 (ref), u164 (val), padTab (val), u174 (val), u157 (ref)
    -- upvalues: LocalPlayer (val), u227 (ref), gui (val), TweenService (val), UserInputService (val), GuiService (val)
    -- upvalues: ContextActionService (val), u159 (ref)
    -- types: a1: boolean
    if a1 == u226 then
        return
    end

    u226 = a1
    UIStyle.panelOpen(
        a1,
        "buildings",
        card,
        function() -- Line: 329; upvalues: u165 (upval), u164 (upval)
            if u165 and u164[u165] then
                return u164[u165].ui.button
            end

            return nil
        end,
        padTab
    )

    if not a1 then
        ContextActionService:UnbindAction("BuildingClose")

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(gui) then
            GuiService.SelectedObject = nil
        end

        gui.Enabled = false

        return
    end

    u174.fit()
    u157(true)

    local Character = LocalPlayer.Character
    u227 = UIStyle.GamepadUI.spot(Character and Character:FindFirstChild("HumanoidRootPart"))
    gui.Enabled = true
    card.Position = UDim2.new(0.5, 0, 0.5, 14)

    TweenService:Create(
        card,
        TweenInfo.new(0.22, Enum.EasingStyle.Quint),
        {Position = UDim2.fromScale(0.5, 0.5)}
    ):Play()

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u165 then
        GuiService.SelectedObject = u164[u165].ui.button
    end

    local Backspace = Enum.KeyCode.Backspace
    local ButtonB = Enum.KeyCode.ButtonB

    ContextActionService:BindAction(
        "BuildingClose",
        function(a1, a2) -- Line: 343; upvalues: u159 (upval)
            if a2 == Enum.UserInputState.Begin then
                u159(false)
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        Backspace,
        ButtonB
    )
end

local function v8() -- Line: 360; upvalues: u226 (ref), u174 (val), u157 (ref)
    if u226 then
        u174.fit()
        u157()
    end
end

UIStyle.GamepadUI.onChange(v8)

if workspace.CurrentCamera then
    (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(v8)
end

local v9 = _G

function v9.OpenBuilding() -- Line: 371; upvalues: u226 (ref), UIStyle (val), u159 (ref)
    if u226 and UIStyle.GamepadUI.isPad() then
        return
    end

    u159(not u226)
end

v4.OnClientEvent:Connect(function(a1, a2)
    -- Line: 379
    -- upvalues: u187 (val), u188 (val), u226 (ref), u157 (ref)
    -- types: a1: string
    if a1 == "inv" and type(a2) == "table" then
        table.clear(u187)

        for i, j in a2 do
            u187[j.key] = j.n - (j.gift or 0)

            if typeof(j.color) == "Color3" then
                u188[j.key] = j.color
            end
        end

        if u226 then
            u157()
        end
    end
end)

for k, n in {"Job", "AnyJob"} do
    (LocalPlayer:GetAttributeChangedSignal(n)):Connect(function() -- Line: 394; upvalues: u226 (ref), u157 (ref)
        if u226 then
            u157()
        end
    end)
end

task.spawn(function() -- Line: 401; upvalues: u226 (ref), LocalPlayer (val), UIStyle (val), u227 (ref), u159 (ref)
    local Character, v1

    while true do
        task.wait(0.25)

        if u226 then
            Character = LocalPlayer.Character
            v1 = Character and Character:FindFirstChild("HumanoidRootPart")

            if not v1 or UIStyle.GamepadUI.left(u227, v1, 12) then
                u159(false)
            end
        end
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BuildPlace"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 20
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u304 = Instance.new("Frame")
u304.AnchorPoint = Vector2.new(0.5, 1)
u304.Position = UDim2.new(0.5, 0, 1, -150)
u304.Size = UDim2.fromOffset(540, 118)
u304.BackgroundTransparency = 1
u304.Parent = ScreenGui
local u328 = v6(u304, "", Enum.FontWeight.SemiBold, 13, WHITE)
u328.Size = UDim2.new(1, 0, 0, 18)
u328.TextXAlignment = Enum.TextXAlignment.Center
u328.TextTransparency = 0.25
u328.TextStrokeTransparency = 0.7
local u344 = v6(u304, "", Enum.FontWeight.SemiBold, 16, WHITE)
u344.Position = UDim2.fromOffset(0, 22)
u344.Size = UDim2.new(1, 0, 0, 22)
u344.TextXAlignment = Enum.TextXAlignment.Center
u344.TextStrokeTransparency = 0.6
local MobileButtons = require(v3:WaitForChild("MobileButtons"))

local function v10() -- Line: 438; upvalues: UserInputService (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = workspace:GetAttribute("TouchTest") == true
    end

    return v1
end

local u375 = true

if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    u375 = workspace:GetAttribute("TouchTest") == true
end

local u402 = v6(u304, if not u375 then "Click to place   ·   " .. (Keybinds.label("placeRotate")) .. " to turn 90°   ·   " .. (Keybinds.label("remove")) .. " to cancel" else "Aim with the middle of the screen", Enum.FontWeight.Medium, 13, WHITE)
u402.Position = UDim2.fromOffset(0, 46)
u402.Size = UDim2.new(1, 0, 0, 18)
u402.TextXAlignment = Enum.TextXAlignment.Center
u402.TextTransparency = 0.3
u402.TextStrokeTransparency = 0.7
local u419 = Instance.new("Frame")
u419.BackgroundTransparency = 1
u419.Position = UDim2.fromOffset(0, 72)
u419.Size = UDim2.new(1, 0, 0, 44)
u419.Visible = false
u419.Parent = u304
local v11 = Instance.new("UIListLayout")
v11.FillDirection = Enum.FillDirection.Horizontal
v11.HorizontalAlignment = Enum.HorizontalAlignment.Center
v11.Padding = UDim.new(0, 10)
v11.Parent = u419

function v11(a1, a2, a3)
    -- Line: 460
    -- upvalues: WHITE (val), INK (val), font (val), spaced (val), u419 (val)
    -- types: a1: string, a2: boolean, a3: number
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Size = UDim2.fromOffset(a3, 44)
    TextButton.BackgroundColor3 = if not a2 then INK else WHITE
    TextButton.BackgroundTransparency = if not a2 then 0.25 else 0
    TextButton.FontFace = font(if not a2 then Enum.FontWeight.Medium else Enum.FontWeight.SemiBold)
    TextButton.Text = spaced(a1)
    TextButton.TextColor3 = if not a2 then WHITE else INK
    TextButton.TextSize = 14
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 2)

    if not a2 then
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = WHITE
        UIStroke.Transparency = 0.6
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Parent = TextButton
    end

    TextButton.Parent = u419

    return TextButton
end

local v12 = v11("Cancel", false, 120)
local v13 = v11("Turn", false, 120)
local u466 = v11("Place", true, 160)
local u470 = Instance.new("Frame")
u470.AnchorPoint = Vector2.new(0.5, 0.5)
u470.Position = UDim2.fromScale(0.5, 0.5)
u470.Size = UDim2.fromOffset(8, 8)
u470.BackgroundColor3 = WHITE
u470.Visible = u375
local v14 = Instance.new("UICorner", u470)
v14.CornerRadius = UDim.new(0.5, 0)
v14 = Instance.new("UIStroke")
v14.Color = INK
v14.Thickness = 1.5
v14.Parent = u470
u470.Parent = ScreenGui
local u498 = nil
local u499 = nil
local u500 = 0
local u501 = nil
local u502 = nil
local u503 = nil
local u504 = nil
local u505 = 0
local u506 = nil
local u507 = 1000000000
local u508 = nil
local u509 = nil
local u510 = {
    CHECK_HZ = 12,
    EASE = 22,
    CACHE = 3,
    lastCheck = -1,
    pending = false,
    field = false,
    GAP = 4,
    STREET = 12,
    PULL = 6,
    BIG = 8,
    rowsAt = -1,
    ruledT = -1,
    ruledOut = false,
}
u510.params = RaycastParams.new()
u510.ghosts = {}
u510.ghostOrder = {}
u510.rows = {}
u510.Rules = require(v3:WaitForChild("TownRules"))
u510.params.FilterType = Enum.RaycastFilterType.Exclude

local function aimPoint()
    -- Line: 545
    -- upvalues: u509 (ref), u375 (ref), UIStyle (val), UserInputService (val), LocalPlayer (val), u510 (val)
    -- upvalues: u499 (ref)
    if u509 then
        return u509
    end

    local CurrentCamera = workspace.CurrentCamera
    local MouseLocation = if u375 then
        CurrentCamera.ViewportSize / 2
    else
        if not UIStyle.GamepadUI.isPad() then
            UserInputService:GetMouseLocation()
        else
            CurrentCamera.ViewportSize / 2
    local v1 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
    local Character = LocalPlayer.Character

    if u510.skipChar ~= Character or u510.skipGhost ~= u499 then
        local v2 = u499
        u510.skipChar = Character
        u510.skipGhost = v2
        local v3 = {}

        if Character then
            table.insert(v3, Character)
        end

        if u499 then
            table.insert(v3, u499)
        end

        u510.params.FilterDescendantsInstances = v3
    end

    local v4 = workspace:Raycast(v1.Origin, v1.Direction * 600, u510.params)

    return v4 and v4.Position
end

local function plantedIn(a1, a2) -- Line: 569; upvalues: PlanetNodes (val); types: a2: userdata
    local X, Z, v1

    for i, j in PlanetNodes.planted do
        v1 = a2:PointToObjectSpace(j.cf.Position)
        X = v1.X

        if a1.lo.X - a1.pad < X and v1.X < a1.hi.X + a1.pad then
            Z = v1.Z

            if a1.lo.Z - a1.pad < Z
                and v1.Z < a1.hi.Z + a1.pad
                and (math.abs(v1.Y)) < 30 then
                return true
            end
        end
    end

    return false
end

local function checkSite(a1, a2, a3, a4, a5)
    -- Line: 580
    -- upvalues: u510 (val), u504 (ref), u505 (ref), BuildPlans (val), plantedIn (val), LocalPlayer (val), u502 (ref)
    -- upvalues: u503 (ref)
    -- types: a1: string, a3: vector, a4: number, a5: userdata
    u510.lastCheck = os.clock()
    u510.pending = false
    u504 = a3
    u505 = a4
    local v1 = BuildPlans.def[a1]
    local v2, ENEMY_WHY = BuildPlans.site(a2, a3, a4, a1)

    if v2 and plantedIn(v1, v2) then
        v2 = nil
        ENEMY_WHY = "A tree is in the way"
    end

    if v2 then
        local enemyClear = BuildPlans.enemyClear

        if not enemyClear(v2, a1, LocalPlayer:GetAttribute("Nation"), if not u510.moveId then nil else tostring(u510.moveId)) then
            v2 = nil
            ENEMY_WHY = BuildPlans.ENEMY_WHY
        end
    end

    if v2 then
        local why = u510.Rules.why
        local id = a2.id
        local PATH_WHY = why(id, v2, a1, if not u510.moveId then nil else tostring(u510.moveId))
            or (if not u510.Rules.onPath(a2.id, v2, a1, u510.moveId) then
                nil
            else
                u510.Rules.PATH_WHY)

        if PATH_WHY then
            v2 = nil
            ENEMY_WHY = PATH_WHY
        end
    end

    if v2 then
        local Magnitude = (v2.Position - a5.Position).Magnitude

        if BuildPlans.reach(a1) < Magnitude then
            v2 = nil
            ENEMY_WHY = "Too far away"
        end
    end

    u502 = v2
    u503 = ENEMY_WHY

    if v2 then
        u510.siteH = (v2.Position - a2.center).Magnitude - a2.radius
    end
end

local function rowsHere(a1) -- Line: 609; upvalues: u510 (val), LocalPlayer (val), Structures (val), BuildPlans (val)
    local Attribute_2, v1

    if os.clock() - u510.rowsAt < 0.5 then
        return u510.rows
    end

    u510.rowsAt = os.clock()
    table.clear(u510.rows)

    local Attribute = LocalPlayer:GetAttribute("Nation")

    for i, j in Structures:GetChildren() do
        v1 = BuildPlans.def[j:GetAttribute("Plan")]
        Attribute_2 = j:GetAttribute("CF")

        if v1
            and typeof(Attribute_2) == "CFrame"
            and j:GetAttribute("Nation") == Attribute
            and (j:GetAttribute("Planet")) == a1.id
            and j.Name ~= tostring(u510.moveId) then
            table.insert(
                u510.rows,
                {
                    key = v1.key,
                    cf = Attribute_2,
                    lo = v1.lo,
                    hi = v1.hi,
                    big = not v1.line
                        and not v1.tile
                            and u510.BIG
                                <= (math.max(v1.hi.X - v1.lo.X, v1.hi.Z - v1.lo.Z)),
                }
            )
        end
    end

    return u510.rows
end

function u510.snap(a1, a2, a3, a4, a5)
    -- Line: 630
    -- upvalues: u510 (val)
    -- types: a2: userdata, a3: vector, a4: vector
    if not a1.line and not a1.tile then
        local v1 = a1.hi.X - a1.lo.X

        if not ((math.max(v1, a1.hi.Z - a1.lo.Z)) < u510.BIG) then
            local v2, v3, v4, v5, v6, v7, v8
            local u336 = {a3, a4}

            local function spans(a1, a2_2, a3)
                -- Line: 636
                -- upvalues: a2 (val), u336 (val)
                -- types: a1: userdata, a2_2: vector, a3: vector
                local v1, v2, v3, v4, v5, v6, v7, v8, v9
                local v10 = {{(1 / 0), (-1 / 0)}, {(1 / 0), (-1 / 0)}}
                local v11 = {a2_2.X, a3.X}
                local v12 = nil
                local v13 = nil
                local v14, v15, v16 = a2_2, a3, a1

                for i, j in v11, v12, v13 do
                    v9 = {v14.Z, v15.Z}
                    v1 = nil
                    v2 = nil

                    for k, n in v9, v1, v2 do
                        v3 = v16 * Vector3.new(j, 0, n) - a2.Position

                        for m = 1, 2 do
                            v4 = v3:Dot(u336[m])
                            v5 = v10[m]
                            v6 = v10[m]
                            v7 = math.min(v10[m][1], v4)
                            v8 = math.max(v10[m][2], v4)
                            v5[1] = v7
                            v6[2] = v8
                        end
                    end
                end

                return v10
            end

            local v9 = spans(a2, a1.lo, a1.hi)
            local v10 = {}

            for i, j in a5 do
                if (j.cf.Position - a2.Position).Magnitude < 150 then
                    table.insert(
                        v10,
                        {
                            key = j.key,
                            s = spans(j.cf, j.lo, j.hi),
                            look = j.cf.LookVector,
                            big = j.big,
                        }
                    )
                end
            end

            local v11 = (1 / 0)
            local v12 = 0
            local v13 = 0
            local v14 = nil
            local v15 = nil
            local v16, v17, v18 = a3, a4, a1

            for k, n in v10, v14, v15 do
                if n.big then
                    if not ((math.abs((n.look:Dot(v16)))) < 0.98) then
                        for m = 1, 2 do
                            v1 = 3 - m
                            v2 = n.s[m][1] - v9[m][2]
                            v3 = v9[m][1] - n.s[m][2]
                            v4 = if not (v3 < v2) then -1 else 1
                            v5 = math.max(v2, v3)
                            v3 = true

                            if not (0.9 < a2.LookVector:Dot(u336[m]) * v4) then
                                v3 = n.look:Dot(u336[m]) * v4 < -0.9
                            end

                            v2 = (v5
                                - u510.Rules.gap(v18.key, n.key, v3, u510.STREET, u510.GAP))
                                * v4
                            v6 = n.s[v1][1] - v9[v1][1]
                            v7 = n.s[v1][2] - v9[v1][2]
                            v5 = if not ((math.abs(v6)) < math.abs(v7)) then v7 else v6

                            if 0.98 < (a2.LookVector:Dot(n.look))
                                and 0.9 < (math.abs((n.look:Dot(u336[v1])))) then
                                v5 = if not (0 < (n.look:Dot(u336[v1]))) then v6 else v7
                            end

                            v7 = (math.abs(v2)) + math.abs(v5)

                            if not (u510.PULL < (math.abs(v2)))
                                and not (u510.PULL < (math.abs(v5)))
                                and not (v11 <= v7) then
                                v6 = {0, 0, [m] = v2, [v1] = v5}
                                v5 = true

                                for i5, i6 in v10 do
                                    v8 = v9[1][1] + v6[1]

                                    if v8 < i6.s[1][2] - 0.1 then
                                        v8 = v9[1][2] + v6[1]

                                        if i6.s[1][1] + 0.1 < v8 then
                                            v8 = v9[2][1] + v6[2]

                                            if v8 < i6.s[2][2] - 0.1 then
                                                v8 = v9[2][2] + v6[2]

                                                if i6.s[2][1] + 0.1 < v8 then
                                                    v5 = false
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end

                                if v5 then
                                    v11 = v7
                                    v12 = v6[1]
                                    v13 = v6[2]
                                end
                            end
                        end
                    elseif not ((math.abs((n.look:Dot(v17)))) < 0.98) then
                        for i7 = 1, 2 do
                            v1 = 3 - i7
                            v2 = n.s[i7][1] - v9[i7][2]
                            v3 = v9[i7][1] - n.s[i7][2]
                            v4 = if not (v3 < v2) then -1 else 1
                            v5 = math.max(v2, v3)
                            v3 = true

                            if not (0.9 < a2.LookVector:Dot(u336[i7]) * v4) then
                                v3 = n.look:Dot(u336[i7]) * v4 < -0.9
                            end

                            v2 = (v5
                                - u510.Rules.gap(v18.key, n.key, v3, u510.STREET, u510.GAP))
                                * v4
                            v6 = n.s[v1][1] - v9[v1][1]
                            v7 = n.s[v1][2] - v9[v1][2]
                            v5 = if not ((math.abs(v6)) < math.abs(v7)) then v7 else v6

                            if 0.98 < (a2.LookVector:Dot(n.look))
                                and 0.9 < (math.abs((n.look:Dot(u336[v1])))) then
                                v5 = if not (0 < (n.look:Dot(u336[v1]))) then v6 else v7
                            end

                            v7 = (math.abs(v2)) + math.abs(v5)

                            if not (u510.PULL < (math.abs(v2)))
                                and not (u510.PULL < (math.abs(v5)))
                                and not (v11 <= v7) then
                                v6 = {0, 0, [i7] = v2, [v1] = v5}
                                v5 = true

                                for i8, i9 in v10 do
                                    v8 = v9[1][1] + v6[1]

                                    if v8 < i9.s[1][2] - 0.1 then
                                        v8 = v9[1][2] + v6[1]

                                        if i9.s[1][1] + 0.1 < v8 then
                                            v8 = v9[2][1] + v6[2]

                                            if v8 < i9.s[2][2] - 0.1 then
                                                v8 = v9[2][2] + v6[2]

                                                if i9.s[2][1] + 0.1 < v8 then
                                                    v5 = false
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end

                                if v5 then
                                    v11 = v7
                                    v12 = v6[1]
                                    v13 = v6[2]
                                end
                            end
                        end
                    end
                end
            end

            return v12, v13
        end
    end

    return 0, 0
end

function u510.refused(a1, a2, a3) -- Line: 697; upvalues: u510 (val); types: a1: string, a3: userdata
    if not u510.ruledAt
        or 0.05 < (u510.ruledAt - a3.Position).Magnitude
        or 0.25 < os.clock() - u510.ruledT then
        local Position = a3.Position
        local v1 = os.clock()
        u510.ruledAt = Position
        u510.ruledT = v1
        local v2 = true
        local why = u510.Rules.why
        local id = a2.id

        if why(id, a3, a1, if not u510.moveId then nil else tostring(u510.moveId)) == nil then
            v2 = u510.Rules.onPath(a2.id, a3, a1, u510.moveId)
        end

        u510.ruledOut = v2
    end

    return u510.ruledOut
end

local function update(a1)
    -- Line: 706
    -- upvalues: u498 (ref), LocalPlayer (val), aimPoint (val), u499 (ref), u502 (ref), u503 (ref), u510 (val)
    -- upvalues: u344 (val), Planet (val), Nations (val), rowsHere (val), PlanetNodes (val), u501 (ref), u500 (ref)
    -- upvalues: BuildPlans (val), u507 (ref), u506 (ref), checkSite (val), u466 (val)
    -- types: a1: number
    local v1 = u498
    local Character = LocalPlayer.Character
    local v2 = Character and Character:FindFirstChild("HumanoidRootPart")
    local v3 = aimPoint()

    if v1 and v2 and v3 and u499 then
        local v4, v5, v6
        local v7 = Planet.nearest(v2.Position)
        local Unit = (v3 - v7.center).Unit
        local cf = nil
        local v8 = Nations:FindFirstChild((tostring((LocalPlayer:GetAttribute("Nation")))))
        local Attribute_2 = v8 and v8:GetAttribute("Hall")

        if typeof(Attribute_2) == "CFrame" and (Attribute_2.Position - v3).Magnitude < 1500 then
            cf = Attribute_2
        end

        local v9 = rowsHere(v7)

        if not cf then
            local Magnitude
            v8 = 300

            for i, j in v9 do
                Magnitude = (j.cf.Position - v3).Magnitude

                if Magnitude < v8 then
                    cf = j.cf
                    v8 = Magnitude
                end
            end
        end

        local v10 = PlanetNodes.baseAt(v7, Unit, 0, 0)
        local LookVector = if not cf then v10.LookVector else cf.LookVector
        local v11 = LookVector - Unit * LookVector:Dot(Unit)
        local Unit_2 = if not (0.001 < v11.Magnitude) then v10.LookVector else v11.Unit

        if cf then
            local v12 = Unit_2:Cross(Unit)
            v4 = v3 - cf.Position
            v5 = math.floor((v4:Dot(v12)) / 2 + 0.5) * 2
            v6 = (math.floor((v4:Dot(Unit_2)) / 2 + 0.5)) * 2
            Unit = (cf.Position + v12 * v5 + Unit_2 * v6 + Unit * v4:Dot(Unit) - v7.center).Unit
            v10 = PlanetNodes.baseAt(v7, Unit, 0, 0)
        end

        local v13 = v10:VectorToObjectSpace(Unit_2)
        v4 = math.atan2(v13.X, v13.Z)

        if not u501 then
            v13 = v10:VectorToObjectSpace(u510.face or v2.CFrame.LookVector)
            u501 = math.floor(((if not (0.001 < (math.abs(v13.X)) + math.abs(v13.Z)) then v4 else math.atan2(v13.X, v13.Z)) - v4) / 1.5707963267948966 + 0.5)
        end

        v10 = v4 + (u501 + u500) * 1.5707963267948966

        if #v9 > 0 then
            local v14, v15
            local Unit_3 = Unit_2:Cross(Unit).Unit
            v5 = PlanetNodes.baseAt(v7, Unit, (v3 - v7.center).Magnitude - v7.radius, v10)
            v6, v14 = u510.snap(BuildPlans.def[v1], v5, Unit_3, Unit_2, v9)

            if v6 ~= 0 then
                if not u510.refused(v1, v7, v5 + Unit_3 * v6 + Unit_2 * v14) then
                    v15 = (PlanetNodes.baseAt(v7, (v5.Position + Unit_3 * v6 + Unit_2 * v14 - v7.center).Unit, 0, 0)):VectorToObjectSpace(v5.LookVector)
                    v10 = math.atan2(-v15.X, -v15.Z)
                end
            elseif v14 ~= 0
                and not u510.refused(v1, v7, v5 + Unit_3 * v6 + Unit_2 * v14) then
                v15 = (PlanetNodes.baseAt(v7, (v5.Position + Unit_3 * v6 + Unit_2 * v14 - v7.center).Unit, 0, 0)):VectorToObjectSpace(v5.LookVector)
                v10 = math.atan2(-v15.X, -v15.Z)
            end
        end

        v11 = v7.center + Unit * (v7.radius + 1)
        v9 = 0.005 < (math.abs(v10 - u507))

        if not u506 or 0.05 < (v11 - u506).Magnitude or v9 then
            u506 = v11
            u507 = v10
            u510.pending = true
        end

        if u510.pending then
            if v9 or u510.lastCheck < 0 then
                checkSite(v1, v7, Unit, v10, v2)
            else
                v5 = os.clock() - u510.lastCheck

                if 1 / u510.CHECK_HZ <= v5 then
                    checkSite(v1, v7, Unit, v10, v2)
                end
            end
        end

        v5 = if not u502 then
            if u502 then
                PlanetNodes.baseAt(v7, Unit, u510.siteH or (v3 - v7.center).Magnitude - v7.radius, v10)
            else
                if not u510.pending or not u510.siteH then
                    PlanetNodes.baseAt(v7, Unit, (v3 - v7.center).Magnitude - v7.radius, v10)
                else
                    PlanetNodes.baseAt(v7, Unit, u510.siteH or (v3 - v7.center).Magnitude - v7.radius, v10)
        else
            if not u510.pending then
                u502
            else
                if u502 then
                    PlanetNodes.baseAt(v7, Unit, u510.siteH or (v3 - v7.center).Magnitude - v7.radius, v10)
                else
                    if not u510.pending or not u510.siteH then
                        PlanetNodes.baseAt(v7, Unit, (v3 - v7.center).Magnitude - v7.radius, v10)
                    else
                        PlanetNodes.baseAt(v7, Unit, u510.siteH or (v3 - v7.center).Magnitude - v7.radius, v10)
        local shown = u510.shown

        if not shown then
            v11 = v5
        elseif not (120 < (shown.Position - v5.Position).Magnitude) then
            v11 = shown:Lerp(v5, 1 - (math.exp(-u510.EASE * a1)))

            if (v11.Position - v5.Position).Magnitude < 0.01
                and 0.99999 < (v11.LookVector:Dot(v5.LookVector)) then
                v11 = v5
            end
        else
            v11 = v5
        end

        u510.shown = v11
        local placeBlueprint = BuildPlans.placeBlueprint
        local v16 = u502 ~= nil

        placeBlueprint(u499, v11, v16)

        if u499.Parent ~= workspace then
            u499.Parent = workspace
        end

        u344.Text = not u502 and u503 or ""
        u466.BackgroundTransparency = if not u502 then 0.6 else 0

        return
    end

    if u499 then
        u499.Parent = nil
    end

    u502 = nil
    u503 = "Aim at the ground"
    u510.shown = nil
    u344.Text = u503
end

local function stopPlacing()
    -- Line: 808
    -- upvalues: u498 (ref), u510 (val), u508 (ref), u499 (ref), ContextActionService (val), Keybinds (val)
    -- upvalues: MobileButtons (val), ScreenGui (val), u160 (ref)
    if not u498 then
        return
    end

    u498 = nil
    u510.field = false

    if u508 then
        u508:Disconnect()

        u508 = nil
    end

    if u499 then
        u499.Parent = nil
        u499 = nil
    end

    ContextActionService:UnbindAction("BuildPlace")
    Keybinds.unbind("BuildTurn")
    MobileButtons.popContext("building")

    ScreenGui.Enabled = false

    if u510.moveId then
        u510.moveId = nil
        u510.face = nil

        u160(nil)
    end
end

local u566 = -1

local function tryPlace()
    -- Line: 833
    -- upvalues: u498 (ref), u510 (val), LocalPlayer (val), u506 (ref), Planet (val), checkSite (val), u507 (ref)
    -- upvalues: u502 (ref), u504 (ref), u566 (ref), u125 (val), u505 (ref), u503 (ref)
    local v1

    if u498 and u510.pending then
        local Character = LocalPlayer.Character
        v1 = Character and Character:FindFirstChild("HumanoidRootPart")

        if v1 and u506 then
            local v2 = Planet.nearest(v1.Position)
            checkSite(u498, v2, (u506 - v2.center).Unit, u507, v1)
        end
    end

    if u498 and u502 and u504 then
        if os.clock() - u566 < 0.6 then
            return
        end

        u566 = os.clock()

        if u510.moveId then
            u125:FireServer("move", u510.moveId, u504, u505)
            return
        end

        local v3 = u505
        u125:FireServer(if not u510.field then "place" else "field", u498, u504, v3)

        return
    end

    v1 = u503 or "Can't build here"
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(v1)
    end
end

local function ghostFor(a1) -- Line: 861; upvalues: u510 (val), BuildPlans (val); types: a1: string
    local v1 = u510.ghosts[a1]
    local v2 = table.find(u510.ghostOrder, a1)

    if v2 then
        table.remove(u510.ghostOrder, v2)
    end

    if not v1 then
        v1 = BuildPlans.blueprint(a1)
        u510.ghosts[a1] = v1
        local v3 = #u510.ghostOrder

        if u510.CACHE <= v3 then
            v2 = table.remove(u510.ghostOrder, 1)
            v3 = u510.ghosts[v2]
            u510.ghosts[v2] = nil

            if v3 then
                v3:Destroy()
            end
        end
    end

    table.insert(u510.ghostOrder, a1)

    return v1
end

function u158(a1, a2)
    -- Line: 883
    -- upvalues: stopPlacing (val), u498 (ref), ReplicatedStorage (val), Structures (val), u510 (val), u160 (ref)
    -- upvalues: u500 (ref), u501 (ref), u506 (ref), u507 (ref), u504 (ref), u502 (ref), u503 (ref), u499 (ref)
    -- upvalues: ghostFor (val), u328 (val), spaced (val), BuildPlans (val), ScreenGui (val), u375 (ref)
    -- upvalues: UserInputService (val), UIStyle (val), u470 (val), u402 (val), Keybinds (val), u304 (val)
    -- upvalues: MobileButtons (val), ContextActionService (val), tryPlace (val), u508 (ref), RunService (val)
    -- upvalues: update (val)
    -- types: a1: string, a2: number?
    local v1
    stopPlacing()

    u498 = a1

    if not a2 then
        require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("AnalyticsClient")).pick("buildings", a1)
    end

    if a2 then
        v1 = Structures:FindFirstChild((tostring(a2)))
        local Attribute = v1 and v1:GetAttribute("CF")
        u510.moveId = a2
        u510.face = if typeof(Attribute) ~= "CFrame" then nil else -Attribute.LookVector

        u160(nil)
    end

    u500 = 0
    u501 = nil
    u506 = nil
    u507 = 1000000000
    u504 = nil
    u502 = nil
    u503 = nil
    u510.pending = false
    u510.lastCheck = -1
    u510.siteH = nil
    u510.shown = nil
    u510.rowsAt = -1
    u499 = ghostFor(a1)
    local v2 = if not a2 then " blueprint" else ""
    u328.Text = spaced((if not a2 then "" else "Moving ") .. BuildPlans.def[a1].name .. v2)
    ScreenGui.Enabled = true
    v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = workspace:GetAttribute("TouchTest") == true
    end

    u375 = v1
    v1 = UIStyle.GamepadUI.isPad()
    u470.Visible = u375 or v1
    local cap = UIStyle.GamepadUI.cap
    local v3 = if not v1 then
        "Click to place   ·   "
            .. (Keybinds.label("placeRotate"))
                .. " to turn 90°   ·   " .. (Keybinds.label("remove")) .. " to cancel"
    else
        string.format("Aim with the middle of the screen   ·   %s place   ·   %s turn 90°   ·   %s cancel", cap(Enum.KeyCode.ButtonR2), cap(Enum.KeyCode.ButtonY), cap(Enum.KeyCode.ButtonB))
    u402.Text = v3
    u402.Visible = not u375
    v3 = if not u375 then Vector2.new(0.5, 1) else Vector2.new(0.5, 0)
    u304.AnchorPoint = v3
    v3 = if not u375 then UDim2.new(0.5, 0, 1, -150) else UDim2.new(0.5, 0, 0, 62)
    u304.Position = v3

    if u375 then
        MobileButtons.pushContext("building")
    end

    local v4 = Enum.ContextActionPriority.High.Value + 100
    local MouseButton1 = Enum.UserInputType.MouseButton1
    local ButtonR2 = Enum.KeyCode.ButtonR2

    ContextActionService:BindActionAtPriority(
        "BuildPlace",
        function(a1, a2) -- Line: 917; upvalues: tryPlace (upval)
            if a2 == Enum.UserInputState.Begin then
                tryPlace()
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
        "BuildTurn",
        {"placeRotate", "remove"},
        function(a1, a2, a3)
            -- Line: 923
            -- upvalues: Keybinds (upval), UIStyle (upval), stopPlacing (upval), u500 (upval)
            if Keybinds.fromPad(a3) and UIStyle.GamepadUI.anyOpen() then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                if Keybinds.match(a3, "remove") then
                    stopPlacing()
                elseif a3.KeyCode ~= Enum.KeyCode.ButtonB then
                    u500 = (u500 + 1) % 4
                else
                    stopPlacing()
                end
            end

            return Enum.ContextActionResult.Sink
        end,
        v5,
        Enum.KeyCode.ButtonY,
        Enum.KeyCode.ButtonB
    )

    u508 = RunService.RenderStepped:Connect(update)
end

local v15 = _G

function v15.StartFieldPlacing(a1) -- Line: 940; upvalues: u159 (ref), u158 (ref), u510 (val); types: a1: string
    u159(false)
    u158(a1)

    u510.field = true
end

MobileButtons.register(
    "build_place",
    {
        label = "PUT",
        kind = "tap",
        slot = 1,
        priority = 30,
        contexts = {"building"},
        onPress = function() -- Line: 948; upvalues: tryPlace (val)
            tryPlace()
        end,
    }
)

MobileButtons.register(
    "build_turn",
    {
        label = "TURN",
        kind = "tap",
        priority = 20,
        contexts = {"building"},
        onPress = function() -- Line: 952; upvalues: u500 (ref)
            u500 = (u500 + 1) % 4
        end,
    }
)

MobileButtons.register(
    "build_cancel",
    {
        label = "X",
        kind = "tap",
        priority = 10,
        contexts = {"building"},
        onPress = function() -- Line: 956; upvalues: stopPlacing (val)
            stopPlacing()
        end,
    }
)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 959
    -- upvalues: u375 (ref), UserInputService (val), u470 (val), UIStyle (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = workspace:GetAttribute("TouchTest") == true
    end

    u470.Visible = v1 or UIStyle.GamepadUI.isPad()
end)

v12.Activated:Connect(stopPlacing)

v13.Activated:Connect(function() -- Line: 856; upvalues: u500 (ref)
    u500 = (u500 + 1) % 4
end)

u466.Activated:Connect(tryPlace)

LocalPlayer.CharacterRemoving:Connect(function() -- Line: 967; upvalues: stopPlacing (val), u159 (ref)
    stopPlacing()
    u159(false)
end)

u125.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 972
    -- upvalues: u502 (ref), Sfx (val), stopPlacing (val), BuildPlans (val), u159 (ref), u158 (ref)
    -- types: a1: string
    local v1

    if a1 == "placed" then
        if u502 then
            Sfx.at(Sfx.BuildPlace, u502.Position)
        end

        stopPlacing()

        v1 = BuildPlans.def[a2].name .. " blueprint placed - add the materials to it"
        local ShowToast = _G.ShowToast

        if not ShowToast then
            return
        end

        ShowToast(v1)

        return
    end

    if a1 == "move"
        and type(a2) == "number"
        and type(a3) == "string"
        and BuildPlans.def[a3] then
        u159(false)
        u158(a3, a2)

        return
    end

    if a1 == "moved" then
        if u502 then
            Sfx.at(Sfx.BuildPlace, u502.Position)
        end

        stopPlacing()

        return
    end

    if a1 == "toast" then
        v1 = tostring(a2)
        local ShowToast_2 = _G.ShowToast

        if ShowToast_2 then
            ShowToast_2(v1)
        end
    end
end)

local u643 = false

function u160(a1)
    -- Line: 994
    -- upvalues: PlanetNodes (val), Structures (val), BuildPlans (val), u510 (val), LocalPlayer (val), Planet (val)
    -- upvalues: u643 (ref), u226 (ref), u157 (ref)
    -- types: a1: number?
    local Attribute, Attribute_2, structures_2, v1, v2, v3, v4
    table.clear(PlanetNodes.structures)

    local v5 = a1

    for i, j in Structures:GetChildren() do
        v3 = BuildPlans.def[j:GetAttribute("Plan")]
        Attribute = j:GetAttribute("CF")
        Attribute_2 = j:GetAttribute("Planet")

        if j:GetAttribute("Plan") ~= "WoodenWagon" then
            v4 = false

            if u510.moveId ~= nil then
                v4 = j.Name == tostring(u510.moveId)
            end
        else
            v4 = true

            if j:GetAttribute("Built") ~= true then
                v4 = false

                if u510.moveId ~= nil then
                    v4 = j.Name == tostring(u510.moveId)
                end
            end
        end

        if v3 and typeof(Attribute) == "CFrame" and type(Attribute_2) == "number" and not v4 then
            structures_2 = PlanetNodes.structures
            v2 = PlanetNodes.structures[Attribute_2] or {}
            structures_2[Attribute_2] = v2
            v1 = j:GetAttribute("Built") == true

            table.insert(
                PlanetNodes.structures[Attribute_2],
                {
                    cf = Attribute,
                    lo = v3.lo,
                    hi = v3.hi,
                    inside = if not v1 then nil else v3.inside,
                    line = v3.line,
                    key = j:GetAttribute("Plan"),
                }
            )
        end
    end

    local Character = LocalPlayer.Character
    local v6 = Character and Character:FindFirstChild("HumanoidRootPart")

    if v5 and v6 and Planet.nearest(v6.Position).id == v5 and not u643 then
        u643 = true
        task.delay(
            0.5,
            function() -- Line: 1011; upvalues: u643 (upval)
                u643 = false
                local RedrawPlants = _G.RedrawPlants

                if RedrawPlants then
                    RedrawPlants()
                end
            end
        )
    end

    if u226 then
        u157()
    end
end

local function watchInfo(a1) -- Line: 1023; upvalues: u160 (ref); types: a1: userdata
    for i, j in {"Built", "CF"} do
        (a1:GetAttributeChangedSignal(j)):Connect(function() -- Line: 1025; upvalues: u160 (upval), a1 (val)
            u160((a1:GetAttribute("Planet")))
        end)
    end
end

Structures.ChildAdded:Connect(function(a1) -- Line: 1030; upvalues: u160 (ref), watchInfo (val)
    u160((a1:GetAttribute("Planet")))
    watchInfo(a1)
end)

Structures.ChildRemoved:Connect(function(a1) -- Line: 1034; upvalues: u160 (ref)
    u160((a1:GetAttribute("Planet")))
end)

for m, i5 in Structures:GetChildren() do
    watchInfo(i5)
end

u160(nil)

function v12(a1) -- Line: 1044; upvalues: Nations (val)
    local v1 = false

    if type(a1) == "number" then
        v1 = Nations:FindFirstChild((tostring(a1)))
    end

    return v1 and v1:GetAttribute("LeaderId")
end

local function syncPrompt(a1) -- Line: 1048; upvalues: LocalPlayer (val), Nations (val); types: a1: userdata
    local v1

    if not a1:IsA("ProximityPrompt") then
        return
    end

    local Attribute = LocalPlayer:GetAttribute("Nation")
    local Attribute_2 = a1:GetAttribute("Nation")

    if a1:HasTag("PlanCancel") then
        local v2 = false

        if Attribute_2 == Attribute then
            v2 = true

            if (a1:GetAttribute("Owner")) ~= LocalPlayer.UserId then
                v1 = false

                if type(Attribute_2) == "number" then
                    v1 = Nations:FindFirstChild((tostring(Attribute_2)))
                end

                v2 = (v1 and v1:GetAttribute("LeaderId")) == LocalPlayer.UserId
            end
        end

        a1.Enabled = v2

        return
    end

    if not a1:HasTag("BuildRemove") then
        a1.Enabled = Attribute_2 == Attribute
        return
    end

    local Character = LocalPlayer.Character
    local v3 = false

    if Character ~= nil then
        v3 = Character:GetAttribute("Held") == "Wrench"
    end

    v1 = false

    if type(Attribute_2) == "number" then
        v1 = false

        if Attribute_2 ~= 0 then
            v1 = false

            if Attribute_2 == Attribute then
                v1 = v3
            end
        end
    end

    a1.Enabled = v1
end

local function syncPrompts() -- Line: 1065; upvalues: CollectionService (val), syncPrompt (val)
    local v1 = {"PlanCancel", "PlanAdd", "BuildRemove"}
    local v2 = nil
    local v3 = nil

    for i, j in v1, v2, v3 do
        for k, n in CollectionService:GetTagged(j) do
            syncPrompt(n)
        end
    end
end

;(CollectionService:GetInstanceAddedSignal("PlanCancel")):Connect(syncPrompt)
;(CollectionService:GetInstanceAddedSignal("PlanAdd")):Connect(syncPrompt)
;(CollectionService:GetInstanceAddedSignal("BuildRemove")):Connect(syncPrompt)
;(LocalPlayer:GetAttributeChangedSignal("Nation")):Connect(syncPrompts)
;(workspace:GetAttributeChangedSignal("NationMoves")):Connect(syncPrompts)
;(LocalPlayer:GetAttributeChangedSignal("Job")):Connect(syncPrompts)
;(LocalPlayer:GetAttributeChangedSignal("AnyJob")):Connect(syncPrompts)

local function v16(a1) -- Line: 1079; upvalues: syncPrompts (val); types: a1: userdata
    (a1:GetAttributeChangedSignal("Held")):Connect(syncPrompts)
    syncPrompts()
end

LocalPlayer.CharacterAdded:Connect(v16)

if LocalPlayer.Character then
    task.defer(v16, LocalPlayer.Character)
end

for i6, i7 in Nations:GetChildren() do
    (i7:GetAttributeChangedSignal("LeaderId")):Connect(syncPrompts)

    ;(i7:GetAttributeChangedSignal("HallLevel")):Connect(function() -- Line: 1089; upvalues: u226 (ref), u157 (ref)
        if u226 then
            u157()
        end
    end)
end

syncPrompts()

function v16(a1) -- Line: 1102; types: a1: userdata
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    local Attribute = a1:GetAttribute("CF")

    if typeof(Attribute) == "CFrame" then
        return Attribute, BoundingBox_2
    end

    return BoundingBox * CFrame.new(0, -BoundingBox_2.Y / 2, 0), BoundingBox_2
end

local function formIn(a1) -- Line: 1110; upvalues: Sfx (val), BuildFX (val); types: a1: userdata
    local Attribute = a1:GetAttribute("FormedAt")

    if type(Attribute) == "number" then
        if not (workspace:GetServerTimeNow() - Attribute > 3) then
            local Pivot = a1:GetPivot()
            Sfx.at(Sfx.BuildDone, Pivot.Position + Pivot.UpVector * 2)

            local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
            local v1 = a1:GetAttribute("CF")

            BuildFX.building(if typeof(v1) ~= "CFrame" then BoundingBox * CFrame.new(0, -BoundingBox_2.Y / 2, 0) else v1, BoundingBox_2, "form")
        end
    end
end

local u771 = {}
local u772 = false

local function flushKnock() -- Line: 1123; upvalues: u772 (ref), u771 (ref), Sfx (val), BuildFX (val), Planet (val)
    u772 = false
    local v1 = u771
    u771 = {}
    local v2 = Vector3.new(0, 0, 0)
    local v3 = 0
    local v4 = v1

    for i, j in v4 do
        if j.Parent then
            v2 = v2 + j.Position
            v3 = v3 + 1
        end
    end

    if v3 > 0 then
        local BuildPieceRegions = Sfx.BuildPieceRegions
        Sfx.at(Sfx.BuildPiece, v2 / v3, nil, Sfx.pick(BuildPieceRegions))

        v4 = 0

        for k, n in v1 do
            if n.Parent then
                BuildFX.piece(n.Position, Planet.up(n.Position))

                v4 = v4 + 1

                if v4 >= 3 then
                    break
                end
            end
        end
    end
end

local function watchBlueprint(a1)
    -- Line: 1150
    -- upvalues: u771 (ref), u772 (ref), flushKnock (val)
    -- types: a1: userdata
    if a1:IsA("Model") and a1:GetAttribute("Blueprint") then
        for i, j in a1:GetDescendants() do
            if j:IsA("BasePart") then
                (j:GetAttributeChangedSignal("Real")):Connect(function()
                    -- Line: 1156
                    -- upvalues: j (val), u771 (upval), u772 (upval), flushKnock (upval)
                    if j:GetAttribute("Real") then
                        table.insert(u771, j)

                        if not u772 then
                            u772 = true
                            task.defer(flushKnock)
                        end
                    end
                end)
            end
        end

        a1.DescendantAdded:Connect(function(a1)
            -- Line: 1154
            -- upvalues: u771 (upval), u772 (upval), flushKnock (upval)
            -- types: a1: userdata
            if a1:IsA("BasePart") then
                (a1:GetAttributeChangedSignal("Real")):Connect(function()
                    -- Line: 1156
                    -- upvalues: a1 (val), u771 (upval), u772 (upval), flushKnock (upval)
                    if a1:GetAttribute("Real") then
                        table.insert(u771, a1)

                        if not u772 then
                            u772 = true
                            task.defer(flushKnock)
                        end
                    end
                end)
            end
        end)
    end
end

local v17 = workspace:WaitForChild("TownHalls")

v17.ChildAdded:Connect(function(a1) -- Line: 1174; upvalues: watchBlueprint (val), formIn (val)
    task.defer(function() -- Line: 1175; upvalues: a1 (val), watchBlueprint (upval), formIn (upval)
        if a1:IsA("Model") then
            watchBlueprint(a1)
            formIn(a1)
        end
    end)
end)

for i8, i9 in v17:GetChildren() do
    watchBlueprint(i9)
end

local u798 = {}

local function addFire(a1) -- Line: 1196; upvalues: u798 (val); types: a1: userdata
    local v1, v2, v3

    for i, j in a1:GetDescendants() do
        if j:IsA("PointLight") and j.Parent and j.Parent.Name == "Fire" then
            v1 = {}
            v2 = {}

            for k, n in a1:GetChildren() do
                if n:IsA("BasePart") and n.Name == "flame" then
                    table.insert(v1, n)

                    v2[n] = n.Size
                end
            end

            v3 = {light = j, flames = v1, base = v2, seed = math.random() * 100}
            u798[j] = v3
        end
    end
end

local function v18(a1) -- Line: 1211; upvalues: BuildFX (val); types: a1: table
    local kit = a1.kit

    if kit then
        BuildFX.freeFire(kit)

        a1.kit = nil

        for i, j in a1.flames do
            j.LocalTransparencyModifier = 0
        end
    end
end

local u805 = setmetatable(
    {},
    {__mode = "k"}
)

local function watchHp(a1) -- Line: 1225; upvalues: u805 (val), UIStyle (val), BuildPlans (val); types: a1: userdata
    if u805[a1] then
        return
    end

    u805[a1] = true
    local Attribute = a1:GetAttribute("HP")
    local u9 = 0
    local u10 = nil
    local u11 = nil

    ;(a1:GetAttributeChangedSignal("HP")):Connect(function()
        -- Line: 1234
        -- upvalues: a1 (val), Attribute (ref), u10 (ref), u11 (ref), UIStyle (upval), BuildPlans (upval), u9 (ref)
        local v1 = a1:GetAttribute("HP")
        local Attribute_2 = a1:GetAttribute("MaxHP")

        if type(v1) == "number" and type(Attribute_2) == "number" and not (Attribute_2 <= 0) then
            local v2 = false

            if type(Attribute) == "number" then
                v2 = v1 < Attribute
            end

            Attribute = v1

            if Attribute_2 <= v1 then
                if u10 then
                    u10.Enabled = false
                end

                return
            end

            if not v2 then
                if u10 and u11 then
                    u11.Size = UDim2.fromScale(math.clamp(v1 / Attribute_2, 0, 1), 1)
                end

                return
            end

            local TakeApartAt = a1:FindFirstChild("TakeApartAt")

            if not TakeApartAt then
                return
            end

            if not u10 then
                local BillboardGui = Instance.new("BillboardGui")
                BillboardGui.Name = "HpBar"
                BillboardGui.Adornee = TakeApartAt
                BillboardGui.Size = UDim2.fromOffset(170, 30)
                BillboardGui.MaxDistance = 90
                BillboardGui.LightInfluence = 0
                local TextLabel = Instance.new("TextLabel")
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(1, 0, 0, 14)
                TextLabel.FontFace = UIStyle.font(Enum.FontWeight.Bold)
                TextLabel.TextSize = 12
                TextLabel.TextColor3 = Color3.new(1, 1, 1)
                TextLabel.TextStrokeTransparency = 0.4
                local v3 = BuildPlans.def[a1:GetAttribute("Plan")]
                TextLabel.Text = if not v3 then "" else v3.name
                TextLabel.Parent = BillboardGui
                local Frame = Instance.new("Frame")
                Frame.BackgroundColor3 = Color3.new(0, 0, 0)
                Frame.BackgroundTransparency = 0.35
                Frame.BorderSizePixel = 0
                Frame.Position = UDim2.fromOffset(0, 17)
                Frame.Size = UDim2.new(1, 0, 0, 10)
                Frame.Parent = BillboardGui
                local v4 = Instance.new("Frame")
                v4.BackgroundColor3 = Color3.fromRGB(226, 72, 64)
                v4.BorderSizePixel = 0
                v4.Parent = Frame
                BillboardGui.Parent = a1
                u10 = BillboardGui
                u11 = v4
            end

            local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
            local u128 = u10
            u128.StudsOffsetWorldSpace = BoundingBox.Position
                + BoundingBox.UpVector * (BoundingBox_2.Y / 2 + 2.5)
                - TakeApartAt.Position
            u128.Enabled = true
            u11.Size = UDim2.fromScale(math.clamp(v1 / Attribute_2, 0, 1), 1)
            u9 = u9 + 1
            local u156 = u9

            task.delay(
                5,
                function() -- Line: 1295; upvalues: u156 (val), u9 (upval), u128 (val)
                    if u156 == u9 then
                        u128.Enabled = false
                    end
                end
            )
        end
    end)
end

local u809 = {}

local function remember(a1) -- Line: 1307; upvalues: u809 (val); types: a1: userdata
    local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
    local Attribute = a1:GetAttribute("CF")
    local v1 = if typeof(Attribute) ~= "CFrame" then
        BoundingBox * CFrame.new(0, -BoundingBox_2.Y / 2, 0)
    else
        Attribute
    u809[a1] = {
        id = a1:GetAttribute("Id"),
        base = v1,
        size = BoundingBox_2,
        t = os.clock(),
        level = a1:GetAttribute("Level"),
    }
end

local function onBuilding(a1)
    -- Line: 1311
    -- upvalues: watchHp (val), watchBlueprint (val), formIn (val), addFire (val), remember (val), u809 (val)
    -- upvalues: BuildFX (val)
    -- types: a1: userdata
    if not a1:IsA("Model") then
        return
    end

    watchHp(a1)
    watchBlueprint(a1)
    formIn(a1)
    addFire(a1)

    if not a1:GetAttribute("Blueprint") then
        remember(a1)
    end

    ;(a1:GetAttributeChangedSignal("Blueprint")):Connect(function() -- Line: 1322; upvalues: a1 (val), remember (upval)
        if not a1:GetAttribute("Blueprint") then
            task.delay(
                0.5,
                function() -- Line: 1324; upvalues: a1 (upval), remember (upval)
                    if a1.Parent then
                        remember(a1)
                    end
                end
            )
        end
    end)

    ;(a1:GetAttributeChangedSignal("Level")):Connect(function()
        -- Line: 1331
        -- upvalues: u809 (upval), a1 (val), remember (upval), BuildFX (upval)
        local v1 = u809[a1]
        local Attribute = a1:GetAttribute("Level")

        if v1
            and type(Attribute) == "number"
            and type(v1.level) == "number"
            and v1.level < Attribute
            and 2 < os.clock() - v1.t then
            task.delay(
                0.1,
                function() -- Line: 1335; upvalues: a1 (upval), remember (upval), u809 (upval), BuildFX (upval)
                    if a1.Parent then
                        remember(a1)

                        local v1 = u809[a1]
                        BuildFX.building(v1.base, v1.size, "up")
                    end
                end
            )
            return
        end

        if v1 then
            v1.level = Attribute
        end
    end)
end

v5.ChildAdded:Connect(function(a1) -- Line: 1347; upvalues: onBuilding (val)
    task.defer(onBuilding, a1)
end)

v5.ChildRemoved:Connect(function(a1) -- Line: 1350; upvalues: u798 (val), BuildFX (val), u809 (val), Structures (val)
    local kit, u18
    local v1 = nil
    local v2 = nil

    for i, j in u798, v1, v2 do
        if i:IsDescendantOf(a1) then
            kit = j.kit

            if kit then
                BuildFX.freeFire(kit)

                j.kit = nil

                for k, n in j.flames do
                    n.LocalTransparencyModifier = 0
                end
            end

            u798[i] = nil
        elseif not i.Parent then
            kit = j.kit

            if kit then
                BuildFX.freeFire(kit)

                j.kit = nil

                for m, i5 in j.flames do
                    i5.LocalTransparencyModifier = 0
                end
            end

            u798[i] = nil
        end
    end

    if not a1:IsA("Model") then
        u18 = nil
    else
        u18 = u809[a1]

        if not u18 then
            u18 = nil
        end
    end

    u809[a1] = nil

    if u18 and u18.id ~= nil then
        task.delay(
            0.15,
            function() -- Line: 1361; upvalues: Structures (upval), u18 (val), a1 (val), BuildFX (upval)
                if not Structures:FindFirstChild((tostring(u18.id))) and not a1.Parent then
                    BuildFX.building(u18.base, u18.size, "fall")
                end
            end
        )
    end
end)

for i10, i11 in v5:GetChildren() do
    onBuilding(i11)
end

local u838 = 0
local u839 = 0

RunService.Heartbeat:Connect(function(a1) -- Line: 1374; upvalues: u838 (ref), u839 (ref), u798 (val), BuildFX (val)
    u838 = u838 - a1
    u839 = u839 - a1

    if not (u838 > 0) and next(u798) ~= nil then
        local Parent_3, kit_3, kit_4, v1, v2, v3, v4
        u838 = 0.06666666666666667
        local Position = workspace.CurrentCamera.CFrame.Position
        local v5 = os.clock()

        if u839 <= 0 then
            local Magnitude, Parent, Parent_2, kit, kit_2
            u839 = 0.5
            local v6 = {}

            for i, j in u798 do
                Parent_2 = i.Parent

                if Parent_2 and Parent_2.Parent and i.Enabled then
                    Magnitude = (Parent_2.Position - Position).Magnitude

                    if Magnitude < 160 then
                        table.insert(
                            v6,
                            {f = j, d = Magnitude}
                        )
                    end
                end
            end

            table.sort(
                v6,
                function(a1, a2) -- Line: 1396
                    return a1.d < a2.d
                end
            )

            v3 = {}

            for k = 1, (math.min(#v6, 6)) do
                v3[v6[k].f] = true
            end

            local v7 = nil
            local v8 = nil

            for n, m in u798, v7, v8 do
                if m.kit and not v3[m] then
                    kit_2 = m.kit

                    if kit_2 then
                        BuildFX.freeFire(kit_2)

                        m.kit = nil

                        for i5, i6 in m.flames do
                            i6.LocalTransparencyModifier = 0
                        end
                    end
                end
            end

            v7 = nil
            v8 = nil

            for i7 in v3, v7, v8 do
                Parent = i7.light.Parent

                if i7.kit and i7.at and 0.5 < (Parent.Position - i7.at).Magnitude then
                    kit = i7.kit

                    if kit then
                        BuildFX.freeFire(kit)

                        i7.kit = nil

                        for i8, i9 in i7.flames do
                            i9.LocalTransparencyModifier = 0
                        end
                    end
                end

                if not i7.kit then
                    i7.kit = BuildFX.fire(Parent)
                    i7.at = Parent.Position

                    for i10, i11 in i7.flames do
                        i11.LocalTransparencyModifier = 1
                    end
                end
            end
        end

        v3 = nil
        local v9 = nil

        for i12, i13 in u798, v3, v9 do
            Parent_3 = i12.Parent

            if not Parent_3 then
                kit_4 = i13.kit

                if kit_4 then
                    BuildFX.freeFire(kit_4)

                    i13.kit = nil

                    for i14, i15 in i13.flames do
                        i15.LocalTransparencyModifier = 0
                    end
                end

                u798[i12] = nil
            elseif not Parent_3.Parent then
                kit_4 = i13.kit

                if kit_4 then
                    BuildFX.freeFire(kit_4)

                    i13.kit = nil

                    for i20, i21 in i13.flames do
                        i21.LocalTransparencyModifier = 0
                    end
                end

                u798[i12] = nil
            elseif not (160 < (Parent_3.Position - Position).Magnitude) then
                if i12.Enabled then
                    v4 = math.noise(v5 * 3.2, i13.seed)
                    i12.Brightness = 0.9 + v4 * 0.3
                    v1 = 0
                    v2 = 0

                    for i16, i17 in i13.flames do
                        i17.Transparency = 0.35
                            + math.noise(v5 * 5, i13.seed + i16 * 7) * 0.25
                        v4 = i13.base[i17]

                        if v4 and 0 < v4.X then
                            v1 = v1 + i17.Size.X / v4.X
                            v2 = v2 + 1
                        end
                    end

                    kit_3 = i13.kit

                    if kit_3 then
                        BuildFX.setFire(kit_3, if not (v2 > 0) then 1 else v1 / v2, BuildFX.lod(Parent_3.Position))
                    end
                else
                    for i18, i19 in i13.flames do
                        i19.Transparency = 1
                    end

                    if i13.kit then
                        BuildFX.setFire(i13.kit, 0, 0)
                    end
                end
            end
        end
    end
end)

v5 = Instance.new("BindableFunction")
v5.Name = "Test"
v5.Parent = gui

function v5.OnInvoke(a1, a2)
    -- Line: 1463
    -- upvalues: u159 (ref), u158 (ref), u500 (ref), tryPlace (val), stopPlacing (val), u509 (ref), u498 (ref)
    -- upvalues: u502 (ref), u503 (ref), u505 (ref), u226 (ref)
    -- types: a1: string
    if a1 == "open" then
        u159(true)
    elseif a1 == "close" then
        u159(false)
    elseif a1 == "start" then
        u158(a2)
    elseif a1 == "turn" then
        u500 = (u500 + 1) % 4
    elseif a1 == "click" then
        tryPlace()
    elseif a1 == "stop" then
        stopPlacing()
    elseif a1 == "aim" then
        u509 = a2
    end

    return string.format("placing=%s ok=%s why=%s yaw=%.2f q=%d open=%s", tostring(u498), tostring(u502 ~= nil), tostring(u503), u505, u500, (tostring(u226)))
end