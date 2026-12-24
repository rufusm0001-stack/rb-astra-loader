-- Script path: game:GetService("ReplicatedStorage").Shared.Planet
-- Decompile time: 6.61 ms

local u0 = {GRAVITY = 196.2, RADIUS = 10000}

local function tiles(a1) -- Line: 41; types: a1: number
    return (math.max(16, (math.floor(a1 * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8))
end

local function home(a1) -- Line: 45; upvalues: u0 (val); types: a1: number
    local v1 = math.rad((a1 - 1) * 90 + 45)
    local v2 = Vector3.new(math.cos(v1), 0, (math.sin(v1)))
    v1 = a1 % 2 == 1
    local v3 = {kind = "home", id = a1}
    local v4 = v2 * 20000 * 1.4142135623730951
    local v5 = if not v1 then -20000 else 20000
    v3.center = v4 + Vector3.new(0, 1, 0) * v5
    v3.radius = u0.RADIUS
    v3.spawn = Vector3.new(0, 0.6427876353263855, 0) - v2 * 0.766044443118978
    v3.n = math.max(16, (math.floor(u0.RADIUS * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8)

    return v3
end

local function world(a1, a2, a3, a4) -- Line: 59; types: a1: number, a2: vector, a3: number, a4: string
    return {
        spawn = Vector3.new(0, 1, 0),
        id = a1,
        center = a2,
        radius = a3,
        n = math.max(16, (math.floor(a3 * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8),
        kind = a4,
    }
end

u0.list = {
    {
        id = 1,
        center = Vector3.new(20000, 20000, 20000),
        spawn = Vector3.new(-0.5416752099990845, 0.6427876353263855, -0.5416752099990845),
        kind = "home",
        radius = u0.RADIUS,
        n = math.max(16, (math.floor(u0.RADIUS * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8),
    },
    {
        id = 2,
        center = Vector3.new(-20000, -20000, 20000),
        spawn = Vector3.new(0.5416752099990845, 0.6427876353263855, -0.5416752099990845),
        kind = "home",
        radius = u0.RADIUS,
        n = math.max(16, (math.floor(u0.RADIUS * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8),
    },
    {
        id = 3,
        center = Vector3.new(-20000, 20000, -20000),
        spawn = Vector3.new(0.5416752099990845, 0.6427876353263855, 0.5416752099990845),
        kind = "home",
        radius = u0.RADIUS,
        n = math.max(16, (math.floor(u0.RADIUS * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8),
    },
    {
        id = 4,
        center = Vector3.new(20000, -20000, -20000),
        spawn = Vector3.new(-0.5416752099990845, 0.6427876353263855, 0.5416752099990845),
        kind = "home",
        radius = u0.RADIUS,
        n = math.max(16, (math.floor(u0.RADIUS * 3.141592653589793 / 2 / 120 / 8 + 0.5)) * 8),
    },
    {
        id = 5,
        center = Vector3.new(0, 0, 0),
        radius = 2500,
        spawn = Vector3.new(0, 1, 0),
        kind = "resource",
        n = 32,
    },
    {
        id = 6,
        center = Vector3.new(20000, 20000, -20000),
        radius = 3000,
        spawn = Vector3.new(0, 1, 0),
        kind = "resource",
        n = 40,
    },
    {
        id = 7,
        center = Vector3.new(20000, -20000, 20000),
        radius = 1800,
        spawn = Vector3.new(0, 1, 0),
        kind = "deadly",
        n = 24,
    },
    {
        id = 8,
        center = Vector3.new(-20000, -20000, -20000),
        radius = 3000,
        spawn = Vector3.new(0, 1, 0),
        kind = "resource",
        n = 40,
    },
    {
        id = 9,
        center = Vector3.new(-20000, 20000, 20000),
        radius = 1800,
        spawn = Vector3.new(0, 1, 0),
        kind = "deadly",
        n = 24,
    },
    {
        id = 10,
        center = Vector3.new(0, -32000, 0),
        radius = 3000,
        spawn = Vector3.new(0, 1, 0),
        kind = "deadly",
        n = 40,
    },
    {
        id = 11,
        center = Vector3.new(0, 32000, 0),
        radius = 1500,
        spawn = Vector3.new(0, 1, 0),
        kind = "deadly",
        n = 16,
    },
}
u0.HOLD = Vector3.new(25000, 0, 0)
local u82 = nil

;(workspace:GetAttributeChangedSignal("PlanetSeed")):Connect(function() -- Line: 87; upvalues: u82 (ref)
    local Attribute = workspace:GetAttribute("PlanetSeed")
    u82 = if type(Attribute) ~= "number" then nil else Attribute
end)

function u0.seed() -- Line: 91; upvalues: u82 (ref)
    local v1 = u82

    if v1 then
        return v1
    end

    local Attribute = workspace:GetAttribute("PlanetSeed")

    if type(Attribute) ~= "number" then
        return 1
    end

    u82 = Attribute

    return Attribute
end

function u0.sag(a1) -- Line: 105; types: a1: table
    local v1 = a1.radius * 3.141592653589793 / 2 / a1.n
    return v1 * v1 / (a1.radius * 4) + 0.3
end

function u0.nearest(a1) -- Line: 111; upvalues: u0 (val); types: a1: vector
    local v1
    local v2 = u0.list[1]
    local v3 = (1 / 0)

    for i, j in u0.list do
        v1 = (a1 - j.center).Magnitude - j.radius

        if v1 < v3 then
            v2 = j
            v3 = v1
        end
    end

    return v2
end

u0.BELT_CHANCE = 0.45
u0.BELT_ROCKS = 320
u0.ROCK_PULL = 40
local u98 = nil
local u99 = {}

local function rollBelts() -- Line: 130; upvalues: u0 (val), u98 (ref), u99 (val)
    local UpVector, radius, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = u0.seed()

    if v12 == u98 then
        return
    end

    u98 = v12
    table.clear(u99)

    local v13 = nil
    local v14 = nil

    for i, j in u0.list, v13, v14 do
        if j.kind ~= "home" then
            v9 = Random.new((v12 * 613 + j.id * 4421) % 2147483646 + 1)
            v10 = v9:NextNumber()

            if v10 < u0.BELT_CHANCE then
                radius = j.radius
                UpVector = CFrame.Angles(math.rad((v9:NextNumber(-40, 40))), math.rad((v9:NextNumber(0, 360))), (math.rad((v9:NextNumber(-40, 40))))).UpVector
                v11 = radius * v9:NextNumber(1.6, 1.9)
                v1 = math.min(v11 + radius * v9:NextNumber(0.3, 0.6), radius * 2.4)
                v2 = radius * v9:NextNumber(0.02, 0.06)
                v10 = UpVector:Cross((Vector3.new(0, 0, 1)))

                if v10.Magnitude < 0.1 then
                    v10 = UpVector:Cross((Vector3.new(1, 0, 0)))
                end

                v3 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v10.Unit, UpVector)
                v10 = {}

                for k = 1, (math.floor(u0.BELT_ROCKS * (v9:NextNumber(0.7, 1.3)))) do
                    v4 = v9:NextNumber(0, 6.283185307179586)
                    v5 = v9:NextNumber(v11, v1)
                    v6 = ((v9:NextNumber()) + v9:NextNumber() + v9:NextNumber() - 1.5) / 1.5 * v2
                    v7 = 15 * 20 ^ v9:NextNumber() ^ 2.5
                    v8 = Vector3.new(v7 * v9:NextNumber(0.75, 1), v7 * v9:NextNumber(0.75, 1), v7 * (v9:NextNumber(0.75, 1)))

                    table.insert(
                        v10,
                        {
                            offset = v3:VectorToWorldSpace((Vector3.new(math.cos(v4) * v5, v6, (math.sin(v4)) * v5))),
                            size = v8,
                            rot = CFrame.Angles(v9:NextNumber(0, 6.3), v9:NextNumber(0, 6.3), v9:NextNumber(0, 6.3)),
                            reach = math.max(v8.X, v8.Y, v8.Z) / 2,
                        }
                    )
                end

                u99[j.id] = {
                    normal = UpVector,
                    inner = v11,
                    outer = v1,
                    spread = v2,
                    rocks = v10,
                }
            end
        end
    end
end

function u0.belt(a1) -- Line: 173; upvalues: rollBelts (val), u99 (val); types: a1: table
    rollBelts()
    return u99[a1.id]
end

function u0.rockUp(a1) -- Line: 179; upvalues: rollBelts (val), u0 (val), u99 (val); types: a1: vector
    local Magnitude, v1, v2, v3, v4, v5, v6, v7
    rollBelts()

    local v8 = nil
    local v9 = nil

    for i, j in u0.list, v8, v9 do
        v5 = u99[j.id]

        if v5 then
            v6 = a1 - j.center
            v7 = v6:Dot(v5.normal)

            if (math.abs(v7)) < v5.spread + 400 then
                Magnitude = (v6 - v5.normal * v7).Magnitude

                if v5.inner - 400 < Magnitude and Magnitude < v5.outer + 400 then
                    v1 = nil
                    v2 = (1 / 0)

                    for k, n in v5.rocks do
                        v3 = v6 - n.offset
                        v4 = v3.Magnitude - n.reach

                        if v4 < u0.ROCK_PULL and v4 < v2 then
                            v1 = v3
                            v2 = v4
                        end
                    end

                    if v1 then
                        if 0.001 < v1.Magnitude then
                            return v1.Unit
                        end

                        return v5.normal
                    end
                end
            end
        end
    end

    return nil
end

function u0.up(a1) -- Line: 209; upvalues: u0 (val); types: a1: vector
    local v1 = u0.rockUp(a1)

    if v1 then
        return v1
    end

    v1 = a1 - u0.nearest(a1).center
    local Magnitude = v1.Magnitude

    if Magnitude > 0.001 then
        return v1 / Magnitude
    end

    return (Vector3.new(0, 1, 0))
end

function u0.atmosphere(a1) -- Line: 221; types: a1: table
    return (math.clamp(a1.radius * 0.5, 2000, 4000))
end

u0.SPACE_MARGIN = 2500
u0.ORIENT_FADE = 1400
u0.SPACE_HOLD = 0.3
u0.GALAXY_UP = Vector3.new(0, 1, 0)

function u0.orient(a1) -- Line: 236; upvalues: u0 (val); types: a1: vector
    local v1 = u0.rockUp(a1)

    if v1 then
        return v1, 1
    end

    v1 = u0.nearest(a1)
    local v2 = a1 - v1.center
    local Magnitude = v2.Magnitude
    local v3 = if not (Magnitude > 0.001) then Vector3.new(0, 1, 0) else v2 / Magnitude
    v2 = Magnitude - v1.radius - u0.atmosphere(v1)

    if v2 <= 0 then
        return v3, 1
    end

    local v4 = math.clamp(v2 / u0.ORIENT_FADE, 0, 1)
    v4 = v4 * v4 * (3 - v4 * 2)
    v2 = 1 + (u0.SPACE_HOLD - 1) * v4

    if v4 >= 1 then
        return u0.GALAXY_UP, v2
    end

    v1 = v3:Cross(u0.GALAXY_UP)
    local Magnitude_2 = v1.Magnitude
    local v5 = math.atan2(Magnitude_2, (v3:Dot(u0.GALAXY_UP)))

    if v5 < 1e-05 then
        return u0.GALAXY_UP, v2
    end

    v1 = if not (Magnitude_2 > 0.0001) then Vector3.new(1, 0, 0) else v1 / Magnitude_2

    return (CFrame.fromAxisAngle(v1, v5 * v4) * v3).Unit, v2
end

function u0.turnToward(a1, a2, a3, a4, a5)
    -- Line: 269
    -- types: a1: vector, a2: vector, a3: number, a4: number, a5: vector
    local v1 = a1:Cross(a2)
    local Magnitude = v1.Magnitude
    local v2 = math.atan2(Magnitude, (a1:Dot(a2)))

    if v2 < 1e-05 then
        return a2
    end

    v1 = if not (Magnitude > 0.0001) then a5 else v1 / Magnitude

    return (CFrame.fromAxisAngle(v1, (math.min(v2 * a3, a4))) * a1).Unit
end

function u0.gravity(a1) -- Line: 282; upvalues: u0 (val); types: a1: vector
    if u0.rockUp(a1) then
        return u0.GRAVITY
    end

    local v1 = u0.nearest(a1)
    local v2 = (a1 - v1.center).Magnitude - v1.radius
    local v3 = u0.atmosphere(v1)

    return u0.GRAVITY * math.clamp((v3 - v2) / (v3 * 0.4), 0, 1)
end

return u0