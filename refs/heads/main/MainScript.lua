-- APOCALYPSE HUB - iOS COMPATIBLE
-- Tác giả: MinhLoi
-- Phiên bản: iOS Fix

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Tạo GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ApocalypseHub"
screenGui.Parent = player:PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 250, 0, 300)
mainFrame.Position = UDim2.new(0.5, -125, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.Text = "APOCALYPSE HUB iOS"
title.TextColor3 = Color3.fromRGB(255, 150, 0)
title.TextSize = 16
title.Parent = mainFrame

-- Hàm tạo nút đơn giản
local function CreateButton(name, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    btn.Text = name .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Parent = mainFrame
    
    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.BackgroundColor3 = on and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
        btn.Text = name .. ": " .. (on and "ON" or "OFF")
        callback(on)
    end)
end

-- ========== TÍNH NĂNG ==========

-- Auto Farm
CreateButton("Auto Farm", 40, function(on)
    if on then
        spawn(function()
            while on do
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local target, minDist = nil, 50
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:FindFirstChild("Humanoid") and obj.Humanoid.Health > 0 and obj:FindFirstChild("HumanoidRootPart") and obj ~= player.Character then
                            local dist = (player.Character.HumanoidRootPart.Position - obj.HumanoidRootPart.Position).Magnitude
                            if dist < minDist then
                                minDist = dist
                                target = obj
                            end
                        end
                    end
                    if target then
                        player.Character.Humanoid:MoveTo(target.HumanoidRootPart.Position)
                        -- Auto attack
                        for _, tool in pairs(player.Backpack:GetChildren()) do
                            if tool:IsA("Tool") then
                                tool.Parent = player.Character
                                tool:Activate()
                            end
                        end
                    end
                end
                wait(0.1)
            end
        end)
    end
end)

-- God Mode
CreateButton("Bat Tu", 80, function(on)
    if on then
        spawn(function()
            while on and player.Character do
                if player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid.MaxHealth = 99999
                    player.Character.Humanoid.Health = 99999
                end
                wait(0.1)
            end
        end)
    end
end)

-- ESP
CreateButton("ESP", 120, function(on)
    if on then
        spawn(function()
            while on do
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:FindFirstChild("Humanoid") and obj:FindFirstChild("Head") and obj ~= player.Character then
                        if not obj:FindFirstChild("ESP_Highlight") then
                            local hl = Instance.new("Highlight")
                            hl.Name = "ESP_Highlight"
                            hl.FillColor = Color3.fromRGB(255, 0, 0)
                            hl.FillTransparency = 0.5
                            hl.Parent = obj
                        end
                    end
                end
                wait(1)
            end
        end)
    else
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:FindFirstChild("ESP_Highlight") then
                obj.ESP_Highlight:Destroy()
            end
        end
    end
end)

-- Speed Hack
CreateButton("Speed Hack", 160, function(on)
    if on then
        spawn(function()
            while on and player.Character do
                if player.Character:FindFirstChild("Humanoid") then
                    player.Character.Humanoid.WalkSpeed = 50
                end
                wait(0.1)
            end
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = 16
            end
        end)
    end
end)

-- Kill Aura
CreateButton("Kill Aura", 200, function(on)
    if on then
        spawn(function()
            while on do
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:FindFirstChild("Humanoid") and obj.Humanoid.Health > 0 and obj ~= player.Character and obj:FindFirstChild("HumanoidRootPart") then
                            local dist = (player.Character.HumanoidRootPart.Position - obj.HumanoidRootPart.Position).Magnitude
                            if dist < 15 then
                                obj.Humanoid:TakeDamage(30)
                            end
                        end
                    end
                end
                wait(0.05)
            end
        end)
    end
end)

-- Fly
CreateButton("Fly", 240, function(on)
    if on then
        spawn(function()
            while on and player.Character do
                if player.Character:FindFirstChild("HumanoidRootPart") then
                    -- Bay lên khi giữ chuột trái
                    if mouse.Button1Down then
                        player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + Vector3.new(0, 1, 0)
                    end
                end
                wait(0.05)
            end
        end)
    end
end)

print("Apocalypse Hub iOS Loaded!")
