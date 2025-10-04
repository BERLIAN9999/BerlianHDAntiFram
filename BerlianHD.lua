--// 👑 KING BERLIAN 👑 Smart HD Optimizer
--// Buat pengalaman lancar + tetap grafik HD
--// Taruh di StarterPlayerScripts

--=== SERVICES ===--
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")

--=== GUI SETUP ===--
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KING_BERLIAN_Optimizer"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 230, 0, 110)
MainFrame.Position = UDim2.new(0.05, 0, 0.6, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BackgroundTransparency = 0.2
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Title.Text = "👑 KING BERLIAN 👑"
Title.Font = Enum.Font.Fantasy
Title.TextScaled = true
Title.TextColor3 = Color3.fromRGB(0, 170, 255)
Title.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0.9, 0, 0.4, 0)
ToggleButton.Position = UDim2.new(0.05, 0, 0.45, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleButton.Text = "🔵 Mode HD ON"
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextScaled = true
ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 255)
ToggleButton.Parent = MainFrame

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 12)
local ButtonCorner = Instance.new("UICorner", ToggleButton)
ButtonCorner.CornerRadius = UDim.new(0, 12)

--=== OPTIMIZER LOGIC ===--
local isOn = true
local avgFps = 60

-- Fungsi aktifkan mode HD
local function enableHD()
	pcall(function()
		Lighting.GlobalShadows = true
		Lighting.Brightness = 2
		Lighting.EnvironmentDiffuseScale = 1
		Lighting.EnvironmentSpecularScale = 1
		Lighting.FogEnd = 100000
		Lighting.Ambient = Color3.fromRGB(200, 200, 200)
		Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
		Lighting.ClockTime = 14

		if not Lighting:FindFirstChildOfClass("BloomEffect") then
			local bloom = Instance.new("BloomEffect", Lighting)
			bloom.Intensity = 0.4
			bloom.Threshold = 0.9
		end
		if not Lighting:FindFirstChildOfClass("ColorCorrectionEffect") then
			local cc = Instance.new("ColorCorrectionEffect", Lighting)
			cc.Brightness = 0.05
			cc.Contrast = 0.2
			cc.Saturation = 0.25
		end
	end)
	print("💎 Mode HD aktif")
end

-- Fungsi mode ringan
local function enableSmooth()
	pcall(function()
		Lighting.GlobalShadows = false
		Lighting.Brightness = 1
		Lighting.EnvironmentSpecularScale = 0
		Lighting.EnvironmentDiffuseScale = 0
		for _, v in ipairs(workspace:GetDescendants()) do
			if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
				v.Enabled = false
			end
		end
	end)
	print("⚡ Mode Smooth aktif (anti ngeframe)")
end

-- Mode adaptif otomatis
local function getFPS()
	local t = tick()
	RunService.RenderStepped:Wait()
	return 1 / (tick() - t)
end

task.spawn(function()
	while task.wait(3) do
		if not isOn then continue end
		local fpsNow = getFPS()
		avgFps = (avgFps * 0.7) + (fpsNow * 0.3)

		if avgFps < 40 then
			enableSmooth()
		elseif avgFps > 55 then
			enableHD()
		end
	end
end)

-- Fungsi tombol
ToggleButton.MouseButton1Click:Connect(function()
	isOn = not isOn
	if isOn then
		enableHD()
		ToggleButton.Text = "🔵 Mode HD ON"
		ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 255)
	else
		enableSmooth()
		ToggleButton.Text = "⚫ Mode HD OFF"
		ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
end)

-- Awal: aktifkan mode HD
enableHD()

print("✅ KING BERLIAN Smart HD Optimizer siap digunakan!")
