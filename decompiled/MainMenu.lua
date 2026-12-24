-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.MainMenu
-- Decompile time: 103.18 ms

local __real_registers = {}
local u1216, v4, v6, v7, v8, waitLeft
__real_registers[22] = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
__real_registers[23] = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local CharacterRig = require(Shared:WaitForChild("CharacterRig"))
local Planet = require(Shared:WaitForChild("Planet"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local PlanetShape = require(Shared:WaitForChild("PlanetShape"))
__real_registers[24] = {"SPACE", "CIVILIZATION", "GAME"}
local ACCENT = UIStyle.ACCENT
__real_registers[25] = UIStyle.ACCENT_SOFT
__real_registers[26] = {
    "19 new traits. Spin for one, it changes how you play",
    "Free spins while you play and from bounties",
    "Extra trait slots: keep up to 3 traits, use one at a time",
    "Androids that chop, mine and build for your nation",
    "Drones that shoot enemies and wild animals",
    "Bounty Tablet: hunt players and get paid for it",
    "Being hunted? Leave the game and you drop your stuff",
    "Parry a hit and your enemy is stunned for a moment",
    "New character screen and a new tutorial",
    "Cheaper buildings",
    "Invite your friends right from the game",
    "Cheaters get banned faster, laggy players are safer",
    "Lots of bug fixes",
}
__real_registers[27] = {"Superpowers that grow with you", "Portals to other galaxies"}
local u7590 = CFrame.Angles(0, 0.19198621771937624, 0)
local LocalPlayer = __real_registers[22].LocalPlayer
local CurrentCamera = workspace.CurrentCamera

LocalPlayer:SetAttribute("InMenu", true)

local u7594 = {}
local Controls = require(((LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("PlayerModule"))):GetControls()

Controls:Disable()

GuiService.TouchControlsEnabled = false
local u7608 = LocalPlayer.CharacterAdded:Connect(function() -- Line: 86; upvalues: LocalPlayer (val), Controls (val)
    task.defer(function() -- Line: 87; upvalues: LocalPlayer (upval), Controls (upval)
        if LocalPlayer:GetAttribute("InMenu") then
            Controls:Disable()
        end
    end)
end)
local Folder = Instance.new("Folder")
Folder.Name = "MenuScene"

local function v32(a1, a2, a3, a4, a5)
    -- Line: 99
    -- upvalues: Folder (val)
    -- types: a1: vector, a2: userdata, a5: vector?
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = a1
    Part.Color = a2
    Part.Material = a3

    if a4 then
        local SpecialMesh = Instance.new("SpecialMesh")
        SpecialMesh.MeshType = a4
        SpecialMesh.Scale = a5 or Vector3.new(1, 1, 1)
        SpecialMesh.Parent = Part
    end

    Part.Parent = Folder

    return Part
end

__real_registers[28] = __real_registers[23]:GetSunDirection()
__real_registers[29] = (__real_registers[28]:Cross(if not ((math.abs(__real_registers[28].Y)) < 0.9) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)).Unit * 0.90630778703665 + __real_registers[28] * -0.42261826174069933).Unit
__real_registers[30] = CFrame.lookAt
__real_registers[31] = Vector3.new(-32500, 5000, 5000) + __real_registers[29]
local u7620 = __real_registers[30](Vector3.new(-32500, 5000, 5000), __real_registers[31], (__real_registers[16] - __real_registers[29] * __real_registers[16]:Dot(__real_registers[29])).Unit)
__real_registers[29] = u7620 * CFrame.new(0, -588, -2695)
    * CFrame.Angles(0.3490658503988659, -2.6179938779914944, -0.20943951023931956)

__real_registers[16] = function(a1, a2, a3, a4)
    -- Line: 133
    -- upvalues: Folder (val)
    -- types: a1: number, a3: string, a4: userdata
    local v1 = Color3.new(1, 1, 1)
    local FileMesh = Enum.MeshType.FileMesh
    local v2 = Vector3.new(1, 1, 1) * a1
    local v3 = Instance.new("Part")
    v3.Anchored = true
    v3.CanCollide = false
    v3.CanQuery = false
    v3.CanTouch = false
    v3.CastShadow = false
    v3.Size = Vector3.new(1, 1, 1)
    v3.Color = v1
    v3.Material = a2

    if FileMesh then
        local SpecialMesh = Instance.new("SpecialMesh")
        SpecialMesh.MeshType = FileMesh
        SpecialMesh.Scale = v2 or Vector3.new(1, 1, 1)
        SpecialMesh.Parent = v3
    end

    v3.Parent = Folder
    local SpecialMesh_2 = v3:FindFirstChildOfClass("SpecialMesh")
    SpecialMesh_2.MeshId = "rbxassetid://453515873"
    SpecialMesh_2.TextureId = a3
    v3.CFrame = a4
end

__real_registers[30] = Enum.Material.SmoothPlastic
__real_registers[32] = Color3.new(1, 1, 1)
__real_registers[31] = Enum.MeshType.FileMesh
__real_registers[28] = Instance.new("Part")
__real_registers[28].Anchored = true
__real_registers[28].CanCollide = false
__real_registers[28].CanQuery = false
__real_registers[28].CanTouch = false
__real_registers[28].CastShadow = false
__real_registers[28].Size = Vector3.new(1, 1, 1)
__real_registers[28].Color = __real_registers[32]
__real_registers[28].Material = __real_registers[30]

if __real_registers[31] then
    __real_registers[17] = Instance.new("SpecialMesh")
    __real_registers[17].MeshType = __real_registers[31]
    __real_registers[17].Scale = Vector3.new(980, 980, 980)
    __real_registers[17].Parent = __real_registers[28]
end

__real_registers[28].Parent = Folder
__real_registers[32] = __real_registers[28]:FindFirstChildOfClass("SpecialMesh")
__real_registers[32].MeshId = "rbxassetid://453515873"
__real_registers[32].TextureId = "rbxassetid://453515908"
__real_registers[28].CFrame = __real_registers[29]
local u7624 = u7620 * CFrame.new(900, 300, 0) * CFrame.Angles(0, -1.0821041362364843, 0)
    * CFrame.Angles(0.13962634015954636, 0, 0)
__real_registers[30] = Enum.Material.Fabric
__real_registers[32] = u7624 * CFrame.new(-520, 200, -2200) * CFrame.Angles(0.4, 1.2, 0.3)
__real_registers[17] = Color3.new(1, 1, 1)
__real_registers[33] = Enum.MeshType.FileMesh
__real_registers[31] = Instance.new("Part")
__real_registers[31].Anchored = true
__real_registers[31].CanCollide = false
__real_registers[31].CanQuery = false
__real_registers[31].CanTouch = false
__real_registers[31].CastShadow = false
__real_registers[31].Size = Vector3.new(1, 1, 1)
__real_registers[31].Color = __real_registers[17]
__real_registers[31].Material = __real_registers[30]

if __real_registers[33] then
    __real_registers[34] = Instance.new("SpecialMesh")
    __real_registers[34].MeshType = __real_registers[33]
    __real_registers[34].Scale = Vector3.new(260, 260, 260)
    __real_registers[34].Parent = __real_registers[31]
end

__real_registers[31].Parent = Folder
__real_registers[17] = __real_registers[31]:FindFirstChildOfClass("SpecialMesh")
__real_registers[17].MeshId = "rbxassetid://453515873"
__real_registers[17].TextureId = "rbxassetid://86377443130012"
__real_registers[31].CFrame = __real_registers[32]

__real_registers[16] = function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 148
    -- upvalues: Folder (val)
    -- types: a1: number, a2: Color3, a3: Color3, a4: number, a5: number, a6: userdata, a7: vector
    local v1 = Color3.new(1, 1, 1)
    local SmoothPlastic = Enum.Material.SmoothPlastic
    local v2 = Instance.new("Part")
    v2.Anchored = true
    v2.CanCollide = false
    v2.CanQuery = false
    v2.CanTouch = false
    v2.CastShadow = false
    v2.Size = a7
    v2.Color = v1
    v2.Material = SmoothPlastic
    v2.Parent = Folder
    v2.Transparency = 1
    v2.CFrame = a6
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
    ParticleEmitter.Rate = a1
    ParticleEmitter.Speed = a2
    ParticleEmitter.Lifetime = a3
    ParticleEmitter.Size = NumberSequence.new(a4)
    ParticleEmitter.Squash = NumberSequence.new(a5)
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.15, 0.1),
        NumberSequenceKeypoint.new(0.85, 0.1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Brightness = 3
    ParticleEmitter.LockedToPart = false
    ParticleEmitter.Parent = v2

    return ParticleEmitter
end

local u7628 = __real_registers[16](90, NumberRange.new(420, 700), NumberRange.new(0.45, 0.7), 0.18, -3, CFrame.lookAt(u7624 * Vector3.new(0, 0, -220), u7624.Position), (Vector3.new(90, 60, 40)))
local u7632 = __real_registers[16](14, NumberRange.new(1, 3), NumberRange.new(6, 9), 0.08, 0, CFrame.lookAt(u7620 * Vector3.new(0, 0, -20), u7620 * Vector3.new(0, 0, 10)), (Vector3.new(60, 40, 40)))
u7628.Enabled = false
u7632.Enabled = false
local u7616 = Instance.new("ColorCorrectionEffect")
u7616.Saturation = -1
u7616.Contrast = 0.32
u7616.Brightness = -0.03
u7616.TintColor = Color3.new(1, 1, 1)
local u325 = Color3.fromRGB(10, 10, 12)
local u330 = Color3.fromRGB(240, 240, 242)
local u7636 = {}
local u7640 = nil
local u7644 = {}

local function buildCloth(a1, a2) -- Line: 203; upvalues: u7644 (val), u330 (val); types: a1: userdata, a2: userdata
    local AssetService = game:GetService("AssetService")
    local success, err = pcall(function() -- Line: 205; upvalues: AssetService (val)
        return AssetService:CreateEditableMesh({})
    end)

    if success and err then
        local v1, v2, v3, v4
        table.insert(u7644, err)

        local v5 = err:AddVertex((Vector3.new(-6, -6, -6)))
        local v6 = err:AddVertex((Vector3.new(6, 6, 6)))

        err:AddTriangle(v5, v6, v6)

        local v7 = {}
        local v8 = {}

        for i = 0, 8 do
            v7[i] = {}
            v8[i] = {}

            for j = 0, 12 do
                v6 = Vector3.new(i / 8 * 2 - 1, -j / 12 * 4.2, 0)
                v7[i][j] = (err:AddVertex(v6))
                v8[i][j] = (err:AddVertex(v6))
            end
        end

        for k = 0, 7 do
            for n = 0, 11 do
                v1 = v7[k][n]
                v2 = v7[k + 1][n]
                v3 = v7[k][n + 1]
                v4 = v7[k + 1][n + 1]

                err:AddTriangle(v1, v2, v3)
                err:AddTriangle(v2, v4, v3)

                v1 = v8[k][n]
                v2 = v8[k + 1][n]
                v3 = v8[k][n + 1]
                v4 = v8[k + 1][n + 1]

                err:AddTriangle(v1, v3, v2)
                err:AddTriangle(v2, v3, v4)
            end
        end

        local success_2, err_2 = pcall(function() -- Line: 234; upvalues: AssetService (val), err (val)
            return AssetService:CreateMeshPartAsync(
                Content.fromObject(err),
                {CollisionFidelity = Enum.CollisionFidelity.Box}
            )
        end)

        if success_2 and err_2 then
            err_2.Name = "Cape"
            err_2.Color = u330
            err_2.Material = Enum.Material.SmoothPlastic
            err_2.Massless = true
            err_2.CanCollide = false
            err_2.CanQuery = false
            err_2.CanTouch = false
            local v9 = Instance.new("Weld")
            v9.Part0 = a1
            v9.Part1 = err_2
            v9.C0 = CFrame.new(0, 0.95, 0.53)
            v9.Parent = err_2
            err_2.Parent = a2

            return {mesh = err, front = v7, back = v8}
        end

        return nil
    end

    return nil
end

local function v40(a1, a2) -- Line: 259; upvalues: buildCloth (val); types: a1: userdata, a2: userdata
    local success, err = pcall(buildCloth, a1, a2)

    if success then
        return err
    end

    return nil
end

local function makePanels(a1, a2) -- Line: 268; upvalues: u330 (val), u7636 (val); types: a1: userdata, a2: userdata
    local Motor6D, Part, v1
    local v2 = a1
    local v3 = {2.05, 2.25, 2.45}

    for i = 1, 3 do
        Part = Instance.new("Part")
        Part.Name = "Cape" .. i
        Part.Size = Vector3.new(v3[i], 1.5, 0.06)
        Part.Color = u330
        Part.Material = Enum.Material.SmoothPlastic
        Part.Massless = true
        Motor6D = Instance.new("Motor6D")
        Motor6D.Name = Part.Name
        Motor6D.Part0 = v2
        Motor6D.Part1 = Part
        v1 = if i ~= 1 then CFrame.new(0, -0.74, 0) else CFrame.new(0, 0.95, 0.55)
        Motor6D.C0 = v1
        Motor6D.C1 = CFrame.new(0, 0.74, 0)
        Motor6D.Parent = v2
        Part.Parent = v4
        u7636[Part.Name] = {motor = Motor6D, c0r = CFrame.identity, c0ri = CFrame.identity}
        v2 = Part
    end
end

local function v41()
    -- Line: 291
    -- upvalues: CharacterRig (val), u325 (val), u7640 (ref), buildCloth (val), makePanels (val), u7636 (val)
    -- upvalues: Folder (val)
    local Rotation, v1, v2, v3
    local v4 = CharacterRig.build({skin = u325, shirt = u325, pants = u325})
    local Humanoid = v4:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid:Destroy()
    end

    local Torso = v4:FindFirstChild("Torso")
    local face = (v4:FindFirstChild("Head")):FindFirstChild("face")

    if face then
        face:Destroy()
    end

    local success, err = pcall(buildCloth, Torso, v4)
    u7640 = if not success then nil else err

    if not u7640 then
        makePanels(Torso, v4)
    end

    local Highlight = Instance.new("Highlight")
    Highlight.FillColor = Color3.new(1, 1, 1)
    Highlight.FillTransparency = 0.93
    Highlight.OutlineColor = Color3.new(1, 1, 1)
    Highlight.OutlineTransparency = 0.55
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Adornee = v4
    Highlight.Parent = v4

    for i, j in {"Neck", "Right Shoulder", "Left Shoulder", "Right Hip", "Left Hip"} do
        v2 = Torso:FindFirstChild(j)

        if v2 and v2:IsA("Motor6D") then
            Rotation = v2.C0.Rotation
            v1 = {motor = v2, c0r = Rotation, c0ri = Rotation:Inverse()}
            u7636[j] = v1
        end
    end

    for k, n in v4:GetDescendants() do
        if n:IsA("BasePart") then
            n.CanCollide = false
            n.CanQuery = false
            n.CanTouch = false
            v3 = n.Name == "HumanoidRootPart"
            n.Anchored = v3
        end
    end

    v4.Name = "MenuHero"
    v4.Parent = Folder

    return v4
end

local function pose(a1, a2) -- Line: 338; upvalues: u7636 (val); types: a1: string, a2: userdata
    local v1 = u7636[a1]

    if v1 then
        v1.motor.Transform = v1.c0ri * a2 * v1.c0r
    end
end

local Angles = CFrame.Angles

local function capePose(a1, a2, a3, a4, a5, a6)
    -- Line: 348
    -- upvalues: u7640 (ref), Angles (val), u7636 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: table?, a6: number?
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = a6 or 0
    local v9 = a5 or u7640

    if not v9 then
        local v10 = Angles(-a1 + math.sin(a4 * a3) * a2 * 0.5, 0, 0)
        local Cape1 = u7636.Cape1

        if Cape1 then
            Cape1.motor.Transform = Cape1.c0ri * v10 * Cape1.c0r
        end

        v10 = Angles(math.sin(a4 * a3 - 1.1) * a2, 0, 0)
        local Cape2 = u7636.Cape2

        if Cape2 then
            Cape2.motor.Transform = Cape2.c0ri * v10 * Cape2.c0r
        end

        v10 = Angles(math.sin(a4 * a3 - 2.2) * a2 * 1.3, 0, 0)
        local Cape3 = u7636.Cape3

        if Cape3 then
            Cape3.motor.Transform = Cape3.c0ri * v10 * Cape3.c0r
        end

        return
    end

    local v11, v12, v13, v14 = a1, a2, a3, a4

    for i = 0, 8 do
        v1 = i / 8
        v2 = v1 * 2 - 1
        v3 = 0
        v4 = (1 - v2 * v2) * 0.12 + 0.15

        for j = 0, 12 do
            v5 = j / 12

            if j > 0 then
                v6 = v11 * (v5 * 0.6 + 0.4)
                    + v12 * v5 * math.sin(v14 * v13 - v5 * 4.5 + v1 * 1.3)
                v3 = v3 - math.cos(v6) * 0.35000000000000003
                v4 = v4 + math.sin(v6) * 0.35000000000000003
            end

            v6 = v2 * (v5 * 0.34 + 1)
                + v12 * 0.3 * v5 * math.sin(v14 * v13 * 0.7 - v5 * 3)
                + v8 * v5 * v5
            v5 = math.clamp((math.abs(v6) - 0.6) / 0.4, 0, 1)
            v7 = math.clamp((v3 + 2.8) / 0.6, 0, 1)
            v4 = math.max(v4, math.max(0, -1.95 - v3) * 0.36 + 0.15, v5 * 0.45 * v5 * (3 - v5 * 2) * v7 + 0.15)
            v7 = Vector3.new(v6, v3, v4)

            v9.mesh:SetPosition(v9.front[i][j], v7)
            v9.mesh:SetPosition(v9.back[i][j], v7 + Vector3.new(0, 0, 0.02500000037252903))
        end
    end
end

local u7664 = {"Neck", "Right Shoulder", "Left Shoulder", "Right Hip", "Left Hip"}
local u7668 = {}
local u7672 = {}

local function v42(a1) -- Line: 385; types: a1: number
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function v43(a1) -- Line: 390; types: a1: number
    return math.sin(a1 * 0.42) * 0.32 + math.sin(a1 * 0.13 + 1) * 0.12
end

local function flyPose(a1, a2, a3) -- Line: 396; upvalues: Angles (val); types: a1: number, a2: number, a3: table
    local v1 = math.noise(a1 * 0.35, 4.2)
    local v2 = math.noise(a1 * 0.35, 8.6)
    a3["Right Shoulder"] = Angles(2.921681167838508 + math.sin(a1 * 1.9) * 0.02 + v1 * 0.05, -a2 * 0.12, 0.06 - a2 * 0.28)
    a3["Left Shoulder"] = Angles(math.sin(a1 * 1.6) * 0.04 + -0.3 + v2 * 0.05, 0, -0.16 - a2 * 0.2)
    a3["Right Hip"] = Angles(math.sin(a1 * 2.3) * 0.035 + 0.04, 0, a2 * 0.2 + 0.04)
    a3["Left Hip"] = Angles(math.sin(a1 * 2.3 + 1.4) * 0.05 + -0.22, 0, a2 * 0.2 + -0.03)
    a3.Neck = Angles(math.sin(a1 * 1.1) * 0.03 + 0.8, -a2 * 0.35, 0)
end

local function hoverPose(a1, a2) -- Line: 406; upvalues: Angles (val); types: a1: number, a2: table
    local v1 = math.sin(a1 * 1.25)
    a2["Right Shoulder"] = Angles(v1 * 0.03 + 0.1 + math.noise(a1 * 0.25, 2.1) * 0.08, 0, v1 * 0.02 + 0.14)
    a2["Left Shoulder"] = Angles(v1 * 0.03 + 0.06 + math.noise(a1 * 0.25, 5.7) * 0.08, 0, -0.14 - v1 * 0.02)
    a2["Right Hip"] = Angles(math.sin(a1 * 0.9) * 0.04 + 0.14, 0, 0.06)
    a2["Left Hip"] = Angles(math.sin(a1 * 0.9 + 0.7) * 0.05 + -0.26, 0, -0.06)
    a2.Neck = Angles(v1 * 0.015 + -0.16, math.noise(a1 * 0.12, 9.3) * 0.3, 0)
end

local function applyPose(a1, a2, a3)
    -- Line: 415
    -- upvalues: u7664 (val), u7636 (val)
    -- types: a1: table, a2: table?, a3: number
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a1, a2, a3

    for i, j in u7664, v3, v4 do
        v2 = v5[j]

        if v6 and v7 > 0 then
            v2 = v2:Lerp(v6[j], v7)
        end

        v1 = u7636[j]

        if v1 then
            v1.motor.Transform = v1.c0ri * v2 * v1.c0r
        end
    end
end

local Position = u7620.Position

local function shake(a1, a2) -- Line: 434; upvalues: Angles (val); types: a1: number, a2: number
    return Angles(math.noise(a1 * 0.25, 1.3) * a2, math.noise(a1 * 0.25, 7.1) * a2, math.noise(a1 * 0.25, 3.9) * a2 * 0.5)
end

local u7692 = {}
__real_registers[35] = {
    scene = 1,
    run = function(a1, a2) -- Line: 442; upvalues: u7624 (val), shake (val)
        local v1 = math.rad(40 - 70 * a2)
        local v2 = u7624 * CFrame.new(0, 0.3, -0.8)

        return (CFrame.lookAt(v2 * (Vector3.new((math.sin(v1)) * (11 - 3 * a2), 1.6 - a2, -math.cos(v1) * (11 - 3 * a2))), v2.Position, u7624.UpVector))
            * shake(a1, 0.006), v2.Position, 52 + 6 * a2
    end,
}
__real_registers[36] = {
    scene = 1,
    run = function(a1, a2) -- Line: 451; upvalues: u7624 (val), shake (val)
        local v1 = u7624 * CFrame.new(0, 0.3, -0.8)
        local v2 = math.tanh((a2 - 0.5) * 7) / 0.9981778976111987

        return (CFrame.lookAt(v1 * (Vector3.new(3.4, 0.9 - v2 * 0.5, v2 * 36)), v1.Position, u7624.UpVector))
            * shake(a1, 0.008), v1.Position, 62 - (1 - v2 * v2) * 4
    end,
}
__real_registers[37] = {
    scene = 1,
    run = function(a1, a2) -- Line: 460; upvalues: u7624 (val), shake (val)
        local v1 = u7624 * CFrame.new(0, 0.3, -0.8)
        return (CFrame.lookAt(v1 * (Vector3.new(10 - 2 * a2, -1.2, 2 - 5 * a2)), (v1 * CFrame.new(0, 0, -2)).Position, u7624.UpVector))
            * shake(a1, 0.006), v1.Position, 48 + 8 * a2
    end,
}
__real_registers[38] = {
    scene = 1,
    run = function(a1, a2) -- Line: 468; upvalues: u7624 (val), shake (val)
        local v1 = u7624 * CFrame.new(0, 0.3, -0.8)
        return (CFrame.lookAt(v1 * (Vector3.new(1.6 - 3.2 * a2, math.sin(a2 * 3.141592653589793) * 0.7 + 1.5, 10 - 3 * a2)), v1 * Vector3.new(0, 0, -60), u7624.UpVector))
            * shake(a1, 0.008), v1.Position, 58 - 6 * a2
    end,
}
__real_registers[39] = {
    scene = 1,
    run = function(a1, a2) -- Line: 476; upvalues: u7624 (val), shake (val)
        local v1 = u7624 * CFrame.new(0, 0.3, -0.8)
        return (CFrame.lookAt(v1 * (Vector3.new(3, -5 + 2 * a2, -12 + 4 * a2)), v1.Position, u7624.UpVector))
            * shake(a1, 0.006), v1.Position, 58 - 6 * a2
    end,
}
u7692[1] = __real_registers[35]
u7692[2] = __real_registers[36]
u7692[3] = __real_registers[37]
u7692[4] = __real_registers[38]
u7692[5] = __real_registers[39]
local u7696 = {}
__real_registers[36] = {
    scene = 2,
    arrive = true,
    run = function(a1, a2) -- Line: 487; upvalues: u7620 (val), Position (ref), shake (val)
        return (CFrame.lookAt(u7620 * Vector3.new(9 - 2 * a2, 1.4 + 0.8 * a2, 8 - 2 * a2), Position:Lerp(u7620 * Vector3.new(0, -2, -30), 0.12), u7620.UpVector))
            * shake(a1, 0.004), Position, 52 - 6 * a2
    end,
}
__real_registers[37] = {
    scene = 2,
    run = function(a1, a2) -- Line: 495; upvalues: u7620 (val), shake (val)
        return (CFrame.lookAt(u7620 * Vector3.new(1.6, 2.6 - 0.6 * a2, 13 - 4.5 * a2), u7620 * Vector3.new(0, -0.8 - 1.2 * a2, -45), u7620.UpVector))
            * shake(a1, 0.004), u7620 * Vector3.new(0, 1, 0), 50
    end,
}
__real_registers[38] = {
    scene = 2,
    run = function(a1, a2) -- Line: 503; upvalues: u7620 (val), shake (val)
        local v1 = a2 * a2
        return (CFrame.lookAt(u7620 * Vector3.new(0.9 + 3 * v1, 2.2 + 7 * v1, 3.4 + 34 * v1), u7620 * Vector3.new(0, 0.4 - 3 * v1, -6 - 40 * v1), u7620.UpVector))
            * shake(a1, 0.003), u7620.Position, 36 + 22 * a2
    end,
}
__real_registers[39] = {
    scene = 2,
    run = function(a1, a2) -- Line: 512; upvalues: u7620 (val), shake (val)
        return (CFrame.lookAt(u7620 * Vector3.new(-5 + 1.5 * a2, -1.5 + 2 * a2, 10 - 2 * a2), u7620 * Vector3.new(1, 0.5, -40), u7620.UpVector))
            * shake(a1, 0.004), u7620 * Vector3.new(0, 1, 0), 46
    end,
}

do
    __real_registers[40] = {
        scene = 2,
        run = function(a1, a2) -- Line: 520; upvalues: u7620 (val), shake (val)
            local v1 = math.rad(-55 + 110 * a2)
            return (CFrame.lookAt(u7620 * Vector3.new(math.sin(v1) * 13, 3.2 - 1.2 * a2, (math.cos(v1)) * 13 - 1.5), u7620 * Vector3.new(0, -1.5, -30), u7620.UpVector))
                * shake(a1, 0.004), u7620.Position, 52
        end,
    }
    u7696[1] = __real_registers[36]
    u7696[2] = __real_registers[37]
    u7696[3] = __real_registers[38]
    u7696[4] = __real_registers[39]
    u7696[5] = __real_registers[40]
end

local font = UIStyle.font
local spaced = UIStyle.spaced
local u7700 = Color3.new(1, 1, 1)
__real_registers[39] = Color3.fromRGB(8, 8, 10)
local FAST = UIStyle.FAST

local function v50() -- Line: 543; upvalues: Shared (val)
    return require(Shared:WaitForChild("GamepadUI")).isPad()
end

local function v51(a1) -- Line: 546; upvalues: Shared (val), GuiService (val); types: a1: userdata?
    if require(Shared:WaitForChild("GamepadUI")).isPad() then
        GuiService.SelectedObject = a1
    end
end

do
    __real_registers[41] = os.clock()

    while CurrentCamera.ViewportSize.X < 100 do
        if not (os.clock() - __real_registers[41] < 5) then
            break
        end

        task.wait()
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MainMenu"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 10
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local UIScale = Instance.new("UIScale")
UIScale.Parent = ScreenGui
local u7714 = UIStyle.menuKit(1)
local EDGE = UIStyle.EDGE
local thick = u7714.thick
__real_registers[42] = u7714.edge
__real_registers[43] = u7714.feel
local ghost = u7714.ghost
__real_registers[44] = u7714.primary

local function rescale() -- Line: 573; upvalues: UIScale (val), UIStyle (val), u7714 (val)
    UIScale.Scale = UIStyle.menuScale()
    u7714.resize(UIScale.Scale)
end

UIScale.Scale = UIStyle.menuScale()

u7714.resize(UIScale.Scale)

local ScreenGui_2 = Instance.new("ScreenGui")
ScreenGui_2.Name = "MainMenuSafeArea"
ScreenGui_2.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
ScreenGui_2.ResetOnSpawn = false
ScreenGui_2.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = Color3.new(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.ZIndex = 50
Frame.Parent = ScreenGui
local BAR = UIStyle.BAR
local u7734 = UIStyle.menuBars(ScreenGui)
local Frame_2 = Instance.new("Frame")
Frame_2.Size = UDim2.fromScale(1, 1)
Frame_2.BackgroundColor3 = Color3.new(0, 0, 0)
Frame_2.BackgroundTransparency = 1
Frame_2.BorderSizePixel = 0
Frame_2.ZIndex = 2
Frame_2.Parent = ScreenGui
local Frame_3 = Instance.new("Frame")
Frame_3.Size = UDim2.fromScale(1, 1)
Frame_3.BackgroundColor3 = Color3.new(1, 1, 1)
Frame_3.BackgroundTransparency = 1
Frame_3.BorderSizePixel = 0
Frame_3.ZIndex = 2
Frame_3.Parent = ScreenGui

UIStyle.menuShade(ScreenGui)

local Frame_4 = Instance.new("Frame")
Frame_4.Name = "Column"
Frame_4.BackgroundTransparency = 1
Frame_4.AnchorPoint = Vector2.new(0, 0.5)
Frame_4.Size = UDim2.fromOffset(420, 520)
Frame_4.Position = UDim2.new(0, 80, 0.5, 0)
Frame_4.ZIndex = 5
Frame_4.Parent = ScreenGui
local u7741 = {}

local function u537() -- Line: 625
end

local function placeColumn()
    -- Line: 626
    -- upvalues: Frame_4 (val), UIStyle (val), ScreenGui_2 (val), UIScale (val), u7741 (val), u537 (ref)
    Frame_4.Position = UIStyle.menuColumn(ScreenGui_2, UIScale.Scale)

    for i, j in u7741 do
        j.Position = UDim2.new(j.Position.X, UDim.new(0.5, Frame_4.Position.Y.Offset))
    end

    u537()
end

local function v56() -- Line: 634; upvalues: UIScale (val), UIStyle (val), u7714 (val), placeColumn (val)
    UIScale.Scale = UIStyle.menuScale()
    u7714.resize(UIScale.Scale)
    placeColumn()
end

table.insert(u7594, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(v56)))
table.insert(u7594, ((ScreenGui_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(placeColumn)))
table.insert(u7594, ((GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(v56)))

do
    __real_registers[45] = Instance.new("UIListLayout")
    __real_registers[45].Padding = UDim.new(0, 0)
    __real_registers[45].SortOrder = Enum.SortOrder.LayoutOrder
    __real_registers[45].Parent = Frame_4
end

local u7745 = {}

local function v58(a1, a2) -- Line: 647; upvalues: Frame_4 (val); types: a1: number, a2: number
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromOffset(420, a1)
    Frame.LayoutOrder = a2
    Frame.ZIndex = 5
    Frame.Parent = Frame_4

    return Frame
end

local function v59(a1, a2, a3, a4, a5, a6)
    -- Line: 656
    -- upvalues: font (val), u7745 (val)
    -- types: a1: userdata, a2: string, a4: number, a5: userdata, a6: number
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.FontFace = font(a3)
    TextLabel.Text = a2
    TextLabel.TextColor3 = a5
    TextLabel.TextTransparency = a6
    TextLabel.TextSize = a4
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.ZIndex = 6
    TextLabel.Parent = a1

    table.insert(u7745, TextLabel)

    return TextLabel
end

local u7748 = {}
__real_registers[46] = Instance.new("Frame")
__real_registers[46].BackgroundTransparency = 1
__real_registers[46].Size = UDim2.fromOffset(420, 24)
__real_registers[46].LayoutOrder = 0
__real_registers[46].ZIndex = 5
__real_registers[46].Parent = Frame_4

v59(__real_registers[46], spaced("A GALAXY OF FOUR NATIONS"), Enum.FontWeight.Medium, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 12 else 20, u7700, 0.45)

__real_registers[46] = Instance.new("Frame")
__real_registers[46].BackgroundTransparency = 1
__real_registers[46].Size = UDim2.fromOffset(420, 62)
__real_registers[46].LayoutOrder = 1
__real_registers[46].ZIndex = 5
__real_registers[46].Parent = Frame_4
__real_registers[47] = v59(__real_registers[46], spaced(__real_registers[24][1]), Enum.FontWeight.Light, 56, u7700, 0)
__real_registers[48] = Instance.new("Frame")
__real_registers[48].BackgroundTransparency = 1
__real_registers[48].Size = UDim2.fromOffset(420, 46)
__real_registers[48].LayoutOrder = 2
__real_registers[48].ZIndex = 5
__real_registers[48].Parent = Frame_4
__real_registers[46] = v59(__real_registers[48], spaced(__real_registers[24][2]), Enum.FontWeight.Light, 36, u7700, 0)
__real_registers[46].TextScaled = true
__real_registers[48] = Instance.new("UITextSizeConstraint")
__real_registers[48].MaxTextSize = 36
__real_registers[48].Parent = __real_registers[46]
__real_registers[48] = {__real_registers[47], __real_registers[46]}
__real_registers[49] = nil

do
    __real_registers[50] = nil

    for i, j in __real_registers[48], __real_registers[49], __real_registers[50] do
        u7748[j] = true
        j.MaxVisibleGraphemes = 0
        __real_registers[19] = u7714.shine
        __real_registers[20] = if j ~= __real_registers[47] then 5.3 else 5

        __real_registers[19](j, __real_registers[20])
    end
end

__real_registers[46] = Instance.new("Frame")
__real_registers[46].BackgroundTransparency = 1
__real_registers[46].Size = UDim2.fromOffset(420, 34)
__real_registers[46].LayoutOrder = 3
__real_registers[46].ZIndex = 5
__real_registers[46].Parent = Frame_4

table.insert(u7745, (UIStyle.menuRule(__real_registers[46], (UDim2.fromOffset(0, 16)))))

__real_registers[47] = v59(__real_registers[46], spaced(__real_registers[24][3]), Enum.FontWeight.Medium, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 17 else 20, __real_registers[25], 0)
__real_registers[47].Position = UDim2.fromOffset(54, 0)
__real_registers[47].Size = UDim2.new(1, -54, 1, 0)
__real_registers[48] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    26
else
    6
v59 = Instance.new("Frame")
v59.BackgroundTransparency = 1
v59.Size = UDim2.fromOffset(420, __real_registers[48])
v59.LayoutOrder = 4
v59.ZIndex = 5
v59.Parent = Frame_4
__real_registers[48] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    82
else
    106
__real_registers[25] = Instance.new("Frame")
__real_registers[25].BackgroundTransparency = 1
__real_registers[25].Size = UDim2.fromOffset(420, __real_registers[48])
__real_registers[25].LayoutOrder = 5
__real_registers[25].ZIndex = 5
__real_registers[25].Parent = Frame_4
local u4724 = Instance.new("TextButton")
__real_registers[48] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    UDim2.fromOffset(290, 64)
else
    UDim2.fromOffset(320, 90)
u4724.Size = __real_registers[48]
u4724.Position = UDim2.fromOffset(0, 6)
u4724.FontFace = font(Enum.FontWeight.SemiBold)
u4724.Text = spaced("PLAY")
u4724.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 22 else 28
u4724.ZIndex = 6

__real_registers[44](u4724)

u4724.Parent = __real_registers[25]
table.insert(u7745, u4724)

__real_registers[25] = function(a1, a2)
    -- Line: 714
    -- upvalues: UserInputService (val), u7714 (val), Frame_4 (val), u7745 (val), CurrentCamera (val), UIScale (val)
    -- types: a1: string, a2: number
    local v1

    if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
        local textButton = u7714.textButton
        local Frame = Instance.new("Frame")
        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.fromOffset(420, 38)
        Frame.LayoutOrder = a2
        Frame.ZIndex = 5
        Frame.Parent = Frame_4
        v1 = textButton(Frame, a1, UDim2.fromOffset(210, 32), false)

        table.insert(u7745, v1)

        return v1
    end

    local v2 = if not (CurrentCamera.ViewportSize.X / UIScale.Scale < 740) then 4 else 2
    local Small = Frame_4:FindFirstChild("Small")

    if Small and v2 <= #Small:GetChildren() then
        Small.Name = "SmallFull"
        Small = nil
    end

    if not Small then
        v2 = Instance.new("Frame")
        v2.BackgroundTransparency = 1
        v2.Size = UDim2.fromOffset(420, 80)
        v2.LayoutOrder = a2
        v2.ZIndex = 5
        v2.Parent = Frame_4
    else
        v2 = Small
    end

    v2.Name = "Small"
    v1 = {
        ["Planned Features"] = "PLANNED",
        ["Update Log"] = "UPDATES",
        Controls = "CONTROLS",
        Leaderboard = "LEADERS",
    }
    local v3 = u7714.textButton(v2, a1, UDim2.fromOffset(150, 74), true)
    v3.Position = UDim2.fromOffset((#v2:GetChildren() - 1) * 160, 0)
    v2 = v3:FindFirstChildOfClass("TextLabel")
    local v4 = v1[a1] or a1
    local v5 = UDim2.new(1, -32, 1, 0)
    local Center = Enum.TextXAlignment.Center
    v2.Text = v4
    v2.Size = v5
    v2.TextXAlignment = Center

    for i, j in v3:GetChildren() do
        if j:IsA("TextLabel") and j ~= v2 then
            j.Visible = false
        end
    end

    table.insert(u7745, v3)

    return v3
end

local u907 = {
    "Move  left thumb stick   ·   Look  drag the right side of the screen",
    "Jump  the jump button   ·   Double-tap jump to launch the Starfall Rig, again to cut thrust",
    "Fight  ATTACK, HEAVY and BLOCK (bottom right)   ·   RUN and DASH   ·   Padlock  locks the camera behind you",
    "Hotbar  tap a slot   ·   Hold a slot, then drag to reorder   ·   DROP button drops what you carry",
    "Prompts  tap the prompt that appears (hold it for hold prompts)",
    "Shoulder guns  the small gun circle, then FIRE   ·   Wrench  tap its prompt to move or take apart",
    "Team PvP  the small crossed-swords circle   ·   Build a station anywhere  the hammer button at the top",
    "Mutant  RAGE to change, END to change back   ·   In the form, hold jump to charge a leap",
    "Panels  tap X or tap outside the panel to close it",
}
local u4765 = Instance.new("CanvasGroup")
u4765.AnchorPoint = Vector2.new(0, 0.5)
u4765.Size = UDim2.fromOffset(440, 320)

function u537()
    -- Line: 784
    -- upvalues: CurrentCamera (val), UIScale (val), u4724 (val), u7745 (val), Frame_4 (val), u4765 (val)
    local Customize
    local v1 = CurrentCamera.ViewportSize.X / UIScale.Scale
    local v2 = u4724.Size.X.Offset + 20
    local v3 = nil
    local v4 = nil

    for i, j in u7745, v3, v4 do
        Customize = j:FindFirstChild("Customize") or j:FindFirstChild("Builds")

        if Customize and Customize:IsA("GuiObject") and Customize.Visible then
            v2 = math.max(v2, j.Size.X.Offset + Customize.Size.X.Offset + 30)
        end
    end

    local v5 = math.max(Frame_4.Position.X.Offset + v2, (math.min(v1 * 0.64 - 220, v1 - 460)))
    v2 = UDim2.new(0, v5, 0.5, Frame_4.Position.Y.Offset)
    v3 = math.min(440, v1 - v5 - 20)

    if not (v3 < 370) then
        u4765.AnchorPoint = Vector2.new(0, 0.5)
        u4765.Size = UDim2.fromOffset(v3, 320)
    else
        u4765.AnchorPoint = Vector2.new(0.5, 0.5)
        v2 = UDim2.new(0.5, 0, 0.5, 0)
        u4765.Size = UDim2.fromOffset(math.min(440, v1 - 40), 320)
    end

    u4765:SetAttribute("Home", v2)

    u4765.Position = v2
end

u4765.BackgroundColor3 = __real_registers[39]
u4765.BackgroundTransparency = 0.18
u4765.Visible = false
u4765.ZIndex = 20
__real_registers[49] = Instance.new("UICorner")
__real_registers[49].CornerRadius = UDim.new(0, 4)
__real_registers[49].Parent = u4765

__real_registers[42](u4765, 0.6)

local UIScale_2 = Instance.new("UIScale")
UIScale_2.Parent = u4765

UIStyle.menuTopLine(u4765)

local TextLabel = Instance.new("TextLabel")
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.fromOffset(28, 22)
TextLabel.Size = UDim2.new(1, -80, 0, 26)
TextLabel.FontFace = font(Enum.FontWeight.Medium)
TextLabel.TextColor3 = u7700
TextLabel.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    16
else
    20
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.ZIndex = 21
TextLabel.Parent = u4765

do
    __real_registers[51] = Instance.new("Frame")
    __real_registers[51].Position = UDim2.fromOffset(28, 58)
    __real_registers[51].Size = UDim2.fromOffset(40, 2)
    __real_registers[51].BackgroundColor3 = ACCENT
    __real_registers[51].BorderSizePixel = 0
    __real_registers[51].ZIndex = 21
    __real_registers[51].Parent = u4765
end

local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.Size = UDim2.new(1, -12, 0, 0)
TextLabel_2.AutomaticSize = Enum.AutomaticSize.Y
TextLabel_2.FontFace = font(Enum.FontWeight.Regular)
TextLabel_2.TextColor3 = Color3.fromRGB(200, 200, 210)
TextLabel_2.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    15
else
    20
TextLabel_2.TextWrapped = true
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
TextLabel_2.LineHeight = 1.4
TextLabel_2.ZIndex = 21

do
    __real_registers[52] = Instance.new("ScrollingFrame")
    __real_registers[52].BackgroundTransparency = 1
    __real_registers[52].BorderSizePixel = 0
    __real_registers[52].Position = UDim2.fromOffset(28, 76)
    __real_registers[52].Size = UDim2.new(1, -44, 1, -96)
    __real_registers[52].CanvasSize = UDim2.new()
    __real_registers[52].AutomaticCanvasSize = Enum.AutomaticSize.Y
    __real_registers[52].ScrollingDirection = Enum.ScrollingDirection.Y
    __real_registers[52].ScrollBarThickness = 3
    __real_registers[52].ScrollBarImageColor3 = u7700
    __real_registers[52].ScrollBarImageTransparency = 0.6
    __real_registers[52].ZIndex = 21
    __real_registers[52].Parent = u4765
    TextLabel_2.Parent = __real_registers[52]
end

local TextButton = Instance.new("TextButton")
TextButton.AnchorPoint = Vector2.new(1, 0)
TextButton.Position = UDim2.new(1, -16, 0, 16)
__real_registers[19] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    UDim2.fromOffset(34, 34)
else
    UDim2.fromOffset(64, 64)
TextButton.Size = __real_registers[19]
TextButton.Text = ""
TextButton.ZIndex = 22

for k, n in {45, -45} do
    __real_registers[21] = Instance.new("Frame")
    __real_registers[21].AnchorPoint = Vector2.new(0.5, 0.5)
    __real_registers[21].Position = UDim2.fromScale(0.5, 0.5)
    __real_registers[21].Size = UDim2.fromOffset(14, 2)
    __real_registers[21].Rotation = n
    __real_registers[21].BackgroundColor3 = u7700
    __real_registers[21].BorderSizePixel = 0
    __real_registers[21].ZIndex = 23
    __real_registers[21].Parent = TextButton
end

ghost(TextButton, 0.6)

TextButton.Parent = u4765
__real_registers[19] = UserInputService.PreferredInput == Enum.PreferredInput.Touch

do
    local TextButton_2 = Instance.new("TextButton")
    TextButton_2.Name = "ReduceFlashing"
    TextButton_2.Position = UDim2.fromOffset(28, 74)
    TextButton_2.Size = UDim2.fromOffset(if not __real_registers[19] then 240 else 300, if not __real_registers[19] then 30 else 44)
    TextButton_2.FontFace = font(Enum.FontWeight.Medium)
    TextButton_2.TextColor3 = u7700
    TextButton_2.TextSize = if not __real_registers[19] then 13 else 18
    TextButton_2.ZIndex = 22
    TextButton_2.Visible = false

    __real_registers[20] = function() -- Line: 898; upvalues: TextButton_2 (val), spaced (val), LocalPlayer (val)
        TextButton_2.Text = (spaced("REDUCE FLASHING"))
            .. "    " .. (if not (LocalPlayer:GetAttribute("ReduceFlashing") == true) then "OFF" else "ON")
    end

    TextButton_2.Text = (spaced("REDUCE FLASHING"))
        .. "    " .. (if not (LocalPlayer:GetAttribute("ReduceFlashing") == true) then "OFF" else "ON")
    _, u1216 = ghost(
        TextButton_2,
        0.6,
        function() -- Line: 895; upvalues: LocalPlayer (val)
            return LocalPlayer:GetAttribute("ReduceFlashing") == true
        end
    )

    TextButton_2.Activated:Connect(function()
        -- Line: 903
        -- upvalues: LocalPlayer (val), TextButton_2 (val), spaced (val), u1216 (val)
        LocalPlayer:SetAttribute("ReduceFlashing", not (LocalPlayer:GetAttribute("ReduceFlashing") == true))

        if _G.SaveSettings then
            _G.SaveSettings()
        end

        TextButton_2.Text = (spaced("REDUCE FLASHING"))
            .. "    " .. (if not (LocalPlayer:GetAttribute("ReduceFlashing") == true) then "OFF" else "ON")
        u1216()
    end)

    TextButton_2.Parent = u4765
end

u4765.Parent = ScreenGui
local u1239 = nil
local u5247 = nil

for m, i5 in {
    {name = "Planned Features", lines = __real_registers[27]},
    {name = "Update Log", lines = __real_registers[26]},
    {
        name = "Controls",
        lines = {
            "Move  WASD   ·   Jump  Space (A)",
            "Sprint  Shift (L3)   ·   Dash  Q (B)   ·   Shift lock  Alt (R3)",
            "Punch  Click (R2)   ·   Heavy  R (Y)   ·   Block  F (L2)",
            "Sword  Click for a 4-hit combo   ·   Heavy slash  R (Y)",
            "Hotbar  1-9 (R1 / L1)   ·   Use  E (X)   ·   Drop  B (D-pad down)",
            "Drop held item  Backspace (D-pad down; hold for the stack)   ·   Drag hotbar slots to reorder",
            "Spear and bow  aim with right click (L2), throw with click (R2)",
            "Wrench at your building  hold G (R3) to move   ·   hold X (Y) to take apart",
            "Shoulder guns  Z (D-pad left)   ·   Fire  Click (R2)   ·   Mutant rage  0 (D-pad up)",
            "Profile  P (View / Touchpad)   ·   Panels: B closes, R1 / L1 switch tabs",
            "Starfall Rig  V (D-pad right)   ·   Up / down  Space / Ctrl   ·   Boost  Shift",
            "Ships and mechs  E (D-pad left) to get out   ·   the rest shows on screen",
            "On a phone, drag to look and use the buttons. Double-tap jump to fly the rig.",
        },
    },
} do
    local name = i5.name
    local lines = i5.lines
    local u6467 = __real_registers[25](name, m + 6)

    u6467.Activated:Connect(function()
        -- Line: 920
        -- upvalues: name (val), UserInputService (val), u4765 (val), u6467 (val), Shared (val), GuiService (val)
        -- upvalues: u1239 (ref), u5247 (ref), TextLabel (val), spaced (val), lines (val), u907 (val), TextLabel_2 (val)
        -- upvalues: UIScale_2 (val), TweenService (val)
        if name == "Controls"
            and UserInputService.PreferredInput ~= Enum.PreferredInput.Touch
            and workspace:GetAttribute("TouchTest") ~= true
            and _G.OpenSettings then
            u4765.Visible = false
            _G.OpenSettings(
                "Controls",
                function() -- Line: 926; upvalues: u6467 (upval), Shared (upval), GuiService (upval)
                    local v1 = u6467

                    if require(Shared:WaitForChild("GamepadUI")).isPad() then
                        GuiService.SelectedObject = v1
                    end
                end
            )

            return
        end

        if u4765.Visible and u1239 == name then
            u4765.Visible = false
            return
        end

        u1239 = name
        u5247 = u6467
        TextLabel.Text = spaced(string.upper(name))
        local v1 = lines

        if name == "Controls" then
            if UserInputService.PreferredInput == Enum.PreferredInput.Touch
                or workspace:GetAttribute("TouchTest") == true then
                v1 = u907
            end
        end

        TextLabel_2.Text = table.concat(v1, "\n\n")
        local Parent = TextLabel_2.Parent
        local ReduceFlashing = u4765:FindFirstChild("ReduceFlashing")

        if ReduceFlashing then
            ReduceFlashing.Visible = name == "Controls"
        end

        if Parent and Parent:IsA("ScrollingFrame") then
            local v2
            Parent.CanvasPosition = Vector2.zero
            Parent.Position = UDim2.fromOffset(28, if not ReduceFlashing then 76 else if not ReduceFlashing.Visible then 76 else 74 + ReduceFlashing.Size.Y.Offset + 12)
            Parent.Size = UDim2.new(1, -44, 1, -(v2 + 20))
        end

        u4765.Visible = true
        u4765.GroupTransparency = 1
        UIScale_2.Scale = 0.96
        local Attribute = u4765:GetAttribute("Home")
        u4765.Position = Attribute - UDim2.fromOffset(14, 0)
        v1 = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        TweenService:Create(
            u4765,
            v1,
            {GroupTransparency = 0, Position = Attribute}
        ):Play()

        TweenService:Create(
            UIScale_2,
            v1,
            {Scale = 1}
        ):Play()
    end)
end

TextButton.Activated:Connect(function()
    -- Line: 965
    -- upvalues: u4765 (val), u5247 (ref), Shared (val), GuiService (val)
    u4765.Visible = false
    local v1 = u5247

    if require(Shared:WaitForChild("GamepadUI")).isPad() then
        GuiService.SelectedObject = v1
    end
end)

__real_registers[48] = function(a1, a2, a3, a4, a5)
    -- Line: 972
    -- upvalues: font (val), spaced (val), u7700 (val), UserInputService (val), ghost (val), u4765 (val), Shared (val)
    -- upvalues: GuiService (val)
    -- types: a1: userdata, a2: CFrame, a3: CFrame, a4: number, a5: function?
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "Shop"
    TextButton.Position = a2
    TextButton.Size = a3
    TextButton.FontFace = font(Enum.FontWeight.SemiBold)
    TextButton.Text = spaced("SHOP")
    TextButton.TextColor3 = u7700
    TextButton.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        14
    else
        20
    TextButton.ZIndex = a4

    ghost(TextButton, 0.6)

    TextButton.Activated:Connect(function()
        -- Line: 983
        -- upvalues: a5 (val), u4765 (upval), TextButton (val), Shared (upval), GuiService (upval)
        local OpenShop = _G.OpenShop

        if OpenShop then
            if not a5 or a5() then
                u4765.Visible = false
                OpenShop(
                    TextButton,
                    function() -- Line: 987; upvalues: TextButton (upval), Shared (upval), GuiService (upval)
                        local v1 = TextButton

                        if require(Shared:WaitForChild("GamepadUI")).isPad() then
                            GuiService.SelectedObject = v1
                        end
                    end
                )
            end
        end
    end)

    TextButton.Parent = a1

    return TextButton
end

if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
    __real_registers[2] = Instance.new("Frame")
    __real_registers[2].BackgroundTransparency = 1
    __real_registers[2].Size = UDim2.fromOffset(420, 50)
    __real_registers[2].LayoutOrder = 6
    __real_registers[2].ZIndex = 5
    __real_registers[2].Parent = Frame_4

    table.insert(u7745, 7, (__real_registers[48](__real_registers[2], UDim2.new(), UDim2.fromOffset(215, 42), 6)))
else
    __real_registers[2] = Instance.new("Frame")
    __real_registers[2].BackgroundTransparency = 1
    __real_registers[2].Size = UDim2.fromOffset(420, 80)
    __real_registers[2].LayoutOrder = 6
    __real_registers[2].ZIndex = 5
    __real_registers[2].Parent = Frame_4

    table.insert(u7745, 7, (__real_registers[48](__real_registers[2], UDim2.new(), UDim2.fromOffset(220, 74), 6)))
end

__real_registers[20] = u7745[7]

do
    local TextButton_3 = Instance.new("TextButton")
    TextButton_3.Name = "Builds"
    TextButton_3.Position = UDim2.new(1, 10, 0, 0)
    TextButton_3.Size = UDim2.new(0, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 150 else 190, 1, 0)
    TextButton_3.FontFace = font(Enum.FontWeight.SemiBold)
    TextButton_3.Text = spaced("BUILDS")
    TextButton_3.TextColor3 = u7700
    TextButton_3.TextSize = __real_registers[20].TextSize
    TextButton_3.ZIndex = 6

    ghost(TextButton_3, 0.6)

    __real_registers[2] = LocalPlayer:GetAttribute("VoidBuilds") or 0
    TextButton_3.Visible = __real_registers[2] > 0

    u537()

    table.insert(
        u7594,
        ((LocalPlayer:GetAttributeChangedSignal("VoidBuilds")):Connect(function()
            -- Line: 1014
            -- upvalues: TextButton_3 (val), LocalPlayer (val), u537 (ref)
            TextButton_3.Visible = 0 < (LocalPlayer:GetAttribute("VoidBuilds") or 0)
            u537()
        end))
    )

    TextButton_3.Activated:Connect(function() -- Line: 1020; upvalues: ReplicatedStorage (val), u4765 (val)
        local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local Voidmaw = Remotes and Remotes:FindFirstChild("Voidmaw")

        if Voidmaw and Voidmaw:IsA("RemoteEvent") then
            u4765.Visible = false
            Voidmaw:FireServer("builds")
        end
    end)

    TextButton_3.Parent = __real_registers[20]
end

__real_registers[20] = UserInputService.PreferredInput == Enum.PreferredInput.Touch
local TextButton_4 = Instance.new("TextButton")
TextButton_4.Name = "Character"
__real_registers[53] = if not __real_registers[20] then
    UDim2.fromOffset(250, 50)
else
    UDim2.fromOffset(270, 78)
TextButton_4.Size = __real_registers[53]
TextButton_4.FontFace = font(Enum.FontWeight.SemiBold)
TextButton_4.Text = spaced("CHARACTER")
TextButton_4.TextColor3 = u7700
TextButton_4.TextSize = if not __real_registers[20] then 16 else 22
TextButton_4.ZIndex = 6

ghost(TextButton_4, 0.6)

__real_registers[53] = Instance.new("Frame")
__real_registers[53].BackgroundTransparency = 1
__real_registers[53].Size = UDim2.fromOffset(420, if not __real_registers[20] then 58 else 84)
__real_registers[53].LayoutOrder = 5
__real_registers[53].ZIndex = 5
__real_registers[53].Parent = Frame_4
TextButton_4.Parent = __real_registers[53]

TextButton_4.Activated:Connect(function()
    -- Line: 1043
    -- upvalues: u4765 (val), TextButton_4 (val), Shared (val), GuiService (val)
    local OpenCharacter = _G.OpenCharacter

    if OpenCharacter then
        u4765.Visible = false
        OpenCharacter(
            TextButton_4,
            function() -- Line: 1047; upvalues: TextButton_4 (upval), Shared (upval), GuiService (upval)
                local v1 = TextButton_4

                if require(Shared:WaitForChild("GamepadUI")).isPad() then
                    GuiService.SelectedObject = v1
                end
            end
        )
    end
end)

table.insert(u7745, 7, TextButton_4)

do
    local PassInfo = require(Shared:WaitForChild("PassInfo"))
    local TextButton_5 = Instance.new("TextButton")
    TextButton_5.Name = "Customize"
    TextButton_5.Position = UDim2.new(1, 10, 0, 0)
    TextButton_5.Size = UDim2.new(0, if not __real_registers[20] then 190 else 230, 1, 0)
    TextButton_5.FontFace = font(Enum.FontWeight.SemiBold)
    TextButton_5.Text = spaced("CUSTOMIZE")
    TextButton_5.TextColor3 = u7700
    TextButton_5.TextSize = if not __real_registers[20] then 14 else 20
    TextButton_5.ZIndex = 6

    ghost(TextButton_5, 0.6)

    TextButton_5.Activated:Connect(function()
        -- Line: 1065
        -- upvalues: u4765 (val), TextButton_5 (val), Shared (val), GuiService (val)
        local OpenCustomize = _G.OpenCustomize

        if OpenCustomize then
            u4765.Visible = false
            OpenCustomize(function() -- Line: 1069; upvalues: TextButton_5 (upval), Shared (upval), GuiService (upval)
                local v1 = TextButton_5

                if require(Shared:WaitForChild("GamepadUI")).isPad() then
                    GuiService.SelectedObject = v1
                end
            end)
        end
    end)

    TextButton_5.Parent = TextButton_4
    TextButton_5.Visible = PassInfo.owns(LocalPlayer, "Customize")

    u537()

    table.insert(
        u7594,
        ((LocalPlayer:GetAttributeChangedSignal("Passes")):Connect(function()
            -- Line: 1074
            -- upvalues: TextButton_5 (val), PassInfo (val), LocalPlayer (val), u537 (ref)
            TextButton_5.Visible = PassInfo.owns(LocalPlayer, "Customize")
            u537()
        end))
    )
end

do
    local u1662 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
    local u1678 = __real_registers[25]("Leaderboard", 20)
    local u1679 = nil
    local u1680 = nil

    local function shut()
        -- Line: 1089
        -- upvalues: u1679 (ref), u1680 (ref), UIStyle (val), u1678 (val), Shared (val), GuiService (val)
        local v1 = u1679

        if v1 and v1.Visible then
            v1.Visible = false
            u1680.close()
            UIStyle.panelOpen(false, "MenuLeaderboard")

            if require(Shared:WaitForChild("GamepadUI")).isPad() then
                GuiService.SelectedObject = u1678
            end
        end
    end

    local function show()
        -- Line: 1098
        -- upvalues: u4765 (val), u1679 (ref), UIStyle (val), u1662 (val), font (val), spaced (val), u7700 (val)
        -- upvalues: ghost (val), shut (val), ScreenGui (val), UIScale (val), ScreenGui_2 (val), CurrentCamera (val)
        -- upvalues: u7594 (val), u1680 (ref), Shared (val)
        local v1
        u4765.Visible = false

        if not u1679 then
            v1 = Instance.new("Frame")
            v1.Name = "Leaderboard"
            v1.Size = UDim2.fromScale(1, 1)
            v1.BackgroundColor3 = UIStyle.INK
            v1.BackgroundTransparency = 0.15
            v1.BorderSizePixel = 0
            v1.Active = true
            v1.ZIndex = 30
            local TextButton = Instance.new("TextButton")
            TextButton.Name = "Back"
            local v2 = if not u1662 then UDim2.fromOffset(150, 40) else UDim2.fromOffset(200, 74)
            TextButton.Size = v2
            TextButton.FontFace = font(Enum.FontWeight.SemiBold)
            TextButton.Text = spaced("BACK")
            TextButton.TextColor3 = u7700
            TextButton.TextSize = if not u1662 then 14 else 20
            TextButton.ZIndex = 32

            ghost(TextButton, 0.6)
            TextButton.Activated:Connect(shut)

            TextButton.Parent = v1
            local Frame = Instance.new("Frame")
            Frame.Name = "Board"
            Frame.AnchorPoint = Vector2.new(0.5, 0)
            Frame.BackgroundTransparency = 1
            Frame.ZIndex = 31
            Frame.Parent = v1
            v1.Parent = ScreenGui

            local function place()
                -- Line: 1130
                -- upvalues: UIScale (upval), ScreenGui_2 (upval), CurrentCamera (upval), UIStyle (upval)
                -- upvalues: TextButton (val), Frame (val)
                local v1
                local Scale = UIScale.Scale
                local AbsoluteSize = ScreenGui_2.AbsoluteSize
                local ViewportSize = CurrentCamera.ViewportSize
                local v2 = math.max((ViewportSize.X - AbsoluteSize.X) / 2, 0) / Scale
                    + 20
                local v3 = UIStyle.menuInset() / Scale + 12
                local v4 = ViewportSize.X / Scale - v2 * 2
                local v5 = ViewportSize.Y / Scale
                TextButton.Position = UDim2.fromOffset(v2, v3)
                v2 = math.min(v4, 760)
                local v6 = (v4 - v2) / 2
                Frame.Position = UDim2.new(0.5, 0, 0, if not (TextButton.Size.X.Offset + 10 <= v6) then v3 + TextButton.Size.Y.Offset + 10 else v3)
                Frame.Size = UDim2.fromOffset(v2, (math.min(v5 - v1 - 16, 720)))
            end

            place()

            table.insert(
                u7594,
                ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                    -- Line: 1143
                    -- upvalues: place (val)
                    task.defer(place)
                end))
            )

            u1680 = require(Shared:WaitForChild("LeaderboardPanel")).mount(
                Frame,
                {}
            )
            u1679 = v1

            ScreenGui.Destroying:Connect(function() -- Line: 1148; upvalues: UIStyle (upval), u1680 (upval)
                UIStyle.panelOpen(false, "MenuLeaderboard")
                pcall(u1680.destroy)
            end)
        else
            v1 = u1679
        end

        v1.Visible = true
        u1680.open()
        UIStyle.panelOpen(true, "MenuLeaderboard", v1, v1:FindFirstChild("Back"), nil, shut)
    end

    u1678.Activated:Connect(show)

    if RunService:IsStudio() then
        __real_registers[54] = Instance.new("BindableFunction")
        __real_registers[54].Name = "LeaderboardTest"

        __real_registers[54].OnInvoke = function(a1)
            -- Line: 1161
            -- upvalues: show (val), shut (val)
            -- types: a1: boolean
            (if not a1 then shut else show)()
        end

        __real_registers[54].Parent = ScreenGui
    end
end

__real_registers[25] = 0

for i6, i7 in Frame_4:GetChildren() do
    if i7:IsA("Frame") then
        __real_registers[25] = __real_registers[25] + i7.Size.Y.Offset
    end
end

Frame_4.Size = UDim2.fromOffset(420, __real_registers[25])
local u5267 = {}

for i8, i9 in u7745 do
    u5267[i9] = i9.Position
    i9.Position = i9.Position - UDim2.fromOffset(40, 0)
    i9.Visible = false
end

ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
__real_registers[33] = v41()
local u5610 = __real_registers[33]:FindFirstChild("HumanoidRootPart")
u7616.Parent = CurrentCamera
Folder.Parent = workspace
local u5294 = {}

for i10, i11 in __real_registers[23]:GetChildren() do
    if i11:IsA("SunRaysEffect") then
        if i11.Enabled then
            i11.Enabled = false
            table.insert(u5294, i11)
        end
    elseif i11:IsA("BloomEffect") and i11.Enabled then
        i11.Enabled = false
        table.insert(u5294, i11)
    end
end

local u4647 = {}
__real_registers[53] = workspace:WaitForChild("PlanetGround", 5)

if __real_registers[53] then
    for i12, i13 in __real_registers[53]:GetChildren() do
        if i13:IsA("BasePart") and string.find(i13.Name, "^PlanetStandIn") then
            i13.LocalTransparencyModifier = 1
            table.insert(u4647, i13)
        end
    end
end

local u1881 = {"dip", "whip", "shutter"}
local zero = Vector2.zero
local u1886 = nil
local u1887 = nil
local u1888 = {0, 0}
local u1894 = u7692[1]
local u1895 = 1
local u1897 = os.clock()
local u5314 = true
local u5334 = nil

local function nextShot()
    -- Line: 1226
    -- upvalues: u1895 (ref), u7692 (val), u7696 (val), u1888 (val), u1894 (ref), u1897 (ref), u7628 (val), u7632 (val)
    u1895 = if u1895 ~= 1 then 1 else 2
    local v1 = if u1895 ~= 1 then u7696 else u7692
    local v2 = u1895
    u1888[v2] = u1888[u1895] % #v1 + 1
    u1894 = v1[u1888[u1895]]
    u1897 = os.clock()
    u7628.Enabled = u1895 == 1
    u7632.Enabled = u1895 == 2
end

u1895 = 2
u1895 = if u1895 ~= 1 then 1 else 2
__real_registers[55] = if u1895 ~= 1 then u7696 else u7692
u1888[u1895] = u1888[u1895] % #__real_registers[55] + 1
u1894 = __real_registers[55][u1888[u1895]]
u1897 = os.clock()
u7628.Enabled = u1895 == 1
u7632.Enabled = u1895 == 2
__real_registers[55] = _G
__real_registers[55].MenuStage = {
    hero = __real_registers[33],
    grade = u7616,
    hide = function(a1) -- Line: 1238; upvalues: ScreenGui (val), u7616 (val); types: a1: boolean
        ScreenGui.Enabled = not a1
        u7616.Enabled = not a1
    end,
}

local function fadeBlack(a1, a2)
    -- Line: 1242
    -- upvalues: TweenService (val), Frame (val)
    -- types: a1: number, a2: number
    local v1 = TweenService:Create(
        Frame,
        TweenInfo.new(a2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        {BackgroundTransparency = a1}
    )
    v1:Play()

    return v1
end

RunService:BindToRenderStep(
    "MainMenu",
    Enum.RenderPriority.Camera.Value + 2,
    function()
        -- Line: 1248
        -- upvalues: u5314 (ref), u5334 (ref), u5610 (val), u7620 (val), Angles (val), hoverPose (val), u7672 (val)
        -- upvalues: u7664 (val), u7636 (val), capePose (val), Position (ref), u1897 (ref), CurrentCamera (val)
        -- upvalues: u1895 (ref), u7624 (val), flyPose (val), u7668 (val), u1894 (ref), applyPose (val), u1886 (ref)
        -- upvalues: u1887 (ref), UserInputService (val), Shared (val), zero (ref), u7590 (val)
        local v1, v2, v3, v4, v5, v6, v7

        if not u5314 then
            return
        end

        local v8 = os.clock()
        local MenuStage = _G.MenuStage

        if MenuStage and MenuStage.cam and not u5334 then
            u5610.CFrame = u7620 * CFrame.new(0, math.sin(v8 * 0.9) * 0.2, 0)
                * Angles(-0.06, math.noise(v8 * 0.1, 6.1) * 0.1, math.sin(v8 * 0.6) * 0.03)
            hoverPose(v8, u7672)

            for i, j in u7664 do
                v7 = u7672[j]
                v1 = u7636[j]

                if v1 then
                    v1.motor.Transform = v1.c0ri * v7 * v1.c0r
                end
            end

            capePose(0.22, 0.08, 1.3, v8)

            Position = u5610.Position
            u1897 = v8
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            v3, v4 = MenuStage.cam(u5610.CFrame)
            CurrentCamera.CFrame = v3
            CurrentCamera.FieldOfView = v4

            return
        end

        local v9 = v8 - u1897
        local v10 = math.clamp(v9 / 8, 0, 1)
        v10 = v10 * v10 * (3 - v10 * 2) * 0.5 + v10 * 0.5

        if u1895 ~= 1 then
            v2 = u7620
                * CFrame.new(math.noise(v8 * 0.2, 1.7) * 0.6, math.sin(v8 * 0.9) * 0.35 + math.noise(v8 * 0.15, 3.3) * 0.2, -v9 * 0.35)
                * Angles(math.sin(v8 * 0.7) * 0.02 + -0.2, math.noise(v8 * 0.1, 6.1) * 0.12, math.sin(v8 * 0.6) * 0.04)
            hoverPose(v8, u7672)

            v3 = if not u1894.arrive then 1 else math.clamp(v9 / 3.4, 0, 1)

            if not (v3 < 1) then
                local v11, v12
                u5610.CFrame = v2

                for k, n in u7664 do
                    v11 = u7672[n]
                    v12 = u7636[n]

                    if v12 then
                        v12.motor.Transform = v12.c0ri * v11 * v12.c0r
                    end
                end

                capePose(0.22, 0.08, 1.3, v8)
            else
                v4 = (1 - v3) ^ 3
                v5 = u7620 * Vector3.new(-9, 9, 30) - u7620.Position
                local Unit = (-v5).Unit
                local UpVector = u7620.UpVector
                local Unit_2 = (UpVector - Unit * UpVector:Dot(Unit)).Unit
                local fromMatrix = CFrame.fromMatrix
                local v13 = Unit:Cross(Unit_2)
                v7 = fromMatrix(Vector3.new(0, 0, 0), v13, Unit, Unit_2)
                v1 = math.clamp((v3 - 0.4) / 0.55, 0, 1)
                local v14 = v1 * v1 * (3 - v1 * 2)
                u5610.CFrame = (CFrame.new(v2.Position + v5 * v4))
                    * v7:Lerp(v2.Rotation, v14)

                flyPose(v8, 0, u7668)
                applyPose(u7668, u7672, v14)
                capePose(v14 * 0.1 + 0.12 + math.sin(v14 * 3.141592653589793) ^ 2 * 1.1, 0.2 - v14 * 0.12, 5.5 - v14 * 4.2, v8)
            end
        else
            v2 = math.sin(v8 * 0.42) * 0.32 + math.sin(v8 * 0.13 + 1) * 0.12
            v3 = -math.cos(v8 * 0.42) * 0.5
            v4 = math.sin(v8 * 1.1) * 0.25
            v5 = math.sin(v8 * 0.31) * 0.5 + 0.5
            v6 = CFrame.fromMatrix(Vector3.new(0, 0, 0), u7624.RightVector, u7624.LookVector, u7624.UpVector)
            u5610.CFrame = (CFrame.new(u7624.Position + u7624.RightVector * v3 + u7624.UpVector * v4))
                * CFrame.fromAxisAngle(u7624.UpVector, -v2 * 0.15)
                * v6
                * Angles(math.cos(v8 * 1.1) * 0.06, v2, 0)

            flyPose(v8, v2, u7668)

            for m, i5 in u7664 do
                v6 = u7668[i5]
                v4 = u7636[i5]

                if v4 then
                    v4.motor.Transform = v4.c0ri * v6 * v4.c0r
                end
            end

            capePose(v5 * 0.04 + 0.1, v5 * 0.1 + 0.16, v5 * 2 + 5, v8, nil, -v2 * 0.9)
        end

        Position = u5610.Position
        v2, _, v4 = u1894.run(v8, v10)

        if u1886 == "whip" then
            v5 = math.clamp(1 - (u1897 + 8 - v8) / 0.55, 0, 1)
            v3 = v5 * v5 * (3 - v5 * 2)

            if v3 > 0 then
                v2 = v2 * Angles(0, -v3 * v3 * 0.7, -v3 * v3 * 0.07)
                v4 = v4 + v3 * v3 * 12
            end
        end

        if u1887 == "whip" then
            v6 = math.clamp((v8 - u1897) / 0.9, 0, 1)
            v10 = 1 - v6 * v6 * (3 - v6 * 2)
            v2 = v2 * Angles(0, v10 * v10 * 0.3, v10 * v10 * 0.04)
            v4 = v4 + v10 * v10 * 7
        end

        if u5334 then
            v5 = math.clamp(math.clamp((v8 - u5334) / 0.8, 0, 1), 0, 1)
            v9 = v5 * v5 * (3 - v5 * 2)
            v2 = v2 * CFrame.new(0, 0, -v9 * v9 * 9)
            v4 = v4 - v9 * v9 * 18
        end

        local zero_2 = Vector2.zero

        if UserInputService.MouseEnabled
            and not require(Shared:WaitForChild("GamepadUI")).isPad() then
            local ViewportSize = CurrentCamera.ViewportSize
            local MouseLocation = UserInputService:GetMouseLocation()

            if 0 < ViewportSize.X and 0 < ViewportSize.Y then
                zero_2 = Vector2.new(math.clamp(MouseLocation.X / ViewportSize.X * 2 - 1, -1, 1), (math.clamp(MouseLocation.Y / ViewportSize.Y * 2 - 1, -1, 1)))
            end
        end

        zero = zero:Lerp(zero_2, 0.04)
        v2 = v2 * Angles(-zero.Y * 0.025, -zero.X * 0.035, 0)
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        CurrentCamera.CFrame = v2 * u7590
        CurrentCamera.FieldOfView = v4
    end
)

__real_registers[55] = function(a1, a2, a3, a4, a5)
    -- Line: 1345
    -- upvalues: TweenService (val)
    -- types: a1: userdata, a2: number, a5: table
    local v1 = TweenService:Create(a1, TweenInfo.new(a2, a3, a4), a5)
    v1:Play()

    return v1
end

do
    local function shutter(a1, a2)
        -- Line: 1350
        -- upvalues: BAR (val), u7734 (val), TweenService (val)
        -- types: a1: boolean, a2: number
        local v1, v2
        local v3 = if not a1 then BAR else 0.5
        local Quart = if not a1 then Enum.EasingStyle.Quint else Enum.EasingStyle.Quart
        local In = if not a1 then Enum.EasingDirection.Out else Enum.EasingDirection.In
        local v4 = nil

        for i, j in u7734 do
            v1 = {Size = UDim2.fromScale(1, v3)}
            v2 = TweenInfo.new(a2, Quart, In)

            ;(TweenService:Create(j, v2, v1)):Play()
        end

        return v4
    end

    task.spawn(function()
        -- Line: 1360
        -- upvalues: fadeBlack (val), u7734 (val), BAR (val), TweenService (val), u5314 (ref), u1881 (val), u1886 (ref)
        -- upvalues: u1897 (ref), shutter (val), Frame_2 (val), u1887 (ref), u1895 (ref), u7692 (val), u7696 (val)
        -- upvalues: u1888 (val), u1894 (ref), u7628 (val), u7632 (val), Frame_3 (val)
        local In, Out, Out_2, Out_3, Quad, Quint, Sine, Sine_2, v1, v2, v3
        fadeBlack(1, 1.2)

        local v4 = nil
        local v5 = nil

        for i, j in u7734, v4, v5 do
            Quint = Enum.EasingStyle.Quint
            Out_3 = Enum.EasingDirection.Out
            v3 = {Size = UDim2.fromScale(1, BAR)}
            v1 = TweenInfo.new(1.4, Quint, Out_3)

            TweenService:Create(j, v1, v3):Play()
        end

        local v6 = 0

        while u5314 do
            v6 = v6 % #u1881 + 1
            u1886 = u1881[v6]
            v4 = if u1886 ~= "whip" then if u1886 ~= "shutter" then 0.7 else 0.5 else 0.55

            repeat
                task.wait((math.max(0.05, u1897 + 8 - v4 - (os.clock()))))
            until not u5314 or u1897 + 8 - v4 - os.clock() <= 0.05

            if not u5314 then
                break
            end

            if u1886 == "shutter" then
                shutter(true, 0.5).Completed:Wait()
                task.wait(0.12)
            elseif u1886 ~= "dip" then
                task.wait((math.max(0, u1897 + 8 - (os.clock()))))
            else
                Sine = Enum.EasingStyle.Sine
                In = Enum.EasingDirection.In
                v5 = TweenService:Create(
                    Frame_2,
                    TweenInfo.new(0.7, Sine, In),
                    {BackgroundTransparency = 0}
                )

                v5:Play()
                v5.Completed:Wait()
                task.wait(0.25)
            end

            if not u5314 then
                break
            end

            u1887 = u1886
            u1886 = nil
            u1895 = if u1895 ~= 1 then 1 else 2
            v4 = if u1895 ~= 1 then u7696 else u7692
            v2 = u1895
            u1888[v2] = u1888[u1895] % #v4 + 1
            u1894 = v4[u1888[u1895]]
            u1897 = os.clock()
            u7628.Enabled = u1895 == 1
            u7632.Enabled = u1895 == 2

            if u1887 == "shutter" then
                shutter(false, 0.8)
            elseif u1887 ~= "dip" then
                Frame_3.BackgroundTransparency = 0.1
                Quad = Enum.EasingStyle.Quad
                Out_2 = Enum.EasingDirection.Out

                TweenService:Create(
                    Frame_3,
                    TweenInfo.new(0.6, Quad, Out_2),
                    {BackgroundTransparency = 1}
                ):Play()
            else
                Sine_2 = Enum.EasingStyle.Sine
                Out = Enum.EasingDirection.Out

                TweenService:Create(
                    Frame_2,
                    TweenInfo.new(0.9, Sine_2, Out),
                    {BackgroundTransparency = 1}
                ):Play()
            end
        end
    end)
end

LocalPlayer:SetAttribute("MenuReady", true)

task.spawn(function()
    -- Line: 1405
    -- upvalues: LocalPlayer (val), ScreenGui (val), u7745 (val), TweenService (val), u5267 (val), u7748 (val)
    -- upvalues: UIStyle (val), GuiService (val), u4724 (val), Shared (val)
    local v1 = os.clock()

    while LocalPlayer:GetAttribute("Loading") do
        if not (os.clock() - v1 < 40) then
            break
        end

        task.wait(0.1)
    end

    while ScreenGui.Parent do
        if not table.find(
            {"offer", "going", "returning", "inside", "window", "hole", "builds"},
            (LocalPlayer:GetAttribute("Rejoin"))
        ) then
            break
        end

        task.wait(0.2)
    end

    for i, j in u7745 do
        task.delay(
            i * 0.07,
            function()
                -- Line: 1414
                -- upvalues: j (val), TweenService (upval), u5267 (upval), u7748 (upval), UIStyle (upval)
                j.Visible = true
                TweenService:Create(
                    j,
                    TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    {Position = u5267[j]}
                ):Play()

                if j:IsA("TextLabel") and u7748[j] then
                    u7748[j] = nil
                    UIStyle.menuType(j)
                end
            end
        )
    end

    task.wait(0.45000000000000007)

    if GuiService.SelectedObject == nil and require(Shared:WaitForChild("GamepadUI")).isPad() then
        GuiService.SelectedObject = u4724
    end
end)

local Nations = ReplicatedStorage:FindFirstChild("Nations")

local function v70(a1) -- Line: 1443; upvalues: ReplicatedStorage (val); types: a1: string
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local v1 = Remotes and Remotes:FindFirstChild(a1)

    if v1 and v1:IsA("RemoteEvent") then
        return v1
    end

    return nil
end

do
    __real_registers[56] = {"I", "II", "III", "IV"}
    local u5357 = {}
    u5357.Neck = Angles(0.16, 0.32, 0)
    u5357["Right Shoulder"] = Angles(-0.14, 0, 0.5)
    u5357["Left Shoulder"] = Angles(-0.06, 0, -0.42)
    u5357["Right Hip"] = Angles(-0.04, 0, 0.08)
    u5357["Left Hip"] = Angles(0.14, 0, -0.2)

    local function bakePose(a1, a2) -- Line: 1459; types: a1: userdata, a2: table
        local Rotation, v1
        local Torso = a1:FindFirstChild("Torso")

        if not Torso then
            return
        end

        for i, j in a2 do
            v1 = Torso:FindFirstChild(i)

            if v1 and v1:IsA("Motor6D") then
                Rotation = v1.C0.Rotation
                v1.C0 = v1.C0 * Rotation:Inverse() * j * Rotation
            end
        end
    end

    local u2290 = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg"}

    local function frameBody(a1, a2, a3)
        -- Line: 1476
        -- upvalues: u2290 (val)
        -- types: a1: userdata, a2: userdata, a3: vector
        local CFrame_2, XVector, YVector, ZVector, v1, v2, v3
        local v4 = Vector3.new(1, 1, 1) * (1 / 0)
        local v5 = Vector3.new(-1, -1, -1) * (1 / 0)

        for i, j in u2290 do
            v1 = a2:FindFirstChild(j)

            if v1 and v1:IsA("BasePart") then
                CFrame_2 = v1.CFrame
                v2 = v1.Size / 2
                XVector = CFrame_2.XVector
                YVector = CFrame_2.YVector
                ZVector = CFrame_2.ZVector
                v3 = Vector3.new((math.abs(XVector.X)) * v2.X + (math.abs(YVector.X)) * v2.Y + (math.abs(ZVector.X)) * v2.Z, (math.abs(XVector.Y)) * v2.X + (math.abs(YVector.Y)) * v2.Y + (math.abs(ZVector.Y)) * v2.Z, (math.abs(XVector.Z)) * v2.X + (math.abs(YVector.Z)) * v2.Y + (math.abs(ZVector.Z)) * v2.Z)
                v4 = v4:Min(CFrame_2.Position - v3)
                v5 = v5:Max(CFrame_2.Position + v3)
            end
        end

        if v5.Y < v4.Y then
            return
        end

        local v6 = (v4 + v5) / 2 + Vector3.new(0, (v5.Y - v4.Y) * 0.03, 0)
        a1.CFrame = CFrame.lookAt(v6 + a3.Unit * ((v5.Y - v4.Y) / 0.45551362713290855), v6)
    end

    local u5363 = Color3.fromRGB(150, 150, 156)
    local Frame_5 = Instance.new("Frame")
    Frame_5.Size = UDim2.fromScale(1, 1)
    Frame_5.BackgroundColor3 = __real_registers[39]
    Frame_5.BackgroundTransparency = 1
    Frame_5.BorderSizePixel = 0
    Frame_5.ZIndex = 4
    Frame_5.Parent = ScreenGui
    local CanvasGroup = Instance.new("CanvasGroup")
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5)
    CanvasGroup.Size = UDim2.fromOffset(900, 540)
    CanvasGroup.BackgroundTransparency = 1
    CanvasGroup.GroupTransparency = 1
    CanvasGroup.Visible = false
    CanvasGroup.ZIndex = 10
    CanvasGroup.Parent = ScreenGui

    table.insert(u7741, CanvasGroup)

    local function text(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 1522
        -- upvalues: font (val), UserInputService (val)
        -- types: a1: userdata, a2: string, a4: number, a5: CFrame, a6: CFrame, a7: userdata, a8: number
        local TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        TextLabel.Position = a5
        TextLabel.Size = a6
        TextLabel.FontFace = font(a3)
        TextLabel.Text = a2
        TextLabel.TextColor3 = a7
        TextLabel.TextTransparency = a8
        TextLabel.TextSize = if not (a4 >= 10) then
            a4
        else
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                a4
            else
                math.max(a4, 19)
        TextLabel.TextXAlignment = a9 or Enum.TextXAlignment.Center
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.ZIndex = 11
        TextLabel.Parent = a1

        return TextLabel
    end

    __real_registers[57] = Instance.new("UIListLayout")
    __real_registers[57].FillDirection = Enum.FillDirection.Vertical
    __real_registers[57].HorizontalAlignment = Enum.HorizontalAlignment.Center
    __real_registers[57].SortOrder = Enum.SortOrder.LayoutOrder
    __real_registers[57].Padding = UDim.new(0, 6)
    __real_registers[57].Parent = CanvasGroup

    __real_registers[57] = function(a1, a2)
        -- Line: 1548
        -- upvalues: CanvasGroup (val)
        -- types: a1: number, a2: number
        local Frame = Instance.new("Frame")
        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.new(1, 0, 0, a2)
        Frame.LayoutOrder = a1
        Frame.ZIndex = 11
        Frame.Parent = CanvasGroup

        return Frame
    end

    __real_registers[58] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        90
    else
        68
    __real_registers[59] = Instance.new("Frame")
    __real_registers[59].BackgroundTransparency = 1
    __real_registers[59].Size = UDim2.new(1, 0, 0, __real_registers[58])
    __real_registers[59].LayoutOrder = 1
    __real_registers[59].ZIndex = 11
    __real_registers[59].Parent = CanvasGroup

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        text(__real_registers[59], spaced("THE FOUR NATIONS"), Enum.FontWeight.Medium, 12, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 18), u7700, 0.45)
    end

    text(__real_registers[59], spaced("CHOOSE YOUR NATION"), Enum.FontWeight.Light, 30, UDim2.fromOffset(0, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 22 else 0), UDim2.new(1, 0, 0, 40), u7700, 0)

    __real_registers[60] = Enum.FontWeight.Regular
    __real_registers[61] = UDim2.fromOffset(0, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 68 else 44)
    __real_registers[62] = UDim2.new(1, 0, 0, 20)

    text(__real_registers[59], require(Shared:WaitForChild("ServerName")).here() .. "   ·   Pick a nation, or found an empty one.", __real_registers[60], 14, __real_registers[61], __real_registers[62], u5363, 0)

    local u5424 = 0
    local u5431 = false
    local u5447 = false
    local u5463 = false
    local u5470 = {}

    __real_registers[61] = function(a1) -- Line: 1575; upvalues: u5470 (val), u5424 (ref); types: a1: number
        local v1 = u5470[a1]
        local home = v1.home
        local fromOffset = UDim2.fromOffset

        return home - fromOffset(0, if v1.hover then 3 else if u5424 ~= a1 then 0 else 3)
    end

    local function worldOf(a1)
        -- Line: 1580
        -- upvalues: Nations (ref), Planet (val), PlanetShape (val)
        -- types: a1: number
        local v1 = Nations and Nations:FindFirstChild((tostring(a1)))
        local Attribute = v1 and v1:GetAttribute("Planet")
        local u22 = if type(Attribute) ~= "number" then nil else Planet.list[Attribute]

        if not u22 then
            return "", false
        end

        local success, err = pcall(function() -- Line: 1587; upvalues: PlanetShape (upval), u22 (val)
            return PlanetShape.get(u22).cfg
        end)

        if success and type(err) == "table" then
            return (string.upper((tostring(err.name or "")))), err.biome.harsh == true
        end

        return "", false
    end

    function waitLeft(a1) -- Line: 1597; upvalues: waitLeft (val), LocalPlayer (val); types: a1: number
        if a1 == 0 then
            return (math.min(math.min(math.min(math.min((1 / 0), (waitLeft(1))), (waitLeft(2))), (waitLeft(3))), (waitLeft(4))))
        end

        local Attribute = LocalPlayer:GetAttribute("SpawnWait" .. a1)

        if type(Attribute) == "number" then
            return (math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow())))))
        end

        return 0
    end

    local u2551 = nil

    local function v78(a1) -- Line: 1609; upvalues: Nations (ref); types: a1: number
        local v1 = Nations and Nations:FindFirstChild((tostring(a1)))

        if v1 then
            return (tostring((v1:GetAttribute("Name")) or ""))
        end

        return ""
    end

    local function seats(a1) -- Line: 1616; upvalues: Nations (ref), u5447 (ref); types: a1: number
        local v1 = Nations and Nations:FindFirstChild((tostring(a1)))
        local v2 = v1 and tonumber((v1:GetAttribute("Taken"))) or 0
        local v3 = v1 and tonumber((v1:GetAttribute("Max"))) or 15
        local v4 = false

        if v3 <= v2 then
            v4 = not u5447
        end

        return v2, v3, v4
    end

    local function refresh()
        -- Line: 1624
        -- upvalues: u5424 (ref), seats (val), u5470 (val), Nations (ref), worldOf (val), TweenService (val), FAST (val)
        -- upvalues: ACCENT (val), u7700 (val), thick (val), EDGE (val), u5431 (ref), u5463 (ref), waitLeft (val)
        -- upvalues: UserInputService (val), spaced (val), u2551 (ref)
        local UNCLAIMED, button, face, fromOffset, globe, home, name, status, stroke, v1, v2, v3, v4, v5, v6, v7, v8,
            v9, v10, v11, v12

        if (if u5424 == 0 then 0 else if not select(3, seats(u5424)) then 0 else u5424) ~= 0 then
            u5424 = 0
        end

        local v13 = u5470
        local v14 = nil
        local v15 = nil

        for i, j in v13, v14, v15 do
            v9 = u5424 == i
            v11 = Nations and Nations:FindFirstChild((tostring(i)))
            v11 = (if not v11 then "" else tostring((v11:GetAttribute("Name")) or "")) == ""
            v12, v1, v2 = seats(i)

            if v2 then
                j.hover = false
            end

            v3, v4 = worldOf(i)
            stroke = j.stroke
            v7 = {
                Transparency = if not v9 then
                    if not v2 then
                        if not j.hover then if not v4 then 0.72 else 0.2 else 0.1
                    else
                        if not v4 then 0.9 else 0.65
                else
                    0,
            }
            v7.Color = if not v4 then
                if v9 then ACCENT else if not j.hover then u7700 else ACCENT
            else
                Color3.fromRGB(214, 58, 52)

            TweenService:Create(stroke, FAST, v7):Play()

            v6 = if not v9 then EDGE else 2
            thick(j.stroke, v6)

            j.danger.Visible = v4

            if u5431 and u5463 then
                button = j.button
                v7 = {}
                v8 = u5470[i]
                home = v8.home
                fromOffset = UDim2.fromOffset
                v7.Position = home
                    - fromOffset(0, if v8.hover then 3 else if u5424 ~= i then 0 else 3)

                TweenService:Create(button, FAST, v7):Play()
            end

            j.tag.Visible = v9
            j.full.Visible = v2
            j.pop.Text = ("%*/%*"):format(v12, v1)
            v5 = if not v2 then 0 else 0.45
            j.pop.TextTransparency = v5
            v5 = if not v2 then 0 else 0.45
            j.leader.TextTransparency = v5
            v5 = nil
            v6 = nil

            for k, n in j.labels, v5, v6 do
                n.TextTransparency = if not v2 then 0.5 else 0.75
            end

            if u5463 then
                TweenService:Create(
                    j.bar,
                    TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    {
                        Size = UDim2.fromScale(math.clamp(v12 / math.max(v1, 1), 0, 1), 1),
                    }
                ):Play()
            end

            v5 = if not v2 then 0 else 0.5
            j.bar.BackgroundTransparency = v5
            status = j.status

            if v2 then
                v5 = "No seats left"
            elseif 0 < (waitLeft(i)) then
                v5 = ("Open to you in %* s"):format((waitLeft(i)))
            elseif v11 then
                v5 = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                    "No leader yet: found it"
                else
                    "Free to found"
            elseif not v9 then
                v7 = if v1 - v12 ~= 1 then "seats" else "seat"
                v5 = ("%* %* open"):format(v1 - v12, v7)
            else
                v5 = "Your pick"
            end

            status.Text = v5
            v5 = if not v2 then 0 else 0.3
            j.status.TextTransparency = v5
            j.world.Text = if v3 ~= "" then
                ("%*  ·  %*"):format(v3, if not v4 then "MILD" else "HARSH")
            else
                "UNKNOWN WORLD"
            v5 = if not v2 then 0 else 0.5
            j.world.TextTransparency = v5
            globe = j.globe
            v5 = if not v4 then
                ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(96, 96, 102))
            else
                ColorSequence.new(Color3.fromRGB(120, 120, 126), Color3.fromRGB(14, 14, 16))
            globe.Color = v5
            j.button.Interactable = not v2
            j.button.Selectable = not v2
            v5 = if not v2 then 0.15 else 0.45
            j.button.BackgroundTransparency = v5
            name = j.name
            UNCLAIMED = if not v11 then
                if not (#v10 <= 9) then
                    string.upper(v10)
                else
                    spaced(string.upper(v10))
            else
                spaced("UNCLAIMED")
            name.Text = UNCLAIMED
            v5 = if v11 then 0.55 else if not v2 then 0 else 0.55
            j.name.TextTransparency = v5
            j.name.Visible = true
            j.box.Visible = false
            face = j.face
            v3 = false

            if face ~= nil then
                v3 = not v11

                if v3 then
                    v3 = false

                    if face:FindFirstChildOfClass("WorldModel") ~= nil then
                        v3 = (face:FindFirstChildOfClass("WorldModel")):FindFirstChildOfClass("Model") ~= nil
                    end
                end
            end

            if face then
                face.Visible = v3
                face.ImageTransparency = if not v2 then 0 else 0.55
            end

            if j.vp then
                j.vp.Visible = not v3
                v5 = if not v2 then 0 else 0.6
                j.vp.ImageTransparency = v5
            end
        end

        if u2551 then
            local v16
            v13 = select(2, seats(v16))
            v14 = u2551

            if v16 == 0 then
                if (waitLeft(u5424)) > 0 then
                    v15 = ("You can go back to this nation in %* s. Any other is open now."):format((waitLeft(u5424)))
                elseif u5424 ~= 0 then
                    v9 = Nations and Nations:FindFirstChild((tostring(u5424)))

                    if (if not v9 then "" else tostring((v9:GetAttribute("Name")) or "")) ~= "" then
                        local upper_2 = string.upper
                        v11 = Nations and Nations:FindFirstChild((tostring(u5424)))
                        v15 = "Joining "
                            .. upper_2(if not v11 then "" else tostring((v11:GetAttribute("Name")) or ""))
                    else
                        v15 = "Found it: you lead it and give it its name."
                    end
                else
                    v15 = "No pick: you join the smallest nation."
                end
            else
                local v17
                v10 = Nations and Nations:FindFirstChild((tostring(v16)))

                if (if not v10 then "" else tostring((v10:GetAttribute("Name")) or "")) ~= "" then
                    local upper = string.upper
                    v10 = Nations and Nations:FindFirstChild((tostring(v16)))
                    v17 = upper(if not v10 then "" else tostring((v10:GetAttribute("Name")) or ""))
                else
                    v17 = "That nation"
                end

                v15 = ("%* just filled up (%*/%*). Pick another."):format(v17, v13, v13)
            end

            v14.Text = v15
        end
    end

    local u2614 = __real_registers[57](2, 346)
    u2614.ZIndex = 10
    u2614.ClipsDescendants = true

    local function preview(a1, a2)
        -- Line: 1706
        -- upvalues: CharacterRig (val), bakePose (val), buildCloth (val), capePose (val), frameBody (val)
        -- types: a1: userdata, a2: table
        local v1
        local Frame = Instance.new("Frame")
        Frame.Position = UDim2.fromOffset(1, 78)
        Frame.Size = UDim2.new(1, -2, 1, -162)
        Frame.BackgroundColor3 = Color3.new(1, 1, 1)
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 11
        local UIGradient = Instance.new("UIGradient")
        UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 34, 38)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(178, 178, 184)),
            (ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 38))),
        })
        UIGradient.Parent = Frame
        Frame.Parent = a1
        local ViewportFrame = Instance.new("ViewportFrame")
        ViewportFrame.Size = UDim2.fromScale(1, 1)
        ViewportFrame.BackgroundTransparency = 1
        ViewportFrame.Ambient = Color3.fromRGB(14, 14, 16)
        ViewportFrame.LightColor = Color3.new(1, 1, 1)
        ViewportFrame.LightDirection = Vector3.new(0.44999998807907104, -0.3499999940395355, -0.8299999833106995)
        ViewportFrame.ZIndex = 12
        ViewportFrame.Parent = Frame
        local WorldModel = Instance.new("WorldModel")
        WorldModel.Parent = ViewportFrame
        local v2 = Color3.fromRGB(70, 70, 76)
        local v3 = CharacterRig.build({skin = v2, shirt = v2, pants = v2})
        v2 = v3:FindFirstChildOfClass("Humanoid")

        if v2 then
            v2:Destroy()
        end

        v2 = v3:FindFirstChild("Torso")
        local face = (v3:FindFirstChild("Head")):FindFirstChild("face")

        if face then
            face:Destroy()
        end

        bakePose(v3, a2)

        for i, j in v3:GetDescendants() do
            if j:IsA("BasePart") then
                v1 = j.Name == "HumanoidRootPart"
                j.Anchored = v1
                j.CanCollide = false
            end
        end

        v3:PivotTo((CFrame.new(0, 3, 0)))

        v3.Parent = WorldModel
        local success, err = pcall(buildCloth, v2, v3)
        local v4 = if not success then nil else err

        if v4 then
            capePose(0.55, 0.14, 1, 1.2, v4, 0.8)

            v2 = v3:FindFirstChild("Cape")

            if v2 and v2:IsA("BasePart") then
                v2.Color = Color3.fromRGB(40, 40, 45)
            end
        end

        local Camera = Instance.new("Camera")
        Camera.FieldOfView = 30
        Camera.Parent = ViewportFrame
        ViewportFrame.CurrentCamera = Camera

        frameBody(Camera, v3, (Vector3.new(-0.5, -0.07999999821186066, -0.8660253882408142)))

        local ViewportFrame_2 = Instance.new("ViewportFrame")
        ViewportFrame_2.Size = UDim2.fromScale(1, 1)
        ViewportFrame_2.BackgroundTransparency = 1
        ViewportFrame_2.Ambient = Color3.fromRGB(125, 125, 130)
        ViewportFrame_2.LightColor = Color3.new(1, 1, 1)
        ViewportFrame_2.LightDirection = Vector3.new(-0.17000000178813934, -0.6000000238418579, 0.7799999713897705)
        ViewportFrame_2.Visible = false
        ViewportFrame_2.ZIndex = 12
        ViewportFrame_2.Parent = Frame
        Instance.new("WorldModel").Parent = ViewportFrame_2
        v3 = Instance.new("Camera")
        v3.FieldOfView = 30
        v3.Parent = ViewportFrame_2
        ViewportFrame_2.CurrentCamera = v3

        return ViewportFrame, ViewportFrame_2
    end

    local function showPortrait(a1)
        -- Line: 1783
        -- upvalues: u5470 (val), Nations (ref), u5431 (ref), bakePose (val), u5357 (val), frameBody (val)
        -- upvalues: refresh (val)
        -- types: a1: number
        local v1 = u5470[a1]
        local face = v1 and v1.face
        v1 = face and face:FindFirstChildOfClass("WorldModel")

        if face and v1 then
            v1:ClearAllChildren()

            local v2 = Nations and Nations:FindFirstChild((tostring(a1)))
            local Portrait = if not u5431 then
                nil
            else
                if not v2 then nil else v2:FindFirstChild("Portrait")

            if Portrait and Portrait:IsA("Model") then
                local success, err = pcall(function() -- Line: 1794; upvalues: Portrait (val)
                    return Portrait:Clone()
                end)

                if success and err then
                    local v3

                    for i, j in err:GetDescendants() do
                        if j:IsA("BasePart") then
                            v3 = j.Name == "HumanoidRootPart"
                            j.Anchored = v3
                            j.CanCollide = false
                            j.CastShadow = false
                        elseif j:IsA("Motor6D") then
                            j.Transform = CFrame.identity
                        end
                    end

                    bakePose(err, u5357)
                    err:PivotTo((CFrame.new(0, 3, 0)))

                    err.Parent = v1
                    local CurrentCamera = face.CurrentCamera

                    if CurrentCamera then
                        frameBody(CurrentCamera, err, (Vector3.new(-0.5, -0.07999999821186066, -0.8660253882408142)))
                    end
                end
            end

            refresh()
        end
    end

    for i14 = 1, 4 do
        __real_registers[3] = Instance.new("TextButton")
        __real_registers[3].AutoButtonColor = false
        __real_registers[3].Text = ""
        __real_registers[3].AnchorPoint = Vector2.new(0.5, 0.5)
        v4 = UDim2.new(0.5, (i14 - 2.5) * 225, 0.5, 0)
        __real_registers[3].Position = v4
        __real_registers[3].Size = UDim2.fromOffset(205, 330)
        __real_registers[3].BackgroundColor3 = __real_registers[39]
        __real_registers[3].BackgroundTransparency = 0.15
        __real_registers[3].ZIndex = 10
        __real_registers[3].ClipsDescendants = true
        __real_registers[4] = Instance.new("UICorner")
        __real_registers[4].CornerRadius = UDim.new(0, 4)
        __real_registers[4].Parent = __real_registers[3]
        __real_registers[4] = __real_registers[42](__real_registers[3], 0.7)

        text(__real_registers[3], spaced(__real_registers[56][i14]), Enum.FontWeight.Medium, 11, UDim2.fromOffset(18, 15), UDim2.fromOffset(60, 16), u7700, 0.5, Enum.TextXAlignment.Left)

        v6 = text(__real_registers[3], "", Enum.FontWeight.Medium, 18, UDim2.fromOffset(18, 31), UDim2.new(1, -36, 0, 24), u7700, 0, Enum.TextXAlignment.Left)
        v7 = Instance.new("Frame")
        v7.Position = UDim2.fromOffset(19, 59)
        v7.Size = UDim2.fromOffset(11, 11)
        v7.BackgroundColor3 = u7700
        v7.BorderSizePixel = 0
        v7.ZIndex = 12
        v8 = Instance.new("UICorner")
        v8.CornerRadius = UDim.new(1, 0)
        v8.Parent = v7
        v8 = Instance.new("UIGradient")
        v8.Rotation = 45
        v8.Parent = v7

        __real_registers[42](v7, 0.35)

        __real_registers[5] = Instance.new("Frame")
        __real_registers[5].AnchorPoint = Vector2.new(0.5, 0.5)
        __real_registers[5].Position = UDim2.fromScale(0.5, 0.5)
        __real_registers[5].Size = UDim2.fromOffset(19, 1)
        __real_registers[5].Rotation = -22
        __real_registers[5].BackgroundColor3 = u7700
        __real_registers[5].BackgroundTransparency = 0.25
        __real_registers[5].BorderSizePixel = 0
        __real_registers[5].ZIndex = 13
        __real_registers[5].Parent = v7
        v7.Visible = false
        v7.Parent = __real_registers[3]
        __real_registers[5] = text(__real_registers[3], "", Enum.FontWeight.Medium, 11, UDim2.fromOffset(38, 56), UDim2.new(1, -56, 0, 16), u5363, 0, Enum.TextXAlignment.Left)
        __real_registers[5].Visible = false
        v7 = Instance.new("Frame")
        v7.Position = UDim2.fromOffset(18, 58)
        v7.Size = UDim2.fromOffset(if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 142 else 136, 20)
        v7.BackgroundColor3 = Color3.fromRGB(60, 10, 10)
        v7.BackgroundTransparency = 0.35
        v7.BorderSizePixel = 0
        v7.Visible = false
        v7.ZIndex = 13
        __real_registers[6] = __real_registers[42](v7, 0)
        __real_registers[6].Color = Color3.fromRGB(214, 58, 52)
        __real_registers[6] = text(v7, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then "DANGEROUS PLANET" else "DANGEROUS", Enum.FontWeight.SemiBold, 12, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(255, 122, 112), 0)
        __real_registers[6].ZIndex = 14
        v7.Parent = __real_registers[3]
        local TextBox = Instance.new("TextBox")
        TextBox.BackgroundTransparency = 1
        TextBox.Position = UDim2.fromOffset(18, 30)
        TextBox.Size = UDim2.new(1, -36, 0, 26)
        TextBox.ClearTextOnFocus = false
        TextBox.FontFace = font(Enum.FontWeight.Medium)
        TextBox.PlaceholderText = "Name your nation"
        TextBox.PlaceholderColor3 = u5363
        TextBox.Text = ""
        TextBox.TextColor3 = u7700
        TextBox.TextSize = 16
        TextBox.TextXAlignment = Enum.TextXAlignment.Left
        TextBox.TextTruncate = Enum.TextTruncate.AtEnd
        TextBox.Visible = false
        TextBox.ZIndex = 13
        __real_registers[7] = Instance.new("Frame")
        __real_registers[7].Position = UDim2.new(0, 0, 1, 0)
        __real_registers[7].Size = UDim2.new(1, 0, 0, 1)
        __real_registers[7].BackgroundColor3 = u7700
        __real_registers[7].BackgroundTransparency = 0.4
        __real_registers[7].BorderSizePixel = 0
        __real_registers[7].ZIndex = 13
        __real_registers[7].Parent = TextBox

        ;(TextBox:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 1900; upvalues: TextBox (val)
            if #TextBox.Text > 18 then
                TextBox.Text = string.sub(TextBox.Text, 1, 18)
            end
        end)

        TextBox.Parent = __real_registers[3]
        __real_registers[7] = Instance.new("Frame")
        __real_registers[7].AnchorPoint = Vector2.new(1, 0)
        __real_registers[7].Position = UDim2.new(1, -14, 0, 14)
        __real_registers[7].Size = UDim2.fromOffset(72, 18)
        __real_registers[7].BackgroundColor3 = u7700
        __real_registers[7].BorderSizePixel = 0
        __real_registers[7].Visible = false
        __real_registers[7].ZIndex = 13
        __real_registers[8] = text(__real_registers[7], spaced("CHOSEN"), Enum.FontWeight.SemiBold, 9, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), __real_registers[39], 0)
        __real_registers[8].ZIndex = 14
        __real_registers[8] = Instance.new("UICorner")
        __real_registers[8].CornerRadius = UDim.new(0, 2)
        __real_registers[8].Parent = __real_registers[7]
        __real_registers[7].Parent = __real_registers[3]
        __real_registers[8] = Instance.new("Frame")
        __real_registers[8].AnchorPoint = Vector2.new(1, 0)
        __real_registers[8].Position = UDim2.new(1, -14, 0, 14)
        __real_registers[8].Size = UDim2.fromOffset(60, 18)
        __real_registers[8].BackgroundTransparency = 1
        __real_registers[8].Visible = false
        __real_registers[8].ZIndex = 13
        __real_registers[9] = text(__real_registers[8], spaced("FULL"), Enum.FontWeight.SemiBold, 9, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), u7700, 0)
        __real_registers[9].ZIndex = 14

        __real_registers[42](__real_registers[8], 0.2)

        __real_registers[8].Parent = __real_registers[3]
        __real_registers[9] = {
            text(__real_registers[3], if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then spaced("LEADER") else "LEADER", Enum.FontWeight.Medium, 10, UDim2.new(0, 18, 1, -74), UDim2.fromOffset(if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 110 else 86, 14), u7700, 0.5, Enum.TextXAlignment.Left),
            (text(__real_registers[3], if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then spaced("PEOPLE") else "PEOPLE", Enum.FontWeight.Medium, 10, UDim2.new(1, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then -78 else -104, 1, -74), UDim2.fromOffset(if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 60 else 86, 14), u7700, 0.5, Enum.TextXAlignment.Right)),
        }
        __real_registers[10] = text(__real_registers[3], "—", Enum.FontWeight.Regular, 14, UDim2.new(0, 18, 1, -59), UDim2.new(1, -96, 0, 20), u7700, 0, Enum.TextXAlignment.Left)
        __real_registers[11] = text(__real_registers[3], "0", Enum.FontWeight.Medium, 14, UDim2.new(1, -78, 1, -59), UDim2.fromOffset(60, 20), u7700, 0, Enum.TextXAlignment.Right)
        __real_registers[12] = Instance.new("Frame")
        __real_registers[12].Position = UDim2.new(0, 18, 1, -32)
        __real_registers[12].Size = UDim2.new(1, -36, 0, 2)
        __real_registers[12].BackgroundColor3 = u7700
        __real_registers[12].BackgroundTransparency = 0.85
        __real_registers[12].BorderSizePixel = 0
        __real_registers[12].ClipsDescendants = true
        __real_registers[12].ZIndex = 12
        __real_registers[13] = Instance.new("Frame")
        __real_registers[13].Size = UDim2.fromScale(0, 1)
        __real_registers[13].BackgroundColor3 = u7700
        __real_registers[13].BorderSizePixel = 0
        __real_registers[13].ZIndex = 13
        __real_registers[13].Parent = __real_registers[12]
        __real_registers[12].Parent = __real_registers[3]
        __real_registers[12] = text(__real_registers[3], "", Enum.FontWeight.Regular, 11, UDim2.new(0, 18, 1, -24), UDim2.new(1, -36, 0, 14), u5363, 0, Enum.TextXAlignment.Left)
        __real_registers[14] = __real_registers[43](
            __real_registers[3],
            1.025,
            function(a1) -- Line: 1955; upvalues: u5470 (val), i14 (val), refresh (val); types: a1: boolean
                local v1 = u5470[i14]

                if v1 and v1.hover ~= a1 then
                    v1.hover = a1
                    refresh()
                end
            end
        )

        __real_registers[3].Activated:Connect(function()
            -- Line: 1962
            -- upvalues: seats (val), i14 (val), u5424 (ref), refresh (val)
            if select(3, seats(i14)) then
                return
            end

            u5424 = if u5424 ~= i14 then i14 else 0
            refresh()
        end)

        __real_registers[3].Parent = u2614
        u5470[i14] = {
            hover = false,
            button = __real_registers[3],
            stroke = __real_registers[4],
            tag = __real_registers[7],
            full = __real_registers[8],
            scale = __real_registers[14],
            home = v4,
            name = v6,
            box = TextBox,
            leader = __real_registers[10],
            pop = __real_registers[11],
            world = __real_registers[5],
            globe = v8,
            bar = __real_registers[13],
            status = __real_registers[12],
            labels = __real_registers[9],
            danger = v7,
        }
    end

    __real_registers[56] = function()
        -- Line: 1979
        -- upvalues: CurrentCamera (val), UIStyle (val), CanvasGroup (val), u2614 (val), u5470 (val)
        local v1 = math.clamp(540 - ((CurrentCamera.ViewportSize.Y - UIStyle.menuInset()) / (UIStyle.menuScale()) - 6), 0, 112)
        CanvasGroup.Size = UDim2.fromOffset(900, 540 - v1)
        u2614.Size = UDim2.new(1, 0, 0, 346 - v1)

        for i, j in u5470 do
            j.button.Size = UDim2.fromOffset(205, 330 - v1)
        end
    end

    table.insert(u7594, ((CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(__real_registers[56])))
    table.insert(u7594, ((GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(__real_registers[56])))
    __real_registers[56]()

    local function hookNations(a1)
        -- Line: 1994
        -- upvalues: Nations (ref), u5470 (val), refresh (val), u7594 (val), u5431 (ref), showPortrait (val)
        -- types: a1: userdata
        local portraitChanged, v1
        Nations = a1
        local v2 = nil
        local v3 = nil

        for i, j in u5470, v2, v3 do
            local u17 = a1:FindFirstChild((tostring(i)))

            if u17 then
                table.insert(
                    u7594,
                    (u17.AttributeChanged:Connect(function()
                        -- Line: 1999
                        -- upvalues: u17 (val), j (val), refresh (upval)
                        local v1 = tostring((u17:GetAttribute("Leader")) or "")
                        j.leader.Text = if v1 ~= "" then v1 else "—"

                        refresh()
                    end))
                )

                function portraitChanged(a1)
                    -- Line: 2005
                    -- upvalues: u5431 (upval), showPortrait (upval), i (val)
                    -- types: a1: userdata
                    if a1.Name == "Portrait" and u5431 then
                        showPortrait(i)
                    end
                end

                table.insert(u7594, (u17.ChildAdded:Connect(portraitChanged)))
                table.insert(u7594, (u17.ChildRemoved:Connect(portraitChanged)))

                v1 = tostring((u17:GetAttribute("Leader")) or "")
                j.leader.Text = if v1 ~= "" then v1 else "—"

                refresh()
            end
        end
    end

    table.insert(
        u7594,
        ((workspace:GetAttributeChangedSignal("PlanetSeed")):Connect(function() -- Line: 2017; upvalues: refresh (val)
            task.defer(refresh)
        end))
    )

    if not Nations then
        local u3590 = nil
        u3590 = (ReplicatedStorage.ChildAdded:Connect(function(a1)
            -- Line: 2024
            -- upvalues: u3590 (ref), hookNations (val)
            if a1.Name == "Nations" then
                u3590:Disconnect()
                hookNations(a1)
            end
        end))

        table.insert(u7594, u3590)
    else
        hookNations(Nations)
    end

    u2551 = text(__real_registers[57](3, 22), "", Enum.FontWeight.Regular, 13, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), u5363, 0)
    __real_registers[63] = __real_registers[57](4, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 56 else 76)
    local u5399 = Instance.new("TextButton")
    u5399.AnchorPoint = Vector2.new(0, 0.5)
    u5399.Position = UDim2.new(0, 10, 0.5, 0)
    __real_registers[64] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        UDim2.fromOffset(130, 44)
    else
        UDim2.fromOffset(150, 70)
    u5399.Size = __real_registers[64]
    u5399.FontFace = font(Enum.FontWeight.Medium)
    u5399.Text = "←  " .. spaced("BACK")
    u5399.TextColor3 = u7700
    u5399.TextTransparency = 0.3
    u5399.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        14
    else
        20
    u5399.ZIndex = 11

    ghost(
        u5399,
        0.7,
        nil,
        function(a1) -- Line: 2046; upvalues: TweenService (val), u5399 (val), FAST (val); types: a1: boolean
            TweenService:Create(
                u5399,
                FAST,
                {TextTransparency = if not a1 then 0.3 else 0}
            ):Play()
        end
    )

    u5399.Parent = __real_registers[63]
    local u4552 = if LocalPlayer:GetAttribute("Gender") ~= "Girl" then "Boy" else "Girl"
    local u3793 = {}

    local function paintGender() -- Line: 2055; upvalues: u3793 (val), u4552 (ref), TweenService (val), FAST (val)
        local line, t, v1
        local v2 = nil
        local v3 = nil

        for i, j in u3793, v2, v3 do
            v1 = i == u4552
            t = j.t

            TweenService:Create(
                t,
                FAST,
                {TextTransparency = if not v1 then 0.5 else 0}
            ):Play()

            line = j.line
            TweenService:Create(
                line,
                FAST,
                {BackgroundTransparency = if not v1 then 1 else 0}
            ):Play()

            j.repaint()
        end
    end

    v4 = Instance.new("Frame")
    v4.AnchorPoint = Vector2.new(0.5, 0.5)
    v4.Position = UDim2.fromScale(0.5, 0.5)
    v4.Size = UDim2.fromOffset(252, 70)
    v4.BackgroundTransparency = 1
    v4.ZIndex = 11
    v4.Parent = __real_registers[63]
    __real_registers[4] = Instance.new("UIListLayout")
    __real_registers[4].FillDirection = Enum.FillDirection.Horizontal
    __real_registers[4].HorizontalAlignment = Enum.HorizontalAlignment.Center
    __real_registers[4].VerticalAlignment = Enum.VerticalAlignment.Center
    __real_registers[4].SortOrder = Enum.SortOrder.LayoutOrder
    __real_registers[4].Padding = UDim.new(0, 12)
    __real_registers[4].Parent = v4
    v6 = {{"Boy", "MALE"}, {"Girl", "FEMALE"}}
    v7 = nil
    v8 = nil

    for i15, i16 in v6, v7, v8 do
        __real_registers[4] = Instance.new("TextButton")
        __real_registers[4].LayoutOrder = i15
        __real_registers[7] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
            UDim2.fromOffset(110, 44)
        else
            UDim2.fromOffset(120, 70)
        __real_registers[4].Size = __real_registers[7]
        __real_registers[4].FontFace = font(Enum.FontWeight.Medium)
        __real_registers[4].Text = spaced(i16[2])
        __real_registers[4].TextColor3 = u7700
        __real_registers[4].TextSize = if UserInputService.PreferredInput
            ~= Enum.PreferredInput.Touch then
            14
        else
            20
        __real_registers[4].ZIndex = 11
        _, __real_registers[8] = ghost(
            __real_registers[4],
            0.7,
            function() -- Line: 2086; upvalues: u4552 (ref), i16 (val)
                return u4552 == i16[1]
            end
        )
        __real_registers[7] = Instance.new("Frame")
        __real_registers[7].AnchorPoint = Vector2.new(0.5, 0)
        __real_registers[7].Position = UDim2.new(0.5, 0, 1, -9)
        __real_registers[7].Size = UDim2.fromOffset(28, 2)
        __real_registers[7].BackgroundColor3 = ACCENT
        __real_registers[7].BorderSizePixel = 0
        __real_registers[7].ZIndex = 12
        __real_registers[7].Parent = __real_registers[4]

        __real_registers[4].Activated:Connect(function()
            -- Line: 2097
            -- upvalues: u4552 (ref), i16 (val), paintGender (val)
            u4552 = i16[1]
            paintGender()
        end)

        __real_registers[4].Parent = v4
        u3793[i16[1]] = {t = __real_registers[4], line = __real_registers[7], repaint = __real_registers[8]}
    end

    paintGender()

    local u3849 = Instance.new("TextButton")
    u3849.AnchorPoint = Vector2.new(1, 0.5)
    u3849.Position = UDim2.new(1, -14, 0.5, 0)
    v6 = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        UDim2.fromOffset(220, 50)
    else
        UDim2.fromOffset(240, 70)
    u3849.Size = v6
    u3849.FontFace = font(Enum.FontWeight.SemiBold)
    u3849.Text = spaced("ENTER")
    u3849.TextSize = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        18
    else
        22
    u3849.ZIndex = 11

    __real_registers[44](u3849)

    u3849.Parent = __real_registers[63]
    refresh()

    local u3905 = false

    local function openPicker(a1)
        -- Line: 2118
        -- upvalues: u5431 (ref), u4765 (val), u7745 (val), TweenService (val), u5267 (val), Frame_5 (val), u3905 (ref)
        -- upvalues: u5470 (val), preview (val), u5357 (val), u5463 (ref), showPortrait (val), CanvasGroup (val)
        -- upvalues: u5424 (ref), refresh (val), Shared (val), GuiService (val), u4724 (val)
        -- types: a1: boolean
        if u5431 == a1 then
            return
        end

        u5431 = a1
        u4765.Visible = false
        local u8 = TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local v1 = nil
        local v2 = nil

        for i, j in u7745, v1, v2 do
            task.delay(
                (if not a1 then #u7745 - i else i) * 0.03,
                function()
                    -- Line: 2126
                    -- upvalues: u5431 (upval), a1 (val), TweenService (upval), j (val), u5267 (upval), u8 (val)
                    if u5431 ~= a1 then
                        return
                    end

                    if not a1 then
                        j.Visible = true
                        TweenService:Create(
                            j,
                            u8,
                            {Position = u5267[j]}
                        ):Play()

                        return
                    end

                    local v1 = TweenService:Create(
                        j,
                        TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                        {Position = u5267[j] - UDim2.fromOffset(40, 0)}
                    )
                    v1.Completed:Connect(function() -- Line: 2132; upvalues: u5431 (upval), j (upval)
                        if u5431 then
                            j.Visible = false
                        end
                    end)

                    v1:Play()
                end
            )
        end

        local v3 = {BackgroundTransparency = if not a1 then 1 else 0.45}
        TweenService:Create(Frame_5, TweenInfo.new(0.6, Enum.EasingStyle.Sine), v3):Play()

        if not a1 then
            u5463 = false
            local v4 = TweenService:Create(
                CanvasGroup,
                TweenInfo.new(0.3, Enum.EasingStyle.Sine),
                {GroupTransparency = 1}
            )

            v4.Completed:Connect(function()
                -- Line: 2176
                -- upvalues: u5431 (upval), CanvasGroup (upval), u5470 (upval), showPortrait (upval), u4724 (upval)
                -- upvalues: Shared (upval), GuiService (upval)
                if not u5431 then
                    CanvasGroup.Visible = false

                    for i in u5470 do
                        showPortrait(i)
                    end

                    local v1 = u4724

                    if require(Shared:WaitForChild("GamepadUI")).isPad() then
                        GuiService.SelectedObject = v1
                    end
                end
            end)

            v4:Play()

            return
        end

        if not u3905 then
            local v5, v6, v7
            u3905 = true

            for k = 1, 4 do
                v5 = u5470[k]
                v3 = u5470[k]
                v6, v7 = preview(u5470[k].button, u5357)
                v5.vp = v6
                v3.face = v7
            end
        end

        u5463 = false

        for n, m in u5470 do
            m.hover = false
            m.bar.Size = UDim2.fromScale(0, 1)

            showPortrait(n)
        end

        CanvasGroup.Visible = true
        TweenService:Create(
            CanvasGroup,
            TweenInfo.new(0.5, Enum.EasingStyle.Sine),
            {GroupTransparency = 0}
        ):Play()

        for i5, i6 in u5470 do
            i6.button.Position = i6.home + UDim2.fromOffset(0, 50)
            task.delay(
                i5 * 0.08 + 0.15,
                function()
                    -- Line: 2162
                    -- upvalues: TweenService (upval), i6 (val), i5 (val), u5470 (upval), u5424 (upval)
                    local v1 = TweenService
                    local button = i6.button
                    local v2 = TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    local v3 = {}
                    local v4 = u5470[i5]
                    local home = v4.home
                    local fromOffset = UDim2.fromOffset
                    v3.Position = home
                        - fromOffset(0, if v4.hover then 3 else if u5424 ~= i5 then 0 else 3)

                    v1:Create(button, v2, v3):Play()
                end
            )
        end

        task.delay(
            #u5470 * 0.08 + 0.15 + 0.5,
            function() -- Line: 2166; upvalues: u5431 (upval), u5463 (upval), refresh (upval)
                if u5431 then
                    u5463 = true
                    refresh()
                end
            end
        )

        v1 = u5470
        local button = v1[if u5424 == 0 then 1 else u5424].button

        if not require(Shared:WaitForChild("GamepadUI")).isPad() then
            return
        end

        GuiService.SelectedObject = button
    end

    u4724.Activated:Connect(function() -- Line: 2188; upvalues: ReplicatedStorage (val), openPicker (val)
        require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("AnalyticsClient")).step("play")
        openPicker(true)
    end)

    u5399.Activated:Connect(function() -- Line: 2192; upvalues: openPicker (val)
        openPicker(false)
    end)

    local Frame_6 = Instance.new("Frame")
    Frame_6.Size = UDim2.fromScale(1, 1)
    Frame_6.BackgroundColor3 = __real_registers[39]
    Frame_6.BackgroundTransparency = 0.35
    Frame_6.BorderSizePixel = 0
    Frame_6.Active = true
    Frame_6.Visible = false
    Frame_6.ZIndex = 30
    Frame_6.Parent = ScreenGui
    local Frame_7 = Instance.new("Frame")
    Frame_7.AnchorPoint = Vector2.new(0.5, 0.5)
    __real_registers[5] = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        UDim2.fromScale(0.5, 0.5)
    else
        UDim2.fromScale(0.5, 0.3)
    Frame_7.Position = __real_registers[5]
    Frame_7.Size = UDim2.fromOffset(620, 330)
    Frame_7.BackgroundColor3 = __real_registers[39]
    Frame_7.BackgroundTransparency = 0.08
    Frame_7.ZIndex = 31
    Frame_7.SelectionGroup = true
    Frame_7.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    Frame_7.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    Frame_7.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
    Frame_7.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
    Frame_7.Parent = Frame_6

    table.insert(u7741, Frame_7)

    __real_registers[39] = Instance.new("UICorner")
    __real_registers[39].CornerRadius = UDim.new(0, 4)
    __real_registers[39].Parent = Frame_7

    __real_registers[42](Frame_7, 0.55)
    UIStyle.menuTopLine(Frame_7)

    local u4056 = Instance.new("UIScale")
    u4056.Parent = Frame_7

    __real_registers[39] = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 2229
        -- upvalues: text (val), Frame_7 (val)
        -- types: a1: string, a3: number, a4: number, a5: number, a6: userdata, a7: number
        local v1 = text(Frame_7, a1, a2, a3, UDim2.fromOffset(40, a4), UDim2.new(1, -80, 0, a5), a6, a7, Enum.TextXAlignment.Left)
        v1.ZIndex = 32

        return v1
    end

    __real_registers[39](spaced("FOUNDING A CIVILIZATION"), Enum.FontWeight.Medium, 12, 34, 18, u7700, 0.45)
    __real_registers[39](spaced("WHAT WILL IT BE CALLED?"), Enum.FontWeight.Light, 30, 56, 42, u7700, 0)

    local TextBox_2 = Instance.new("TextBox")
    TextBox_2.BackgroundTransparency = 1
    TextBox_2.Position = UDim2.fromOffset(40, 128)
    TextBox_2.Size = UDim2.new(1, -80, 0, 56)
    TextBox_2.ClearTextOnFocus = false
    TextBox_2.FontFace = font(Enum.FontWeight.Medium)
    TextBox_2.PlaceholderText = "Type a name"
    TextBox_2.PlaceholderColor3 = Color3.fromRGB(110, 110, 116)
    TextBox_2.Text = ""
    TextBox_2.TextColor3 = u7700
    TextBox_2.TextSize = 34
    TextBox_2.TextXAlignment = Enum.TextXAlignment.Left
    TextBox_2.TextTruncate = Enum.TextTruncate.AtEnd
    TextBox_2.ZIndex = 32
    TextBox_2.Parent = Frame_7
    __real_registers[6] = Instance.new("Frame")
    __real_registers[6].Position = UDim2.new(0, 0, 1, 0)
    __real_registers[6].Size = UDim2.new(1, 0, 0, 2)
    __real_registers[6].BackgroundColor3 = u7700
    __real_registers[6].BackgroundTransparency = 0.3
    __real_registers[6].BorderSizePixel = 0
    __real_registers[6].ZIndex = 32
    __real_registers[6].Parent = TextBox_2

    ;(TextBox_2:GetPropertyChangedSignal("Text")):Connect(function() -- Line: 2259; upvalues: TextBox_2 (val)
        if #TextBox_2.Text > 18 then
            TextBox_2.Text = string.sub(TextBox_2.Text, 1, 18)
        end
    end)

    local u4159 = __real_registers[39]("3 to 18 letters. Every player in the galaxy will see it. You lead it.", Enum.FontWeight.Regular, 14, 196, 20, u5363, 0)
    local u4163 = Instance.new("TextButton")
    u4163.Position = UDim2.new(0, 40, 1, -81)
    u4163.Size = UDim2.fromOffset(150, 44)
    u4163.FontFace = font(Enum.FontWeight.Medium)
    u4163.Text = "←  " .. spaced("CANCEL")
    u4163.TextColor3 = u7700
    u4163.TextTransparency = 0.3
    u4163.TextSize = 14
    u4163.ZIndex = 32

    ghost(
        u4163,
        0.7,
        nil,
        function(a1) -- Line: 2274; upvalues: TweenService (val), u4163 (val), FAST (val); types: a1: boolean
            TweenService:Create(
                u4163,
                FAST,
                {TextTransparency = if not a1 then 0.3 else 0}
            ):Play()
        end
    )

    u4163.Parent = Frame_7
    __real_registers[7] = Instance.new("TextButton")
    __real_registers[7].AnchorPoint = Vector2.new(1, 0)
    __real_registers[7].Position = UDim2.new(1, -40, 1, -84)
    __real_registers[7].Size = UDim2.fromOffset(220, 50)
    __real_registers[7].FontFace = font(Enum.FontWeight.SemiBold)
    __real_registers[7].Text = spaced("FOUND IT")
    __real_registers[7].TextSize = 18
    __real_registers[7].ZIndex = 32

    __real_registers[44](__real_registers[7])

    __real_registers[7].Parent = Frame_7

    local function showNamer(a1)
        -- Line: 2289
        -- upvalues: Frame_6 (val), u4159 (val), u5363 (val), u4056 (val), TweenService (val), Shared (val)
        -- upvalues: GuiService (val), TextBox_2 (val), u5431 (ref), u3849 (val)
        -- types: a1: boolean
        Frame_6.Visible = a1

        if not a1 then
            if TextBox_2:IsFocused() then
                TextBox_2:ReleaseFocus()
            end

            if u5431 and require(Shared:WaitForChild("GamepadUI")).isPad() then
                GuiService.SelectedObject = u3849
            end

            return
        end

        u4159.Text = "3 to 18 letters. Every player in the galaxy will see it. You lead it."
        u4159.TextColor3 = u5363
        u4056.Scale = 0.92

        TweenService:Create(
            u4056,
            TweenInfo.new(0.35, Enum.EasingStyle.Back),
            {Scale = 1}
        ):Play()

        if require(Shared:WaitForChild("GamepadUI")).isPad() then
            GuiService.SelectedObject = TextBox_2
            return
        end

        TextBox_2:CaptureFocus()
    end

    __real_registers[48](
        __real_registers[59],
        UDim2.new(1, -134, 0, 0),
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then UDim2.fromOffset(124, 38) else UDim2.fromOffset(124, 74),
        12,
        function() -- Line: 2312; upvalues: Frame_6 (val)
            return not Frame_6.Visible
        end
    )

    v56()

    local u4283 = require(Shared:WaitForChild("GamepadUI"))

    local function shown(a1, a2) -- Line: 2324; upvalues: ScreenGui (val); types: a1: userdata?, a2: userdata
        if a1 and a1:IsDescendantOf(a2) and a1.Selectable then
            local Parent = a1

            while Parent do
                if Parent == ScreenGui then
                    break
                end

                if Parent:IsA("GuiObject") and not Parent.Visible then
                    return false
                end

                Parent = Parent.Parent
            end

            return true
        end

        return false
    end

    local function ours() -- Line: 2337; upvalues: LocalPlayer (val), Shared (val), ScreenGui (val), u4283 (val)
        local Attribute = LocalPlayer:GetAttribute("Rejoin")
        local v1 = require(Shared:WaitForChild("GamepadUI")).isPad()

        if v1 then
            v1 = false

            if ScreenGui.Parent ~= nil then
                v1 = false

                if LocalPlayer:GetAttribute("InMenu") == true then
                    v1 = not LocalPlayer:GetAttribute("Transition")

                    if v1 then
                        v1 = not LocalPlayer:GetAttribute("Loading")

                        if v1 then
                            v1 = not u4283.anyOpen()

                            if v1 then
                                v1 = false

                                if Attribute ~= "offer" then
                                    v1 = false

                                    if Attribute ~= "going" then
                                        v1 = false

                                        if Attribute ~= "returning" then
                                            v1 = false

                                            if Attribute ~= "inside" then
                                                v1 = false

                                                if Attribute ~= "window" then
                                                    v1 = false

                                                    if Attribute ~= "hole" then
                                                        v1 = Attribute ~= "builds"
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
        end

        return v1
    end

    task.spawn(function()
        -- Line: 2343
        -- upvalues: ScreenGui (val), ours (val), UserInputService (val), Frame_6 (val), shown (val), GuiService (val)
        -- upvalues: TextBox_2 (val), u5431 (ref), u5470 (val), u5424 (ref), u4765 (val), TextButton (val), u4724 (val)
        -- upvalues: u3849 (val)
        local button, v1

        while ScreenGui.Parent do
            if ours() and not UserInputService:GetFocusedTextBox() then
                v1 = if not Frame_6.Visible then ScreenGui else Frame_6

                if not shown(GuiService.SelectedObject, v1) then
                    button = if Frame_6.Visible then
                        TextBox_2
                    else
                        if not u5431 then
                            if not u4765.Visible then u4724 else TextButton
                        else
                            u5470[if u5424 == 0 then 1 else u5424].button

                    if u5431 and not Frame_6.Visible and not shown(button, v1) then
                        button = u3849
                    end

                    if shown(button, v1) then
                        GuiService.SelectedObject = button
                    end
                end
            end

            task.wait(0.25)
        end
    end)

    table.insert(
        u7594,
        (UserInputService.InputBegan:Connect(function(a1)
            -- Line: 2363
            -- upvalues: ours (val), u4283 (val), Frame_6 (val), TextBox_2 (val), u5431 (ref), u3849 (val), Shared (val)
            -- upvalues: GuiService (val), openPicker (val), u4765 (val), u5247 (ref)
            if a1.KeyCode == Enum.KeyCode.ButtonB
                and ours()
                and not u4283.justClosed() then
                if Frame_6.Visible then
                    Frame_6.Visible = false

                    if TextBox_2:IsFocused() then
                        TextBox_2:ReleaseFocus()
                    end

                    if u5431 and require(Shared:WaitForChild("GamepadUI")).isPad() then
                        GuiService.SelectedObject = u3849
                        return
                    end

                    return
                end

                if u5431 then
                    openPicker(false)
                    return
                end

                if u4765.Visible then
                    u4765.Visible = false
                    local v1 = u5247

                    if require(Shared:WaitForChild("GamepadUI")).isPad() then
                        GuiService.SelectedObject = v1
                    end
                end
            end
        end))
    )

    local u4334 = false

    local function teardown()
        -- Line: 2380
        -- upvalues: u4334 (ref), u5314 (ref), u7594 (val), RunService (val), Folder (val), u7644 (val), u7640 (ref)
        -- upvalues: u7616 (val), u7714 (val), ScreenGui_2 (val), u5294 (val), u4647 (val), CurrentCamera (val)
        -- upvalues: GuiService (val)
        if u4334 then
            return
        end

        u4334 = true
        u5314 = false

        for i, j in u7594 do
            j:Disconnect()
        end

        table.clear(u7594)
        RunService:UnbindFromRenderStep("MainMenu")

        _G.MenuStage = nil
        Folder:Destroy()

        for k, n in u7644 do
            n:Destroy()
        end

        table.clear(u7644)

        u7640 = nil
        u7616:Destroy()
        u7714.stop()
        ScreenGui_2:Destroy()

        for m, i5 in u5294 do
            i5.Enabled = true
        end

        for i6, i7 in u4647 do
            i7.LocalTransparencyModifier = 0
        end

        CurrentCamera.FieldOfView = 70
        GuiService.SelectedObject = nil
    end

    local u4391 = false

    local function restart()
        -- Line: 2412
        -- upvalues: u4391 (ref), teardown (val), LocalPlayer (val), CurrentCamera (val), ScreenGui (val)
        if u4391 then
            return
        end

        u4391 = true
        teardown()
        LocalPlayer:SetAttribute("InMenu", true)
        LocalPlayer:SetAttribute("DroppingIn", false)
        LocalPlayer:SetAttribute("Transition", nil)

        local DropInGrade = CurrentCamera:FindFirstChild("DropInGrade")

        if DropInGrade then
            DropInGrade:Destroy()
        end

        if ScreenGui.Parent then
            ScreenGui:Destroy()
        end

        local v1 = script:Clone()
        v1.Parent = script.Parent

        script:Destroy()
    end

    local function dropIn(a1, a2, a3, a4, a5)
        -- Line: 2437
        -- upvalues: u5314 (ref), u5334 (ref), teardown (val), CurrentCamera (val), ScreenGui (val), Frame (val)
        -- upvalues: font (val), spaced (val), u7700 (val), TweenService (val), LocalPlayer (val), restart (val)
        -- upvalues: ReplicatedStorage (val), Nations (ref), Planet (val), u7608 (val), Controls (val), GuiService (val)
        -- upvalues: fadeBlack (val)
        -- types: a1: number, a2: boolean, a3: function, a4: function, a5: function
        local Character_2, HumanoidRootPart_2, v1, v2, v3
        u5314 = false
        u5334 = nil

        teardown()

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
        ColorCorrectionEffect.Name = "DropInGrade"
        ColorCorrectionEffect.Saturation = -1
        ColorCorrectionEffect.Contrast = 0.32
        ColorCorrectionEffect.Brightness = -0.03
        ColorCorrectionEffect.Parent = CurrentCamera

        for i, j in ScreenGui:GetChildren() do
            if j ~= Frame and j:IsA("GuiObject") then
                j.Visible = false
            end
        end

        local TextLabel = Instance.new("TextLabel")
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(0.5, 0.5)
        TextLabel.Size = UDim2.fromOffset(500, 30)
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = font(Enum.FontWeight.Medium)
        TextLabel.Text = spaced(if not a2 then "ENTERING" else "RETURNING")
        TextLabel.TextColor3 = u7700
        TextLabel.TextTransparency = 1
        TextLabel.TextSize = 13
        TextLabel.ZIndex = 51
        TextLabel.Parent = ScreenGui

        TweenService:Create(
            TextLabel,
            TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0.6),
            {TextTransparency = 0.4}
        ):Play()

        local function placed() -- Line: 2469; upvalues: LocalPlayer (upval), a1 (val)
            local v1 = false

            if a1 < (LocalPlayer:GetAttribute("Placed") or 0) then
                v1 = type((LocalPlayer:GetAttribute("Nation"))) == "number"
            end

            return v1
        end

        local v4 = os.clock()
        local v5 = v4

        while true do
            v2 = false

            if a1 < (LocalPlayer:GetAttribute("Placed") or 0) then
                v2 = type((LocalPlayer:GetAttribute("Nation"))) == "number"
            end

            if v2 or v6() or not (os.clock() - v4 < 12) then
                break
            end

            if 3 < os.clock() - v5 then
                v5 = os.clock()
                v7()
            end

            task.wait(0.05)
        end

        v2 = false

        if a1 < (LocalPlayer:GetAttribute("Placed") or 0) then
            v2 = type((LocalPlayer:GetAttribute("Nation"))) == "number"
        end

        if not v2 and v6() then
            TextLabel.TextTransparency = 0.4
            TextLabel.Text = spaced(string.upper(v8()))

            task.wait(2.5)

            TextLabel.Text = spaced("RETURNING TO MENU")
            task.wait(1)
            restart()

            return
        end

        v2 = false

        if a1 < (LocalPlayer:GetAttribute("Placed") or 0) then
            v2 = type((LocalPlayer:GetAttribute("Nation"))) == "number"
        end

        if not v2 then
            TextLabel.TextTransparency = 0.4
            TextLabel.Text = spaced("RETURNING TO MENU")
            local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
            local Respawn = Remotes and Remotes:FindFirstChild("Respawn")
            v5 = if not Respawn then nil else if not Respawn:IsA("RemoteEvent") then nil else Respawn

            if v5 then
                v5:FireServer()
            end

            task.wait(8)
            restart()

            return
        end

        v4 = os.clock()
        local u376 = Nations

        if u376 then
            u376 = Nations:FindFirstChild((tostring((LocalPlayer:GetAttribute("Nation")))))
        end

        if u376 then
            local Character, HumanoidRootPart
            TextLabel.Text = spaced((if not v1 then "ENTERING " else "RETURNING TO ") .. string.upper((tostring((u376:GetAttribute("Name"))))))
            v2 = Planet.list[u376:GetAttribute("Planet")]

            while v2 do
                if not (os.clock() - v4 < 5) then
                    break
                end

                Character = LocalPlayer.Character
                HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart
                    and (if not v1 then
                        (HumanoidRootPart.Position - v2.center).Magnitude
                            < v2.radius + 500
                    else
                        1000 < (HumanoidRootPart.Position - Planet.HOLD).Magnitude) then
                    break
                end

                task.wait(0.05)
            end
        end

        while v1 do
            if u376 or not (os.clock() - v4 < 5) then
                break
            end

            Character_2 = LocalPlayer.Character
            HumanoidRootPart_2 = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart_2 and 1000 < (HumanoidRootPart_2.Position - Planet.HOLD).Magnitude then
                break
            end

            task.wait(0.05)
        end

        LocalPlayer:SetAttribute("DroppingIn", true)
        LocalPlayer:SetAttribute("InMenu", false)
        u7608:Disconnect()
        task.wait(0.4)

        v4 = os.clock()
        local u402 = OverlapParams.new()
        u402.FilterType = Enum.RaycastFilterType.Include

        local function hallPending() -- Line: 2534; upvalues: u376 (val), LocalPlayer (upval), u402 (val)
            local Attribute = u376 and u376:GetAttribute("Hall")
            local Character = LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if typeof(Attribute) == "CFrame"
                and HumanoidRootPart
                and not (60 < (HumanoidRootPart.Position - Attribute.Position).Magnitude) then
                u402.FilterDescendantsInstances = {workspace:FindFirstChild("TownHalls")}
                return #workspace:GetPartBoundsInRadius(Attribute.Position, 1, u402) == 0
            end

            return false
        end

        local v9 = false

        while true do
            if not (os.clock() - v4 < 6) then
                break
            end

            v3 = hallPending()
            v9 = v9 or v3

            if not v3
                and (LocalPlayer:GetAttribute("GroundPending") or 0) <= 0
                and (LocalPlayer:GetAttribute("LifePending") or 0) <= 0 then
                break
            end

            task.wait(0.1)
        end

        if v9 then
            task.wait(0.5)
        end

        LocalPlayer:SetAttribute("DroppingIn", false)
        Controls:Enable()

        GuiService.TouchControlsEnabled = true
        TweenService:Create(
            TextLabel,
            TweenInfo.new(0.2),
            {TextTransparency = 1}
        ):Play()

        fadeBlack(1, 0.7)

        v9 = TweenService:Create(
            ColorCorrectionEffect,
            TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0.3),
            {Saturation = 0, Contrast = 0, Brightness = 0}
        )
        v9:Play()
        v9.Completed:Wait()
        ColorCorrectionEffect:Destroy()
        LocalPlayer:SetAttribute("Transition", nil)
        ScreenGui:Destroy()
    end

    task.spawn(function()
        -- Line: 2571
        -- upvalues: ScreenGui (val), waitLeft (val), u5424 (ref), u3849 (val), spaced (val), LocalPlayer (val)
        -- upvalues: u5431 (ref), u5447 (ref), refresh (val)
        local Attribute, Attribute_2, Attribute_3, Attribute_4, v1, v2, v3, v4
        local v5 = 0
        local v6 = ""

        while ScreenGui.Parent do
            v1 = waitLeft(u5424)

            if v1 ~= v5 then
                u3849.Text = spaced(if not (v1 > 0) then "ENTER" else ("WAIT %*"):format(v1))
                u3849.TextTransparency = if not (v1 > 0) then 0 else 0.45
                v5 = v1
            end

            Attribute = LocalPlayer:GetAttribute("SpawnWait" .. 1)
            Attribute_2 = LocalPlayer:GetAttribute("SpawnWait" .. 2)
            v2 = if type(Attribute_2) ~= "number" then
                0
            else
                math.max(0, (math.ceil(Attribute_2 - (workspace:GetServerTimeNow()))))
            Attribute_3 = LocalPlayer:GetAttribute("SpawnWait" .. 3)
            v3 = if type(Attribute_3) ~= "number" then
                0
            else
                math.max(0, (math.ceil(Attribute_3 - (workspace:GetServerTimeNow()))))
            Attribute_4 = LocalPlayer:GetAttribute("SpawnWait" .. 4)
            v4 = if type(Attribute_4) ~= "number" then
                0
            else
                math.max(0, (math.ceil(Attribute_4 - (workspace:GetServerTimeNow()))))
            v1 = ("%* %* %* %*"):format(if type(Attribute) ~= "number" then 0 else math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow())))), v2, v3, v4)

            if v1 ~= v6 then
                v6 = v1

                if u5431 and not u5447 then
                    refresh()
                end
            end

            task.wait(0.2)
        end
    end)

    local function enter(a1)
        -- Line: 2591
        -- upvalues: u5447 (ref), waitLeft (val), u5424 (ref), refresh (val), u4159 (val), ReplicatedStorage (val)
        -- upvalues: u2551 (ref), seats (val), Nations (ref), showNamer (val), Frame_6 (val), TextBox_2 (val)
        -- upvalues: u5431 (ref), u3849 (val), Shared (val), GuiService (val), LocalPlayer (val), restart (val)
        -- upvalues: u4552 (ref), u5334 (ref), u5463 (ref), u5470 (val), TweenService (val), CanvasGroup (val)
        -- upvalues: Frame (val), fadeBlack (val), FAST (val), dropIn (val)
        -- types: a1: string?
        local Attribute_2, button, fromOffset, home, v1, v2, v3, v4

        if u5447 then
            return
        end

        local v5 = waitLeft(u5424)

        if v5 > 0 then
            refresh()

            if a1 then
                u4159.Text = ("You can go back to this nation in %* s."):format(v5)
                u4159.TextColor3 = Color3.fromRGB(255, 140, 120)
            end

            return
        end

        local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local PickNation = Remotes and Remotes:FindFirstChild("PickNation")

        if not (if not PickNation then nil else if not PickNation:IsA("RemoteEvent") then nil else PickNation) then
            if u2551 then
                u2551.Text = "Still connecting to the server..."
            end

            return
        end

        if u5424 ~= 0 and select(3, seats(u5424)) then
            refresh()
            return
        end

        local v6 = false

        if u5424 ~= 0 then
            local v7 = Nations and Nations:FindFirstChild((tostring(u5424)))
            v6 = (if not v7 then "" else tostring((v7:GetAttribute("Name")) or "")) == ""
        end

        local u90 = ""

        if v6 then
            if not a1 then
                showNamer(true)
                return
            end

            u90 = string.match(a1, "^%s*(.-)%s*$") or ""

            if #u90 < 3 then
                u4159.Text = "A name needs at least 3 letters."
                u4159.TextColor3 = Color3.fromRGB(255, 140, 120)

                return
            end
        end

        Frame_6.Visible = false

        if TextBox_2:IsFocused() then
            TextBox_2:ReleaseFocus()
        end

        if u5431 and require(Shared:WaitForChild("GamepadUI")).isPad() then
            GuiService.SelectedObject = u3849
        end

        u5447 = true
        LocalPlayer.CharacterAdded:Once(restart)

        v6 = LocalPlayer:GetAttribute("Placed") or 0
        local u416 = u5424
        local u246 = LocalPlayer:GetAttribute("PickRefused") or 0

        local function refused() -- Line: 2638; upvalues: LocalPlayer (upval), u246 (val)
            local Attribute = LocalPlayer:GetAttribute("Rejoin")
            local v1 = true

            if not (u246 < (LocalPlayer:GetAttribute("PickRefused") or 0)) then
                v1 = true

                if Attribute ~= "offer" then
                    v1 = true

                    if Attribute ~= "builds" then
                        v1 = true

                        if Attribute ~= "hole" then
                            v1 = Attribute == "inside"
                        end
                    end
                end
            end

            return v1
        end

        local function why() -- Line: 2642; upvalues: LocalPlayer (upval)
            if LocalPlayer:GetAttribute("Rejoin") == "builds" then
                return "You have a saved build"
            end

            if LocalPlayer:GetAttribute("Rejoin") == "offer" then
                return "Your last character was still waiting"
            end

            return (tostring((LocalPlayer:GetAttribute("PickRefusedWhy")) or "This nation is full"))
        end

        v5:FireServer(u416, u90, u4552)
        LocalPlayer:SetAttribute("Transition", true)

        u5334 = os.clock()
        u5463 = false
        local v8 = nil

        for i, j in u5470, nil, v8 do
            task.delay(
                (i - 1) * 0.035,
                function() -- Line: 2659; upvalues: u5447 (upval), TweenService (upval), j (val)
                    if u5447 then
                        TweenService:Create(
                            j.button,
                            TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                            {Position = j.home + UDim2.fromOffset(0, 36)}
                        ):Play()
                    end
                end
            )
        end

        v5 = TweenService:Create(
            CanvasGroup,
            TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.05),
            {GroupTransparency = 1}
        )
        v5:Play()

        Frame.ZIndex = 50
        local v9 = TweenService:Create(
            Frame,
            TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 0.15),
            {BackgroundTransparency = 0}
        )

        v9:Play()

        local v10 = os.clock()

        while true do
            if not (os.clock() - v10 < 0.78) then
                break
            end

            Attribute_2 = LocalPlayer:GetAttribute("Rejoin")
            v8 = true

            if not (u246 < (LocalPlayer:GetAttribute("PickRefused") or 0)) then
                v8 = true

                if Attribute_2 ~= "offer" then
                    v8 = true

                    if Attribute_2 ~= "builds" then
                        v8 = true

                        if Attribute_2 ~= "hole" then
                            v8 = Attribute_2 == "inside"
                        end
                    end
                end
            end

            if v8 then
                break
            end

            task.wait()
        end

        v10 = LocalPlayer:GetAttribute("Rejoin")
        v8 = true

        if not (u246 < (LocalPlayer:GetAttribute("PickRefused") or 0)) then
            v8 = true

            if v10 ~= "offer" then
                v8 = true

                if v10 ~= "builds" then
                    v8 = true

                    if v10 ~= "hole" then
                        v8 = v10 == "inside"
                    end
                end
            end
        end

        if not v8 then
            dropIn(
                v6,
                false,
                function() -- Line: 2699; upvalues: ReplicatedStorage (upval), u416 (val), u90 (ref), u4552 (upval)
                    local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
                    local PickNation = Remotes and Remotes:FindFirstChild("PickNation")
                    local v1 = if not PickNation then
                        nil
                    else
                        if not PickNation:IsA("RemoteEvent") then nil else PickNation

                    if v1 then
                        v1:FireServer(u416, u90, u4552)
                    end
                end,
                refused,
                why
            )
            return
        end

        v9:Cancel()
        v5:Cancel()

        u5334 = nil
        LocalPlayer:SetAttribute("Transition", nil)
        fadeBlack(1, 0.35)

        TweenService:Create(
            CanvasGroup,
            FAST,
            {GroupTransparency = 0}
        ):Play()

        u5447 = false
        u5424 = 0
        local v11 = nil
        local v12 = nil

        for k, n in u5470, v11, v12 do
            v1 = TweenService
            button = n.button
            v2 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            v3 = {}
            v4 = u5470[k]
            home = v4.home
            fromOffset = UDim2.fromOffset
            v3.Position = home
                - fromOffset(0, if v4.hover then 3 else if u5424 ~= k then 0 else 3)

            v1:Create(button, v2, v3):Play()
        end

        task.delay(
            0.35,
            function() -- Line: 2686; upvalues: u5431 (upval), u5447 (upval), u5463 (upval), refresh (upval)
                if u5431 and not u5447 then
                    u5463 = true
                    refresh()
                end
            end
        )

        refresh()

        if u2551 then
            u2551.Text = (if LocalPlayer:GetAttribute("Rejoin") == "builds" then
                "You have a saved build"
            else
                if LocalPlayer:GetAttribute("Rejoin") ~= "offer" then
                    tostring((LocalPlayer:GetAttribute("PickRefusedWhy")) or "This nation is full")
                else
                    "Your last character was still waiting")
                .. (if u416 == 0 then
                    "."
                else
                    if not (0 < (waitLeft(u416))) then
                        ". Pick another nation, or no pick to join the smallest."
                    else
                        ".")
        end

        if require(Shared:WaitForChild("GamepadUI")).isPad() then
            GuiService.SelectedObject = u3849
        end
    end

    local function comeBack()
        -- Line: 2709
        -- upvalues: u5447 (ref), Frame_6 (val), TextBox_2 (val), u5431 (ref), u3849 (val), Shared (val)
        -- upvalues: GuiService (val), LocalPlayer (val), Frame (val), fadeBlack (val), restart (val)
        -- upvalues: ReplicatedStorage (val), ScreenGui (val), u7616 (val), dropIn (val)
        if u5447 then
            return
        end

        u5447 = true
        Frame_6.Visible = false

        if TextBox_2:IsFocused() then
            TextBox_2:ReleaseFocus()
        end

        if u5431 and require(Shared:WaitForChild("GamepadUI")).isPad() then
            GuiService.SelectedObject = u3849
        end

        LocalPlayer:SetAttribute("Transition", true)

        Frame.ZIndex = 50
        fadeBlack(0, 0.3)

        local v1 = os.clock()

        while LocalPlayer:GetAttribute("Loading") do
            if not (os.clock() - v1 < 40) then
                break
            end

            task.wait(0.1)
        end

        fadeBlack(0, 0.2)
        task.wait(0.35)
        LocalPlayer.CharacterAdded:Once(restart)

        local Attribute = LocalPlayer:GetAttribute("VoidArrive")

        if Attribute then
            pcall(function()
                -- Line: 2728
                -- upvalues: ReplicatedStorage (upval), ScreenGui (upval), u7616 (upval), Attribute (val)
                local BlackHole = require((ReplicatedStorage:WaitForChild("ShipClient", 5)):WaitForChild("BlackHole", 5))
                BlackHole.interior(false)

                local v1 = u7616
                ScreenGui.Enabled = false
                v1.Enabled = false
                local tunnel = BlackHole.tunnel
                v1 = {short = true}
                local v2 = {PaintTone = if typeof(Attribute) ~= "Color3" then nil else Attribute}
                v2.PaintPlanet = if type(Attribute) ~= "number" then
                    nil
                else
                    if Attribute == 0 then nil else Attribute
                v1.look = v2

                tunnel(v1)
            end)

            Frame.BackgroundTransparency = 0
            ScreenGui.Enabled = true
        end

        local function ask() -- Line: 2738; upvalues: ReplicatedStorage (upval)
            local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
            local Rejoin = Remotes and Remotes:FindFirstChild("Rejoin")
            local v1 = if not Rejoin then nil else if not Rejoin:IsA("RemoteEvent") then nil else Rejoin

            if v1 then
                v1:FireServer("land")
            end
        end

        local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local Rejoin = Remotes and Remotes:FindFirstChild("Rejoin")
        local v2 = if not Rejoin then nil else if not Rejoin:IsA("RemoteEvent") then nil else Rejoin

        if v2 then
            v2:FireServer("land")
        end

        dropIn(
            LocalPlayer:GetAttribute("Placed") or 0,
            true,
            ask,
            function() -- Line: 2745; upvalues: LocalPlayer (upval)
                local Attribute = LocalPlayer:GetAttribute("Rejoin")
                local v1 = false

                if Attribute ~= "returning" then
                    v1 = Attribute ~= "back"
                end

                return v1
            end,
            function() -- Line: 2748; upvalues: LocalPlayer (upval)
                return (tostring(LocalPlayer:GetAttribute("RejoinWhy") or LocalPlayer:GetAttribute("RejoinNote") or "That didn't work"))
            end
        )
    end

    local function v81()
        -- Line: 2752
        -- upvalues: LocalPlayer (val), comeBack (val), u5447 (ref), u4724 (val), u5431 (ref), u3849 (val), Shared (val)
        -- upvalues: GuiService (val)
        local Attribute = LocalPlayer:GetAttribute("Rejoin")

        if Attribute == "returning" then
            comeBack()
            return
        end

        if Attribute == nil and not u5447 and u4724.Visible then
            local v1 = if not u5431 then u4724 else u3849

            if require(Shared:WaitForChild("GamepadUI")).isPad() then
                GuiService.SelectedObject = v1
            end
        end
    end

    table.insert(u7594, ((LocalPlayer:GetAttributeChangedSignal("Rejoin")):Connect(v81)))
    task.spawn(v81)

    u3849.Activated:Connect(function() -- Line: 2762; upvalues: enter (val)
        enter()
    end)

    __real_registers[7].Activated:Connect(function() -- Line: 2765; upvalues: enter (val), TextBox_2 (val)
        enter(TextBox_2.Text)
    end)

    TextBox_2.FocusLost:Connect(function(a1) -- Line: 2768; upvalues: enter (val), TextBox_2 (val)
        if a1 then
            enter(TextBox_2.Text)
        end
    end)

    u4163.Activated:Connect(function()
        -- Line: 2773
        -- upvalues: Frame_6 (val), TextBox_2 (val), u5431 (ref), u3849 (val), Shared (val), GuiService (val)
        Frame_6.Visible = false

        if TextBox_2:IsFocused() then
            TextBox_2:ReleaseFocus()
        end

        if u5431 and require(Shared:WaitForChild("GamepadUI")).isPad() then
            GuiService.SelectedObject = u3849
        end
    end)
end