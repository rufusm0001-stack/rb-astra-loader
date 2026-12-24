-- Script path: game:GetService("ReplicatedStorage").Shared.PlanetNodes
-- Decompile time: 31.44 ms

local Parent = script.Parent
require(Parent:WaitForChild("Planet"))

local PlanetShape = require(Parent:WaitForChild("PlanetShape"))
local u14 = {
    GRID = 3,
    SPAWN_CLEAR = 90,
    RESPAWN = 120,
    HEAL = 30,
    halls = {},
}
u14.hallLo = Vector3.new(-28, -40, -28)
u14.hallHi = Vector3.new(28, 60, 22)
u14.hallCoreLo = u14.hallLo
u14.hallCoreHi = u14.hallHi
u14.ROOM_TOP = 6
u14.structures = {}

function u14.inHall(a1, a2, a3) -- Line: 56; upvalues: u14 (val); types: a1: number, a2: vector, a3: number?
    local v1 = u14.halls[a1]

    if v1 then
        local X, Z, v2
        local hallLo = u14.hallLo
        local hallHi = u14.hallHi
        local v3 = a3 or 0

        for i, j in v1 do
            v2 = j:PointToObjectSpace(a2)
            X = v2.X

            if hallLo.X - v3 < X and v2.X < hallHi.X + v3 then
                Z = v2.Z

                if hallLo.Z - v3 < Z
                    and v2.Z < hallHi.Z + v3
                    and hallLo.Y < v2.Y
                    and v2.Y < hallHi.Y then
                    return true
                end
            end
        end
    end

    v1 = u14.structures[a1]

    if v1 then
        local X_2, Z_2, v4
        local v5 = math.min(a3 or 0, 1)

        for k, n in v1 do
            v4 = n.cf:PointToObjectSpace(a2)
            X_2 = v4.X

            if n.lo.X - v5 < X_2 and v4.X < n.hi.X + v5 then
                Z_2 = v4.Z

                if n.lo.Z - v5 < Z_2
                    and v4.Z < n.hi.Z + v5
                    and (math.abs(v4.Y)) < 30 then
                    return true
                end
            end
        end
    end

    return false
end

function u14.roomAt(a1, a2) -- Line: 83; upvalues: u14 (val); types: a1: vector, a2: userdata?
    local X, Y, Y_2, Z, floor, inside, top, v1, v2, v3
    local structures = u14.structures
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for i, j in structures, v4, v5 do
        v2 = nil
        v3 = nil

        for k, n in j, v2, v3 do
            inside = n.inside

            if inside and n.cf ~= v7 then
                v1 = n.cf:PointToObjectSpace(v6)
                X = v1.X

                if inside.lo.X - 0.4 < X and v1.X < inside.hi.X + 0.4 then
                    Z = v1.Z

                    if inside.lo.Z - 0.4 < Z and v1.Z < inside.hi.Z + 0.4 then
                        Y = v1.Y

                        if inside.floor - 3 < Y then
                            Y_2 = v1.Y
                            floor = inside.floor
                            top = inside.top or u14.ROOM_TOP

                            if Y_2 < floor + top then
                                return n
                            end
                        end
                    end
                end
            end
        end
    end

    return nil
end

function u14.canReach(a1, a2, a3) -- Line: 101; upvalues: u14 (val); types: a1: vector, a2: vector, a3: userdata?
    local v1 = u14.roomAt(a2, a3)
    local v2 = true

    if v1 ~= nil then
        v2 = u14.roomAt(a1) == v1
    end

    return v2
end

local function rectsMeet(a1, a2, a3, a4, a5, a6)
    -- Line: 108
    -- types: a1: userdata, a2: vector, a3: vector, a4: userdata, a5: vector, a6: vector
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

    if 30 < (math.abs((a1:PointToObjectSpace(a4.Position)).Y)) then
        return false
    end

    local v12, v13, v14, v15, v16, v17 = a1, a2, a3, a4, a5, a6

    for i = 1, 2 do
        v11 = v12
        v1 = v13
        v2 = v14
        v3 = v15
        v4 = v16
        v5 = v17

        if i == 2 then
            v11 = v15
            v1 = v16
            v2 = v17
            v3 = v12
            v4 = v13
            v5 = v14
        end

        v6 = (1 / 0)
        v7 = (-1 / 0)
        v8 = (1 / 0)
        v9 = (-1 / 0)

        for j, k in {
            Vector3.new(v4.X, 0, v4.Z),
            Vector3.new(v5.X, 0, v4.Z),
            Vector3.new(v4.X, 0, v5.Z),
            (Vector3.new(v5.X, 0, v5.Z)),
        } do
            v10 = v11:PointToObjectSpace(v3 * k)
            v6 = math.min(v6, v10.X)
            v7 = math.max(v7, v10.X)
            v8 = math.min(v8, v10.Z)
            v9 = math.max(v9, v10.Z)
        end

        if not (v7 <= v1.X + 0.15)
            and not (v2.X - 0.15 <= v6)
            and not (v9 <= v1.Z + 0.15)
            and not (v2.Z - 0.15 <= v8) then
            continue
        end

        return false
    end

    return true
end

function u14.overlaps(a1, a2, a3, a4, a5, a6)
    -- Line: 132
    -- upvalues: u14 (val), rectsMeet (val)
    -- types: a1: number, a2: userdata, a3: vector, a4: vector, a5: boolean?, a6: table?
    local v1 = u14.halls[a1]

    if v1 then
        local hallCoreHi, hallCoreLo
        local v2 = nil
        local v3 = nil
        local v4 = a5

        for i, j in v1, v2, v3 do
            hallCoreLo = if not v4 then u14.hallLo else u14.hallCoreLo
            hallCoreHi = if not v4 then u14.hallHi else u14.hallCoreHi

            if rectsMeet(a2, a3, a4, j, hallCoreLo, hallCoreHi) then
                return "hall"
            end
        end
    end

    v1 = u14.structures[a1]

    if v1 then
        for k, n in v1 do
            if n ~= a6 and rectsMeet(a2, a3, a4, n.cf, n.lo, n.hi) then
                return "building"
            end
        end
    end

    return nil
end

u14.MINE = {crystal = 2}
u14.MINE_VARIANT = {steel = 3}
u14.MINE_TOOL = {[2] = "an Iron Pickaxe", [3] = "a Crystal Pickaxe"}

function u14.mineNeed(a1) -- Line: 189; upvalues: u14 (val); types: a1: table
    return u14.MINE_VARIANT[a1.variant] or u14.MINE[a1.kind]
end

u14.ORE_ITEM = {iron = "IronOre", copper = "CopperOre", steel = "SteelOre"}
u14.Kinds = {
    tree = {hp = 190, crack = true, reach = 3},
    rock = {hp = 200, crack = true, reach = 9},
    ore = {hp = 240, crack = true, reach = 9},
    fiber = {hp = 10, crack = false, reach = 5.5},
    food = {hp = 10, crack = false, reach = 4},
    crop = {hp = 10, crack = false, reach = 5.5},
    crystal = {hp = 280, crack = true, reach = 3.2},
}
u14.PATCH = {fiber = true, crop = true}
u14.CROPS = {
    carrots = {item = "Carrot", seeds = "CarrotSeeds", name = "Carrots"},
    corn = {item = "Corn", seeds = "CornSeeds", name = "Corn"},
    duskbulb = {item = "Duskbulb", seeds = "DuskbulbSeeds", name = "Duskbulb"},
}
u14.SEEDS_MIN = 1
u14.SEEDS_MAX = 2
u14.BAG_CAP = {
    Fiber = 10,
    Stick = 10,
    Stone = 10,
    IronOre = 5,
    SteelOre = 5,
    CarrotSeeds = 3,
    CornSeeds = 3,
    DuskbulbSeeds = 3,
}
u14.POUCH_SEEDS = 100
u14.Items = {
    Log = {
        name = "Log",
        carry = true,
        size = Vector3.new(1.7000000476837158, 1.7000000476837158, 6.5),
        material = Enum.Material.Wood,
    },
    BigStone = {
        name = "Big Stone",
        carry = true,
        size = Vector3.new(2.5999999046325684, 2.200000047683716, 2.799999952316284),
        material = Enum.Material.Slate,
    },
    Stick = {
        name = "Stick",
        carry = false,
        size = Vector3.new(0.3499999940395355, 0.3499999940395355, 3.200000047683716),
        material = Enum.Material.Wood,
    },
    Sapling = {
        name = "Sapling",
        carry = false,
        size = Vector3.new(1.2999999523162842, 1.2999999523162842, 1.2999999523162842),
        shape = "ball",
        material = Enum.Material.Grass,
    },
    Stone = {
        name = "Stone",
        carry = false,
        size = Vector3.new(0.8999999761581421, 0.699999988079071, 1),
        material = Enum.Material.Slate,
    },
    IronOre = {
        name = "Iron Ore",
        carry = false,
        size = Vector3.new(1.100000023841858, 0.8999999761581421, 1.100000023841858),
        color = Color3.fromRGB(150, 92, 72),
        material = Enum.Material.CorrodedMetal,
    },
    CopperOre = {
        name = "Copper Ore",
        carry = false,
        size = Vector3.new(1.100000023841858, 0.8999999761581421, 1.100000023841858),
        color = Color3.fromRGB(214, 124, 64),
        material = Enum.Material.Metal,
    },
    SteelOre = {
        name = "Starmetal Ore",
        carry = false,
        size = Vector3.new(1.100000023841858, 0.8999999761581421, 1.100000023841858),
        color = Color3.fromRGB(84, 96, 116),
        material = Enum.Material.Metal,
    },
    Fiber = {
        name = "Fiber",
        carry = false,
        size = Vector3.new(0.5, 0.5, 2.200000047683716),
        material = Enum.Material.Grass,
    },
    Berries = {
        name = "Berries",
        carry = false,
        size = Vector3.new(0.800000011920929, 0.800000011920929, 0.800000011920929),
        shape = "ball",
        food = 5,
        dries = true,
        seed = true,
        material = Enum.Material.SmoothPlastic,
    },
    Mushroom = {
        name = "Mushroom",
        carry = false,
        size = Vector3.new(0.8999999761581421, 0.800000011920929, 0.8999999761581421),
        shape = "ball",
        food = 5,
        cooks = "RoastedMushroom",
        dries = true,
        seed = true,
        material = Enum.Material.SmoothPlastic,
    },
    Grubs = {
        name = "Grubs",
        carry = false,
        size = Vector3.new(0.6000000238418579, 0.6000000238418579, 1.2000000476837158),
        shape = "ball",
        food = 4,
        cooks = "RoastedGrubs",
        dries = true,
        color = Color3.fromRGB(236, 222, 170),
        material = Enum.Material.SmoothPlastic,
    },
    RoastedMushroom = {
        name = "Roasted Mushroom",
        carry = false,
        size = Vector3.new(0.8999999761581421, 0.699999988079071, 0.8999999761581421),
        shape = "ball",
        food = 15,
        color = Color3.fromRGB(128, 82, 50),
        material = Enum.Material.SmoothPlastic,
    },
    RoastedGrubs = {
        name = "Roasted Grubs",
        carry = false,
        size = Vector3.new(0.6000000238418579, 0.6000000238418579, 1.2000000476837158),
        shape = "ball",
        food = 15,
        color = Color3.fromRGB(176, 118, 58),
        material = Enum.Material.SmoothPlastic,
    },
    TrailFood = {
        name = "Trail Food",
        carry = false,
        size = Vector3.new(0.8999999761581421, 0.3499999940395355, 0.699999988079071),
        food = 20,
        color = Color3.fromRGB(112, 64, 46),
        material = Enum.Material.Fabric,
    },
    DriedBerries = {
        name = "Dried Berries",
        carry = false,
        size = Vector3.new(0.699999988079071, 0.699999988079071, 0.699999988079071),
        shape = "ball",
        food = 7.5,
        color = Color3.fromRGB(110, 40, 58),
        material = Enum.Material.SmoothPlastic,
    },
    DriedMushroom = {
        name = "Dried Mushroom",
        carry = false,
        size = Vector3.new(0.800000011920929, 0.6499999761581421, 0.800000011920929),
        shape = "ball",
        food = 7.5,
        color = Color3.fromRGB(122, 92, 70),
        material = Enum.Material.SmoothPlastic,
    },
    DriedGrubs = {
        name = "Dried Grubs",
        carry = false,
        size = Vector3.new(0.5, 0.5, 1),
        shape = "ball",
        food = 6,
        color = Color3.fromRGB(150, 110, 70),
        material = Enum.Material.SmoothPlastic,
    },
    Carrot = {
        name = "Carrot",
        carry = false,
        size = Vector3.new(0.5, 0.5, 1.5),
        food = 6,
        color = Color3.fromRGB(232, 120, 42),
        material = Enum.Material.SmoothPlastic,
    },
    Corn = {
        name = "Corn",
        carry = false,
        size = Vector3.new(0.699999988079071, 0.699999988079071, 1.600000023841858),
        food = 8,
        color = Color3.fromRGB(240, 200, 72),
        material = Enum.Material.SmoothPlastic,
    },
    Duskbulb = {
        name = "Duskbulb",
        carry = false,
        size = Vector3.new(1, 0.8999999761581421, 1),
        food = 7,
        color = Color3.fromRGB(118, 92, 140),
        material = Enum.Material.SmoothPlastic,
    },
    CarrotSeeds = {
        name = "Carrot Seeds",
        carry = false,
        size = Vector3.new(0.699999988079071, 0.30000001192092896, 0.699999988079071),
        seed = true,
        grows = "Carrot",
        color = Color3.fromRGB(168, 128, 84),
        material = Enum.Material.SmoothPlastic,
    },
    CornSeeds = {
        name = "Corn Seeds",
        carry = false,
        size = Vector3.new(0.699999988079071, 0.30000001192092896, 0.699999988079071),
        seed = true,
        grows = "Corn",
        color = Color3.fromRGB(236, 190, 70),
        material = Enum.Material.SmoothPlastic,
    },
    DuskbulbSeeds = {
        name = "Duskbulb Seeds",
        carry = false,
        size = Vector3.new(0.699999988079071, 0.30000001192092896, 0.699999988079071),
        seed = true,
        grows = "Duskbulb",
        color = Color3.fromRGB(86, 72, 108),
        material = Enum.Material.SmoothPlastic,
    },
    Meat = {
        name = "Raw Meat",
        carry = false,
        size = Vector3.new(1.5, 0.6200000047683716, 0.75),
        food = 5,
        cooks = "CookedMeat",
        dries = true,
        color = Color3.fromRGB(186, 62, 58),
        material = Enum.Material.Plastic,
    },
    CookedMeat = {
        name = "Cooked Meat",
        carry = false,
        size = Vector3.new(1.350000023841858, 0.5600000023841858, 0.6800000071525574),
        food = 18,
        color = Color3.fromRGB(128, 74, 44),
        material = Enum.Material.Plastic,
    },
    DriedMeat = {
        name = "Dried Meat",
        carry = false,
        size = Vector3.new(1.2999999523162842, 0.5, 0.6499999761581421),
        food = 7.5,
        color = Color3.fromRGB(104, 50, 40),
        material = Enum.Material.Plastic,
    },
    Hide = {
        name = "Hide",
        carry = false,
        size = Vector3.new(1.0499999523162842, 0.36000001430511475, 0.8199999928474426),
        color = Color3.fromRGB(196, 160, 120),
        material = Enum.Material.Fabric,
    },
    Leather = {
        name = "Leather",
        carry = false,
        size = Vector3.new(0.949999988079071, 0.25999999046325684, 0.7200000286102295),
        color = Color3.fromRGB(132, 86, 52),
        material = Enum.Material.Plastic,
    },
    Bone = {
        name = "Bone",
        carry = false,
        size = Vector3.new(1.25, 0.23999999463558197, 0.30000001192092896),
        color = Color3.fromRGB(226, 214, 186),
        material = Enum.Material.Plastic,
    },
    Skull = {
        name = "Skull",
        carry = false,
        size = Vector3.new(0.75, 0.6000000238418579, 0.8500000238418579),
        color = Color3.fromRGB(226, 214, 186),
        material = Enum.Material.Plastic,
    },
}
u14.ORE_COLORS = {
    iron = u14.Items.IronOre.color,
    copper = u14.Items.CopperOre.color,
    steel = u14.Items.SteelOre.color,
}

function u14.berryColor(a1) -- Line: 272
    return Color3.fromHSV(((if not (#a1.bush > 0) then 0.35 else a1.bush[1]:ToHSV()) + 0.5) % 1, 0.75, 0.85)
end

function u14.capColor(a1) -- Line: 278
    return (if not (#a1.leaves > 0) then a1.trunk else a1.leaves[1]):Lerp(Color3.new(1, 1, 1), 0.15)
end

function u14.itemColor(a1, a2) -- Line: 284; upvalues: u14 (val); types: a1: string
    local v1 = u14.Items[a1]

    if v1 and v1.color then
        return v1.color
    end

    if a1 ~= "Log" and a1 ~= "Stick" then
        if a1 ~= "Stone" and a1 ~= "BigStone" then
            if a1 == "Sapling" then
                if #a2.leaves > 0 then
                    return a2.leaves[1]
                end

                return (a2.trunk:Lerp(Color3.new(0.4, 0.6, 0.3), 0.5))
            end

            if a1 == "Fiber" then
                if #a2.bush > 0 then
                    return (a2.bush[1]:Lerp(Color3.fromRGB(220, 210, 120), 0.3))
                end

                return (a2.dirt:Lerp(a2.rock, 0.4))
            end

            if a1 == "Berries" then
                return u14.berryColor(a2)
            end

            if a1 == "Mushroom" then
                return u14.capColor(a2)
            end

            return Color3.new(0.6, 0.6, 0.6)
        end

        return a2.rock
    end

    return a2.trunk
end

function u14.idOf(a1, a2, a3, a4, a5) -- Line: 306; types: a1: number, a2: number, a3: number, a4: number, a5: number
    return a1 * 1000000000 + a2 * 100000000 + a3 * 100000 + a4 * 10 + a5
end

function u14.unpack(a1) -- Line: 310; types: a1: number
    local v1 = a1 // 1000000000
    local v2 = a1 - v1 * 1000000000
    local v3 = v2 // 100000000
    v2 = v2 - v3 * 100000000
    local v4 = v2 // 100000
    v2 = v2 - v4 * 100000
    local v5 = v2 // 10

    return v1, v3, v4, v5, v2 - v5 * 10
end

local function baseAt(a1, a2, a3, a4) -- Line: 325; types: a2: vector, a3: number, a4: number
    local Unit = (if not ((math.abs(a2.Y)) < 0.9) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)):Cross(a2).Unit
    return CFrame.fromMatrix(a1.center + a2 * (a1.radius + a3), Unit * math.cos(a4) - (Unit:Cross(a2)) * math.sin(a4), a2)
end

u14.baseAt = baseAt

function u14.fromSpawn(a1, a2) -- Line: 333; types: a2: vector
    return (math.acos((math.clamp(a2:Dot(a1.spawn), -1, 1)))) * a1.radius
end

local function grove(a1, a2) -- Line: 338; types: a2: vector
    local v1 = a2 * a1.planet.radius + a1.cfg.offset
    return (math.clamp(0.35 + math.noise(v1.X / 650 + 101, v1.Y / 650, v1.Z / 650) * 2.4, 0.1, 2.2))
end

local function has(a1, a2) -- Line: 343; types: a1: table, a2: string
    return table.find(a1, a2) ~= nil
end

local function edgeShift(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 358
    -- upvalues: PlanetShape (val)
    -- types: a2: number, a3: number, a4: number, a5: number, a6: boolean, a7: number, a8: number
    local v1
    local CELL = PlanetShape.CELL

    if (if not (a3 - a4 < a8) then if not (a4 + CELL - a3 < a8) then 0 else 1 else -1) == 0 then
        return 0
    end

    local v2 = if not a6 then a4 + v1 * CELL else a5

    if (math.abs((a1:cellTop(a2, if not a6 then a5 else a4 + v1 * CELL, v2, CELL)) - a7))
        <= PlanetShape.HILL_STEP then
        return 0
    end

    if v1 < 0 then
        return a4 + a8 - a3
    end

    return a4 + CELL - a8 - a3
end

local u256 = setmetatable(
    {},
    {__mode = "k"}
)

local function steelChance(a1) -- Line: 376; upvalues: u256 (val)
    local v1, v2, v3
    local v4 = u256[a1]

    if v4 then
        return v4
    end

    v4 = 0

    for i = 1, 300 do
        v1 = 1 - (i - 0.5) * 2 / 300
        v2 = math.sqrt(1 - v1 * v1)
        v3 = i * 2.399963

        if not a1:wet((a1:cell((Vector3.new(math.cos(v3) * v2, v1, (math.sin(v3)) * v2))))) then
            v4 = v4 + 1
        end
    end

    v4 = math.clamp(0.6 / (math.max(0.1, (math.round(v4 / 300 * 10)) / 10)), 1, 5)
        * 0.006
    u256[a1] = v4

    return v4
end

local function grow(a1, a2, a3, a4, a5, a6)
    -- Line: 397
    -- upvalues: u14 (val), PlanetShape (val), steelChance (val), edgeShift (val), baseAt (val)
    -- types: a2: number, a3: number, a4: number, a5: table?, a6: table?
    local CELL, GRID, biome, cfg, planet, rockDensity, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36,
        v37, v38, v39, v40, v41, v42
    local dispatch = 0

    while true do
        if dispatch < 11 then
            if dispatch < 5 then
                if dispatch < 2 then
                    if dispatch < 1 then
                        v42 = {}
                        cfg = a1.cfg
                        biome = cfg.biome
                        planet = a1.planet
                        GRID = u14.GRID
                        v3 = Random.new((cfg.seed * 7919 + a2 * 1000003 + a3 * 1009 + a4) % 2147483647)
                        dispatch = if #biome.trees > 0 then 2 else 1
                    else
                        v4 = false
                        dispatch = 3
                    end
                elseif dispatch < 3 then
                    v4 = true
                    dispatch = 3
                elseif dispatch < 4 then
                    dispatch = if #biome.leaves == 0 then 5 else 4
                else
                    v5 = false
                    dispatch = 6
                end
            elseif dispatch < 8 then
                if dispatch < 6 then
                    v5 = true
                    dispatch = 6
                elseif dispatch < 7 then
                    v6 = v5
                    dispatch = if v6 then 11 else 7
                else
                    v6 = true
                    dispatch = if biome.harsh == true then 11 else 8
                end
            elseif dispatch < 9 then
                dispatch = if planet.kind == "deadly" then 10 else 9
            else
                v6 = not (dispatch < 10)
                dispatch = 11
            end
        elseif dispatch < 16 then
            if dispatch < 13 then
                if dispatch < 12 then
                    v9 = (PlanetShape.dirOf(a2, a3 + 0.5, a4 + 0.5, planet.n))
                        * a1.planet.radius
                        + a1.cfg.offset
                    v7 = math.clamp(0.35 + math.noise(v9.X / 650 + 101, v9.Y / 650, v9.Z / 650) * 2.4, 0.1, 2.2)
                    dispatch = if not (0 < cfg.crystalDensity) then 13 else 12
                else
                    v8 = 0
                    dispatch = 14
                end
            elseif dispatch < 14 then
                v8 = 0.0017
                dispatch = 14
            elseif dispatch < 15 then
                dispatch = if planet.kind == "home" then 16 else 15
            else
                v9 = steelChance(a1)
                dispatch = 17
            end
        elseif dispatch < 19 then
            if dispatch < 17 then
                v9 = 0
                dispatch = 17
            elseif dispatch < 18 then
                dispatch = if not v4 then 19 else 18
            else
                v16 = cfg.treeDensity * v7
                dispatch = 20
            end
        elseif dispatch < 20 then
            v16 = 0
            dispatch = 20
        else
            if not (dispatch < 125) then
                return v42
            end

            v10 = v16 + cfg.bushDensity * 0.7 + 0.03 + 0.035 + cfg.crystalDensity
                + cfg.rockDensity * 1.25
                + 0.021
                + 0.02
                + v8
                + v9
            CELL = PlanetShape.CELL
            v12 = 4 * planet.n / (planet.radius * 3.141592653589793 / 2)
            v13 = PlanetShape.near()
            v14 = GRID - 1
            local dispatchExit = nil
            v1, v2, v11, v19, v30, v40 = a1, a2, a3, a4, a5, a6

            for k = 0, v14 do
                local dispatch2 = 21

                while true do
                    v15 = GRID - 1
                    local dispatchExit2 = nil

                    for n = 0, v15 do
                        local dispatch3 = 22

                        while true do
                            if dispatch3 < 72 then
                                if dispatch3 < 47 then
                                    if dispatch3 < 34 then
                                        if dispatch3 < 28 then
                                            if dispatch3 < 25 then
                                                if dispatch3 < 23 then
                                                    v17 = v3:NextNumber()
                                                    v18 = v3:NextNumber(0.15, 0.85)
                                                    v20 = v3:NextNumber(0.15, 0.85)
                                                    v21 = v3:NextNumber(0, 6.283185307179586)
                                                    v22 = v3:NextNumber(0.85, 1.3)
                                                    v23 = v3:NextInteger(1, 1073741823)
                                                    v24 = v3:NextNumber()
                                                    v25 = u14.idOf(planet.id, v2, v11, v19, k * GRID + n)
                                                    dispatch3 = if not (v10 <= v17) then 26 else 23
                                                elseif dispatch3 < 24 then
                                                    dispatch3 = if v40 then 26 else 24
                                                elseif not v30 then
                                                    break
                                                else
                                                    dispatch3 = 25
                                                end
                                            elseif dispatch3 < 26 then
                                                if not v30[v25] then
                                                    break
                                                else
                                                    dispatch3 = 26
                                                end
                                            elseif dispatch3 < 27 then
                                                v26 = v11 + (k + v18) / GRID
                                                v27 = v19 + (n + v20) / GRID
                                                v20 = PlanetShape.dirOf(v2, v26, v27, planet.n)
                                                v28, v29, v31 = v1:cell(v20)

                                                if v1:wet(v28) then
                                                    break
                                                else
                                                    dispatch3 = 27
                                                end
                                            else
                                                v32 = v26 - v26 % CELL
                                                v33 = v27 - v27 % CELL
                                                v18 = edgeShift(v1, v2, v26, v32, v33, true, v28, v12)
                                                v34 = edgeShift(v1, v2, v27, v33, v32, false, v28, v12)
                                                dispatch3 = if v18 ~= 0 then 29 else 28
                                            end
                                        elseif dispatch3 < 31 then
                                            if dispatch3 < 29 then
                                                dispatch3 = if v34 == 0 then 30 else 29
                                            elseif dispatch3 < 30 then
                                                v20 = PlanetShape.dirOf(v2, v26 + v18, v27 + v34, planet.n)
                                                v35, v36, v37 = v1:cell(v20)
                                                v28 = v35
                                                v29 = v36
                                                v31 = v37
                                                dispatch3 = 30
                                            elseif v1:wet(v28) then
                                                break
                                            else
                                                dispatch3 = 31
                                            end
                                        elseif dispatch3 < 32 then
                                            if (u14.fromSpawn(planet, v20)) <= u14.SPAWN_CLEAR then
                                                break
                                            else
                                                dispatch3 = 32
                                            end
                                        elseif dispatch3 < 33 then
                                            v34 = not v29
                                            dispatch3 = if not v34 then 37 else 33
                                        else
                                            v34 = true
                                            dispatch3 = if v31 == biome.ground then 37 else 34
                                        end
                                    elseif dispatch3 < 40 then
                                        if dispatch3 < 37 then
                                            if dispatch3 < 35 then
                                                dispatch3 = if v31 == biome.patch then 36 else 35
                                            else
                                                v34 = not (dispatch3 < 36)
                                                dispatch3 = 37
                                            end
                                        elseif dispatch3 < 38 then
                                            dispatch3 = if not v34 then 40 else 38
                                        elseif dispatch3 < 39 then
                                            dispatch3 = if not v4 then 40 else 39
                                        else
                                            v33 = cfg.treeDensity * v7
                                            dispatch3 = 41
                                        end
                                    elseif dispatch3 < 43 then
                                        if dispatch3 < 41 then
                                            v33 = 0
                                            dispatch3 = 41
                                        elseif dispatch3 < 42 then
                                            v35 = ""
                                            v36 = ""
                                            v37 = false
                                            dispatch3 = if not (v17 < v33) then 43 else 42
                                        else
                                            v35 = "tree"
                                            v36 = biome.trees[math.floor(v24 * #biome.trees) + 1]
                                            dispatch3 = 100
                                        end
                                    elseif dispatch3 < 45 then
                                        if dispatch3 < 44 then
                                            dispatch3 = if not v34 then 45 else 44
                                        else
                                            v38 = cfg.bushDensity * 0.7
                                            dispatch3 = 46
                                        end
                                    elseif dispatch3 < 46 then
                                        v38 = 0
                                        dispatch3 = 46
                                    else
                                        v33 = v33 + v38
                                        dispatch3 = if not (v17 < v33) then 48 else 47
                                    end
                                elseif dispatch3 < 59 then
                                    if dispatch3 < 53 then
                                        if dispatch3 < 50 then
                                            if dispatch3 < 48 then
                                                v35 = "bush"
                                                dispatch3 = 100
                                            elseif dispatch3 < 49 then
                                                dispatch3 = if not v29 then 50 else 49
                                            else
                                                v38 = 0
                                                dispatch3 = 51
                                            end
                                        elseif dispatch3 < 51 then
                                            v38 = 0.03
                                            dispatch3 = 51
                                        elseif dispatch3 < 52 then
                                            v33 = v33 + v38
                                            dispatch3 = if not (v17 < v33) then 61 else 52
                                        else
                                            v35 = "food"
                                            dispatch3 = if not v5 then 54 else 53
                                        end
                                    elseif dispatch3 < 56 then
                                        if dispatch3 < 54 then
                                            v36 = "grubs"
                                            dispatch3 = 100
                                        elseif dispatch3 < 55 then
                                            dispatch3 = if table.find(biome.trees, "mushroom")
                                                ~= nil then
                                                56
                                            else
                                                55
                                        else
                                            v38 = false
                                            dispatch3 = 57
                                        end
                                    elseif dispatch3 < 57 then
                                        v38 = true
                                        dispatch3 = 57
                                    else
                                        dispatch3 = if dispatch3 < 58 then
                                            if not v38 then 60 else 58
                                        else
                                            if not (v24 < 0.5) then 60 else 59
                                    end
                                elseif dispatch3 < 65 then
                                    if dispatch3 < 62 then
                                        if dispatch3 < 60 then
                                            v36 = "caps"
                                            dispatch3 = 100
                                        elseif dispatch3 < 61 then
                                            v36 = "berries"
                                            dispatch3 = 100
                                        else
                                            dispatch3 = if not v29 then 63 else 62
                                        end
                                    elseif dispatch3 < 63 then
                                        v38 = 0
                                        dispatch3 = 64
                                    elseif dispatch3 < 64 then
                                        v38 = 0.035
                                        dispatch3 = 64
                                    else
                                        v33 = v33 + v38
                                        dispatch3 = if not (v17 < v33) then 68 else 65
                                    end
                                elseif dispatch3 < 68 then
                                    if dispatch3 < 66 then
                                        v35 = "fiber"
                                        dispatch3 = if not v5 then 67 else 66
                                    else
                                        v36 = if dispatch3 < 67 then "thornweed" else "reeds"
                                        dispatch3 = 100
                                    end
                                elseif dispatch3 < 70 then
                                    if dispatch3 < 69 then
                                        v33 = v33 + cfg.crystalDensity
                                        dispatch3 = if not (v17 < v33) then 70 else 69
                                    else
                                        v35 = "crystal"
                                        dispatch3 = 100
                                    end
                                elseif dispatch3 < 71 then
                                    dispatch3 = if not v29 then 72 else 71
                                else
                                    rockDensity = cfg.rockDensity * 0.4
                                    dispatch3 = 73
                                end
                            elseif dispatch3 < 97 then
                                if dispatch3 < 84 then
                                    if dispatch3 < 78 then
                                        if dispatch3 < 75 then
                                            if dispatch3 < 73 then
                                                rockDensity = cfg.rockDensity
                                                dispatch3 = 73
                                            elseif dispatch3 < 74 then
                                                v33 = v33 + rockDensity
                                                dispatch3 = if not (v17 < v33) then 78 else 74
                                            else
                                                v35 = "rock"
                                                dispatch3 = if v24 < 0.12 then 76 else 75
                                            end
                                        elseif dispatch3 < 76 then
                                            v37 = false
                                            dispatch3 = 77
                                        elseif dispatch3 < 77 then
                                            v37 = true
                                            dispatch3 = 77
                                        else
                                            dispatch3 = 100
                                        end
                                    elseif dispatch3 < 81 then
                                        if dispatch3 < 79 then
                                            v39 = cfg.rockDensity * 0.25
                                            dispatch3 = if not v29 then 80 else 79
                                        else
                                            v41 = if dispatch3 < 80 then 1.5 else 1
                                            dispatch3 = 81
                                        end
                                    elseif dispatch3 < 82 then
                                        v33 = v33 + (v39 + v41 * 0.014)
                                        dispatch3 = if not (v17 < v33) then 85 else 82
                                    elseif dispatch3 < 83 then
                                        v35 = "ore"
                                        dispatch3 = if not (v24 < 0.5) then 84 else 83
                                    else
                                        v36 = "iron"
                                        dispatch3 = 100
                                    end
                                elseif dispatch3 < 90 then
                                    if dispatch3 < 87 then
                                        if dispatch3 < 85 then
                                            v36 = "copper"
                                            dispatch3 = 100
                                        else
                                            dispatch3 = if dispatch3 < 86 then
                                                if v29 then 88 else 86
                                            else
                                                if v34 then 89 else 87
                                        end
                                    elseif dispatch3 < 88 then
                                        dispatch3 = if v6 then 89 else 88
                                    else
                                        v38 = if dispatch3 < 89 then 0 else 0.02
                                        dispatch3 = 90
                                    end
                                elseif dispatch3 < 93 then
                                    if dispatch3 < 91 then
                                        v33 = v33 + v38
                                        dispatch3 = if not (v17 < v33) then 96 else 91
                                    elseif dispatch3 < 92 then
                                        v35 = "crop"
                                        dispatch3 = if not v6 then 93 else 92
                                    else
                                        v36 = "duskbulb"
                                        dispatch3 = 100
                                    end
                                elseif dispatch3 < 95 then
                                    if dispatch3 < 94 then
                                        dispatch3 = if not (v24 < 0.5) then 95 else 94
                                    else
                                        v36 = "carrots"
                                        dispatch3 = 100
                                    end
                                elseif dispatch3 < 96 then
                                    v36 = "corn"
                                    dispatch3 = 100
                                else
                                    v33 = v33 + v8
                                    dispatch3 = if not (v17 < v33) then 98 else 97
                                end
                            elseif dispatch3 < 110 then
                                if dispatch3 < 103 then
                                    if dispatch3 < 100 then
                                        if dispatch3 < 98 then
                                            v35 = "crystal"
                                            v36 = "geode"
                                            dispatch3 = 100
                                        elseif dispatch3 < 99 then
                                            dispatch3 = if not (v17 < v33 + v9) then 100 else 99
                                        else
                                            v35 = "ore"
                                            v36 = "steel"
                                            dispatch3 = 100
                                        end
                                    elseif dispatch3 < 101 then
                                        v34 = false
                                        dispatch3 = if v35 ~= "" then 103 else 101
                                    elseif dispatch3 < 102 then
                                        v34 = false
                                        dispatch3 = if v40 == nil then 103 else 102
                                    else
                                        v34 = not v29
                                        dispatch3 = 103
                                    end
                                elseif dispatch3 < 106 then
                                    dispatch3 = if dispatch3 < 104 then
                                        if v35 ~= "" then 110 else 104
                                    else
                                        if dispatch3 < 105 then
                                            if v34 then 107 else 105
                                        else
                                            if not v30 then 110 else 106
                                elseif dispatch3 < 108 then
                                    if dispatch3 < 107 then
                                        dispatch3 = if not v30[v25] then 110 else 107
                                    else
                                        v35 = "crystal"
                                        dispatch3 = if not (0 < cfg.crystalDensity) then 109 else 108
                                    end
                                else
                                    v36 = if dispatch3 < 109 then "" else "geode"
                                    dispatch3 = 110
                                end
                            elseif dispatch3 < 116 then
                                if dispatch3 < 113 then
                                    if dispatch3 < 111 then
                                        if v35 == "" then
                                            break
                                        else
                                            dispatch3 = 111
                                        end
                                    elseif dispatch3 < 112 then
                                        dispatch3 = if not u14.PATCH[v35] then 113 else 112
                                    else
                                        v41 = 4.2
                                        dispatch3 = 114
                                    end
                                elseif dispatch3 < 114 then
                                    v41 = 4
                                    dispatch3 = 114
                                elseif dispatch3 < 115 then
                                    v38, v39 = v1:settle(v20, v41, v28, 0.01, nil, v12, v13)
                                    v20 = v38
                                    v33 = {
                                        id = v25,
                                        kind = v35,
                                        variant = v36,
                                        cf = baseAt(planet, v20, v39, v21),
                                        dir = v20,
                                        s = v22,
                                        seed = v23,
                                        big = v37,
                                    }
                                    dispatch3 = if not v40 then 119 else 115
                                else
                                    dispatch3 = if not v34 then 117 else 116
                                end
                            elseif dispatch3 < 119 then
                                if dispatch3 < 117 then
                                    v39 = v40
                                else
                                    if not (dispatch3 < 118) then
                                        table.insert(v39, v33)
                                        break
                                    end

                                    v39 = v42
                                end

                                dispatch3 = 118
                            elseif dispatch3 < 121 then
                                dispatch3 = if dispatch3 < 120 then
                                    if u14.halls[planet.id] then 121 else 120
                                else
                                    if not u14.structures[planet.id] then 122 else 121
                            else
                                if not (dispatch3 < 122) then
                                    table.insert(v42, v33)
                                    break
                                end

                                if u14.inHall(planet.id, v33.cf.Position, u14.clearance(v33)) then
                                    break
                                else
                                    dispatch3 = 122
                                end
                            end
                        end

                        if dispatchExit2 then
                            break
                        end
                    end

                    if not dispatchExit2 then end

                    break
                end

                if dispatchExit then
                    break
                end
            end

            if not dispatchExit then end

            dispatch = 125
        end
    end
end

local u262 = setmetatable(
    {},
    {__mode = "k"}
)

local function starters(a1) -- Line: 531; upvalues: u262 (val), PlanetShape (val), u14 (val), grow (val)
    local v1, v2, v3, v4
    local v5 = u262[a1]

    if v5 then
        return v5
    end

    v5 = {}
    u262[a1] = v5
    local planet = a1.planet
    local u6 = {}
    local u7 = {}
    local u8 = false

    PlanetShape.sampleNear(
        planet.center,
        planet.center + planet.spawn * planet.radius,
        500,
        60,
        function(a1_2)
            -- Line: 542
            -- upvalues: PlanetShape (upval), planet (val), u14 (upval), u8 (ref), u7 (val), grow (upval), a1 (val)
            -- upvalues: u6 (val)
            local v1, v2, v3 = PlanetShape.locate(a1_2, planet.n)
            local v4 = math.floor(v2)
            local v5 = math.floor(v3)
            v3 = u14.idOf(planet.id, v1, v4, v5, 0)

            if not u8 and not u7[v3] then
                u7[v3] = true

                for i, j in grow(a1, v1, v4, v5, nil, u6) do
                    if j.kind == "crystal" and (u14.fromSpawn(planet, j.dir)) <= 500 then
                        u8 = true
                    end
                end
            end
        end
    )

    if u8 then
        return v5
    end

    table.sort(
        u6,
        function(a1, a2) -- Line: 559
            if a1.seed ~= a2.seed then
                return a1.seed < a2.seed
            end

            return a1.id < a2.id
        end
    )

    local v6 = {}
    local v7 = nil
    local v8 = nil

    for i, j in u6, v7, v8 do
        if #v6 >= 2 then
            break
        end

        v1 = u14.fromSpawn(planet, j.dir)
        v2 = false

        if v1 >= 150 then
            v2 = v1 <= 500
        end

        v3 = nil
        v4 = nil

        for k, n in v6, v3, v4 do
            v2 = v2 and 200 <= (n.cf.Position - j.cf.Position).Magnitude
        end

        if v2 then
            table.insert(v6, j)

            v5[j.id] = true
        end
    end

    return v5
end

function u14.tile(a1, a2, a3, a4)
    -- Line: 581
    -- upvalues: grow (val), starters (val)
    -- types: a2: number, a3: number, a4: number
    return (grow(a1, a2, a3, a4, if a1.planet.kind ~= "home" then nil else starters(a1)))
end

function u14.find(a1, a2) -- Line: 586; upvalues: u14 (val); types: a2: number
    local v1, v2, v3
    _, v1, v2, v3 = u14.unpack(a2)

    for i, j in u14.tile(a1, v1, v2, v3) do
        if j.id == a2 then
            return j
        end
    end

    return nil
end

u14.CRACKS = 4
u14.FRACTURE_MULT = 3
u14.MUTANT_HITS = 2
u14.HIT_HEIGHT = 3.2

function u14.reach(a1) -- Line: 607; upvalues: u14 (val); types: a1: table
    local v1 = u14.Kinds[a1.kind]
    local reach = if not v1 then 3 else v1.reach

    if a1.kind ~= "rock" and a1.kind ~= "ore" then
        if a1.kind == "crystal" then
            if a1.variant == "geode" then
                return a1.s * 8
            end

            reach = reach * a1.s
        end

        return reach
    end

    local s = a1.s

    return reach * (s * (if not a1.big then 1 else 2))
end

function u14.clearance(a1) -- Line: 619; upvalues: u14 (val); types: a1: table
    if a1.kind == "tree" then
        return a1.s * 5
    end

    return u14.reach(a1)
end

function u14.isDown(a1) -- Line: 628; types: a1: number
    return false
end

local u273 = {tree = true, rock = true, ore = true, crystal = true}
local u274 = {}
local u275 = 0

function u14.blocking(a1, a2, a3, a4, a5)
    -- Line: 640
    -- upvalues: u14 (val), PlanetShape (val), u274 (val), u275 (ref), u273 (val)
    -- types: a2: userdata, a3: vector?, a4: vector?, a5: number?
    local X, Z, v1, v2, v3, v4, v5, v6, v7
    local planet = a1.planet
    local hallLo = a3 or u14.hallLo
    local hallHi = a4 or u14.hallHi
    local v8 = {}
    local v9 = os.clock()
    local v10 = math.min(a5 or (1 / 0), 24)
    local v11 = hallLo.X - v10
    local v12 = hallHi.X + v10
    local v13 = hallLo.Z - v10
    local v14 = hallHi.Z + v10
    local v15 = v12 + (if not a3 then 24 else 8) - 1
    local v16, v17, v18 = a1, a2, a5

    for i = v11, v15, v1 do
        v2 = v14 + v1 - 1

        for j = v13, v2, v1 do
            v3, v4, v5 = PlanetShape.locate((v17 * Vector3.new(math.min(i, v12), 0, (math.min(j, v14))) - planet.center).Unit, planet.n)
            v6 = v4 // 1
            v7 = v5 // 1
            v5 = planet.id * 10000000 + v3 * 1000000 + v6 * 1000 + v7

            if not v8[v5] then
                v8[v5] = true
                v4 = u274[v5]

                if not v4 or 10 < v9 - v4.t then
                    if u275 > 64 then
                        table.clear(u274)

                        u275 = 0
                    end

                    v10 = {t = v9, list = u14.tile(v16, v3, v6, v7)}
                    u274[v5] = v10
                    u275 = u275 + 1
                    v4 = v10
                end

                for k, n in v4.list do
                    if u273[n.kind] and not u14.isDown(n.id) then
                        v7 = v17:PointToObjectSpace(n.cf.Position)
                        v6 = math.min(u14.clearance(n), v18 or (1 / 0))
                        X = v7.X

                        if hallLo.X - v6 < X and v7.X < hallHi.X + v6 then
                            Z = v7.Z

                            if hallLo.Z - v6 < Z
                                and v7.Z < hallHi.Z + v6
                                and (math.abs(v7.Y)) < 40
                                and not u14.inHall(planet.id, n.cf.Position, u14.clearance(n)) then
                                return n
                            end
                        end
                    end
                end
            end
        end
    end

    return nil
end

u14.GROW_TIME = 300
u14.PLANT_BASE = 1000000000000
u14.PLANT_RANGE = 14
u14.PLANT_GAP = 8
u14.PLANT_CLEAR = 5

function u14.isPlanted(a1) -- Line: 702; upvalues: u14 (val); types: a1: number
    return u14.PLANT_BASE <= a1
end

function u14.plantedNode(a1, a2) -- Line: 707; upvalues: baseAt (val); types: a2: table
    return {
        kind = "tree",
        big = false,
        id = a2.id,
        variant = a2.v,
        cf = baseAt(a1.planet, a2.dir, a1:drawn(a2.dir, 0), a2.yaw),
        dir = a2.dir,
        s = a2.s,
        seed = a2.seed,
    }
end

u14.planted = {}
u14.CLUMP_FIBER = 2
u14.live = {}
u14.burst = nil

return u14