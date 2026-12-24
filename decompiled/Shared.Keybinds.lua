-- Script path: game:GetService("ReplicatedStorage").Shared.Keybinds
-- Decompile time: 33.12 ms

local v1
local ContextActionService = game:GetService("ContextActionService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local u35 = {}
local KeyCode = Enum.KeyCode
local u39 = RunService:IsClient()
local GameOptions = require(script.Parent:WaitForChild("GameOptions"))
u35.Options = GameOptions
local ASHWING = require(script.Parent:WaitForChild("MutantSkill")).ASHWING
local GamepadUI = if not u39 then nil else require((script.Parent:WaitForChild("GamepadUI")))
u35.GROUPS = {"Movement", "Combat", "Tools", "Mutant", "Brute", "Vehicles", "Menus", "Admin"}
local u76 = {}
local u77 = {}
local u78 = {}
local u79 = {}
u79.sprint = {key = KeyCode.ButtonL3}
u79.dash = {key = KeyCode.ButtonB}
u79.shiftLock = {key = KeyCode.ButtonR3}
u79.descend = {key = KeyCode.ButtonL1}
u79.rigFly = {key = KeyCode.DPadRight}
u79.attack = {key = KeyCode.ButtonR2}
u79.heavy = {key = KeyCode.ButtonY}
u79.block = {key = KeyCode.ButtonL2}
u79.aim = {key = KeyCode.ButtonL2}
u79.gunView = {key = KeyCode.DPadLeft}
u79.interact = {key = KeyCode.ButtonX}
u79.dropHeld = {name = "Drop (hold: the whole stack)", key = KeyCode.DPadDown}
u79.slotPrev = {key = KeyCode.ButtonL1}
u79.slotNext = {key = KeyCode.ButtonR1}
u79.craftMenu = {key = KeyCode.DPadLeft}
u79.rage = {key = KeyCode.DPadUp}
u79.traitMove = {name = "Trait move (with mutant rage: LT held)", key = KeyCode.DPadUp}
u79.sonicboom = {key = KeyCode.ButtonR1}
u79.quake = {key = KeyCode.ButtonL1}
u79.reave = {key = KeyCode.ButtonR1}
u79.cage = {key = KeyCode.ButtonL1}
u79.gust = {key = KeyCode.ButtonR1}
u79.cocoon = {key = KeyCode.ButtonL1}
u79.wingcarry = {key = KeyCode.DPadLeft}
u79.shipbreaker = {key = KeyCode.DPadRight}
u79.shop = {key = KeyCode.DPadRight}
local u133 = {}
local u134 = {}
local BindableEvent = Instance.new("BindableEvent")
local u138 = {}

function u35.register(a1, a2)
    -- Line: 112
    -- upvalues: u76 (val), u77 (val), u79 (val), u134 (ref), KeyCode (val), u78 (val), u138 (val), u39 (val)
    -- upvalues: BindableEvent (val)
    -- types: a1: string, a2: table
    if u76[a1] then
        return
    end

    local v1 = {
        id = a1,
        name = a2.name,
        group = a2.group,
        default = a2.default,
        scope = a2.scope or "foot",
        prompt = a2.prompt,
        admin = a2.admin,
        order = #u77 + 1,
        padOnly = a2.padOnly,
    }
    local v2 = u79[a1]

    if v2 then
        local key = v2.key
        local name = v2.name
        v1.pad = key
        v1.padName = name
    end

    u76[a1] = v1
    table.insert(u77, v1)

    local u28 = u134[a1]

    if u28 then
        local success, err = pcall(function() -- Line: 126; upvalues: KeyCode (upval), u28 (val)
            return KeyCode[u28]
        end)

        if success and err and err ~= v1.default then
            u78[a1] = err
        end
    end

    if v1.prompt then
        local prompt = v1.prompt
        local default = u78[a1] or v1.default
        u138[prompt] = default
    end

    if u39 then
        BindableEvent:Fire(a1)
    end
end

local function add(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 141
    -- upvalues: u35 (val)
    -- types: a1: string, a2: string, a3: string, a5: string?, a7: boolean?
    u35.register(
        a1,
        {
            name = a2,
            group = a3,
            default = a4,
            scope = a5,
            prompt = a6,
            admin = a7,
        }
    )
end

u35.register(
    "sprint",
    {name = "Sprint (and Rig boost)", group = "Movement", default = KeyCode.LeftShift}
)

u35.register(
    "dash",
    {name = "Dash", group = "Movement", default = KeyCode.Q}
)

u35.register(
    "shiftLock",
    {name = "Camera lock", group = "Movement", default = KeyCode.LeftAlt}
)

u35.register(
    "descend",
    {name = "Swim down / Rig down", group = "Movement", default = KeyCode.LeftControl}
)

u35.register(
    "rigFly",
    {name = "Fly: Starfall Rig, wings", group = "Movement", default = KeyCode.V}
)

u35.register(
    "attack",
    {name = "Attack / use / fire", group = "Combat", default = KeyCode.MouseLeftButton}
)

u35.register(
    "heavy",
    {name = "Heavy attack / call ship", group = "Combat", default = KeyCode.R}
)

u35.register(
    "block",
    {name = "Block / hide ship", group = "Combat", default = KeyCode.F}
)

u35.register(
    "aim",
    {name = "Aim spear / bow (hold)", group = "Combat", default = KeyCode.MouseRightButton}
)

u35.register(
    "gunView",
    {name = "Shoulder guns view", group = "Combat", default = KeyCode.Z}
)

u35.register(
    "interact",
    {name = "Interact", group = "Tools", default = KeyCode.E, prompt = KeyCode.E}
)

u35.register(
    "interact2",
    {
        name = "Second action (store, deposit)",
        group = "Tools",
        default = KeyCode.R,
        prompt = KeyCode.R,
    }
)

u35.register(
    "take",
    {name = "Take / unload", group = "Tools", default = KeyCode.T, prompt = KeyCode.T}
)

u35.register(
    "carry",
    {
        name = "Carry / throw / move / drop key",
        group = "Tools",
        default = KeyCode.G,
        prompt = KeyCode.G,
    }
)

u35.register(
    "remove",
    {
        name = "Take apart / cancel",
        group = "Tools",
        default = KeyCode.X,
        prompt = KeyCode.X,
    }
)

u35.register(
    "pull",
    {name = "Pull wagon", group = "Tools", default = KeyCode.C, prompt = KeyCode.C}
)

u35.register(
    "finish",
    {
        name = "Finish a downed body",
        group = "Tools",
        default = KeyCode.B,
        prompt = KeyCode.B,
    }
)

u35.register(
    "dropCarried",
    {name = "Drop carried log / stone", group = "Tools", default = KeyCode.B}
)

u35.register(
    "dropHeld",
    {name = "Drop held item (hold: stack)", group = "Tools", default = KeyCode.Backspace}
)

u35.register(
    "placeRotate",
    {name = "Turn while placing", group = "Tools", default = KeyCode.R}
)

for i, j in {
    KeyCode.One,
    KeyCode.Two,
    KeyCode.Three,
    KeyCode.Four,
    KeyCode.Five,
    KeyCode.Six,
    KeyCode.Seven,
    KeyCode.Eight,
    KeyCode.Nine,
} do
    u35.register(
        "slot" .. i,
        {group = "Tools", name = "Hotbar slot " .. i, default = j}
    )
end

u35.register(
    "slotPrev",
    {name = "Hotbar: previous item", group = "Tools", padOnly = true, default = KeyCode.Unknown}
)

u35.register(
    "slotNext",
    {name = "Hotbar: next item", group = "Tools", padOnly = true, default = KeyCode.Unknown}
)

u35.register(
    "traitMove",
    {name = "Trait move (Vanish, flight, Parasite)", group = "Movement", default = KeyCode.H}
)

u35.register(
    "character",
    {name = "Character: traits and spins", group = "Menus", default = KeyCode.Y}
)

u35.register(
    "rage",
    {name = "Mutant rage", group = "Mutant", default = KeyCode.Zero}
)

u35.register(
    "reave",
    {name = "Chain Reave", group = "Mutant", default = KeyCode.One}
)

u35.register(
    "cage",
    {name = "Storm Cage", group = "Mutant", default = KeyCode.Two}
)

u35.register(
    "gust",
    {name = "Gust", group = "Mutant", default = KeyCode.One}
)

u35.register(
    "cocoon",
    {name = "Cocoon", group = "Mutant", default = KeyCode.Two}
)

u35.register(
    "wingcarry",
    {name = "Carry / let go", group = "Mutant", default = KeyCode.Three}
)

u35.register(
    "sonicboom",
    {name = "Sonic Boom (Brute)", group = "Brute", default = KeyCode.One}
)

u35.register(
    "quake",
    {name = "Rampage (Brute)", group = "Brute", default = KeyCode.Two}
)

u35.register(
    "shipbreaker",
    {name = "Smash a marked ship (Brute)", group = "Brute", default = KeyCode.F}
)

u35.register(
    "vehFire",
    {
        name = "Fire / strike / punch",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.MouseLeftButton,
    }
)

u35.register(
    "vehBoost",
    {
        name = "Boost / sprint / run",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.LeftShift,
    }
)

u35.register(
    "vehUp",
    {name = "Jump / fly up", group = "Vehicles", scope = "vehicle", default = KeyCode.Space}
)

u35.register(
    "vehDown",
    {
        name = "Ship: fly down",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.LeftControl,
    }
)

u35.register(
    "vehCamera",
    {name = "Camera view", group = "Vehicles", scope = "vehicle", default = KeyCode.C}
)

u35.register(
    "vehLeave",
    {name = "Get out", group = "Vehicles", scope = "vehicle", default = KeyCode.E}
)

u35.register(
    "vehHelp",
    {
        name = "Hide / show the controls list",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.N,
    }
)

u35.register(
    "shipHyper",
    {name = "Ship: hyperjump", group = "Vehicles", scope = "vehicle", default = KeyCode.H}
)

u35.register(
    "shipGear",
    {name = "Ship: landing gear", group = "Vehicles", scope = "vehicle", default = KeyCode.G}
)

u35.register(
    "shipLand",
    {name = "Ship: land / park", group = "Vehicles", scope = "vehicle", default = KeyCode.L}
)

u35.register(
    "shipRamp",
    {name = "Ship: ramp", group = "Vehicles", scope = "vehicle", default = KeyCode.R}
)

u35.register(
    "shipHole",
    {name = "Ship: black hole", group = "Vehicles", scope = "vehicle", default = KeyCode.B}
)

u35.register(
    "shipEject",
    {name = "Ship: eject", group = "Vehicles", scope = "vehicle", default = KeyCode.J}
)

u35.register(
    "shipCrew",
    {
        name = "Ship: passengers (pilot)",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.M,
    }
)

u35.register(
    "mechLatch",
    {
        name = "Mech: latch onto a ship",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.F,
    }
)

u35.register(
    "exoBoost",
    {name = "Walker: boost", group = "Vehicles", scope = "vehicle", default = KeyCode.Q}
)

u35.register(
    "exoGrab",
    {name = "Walker: grab", group = "Vehicles", scope = "vehicle", default = KeyCode.R}
)

u35.register(
    "exoPick",
    {name = "Walker: pick up", group = "Vehicles", scope = "vehicle", default = KeyCode.T}
)

u35.register(
    "exoAim",
    {
        name = "Walker: aim a throw (hold)",
        group = "Vehicles",
        scope = "vehicle",
        default = KeyCode.MouseRightButton,
    }
)

u35.register(
    "exoSeize",
    {name = "Walker: slam / seize", group = "Vehicles", scope = "vehicle", default = KeyCode.F}
)

u35.register(
    "profile",
    {name = "Player menu", group = "Menus", scope = "all", default = KeyCode.P}
)

u35.register(
    "teamPvp",
    {name = "Team PvP on / off", group = "Menus", scope = "all", default = KeyCode.K}
)

u35.register(
    "adminPanel",
    {
        name = "Admin panel",
        group = "Admin",
        scope = "all",
        admin = true,
        default = KeyCode.F2,
    }
)

u35.register(
    "adminHud",
    {
        name = "Hide HUD",
        group = "Admin",
        scope = "all",
        admin = true,
        default = KeyCode.F6,
    }
)

u35.register(
    "adminCam",
    {
        name = "Free camera",
        group = "Admin",
        scope = "all",
        admin = true,
        default = KeyCode.F4,
    }
)

u35.register(
    "adminFly",
    {
        name = "Test flight",
        group = "Admin",
        scope = "foot",
        admin = true,
        default = KeyCode.L,
    }
)

local u466 = {
    [KeyCode.Escape] = "Roblox menu",
    [KeyCode.Slash] = "chat",
    [KeyCode.Tab] = "player list",
    [KeyCode.F9] = "dev console",
    [KeyCode.F11] = "full screen",
    [KeyCode.F12] = "Roblox",
    [KeyCode.Menu] = "Roblox menu",
    [KeyCode.LeftSuper] = "system",
    [KeyCode.RightSuper] = "system",
    [KeyCode.Print] = "system",
    [KeyCode.Unknown] = "not a key",
}
local u489 = {}
u489.foot = {
    [KeyCode.W] = "Move",
    [KeyCode.A] = "Move",
    [KeyCode.S] = "Move",
    [KeyCode.D] = "Move",
    [KeyCode.Up] = "Move",
    [KeyCode.Down] = "Move",
    [KeyCode.Left] = "Camera",
    [KeyCode.Right] = "Camera",
    [KeyCode.Space] = "Jump",
    [KeyCode.I] = "Zoom",
    [KeyCode.O] = "Zoom",
}
u489.vehicle = {
    [KeyCode.W] = "Move",
    [KeyCode.A] = "Move",
    [KeyCode.S] = "Move",
    [KeyCode.D] = "Move",
}
local u522 = {}
u522[KeyCode.MouseLeftButton] = Enum.UserInputType.MouseButton1
u522[KeyCode.MouseRightButton] = Enum.UserInputType.MouseButton2
u522[KeyCode.MouseMiddleButton] = Enum.UserInputType.MouseButton3
local u529 = {}
local v2 = nil

for k, n in u522, nil, v2 do
    u529[n] = k
end

u35.MOUSE = u522
local u542 = {}
u542[Enum.UserInputType["Gamepad" .. 1]] = true
u542[Enum.UserInputType["Gamepad" .. 2]] = true
u542[Enum.UserInputType["Gamepad" .. 3]] = true
u542[Enum.UserInputType["Gamepad" .. 4]] = true
u542[Enum.UserInputType["Gamepad" .. 5]] = true
u542[Enum.UserInputType["Gamepad" .. 6]] = true
u542[Enum.UserInputType["Gamepad" .. 7]] = true
u542[Enum.UserInputType["Gamepad" .. 8]] = true
local GamepadEnabled = false

if u39 then
    function v2() -- Line: 247; upvalues: GamepadEnabled (ref), UserInputService (val)
        GamepadEnabled = UserInputService.GamepadEnabled
    end

    GamepadEnabled = UserInputService.GamepadEnabled

    UserInputService.GamepadConnected:Connect(v2)
    UserInputService.GamepadDisconnected:Connect(v2)
    ;(UserInputService:GetPropertyChangedSignal("GamepadEnabled")):Connect(v2)
end

function v2(a1) -- Line: 255; upvalues: u39 (val), Players (val); types: a1: string
    local Character = u39 and Players.LocalPlayer.Character

    if Character then
        return (Character:GetAttribute(a1))
    end

    return nil
end

function u35.get(a1) -- Line: 261; upvalues: u76 (val), u78 (val), KeyCode (val); types: a1: string
    local v1 = u76[a1]
    local Unknown = u78[a1]

    if not Unknown then
        if v1 then
            return v1.default
        end

        Unknown = KeyCode.Unknown
    end

    return Unknown
end

function u35.input(a1) -- Line: 266; upvalues: u35 (val), u522 (val); types: a1: string
    local v1 = u35.get(a1)
    return u522[v1] or v1
end

function u35.keyOf(a1) -- Line: 272; upvalues: u529 (val); types: a1: userdata
    return u529[a1.UserInputType] or a1.KeyCode
end

function u35.match(a1, a2)
    -- Line: 276
    -- upvalues: u542 (val), u35 (val), KeyCode (val), u522 (val)
    -- types: a1: userdata, a2: string
    if u542[a1.UserInputType] then
        return u35.matchPad(a1, a2)
    end

    local v1 = u35.get(a2)

    if v1 == KeyCode.Unknown then
        return false
    end

    local v2 = u522[v1]

    if v2 then
        return a1.UserInputType == v2
    end

    local v3 = false

    if a1.KeyCode == v1 then
        v3 = a1.UserInputType == Enum.UserInputType.Keyboard
    end

    return v3
end

function u35.isDown(a1)
    -- Line: 291
    -- upvalues: u35 (val), u522 (val), UserInputService (val), KeyCode (val), GamepadEnabled (ref), GamepadUI (val)
    -- upvalues: u39 (val), Players (val)
    -- types: a1: string
    local Character, Character_2, v1
    local v2 = u35.get(a1)
    local v3 = u522[v2]

    if v3 then
        if UserInputService:IsMouseButtonPressed(v3) then
            return true
        end

        if not GamepadEnabled then
            return false
        end

        v3 = u35.pad(a1)

        if v3
            and UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, v3)
            and not GamepadUI.anyOpen() then
            v1 = false

            if a1 == "descend" then
                v1 = false
                Character = u39 and Players.LocalPlayer.Character

                if (if not Character then nil else Character:GetAttribute("Form")) ~= nil then
                    Character_2 = u39 and Players.LocalPlayer.Character
                    v1 = (if not Character_2 then nil else Character_2:GetAttribute("WingFly")) ~= true
                end
            end

            return not v1
        end

        return false
    end

    if v2 ~= KeyCode.Unknown and UserInputService:IsKeyDown(v2) then
        return true
    end

    if not GamepadEnabled then
        return false
    end

    v3 = u35.pad(a1)

    if v3
        and UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, v3)
        and not GamepadUI.anyOpen() then
        v1 = false

        if a1 == "descend" then
            v1 = false
            Character = u39 and Players.LocalPlayer.Character

            if (if not Character then nil else Character:GetAttribute("Form")) ~= nil then
                Character_2 = u39 and Players.LocalPlayer.Character
                v1 = (if not Character_2 then nil else Character_2:GetAttribute("WingFly")) ~= true
            end
        end

        return not v1
    end

    return false
end

function u35.pad(a1) -- Line: 313; upvalues: u79 (val), u133 (val); types: a1: string
    local v1 = u79[a1]

    if not v1 then
        return nil
    end

    local v2 = u133[a1]

    if not v2 then
        return v1.key
    end

    return v2
end

function u35.fromPad(a1) -- Line: 318; upvalues: u542 (val); types: a1: userdata
    return u542[a1.UserInputType] == true
end

function u35.matchPad(a1, a2)
    -- Line: 323
    -- upvalues: u35 (val), u542 (val), GamepadUI (val), u133 (val)
    -- types: a1: userdata, a2: string
    local v1 = u35.pad(a2)
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if a1.KeyCode == v1 then
            v2 = false

            if u542[a1.UserInputType] == true then
                v2 = not GamepadUI.anyOpen()

                if v2 then
                    local v3 = false

                    if u133[a2] ~= nil then
                        v3 = GamepadUI.promptOn(v1)
                    end

                    v2 = not v3
                end
            end
        end
    end

    return v2
end

function u35.padLabel(a1) -- Line: 329; upvalues: u35 (val), GamepadUI (val); types: a1: string
    local v1 = u35.pad(a1)

    if v1 and GamepadUI then
        return (GamepadUI.cap(v1))
    end

    return "-"
end

function u35.hint(a1) -- Line: 335; upvalues: u35 (val), GamepadUI (val); types: a1: string
    local v1 = u35.pad(a1)

    if v1 and GamepadUI and GamepadUI.isPad() then
        return (GamepadUI.name(v1))
    end

    return (u35.label(a1))
end

function u35.isPadDefault(a1) -- Line: 340; upvalues: u133 (val); types: a1: string
    return u133[a1] == nil
end

local u648 = {
    [KeyCode.MouseLeftButton] = "LMB",
    [KeyCode.MouseRightButton] = "RMB",
    [KeyCode.MouseMiddleButton] = "MMB",
    [KeyCode.LeftShift] = "SHIFT",
    [KeyCode.RightShift] = "R-SHIFT",
    [KeyCode.LeftControl] = "CTRL",
    [KeyCode.RightControl] = "R-CTRL",
    [KeyCode.LeftAlt] = "ALT",
    [KeyCode.RightAlt] = "R-ALT",
    [KeyCode.Backspace] = "BKSP",
    [KeyCode.Space] = "SPACE",
    [KeyCode.Return] = "ENTER",
    [KeyCode.CapsLock] = "CAPS",
    [KeyCode.Delete] = "DEL",
    [KeyCode.Insert] = "INS",
    [KeyCode.PageUp] = "PGUP",
    [KeyCode.PageDown] = "PGDN",
    [KeyCode.Up] = "↑",
    [KeyCode.Down] = "↓",
    [KeyCode.Left] = "←",
    [KeyCode.Right] = "→",
    [KeyCode.Unknown] = "-",
}

function u35.keyLabel(a1) -- Line: 351; upvalues: u648 (val), u39 (val), UserInputService (val)
    local v1 = u648[a1]

    if v1 then
        return v1
    end

    if u39 and a1.Value < 256 then
        local success, err = pcall(UserInputService.GetStringForKeyCode, UserInputService, a1)

        if success and type(err) == "string" and err ~= "" and err ~= " " then
            return string.upper(err)
        end
    end

    return string.upper(a1.Name)
end

function u35.label(a1) -- Line: 365; upvalues: u35 (val); types: a1: string
    return u35.keyLabel(u35.get(a1))
end

function u35.action(a1) -- Line: 369; upvalues: u76 (val); types: a1: string
    return u76[a1]
end

function u35.relabel(a1, a2) -- Line: 374; upvalues: u35 (val); types: a1: table, a2: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = a2[j[1]]

        if not v1 or u35.isDefault(v1) then
            table.insert(v2, j)
        else
            table.insert(
                v2,
                {u35.label(v1), j[2], j[3]}
            )
        end
    end

    return v2
end

function u35.list() -- Line: 387; upvalues: u77 (val), ASHWING (val)
    local v1 = table.clone(u77)

    if not ASHWING then
        for i = #v1, 1, -1 do
            if v1[i].id == "gust"
                or v1[i].id == "cocoon"
                or v1[i].id == "wingcarry" then
                table.remove(v1, i)
            end
        end
    end

    return v1
end

function u35.onChanged(a1) -- Line: 399; upvalues: BindableEvent (val); types: a1: function
    return BindableEvent.Event:Connect(a1)
end

function u35.bindable(a1) -- Line: 405; upvalues: u466 (val), u522 (val)
    if u466[a1] then
        return false
    end

    if u522[a1] then
        return true
    end

    local Name = a1.Name
    local v1 = false

    if 0 < a1.Value then
        v1 = false

        if a1.Value < 1000 then
            v1 = false

            if string.sub(Name, 1, 6) ~= "Button" then
                v1 = false

                if string.sub(Name, 1, 4) ~= "DPad" then
                    v1 = false

                    if string.sub(Name, 1, 10) ~= "Thumbstick" then
                        v1 = string.sub(Name, 1, 5) ~= "Mouse"
                    end
                end
            end
        end
    end

    return v1
end

function u35.reserved(a1) -- Line: 416; upvalues: u466 (val), u35 (val)
    if u466[a1] then
        return u466[a1]
    end

    if not u35.bindable(a1) then
        return "not a keyboard key"
    end

    return nil
end

local function v3(a1, a2) -- Line: 426; types: a1: string, a2: string
    local v1 = true

    if a1 ~= a2 then
        v1 = true

        if a1 ~= "all" then
            v1 = a2 == "all"
        end
    end

    return v1
end

function u35.fixed(a1, a2) -- Line: 431; upvalues: u76 (val), u489 (val); types: a1: string
    local scope, v1
    local v2 = u76[a1]

    if not v2 then
        return nil
    end

    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in u489, v3, v4 do
        if j[v5] then
            scope = v2.scope
            v1 = true

            if scope ~= i then
                v1 = true

                if scope ~= "all" then
                    v1 = i == "all"
                end
            end

            if v1 and v2.default ~= v5 then
                return j[v5]
            end
        end
    end

    return nil
end

local u713 = {
    sonicboom = "Brute",
    quake = "Brute",
    shipbreaker = "Brute",
    reave = "Speedster",
    cage = "Speedster",
    gust = "Flyer",
    cocoon = "Flyer",
    wingcarry = "Flyer",
}

local function slotAndForm(a1, a2) -- Line: 448; upvalues: u713 (val); types: a1: string, a2: string
    local v1
    local v2 = u713[a1]
    local v3 = u713[a2]

    if v2 ~= nil then
        v1 = true

        if string.match(a2, "^slot%d$") == nil then
            if v3 == nil then
                v1 = false

                if v2 ~= nil then
                    v1 = false

                    if v3 ~= nil then
                        v1 = v2 ~= v3
                    end
                end
            else
                v1 = true

                if string.match(a1, "^slot%d$") == nil then
                    v1 = false

                    if v2 ~= nil then
                        v1 = false

                        if v3 ~= nil then
                            v1 = v2 ~= v3
                        end
                    end
                end
            end
        end
    elseif v3 == nil then
        v1 = false

        if v2 ~= nil then
            v1 = false

            if v3 ~= nil then
                v1 = v2 ~= v3
            end
        end
    else
        v1 = true

        if string.match(a1, "^slot%d$") == nil then
            v1 = false

            if v2 ~= nil then
                v1 = false

                if v3 ~= nil then
                    v1 = v2 ~= v3
                end
            end
        end
    end

    return v1
end

function u35.conflicts(a1, a2) -- Line: 454; upvalues: u76 (val), u35 (val), slotAndForm (val); types: a1: string
    local scope, scope_2, v1
    local v2 = u76[a1]
    local v3 = {}

    if not v2 then
        return v3
    end

    local v4 = a2 or u35.get(a1)
    local v5 = a1

    for i, j in u35.list() do
        if j.id ~= v5 and not j.padOnly and j.default ~= v2.default then
            scope = v2.scope
            scope_2 = j.scope
            v1 = true

            if scope ~= scope_2 then
                v1 = true

                if scope ~= "all" then
                    v1 = scope_2 == "all"
                end
            end

            if v1 and u35.get(j.id) == v4 and not slotAndForm(v5, j.id) then
                table.insert(v3, j.id)
            end
        end
    end

    return v3
end

local u716 = {
    [KeyCode.ButtonB] = true,
    [KeyCode.ButtonX] = true,
    [KeyCode.ButtonY] = true,
    [KeyCode.ButtonL1] = true,
    [KeyCode.ButtonR1] = true,
    [KeyCode.ButtonL2] = true,
    [KeyCode.ButtonR2] = true,
    [KeyCode.ButtonL3] = true,
    [KeyCode.ButtonR3] = true,
    [KeyCode.DPadUp] = true,
    [KeyCode.DPadDown] = true,
    [KeyCode.DPadLeft] = true,
    [KeyCode.DPadRight] = true,
}
local u743 = {
    [KeyCode.ButtonA] = "Jump",
    [KeyCode.ButtonSelect] = "Player menu",
    [KeyCode.ButtonStart] = "Roblox menu",
}
local u750 = {
    [KeyCode.ButtonY] = true,
    [KeyCode.DPadUp] = true,
    [KeyCode.DPadDown] = true,
    [KeyCode.DPadLeft] = true,
    [KeyCode.ButtonR3] = true,
}

function u35.padReserved(a1, a2)
    -- Line: 481
    -- upvalues: u79 (val), u743 (val), u716 (val), u750 (val)
    -- types: a1: string
    if not u79[a1] then
        return "that one is fixed"
    end

    if u743[a2] then
        return u743[a2]
    end

    if not u716[a2] then
        return "not a button"
    end

    if a1 == "interact" and u750[a2] then
        return "a second choice at the same spot uses it"
    end

    return nil
end

local u762 = {
    slotPrev = true,
    slotNext = true,
    rigFly = true,
    descend = true,
    dropHeld = true,
    gunView = true,
    craftMenu = true,
    aim = true,
    shop = true,
}

function u35.padConflicts(a1, a2)
    -- Line: 497
    -- upvalues: u79 (val), u35 (val), u77 (val), u713 (val), u762 (val)
    -- types: a1: string
    local v1 = {}
    local v2 = u79[a1]
    local v3 = a2 or u35.pad(a1)

    if v2 and v3 then
        local v4
        local v5 = nil
        local v6 = nil
        local v7 = a1

        for i, j in u77, v5, v6 do
            v4 = u79[j.id]

            if v4
                and j.id ~= v7
                and v4.key ~= v2.key
                and u35.pad(j.id) == v3 then
                if not u713[v7] or not u762[j.id] then
                    if not u713[j.id] or not u762[v7] then
                        if not u713[v7]
                            or not u713[j.id]
                            or u713[v7] == u713[j.id] then
                            table.insert(v1, j.id)
                        end
                    end
                end
            end
        end

        return v1
    end

    return v1
end

u35.PAD_FIXED = {
    {"Movement", "Walk", "L stick"},
    {"Movement", "Look around", "R stick"},
    {"Movement", "Jump / Rig up", KeyCode.ButtonA},
    {"Tools", "Second action (store, deposit)", KeyCode.DPadUp, KeyCode.ButtonY},
    {"Tools", "Take / unload", KeyCode.DPadDown},
    {"Tools", "Carry / throw a body", KeyCode.DPadUp},
    {"Tools", "Finish a body / take apart", KeyCode.ButtonY},
    {"Tools", "Move a building", KeyCode.ButtonR3},
    {"Tools", "Pull a wagon / let go", KeyCode.DPadLeft},
    {"Tools", "Building: place / turn", KeyCode.ButtonR2, KeyCode.ButtonY},
    {"Tools", "Building: cancel", KeyCode.ButtonB},
    {"Vehicles", "Fire / strike / punch", KeyCode.ButtonR2},
    {"Vehicles", "Boost / sprint / run", KeyCode.ButtonL3},
    {"Vehicles", "Camera view", KeyCode.ButtonR3},
    {"Vehicles", "Get out", KeyCode.DPadLeft},
    {"Vehicles", "Ship: fly up / down", KeyCode.ButtonR1, KeyCode.ButtonL1},
    {"Vehicles", "Ship: hyperjump", KeyCode.ButtonY},
    {"Vehicles", "Ship: land / park", KeyCode.DPadUp},
    {"Vehicles", "Ship: landing gear", KeyCode.DPadDown},
    {"Vehicles", "Ship: ramp", KeyCode.DPadRight},
    {"Vehicles", "Ship: black hole", KeyCode.DPadRight},
    {"Vehicles", "Black hole question: no", KeyCode.ButtonB},
    {"Vehicles", "Ship: eject", KeyCode.ButtonX},
    {"Vehicles", "Ship: passengers (pilot)", KeyCode.ButtonL2},
    {"Vehicles", "Mech, walker: jump", KeyCode.ButtonA},
    {"Vehicles", "Mech: latch onto a ship", KeyCode.ButtonY},
    {"Vehicles", "Walker: boost", KeyCode.ButtonY},
    {"Vehicles", "Walker: grab", KeyCode.ButtonX},
    {"Vehicles", "Walker: pick up", KeyCode.DPadDown},
    {"Vehicles", "Walker: aim a throw (hold)", KeyCode.ButtonL1},
    {"Vehicles", "Walker: slam / seize", KeyCode.ButtonL2},
    {"Menus", "Player menu", KeyCode.ButtonSelect},
    {"Menus", "Team PvP on / off", "Hold", KeyCode.ButtonSelect},
    {"Menus", "Select / back", KeyCode.ButtonA, KeyCode.ButtonB},
    {"Menus", "Previous / next tab", KeyCode.ButtonL1, KeyCode.ButtonR1},
    {"Menus", "Roblox menu", KeyCode.ButtonStart},
    {"Admin", "Admin panel", KeyCode.ButtonL3, KeyCode.ButtonR3},
}

local function rebuildPromptMap() -- Line: 557; upvalues: u138 (val), u77 (val), u35 (val)
    table.clear(u138)

    for i, j in u77 do
        if j.prompt then
            u138[j.prompt] = (u35.get(j.id))
        end
    end
end

rebuildPromptMap()

local u928 = setmetatable(
    {},
    {__mode = "k"}
)
local u932 = setmetatable(
    {},
    {__mode = "k"}
)
local u936 = setmetatable(
    {},
    {__mode = "k"}
)
local u940 = setmetatable(
    {},
    {__mode = "k"}
)
local u941 = {}

function u35.applyPrompt(a1)
    -- Line: 573
    -- upvalues: u932 (val), u928 (val), u138 (val), u522 (val), u940 (val), u936 (val), KeyCode (val), u133 (val)
    -- types: a1: userdata
    local v1
    local KeyboardKeyCode = a1.KeyboardKeyCode

    if u932[a1] ~= KeyboardKeyCode then
        u928[a1] = KeyboardKeyCode
    end

    local v2 = u928[a1] or KeyboardKeyCode
    local v3 = u138[v2] or v2

    if u522[v3] then
        v3 = v2
    end

    u932[a1] = v3

    if KeyboardKeyCode ~= v3 then
        a1.KeyboardKeyCode = v3
    end

    local GamepadKeyCode = a1.GamepadKeyCode

    if u940[a1] ~= GamepadKeyCode then
        u936[a1] = GamepadKeyCode
    end

    local v4 = u936[a1] or GamepadKeyCode
    u940[a1] = not (v4 ~= KeyCode.ButtonX) and u133.interact or v4

    if GamepadKeyCode ~= v1 then
        a1.GamepadKeyCode = v1
    end

    return v3
end

function u35.promptAction(a1) -- Line: 602; upvalues: u35 (val), u928 (val), u77 (val); types: a1: userdata
    u35.applyPrompt(a1)

    local v1 = u928[a1]

    for i, j in u77 do
        if j.prompt and j.prompt == v1 then
            return j.id
        end
    end

    return nil
end

local u944 = {}
local u945 = {"BuildPlace", "HallPlace"}

local function givesWay(a1, a2)
    -- Line: 621
    -- upvalues: u133 (val), GamepadUI (val), KeyCode (val), u39 (val), Players (val), u945 (val)
    -- upvalues: ContextActionService (val)
    -- types: a1: table
    local v1
    local v2 = false
    local v3 = false
    local ids = a1.ids
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a1

    for i, j in ids, v4, v5 do
        if u133[j] == v6 then
            v2 = true
            v1 = v3

            if not v1 then
                v1 = true

                if j ~= "attack" then
                    v1 = j == "heavy"
                end
            end

            v3 = v1
        end
    end

    if GamepadUI.anyOpen() then
        local v8 = v2

        if not v8 then
            v8 = false

            if v6 == KeyCode.ButtonB then
                v8 = v7.priority == nil
            end
        end

        return v8
    end

    if not v2 and u133.interact ~= v6 then
        return false
    end

    if GamepadUI.promptOn(v6) then
        return true
    end

    if not v2 then
        return false
    end

    local Character = u39 and Players.LocalPlayer.Character

    if (if not Character then nil else Character:GetAttribute("InShip")) == nil then
        local Character_2 = u39 and Players.LocalPlayer.Character

        if (if not Character_2 then nil else Character_2:GetAttribute("Exo")) == nil then
            local Character_3 = u39 and Players.LocalPlayer.Character

            if (if not Character_3 then nil else Character_3:GetAttribute("InMech")) == nil then
                if v3 then
                    for k, n in u945 do
                        v2 = ContextActionService:GetBoundActionInfo(n)

                        if v2 and next(v2) ~= nil then
                            return true
                        end
                    end
                end

                return false
            end
        end
    end

    return true
end

local function v4(a1) -- Line: 650; upvalues: u79 (val), u542 (val), givesWay (val); types: a1: table
    local v1 = false
    local v2 = nil
    local v3 = nil

    for i, j in a1.ids, v2, v3 do
        v1 = v1 or u79[j] ~= nil
    end

    if not v1 then
        return a1.fn
    end

    local fn = a1.fn

    return function(a1_2, a2, a3) -- Line: 659; upvalues: u542 (upval), givesWay (upval), a1 (val), fn (val)
        if a2 == Enum.UserInputState.Begin
            and u542[a3.UserInputType]
            and givesWay(a1, a3.KeyCode) then
            return Enum.ContextActionResult.Pass
        end

        return fn(a1_2, a2, a3)
    end
end

local function inputsOf(a1)
    -- Line: 667
    -- upvalues: u35 (val), KeyCode (val), u522 (val), u79 (val)
    -- types: a1: table
    local v1, v2, v3
    local u50 = {}

    local function put(a1) -- Line: 669; upvalues: u50 (val)
        if a1 and not table.find(u50, a1) then
            table.insert(u50, a1)
        end
    end

    for i, j in a1.ids do
        if not a1.padOnly then
            v2 = u35.get(j)

            if v2 ~= KeyCode.Unknown then
                v3 = u522[v2] or v2

                if v3 and not table.find(u50, v3) then
                    table.insert(u50, v3)
                end
            end
        else
            v2 = u35.pad(j)

            if v2 and not table.find(u50, v2) then
                table.insert(u50, v2)
            end
        end
    end

    local v4 = nil
    local v5 = nil

    for k, n in a1.extra, v4, v5 do
        v2 = n

        for m, i5 in a1.ids do
            v1 = u79[i5]

            if v1 and v1.key == n then
                v2 = u35.pad(i5)
                break
            end
        end

        if v2 and not table.find(u50, v2) then
            table.insert(u50, v2)
        end
    end

    return u50
end

local function v5(a1, a2)
    -- Line: 698
    -- upvalues: inputsOf (val), ContextActionService (val)
    -- types: a1: string, a2: table
    local v1 = inputsOf(a2)

    if a2.priority then
        ContextActionService:BindActionAtPriority(a1, a2.fn, false, a2.priority, (table.unpack(v1)))
        return
    end

    ContextActionService:BindAction(a1, a2.fn, false, (table.unpack(v1)))
end

function u35.bind(a1, a2, a3, a4, ...)
    -- Line: 707
    -- upvalues: u79 (val), u542 (val), givesWay (val), u944 (val), inputsOf (val), ContextActionService (val)
    -- types: a1: string, a3: function, a4: number?
    local fn_2
    local u72 = {}
    u72.ids = if type(a2) ~= "table" then {a2} else a2
    u72.fn = a3
    u72.priority = a4
    u72.extra = {...}
    local v1 = false
    local v2 = nil
    local v3 = nil

    for i, j in u72.ids, v2, v3 do
        v1 = v1 or u79[j] ~= nil
    end

    if v1 then
        local fn = u72.fn

        function fn_2(a1, a2, a3) -- Line: 659; upvalues: u542 (upval), givesWay (upval), u72 (val), fn (val)
            if a2 == Enum.UserInputState.Begin
                and u542[a3.UserInputType]
                and givesWay(u72, a3.KeyCode) then
                return Enum.ContextActionResult.Pass
            end

            return fn(a1, a2, a3)
        end
    else
        fn_2 = u72.fn
    end

    u72.fn = fn_2
    u944[v4] = u72
    local v5 = inputsOf(u72)

    if not u72.priority then
        local fn_4 = u72.fn
        local v6 = table.unpack(v5)

        ContextActionService:BindAction(v4, fn_4, false, v6)

        return
    end

    local fn_3 = u72.fn
    local priority = u72.priority
    local v7 = table.unpack(v5)

    ContextActionService:BindActionAtPriority(v4, fn_3, false, priority, v7)
end

function u35.bindPad(a1, a2, a3, a4)
    -- Line: 715
    -- upvalues: u79 (val), u542 (val), givesWay (val), u944 (val), inputsOf (val), ContextActionService (val)
    -- types: a1: string, a3: function, a4: number?
    local fn_2
    local u71 = {padOnly = true}
    u71.ids = if type(a2) ~= "table" then {a2} else a2
    u71.fn = a3
    u71.priority = a4
    u71.extra = {}
    local v1 = false
    local v2 = nil
    local v3 = nil

    for i, j in u71.ids, v2, v3 do
        v1 = v1 or u79[j] ~= nil
    end

    if v1 then
        local fn = u71.fn

        function fn_2(a1, a2, a3) -- Line: 659; upvalues: u542 (upval), givesWay (upval), u71 (val), fn (val)
            if a2 == Enum.UserInputState.Begin
                and u542[a3.UserInputType]
                and givesWay(u71, a3.KeyCode) then
                return Enum.ContextActionResult.Pass
            end

            return fn(a1, a2, a3)
        end
    else
        fn_2 = u71.fn
    end

    u71.fn = fn_2
    u944[v4] = u71
    local v5 = inputsOf(u71)

    if not u71.priority then
        local fn_4 = u71.fn
        local v6 = table.unpack(v5)

        ContextActionService:BindAction(v4, fn_4, false, v6)

        return
    end

    local fn_3 = u71.fn
    local priority = u71.priority
    local v7 = table.unpack(v5)

    ContextActionService:BindActionAtPriority(v4, fn_3, false, priority, v7)
end

function u35.unbind(a1) -- Line: 722; upvalues: u944 (val), ContextActionService (val); types: a1: string
    u944[a1] = nil
    ContextActionService:UnbindAction(a1)
end

local u957 = {}

function u35.testBegan(a1) -- Line: 731; upvalues: RunService (val), u957 (val); types: a1: function
    if RunService:IsStudio() then
        table.insert(u957, a1)
    end
end

if u39 and RunService:IsStudio() and RunService:IsRunning() then
    local v6 = Instance.new("BindableFunction")
    v6.Name = "PadPress"

    function v6.OnInvoke(a1, a2)
        -- Line: 739
        -- upvalues: KeyCode (val), ContextActionService (val), u944 (val), u957 (val)
        -- types: a1: string, a2: string?
        local v1
        local v2 = KeyCode[a1]
        local v3 = Enum.UserInputState[a2 or "Begin"]
        local v4 = {Delta = Vector3.new(0, 0, 0)}
        v4.KeyCode = v2
        v4.UserInputType = Enum.UserInputType.Gamepad1
        v4.UserInputState = v3
        v4.Position = Vector3.new(0, 0, if v3 ~= Enum.UserInputState.Begin then 0 else 1)
        local v5 = {}

        for i, j in (ContextActionService:GetAllBoundActionInfo()) do
            if table.find(j.inputTypes, v2) then
                table.insert(
                    v5,
                    {name = i, p = j.priorityLevel or 2000, s = j.stackOrder or 0}
                )
            end
        end

        table.sort(
            v5,
            function(a1, a2) -- Line: 750
                if a1.p ~= a2.p then
                    return a2.p < a1.p
                end

                return a2.s < a1.s
            end
        )

        local v6 = {}
        local v7 = false
        local v8 = nil
        local v9 = nil

        for k, n in v5, v8, v9 do
            v2 = u944[n.name]

            if v2 then
                v1 = if not ((v2.fn(n.name, v3, v4))
                    ~= Enum.ContextActionResult.Pass) then
                    "=Pass"
                else
                    "=Sink"
                table.insert(v6, n.name .. v1)

                if v7 then
                    break
                end
            else
                table.insert(v6, n.name .. "=?")
            end
        end

        if v3 == Enum.UserInputState.Begin then
            for m, i5 in u957 do
                i5(v4, v7)
            end
        end

        return v6
    end

    v6.Parent = game:GetService("ReplicatedStorage")
end

local function refresh(a1)
    -- Line: 776
    -- upvalues: rebuildPromptMap (val), u944 (val), ContextActionService (val), inputsOf (val), u941 (val), u35 (val)
    -- upvalues: BindableEvent (val)
    -- types: a1: string?
    local BoundActionInfo, fn, fn_2, priority, v1, v2, v3
    rebuildPromptMap()

    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in u944, v4, v5 do
        if v6 == nil or table.find(j.ids, v6) then
            BoundActionInfo = ContextActionService:GetBoundActionInfo(i)

            if not BoundActionInfo or next(BoundActionInfo) == nil then
                u944[i] = nil
            else
                v3 = inputsOf(j)

                if not j.priority then
                    fn_2 = j.fn
                    v1 = table.unpack(v3)

                    ContextActionService:BindAction(i, fn_2, false, v1)
                else
                    fn = j.fn
                    priority = j.priority
                    v2 = table.unpack(v3)

                    ContextActionService:BindActionAtPriority(i, fn, false, priority, v2)
                end
            end
        end
    end

    for k in u941 do
        if not k.Parent then
            u941[k] = nil
        else
            u35.applyPrompt(k)
        end
    end

    BindableEvent:Fire(v6)
end

function u35.encode(a1, a2, a3, a4, a5)
    -- Line: 801
    -- upvalues: HttpService (val)
    -- types: a1: table, a2: boolean?, a3: boolean?, a4: table?, a5: table?
    local v1 = {b = a1}
    v1.f = a2 == true
    v1.g = if not a3 then nil else true
    v1.p = if not a4 then nil else if next(a4) == nil then nil else a4
    v1.s = if not a5 then nil else if next(a5) == nil then nil else a5

    return HttpService:JSONEncode(v1)
end

function u35.decode(a1)
    -- Line: 809
    -- upvalues: HttpService (val), KeyCode (val), u35 (val), u79 (val), u716 (val), GameOptions (val)
    local v1 = {}

    if type(a1) == "string" and not (#a1 > 6000) then
        local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

        if success and type(err) == "table" then
            local b = err.b
            local v2 = 0

            if type(b) == "table" then
                local err_2, success_2

                for i, j in b do
                    if type(i) == "string"
                        and type(j) == "string"
                        and #i <= 40
                        and #j <= 40 then
                        success_2, err_2 = pcall(function() -- Line: 823; upvalues: KeyCode (upval), j (val)
                            return KeyCode[j]
                        end)

                        if success_2 and err_2 and u35.bindable(err_2) then
                            v1[i] = j
                            v2 = v2 + 1

                            if v2 >= 120 then
                                break
                            end
                        end
                    end
                end
            end

            v2 = {}
            local p = err.p

            if type(p) == "table" then
                local v3
                local v4 = nil
                local v5 = nil

                for k, n in u79, v4, v5 do
                    v3 = p[k]

                    if type(v3) == "string" and v3 ~= n.key.Name then
                        for m in u716 do
                            if m.Name == v3 and u35.padReserved(k, m) == nil then
                                v2[k] = v3
                            end
                        end
                    end
                end
            end

            return v1, err.f == true, err.g == true, v2, GameOptions.clean(err.s)
        end

        return v1, false, false, {}, {}
    end

    return v1, false, false, {}, {}
end

local function u996() -- Line: 853
end

local function v7() -- Line: 855; upvalues: u78 (val)
    local v1 = {}

    for i, j in u78 do
        v1[i] = j.Name
    end

    return v1
end

local function v8() -- Line: 862; upvalues: u133 (val)
    local v1 = {}

    for i, j in u133 do
        v1[i] = j.Name
    end

    return v1
end

function u35.set(a1, a2)
    -- Line: 871
    -- upvalues: u76 (val), u35 (val), u78 (val), refresh (val), u996 (ref)
    -- types: a1: string
    local v1 = u76[a1]

    if not v1 then
        return false, "unknown action"
    end

    local v2 = u35.reserved(a2)

    if v2 then
        return false, (u35.keyLabel(a2)) .. " is used by " .. v2
    end

    v2 = u35.fixed(a1, a2)

    if v2 then
        return false, (u35.keyLabel(a2)) .. " is " .. v2 .. " (not rebindable)"
    end

    if u35.get(a1) == a2 then
        return true, nil
    end

    u78[a1] = if a2 ~= v1.default then a2 else nil
    refresh(a1)
    u996()

    return true, nil
end

function u35.swap(a1, a2)
    -- Line: 894
    -- upvalues: u76 (val), u35 (val), u78 (val), refresh (val), u996 (ref)
    -- types: a1: string, a2: string
    local v1 = u76[a1]
    local v2 = u76[a2]

    if v1 and v2 then
        local v3 = u35.get(a1)
        local v4 = u35.get(a2)

        if not u35.fixed(a1, v4)
            and not u35.fixed(a2, v3)
            and not u35.reserved(v4)
            and not u35.reserved(v3) then
            u78[a1] = if v4 ~= v1.default then v4 else nil
            u78[a2] = if v3 ~= v2.default then v3 else nil

            refresh(nil)
            u996()

            return true, nil
        end

        return false, "can't swap those keys"
    end

    return false, "unknown action"
end

function u35.reset(a1) -- Line: 910; upvalues: u78 (val), refresh (val), u996 (ref); types: a1: string?
    if not a1 then
        table.clear(u78)
    else
        u78[a1] = nil
    end

    refresh(a1)
    u996()
end

function u35.setPad(a1, a2)
    -- Line: 920
    -- upvalues: u79 (val), u35 (val), u133 (val), refresh (val), u996 (ref)
    -- types: a1: string
    local v1 = u79[a1]
    local v2 = u35.padReserved(a1, a2)

    if v1 and not v2 then
        if u35.pad(a1) ~= a2 then
            u133[a1] = if a2 ~= v1.key then a2 else nil
            refresh(a1)
            u996()
        end

        return true, nil
    end

    return false, v2
end

function u35.resetPads() -- Line: 934; upvalues: u133 (val), refresh (val), u996 (ref)
    table.clear(u133)
    refresh(nil)
    u996()
end

function u35.isDefault(a1) -- Line: 940; upvalues: u78 (val); types: a1: string
    return u78[a1] == nil
end

if not u39 then
    function u35.saveSettings() -- Line: 1009
    end
else
    local LocalPlayer = Players.LocalPlayer
    local u1011 = false

    local function v9()
        -- Line: 948
        -- upvalues: u1011 (ref), LocalPlayer (val), u35 (val), u134 (ref), u78 (val), u76 (val), KeyCode (val)
        -- upvalues: u133 (val), GameOptions (val), refresh (val)
        local v1, v2, v3, v4, v5, v6

        if u1011 then
            return
        end

        local Attribute = LocalPlayer:GetAttribute("Keybinds")

        if type(Attribute) ~= "string" then
            return
        end

        v2, v3, _, v5, v6 = u35.decode(Attribute)
        u134 = v2

        table.clear(u78)

        for i, j in v2 do
            v4 = u76[i]
            v1 = KeyCode[j]

            if v4 and v1 ~= v4.default then
                u78[i] = v1
            end
        end

        table.clear(u133)

        for k, n in v5 do
            u133[k] = KeyCode[n]
        end

        if v3 then
            LocalPlayer:SetAttribute("ReduceFlashing", true)
        end

        GameOptions.load(v6)
        refresh(nil)
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Keybinds")):Connect(v9)
    task.defer(v9)

    local u1027 = false

    function u996()
        -- Line: 980
        -- upvalues: u1011 (ref), u1027 (ref), ReplicatedStorage (val), u35 (val), u78 (val), LocalPlayer (val)
        -- upvalues: u133 (val), GameOptions (val)
        u1011 = true

        if u1027 then
            return
        end

        u1027 = true
        task.delay(
            1,
            function()
                -- Line: 986
                -- upvalues: u1027 (upval), ReplicatedStorage (upval), u35 (upval), u78 (upval), LocalPlayer (upval)
                -- upvalues: u133 (upval), GameOptions (upval)
                u1027 = false
                local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
                local Keybinds = Remotes and Remotes:FindFirstChild("Keybinds")

                if Keybinds and Keybinds:IsA("RemoteEvent") then
                    local encode = u35.encode
                    local v1 = {}

                    for i, j in u78 do
                        v1[i] = j.Name
                    end

                    local v2 = LocalPlayer:GetAttribute("FastGrowOff") == true
                    local v3 = {}

                    for k, n in u133 do
                        v3[k] = n.Name
                    end

                    local v4 = GameOptions.snapshot()
                    Keybinds:FireServer((encode(v1, LocalPlayer:GetAttribute("ReduceFlashing") == true, v2, v3, v4)))
                end
            end
        )
    end

    function u35.saveSettings() -- Line: 997; upvalues: u996 (ref)
        u996()
    end

    ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 1001; upvalues: u941 (val), u35 (val)
        u941[a1] = true
        u35.applyPrompt(a1)
    end)

    ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 1005; upvalues: u941 (val)
        u941[a1] = nil
    end)
end

return u35