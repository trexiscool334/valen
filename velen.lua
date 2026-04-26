-- Steal A Valentino | Save & Teleport Script
-- Click SavePos button to save your position
-- Click TpBack button to teleport to saved position

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Saved position storage
local savedPosition = nil

-- Create the GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SaveTPGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 180, 0, 110)
Frame.Position = UDim2.new(0, 10, 0.5, -55)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "💾 Save & TP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- Save Position Button
local SaveBtn = Instance.new("TextButton")
SaveBtn.Size = UDim2.new(0.85, 0, 0, 30)
SaveBtn.Position = UDim2.new(0.075, 0, 0, 35)
SaveBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 100)
SaveBtn.Text = "📌 Save Position"
SaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SaveBtn.TextScaled = true
SaveBtn.Font = Enum.Font.GothamBold
SaveBtn.BorderSizePixel = 0
SaveBtn.Parent = Frame

local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(0, 8)
UICorner2.Parent = SaveBtn

-- Teleport Back Button
local TpBtn = Instance.new("TextButton")
TpBtn.Size = UDim2.new(0.85, 0, 0, 30)
TpBtn.Position = UDim2.new(0.075, 0, 0, 72)
TpBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 220)
TpBtn.Text = "🚀 Teleport Back"
TpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TpBtn.TextScaled = true
TpBtn.Font = Enum.Font.GothamBold
TpBtn.BorderSizePixel = 0
TpBtn.Parent = Frame

local UICorner3 = Instance.new("UICorner")
UICorner3.CornerRadius = UDim.new(0, 8)
UICorner3.Parent = TpBtn

-- Button Logic
SaveBtn.MouseButton1Click:Connect(function()
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        savedPosition = character.HumanoidRootPart.CFrame
        SaveBtn.Text = "✅ Saved!"
        SaveBtn.BackgroundColor3 = Color3.fromRGB(30, 130, 70)
        task.delay(1.5, function()
            SaveBtn.Text = "📌 Save Position"
            SaveBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 100)
        end)
    end
end)

TpBtn.MouseButton1Click:Connect(function()
    local character = LocalPlayer.Character
    if savedPosition and character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = savedPosition
        TpBtn.Text = "✅ Teleported!"
        TpBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 160)
        task.delay(1.5, function()
            TpBtn.Text = "🚀 Teleport Back"
            TpBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 220)
        end)
    elseif not savedPosition then
        TpBtn.Text = "⚠️ No save yet!"
        TpBtn.BackgroundColor3 = Color3.fromRGB(200, 80, 50)
        task.delay(1.5, function()
            TpBtn.Text = "🚀 Teleport Back"
            TpBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 220)
        end)
    end
end)