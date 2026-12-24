-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.MutantCard
-- Decompile time: 38.23 ms

local v1, v2
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local FXBudget = require(Shared:WaitForChild("FXBudget"))
local HitFeel = require(Shared:WaitForChild("HitFeel"))
local Sfx = require(Shared:WaitForChild("Sfx"))
local UIStyle = require(Shared:WaitForChild("UIStyle"))
local LocalPlayer = Players.LocalPlayer
local __G = _G
local Ascendant = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("Ascendant")
local u68 = Color3.fromRGB(240, 238, 236)
local u73 = Color3.fromRGB(206, 24, 20)
local u78 = Color3.fromRGB(112, 6, 8)
local u83 = Color3.fromRGB(3, 2, 3)
local Heartbeat = Sfx.Ships.Heartbeat
local u86 = {}
local sting = Sfx.Death.sting
local thump = Sfx.HeavyImpact.thump
local swell = Sfx.Boom.swell
local v3 = Sfx.Lab.strain[1]
u86[1] = Heartbeat
u86[2] = sting
u86[3] = thump
u86[4] = swell
u86[5] = v3
u86[6] = Sfx.Lab.strain[2]

local function smooth(a1) -- Line: 50; types: a1: number
    local v1 = math.clamp(a1, 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function out3(a1) -- Line: 54; types: a1: number
    return 1 - (1 - math.clamp(a1, 0, 1)) ^ 3
end

local function dice(a1, a2) -- Line: 58; types: a1: number, a2: number
    local v1 = math.sin(a1 * 12.9898 + a2 * 78.233) * 43758.5453
    return (v1 - math.floor(v1)) * 2 - 1
end

local function isCalm() -- Line: 62; upvalues: LocalPlayer (val), GuiService (val)
    local ReducedMotionEnabled = true

    if LocalPlayer:GetAttribute("ReduceFlashing") ~= true then
        ReducedMotionEnabled = GuiService.ReducedMotionEnabled
    end

    return ReducedMotionEnabled
end

local function screen(a1) -- Line: 66; upvalues: LocalPlayer (val); types: a1: number
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MutantCard"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = a1
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    return ScreenGui
end

local function frame(a1, a2, a3, a4) -- Line: 77; types: a1: userdata, a2: userdata, a3: number, a4: number
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = a2
    Frame.BackgroundTransparency = a3
    Frame.BorderSizePixel = 0
    Frame.ZIndex = a4
    Frame.Parent = a1

    return Frame
end

local u106 = {}
u106[Enum.FontWeight.Medium] = Enum.Font.GothamMedium
u106[Enum.FontWeight.Heavy] = Enum.Font.GothamBlack

local function width(a1, a2) -- Line: 96; upvalues: TextService (val), u106 (val); types: a1: string
    return TextService:GetTextSize(a1, 100, u106[a2], (Vector2.new(100000, 100000))).X
end

local function write(a1, a2, a3, a4, a5, a6)
    -- Line: 99
    -- upvalues: TextService (val), u106 (val), UIStyle (val)
    -- types: a1: userdata, a2: string, a4: userdata, a5: number, a6: number?
    local TextLabel, X, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {""}
    local v14 = a5

    for i in string.gmatch(a2, "%S+") do
        v2 = v13[#v13]
        v3 = if v2 ~= "" then v2 .. " " .. i else i

        if not v15 or v2 == "" then
            v13[#v13] = v3
        else
            v6 = u106[v8]
            v7 = Vector2.new(100000, 100000)

            if not (v15 < TextService:GetTextSize(v3, 100, v6, v7).X) then
                v13[#v13] = v3
            else
                table.insert(v13, i)
            end
        end
    end

    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = v14
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame
    local v16 = 0

    for j, k in v13 do
        v9 = u106[v8]
        v10 = Vector2.new(100000, 100000)
        v16 = math.max(v16, (TextService:GetTextSize(k, 100, v9, v10)).X)
    end

    local v17 = {}
    v2 = nil
    v3 = nil

    for n, m in v13, v2, v3 do
        v10 = u106[v8]
        v11 = Vector2.new(100000, 100000)
        v4 = (v16 - TextService:GetTextSize(m, 100, v10, v11).X) / 2
        v5 = 0
        v6 = #m

        for i5 = 1, v6 do
            X = TextService:GetTextSize(string.sub(m, 1, i5), 100, u106[v8], (Vector2.new(100000, 100000))).X
            v10 = string.sub(m, i5, i5)

            if v10 ~= " " then
                TextLabel = Instance.new("TextLabel")
                TextLabel.BackgroundTransparency = 1
                TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                TextLabel.Size = UDim2.fromOffset(140, 140)
                TextLabel.FontFace = UIStyle.font(v8)
                TextLabel.Text = v10
                TextLabel.TextSize = 100
                TextLabel.TextColor3 = v12
                TextLabel.TextTransparency = 1
                TextLabel.ZIndex = v14
                TextLabel.Parent = Frame

                table.insert(
                    v17,
                    {
                        at = 0,
                        r = 0,
                        l = TextLabel,
                        x = v4 + (v5 + X) / 2,
                        y = (n - 0.5) * 100 * 1.2,
                    }
                )
            end

            v5 = X
        end
    end

    local v18 = #v13 * 100 * 1.2
    Frame.Size = UDim2.fromOffset(v16, v18)
    Frame.Parent = v1

    return {
        box = Frame,
        sc = UIScale,
        w = v16,
        h = v18,
        letters = v17,
    }
end

local function put(a1, a2, a3, a4, a5) -- Line: 150; types: a1: table, a2: number, a3: number, a4: number, a5: number
    a1.l.Position = UDim2.fromOffset(a1.x + a2, a1.y + a3)
    a1.l.Rotation = a4
    a1.l.TextTransparency = a5
end

local u114 = nil

local function changing(a1) -- Line: 160; types: a1: userdata
    local v1 = true

    if a1:GetAttribute("Transforming") == nil then
        v1 = a1:GetAttribute("Form") ~= nil
    end

    return v1
end

local function taken(a1) -- Line: 164; upvalues: LocalPlayer (val); types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if Humanoid and not (Humanoid.Health <= 0) and LocalPlayer:GetAttribute("InMenu") ~= true then
        if a1:GetAttribute("Strapped") ~= true and a1:GetAttribute("LabSeat") ~= true then
            local v1 = true

            if a1:GetAttribute("Downed") == nil then
                v1 = true

                if a1:GetAttribute("InShip") == nil then
                    v1 = true

                    if a1:GetAttribute("ShipSeat") == nil then
                        v1 = true

                        if a1:GetAttribute("Exo") == nil then
                            v1 = true

                            if a1:GetAttribute("RigFly") == nil then
                                v1 = a1:GetAttribute("WingFly") ~= nil
                            end
                        end
                    end
                end
            end

            return v1
        end

        return false
    end

    return true
end

local function play(a1, a2, a3) -- Line: 176; upvalues: Sfx (val); types: a1: userdata, a3: number
    local Sound = Instance.new("Sound")
    Sfx.apply(Sound, a2, a3)

    local v1 = Sfx.vary(a2.id)
    Sound.PlaybackSpeed = Sound.PlaybackSpeed * v1
    Sound.Parent = a1

    Sound:Play()

    return v1
end

local function run(a1, a2, a3, a4)
    -- Line: 187
    -- upvalues: u114 (ref), RunService (val), LocalPlayer (val)
    -- types: a1: userdata, a2: table, a3: function, a4: function
    if u114 then
        u114()
    end

    table.sort(
        a2,
        function(a1, a2) -- Line: 191
            return a1.at < a2.at
        end
    )

    local u14 = os.clock()
    local u15 = 1
    local u16 = false
    local u17 = nil
    u17 = (RunService.RenderStepped:Connect(function()
        -- Line: 205
        -- upvalues: u14 (val), LocalPlayer (upval), a1 (val), u16 (ref), u17 (ref), u114 (upval), a4 (val), u15 (ref)
        -- upvalues: a2 (val), a3 (val)
        local v1 = os.clock() - u14

        if LocalPlayer.Character == a1 and a1.Parent and not (v1 > 10) then
            while u15 <= #a2 do
                if not (a2[u15].at <= v1) then
                    break
                end

                u15 = u15 + 1
                a2[u15 - 1].run()
            end

            if a3(v1) then
                if u16 then
                    return
                end

                u16 = true
                u17:Disconnect()

                u114 = nil
                a4()
            end

            return
        end

        if u16 then
            return
        end

        u16 = true
        u17:Disconnect()

        u114 = nil
        a4()
    end))

    function u114() -- Line: 196; upvalues: u16 (ref), u17 (ref), u114 (upval), a4 (val)
        if u16 then
            return
        end

        u16 = true
        u17:Disconnect()

        u114 = nil
        a4()
    end
end

local function edges(a1, a2, a3) -- Line: 223; types: a1: userdata, a2: userdata, a3: number
    local Frame, UIGradient, v1
    local u3 = {}
    local v2, v3 = a2, a1

    for i = 0, 3 do
        Frame = Instance.new("Frame")
        Frame.BackgroundColor3 = v2
        Frame.BackgroundTransparency = 1
        Frame.BorderSizePixel = 0
        Frame.ZIndex = 1
        Frame.Parent = v3
        v1 = if not (i % 2 == 0) then UDim2.fromScale(1, v4) else UDim2.fromScale(v4, 1)
        Frame.Size = v1
        Frame.AnchorPoint = if i < 2 then Vector2.zero else Vector2.new(1, 1)
        v1 = if i < 2 then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 1)
        Frame.Position = v1
        UIGradient = Instance.new("UIGradient")
        UIGradient.Rotation = i * 90
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.35, 0.42),
            NumberSequenceKeypoint.new(0.7, 0.84),
            (NumberSequenceKeypoint.new(1, 1)),
        })
        UIGradient.Parent = Frame
        u3[i + 1] = Frame
    end

    return function(a1) -- Line: 238; upvalues: u3 (val); types: a1: number
        for i, j in u3 do
            j.BackgroundTransparency = 1 - math.clamp(a1, 0, 1)
        end
    end
end

local function quiet(a1, a2, a3)
    -- Line: 246
    -- upvalues: LocalPlayer (val), GuiService (val), Sfx (val), u86 (val), edges (val), u83 (val), write (val)
    -- upvalues: u68 (val), Heartbeat (val), run (val), taken (val), u73 (val)
    -- types: a1: userdata, a2: string, a3: boolean
    local v1, v2, v3, v4
    local ReducedMotionEnabled = true

    if LocalPlayer:GetAttribute("ReduceFlashing") ~= true then
        ReducedMotionEnabled = GuiService.ReducedMotionEnabled
    end

    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = if not CurrentCamera then
        Vector2.new(1280, 720)
    else
        CurrentCamera.ViewportSize

    Sfx.hold(u86)

    local u325 = Instance.new("ScreenGui")
    u325.Name = "MutantCard"
    u325.ResetOnSpawn = false
    u325.IgnoreGuiInset = true
    u325.ScreenInsets = Enum.ScreenInsets.None
    u325.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    u325.DisplayOrder = -3
    u325.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MutantCard"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 7
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local u317 = edges(u325, u83, 0.42)
    local v5 = math.clamp(math.min(ViewportSize.Y * 0.052, ViewportSize.X * 0.05), 19, 46)
    local u335 = v5 / 100
    local u338 = write(ScreenGui, a2, Enum.FontWeight.Medium, u68, 3, ViewportSize.X * 0.84 / u335)
    u338.box.Position = UDim2.fromScale(0.5, 0.34)
    local u321 = Instance.new("Frame")
    u321.BackgroundColor3 = u83
    u321.BackgroundTransparency = 1
    u321.BorderSizePixel = 0
    u321.ZIndex = 1
    u321.Parent = ScreenGui
    u321.AnchorPoint = Vector2.new(0.5, 0.5)
    u321.Position = UDim2.fromScale(0.5, 0.34)
    u321.Size = UDim2.new(1, 0, 0, u338.h * u335 + v5 * 7)
    v5 = Instance.new("UIGradient")
    v5.Rotation = 90
    v5.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.18, 0.88),
        NumberSequenceKeypoint.new(0.38, 0.55),
        NumberSequenceKeypoint.new(0.5, 0.46),
        NumberSequenceKeypoint.new(0.62, 0.55),
        NumberSequenceKeypoint.new(0.82, 0.88),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    v5.Parent = u321
    v5 = if not a3 then 0.6 else 0.5
    local u298 = {}
    local v6 = nil
    local v7 = nil

    for i, j in u338.letters, v6, v7 do
        if j.l.Text == "." then
            v2 = 0.2
        elseif not a3 then
            v2 = 0.047
        else
            v4 = math.sin(i * 12.9898 + 234.699) * 43758.5453
            v2 = ((v4 - math.floor(v4)) * 2 - 1) * 0.03 + 0.058
        end

        v5 = v5 + v2
        j.at = v5
        v3 = math.sin(i * 12.9898 + 547.6310000000001) * 43758.5453
        j.r = (v3 - math.floor(v3)) * 2 - 1
        j.l.TextStrokeColor3 = u83
        v2 = a3 and not v1 and i % 5 == 3
        u298[i] = v2
    end

    local u167 = if not a3 then {0.5} else {0.35, 1.3}
    local v8 = {}

    for k, n in u167 do
        table.insert(
            v8,
            {
                at = n,
                run = function() -- Line: 284; upvalues: ScreenGui (val), Heartbeat (upval), a3 (val), Sfx (upval)
                    local v1 = Heartbeat
                    local v2 = if not a3 then 1 else 1.15
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, v1, v2)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )
    end

    local u183 = if not a3 then 0.68 else 0.86
    local u184 = 4.8

    run(
        a1,
        v8,
        function(a1_2)
            -- Line: 290
            -- upvalues: LocalPlayer (upval), taken (upval), a1 (val), u184 (ref), u167 (val), u317 (val), u183 (val)
            -- upvalues: u321 (val), u338 (val), u335 (val), ReducedMotionEnabled (val), a3 (val), u298 (val)
            -- upvalues: u68 (upval), u73 (upval)
            local l_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14

            if LocalPlayer:GetAttribute("InMenu") == true then
                return true
            end

            if taken(a1) then
                u184 = math.min(u184, a1_2 + 0.15)
            else
                v1 = true

                if a1:GetAttribute("Transforming") == nil then
                    v1 = a1:GetAttribute("Form") ~= nil
                end

                if v1 then
                    u184 = math.min(u184, a1_2 + 0.15)
                end
            end

            if u184 <= a1_2 then
                return true
            end

            v1 = if not (u184 < 4.8) then 1 else (u184 - a1_2) / 0.15
            local v15 = 0
            local v16 = nil
            local v17 = nil

            for i, j in u167, v16, v17 do
                v13 = {0.06, 0.34}
                v14 = nil
                v2 = nil

                for k, n in v13, v14, v2 do
                    v5 = a1_2 - j - n

                    if v5 > 0 then
                        v12 = math.clamp(v5 / 0.05, 0, 1)
                        v15 = math.max(v15, (if not (n < 0.1) then 0.65 else 1) * (v12 * v12 * (3 - v12 * 2)) * (math.exp(-v5 * 6)))
                    end
                end
            end

            local v18 = math.clamp(a1_2 / 1.1, 0, 1)
            v17 = v18 * v18 * (3 - v18 * 2)
            v13 = math.clamp((4.8 - a1_2) / 0.95, 0, 1)
            local v19 = v17 * (v13 * v13 * (3 - v13 * 2)) * v1

            u317(v19 * (u183 + v15 * 0.12))

            u321.BackgroundTransparency = 1 - v19 * 0.85
            local sc = u338.sc
            v13 = 1 + 0.012 * a1_2 / 4.8
            sc.Scale = u335 * (v13 + (if not ReducedMotionEnabled then v15 * 0.03 else 0))
            v19 = math.floor(a1_2 * 12)
            v17 = nil
            local v20 = nil

            for m, i5 in u338.letters, v17, v20 do
                v15 = a1_2 - i5.at
                v3 = math.clamp(v15 / 0.5, 0, 1)
                v14 = v3 * v3 * (3 - v3 * 2)
                v4 = math.clamp((a1_2 - 3.8499999999999996 - (i5.r * 0.5 + 0.5) * 0.4) / 0.5, 0, 1)
                v2 = v4 * v4 * (3 - v4 * 2)
                v3 = 0
                v4 = ((1 - (1 - (1 - math.clamp(v15 / 0.6, 0, 1)) ^ 3)) * 0.22 - v2 * 0.1) * 100
                v5 = 0

                if a3 and not ReducedMotionEnabled and v15 > 0 then
                    v8 = math.clamp((a1_2 - 1) / 2.4, 0, 1)
                    v6 = v8 * v8 * (3 - v8 * 2)
                    v7 = v6 * 3.5000000000000004
                    v9 = math.sin(v19 * 12.9898 + m * 78.233) * 43758.5453
                    v3 = v7 * ((v9 - math.floor(v9)) * 2 - 1)
                    v8 = v6 * 4
                    v10 = m + 40
                    v11 = math.sin(v19 * 12.9898 + v10 * 78.233) * 43758.5453
                    v4 = v4 + v8 * ((v11 - math.floor(v11)) * 2 - 1)
                    v7 = v6 * 4
                    v9 = m + 80
                    v10 = math.sin(v19 * 12.9898 + v9 * 78.233) * 43758.5453
                    v5 = v7 * ((v10 - math.floor(v10)) * 2 - 1)

                    if u298[m] then
                        v6 = 1
                            - (1 - math.clamp((a1_2 - 2.3 - i5.r * 0.35) / 0.16, 0, 1)) ^ 3
                        v4 = v4 + v6 * 10
                        v5 = v5 + i5.r * 13 * v6
                    end
                end

                v9 = 1 - v14 * (1 - v2) * v1
                i5.l.Position = UDim2.fromOffset(i5.x + v3, i5.y + v4)
                i5.l.Rotation = v5
                i5.l.TextTransparency = v9
                i5.l.TextStrokeTransparency = 1 - v14 * 0.35 * (1 - v2) * v1

                if u298[m] then
                    l_2 = i5.l
                    v7 = u68
                    v9 = u73
                    v5 = math.clamp((a1_2 - 2.2) / 0.5, 0, 1)
                    l_2.TextColor3 = v7:Lerp(v9, v5 * v5 * (3 - v5 * 2))
                end
            end

            return false
        end,
        function() -- Line: 337; upvalues: u325 (val), ScreenGui (val), a3 (val), LocalPlayer (upval)
            u325:Destroy()
            ScreenGui:Destroy()

            if not a3 then
                LocalPlayer:SetAttribute("MutantCard", nil)
            end
        end
    )

    if not a3 then
        LocalPlayer:SetAttribute("MutantCard", true)
    end
end

local u121 = {
    {
        s = "IT'S AWAKE",
        x = 0.5,
        y = 0.46,
        w = 0.82,
        r = -4,
        from = 0.9,
        to = 1.4,
        c = u68,
    },
    {
        s = "LET ME OUT",
        x = 0.45,
        y = 0.27,
        w = 0.6,
        r = 5,
        from = 1.4,
        to = 1.95,
        c = u73,
    },
    {
        s = "let me out",
        x = 0.64,
        y = 0.53,
        w = 0.44,
        r = -9,
        from = 1.5,
        to = 1.95,
        c = u68,
    },
    {
        s = "LET ME OUT",
        x = 0.37,
        y = 0.77,
        w = 0.52,
        r = 3,
        from = 1.6,
        to = 1.95,
        c = u68,
    },
    {
        s = "OUT",
        x = 0.82,
        y = 0.8,
        w = 0.2,
        r = 15,
        from = 1.69,
        to = 1.95,
        extra = true,
        c = u73,
    },
    {
        s = "OUT",
        x = 0.14,
        y = 0.52,
        w = 0.17,
        r = -17,
        from = 1.76,
        to = 1.95,
        extra = true,
        c = u68,
    },
    {
        s = "OUT",
        x = 0.85,
        y = 0.25,
        w = 0.15,
        r = -8,
        from = 1.83,
        to = 1.95,
        extra = true,
        c = u68,
    },
    {
        s = "I WAS HERE",
        x = 0.5,
        y = 0.34,
        w = 0.66,
        r = -3,
        from = 1.95,
        to = 2.45,
        c = u83,
    },
    {
        s = "THE WHOLE TIME",
        x = 0.5,
        y = 0.64,
        w = 0.84,
        r = 2.5,
        from = 2.08,
        to = 2.45,
        c = u83,
    },
}
local u131 = {0, 0.46, 0.86, 1.2, 1.48, 1.71, 1.9, 2.06, 2.2, 2.33}

local function psycho(a1, a2, a3)
    -- Line: 366
    -- upvalues: LocalPlayer (val), GuiService (val), FXBudget (val), edges (val), u83 (val), write (val), u68 (val)
    -- upvalues: Heartbeat (val), Sfx (val), u121 (val), u73 (val), u78 (val), UIStyle (val), u131 (val), HitFeel (val)
    -- upvalues: run (val), taken (val)
    -- types: a1: userdata, a2: number, a3: boolean
    local u396, v1, v2, v3
    local ReducedMotionEnabled = true

    if LocalPlayer:GetAttribute("ReduceFlashing") ~= true then
        ReducedMotionEnabled = GuiService.ReducedMotionEnabled
    end

    local u884 = FXBudget.reduced()
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = if not CurrentCamera then
        Vector2.new(1280, 720)
    else
        CurrentCamera.ViewportSize
    local v4 = ViewportSize.X < ViewportSize.Y
    local u900 = 3 / a2
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MutantCard"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 44
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    ColorCorrectionEffect.Name = "MutantPsycho"
    ColorCorrectionEffect.Parent = CurrentCamera
    local u890 = edges(ScreenGui, u83, 0.5)
    local v5 = u83
    local u921 = Instance.new("Frame")
    u921.BackgroundColor3 = v5
    u921.BackgroundTransparency = 1
    u921.BorderSizePixel = 0
    u921.ZIndex = 2
    u921.Parent = ScreenGui
    u921.Size = UDim2.fromScale(1, 1)
    local v6 = u83
    local u925 = Instance.new("Frame")
    u925.BackgroundColor3 = v6
    u925.BackgroundTransparency = 1
    u925.BorderSizePixel = 0
    u925.ZIndex = 3
    u925.Parent = ScreenGui
    u925.Size = UDim2.fromScale(1, 1)
    local u931 = math.clamp(math.min(ViewportSize.Y * 0.06, ViewportSize.X * 0.055), 20, 54)
        / 100

    local function voice(a1)
        -- Line: 383
        -- upvalues: write (upval), u925 (val), u68 (upval), ViewportSize (val), u931 (val)
        -- types: a1: string
        local v1 = write(u925, a1, Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        v1.box.Position = UDim2.fromScale(0.5, 0.46)
        v1.sc.Scale = u931

        return v1
    end

    local u393 = nil
    local u938 = {}

    local function cue(a1, a2) -- Line: 391; upvalues: u938 (val), u900 (val); types: a1: number, a2: function
        table.insert(
            u938,
            {at = a1 / u900, run = a2}
        )
    end

    if not ReducedMotionEnabled then
        local Heavy, TextLabel, Y, l, r, r_2, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
            v22, x, y, y_2
        local u945 = {}
        v2 = nil
        v3 = nil
        v1 = a3

        for i, j in u121, v2, v3 do
            if not j.extra then
                Heavy = Enum.FontWeight.Heavy
                v7 = if u884 then
                    nil
                else
                    if not j.extra then
                        write(u925, j.s, Heavy, if j.c ~= u83 then u78 else u73, 4)
                    else
                        nil
                v8 = write(u925, j.s, Heavy, j.c, 5)
                x = if not v4 then j.x else (j.x - 0.5) * 0.25 + 0.5
                v9 = math.min(ViewportSize.X * (if not v4 then j.w else math.min(j.w * 1.35, 0.86)) / v8.w, ViewportSize.Y * 0.36 / 100)
                v11 = nil
                v12 = nil

                for k, n in v8.letters, v11, v12 do
                    v17 = math.sin(k * 12.9898 + i * 78.233) * 43758.5453
                    v15 = ((v17 - math.floor(v17)) * 2 - 1) * 14 + 86
                    n.l.TextSize = v15
                    v16 = if (k + i) % 4 ~= 0 then 0.2 else 1
                    y = n.y
                    v18 = (86 - v15) * 0.36
                    v20 = v16 * 10
                    v21 = i + 20
                    v22 = math.sin(k * 12.9898 + v21 * 78.233) * 43758.5453
                    n.y = y + (v18 + v20 * ((v22 - math.floor(v22)) * 2 - 1))
                    v17 = v16 * 15
                    v19 = i + 40
                    v20 = math.sin(k * 12.9898 + v19 * 78.233) * 43758.5453
                    n.r = v17 * ((v20 - math.floor(v20)) * 2 - 1)

                    if v7 then
                        v16 = v7.letters[k]
                        l = v16.l
                        y_2 = n.y
                        r_2 = n.r
                        l.TextSize = v15
                        v16.y = y_2
                        v16.r = r_2
                    end
                end

                v10 = {}

                if i == 1 then
                    for m = 1, 2 do
                        v15 = if j.c ~= u83 then u73 else u83
                        v14 = Instance.new("Frame")
                        v14.BackgroundColor3 = v15
                        v14.BackgroundTransparency = 1
                        v14.BorderSizePixel = 0
                        v14.ZIndex = 6
                        v14.Parent = u925
                        v14.AnchorPoint = Vector2.new(0, 0.5)
                        r = j.r
                        v14.Rotation = r + (if m ~= 1 then 4 else -3)
                        v14.Position = UDim2.new(x, -v8.w * v9 * 0.54, j.y, (m - 1.5) * 100 * v9 * 0.3)
                        v10[m] = v14
                    end
                elseif j.from == 2.08 then
                    for i5 = 1, 2 do
                        v15 = if j.c ~= u83 then u73 else u83
                        v14 = Instance.new("Frame")
                        v14.BackgroundColor3 = v15
                        v14.BackgroundTransparency = 1
                        v14.BorderSizePixel = 0
                        v14.ZIndex = 6
                        v14.Parent = u925
                        v14.AnchorPoint = Vector2.new(0, 0.5)
                        r = j.r
                        v14.Rotation = r + (if i5 ~= 1 then 4 else -3)
                        v14.Position = UDim2.new(x, -v8.w * v9 * 0.54, j.y, (i5 - 1.5) * 100 * v9 * 0.3)
                        v10[i5] = v14
                    end
                end

                table.insert(
                    u945,
                    {
                        o = j,
                        q = v8,
                        ghost = v7,
                        x = x,
                        k = v9,
                        cuts = v10,
                    }
                )
            elseif not u884 and not v4 then
                Heavy = Enum.FontWeight.Heavy
                v7 = if u884 then
                    nil
                else
                    if not j.extra then
                        write(u925, j.s, Heavy, if j.c ~= u83 then u78 else u73, 4)
                    else
                        nil
                v8 = write(u925, j.s, Heavy, j.c, 5)
                x = if not v4 then j.x else (j.x - 0.5) * 0.25 + 0.5
                v9 = math.min(ViewportSize.X * (if not v4 then j.w else math.min(j.w * 1.35, 0.86)) / v8.w, ViewportSize.Y * 0.36 / 100)
                v11 = nil
                v12 = nil

                for i6, i7 in v8.letters, v11, v12 do
                    v17 = math.sin(i6 * 12.9898 + i * 78.233) * 43758.5453
                    v15 = ((v17 - math.floor(v17)) * 2 - 1) * 14 + 86
                    i7.l.TextSize = v15
                    v16 = if (i6 + i) % 4 ~= 0 then 0.2 else 1
                    y = i7.y
                    v18 = (86 - v15) * 0.36
                    v20 = v16 * 10
                    v21 = i + 20
                    v22 = math.sin(i6 * 12.9898 + v21 * 78.233) * 43758.5453
                    i7.y = y + (v18 + v20 * ((v22 - math.floor(v22)) * 2 - 1))
                    v17 = v16 * 15
                    v19 = i + 40
                    v20 = math.sin(i6 * 12.9898 + v19 * 78.233) * 43758.5453
                    i7.r = v17 * ((v20 - math.floor(v20)) * 2 - 1)

                    if v7 then
                        v16 = v7.letters[i6]
                        l = v16.l
                        y_2 = i7.y
                        r_2 = i7.r
                        l.TextSize = v15
                        v16.y = y_2
                        v16.r = r_2
                    end
                end

                v10 = {}

                if i == 1 then
                    for i8 = 1, 2 do
                        v15 = if j.c ~= u83 then u73 else u83
                        v14 = Instance.new("Frame")
                        v14.BackgroundColor3 = v15
                        v14.BackgroundTransparency = 1
                        v14.BorderSizePixel = 0
                        v14.ZIndex = 6
                        v14.Parent = u925
                        v14.AnchorPoint = Vector2.new(0, 0.5)
                        r = j.r
                        v14.Rotation = r + (if i8 ~= 1 then 4 else -3)
                        v14.Position = UDim2.new(x, -v8.w * v9 * 0.54, j.y, (i8 - 1.5) * 100 * v9 * 0.3)
                        v10[i8] = v14
                    end
                elseif j.from == 2.08 then
                    for i9 = 1, 2 do
                        v15 = if j.c ~= u83 then u73 else u83
                        v14 = Instance.new("Frame")
                        v14.BackgroundColor3 = v15
                        v14.BackgroundTransparency = 1
                        v14.BorderSizePixel = 0
                        v14.ZIndex = 6
                        v14.Parent = u925
                        v14.AnchorPoint = Vector2.new(0, 0.5)
                        r = j.r
                        v14.Rotation = r + (if i9 ~= 1 then 4 else -3)
                        v14.Position = UDim2.new(x, -v8.w * v9 * 0.54, j.y, (i9 - 1.5) * 100 * v9 * 0.3)
                        v10[i9] = v14
                    end
                end

                table.insert(
                    u945,
                    {
                        o = j,
                        q = v8,
                        ghost = v7,
                        x = x,
                        k = v9,
                        cuts = v10,
                    }
                )
            end
        end

        local u190 = {}

        for i10 = 1, if not u884 then 10 else 7 do
            TextLabel = Instance.new("TextLabel")
            TextLabel.BackgroundTransparency = 1
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Size = UDim2.fromScale(1.6, 0.1)
            TextLabel.FontFace = UIStyle.font(Enum.FontWeight.Medium)
            TextLabel.Text = string.rep("let me out ", 16)
            Y = ViewportSize.Y
            v13 = math.sin(i10 * 12.9898 + 391.165) * 43758.5453
            TextLabel.TextSize = math.max(Y * (((v13 - math.floor(v13)) * 2 - 1) * 0.014 + 0.052) * (if not u884 then 1 else 1.3), 16)
            TextLabel.TextColor3 = u78
            TextLabel.TextWrapped = false
            v8 = math.sin(i10 * 12.9898 + 469.398) * 43758.5453
            TextLabel.Rotation = ((v8 - math.floor(v8)) * 2 - 1) * 1.6
            TextLabel.Visible = false
            TextLabel.ZIndex = 4
            TextLabel.Parent = u925
            u190[i10] = TextLabel
        end

        local u299 = write(u925, "it's awake.", Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        u299.box.Position = UDim2.fromScale(0.5, 0.46)
        u299.sc.Scale = u931
        local u315 = write(u925, "my turn.", Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        u315.box.Position = UDim2.fromScale(0.5, 0.46)
        u315.sc.Scale = u931

        for i11, i12 in u131 do
            table.insert(
                u938,
                {
                    at = i12 / u900,
                    run = function() -- Line: 472; upvalues: ScreenGui (val), Heartbeat (upval), i11 (val), Sfx (upval)
                        local v1 = Heartbeat
                        local v2 = 0.8 + 0.05 * i11
                        local Sound = Instance.new("Sound")

                        Sfx.apply(Sound, v1, v2)

                        Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                        Sound.Parent = ScreenGui

                        Sound:Play()
                    end,
                }
            )
        end

        table.insert(
            u938,
            {
                at = 0.55 / u900,
                run = function() -- Line: 476; upvalues: ScreenGui (val), Sfx (upval)
                    local v1 = Sfx.Lab.strain[1]
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, v1, 0.9)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )

        table.insert(
            u938,
            {
                at = 0.9 / u900,
                run = function() -- Line: 479; upvalues: ScreenGui (val), Sfx (upval)
                    local sting = Sfx.Death.sting
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, sting, 1.5)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(sting.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()

                    local thump = Sfx.HeavyImpact.thump
                    local Sound_2 = Instance.new("Sound")

                    Sfx.apply(Sound_2, thump, 0.9)

                    Sound_2.PlaybackSpeed = Sound_2.PlaybackSpeed * (Sfx.vary(thump.id))
                    Sound_2.Parent = ScreenGui

                    Sound_2:Play()
                end,
            }
        )

        table.insert(
            u938,
            {
                at = 1.4 / u900,
                run = function() -- Line: 483; upvalues: ScreenGui (val), Sfx (upval)
                    local v1 = Sfx.Lab.strain[2]
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, v1, 0.9)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )

        local region = Sfx.Boom.swell.region
        table.insert(
            u938,
            {
                at = (2.45 - (region[2] - region[1]) * u900) / u900,
                run = function() -- Line: 487; upvalues: ScreenGui (val), Sfx (upval)
                    local swell = Sfx.Boom.swell
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, swell, 1.1)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(swell.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )

        table.insert(
            u938,
            {
                at = 1.95 / u900,
                run = function() -- Line: 490; upvalues: ScreenGui (val), Sfx (upval)
                    local thump = Sfx.HeavyImpact.thump
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, thump, 1)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(thump.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )

        table.insert(
            u938,
            {
                at = 2.45 / u900,
                run = function() -- Line: 493; upvalues: ScreenGui (val)
                    for i, j in ScreenGui:GetChildren() do
                        if j:IsA("Sound") then
                            j:Stop()
                        end
                    end
                end,
            }
        )

        table.insert(
            u938,
            {
                at = 2.6100000000000003 / u900,
                run = function() -- Line: 500; upvalues: ScreenGui (val), Heartbeat (upval), Sfx (upval)
                    local v1 = Heartbeat
                    local Sound = Instance.new("Sound")

                    Sfx.apply(Sound, v1, 1.3)

                    Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                    Sound.Parent = ScreenGui

                    Sound:Play()
                end,
            }
        )

        u393 = HitFeel.shake(0.9, 0.9 / u900, 15, true)
        local u394 = -1
        local u395 = 0

        function u396(a1)
            -- Line: 506
            -- upvalues: ColorCorrectionEffect (val), u890 (val), u921 (val), u78 (upval), u83 (upval), u299 (val)
            -- upvalues: u68 (upval), u73 (upval), u931 (val), u315 (val), u394 (ref), u395 (ref), ViewportSize (val)
            -- upvalues: u884 (val), u925 (val), u190 (val), u945 (val)
            local fromOffset_4, fromScale, k, new, o, r, r_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, x, y

            if (if not (a1 < 0.9) then
                if not (a1 < 1.95) then if not (a1 < 2.45) then 2.45 else 1.95 else 0.9
            else
                0)
                == 0 then
                v24 = math.clamp(a1 / 0.45, 0, 1)
                v12 = v24 * v24 * (3 - v24 * 2)
                v25 = -v12
                v26 = v12 * 0.35
                v27 = v12 * -0.1
                ColorCorrectionEffect.Saturation = v25
                ColorCorrectionEffect.Contrast = v26
                ColorCorrectionEffect.Brightness = v27
                v12 = math.clamp(a1 / 0.9, 0, 1)

                u890(v12 * v12 * (3 - v12 * 2) * 0.95)
            end

            u921.BackgroundTransparency = if v1 ~= 0 then 0 else 1
            u921.BackgroundColor3 = if v1 ~= 1.95 then u83 else u78
            v12 = math.floor(a1 * 11)
            v24 = nil
            local v29 = nil
            local v30 = a1

            for i, j in u299.letters, v24, v29 do
                if v1 ~= 0 then
                    v27 = 0
                else
                    v2 = math.clamp((v30 - 0.08 - i * 0.035) / 0.1, 0, 1)
                    v27 = v2 * v2 * (3 - v2 * 2)
                end

                v28 = math.clamp((v30 - 0.45) / 0.4, 0, 1) ^ 2
                v3 = v28 * 50
                v5 = math.sin(v12 * 12.9898 + i * 78.233) * 43758.5453
                v2 = v3 * ((v5 - math.floor(v5)) * 2 - 1)
                v4 = v28 * 50
                v6 = i + 30
                v7 = math.sin(v12 * 12.9898 + v6 * 78.233) * 43758.5453
                v3 = v4 * ((v7 - math.floor(v7)) * 2 - 1)
                v5 = v28 * 50
                v7 = i + 60
                v8 = math.sin(v12 * 12.9898 + v7 * 78.233) * 43758.5453
                v4 = v5 * ((v8 - math.floor(v8)) * 2 - 1)
                v5 = 1 - v27
                j.l.Position = UDim2.fromOffset(j.x + v2, j.y + v3)
                j.l.Rotation = v4
                j.l.TextTransparency = v5
                v5 = u73
                j.l.TextColor3 = u68:Lerp(v5, v28)
            end

            u299.sc.Scale = u931 * (math.clamp((v30 - 0.45) / 0.45, 0, 1) ^ 2 * 0.5 + 1)
            v24 = nil
            v29 = nil

            for k2, n in u315.letters, v24, v29 do
                v27 = if not (v30 >= 2.5500000000000003) then 1 else 0
                n.l.Position = UDim2.fromOffset(n.x + 0, n.y + 0)
                n.l.Rotation = 0
                n.l.TextTransparency = v27
            end

            if v12 == u394 and v1 == u395 then
                return
            end

            u394 = v12
            u395 = v1
            local v31 = if v1 ~= 2.45 then math.clamp((v30 - 0.4) / 1.6, 0.15, 1) else 0
            v29 = math.min(ViewportSize.X, ViewportSize.Y) * 0.02 * v31
            v24 = v29 * (if not u884 then 1 else 0.6)
            local fromOffset = UDim2.fromOffset
            v31 = math.sin(v12 * 12.9898 + 78.233) * 43758.5453
            v26 = v24 * ((v31 - math.floor(v31)) * 2 - 1)
            v2 = math.sin(v12 * 12.9898 + 156.466) * 43758.5453
            u925.Position = fromOffset(v26, v24 * ((v2 - math.floor(v2)) * 2 - 1))
            v25 = nil
            v26 = nil

            for m, i5 in u190, v25, v26 do
                v2 = false

                if v1 == 0.9 then
                    v2 = (m - 1) * 0.45 / #u190 + 1.4 <= v30
                end

                i5.Visible = v2
                new = UDim2.new
                v6 = math.sin(m * 12.9898 + 625.864) * 43758.5453
                v3 = ((v6 - math.floor(v6)) * 2 - 1) * 0.04 + 0.5
                v5 = v24 * 2
                v7 = m + 12
                v8 = math.sin(v12 * 12.9898 + v7 * 78.233) * 43758.5453
                v4 = v5 * ((v8 - math.floor(v8)) * 2 - 1)
                v5 = (m * 3 % #u190 + 0.5) / #u190
                i5.Position = new(v3, v4, v5, 0)
            end

            v25 = nil
            v26 = nil

            for i6, i7 in u945, v25, v26 do
                o = i7.o
                v2 = v30 - o.from
                v3 = false

                if v2 >= 0 then
                    v3 = v30 < o.to
                end

                i7.q.box.Visible = v3

                if i7.ghost then
                    i7.ghost.box.Visible = v3
                end

                if v3 then
                    v4 = if not (v2 < 0.17) then 0 else 1
                    k = i7.k
                    v10 = v4 * 0.3
                    v13 = i6 + 5
                    v14 = math.sin(v12 * 12.9898 + v13 * 78.233) * 43758.5453
                    v8 = v10 * ((v14 - math.floor(v14)) * 2 - 1) + 1
                    v11 = i6 + 6
                    v13 = math.sin(v12 * 12.9898 + v11 * 78.233) * 43758.5453
                    v5 = k * (v8 + ((v13 - math.floor(v13)) * 2 - 1) * 0.015)
                    fromScale = UDim2.fromScale
                    x = i7.x
                    v10 = v4 * 0.05
                    v13 = i6 + 7
                    v14 = math.sin(v12 * 12.9898 + v13 * 78.233) * 43758.5453
                    v7 = x + v10 * ((v14 - math.floor(v14)) * 2 - 1)
                    y = o.y
                    v11 = v4 * 0.07
                    v14 = i6 + 8
                    v15 = math.sin(v12 * 12.9898 + v14 * 78.233) * 43758.5453
                    v6 = fromScale(v7, y + v11 * ((v15 - math.floor(v15)) * 2 - 1))
                    r = o.r
                    v10 = v4 * 12
                    v13 = i6 + 9
                    v14 = math.sin(v12 * 12.9898 + v13 * 78.233) * 43758.5453
                    v7 = r + v10 * ((v14 - math.floor(v14)) * 2 - 1)
                    v8 = {i7.q, i7.ghost}
                    v9 = nil
                    v10 = nil

                    for i8, i9 in v8, v9, v10 do
                        i9.sc.Scale = v5
                        i9.box.Rotation = v7
                        i9.box.Position = if i8 ~= 1 then
                            v6 + UDim2.fromOffset(v24 * 0.9 + 3, v24 * 0.5 + 2)
                        else
                            v6
                        v15 = nil
                        v16 = nil

                        for i10, i11 in i9.letters, v15, v16 do
                            v19 = i10 + i6
                            v4 = math.sin(v12 * 12.9898 + v19 * 78.233) * 43758.5453
                            v17 = ((v4 - math.floor(v4)) * 2 - 1) * 3.5000000000000004
                            v20 = i10 + i6 + 50
                            v21 = math.sin(v12 * 12.9898 + v20 * 78.233) * 43758.5453
                            v18 = ((v21 - math.floor(v21)) * 2 - 1) * 3
                            r_2 = i11.r
                            v22 = i10 + i6 + 90
                            v23 = math.sin(v12 * 12.9898 + v22 * 78.233) * 43758.5453
                            v19 = r_2 + ((v23 - math.floor(v23)) * 2 - 1) * 2.5
                            v20 = if i8 ~= 1 then 0.25 else 0
                            i11.l.Position = UDim2.fromOffset(i11.x + v17, i11.y + v18)
                            i11.l.Rotation = v19
                            i11.l.TextTransparency = v20
                        end
                    end
                end

                v5 = nil
                v6 = nil

                for i12, i13 in i7.cuts, v5, v6 do
                    v1 = 1 - (1 - math.clamp((v2 - 0.2 - i12 * 0.09) / 0.1, 0, 1)) ^ 3
                    v9 = if not v3 then 1 else if not (v1 > 0) then 1 else 0
                    i13.BackgroundTransparency = v9
                    fromOffset_4 = UDim2.fromOffset
                    v10 = i7.q.w * i7.k * 1.08 * v1
                    v14 = i7.k * 100 * (0.09 - i12 * 0.02)
                    i13.Size = fromOffset_4(v10, (math.max(3, v14)))
                end
            end
        end
    else
        local u100 = {}
        local v23 = {from = 0.35, to = 1.1}
        v2 = write(u925, "It's awake.", Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        v2.box.Position = UDim2.fromScale(0.5, 0.46)
        v2.sc.Scale = u931
        v23.q = v2
        v2 = {from = 1.2, to = 1.95}
        v3 = write(u925, "Let me out.", Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        v3.box.Position = UDim2.fromScale(0.5, 0.46)
        v3.sc.Scale = u931
        v2.q = v3
        v3 = {from = 2.05, to = 9}
        local v24 = write(u925, "My turn.", Enum.FontWeight.Medium, u68, 5, ViewportSize.X * 0.84 / u931)
        v24.box.Position = UDim2.fromScale(0.5, 0.46)
        v24.sc.Scale = u931
        v3.q = v24
        u100[1] = v23
        u100[2] = v2
        u100[3] = v3

        for i13, i14 in {0, 0.85, 1.6, 2.25} do
            table.insert(
                u938,
                {
                    at = i14 / u900,
                    run = function() -- Line: 400; upvalues: ScreenGui (val), Heartbeat (upval), Sfx (upval)
                        local v1 = Heartbeat
                        local Sound = Instance.new("Sound")

                        Sfx.apply(Sound, v1, 1.1)

                        Sound.PlaybackSpeed = Sound.PlaybackSpeed * (Sfx.vary(v1.id))
                        Sound.Parent = ScreenGui

                        Sound:Play()
                    end,
                }
            )
        end

        function u396(a1) -- Line: 404; upvalues: ColorCorrectionEffect (val), u921 (val), u100 (val)
            local v1, v2, v3, v4
            local v5 = math.clamp(a1 / 0.8, 0, 1)
            ColorCorrectionEffect.Saturation = -(v5 * v5 * (3 - v5 * 2))
            local v6 = math.clamp(a1 / 1, 0, 1)
            u921.BackgroundTransparency = 1 - v6 * v6 * (3 - v6 * 2) * 0.97
            local v7 = nil
            local v8 = nil
            local v9 = a1

            for i, j in u100, v7, v8 do
                v4 = math.clamp((v9 - j.from) / 0.25, 0, 1)
                v3 = v4 * v4 * (3 - v4 * 2)
                v1 = math.clamp((v9 - j.to + 0.2) / 0.2, 0, 1)
                v6 = v3 * (1 - v1 * v1 * (3 - v1 * 2))

                for k, n in j.q.letters do
                    v2 = 1 - v6
                    n.l.Position = UDim2.fromOffset(n.x + 0, n.y + 0)
                    n.l.Rotation = 0
                    n.l.TextTransparency = v2
                end
            end
        end

        v1 = a3
    end

    local u415 = if not v1 then 1.5 else 0
    run(
        a1,
        u938,
        function(a1_2) -- Line: 573; upvalues: a1 (val), taken (upval), a2 (val), u415 (val), u396 (ref), u900 (val)
            local v1 = true

            if a1:GetAttribute("Transforming") == nil then
                v1 = a1:GetAttribute("Form") ~= nil
            end

            if not v1 and not taken(a1) and not (a2 + u415 <= a1_2) then
                u396(a1_2 * u900)
                return false
            end

            return true
        end,
        function() -- Line: 579; upvalues: HitFeel (upval), u393 (ref), ColorCorrectionEffect (val), ScreenGui (val)
            HitFeel.unshake(u393)
            ColorCorrectionEffect:Destroy()
            ScreenGui:Destroy()
        end
    )
end

local u146 = setmetatable(
    {},
    {__mode = "k"}
)

function __G.MutantCard(a1)
    -- Line: 591
    -- upvalues: LocalPlayer (val), u146 (val), taken (val), Ascendant (val), quiet (val)
    -- types: a1: userdata
    local function due() -- Line: 592; upvalues: LocalPlayer (upval), a1 (val)
        local v1 = false

        if LocalPlayer.Character == a1 then
            v1 = false

            if a1:GetAttribute("Super") ~= nil then
                v1 = false

                if a1:GetAttribute("MutantSeen") == nil then
                    v1 = false

                    if a1:GetAttribute("MutantKnown") == nil then
                        v1 = false

                        if a1:GetAttribute("MutantPending") == nil then
                            v1 = false

                            if a1:GetAttribute("MutantAwoke") == nil then
                                v1 = a1:GetAttribute("CreatorMutation") == nil
                            end
                        end
                    end
                end
            end
        end

        return v1
    end

    if not u146[a1] and due() then
        u146[a1] = true
        task.spawn(function()
            -- Line: 601
            -- upvalues: due (val), taken (upval), a1 (val), LocalPlayer (upval), Ascendant (upval), quiet (upval)
            local v1

            for i = 1, 60 do
                if not due() then
                    return
                end

                if not taken(a1) then
                    v1 = true

                    if a1:GetAttribute("Transforming") == nil then
                        v1 = a1:GetAttribute("Form") ~= nil
                    end

                    if not v1 and LocalPlayer:GetAttribute("Rejoin") ~= "returning" then
                        Ascendant:FireServer(a1, "seen")
                        quiet(a1, "There is something inside you...", false)

                        return
                    end
                end

                task.wait(0.5)
            end
        end)

        return true
    end

    return false
end

Ascendant.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 616
    -- upvalues: LocalPlayer (val), quiet (val), psycho (val), u114 (ref)
    if typeof(a1) == "Instance" and a1 == LocalPlayer.Character then
        if a2 == "hint" then
            quiet(a1, "There is something inside you...", false)
            return
        end

        if a2 == "soon" then
            quiet(a1, "It's waking up soon...", true)
            return
        end

        if a2 == "psycho" then
            psycho(a1, if type(a3) ~= "number" then 3 else a3, false)
            return
        end

        if a2 == "cut" and u114 then
            u114()
        end
    end
end)

function __G.MutantCardAgain(a1)
    -- Line: 630
    -- upvalues: LocalPlayer (val), psycho (val), quiet (val)
    -- types: a1: string?
    local Character = LocalPlayer.Character

    if not Character then
        return false
    end

    if a1 ~= "psycho" then
        local v1 = a1 == "soon"
        quiet(Character, if a1 ~= "soon" then "There is something inside you..." else "It's waking up soon...", v1)
    else
        psycho(Character, 3, true)
    end

    return true
end