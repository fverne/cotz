include('shared.lua')

function ENT:Initialize()
	self.RealModel = "models/gsc/s.t.a.l.k.e.r/monsters/burer.mdl"
end

-- The body stays in the opaque pass for decals; the refracting shield draws in the translucent pass.
ENT.RenderGroup = RENDERGROUP_BOTH

function ENT:Draw()
	self:DrawModel()
end

function ENT:DrawTranslucent()
	if self:GetSequence() ~= self:LookupSequence("S_Shield_Idle") then return end

	local TEMP_SelfModel = self:GetModel()
	local TEMP_SelfMat = self:GetMaterial()
	local TEMP_SelfPos = self:GetPos()
	local TEMP_SelfAng = self:GetAngles()
	local TEMP_SelfScale = self:GetModelScale()
	local TEMP_SelfAnim = self:GetSequence()

	self:SetModel("models/props_phx/misc/smallcannonball.mdl")
	self:SetMaterial("models/shadertest/predator")
	self:SetPos(self:GetPos() + self:GetForward() * 30 + Vector(0, 0, 30))
	self:SetModelScale(8)
	self:SetupBones()
	self:DrawModel()

	self:SetModel(TEMP_SelfModel)
	self:SetMaterial(TEMP_SelfMat)
	self:SetPos(TEMP_SelfPos)
	self:SetAngles(TEMP_SelfAng)
	self:SetModelScale(TEMP_SelfScale)
	self:SetSequence(TEMP_SelfAnim)
end
