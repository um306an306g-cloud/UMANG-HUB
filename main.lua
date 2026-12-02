
-- UMANG HUB v5.1
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UMANG_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 490)
main.Position = UDim2.new(0.5, -160, 0.5, -245)
main.BackgroundColor3 = Color3.fromRGB(25, 12, 45)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(170, 70, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 40)
title.BackgroundTransparency = 1
title.Text = "UMANG HUB v5.1"
title.TextColor3 = Color3.fromRGB(210, 150, 255)
title.TextSize = 20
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

-- DRAG PANEL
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

-- COMMUNITY TRADE VALUE DATABASE (values in millions)
-- Estimates only; update when market values change.

local values = {
    ["Rocket"] = 0.0052,
    ["Spin"] = 0.0077,
    ["Blade"] = 0.0495,
    ["Spring"] = 0.0584,
    ["Bomb"] = 0.0804,
    ["Smoke"] = 0.101,
    ["Spike"] = 0.1816,
    ["Flame"] = 0.2499,
    ["Ice"] = 0.5768,
    ["Sand"] = 0.414,
    ["Dark"] = 0.4171,
    ["Eagle"] = 0.8282,
    ["Diamond"] = 1.01,
    ["Light"] = 0.8343,
    ["Rubber"] = 0.6969,
    ["Ghost"] = 0.7979,
    ["Magma"] = 1.12,
    ["Quake"] = 1.01,
    ["Love"] = 1.54,
    ["Spider"] = 1.52,
    ["Sound"] = 2.52,
    ["Phoenix"] = 2.62,
    ["Portal"] = 10.20,
    ["Blizzard"] = 4.95,
    ["Rumble"] = 47.53,
    ["Pain"] = 9.89,
    ["Gravity"] = 10.30,
    ["Shadow"] = 6.73,
    ["Mammoth"] = 9.89,
    ["T-Rex"] = 20.29,
    ["Dough"] = 30.09,
    ["Venom"] = 20.20,
    ["Spirit"] = 9.60,
    ["Control"] = 171.36,
    ["Buddha"] = 9.60,
    ["Gas"] = 60.18,
    ["Yeti"] = 133.32,
    ["Tiger"] = 137.74,
    ["Kitsune"] = 648.45,
    ["Dragon"] = 4690
}

local function makeLabel(text, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -24, 0, 25)
    label.Position = UDim2.fromOffset(12, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 180, 255)
    label.TextSize = 16
    label.Parent = main
    return label
end

local function makeInput(placeholder, y)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -24, 0, 34)
    box.Position = UDim2.fromOffset(12, y)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.ClearTextOnFocus = false
    box.TextSize = 14
    box.BackgroundColor3 = Color3.fromRGB(55, 30, 80)
    box.TextColor3 = Color3.new(1, 1, 1)
    box.Parent = main
    Instance.new("UICorner", box)
    return box
end

makeLabel("YOUR FRUITS", 45)

local yours = {}
for i = 1, 4 do
    yours[i] = makeInput("Your fruit " .. i, 72 + (i-1)*38)
end

makeLabel("THEIR FRUITS", 228)

local theirs = {}
for i = 1, 4 do
    theirs[i] = makeInput("Their fruit " .. i, 255 + (i-1)*38)
end

local result = makeLabel("RESULT: Choose fruits", 415)
result.TextSize = 15

local function makeButton(text, x, y, width)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(width, 35)
    b.Position = UDim2.fromOffset(x, y)
    b.Text = text
    b.TextSize = 14
    b.BackgroundColor3 = Color3.fromRGB(95, 40, 145)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Parent = main
    Instance.new("UICorner", b)
    return b
end

local check = makeButton("CHECK W/F/L", 12, 450, 145)
local reset = makeButton("RESET", 165, 450, 140)

local function getTotal(inputs)
    local total = 0
    local unknown = {}

    for _, box in ipairs(inputs) do
        local name = string.lower(box.Text:gsub("^%s*(.-)%s*$", "%1"))
        if name ~= "" then
            local found = false
            for fruit, value in pairs(values) do
                if string.lower(fruit) == name then
                    total += value
                    found = true
                    break
                end
            end
            if not found then
                table.insert(unknown, box.Text)
            end
        end
    end

    return total, unknown
end

check.MouseButton1Click:Connect(function()
    local a, unknownA = getTotal(yours)
    local b, unknownB = getTotal(theirs)

    if #unknownA > 0 or #unknownB > 0 then
        result.Text = "Unknown fruit name! Check spelling."
        return
    end

    if a == 0 and b == 0 then
        result.Text = "Enter fruits on both sides!"
        return
    end

    if a == 0 or b == 0 then
        result.Text = "Add fruits to both sides!"
        return
    end

    local difference = math.abs(a - b) / math.max(a, b)

    if difference <= 0.05 then
        result.Text = "FAIR TRADE (F)"
    elseif b > a then
        result.Text = "YOU WIN (W)"
    else
        result.Text = "YOU LOSE (L)"
    end
end)

reset.MouseButton1Click:Connect(function()
    for _, box in ipairs(yours) do
        box.Text = ""
    end
    for _, box in ipairs(theirs) do
        box.Text = ""
    end
    result.Text = "RESULT: Choose fruits"
end)

makeLabel("BHAICHARA ON TOP", 405)
