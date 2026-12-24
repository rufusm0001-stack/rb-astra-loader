-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.Movement
-- Decompile time: 28.49 ms

local v1
game:GetService("ContextActionService")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Dash = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Dash"))
local SpinTraits = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("SpinTraits"))
local Speedster = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Speedster"))
local MobileButtons = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("MobileButtons"))
local Keybinds = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Keybinds"))
local Traits = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Traits"))
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Controls = require(((LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("PlayerModule"))):GetControls()

local function kickCurve(a1) -- Line: 56; types: a1: number
    if not (a1 < 0) and not (a1 > 0.55) then
        if a1 < 0.05 then
            return a1 / 0.05
        end

        if a1 < 0.15000000000000002 then
            return 1
        end

        local v1 = (a1 - 0.05 - 0.1) / 0.4

        return 1 - v1 * v1 * (3 - v1 * 2)
    end

    return 0
end

local function kickFov(a1) -- Line: 68; types: a1: number
    if not (a1 < 0) and not (a1 > 0.6) then
        local v1 = 1 - (1 - math.min(a1 / 0.08, 1)) ^ 3
        local v2 = math.clamp((a1 - 0.1) / 0.5, 0, 1)

        return v1 * (1 - v2 * v2 * (3 - v2 * 2))
    end

    return 0
end

local u106 = 70

local function readFov() -- Line: 88; upvalues: Players (val), u106 (ref), Keybinds (val)
    local Attribute = Players.LocalPlayer:GetAttribute("AdminFov")
    u106 = if type(Attribute) ~= "number" then
        Keybinds.Options.get("fov")
    else
        math.clamp(Attribute, 20, 120)
end

local Attribute = Players.LocalPlayer:GetAttribute("AdminFov")
u106 = if type(Attribute) ~= "number" then
    Keybinds.Options.get("fov")
else
    math.clamp(Attribute, 20, 120)

;(Players.LocalPlayer:GetAttributeChangedSignal("AdminFov")):Connect(readFov)
Keybinds.Options.onChanged(readFov)

local u146 = Dash.tier(nil)
local u162 = require(((game:GetService("ReplicatedStorage")):WaitForChild("Shared")):WaitForChild("UIStyle"))
local WHITE = u162.WHITE
local DANGER = u162.DANGER
local u168 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)

local function new(a1, a2, a3) -- Line: 102; types: a1: string, a2: table, a3: table?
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

local function round() -- Line: 117; upvalues: new (val)
    return (new(
        "UICorner",
        {CornerRadius = UDim.new(1, 0)}
    ))
end

local u179 = new(
    "ScreenGui",
    {
        Name = "MovementHud",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2,
        Parent = LocalPlayer:WaitForChild("PlayerGui"),
    }
)
local u207 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -78),
        Size = UDim2.fromOffset(170, 9),
        BackgroundColor3 = u162.INK,
        Parent = u179,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )),
    }
)
local u216 = new(
    "UIStroke",
    {Thickness = 1.5, Transparency = 1, Color = Color3.new(0, 0, 0), Parent = u207}
)
local u233 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = WHITE,
        Parent = u207,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )),
    }
)
local u253 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "",
        TextSize = 15,
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -94),
        Size = UDim2.fromOffset(420, 22),
        FontFace = u168,
        TextColor3 = u162.WARM,
        Parent = u179,
    }
)
local u254 = 0

local function showToast(a1)
    -- Line: 160
    -- upvalues: u254 (ref), u253 (val), MobileButtons (val), u179 (val), TweenService (val)
    -- types: a1: string
    u254 = u254 + 1
    local u3 = u254
    u253.Text = a1
    local v1 = MobileButtons.isTouch()
    local X = if not workspace.CurrentCamera then
        900
    else
        workspace.CurrentCamera.ViewportSize.X
    u253.TextWrapped = v1
    u253.AutomaticSize = if not v1 then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
    u253.Size = UDim2.fromOffset(if not v1 then 420 else math.min(420, (math.floor(X * 0.3))), 22)
    local CarryPill = _G.CarryPill
    local Parent = CarryPill
        and CarryPill.Parent
            and CarryPill.Visible
                and CarryPill.AbsolutePosition.Y - u179.AbsolutePosition.Y
                    - u179.AbsoluteSize.Y
                    - 4
    u253.Position = UDim2.new(0.5, 0, 1, if not Parent then -94 else math.min(-94, (math.floor(Parent))))
    local v2 = u253
    u253.TextTransparency = 0
    v2.TextStrokeTransparency = 0.6

    task.delay(
        2.2,
        function() -- Line: 176; upvalues: u3 (val), u254 (upval), TweenService (upval), u253 (upval)
            if u3 == u254 then
                TweenService:Create(
                    u253,
                    TweenInfo.new(0.4),
                    {TextTransparency = 1, TextStrokeTransparency = 1}
                ):Play()
            end
        end
    )
end

_G.ShowToast = showToast
local CONFIG = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Hunger")).CONFIG

local function hungry() -- Line: 187; upvalues: LocalPlayer (val), CONFIG (val)
    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("Hunger")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = Attribute < CONFIG.LOW
    end

    return v1
end

local function carrying() -- Line: 192; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = Character:GetAttribute("Carrying") ~= nil
    end

    return v1
end

local Downed = require((ReplicatedStorage:WaitForChild("Shared")):WaitForChild("Downed"))
local WARN = u162.WARN
local GREY = u162.GREY
local u313 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.fromOffset(160, 144),
        Parent = u179,
    },
    {
        (new(
            "UIListLayout",
            {
                Padding = UDim.new(0, 8),
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        )),
    }
)

local function entry(a1, a2, a3)
    -- Line: 217
    -- upvalues: new (val), u313 (val), u162 (val), u168 (val), GREY (val)
    -- types: a1: number, a2: string, a3: string
    local v1 = new(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = a1,
            Size = UDim2.fromOffset(160, 40),
            Parent = u313,
        }
    )
    local v2 = new(
        "UIScale",
        {}
    )
    local v3 = new(
        "TextButton",
        {
            Text = "",
            AutoButtonColor = true,
            Size = UDim2.fromOffset(40, 40),
            BackgroundColor3 = u162.INK,
            BackgroundTransparency = u162.TILE_T,
            Parent = v1,
        },
        {
            new(
                "UICorner",
                {CornerRadius = UDim.new(0, u162.RADIUS)}
            ),
            new(
                "UIStroke",
                {
                    Transparency = 0.75,
                    Thickness = 1,
                    Color = Color3.new(1, 1, 1),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                }
            ),
            v2,
        }
    )

    new(
        "TextLabel",
        {
            Name = "KeyBadge",
            TextSize = 10,
            ZIndex = 3,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, 5, 1, 5),
            Size = UDim2.fromOffset(if not (#a3 > 1) then 16 else 26, 16),
            BackgroundColor3 = Color3.new(1, 1, 1),
            FontFace = u168,
            Text = a3,
            TextColor3 = u162.INK,
            Parent = v3,
        },
        {
            (new(
                "UICorner",
                {CornerRadius = UDim.new(0, u162.RADIUS_SMALL)}
            )),
        }
    )

    new(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextSize = 13,
            TextStrokeTransparency = 0.6,
            Position = UDim2.fromOffset(50, 3),
            Size = UDim2.fromOffset(110, 16),
            FontFace = u168,
            Text = a2,
            TextColor3 = Color3.new(1, 1, 1),
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1,
        }
    )

    return {
        tile = v3,
        scale = v2,
        status = new(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = "",
                TextSize = 11,
                TextStrokeTransparency = 0.7,
                Position = UDim2.fromOffset(50, 18),
                Size = UDim2.fromOffset(110, 13),
                FontFace = u168,
                TextColor3 = GREY,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1,
            }
        ),
    }
end

local u319 = entry(1, "SHIFT LOCK", "ALT")
local v2 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(18, 18),
        Parent = u319.tile,
    },
    {
        new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        ),
        (new(
            "UIStroke",
            {Thickness = 2, Color = Color3.new(1, 1, 1)}
        )),
    }
)

new(
    "Frame",
    {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(4, 4),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = v2,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )),
    }
)

local u389 = entry(2, "DASH", "Q")
local u394 = entry(0, "TEAM PVP", "K")
local u412 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(24, 24),
        Parent = u394.tile,
    }
)

for i, j in {45, -45} do
    v1 = new(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(3, 24),
            Rotation = j,
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = u412,
        }
    )
    new(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 1, -6),
            Size = UDim2.fromOffset(9, 2),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = v1,
        }
    )
end

local function paintPvp() -- Line: 321; upvalues: LocalPlayer (val), u394 (val), u162 (val), GREY (val), u412 (val)
    local v1
    local v2 = if not (LocalPlayer:GetAttribute("TeamPvP") == true) then "OFF" else "ON"
    u394.status.Text = v2
    u394.status.TextColor3 = if not v1 then GREY else u162.WARM

    for i, j in u412:GetDescendants() do
        j.BackgroundTransparency = if not v1 then 0.6 else 0
    end
end

u394.tile.Activated:Connect(function() -- Line: 329
    local TeamPvPToggle = _G.TeamPvPToggle

    if TeamPvPToggle then
        TeamPvPToggle()
    end
end)

local u460 = new(
    "TextLabel",
    {
        BackgroundTransparency = 1,
        Text = "»",
        TextSize = 30,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromOffset(1, -2),
        FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy),
        TextColor3 = Color3.new(1, 1, 1),
        Parent = u389.tile,
    }
)
local v3 = new(
    "Frame",
    {
        BackgroundTransparency = 0.3,
        Position = UDim2.fromOffset(50, 33),
        Size = UDim2.fromOffset(80, 3),
        BackgroundColor3 = u162.INK,
        Parent = u389.tile.Parent,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )),
    }
)
local u506 = new(
    "Frame",
    {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = v3,
    },
    {
        (new(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )),
    }
)

local function pulse(a1) -- Line: 361; upvalues: TweenService (val); types: a1: table
    a1.scale.Scale = 0.85
    TweenService:Create(
        a1.scale,
        TweenInfo.new(0.25, Enum.EasingStyle.Back),
        {Scale = 1}
    ):Play()
end

paintPvp()

;(LocalPlayer:GetAttributeChangedSignal("TeamPvP")):Connect(function()
    -- Line: 366
    -- upvalues: paintPvp (val), pulse (val), u394 (val)
    paintPvp()
    pulse(u394)
end)

local u535 = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(40, 40),
        Parent = u179,
    }
)
local u539 = new(
    "UIScale",
    {Parent = u535}
)

local function crossPart(a1) -- Line: 381; upvalues: new (val), u535 (val); types: a1: userdata
    return (new(
        "Frame",
        {
            BackgroundTransparency = 0.05,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(a1.X, a1.Y),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = u535,
        },
        {
            (new(
                "UIStroke",
                {Thickness = 1, Transparency = 0.55, Color = Color3.new(0, 0, 0)}
            )),
        }
    ))
end

local v4 = crossPart(Vector2.new(4, 4))

new(
    "UICorner",
    {CornerRadius = UDim.new(1, 0), Parent = v4}
)

local u555 = {}
local v5 = {crossPart(Vector2.new(2, 6)), (Vector2.new(0, -1))}
local v6 = {crossPart(Vector2.new(2, 6)), (Vector2.new(0, 1))}
local v7 = {crossPart(Vector2.new(6, 2)), (Vector2.new(-1, 0))}
local v8 = {crossPart(Vector2.new(6, 2)), (Vector2.new(1, 0))}
u555[1] = v5
u555[2] = v6
u555[3] = v7
u555[4] = v8
local u600 = 100
local u601 = false
local u602 = false
local u603 = false
local u604 = false
local u605 = false
local u606 = false
local u607 = false
local u608 = (1 / 0)
local u609 = false
local u610 = nil
local u611 = 0
local u612 = 0
local u613 = -1
local u614 = (-1 / 0)
local u615 = 16
local u616 = false
local u617 = (-1 / 0)
local u618 = (-1 / 0)

local function combatState() -- Line: 419; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character

    if not Character then
        return false, false
    end

    local ServerTimeNow = workspace:GetServerTimeNow()

    return ServerTimeNow < (Character:GetAttribute("CombatUntil") or 0),
        ServerTimeNow
            < math.max(Character:GetAttribute("StunUntil") or 0, (Character:GetAttribute("PinUntil")) or 0)
end

local function isMutant() -- Line: 429; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("Form")
    local v1 = true

    if Attribute ~= "Brute" then
        v1 = true

        if Attribute ~= "Speedster" then
            v1 = Attribute == "Flyer"
        end
    end

    return v1
end

local function fightStopsSprint() -- Line: 435; upvalues: combatState (val), LocalPlayer (val)
    local v1 = combatState()

    if v1 then
        local Character = LocalPlayer.Character
        local Attribute = Character and Character:GetAttribute("Form")
        local v2 = true

        if Attribute ~= "Brute" then
            v2 = true

            if Attribute ~= "Speedster" then
                v2 = Attribute == "Flyer"
            end
        end

        v1 = not v2
    end

    return v1
end

local u622 = {down = false, n = 0}

local function holdDash(a1, a2, a3)
    -- Line: 443
    -- upvalues: u622 (val), SpinTraits (val), LocalPlayer (val), combatState (val), Dash (val)
    -- types: a1: userdata, a2: number
    local n = u622.n
    task.delay(
        SpinTraits.N.Shadowborn.hold,
        function()
            -- Line: 445
            -- upvalues: a1 (val), u622 (upval), n (val), LocalPlayer (upval), a2 (val), combatState (upval), a3 (val)
            -- upvalues: Dash (upval), SpinTraits (upval)
            local Humanoid = a1:FindFirstChildOfClass("Humanoid")

            if u622.down
                and u622.n == n
                and (LocalPlayer:GetAttribute("DashAt")) == a2
                and LocalPlayer.Character == a1
                and Humanoid
                and not (Humanoid.Health <= 0)
                and a1:GetAttribute("SpinTraits") == "Shadowborn"
                and not a1:GetAttribute("Ragdoll")
                and a1:GetAttribute("InShip") == nil
                and a1:GetAttribute("STFly") == nil
                and (Humanoid:GetState()) ~= Enum.HumanoidStateType.Swimming
                and not select(2, combatState()) then
                local v1 = os.clock()

                if v1 - a2 < a3.antic + a3.burst - 0.05 then
                    LocalPlayer:SetAttribute("DashK", (Dash.stretch(a3, v1 - a2, SpinTraits.N.Shadowborn.far[a3.id] or 40)))
                    LocalPlayer:SetAttribute("DashHeldAt", v1)
                end
            end
        end
    )
end

local function tryDash()
    -- Line: 460
    -- upvalues: LocalPlayer (val), u614 (ref), u146 (ref), u618 (ref), Dash (val), pulse (val), u389 (val)
    -- upvalues: combatState (val), u601 (ref), u600 (ref), showToast (val), u608 (ref), Speedster (val), u622 (val)
    -- upvalues: SpinTraits (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if Humanoid
        and HumanoidRootPart
        and not (Humanoid.Health <= 0)
        and not Character:GetAttribute("Ragdoll")
        and not LocalPlayer:GetAttribute("InMenu") then
        local v1, v2

        if Character:GetAttribute("WingFly") == true and Character:GetAttribute("InShip") == nil then
            local WingDash = _G.WingDash
            v1 = os.clock()

            if WingDash then
                v2 = v1 - u614

                if u146.cooldown <= v2 then
                    if not WingDash() then
                        return
                    end

                    local FLYER = Dash.FLYER
                    u614 = v1
                    u146 = FLYER
                    u618 = (-1 / 0)

                    pulse(u389)

                    return
                end
            end

            if WingDash and u146.cooldown - (v1 - u614) <= 0.15 then
                u618 = v1
            end

            return
        end

        if Character:GetAttribute("InShip") == nil
            and Character:GetAttribute("SitAt") == nil
            and Character:GetAttribute("WingFly") ~= true
            and Character:GetAttribute("STFly") == nil then
            if Character:GetAttribute("CarryBody") == nil and Character:GetAttribute("Finishing") == nil then
                local u86 = os.clock()

                if u86 - u614 < u146.cooldown then
                    if u146.cooldown - (u86 - u614) <= 0.15 then
                        u618 = u86
                    end

                    return
                end

                u618 = (-1 / 0)
                _, v1 = combatState()

                if not v1 and not (u86 < (LocalPlayer:GetAttribute("DashLockUntil") or 0)) then
                    v2 = Character:GetAttribute("Booming") or 0

                    if not (workspace:GetServerTimeNow() < v2) then
                        local u119 = Dash.tierOf(LocalPlayer)

                        if not u601 and not (u600 < u119.cost) then
                            u614 = u86
                            u146 = u119
                            local Character_2 = LocalPlayer.Character
                            local v3 = Character_2 and Character_2:GetAttribute("Form")
                            v2 = true

                            if v3 ~= "Brute" then
                                v2 = true

                                if v3 ~= "Speedster" then
                                    v2 = v3 == "Flyer"
                                end
                            end

                            if not v2 then
                                u600 = u600 - u119.cost
                            end

                            u608 = 0
                            pulse(u389)

                            if u119.flash then
                                Speedster.flashAsk = u86
                                return
                            end

                            LocalPlayer:SetAttribute("DashK", nil)
                            LocalPlayer:SetAttribute("DashAt", u86)

                            if Character:GetAttribute("SpinTraits") == "Shadowborn" then
                                local n = u622.n
                                task.delay(
                                    SpinTraits.N.Shadowborn.hold,
                                    function()
                                        -- Line: 445
                                        -- upvalues: Character (val), u622 (upval), n (val), LocalPlayer (upval)
                                        -- upvalues: u86 (val), combatState (upval), u119 (val), Dash (upval)
                                        -- upvalues: SpinTraits (upval)
                                        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

                                        if u622.down
                                            and u622.n == n
                                            and (LocalPlayer:GetAttribute("DashAt")) == u86
                                            and LocalPlayer.Character == Character
                                            and Humanoid
                                            and not (Humanoid.Health <= 0)
                                            and Character:GetAttribute("SpinTraits") == "Shadowborn"
                                            and not Character:GetAttribute("Ragdoll")
                                            and Character:GetAttribute("InShip") == nil
                                            and Character:GetAttribute("STFly") == nil
                                            and (Humanoid:GetState()) ~= Enum.HumanoidStateType.Swimming
                                            and not select(2, combatState()) then
                                            local v1 = os.clock()

                                            if v1 - u86 < u119.antic + u119.burst - 0.05 then
                                                LocalPlayer:SetAttribute("DashK", (Dash.stretch(u119, v1 - u86, SpinTraits.N.Shadowborn.far[u119.id] or 40)))
                                                LocalPlayer:SetAttribute("DashHeldAt", v1)
                                            end
                                        end
                                    end
                                )
                            end

                            return
                        end

                        showToast("Out of stamina - wait for the bar to fill up")
                    end
                end
            end
        end
    end
end

local function pressDash() -- Line: 520; upvalues: u622 (val), tryDash (val)
    u622.down = true
    u622.n = u622.n + 1

    tryDash()
end

function Speedster.flashNo() -- Line: 526; upvalues: u146 (ref), u614 (ref)
    if u146.flash then
        u614 = (-1 / 0)
    end
end

local function toggleSprint()
    -- Line: 532
    -- upvalues: LocalPlayer (val), Speedster (val), CONFIG (val), u607 (ref), u601 (ref), showToast (val)
    -- upvalues: combatState (val)
    local v1

    if LocalPlayer.Character and LocalPlayer.Character:GetAttribute("STFly") ~= nil then
        return
    end

    local press = Speedster.press

    if press then
        local Character = LocalPlayer.Character
        local Attribute = Character and Character:GetAttribute("Form")
        v1 = true

        if Attribute ~= "Brute" then
            v1 = true

            if Attribute ~= "Speedster" then
                v1 = Attribute == "Flyer"
            end
        end

        if v1 then
            local Character_2 = LocalPlayer.Character
            v1 = false

            if Character_2 ~= nil then
                v1 = Character_2:GetAttribute("Carrying") ~= nil
            end

            if not v1 then
                local Character_3 = LocalPlayer.Character
                local Attribute_2 = Character_3 and Character_3:GetAttribute("Hunger")
                v1 = false

                if type(Attribute_2) == "number" then
                    v1 = Attribute_2 < CONFIG.LOW
                end

                if not v1 and press(u607) then
                    u601 = false
                    u607 = true

                    return
                end
            end
        end
    end

    if u601 then
        showToast("Out of stamina - wait for the bar to fill up")
        return
    end

    if not u607 then
        v1 = combatState()

        if v1 then
            local Character_4 = LocalPlayer.Character
            local Attribute_3 = Character_4 and Character_4:GetAttribute("Form")
            local v2 = true

            if Attribute_3 ~= "Brute" then
                v2 = true

                if Attribute_3 ~= "Speedster" then
                    v2 = Attribute_3 == "Flyer"
                end
            end

            v1 = not v2
        end

        if v1 then
            showToast("In combat - you can't sprint for a moment")
            return
        end
    end

    if not u607 then
        local Character_5 = LocalPlayer.Character
        v1 = false

        if Character_5 ~= nil then
            v1 = Character_5:GetAttribute("Carrying") ~= nil
        end

        if v1 then
            showToast("Your hands are full - drop what you carry to run")
            return
        end
    end

    if not u607 then
        local Character_6 = LocalPlayer.Character
        local Attribute_4 = Character_6 and Character_6:GetAttribute("Hunger")
        v1 = false

        if type(Attribute_4) == "number" then
            v1 = Attribute_4 < CONFIG.LOW
        end

        if v1 then
            showToast("Too hungry to run - eat something")
            return
        end
    end

    u607 = not u607
end

Keybinds.bind(
    "NationsSprint",
    "sprint",
    function(a1, a2) -- Line: 562; upvalues: toggleSprint (val)
        if a2 == Enum.UserInputState.Begin then
            toggleSprint()
        end

        return Enum.ContextActionResult.Sink
    end,
    nil,
    Enum.KeyCode.ButtonL3
)

local function padBusy(a1, a2)
    -- Line: 571
    -- upvalues: LocalPlayer (val), u162 (val)
    -- types: a1: userdata, a2: boolean?
    local v1

    if a1.UserInputType == Enum.UserInputType.Keyboard then
        return false
    end

    local Character = LocalPlayer.Character

    if Character == nil then
        v1 = u162.GamepadUI.promptOn(a1.KeyCode)
    else
        v1 = true

        if Character:GetAttribute("InShip") == nil then
            v1 = true

            if Character:GetAttribute("Exo") == nil then
                v1 = true

                if Character:GetAttribute("InMech") == nil then
                    v1 = true

                    if Character:GetAttribute("RigFly") ~= true then
                        if Character:GetAttribute("WingFly") ~= true then
                            v1 = true

                            if Character:GetAttribute("STFly") == nil then
                                v1 = u162.GamepadUI.promptOn(a1.KeyCode)
                            end
                        else
                            v1 = not a2

                            if not v1 then
                                v1 = true

                                if Character:GetAttribute("STFly") == nil then
                                    v1 = u162.GamepadUI.promptOn(a1.KeyCode)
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

Keybinds.bind(
    "NationsDash",
    "dash",
    function(a1, a2, a3) -- Line: 579; upvalues: u622 (val), padBusy (val), tryDash (val)
        if a2 ~= Enum.UserInputState.Begin then
            u622.down = false
        end

        if padBusy(a3, true) then
            return Enum.ContextActionResult.Pass
        end

        if a2 == Enum.UserInputState.Begin then
            u622.down = true
            u622.n = u622.n + 1

            tryDash()
        end

        return Enum.ContextActionResult.Sink
    end,
    nil,
    Enum.KeyCode.ButtonB
)

local function toggleLock() -- Line: 592; upvalues: u609 (ref), pulse (val), u319 (val)
    u609 = not u609
    pulse(u319)
end

Keybinds.bind(
    "NationsShiftLock",
    "shiftLock",
    function(a1, a2, a3) -- Line: 596; upvalues: padBusy (val), u609 (ref), pulse (val), u319 (val)
        if padBusy(a3) then
            return Enum.ContextActionResult.Pass
        end

        if a2 == Enum.UserInputState.Begin then
            u609 = not u609
            pulse(u319)
        end

        return Enum.ContextActionResult.Sink
    end,
    nil,
    Enum.KeyCode.ButtonR3
)

local function paintBadges() -- Line: 607; upvalues: u162 (val), u319 (val), Keybinds (val), u389 (val), u394 (val)
    local KeyBadge, v1
    local v2 = u162.GamepadUI.isPad()
    local v3 = {}
    local v4 = {}
    local shiftLock = Keybinds.label("shiftLock")
    v4[1] = u319
    v4[2] = shiftLock
    v4[3] = Keybinds.pad("shiftLock")
    local v5 = {}
    local dash = Keybinds.label("dash")
    v5[1] = u389
    v5[2] = dash
    v5[3] = Keybinds.pad("dash")
    local v6 = {}
    local teamPvp = Keybinds.label("teamPvp")
    v6[1] = u394
    v6[2] = teamPvp
    v6[3] = Enum.KeyCode.ButtonSelect
    v3[1] = v4
    v3[2] = v5
    v3[3] = v6
    local v7 = nil
    local v8 = nil

    for i, j in v3, v7, v8 do
        KeyBadge = j[1].tile:FindFirstChild("KeyBadge")

        if KeyBadge then
            v1 = if not v2 then j[2] else u162.GamepadUI.cap(j[3])

            if v2 and j[1] == u394 then
                v1 = "Hold " .. v1
            end

            KeyBadge.Text = v1
            KeyBadge.Size = UDim2.fromOffset(if not (#v1 > 3) then if not (#v1 > 1) then 16 else 26 else #v1 * 6 + 6, 16)
        end
    end
end

paintBadges()
u162.GamepadUI.onChange(paintBadges)
Keybinds.onChanged(paintBadges)

local v9 = {"onFoot", "combat", "brute", "building"}
MobileButtons.register(
    "run",
    {
        label = "RUN",
        kind = "toggle",
        slot = 5,
        priority = 1,
        contexts = v9,
        onPress = function() -- Line: 629; upvalues: toggleSprint (val), MobileButtons (val), u607 (ref)
            toggleSprint()

            MobileButtons.setState(
                "run",
                {active = u607}
            )
        end,
    }
)

MobileButtons.register(
    "lock",
    {
        label = "LOCK",
        kind = "tap",
        small = 1,
        priority = 2,
        contexts = {"onFoot", "combat", "brute"},
        onPress = toggleLock,
    }
)

MobileButtons.register(
    "dash",
    {
        label = "DASH",
        kind = "tap",
        slot = 4,
        priority = 7,
        pressWhenDim = true,
        contexts = v9,
        onPress = function() -- Line: 635; upvalues: u622 (val), tryDash (val)
            u622.down = true
            u622.n = u622.n + 1

            tryDash()
        end,
        onRelease = function() -- Line: 637; upvalues: u622 (val)
            u622.down = false
        end,
    }
)

u389.tile.Activated:Connect(tryDash)
u319.tile.Activated:Connect(toggleLock)

LocalPlayer.CharacterAdded:Connect(function()
    -- Line: 644
    -- upvalues: u600 (ref), u601 (ref), u607 (ref), u608 (ref), u614 (ref), u616 (ref), u617 (ref), u618 (ref)
    u600 = 100
    u601 = false
    u607 = false
    u608 = (1 / 0)
    u614 = (-1 / 0)
    u616 = false
    u617 = (-1 / 0)
    u618 = (-1 / 0)
end)

local function releaseLock() -- Line: 650; upvalues: UserInputService (val), u535 (val), LocalPlayer (val), u610 (ref)
    UserInputService.MouseBehavior = if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        Enum.MouseBehavior.Default
    else
        Enum.MouseBehavior.LockCurrentPosition
    UserInputService.MouseDeltaSensitivity = 1
    UserInputService.MouseIconEnabled = true
    u535.Visible = false

    LocalPlayer:SetAttribute("ShiftLock", nil)

    u610 = nil
end

local u713 = 0

RunService:BindToRenderStep(
    "NationsMovement",
    Enum.RenderPriority.Camera.Value + 1,
    function(a1)
        -- Line: 663
        -- upvalues: LocalPlayer (val), u607 (ref), combatState (val), showToast (val), CONFIG (val), Keybinds (val)
        -- upvalues: MobileButtons (val), Controls (val), u600 (ref), u601 (ref), u608 (ref), Traits (val)
        -- upvalues: Speedster (val), u616 (ref), u617 (ref), u618 (ref), u614 (ref), u146 (ref), tryDash (val)
        -- upvalues: Downed (val), u615 (ref), u612 (ref), u313 (val), u389 (val), WARN (val), u460 (val), u506 (val)
        -- upvalues: u162 (val), pulse (val), u602 (ref), u606 (ref), u603 (ref), u604 (ref), u609 (ref), u605 (ref)
        -- upvalues: u319 (val), GREY (val), u713 (ref), u106 (ref), Dash (val), u611 (ref), u207 (val), u216 (val)
        -- upvalues: u233 (val), DANGER (val), WHITE (val), u610 (ref), UserInputService (val), u535 (val), u539 (val)
        -- upvalues: TweenService (val), u613 (ref), u555 (val)
        -- types: a1: number
        local Attribute_2, Character_3, Character_4, v1, v2, v3, v4, v5, v6, v7
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v8 = false

        if Humanoid ~= nil then
            v8 = false

            if HumanoidRootPart ~= nil then
                v8 = 0 < Humanoid.Health
            end
        end

        local v9 = false

        if v8 then
            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
            v9 = 4
                < (AssemblyLinearVelocity - HumanoidRootPart.CFrame.UpVector * AssemblyLinearVelocity:Dot(HumanoidRootPart.CFrame.UpVector)).Magnitude
        end

        if u607 then
            v6 = combatState()

            if v6 then
                local Character_2 = LocalPlayer.Character
                local Attribute = Character_2 and Character_2:GetAttribute("Form")
                v7 = true

                if Attribute ~= "Brute" then
                    v7 = true

                    if Attribute ~= "Speedster" then
                        v7 = Attribute == "Flyer"
                    end
                end

                v6 = not v7
            end

            if v6 then
                u607 = false
                showToast("In combat - you can't sprint for a moment")
            elseif u607 then
                Character_3 = LocalPlayer.Character
                v6 = false

                if Character_3 ~= nil then
                    v6 = Character_3:GetAttribute("Carrying") ~= nil
                end

                if v6 then
                    u607 = false
                    showToast("Your hands are full - drop what you carry to run")
                elseif u607 then
                    Character_4 = LocalPlayer.Character
                    Attribute_2 = Character_4 and Character_4:GetAttribute("Hunger")
                    v6 = false

                    if type(Attribute_2) == "number" then
                        v6 = Attribute_2 < CONFIG.LOW
                    end

                    if v6 then
                        u607 = false
                        showToast("Too hungry to run - eat something")
                    end
                end
            elseif u607 then
                Character_4 = LocalPlayer.Character
                Attribute_2 = Character_4 and Character_4:GetAttribute("Hunger")
                v6 = false

                if type(Attribute_2) == "number" then
                    v6 = Attribute_2 < CONFIG.LOW
                end

                if v6 then
                    u607 = false
                    showToast("Too hungry to run - eat something")
                end
            end
        elseif u607 then
            Character_3 = LocalPlayer.Character
            v6 = false

            if Character_3 ~= nil then
                v6 = Character_3:GetAttribute("Carrying") ~= nil
            end

            if v6 then
                u607 = false
                showToast("Your hands are full - drop what you carry to run")
            elseif u607 then
                Character_4 = LocalPlayer.Character
                Attribute_2 = Character_4 and Character_4:GetAttribute("Hunger")
                v6 = false

                if type(Attribute_2) == "number" then
                    v6 = Attribute_2 < CONFIG.LOW
                end

                if v6 then
                    u607 = false
                    showToast("Too hungry to run - eat something")
                end
            end
        elseif u607 then
            Character_4 = LocalPlayer.Character
            Attribute_2 = Character_4 and Character_4:GetAttribute("Hunger")
            v6 = false

            if type(Attribute_2) == "number" then
                v6 = Attribute_2 < CONFIG.LOW
            end

            if v6 then
                u607 = false
                showToast("Too hungry to run - eat something")
            end
        end

        if u607
            and Keybinds.Options.get("holdSprint")
            and not MobileButtons.isTouch()
            and not Keybinds.isDown("sprint") then
            u607 = false
        end

        v6 = v8 and 0.1 < Controls:GetMoveVector().Magnitude
        v7 = false

        if Character ~= nil then
            v7 = true

            if Character:GetAttribute("InShip") == nil then
                v7 = true

                if Character:GetAttribute("STFly") == nil then
                    v7 = true

                    if Character:GetAttribute("WingFly") ~= true then
                        v7 = Character:GetAttribute("RigFly") == true
                    end
                end
            end
        end

        local v10 = false

        if Character ~= nil then
            v10 = Character:GetAttribute("Form") == "Speedster"
        end

        if v10 then
            u600 = 100
            u601 = false
        end

        local v11 = u607
            and (if v9 then not u601 and not v7 else v6 and not u601 and not v7)

        if not v11 then
            if not v11 or not v9 then
                u608 = u608 + a1

                if u601 or u608 >= 0.6 then
                    u600 = math.min(100, u600 + a1 * 22)
                end

                if u601 and u600 >= 100 then
                    u601 = false
                end
            else
                u600 = math.max(0, u600 - 15 / (Traits.mult(Character, "stamina")) * a1)
                u608 = 0

                if u600 <= 0 then
                    v11 = false
                    u601 = true
                    u607 = false

                    showToast("Out of stamina - wait for the bar to fill up")
                end
            end
        elseif v9 then
            local Character_5 = LocalPlayer.Character
            v6 = Character_5 and Character_5:GetAttribute("Form")
            v1 = true

            if v6 ~= "Brute" then
                v1 = true

                if v6 ~= "Speedster" then
                    v1 = v6 == "Flyer"
                end
            end

            if v1 then
                u600 = 100
                u608 = 0
            elseif not v11 or not v9 then
                u608 = u608 + a1

                if u601 or u608 >= 0.6 then
                    u600 = math.min(100, u600 + a1 * 22)
                end

                if u601 and u600 >= 100 then
                    u601 = false
                end
            else
                u600 = math.max(0, u600 - 15 / (Traits.mult(Character, "stamina")) * a1)
                u608 = 0

                if u600 <= 0 then
                    v11 = false
                    u601 = true
                    u607 = false

                    showToast("Out of stamina - wait for the bar to fill up")
                end
            end
        elseif not v11 or not v9 then
            u608 = u608 + a1

            if u601 or u608 >= 0.6 then
                u600 = math.min(100, u600 + a1 * 22)
            end

            if u601 and u600 >= 100 then
                u601 = false
            end
        else
            u600 = math.max(0, u600 - 15 / (Traits.mult(Character, "stamina")) * a1)
            u608 = 0

            if u600 <= 0 then
                v11 = false
                u601 = true
                u607 = false

                showToast("Out of stamina - wait for the bar to fill up")
            end
        end

        Speedster.sprintOn = u607

        if v11 and not u616 and v8 then
            v9 = os.clock()
            local AssemblyLinearVelocity_2 = HumanoidRootPart.AssemblyLinearVelocity
            local Magnitude = (AssemblyLinearVelocity_2 - HumanoidRootPart.CFrame.UpVector * (AssemblyLinearVelocity_2:Dot(HumanoidRootPart.CFrame.UpVector))).Magnitude

            if 1 <= v9 - u617
                and u600 >= 4
                and (Humanoid:GetState()) == Enum.HumanoidStateType.Running
                and Magnitude < 18.4 * Traits.mult(Character, "speed")
                and Character:GetAttribute("CarryBody") == nil
                and not LocalPlayer:GetAttribute("Blocking") then
                u617 = v9
                u600 = u600 - 3

                LocalPlayer:SetAttribute("SprintKick", v9)
            end
        end

        u616 = v11
        v1 = os.clock() - u618

        if v1 < 0.2 then
            v1 = os.clock() - u614

            if u146.cooldown <= v1 then
                u618 = (-1 / 0)
                tryDash()
            end
        end

        if v8 then
            v1 = LocalPlayer:GetAttribute("AttackUntil") or 0
            local v12 = os.clock() < v1
            v12 = (if not LocalPlayer:GetAttribute("Blocking") then
                if not v11 then if not v12 then 16 else 12 else 24
            else
                8)
                == 16

            if v1 ~= 24 then
                v2 = 0
            else
                v3 = os.clock() - u617

                if v3 < 0 or v3 > 0.55 then
                    v2 = 0
                elseif v3 < 0.05 then
                    v2 = v3 / 0.05
                elseif not (v3 < 0.15000000000000002) then
                    v4 = (v3 - 0.05 - 0.1) / 0.4
                    v2 = 1 - v4 * v4 * (3 - v4 * 2)
                else
                    v2 = 1
                end
            end

            v1 = v1 * (v2 * 0.21999999999999997 + 1)
            v1 = v1 * Traits.mult(Character, "speed")

            if v11 then
                v1 = v1 * Traits.mult(Character, "sprint")
            end

            if Character:GetAttribute("CarryBody") ~= nil and not Downed.isBrute(Character) then
                v1 = v1 * Downed.CARRY_SPEED
            end

            v3 = math.abs(v1 - u615)

            if not (v3 > 0.05) then
                u615 = v1
            else
                v3 = if not (v2 > 0) then
                    if not v12 then 8 else if not (v1 < u615) then 8 else 5
                else
                    22
                u615 = u615 + (v1 - u615) * (1 - math.exp(-v3 * a1))
            end

            if (LocalPlayer:GetAttribute("MoveSpeed")) ~= u615 then
                LocalPlayer:SetAttribute("MoveSpeed", u615)
            end
        end

        v1 = u612
        u612 = v1 + ((if not v11 then 0 else 1) - u612) * (1 - math.exp(a1 * -8))
        v1 = os.clock() - u614
        v2 = v8
            and not LocalPlayer:GetAttribute("Loading")
                and not LocalPlayer:GetAttribute("InMenu")
                    and not LocalPlayer:GetAttribute("Transition") and not MobileButtons.isTouch()

        if u313.Visible ~= v2 then
            u313.Visible = v2
        end

        v2 = u146.cooldown - v1

        if v2 > 0 then
            u389.status.Text = string.format("%.1fs", v2)
            u389.status.TextColor3 = WARN
            u460.TextTransparency = 0.6
            u506.Size = UDim2.fromScale(1 - v2 / u146.cooldown, 1)
            u506.BackgroundColor3 = WARN
        elseif u389.status.Text ~= "READY" then
            u389.status.Text = "READY"
            u389.status.TextColor3 = u162.WARM
            u460.TextTransparency = 0
            u506.Size = UDim2.fromScale(1, 1)
            u506.BackgroundColor3 = Color3.new(1, 1, 1)

            if v1 < u146.cooldown + 0.5 then
                pulse(u389)
            end
        end

        if MobileButtons.isTouch() then
            v3 = true

            if not (v2 > 0) then
                v3 = u601
            end

            if v3 ~= u602 or v10 ~= u606 then
                u602 = v3
                u606 = v10

                MobileButtons.setState(
                    "dash",
                    {dim = v3, label = if not v10 then "DASH" else "FLASH"}
                )
            end

            if u607 ~= u603 or u601 ~= u604 then
                local v13 = u601
                u603 = u607
                u604 = v13

                MobileButtons.setState(
                    "run",
                    {active = u607, dim = u601}
                )
            end

            if u609 ~= u605 then
                u605 = u609
                MobileButtons.setState(
                    "lock",
                    {active = u609}
                )
            end
        end

        v2 = if not u609 then "OFF" else "ON"

        if u319.status.Text ~= v2 then
            u319.status.Text = v2
            u319.status.TextColor3 = if not u609 then GREY else u162.WARM
            u319.tile.BackgroundColor3 = u162.INK
        end

        local CurrentCamera = workspace.CurrentCamera
        v3 = u713
        u713 = v3
            + ((if not LocalPlayer:GetAttribute("Aiming") then 0 else 1) - u713)
                * (1 - math.exp(a1 * -10))
        local v14 = u106 + u612 * 6 + u146.fov * Dash.fov(v1, u146) - u713 * 8
        local v15 = os.clock() - u617

        if v15 < 0 then
            v5 = 0
        elseif not (v15 > 0.6) then
            local v16 = 1 - (1 - math.min(v15 / 0.08, 1)) ^ 3
            local v17 = math.clamp((v15 - 0.1) / 0.5, 0, 1)
            v5 = v16 * (1 - v17 * v17 * (3 - v17 * 2))
        else
            v5 = 0
        end

        v3 = v14 + v5 * 3 + Speedster.fov + Speedster.changeFov + (_G.SkyFov or 0)

        if 0.01 < (math.abs(CurrentCamera.FieldOfView - v3)) then
            CurrentCamera.FieldOfView = v3
        end

        v3 = u600 / 100
        v2 = if not v8 then
            0
        else
            if v10 then 0 else if v3 < 0.999 then 1 else if not v11 then 0 else 1
        v4 = u611
        local v18 = v2 - u611
        u611 = v4 + v18 * (1 - math.exp(-(if not (u611 < v2) then 4 else 12) * a1))

        if u611 > 0.01 or u207.BackgroundTransparency < 1 then
            u207.BackgroundTransparency = 1 - (if not (u611 < 0.01) then u611 else 0) * 0.6
            u216.Transparency = 1 - v2 * 0.5
            u233.BackgroundTransparency = 1 - v2
            u233.Size = UDim2.fromScale(v3, 1)
            u233.BackgroundColor3 = if not u601 then
                WHITE:Lerp(DANGER, (math.clamp((0.3 - v3) / 0.3, 0, 1)) * 0.7)
            else
                DANGER
        end

        if u609 then
            v3 = v8

            if v3 then
                v3 = not Character:GetAttribute("Ragdoll")

                if v3 then
                    v3 = false

                    if Character:GetAttribute("InShip") == nil then
                        v3 = not LocalPlayer:GetAttribute("CursorFree")
                            and not LocalPlayer:GetAttribute("InMenu")
                    end
                end
            end
        else
            v3 = false

            if LocalPlayer:GetAttribute("Aiming") == true then
                v3 = v8

                if v3 then
                    v3 = not Character:GetAttribute("Ragdoll")

                    if v3 then
                        v3 = false

                        if Character:GetAttribute("InShip") == nil then
                            v3 = not LocalPlayer:GetAttribute("CursorFree")
                                and not LocalPlayer:GetAttribute("InMenu")
                        end
                    end
                end
            end
        end

        if not v3 then
            if u610 then
                UserInputService.MouseBehavior = if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                    Enum.MouseBehavior.Default
                else
                    Enum.MouseBehavior.LockCurrentPosition
                UserInputService.MouseDeltaSensitivity = 1
                UserInputService.MouseIconEnabled = true
                u535.Visible = false

                LocalPlayer:SetAttribute("ShiftLock", nil)

                u610 = nil
            end

            return
        end

        if u610 ~= Humanoid then
            UserInputService.MouseBehavior = if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                Enum.MouseBehavior.Default
            else
                Enum.MouseBehavior.LockCurrentPosition
            UserInputService.MouseDeltaSensitivity = 1
            UserInputService.MouseIconEnabled = true
            u535.Visible = false

            LocalPlayer:SetAttribute("ShiftLock", nil)

            u610 = nil
            u610 = Humanoid

            LocalPlayer:SetAttribute("ShiftLock", true)

            UserInputService.MouseIconEnabled = false
            u535.Visible = true
            u539.Scale = 1.5

            TweenService:Create(
                u539,
                TweenInfo.new(0.18, Enum.EasingStyle.Back),
                {Scale = 1}
            ):Play()
        end

        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseDeltaSensitivity = 0.55
        v1 = math.floor(u612 * 4 + 5 + 0.5)

        if v1 == u613 then
            return
        end

        u613 = v1

        for i, j in u555 do
            j[1].Position = UDim2.new(0.5, j[2].X * (v1 + 3), 0.5, j[2].Y * (v1 + 3))
        end
    end
)

if RunService:IsStudio() then
    local BindableFunction = Instance.new("BindableFunction")
    BindableFunction.Name = "Test"

    function BindableFunction.OnInvoke(a1)
        -- Line: 885
        -- upvalues: toggleSprint (val), tryDash (val), u622 (val), u609 (ref), u600 (ref), u601 (ref), u607 (ref)
        -- types: a1: string
        if a1 == "sprint" then
            toggleSprint()
        elseif a1 == "dash" then
            tryDash()
        elseif a1 == "dashHold" then
            u622.down = true
            u622.n = u622.n + 1

            tryDash()
        elseif a1 == "dashUp" then
            u622.down = false
        elseif a1 == "lock" then
            u609 = not u609
        end

        return u600, u601, u607, u609
    end

    BindableFunction.Parent = u179
end