-- FpsMenu — Loadstring (Login + Menú Principal + F1 Toggle en PC)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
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
statusNote.Text = "Toca Login para abrir el menú (F1 en PC)"
statusNote.TextColor3 = Color3.fromRGB(130, 130, 140)
statusNote.TextSize = 11
statusNote.Font = Enum.Font.Gotham
statusNote.Parent = loginFrame

-- ================= MENÚ PRINCIPAL =================
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.fromOffset(470, 295)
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
pad.PaddingTop = UDim.new(0, 10)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingRight = UDim.new(0, 10)
pad.PaddingBottom = UDim.new(0, 10)
pad.Parent = scroll

local function createToggleBtn(labelText, onToggle)
	local state = false
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 36)
	btn.BackgroundColor3 = Color3.fromRGB(32, 32, 39)
	btn.TextColor3 = Color3.fromRGB(235, 235, 240)
	btn.Text = labelText .. ": OFF"
	btn.TextSize = 13
	btn.Font = Enum.Font.GothamMedium
	btn.BorderSizePixel = 0
	btn.Parent = scroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	local function setState(newState)
		state = newState
		btn.Text = labelText .. (state and ": ON" or ": OFF")
		btn.BackgroundColor3 = state and Color3.fromRGB(165, 32, 32) or Color3.fromRGB(32, 32, 39)
	end

	btn.MouseButton1Click:Connect(function()
		setState(not state)
		onToggle(state)
	end)

	return setState
end

local function createActionBtn(labelText, onClick)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 36)
	btn.BackgroundColor3 = Color3.fromRGB(32, 32, 39)
	btn.TextColor3 = Color3.fromRGB(235, 235, 240)
	btn.Text = labelText
	btn.TextSize = 13
	btn.Font = Enum.Font.GothamMedium
	btn.BorderSizePixel = 0
	btn.Parent = scroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	btn.MouseButton1Click:Connect(function()
		onClick(btn)
	end)
end

-- Funciones
local isLoggedIn = false
local fastRunEnabled = false
local noclipEnabled = false
local noclipSpeed = 35
local setNoclipUI

createActionBtn("Apply Health", function(btn)
	local hum = getCharParts()
	if hum then
		hum.Health = hum.MaxHealth
		btn.Text = "Apply Health (OK)"
		task.delay(1, function() btn.Text = "Apply Health" end)
	end
end)

createToggleBtn("Fast Run", function(enabled)
	fastRunEnabled = enabled
	local hum = getCharParts()
	if hum then
		hum.WalkSpeed = enabled and 34 or 16
	end
end)

setNoclipUI = createToggleBtn("Noclip", function(enabled)
	noclipEnabled = enabled
end)

createActionBtn("Cerrar Sesión", function()
	isLoggedIn = false
	noclipEnabled = false
	if setNoclipUI then setNoclipUI(false) end
	menuFrame.Visible = false
	loginFrame.Visible = true
end)

-- Tecla F1 en PC para cerrar / abrir el menú
UserInputService.InputBegan:Connect(function(input, _gameProcessed)
	if input.KeyCode == Enum.KeyCode.F1 then
		if not isLoggedIn then
			loginFrame.Visible = not loginFrame.Visible
		else
			local nextVisible = not menuFrame.Visible
			menuFrame.Visible = nextVisible
			if not nextVisible then
				noclipEnabled = false
				if setNoclipUI then setNoclipUI(false) end
			end
		end
	end
end)

RunService.RenderStepped:Connect(function(dt)
	if not noclipEnabled then return end
	local hum, hrp, char = getCharParts()
	if not hum or not hrp or not char then return end

	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = false
		end
	end

	local moveDir = hum.MoveDirection
	if moveDir.Magnitude > 0 then
		hrp.CFrame = hrp.CFrame + (moveDir.Unit * noclipSpeed * dt)
	elseif UserInputService:IsKeyDown(Enum.KeyCode.W) then
		hrp.CFrame = hrp.CFrame + (workspace.CurrentCamera.CFrame.LookVector * noclipSpeed * dt)
	end
end)

loginBtn.MouseButton1Click:Connect(function()
	local name = userBox.Text ~= "" and userBox.Text or player.Name
	clientLbl.Text = name .. " · Client"
	isLoggedIn = true
	loginFrame.Visible = false
	menuFrame.Visible = true
end)
