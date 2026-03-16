-- Wesley Hub v2

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local savedPos = nil
local infiniteJump = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,220,0,230)
frame.Position = UDim2.new(0.4,0,0.3,0)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)

local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,30)
title.Text = "Wesley Hub"
title.BackgroundColor3 = Color3.fromRGB(20,20,20)
title.TextColor3 = Color3.new(1,1,1)

-- Drag system
local dragging = false
local dragInput, mousePos, framePos

title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		mousePos = input.Position
		framePos = frame.Position
	end
end)

title.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - mousePos
		frame.Position = UDim2.new(
			framePos.X.Scale,
			framePos.X.Offset + delta.X,
			framePos.Y.Scale,
			framePos.Y.Offset + delta.Y
		)
	end
end)

-- Infinite Jump
local jumpBtn = Instance.new("TextButton",frame)
jumpBtn.Size = UDim2.new(1,-20,0,30)
jumpBtn.Position = UDim2.new(0,10,0,40)
jumpBtn.Text = "Infinite Jump OFF"

jumpBtn.MouseButton1Click:Connect(function()
	infiniteJump = not infiniteJump
	jumpBtn.Text = infiniteJump and "Infinite Jump ON" or "Infinite Jump OFF"
end)

UIS.JumpRequest:Connect(function()
	if infiniteJump then
		local char = player.Character
		if char then
			char:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
		end
	end
end)

-- Speed
local speedBtn = Instance.new("TextButton",frame)
speedBtn.Size = UDim2.new(1,-20,0,30)
speedBtn.Position = UDim2.new(0,10,0,80)
speedBtn.Text = "Speed 500"

speedBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	if char then
		char:FindFirstChildOfClass("Humanoid").WalkSpeed = 500
	end
end)

-- Save location
local saveBtn = Instance.new("TextButton",frame)
saveBtn.Size = UDim2.new(1,-20,0,30)
saveBtn.Position = UDim2.new(0,10,0,120)
saveBtn.Text = "Save Location"

saveBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	if char then
		savedPos = char.HumanoidRootPart.CFrame
	end
end)

-- Teleport
local tpBtn = Instance.new("TextButton",frame)
tpBtn.Size = UDim2.new(1,-20,0,30)
tpBtn.Position = UDim2.new(0,10,0,160)
tpBtn.Text = "Teleport"

tpBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	if char and savedPos then
		char.HumanoidRootPart.CFrame = savedPos
	end
end)

-- Close
local closeBtn = Instance.new("TextButton",frame)
closeBtn.Size = UDim2.new(1,-20,0,30)
closeBtn.Position = UDim2.new(0,10,0,200)
closeBtn.Text = "Close"

-- Open button
local openBtn = Instance.new("TextButton",gui)
openBtn.Size = UDim2.new(0,100,0,30)
openBtn.Position = UDim2.new(0,10,0,10)
openBtn.Text = "Open Hub"
openBtn.Visible = false

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
	openBtn.Visible = true
end)

openBtn.MouseButton1Click:Connect(function()
	frame.Visible = true
	openBtn.Visible = false
end)
