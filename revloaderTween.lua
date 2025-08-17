--// Revloader TWEEN Script //--
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI Setup
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RevloaderTweenGui"
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 280)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = screenGui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "revloader TWEEN"
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.TextColor3 = Color3.fromRGB(0, 255, 150)
title.Parent = frame

-- Draggable Frame
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    frame.Position = UDim2.new(
        startPos.X.Scale, startPos.X.Offset + delta.X,
        startPos.Y.Scale, startPos.Y.Offset + delta.Y
    )
end

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
      or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Button/Label Creator
local function createButton(text, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 40)
    btn.Position = UDim2.new(0.1, 0, posY, 0)
    btn.BackgroundColor3 = Color3.fromRGB(50, 200, 120)
    btn.Text = text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 18
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = frame
    return btn
end

local function createLabel(text, posY)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.8, 0, 0, 20)
    lbl.Position = UDim2.new(0.1, 0, posY, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.TextWrapped = true
    lbl.Parent = frame
    return lbl
end

-- UI Buttons
local setBaseBtn = createButton("Set Base", 0.12)
local followBaseV2Btn = createButton("Follow Base V2", 0.32)
createLabel("basic tween movement", 0.42)
local followBaseV3Btn = createButton("Follow Base V3", 0.55)
createLabel("faster tween movement", 0.65)
local followBaseV4Btn = createButton("Follow Base V4", 0.78)
createLabel("fastest tween movement", 0.88)

-- Variables
local baseCFrame = nil
_G.isFollowingV2, _G.isFollowingV3, _G.isFollowingV4 = false, false, false

-- Set Base Button
setBaseBtn.MouseButton1Click:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        baseCFrame = player.Character.HumanoidRootPart.CFrame
        setBaseBtn.Text = "Base Set!"
        task.wait(1.5)
        setBaseBtn.Text = "Set Base"
    end
end)

-- Core Tween Function
local function followBase(speedStart, speedMax, stateVarName, btn, label)
    if not baseCFrame then
        btn.Text = "Set Base First!"
        task.wait(1.5)
        btn.Text = label
        return
    end
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
        btn.Text = "No Character!"
        task.wait(1.5)
        btn.Text = label
        return
    end
    if _G[stateVarName] then
        _G[stateVarName] = false
        btn.Text = label
        return
    end

    _G[stateVarName] = true
    btn.Text = "Following..."

    local hrp = player.Character.HumanoidRootPart
    local speed = speedStart
    while _G[stateVarName] and baseCFrame and hrp.Parent do
        local currentPos = hrp.Position
        local targetPos = baseCFrame.Position
        local direction = (targetPos - currentPos).Unit
        speed = math.min(speed + 1, speedMax)
        local newPos = currentPos + direction * speed * task.wait()
        local floatHeight = baseCFrame.Position.Y + 5
        newPos = Vector3.new(newPos.X, floatHeight, newPos.Z)
        hrp.CFrame = CFrame.new(newPos)
        task.wait(0.03)
    end

    _G[stateVarName] = false
    btn.Text = label
end

-- Button Events
followBaseV2Btn.MouseButton1Click:Connect(function()
    followBase(85, 95, "isFollowingV2", followBaseV2Btn, "Follow Base V2")
end)

followBaseV3Btn.MouseButton1Click:Connect(function()
    followBase(105, 110, "isFollowingV3", followBaseV3Btn, "Follow Base V3")
end)

followBaseV4Btn.MouseButton1Click:Connect(function()
    followBase(125, 145, "isFollowingV4", followBaseV4Btn, "Follow Base V4")
end)
