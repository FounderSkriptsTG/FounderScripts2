-- [[ GOOFY GODS CUSTOM SCRIPT 2026 ]] --
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

-- Настройки
local Settings = {
    AutoFarm = false,
    GodMode = false,
    WalkSpeed = 16,
    JumpPower = 50
}

-- ИНТЕРФЕЙС
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "GoofyGodsFounder"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 220, 0, 300)
Main.Position = UDim2.new(0.1, 0, 0.3, 0)
Main.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "GOOFY GODS HUB"
Title.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", Title)

local function CreateButton(name, pos, flag)
    local btn = Instance.new("TextButton", Main)
    btn.Size = UDim2.new(0, 200, 0, 40)
    btn.Position = UDim2.new(0, 10, 0, pos)
    btn.Text = name .. ": OFF"
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn)
    
    btn.MouseButton1Click:Connect(function()
        Settings[flag] = not Settings[flag]
        btn.Text = name .. ": " .. (Settings[flag] and "ON" or "OFF")
        btn.BackgroundColor3 = Settings[flag] and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(60, 60, 60)
    end)
end

CreateButton("Auto-Click/Farm", 50, "AutoFarm")
CreateButton("God Mode (Stay Alive)", 100, "GodMode")
CreateButton("Super Speed", 150, "WalkSpeedActive")
CreateButton("Infinite Jump", 200, "InfJump")

-- ЛОГИКА АВТО-ФАРМА
task.spawn(function()
    while task.wait(0.1) do
        if Settings.AutoFarm then
            -- Пытаемся найти ближайший объект для удара или клика (зависит от механики игры)
            local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool then
                tool:Activate()
            end
        end
    end
end)

-- ЛОГИКА GOD MODE (БЕССМЕРТИЕ)
RunService.Stepped:Connect(function()
    if Settings.GodMode and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum and hum.Health > 0 and hum.Health < 100 then
            -- В Goofy Gods часто работает сброс здоровья через стейты
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            hum.Health = 100
        end
    end
end)

-- СКОРОСТЬ И ПРЫЖКИ
RunService.Heartbeat:Connect(function()
    if Settings.WalkSpeedActive and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

UIS.JumpRequest:Connect(function()
    if Settings.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState("Jumping")
    end
end)

print("GOOFY GODS SCRIPT LOADED")
