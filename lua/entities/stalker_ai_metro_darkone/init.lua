AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local CLOAK_RANGE_SQR = 550 ^ 2
local CLOAK_MATERIAL = "models/shadertest/predator"
local CLOAK_CHECK_INTERVAL = 0.35
local DODGE_DISTANCE = 200
local DODGE_FORWARD = 50
local DODGE_SOUND = "npc/dark_one/wzz_2.wav"
local DODGE_PARTICLE = "dark_one_smoke_dash"
local BLAST_RANGE = 1800
local BLAST_PUNCH = 30
local SURGE_MIN_RANGE = 350
local SURGE_FADE_SECONDS = 1.6
local GRAB_RANGE = 170
local GRAB_HOLD_RANGE_SQR = 300 ^ 2
local NOVA_RANGE = 500
local NOVA_PARTICLE = "dark_one_smoke_reveal"

ENT.MetroFamily = "darkone"
ENT.IdleSequence = "dark_idle_0"
ENT.MetroModel = "models/m2033r/npc/dark.mdl"
ENT.MetroHull = Vector(15, 15, 82)
ENT.MetroReach = 40
ENT.MetroVoice = {idle = "npc_dark_one.Breath"}
ENT.MetroSwings = {{sequence = "dark_melee_0", damage = 40, hits = {0.57}, type = DMG_CLUB}}
ENT.MetroRegen = 6
ENT.MetroResist = {{DMG_RADIATION, 0.2}, {DMG_SONIC, 0}}

ENT.DarkPowers = {blast = true, surge = true, grab = true}
ENT.DarkPsyScale = 1
ENT.DarkBlastDamage = 16
ENT.DarkSurgeDamage = 12
ENT.DarkGrabDamage = 28
ENT.DarkNovaDamage = 18
ENT.DarkDodgeCooldown = 5

ENT.hp = 600
ENT.hpvar = 40
ENT.FBR = 4
ENT.FBRAP = 6
ENT.BR = 20

local function powerAbilities()
	return {
		nova = {
			name = "nova",
			maxRange = NOVA_RANGE,
			chance = 0.4,
			cooldown = 16,
			initialCooldown = 6,
			recovery = 1,
			phases = {
				{duration = 1.1, animation = "dark_attack_3"},
				{duration = 0.9, method = "DarkNova"},
			},
		},
		grab = {
			name = "grab",
			maxRange = GRAB_RANGE,
			chance = 0.4,
			cooldown = 22,
			initialCooldown = 4,
			recovery = 1,
			validate = "DarkGrabValid",
			onFinish = "DarkRelease",
			phases = {
				{duration = 0.75, animation = "dark_attack_full"},
				{duration = 1.1, method = "DarkSeize"},
				{duration = 1.2, method = "DarkSqueeze"},
				{duration = 1.1, method = "DarkLetGo"},
			},
		},
		surge = {
			name = "surge",
			meleeRange = "outside",
			minRange = SURGE_MIN_RANGE,
			maxRange = BLAST_RANGE,
			chance = 0.3,
			cooldown = 18,
			initialCooldown = 8,
			recovery = 1,
			phases = {
				{duration = 1.8, animation = "dark_attack_2_short"},
				{duration = 0.5, method = "DarkSurge"},
			},
		},
		blast = {
			name = "blast",
			meleeRange = "outside",
			maxRange = BLAST_RANGE,
			chance = 0.5,
			cooldown = 7,
			initialCooldown = 2,
			recovery = 1,
			phases = {
				{duration = 2.4, animation = "dark_attack_0", method = "DarkBlastWindup"},
				{duration = 0.55, method = "DarkBlast"},
			},
		},
	}
end

-- Listed in priority order: the first ready power wins.
local POWER_ORDER = {"nova", "grab", "surge", "blast"}

function ENT:MetroBuildAbilities()
	local available, abilities = powerAbilities(), {}
	for _, name in ipairs(POWER_ORDER) do
		if self.DarkPowers[name] then abilities[#abilities + 1] = available[name] end
	end

	return abilities
end

-- COTZ turns sonic damage to players into PsyHealth loss.
function ENT:DarkPsyHit(target, amount)
	local info = DamageInfo()
	info:SetDamage(amount * self.DarkPsyScale)
	info:SetDamageType(DMG_SONIC)
	info:SetAttacker(self)
	info:SetInflictor(self)
	info:SetDamagePosition(target:WorldSpaceCenter())
	target:TakeDamageInfo(info)
end

local function canReach(actor, enemy)
	return enemy and actor:STALKERNPCCanAttackThis(enemy) and actor:Visible(enemy)
end

function ENT:DarkBlastWindup()
	self:EmitSound("npc/dark_one/atack_1.wav", 80)
end

function ENT:DarkBlast(enemy)
	if not canReach(self, enemy) then return end

	if enemy:IsPlayer() then
		enemy:ViewPunch(Angle(-BLAST_PUNCH, math.random(-BLAST_PUNCH, BLAST_PUNCH), 0))
		enemy:ScreenFade(SCREENFADE.IN, Color(0, 0, 0, 180), 0.6, 0)
	end
	self:DarkPsyHit(enemy, self.DarkBlastDamage)
end

-- Blinds the target for a moment while the pressure builds.
function ENT:DarkSurge(enemy)
	if not canReach(self, enemy) then return end

	if enemy:IsPlayer() then
		enemy:ScreenFade(SCREENFADE.IN, Color(0, 0, 0, 255), SURGE_FADE_SECONDS, 0.4)
	end
	self:EmitSound("npc/dark_one/air_wave_1.wav", 85)
	self:DarkPsyHit(enemy, self.DarkSurgeDamage)
end

function ENT:DarkGrabValid(state)
	local victim = state.victim
	if not victim then return true end

	return IsValid(victim) and victim:Alive() and self:GetPos():DistToSqr(victim:GetPos()) <= GRAB_HOLD_RANGE_SQR
end

function ENT:DarkSeize(enemy, state)
	if not canReach(self, enemy) or not enemy:IsPlayer() or not enemy:Alive() then return end
	if self:GetPos():DistToSqr(enemy:GetPos()) > GRAB_RANGE ^ 2 then return end

	state.victim = enemy
	enemy:Freeze(true)
	enemy:ScreenFade(SCREENFADE.OUT, Color(0, 0, 0, 220), 1, 1.2)
	self:EmitSound("npc/dark_one/psy_start_2.wav", 85)
end

function ENT:DarkSqueeze(_, state)
	if IsValid(state.victim) and state.victim:Alive() then self:DarkPsyHit(state.victim, self.DarkGrabDamage) end
end

local function release(state)
	local victim = state.victim
	if not IsValid(victim) then return end

	state.victim = nil
	victim:Freeze(false)
	victim:ScreenFade(SCREENFADE.PURGE, color_black, 0, 0)
end

function ENT:DarkLetGo(_, state)
	release(state)
end

-- Also runs when death, sleep or removal abandons the grab, so the victim never stays frozen.
function ENT:DarkRelease(state)
	release(state)
end

function ENT:DarkNova()
	ParticleEffect(NOVA_PARTICLE, self:WorldSpaceCenter(), angle_zero)
	self:EmitSound("npc/dark_one/air_wave.wav", 85)
	self:STALKERNPCAbilityPulse(NOVA_RANGE, self.DarkNovaDamage * self.DarkPsyScale, DMG_SONIC, true)
end

-- Cloaked only while hunting from a distance; any attack animation reveals it.
function ENT:DarkUpdateCloak(now)
	if now < (self.cotzNextCloakCheck or 0) then return end
	self.cotzNextCloakCheck = now + CLOAK_CHECK_INTERVAL

	local enemy = self:GetEnemy()
	local hidden = IsValid(enemy) and not self.PlayingAnimation and not self.cotzAbility
		and self:GetPos():DistToSqr(enemy:GetPos()) > CLOAK_RANGE_SQR or false
	if hidden == self.cotzCloaked then return end

	self.cotzCloaked = hidden
	-- Set on the server so every client sees the same cloak.
	self:SetMaterial(hidden and CLOAK_MATERIAL or "")
	self:DrawShadow(not hidden)
end

function ENT:DarkDodge()
	local side = self:GetRight() * (math.random(2) == 1 and DODGE_DISTANCE or -DODGE_DISTANCE)
	local origin = self:GetPos()
	local ground = self:STALKERNPCNavigationGround(origin + side + self:GetForward() * DODGE_FORWARD)
	if not ground then return false end
	local trace = util.TraceLine({
		start = self:WorldSpaceCenter(), endpos = ground + self:OBBCenter(), mask = MASK_SOLID_BRUSHONLY,
	})
	if trace.Hit then return false end

	util.ParticleTracerEx(DODGE_PARTICLE, origin, ground, true, self:EntIndex(), 0)
	self:EmitSound(DODGE_SOUND, 75)
	self:SetPos(ground)

	return true
end

function ENT:MetroDamaged()
	self.cotzDodgePending = true
end

function ENT:MetroThink(now)
	self:DarkUpdateCloak(now)

	if not self.cotzDodgePending then return end
	self.cotzDodgePending = nil
	if now < (self.cotzNextDodge or 0) or self.PlayingAnimation or self.cotzAbility
		or not IsValid(self:GetEnemy()) or not self:IsOnGround() then return end
	if self:DarkDodge() then self.cotzNextDodge = now + self.DarkDodgeCooldown end
end
