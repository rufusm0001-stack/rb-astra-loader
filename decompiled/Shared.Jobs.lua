-- Script path: game:GetService("ReplicatedStorage").Shared.Jobs
-- Decompile time: 0.94 ms

local AdminAccess = require(script.Parent.AdminAccess)
local u5 = {
    DEFAULT = "Harvester",
    SWITCH_GAP = 180,
    ORDER = {"Harvester", "Engineer", "Farmer", "Hunter", "Tailor", "Warrior", "Barber", "BountyHunter"},
}

local function rgb(a1, a2, a3) -- Line: 27; types: a1: number, a2: number, a3: number
    return Color3.fromRGB(a1, a2, a3)
end

u5.def = {
    Harvester = {
        name = "Harvester",
        desc = "Where everyone starts. Gather wood, stone and food, carry and haul, add materials and craft the basic tools.",
        color = Color3.fromRGB(236, 196, 84),
    },
    Engineer = {
        name = "Engineer",
        desc = "Puts down the building plans: homes, stations, walls, gates, towers, the well and the wagon.",
        color = Color3.fromRGB(110, 172, 245),
    },
    Farmer = {
        name = "Farmer",
        desc = "Lays farm plots, and is the only one who can plant and harvest them. Anyone can water.",
        color = Color3.fromRGB(126, 204, 96),
    },
    Hunter = {
        name = "Hunter",
        desc = "The only one who gets hides and bones from animals. Works the tanning racks and builds the Hunter Lodge.",
        color = Color3.fromRGB(240, 146, 64),
    },
    Tailor = {
        name = "Tailor",
        desc = "Works the loom, weaving fiber into cloth, and sews tunics. Builds the looms.",
        color = Color3.fromRGB(238, 132, 186),
    },
    Warrior = {
        name = "Warrior",
        desc = "Crafts weapons and armour. Whatever you already own stays yours if you switch jobs.",
        color = Color3.fromRGB(230, 84, 72),
    },
    Barber = {
        name = "Barber",
        desc = "Cuts hair at a Barber Shop. Barber Shops come with Stage 2.",
        color = Color3.fromRGB(176, 124, 236),
    },
    BountyHunter = {
        name = "Bounty Hunter",
        desc = "Takes bounties on the most wanted players at a Bounty Post (Stage 3), and makes the Shade Suit and the Tracker Band.",
        color = Color3.fromRGB(206, 206, 212),
    },
}

for i, j in u5.def do
    j.key = i
end

function u5.of(a1) -- Line: 54; upvalues: u5 (val); types: a1: userdata
    local Attribute = a1:GetAttribute("Job")

    if type(Attribute) == "string" and u5.def[Attribute] then
        return Attribute
    end

    return u5.DEFAULT
end

function u5.has(a1, a2) -- Line: 61; upvalues: u5 (val), AdminAccess (val); types: a1: userdata, a2: string
    local v1 = true

    if u5.of(a1) ~= a2 then
        v1 = false

        if a1:GetAttribute("AnyJob") == true then
            v1 = AdminAccess.is(a1)
        end
    end

    return v1
end

function u5.a(a1) -- Line: 66; upvalues: u5 (val); types: a1: string
    local name
    return (if not string.find(if not u5.def[a1] then a1 else u5.def[a1].name, "^[AEIOU]") then
        "a "
    else
        "an ")
        .. name
end

return u5