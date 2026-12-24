-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Crafting
-- Decompile time: 16.88 ms

local TextButton, addTile, v1, v2, v3, v4
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Items = require(Shared:WaitForChild("Items"))
local Jobs = require(Shared:WaitForChild("Jobs"))
local PlanetNodes = require(Shared:WaitForChild("PlanetNodes"))
local Stage = require(Shared:WaitForChild("Stage"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local StationMenu = require(Shared:WaitForChild("StationMenu"))
local Gather = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Gather")
local LocalPlayer = Players.LocalPlayer
local WHITE = UIStyle.WHITE
local INK = UIStyle.INK
local GREY = UIStyle.GREY

local function whenModel(a1, a2)
    -- Line: 41
    -- upvalues: ReplicatedStorage (val), Items (val)
    -- types: a1: string, a2: function
    task.spawn(function() -- Line: 42; upvalues: ReplicatedStorage (upval), a1 (val), Items (upval), a2 (val)
        (ReplicatedStorage:WaitForChild("ItemModels", (1 / 0))):WaitForChild(a1, (1 / 0))

        local v1 = Items.iconModel(a1)

        if v1 then
            a2(v1)
        end
    end)
end

local u475 = {}
local u477 = {}
local u479 = "All"
local u481 = "Tools"
local u483 = {Tools = "Crafting Table", Smith = "Blacksmith", BioLab = "Bio Lab", Bounty = "Bounty Post"}
local u88 = nil
local u89 = nil
local u90 = nil

local function newViewport(a1) -- Line: 63; upvalues: StationMenu (val); types: a1: userdata
    local v1, v2 = StationMenu.viewport(a1, 28, -0.7)
    v2.CFrame = CFrame.lookAt(Vector3.new(5, 4, 9.5), (Vector3.new(0, 0, 0)))

    return v1
end

local u485 = StationMenu.new({
    name = "Crafting",
    desc = true,
    tabs = Items.TABS,
    onTab = function(a1) -- Line: 73; upvalues: u479 (ref), u88 (ref); types: a1: string
        u479 = a1
        u88(true)
    end,
    onClose = function() -- Line: 77; upvalues: u90 (ref)
        u90(false)
    end,
    onAction = function() -- Line: 80; upvalues: u89 (ref)
        u89()
    end,
    icon = function(a1) -- Line: 83; upvalues: StationMenu (val), ReplicatedStorage (val), Items (val)
        local v1, v2 = StationMenu.viewport(a1.inner, 28, -0.7)
        v2.CFrame = CFrame.lookAt(Vector3.new(5, 4, 9.5), (Vector3.new(0, 0, 0)))
        local u13 = v1
        a1.icon = u13
        local key = a1.key

        local function u15(a1) -- Line: 86; upvalues: u13 (val)
            a1.Parent = u13
        end

        task.spawn(function() -- Line: 42; upvalues: ReplicatedStorage (upval), key (val), Items (upval), u15 (val)
            (ReplicatedStorage:WaitForChild("ItemModels", (1 / 0))):WaitForChild(key, (1 / 0))

            local v1 = Items.iconModel(key)

            if v1 then
                u15(v1)
            end
        end)
    end,
})
local gui = u485.gui
local card = u485.card
local button = u485.button
local v5, v6 = StationMenu.viewport(u485.picture, 28, -0.7)
v6.CFrame = CFrame.lookAt(Vector3.new(5, 4, 9.5), (Vector3.new(0, 0, 0)))
local u493 = v5
local u495 = {}
local u496 = {
    SteelIngot = {
        title = "HOW TO GET STARMETAL",
        steps = {
            "Craft a Crystal Pickaxe at a Blacksmith",
            "Fly to another planet. Home planets never have starmetal",
            "Find the dark metal rocks and mine them (you can carry 5 ore)",
            "Smelt the ore in a Lv 2 Forge",
            "Hammer the hot ore into an ingot on the anvil",
        },
    },
}
local u498 = {}

for i, j in u485.chips do
    TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.BackgroundTransparency = 1
    TextButton.Text = ""
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.ZIndex = 4
    TextButton.Visible = false
    TextButton.Parent = j.frame

    UIStyle.corner(TextButton)

    v1 = StationMenu.label(TextButton, "i", Enum.FontWeight.Bold, 14, INK)
    v1.AnchorPoint = Vector2.new(1, 0)
    v1.Position = UDim2.new(1, -4, 0, 4)
    v1.Size = UDim2.fromOffset(18, 18)
    v1.BackgroundTransparency = 0
    v1.BackgroundColor3 = WHITE
    v1.TextXAlignment = Enum.TextXAlignment.Center
    v1.ZIndex = 5

    UIStyle.corner(v1, 9)

    u498[i] = TextButton
    u485.tip.on(
        j.frame,
        function() -- Line: 127; upvalues: j (val)
            return j.key
        end,
        TextButton
    )
end

local u473 = Instance.new("ScrollingFrame")
u473.Size = UDim2.new(1, 0, 1, u485.topRoom)
u473.BackgroundTransparency = 1
u473.BorderSizePixel = 0
u473.ScrollBarThickness = 3
u473.ScrollBarImageColor3 = WHITE
u473.ScrollBarImageTransparency = 0.6
u473.ScrollingDirection = Enum.ScrollingDirection.Y
u473.AutomaticCanvasSize = Enum.AutomaticSize.Y
u473.CanvasSize = UDim2.new()
u473.Selectable = false
u473.Visible = false
u473.Parent = u485.side
local u165 = StationMenu.label(u473, "", Enum.FontWeight.Medium, 14, WHITE)
u165.Size = UDim2.new(1, -8, 0, 0)
u165.AutomaticSize = Enum.AutomaticSize.Y
u165.TextWrapped = true
u165.TextYAlignment = Enum.TextYAlignment.Top
u165.RichText = true
local u499 = nil

local function showHow(a1, a2)
    -- Line: 152
    -- upvalues: u496 (val), u499 (ref), u473 (val), u485 (val), GREY (val), u165 (val)
    -- types: a1: string?, a2: string?
    local v1 = a1 and u496[a1]
    u499 = if not v1 then nil else a2
    u473.Visible = v1 ~= nil
    u485.top.Visible = v1 == nil

    if v1 then
        local v2 = GREY:ToHex()
        local v3 = {(("<b>%*</b>"):format(v1.title))}

        for i, j in v1.steps do
            table.insert(v3, (("<font color=\"#%*\">%*</font>  %*"):format(v2, i, j)))
        end

        u165.Text = table.concat(v3, "\n")
        u473.CanvasPosition = Vector2.zero
    end
end

local u446 = {}
local u447 = {}
local u436 = nil
local u500 = {}
local u501 = {}
local u502 = {}
local v7 = nil
local v8 = nil

for k, n in Items.ORDER, v7, v8 do
    v2 = Items.def[n]
    addTile = u485.addTile
    v4 = if not v2.makes then nil else "x" .. v2.makes
    v3 = {
        ui = addTile(
            n,
            v4,
            function(a1) -- Line: 179; upvalues: Shared (val), n (val), u436 (ref), u88 (ref); types: a1: boolean
                if a1 then
                    require(Shared:WaitForChild("AnalyticsClient")).pick("crafting", n)

                    u436 = n
                    u88()

                    return
                end

                if u436 == n then
                    return
                end

                u436 = n
                u88()
            end
        ),
        def = v2,
        order = k,
        rank = k,
    }
    u446[k] = v3
    u447[n] = v3
end

local function canMake(a1) -- Line: 193; upvalues: u475 (val)
    for i, j in a1.cost do
        if (u475[j[1]] or 0) < j[2] then
            return false
        end
    end

    return true
end

local function smithLevel() -- Line: 203; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v1 = workspace:FindFirstChild("Buildings")

    if HumanoidRootPart and v1 then
        local Attribute
        local v2 = 1

        for i, j in v1:GetChildren() do
            if j:GetAttribute("Plan") == "Blacksmith" and (j:GetAttribute("Nation") or 0) ~= 0 then
                Attribute = j:GetAttribute("CF")

                if typeof(Attribute) == "CFrame"
                    and (Attribute.Position - HumanoidRootPart.Position).Magnitude < 30 then
                    v2 = math.max(v2, (j:GetAttribute("Level")) or 1)
                end
            end
        end

        return v2
    end

    return 1
end

local function resourceColor(a1) -- Line: 222; upvalues: PlanetNodes (val), u477 (val); types: a1: string
    local v1 = PlanetNodes.Items[a1]
    local color = u477[a1]

    if color then
        return color
    end

    if v1 then
        color = v1.color

        if color then
            return color
        end
    end

    if a1 ~= "Stick" and a1 ~= "Log" then
        return (Color3.fromRGB(130, 130, 136))
    end

    return (Color3.fromRGB(120, 88, 60))
end

local function showPicked()
    -- Line: 227
    -- upvalues: u436 (ref), u447 (val), u485 (val), u495 (val), u493 (val), ReplicatedStorage (val), Items (val)
    -- upvalues: u500 (val), u499 (ref), u473 (val), u501 (val), u475 (val), resourceColor (val), u498 (val), u496 (val)
    -- upvalues: button (val), u502 (val)
    local hit, key, v1, v2, v3
    local v4 = u436 and u447[u436]
    u485.side.Visible = v4 ~= nil

    if not v4 then
        return
    end

    local def = v4.def
    local v5 = nil
    local v6 = nil

    for i, j in u495, v5, v6 do
        v3 = if i ~= def.key then nil else u493
        j.Parent = v3
    end

    if not u495[key] then
        u495[key] = (Instance.new("Model"))

        local function u31(a1) -- Line: 240; upvalues: u495 (upval), key (val), u436 (upval), u493 (upval)
            u495[key]:Destroy()

            u495[key] = a1
            a1.Parent = if u436 ~= key then nil else u493
        end

        task.spawn(function() -- Line: 42; upvalues: ReplicatedStorage (upval), key (val), Items (upval), u31 (val)
            (ReplicatedStorage:WaitForChild("ItemModels", (1 / 0))):WaitForChild(key, (1 / 0))

            local v1 = Items.iconModel(key)

            if v1 then
                u31(v1)
            end
        end)
    end

    local v7 = u500[key] == true

    if u499 and u499 ~= key then
        u499 = nil
        u473.Visible = false
        u485.top.Visible = true
    end

    u485.setPicked(v4.ui, if not def.makes then def.name else def.name .. "  x" .. def.makes, if not v7 then def.desc else "Needs: " .. (table.concat(u501[key], ", ")) .. "\n\n" .. def.desc)

    v5 = {}

    if def.melee then
        table.insert(
            v5,
            {"DMG", (tostring(def.melee))}
        )
    end

    if def.armour then
        table.insert(
            v5,
            {"ARMOUR", (math.floor(def.armour * 100 + 0.5)) .. "%"}
        )
    end

    if def.yield then
        table.insert(
            v5,
            {"TIER", (tostring(def.power or 1))}
        )
    end

    u485.setStats(v5)
    u485.setCost(def.cost, u475, resourceColor)

    v5 = nil
    local v8 = nil
    local v9 = nil

    for k, n in u498, v8, v9 do
        v1 = def.cost[k]
        v2 = false

        if v1 ~= nil then
            v2 = u496[v1[1]] ~= nil
        end

        n.Visible = v2
        u485.chips[k].hit.Selectable = not n.Visible

        if n.Visible then
            v5 = n
            hit = if not (k > 1) then v4.ui.button else u485.chips[k - 1].hit
            n.NextSelectionLeft = hit
            n.NextSelectionDown = button
        end
    end

    button.NextSelectionUp = v5

    if not v7 then
        for m, i5 in def.cost do
            if (u475[i5[1]] or 0) < i5[2] then
                if true then
                    u485.setButton("no", "Missing materials")
                else
                    u485.setButton("go", "Craft")
                end

                button.Active = not v7

                return
            end
        end

        if false then
            u485.setButton("no", "Missing materials")
        else
            u485.setButton("go", "Craft")
        end
    else
        u485.setButton("no", u502[key])
    end

    button.Active = not v7
end

function u88(a1)
    -- Line: 287
    -- upvalues: u481 (ref), smithLevel (val), Stage (val), LocalPlayer (val), u485 (val), u483 (val), u446 (val)
    -- upvalues: u479 (ref), Jobs (val), u501 (val), u502 (val), u475 (val), u500 (val), u436 (ref), u447 (val)
    -- upvalues: u88 (ref), showPicked (val)
    -- types: a1: boolean?
    local Tools, def, key, key_2, name, need, stage, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = if u481 ~= "Smith" then 1 else smithLevel()
    local v10 = {Tools = Stage.station(LocalPlayer, "Tools")}
    local v11 = u481
    local v12 = v10[u481] or Stage.station(LocalPlayer, u481)
    v10[v11] = v12

    u485.setTitle(u483[u481] or "Crafting Table")

    v11 = {}
    v12 = {}
    local key_3 = nil
    local v13 = false
    local v14 = nil
    local v15 = nil

    for i, j in u446, v14, v15 do
        def = j.def
        v2 = def.at or "Tools"
        v3 = true

        if v2 ~= u481 then
            v3 = u481 == "Tools"
        end

        if v3 then
            v12[def.tab] = (v12[def.tab] or 0) + 1
            v12.All = (v12.All or 0) + 1
        end

        v4 = v3

        if v4 then
            v4 = true

            if u479 ~= "All" then
                v4 = def.tab == u479
            end
        end

        local u150 = {}
        local u267 = nil

        function need(a1, a2) -- Line: 308; upvalues: u150 (val), u267 (ref); types: a1: string, a2: string
            table.insert(u150, a1)

            u267 = u267 or a2
        end

        if def.job and not Jobs.has(LocalPlayer, def.job) then
            name = Jobs.def[def.job].name
            v7 = name .. " job"
            v8 = name .. " only"

            table.insert(u150, v7)

            u267 = u267 or v8
        end

        if v2 ~= u481 then
            v6 = if not (1 < (def.smith or 1)) then
                u483[v2] or v2
            else
                "Lv " .. def.smith .. " " .. (u483[v2] or v2)
            v7 = "Made at: " .. (u483[v2] or v2)

            table.insert(u150, v6)

            u267 = u267 or v7
        elseif v9 < (def.smith or 1) then
            v6 = "Lv " .. def.smith .. " Blacksmith"
            v7 = "Lv " .. def.smith .. " Blacksmith"

            table.insert(u150, v6)

            u267 = u267 or v7
        end

        v6 = def.stage or 1
        Tools = v10[v2] or v10.Tools

        if Tools < v6 then
            stage = def.stage
            v6 = "Lv " .. stage .. (if v2 ~= "Tools" then " town hall" else " Crafting Table")

            table.insert(u150, v6)

            u267 = u267 or v6
        end

        v5 = u267 ~= nil
        key = def.key
        key_2 = def.key
        u501[key] = u150
        u502[key_2] = u267 or ""
        v2 = v3

        if v2 then
            v2 = not v5

            if v2 then
                v7 = nil
                v8 = nil

                for k, n in def.cost, v7, v8 do
                    if (u475[n[1]] or 0) < n[2] then
                        if v1 then
                            j.ui.hover = false
                        end

                        if v1 or u500[def.key] ~= v5 then
                            v8 = if not v5 then 1000 else 2000
                            j.rank = j.order + v8
                        end

                        u500[def.key] = v5
                        v7 = if not v5 then if not v2 then "short" else "ready" else "locked"
                        j.ui.state = v7
                        j.ui.ticked = v2
                        j.ui.button.Visible = v4

                        if v4 then
                            table.insert(v11, j)

                            v13 = v13 or u436 == def.key

                            if not key_3 or j.rank < u447[key_3].rank then
                                key_3 = def.key
                            end
                        end

                        break
                    end
                end

                v2 = true
            end
        end

        if v1 then
            j.ui.hover = false
        end

        if v1 or u500[def.key] ~= v5 then
            v8 = if not v5 then if not v2 then 1000 else 0 else 2000
            j.rank = j.order + v8
        end

        u500[def.key] = v5
        v7 = if not v5 then if not v2 then "short" else "ready" else "locked"
        j.ui.state = v7
        j.ui.ticked = v2
        j.ui.button.Visible = v4

        if v4 then
            table.insert(v11, j)

            v13 = v13 or u436 == def.key

            if not key_3 or j.rank < u447[key_3].rank then
                key_3 = def.key
            end
        end
    end

    if not v13 then
        u436 = key_3
    end

    table.sort(
        v11,
        function(a1, a2) -- Line: 350
            return a1.rank < a2.rank
        end
    )

    v14 = nil
    v15 = nil

    for m, i5 in u446, v14, v15 do
        u485.paint(i5.ui, u436 == i5.def.key)
    end

    u485.setTab(u479, v12)

    if (v12[u479] or 0) == 0 and u479 ~= "All" then
        u479 = "All"
        u88(true)

        return
    end

    v13 = {}

    for i6, i7 in v11 do
        v13[i6] = i7.ui
    end

    u485.setShown(v13, v1)
    showPicked()
end

function u89()
    -- Line: 370
    -- upvalues: u436 (ref), u500 (val), Gather (val), button (val), TweenService (val), u88 (ref)
    if u436 and not u500[u436] then
        Gather:FireServer("craft", u436)

        if button.BackgroundTransparency == 0 then
            button.BackgroundTransparency = 0.4
            local v1 = TweenService:Create(
                button,
                TweenInfo.new(0.2),
                {BackgroundTransparency = 0}
            )

            v1.Completed:Once(function() -- Line: 378; upvalues: u88 (upval)
                u88()
            end)

            v1:Play()
        end
    end
end

for m, i5 in u498 do
    i5.Activated:Connect(function() -- Line: 385; upvalues: showHow (val), u499 (ref), u485 (val), m (val), u436 (ref)
        showHow(if not u499 then u485.chips[m].key else nil, u436)
    end)
end

local u240 = false
local u241 = nil

local function padTab(a1)
    -- Line: 395
    -- upvalues: Items (val), u479 (ref), u485 (val), u436 (ref), u88 (ref), u447 (val)
    -- types: a1: number
    local v1
    local TABS = Items.TABS
    local v2 = table.find(TABS, u479) or 1
    local v3 = #TABS

    for i = 1, v3 do
        v2 = (v2 - 1 + a1) % #TABS + 1
        v1 = u485.tabButtons[TABS[v2]]

        if v1 and v1.text.Visible then
            u479 = TABS[v2]
            u436 = nil

            u88(true)

            if u436 then
                return u447[u436].ui.button
            end

            return v1.text
        end
    end

    return nil
end

function u90(a1)
    -- Line: 411
    -- upvalues: u240 (ref), u485 (val), u499 (ref), u473 (val), u436 (ref), u88 (ref), LocalPlayer (val), u241 (ref)
    -- upvalues: UIStyle (val), gui (val), card (val), u447 (val), padTab (val), TweenService (val)
    -- upvalues: ContextActionService (val), u90 (ref), GuiService (val)
    -- types: a1: boolean
    if a1 == u240 then
        return
    end

    u240 = a1

    if not a1 then
        UIStyle.panelOpen(false, "crafting")
        ContextActionService:UnbindAction("CraftingClose")

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(gui) then
            GuiService.SelectedObject = nil
        end

        gui.Enabled = false

        return
    end

    u485.fit()

    u499 = nil
    u473.Visible = false
    u485.top.Visible = true
    u436 = nil

    u88(true)

    local Character = LocalPlayer.Character
    u241 = UIStyle.GamepadUI.spot(Character and Character:FindFirstChild("HumanoidRootPart"))
    gui.Enabled = true

    UIStyle.panelOpen(
        true,
        "crafting",
        card,
        function() -- Line: 425; upvalues: u436 (upval), u447 (upval)
            if u436 and u447[u436] then
                return u447[u436].ui.button
            end

            return nil
        end,
        padTab
    )

    card.Position = UDim2.new(0.5, 0, 0.5, 14)
    TweenService:Create(
        card,
        TweenInfo.new(0.22, Enum.EasingStyle.Quint),
        {Position = UDim2.fromScale(0.5, 0.5)}
    ):Play()

    local Backspace = Enum.KeyCode.Backspace
    local ButtonB = Enum.KeyCode.ButtonB

    ContextActionService:BindAction(
        "CraftingClose",
        function(a1, a2) -- Line: 430; upvalues: u499 (upval), u473 (upval), u485 (upval), u90 (upval)
            if a2 == Enum.UserInputState.Begin then
                if not u499 then
                    u90(false)
                else
                    u499 = nil
                    u473.Visible = false
                    u485.top.Visible = true
                end
            end

            return Enum.ContextActionResult.Sink
        end,
        false,
        Backspace,
        ButtonB
    )
end

local __G = _G

function __G.OpenCrafting(a1)
    -- Line: 451
    -- upvalues: u240 (ref), u481 (ref), u436 (ref), u88 (ref), UIStyle (val), u90 (ref)
    -- types: a1: string?
    local v1 = a1 or "Tools"

    if u240 and v1 ~= u481 then
        u481 = v1
        u436 = nil

        u88(true)

        return
    end

    if u240 and UIStyle.GamepadUI.isPad() then
        return
    end

    u481 = v1
    u90(not u240)
end

local function refit() -- Line: 467; upvalues: u240 (ref), u485 (val), u88 (ref)
    if u240 then
        u485.fit()
        u88()
    end
end

UIStyle.GamepadUI.onChange(refit)

local CurrentCamera = workspace.CurrentCamera

if CurrentCamera then
    (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(refit)
end

if RunService:IsStudio() then
    local BindableFunction = Instance.new("BindableFunction")
    BindableFunction.Name = "Test"

    function BindableFunction.OnInvoke(a1, a2)
        -- Line: 484
        -- upvalues: u481 (ref), u90 (ref), u479 (ref), u88 (ref), u436 (ref), padTab (val), u89 (ref), u446 (val)
        -- upvalues: u240 (ref)
        -- types: a1: string
        if a1 == "open" then
            u481 = a2 or "Tools"
            u90(true)
        elseif a1 == "close" then
            u90(false)
        elseif a1 == "tab" then
            u479 = a2
            u88(true)
        elseif a1 == "pick" then
            u436 = a2
            u88()
        elseif a1 == "padtab" then
            padTab(a2)
        elseif a1 == "craft" then
            u89()
        end

        local v1 = 0
        local v2 = 0
        local v3 = 0
        local v4 = nil
        local v5 = nil

        for i, j in u446, v4, v5 do
            v3 = v3 + (if not j.ui.button.Visible then 0 else 1)

            if j.ui.icon then
                v2 = v2 + 1
                v1 = v1
                    + (if not j.ui.icon.Visible then
                        0
                    else
                        if not j.ui.button.Visible then 0 else 1)
            end
        end

        return {
            open = u240,
            station = u481,
            tab = u479,
            picked = u436,
            shown = v3,
            live = v1,
            made = v2,
        }
    end

    BindableFunction.Parent = gui
end

task.spawn(function() -- Line: 515; upvalues: u240 (ref), LocalPlayer (val), UIStyle (val), u241 (ref), u90 (ref)
    local Character, HumanoidRootPart

    while true do
        task.wait(0.25)

        if u240 then
            Character = LocalPlayer.Character
            HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if not HumanoidRootPart or UIStyle.GamepadUI.left(u241, HumanoidRootPart, 12) then
                u90(false)
            end
        end
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("Nation")):Connect(function()
    -- Line: 529
    -- upvalues: u447 (val), u485 (val), u495 (val)
    local SteelBlade = u447.SteelBlade

    if SteelBlade and SteelBlade.ui.icon then
        SteelBlade.ui.icon:Destroy()

        SteelBlade.ui.icon = nil
        u485.drawIcons(true)
    end

    if u495.SteelBlade then
        u495.SteelBlade:Destroy()

        u495.SteelBlade = nil
    end
end)

for i6, i7 in {"Job", "AnyJob"} do
    (LocalPlayer:GetAttributeChangedSignal(i7)):Connect(function() -- Line: 545; upvalues: u240 (ref), u88 (ref)
        if u240 then
            u88()
        end
    end)
end

for i8, i9 in ReplicatedStorage:WaitForChild("Nations"):GetChildren() do
    (i9:GetAttributeChangedSignal("HallLevel")):Connect(function() -- Line: 554; upvalues: u240 (ref), u88 (ref)
        if u240 then
            u88()
        end
    end)
end

Gather.OnClientEvent:Connect(function(a1, a2)
    -- Line: 561
    -- upvalues: u475 (val), u477 (val), u240 (ref), u88 (ref), u447 (val), TweenService (val), u436 (ref), u485 (val)
    -- types: a1: string
    if a1 == "inv" then
        table.clear(u475)

        for i, j in a2 do
            u475[j.key] = j.n - (j.gift or 0)

            if typeof(j.color) == "Color3" then
                u477[j.key] = j.color
            end
        end

        if not u240 then
            return
        end

        u88()

        return
    end

    if a1 == "crafted" then
        local v1 = u447[a2]

        if v1 then
            v1.ui.pop.Scale = 1.15
            TweenService:Create(
                v1.ui.pop,
                TweenInfo.new(0.35, Enum.EasingStyle.Back),
                {Scale = 1}
            ):Play()

            if u436 == a2 then
                u485.picturePop.Scale = 1.08
                TweenService:Create(
                    u485.picturePop,
                    TweenInfo.new(0.35, Enum.EasingStyle.Back),
                    {Scale = 1}
                ):Play()
            end
        end
    end
end)