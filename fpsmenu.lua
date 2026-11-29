-- FpsMenu — Estilo Red & Dark Multi-Tab UI + Streamer Proof + Silent FOV Personalizable
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("FpsMenuRedUI") then
	playerGui.FpsMenuRedUI:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "FpsMenuRedUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local COLORS = {
	SidebarBg = Color3.fromRGB(16, 16, 19),
	MainBg = Color3.fromRGB(19, 19, 23),
	TopbarBg = Color3.fromRGB(22, 22, 27),
	CardBg = Color3.fromRGB(24, 24, 29),
	CardHeader = Color3.fromRGB(27, 27, 33),
	ControlBg = Color3.fromRGB(31, 31, 38),
	ControlHover = Color3.fromRGB(38, 38, 46),
	Border = Color3.fromRGB(36, 36, 44),
	AccentRed = Color3.fromRGB(224, 49, 49),
	AccentDark = Color3.fromRGB(45, 22, 24),
	TextMain = Color3.fromRGB(235, 235, 240),
	TextMuted = Color3.fromRGB(135, 135, 148),
	TextDim = Color3.fromRGB(95, 95, 108),
}

local function getCharParts()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart"), char
end

local function makeDraggable(frame, dragHandle)
	local handle = dragHandle or frame
	local dragging, dragInput, dragStart, startPos = false, nil, nil, nil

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
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)
end

-- ================= ESTADO DE FUNCIONES =================
local isLoggedIn = false
local uiHiddenByF1 = false
local recordingDetected = false
local state = {
	fastRun = false,
	noclip = false,
	noclipSpeed = 35,
	healthAmount = 100,
	armorAmount = 100,
	godMode = false,
	noRagdoll = false,
	silent = false,
	silentFov = 80,
	silentSmoothness = 0.25,
	skeletons = false,
	showNames = true,
	silentRange = 350,
	streamerProof = false,
	autoHideOnRecord = true,
}

-- ================= LOGIN =================
local loginFrame = Instance.new("Frame")
loginFrame.Size = UDim2.fromOffset(330, 225)
loginFrame.Position = UDim2.fromScale(0.5, 0.5)
loginFrame.AnchorPoint = Vector2.new(0.5, 0.5)
loginFrame.BackgroundColor3 = COLORS.SidebarBg
loginFrame.BorderSizePixel = 0
loginFrame.Parent = gui
Instance.new("UICorner", loginFrame).CornerRadius = UDim.new(0, 8)
local loginStroke = Instance.new("UIStroke", loginFrame)
loginStroke.Color = COLORS.Border
loginStroke.Thickness = 1

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1, -28, 0, 34)
loginTitle.Position = UDim2.fromOffset(14, 14)
loginTitle.BackgroundTransparency = 1
loginTitle.Text = "FpsMenu"
loginTitle.TextColor3 = COLORS.AccentRed
loginTitle.TextSize = 22
loginTitle.Font = Enum.Font.GothamBlack
loginTitle.TextXAlignment = Enum.TextXAlignment.Left
loginTitle.Parent = loginFrame

local userBox = Instance.new("TextBox")
userBox.Size = UDim2.new(1, -28, 0, 38)
userBox.Position = UDim2.fromOffset(14, 58)
userBox.BackgroundColor3 = COLORS.ControlBg
userBox.TextColor3 = COLORS.TextMain
userBox.PlaceholderText = "Username"
userBox.Text = ""
userBox.TextSize = 13
userBox.Font = Enum.Font.Gotham
userBox.BorderSizePixel = 0
userBox.Parent = loginFrame
Instance.new("UICorner", userBox).CornerRadius = UDim.new(0, 6)

local passBox = Instance.new("TextBox")
passBox.Size = UDim2.new(1, -28, 0, 38)
passBox.Position = UDim2.fromOffset(14, 104)
passBox.BackgroundColor3 = COLORS.ControlBg
passBox.TextColor3 = COLORS.TextMain
passBox.PlaceholderText = "Password"
passBox.Text = ""
passBox.TextSize = 13
passBox.Font = Enum.Font.Gotham
passBox.BorderSizePixel = 0
passBox.Parent = loginFrame
Instance.new("UICorner", passBox).CornerRadius = UDim.new(0, 6)

local loginBtn = Instance.new("TextButton")
loginBtn.Size = UDim2.new(1, -28, 0, 40)
loginBtn.Position = UDim2.fromOffset(14, 154)
loginBtn.BackgroundColor3 = COLORS.AccentRed
loginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loginBtn.Text = "Login"
loginBtn.TextSize = 14
loginBtn.Font = Enum.Font.GothamBold
loginBtn.BorderSizePixel = 0
loginBtn.Parent = loginFrame
Instance.new("UICorner", loginBtn).CornerRadius = UDim.new(0, 6)

local statusNote
