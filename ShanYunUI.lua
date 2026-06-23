--zheshishanyunma
-- 山云 UI - 安全本地版 + 加载动画
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 加载动画
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "ShanYunLoading"
loadingGui.ResetOnSpawn = false
loadingGui.Parent = playerGui

local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(0, 320, 0, 160)
loadingFrame.Position = UDim2.new(0.5, -160, 0.5, -80)
loadingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
loadingFrame.Parent = loadingGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = loadingFrame

local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1, 0, 1, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "山云 UI 加载中..."
loadingText.TextColor3 = Color3.fromRGB(255, 215, 0)
loadingText.TextScaled = true
loadingText.Font = Enum.Font.GothamBold
loadingText.Parent = loadingFrame

-- 模拟加载
for i = 10, 100, 10 do
    loadingText.Text = "山云 UI 加载中... " .. i .. "%"
    wait(0.06)
end
loadingGui:Destroy()

-- 主UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ShanYunUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 320)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -160)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
title.Text = "山云 UI"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = title

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -40, 0, 120)
label.Position = UDim2.new(0, 20, 0, 70)
label.BackgroundTransparency = 1
label.Text = "这是一个测试 UI\n千万不要点下面的按钮！"
label.TextColor3 = Color3.fromRGB(255, 80, 80)
label.TextScaled = true
label.Font = Enum.Font.Gotham
label.TextWrapped = true
label.Parent = mainFrame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.75, 0, 0, 65)
btn.Position = UDim2.new(0.125, 0, 0.72, 0)
btn.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
btn.Text = "千万不要点"
btn.TextColor3 = Color3.new(1,1,1)
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 10)
btnCorner.Parent = btn

btn.MouseButton1Click:Connect(function()
    label.Text = "你点了...\n这只是本地测试，不会封号。"
    label.TextColor3 = Color3.fromRGB(255, 255, 100)
    -- 无害闪烁
    for _ = 1, 6 do
        btn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        wait(0.08)
        btn.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
        wait(0.08)
    end
end)

print("✅ 山云 UI 已成功加载")
