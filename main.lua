-- UMANG HUB W/F/L
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "UMANG_HUB"
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300,250)
frame.Position = UDim2.new(.5,-150,.5,-125)
frame.BackgroundColor3 = Color3.fromRGB(25,15,40)
frame.Parent = gui

local function box(y,placeholder)
    local b = Instance.new("TextBox")
    b.Size = UDim2.fromOffset(260,40)
    b.Position = UDim2.fromOffset(20,y)
    b.PlaceholderText = placeholder
    b.Text = ""
    b.Parent = frame
    return b
end

local mine = box(20,"Your fruit value")
local theirs = box(75,"Their fruit value")

local result = Instance.new("TextLabel")
result.Size = UDim2.fromOffset(260,40)
result.Position = UDim2.fromOffset(20,190)
result.Text = "UMANG HUB"
result.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.fromOffset(260,40)
btn.Position = UDim2.fromOffset(20,135)
btn.Text = "CHECK W/F/L"
btn.Parent = frame

btn.MouseButton1Click:Connect(function()
    local a,b = tonumber(mine.Text),tonumber(theirs.Text)
    if not a or not b or a < 0 or b < 0 then
        result.Text = "Invalid values"
    elseif b > a then
        result.Text = "WIN!"
    elseif b == a then
        result.Text = "FAIR!"
    else
        result.Text = "LOSE!"
    end
end)
-- CLOSE UI BUTTON
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(45,30)
closeBtn.Position = UDim2.new(1,-50,0,5)
closeBtn.Text = "X"
closeBtn.Parent = frame

-- OPEN UI BUTTON
local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.fromOffset(90,40)
openBtn.Position = UDim2.new(0,10,0.5,0)
openBtn.Text = "OPEN UMANG"
openBtn.Visible = false
openBtn.Parent = gui

closeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    openBtn.Visible = true
end)

openBtn.MouseButton1Click:Connect(function()
    frame.Visible = true
    openBtn.Visible = false
end)
