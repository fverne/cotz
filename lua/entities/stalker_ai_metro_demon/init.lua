AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local DIVE_SPEED = 950
local DIVE_SECONDS = 1.1
local SWOOP_REACH = 90
local SLAM_TRIGGER_DEPTH = 56
local SLAM_RADIUS = 260
local SLAM_DAMAGE = 55
local CRY_INTERVAL_MIN, CRY_INTERVAL_MAX = 6, 12

ENT.MetroFamily = "demon"
ENT.IdleSequence = "demon_idle_in_air"
ENT.MetroModel = "models/m2033r/npc/demon.mdl"
ENT.MetroHull = Vector(30, 30, 72)
ENT.MetroReach = 52
ENT.MetroVoice = {
	pain = "npc_krisomutant.Pain",
	die = "npc_krisomutant.Death",
	idle = "npc_krisomutant.RoarSmall",
	melee = "npc_krisomutant.Attack",
}
ENT.MetroSwings = {{sequence = "demon_attack_in_air", damage = 35, hits = {0.7}, arc = 90}}
ENT.MetroCry = "npc_krisomutant.RoarSmall"
-- "swoop" rakes the target in passing, "slam" crashes down on it, false only bites.
ENT.DemonAttack = "swoop"
ENT.DemonSwoopDamage = 35

ENT.MovementMode = "fly"
ENT.FlightSpeed = 330
ENT.FlightMoveSequence = "demon_fly_fwd_0"
ENT.FlightCruiseHeight = 150
ENT.FlightCruiseRange = 500
ENT.FlightWanderRadius = 640
ENT.FlightWanderHeight = {64, 220}

ENT.MeleeAttackDistance = 40
ENT.hp = 750
ENT.hpvar = 50
ENT.FBR = 5
ENT.FBRAP = 8
ENT.BR = 20

function ENT:MetroBuildAbilities()
	if not self.DemonAttack then return end
	local slam = self.DemonAttack == "slam"

	return {
		{
			name = self.DemonAttack,
			meleeRange = "outside",
			minRange = 300,
			maxRange = 1300,
			chance = 0.4,
			cooldown = slam and 11 or 8,
			initialCooldown = 3,
			recovery = 0.8,
			ownsMovement = true,
			onFinish = "DemonPullUp",
			phases = {
				{duration = 0.65, animation = "demon_attack_in_air_start", method = "DemonGather"},
				{duration = DIVE_SECONDS, animation = "demon_fly_fwd_dive_0", method = "DemonDive"},
				{duration = 0.5, method = "DemonPullUp"},
			},
		},
	}
end

function ENT:DemonGather()
	self:STALKERNPCStopFlight()
	self:EmitSound("npc_krisomutant.AttackStart")
end

function ENT:DemonDive(enemy, state)
	if not enemy then return end

	local slam = state.definition.name == "slam"
	local origin = self:GetPos()
	-- A slam aims for the ground under the target; a swoop passes through its body.
	local target = self:STALKERNPCPredictAim(enemy, origin, DIVE_SPEED)
	if slam then target = target - Vector(0, 0, enemy:OBBCenter().z) end
	local direction = (target - origin):GetNormalized()
	self:SetAngles(Angle(0, direction:Angle().y, 0))
	self:SetLocalVelocity(direction * DIVE_SPEED)
	self.cotzFlightStopped = nil
	if slam then
		state.diving = true
	else
		self:STALKERNPCStartPounce(enemy, self.DemonSwoopDamage, SWOOP_REACH)
	end
end

-- Also the ability's onFinish, so an interrupted dive never leaves the demon coasting into a wall.
function ENT:DemonPullUp()
	self.cotzFlightStopped = nil
	self:STALKERNPCStopFlight()
end

function ENT:DemonCheckSlam(state)
	local origin = self:GetPos()
	local trace = util.TraceLine({
		start = origin + self:OBBCenter(), endpos = origin - Vector(0, 0, SLAM_TRIGGER_DEPTH),
		mask = MASK_SOLID_BRUSHONLY,
	})
	if not trace.Hit then return end

	state.diving = nil
	self:DemonPullUp()
	self:EmitSound("npc_krisomutant.BodyFall")
	util.ScreenShake(origin, 25, 70, 0.8, 800)
	self:STALKERNPCAbilityGroundSlam(SLAM_RADIUS, SLAM_DAMAGE, DMG_CLUB)
end

function ENT:MetroThink(now)
	local state = self.cotzAbility
	if state and state.diving then self:DemonCheckSlam(state) end
	if now < (self.cotzNextCry or 0) then return end

	self.cotzNextCry = now + math.Rand(CRY_INTERVAL_MIN, CRY_INTERVAL_MAX)
	if IsValid(self:GetEnemy()) then self:EmitSound(self.MetroCry) end
end
