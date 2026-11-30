AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local POUNCE_DAMAGE, POUNCE_REACH = 20, 52
local BURROW_CHANCE = 0.5
local BURROW_COOLDOWN = 16
local BURROW_HOLD = 1.2
local EMERGE_MIN, EMERGE_MAX = 180, 360
local EMERGE_SPREAD = 60
local EMERGE_ATTEMPTS = 8
local DIG_SOUND = "Metro.Dig"

ENT.PoachingType = "lurker"

ENT.MetroFamily = "lurker"
ENT.IdleSequence = "churzik_idle_0"
ENT.MetroModel = "models/m2033r/npc/churzik.mdl"
ENT.MetroHull = Vector(16, 16, 36)
ENT.MetroSkins = {0, 1, 2, 3, 4}
ENT.MetroReach = 28
ENT.MetroVoice = {
	pain = "npc_churzik.Hit",
	die = "npc_churzik.Die",
	idle = "npc_churzik.Idle",
	chase = "npc_churzik.Aggressive",
}
ENT.MetroSwings = {{sequence = "churzik_attack_fwd_4", damage = 14, hits = {0.33}}}
ENT.MetroRetreatSeconds = 3

ENT.hp = 100
ENT.hpvar = 12
ENT.FBR = 0
ENT.FBRAP = 2
ENT.BR = 5

ENT.navigationLeapRange = 380
ENT.navigationLeapMinRange = 130
ENT.navigationLeapAimHeight = 80
ENT.navigationLeapSpeed = 1.5

function ENT:MetroBuildAbilities()
	return {
		{
			name = "pounce",
			navigationLeap = "long",
			meleeRange = "outside",
			minRange = self.navigationLeapMinRange,
			maxRange = self.navigationLeapRange,
			chance = 0.35,
			cooldown = 5,
			recovery = 0.5,
			phases = {
				{duration = 0.2},
				{duration = 0.1, leap = "long", animation = "churzik_attack_fwd", method = "LurkerPounce"},
				{duration = 0, untilGrounded = true, maxDuration = 3},
			},
		},
		{
			name = "burrow",
			triggerOnly = true,
			cancelOnTargetLoss = false,
			uninterruptible = true,
			cooldown = BURROW_COOLDOWN,
			onFinish = "LurkerSurface",
			phases = {
				{duration = 0, method = "LurkerDigIn"},
				{duration = BURROW_HOLD, method = "LurkerHide"},
				{duration = 0, method = "LurkerEmerge"},
			},
		},
	}
end

function ENT:LurkerPounce(enemy)
	self:EmitSound("npc_churzik.Attack")
	self:STALKERNPCStartPounce(enemy, POUNCE_DAMAGE, POUNCE_REACH)
end

local function digEffect(actor)
	actor:STALKERNPCAbilityDust()
	actor:EmitSound(DIG_SOUND)
end

function ENT:LurkerDigIn(_, state)
	digEffect(self)
	state.collisionGroup = self:GetCollisionGroup()
	self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	self:STALKERNPCAbilityPlaySequence(state, "churzik_run_in_cover_floor",
		self:MetroSequenceSeconds("churzik_run_in_cover_floor"))
end

function ENT:LurkerHide()
	self:SetNoDraw(true)
	self:DrawShadow(false)
end

-- Surfaces behind the target when there is reachable ground there that it could see across.
function ENT:LurkerFindEmergePoint(enemy)
	local center = enemy:GetPos()
	local behind = (-enemy:GetForward()):Angle().y
	for _ = 1, EMERGE_ATTEMPTS do
		local direction = Angle(0, behind + math.Rand(-EMERGE_SPREAD, EMERGE_SPREAD), 0):Forward()
		local ground = self:STALKERNPCNavigationGround(center + direction * math.Rand(EMERGE_MIN, EMERGE_MAX))
		if ground then
			-- A clear line keeps it from surfacing on the far side of a wall.
			local trace = util.TraceLine({
				start = enemy:WorldSpaceCenter(), endpos = ground + self:OBBCenter(),
				mask = MASK_SOLID_BRUSHONLY,
			})
			if not trace.Hit then return ground end
		end
	end
end

function ENT:LurkerEmerge(enemy, state)
	local position = enemy and self:LurkerFindEmergePoint(enemy)
	if position then
		self:SetPos(position)
		self:SetAngles(Angle(0, (enemy:GetPos() - position):Angle().y, 0))
	end
	self:LurkerSurface(state)
	digEffect(self)
	self:STALKERNPCAbilityPlaySequence(state, "churzik_cover_appear_floor",
		self:MetroSequenceSeconds("churzik_cover_appear_floor"))
end

function ENT:LurkerSurface(state)
	self:SetNoDraw(false)
	self:DrawShadow(true)
	if state.collisionGroup then self:SetCollisionGroup(state.collisionGroup) end
end

function ENT:MetroDamaged()
	if math.random() < BURROW_CHANCE and self:IsOnGround() then self.cotzBurrowPending = true end
end

function ENT:MetroThink()
	if not self.cotzBurrowPending or self.PlayingAnimation or self.cotzAbility then return end

	self.cotzBurrowPending = nil
	if IsValid(self:GetEnemy()) and self:IsOnGround() then self:STALKERNPCTriggerAbility("burrow") end
end
