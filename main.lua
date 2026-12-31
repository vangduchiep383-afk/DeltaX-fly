
-- DELTA X | BLOX FRUITS
-- UI VERSION 2.0

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local flying = false
local speed = 50
local visible = true

local gui = Instance.new("ScreenGui")
gui.Name = "DeltaXFly"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(125, 65, 255)
    s.Thickness = 1
    s.Parent = obj
end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(420, 290)
frame.Position = UDim2.new(.5, -210, .5, -145)
frame.BackgroundColor3 = Color3.fromRGB(17, 17, 29)
frame.Parent = gui
corner(frame, 18)
stroke(frame)

-- HEADER
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 55)
title.Position = UDim2.fromOffset(20, 5)
title.BackgroundTransparency = 1
title.Text = "▲  Delta X | Blox Fruits"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

-- FLY BUTTON
local fly = Instance.new("TextButton")
fly.Size = UDim2.new(1, -30, 0, 55)
fly.Position = UDim2.fromOffset(15, 65)
fly.BackgroundColor3 = Color3.fromRGB(35, 32, 55)
fly.Text = "✈   FLY                         OFF"
fly.TextColor3 = Color3.new(1, 1, 1)
fly.TextSize = 18
fly.Font = Enum.Font.GothamBold
fly.Parent = frame
corner(fly, 12)

local function toggle()
    flying = not flying
    fly.Text = flying and "✈   FLY                         ON"
        or "✈   FLY                         OFF"
    fly.BackgroundColor3 = flying
        and Color3.fromRGB(105, 45, 220)
        or Color3.fromRGB(35, 32, 55)
end

fly.MouseButton1Click:Connect(toggle)

-- SPEED
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -30, 0, 30)
speedLabel.Position = UDim2.fromOffset(20, 130)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "⚡  SPEED: 50"
speedLabel.TextColor3 = Color3.new(1, 1, 1)
speedLabel.TextSize = 18
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = frame

local slider = Instance.new("TextBox")
slider.Size = UDim2.new(1, -40, 0, 38)
slider.Position = UDim2.fromOffset(20, 165)
slider.BackgroundColor3 = Color3.fromRGB(35, 32, 55)
slider.Text = "50"
slider.TextColor3 = Color3.new(1, 1, 1)
slider.TextSize = 18
slider.Font = Enum.Font.GothamBold
slider.Parent = frame
corner(slider, 9)

slider.FocusLost:Connect(function()
    speed = math.clamp(tonumber(slider.Text) or 50, 1, 100)
    slider.Text = tostring(speed)
    speedLabel.Text = "⚡  SPEED: " .. speed
end)

-- HIDE GUI
local hide = Instance.new("TextButton")
hide.Size = UDim2.new(1, -30, 0, 40)
hide.Position = UDim2.fromOffset(15, 220)
hide.BackgroundColor3 = Color3.fromRGB(42, 30, 65)
hide.Text = "◉   HIDE GUI"
hide.TextColor3 = Color3.fromRGB(180, 120, 255)
hide.TextSize = 17
hide.Font = Enum.Font.GothamBold
hide.Parent = frame
corner(hide, 10)

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(90, 40)
reopen.Position = UDim2.new(0, 15, 0.5, 0)
reopen.BackgroundColor3 = Color3.fromRGB(105, 45, 220)
reopen.Text = "DELTA X"
reopen.TextColor3 = Color3.new(1, 1, 1)
reopen.Visible = false
reopen.Parent = gui
corner(reopen, 10)

hide.MouseButton1Click:Connect(function()
    frame.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    frame.Visible = true
    reopen.Visible = false
end)

-- KEYBIND F
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.F then
        toggle()
    end
end)
