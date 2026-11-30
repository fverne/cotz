AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local LEAP_CHANCE, LEAP_COOLDOWN = 0.3, 6

local function swipes(damage, bite)
	return {
		{sequence = "murzik_attack_fwd_4", damage = damage, hits = {0.75, 0.96}},
		{sequence = "murzik_attack_fwd_3", damage = damage, hits = {0.96, 1.04}},
		{sequence = "murzik_attack_snd", damage = bite, hits = {0.67}},
	}
end

local function withLeap(swings, sequence, hit)
	swings[#swings + 1] = {sequence = sequence, damage = 30, hits = {hit}, arc = 90, leapOnly = true}

	return swings
end

-- Variants pick a set by name. A swing table on the class would merge with this one entry by entry.
local SWING_SETS = {
	adult = withLeap(swipes(15, 28), "murzik_run_attack_fwd_0", 0.5),
	alpha = withLeap(swipes(15, 28), "murzik_attack_jump_0", 0.63),
	injured = swipes(12, 22),
	pup = {{sequence = "churzik_attack_fwd_4", damage = 8, hits = {0.33}}},
}

ENT.MetroFamily = "watchman"
ENT.IdleSequence = "murzik_idle_0"
ENT.MetroModel = "models/m2033r/npc/murzik.mdl"
ENT.MetroHull = Vector(20, 20, 50)
ENT.MetroReach = 42
ENT.MetroVoice = {
	pain = "npc_murzik.Hit",
	die = "npc_murzik.Die",
	idle = "npc_murzik.Idle",
	chase = "npc_murzik.Aggressive",
}
ENT.MetroCall = {sequence = "murzik_howl_0"}
ENT.MetroSwingSet = "adult"
ENT.MetroLeaps = true

ENT.hp = 220
ENT.hpvar = 20
ENT.FBR = 2
ENT.FBRAP = 4
ENT.BR = 10

ENT.navigationLeapRange = 450
ENT.navigationLeapMinRange = 180
ENT.navigationLeapAimHeight = 96
ENT.navigationLeapSpeed = 1.5

function ENT:MetroBuildAbilities()
	self.MetroSwings = SWING_SETS[self.MetroSwingSet]
	local abilities = {self:MetroCallAbility()}
	if self.MetroLeaps then abilities[#abilities + 1] = self:MetroLeapAbility(LEAP_CHANCE, LEAP_COOLDOWN) end

	return abilities
end
