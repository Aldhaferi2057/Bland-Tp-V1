local player = game:GetService("Players").LocalPlayer
local saved = nil

repeat task.wait() until player.Character and player.Character:FindFirstChild("HumanoidRootPart")

local gui = Instance.new("ScreenGui")
gui.Name = "B"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Name = "M"
main.Parent = gui
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BorderSizePixel = 0
main.Position = UDim2.new(0.7, 0, 0.4, 0)
main.Size = UDim2.new(0, 180, 0, 110)
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel")
title.Name = "T"
title.Parent = main
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.BorderSizePixel = 0
title.Size = UDim2.new(1, 0, 0.25, 0)
title.Font = Enum.Font.GothamBold
title.Text = "Bland TP V1"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16

local save = Instance.new("TextButton")
save.Name = "S"
save.Parent = main
save.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
save.BorderSizePixel = 0
save.Position = UDim2.new(0.1, 0, 0.4, 0)
save.Size = UDim2.new(0.35, 0, 0.3, 0)
save.Font = Enum.Font.GothamBold
save.Text = "Save Place"
save.TextColor3 = Color3.fromRGB(255, 255, 255)
save.TextSize = 12

local tp = Instance.new("TextButton")
tp.Name = "T"
tp.Parent = main
tp.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
tp.BorderSizePixel = 0
tp.Position = UDim2.new(0.55, 0, 0.4, 0)
tp.Size = UDim2.new(0.35, 0, 0.3, 0)
tp.Font = Enum.Font.GothamBold
tp.Text = "TP"
tp.TextColor3 = Color3.fromRGB(255, 255, 255)
tp.TextSize = 12

save.MouseButton1Click:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        saved = player.Character.HumanoidRootPart.CFrame
    end
end)

tp.MouseButton1Click:Connect(function()
    if saved and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = saved
    end
end)

local close = Instance.new("TextButton")
close.Name = "C"
close.Parent = main
close.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
close.BorderSizePixel = 0
close.Position = UDim2.new(0.9, 0, 0.05, 0)
close.Size = UDim2.new(0.08, 0, 0.08, 0)
close.Font = Enum.Font.GothamBold
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255, 255, 255)
close.TextSize = 10
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)