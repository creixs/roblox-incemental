--[[
	Main (Server)
	Startpunkt auf dem Server: baut den Turm und startet das Höhen-/Coin-System.
]]

local TowerBuilder = require(script.Parent.TowerBuilder)
local PlayerProgress = require(script.Parent.PlayerProgress)

-- Vorhandene SpawnLocations (z. B. aus dem Baseplate-Template) abschalten,
-- damit alle am Fuß des Turms starten.
for _, descendant in workspace:GetDescendants() do
	if descendant:IsA("SpawnLocation") then
		descendant.Enabled = false
	end
end

TowerBuilder.build(workspace)
PlayerProgress.start()
