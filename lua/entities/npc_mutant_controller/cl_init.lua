include('shared.lua')

function ENT:ChooseRandPoses()
	self.RandPoses = {}
	
	for P=1, 4 do
		self.RandPoses[P] = Vector(math.Rand(-1,1),math.Rand(-1,1),0):GetNormalized()*math.random(30,100)
	end
end

function ENT:Initialize()
	self:ChooseRandPoses()
end

-- The solid body stays in the opaque pass for decals; the blended copies draw in the translucent pass.
ENT.RenderGroup = RENDERGROUP_BOTH

function ENT:SeesIllusions()
	return ix and LocalPlayer():GetCharacter() and LocalPlayer():Alive() and LocalPlayer():GetPsyHealth() < 75
		and not LocalPlayer():GetNWBool("ix_psysuppressed")
end

function ENT:DrawAt(position, angles)
	local realPosition = self:GetPos()
	self:SetPos(position)
	self:SetAngles(angles)
	self:SetupBones()
	self:DrawModel()
	self:SetPos(realPosition)
end

function ENT:Draw()
	local jitter = self:SeesIllusions() and VectorRand() * math.random(5, 10) or vector_origin
	self:DrawAt(self:GetPos() + jitter, self:GetAngles())
end

function ENT:DrawTranslucent()
	if not self:SeesIllusions() then
		self.RandPoses = nil
		return
	end
	if not istable(self.RandPoses) then self:ChooseRandPoses() end

	render.SetBlend(((100 - LocalPlayer():GetPsyHealth()) / 100) * 2.2)
	for P = 1, #self.RandPoses do
		self:DrawAt(self:GetPos() + self.RandPoses[P] + VectorRand() * math.random(5, 10), self:GetAngles())
	end
	render.SetBlend(1)
end
