AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local BROOD_CLASS = "npc_mutant_spiderbug_small"
local MAX_BROOD = 6
local BROOD_PER_BIRTH = 3
local BROOD_OFFSETS = {Vector(-70, 0, 0), Vector(-60, 50, 0), Vector(-60, -50, 0)}

ENT.PoachingType = "spiderbug"

ENT.MetroFamily = "spiderbug"
ENT.IdleSequence = "idle_0"
ENT.MetroModel = "models/m2033r/npc/super_arahind.mdl"
ENT.MetroHull = Vector(30, 30, 60)
ENT.MetroReach = 48
ENT.MetroBlood = BLOOD_COLOR_YELLOW
ENT.MetroVoice = {
	pain = "npc_arahind.Pain",
	die = "npc_arahind.Death",
	idle = "npc_super_arahind.Idle",
	chase = "npc_arahind.Aggressive",
}
ENT.MetroSwings = {
	{sequence = "attack_0", damage = 35, hits = {0.94}},
	{sequence = "attack_1", damage = 28, hits = {0.3}},
}
ENT.MetroResist = {{DMG_BURN, 2}, {DMG_SLASH, 0.6}, {DMG_CLUB, 0.6}}
ENT.MeleeAttackDistance = 32

ENT.hp = 900
ENT.hpvar = 60
ENT.FBR = 8
ENT.FBRAP = 12
ENT.BR = 30

function ENT:MetroBuildAbilities()
	return {
		{
			name = "birth",
			canUse = "MatriarchCanBirth",
			cooldown = 25,
			initialCooldown = 4,
			recovery = 1,
			cancelOnTargetLoss = false,
			phases = {
				{duration = 1.3, animation = "birth1", attackIndex = 0},
				{duration = 3.9, method = "MatriarchBirth"},
			},
		},
	}
end

local function liveBrood(actor)
	local alive = {}
	for _, hatchling in ipairs(actor.cotzBrood or {}) do
		if IsValid(hatchling) and hatchling:Health() > 0 then alive[#alive + 1] = hatchling end
	end
	actor.cotzBrood = alive

	return alive
end

function ENT:MatriarchCanBirth()
	return #liveBrood(self) < MAX_BROOD
end

function ENT:MatriarchBirth()
	self:EmitSound("npc_super_arahind.SpidersOut")
	local brood = liveBrood(self)
	for index = 1, math.min(BROOD_PER_BIRTH, MAX_BROOD - #brood) do
		local hatchling = self:STALKERNPCSpawnSummon(BROOD_CLASS, BROOD_OFFSETS[index])
		if IsValid(hatchling) then brood[#brood + 1] = hatchling end
	end
end
