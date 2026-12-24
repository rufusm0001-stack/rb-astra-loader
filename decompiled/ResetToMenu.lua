-- Script path: game:GetService("Players").Loserbroskeys123.PlayerScripts.ResetToMenu
-- Decompile time: 0.63 ms

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u16 = (-1 / 0)
local v1 = Instance.new("BindableEvent")

v1.Event:Connect(function() -- Line: 18; upvalues: LocalPlayer (val), u16 (ref), ReplicatedStorage (val)
    if not LocalPlayer:GetAttribute("InMenu") and not LocalPlayer:GetAttribute("DroppingIn") then
        if os.clock() - u16 < 3 then
            return
        end

        local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local Respawn = Remotes and Remotes:FindFirstChild("Respawn")

        if Respawn and Respawn:IsA("RemoteEvent") then
            u16 = os.clock()
            Respawn:FireServer()
        end
    end
end)

for i = 1, 60 do
    if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", v1) then
        break
    end

    task.wait(0.5)
end