-- Hainam hub get key script by hainam
-- Tạo script mới trong StarterGui hoặc một công cụ

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local soundService = game:GetService("SoundService")
local runService = game:GetService("RunService")
local teleportService = game:GetService("TeleportService")

-- Key đúng
local CORRECT_KEY = "hnamkeytokenpp"
local KEY_LINK = "https://link4sub.com/VF5f6pcIgN"

-- Tạo ScreenGui chính
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HainamHubGetKey"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999999
screenGui.IgnoreGuiInset = true
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Tạo Loading Screen che toàn bộ màn hình
local loadingFrame = Instance.new("Frame")
loadingFrame.Name = "LoadingFrame"
loadingFrame.Size = UDim2.new(1, 0, 1, 0)
loadingFrame.Position = UDim2.new(0, 0, 0, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadingFrame.BackgroundTransparency = 0
loadingFrame.BorderSizePixel = 0
loadingFrame.ZIndex = 999999
loadingFrame.Visible = true
loadingFrame.Parent = screenGui

-- Thêm một lớp nữa để đảm bảo che hoàn toàn
local overlayFrame = Instance.new("Frame")
overlayFrame.Name = "OverlayFrame"
overlayFrame.Size = UDim2.new(1, 0, 1, 0)
overlayFrame.Position = UDim2.new(0, 0, 0, 0)
overlayFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
overlayFrame.BackgroundTransparency = 0
overlayFrame.BorderSizePixel = 0
overlayFrame.ZIndex = 999998
overlayFrame.Parent = screenGui

local loadingLabel = Instance.new("TextLabel")
loadingLabel.Name = "LoadingLabel"
loadingLabel.Size = UDim2.new(1, 0, 0.2, 0)
loadingLabel.Position = UDim2.new(0, 0, 0.4, 0)
loadingLabel.BackgroundTransparency = 1
loadingLabel.Text = "Hainam hub get key loading"
loadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingLabel.TextScaled = true
loadingLabel.Font = Enum.Font.Arcade
loadingLabel.ZIndex = 999999
loadingLabel.Parent = loadingFrame

local percentLabel = Instance.new("TextLabel")
percentLabel.Name = "PercentLabel"
percentLabel.Size = UDim2.new(0.5, 0, 0.1, 0)
percentLabel.Position = UDim2.new(0.25, 0, 0.55, 0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
percentLabel.TextScaled = true
percentLabel.Font = Enum.Font.Arcade
percentLabel.ZIndex = 999999
percentLabel.Parent = loadingFrame

-- Tạo UI chính
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BackgroundTransparency = 0.1
mainFrame.ClipsDescendants = true
mainFrame.Visible = false
mainFrame.ZIndex = 10
mainFrame.Parent = screenGui

-- Bo góc
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = mainFrame

-- Đổ bóng
local shadow = Instance.new("ImageLabel")
shadow.Name = "Shadow"
shadow.Size = UDim2.new(1, 20, 1, 20)
shadow.Position = UDim2.new(0, -10, 0, -10)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://6015897843"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.5
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10, 10, 118, 118)
shadow.ZIndex = 9
shadow.Parent = mainFrame

-- Viền cầu vồng
local rainbowFrame = Instance.new("Frame")
rainbowFrame.Name = "RainbowFrame"
rainbowFrame.Size = UDim2.new(1, 6, 1, 6)
rainbowFrame.Position = UDim2.new(0, -3, 0, -3)
rainbowFrame.BackgroundTransparency = 1
rainbowFrame.ZIndex = 11
rainbowFrame.Parent = mainFrame

local rainbowCorner = Instance.new("UICorner")
rainbowCorner.CornerRadius = UDim.new(0, 18)
rainbowCorner.Parent = rainbowFrame

local rainbowGradient = Instance.new("UIGradient")
rainbowGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
})
rainbowGradient.Rotation = 45
rainbowGradient.Parent = rainbowFrame

-- Tiêu đề
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 60)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
titleBar.ZIndex = 12
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 15)
titleCorner.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "HAINAM HUB GET KEY"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.Arcade
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.ZIndex = 13
titleLabel.Parent = titleBar

-- Nội dung chính
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -20, 1, -80)
contentFrame.Position = UDim2.new(0, 10, 0, 70)
contentFrame.BackgroundTransparency = 1
contentFrame.ZIndex = 12
contentFrame.Parent = mainFrame

-- Label hướng dẫn
local instructionLabel = Instance.new("TextLabel")
instructionLabel.Size = UDim2.new(1, 0, 0, 40)
instructionLabel.Position = UDim2.new(0, 0, 0, 0)
instructionLabel.BackgroundTransparency = 1
instructionLabel.Text = "NHẬP KEY ĐỂ KÍCH HOẠT HUB"
instructionLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
instructionLabel.TextScaled = true
instructionLabel.Font = Enum.Font.Arcade
instructionLabel.ZIndex = 13
instructionLabel.Parent = contentFrame

-- Ô nhập key
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(1, 0, 0, 50)
textBox.Position = UDim2.new(0, 0, 0, 50)
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
textBox.Text = ""
textBox.PlaceholderText = "Nhập key tại đây..."
textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextScaled = true
textBox.Font = Enum.Font.Arcade
textBox.ClearTextOnFocus = false
textBox.ZIndex = 13
textBox.Parent = contentFrame

local textBoxCorner = Instance.new("UICorner")
textBoxCorner.CornerRadius = UDim.new(0, 10)
textBoxCorner.Parent = textBox

-- Nút Get Link Key
local getLinkBtn = Instance.new("TextButton")
getLinkBtn.Size = UDim2.new(0.45, 0, 0, 50)
getLinkBtn.Position = UDim2.new(0, 0, 0, 120)
getLinkBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 150)
getLinkBtn.Text = "GET LINK KEY"
getLinkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
getLinkBtn.TextScaled = true
getLinkBtn.Font = Enum.Font.Arcade
getLinkBtn.ZIndex = 13
getLinkBtn.Parent = contentFrame

local getLinkCorner = Instance.new("UICorner")
getLinkCorner.CornerRadius = UDim.new(0, 10)
getLinkCorner.Parent = getLinkBtn

-- Nút Check Key
local checkKeyBtn = Instance.new("TextButton")
checkKeyBtn.Size = UDim2.new(0.45, 0, 0, 50)
checkKeyBtn.Position = UDim2.new(0.55, 0, 0, 120)
checkKeyBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
checkKeyBtn.Text = "CHECK KEY"
checkKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkKeyBtn.TextScaled = true
checkKeyBtn.Font = Enum.Font.Arcade
checkKeyBtn.ZIndex = 13
checkKeyBtn.Parent = contentFrame

local checkKeyCorner = Instance.new("UICorner")
checkKeyCorner.CornerRadius = UDim.new(0, 10)
checkKeyCorner.Parent = checkKeyBtn

-- Label thông báo
local messageLabel = Instance.new("TextLabel")
messageLabel.Size = UDim2.new(1, 0, 0, 40)
messageLabel.Position = UDim2.new(0, 0, 0, 180)
messageLabel.BackgroundTransparency = 1
messageLabel.Text = ""
messageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
messageLabel.TextScaled = true
messageLabel.Font = Enum.Font.Arcade
messageLabel.ZIndex = 13
messageLabel.Parent = contentFrame

-- Credit Text
local creditLabel = Instance.new("TextLabel")
creditLabel.Size = UDim2.new(1, 0, 0, 30)
creditLabel.Position = UDim2.new(0, 0, 1, -30)
creditLabel.BackgroundTransparency = 1
creditLabel.Text = "By hainam trial"
creditLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
creditLabel.TextScaled = true
creditLabel.Font = Enum.Font.Arcade
creditLabel.ZIndex = 13
creditLabel.Parent = mainFrame

local creditRainbow = Instance.new("UIGradient")
creditRainbow.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
})
creditRainbow.Parent = creditLabel

-- Tạo âm thanh
local clickSound = Instance.new("Sound")
clickSound.SoundId = "rbxassetid://9120386863"
clickSound.Volume = 0.5
clickSound.Parent = screenGui

local errorSound = Instance.new("Sound")
errorSound.SoundId = "rbxassetid://2760979567" -- Sound error
errorSound.Volume = 0.5
errorSound.Parent = screenGui

local successSound = Instance.new("Sound")
successSound.SoundId = "rbxassetid://9120386863" -- Sound success
successSound.Volume = 0.5
successSound.Parent = screenGui

-- Animation functions
local function buttonAnimation(button)
    local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local scaleUp = tweenService:Create(button, tweenInfo, {Size = UDim2.new(0.47, 0, 0, 52)})
    local scaleDown = tweenService:Create(button, tweenInfo, {Size = UDim2.new(0.45, 0, 0, 50)})
    
    scaleUp:Play()
    scaleUp.Completed:Connect(function()
        scaleDown:Play()
    end)
end

-- Hàm copy link
local function copyLink()
    local success = pcall(function()
        setclipboard(KEY_LINK)
    end)
    
    if success then
        messageLabel.Text = "ĐÃ COPY LINK!"
        messageLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        messageLabel.Text = "KHÔNG THỂ COPY! LINK: " .. KEY_LINK
        messageLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    end
end

-- Hàm kiểm tra key
local function checkKey()
    local inputKey = textBox.Text:gsub("^%s+", ""):gsub("%s+$", "") -- Trim spaces
    
    if inputKey == "" then
        messageLabel.Text = "VUI LÒNG NHẬP KEY!"
        messageLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        errorSound:Play()
        return
    end
    
    if inputKey == CORRECT_KEY then
        -- Key đúng
        messageLabel.Text = "KEY ĐÚNG! ĐANG KÍCH HOẠT HUB..."
        messageLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        successSound:Play()
        
        -- Ẩn UI hiện tại
        mainFrame.Visible = false
        
        -- Load script chính
        local success, errorMsg = pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/hainamne88-boop/Report-Text-/refs/heads/main/Hainam%20hub.lua"))()
        end)
        
        if not success then
            warn("Lỗi khi load script: " .. tostring(errorMsg))
            messageLabel.Text = "LỖI KHI LOAD SCRIPT!"
            messageLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            mainFrame.Visible = true
        end
    else
        -- Key sai - Kick player
        messageLabel.Text = "SAI KEY!"
        messageLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        errorSound:Play()
        
        wait(1)
        player:Kick("sai key ☠️💔🥵🐿️🏺.")
    end
end

-- Connect buttons
getLinkBtn.MouseButton1Click:Connect(function()
    buttonAnimation(getLinkBtn)
    clickSound:Play()
    copyLink()
end)

checkKeyBtn.MouseButton1Click:Connect(function()
    buttonAnimation(checkKeyBtn)
    clickSound:Play()
    checkKey()
end)

-- Cho phép nhấn Enter để check key
textBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        checkKey()
    end
end)

-- Drag UI
local dragging = false
local dragInput
local dragStart
local startPos

local function updateDrag(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

userInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateDrag(input)
    end
end)

-- Loading sequence
local function startLoading()
    -- Đảm bảo loading frame che hoàn toàn
    loadingFrame.Visible = true
    overlayFrame.Visible = true
    
    for i = 1, 100 do
        percentLabel.Text = i .. "%"
        wait(0.03)
    end
    percentLabel.Text = "100%"
    wait(0.5)
    loadingLabel.Text = "Hainam hub get key loaded"
    wait(1)
    
    -- Ẩn loading frames
    loadingFrame.Visible = false
    overlayFrame.Visible = false
    mainFrame.Visible = true
end

-- Start loading
startLoading()

-- Rainbow animation
spawn(function()
    local rotation = 0
    while true do
        rotation = rotation + 1
        if mainFrame and mainFrame.RainbowFrame and mainFrame.RainbowFrame:FindFirstChild("UIGradient") then
            mainFrame.RainbowFrame.UIGradient.Rotation = rotation
        end
        wait(0.03)
    end
end)

-- Vô hiệu hóa tương tác với game khi loading
loadingFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or 
       input.UserInputType == Enum.UserInputType.Touch or
       input.UserInputType == Enum.UserInputType.Keyboard then
        return
    end
end)

-- Thêm một lớp chặn input nữa
local inputBlocker = Instance.new("TextButton")
inputBlocker.Name = "InputBlocker"
inputBlocker.Size = UDim2.new(1, 0, 1, 0)
inputBlocker.Position = UDim2.new(0, 0, 0, 0)
inputBlocker.BackgroundTransparency = 1
inputBlocker.Text = ""
inputBlocker.ZIndex = 999999
inputBlocker.Visible = true
inputBlocker.Parent = loadingFrame

-- Chặn tất cả input khi loading
inputBlocker.InputBegan:Connect(function()
    return
end)

inputBlocker.InputChanged:Connect(function()
    return
end)

inputBlocker.InputEnded:Connect(function()
    return
end)
