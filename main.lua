local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Создаем GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AimbotGUI"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game.CoreGui

-- Основное окно настроек
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0, 50, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Панель заголовка
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Aimbot Settings by IRIS_FECOKEV"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.Gotham
Title.TextSize = 14
Title.Parent = TitleBar

-- Кнопка сворачивания
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -30, 0, 0)
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 16
MinimizeButton.Parent = TitleBar

-- Контент
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -20, 1, -50)
ContentFrame.Position = UDim2.new(0, 10, 0, 40)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Переключатель aimbot
local ToggleFrame = Instance.new("Frame")
ToggleFrame.Size = UDim2.new(1, 0, 0, 30)
ToggleFrame.BackgroundTransparency = 1
ToggleFrame.Parent = ContentFrame

local ToggleLabel = Instance.new("TextLabel")
ToggleLabel.Size = UDim2.new(0, 150, 1, 0)
ToggleLabel.BackgroundTransparency = 1
ToggleLabel.Text = "Enable Aimbot"
ToggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
ToggleLabel.Font = Enum.Font.Gotham
ToggleLabel.TextSize = 12
ToggleLabel.Parent = ToggleFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 50, 0, 20)
ToggleButton.Position = UDim2.new(1, -50, 0, 5)
ToggleButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
ToggleButton.Text = "OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.Gotham
ToggleButton.TextSize = 10
ToggleButton.Parent = ToggleFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 10)
ToggleCorner.Parent = ToggleButton

-- Настройка радиуса
local RadiusFrame = Instance.new("Frame")
RadiusFrame.Size = UDim2.new(1, 0, 0, 50)
RadiusFrame.Position = UDim2.new(0, 0, 0, 40)
RadiusFrame.BackgroundTransparency = 1
RadiusFrame.Parent = ContentFrame

local RadiusLabel = Instance.new("TextLabel")
RadiusLabel.Size = UDim2.new(1, 0, 0, 20)
RadiusLabel.BackgroundTransparency = 1
RadiusLabel.Text = "Circle Radius: 100"
RadiusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
RadiusLabel.TextXAlignment = Enum.TextXAlignment.Left
RadiusLabel.Font = Enum.Font.Gotham
RadiusLabel.TextSize = 12
RadiusLabel.Parent = RadiusFrame

local RadiusSlider = Instance.new("Frame")
RadiusSlider.Size = UDim2.new(1, 0, 0, 20)
RadiusSlider.Position = UDim2.new(0, 0, 0, 25)
RadiusSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
RadiusSlider.Parent = RadiusFrame

local RadiusSliderCorner = Instance.new("UICorner")
RadiusSliderCorner.CornerRadius = UDim.new(0, 5)
RadiusSliderCorner.Parent = RadiusSlider

local RadiusFill = Instance.new("Frame")
RadiusFill.Size = UDim2.new(0.5, 0, 1, 0)
RadiusFill.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
RadiusFill.Parent = RadiusSlider

local RadiusFillCorner = Instance.new("UICorner")
RadiusFillCorner.CornerRadius = UDim.new(0, 5)
RadiusFillCorner.Parent = RadiusFill

local RadiusHandle = Instance.new("TextButton")
RadiusHandle.Size = UDim2.new(0, 10, 0, 20)
RadiusHandle.Position = UDim2.new(0.5, -5, 0, 0)
RadiusHandle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
RadiusHandle.Text = ""
RadiusHandle.Parent = RadiusSlider

local RadiusHandleCorner = Instance.new("UICorner")
RadiusHandleCorner.CornerRadius = UDim.new(0, 2)
RadiusHandleCorner.Parent = RadiusHandle

-- Настройки цвета
local ColorFrame = Instance.new("Frame")
ColorFrame.Size = UDim2.new(1, 0, 0, 80)
ColorFrame.Position = UDim2.new(0, 0, 0, 100)
ColorFrame.BackgroundTransparency = 1
ColorFrame.Parent = ContentFrame

local ColorLabel = Instance.new("TextLabel")
ColorLabel.Size = UDim2.new(1, 0, 0, 20)
ColorLabel.BackgroundTransparency = 1
ColorLabel.Text = "Circle Color"
ColorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
ColorLabel.TextXAlignment = Enum.TextXAlignment.Left
ColorLabel.Font = Enum.Font.Gotham
ColorLabel.TextSize = 12
ColorLabel.Parent = ColorFrame

-- Создаем кнопки цветов
local colors = {
    {Name = "Red", Color = Color3.fromRGB(255, 0, 0)},
    {Name = "Green", Color = Color3.fromRGB(0, 255, 0)},
    {Name = "Blue", Color = Color3.fromRGB(0, 100, 255)},
    {Name = "Yellow", Color = Color3.fromRGB(255, 255, 0)},
    {Name = "Purple", Color = Color3.fromRGB(255, 0, 255)},
    {Name = "White", Color = Color3.fromRGB(255, 255, 255)}
}

local ColorButtons = {}
for i, colorInfo in ipairs(colors) do
    local row = math.floor((i-1)/3)
    local col = (i-1) % 3
    
    local ColorButton = Instance.new("TextButton")
    ColorButton.Size = UDim2.new(0, 80, 0, 25)
    ColorButton.Position = UDim2.new(0, col * 85, 0, 25 + row * 30)
    ColorButton.BackgroundColor3 = colorInfo.Color
    ColorButton.Text = colorInfo.Name
    ColorButton.TextColor3 = (colorInfo.Color.R + colorInfo.Color.G + colorInfo.Color.B > 1.5) and Color3.new(0,0,0) or Color3.new(1,1,1)
    ColorButton.Font = Enum.Font.Gotham
    ColorButton.TextSize = 10
    ColorButton.Parent = ColorFrame
    
    local ColorButtonCorner = Instance.new("UICorner")
    ColorButtonCorner.CornerRadius = UDim.new(0, 5)
    ColorButtonCorner.Parent = ColorButton
    
    ColorButtons[i] = {Button = ColorButton, Color = colorInfo.Color}
end

-- Кнопка активации aimbot (перемещаемая)
local AimButton = Instance.new("TextButton")
AimButton.Size = UDim2.new(0, 60, 0, 60)
AimButton.Position = UDim2.new(0, 200, 0, 200)
AimButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
AimButton.Text = "AIM"
AimButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AimButton.Font = Enum.Font.GothamBold
AimButton.TextSize = 14
AimButton.Parent = ScreenGui

local AimButtonCorner = Instance.new("UICorner")
AimButtonCorner.CornerRadius = UDim.new(0, 30)
AimButtonCorner.Parent = AimButton

-- Переменные
local AimbotEnabled = false
local AutoAimEnabled = false
local CircleRadius = 100
local CircleColor = Color3.fromRGB(255, 0, 0)

-- Создаем круг (используем Drawing API)
local Circle
local DrawingSupported = pcall(function()
    Circle = Drawing.new("Circle")
    Circle.Visible = false
    Circle.Radius = CircleRadius
    Circle.Color = CircleColor
    Circle.Thickness = 2
    Circle.Transparency = 1
    Circle.Position = workspace.CurrentCamera.ViewportSize / 2
end)

if not DrawingSupported then
    warn("Drawing API not supported! Circle will not be visible.")
end

-- Функции для работы с игроками
local function IsPlayerValid(player)
    if player == LocalPlayer then return false end
    if not player.Character then return false end
    
    local humanoid = player.Character:FindFirstChild("Humanoid")
    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    
    return humanoid and humanoid.Health > 0 and rootPart
end

local function GetClosestPlayerInCircle()
    if not Circle then return nil end
    
    local closestPlayer = nil
    local closestDistance = CircleRadius
    local circleCenter = workspace.CurrentCamera.ViewportSize / 2
    
    for _, player in pairs(Players:GetPlayers()) do
        if IsPlayerValid(player) then
            local rootPart = player.Character.HumanoidRootPart
            local screenPoint, visible = workspace.CurrentCamera:WorldToScreenPoint(rootPart.Position)
            
            if visible then
                local distance = (Vector2.new(screenPoint.X, screenPoint.Y) - circleCenter).Magnitude
                if distance <= CircleRadius and distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end
    
    return closestPlayer
end

local function AimAtPlayer(player)
    if IsPlayerValid(player) then
        local targetPos = player.Character.HumanoidRootPart.Position
        local camera = workspace.CurrentCamera
        
        -- Мгновенное наведение
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, targetPos)
        return true
    end
    return false
end

-- Функции для GUI
local function MakeDraggable(gui, handle)
    local dragging = false
    local dragInput, dragStart
    
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(
                gui.Position.X.Scale,
                gui.Position.X.Offset + delta.X,
                gui.Position.Y.Scale,
                gui.Position.Y.Offset + delta.Y
            )
            dragStart = input.Position
        end
    end)
end

-- Делаем окна перемещаемыми
MakeDraggable(MainFrame, TitleBar)
MakeDraggable(AimButton, AimButton)

-- Обработчики событий
ToggleButton.MouseButton1Click:Connect(function()
    AimbotEnabled = not AimbotEnabled
    if AimbotEnabled then
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        ToggleButton.Text = "ON"
        if Circle then
            Circle.Visible = true
        end
    else
        ToggleButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        ToggleButton.Text = "OFF"
        if Circle then
            Circle.Visible = false
        end
        -- Выключаем авто-аим при выключении основного aimbot
        AutoAimEnabled = false
        AimButton.Text = "AIM"
        AimButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    end
end)

-- Слайдер радиуса
local radiusDragging = false
RadiusHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        radiusDragging = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        radiusDragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if radiusDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local mousePos = UserInputService:GetMouseLocation()
        local sliderAbsolutePos = RadiusSlider.AbsolutePosition
        local sliderAbsoluteSize = RadiusSlider.AbsoluteSize
        
        local relativeX = math.clamp((mousePos.X - sliderAbsolutePos.X) / sliderAbsoluteSize.X, 0, 1)
        CircleRadius = math.floor(50 + relativeX * 1950) -- От 50 до 2000
        
        RadiusFill.Size = UDim2.new(relativeX, 0, 1, 0)
        RadiusHandle.Position = UDim2.new(relativeX, -5, 0, 0)
        RadiusLabel.Text = "Circle Radius: " .. CircleRadius
        
        if Circle then
            Circle.Radius = CircleRadius
        end
    end
end)

-- Кнопки цветов
for _, colorButton in ipairs(ColorButtons) do
    colorButton.Button.MouseButton1Click:Connect(function()
        CircleColor = colorButton.Color
        if Circle then
            Circle.Color = CircleColor
        end
    end)
end

-- Сворачивание окна
local minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    
    if minimized then
        local tween = TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 300, 0, 30)})
        tween:Play()
        MinimizeButton.Text = "+"
    else
        local tween = TweenService:Create(MainFrame, tweenInfo, {Size = UDim2.new(0, 300, 0, 350)})
        tween:Play()
        MinimizeButton.Text = "-"
    end
end)

-- Активация aimbot - ОДИН КЛИК ВКЛЮЧАЕТ АВТО-АИМ
AimButton.MouseButton1Click:Connect(function()
    if not AimbotEnabled then
        -- Если aimbot выключен, включаем его и авто-аим
        AimbotEnabled = true
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        ToggleButton.Text = "ON"
        if Circle then
            Circle.Visible = true
        end
    end
    
    -- Переключаем авто-аим
    AutoAimEnabled = not AutoAimEnabled
    
    if AutoAimEnabled then
        AimButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        AimButton.Text = "AUTO\nAIM"
    else
        AimButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        AimButton.Text = "AIM"
    end
end)

-- Автоматическое обновление позиции круга
RunService.RenderStepped:Connect(function()
    if Circle then
        Circle.Position = workspace.CurrentCamera.ViewportSize / 2
        
        -- Автоматическое наведение, если включен авто-аим
        if AimbotEnabled and AutoAimEnabled then
            local targetPlayer = GetClosestPlayerInCircle()
            if targetPlayer then
                AimAtPlayer(targetPlayer)
            end
        end
    end
end)

-- Автоматическое отслеживание игроков
local function TrackPlayer(player)
    if player == LocalPlayer then return end
    
    local function onCharacterAdded(character)
        if character then
            local humanoid = character:WaitForChild("Humanoid", 5)
            if humanoid then
                humanoid.Died:Connect(function()
                    -- Игрок умер
                end)
            end
        end
    end
    
    if player.Character then
        onCharacterAdded(player.Character)
    end
    
    player.CharacterAdded:Connect(onCharacterAdded)
end

-- Инициализация отслеживания игроков
for _, player in pairs(Players:GetPlayers()) do
    TrackPlayer(player)
end

Players.PlayerAdded:Connect(TrackPlayer)

Players.PlayerRemoving:Connect(function(player)
    -- Игрок вышел
end)

print("Aimbot GUI loaded successfully!")
print("Controls:")
print("- Drag windows to move them")
print("- Click AIM button once to enable AUTO AIM")
print("- Circle radius up to 2000 pixels")
print("- Adjust settings in the settings window")
