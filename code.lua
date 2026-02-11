-- Cry Lagger GUI Script V2
-- Enhanced visual lag simulator with red theme

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Clean up existing GUI
if PlayerGui:FindFirstChild("CryLagger") then
    PlayerGui:FindFirstChild("CryLagger"):Destroy()
end

-- Variables
local packetCount = 0
local activeConnections = {}
local targetMode = "All"
local selectedPlayers = {} -- For tracking selected players
local guiVisible = true

-- Create main ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CryLagger"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- Toggle Button (Red Circle)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 60, 0, 60)
ToggleButton.Position = UDim2.new(0, 20, 0.5, -30)
ToggleButton.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
ToggleButton.BorderSizePixel = 0
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "CL"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 20
ToggleButton.ZIndex = 10
ToggleButton.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 50, 50)
ToggleStroke.Thickness = 3
ToggleStroke.Parent = ToggleButton

local ToggleGradient = Instance.new("UIGradient")
ToggleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 20, 20))
}
ToggleGradient.Rotation = 45
ToggleGradient.Parent = ToggleButton

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 380, 0, 520)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -260)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(200, 30, 30)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- Shadow effect
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(1, 30, 1, 30)
Shadow.Position = UDim2.new(0, -15, 0, -15)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.5
Shadow.ZIndex = 0
Shadow.Parent = MainFrame

-- Make draggable
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(200, 25, 25)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 20)
TitleCorner.Parent = TitleBar

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 30, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 20, 20))
}
TitleGradient.Rotation = 90
TitleGradient.Parent = TitleBar

-- Title fix for bottom corners
local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 20)
TitleFix.Position = UDim2.new(0, 0, 1, -20)
TitleFix.BackgroundColor3 = Color3.fromRGB(160, 20, 20)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

-- Title Text
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "CRY LAGGER"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 24
Title.TextStrokeTransparency = 0.5
Title.Parent = TitleBar

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Position = UDim2.new(1, -42, 0, 7)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 40, 40)
CloseButton.BorderSizePixel = 0
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 24
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 10)
CloseCorner.Parent = CloseButton

-- Content Frame
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -20, 1, -70)
ContentFrame.Position = UDim2.new(0, 10, 0, 60)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Packet Counter Display
local PacketDisplay = Instance.new("TextLabel")
PacketDisplay.Name = "PacketDisplay"
PacketDisplay.Size = UDim2.new(1, 0, 0, 45)
PacketDisplay.Position = UDim2.new(0, 0, 0, 0)
PacketDisplay.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PacketDisplay.BorderSizePixel = 0
PacketDisplay.Font = Enum.Font.GothamBold
PacketDisplay.Text = "Packet 0"
PacketDisplay.TextColor3 = Color3.fromRGB(255, 60, 60)
PacketDisplay.TextSize = 20
PacketDisplay.Parent = ContentFrame

local PacketCorner = Instance.new("UICorner")
PacketCorner.CornerRadius = UDim.new(0, 12)
PacketCorner.Parent = PacketDisplay

local PacketStroke = Instance.new("UIStroke")
PacketStroke.Color = Color3.fromRGB(255, 40, 40)
PacketStroke.Thickness = 2
PacketStroke.Transparency = 0.7
PacketStroke.Parent = PacketDisplay

-- Packet Button
local PacketButton = Instance.new("TextButton")
PacketButton.Name = "PacketButton"
PacketButton.Size = UDim2.new(1, 0, 0, 50)
PacketButton.Position = UDim2.new(0, 0, 0, 55)
PacketButton.BackgroundColor3 = Color3.fromRGB(220, 35, 35)
PacketButton.BorderSizePixel = 0
PacketButton.Font = Enum.Font.GothamBold
PacketButton.Text = "⚡ PACKET"
PacketButton.TextColor3 = Color3.fromRGB(255, 255, 255)
PacketButton.TextSize = 20
PacketButton.Parent = ContentFrame

local PacketBtnCorner = Instance.new("UICorner")
PacketBtnCorner.CornerRadius = UDim.new(0, 12)
PacketBtnCorner.Parent = PacketButton

local PacketBtnGradient = Instance.new("UIGradient")
PacketBtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 30, 30))
}
PacketBtnGradient.Rotation = 90
PacketBtnGradient.Parent = PacketButton

-- Target Mode Label
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Name = "TargetLabel"
TargetLabel.Size = UDim2.new(1, 0, 0, 30)
TargetLabel.Position = UDim2.new(0, 0, 0, 115)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Font = Enum.Font.GothamBold
TargetLabel.Text = "TARGET MODE"
TargetLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
TargetLabel.TextSize = 16
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.Parent = ContentFrame

-- Target Buttons Container
local TargetContainer = Instance.new("Frame")
TargetContainer.Name = "TargetContainer"
TargetContainer.Size = UDim2.new(1, 0, 0, 45)
TargetContainer.Position = UDim2.new(0, 0, 0, 145)
TargetContainer.BackgroundTransparency = 1
TargetContainer.Parent = ContentFrame

-- All Button
local AllButton = Instance.new("TextButton")
AllButton.Name = "AllButton"
AllButton.Size = UDim2.new(0.48, 0, 1, 0)
AllButton.Position = UDim2.new(0, 0, 0, 0)
AllButton.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
AllButton.BorderSizePixel = 0
AllButton.Font = Enum.Font.GothamBold
AllButton.Text = "ALL"
AllButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AllButton.TextSize = 16
AllButton.Parent = TargetContainer

local AllCorner = Instance.new("UICorner")
AllCorner.CornerRadius = UDim.new(0, 10)
AllCorner.Parent = AllButton

local AllStroke = Instance.new("UIStroke")
AllStroke.Color = Color3.fromRGB(255, 60, 60)
AllStroke.Thickness = 2
AllStroke.Parent = AllButton

-- Nearest Button
local NearestButton = Instance.new("TextButton")
NearestButton.Name = "NearestButton"
NearestButton.Size = UDim2.new(0.48, 0, 1, 0)
NearestButton.Position = UDim2.new(0.52, 0, 0, 0)
NearestButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
NearestButton.BorderSizePixel = 0
NearestButton.Font = Enum.Font.GothamBold
NearestButton.Text = "NEAREST"
NearestButton.TextColor3 = Color3.fromRGB(200, 200, 200)
NearestButton.TextSize = 16
NearestButton.Parent = TargetContainer

local NearestCorner = Instance.new("UICorner")
NearestCorner.CornerRadius = UDim.new(0, 10)
NearestCorner.Parent = NearestButton

local NearestStroke = Instance.new("UIStroke")
NearestStroke.Color = Color3.fromRGB(100, 100, 100)
NearestStroke.Thickness = 2
NearestStroke.Parent = NearestButton

-- Player List Label
local PlayerListLabel = Instance.new("TextLabel")
PlayerListLabel.Name = "PlayerListLabel"
PlayerListLabel.Size = UDim2.new(1, 0, 0, 30)
PlayerListLabel.Position = UDim2.new(0, 0, 0, 200)
PlayerListLabel.BackgroundTransparency = 1
PlayerListLabel.Font = Enum.Font.GothamBold
PlayerListLabel.Text = "PLAYER LIST"
PlayerListLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
PlayerListLabel.TextSize = 16
PlayerListLabel.TextXAlignment = Enum.TextXAlignment.Left
PlayerListLabel.Parent = ContentFrame

local PlayerListFrame = Instance.new("ScrollingFrame")
PlayerListFrame.Name = "PlayerListFrame"
PlayerListFrame.Size = UDim2.new(1, 0, 0, 140)
PlayerListFrame.Position = UDim2.new(0, 0, 0, 230)
PlayerListFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PlayerListFrame.BorderSizePixel = 0
PlayerListFrame.ScrollBarThickness = 6
PlayerListFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 30, 30)
PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerListFrame.Parent = ContentFrame

local PlayerListCorner = Instance.new("UICorner")
PlayerListCorner.CornerRadius = UDim.new(0, 12)
PlayerListCorner.Parent = PlayerListFrame

local PlayerListStroke = Instance.new("UIStroke")
PlayerListStroke.Color = Color3.fromRGB(200, 30, 30)
PlayerListStroke.Thickness = 2
PlayerListStroke.Transparency = 0.7
PlayerListStroke.Parent = PlayerListFrame

local PlayerListLayout = Instance.new("UIListLayout")
PlayerListLayout.Padding = UDim.new(0, 5)
PlayerListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
PlayerListLayout.Parent = PlayerListFrame

local PlayerListPadding = Instance.new("UIPadding")
PlayerListPadding.PaddingTop = UDim.new(0, 5)
PlayerListPadding.PaddingBottom = UDim.new(0, 5)
PlayerListPadding.Parent = PlayerListFrame

-- Crash Button
local CrashButton = Instance.new("TextButton")
CrashButton.Name = "CrashButton"
CrashButton.Size = UDim2.new(1, 0, 0, 50)
CrashButton.Position = UDim2.new(0, 0, 0, 380)
CrashButton.BackgroundColor3 = Color3.fromRGB(160, 20, 20)
CrashButton.BorderSizePixel = 0
CrashButton.Font = Enum.Font.GothamBold
CrashButton.Text = "💥 CRASH (REAL)"
CrashButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CrashButton.TextSize = 18
CrashButton.Parent = ContentFrame

local CrashCorner = Instance.new("UICorner")
CrashCorner.CornerRadius = UDim.new(0, 12)
CrashCorner.Parent = CrashButton

local CrashGradient = Instance.new("UIGradient")
CrashGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 25, 25)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 15, 15))
}
CrashGradient.Rotation = 90
CrashGradient.Parent = CrashButton

-- Functions
local function clearConnections()
    for _, connection in pairs(activeConnections) do
        if connection.Beam then connection.Beam:Destroy() end
        if connection.Att0 then connection.Att0:Destroy() end
        if connection.Att1 then connection.Att1:Destroy() end
        if connection.Ball then connection.Ball:Destroy() end
    end
    activeConnections = {}
end

local function createConnection(targetPlayer)
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local myTorso = LocalPlayer.Character.HumanoidRootPart
    local theirTorso = targetPlayer.Character.HumanoidRootPart
    
    -- Create attachments
    local att0 = Instance.new("Attachment")
    att0.Parent = myTorso
    
    local att1 = Instance.new("Attachment")
    att1.Parent = theirTorso
    
    -- Create beam
    local beam = Instance.new("Beam")
    beam.Attachment0 = att0
    beam.Attachment1 = att1
    beam.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
    beam.Width0 = 0.4
    beam.Width1 = 0.4
    beam.FaceCamera = true
    beam.Transparency = NumberSequence.new(0.3)
    beam.LightEmission = 1
    beam.LightInfluence = 0
    beam.Parent = myTorso
    
    -- Create red ball in middle
    local ball = Instance.new("Part")
    ball.Name = "LagBall"
    ball.Shape = Enum.PartType.Ball
    ball.Size = Vector3.new(1.5, 1.5, 1.5)
    ball.Color = Color3.fromRGB(255, 0, 0)
    ball.Material = Enum.Material.Neon
    ball.Anchored = true
    ball.CanCollide = false
    ball.CastShadow = false
    ball.Transparency = 0.2
    ball.Parent = workspace
    
    -- Add glow effect
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(255, 0, 0)
    light.Brightness = 2
    light.Range = 15
    light.Parent = ball
    
    local connection = {
        Player = targetPlayer,
        Beam = beam,
        Att0 = att0,
        Att1 = att1,
        Ball = ball
    }
    
    table.insert(activeConnections, connection)
end

local function updateConnections()
    clearConnections() -- Clear old connections first
    
    if targetMode == "All" then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                createConnection(player)
            end
        end
    elseif targetMode == "Nearest" then
        local nearestPlayer = nil
        local shortestDistance = math.huge
        
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                    if distance < shortestDistance then
                        shortestDistance = distance
                        nearestPlayer = player
                    end
                end
            end
        end
        
        if nearestPlayer then
            createConnection(nearestPlayer)
        end
    else
        -- Specific player
        local player = Players:FindFirstChild(targetMode)
        if player and player ~= LocalPlayer then
            createConnection(player)
        end
    end
end

-- Update ball positions to be exactly in the middle
RunService.Heartbeat:Connect(function()
    for i, connection in pairs(activeConnections) do
        if connection.Ball and connection.Att0 and connection.Att1 then
            if connection.Att0.Parent and connection.Att1.Parent then
                local pos0 = connection.Att0.WorldPosition
                local pos1 = connection.Att1.WorldPosition
                connection.Ball.Position = (pos0 + pos1) / 2
            else
                -- Clean up if attachment parents are gone
                if connection.Beam then connection.Beam:Destroy() end
                if connection.Att0 then connection.Att0:Destroy() end
                if connection.Att1 then connection.Att1:Destroy() end
                if connection.Ball then connection.Ball:Destroy() end
                table.remove(activeConnections, i)
            end
        end
    end
end)

-- Packet Button Click
PacketButton.MouseButton1Click:Connect(function()
    packetCount = packetCount + 1
    PacketDisplay.Text = "Packet " .. tostring(packetCount)
    
    -- Visual feedback
    local tween = TweenService:Create(PacketButton, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(255, 60, 60)})
    tween:Play()
    tween.Completed:Wait()
    TweenService:Create(PacketButton, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(220, 35, 35)}):Play()
    
    updateConnections()
end)

-- Target Mode Buttons
AllButton.MouseButton1Click:Connect(function()
    targetMode = "All"
    AllButton.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
    AllButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    AllStroke.Color = Color3.fromRGB(255, 60, 60)
    
    NearestButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    NearestButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    NearestStroke.Color = Color3.fromRGB(100, 100, 100)
    
    -- Update player list buttons
    for _, button in pairs(PlayerListFrame:GetChildren()) do
        if button:IsA("TextButton") then
            button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            button.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
    end
    
    updateConnections()
end)

NearestButton.MouseButton1Click:Connect(function()
    targetMode = "Nearest"
    NearestButton.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
    NearestButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    NearestStroke.Color = Color3.fromRGB(255, 60, 60)
    
    AllButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    AllButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    AllStroke.Color = Color3.fromRGB(100, 100, 100)
    
    -- Update player list buttons
    for _, button in pairs(PlayerListFrame:GetChildren()) do
        if button:IsA("TextButton") then
            button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            button.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
    end
    
    updateConnections()
end)

-- Crash Button (Visual Effect)
CrashButton.MouseButton1Click:Connect(function()
    for i = 1, 25 do
        task.spawn(function()
            updateConnections()
            task.wait(0.03)
        end)
    end
    
    -- Visual feedback
    local tween = TweenService:Create(CrashButton, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 40, 40)})
    tween:Play()
    task.wait(0.5)
    TweenService:Create(CrashButton, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(160, 20, 20)}):Play()
end)

-- Close Button
CloseButton.MouseButton1Click:Connect(function()
    clearConnections()
    ScreenGui:Destroy()
end)

-- Toggle Button
ToggleButton.MouseButton1Click:Connect(function()
    guiVisible = not guiVisible
    
    if guiVisible then
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 380, 0, 520)
        }):Play()
        MainFrame.Visible
