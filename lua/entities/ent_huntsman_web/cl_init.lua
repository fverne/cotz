include("shared.lua")

local WEB_MATERIAL = Material("aranha/teia1")
local WEB_SIZE = 36

function ENT:Draw()
	render.SetMaterial(WEB_MATERIAL)
	render.DrawSprite(self:GetPos(), WEB_SIZE, WEB_SIZE, color_white)
end

-- The orb base lights its surroundings; a web gives off nothing.
function ENT:Think()
end
