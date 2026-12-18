--[[
	HeightDisplay (Client)
	Zeigt oben in der Mitte die aktuelle Höhe, den Rekord und die Coins an.
	Bei einem neuen Rekord fliegt ein "+X Coins" über den Bildschirm.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Height = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Height"))
local CoinsAwarded = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CoinsAwarded") :: RemoteEvent

local player = Players.LocalPlayer
local leaderstats = player:WaitForChild("leaderstats")
local recordValue = leaderstats:WaitForChild("Rekord") :: IntValue
local coinsValue = leaderstats:WaitForChild("Coins") :: IntValue

-- UI aufbauen -------------------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "HeightDisplay"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.new(0.5, 0, 0, 12)
panel.Size = UDim2.fromOffset(260, 92)
panel.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
panel.BackgroundTransparency = 0.25
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = panel

local function newLabel(name: string, y: number, textSize: number, color: Color3): TextLabel
	local label = Instance.new("TextLabel")
	label.Name = name
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(0, y)
	label.Size = UDim2.new(1, 0, 0, textSize + 4)
	label.Font = Enum.Font.GothamBold
	label.TextSize = textSize
	label.TextColor3 = color
	label.Parent = panel
	return label
end

local heightLabel = newLabel("Height", 8, 30, Color3.fromRGB(255, 255, 255))
local recordLabel = newLabel("Record", 46, 16, Color3.fromRGB(180, 190, 210))
local coinsLabel = newLabel("Coins", 66, 16, Color3.fromRGB(255, 210, 60))

gui.Parent = player:WaitForChild("PlayerGui")

-- Werte aktualisieren -----------------------------------------------------

local function updateStats()
	recordLabel.Text = string.format("Rekord: %d", recordValue.Value)
	coinsLabel.Text = string.format("Coins: %d", coinsValue.Value)
end
recordValue.Changed:Connect(updateStats)
coinsValue.Changed:Connect(updateStats)
updateStats()

-- Aktuelle Höhe jeden Frame (auch in der Luft)
RunService.RenderStepped:Connect(function()
	local height = Height.fromCharacter(player.Character, false)
	heightLabel.Text = string.format("Höhe: %d", math.floor(height or 0))
end)

-- "+X Coins"-Popup ---------------------------------------------------------

CoinsAwarded.OnClientEvent:Connect(function(earned: number, _newRecord: number)
	local popup = Instance.new("TextLabel")
	popup.BackgroundTransparency = 1
	popup.AnchorPoint = Vector2.new(0.5, 0)
	popup.Position = UDim2.new(0.5, 0, 0, 110)
	popup.Size = UDim2.fromOffset(200, 30)
	popup.Font = Enum.Font.GothamBold
	popup.TextSize = 24
	popup.TextColor3 = Color3.fromRGB(255, 210, 60)
	popup.TextStrokeTransparency = 0.5
	popup.Text = string.format("+%d Coins", earned)
	popup.Parent = gui

	local tween = TweenService:Create(popup, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 150),
		TextTransparency = 1,
		TextStrokeTransparency = 1,
	})
	tween.Completed:Connect(function()
		popup:Destroy()
	end)
	tween:Play()
end)
