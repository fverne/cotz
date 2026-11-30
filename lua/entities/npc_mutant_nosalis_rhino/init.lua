AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local MELEE_PUSH, MELEE_LIFT = 340, 230
local CHARGE_SPEED = 520
local CHARGE_SECONDS = 3
local CHARGE_TURN_RATE = 70
local CHARGE_MIN_RANGE, CHARGE_MAX_RANGE = 350, 1400
local CHARGE_DAMAGE = 55
local CHARGE_THROW, CHARGE_THROW_LIFT = 600, 300
local CHARGE_REACH = 72
local CHARGE_STEP = Vector(0, 0, 24)
local CHARGE_DROP = Vector(0, 0, 72)
local CHARGE_MAX_STEP_SECONDS = 0.1
local CHARGE_LOOP_CYCLE = 0.97
local CRASH_NORMAL_Z = 0.5
local CRASH_SELF_FRACTION = 0.05
local MAX_ESCORTS = 3
local ESCORT_CLASS = "npc_mutant_nosalis"
local ESCORTS_PER_ROAR = 2
local ESCORT_OFFSETS = {Vector(0, 120, 0), Vector(0, -120, 0)}
-- Model events for each foot and hand striking the ground, naming the attachment that landed.
local STEP_EVENTS = {[110] = true, [111] = true}

ENT.PoachingType = "nosalisrhino"

ENT.MetroFamily = "nosalis"
ENT.IdleSequence = "idle_0"
ENT.MetroModel = "models/m2033r/npc/big_mother.mdl"
ENT.MetroHull = Vector(44, 44, 100)
ENT.MetroReach = 70
ENT.MetroVoice = {
	pain = "npc_nosach_rhino.Snort",
	die = "npc_nosach_rhino.LongRoarStop",
	idle = "npc_nosach_rhino.Snort",
	chase = "npc_nosach_rhino.Attack",
}
ENT.MetroSwings = {
	{sequence = "attack_right", damage = 45, hits = {0.73}, type = DMG_CLUB, arc = 90},
	{sequence = "attack_left", damage = 45, hits = {0.73}, type = DMG_CLUB, arc = 90},
	{sequence = "attack_360", damage = 22, hits = {0.93, 1.9, 2.53, 3.17}, type = DMG_CLUB, arc = 180},
}
ENT.MetroResist = {{DMG_RADIATION, 0.1}, {DMG_POISON, 0.1}, {DMG_SLASH, 0.6}}

ENT.MeleeAttackDistance = 40
ENT.hp = 2500
ENT.hpvar = 150
ENT.FBR = 12
ENT.FBRAP = 16
ENT.BR = 30

function ENT:MetroBuildAbilities()
	return {
		{
			name = "roar",
			canUse = "RhinoCanRoar",
			chance = 0.5,
			cooldown = 45,
			initialCooldown = 3,
			recovery = 0.5,
			cancelOnTargetLoss = false,
			phases = {
				{duration = 2, animation = "roar", method = "RhinoBellow"},
				{duration = 1, method = "RhinoCallEscorts"},
			},
		},
		{
			name = "charge",
			canUse = "RhinoCanCharge",
			meleeRange = "outside",
			minRange = CHARGE_MIN_RANGE,
			maxRange = CHARGE_MAX_RANGE,
			chance = 0.4,
			cooldown = 12,
			initialCooldown = 5,
			recovery = 0.5,
			cancelOnTargetLoss = false,
			onFinish = "RhinoEndCharge",
			phases = {
				{duration = 0.9, animation = "pre_charge", method = "RhinoBellow"},
				{duration = CHARGE_SECONDS, animation = "charge", method = "RhinoStartCharge"},
			},
		},
		{
			name = "crash",
			triggerOnly = true,
			interrupts = true,
			uninterruptible = true,
			cancelOnTargetLoss = false,
			phases = {{duration = 1.4, animation = "run_crit", attackIndex = 0}},
		},
	}
end

function ENT:RhinoBellow()
	self:EmitSound("npc_nosach_rhino.Attack")
end

local function liveEscorts(actor)
	local alive = {}
	for _, escort in ipairs(actor.cotzEscorts or {}) do
		if IsValid(escort) and escort:Health() > 0 then alive[#alive + 1] = escort end
	end
	actor.cotzEscorts = alive

	return alive
end

function ENT:RhinoCanRoar()
	return #liveEscorts(self) < MAX_ESCORTS
end

function ENT:RhinoCallEscorts()
	local escorts = liveEscorts(self)
	for index = 1, math.min(ESCORTS_PER_ROAR, MAX_ESCORTS - #escorts) do
		local escort = self:STALKERNPCSpawnSummon(ESCORT_CLASS, ESCORT_OFFSETS[index])
		if IsValid(escort) then escorts[#escorts + 1] = escort end
	end
end

local function chargeTrace(actor, start, finish)
	return util.TraceHull({
		start = start, endpos = finish, mins = actor:OBBMins(), maxs = actor:OBBMaxs(),
		mask = MASK_NPCSOLID,
		-- Walls and props stop a charge. Creatures are struck instead, and corpses are run over.
		filter = function(entity)
			return entity ~= actor and not (entity:IsPlayer() or entity:IsNPC() or entity:IsRagdoll())
		end,
	})
end

-- A straight, clear run is needed; the charge cannot route around anything.
function ENT:RhinoCanCharge(enemy)
	local start = self:GetPos() + CHARGE_STEP
	local finish = enemy:GetPos() + CHARGE_STEP

	return math.abs(finish.z - start.z) < CHARGE_DROP.z and not chargeTrace(self, start, finish).Hit
end

function ENT:RhinoStartCharge(enemy, state)
	if enemy then self:SetAngles(Angle(0, (enemy:GetPos() - self:GetPos()):Angle().y, 0)) end
	state.charging = true
	state.lastMove = CurTime()
	state.struck = {}
end

function ENT:RhinoEndCharge(state)
	state.charging = nil
end

function ENT:RhinoStrike(state)
	local front = self:WorldSpaceCenter() + self:GetForward() * CHARGE_REACH
	for _, target in ipairs(ents.FindInSphere(front, CHARGE_REACH)) do
		if target ~= self and not state.struck[target] and (target:IsPlayer() or target:IsNPC())
			and target:Health() > 0 and self:STALKERNPCCanAttackThis(target) then
			state.struck[target] = true
			local push = self:GetForward() * CHARGE_THROW + Vector(0, 0, CHARGE_THROW_LIFT)
			local info = DamageInfo()
			info:SetDamage(CHARGE_DAMAGE)
			info:SetDamageType(DMG_CLUB)
			info:SetAttacker(self)
			info:SetInflictor(self)
			info:SetDamagePosition(target:WorldSpaceCenter())
			info:SetDamageForce(push)
			target:TakeDamageInfo(info)
			target:SetVelocity(push)
			self:EmitSound("npc_nosach_rhino.Fall")
		end
	end
end

-- Running into a wall stuns it and hurts, but a crash never kills it.
function ENT:RhinoCrash()
	self:EmitSound("npc_nosach_rhino.Fall")
	util.ScreenShake(self:GetPos(), 20, 80, 1, 900)
	local injury = math.min(self:GetMaxHealth() * CRASH_SELF_FRACTION, self:Health() - 1)
	if injury > 0 then self:SetHealth(self:Health() - injury) end
	self:STALKERNPCTriggerAbility("crash")
end

-- Each step is traced forward and then dropped to the floor, so it follows slopes and stops at ledges.
function ENT:RhinoUpdateCharge(state, now)
	local elapsed = math.min(now - state.lastMove, CHARGE_MAX_STEP_SECONDS)
	if elapsed <= 0 then return end
	state.lastMove = now

	local angles = self:GetAngles()
	local enemy = self:GetEnemy()
	if IsValid(enemy) then
		local wanted = (enemy:GetPos() - self:GetPos()):Angle().y
		angles = Angle(0, math.ApproachAngle(angles.y, wanted, CHARGE_TURN_RATE * elapsed), 0)
		self:SetAngles(angles)
	end

	local raised = self:GetPos() + CHARGE_STEP
	local ahead = raised + angles:Forward() * CHARGE_SPEED * elapsed
	local forward = chargeTrace(self, raised, ahead)
	if forward.Hit and forward.HitNormal.z < CRASH_NORMAL_Z then
		self:RhinoCrash()
		return
	end
	local floor = chargeTrace(self, forward.HitPos, forward.HitPos - CHARGE_DROP)
	-- The charge animation does not loop by itself.
	if self:GetCycle() >= CHARGE_LOOP_CYCLE then self:SetCycle(0) end
	if not floor.Hit or floor.StartSolid then
		self:STALKERNPCFinishAbility(false)
		return
	end
	self:SetPos(floor.HitPos)
	self:RhinoStrike(state)
end

function ENT:MetroThink(now)
	local state = self.cotzAbility
	if state and state.charging then self:RhinoUpdateCharge(state, now) end
end

function ENT:STALKERNPCMakeDamageToCreature(victim)
	if victim:IsPlayer() then victim:SetVelocity(self:GetForward() * MELEE_PUSH + Vector(0, 0, MELEE_LIFT)) end
end

function ENT:HandleAnimEvent(event, _, _, _, options)
	if not STEP_EVENTS[event] or not options then return end

	local isHand = options:find("hand", 1, true)
	self:EmitSound(isHand and "npc_nosach_rhino.HandStep" or "npc_nosach_rhino.FootStep")
	local attachment = self:LookupAttachment(options)
	if attachment > 0 then
		ParticleEffectAttach("metro_rhino_footstep_small", PATTACH_POINT_FOLLOW, self, attachment)
	end
	util.ScreenShake(self:GetPos(), 3, 7, 0.3, 500)
end
