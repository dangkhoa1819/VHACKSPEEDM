-- Sản xuất bởi LongNoob92

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

-- GUI setup
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "VHACK_GUI"
gui.ResetOnSpawn = false

-- Toggle Button
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0, 50, 0, 50)
toggle.Position = UDim2.new(0, 20, 0.5, -25)
toggle.Text = "VHACK"
toggle.BackgroundColor3 = Color3.new(0, 0, 0)
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 14
toggle.Parent = gui

Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", toggle).Color = Color3.new(1, 1, 1)

-- Main Frame
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 240)
frame.Position = UDim2.new(0, -320, 0.5, -120)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Visible = false
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", frame).Color = Color3.new(1, 1, 1)

-- Close Button
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

-- Tabs: LOCAL and OTHERS
local tabLocal = Instance.new("TextLabel", frame)
tabLocal.Size = UDim2.new(1, -20, 0, 25)
tabLocal.Position = UDim2.new(0, 10, 0, 40)
tabLocal.Text = "Local Speed"
tabLocal.TextColor3 = Color3.fromRGB(255, 0, 0)
tabLocal.BackgroundTransparency = 1
tabLocal.Font = Enum.Font.GothamBold
tabLocal.TextSize = 18

local speedDisplay = Instance.new("TextLabel", frame)
speedDisplay.Size = UDim2.new(0, 120, 0, 25)
speedDisplay.Position = UDim2.new(0, 10, 0, 70)
speedDisplay.Text = humanoid.WalkSpeed .. " speed"
speedDisplay.TextColor3 = Color3.fromRGB(255, 255, 255)
speedDisplay.BackgroundTransparency = 1
speedDisplay.Font = Enum.Font.Gotham
speedDisplay.TextSize = 14

local spdDown = Instance.new("TextButton", frame)
spdDown.Size = UDim2.new(0, 30, 0, 25)
spdDown.Position = UDim2.new(0, 140, 0, 70)
spdDown.Text = "-"
spdDown.Font = Enum.Font.GothamBold
spdDown.TextSize = 18
spdDown.Parent = frame

local spdUp = spdDown:Clone()
spdUp.Position = UDim2.new(0, 175, 0, 70)
spdUp.Text = "+"
spdUp.Parent = frame

-- Other player tab
local tabOther = Instance.new("TextLabel", frame)
tabOther.Size = UDim2.new(1, -20, 0, 25)
tabOther.Position = UDim2.new(0, 10, 0, 110)
tabOther.Text = "Other Player"
tabOther.TextColor3 = Color3.fromRGB(0, 255, 0)
tabOther.BackgroundTransparency = 1
tabOther.Font = Enum.Font.GothamBold
tabOther.TextSize = 18

local nameBox = Instance.new("TextBox", frame)
nameBox.Size = UDim2.new(0, 140, 0, 25)
nameBox.Position = UDim2.new(0, 10, 0, 140)
nameBox.PlaceholderText = "Enter name..."
nameBox.Font = Enum.Font.Gotham
nameBox.TextSize = 14
nameBox.Text = ""
nameBox.ClearTextOnFocus = false

local okBtn = Instance.new("TextButton", frame)
okBtn.Size = UDim2.new(0, 30, 0, 25)
okBtn.Position = UDim2.new(0, 160, 0, 140)
okBtn.Text = "OK"
okBtn.Visible = false
okBtn.Font = Enum.Font.GothamBold
okBtn.TextSize = 14

local noBtn = okBtn:Clone()
noBtn.Position = UDim2.new(0, 195, 0, 140)
noBtn.Text = "NO"
noBtn.Visible = false

okBtn.Parent = frame
noBtn.Parent = frame

local otherStatus = Instance.new("TextLabel", frame)
otherStatus.Size = UDim2.new(1, -20, 0, 20)
otherStatus.Position = UDim2.new(0, 10, 0, 170)
otherStatus.Text = "0 speed"
otherStatus.TextColor3 = Color3.fromRGB(255, 255, 255)
otherStatus.BackgroundTransparency = 1
otherStatus.Font = Enum.Font.Gotham
otherStatus.TextSize = 14

nameBox:GetPropertyChangedSignal("Text"):Connect(function()
	local target = Players:FindFirstChild(nameBox.Text)
	okBtn.Visible = target ~= nil
	noBtn.Visible = target ~= nil
end)

okBtn.MouseButton1Click:Connect(function()
	local target = Players:FindFirstChild(nameBox.Text)
	if target and target.Character then
		local h = target.Character:FindFirstChildWhichIsA("Humanoid")
		if h then
			h.WalkSpeed += 1
			otherStatus.Text = h.WalkSpeed .. " speed"
		end
	end
end)

noBtn.MouseButton1Click:Connect(function()
	local target = Players:FindFirstChild(nameBox.Text)
	if target and target.Character then
		local h = target.Character:FindFirstChildWhichIsA("Humanoid")
		if h then
			h.WalkSpeed = 0
			otherStatus.Text = "0 speed"
		end
	end
end)

-- Speed Control Local
spdUp.MouseButton1Click:Connect(function()
	humanoid.WalkSpeed += 5
	speedDisplay.Text = humanoid.WalkSpeed .. " speed"
end)

spdDown.MouseButton1Click:Connect(function()
	humanoid.WalkSpeed = math.max(0, humanoid.WalkSpeed - 5)
	speedDisplay.Text = humanoid.WalkSpeed .. " speed"
end)

-- Open/Close menu
local function openMenu()
	frame.Visible = true
	TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
		Position = UDim2.new(0, 20, 0.5, -120)
	}):Play()
end

local function closeMenu()
	TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
		Position = UDim2.new(0, -320, 0.5, -120)
	}):Play()
	task.wait(0.5)
	frame.Visible = false
end

toggle.MouseButton1Click:Connect(openMenu)
closeBtn.MouseButton1Click:Connect(closeMenu)