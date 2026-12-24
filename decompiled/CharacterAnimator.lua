-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.CharacterAnimator
-- Decompile time: 212.80 ms

local v1, v2, v3, v4, v5, v6
local Players = game:GetService("Players")
local v7 = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local v8 = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local AnimActions = require((v8:WaitForChild("Shared")):WaitForChild("AnimActions"))
local Combat = require((v8:WaitForChild("Shared")):WaitForChild("Combat"))
local Sfx = require((v8:WaitForChild("Shared")):WaitForChild("Sfx"))
local SprintAnim = require((v8:WaitForChild("Shared")):WaitForChild("SprintAnim"))
local IdleAnim = require((v8:WaitForChild("Shared")):WaitForChild("IdleAnim"))
local WalkAnim = require((v8:WaitForChild("Shared")):WaitForChild("WalkAnim"))
local AirAnim = require((v8:WaitForChild("Shared")):WaitForChild("AirAnim"))
local BruteAnim = require((v8:WaitForChild("Shared")):WaitForChild("BruteAnim"))
local BruteCombatAnim = require((v8:WaitForChild("Shared")):WaitForChild("BruteCombatAnim"))
local SpeedsterPose = require((v8:WaitForChild("Shared")):WaitForChild("SpeedsterPose"))
local BruteSpace = require((v8:WaitForChild("Shared")):WaitForChild("BruteSpace"))

require((v8:WaitForChild("Shared")):WaitForChild("BruteSpaceAnim"))

local BruteCarryAnim = require((v8:WaitForChild("Shared")):WaitForChild("BruteCarryAnim"))
local Downed = require((v8:WaitForChild("Shared")):WaitForChild("Downed"))

require((v8:WaitForChild("Shared")):WaitForChild("DownedAnim"))

local RigAnim = require((v8:WaitForChild("Shared")):WaitForChild("RigAnim"))
local u188 = setmetatable(
    {},
    {__mode = "k"}
)
local SwimAnim = require((v8:WaitForChild("Shared")):WaitForChild("SwimAnim"))
local Body = require((v8:WaitForChild("Shared")):WaitForChild("Body"))
local Mechs = require((v8:WaitForChild("Shared")):WaitForChild("Mechs"))
local Planet = require((v8:WaitForChild("Shared")):WaitForChild("Planet"))
local Dash = require((v8:WaitForChild("Shared")):WaitForChild("Dash"))
local DashAnim = require((v8:WaitForChild("Shared")):WaitForChild("DashAnim"))
local IK = require((v8:WaitForChild("Shared")):WaitForChild("IK"))
local WeaponLoco = require((v8:WaitForChild("Shared")):WaitForChild("WeaponLoco"))
local TraitLookList = require((v8:WaitForChild("Shared")):WaitForChild("TraitLookList"))
local TraitIdles = require((v8:WaitForChild("Shared")):WaitForChild("TraitIdles"))
local u289 = {HuntingBow = true}
local u294 = CFrame.Angles(0.3, 0, 0.06)
local AnimAction = (v8:WaitForChild("Remotes")):WaitForChild("AnimAction")
local LocalPlayer = Players.LocalPlayer
local u781 = setmetatable(
    {},
    {__mode = "k"}
)
local CurrentCamera = workspace.CurrentCamera
local GameOptions = require(((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("GameOptions"))
local u325 = 80
local u326 = 200
local u327 = 400
local u328 = {30, 90, 200}
local u783 = {}
_G.AnimRigs = u783

local function joint(a1) -- Line: 250; types: a1: userdata
    local identity = CFrame.identity

    if a1:IsA("Motor6D") then
        identity = a1.C0
    elseif a1:IsA("AnimationConstraint") and a1.Attachment0 then
        identity = a1.Attachment0.CFrame
    end

    local Rotation = identity.Rotation

    return {motor = a1, c0r = Rotation, c0ri = Rotation:Inverse()}
end

local function v9(a1, a2) -- Line: 262; types: a1: table, a2: userdata
    a1.motor.Transform = a1.c0ri * a2 * a1.c0r
end

local function sc(a1, a2) -- Line: 268; types: a1: userdata, a2: number
    if a2 == 1 then
        return a1
    end

    return a1.Rotation + a1.Position * a2
end

local function scOpt(a1, a2) -- Line: 271; types: a1: userdata?, a2: number
    if a1 and a2 ~= 1 then
        return a1.Rotation + a1.Position * a2
    end

    return a1
end

local function park(a1) -- Line: 275; types: a1: table
    local identity = CFrame.identity
    local motor = a1.rootJ.motor
    local motor_2 = a1.neck.motor
    local motor_3 = a1.rs.motor
    motor.Transform = identity
    motor_2.Transform = identity
    motor_3.Transform = identity
    local motor_4 = a1.ls.motor
    local motor_5 = a1.rh.motor
    local motor_6 = a1.lh.motor
    motor_4.Transform = identity
    motor_5.Transform = identity
    motor_6.Transform = identity

    if a1.bj then
        for i, j in a1.bj do
            j.motor.Transform = identity
        end
    end

    for k, n in a1.trails do
        n.Enabled = false
    end

    a1.dashOn = false
    a1.parked = true
end

local function unregister(a1) -- Line: 291; upvalues: u783 (val), WeaponLoco (val), Body (val); types: a1: userdata
    local v1 = u783[a1]

    if not v1 then
        return
    end

    for i, j in v1.conns do
        j:Disconnect()
    end

    for k, n in v1.fx do
        n:Destroy()
    end

    WeaponLoco.unregister(a1)

    if 0 < v1.burnK then
        Body.reentry(v1.root, 0)
        Body.burnSound(v1.root, 0)
    end

    if v1.sp then
        v1.sp.mod.drop(v1.sp)
    end

    u783[a1] = nil
end

local function makeFx(a1, a2) -- Line: 314; upvalues: Combat (val); types: a1: userdata, a2: table
    local Attachment_2, Parent, Sound_2, Trail, v1
    local Attachment = Instance.new("Attachment")

    table.insert(a2, Attachment)

    Attachment.Name = "FxFeet"
    Attachment.Position = Vector3.new(0, -2.9000000953674316, 0)
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Texture = "rbxassetid://11037785676"
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(196, 184, 162))
    ParticleEmitter.LightInfluence = 1
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(0.3, 1.3),
        (NumberSequenceKeypoint.new(1, 1.8)),
    })
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.45),
        NumberSequenceKeypoint.new(0.4, 0.62),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    ParticleEmitter.Lifetime = NumberRange.new(0.35, 0.55)
    ParticleEmitter.Speed = NumberRange.new(2, 6)
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70)
    ParticleEmitter.Acceleration = Vector3.new(0, 2, 0)
    ParticleEmitter.Drag = 5
    ParticleEmitter.Rotation = NumberRange.new(0, 360)
    ParticleEmitter.RotSpeed = NumberRange.new(-60, 60)
    ParticleEmitter.Rate = 0
    ParticleEmitter.Enabled = false
    ParticleEmitter.Parent = Attachment
    Attachment.Parent = a1
    local v2 = {}
    local v3 = {"Right Arm", "Left Arm"}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for i, j in v3, v4, v5 do
        Parent = v6.Parent and v6.Parent:FindFirstChild(j)

        if Parent then
            v1 = Instance.new("Attachment")
            Attachment_2 = Instance.new("Attachment")
            v1.Name = "FxHand0"
            Attachment_2.Name = "FxHand1"
            v1.Position = Vector3.new(0, -0.7200000286102295, 0)
            Attachment_2.Position = Vector3.new(0, -0.8799999952316284, 0)
            Trail = Instance.new("Trail")
            Trail.Attachment0 = v1
            Trail.Attachment1 = Attachment_2
            Trail.Texture = "rbxassetid://13842555919"
            Trail.TextureMode = Enum.TextureMode.Stretch
            Trail.Color = ColorSequence.new(Color3.fromRGB(240, 244, 250))
            Trail.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.45),
                NumberSequenceKeypoint.new(0.5, 0.78),
                (NumberSequenceKeypoint.new(1, 1)),
            })
            Trail.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))})
            Trail.Lifetime = 0.18
            Trail.MinLength = 0.1
            Trail.LightEmission = 0.2
            Trail.LightInfluence = 0.4
            Trail.FaceCamera = true
            Trail.Enabled = false
            v1.Parent = Parent
            Attachment_2.Parent = Parent
            Trail.Name = "FxTrail"
            Trail.Parent = Parent

            table.insert(v2, Trail)
            table.insert(v7, v1)
            table.insert(v7, Attachment_2)
            table.insert(v7, Trail)
        end
    end

    local Sound = Instance.new("Sound")
    Sound.Name = "FxWhoosh"
    Sound.SoundId = "rbxassetid://" .. Combat.Sfx.swing[1]
    Sound.Volume = 0.45
    Sound.RollOffMaxDistance = 90
    Sound.Parent = v6

    table.insert(v7, Sound)

    v4 = {}

    for k = 1, 2 do
        Sound_2 = Instance.new("Sound")
        Sound_2.Name = "FxSwing"
        Sound_2.Volume = 0.35
        Sound_2.RollOffMinDistance = 6
        Sound_2.RollOffMaxDistance = 80
        Sound_2.Parent = v6
        v4[k] = Sound_2

        table.insert(v7, Sound_2)
    end

    return ParticleEmitter, v2, Sound, v4
end

local u341 = {{"111562355410998", 2}}
local u345 = {{"119478327739585", 1}}
local u349 = {
    [Enum.Material.Slate] = true,
    [Enum.Material.Rock] = true,
    [Enum.Material.Cobblestone] = true,
    [Enum.Material.Brick] = true,
    [Enum.Material.Concrete] = true,
    [Enum.Material.Granite] = true,
    [Enum.Material.Basalt] = true,
    [Enum.Material.Pavement] = true,
    [Enum.Material.Marble] = true,
    [Enum.Material.Limestone] = true,
    [Enum.Material.Sandstone] = true,
    [Enum.Material.Metal] = true,
    [Enum.Material.DiamondPlate] = true,
    [Enum.Material.WoodPlanks] = true,
    [Enum.Material.Wood] = true,
}

local function footstep(a1, a2)
    -- Line: 421
    -- upvalues: u349 (val), u345 (val), u341 (val), Sfx (val)
    -- types: a1: table, a2: number
    local v1 = workspace:Raycast(a1.root.Position, a1.root.CFrame.UpVector * -(a1.scale * 3 + 2), a1.ray)

    if not v1 then
        return
    end

    local v2 = if not u349[v1.Material] then u341 else u345
    v1 = a1.steps[a1.stepI]
    a1.stepI = 3 - a1.stepI
    local v3 = Sfx.pick(v2)
    v1.SoundId = "rbxassetid://" .. v3[1]

    Sfx.varyOn(v1, v3[1], 1, a2 * v3[2])
    v1:Play()
end

local u381 = {}
local u382 = {}
local u386 = setmetatable(
    {},
    {__mode = "k"}
)

local function u387() -- Line: 441
end

local function retryLater(a1, a2)
    -- Line: 442
    -- upvalues: u386 (val), u382 (val), u387 (ref)
    -- types: a1: userdata, a2: string
    if not u386[a1] then
        u386[a1] = true
        warn("CharacterAnimator: " .. a1.Name .. " not animated yet (" .. a2 .. "); retrying as it loads")
    end

    if not u382[a1] and a1.Parent then
        u382[a1] = (a1.DescendantAdded:Connect(function() -- Line: 450; upvalues: u382 (upval), a1 (val), u387 (upval)
            local v1 = u382[a1]

            if v1 then
                v1:Disconnect()

                u382[a1] = nil
            end

            task.defer(u387, a1)
        end))
    end
end

local Stun = AnimActions.Stun

local function stunHit(a1, a2) -- Line: 468; upvalues: Stun (val), u783 (val); types: a1: table, a2: number
    local ServerTimeNow = workspace:GetServerTimeNow()
    local v1 = false

    if a1.stunUntil + 0.05 < a2 then
        v1 = ServerTimeNow + 0.1 < a2
    end

    a1.stunUntil = a2

    if v1
        and not a1.ragdoll
        and not a1.noStun
        and not (a1.hum.Health <= 0)
        and not (os.clock() - a1.upAt < 1)
        and a1.model:GetAttribute("Transforming") == nil then
        local Magnitude
        local stunFrom = a1.stunFrom

        if not (0.02 < a1.stunW) or not ((-1 / 0) < a1.stunAt) then
            stunFrom[1] = 0
            stunFrom[2] = 0
            stunFrom[3] = 0
            stunFrom[4] = 0
            stunFrom[5] = 0
            stunFrom[6] = 0
            stunFrom[7] = 0
            stunFrom[8] = 0
            stunFrom[9] = 0
            stunFrom[10] = 0
            stunFrom[11] = 0
        else
            Stun.params(ServerTimeNow - a1.stunAt, a1.stunVar, a1.stunFB, a1.stunLR, stunFrom, a1.stunV, ServerTimeNow + a1.seed)
            table.move(a1.stunV, 1, 11, 1, stunFrom)
        end

        a1.stunVar = 3 - a1.stunVar
        a1.stunAt = ServerTimeNow
        local Position = a1.root.Position
        local Position_2 = nil
        local v2 = a1.scale * 12 + 4
        local v3 = u783
        local v4 = nil

        for i, j in v3, v4 do
            if j ~= a1
                and 0 < j.hum.Health
                and ServerTimeNow < (i:GetAttribute("CombatUntil") or 0) then
                Magnitude = (j.root.Position - Position).Magnitude

                if Magnitude < v2 then
                    Position_2 = j.root.Position
                    v2 = Magnitude
                end
            end
        end

        a1.stunFB = 1
        a1.stunLR = 0

        if Position_2 then
            v2 = a1.root.CFrame:VectorToObjectSpace(Position_2 - Position)
            local v5 = Vector2.new(v2.X, v2.Z)

            if 0.3 < v5.Magnitude then
                local Unit = v5.Unit
                v3 = -Unit.Y
                v4 = -Unit.X
                a1.stunFB = v3
                a1.stunLR = v4
            end
        end
    end
end

local function registerNow(a1)
    -- Line: 510
    -- upvalues: retryLater (val), u783 (val), makeFx (val), Players (val), LocalPlayer (val), joint (val)
    -- upvalues: IdleAnim (val), SwimAnim (val), BruteAnim (val), BruteSpace (val), AnimActions (val), stunHit (val)
    -- upvalues: TraitLookList (val), TraitIdles (val), Dash (val), SpeedsterPose (val), unregister (val)
    -- types: a1: userdata
    local Humanoid = a1:WaitForChild("Humanoid", 10)
    local HumanoidRootPart = a1:WaitForChild("HumanoidRootPart", 10)
    local Torso = a1:WaitForChild("Torso", 10)

    if Humanoid and HumanoidRootPart and Torso then
        local function m(a1, a2) -- Line: 519; types: a1: userdata, a2: string
            local v1 = a1:WaitForChild(a2, 10)

            if not v1 then
                return nil
            end

            if not v1:IsA("Motor6D") and not v1:IsA("AnimationConstraint") then
                return nil
            end

            return v1
        end

        local RootJoint = HumanoidRootPart:WaitForChild("RootJoint", 10)
        local v1 = if not RootJoint then
            nil
        else
            if RootJoint:IsA("Motor6D") then
                RootJoint
            else
                if not RootJoint:IsA("AnimationConstraint") then nil else RootJoint
        local Neck = Torso:WaitForChild("Neck", 10)
        local v2 = if not Neck then
            nil
        else
            if Neck:IsA("Motor6D") then
                Neck
            else
                if not Neck:IsA("AnimationConstraint") then nil else Neck
        local v3 = Torso:WaitForChild("Right Shoulder", 10)
        local v4 = if not v3 then
            nil
        else
            if v3:IsA("Motor6D") then v3 else if not v3:IsA("AnimationConstraint") then nil else v3
        v3 = Torso:WaitForChild("Left Shoulder", 10)
        local v5 = if not v3 then
            nil
        else
            if v3:IsA("Motor6D") then v3 else if not v3:IsA("AnimationConstraint") then nil else v3
        v3 = Torso:WaitForChild("Right Hip", 10)
        local v6 = if not v3 then
            nil
        else
            if v3:IsA("Motor6D") then v3 else if not v3:IsA("AnimationConstraint") then nil else v3
        v3 = Torso:WaitForChild("Left Hip", 10)
        local v7 = if not v3 then
            nil
        else
            if v3:IsA("Motor6D") then v3 else if not v3:IsA("AnimationConstraint") then nil else v3

        if v1 and v2 and v4 and v5 and v6 and v7 then
            local Sound, v8, v9, v10
            local v11 = Humanoid:FindFirstChildOfClass("Animator")

            if v11 then
                v11:Destroy()
            end

            if u783[a1] then
                return
            end

            v11 = {}
            v3, v8, v9, v10 = makeFx(HumanoidRootPart, v11)

            local function mute(a1) -- Line: 542; types: a1: userdata
                if a1:IsA("Sound") and a1.Name == "Running" then
                    a1.Volume = 0
                end
            end

            for i, j in HumanoidRootPart:GetChildren() do
                if j:IsA("Sound") and j.Name == "Running" then
                    j.Volume = 0
                end
            end

            local v12 = {}

            for k = 1, 2 do
                Sound = Instance.new("Sound")
                Sound.Name = "FxStep"
                Sound.RollOffMinDistance = 5
                Sound.RollOffMaxDistance = 60
                Sound.PlaybackRegionsEnabled = true
                Sound.PlaybackRegion = NumberRange.new(0, 0.16)
                Sound.Parent = HumanoidRootPart
                v12[k] = Sound

                table.insert(v11, Sound)
            end

            local v13 = RaycastParams.new()
            v13.FilterType = Enum.RaycastFilterType.Exclude
            v13.FilterDescendantsInstances = {a1}
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(a1)
            local v14 = false

            if PlayerFromCharacter ~= nil then
                v14 = PlayerFromCharacter ~= LocalPlayer
            end

            local v15 = nil

            if v14 then
                local v16 = RaycastParams.new()
                v16.FilterType = Enum.RaycastFilterType.Exclude
                v16.FilterDescendantsInstances = {a1}
                v16.RespectCanCollide = true
                v15 = v16
            end

            local u324 = {model = a1, hum = Humanoid, root = HumanoidRootPart}
            u324.rootJ = joint(v1)
            u324.neck = joint(v2)
            u324.rs = joint(v4)
            u324.ls = joint(v5)
            u324.rh = joint(v6)
            u324.lh = joint(v7)
            u324.phase = 0
            u324.walk = 0
            u324.air = 0
            u324.climb = 0
            u324.rise = 0
            u324.fwd = 1
            u324.side = 0
            u324.turn = 0
            u324.prevLook = nil
            u324.lag = 0
            u324.step = 0
            u324.idleStyle = math.clamp(math.floor(tonumber((a1:GetAttribute("IdleStyle"))) or math.random(IdleAnim.COUNT)), 1, IdleAnim.COUNT)
            u324.prevPos = nil
            u324.yaw = 0
            u324.prevSpeed = 0
            u324.accel = 0
            u324.land = 0
            u324.dash = 0
            u324.lastS = 0
            u324.dust = v3
            u324.trails = v8
            u324.whoosh = v9
            u324.swings = v10
            u324.swingI = 1
            u324.steps = v12
            u324.stepI = 1
            u324.lastU = 0
            u324.stepT = 0
            u324.stepN = -1
            u324.dashOn = false
            u324.fallV = 0
            u324.wasAir = false
            u324.airT0 = 0
            u324.seed = math.random() * 100
            u324.acc = math.random() * 0.125
            u324.parked = false
            u324.last = {
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
                CFrame.identity,
            }
            u324.guardUntil = 0
            u324.guard = 0
            u324.carry = 0
            u324.bow = 0
            u324.sit = 0
            u324.sitKind = "bench"
            u324.pilot = false
            u324.float = 0
            u324.dive = 0
            u324.dart = 0
            u324.divePhase = math.random()
            u324.zeroG = false
            u324.zeroAt = 0
            u324.burnK = 0
            u324.swim = SwimAnim.new(math.random())
            u324.lookY = 0
            u324.lookP = 0
            u324.lookYT = 0
            u324.lookPT = 0
            u324.lookMY = 0
            u324.lookMP = 0
            u324.conns = {}
            u324.fx = v11
            u324.ray = v13
            u324.scale = 1
            u324.small = 1
            u324.guardP = {}
            u324.ragdoll = false
            u324.carrying = false
            u324.sitAttr = nil
            u324.sitAt = nil
            u324.held = nil
            u324.dashFx = nil
            u324.dashTier = nil
            u324.dashF = nil
            u324.dashS = nil
            u324.remote = v14
            u324.gRay = v15
            u324.vel = HumanoidRootPart.AssemblyLinearVelocity
            u324.wasSwim = false
            u324.stunUntil = 0
            u324.stunAt = (-1 / 0)
            u324.stunVar = 1
            u324.stunFB = 1
            u324.stunLR = 0
            u324.stunW = 0
            u324.stunFrom = table.create(11, 0)
            u324.stunV = table.create(11, 0)
            u324.upAt = (-1 / 0)
            u324.noStun = false
            u324.tl = nil
            u324.ts = nil
            u324.camD = 0
            u324.downed = false
            u324.brute = false
            u324.sp = nil
            u324.bj = nil
            u324.bjT = 0
            u324.bPhase = 0
            u324.bLandT = (-1 / 0)
            u324.bx = table.create(#BruteAnim.KEYS, CFrame.identity)
            u324.bs = BruteSpace.new()
            u324.loaded = false
            u324.load = 1
            u324.hold = 0

            local function attr(a1_2)
                -- Line: 689
                -- upvalues: a1 (val), u324 (val), AnimActions (upval), stunHit (upval), TraitLookList (upval)
                -- upvalues: TraitIdles (upval), Dash (upval), SpeedsterPose (upval), IdleAnim (upval)
                -- types: a1_2: string
                local v1, v2, v3
                local Attribute = a1:GetAttribute(a1_2)

                if a1_2 == "InShip" or a1_2 == "Exo" or a1_2 == "RigFly" then
                    v1 = true

                    if a1:GetAttribute("InShip") == nil then
                        v1 = true

                        if a1:GetAttribute("Exo") == nil then
                            v1 = a1:GetAttribute("RigFly") == true
                        end
                    end

                    u324.noStun = v1
                end

                if a1_2 == "RigScale" then
                    local Attachment0, Attachment1, guardP, v4, v5, v6
                    u324.scale = if type(Attribute) ~= "number" then 1 else Attribute
                    u324.small = math.clamp(1 / math.max(u324.scale, 0.1), 1, 1.6) ^ 0.35
                    local scale_2 = u324.scale
                    v2 = nil
                    v3 = nil

                    for i, j in AnimActions.Guard, v2, v3 do
                        if typeof(j) == "CFrame" then
                            guardP = u324.guardP
                            v6 = if scale_2 ~= 1 then
                                j.Rotation + j.Position * scale_2
                            else
                                j
                            guardP[i] = v6
                        end
                    end

                    local Parent = u324.dust.Parent

                    if Parent and Parent:IsA("Attachment") then
                        Parent.Position = Vector3.new(0, scale_2 * -2.9, 0)
                    end

                    for k, n in u324.trails do
                        Attachment0 = n.Attachment0
                        Attachment1 = n.Attachment1

                        if Attachment0 and Attachment1 then
                            v4 = Vector3.new(0, scale_2 * -0.55, 0)
                            v5 = Vector3.new(0, -scale_2, 0)
                            Attachment0.Position = v4
                            Attachment1.Position = v5
                        end
                    end

                    return
                end

                if a1_2 == "Ragdoll" then
                    local ragdoll = u324.ragdoll
                    v2 = false

                    if Attribute ~= nil then
                        v2 = Attribute ~= false
                    end

                    u324.ragdoll = v2

                    if ragdoll and not u324.ragdoll then
                        u324.upAt = os.clock()
                        return
                    end

                    return
                end

                if a1_2 == "StunUntil" then
                    stunHit(u324, if type(Attribute) ~= "number" then 0 else Attribute)
                    return
                end

                if a1_2 ~= "Carrying" and a1_2 ~= "Exo" then
                    if a1_2 == "Sitting" then
                        u324.sitAttr = if type(Attribute) ~= "string" then
                            if not Attribute then nil else "bench"
                        else
                            Attribute
                        return
                    end

                    if a1_2 == "SitAt" then
                        u324.sitAt = if typeof(Attribute) ~= "CFrame" then nil else Attribute
                        return
                    end

                    if a1_2 == "Held" then
                        u324.held = Attribute
                        return
                    end

                    if a1_2 == "Downed" then
                        u324.downed = Attribute ~= nil
                        return
                    end

                    if a1_2 == "SpinTraits" then
                        u324.tl = TraitLookList.of(Attribute)
                        u324.ts = if not u324.tl or not u324.tl.clip then
                            nil
                        else
                            u324.ts or {model = a1, seed = u324.seed}
                        v2 = table.clone(u324.last)
                        v3 = os.clock()
                        u324.mixFrom = v2
                        u324.mixAt = v3

                        return
                    end

                    if a1_2 == "StageIdle" then
                        u324.stage = Attribute ~= nil
                        u324.si = if type(Attribute) ~= "string" then
                            nil
                        else
                            if Attribute == "" then nil else TraitIdles.of(Attribute)
                        v2 = table.clone(u324.last)
                        v3 = os.clock()
                        u324.mixFrom = v2
                        u324.mixAt = v3

                        return
                    end

                    if a1_2 == "ShipSeat" then
                        u324.pilot = Attribute == "pilot"
                        return
                    end

                    if a1_2 == "DashFx" then
                        u324.dashFx = if type(Attribute) ~= "number" then nil else Attribute
                        u324.dashF = nil
                        u324.dashS = nil

                        return
                    end

                    if a1_2 == "DashFxTier" then
                        u324.dashTier = Dash.tier(Attribute)
                        return
                    end

                    if a1_2 ~= "CarryBody" and a1_2 ~= "CarryK" then
                        if a1_2 ~= "Form" then
                            if a1_2 == "IdleStyle" then
                                local v7 = tonumber(Attribute)

                                if v7 then
                                    u324.idleStyle = math.clamp(math.floor(v7), 1, IdleAnim.COUNT)
                                end
                            end

                            return
                        end

                        u324.brute = Attribute == "Brute"
                        u324.bj = nil

                        if u324.sp then
                            u324.sp.mod.drop(u324.sp)
                        end

                        u324.sp = if Attribute ~= "Speedster" then
                            if Attribute ~= "Flyer" then nil else SpeedsterPose.flyer.new(a1)
                        else
                            SpeedsterPose.new(a1)

                        if u324.sp and u324.action and u324.action.def.human then
                            u324.action = nil
                            return
                        end

                        return
                    end

                    local Attribute_2 = a1:GetAttribute("CarryK")
                    u324.loaded = a1:GetAttribute("CarryBody") ~= nil
                    u324.load = if type(Attribute_2) ~= "number" then u324.load else Attribute_2

                    return
                end

                v1 = false

                if a1:GetAttribute("Carrying") ~= nil then
                    v1 = a1:GetAttribute("Exo") == nil
                end

                u324.carrying = v1
            end

            for n, m2 in {
                "RigScale",
                "Ragdoll",
                "Carrying",
                "Sitting",
                "SitAt",
                "Held",
                "ShipSeat",
                "InShip",
                "StunUntil",
                "Downed",
                "Form",
                "CarryBody",
                "SpinTraits",
                "StageIdle",
            } do
                attr(m2)
            end

            table.insert(u324.conns, (a1.AttributeChanged:Connect(attr)))
            table.insert(u324.conns, (HumanoidRootPart.ChildAdded:Connect(mute)))

            table.insert(
                u324.conns,
                (Humanoid.ChildAdded:Connect(function(a1) -- Line: 777
                    if a1:IsA("Animator") then
                        task.defer(a1.Destroy, a1)
                    end
                end))
            )

            table.insert(
                u324.conns,
                (a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 785; upvalues: unregister (upval), a1 (val)
                    if a2 == nil then
                        unregister(a1)
                    end
                end))
            )

            u783[a1] = u324

            return
        end

        retryLater(a1, "missing joints, RigType " .. Humanoid.RigType.Name)

        return
    end

    retryLater(a1, "no Humanoid / HumanoidRootPart / Torso")
end

local function register(a1) -- Line: 795; upvalues: u783 (val), u381 (val), registerNow (val); types: a1: userdata
    if not u783[a1] and not u381[a1] then
        u381[a1] = true
        local success, err = pcall(registerNow, a1)
        u381[a1] = nil

        if not success then
            warn("CharacterAnimator register:", err)
        end
    end
end

u387 = register

local function smooth(a1, a2, a3, a4) -- Line: 808; types: a1: number, a2: number, a3: number, a4: number
    return a1 + (a2 - a1) * (1 - math.exp(-a4 * a3))
end

local function walkAt(a1, a2, a3, a4)
    -- Line: 813
    -- upvalues: WalkAnim (val)
    -- types: a1: string, a2: table, a3: number, a4: number
    return a2.c0r * WalkAnim.sample(a1, a3, a4) * a2.c0ri
end

local function sprintAt(a1, a2, a3, a4)
    -- Line: 816
    -- upvalues: SprintAnim (val)
    -- types: a1: string, a2: table, a3: number, a4: number
    return a2.c0r * SprintAnim.sample(a1, a3, a4) * a2.c0ri
end

local function idleAt(a1, a2, a3, a4, a5)
    -- Line: 819
    -- upvalues: IdleAnim (val)
    -- types: a1: number, a2: string, a3: table, a4: number, a5: number
    return a3.c0r * IdleAnim.sample(a1, a2, a4, a5) * a3.c0ri
end

local function airAt(a1, a2, a3, a4, a5)
    -- Line: 822
    -- upvalues: AirAnim (val)
    -- types: a1: string, a2: string, a3: table, a4: number, a5: number
    return a3.c0r * AirAnim.sample(a1, a2, a4, a5) * a3.c0ri
end

local u399 = false
local u400 = nil
local u785 = {}

for i, j in AnimActions do
    if type(j) == "table" and j.duration then
        u785[j] = i
    end
end

local function v10(a1, a2, a3, a4)
    -- Line: 834
    -- upvalues: AirAnim (val)
    -- types: a1: string, a2: string, a3: number, a4: number
    return AirAnim.sample(a1, a2, a3, a4)
end

local KEYS = BruteAnim.KEYS
local INDEX = BruteAnim.INDEX
local u417 = {}
local v11 = {
    root = true,
    neck = true,
    rs = true,
    ls = true,
    rh = true,
    lh = true,
}

for k, n in KEYS do
    if not v11[n] then
        table.insert(u417, k)
    end
end

local u429 = {
    [INDEX.waist] = true,
    [INDEX.rk] = true,
    [INDEX.lk] = true,
    [INDEX.ra] = true,
    [INDEX.la] = true,
}
local root = INDEX.root
local neck = INDEX.neck
local rs = INDEX.rs
local ls = INDEX.ls
local rh = INDEX.rh
local lh = INDEX.lh
local waist = INDEX.waist
local u452 = table.create(#KEYS, CFrame.identity)
local u456 = table.create(#KEYS, CFrame.identity)

local function bruteJump(a1, a2, a3, a4)
    -- Line: 854
    -- upvalues: BruteAnim (val), u452 (val), u456 (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    local v1, v2, v3, v4
    local v5 = BruteAnim.pose("jumpRise", 0, a2, u452)

    if a4 > 0.001 then
        v2 = BruteAnim.pose("jumpTakeoff", 0, a2, u456)
        v3 = #v5

        for i = 1, v3 do
            v4 = v5[i]
            v1 = v2[i]
            v5[i] = (v4:Lerp(v1, a4))
        end
    end

    if a3 > 0.001 then
        v2 = BruteAnim.pose("jumpFall", a1, a2, u456)
        v3 = #v5

        for j = 1, v3 do
            v4 = v5[j]
            v1 = v2[j]
            v5[j] = (v4:Lerp(v1, a3))
        end
    end

    return v5
end

local function jumpAt(a1, a2, a3, a4, a5, a6)
    -- Line: 872
    -- upvalues: AirAnim (val)
    -- types: a1: string, a2: table, a3: number, a4: number, a5: number, a6: number
    local v1 = AirAnim.sample("jumpRise", a1, 0, a4)

    if a6 > 0.001 then
        v1 = v1:Lerp(AirAnim.sample("jumpTakeoff", a1, 0, a4), a6)
    end

    if a5 > 0.001 then
        v1 = v1:Lerp(AirAnim.sample("jumpFall", a1, a3, a4), a5)
    end

    return a2.c0r * v1 * a2.c0ri
end

local u461 = {walk = {clip = "carryWalk", loops = 1}, run = {clip = "carryRun", loops = 1}}
u461.idle = {
    clip = "carryIdle",
    loops = (BruteAnim.length("idle")) / BruteAnim.length("carryIdle"),
}

local function bruteLayer(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14)
    -- Line: 889
    -- upvalues: u461 (val), BruteAnim (val), u452 (val), u456 (val), u417 (val), root (val), neck (val), rs (val)
    -- upvalues: ls (val), rh (val), lh (val)
    -- types: a1: table, a2: string, a3: number, a4: number, a5: userdata, a6: userdata, a7: userdata, a8: userdata
    -- types: a9: userdata, a10: userdata, a11: userdata, a12: userdata, a13: userdata, a14: userdata
    local v1, v2
    local v3 = if not (0.001 < a1.hold) then nil else u461[a2]
    local v4 = BruteAnim.pose(if not v3 then a2 else if not (0.999 < a1.hold) then a2 else v3.clip, if not v3 then a3 else if not (0.999 < a1.hold) then a3 else a3 * v3.loops, a1.scale, u452)

    if v3 and a1.hold <= 0.999 then
        local v5, v6
        local v7 = BruteAnim.pose(v3.clip, a3 * v3.loops, a1.scale, u456)
        local v8 = #v4

        for i = 1, v8 do
            v5 = v4[i]
            v6 = v7[i]
            v4[i] = (v5:Lerp(v6, a1.hold))
        end
    end

    local bx = a1.bx

    for j, k in u417 do
        v1 = bx[k]
        v2 = v4[k]
        bx[k] = (v1:Lerp(v2, a4))
    end

    return (a9:Lerp(a5 * v4[root] * a6, a4)), (a10:Lerp(a7 * v4[neck] * a8, a4)), (a11:Lerp(v4[rs], a4)),
        (a12:Lerp(v4[ls], a4)), (a13:Lerp(v4[rh], a4)), a14:Lerp(v4[lh], a4)
end

local function bruteFloat(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 909
    -- upvalues: BruteAnim (val), u452 (val), u456 (val), BruteSpace (val), root (val), u417 (val), neck (val), rs (val)
    -- upvalues: ls (val), rh (val), lh (val)
    -- types: a1: table, a2: number, a3: number, a4: userdata, a5: userdata, a6: userdata, a7: userdata, a8: userdata
    -- types: a9: userdata
    local v1, v2, v3, v4, v5
    local bs = a1.bs
    local v6 = BruteAnim.pose("spaceIdle", a2 / BruteAnim.length("spaceIdle") + a1.seed, a1.scale, u452)

    if 0.001 < bs.w then
        local v7, v8
        v1 = BruteAnim.pose("spaceSwim", bs.u, a1.scale, u456)
        v2 = bs.w * bs.w * (3 - 2 * bs.w)
        v3 = #v6

        for i = 1, v3 do
            v7 = v6[i]
            v8 = v1[i]
            v6[i] = (v7:Lerp(v8, v2))
        end
    end

    v1, v2, v3 = BruteSpace.tilt(bs)
    local v9 = (math.clamp(-a1.turn * BruteSpace.BANK, -0.45, 0.45))
        * math.min(v3, 1)
    v3 = v6[root] * CFrame.Angles(0, v9, 0)
    local Rotation = v3.Rotation
    local bx = a1.bx

    for j, k in u417 do
        v4 = bx[k]
        v5 = v6[k]
        bx[k] = (v4:Lerp(v5, a3))
    end

    return (a4:Lerp(v1 * v3, a3)), (a5:Lerp(Rotation:Inverse() * v2 * Rotation * v6[neck], a3)),
        (a6:Lerp(v6[rs], a3)), (a7:Lerp(v6[ls], a3)), (a8:Lerp(v6[rh], a3)), a9:Lerp(v6[lh], a3)
end

local function bruteJoints(a1)
    -- Line: 932
    -- upvalues: u417 (val), BruteAnim (val), KEYS (val), joint (val)
    -- types: a1: table
    local v1
    local Brute = a1.model:FindFirstChild("Brute")

    if not Brute then
        return nil
    end

    local v2 = {}

    for i, j in u417 do
        v1 = Brute:FindFirstChild(BruteAnim.JOINT[KEYS[j]])

        if v1 and v1:IsA("Motor6D") then
            v2[j] = (joint(v1))
            continue
        end

        return nil
    end

    return v2
end

local function bruteHold(a1, a2) -- Line: 950; upvalues: BruteCombatAnim (val); types: a1: table, a2: number
    local BruteHold = a1.root:FindFirstChild("BruteHold")

    if BruteHold and BruteHold:IsA("Motor6D") then
        local v1 = BruteCombatAnim.victim((math.min(a2, BruteCombatAnim.VICTIM_END)))
        BruteHold.Transform = (BruteHold.C0:Inverse())
            * (v1.Rotation + v1.Position * a1.scale)
    end
end

local function v12(a1, a2, a3, a4, a5)
    -- Line: 958
    -- upvalues: AirAnim (val)
    -- types: a1: string, a2: table, a3: number, a4: number, a5: number
    local v1 = a2.c0r * AirAnim.sample("dive", a1, a3, a4) * a2.c0ri

    if a5 > 0.001 then
        return (v1:Lerp(a2.c0r * AirAnim.sample("dart", a1, a3, a4) * a2.c0ri, a5))
    end

    return v1
end

local function burnCheck(a1) -- Line: 966; upvalues: Body (val); types: a1: table
    local v1
    local v2 = 0

    if a1.sitAttr ~= "ship" and a1.sitAttr ~= "harness" then
        v2 = -a1.root.AssemblyLinearVelocity:Dot(a1.root.CFrame.UpVector)
    end

    if v2 <= Body.BURN_SPEED and a1.burnK <= 0 then
        return
    end

    if (if not (0 < a1.hum.Health) then
            0
        else
            Body.burn(a1.root.Position, v2, 0 < a1.burnK))
            <= 0
        and 0 < a1.burnK
        and v2 < 60 then
        local UpVector_2 = a1.root.CFrame.UpVector
        Body.impact(a1.root.Position - UpVector_2 * 3 * a1.scale, UpVector_2, a1.burnK * 10 + 10)
    end

    if v1 > 0 or 0 < a1.burnK then
        Body.reentry(a1.root, v1)
        Body.burnSound(a1.root, v1)
    end

    a1.burnK = v1
end

local function mix(a1, a2, a3, a4, a5, a6)
    -- Line: 987
    -- types: a1: userdata, a2: userdata?, a3: userdata?, a4: number, a5: number, a6: number
    if a2 and not (a6 <= 0) then
        local v1 = (if not a3 then a1 else if not (a4 < 1) then a1 else a3):Lerp(a2, a4)
        local v2 = a5 * a6

        if v2 < 1 then
            return (a1:Lerp(v1, v2))
        end

        return v1
    end

    return a1
end

local function remoteState(a1, a2, a3) -- Line: 1012; types: a1: table, a2: number, a3: vector
    local scale = a1.scale
    local v1 = scale * 3
    local Position = a1.root.Position
    local v2 = if not (a2 > 10) then
        workspace:Raycast(Position, -a3 * (v1 + 1.5 + math.max(0, -a2) / 30), a1.gRay)
    else
        nil
    local swim = a1.swim
    local v3 = if not swim.seaR then
        (-1 / 0)
    else
        swim.seaR - (Position - swim.center).Magnitude
    local v4 = false

    if v3 > 0.3 then
        if a2 <= 10 or a1.wasSwim then
            local v5 = if not v2 then (1 / 0) else v3 + (Position - v2.Position):Dot(a3) - v1
            v4 = (if not a1.wasSwim then 1.5 else 1.2) * scale < v5
        end
    end

    a1.wasSwim = v4

    if v4 then
        return Enum.HumanoidStateType.Swimming
    end

    if v2 then
        return Enum.HumanoidStateType.Running
    end

    return Enum.HumanoidStateType.Freefall
end

local function animate(a1, a2, a3)
    -- Line: 1033
    -- upvalues: Planet (val), CurrentCamera (ref), remoteState (val), LocalPlayer (val), u399 (ref), u400 (ref)
    -- upvalues: SpeedsterPose (val), Dash (val), SwimAnim (val), BruteAnim (val), Downed (val), WeaponLoco (val)
    -- upvalues: Sfx (val), Combat (val), WalkAnim (val), SprintAnim (val), IdleAnim (val), u417 (val), bruteLayer (val)
    -- upvalues: DashAnim (val), Body (val), u188 (val), AirAnim (val), bruteJump (val), root (val), neck (val)
    -- upvalues: rs (val), ls (val), rh (val), lh (val), jumpAt (val), BruteSpace (val), bruteFloat (val), RigAnim (val)
    -- upvalues: u289 (val), u294 (val), Mechs (val), AnimActions (val), bruteHold (val), u781 (val), KEYS (val)
    -- upvalues: u429 (val), mix (val), scOpt (val), Stun (val), BruteCarryAnim (val), INDEX (val), IK (val)
    -- upvalues: waist (val), bruteJoints (val), joint (val), u785 (val), footstep (val)
    -- types: a1: table, a2: number, a3: boolean
    local AssemblyLinearVelocity, CFrame_2, Freefall, LookVector, Magnitude, Position, Unit, UpVector, X, accel, air,
        air_2, climb, dart, dash, dashF, dashS, dashTier, dash_2, dash_3, fwd, hold, hold_2, lh_2, ls_2, neck_2,
        remote, rh_2, rise, rise_2, rootJ, root_2, rs_2, scale, scale_2, scale_3, side, sitAttr, step_2, swim, trails,
        turn, u4612, u4620, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20,
        v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42,
        v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64,
        v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, walk, yaw
    local dispatch = 0

    while true do
        if dispatch < 381 then
            if dispatch < 189 then
                if dispatch < 93 then
                    if dispatch < 46 then
                        if dispatch < 23 then
                            if dispatch < 11 then
                                if dispatch < 5 then
                                    if dispatch < 2 then
                                        dispatch = if dispatch < 1 then
                                            if a1.ragdoll then 2 else 1
                                        else
                                            if not (a1.hum.Health <= 0) then 10 else 2
                                    elseif dispatch < 3 then
                                        a1.action = nil
                                        a1.prevLook = nil
                                        a1.prevPos = nil
                                        a1.lag = 0
                                        a1.step = 0
                                        a1.stunW = 0
                                        a1.stunAt = (-1 / 0)
                                        dispatch = if not a1.sp then 9 else 3
                                    else
                                        dispatch = if dispatch < 4 then
                                            if not a1.ragdoll then 9 else 4
                                        else
                                            if not (0 < a1.hum.Health) then 9 else 5
                                    end
                                elseif dispatch < 8 then
                                    if dispatch < 6 then
                                        v24 = a1.sp.mod.limp
                                        v35 = a1.sp
                                        v57 = a1.root
                                        dispatch = if not a1.zeroG then 7 else 6
                                    else
                                        v68 = if dispatch < 7 then
                                            nil
                                        else
                                            Planet.up(a1.root.Position)
                                        dispatch = 8
                                    end
                                elseif dispatch < 9 then
                                    v24(v35, a2, v57, v68, (CurrentCamera.CFrame.Position - a1.root.Position).Magnitude)

                                    dispatch = 9
                                elseif dispatch < 10 then
                                    return
                                else
                                    AssemblyLinearVelocity = a1.root.AssemblyLinearVelocity
                                    UpVector = a1.root.CFrame.UpVector
                                    dispatch = if not a1.remote then 12 else 11
                                end
                            elseif dispatch < 17 then
                                if dispatch < 14 then
                                    if dispatch < 12 then
                                        a1.vel = a1.vel:Lerp(AssemblyLinearVelocity, 1 - (math.exp(-a2 * 12)))
                                        AssemblyLinearVelocity = a1.vel
                                        Freefall = remoteState(a1, AssemblyLinearVelocity:Dot(UpVector), UpVector)
                                        dispatch = 13
                                    elseif dispatch < 13 then
                                        Freefall = a1.hum:GetState()
                                        dispatch = 13
                                    else
                                        v57 = AssemblyLinearVelocity:Dot(UpVector)
                                        v68 = AssemblyLinearVelocity - UpVector * v57
                                        Magnitude = v68.Magnitude
                                        v82 = true
                                        dispatch = if Freefall == Enum.HumanoidStateType.Jumping then
                                            18
                                        else
                                            14
                                    end
                                elseif dispatch < 15 then
                                    v82 = true
                                    dispatch = if Freefall == Enum.HumanoidStateType.Freefall then
                                        18
                                    else
                                        15
                                elseif dispatch < 16 then
                                    dispatch = if Freefall == Enum.HumanoidStateType.FallingDown then
                                        17
                                    else
                                        16
                                else
                                    v82 = false
                                    dispatch = 18
                                end
                            elseif dispatch < 20 then
                                if dispatch < 18 then
                                    v82 = true
                                    dispatch = 18
                                elseif dispatch < 19 then
                                    dispatch = if Freefall == Enum.HumanoidStateType.Climbing then
                                        20
                                    else
                                        19
                                else
                                    v3 = false
                                    dispatch = 21
                                end
                            elseif dispatch < 21 then
                                v3 = true
                                dispatch = 21
                            else
                                dispatch = if dispatch < 22 then
                                    if v82 then 27 else 22
                                else
                                    if v3 then 27 else 23
                            end
                        elseif dispatch < 34 then
                            if dispatch < 28 then
                                if dispatch < 25 then
                                    dispatch = if dispatch < 24 then
                                        if a1.remote then 27 else 24
                                    else
                                        if a1.model == LocalPlayer.Character then 27 else 25
                                elseif dispatch < 26 then
                                    dispatch = if not (7 < (math.abs(v57))) then 27 else 26
                                elseif dispatch < 27 then
                                    v82 = true
                                    dispatch = 27
                                else
                                    v4 = -v57
                                    dispatch = if a1.sitAttr == "ship" then 29 else 28
                                end
                            elseif dispatch < 31 then
                                if dispatch < 29 then
                                    dispatch = if a1.sitAttr ~= "harness" then 30 else 29
                                elseif dispatch < 30 then
                                    Magnitude = 0
                                    v57 = 0
                                    v68 = Vector3.new(0, 0, 0)
                                    v82 = false
                                    v3 = false
                                    v4 = 0
                                    dispatch = 30
                                else
                                    v5 = os.clock()
                                    u399 = a1.brute
                                    u400 = a1.sp
                                    v6 = u399
                                    dispatch = if v6 then 34 else 31
                                end
                            elseif dispatch < 32 then
                                dispatch = if u400 ~= nil then 33 else 32
                            else
                                v6 = not (dispatch < 33)
                                dispatch = 34
                            end
                        elseif dispatch < 40 then
                            if dispatch < 37 then
                                if dispatch < 35 then
                                    v7 = false
                                    dispatch = if u400 == nil then 38 else 35
                                elseif dispatch < 36 then
                                    dispatch = if u400.mod ~= SpeedsterPose then 37 else 36
                                else
                                    v7 = false
                                    dispatch = 38
                                end
                            elseif dispatch < 38 then
                                v7 = true
                                dispatch = 38
                            else
                                dispatch = if dispatch < 39 then
                                    if not v7 then 41 else 39
                                else
                                    if a1.model:GetAttribute("WingFly") ~= true then 41 else 40
                            end
                        elseif dispatch < 43 then
                            if dispatch < 41 then
                                v82 = true
                                v3 = false
                                Freefall = Enum.HumanoidStateType.Freefall
                                a1.lag = 0
                                a1.fallV = 0
                                dispatch = 41
                            elseif dispatch < 42 then
                                dispatch = if not (a1.zeroAt <= v5) then 46 else 42
                            else
                                a1.zeroAt = v5 + 0.25
                                dispatch = if (Planet.gravity(a1.root.Position)) <= 0 then
                                    44
                                else
                                    43
                            end
                        elseif dispatch < 44 then
                            v8 = false
                            dispatch = 45
                        elseif dispatch < 45 then
                            v8 = true
                            dispatch = 45
                        else
                            a1.zeroG = v8
                            dispatch = 46
                        end
                    elseif dispatch < 69 then
                        if dispatch < 57 then
                            if dispatch < 51 then
                                if dispatch < 48 then
                                    if dispatch < 47 then
                                        CFrame_2 = a1.root.CFrame
                                        v9 = 1
                                        X = 0
                                        dispatch = if not (Magnitude > 0.5) then 48 else 47
                                    else
                                        v11 = CFrame_2:VectorToObjectSpace(v68) / Magnitude
                                        v9 = -v11.Z
                                        X = v11.X
                                        dispatch = 48
                                    end
                                elseif dispatch < 49 then
                                    dispatch = if not a1.dashFx then 50 else 49
                                else
                                    v68 = if dispatch < 50 then v5 - a1.dashFx else -1
                                    dispatch = 51
                                end
                            elseif dispatch < 54 then
                                if dispatch < 52 then
                                    dashTier = a1.dashTier
                                    dispatch = if dashTier then 53 else 52
                                elseif dispatch < 53 then
                                    dashTier = Dash.tier(nil)
                                    dispatch = 53
                                else
                                    v12 = false
                                    dispatch = if not (v68 >= 0) then 56 else 54
                                end
                            elseif dispatch < 55 then
                                v12 = false
                                dispatch = if not (v68 < dashTier.total) then 56 else 55
                            elseif dispatch < 56 then
                                v12 = not v3
                                dispatch = 56
                            else
                                dispatch = if not v12 then 62 else 57
                            end
                        elseif dispatch < 63 then
                            if dispatch < 60 then
                                dispatch = if dispatch < 58 then
                                    if not (dashTier.antic <= v68) then 62 else 58
                                else
                                    if dispatch < 59 then
                                        if not (Magnitude > 8) then 62 else 59
                                    else
                                        if a1.dashF ~= nil then 61 else 60
                            elseif dispatch < 61 then
                                a1.dashF = v9
                                a1.dashS = X
                                dispatch = 62
                            elseif dispatch < 62 then
                                dashF = a1.dashF
                                a1.dashF = dashF + (v9 - dashF) * (1 - math.exp(-a2 * 30))
                                dashS = a1.dashS
                                a1.dashS = dashS + (X - dashS) * (1 - math.exp(-a2 * 30))
                                dispatch = 62
                            else
                                fwd = a1.fwd
                                dispatch = if not v12 then 64 else 63
                            end
                        elseif dispatch < 66 then
                            if dispatch < 64 then
                                v17 = 30
                                dispatch = 65
                            elseif dispatch < 65 then
                                v17 = 10
                                dispatch = 65
                            else
                                a1.fwd = fwd + (v9 - fwd) * (1 - math.exp(-a2 * v17))
                                side = a1.side
                                dispatch = if not v12 then 67 else 66
                            end
                        elseif dispatch < 67 then
                            v17 = 30
                            dispatch = 68
                        elseif dispatch < 68 then
                            v17 = 10
                            dispatch = 68
                        else
                            a1.side = side + (X - side) * (1 - math.exp(-a2 * v17))
                            LookVector = CFrame_2.LookVector
                            v9 = a1.prevLook or LookVector
                            v14 = v9 - UpVector * v9:Dot(UpVector)
                            v9 = 0
                            dispatch = if not (0.0001 < v14.Magnitude) then 70 else 69
                        end
                    elseif dispatch < 81 then
                        if dispatch < 75 then
                            if dispatch < 72 then
                                if dispatch < 70 then
                                    Unit = v14.Unit
                                    v9 = math.atan2((Unit:Cross(LookVector)):Dot(UpVector), (Unit:Dot(LookVector)))
                                    dispatch = 70
                                elseif dispatch < 71 then
                                    a1.prevLook = LookVector
                                    Position = CFrame_2.Position
                                    dispatch = if not a1.prevPos then 78 else 71
                                else
                                    dispatch = if v82 then 78 else 72
                                end
                            elseif dispatch < 73 then
                                dispatch = if v3 then 78 else 73
                            elseif dispatch < 74 then
                                v10 = (Position - a1.prevPos):Dot(UpVector)
                                dispatch = if not (v10 > 1) then 78 else 74
                            else
                                dispatch = if not (v10 < 6) then 78 else 75
                            end
                        elseif dispatch < 78 then
                            if dispatch < 76 then
                                dispatch = if not u400 then 77 else 76
                            elseif dispatch < 77 then
                                dispatch = if Magnitude > 60 then 78 else 77
                            else
                                a1.step = a1.step - v10
                                dispatch = 78
                            end
                        elseif dispatch < 79 then
                            a1.prevPos = Position
                            a1.step = (math.max(a1.step, -6)) * math.exp(a2 * -13)
                            a1.lag = (math.clamp(a1.lag - v9, -1.75, 1.75))
                                * math.exp(a2 * -9)
                            dispatch = if a1.model ~= LocalPlayer.Character then 81 else 79
                        elseif dispatch < 80 then
                            dispatch = if not LocalPlayer:GetAttribute("ShiftLock") then 81 else 80
                        else
                            a1.lag = 0
                            dispatch = 81
                        end
                    elseif dispatch < 87 then
                        if dispatch < 84 then
                            if dispatch < 82 then
                                turn = a1.turn
                                a1.turn = turn
                                    + ((math.clamp(v9 / math.max(a2, 0.004166666666666667), -8, 8))
                                        - turn)
                                        * (1 - math.exp(-a2 * 8))
                                sitAttr = a1.sitAttr
                                dispatch = if not sitAttr then 85 else 82
                            else
                                dispatch = if dispatch < 83 then
                                    if not a1.sitAt then 85 else 83
                                else
                                    if not (2.5 < (Position - a1.sitAt.Position).Magnitude) then
                                        85
                                    else
                                        84
                            end
                        elseif dispatch < 85 then
                            sitAttr = nil
                            dispatch = 85
                        else
                            dispatch = if dispatch < 86 then
                                if sitAttr then 87 else 86
                            else
                                if not (0.01 < a1.sit) then 88 else 87
                        end
                    elseif dispatch < 90 then
                        if dispatch < 88 then
                            a1.lag = 0
                            a1.step = 0
                            dispatch = 88
                        else
                            dispatch = if dispatch < 89 then
                                if not v82 then 92 else 89
                            else
                                if a1.wasAir then 91 else 90
                        end
                    elseif dispatch < 91 then
                        a1.airT0 = v5
                        dispatch = 91
                    elseif dispatch < 92 then
                        a1.fallV = math.max(a1.fallV, -v57)
                        dispatch = 102
                    else
                        dispatch = if not a1.wasAir then 102 else 93
                    end
                elseif dispatch < 140 then
                    if dispatch < 116 then
                        if dispatch < 104 then
                            if dispatch < 98 then
                                if dispatch < 95 then
                                    dispatch = if dispatch < 94 then
                                        if not u399 then 96 else 94
                                    else
                                        if not (10 < a1.fallV) then 96 else 95
                                elseif dispatch < 96 then
                                    a1.bLandT = v5
                                    dispatch = 99
                                else
                                    dispatch = if dispatch < 97 then
                                        if not u400 then 99 else 97
                                    else
                                        if not (10 < a1.fallV) then 99 else 98
                                end
                            elseif dispatch < 101 then
                                if dispatch < 99 then
                                    u400.mod.touchdown(u400, v5, a1.fallV)

                                    dispatch = 99
                                elseif dispatch < 100 then
                                    dispatch = if not (25 < a1.fallV) then 101 else 100
                                else
                                    a1.land = math.clamp((a1.fallV - 20) / 50, 0.25, 1)
                                    dispatch = 101
                                end
                            elseif dispatch < 102 then
                                a1.fallV = 0
                                dispatch = 102
                            elseif dispatch < 103 then
                                a1.wasAir = v82
                                a1.land = math.max(0, a1.land - a2 * 3.5)
                                step_2 = SwimAnim.step
                                swim = a1.swim
                                root_2 = a1.root
                                remote = a1.remote
                                dispatch = if remote then 106 else 103
                            else
                                dispatch = if a1.model == LocalPlayer.Character then 105 else 104
                            end
                        elseif dispatch < 110 then
                            if dispatch < 107 then
                                if dispatch < 105 then
                                    remote = false
                                    dispatch = 106
                                elseif dispatch < 106 then
                                    remote = true
                                    dispatch = 106
                                else
                                    v15 = step_2(swim, root_2, Freefall, remote, Magnitude, v57, a2, a3)
                                    dispatch = if not (v15 > 0.3) then 108 else 107
                                end
                            elseif dispatch < 108 then
                                a1.land = 0
                                dispatch = 108
                            else
                                dispatch = if dispatch < 109 then
                                    if not u399 then 111 else 109
                                else
                                    if not a1.loaded then 111 else 110
                            end
                        elseif dispatch < 113 then
                            if dispatch < 111 then
                                hold = a1.hold
                                v16 = hold + (1 - hold) * (1 - math.exp(-a2 * 8))
                                dispatch = 114
                            elseif dispatch < 112 then
                                dispatch = if not (0.01 < a1.hold) then 113 else 112
                            else
                                hold_2 = a1.hold
                                v16 = hold_2 + (0 - hold_2) * (1 - math.exp(-a2 * 8))
                                dispatch = 114
                            end
                        elseif dispatch < 114 then
                            v16 = 0
                            dispatch = 114
                        elseif dispatch < 115 then
                            a1.hold = v16
                            dispatch = if not u399 then 116 else 115
                        else
                            v16 = BruteAnim.gaitOf(Magnitude / (1 - (1 - Downed.CARRY_SPEED_BRUTE) * a1.hold))
                            dispatch = 119
                        end
                    elseif dispatch < 128 then
                        if dispatch < 122 then
                            if dispatch < 119 then
                                if dispatch < 117 then
                                    dispatch = if not u400 then 118 else 117
                                else
                                    v16 = if dispatch < 118 then
                                        u400.mod.gaitOf(Magnitude)
                                    else
                                        Magnitude
                                    dispatch = 119
                                end
                            elseif dispatch < 120 then
                                dispatch = if v82 then 121 else 120
                            elseif dispatch < 121 then
                                dispatch = if not v3 then 122 else 121
                            else
                                v17 = 0
                                dispatch = 123
                            end
                        elseif dispatch < 125 then
                            if dispatch < 123 then
                                v17 = math.clamp(v16 / 16, 0, 1.5)
                                dispatch = 123
                            elseif dispatch < 124 then
                                walk = a1.walk
                                a1.walk = walk + (v17 - walk) * (1 - math.exp(-a2 * 9))
                                air = a1.air
                                dispatch = if not v82 then 125 else 124
                            else
                                v20 = 1
                                dispatch = 126
                            end
                        elseif dispatch < 126 then
                            v20 = 0
                            dispatch = 126
                        elseif dispatch < 127 then
                            a1.air = air + (v20 - air) * (1 - math.exp(-a2 * 14))
                            climb = a1.climb
                            dispatch = if not v3 then 128 else 127
                        else
                            v20 = 1
                            dispatch = 129
                        end
                    elseif dispatch < 134 then
                        if dispatch < 131 then
                            if dispatch < 129 then
                                v20 = 0
                                dispatch = 129
                            elseif dispatch < 130 then
                                a1.climb = climb + (v20 - climb) * (1 - math.exp(-a2 * 12))
                                rise = a1.rise
                                dispatch = if not (v57 > 2) then 131 else 130
                            else
                                v20 = 1
                                dispatch = 132
                            end
                        elseif dispatch < 132 then
                            v20 = 0
                            dispatch = 132
                        elseif dispatch < 133 then
                            a1.rise = rise + (v20 - rise) * (1 - math.exp(-a2 * 10))
                            dispatch = if v3 then 135 else 133
                        else
                            dispatch = if v82 then 135 else 134
                        end
                    elseif dispatch < 137 then
                        if dispatch < 135 then
                            dispatch = if not u400 then 136 else 135
                        else
                            v17 = if dispatch < 136 then
                                0
                            else
                                math.clamp((Magnitude - 32) / 16, 0, 1)
                            dispatch = 137
                        end
                    elseif dispatch < 138 then
                        dispatch = if not v12 then 139 else 138
                    elseif dispatch < 139 then
                        dash = a1.dash
                        a1.dash = dash + (0 - dash) * (1 - math.exp(-a2 * 30))
                        dispatch = 143
                    else
                        dash_2 = a1.dash
                        dispatch = if not (a1.dash < v17) then 141 else 140
                    end
                elseif dispatch < 163 then
                    if dispatch < 151 then
                        if dispatch < 145 then
                            if dispatch < 142 then
                                v20 = if dispatch < 141 then 30 else 9
                                dispatch = 142
                            elseif dispatch < 143 then
                                a1.dash = dash_2 + (v17 - dash_2) * (1 - math.exp(-a2 * v20))
                                dispatch = 143
                            elseif dispatch < 144 then
                                v17 = math.min(a1.walk * 2.2857142857142856, 1)
                                v16 = math.clamp((a1.walk - 1) / 0.45, 0, 1)
                                v16 = v16 * v16 * (3 - v16 * 2)
                                dispatch = if not v3 then 145 else 144
                            else
                                a1.phase = a1.phase + a2 * math.abs(v57) * 0.9
                                dispatch = 149
                            end
                        elseif dispatch < 148 then
                            if dispatch < 146 then
                                dispatch = if not (Magnitude < 16) then 147 else 146
                            else
                                v18 = if dispatch < 147 then
                                    math.sqrt(Magnitude * 16)
                                else
                                    math.min(Magnitude, 26)
                                dispatch = 148
                            end
                        elseif dispatch < 149 then
                            a1.phase = a1.phase
                                + a2 * v18 * (0.5 - (1 - v16) * 0.04 + v16 * 0.02)
                                    * ((a1.small - 1) * v16 + 1)
                                    * WeaponLoco.cadence(a1.model)
                            dispatch = 149
                        elseif dispatch < 150 then
                            a1.phase = a1.phase % 6.283185307179586
                            v18 = (1 - a1.air) * (1 - a1.climb)
                            v19 = math.sin(a1.phase)
                            v20 = math.cos(a1.phase * 2)
                            v21 = math.atan2(a1.side, a1.fwd)
                            v22 = v21
                            dispatch = if not (v22 > 1.9207963267948966) then 151 else 150
                        else
                            v22 = v22 - 3.141592653589793
                            dispatch = 153
                        end
                    elseif dispatch < 157 then
                        if dispatch < 154 then
                            if dispatch < 152 then
                                dispatch = if not (v22 < -1.9207963267948966) then 153 else 152
                            elseif dispatch < 153 then
                                v22 = v22 + 3.141592653589793
                                dispatch = 153
                            else
                                dispatch = if not (Magnitude > 2) then 157 else 154
                            end
                        elseif dispatch < 155 then
                            dispatch = if v3 then 157 else 155
                        elseif dispatch < 156 then
                            dispatch = if v12 then 157 else 156
                        else
                            v23 = math.clamp(v22 * (v16 * 0.55 + 0.45), -1.15, 1.15)
                            dispatch = 158
                        end
                    elseif dispatch < 160 then
                        if dispatch < 158 then
                            v23 = 0
                            dispatch = 158
                        elseif dispatch < 159 then
                            yaw = a1.yaw
                            a1.yaw = yaw + (v23 - yaw) * (1 - math.exp(-a2 * 8))
                            v25 = math.cos(v21 - a1.yaw)
                            v26 = math.sin(v21 - a1.yaw)
                            accel = a1.accel
                            a1.accel = accel
                                + ((math.clamp((Magnitude - a1.prevSpeed) / math.max(a2, 0.004166666666666667), -60, 60))
                                    - accel)
                                    * (1 - math.exp(-a2 * 6))
                            a1.prevSpeed = Magnitude
                            dispatch = if v82 then 160 else 159
                        else
                            dispatch = if not v3 then 161 else 160
                        end
                    elseif dispatch < 161 then
                        v23 = 0
                        dispatch = 162
                    elseif dispatch < 162 then
                        v23 = math.clamp(a1.accel * 0.0025, -0.07, 0.07)
                        dispatch = 162
                    else
                        v22 = math.cos(a1.phase)
                        v21 = v19 + math.sin(a1.phase * 3) * 0.1
                        v27 = v17 * 0.5
                        v28 = v21 * v27 * v25
                        v29 = -v21 * v27 * v25
                        v30 = v19 * 0.32 * v17 * v26
                        v31 = -v19 * 0.32 * v17 * v26
                        v27 = math.sin(a1.phase - 0.35)
                        v21 = -v27 * 0.36 * v17 * v25 + v17 * 0.06
                        v32 = v27 * 0.36 * v17 * v25 + v17 * 0.06
                        v27 = v17 * 0.03 + 0.07
                        v33 = v17 * 0.05 * math.max(v25, 0)
                            - v17 * 0.04 * math.max(-v25, 0)
                        v34 = (v20 * 0.035 - 0.015) * v17
                        v36 = -v22 * 0.015 * v17 * (1 - v16)
                        v37 = -v19 * 0.035 * v17 * v25
                        v38 = v22 * 0.01 * v17
                        v22 = v20 * -0.015 * v17
                        v39 = math.clamp(a1.turn * 0.02, -0.08, 0.08) * v17
                        dispatch = if not (v16 > 0.001) then 164 else 163
                    end
                elseif dispatch < 175 then
                    if dispatch < 169 then
                        if not (dispatch < 166) then
                            dispatch = if dispatch < 167 then
                                if not (v18 > 0.8) then 176 else 167
                            else
                                if dispatch < 168 then
                                    if not (v15 < 0.3) then 176 else 168
                                else
                                    if v19 >= 0 then 170 else 169
                        elseif dispatch < 164 then
                            v40 = math.max(v25, 0) * 0.32 - math.max(-v25, 0) * 0.08
                            v41 = v19 + math.sin(a1.phase * 2) * 0.12
                            v42 = v40 + (v41 * 0.95 + 0.2) * v25
                            v43 = v40 + (0.2 - v41 * 0.95) * v25
                            v41 = math.sin(a1.phase - 0.1)
                            v44 = (-v41 * 1.1 + 0.2) * math.abs(v25)
                                + (1 - math.abs(v25)) * 0.1
                            v45 = (v41 * 1.1 + 0.2) * math.abs(v25)
                                + (1 - math.abs(v25)) * 0.1
                            v47 = v20 * -0.1 - 0.04
                            v48 = -v41 * 0.11 * v25
                            v41 = math.clamp(a1.turn * 0.034, -0.15, 0.15)
                            v28 = v28 + (v42 - v28) * v16
                            v29 = v29 + (v43 - v29) * v16
                            v21 = v21 + (v44 - v21) * v16
                            v32 = v32 + (v45 - v32) * v16
                            v27 = v27 + (0.04 - v27) * v16
                            v33 = v33 + (v40 - v33) * v16
                            v34 = v34 + (v47 - v34) * v16
                            v37 = v37 + (v48 - v37) * v16
                            v38 = v38 * (1 - v16)
                            v39 = v39 + (v41 - v39) * v16
                            dispatch = 164
                        else
                            dispatch = if dispatch < 165 then
                                if not a3 then 176 else 165
                            else
                                if not (v16 > 0.5) then 176 else 166
                        end
                    elseif dispatch < 172 then
                        if dispatch < 170 then
                            v40 = false
                            dispatch = 171
                        elseif dispatch < 171 then
                            v40 = true
                            dispatch = 171
                        else
                            dispatch = if 0 <= a1.lastS then 173 else 172
                        end
                    elseif dispatch < 173 then
                        v41 = false
                        dispatch = 174
                    elseif dispatch < 174 then
                        v41 = true
                        dispatch = 174
                    else
                        dispatch = if v40 == v41 then 176 else 175
                    end
                elseif dispatch < 181 then
                    if dispatch < 178 then
                        if dispatch < 176 then
                            a1.dust.Acceleration = a1.root.CFrame.UpVector * 2
                            a1.dust:Emit(2)

                            dispatch = 176
                        elseif dispatch < 177 then
                            a1.lastS = v19
                            v20 = (1 - v17) * v18
                            v19 = math.sin(v5 * 1.7) * 0.02 * v20
                            v40 = math.sin(v5 * 0.45 + a1.seed) * 0.012 * v20
                            v41 = math.noise(v5 * 0.18, a1.seed) * 0.7 * v20
                            v42 = math.noise(v5 * 0.13, a1.seed + 7) * 0.18 * v20
                            v21 = v21 + math.sin(v5 * 1.7 + 0.6) * 0.03 * v20
                            v32 = v32 + math.sin(v5 * 1.7 + 0.9) * 0.03 * v20
                            rise_2 = a1.rise
                            v44 = 1 - a1.rise
                            v20 = (math.sin(v5 * 9)) * 0.12 * v44
                            v45 = rise_2 * 0.55 + (v20 + 0.35) * v44
                            v20 = rise_2 * 0.3 + v44 * 0.75
                            v47 = rise_2 * 0.5 + v44 * 0.15
                            v48 = rise_2 * -0.12 - v44 * 0.08
                            air_2 = a1.air
                            v21 = v21 + (v45 - v21) * air_2
                            v32 = v32 + (v45 - v32) * air_2
                            v27 = v27 + (v20 - v27) * air_2
                            v28 = v28 + (v47 - v28) * air_2
                            v29 = v29 + (v48 - v29) * air_2
                            v30 = v30 * (1 - air_2)
                            v31 = v31 * (1 - air_2)
                            v33 = v33 + (rise_2 * -0.05 + v44 * 0.08 - v33) * air_2
                            v34 = v34 * (1 - air_2)
                            v49 = a1.land * a1.land
                            v33 = v33 + v49 * 0.28
                            v34 = v34 - v49 * 0.3
                            v21 = v21 + v49 * 0.45
                            v32 = v32 + v49 * 0.45
                            v27 = v27 + v49 * 0.2
                            dash_3 = a1.dash
                            dispatch = if not (dash_3 > 0.01) then 178 else 177
                        else
                            v48 = v25 * 0.5
                            v28 = v28 + (v25 * 0.6 + v48 - v28) * dash_3
                            v29 = v29 + (v25 * -0.5 + v48 - v29) * dash_3
                            v30 = v30 + (v26 * -0.25 - v30) * dash_3
                            v31 = v31 + (v26 * -0.25 - v31) * dash_3
                            v47 = math.max(v25, 0) * -0.55 + math.max(-v25, 0) * 0.5
                            v21 = v21 + (v47 - v21) * dash_3
                            v32 = v32 + (v47 - v32) * dash_3
                            v27 = v27 + (0.85 - v27) * dash_3
                            v33 = v33 + (v48 - v33) * dash_3
                            v34 = v34 + (-0.3 - v34) * dash_3
                            v37 = v37 * (1 - dash_3)
                            v36 = v36 * (1 - dash_3)
                            v39 = v39 + (v26 * -0.2 - v39) * dash_3
                            dispatch = 178
                        end
                    elseif dispatch < 179 then
                        v45 = a3
                        dispatch = if not v45 then 184 else 179
                    elseif dispatch < 180 then
                        v45 = false
                        dispatch = if not (dash_3 > 0.25) then 184 else 180
                    else
                        v45 = not v12
                        dispatch = if not v45 then 184 else 181
                    end
                elseif dispatch < 184 then
                    if dispatch < 182 then
                        dispatch = if v15 < 0.3 then 183 else 182
                    else
                        v45 = not (dispatch < 183)
                        dispatch = 184
                    end
                elseif dispatch < 185 then
                    dispatch = if v45 == a1.dashOn then 192 else 185
                elseif dispatch < 188 then
                    a1.dashOn = v45
                    trails = a1.trails
                    v51 = nil
                    v52 = nil
                    local dispatchExit = nil

                    for i6, i7 in trails, v51, v52 do
                        local dispatch2 = 186

                        while true do
                            i7.Enabled = v45
                            break
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 188
                else
                    dispatch = if not v45 then 192 else 189
                end
            elseif dispatch < 287 then
                if dispatch < 238 then
                    if dispatch < 214 then
                        if dispatch < 200 then
                            if dispatch < 194 then
                                if dispatch < 191 then
                                    if dispatch < 190 then
                                        Sfx.varyOn(a1.whoosh, Combat.Sfx.swing[1], 0.85, 0.45)
                                        a1.whoosh:Play()

                                        dispatch = if not (v18 > 0.5) then 192 else 190
                                    else
                                        dispatch = if not (Magnitude > 1) then 192 else 191
                                    end
                                elseif dispatch < 192 then
                                    a1.dust.Acceleration = a1.root.CFrame.UpVector * 2
                                    a1.dust:Emit(6)

                                    dispatch = 192
                                elseif dispatch < 193 then
                                    dispatch = if not (0.01 < a1.climb) then 194 else 193
                                else
                                    v49 = math.sin(a1.phase * 2)
                                    v21 = v21 + (2.670353755551324 + v49 * 0.35 - v21) * a1.climb
                                    v32 = v32 + (2.670353755551324 - v49 * 0.35 - v32) * a1.climb
                                    v27 = v27 * (1 - a1.climb)
                                    v28 = v28 + (-v49 * 0.5 - v28) * a1.climb
                                    v29 = v29 + (v49 * 0.5 - v29) * a1.climb
                                    v33 = v33 * (1 - a1.climb)
                                    dispatch = 194
                                end
                            elseif dispatch < 197 then
                                if dispatch < 195 then
                                    v45 = (CFrame.new(v36 * a1.scale, v34 * a1.scale, 0))
                                        * CFrame.Angles(0, -a1.yaw, 0)
                                        * CFrame.Angles(-(v33 + v19 + v23 * (1 - a1.dash)), v37, v38 + v39 + v40)
                                    v44 = (CFrame.Angles(0, a1.yaw * 0.85, 0))
                                        * CFrame.Angles(v33 * (v16 * 0.3 + 0.6) - v42 + v22 * (1 - v16), -v37 * 0.9 + v41, -(v38 + v39) * 0.5)
                                    v43 = (1 - a1.air) * (1 - a1.dash) * (1 - a1.climb)
                                    v40 = CFrame.Angles(v21, 0, v27 + v43 * 0)
                                    v38 = CFrame.Angles(v32, 0, -(v27 + v43 * 0))
                                    v43 = CFrame.Angles(v28, 0, v30)
                                    v37 = CFrame.Angles(v29, 0, v31)
                                    v36 = v17 * math.clamp(v25 * 1.5, 0, 1) * v18
                                        * (1 - a1.dash)
                                    dispatch = if not (v36 > 0.001) then 197 else 195
                                elseif dispatch < 196 then
                                    dispatch = if v6 then 197 else 196
                                else
                                    v34 = a1.phase / 6.283185307179586 + WalkAnim.PHASE_OFFSET
                                    scale_2 = a1.scale
                                    v54 = CFrame.Angles(0, -a1.yaw, 0)
                                    rootJ = a1.rootJ
                                    v45 = v45:Lerp(v54 * (rootJ.c0r * WalkAnim.sample("root", v34, scale_2) * rootJ.c0ri) * CFrame.Angles(0, 0, v39), v36)
                                    v53 = CFrame.Angles(0, a1.yaw * 0.85, 0)
                                    neck_2 = a1.neck
                                    v44 = v44:Lerp(v53 * (neck_2.c0r * WalkAnim.sample("neck", v34, scale_2) * neck_2.c0ri), v36)
                                    rs_2 = a1.rs
                                    v40 = v40:Lerp(rs_2.c0r * WalkAnim.sample("rs", v34, scale_2) * rs_2.c0ri, v36)
                                    ls_2 = a1.ls
                                    v38 = v38:Lerp(ls_2.c0r * WalkAnim.sample("ls", v34, scale_2) * ls_2.c0ri, v36)
                                    rh_2 = a1.rh
                                    v43 = v43:Lerp(rh_2.c0r * WalkAnim.sample("rh", v34, scale_2) * rh_2.c0ri, v36)
                                    lh_2 = a1.lh
                                    v37 = v37:Lerp(lh_2.c0r * WalkAnim.sample("lh", v34, scale_2) * lh_2.c0ri, v36)
                                    dispatch = 197
                                end
                            elseif dispatch < 198 then
                                v36 = v16 * math.clamp(v25 * 1.5, 0, 1) * v18
                                    * (1 - a1.dash)
                                dispatch = if not (v36 > 0.001) then 200 else 198
                            elseif dispatch < 199 then
                                dispatch = if v6 then 200 else 199
                            else
                                v32 = a1.phase / 6.283185307179586 + SprintAnim.PHASE_OFFSET
                                scale_3 = a1.scale
                                v54 = CFrame.Angles(0, -a1.yaw, 0)
                                v56 = a1.rootJ
                                v45 = v45:Lerp(v54 * (v56.c0r * SprintAnim.sample("root", v32, scale_3) * v56.c0ri) * CFrame.Angles(0, 0, v39), v36)
                                v53 = CFrame.Angles(0, a1.yaw * 0.85, 0)
                                v55 = a1.neck
                                v44 = v44:Lerp(v53 * (v55.c0r * SprintAnim.sample("neck", v32, scale_3) * v55.c0ri), v36)
                                v53 = a1.rs
                                v40 = v40:Lerp(v53.c0r * SprintAnim.sample("rs", v32, scale_3) * v53.c0ri, v36)
                                v53 = a1.ls
                                v38 = v38:Lerp(v53.c0r * SprintAnim.sample("ls", v32, scale_3) * v53.c0ri, v36)
                                v53 = a1.rh
                                v43 = v43:Lerp(v53.c0r * SprintAnim.sample("rh", v32, scale_3) * v53.c0ri, v36)
                                v53 = a1.lh
                                v37 = v37:Lerp(v53.c0r * SprintAnim.sample("lh", v32, scale_3) * v53.c0ri, v36)
                                dispatch = 200
                            end
                        elseif dispatch < 208 then
                            if dispatch < 203 then
                                if dispatch < 201 then
                                    v36 = (1 - v17) * v18 * (1 - a1.dash)
                                    dispatch = if not (v36 > 0.001) then 203 else 201
                                elseif dispatch < 202 then
                                    dispatch = if v6 then 203 else 202
                                else
                                    v30 = a1.idleStyle
                                    v29 = v5 / IdleAnim.length(v30) + a1.seed
                                    v28 = a1.scale
                                    v53 = a1.rootJ
                                    v45 = v45:Lerp(v53.c0r * IdleAnim.sample(v30, "root", v29, v28) * v53.c0ri, v36)
                                    v54 = a1.neck
                                    v44 = v44:Lerp(v54.c0r * IdleAnim.sample(v30, "neck", v29, v28) * v54.c0ri * CFrame.Angles(-v42 * 0.6, v41 * 0.6, 0), v36)
                                    v53 = a1.rs
                                    v40 = v40:Lerp(v53.c0r * IdleAnim.sample(v30, "rs", v29, v28) * v53.c0ri, v36)
                                    v53 = a1.ls
                                    v38 = v38:Lerp(v53.c0r * IdleAnim.sample(v30, "ls", v29, v28) * v53.c0ri, v36)
                                    v53 = a1.rh
                                    v43 = v43:Lerp(v53.c0r * IdleAnim.sample(v30, "rh", v29, v28) * v53.c0ri, v36)
                                    v53 = a1.lh
                                    v37 = v37:Lerp(v53.c0r * IdleAnim.sample(v30, "lh", v29, v28) * v53.c0ri, v36)
                                    dispatch = 203
                                end
                            elseif dispatch < 206 then
                                v27 = a1.bx
                                v50 = u417
                                v51 = nil
                                v52 = nil
                                local dispatchExit2 = nil

                                for i8, i9 in v50, v51, v52 do
                                    local dispatch3 = 204

                                    while true do
                                        v27[i9] = CFrame.identity
                                        break
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 206
                            elseif dispatch < 207 then
                                dispatch = if not u399 then 216 else 207
                            else
                                v23 = ((BruteAnim.stride("walk")) * (1 - v16)
                                    + BruteAnim.stride("run") * v16)
                                    * a1.scale
                                dispatch = if not (a1.fwd < -0.25) then 209 else 208
                            end
                        elseif dispatch < 211 then
                            if dispatch < 209 then
                                v22 = -1
                                dispatch = 210
                            elseif dispatch < 210 then
                                v22 = 1
                                dispatch = 210
                            else
                                a1.bPhase = (a1.bPhase + v22 * a2 * Magnitude * v18 / v23)
                                    % 1
                                v23 = CFrame.identity
                                v50 = CFrame.Angles(0, -a1.yaw, 0)
                                v51 = CFrame.Angles(0, 0, v39)
                                v22 = CFrame.Angles(0, a1.yaw * 0.85, 0)
                                v21 = v17 * v18 * (1 - a1.dash)
                                v20 = v16 * v18 * (1 - a1.dash)
                                dispatch = if not (v21 > 0.001) then 212 else 211
                            end
                        elseif dispatch < 212 then
                            v52, v53, v54, v55, v56, v58 = bruteLayer(a1, "walk", a1.bPhase, v21, v50, v51, v22, v23, v45, v44, v40, v38, v43, v37)
                            v45 = v52
                            v44 = v53
                            v40 = v54
                            v38 = v55
                            v43 = v56
                            v37 = v58
                            dispatch = 212
                        elseif dispatch < 213 then
                            dispatch = if not (v20 > 0.001) then 214 else 213
                        else
                            v52, v53, v54, v55, v56, v58 = bruteLayer(a1, "run", a1.bPhase, v20, v50, v51, v22, v23, v45, v44, v40, v38, v43, v37)
                            v45 = v52
                            v44 = v53
                            v40 = v54
                            v38 = v55
                            v43 = v56
                            v37 = v58
                            dispatch = 214
                        end
                    elseif dispatch < 226 then
                        if dispatch < 220 then
                            if dispatch < 217 then
                                if dispatch < 215 then
                                    dispatch = if not (v36 > 0.001) then 216 else 215
                                elseif dispatch < 216 then
                                    v52, v53, v54, v55, v56, v58 = bruteLayer(a1, "idle", v5 / BruteAnim.length("idle") + a1.seed, v36, v23, v23, v23, CFrame.Angles(-v42 * 0.6, v41 * 0.6, 0), v45, v44, v40, v38, v43, v37)
                                    v45 = v52
                                    v44 = v53
                                    v40 = v54
                                    v38 = v55
                                    v43 = v56
                                    v37 = v58
                                    dispatch = 216
                                else
                                    dispatch = if not v12 then 226 else 217
                                end
                            elseif dispatch < 218 then
                                v19 = Dash.pose(dashTier, v68)
                                dispatch = if not (v19 > 0.001) then 220 else 218
                            elseif dispatch < 219 then
                                dispatch = if not u399 then 220 else 219
                            else
                                v50, v51, v52, v53, v54, v55 = bruteLayer(a1, "dash", v68 / dashTier.total, v19, CFrame.identity, CFrame.identity, CFrame.identity, CFrame.identity, v45, v44, v40, v38, v43, v37)
                                v45 = v50
                                v44 = v51
                                v40 = v52
                                v38 = v53
                                v43 = v54
                                v37 = v55
                                dispatch = 226
                            end
                        elseif dispatch < 223 then
                            if dispatch < 221 then
                                dispatch = if not (v19 > 0.001) then 226 else 221
                            elseif dispatch < 222 then
                                dispatch = if u400 then 226 else 222
                            else
                                v50 = a1.scale
                                v51 = a1.dashF or 1
                                v52 = a1.dashS or 0
                                dispatch = if not a1.dashF then 224 else 223
                            end
                        elseif dispatch < 224 then
                            v53 = Dash.phase(dashTier, v68)
                            dispatch = 225
                        elseif dispatch < 225 then
                            v53 = 0
                            dispatch = 225
                        else
                            v45 = v45:Lerp(a1.rootJ.c0r * DashAnim.pose("root", v51, v52, v50, v53) * a1.rootJ.c0ri, v19)
                            v44 = v44:Lerp(a1.neck.c0r * DashAnim.pose("neck", v51, v52, v50, v53) * a1.neck.c0ri, v19)
                            v40 = v40:Lerp(a1.rs.c0r * DashAnim.pose("rs", v51, v52, v50, v53) * a1.rs.c0ri, v19)
                            v38 = v38:Lerp(a1.ls.c0r * DashAnim.pose("ls", v51, v52, v50, v53) * a1.ls.c0ri, v19)
                            v43 = v43:Lerp(a1.rh.c0r * DashAnim.pose("rh", v51, v52, v50, v53) * a1.rh.c0ri, v19)
                            v37 = v37:Lerp(a1.lh.c0r * DashAnim.pose("lh", v51, v52, v50, v53) * a1.lh.c0ri, v19)
                            v45 = CFrame.new(0, -DashAnim.drop(v51, v52, v53) * v50 * v19, 0)
                                * v45
                            dispatch = 226
                        end
                    elseif dispatch < 232 then
                        if dispatch < 229 then
                            dispatch = if dispatch < 227 then
                                if not a1.zeroG then 231 else 227
                            else
                                if dispatch < 228 then if v3 then 231 else 228 else if v82 then 230 else 229
                        elseif dispatch < 230 then
                            dispatch = if Freefall == Enum.HumanoidStateType.Running then 231 else 230
                        else
                            v50 = if dispatch < 231 then 1 else 0
                            dispatch = 232
                        end
                    elseif dispatch < 235 then
                        if dispatch < 233 then
                            dispatch = if not v82 then 235 else 233
                        elseif dispatch < 234 then
                            dispatch = if a1.zeroG then 235 else 234
                        else
                            v46 = v4
                            dispatch = 236
                        end
                    elseif dispatch < 236 then
                        v46 = 0
                        dispatch = 236
                    elseif dispatch < 237 then
                        v4 = math.clamp((v46 - Body.SKYDIVE) / 60, 0, 1)
                        dispatch = if not (0 < a1.burnK) then 238 else 237
                    else
                        v51 = 1
                        dispatch = 239
                    end
                elseif dispatch < 263 then
                    if dispatch < 249 then
                        if dispatch < 243 then
                            if dispatch < 240 then
                                if dispatch < 239 then
                                    v51 = math.clamp((v46 - 180) / 60, 0, 1)
                                    dispatch = 239
                                else
                                    v53 = a1.float
                                    dispatch = if not (a1.float < v50) then 241 else 240
                                end
                            elseif dispatch < 241 then
                                v54 = 2.5
                                dispatch = 242
                            elseif dispatch < 242 then
                                v54 = 8
                                dispatch = 242
                            else
                                a1.float = v53 + (v50 - v53) * (1 - math.exp(-a2 * v54))
                                v53 = a1.dive
                                dispatch = if not (a1.dive < v4) then 244 else 243
                            end
                        elseif dispatch < 246 then
                            if dispatch < 244 then
                                v54 = 5
                                dispatch = 245
                            elseif dispatch < 245 then
                                v54 = 14
                                dispatch = 245
                            else
                                a1.dive = v53 + (v4 - v53) * (1 - math.exp(-a2 * v54))
                                v53 = a1.dart
                                a1.dart = v53 + (v51 - v53) * (1 - math.exp(-a2 * 3))
                                v51 = u188[a1.model]
                                v50 = a1.air * (1 - a1.float) * (1 - a1.dive)
                                    * (1 - a1.sit)
                                    * (1 - a1.climb)
                                    * (1 - v15)
                                dispatch = if not v51 then 247 else 246
                            end
                        elseif dispatch < 247 then
                            v50 = v50 * (1 - v51.fly)
                            dispatch = 247
                        elseif dispatch < 248 then
                            dispatch = if not v12 then 249 else 248
                        else
                            v50 = v50 * (1 - Dash.pose(dashTier, v68))
                            dispatch = 249
                        end
                    elseif dispatch < 257 then
                        if dispatch < 252 then
                            if dispatch < 250 then
                                dispatch = if not (v50 > 0.001) then 257 else 250
                            elseif dispatch < 251 then
                                dispatch = if u400 then 257 else 251
                            else
                                v51 = Dash.smooth((10 - v57) / 20)
                                v4 = (1 - Dash.smooth((v5 - a1.airT0 - 0.06) / 0.16))
                                    * math.clamp((v57 - 5) / 10, 0, 1)
                                v52 = v5 / AirAnim.length("jumpFall") + a1.seed
                                v53 = a1.scale
                                dispatch = if not u399 then 256 else 252
                            end
                        elseif dispatch < 255 then
                            v54 = bruteJump(v5 / BruteAnim.length("jumpFall") + a1.seed, v53, v51, v4)
                            v45 = v45:Lerp(v54[root], v50)
                            v44 = v44:Lerp(v54[neck], v50)
                            v40 = v40:Lerp(v54[rs], v50)
                            v38 = v38:Lerp(v54[ls], v50)
                            v43 = v43:Lerp(v54[rh], v50)
                            v37 = v37:Lerp(v54[lh], v50)
                            v55 = a1.bx
                            v56 = u417
                            v58 = nil
                            v59 = nil
                            local dispatchExit3 = nil

                            for i10, i11 in v56, v58, v59 do
                                local dispatch4 = 253

                                while true do
                                    v62 = v55[i11]
                                    v64 = v54[i11]
                                    v55[i11] = (v62:Lerp(v64, v50))
                                    break
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch = 255
                        else
                            if not (dispatch < 256) then
                                v45 = v45:Lerp(jumpAt("root", a1.rootJ, v52, v53, v51, v4), v50)
                                v44 = v44:Lerp(jumpAt("neck", a1.neck, v52, v53, v51, v4), v50)
                                v40 = v40:Lerp(jumpAt("rs", a1.rs, v52, v53, v51, v4), v50)
                                v38 = v38:Lerp(jumpAt("ls", a1.ls, v52, v53, v51, v4), v50)
                                v43 = v43:Lerp(jumpAt("rh", a1.rh, v52, v53, v51, v4), v50)
                                v37 = v37:Lerp(jumpAt("lh", a1.lh, v52, v53, v51, v4), v50)
                            end

                            dispatch = 257
                        end
                    elseif dispatch < 260 then
                        if dispatch < 258 then
                            dispatch = if not u400 then 267 else 258
                        elseif dispatch < 259 then
                            v52 = SpeedsterPose.motion
                            v53 = u188[a1.model]
                            v54 = a1.airT0
                            v52.t = v5
                            v52.dt = a2
                            v52.speed = Magnitude
                            v52.vUp = v57
                            v52.airborne = v82
                            v52.airT0 = v54
                            v52.vel = AssemblyLinearVelocity
                            v54 = a1.air
                            v55 = a1.yaw
                            v56 = a1.fwd
                            v52.w = v17
                            v52.run = v16
                            v52.wI = v36
                            v52.ground = v18
                            v52.air = v54
                            v52.yaw = v55
                            v52.bank = v39
                            v52.fwd = v56
                            v54 = a1.scale
                            v55 = a1.seed
                            v52.lookPitch = v42
                            v52.lookYaw = v41
                            v52.scale = v54
                            v52.seed = v55
                            v52.near = a3
                            dispatch = if not v12 then 260 else 259
                        else
                            v54 = Dash.pose(dashTier, v68)
                            dispatch = 261
                        end
                    elseif dispatch < 261 then
                        v54 = 0
                        dispatch = 261
                    elseif dispatch < 262 then
                        v52.dash = v54
                        v54 = a1.float * (1 - a1.sit)
                        v55 = a1.zeroG
                        v52.float = v54
                        v52.space = v55
                        dispatch = if not v7 then 263 else 262
                    else
                        v52.float = a1.float * (1 - a1.sit)
                        a1.dive = 0
                        dispatch = 263
                    end
                elseif dispatch < 275 then
                    if dispatch < 269 then
                        if dispatch < 266 then
                            if dispatch < 264 then
                                v55 = (1 - a1.float) * (1 - a1.dive) * (1 - a1.sit)
                                    * (1 - a1.climb)
                                    * (1 - v15)
                                dispatch = if not v53 then 265 else 264
                            else
                                v56 = if dispatch < 265 then 1 - v53.fly else 1
                                dispatch = 266
                            end
                        elseif dispatch < 267 then
                            v52.free = v55 * v56
                            u400.mod.pose(u400, v52, v45, v44, v40, v38, v43, v37)

                            v53 = u400.mod.core
                            v45 = v53[1]
                            v44 = v53[2]
                            v40 = v53[3]
                            v38 = v53[4]
                            v43 = v53[5]
                            v37 = v53[6]
                            dispatch = 267
                        else
                            dispatch = if dispatch < 268 then
                                if not u399 then 271 else 268
                            else
                                if not (v5 - a1.bLandT < BruteAnim.length("land")) then
                                    271
                                else
                                    269
                        end
                    elseif dispatch < 272 then
                        if dispatch < 270 then
                            v42 = (v5 - a1.bLandT) / BruteAnim.length("land")
                            v41 = math.min(1, (1 - v42) * 4) * v18 * (1 - v16 * 0.7)
                                * (1 - v15)
                                * (1 - a1.sit)
                            dispatch = if not (v41 > 0.001) then 271 else 270
                        elseif dispatch < 271 then
                            v39 = CFrame.identity
                            v52, v53, v54, v55, v56, v58 = bruteLayer(a1, "land", v42, v41, v39, v39, v39, v39, v45, v44, v40, v38, v43, v37)
                            v45 = v52
                            v44 = v53
                            v40 = v54
                            v38 = v55
                            v43 = v56
                            v37 = v58
                            dispatch = 271
                        else
                            dispatch = if not u400 then 273 else 272
                        end
                    elseif dispatch < 273 then
                        v36 = 0
                        dispatch = 274
                    elseif dispatch < 274 then
                        v36 = a1.float * (1 - a1.sit)
                        dispatch = 274
                    else
                        dispatch = if not (v36 > 0.001) then 282 else 275
                    end
                elseif dispatch < 281 then
                    if dispatch < 278 then
                        if dispatch < 276 then
                            dispatch = if not u399 then 282 else 276
                        elseif dispatch < 277 then
                            dispatch = if not v12 then 278 else 277
                        else
                            v36 = v36
                                * (1
                                    - (Dash.pose(dashTier, v68))
                                        * (1 - Dash.smooth((v68 - 0.4) / 0.25)))
                            dispatch = 278
                        end
                    elseif dispatch < 279 then
                        v52 = BruteSpace.follow
                        v53 = a1.bs
                        dispatch = if a1.model == LocalPlayer.Character then 280 else 279
                    else
                        v58 = not (dispatch < 280)
                        dispatch = 281
                    end
                elseif not (dispatch < 284) then
                    dispatch = if dispatch < 285 then
                        if a1.bs.sp == 0 then 288 else 285
                    else
                        if dispatch < 286 then
                            if v36 <= 0.001 then 287 else 286
                        else
                            if u399 then 288 else 287
                elseif dispatch < 282 then
                    v52(v53, AssemblyLinearVelocity, CFrame_2, a2, v58)

                    v52, v53, v54, v55, v56, v58 = bruteFloat(a1, v5, v36, v45, v44, v40, v38, v43, v37)
                    v45 = v52
                    v44 = v53
                    v40 = v54
                    v38 = v55
                    v43 = v56
                    v37 = v58
                    dispatch = 284
                elseif dispatch < 283 then
                    dispatch = if not (v36 > 0.001) then 284 else 283
                else
                    v82 = v5 / AirAnim.length("float") + a1.seed
                    v57 = a1.scale
                    v55 = a1.rootJ
                    v45 = v45:Lerp(v55.c0r * AirAnim.sample("float", "root", v82, v57) * v55.c0ri, v36)
                    v55 = a1.neck
                    v44 = v44:Lerp(v55.c0r * AirAnim.sample("float", "neck", v82, v57) * v55.c0ri, v36)
                    v55 = a1.rs
                    v40 = v40:Lerp(v55.c0r * AirAnim.sample("float", "rs", v82, v57) * v55.c0ri, v36)
                    v55 = a1.ls
                    v38 = v38:Lerp(v55.c0r * AirAnim.sample("float", "ls", v82, v57) * v55.c0ri, v36)
                    v55 = a1.rh
                    v43 = v43:Lerp(v55.c0r * AirAnim.sample("float", "rh", v82, v57) * v55.c0ri, v36)
                    v55 = a1.lh
                    v37 = v37:Lerp(v55.c0r * AirAnim.sample("float", "lh", v82, v57) * v55.c0ri, v36)
                    dispatch = 284
                end
            elseif dispatch < 334 then
                if dispatch < 310 then
                    if dispatch < 298 then
                        if dispatch < 292 then
                            if dispatch < 289 then
                                if dispatch < 288 then
                                    a1.bs = BruteSpace.new()
                                    dispatch = 288
                                else
                                    v36 = a1.dive * (1 - a1.sit)
                                    dispatch = if not (v36 > 0.001) then 308 else 289
                                end
                            elseif dispatch < 290 then
                                a1.divePhase = (a1.divePhase
                                    + a2 / AirAnim.length("dive")
                                        * (math.clamp(v46 / Body.TERMINAL, 0, 1) * 0.55 + 0.45))
                                    % 1
                                v52 = a1.divePhase
                                v53 = a1.scale
                                v54 = a1.dart
                                v59 = a1.rootJ
                                v11 = v59.c0r * AirAnim.sample("dive", "root", v52, v53)
                                    * v59.c0ri
                                dispatch = if not (v54 > 0.001) then 291 else 290
                            else
                                v58 = if dispatch < 291 then
                                    v11:Lerp(v59.c0r * AirAnim.sample("dart", "root", v52, v53) * v59.c0ri, v54)
                                else
                                    v11
                                dispatch = 292
                            end
                        elseif dispatch < 295 then
                            if dispatch < 293 then
                                v45 = v45:Lerp(v58, v36)
                                v59 = a1.neck
                                v8 = v59.c0r * AirAnim.sample("dive", "neck", v52, v53)
                                    * v59.c0ri
                                dispatch = if not (v54 > 0.001) then 294 else 293
                            else
                                v58 = if dispatch < 294 then
                                    v8:Lerp(v59.c0r * AirAnim.sample("dart", "neck", v52, v53) * v59.c0ri, v54)
                                else
                                    v8
                                dispatch = 295
                            end
                        elseif dispatch < 296 then
                            v44 = v44:Lerp(v58, v36)
                            v59 = a1.rs
                            v68 = v59.c0r * AirAnim.sample("dive", "rs", v52, v53)
                                * v59.c0ri
                            dispatch = if not (v54 > 0.001) then 297 else 296
                        else
                            v58 = if dispatch < 297 then
                                v68:Lerp(v59.c0r * AirAnim.sample("dart", "rs", v52, v53) * v59.c0ri, v54)
                            else
                                v68
                            dispatch = 298
                        end
                    elseif dispatch < 304 then
                        if dispatch < 301 then
                            if dispatch < 299 then
                                v40 = v40:Lerp(v58, v36)
                                v59 = a1.ls
                                v24 = v59.c0r * AirAnim.sample("dive", "ls", v52, v53)
                                    * v59.c0ri
                                dispatch = if not (v54 > 0.001) then 300 else 299
                            else
                                v58 = if dispatch < 300 then
                                    v24:Lerp(v59.c0r * AirAnim.sample("dart", "ls", v52, v53) * v59.c0ri, v54)
                                else
                                    v24
                                dispatch = 301
                            end
                        elseif dispatch < 302 then
                            v38 = v38:Lerp(v58, v36)
                            v59 = a1.rh
                            v60 = v59.c0r * AirAnim.sample("dive", "rh", v52, v53)
                                * v59.c0ri
                            dispatch = if not (v54 > 0.001) then 303 else 302
                        else
                            v58 = if dispatch < 303 then
                                v60:Lerp(v59.c0r * AirAnim.sample("dart", "rh", v52, v53) * v59.c0ri, v54)
                            else
                                v60
                            dispatch = 304
                        end
                    elseif dispatch < 307 then
                        if dispatch < 305 then
                            v43 = v43:Lerp(v58, v36)
                            v59 = a1.lh
                            v60 = v59.c0r * AirAnim.sample("dive", "lh", v52, v53)
                                * v59.c0ri
                            dispatch = if not (v54 > 0.001) then 306 else 305
                        else
                            v58 = if dispatch < 306 then
                                v60:Lerp(v59.c0r * AirAnim.sample("dart", "lh", v52, v53) * v59.c0ri, v54)
                            else
                                v60
                            dispatch = 307
                        end
                    elseif dispatch < 308 then
                        v37 = v37:Lerp(v58, v36)
                        dispatch = 308
                    elseif dispatch < 309 then
                        dispatch = if not (v15 > 0.001) then 310 else 309
                    else
                        v52 = a1.swim
                        v53 = a1.scale
                        v45 = v45:Lerp(SwimAnim.at(v52, "root", a1.rootJ, v53), v15)
                        v44 = v44:Lerp(SwimAnim.at(v52, "neck", a1.neck, v53), v15)
                        v40 = v40:Lerp(SwimAnim.at(v52, "rs", a1.rs, v53), v15)
                        v38 = v38:Lerp(SwimAnim.at(v52, "ls", a1.ls, v53), v15)
                        v43 = v43:Lerp(SwimAnim.at(v52, "rh", a1.rh, v53), v15)
                        v37 = v37:Lerp(SwimAnim.at(v52, "lh", a1.lh, v53), v15)
                        dispatch = 310
                    end
                elseif dispatch < 322 then
                    if dispatch < 316 then
                        if dispatch < 313 then
                            if dispatch < 311 then
                                v36 = a1.model
                                dispatch = if v36:GetAttribute("RigFly") == true then 312 else 311
                            else
                                v46 = not (dispatch < 312)
                                dispatch = 313
                            end
                        elseif dispatch < 314 then
                            v52 = u188[v36]
                            dispatch = if not v46 then 316 else 314
                        elseif dispatch < 315 then
                            dispatch = if v52 then 316 else 315
                        else
                            v52 = {fly = 0, dart = 0}
                            u188[v36] = v52
                            dispatch = 316
                        end
                    elseif dispatch < 319 then
                        if dispatch < 317 then
                            scale = a1.scale
                            dispatch = if not v52 then 343 else 317
                        elseif dispatch < 318 then
                            v55 = v52.fly
                            dispatch = if not v46 then 319 else 318
                        else
                            v56 = 1
                            dispatch = 320
                        end
                    elseif dispatch < 320 then
                        v56 = 0
                        dispatch = 320
                    elseif dispatch < 321 then
                        dispatch = if not v46 then 322 else 321
                    else
                        v58 = 6
                        dispatch = 323
                    end
                elseif dispatch < 328 then
                    if dispatch < 325 then
                        if dispatch < 323 then
                            v58 = 10
                            dispatch = 323
                        elseif dispatch < 324 then
                            v52.fly = v55 + (v56 - v55) * (1 - math.exp(-a2 * v58))
                            v54 = a1.root.AssemblyLinearVelocity.Magnitude
                            v56 = v52.dart
                            dispatch = if not v46 then 325 else 324
                        else
                            v58 = math.clamp((v54 - 18) / 32, 0, 1)
                            dispatch = 326
                        end
                    elseif dispatch < 326 then
                        v58 = 0
                        dispatch = 326
                    elseif dispatch < 327 then
                        v52.dart = v56 + (v58 - v56) * (1 - math.exp(-a2 * 4))
                        v54 = v52.fly
                        dispatch = if not (v54 > 0.001) then 340 else 327
                    else
                        u4612 = v5 / AirAnim.length("float") + a1.seed
                        u4620 = (v5 / AirAnim.length("dart") + a1.seed) % 1
                        dart = v52.dart

                        function v59(a1, a2)
                            -- Line: 1636
                            -- upvalues: u4612 (val), scale (val), AirAnim (upval), dart (val), u4620 (val)
                            -- types: a1: string
                            local v1 = a2.c0r * AirAnim.sample("float", a1, u4612, scale)
                                * a2.c0ri

                            if dart > 0.001 then
                                v1 = v1:Lerp(if a1 ~= "root" then a2.c0r * AirAnim.sample("dart", a1, u4620, scale) * a2.c0ri else CFrame.identity, dart)
                            end

                            return v1
                        end

                        v63 = a1.rootJ
                        v62 = v63.c0r * AirAnim.sample("float", "root", u4612, scale)
                            * v63.c0ri
                        dispatch = if not (dart > 0.001) then 329 else 328
                    end
                elseif dispatch < 331 then
                    if dispatch < 329 then
                        v62 = v62:Lerp(CFrame.identity, dart)
                        dispatch = 329
                    elseif dispatch < 330 then
                        v45 = v45:Lerp(v62, v54)
                        v63 = a1.neck
                        v62 = v63.c0r * AirAnim.sample("float", "neck", u4612, scale)
                            * v63.c0ri
                        dispatch = if not (dart > 0.001) then 331 else 330
                    else
                        v62 = v62:Lerp(v63.c0r * AirAnim.sample("dart", "neck", u4620, scale) * v63.c0ri, dart)
                        dispatch = 331
                    end
                elseif dispatch < 332 then
                    v44 = v44:Lerp(v62, v54)
                    v63 = a1.rs
                    v62 = v63.c0r * AirAnim.sample("float", "rs", u4612, scale)
                        * v63.c0ri
                    dispatch = if not (dart > 0.001) then 333 else 332
                elseif dispatch < 333 then
                    v62 = v62:Lerp(v63.c0r * AirAnim.sample("dart", "rs", u4620, scale) * v63.c0ri, dart)
                    dispatch = 333
                else
                    v40 = v40:Lerp(v62, v54)
                    v63 = a1.ls
                    v62 = v63.c0r * AirAnim.sample("float", "ls", u4612, scale)
                        * v63.c0ri
                    dispatch = if not (dart > 0.001) then 335 else 334
                end
            elseif dispatch < 357 then
                if dispatch < 345 then
                    if dispatch < 339 then
                        if dispatch < 336 then
                            if dispatch < 335 then
                                v62 = v62:Lerp(v63.c0r * AirAnim.sample("dart", "ls", u4620, scale) * v63.c0ri, dart)
                                dispatch = 335
                            else
                                v38 = v38:Lerp(v62, v54)
                                v63 = a1.rh
                                v62 = v63.c0r * AirAnim.sample("float", "rh", u4612, scale)
                                    * v63.c0ri
                                dispatch = if not (dart > 0.001) then 337 else 336
                            end
                        elseif dispatch < 337 then
                            v62 = v62:Lerp(v63.c0r * AirAnim.sample("dart", "rh", u4620, scale) * v63.c0ri, dart)
                            dispatch = 337
                        elseif dispatch < 338 then
                            v43 = v43:Lerp(v62, v54)
                            v63 = a1.lh
                            v62 = v63.c0r * AirAnim.sample("float", "lh", u4612, scale)
                                * v63.c0ri
                            dispatch = if not (dart > 0.001) then 339 else 338
                        else
                            v62 = v62:Lerp(v63.c0r * AirAnim.sample("dart", "lh", u4620, scale) * v63.c0ri, dart)
                            dispatch = 339
                        end
                    elseif dispatch < 342 then
                        if dispatch < 340 then
                            v37 = v37:Lerp(v62, v54)
                            dispatch = 340
                        else
                            dispatch = if dispatch < 341 then
                                if v46 then 343 else 341
                            else
                                if not (v52.fly < 0.001) then 343 else 342
                        end
                    elseif dispatch < 343 then
                        u188[v36] = nil
                        dispatch = 343
                    elseif dispatch < 344 then
                        v52 = v36:GetAttribute("RigAct")
                        dispatch = if v52 == "launch" then 345 else 344
                    else
                        dispatch = if v52 ~= "land" then 351 else 345
                    end
                elseif dispatch < 351 then
                    if dispatch < 348 then
                        if dispatch < 346 then
                            v46 = v36:GetAttribute("RigActAt")
                            v54 = RigAnim.length(v52)
                            dispatch = if type(v46) ~= "number" then 347 else 346
                        else
                            v55 = if dispatch < 347 then workspace:GetServerTimeNow() - v46 else (1 / 0)
                            dispatch = 348
                        end
                    elseif dispatch < 349 then
                        dispatch = if not (v55 >= 0) then 351 else 349
                    elseif dispatch < 350 then
                        dispatch = if not (v55 < v54 + 0.25) then 351 else 350
                    else
                        v46 = math.min(1, v55 / 0.25 + 0.35, (v54 + 0.25 - v55) / 0.25)
                        v56 = math.clamp(v55 / v54, 0, 1)
                        v45 = v45:Lerp(a1.rootJ.c0r * RigAnim.sample(v52, "root", v56, scale) * a1.rootJ.c0ri, v46)
                        v44 = v44:Lerp(a1.neck.c0r * RigAnim.sample(v52, "neck", v56, scale) * a1.neck.c0ri, v46)
                        v40 = v40:Lerp(a1.rs.c0r * RigAnim.sample(v52, "rs", v56, scale) * a1.rs.c0ri, v46)
                        v38 = v38:Lerp(a1.ls.c0r * RigAnim.sample(v52, "ls", v56, scale) * a1.ls.c0ri, v46)
                        v43 = v43:Lerp(a1.rh.c0r * RigAnim.sample(v52, "rh", v56, scale) * a1.rh.c0ri, v46)
                        v37 = v37:Lerp(a1.lh.c0r * RigAnim.sample(v52, "lh", v56, scale) * a1.lh.c0ri, v46)
                        dispatch = 351
                    end
                elseif dispatch < 354 then
                    if dispatch < 352 then
                        v53 = a1.guard
                        dispatch = if not (os.clock() < a1.guardUntil) then 354 else 352
                    elseif dispatch < 353 then
                        dispatch = if not (0 < a1.hum.Health) then 354 else 353
                    else
                        v54 = 1
                        dispatch = 355
                    end
                elseif dispatch < 355 then
                    v54 = 0
                    dispatch = 355
                elseif dispatch < 356 then
                    a1.guard = v53 + (v54 - v53) * (1 - math.exp(-a2 * 7))
                    v52 = a1.guard
                    dispatch = if not (v52 > 0.001) then 358 else 356
                else
                    v53 = a1.guardP
                    v54 = v52 * (1 - v17) * v18
                    v40 = v40:Lerp(v53.rs, v52)
                    v38 = v38:Lerp(v53.ls, v52)
                    v44 = v44:Lerp(v53.neck, v52 * 0.7)
                    dispatch = if not (v54 > 0.001) then 358 else 357
                end
            elseif dispatch < 369 then
                if dispatch < 363 then
                    if dispatch < 360 then
                        if dispatch < 358 then
                            v45 = v45:Lerp(v53.rootJ * CFrame.new(0, math.sin(v5 * 6.5 + a1.seed) * 0.02 * a1.scale, 0), v54)
                            v43 = v43:Lerp(v53.rh, v54)
                            v37 = v37:Lerp(v53.lh, v54)
                            dispatch = 358
                        elseif dispatch < 359 then
                            v54 = a1.carry
                            dispatch = if not a1.carrying then 360 else 359
                        else
                            v55 = 1
                            dispatch = 361
                        end
                    elseif dispatch < 361 then
                        v55 = 0
                        dispatch = 361
                    elseif dispatch < 362 then
                        a1.carry = v54 + (v55 - v54) * (1 - math.exp(-a2 * 10))
                        dispatch = if not (0.001 < a1.carry) then 363 else 362
                    else
                        v40 = v40:Lerp(CFrame.Angles(1.3, 0, -0.38), a1.carry)
                        v38 = v38:Lerp(CFrame.Angles(1.3, 0, 0.38), a1.carry)
                        dispatch = 363
                    end
                elseif dispatch < 366 then
                    if dispatch < 364 then
                        v54 = a1.bow
                        dispatch = if type(a1.held) ~= "string" then 367 else 364
                    else
                        dispatch = if dispatch < 365 then
                            if not u289[a1.held] then 367 else 365
                        else
                            if a1.carrying then 367 else 366
                    end
                elseif dispatch < 367 then
                    v55 = 1
                    dispatch = 368
                elseif dispatch < 368 then
                    v55 = 0
                    dispatch = 368
                else
                    a1.bow = v54 + (v55 - v54) * (1 - math.exp(-a2 * 8))
                    dispatch = if not (0.001 < a1.bow) then 370 else 369
                end
            elseif dispatch < 375 then
                if dispatch < 372 then
                    if dispatch < 370 then
                        v38 = v38:Lerp(u294, a1.bow * 0.8)
                        dispatch = 370
                    elseif dispatch < 371 then
                        v52 = nil
                        dispatch = if not WeaponLoco.active(a1.model, a1.held) then
                            392
                        else
                            371
                    else
                        v53 = not v3
                        dispatch = if not v53 then 387 else 372
                    end
                elseif dispatch < 373 then
                    v53 = false
                    dispatch = if not (v15 < 0.3) then 387 else 373
                elseif dispatch < 374 then
                    v53 = not sitAttr
                    dispatch = if not v53 then 387 else 374
                else
                    v53 = false
                    dispatch = if not (a1.sit < 0.05) then 387 else 375
                end
            elseif dispatch < 378 then
                if dispatch < 376 then
                    v53 = not a1.carrying
                    dispatch = if not v53 then 387 else 376
                elseif dispatch < 377 then
                    v53 = not v12
                    dispatch = if not v53 then 387 else 377
                else
                    v53 = false
                    dispatch = if not (a1.dash < 0.2) then 387 else 378
                end
            elseif dispatch < 379 then
                v53 = false
                dispatch = if a1.action ~= nil then 387 else 379
            elseif dispatch < 380 then
                v53 = false
                dispatch = if not (a1.guard < 0.2) then 387 else 380
            else
                v53 = false
                dispatch = if not (a1.stunW < 0.05) then 387 else 381
            end
        elseif dispatch < 569 then
            if dispatch < 475 then
                if dispatch < 428 then
                    if dispatch < 404 then
                        if dispatch < 392 then
                            if dispatch < 386 then
                                if dispatch < 383 then
                                    if dispatch < 382 then
                                        v53 = not a1.noStun
                                        dispatch = if not v53 then 387 else 382
                                    else
                                        v53 = false
                                        dispatch = if u188[a1.model] ~= nil then 387 else 383
                                    end
                                elseif dispatch < 384 then
                                    v53 = not v7
                                    dispatch = if not v53 then 387 else 384
                                elseif dispatch < 385 then
                                    v53 = false
                                    dispatch = if not (a1.float < 0.2) then 387 else 385
                                else
                                    v53 = false
                                    dispatch = if not (a1.dive < 0.2) then 387 else 386
                                end
                            elseif dispatch < 389 then
                                if dispatch < 387 then
                                    v53 = not a1.downed
                                    dispatch = 387
                                elseif dispatch < 388 then
                                    v52 = WeaponLoco.pre(a1.model, a1.held, v53, a2, a1.camD)
                                    dispatch = if not v52 then 392 else 388
                                else
                                    v53 = v52
                                    v54 = a1.root
                                    v55 = a1.scale
                                    v56 = (1 - v17) * v18
                                    v53.root = v54
                                    v53.k = v55
                                    v53.speed = Magnitude
                                    v53.w = v17
                                    v53.run = v16
                                    v53.idle = v56
                                    v53.ground = v18
                                    v54 = a1.phase
                                    v55 = a1.phase / 6.283185307179586
                                    v56 = a1.accel
                                    v58 = a1.turn
                                    v53.fwd = v25
                                    v53.side = v26
                                    v53.phase = v54
                                    v53.u = v55
                                    v53.accel = v56
                                    v53.turn = v58
                                    v53.up = UpVector
                                    dispatch = if a1.model == LocalPlayer.Character then 390 else 389
                                end
                            elseif dispatch < 390 then
                                v54 = false
                                dispatch = 391
                            elseif dispatch < 391 then
                                v54 = true
                                dispatch = 391
                            else
                                v55 = a1.remote
                                v53.isLocal = v54
                                v53.remote = v55
                                v54 = a1.rootJ
                                v55 = a1.neck
                                v56 = a1.rs
                                v58 = a1.ls
                                v59 = a1.rh
                                v60 = a1.lh
                                v53.jRoot = v54
                                v53.jNeck = v55
                                v53.jRs = v56
                                v53.jLs = v58
                                v53.jRh = v59
                                v53.jLh = v60
                                v53.pRoot = v45
                                v53.pNeck = v44
                                v53.pRs = v40
                                v53.pLs = v38
                                v53.pRh = v43
                                v53.pLh = v37

                                WeaponLoco.pose(v53)

                                v45 = v53.pRoot
                                v44 = v53.pNeck
                                v40 = v53.pRs
                                v38 = v53.pLs
                                v43 = v53.pRh
                                v37 = v53.pLh
                                dispatch = 392
                            end
                        elseif dispatch < 398 then
                            dispatch = if dispatch < 395 then
                                if dispatch < 393 then
                                    if not a1.ts then 437 else 393
                                else
                                    if dispatch < 394 then
                                        if v6 then 437 else 394
                                    else
                                        if a1.downed then 437 else 395
                            else
                                if dispatch < 396 then
                                    if sitAttr then 437 else 396
                                else
                                    if dispatch < 397 then
                                        if not (v15 < 0.3) then 437 else 397
                                    else
                                        if v3 then 437 else 398
                        elseif dispatch < 401 then
                            if dispatch < 399 then
                                v12 = a1.ts
                                v53 = a1.scale
                                v54 = a1.phase / 6.283185307179586
                                v12.t = v5
                                v12.dt = a2
                                v12.scale = v53
                                v12.u = v54
                                v12.walk = v17
                                v12.run = v16
                                v12.ground = v18
                                v53 = a1.rise
                                v54 = a1.guard
                                v12.fwd = v25
                                v12.side = v26
                                v12.speed = Magnitude
                                v12.rise = v53
                                v12.guard = v54
                                dispatch = if a1.action ~= nil then 400 else 399
                            else
                                v53 = not (dispatch < 400)
                                dispatch = 401
                            end
                        elseif dispatch < 402 then
                            dispatch = if a1.held ~= nil then 403 else 402
                        else
                            v54 = not (dispatch < 403)
                            dispatch = 404
                        end
                    elseif dispatch < 416 then
                        if dispatch < 410 then
                            if dispatch < 407 then
                                if dispatch < 405 then
                                    v12.busy = v53
                                    v12.armed = v54
                                    v12.root = v45
                                    v12.neck = v44
                                    v12.rs = v40
                                    v12.ls = v38
                                    v12.rh = v43
                                    v12.lh = v37
                                    v53, v54 = a1.tl.clip(a1.model, v12)
                                    dispatch = if not v53 then 437 else 405
                                else
                                    dispatch = if dispatch < 406 then
                                        if not v54 then 437 else 406
                                    else
                                        if not (v54 > 0.001) then 437 else 407
                                end
                            elseif dispatch < 408 then
                                v54 = math.min(v54, 1)
                                dispatch = if not v53.rootJ then 412 else 408
                            elseif dispatch < 409 then
                                v59 = v53.rootJ
                                v60 = a1.scale
                                dispatch = if v60 ~= 1 then 410 else 409
                            else
                                v58 = v59
                                dispatch = 411
                            end
                        elseif dispatch < 413 then
                            if dispatch < 411 then
                                v58 = v59.Rotation + v59.Position * v60
                                dispatch = 411
                            elseif dispatch < 412 then
                                v45 = v45:Lerp(v58, v54)
                                dispatch = 412
                            else
                                dispatch = if not v53.neck then 417 else 413
                            end
                        elseif dispatch < 414 then
                            v59 = v53.neck
                            v60 = a1.scale
                            dispatch = if v60 ~= 1 then 415 else 414
                        else
                            v58 = if dispatch < 415 then
                                v59
                            else
                                v59.Rotation + v59.Position * v60
                            dispatch = 416
                        end
                    elseif dispatch < 422 then
                        if dispatch < 419 then
                            if dispatch < 417 then
                                v44 = v44:Lerp(v58, v54)
                                dispatch = 417
                            elseif dispatch < 418 then
                                dispatch = if not v53.rs then 422 else 418
                            else
                                v59 = v53.rs
                                v60 = a1.scale
                                dispatch = if v60 ~= 1 then 420 else 419
                            end
                        elseif dispatch < 420 then
                            v58 = v59
                            dispatch = 421
                        elseif dispatch < 421 then
                            v58 = v59.Rotation + v59.Position * v60
                            dispatch = 421
                        else
                            v40 = v40:Lerp(v58, v54)
                            dispatch = 422
                        end
                    elseif dispatch < 425 then
                        if dispatch < 423 then
                            dispatch = if not v53.ls then 427 else 423
                        elseif dispatch < 424 then
                            v59 = v53.ls
                            v60 = a1.scale
                            dispatch = if v60 ~= 1 then 425 else 424
                        else
                            v58 = v59
                            dispatch = 426
                        end
                    elseif dispatch < 426 then
                        v58 = v59.Rotation + v59.Position * v60
                        dispatch = 426
                    elseif dispatch < 427 then
                        v38 = v38:Lerp(v58, v54)
                        dispatch = 427
                    else
                        dispatch = if not v53.rh then 432 else 428
                    end
                elseif dispatch < 451 then
                    if dispatch < 439 then
                        if dispatch < 433 then
                            if dispatch < 430 then
                                if dispatch < 429 then
                                    v59 = v53.rh
                                    v60 = a1.scale
                                    dispatch = if v60 ~= 1 then 430 else 429
                                else
                                    v58 = v59
                                    dispatch = 431
                                end
                            elseif dispatch < 431 then
                                v58 = v59.Rotation + v59.Position * v60
                                dispatch = 431
                            elseif dispatch < 432 then
                                v43 = v43:Lerp(v58, v54)
                                dispatch = 432
                            else
                                dispatch = if not v53.lh then 437 else 433
                            end
                        elseif dispatch < 436 then
                            if dispatch < 434 then
                                v59 = v53.lh
                                v60 = a1.scale
                                dispatch = if v60 ~= 1 then 435 else 434
                            else
                                v58 = if dispatch < 435 then
                                    v59
                                else
                                    v59.Rotation + v59.Position * v60
                                dispatch = 436
                            end
                        elseif dispatch < 437 then
                            v37 = v37:Lerp(v58, v54)
                            dispatch = 437
                        elseif dispatch < 438 then
                            v26 = a1.si
                            dispatch = if not v26 then 458 else 438
                        else
                            v53 = v26.at(v5 / v26.len)
                            v54 = (1 - v17) * v18
                            dispatch = if not (v54 > 0.001) then 458 else 439
                        end
                    elseif dispatch < 445 then
                        if dispatch < 442 then
                            if dispatch < 440 then
                                v59 = v53.rootJ
                                v60 = a1.scale
                                dispatch = if v60 ~= 1 then 441 else 440
                            else
                                v58 = if dispatch < 441 then
                                    v59
                                else
                                    v59.Rotation + v59.Position * v60
                                dispatch = 442
                            end
                        elseif dispatch < 443 then
                            v45 = v45:Lerp(v58, v54)
                            v59 = v53.neck
                            v60 = a1.scale
                            dispatch = if v60 ~= 1 then 444 else 443
                        else
                            v58 = if dispatch < 444 then
                                v59
                            else
                                v59.Rotation + v59.Position * v60
                            dispatch = 445
                        end
                    elseif dispatch < 448 then
                        if dispatch < 446 then
                            v44 = v44:Lerp(v58, v54)
                            v59 = v53.rs
                            v60 = a1.scale
                            dispatch = if v60 ~= 1 then 447 else 446
                        else
                            v58 = if dispatch < 447 then
                                v59
                            else
                                v59.Rotation + v59.Position * v60
                            dispatch = 448
                        end
                    elseif dispatch < 449 then
                        v40 = v40:Lerp(v58, v54)
                        v59 = v53.ls
                        v60 = a1.scale
                        dispatch = if v60 ~= 1 then 450 else 449
                    else
                        v58 = if dispatch < 450 then
                            v59
                        else
                            v59.Rotation + v59.Position * v60
                        dispatch = 451
                    end
                elseif dispatch < 463 then
                    if dispatch < 457 then
                        if dispatch < 454 then
                            if dispatch < 452 then
                                v38 = v38:Lerp(v58, v54)
                                v59 = v53.rh
                                v60 = a1.scale
                                dispatch = if v60 ~= 1 then 453 else 452
                            else
                                v58 = if dispatch < 453 then
                                    v59
                                else
                                    v59.Rotation + v59.Position * v60
                                dispatch = 454
                            end
                        elseif dispatch < 455 then
                            v43 = v43:Lerp(v58, v54)
                            v59 = v53.lh
                            v60 = a1.scale
                            dispatch = if v60 ~= 1 then 456 else 455
                        else
                            v58 = if dispatch < 456 then
                                v59
                            else
                                v59.Rotation + v59.Position * v60
                            dispatch = 457
                        end
                    elseif dispatch < 460 then
                        if dispatch < 458 then
                            v37 = v37:Lerp(v58, v54)
                            dispatch = 458
                        elseif dispatch < 459 then
                            v26 = a1.mixAt
                            dispatch = if not v26 then 464 else 459
                        else
                            v53 = a1.mixFrom
                            v54 = (os.clock() - v26) / 0.38
                            dispatch = if v54 >= 1 then 462 else 460
                        end
                    elseif dispatch < 461 then
                        dispatch = if not v53[6] then 462 else 461
                    elseif dispatch < 462 then
                        dispatch = if not v6 then 463 else 462
                    else
                        a1.mixAt = nil
                        dispatch = 464
                    end
                elseif dispatch < 469 then
                    if dispatch < 466 then
                        if dispatch < 464 then
                            v54 = v54 * v54 * (3 - 2 * v54)
                            v45 = v53[1]:Lerp(v45, v54)
                            v44 = v53[2]:Lerp(v44, v54)
                            v40 = v53[3]:Lerp(v40, v54)
                            v38 = v53[4]:Lerp(v38, v54)
                            v43 = v53[5]:Lerp(v43, v54)
                            v37 = v53[6]:Lerp(v37, v54)
                            dispatch = 464
                        elseif dispatch < 465 then
                            v26 = false
                            dispatch = if type(sitAttr) ~= "string" then 466 else 465
                        else
                            a1.sitKind = sitAttr
                            dispatch = 466
                        end
                    elseif dispatch < 467 then
                        v54 = a1.sit
                        dispatch = if not sitAttr then 468 else 467
                    else
                        v55 = if dispatch < 468 then 1 else 0
                        dispatch = 469
                    end
                elseif dispatch < 472 then
                    if dispatch < 470 then
                        a1.sit = v54 + (v55 - v54) * (1 - math.exp(-a2 * 8))
                        v25 = a1.sit
                        dispatch = if not (v25 > 0.001) then 486 else 470
                    elseif dispatch < 471 then
                        v7 = (math.sin(v5 * 1.6 + a1.seed) + 1) * 0.5
                        dispatch = if a1.sitKind ~= "ship" then 481 else 471
                    else
                        v78 = a1.model:GetAttribute("ShipRecline") or 0
                        dispatch = if not a1.pilot then 473 else 472
                    end
                elseif dispatch < 473 then
                    v53 = 0.04
                    dispatch = 474
                elseif dispatch < 474 then
                    v53 = 0.14
                    dispatch = 474
                else
                    v45 = v45:Lerp(CFrame.Angles(v53 + v7 * 0.01, 0, 0), v25)
                    v56 = CFrame.Angles
                    v59 = -v53 * 0.8
                    dispatch = if not a1.pilot then 476 else 475
                end
            elseif dispatch < 522 then
                if dispatch < 498 then
                    if dispatch < 486 then
                        if dispatch < 480 then
                            if dispatch < 477 then
                                v60 = if dispatch < 476 then 0.06 else 0
                                dispatch = 477
                            elseif dispatch < 478 then
                                v56 = v56(v59 - v60, 0, 0)
                                v44 = v44:Lerp(v56, v25)
                                dispatch = if not a1.pilot then 479 else 478
                            else
                                if dispatch < 479 then
                                    v54 = (v7 - 0.5) * 0.03
                                    v40 = v40:Lerp(CFrame.Angles(1.22 - 0.85 * v78 + v54, 0, -0.14), v25)
                                    v38 = v38:Lerp(CFrame.Angles(1.22 - 0.85 * v78 - v54, 0, 0.14), v25)
                                else
                                    v40 = v40:Lerp(CFrame.Angles(0.6 - 0.3 * v78, 0, -0.26), v25)
                                    v38 = v38:Lerp(CFrame.Angles(0.6 - 0.3 * v78, 0, 0.26), v25)
                                end

                                dispatch = 480
                            end
                        elseif dispatch < 483 then
                            if dispatch < 481 then
                                v43 = v43:Lerp(CFrame.Angles(1.5707963267948966 - v53 - 0.55 * v78, 0, 0.06), v25)
                                v37 = v37:Lerp(CFrame.Angles(1.5707963267948966 - v53 - 0.55 * v78, 0, -0.06), v25)
                                dispatch = 486
                            elseif dispatch < 482 then
                                dispatch = if a1.sitKind ~= "harness" then 483 else 482
                            else
                                v53, v54 = Mechs.harness(a1.model)
                                v55 = (v7 - 0.5) * 0.03
                                v56 = math.sin(v5 * 9) * 0.55 * v54
                                v45 = v45:Lerp(CFrame.Angles(v7 * 0.015 * v53, 0, 0), v25)
                                v44 = v44:Lerp(CFrame.Angles(0.55 * v53, 0, 0), v25)
                                v40 = v40:Lerp(CFrame.Angles(3.0915926535897933 * v53 + v55 - v56 * (1 - v53), 0, -0.06 * v53), v25)
                                v38 = v38:Lerp(CFrame.Angles(3.0915926535897933 * v53 - v55 + v56 * (1 - v53), 0, 0.06 * v53), v25)
                                v43 = v43:Lerp(CFrame.Angles(v56, 0, 0.02), v25)
                                v37 = v37:Lerp(CFrame.Angles(-v56, 0, -0.02), v25)
                                dispatch = 486
                            end
                        elseif dispatch < 484 then
                            dispatch = if a1.sitKind ~= "bed" then 485 else 484
                        else
                            if dispatch < 485 then
                                v45 = v45:Lerp(CFrame.new(0, 0, -0.04 * v7 * a1.scale), v25)
                                v44 = v44:Lerp(CFrame.Angles(v7 * 0.02 + -0.12, 0, 0), v25)
                                v40 = v40:Lerp(CFrame.Angles(0.03, 0, 0.06), v25)
                                v38 = v38:Lerp(CFrame.Angles(0.03, 0, -0.06), v25)
                                v43 = v43:Lerp(CFrame.Angles(0, 0, 0.03), v25)
                                v37 = v37:Lerp(CFrame.Angles(0, 0, -0.03), v25)
                            else
                                v45 = v45:Lerp(CFrame.Angles(v7 * 0.01 + 0.12, 0, 0), v25)
                                v44 = v44:Lerp(CFrame.Angles(-0.096, 0, 0), v25)
                                v40 = v40:Lerp(CFrame.Angles(0.62, 0, -0.28), v25)
                                v38 = v38:Lerp(CFrame.Angles(0.62, 0, 0.28), v25)
                                v43 = v43:Lerp(CFrame.Angles(1.4507963267948965, 0, 0.04), v25)
                                v37 = v37:Lerp(CFrame.Angles(1.4507963267948965, 0, -0.04), v25)
                            end

                            dispatch = 486
                        end
                    elseif dispatch < 492 then
                        if dispatch < 489 then
                            if dispatch < 487 then
                                v25 = a1.action
                                v53 = 1
                                v54 = 0

                                if not v25 then
                                    v1, v2, v13 = a1, a2, a3
                                    dispatch = 674
                                else
                                    dispatch = 487
                                end
                            elseif dispatch < 488 then
                                v55 = (workspace:GetServerTimeNow()) - v25.t0
                                v56 = v25.stopAt
                                dispatch = if not v56 then 494 else 488
                            else
                                v58 = v56 - v25.t0
                                dispatch = if not (v55 < v58) then 490 else 489
                            end
                        elseif dispatch < 490 then
                            v59 = v55
                            dispatch = 493
                        elseif dispatch < 491 then
                            dispatch = if not (v55 < v58 + v25.stopLen) then 492 else 491
                        else
                            v59 = v58
                            dispatch = 493
                        end
                    elseif dispatch < 495 then
                        if dispatch < 493 then
                            v59 = v55 - v25.stopLen
                            dispatch = 493
                        elseif dispatch < 494 then
                            v55 = v59 - (v25.stopBase or 0)
                            dispatch = 494
                        else
                            v56 = v25.def
                            v58 = 1
                            dispatch = if not v56.human then 498 else 495
                        end
                    elseif dispatch < 496 then
                        dispatch = if v25.cut then 498 else 496
                    elseif dispatch < 497 then
                        dispatch = if a1.model:GetAttribute("Transforming") ~= nil then 498 else 497
                    else
                        v25.cut = os.clock()
                        dispatch = 498
                    end
                elseif dispatch < 510 then
                    if dispatch < 504 then
                        if dispatch < 501 then
                            if dispatch < 499 then
                                dispatch = if not v56.still then 504 else 499
                            elseif dispatch < 500 then
                                v59 = a1.root.Position
                                dispatch = if v25.at then 501 else 500
                            else
                                v25.at = v59
                                dispatch = 501
                            end
                        elseif dispatch < 502 then
                            dispatch = if v25.cut then 504 else 502
                        elseif dispatch < 503 then
                            dispatch = if not (v56.still < (v59 - v25.at).Magnitude) then
                                504
                            else
                                503
                        else
                            v25.cut = os.clock()
                            dispatch = 504
                        end
                    elseif not (dispatch < 507) then
                        dispatch = if dispatch < 508 then
                            if not v56.hold then 515 else 508
                        else
                            if dispatch < 509 then
                                if v25.cut then 515 else 509
                            else
                                if a1.carrying then 514 else 510
                    elseif dispatch < 505 then
                        dispatch = if not v56.hold then 507 else 505
                    elseif dispatch < 506 then
                        dispatch = if not (v55 <= 0.3) then 507 else 506
                    else
                        v25.held = a1.held
                        dispatch = 515
                    end
                elseif dispatch < 516 then
                    if dispatch < 513 then
                        dispatch = if dispatch < 511 then
                            if a1.held ~= v25.held then 514 else 511
                        else
                            if dispatch < 512 then
                                if a1.model ~= LocalPlayer.Character then 515 else 512
                            else
                                if LocalPlayer:GetAttribute("Aiming") == true then 515 else 513
                    elseif dispatch < 514 then
                        dispatch = if LocalPlayer:GetAttribute("Blocking") == true then 515 else 514
                    elseif dispatch < 515 then
                        v25.cut = os.clock()
                        dispatch = 515
                    else
                        dispatch = if not v25.cut then 517 else 516
                    end
                elseif dispatch < 519 then
                    if dispatch < 517 then
                        v58 = 1 - (os.clock() - v25.cut) / 0.2
                        dispatch = 517
                    else
                        dispatch = if dispatch < 518 then
                            if v56.duration <= v55 then 520 else 518
                        else
                            if v55 < -0.5 then 520 else 519
                    end
                elseif dispatch < 520 then
                    dispatch = if not (v58 <= 0) then 521 else 520
                elseif dispatch < 521 then
                    a1.action = nil
                    v1, v2, v13 = a1, a2, a3
                    dispatch = 674
                elseif not (v55 >= 0) then
                    v1, v2, v13 = a1, a2, a3
                    dispatch = 674
                else
                    dispatch = 522
                end
            elseif dispatch < 545 then
                if dispatch < 533 then
                    if dispatch < 527 then
                        if dispatch < 524 then
                            dispatch = if dispatch < 523 then
                                if not v56.sfxAt then 535 else 523
                            else
                                if v25.sfx then 535 else 524
                        elseif dispatch < 525 then
                            dispatch = if not (v56.sfxAt <= v55) then 535 else 525
                        elseif dispatch < 526 then
                            v25.sfx = true
                            dispatch = if v56 == AnimActions.BowShoot then 527 else 526
                        else
                            v59 = false
                            dispatch = 528
                        end
                    elseif dispatch < 530 then
                        if dispatch < 528 then
                            v59 = true
                            dispatch = 528
                        else
                            dispatch = if dispatch < 529 then
                                if not a3 then 532 else 529
                            else
                                if not v59 then 532 else 530
                        end
                    elseif dispatch < 531 then
                        dispatch = if not (v55 < v56.sfxAt + 0.15) then 532 else 531
                    elseif dispatch < 532 then
                        Sfx.at(Sfx.BowRelease, a1.root.Position)

                        dispatch = 535
                    else
                        dispatch = if not a3 then 535 else 533
                    end
                elseif dispatch < 539 then
                    if dispatch < 536 then
                        if dispatch < 534 then
                            dispatch = if not (v55 < v56.sfxAt + 0.15) then 535 else 534
                        elseif dispatch < 535 then
                            v60 = Combat.Sfx.swing
                            v61 = a1.swings[a1.swingI]
                            a1.swingI = 3 - a1.swingI
                            v62 = Sfx.pick(v60)
                            v61.SoundId = "rbxassetid://" .. v62

                            Sfx.varyOn(v61, v62, 1, 0.35 * (Combat.Sfx.swingVol[v62] or 1))
                            v61:Play()

                            dispatch = 535
                        else
                            v59 = v25.born
                            dispatch = if not v59 then 537 else 536
                        end
                    elseif dispatch < 537 then
                        v63 = math.min(v55, (os.clock()) - v59)
                        dispatch = 538
                    elseif dispatch < 538 then
                        v63 = v55
                        dispatch = 538
                    else
                        v60 = math.min(1, v63 / v56.fadeIn)
                        v59 = math.min(1, (v56.duration - v55) / v56.fadeOut)
                        v60 = v60 * v60 * (3 - v60 * 2)
                        v59 = v59 * v59 * (3 - v59 * 2)
                        dispatch = if not (v58 < 1) then 540 else 539
                    end
                elseif dispatch < 542 then
                    if dispatch < 540 then
                        v59 = math.min(v59, v58 * v58 * (3 - v58 * 2))
                        dispatch = 540
                    elseif dispatch < 541 then
                        dispatch = if not v56.noLook then 542 else 541
                    else
                        v54 = math.min(v60, v59)
                        dispatch = 542
                    end
                elseif dispatch < 543 then
                    v61 = v56.pose(v55, v55 / v56.duration)
                    v62 = v56.rig
                    dispatch = if not v62 then 544 else 543
                elseif dispatch < 544 then
                    v62(a1.model, a1.scale, v55)

                    dispatch = 544
                else
                    dispatch = if v56 ~= AnimActions.BruteSlam then 546 else 545
                end
            elseif dispatch < 557 then
                if dispatch < 551 then
                    if dispatch < 548 then
                        if dispatch < 546 then
                            bruteHold(a1, v55)

                            dispatch = 546
                        elseif dispatch < 547 then
                            v53 = v61.hold or 1
                            dispatch = if not v61.grip then 550 else 547
                        else
                            v62 = u781[a1.model]
                            dispatch = if v62 then 549 else 548
                        end
                    elseif dispatch < 549 then
                        v62 = {g = 0, w = 0, t = 0}
                        u781[a1.model] = v62
                        dispatch = 549
                    elseif dispatch < 550 then
                        v63 = v61.grip
                        v64 = math.min(v60, v59)
                        v65 = os.clock()
                        v62.g = v63
                        v62.w = v64
                        v62.t = v65
                        v26 = true
                        dispatch = 550
                    else
                        v63 = v25.from
                        dispatch = if v63 then 552 else 551
                    end
                elseif dispatch < 554 then
                    if dispatch < 552 then
                        v63 = a1.last
                        dispatch = 552
                    elseif dispatch < 553 then
                        dispatch = if not v61.legsIdle then 554 else 553
                    else
                        v64 = (1 - v17) * v18
                        dispatch = 555
                    end
                elseif dispatch < 555 then
                    v64 = 1
                    dispatch = 555
                elseif dispatch < 556 then
                    v65 = a1.scale
                    v66 = v61.rootJ
                    dispatch = if not v6 then 560 else 556
                else
                    dispatch = if not v61.legsIdle then 560 else 557
                end
            elseif dispatch < 563 then
                if dispatch < 560 then
                    if dispatch < 558 then
                        dispatch = if not v66 then 560 else 558
                    elseif dispatch < 559 then
                        dispatch = if not (v64 < 1) then 560 else 559
                    else
                        v67 = v66.Position
                        v66 = v66 - v67
                            + Vector3.new(v67.X * v64, v67.Y * v64, v67.Z * v64)
                        dispatch = 560
                    end
                elseif dispatch < 561 then
                    v67 = v45
                    dispatch = if not v66 then 563 else 561
                elseif dispatch < 562 then
                    dispatch = if v65 == 1 then 563 else 562
                else
                    v69 = v66.Rotation + v66.Position * v65
                    dispatch = 564
                end
            elseif dispatch < 566 then
                if dispatch < 564 then
                    v69 = v66
                    dispatch = 564
                elseif dispatch < 565 then
                    v70 = v63[1]
                    dispatch = if not v69 then 566 else 565
                else
                    dispatch = 567
                end
            elseif dispatch < 567 then
                v45 = v67
                dispatch = 574
            else
                dispatch = if dispatch < 568 then
                    if not v70 then 570 else 568
                else
                    if not (v60 < 1) then 570 else 569
            end
        elseif dispatch < 682 then
            if dispatch < 616 then
                if dispatch < 592 then
                    if dispatch < 580 then
                        if dispatch < 574 then
                            if dispatch < 571 then
                                v73 = if dispatch < 570 then v70 else v67
                                dispatch = 571
                            elseif dispatch < 572 then
                                v74 = v73:Lerp(v69, v60)
                                v73 = v59 * 1
                                dispatch = if not (v73 < 1) then 573 else 572
                            else
                                v45 = if dispatch < 573 then v67:Lerp(v74, v73) else v74
                                dispatch = 574
                            end
                        elseif dispatch < 577 then
                            if dispatch < 575 then
                                v67 = v44
                                v70 = v61.neck
                                dispatch = if not v70 then 577 else 575
                            elseif dispatch < 576 then
                                dispatch = if v65 == 1 then 577 else 576
                            else
                                v69 = v70.Rotation + v70.Position * v65
                                dispatch = 578
                            end
                        elseif dispatch < 578 then
                            v69 = v70
                            dispatch = 578
                        elseif dispatch < 579 then
                            v70 = v63[2]
                            dispatch = if not v69 then 580 else 579
                        else
                            dispatch = 581
                        end
                    elseif dispatch < 586 then
                        if dispatch < 583 then
                            if dispatch < 581 then
                                v44 = v67
                                dispatch = 588
                            else
                                dispatch = if dispatch < 582 then
                                    if not v70 then 584 else 582
                                else
                                    if not (v60 < 1) then 584 else 583
                            end
                        elseif dispatch < 584 then
                            v66 = v70
                            dispatch = 585
                        elseif dispatch < 585 then
                            v66 = v67
                            dispatch = 585
                        else
                            v73 = v66:Lerp(v69, v60)
                            v66 = v59 * 1
                            dispatch = if not (v66 < 1) then 587 else 586
                        end
                    elseif dispatch < 589 then
                        if dispatch < 587 then
                            v44 = v67:Lerp(v73, v66)
                            dispatch = 588
                        elseif dispatch < 588 then
                            v44 = v73
                            dispatch = 588
                        else
                            v67 = v40
                            v70 = v61.rs
                            dispatch = if not v70 then 591 else 589
                        end
                    elseif dispatch < 590 then
                        dispatch = if v65 == 1 then 591 else 590
                    else
                        v69 = if dispatch < 591 then
                            v70.Rotation + v70.Position * v65
                        else
                            v70
                        dispatch = 592
                    end
                elseif dispatch < 604 then
                    if dispatch < 598 then
                        if dispatch < 595 then
                            if dispatch < 593 then
                                v70 = v63[3]
                                dispatch = if not v69 then 594 else 593
                            elseif dispatch < 594 then
                                dispatch = 595
                            else
                                v40 = v67
                                dispatch = 602
                            end
                        elseif dispatch < 596 then
                            dispatch = if not v70 then 598 else 596
                        elseif dispatch < 597 then
                            dispatch = if not (v60 < 1) then 598 else 597
                        else
                            v73 = v70
                            dispatch = 599
                        end
                    elseif dispatch < 601 then
                        if dispatch < 599 then
                            v73 = v67
                            dispatch = 599
                        elseif dispatch < 600 then
                            v74 = v73:Lerp(v69, v60)
                            v73 = v59 * 1
                            dispatch = if not (v73 < 1) then 601 else 600
                        else
                            v40 = v67:Lerp(v74, v73)
                            dispatch = 602
                        end
                    elseif dispatch < 602 then
                        v40 = v74
                        dispatch = 602
                    elseif dispatch < 603 then
                        v67 = v38
                        v70 = v61.ls
                        dispatch = if not v70 then 605 else 603
                    else
                        dispatch = if v65 == 1 then 605 else 604
                    end
                elseif dispatch < 610 then
                    if dispatch < 607 then
                        if dispatch < 605 then
                            v69 = v70.Rotation + v70.Position * v65
                            dispatch = 606
                        elseif dispatch < 606 then
                            v69 = v70
                            dispatch = 606
                        else
                            v70 = v63[4]
                            dispatch = if not v69 then 608 else 607
                        end
                    elseif dispatch < 608 then
                        dispatch = 609
                    elseif dispatch < 609 then
                        v38 = v67
                        dispatch = 616
                    else
                        dispatch = if not v70 then 612 else 610
                    end
                elseif dispatch < 613 then
                    if dispatch < 611 then
                        dispatch = if not (v60 < 1) then 612 else 611
                    else
                        v73 = if dispatch < 612 then v70 else v67
                        dispatch = 613
                    end
                elseif dispatch < 614 then
                    v74 = v73:Lerp(v69, v60)
                    v73 = v59 * 1
                    dispatch = if not (v73 < 1) then 615 else 614
                else
                    v38 = if dispatch < 615 then v67:Lerp(v74, v73) else v74
                    dispatch = 616
                end
            elseif dispatch < 639 then
                if dispatch < 627 then
                    if dispatch < 621 then
                        if dispatch < 618 then
                            dispatch = if dispatch < 617 then
                                if not v61.legsIdle then 622 else 617
                            else
                                if not v61.rootJ then 622 else 618
                        elseif dispatch < 619 then
                            dispatch = if not (v64 < 1) then 622 else 619
                        elseif dispatch < 620 then
                            _, v69 = v61.rootJ:ToEulerAnglesYXZ()
                            dispatch = if not v61.turn then 621 else 620
                        else
                            v69 = (v69 - v61.turn + 3.141592653589793) % 6.283185307179586
                                - 3.141592653589793
                            dispatch = 621
                        end
                    elseif dispatch < 624 then
                        if dispatch < 622 then
                            v67 = CFrame.Angles(0, -v69 * math.min(v60, v59) * (1 - v64), 0)
                            v43 = v67 * v43
                            v37 = v67 * v37
                            dispatch = 622
                        elseif dispatch < 623 then
                            v67 = v43
                            v70 = v61.rh
                            dispatch = if not v70 then 625 else 623
                        else
                            dispatch = if v65 == 1 then 625 else 624
                        end
                    elseif dispatch < 625 then
                        v69 = v70.Rotation + v70.Position * v65
                        dispatch = 626
                    elseif dispatch < 626 then
                        v69 = v70
                        dispatch = 626
                    else
                        v70 = v63[5]
                        dispatch = if not v69 then 628 else 627
                    end
                elseif dispatch < 633 then
                    if dispatch < 630 then
                        if dispatch < 628 then
                            dispatch = if not (v64 <= 0) then 629 else 628
                        elseif dispatch < 629 then
                            v43 = v67
                            dispatch = 636
                        else
                            dispatch = if not v70 then 632 else 630
                        end
                    elseif dispatch < 631 then
                        dispatch = if not (v60 < 1) then 632 else 631
                    else
                        v73 = if dispatch < 632 then v70 else v67
                        dispatch = 633
                    end
                elseif dispatch < 636 then
                    if dispatch < 634 then
                        v74 = v73:Lerp(v69, v60)
                        v73 = v59 * v64
                        dispatch = if not (v73 < 1) then 635 else 634
                    else
                        v43 = if dispatch < 635 then v67:Lerp(v74, v73) else v74
                        dispatch = 636
                    end
                elseif dispatch < 637 then
                    v67 = v37
                    v70 = v61.lh
                    dispatch = if not v70 then 639 else 637
                elseif dispatch < 638 then
                    dispatch = if v65 == 1 then 639 else 638
                else
                    v69 = v70.Rotation + v70.Position * v65
                    dispatch = 640
                end
            elseif dispatch < 651 then
                if dispatch < 645 then
                    if dispatch < 642 then
                        if dispatch < 640 then
                            v69 = v70
                            dispatch = 640
                        elseif dispatch < 641 then
                            v70 = v63[6]
                            dispatch = if not v69 then 642 else 641
                        else
                            dispatch = if not (v64 <= 0) then 643 else 642
                        end
                    elseif dispatch < 643 then
                        v37 = v67
                        dispatch = 650
                    else
                        dispatch = if dispatch < 644 then
                            if not v70 then 646 else 644
                        else
                            if not (v60 < 1) then 646 else 645
                    end
                elseif dispatch < 648 then
                    if dispatch < 646 then
                        v73 = v70
                        dispatch = 647
                    elseif dispatch < 647 then
                        v73 = v67
                        dispatch = 647
                    else
                        v74 = v73:Lerp(v69, v60)
                        v73 = v59 * v64
                        dispatch = if not (v73 < 1) then 649 else 648
                    end
                elseif dispatch < 649 then
                    v37 = v67:Lerp(v74, v73)
                    dispatch = 650
                elseif dispatch < 650 then
                    v37 = v74
                    dispatch = 650
                else
                    dispatch = if not u399 then 672 else 651
                end
            elseif dispatch < 676 then
                if dispatch < 673 then
                    if dispatch < 671 then
                        v67 = a1.bx
                        v69 = v61.bx
                        v70 = u417
                        v71 = nil
                        v72 = nil
                        local dispatchExit4 = nil
                        v1, v2, v13 = a1, a2, a3

                        for i12, i13 in v70, v71, v72 do
                            local dispatch5 = 652

                            while true do
                                if dispatch5 < 661 then
                                    if dispatch5 < 656 then
                                        if dispatch5 < 654 then
                                            if dispatch5 < 653 then
                                                dispatch5 = if not v69 then 654 else 653
                                            else
                                                v63 = v69[i13]
                                                dispatch5 = 655
                                            end
                                        elseif dispatch5 < 655 then
                                            v63 = v61[KEYS[i13]]
                                            dispatch5 = 655
                                        elseif not v63 then
                                            break
                                        else
                                            dispatch5 = 656
                                        end
                                    elseif dispatch5 < 658 then
                                        if dispatch5 < 657 then
                                            v76 = v67[i13]
                                            dispatch5 = if not v63 then 659 else 657
                                        else
                                            dispatch5 = if v65 == 1 then 659 else 658
                                        end
                                    elseif dispatch5 < 659 then
                                        v77 = v63.Rotation + v63.Position * v65
                                        dispatch5 = 660
                                    elseif dispatch5 < 660 then
                                        v77 = v63
                                        dispatch5 = 660
                                    else
                                        dispatch5 = if not u429[i13] then 662 else 661
                                    end
                                elseif dispatch5 < 665 then
                                    if not (dispatch5 < 663) then
                                        dispatch5 = if dispatch5 < 664 then
                                            if not v77 then 665 else 664
                                        else
                                            if not (v79 <= 0) then 666 else 665
                                    else
                                        v79 = if dispatch5 < 662 then v64 else 1
                                        dispatch5 = 663
                                    end
                                elseif dispatch5 < 667 then
                                    if dispatch5 < 666 then
                                        v75 = v76
                                        dispatch5 = 669
                                    else
                                        v81 = v76:Lerp(v77, v60)
                                        v80 = v59 * v79
                                        dispatch5 = if not (v80 < 1) then 668 else 667
                                    end
                                else
                                    if dispatch5 < 668 then
                                        v75 = v76:Lerp(v81, v80)
                                    else
                                        if not (dispatch5 < 669) then
                                            v67[i13] = v75
                                            break
                                        end

                                        v75 = v81
                                    end

                                    dispatch5 = 669
                                end
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 671
                    elseif dispatch < 672 then
                        dispatch = 674
                    elseif not u400 then
                        v1, v2, v13 = a1, a2, a3
                        dispatch = 674
                    else
                        dispatch = 673
                    end
                elseif dispatch < 674 then
                    u400.mod.action(u400, v61, v65, v60, v59, v64, mix, scOpt)

                    v1, v2, v13 = a1, a2, a3
                    dispatch = 674
                elseif dispatch < 675 then
                    dispatch = if not ((-1 / 0) < v1.stunAt) then 707 else 675
                else
                    v25 = workspace:GetServerTimeNow()
                    dispatch = if v25 < v1.stunUntil then 677 else 676
                end
            elseif dispatch < 679 then
                if dispatch < 677 then
                    v6 = false
                    dispatch = 678
                elseif dispatch < 678 then
                    v6 = true
                    dispatch = 678
                else
                    dispatch = if v1.noStun then 680 else 679
                end
            elseif dispatch < 680 then
                dispatch = if not sitAttr then 681 else 680
            elseif dispatch < 681 then
                v1.stunW = 0
                v1.stunAt = (-1 / 0)
                dispatch = 695
            else
                v55 = false
                dispatch = if v1.action == nil then 685 else 682
            end
        elseif dispatch < 729 then
            if dispatch < 705 then
                if dispatch < 693 then
                    if dispatch < 687 then
                        if dispatch < 684 then
                            if dispatch < 683 then
                                dispatch = if v1.action.def.overStun == true then 684 else 683
                            else
                                v55 = false
                                dispatch = 685
                            end
                        elseif dispatch < 685 then
                            v55 = true
                            dispatch = 685
                        elseif dispatch < 686 then
                            v58 = v1.stunW
                            dispatch = if not v6 then 688 else 686
                        else
                            dispatch = if v55 then 688 else 687
                        end
                    elseif dispatch < 690 then
                        if dispatch < 688 then
                            v59 = 1
                            dispatch = 689
                        elseif dispatch < 689 then
                            v59 = 0
                            dispatch = 689
                        else
                            dispatch = if not v6 then 691 else 690
                        end
                    elseif dispatch < 691 then
                        v60 = 40
                        dispatch = 692
                    elseif dispatch < 692 then
                        v60 = 9
                        dispatch = 692
                    else
                        v1.stunW = v58 + (v59 - v58) * (1 - math.exp(-v2 * v60))
                        dispatch = if v6 then 695 else 693
                    end
                elseif dispatch < 699 then
                    if dispatch < 696 then
                        if dispatch < 694 then
                            dispatch = if not (v1.stunW < 0.01) then 695 else 694
                        elseif dispatch < 695 then
                            v1.stunW = 0
                            v1.stunAt = (-1 / 0)
                            dispatch = 695
                        else
                            v6 = v1.stunW
                            dispatch = if not (v6 > 0) then 707 else 696
                        end
                    elseif dispatch < 697 then
                        v55 = v1.stunV
                        Stun.params(v25 - v1.stunAt, v1.stunVar, v1.stunFB, v1.stunLR, v1.stunFrom, v55, v25 + v1.seed)

                        v56, v58, v59, v60, v61, v62 = Stun.pose(v55)
                        v55 = v1.scale
                        v63 = v6 * v18 * (1 - math.min(v15, 1))
                        dispatch = if v55 ~= 1 then 698 else 697
                    else
                        v66 = if dispatch < 698 then
                            v56
                        else
                            v56.Rotation + v56.Position * v55
                        dispatch = 699
                    end
                elseif dispatch < 702 then
                    if dispatch < 700 then
                        v45 = v45:Lerp(v66, v6)
                        v44 = v44:Lerp(v58, v6)
                        v40 = v40:Lerp(v59, v6)
                        v38 = v38:Lerp(v60, v6)
                        dispatch = if not (v63 > 0.001) then 707 else 700
                    elseif dispatch < 701 then
                        dispatch = if v55 ~= 1 then 702 else 701
                    else
                        v66 = v61
                        dispatch = 703
                    end
                elseif dispatch < 703 then
                    v66 = v61.Rotation + v61.Position * v55
                    dispatch = 703
                elseif dispatch < 704 then
                    v43 = v43:Lerp(v66, v63)
                    dispatch = if v55 ~= 1 then 705 else 704
                else
                    v66 = v62
                    dispatch = 706
                end
            elseif dispatch < 717 then
                if dispatch < 711 then
                    if dispatch < 708 then
                        if dispatch < 706 then
                            v66 = v62.Rotation + v62.Position * v55
                            dispatch = 706
                        elseif dispatch < 707 then
                            v37 = v37:Lerp(v66, v63)
                            dispatch = 707
                        else
                            v9 = v1.hold * v53
                            dispatch = if not u399 then 710 else 708
                        end
                    elseif dispatch < 709 then
                        dispatch = if not (v9 > 0.001) then 710 else 709
                    elseif dispatch < 710 then
                        v53 = BruteCarryAnim.hold(v1.load / v1.scale)
                        v55 = v1.bx
                        v55[INDEX.rc] = (v55[INDEX.rc]:Lerp(v53[1], v9))
                        v40 = v40:Lerp(v53[2], v9)
                        v55[INDEX.re] = (v55[INDEX.re]:Lerp(v53[3], v9))
                        v55[INDEX.rw] = (v55[INDEX.rw]:Lerp(v53[4], v9))
                        dispatch = 710
                    else
                        v56 = v1.lookMY
                        v1.lookMY = v56 + (v1.lookYT - v56) * (1 - math.exp(-v2 * 3.2))
                        v56 = v1.lookMP
                        v1.lookMP = v56 + (v1.lookPT - v56) * (1 - math.exp(-v2 * 3.2))
                        v56 = v1.lookY
                        v1.lookY = v56 + (v1.lookMY - v56) * (1 - math.exp(-v2 * 3.2))
                        v56 = v1.lookP
                        v1.lookP = v56 + (v1.lookMP - v56) * (1 - math.exp(-v2 * 3.2))
                        dispatch = if v1.sitKind == "bed" then 712 else 711
                    end
                elseif dispatch < 714 then
                    if dispatch < 712 then
                        dispatch = if v1.sitKind ~= "harness" then 713 else 712
                    else
                        v56 = if dispatch < 713 then 1 - v1.sit else 1
                        dispatch = 714
                    end
                elseif dispatch < 715 then
                    v9 = v56 * (1 - v1.stunW * 0.75) * (1 - v54)
                    dispatch = if not (0.01
                        < v9 * ((math.abs(v1.lookY)) + math.abs(v1.lookP))) then
                        716
                    else
                        715
                elseif dispatch < 716 then
                    v44 = CFrame.Angles(0, v1.lookY * v9, 0) * v44
                        * CFrame.Angles(v1.lookP * v9, 0, 0)
                    dispatch = 716
                else
                    dispatch = if not (0.001 < (math.abs(v1.lag))) then 718 else 717
                end
            elseif dispatch < 723 then
                if dispatch < 720 then
                    if dispatch < 718 then
                        v45 = CFrame.Angles(0, v1.lag, 0) * v45
                        v44 = CFrame.Angles(0, v1.lag * -0.5, 0) * v44
                        dispatch = 718
                    elseif dispatch < 719 then
                        dispatch = if not (v1.step < -0.001) then 720 else 719
                    else
                        v45 = CFrame.new(0, v1.step, 0) * v45
                        dispatch = 720
                    end
                elseif dispatch < 721 then
                    v55, v56, v58, v59, v60, v61 = IK.apply(v1, v2, v15, v45, v44, v40, v38, v43, v37)
                    v45 = v55
                    v44 = v56
                    v40 = v58
                    v38 = v59
                    v43 = v60
                    v37 = v61
                    v54 = v1.last
                    v54[1] = v45
                    v54[2] = v44
                    v54[3] = v40
                    v54[4] = v38
                    v54[5] = v43
                    v54[6] = v37
                    v54 = v1.jitUntil
                    dispatch = if not v54 then 727 else 721
                elseif dispatch < 722 then
                    v9 = os.clock()
                    dispatch = if not (v9 < v54) then 726 else 722
                else
                    dispatch = if math.floor(v9 * 60) % 2 ~= 0 then 724 else 723
                end
            elseif dispatch < 726 then
                if dispatch < 724 then
                    v55 = 1
                    dispatch = 725
                elseif dispatch < 725 then
                    v55 = -1
                    dispatch = 725
                else
                    v45 = CFrame.new(v1.jitDir * (v1.jitAmp * v1.scale * v55))
                        * v45
                    dispatch = 727
                end
            elseif dispatch < 727 then
                v1.jitUntil = nil
                dispatch = 727
            elseif dispatch < 728 then
                v55 = v1.rootJ
                v55.motor.Transform = v55.c0ri * v45 * v55.c0r
                v55 = v1.neck
                v55.motor.Transform = v55.c0ri * v44 * v55.c0r
                v55 = v1.rs
                v55.motor.Transform = v55.c0ri * v40 * v55.c0r
                v55 = v1.ls
                v55.motor.Transform = v55.c0ri * v38 * v55.c0r
                v55 = v1.rh
                v55.motor.Transform = v55.c0ri * v43 * v55.c0r
                v55 = v1.lh
                v55.motor.Transform = v55.c0ri * v37 * v55.c0r
                dispatch = if not u399 then 741 else 728
            else
                v54 = v1.bj
                dispatch = if not v54 then 730 else 729
            end
        elseif dispatch < 757 then
            if dispatch < 745 then
                if dispatch < 734 then
                    if dispatch < 731 then
                        dispatch = if dispatch < 730 then
                            if v54[waist].motor.Parent then 732 else 730
                        else
                            if not (0.5 < v5 - v1.bjT) then 732 else 731
                    elseif dispatch < 732 then
                        v1.bjT = v5
                        v54 = bruteJoints(v1)
                        v1.bj = v54
                        dispatch = 732
                    else
                        dispatch = if dispatch < 733 then
                            if not v54 then 759 else 733
                        else
                            if not v54[waist].motor.Parent then 759 else 734
                    end
                elseif dispatch < 742 then
                    if dispatch < 740 then
                        v55 = v1.bx
                        v56 = u417
                        v58 = nil
                        v59 = nil
                        local dispatchExit5 = nil

                        for i14, i15 in v56, v58, v59 do
                            local dispatch6 = 735

                            while true do
                                if not (dispatch6 < 737) then
                                    if not (dispatch6 < 738) then
                                        v62.motor.Transform = v62.c0ri * v63 * v62.c0r
                                        break
                                    end

                                    v63 = v55[i15]
                                    dispatch6 = 738
                                elseif dispatch6 < 736 then
                                    v62 = v54[i15]
                                    dispatch6 = if i15 ~= waist then 737 else 736
                                else
                                    v63 = v45 * v55[i15]
                                    dispatch6 = 738
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        dispatch = 740
                    else
                        dispatch = if dispatch < 741 then 759 else if not u400 then 759 else 742
                    end
                elseif dispatch < 743 then
                    v55 = v1.action
                    v56 = u400.mod.write
                    v58 = u400
                    v59 = SpeedsterPose.motion
                    v60 = v1.root
                    v62 = joint
                    dispatch = if not v1.zeroG then 744 else 743
                else
                    v63 = if dispatch < 744 then nil else UpVector
                    dispatch = 745
                end
            elseif dispatch < 751 then
                if dispatch < 748 then
                    if dispatch < 746 then
                        dispatch = if not v55 then 748 else 746
                    elseif dispatch < 747 then
                        v64 = u785[v55.def]
                        dispatch = if v64 then 749 else 747
                    else
                        v64 = "?"
                        dispatch = 749
                    end
                elseif dispatch < 749 then
                    v64 = nil
                    dispatch = 749
                elseif dispatch < 750 then
                    dispatch = if not v55 then 751 else 750
                else
                    v65 = v55.t0
                    dispatch = 752
                end
            elseif dispatch < 754 then
                if dispatch < 752 then
                    v65 = 0
                    dispatch = 752
                elseif dispatch < 753 then
                    dispatch = if not v55 then 754 else 753
                else
                    v66 = v55.def.duration
                    dispatch = 755
                end
            elseif dispatch < 755 then
                v66 = 0
                dispatch = 755
            elseif dispatch < 756 then
                dispatch = if 0.3 < v1.stunW then 757 else 756
            else
                v67 = false
                dispatch = 758
            end
        elseif dispatch < 769 then
            if dispatch < 763 then
                if dispatch < 760 then
                    if dispatch < 758 then
                        v67 = true
                        dispatch = 758
                    elseif dispatch < 759 then
                        v56(v58, v59, v60, v45, v62, v63, v64, v65, v66, v67, (CurrentCamera.CFrame.Position - Position).Magnitude, v1.hum.Health / math.max(v1.hum.MaxHealth, 1))

                        dispatch = 759
                    else
                        v1.parked = false
                        dispatch = if not v52 then 766 else 760
                    end
                elseif dispatch < 761 then
                    v14 = v52
                    v14.pRoot = v45
                    v14.pNeck = v44
                    v14.pRs = v40
                    v14.pLs = v38
                    v14.pRh = v43
                    v14.pLh = v37
                    v55, v56 = WeaponLoco.post(v14)
                    dispatch = if not v55 then 766 else 761
                else
                    dispatch = if dispatch < 762 then
                        if v26 then 766 else 762
                    else
                        if v1.action ~= nil then 766 else 763
                end
            elseif dispatch < 766 then
                if dispatch < 764 then
                    v14 = u781[v1.model]
                    dispatch = if v14 then 765 else 764
                elseif dispatch < 765 then
                    v14 = {g = 0, w = 0, t = 0}
                    u781[v1.model] = v14
                    dispatch = 765
                else
                    v58 = (os.clock()) + (math.min(v2, 0.15))
                    v14.g = v55
                    v14.w = v56
                    v14.t = v58
                    dispatch = 766
                end
            elseif dispatch < 767 then
                dispatch = if not u399 then 768 else 767
            else
                v52 = if dispatch < 768 then v1.bPhase + 0.19 else v1.phase / 6.283185307179586
                dispatch = 769
            end
        elseif dispatch < 775 then
            if not (dispatch < 772) then
                dispatch = if dispatch < 773 then
                    if v3 then 778 else 773
                else
                    if dispatch < 774 then
                        if not (v18 > 0.8) then 778 else 774
                    else
                        if not (v1.dash < 0.3) then 778 else 775
            elseif dispatch < 770 then
                v1.stepT = v1.stepT + (v52 - v1.lastU) % 1
                v1.lastU = v52
                v52 = math.floor((v1.stepT - 0.21) * 2)
                dispatch = if v52 == v1.stepN then 778 else 770
            elseif dispatch < 771 then
                dispatch = if u400 then 778 else 771
            else
                v1.stepN = v52
                dispatch = if not v13 then 778 else 772
            end
        elseif dispatch < 778 then
            if dispatch < 776 then
                dispatch = if not (v17 > 0.25) then 778 else 776
            elseif dispatch < 777 then
                dispatch = if not (v15 < 0.3) then 778 else 777
            else
                footstep(v1, (v16 * 0.18 + 0.16) * math.min(v17, 1))

                dispatch = 778
            end
        elseif dispatch < 779 then
            dispatch = if not (1000000 < v1.stepT) then 780 else 779
        else
            if not (dispatch < 780) then
                return
            end

            v1.stepT = v1.stepT - 1000000
            v1.stepN = math.floor((v1.stepT - 0.21) * 2)
            dispatch = 780
        end
    end
end

local u518 = v7:IsStudio()
local u519 = 0
local u520 = 0
local u522 = os.clock()
local AnimLook = (v8:WaitForChild("Remotes")):WaitForChild("AnimLook")
local u532 = 0
local u533 = 0
local u534 = 0

local function localLook(a1)
    -- Line: 2111
    -- upvalues: CurrentCamera (ref), u534 (ref), LocalPlayer (val), u532 (ref), u533 (ref), AnimLook (val)
    -- types: a1: table
    local v1 = a1.root.CFrame:VectorToObjectSpace(CurrentCamera.CFrame.LookVector)
    local v2 = math.atan2(-v1.X, -v1.Z)
    local v3 = 0
    local v4 = 0

    if (math.abs(v2)) < 2.3 then
        v3 = math.clamp(v2, -1.1, 1.1) * 0.85
        v4 = math.clamp(math.asin((math.clamp(v1.Y, -1, 1))), -0.6, 0.6) * 0.75
    end

    a1.lookYT = v3
    a1.lookPT = v4
    v2 = os.clock()

    if 0.14 < v2 - u534 and not LocalPlayer:GetAttribute("InMenu") then
        if 0.06 < (math.abs(v3 - u532)) or 0.06 < (math.abs(v4 - u533)) then
            u534 = v2
            u532 = v3
            u533 = v4

            AnimLook:FireServer(math.round(v3 / 1.1 * 127), (math.round(v4 / 0.6 * 127)))
        end
    end
end

AnimLook.OnClientEvent:Connect(function(a1) -- Line: 2126; upvalues: u783 (val); types: a1: table
    local v1, v2, v3

    if type(a1) ~= "table" then
        return
    end

    local v4 = #a1 - 2
    local v5 = a1

    for i = 1, v4, 3 do
        v1 = u783[v5[i]]
        v2 = v5[i + 1]
        v3 = v5[i + 2]

        if v1 and type(v2) == "number" and type(v3) == "number" then
            v1.lookYT = math.clamp(v2, -127, 127) / 127 * 1.1
            v1.lookPT = math.clamp(v3, -127, 127) / 127 * 0.6
        end
    end
end)

local u542 = {}
local u543 = (1 / 0)
local u544 = {}

local function rigFailed(a1, a2)
    -- Line: 2146
    -- upvalues: u544 (val), unregister (val), u783 (val)
    -- types: a1: userdata
    local v1 = tostring(a2)

    if not u544[v1] then
        u544[v1] = true
        warn("CharacterAnimator: " .. a1.Name .. " failed, starting it again: " .. v1)
    end

    pcall(unregister, a1)

    u783[a1] = nil
end

v7.RenderStepped:Connect(function(a1)
    -- Line: 2155
    -- upvalues: u518 (val), CurrentCamera (ref), LocalPlayer (val), u783 (val), localLook (val), UserInputService (val)
    -- upvalues: GameOptions (val), u325 (ref), u326 (ref), u327 (ref), u328 (val), u543 (ref), unregister (val)
    -- upvalues: register (val), burnCheck (val), u542 (val), park (val), animate (val), u544 (val), u519 (ref)
    -- upvalues: u520 (ref), u522 (ref)
    local Magnitude, err, success_3, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = if not u518 then 0 else os.clock()
    CurrentCamera = workspace.CurrentCamera or CurrentCamera
    local CFrame_2 = CurrentCamera.CFrame
    local Position = CFrame_2.Position
    local LookVector = CFrame_2.LookVector
    local ViewportSize = CurrentCamera.ViewportSize
    local v10 = math.cos((math.min(math.atan((math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)) * (math.sqrt(1 + (ViewportSize.X / (math.max(ViewportSize.Y, 1))) ^ 2))) + 0.1, 1.5707963267948966)))
    local Character = LocalPlayer.Character
    local v11 = Character and u783[Character]

    if v11 then
        pcall(localLook, v11)
    end

    v11 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        v11 = workspace:GetAttribute("TouchTest") == true
    end

    if v11 then
        v6 = u328[1]
        v7 = u328[2]
        v8 = u328[3]
        u325 = v6
        u326 = v7
        u327 = v8
    elseif not GameOptions.low() then
        u325 = 80
        u326 = 200
        u327 = 400
    else
        v6 = u328[1]
        v7 = u328[2]
        v8 = u328[3]
        u325 = v6
        u326 = v7
        u327 = v8
    end

    v8 = nil
    local v12 = nil
    local v13 = a1

    for i, j in u783, v8, v12 do
        if j.root.Parent == nil then
            unregister(i)
        elseif j.rootJ.motor.Parent == nil
            or j.neck.motor.Parent == nil
            or j.rs.motor.Parent == nil
            or j.ls.motor.Parent == nil
            or j.rh.motor.Parent == nil then
            unregister(i)

            if 0 < j.hum.Health then
                task.spawn(register, i)
            end
        elseif j.lh.motor.Parent ~= nil then
            if i ~= Character then
                pcall(burnCheck, j)
            end

            v1 = j.root.Position - Position
            Magnitude = v1.Magnitude
            v2 = Magnitude

            if v2 > 12
                and i ~= Character
                and not j.stage
                and (v1:Dot(LookVector)) < (v2 - 3) * v10 then
                v2 = math.max(v2 * 2.5, u325)
            end

            if i == Character or j.stage then
                v2 = math.min(v2, u325 - 1)
            end

            if v2 < u325 then
                v3 = 0

                if v11 and i ~= Character and not j.stage then
                    table.insert(u542, v2)

                    if u543 < v2 then
                        v3 = 0.05
                    end
                end

                j.acc = j.acc + v13
                j.camD = v2

                if v3 <= j.acc or j.parked then
                    v4 = math.min(j.acc, 0.25)
                    v5 = Magnitude < u325
                    success_3, err = pcall(animate, j, v4, v5)
                    j.acc = 0

                    if not success_3 then
                        v2 = tostring(err)

                        if not u544[v2] then
                            u544[v2] = true
                            warn("CharacterAnimator: " .. i.Name .. " failed, starting it again: " .. v2)
                        end

                        pcall(unregister, i)

                        u783[i] = nil
                    end
                end
            elseif v2 < u326 then
                j.acc = j.acc + v13
                j.camD = v2

                if 0.05 <= j.acc or j.parked then
                    v4 = math.min(j.acc, 0.25)
                    v5 = Magnitude < u325
                    success_3, err = pcall(animate, j, v4, v5)
                    j.acc = 0

                    if not success_3 then
                        v2 = tostring(err)

                        if not u544[v2] then
                            u544[v2] = true
                            warn("CharacterAnimator: " .. i.Name .. " failed, starting it again: " .. v2)
                        end

                        pcall(unregister, i)

                        u783[i] = nil
                    end
                end
            elseif v2 < u327 then
                j.acc = j.acc + v13
                j.camD = v2

                if 0.125 <= j.acc or j.parked then
                    v4 = math.min(j.acc, 0.25)
                    v5 = Magnitude < u325
                    success_3, err = pcall(animate, j, v4, v5)
                    j.acc = 0

                    if not success_3 then
                        v2 = tostring(err)

                        if not u544[v2] then
                            u544[v2] = true
                            warn("CharacterAnimator: " .. i.Name .. " failed, starting it again: " .. v2)
                        end

                        pcall(unregister, i)

                        u783[i] = nil
                    end
                end
            elseif not (Magnitude < u327 * 2) then
                if not j.parked then
                    park(j)
                end

                j.acc = 0
            else
                j.acc = j.acc + v13
                j.camD = v2

                if 0.25 <= j.acc or j.parked then
                    v4 = math.min(j.acc, 0.25)
                    v5 = Magnitude < u325
                    success_3, err = pcall(animate, j, v4, v5)
                    j.acc = 0

                    if not success_3 then
                        v2 = tostring(err)

                        if not u544[v2] then
                            u544[v2] = true
                            warn("CharacterAnimator: " .. i.Name .. " failed, starting it again: " .. v2)
                        end

                        pcall(unregister, i)

                        u783[i] = nil
                    end
                end
            end
        else
            unregister(i)

            if 0 < j.hum.Health then
                task.spawn(register, i)
            end
        end
    end

    if not (#u542 > 8) then
        u543 = (1 / 0)
    else
        table.sort(u542)

        u543 = u542[8]
    end

    table.clear(u542)

    if u518 then
        u519 = u519 + (os.clock() - v9)
        u520 = u520 + 1

        if 1 <= os.clock() - u522 then
            workspace:SetAttribute("AnimCostMs", (math.floor(u519 / u520 * 100000)) / 100)

            v6 = 0

            for k in u783 do
                v6 = v6 + 1
            end

            workspace:SetAttribute("AnimRigs", v6)

            v12 = os.clock()
            u519 = 0
            u520 = 0
            u522 = v12
        end
    end
end)

Players.PlayerAdded:Connect(function(a1) -- Line: 2267; upvalues: register (val); types: a1: userdata
    a1.CharacterAdded:Connect(function(a1) -- Line: 2268; upvalues: register (upval)
        task.spawn(register, a1)
    end)

    if a1.Character then
        task.spawn(register, a1.Character)
    end
end)

for m, i5 in Players:GetPlayers() do
    i5.CharacterAdded:Connect(function(a1) -- Line: 2268; upvalues: register (val)
        task.spawn(register, a1)
    end)

    if i5.Character then
        task.spawn(register, i5.Character)
    end
end

workspace.ChildAdded:Connect(function(a1) -- Line: 2281; upvalues: Players (val), register (val)
    if a1:IsA("Model") and Players:GetPlayerFromCharacter(a1) then
        task.spawn(register, a1)
    end
end)

;(CollectionService:GetInstanceAddedSignal("ProcAnimated")):Connect(function(a1)
    -- Line: 2288
    -- upvalues: register (val)
    if a1:IsA("Model") then
        task.spawn(register, a1)
    end
end)

for i6, i7 in CollectionService:GetTagged("ProcAnimated") do
    if i7:IsA("Model") then
        task.spawn(register, i7)
    end
end

local function broken(a1, a2) -- Line: 2303; types: a1: userdata, a2: table
    local Animator = a2.hum:FindFirstChildOfClass("Animator")

    if Animator then
        Animator:Destroy()
    end

    if a2.hum.Parent == a1
        and a2.root.Parent == a1
        and a2.vel == a2.vel then
        local v1, v2
        local v3 = a2

        for i = 1, 6 do
            v2 = v3.last[i]

            if v2 then
                if v2.Position == v2.Position and v2.LookVector == v2.LookVector then
                    continue
                end

                return true
            end
        end

        local Torso = v1:FindFirstChild("Torso")

        local function other(a1, a2, a3) -- Line: 2318; types: a1: userdata?, a2: string, a3: table
            local v1 = a1 and a1:FindFirstChild(a2)
            local v2 = false

            if v1 ~= nil then
                v2 = false

                if v1 ~= a3.motor then
                    v2 = v1:IsA("Motor6D") or v1:IsA("AnimationConstraint")
                end
            end

            return v2
        end

        local root = v3.root
        local rootJ = v3.rootJ
        local RootJoint = root and root:FindFirstChild("RootJoint")
        local v4 = false

        if RootJoint ~= nil then
            v4 = false

            if RootJoint ~= rootJ.motor then
                v4 = RootJoint:IsA("Motor6D") or RootJoint:IsA("AnimationConstraint")
            end
        end

        if not v4 then
            local neck = v3.neck
            local Neck = Torso and Torso:FindFirstChild("Neck")
            v4 = false

            if Neck ~= nil then
                v4 = false

                if Neck ~= neck.motor then
                    v4 = Neck:IsA("Motor6D") or Neck:IsA("AnimationConstraint")
                end
            end

            if not v4 then
                local rs = v3.rs
                local v5 = Torso and Torso:FindFirstChild("Right Shoulder")
                v4 = false

                if v5 ~= nil then
                    v4 = false

                    if v5 ~= rs.motor then
                        v4 = v5:IsA("Motor6D") or v5:IsA("AnimationConstraint")
                    end
                end

                if not v4 then
                    local ls = v3.ls
                    v5 = Torso and Torso:FindFirstChild("Left Shoulder")
                    v4 = false

                    if v5 ~= nil then
                        v4 = false

                        if v5 ~= ls.motor then
                            v4 = v5:IsA("Motor6D") or v5:IsA("AnimationConstraint")
                        end
                    end

                    if not v4 then
                        local rh = v3.rh
                        v5 = Torso and Torso:FindFirstChild("Right Hip")
                        v4 = false

                        if v5 ~= nil then
                            v4 = false

                            if v5 ~= rh.motor then
                                v4 = v5:IsA("Motor6D") or v5:IsA("AnimationConstraint")
                            end
                        end

                        if not v4 then
                            local lh = v3.lh
                            v5 = Torso and Torso:FindFirstChild("Left Hip")
                            v4 = false

                            if v5 ~= nil then
                                v4 = false

                                if v5 ~= lh.motor then
                                    v4 = v5:IsA("Motor6D") or v5:IsA("AnimationConstraint")
                                end
                            end
                        end
                    end
                end
            end
        end

        return v4
    end

    return true
end

local function lookAfter(a1)
    -- Line: 2325
    -- upvalues: u381 (val), u783 (val), broken (val), unregister (val), register (val)
    -- types: a1: userdata?
    if a1 and not u381[a1] and a1:IsDescendantOf(workspace) then
        local v1 = u783[a1]

        if v1 then
            if not broken(a1, v1) then
                return
            end

            unregister(a1)
        end

        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if Humanoid and 0 < Humanoid.Health then
            task.spawn(register, a1)
        end
    end
end

task.spawn(function() -- Line: 2341; upvalues: Players (val), lookAfter (val), CollectionService (val)
    while true do
        task.wait(1)

        for i, j in Players:GetPlayers() do
            pcall(lookAfter, j.Character)
        end

        for k, n in CollectionService:GetTagged("ProcAnimated") do
            if n:IsA("Model") then
                pcall(lookAfter, n)
            end
        end
    end
end)

local u787 = {}

for i8, i9 in {
    FistBlock = "BruteBlock",
    SwordBlock = "BruteBlock",
    RiftBlock = "BruteBlock",
    FistBlockEnd = "BruteBlockEnd",
    SwordBlockEnd = "BruteBlockEnd",
    RiftBlockEnd = "BruteBlockEnd",
    FistBlockHit = "BruteBlockHit",
    SwordBlockHit = "BruteBlockHit",
    RiftBlockHit = "BruteBlockHit",
    FistParry = "BruteParry",
    SwordParry = "BruteParry",
    RiftParry = "BruteParry",
    GuardBreak = "BruteGuardBreak",
    ParryStagger = "BruteParryStagger",
    CarryShoulder = "BruteCarryShoulder",
    CarryThrow = "BruteCarryThrow",
} do
    v1 = AnimActions[i8]
    v2 = AnimActions[i9]

    if v1 and v2 then
        u787[v1] = v2
    end
end

local u788 = {}
local v13 = {"Fist", "Sword", "Rift"}
local v14 = nil
local v15 = nil

for i10, i11 in v13, v14, v15 do
    for i12, i13 in {"Block", "BlockHit", "BlockEnd", "Parry"} do
        v4 = AnimActions[i11 .. i13]
        v5 = AnimActions["Speed" .. i13]

        if v4 and v5 then
            u788[v4] = v5
        end
    end
end

for i14, i15 in {"GuardBreak", "ParryStagger"} do
    v2 = AnimActions[i15]
    v3 = AnimActions["Speed" .. i15]

    if v2 and v3 then
        u788[v2] = v3
    end
end

local u731 = {}
v14 = {"Fist", "Sword", "Rift"}
v15 = nil
local v16 = nil

for i16, i17 in v14, v15, v16 do
    for i18, i19 in {"Block", "BlockHit", "BlockEnd", "Parry"} do
        v5 = AnimActions[i17 .. i19]
        v6 = AnimActions["Fly" .. i19]

        if v5 and v6 then
            u731[v5] = v6
        end
    end
end

local function forRig(a1, a2)
    -- Line: 2400
    -- upvalues: u785 (val), AnimActions (val), u787 (val), SpeedsterPose (val), u788 (val), u731 (val)
    -- types: a1: table
    local swap = if not a1.tl then nil else a1.tl.swap

    if swap and not a1.brute and not a1.sp then
        local v1 = u785[a2]
        local v2 = if not v1 then
            nil
        else
            if type(swap) ~= "function" then swap[v1] else swap(a1.model, v1)

        if v2 then
            return AnimActions[v2] or a2
        end

        return a2
    end

    if a1.brute then
        return u787[a2] or a2
    end

    if a1.sp and a1.sp.mod == SpeedsterPose then
        return u788[a2] or a2
    end

    if a1.sp then
        return u731[a2] or a2
    end

    return a2
end

local function start(a1, a2, a3)
    -- Line: 2410
    -- upvalues: AnimActions (val), forRig (val)
    -- types: a1: table, a3: number
    if not a2.noLook and a1.model:GetAttribute("Transforming") ~= nil then
        return false
    end

    local v1 = a2 == AnimActions.Flinch
    local v2 = forRig(a1, a2)
    local action = a1.action and a1.action.from

    if not action then
        action = table.clone(a1.last)
    else
        table.move(a1.last, 1, 8, 1, action)
    end

    local v3 = {def = v2, t0 = a3, from = action, held = a1.held}
    a1.action = v3
    local holdUntil = a1.holdUntil

    if v1 and holdUntil and a3 < holdUntil then
        local v4 = holdUntil - a3
        v3.stopAt = a3
        v3.stopLen = v4
    end

    if v2.guard then
        a1.guardUntil = os.clock() + 3
    end

    return true
end

AnimAction.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 2434
    -- upvalues: AnimActions (val), u783 (val), forRig (val), start (val)
    -- types: a1: userdata, a2: string, a3: number
    local v1 = AnimActions[a2]
    local v2 = u783[a1]

    if v1 and v2 and type(v1.duration) == "number" and 0 < v2.hum.Health then
        v1 = forRig(v2, v1)
        local action = v2.action

        if v1.overStun
            and action
            and action.def == v1
            and (workspace:GetServerTimeNow()) - action.t0 < 0.5 then
            return
        end

        start(v2, v1, workspace:GetServerTimeNow())
    end
end)

local u686 = {}
local u687 = nil

function _G.PlayAnimAction(a1)
    -- Line: 2452
    -- upvalues: AnimActions (val), LocalPlayer (val), u783 (val), u687 (ref), u686 (val), start (val), AnimAction (val)
    -- types: a1: string
    local v1 = AnimActions[a1]
    local Character = LocalPlayer.Character
    local v2 = Character and u783[Character]

    if v1 and v2 and not (v2.hum.Health <= 0) and type(v1.duration) == "number" then
        local ServerTimeNow = workspace:GetServerTimeNow()
        local v3 = false

        if u687 == Character then
            v3 = not v1.hold
        end

        if not v3 and ServerTimeNow - (u686[a1] or (-1 / 0)) < v1.cooldown + 0.05 then
            return
        end

        u686[a1] = ServerTimeNow
        u687 = if not v1.hold then nil else Character

        start(v2, v1, ServerTimeNow)
        AnimAction:FireServer(a1)
    end
end

_G.RigGrip = u781
v3 = _G

function v3.AnimHitStop(a1, a2, a3)
    -- Line: 2480
    -- upvalues: u783 (val)
    -- types: a1: userdata, a2: number, a3: number?
    if a1:GetAttribute("Transforming") ~= nil then
        return
    end

    local v1 = u783[a1]
    local action = v1 and v1.action
    local ServerTimeNow = workspace:GetServerTimeNow()

    if v1 then
        v1.holdUntil = math.max(v1.holdUntil or 0, ServerTimeNow + a2)

        if a3 and a3 > 0 then
            local v2 = math.random() * 3.141592653589793 * 2
            local v3 = os.clock() + a2
            local v4 = Vector3.new(math.cos(v2), 0, (math.sin(v2)))
            v1.jitUntil = v3
            v1.jitAmp = a3
            v1.jitDir = v4
        end
    end

    if action and not action.stopAt then
        action.stopAt = ServerTimeNow
        action.stopLen = a2

        return
    end

    if action and action.stopAt + action.stopLen <= ServerTimeNow then
        action.stopBase = (action.stopBase or 0) + action.stopLen
        action.stopAt = ServerTimeNow
        action.stopLen = a2
    end
end

v3 = _G

function v3.CutRigAction(a1) -- Line: 2502; upvalues: u783 (val); types: a1: userdata
    local v1 = u783[a1]
    local action = v1 and v1.action

    if action and not action.cut then
        action.cut = os.clock()
    end
end

v3 = _G

function v3.PlayRigAction(a1, a2, a3)
    -- Line: 2509
    -- upvalues: AnimActions (val), u783 (val), start (val)
    -- types: a1: userdata, a2: string, a3: number?
    local v1 = AnimActions[a2]
    local v2 = u783[a1]

    if v1 and v2 and type(v1.duration) == "number" then
        local v3 = start(v2, v1, a3 or workspace:GetServerTimeNow())

        if v3 and a3 and v2.action then
            v2.action.born = os.clock()
        end

        return v3
    end

    return false
end