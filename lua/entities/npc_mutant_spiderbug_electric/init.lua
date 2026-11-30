AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "spiderbug"

ENT.MetroModel = "models/mexodus/npc/arahind_electro.mdl"
ENT.SpiderbugSpitClass = "ent_spiderbug_zapspit"
ENT.SpiderbugDischarges = true
ENT.SpiderbugLightSeconds = 2.5
-- Same number of swings as the family's list, which these replace entry by entry.
ENT.MetroSwings = {
	{sequence = "attack_0", damage = 20, hits = {0.55}},
	{sequence = "attack_n_0", damage = 18, hits = {0.45}},
	{sequence = "attack_fwd_n_1", damage = 18, hits = {0.45}},
}
ENT.MetroResist = {{DMG_BURN, 2}, {DMG_SLASH, 0.7}, {DMG_CLUB, 0.7}, {DMG_SHOCK, 0}}

ENT.hp = 320
ENT.hpvar = 25
