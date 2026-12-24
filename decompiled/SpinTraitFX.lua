-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.SpinTraitFX
-- Decompile time: 6.40 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local TraitLookList = require(Shared:WaitForChild("TraitLookList"))
local FXKit = require((Shared:WaitForChild("TraitLooks")):WaitForChild("FXKit"))
local cap = FXKit.cap
local u36 = {}
local u37 = {}

local function safe(a1, a2, a3, ...) -- Line: 22; upvalues: u37 (val); types: a1: string, a2: string
    if a3 then
        local success, err = pcall(a3, ...)
        local v1 = a1 .. a2

        if not success and not u37[v1] then
            u37[v1] = true
            warn((("SpinTraitFX %*.%*: %*"):format(a1, a2, err)))
        end
    end
end

local function drop(a1) -- Line: 33; upvalues: u36 (val), FXKit (val), safe (val); types: a1: userdata
    local v1 = u36[a1]

    if v1 then
        u36[a1] = nil
        FXKit.ranks[a1] = nil

        if v1.near then
            safe(v1.id, "shown", v1.look.shown, a1, false)
        end

        safe(v1.id, "off", v1.look.off, a1)
    end
end

local function check(a1)
    -- Line: 44
    -- upvalues: TraitLookList (val), FXKit (val), u36 (val), safe (val)
    -- types: a1: userdata
    local v1, v2 = TraitLookList.of(if not a1:IsDescendantOf(workspace) then nil else if not FXKit.alive(a1) then nil else a1:GetAttribute("SpinTraits"))
    local v3 = u36[a1]

    if v3 and v3.look ~= v1 then
        local v4 = u36[a1]

        if v4 then
            u36[a1] = nil
            FXKit.ranks[a1] = nil

            if v4.near then
                safe(v4.id, "shown", v4.look.shown, a1, false)
            end

            safe(v4.id, "off", v4.look.off, a1)
        end

        v3 = nil
    end

    if v1 and not v3 then
        u36[a1] = {
            near = false,
            dist = (1 / 0),
            acc = 0,
            look = v1,
            id = v2,
        }
        safe(v2, "on", v1.on, a1)
    end
end

local function watch(a1) -- Line: 57; upvalues: check (val), u36 (val), FXKit (val), safe (val); types: a1: userdata
    local Humanoid = a1:WaitForChild("Humanoid", 20)

    if Humanoid and a1:WaitForChild("HumanoidRootPart", 20) and a1:WaitForChild("Torso", 20) then
        check(a1)

        ;(a1:GetAttributeChangedSignal("SpinTraits")):Connect(function() -- Line: 63; upvalues: check (upval), a1 (val)
            check(a1)
        end)

        Humanoid.Died:Connect(function() -- Line: 66; upvalues: a1 (val), u36 (upval), FXKit (upval), safe (upval)
            local v1 = a1
            local v2 = u36[v1]

            if v2 then
                u36[v1] = nil
                FXKit.ranks[v1] = nil

                if v2.near then
                    safe(v2.id, "shown", v2.look.shown, v1, false)
                end

                safe(v2.id, "off", v2.look.off, v1)
            end
        end)

        a1.AncestryChanged:Connect(function() -- Line: 69; upvalues: check (upval), a1 (val)
            check(a1)
        end)
    end
end

Players.PlayerAdded:Connect(function(a1) -- Line: 73; upvalues: watch (val); types: a1: userdata
    a1.CharacterAdded:Connect(watch)

    if a1.Character then
        task.spawn(watch, a1.Character)
    end
end)

for i, j in Players:GetPlayers() do
    j.CharacterAdded:Connect(watch)

    if j.Character then
        task.spawn(watch, j.Character)
    end
end

local u60 = {}
local u61 = {}
local u62 = 0

RunService.RenderStepped:Connect(function(a1)
    -- Line: 87
    -- upvalues: u36 (val), u62 (ref), u60 (val), u61 (val), FXKit (val), safe (val), cap (val)
    local acc_2, v1, v2, v3, v4, v5

    if next(u36) == nil then
        return
    end

    u62 = u62 + a1

    if u62 >= 0.2 then
        local ranks, v6
        u62 = 0

        table.clear(u60)
        table.clear(u61)

        v1 = nil
        v2 = nil

        for i, j in u36, v1, v2 do
            v3 = FXKit.root(i)
            v4 = if not v3 then (1 / 0) else FXKit.dist(v3.Position)
            j.dist = v4

            table.insert(u60, j)

            u61[j] = i
        end

        table.sort(
            u60,
            function(a1, a2) -- Line: 102
                return a1.dist < a2.dist
            end
        )

        local v7 = if not FXKit.reduced() then 24 else 10
        v2 = nil
        local v8 = nil

        for k, n in u60, v2, v8 do
            v4 = (n.look.range or 110) * (if not n.near then 1 else 1.08)
            v5 = false

            if k <= v7 then
                v5 = n.dist < v4
            end

            ranks = FXKit.ranks
            v6 = u61[n]
            ranks[v6] = if not FXKit.mine(u61[n]) then k else 0

            if v5 ~= n.near then
                n.near = v5
                safe(n.id, "shown", n.look.shown, u61[n], v5)
            end
        end
    end

    v1 = nil
    v2 = nil

    for m, i5 in u36, v1, v2 do
        if i5.near and i5.look.step then
            v3 = if not (i5.dist < (i5.look.range or 110) * 0.5) then 2 else 1
            i5.acc = i5.acc + a1
            v4 = FXKit.root(m)
            v5 = false

            if v4 ~= nil then
                v5 = cap.view(v4.Position, 10)
            end

            if v3 ~= 1 then
                if (if not v5 then 0.125 else 0.06666666666666667) <= i5.acc then
                    acc_2 = i5.acc
                    i5.acc = 0

                    cap.own(m)
                    safe(i5.id, "step", i5.look.step, m, acc_2, i5.dist, v3)
                end
            elseif v5 or (if not v5 then 0.125 else 0.06666666666666667) <= i5.acc then
                acc_2 = i5.acc
                i5.acc = 0

                cap.own(m)
                safe(i5.id, "step", i5.look.step, m, acc_2, i5.dist, v3)
            end
        end
    end

    cap.own(nil)
end)

local function event(a1, a2, a3, a4) -- Line: 133; upvalues: u36 (val), FXKit (val), cap (val), safe (val)
    if type(a1) == "string" and typeof(a2) == "Instance" and a2:IsA("Model") then
        local v1 = u36[a2]
        local v2 = FXKit.root(a2)

        if v1 and v1.look.event and v2 then
            if (FXKit.dist(v2.Position)) < 300 then
                cap.own(a2)

                safe(
                    v1.id,
                    a1,
                    v1.look.event,
                    a1,
                    a2,
                    if type(a3) ~= "number" then 0 else math.max(0, (workspace:GetServerTimeNow()) - a3),
                    if type(a4) ~= "table" then {} else a4
                )

                cap.own(nil)
            end
        end
    end
end

_G.SpinTraitFx = event
local SpinTraitFX = (ReplicatedStorage:WaitForChild("Remotes")):WaitForChild("SpinTraitFX", 30)
local u85 = {}
local __G = _G

function __G.SpinTraitCatch(a1, a2, a3, a4, a5)
    -- Line: 154
    -- upvalues: FXKit (val), u85 (val), RunService (val), event (val)
    -- types: a1: userdata, a2: userdata, a4: number, a5: boolean
    local v1 = FXKit.root(a1)
    local u13 = FXKit.root(a2)

    if v1 and u13 then
        local u14 = {}
        local u15 = {sure = false}
        u15.name = a3.events[2]
        u15.miss = a3.events[3]
        u15.victim = a2
        u15.at = os.clock()
        u85[a1] = u15

        if not a5 then
            for i, j in {v1, u13} do
                j.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

                if not j.Anchored then
                    j.Anchored = true
                    table.insert(
                        u14,
                        function() -- Line: 167; upvalues: j (val)
                            j.Anchored = false
                        end
                    )
                end
            end

            local v2 = FXKit.scale(a1)
            local UpVector = v1.CFrame.UpVector
            local LookVector = v1.CFrame.LookVector
            local CFrame_2 = u13.CFrame
            local v3 = v1.Position + LookVector * 3 * v2
                + UpVector * (3 * (FXKit.scale(a2) - v2))
            local u66 = CFrame.lookAt(v3, v3 - LookVector, UpVector)

            table.insert(
                u14,
                function() -- Line: 178; upvalues: u13 (val), CFrame_2 (val), a2 (val)
                    u13.CFrame = CFrame_2
                    local CutRigAction = _G.CutRigAction

                    if CutRigAction then
                        CutRigAction(a2)
                    end
                end
            )

            task.spawn(function()
                -- Line: 185
                -- upvalues: u13 (val), u85 (upval), a1 (val), u15 (val), CFrame_2 (val), u66 (val), RunService (upval)
                local v1
                local v2 = os.clock()

                while u13.Parent do
                    if u85[a1] ~= u15 or u15.sure then
                        break
                    end

                    v1 = math.min((os.clock() - v2) / 0.1, 1)
                    u13.CFrame = CFrame_2:Lerp(u66, 1 - (1 - v1) * (1 - v1))

                    if v1 >= 1 then
                        break
                    end

                    RunService.RenderStepped:Wait()
                end
            end)
        end

        function u15.free() -- Line: 197; upvalues: u14 (val)
            for i, j in u14 do
                j()
            end
        end

        event(
            u15.name,
            a1,
            a4,
            {victim = a2, at = u13.Position, loose = if not a5 then nil else true}
        )

        task.delay(
            0.8,
            function() -- Line: 203; upvalues: u85 (upval), a1 (val), u15 (val), event (upval), a2 (val)
                if u85[a1] == u15 and not u15.sure then
                    u85[a1] = nil
                    u15.free()

                    event(
                        u15.miss,
                        a1,
                        workspace:GetServerTimeNow(),
                        {victim = a2}
                    )
                end
            end
        )
    end
end

if SpinTraitFX and SpinTraitFX:IsA("RemoteEvent") then
    SpinTraitFX.OnClientEvent:Connect(function(a1, a2, a3, a4) -- Line: 212; upvalues: u85 (val), event (val)
        local v1 = u85[a2]

        if v1 and os.clock() - v1.at < 3 then
            if a1 == v1.name and type(a4) == "table" and a4.victim == v1.victim then
                v1.sure = true

                if a4.loose then
                    v1.free()
                end

                return
            end

            if a1 == v1.miss then
                u85[a2] = nil

                if not v1.sure then
                    v1.free()
                end

                if type(a4) ~= "table" or not a4.victim then
                    a4 = {victim = v1.victim}
                end
            end
        end

        event(a1, a2, a3, a4)
    end)
end