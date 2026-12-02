-- UMANG HUB v5.0
-- Local Trade Value Calculator
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UMANG_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 440)
main.Position = UDim2.new(0.5, -160, 0.5, -220)
main.BackgroundColor3 = Color3.fromRGB(25, 12, 45)
main.Parent = gui

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(170, 70, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 42)
title.BackgroundTransparency = 1
title.Text = "UMANG HUB v5.0"
title.TextColor3 = Color3.fromRGB(210, 150, 255)
title.TextSize = 21
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 32)
close.Position = UDim2.new(1, -43, 0, 5)
close.Text = "X"
close.Parent = main

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(105, 40)
open.Position = UDim2.new(0, 12, 0.5, 0)
open.Text = "OPEN UMANG"
open.Visible = false
open.Parent = gui

close.MouseButton1Click:Connect(function()
    main.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    main.Visible = true
    open.Visible = false
end)

-- DRAGGABLE PANEL
local dragging = false
local dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local function makeLabel(text, y)
    local obj = Instance.new("TextLabel")
    obj.Size = UDim2.new(1, -30, 0, 28)
    obj.Position = UDim2.fromOffset(15, y)
    obj.BackgroundTransparency = 1
    obj.TextColor3 = Color3.new(1, 1, 1)
    obj.TextSize = 15
    obj.Text = text
    obj.Parent = main
    return obj
end

local function makeInput(placeholder, y)
    local obj = Instance.new("TextBox")
    obj.Size = UDim2.new(1, -30, 0, 38)
    obj.Position = UDim2.fromOffset(15, y)
    obj.PlaceholderText = placeholder
    obj.Text = ""
    obj.TextSize = 16
    obj.BackgroundColor3 = Color3.fromRGB(55, 30, 80)
    obj.TextColor3 = Color3.new(1, 1, 1)
    obj.Parent = main
    Instance.new("UICorner", obj)
    return obj
end

makeLabel("YOUR OFFER", 55)
local yourValue = makeInput("Your total fruit value", 85)

makeLabel("THEIR OFFER", 135)
local theirValue = makeInput("Their total fruit value", 165)

local result = makeLabel("RESULT: Enter both values", 220)
result.TextSize = 17
result.TextColor3 = Color3.fromRGB(220, 170, 255)

local function makeButton(text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -30, 0, 40)
    b.Position = UDim2.fromOffset(15, y)
    b.Text = text
    b.TextSize = 16
    b.BackgroundColor3 = Color3.fromRGB(95, 40, 145)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Parent = main
    Instance.new("UICorner", b)
    return b
end

local check = makeButton("CHECK W / F / L", 270)
local reset = makeButton("RESET TRADE", 320)

check.MouseButton1Click:Connect(function()
    local a = tonumber(yourValue.Text)
    local b = tonumber(theirValue.Text)

    if not a or not b or a < 0 or b < 0 then
        result.Text = "Enter valid positive values!"
        return
    end

    if a == 0 and b == 0 then
        result.Text = "Enter non-zero trade values!"
        return
    end

    local difference = math.abs(a - b) /
        math.max(a, b) * 100

    if difference <= 5 then
        result.Text = "RESULT: FAIR (F)"
    elseif b > a then
        result.Text = "RESULT: WIN (W)"
    else
        result.Text = "RESULT: LOSE (L)"
    end
end)

reset.MouseButton1Click:Connect(function()
    yourValue.Text = ""
    theirValue.Text = ""
    result.Text = "RESULT: Enter both values"
end)

makeLabel("BHAICHARA ON TOP", 380)
