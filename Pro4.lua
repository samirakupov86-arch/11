-- ═══════════════════════════════════════════════════════════════════
-- ULTRA HUB | FLY + FLING + ESP | АДАПТИВНАЯ ВЕРСИЯ
-- ═══════════════════════════════════════════════════════════════════

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "UltraHub"
screenGui.ResetOnSpawn = false
screenGui.Parent = game:GetService("CoreGui")

-- ═══════════════════════════════════════════════════════════════════
-- ОПРЕДЕЛЕНИЕ УСТРОЙСТВА
-- ═══════════════════════════════════════════════════════════════════
local screenSize = game:GetService("CoreGui").AbsoluteSize
local deviceType = "unknown"
local selectedDevice = nil

-- Определяем устройство по размеру экрана
if screenSize.X < 600 then
    deviceType = "phone_small"      -- Маленький телефон (< 6 дюймов)
elseif screenSize.X >= 600 and screenSize.X < 800 then
    deviceType = "phone_large"      -- Большой телефон (6-7 дюймов)
elseif screenSize.X >= 800 and screenSize.X < 1200 then
    deviceType = "tablet_small"     -- Маленький планшет
elseif screenSize.X >= 1200 then
    deviceType = "tablet_large"     -- Большой планшет / iPad
end

-- ═══════════════════════════════════════════════════════════════════
-- РАЗМЕРЫ ДЛЯ РАЗНЫХ УСТРОЙСТВ
-- ═══════════════════════════════════════════════════════════════════
local sizes = {
    phone_small = {
        menuWidth = 280,
        menuHeight = 520,
        buttonSize = 55,
        joystickSize = 110,
        knobSize = 45,
        fontSize = 16,
        titleSize = 28,
        headerHeight = 40,
        toggleHeight = 45,
        sliderHeight = 60,
        espBoxSize = {3, 4, 1.5},
        cornerRadius = 10,
    },
    phone_large = {
        menuWidth = 320,
        menuHeight = 560,
        buttonSize = 65,
        joystickSize = 130,
        knobSize = 55,
        fontSize = 18,
        titleSize = 32,
        headerHeight = 45,
        toggleHeight = 50,
        sliderHeight = 65,
        espBoxSize = {3.5, 4.5, 1.8},
        cornerRadius = 12,
    },
    tablet_small = {
        menuWidth = 380,
        menuHeight = 620,
        buttonSize = 75,
        joystickSize = 150,
        knobSize = 65,
        fontSize = 20,
        titleSize = 36,
        headerHeight = 50,
        toggleHeight = 55,
        sliderHeight = 70,
        espBoxSize = {4, 5, 2},
        cornerRadius = 14,
    },
    tablet_large = {
        menuWidth = 450,
        menuHeight = 680,
        buttonSize = 85,
        joystickSize = 170,
        knobSize = 75,
        fontSize = 22,
        titleSize = 40,
        headerHeight = 55,
        toggleHeight = 60,
        sliderHeight = 75,
        espBoxSize = {4.5, 5.5, 2.2},
        cornerRadius = 16,
    },
}

-- Цвета темы
local themeColors = {
    red = Color3.fromRGB(220, 50, 50),
    blue = Color3.fromRGB(0, 150, 255),
    white = Color3.fromRGB(255, 255, 255),
    black = Color3.fromRGB(30, 30, 40),
}

local currentTheme = "blue"  -- тема по умолчанию

-- ═══════════════════════════════════════════════════════════════════
-- ЭКРАН ВЫБОРА УСТРОЙСТВА
-- ═══════════════════════════════════════════════════════════════════
local selectionScreen = Instance.new("Frame")
selectionScreen.Size = UDim2.new(0.9, 0, 0.7, 0)
selectionScreen.Position = UDim2.new(0.05, 0, 0.15, 0)
selectionScreen.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
selectionScreen.BackgroundTransparency = 0.15
selectionScreen.BorderSizePixel = 0
selectionScreen.Visible = true
selectionScreen.Parent = screenGui

local selectionCorner = Instance.new("UICorner")
selectionCorner.CornerRadius = UDim.new(0, 20)
selectionCorner.Parent = selectionScreen

local selectionStroke = Instance.new("UIStroke")
selectionStroke.Color = Color3.fromRGB(0, 200, 255)
selectionStroke.Thickness = 2
selectionStroke.Transparency = 0.3
selectionStroke.Parent = selectionScreen

local selectionTitle = Instance.new("TextLabel")
selectionTitle.Size = UDim2.new(1, 0, 0, 60)
selectionTitle.Position = UDim2.new(0, 0, 0, 0)
selectionTitle.BackgroundTransparency = 1
selectionTitle.Text = "ВЫБЕРИ УСТРОЙСТВО"
selectionTitle.TextColor3 = Color3.fromRGB(0, 200, 255)
selectionTitle.TextScaled = true
selectionTitle.Font = Enum.Font.GothamBold
selectionTitle.Parent = selectionScreen

local selectionSub = Instance.new("TextLabel")
selectionSub.Size = UDim2.new(1, 0, 0, 30)
selectionSub.Position = UDim2.new(0, 0, 0, 55)
selectionSub.BackgroundTransparency = 1
selectionSub.Text = "АДАПТАЦИЯ МЕНЮ И ШРИФТОВ"
selectionSub.TextColor3 = Color3.fromRGB(150, 150, 200)
selectionSub.TextScaled = true
selectionSub.Font = Enum.Font.Gotham
selectionSub.Parent = selectionScreen

-- Кнопки выбора устройств
local deviceButtons = {}
local devices = {
    {name = "📱 МАЛЕНЬКИЙ ТЕЛЕФОН", id = "phone_small", desc = "до 6 дюймов", color = Color3.fromRGB(100, 200, 255)},
    {name = "📱 БОЛЬШОЙ ТЕЛЕФОН", id = "phone_large", desc = "6-7 дюймов", color = Color3.fromRGB(0, 200, 255)},
    {name = "📟 МАЛЕНЬКИЙ ПЛАНШЕТ", id = "tablet_small", desc = "8-10 дюймов", color = Color3.fromRGB(150, 100, 255)},
    {name = "📟 БОЛЬШОЙ ПЛАНШЕТ", id = "tablet_large", desc = "10+ дюймов", color = Color3.fromRGB(200, 100, 255)},
}

for i, device in ipairs(devices) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 70)
    btn.Position = UDim2.new(0.1, 0, 0.2 + (i-1) * 0.16, 0)
    btn.BackgroundColor3 = device.color
    btn.BackgroundTransparency = 0.85
    btn.Text = device.name .. "\n" .. device.desc
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = selectionScreen
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 15)
    btnCorner.Parent = btn
    
    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = device.color
    btnStroke.Thickness = 2
    btnStroke.Transparency = 0.5
    btnStroke.Parent = btn
    
    deviceButtons[device.id] = btn
    
    btn.MouseButton1Click:Connect(function()
        selectedDevice = device.id
        for _, b in pairs(deviceButtons) do
            b.BackgroundTransparency = 0.85
            b.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        btn.BackgroundTransparency = 0.3
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        
        task.wait(0.3)
        selectionScreen.Visible = false
        createMainMenu(selectedDevice)
    end)
end

-- Автоопределение (кнопка)
local autoDetectBtn = Instance.new("TextButton")
autoDetectBtn.Size = UDim2.new(0.6, 0, 0, 50)
autoDetectBtn.Position = UDim2.new(0.2, 0, 0.88, 0)
autoDetectBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
autoDetectBtn.BackgroundTransparency = 0.3
autoDetectBtn.Text = "🔍 АВТООПРЕДЕЛЕНИЕ (" .. deviceType .. ")"
autoDetectBtn.TextColor3 = Color3.new(1, 1, 1)
autoDetectBtn.TextScaled = true
autoDetectBtn.Font = Enum.Font.GothamBold
autoDetectBtn.Parent = selectionScreen

local autoCorner = Instance.new("UICorner")
autoCorner.CornerRadius = UDim.new(0, 12)
autoCorner.Parent = autoDetectBtn

autoDetectBtn.MouseButton1Click:Connect(function()
    selectedDevice = deviceType
    selectionScreen.Visible = false
    createMainMenu(selectedDevice)
end)

-- ═══════════════════════════════════════════════════════════════════
-- ФУНКЦИЯ ОБНОВЛЕНИЯ ЦВЕТА МЕНЮ
-- ═══════════════════════════════════════════════════════════════════
local function updateMenuTheme(themeName, menuPanel, menuButton, title, tabButtons, closeBtn)
    local color = themeColors[themeName]
    currentTheme = themeName
    
    if menuButton then
        menuButton.BackgroundColor3 = color
        menuButton.BackgroundTransparency = 0.2
    end
    
    if menuPanel and menuPanel:FindFirstChild("UIStroke") then
        menuPanel.UIStroke.Color = color
    end
    
    if title then
        title.BackgroundColor3 = color
        title.BackgroundTransparency = 0.2
    end
    
    if closeBtn then
        closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    end
    
    if tabButtons then
        for _, btn in pairs(tabButtons) do
            btn.BackgroundColor3 = color
        end
    end
end

-- ═══════════════════════════════════════════════════════════════════
-- СОЗДАНИЕ ОСНОВНОГО МЕНЮ
-- ═══════════════════════════════════════════════════════════════════
local currentSize = nil
local menuButton = nil
local menuPanel = nil
local joystickBg = nil
local joystickKnob = nil
local currentTabButtons = {}

function createMainMenu(device)
    currentSize = sizes[device]
    
    -- ═══════════════════════════════════════════════════════════════
    -- КНОПКА МЕНЮ
    -- ═══════════════════════════════════════════════════════════════
    menuButton = Instance.new("ImageButton")
    menuButton.Size = UDim2.new(0, currentSize.buttonSize, 0, currentSize.buttonSize)
    menuButton.Position = UDim2.new(0.02, 0, 0.85, 0)
    menuButton.BackgroundColor3 = themeColors[currentTheme]
    menuButton.BackgroundTransparency = 0.2
    menuButton.BorderSizePixel = 0
    menuButton.Image = "rbxassetid://3926305904"
    menuButton.Parent = screenGui
    
    local menuCorner = Instance.new("UICorner")
    menuCorner.CornerRadius = UDim.new(1, 0)
    menuCorner.Parent = menuButton
    
    local menuText = Instance.new("TextLabel")
    menuText.Size = UDim2.new(1, 0, 1, 0)
    menuText.BackgroundTransparency = 1
    menuText.Text = "MENU"
    menuText.TextColor3 = Color3.new(1, 1, 1)
    menuText.TextScaled = true
    menuText.Font = Enum.Font.GothamBold
    menuText.Parent = menuButton
    
    -- ═══════════════════════════════════════════════════════════════
    -- ПАНЕЛЬ МЕНЮ
    -- ═══════════════════════════════════════════════════════════════
    menuPanel = Instance.new("Frame")
    menuPanel.Size = UDim2.new(0, currentSize.menuWidth, 0, currentSize.menuHeight)
    menuPanel.Position = UDim2.new(0.5, -currentSize.menuWidth/2, 0.5, -currentSize.menuHeight/2)
    menuPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    menuPanel.BackgroundTransparency = 0.1
    menuPanel.BorderSizePixel = 0
    menuPanel.Visible = false
    menuPanel.Parent = screenGui
    
    local panelCorner = Instance.new("UICorner")
    panelCorner.CornerRadius = UDim.new(0, currentSize.cornerRadius)
    panelCorner.Parent = menuPanel
    
    local panelStroke = Instance.new("UIStroke")
    panelStroke.Color = themeColors[currentTheme]
    panelStroke.Thickness = 2
    panelStroke.Transparency = 0.5
    panelStroke.Parent = menuPanel
    
    -- Заголовок
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, currentSize.headerHeight)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = themeColors[currentTheme]
    title.BackgroundTransparency = 0.2
    title.Text = "ULTRA HUB"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = menuPanel
    
    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, currentSize.cornerRadius)
    titleCorner.Parent = title
    
    -- Кнопка закрытия
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, currentSize.buttonSize * 0.55, 0, currentSize.buttonSize * 0.55)
    closeBtn.Position = UDim2.new(1, -currentSize.buttonSize * 0.65, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeBtn.BackgroundTransparency = 0.3
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = menuPanel
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(1, 0)
    closeCorner.Parent = closeBtn
    
    -- ═══════════════════════════════════════════════════════════════
    -- ВКЛАДКИ (4 вкладки: ПОЛЁТ, ФЛИНГ, ВИЗУАЛ, НАСТРОЙКИ)
    -- ═══════════════════════════════════════════════════════════════
    local tabButtons = {}
    local tabContents = {}
    local tabs = {"ПОЛЁТ", "ФЛИНГ", "ВИЗУАЛ", "НАСТРОЙКИ"}
    local tabHeight = currentSize.headerHeight - 5
    
    for i, tabName in ipairs(tabs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.25, 0, 0, tabHeight)
        btn.Position = UDim2.new(0.25 * (i-1), 0, 0, currentSize.headerHeight)
        btn.BackgroundColor3 = themeColors[currentTheme]
        btn.BackgroundTransparency = 0.5
        btn.Text = tabName
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.TextScaled = true
        btn.Font = Enum.Font.GothamBold
        btn.Parent = menuPanel
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 0)
        btnCorner.Parent = btn
        
        tabButtons[tabName] = btn
        
        local content = Instance.new("ScrollingFrame")
        content.Size = UDim2.new(1, 0, 1, -currentSize.headerHeight - tabHeight - 10)
        content.Position = UDim2.new(0, 0, 0, currentSize.headerHeight + tabHeight + 5)
        content.BackgroundTransparency = 1
        content.BorderSizePixel = 0
        content.ScrollBarThickness = 3
        content.CanvasSize = UDim2.new(0, 0, 0, 0)
        content.Visible = (i == 1)
        content.Parent = menuPanel
        
        tabContents[tabName] = content
    end
    
    currentTabButtons = tabButtons
    
    -- Переключение вкладок
    for name, btn in pairs(tabButtons) do
        btn.MouseButton1Click:Connect(function()
            for _, content in pairs(tabContents) do
                content.Visible = false
            end
            for _, button in pairs(tabButtons) do
                button.BackgroundTransparency = 0.5
            end
            tabContents[name].Visible = true
            btn.BackgroundTransparency = 0.2
        end)
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ФУНКЦИЯ СОЗДАНИЯ ПЕРЕКЛЮЧАТЕЛЯ
    -- ═══════════════════════════════════════════════════════════════
    local function createToggle(parent, y, text, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0.9, 0, 0, currentSize.toggleHeight)
        frame.Position = UDim2.new(0.05, 0, 0, y)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.Parent = parent
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.CornerRadius = UDim.new(0, 8)
        frameCorner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.6, 0, 1, 0)
        label.Position = UDim2.new(0.05, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Parent = frame
        
        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(0.2, 0, 0.6, 0)
        toggleBtn.Position = UDim2.new(0.75, 0, 0.2, 0)
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        toggleBtn.BackgroundTransparency = 0.2
        toggleBtn.Text = "ВЫКЛ"
        toggleBtn.TextColor3 = Color3.new(1, 1, 1)
        toggleBtn.TextScaled = true
        toggleBtn.Font = Enum.Font.GothamBold
        toggleBtn.Parent = frame
        
        local toggleCorner = Instance.new("UICorner")
        toggleCorner.CornerRadius = UDim.new(0, 8)
        toggleCorner.Parent = toggleBtn
        
        local state = false
        
        toggleBtn.MouseButton1Click:Connect(function()
            state = not state
            if state then
                toggleBtn.Text = "ВКЛ"
                toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            else
                toggleBtn.Text = "ВЫКЛ"
                toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            end
            callback(state)
        end)
        
        return frame
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ФУНКЦИЯ СОЗДАНИЯ СЛАЙДЕРА
    -- ═══════════════════════════════════════════════════════════════
    local function createSlider(parent, y, text, minVal, maxVal, currentVal, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0.9, 0, 0, currentSize.sliderHeight)
        frame.Position = UDim2.new(0.05, 0, 0, y)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.Parent = parent
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.CornerRadius = UDim.new(0, 8)
        frameCorner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.7, 0, 0.4, 0)
        label.Position = UDim2.new(0.05, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text .. ": " .. currentVal
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Parent = frame
        
        local sliderTrack = Instance.new("Frame")
        sliderTrack.Size = UDim2.new(0.9, 0, 0, 5)
        sliderTrack.Position = UDim2.new(0.05, 0, 0.65, 0)
        sliderTrack.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        sliderTrack.BorderSizePixel = 0
        sliderTrack.Parent = frame
        
        local sliderFill = Instance.new("Frame")
        sliderFill.Size = UDim2.new((currentVal - minVal) / (maxVal - minVal), 0, 1, 0)
        sliderFill.BackgroundColor3 = themeColors[currentTheme]
        sliderFill.BorderSizePixel = 0
        sliderFill.Parent = sliderTrack
        
        local sliderCorner = Instance.new("UICorner")
        sliderCorner.CornerRadius = UDim.new(1, 0)
        sliderCorner.Parent = sliderTrack
        
        local value = currentVal
        
        local function update(inputPos)
            local percent = math.clamp((inputPos.X - sliderTrack.AbsolutePosition.X) / sliderTrack.AbsoluteSize.X, 0, 1)
            value = math.floor(minVal + (maxVal - minVal) * percent)
            sliderFill.Size = UDim2.new(percent, 0, 1, 0)
            label.Text = text .. ": " .. value
            callback(value)
        end
        
        sliderTrack.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                update(input)
            end
        end)
        
        sliderTrack.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                update(input)
            end
        end)
        
        return frame
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ФУНКЦИЯ СОЗДАНИЯ ВЫБОРА ЦВЕТА
    -- ═══════════════════════════════════════════════════════════════
    local function createColorPicker(parent, y, text, currentColor, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0.9, 0, 0, currentSize.toggleHeight)
        frame.Position = UDim2.new(0.05, 0, 0, y)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.Parent = parent
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.CornerRadius = UDim.new(0, 8)
        frameCorner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.6, 0, 1, 0)
        label.Position = UDim2.new(0.05, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Parent = frame
        
        local colorDisplay = Instance.new("Frame")
        colorDisplay.Size = UDim2.new(0.08, 0, 0.5, 0)
        colorDisplay.Position = UDim2.new(0.75, 0, 0.25, 0)
        colorDisplay.BackgroundColor3 = currentColor
        colorDisplay.BorderSizePixel = 0
        colorDisplay.Parent = frame
        
        local colorCorner = Instance.new("UICorner")
        colorCorner.CornerRadius = UDim.new(1, 0)
        colorCorner.Parent = colorDisplay
        
        local colors = {
            {Name = "Красный", Color = Color3.fromRGB(255, 0, 0)},
            {Name = "Зелёный", Color = Color3.fromRGB(0, 255, 0)},
            {Name = "Синий", Color = Color3.fromRGB(0, 100, 255)},
            {Name = "Жёлтый", Color = Color3.fromRGB(255, 255, 0)},
            {Name = "Розовый", Color = Color3.fromRGB(255, 0, 255)},
            {Name = "Оранжевый", Color = Color3.fromRGB(255, 128, 0)},
        }
        
        local currentColorValue = currentColor
        local colorIndex = 1
        
        colorDisplay.MouseButton1Click:Connect(function()
            colorIndex = colorIndex % #colors + 1
            currentColorValue = colors[colorIndex].Color
            colorDisplay.BackgroundColor3 = currentColorValue
            callback(currentColorValue)
        end)
        
        return frame
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ФУНКЦИЯ ВЫБОРА ЦВЕТА МЕНЮ
    -- ═══════════════════════════════════════════════════════════════
    local function createThemePicker(parent, y)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0.9, 0, 0, currentSize.toggleHeight + 20)
        frame.Position = UDim2.new(0.05, 0, 0, y)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        frame.BackgroundTransparency = 0.3
        frame.BorderSizePixel = 0
        frame.Parent = parent
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.CornerRadius = UDim.new(0, 8)
        frameCorner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 0, 25)
        label.Position = UDim2.new(0, 0, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = "🎨 ЦВЕТ МЕНЮ"
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextScaled = true
        label.Font = Enum.Font.GothamBold
        label.Parent = frame
        
        local themes = {
            {name = "🔴 КРАСНЫЙ", id = "red", color = Color3.fromRGB(220, 50, 50)},
            {name = "🔵 СИНИЙ", id = "blue", color = Color3.fromRGB(0, 150, 255)},
            {name = "⚪ БЕЛЫЙ", id = "white", color = Color3.fromRGB(255, 255, 255)},
            {name = "⚫ ЧЁРНЫЙ", id = "black", color = Color3.fromRGB(30, 30, 40)},
        }
        
        for i, theme in ipairs(themes) do
            local themeBtn = Instance.new("TextButton")
            themeBtn.Size = UDim2.new(0.22, 0, 0.5, 0)
            themeBtn.Position = UDim2.new(0.02 + (i-1) * 0.24, 0, 0.5, 0)
            themeBtn.BackgroundColor3 = theme.color
            themeBtn.BackgroundTransparency = 0.3
            themeBtn.Text = theme.name
            themeBtn.TextColor3 = Color3.new(1, 1, 1)
            themeBtn.TextScaled = true
            themeBtn.Font = Enum.Font.GothamBold
            themeBtn.Parent = frame
            
            local themeCorner = Instance.new("UICorner")
            themeCorner.CornerRadius = UDim.new(0, 6)
            themeCorner.Parent = themeBtn
            
            if currentTheme == theme.id then
                themeBtn.BackgroundTransparency = 0.1
                themeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
            
            themeBtn.MouseButton1Click:Connect(function()
                for _, btn in pairs(frame:GetChildren()) do
                    if btn:IsA("TextButton") then
                        btn.BackgroundTransparency = 0.3
                    end
                end
                themeBtn.BackgroundTransparency = 0.1
                updateMenuTheme(theme.id, menuPanel, menuButton, title, tabButtons, closeBtn)
            end)
        end
        
        return frame
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ESP ЛОГИКА
    -- ═══════════════════════════════════════════════════════════════
    local espEnabled = false
    local espLines = {}
    local espColor = Color3.fromRGB(255, 0, 0)
    local espConnection = nil
    
    local function createEspBox(player)
        if espLines[player] then
            for _, obj in pairs(espLines[player]) do
                if obj and obj.Parent then
                    obj:Destroy()
                end
            end
            espLines[player] = nil
        end
        
        local character = player.Character
        if not character or not character.Parent then return end
        
        local rootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso")
        if not rootPart then return end
        
        local box = Instance.new("BoxHandleAdornment")
        box.Size = Vector3.new(currentSize.espBoxSize[1], currentSize.espBoxSize[2], currentSize.espBoxSize[3])
        box.Color3 = espColor
        box.Transparency = 0.5
        box.ZIndex = 5
        box.AlwaysOnTop = true
        box.Adornee = rootPart
        box.Parent = screenGui
        
        local outline = Instance.new("BoxHandleAdornment")
        outline.Size = Vector3.new(currentSize.espBoxSize[1] + 0.2, currentSize.espBoxSize[2] + 0.2, currentSize.espBoxSize[3] + 0.2)
        outline.Color3 = Color3.fromRGB(0, 0, 0)
        outline.Transparency = 0.3
        outline.ZIndex = 4
        outline.AlwaysOnTop = true
        outline.Adornee = rootPart
        outline.Parent = screenGui
        
        local nameTag = Instance.new("TextLabel")
        nameTag.Size = UDim2.new(0, 100, 0, 20)
        nameTag.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        nameTag.BackgroundTransparency = 0.4
        nameTag.Text = player.Name
        nameTag.TextColor3 = espColor
        nameTag.TextScaled = true
        nameTag.Font = Enum.Font.GothamBold
        nameTag.Parent = screenGui
        
        local distanceTag = Instance.new("TextLabel")
        distanceTag.Size = UDim2.new(0, 80, 0, 16)
        distanceTag.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        distanceTag.BackgroundTransparency = 0.4
        distanceTag.Text = ""
        distanceTag.TextColor3 = Color3.fromRGB(255, 255, 255)
        distanceTag.TextScaled = true
        distanceTag.Font = Enum.Font.Gotham
        distanceTag.Parent = screenGui
        
        espLines[player] = {box, outline, nameTag, distanceTag}
    end
    
    local function updateEsp()
        if not espEnabled then return end
        
        local camera = workspace.CurrentCamera
        if not camera then return end
        
        for _, player in pairs(game:GetService("Players"):GetPlayers()) do
            if player ~= game.Players.LocalPlayer then
                local character = player.Character
                if character and character.Parent then
                    local rootPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso")
                    if rootPart then
                        if not espLines[player] then
                            createEspBox(player)
                        end
                        
                        local box, outline, nameTag, distanceTag = unpack(espLines[player])
                        
                        if box and outline then
                            box.Color3 = espColor
                            nameTag.TextColor3 = espColor
                            
                            local pos, onScreen = camera:WorldToViewportPoint(rootPart.Position)
                            if onScreen then
                                nameTag.Visible = true
                                distanceTag.Visible = true
                                nameTag.Position = UDim2.new(0, pos.X - 50, 0, pos.Y - 70)
                                local distance = (rootPart.Position - (game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and game.Players.LocalPlayer.Character.HumanoidRootPart.Position or Vector3.new(0, 0, 0))).Magnitude
                                distanceTag.Text = math.floor(distance) .. " м"
                                distanceTag.Position = UDim2.new(0, pos.X - 40, 0, pos.Y - 50)
                            else
                                nameTag.Visible = false
                                distanceTag.Visible = false
                            end
                        end
                    else
                        if espLines[player] then
                            for _, obj in pairs(espLines[player]) do
                                if obj and obj.Parent then
                                    obj:Destroy()
                                end
                            end
                            espLines[player] = nil
                        end
                    end
                else
                    if espLines[player] then
                        for _, obj in pairs(espLines[player]) do
                            if obj and obj.Parent then
                                obj:Destroy()
                            end
                        end
                        espLines[player] = nil
                    end
                end
            end
        end
    end
    
    local function startEsp()
        if espConnection then espConnection:Disconnect() end
        espConnection = game:GetService("RunService").RenderStepped:Connect(updateEsp)
    end
    
    local function stopEsp()
        if espConnection then
            espConnection:Disconnect()
            espConnection = nil
        end
        for _, objects in pairs(espLines) do
            for _, obj in pairs(objects) do
                if obj and obj.Parent then
                    obj:Destroy()
                end
            end
        end
        espLines = {}
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- ЗАПОЛНЕНИЕ ВКЛАДОК
    -- ═══════════════════════════════════════════════════════════════
    local flyContent = tabContents["ПОЛЁТ"]
    local flingContent = tabContents["ФЛИНГ"]
    local visualContent = tabContents["ВИЗУАЛ"]
    local settingsContent = tabContents["НАСТРОЙКИ"]
    
    local function updateCanvas(content, elements)
        local maxY = 0
        for _, element in pairs(elements) do
            if element and element.Position then
                local y = element.Position.Y.Offset + element.Size.Y.Offset
                if y > maxY then maxY = y end
            end
        end
        content.CanvasSize = UDim2.new(0, 0, 0, maxY + 20)
    end
    
    local flyElements = {}
    local flingElements = {}
    local visualElements = {}
    local settingsElements = {}
    
    -- Вкладка ПОЛЁТ
    flyElements[1] = createToggle(flyContent, 10, "✈️ РЕЖИМ ПОЛЁТА", function(state)
        flying = state
        if flying then
            enableFly()
            startFlyLoop()
            showJoystick(true)
        else
            disableFly()
            showJoystick(false)
        end
    end)
    
    flyElements[2] = createSlider(flyContent, currentSize.toggleHeight + 15, "⚡ СКОРОСТЬ", 20, 200, 75, function(val)
        speedValue = val
    end)
    
    -- Вкладка ФЛИНГ
    flingElements[1] = createToggle(flingContent, 10, "💥 РЕЖИМ ФЛИНГА", function(state)
        flinging = state
        if flinging then
            startFlingLoop()
        else
            stopFling()
        end
    end)
    
    flingElements[2] = createSlider(flingContent, currentSize.toggleHeight + 15, "💪 СИЛА", 80, 400, 200, function(val)
        flingPower = val
    end)
    
    flingElements[3] = createSlider(flingContent, currentSize.toggleHeight + currentSize.sliderHeight + 20, "📍 РАДИУС", 10, 70, 35, function(val)
        flingRadius = val
    end)
    
    -- Вкладка ВИЗУАЛ
    visualElements[1] = createToggle(visualContent, 10, "👁️ ESP НА ИГРОКОВ", function(state)
        espEnabled = state
        if espEnabled then
            startEsp()
        else
            stopEsp()
        end
    end)
    
    visualElements[2] = createColorPicker(visualContent, currentSize.toggleHeight + 15, "🎨 ЦВЕТ ESP", Color3.fromRGB(255, 0, 0), function(color)
        espColor = color
        for player, objects in pairs(espLines) do
            if objects[1] then
                objects[1].Color3 = espColor
            end
            if objects[3] then
                objects[3].TextColor3 = espColor
            end
        end
    end)
    
    -- Вкладка НАСТРОЙКИ
    settingsElements[1] = createThemePicker(settingsContent, 10)
    
    updateCanvas(flyContent, flyElements)
    updateCanvas(flingContent, flingElements)
    updateCanvas(visualContent, visualElements)
    updateCanvas(settingsContent, settingsElements)
    
    -- ═══════════════════════════════════════════════════════════════
    -- ВИРТУАЛЬНЫЙ ДЖОЙСТИК
    -- ═══════════════════════════════════════════════════════════════
    local joystickActive = false
    local joystickCenter = nil
    local joystickDirection = Vector2.new(0, 0)
    local joystickRad = currentSize.joystickSize / 2
    
    joystickBg = Instance.new("ImageButton")
    joystickBg.Size = UDim2.new(0, currentSize.joystickSize, 0, currentSize.joystickSize)
    joystickBg.Position = UDim2.new(0.1, 0, 0.75, 0)
    joystickBg.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    joystickBg.BackgroundTransparency = 0.5
    joystickBg.BorderSizePixel = 0
    joystickBg.Image = "rbxassetid://3926305904"
    joystickBg.ImageTransparency = 0.8
    joystickBg.Visible = false
    joystickBg.Parent = screenGui
    
    local joystickBgCorner = Instance.new("UICorner")
    joystickBgCorner.CornerRadius = UDim.new(1, 0)
    joystickBgCorner.Parent = joystickBg
    
    joystickKnob = Instance.new("ImageButton")
    joystickKnob.Size = UDim2.new(0, currentSize.knobSize, 0, currentSize.knobSize)
    joystickKnob.Position = UDim2.new(0.5, -currentSize.knobSize/2, 0.5, -currentSize.knobSize/2)
    joystickKnob.BackgroundColor3 = themeColors[currentTheme]
    joystickKnob.BackgroundTransparency = 0.3
    joystickKnob.BorderSizePixel = 0
    joystickKnob.Image = "rbxassetid://3926305904"
    joystickKnob.ImageColor3 = Color3.new(1, 1, 1)
    joystickKnob.ImageTransparency = 0.4
    joystickKnob.Parent = joystickBg
    
    local joystickKnobCorner = Instance.new("UICorner")
    joystickKnobCorner.CornerRadius = UDim.new(1, 0)
    joystickKnobCorner.Parent = joystickKnob
    
    local function showJoystick(show)
        joystickBg.Visible = show
    end
    
    joystickBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            joystickActive = true
            joystickCenter = Vector2.new(joystickBg.AbsolutePosition.X + currentSize.joystickSize/2, joystickBg.AbsolutePosition.Y + currentSize.joystickSize/2)
        end
    end)
    
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if joystickActive and input.UserInputType == Enum.UserInputType.Touch then
            local touchPos = Vector2.new(input.Position.X, input.Position.Y)
            local delta = touchPos - joystickCenter
            local distance = math.min(delta.Magnitude, joystickRad)
            local direction = delta.Unit
            
            joystickDirection = direction * (distance / joystickRad)
            
            local knobOffset = joystickDirection * joystickRad
            joystickKnob.Position = UDim2.new(0.5, knobOffset.X - currentSize.knobSize/2, 0.5, knobOffset.Y - currentSize.knobSize/2)
        end
    end)
    
    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            joystickActive = false
            joystickDirection = Vector2.new(0, 0)
            joystickKnob.Position = UDim2.new(0.5, -currentSize.knobSize/2, 0.5, -currentSize.knobSize/2)
        end
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- ОСНОВНАЯ ЛОГИКА FLY И FLING
    -- ═══════════════════════════════════════════════════════════════
    local flying = false
    local flinging = false
    local player = game.Players.LocalPlayer
    local character = nil
    local humanoid = nil
    local rootPart = nil
    local flyConnection = nil
    local flingConnection = nil
    local bodyVelocity = nil
    local noclipConnection = nil
    local flingCooldown = {}
    local speedValue = 75
    local flingPower = 200
    local flingRadius = 35
    
    local function getCharacter()
        character = player.Character
        if not character or not character.Parent then return false end
        humanoid = character:FindFirstChild("Humanoid")
        rootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not rootPart or humanoid.Health <= 0 then return false end
        return true
    end
    
    local function setNoclip(state)
        if noclipConnection then noclipConnection:Disconnect() end
        if state then
            noclipConnection = game:GetService("RunService").Heartbeat:Connect(function()
                if not getCharacter() then return end
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end)
        end
    end
    
    local function enableFly()
        if not getCharacter() then return false end
        local states = {Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Climbing, Enum.HumanoidStateType.GettingUp, Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics, Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Seated, Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming}
        for _, state in pairs(states) do humanoid:SetStateEnabled(state, false) end
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        humanoid.PlatformStand = true
        if bodyVelocity then bodyVelocity:Destroy() end
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e8, 1e8, 1e8)
        bodyVelocity.Parent = rootPart
        setNoclip(true)
        rootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        return true
    end
    
    local function disableFly()
        setNoclip(false)
        if bodyVelocity then bodyVelocity:Destroy() end
        if not getCharacter() then return end
        local states = {Enum.HumanoidStateType.Jumping, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Climbing, Enum.HumanoidStateType.GettingUp, Enum.HumanoidStateType.Landed, Enum.HumanoidStateType.Physics, Enum.HumanoidStateType.PlatformStanding, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Seated, Enum.HumanoidStateType.StrafingNoPhysics, Enum.HumanoidStateType.Swimming}
        for _, state in pairs(states) do humanoid:SetStateEnabled(state, true) end
        humanoid:ChangeState(Enum.HumanoidStateType.Landed)
        humanoid.PlatformStand = false
    end
    
    local function startFlyLoop()
        if flyConnection then flyConnection:Disconnect() end
        flyConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if not flying then return end
            if not getCharacter() then
                disableFly()
                flying = false
                showJoystick(false)
                return
            end
            if (not bodyVelocity or bodyVelocity.Parent == nil) and rootPart then
                bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.MaxForce = Vector3.new(1e8, 1e8, 1e8)
                bodyVelocity.Parent = rootPart
            end
            local camera = workspace.CurrentCamera
            if camera and rootPart then
                local moveVector = Vector3.new(joystickDirection.X * speedValue, joystickDirection.Y * speedValue, 0)
                local finalMove = (camera.CFrame.RightVector * moveVector.X + camera.CFrame.UpVector * -moveVector.Y)
                if bodyVelocity then bodyVelocity.Velocity = finalMove end
            end
            if rootPart then rootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0) end
        end)
    end
    
    local function flingObject(targetPlayer)
        local targetChar = targetPlayer.Character
        if not targetChar or not targetChar.Parent then return false end
        local targetHumanoid = targetChar:FindFirstChild("Humanoid")
        if not targetHumanoid or targetHumanoid.Health <= 0 then return false end
        local targetRoot = targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("UpperTorso")
        if not targetRoot then return false end
        if not getCharacter() or not rootPart then return false end
        if flingCooldown[targetPlayer] and tick() - flingCooldown[targetPlayer] < 0.3 then return false end
        local distance = (targetRoot.Position - rootPart.Position).Magnitude
        if distance > flingRadius then return false end
        flingCooldown[targetPlayer] = tick()
        local direction = (targetRoot.Position - rootPart.Position).Unit
        direction = direction + Vector3.new(math.random(-20, 20)/100, math.random(50, 120)/100, math.random(-20, 20)/100)
        direction = direction.Unit
        local velocity = direction * flingPower
        for _, v in pairs(targetRoot:GetChildren()) do
            if v:IsA("BodyVelocity") or v:IsA("BodyForce") then v:Destroy() end
        end
        local bodyVel = Instance.new("BodyVelocity")
        bodyVel.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bodyVel.Velocity = velocity
        bodyVel.Parent = targetRoot
        targetRoot.Velocity = velocity
        targetRoot.AssemblyLinearVelocity = velocity
        task.delay(0.4, function() if bodyVel and bodyVel.Parent then bodyVel:Destroy() end end)
        return true
    end
    
    local function findNearbyPlayers()
        if not getCharacter() or not rootPart then return {} end
        local targets = {}
        local playerPos = rootPart.Position
        for _, otherPlayer in pairs(game:GetService("Players"):GetPlayers()) do
            if otherPlayer ~= player then
                local char = otherPlayer.Character
                if char and char.Parent then
                    local hum = char:FindFirstChild("Humanoid")
                    local rp = char:FindFirstChild("HumanoidRootPart")
                    if hum and hum.Health > 0 and rp then
                        if (rp.Position - playerPos).Magnitude <= flingRadius then
                            table.insert(targets, otherPlayer)
                        end
                    end
                end
            end
        end
        return targets
    end
    
    local function startFlingLoop()
        if flingConnection then flingConnection:Disconnect() end
        flingConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if not flinging then return end
            if not getCharacter() then
                flinging = false
                return
            end
            local targets = findNearbyPlayers()
            for _, target in pairs(targets) do
                pcall(flingObject, target)
            end
        end)
    end
    
    local function stopFling()
        if flingConnection then
            flingConnection:Disconnect()
            flingConnection = nil
        end
        flingCooldown = {}
    end
    
    -- ═══════════════════════════════════════════════════════════════
    -- УПРАВЛЕНИЕ МЕНЮ
    -- ═══════════════════════════════════════════════════════════════
    local menuOpen = false
    
    menuButton.MouseButton1Click:Connect(function()
        menuOpen = not menuOpen
        menuPanel.Visible = menuOpen
    end)
    
    closeBtn.MouseButton1Click:Connect(function()
        menuOpen = false
        menuPanel.Visible = false
    end)
    
    -- Перетаскивание кнопки
    local dragging = false
    local dragStart = nil
    local btnStartPos = nil
    
    menuButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            btnStartPos = menuButton.Position
        end
    end)
    
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - dragStart
            local newX = math.clamp(btnStartPos.X.Offset + delta.X, 5, screenGui.AbsoluteSize.X - currentSize.buttonSize - 5)
            local newY = math.clamp(btnStartPos.Y.Offset + delta.Y, 50, screenGui.AbsoluteSize.Y - currentSize.buttonSize - 50)
            menuButton.Position = UDim2.new(0, newX, 0, newY)
        end
    end)
    
    game:GetService("UserInputService").InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    -- Респавн
    player.CharacterAdded:Connect(function()
        task.wait(0.5)
        if flying then
            enableFly()
            startFlyLoop()
            showJoystick(true)
        end
        if espEnabled then
            stopEsp()
            startEsp()
        end
    end)
    
    print("ULTRA HUB ЗАГРУЖЕН | УСТРОЙСТВО: " .. device)
end
