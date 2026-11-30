AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local SCREECH_RANGE = 600
local SCREECH_DAMAGE = 22
local SCREECH_CONE_DOT = 0.5
local SCREECH_MIN_FRACTION = 0.35
local SCREECH_PUSH = 220
local SCREECH_PUNCH = 25
local SCREECH_PARTICLE = "metro_nosach_female_sonic_attack"
local MOUTH_HEIGHT = Vector(0, 0, 40)

ENT.PoachingType = "nosalis"

ENT.MetroFamily = "nosalis"
ENT.IdleSequence = "nos_idle_0"
ENT.ClimbMoveSequence = "nos_run_fast_fwd_0"
ENT.MetroModel = "models/m2033r/npc/nosach.mdl"
ENT.MetroHull = Vector(18, 18, 62)
ENT.MetroReach = 40
ENT.MetroVoice = {
	pain = "npc_nosach.Pain",
	die = "npc_nosach.Die",
	idle = "npc_nosach.Idle",
	chase = "npc_nosach.IdleAngry",
}
ENT.MetroSwings = {
	{sequence = "nosalis_attack_paw_fwd", damage = 12, hits = {0.68, 0.71}},
	{sequence = "nosalis_attack_bite_fwd", damage = 20, hits = {0.25}},
}

ENT.hp = 230
ENT.hpvar = 20
ENT.FBR = 2
ENT.FBRAP = 4
ENT.BR = 10

ENT.CanClimb = true
ENT.ClimbSpeed = 180
ENT.ClimbBodyHeight = 32
ENT.ClimbDropDamage = 20

function ENT:MetroBuildAbilities()
	return {
		{
			name = "screech",
			meleeRange = "outside",
			minRange = 90,
			maxRange = SCREECH_RANGE,
			chance = 0.3,
			cooldown = 9,
			initialCooldown = 2,
			recovery = 0.5,
			phases = {
				{duration = 1.2, animation = "nosalis_attack_slit_start"},
				{duration = 0.3, animation = "nosalis_attack_slit_fwd"},
				{duration = 0.5, method = "NosalisScreech"},
			},
		},
	}
end

-- A cone of sound that weakens with distance and reaches what the nosalis is facing and can see.
function ENT:NosalisScreech()
	local origin = self:GetPos() + MOUTH_HEIGHT
	local forward = self:GetForward()
	ParticleEffect(SCREECH_PARTICLE, origin, self:GetAngles())
	self:EmitSound("npc_nosach.SonicAttack")

	for _, target in ipairs(ents.FindInSphere(origin, SCREECH_RANGE)) do
		local offset = target:WorldSpaceCenter() - origin
		if target ~= self and (target:IsPlayer() or target:IsNPC()) and target:Health() > 0
			and offset:GetNormalized():Dot(forward) >= SCREECH_CONE_DOT
			and self:STALKERNPCCanAttackThis(target) and self:Visible(target) then
			local strength = math.max(SCREECH_MIN_FRACTION, 1 - offset:Length() / SCREECH_RANGE)
			local info = DamageInfo()
			info:SetDamage(SCREECH_DAMAGE * strength)
			info:SetDamageType(DMG_SONIC)
			info:SetAttacker(self)
			info:SetInflictor(self)
			info:SetDamagePosition(target:WorldSpaceCenter())
			target:TakeDamageInfo(info)
			if target:IsPlayer() then
				target:ViewPunch(Angle(math.random(-SCREECH_PUNCH, SCREECH_PUNCH),
					math.random(-SCREECH_PUNCH, SCREECH_PUNCH), 0))
				target:SetVelocity(forward * SCREECH_PUSH * strength)
			end
		end
	end
end
