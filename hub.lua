-- Technican Flash Hub by Balintthun

if game:GetService("StarterGui"):SetCore("PromptForInput", {
    Title = "Technican Flash Hub",
    Question = "Kulcs:",
    Placeholder = "flash123",
    Button1 = "OK"
}) \~= "flash123" then 
    game.Players.LocalPlayer:Kick("Hibás kulcs!") 
    return 
end

local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Technican Flash Hub",
    SubTitle = "by Balintthun",
    Acrylic = true,
    Theme = "Dark"
})

local Combat = Window:AddTab({Title = "Combat"})
local Visuals = Window:AddTab({Title = "Visuals"})
local Movement = Window:AddTab({Title = "Movement"})

-- Combat
Combat:AddToggle("Aimbot", {Title = "Aimbot", Default = false})
Combat:AddToggle("Ragebot", {Title = "Ragebot (Silent Aim)", Default = false})
Combat:AddToggle("Spinbot", {Title = "Spinbot", Default = false})

-- Visuals
Visuals:AddToggle("ESP", {Title = "Player ESP", Default = false})

-- Movement
local flyEnabled = false
local noclipEnabled = false
local flySpeed = 50

Movement:AddToggle("Fly", {Title = "Fly", Default = false, Callback = function(v) flyEnabled = v end})
Movement:AddToggle("Noclip", {Title = "Noclip", Default = false, Callback = function(v) noclipEnabled = v end})
Movement:AddSlider("FlySpeed", {Title = "Fly Speed", Default = 50, Min = 10, Max = 200, Rounding = 0, Callback = function(v) flySpeed = v end})

print("✅ Technican Flash Hub by Balintthun betöltve")

-- Fly + Noclip
local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

RunService.RenderStepped:Connect(function()
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = character.HumanoidRootPart

    -- Fly
    if flyEnabled then
        local camera = workspace.CurrentCamera
        local moveDirection = Vector3.new()

        if UIS:IsKeyDown(Enum.KeyCode.W) then moveDirection += camera.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then moveDirection -= camera.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then moveDirection -= camera.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then moveDirection += camera.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDirection += Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDirection -= Vector3.new(0,1,0) end

        if moveDirection.Magnitude > 0 then
            hrp.Velocity = moveDirection.Unit * flySpeed
        else
            hrp.Velocity = Vector3.new()
        end
    end

    -- Noclip
    if noclipEnabled and character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
