AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
include("STALKERNPCBaseVars.lua")

-- The engine reports these custom model events to the server with a sound script name.
local SOUND_EVENTS = {[100] = true, [125] = true}
-- The base fires a melee hit this long before its listed time.
local MELEE_TIME_LEAD = 0.2
local DEFAULT_REACH = 40
local DEFAULT_ARC = 70
local AURA_INTERVAL = 1
local REGEN_INTERVAL = 2
local REGEN_QUIET = 3
local CALL_RANGE = 2000
local CALL_LIMIT = 4
local RETREAT_RANGE = 600
local CLIMB_ANIMATION_INTERVAL = 0.25
local CLIMB_MOVED_SQR = 4 ^ 2
local PACK_CLOCK = "cotzMetroNextCall"
local LEAP_WINDUP = 0.2
local LEAP_LIFT = 0.1

ENT.SNPCClass = "C_MONSTER_PLAYERFOCUS"
ENT.IdleSequence = "idle"

ENT.NextAbilityTime = 0
ENT.MinRangeDist = 0
ENT.MaxRangeDist = 1200
ENT.VisibleSchedule = SCHED_RUN_RANDOM
ENT.RangeSchedule = SCHED_CHASE_ENEMY
ENT.MeleeAttackDistance = 24

ENT.MetroDamage = 1
ENT.MetroBlood = BLOOD_COLOR_RED
ENT.MetroHitSounds = {"Stalker.Claw.Hit"}
ENT.MetroMissSounds = {"Stalker.Dog.Miss1"}

function ENT:Initialize()
	self.Model = self.MetroModel
	-- Abilities must exist before the base initialises them. Families assemble them per variant here.
	local abilities = self:MetroBuildAbilities()
	if abilities and #abilities > 0 then self.Abilities = abilities end
	self:MetroSetVoice()

	self:STALKERNPCInit(self.MetroHull, MOVETYPE_STEP)
	self:SetBloodColor(self.MetroBlood)
	self:SetSkin(self.MetroSkins and self.MetroSkins[math.random(#self.MetroSkins)] or 0)
	for group, value in pairs(self.MetroBodygroups or {}) do self:SetBodygroup(group, value) end
	self:MetroSetMelee()

	self:SetHealth(self.hp + math.random(-self.hpvar, self.hpvar))
	self:SetMaxHealth(self:Health())
	if self.MetroAura and self.MetroAura.particle then
		ParticleEffectAttach(self.MetroAura.particle, PATTACH_ABSORIGIN_FOLLOW, self, 0)
	end
	self:MetroInit()
end

-- Hooks for families and concrete classes.
function ENT:MetroBuildAbilities() end
function ENT:MetroInit() end
function ENT:MetroThink() end
function ENT:MetroDamaged() end

function ENT:MetroSetVoice()
	local voice = self.MetroVoice or {}
	-- Voice sound scripts also have a copy ending in "1", because the base appends a number.
	for kind, field in pairs({pain = "Pain", die = "Die", melee = "Melee", idle = "Idling", chase = "Chasing"}) do
		if voice[kind] then
			self[field .. "SoundEnabled"] = true
			self[field .. "Sound"] = {name = voice[kind], min = 1, max = 1, chance = 30}
		end
	end
end

-- ENT.MetroSwings lists {sequence, damage, hits = {seconds into the sequence}, reach, arc, type, leapOnly}.
function ENT:MetroSetMelee()
	self.cotzMetroSwings = {}
	for index, swing in ipairs(self.MetroSwings or {}) do
		local melee = self:STALKERNPCCreateMeleeTable()
		for hit, seconds in ipairs(swing.hits) do
			melee.damage[hit] = swing.damage * self.MetroDamage
			melee.damagetype[hit] = swing.type or DMG_SLASH
			melee.distance[hit] = swing.reach or self.MetroReach or DEFAULT_REACH
			melee.radius[hit] = math.rad(swing.arc or DEFAULT_ARC)
			melee.time[hit] = seconds + MELEE_TIME_LEAD
			melee.bone[hit] = ""
		end
		self:STALKERNPCSetMeleeParams(index, swing.sequence, #swing.hits, melee,
			self.MetroHitSounds, self.MetroMissSounds)
		if not swing.leapOnly then
			self.cotzMetroSwings[#self.cotzMetroSwings + 1] = index
		end
	end
end

function ENT:STALKERNPCSelectMeleeAttack()
	return self.cotzMetroSwings[math.random(#self.cotzMetroSwings)]
end

-- A leap that lands the family's leapOnly swing. The class sets the navigationLeap fields.
function ENT:MetroLeapAbility(chance, cooldown)
	local melee
	for index, swing in ipairs(self.MetroSwings) do
		if swing.leapOnly then melee = index end
	end

	return {
		name = "leap",
		navigationLeap = "long",
		meleeRange = "outside",
		minRange = self.navigationLeapMinRange,
		maxRange = self.navigationLeapRange,
		chance = chance,
		cooldown = cooldown,
		recovery = 0.5,
		phases = {
			{duration = LEAP_WINDUP},
			{
				duration = LEAP_LIFT, leap = "long", melee = melee,
				untilGrounded = true, untilAnimationDone = true, maxDuration = 3,
			},
		},
	}
end

-- Pack call: ENT.MetroCall = {sequence, sound}. Allies of the same family join the fight.
function ENT:MetroCallAbility()
	return {
		name = "call",
		triggerOnly = true,
		cancelOnTargetLoss = false,
		cooldown = 45,
		phases = {
			{duration = 0, method = "MetroCallStart"},
			{duration = 0, method = "MetroCallAllies"},
		},
	}
end

function ENT:MetroSequenceSeconds(name)
	local sequence, seconds = self:LookupSequence(name)

	return sequence >= 0 and seconds or 0
end

function ENT:MetroCallStart(_, state)
	local call = self.MetroCall
	self:STALKERNPCAbilityPlaySequence(state, call.sequence, self:MetroSequenceSeconds(call.sequence))
	if call.sound then self:EmitSound(call.sound) end
end

function ENT:MetroCallAllies(enemy)
	if not enemy or not ix or not ix.eventController then return end

	local called = 0
	for _, actor in ipairs(ix.eventController:NearbyCombatActors(self:GetPos(), CALL_RANGE)) do
		if actor ~= self and actor.MetroFamily == self.MetroFamily and not IsValid(actor:GetEnemy()) then
			-- One howl is enough; allies do not answer with their own.
			actor[PACK_CLOCK] = CurTime() + 30
			actor:STALKERNPCWake()
			ix.eventController:RetaliateCombatActor(actor, enemy)
			called = called + 1
			if called >= CALL_LIMIT then break end
		end
	end
end

local function updatePackCall(actor, now)
	if not actor.MetroCall or now < (actor[PACK_CLOCK] or 0) or actor.cotzClimbing then return end
	local enemy = actor:GetEnemy()
	if not IsValid(enemy) or actor.PlayingAnimation or actor.cotzAbility or actor.cotzPlayerVisible == false then
		return
	end
	if actor:STALKERNPCTriggerAbility("call") then actor[PACK_CLOCK] = now + 45 end
end

local function updateAura(actor, now)
	local aura = actor.MetroAura
	if not aura or now < (actor.cotzMetroNextAura or 0) then return end
	actor.cotzMetroNextAura = now + AURA_INTERVAL
	actor:STALKERNPCAbilityPulse(aura.radius, aura.damage, DMG_RADIATION, false)
end

local function updateRegen(actor, now)
	if not actor.MetroRegen or now < (actor.cotzMetroNextRegen or 0) then return end
	actor.cotzMetroNextRegen = now + REGEN_INTERVAL
	if now - (actor.cotzMetroLastHurt or 0) < REGEN_QUIET or actor:Health() >= actor:GetMaxHealth() then return end
	actor:SetHealth(math.min(actor:GetMaxHealth(), actor:Health() + actor.MetroRegen))
end

-- ENT.MetroRetreatSeconds: after a swing, run off before coming back.
local function updateRetreat(actor, now)
	if not actor.MetroRetreatSeconds then return end
	actor.MinRangeDist = now < (actor.cotzMetroRetreatUntil or 0) and RETREAT_RANGE or 0
end

function ENT:STALKERNPCMeleeSequenceEnd()
	if self.MetroRetreatSeconds then self.cotzMetroRetreatUntil = CurTime() + self.MetroRetreatSeconds end
end

-- Climbers play no engine schedules, so the walk and idle sequences are chosen here.
local function updateClimbAnimation(actor, now)
	if not actor.cotzClimbing or actor.PlayingAnimation or now < (actor.cotzMetroNextClimbAnimation or 0) then
		return
	end
	actor.cotzMetroNextClimbAnimation = now + CLIMB_ANIMATION_INTERVAL
	local position = actor:GetPos()
	local moved = actor.cotzMetroClimbPosition and position:DistToSqr(actor.cotzMetroClimbPosition) > CLIMB_MOVED_SQR
	actor.cotzMetroClimbPosition = position
	local sequence = actor:LookupSequence(moved and actor.ClimbMoveSequence or actor.IdleSequence)
	if sequence >= 0 and actor:GetSequence() ~= sequence then
		actor:SetAutomaticFrameAdvance(true)
		actor:ResetSequence(sequence)
	end
end

function ENT:STALKERNPCThink()
	local now = CurTime()
	-- Some models have no run cycle for the engine's chase schedules.
	if self.MetroMoveActivity then self:SetMovementActivity(self.MetroMoveActivity) end
	updateAura(self, now)
	updateRegen(self, now)
	updateRetreat(self, now)
	updatePackCall(self, now)
	if self.CanClimb then updateClimbAnimation(self, now) end
	self:MetroThink(now)
end

-- ENT.MetroResist = {{damage type, multiplier}, ...}
function ENT:STALKERNPCDamageTake(dmginfo, multiplier)
	self.cotzMetroLastHurt = CurTime()
	for _, resist in ipairs(self.MetroResist or {}) do
		if dmginfo:IsDamageType(resist[1]) then multiplier = multiplier * resist[2] end
	end

	return self:MetroDamaged(dmginfo, multiplier) or multiplier
end

function ENT:HandleAnimEvent(event, _, _, _, options)
	if SOUND_EVENTS[event] and options and options ~= "" then self:EmitSound(options) end
end

-- The base copies the skin to the corpse but not bodygroups, which tell several variants apart.
function ENT:STALKERNPCKill(dmginfo)
	-- Auras loop until stopped, and the hidden body lingers for a moment after death.
	if self.MetroAura then self:StopParticles() end
	baseclass.Get("stalker_ai").STALKERNPCKill(self, dmginfo)
	local corpse = self.cotzRagdoll
	if not IsValid(corpse) then return end

	for group = 0, self:GetNumBodyGroups() - 1 do
		corpse:SetBodygroup(group, self:GetBodygroup(group))
	end
end
