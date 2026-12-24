-- Script path: game:GetService("ReplicatedStorage").Shared.Traits
-- Decompile time: 7.52 ms

local v1, v2, v3, v4, v5
local u342 = {}
u342.CONFIG = {
    HARSH_EXTRA = 1,
    INHERIT = 1,
    STACK = 1.5,
    W_COMMON = 10,
    W_SIZE = 5,
    W_DOWNSIDE = 3.3,
    W_RARE = 1,
    W_LOOK = 2,
    CARD_TIME = 6,
    STAR_TEX = "rbxassetid://138660767325930",
    FRECKLE_TEX = "",
    COUNT = {{n = 0, p = 0.05}, {n = 1, p = 0.5}, {n = 2, p = 0.35}, {n = 3, p = 0.1}},
    ALBINO_SKIN = Color3.fromRGB(246, 234, 228),
    ALBINO_HAIR = Color3.fromRGB(238, 236, 230),
    STAR_COLOR = Color3.fromRGB(150, 175, 255),
    STAR_MESH = {R = "rbxassetid://81394315114699", L = "rbxassetid://110647844696760"},
    SILVER_HAIR = Color3.fromRGB(196, 199, 206),
    EMBER_HAIR = Color3.fromRGB(160, 72, 36),
    ASHEN_SKIN = {k = 0.45, to = Color3.fromRGB(148, 154, 164)},
    SUNKISSED_SKIN = {k = 0.6, to = Color3.fromRGB(140, 88, 56)},
}
local CONFIG = u342.CONFIG
local u411 = {ragdoll_resist = true, fall_start = true, height_bias = true, grow_until = true}
local SpinTraits = require(script.Parent:WaitForChild("SpinTraits"))

local function t(a1, a2, a3, a4, a5) -- Line: 92; types: a1: string, a2: string, a3: string, a4: number, a5: table
    return {
        id = a1,
        name = a2,
        desc = a3,
        weight = a4,
        fx = a5,
    }
end

u342.LIST = {
    {
        id = "BruteStrength",
        name = "Brute Strength",
        desc = "+10% melee and fist damage",
        weight = CONFIG.W_COMMON,
        fx = {damage_melee = 1.1},
    },
    {
        id = "Stoneblood",
        name = "Stoneblood",
        desc = "+20% max health",
        weight = CONFIG.W_COMMON,
        fx = {health = 1.2},
    },
    {
        id = "Swiftborn",
        name = "Swiftborn",
        desc = "+8% walk and sprint speed",
        weight = CONFIG.W_COMMON,
        fx = {speed = 1.08},
    },
    {
        id = "HardenedSkin",
        name = "Hardened Skin",
        desc = "10% less damage taken",
        weight = CONFIG.W_COMMON,
        fx = {damage_taken = 0.9},
    },
    {
        id = "Anchored",
        name = "Anchored",
        desc = "40% less knockback, harder to knock down",
        weight = CONFIG.W_COMMON,
        fx = {knockback = 0.6, ragdoll_resist = 0.35},
    },
    {
        id = "MendersBlood",
        name = "Mender's Blood",
        desc = "+30% health regen",
        weight = CONFIG.W_COMMON,
        fx = {regen = 1.3},
    },
    {
        id = "Tireless",
        name = "Tireless",
        desc = "Sprint lasts 25% longer",
        weight = CONFIG.W_COMMON,
        fx = {stamina = 1.25},
    },
    {
        id = "Leaper",
        name = "Leaper",
        desc = "+15% jump height",
        weight = CONFIG.W_COMMON,
        fx = {jump = 1.15},
    },
    {
        id = "Featherfall",
        name = "Featherfall",
        desc = "Falls hurt later and 30% less",
        weight = CONFIG.W_COMMON,
        fx = {fall_start = 40, fall_damage = 0.7},
    },
    {
        id = "LeanMetabolism",
        name = "Lean Metabolism",
        desc = "Hunger drains 20% slower",
        weight = CONFIG.W_COMMON,
        fx = {hunger = 0.8},
    },
    {
        id = "ThinAirLungs",
        name = "Thin-Air Lungs",
        desc = "Air in space lasts 30% longer",
        weight = CONFIG.W_COMMON,
        fx = {oxygen = 1.3},
    },
    {
        id = "Ironclad",
        name = "Ironclad",
        desc = "Worn armour blocks 10% more",
        weight = CONFIG.W_COMMON,
        fx = {armour_block = 1.1},
    },
    {
        id = "QuickRecovery",
        name = "Quick Recovery",
        desc = "Gets up from a knockdown 25% faster",
        weight = CONFIG.W_COMMON,
        fx = {getup_speed = 1.25},
    },
    {
        id = "Steadfast",
        name = "Steadfast",
        desc = "Stuns last 20% shorter",
        weight = CONFIG.W_COMMON,
        fx = {stun = 0.8},
    },
    {
        id = "LongStride",
        name = "Long Stride",
        desc = "Dash goes 15% further",
        weight = CONFIG.W_COMMON,
        fx = {dash = 1.15},
    },
    {
        id = "Woodcutter",
        name = "Woodcutter",
        desc = "Chop trees 30% faster",
        weight = CONFIG.W_COMMON,
        fx = {chop = 1.3},
    },
    {
        id = "Stonebreaker",
        name = "Stonebreaker",
        desc = "Break rock and ore 30% faster",
        weight = CONFIG.W_COMMON,
        fx = {mine = 1.3},
    },
    {
        id = "Bladeborn",
        name = "Bladeborn",
        desc = "+12% blade damage, faster swings",
        weight = CONFIG.W_COMMON,
        fx = {damage_sword = 1.12, swing_speed = 1.08},
    },
    {
        id = "JavelinArm",
        name = "Javelin Arm",
        desc = "+12% spear damage, throws further",
        weight = CONFIG.W_COMMON,
        fx = {damage_spear = 1.12, spear_range = 1.12},
    },
    {
        id = "EagleDraw",
        name = "Eagle Draw",
        desc = "+12% bow damage, faster arrows",
        weight = CONFIG.W_COMMON,
        fx = {damage_bow = 1.12, arrow_speed = 1.15},
    },
    {
        id = "Quickfist",
        name = "Quickfist",
        desc = "Punches 10% faster",
        weight = CONFIG.W_COMMON,
        fx = {punch_speed = 1.1},
    },
    {
        id = "Highline",
        name = "Highline",
        desc = "Children grow taller each generation",
        weight = CONFIG.W_SIZE,
        fx = {height_bias = 1},
    },
    {
        id = "Lowline",
        name = "Lowline",
        desc = "Children grow shorter, +5% speed",
        weight = CONFIG.W_SIZE,
        fx = {height_bias = -1, speed = 1.05},
    },
    {
        id = "LongGrowth",
        name = "Long Growth",
        desc = "Grows until 21, ends taller",
        weight = CONFIG.W_SIZE,
        fx = {grow_until = 3, height = 1.04},
    },
    {
        id = "Titanborn",
        name = "Titanborn",
        desc = "Much taller, +20% health, -5% speed",
        weight = CONFIG.W_RARE,
        fx = {height = 1.2, health = 1.2, speed = 0.95},
    },
    {
        id = "PaleKin",
        name = "Pale Kin",
        desc = "White hair, pale skin",
        weight = CONFIG.W_RARE,
        fx = {},
    },
    {
        id = "Starmarked",
        name = "Starmarked",
        desc = "Galactic stripes on both arms",
        weight = CONFIG.W_RARE,
        fx = {},
    },
    {
        id = "Silverhair",
        name = "Silverhair",
        desc = "Silver hair from birth",
        weight = CONFIG.W_LOOK,
        fx = {},
    },
    {
        id = "Emberhair",
        name = "Emberhair",
        desc = "Copper-red hair",
        weight = CONFIG.W_LOOK,
        fx = {},
    },
    {
        id = "Ashen",
        name = "Ashen",
        desc = "Cool grey skin",
        weight = CONFIG.W_LOOK,
        fx = {},
    },
    {
        id = "Sunkissed",
        name = "Sunkissed",
        desc = "Deep warm skin",
        weight = CONFIG.W_LOOK,
        fx = {},
    },
    {
        id = "Freckled",
        name = "Freckled",
        desc = "Freckles",
        weight = if CONFIG.FRECKLE_TEX == "" then 0 else CONFIG.W_LOOK,
        fx = {},
    },
    {
        id = "Brittle",
        name = "Brittle",
        desc = "-10% max health",
        weight = CONFIG.W_DOWNSIDE,
        fx = {health = 0.9},
    },
    {
        id = "HeavyStep",
        name = "Heavy Step",
        desc = "-5% speed",
        weight = CONFIG.W_DOWNSIDE,
        fx = {speed = 0.95},
    },
}
u342.CLASH = {
    {"Highline", "Lowline"},
    {"Stoneblood", "Brittle"},
    {"Swiftborn", "HeavyStep"},
    {"Titanborn", "Lowline"},
    {"Titanborn", "Brittle"},
}
u342.GROUPS = {hair = {"PaleKin", "Silverhair", "Emberhair"}, skin = {"PaleKin", "Ashen", "Sunkissed"}}
local v6 = nil
local v7 = nil

for i, j in u342.GROUPS, v6, v7 do
    v1 = #j

    for k = 1, v1 do
        v5 = k + 1
        v3 = #j

        for n = v5, v3 do
            table.insert(
                u342.CLASH,
                {j[k], j[n]}
            )
        end
    end
end

u342.def = {}

for m, i5 in u342.LIST do
    u342.def[i5.id] = i5
end

u342.ICON_ATLAS = "rbxassetid://82656958708581"
u342.ICON_DOWNSIDE_TINT = Color3.fromRGB(150, 150, 156)
u342.DOWNSIDE = {Brittle = true, HeavyStep = true}
local u270 = {}

for i6, i7 in {
    "BruteStrength",
    "Stoneblood",
    "Swiftborn",
    "HardenedSkin",
    "Anchored",
    "MendersBlood",
    "Tireless",
    "Leaper",
    "Featherfall",
    "LeanMetabolism",
    "ThinAirLungs",
    "Ironclad",
    "QuickRecovery",
    "Steadfast",
    "LongStride",
    "Woodcutter",
    "Stonebreaker",
    "Bladeborn",
    "JavelinArm",
    "EagleDraw",
    "Quickfist",
    "Highline",
    "Lowline",
    "LongGrowth",
    "Titanborn",
    "PaleKin",
    "Starmarked",
    "Silverhair",
    "Emberhair",
    "Ashen",
    "Sunkissed",
    "Freckled",
    "Brittle",
    "HeavyStep",
} do
    u270[i7] = i6 - 1
end

local u285 = Vector2.new(64, 64)

function u342.icon(a1) -- Line: 184; upvalues: u270 (val), u342 (val), u285 (val); types: a1: string
    local v1 = u270[a1]

    if not v1 then
        for i, j in u342.LIST do
            if j.name == a1 then
                v1 = u270[j.id]
                break
            end
        end
    end

    if not v1 then
        return nil, nil
    end

    return (Vector2.new(v1 % 8 * 64, v1 // 8 * 64)), u285
end

local u330 = {}
local v8 = nil
local v9 = nil

for i8, i9 in u342.CLASH, v8, v9 do
    v2 = i9[1]
    v3 = i9[2]
    v4 = u330[v2] or {}
    u330[v2] = v4
    v4 = u330[v3] or {}
    u330[v3] = v4

    table.insert(u330[v2], v3)
    table.insert(u330[v3], v2)
end

function u342.clashes(a1, a2) -- Line: 211; upvalues: u330 (val); types: a1: table, a2: string
    local v1 = u330[a2]

    if not v1 then
        return false
    end

    for i, j in v1 do
        if a1[j] then
            return true
        end
    end

    return false
end

function u342.encode(a1) -- Line: 226; upvalues: u342 (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in u342.LIST, v3, v4 do
        v1 = a1[j.id]

        if v1 then
            table.insert(v2, if not (v1 > 1) then j.id else j.id .. "+")
        end
    end

    return table.concat(v2, ",")
end

function u342.decode(a1) -- Line: 237; upvalues: u342 (val), CONFIG (val)
    local v1, v2
    local v3 = {}

    if type(a1) ~= "string" then
        return v3
    end

    for i in string.gmatch(a1, "[^,]+") do
        v1, v2 = string.match(i, "^%s*(%w+)(%+?)%s*$")

        if v1 and u342.def[v1] then
            v3[v1] = if v2 ~= "+" then 1 else CONFIG.STACK
        end
    end

    return v3
end

local function statsOf(a1) -- Line: 252; upvalues: u342 (val), u411 (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        for k, n in u342.def[i].fx do
            if not u411[k] then
                v1 = v2[k] or 1
                v2[k] = v1 * (1 + (n - 1) * j)
            else
                v1 = v2[k] or 0
                v2[k] = v1 + n * j
            end
        end
    end

    return v2
end

local u308 = {}
local u309 = 0

local function statsFor(a1)
    -- Line: 268
    -- upvalues: u308 (ref), u309 (ref), statsOf (val), u342 (val)
    -- types: a1: string
    local v1 = u308[a1]

    if not v1 then
        if u309 > 500 then
            u308 = {}
            u309 = 0
        end

        v1 = statsOf(u342.decode(a1))
        u308[a1] = v1
        u309 = u309 + 1
    end

    return v1
end

function u342.mult(a1, a2)
    -- Line: 282
    -- upvalues: u308 (ref), u309 (ref), statsOf (val), u342 (val), u411 (val), SpinTraits (val)
    -- types: a1: userdata?, a2: string
    local v1, v2
    local Attribute = a1 and a1:GetAttribute("Traits")

    if type(Attribute) ~= "string" or Attribute == "" then
        v1 = nil
    else
        v2 = u308[Attribute]

        if not v2 then
            if u309 > 500 then
                u308 = {}
                u309 = 0
            end

            v2 = statsOf(u342.decode(Attribute))
            u308[Attribute] = v2
            u309 = u309 + 1
        end

        v1 = v2[a2]
    end

    local v3 = v1 or (if not u411[a2] then 1 else 0)
    local Attribute_2 = a1 and a1:GetAttribute("SpinTraits")

    if type(Attribute_2) == "string" and Attribute_2 ~= "" then
        v2 = SpinTraits.mult(a1, Attribute_2, a2)

        if v2 then
            if u411[a2] then
                return v3 + v2
            end

            return v3 * v2
        end
    end

    return v3
end

function u342.ofSet(a1, a2) -- Line: 297; upvalues: statsOf (val), u411 (val); types: a1: table, a2: string
    local v1 = statsOf(a1)[a2]

    if not v1 then
        if u411[a2] then
            return 0
        end

        v1 = 1
    end

    return v1
end

function u342.has(a1, a2) -- Line: 301; upvalues: u342 (val); types: a1: userdata?, a2: string
    local Attribute = a1 and a1:GetAttribute("Traits")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = u342.decode(Attribute)[a2] ~= nil
    end

    return v1
end

local function pickCount(a1) -- Line: 307; upvalues: CONFIG (val); types: a1: userdata
    local v1 = a1:NextNumber()
    local v2 = 0

    for i, j in CONFIG.COUNT do
        v2 = v2 + j.p

        if v1 < v2 then
            return j.n
        end
    end

    return CONFIG.COUNT[#CONFIG.COUNT].n
end

local function pickOne(a1, a2, a3)
    -- Line: 319
    -- upvalues: u342 (val), CONFIG (val)
    -- types: a1: table, a2: table, a3: userdata
    local v1 = 0
    local v2 = {}
    local LIST = u342.LIST
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a3, a2, a1

    for i, j in LIST, v3, v4 do
        if 0 < j.weight and not v6[j.id] and (v7[j.id] or 0) < CONFIG.STACK then
            if v7[j.id] or not u342.clashes(v7, j.id) then
                table.insert(v2, j)

                v1 = v1 + j.weight
            end
        end
    end

    if v1 <= 0 then
        return nil
    end

    local v8 = v5:NextNumber() * v1

    for k, n in v2 do
        v8 = v8 - n.weight

        if v8 < 0 then
            return n.id
        end
    end

    return v2[#v2].id
end

function u342.roll(a1, a2, a3)
    -- Line: 343
    -- upvalues: u342 (val), CONFIG (val), pickCount (val), pickOne (val)
    -- types: a1: table?, a2: boolean, a3: userdata
    local v1, v2, v3
    local v4 = {}
    local v5 = a1 or {}
    local v6 = {}

    for i, j in u342.LIST do
        if v5[j.id] then
            table.insert(v6, j.id)
        end
    end

    local v7 = a3

    for k = 1, (math.min(CONFIG.INHERIT, #v6)) do
        v3 = table.remove(v6, v7:NextInteger(1, #v6))

        if not u342.clashes(v4, v3) then
            v4[v3] = (math.min(v5[v3], CONFIG.STACK))
        end
    end

    v6 = (pickCount(v7)) + (if not v1 then 0 else CONFIG.HARSH_EXTRA)
    v5 = {}
    local v8 = {}

    for n = 1, v6 do
        v2 = pickOne(v4, v5, v7)

        if not v2 then
            break
        end

        v5[v2] = true
        v4[v2] = if not v4[v2] then 1 else CONFIG.STACK

        table.insert(v8, v2)
    end

    return v4, v8
end

function u342.names(a1) -- Line: 374; upvalues: u342 (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in u342.LIST, v3, v4 do
        v1 = a1[j.id]

        if v1 then
            table.insert(v2, if not (v1 > 1) then j.name else j.name .. " x" .. v1)
        end
    end

    return v2
end

return u342