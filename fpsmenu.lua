-- FpsMenu — Loadstring (Login + Menú Principal + Arrastrable + F1 Toggle + Silent + Skeletons)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("FpsMenuMobile") then
	playerGui.FpsMenuMobile:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "FpsMenuMobile"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function getCharParts()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart"), char
end

-- Función para hacer cualquier marco arrastrable (PC y móvil)
local function makeDraggable(frame, dragHandle)
	local handle = dragHandle or frame
	local dragging = false
	local dragInput = nil
	local dragStart = nil
	local startPos = nil

	local function updatePosition(input)
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end

	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			dragInput = input

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	handle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			updatePosition(input)
		end
	end)
end

-- ================= LOGIN =================
local loginFrame = Instance.new("Frame")
loginFrame.Size = UDim2.fromOffset(330, 225)
loginFrame.Position = UDim2.fromScale(0.5, 0.5)
loginFrame.AnchorPoint = Vector2.new(0.5, 0.5)
loginFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
loginFrame.BorderSizePixel = 0
loginFrame.Parent = gui
Instance.new("UICorner", loginFrame).CornerRadius = UDim.new(0, 10)

local loginStroke = Instance.new("UIStroke")
loginStroke.Color = Color3.fromRGB(38, 38, 45)
loginStroke.Thickness = 1
loginStroke.Parent = loginFrame

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1, -28, 0, 34)
loginTitle.Position = UDim2.fromOffset(14, 14)
loginTitle.BackgroundTransparency = 1
loginTitle.Text = "FpsMenu"
loginTitle.TextColor3 = Color3.fromRGB(224, 49, 49)
loginTitle.TextSize = 22
loginTitle.Font = Enum.Font.GothamBlack
loginTitle.TextXAlignment = Enum.TextXAlignment.Left
loginTitle.Parent = loginFrame

local userBox = Instance.new("TextBox")
userBox.Size = UDim2.new(1, -28, 0, 38)
userBox.Position = UDim2.fromOffset(14, 58)
userBox.BackgroundColor3 = Color3.fromRGB(26, 26, 31)
userBox.TextColor3 = Color3.fromRGB(243, 243, 245)
userBox.PlaceholderText = "Username"
userBox.Text = ""
userBox.TextSize = 14
userBox.Font = Enum.Font.Gotham
userBox.BorderSizePixel = 0
userBox.Parent = loginFrame
Instance.new("UICorner", userBox).CornerRadius = UDim.new(0, 6)

local passBox = Instance.new("TextBox")
passBox.Size = UDim2.new(1, -28, 0, 38)
passBox.Position = UDim2.fromOffset(14, 104)
passBox.BackgroundColor3 = Color3.fromRGB(26, 26, 31)
passBox.TextColor3 = Color3.fromRGB(243, 243, 245)
passBox.PlaceholderText = "Password"
passBox.Text = ""
passBox.TextSize = 14
passBox.Font = Enum.Font.Gotham
passBox.BorderSizePixel = 0
passBox.Parent = loginFrame
Instance.new("UICorner", passBox).CornerRadius = UDim.new(0, 6)

local loginBtn = Instance.new("TextButton")
loginBtn.Size = UDim2.new(1, -28, 0, 40)
loginBtn.Position = UDim2.fromOffset(14, 154)
loginBtn.BackgroundColor3 = Color3.fromRGB(224, 49, 49)
loginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loginBtn.Text = "Login"
loginBtn.TextSize = 14
loginBtn.Font = Enum.Font.GothamBold
loginBtn.BorderSizePixel = 0
loginBtn.Parent = loginFrame
Instance.new("UICorner", loginBtn).CornerRadius = UDim.new(0, 6)

local statusNote = Instance.new("TextLabel")
statusNote.Size = UDim2.new(1, -28, 0, 18)
statusNote.Position = UDim2.fromOffset(14, 199)
statusNote.BackgroundTransparency = 1
statusNote.Text = "Arrastra la ventana · F1 en PC"
statusNote.TextColor3 = Color3.fromRGB(130, 130, 140)
statusNote.TextSize = 11
statusNote.Font = Enum.Font.Gotham
statusNote.Parent = loginFrame

makeDraggable(loginFrame, loginTitle)

-- ================= MENÚ PRINCIPAL =================
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.fromOffset(470, 355)
menuFrame.Position = UDim2.fromScale(0.5, 0.5)
menuFrame.AnchorPoint = Vector2.new(0.5, 0.5)
menuFrame.BackgroundColor3 = Color3.fromRGB(17, 17, 20)
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.Parent = gui
Instance.new("UICorner", menuFrame).CornerRadius = UDim.new(0, 10)

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(38, 38, 45)
menuStroke.Thickness = 1
menuStroke.Parent = menuFrame

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 132, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
sidebar.BorderSizePixel = 0
sidebar.Parent = menuFrame
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)

local logoLbl = Instance.new("TextLabel")
logoLbl.Size = UDim2.new(1, -16, 0, 32)
logoLbl.Position = UDim2.fromOffset(10, 10)
logoLbl.BackgroundTransparency = 1
logoLbl.Text = "FpsMenu"
logoLbl.TextColor3 = Color3.fromRGB(224, 49, 49)
logoLbl.TextSize = 17
logoLbl.Font = Enum.Font.GothamBlack
logoLbl.TextXAlignment = Enum.TextXAlignment.Left
logoLbl.Parent = sidebar

local clientLbl = Instance.new("TextLabel")
clientLbl.Size = UDim2.new(1, -16, 0, 22)
clientLbl.Position = UDim2.new(0, 10, 1, -30)
clientLbl.BackgroundTransparency = 1
clientLbl.Text = "Client"
clientLbl.TextColor3 = Color3.fromRGB(150, 150, 160)
clientLbl.TextSize = 11
clientLbl.Font = Enum.Font.GothamMedium
clientLbl.TextXAlignment = Enum.TextXAlignment.Left
clientLbl.Parent = sidebar

-- Permite arrastrar el menú completo desde la barra lateral o el título
makeDraggable(menuFrame, sidebar)
makeDraggable(menuFrame, logoLbl)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -148, 1, -20)
scroll.Position = UDim2.fromOffset(140, 10)
scroll.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = menuFrame
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.Parent = scroll

local pad = Instance.new("UIPadding")
pad.
