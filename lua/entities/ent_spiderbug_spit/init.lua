AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Speed = 900
ENT.LifeTime = 2.5
ENT.HullRadius = 8
ENT.ImpactDamage = 18
ENT.DamageType = DMG_ACID
ENT.ImpactParticle = "metro_2033_arahi_projectile_impact"
ENT.ImpactSound = "npc_arahind.SpitHit"
ENT.ScreenColor = Color(90, 140, 20, 110)

function ENT:Impact(trace)
	ParticleEffect(self.ImpactParticle, trace.HitPos, angle_zero)
	sound.Play(self.ImpactSound, trace.HitPos)
	local victim = trace.Entity
	if self:DamageVictim(victim, self.ImpactDamage, self.DamageType) and victim:IsPlayer() then
		victim:ScreenFade(SCREENFADE.IN, self.ScreenColor, 1.2, 0.2)
	end
end
