-- AZZA FLOATING MENU
-- Roblox Studio LocalScript
-- Blue Neon Edition | Version 1.0
-- Install as a LocalScript inside StarterGui in your own Roblox experience.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existing = playerGui:FindFirstChild("AZZA_MENU")
if existing then
    existing:Destroy()
end

local BLUE = Color3.fromRGB(20, 110, 220)
local DARK = Color3.fromRGB(8, 20, 42)
local PANEL = Color3.fromRGB(14, 35, 68)
local WHITE = Color3.fromRGB(240, 248, 255)
local CYAN = Color3.fromRGB(90, 195, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "AZZA_MENU"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 20
gui.Parent = playerGui

local function addCorner(object, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = object
end

local function addStroke(object, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = thickness
    stroke.Parent = object
end

-- Floating AZZA button
local toggle = Instance.new("TextButton")
toggle.Name = "AZZA_Toggle"
toggle.Size = UDim2.fromOffset(58, 58)
toggle.Position = UDim2.new(0, 18, 0.5, -29)
toggle.BackgroundColor3 = BLUE
toggle.Text = "A"
toggle.TextColor3 = WHITE
toggle.TextSize = 28
toggle.Font = Enum.Font.GothamBold
toggle.Parent = gui
addCorner(toggle, 30)
addStroke(toggle, CYAN, 2)

-- Main panel
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.fromOffset(270, 300)
panel.Position = UDim2.new(0.5, -135, 0.5, -150)
panel.BackgroundColor3 = DARK
panel.Visible = false
panel.Parent = gui
addCorner(panel, 16)
addStroke(panel, BLUE, 2)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -58, 0, 48)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "AZZA MENU"
title.TextColor3 = CYAN
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 34)
close.Position = UDim2.new(1, -43, 0, 7)
close.BackgroundColor3 = Color3.fromRGB(155, 45, 60)
close.Text = "X"
close.TextColor3 = WHITE
close.TextSize = 16
close.Font = Enum.Font.GothamBold
close.Parent = panel
addCorner(close, 9)

local info = Instance.new("TextLabel")
info.Name = "Info"
info.Size = UDim2.new(1, -24, 0, 72)
info.Position = UDim2.fromOffset(12, 52)
info.BackgroundColor3 = PANEL
info.Text = "Welcome to AZZA!\nBlue Neon Edition"
info.TextColor3 = WHITE
info.TextSize = 15
info.Font = Enum.Font.Gotham
info.TextWrapped = true
info.Parent = panel
addCorner(info, 10)

local function makeButton(name, text, y, callback)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, -24, 0, 42)
    button.Position = UDim2.fromOffset(12, y)
    button.BackgroundColor3 = Color3.fromRGB(20, 65, 120)
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Parent = panel
    addCorner(button, 9)
    button.Activated:Connect(callback)
end

makeButton("HomeButton", "HOME", 136, function()
    info.Text = "Welcome to AZZA!\nBlue Neon Edition"
end)

makeButton("SettingsButton", "SETTINGS", 184, function()
    info.Text = "SETTINGS\nTheme: Blue Neon\nVersion: 1.0"
end)

makeButton("AboutButton", "ABOUT", 232, function()
    info.Text = "AZZA Floating Menu\nMade for your own Roblox experience."
end)

toggle.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

close.Activated:Connect(function()
    panel.Visible = false
end)

-- Drag the floating button with touch or mouse.
local dragging = false
local dragInput
local dragStart
local startPosition

toggle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = toggle.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

toggle.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        toggle.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

print("AZZA Floating Menu loaded.")
