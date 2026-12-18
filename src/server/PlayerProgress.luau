--[[
	PlayerProgress
	Legt leaderstats an (Rekord, Coins), misst regelmäßig die Höhe
	aller Spieler und vergibt Coins für jeden neuen Höhenrekord.

	Hinweis: Fortschritt wird noch NICHT gespeichert (kommt mit DataStore
	in einem späteren Meilenstein).
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Height = require(ReplicatedStorage.Shared.Height)

local CoinsAwarded = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CoinsAwarded") :: RemoteEvent

local PlayerProgress = {}

local function setupLeaderstats(player: Player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats" -- genau dieser Name, sonst zeigt Roblox nichts an

	local record = Instance.new("IntValue")
	record.Name = "Rekord"
	record.Value = 0
	record.Parent = leaderstats

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = leaderstats

	leaderstats.Parent = player
end

-- Später kommen hier Rebirth-Multiplikatoren dazu.
local function getCoinMultiplier(_player: Player): number
	return 1
end

local function checkPlayer(player: Player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then
		return
	end
	local height = Height.fromCharacter(player.Character, true)
	if not height then
		return
	end

	local record = leaderstats:FindFirstChild("Rekord") :: IntValue
	local coins = leaderstats:FindFirstChild("Coins") :: IntValue
	local newHeight = math.floor(height)

	if newHeight > record.Value then
		local gained = newHeight - record.Value
		local earned = math.floor(gained * Config.COINS_PER_STUD * getCoinMultiplier(player))
		record.Value = newHeight
		if earned > 0 then
			coins.Value += earned
			CoinsAwarded:FireClient(player, earned, newHeight)
		end
	end
end

function PlayerProgress.start()
	Players.PlayerAdded:Connect(setupLeaderstats)
	-- Spieler, die schon da waren, bevor das Skript lief (z. B. in Studio)
	for _, player in Players:GetPlayers() do
		setupLeaderstats(player)
	end

	task.spawn(function()
		while true do
			task.wait(Config.CHECK_INTERVAL)
			for _, player in Players:GetPlayers() do
				checkPlayer(player)
			end
		end
	end)
end

return PlayerProgress
