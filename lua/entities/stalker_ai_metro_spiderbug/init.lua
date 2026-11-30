AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local LIGHT_CHECK_INTERVAL = 0.25
local LIGHT_RANGE_SQR = 600 ^ 2
-- About 20 degrees either side of where the player aims.
local LIGHT_AIM_DOT = 0.94
local FLIPPED_DAMAGE_SCALE = 2
local FLIP_COOLDOWN = 14
local SPIT_SPEED = 900
local SPIT_OFFSET = Vector(36, 0, 30)
local SPIT_MIN_RANGE, SPIT_MAX_RANGE = 220, 900
local DISCHARGE_RADIUS = 340
local DISCHARGE_DAMAGE = 28
local DISCHARGE_PARTICLE = "metro_2033_zaps_impact_discharge"

ENT.MetroFamily = "spiderbug"
ENT.IdleSequence = "idle_0"
ENT.ClimbMoveSequence = "walk_fast"
ENT.MetroModel = "models/m2033r/npc/arahind.mdl"
ENT.MetroHull = Vector(20, 20, 40)
ENT.MetroReach = 36
ENT.MetroBlood = BLOOD_COLOR_YELLOW
ENT.MetroVoice = {
	pain = "npc_arahind.Pain",
	die = "npc_arahind.Death",
	idle = "npc_arahind.Idle",
	chase = "npc_arahind.Aggressive",
}
ENT.MetroSwings = {
	{sequence = "attack_0", damage = 20, hits = {0.73}},
	{sequence = "attack_n_0", damage = 18, hits = {0.6}},
	{sequence = "attack_fwd_n_1", damage = 18, hits = {0.6}},
}
-- They burn readily, and their shells turn aside blades and clubs.
ENT.MetroResist = {{DMG_BURN, 2}, {DMG_SLASH, 0.7}, {DMG_CLUB, 0.7}}

-- Seconds a flashlight must stay on one before it rolls onto its back.
ENT.SpiderbugLightSeconds = 1.5
-- Optional powers: SpiderbugSpitClass (projectile class) and SpiderbugDischarges.
ENT.SpiderbugSpitClass = false
ENT.SpiderbugDischarges = false

ENT.hp = 230
ENT.hpvar = 20
ENT.FBR = 4
ENT.FBRAP = 6
ENT.BR = 20

ENT.CanClimb = true
ENT.ClimbSpeed = 170
ENT.ClimbBodyHeight = 22
ENT.ClimbDropDamage = 18

function ENT:MetroBuildAbilities()
	local abilities = {
		{
			name = "flip",
			triggerOnly = true,
			interrupts = true,
			uninterruptible = true,
			cancelOnTargetLoss = false,
			cooldown = FLIP_COOLDOWN,
			phases = {
				{duration = 0, method = "SpiderbugTumble"},
				{duration = 0, method = "SpiderbugStranded"},
				{duration = 0, method = "SpiderbugRight"},
			},
		},
	}
	if self.SpiderbugDischarges then
		abilities[#abilities + 1] = {
			name = "discharge",
			maxRange = DISCHARGE_RADIUS - 40,
			chance = 0.4,
			cooldown = 14,
			initialCooldown = 4,
			recovery = 0.5,
			phases = {
				{duration = 2.35, animation = "discharge1", method = "SpiderbugCharge"},
				{duration = 1.65, method = "SpiderbugZap"},
			},
		}
	end
	if self.SpiderbugSpitClass then
		abilities[#abilities + 1] = {
			name = "spit",
			meleeRange = "outside",
			minRange = SPIT_MIN_RANGE,
			maxRange = SPIT_MAX_RANGE,
			chance = 0.35,
			cooldown = 8,
			initialCooldown = 3,
			recovery = 0.5,
			phases = {
				{duration = 1.3, animation = "spit_prepear"},
				{duration = 0.17, animation = "spit_fwd"},
				{duration = 0.63, method = "SpiderbugSpit"},
			},
		}
	end

	return abilities
end

local function playPose(actor, state, sequence)
	actor:STALKERNPCAbilityPlaySequence(state, sequence, actor:MetroSequenceSeconds(sequence))
end

function ENT:SpiderbugTumble(_, state)
	self:EmitSound("npc_arahind.Krit")
	playPose(self, state, "from_blind_to_crit_n_2")
end

function ENT:SpiderbugStranded(_, state)
	playPose(self, state, "idle_crit_0")
end

function ENT:SpiderbugRight(_, state)
	self:EmitSound("npc_arahind.CritOut")
	playPose(self, state, "idle_crit_out")
end

function ENT:SpiderbugIsFlipped()
	local ability = self.cotzAbility

	return ability ~= nil and ability.definition.name == "flip"
end

-- The exposed belly is the weak point.
function ENT:MetroDamaged(_, multiplier)
	if self:SpiderbugIsFlipped() then return multiplier * FLIPPED_DAMAGE_SCALE end
end

function ENT:SpiderbugSpit(enemy)
	if not enemy or not self:Visible(enemy) then return end

	self:EmitSound("npc_arahind.Spit")
	self:STALKERNPCAbilityLaunchProjectile(self.SpiderbugSpitClass, enemy, SPIT_SPEED, SPIT_OFFSET)
end

function ENT:SpiderbugCharge()
	self:EmitSound("npc_arahind.DischargePrepare")
end

function ENT:SpiderbugZap()
	ParticleEffect(DISCHARGE_PARTICLE, self:WorldSpaceCenter(), angle_zero)
	self:EmitSound("npc_arahind.ShockFire")
	self:STALKERNPCAbilityPulse(DISCHARGE_RADIUS, DISCHARGE_DAMAGE, DMG_SHOCK, true)
end

-- Covers the engine flashlight, the COTZ headlamp and the handheld torch.
local function flashlightOn(client)
	if client:FlashlightIsOn() or client:GetNWBool("customFlashlight", false) then return true end
	local weapon = client:GetActiveWeapon()

	return IsValid(weapon) and weapon:GetClass() == "weapon_flashlight"
		and weapon:GetNWBool("cotz/flashlight/active", false)
end

function ENT:SpiderbugIsLit(enemy)
	if not IsValid(enemy) or not enemy:IsPlayer() or not enemy:Alive() or not flashlightOn(enemy) then
		return false
	end
	local offset = self:WorldSpaceCenter() - enemy:GetShootPos()
	if offset:LengthSqr() > LIGHT_RANGE_SQR then return false end

	return enemy:GetAimVector():Dot(offset:GetNormalized()) >= LIGHT_AIM_DOT and self:Visible(enemy)
end

function ENT:MetroThink(now)
	if now < (self.cotzNextLightCheck or 0) then return end
	self.cotzNextLightCheck = now + LIGHT_CHECK_INTERVAL

	local lit = self:SpiderbugIsLit(self:GetEnemy())
	local exposure = (self.cotzLightExposure or 0) + (lit and LIGHT_CHECK_INTERVAL or -LIGHT_CHECK_INTERVAL)
	self.cotzLightExposure = math.max(0, exposure)
	if self.cotzLightExposure < self.SpiderbugLightSeconds then return end

	-- A lit climber lets go first, and rolls over once it has landed.
	if self.cotzClimbing then
		self:STALKERNPCEndClimb("light")
	elseif self:IsOnGround() and self:STALKERNPCTriggerAbility("flip") then
		self.cotzLightExposure = 0
	end
end
