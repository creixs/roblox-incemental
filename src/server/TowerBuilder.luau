--[[
	TowerBuilder
	Baut einen Turmabschnitt: eine Mittelsäule mit Plattformen,
	die sich spiralförmig nach oben winden.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local TowerBuilder = {}

local function newPart(name: string, size: Vector3, cframe: CFrame, color: Color3, parent: Instance): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.CFrame = cframe
	part.Color = color
	part.Anchored = true
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = parent
	return part
end

-- Farbe wandert mit der Höhe durch den Regenbogen.
local function colorForProgress(progress: number): Color3
	return Color3.fromHSV((0.55 + progress * 0.45) % 1, 0.6, 0.95)
end

-- Baut den Turm in `parent` (meist workspace).
-- Gibt das Turm-Model und die SpawnLocation zurück.
function TowerBuilder.build(parent: Instance): (Model, SpawnLocation)
	local origin = Config.TOWER_ORIGIN
	local rng = Random.new(Config.TOWER_SEED)

	local tower = Instance.new("Model")
	tower.Name = "Tower"

	local platforms = Instance.new("Folder")
	platforms.Name = "Platforms"
	platforms.Parent = tower

	-- Start: SpawnLocation am Fuß der Spirale (Winkel 0)
	local radius = Config.PLATFORM_RADIUS
	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "TowerSpawn"
	spawn.Size = Vector3.new(8, 1, 8)
	spawn.CFrame = CFrame.new(origin + Vector3.new(radius, 0.5, 0))
	spawn.Anchored = true
	spawn.Duration = 0 -- kein Schutzschild nach dem Spawnen
	spawn.Color = Color3.fromRGB(90, 200, 120)
	spawn.TopSurface = Enum.SurfaceType.Smooth
	spawn.Parent = tower

	-- Plattformen in einer Spirale um die Mitte
	local count = Config.PLATFORMS_PER_SECTION
	local angle = 0
	local topY = 0 -- Oberkante der letzten Plattform

	for i = 1, count do
		angle += math.rad(Config.ANGLE_STEP_DEG)
		topY += rng:NextNumber(Config.RISE_MIN, Config.RISE_MAX)

		local width = rng:NextNumber(Config.PLATFORM_SIZE_MIN, Config.PLATFORM_SIZE_MAX)
		local position = origin + Vector3.new(math.cos(angle) * radius, topY - 0.5, math.sin(angle) * radius)
		-- Plattform zur Mitte hin ausrichten
		local cframe = CFrame.new(position) * CFrame.Angles(0, -angle, 0)

		local platform = newPart(
			string.format("Platform%02d", i),
			Vector3.new(width, 1, width),
			cframe,
			colorForProgress(i / count),
			platforms
		)
		platform.Material = Enum.Material.SmoothPlastic
	end

	-- Mittelsäule; ihr Dach liegt eine Stufe über der letzten Plattform
	local coreHeight = topY + Config.RISE_MIN
	local core = newPart(
		"Core",
		Vector3.new(Config.CORE_SIZE, coreHeight, Config.CORE_SIZE),
		CFrame.new(origin + Vector3.new(0, coreHeight / 2, 0)),
		Color3.fromRGB(60, 64, 80),
		tower
	)
	core.Material = Enum.Material.Concrete

	-- Gipfel-Markierung auf dem Dach (nur Deko, nicht kollidierbar)
	local summit = newPart(
		"Summit",
		Vector3.new(Config.CORE_SIZE - 2, 0.2, Config.CORE_SIZE - 2),
		CFrame.new(origin + Vector3.new(0, coreHeight + 0.1, 0)),
		Color3.fromRGB(255, 210, 60),
		tower
	)
	summit.Material = Enum.Material.Neon
	summit.CanCollide = false

	tower.Parent = parent
	return tower, spawn
end

return TowerBuilder
