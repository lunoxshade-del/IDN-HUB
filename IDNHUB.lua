
-- IDN HUB RED DRIP V2
-- GUI DEMO

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "IDNHUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 300)
main.Position = UDim2.new(0.5, -145, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(190, 0, 0)
title.Text = "IDN HUB 🔴"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = main

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, 42)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    b.Text = name
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 16
    b.Font = Enum.Font.GothamBold
    b.Parent = main
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(callback)
    return b
end

button("HOUSE MENU", 70, function()
    print("House Menu")
end)

button("VEHICLE MENU", 120, function()
    print("Vehicle Menu")
end)

button("SETTINGS", 170, function()
    print("Settings")
end)

button("MINIMIZE", 220, function()
    main.Visible = false
end)
