
Fly Gui V2🇧🇷

-- Remover GUI antiga
if game.CoreGui:FindFirstChild("FlyGuiV2") then
	game.CoreGui:FindFirstChild("FlyGuiV2"):Destroy()
end

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

-- Criar GUI principal
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "FlyGuiV2"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 180)
frame.Position = UDim2.new(0.5, -160, 0.4, -90)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

-- Título
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -30, 0, 30)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Fly Gui V2"
title.Font = Enum.Font.SourceSansItalic
title.TextSize = 24
title.TextColor3 = Color3.new(1,1,1)

-- Botão de fechar GUI
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -30, 0, 0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 20
closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- Criar botões
local function createBtn(name, pos, text)
	local btn = Instance.new("TextButton", frame)
	btn.Name = name
	btn.Position = pos
	btn.Size = UDim2.new(0, 90, 0, 30)
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Text = text
	btn.Font = Enum.Font.SourceSansBold
	btn.TextSize = 18
	return btn
end

local flyBtn = createBtn("Fly", UDim2.new(0, 10, 0, 40), "Fly")
local upBtn = createBtn("Up", UDim2.new(0, 220, 0, 40), "UP")
local minusBtn = createBtn("Minus", UDim2.new(0, 10, 0, 80), "-")
local plusBtn = createBtn("Plus", UDim2.new(0, 105, 0, 80), "+")
local downBtn = createBtn("Down", UDim2.new(0, 220, 0, 80), "DOWN")

-- Labels
local speedLabel = Instance.new("TextLabel", frame)
speedLabel.Position = UDim2.new(0, 105, 0, 40)
speedLabel.Size = UDim2.new(0, 90, 0, 30)
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.Font = Enum.Font.SourceSansBold
speedLabel.TextSize = 16

local nameLabel = Instance.new("TextLabel", frame)
nameLabel.Position = UDim2.new(0, 10, 0, 140)
nameLabel.Size = UDim2.new(1, -20, 0, 20)
nameLabel.BackgroundTransparency = 1
nameLabel.TextColor3 = Color3.new(1,1,1)
nameLabel.Font = Enum.Font.SourceSansBold
nameLabel.TextSize = 16
nameLabel.Text = "N: " .. player.Name

-- Mensagem de instrução com botão de fechar
local msgFrame = Instance.new("Frame", gui)
msgFrame.Size = UDim2.new(0, 450, 0, 40)
msgFrame.Position = UDim2.new(0.5, -225, 0.3, -20)
msgFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
msgFrame.BorderSizePixel = 0

local msgLabel = Instance.new("TextLabel", msgFrame)
msgLabel.Size = UDim2.new(1, -30, 1, 0)
msgLabel.Position = UDim2.new(0, 0, 0, 0)
msgLabel.BackgroundTransparency = 1
msgLabel.TextColor3 = Color3.new(1,1,1)
msgLabel.Font = Enum.Font.SourceSansBold
msgLabel.TextSize = 18
msgLabel.TextWrapped = true
msgLabel.Text = "Aperte (V) pra voar e Aperte (P) para diminuir a velocidade e (U) para aumentar a velocidade"

local msgCloseBtn = Instance.new("TextButton", msgFrame)
msgCloseBtn.Size = UDim2.new(0, 30, 1, 0)
msgCloseBtn.Position = UDim2.new(1, -30, 0, 0)
msgCloseBtn.Text = "X"
msgCloseBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
msgCloseBtn.TextColor3 = Color3.new(1,1,1)
msgCloseBtn.Font = Enum.Font.SourceSansBold
msgCloseBtn.TextSize = 20
msgCloseBtn.MouseButton1Click:Connect(function()
	msgFrame:Destroy()
end)

-- Auto remover após 6 segundos
task.delay(6, function()
	if msgFrame and msgFrame.Parent then
		msgFrame:Destroy()
	end
end)

-- Fly logic
local flying = false
local speed = 50
local bv, bg = nil, nil
local moveKeys = {W=false, A=false, S=false, D=false, Q=false, E=false}
speedLabel.Text = "Speed: " .. speed

local function flyLoop()
	while flying and task.wait() do
		local cam = workspace.CurrentCamera
		local dir = Vector3.zero

		local hum = character:FindFirstChildWhichIsA("Humanoid")
		if hum and hum.MoveDirection.Magnitude > 0 then
			dir += hum.MoveDirection
		end

		if moveKeys.W then dir += cam.CFrame.LookVector end
		if moveKeys.S then dir -= cam.CFrame.LookVector end
		if moveKeys.A then dir -= cam.CFrame.RightVector end
		if moveKeys.D then dir += cam.CFrame.RightVector end
		if moveKeys.Q then dir += Vector3.new(0, 1, 0) end
		if moveKeys.E then dir -= Vector3.new(0, 1, 0) end

		if dir.Magnitude > 0 then
			dir = dir.Unit * speed
		end

		if bv then bv.Velocity = dir end
		if bg then bg.CFrame = cam.CFrame end
	end
end

flyBtn.MouseButton1Click:Connect(function()
	flying = not flying
	if flying then
		bv = Instance.new("BodyVelocity", hrp)
		bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		bv.Velocity = Vector3.zero

		bg = Instance.new("BodyGyro", hrp)
		bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
		bg.P = 9e4
		bg.CFrame = hrp.CFrame

		coroutine.wrap(flyLoop)()
	else
		if bv then bv:Destroy() end
		if bg then bg:Destroy() end
	end
end)

-- UP/DOWN pequenos
local increment = 5
upBtn.MouseButton1Click:Connect(function()
	if flying and hrp then
		hrp.CFrame = hrp.CFrame + Vector3.new(0, increment, 0)
	end
end)

downBtn.MouseButton1Click:Connect(function()
	if flying and hrp then
		hrp.CFrame = hrp.CFrame - Vector3.new(0, increment, 0)
	end
end)

-- Velocidade +/-
plusBtn.MouseButton1Click:Connect(function()
	speed = math.clamp(speed + 10, 10, 300)
	speedLabel.Text = "Speed: " .. speed
end)

minusBtn.MouseButton1Click:Connect(function()
	speed = math.clamp(speed - 10, 10, 300)
	speedLabel.Text = "Speed: " .. speed
end)

-- Suporte WASD e atalhos
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	local key = input.KeyCode

	if key == Enum.KeyCode.W then moveKeys.W = true end
	if key == Enum.KeyCode.A then moveKeys.A = true end
	if key == Enum.KeyCode.S then moveKeys.S = true end
	if key == Enum.KeyCode.D then moveKeys.D = true end
	if key == Enum.KeyCode.Q then moveKeys.Q = true end
	if key == Enum.KeyCode.E then moveKeys.E = true end

	if key == Enum.KeyCode.V then
		flyBtn:Activate()
	end

	if key == Enum.KeyCode.U then
		speed = math.clamp(speed + 10, 10, 300)
		speedLabel.Text = "Speed: " .. speed
	end

	if key == Enum.KeyCode.P then
		speed = math.clamp(speed - 10, 10, 300)
		speedLabel.Text = "Speed: " .. speed
	end
end)

UserInputService.InputEnded:Connect(function(input)
	local key = input.KeyCode
	if key == Enum.KeyCode.W then moveKeys.W = false end
	if key == Enum.KeyCode.A then moveKeys.A = false end
	if key == Enum.KeyCode.S then moveKeys.S = false end
	if key == Enum.KeyCode.D then moveKeys.D = false end
	if key == Enum.KeyCode.Q then moveKeys.Q = false end
	if key == Enum.KeyCode.E then moveKeys.E = false end
end)
