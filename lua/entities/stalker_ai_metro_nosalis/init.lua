AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local LEAP_CHANCE, LEAP_COOLDOWN = 0.35, 6

ENT.MetroFamily = "nosalis"
ENT.IdleSequence = "hi_idle"
ENT.MetroModel = "models/m2033r/npc/nosach_male.mdl"
ENT.MetroHull = Vector(18, 18, 56)
ENT.MetroReach = 36
ENT.MetroVoice = {
	pain = "npc_nosach_samec.Pain",
	die = "npc_nosach_samec.Die",
	idle = "npc_nosach_samec.Idle",
	chase = "npc_nosach_samec.Aggressive",
}
ENT.MetroSwings = {
	{sequence = "hi_fwd_attack_4_left_hand", damage = 14, hits = {0.21}},
	{sequence = "hi_fwd_attack_3_right_hand", damage = 14, hits = {0.32}},
	{sequence = "hi_walk_fwd_attack_n_3", damage = 18, hits = {0.27}},
	{sequence = "hi_walk_fwd_attack_n_5", damage = 28, hits = {0.73}},
	{sequence = "hi_jump_fwd_attack_0", damage = 28, hits = {0.57}, arc = 90, leapOnly = true},
}
ENT.MetroLeaps = false
ENT.MetroRetreatSeconds = 2

ENT.hp = 200
ENT.hpvar = 20
ENT.FBR = 2
ENT.FBRAP = 4
ENT.BR = 10

ENT.navigationLeapRange = 420
ENT.navigationLeapMinRange = 220
ENT.navigationLeapAimHeight = 96
ENT.navigationLeapSpeed = 1.5

function ENT:MetroBuildAbilities()
	if self.MetroLeaps then return {self:MetroLeapAbility(LEAP_CHANCE, LEAP_COOLDOWN)} end
end
