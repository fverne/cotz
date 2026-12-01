include( "shared.lua" )
include("cl_procedural_legs.lua")
include("cl_footsteps.lua")

-- Mutants render opaque: translucent entities get no bullet or melee decals. Only mutants with see-through
-- effects override this, with RENDERGROUP_BOTH so the solid body stays in the opaque pass.
ENT.RenderGroup = RENDERGROUP_OPAQUE

local CLOAK_MATERIAL = "models/shadertest/predator"

function ENT:Draw()
	self:DrawModel()
end

-- The cloak refracts the frame behind it, so a cloaked body has to wait for the translucent pass.
function ENT:STALKERNPCDrawUncloaked()
	if self:GetMaterial() ~= CLOAK_MATERIAL then self:DrawModel() end
end

function ENT:STALKERNPCDrawCloaked()
	if self:GetMaterial() == CLOAK_MATERIAL then self:DrawModel() end
end

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Initialize()
	if self.ProceduralLegs then self:STALKERNPCInitProceduralLegs() end
end

function ENT:Think()
	if self.cotzLegs then self:STALKERNPCThinkProceduralLegs() end
	self:STALKERNPCThinkFootsteps()
end


net.Receive("STALKERNPCRagdoll",function()
	local TEMP_ENT = net.ReadEntity()

	if(IsValid(TEMP_ENT)&&TEMP_ENT!=nil&&TEMP_ENT!=NULL) then
		local Doll = TEMP_ENT:BecomeRagdollOnClient()
		
		Doll:SetMaterial("")
		Doll:SetColor(Color(255,255,255,255))
		Doll:RemoveAllDecals()
		Doll:DrawShadow(true)
	end
end)