-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.SpinMoves
-- Decompile time: 24.13 ms

local u160, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local SpinTraits = require(Shared:WaitForChild("SpinTraits"))
local Keybinds = require(Shared:WaitForChild("Keybinds"))
local GamepadUI = require(Shared:WaitForChild("GamepadUI"))
local MobileButtons = require(Shared:WaitForChild("MobileButtons"))
local MutantSkill = require(Shared:WaitForChild("MutantSkill"))
local Planet = require(Shared:WaitForChild("Planet"))
local HitFeel = require(Shared:WaitForChild("HitFeel"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local TouchLook = require(Shared:WaitForChild("TouchLook"))
local RigScale = require(Shared:WaitForChild("RigScale"))
local SpinTraits_2 = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("SpinTraits")
local LocalPlayer = Players.LocalPlayer
local N = SpinTraits.N
local __G = _G
local u95 = {
    Vanish = {word = "VANISH", touch = "VNSH"},
    Skyborn = {word = "FLY", touch = "SKY"},
    Shadowborn = {word = "SMOKE", touch = "SMOK"},
    Parasite = {word = "RELEASE", touch = "WHIP"},
}

local function now() -- Line: 43
    return workspace:GetServerTimeNow()
end

local function char() -- Line: 46; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Character
        and HumanoidRootPart
        and HumanoidRootPart:IsA("BasePart")
        and Humanoid
        and 0 < Humanoid.Health then
        return Character, HumanoidRootPart
    end

    return nil, nil
end

local function mine() -- Line: 56; upvalues: LocalPlayer (val), u95 (val), SpinTraits (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v1 = if not Character then
        nil
    else
        if not HumanoidRootPart then
            nil
        else
            if not HumanoidRootPart:IsA("BasePart") then
                nil
            else
                if not Humanoid then nil else if not (0 < Humanoid.Health) then nil else Character
    local Attribute = v1 and v1:GetAttribute("SpinTraits")

    if v1
        and type(Attribute) == "string"
        and u95[Attribute]
        and LocalPlayer:GetAttribute("InMenu") ~= true
        and LocalPlayer:GetAttribute("DroppingIn") ~= true then
        return if not SpinTraits.barred(v1) then Attribute else nil, v1
    end

    return nil, nil
end

local function clock(a1, a2) -- Line: 65; upvalues: LocalPlayer (val), N (val); types: a1: string, a2: userdata
    local Attribute = LocalPlayer:GetAttribute("ST" .. a1 .. "Ready")
    local v1 = if type(Attribute) ~= "number" then
        nil
    else
        if not (workspace:GetServerTimeNow() + 0.1 < Attribute) then
            nil
        else
            Attribute - workspace:GetServerTimeNow()
    local v2 = a2:GetAttribute("STFlyUntil")
    local v3 = if type(v2) ~= "number" then
        nil
    else
        if not (workspace:GetServerTimeNow() < v2) then nil else v2 - workspace:GetServerTimeNow()

    if a1 == "Vanish" and a2:GetAttribute("STVanish") == true and v1 then
        v3 = math.max(N.Vanish.secs - (N.Vanish.cooldown - v1), 0)
    end

    v2 = a2:GetAttribute("STLoose")

    if type(v2) == "number" then
        v3 = math.max(v2 - workspace:GetServerTimeNow(), 0)
    end

    return v1, v3
end

local u104 = (-1 / 0)

local function press() -- Line: 81; upvalues: mine (val), u104 (ref), SpinTraits_2 (val), clock (val)
    local v1, v2 = mine()

    if v1 and v2 and not (os.clock() - u104 < 0.3) then
        u104 = os.clock()

        if v2:GetAttribute("STFly") ~= nil then
            SpinTraits_2:FireServer("land")
        elseif not clock(v1, v2) then
            SpinTraits_2:FireServer(if v1 ~= "Vanish" then if v1 ~= "Parasite" then "fly" else "loose" else "vanish")
        end

        return true
    end

    return v1 ~= nil
end

local u106 = nil
local u107 = nil
local u108 = (-1 / 0)

UserInputService.JumpRequest:Connect(function() -- Line: 99; upvalues: u108 (ref)
    u108 = os.clock()
end)

local u114 = {
    on = false,
    fov = 0,
    roll = 0,
    sway = 0,
    rush = false,
}
RunService.PreAnimation:Connect(function() -- Line: 105; upvalues: u114 (val)
    local CurrentCamera = workspace.CurrentCamera

    if u114.clean and CurrentCamera and CurrentCamera.CFrame == u114.rolled then
        CurrentCamera.CFrame = u114.clean
    end

    u114.clean = nil
end)

local u120 = {
    on = false,
    dx = 0,
    dy = 0,
    zoom = 14,
    back = 0,
    aim = 0,
    turned = 0,
    rot = CFrame.identity,
    pad = Vector2.zero,
}
local u124 = RaycastParams.new()
u124.RespectCanCollide = true

local function chaseOn() -- Line: 116; upvalues: u120 (val), LocalPlayer (val)
    local CurrentCamera = workspace.CurrentCamera

    if not u120.on and CurrentCamera and not LocalPlayer:GetAttribute("FlightCam") then
        local Rotation = CurrentCamera.CFrame.Rotation
        u120.on = true
        u120.rot = Rotation
        local zero = Vector2.zero
        u120.dx = 0
        u120.dy = 0
        u120.pad = zero
        u120.back = 0
        u120.aim = 0
        u120.turned = 0

        LocalPlayer:SetAttribute("FlightCam", true)

        CurrentCamera.CameraType = Enum.CameraType.Scriptable
    end
end

local function chaseOff() -- Line: 126; upvalues: u120 (val), LocalPlayer (val), UserInputService (val)
    if not u120.on then
        return
    end

    u120.on = false
    local Character = LocalPlayer.Character

    if not Character
        or type((Character:GetAttribute("InShip"))) ~= "number"
            and Character:GetAttribute("Exo") == nil
                and Character:GetAttribute("InMech") == nil
                    and Character:GetAttribute("RigFly") ~= true
                        and Character:GetAttribute("WingFly") ~= true then
        LocalPlayer:SetAttribute("FlightCam", nil)
    end

    if LocalPlayer:GetAttribute("Aiming") ~= true then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end

UserInputService.InputChanged:Connect(function(a1, a2)
    -- Line: 139
    -- upvalues: u120 (val), LocalPlayer (val), UIStyle (val), TouchLook (val)
    -- types: a1: userdata, a2: boolean
    local v1

    if not u120.on then
        return
    end

    local UserInputType = a1.UserInputType

    if UserInputType == Enum.UserInputType.MouseMovement then
        if LocalPlayer:GetAttribute("CursorFree") then
            return
        end

        local mouse, mouse_2 = UIStyle.Options.look("mouse")
        u120.dx = u120.dx + a1.Delta.X * mouse * 0.004
        u120.dy = u120.dy + a1.Delta.Y * mouse_2 * 0.004

        return
    end

    if UserInputType == Enum.UserInputType.MouseWheel and not a2 then
        u120.zoom = math.clamp(u120.zoom * (1 - a1.Position.Z * 0.12), 8, 40)
        return
    end

    if UserInputType == Enum.UserInputType.Touch then
        local v2, v3
        v1, v2, v3 = TouchLook.moved(a1)
        local v4 = UIStyle.Options.look("touch") * 0.006
        u120.dx = u120.dx + v1 * v4
        u120.dy = u120.dy + v2 * v4
        u120.zoom = math.clamp(u120.zoom / v3, 8, 40)

        return
    end

    if a1.KeyCode == Enum.KeyCode.Thumbstick2 then
        v1 = Vector2.new(a1.Position.X, a1.Position.Y)
        local pad, pad_2 = UIStyle.Options.look("pad")
        u120.pad = if not (0.15 < v1.Magnitude) then
            Vector2.zero
        else
            Vector2.new(v1.X * pad, v1.Y * pad_2)
    end
end)

local function chase(a1, a2, a3, a4, a5, a6)
    -- Line: 164
    -- upvalues: LocalPlayer (val), UserInputService (val), u120 (val), Planet (val), RigScale (val), u124 (val)
    -- types: a1: number, a2: userdata, a3: userdata, a4: userdata, a5: number, a6: number
    local v1
    local v2 = math.min(a1, 0.05)

    if LocalPlayer:GetAttribute("CursorFree") ~= true and LocalPlayer:GetAttribute("InMenu") ~= true then
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    end

    local v3 = -u120.dx - u120.pad.X * 2.6 * v2
    local v4 = -u120.dy + u120.pad.Y * 2.1 * v2
    u120.dx = 0
    u120.dy = 0

    if 0.0001 < (math.abs(v3)) or 0.0001 < (math.abs(v4)) then
        u120.turned = os.clock()
    end

    u120.rot = u120.rot * CFrame.Angles(0, v3, 0) * CFrame.Angles(v4, 0, 0)
    local v5, v6 = Planet.orient(a4.Position)
    local LookVector = u120.rot.LookVector
    v3 = v5 - LookVector * v5:Dot(LookVector)

    if 0.3 < v3.Magnitude then
        local Unit = v3.Unit
        local UpVector = u120.rot.UpVector
        v1 = math.atan2((UpVector:Cross(Unit)):Dot(LookVector), (UpVector:Dot(Unit)))
        v5 = if not ((math.abs(v1)) < 1.75) then
            if not (0.6 < os.clock() - u120.turned) then 0 else 0.8
        else
            3

        if v5 > 0 then
            u120.rot = (CFrame.fromAxisAngle(LookVector, (math.clamp(v1 * (1 - math.exp(-v2 * v5 * v6)), v2 * -2.1, v2 * 2.1))))
                * u120.rot
        end
    end

    u120.rot = u120.rot.Rotation:Orthonormalize()
    v6 = LocalPlayer:GetAttribute("Aiming") == true
    v1 = u120
    local aim = v1.aim
    v1.aim = aim + ((if not v6 then 0 else 1) - u120.aim) * (1 - math.exp(v2 * -12))
    u120.back = u120.back
        + (a5 ^ 1.5 * 6 - u120.back) * (1 - math.exp(-v2 * 2.2))
    local rot = u120.rot
    local v7 = RigScale.get(a3)
    v6 = a4.AssemblyLinearVelocity * 0.02

    if 3.5 < v6.Magnitude then
        v6 = v6.Unit * 3.5
    end

    v4 = a4.Position + rot.UpVector * (1.6 + 1.1 * u120.aim) * v7
        + rot.RightVector * (3.3 * u120.aim * v7)
        - v6
    v7 = u120.zoom + u120.back
    v7 = v7 + (math.min(u120.zoom, 8) - v7) * u120.aim
    u124.FilterDescendantsInstances = {a3}
    v6 = workspace:Raycast(v4, -rot.LookVector * (v7 + 0.5), u124)

    if v6 then
        v7 = math.max(v6.Distance - 0.5, 0.5)
    end

    a2.CFrame = CFrame.new(v4 - rot.LookVector * v7) * rot
        * CFrame.Angles(0, 0, a6)
    a2.Focus = CFrame.new(v4)
end

local function camStep(a1)
    -- Line: 208
    -- upvalues: u106 (ref), HitFeel (val), N (val), u114 (val), u120 (val), __G (val), UIStyle (val), chase (val)
    -- upvalues: RunService (val)
    -- types: a1: number
    local v1 = u106
    local CurrentCamera = workspace.CurrentCamera
    local v2 = HitFeel.calm()
    local Magnitude = if not v1 then 0 else v1.v.Magnitude
    local rush = if not v1 then
        N.Shadowborn.speed
    else
        if v1.kind ~= "sky" then N.Shadowborn.speed else N.Skyborn.rush
    local v3 = math.clamp((Magnitude - 18) / (rush - 18), 0, 1)
    local v4 = false

    if v1 ~= nil then
        v4 = false

        if v1.kind == "sky" then
            v4 = (N.Skyborn.speed + N.Skyborn.rush) / 2 < Magnitude
        end
    end

    if v4 and not u114.rush then
        HitFeel.kick(1.7, 14, 0.55)

        u120.back = u120.back + 7
    end

    u114.rush = v4
    local v5 = if v1 then if v1.kind ~= "sky" then v3 * 8 else v3 ^ 1.2 * 26 else 0
    local v6 = u114
    local fov = v6.fov
    local v7 = v5 * (if not (v2 < 1) then 1 else 0.4) - u114.fov
    local v8 = -a1
    v6.fov = fov + v7 * (1 - math.exp(v8 * (if not v1 then 7 else 3.5)))
    __G.SkyFov = u114.fov
    v5 = if not v4 then 0 else 0.26 * UIStyle.Options.shake()

    if v5 ~= u114.sway then
        u114.sway = v5
        HitFeel.sway(v5, 9)
    end

    v4 = if not v1 or not v1.root.Parent then
        0
    else
        v1.root.AssemblyAngularVelocity:Dot(v1.root.CFrame.UpVector)
    v5 = if not u120.on then 0.12 else 0.3
    v6 = u114
    local roll = v6.roll
    v6.roll = roll
        + (math.clamp(v4 * (if not u120.on then 0.045 else 0.11), -v5, v5) * v3 * v2
            - u114.roll)
            * (1 - math.exp(-a1 * 5))

    if not u120.on or not v1 or not CurrentCamera then
        if CurrentCamera
            and 0.002 < (math.abs(u114.roll))
            and CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
            u114.clean = CurrentCamera.CFrame
            CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(0, 0, u114.roll)
            u114.rolled = CurrentCamera.CFrame
        end
    elseif v1.root.Parent then
        chase(a1, CurrentCamera, v1.c, v1.root, v3, u114.roll)
    elseif CurrentCamera
        and 0.002 < (math.abs(u114.roll))
        and CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        u114.clean = CurrentCamera.CFrame
        CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(0, 0, u114.roll)
        u114.rolled = CurrentCamera.CFrame
    end

    if not v1 and u114.fov < 0.05 and (math.abs(u114.roll)) < 0.003 then
        u114.on = false
        u114.fov = 0
        u114.roll = 0
        __G.SkyFov = 0

        RunService:UnbindFromRenderStep("TraitFlyCam")
    end
end

local function stopFly() -- Line: 244; upvalues: u106 (ref), chaseOff (val)
    local v1 = u106
    u106 = nil

    chaseOff()

    if v1 then
        v1.lv:Destroy()
        v1.ao:Destroy()
        v1.att:Destroy()
    end
end

local function startFly(a1, a2, a3)
    -- Line: 254
    -- upvalues: u106 (ref), chaseOff (val), u107 (ref), LocalPlayer (val), u114 (val), RunService (val), camStep (val)
    -- upvalues: HitFeel (val), chaseOn (val), u120 (val)
    -- types: a1: userdata, a2: userdata, a3: string
    local v1 = u106
    u106 = nil

    chaseOff()

    if v1 then
        v1.lv:Destroy()
        v1.ao:Destroy()
        v1.att:Destroy()
    end

    if not u107 then
        local success, err = pcall(function() -- Line: 257; upvalues: LocalPlayer (upval)
            return require((LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("PlayerModule", 5)):GetControls()
        end)
        u107 = if not success then nil else err
    end

    local Attachment = Instance.new("Attachment")
    Attachment.Name = "TraitFly"
    Attachment.Parent = a2
    local LinearVelocity = Instance.new("LinearVelocity")
    LinearVelocity.Name = "TraitFlyPush"
    LinearVelocity.Attachment0 = Attachment
    LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    LinearVelocity.ForceLimitsEnabled = false
    LinearVelocity.VectorVelocity = a2.AssemblyLinearVelocity
    LinearVelocity.Parent = a2
    local AlignOrientation = Instance.new("AlignOrientation")
    AlignOrientation.Name = "TraitFlyUpright"
    AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
    AlignOrientation.Attachment0 = Attachment
    AlignOrientation.Responsiveness = if a3 ~= "sky" then 18 else 26
    AlignOrientation.MaxTorque = 1000000
    AlignOrientation.CFrame = a2.CFrame.Rotation
    AlignOrientation.Parent = a2
    local v2 = RaycastParams.new()
    v2.FilterDescendantsInstances = {a1}
    u106 = {
        t = 0,
        straight = 0,
        asked = false,
        turn = 0,
        boost = false,
        c = a1,
        root = a2,
        kind = a3,
        att = Attachment,
        lv = LinearVelocity,
        ao = AlignOrientation,
        v = a2.AssemblyLinearVelocity,
        face = a2.CFrame.LookVector,
        ray = v2,
        fwd = a2.CFrame.LookVector,
        top = a2.CFrame.UpVector,
    }

    if not u114.on then
        u114.on = true
        RunService:BindToRenderStep("TraitFlyCam", Enum.RenderPriority.Camera.Value + 2, camStep)
    end

    if a3 == "sky" then
        HitFeel.kick(1.5, 11, 0.5)
        chaseOn()

        u120.back = 5
    end
end

RunService.PreSimulation:Connect(function(a1)
    -- Line: 294
    -- upvalues: u106 (ref), chaseOff (val), Planet (val), N (val), LocalPlayer (val), u107 (ref), RunService (val)
    -- upvalues: UserInputService (val), u108 (ref), Keybinds (val), MobileButtons (val), GamepadUI (val)
    -- upvalues: SpinTraits_2 (val)
    -- types: a1: number
    local v1
    local u1 = u106

    if not u1 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if u1.root.Parent and CurrentCamera then
        local v2, v3, v4
        u1.t = u1.t + a1
        v1 = Planet.orient(u1.root.Position)
        local speed = if u1.kind ~= "sky" then N.Shadowborn.speed else N.Skyborn.speed
        local Attribute = u1.c:GetAttribute("StunUntil")
        local v5 = false

        if LocalPlayer:GetAttribute("InMenu") ~= true then
            v3 = false

            if type(Attribute) == "number" then
                v3 = workspace:GetServerTimeNow() < Attribute
            end

            v5 = not v3
        end

        local v6 = if not v5 then
            Vector3.new(0, 0, 0)
        else
            if not u107 then Vector3.new(0, 0, 0) else u107:GetMoveVector()

        if RunService:IsStudio() then
            local Attribute_2 = u1.c:GetAttribute("TraitDrive")

            if typeof(Attribute_2) == "Vector3" then
                v6 = Attribute_2
            end
        end

        v3 = 0

        if v5 and not UserInputService:GetFocusedTextBox() then
            if os.clock() - u108 < 0.12
                or UserInputService:IsKeyDown(Enum.KeyCode.Space)
                or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) then
                v3 = v3 + 1
            end

            if Keybinds.isDown("descend") then
                v3 = v3 - 1
            end
        end

        local CFrame_2 = CurrentCamera.CFrame
        local LookVector = CFrame_2.LookVector * -v6.Z + CFrame_2.RightVector * v6.X
            + v1 * (v3 * 0.7)

        if u1.kind == "sky" then
            u1.boost = v5
                and (if Keybinds.isDown("sprint") or MobileButtons.isDown("run") then
                    not UserInputService:GetFocusedTextBox()
                        and LocalPlayer:GetAttribute("Aiming") ~= true
                else
                    UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL3)
                        and not UserInputService:GetFocusedTextBox()
                            and LocalPlayer:GetAttribute("Aiming") ~= true)
                or (if not (0.8 < u1.straight) then
                    RunService:IsStudio() and u1.c:GetAttribute("TraitRush") == true
                else
                    MobileButtons.isTouch()
                        or GamepadUI.isPad()
                            or RunService:IsStudio() and u1.c:GetAttribute("TraitRush") == true)

            if u1.boost then
                speed = N.Skyborn.rush

                if LookVector.Magnitude < 0.2 and v3 == 0 then
                    LookVector = CFrame_2.LookVector
                end
            end
        end

        if 1 < LookVector.Magnitude then
            LookVector = LookVector.Unit
        end

        v5 = 0

        if u1.kind == "sky" and v3 == 0 and 0.2 < LookVector.Magnitude then
            v4 = LookVector:Dot(v1)

            if v4 < 0.05 then
                local v7 = v4 / LookVector.Magnitude

                if v7 > -0.5 then
                    local Attribute_3 = u1.c:GetAttribute("RigScale")
                    v2 = if type(Attribute_3) ~= "number" then 1 else Attribute_3
                    v7 = workspace:Raycast(u1.root.Position, -v1 * 12 * v2, u1.ray)

                    if v7 and v7.Instance.CanCollide then
                        local Magnitude = LookVector.Magnitude
                        LookVector = LookVector - v1 * v4

                        if 0.01 < LookVector.Magnitude then
                            LookVector = LookVector.Unit * Magnitude
                        end

                        v5 = math.max(0, 8 * v2 - v7.Distance) * 3
                    end
                end
            end
        end

        if not (0.9 < LookVector.Magnitude) then
            v4 = math.max(0, u1.straight - a1 * 4)
        else
            local Magnitude_2 = u1.v.Magnitude
            v4 = if not (N.Skyborn.speed * 0.8 < Magnitude_2)
                or not (0.75 < (LookVector:Dot(u1.v.Unit))) then
                math.max(0, u1.straight - a1 * 4)
            else
                u1.straight + a1
        end

        u1.straight = v4
        local v8 = LookVector * speed + v1 * v5
        v5 = if u1.kind ~= "sky" then 0.35 else 0.5

        if u1.t < v5 then
            v8 = v8 + v1 * (if u1.kind ~= "sky" then 24 else 44) * (1 - u1.t / v5)
        end

        v5 = u1.v:Lerp(v8, 1 - (math.exp(-a1 * (if u1.kind == "sky" then if not u1.boost then 3.6 else 2.8 else 7))))
        local Magnitude_3 = v5.Magnitude

        if speed * 1.15 < Magnitude_3 then
            local Magnitude_4 = v5.Magnitude

            if v8.Magnitude * 1.15 < Magnitude_4 then
                v5 = v5.Unit
                    * math.max(speed * 1.15, v5.Magnitude * (math.exp(-a1 * 6)))
            end
        end

        u1.v = v5
        u1.lv.VectorVelocity = v5
        local v9 = v5 - v1 * v5:Dot(v1)

        if 5 < v9.Magnitude then
            u1.face = v9.Unit
        end

        v9 = u1.face - v1 * u1.face:Dot(v1)

        if v9.Magnitude < 0.05 then
            v9 = u1.root.CFrame.RightVector:Cross(v1)
        end

        v8 = CFrame.lookAt(Vector3.new(0, 0, 0), v9, v1)

        if u1.kind == "sky" then
            v4 = math.clamp((v5.Magnitude - 8) / 22, 0, 1)

            if not (v4 > 0) then
                u1.fwd = v9.Unit
            else
                u1.fwd = Planet.turnToward(u1.fwd, v5.Unit, 1 - math.exp(-a1 * 9), a1 * 9, CFrame_2.RightVector)
                local UpVector = CFrame_2.UpVector
                v2 = UpVector - u1.fwd * UpVector:Dot(u1.fwd)

                if v2.Magnitude < 0.2 then
                    v2 = u1.top - u1.fwd * u1.top:Dot(u1.fwd)
                end

                if 0.001 < v2.Magnitude then
                    u1.top = v2.Unit
                end

                v8 = v8:Lerp(CFrame.lookAt(Vector3.new(0, 0, 0), u1.fwd, u1.top), v4 * v4 * (3 - v4 * 2))
            end
        end

        u1.ao.CFrame = v8

        if u1.kind == "sky"
            and not u1.asked
            and 0.7 < u1.t
            and v3 <= 0
            and (v5:Dot(v1)) < -1 then
            local Attribute_4 = u1.c:GetAttribute("RigScale")
            v9 = workspace:Raycast(u1.root.Position, -v1 * (3.8 * (if type(Attribute_4) ~= "number" then 1 else Attribute_4)), u1.ray)

            if v9 and v9.Instance.CanCollide then
                u1.asked = true
                SpinTraits_2:FireServer("land")

                task.delay(
                    1,
                    function() -- Line: 402; upvalues: u1 (val)
                        u1.asked = false
                    end
                )
            end
        end

        return
    end

    v1 = u106
    u106 = nil

    chaseOff()

    if v1 then
        v1.lv:Destroy()
        v1.ao:Destroy()
        v1.att:Destroy()
    end
end)

local u142 = {}
local u143 = false

local function sense()
    -- Line: 412
    -- upvalues: u143 (ref), Shared (val), LocalPlayer (val), SpinTraits (val), Players (val), N (val), u142 (val)
    local Character, HumanoidRootPart, Magnitude, m, v1, v2, v3, v4, v5, v6

    if u143 then
        return
    end

    u143 = true
    local TraitLooks = Shared:FindFirstChild("TraitLooks")
    local success, err = pcall(require, TraitLooks and TraitLooks:FindFirstChild("HuntersSense"))
    local seen = if not success then nil else if type(err) ~= "table" then nil else err.seen
    local wild = if not success then nil else if type(err) ~= "table" then nil else err.wild

    while seen do
        Character = LocalPlayer.Character
        v4 = Character and Character:FindFirstChild("HumanoidRootPart")
        v1 = Character and Character:FindFirstChildOfClass("Humanoid")

        if not Character
            or not v4
            or not v4:IsA("BasePart")
            or not v1
            or not (0 < v1.Health) then
            v5 = nil
            v6 = nil
        else
            v5 = Character
            v6 = v4
        end

        if not v5 or not v6 or not SpinTraits.has(v5, "HuntersSense") then
            break
        end

        local u175 = {}

        for i, j in Players:GetPlayers() do
            v3 = seen(LocalPlayer, j)
            HumanoidRootPart = v3 and v3:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart then
                Magnitude = (HumanoidRootPart.Position - v6.Position).Magnitude

                if Magnitude <= N.HuntersSense.range then
                    table.insert(
                        u175,
                        {m = v3, d = Magnitude}
                    )
                end
            end
        end

        if wild then
            wild(
                v6.Position,
                N.HuntersSense.range,
                function(a1, a2) -- Line: 440; upvalues: u175 (val); types: a1: userdata, a2: number
                    table.insert(
                        u175,
                        {m = a1, d = a2}
                    )
                end
            )
        end

        table.sort(
            u175,
            function(a1, a2) -- Line: 444
                return a1.d < a2.d
            end
        )

        for k = 1, (math.max(#u142, (math.min(#u175, N.HuntersSense.max)))) do
            m = if not (k <= N.HuntersSense.max) then
                nil
            else
                if not u175[k] then nil else u175[k].m
            v2 = u142[k]

            if not v2 then
                v2 = Instance.new("Highlight")
                v2.Name = "HuntersSense"
                v2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                v2.FillColor = Color3.fromRGB(255, 40, 34)
                v2.OutlineColor = Color3.fromRGB(255, 70, 60)
                v2.FillTransparency = 0.78
                v2.OutlineTransparency = 0.1
                v2.Parent = LocalPlayer:WaitForChild("PlayerGui")
                u142[k] = v2
            end

            v2.Adornee = m
            v2.Enabled = m ~= nil
        end

        task.wait(0.2)
    end

    for n, m2 in u142 do
        m2:Destroy()
    end

    table.clear(u142)

    u143 = false
end

local u145 = nil
local u147 = false

local function makeTile() -- Line: 477; upvalues: __G (val), u145 (ref), press (val)
    local GatherBar = __G.GatherBar

    if not u145 and GatherBar then
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "TraitMove"
        TextButton.Size = UDim2.fromOffset(70, 70)
        TextButton.AutoButtonColor = false
        TextButton.Text = ""
        TextButton.Selectable = false
        TextButton.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
        TextButton.BackgroundTransparency = 0.3
        TextButton.LayoutOrder = -2
        local v1 = Instance.new("UICorner", TextButton)
        v1.CornerRadius = UDim.new(0, 8)
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.new(1, 1, 1)
        UIStroke.Transparency = 0.6
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Parent = TextButton

        local function text(a1, a2, a3) -- Line: 497; upvalues: TextButton (val); types: a1: CFrame, a2: CFrame
            local TextLabel = Instance.new("TextLabel")
            TextLabel.BackgroundTransparency = 1
            TextLabel.Position = a1
            TextLabel.Size = a2
            TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
            TextLabel.TextColor3 = Color3.new(1, 1, 1)
            TextLabel.TextStrokeTransparency = 0.5
            TextLabel.TextXAlignment = a3
            TextLabel.TextScaled = true
            TextLabel.Text = ""
            TextLabel.Parent = TextButton

            return TextLabel
        end

        u145 = {
            frame = TextButton,
            key = text(UDim2.fromOffset(5, 3), UDim2.fromOffset(44, 14), Enum.TextXAlignment.Left),
            name = text(UDim2.new(0, 3, 1, -17), UDim2.new(1, -6, 0, 13), Enum.TextXAlignment.Center),
            count = text(UDim2.new(0, 4, 0.5, -17), UDim2.new(1, -8, 0, 32), Enum.TextXAlignment.Center),
        }

        TextButton.Activated:Connect(function() -- Line: 514; upvalues: press (upval)
            press()
        end)

        TextButton.Parent = GatherBar
    end
end

local function rageHasIt(a1) -- Line: 519; upvalues: MutantSkill (val); types: a1: userdata
    local v1 = false

    if MutantSkill.formOf(a1:GetAttribute("Mutation")) ~= nil then
        v1 = not MutantSkill.secret(a1)
    end

    return v1
end

MobileButtons.register(
    "traitMove",
    {
        label = "VNSH",
        kind = "tap",
        small = 4,
        priority = 45,
        contexts = {"onFoot"},
        onPress = function() -- Line: 522; upvalues: press (val)
            press()
        end,
    }
)

MobileButtons.hide("traitMove")

function u160()
    -- Line: 526
    -- upvalues: mine (val), MobileButtons (val), u145 (ref), u95 (val), clock (val), makeTile (val), GamepadUI (val)
    -- upvalues: MutantSkill (val), Keybinds (val), u147 (ref), u160 (ref)
    local v1, v2 = mine()
    local v3 = MobileButtons.isTouch()

    if v1 and v2 then
        local v4 = u95[v1]
        local v5, v6 = clock(v1, v2)
        local v7 = true

        if v2:GetAttribute("STFly") == nil then
            v7 = true

            if v2:GetAttribute("STVanish") ~= true then
                v7 = v2:GetAttribute("STLoose") ~= nil
            end
        end

        local v8 = if not v7 then v5 or nil else v6
        v6 = if not v8 then nil else tostring((math.ceil(v8)))

        if not v3 then
            MobileButtons.hide("traitMove")
            makeTile()
        else
            MobileButtons.show("traitMove")

            MobileButtons.setState(
                "traitMove",
                {
                    dim = not v7 and v5 ~= nil,
                    active = v7,
                    label = v6 or (if v2:GetAttribute("STFly") == nil then v4.touch else "LAND"),
                }
            )
        end

        v8 = u145

        if v8 then
            local traitMove_3
            v8.frame.Visible = not v3
            v8.name.Text = if v2:GetAttribute("STFly") ~= "sky" then
                if not v7 then v4.word else if v1 ~= "Shadowborn" then v4.word else "END"
            else
                "LAND"
            v8.count.Text = v6 or ""
            local key = v8.key

            if not GamepadUI.isPad() then
                traitMove_3 = Keybinds.label("traitMove")
            else
                local v9 = false

                if MutantSkill.formOf(v2:GetAttribute("Mutation")) ~= nil then
                    v9 = not MutantSkill.secret(v2)
                end

                traitMove_3 = (if not v9 then
                    ""
                else
                    (GamepadUI.cap(Enum.KeyCode.ButtonL2)) .. "+")
                    .. Keybinds.padLabel("traitMove")
            end

            key.Text = traitMove_3
            local v10 = if not v5 then 0 else if v7 then 0 else 0.5
            v8.name.TextTransparency = v10
            v10 = if not v7 then 0.3 else 0.1
            v8.frame.BackgroundTransparency = v10
        end

        if v6 and not u147 then
            u147 = true
            task.delay(
                0.5,
                function() -- Line: 559; upvalues: u147 (upval), u160 (upval)
                    u147 = false
                    u160()
                end
            )
        end

        return
    end

    MobileButtons.hide("traitMove")

    if u145 then
        u145.frame.Visible = false
    end
end

Keybinds.bind(
    "TraitMove",
    "traitMove",
    function(a1, a2, a3) -- Line: 566; upvalues: GamepadUI (val), press (val)
        if a2 == Enum.UserInputState.Begin
            and a3.UserInputType ~= Enum.UserInputType.Gamepad1
            and not GamepadUI.anyOpen() then
            if press() then
                return Enum.ContextActionResult.Sink
            end

            return Enum.ContextActionResult.Pass
        end

        return Enum.ContextActionResult.Pass
    end
)

Keybinds.bindPad(
    "TraitMovePad",
    "traitMove",
    function(a1, a2, a3)
        -- Line: 572
        -- upvalues: mine (val), GamepadUI (val), MutantSkill (val), Keybinds (val), UserInputService (val), press (val)
        local v1, v2 = mine()

        if v1
            and v2
            and not GamepadUI.promptOn(a3.KeyCode)
            and not GamepadUI.anyOpen() then
            local v3 = false

            if MutantSkill.formOf(v2:GetAttribute("Mutation")) ~= nil then
                v3 = not MutantSkill.secret(v2)
            end

            if v3
                and (Keybinds.pad("rage")) == Keybinds.pad("traitMove")
                and not UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL2) then
                return Enum.ContextActionResult.Pass
            end

            if a2 == Enum.UserInputState.Begin then
                press()
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end,
    Enum.ContextActionPriority.Medium.Value + 5
)

local u174 = {}

local function hook(a1)
    -- Line: 586
    -- upvalues: u174 (val), u106 (ref), chaseOff (val), LocalPlayer (val), startFly (val), u160 (ref), SpinTraits (val)
    -- upvalues: sense (val)
    -- types: a1: userdata
    local v1

    for i, j in u174 do
        j:Disconnect()
    end

    table.clear(u174)

    local v2 = u106
    u106 = nil

    chaseOff()

    if v2 then
        v2.lv:Destroy()
        v2.ao:Destroy()
        v2.att:Destroy()
    end

    local function on(a1_2, a2) -- Line: 592; upvalues: u174 (upval), a1 (val); types: a1_2: string, a2: function
        table.insert(u174, ((a1:GetAttributeChangedSignal(a1_2)):Connect(a2)))
    end

    table.insert(
        u174,
        ((a1:GetAttributeChangedSignal("STFly")):Connect(function()
            -- Line: 595
            -- upvalues: a1 (val), LocalPlayer (upval), startFly (upval), u106 (upval), chaseOff (upval), u160 (upval)
            local Attribute = a1:GetAttribute("STFly")
            local Character = LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local v1 = if not Character then
                nil
            else
                if not HumanoidRootPart then
                    nil
                else
                    if not HumanoidRootPart:IsA("BasePart") then
                        nil
                    else
                        if not Humanoid then
                            nil
                        else
                            if not (0 < Humanoid.Health) then nil else HumanoidRootPart

            if type(Attribute) ~= "string" or not v1 then
                local v2 = u106
                u106 = nil

                chaseOff()

                if v2 then
                    v2.lv:Destroy()
                    v2.ao:Destroy()
                    v2.att:Destroy()
                end
            else
                startFly(a1, v1, Attribute)
            end

            u160()
        end))
    )

    table.insert(
        u174,
        ((a1:GetAttributeChangedSignal("SpinTraits")):Connect(function()
            -- Line: 605
            -- upvalues: SpinTraits (upval), a1 (val), sense (upval), u160 (upval)
            if SpinTraits.has(a1, "HuntersSense") then
                task.spawn(sense)
            end

            u160()
        end))
    )

    local v3 = u160
    table.insert(u174, ((a1:GetAttributeChangedSignal("STVanish")):Connect(v3)))

    v3 = u160
    table.insert(u174, ((a1:GetAttributeChangedSignal("STLoose")):Connect(v3)))

    for k, n in SpinTraits.BARS do
        v1 = u160
        table.insert(u174, ((a1:GetAttributeChangedSignal(n)):Connect(v1)))
    end

    local v4 = a1:WaitForChild("Humanoid", 15)

    if v4 and LocalPlayer.Character == a1 then
        table.insert(
            u174,
            (v4.Died:Connect(function() -- Line: 620; upvalues: u106 (upval), chaseOff (upval), u160 (upval)
                local v1 = u106
                u106 = nil

                chaseOff()

                if v1 then
                    v1.lv:Destroy()
                    v1.ao:Destroy()
                    v1.att:Destroy()
                end

                u160()
            end))
        )

        if SpinTraits.has(a1, "HuntersSense") then
            task.spawn(sense)
        end

        u160()
    end
end

LocalPlayer.CharacterAdded:Connect(hook)

if LocalPlayer.Character then
    task.spawn(hook, LocalPlayer.Character)
end

for i in u95 do
    v1 = u160
    ;(LocalPlayer:GetAttributeChangedSignal("ST" .. i .. "Ready")):Connect(v1)
end

for j, k in {"InMenu", "DroppingIn"} do
    v1 = u160
    ;(LocalPlayer:GetAttributeChangedSignal(k)):Connect(v1)
end

GamepadUI.onChange(u160)
Keybinds.onChanged(u160)