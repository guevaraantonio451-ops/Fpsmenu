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

-- ================= SKELETONS + NOMBRES =================
local hasDrawing = (typeof(Drawing) == "table" and typeof(Drawing.new) == "function")
local skeletonCache = {}

local BONE_PAIRS = {
	{ "Head", "UpperTorso" },
	{ "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" },
	{ "LeftUpperArm", "LeftLowerArm" },
	{ "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" },
	{ "RightUpperArm", "RightLowerArm" },
	{ "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" },
	{ "LeftUpperLeg", "LeftLowerLeg" },
	{ "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" },
	{ "RightUpperLeg", "RightLowerLeg" },
	{ "RightLowerLeg", "RightFoot" },
	-- Respaldo para personajes R6
	{ "Head", "Torso" },
	{ "Torso", "Left Arm" },
	{ "Torso", "Right Arm" },
	{ "Torso", "Left Leg" },
	{ "Torso", "Right Leg" },
}

local function getOrCreateSkeleton(otherPlayer)
	if skeletonCache[otherPlayer] then
		return skeletonCache[otherPlayer]
	end

	local entry = { lines = {}, nameTag = nil }
	if hasDrawing then
		for _ = 1, #BONE_PAIRS do
			local line = Drawing.new("Line")
			line.Visible = false
			line.Color = Color3.fromRGB(235, 235, 245)
			line.Thickness = 1.6
			line.Transparency = 0.9
			table.insert(entry.lines, line)
		end

		local tag = Drawing.new("Text")
		tag.Visible = false
		tag.Text = otherPlayer.DisplayName
		tag.Color = Color3.fromRGB(255, 255, 255)
		tag.Size = 15
		tag.Center = true
		tag.Outline = true
		tag.OutlineColor = Color3.fromRGB(10, 10, 14)
		entry.nameTag = tag
	end

	skeletonCache[otherPlayer] = entry
	return entry
end

local function hideSkeletonEntry(entry)
	if not entry then return end
	for _, line in ipairs(entry.lines) do
		line.Visible = false
	end
	if entry.nameTag then
		entry.nameTag.Visible = false
	end
end

local function removeSkeleton(otherPlayer)
	local entry = skeletonCache[otherPlayer]
	if not entry then return end
	if hasDrawing then
		for _, line in ipairs(entry.lines) do
			pcall(function() line:Remove() end)
		end
		if entry.nameTag then
			pcall(function() entry.nameTag:Remove() end)
		end
	end
	skeletonCache[otherPlayer] = nil
end

Players.PlayerRemoving:Connect(removeSkeleton)

local function updateSkeletons(enabled)
	if not hasDrawing then return end
	local activeCam = workspace.CurrentCamera or camera
	if not activeCam then return end

	if not enabled then
		for _, entry in pairs(skeletonCache) do
			hideSkeletonEntry(entry)
		end
		return
	end

	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		local entry = getOrCreateSkeleton(otherPlayer)
		if otherPlayer == player or not otherPlayer.Character then
			hideSkeletonEntry(entry)
		else
			local char = otherPlayer.Character
			local hum = char:FindFirstChildOfClass("Humanoid")
			local head = char:FindFirstChild("Head")
			if not hum or hum.Health <= 0 or not head then
				hideSkeletonEntry(entry)
			else
				for i, pair in ipairs(BONE_PAIRS) do
					local line = entry.lines[i]
					local partA = char:FindFirstChild(pair[1])
					local partB = char:FindFirstChild(pair[2])
					if partA and partB and partA:IsA("BasePart") and partB:IsA("BasePart") then
						local posA, visA = activeCam:WorldToViewportPoint(partA.Position)
						local posB, visB = activeCam:WorldToViewportPoint(partB.Position)
						if visA and visB and posA.Z > 0 and posB.Z > 0 then
							line.From = Vector2.new(posA.X, posA.Y)
							line.To = Vector2.new(posB.X, posB.Y)
							line.Visible = true
						else
							line.Visible = false
						end
					else
						line.Visible = false
					end
				end

				if entry.nameTag then
					local headTopPos = head.Position + Vector3.new(0, (head.Size.Y * 0.5) + 0.65, 0)
					local screenPos, onScreen = activeCam:WorldToViewportPoint(headTopPos)
					if onScreen and screenPos.Z > 0 then
						entry.nameTag.Text = otherPlayer.DisplayName
						entry.nameTag.Position = Vector2.new(screenPos.X, screenPos.Y)
						entry.nameTag.Visible = true
					else
						entry.nameTag.Visible = false
					end
				end
			end
		end
	end
end

-- ================= FUNCIONES =================
local isLoggedIn = false
local fastRunEnabled = false
local noclipEnabled = false
local silentEnabled = false
local skeletonsEnabled = false
local silentRange = 250
local noclipSpeed = 35
local setNoclipUI
local setSilentUI
local setSkeletonsUI

local function getClosestTargetPart()
	local _, hrp = getCharParts()
	if not hrp then return nil end

	local closestPart = nil
	local shortestDist = silentRange

	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		if otherPlayer ~= player and otherPlayer.Character then
			local otherHum = otherPlayer.Character:FindFirstChildOfClass("Humanoid")
			local targetPart = otherPlayer.Character:FindFirstChild("Head") or otherPlayer.Character:FindFirstChild("HumanoidRootPart")
			if otherHum and otherHum.Health > 0 and targetPart then
				local dist = (targetPart.Position - hrp.Position).Magnitude
				if dist < shortestDist then
					shortestDist = dist
					closestPart = targetPart
				end
			end
		end
	end

	return closestPart
end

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

setSilentUI = createToggleBtn("Silent", function(enabled)
	silentEnabled = enabled
end)

setSkeletonsUI = createToggleBtn("Skeletons", function(enabled)
	skeletonsEnabled = enabled
	if not enabled then
		updateSkeletons(false)
	end
end)

createActionBtn("Centrar Menú", function()
	menuFrame.Position = UDim2.fromScale(0.5, 0.5)
end)

createActionBtn("Cerrar Sesión", function()
	isLoggedIn = false
	noclipEnabled = false
	silentEnabled = false
	skeletonsEnabled = false
	if setNoclipUI then setNoclipUI(false) end
	if setSilentUI then setSilentUI(false) end
	if setSkeletonsUI then setSkeletonsUI(false) end
	updateSkeletons(false)
	menuFrame.Visible = false
	loginFrame.Visible = true
end)

-- Tecla F1 en PC solo para mostrar / ocultar la interfaz (sin apagar funciones)
UserInputService.InputBegan:Connect(function(input, _gameProcessed)
	if input.KeyCode == Enum.KeyCode.F1 then
		if not isLoggedIn then
			loginFrame.Visible = not loginFrame.Visible
		else
			menuFrame.Visible = not menuFrame.Visible
		end
	end
end)

RunService.RenderStepped:Connect(function(dt)
	updateSkeletons(skeletonsEnabled)

	if silentEnabled then
		local _target = getClosestTargetPart()
	end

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
