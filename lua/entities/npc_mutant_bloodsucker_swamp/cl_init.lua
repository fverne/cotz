include("shared.lua")

ENT.RenderGroup = RENDERGROUP_BOTH

function ENT:Draw()
	self:STALKERNPCDrawUncloaked()
end

function ENT:DrawTranslucent()
	self:STALKERNPCDrawCloaked()
end
