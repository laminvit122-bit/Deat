-- script by DevScripts
-- Dead Rails - АВТОМАТИЧЕСКИЙ ДЮП (Телефон)

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Проверка что это телефон
if not UserInputService.TouchEnabled then
    print("❌ Этот скрипт только для телефона!")
    return
end

local dupActive = false
local checkBox = false
local boxFound = false

-- ===== GUI =====
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DevScriptsDup"
screenGui.ResetOnSpawn = false
screenGui.Parent = CoreGui

-- ===== ОСНОВНОЕ МЕНЮ =====
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 300)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(200, 50, 50)
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = mainFrame

-- Заголовок
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 45)
titleLabel.Position = UDim2.new(0, 0, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🔥 АВТО-ДЮП"
titleLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
titleLabel.TextSize = 26
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = mainFrame

-- Инструкция
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -20, 0, 50)
infoLabel.Position = UDim2.new(0, 10, 0, 60)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "Нажми СТАРТ → всё сделается само!"
infoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
infoLabel.TextSize = 18
infoLabel.Font = Enum.Font.SourceSansBold
infoLabel.Parent = mainFrame

-- Кнопка СТАРТ
local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(0, 280, 0, 80)
startBtn.Position = UDim2.new(0.5, -140, 0, 120)
startBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
startBtn.Text = "🚀 СТАРТ ДЮП"
startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
startBtn.TextSize = 26
startBtn.Font = Enum.Font.GothamBold
startBtn.Parent = mainFrame
local startCorner = Instance.new("UICorner"); startCorner.CornerRadius = UDim.new(0, 14); startCorner.Parent = startBtn

-- Статус
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 30)
statusLabel.Position = UDim2.new(0, 10, 0, 215)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "✅ Готов к дюпу"
statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
statusLabel.TextSize = 16
statusLabel.Font = Enum.Font.SourceSansBold
statusLabel.Parent = mainFrame

-- Подпись
local creditText = Instance.new("TextLabel")
creditText.Size = UDim2.new(0, 150, 0, 20)
creditText.Position = UDim2.new(0.5, -75, 0, 255)
creditText.BackgroundTransparency = 1
creditText.Text = "script by DevScripts"
creditText.TextColor3 = Color3.fromRGB(150, 150, 150)
creditText.TextSize = 12
creditText.Font = Enum.Font.SourceSansBold
creditText.Parent = mainFrame

-- ===== ФУНКЦИЯ СМЕРТИ =====
local function killPlayer()
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Health = 0
            print("💀 Игрок умер!")
            statusLabel.Text = "💀 Умер... Жду коробку..."
            statusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
            game.StarterGui:SetCore("SendNotification", {
                Title = "DevScripts",
                Text = "💀 Ты умер! Жду коробку...",
                Duration = 2
            })
            checkBox = true
            boxFound = false
        end
    end
end

-- ===== ФУНКЦИЯ ПЕРЕЗАЙТИ =====
local function reconnect()
    statusLabel.Text = "🔄 Перезаход через 2 сек..."
    statusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
    print("🔄 Переподключение...")
    game.StarterGui:SetCore("SendNotification", {
        Title = "DevScripts",
        Text = "🔄 Перезаход...",
        Duration = 2
    })
    task.wait(2)
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end

-- ===== ПОИСК КОРОБКИ =====
local function findBox()
    if not checkBox then return end
    
    for _, item in ipairs(workspace:GetDescendants()) do
        if item:IsA("Model") and item:FindFirstChild("HumanoidRootPart") then
            if item.Name:lower():find("box") or item.Name:lower():find("chest") or item.Name:lower():find("crate") then
                if item:FindFirstChild("HumanoidRootPart") then
                    local dist = (item.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                    if dist < 30 then
                        boxFound = true
                        checkBox = false
                        statusLabel.Text = "📦 Коробка найдена! Перезахожу..."
                        statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
                        print("📦 Коробка найдена! Перезаход...")
                        game.StarterGui:SetCore("SendNotification", {
                            Title = "DevScripts",
                            Text = "📦 Коробка найдена! Перезаход...",
                            Duration = 2
                        })
                        reconnect()
                    end
                end
            end
        end
    end
end

-- ===== ГЛАВНАЯ ФУНКЦИЯ ДЮПА =====
local function startDup()
    if dupActive then
        print("⚠️ Дюп уже запущен!")
        return
    end
    
    dupActive = true
    startBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    startBtn.Text = "⏳ ДЮП ЗАПУЩЕН"
    statusLabel.Text = "🔴 Умираю..."
    statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    
    print("🚀 Запуск дюпа...")
    game.StarterGui:SetCore("SendNotification", {
        Title = "DevScripts",
        Text = "🚀 Запуск дюпа...",
        Duration = 2
    })
    
    -- Убиваем персонажа
    task.wait(1)
    killPlayer()
end

-- ===== КНОПКА СТАРТ =====
startBtn.MouseButton1Click:Connect(startDup)

-- ===== ОСНОВНОЙ ЦИКЛ (ПОИСК КОРОБКИ) =====
RunService.RenderStepped:Connect(function()
    if dupActive and checkBox then
        findBox()
    end
end)

-- ===== ПЕРЕТАСКИВАНИЕ МЕНЮ =====
local dragging = false
local dragStart = nil
local startPos = nil

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                dragStart = nil
                startPos = nil
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and dragStart and startPos and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

print("🔥 Dead Rails - АВТОМАТИЧЕСКИЙ дюп для телефона загружен!")
print("📱 Нажми кнопку СТАРТ, всё сделается само!")
