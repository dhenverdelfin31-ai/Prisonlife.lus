local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

local function giveAllWeapons()
    local itemFolder = Workspace:FindFirstChild("Prison_ITEMS")
    if itemFolder then
        for _, item in pairs(itemFolder:GetChildren()) do
            if item:FindFirstChild("GiveItem") then
                item.GiveItem:FireServer()
            end
        end
    end
end

local function enableSpeed(speedValue)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
end

giveAllWeapons()
enableSpeed(100)
