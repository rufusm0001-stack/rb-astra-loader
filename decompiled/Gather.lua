-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Gather
-- Decompile time: 124.43 ms

local fitBar, u287, v1, v2, v3, v4
game:GetService("ContextActionService")

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local v5 = ReplicatedStorage:WaitForChild("Shared")
local UIStyle = require(v5:WaitForChild("UIStyle"))
local Keybinds = require(v5:WaitForChild("Keybinds"))
local PlanetNodes = require(v5:WaitForChild("PlanetNodes"))
local BuildFX = require(v5:WaitForChild("BuildFX"))
local Sfx = require(v5:WaitForChild("Sfx"))
local Planet = require(v5:WaitForChild("Planet"))
local PlanetShape = require(v5:WaitForChild("PlanetShape"))
local Combat = require(v5:WaitForChild("Combat"))
local Items = require(v5:WaitForChild("Items"))
local Traits = require(v5:WaitForChild("Traits"))
local Gather = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Gather")
local LocalPlayer = Players.LocalPlayer
local u108 = nil
local CurrentCamera = workspace.CurrentCamera
local u114 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
local v6 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)

local function mouseWords(a1) -- Line: 66; upvalues: Keybinds (val); types: a1: string
    if not Keybinds.isDefault("aim") then
        a1 = string.gsub(a1, "right click", Keybinds.label("aim"))
    end

    if not Keybinds.isDefault("attack") then
        a1 = string.gsub(
            string.gsub(a1, "left click", Keybinds.label("attack")),
            "([Cc])lick to",
            function(a1) -- Line: 72; upvalues: Keybinds (upval); types: a1: string
                return (if a1 ~= "C" then "press " else "Press ") .. (Keybinds.label("attack")) .. " to"
            end
        )
    end

    return a1
end

local function v7(a1) -- Line: 78; upvalues: mouseWords (val); types: a1: string
    local ShowToast = _G.ShowToast

    if ShowToast then
        ShowToast((mouseWords(a1)))
    end
end

local function v8() -- Line: 85; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local u123 = {}
local u124 = {}

local function hitColor(a1) -- Line: 96
    if a1.node.kind == "tree" then
        local Y

        for i, j in a1.parts do
            Y = j.size.Y

            if math.max(j.size.X, j.size.Z) * 2 < Y then
                return j.color
            end
        end
    end

    return a1.parts[1].color
end

local function hitFx(a1, a2)
    -- Line: 107
    -- upvalues: PlanetNodes (val), u124 (val), CurrentCamera (val), u123 (val), BuildFX (val), hitColor (val)
    -- types: a1: number, a2: vector?
    local u4 = PlanetNodes.live[a1]

    if not u4 then
        return
    end

    local node = u4.node
    u124[a1] = (u124[a1] or 0) + 1
    local u12 = u124[a1]

    for i, j in u4.parts do
        j.part.Color = Color3.new(1, 1, 1)
    end

    task.delay(
        0.09,
        function() -- Line: 118; upvalues: u124 (upval), a1 (val), u12 (val), PlanetNodes (upval), u4 (val)
            if u124[a1] ~= u12 then
                return
            end

            u124[a1] = nil

            if PlanetNodes.live[a1] ~= u4 then
                return
            end

            for i, j in u4.parts do
                j.part.Color = j.color
            end
        end
    )

    if 300 < (node.cf.Position - CurrentCamera.CFrame.Position).Magnitude then
        return
    end

    local UpVector = node.cf.UpVector
    local LookVector = if not a2 then node.cf.LookVector else node.cf.Position - a2
    local v1 = LookVector - UpVector * LookVector:Dot(UpVector)
    local Unit = if not (0.05 < v1.Magnitude) then node.cf.LookVector else v1.Unit
    u123[a1] = {
        live = u4,
        t0 = os.clock(),
        axis = UpVector:Cross(Unit).Unit,
        kind = node.kind,
    }
    local v2 = node.cf.Position + UpVector * PlanetNodes.HIT_HEIGHT
        - Unit * math.min(PlanetNodes.reach(node), 4)

    BuildFX.hit(node.kind, v2, UpVector, -Unit, (hitColor(u4)))

    local TraitGather = _G.TraitGather

    if TraitGather then
        TraitGather(a2, v2, -Unit, (hitColor(u4)))
    end
end

local Sound = Instance.new("Sound")
Sound.Volume = 1.2
Sound.Parent = CurrentCamera
local u131 = {
    tree = {{9120813044, 4.7}, {9120813307, 5.4}},
    rock = {{9118630399, 1.6}, {9118628374, 1.2}},
    ore = {{9118630399, 1.6}, {9118628374, 1.2}},
    crystal = {{9114864974, 0.75}, {9114865174, 1.3}},
}
local Sound_2 = Instance.new("Sound")
Sound_2.Volume = 2
Sound_2.PlaybackRegionsEnabled = true
Sound_2.PlaybackRegion = NumberRange.new(0, 0.4)
Sound_2.Parent = CurrentCamera

local function thump(a1, a2)
    -- Line: 168
    -- upvalues: u131 (val), Sfx (val), Sound_2 (val), Combat (val), Sound (val)
    -- types: a1: string, a2: boolean
    local v1 = u131[a1]

    if v1 then
        local v2 = Sfx.pick(v1)
        local v3 = v2[1]
        Sound_2.SoundId = "rbxassetid://" .. v3

        Sfx.varyOn(Sound_2, v3, if not a2 then 1.02 else 0.75, v2[2])

        Sound_2.TimePosition = 0
        Sound_2:Play()
    end

    local hit = Combat.Sfx.hit
    local heavy = if not a2 then Sfx.pick(hit) else Combat.Sfx.heavy
    Sound.SoundId = "rbxassetid://" .. heavy

    Sfx.varyOn(Sound, heavy, if not a2 then 0.775 else 0.8, if not v1 then 1.2 else if a2 then 1.2 else 0.6)
    Sound:Play()
end

local v9 = Color3.fromRGB(255, 236, 200)
local u175 = {0.6, 0.42, 0.24, 0.1}
local Folder = Instance.new("Folder")
Folder.Name = "Cracks"
Folder.Parent = workspace
local u185 = {}
local u186 = {}
local u188 = RaycastParams.new()
u188.FilterType = Enum.RaycastFilterType.Include

local function v10() -- Line: 204; upvalues: u186 (val)
    local v1 = table.remove(u186)

    if v1 then
        return v1
    end

    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    return Part
end

local function clearCracks(a1) -- Line: 220; upvalues: u185 (val), u186 (val); types: a1: number
    local v1 = u185[a1]

    if not v1 then
        return
    end

    for i, j in v1.segs do
        j.part.Parent = nil
        j.core.Parent = nil

        table.insert(u186, j.part)
        table.insert(u186, j.core)
    end

    u185[a1] = nil
end

local function crackCount(a1) -- Line: 234; upvalues: u185 (val), PlanetNodes (val); types: a1: number
    local v1 = u185[a1]

    if v1 and v1.live == PlanetNodes.live[a1] and not v1.dying then
        return v1.n
    end

    return 0
end

local u193 = {}
u193[1] = (Vector3.new(1, 0, 0))
u193[2] = (Vector3.new(0, 1, 0))
u193[3] = (Vector3.new(0, 0, 1))

local function v11(a1, a2) -- Line: 240; types: a1: vector, a2: number
    if a2 == 1 then
        return a1.X
    end

    if a2 == 2 then
        return a1.Y
    end

    return a1.Z
end

local function addCrack(a1, a2)
    -- Line: 245
    -- upvalues: PlanetNodes (val), u185 (val), clearCracks (val), u188 (val), u186 (val), Folder (val), u193 (val)
    -- types: a1: number, a2: vector?
    local turned, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = PlanetNodes.live[a1]

    if not v11 then
        return
    end

    local v12 = u185[a1]

    if not v12 or v12.live ~= v11 or v12.dying then
        clearCracks(a1)

        u185[a1] = {
            n = 0,
            dirty = 0,
            origin = Vector3.new(0, 0, 0),
            live = v11,
            segs = {},
        }
    end

    local u644 = v12
    u644.n = u644.n + 1
    local node = v11.node
    local UpVector = node.cf.UpVector
    local LookVector = if not a2 then node.cf.LookVector else a2 - node.cf.Position
    local v13 = LookVector - UpVector * LookVector:Dot(UpVector)
    local Unit = if not (0.05 < v13.Magnitude) then node.cf.LookVector else v13.Unit
    local v14 = (CFrame.fromAxisAngle(UpVector, (math.random() - 0.5) * 1.1)):VectorToWorldSpace(Unit)
    v13 = node.cf.Position
        + UpVector * (PlanetNodes.HIT_HEIGHT + (math.random() - 0.35) * 2.4)
    local v15 = {}

    for i, j in v11.parts do
        if j.part.CanQuery then
            table.insert(v15, j.part)
        end
    end

    if #v15 == 0 then
        return
    end

    u188.FilterDescendantsInstances = v15
    v15 = v13 + v14 * (PlanetNodes.reach(node) + 12)
    v14 = workspace:Raycast(v15, v13 - v15, u188)

    if not v14 then
        return
    end

    local Instance_2 = v14.Instance
    local CFrame_2 = Instance_2.CFrame
    local Color = Instance_2.Color
    local kind = "block"

    for k, n in v11.parts do
        if n.part == Instance_2 then
            CFrame_2 = n.cf
            Color = n.color
            kind = n.kind
        end
    end

    if kind ~= "block" and kind ~= "cyl" then
        return
    end

    local u132 = Color:Lerp(Color3.new(0, 0, 0), 0.62)
    local u141 = Color:Lerp(Color3.new(1, 1, 1), 0.38)
    local Material = Instance_2.Material
    local Size = Instance_2.Size
    local v16 = Instance_2.CFrame:PointToObjectSpace(v14.Position)
    local u157 = if node.kind ~= "tree" then 1.5 else 1
    local u664 = os.clock()
    local u684 = 0

    local function emit(a1, a2, a3, a4)
        -- Line: 307
        -- upvalues: u186 (upval), CFrame_2 (ref), u157 (val), u664 (val), u684 (ref), u141 (val), u132 (val)
        -- upvalues: Material (val), Folder (upval), u644 (val)
        -- types: a1: vector, a2: vector, a3: vector, a4: number
        local v1
        local Magnitude = (a2 - a1).Magnitude

        if Magnitude < 0.12 then
            return
        end

        local v2 = {}
        local v3 = table.remove(u186)

        if not v3 then
            local Part = Instance.new("Part")
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
            Part.CastShadow = false
            Part.TopSurface = Enum.SurfaceType.Smooth
            Part.BottomSurface = Enum.SurfaceType.Smooth
            v1 = Part
        else
            v1 = v3
        end

        v2.part = v1
        v3 = table.remove(u186)

        if not v3 then
            local Part_2 = Instance.new("Part")
            Part_2.Anchored = true
            Part_2.CanCollide = false
            Part_2.CanTouch = false
            Part_2.CanQuery = false
            Part_2.CastShadow = false
            Part_2.TopSurface = Enum.SurfaceType.Smooth
            Part_2.BottomSurface = Enum.SurfaceType.Smooth
            v1 = Part_2
        else
            v1 = v3
        end

        v2.core = v1
        v2.rest = CFrame_2
            * CFrame.fromMatrix((a1 + a2) / 2 + a3 * 0.02, (a2 - a1) / Magnitude, a3)
        v2.len = Magnitude
        v2.width = a4 * u157
        v2.t0 = u664 + u684 * 0.07
        v2.light = u141
        u684 = u684 + 1
        v2.part.Color = u132
        v2.part.Material = Material
        v2.core.Material = Material
        v2.part.Size = Vector3.new(0.01, 0.05, v2.width)
        v2.core.Size = Vector3.new(0.01, 0.06, v2.width * 0.4)
        v2.part.CFrame = v2.rest
        v2.core.CFrame = v2.rest
        v2.part.Parent = Folder
        v2.core.Parent = Folder

        table.insert(u644.segs, v2)
    end

    local function wander() -- Line: 333
        return (if not (math.random() < 0.5) then 1 else -1) * (0.35 + math.random() * 0.5)
    end

    if kind == "cyl" then
        local u183 = math.min(Size.Y, Size.Z) / 2
        v4 = math.abs(v16.X)

        if Size.X / 2 - 0.05 < v4 then
            return
        end

        local u194 = math.atan2(v16.Z, v16.Y)
        local u197 = Size.X / 2 - 0.12
        local u198 = u183 * 2.2

        local function at(a1, a2) -- Line: 348; upvalues: u194 (val), u183 (val); types: a1: number, a2: number
            local v1 = u194 + a2 / u183
            local v2 = Vector3.new(0, math.cos(v1), (math.sin(v1)))

            return (Vector3.new(a1, 0, 0)) + v2 * u183, v2
        end

        function v1(a1, a2, a3)
            -- Line: 354
            -- upvalues: u197 (val), u198 (val), u157 (val), u194 (val), u183 (val), emit (val)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = {}
            local v10 = math.clamp(a1.p.X, -u197, u197)
            local v11 = math.clamp(a1.p.Y, -u198, u198)
            local v12 = math.atan2(a1.d.Y, a1.d.X)

            for i = 1, a2 do
                v1 = (0.45 + math.random() * 0.5) * u157
                v2 = math.clamp(v10 + math.cos(v12) * v1, -u197, u197)
                v3 = math.clamp(v11 + math.sin(v12) * v1, -u198, u198)
                v4 = u194 + v11 / u183
                v5 = Vector3.new(0, math.cos(v4), (math.sin(v4)))
                v1 = (Vector3.new(v10, 0, 0)) + v5 * u183

                for j = 1, 3 do
                    v6 = v10 + (v2 - v10) * j / 3
                    v7 = u194 + (v11 + (v3 - v11) * j / 3) / u183
                    v8 = Vector3.new(0, math.cos(v7), (math.sin(v7)))
                    v5 = (Vector3.new(v6, 0, 0)) + v8 * u183

                    emit(v1, v5, v8, a3)

                    v1 = v5
                end

                table.insert(
                    v9,
                    {
                        n = Vector3.new(0, 0, 0),
                        p = Vector3.new(v2, v3, 0),
                        d = Vector3.new(math.cos(v12), math.sin(v12), 0),
                    }
                )

                v12 = v12
                    + (if not (math.random() < 0.5) then 1 else -1)
                        * (0.35 + math.random() * 0.5)
            end

            return v9
        end

        v2 = {
            n = Vector3.new(0, 0, 0),
            d = Vector3.new(1, 0, 0),
            p = Vector3.new(v16.X, 0, 0),
        }
        v7 = math.clamp(v16.X, -u197, u197)
        v8 = u194 + 0 / u183
        v9 = Vector3.new(0, math.cos(v8), (math.sin(v8)))
        v10 = Vector3.new(v7, 0, 0)
        u644.origin = CFrame_2 * (v10 + v9 * u183)

        function turned(a1, a2) -- Line: 452; types: a1: table, a2: number
            if a1.n ~= Vector3.new(0, 0, 0) then
                return {
                    p = a1.p,
                    n = a1.n,
                    d = (a1.d * math.cos(a2) + (a1.n:Cross(a1.d)) * math.sin(a2)).Unit,
                }
            end

            local v1 = math.atan2(a1.d.Y, a1.d.X) + a2

            return {
                p = a1.p,
                n = a1.n,
                d = Vector3.new(math.cos(v1), math.sin(v1), 0),
            }
        end

        v3 = {
            v1(turned(v2, (math.random() - 0.5) * 0.6), 4, 0.2),
            (v1(turned(v2, 3.141592653589793 + (math.random() - 0.5) * 0.6), 3, 0.18)),
        }
        v4 = nil
        v5 = nil

        for i6, i7 in v3, v4, v5 do
            v6 = #i7
            v2 = i7[math.min(v6, 2)]

            if v2 and math.random() < 0.85 then
                v1(turned(v2, (if not (math.random() < 0.5) then 1 else -1) * (0.9 + math.random() * 0.5)), 3, 0.12)
            end
        end

        u644.dirty = u664 + u684 * 0.07 + 0.05

        return
    end

    local u233 = Size / 2
    v4 = Instance_2.CFrame:VectorToObjectSpace(v14.Normal)
    local v17 = math.abs(v4.X)

    if not (math.abs(v4.Y) <= v17) then
        v17 = math.abs(v4.Y)
        v5 = if not (math.abs(v4.Z) <= v17) then 3 else 2
    else
        v17 = math.abs(v4.X)

        if not (math.abs(v4.Z) <= v17) then
            v17 = math.abs(v4.Y)
            v5 = if not (math.abs(v4.Z) <= v17) then 3 else 2
        else
            v5 = 1
        end
    end

    local X_6 = if v5 ~= 1 then if v5 ~= 2 then v4.Z else v4.Y else v4.X
    v17 = if not (X_6 >= 0) then -1 else 1
    local v18 = if v5 ~= 1 then 1 else 2
    local v19 = if v5 ~= 3 then 3 else 2
    local X_7 = if v18 ~= 1 then if v18 ~= 2 then u233.Z else u233.Y else u233.X

    if not (X_7 < 0.27) then
        local X_8 = if v19 ~= 1 then if v19 ~= 2 then u233.Z else u233.Y else u233.X

        if not (X_8 < 0.27) then
            local v20
            v4 = u193[v5] * v17
            v9 = u193[v5] * v17
            local X_9 = if v5 ~= 1 then if v5 ~= 2 then u233.Z else u233.Y else u233.X
            v8 = v9 * X_9
            v10 = u193[v18]
            local X_10 = if v18 ~= 1 then if v18 ~= 2 then v16.Z else v16.Y else v16.X
            local X_11 = if v18 ~= 1 then if v18 ~= 2 then u233.Z else u233.Y else u233.X
            local v21 = -X_11 + 0.12
            local X_12 = if v18 ~= 1 then if v18 ~= 2 then u233.Z else u233.Y else u233.X
            v7 = v8 + v10 * math.clamp(X_10, v21, X_12 - 0.12)
            v9 = u193[v19]
            local X_13 = if v19 ~= 1 then if v19 ~= 2 then v16.Z else v16.Y else v16.X
            local X_14 = if v19 ~= 1 then if v19 ~= 2 then u233.Z else u233.Y else u233.X
            local v22 = -X_14 + 0.12
            local X_15 = if v19 ~= 1 then if v19 ~= 2 then u233.Z else u233.Y else u233.X
            v6 = v7 + v9 * math.clamp(X_13, v22, X_15 - 0.12)

            if node.kind ~= "tree" then
                v20 = math.random() * 3.141592653589793 * 2
            else
                local X_16 = if v19 ~= 1 then
                    if v19 ~= 2 then u233.Z else u233.Y
                else
                    u233.X
                local X_17 = if v18 ~= 1 then
                    if v18 ~= 2 then u233.Z else u233.Y
                else
                    u233.X
                v20 = if not (X_17 < X_16) then 0 else 1.5707963267948966
            end

            local u454 = u193[v18]
            local u459 = u193[v19]

            local function axisOf(a1) -- Line: 394; types: a1: vector
                if 0.5 < (math.abs(a1.X)) then
                    return 1
                end

                if 0.5 < (math.abs(a1.Y)) then
                    return 2
                end

                return 3
            end

            local function walk(a1, a2, a3)
                -- Line: 398
                -- upvalues: u233 (val), emit (val), u193 (upval)
                -- types: a1: table, a2: number, a3: number
                local X_2, X_3, X_4, X_5, v1, v2, v3, v4, v5, v6, v7
                local p = a1.p
                local n = a1.n
                local d = a1.d
                local v8 = if not (0.5 < (math.abs(n.X))) then
                    if not (0.5 < (math.abs(n.Y))) then 3 else 2
                else
                    1
                local v9, v10 = a2, a3

                for i = 1, 4 do
                    v1 = v9
                    v2 = 0

                    for j = 1, 3 do
                        X_2 = if j ~= 1 then if j ~= 2 then d.Z else d.Y else d.X

                        if j ~= v8 then
                            v6 = math.abs(X_2)

                            if v6 > 0.0001 then
                                X_3 = if j ~= 1 then
                                    if j ~= 2 then u233.Z else u233.Y
                                else
                                    u233.X
                                v6 = X_3 * (if not (X_2 > 0) then -1 else 1)
                                X_4 = if j ~= 1 then if j ~= 2 then p.Z else p.Y else p.X
                                v7 = (v6 - X_4) / X_2

                                if v7 < v1 then
                                    v1 = math.max(v7, 0)
                                    v2 = j
                                end
                            end
                        end
                    end

                    v3 = p + d * v1
                    emit(p, v3, n, v10)

                    if v2 == 0 then
                        return {p = v3, n = n, d = d}
                    end

                    X_5 = if v2 ~= 1 then if v2 ~= 2 then d.Z else d.Y else d.X
                    v5 = u193[v2]
                    v4 = v5 * (if not (X_5 > 0) then -1 else 1)
                    v5 = d - u193[v2] * X_5 - n * math.abs(X_5)
                    d = if not (0.001 < v5.Magnitude) then -n else v5.Unit
                    n = v4
                    v8 = v2
                    p = v3
                    v9 = v9 - v1

                    if v9 < 0.05 then
                        break
                    end
                end

                return {p = p, n = n, d = d}
            end

            function v1(a1, a2, a3) -- Line: 433; upvalues: u157 (val), walk (val)
                local v1
                local v2 = {}
                local v3 = a1

                for i = 1, a2 do
                    v3 = walk(v3, (0.45 + math.random() * 0.5) * u157, a3)
                    table.insert(v2, v3)

                    v1 = (if not (math.random() < 0.5) then 1 else -1)
                        * (0.35 + math.random() * 0.5)
                    v3 = {
                        p = v3.p,
                        n = v3.n,
                        d = (v3.d * math.cos(v1) + (v3.n:Cross(v3.d)) * math.sin(v1)).Unit,
                    }
                end

                return v2
            end

            local function heading(a1) -- Line: 446; upvalues: u454 (val), u459 (val); types: a1: number
                return u454 * math.cos(a1) + u459 * math.sin(a1)
            end

            v2 = {
                p = v6,
                n = v4,
                d = u454 * math.cos(v20) + u459 * math.sin(v20),
            }
            u644.origin = CFrame_2 * v6

            function turned(a1, a2) -- Line: 452; types: a1: table, a2: number
                if a1.n ~= Vector3.new(0, 0, 0) then
                    return {
                        p = a1.p,
                        n = a1.n,
                        d = (a1.d * math.cos(a2) + (a1.n:Cross(a1.d)) * math.sin(a2)).Unit,
                    }
                end

                local v1 = math.atan2(a1.d.Y, a1.d.X) + a2

                return {
                    p = a1.p,
                    n = a1.n,
                    d = Vector3.new(math.cos(v1), math.sin(v1), 0),
                }
            end

            v3 = {
                v1(turned(v2, (math.random() - 0.5) * 0.6), 4, 0.2),
                (v1(turned(v2, 3.141592653589793 + (math.random() - 0.5) * 0.6), 3, 0.18)),
            }
            v4 = nil
            v5 = nil

            for m, i5 in v3, v4, v5 do
                v6 = #i5
                v2 = i5[math.min(v6, 2)]

                if v2 and math.random() < 0.85 then
                    v1(turned(v2, (if not (math.random() < 0.5) then 1 else -1) * (0.9 + math.random() * 0.5)), 3, 0.12)
                end
            end

            u644.dirty = u664 + u684 * 0.07 + 0.05
        end
    end
end

local function setCracks(a1, a2, a3)
    -- Line: 474
    -- upvalues: u185 (val), PlanetNodes (val), clearCracks (val), addCrack (val)
    -- types: a1: number, a2: number, a3: vector?
    local v1 = u185[a1]

    if a2
        < (if not v1 then
            0
        else
            if v1.live ~= PlanetNodes.live[a1] then
                0
            else
                if v1.dying then 0 else v1.n) then
        clearCracks(a1)
    end

    while true do
        v1 = u185[a1]

        if not ((if not v1 then
                0
            else
                if v1.live ~= PlanetNodes.live[a1] then
                    0
                else
                    if v1.dying then 0 else v1.n)
                < a2)
            or not PlanetNodes.live[a1] then
            break
        end

        addCrack(a1, a3)
    end
end

local function drawCracks(a1, a2, a3)
    -- Line: 484
    -- upvalues: u175 (val), PlanetNodes (val)
    -- types: a1: table, a2: Vector2?, a3: number
    local core_2, light_2, v1, v2, v3
    local v4 = u175[math.clamp(a1.n, 1, #u175)]
    local v5 = math.min(a1.n, PlanetNodes.CRACKS) * 0.08 + 0.3
    local v6 = 0

    if a1.dying then
        v4 = 0
        v5 = 0.75
        v6 = 0.6
    elseif PlanetNodes.CRACKS <= a1.n then
        v6 = math.sin(a3 * 12) * 0.2 + 0.2
    end

    local segs = a1.segs
    local v7 = nil
    local v8 = nil
    local v9, v10 = a3, a2

    for i, j in segs, v7, v8 do
        v1 = math.clamp((v9 - j.t0) / 0.07, 0, 1)
        v2 = j.rest * CFrame.new(-j.len / 2 * (1 - v1), 0, 0)

        if v10 then
            v2 = v10 * v2
        end

        v3 = math.max(j.len * v1, 0.01)
        j.part.Size = Vector3.new(v3, 0.05, j.width)
        j.part.CFrame = v2
        j.core.Size = Vector3.new(v3, 0.06, j.width * v5)
        j.core.CFrame = v2
        core_2 = j.core
        light_2 = if not (v6 > 0) then
            j.light
        else
            j.light:Lerp(Color3.new(1, 1, 1), v6)
        core_2.Color = light_2
        j.core.Transparency = v4
    end
end

local Part = Instance.new("Part")
Part.Anchored = true
Part.CanCollide = false
Part.CanTouch = false
Part.CanQuery = false
Part.Transparency = 1
Part.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
local v12 = Instance.new("BillboardGui")
v12.Size = UDim2.fromOffset(230, 40)
v12.AlwaysOnTop = true
v12.Parent = Part
local v13 = Instance.new("TextLabel")
v13.Size = UDim2.fromScale(1, 1)
v13.BackgroundTransparency = 1
v13.FontFace = v6
v13.TextScaled = true
v13.TextColor3 = v9
v13.TextStrokeTransparency = 0.3
v13.Text = "FRACTURE x" .. PlanetNodes.FRACTURE_MULT
v13.Parent = v12
local u234 = Instance.new("UIScale")
u234.Parent = v13
local u235 = 0
local u236 = 0
local u237 = 0

local function fractureFx(a1, a2, a3)
    -- Line: 535
    -- upvalues: PlanetNodes (val), u185 (val), clearCracks (val), u236 (ref), u237 (ref), BuildFX (val), hitColor (val)
    -- upvalues: Part (val), u234 (val), TweenService (val), u235 (ref)
    -- types: a1: number, a2: vector?, a3: boolean
    local v1 = PlanetNodes.live[a1]
    local v2 = u185[a1]

    if not v2 or not v1 or v2.live ~= v1 then
        clearCracks(a1)
    else
        v2.dying = os.clock()
        v2.dirty = os.clock() + 0.1
    end

    if not v1 then
        return
    end

    if a3 then
        u236 = os.clock() + 0.18
        u237 = 0.35
    end

    local node = v1.node
    local UpVector = node.cf.UpVector
    local LookVector = if not a2 then node.cf.LookVector else a2 - node.cf.Position
    local v3 = LookVector - UpVector * LookVector:Dot(UpVector)
    local Unit = if not (0.05 < v3.Magnitude) then node.cf.LookVector else v3.Unit
    local v4 = node.cf.Position + UpVector * PlanetNodes.HIT_HEIGHT
        + Unit * math.min(PlanetNodes.reach(node), 4)

    BuildFX.fracture(node.kind, v4, UpVector, Unit, (hitColor(v1)))

    Part.CFrame = CFrame.new(v4 + UpVector * 2.5)
    Part.Parent = workspace
    u234.Scale = 1.5

    TweenService:Create(
        u234,
        TweenInfo.new(0.2, Enum.EasingStyle.Back),
        {Scale = 1}
    ):Play()

    u235 = os.clock() + 0.8
end

do
    local u239 = 0

    local function boxGap(a1, a2, a3) -- Line: 567; types: a1: Vector2, a2: vector, a3: vector
        local v1 = a1:PointToObjectSpace(a3)
        local v2 = a2 * 0.5
        local v3 = math.max((math.abs(v1.X)) - v2.X, 0)
        local v4 = math.max((math.abs(v1.Y)) - v2.Y, 0)
        local v5 = math.max((math.abs(v1.Z)) - v2.Z, 0)

        return (math.sqrt(v3 * v3 + v4 * v4 + v5 * v5))
    end

    local v14 = _G

    function v14.GatherHit(a1, a2, a3)
        -- Line: 575
        -- upvalues: LocalPlayer (val), PlanetNodes (val), boxGap (val), u108 (ref), Items (val), hitFx (val)
        -- upvalues: thump (val), u239 (ref), mouseWords (val), ReplicatedStorage (val), u185 (val), fractureFx (val)
        -- upvalues: setCracks (val), addCrack (val), Gather (val)
        -- types: a1: number, a2: userdata, a3: table?
        local CrystalHit, UpVector, crack, id, n, node, part, v1, v2, v3, v4, v5, v6, v7

        if LocalPlayer.Character
            and LocalPlayer.Character:GetAttribute("Carrying")
            and LocalPlayer.Character:GetAttribute("Exo") == nil then
            return false
        end

        local Position = a2.Position
        local LookVector = a2.CFrame.LookVector
        local v8 = Position + LookVector * 2.6
        local v9 = 3.2
        local v10 = 5.5
        local v11 = 7
        local v12 = -7
        local v13 = 14

        if a3 then
            v9 = 5
            v10 = 9
            v11 = 12
            v12 = -14
            v13 = 20
        end

        local v14 = not a3

        if v14 then
            v14 = false

            if LocalPlayer.Character ~= nil then
                v14 = LocalPlayer.Character:GetAttribute("Form") ~= nil
            end
        end

        if v14 then
            v8 = Position + LookVector * 4
            v9 = 4.5
            v10 = 8
            v11 = 10
            v13 = 16
        end

        local v15 = nil
        local v16 = (1 / 0)
        local live = PlanetNodes.live
        local v17 = nil
        local v18 = nil
        local v19, v20 = a3, a1

        for i, j in live, v17, v18 do
            node = j.node
            v1 = node.cf:PointToObjectSpace(Position)
            v2 = PlanetNodes.reach(node)
            v3 = math.sqrt(v1.X * v1.X + v1.Z * v1.Z) - v2

            if v3 < v11 and v12 < v1.Y and v1.Y < v13 then
                if not v14 then
                    v2 = (1 / 0)
                    v4 = nil
                    v5 = nil

                    for k, n2 in j.parts, v4, v5 do
                        part = n2.part

                        if part.Parent and part.Transparency < 1 then
                            v7 = boxGap(part.CFrame, part.Size, v8)

                            if v7 < v9 and v7 < v2 then
                                v2 = v7
                            end
                        end
                    end

                    if v2 == (1 / 0) and v3 < v10 then
                        UpVector = node.cf.UpVector
                        v4 = node.cf.Position - Position
                        v4 = v4 - UpVector * v4:Dot(UpVector)
                        v5 = LookVector - UpVector * LookVector:Dot(UpVector)

                        if v4.Magnitude < 0.5 or v5.Magnitude < 0.1 then
                            v2 = v9 + math.max(v3, 0)
                        else
                            v6 = v5.Unit:Dot(v4.Unit)

                            if (if not (v3 < 1) then 0.1 else -0.3) < v6 then
                                v2 = v9 + math.max(v3, 0)
                            end
                        end
                    end

                    if v2 < v16 then
                        v15 = j
                        v16 = v2
                    end
                elseif PlanetNodes.Kinds[node.kind].crack then
                    v2 = (1 / 0)
                    v4 = nil
                    v5 = nil

                    for m, i5 in j.parts, v4, v5 do
                        part = i5.part

                        if part.Parent and part.Transparency < 1 then
                            v7 = boxGap(part.CFrame, part.Size, v8)

                            if v7 < v9 and v7 < v2 then
                                v2 = v7
                            end
                        end
                    end

                    if v2 == (1 / 0) and v3 < v10 then
                        UpVector = node.cf.UpVector
                        v4 = node.cf.Position - Position
                        v4 = v4 - UpVector * v4:Dot(UpVector)
                        v5 = LookVector - UpVector * LookVector:Dot(UpVector)

                        if v4.Magnitude < 0.5 or v5.Magnitude < 0.1 then
                            v2 = v9 + math.max(v3, 0)
                        else
                            v6 = v5.Unit:Dot(v4.Unit)

                            if (if not (v3 < 1) then 0.1 else -0.3) < v6 then
                                v2 = v9 + math.max(v3, 0)
                            end
                        end
                    end

                    if v2 < v16 then
                        v15 = j
                        v16 = v2
                    end
                end
            end
        end

        if not v15 then
            return false
        end

        local node_2 = v15.node
        v15 = PlanetNodes.Kinds[node_2.kind]
        v13 = PlanetNodes.mineNeed(node_2)
        local default = if not v19 then
            if not v14 then u108 else nil
        else
            v19[node_2.kind] or v19.default

        if not v13 then
            v13 = if v19 then
                0
            else
                if not require(ReplicatedStorage.Shared.PassInfo).owns(LocalPlayer, "FastHands") then
                    0
                else
                    1
            crack = v15.crack

            if crack then
                id = node_2.id
                v8 = u185[id]
                n = if not v8 then
                    0
                else
                    if v8.live ~= PlanetNodes.live[id] then
                        0
                    else
                        if v8.dying then 0 else v8.n
                crack = PlanetNodes.CRACKS - v13 <= n
            end

            hitFx(node_2.id, Position)
            thump(node_2.kind, crack)

            CrystalHit = _G.CrystalHit

            if CrystalHit then
                CrystalHit(node_2.id, Position, default)
            end

            if crack then
                fractureFx(node_2.id, Position, true)
            elseif v14 then
                setCracks(node_2.id, PlanetNodes.CRACKS, Position)
            elseif v15.crack then
                addCrack(node_2.id, Position)
            end

            Gather:FireServer("hit", node_2.id, v20)

            return true
        end

        v11 = default and Items.def[default]

        if v11 and v13 <= (v11.mine or 0) then
            v13 = if v19 then
                0
            else
                if not require(ReplicatedStorage.Shared.PassInfo).owns(LocalPlayer, "FastHands") then
                    0
                else
                    1
            crack = v15.crack

            if crack then
                id = node_2.id
                v8 = u185[id]
                n = if not v8 then
                    0
                else
                    if v8.live ~= PlanetNodes.live[id] then
                        0
                    else
                        if v8.dying then 0 else v8.n
                crack = PlanetNodes.CRACKS - v13 <= n
            end

            hitFx(node_2.id, Position)
            thump(node_2.kind, crack)

            CrystalHit = _G.CrystalHit

            if CrystalHit then
                CrystalHit(node_2.id, Position, default)
            end

            if crack then
                fractureFx(node_2.id, Position, true)
            elseif v14 then
                setCracks(node_2.id, PlanetNodes.CRACKS, Position)
            elseif v15.crack then
                addCrack(node_2.id, Position)
            end

            Gather:FireServer("hit", node_2.id, v20)

            return true
        end

        hitFx(node_2.id, Position)
        thump(node_2.kind, false)

        local v21 = os.clock() - u239

        if v21 > 2 then
            u239 = os.clock()
            v21 = "You need " .. (PlanetNodes.MINE_TOOL[v13] or "a better pickaxe") .. " to mine this"
            local ShowToast = _G.ShowToast

            if ShowToast then
                ShowToast((mouseWords(v21)))
            end
        end

        return true
    end
end

local u243 = {}
local Drops = workspace:WaitForChild("Drops")

Drops.ChildAdded:Connect(function(a1) -- Line: 671; upvalues: CurrentCamera (val), u243 (val); types: a1: userdata
    if not a1:IsA("BasePart") then
        return
    end

    local Attribute = a1:GetAttribute("From")
    local Attribute_2 = a1:GetAttribute("BornAt")

    if typeof(Attribute) == "Vector3"
        and type(Attribute_2) == "number"
        and not (0.6 < workspace:GetServerTimeNow() - Attribute_2) then
        if 300 < (Attribute - CurrentCamera.CFrame.Position).Magnitude then
            return
        end

        local CFrame_2 = a1.CFrame
        local Magnitude = (CFrame_2.Position - Attribute).Magnitude

        table.insert(
            u243,
            {
                part = a1,
                from = Attribute,
                to = CFrame_2,
                t0 = os.clock(),
                spin = Vector3.new(math.random() - 0.5, math.random() - 0.5, (math.random()) - 0.5).Unit,
                height = 2 + Magnitude * 0.45,
            }
        )

        a1.CFrame = (CFrame.new(Attribute)) * CFrame_2.Rotation
    end
end)

local Part_2 = Instance.new("Part")
Part_2.Anchored = true
Part_2.CanCollide = false
Part_2.CanTouch = false
Part_2.CanQuery = false
Part_2.CastShadow = false
local u263 = (-1 / 0)
local identity = CFrame.identity
local u265 = Vector3.new(1, 1, 1)
local u266 = nil

local function flyIn(a1)
    -- Line: 708
    -- upvalues: Drops (val), PlanetNodes (val), u266 (ref), identity (ref), u265 (ref), u263 (ref), Part_2 (val)
    -- types: a1: userdata
    if a1.Parent ~= Drops then
        return
    end

    local v1 = PlanetNodes.Items[a1.Name]

    if v1 and not v1.carry then
        local v2

        if u266 then
            u266:Destroy()

            u266 = nil
        end

        local CFrame_2 = a1.CFrame
        local Size = a1.Size
        local v3 = os.clock()
        identity = CFrame_2
        u265 = Size
        u263 = v3

        if not (1 <= a1.Transparency) then
            Part_2.Shape = if not a1:IsA("Part") then Enum.PartType.Block else a1.Shape
            Part_2.Size = a1.Size
            Part_2.Color = a1.Color
            Part_2.Material = a1.Material
            Part_2.CFrame = identity
            Part_2.Parent = workspace

            return
        end

        local Model = Instance.new("Model")

        for i, j in a1:GetChildren() do
            if j:IsA("BasePart") then
                v2 = j:Clone()
                v2:ClearAllChildren()

                v2.Anchored = true
                v2.Parent = Model
            end
        end

        Part_2.Parent = nil

        if #Model:GetChildren() == 0 then
            Model:Destroy()
            return
        end

        Model.WorldPivot = identity
        Model.Parent = workspace
        u266 = Model
    end
end

do
    local u268 = 0
    local u269 = {}

    RunService.RenderStepped:Connect(function()
        -- Line: 751
        -- upvalues: Part (val), u235 (ref), u268 (ref), u185 (val), PlanetNodes (val), clearCracks (val), u269 (val)
        -- upvalues: u123 (val), drawCracks (val), u243 (val), Drops (val), Part_2 (val), u266 (ref), u263 (ref)
        -- upvalues: LocalPlayer (val), identity (ref), u265 (ref)
        local Position_2, UpVector, live, v1, v2, v3, v4, v5, v6, v7
        local v8 = os.clock()

        if Part.Parent and u235 < v8 then
            Part.Parent = nil
        end

        if 1 < v8 - u268 then
            u268 = v8

            for i, j in u185 do
                if PlanetNodes.live[i] ~= j.live then
                    clearCracks(i)
                end
            end
        end

        table.clear(u269)

        local v9 = nil
        local v10 = nil

        for k, n2 in u123, v9, v10 do
            v4 = v8 - n2.t0
            live = n2.live

            if PlanetNodes.live[k] ~= live then
                u123[k] = nil
            elseif not (v4 >= 0.35) then
                v6 = 1 - v4 / 0.35

                if n2.kind == "rock" then
                    v7 = n2.axis * math.sin(v4 * 70) * 0.12 * v6

                    for m, i5 in live.parts do
                        i5.part.CFrame = i5.cf + v7
                    end

                    u269[k] = (CFrame.new(v7))
                elseif n2.kind == "ore" then
                    v7 = n2.axis * math.sin(v4 * 70) * 0.12 * v6

                    for i6, i7 in live.parts do
                        i7.part.CFrame = i7.cf + v7
                    end

                    u269[k] = (CFrame.new(v7))
                elseif n2.kind ~= "crystal" then
                    v7 = if n2.kind ~= "tree" then 0.24434609527920614 else 0.05235987755982989
                    Position_2 = live.node.cf.Position
                    v1 = (CFrame.new(Position_2))
                        * CFrame.fromAxisAngle(n2.axis, math.sin(v4 * 28) * v7 * v6)
                        * CFrame.new(-Position_2)

                    for i8, i9 in live.parts do
                        i9.part.CFrame = v1 * i9.cf
                    end

                    u269[k] = v1
                else
                    v7 = n2.axis * math.sin(v4 * 70) * 0.12 * v6

                    for i10, i11 in live.parts do
                        i11.part.CFrame = i11.cf + v7
                    end

                    u269[k] = (CFrame.new(v7))
                end
            else
                for i12, i13 in live.parts do
                    i13.part.CFrame = i13.cf
                end

                u123[k] = nil
                u269[k] = CFrame.identity
            end
        end

        v9 = nil
        v10 = nil

        for i14, i15 in u185, v9, v10 do
            if not i15.dying then
                v4 = u269[i14]
                v5 = PlanetNodes.CRACKS <= i15.n

                if v4 or v8 < i15.dirty or v5 or i15.dying then
                    drawCracks(i15, v4, v8)
                end
            else
                v4 = v8 - i15.dying

                if not (v4 > 0.09) then
                    v4 = u269[i14]
                    v5 = PlanetNodes.CRACKS <= i15.n

                    if v4 or v8 < i15.dirty or v5 or i15.dying then
                        drawCracks(i15, v4, v8)
                    end
                else
                    clearCracks(i14)
                end
            end
        end

        for i16 = #u243, 1, -1 do
            v2 = u243[i16]
            v3 = v8 - v2.t0
            UpVector = v2.to.UpVector

            if v2.part.Parent ~= Drops or v3 >= 0.72 then
                if v2.part.Parent == Drops then
                    v2.part.CFrame = v2.to
                end

                table.remove(u243, i16)
            elseif not (v3 < 0.5) then
                v5 = (v3 - 0.5) / 0.22
                v2.part.CFrame = v2.to + UpVector * math.sin(v5 * 3.141592653589793) * 0.7
            else
                v5 = v3 / 0.5
                v6 = (v2.from:Lerp(v2.to.Position, v5))
                    + UpVector * v2.height * 4 * v5 * (1 - v5)
                v2.part.CFrame = (CFrame.new(v6))
                    * CFrame.fromAxisAngle(v2.spin, (1 - v5) * 7)
                    * v2.to.Rotation
            end
        end

        if not Part_2.Parent and not u266 then
            return
        end

        local v11 = (v8 - u263) / 0.22
        local Character = LocalPlayer.Character
        v9 = Character and Character:FindFirstChild("HumanoidRootPart")

        if not (v11 >= 1) and v9 then
            if u266 then
                u266:ScaleTo(1 - v11 * 0.8)
                u266:PivotTo((identity:Lerp(v9.CFrame, v11 * v11)))

                return
            end

            Part_2.Size = u265 * (1 - v11 * 0.8)
            Part_2.CFrame = identity:Lerp(v9.CFrame, v11 * v11)

            return
        end

        Part_2.Parent = nil

        if not u266 then
            return
        end

        u266:Destroy()

        u266 = nil
    end)
end

RunService:BindToRenderStep(
    "GatherShake",
    Enum.RenderPriority.Camera.Value + 3,
    function() -- Line: 851; upvalues: u236 (ref), u237 (ref), Keybinds (val), CurrentCamera (val)
        local v1 = os.clock()

        if v1 < u236 then
            local v2 = (u236 - v1) / 0.18 * u237 * Keybinds.Options.shake()
            CurrentCamera.CFrame = CurrentCamera.CFrame
                * CFrame.new((math.random() - 0.5) * v2, (math.random() - 0.5) * v2, 0)
        end
    end
)

local Material = Enum.Material

local function iconModel(a1, a2)
    -- Line: 861
    -- upvalues: Items (val), Material (val)
    -- types: a1: string, a2: userdata
    local v1, v2
    local v3 = if not Items.hasModel(a1) then nil else Items.iconModel(a1, a2)

    if v3 then
        return v3
    end

    local Model = Instance.new("Model")

    local function p(a1, a2, a3, a4, a5)
        -- Line: 867
        -- upvalues: Material (upval), Model (val)
        -- types: a1: string?, a2: vector, a3: Vector2, a4: userdata
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth

        if a1 == "ball" then
            Part.Shape = Enum.PartType.Ball
        elseif a1 == "cyl" then
            Part.Shape = Enum.PartType.Cylinder
        elseif a1 == "egg" then
            local SpecialMesh = Instance.new("SpecialMesh")
            SpecialMesh.MeshType = Enum.MeshType.Sphere
            SpecialMesh.Parent = Part
        end

        Part.Size = a2
        Part.CFrame = a3
        Part.Color = a4
        Part.Material = a5 or Material.SmoothPlastic
        Part.Parent = Model
    end

    local v4 = a2:Lerp(Color3.new(1, 0.9, 0.75), 0.45)
    local v5 = a2:Lerp(Color3.new(0, 0, 0), 0.35)
    local v6 = Color3.fromRGB(120, 118, 125)
    local v7 = Color3.fromRGB(110, 170, 80)

    if a1 == "Log" then
        v1 = CFrame.Angles(0, 0.45, 0.3)
        local Wood = Material.Wood
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Size = Vector3.new(4.400000095367432, 1.7000000476837158, 1.7000000476837158)
        Part.CFrame = v1
        Part.Color = a2
        Part.Material = Wood or Material.SmoothPlastic
        Part.Parent = Model
        v2 = v1 * CFrame.new(2.22, 0, 0)
        local Wood_2 = Material.Wood
        local Part_2 = Instance.new("Part")
        Part_2.Anchored = true
        Part_2.TopSurface = Enum.SurfaceType.Smooth
        Part_2.BottomSurface = Enum.SurfaceType.Smooth
        Part_2.Size = Vector3.new(0.05999999865889549, 1.4500000476837158, 1.4500000476837158)
        Part_2.CFrame = v2
        Part_2.Color = v4
        Part_2.Material = Wood_2 or Material.SmoothPlastic
        Part_2.Parent = Model
        v2 = v1 * CFrame.new(2.24, 0, 0)
        local Wood_3 = Material.Wood
        local Part_3 = Instance.new("Part")
        Part_3.Anchored = true
        Part_3.TopSurface = Enum.SurfaceType.Smooth
        Part_3.BottomSurface = Enum.SurfaceType.Smooth
        Part_3.Size = Vector3.new(0.07000000029802322, 0.699999988079071, 0.699999988079071)
        Part_3.CFrame = v2
        Part_3.Color = a2
        Part_3.Material = Wood_3 or Material.SmoothPlastic
        Part_3.Parent = Model

        return Model
    end

    if a1 == "BigStone" then
        v1 = CFrame.Angles(0.15, 0.6, 0.1)
        local Slate = Material.Slate
        local Part_4 = Instance.new("Part")
        Part_4.Anchored = true
        Part_4.TopSurface = Enum.SurfaceType.Smooth
        Part_4.BottomSurface = Enum.SurfaceType.Smooth
        Part_4.Size = Vector3.new(3.200000047683716, 2.4000000953674316, 2.9000000953674316)
        Part_4.CFrame = v1
        Part_4.Color = a2
        Part_4.Material = Slate or Material.SmoothPlastic
        Part_4.Parent = Model
        v1 = (CFrame.new(0.9, 1.4, 0.3)) * CFrame.Angles(0.3, 0.2, 0.4)
        v2 = a2:Lerp(Color3.new(1, 1, 1), 0.1)
        local Slate_2 = Material.Slate
        local Part_5 = Instance.new("Part")
        Part_5.Anchored = true
        Part_5.TopSurface = Enum.SurfaceType.Smooth
        Part_5.BottomSurface = Enum.SurfaceType.Smooth
        Part_5.Size = Vector3.new(1.600000023841858, 1.2000000476837158, 1.5)
        Part_5.CFrame = v1
        Part_5.Color = v2
        Part_5.Material = Slate_2 or Material.SmoothPlastic
        Part_5.Parent = Model

        return Model
    end

    if a1 == "Stone" then
        v1 = CFrame.Angles(0.2, 0.7, 0.15)
        local Slate_3 = Material.Slate
        local Part_6 = Instance.new("Part")
        Part_6.Anchored = true
        Part_6.TopSurface = Enum.SurfaceType.Smooth
        Part_6.BottomSurface = Enum.SurfaceType.Smooth
        Part_6.Size = Vector3.new(2, 1.5, 1.899999976158142)
        Part_6.CFrame = v1
        Part_6.Color = a2
        Part_6.Material = Slate_3 or Material.SmoothPlastic
        Part_6.Parent = Model
        v1 = (CFrame.new(1.3, -0.3, 0.6)) * CFrame.Angles(0.4, 0.3, 0.2)
        v2 = a2:Lerp(Color3.new(1, 1, 1), 0.12)
        local Slate_4 = Material.Slate
        local Part_7 = Instance.new("Part")
        Part_7.Anchored = true
        Part_7.TopSurface = Enum.SurfaceType.Smooth
        Part_7.BottomSurface = Enum.SurfaceType.Smooth
        Part_7.Size = Vector3.new(1.100000023841858, 0.8999999761581421, 1)
        Part_7.CFrame = v1
        Part_7.Color = v2
        Part_7.Material = Slate_4 or Material.SmoothPlastic
        Part_7.Parent = Model

        return Model
    end

    if a1 == "Stick" then
        v1 = CFrame.Angles(0, 0.3, 0.7)
        local Wood_4 = Material.Wood
        local Part_8 = Instance.new("Part")
        Part_8.Anchored = true
        Part_8.TopSurface = Enum.SurfaceType.Smooth
        Part_8.BottomSurface = Enum.SurfaceType.Smooth
        Part_8.Size = Vector3.new(5.400000095367432, 0.44999998807907104, 0.44999998807907104)
        Part_8.CFrame = v1
        Part_8.Color = a2
        Part_8.Material = Wood_4 or Material.SmoothPlastic
        Part_8.Parent = Model
        v2 = v1 * CFrame.new(0.6, 0, 0) * CFrame.Angles(0, 0, 0.7)
            * CFrame.new(0.9, 0, 0)
        local Wood_5 = Material.Wood
        local Part_9 = Instance.new("Part")
        Part_9.Anchored = true
        Part_9.TopSurface = Enum.SurfaceType.Smooth
        Part_9.BottomSurface = Enum.SurfaceType.Smooth
        Part_9.Size = Vector3.new(1.7999999523162842, 0.30000001192092896, 0.30000001192092896)
        Part_9.CFrame = v2
        Part_9.Color = a2
        Part_9.Material = Wood_5 or Material.SmoothPlastic
        Part_9.Parent = Model

        return Model
    end

    if a1 == "Sapling" then
        v1 = CFrame.new(0, -1.5, 0)
        v2 = Color3.fromRGB(110, 78, 52)
        local Ground = Material.Ground
        local Part_10 = Instance.new("Part")
        Part_10.Anchored = true
        Part_10.TopSurface = Enum.SurfaceType.Smooth
        Part_10.BottomSurface = Enum.SurfaceType.Smooth
        local SpecialMesh = Instance.new("SpecialMesh")
        SpecialMesh.MeshType = Enum.MeshType.Sphere
        SpecialMesh.Parent = Part_10
        Part_10.Size = Vector3.new(2.200000047683716, 0.8999999761581421, 2.200000047683716)
        Part_10.CFrame = v1
        Part_10.Color = v2
        Part_10.Material = Ground or Material.SmoothPlastic
        Part_10.Parent = Model
        v1 = CFrame.new(0, -0.3, 0)
        v2 = Color3.fromRGB(120, 88, 60)
        local Wood_6 = Material.Wood
        local Part_11 = Instance.new("Part")
        Part_11.Anchored = true
        Part_11.TopSurface = Enum.SurfaceType.Smooth
        Part_11.BottomSurface = Enum.SurfaceType.Smooth
        Part_11.Size = Vector3.new(0.3499999940395355, 2.4000000953674316, 0.3499999940395355)
        Part_11.CFrame = v1
        Part_11.Color = v2
        Part_11.Material = Wood_6 or Material.SmoothPlastic
        Part_11.Parent = Model
        v1 = CFrame.new(0, 1.1, 0)
        local Grass = Material.Grass
        local Part_12 = Instance.new("Part")
        Part_12.Anchored = true
        Part_12.TopSurface = Enum.SurfaceType.Smooth
        Part_12.BottomSurface = Enum.SurfaceType.Smooth
        Part_12.Shape = Enum.PartType.Ball
        Part_12.Size = Vector3.new(1.600000023841858, 1.600000023841858, 1.600000023841858)
        Part_12.CFrame = v1
        Part_12.Color = a2
        Part_12.Material = Grass or Material.SmoothPlastic
        Part_12.Parent = Model
        v1 = CFrame.new(0.8, 0.5, 0.2)
        v2 = a2:Lerp(Color3.new(1, 1, 1), 0.12)
        local Grass_2 = Material.Grass
        local Part_13 = Instance.new("Part")
        Part_13.Anchored = true
        Part_13.TopSurface = Enum.SurfaceType.Smooth
        Part_13.BottomSurface = Enum.SurfaceType.Smooth
        Part_13.Shape = Enum.PartType.Ball
        Part_13.Size = Vector3.new(1.100000023841858, 1.100000023841858, 1.100000023841858)
        Part_13.CFrame = v1
        Part_13.Color = v2
        Part_13.Material = Grass_2 or Material.SmoothPlastic
        Part_13.Parent = Model
        v1 = CFrame.new(-0.7, 0.4, -0.3)
        v2 = a2:Lerp(Color3.new(0, 0, 0), 0.12)
        local Grass_3 = Material.Grass
        local Part_14 = Instance.new("Part")
        Part_14.Anchored = true
        Part_14.TopSurface = Enum.SurfaceType.Smooth
        Part_14.BottomSurface = Enum.SurfaceType.Smooth
        Part_14.Shape = Enum.PartType.Ball
        Part_14.Size = Vector3.new(1, 1, 1)
        Part_14.CFrame = v1
        Part_14.Color = v2
        Part_14.Material = Grass_3 or Material.SmoothPlastic
        Part_14.Parent = Model

        return Model
    end

    if a1 ~= "IronOre" and a1 ~= "CopperOre" and a1 ~= "SteelOre" then
        local v8, v9, v10

        if a1 == "Fiber" then
            local Grass_4, Part_15

            for j = -2, 2 do
                v9 = (CFrame.Angles(0, 0, j * 0.12)) * CFrame.new(j * 0.18, 0, 0)
                v10 = a2:Lerp(Color3.new(0, 0, 0), (j + 2) * 0.04)
                Grass_4 = Material.Grass
                Part_15 = Instance.new("Part")
                Part_15.Anchored = true
                Part_15.TopSurface = Enum.SurfaceType.Smooth
                Part_15.BottomSurface = Enum.SurfaceType.Smooth
                Part_15.Size = Vector3.new(0.2800000011920929, 4.599999904632568, 0.2800000011920929)
                Part_15.CFrame = v9
                Part_15.Color = v10
                Part_15.Material = Grass_4 or Material.SmoothPlastic
                Part_15.Parent = Model
            end

            v1 = CFrame.new(0, -0.3, 0)
            local Fabric = Material.Fabric
            local Part_16 = Instance.new("Part")
            Part_16.Anchored = true
            Part_16.TopSurface = Enum.SurfaceType.Smooth
            Part_16.BottomSurface = Enum.SurfaceType.Smooth
            Part_16.Size = Vector3.new(1.25, 0.44999998807907104, 0.6000000238418579)
            Part_16.CFrame = v1
            Part_16.Color = v5
            Part_16.Material = Fabric or Material.SmoothPlastic
            Part_16.Parent = Model

            return Model
        end

        if a1 == "Berries" then
            v1 = (CFrame.new(0.2, 1.3, 0)) * CFrame.Angles(0, 0.4, 0.3)
            local Grass_5 = Material.Grass
            local Part_17 = Instance.new("Part")
            Part_17.Anchored = true
            Part_17.TopSurface = Enum.SurfaceType.Smooth
            Part_17.BottomSurface = Enum.SurfaceType.Smooth
            Part_17.Size = Vector3.new(2.200000047683716, 0.15000000596046448, 1)
            Part_17.CFrame = v1
            Part_17.Color = v7
            Part_17.Material = Grass_5 or Material.SmoothPlastic
            Part_17.Parent = Model
            v1 = CFrame.new(-0.6, 0, 0.2)
            local Part_18 = Instance.new("Part")
            Part_18.Anchored = true
            Part_18.TopSurface = Enum.SurfaceType.Smooth
            Part_18.BottomSurface = Enum.SurfaceType.Smooth
            Part_18.Shape = Enum.PartType.Ball
            Part_18.Size = Vector3.new(1.2999999523162842, 1.2999999523162842, 1.2999999523162842)
            Part_18.CFrame = v1
            Part_18.Color = a2
            Part_18.Material = Material.SmoothPlastic
            Part_18.Parent = Model
            v1 = CFrame.new(0.6, 0, 0.3)
            v2, v8 = a2:Lerp(Color3.new(1, 1, 1), 0.1)
            local Part_19 = Instance.new("Part")
            Part_19.Anchored = true
            Part_19.TopSurface = Enum.SurfaceType.Smooth
            Part_19.BottomSurface = Enum.SurfaceType.Smooth
            Part_19.Shape = Enum.PartType.Ball
            Part_19.Size = Vector3.new(1.2999999523162842, 1.2999999523162842, 1.2999999523162842)
            Part_19.CFrame = v1
            Part_19.Color = v2
            Part_19.Material = v8 or Material.SmoothPlastic
            Part_19.Parent = Model
            v1 = CFrame.new(0, 0.9, -0.1)
            v2, v8 = a2:Lerp(Color3.new(0, 0, 0), 0.1)
            local Part_20 = Instance.new("Part")
            Part_20.Anchored = true
            Part_20.TopSurface = Enum.SurfaceType.Smooth
            Part_20.BottomSurface = Enum.SurfaceType.Smooth
            Part_20.Shape = Enum.PartType.Ball
            Part_20.Size = Vector3.new(1.2999999523162842, 1.2999999523162842, 1.2999999523162842)
            Part_20.CFrame = v1
            Part_20.Color = v2
            Part_20.Material = v8 or Material.SmoothPlastic
            Part_20.Parent = Model
            v1 = CFrame.new(0.1, -0.9, -0.2)
            local Part_21 = Instance.new("Part")
            Part_21.Anchored = true
            Part_21.TopSurface = Enum.SurfaceType.Smooth
            Part_21.BottomSurface = Enum.SurfaceType.Smooth
            Part_21.Shape = Enum.PartType.Ball
            Part_21.Size = Vector3.new(1.100000023841858, 1.100000023841858, 1.100000023841858)
            Part_21.CFrame = v1
            Part_21.Color = a2
            Part_21.Material = Material.SmoothPlastic
            Part_21.Parent = Model

            return Model
        end

        if a1 ~= "Mushroom" then
            if a1 == "Grubs" then
                local Part_26, v11, v12, v13

                for i = 0, 4 do
                    v9 = i * 0.55 + -1.2
                    v10 = Vector3.new(1, 1, 1) * (1.7 - i * 0.22)
                    v11 = CFrame.new(math.sin(v9) * 1.5, -math.cos(v9) * 0.9 + 0.4, 0)
                    v12, v13 = a2:Lerp(Color3.new(0, 0, 0), i * 0.05)
                    Part_26 = Instance.new("Part")
                    Part_26.Anchored = true
                    Part_26.TopSurface = Enum.SurfaceType.Smooth
                    Part_26.BottomSurface = Enum.SurfaceType.Smooth
                    Part_26.Shape = Enum.PartType.Ball
                    Part_26.Size = v10
                    Part_26.CFrame = v11
                    Part_26.Color = v12
                    Part_26.Material = v13 or Material.SmoothPlastic
                    Part_26.Parent = Model
                end

                v1 = CFrame.new(-1.4759789203109053, 0.5604214500845429, 0.2)
                v2, v8 = Color3.fromRGB(110, 70, 45)
                local Part_27 = Instance.new("Part")
                Part_27.Anchored = true
                Part_27.TopSurface = Enum.SurfaceType.Smooth
                Part_27.BottomSurface = Enum.SurfaceType.Smooth
                Part_27.Shape = Enum.PartType.Ball
                Part_27.Size = Vector3.new(1.0499999523162842, 1.0499999523162842, 1.0499999523162842)
                Part_27.CFrame = v1
                Part_27.Color = v2
                Part_27.Material = v8 or Material.SmoothPlastic
                Part_27.Parent = Model

                return Model
            end

            local identity = CFrame.identity
            local Part_28 = Instance.new("Part")
            Part_28.Anchored = true
            Part_28.TopSurface = Enum.SurfaceType.Smooth
            Part_28.BottomSurface = Enum.SurfaceType.Smooth
            Part_28.Size = Vector3.new(2, 2, 2)
            Part_28.CFrame = identity
            Part_28.Color = a2
            Part_28.Material = Material.SmoothPlastic
            Part_28.Parent = Model

            return Model
        end

        v1 = (CFrame.new(0, -0.6, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
        v2, v8 = Color3.fromRGB(235, 228, 210)
        local Part_22 = Instance.new("Part")
        Part_22.Anchored = true
        Part_22.TopSurface = Enum.SurfaceType.Smooth
        Part_22.BottomSurface = Enum.SurfaceType.Smooth
        Part_22.Shape = Enum.PartType.Cylinder
        Part_22.Size = Vector3.new(2, 0.800000011920929, 0.800000011920929)
        Part_22.CFrame = v1
        Part_22.Color = v2
        Part_22.Material = v8 or Material.SmoothPlastic
        Part_22.Parent = Model
        v1 = CFrame.new(0, 0.5, 0)
        local Part_23 = Instance.new("Part")
        Part_23.Anchored = true
        Part_23.TopSurface = Enum.SurfaceType.Smooth
        Part_23.BottomSurface = Enum.SurfaceType.Smooth
        local SpecialMesh_2 = Instance.new("SpecialMesh")
        SpecialMesh_2.MeshType = Enum.MeshType.Sphere
        SpecialMesh_2.Parent = Part_23
        Part_23.Size = Vector3.new(3, 1.5, 3)
        Part_23.CFrame = v1
        Part_23.Color = a2
        Part_23.Material = Material.SmoothPlastic
        Part_23.Parent = Model
        v1 = CFrame.new(0.6, 1.15, 0.4)
        v2, v8 = Color3.new(1, 1, 1)
        local Part_24 = Instance.new("Part")
        Part_24.Anchored = true
        Part_24.TopSurface = Enum.SurfaceType.Smooth
        Part_24.BottomSurface = Enum.SurfaceType.Smooth
        Part_24.Shape = Enum.PartType.Ball
        Part_24.Size = Vector3.new(0.5, 0.5, 0.5)
        Part_24.CFrame = v1
        Part_24.Color = v2
        Part_24.Material = v8 or Material.SmoothPlastic
        Part_24.Parent = Model
        v1 = CFrame.new(-0.6, 1.1, -0.3)
        v2, v8 = Color3.new(1, 1, 1)
        local Part_25 = Instance.new("Part")
        Part_25.Anchored = true
        Part_25.TopSurface = Enum.SurfaceType.Smooth
        Part_25.BottomSurface = Enum.SurfaceType.Smooth
        Part_25.Shape = Enum.PartType.Ball
        Part_25.Size = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645)
        Part_25.CFrame = v1
        Part_25.Color = v2
        Part_25.Material = v8 or Material.SmoothPlastic
        Part_25.Parent = Model

        return Model
    end

    v1 = CFrame.Angles(0.2, 0.6, 0.1)
    local Slate_5 = Material.Slate
    local Part_29 = Instance.new("Part")
    Part_29.Anchored = true
    Part_29.TopSurface = Enum.SurfaceType.Smooth
    Part_29.BottomSurface = Enum.SurfaceType.Smooth
    Part_29.Size = Vector3.new(2.5999999046325684, 2, 2.4000000953674316)
    Part_29.CFrame = v1
    Part_29.Color = v6
    Part_29.Material = Slate_5 or Material.SmoothPlastic
    Part_29.Parent = Model
    v1 = (CFrame.new(0.9, 0.9, 0.4)) * CFrame.Angles(0.5, 0.3, 0.6)
    local Metal = Material.Metal
    local Part_30 = Instance.new("Part")
    Part_30.Anchored = true
    Part_30.TopSurface = Enum.SurfaceType.Smooth
    Part_30.BottomSurface = Enum.SurfaceType.Smooth
    Part_30.Size = Vector3.new(1.2000000476837158, 1, 1.100000023841858)
    Part_30.CFrame = v1
    Part_30.Color = a2
    Part_30.Material = Metal or Material.SmoothPlastic
    Part_30.Parent = Model
    v1 = (CFrame.new(-1, 0.4, 0.9)) * CFrame.Angles(0.2, 0.9, 0.3)
    local Metal_2 = Material.Metal
    local Part_31 = Instance.new("Part")
    Part_31.Anchored = true
    Part_31.TopSurface = Enum.SurfaceType.Smooth
    Part_31.BottomSurface = Enum.SurfaceType.Smooth
    Part_31.Size = Vector3.new(1, 0.8999999761581421, 1)
    Part_31.CFrame = v1
    Part_31.Color = a2
    Part_31.Material = Metal_2 or Material.SmoothPlastic
    Part_31.Parent = Model
    v1 = (CFrame.new(0.2, 1.1, -0.8)) * CFrame.Angles(0.7, 0.1, 0.2)
    v2 = a2:Lerp(Color3.new(1, 1, 1), 0.15)
    local Metal_3 = Material.Metal
    local Part_32 = Instance.new("Part")
    Part_32.Anchored = true
    Part_32.TopSurface = Enum.SurfaceType.Smooth
    Part_32.BottomSurface = Enum.SurfaceType.Smooth
    Part_32.Size = Vector3.new(0.800000011920929, 0.699999988079071, 0.800000011920929)
    Part_32.CFrame = v1
    Part_32.Color = v2
    Part_32.Material = Metal_3 or Material.SmoothPlastic
    Part_32.Parent = Model

    return Model
end

local function makeIcon(a1) -- Line: 946; types: a1: userdata
    local ViewportFrame = Instance.new("ViewportFrame")
    ViewportFrame.Name = "Icon"
    ViewportFrame.BackgroundTransparency = 1
    ViewportFrame.Ambient = Color3.fromRGB(150, 150, 160)
    ViewportFrame.LightColor = Color3.new(1, 1, 1)
    ViewportFrame.LightDirection = Vector3.new(-1, -1.5, -0.699999988079071)
    local Camera = Instance.new("Camera")
    Camera.FieldOfView = 28
    Camera.CFrame = CFrame.lookAt(Vector3.new(5, 4, 9.5), (Vector3.new(0, 0, 0)))
    Camera.Parent = ViewportFrame
    ViewportFrame.CurrentCamera = Camera
    ViewportFrame.Parent = a1

    return ViewportFrame
end

function u287(a1, a2, a3)
    -- Line: 963
    -- upvalues: Items (val), ReplicatedStorage (val), u287 (ref), iconModel (val)
    -- types: a1: userdata, a2: string, a3: userdata
    local u7 = a2 .. a3:ToHex()

    if a1:GetAttribute("Showing") == u7 then
        return
    end

    local Model = a1:FindFirstChildOfClass("Model")

    if Model then
        Model:Destroy()
    end

    if Items.hasModel(a2) and not Items.template(a2) then
        task.spawn(function()
            -- Line: 973
            -- upvalues: ReplicatedStorage (upval), Items (upval), a2 (val), a1 (val), u7 (val), u287 (upval), a3 (val)
            (ReplicatedStorage:WaitForChild("ItemModels")):WaitForChild(Items.ALIAS[a2] or a2)

            if a1:GetAttribute("Showing") == nil and (a1:GetAttribute("Wanted")) == u7 then
                u287(a1, a2, a3)
            end
        end)

        a1:SetAttribute("Wanted", u7)
        a1:SetAttribute("Showing", nil)

        return
    end

    a1:SetAttribute("Showing", u7)

    iconModel(a2, a3).Parent = a1
end

do
    local v15 = _G

    function v15.ItemIcon(a1, a2, a3)
        -- Line: 989
        -- upvalues: makeIcon (val), u287 (ref)
        -- types: a1: userdata, a2: string, a3: userdata
        local v1 = makeIcon(a1)
        u287(v1, a2, a3)

        return v1
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GatherHud"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u300 = {aimHeld = false, touch = false, assistAt = 0}

function u300.isTouch() -- Line: 1004; upvalues: UserInputService (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = workspace:GetAttribute("TouchTest") == true
    end

    return v1
end

local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 1)
Frame.Position = UDim2.new(0.5, 0, 1, -14)
Frame.Size = UDim2.fromOffset(0, 70)
Frame.AutomaticSize = Enum.AutomaticSize.X
Frame.BackgroundTransparency = 1
Frame.Parent = ScreenGui
_G.GatherBar = Frame

do
    local v16 = Instance.new("UIListLayout")
    v16.FillDirection = Enum.FillDirection.Horizontal
    v16.Padding = UDim.new(0, 6)
    v16.SortOrder = Enum.SortOrder.LayoutOrder
    v16.Parent = Frame
end

do
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame
    local u334 = nil

    function fitBar()
        -- Line: 1026
        -- upvalues: u300 (val), CurrentCamera (val), UIScale (val), ScreenGui (val), u334 (ref), fitBar (ref)
        -- upvalues: Frame (val), UIStyle (val)
        u300.touch = u300.isTouch()

        if not u300.touch then
            if UIStyle.GamepadUI.isPad() then
                local ViewportSize = CurrentCamera.ViewportSize
                UIScale.Scale = math.clamp(ViewportSize.Y / 900, 1, 1.25)
                Frame.Position = UDim2.new(0.5, 0, 1, -math.floor((math.max(14, ViewportSize.Y * 0.045))))

                return
            end

            UIScale.Scale = 1
            Frame.Position = UDim2.new(0.5, 0, 1, -14)

            return
        end

        UIScale.Scale = math.clamp(CurrentCamera.ViewportSize.X * 0.52 / 640, 0.63, 0.9)
        local Parent = ScreenGui.Parent and ScreenGui.Parent:FindFirstChild("TouchGui")
        local JumpButton = Parent and Parent:FindFirstChild("JumpButton", true)
        local v1 = 0

        if JumpButton then
            if u334 ~= JumpButton then
                u334 = JumpButton
                ;(JumpButton:GetPropertyChangedSignal("AbsolutePosition")):Connect(fitBar)
            end

            local AbsolutePosition = JumpButton.AbsolutePosition
            local AbsoluteSize = JumpButton.AbsoluteSize
            local v2 = ScreenGui.AbsolutePosition.Y + ScreenGui.AbsoluteSize.Y - 8
                - Frame.AbsoluteSize.Y

            if v2 < AbsolutePosition.Y + AbsoluteSize.Y then
                v2 = (ScreenGui.AbsoluteSize.X - Frame.AbsoluteSize.X) / 2
                v1 = math.min(0, (math.max(4 - v2, AbsolutePosition.X - 6 - (ScreenGui.AbsolutePosition.X + v2 + Frame.AbsoluteSize.X))))
            end
        end

        Frame.Position = UDim2.new(0.5, v1, 1, -8)
    end
end

fitBar()

do
    local v17 = fitBar
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v17)

    v17 = fitBar
    ;(workspace:GetAttributeChangedSignal("PadTest")):Connect(v17)

    v17 = fitBar
    ;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(v17)

    v17 = fitBar
    ;(Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(v17)
end

local function v18(a1, a2, a3, a4, a5)
    -- Line: 1063
    -- upvalues: u114 (val)
    -- types: a1: userdata, a2: string, a3: CFrame, a4: CFrame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = a3
    TextLabel.Size = a4
    TextLabel.FontFace = u114
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.5
    TextLabel.TextXAlignment = a5
    TextLabel.TextScaled = true
    TextLabel.Parent = a1

    return TextLabel
end

local function panel(a1, a2) -- Line: 1078; types: a1: userdata, a2: CFrame
    local Frame = Instance.new("Frame")
    Frame.Size = a2
    Frame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
    Frame.BackgroundTransparency = 0.3
    local v1 = Instance.new("UICorner", Frame)
    v1.CornerRadius = UDim.new(0, 8)
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 255, 255)
    UIStroke.Transparency = 0.85
    UIStroke.Parent = Frame
    Frame.Parent = a1

    return Frame
end

local u374 = nil
local u375 = nil
local u376 = nil
local u377 = {}

local function slot(a1)
    -- Line: 1097
    -- upvalues: u377 (val), panel (val), Frame (val), makeIcon (val), u114 (val), Keybinds (val), u300 (val)
    -- upvalues: UIStyle (val), u376 (ref), u374 (ref), u375 (ref)
    -- types: a1: number
    local v1 = u377[a1]

    if v1 then
        return v1
    end

    local v2 = panel(Frame, UDim2.fromOffset(70, 70))
    v2.LayoutOrder = a1
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = v2
    local v3 = makeIcon(v2)
    v3.Size = UDim2.new(1, -6, 1, -18)
    v3.Position = UDim2.fromOffset(3, 3)
    local v4 = UDim2.fromOffset(5, 3)
    local v5 = UDim2.fromOffset(14, 13)
    local Left = Enum.TextXAlignment.Left
    local v6 = Instance.new("TextLabel")
    v6.Name = "Key"
    v6.BackgroundTransparency = 1
    v6.Position = v4
    v6.Size = v5
    v6.FontFace = u114
    v6.TextColor3 = Color3.new(1, 1, 1)
    v6.TextStrokeTransparency = 0.5
    v6.TextXAlignment = Left
    v6.TextScaled = true
    v6.Parent = v2
    v6.Text = Keybinds.label("slot" .. a1)
    local Key = v2:FindFirstChild("Key")
    Key.Visible = not u300.touch and not UIStyle.GamepadUI.isPad()
    v4 = UDim2.new(1, -38, 0, 3)
    v5 = UDim2.fromOffset(34, 14)
    local Right = Enum.TextXAlignment.Right
    v6 = Instance.new("TextLabel")
    v6.Name = "Count"
    v6.BackgroundTransparency = 1
    v6.Position = v4
    v6.Size = v5
    v6.FontFace = u114
    v6.TextColor3 = Color3.new(1, 1, 1)
    v6.TextStrokeTransparency = 0.5
    v6.TextXAlignment = Right
    v6.TextScaled = true
    v6.Parent = v2
    v5 = UDim2.new(0, 3, 1, -15)
    local v7 = UDim2.new(1, -6, 0, 12)
    local Center = Enum.TextXAlignment.Center
    v4 = Instance.new("TextLabel")
    v4.Name = "Name"
    v4.BackgroundTransparency = 1
    v4.Position = v5
    v4.Size = v7
    v4.FontFace = u114
    v4.TextColor3 = Color3.new(1, 1, 1)
    v4.TextStrokeTransparency = 0.5
    v4.TextXAlignment = Center
    v4.TextScaled = true
    v4.Parent = v2
    v4.TextColor3 = Color3.fromRGB(210, 215, 222)

    if u300.touch then
        v4.Visible = false
        v3.Size = UDim2.new(1, -6, 1, -6)
        v6.TextSize = 18
        v6.Size = UDim2.fromOffset(44, 20)
        v6.Position = UDim2.new(1, -48, 0, 2)
    end

    local TextButton = Instance.new("TextButton")
    TextButton.BackgroundTransparency = 1
    TextButton.Text = ""
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.ZIndex = 5
    TextButton.Parent = v2

    TextButton.Activated:Connect(function() -- Line: 1127; upvalues: u376 (upval), u374 (upval), a1 (val)
        if not u376() then
            u374(a1)
        end
    end)

    TextButton.InputBegan:Connect(function(a1_2) -- Line: 1132; upvalues: u375 (upval), a1 (val)
        u375(a1, a1_2)
    end)

    v1 = {
        n = 0,
        key = "",
        frame = v2,
        icon = v3,
        count = v6,
        name = v4,
        scale = UIScale,
        stroke = v2:FindFirstChildOfClass("UIStroke"),
    }
    u377[a1] = v1

    return v1
end

local u379 = ""
local u380 = false
local u381 = {}
local u382 = {}
local u383 = nil

local function paintSelected() -- Line: 1145; upvalues: u377 (val), u108 (ref), u383 (ref), UIStyle (val), u300 (val)
    local stroke, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in u377, v3, v4 do
        v1 = false

        if u108 ~= nil then
            v1 = j.key == u108
        end

        stroke = j.stroke
        v2 = if not v1 then Color3.new(1, 1, 1) else Color3.fromRGB(120, 220, 255)
        stroke.Color = v2
        v2 = if not v1 then 0.85 else 0
        j.stroke.Transparency = v2
        v2 = if not v1 then 1 else 2.5
        j.stroke.Thickness = v2
    end

    local v5 = u383 and u377[u383]

    if v5 then
        v5.stroke.Color = UIStyle.WARM
        v5.stroke.Transparency = 0
        v5.stroke.Thickness = 2.5
    end

    if u300.sync then
        u300.sync()
    end
end

local function showBag(a1)
    -- Line: 1162
    -- upvalues: u382 (ref), u381 (val), slot (val), u380 (ref), u287 (ref), TweenService (val), u377 (val), u379 (ref)
    -- upvalues: u108 (ref), paintSelected (val)
    -- types: a1: table
    local count, key_2, n, n_3, v1, v2, v3, v4
    u382 = a1
    local v5 = {}

    table.clear(u381)

    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1, v6, v7 do
        if type(j.cap) == "number" then
            n = j.n

            if j.cap <= n then
                u381[j.key] = true
            end
        end

        v3 = slot(i)
        v3.frame.Visible = not u380

        u287(v3.icon, j.key, j.color or Color3.new(0.6, 0.6, 0.6))

        v3.count.Text = "x" .. j.n
        count = v3.count
        v4 = if not j.gift then Color3.new(1, 1, 1) else Color3.fromRGB(255, 116, 116)
        count.TextColor3 = v4
        v3.name.Text = j.name

        if v3.key == j.key and v3.n < j.n then
            v3.scale.Scale = 1.18
            TweenService:Create(
                v3.scale,
                TweenInfo.new(0.2, Enum.EasingStyle.Back),
                {Scale = 1}
            ):Play()
        end

        key_2 = j.key
        n_3 = j.n
        v3.key = key_2
        v3.n = n_3

        table.insert(v5, j.name .. " x" .. j.n)
    end

    v7 = #v8 + 1
    local v9 = #u377

    for k = v7, v9 do
        u377[k].frame.Visible = false
        v1 = u377[k]
        v2 = u377[k]
        v1.key = ""
        v2.n = 0
    end

    u379 = table.concat(v5, ", ")

    if u108 then
        v5 = false
        v6 = nil
        v7 = nil

        for n2, m in v8, v6, v7 do
            v5 = v5 or m.key == u108
        end

        if not v5 then
            u108 = nil
        end
    end

    paintSelected()
end

function u374(a1)
    -- Line: 1200
    -- upvalues: u377 (val), u380 (ref), u108 (ref), Gather (val), Items (val), UIStyle (val), Keybinds (val)
    -- upvalues: u300 (val), mouseWords (val), paintSelected (val)
    -- types: a1: number
    local ShowToast, ShowToast_2, ShowToast_3, ShowToast_4, ShowToast_5, ShowToast_6, ShowToast_7, attack_3, key, v1,
        v2, v3, v4, v5
    local dispatch = 0

    while true do
        if dispatch < 34 then
            if dispatch < 17 then
                if dispatch < 8 then
                    if dispatch < 4 then
                        if not (dispatch < 2) then
                            dispatch = if dispatch < 3 then
                                if not v1.frame.Visible then 4 else 3
                            else
                                if v1.key ~= "" then 5 else 4
                        elseif dispatch < 1 then
                            v1 = u377[a1]
                            dispatch = if u380 then 4 else 1
                        else
                            dispatch = if not v1 then 4 else 2
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
                            return
                        else
                            dispatch = if u108 ~= v1.key then 7 else 6
                        end
                    else
                        key = if dispatch < 7 then nil else v1.key
                        dispatch = 8
                    end
                elseif dispatch < 12 then
                    if dispatch < 10 then
                        if dispatch < 9 then
                            u108 = key
                            Gather:FireServer("hold", u108)

                            v1 = u108
                            dispatch = if not v1 then 10 else 9
                        else
                            v1 = Items.def[u108]
                            dispatch = 10
                        end
                    elseif dispatch < 11 then
                        v2 = UIStyle.GamepadUI.isPad()
                        dispatch = if not v2 then 12 else 11
                    else
                        v2 = "Press " .. (Keybinds.hint("attack")) .. " to "
                        dispatch = 12
                    end
                elseif dispatch < 14 then
                    dispatch = if dispatch < 13 then
                        if not v1 then 21 else 13
                    else
                        if not v1.wear then 21 else 14
                elseif dispatch < 15 then
                    dispatch = if not u300.touch then 16 else 15
                elseif dispatch < 16 then
                    v4 = "Tap USE to put on the "
                    dispatch = 19
                else
                    dispatch = if not v2 then 18 else 17
                end
            elseif dispatch < 25 then
                if dispatch < 21 then
                    if dispatch < 19 then
                        v4 = if dispatch < 18 then v2 .. "put on the " else "Click to put on the "
                        dispatch = 19
                    elseif dispatch < 20 then
                        v3 = v4 .. v1.name
                        ShowToast = _G.ShowToast
                        dispatch = if not ShowToast then 67 else 20
                    else
                        ShowToast((mouseWords(v3)))

                        dispatch = 67
                    end
                elseif dispatch < 23 then
                    dispatch = if dispatch < 22 then
                        if not v1 then 30 else 22
                    else
                        if not Items.HEAL[v1.key] then 30 else 23
                elseif dispatch < 24 then
                    dispatch = if not u300.touch then 25 else 24
                else
                    v4 = "Tap USE to use the "
                    dispatch = 28
                end
            elseif dispatch < 29 then
                if dispatch < 27 then
                    if dispatch < 26 then
                        dispatch = if not v2 then 27 else 26
                    else
                        v4 = v2 .. "use the "
                        dispatch = 28
                    end
                elseif dispatch < 28 then
                    v4 = "Click to use the "
                    dispatch = 28
                else
                    v3 = v4 .. v1.name
                    ShowToast_2 = _G.ShowToast
                    dispatch = if not ShowToast_2 then 67 else 29
                end
            elseif dispatch < 31 then
                if dispatch < 30 then
                    ShowToast_2((mouseWords(v3)))

                    dispatch = 67
                else
                    dispatch = if not v1 then 39 else 31
                end
            elseif dispatch < 32 then
                dispatch = if not v1.tablet then 39 else 32
            elseif dispatch < 33 then
                dispatch = if not u300.touch then 34 else 33
            else
                v4 = "Tap OPEN to use the "
                dispatch = 37
            end
        elseif dispatch < 51 then
            if dispatch < 42 then
                if dispatch < 38 then
                    if dispatch < 36 then
                        if dispatch < 35 then
                            dispatch = if not v2 then 36 else 35
                        else
                            v4 = v2 .. "open the "
                            dispatch = 37
                        end
                    elseif dispatch < 37 then
                        v4 = "Click to open the "
                        dispatch = 37
                    else
                        v3 = v4 .. v1.name
                        ShowToast_3 = _G.ShowToast
                        dispatch = if not ShowToast_3 then 67 else 38
                    end
                elseif not (dispatch < 40) then
                    dispatch = if dispatch < 41 then
                        if not v1.hush then 48 else 41
                    else
                        if not v2 then 43 else 42
                elseif dispatch < 39 then
                    ShowToast_3((mouseWords(v3)))

                    dispatch = 67
                else
                    dispatch = if not v1 then 48 else 40
                end
            elseif dispatch < 46 then
                if dispatch < 44 then
                    if dispatch < 43 then
                        v3 = "Hold "
                            .. (Keybinds.hint("aim"))
                                .. " to aim, then " .. (Keybinds.hint("attack")) .. " to fire"
                        dispatch = 46
                    else
                        dispatch = if not u300.touch then 45 else 44
                    end
                else
                    v3 = if dispatch < 45 then
                        "Hold AIM, drag to aim, let go to fire"
                    else
                        "Hold right click to aim, then left click to fire"
                    dispatch = 46
                end
            elseif not (dispatch < 48) then
                dispatch = if dispatch < 49 then
                    if not v1 then 67 else 49
                else
                    if dispatch < 50 then
                        if not Items.LAUNCH[v1.key] then 67 else 50
                    else
                        if not v2 then 56 else 51
            elseif dispatch < 47 then
                ShowToast_4 = _G.ShowToast
                dispatch = if not ShowToast_4 then 67 else 47
            else
                ShowToast_4((mouseWords(v3)))

                dispatch = 67
            end
        elseif dispatch < 59 then
            if dispatch < 55 then
                if dispatch < 53 then
                    if dispatch < 52 then
                        v3 = Keybinds.hint("aim")
                        attack_3 = Keybinds.hint("attack")
                        dispatch = if v1.grip ~= "bow" then 53 else 52
                    else
                        v5 = "Hold " .. v3 .. " to draw and aim, then " .. attack_3 .. " to shoot"
                        dispatch = 54
                    end
                elseif dispatch < 54 then
                    v5 = "Hold " .. v3 .. " to aim, then " .. attack_3 .. " to throw"
                    dispatch = 54
                else
                    ShowToast_5 = _G.ShowToast
                    dispatch = if not ShowToast_5 then 67 else 55
                end
            elseif dispatch < 57 then
                if dispatch < 56 then
                    ShowToast_5((mouseWords(v5)))

                    dispatch = 67
                else
                    dispatch = if not u300.touch then 62 else 57
                end
            elseif dispatch < 58 then
                dispatch = if v1.grip ~= "bow" then 59 else 58
            else
                v3 = "Hold AIM to draw, drag to aim, let go to shoot"
                dispatch = 60
            end
        elseif dispatch < 63 then
            if dispatch < 61 then
                if dispatch < 60 then
                    v3 = "Hold AIM, drag to aim, let go to throw"
                    dispatch = 60
                else
                    ShowToast_6 = _G.ShowToast
                    dispatch = if not ShowToast_6 then 67 else 61
                end
            elseif dispatch < 62 then
                ShowToast_6((mouseWords(v3)))

                dispatch = 67
            else
                dispatch = if v1.grip ~= "bow" then 64 else 63
            end
        elseif dispatch < 65 then
            v3 = if dispatch < 64 then
                "Hold right click to draw and aim, then left click to shoot"
            else
                "Hold right click to aim, then left click to throw"
            dispatch = 65
        elseif dispatch < 66 then
            ShowToast_7 = _G.ShowToast
            dispatch = if not ShowToast_7 then 67 else 66
        else
            if not (dispatch < 67) then
                paintSelected()
                return
            end

            ShowToast_7((mouseWords(v3)))

            dispatch = 67
        end
    end
end

do
    local v19 = _G

    function v19.GatherSelected() -- Line: 1231; upvalues: u108 (ref)
        return u108
    end
end

do
    local u389 = {"slot1", "slot2", "slot3", "slot4", "slot5", "slot6", "slot7", "slot8", "slot9"}
    Keybinds.bind(
        "GatherSlot",
        u389,
        function(a1, a2, a3) -- Line: 1236; upvalues: LocalPlayer (val), u389 (val), Keybinds (val), u374 (ref)
            if a2 == Enum.UserInputState.Begin and not LocalPlayer:GetAttribute("InMenu") then
                for i, j in u389 do
                    if Keybinds.match(a3, j) then
                        u374(i)
                        break
                    end
                end
            end

            return Enum.ContextActionResult.Pass
        end
    )
end

Keybinds.onChanged(function() -- Line: 1247; upvalues: u377 (val), Keybinds (val)
    local Key

    for i, j in u377 do
        Key = j.frame:FindFirstChild("Key")

        if Key then
            Key.Text = Keybinds.label("slot" .. i)
        end
    end
end)

do
    local Frame_2 = Instance.new("Frame")
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Size = UDim2.fromOffset(62, 62)
    Frame_2.BackgroundColor3 = UIStyle.INK
    Frame_2.BackgroundTransparency = UIStyle.TILE_T
    Frame_2.ZIndex = 20
    Frame_2.Visible = false
    Frame_2.Parent = ScreenGui

    UIStyle.corner(Frame_2)
    UIStyle.stroke(Frame_2, 0, UIStyle.WARM)

    local u432 = makeIcon(Frame_2)
    u432.Size = UDim2.new(1, -6, 1, -6)
    u432.Position = UDim2.fromOffset(3, 3)
    u432.ZIndex = 21
    local UIScale_2 = Instance.new("UIScale")
    UIScale_2.Parent = Frame_2
    local u447 = nil
    local u448 = nil
    local u449 = ""
    local u450 = (-1 / 0)
    local u451 = 0

    function u376() -- Line: 1285; upvalues: u448 (ref), u450 (ref)
        local v1 = true

        if u448 == nil then
            v1 = os.clock() - u450 < 0.1
        end

        return v1
    end

    local function v20(a1) -- Line: 1289; upvalues: GuiService (val); types: a1: userdata
        return (Vector2.new(a1.Position.X, a1.Position.Y))
            + GuiService:GetGuiInset()
    end

    local function slotCentre(a1) -- Line: 1294; upvalues: u377 (val); types: a1: number
        local frame = u377[a1].frame
        return frame.AbsolutePosition + frame.AbsoluteSize / 2
    end

    local function slotAt(a1) -- Line: 1300; upvalues: Frame (val), u382 (ref), u377 (val); types: a1: userdata
        local AbsolutePosition = Frame.AbsolutePosition
        local AbsoluteSize_2 = Frame.AbsoluteSize

        if not (a1.X < AbsolutePosition.X - 40) then
            local X = a1.X

            if not (AbsolutePosition.X + AbsoluteSize_2.X + 40 < X)
                and not (a1.Y < AbsolutePosition.Y - 40) then
                local Y = a1.Y

                if not (AbsolutePosition.Y + AbsoluteSize_2.Y + 30 < Y) then
                    local frame, v1, v2
                    local v3 = nil
                    local v4 = (1 / 0)
                    local v5 = #u382

                    for i = 1, v5 do
                        v2 = u377[i]

                        if v2 and v2.frame.Visible then
                            frame = u377[i].frame
                            v1 = math.abs((frame.AbsolutePosition + frame.AbsoluteSize / 2).X - a1.X)

                            if v1 < v4 then
                                v3 = i
                                v4 = v1
                            end
                        end
                    end

                    return v3
                end
            end
        end

        return nil
    end

    local function dimSlot(a1, a2) -- Line: 1318; upvalues: u377 (val); types: a1: number, a2: boolean
        local v1 = u377[a1]

        if v1 then
            local v2 = if not a2 then 0 else 0.75
            v1.icon.ImageTransparency = v2
            v2 = if not a2 then 0 else 0.7
            v1.count.TextTransparency = v2
            v2 = if not a2 then 0 else 0.7
            v1.name.TextTransparency = v2
        end
    end

    local function startDrag(a1, a2)
        -- Line: 1327
        -- upvalues: u382 (ref), LocalPlayer (val), u447 (ref), u448 (ref), u449 (ref), u383 (ref), u451 (ref)
        -- upvalues: u287 (ref), u432 (val), Frame_2 (val), UIScale_2 (val), TweenService (val), u377 (val)
        -- upvalues: paintSelected (val)
        -- types: a1: number, a2: userdata
        local v1 = u382[a1]

        if v1 and not LocalPlayer:GetAttribute("InMenu") then
            local key = v1.key
            u448 = a1
            u449 = key
            u383 = a1
            u451 = u451 + 1

            u287(u432, v1.key, v1.color or Color3.new(0.6, 0.6, 0.6))

            Frame_2.Position = UDim2.fromOffset(a2.X, a2.Y)
            Frame_2.Visible = true
            UIScale_2.Scale = 0.9

            TweenService:Create(
                UIScale_2,
                TweenInfo.new(0.12, Enum.EasingStyle.Back),
                {Scale = 1.08}
            ):Play()

            v1 = u377[a1]

            if v1 then
                v1.icon.ImageTransparency = 0.75
                v1.count.TextTransparency = 0.7
                v1.name.TextTransparency = 0.7
            end

            paintSelected()

            return
        end

        u447 = nil
    end

    local function endDrag(a1)
        -- Line: 1344
        -- upvalues: u448 (ref), slotAt (val), u383 (ref), u450 (ref), u377 (val), u382 (ref), u449 (ref), showBag (val)
        -- upvalues: Gather (val), paintSelected (val), u451 (ref), TweenService (val), Frame_2 (val), UIScale_2 (val)
        -- types: a1: userdata?
        local v1

        if not u448 then
            return
        end

        local v2 = if not a1 then nil else slotAt(a1)
        u448 = nil
        u383 = nil
        u450 = os.clock()
        local v3 = #u377

        for i = 1, v3 do
            v1 = u377[i]

            if v1 then
                v1.icon.ImageTransparency = 0
                v1.count.TextTransparency = 0
                v1.name.TextTransparency = 0
            end
        end

        v3 = nil
        local v4 = nil
        v1 = nil

        for j, k in u382, v4, v1 do
            if k.key == u449 then
                v3 = j
            end
        end

        local u81 = v3

        if v3 and v2 and v2 ~= v3 and u382[v2] then
            v4 = table.clone(u382)
            table.insert(v4, v2, (table.remove(v4, v3)))
            showBag(v4)

            v1 = {}

            for n, m in v4 do
                table.insert(v1, m.key)
            end

            Gather:FireServer("order", v1)

            u81 = v2
        end

        paintSelected()

        u451 = u451 + 1
        local u90 = u451

        if not u81 or not u377[u81] then
            Frame_2.Visible = false
        else
            v4 = u81
            local frame = u377[v4].frame
            v2 = frame.AbsolutePosition + frame.AbsoluteSize / 2

            TweenService:Create(
                Frame_2,
                TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {Position = UDim2.fromOffset(v2.X, v2.Y)}
            ):Play()

            TweenService:Create(
                UIScale_2,
                TweenInfo.new(0.14, Enum.EasingStyle.Quad),
                {Scale = 1}
            ):Play()

            task.delay(
                0.14,
                function()
                    -- Line: 1382
                    -- upvalues: u451 (upval), u90 (val), Frame_2 (upval), u377 (upval), u81 (ref), TweenService (upval)
                    if u451 == u90 then
                        Frame_2.Visible = false
                        local v1 = u377[u81]
                        v1.scale.Scale = 1.12

                        TweenService:Create(
                            v1.scale,
                            TweenInfo.new(0.18, Enum.EasingStyle.Back),
                            {Scale = 1}
                        ):Play()
                    end
                end
            )
        end
    end

    function u375(a1, a2)
        -- Line: 1395
        -- upvalues: u447 (ref), u448 (ref), u377 (val), GuiService (val), startDrag (val)
        -- types: a1: number, a2: userdata
        local v1 = a2.UserInputType == Enum.UserInputType.Touch

        if not u447 and not u448 then
            if not v1 and a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return
            end

            local v2 = u377[a1]

            if v2 and v2.frame.Visible and v2.key ~= "" then
                local u19 = {i = a1}
                u19.at = (Vector2.new(a2.Position.X, a2.Position.Y))
                    + GuiService:GetGuiInset()
                u19.input = a2
                u19.touch = v1
                u19.t = os.clock()
                u447 = u19

                if v1 then
                    task.delay(
                        0.3,
                        function()
                            -- Line: 1407
                            -- upvalues: u447 (upval), u19 (val), u448 (upval), startDrag (upval), GuiService (upval)
                            if u447 == u19 and not u448 then
                                local v1 = startDrag
                                local i = u19.i
                                local input = u19.input

                                v1(i, (Vector2.new(input.Position.X, input.Position.Y)) + GuiService:GetGuiInset())
                            end
                        end
                    )
                end
            end
        end
    end

    UserInputService.InputChanged:Connect(function(a1)
        -- Line: 1415
        -- upvalues: u447 (ref), GuiService (val), UserInputService (val), endDrag (val), u448 (ref), startDrag (val)
        -- upvalues: Frame_2 (val), slotAt (val), u383 (ref), paintSelected (val)
        local v1
        local v2 = u447

        if not v2 then
            return
        end

        if not v2.touch then
            v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
        else
            local input = v2.input
            v1 = rawequal(a1, input)
        end

        if not v1 then
            return
        end

        v1 = (Vector2.new(a1.Position.X, a1.Position.Y)) + GuiService:GetGuiInset()

        if not v2.touch
            and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            u447 = nil
            endDrag(v1)

            return
        end

        if u448 then
            Frame_2.Position = UDim2.fromOffset(v1.X, v1.Y)
            v2 = slotAt(v1)

            if v2 ~= u383 then
                u383 = v2
                paintSelected()
            end

            return
        end

        if not v2.touch then
            if 6 < (v1 - v2.at).Magnitude then
                startDrag(v2.i, v1)
            end

            return
        end

        if not (14 < (v1 - v2.at).Magnitude) then
            return
        end

        u447 = nil
    end)

    UserInputService.InputEnded:Connect(function(a1)
        -- Line: 1448
        -- upvalues: u447 (ref), u448 (ref), endDrag (val), GuiService (val)
        local v1 = u447

        if not v1 then
            return
        end

        if v1.touch then
            local input = v1.input

            if rawequal(a1, input)
                or not v1.touch and a1.UserInputType == Enum.UserInputType.MouseButton1 then
                u447 = nil

                if u448 then
                    endDrag((Vector2.new(a1.Position.X, a1.Position.Y)) + GuiService:GetGuiInset())
                end
            end
        elseif not v1.touch and a1.UserInputType == Enum.UserInputType.MouseButton1 then
            u447 = nil

            if u448 then
                endDrag((Vector2.new(a1.Position.X, a1.Position.Y)) + GuiService:GetGuiInset())
            end
        end
    end)
end

local TextButton = Instance.new("TextButton")
TextButton.Name = "CarryPill"
_G.CarryPill = TextButton
TextButton.AnchorPoint = Vector2.new(0.5, 1)
TextButton.Position = UDim2.new(0.5, 0, 1, -90)
TextButton.Size = UDim2.fromOffset(128, 32)
local UIScale_3 = Instance.new("UIScale")
UIScale_3.Parent = TextButton
TextButton.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
TextButton.BackgroundTransparency = 0.45
TextButton.AutoButtonColor = false
TextButton.Text = ""
TextButton.Visible = false
TextButton.Parent = ScreenGui

do
    local v21 = Instance.new("UICorner", TextButton)
    v21.CornerRadius = UDim.new(0.5, 0)
end

local u509 = {}

for i = 1, 4 do
    v1 = makeIcon(TextButton)
    v1.Size = UDim2.fromOffset(28, 28)
    v1.Position = UDim2.fromOffset((i - 1) * 24 + 4, 2)
    u509[i] = v1
end

local Frame_3 = Instance.new("Frame")
Frame_3.Position = UDim2.fromOffset(60, 7)
Frame_3.Size = UDim2.fromOffset(18, 18)
Frame_3.BackgroundTransparency = 1
Frame_3.Parent = TextButton

do
    local v22 = Instance.new("UICorner", Frame_3)
    v22.CornerRadius = UDim.new(0, 4)
    v22 = Instance.new("UIStroke")
    v22.Color = Color3.fromRGB(220, 224, 230)
    v22.Transparency = 0.3
    v22.Parent = Frame_3
end

v1 = UDim2.fromOffset(0, 2)
local v23 = UDim2.new(1, 0, 1, -4)
local v24 = Enum.TextXAlignment.Center
local v25 = Instance.new("TextLabel")
v25.Name = "Key"
v25.BackgroundTransparency = 1
v25.Position = v1
v25.Size = v23
v25.FontFace = u114
v25.TextColor3 = Color3.new(1, 1, 1)
v25.TextStrokeTransparency = 0.5
v25.TextXAlignment = v24
v25.TextScaled = true
v25.Parent = Frame_3
v25.Text = Keybinds.label("dropCarried")
v25 = UDim2.fromOffset(83, 9)
v1 = UDim2.fromOffset(38, 14)
v23 = Enum.TextXAlignment.Left
local u609 = Instance.new("TextLabel")
u609.Name = "Drop"
u609.BackgroundTransparency = 1
u609.Position = v25
u609.Size = v1
u609.FontFace = u114
u609.TextColor3 = Color3.new(1, 1, 1)
u609.TextStrokeTransparency = 0.5
u609.TextXAlignment = v23
u609.TextScaled = true
u609.Parent = TextButton
u609.Text = "Drop"
u609.TextColor3 = Color3.fromRGB(215, 220, 226)

function v25(a1) -- Line: 1499; upvalues: Gather (val); types: a1: boolean
    Gather:FireServer("drop", a1)
end

function v1()
    -- Line: 1503
    -- upvalues: u300 (val), UIScale_3 (val), TextButton (val), UIStyle (val), CurrentCamera (val), Frame_3 (val)
    -- upvalues: Keybinds (val)
    local touch = u300.touch
    UIScale_3.Scale = if not touch then 1 else 1.3
    TextButton.Position = UDim2.new(0.5, 0, 1, if not touch then -90 else -66)

    if not touch and UIStyle.GamepadUI.isPad() then
        local Y = CurrentCamera.ViewportSize.Y
        TextButton.Position = UDim2.new(0.5, 0, 1, -math.floor((math.max(14, Y * 0.045)) + (math.clamp(Y / 900, 1, 1.25)) * 70 + 6))
    end

    Frame_3.Visible = not touch
    local Key = Frame_3:FindFirstChild("Key")
    local dropHeld = if not UIStyle.GamepadUI.isPad() then
        Keybinds.label("dropCarried")
    else
        Keybinds.padLabel("dropHeld")
    Key.Text = dropHeld
end

v1()
Keybinds.onChanged(v1)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v1)
;(workspace:GetAttributeChangedSignal("PadTest")):Connect(v1)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 1520
    -- upvalues: LocalPlayer (val), Keybinds (val), Items (val), Gather (val)
    local Character = LocalPlayer.Character

    if not a2
        and Keybinds.match(a1, "carry")
        and Character
        and Character:GetAttribute("InShip") == nil
        and Items.isKey((Character:GetAttribute("Held"))) then
        Gather:FireServer("dropKey")
    end
end)

TextButton.Activated:Connect(function() -- Line: 1526; upvalues: Gather (val)
    Gather:FireServer("drop", false)
end)

do
    local u675 = nil
    Keybinds.bind(
        "GatherDropHeld",
        "dropHeld",
        function(a1, a2, a3)
            -- Line: 1535
            -- upvalues: UserInputService (val), u675 (ref), LocalPlayer (val), Gather (val), u108 (ref)
            if UserInputService:GetFocusedTextBox() then
                u675 = nil
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                u675 = os.clock()
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.End and u675 then
                local v1 = true

                if not (0.45 < os.clock() - u675) then
                    v1 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
                end

                u675 = nil
                local Character = LocalPlayer.Character

                if Character
                    and not LocalPlayer:GetAttribute("InMenu")
                    and Character:GetAttribute("InShip") == nil
                    and Character:GetAttribute("Exo") == nil then
                    if 0 < (Character:GetAttribute("Carrying") or 0) then
                        Gather:FireServer("drop", v1)
                    elseif u108 then
                        Gather:FireServer("dropHeld", v1)
                    end

                    return Enum.ContextActionResult.Pass
                end

                return Enum.ContextActionResult.Pass
            end

            return Enum.ContextActionResult.Pass
        end
    )
end

local function padFree() -- Line: 1564; upvalues: LocalPlayer (val), u380 (ref), UIStyle (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = not LocalPlayer:GetAttribute("InMenu")

        if v1 then
            v1 = false

            if Character:GetAttribute("InShip") == nil then
                v1 = false

                if Character:GetAttribute("Exo") == nil then
                    v1 = false

                    if Character:GetAttribute("InMech") == nil then
                        v1 = false

                        if Character:GetAttribute("RigFly") ~= true then
                            v1 = not u380 and not UIStyle.GamepadUI.anyOpen()
                        end
                    end
                end
            end
        end
    end

    return v1
end

do
    local u686 = nil
    Keybinds.bindPad(
        "GatherPadDrop",
        "dropHeld",
        function(a1, a2, a3)
            -- Line: 1570
            -- upvalues: padFree (val), UIStyle (val), u686 (ref), LocalPlayer (val), Gather (val), u108 (ref)
            if a2 == Enum.UserInputState.Begin then
                if padFree() and not UIStyle.GamepadUI.promptOn(a3.KeyCode) then
                    u686 = os.clock()
                    return Enum.ContextActionResult.Sink
                end

                u686 = nil

                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.End and u686 then
                local v1 = 0.45 < os.clock() - u686
                u686 = nil
                local Character = LocalPlayer.Character

                if not Character then
                    if u108 and padFree() then
                        Gather:FireServer("dropHeld", v1)
                    end
                elseif 0 < (Character:GetAttribute("Carrying") or 0) then
                    Gather:FireServer("drop", v1)
                elseif u108 and padFree() then
                    Gather:FireServer("dropHeld", v1)
                end

                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end
    )
end

Keybinds.bindPad(
    "GatherPadSlot",
    {"slotPrev", "slotNext"},
    function(a1, a2, a3)
        -- Line: 1591
        -- upvalues: padFree (val), Keybinds (val), LocalPlayer (val), u377 (val), u108 (ref), u374 (ref)
        if a2 == Enum.UserInputState.Begin and padFree() then
            local v1, v2, v3

            if a3.KeyCode == Keybinds.pad("descend") then
                local Character = LocalPlayer.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                if Humanoid and (Humanoid:GetState()) == Enum.HumanoidStateType.Swimming then
                    return Enum.ContextActionResult.Pass
                end

                if Character then
                    if Character:GetAttribute("WingFly") ~= true and Character:GetAttribute("STFly") == nil then
                        v1 = 0
                        v2 = 0

                        for i, j in u377 do
                            if j.frame.Visible and j.key ~= "" then
                                v1 = i

                                if j.key == u108 then
                                    v2 = i
                                end
                            end
                        end

                        if v1 == 0 then
                            return Enum.ContextActionResult.Sink
                        end

                        v3 = (v2 + (if a3.KeyCode ~= Keybinds.pad("slotPrev") then 1 else -1))
                            % (v1 + 1)

                        if v3 ~= 0 then
                            u374(v3)
                        elseif v2 ~= 0 then
                            u374(v2)
                        end

                        return Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end
            end

            v1 = 0
            v2 = 0

            for k, n in u377 do
                if n.frame.Visible and n.key ~= "" then
                    v1 = k

                    if n.key == u108 then
                        v2 = k
                    end
                end
            end

            if v1 == 0 then
                return Enum.ContextActionResult.Sink
            end

            v3 = (v2 + (if a3.KeyCode ~= Keybinds.pad("slotPrev") then 1 else -1)) % (v1 + 1)

            if v3 ~= 0 then
                u374(v3)
            elseif v2 ~= 0 then
                u374(v2)
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end
)

local u703 = false
local u704 = nil
local u705 = 0

local function stopOrder() -- Line: 1630; upvalues: u703 (ref), UIStyle (val), u704 (ref)
    if u703 then
        u703 = false
        UIStyle.panelOpen(false, "hotbar")

        if u704 then
            u704.Visible = false
        end
    end
end

local function v26(a1) -- Line: 1639; upvalues: u377 (val); types: a1: number
    if u377[a1] then
        return (u377[a1].frame:FindFirstChildOfClass("TextButton"))
    end

    return nil
end

do
    local function moveItem(a1)
        -- Line: 1642
        -- upvalues: GuiService (val), u377 (val), u382 (ref), u705 (ref), showBag (val), Gather (val)
        -- types: a1: number
        local v1, v2, v3, v4
        local SelectedObject = GuiService.SelectedObject

        for i, j in u377 do
            if SelectedObject and SelectedObject:IsDescendantOf(j.frame) then
                v2 = i + a1

                if u382[i] and u382[v2] then
                    v3 = os.clock() - u705

                    if not (v3 < 0.12) then
                        u705 = os.clock()
                        v3 = table.clone(u382)
                        v4 = v3[v2]
                        v1 = v3[i]
                        v3[i] = v4
                        v3[v2] = v1

                        showBag(v3)

                        v4 = {}

                        for k, n in v3 do
                            table.insert(v4, n.key)
                        end

                        Gather:FireServer("order", v4)

                        if u377[v2] then
                            return (u377[v2].frame:FindFirstChildOfClass("TextButton"))
                        end

                        return nil
                    end
                end

                return SelectedObject
            end
        end

        return SelectedObject
    end

    local v27 = _G

    function v27.HotbarOrder()
        -- Line: 1664
        -- upvalues: u703 (ref), padFree (val), u382 (ref), mouseWords (val), UIStyle (val), u704 (ref), u114 (val)
        -- upvalues: ScreenGui (val), Frame (val), u377 (val), moveItem (val), stopOrder (val), LocalPlayer (val)
        -- upvalues: u380 (ref)
        if not u703 and padFree() then
            if #u382 < 2 then
                local ShowToast = _G.ShowToast

                if ShowToast then
                    ShowToast((mouseWords("You need two items in the hotbar to move them")))
                end

                return
            end

            local GamepadUI = UIStyle.GamepadUI
            local v1 = u704

            if not v1 then
                v1 = Instance.new("TextLabel")
                v1.Name = "OrderTip"
                v1.AnchorPoint = Vector2.new(0.5, 1)
                v1.Size = UDim2.fromOffset(380, 34)
                v1.BackgroundColor3 = UIStyle.INK
                v1.BackgroundTransparency = UIStyle.TILE_T
                v1.FontFace = u114
                v1.TextColor3 = UIStyle.WHITE
                v1.TextSize = 16

                UIStyle.corner(v1)
                UIStyle.stroke(v1, 0.7)

                v1.Parent = ScreenGui
                u704 = v1
            end

            v1.Text = ("%* / %*  move the item    ·    %*  done"):format(GamepadUI.cap(Enum.KeyCode.ButtonL1), GamepadUI.cap(Enum.KeyCode.ButtonR1), (GamepadUI.cap(Enum.KeyCode.ButtonB)))
            v1.Position = UDim2.new(0.5, 0, 0, Frame.AbsolutePosition.Y - ScreenGui.AbsolutePosition.Y - 14)
            v1.Visible = true
            u703 = true
            local panelOpen = UIStyle.panelOpen
            local TextButton = if not u377[1] then
                nil
            else
                u377[1].frame:FindFirstChildOfClass("TextButton")

            panelOpen(true, "hotbar", Frame, TextButton, moveItem, stopOrder)

            task.spawn(function()
                -- Line: 1693
                -- upvalues: u703 (upval), LocalPlayer (upval), u380 (upval), Frame (upval), u382 (upval)
                -- upvalues: GamepadUI (val), UIStyle (upval), u704 (upval)
                local Character, Humanoid

                while u703 do
                    Character = LocalPlayer.Character
                    Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                    if not Character
                        or not Humanoid
                        or Humanoid.Health <= 0
                        or LocalPlayer:GetAttribute("InMenu")
                        or u380
                        or not Frame.Visible
                        or #u382 == 0
                        or Character:GetAttribute("Transforming") ~= nil
                        or Character:GetAttribute("Downed") ~= nil
                        or Character:GetAttribute("CarriedBy") ~= nil then
                        if u703 then
                            u703 = false
                            UIStyle.panelOpen(false, "hotbar")

                            if u704 then
                                u704.Visible = false
                            end
                        end
                    elseif not GamepadUI.isPad() and u703 then
                        u703 = false
                        UIStyle.panelOpen(false, "hotbar")

                        if u704 then
                            u704.Visible = false
                        end
                    end

                    task.wait(0.3)
                end
            end)
        end
    end
end

UIStyle.GamepadUI.onChange(function() -- Line: 1706; upvalues: UIStyle (val), u377 (val), u300 (val)
    local Key
    local v1 = UIStyle.GamepadUI.isPad()
    local v2 = nil
    local v3 = nil

    for i, j in u377, v2, v3 do
        Key = j.frame:FindFirstChild("Key")

        if Key then
            Key.Visible = not u300.touch and not v1
        end
    end
end)

local u727 = 0

local function onDropKey(a1, a2, a3)
    -- Line: 1718
    -- upvalues: LocalPlayer (val), u727 (ref), Gather (val)
    -- types: a1: string, a3: userdata
    if a3.KeyCode ~= Enum.KeyCode.ButtonB then
        if a2 == Enum.UserInputState.Begin then
            u727 = os.clock()
        elseif a2 == Enum.UserInputState.End then
            Gather:FireServer("drop", 0.45 < os.clock() - u727)
        end

        return Enum.ContextActionResult.Sink
    end

    local Character = LocalPlayer.Character

    if Character and Character:GetAttribute("Exo") ~= nil then
        if a2 == Enum.UserInputState.Begin then
            u727 = os.clock()
        elseif a2 == Enum.UserInputState.End then
            Gather:FireServer("drop", 0.45 < os.clock() - u727)
        end

        return Enum.ContextActionResult.Sink
    end

    return Enum.ContextActionResult.Pass
end

local u729 = false

do
    local function refreshCarry()
        -- Line: 1734
        -- upvalues: LocalPlayer (val), PlanetNodes (val), TextButton (val), u300 (val), Frame_3 (val), u609 (val)
        -- upvalues: u509 (val), u287 (ref), u729 (ref), Keybinds (val), onDropKey (val)
        local v1, v2
        local Character = LocalPlayer.Character
        local v3 = {}

        if Character then
            for i, j in Character:GetChildren() do
                if j:IsA("BasePart")
                    and PlanetNodes.Items[j.Name]
                    and j:FindFirstChild("CarryWeld") then
                    table.insert(v3, j)
                end
            end
        end

        TextButton.Visible = 0 < (Character and Character:GetAttribute("Carrying") or 0)
        local v4 = math.max(0, (math.min(#v3, 4)) - 2) * 24
        local v5 = if not u300.touch then 0 else 24
        TextButton.Size = UDim2.fromOffset(v4 + 128 - v5, 32)
        Frame_3.Position = UDim2.fromOffset(v4 + 60, 7)
        u609.Position = UDim2.fromOffset(v4 + 83 - v5, 9)
        local v6 = nil
        local v7 = nil

        for k, n in u509, v6, v7 do
            v5 = v3[k]
            v2 = v5 ~= nil
            n.Visible = v2

            if v5 then
                u287(n, v5.Name, v5.Color)
            end
        end

        if not (v1 > 0) then
            if v1 == 0 and u729 then
                u729 = false
                Keybinds.unbind("GatherDrop")
            end
        elseif not u729 then
            u729 = true
            Keybinds.bind("GatherDrop", "dropCarried", onDropKey, nil, Enum.KeyCode.ButtonB)
        elseif v1 == 0 and u729 then
            u729 = false
            Keybinds.unbind("GatherDrop")
        end

        if u300.sync then
            u300.sync()
        end
    end

    local function exoHud(a1) -- Line: 1773; upvalues: LocalPlayer (val), ScreenGui (val); types: a1: userdata?
        local v1
        local v2 = a1 or LocalPlayer.Character

        if v2 ~= nil then
            v1 = false

            if v2:GetAttribute("Exo") == nil then
                if not LocalPlayer:GetAttribute("FlightCam") then
                    v1 = false

                    if LocalPlayer:GetAttribute("InMenu") ~= true then
                        v1 = LocalPlayer:GetAttribute("Transition") ~= true
                    end
                else
                    v1 = false

                    if v2 ~= nil then
                        if v2:GetAttribute("WingFly") == true then
                            v1 = false

                            if LocalPlayer:GetAttribute("InMenu") ~= true then
                                v1 = LocalPlayer:GetAttribute("Transition") ~= true
                            end
                        else
                            v1 = false

                            if v2:GetAttribute("STFly") ~= nil then
                                v1 = false

                                if LocalPlayer:GetAttribute("InMenu") ~= true then
                                    v1 = LocalPlayer:GetAttribute("Transition") ~= true
                                end
                            end
                        end
                    end
                end
            end
        elseif not LocalPlayer:GetAttribute("FlightCam") then
            v1 = false

            if LocalPlayer:GetAttribute("InMenu") ~= true then
                v1 = LocalPlayer:GetAttribute("Transition") ~= true
            end
        else
            v1 = false

            if v2 ~= nil then
                if v2:GetAttribute("WingFly") == true then
                    v1 = false

                    if LocalPlayer:GetAttribute("InMenu") ~= true then
                        v1 = LocalPlayer:GetAttribute("Transition") ~= true
                    end
                else
                    v1 = false

                    if v2:GetAttribute("STFly") ~= nil then
                        v1 = false

                        if LocalPlayer:GetAttribute("InMenu") ~= true then
                            v1 = LocalPlayer:GetAttribute("Transition") ~= true
                        end
                    end
                end
            end
        end

        ScreenGui.Enabled = v1
    end

    ;(LocalPlayer:GetAttributeChangedSignal("FlightCam")):Connect(function() -- Line: 1779; upvalues: exoHud (val)
        exoHud(nil)
    end)

    ;(LocalPlayer:GetAttributeChangedSignal("InMenu")):Connect(function() -- Line: 1782; upvalues: exoHud (val)
        exoHud(nil)
    end)

    ;(LocalPlayer:GetAttributeChangedSignal("Transition")):Connect(function() -- Line: 1785; upvalues: exoHud (val)
        exoHud(nil)
    end)

    local function formHud(a1)
        -- Line: 1789
        -- upvalues: u380 (ref), u108 (ref), showBag (val), u382 (ref)
        -- types: a1: userdata
        local v1 = true

        if (a1:GetAttribute("Form")) == nil then
            v1 = true

            if a1:GetAttribute("Strapped") == nil then
                v1 = a1:GetAttribute("LabSeat") ~= nil
            end
        end

        if v1 == u380 then
            return
        end

        u380 = v1

        if v1 then
            u108 = nil
        end

        showBag(u382)
    end

    function v26(a1)
        -- Line: 1801
        -- upvalues: exoHud (val), formHud (val), refreshCarry (val), PlanetNodes (val)
        -- types: a1: userdata
        (a1:GetAttributeChangedSignal("Exo")):Connect(function() -- Line: 1802; upvalues: exoHud (upval), a1 (val)
            exoHud(a1)
        end)

        ;(a1:GetAttributeChangedSignal("WingFly")):Connect(function() -- Line: 1805; upvalues: exoHud (upval), a1 (val)
            exoHud(a1)
        end)

        exoHud(a1)

        for i, j in {"Form", "Strapped", "LabSeat"} do
            (a1:GetAttributeChangedSignal(j)):Connect(function() -- Line: 1810; upvalues: formHud (upval), a1 (val)
                formHud(a1)
            end)
        end

        formHud(a1)

        ;(a1:GetAttributeChangedSignal("Carrying")):Connect(function() -- Line: 1815; upvalues: refreshCarry (upval)
            refreshCarry()
            task.delay(0.15, refreshCarry)
        end)

        a1.ChildAdded:Connect(function(a1) -- Line: 1819; upvalues: PlanetNodes (upval), refreshCarry (upval)
            if PlanetNodes.Items[a1.Name] then
                task.defer(refreshCarry)
            end
        end)

        refreshCarry()
    end
end

LocalPlayer.CharacterAdded:Connect(v26)

if LocalPlayer.Character then
    v26(LocalPlayer.Character)
end

do
    local u776 = Color3.fromRGB(110, 230, 120)
    local u781 = Color3.fromRGB(240, 80, 70)
    local Folder_2 = Instance.new("Folder")
    Folder_2.Name = "SaplingGhost"
    local u786 = {}

    local function v28(a1, a2, a3, a4)
        -- Line: 1839
        -- upvalues: Folder_2 (val), u786 (val)
        -- types: a2: vector, a3: Vector2, a4: boolean?
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CastShadow = false
        Part.Material = Enum.Material.SmoothPlastic
        Part.Transparency = 0.3
        Part.Size = a2

        if a1 then
            Part.Shape = a1
        end

        if a4 then
            local SpecialMesh = Instance.new("SpecialMesh")
            SpecialMesh.MeshType = Enum.MeshType.Sphere
            SpecialMesh.Parent = Part
        end

        Part.Parent = Folder_2
        table.insert(
            u786,
            {part = Part, off = a3}
        )

        return Part
    end

    local v29 = CFrame.new(0, 0.1, 0)

    v28(nil, Vector3.new(1.7999999523162842, 0.699999988079071, 1.7999999523162842), v29, true)
    v28(nil, Vector3.new(0.30000001192092896, 2, 0.30000001192092896), CFrame.new(0, 1.1, 0))
    v28(Enum.PartType.Ball, Vector3.new(1.5, 1.5, 1.5), CFrame.new(0, 2.3, 0))

    local v30 = Enum.PartType.Cylinder
    local v31 = Vector3.new(0.08, PlanetNodes.PLANT_GAP, PlanetNodes.PLANT_GAP)
    local v32 = Instance.new("Part")
    v32.Anchored = true
    v32.CanCollide = false
    v32.CanTouch = false
    v32.CanQuery = false
    v32.CastShadow = false
    v32.Material = Enum.Material.SmoothPlastic
    v32.Transparency = 0.3
    v32.Size = v31

    if v30 then
        v32.Shape = v30
    end

    v32.Parent = Folder_2
    table.insert(
        u786,
        {
            part = v32,
            off = (CFrame.new(0, 0.08, 0)) * CFrame.Angles(0, 0, 1.5707963267948966),
        }
    )

    v32.Transparency = 0.65
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Size = UDim2.fromOffset(200, 22)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4.199999809265137, 0)
    BillboardGui.AlwaysOnTop = true
    local u866 = Instance.new("TextLabel")
    u866.Size = UDim2.fromScale(1, 1)
    u866.BackgroundTransparency = 1
    u866.FontFace = u114
    u866.TextSize = 14
    u866.TextColor3 = Color3.new(1, 1, 1)
    u866.TextStrokeTransparency = 0.3
    u866.Parent = BillboardGui
    BillboardGui.Parent = u786[3].part
    local u883 = {}
    local u884 = {}
    local u886 = RaycastParams.new()
    u886.FilterType = Enum.RaycastFilterType.Exclude
    local u888 = nil
    local u889 = 0

    local function aim()
        -- Line: 1888
        -- upvalues: LocalPlayer (val), UserInputService (val), CurrentCamera (val), u886 (val), Folder_2 (val)
        -- upvalues: Drops (val), Folder (val), Planet (val), PlanetShape (val), PlanetNodes (val), u889 (ref)
        local Character = LocalPlayer.Character
        local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
        local Character_2 = LocalPlayer.Character

        if v1 and Character_2 then
            local Origin, v2, v3, v4

            if not UserInputService.MouseEnabled then
                local UpVector = v1.CFrame.UpVector
                Origin = v1.Position + v1.CFrame.LookVector * 6 + UpVector * 4
                v2 = -UpVector * 30
            else
                local MouseLocation = UserInputService:GetMouseLocation()
                v4 = CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
                Origin = v4.Origin
                v2 = v4.Direction * 250
            end

            u886.FilterDescendantsInstances = {Character_2, Folder_2, Drops, Folder}
            local v5 = workspace:Raycast(Origin, v2, u886)

            if not v5 then
                return nil
            end

            v2 = Planet.nearest(v5.Position)
            local v6 = PlanetShape.get(v2)
            v3, v4 = v6:rest((v5.Position - v2.center).Unit, 1.5, v5.Position)
            v5 = PlanetNodes.baseAt(v2, v3, v4, u889)
            local Position_3 = v5.Position
            local v7 = ""

            if PlanetNodes.PLANT_RANGE < (Position_3 - v1.Position).Magnitude then
                v7 = "Too far away"
            elseif v6:wet(v4) then
                v7 = "Can't grow under water"
            elseif not PlanetNodes.inHall(v2.id, Position_3) then
                local v8 = nil
                local v9 = nil

                for i, j in PlanetNodes.planted, v8, v9 do
                    if (j.cf.Position - Position_3).Magnitude < PlanetNodes.PLANT_GAP then
                        v7 = "Too close to another tree"
                        break
                    end
                end

                if v7 == "" then
                    local kind
                    v8 = nil
                    v9 = nil

                    for k, n in PlanetNodes.live, v8, v9 do
                        kind = n.node.kind

                        if kind ~= "tree" and kind ~= "rock" and kind ~= "ore" and kind ~= "crystal" then
                            continue
                        end

                        if (n.node.cf.Position - Position_3).Magnitude
                            < PlanetNodes.PLANT_CLEAR + PlanetNodes.reach(n.node) then
                            v7 = "Too close to another tree"
                            break
                        end
                    end
                end
            else
                v7 = "Something is built there"
            end

            return {
                dir = v3,
                yaw = u889,
                ok = v7 == "",
                why = v7,
                base = v5,
            }
        end

        return nil
    end

    local function v33() -- Line: 1941; upvalues: LocalPlayer (val), u108 (ref)
        local Character = LocalPlayer.Character
        local v1 = false

        if u108 == "Sapling" then
            v1 = false

            if Character ~= nil then
                v1 = not Character:GetAttribute("Carrying") and not LocalPlayer:GetAttribute("InMenu")
            end
        end

        return v1
    end

    RunService.RenderStepped:Connect(function()
        -- Line: 1946
        -- upvalues: LocalPlayer (val), u108 (ref), Folder_2 (val), u888 (ref), aim (val), u776 (val), u781 (val)
        -- upvalues: u786 (val), u883 (val), u884 (val), u866 (val), BillboardGui (val)
        local Character = LocalPlayer.Character
        local v1 = false

        if u108 == "Sapling" then
            v1 = false

            if Character ~= nil then
                v1 = not Character:GetAttribute("Carrying") and not LocalPlayer:GetAttribute("InMenu")
            end
        end

        if not v1 then
            if Folder_2.Parent then
                Folder_2.Parent = nil
            end

            u888 = nil

            return
        end

        v1 = aim()
        u888 = v1

        if not v1 then
            Folder_2.Parent = nil
            return
        end

        local v2 = if not v1.ok then u781 else u776

        for i, j in u786 do
            j.part.Color = v2
            u883[i] = j.part
            u884[i] = v1.base * j.off
        end

        workspace:BulkMoveTo(u883, u884, Enum.BulkMoveMode.FireCFrameChanged)

        u866.Text = v1.why
        BillboardGui.Enabled = not v1.ok
        Folder_2.Parent = workspace
    end)

    local u928 = 0
    local u929 = 0
    local v34 = _G

    function v34.GatherUse()
        -- Line: 1977
        -- upvalues: LocalPlayer (val), u108 (ref), Items (val), PlanetNodes (val), u929 (ref), Gather (val), Sfx (val)
        -- upvalues: u928 (ref), mouseWords (val), u888 (ref), aim (val), BuildFX (val), u889 (ref)
        local v1
        local Character = LocalPlayer.Character
        local HealUse = _G.HealUse

        if HealUse
            and u108
            and Items.HEAL[u108]
            and Character
            and not Character:GetAttribute("Carrying")
            and not LocalPlayer:GetAttribute("InMenu") then
            return HealUse(u108)
        end

        if u108
            and PlanetNodes.Items[u108]
            and PlanetNodes.Items[u108].food
            and Character
            and not Character:GetAttribute("Carrying")
            and not LocalPlayer:GetAttribute("InMenu") then
            v1 = os.clock()

            if u929 <= v1 then
                u929 = os.clock() + 0.95
                local PlayAnimAction = _G.PlayAnimAction

                if PlayAnimAction then
                    PlayAnimAction("Eat")
                end

                local u54 = u108
                task.delay(
                    0.4,
                    function() -- Line: 1994; upvalues: Gather (upval), u54 (val), Character (val), Sfx (upval)
                        Gather:FireServer("eat", u54)

                        local Head = Character:FindFirstChild("Head")

                        if Head then
                            Sfx.at(Sfx.Eat, Head.Position)
                        end
                    end
                )
            end

            return true
        end

        local v2 = u108 and Items.def[u108]

        if v2
            and Character
            and not Character:GetAttribute("Carrying")
            and not LocalPlayer:GetAttribute("InMenu") then
            if v2.tablet then
                local BountyTablet = _G.BountyTablet

                if BountyTablet then
                    BountyTablet()
                end

                return true
            end

            if v2.wear then
                if os.clock() < u928 then
                    return true
                end

                if (Character:GetAttribute("Wear" .. v2.wear)) == v2.key then
                    v1 = "You're already wearing the " .. v2.name
                    local ShowToast = _G.ShowToast

                    if ShowToast then
                        ShowToast((mouseWords(v1)))
                    end

                    return true
                end

                if v2.wear ~= "Waist" and v2.wear ~= "Wrist" then
                    v1 = true

                    if v2.wear ~= "Head" then
                        v1 = v2.trophy == "Head"
                    end

                    local v3 = if not v1 then 1.3 else 1.15
                    u928 = (os.clock()) + v3
                    local PlayAnimAction_2 = _G.PlayAnimAction

                    if PlayAnimAction_2 then
                        PlayAnimAction_2(if not v1 then "DonTorso" else "DonHead")
                    end

                    local key = v2.key
                    task.delay(
                        if not v1 then 0.45 else 0.55,
                        function() -- Line: 2034; upvalues: Gather (upval), key (val)
                            Gather:FireServer("wear", key)
                        end
                    )

                    return true
                end

                u928 = os.clock() + 0.6
                Gather:FireServer("wear", v2.key)

                return true
            end
        end

        local Character_2 = LocalPlayer.Character
        v1 = false

        if u108 == "Sapling" then
            v1 = false

            if Character_2 ~= nil then
                v1 = not Character_2:GetAttribute("Carrying") and not LocalPlayer:GetAttribute("InMenu")
            end
        end

        if not v1 then
            return false
        end

        v1 = u888 or aim()

        if not v1 then
            local ShowToast_2 = _G.ShowToast

            if ShowToast_2 then
                ShowToast_2((mouseWords("Aim at the ground to plant the sapling")))
            end
        elseif v1.ok then
            Gather:FireServer("plant", v1.dir, v1.yaw)
            BuildFX.puff(v1.base.Position + v1.base.UpVector * 0.4, v1.base.UpVector, Color3.fromRGB(150, 122, 92), 0.7, 3)

            u889 = math.random() * 3.141592653589793 * 2
        else
            local why = v1.why
            local ShowToast_3 = _G.ShowToast

            if ShowToast_3 then
                ShowToast_3((mouseWords(why)))
            end
        end

        return true
    end

    local Part_3 = Instance.new("Part")
    Part_3.Name = "PickPrompt"
    Part_3.Anchored = true
    Part_3.CanCollide = false
    Part_3.CanTouch = false
    Part_3.CanQuery = false
    Part_3.Transparency = 1
    Part_3.Size = Vector3.new(0.5, 0.5, 0.5)
    local ProximityPrompt = Instance.new("ProximityPrompt")
    ProximityPrompt.ActionText = "Pick up"
    ProximityPrompt.ObjectText = ""
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
    ProximityPrompt.HoldDuration = 0
    ProximityPrompt.MaxActivationDistance = 20
    ProximityPrompt.RequiresLineOfSight = false
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom

    ProximityPrompt:SetAttribute("Icon", "hand")

    ProximityPrompt.Parent = Part_3
    local ObjectValue = Instance.new("ObjectValue")
    ObjectValue.Name = "GlowTarget"
    ObjectValue.Parent = ProximityPrompt

    local function biggest(a1) -- Line: 2091
        local Size
        local part = nil
        local v1 = 0

        if not a1 then
            return nil
        end

        for i, j in a1 do
            Size = j.part.Size

            if j.part.Parent and v1 < Size.X * Size.Y * Size.Z then
                part = j.part
                v1 = Size.X * Size.Y * Size.Z
            end
        end

        return part
    end

    local u976 = nil
    local u977 = nil
    local u978 = nil
    local u979 = nil
    local u980 = {}
    local Exo = require(v5:WaitForChild("Exo"))

    local function v35(a1, a2, a3, a4) -- Line: 2113; types: a1: number, a2: vector, a3: vector, a4: vector
        local v1 = a2 - a4 * a2:Dot(a4)

        if not (a1 < 2.5) and not (v1.Magnitude < 0.5) then
            return a1 * (1.35 - 0.35 * a3:Dot(v1.Unit))
        end

        return a1
    end

    local function halfUp(a1, a2) -- Line: 2122; types: a1: userdata, a2: vector
        local CFrame_2 = a1.CFrame
        local Size = a1.Size

        return ((math.abs((CFrame_2.RightVector:Dot(a2)))) * Size.X
            + (math.abs((CFrame_2.UpVector:Dot(a2)))) * Size.Y
            + (math.abs((CFrame_2.LookVector:Dot(a2)))) * Size.Z)
            / 2
    end

    local function dropName(a1) -- Line: 2127; upvalues: PlanetNodes (val); types: a1: userdata
        local v1 = PlanetNodes.Items[a1.Name]
        local Attribute = a1:GetAttribute("Of")

        if type(Attribute) == "string" then
            local Attribute_2 = a1:GetAttribute("OfJob")
            return Attribute
                .. "'s Skull"
                    .. (if type(Attribute_2) ~= "string" then
                        ""
                    else
                        if Attribute_2 == "" then "" else " (" .. Attribute_2 .. ")")
        end

        if v1 then
            return v1.name
        end

        return a1.Name
    end

    local function hidePick() -- Line: 2137; upvalues: Part_3 (val), u976 (ref), u977 (ref), u978 (ref), u979 (ref)
        Part_3.Parent = nil
        u976 = nil
        u977 = nil
        u978 = nil
        u979 = nil
    end

    local function exoGround(a1) -- Line: 2143; upvalues: Exo (val); types: a1: userdata
        local Exos
        local Attribute = a1:GetAttribute("Exo")
        local v1 = (if Attribute == nil then nil else workspace:FindFirstChild("Exos"))
            and Exos:FindFirstChild("Exo" .. (tostring(Attribute)))
        local v2 = v1 and v1:FindFirstChild("Hull")

        if v2 and v2:IsA("BasePart") then
            return v2.CFrame * Exo.HULL_OFF:Inverse()
        end

        return nil
    end

    local function updatePick()
        -- Line: 2151
        -- upvalues: LocalPlayer (val), Part_3 (val), u976 (ref), u977 (ref), u978 (ref), u979 (ref), exoGround (val)
        -- upvalues: Exo (val), ReplicatedStorage (val), Drops (val), PlanetNodes (val), u980 (val), u381 (val)
        -- upvalues: UIStyle (val), Keybinds (val), ProximityPrompt (val), dropName (val), ObjectValue (val)
        -- upvalues: halfUp (val), biggest (val), CurrentCamera (val)
        local Character = LocalPlayer.Character
        local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
        local Character_2 = LocalPlayer.Character
        local Humanoid = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")

        if v1
            and Character_2
            and Humanoid
            and not (Humanoid.Health <= 0)
            and not LocalPlayer:GetAttribute("InMenu") then
            local Magnitude, Magnitude_2, Magnitude_3, Position_2, v2, v3, v4, v5, v6, v7, v8, v9
            local Position = v1.Position
            local UpVector = v1.CFrame.UpVector
            local LookVector = v1.CFrame.LookVector
            v1 = exoGround(Character_2)
            local PICK_SHOW = 10

            if v1 then
                Position = v1 * Exo.PICK_AT
                UpVector = v1.UpVector
                LookVector = v1.LookVector
                PICK_SHOW = Exo.PICK_SHOW
            end

            local v10 = LookVector - UpVector * LookVector:Dot(UpVector)
            local Unit_2 = if not (0.01 < v10.Magnitude) then
                Vector3.new(0, 0, 0)
            else
                v10.Unit
            local v11 = os.clock()
            local v12 = (1 / 0)
            local v13 = nil
            local v14 = nil
            local cf = nil
            local v15 = nil
            local PassInfo = require(ReplicatedStorage.Shared.PassInfo)
            local Attribute = Character_2:GetAttribute("Carrying")
            local CARRY = if Character_2:GetAttribute("Exo") == nil then
                if not PassInfo.owns(LocalPlayer, "StrongBack") then 2 else PassInfo.CARRY
            else
                Exo.CARRY
            local v16 = false

            if type(Attribute) == "number" then
                v16 = CARRY <= Attribute
            end

            local TutorialPick = _G.TutorialPick

            for i, j in Drops:GetChildren() do
                if j:IsA("BasePart") and PlanetNodes.Items[j.Name] then
                    if not u980[j] then
                        v2 = j.Position - Position
                        Magnitude_3 = v2.Magnitude

                        if Magnitude_3 < PICK_SHOW and PlanetNodes.canReach(Position, j.Position) then
                            v7 = v2 - UpVector * v2:Dot(UpVector)
                            v4 = if Magnitude_3 < 2.5 then
                                Magnitude_3
                            else
                                if not (v7.Magnitude < 0.5) then
                                    Magnitude_3 * (1.35 - 0.35 * Unit_2:Dot(v7.Unit))
                                else
                                    Magnitude_3

                            if if not PlanetNodes.Items[j.Name].carry then
                                u381[j.Name]
                            else
                                v16 then
                                v4 = v4 + 1000
                            elseif j.Name == TutorialPick then
                                v4 = v4 - 100
                            end

                            if v4 < v12 then
                                v12 = v4
                                v13 = j
                            end
                        end
                    else
                        v4 = v11 - u980[j]

                        if not (v4 < 1) then
                            v2 = j.Position - Position
                            Magnitude_3 = v2.Magnitude

                            if Magnitude_3 < PICK_SHOW
                                and PlanetNodes.canReach(Position, j.Position) then
                                v7 = v2 - UpVector * v2:Dot(UpVector)
                                v4 = if Magnitude_3 < 2.5 then
                                    Magnitude_3
                                else
                                    if not (v7.Magnitude < 0.5) then
                                        Magnitude_3 * (1.35 - 0.35 * Unit_2:Dot(v7.Unit))
                                    else
                                        Magnitude_3

                                if if not PlanetNodes.Items[j.Name].carry then
                                    u381[j.Name]
                                else
                                    v16 then
                                    v4 = v4 + 1000
                                elseif j.Name == TutorialPick then
                                    v4 = v4 - 100
                                end

                                if v4 < v12 then
                                    v12 = v4
                                    v13 = j
                                end
                            end
                        end
                    end
                end
            end

            local live = if not v1 then PlanetNodes.live else {}
            local v17 = nil
            local v18 = nil

            for k, n in live, v17, v18 do
                if not PlanetNodes.PATCH[n.node.kind] then
                    if n.node.kind == "food" and n.node.variant == "berries" then
                        v4 = n.node.cf.Position - Position
                        Magnitude_2 = v4.Magnitude

                        if Magnitude_2 < 11 then
                            v8 = v4 - UpVector * v4:Dot(UpVector)
                            v6 = if Magnitude_2 < 2.5 then
                                Magnitude_2
                            else
                                if not (v8.Magnitude < 0.5) then
                                    Magnitude_2 * (1.35 - 0.35 * Unit_2:Dot(v8.Unit))
                                else
                                    Magnitude_2

                            if v6 < v12 then
                                v12 = v6
                                v13 = nil
                                v14 = n
                                cf = n.node.cf
                                v15 = nil
                            end
                        end
                    end
                elseif n.spots then
                    v3 = n.mask or 0
                    v5 = nil
                    v6 = nil

                    for m, i5 in n.spots, v5, v6 do
                        if not bit32.btest(v3, (bit32.lshift(1, m - 1))) then
                            v11 = i5.Position - Position
                            Magnitude = v11.Magnitude

                            if Magnitude < 11 then
                                v9 = v11 - UpVector * v11:Dot(UpVector)
                                v8 = if Magnitude < 2.5 then
                                    Magnitude
                                else
                                    if not (v9.Magnitude < 0.5) then
                                        Magnitude * (1.35 - 0.35 * Unit_2:Dot(v9.Unit))
                                    else
                                        Magnitude

                                if v8 < v12 then
                                    v12 = v8
                                    v13 = nil
                                    v14 = n
                                    cf = i5
                                    v15 = m
                                end
                            end
                        end
                    end
                elseif n.node.kind == "food" and n.node.variant == "berries" then
                    v4 = n.node.cf.Position - Position
                    Magnitude_2 = v4.Magnitude

                    if Magnitude_2 < 11 then
                        v8 = v4 - UpVector * v4:Dot(UpVector)
                        v6 = if Magnitude_2 < 2.5 then
                            Magnitude_2
                        else
                            if not (v8.Magnitude < 0.5) then
                                Magnitude_2 * (1.35 - 0.35 * Unit_2:Dot(v8.Unit))
                            else
                                Magnitude_2

                        if v6 < v12 then
                            v12 = v6
                            v13 = nil
                            v14 = n
                            cf = n.node.cf
                            v15 = nil
                        end
                    end
                end
            end

            if v13 then
                v12 = PlanetNodes.Items[v13.Name]

                if not v12.carry or not v16 then
                    v17 = if v12.carry then
                        nil
                    else
                        if not u381[v13.Name] then
                            nil
                        else
                            "Your bag can't hold any more " .. v12.name
                else
                    local dropHeld = if not UIStyle.GamepadUI.isPad() then
                        Keybinds.label("dropCarried")
                    else
                        Keybinds.hint("dropHeld")
                    v17 = "Your arms are full - drop something (" .. dropHeld .. ") first"
                end

                ProximityPrompt.ActionText = if v17 then
                    if not v12.carry then "Bag full" else "Arms full"
                else
                    "Pick up"
                ProximityPrompt.ObjectText = dropName(v13)

                ProximityPrompt:SetAttribute("Icon", "hand")

                u978 = v13
                u976 = nil
                u977 = nil
                ObjectValue.Value = v13
                _, v18 = CurrentCamera:WorldToViewportPoint(v13.Position + UpVector * (halfUp(v13, UpVector) + 1.1))

                if not v18 and not v1 then
                    v17 = Position_2 - Position

                    if (v17 - UpVector * v17:Dot(UpVector)).Magnitude < 4 then
                        Position_2 = Position + Unit_2 * 2.2 - UpVector * 0.4
                    end
                end

                Part_3.CFrame = CFrame.new(Position_2)
                Part_3.Parent = workspace

                return
            end

            if v14 and cf then
                v17 = PlanetNodes.PATCH[v14.node.kind] == true
                v18 = PlanetNodes.CROPS[v14.node.variant]
                ProximityPrompt.ActionText = if not v17 then "Pick berries" else "Harvest"
                ProximityPrompt.ObjectText = if not v18 then
                    if not v17 then
                        "Berry bush"
                    else
                        if v14.node.variant ~= "thornweed" then "Reeds" else "Thornweed"
                else
                    v18.name

                ProximityPrompt:SetAttribute("Icon", if not v17 then "berries" else "hand")

                local id = v14.node.id
                u978 = nil
                u979 = nil
                u976 = id
                u977 = v15
                local clumps = v14.clumps
                ObjectValue.Value = biggest(if not v15 then v14.parts else if not clumps then v14.parts else clumps[v15])
                _, v18 = CurrentCamera:WorldToViewportPoint((cf * CFrame.new(0, if not v17 then 2.5 else 1.6, 0)).Position)

                if not v18 and not v1 then
                    v17 = Position_2 - Position

                    if (v17 - UpVector * v17:Dot(UpVector)).Magnitude < 4 then
                        Position_2 = Position + Unit_2 * 2.2 - UpVector * 0.4
                    end
                end

                Part_3.CFrame = CFrame.new(Position_2)
                Part_3.Parent = workspace

                return
            end

            Part_3.Parent = nil
            u976 = nil
            u977 = nil
            u978 = nil
            u979 = nil

            return
        end

        Part_3.Parent = nil
        u976 = nil
        u977 = nil
        u978 = nil
        u979 = nil
    end

    local function doPick()
        -- Line: 2265
        -- upvalues: u978 (ref), u979 (ref), mouseWords (val), Gather (val), u980 (val), PlanetNodes (val), flyIn (val)
        -- upvalues: updatePick (val), u976 (ref), u977 (ref), Part_3 (val)
        local v1
        local v2 = u978

        if not v2 then
            if u976 then
                Gather:FireServer("pick", u976, u977)

                Part_3.Parent = nil
                u976 = nil
                u977 = nil
                u978 = nil
                u979 = nil
            end

            return
        end

        if u979 then
            v1 = u979
            local ShowToast = _G.ShowToast

            if ShowToast then
                ShowToast((mouseWords(v1)))
            end

            return
        end

        Gather:FireServer("take", v2)

        u980[v2] = (os.clock())
        v1 = PlanetNodes.Items[v2.Name]

        if v1 and not v1.carry then
            flyIn(v2)
        end

        updatePick()
    end

    ProximityPrompt.Triggered:Connect(doPick)

    local v36 = _G

    function v36.GatherPickTarget()
        -- Line: 2286
        -- upvalues: u978 (ref), u976 (ref), Part_3 (val), ProximityPrompt (val)
        if not u978 and not u976 then
            return nil, nil, nil
        end

        if Part_3.Parent then
            return Part_3, ProximityPrompt.ActionText, ProximityPrompt.ObjectText
        end

        return nil, nil, nil
    end

    _G.GatherPickDo = doPick

    task.spawn(function() -- Line: 2293; upvalues: updatePick (val), u980 (val)
        local v1

        while true do
            task.wait(0.2)
            updatePick()

            v1 = os.clock()

            for i, j in u980 do
                if 2 < v1 - j then
                    u980[i] = nil
                end
            end
        end
    end)

    function v36() -- Line: 2317; upvalues: u108 (ref), Items (val)
        if u108 then
            return Items.LAUNCH[u108]
        end

        return nil
    end

    local Folder_3 = Instance.new("Folder")
    Folder_3.Name = "SpearAim"

    local function v37(a1, a2) -- Line: 2324; upvalues: Folder_3 (val); types: a2: vector
        local Part = Instance.new("Part")
        Part.Shape = a1
        Part.Size = a2
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        Part.Material = Enum.Material.Neon
        Part.Color = Color3.new(1, 1, 1)
        Part.Parent = Folder_3

        return Part
    end

    local u1034 = v37(Enum.PartType.Block, (Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)))
    u1034.Transparency = 1
    local u1036 = {}
    local u1037 = {}

    for j = 0, 10 do
        local u1045 = j / 10

        function v2(a1, a2) -- Line: 2347; upvalues: u1045 (val); types: a1: number, a2: number
            local v1 = a2 + (1 - a2) * u1045
            local v2 = a1 + (1 - a1) * u1045

            return NumberSequence.new({
                NumberSequenceKeypoint.new(0, v2),
                NumberSequenceKeypoint.new(0.25, v1),
                NumberSequenceKeypoint.new(0.75, v1),
                (NumberSequenceKeypoint.new(1, v2)),
            })
        end

        u1036[j] = (v2(0.55, 0))
        u1037[j] = (v2(0.95, 0.78))
    end

    local u1061 = {}

    for k = 1, 40 do
        local u1070 = Instance.new("Attachment")
        local Attachment = Instance.new("Attachment")
        u1070.Parent = u1034
        Attachment.Parent = u1034

        function v3(a1, a2)
            -- Line: 2363
            -- upvalues: u1070 (val), Attachment (val), u1036 (val), u1034 (val)
            -- types: a1: number, a2: number
            local Beam = Instance.new("Beam")
            Beam.Attachment0 = u1070
            Beam.Attachment1 = Attachment
            Beam.FaceCamera = true
            Beam.Segments = 1
            Beam.Width0 = a1
            Beam.Width1 = a1
            Beam.LightEmission = a2
            Beam.LightInfluence = 0
            Beam.Transparency = u1036[10]
            Beam.Parent = u1034

            return Beam
        end

        v4 = {
            fade = 10,
            a0 = u1070,
            a1 = Attachment,
            core = v3(0.13, 0.4),
            glow = v3(0.42, 1),
        }
        u1061[k] = v4
        u1061[k].glow.Transparency = u1037[10]
    end

    local u1107 = v37(Enum.PartType.Cylinder, (Vector3.new(0.07999999821186066, 2.5999999046325684, 2.5999999046325684)))
    u1107.Transparency = 0.2
    local u1112 = v37(Enum.PartType.Cylinder, (Vector3.new(0.10000000149011612, 2.0999999046325684, 2.0999999046325684)))
    u1112.Color = Color3.new(0, 0, 0)
    u1112.Material = Enum.Material.SmoothPlastic
    local u1122 = v37(Enum.PartType.Ball, (Vector3.new(0.5, 0.5, 0.5)))
    local u1125 = RaycastParams.new()
    u1125.FilterType = Enum.RaycastFilterType.Exclude
    u1125.CollisionGroup = "Hitscan"
    local u1132 = Color3.fromRGB(255, 80, 60)
    local u1133 = false
    local u1134 = nil
    local u1135 = 0
    local u1136 = nil

    local function creatureOf(a1) -- Line: 2397; types: a1: userdata
        local v1 = a1:FindFirstAncestorOfClass("Model")

        while v1 do
            if v1:FindFirstChildOfClass("Humanoid") then
                break
            end

            v1 = v1:FindFirstAncestorOfClass("Model")
        end

        local Humanoid = v1 and v1:FindFirstChildOfClass("Humanoid")

        if Humanoid and 0 < Humanoid.Health then
            return v1
        end

        return nil
    end

    local function aimDir()
        -- Line: 2405
        -- upvalues: CurrentCamera (val), u300 (val), UIStyle (val), u1133 (ref), LocalPlayer (val), u1125 (val)
        -- upvalues: Folder_3 (val), creatureOf (val), Players (val)
        local Unit = (CurrentCamera.CFrame.LookVector + CurrentCamera.CFrame.UpVector * 0.08).Unit

        if not u300.touch and not UIStyle.GamepadUI.isPad() then
            return Unit
        end

        if u1133 then
            local v1 = os.clock()

            if 0.12 < v1 - u300.assistAt then
                u300.assistAt = v1
                u300.assistPos = nil
                local Character = LocalPlayer.Character

                if Character then
                    u1125.FilterDescendantsInstances = {Character, Folder_3}
                    local v2 = workspace:Spherecast(CurrentCamera.CFrame.Position, 3, CurrentCamera.CFrame.LookVector * 140, u1125)
                    local v3 = v2 and creatureOf(v2.Instance)

                    if v3 and Players:GetPlayerFromCharacter(v3) then
                        v3 = nil
                    end

                    local PrimaryPart = v3 and (v3:FindFirstChild("HumanoidRootPart") or v3.PrimaryPart)

                    if PrimaryPart then
                        u300.assistPos = PrimaryPart.Position
                    end
                end
            end

            local Character_2 = LocalPlayer.Character
            v1 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")

            if u300.assistPos and v1 then
                local v4 = u300.assistPos - (v1.Position + v1.CFrame.UpVector * 1.4)

                if 1 < v4.Magnitude then
                    local Unit_2 = v4.Unit

                    if 0.95 < (Unit_2:Dot(Unit)) then
                        return (Unit + Unit_2 * 2).Unit
                    end
                end
            end
        end

        return Unit
    end

    local function chargePower() -- Line: 2440; upvalues: u1135 (ref)
        return math.clamp((os.clock() - u1135) / 0.9, 0, 1) * 0.65 + 0.35
    end

    local function u1171()
        -- Line: 2444
        -- upvalues: LocalPlayer (val), Planet (val), aimDir (val), u1135 (ref), u108 (ref), Items (val), Traits (val)
        -- upvalues: u1125 (val), Folder_3 (val), creatureOf (val), u1132 (val), CurrentCamera (val), u1061 (val)
        -- upvalues: u1036 (val), u1037 (val), u1107 (val), u1112 (val), u1122 (val)
        local Character = LocalPlayer.Character
        local v1 = Character and Character:FindFirstChild("HumanoidRootPart")
        local Character_2 = LocalPlayer.Character

        if v1 and Character_2 then
            local Magnitude, core, core_2, glow, glow_2, v2, v3, v4, v5, v6, v7, v8, v9, v10
            local v11 = Planet.nearest(v1.Position)
            local Unit = (v1.Position - v11.center).Unit
            local v12 = aimDir()
            local v13 = math.clamp((os.clock() - u1135) / 0.9, 0, 1) * 0.65 + 0.35
            local Attribute = Character_2:GetAttribute("RigScale")
            local v14 = if type(Attribute) ~= "number" then 1 else Attribute
            local v15 = v1.Position + Unit * 1.4 * v14 + v12 * 2.5 * v14

            if not (if not u108 then nil else Items.LAUNCH[u108]) then
                return
            end

            local v16 = v12 * v14.speed
            local mult = Traits.mult
            v1 = v16 * mult(Character_2, if not v14.spent then "arrow_speed" else "spear_range")
                * v13
                + Unit * v14.lift
            local v17 = v15
            local v18 = v1
            local u90 = {v15}
            v15 = workspace:FindFirstChild("Drops")
            u1125.FilterDescendantsInstances = if not v15 then
                {Character_2, Folder_3}
            else
                {Character_2, Folder_3, v15}
            local Position = nil
            local Normal = nil
            local Instance_2 = nil

            for i = 1, 180 do
                v18 = v18 - (v17 - v11.center).Unit * v14.gravity * 0.016666666666666666
                v15 = v18 * 0.016666666666666666
                Magnitude = v15.Magnitude
                v2 = workspace:Spherecast(v17, 0.6, v15 + v15.Unit * 1.5, u1125)

                if v2 then
                    Position = v2.Position
                    Normal = v2.Normal
                    Instance_2 = v2.Instance

                    table.insert(u90, v17 + v15.Unit * (math.min(v2.Distance, Magnitude)))
                    break
                end

                v17 = v17 + v15
                table.insert(u90, v17)
            end

            v18 = (v13 - 0.35) / 0.65
            v17 = (Color3.new(1, 1, 1)):Lerp(Color3.fromRGB(255, 214, 120), v18)
            v14 = Instance_2 and creatureOf(Instance_2)
            local v19 = if not v14 then v17 else u1132
            local u207 = #u90
            local u212 = table.create(u207, 0)

            for j = 2, u207 do
                v3 = u212[j - 1]
                u212[j] = v3 + (u90[j] - u90[j - 1]).Magnitude
            end

            local u406 = u212[u207]
            local v20 = math.max(1.35, u406 / 38)
            local v21 = v20 * 0.8 / 1.35
            local u244 = os.clock()
            local v22 = u244 * 4 % v20 - v20
            local u254 = (1 - v18) ^ 1.5 * 0.45
            local RightVector = CurrentCamera.CFrame.RightVector
            local UpVector = CurrentCamera.CFrame.UpVector
            local u261 = 1

            local function pointAt(a1, a2)
                -- Line: 2501
                -- upvalues: u261 (ref), u207 (val), u212 (val), u90 (val), u254 (val), u406 (val), RightVector (val)
                -- upvalues: u244 (val), UpVector (val)
                -- types: a1: number, a2: number
                while u261 < u207 - 1 do
                    if not (u212[u261 + 1] < a1) then
                        break
                    end

                    u261 = u261 + 1
                end

                local v1 = u212[u261 + 1] - u212[u261]
                local v2 = u90[u261]:Lerp(u90[u261 + 1], if not (v1 > 0) then 0 else math.clamp((a1 - u212[u261]) / v1, 0, 1))

                if u254 > 0.002 then
                    v1 = u254 * (0.25 + a1 * 0.75 / u406) * 2
                    local v3 = a1 * 0.27
                    v2 = v2
                        + (RightVector * (math.noise(v3, u244 * 9) * v1)
                            + UpVector * (math.noise(v3 + 40, u244 * 9) * v1))
                end

                return v2
            end

            local v23 = nil
            local v24 = nil

            for k, n in u1061, v23, v24 do
                v4 = v22 + (k - 1) * v20
                v5 = math.min(v4 + v21, u406)
                v4 = math.max(v4, 0)
                v6 = 10

                if u406 > 0 and 0.05 < v5 - v4 then
                    n.a0.WorldPosition = pointAt(v4, k)
                    n.a1.WorldPosition = pointAt(v5, k)
                    v7 = (v4 + v5) / 2
                    v6 = math.floor((math.max(1 - (math.clamp((v7 - 1.5) / 4, 0, 1)) * 0.9, 1 - (math.clamp((u406 - v7) / 1.5, 0, 1)))) * 10 + 0.5)
                    v8 = if not v14 then
                        v17
                    else
                        v17:Lerp(u1132, (math.clamp(v7 / u406, 0, 1)) ^ 2)

                    if v8 ~= n.color then
                        n.color = v8
                        v7 = ColorSequence.new(v8)
                        core = n.core
                        glow = n.glow
                        core.Color = v7
                        glow.Color = v7
                    end
                end

                if v6 ~= n.fade then
                    n.fade = v6
                    core_2 = n.core
                    glow_2 = n.glow
                    v9 = u1036[v6]
                    v10 = u1037[v6]
                    core_2.Transparency = v9
                    glow_2.Transparency = v10
                end
            end

            if not Position or not Normal then
                u1107.Transparency = 1
                u1112.Transparency = 1
                u1122.Transparency = 1
            else
                v22 = (CFrame.lookAt(Position + Normal * 0.05, Position + Normal * 2))
                    * CFrame.Angles(0, 1.5707963267948966, 0)
                u1107.CFrame = v22
                u1107.Color = v19
                u1107.Transparency = 0.15
                u1112.CFrame = v22 * CFrame.new(0.01, 0, 0)
                u1112.Transparency = 0.55
                u1122.Position = Position + Normal * 0.15
                u1122.Color = v19
                u1122.Transparency = 0
            end

            Folder_3.Parent = workspace
        end
    end

    local function bagCount(a1) -- Line: 2556; upvalues: u377 (val); types: a1: string
        for i, j in u377 do
            if j.key == a1 then
                return j.n
            end
        end

        return 0
    end

    local u1202 = nil
    local u1203 = nil

    local function startArc()
        -- Line: 2568
        -- upvalues: u1136 (ref), RunService (val), LocalPlayer (val), u108 (ref), u1134 (ref), Items (val), u1202 (ref)
        -- upvalues: u1171 (ref)
        u1136 = true
        RunService:BindToRenderStep(
            "SpearAimArc",
            Enum.RenderPriority.Camera.Value + 5,
            function()
                -- Line: 2570
                -- upvalues: LocalPlayer (upval), u108 (upval), u1134 (upval), Items (upval), u1202 (upval)
                -- upvalues: u1171 (upval)
                local Character = LocalPlayer.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                if u108 == u1134
                    and (if not u108 then nil else Items.LAUNCH[u108])
                    and Character
                    and not Character:GetAttribute("Carrying")
                    and Humanoid
                    and not (Humanoid.Health <= 0)
                    and Character:GetAttribute("Downed") == nil
                    and not Character:GetAttribute("Ragdoll")
                    and Character:GetAttribute("InMech") == nil
                    and Character:GetAttribute("Exo") == nil then
                    u1171()
                    return
                end

                u1202(false)
            end
        )
    end

    function u1202(a1)
        -- Line: 2582
        -- upvalues: u1133 (ref), u300 (val), LocalPlayer (val), u1136 (ref), RunService (val), Folder_3 (val)
        -- upvalues: u1134 (ref), Items (val), u108 (ref), Gather (val), aimDir (val), u1135 (ref), Keybinds (val)
        -- upvalues: u377 (val), u1203 (ref)
        -- types: a1: boolean
        if not u1133 then
            return
        end

        u1133 = false
        u300.aimHeld = u300.aimHeld and a1

        if u300.sync then
            task.defer(function() -- Line: 2589; upvalues: u300 (upval)
                if u300.sync then
                    u300.sync()
                end
            end)
        end

        LocalPlayer:SetAttribute("Aiming", nil)

        if u1136 then
            RunService:UnbindFromRenderStep("SpearAimArc")

            u1136 = nil
        end

        Folder_3.Parent = nil
        local PlayAnimAction = _G.PlayAnimAction
        local Character = LocalPlayer.Character
        local u36 = if not u1134 then nil else Items.LAUNCH[u1134]
        local anim = if not u36 then "Spear" else u36.anim

        if a1
            and u36
            and u108 == u1134
            and Character
            and not Character:GetAttribute("Carrying")
            and Character:GetAttribute("Downed") == nil
            and not Character:GetAttribute("Ragdoll")
            and (Character:GetAttribute("StunUntil") or 0) <= workspace:GetServerTimeNow() then
            Gather:FireServer("throw", aimDir(), (math.clamp((os.clock() - u1135) / 0.9, 0, 1)) * 0.65 + 0.35)

            if PlayAnimAction then
                PlayAnimAction(if anim ~= "Bow" then "SpearThrow" else "BowShoot")
            end

            if u36.spent then
                return
            end

            local u100 = u108
            task.delay(
                u36.gap,
                function()
                    -- Line: 2613
                    -- upvalues: u108 (upval), u100 (val), u300 (upval), Keybinds (upval), u36 (val), u377 (upval)
                    -- upvalues: u1203 (upval)
                    if u108 == u100 then
                        local n

                        if u300.aimHeld then
                            if not u36.ammo then
                                u1203()
                            else
                                for i, j in u377 do
                                    if j.key == u36.ammo then
                                        n = j.n

                                        if n > 0 then
                                            u1203()
                                        end

                                        return
                                    end
                                end

                                if false then
                                    u1203()
                                end
                            end
                        elseif Keybinds.isDown("aim") then
                            if not u36.ammo then
                                u1203()
                            else
                                for k, n2 in u377 do
                                    if n2.key == u36.ammo then
                                        n = n2.n

                                        if n > 0 then
                                            u1203()
                                        end

                                        return
                                    end
                                end

                                if false then
                                    u1203()
                                end
                            end
                        end
                    end
                end
            )

            return
        end

        Gather:FireServer("aim", false)

        if PlayAnimAction then
            PlayAnimAction(if anim ~= "Bow" then "SpearLower" else "BowLower")
        end
    end

    function u1203()
        -- Line: 2628
        -- upvalues: LocalPlayer (val), u108 (ref), Items (val), u377 (val), u1133 (ref), mouseWords (val), u1134 (ref)
        -- upvalues: u1135 (ref), Gather (val), u1136 (ref), RunService (val), u1202 (ref), u1171 (ref), u300 (val)
        local PlayAnimAction
        local Character = LocalPlayer.Character
        local v1 = if not u108 then nil else Items.LAUNCH[u108]

        if v1 and v1.ammo then
            local ShowToast, lower, n, v2, v3

            for i, j in u377 do
                if j.key == v1.ammo then
                    n = j.n

                    if n <= 0 and not u1133 then
                        v2 = Items.def[v1.ammo]
                        lower = string.lower
                        v3 = "No "
                            .. (lower(if not v2 then v1.ammo else v2.name))
                                .. "s - craft some at a Crafting Table"
                        ShowToast = _G.ShowToast

                        if ShowToast then
                            ShowToast((mouseWords(v3)))
                        end

                        return
                    end

                    if v1
                        and Character
                        and not Character:GetAttribute("Carrying")
                        and not Character:GetAttribute("Ragdoll")
                        and not LocalPlayer:GetAttribute("InMenu")
                        and not u1133
                        and (Character:GetAttribute("StunUntil") or 0) <= workspace:GetServerTimeNow() then
                        u1133 = true
                        u1134 = u108
                        u1135 = os.clock()

                        LocalPlayer:SetAttribute("Aiming", true)
                        Gather:FireServer("aim", true)

                        PlayAnimAction = _G.PlayAnimAction

                        if PlayAnimAction then
                            PlayAnimAction(if v1.anim ~= "Bow" then "SpearAim" else "BowAim")
                        end

                        u1136 = true
                        RunService:BindToRenderStep(
                            "SpearAimArc",
                            Enum.RenderPriority.Camera.Value + 5,
                            function()
                                -- Line: 2570
                                -- upvalues: LocalPlayer (upval), u108 (upval), u1134 (upval), Items (upval)
                                -- upvalues: u1202 (upval), u1171 (upval)
                                local Character = LocalPlayer.Character
                                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                                if u108 == u1134
                                    and (if not u108 then nil else Items.LAUNCH[u108])
                                    and Character
                                    and not Character:GetAttribute("Carrying")
                                    and Humanoid
                                    and not (Humanoid.Health <= 0)
                                    and Character:GetAttribute("Downed") == nil
                                    and not Character:GetAttribute("Ragdoll")
                                    and Character:GetAttribute("InMech") == nil
                                    and Character:GetAttribute("Exo") == nil then
                                    u1171()
                                    return
                                end

                                u1202(false)
                            end
                        )

                        if u300.sync then
                            u300.sync()
                        end
                    end

                    return
                end
            end

            if not u1133 then
                v2 = Items.def[v1.ammo]
                lower = string.lower
                v3 = "No "
                    .. (lower(if not v2 then v1.ammo else v2.name))
                        .. "s - craft some at a Crafting Table"
                ShowToast = _G.ShowToast

                if ShowToast then
                    ShowToast((mouseWords(v3)))
                end

                return
            end
        end

        if v1
            and Character
            and not Character:GetAttribute("Carrying")
            and not Character:GetAttribute("Ragdoll")
            and not LocalPlayer:GetAttribute("InMenu")
            and not u1133
            and (Character:GetAttribute("StunUntil") or 0) <= workspace:GetServerTimeNow() then
            u1133 = true
            u1134 = u108
            u1135 = os.clock()

            LocalPlayer:SetAttribute("Aiming", true)
            Gather:FireServer("aim", true)

            PlayAnimAction = _G.PlayAnimAction

            if PlayAnimAction then
                PlayAnimAction(if v1.anim ~= "Bow" then "SpearAim" else "BowAim")
            end

            u1136 = true
            RunService:BindToRenderStep(
                "SpearAimArc",
                Enum.RenderPriority.Camera.Value + 5,
                function()
                    -- Line: 2570
                    -- upvalues: LocalPlayer (upval), u108 (upval), u1134 (upval), Items (upval), u1202 (upval)
                    -- upvalues: u1171 (upval)
                    local Character = LocalPlayer.Character
                    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

                    if u108 == u1134
                        and (if not u108 then nil else Items.LAUNCH[u108])
                        and Character
                        and not Character:GetAttribute("Carrying")
                        and Humanoid
                        and not (Humanoid.Health <= 0)
                        and Character:GetAttribute("Downed") == nil
                        and not Character:GetAttribute("Ragdoll")
                        and Character:GetAttribute("InMech") == nil
                        and Character:GetAttribute("Exo") == nil then
                        u1171()
                        return
                    end

                    u1202(false)
                end
            )

            if u300.sync then
                u300.sync()
            end
        end
    end

    Keybinds.bind(
        "SpearAim",
        "aim",
        function(a1, a2, a3) -- Line: 2654; upvalues: u1203 (ref), u1202 (ref)
            if a2 == Enum.UserInputState.Begin then
                u1203()
            elseif a2 == Enum.UserInputState.End or a2 == Enum.UserInputState.Cancel then
                u1202(false)
            end

            return Enum.ContextActionResult.Pass
        end,
        nil,
        Enum.KeyCode.ButtonL2
    )

    UserInputService.WindowFocusReleased:Connect(function() -- Line: 2662; upvalues: u1202 (ref)
        u1202(false)
    end)

    local v38 = Keybinds.bind
    local v39 = Enum.ContextActionPriority.High.Value + 50

    v38(
        "SpearThrow",
        "attack",
        function(a1, a2, a3) -- Line: 2667; upvalues: u1133 (ref), u1202 (ref)
            if not u1133 then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                u1202(true)
            end

            return Enum.ContextActionResult.Sink
        end,
        v39,
        Enum.KeyCode.ButtonR2
    )

    local MobileButtons = require(v5:WaitForChild("MobileButtons"))
    local v40 = {"onFoot", "combat"}
    local u1262 = 0

    local function v41(a1, a2) -- Line: 2685; upvalues: MobileButtons (val); types: a1: string, a2: boolean
        if a2 then
            MobileButtons.show(a1)
            return
        end

        MobileButtons.hide(a1)
    end

    MobileButtons.register(
        "aim",
        {
            label = "AIM",
            kind = "hold",
            slot = 1,
            priority = 60,
            look = true,
            contexts = v40,
            onPress = function() -- Line: 2693; upvalues: u300 (val), u1203 (ref)
                u300.aimHeld = true
                u1203()
            end,
            onRelease = function()
                -- Line: 2697
                -- upvalues: u300 (val), u1133 (ref), LocalPlayer (val), u1202 (ref), MobileButtons (val)
                u300.aimHeld = false

                if u1133 then
                    local Character = LocalPlayer.Character
                    local v1 = u1202
                    local v2 = not MobileButtons.panelIsOpen()

                    if v2 then
                        local v3 = Character

                        if v3 then
                            v3 = true

                            if Character:GetAttribute("Downed") == nil then
                                v3 = Character:GetAttribute("CarriedBy") ~= nil
                            end
                        end

                        v2 = not v3
                    end

                    v1(v2)
                end
            end,
        }
    )

    MobileButtons.register(
        "drop",
        {
            label = "DROP",
            kind = "hold",
            slot = 6,
            priority = 20,
            contexts = v40,
            onPress = function() -- Line: 2706; upvalues: u1262 (ref)
                u1262 = os.clock()
            end,
            onRelease = function(a1)
                -- Line: 2709
                -- upvalues: u1262 (ref), LocalPlayer (val), Gather (val), u108 (ref), Items (val)
                -- types: a1: boolean?
                if a1 then
                    return
                end

                local v1 = 0.45 < os.clock() - u1262
                local Character = LocalPlayer.Character

                if Character
                    and not LocalPlayer:GetAttribute("InMenu")
                    and Character:GetAttribute("InShip") == nil
                    and Character:GetAttribute("Exo") == nil then
                    if 0 < (Character:GetAttribute("Carrying") or 0) then
                        Gather:FireServer("drop", v1)
                        return
                    end

                    if u108 then
                        Gather:FireServer("dropHeld", v1)
                        return
                    end

                    if Items.isKey((Character:GetAttribute("Held"))) then
                        Gather:FireServer("dropKey")
                    end
                end
            end,
        }
    )

    MobileButtons.register(
        "aim_cancel",
        {
            label = "X",
            kind = "tap",
            slot = 3,
            priority = 61,
            contexts = v40,
            onPress = function() -- Line: 2728; upvalues: u1202 (ref)
                u1202(false)
            end,
        }
    )

    MobileButtons.hide("aim")
    MobileButtons.hide("aim_cancel")
    MobileButtons.hide("drop")

    local u1290 = ""

    function u300.sync()
        -- Line: 2736
        -- upvalues: MobileButtons (val), LocalPlayer (val), u108 (ref), Items (val), u1133 (ref), PlanetNodes (val)
        -- upvalues: u1290 (ref)
        local Character, Character_2, v1, v2, v3, v4, v5
        local dispatch = 0

        while true do
            if dispatch < 37 then
                if dispatch < 18 then
                    if dispatch < 9 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if not (dispatch < 1) then
                                    return
                                end

                                dispatch = if MobileButtons.isTouch() then 2 else 1
                            elseif dispatch < 3 then
                                Character = LocalPlayer.Character
                                v1 = false
                                dispatch = if Character == nil then 6 else 3
                            else
                                dispatch = if 0 < (Character:GetAttribute("Carrying") or 0) then 5 else 4
                            end
                        elseif dispatch < 6 then
                            v1 = not (dispatch < 5)
                            dispatch = 6
                        elseif dispatch < 7 then
                            dispatch = if not u108 then 10 else 7
                        elseif dispatch < 8 then
                            dispatch = if not u108 then 9 else 8
                        else
                            v2 = Items.LAUNCH[u108]
                            dispatch = 11
                        end
                    elseif dispatch < 13 then
                        if dispatch < 11 then
                            if dispatch < 10 then end

                            v2 = nil
                            dispatch = 11
                        elseif dispatch < 12 then
                            v3 = false
                            dispatch = if v2 == nil then 13 else 12
                        else
                            v3 = not v1
                            dispatch = 13
                        end
                    elseif dispatch < 15 then
                        if dispatch < 14 then
                            dispatch = if not v3 then 15 else 14
                        else
                            MobileButtons.show("aim")

                            dispatch = 16
                        end
                    elseif dispatch < 16 then
                        MobileButtons.hide("aim")

                        dispatch = 16
                    elseif dispatch < 17 then
                        v4 = v3
                        dispatch = if not v4 then 18 else 17
                    else
                        v4 = u1133
                        dispatch = 18
                    end
                elseif dispatch < 27 then
                    if dispatch < 22 then
                        if dispatch < 20 then
                            if dispatch < 19 then
                                dispatch = if not v4 then 20 else 19
                            else
                                MobileButtons.show("aim_cancel")

                                dispatch = 21
                            end
                        elseif dispatch < 21 then
                            MobileButtons.hide("aim_cancel")

                            dispatch = 21
                        else
                            dispatch = if not u108 then 23 else 22
                        end
                    elseif dispatch < 24 then
                        v2 = if dispatch < 23 then Items.def[u108] else nil
                        dispatch = 24
                    elseif dispatch < 25 then
                        v4 = v3
                        dispatch = if not v4 then 28 else 25
                    elseif dispatch < 26 then
                        v4 = false
                        dispatch = if v2 == nil then 28 else 26
                    else
                        v4 = false
                        dispatch = if v2.melee == nil then 28 else 27
                    end
                elseif dispatch < 32 then
                    if dispatch < 29 then
                        if dispatch < 28 then
                            v4 = not u1133
                            dispatch = 28
                        else
                            v5 = v1
                            dispatch = if v5 then 32 else 29
                        end
                    elseif dispatch < 30 then
                        v5 = true
                        dispatch = if u108 ~= nil then 32 else 30
                    elseif dispatch < 31 then
                        v5 = false
                        dispatch = if Character == nil then 32 else 31
                    else
                        v5 = Items.isKey((Character:GetAttribute("Held")))
                        dispatch = 32
                    end
                elseif dispatch < 34 then
                    if dispatch < 33 then
                        dispatch = if not v5 then 34 else 33
                    else
                        MobileButtons.show("drop")

                        dispatch = 35
                    end
                elseif dispatch < 35 then
                    MobileButtons.hide("drop")

                    dispatch = 35
                else
                    dispatch = if dispatch < 36 then
                        if not v3 then 37 else 36
                    else
                        if not v4 then 40 else 37
                end
            elseif dispatch < 56 then
                if dispatch < 46 then
                    if dispatch < 41 then
                        if dispatch < 39 then
                            dispatch = if dispatch < 38 then
                                if LocalPlayer:GetAttribute("Aiming") == true then 40 else 38
                            else
                                if v2 == nil then 41 else 39
                        elseif dispatch < 40 then
                            dispatch = if v2.hush ~= true then 41 else 40
                        else
                            MobileButtons.hide("attack")

                            dispatch = 42
                        end
                    elseif dispatch < 43 then
                        if dispatch < 42 then
                            MobileButtons.show("attack")

                            dispatch = 42
                        else
                            v4 = "ATK"
                            dispatch = if not u108 then 44 else 43
                        end
                    elseif dispatch < 44 then
                        v3 = Items.def[u108]
                        dispatch = 45
                    elseif dispatch < 45 then
                        v3 = nil
                        dispatch = 45
                    else
                        dispatch = if not u108 then 72 else 46
                    end
                elseif dispatch < 51 then
                    if dispatch < 48 then
                        if dispatch < 47 then
                            dispatch = if not Items.HEAL[u108] then 48 else 47
                        else
                            v4 = "HEAL"
                            dispatch = 72
                        end
                    elseif dispatch < 49 then
                        dispatch = if not PlanetNodes.Items[u108] then 51 else 49
                    elseif dispatch < 50 then
                        dispatch = if not PlanetNodes.Items[u108].food then 51 else 50
                    else
                        v4 = "EAT"
                        dispatch = 72
                    end
                elseif dispatch < 53 then
                    dispatch = if dispatch < 52 then
                        if not v3 then 54 else 52
                    else
                        if not v3.wear then 54 else 53
                elseif dispatch < 54 then
                    v4 = "WEAR"
                    dispatch = 72
                else
                    dispatch = if dispatch < 55 then
                        if not v3 then 57 else 55
                    else
                        if not v3.tablet then 57 else 56
                end
            elseif dispatch < 65 then
                if dispatch < 60 then
                    if dispatch < 58 then
                        if dispatch < 57 then
                            v4 = "OPEN"
                            dispatch = 72
                        else
                            Character_2 = LocalPlayer.Character
                            v5 = false
                            dispatch = if u108 ~= "Sapling" then 61 else 58
                        end
                    elseif dispatch < 59 then
                        v5 = false
                        dispatch = if Character_2 == nil then 61 else 59
                    else
                        v5 = not Character_2:GetAttribute("Carrying")
                        dispatch = if not v5 then 61 else 60
                    end
                elseif dispatch < 62 then
                    if dispatch < 61 then
                        v5 = not LocalPlayer:GetAttribute("InMenu")
                        dispatch = 61
                    else
                        dispatch = if not v5 then 63 else 62
                    end
                elseif dispatch < 63 then
                    v4 = "PLNT"
                    dispatch = 72
                else
                    dispatch = if dispatch < 64 then
                        if not v3 then 68 else 64
                    else
                        if v3.sword then 67 else 65
                end
            elseif dispatch < 70 then
                if dispatch < 67 then
                    dispatch = if dispatch < 66 then
                        if v3.slash then 67 else 66
                    else
                        if not v3.swing then 68 else 67
                elseif dispatch < 68 then
                    v4 = "SWNG"
                    dispatch = 72
                else
                    dispatch = if dispatch < 69 then
                        if not v3 then 71 else 69
                    else
                        if not v3.melee then 71 else 70
                end
            elseif dispatch < 72 then
                v4 = if dispatch < 71 then "STAB" else "ATK"
                dispatch = 72
            elseif dispatch < 73 then
                dispatch = if v4 == u1290 then 74 else 73
            else
                if not (dispatch < 74) then
                    return
                end

                u1290 = v4
                MobileButtons.setState(
                    "attack",
                    {label = v4}
                )

                dispatch = 74
            end
        end
    end

    local v42 = _G

    function v42.GatherUseLabel() -- Line: 2780; upvalues: u1290 (ref)
        return u1290
    end

    _G.GatherTouchSync = u300.sync

    function v40(a1) -- Line: 2784; upvalues: u300 (val); types: a1: userdata
        (a1:GetAttributeChangedSignal("Held")):Connect(u300.sync)
        ;(a1:GetAttributeChangedSignal("Carrying")):Connect(u300.sync)
        u300.sync()
    end

    if LocalPlayer.Character then
        v40(LocalPlayer.Character)
    end

    LocalPlayer.CharacterAdded:Connect(v40)
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(u300.sync)

    Gather.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
        -- Line: 2797
        -- upvalues: LocalPlayer (val), Players (val), hitFx (val), fractureFx (val), setCracks (val), clearCracks (val)
        -- upvalues: showBag (val), mouseWords (val), Sfx (val), Items (val), UIStyle (val), u300 (val), Keybinds (val)
        -- types: a1: string
        local v1

        if a1 == "hit" then
            if a3 == LocalPlayer.UserId then
                return
            end

            local PlayerByUserId = Players:GetPlayerByUserId(a3)
            local Character = PlayerByUserId and PlayerByUserId.Character
            v1 = Character and Character:FindFirstChild("HumanoidRootPart")
            local Position = v1 and v1.Position

            hitFx(a2, Position)

            local CrystalHit = _G.CrystalHit

            if CrystalHit and Character then
                CrystalHit(a2, Position, Character:GetAttribute("Held"))
            end

            if a5 == true then
                fractureFx(a2, Position, false)
            end

            setCracks(a2, if type(a4) ~= "number" then 0 else a4, Position)

            return
        end

        if a1 ~= "heal" and a1 ~= "felled" then
            if a1 == "inv" then
                showBag(a2)

                _G.GatherBag = a2

                return
            end

            if a1 == "toast" then
                local ShowToast = _G.ShowToast

                if not ShowToast then
                    return
                end

                ShowToast((mouseWords(a2)))

                return
            end

            if a1 == "sfx" then
                v1 = Sfx[a2]

                if type(a2) == "string" and type(v1) == "table" and typeof(a3) == "Vector3" then
                    Sfx.at(v1, a3)
                    return
                end

                return
            end

            if a1 == "crafted" then
                local ShowToast_3, name_2, v2
                v1 = Items.def[a2]
                local Character_2 = LocalPlayer.Character
                local v3 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")

                if v3 then
                    Sfx.at(Sfx.Crafted, v3.Position)
                end

                if v1 and UIStyle.GamepadUI.isPad() and not u300.touch then
                    if not v1.wear and not Items.LAUNCH[v1.key] then
                        if v1 then
                            name_2 = if not v1.makes then
                                v1.name
                            else
                                v1.makes .. " " .. v1.name .. "s"
                            v2 = "Crafted "
                                .. name_2
                                    .. (if not v1.wear then
                                        if v1.grip ~= "bow" then
                                            if not Items.LAUNCH[v1.key] then
                                                " - it's in your hotbar"
                                            else
                                                if not u300.touch then
                                                    " - hold right click to aim, left click to throw"
                                                else
                                                    " - hold AIM, let go to throw"
                                        else
                                            if not u300.touch then
                                                " - hold right click to draw, left click to shoot"
                                            else
                                                " - hold AIM to draw, let go to shoot"
                                    else
                                        if not u300.touch then
                                            " - hold it and click to put it on"
                                        else
                                            " - hold it and tap USE to put it on")
                            ShowToast_3 = _G.ShowToast

                            if ShowToast_3 then
                                ShowToast_3((mouseWords(v2)))
                            end
                        end

                        return
                    end

                    v2 = Keybinds.hint("aim")
                    local attack = Keybinds.hint("attack")
                    local name = if not v1.makes then
                        v1.name
                    else
                        v1.makes .. " " .. v1.name .. "s"
                    local v4 = if not v1.wear then
                        if v1.grip ~= "bow" then
                            " - hold " .. v2 .. " to aim, " .. attack .. " to throw"
                        else
                            " - hold " .. v2 .. " to draw, " .. attack .. " to shoot"
                    else
                        " - hold it and press " .. attack .. " to put it on"
                    local ShowToast_2 = _G.ShowToast

                    if not ShowToast_2 then
                        return
                    end

                    ShowToast_2((mouseWords("Crafted " .. name .. v4)))

                    return
                end

                if v1 then
                    name_2 = if not v1.makes then
                        v1.name
                    else
                        v1.makes .. " " .. v1.name .. "s"
                    v2 = "Crafted "
                        .. name_2
                            .. (if not v1.wear then
                                if v1.grip ~= "bow" then
                                    if not Items.LAUNCH[v1.key] then
                                        " - it's in your hotbar"
                                    else
                                        if not u300.touch then
                                            " - hold right click to aim, left click to throw"
                                        else
                                            " - hold AIM, let go to throw"
                                else
                                    if not u300.touch then
                                        " - hold right click to draw, left click to shoot"
                                    else
                                        " - hold AIM to draw, let go to shoot"
                            else
                                if not u300.touch then
                                    " - hold it and click to put it on"
                                else
                                    " - hold it and tap USE to put it on")
                    ShowToast_3 = _G.ShowToast

                    if ShowToast_3 then
                        ShowToast_3((mouseWords(v2)))
                    end
                end
            end

            return
        end

        clearCracks(a2)
    end)

    v5 = Instance.new("BindableFunction")
    v5.Name = "Test"
    v5.Parent = ScreenGui

    function v5.OnInvoke(a1, a2)
        -- Line: 2847
        -- upvalues: u108 (ref), Gather (val), paintSelected (val), u1202 (ref), u1203 (ref), u1133 (ref)
        -- upvalues: PlanetNodes (val), LocalPlayer (val), u379 (ref), u185 (val), Folder (val), u374 (ref), aim (val)
        -- upvalues: u976 (ref), updatePick (val), Part_3 (val), ProximityPrompt (val), u978 (ref), doPick (val)
        -- upvalues: TextButton (val), u377 (val), u729 (ref), ScreenGui (val), makeIcon (val), u287 (ref), u114 (val)
        -- types: a1: string
        local v1, v2, v3, v4, v5

        if a1 == "select" then
            Gather:FireServer("hold", a2)
            paintSelected()

            return a2
        end

        if a1 == "use" then
            return _G.GatherUse()
        end

        if a1 == "aim" then
            if a2 == "cancel" then
                u1202(false)
            elseif not a2 then
                u1202(true)
            else
                u1203()
            end

            return u1133
        end

        if a1 == "live" then
            v1 = 0
            v2 = {}

            for m, i5 in PlanetNodes.live do
                v1 = v1 + 1
                v2[i5.node.kind] = (v2[i5.node.kind] or 0) + 1
            end

            return v1, v2
        end

        if a1 == "nearest" then
            local Magnitude
            local Character = LocalPlayer.Character
            v1 = Character and Character:FindFirstChild("HumanoidRootPart")
            v2 = nil
            v3 = (1 / 0)
            v4 = nil
            v5 = nil
            local v6 = a2

            for k, n2 in PlanetNodes.live, v4, v5 do
                if v1 then
                    if not v6 or n2.node.kind == v6 then
                        Magnitude = (n2.node.cf.Position - v1.Position).Magnitude

                        if Magnitude < v3 then
                            v2 = n2
                            v3 = Magnitude
                        end
                    end
                end
            end

            if not v2 then
                return nil
            end

            local node = v2.node

            return {
                id = node.id,
                kind = node.kind,
                variant = node.variant,
                cf = node.cf,
                reach = PlanetNodes.reach(node),
                parts = #v2.parts,
            }
        end

        if a1 == "bag" then
            return u379
        end

        if a1 ~= "drop" and a1 ~= "dropall" then
            if a1 == "cracks" then
                v2 = u185[a2]
                return if not v2 then
                    0
                else
                    if v2.live ~= PlanetNodes.live[a2] then
                        0
                    else
                        if v2.dying then 0 else v2.n, #Folder:GetChildren() - 1
            end

            if a1 == "select" then
                u374(a2)
                return u108
            end

            if a1 == "aim" then
                v1 = aim()
                return v1 and {ok = v1.ok, why = v1.why, pos = v1.base.Position}
            end

            if a1 == "use" then
                return _G.GatherUse()
            end

            if a1 == "berry" then
                return u976
            end

            if a1 == "pickup" then
                updatePick()

                if not Part_3.Parent then
                    return nil
                end

                v1 = {
                    name = ProximityPrompt.ObjectText,
                    action = ProximityPrompt.ActionText,
                    part = u978,
                    node = u976,
                    at = Part_3.Position,
                }

                if a2 == "take" then
                    doPick()
                end

                return v1
            end

            if a1 == "ui" then
                return TextButton.Visible, #u377, u729
            end

            if a1 == "gallery" then
                local Gallery = ScreenGui:FindFirstChild("Gallery")

                if Gallery then
                    Gallery:Destroy()
                end

                if a2 ~= false then
                    local Center, color, v7, v8, v9, v10
                    local Frame = Instance.new("Frame")
                    Frame.Name = "Gallery"
                    Frame.Position = UDim2.new(0.5, -440, 0.5, -50)
                    Frame.Size = UDim2.fromOffset(880, 100)
                    Frame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
                    Frame.Parent = ScreenGui
                    v3 = {
                        Log = Color3.fromRGB(110, 75, 50),
                        Stick = Color3.fromRGB(110, 75, 50),
                        BigStone = Color3.fromRGB(130, 130, 140),
                        Stone = Color3.fromRGB(130, 130, 140),
                        Sapling = Color3.fromRGB(90, 170, 90),
                        Fiber = Color3.fromRGB(150, 190, 90),
                        Mushroom = Color3.fromRGB(200, 80, 70),
                    }
                    local v11 = {
                        "Log",
                        "BigStone",
                        "Stick",
                        "Sapling",
                        "Stone",
                        "IronOre",
                        "CopperOre",
                        "Fiber",
                        "Berries",
                        "Mushroom",
                        "Grubs",
                    }
                    v4 = nil
                    v5 = nil

                    for i, j in v11, v4, v5 do
                        v7 = makeIcon(Frame)
                        v7.Size = UDim2.fromOffset(76, 76)
                        v7.Position = UDim2.fromOffset(4 + (i - 1) * 80, 4)
                        v8 = u287
                        color = v3[j]
                            or PlanetNodes.Items[j].color or Color3.new(0.6, 0.6, 0.6)

                        v8(v7, j, color)

                        v9 = UDim2.fromOffset(4 + (i - 1) * 80, 82)
                        v10 = UDim2.fromOffset(76, 14)
                        Center = Enum.TextXAlignment.Center
                        v8 = Instance.new("TextLabel")
                        v8.Name = j
                        v8.BackgroundTransparency = 1
                        v8.Position = v9
                        v8.Size = v10
                        v8.FontFace = u114
                        v8.TextColor3 = Color3.new(1, 1, 1)
                        v8.TextStrokeTransparency = 0.5
                        v8.TextXAlignment = Center
                        v8.TextScaled = true
                        v8.Parent = Frame
                        v8.Text = j
                    end
                end
            end

            return nil
        end

        Gather:FireServer("drop", a1 == "dropall")

        return nil
    end
end