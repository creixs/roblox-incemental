--[[
	Height
	Berechnet, wie hoch die Füße eines Characters über dem Boden sind.
	Wird von Server (Rekorde, Coins) und Client (Anzeige) benutzt.
]]

local Config = require(script.Parent.Config)

local Height = {}

-- Y-Koordinate der Füße. Funktioniert für R15 und R6.
local function getFeetY(humanoid: Humanoid, root: BasePart): number
	if humanoid.RigType == Enum.HumanoidRigType.R15 then
		return root.Position.Y - root.Size.Y / 2 - humanoid.HipHeight
	end
	-- R6: Beine sind 2 Studs lang
	return root.Position.Y - root.Size.Y / 2 - 2
end

-- Aktuelle Höhe in Studs, oder nil, wenn kein lebender Character da ist.
-- Mit requireGrounded = true zählt nur, wenn der Spieler auf etwas steht
-- (damit ein Sprung in die Luft keinen Rekord gibt).
function Height.fromCharacter(character: Model?, requireGrounded: boolean?): number?
	if not character then
		return nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root or humanoid.Health <= 0 then
		return nil
	end
	if requireGrounded and humanoid.FloorMaterial == Enum.Material.Air then
		return nil
	end
	return math.max(0, getFeetY(humanoid, root :: BasePart) - Config.GROUND_Y)
end

return Height
