-- Script path: game:GetService("ReplicatedStorage").Shared.SpinTraits
-- Decompile time: 5.19 ms

local tier, v1
local u238 = {
    TIERS = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic"},
    ODDS = {
        Common = 50.3,
        Uncommon = 28,
        Rare = 14,
        Epic = 6,
        Legendary = 1.6,
        Mythic = 0.1,
    },
    PRECIOUS = {Legendary = true, Mythic = true},
    SLOTS = 1,
    MAX_SLOTS = 3,
    SWITCH = {calm = 30, cooldown = 60},
    EARN = {every = 1800, bountyDay = 3, start = 1, keep = 50},
    PAID_ON = true,
    SPINS = {
        {id = 3750079332, n = 5, robux = 99},
        {id = 3750079313, n = 25, robux = 399},
        {id = 3750079346, n = 50, robux = 699},
        {id = 3750081582, n = 100, robux = 1199},
        {id = 3750081597, n = 250, robux = 2499},
        {id = 3750081607, n = 500, robux = 3999},
    },
    SLOT_PASS = {[2] = {id = 2132617064, robux = 199}, [3] = {id = 2128888967, robux = 399}},
    AUTO_PASS = {id = 2130355291, robux = 49},
    AUTO = {gap = 0.75, stops = {"Epic", "Legendary", "Mythic"}},
    REEL = {
        roll = 3,
        auto = 0.5,
        cards = 40,
        autoCards = 9,
        power = 3.2,
    },
    HYPE = {first = 3, every = 30, legend = 10, again = 300},
}
u238.TIER_COLOR = {
    Common = Color3.fromRGB(176, 180, 186),
    Uncommon = Color3.fromRGB(122, 196, 128),
    Rare = Color3.fromRGB(94, 164, 236),
    Epic = Color3.fromRGB(255, 138, 60),
    Legendary = Color3.fromRGB(255, 205, 84),
    Mythic = Color3.fromRGB(255, 64, 56),
}
u238.ICONS = {
    Boxer = 125704644877300,
    Sprinter = 105962241976390,
    Gatherer = 78989318499529,
    DeepLungs = 136410790378846,
    Juggernaut = 131127832626659,
    Sunborn = 96551868898430,
    Rage = 74240807379196,
    Evasive = 99644141158798,
    Bloodborn = 108739199335679,
    Dogfighter = 73889906360799,
    HuntersSense = 122183785462493,
    Flameborn = {back = 119125559800210, main = 119306293189012, front = 70631457907503},
    Vanish = {back = 135604968733446, main = 113439520598620, front = 99436046040720},
    CrystalSkin = {back = 123768429074461, main = 129793989444206, front = 129548685547223},
    Skyborn = {back = 76394443513598, main = 122468243138374, front = 117812428980740},
    Parasite = {back = 104778959469437, main = 73641779820128, front = 87783833685494},
    LastStand = {back = 88376186026252, main = 82432252847956, front = 116211213420369},
    Shadowborn = {back = 71595277763273, main = 138050243009953, front = 119972679952322, loop = 86529271285323},
    MutantBorn = {back = 86523339432385, main = 73275046267126, front = 125734989150669, loop = 111538705677759},
}
u238.LIST = {
    {
        id = "Boxer",
        name = "Boxer",
        tier = "Common",
        desc = "You fight like a real boxer. Your punches hit 25% harder, and your critical ends in a huge cross.",
    },
    {
        id = "Sprinter",
        name = "Sprinter",
        tier = "Common",
        desc = "You're just built fast. You run 25% faster.",
    },
    {
        id = "Gatherer",
        name = "Gatherer",
        tier = "Common",
        desc = "Trees, rocks, ore: you gather all of it twice as fast.",
    },
    {
        id = "DeepLungs",
        name = "Deep Lungs",
        tier = "Common",
        desc = "You can hold your breath. Your air in space lasts three times longer.",
    },
    {
        id = "Juggernaut",
        name = "Juggernaut",
        tier = "Uncommon",
        desc = "Your fists are slow, but they stun people for longer. Your critical grabs and slams them.",
    },
    {
        id = "Sunborn",
        name = "Sunborn",
        tier = "Uncommon",
        desc = "The sun charges you up. While it's day, you're 15% stronger and faster.",
    },
    {
        id = "Rage",
        name = "Rage",
        tier = "Rare",
        desc = "Drop below half health and you snap: you hit harder and run faster. Your critical is a brutal headbutt.",
    },
    {
        id = "Evasive",
        name = "Evasive",
        tier = "Rare",
        desc = "You slip past the next 4 hits. Then you need 45 seconds before you can do it again.",
    },
    {
        id = "Bloodborn",
        name = "Bloodborn",
        tier = "Epic",
        desc = "Every hit with your weapons heals you a bit, and even more at night.",
    },
    {
        id = "Dogfighter",
        name = "Dogfighter",
        tier = "Uncommon",
        desc = "You're a born pilot. Any ship you fly is 15% faster and turns sharper.",
    },
    {
        id = "HuntersSense",
        name = "Hunter's Sense",
        tier = "Rare",
        desc = "You always know where they are. Enemies near you glow red, even through walls.",
    },
    {
        id = "Flameborn",
        name = "Flameborn",
        tier = "Epic",
        desc = "Your hits set people on fire and your dash is a burst of flames. Fire can't hurt you.",
    },
    {
        id = "Vanish",
        name = "Vanish",
        tier = "Epic",
        desc = "Go invisible for 6 seconds. Attack someone and they can see you again.",
        move = true,
    },
    {
        id = "CrystalSkin",
        name = "Crystal Skin",
        tier = "Epic",
        desc = "Every hit you take grows crystals on your body. Then they all burst, hurt everyone near you and throw them back.",
    },
    {
        id = "Skyborn",
        name = "Skyborn",
        tier = "Legendary",
        desc = "Fly anywhere with no jetpack. Sprint in the air to break the sound barrier. You get 5 minutes of air in space, and falls barely hurt you, but a hit knocks you down.",
        move = true,
    },
    {
        id = "Parasite",
        name = "Parasite",
        tier = "Legendary",
        desc = "Something lives in your back. It lashes out at anyone who hits you. Release it and it whips everyone near you for 10 seconds.",
        move = true,
    },
    {
        id = "LastStand",
        name = "Last Stand",
        tier = "Legendary",
        desc = "They knock you down, you kick right back up. Works once every 10 minutes.",
    },
    {
        id = "Shadowborn",
        name = "Shadowborn",
        tier = "Mythic",
        desc = "Hold dash and you turn into smoke. You can even fly as smoke for 10 seconds.",
        move = true,
    },
    {
        id = "MutantBorn",
        name = "Mutant Born",
        tier = "Mythic",
        desc = "There's mutant in your blood. Your syringe works 35% of the time, and you're twice as likely to be born a mutant.",
    },
}
u238.N = {
    Boxer = {dmg = 1.25},
    Sprinter = {sprint = 1.25},
    Gatherer = {gather = 2},
    DeepLungs = {air = 3},
    Juggernaut = {dmg = 1.4, slower = 1.18, stun = 1.35, slamStun = 1.8},
    Sunborn = {dmg = 1.15, speed = 1.15},
    Rage = {
        below = 0.5,
        untilOver = 0.65,
        dmg = 1.3,
        speed = 1.15,
        swing = 1.18,
        scream = 0.9,
    },
    Evasive = {dodges = 4, recharge = 45},
    Bloodborn = {
        melee = 0.1,
        night = 0.15,
        ranged = 0.05,
        capPerSec = 5,
        showFor = 10,
    },
    Dogfighter = {speed = 1.15, turn = 1.3},
    HuntersSense = {range = 120, max = 12},
    Flameborn = {burn = 0.01, burnSecs = 6, dash = 1.15},
    Vanish = {secs = 6, cooldown = 45},
    CrystalSkin = {
        full = 60,
        dmg = 28,
        push = 58,
        down = 1,
        radius = 14,
        regrow = 20,
        hit = 0.25,
    },
    Skyborn = {
        speed = 70,
        rush = 165,
        again = 3,
        air = 300,
        fall = 0.1,
    },
    Parasite = {
        dmg = 8,
        gap = 4,
        range = 14,
        grudge = 20,
        hit = 0.2,
        secs = 10,
        quick = 1.6,
        cooldown = 45,
    },
    LastStand = {down = 1.2, safe = 5, health = 0.35, cooldown = 600},
    Shadowborn = {
        fly = 10,
        cooldown = 60,
        speed = 60,
        hold = 0.1,
        far = {34, 37, 40},
    },
    MutantBorn = {syringe = 0.35, birth = 2},
}
u238.EVENTS = {
    rageStart = "the scream (N.Rage.scream s)",
    rageEnd = "calms down",
    dodge = "{ from: Vector3, left: number }",
    dodgeFull = "all dodges back",
    slamReach = "Juggernaut's critical, the press (own client: _G.SpinTraitFx, the server's goes to the others)",
    slam = "his hand closes: { victim: Model, at: Vector3 }; the event's time is the press's",
    slamMiss = "nobody caught, or let go early: { victim: Model? }",
    critReach = "Boxer's and Rage's critical, the press (like slamReach)",
    crit = "it caught someone: { victim: Model, at: Vector3, loose: boolean? }; the event's time is the press's. loose: an animal or a mutant, hit but not held",
    critMiss = "as slamMiss",
    heal = "Bloodborn: { victim: Model, amount: number }",
    burn = "{ victim: Model, secs: number }",
    loose = "Parasite: it comes out: { secs: number }",
    vanish = "going invisible",
    appear = "{ broke: boolean }",
    crystalBurst = "{ radius: number, hits: { Model } }, it hits CrystalSkin.hit s later",
    skyUp = "takes off",
    skyDown = "{ hit: boolean }",
    lash = "Parasite: { victim: Model, side: 1 | -1 }, the blow lands Parasite.hit s later",
    lastDown = "falls",
    lastRise = "kicks back up (N.LastStand.down s later)",
    shadowDash = "{ dir: Vector3 } (a held dash only, from the moment it turns)",
    flameDash = "{ dir: Vector3 }",
    shadowUp = "becomes smoke",
    shadowDown = "{ hit: boolean }",
    mutantBorn = "the syringe goes in (nothing else: nobody may learn whether it worked)",
}
u238.SLAM = {
    grab = 0.35,
    top = 0.75,
    ground = 1,
    free = 1.45,
    reach = 7,
}
local u239 = {}
local u236 = {}
local v2 = nil
local v3 = nil

for i, j in u238.LIST, v2, v3 do
    u239[j.id] = j
    tier = j.tier
    v1 = u236[j.tier] or 0
    u236[tier] = v1 + 1
end

u238.byId = u239

function u238.odds(a1) -- Line: 158; upvalues: u239 (val), u238 (val), u236 (val); types: a1: string
    local v1 = u239[a1]

    if v1 then
        return u238.ODDS[v1.tier] / u236[v1.tier]
    end

    return 0
end

function u238.oddsFor(a1) -- Line: 165; upvalues: u238 (val); types: a1: table
    local id
    local v1 = {}

    for i, j in u238.LIST do
        if not a1[j.id] then
            v1[j.tier] = (v1[j.tier] or 0) + 1
        end
    end

    local v2 = 0

    for k in v1 do
        v2 = v2 + u238.ODDS[k]
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for n, m in u238.LIST, v4, v5 do
        id = m.id
        v3[id] = if a1[m.id] then
            0
        else
            if not (v2 <= 0) then
                u238.ODDS[m.tier] / v1[m.tier] / v2 * 100
            else
                0
    end

    return v3
end

function u238.has(a1, a2) -- Line: 184; types: a1: userdata?, a2: string
    local Attribute = if not a1 then nil else a1:GetAttribute("SpinTraits")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = false

        if Attribute ~= "" then
            v1 = string.find("," .. Attribute .. ",", "," .. a2 .. ",", 1, true) ~= nil
        end
    end

    return v1
end

local u137 = nil

function u238.fistsOut(a1) -- Line: 192; upvalues: u137 (ref); types: a1: userdata
    u137 = u137 or require(script.Parent:WaitForChild("Items"))
    local Attribute = a1:GetAttribute("Held")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = u137.def[Attribute]
    end

    return not (v1 and (v1.melee or v1.slash or v1.swing))
end

local function share(a1, a2) -- Line: 198; types: a1: userdata, a2: string
    local Attribute = a1:GetAttribute(a2)

    if type(Attribute) == "number" then
        return (math.clamp(Attribute, 0, 1))
    end

    return 0
end

function u238.mult(a1, a2, a3) -- Line: 202; upvalues: u238 (val); types: a1: userdata, a2: string, a3: string
    local N = u238.N

    if a2 == "Juggernaut" then
        if a3 == "punch_speed" and u238.fistsOut(a1) then
            return 1 / N.Juggernaut.slower
        end

        if a3 == "ragdoll_resist" then
            return 1
        end

        return nil
    end

    if a2 == "Rage" then
        if a1:GetAttribute("STRage") ~= true then
            return nil
        end

        if a3 ~= "punch_speed" and a3 ~= "swing_speed" then
            if a3 == "speed" then
                return N.Rage.speed
            end

            return nil
        end

        return N.Rage.swing
    end

    if a2 == "Sunborn" then
        if a3 ~= "speed" then
            return nil
        end

        local v1 = N.Sunborn.speed - 1
        local Attribute = a1:GetAttribute("STSun")

        return 1 + v1 * (if type(Attribute) ~= "number" then 0 else math.clamp(Attribute, 0, 1))
    end

    if a2 == "Sprinter" then
        if a3 == "sprint" then
            return N.Sprinter.sprint
        end

        return nil
    end

    if a2 == "Gatherer" then
        if a3 ~= "chop" and a3 ~= "mine" then
            return nil
        end

        return N.Gatherer.gather
    end

    if a2 == "DeepLungs" then
        if a3 == "oxygen" then
            return N.DeepLungs.air
        end

        return nil
    end

    if a2 ~= "Flameborn" then
        return nil
    end

    if a3 == "dash" then
        return N.Flameborn.dash
    end

    return nil
end

function u238.damage(a1, a2) -- Line: 228; upvalues: u238 (val); types: a1: userdata, a2: boolean
    local Attribute = a1:GetAttribute("SpinTraits")

    if type(Attribute) == "string" and Attribute ~= "" then
        local N = u238.N

        if Attribute ~= "Boxer" and Attribute ~= "Juggernaut" then
            if Attribute == "Rage" then
                if a1:GetAttribute("STRage") == true then
                    return N.Rage.dmg
                end

                return 1
            end

            if Attribute ~= "Sunborn" then
                return 1
            end

            local v1 = N.Sunborn.dmg - 1
            local Attribute_2 = a1:GetAttribute("STSun")

            return 1
                + v1
                    * (if type(Attribute_2) ~= "number" then 0 else math.clamp(Attribute_2, 0, 1))
        end

        if a2 then
            return N[Attribute].dmg
        end

        return 1
    end

    return 1
end

u238.SLAM_DMG = 30
local SLAM = u238.SLAM
u238.CRIT = {
    Juggernaut = {
        missed = 1.1,
        lunge = 2,
        push = 6,
        lift = 5,
        grab = SLAM.grab,
        free = SLAM.free,
        busy = SLAM.free + 0.15,
        reach = SLAM.reach,
        blows = {{SLAM.ground, u238.SLAM_DMG}},
        stun = u238.N.Juggernaut.slamStun,
        events = {"slamReach", "slam", "slamMiss"},
    },
    Boxer = {
        grab = 0.3,
        free = 1.14,
        busy = 1.45,
        missed = 0.95,
        reach = 7,
        lunge = 2.4,
        push = 80,
        lift = 32,
        stun = 1.2,
        loose = true,
        blows = {{0.38, 3}, {0.53, 3}, {0.7, 4}, {1.05, 18}},
        events = {"critReach", "crit", "critMiss"},
    },
    Rage = {
        grab = 0.33,
        free = 1.4,
        busy = 1.55,
        missed = 1.1,
        reach = 7,
        lunge = 2.4,
        push = 6,
        lift = 5,
        stun = 1.2,
        swords = true,
        loose = true,
        blows = {{0.6, 10, 0.8}, {1.12, 24, 1.4}},
        events = {"critReach", "crit", "critMiss"},
    },
}
u238.CRIT_SKIP = 0.12

function u238.crit(a1) -- Line: 268; upvalues: u238 (val), u137 (ref); types: a1: userdata
    local v1
    local Attribute = a1:GetAttribute("SpinTraits")

    if not (if type(Attribute) ~= "string" then nil else u238.CRIT[Attribute]) then
        return nil, nil
    end

    if u238.fistsOut(a1) then
        return v1, nil
    end

    local v2 = a1:GetAttribute("Held")
    local v3 = u137.def[v2]

    if v1.swords and v3 and v3.sword and type(v3.melee) == "number" then
        return v1, v2
    end

    return nil, nil
end

u238.heldDash = setmetatable(
    {},
    {__mode = "k"}
)

function u238.speedRoom(a1) -- Line: 288; upvalues: u238 (val); types: a1: userdata
    local Attribute = a1:GetAttribute("SpinTraits")

    if Attribute == "Shadowborn" and a1:GetAttribute("STFly") == nil then
        if 3 < os.clock() - (u238.heldDash[a1] or (-1 / 0)) then
            return 1
        end

        return 1.9
    end

    if Attribute ~= "Sprinter"
        and Attribute ~= "Sunborn"
        and Attribute ~= "Rage"
        and Attribute ~= "Shadowborn"
        and Attribute ~= "Flameborn" then
        return 1
    end

    return 1.35
end

function u238.pilotK(a1) -- Line: 296; upvalues: u238 (val); types: a1: userdata?
    if a1 and u238.has(a1.Character, "Dogfighter") then
        return u238.N.Dogfighter.speed
    end

    return 1
end

function u238.shipSpec(a1, a2) -- Line: 300; upvalues: u238 (val); types: a2: userdata?
    local v1 = u238.pilotK(a2)

    if v1 == 1 then
        return a1
    end

    local v2 = table.clone(a1)

    for i, j in {"atmCruise", "spaceCruise", "atmBoost", "spaceBoost", "accel"} do
        v2[j] = a1[j] * v1
    end

    v2.turn = a1.turn * u238.N.Dogfighter.turn
    v2.grip = a1.grip * u238.N.Dogfighter.turn

    return v2
end

u238.BARS = {
    "Form",
    "InShip",
    "Exo",
    "InMech",
    "SitAt",
    "Sitting",
    "ShipSeat",
    "Strapped",
    "LabSeat",
    "Ragdoll",
    "Downed",
    "CarriedBy",
    "CarryBody",
    "Carrying",
    "Jailed",
    "Transforming",
    "AdminFly",
    "RigFly",
    "WingFly",
    "Finishing",
    "Finished",
    "WingHeld",
    "ExoHeld",
}

function u238.barred(a1) -- Line: 317; upvalues: u238 (val); types: a1: userdata
    local Attribute

    for i, j in u238.BARS do
        Attribute = a1:GetAttribute(j)

        if Attribute ~= nil and Attribute ~= false then
            return true
        end
    end

    return false
end

return u238