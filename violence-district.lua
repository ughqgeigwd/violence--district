--[[
    PulseVisuals - Violence District Ultimate Script
    Автор: ughqgeigwd
    Версия: 3.0
]]

-- Загрузка библиотеки Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Создание окна
local Window = Rayfield:CreateWindow({
    Name = "PulseVisuals | Violence District",
    LoadingTitle = "Loading PulseVisuals...",
    LoadingSubtitle = "by ughqgeigwd",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "PulseVisuals",
        FileName = "Config"
    }
})

-- Сервисы
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = game:GetService("Workspace").CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- Настройки
local Settings = {
    Visuals = {
        Height = 30,
        Opacity = 50,
        Outline = false
    },
    Animation = {
        Model = "Стимулятор",
        Selected = 1,
        Speed = 1
    },
    Accel = {
        Voltage = false,
        Output = false,
        Response = false
    },
    Length = {
        Thickness = 5,
        Indent = 10
    },
    Aimbot = {
        Enabled = false,
        TeamCheck = true,
        VisibleCheck = true,
        FOV = 100,
        Smoothness = 5,
        Part = "Head"
    },
    ESP = {
        Enabled = false,
        Boxes = true,
        Names = true,
        Distance = true,
        Health = true,
        Tracers = false
    },
    Combat = {
        SilentAim = false,
        TriggerBot = false,
        WallHack = false,
        NoRecoil = false,
        NoSpread = false,
        RapidFire = false
    },
    Movement = {
        SpeedHack = false,
        SpeedValue = 50,
        FlyHack = false,
        FlySpeed = 30,
        NoClip = false
    },
    Player = {
        GodMode = false,
        Invisible = false,
        NoFallDamage = false
    }
}

-- Переменные для соединений
local FlyConnection = nil
local NoClipConnection = nil
local GodModeConnection = nil
local WallHackParts = {}

-- ============ ВКЛАДКИ ============
local VisualsTab = Window:CreateTab("🎨 Visuals", 4483362458)
local AnimationTab = Window:CreateTab("🎬 Анимация", 4483362458)
local AccelTab = Window:CreateTab("📊 Акселерометр", 4483362458)
local LengthTab = Window:CreateTab("📏 Длина", 4483362458)
local CombatTab = Window:CreateTab("⚔️ Combat", 4483362458)
local MovementTab = Window:CreateTab("🏃 Movement", 4483362458)
local PlayerTab = Window:CreateTab("👤 Player", 4483362458)
local TeleportTab = Window:CreateTab("📍 Teleport", 4483362458)

-- ============ VISUALS TAB ============
VisualsTab:CreateSection("Настройки визуала")

VisualsTab:CreateSlider({
    Name = "Высота",
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 30,
    Flag = "Height",
    Callback = function(Value)
        Settings.Visuals.Height = Value
    end
})

VisualsTab:CreateSlider({
    Name = "Прозрачность",
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 50,
    Flag = "Opacity",
    Callback = function(Value)
        Settings.Visuals.Opacity = Value
    end
})

VisualsTab:CreateToggle({
    Name = "Обводка",
    CurrentValue = false,
    Flag = "Outline",
    Callback = function(Value)
        Settings.Visuals.Outline = Value
    end
})

-- ============ ANIMATION TAB ============
AnimationTab:CreateSection("Настройки анимации")

AnimationTab:CreateDropdown({
    Name = "Модель",
    Options = {"Стимулятор", "Слушатель", "Full-Bridge", "Ag-Drive", "PH-Boosters"},
    CurrentOption = "Стимулятор",
    Flag = "Model",
    Callback = function(Value)
        Settings.Animation.Model = Value
    end
})

AnimationTab:CreateSlider({
    Name = "Скорость анимации",
    Range = {1, 10},
    Increment = 1,
    CurrentValue = 1,
    Flag = "AnimationSpeed",
    Callback = function(Value)
        Settings.Animation.Speed = Value
    end
})

-- ============ ACCEL TAB ============
AccelTab:CreateSection("Сигналы акселерометра")

AccelTab:CreateToggle({
    Name = "Сигнал Напряжения",
    CurrentValue = false,
    Flag = "Voltage",
    Callback = function(Value)
        Settings.Accel.Voltage = Value
    end
})

AccelTab:CreateToggle({
    Name = "Сигнал Выхода",
    CurrentValue = false,
    Flag = "Output",
    Callback = function(Value)
        Settings.Accel.Output = Value
    end
})

AccelTab:CreateToggle({
    Name = "Сигнал Отклика",
    CurrentValue = false,
    Flag = "Response",
    Callback = function(Value)
        Settings.Accel.Response = Value
    end
})

-- ============ LENGTH TAB ============
LengthTab:CreateSection("Настройки длины")

LengthTab:CreateSlider({
    Name = "Толщина",
    Range = {1, 20},
    Increment = 1,
    CurrentValue = 5,
    Flag = "Thickness",
    Callback = function(Value)
        Settings.Length.Thickness = Value
    end
})

LengthTab:CreateSlider({
    Name = "Отступ",
    Range = {0, 30},
    Increment = 1,
    CurrentValue = 10,
    Flag = "Indent",
    Callback = function(Value)
        Settings.Length.Indent = Value
    end
})

-- ============ COMBAT TAB ============
CombatTab:CreateSection("Aimbot")

CombatTab:CreateToggle({
    Name = "Enable Aimbot",
    CurrentValue = false,
    Flag = "AimbotEnabled",
    Callback = function(Value)
        Settings.Aimbot.Enabled = Value
    end
})

CombatTab:CreateSlider({
    Name = "Aimbot FOV",
    Range = {10, 500},
    Increment = 10,
    CurrentValue = 100,
    Flag = "AimbotFOV",
    Callback = function(Value)
        Settings.Aimbot.FOV = Value
    end
})

CombatTab:CreateSlider({
    Name = "Aimbot Smoothness",
    Range = {1, 20},
    Increment = 1,
    CurrentValue = 5,
    Flag = "AimbotSmoothness",
    Callback = function(Value)
        Settings.Aimbot.Smoothness = Value
    end
})

CombatTab:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Flag = "TeamCheck",
    Callback = function(Value)
        Settings.Aimbot.TeamCheck = Value
    end
})

CombatTab:CreateToggle({
    Name = "Visible Check",
    CurrentValue = true,
    Flag = "VisibleCheck",
    Callback = function(Value)
        Settings.Aimbot.VisibleCheck = Value
    end
})

CombatTab:CreateDropdown({
    Name = "Target Part",
    Options = {"Head", "HumanoidRootPart", "Torso"},
    CurrentOption = "Head",
    Flag = "TargetPart",
    Callback = function(Value)
        Settings.Aimbot.Part = Value
    end
})

CombatTab:CreateSection("Combat Features")

CombatTab:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Flag = "SilentAim",
    Callback = function(Value)
        Settings.Combat.SilentAim = Value
    end
})

CombatTab:CreateToggle({
    Name = "Trigger Bot",
    CurrentValue = false,
    Flag = "TriggerBot",
    Callback = function(Value)
        Settings.Combat.TriggerBot = Value
    end
})

CombatTab:CreateToggle({
    Name = "Wall Hack",
    CurrentValue = false,
    Flag = "WallHack",
    Callback = function(Value)
        Settings.Combat.WallHack = Value
    end
})

CombatTab:CreateToggle({
    Name = "No Recoil",
    CurrentValue = false,
    Flag = "NoRecoil",
    Callback = function(Value)
        Settings.Combat.NoRecoil = Value
    end
})

CombatTab:CreateToggle({
    Name = "No Spread",
    CurrentValue = false,
    Flag = "NoSpread",
    Callback = function(Value)
        Settings.Combat.NoSpread = Value
    end
})

CombatTab:CreateToggle({
    Name = "Rapid Fire",
    CurrentValue = false,
    Flag = "RapidFire",
    Callback = function(Value)
        Settings.Combat.RapidFire = Value
    end
})

CombatTab:CreateSection("ESP Settings")

CombatTab:CreateToggle({
    Name = "Enable ESP",
    CurrentValue = false,
    Flag = "ESPEnabled",
    Callback = function(Value)
        Settings.ESP.Enabled = Value
    end
})

CombatTab:CreateToggle({
    Name = "ESP Boxes",
    CurrentValue = true,
    Flag = "ESPBoxes",
    Callback = function(Value)
        Settings.ESP.Boxes = Value
    end
})

CombatTab:CreateToggle({
    Name = "ESP Names",
    CurrentValue = true,
    Flag = "ESPNames",
    Callback = function(Value)
        Settings.ESP.Names = Value
    end
})

CombatTab:CreateToggle({
    Name = "ESP Distance",
    CurrentValue = true,
    Flag = "ESPDistance",
    Callback = function(Value)
        Settings.ESP.Distance = Value
    end
})

CombatTab:CreateToggle({
    Name = "ESP Health",
    CurrentValue = true,
    Flag = "ESPHealth",
    Callback = function(Value)
        Settings.ESP.Health = Value
    end
})

CombatTab:CreateToggle({
    Name = "ESP Tracers",
    CurrentValue = false,
    Flag = "ESPTracers",
    Callback = function(Value)
        Settings.ESP.Tracers = Value
    end
})

-- ============ MOVEMENT TAB ============
MovementTab:CreateSection("Movement Features")

MovementTab:CreateToggle({
    Name = "Speed Hack",
    CurrentValue = false,
    Flag = "SpeedHack",
    Callback = function(Value)
        Settings.Movement.SpeedHack = Value
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = Value and Settings.Movement.SpeedValue or 16
        end
    end
})

MovementTab:CreateSlider({
    Name = "Speed Value",
    Range = {16, 200},
    Increment = 1,
    CurrentValue = 50,
    Flag = "SpeedValue",
    Callback = function(Value)
        Settings.Movement.SpeedValue = Value
        if Settings.Movement.SpeedHack and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = Value
        end
    end
})

MovementTab:CreateToggle({
    Name = "Fly Hack",
    CurrentValue = false,
    Flag = "FlyHack",
    Callback = function(Value)
        Settings.Movement.FlyHack = Value
        if Value then
            Fly()
        else
            Unfly()
        end
    end
})

MovementTab:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 100},
    Increment = 5,
    CurrentValue = 30,
    Flag = "FlySpeed",
    Callback = function(Value)
        Settings.Movement.FlySpeed = Value
    end
})

MovementTab:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(Value)
        Settings.Movement.NoClip = Value
        if LocalPlayer.Character then
            NoClip(Value)
        end
    end
})

-- ============ PLAYER TAB ============
PlayerTab:CreateSection("Player Features")

PlayerTab:CreateToggle({
    Name = "God Mode",
    CurrentValue = false,
    Flag = "GodMode",
    Callback = function(Value)
        Settings.Player.GodMode = Value
        if Value then
            GodMode()
        end
    end
})

PlayerTab:CreateToggle({
    Name = "Invisible",
    CurrentValue = false,
    Flag = "Invisible",
    Callback = function(Value)
        Settings.Player.Invisible = Value
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Transparency = Value and 1 or 0
                end
            end
        end
    end
})

PlayerTab:CreateToggle({
    Name = "No Fall Damage",
    CurrentValue = false,
    Flag = "NoFallDamage",
    Callback = function(Value)
        Settings.Player.NoFallDamage = Value
    end
})

-- ============ TELEPORT TAB ============
TeleportTab:CreateSection("Teleport Locations")

TeleportTab:CreateButton({
    Name = "Teleport to Random Player",
    Callback = function()
        local randomPlayer = Players:GetPlayers()[math.random(1, #Players:GetPlayers())]
        if randomPlayer and randomPlayer ~= LocalPlayer then
            TeleportToPlayer(randomPlayer)
        end
    end
})

TeleportTab:CreateButton({
    Name = "Teleport to Spawn",
    Callback = function()
        if LocalPlayer.Character then
            LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(0, 50, 0))
        end
    end
})

-- ============ ФУНКЦИИ ============
function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = Settings.Aimbot.FOV
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            if Settings.Aimbot.TeamCheck and player.Team == LocalPlayer.Team then
                continue
            end
            
            local targetPart = player.Character:FindFirstChild(Settings.Aimbot.Part) or player.Character:FindFirstChild("HumanoidRootPart")
            if targetPart then
                local screenPos, onScreen = Camera:WorldToScreenPoint(targetPart.Position)
                if onScreen then
                    local mousePos = UserInputService:GetMouseLocation()
                    local distance = (Vector2.new(mousePos.X, mousePos.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                    
                    if distance < shortestDistance then
                        closestPlayer = player
                        shortestDistance = distance
                    end
                end
            end
        end
    end
    
    return closestPlayer
end

function Fly()
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    local bodyGyro = Instance.new("BodyGyro")
    local bodyVelocity = Instance.new("BodyVelocity")
    
    bodyGyro.P = 9e4
    bodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
    bodyGyro.CFrame = character.HumanoidRootPart.CFrame
    
    bodyVelocity.velocity = Vector3.new(0, 0, 0)
    bodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
    
    bodyGyro.Parent = character.HumanoidRootPart
    bodyVelocity.Parent = character.HumanoidRootPart
    
    FlyConnection = RunService.RenderStepped:Connect(function()
        if Settings.Movement.FlyHack and LocalPlayer.Character then
            local direction = Vector3.new()
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                direction = direction + Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                direction = direction - Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                direction = direction - Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                direction = direction + Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                direction = direction + Vector3.new(0, 1, 0)
            end
            
            bodyVelocity.velocity = direction * Settings.Movement.FlySpeed
            humanoid.PlatformStand = true
        end
    end)
end

function Unfly()
    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end
end

function NoClip(enabled)
    if enabled then
        NoClipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if NoClipConnection then
            NoClipConnection:Disconnect()
        end
    end
end

function GodMode()
    GodModeConnection = RunService.RenderStepped:Connect(function()
        if Settings.Player.GodMode and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.Health = LocalPlayer.Character.Humanoid.MaxHealth
        end
    end)
end

function TeleportToPlayer(targetPlayer)
    if targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character then
        LocalPlayer.Character:SetPrimaryPartCFrame(targetPlayer.Character.HumanoidRootPart.CFrame)
    end
end

-- ============ MAIN LOOP ============
RunService.RenderStepped:Connect(function()
    if Settings.Aimbot.Enabled then
        local target = GetClosestPlayer()
        if target and target.Character then
            local targetPart = target.Character:FindFirstChild(Settings.Aimbot.Part)
            if targetPart then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetPart.Position)
            end
        end
    end
end)

-- Уведомление
Rayfield:Notify({
    Title = "PulseVisuals",
    Content = "Скрипт загружен!",
    Duration = 5,
    Image = 4483362458
})
