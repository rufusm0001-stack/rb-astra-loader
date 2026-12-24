-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.BuildingWork
-- Decompile time: 83.07 ms

local v1
local CollectionService = game:GetService("CollectionService")

game:GetService("ContextActionService")

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Planet = require(Shared:WaitForChild("Planet"))

require(Shared:WaitForChild("PlanetShape"))

local PlanetNodes = require(Shared:WaitForChild("PlanetNodes"))
local Items = require(Shared:WaitForChild("Items"))
local BuildPlans = require(Shared:WaitForChild("BuildPlans"))
local Sfx = require(Shared:WaitForChild("Sfx"))
local Jobs = require(Shared:WaitForChild("Jobs"))
local Keybinds = require(Shared:WaitForChild("Keybinds"))
local SafeModel = require(Shared:WaitForChild("SafeModel"))
local Names = require(Shared:WaitForChild("Names"))
local BuildFX = require(Shared:WaitForChild("BuildFX"))
local LocalPlayer = Players.LocalPlayer
local Work = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Work")
local Buildings = workspace:WaitForChild("Buildings")

local function v2(a1) -- Line: 60; types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(a1)
    end
end

local function v3() -- Line: 67; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function modelOf(a1) -- Line: 72; upvalues: Buildings (val); types: a1: userdata
    local v1 = a1:FindFirstAncestorWhichIsA("Model")

    while v1 do
        if v1.Parent == Buildings then
            break
        end

        v1 = v1:FindFirstAncestorWhichIsA("Model")
    end

    return v1
end

local u117 = {}

function u117.bag(a1, a2) -- Line: 82; upvalues: PlanetNodes (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a2 == nil then
            v1 = false

            if PlanetNodes.Items[a1] ~= nil then
                v1 = not PlanetNodes.Items[a1].carry
            end
        end
    end

    return v1
end

function u117.carry(a1, a2) -- Line: 85
    local v1 = true

    if a2 ~= "Log" then
        v1 = a2 == "BigStone"
    end

    return v1
end

function u117.wagon(a1, a2) -- Line: 88
    local v1

    if a2 ~= nil then
        v1 = true

        if a2 ~= "Log" then
            v1 = a2 == "BigStone"
        end

        return v1
    end

    v1 = true

    if a1 ~= "IronOre" then
        v1 = true

        if a1 ~= "CopperOre" then
            v1 = a1 == "SteelOre"
        end
    end

    return v1
end

function u117.log(a1, a2) -- Line: 94
    return a2 == "Log"
end

function u117.dry(a1, a2) -- Line: 97; upvalues: PlanetNodes (val)
    local v1 = false

    if a2 == nil then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if PlanetNodes.Items[a1] ~= nil then
                v1 = PlanetNodes.Items[a1].dries == true
            end
        end
    end

    return v1
end

function u117.bucket(a1, a2) -- Line: 100
    local v1 = false

    if a2 == nil then
        v1 = a1 == "WoodenBucket"
    end

    return v1
end

function u117.ore(a1, a2) -- Line: 103
    local v1 = false

    if a2 == nil then
        v1 = true

        if a1 ~= "IronOre" then
            v1 = true

            if a1 ~= "CopperOre" then
                v1 = a1 == "SteelOre"
            end
        end
    end

    return v1
end

function u117.hot(a1, a2) -- Line: 106
    local v1 = false

    if a2 == nil then
        v1 = true

        if a1 ~= "HotIronOre" then
            v1 = true

            if a1 ~= "HotCopperOre" then
                v1 = a1 == "HotSteel"
            end
        end
    end

    return v1
end

function u117.key(a1, a2) -- Line: 109
    local v1 = false

    if a2 == nil then
        v1 = false

        if a1 ~= nil then
            v1 = string.match(a1, "^PrisonKey%d*$") ~= nil
        end
    end

    return v1
end

function u117.cook(a1, a2) -- Line: 112; upvalues: PlanetNodes (val)
    local v1 = false

    if a2 == nil then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if PlanetNodes.Items[a1] ~= nil then
                v1 = PlanetNodes.Items[a1].cooks ~= nil
            end
        end
    end

    return v1
end

local function syncPrompt(a1)
    -- Line: 117
    -- upvalues: LocalPlayer (val), u117 (val), modelOf (val), PlanetNodes (val), Jobs (val)
    -- types: a1: userdata
    if not a1:IsA("ProximityPrompt") then
        return
    end

    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("Held")
    local Attribute_2 = Character and Character:GetAttribute("CarryTop")
    local v1 = true
    local Attribute_3 = a1:GetAttribute("Nation")

    if Attribute_3 ~= nil and Attribute_3 ~= LocalPlayer:GetAttribute("Nation") then
        v1 = false
    end

    local Attribute_4 = a1:GetAttribute("Accept")

    if v1 and Attribute_4 and u117[Attribute_4] then
        v1 = u117[Attribute_4](Attribute, Attribute_2)
    end

    if Attribute_4 == "hot" and not v1 then
        if Attribute_3 == nil or Attribute_3 == LocalPlayer:GetAttribute("Nation") then
            local v2 = modelOf(a1)
            local v3 = false

            if v2 ~= nil then
                v3 = (v2:GetAttribute("AnvilBy")) == LocalPlayer.UserId
            end

            v1 = v3
        end
    end

    local Attribute_6 = a1:GetAttribute("Need")
    local v4 = modelOf(a1)

    if v1 and Attribute_6 and v4 then
        v1 = 0 < (v4:GetAttribute(Attribute_6) or 0)
    end

    if a1.Name == "Tend" then
        local v5 = if not Attribute then nil else PlanetNodes.Items[Attribute]
        a1.ActionText = if not v4 then
            if Attribute ~= "WoodenBucket" then
                if not v5 then "Plant & Water" else if not v5.seed then "Plant & Water" else "Plant"
            else
                "Water"
        else
            if not (0 < (v4:GetAttribute("Ripe") or 0)) then
                if Attribute ~= "WoodenBucket" then
                    if not v5 then "Plant & Water" else if not v5.seed then "Plant & Water" else "Plant"
                else
                    "Water"
            else
                if Attribute ~= "WoodenBucket" then
                    "Harvest"
                else
                    if not Jobs.has(LocalPlayer, "Farmer") then
                        if Attribute ~= "WoodenBucket" then
                            if not v5 then
                                "Plant & Water"
                            else
                                if not v5.seed then "Plant & Water" else "Plant"
                        else
                            "Water"
                    else
                        "Harvest"
    end

    local v6 = string.match(a1.Name, "^Sit(%d)$")
        or string.match(a1.Name, "^Cut(%d)$")

    if v6 and v4 and string.match(v4.Name, "^BarberShop%d") then
        local Attribute_7 = v4:GetAttribute("Sat" .. v6)
        v1 = if string.sub(a1.Name, 1, 3) ~= "Sit" then
            v1 and Attribute_7 ~= LocalPlayer.UserId
        else
            v1 and Attribute_7 == nil
    end

    if a1.Name == "Pull" and v4 and v4:GetAttribute("Puller") ~= nil then
        v1 = false
    end

    a1.Enabled = v1
end

local function syncAll() -- Line: 167; upvalues: CollectionService (val), syncPrompt (val)
    for i, j in CollectionService:GetTagged("WorkPrompt") do
        syncPrompt(j)
    end
end

local u133 = setmetatable(
    {},
    {__mode = "k"}
)

local function v4(a1) -- Line: 173; upvalues: syncPrompt (val), modelOf (val), u133 (val); types: a1: userdata
    syncPrompt(a1)

    local u6 = modelOf(a1)

    if u6 and not u133[u6] then
        u133[u6] = true
        u6.AttributeChanged:Connect(function(a1) -- Line: 178; upvalues: u6 (val), syncPrompt (upval)
            if a1 == "Cargo" then
                for i, j in u6:GetDescendants() do
                    if j:HasTag("WorkPrompt") then
                        syncPrompt(j)
                    end
                end
            elseif a1 == "Dried" then
                for k, n in u6:GetDescendants() do
                    if n:HasTag("WorkPrompt") then
                        syncPrompt(n)
                    end
                end
            elseif a1 == "Puller" then
                for m, i5 in u6:GetDescendants() do
                    if i5:HasTag("WorkPrompt") then
                        syncPrompt(i5)
                    end
                end
            elseif a1 == "Ripe" then
                for i6, i7 in u6:GetDescendants() do
                    if i7:HasTag("WorkPrompt") then
                        syncPrompt(i7)
                    end
                end
            elseif a1 == "AnvilBy" then
                for i8, i9 in u6:GetDescendants() do
                    if i9:HasTag("WorkPrompt") then
                        syncPrompt(i9)
                    end
                end
            elseif string.sub(a1, 1, 3) == "Sat" then
                for i10, i11 in u6:GetDescendants() do
                    if i11:HasTag("WorkPrompt") then
                        syncPrompt(i11)
                    end
                end
            end
        end)
    end
end

;(CollectionService:GetInstanceAddedSignal("WorkPrompt")):Connect(v4)

for i, j in CollectionService:GetTagged("WorkPrompt") do
    v4(j)
end

LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 193
    -- upvalues: syncAll (val), CollectionService (val), syncPrompt (val)
    -- types: a1: userdata
    (a1:GetAttributeChangedSignal("Held")):Connect(syncAll)
    ;(a1:GetAttributeChangedSignal("CarryTop")):Connect(syncAll)

    for i, j in CollectionService:GetTagged("WorkPrompt") do
        syncPrompt(j)
    end
end)

if LocalPlayer.Character then
    local v5 = LocalPlayer.Character
    ;(v5:GetAttributeChangedSignal("Held")):Connect(syncAll)
    ;(v5:GetAttributeChangedSignal("CarryTop")):Connect(syncAll)

    for k, n in CollectionService:GetTagged("WorkPrompt") do
        syncPrompt(n)
    end
end

;(LocalPlayer:GetAttributeChangedSignal("Nation")):Connect(syncAll)
;(workspace:GetAttributeChangedSignal("NationMoves")):Connect(syncAll)

local u222 = {
    StorageBox = true,
    LargeStorageBox = true,
    WoodenGate = true,
    FenceGate = true,
    Banner = true,
    WoodenWagon = true,
    Loom = true,
    Well = true,
    Campfire = true,
    TanningRack = true,
    HunterLodge = true,
    Forge = true,
    Blacksmith = true,
    StoneGate = true,
    StoneHouse = true,
    Stronghold = true,
    TailorShop = true,
    BarberShop = true,
    Prison = true,
    Safe = true,
    CoreDrill = false,
}
local u223 = {CoreDrill = 400}
local u224 = {}

local function addPart(a1, a2) -- Line: 258; types: a1: table, a2: userdata
    if not a2:IsA("BasePart") then
        return
    end

    a1.off[a2] = (a1.base:ToObjectSpace(a2.CFrame))
    a1.size[a2] = a2.Size
    local Attribute = a2:GetAttribute("Hinge")

    if typeof(Attribute) == "Vector3" then
        a1.hinge[a2] = {
            h = Attribute,
            sw = a2:GetAttribute("Swing") or 1,
            ax = a2:GetAttribute("Axis") or "Y",
        }
    end

    local Attribute_2 = a2:GetAttribute("Axle")

    if typeof(Attribute_2) == "Vector3" then
        a1.axle[a2] = Attribute_2
    end

    local named = a1.named
    local Name = a2.Name
    local v1 = a1.named[a2.Name] or {}
    named[Name] = v1

    table.insert(a1.named[a2.Name], a2)
end

local function track(a1)
    -- Line: 276
    -- upvalues: u224 (val), u222 (val), addPart (val), Sfx (val)
    -- types: a1: userdata
    if a1:IsA("Model") and not u224[a1] and not a1:GetAttribute("Blueprint") then
        local Attribute = a1:GetAttribute("Plan")
        local Attribute_2 = a1:GetAttribute("CF")

        if Attribute and u222[Attribute] and typeof(Attribute_2) == "CFrame" then
            local u24 = {
                a = 0,
                shown = 0,
                spin = 0,
                next = 0,
                working = false,
                model = a1,
                plan = Attribute,
                base = Attribute_2,
            }
            u24.off = {}
            u24.hinge = {}
            u24.axle = {}
            u24.size = {}
            u24.named = {}
            u24.seed = math.random() * 100
            u224[a1] = u24

            for i, j in a1:GetChildren() do
                addPart(u24, j)
            end

            if Attribute == "WoodenWagon" then
                local v1 = a1:FindFirstChild("Main")

                if v1 then
                    u24.sound = Sfx.loop(Sfx.WagonRoll, v1, 60)
                end
            end

            if Attribute ~= "WoodenWagon" then
                (a1:GetAttributeChangedSignal("CF")):Connect(function() -- Line: 300; upvalues: a1 (val), u24 (val)
                    local Attribute = a1:GetAttribute("CF")

                    if typeof(Attribute) == "CFrame" then
                        u24.base = Attribute
                    end
                end)
            end

            a1.ChildAdded:Connect(function(a1_2) -- Line: 307; upvalues: a1 (val), u24 (val), addPart (upval)
                local Attribute = a1:GetAttribute("CF")

                if a1_2:IsA("BasePart") and typeof(Attribute) == "CFrame" then
                    local base = u24.base
                    u24.base = Attribute

                    addPart(u24, a1_2)

                    u24.base = base

                    if u24.plan == "WoodenWagon" then
                        u24.shown = -1
                    end
                end
            end)

            a1.ChildRemoved:Connect(function(a1) -- Line: 320; upvalues: u24 (val)
                if a1:IsA("BasePart") then
                    u24.off[a1] = nil
                    u24.hinge[a1] = nil
                    u24.axle[a1] = nil
                    u24.size[a1] = nil
                    local v1 = u24.named[a1.Name]
                    local v2 = v1 and table.find(v1, a1)

                    if v1 and v2 then
                        table.remove(v1, v2)
                    end
                end
            end)
        end
    end
end

for m, i5 in Buildings:GetChildren() do
    task.defer(track, i5)
end

Buildings.ChildAdded:Connect(function(a1) -- Line: 338; upvalues: track (val)
    task.defer(track, a1)
end)

local u252 = {"hide", "roll", "handle", "blade"}
local u257 = nil
local u258 = nil

local function untrack(a1)
    -- Line: 345
    -- upvalues: u224 (val), u257 (ref), u252 (val), u258 (ref)
    -- types: a1: userdata
    local v1 = u224[a1]
    u224[a1] = nil

    if not v1 then
        return
    end

    if v1.well then
        u257(v1)
    end

    local tan = v1.tan

    if tan then
        local v2 = nil
        local v3 = nil

        for i, j in tan, v2, v3 do
            for k, n in u252 do
                j[n]:Destroy()
            end
        end
    end

    v1.tan = nil

    if v1.drill then
        u258(v1.drill)

        v1.drill = nil
    end
end

Buildings.ChildRemoved:Connect(function(a1) -- Line: 368; upvalues: untrack (val)
    untrack(a1)
end)

local u266 = {
    X = Vector3.new(1, 0, 0),
    Y = Vector3.new(0, 1, 0),
    Z = Vector3.new(0, 0, 1),
}
local u267 = {}
local u268 = {}

local function v6(a1, a2) -- Line: 375; upvalues: u267 (val), u268 (val); types: a1: userdata, a2: userdata
    table.insert(u267, a1)
    table.insert(u268, a2)
end

local function swingAll(a1, a2)
    -- Line: 379
    -- upvalues: u267 (val), u268 (val), u266 (val)
    -- types: a1: table, a2: number
    local v1, v2

    for i, j in a1.hinge do
        v1 = a1.off[i]

        if v1 then
            v2 = if j.ax == "Lift" then
                a1.base * CFrame.new(0, j.sw * a2, 0) * v1
            else
                if j.ax ~= "Roll" then
                    a1.base * CFrame.new(j.h)
                        * CFrame.fromAxisAngle(u266[j.ax], j.sw * a2)
                        * CFrame.new(-j.h)
                        * v1
                else
                    a1.base
                        * CFrame.new(0, math.min(j.sw * a2, j.h.Y), 0)
                        * v1
            table.insert(u267, i)
            table.insert(u268, v2)
        end
    end
end

local function ease(a1, a2, a3, a4) -- Line: 393; types: a1: number, a2: number, a3: number, a4: number
    local v1 = a2 - a1

    if (math.abs(v1)) < 0.002 then
        return a2
    end

    return a1 + v1 * (1 - math.exp(-a3 * a4))
end

local function smooth(a1) -- Line: 400; types: a1: number
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local u273 = nil
local u274 = nil
local u275 = 0

local function driveWagon(a1, a2)
    -- Line: 411
    -- upvalues: LocalPlayer (val), Planet (val), BuildPlans (val)
    -- types: a1: table, a2: number
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")

    if not v1 then
        return nil
    end

    local v2 = Planet.nearest(v1.Position)
    local Unit = (v1.Position - v2.center).Unit
    local LookVector = v1.CFrame.LookVector
    local v3 = LookVector - Unit * LookVector:Dot(Unit)
    local Unit_2 = if not (0.001 < v3.Magnitude) then a1.base.LookVector else v3.Unit
    local v4 = v1.Position - Unit_2 * 1.4
    local Position = a1.base.Position
    v1 = v4 - Position
    local Unit_3 = (Position - v2.center).Unit
    v3 = v1 - Unit_3 * v1:Dot(Unit_3)
    local Unit_4 = if not (0.1 < v3.Magnitude) then a1.base.LookVector else v3.Unit
    local v5 = v4 - Unit_4 * 10.6
    local Unit_5 = (v5 - v2.center).Unit
    v5 = a1.base:Lerp(BuildPlans.wagonRest(v2, v5, (Unit_4 - Unit_5 * Unit_4:Dot(Unit_5)).Unit), 1 - (math.exp(a2 * -14)))

    if BuildPlans.wagonBlocked(v5, a1.model)
        and not BuildPlans.wagonBlocked(a1.base, a1.model) then
        v3 = v5.Rotation + a1.base.Position

        if BuildPlans.wagonBlocked(v3, a1.model) then
            return a1.base
        end

        return v3
    end

    return v5
end

local MobileButtons = require(Shared:WaitForChild("MobileButtons"))

local function startPulling(a1)
    -- Line: 448
    -- upvalues: u273 (ref), u224 (val), u274 (ref), Shared (val), Keybinds (val), Work (val), MobileButtons (val)
    -- types: a1: number
    u273 = nil

    for i in u224 do
        if i:GetAttribute("Id") == a1 then
            u273 = i
        end
    end

    if not u273 then
        return
    end

    u274 = a1
    local GamepadUI = require(Shared:WaitForChild("GamepadUI"))
    local bind = Keybinds.bind
    local v1 = Enum.ContextActionPriority.High.Value + 50

    bind(
        "WagonLetGo",
        {"pull", "remove"},
        function(a1, a2, a3)
            -- Line: 460
            -- upvalues: Keybinds (upval), GamepadUI (val), Work (upval), u273 (upval), u274 (upval)
            -- upvalues: MobileButtons (upval)
            if Keybinds.fromPad(a3) and GamepadUI.anyOpen() then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                Work:FireServer("letgo")

                u273 = nil
                u274 = nil

                Keybinds.unbind("WagonLetGo")
                MobileButtons.unregister("wagon_letgo")
            end

            return Enum.ContextActionResult.Sink
        end,
        v1,
        Enum.KeyCode.ButtonB,
        Enum.KeyCode.DPadLeft
    )

    MobileButtons.register(
        "wagon_letgo",
        {
            label = "STOP",
            kind = "tap",
            slot = 6,
            priority = 80,
            contexts = {"*"},
            onPress = function()
                -- Line: 472
                -- upvalues: Work (upval), u273 (upval), u274 (upval), Keybinds (upval), MobileButtons (upval)
                Work:FireServer("letgo")

                u273 = nil
                u274 = nil

                Keybinds.unbind("WagonLetGo")
                MobileButtons.unregister("wagon_letgo")
            end,
        }
    )

    local v2 = if MobileButtons.isTouch() then
        "Pulling the wagon - tap STOP to let go"
    else
        if not GamepadUI.isPad() then
            "Pulling the wagon - C or X to let go"
        else
            "Pulling the wagon - "
                .. (GamepadUI.name(Enum.KeyCode.ButtonB))
                    .. " or " .. (GamepadUI.name(Enum.KeyCode.DPadLeft)) .. " to let go"
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast(v2)
    end
end

local u292 = RaycastParams.new()
u292.FilterType = Enum.RaycastFilterType.Include
u292.RespectCanCollide = true

local function carryRider(a1, a2)
    -- Line: 491
    -- upvalues: LocalPlayer (val), u292 (val)
    -- types: a1: table, a2: userdata
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
    local Character_2 = LocalPlayer.Character

    if v1 and Character_2 and not (12 < (v1.Position - a1.base.Position).Magnitude) then
        if not Character_2:GetAttribute("Ragdoll")
            and Character_2:GetAttribute("InShip") == nil
            and Character_2:GetAttribute("SitAt") == nil then
            u292.FilterDescendantsInstances = {a1.model}

            if not workspace:Raycast(v1.Position, v1.CFrame.UpVector * -8, u292) then
                return
            end

            v1.CFrame = v1.CFrame.Rotation
                + a2:PointToWorldSpace((a1.base:PointToObjectSpace(v1.Position)))
        end
    end
end

local u297 = {}

local function flyIn(a1)
    -- Line: 566
    -- upvalues: PlanetNodes (val), BuildPlans (val), RunService (val)
    -- types: a1: table
    local model = a1.model
    local u6 = model:GetAttribute("PutFrom")
    local v1 = model:GetAttribute("PutKey")
    local v2 = model:GetAttribute("PutColor")
    local Attribute = model:GetAttribute("PutSlot")

    if typeof(u6) == "Vector3"
        and type(v1) == "string"
        and typeof(v2) == "Color3"
        and type(Attribute) == "number" then
        if 220 < (u6 - workspace.CurrentCamera.CFrame.Position).Magnitude then
            return
        end

        local v3 = PlanetNodes.Items[v1]
        local size = if not v3 then
            Vector3.new(0.6000000238418579, 0.6000000238418579, 0.6000000238418579)
        else
            v3.size
        local v4 = BuildPlans.CHEST_SCALE[a1.plan] or 1
        local Part = Instance.new("Part")
        Part.Size = size
            * (BuildPlans.CHEST_PIECE * v4 / math.max(size.X, size.Y, size.Z))
        Part.Shape = if not v3 then
            Enum.PartType.Block
        else
            if v3.shape ~= "ball" then Enum.PartType.Block else Enum.PartType.Ball
        Part.Color = v2
        Part.Material = if not v3 then Enum.Material.SmoothPlastic else v3.material
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.CFrame = CFrame.new(u6)
        Part.Parent = workspace
        local u114 = a1.base
            * BuildPlans.chestSlot(math.min(Attribute, BuildPlans.CHEST_SLOTS), v4)
        local UpVector = a1.base.UpVector
        local u119 = os.clock()
        local u120 = nil
        u120 = (RunService.RenderStepped:Connect(function()
            -- Line: 595
            -- upvalues: u119 (val), u6 (val), u114 (val), UpVector (val), Part (val), u120 (ref)
            local v1 = math.clamp((os.clock() - u119 - 0.12) / 0.5, 0, 1)
            local v2 = v1 * v1 * (3 - v1 * 2)
            Part.CFrame = (CFrame.new((u6:Lerp(u114.Position, v2)) + UpVector * (math.sin(3.141592653589793 * v2) * 2.2)))
                * u114.Rotation:Lerp(CFrame.Angles(0, 0, 0), 1 - v2)
                * CFrame.Angles(v2 * 6, 0, v2 * 3)

            if v1 >= 1 then
                u120:Disconnect()
                Part:Destroy()
            end
        end))
    end
end

local u304 = setmetatable(
    {},
    {__mode = "k"}
)

function u297.StorageBox(a1, a2, a3)
    -- Line: 608
    -- upvalues: u304 (val), flyIn (val), BuildPlans (val), Sfx (val), swingAll (val)
    if not u304[a1.model] then
        u304[a1.model] = true
        ;(a1.model:GetAttributeChangedSignal("Bump")):Connect(function()
            -- Line: 611
            -- upvalues: flyIn (upval), a1 (val)
            flyIn(a1)
        end)
    end

    local Attribute = a1.model:GetAttribute("Bump")
    local v1 = if a1.model:GetAttribute("Open") then
        1
    else
        if not Attribute then 0 else if not (a3 - Attribute < 0.95) then 0 else 1

    if v1 ~= a1.pass then
        local v2 = a1.base
            * Vector3.new(0, 2.4 * (BuildPlans.CHEST_SCALE[a1.plan] or 1), 0)

        if v1 == 1 then
            Sfx.at(Sfx.ChestOpen, v2)
        elseif a1.pass ~= nil then
            task.delay(0.12, Sfx.at, Sfx.ChestClose, v2)
        end

        a1.pass = v1
    end

    local a = a1.a
    local v3 = if not (a1.a < v1) then 10 else 9
    local v4 = v1 - a
    a1.a = if not ((math.abs(v4)) < 0.002) then
        a + v4 * (1 - math.exp(-v3 * a2))
    else
        v1

    if a1.a ~= a1.shown then
        a1.shown = a1.a
        v4 = math.clamp(a1.a, 0, 1)

        swingAll(a1, v4 * v4 * (3 - v4 * 2))
    end
end

u297.LargeStorageBox = u297.StorageBox

function u297.Safe(a1, a2, a3) -- Line: 640; upvalues: SafeModel (val), Sfx (val), u267 (val), u268 (val)
    local v1, v2, v3
    local v4 = if not a1.model:GetAttribute("Open") then 0 else 1

    if a1.pass == nil then
        a1.pass = v4
        a1.a = v4
        a1.shown = -1
    end

    if a1.a == v4 and a1.shown == a1.a then
        return
    end

    local PHASE = SafeModel.PHASE
    local a = a1.a
    local v5 = a2 / SafeModel.TIME
    local v6 = if not (a1.a < v4) then
        math.max(v4, a1.a - v5)
    else
        math.min(v4, a1.a + v5)
    a1.a = v6
    v5 = a1.base * SafeModel.HUB

    if a ~= 0 then
        if not (a < PHASE) then
            if PHASE < a and a1.a <= PHASE then
                Sfx.at(Sfx.CellShut, v5)
                task.delay(0.15, Sfx.at, Sfx.WellWinch, v5, 1, SafeModel.RATCHET)
            end
        elseif PHASE <= a1.a then
            Sfx.at(Sfx.CellOpen, v5)
        elseif PHASE < a and a1.a <= PHASE then
            Sfx.at(Sfx.CellShut, v5)
            task.delay(0.15, Sfx.at, Sfx.WellWinch, v5, 1, SafeModel.RATCHET)
        end
    elseif 0 < a1.a then
        Sfx.at(Sfx.WellWinch, v5, 1, SafeModel.RATCHET)
    elseif not (a < PHASE) then
        if PHASE < a and a1.a <= PHASE then
            Sfx.at(Sfx.CellShut, v5)
            task.delay(0.15, Sfx.at, Sfx.WellWinch, v5, 1, SafeModel.RATCHET)
        end
    elseif PHASE <= a1.a then
        Sfx.at(Sfx.CellOpen, v5)
    elseif PHASE < a and a1.a <= PHASE then
        Sfx.at(Sfx.CellShut, v5)
        task.delay(0.15, Sfx.at, Sfx.WellWinch, v5, 1, SafeModel.RATCHET)
    end

    a1.shown = a1.a
    v6 = math.clamp(a1.a / PHASE, 0, 1)
    v5 = v6 * v6 * (3 - v6 * 2)
    local v7 = math.clamp((a1.a - PHASE) / (1 - PHASE), 0, 1)
    v7 = v7 * v7 * v7 * (v7 * (v7 * 6 - 15) + 10)
    local v8 = CFrame.Angles(0, 0, SafeModel.WHEEL_TURN * v5)
    v4 = CFrame.new(-SafeModel.BOLT_SLIDE * v5, 0, 0)

    for i, j in a1.hinge do
        v5 = a1.off[i]

        if v5 then
            v1 = a1.base * CFrame.new(j.h)
                * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), j.sw * v7)
                * CFrame.new(-j.h)
            v2 = a1.axle[i]
            v3 = if v2 then
                v1 * CFrame.new(v2) * v8 * CFrame.new(-v2) * v5
            else
                if i.Name ~= "SafeBolt" then v1 * v5 else v1 * v4 * v5

            table.insert(u267, i)
            table.insert(u268, v3)
        end
    end
end

local u310 = {
    WoodenGate = 3.6,
    StoneGate = 4,
    FenceGate = 1.1,
    StoneHouse = 1,
    Stronghold = 3,
}
local u311 = {StoneGate = true, Stronghold = true}

local function v7(a1, a2, a3)
    -- Line: 690
    -- upvalues: Sfx (val), u311 (val), u310 (val), swingAll (val)
    -- types: a1: table, a2: number, a3: number
    local v1 = if not a1.model:GetAttribute("Open") then 0 else 1

    if v1 ~= a1.pass then
        if a1.pass ~= nil then
            Sfx.at(if not u311[a1.plan] then Sfx.GateOpen else Sfx.WellWinch, a1.base.Position + a1.base.UpVector * 8)
        else
            a1.a = v1
        end

        a1.pass = v1
    end

    if a1.a == v1 and a1.shown == a1.a then
        return
    end

    local a = a1.a
    local v2 = a2 / (u310[a1.plan] or 1.5)
    local v3 = if not (a1.a < v1) then
        math.max(v1, a1.a - v2)
    else
        math.min(v1, a1.a + v2)
    a1.a = v3

    if a1.a == 0 and a > 0 then
        Sfx.at(if not u311[a1.plan] then Sfx.BuildPiece else Sfx.CellShut, a1.base.Position + a1.base.UpVector * 4)
    end

    a1.shown = a1.a
    local a_4 = a1.a

    swingAll(a1, a_4 * a_4 * a_4 * (a_4 * (a_4 * 6 - 15) + 10))
end

function u297.Prison(a1, a2, a3) -- Line: 717; upvalues: Sfx (val), u267 (val), u268 (val)
    local model, named, v1, v2, v3, v4, v5, v6, v7, v8
    local cells = a1.cells

    if not cells then
        a1.cells = {}
    end

    local v9 = a1

    for i = 0, 3 do
        v6 = cells[i]
        model = v9.model
        v7 = if not model:GetAttribute(if i ~= 0 then "Open" .. i else "Open") then 0 else 1

        if not v6 then
            cells[i] = {shown = -1, a = v7, target = v7}
        end

        named = v9.named
        v8 = named[if i ~= 0 then "Cell" .. i else "Gate"]

        if v8 and v8[1] then
            if v7 ~= v6.target then
                v6.target = v7

                if i ~= 0 then
                    Sfx.at(if v7 ~= 1 then Sfx.CellShut else Sfx.CellOpen, v8[1].Position)
                else
                    Sfx.at(if v7 ~= 1 then Sfx.BuildPiece else Sfx.GateOpen, v8[1].Position)
                end
            end

            if v6.a ~= v7 then
                v2 = v1 / (if i ~= 0 then 0.9 else 1.6)
                v3 = if not (v6.a < v7) then
                    math.max(v7, v6.a - v2)
                else
                    math.min(v7, v6.a + v2)
                v6.a = v3
            end

            if v6.shown ~= v6.a then
                v6.shown = v6.a
                v7 = v6.a * v6.a * (3 - 2 * v6.a)

                for j, k in v8 do
                    v4 = v9.hinge[k]

                    if v4 then
                        v5 = v9.base * CFrame.new(v4.h)
                            * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v4.sw * v7)
                            * CFrame.new(-v4.h)
                            * v9.off[k]
                        table.insert(u267, k)
                        table.insert(u268, v5)
                    end
                end
            end
        end
    end
end

u297.WoodenGate = v7
u297.StoneHouse = v7
u297.Stronghold = v7
u297.FenceGate = v7
u297.StoneGate = v7

function u297.Banner(a1, a2, a3) -- Line: 765; upvalues: swingAll (val)
    if a3 < a1.next then
        return
    end

    a1.next = a3 + (if not (90 < (a1.dist or 0)) then 0.05 else 0.16666666666666666)
    swingAll(a1, math.noise(a3 * 0.5, a1.seed) * 1.4 + math.sin(a3 * 1.9 + a1.seed) * 0.35)
end

function u297.WoodenWagon(a1, a2, a3)
    -- Line: 507
    -- upvalues: u273 (ref), driveWagon (val), u275 (ref), u274 (ref), Work (val), carryRider (val), u267 (val)
    -- upvalues: u268 (val)
    -- types: a1: table, a2: number, a3: number
    local Attribute_2, sound, v1, v2, v3, v4, v5
    local model = a1.model

    if u273 == model then
        v3 = driveWagon(a1, a2)

        if not v3 then
            return
        end

        v2 = v3

        if 0.1 <= os.clock() - u275 and u274 then
            u275 = os.clock()
            Work:FireServer("wagonMove", u274, v3)
        end

        v1 = (v2.Position - a1.base.Position):Dot(v2.LookVector)
        a1.spin = a1.spin - v1 / 2.1
        sound = a1.sound

        if sound then
            v5 = math.abs(v1)
            v4 = a2 * 0.4 < v5

            if not v4 then
                if not v4 and sound.IsPlaying then
                    sound:Stop()
                end
            elseif not sound.IsPlaying then
                sound:Play()
            elseif not v4 and sound.IsPlaying then
                sound:Stop()
            end
        end

        a1.base = v2
        a1.shown = 0
        v3 = CFrame.Angles(a1.spin, 0, 0)

        for k, n in a1.off do
            v1 = a1.axle[k]
            table.insert(u267, k)
            table.insert(u268, if not v1 then v2 * n else v2 * CFrame.new(v1) * v3 * CFrame.new(-v1) * n)
        end

        return
    end

    local Attribute = model:GetAttribute("At")

    if typeof(if typeof(Attribute) ~= "CFrame" then model:GetAttribute("CF") else Attribute)
        ~= "CFrame" then
        return
    end

    if a1.shown ~= -1
        and (Attribute_2.Position - a1.base.Position).Magnitude < 0.01
        and 0.99999 < (Attribute_2.LookVector:Dot(a1.base.LookVector)) then
        if a1.sound and a1.sound.IsPlaying then
            a1.sound:Stop()
        end

        return
    end

    v2 = a1.base:Lerp(Attribute_2, 1 - (math.exp(a2 * -9)))
    carryRider(a1, v2)

    v1 = (v2.Position - a1.base.Position):Dot(v2.LookVector)
    a1.spin = a1.spin - v1 / 2.1
    sound = a1.sound

    if sound then
        v5 = math.abs(v1)
        v4 = a2 * 0.4 < v5

        if not v4 then
            if not v4 and sound.IsPlaying then
                sound:Stop()
            end
        elseif not sound.IsPlaying then
            sound:Play()
        elseif not v4 and sound.IsPlaying then
            sound:Stop()
        end
    end

    a1.base = v2
    a1.shown = 0
    v3 = CFrame.Angles(a1.spin, 0, 0)

    for i, j in a1.off do
        v1 = a1.axle[i]
        table.insert(u267, i)
        table.insert(u268, if not v1 then v2 * j else v2 * CFrame.new(v1) * v3 * CFrame.new(-v1) * j)
    end
end

function v7(a1, a2, a3) -- Line: 777; types: a1: table, a2: number, a3: number
    local Attribute = a1.model:GetAttribute("Work")

    if Attribute and 0 <= a2 - Attribute and a2 - Attribute < a3 then
        return a2 - Attribute
    end

    return nil
end

local function loom(a1, a2, a3, a4)
    -- Line: 792
    -- upvalues: Sfx (val), u267 (val), u268 (val)
    -- types: a1: table, a2: number, a3: string, a4: table
    local X, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local Attribute = a1.model:GetAttribute("Work" .. a3)

    if not (if not Attribute then
            nil
        else
            if not (0 <= a2 - Attribute) then
                nil
            else
                if not (a2 - Attribute < 2.6) then nil else a2 - Attribute)
        and not a4.working then
        return
    end

    a4.working = v6 ~= nil
    local v10 = if not v6 then 0 else math.min(math.floor(v6 / 1.3), 1)
    local v11 = if not v6 then 0 else (v6 - v10 * 2.6 / 2) / 1.3

    if not v6 then
        if not v6 then
            a4.pass = nil
        end
    elseif a4.pass ~= v10 + 1 then
        a4.pass = v10 + 1
        v7 = a1.named["Cloth" .. a3]

        Sfx.at(Sfx.LoomWeave, if not v7 then a1.base.Position + a1.base.UpVector * 3.6 else if not v7[1] then a1.base.Position + a1.base.UpVector * 3.6 else v7[1].Position)
    elseif not v6 then
        a4.pass = nil
    end

    if not v6 then
        v7 = 0
    else
        v9 = math.clamp(v11 / 0.15, 0, 1)
        v8 = v9 * v9 * (3 - v9 * 2)
        v2 = math.clamp((v11 - 0.85) / 0.15, 0, 1)
        v7 = v8 * (1 - v2 * v2 * (3 - v2 * 2))
    end

    if not v6 then
        v8 = 0
    else
        v9 = math.clamp((v11 - 0.12) / 0.55, 0, 1)
        v8 = v9 * v9 * (3 - v9 * 2)
    end

    if not v6 then
        v9 = 0
    else
        v2 = math.clamp(v11 / 0.15, 0, 1)
        v1 = v2 * v2 * (3 - v2 * 2)
        v3 = math.clamp((v11 - 0.68) / 0.1, 0, 1)
        v9 = v1 * (1 - v3 * v3 * (3 - v3 * 2))
    end

    v11 = if v10 ~= 0 then 1 else -1
    v1 = if v10 ~= 0 then (1 - v8) * -4.4 else v8 * -4.4

    if not v6 then
        v1 = 0
    end

    v2 = math.sin(3.141592653589793 * v8) * -0.12

    for i, j in a1.named["Shuttle" .. a3] or {} do
        v4 = a1.base * CFrame.new(v1, 0, v2) * a1.off[j]
        table.insert(u267, j)
        table.insert(u268, v4)
    end

    local v12 = a1.named["Warp" .. a3] or {}
    v3 = nil
    local v13 = nil

    for k, n in v12, v3, v13 do
        v4 = a1.base
            * CFrame.new(0, 0, (if k % 2 ~= 0 then -1 else 1) * v11 * 0.22 * v7)
            * a1.off[n]
        table.insert(u267, n)
        table.insert(u268, v4)
    end

    for m, i5 in a1.named["Heddle" .. a3] or {} do
        v4 = a1.base * CFrame.new(0, v9 * 0.75, v9 * -0.08) * a1.off[i5]
        table.insert(u267, i5)
        table.insert(u268, v4)
    end

    v1 = if not v6 then 0 else (v10 + v8) * 0.08

    for i6, i7 in a1.named["Cloth" .. a3] or {} do
        v9 = a1.size[i7]
        X = v9.X
        v5 = v9.Y + v1
        i7.Size = Vector3.new(X, v5, v9.Z)
        v4 = a1.base * CFrame.new(0, v1 / 2, 0) * a1.off[i7]

        table.insert(u267, i7)
        table.insert(u268, v4)
    end
end

function u297.Loom(a1, a2, a3) -- Line: 836; upvalues: loom (val)
    loom(a1, a3, "", a1)
end

function u297.TailorShop(a1, a2, a3) -- Line: 839; upvalues: loom (val)
    local looms = a1.looms

    if not looms then
        a1.looms = {{working = false}, {working = false}, {working = false}, {working = false}}
    end

    for i = 1, 4 do
        loom(a1, a3, tostring(i), looms[i])
    end
end

local Folder = Instance.new("Folder")
Folder.Name = "WellFx"
Folder.Parent = workspace

local function wellBucket() -- Line: 862; upvalues: ReplicatedStorage (val), Folder (val)
    local ItemModels = ReplicatedStorage:FindFirstChild("ItemModels")
    local WoodenBucket = ItemModels and ItemModels:FindFirstChild("WoodenBucket")

    if not WoodenBucket then
        return nil
    end

    local v1 = WoodenBucket:Clone()
    local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
    local v2 = {
        drop = 1.65,
        parts = {},
        offs = {},
        bottom = BoundingBox.Y - BoundingBox_2.Y / 2,
        height = BoundingBox_2.Y,
        width = math.min(BoundingBox_2.X, BoundingBox_2.Z),
    }

    for i, j in v1:GetDescendants() do
        if j:IsA("BasePart") then
            j.Anchored = true
            j.CanCollide = false
            j.CanQuery = false
            j.CanTouch = false

            table.insert(v2.parts, j)
            table.insert(v2.offs, j.CFrame)
        end
    end

    local Part = Instance.new("Part")
    Part.Shape = Enum.PartType.Cylinder
    Part.Color = Color3.fromRGB(70, 120, 150)
    Part.Material = Enum.Material.Glass
    Part.Transparency = 1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = Vector3.new(0.06, v2.width * 0.78, v2.width * 0.78)
    Part.Parent = v1
    v2.water = Part
    v1.Parent = Folder

    return v2
end

local function hideHeld(a1, a2, a3) -- Line: 898; types: a1: table, a2: userdata?, a3: boolean
    local v1, v2
    local Character = a2 and a2.Character
    local HeldItem = if not a3 then a1.held else Character and Character:FindFirstChild("HeldItem")

    if not HeldItem then
        v2 = a3
    else
        v2, v1 = a3, a1

        for i, j in HeldItem:GetDescendants() do
            if j:IsA("BasePart") then
                j.LocalTransparencyModifier = if not v2 then 0 else 1
            end
        end
    end

    v1.held = if not v2 then nil else HeldItem
end

function u257(a1) -- Line: 911
    local well = a1.well

    if well then
        local held = well.held

        if held then
            for i, j in held:GetDescendants() do
                if j:IsA("BasePart") then
                    j.LocalTransparencyModifier = 0
                end
            end
        end

        well.held = nil
        local Parent = well.water.Parent

        if Parent then
            Parent:Destroy()
        end
    end

    a1.well = nil
end

function u297.Well(a1, a2, a3)
    -- Line: 923
    -- upvalues: Players (val), Sfx (val), wellBucket (val), hideHeld (val), u267 (val), u268 (val), u257 (ref)
    local X_2, v1, v2, v3, v4, v5, v6, v7, v8
    local Attribute = a1.model:GetAttribute("Work")

    if not (if not Attribute then
            nil
        else
            if not (0 <= a3 - Attribute) then
                nil
            else
                if not (a3 - Attribute < 4.6) then nil else a3 - Attribute)
        and not a1.working then
        return
    end

    local well = a1.well
    local Attribute_2 = a1.model:GetAttribute("WorkBy")
    local PlayerByUserId = if type(Attribute_2) ~= "number" then
        nil
    else
        Players:GetPlayerByUserId(Attribute_2)

    if v6 and not a1.working then
        local v9 = a1.base.Position + a1.base.UpVector * 4.6
        task.delay(0.7, Sfx.at, Sfx.WellWinch, v9)
        task.delay(1.95, Sfx.at, Sfx.WaterSplash, a1.base.Position + a1.base.UpVector * 1)
        task.delay(2.8, Sfx.at, Sfx.WellWinch, v9)

        well = wellBucket()
        a1.well = well

        if well then
            hideHeld(well, PlayerByUserId, true)

            local Water = a1.named.Water and a1.named.Water[1]

            if Water then
                v7 = (a1.base:PointToObjectSpace(Water.Position)).Y
                    + Water.Size.X / 2
                well.drop = math.clamp(2.5 + well.bottom - (v7 - 0.5), 0.6, 2.25)
            end
        end
    end

    a1.working = v6 ~= nil
    v7 = 0
    local drop = if not well then 1.65 else well.drop

    if v6 then
        if v6 < 0.7 then
            v7 = 0
        elseif v6 < 2 then
            v1 = math.clamp((v6 - 0.7) / 1.3, 0, 1)
            v7 = drop * (v1 * v1 * (3 - v1 * 2))
        elseif v6 < 2.8 then
            v7 = drop + math.sin((v6 - 2) * 9) * 0.06 * (1 - (v6 - 2) / 0.7999999999999998)
        elseif v6 < 4 then
            v2 = math.clamp((v6 - 2.8) / 1.2000000000000002, 0, 1)
            v7 = drop * (1 - v2 * v2 * (3 - v2 * 2))
        end
    end

    for i, j in a1.named.Hook or {} do
        v3 = a1.base * CFrame.new(0, -v7, 0) * a1.off[j]
        table.insert(u267, j)
        table.insert(u268, v3)
    end

    for k, n in a1.named.Rope or {} do
        v8 = a1.size[n]
        X_2 = v8.X
        v5 = v8.Y + v7
        n.Size = Vector3.new(X_2, v5, v8.Z)
        v3 = a1.base * CFrame.new(0, -v7 / 2, 0) * a1.off[n]

        table.insert(u267, n)
        table.insert(u268, v3)
    end

    local v10 = CFrame.Angles(v7 * 3.2, 0, 0)
    local Winch = a1.named.Winch or {}
    v2 = nil
    local v11 = nil

    for m, i5 in Winch, v2, v11 do
        v4 = a1.axle[i5] or Vector3.new(0, 4.599999904632568, 0)
        v5 = a1.base * CFrame.new(v4) * v10 * CFrame.new(-v4)
            * a1.off[i5]

        table.insert(u267, i5)
        table.insert(u268, v5)
    end

    if not well then
        return
    end

    if not v6 then
        u257(a1)
        return
    end

    v10 = a1.base
        * CFrame.new(Vector3.new(0, 2.5, -0.05999999865889549) - Vector3.new(0, v7, 0))
        * CFrame.Angles(0, math.sin(v6 * 2.3) * 0.15, 0)
    v7 = nil
    local Character = PlayerByUserId and PlayerByUserId.Character
    local v12 = Character
        and (Character:FindFirstChild("Right Arm") or Character:FindFirstChild("RightHand"))

    if v12 then
        v7 = v12.CFrame * CFrame.new(0, -1.1, 0)
    end

    v1 = v10

    if v7 then
        if v6 < 0.7 or v6 > 4 then
            if not (v6 < 0.7) then
                v11 = math.clamp((v6 - 4) / 0.5999999999999996, 0, 1)
                v12 = 1 - v11 * v11 * (3 - v11 * 2)
            else
                v2 = math.clamp(v6 / 0.7, 0, 1)
                v12 = v2 * v2 * (3 - v2 * 2)
            end

            v1 = (CFrame.new((v7.Position:Lerp(v10.Position, v12)) + a1.base.UpVector * math.sin(3.141592653589793 * v12) * 0.6))
                * v7.Rotation:Lerp(v10.Rotation, v12)
        end
    end

    for i6, i7 in well.parts do
        v5 = v1 * well.offs[i6]
        table.insert(u267, i7)
        table.insert(u268, v5)
    end

    if v6 < 2 then
        v10 = 0
    elseif not (v6 < 2.8) then
        v10 = 1
    else
        v2 = math.clamp((v6 - 2) / 0.7999999999999998, 0, 1)
        v10 = v2 * v2 * (3 - v2 * 2)
    end

    if not (v10 > 0) then
        well.water.Transparency = 1
        return
    end

    well.water.Transparency = 0.25
    local water = well.water
    v11 = v1 * CFrame.new(0, well.bottom + well.height * (v10 * 0.6 + 0.12), 0)
        * CFrame.Angles(0, 0, 1.5707963267948966)

    table.insert(u267, water)
    table.insert(u268, v11)
end

function u297.Campfire(a1, a2, a3) -- Line: 1010; upvalues: TweenService (val)
    local v1, v2
    local Attribute = a1.model:GetAttribute("Work")

    if not (if not Attribute then
            nil
        else
            if not (0 <= a3 - Attribute) then
                nil
            else
                if not (a3 - Attribute < 1.4) then nil else a3 - Attribute)
        and not a1.working then
        return
    end

    a1.working = v2 ~= nil
    local v3 = if not v2 then 0 else math.sin(3.141592653589793 * v2 / 1.4)

    for i, j in a1.named.flame or {} do
        v1 = a1.size[j]
        j.Size = v1 * (v3 * 0.7 + 1)
    end

    if v2 and not a1.extra then
        local Part = Instance.new("Part")
        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(0.699999988079071, 0.699999988079071, 0.699999988079071)
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        local Attribute_2 = a1.model:GetAttribute("WorkColor")
        Part.Color = if typeof(Attribute_2) ~= "Color3" then
            Color3.fromRGB(180, 140, 100)
        else
            Attribute_2
        Part.CFrame = a1.base * CFrame.new(0, 1.9, 0)
        Part.Parent = a1.model
        a1.extra = Part

        TweenService:Create(
            Part,
            TweenInfo.new(1.3),
            {Color = Part.Color:Lerp(Color3.fromRGB(120, 72, 40), 0.7)}
        ):Play()

        return
    end

    if not v2 and a1.extra then
        a1.extra:Destroy()

        a1.extra = nil
    end
end

local function v8(a1, a2, a3, a4) -- Line: 1047; types: a1: table, a2: vector, a3: userdata
    local Part = Instance.new("Part")
    Part.Size = a2
    Part.Color = a3
    Part.Material = a4
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Parent = a1.model

    return Part
end

local u337 = Color3.fromRGB(122, 44, 22)

local function newLump(a1, a2) -- Line: 1065; upvalues: Items (val); types: a1: table, a2: userdata
    local HotIronOre = Items.template("HotIronOre")
    local v1 = {size = Vector3.new(1, 1, 1)}
    v1.pieces = {}

    if HotIronOre then
        local v2, v3
        local BoundingBox, BoundingBox_2 = HotIronOre:GetBoundingBox()
        v1.size = BoundingBox_2

        for i, j in HotIronOre:GetChildren() do
            if j:IsA("BasePart") then
                v3 = j:Clone()
                v3:ClearAllChildren()

                v3.Anchored = true
                v3.CanCollide = false
                v3.CanQuery = false
                v3.CanTouch = false
                v3.CastShadow = false

                if j:GetAttribute("Tint") == true then
                    v3.Color = a2
                end

                v3.Parent = a1.model
                table.insert(
                    v1.pieces,
                    {
                        part = v3,
                        size = j.Size,
                        off = BoundingBox:PointToObjectSpace(j.Position),
                        core = v2,
                    }
                )
            end
        end
    end

    if #v1.pieces == 0 then
        local pieces_2 = v1.pieces
        local v4 = {size = Vector3.new(1, 1, 1), off = Vector3.new(0, 0, 0), core = true}
        local Neon = Enum.Material.Neon
        local v5 = Instance.new("Part")
        v5.Size = Vector3.new(1, 1, 1)
        v5.Color = a2
        v5.Material = Neon
        v5.Anchored = true
        v5.CanCollide = false
        v5.CanQuery = false
        v5.CanTouch = false
        v5.CastShadow = false
        v5.Parent = a1.model
        v4.part = v5

        table.insert(pieces_2, v4)
    end

    return v1
end

local function placeLump(a1, a2, a3) -- Line: 1090; types: a1: table, a2: userdata, a3: vector
    local v1 = a3 / a1.size

    for i, j in a1.pieces do
        j.part.Size = j.size * v1
        j.part.CFrame = a2 * CFrame.new(j.off * v1)
    end
end

local function paintLump(a1, a2, a3, a4, a5)
    -- Line: 1097
    -- types: a1: table, a2: userdata, a3: userdata, a4: boolean, a5: boolean
    local Metal
    local pieces = a1.pieces
    local v1 = nil
    local v2 = nil
    local v3, v4, v5, v6 = a4, a5, a2, a3

    for i, j in pieces, v1, v2 do
        Metal = if not v3 then
            if j.core then
                Enum.Material.Neon
            else
                if not v4 then Enum.Material.Slate else Enum.Material.Neon
        else
            Enum.Material.Metal

        if j.part.Material ~= Metal then
            j.part.Material = Metal
        end

        j.part.Color = if not j.core then v6 else v5
    end
end

local function lumpSeen(a1, a2) -- Line: 1106; types: a1: table, a2: boolean
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in a1.pieces, v2, v3 do
        v1 = if not a2 then 1 else 0
        j.part.Transparency = v1
    end
end

local function dropLump(a1) -- Line: 1111; types: a1: table
    for i, j in a1.pieces do
        j.part:Destroy()
    end
end

local function chuteLogs(a1) -- Line: 1121; upvalues: BuildPlans (val); types: a1: table
    if not a1.chute then
        local u6 = a1.base * BuildPlans.FORGE.port
        local v1 = table.clone(
            a1.named.Fuel or {}
        )

        table.sort(
            v1,
            function(a1, a2) -- Line: 1127; upvalues: u6 (val); types: a1: userdata, a2: userdata
                return (a1.Position - u6).Magnitude < (a2.Position - u6).Magnitude
            end
        )

        a1.chute = v1
    end

    return a1.chute
end

local function forgeLogs(a1, a2)
    -- Line: 1134
    -- upvalues: BuildPlans (val), chuteLogs (val), u267 (val), u268 (val), BuildFX (val), Sfx (val)
    -- types: a1: table, a2: number
    local v1, v2, v3, v4, v5, v6, v7
    local FORGE = BuildPlans.FORGE
    local model = a1.model

    if not a1.logs then
        a1.logs = {}
        a1.burnSeen = model:GetAttribute("Burn")
    end

    local logs = a1.logs
    local v8 = chuteLogs(a1)
    local Attribute = model:GetAttribute("Burn")

    if Attribute ~= a1.burnSeen then
        a1.burnSeen = Attribute
        local v9 = v8[1]

        if v9 then
            v7 = a1.dist or 0

            if v7 <= 220 then
                v7 = v9:Clone()
                v7.Name = "LogFx"
                v7.Transparency = 0
                v7.CanCollide = false
                v7.CanQuery = false
                v7.CanTouch = false
                v7.CastShadow = false

                v7:ClearAllChildren()

                v7.Parent = workspace
                table.insert(
                    logs,
                    {burn = true, part = v7, t0 = a2, size = v7.Size}
                )
            end
        end

        a1.roll = a2
    end

    if a1.roll then
        local v10
        local v11 = math.clamp((a2 - a1.roll) / 0.6, 0, 1)
        local v12 = math.clamp(v11, 0, 1)
        v7 = 1 - v12 * v12 * (3 - v12 * 2)

        for i, j in v8 do
            if j.Transparency < 1 and FORGE.slots[i + 1] then
                v6 = FORGE.slots[i + 1] - FORGE.slots[i]
                v10 = a1.base * CFrame.new(v6 * v7) * a1.off[j]
                    * CFrame.Angles(-v7 * v6.Magnitude / 0.37, 0, 0)

                table.insert(u267, j)
                table.insert(u268, v10)
            end
        end

        if v11 >= 1 then
            a1.roll = nil
        end
    end

    for k = #logs, 1, -1 do
        v8 = logs[k]
        v3 = if not v8.burn then 0.85 else 0.7
        v4 = math.clamp((v2 - v8.t0) / v3, 0, 1)
        v3 = v1.base * FORGE.slots[1]:Lerp(FORGE.port, v4)
        v8.part.CFrame = (CFrame.new(v3)) * v1.base.Rotation
            * CFrame.Angles(0, 1.5707963267948966, 0)
            * CFrame.Angles(-v4 * 3, 0, 0)

        if v4 > 0.35 then
            v6 = 1 - (v4 - 0.35) * 0.8 / 0.65
            v8.part.Size = Vector3.new(v8.size.X * v6, v8.size.Y, v8.size.Z)
        end

        if v4 >= 1 then
            v8.part:Destroy()
            table.remove(logs, k)

            if v8.burn then
                v1.flare = v2
                v5 = v1.base * FORGE.port

                BuildFX.embers(v5, v1.base.UpVector, 9, 0.8)
                BuildFX.puff(v5, v1.base.UpVector, Color3.fromRGB(92, 84, 78), 0.7, 2)
                Sfx.at(Sfx.LogStack, v5)
            end
        end
    end

    if v1.flare and not v1.working then
        local v13 = math.clamp(1 - (v2 - v1.flare) / 1.2, 0, 1)

        for n, m in v1.named.flame or {} do
            v6 = v1.size[m]
            m.Size = v6 * (v13 * 1.1 + 1)
        end

        if v13 <= 0 then
            v1.flare = nil
        end
    end
end

local function swingNamed(a1, a2, a3)
    -- Line: 1210
    -- upvalues: u266 (val), u267 (val), u268 (val)
    -- types: a1: table, a2: string, a3: number
    local v1, v2, v3

    for i, j in a1.named[a2] or {} do
        v2 = a1.hinge[j]
        v3 = a1.off[j]

        if v2 and v3 then
            v1 = a1.base * CFrame.new(v2.h)
                * CFrame.fromAxisAngle(u266[v2.ax], v2.sw * a3)
                * CFrame.new(-v2.h)
                * v3
            table.insert(u267, j)
            table.insert(u268, v1)
        end
    end
end

local function squashBag(a1, a2)
    -- Line: 1221
    -- upvalues: u266 (val), u267 (val), u268 (val)
    -- types: a1: table, a2: number
    local X, v1, v2, v3, v4
    local BellowsTop = a1.named.BellowsTop and a1.named.BellowsTop[1]
    local v5 = BellowsTop and a1.hinge[BellowsTop]

    if not v5 then
        return
    end

    for i, j in a1.named.hide or {} do
        v4 = a1.size[j]
        v1 = a1.off[j]
        X = v4.X
        v3 = v4.Y * (1 - a2 * 0.15)
        j.Size = Vector3.new(X, v3, v4.Z)
        v2 = a1.base * CFrame.new(v5.h)
            * CFrame.fromAxisAngle(u266[v5.ax], v5.sw * 0.45 * a2)
            * CFrame.new(-v5.h - Vector3.new(0, v4.Y * 0.042 * a2, 0))
            * v1

        table.insert(u267, j)
        table.insert(u268, v2)
    end
end

local u360 = (CFrame.new(0, -0.25, 0))
    * CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), Vector3.new(1, 0, 0), (Vector3.new(0, 0, -1)))
local u361 = -1000000000

RunService:BindToRenderStep(
    "AnvilShake",
    Enum.RenderPriority.Camera.Value + 3,
    function() -- Line: 1242; upvalues: u361 (ref)
        local v1 = os.clock() - u361

        if v1 >= 0 and v1 < 0.22 then
            local v2 = 0.022 * (1 - v1 / 0.22)
            local CurrentCamera = workspace.CurrentCamera
            CurrentCamera.CFrame = CurrentCamera.CFrame
                * ((CFrame.Angles((math.random() - 0.5) * v2, (math.random() - 0.5) * v2, 0))
                    * CFrame.new(0, -v2 * 4 * (1 - v1 / 0.22), 0))
        end
    end
)

local function forgeAnvil(a1, a2)
    -- Line: 1249
    -- upvalues: BuildPlans (val), BuildFX (val), Players (val), u361 (ref), Sfx (val), newLump (val), u337 (val)
    -- upvalues: paintLump (val), placeLump (val), Items (val), u360 (val)
    -- types: a1: table, a2: number
    local Attribute_4, Attribute_5, Character, PointLight, Position_3, lump, new_2, part, pieces_3, v1, v2, v3, v4,
        v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local model = a1.model
    local FORGE = BuildPlans.FORGE
    local Attribute = model:GetAttribute("AnvilBy")
    local v15 = model:GetAttribute("Strike") or -1000000000
    local v16 = model:GetAttribute("Forged") or -1000000000

    if a1.strikeSeen == nil then
        a1.strikeSeen = v15
    end

    local v17 = false

    if 0 <= a2 - v16 then
        v17 = a2 - v16 < 1.25
    end

    local Attribute_2 = Attribute or (if not v17 then nil else model:GetAttribute("ForgedBy"))

    if v15 ~= a1.strikeSeen and 0.38 <= a2 - v15 then
        a1.strikeSeen = v15
        local Position = (a1.base * CFrame.new(FORGE.lump)).Position

        BuildFX.sparks(Position, a1.base.UpVector, 18)

        if Attribute_2 == Players.LocalPlayer.UserId then
            u361 = os.clock()
        end

        Sfx.at(Sfx.AnvilClang, Position)
    end

    if Attribute then
        Attribute_4 = model:GetAttribute("AnvilHot")
        Attribute_5 = model:GetAttribute("AnvilMetal")
        v3 = if typeof(Attribute_4) ~= "Color3" then Color3.fromRGB(255, 160, 64) else Attribute_4
        v14 = if typeof(Attribute_5) ~= "Color3" then Color3.fromRGB(128, 130, 136) else Attribute_5

        if not a1.lump then
            a1.lump = newLump(a1, v3)
            part = a1.lump.pieces[1].part

            for i, j in a1.lump.pieces do
                if j.core then
                    part = j.part
                end
            end

            PointLight = Instance.new("PointLight")
            PointLight.Range = 9
            PointLight.Shadows = false
            PointLight.Parent = part
            a1.lump.light = PointLight
        end

        lump = a1.lump
        v4 = model:GetAttribute("AnvilHits") or 0

        if a2 - v15 < 0.38 then
            v4 = v4 - 1
        end

        v5 = math.clamp(v4 / FORGE.hits, 0, 1)
        v4 = v5 >= 1
        v6 = a2 - v15 - 0.38
        v7 = if not (v6 >= 0) or not (v6 < 0.5) then 0 else math.exp(-v6 / 0.08)
        v6 = Vector3.new(1.100000023841858, 0.699999988079071, 1):Lerp(Vector3.new(1.5499999523162842, 0.3799999952316284, 0.7200000286102295), v5)
        v6 = Vector3.new(v6.X * (v7 * 0.25 + 1), v6.Y * (1 - v7 * 0.45), v6.Z * (v7 * 0.25 + 1))
        v8 = (v3:Lerp(Color3.fromRGB(230, 90, 30), (math.min(v5 * 1.4, 1)))):Lerp(Color3.fromRGB(255, 244, 214), v7 * 0.75)
        v3 = (u337:Lerp(Color3.fromRGB(70, 30, 22), v5)):Lerp(Color3.fromRGB(200, 90, 40), v7 * 0.6)

        paintLump(lump, if not v4 then v8 else v14, if not v4 then v3 else v14, v4, v5 < 0.75)

        if lump.light then
            lump.light.Enabled = not v4
            lump.light.Color = v8
            lump.light.Brightness = v7 * 6 + 0.8
            lump.light.Range = v7 * 6 + 8
        end

        v8 = a1.base
            * CFrame.new(FORGE.lump + Vector3.new(0, v6.Y / 2 - 0.31, 0))
        v7 = if not v17 then 0 else math.clamp((a2 - v16 - 0.45) / 0.4, 0, 1)
        v5 = Attribute_2 and Players:GetPlayerByUserId(Attribute_2)
        Character = v5 and v5.Character and v5.Character:FindFirstChild("HumanoidRootPart")

        if not (v7 > 0) or not Character then
            placeLump(lump, v8, v6)
        else
            v5 = Character.Position + Vector3.new(0, 0.5, 0)
            new_2 = CFrame.new
            Position_3 = v8.Position
            v13 = math.clamp(v7, 0, 1)

            placeLump(lump, (new_2((Position_3:Lerp(v5, v13 * v13 * (3 - v13 * 2))) + a1.base.UpVector * math.sin(3.141592653589793 * v7) * 2)) * v8.Rotation, Vector3.new(1.5499999523162842, 0.3799999952316284, 0.7200000286102295) * (1 - v7 * 0.6))
        end

        v9 = not (v17 and v7 >= 1)
        pieces_3 = lump.pieces
        v10 = nil
        v11 = nil
        v2, v1 = a2, a1

        for k, n in pieces_3, v10, v11 do
            v12 = if not v9 then 1 else 0
            n.part.Transparency = v12
        end
    elseif v17 then
        Attribute_4 = model:GetAttribute("AnvilHot")
        Attribute_5 = model:GetAttribute("AnvilMetal")
        v3 = if typeof(Attribute_4) ~= "Color3" then Color3.fromRGB(255, 160, 64) else Attribute_4
        v14 = if typeof(Attribute_5) ~= "Color3" then Color3.fromRGB(128, 130, 136) else Attribute_5

        if not a1.lump then
            a1.lump = newLump(a1, v3)
            part = a1.lump.pieces[1].part

            for i6, i7 in a1.lump.pieces do
                if i7.core then
                    part = i7.part
                end
            end

            PointLight = Instance.new("PointLight")
            PointLight.Range = 9
            PointLight.Shadows = false
            PointLight.Parent = part
            a1.lump.light = PointLight
        end

        lump = a1.lump
        v4 = model:GetAttribute("AnvilHits") or 0

        if a2 - v15 < 0.38 then
            v4 = v4 - 1
        end

        v5 = math.clamp(v4 / FORGE.hits, 0, 1)
        v4 = v5 >= 1
        v6 = a2 - v15 - 0.38
        v7 = if not (v6 >= 0) or not (v6 < 0.5) then 0 else math.exp(-v6 / 0.08)
        v6 = Vector3.new(1.100000023841858, 0.699999988079071, 1):Lerp(Vector3.new(1.5499999523162842, 0.3799999952316284, 0.7200000286102295), v5)
        v6 = Vector3.new(v6.X * (v7 * 0.25 + 1), v6.Y * (1 - v7 * 0.45), v6.Z * (v7 * 0.25 + 1))
        v8 = (v3:Lerp(Color3.fromRGB(230, 90, 30), (math.min(v5 * 1.4, 1)))):Lerp(Color3.fromRGB(255, 244, 214), v7 * 0.75)
        v3 = (u337:Lerp(Color3.fromRGB(70, 30, 22), v5)):Lerp(Color3.fromRGB(200, 90, 40), v7 * 0.6)

        paintLump(lump, if not v4 then v8 else v14, if not v4 then v3 else v14, v4, v5 < 0.75)

        if lump.light then
            lump.light.Enabled = not v4
            lump.light.Color = v8
            lump.light.Brightness = v7 * 6 + 0.8
            lump.light.Range = v7 * 6 + 8
        end

        v8 = a1.base
            * CFrame.new(FORGE.lump + Vector3.new(0, v6.Y / 2 - 0.31, 0))
        v7 = if not v17 then 0 else math.clamp((a2 - v16 - 0.45) / 0.4, 0, 1)
        v5 = Attribute_2 and Players:GetPlayerByUserId(Attribute_2)
        Character = v5 and v5.Character and v5.Character:FindFirstChild("HumanoidRootPart")

        if not (v7 > 0) or not Character then
            placeLump(lump, v8, v6)
        else
            v5 = Character.Position + Vector3.new(0, 0.5, 0)
            new_2 = CFrame.new
            Position_3 = v8.Position
            v13 = math.clamp(v7, 0, 1)

            placeLump(lump, (new_2((Position_3:Lerp(v5, v13 * v13 * (3 - v13 * 2))) + a1.base.UpVector * math.sin(3.141592653589793 * v7) * 2)) * v8.Rotation, Vector3.new(1.5499999523162842, 0.3799999952316284, 0.7200000286102295) * (1 - v7 * 0.6))
        end

        v9 = not (v17 and v7 >= 1)
        pieces_3 = lump.pieces
        v10 = nil
        v11 = nil
        v2, v1 = a2, a1

        for i8, i9 in pieces_3, v10, v11 do
            v12 = if not v9 then 1 else 0
            i9.part.Transparency = v12
        end
    else
        if a1.lump then
            local Attribute_3 = model:GetAttribute("AnvilPoof")

            if typeof(Attribute_3) == "number" and a2 - Attribute_3 < 1.5 then
                local Position_2 = (a1.base * CFrame.new(FORGE.lump)).Position
                BuildFX.puff(Position_2, a1.base.UpVector, Color3.fromRGB(120, 116, 112), 0.6, 4)
                BuildFX.embers(Position_2, a1.base.UpVector, 5, 0.4)
            end

            for m, i5 in a1.lump.pieces do
                i5.part:Destroy()
            end

            a1.lump = nil
        end

        v2 = a2
    end

    v17 = false

    if Attribute_2 ~= nil then
        v17 = false

        if v2 - v15 < 1.2 then
            v17 = -0.2 <= v2 - v15
        end
    end

    v16 = v17 and Players:GetPlayerByUserId(Attribute_2) or nil
    local Character_2 = v16 and v16.Character and v16.Character:FindFirstChild("Right Arm")
    local ForgeHammer = v1.named.ForgeHammer or {}

    if not Character_2 then
        if v1.handHammer then
            for i10, i11 in v1.handHammer do
                i11.part:Destroy()
            end

            v1.handHammer = nil

            for i12, i13 in ForgeHammer do
                i13.LocalTransparencyModifier = 0
            end

            local heldHidden = v1.heldHidden

            if heldHidden and heldHidden.Parent then
                for i14, i15 in heldHidden:GetDescendants() do
                    if i15:IsA("BasePart") then
                        i15.LocalTransparencyModifier = 0
                    end
                end
            end

            v1.heldHidden = nil
        end

        return
    end

    if not v1.handHammer then
        v1.handHammer = {}

        for i16, i17 in ForgeHammer do
            v15 = i17:Clone()
            v15:ClearAllChildren()

            v15.Anchored = true
            v15.CanCollide = false
            v15.CanQuery = false
            v15.CanTouch = false
            v15.CastShadow = false
            v15.Parent = workspace

            table.insert(
                v1.handHammer,
                {part = v15, rel = FORGE.hammer:ToObjectSpace(v1.off[i17])}
            )

            i17.LocalTransparencyModifier = 1
        end

        local Character_3 = v16 and v16.Character and v16.Character:FindFirstChild("HeldItem")
        v1.heldHidden = Character_3

        if Character_3 then
            for i18, i19 in Character_3:GetDescendants() do
                if i19:IsA("BasePart") then
                    i19.LocalTransparencyModifier = 1
                end
            end
        end
    end

    local v18 = Character_2.CFrame * Items.GRIP.shaft * u360

    for i20, i21 in v1.handHammer do
        i21.part.CFrame = v18 * i21.rel
    end
end

local function emberSpit(a1, a2, a3, a4)
    -- Line: 1388
    -- upvalues: BuildFX (val)
    -- types: a1: table, a2: number, a3: vector, a4: number
    local Attribute = a1.model:GetAttribute("Level")

    if typeof(Attribute) == "number"
        and not (Attribute < 2)
        and not (80 < (a1.dist or 0))
        and not (a2 - (a1.spit or 0) < a4) then
        a1.spit = a2
        BuildFX.embers((a1.base * CFrame.new(a3)).Position, a1.base.UpVector, 3, 0.3)
    end
end

local u376 = Color3.fromRGB(48, 42, 40)

local function furnaceGlow(a1, a2) -- Line: 1400; upvalues: u376 (val); types: a1: table, a2: number
    local Attribute, Neon, PointLight, v1, v2, v3, v4, v5
    local v6 = {"Fire", "ember"}
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in v6, v7, v8 do
        v3 = v9.named[j] or {}
        v4 = nil
        v5 = nil

        for k, n in v3, v4, v5 do
            Attribute = n:GetAttribute("GlowColor")
            v2 = if typeof(Attribute) ~= "Color3" then Color3.fromRGB(150, 56, 22) else Attribute
            n.Color = u376:Lerp(v2, v1)
            Neon = if not (v1 > 0) then Enum.Material.Slate else Enum.Material.Neon

            if n.Material ~= Neon then
                n.Material = Neon
            end

            PointLight = n:FindFirstChildOfClass("PointLight")

            if PointLight then
                PointLight.Enabled = v1 > 0
                PointLight.Brightness = v1 * 0.9
            end
        end
    end

    for m, i5 in v9.named.flame or {} do
        i5.Transparency = 1 - v1 * 0.65
    end
end

function u297.Forge(a1, a2, a3)
    -- Line: 1420
    -- upvalues: forgeLogs (val), forgeAnvil (val), furnaceGlow (val), swingNamed (val), squashBag (val)
    -- upvalues: emberSpit (val), BuildPlans (val), newLump (val), BuildFX (val), Sfx (val), Players (val)
    -- upvalues: placeLump (val)
    local v1, v2, v3, v4, v5, v6
    forgeLogs(a1, a3)
    forgeAnvil(a1, a3)

    local Attribute = a1.model:GetAttribute("Work")

    if not (if not Attribute then
            nil
        else
            if not (0 <= a3 - Attribute) then
                nil
            else
                if not (a3 - Attribute < 3) then nil else a3 - Attribute)
        and not a1.working then
        return
    end

    if not v4 then
        a1.working = false
        furnaceGlow(a1, 0)
        swingNamed(a1, "BellowsTop", 0)
        squashBag(a1, 0)

        for k, n in a1.named.flame or {} do
            n.Size = a1.size[n]
        end

        if a1.extra then
            a1.extra:Destroy()

            a1.extra = nil
        end

        local hotOre = a1.hotOre

        if hotOre then
            for m, i5 in hotOre.pieces do
                i5.part:Destroy()
            end

            a1.hotOre = nil
        end

        return
    end

    a1.working = true
    furnaceGlow(a1, (math.clamp(v4 / 0.4, 0, 1)) * math.clamp((3 - v4) / 0.5, 0, 1))
    emberSpit(a1, a3, BuildPlans.FORGE.mouth + Vector3.new(0, 0.30000001192092896, -0.5), 0.3)
    swingNamed(a1, "BellowsTop", if not (v4 < 2.4) then 0 else 0.5 - math.cos(6.283185307179586 * v4 / 0.8) * 0.5)
    squashBag(a1, v5)

    v5 = math.sin(3.141592653589793 * (math.clamp(v4 / 3, 0, 1)))
    local flame_2 = a1.named.flame or {}
    local v7 = nil
    local v8 = nil

    for i, j in flame_2, v7, v8 do
        v1 = a1.size[j]
        v2 = v5 * 0.9
        v3 = a3 * 17 + j.Size.X * 9
        j.Size = v1 * (v2 * (math.sin(v3) * 0.2 + 0.8) + 1)
    end

    local FORGE = BuildPlans.FORGE

    if v4 < 0.8 then
        if not a1.extra then
            local Attribute_2 = a1.model:GetAttribute("WorkOre")
            v8 = if typeof(Attribute_2) ~= "Color3" then
                Color3.fromRGB(150, 92, 72)
            else
                Attribute_2
            local Slate = Enum.Material.Slate
            v7 = Instance.new("Part")
            v7.Size = Vector3.new(0.800000011920929, 0.6000000238418579, 0.800000011920929)
            v7.Color = v8
            v7.Material = Slate
            v7.Anchored = true
            v7.CanCollide = false
            v7.CanQuery = false
            v7.CanTouch = false
            v7.CastShadow = false
            v7.Parent = a1.model
            a1.extra = v7
        end

        v7 = math.clamp(v4 / 0.8, 0, 1)
        v6 = v7 * v7 * (3 - v7 * 2)
        local extra = a1.extra
        extra.CFrame = a1.base
            * CFrame.new((FORGE.oreFrom:Lerp(FORGE.mouth, v6)) + Vector3.new(0, math.sin(3.141592653589793 * v6) * 0.6, 0))
            * CFrame.Angles(v6 * 3, v6 * 2, 0)
        extra.Size = Vector3.new(0.800000011920929, 0.6000000238418579, 0.800000011920929)
            * (1 - v6 * 0.5)
    elseif a1.extra then
        a1.extra:Destroy()

        a1.extra = nil
    end

    if v4 >= 1.8 then
        local hotOre_2 = a1.hotOre

        if not hotOre_2 then
            local Attribute_3 = a1.model:GetAttribute("WorkColor")
            a1.hotOre = (newLump(a1, if typeof(Attribute_3) ~= "Color3" then Color3.fromRGB(255, 160, 64) else Attribute_3))

            BuildFX.sparks(a1.base * FORGE.mouth, a1.base.UpVector, 6)
            BuildFX.embers(a1.base * FORGE.mouth, a1.base.UpVector, 5, 0.5)
            Sfx.at(Sfx.Crafted, a1.base * FORGE.out)
        end

        v7 = hotOre_2
        v8 = math.clamp((v4 - 1.8) / 0.5, 0, 1)
        v6 = v8 * v8 * (3 - v8 * 2)
        v8 = a1.base
            * CFrame.new((FORGE.mouth:Lerp(FORGE.out, v6)) + Vector3.new(0, 0.0049999975599348545, 0))
            * CFrame.Angles(0, v6 * 1.2, 0)
        v6 = math.clamp((v4 - 2.6) / 0.4, 0, 1)
        local PlayerByUserId = Players:GetPlayerByUserId((a1.model:GetAttribute("WorkBy")) or 0)
        local Character = PlayerByUserId
            and PlayerByUserId.Character
                and PlayerByUserId.Character:FindFirstChild("HumanoidRootPart")

        if v6 > 0 and Character then
            local v9 = Character.Position + Vector3.new(0, 0.5, 0)
            local new_3 = CFrame.new
            local Position = v8.Position
            local v10 = math.clamp(v6, 0, 1)

            placeLump(v7, (new_3((Position:Lerp(v9, v10 * v10 * (3 - v10 * 2))) + a1.base.UpVector * math.sin(3.141592653589793 * v6) * 2)) * v8.Rotation, Vector3.new(1, 0.6299999952316284, 0.8999999761581421) * (1 - v6 * 0.6))

            return
        end

        placeLump(v7, v8, (Vector3.new(1, 0.6299999952316284, 0.8999999761581421)))
    end
end

local u382 = CFrame.new(BuildPlans.SMITH.bar)

local function v9(a1) -- Line: 1504; types: a1: number
    local v1 = math.floor(a1 / 0.8)

    if v1 > 2 then
        return 0, 0
    end

    local v2 = (a1 - v1 * 0.8) / 0.8

    if v2 < 0.6 then
        local v3 = math.clamp(v2 / 0.6, 0, 1)
        return v3 * v3 * (3 - v3 * 2) * 0.93 + 0.07, 0
    end

    if v2 < 0.68 then
        return 1 - ((v2 - 0.6) / 0.08) ^ 2 * 0.93, 0
    end

    return 0.07, v1 + 1
end

function u297.Blacksmith(a1, a2, a3)
    -- Line: 1517
    -- upvalues: swingAll (val), squashBag (val), u267 (val), u268 (val), emberSpit (val), u382 (val), BuildFX (val)
    -- upvalues: Sfx (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    local Attribute = a1.model:GetAttribute("Work")

    if not (if not Attribute then
            nil
        else
            if not (0 <= a3 - Attribute) then
                nil
            else
                if not (a3 - Attribute < 2.6) then nil else a3 - Attribute)
        and not a1.working then
        return
    end

    if not v5 then
        local v9
        a1.working = false
        a1.blow = nil

        swingAll(a1, 0)
        squashBag(a1, 0)

        for m, i5 in a1.named.Wheel or {} do
            v9 = a1.base * a1.off[i5]
            table.insert(u267, i5)
            table.insert(u268, v9)
        end

        for i6, i7 in a1.named.flame or {} do
            i7.Size = a1.size[i7]
        end

        if a1.extra then
            a1.extra:Destroy()

            a1.extra = nil
        end

        return
    end

    a1.working = true
    local v10 = math.floor(v5 / 0.8)

    if not (v10 > 2) then
        v8 = (v5 - v10 * 0.8) / 0.8

        if v8 < 0.6 then
            local v11 = math.clamp(v8 / 0.6, 0, 1)
            v6 = v11 * v11 * (3 - v11 * 2) * 0.93 + 0.07
            v7 = 0
        elseif not (v8 < 0.68) then
            v6 = 0.07
            v7 = v10 + 1
        else
            v6 = 1 - ((v8 - 0.6) / 0.08) ^ 2 * 0.93
            v7 = 0
        end
    else
        v6 = 0
        v7 = 0
    end

    swingAll(a1, v6)
    squashBag(a1, v6)

    for i, j in a1.named.Wheel or {} do
        v1 = a1.base * a1.off[j] * CFrame.Angles(v5 * 9, 0, 0)
        table.insert(u267, j)
        table.insert(u268, v1)
    end

    v6 = math.sin(3.141592653589793 * (math.clamp(v5 / 2.6, 0, 1)))
    local flame_2 = a1.named.flame or {}
    v8 = nil

    for k, n in flame_2, v8 do
        v2 = a1.size[n]
        v3 = v6 * 0.7
        v4 = a3 * 17 + n.Size.X * 9
        n.Size = v2 * (v3 * (math.sin(v4) * 0.2 + 0.8) + 1)
    end

    emberSpit(a1, a3, Vector3.new(0, 5.25, 9), 0.45)

    if not a1.extra then
        v8 = Color3.fromRGB(255, 236, 190)
        local Neon = Enum.Material.Neon
        v10 = Instance.new("Part")
        v10.Size = Vector3.new(1.0499999523162842, 0.12999999523162842, 0.41999998688697815)
        v10.Color = v8
        v10.Material = Neon
        v10.Anchored = true
        v10.CanCollide = false
        v10.CanQuery = false
        v10.CanTouch = false
        v10.CastShadow = false
        v10.Parent = a1.model
        a1.extra = v10
    end

    local extra = a1.extra
    v10 = math.max(v7, (math.floor(v5 / 0.8 + 0.32)))
    v8 = math.clamp(v5 / 2.6, 0, 1)
    extra.Color = ((Color3.fromRGB(255, 236, 190)):Lerp(Color3.fromRGB(255, 120, 40), (math.min(v8 * 1.6, 1)))):Lerp(Color3.fromRGB(70, 66, 64), (math.max(v8 * 2.2 - 1.2, 0)))
    extra.Size = Vector3.new(math.min(v10, 3) * 0.13 + 1.05, 0.13, (math.min(v10, 3)) * 0.04 + 0.42)
    extra.CFrame = a1.base * u382

    if v7 > 0 and a1.blow ~= v7 then
        a1.blow = v7
        local Position = (a1.base * u382).Position

        BuildFX.sparks(Position, a1.base.UpVector, 16 - v7 * 3)
        Sfx.at(Sfx.AnvilClang, Position)
    end
end

local u389 = Color3.fromRGB(58, 44, 34)

function u297.BarberShop(a1, a2, a3) -- Line: 1575; upvalues: Players (val), Sfx (val), PlanetNodes (val), u389 (val)
    local Angles, Attribute, Character, Character_2, Metal, blades_2, burst, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
        v11, v12
    local chairs = a1.chairs

    if not chairs then
        a1.chairs = {}
    end

    for i = 1, 3 do
        v10 = chairs[i]

        if not v10 then
            chairs[i] = {working = false}
        end

        Attribute = v1.model:GetAttribute("Work" .. i)
        v12 = if not Attribute then
            nil
        else
            if not (0 <= v9 - Attribute) then
                nil
            else
                if not (v9 - Attribute < 3.2) then nil else v9 - Attribute

        if v12 then
            v11 = Players:GetPlayerByUserId((v1.model:GetAttribute("WorkBy" .. i)) or 0)
            Character = v11 and v11.Character and v11.Character:FindFirstChild("Right Arm")

            if Character then
                if not v10.working then
                    v10.working = true
                    v10.snip = nil

                    Sfx.at(Sfx.Scissors, Character.Position)
                end

                if not v10.blades then
                    v10.blades = {}

                    for j = 1, 2 do
                        blades_2 = v10.blades
                        v7 = Color3.fromRGB(196, 198, 204)
                        Metal = Enum.Material.Metal
                        v6 = Instance.new("Part")
                        v6.Size = Vector3.new(0.07000000029802322, 0.75, 0.1599999964237213)
                        v6.Color = v7
                        v6.Material = Metal
                        v6.Anchored = true
                        v6.CanCollide = false
                        v6.CanQuery = false
                        v6.CanTouch = false
                        v6.CastShadow = false
                        v6.Parent = v1.model
                        blades_2[j] = v6
                    end
                end

                v11 = math.abs((math.sin(v12 * 3.141592653589793 * 3))) * 0.32 + 0.06
                v3 = Character.CFrame * CFrame.new(0, -1.05, -0.12)
                v4 = nil
                v5 = nil

                for k, n in v10.blades, v4, v5 do
                    n.Transparency = 0
                    Angles = CFrame.Angles
                    v8 = v3 * Angles((if k ~= 1 then -1 else 1) * v11, 0, 0)
                    n.CFrame = v8 * CFrame.new(0, -0.3, 0)
                end

                v3 = math.floor(v12 * 3)

                if v10.snip ~= v3 and v12 > 0.35 and v12 < 2.8000000000000003 then
                    v10.snip = v3
                    v2 = Players:GetPlayerByUserId((v1.model:GetAttribute("Sat" .. i)) or 0)
                    Character_2 = v2 and v2.Character and v2.Character:FindFirstChild("Head")
                    burst = PlanetNodes.burst

                    if Character_2 and burst and (v1.dist or 0) < 60 then
                        burst(Character_2.Position + Character_2.CFrame.UpVector * 0.7, -Character_2.CFrame.UpVector, u389, 4, 1.5, 0.08)
                    end
                end
            end
        elseif v10.working then
            v10.working = false

            for m, i5 in v10.blades or {} do
                i5.Transparency = 1
            end
        end
    end
end

local u396 = Color3.fromRGB(214, 186, 152)
local u401 = Color3.fromRGB(118, 72, 42)
local u407 = Color3.fromRGB(110, 78, 50)
local u412 = Color3.fromRGB(226, 214, 186)
local Folder_2 = Instance.new("Folder")
Folder_2.Name = "TanningFx"
Folder_2.Parent = workspace

local function v10(a1, a2, a3) -- Line: 1644; upvalues: Folder_2 (val); types: a2: userdata
    local Part = Instance.new("Part")
    Part.Shape = a1
    Part.Color = a2
    Part.Material = a3
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = Folder_2

    return Part
end

local u419 = {"TanHide", "TanHideL", "TanHideR"}

local function tanRack(a1, a2, a3, a4)
    -- Line: 1661
    -- upvalues: Folder_2 (val), u396 (val), u407 (val), u412 (val), u252 (val), u401 (val), Sfx (val), u267 (val)
    -- upvalues: u268 (val)
    -- types: a1: table, a2: number, a3: userdata, a4: string
    local handle, hide_2, roll_2, roll_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local tan = a1.tan or {}
    a1.tan = tan
    local tan_2 = a1.tan
    local v13 = a1.model:GetAttribute("Tan_" .. a4) or 0
    local v14 = a1.model:GetAttribute("TanTime") or 8
    local v15 = tan_2[a4]

    if not v15 then
        if v13 <= 0 then
            return
        end

        v11 = a3:Clone()
        v11.Name = "Hide"
        v11.Transparency = 0
        v11.CanCollide = false
        v11.CanQuery = false
        v11.CanTouch = false

        v11:ClearAllChildren()

        v11.Parent = Folder_2
        v12 = {still = false, hide = v11}
        local Cylinder = Enum.PartType.Cylinder
        local Fabric = Enum.Material.Fabric
        v1 = Instance.new("Part")
        v1.Shape = Cylinder
        v1.Color = u396
        v1.Material = Fabric
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Parent = Folder_2
        v12.roll = v1
        local Block = Enum.PartType.Block
        local Wood = Enum.Material.Wood
        v1 = Instance.new("Part")
        v1.Shape = Block
        v1.Color = u407
        v1.Material = Wood
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Parent = Folder_2
        v12.handle = v1
        local Block_2 = Enum.PartType.Block
        local SmoothPlastic = Enum.Material.SmoothPlastic
        v1 = Instance.new("Part")
        v1.Shape = Block_2
        v1.Color = u412
        v1.Material = SmoothPlastic
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.TopSurface = Enum.SurfaceType.Smooth
        v1.BottomSurface = Enum.SurfaceType.Smooth
        v1.Parent = Folder_2
        v12.blade = v1
        v12.at = v13
        v15 = v12
        v15.handle.Size = Vector3.new(1.899999976158142, 0.1599999964237213, 0.1599999964237213)
        v15.blade.Size = Vector3.new(1.350000023841858, 0.05999999865889549, 0.30000001192092896)
        tan_2[a4] = v15
    end

    if v13 > 0 then
        v15.at = v13
        v15.gone = nil
    elseif not v15.gone then
        v15.gone = os.clock()
    end

    v11 = a1.size[a3]
    v13 = a1.base * a1.off[a3]
    v12 = a2 - v15.at

    if not v15.gone then
        v2 = math.clamp(v12 / 0.7, 0, 1)
        v1 = v2 * v2 * (3 - v2 * 2)
        v10 = not v15.gone and v14 <= v12

        if v10 and v15.still then
            return
        end

        v15.still = v10

        if not v15.gone then
            v2 = math.clamp((v12 - 0.7) / (v14 - 0.7), 0, 1)
            v10 = v2 * v2 * (3 - v2 * 2)
        else
            v10 = 1
        end

        v15.hide.Color = u396:Lerp(u401, v10)
        v15.roll.Color = v15.hide.Color
        v10 = not v15.gone

        if v10 then
            v10 = false

            if v12 > 0.7 then
                v10 = v12 < v14
            end
        end

        v14 = 0

        if not v10 then
            v2 = v13 * CFrame.new(0, 0, 50000)
            table.insert(u267, v15.blade)
            table.insert(u268, v2)
            table.insert(u267, v15.handle)
            table.insert(u268, v2)
        else
            v2 = v12 - 0.7
            v3 = math.floor(v2 / 1.25)
            v4 = (v2 - v3 * 1.25) / 1.25

            if v3 ~= v15.stroke then
                v15.stroke = v3

                if (a1.dist or 0) < 90 then
                    Sfx.at(Sfx.Scrape, v13.Position)
                end
            end

            v7 = {-1.05, 0, 1.05}
            v2 = v7[v3 % 3 + 1] * v11.X / 3.6

            if not (v4 < 0.72) then
                v9 = math.clamp((v4 - 0.72) / 0.28, 0, 1)
                v8 = v9 * v9 * (3 - v9 * 2)
                v5 = v11.Y * (v8 * 0.84 + -0.42)
                v6 = -(v11.Z / 2 + 0.1) - math.sin(3.141592653589793 * v8) * 0.45
                v7 = 0.35 - math.sin(3.141592653589793 * v8) * 0.6
            else
                v8 = math.clamp(v4 / 0.72, 0, 1)
                v3 = v8 * v8 * (3 - v8 * 2)
                v5 = v11.Y * (0.42 - v3 * 0.84)
                v6 = -(v11.Z / 2 + 0.1)
                v7 = 0.35
                v14 = math.sin(3.141592653589793 * v3) * 0.035
            end

            v4 = v13 * CFrame.new(v2, v5, v6) * CFrame.Angles(v7, 0, 0)
            table.insert(u267, v15.blade)
            table.insert(u268, v4)

            handle = v15.handle
            v9 = v4 * CFrame.new(0, 0.12, -0.22)

            table.insert(u267, handle)
            table.insert(u268, v9)
        end

        v12 = math.max(v11.Y * v1, 0.05)
        v15.hide.Size = Vector3.new(v11.X, v12, v11.Z)
        hide_2 = v15.hide
        v3 = v13 * CFrame.new(0, (v11.Y - v12) / 2, v14)

        table.insert(u267, hide_2)
        table.insert(u268, v3)

        v14 = 1 - v1

        if v14 > 0.02 then
            v1 = v14 * 0.32 + 0.14
            v15.roll.Size = Vector3.new(v11.X * 0.98, v1, v1)
            roll_2 = v15.roll
            v3 = v13 * CFrame.new(0, v11.Y / 2 - v12, -v1 * 0.3)
                * CFrame.Angles(0, 0, 0)

            table.insert(u267, roll_2)
            table.insert(u268, v3)

            return
        end

        roll_3 = v15.roll
        v3 = v13 * CFrame.new(0, 0, 50000)

        table.insert(u267, roll_3)
        table.insert(u268, v3)

        return
    end

    v3 = math.clamp(((os.clock()) - v15.gone) / 0.5, 0, 1)
    v1 = 1 - v3 * v3 * (3 - v3 * 2)

    if v1 <= 0 then
        for i, j in u252 do
            v15[j]:Destroy()
        end

        tan_2[a4] = nil

        return
    end

    v10 = not v15.gone and v14 <= v12

    if v10 and v15.still then
        return
    end

    v15.still = v10

    if not v15.gone then
        v2 = math.clamp((v12 - 0.7) / (v14 - 0.7), 0, 1)
        v10 = v2 * v2 * (3 - v2 * 2)
    else
        v10 = 1
    end

    v15.hide.Color = u396:Lerp(u401, v10)
    v15.roll.Color = v15.hide.Color
    v10 = not v15.gone

    if v10 then
        v10 = false

        if v12 > 0.7 then
            v10 = v12 < v14
        end
    end

    v14 = 0

    if not v10 then
        v2 = v13 * CFrame.new(0, 0, 50000)
        table.insert(u267, v15.blade)
        table.insert(u268, v2)
        table.insert(u267, v15.handle)
        table.insert(u268, v2)
    else
        v2 = v12 - 0.7
        v3 = math.floor(v2 / 1.25)
        v4 = (v2 - v3 * 1.25) / 1.25

        if v3 ~= v15.stroke then
            v15.stroke = v3

            if (a1.dist or 0) < 90 then
                Sfx.at(Sfx.Scrape, v13.Position)
            end
        end

        v7 = {-1.05, 0, 1.05}
        v2 = v7[v3 % 3 + 1] * v11.X / 3.6

        if not (v4 < 0.72) then
            v9 = math.clamp((v4 - 0.72) / 0.28, 0, 1)
            v8 = v9 * v9 * (3 - v9 * 2)
            v5 = v11.Y * (v8 * 0.84 + -0.42)
            v6 = -(v11.Z / 2 + 0.1) - math.sin(3.141592653589793 * v8) * 0.45
            v7 = 0.35 - math.sin(3.141592653589793 * v8) * 0.6
        else
            v8 = math.clamp(v4 / 0.72, 0, 1)
            v3 = v8 * v8 * (3 - v8 * 2)
            v5 = v11.Y * (0.42 - v3 * 0.84)
            v6 = -(v11.Z / 2 + 0.1)
            v7 = 0.35
            v14 = math.sin(3.141592653589793 * v3) * 0.035
        end

        v4 = v13 * CFrame.new(v2, v5, v6) * CFrame.Angles(v7, 0, 0)
        table.insert(u267, v15.blade)
        table.insert(u268, v4)

        handle = v15.handle
        v9 = v4 * CFrame.new(0, 0.12, -0.22)

        table.insert(u267, handle)
        table.insert(u268, v9)
    end

    v12 = math.max(v11.Y * v1, 0.05)
    v15.hide.Size = Vector3.new(v11.X, v12, v11.Z)
    hide_2 = v15.hide
    v3 = v13 * CFrame.new(0, (v11.Y - v12) / 2, v14)

    table.insert(u267, hide_2)
    table.insert(u268, v3)

    v14 = 1 - v1

    if not (v14 > 0.02) then
        roll_3 = v15.roll
        v3 = v13 * CFrame.new(0, 0, 50000)

        table.insert(u267, roll_3)
        table.insert(u268, v3)

        return
    end

    v1 = v14 * 0.32 + 0.14
    v15.roll.Size = Vector3.new(v11.X * 0.98, v1, v1)
    roll_2 = v15.roll
    v3 = v13 * CFrame.new(0, v11.Y / 2 - v12, -v1 * 0.3)
        * CFrame.Angles(0, 0, 0)

    table.insert(u267, roll_2)
    table.insert(u268, v3)
end

local function v11(a1, a2, a3)
    -- Line: 1766
    -- upvalues: u419 (val), tanRack (val)
    -- types: a1: table, a2: number, a3: number
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in u419, v2, v3 do
        v1 = v4.named[j] and v4.named[j][1]

        if v1 and v4.off[v1] then
            tanRack(v4, v5, v1, j)
        end
    end
end

u297.TanningRack = v11
u297.HunterLodge = v11
local COREDRILL = BuildPlans.COREDRILL
local u427 = nil
local u428 = {}

local function ns(a1, a2) -- Line: 1804; types: a1: number, a2: number
    return NumberSequence.new({NumberSequenceKeypoint.new(0, a1), (NumberSequenceKeypoint.new(1, a2))})
end

local function fade(a1) -- Line: 1807; types: a1: number
    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.12, a1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
end

local function emitter(a1, a2) -- Line: 1810; types: a1: userdata, a2: table
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Enabled = false

    for i, j in a2 do
        ParticleEmitter[i] = j
    end

    ParticleEmitter.Parent = a1

    return ParticleEmitter
end

local function drillAt(a1, a2) -- Line: 1822; types: a1: string, a2: userdata
    local Attachment = Instance.new("Attachment")
    Attachment.Name = a1
    Attachment.Parent = workspace.Terrain
    Attachment.WorldCFrame = a2

    return Attachment
end

local function takeRider(a1) -- Line: 1830; upvalues: u428 (val), Items (val), u427 (ref); types: a1: string
    local v1, v2
    local v3 = u428[a1]
    local v4 = v3 and table.remove(v3)

    if not v4 then
        local BoundingBox_2
        v3 = Items.template(a1)

        if not v3 then
            return nil
        end

        v1 = v3:Clone()
        _, BoundingBox_2 = v1:GetBoundingBox()
        v2 = math.min(1, 1.9 / (math.max(BoundingBox_2.X, BoundingBox_2.Z, 0.1)))

        if v2 < 1 then
            v1:ScaleTo((v1:GetScale()) * v2)
        end

        local BoundingBox_3, BoundingBox_4 = v1:GetBoundingBox()
        local v5 = {
            model = v1,
            parts = {},
            offs = {},
            half = BoundingBox_4.Y / 2,
            key = a1,
        }

        for i, j in v1:GetDescendants() do
            if j:IsA("BasePart") then
                j.Anchored = true
                j.CanCollide = false
                j.CanQuery = false
                j.CanTouch = false

                table.insert(v5.parts, j)
                table.insert(v5.offs, (BoundingBox_3:ToObjectSpace(j.CFrame)))
            end
        end

        v4 = v5
    end

    v1 = u427

    if not v1 then
        local Folder = Instance.new("Folder")
        Folder.Name = "DrillRiders"
        Folder.Parent = workspace
        u427 = Folder
        v1 = Folder
    end

    v2 = v4
    v2.model.Parent = v1

    return v2
end

local function putRider(a1) -- Line: 1870; upvalues: u428 (val); types: a1: table
    a1.model.Parent = nil
    local v1 = u428[a1.key] or {}
    u428[a1.key] = v1

    table.insert(v1, a1)
end

local function endRide(a1) -- Line: 1876; upvalues: u428 (val); types: a1: table
    local ride = a1.ride

    if ride and ride.rider then
        local rider = ride.rider
        rider.model.Parent = nil
        local v1 = u428[rider.key] or {}
        u428[rider.key] = v1

        table.insert(v1, rider)
    end

    a1.ride = nil
end

local function drillHush(a1) -- Line: 1883; upvalues: u428 (val); types: a1: table
    local lamp, ride, rider, sound, v1

    if not a1.dust.Enabled and not a1.ride then
        if a1.sound and a1.sound.IsPlaying then
            a1.dust.Enabled = false
            a1.chips.Enabled = false
            lamp = a1.lamp

            if lamp then
                lamp.Enabled = false
            end

            sound = a1.sound

            if sound and sound.IsPlaying then
                sound:Stop()
            end

            ride = a1.ride

            if ride and ride.rider then
                rider = ride.rider
                rider.model.Parent = nil
                v1 = u428[rider.key] or {}
                u428[rider.key] = v1

                table.insert(v1, rider)
            end

            a1.ride = nil

            return
        end

        return
    end

    a1.dust.Enabled = false
    a1.chips.Enabled = false
    lamp = a1.lamp

    if lamp then
        lamp.Enabled = false
    end

    sound = a1.sound

    if sound and sound.IsPlaying then
        sound:Stop()
    end

    ride = a1.ride

    if ride and ride.rider then
        rider = ride.rider
        rider.model.Parent = nil
        v1 = u428[rider.key] or {}
        u428[rider.key] = v1

        table.insert(v1, rider)
    end

    a1.ride = nil
end

function u258(a1) -- Line: 1899; upvalues: u428 (val); types: a1: table
    local ride = a1.ride

    if ride and ride.rider then
        local rider = ride.rider
        rider.model.Parent = nil
        local v1 = u428[rider.key] or {}
        u428[rider.key] = v1

        table.insert(v1, rider)
    end

    a1.ride = nil
    a1.conn:Disconnect()

    for i, j in a1.atts do
        j:Destroy()
    end

    if a1.sound then
        a1.sound:Destroy()
    end

    if a1.lamp then
        a1.lamp:Destroy()
    end
end

local function drillFx(a1)
    -- Line: 1912
    -- upvalues: COREDRILL (val), ns (val), fade (val), u224 (val), BuildFX (val), u428 (val), takeRider (val)
    -- types: a1: table
    local Color, SpotLight, v1, v2, v3, v4, v5
    local drill = a1.drill

    if drill then
        return drill
    end

    local rubble = a1.named.rubble and a1.named.rubble[1]
    local u457 = (if not rubble then Color3.fromRGB(122, 106, 90) else rubble.Color):Lerp(Color3.fromRGB(200, 190, 176), 0.3)
    local UpVector = a1.base.UpVector
    local v6 = a1.base * CFrame.new(COREDRILL.bore)
    local u461 = Instance.new("Attachment")
    u461.Name = "DrillBore"
    u461.Parent = workspace.Terrain
    u461.WorldCFrame = v6
    local v7 = {
        Texture = "rbxassetid://104803743560120",
        LightInfluence = 0.8,
        Rate = 5,
        Drag = 1.2,
        Color = ColorSequence.new(u457),
        Size = ns(1.2, 4),
        Transparency = fade(0.55),
        Lifetime = NumberRange.new(1.6, 2.6),
        Speed = NumberRange.new(2, 5),
        SpreadAngle = Vector2.new(60, 60),
        Acceleration = UpVector * 0.8,
        RotSpeed = NumberRange.new(-25, 25),
    }
    local u463 = Instance.new("ParticleEmitter")
    u463.LightEmission = 0
    u463.Rotation = NumberRange.new(0, 360)
    u463.EmissionDirection = Enum.NormalId.Top
    u463.Enabled = false

    for i, j in v7 do
        u463[i] = j
    end

    u463.Parent = u461
    local v8 = {
        Texture = "rbxassetid://81052431935314",
        LightInfluence = 1,
        Rate = 3,
        Drag = 0.4,
        Color = ColorSequence.new(Color:Lerp(Color3.new(0, 0, 0), 0.25)),
        Size = ns(0.32, 0.22),
        Transparency = NumberSequence.new(0),
        Lifetime = NumberRange.new(0.6, 1.1),
        Speed = NumberRange.new(6, 11),
        SpreadAngle = Vector2.new(35, 35),
        Acceleration = UpVector * -35,
        RotSpeed = NumberRange.new(-400, 400),
    }
    local u464 = Instance.new("ParticleEmitter")
    u464.LightEmission = 0
    u464.Rotation = NumberRange.new(0, 360)
    u464.EmissionDirection = Enum.NormalId.Top
    u464.Enabled = false

    for k, n in v8 do
        u464[k] = n
    end

    u464.Parent = u461
    local v9 = {u461}
    v8 = {}
    local v10 = nil
    local v11 = nil

    for m, i5 in COREDRILL.vents, v10, v11 do
        v2 = "DrillVent" .. m
        v3 = a1.base * CFrame.new(i5)
        v1 = Instance.new("Attachment")
        v1.Name = v2
        v1.Parent = workspace.Terrain
        v1.WorldCFrame = v3

        table.insert(v9, v1)

        v5 = {
            Texture = "rbxassetid://104803743560120",
            LightInfluence = 0.6,
            Drag = 1.5,
            Color = ColorSequence.new(Color3.fromRGB(232, 236, 240)),
            Size = ns(0.6, 2.6),
            Transparency = fade(0.4),
            Lifetime = NumberRange.new(1, 1.6),
            Speed = NumberRange.new(3, 5),
            SpreadAngle = Vector2.new(12, 12),
            Acceleration = UpVector * 2,
            RotSpeed = NumberRange.new(-40, 40),
        }
        v4 = Instance.new("ParticleEmitter")
        v4.LightEmission = 0
        v4.Rotation = NumberRange.new(0, 360)
        v4.EmissionDirection = Enum.NormalId.Top
        v4.Enabled = false

        for i6, i7 in v5 do
            v4[i6] = i7
        end

        v4.Parent = v1
        table.insert(v8, v4)
    end

    v10 = a1.base * CFrame.new(COREDRILL.slots[1])
    local v12 = Instance.new("Attachment")
    v12.Name = "DrillTray"
    v12.Parent = workspace.Terrain
    v12.WorldCFrame = v10

    table.insert(v9, v12)

    v11 = {
        Texture = "rbxassetid://104803743560120",
        LightInfluence = 0.8,
        Drag = 2,
        Color = ColorSequence.new(u457),
        Size = ns(0.8, 2.4),
        Transparency = fade(0.5),
        Lifetime = NumberRange.new(0.8, 1.4),
        Speed = NumberRange.new(2, 4),
        SpreadAngle = Vector2.new(80, 80),
        RotSpeed = NumberRange.new(-30, 30),
    }
    v10 = Instance.new("ParticleEmitter")
    v10.LightEmission = 0
    v10.Rotation = NumberRange.new(0, 360)
    v10.EmissionDirection = Enum.NormalId.Top
    v10.Enabled = false

    for i8, i9 in v11 do
        v10[i8] = i9
    end

    v10.Parent = v12
    v11 = nil

    for i10, i11 in a1.named.DrillBeacon or {} do
        if i11.Material == Enum.Material.Neon then
            SpotLight = Instance.new("SpotLight")
            SpotLight.Face = Enum.NormalId.Back
            SpotLight.Angle = 50
            SpotLight.Range = 22
            SpotLight.Brightness = 3
            SpotLight.Color = i11.Color
            SpotLight.Shadows = false
            SpotLight.Enabled = false
            SpotLight.Parent = i11
            v11 = SpotLight
            break
        end
    end

    local v13 = {}

    for i12, i13 in a1.named.cell or {} do
        v13[i13] = i13.Color
    end

    local u284 = nil
    u284 = {
        ang = 0,
        spin = 0,
        still = false,
        stroke = 0,
        atts = v9,
        dust = u463,
        chips = u464,
        vents = v8,
        tray = v12,
        puff = v10,
        lamp = v11,
        tint = u457,
        cells = v13,
        conn = (a1.model:GetAttributeChangedSignal("Dig")):Connect(function()
            -- Line: 1974
            -- upvalues: a1 (val), u224 (upval), COREDRILL (upval), BuildFX (upval), u461 (val), UpVector (val)
            -- upvalues: u457 (val), u464 (val), u463 (val), u284 (ref), u428 (upval), takeRider (upval)
            local Attribute = a1.model:GetAttribute("Dig")
            local v1 = u224[a1.model]

            if v1 == a1 then
                v1 = a1.dist or (1 / 0)

                if not (v1 > 150) and type(Attribute) == "string" then
                    v1 = string.split(Attribute, "|")
                    local v2 = v1[1]
                    local v3 = tonumber(v1[2])
                    local v4 = tonumber(v1[3])

                    if v3 and v4 and COREDRILL.slots[v3] then
                        local v5 = workspace:GetServerTimeNow() - v4

                        if not (v5 > 2) then
                            BuildFX.hit("rock", u461.WorldPosition, UpVector, UpVector, u457, true)
                            u464:Emit(10)
                            u463:Emit(4)

                            v5 = u284
                            local ride = v5.ride

                            if ride and ride.rider then
                                local rider = ride.rider
                                rider.model.Parent = nil
                                local v6 = u428[rider.key] or {}
                                u428[rider.key] = v6

                                table.insert(v6, rider)
                            end

                            v5.ride = nil
                            u284.ride = {landed = false, rider = takeRider(v2), t0 = v4, slot = v3}
                        end
                    end
                end
            end
        end),
        last = workspace:GetServerTimeNow(),
        run = if a1.model:GetAttribute("Full") ~= true then 1 else 0,
    }
    a1.drill = u284

    return u284
end

local function rideFind(a1, a2, a3, a4)
    -- Line: 1999
    -- upvalues: u428 (val), COREDRILL (val), u267 (val), u268 (val), Sfx (val)
    -- types: a1: table, a2: table, a3: number, a4: userdata
    local ride = a2.ride
    local v1 = a3 - ride.t0
    local rider = ride.rider

    if rider then
        local v2

        if not (v1 > 2.3) then
            local v3
            v2 = COREDRILL.belt[1]
            local v4 = COREDRILL.belt[2]
            local Unit = (v4 - v2).Unit
            local v5 = Vector3.new(-Unit.Y, Unit.X, 0)
            local v6 = math.clamp((math.clamp(v1 / 2, 0, 1)) * 1.08 - 0.04, 0, 1)
            local v7 = v6 * v6 * (3 - v6 * 2)
            v6 = if not (v7 > 0) or not (v7 < 1) then
                0
            else
                math.abs((math.sin(v1 * 19))) * 0.07
            local v8 = v2 + (v4 - v2) * v7 + v5 * (rider.half + v6)
            v6 = a1.base * a4 * CFrame.fromMatrix(v8, Unit, v5)
                * CFrame.Angles(math.sin(v1 * 23) * 0.06, 0.5, math.sin(v1 * 17) * 0.05)

            for i, j in rider.parts do
                v3 = v6 * rider.offs[i]
                table.insert(u267, j)
                table.insert(u268, v3)
            end
        else
            rider.model.Parent = nil
            v2 = u428[rider.key] or {}
            u428[rider.key] = v2

            table.insert(v2, rider)

            ride.rider = nil
        end
    end

    if not ride.landed and v1 >= 2.55 then
        ride.landed = true
        local v9 = a1.base * CFrame.new(COREDRILL.slots[ride.slot])
        a2.tray.WorldCFrame = v9

        a2.puff:Emit(6)
        Sfx.at(Sfx.StoneStack, v9.Position)
    end

    if ride.landed and not ride.rider then
        a2.ride = nil
    end
end

function u297.CoreDrill(a1, a2, a3)
    -- Line: 2031
    -- upvalues: drillFx (val), u428 (val), Sfx (val), rideFind (val), COREDRILL (val), u267 (val), u268 (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = a1.dist or 0

    if not (v7 <= 150) then
        if a3 < a1.next then
            return
        end

        a1.next = a3 + 0.1
    end

    local v8 = drillFx(a1)
    local v9 = math.clamp(a3 - v8.last, 0, 0.25)
    v8.last = a3
    local run = v8.run
    local v10 = (if a1.model:GetAttribute("Full") ~= true then 1 else 0) - run
    v8.run = if not ((math.abs(v10)) < 0.002) then
        run + v10 * (1 - math.exp(v9 * -0.8))
    else
        v6
    local run_2 = v8.run
    local v11 = v5 and run_2 > 0.3

    if v8.dust.Enabled ~= v11 then
        v8.dust.Enabled = v11
        v8.chips.Enabled = v11

        if v8.lamp then
            v8.lamp.Enabled = v11
        end
    end

    if not v5 and v8.ride then
        local ride = v8.ride

        if ride and ride.rider then
            local rider = ride.rider
            rider.model.Parent = nil
            v1 = u428[rider.key] or {}
            u428[rider.key] = v1

            table.insert(v1, rider)
        end

        v8.ride = nil
    end

    v6 = false

    if v7 <= 60 then
        v6 = run_2 > 0.05
    end

    local sound = v8.sound

    if v6 and not sound then
        local DrillHead = a1.named.DrillHead and a1.named.DrillHead[1]

        if DrillHead then
            v8.sound = (Sfx.loop(Sfx.DrillLoop, DrillHead, 45))
        end
    end

    if sound then
        if v6 then
            v10 = Sfx.DrillLoop.volume * run_2

            if 0.01 < (math.abs(sound.Volume - v10)) then
                sound.Volume = v10
                sound.PlaybackSpeed = run_2 * 0.45 + 0.55
            end

            if not sound.IsPlaying then
                sound:Play()
            end
        elseif sound.IsPlaying then
            sound:Stop()
        end
    end

    local identity = if not v5 or not (run_2 > 0) then
        CFrame.identity
    else
        CFrame.new(0.035 * run_2 * math.sin(a3 * 41), 0, 0.035 * run_2 * math.sin(a3 * 37 + 1.3))

    if v8.ride then
        rideFind(a1, v8, a3, identity)
    end

    if run_2 <= 0 and v8.still then
        return
    end

    v8.still = run_2 <= 0
    v7 = a3 / 3.4 + a1.seed
    v10 = v7 % 1

    if not (v10 < 0.8) then
        local v12 = math.clamp((v10 - 0.8) / 0.2, 0, 1)
        v1 = 1 - v12 * v12 * (3 - v12 * 2)
    else
        v2 = math.clamp(v10 / 0.8, 0, 1)
        v1 = v2 * v2 * (3 - v2 * 2)
    end

    v2 = math.floor(v7)

    if v10 >= 0.8 and v2 ~= v8.stroke then
        v8.stroke = v2

        if v11 then
            for i, j in v8.vents do
                j:Emit(3)
            end
        end
    end

    v8.ang = (v8.ang + 2.6 * run_2 * v9) % 6.283185307179586
    v8.spin = (v8.spin + 4.2 * run_2 * v9) % 6.283185307179586
    v2 = a1.base * identity
    v10 = v2 * CFrame.new(0, -0.45 * v1 * run_2, 0)
    v1 = v10 * CFrame.Angles(0, v8.ang, 0)
    local beacon = COREDRILL.beacon
    v11 = v2 * CFrame.new(beacon) * CFrame.Angles(0, v8.spin, 0)
        * CFrame.new(-beacon)

    for k, n in a1.named.DrillBit or {} do
        v6 = a1.off[n]

        if v6 then
            v3 = v1 * v6
            table.insert(u267, n)
            table.insert(u268, v3)
        end
    end

    for m, i5 in a1.named.DrillHead or {} do
        v1 = a1.off[i5]

        if v1 then
            v3 = v10 * v1
            table.insert(u267, i5)
            table.insert(u268, v3)
        end
    end

    for i6, i7 in a1.named.DrillBeacon or {} do
        v10 = a1.off[i7]

        if v10 then
            v3 = v11 * v10
            table.insert(u267, i7)
            table.insert(u268, v3)
        end
    end

    if v5 then
        for i8, i9 in a1.named.DrillTower or {} do
            v11 = a1.off[i9]

            if v11 then
                v3 = v2 * v11
                table.insert(u267, i9)
                table.insert(u268, v3)
            end
        end
    elseif v8.still then
        for i10, i11 in a1.named.DrillTower or {} do
            v11 = a1.off[i11]

            if v11 then
                v3 = v2 * v11
                table.insert(u267, i11)
                table.insert(u268, v3)
            end
        end
    end

    v2 = (math.sin(a3 * 2.4) * 0.25 + 0.4) * run_2 + 0.35
    local v13 = Color3.new(0, 0, 0)

    for i12, i13 in v8.cells do
        v4 = 1 - (math.min(v2, 1))
        i12.Color = i13:Lerp(v13, v4)
    end
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 2143
    -- upvalues: u224 (val), u267 (val), u268 (val), untrack (val), u273 (ref), u223 (val), drillHush (val), u297 (val)
    local Magnitude, v1

    if next(u224) == nil then
        return
    end

    local Position = workspace.CurrentCamera.CFrame.Position
    local ServerTimeNow = workspace:GetServerTimeNow()

    table.clear(u267)
    table.clear(u268)

    local v2 = nil
    local v3 = nil

    for i, j in u224, v2, v3 do
        if i.Parent then
            Magnitude = (j.base.Position - Position).Magnitude

            if u273 == i or not ((u223[j.plan] or 220) < Magnitude) then
                j.dist = Magnitude
                v1 = u297[j.plan]

                if v1 then
                    v1(j, a1, ServerTimeNow)
                end
            elseif j.drill then
                drillHush(j.drill)
            end
        else
            untrack(i)
        end
    end

    if #u267 > 0 then
        workspace:BulkMoveTo(u267, u268, Enum.BulkMoveMode.FireCFrameChanged)
    end
end)

local u447 = nil
local u448 = nil

Work.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 2177
    -- upvalues: startPulling (val), u273 (ref), u274 (ref), Keybinds (val), MobileButtons (val), u447 (ref), u448 (ref)
    -- upvalues: Sfx (val)
    -- types: a1: string
    if a1 == "toast" then
        local ShowToast = _G.ShowToast

        if not ShowToast then
            return
        end

        ShowToast(a2)

        return
    end

    if a1 == "pull" then
        startPulling(a2)
        return
    end

    if a1 == "letgo" then
        u273 = nil
        u274 = nil

        Keybinds.unbind("WagonLetGo")
        MobileButtons.unregister("wagon_letgo")

        return
    end

    if a1 == "outfit" then
        local OpenOutfit = _G.OpenOutfit

        if not OpenOutfit then
            return
        end

        OpenOutfit(a2 == true)

        return
    end

    if a1 == "signEdit" then
        u447(a2, a3)
        return
    end

    if a1 == "statuePick" then
        u448(a2)
        return
    end

    if a1 == "sfx" then
        local v1 = Sfx[a2]

        if type(a2) == "string" and type(v1) == "table" and typeof(a3) == "Vector3" then
            Sfx.at(v1, a3)
        end
    end
end)

LocalPlayer.CharacterRemoving:Connect(function()
    -- Line: 441
    -- upvalues: u273 (ref), u274 (ref), Keybinds (val), MobileButtons (val)
    u273 = nil
    u274 = nil

    Keybinds.unbind("WagonLetGo")
    MobileButtons.unregister("wagon_letgo")
end)

local u463 = Color3.new(1, 1, 1)
local u468 = Color3.fromRGB(8, 8, 10)

local function v12(a1) -- Line: 2205
    return Font.new("rbxasset://fonts/families/Montserrat.json", a1)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SignWrite"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 35
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.Size = UDim2.fromOffset(460, 306)
Frame.BackgroundColor3 = u468
Frame.BackgroundTransparency = 0.12
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
local v13 = Instance.new("UICorner", Frame)
v13.CornerRadius = UDim.new(0, 4)
v13 = Instance.new("UIStroke")
v13.Color = u463
v13.Transparency = 0.78
v13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v13.Parent = Frame
v13 = Instance.new("TextLabel")
v13.BackgroundTransparency = 1
v13.Position = UDim2.fromOffset(28, 20)
v13.Size = UDim2.fromOffset(400, 24)
local v14 = Enum.FontWeight.SemiBold
v13.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", v14)
v13.Text = "W H A T   S H O U L D   I T   S A Y ?"
v13.TextColor3 = u463
v13.TextSize = 15
v13.TextXAlignment = Enum.TextXAlignment.Left
v13.Parent = Frame
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Position = UDim2.fromOffset(28, 54)
ScrollingFrame.Size = UDim2.fromOffset(404, 180)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.Selectable = false
ScrollingFrame.Parent = Frame
v14 = Instance.new("UIPadding")
local v15 = UDim.new(0, 2)
local v16 = UDim.new(0, 2)
local v17 = UDim.new(0, 2)
local v18 = UDim.new(0, 2)
v14.PaddingLeft = v15
v14.PaddingTop = v16
v14.PaddingRight = v17
v14.PaddingBottom = v18
v14.Parent = ScrollingFrame
v14 = Instance.new("UIGridLayout")
v14.CellSize = UDim2.fromOffset(192, 44)
v14.CellPadding = UDim2.fromOffset(6, 6)
v14.SortOrder = Enum.SortOrder.LayoutOrder
v14.Parent = ScrollingFrame

function v14(a1, a2, a3)
    -- Line: 2259
    -- upvalues: u463 (val), u468 (val), Frame (val)
    -- types: a1: string, a2: number, a3: boolean
    local TextButton = Instance.new("TextButton")
    TextButton.AutoButtonColor = false
    TextButton.Position = UDim2.fromOffset(a2, 132)
    TextButton.Size = UDim2.fromOffset(120, 38)
    TextButton.BackgroundColor3 = u463
    TextButton.BackgroundTransparency = if not a3 then 1 else 0
    local SemiBold = Enum.FontWeight.SemiBold
    TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", SemiBold)
    TextButton.Text = a1
    TextButton.TextColor3 = if not a3 then u463 else u468
    TextButton.TextSize = 13
    TextButton.Parent = Frame
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 2)

    if not a3 then
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = u463
        UIStroke.Transparency = 0.6
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Parent = TextButton
    end

    return TextButton
end

v15 = v14("C L O S E", 312, false)
v15.Position = UDim2.fromOffset(312, 244)
v15.Size = UDim2.fromOffset(120, 44)
local u596 = nil
local GamepadUI = require(Shared:WaitForChild("GamepadUI"))

local function closeSign() -- Line: 2286; upvalues: ScreenGui (val), u596 (ref), GamepadUI (val)
    ScreenGui.Enabled = false
    u596 = nil

    GamepadUI.close("sign")
end

local u604 = {}

function u447(a1, a2)
    -- Line: 2293
    -- upvalues: u596 (ref), u604 (val), Shared (val), u463 (val), ScrollingFrame (val), Work (val), ScreenGui (val)
    -- upvalues: GamepadUI (val), u468 (val), Frame (val), closeSign (val)
    -- types: a1: number, a2: string
    local v1, v2
    u596 = a1

    if #u604 == 0 then
        local Medium, TextButton

        for i, j in (require(Shared:WaitForChild("SignWords"))) do
            TextButton = Instance.new("TextButton")
            TextButton.AutoButtonColor = true
            TextButton.LayoutOrder = i
            TextButton.BackgroundColor3 = u463
            Medium = Enum.FontWeight.Medium
            TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
            TextButton.Text = j
            TextButton.TextSize = 14
            TextButton.Parent = ScrollingFrame
            v1 = Instance.new("UICorner", TextButton)
            v1.CornerRadius = UDim.new(0, 2)

            TextButton.Activated:Connect(function()
                -- Line: 2306
                -- upvalues: u596 (upval), Work (upval), i (val), ScreenGui (upval), GamepadUI (upval)
                if u596 then
                    Work:FireServer("sign", u596, i)
                end

                ScreenGui.Enabled = false
                u596 = nil

                GamepadUI.close("sign")
            end)

            u604[i] = TextButton
        end
    end

    local v3 = u604[1]
    local v4 = nil
    local v5 = nil

    for k, n in u604, v4, v5 do
        v2 = if not (n.Text == a2) then 0.9 else 0
        n.BackgroundTransparency = v2
        n.TextColor3 = if not v1 then u463 else u468

        if v1 then
            v3 = n
        end
    end

    ScreenGui.Enabled = true
    ScrollingFrame.CanvasPosition = Vector2.new(0, math.max(0, (math.floor((v3.LayoutOrder - 1) / 2)) - 1) * 50)

    GamepadUI.open("sign", Frame, v3, nil, closeSign)
end

v15.Activated:Connect(closeSign)

local u614 = Instance.new("ScreenGui")
u614.Name = "StatuePick"
u614.ResetOnSpawn = false
u614.IgnoreGuiInset = true
u614.DisplayOrder = 35
u614.Enabled = false
u614.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u626 = Frame:Clone()

for i6, i7 in u626:GetChildren() do
    if not i7:IsA("UICorner") and not i7:IsA("UIStroke") then
        i7:Destroy()
    end
end

u626.Size = UDim2.fromOffset(400, 330)
u626.Parent = u614
local v19 = v13:Clone()
v19.Size = UDim2.fromOffset(340, 24)
v19.Text = "W H O   S H O U L D   I T   S H O W ?"
v19.Parent = u626
local ScrollingFrame_2 = Instance.new("ScrollingFrame")
ScrollingFrame_2.Position = UDim2.fromOffset(28, 58)
ScrollingFrame_2.Size = UDim2.fromOffset(344, 200)
ScrollingFrame_2.BackgroundTransparency = 1
ScrollingFrame_2.BorderSizePixel = 0
ScrollingFrame_2.ScrollBarThickness = 4
ScrollingFrame_2.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame_2.CanvasSize = UDim2.new()
ScrollingFrame_2.Selectable = false
ScrollingFrame_2.Parent = u626
v13 = Instance.new("UIPadding")
local v20 = UDim.new(0, 2)
local v21 = UDim.new(0, 2)
local v22 = UDim.new(0, 2)
v13.PaddingLeft = v20
v13.PaddingTop = v21
v13.PaddingRight = v22
v13.Parent = ScrollingFrame_2
v20 = Instance.new("UIListLayout")
v20.Padding = UDim.new(0, 6)
v20.Parent = ScrollingFrame_2
v20 = v14("C L O S E", 252, false)
v20.Position = UDim2.fromOffset(252, 274)
v20.Parent = u626
local u705 = nil

local function closePick() -- Line: 2370; upvalues: u614 (val), u705 (ref), GamepadUI (val)
    u614.Enabled = false
    u705 = nil

    GamepadUI.close("statue")
end

v20.Activated:Connect(closePick)

function u448(a1)
    -- Line: 2376
    -- upvalues: u705 (ref), ScrollingFrame_2 (val), Players (val), LocalPlayer (val), u463 (val), Names (val)
    -- upvalues: Work (val), u614 (val), GamepadUI (val), u626 (val), closePick (val)
    -- types: a1: number
    local Medium, TextButton, v1
    u705 = a1

    for i, j in ScrollingFrame_2:GetChildren() do
        if j:IsA("TextButton") then
            j:Destroy()
        end
    end

    for k, n in Players:GetPlayers() do
        if (n:GetAttribute("Nation")) == LocalPlayer:GetAttribute("Nation") then
            TextButton = Instance.new("TextButton")
            TextButton.AutoButtonColor = true
            TextButton.Size = UDim2.new(1, -8, 0, 36)
            TextButton.BackgroundColor3 = u463
            TextButton.BackgroundTransparency = 0.9
            Medium = Enum.FontWeight.Medium
            TextButton.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Medium)
            TextButton.Text = Names.of(n)
            TextButton.TextColor3 = u463
            TextButton.TextSize = 15
            TextButton.Parent = ScrollingFrame_2
            v1 = Instance.new("UICorner", TextButton)
            v1.CornerRadius = UDim.new(0, 2)

            TextButton.Activated:Connect(function()
                -- Line: 2396
                -- upvalues: u705 (upval), Work (upval), n (val), u614 (upval), GamepadUI (upval)
                if u705 then
                    Work:FireServer("statue", u705, n.UserId)
                end

                u614.Enabled = false
                u705 = nil

                GamepadUI.close("statue")
            end)
        end
    end

    u614.Enabled = true
    GamepadUI.open("statue", u626, nil, nil, closePick)
end

v20 = Instance.new("BindableFunction")
v20.Name = "Test"
v20.Parent = ScreenGui

function v20.OnInvoke(a1, a2) -- Line: 2412; upvalues: u274 (ref), Work (val), u596 (ref); types: a1: string
    if a1 == "pulling" then
        return u274
    end

    if a1 == "sign" then
        Work:FireServer("sign", u596 or a2, 1)
    end

    return nil
end