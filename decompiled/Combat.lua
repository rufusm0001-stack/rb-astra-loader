-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Combat
-- Decompile time: 96.96 ms

local nocolSweep, raiseBlock, v1, v2, v3, v4, v5, v6, v7, v8, v9
game:GetService("ContextActionService")

local Players = game:GetService("Players")
local v10 = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Combat = require((v10:WaitForChild("Shared")):WaitForChild("Combat"))
local Items = require((v10:WaitForChild("Shared")):WaitForChild("Items"))
local Speedster = require((v10:WaitForChild("Shared")):WaitForChild("Speedster"))
local Teams = require((v10:WaitForChild("Shared")):WaitForChild("Teams"))
local Traits = require((v10:WaitForChild("Shared")):WaitForChild("Traits"))
local SpinTraits = require((v10:WaitForChild("Shared")):WaitForChild("SpinTraits"))
local Combat_2 = (v10:WaitForChild("Remotes")):WaitForChild("Combat")
local Sfx = require((v10:WaitForChild("Shared")):WaitForChild("Sfx"))
local MobileButtons = require((v10:WaitForChild("Shared")):WaitForChild("MobileButtons"))
local Keybinds = require((v10:WaitForChild("Shared")):WaitForChild("Keybinds"))
local FXBudget = require((v10:WaitForChild("Shared")):WaitForChild("FXBudget"))
local BladeAnim = require((v10:WaitForChild("Shared")):WaitForChild("BladeAnim"))
local BruteCombatAnim = require((v10:WaitForChild("Shared")):WaitForChild("BruteCombatAnim"))
local Buildings = (v10:WaitForChild("Remotes")):WaitForChild("Buildings")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local v11 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
local UIStyle = require(((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("UIStyle"))
local BruteMech = require((v10:WaitForChild("Shared")):WaitForChild("BruteMech"))

local function new(a1, a2, a3) -- Line: 45; types: a1: string, a2: table, a3: table?
    local v1 = Instance.new(a1)

    for i, j in a2 do
        if i ~= "Parent" then
            v1[i] = j
        end
    end

    for k, n in a3 or {} do
        n.Parent = v1
    end

    if a2.Parent then
        v1.Parent = a2.Parent
    end

    return v1
end

local function serverNow() -- Line: 61
    return workspace:GetServerTimeNow()
end

local u199 = new(
    "Folder",
    {Name = "CombatFx", Parent = workspace}
)
local v12 = new(
    "Part",
    {
        Name = "FxAnchor",
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        CastShadow = false,
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        Parent = u199,
    }
)
local v13 = Color3.fromRGB(255, 226, 196)
local u209 = {}

for i = 1, 8 do
    v1 = new(
        "Attachment",
        {Parent = v12}
    )
    v2 = new(
        "ParticleEmitter",
        {
            Texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
            LightEmission = 1,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(Color3.new(1, 1, 1)),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6), (NumberSequenceKeypoint.new(1, 3.2))}),
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), (NumberSequenceKeypoint.new(1, 1))}),
            Lifetime = NumberRange.new(0.16, 0.2),
            Speed = NumberRange.new(0),
            Parent = v1,
        }
    )
    v3 = new(
        "ParticleEmitter",
        {
            Texture = "rbxasset://textures/particles/sparkles_main.dds",
            LightEmission = 1,
            Drag = 7,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(Color3.fromRGB(255, 246, 220)),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45), (NumberSequenceKeypoint.new(1, 0))}),
            Lifetime = NumberRange.new(0.18, 0.32),
            Speed = NumberRange.new(12, 22),
            SpreadAngle = Vector2.new(180, 180),
            Parent = v1,
        }
    )
    v4 = new(
        "ParticleEmitter",
        {
            Texture = "rbxassetid://90431684950883",
            LightEmission = 1,
            Brightness = 2,
            ZOffset = 0.8,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(Color3.new(1, 1, 1), v13),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.8),
                NumberSequenceKeypoint.new(0.3, 1.9),
                (NumberSequenceKeypoint.new(1, 2.1)),
            }),
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))}),
            Rotation = NumberRange.new(0, 90),
            Lifetime = NumberRange.new(0.07, 0.09),
            Speed = NumberRange.new(0),
            Parent = v1,
        }
    )
    v5 = new(
        "ParticleEmitter",
        {
            Texture = "rbxassetid://11037543126",
            LightEmission = 1,
            ZOffset = 0.4,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(v13),
            Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5), (NumberSequenceKeypoint.new(1, 2.5))}),
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), (NumberSequenceKeypoint.new(1, 1))}),
            Lifetime = NumberRange.new(0.1),
            Speed = NumberRange.new(0),
            Parent = v1,
        }
    )
    v6 = new(
        "ParticleEmitter",
        {
            Texture = "rbxassetid://9263377611",
            LightEmission = 1,
            ZOffset = 0.6,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(Color3.new(1, 1, 1), v13),
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.4),
                NumberSequenceKeypoint.new(0.3, 2),
                (NumberSequenceKeypoint.new(1, 2.6)),
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.05),
                NumberSequenceKeypoint.new(0.4, 0.3),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
            Lifetime = NumberRange.new(0.14),
            Speed = NumberRange.new(0),
            Parent = v1,
        }
    )
    v7 = new(
        "ParticleEmitter",
        {
            Texture = "rbxassetid://9841259562",
            LightEmission = 1,
            Brightness = 2,
            Drag = 8,
            Rate = 0,
            Enabled = false,
            Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(255, 164, 72)),
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.35, 0.1),
                (NumberSequenceKeypoint.new(1, 0.08)),
            }),
            Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 0.5))}),
            Lifetime = NumberRange.new(0.1, 0.18),
            Speed = NumberRange.new(14, 28),
            SpreadAngle = Vector2.new(180, 180),
            Parent = v1,
        }
    )
    v8 = new(
        "Sound",
        {Volume = 0.9, RollOffMinDistance = 8, RollOffMaxDistance = 100, Parent = v1}
    )
    u209[i] = {
        att = v1,
        burst = v2,
        sparks = v3,
        core = v4,
        halo = v5,
        ring = v6,
        streaks = v7,
        sound = v8,
    }
end

local u491 = 1
local u498 = new(
    "Attachment",
    {Parent = v12}
)
local u509 = new(
    "Sound",
    {
        Volume = 1,
        RollOffMinDistance = 8,
        RollOffMaxDistance = 100,
        SoundId = "rbxassetid://" .. Combat.Sfx.thud,
        Parent = u498,
    }
)

task.spawn(function() -- Line: 142; upvalues: new (val), Combat (val), Sfx (val)
    local u134 = {}

    local function add(a1) -- Line: 145; upvalues: u134 (val), new (upval); types: a1: number
        table.insert(
            u134,
            (new(
                "Sound",
                {SoundId = "rbxassetid://" .. a1}
            ))
        )
    end

    for i, j in Combat.Sfx.swing do
        table.insert(
            u134,
            (new(
                "Sound",
                {SoundId = "rbxassetid://" .. j}
            ))
        )
    end

    for k, n in Combat.Sfx.hit do
        table.insert(
            u134,
            (new(
                "Sound",
                {SoundId = "rbxassetid://" .. n}
            ))
        )
    end

    table.insert(
        u134,
        (new(
            "Sound",
            {SoundId = "rbxassetid://" .. Combat.Sfx.heavy}
        ))
    )

    table.insert(
        u134,
        (new(
            "Sound",
            {SoundId = "rbxassetid://" .. Combat.Sfx.thud}
        ))
    )

    local v1 = nil
    local v2 = nil

    for m, i5 in Sfx.HeavyHit, v1, v2 do
        for i6, i7 in i5 do
            table.insert(
                u134,
                (new(
                    "Sound",
                    {SoundId = "rbxassetid://" .. i7.id}
                ))
            )
        end
    end

    v1 = nil
    v2 = nil

    for i8, i9 in Sfx.Fight, v1, v2 do
        for i10, i11 in i9 do
            table.insert(
                u134,
                (new(
                    "Sound",
                    {SoundId = "rbxassetid://" .. i11.id}
                ))
            )
        end
    end

    ;(game:GetService("ContentProvider")):PreloadAsync(u134)

    for i12, i13 in u134 do
        i13:Destroy()
    end
end)

local u515 = {}

for j = 1, 3 do
    v5 = {
        FillTransparency = 1,
        OutlineTransparency = 1,
        Enabled = false,
        FillColor = Color3.fromRGB(255, 52, 44),
        DepthMode = Enum.HighlightDepthMode.Occluded,
        Parent = u199,
    }
    u515[j] = (new("Highlight", v5))
end

local u541 = 1
local u542 = {}

for k = 1, 6 do
    v5 = new(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = UIStyle.DANGER,
        },
        {
            (new(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            )),
        }
    )
    v6 = new(
        "Frame",
        {
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = UIStyle.INK,
        },
        {
            new(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
            new(
                "UIStroke",
                {Transparency = 0.4, Color = Color3.new(0, 0, 0)}
            ),
            v5,
        }
    )
    v8 = {
        until_ = 0,
        gui = new(
            "BillboardGui",
            {
                StudsOffset = Vector3.new(0, 2.0999999046325684, 0),
                LightInfluence = 0,
                Enabled = false,
                Size = UDim2.new(3.2, 0, 0.28, 0),
                Parent = u199,
            },
            {v6}
        ),
        fill = v5,
    }
    u542[k] = v8
end

local function showBar(a1) -- Line: 209; upvalues: BruteMech (val), u542 (val); types: a1: userdata
    local v1
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local PrimaryPart = if not (if not Humanoid then BruteMech.kind(a1) else nil) then
        a1:FindFirstChild("Head") or a1:FindFirstChild("HumanoidRootPart")
    else
        a1.PrimaryPart

    if not Humanoid and not v1 then
        return
    end

    if not PrimaryPart then
        return
    end

    local v2 = nil
    local v3 = u542

    for i, j in v3 do
        if j.model == a1 then
            v2 = j
            break
        end
    end

    if not v2 then
        v3 = u542[1]

        for k, n in u542 do
            if n.until_ < v3.until_ then
                v3 = n
            end
        end

        v2 = v3
    end

    assert(v2)

    v3 = (os.clock()) + 3
    v2.model = a1
    v2.hum = Humanoid
    v2.until_ = v3
    v2.gui.Adornee = PrimaryPart
    local v4 = a1:GetAttribute("Hostile") and a1:GetAttribute("Animal")
    local gui = v2.gui
    local new = UDim2.new
    local v5 = if not v1 then if v4 ~= "Dreadhorn" then if not v4 then 0.28 else 0.45 else 1.2 else 0.6
    gui.Size = new(if not v1 then if v4 ~= "Dreadhorn" then if not v4 then 3.2 else 5 else 14 else 8, 0, v5, 0)
    local gui_2 = v2.gui
    local v6 = if v1 then
        Vector3.new(0, if v1 ~= "Exo" then 6 else 8, 0)
    else
        if PrimaryPart.Name ~= "Head" then
            Vector3.new(0, PrimaryPart.Size.Y / 2 + 1.2, 0)
        else
            Vector3.new(0, if a1:GetAttribute("Form") ~= "Flyer" then 2.1 else 3.9, 0)
    gui_2.StudsOffset = v6
    v2.gui.Enabled = true
end

_G.CombatShowBar = showBar
local u631 = {}
local u632 = false

function v5(a1) -- Line: 261; types: a1: userdata
    local Attribute = a1:GetAttribute("RigScale")

    if type(Attribute) == "number" and Attribute > 0 then
        return Attribute
    end

    return 1
end

function nocolSweep() -- Line: 266; upvalues: LocalPlayer (val), u631 (val), nocolSweep (val), u632 (ref)
    local v1 = os.clock()
    local v2 = nil
    local v3 = nil

    for i, j in u631, v2, v3 do
        if j.untilT < v1 or not i.Parent or j.mine ~= LocalPlayer.Character then
            u631[i] = nil
        end
    end

    if next(u631) then
        task.delay(1, nocolSweep)
        return
    end

    u632 = false
end

local function noShove(a1)
    -- Line: 281
    -- upvalues: LocalPlayer (val), u631 (val), u632 (ref), nocolSweep (val)
    -- types: a1: userdata?
    local Character = LocalPlayer.Character

    if a1 and Character and a1 ~= Character and typeof(a1) == "Instance" and a1:IsA("Model") then
        u631[a1] = {mine = Character, untilT = os.clock() + 4}

        if not u632 then
            u632 = true
            task.delay(1, nocolSweep)
        end
    end
end

local function noShoveNear() -- Line: 294; upvalues: LocalPlayer (val), noShove (val), Players (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character

    if HumanoidRootPart then
        HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    end

    if Character and HumanoidRootPart then
        local Attribute = Character:GetAttribute("RigScale")
        local u18 = if type(Attribute) ~= "number" then
            1
        else
            if not (Attribute > 0) then 1 else Attribute

        local function try(a1)
            -- Line: 301
            -- upvalues: Character (val), HumanoidRootPart (val), u18 (val), noShove (upval)
            -- types: a1: userdata?
            if a1 and a1 ~= Character and a1:IsA("Model") then
                local HumanoidRootPart_2 = a1:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart_2 then
                    local Magnitude = (HumanoidRootPart_2.Position - HumanoidRootPart.Position).Magnitude
                    local Attribute = a1:GetAttribute("RigScale")

                    if Magnitude
                        < math.max(u18, if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute)
                            * 14 then
                        noShove(a1)
                    end
                end
            end
        end

        for i, j in Players:GetPlayers() do
            if j ~= LocalPlayer then
                try(j.Character)
            end
        end

        local Dummies = workspace:FindFirstChild("Dummies")

        if Dummies then
            for k, n in Dummies:GetChildren() do
                try(n)
            end
        end
    end
end

local function flashBody(a1) -- Line: 322; upvalues: u515 (val), u541 (ref), TweenService (val); types: a1: userdata
    local u3 = u515[u541]
    u541 = u541 % #u515 + 1
    u3.Adornee = a1
    u3.FillTransparency = 0.3
    u3.Enabled = true
    local v1 = TweenService:Create(
        u3,
        TweenInfo.new(0.11),
        {FillTransparency = 1}
    )

    v1.Completed:Once(function() -- Line: 329; upvalues: u3 (val)
        if 0.99 <= u3.FillTransparency then
            u3.Enabled = false
            u3.Adornee = nil
        end
    end)

    v1:Play()
end

local function showHit(a1, a2, a3, a4)
    -- Line: 339
    -- upvalues: LocalPlayer (val), noShove (val), CurrentCamera (val), u209 (val), u491 (ref), Combat (val)
    -- upvalues: FXBudget (val), Sfx (val), u498 (val), u509 (val), flashBody (val), showBar (val)
    -- types: a1: userdata?, a2: userdata?, a3: number, a4: number
    if typeof(a2) == "Instance" and a2:IsA("Model") then
        if typeof(a1) ~= "Instance" then
            a1 = nil
        end

        local Character = LocalPlayer.Character

        if not Character then
            if Character and a2 == Character and a1 and a1:IsA("Model") then
                noShove(a1)
            end
        elseif a1 == Character then
            noShove(a2)
        elseif Character and a2 == Character and a1 and a1:IsA("Model") then
            noShove(a1)
        end

        local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart
            and not (150 < (HumanoidRootPart.Position - CurrentCamera.CFrame.Position).Magnitude) then
            local BruteFx, SwordFx
            local TraitHit = _G.TraitHit

            if TraitHit and a1 then
                TraitHit(a1, a2, a3)
            end

            local HumanoidRootPart_2 = a1 and a1:FindFirstChild("HumanoidRootPart")
            local UpVector = HumanoidRootPart.CFrame.UpVector
            local v1 = if not HumanoidRootPart_2 then
                Vector3.new(0, 0, 0)
            else
                HumanoidRootPart_2.Position - HumanoidRootPart.Position
            v1 = v1 - UpVector * v1:Dot(UpVector)
            local v2 = HumanoidRootPart.Position + UpVector * 0.6
            local v3 = v2
                + (if not (0.01 < v1.Magnitude) then Vector3.new(0, 0, 0) else v1.Unit * 0.9)
            local v4 = u209[u491]
            u491 = u491 % #u209 + 1
            v4.att.WorldPosition = v3
            local HeavyFx = false

            if a3 == Combat.HEAVY_STEP then
                HeavyFx = _G.HeavyFx
            end

            if HeavyFx then
                HeavyFx.hit(v3, a2, a1)
            end

            if Combat.isSwordStep(a3) or a3 == Combat.SWORD_HEAVY_STEP then
                SwordFx = _G.SwordFx
            else
                SwordFx = false

                if a3 == Combat.SWORD_HEAVY_PRE_STEP then
                    SwordFx = _G.SwordFx
                end
            end

            if SwordFx then
                SwordFx.hit(v3, a2, a1, a3)

                HeavyFx = SwordFx
            end

            local FistFx = _G.FistFx
            local SwordFx_2 = false

            if a3 == Combat.HEAVY_PRE_STEP then
                SwordFx_2 = FistFx or _G.SwordFx
            end

            if SwordFx_2 then
                SwordFx_2.flurryHit(v3, a2, a1)

                HeavyFx = SwordFx_2
            end

            local SwordFx_3 = Combat.String[a3] and not FistFx and _G.SwordFx

            if SwordFx_3 and Character then
                if a1 == Character then
                    SwordFx_3.kick(a3 * 0.05 + 0.16, -0.4 - a3 * 0.15, 0.12)
                elseif a2 == Character then
                    SwordFx_3.kick(0.45, 1, 0.16)
                end
            end

            if Combat.isBruteStep(a3)
                or a3 == Combat.BRUTE_SLAM_STEP
                or a3 == Combat.BRUTE_LEAP_STEP then
                BruteFx = _G.BruteFx
            else
                BruteFx = false

                if a3 == Combat.BRUTE_BOOM_STEP then
                    BruteFx = _G.BruteFx
                end
            end

            if BruteFx then
                BruteFx.hit(v3, a2, a1, a3)

                HeavyFx = BruteFx
            end

            local BruteRampFx = false

            if a3 == Combat.BRUTE_RAMP_STEP then
                BruteRampFx = _G.BruteRampFx
            end

            if BruteRampFx then
                BruteRampFx(v3, a2, a1)

                HeavyFx = BruteRampFx
            end

            local FlyFx = if Combat.isSpeedStep(a3) then
                _G.SpeedFx
            else
                if a3 ~= Combat.Speed.FINAL_STEP then
                    if Combat.isFlyStep(a3) then
                        _G.FlyFx
                    else
                        if a3 ~= Combat.Fly.HEAVY_STEP then nil else _G.FlyFx
                else
                    _G.SpeedFx

            if FlyFx then
                FlyFx.hit(v3, a2, a1, a3)

                HeavyFx = FlyFx
            end

            local v5 = false

            if HeavyFx ~= nil then
                v5 = HeavyFx ~= false
            end

            local knockdown = Combat.String[a3] and Combat.String[a3].knockdown
            local hit = Combat.Sfx.hit
            local BladeHitFx = v5

            if not BladeHitFx then
                if Combat.isRiftStep(a3) or a3 == Combat.BLADE_STEP then
                    BladeHitFx = _G.BladeHitFx
                else
                    BladeHitFx = false

                    if a3 == Combat.CYCLONE_STEP then
                        BladeHitFx = _G.BladeHitFx
                    end
                end
            end

            if not v5 then
                if BladeHitFx then
                    v4.burst:Emit(1)
                    v4.sparks:Emit(if not FXBudget.reduced() then 5 else 3)
                elseif not FistFx or not Combat.String[a3] then
                    v4.core:Emit(1)
                    v4.halo:Emit(1)
                    v4.ring:Emit(1)
                    v4.streaks:Emit(if not FXBudget.reduced() then math.random(3, 4) else 2)
                end
            end

            if not v5 then
                if BladeHitFx then
                    BladeHitFx(v3, a2, a1)
                else
                    local v6

                    if a3 == Combat.SPEAR_STEP then
                        v6 = Sfx.pick(Combat.Sfx.stab)
                        v4.sound.SoundId = "rbxassetid://" .. v6.id

                        Sfx.varyOn(v4.sound, v6.id, 1, v6.volume)
                    elseif a3 ~= Combat.STAB_STEP then
                        local heavy = if not knockdown then
                            Sfx.pick(hit)
                        else
                            Combat.Sfx.heavy
                        v4.sound.SoundId = "rbxassetid://" .. heavy

                        Sfx.varyOn(v4.sound, heavy, 1, 0.9 * (Combat.Sfx.hitVol[heavy] or 1))

                        local SwordFx_4 = FistFx or _G.SwordFx

                        if SwordFx_4 and Combat.String[a3] then
                            SwordFx_4.punchHit(v3, a3, if not (0.01 < v1.Magnitude) then nil else -v1, a2, a1)
                        end
                    else
                        v6 = Sfx.pick(Combat.Sfx.stab)
                        v4.sound.SoundId = "rbxassetid://" .. v6.id

                        Sfx.varyOn(v4.sound, v6.id, 1, v6.volume)
                    end
                end
            end

            if not BladeHitFx then
                v4.sound:Play()
            end

            if knockdown then
                task.delay(
                    0.45,
                    function()
                        -- Line: 462
                        -- upvalues: a2 (val), u498 (upval), Sfx (upval), u509 (upval), Combat (upval)
                        local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")

                        if HumanoidRootPart then
                            u498.WorldPosition = HumanoidRootPart.Position
                                - HumanoidRootPart.CFrame.UpVector * 1.5
                            Sfx.varyOn(u509, Combat.Sfx.thud, 0.975, 1)
                            u509:Play()
                        end
                    end
                )
            end

            flashBody(a2)
            showBar(a2)

            local Attribute = false

            if a3 == Combat.BRUTE_BOOM_STEP then
                Attribute = a2:GetAttribute("GuardBrokenUntil")
            end

            if type(Attribute) == "number" and workspace:GetServerTimeNow() < Attribute then
                return
            end

            local BruteRampPosing = _G.BruteRampPosing

            if HumanoidRootPart.CollisionGroup == "BruteHeld" then
                return
            end

            if BruteRampPosing and BruteRampPosing(a2) then
                return
            end

            local PlayRigAction = _G.PlayRigAction

            if PlayRigAction then
                PlayRigAction(a2, "Flinch")
            end
        end
    end
end

local v14 = new(
    "ScreenGui",
    {
        Name = "CombatHud",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2,
        Parent = LocalPlayer:WaitForChild("PlayerGui"),
    }
)
local WHITE = UIStyle.WHITE
local u713 = new(
    "UIScale",
    {}
)
local u723 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        Visible = false,
        Size = UDim2.fromOffset(160, 44),
        Parent = v14,
    },
    {u713}
)
local u727 = new(
    "UIStroke",
    {Thickness = 2, Color = WHITE}
)
local u746 = new(
    "Frame",
    {
        Rotation = 45,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(22, 22),
        Size = UDim2.fromOffset(29, 29),
        BackgroundColor3 = UIStyle.INK,
        Parent = u723,
    },
    {u727}
)
local u750 = new(
    "UIGradient",
    {Rotation = 45}
)
local u760 = new(
    "Frame",
    {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = WHITE,
        Parent = u746,
    },
    {u750}
)
local u779 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        TextSize = 20,
        TextStrokeTransparency = 0.2,
        Text = "",
        Size = UDim2.fromOffset(44, 44),
        FontFace = v11,
        TextColor3 = Color3.new(1, 1, 1),
        Parent = u723,
    }
)
local u792 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        TextSize = 13,
        TextStrokeTransparency = 0.3,
        Text = "H I T S",
        Position = UDim2.fromOffset(46, 7),
        Size = UDim2.fromOffset(110, 14),
        FontFace = v11,
        TextColor3 = WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = u723,
    }
)
local u810 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        TextSize = 11,
        TextStrokeTransparency = 0.4,
        Text = "",
        Position = UDim2.fromOffset(46, 22),
        Size = UDim2.fromOffset(110, 13),
        FontFace = v11,
        TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = u723,
    }
)

local function comboLevel(a1) -- Line: 555; upvalues: u750 (val); types: a1: number
    local v1 = math.clamp(1 - a1, 0.001, 0.998)
    u750.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(v1, 1),
        NumberSequenceKeypoint.new(v1 + 0.001, 0),
        (NumberSequenceKeypoint.new(1, 0)),
    })
end

local u812 = 0
local u813 = (-1 / 0)

local function bumpCombo()
    -- Line: 568
    -- upvalues: u812 (ref), u813 (ref), Combat (val), u779 (val), WHITE (val), UIStyle (val), u810 (val), u727 (val)
    -- upvalues: u760 (val), u792 (val), u713 (val), TweenService (val), u746 (val)
    local v1 = os.clock()
    u812 = if not (v1 - u813 <= Combat.COMBO_WINDOW) then 1 else u812 + 1
    u813 = v1
    u779.Text = tostring(u812)
    v1 = Combat.tier(u812)
    local WARN = WHITE

    if not v1 then
        u810.Text = ""
    else
        WARN = if v1.name ~= "GREAT" then UIStyle.WARM else UIStyle.WARN
        u810.Text = string.format("%s  +%d%% dmg", v1.name, (math.floor((v1.mult - 1) * 100 + 0.5)))
    end

    u727.Color = WARN
    u760.BackgroundColor3 = WARN
    u792.TextColor3 = WARN
    u810.TextColor3 = if not v1 then Color3.new(1, 1, 1) else WARN
    u713.Scale = 1.2

    TweenService:Create(
        u713,
        TweenInfo.new(0.15, Enum.EasingStyle.Back),
        {Scale = 1}
    ):Play()

    u746.Rotation = -45
    TweenService:Create(
        u746,
        TweenInfo.new(0.18, Enum.EasingStyle.Quad),
        {Rotation = 45}
    ):Play()
end

local v15 = _G

function v15.StabLanded(a1, a2, a3)
    -- Line: 592
    -- upvalues: flashBody (val), showBar (val), bumpCombo (val)
    -- types: a1: userdata, a2: boolean, a3: boolean
    if a3 then
        flashBody(a1)
    end

    showBar(a1)

    if a2 then
        bumpCombo()
    end
end

local u817 = 0
local u818 = ""
local u819 = 0
local u820 = (-1 / 0)
local u821 = 0
local u822 = (-1 / 0)
local u823 = (-1 / 0)
local u824 = 0
local u825 = 0
local u827 = OverlapParams.new()
u827.FilterType = Enum.RaycastFilterType.Exclude
u827.MaxParts = 60
u827.CollisionGroup = "Hitscan"

local function v16() -- Line: 621; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if Character and Humanoid and HumanoidRootPart and 0 < Humanoid.Health then
        return Character, Humanoid, HumanoidRootPart
    end

    return nil, nil, nil
end

local function detect(a1, a2, a3, a4)
    -- Line: 635
    -- upvalues: LocalPlayer (val), Combat (val), u827 (val), u199 (val), Teams (val), BruteMech (val), bumpCombo (val)
    -- upvalues: Sfx (val), Buildings (val), Items (val), u812 (ref), showHit (val), Combat_2 (val)
    -- types: a1: number, a2: userdata?, a3: vector?
    local v1, v2
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
        v1 = nil
        v2 = nil
    else
        v1 = Character
        v2 = HumanoidRootPart
    end

    if v1 and v2 then
        local v3 = v1:GetAttribute("StunUntil") or 0

        if not (workspace:GetServerTimeNow() < v3) then
            local HumanoidRootPart_2, Humanoid_2, Parent, UpVector_2, v4, v5, v6, v7, v8, v9, v10
            local v11 = true

            if a1 ~= Combat.HEAVY_PRE_STEP then
                v11 = a1 == Combat.SWORD_HEAVY_PRE_STEP
            end

            v3 = true

            if a1 ~= Combat.HEAVY_STEP then
                v3 = true

                if a1 ~= Combat.SWORD_HEAVY_STEP then
                    v3 = v11
                end
            end

            local SwordHeavy = if a1 == Combat.HEAVY_STEP then
                Combat.FistHeavy
            else
                if a1 ~= Combat.HEAVY_PRE_STEP then
                    if a1 == Combat.SWORD_HEAVY_STEP then
                        Combat.SwordHeavy
                    else
                        if a1 ~= Combat.SWORD_HEAVY_PRE_STEP then
                            Combat.step(a1)
                        else
                            Combat.SwordHeavy
                else
                    Combat.FistHeavy
            u827.FilterDescendantsInstances = {v1, u199}
            local Attribute = v1:GetAttribute("RigScale")
            local v12 = if type(Attribute) ~= "number" then
                1
            else
                if not (Attribute > 0) then 1 else Attribute
            local v13 = a2
                or v2.CFrame * CFrame.new(0, 0, -(SwordHeavy.reach / 2 + 0.5) * v12)

            if v1:GetAttribute("WingFly") == true and not Combat.isFlyStep(a1) then
                local CurrentCamera = workspace.CurrentCamera
                v13 = v2.CFrame
                    * CFrame.Angles(if not CurrentCamera then 0 else math.asin((math.clamp(CurrentCamera.CFrame.LookVector:Dot(v2.CFrame.UpVector), -0.94, 0.94))), 0, 0)
                    * v2.CFrame:ToObjectSpace(v13)
            end

            local u1017 = {}
            local Buildings_2 = workspace:FindFirstChild("Buildings")
            local v14 = nil
            local v15 = nil
            local _workspace = workspace
            local v16 = a3 or Vector3.new(SwordHeavy.width, 5.5, SwordHeavy.reach) * v12

            for i, j in _workspace:GetPartBoundsInBox(v13, v16, u827) do
                v6 = j:FindFirstAncestorOfClass("Model")

                while v6 do
                    if v6:FindFirstChildOfClass("Humanoid") then
                        break
                    end

                    v6 = v6:FindFirstAncestorOfClass("Model")
                end

                if not v6 and not v14 and Buildings_2 and j:IsDescendantOf(Buildings_2) then
                    Parent = j

                    while Parent.Parent ~= Buildings_2 do
                        Parent = Parent.Parent
                    end

                    if Parent:GetAttribute("HP") then
                        v14 = Parent
                        v15 = j
                    end
                end

                if v6 and not u1017[v6] then
                    Humanoid_2 = v6:FindFirstChildOfClass("Humanoid")
                    HumanoidRootPart_2 = v6:FindFirstChild("HumanoidRootPart")

                    if Humanoid_2
                        and HumanoidRootPart_2
                        and 0 < Humanoid_2.Health
                        and not v6:GetAttribute("Ragdoll")
                        and not Teams.friendly(LocalPlayer, v6) then
                        if not Combat.isBruteStep(v4) or not BruteMech.riding(v6) then
                            u1017[v6] = (HumanoidRootPart_2.Position - v2.Position).Magnitude
                        end
                    end
                end
            end

            local v17 = {}
            local v18 = nil

            for k in u1017, nil, v18 do
                table.insert(v17, k)
            end

            local v19 = nil
            local v20 = Vector3.new(0, 0, 0)

            if Combat.isBruteStep(v4) then
                local v21
                v18, v16 = BruteMech.inFront(LocalPlayer, v2.Position, v13, v21 or Vector3.new(SwordHeavy.width, 5.5, SwordHeavy.reach) * v12)
                v19 = v18
                v20 = v16
            end

            if #v17 == 0 and not v19 then
                local v22

                if not v3 and v22 ~= false then
                    local MendVehicle = _G.MendVehicle

                    if MendVehicle and MendVehicle(v2) then
                        return true
                    end

                    local GatherHit = _G.GatherHit

                    if GatherHit
                        and GatherHit(if Combat.isSpeedStep(v4) then 3 else if Combat.isBruteStep(v4) then 3 else if not Combat.isFlyStep(v4) then v4 else 3, v2) then
                        bumpCombo()
                        return true
                    end

                    if v14 and v15 and v22 ~= "nodes" then
                        v12 = (v14:GetAttribute("Nation")) == LocalPlayer:GetAttribute("Nation")
                        local GatherSelected = _G.GatherSelected
                        v16 = v12

                        if v16 then
                            v16 = GatherSelected

                            if v16 then
                                v16 = true

                                if GatherSelected() ~= "RepairHammer" then
                                    v16 = GatherSelected() == "StarforgeHammer"
                                end
                            end
                        end

                        if v12 and not v16 then
                            return
                        end

                        if v16 then
                            v5 = v14:GetAttribute("HP") or 0

                            if (v14:GetAttribute("MaxHP") or 0) <= v5 then
                                return
                            end
                        end

                        if not v16 then
                            bumpCombo()
                        end

                        Sfx.at(Sfx.pick(Sfx.TreeHit), v15.Position)
                        Buildings:FireServer(if not v16 then "hit" else "repair", v14:GetAttribute("Id"), v4)

                        return true
                    end

                    return false
                end

                return false
            end

            table.sort(
                v17,
                function(a1, a2) -- Line: 721; upvalues: u1017 (val)
                    return u1017[a1] < u1017[a2]
                end
            )

            v15 = Combat.isSwordStep(v4)

            if not v15 then
                v15 = true

                if v4 ~= Combat.SWORD_HEAVY_STEP then
                    v15 = v4 == Combat.SWORD_HEAVY_PRE_STEP
                end
            end

            v14 = Combat.isRiftStep(v4)
            v18 = Combat.isBruteStep(v4)
            v16 = if not SwordHeavy.knockdown then
                if v15 then
                    2
                else
                    if v14 then
                        2
                    else
                        if v18 then
                            2
                        else
                            if not Combat.isSpeedStep(v4) then
                                Combat.isFlyStep(v4)
                                    and Combat.Fly.HITS[v4 - Combat.Fly.STEP + 1].targets
                                    or 1
                            else
                                2
            else
                3

            while v16 < #v17 do
                table.remove(v17)
            end

            bumpCombo()

            local HEAVY_PRE_DAMAGE = nil

            if v4 == Combat.STAB_STEP or v14 or v15 then
                local GatherSelected_2 = _G.GatherSelected
                v6 = GatherSelected_2 and GatherSelected_2()
                v5 = v6 and Items.def[v6]
                local melee = v5

                if melee then
                    melee = v5.melee

                    if melee then
                        local melee_2 = v5.melee
                        melee = melee_2
                            * (if v4 ~= Combat.SWORD_HEAVY_STEP then
                                if v4 ~= Combat.SWORD_HEAVY_PRE_STEP then
                                    if not v15 then
                                        if not v14 then
                                            1
                                        else
                                            Combat.RIFT_MULT[v4 - Combat.RIFT_STEP + 1]
                                    else
                                        Combat.SWORD_MULT[v4 - Combat.SWORD_STEP + 1]
                                else
                                    Combat.SWORD_HEAVY_PRE_MULT
                            else
                                Combat.SWORD_HEAVY_MULT)
                    end
                end

                HEAVY_PRE_DAMAGE = melee
            elseif v3 then
                HEAVY_PRE_DAMAGE = if not v11 then SwordHeavy.damage else Combat.HEAVY_PRE_DAMAGE
            elseif v18 then
                v5 = Items.def[Combat.BRUTE_KEY]
                HEAVY_PRE_DAMAGE = v5
                    and v5.melee * Combat.BRUTE_MULT[v4 - Combat.BRUTE_STEP + 1]
            elseif Combat.isSpeedStep(v4) then
                v5 = Items.def[Combat.Speed.KEY]
                HEAVY_PRE_DAMAGE = v5
                    and v5.melee
                        * Combat.Speed.HITS[v4 - Combat.Speed.STEP + 1].mult
            elseif Combat.isFlyStep(v4) then
                v5 = Items.def[Combat.Fly.KEY]
                HEAVY_PRE_DAMAGE = v5
                    and v5.melee
                        * Combat.Fly.HITS[v4 - Combat.Fly.STEP + 1].mult
            end

            v18 = Combat.damage(v4, u812, HEAVY_PRE_DAMAGE)
            v6 = nil
            local v23 = nil

            for n, m in v17, v6, v23 do
                v16 = m:FindFirstChild("HumanoidRootPart")
                v10 = false

                if v14 or v15 then
                    v7 = false

                    if Combat.blockKind(m:GetAttribute("Held")) == "fist" then
                        v7 = false

                        if m:GetAttribute("Form") ~= "Brute" then
                            v7 = m:GetAttribute("Form") ~= "Speedster"
                        end
                    end
                else
                    v7 = false

                    if v4 == Combat.STAB_STEP then
                        v7 = false

                        if Combat.blockKind(m:GetAttribute("Held")) == "fist" then
                            v7 = false

                            if m:GetAttribute("Form") ~= "Brute" then
                                v7 = m:GetAttribute("Form") ~= "Speedster"
                            end
                        end
                    end
                end

                if v16 and m:GetAttribute("Blocking") ~= nil and not v7 then
                    v8 = v2.Position - v16.Position
                    UpVector_2 = v16.CFrame.UpVector
                    v8 = v8 - UpVector_2 * v8:Dot(UpVector_2)
                    v9 = true

                    if not (v8.Magnitude < 0.01) then
                        v9 = Combat.BLOCK_ARC <= (v16.CFrame.LookVector:Dot(v8.Unit))
                    end

                    v10 = v9
                end

                if not v10 then
                    showHit(v1, m, v4, v18)
                end
            end

            if v19 then
                table.insert(v17, 1, v19)

                local BruteMechFx = _G.BruteMechFx

                if BruteMechFx then
                    BruteMechFx(v1, v19, if v4 ~= Combat.BRUTE_STEP + #Combat.BruteString - 1 then "claw" else "fist", v20, v2.CFrame.LookVector)
                end
            end

            Combat_2:FireServer(if not v11 then if not v3 then "hit" else "heavyHit" else "heavyPre", v4, v17)

            return true
        end
    end

    return false
end

local function lunge(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 790
    -- upvalues: BruteMech (val), LocalPlayer (val), u631 (val)
    -- types: a1: userdata, a2: userdata, a3: number, a4: number, a5: number, a6: number?, a7: vector?
    local UpVector = a2.CFrame.UpVector
    local LookVector = a7 or a2.CFrame.LookVector
    local v1 = LookVector - UpVector * LookVector:Dot(UpVector)

    if not (v1.Magnitude < 0.001) and not (a4 <= 0) then
        local Attribute_2, HumanoidRootPart, v2, v3, v4, v5
        local Unit = v1.Unit
        local Attribute = a1:GetAttribute("RigScale")
        local v6 = a3
            * (if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute)

        if a1:GetAttribute("Form") == "Brute" then
            local v7

            for i, j in BruteMech.around(LocalPlayer, a2.Position, BruteMech.NEAR) do
                v7 = BruteMech.near(j, a2.Position, UpVector, v5 * 8, Unit, 0.6, false)

                if v7 then
                    v6 = math.min(v6, (math.max(0, v7 - v5 * 2.5)))
                end
            end
        end

        local v8 = nil
        local v9 = nil
        local v10, v11, v12 = a4, a5, a6

        for k in u631, v8, v9 do
            HumanoidRootPart = k:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart then
                v2 = HumanoidRootPart.Position - a2.Position
                v3 = v2:Dot(Unit)
                Attribute_2 = k:GetAttribute("RigScale")
                v4 = if type(Attribute_2) ~= "number" then
                    1
                else
                    if not (Attribute_2 > 0) then 1 else Attribute_2

                if v3 > 0
                    and (v2 - Unit * v3 - UpVector * v2:Dot(UpVector)).Magnitude
                        < (v5 + v4) * 1.5 then
                    v6 = math.min(v6, (math.max(0, v3 - (v11 * v5 + (v12 or 0.6) * v4))))
                end
            end
        end

        if v6 < 0.05 then
            return 0
        end

        a2.AssemblyLinearVelocity = UpVector * a2.AssemblyLinearVelocity:Dot(UpVector)
            + Unit * (v6 / v10)
        local u120 = os.clock()

        LocalPlayer:SetAttribute("KnockAt", u120)

        task.delay(
            v10,
            function() -- Line: 826; upvalues: a2 (val), LocalPlayer (upval), u120 (val), UpVector (val)
                if a2.Parent and (LocalPlayer:GetAttribute("KnockAt")) == u120 then
                    a2.AssemblyLinearVelocity = UpVector * a2.AssemblyLinearVelocity:Dot(UpVector)
                    LocalPlayer:SetAttribute("KnockAt", nil)
                end
            end
        )

        return u120
    end

    return 0
end

local function chase(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 838
    -- upvalues: LocalPlayer (val), RunService (val)
    -- types: a1: userdata, a2: userdata, a3: userdata, a4: number, a5: number, a6: number, a7: number
    local v1
    local Attribute = a1:GetAttribute("RigScale")
    local v2 = a4
        * (if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute)
    local Attribute_2 = a3.Parent:GetAttribute("RigScale")
    local u42 = v2
        + a5
            * (if type(Attribute_2) ~= "number" then
                1
            else
                if not (Attribute_2 > 0) then 1 else Attribute_2)
    local u58 = a7 * v1 / math.max(a6, 0.03)
    local u61 = os.clock()

    local function steer(a1) -- Line: 843; upvalues: a2 (val), a3 (val), u42 (val), u58 (val); types: a1: number
        local UpVector = a2.CFrame.UpVector
        local v1 = a3.Position - a2.Position
        v1 = v1 - UpVector * v1:Dot(UpVector)
        local v2 = v1.Magnitude - u42
        local v3 = UpVector * a2.AssemblyLinearVelocity:Dot(UpVector)
        a2.AssemblyLinearVelocity = v3
            + (if not (v2 > 0.05) then
                Vector3.new(0, 0, 0)
            else
                v1.Unit * math.min(v2 / math.max(a1, 0.016666666666666666), u58))

        return v2 > 0.05
    end

    local v3 = a3.Position - a2.Position

    if (v3 - a2.CFrame.UpVector * v3:Dot(a2.CFrame.UpVector)).Magnitude - u42
        < 0.05 then
        return
    end

    LocalPlayer:SetAttribute("KnockAt", u61)
    steer(a6)

    local u93 = nil
    u93 = (RunService.Heartbeat:Connect(function()
        -- Line: 861
        -- upvalues: u61 (val), a2 (val), a3 (val), LocalPlayer (upval), u93 (ref), a6 (val), steer (val)
        local v1 = os.clock() - u61

        if a2.Parent and a3.Parent and (LocalPlayer:GetAttribute("KnockAt")) == u61 then
            if a6 <= v1 or not steer(a6 - v1) then
                u93:Disconnect()

                local UpVector = a2.CFrame.UpVector
                a2.AssemblyLinearVelocity = UpVector * a2.AssemblyLinearVelocity:Dot(UpVector)

                LocalPlayer:SetAttribute("KnockAt", nil)
            end

            return
        end

        u93:Disconnect()
    end))
end

local function touchAim(a1)
    -- Line: 879
    -- upvalues: MobileButtons (val), UIStyle (val), Players (val), LocalPlayer (val), Teams (val), BruteMech (val)
    -- types: a1: userdata
    local Character_2, Humanoid, HumanoidRootPart, Magnitude, v1, v2

    if not MobileButtons.isTouch() and not UIStyle.GamepadUI.isPad() then
        return
    end

    local UpVector = a1.CFrame.UpVector
    local LookVector = a1.CFrame.LookVector
    local v3 = LookVector - UpVector * LookVector:Dot(UpVector)

    if v3.Magnitude < 0.001 then
        return
    end

    local Unit_3 = nil
    local v4 = (-1 / 0)
    local v5 = a1

    for i, j in Players:GetPlayers() do
        Character_2 = j.Character
        HumanoidRootPart = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")
        Humanoid = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")

        if j ~= LocalPlayer
            and Character_2
            and HumanoidRootPart
            and Humanoid
            and 0 < Humanoid.Health
            and not Character_2:GetAttribute("Ragdoll")
            and not Teams.friendly(LocalPlayer, Character_2) then
            v1 = HumanoidRootPart.Position - v5.Position
            v1 = v1 - UpVector * v1:Dot(UpVector)
            Magnitude = v1.Magnitude

            if Magnitude > 0.5 and Magnitude <= 10 then
                v2 = v3.Unit:Dot(v1 / Magnitude)

                if v2 >= -0.1736481776669303 and v4 < v2 - Magnitude * 0.02 then
                    v4 = v2 - Magnitude * 0.02
                    Unit_3 = v1 / Magnitude
                end
            end
        end
    end

    local Character = LocalPlayer.Character

    if Character and Character:GetAttribute("Form") == "Brute" then
        local Attribute, Position, Unit, near, v6, v7

        for k, n in BruteMech.around(LocalPlayer, v5.Position, BruteMech.NEAR) do
            near = BruteMech.near
            Position = v5.Position
            Attribute = Character:GetAttribute("RigScale")
            v2 = (if type(Attribute) ~= "number" then
                1
            else
                if not (Attribute > 0) then 1 else Attribute)
                * 8
            v6, v7 = near(n, Position, UpVector, v2, Unit, -0.1736481776669303)
            v1 = v7 - v5.Position
            v1 = v1 - UpVector * v1:Dot(UpVector)

            if v6 and v6 <= 10 and 0.5 < v1.Magnitude then
                v7 = (Unit:Dot(v1.Unit)) - v6 * 0.02

                if v4 < v7 then
                    v4 = v7
                    Unit_3 = v1.Unit
                end
            end
        end
    end

    if Unit_3 then
        LocalPlayer:SetAttribute("AimAssistDir", Unit_3)
        LocalPlayer:SetAttribute("AimAssistUntil", (os.clock()) + 0.35)
    end
end

local function tryPunch()
    -- Line: 929
    -- upvalues: LocalPlayer (val), u818 (ref), u821 (ref), Combat (val), MobileButtons (val), touchAim (val)
    -- upvalues: noShoveNear (val), Items (val), u817 (ref), Traits (val), u820 (ref), u822 (ref), BladeAnim (val)
    -- upvalues: lunge (val), detect (val), u631 (val), Teams (val), Speedster (val), chase (val), SpinTraits (val)
    local Attribute, BruteFx, Character, DEPTH, DEPTH_2, FistFx, FlyFx, GatherSelected, HITS, Humanoid,
        HumanoidRootPart, HumanoidRootPart_2, Humanoid_2, Magnitude, PlayAnimAction, PlayAnimAction_2,
        PlayAnimAction_3, PlayAnimAction_4, PlayAnimAction_5, PlayAnimAction_6, RIFT_STEP, RiftString, ShowToast,
        Speed, Stab, SwordFx, SwordFx_2, Unit_2, UpVector, Y, beats, delay_6, hits, impact, lunge_2, slower, stand,
        stand_2, stand_3, u1002, u1010, u1034, u235, u296, u314, u318, u357, u460, u467, u64, u999, v1, v2, v3, v4,
        v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24
    local dispatch = 0

    while true do
        if dispatch < 83 then
            if dispatch < 41 then
                if dispatch < 20 then
                    if dispatch < 10 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    Character = LocalPlayer.Character
                                    Humanoid = Character
                                    dispatch = if not Humanoid then 2 else 1
                                else
                                    Humanoid = Character:FindFirstChildOfClass("Humanoid")
                                    dispatch = 2
                                end
                            elseif dispatch < 3 then
                                HumanoidRootPart = Character
                                dispatch = if not HumanoidRootPart then 4 else 3
                            elseif dispatch < 4 then
                                HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
                                dispatch = 4
                            else
                                dispatch = if not Character then 9 else 5
                            end
                        elseif dispatch < 7 then
                            dispatch = if dispatch < 6 then
                                if not Humanoid then 9 else 6
                            else
                                if not HumanoidRootPart then 9 else 7
                        elseif dispatch < 8 then
                            dispatch = if not (0 < Humanoid.Health) then 9 else 8
                        else
                            if dispatch < 9 then
                                u999 = Character
                                v1 = Humanoid
                                u1002 = HumanoidRootPart
                            else
                                u999 = nil
                                v1 = nil
                                u1002 = nil
                            end

                            dispatch = 10
                        end
                    elseif dispatch < 15 then
                        if dispatch < 12 then
                            dispatch = if dispatch < 11 then
                                if not u999 then 13 else 11
                            else
                                if not v1 then 13 else 12
                        elseif dispatch < 13 then
                            dispatch = if u1002 then 14 else 13
                        elseif dispatch < 14 then
                            return
                        else
                            u1010 = os.clock()
                            dispatch = if u999:GetAttribute("Form") == "Speedster" then 16 else 15
                        end
                    elseif dispatch < 17 then
                        v19 = not (dispatch < 16)
                        dispatch = 17
                    elseif dispatch < 18 then
                        dispatch = if u999:GetAttribute("Form") == "Flyer" then 19 else 18
                    else
                        v20 = not (dispatch < 19)
                        dispatch = 20
                    end
                elseif dispatch < 30 then
                    if dispatch < 25 then
                        if dispatch < 22 then
                            dispatch = if dispatch < 21 then
                                if not v20 then 23 else 21
                            else
                                if u999:GetAttribute("WingHyper") == nil then 23 else 22
                        elseif dispatch < 23 then
                            return
                        else
                            dispatch = if dispatch < 24 then
                                if v19 then 26 else 24
                            else
                                if not v20 then 34 else 25
                        end
                    elseif dispatch < 27 then
                        dispatch = if dispatch < 26 then
                            if u818 ~= "fly" then 34 else 26
                        else
                            if not (u1010 < u821) then 31 else 27
                    elseif dispatch < 28 then
                        dispatch = if not (u821 - u1010 < Combat.Speed.BUFFER) then 31 else 28
                    elseif dispatch < 29 then
                        u64 = u821
                        dispatch = if LocalPlayer:GetAttribute("SpeedQueued") == u64 then 30 else 29
                    else
                        LocalPlayer:SetAttribute("SpeedQueued", u64)

                        task.delay(
                            u64 - u1010,
                            function() -- Line: 945; upvalues: u821 (upval), u64 (val)
                                if u821 == u64 and _G.CombatAttack then
                                    _G.CombatAttack()
                                end
                            end
                        )

                        dispatch = 30
                    end
                elseif not (dispatch < 35) then
                    dispatch = if dispatch < 38 then
                        if dispatch < 36 then
                            if v1.Sit then 43 else 36
                        else
                            if dispatch < 37 then
                                if LocalPlayer:GetAttribute("InMenu") then 43 else 37
                            else
                                if u999:GetAttribute("Ragdoll") then 43 else 38
                    else
                        if dispatch < 39 then
                            if u999:GetAttribute("CarryBody") ~= nil then 43 else 39
                        else
                            if dispatch < 40 then
                                if u999:GetAttribute("Finishing") ~= nil then 43 else 40
                            else
                                if u999:GetAttribute("Strapped") ~= nil then 43 else 41
                elseif dispatch < 32 then
                    if dispatch < 31 then
                        return
                    else
                        dispatch = if not _G.SpeedLeaping then 34 else 32
                    end
                elseif dispatch < 33 then
                    dispatch = if not _G.SpeedLeaping() then 34 else 33
                elseif dispatch < 34 then
                    return
                else
                    dispatch = if u1010 < u821 then 43 else 35
                end
            elseif dispatch < 62 then
                if dispatch < 51 then
                    if dispatch < 46 then
                        if dispatch < 43 then
                            dispatch = if dispatch < 42 then
                                if u999:GetAttribute("LabSeat") ~= nil then 43 else 42
                            else
                                if u999:GetAttribute("STFly") ~= "shadow" then 44 else 43
                        elseif dispatch < 44 then
                            return
                        elseif dispatch < 45 then
                            dispatch = if not u999:GetAttribute("Carrying") then 51 else 45
                        else
                            ShowToast = _G.ShowToast
                            dispatch = if not ShowToast then 50 else 46
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            dispatch = if not MobileButtons.isTouch() then 48 else 47
                        else
                            v22 = "Your hands are full - tap DROP to put it down first"
                            dispatch = 49
                        end
                    elseif dispatch < 49 then
                        v22 = "Your hands are full - drop what you carry (G) to punch"
                        dispatch = 49
                    else
                        if not (dispatch < 50) then
                            return
                        end

                        ShowToast(v22)

                        dispatch = 50
                    end
                elseif dispatch < 56 then
                    if dispatch < 53 then
                        if dispatch < 52 then
                            v21 = u999:GetAttribute("StunUntil") or 0
                            dispatch = if workspace:GetServerTimeNow() < v21 then 55 else 52
                        else
                            v21 = u999:GetAttribute("RiftUntil") or 0
                            dispatch = if workspace:GetServerTimeNow() < v21 then 55 else 53
                        end
                    elseif dispatch < 54 then
                        v21 = u999:GetAttribute("Booming") or 0
                        dispatch = if workspace:GetServerTimeNow() < v21 then 55 else 54
                    else
                        if not (dispatch < 55) then
                            return
                        end

                        dispatch = if not LocalPlayer:GetAttribute("Blocking") then 56 else 55
                    end
                elseif dispatch < 59 then
                    if dispatch < 57 then
                        touchAim(u1002)
                        noShoveNear()

                        GatherSelected = _G.GatherSelected
                        v22 = GatherSelected
                        dispatch = if not v22 then 58 else 57
                    elseif dispatch < 58 then
                        v22 = GatherSelected()
                        dispatch = 58
                    else
                        v21 = v22
                        dispatch = if not v21 then 60 else 59
                    end
                elseif dispatch < 60 then
                    v21 = Items.def[v22]
                    dispatch = 60
                else
                    dispatch = if dispatch < 61 then
                        if not v21 then 91 else 61
                    else
                        if v21.sword then 63 else 62
                end
            elseif dispatch < 72 then
                if dispatch < 67 then
                    if dispatch < 64 then
                        dispatch = if dispatch < 63 then
                            if not v21.slash then 91 else 63
                        else
                            if v21.slash == true then 65 else 64
                    elseif dispatch < 65 then
                        v22 = false
                        dispatch = 66
                    elseif dispatch < 66 then
                        v22 = true
                        dispatch = 66
                    else
                        dispatch = if not v22 then 68 else 67
                    end
                elseif dispatch < 69 then
                    v23 = if dispatch < 68 then "blade" else "sword"
                    dispatch = 69
                elseif dispatch < 70 then
                    dispatch = if not v22 then 71 else 70
                else
                    RiftString = if dispatch < 71 then Combat.RiftString else Combat.SwordString
                    dispatch = 72
                end
            elseif dispatch < 77 then
                if dispatch < 74 then
                    dispatch = if dispatch < 73 then
                        if u821 + Combat.STRING_RESET < u1010 then 74 else 73
                    else
                        if u818 == v23 then 75 else 74
                elseif dispatch < 75 then
                    u817 = 0
                    dispatch = 75
                elseif dispatch < 76 then
                    u818 = v23
                    u817 = u817 % #RiftString + 1
                    u235 = RiftString[u817]
                    v24 = Traits.mult(u999, "swing_speed")
                    u820 = u1010
                    u822 = u1010
                    u821 = u1010 + u235.recover / v24

                    LocalPlayer:SetAttribute("AttackUntil", u1010 + u235.recover / v24)

                    PlayAnimAction = _G.PlayAnimAction
                    dispatch = if not PlayAnimAction then 77 else 76
                else
                    PlayAnimAction(u235.action)

                    dispatch = 77
                end
            elseif dispatch < 80 then
                if dispatch < 78 then
                    SwordFx = _G.SwordFx
                    dispatch = if not SwordFx then 81 else 78
                elseif dispatch < 79 then
                    dispatch = if v22 then 80 else 79
                else
                    SwordFx.swing(u999, u235.action)

                    dispatch = 80
                end
            elseif dispatch < 81 then
                SwordFx.swingSound(u999, u235.action, 0)

                dispatch = 81
            elseif dispatch < 82 then
                dispatch = if not v22 then 83 else 82
            else
                RIFT_STEP = Combat.RIFT_STEP
                dispatch = 84
            end
        elseif dispatch < 128 then
            if dispatch < 105 then
                if dispatch < 95 then
                    if dispatch < 90 then
                        if dispatch < 85 then
                            if dispatch < 84 then
                                RIFT_STEP = Combat.SWORD_STEP
                                dispatch = 84
                            else
                                u296 = RIFT_STEP + u817 - 1
                                v22 = BladeAnim.CUTS[u235.action]
                                u314 = math.max(0.05, (v22.hits[2] - v22.wind) / v24)
                                u318 = Combat.SWORD_LUNGE[u817]

                                task.delay(
                                    v22.wind / v24,
                                    function()
                                        -- Line: 1012
                                        -- upvalues: u820 (upval), u1010 (val), u1002 (val), lunge (upval), u999 (val)
                                        -- upvalues: u318 (val), u314 (val)
                                        if u820 == u1010 and u1002.Parent then
                                            lunge(u999, u1002, u318, u314, 3.2)

                                            local SwordFx = _G.SwordFx

                                            if SwordFx then
                                                SwordFx.dust(u999)
                                            end
                                        end
                                    end
                                )

                                dispatch = if typeof(v21.size) ~= "Vector3" then 86 else 85
                            end
                        elseif dispatch < 86 then
                            Y = v21.size.Y
                            dispatch = 87
                        elseif dispatch < 87 then
                            Y = 4.5
                            dispatch = 87
                        else
                            u357 = false
                            hits = v22.hits
                            v7 = nil
                            v8 = nil
                            local dispatchExit = nil

                            for i8, i9 in hits, v7, v8 do
                                local dispatch2 = 88

                                while true do
                                    task.delay(
                                        i9 / v24,
                                        function()
                                            -- Line: 1026
                                            -- upvalues: u357 (ref), u820 (upval), u1010 (val), u1002 (val), u999 (val)
                                            -- upvalues: BladeAnim (upval), u235 (val), i9 (val), Y (val)
                                            -- upvalues: detect (upval), u296 (val), i8 (val)
                                            if not u357 and u820 == u1010 and u1002.Parent then
                                                local Attribute = u999:GetAttribute("RigScale")
                                                local v1 = if type(Attribute) ~= "number" then
                                                    1
                                                else
                                                    if not (Attribute > 0) then 1 else Attribute
                                                local v2, v3 = BladeAnim.bladeAt(u235.action, i9)
                                                local v4 = v2 + v3 * (Y * 0.5)
                                                v2 = u1002.CFrame
                                                    * CFrame.lookAt(v4 * v1, (v4 + v3) * v1)
                                                local v5 = detect
                                                local v6 = Vector3.new(4.5, 4.5, Y + 2.5) * v1

                                                if v5(u296, v2, v6, i8 == 2) then
                                                    u357 = true
                                                end
                                            end
                                        end
                                    )
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 90
                        end
                    elseif dispatch < 92 then
                        if dispatch < 91 then
                            return
                        else
                            dispatch = if not v21 then 96 else 92
                        end
                    elseif dispatch < 93 then
                        dispatch = if not v21.melee then 96 else 93
                    elseif dispatch < 94 then
                        Stab = Combat.Stab
                        u817 = 0
                        u820 = u1010
                        u821 = u1010 + Stab.recover

                        LocalPlayer:SetAttribute("AttackUntil", u1010 + Stab.recover)

                        PlayAnimAction_2 = _G.PlayAnimAction
                        dispatch = if not PlayAnimAction_2 then 95 else 94
                    else
                        PlayAnimAction_2(Stab.action)

                        dispatch = 95
                    end
                elseif dispatch < 100 then
                    if dispatch < 97 then
                        if dispatch < 96 then
                            task.delay(Stab.impact, detect, Combat.STAB_STEP)
                            return
                        else
                            dispatch = if not v21 then 101 else 97
                        end
                    elseif dispatch < 98 then
                        dispatch = if not v21.swing then 101 else 98
                    elseif dispatch < 99 then
                        u817 = 0
                        u820 = u1010
                        u821 = u1010 + 0.62

                        LocalPlayer:SetAttribute("AttackUntil", u1010 + 0.62)

                        PlayAnimAction_3 = _G.PlayAnimAction
                        dispatch = if not PlayAnimAction_3 then 100 else 99
                    else
                        PlayAnimAction_3("ToolSwing")

                        dispatch = 100
                    end
                elseif dispatch < 102 then
                    if dispatch < 101 then
                        task.delay(0.38, detect, 3)
                        return
                    else
                        dispatch = if u999:GetAttribute("Form") ~= "Brute" then 113 else 102
                    end
                elseif dispatch < 103 then
                    dispatch = if u821 + Combat.STRING_RESET < u1010 then 104 else 103
                elseif dispatch < 104 then
                    dispatch = if u818 == "brute" then 105 else 104
                else
                    u817 = 0
                    dispatch = 105
                end
            elseif dispatch < 117 then
                if dispatch < 112 then
                    if dispatch < 107 then
                        if dispatch < 106 then
                            u818 = "brute"
                            u817 = u817 % #Combat.BruteClicks + 1
                            u460 = Combat.BruteClicks[u817]
                            u467 = Traits.mult(u999, "punch_speed")
                            u820 = u1010
                            u822 = u1010
                            u821 = u1010 + u460.recover / u467

                            LocalPlayer:SetAttribute("AttackUntil", u1010 + u460.recover / u467)

                            PlayAnimAction_4 = _G.PlayAnimAction
                            dispatch = if not PlayAnimAction_4 then 107 else 106
                        else
                            PlayAnimAction_4(u460.action)

                            dispatch = 107
                        end
                    elseif dispatch < 108 then
                        BruteFx = _G.BruteFx
                        dispatch = if not BruteFx then 109 else 108
                    elseif dispatch < 109 then
                        BruteFx.swing(u999, u460.action)

                        dispatch = 109
                    else
                        task.delay(
                            u460.lungeAt / u467,
                            function()
                                -- Line: 1086
                                -- upvalues: u820 (upval), u1010 (val), u1002 (val), u999 (val), lunge (upval)
                                -- upvalues: u460 (val), u467 (val)
                                if u820 == u1010
                                    and u1002.Parent
                                    and (u999:GetAttribute("Booming") or 0) <= workspace:GetServerTimeNow() then
                                    lunge(u999, u1002, u460.lunge, u460.lungeLen / u467, 4.2)
                                end
                            end
                        )

                        beats = u460.beats
                        v3 = nil
                        v4 = nil
                        local dispatchExit2 = nil

                        for i10, i11 in beats, v3, v4 do
                            local dispatch3 = 110

                            while true do
                                task.delay(
                                    Combat.BruteString[i11].impact / u467,
                                    function()
                                        -- Line: 1092
                                        -- upvalues: u820 (upval), u1010 (val), u999 (val), detect (upval)
                                        -- upvalues: Combat (upval), i11 (val), i10 (val)
                                        if u820 == u1010
                                            and (u999:GetAttribute("Booming") or 0)
                                                <= workspace:GetServerTimeNow() then
                                            detect(Combat.BRUTE_STEP + i11 - 1, nil, nil, i10 == 1)
                                        end
                                    end
                                )
                                break
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 112
                    end
                elseif dispatch < 114 then
                    if dispatch < 113 then
                        return
                    else
                        dispatch = if v19 then 115 else 114
                    end
                elseif dispatch < 115 then
                    dispatch = if not v20 then 174 else 115
                elseif dispatch < 116 then
                    dispatch = if not v19 then 117 else 116
                else
                    Speed = Combat.Speed
                    dispatch = 118
                end
            elseif dispatch < 122 then
                if dispatch < 119 then
                    if dispatch < 118 then
                        Speed = Combat.Fly
                        dispatch = 118
                    else
                        HITS = Speed.HITS
                        dispatch = if not v19 then 120 else 119
                    end
                elseif dispatch < 120 then
                    v2 = "speed"
                    dispatch = 121
                elseif dispatch < 121 then
                    v2 = "fly"
                    dispatch = 121
                else
                    dispatch = if u821 + Combat.STRING_RESET < u1010 then 123 else 122
                end
            elseif dispatch < 125 then
                if dispatch < 123 then
                    dispatch = if u818 == v2 then 124 else 123
                elseif dispatch < 124 then
                    u817 = 0
                    dispatch = 124
                else
                    u818 = v2
                    u817 = u817 % #HITS + 1
                    u1034 = u817
                    v3 = HITS[u1034]
                    v24 = Traits.mult(u999, "punch_speed")
                    u820 = u1010
                    u822 = u1010
                    u821 = u1010 + v3.recover / v24

                    LocalPlayer:SetAttribute("AttackUntil", u1010 + v3.recover / v24)

                    PlayAnimAction_6 = _G.PlayAnimAction
                    dispatch = if not PlayAnimAction_6 then 126 else 125
                end
            elseif dispatch < 126 then
                PlayAnimAction_6(v3.action)

                dispatch = 126
            elseif dispatch < 127 then
                dispatch = if not v20 then 128 else 127
            else
                FlyFx = _G.FlyFx
                dispatch = 129
            end
        elseif dispatch < 166 then
            if dispatch < 155 then
                if dispatch < 133 then
                    if dispatch < 130 then
                        if dispatch < 129 then
                            FlyFx = _G.SpeedFx
                            dispatch = 129
                        else
                            dispatch = if not FlyFx then 131 else 130
                        end
                    elseif dispatch < 131 then
                        FlyFx.swing(u999, u1034, 0)

                        dispatch = 131
                    elseif dispatch < 132 then
                        Unit_2 = nil
                        v5 = nil
                        v4 = u999:GetAttribute("RigScale")
                        dispatch = if type(v4) ~= "number" then 134 else 132
                    else
                        dispatch = if not (v4 > 0) then 134 else 133
                    end
                elseif dispatch < 135 then
                    v6 = if dispatch < 134 then v4 else 1
                    dispatch = 135
                elseif dispatch < 153 then
                    UpVector = u1002.CFrame.UpVector
                    v8 = (-1 / 0)
                    v9 = u631
                    v10 = nil
                    v11 = nil
                    local dispatchExit3 = nil

                    for i12 in v9, v10, v11 do
                        local dispatch4 = 136

                        while true do
                            if dispatch4 < 144 then
                                if dispatch4 < 140 then
                                    if dispatch4 < 138 then
                                        if dispatch4 < 137 then
                                            HumanoidRootPart_2 = i12:FindFirstChild("HumanoidRootPart")
                                            Humanoid_2 = i12:FindFirstChildOfClass("Humanoid")

                                            if not HumanoidRootPart_2 then
                                                break
                                            else
                                                dispatch4 = 137
                                            end
                                        elseif not Humanoid_2 then
                                            break
                                        else
                                            dispatch4 = 138
                                        end
                                    elseif dispatch4 < 139 then
                                        if not (0 < Humanoid_2.Health) then
                                            break
                                        else
                                            dispatch4 = 139
                                        end
                                    elseif i12:GetAttribute("Ragdoll") then
                                        break
                                    else
                                        dispatch4 = 140
                                    end
                                elseif dispatch4 < 142 then
                                    if not (dispatch4 < 141) then
                                        v15 = HumanoidRootPart_2.Position - u1002.Position
                                        v15 = v15 - UpVector * v15:Dot(UpVector)
                                        Magnitude = v15.Magnitude
                                        dispatch4 = if not (Magnitude > 0.3) then 143 else 142
                                    elseif Teams.friendly(LocalPlayer, i12) then
                                        break
                                    else
                                        dispatch4 = 141
                                    end
                                else
                                    v16 = if dispatch4 < 143 then
                                        v15.Unit:Dot(u1002.CFrame.LookVector)
                                    else
                                        -1
                                    dispatch4 = 144
                                end
                            elseif dispatch4 < 148 then
                                if dispatch4 < 146 then
                                    if not (dispatch4 < 145) then
                                        v17 = Speed.AIM * v6
                                        DEPTH = Speed.DEPTH
                                        Attribute = i12:GetAttribute("RigScale")
                                        dispatch4 = if type(Attribute) ~= "number" then 148 else 146
                                    elseif not (Speed.AIM_DOT <= v16) then
                                        break
                                    else
                                        dispatch4 = 145
                                    end
                                elseif dispatch4 < 147 then
                                    dispatch4 = if not (Attribute > 0) then 148 else 147
                                else
                                    v18 = Attribute
                                    dispatch4 = 149
                                end
                            elseif not (dispatch4 < 150) then
                                if not (dispatch4 < 151) then
                                    v8 = v16 - Magnitude * 0.1
                                    Unit_2 = v15.Unit
                                    v5 = HumanoidRootPart_2
                                    break
                                end

                                if not (v8 < v16 - Magnitude * 0.1) then
                                    break
                                else
                                    dispatch4 = 151
                                end
                            elseif dispatch4 < 149 then
                                v18 = 1
                                dispatch4 = 149
                            elseif not (Magnitude <= v17 + DEPTH * v18) then
                                break
                            else
                                dispatch4 = 150
                            end
                        end

                        if dispatchExit3 then
                            break
                        end
                    end

                    dispatch = 153
                elseif dispatch < 154 then
                    dispatch = if not Unit_2 then 155 else 154
                else
                    LocalPlayer:SetAttribute("AimAssistDir", Unit_2)
                    LocalPlayer:SetAttribute("AimAssistUntil", u1010 + v3.impact / v24 + 0.06)

                    dispatch = 155
                end
            elseif dispatch < 160 then
                if dispatch < 157 then
                    if dispatch < 156 then
                        dispatch = if u999:GetAttribute("WingFly") ~= true then 166 else 156
                    else
                        v9 = Speedster
                        dispatch = if not v5 then 164 else 157
                    end
                elseif dispatch < 158 then
                    v10 = {target = v5}
                    stand = v3.stand
                    dispatch = if stand then 159 else 158
                elseif dispatch < 159 then
                    stand = Speed.STAND
                    dispatch = 159
                else
                    v12 = stand * v6
                    DEPTH_2 = Speed.DEPTH
                    v8 = v5.Parent:GetAttribute("RigScale")
                    dispatch = if type(v8) ~= "number" then 162 else 160
                end
            elseif dispatch < 163 then
                if dispatch < 161 then
                    dispatch = if not (v8 > 0) then 162 else 161
                else
                    v14 = if dispatch < 162 then v8 else 1
                    dispatch = 163
                end
            elseif dispatch < 164 then
                v10.want = v12 + DEPTH_2 * v14
                v10.from = u1010
                v10.till = u1010 + v3.impact / v24 + 0.05
                dispatch = 165
            elseif dispatch < 165 then
                v10 = nil
                dispatch = 165
            else
                v9.hold = v10
                dispatch = 173
            end
        elseif dispatch < 176 then
            if dispatch < 171 then
                if dispatch < 168 then
                    if dispatch < 167 then
                        dispatch = if not v5 then 170 else 167
                    else
                        v9 = chase
                        v12 = v5
                        stand_2 = v3.stand
                        dispatch = if stand_2 then 169 else 168
                    end
                elseif dispatch < 169 then
                    stand_2 = Speed.STAND
                    dispatch = 169
                elseif dispatch < 170 then
                    v9(u999, u1002, v12, stand_2, Speed.DEPTH, v3.impact / v24, Speed.STICK)

                    dispatch = 173
                else
                    v9 = lunge
                    lunge_2 = v3.lunge
                    v13 = v3.impact / v24
                    stand_3 = v3.stand
                    dispatch = if stand_3 then 172 else 171
                end
            elseif dispatch < 173 then
                if dispatch < 172 then
                    stand_3 = Speed.STAND
                    dispatch = 172
                else
                    v9(u999, u1002, lunge_2, v13, stand_3, Speed.DEPTH)

                    dispatch = 173
                end
            elseif dispatch < 174 then
                task.delay(
                    v3.impact / v24,
                    function()
                        -- Line: 1153
                        -- upvalues: u820 (upval), u1010 (val), u999 (val), detect (upval), Speed (val), u1034 (val)
                        if u820 == u1010
                            and (u999:GetAttribute("Booming") or 0) <= workspace:GetServerTimeNow() then
                            detect(Speed.STEP + u1034 - 1, nil, nil, if u1034 % 2 ~= 1 then "nodes" else true)
                        end
                    end
                )
                return
            else
                dispatch = if dispatch < 175 then
                    if u821 + Combat.STRING_RESET < u1010 then 176 else 175
                else
                    if u818 == "fist" then 177 else 176
            end
        elseif dispatch < 181 then
            if dispatch < 178 then
                if dispatch < 177 then
                    u817 = 0
                    dispatch = 177
                else
                    u818 = "fist"
                    u817 = u817 % #Combat.String + 1
                    v20 = Combat.String[u817]
                    u820 = u1010
                    u822 = u1010
                    u821 = u1010 + v20.recover / Traits.mult(u999, "punch_speed")

                    LocalPlayer:SetAttribute("AttackUntil", u1010 + v20.recover / (Traits.mult(u999, "punch_speed")))

                    PlayAnimAction_5 = _G.PlayAnimAction
                    dispatch = if not PlayAnimAction_5 then 179 else 178
                end
            elseif dispatch < 179 then
                PlayAnimAction_5(v20.action)

                dispatch = 179
            elseif dispatch < 180 then
                SwordFx_2 = _G.SwordFx
                dispatch = if not SwordFx_2 then 181 else 180
            else
                SwordFx_2.swingSound(u999, v20.action, 0)

                dispatch = 181
            end
        elseif dispatch < 184 then
            if dispatch < 182 then
                FistFx = _G.FistFx
                dispatch = if not FistFx then 183 else 182
            elseif dispatch < 183 then
                FistFx.swish(u999, v20.action, 0)

                dispatch = 183
            else
                v19 = u817
                delay_6 = task.delay
                impact = v20.impact
                dispatch = if not SpinTraits.has(u999, "Juggernaut") then 185 else 184
            end
        else
            if dispatch < 185 then
                slower = SpinTraits.N.Juggernaut.slower
            else
                if not (dispatch < 186) then
                    delay_6(impact * slower, detect, v19)
                    return
                end

                slower = 1
            end

            dispatch = 186
        end
    end
end

Keybinds.bind(
    "NationsPunch",
    "attack",
    function(a1, a2, a3) -- Line: 1186; upvalues: tryPunch (val)
        if a2 == Enum.UserInputState.Begin then
            local GatherUse = _G.GatherUse

            if not GatherUse or not GatherUse() then
                tryPunch()
            end
        end

        return Enum.ContextActionResult.Pass
    end,
    nil,
    Enum.KeyCode.ButtonR2
)

local v17 = {"onFoot", "combat", "brute"}
_G.CombatAttack = tryPunch

MobileButtons.register(
    "attack",
    {
        label = "ATK",
        kind = "hold",
        slot = 1,
        priority = 10,
        contexts = v17,
        onPress = function() -- Line: 1207; upvalues: tryPunch (val), MobileButtons (val), u821 (ref)
            local GatherUse = _G.GatherUse

            if GatherUse and GatherUse() then
                return
            end

            tryPunch()

            task.spawn(function() -- Line: 1213; upvalues: MobileButtons (upval), u821 (upval), tryPunch (upval)
                local v1

                while MobileButtons.isDown("attack") do
                    task.wait(0.05)

                    v1 = os.clock()

                    if u821 <= v1 and MobileButtons.isDown("attack") then
                        tryPunch()
                    end
                end
            end)
        end,
    }
)

local v18 = game:GetService("ProximityPromptService")

local function v19(a1) -- Line: 1238; upvalues: Items (val); types: a1: userdata
    local Attribute = a1:GetAttribute("Held")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = Items.def[Attribute]
    end

    return not (v1 and (v1.melee or v1.slash or v1.swing))
end

local u927 = {
    cancel = "PunchHeavyCancel",
    lunge = 2.5,
    reach = 2.4,
    fx = "HeavyFx",
    s = Combat.FistHeavy,
    windup = Combat.HEAVY_WINDUP,
    step = Combat.HEAVY_STEP,
    pre = Combat.HEAVY_PRE,
    preStep = Combat.HEAVY_PRE_STEP,
    preStop = Combat.HEAVY_PRE_STOP,
}
u927.lunges = {
    {Combat.HEAVY_WINDUP, Combat.HEAVY_PRE[1], 1.2},
    {0.44, Combat.HEAVY_PRE[2], 0.6},
    {0.62, Combat.FistHeavy.impact, 1.75},
}
local u950 = {
    cancel = "SwordHeavyCancel",
    reach = 4.2,
    fx = "SwordFx",
    s = Combat.SwordHeavy,
    windup = Combat.SWORD_WINDUP,
    step = Combat.SWORD_HEAVY_STEP,
    lunge = Combat.SWORD_HEAVY_LUNGE,
    pre = Combat.SWORD_HEAVY_PRE,
    preStep = Combat.SWORD_HEAVY_PRE_STEP,
}
u950.preStop = Combat.SWORD_HITSTOP[1]
u950.lunges = {
    {Combat.SWORD_WINDUP, Combat.SWORD_HEAVY_PRE[1], 1.1},
    {0.55, Combat.SWORD_HEAVY_PRE[2], 0.5},
    {
        BladeAnim.CUTS.SwordHeavy.final,
        Combat.SwordHeavy.impact,
        Combat.SWORD_HEAVY_LUNGE * 0.8,
    },
}
local u978 = {
    windup = 0.1,
    cancel = "BruteGrabMiss",
    lunge = 1.6,
    reach = 3.6,
    fx = "BruteFx",
    preStep = 0,
    preStop = 0,
}
u978.s = {
    action = "BruteGrab",
    damage = 0,
    recover = 2,
    push = 0,
    lift = 0,
    stun = 0,
    knockdown = false,
    impact = BruteCombatAnim.GRAB_AT,
    reach = Combat.BRUTE_GRAB_REACH,
    width = Combat.BRUTE_GRAB_WIDTH,
}
u978.step = Combat.BRUTE_SLAM_STEP
u978.pre = {}
u978.lunges = {{0.1, BruteCombatAnim.GRAB_AT, 1.6}}
local u996 = {
    cancel = "SpeedBarrageCancel",
    lunge = 0,
    reach = 0,
    fx = "SpeedFx",
    preStep = 0,
    preStop = 0,
}
u996.s = {
    damage = 0,
    width = 5,
    push = 0,
    lift = 0,
    stun = 0,
    knockdown = false,
    action = Combat.Speed.BARRAGE.action,
    impact = Combat.Speed.BARRAGE.final,
    recover = Combat.Speed.BARRAGE.busy,
    reach = Combat.Speed.BARRAGE.range,
}
u996.windup = Combat.Speed.BARRAGE.coil
u996.step = Combat.Speed.FINAL_STEP
u996.pre = {}
u996.lunges = {}
u996.lock = {
    stand = Combat.Speed.BARRAGE.stand,
    till = Combat.Speed.BARRAGE.final,
    cutWait = Combat.Speed.BARRAGE.cutWait,
}
local u1027 = {
    lunge = 0,
    reach = 0,
    fx = "FlyFx",
    preStep = 0,
    preStop = 0,
}
u1027.s = {
    damage = 0,
    width = 5,
    push = 0,
    lift = 0,
    stun = 0,
    knockdown = false,
    action = Combat.Fly.IMPALE.action,
    impact = Combat.Fly.IMPALE.impact,
    recover = Combat.Fly.IMPALE.busy,
    reach = Combat.Fly.IMPALE.range,
}
u1027.windup = Combat.Fly.IMPALE.windup
u1027.step = Combat.Fly.HEAVY_STEP
u1027.cancel = Combat.Fly.IMPALE.cancel
u1027.pre = {}
u1027.lunges = {}
u1027.lock = {
    stand = Combat.Fly.IMPALE.stand,
    till = Combat.Fly.IMPALE.impact + Combat.Fly.IMPALE.hold,
    cutWait = Combat.Fly.IMPALE.cutWait,
}
local u1065 = {}

for n, m in SpinTraits.CRIT do
    v9 = {
        windup = 0.15,
        cancel = "",
        reach = 2.6,
        fx = "",
        preStep = 0,
        preStop = 0,
        s = {
            action = "",
            damage = 0,
            reach = 5.5,
            width = 4,
            push = 0,
            lift = 0,
            stun = 0,
            knockdown = false,
            impact = m.grab,
            recover = m.missed,
        },
        step = Combat.HEAVY_STEP,
        lunge = m.lunge,
        pre = {},
        lunges = {{0.1, m.grab, m.lunge}},
        crit = m,
    }
    u1065[m] = v9
end

local function heavyKind(a1)
    -- Line: 1287
    -- upvalues: Items (val), u996 (val), u1027 (val), u978 (val), SpinTraits (val), u1065 (val), u927 (val), u950 (val)
    -- types: a1: userdata
    local Attribute = a1:GetAttribute("Held")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = Items.def[Attribute]
    end

    if (not v1 or not v1.melee and not v1.slash and not v1.swing)
        and a1:GetAttribute("Form") == "Speedster" then
        return u996
    end

    local Attribute_2 = a1:GetAttribute("Held")
    v1 = false

    if type(Attribute_2) == "string" then
        v1 = Items.def[Attribute_2]
    end

    if (not v1 or not v1.melee and not v1.slash and not v1.swing)
        and a1:GetAttribute("Form") == "Flyer" then
        return u1027
    end

    local Attribute_3 = a1:GetAttribute("Held")
    v1 = false

    if type(Attribute_3) == "string" then
        v1 = Items.def[Attribute_3]
    end

    if (not v1 or not v1.melee and not v1.slash and not v1.swing)
        and a1:GetAttribute("Form") == "Brute" then
        return u978
    end

    local v2 = SpinTraits.crit(a1)

    if v2 then
        return u1065[v2]
    end

    v2 = a1:GetAttribute("Held")
    v1 = false

    if type(v2) == "string" then
        v1 = Items.def[v2]
    end

    if not v1 or not v1.melee and not v1.slash and not v1.swing then
        return u927
    end

    local Attribute_4 = a1:GetAttribute("Held")
    v1 = false

    if type(Attribute_4) == "string" then
        v1 = Items.def[Attribute_4]
    end

    if v1 and v1.sword then
        return u950
    end

    return nil
end

local u1085 = u927

local function cancelHeavy(a1)
    -- Line: 1310
    -- upvalues: u823 (ref), u1085 (ref), u824 (ref), u821 (ref), LocalPlayer (val), u825 (ref), Combat (val)
    -- upvalues: Speedster (val), Combat_2 (val)
    -- types: a1: boolean
    local v1 = os.clock()

    if u823 + u1085.windup <= v1 then
        return
    end

    u823 = (-1 / 0)
    u824 = u824 + 1
    u821 = os.clock()

    LocalPlayer:SetAttribute("AttackUntil", 0)

    u825 = (workspace:GetServerTimeNow()) + Combat.HEAVY_REFUND
    Speedster.hold = nil
    local PlayAnimAction = _G.PlayAnimAction

    if PlayAnimAction and u1085.cancel ~= "" then
        PlayAnimAction(u1085.cancel)
    end

    v1 = _G[u1085.fx]
    local Character = LocalPlayer.Character

    if v1 and Character then
        v1.stop(Character)
    end

    if a1 then
        Combat_2:FireServer("heavyCancel")
    end
end

local function canHeavy()
    -- Line: 1334
    -- upvalues: LocalPlayer (val), heavyKind (val), MobileButtons (val), u825 (ref), u996 (val)
    local v1, v2, v3
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
        v1 = nil
        v2 = nil
        v3 = nil
    else
        v1 = Character
        v2 = Humanoid
        v3 = HumanoidRootPart
    end

    local v4 = v1 and heavyKind(v1)

    if v1
        and v2
        and v3
        and v4
        and not v2.Sit
        and not LocalPlayer:GetAttribute("InMenu")
        and not v1:GetAttribute("Ragdoll")
        and v1:GetAttribute("InShip") == nil
        and v1:GetAttribute("RigFly") ~= true
        and v1:GetAttribute("SitAt") == nil
        and not LocalPlayer:GetAttribute("Blocking")
        and v1:GetAttribute("CarryBody") == nil
        and v1:GetAttribute("Finishing") == nil
        and v1:GetAttribute("WingHyper") == nil
        and v1:GetAttribute("STFly") ~= "shadow" then
        if v1:GetAttribute("Carrying") then
            local ShowToast = _G.ShowToast

            if ShowToast then
                ShowToast(if not MobileButtons.isTouch() then "Your hands are full - drop what you carry (G) to punch" else "Your hands are full - tap DROP to put it down first")
            end

            return nil, nil, nil
        end

        local ServerTimeNow = workspace:GetServerTimeNow()
        local Attribute = LocalPlayer:GetAttribute("HeavyReadyAt")

        if not (ServerTimeNow < (v1:GetAttribute("StunUntil") or 0))
            and not (ServerTimeNow < (v1:GetAttribute("RiftUntil") or 0))
            and not (ServerTimeNow < u825)
            and not (ServerTimeNow < (v1:GetAttribute("Booming") or 0)) then
            if type(Attribute) == "number" and ServerTimeNow < Attribute then
                return nil, nil, nil
            end

            if v4 == u996 and _G.SpeedLeaping and _G.SpeedLeaping() then
                return nil, nil, nil
            end

            return v1, v3, v4
        end

        return nil, nil, nil
    end

    return nil, nil, nil
end

local u1097 = -1

local function bruteCatch(a1, a2, a3, a4, a5)
    -- Line: 1366
    -- upvalues: Combat (val), u827 (val), u199 (val), Teams (val), LocalPlayer (val)
    -- types: a1: userdata, a2: userdata, a3: number?, a4: number?, a5: boolean?
    local Humanoid, HumanoidRootPart, Magnitude, v1
    local Attribute = a1:GetAttribute("RigScale")
    local v2 = if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute
    local BRUTE_GRAB_REACH = a3 or Combat.BRUTE_GRAB_REACH
    u827.FilterDescendantsInstances = {a1, u199}
    local v3 = nil
    local v4 = (1 / 0)
    local _workspace = workspace
    local v5 = a2.CFrame * CFrame.new(0, 0, -(BRUTE_GRAB_REACH / 2 + 0.5) * v2)

    for i, j in _workspace:GetPartBoundsInBox(v5, Vector3.new(a4 or Combat.BRUTE_GRAB_WIDTH, 5.5, BRUTE_GRAB_REACH) * v2, u827) do
        v1 = j:FindFirstAncestorOfClass("Model")

        while v1 do
            if v1:FindFirstChildOfClass("Humanoid") then
                break
            end

            v1 = v1:FindFirstAncestorOfClass("Model")
        end

        if v1 and v1 ~= v3 then
            Humanoid = v1:FindFirstChildOfClass("Humanoid")
            HumanoidRootPart = v1:FindFirstChild("HumanoidRootPart")

            if Humanoid
                and HumanoidRootPart
                and 0 < Humanoid.Health
                and not v1:GetAttribute("Ragdoll") then
                if a5 then
                    if v1:GetAttribute("InShip") == nil
                        and v1:GetAttribute("Downed") == nil
                        and not Teams.friendly(LocalPlayer, v1) then
                        Magnitude = (HumanoidRootPart.Position - a2.Position).Magnitude

                        if Magnitude < v4 then
                            v3 = v1
                            v4 = Magnitude
                        end
                    end
                elseif not v1:GetAttribute("Animal")
                    and v1:GetAttribute("InShip") == nil
                    and v1:GetAttribute("Downed") == nil
                    and not Teams.friendly(LocalPlayer, v1) then
                    Magnitude = (HumanoidRootPart.Position - a2.Position).Magnitude

                    if Magnitude < v4 then
                        v3 = v1
                        v4 = Magnitude
                    end
                end
            end
        end
    end

    return v3
end

local function speedHold(a1, a2)
    -- Line: 1393
    -- upvalues: u1085 (ref), Speedster (val), Combat (val), u823 (ref)
    -- types: a1: userdata, a2: userdata?
    local v1
    local HumanoidRootPart = a2 and a2:FindFirstChild("HumanoidRootPart")
    local lock = u1085.lock

    if not HumanoidRootPart or not a2 or not lock then
        v1 = nil
    else
        v1 = {target = HumanoidRootPart}
        local v2 = lock.stand - Combat.Speed.DEPTH
        local Attribute = a1:GetAttribute("RigScale")
        local v3 = v2
            * (if type(Attribute) ~= "number" then 1 else if not (Attribute > 0) then 1 else Attribute)
        local DEPTH = Combat.Speed.DEPTH
        local Attribute_2 = a2:GetAttribute("RigScale")
        v1.want = v3
            + DEPTH
                * (if type(Attribute_2) ~= "number" then
                    1
                else
                    if not (Attribute_2 > 0) then 1 else Attribute_2)
        v1.from = u823 + 0.09
        v1.till = u823 + lock.till + 0.05
    end

    Speedster.hold = v1
end

local function startHeavy()
    -- Line: 1404
    -- upvalues: canHeavy (val), u823 (ref), u1085 (ref), touchAim (val), u824 (ref), u825 (ref), Combat (val)
    -- upvalues: u817 (ref), u820 (ref), u821 (ref), LocalPlayer (val), Combat_2 (val), noShoveNear (val)
    -- upvalues: speedHold (val), SpinTraits (val), lunge (val), bruteCatch (val), u978 (val), BruteCombatAnim (val)
    -- upvalues: u1097 (ref), BruteMech (val), detect (val)
    local u1, u2, u3 = canHeavy()

    if u1 and u2 and u3 and not (os.clock() < u823 + u1085.s.recover) then
        local s = u3.s
        u1085 = u3

        touchAim(u2)

        local u16 = os.clock()
        u823 = u16
        u824 = u824 + 1
        local u19 = u824
        u825 = (workspace:GetServerTimeNow()) + Combat.HEAVY_COOLDOWN
        u817 = 0
        u820 = u16
        u821 = u16 + s.recover

        LocalPlayer:SetAttribute("AttackUntil", u16 + s.recover)

        local PlayAnimAction = _G.PlayAnimAction

        if PlayAnimAction and s.action ~= "" then
            PlayAnimAction(s.action)
        end

        Combat_2:FireServer("heavy")
        noShoveNear()

        local u53 = _G[u3.fx]

        if u53 then
            u53.windup(u1)
        end

        if u3.lock then
            u1:SetAttribute("Booming", (workspace:GetServerTimeNow()) + s.recover)
            LocalPlayer:SetAttribute("DashLockUntil", u16 + s.recover)
            speedHold(u1, u53 and u53.target(u1, u2))

            return
        end

        local crit = u3.crit

        if crit then
            local SpinTraitFx = _G.SpinTraitFx
            local u101 = u16 - SpinTraits.CRIT_SKIP
            local u108 = (workspace:GetServerTimeNow()) - SpinTraits.CRIT_SKIP

            if SpinTraitFx then
                SpinTraitFx(crit.events[1], u1, u108, nil)
            end

            task.spawn(function()
                -- Line: 1444
                -- upvalues: lunge (upval), u1 (val), u2 (val), crit (val), u101 (val), s (val), u16 (val), u3 (val)
                -- upvalues: u824 (upval), u19 (val), bruteCatch (upval), u821 (upval), LocalPlayer (upval)
                -- upvalues: Combat_2 (upval), SpinTraits (upval), u108 (val)
                lunge(u1, u2, crit.lunge, u101 + s.impact - u16, u3.reach)
                task.wait((math.max(0, u101 + s.impact - (os.clock()))))

                if u824 == u19 and u2.Parent then
                    local v1 = bruteCatch(u1, u2, s.reach, s.width, crit.loose)
                    local busy = if not v1 then s.recover else crit.busy
                    u821 = u101 + busy

                    LocalPlayer:SetAttribute("AttackUntil", u821)

                    Combat_2:FireServer(
                        "jugGrab",
                        {v1}
                    )

                    local v2 = v1 and v1:FindFirstChild("HumanoidRootPart")
                    local Humanoid = v1 and v1:FindFirstChildOfClass("Humanoid")
                    local SpinTraitCatch = _G.SpinTraitCatch

                    if v1
                        and v2
                        and Humanoid
                        and SpinTraitCatch
                        and v1:GetAttribute("Blocking") == nil
                        and not SpinTraits.has(v1, "Evasive") then
                        local Anchored = v2.Anchored

                        if not Anchored then
                            Anchored = true

                            if v1:GetAttribute("Animal") == nil then
                                Anchored = SpinTraits.barred(v1) or Humanoid.Sit
                            end
                        end

                        SpinTraitCatch(u1, v1, crit, u108, Anchored)
                    end
                end
            end)

            return
        end

        if u3 == u978 then
            task.spawn(function()
                -- Line: 1463
                -- upvalues: u3 (val), u824 (upval), u19 (val), u2 (val), lunge (upval), u1 (val), u16 (val), s (val)
                -- upvalues: bruteCatch (upval), u821 (upval), BruteCombatAnim (upval), LocalPlayer (upval)
                -- upvalues: u1097 (upval), PlayAnimAction (val), Combat_2 (upval), u53 (val), Combat (upval)
                -- upvalues: BruteMech (upval)
                local v1 = u3.lunges[1]
                task.wait(v1[1])

                if u824 == u19 and u2.Parent then
                    lunge(u1, u2, v1[3], v1[2] - v1[1], u3.reach)
                    task.wait((math.max(0, u16 + s.impact - (os.clock()))))

                    if u824 == u19 and u2.Parent then
                        v1 = bruteCatch(u1, u2)

                        if v1 then
                            u821 = os.clock() + BruteCombatAnim.SLAM_AT + 0.75
                            LocalPlayer:SetAttribute("AttackUntil", u821)

                            u1097 = u19

                            if PlayAnimAction then
                                PlayAnimAction("BruteSlam")
                            end

                            Combat_2:FireServer(
                                "bruteGrab",
                                {v1}
                            )

                            if u53 then
                                u53.slam(u1, u19)
                            end

                            return
                        end

                        local Attribute = u1:GetAttribute("RigScale")
                        local u81 = if type(Attribute) ~= "number" then
                            1
                        else
                            if not (Attribute > 0) then 1 else Attribute
                        local v2 = u2.CFrame
                            * CFrame.new(0, 0, -(Combat.BRUTE_GRAB_REACH / 2 + 0.5) * u81)
                        local u103 = Vector3.new(Combat.BRUTE_GRAB_WIDTH, 5.5, Combat.BRUTE_GRAB_REACH)
                            * u81
                        local u111 = BruteMech.inFront(LocalPlayer, u2.Position, v2, u103)

                        if not u111 then
                            u821 = os.clock() + 0.8
                            LocalPlayer:SetAttribute("AttackUntil", u821)

                            if PlayAnimAction then
                                PlayAnimAction("BruteGrabMiss")
                            end

                            return
                        end

                        u821 = os.clock() + BruteMech.HEAVY_AT + 0.85
                        LocalPlayer:SetAttribute("AttackUntil", u821)

                        u1097 = u19

                        if PlayAnimAction then
                            PlayAnimAction("BruteM1d")
                        end

                        Combat_2:FireServer(
                            "bruteGrab",
                            {u111}
                        )

                        if u53 then
                            u53.swing(u1, "BruteM1d")
                        end

                        task.delay(
                            BruteMech.HEAVY_AT,
                            function()
                                -- Line: 1504
                                -- upvalues: BruteMech (upval), LocalPlayer (upval), u2 (upval), Combat (upval)
                                -- upvalues: u81 (val), u103 (val), u111 (val), u824 (upval), u19 (upval), u1097 (upval)
                                -- upvalues: u1 (upval)
                                local v1, v2 = BruteMech.inFront(LocalPlayer, u2.Position, u2.CFrame * CFrame.new(0, 0, -(Combat.BRUTE_GRAB_REACH / 2 + 0.5) * u81), u103)
                                local BruteMechFx = _G.BruteMechFx

                                if BruteMechFx
                                    and v1 == u111
                                    and u824 == u19
                                    and u1097 == u19
                                    and (u1:GetAttribute("StunUntil") or 0) <= workspace:GetServerTimeNow() then
                                    BruteMechFx(u1, u111, "heavy", v2, u2.CFrame.LookVector)
                                end
                            end
                        )
                    end
                end
            end)
            return
        end

        local SwordFx = _G.SwordFx

        if SwordFx and s.action == "PunchHeavy" then
            SwordFx.swingSound(u1, s.action, 0)
        end

        local FistFx = _G.FistFx

        if FistFx and s.action == "PunchHeavy" then
            FistFx.swish(u1, s.action, 0)
        end

        task.delay(
            u3.windup,
            function()
                -- Line: 1533
                -- upvalues: u824 (upval), u19 (val), u2 (val), LocalPlayer (upval), s (val), u3 (val)
                if u824 == u19 and u2.Parent then
                    LocalPlayer:SetAttribute("DashLockUntil", os.clock() + s.impact - u3.windup + 0.12)
                end
            end
        )

        task.spawn(function()
            -- Line: 1538
            -- upvalues: u3 (val), u16 (val), u824 (upval), u19 (val), u2 (val), lunge (upval), u1 (val), detect (upval)
            -- upvalues: s (val)
            local u33 = 0
            local u1_2 = 1

            local function until_(a1)
                -- Line: 1541
                -- upvalues: u3 (upval), u1_2 (ref), u16 (upval), u33 (ref), u824 (upval), u19 (upval), u2 (upval)
                -- upvalues: lunge (upval), u1 (upval)
                -- types: a1: number
                local v1, v2, v3

                while true do
                    v1 = u3.lunges[u1_2]
                    v2 = if not v1 then a1 else if not (v1[1] < a1) then a1 else v1[1]
                    v3 = u16 + v2 + u33 - os.clock()

                    if v3 > 0 then
                        task.wait(v3)
                    end

                    if u824 == u19 and u2.Parent then
                        if v1 and v1[1] < a1 then
                            u1_2 = u1_2 + 1
                            lunge(u1, u2, v1[3], math.max(0.03, v1[2] - v1[1]), u3.reach)
                            continue
                        end

                        return true
                    end

                    return false
                end
            end

            for i, j in u3.pre do
                if not until_(j) then
                    return
                end

                if detect(u3.preStep) then
                    u33 = u33 + u3.preStop
                end
            end

            if until_(s.impact) then
                detect(u3.step)
            end
        end)
    end
end

local u1112 = 0

local function tryHeavy()
    -- Line: 1575
    -- upvalues: canHeavy (val), u823 (ref), u1085 (ref), u821 (ref), u818 (ref), u817 (ref), Combat (val), u820 (ref)
    -- upvalues: u822 (ref), u1112 (ref), startHeavy (val)
    local u98, v1, v2, v3
    local dispatch = 0

    while true do
        if dispatch < 17 then
            if dispatch < 8 then
                if dispatch < 4 then
                    if dispatch < 2 then
                        dispatch = if dispatch < 1 then
                            if not canHeavy() then 2 else 1
                        else
                            if not (os.clock() < u823 + u1085.s.recover) then 3 else 2
                    elseif dispatch < 3 then
                        return false
                    else
                        v1 = os.clock()
                        v2 = u821
                        dispatch = if u818 ~= "fist" then 7 else 4
                    end
                elseif dispatch < 6 then
                    dispatch = if dispatch < 5 then
                        if not (u817 >= 2) then 7 else 5
                    else
                        if not (u817 <= 4) then 7 else 6
                elseif dispatch < 7 then
                    v3 = Combat.String[u817]
                    dispatch = 24
                else
                    dispatch = if u818 ~= "sword" then 11 else 8
                end
            elseif dispatch < 12 then
                if dispatch < 10 then
                    dispatch = if dispatch < 9 then
                        if not (u817 >= 2) then 11 else 9
                    else
                        if not (u817 <= 3) then 11 else 10
                elseif dispatch < 11 then
                    v3 = Combat.SwordString[u817]
                    dispatch = 24
                else
                    dispatch = if u818 ~= "speed" then 15 else 12
                end
            elseif dispatch < 14 then
                dispatch = if dispatch < 13 then
                    if not (u817 >= 2) then 15 else 13
                else
                    if not (u817 <= 5) then 15 else 14
            elseif dispatch < 15 then
                v3 = Combat.SpeedString[u817]
                dispatch = 24
            else
                dispatch = if dispatch < 16 then
                    if u818 ~= "fly" then 19 else 16
                else
                    if not (u817 >= 2) then 19 else 17
            end
        elseif dispatch < 25 then
            if dispatch < 21 then
                if not (dispatch < 19) then
                    dispatch = if dispatch < 20 then
                        if u818 ~= "brute" then 23 else 20
                    else
                        if not (u817 >= 2) then 23 else 21
                elseif dispatch < 18 then
                    dispatch = if not (u817 <= 3) then 19 else 18
                else
                    v3 = Combat.FlyString[u817]
                    dispatch = 24
                end
            elseif dispatch < 23 then
                if dispatch < 22 then
                    dispatch = if not (u817 <= 3) then 23 else 22
                else
                    v3 = Combat.BruteString[Combat.BruteClicks[u817].beats[2]]
                    dispatch = 24
                end
            elseif dispatch < 24 then
                v3 = nil
                dispatch = 24
            else
                dispatch = if not (v1 < u821) then 28 else 25
            end
        elseif dispatch < 29 then
            if dispatch < 27 then
                dispatch = if dispatch < 26 then
                    if u820 ~= u822 then 28 else 26
                else
                    if not v3 then 28 else 27
            elseif dispatch < 28 then
                v2 = math.min(u821, u822 + v3.impact + 0.05)
                dispatch = 28
            else
                v3 = v2 - v1
                dispatch = if not (Combat.HEAVY_BUFFER < v3) then 30 else 29
            end
        elseif dispatch < 31 then
            if dispatch < 30 then
                return false
            else
                u1112 = u1112 + 1
                dispatch = if not (v3 <= 0) then 32 else 31
            end
        else
            if dispatch < 32 then
                startHeavy()
            else
                if not (dispatch < 33) then
                    return true
                end

                u98 = u1112
                task.delay(
                    v3,
                    function() -- Line: 1601; upvalues: u1112 (upval), u98 (val), startHeavy (upval)
                        if u1112 == u98 then
                            startHeavy()
                        end
                    end
                )
            end

            dispatch = 33
        end
    end
end

_G.FistHeavy = tryHeavy
local v20 = _G

function v20.BruteGrabbing()
    -- Line: 1612
    -- upvalues: u1085 (ref), u978 (val), u823 (ref), Combat (val), u1097 (ref), u824 (ref), u821 (ref)
    local v1 = os.clock()
    local v2 = false

    if u1085 == u978 then
        v2 = true

        if not (v1 < u823 + Combat.FistHeavy.impact + 0.05) then
            v2 = false

            if u1097 == u824 then
                v2 = v1 < u821 - 0.65
            end
        end
    end

    return v2
end

local u1119 = {}

v18.PromptShown:Connect(function(a1) -- Line: 1621; upvalues: Keybinds (val), u1119 (val)
    if (Keybinds.applyPrompt(a1)) == Keybinds.get("heavy")
        or a1.GamepadKeyCode == Keybinds.pad("heavy") then
        u1119[a1] = true
    end
end)

v18.PromptHidden:Connect(function(a1) -- Line: 1626; upvalues: u1119 (val)
    u1119[a1] = nil
end)

function v18() -- Line: 1629; upvalues: u1119 (val)
    local v1 = nil
    local v2 = nil

    for i in u1119, v1, v2 do
        if i.Parent and i.Enabled then
            return true
        end

        u1119[i] = nil
    end

    return false
end

local u1133 = false

local function onHeavy(a1, a2, a3)
    -- Line: 1640
    -- upvalues: u1119 (val), tryHeavy (val)
    -- types: a1: string, a3: userdata
    if a2 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass
    end

    if a3.UserInputType ~= Enum.UserInputType.Touch then
        local v1
        local v2 = nil
        local v3 = nil

        for i in u1119, v2, v3 do
            if not i.Parent or not i.Enabled then
                u1119[i] = nil
                continue
            else
                v1 = true
            end

            if v1 then
                return Enum.ContextActionResult.Pass
            end

            if tryHeavy() then
                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end

        if false then
            return Enum.ContextActionResult.Pass
        end
    end

    if tryHeavy() then
        return Enum.ContextActionResult.Sink
    end

    return Enum.ContextActionResult.Pass
end

local function syncHeavyBtn() -- Line: 1649; upvalues: LocalPlayer (val), u1133 (ref), MobileButtons (val)
    local Character = LocalPlayer.Character

    if u1133
        and Character
        and Character:GetAttribute("Carrying") == nil
        and Character:GetAttribute("CarryBody") == nil then
        MobileButtons.show("heavy")
        return
    end

    MobileButtons.hide("heavy")
end

local function rebindHeavy()
    -- Line: 1657
    -- upvalues: LocalPlayer (val), heavyKind (val), u1133 (ref), Keybinds (val), onHeavy (val), syncHeavyBtn (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = heavyKind(Character) ~= nil
    end

    if v1 == u1133 then
        return
    end

    u1133 = v1

    if not v1 then
        Keybinds.unbind("FistHeavy")
    else
        Keybinds.bind("FistHeavy", "heavy", onHeavy, nil, Enum.KeyCode.ButtonY)
    end

    syncHeavyBtn()
end

MobileButtons.register(
    "heavy",
    {
        label = "HVY",
        kind = "tap",
        slot = 2,
        priority = 9,
        contexts = {"onFoot", "combat", "brute"},
        onPress = function() -- Line: 1672; upvalues: tryHeavy (val)
            tryHeavy()
        end,
    }
)

MobileButtons.hide("heavy")

local u1149 = nil

local function v21(a1) -- Line: 1677; upvalues: u1149 (ref), rebindHeavy (val); types: a1: userdata
    if u1149 then
        u1149:Disconnect()
    end

    u1149 = (a1:GetAttributeChangedSignal("Held")):Connect(rebindHeavy)
    rebindHeavy()
end

LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 1684
    -- upvalues: u823 (ref), u825 (ref), u824 (ref), u1112 (ref), u1149 (ref), rebindHeavy (val)
    u823 = (-1 / 0)
    u825 = 0
    u824 = u824 + 1
    u1112 = u1112 + 1

    if u1149 then
        u1149:Disconnect()
    end

    u1149 = (a1:GetAttributeChangedSignal("Held")):Connect(rebindHeavy)
    rebindHeavy()
end)

if LocalPlayer.Character then
    local v22 = LocalPlayer.Character

    if u1149 then
        u1149:Disconnect()
    end

    u1149 = ((v22:GetAttributeChangedSignal("Held")):Connect(rebindHeavy))
    rebindHeavy()
end

;(LocalPlayer:GetAttributeChangedSignal("DashAt")):Connect(function() -- Line: 1694; upvalues: cancelHeavy (val)
    cancelHeavy(true)
end)

local u1186 = false
local u1187 = false
local u1188 = nil
local u1189 = 0

local function v23() -- Line: 1709
    local GatherSelected = _G.GatherSelected
    return GatherSelected and GatherSelected()
end

local function blockAllowed(a1, a2) -- Line: 1713; upvalues: LocalPlayer (val); types: a1: userdata, a2: userdata
    local ServerTimeNow = workspace:GetServerTimeNow()

    if a1:GetAttribute("Form") == "Speedster" and _G.SpeedLeaping and _G.SpeedLeaping() then
        return false
    end

    local Sit = a2.Sit

    if not Sit then
        Sit = LocalPlayer:GetAttribute("InMenu")

        if not Sit then
            Sit = a1:GetAttribute("Ragdoll")

            if not Sit then
                Sit = a1:GetAttribute("Carrying")

                if not Sit then
                    Sit = true

                    if a1:GetAttribute("CarryBody") == nil then
                        Sit = true

                        if a1:GetAttribute("Finishing") == nil then
                            Sit = true

                            if a1:GetAttribute("InShip") == nil then
                                Sit = true

                                if a1:GetAttribute("RigFly") ~= true then
                                    Sit = true

                                    if a1:GetAttribute("SitAt") == nil then
                                        Sit = true

                                        if not (ServerTimeNow < (a1:GetAttribute("StunUntil") or 0)) then
                                            Sit = true

                                            if not (ServerTimeNow < (a1:GetAttribute("RiftUntil") or 0)) then
                                                Sit = ServerTimeNow < (a1:GetAttribute("Booming") or 0)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return not Sit
end

local function riftHeld() -- Line: 1725; upvalues: Items (val)
    local GatherSelected = _G.GatherSelected
    local v1 = GatherSelected and GatherSelected()
    local v2 = v1 and Items.def[v1]
    local v3 = false

    if v2 ~= nil then
        v3 = v2.slash == true
    end

    return v3
end

local function blockPose(a1) -- Line: 1730; upvalues: Items (val); types: a1: string?
    if a1 == "fist" then
        return "FistBlock"
    end

    local GatherSelected = _G.GatherSelected
    local v1 = GatherSelected and GatherSelected()
    local v2 = v1 and Items.def[v1]
    local v3 = false

    if v2 ~= nil then
        v3 = v2.slash == true
    end

    if v3 then
        return "RiftBlock"
    end

    return "SwordBlock"
end

function raiseBlock()
    -- Line: 1733
    -- upvalues: LocalPlayer (val), u1186 (ref), u1187 (ref), Combat (val), blockAllowed (val), u821 (ref), u823 (ref)
    -- upvalues: u1085 (ref), u1189 (ref), raiseBlock (val), u1188 (ref), Combat_2 (val), Items (val)
    local v1, v2
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
        v1 = nil
        v2 = nil
    else
        v1 = Character
        v2 = Humanoid
    end

    if not u1186 and u1187 and v1 and v2 then
        local blockKind = Combat.blockKind
        local GatherSelected = _G.GatherSelected
        local v3 = blockKind(GatherSelected and GatherSelected())

        if v3 and blockAllowed(v1, v2) then
            v2 = (math.max(u821, u823 + u1085.s.recover)) - os.clock()

            if v2 > 0 then
                u1189 = u1189 + 1
                local u58 = u1189

                task.delay(
                    v2,
                    function() -- Line: 1746; upvalues: u58 (val), u1189 (upval), raiseBlock (upval)
                        if u58 == u1189 then
                            raiseBlock()
                        end
                    end
                )

                return
            end

            u1186 = true
            u1188 = v3

            LocalPlayer:SetAttribute("Blocking", true)
            Combat_2:FireServer("block", true)

            local PlayAnimAction = _G.PlayAnimAction

            if PlayAnimAction then
                local v4

                if v3 ~= "fist" then
                    local GatherSelected_2 = _G.GatherSelected
                    local v5 = GatherSelected_2 and GatherSelected_2()
                    local v6 = v5 and Items.def[v5]
                    local v7 = false

                    if v6 ~= nil then
                        v7 = v6.slash == true
                    end

                    v4 = if not v7 then "SwordBlock" else "RiftBlock"
                else
                    v4 = "FistBlock"
                end

                PlayAnimAction(v4)
            end
        end
    end
end

local function lowerBlock(a1, a2)
    -- Line: 1763
    -- upvalues: u1189 (ref), u1186 (ref), LocalPlayer (val), Combat_2 (val), u1188 (ref), Items (val)
    -- types: a1: boolean, a2: string?
    u1189 = u1189 + 1

    if not u1186 then
        return
    end

    u1186 = false
    LocalPlayer:SetAttribute("Blocking", nil)

    if a1 then
        Combat_2:FireServer("block", false)
    end

    local PlayAnimAction = _G.PlayAnimAction

    if PlayAnimAction then
        local v1 = a2

        if not v1 then
            if u1188 ~= "fist" then
                local GatherSelected = _G.GatherSelected
                local v2 = GatherSelected and GatherSelected()
                local v3 = v2 and Items.def[v2]
                local v4 = false

                if v3 ~= nil then
                    v4 = v3.slash == true
                end

                v1 = if not v4 then "SwordBlockEnd" else "RiftBlockEnd"
            else
                v1 = "FistBlockEnd"
            end
        end

        PlayAnimAction(v1)
    end

    u1188 = nil
end

function _G.BlockTakesRMB() -- Line: 1779
    return false
end

local function blockKeyOurs() -- Line: 1784; upvalues: LocalPlayer (val), Combat (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v1 = if not Character then
        nil
    else
        if not Humanoid then
            nil
        else
            if not HumanoidRootPart then nil else if not (0 < Humanoid.Health) then nil else Character

    if v1 and not LocalPlayer:GetAttribute("InMenu") then
        local blockKind = Combat.blockKind
        local GatherSelected = _G.GatherSelected

        if blockKind(GatherSelected and GatherSelected()) ~= nil then
            local Attribute = true

            if v1:GetAttribute("InShip") == nil then
                Attribute = true

                if v1:GetAttribute("RigFly") ~= true then
                    Attribute = true

                    if v1:GetAttribute("SitAt") == nil then
                        Attribute = v1:GetAttribute("Carrying") or v1:GetAttribute("CarryBody") ~= nil
                    end
                end
            end

            return not Attribute
        end
    end

    return false
end

local u1211 = {tried = (-1 / 0)}

function u1211.press() -- Line: 1794; upvalues: u1211 (val), Combat (val), LocalPlayer (val)
    local v1 = os.clock()
    local v2 = v1 - u1211.tried < Combat.PERFECT_LOCKOUT + 0.02
    u1211.tried = v1
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    v1 = if not Character then
        nil
    else
        if not Humanoid then
            nil
        else
            if not HumanoidRootPart then nil else if not (0 < Humanoid.Health) then nil else Character
    local FistFx = _G.FistFx

    if not v2 and v1 and FistFx and FistFx.ready then
        FistFx.ready(v1)
    end
end

local function sendPress()
    -- Line: 1806
    -- upvalues: LocalPlayer (val), u821 (ref), u823 (ref), u1085 (ref), Combat_2 (val), MobileButtons (val)
    -- upvalues: u1211 (val)
    local v1, v2
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
        v1 = nil
        v2 = nil
    else
        v1 = Character
        v2 = Humanoid
    end

    if v1
        and v2
        and not v1:GetAttribute("Ragdoll")
        and v1:GetAttribute("Finishing") == nil
        and v1:GetAttribute("Downed") == nil then
        local v3 = v1:GetAttribute("RiftUntil") or 0

        if not (workspace:GetServerTimeNow() < v3) then
            v3 = v1:GetAttribute("Booming") or 0

            if not (workspace:GetServerTimeNow() < v3) then
                v2 = os.clock()

                if not ((v1:GetAttribute("StunUntil") or 0) <= workspace:GetServerTimeNow()) then
                    Combat_2:FireServer("pblock", (workspace:GetServerTimeNow()) - (if not MobileButtons.isTouch() then 0 else 0.04))
                    u1211.press()

                    return
                end

                if not (v2 < u821) and not (v2 < u823 + u1085.s.recover) then
                    Combat_2:FireServer("pblock", (workspace:GetServerTimeNow()) - (if not MobileButtons.isTouch() then 0 else 0.04))
                    u1211.press()
                end
            end
        end
    end
end

Keybinds.bind(
    "NationsBlock",
    "block",
    function(a1, a2, a3)
        -- Line: 1822
        -- upvalues: blockKeyOurs (val), sendPress (val), u1187 (ref), raiseBlock (val), lowerBlock (val)
        if a2 == Enum.UserInputState.Begin then
            if not blockKeyOurs() then
                return Enum.ContextActionResult.Pass
            end

            sendPress()

            u1187 = true
            raiseBlock()

            return Enum.ContextActionResult.Sink
        end

        if a2 ~= Enum.UserInputState.End and a2 ~= Enum.UserInputState.Cancel then
            return Enum.ContextActionResult.Pass
        end

        local v1 = u1187
        u1187 = false

        lowerBlock(true)

        if v1 then
            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end,
    Enum.ContextActionPriority.High.Value,
    Enum.KeyCode.ButtonL2
)

local function v24() -- Line: 1842; upvalues: u1187 (ref), lowerBlock (val)
    if u1187 then
        u1187 = false
        lowerBlock(true)
    end
end

local v25 = game:GetService("UserInputService")

v25.WindowFocusReleased:Connect(v24)
v25.TextBoxFocused:Connect(v24)

MobileButtons.register(
    "block",
    {
        label = "BLK",
        kind = "hold",
        slot = 3,
        priority = 9,
        contexts = v17,
        onPress = function() -- Line: 1860; upvalues: blockKeyOurs (val), sendPress (val), u1187 (ref), raiseBlock (val)
            if not blockKeyOurs() then
                return
            end

            sendPress()

            u1187 = true
            raiseBlock()
        end,
        onRelease = function() -- Line: 1868; upvalues: u1187 (ref), lowerBlock (val)
            if u1187 then
                u1187 = false
                lowerBlock(true)
            end
        end,
    }
)

local function syncTouchBtns()
    -- Line: 1875
    -- upvalues: LocalPlayer (val), Combat (val), MobileButtons (val), syncHeavyBtn (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = Character:GetAttribute("Form") == "Brute"
    end

    local v2 = false

    if Character ~= nil then
        v2 = Character:GetAttribute("Form") == "Speedster"
    end

    local v3 = false

    if Character ~= nil then
        v3 = Character:GetAttribute("Form") == "Flyer"
    end

    local v4 = false

    if Character ~= nil then
        v4 = false
        local blockKind = Combat.blockKind
        local GatherSelected = _G.GatherSelected

        if blockKind(GatherSelected and GatherSelected()) ~= nil then
            v4 = false

            if Character:GetAttribute("Carrying") == nil then
                v4 = Character:GetAttribute("CarryBody") == nil
            end
        end
    end

    local GatherUseLabel = _G.GatherUseLabel
    local v5 = if not GatherUseLabel then "" else GatherUseLabel()

    if not v4 then
        MobileButtons.hide("block")
    else
        MobileButtons.show("block")
    end

    MobileButtons.setState(
        "block",
        {label = if v1 then "GRD" else if v2 then "GRD" else if not v3 then "BLK" else "GRD"}
    )

    MobileButtons.setState(
        "attack",
        {
            label = if not v1 then
                if not v2 then if not v3 then if v5 == "" then "ATK" else v5 else "SLASH" else "STAB"
            else
                "MAUL",
        }
    )

    MobileButtons.setState(
        "heavy",
        {label = if not v1 then if not v2 then "HVY" else "RUSH" else "SLAM"}
    )

    syncHeavyBtn()
end

local u1254 = {}

function v25(a1) -- Line: 1894; upvalues: u1254 (val), syncTouchBtns (val); types: a1: userdata
    for i, j in u1254 do
        j:Disconnect()
    end

    table.clear(u1254)
    table.insert(u1254, ((a1:GetAttributeChangedSignal("Held")):Connect(syncTouchBtns)))
    table.insert(u1254, ((a1:GetAttributeChangedSignal("Form")):Connect(syncTouchBtns)))
    table.insert(u1254, ((a1:GetAttributeChangedSignal("Carrying")):Connect(syncTouchBtns)))
    table.insert(u1254, ((a1:GetAttributeChangedSignal("CarryBody")):Connect(syncTouchBtns)))
    syncTouchBtns()
end

LocalPlayer.CharacterAdded:Connect(v25)

if LocalPlayer.Character then
    v25(LocalPlayer.Character)
end

local u1289 = new(
    "Frame",
    {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromOffset(70, 4),
        BackgroundColor3 = Color3.new(0, 0, 0),
        Parent = v14,
    }
)
local u1302 = new(
    "Frame",
    {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = UIStyle.WHITE,
        Parent = u1289,
    }
)

local function blockFrame()
    -- Line: 1914
    -- upvalues: LocalPlayer (val), u1186 (ref), blockAllowed (val), Combat (val), u1188 (ref), lowerBlock (val)
    -- upvalues: u1289 (val), CurrentCamera (val), serverNow (val), u1302 (val), UIStyle (val)
    local v1, v2, v3
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
        v1 = nil
        v2 = nil
        v3 = nil
    else
        v1 = Character
        v2 = Humanoid
        v3 = HumanoidRootPart
    end

    if u1186 then
        if not v1 or not v2 or not v3 or not blockAllowed(v1, v2) then
            lowerBlock(true)
        else
            local blockKind = Combat.blockKind
            local GatherSelected = _G.GatherSelected

            if (blockKind(GatherSelected and GatherSelected())) ~= u1188 then
                lowerBlock(true)
            end
        end
    end

    if u1186 and v1 and v3 then
        local Position = v3.Position
        local v4 = v3.CFrame.UpVector * 3.4
        v2 = v1:GetAttribute("RigScale")
        local v5, v6 = CurrentCamera:WorldToViewportPoint(Position - v4 * (if type(v2) ~= "number" then 1 else if not (v2 > 0) then 1 else v2))
        u1289.Visible = v6
        u1289.Position = UDim2.fromOffset(v5.X, v5.Y)
        v6 = (Combat.postureNow(v1, serverNow())) / Combat.POSTURE_MAX
        u1302.Size = UDim2.fromScale(math.clamp(v6, 0, 1), 1)
        local WHITE = if not (v6 < 0.3) then UIStyle.WHITE else Color3.fromRGB(255, 150, 70)
        u1302.BackgroundColor3 = WHITE

        return
    end

    u1289.Visible = false
end

local function onGuard(a1, a2, a3, a4)
    -- Line: 1935
    -- upvalues: LocalPlayer (val), u1211 (val), u1188 (ref), Combat (val), Items (val), u1189 (ref), u1186 (ref)
    -- upvalues: u1187 (ref), raiseBlock (val), u817 (ref), u820 (ref), u824 (ref), u823 (ref)
    -- types: a1: string
    local GatherSelected_3, blockKind_2
    local FistFx = _G.FistFx
    local SwordFx = if not FistFx then
        _G.SwordFx
    else
        if not FistFx.owns(a1, a3) then _G.SwordFx else FistFx

    if SwordFx then
        SwordFx.guard(a1, a2, a3, a4 == true)
    end

    local Character = LocalPlayer.Character

    if not Character then
        return
    end

    local PlayAnimAction = _G.PlayAnimAction

    if a3 == Character then
        if a1 == "parry" then
            u1211.tried = (-1 / 0)
            local v1 = u1188

            if not v1 then
                local blockKind = Combat.blockKind
                local GatherSelected = _G.GatherSelected
                v1 = blockKind(GatherSelected and GatherSelected())
            end

            if PlayAnimAction then
                local v2

                if v1 ~= "fist" then
                    local GatherSelected_2 = _G.GatherSelected
                    local v3 = GatherSelected_2 and GatherSelected_2()
                    local v4 = v3 and Items.def[v3]
                    local v5 = false

                    if v4 ~= nil then
                        v5 = v4.slash == true
                    end

                    v2 = if not v5 then "SwordParry" else "RiftParry"
                else
                    v2 = "FistParry"
                end

                PlayAnimAction(v2)
            end

            u1189 = u1189 + 1
            local u88 = u1189

            task.delay(
                0.36,
                function()
                    -- Line: 1956
                    -- upvalues: u88 (val), u1189 (upval), u1186 (upval), PlayAnimAction (val), u1188 (upval)
                    -- upvalues: Items (upval), u1187 (upval), raiseBlock (upval)
                    if u88 ~= u1189 then
                        return
                    end

                    if u1186 and PlayAnimAction then
                        local v1

                        if u1188 ~= "fist" then
                            local GatherSelected = _G.GatherSelected
                            local v2 = GatherSelected and GatherSelected()
                            local v3 = v2 and Items.def[v2]
                            local v4 = false

                            if v3 ~= nil then
                                v4 = v3.slash == true
                            end

                            v1 = if not v4 then "SwordBlock" else "RiftBlock"
                        else
                            v1 = "FistBlock"
                        end

                        PlayAnimAction(v1)

                        return
                    end

                    if u1187 then
                        raiseBlock()
                    end
                end
            )
        elseif a1 == "break" then
            u1187 = false
            u1189 = u1189 + 1

            if u1186 then
                u1186 = false
                LocalPlayer:SetAttribute("Blocking", nil)

                local PlayAnimAction_2 = _G.PlayAnimAction

                if PlayAnimAction_2 then
                    PlayAnimAction_2("GuardBreak")
                end

                u1188 = nil
            end
        end
    end

    if a2 ~= Character then
        if a3 == Character and a1 == "clash" then
            u817 = 0
            u820 = -1
            u824 = u824 + 1
            u823 = (-1 / 0)

            if a1 == "clash" and a4 == true then
                Combat.clash = {
                    other = if a2 ~= Character then a2 else a3,
                    till = (workspace:GetServerTimeNow()) + Combat.CLASH_LOCK,
                }
                return
            end

            if PlayAnimAction and a1 == "clash" then
                blockKind_2 = Combat.blockKind
                GatherSelected_3 = _G.GatherSelected

                if blockKind_2(GatherSelected_3 and GatherSelected_3()) == "sword" then
                    PlayAnimAction("SwordRecoil")
                end
            end
        end

        return
    end

    if a1 ~= "parry" and a1 ~= "clash" then
        if a3 == Character and a1 == "clash" then
            u817 = 0
            u820 = -1
            u824 = u824 + 1
            u823 = (-1 / 0)

            if a1 == "clash" and a4 == true then
                Combat.clash = {
                    other = if a2 ~= Character then a2 else a3,
                    till = (workspace:GetServerTimeNow()) + Combat.CLASH_LOCK,
                }
                return
            end

            if PlayAnimAction and a1 == "clash" then
                blockKind_2 = Combat.blockKind
                GatherSelected_3 = _G.GatherSelected

                if blockKind_2(GatherSelected_3 and GatherSelected_3()) == "sword" then
                    PlayAnimAction("SwordRecoil")
                end
            end
        end

        return
    end

    u817 = 0
    u820 = -1
    u824 = u824 + 1
    u823 = (-1 / 0)

    if a1 == "clash" and a4 == true then
        Combat.clash = {
            other = if a2 ~= Character then a2 else a3,
            till = (workspace:GetServerTimeNow()) + Combat.CLASH_LOCK,
        }
        return
    end

    if PlayAnimAction and a1 == "clash" then
        blockKind_2 = Combat.blockKind
        GatherSelected_3 = _G.GatherSelected

        if blockKind_2(GatherSelected_3 and GatherSelected_3()) == "sword" then
            PlayAnimAction("SwordRecoil")
        end
    end
end

Combat_2.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 1987
    -- upvalues: u1097 (ref), u821 (ref), LocalPlayer (val), u1085 (ref), u823 (ref), speedHold (val), Speedster (val)
    -- upvalues: u824 (ref), showHit (val), onGuard (val), cancelHeavy (val), Combat (val), RunService (val), u819 (ref)
    -- types: a1: string
    local u186, u187, v1, v2

    if a1 == "slamFail" then
        local BruteFx = _G.BruteFx

        if BruteFx then
            BruteFx.cancel(u1097)
        end

        u1097 = -1
        local PlayAnimAction = _G.PlayAnimAction

        if PlayAnimAction then
            PlayAnimAction("BruteGrabMiss")
        end

        u821 = os.clock() + 0.8
        LocalPlayer:SetAttribute("AttackUntil", u821)

        return
    end

    if a1 == "barrage" then
        if a2
            and a2 == LocalPlayer.Character
            and u1085.lock
            and os.clock() < u823 + u1085.lock.till then
            speedHold(a2, a3)
        end

        return
    end

    if a1 == "barrageCut" then
        local lock = u1085.lock

        if a2 == LocalPlayer.Character and lock then
            Speedster.hold = nil
            u824 = u824 + 1
            u823 = (-1 / 0)
            u821 = os.clock() + lock.cutWait

            LocalPlayer:SetAttribute("AttackUntil", u821)
            LocalPlayer:SetAttribute("DashLockUntil", nil)
            LocalPlayer:SetAttribute("AimAssistUntil", 0)

            if a2 then
                a2:SetAttribute("Booming", nil)
            end

            local PlayAnimAction_2 = _G.PlayAnimAction

            if PlayAnimAction_2 then
                PlayAnimAction_2(u1085.cancel)
            end
        end

        return
    end

    if a1 == "hit" then
        showHit(a2, a3, a4, a5)
        return
    end

    if a1 == "guard" then
        onGuard(a2, a3, a4, a5)
        return
    end

    if a1 == "knock" then
        local v3
        cancelHeavy(false)

        Combat.clash = nil
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not Character or not Humanoid or not HumanoidRootPart or not (0 < Humanoid.Health) then
            v1 = nil
            v2 = nil
            v3 = nil
        else
            v1 = Character
            v2 = Humanoid
            v3 = HumanoidRootPart
        end

        local Attribute = v1 and v1:GetAttribute("InShip")

        if type(Attribute) == "number" then
            return
        end

        if type(Attribute) == "string" and string.find(Attribute, "^Mech") ~= nil then
            return
        end

        if v2 and v3 then
            v3.AssemblyLinearVelocity = a2
            LocalPlayer:SetAttribute("KnockAt", (os.clock()))

            return
        end

        return
    end

    if a1 ~= "ragdoll" then
        if a1 == "getup" then
            u819 = 0
            local Character_3 = LocalPlayer.Character
            local Humanoid_3 = Character_3 and Character_3:FindFirstChildOfClass("Humanoid")
            local HumanoidRootPart_3 = Character_3 and Character_3:FindFirstChild("HumanoidRootPart")

            if not Character_3
                or not Humanoid_3
                or not HumanoidRootPart_3
                or not (0 < Humanoid_3.Health) then
                v1 = nil
                v2 = nil
            else
                v1 = Character_3
                v2 = Humanoid_3
            end

            if v1 and v2 then
                v1:SetAttribute("Ragdoll", nil)
                v2:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end

        return
    end

    cancelHeavy(false)

    local Character_2 = LocalPlayer.Character
    local Humanoid_2 = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart_2 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")

    if not Character_2
        or not Humanoid_2
        or not HumanoidRootPart_2
        or not (0 < Humanoid_2.Health) then
        v1 = nil
        u186 = nil
        u187 = nil
    else
        v1 = Character_2
        u186 = Humanoid_2
        u187 = HumanoidRootPart_2
    end

    if v1 and u186 and u187 then
        v1:SetAttribute("Ragdoll", true)
        u186:ChangeState(Enum.HumanoidStateType.Physics)

        u187.AssemblyLinearVelocity = a2
        task.defer(function() -- Line: 2055; upvalues: RunService (upval), u187 (val), a2 (val)
            RunService.Heartbeat:Wait()

            u187.AssemblyLinearVelocity = a2
        end)

        local u208 = os.clock()
        u819 = u208

        task.delay(
            if type(a3) ~= "number" then 6 else a3,
            function() -- Line: 2062; upvalues: u819 (upval), u208 (val), u186 (val)
                if u819 == u208 and u186.Parent and 0 < u186.Health then
                    u186:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end
        )
    end
end)

RunService:BindToRenderStep(
    "NationsCombat",
    Enum.RenderPriority.Camera.Value + 2,
    function()
        -- Line: 2082
        -- upvalues: blockFrame (val), u813 (ref), LocalPlayer (val), u812 (ref), Combat (val), CurrentCamera (val)
        -- upvalues: u723 (val), comboLevel (val), u542 (val)
        local hum, model, v1, v2
        blockFrame()

        local v3 = os.clock() - u813
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not (u812 > 0) or not (v3 <= Combat.COMBO_WINDOW) or not HumanoidRootPart then
            u723.Visible = false

            if Combat.COMBO_WINDOW < v3 then
                u812 = 0
            end
        else
            local v4
            v4, v1 = CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position + HumanoidRootPart.CFrame.UpVector * 1.5)
            u723.Visible = v1
            u723.Position = UDim2.fromOffset(v4.X + 55, v4.Y - 30)

            comboLevel(1 - v3 / Combat.COMBO_WINDOW)
        end

        local v5 = os.clock()
        v1 = nil
        local v6 = nil

        for i, j in u542, v1, v6 do
            if j.gui.Enabled then
                model = j.model
                    and (if not j.hum then
                        j.model:GetAttribute("HP")
                    else
                        if j.model:GetAttribute("Hostile") then
                            j.model:GetAttribute("HP")
                        else
                            j.model:GetAttribute("Robot") and j.model:GetAttribute("HP"))

                if j.until_ < v5 then
                    j.gui.Enabled = false
                    j.model = nil
                    j.hum = nil
                elseif j.hum then
                    if not j.model then
                        j.gui.Enabled = false
                        j.model = nil
                        j.hum = nil
                    elseif j.model.Parent then
                        hum = j.hum
                        v2 = if not hum or model then
                            math.clamp(model / math.max(j.model:GetAttribute("MaxHP") or 1, 1), 0, 1)
                        else
                            math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        j.fill.Size = UDim2.fromScale(v2, 1)
                    else
                        j.gui.Enabled = false
                        j.model = nil
                        j.hum = nil
                    end
                elseif not model or not j.model then
                    j.gui.Enabled = false
                    j.model = nil
                    j.hum = nil
                elseif j.model.Parent then
                    hum = j.hum
                    v2 = if not hum or model then
                        math.clamp(model / math.max(j.model:GetAttribute("MaxHP") or 1, 1), 0, 1)
                    else
                        math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                    j.fill.Size = UDim2.fromScale(v2, 1)
                else
                    j.gui.Enabled = false
                    j.model = nil
                    j.hum = nil
                end
            end
        end
    end
)

LocalPlayer.CharacterAdded:Connect(function()
    -- Line: 2120
    -- upvalues: u1186 (ref), u1187 (ref), u1188 (ref), u1189 (ref), LocalPlayer (val), u817 (ref), u812 (ref)
    -- upvalues: u821 (ref), u819 (ref), u813 (ref)
    u1186 = false
    u1187 = false
    u1188 = nil
    u1189 = u1189 + 1

    LocalPlayer:SetAttribute("Blocking", nil)

    u817 = 0
    u812 = 0
    u821 = 0
    u819 = 0
    u813 = (-1 / 0)
end)

if RunService:IsStudio() then
    local v26 = Instance.new("BindableFunction")
    v26.Name = "Test"

    function v26.OnInvoke(a1)
        -- Line: 2132
        -- upvalues: tryPunch (val), u1187 (ref), raiseBlock (val), sendPress (val), lowerBlock (val), tryHeavy (val)
        -- upvalues: u812 (ref), u817 (ref)
        -- types: a1: string
        if a1 == "punch" then
            tryPunch()
        elseif a1 == "block" then
            u1187 = true
            raiseBlock()
        elseif a1 == "press" then
            sendPress()

            u1187 = true
            raiseBlock()
        elseif a1 == "unblock" then
            u1187 = false
            lowerBlock(true)
        elseif a1 == "heavy" then
            tryHeavy()
        end

        return u812, u817
    end

    v26.Parent = v14
end