AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Speed = 900
ENT.LifeTime = 2
ENT.HullRadius = 10
ENT.ImpactDamage = 5
ENT.SnareSeconds = 4

function ENT:Impact(trace)
	local victim = trace.Entity
	sound.Play("npc/antlion_grub/agrub_squish3.wav", trace.HitPos, 75)
	if self:DamageVictim(victim, self.ImpactDamage, DMG_CLUB) and victim:IsPlayer() and victim:Alive() then
		-- Read by cotz_websnare.lua, which holds the player on both realms.
		victim:SetNW2Float("cotzWebbedUntil", CurTime() + self.SnareSeconds)
		victim:Notify("You are caught in a web! Press jump repeatedly to tear free.")
	end
end
