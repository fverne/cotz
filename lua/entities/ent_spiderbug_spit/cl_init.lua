include("shared.lua")

ENT.GlowColor = Color(130, 190, 40)
ENT.GlowSize = 24
ENT.LightSize = 80
ENT.AttachedTrail = "metro_2033_arahi_projectile_trail"

-- The trail loops, so it is attached once and stops with the projectile.
function ENT:Think()
	if not self.cotzTrailStarted then
		self.cotzTrailStarted = true
		ParticleEffectAttach(self.AttachedTrail, PATTACH_ABSORIGIN_FOLLOW, self, 0)
	end
	baseclass.Get("ent_cotz_orb").Think(self)
end

function ENT:OnRemove()
	self:StopParticles()
end
