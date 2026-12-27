-- WW3 COMMAND HQ
-- AUTO MONEY GUI DEMO

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local money = 100000000000
local autoMoney = false

local gui = Instance.new("ScreenGui")
gui.Name = "WW3CommandHQ"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 230)
frame.Position = UDim2.new(0.5, -140, 0.5, -115)
frame.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Text = "WW3 COMMAND HQ"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundColor3 = Color3.fromRGB(35, 55, 80)
title.Parent = frame

local balance = Instance.new("TextLabel")
balance.Size = UDim2.new(1, 0, 0, 40)
balance.Position = UDim2.new(0, 0, 0, 50)
balance.Text = "BALANCE: $100,000,000,000"
balance.TextColor3 = Color3.fromRGB(0, 255, 120)
balance.BackgroundTransparency = 1
balance.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8, 0, 0, 40)
button.Position = UDim2.new(0.1, 0, 0, 105)
button.Text = "AUTO MONEY: OFF"
button.Parent = frame

button.MouseButton1Click:Connect(function()
    autoMoney = not autoMoney

    if autoMoney then
        button.Text = "AUTO MONEY: ON"
    else
        button.Text = "AUTO MONEY: OFF"
    end
end)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0.8, 0, 0, 35)
close.Position = UDim2.new(0.1, 0, 0, 160)
close.Text = "CLOSE"
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
