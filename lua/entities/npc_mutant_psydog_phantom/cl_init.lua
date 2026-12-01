include('shared.lua')

-- Deliberately faded, so it stays translucent.
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

function ENT:Initialize()
	self.RealModel = "models/monsters/psydog.mdl"
end

function ENT:Draw()

	self:SetColor(Color(255,255,255,220))
	self:DrawShadow( false ) 

	self:DrawModel()
end