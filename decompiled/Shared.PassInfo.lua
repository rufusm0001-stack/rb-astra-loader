-- Script path: game:GetService("ReplicatedStorage").Shared.PassInfo
-- Decompile time: 1.86 ms

local u0 = {
    LIST = {
        {
            key = "FounderPack",
            id = 2129236834,
            gift = 3748282254,
            name = "Founder Pack",
            desc = "Half Hunger, Strong Back, 2x Growth, Founder title.",
            gives = {"SlowHunger", "StrongBack", "FastGrower"},
        },
        {
            key = "MasterBuilder",
            id = 2132534703,
            gift = 3748282279,
            name = "Master Builder",
            desc = "Buildings, upgrades and ships cost half the materials.",
        },
        {
            key = "Customize",
            id = 2132178068,
            gift = 3749482162,
            name = "Customize",
            desc = "Pick your own face, hair, skin, clothes and first name.",
        },
        {
            key = "BigBag",
            id = 2132258704,
            gift = 3748282194,
            name = "Big Bag",
            card = "2x Materials",
            desc = "Big Bag: hold twice the sticks, stone, ore, fiber and seeds.",
        },
        {
            key = "FastHands",
            id = 2129604839,
            gift = 3748282216,
            name = "Fast Hands",
            desc = "Chop and mine 1.5x faster.",
        },
        {
            key = "StrongBack",
            id = 2129784818,
            gift = 3748282152,
            name = "Strong Back",
            desc = "Carry 4 logs or big stones at once, not 2.",
        },
        {
            key = "FastGrower",
            id = 2129320826,
            gift = 3748282171,
            name = "Fast Grower",
            card = "2x Growth",
            desc = "Fast Grower: grow up twice as fast. Switch it off any time.",
        },
        {
            key = "DoubleMutation",
            id = 2129904809,
            gift = 3749745742,
            name = "2x Mutation",
            desc = "Born a mutant twice as often: 1%, not 0.5%. Harsh worlds: 2%.",
        },
        {
            key = "VIP",
            id = 2132726646,
            gift = 3748282234,
            name = "VIP",
            desc = "Gold name, VIP title, chat tag, any chat color.",
        },
        {
            key = "SlowHunger",
            id = 2132012837,
            gift = 3748282091,
            name = "Slow Hunger",
            card = "Half Hunger",
            desc = "Slow Hunger: get hungry half as fast, so food lasts twice as long.",
        },
    },
    SLOTS = {
        {
            key = "SaveSlotTwo",
            id = 2129433053,
            gift = 0,
            slot = 2,
            name = "Save Slot 2",
            desc = "A second slot for a saved build. Yours for good.",
        },
        {
            key = "SaveSlotThree",
            id = 2129625124,
            gift = 0,
            slot = 3,
            name = "Save Slot 3",
            desc = "A third slot for a saved build. Yours for good.",
        },
    },
    HUNGER = 0.5,
    CARRY = 4,
    BAG = 2,
    HANDS = 0.5,
    BUILD = 0.5,
    MUTATION = 2,
}
u0.VIP_COLOR = Color3.fromRGB(255, 214, 92)
u0.CREATORS = {
    [4687356574] = true,
    [3735967447] = true,
    [1805809179] = true,
    [186348274] = true,
    [1790631271] = true,
}
u0.OWNER = 9867055627
u0.byKey = {}
u0.byId = {}
u0.byGift = {}

for i, j in u0.LIST do
    u0.byKey[j.key] = j
    u0.byId[j.id] = j

    if 0 < j.gift then
        u0.byGift[j.gift] = j
    end
end

u0.ALL = table.clone(u0.LIST)

for k, n in u0.SLOTS do
    u0.byKey[n.key] = n
    u0.byId[n.id] = n

    table.insert(u0.ALL, n)
end

function u0.covers(a1, a2) -- Line: 94; upvalues: u0 (val); types: a1: table, a2: string
    if a1[a2] then
        return true
    end

    for i, j in u0.LIST do
        if j.gives and a1[j.key] and table.find(j.gives, a2) then
            return true
        end
    end

    return false
end

function u0.cost(a1, a2) -- Line: 109; upvalues: u0 (val); types: a1: table, a2: boolean?
    local v1

    if not a2 then
        return a1
    end

    local v2 = {}

    for i, j in a1 do
        v1 = {j[1], (math.max(1, (math.ceil(j[2] * u0.BUILD))))}
        v2[i] = v1
    end

    return v2
end

function u0.halve(a1, a2) -- Line: 123; upvalues: u0 (val); types: a1: table, a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a2, v4, v5 do
        v1 = i
        v2 = j

        if type(j) == "table" then
            v1 = j[1]
            v2 = j[2]
        end

        v3 = math.max(0, v2 - (v6[v1] or 0))
        v6[v1] = (math.max(0, (math.max(1, (math.ceil(v2 * u0.BUILD)))) - v3))
    end

    for k, n in v6 do
        if n > 0 then
            return false
        end
    end

    return true
end

function u0.decode(a1) -- Line: 140; upvalues: u0 (val)
    local v1 = {}

    if type(a1) == "string" then
        for i in string.gmatch(a1, "%a+") do
            if u0.byKey[i] then
                v1[i] = true
            end
        end
    end

    return v1
end

function u0.owns(a1, a2) -- Line: 153; upvalues: u0 (val); types: a1: userdata, a2: string
    return u0.covers(u0.decode(a1:GetAttribute("Passes")), a2)
end

return u0