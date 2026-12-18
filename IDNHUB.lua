
-- IDN HUB V3 | RED DRIP
-- GUI DEMO

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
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

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(190, 0, 0)
title.Text = "IDN HUB V3"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(40, 40)
close.Position = UDim2.new(1, -45, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(100,0,0)
close.Parent = main
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(40, 40)
mini.Position = UDim2.new(1, -85, 0, 5)
mini.Text = "-"
mini.TextColor3 = Color3.new(1,1,1)
mini.BackgroundColor3 = Color3.fromRGB(100,0,0)
mini.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(0, 55)
content.Size = UDim2.new(1, 0, 1, -55)
content.BackgroundTransparency = 1
content.Parent = main

local function makeButton(name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, 42)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = Color3.fromRGB(130,0,0)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.Parent = content
    Instance.new("UICorner", b)
    return b
end

makeButton("HOUSE MENU", 15)
makeButton("VEHICLE MENU", 70)
makeButton("SETTINGS", 125)

local minimized = false

mini.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    main:TweenSize(
        minimized and UDim2.fromOffset(290,55)
        or UDim2.fromOffset(290,300),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        0.25,
        true
    )
end)

main.Size = UDim2.fromOffset(0,0)
main:TweenSize(
    UDim2.fromOffset(290,300),
    Enum.EasingDirection.Out,
    Enum.EasingStyle.Back,
    0.4,
    true
)
