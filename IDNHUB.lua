
-- IDN HUB | RED DRIP
-- GUI DEMO

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "IDNHUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(280, 250)
frame.Position = UDim2.new(0.5, -140, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(190, 0, 0)
title.Text = "IDN HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function makeButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Parent = frame
    return button
end

makeButton("HOUSE MENU", 70)
makeButton("VEHICLE MENU", 120)
makeButton("SETTINGS", 170)
