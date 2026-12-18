--[[
	Config
	Alle Zahlen, an denen man drehen kann, an einem Ort.
	Hier kannst du gefahrlos experimentieren: Wert ändern, speichern,
	Rojo synchronisiert, Spiel neu starten.
]]

local Config = {}

-- Turm -----------------------------------------------------------------

-- Mittelpunkt des Turms (Unterkante). Die Baseplate im Roblox-Template
-- hat ihre Oberkante bei Y = 0.
Config.TOWER_ORIGIN = Vector3.new(0, 0, 0)

-- Gleicher Seed = gleicher Turm. Andere Zahl = andere Plattform-Anordnung.
Config.TOWER_SEED = 12345

-- Anzahl Plattformen im ersten Abschnitt.
Config.PLATFORMS_PER_SECTION = 40

-- Abstand der Plattformen von der Turmmitte (in Studs).
Config.PLATFORM_RADIUS = 16

-- Wie weit sich die Spirale pro Plattform dreht (Grad).
-- Größer = weitere Sprünge.
Config.ANGLE_STEP_DEG = 32

-- Höhenunterschied zwischen zwei Plattformen (zufällig dazwischen).
-- Normale Sprunghöhe in Roblox ist ca. 7,2 Studs.
Config.RISE_MIN = 3.5
Config.RISE_MAX = 5.5

-- Kantenlänge der quadratischen Plattformen (zufällig dazwischen).
Config.PLATFORM_SIZE_MIN = 6
Config.PLATFORM_SIZE_MAX = 8

-- Breite der Mittelsäule. Ihr Dach ist das Ziel des Abschnitts.
Config.CORE_SIZE = 16

-- Höhe & Coins -----------------------------------------------------------

-- Höhe 0 = Boden (Oberkante Baseplate).
Config.GROUND_Y = 0

-- Wie oft der Server die Höhe aller Spieler prüft (Sekunden).
Config.CHECK_INTERVAL = 0.25

-- Coins pro Stud neuer Rekordhöhe.
Config.COINS_PER_STUD = 1

return Config
