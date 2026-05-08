local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local hasKey = true
local correctKey = "retrouithebest"
local keyLink = "https://discord.gg/UrDiscordServer"
local ScriptAfterKey = "HereYourScript"

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeySystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
mainFrame.BackgroundColor3 = Color3.fromRGB(170, 40, 170)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(120, 20, 120)
title.Text = "Key System"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 32
title.FontFace = Font.new("rbxasset://fonts/families/PressStart2P.json")
title.Parent = mainFrame

local retro = Instance.new("TextLabel")
retro.Size = UDim2.new(1, 0, 0, 35)
retro.Position = UDim2.new(0, 0, 0, 55)
retro.BackgroundTransparency = 1
retro.Text = "Retro UI"
retro.TextColor3 = Color3.fromRGB(255, 220, 255)
retro.TextSize = 24
retro.FontFace = Font.new("rbxasset://fonts/families/PressStart2P.json")
retro.Parent = mainFrame

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.85, 0, 0, 45)
input.Position = UDim2.new(0.075, 0, 0, 110)
input.PlaceholderText = "Input Your Key."
input.Text = ""
input.BackgroundColor3 = Color3.fromRGB(80, 20, 80)
input.TextColor3 = Color3.new(1,1,1)
input.TextSize = 20
input.FontFace = Font.new("rbxasset://fonts/families/PressStart2P.json")
input.Parent = mainFrame

local validateBtn = Instance.new("TextButton")
validateBtn.Size = UDim2.new(0.42, 0, 0, 50)
validateBtn.Position = UDim2.new(0.06, 0, 0, 175)
validateBtn.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
validateBtn.Text = "Validate Key"
validateBtn.TextColor3 = Color3.new(0, 0, 0)
validateBtn.TextSize = 22
validateBtn.FontFace = Font.new("rbxasset://fonts/families/PressStart2P.json")
validateBtn.Parent = mainFrame

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(0.42, 0, 0, 50)
copyBtn.Position = UDim2.new(0.52, 0, 0, 175)
copyBtn.BackgroundColor3 = Color3.fromRGB(60, 100, 255)
copyBtn.Text = "Copy Key Link"
copyBtn.TextColor3 = Color3.new(1,1,1)
copyBtn.TextSize = 20
copyBtn.FontFace = Font.new("rbxasset://fonts/families/PressStart2P.json")
copyBtn.Parent = mainFrame

validateBtn.MouseButton1Click:Connect(function()
    if input.Text == correctKey then
        hasKey = true
        validateBtn.Text = "CORRECT!"
        validateBtn.BackgroundColor3 = Color3.fromRGB(40, 200, 40)
        wait(1.5)
        screenGui:Destroy()
        
        if ScriptAfterKey and ScriptAfterKey ~= "HereYourScript" then
            loadstring(ScriptAfterKey)()
        end
    else
        validateBtn.Text = "WRONG KEY"
        validateBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        wait(2)
        validateBtn.Text = "Validate Key"
        validateBtn.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
    end
end)

copyBtn.MouseButton1Click:Connect(function()
    setclipboard(keyLink)
    copyBtn.Text = "COPIED!"
    wait(1.5)
    copyBtn.Text = "Copy Key Link"
end)

local dragging = false
local dragInput
local dragStart
local startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
