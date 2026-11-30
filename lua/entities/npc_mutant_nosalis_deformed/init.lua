AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "nosalis"

ENT.MetroBodygroups = {[0] = 1}
ENT.MetroAura = {radius = 280, damage = 5, particle = "metro_nosalis_radiation_big"}
ENT.MetroResist = {{DMG_RADIATION, 0}}
-- Too heavy to dart away between swings.
ENT.MetroRetreatSeconds = false
ENT.MetroDamage = 1.25
ENT.MetroVoice = {
	pain = "npc_nosach_samec.PainDeformed",
	die = "npc_nosach_samec.PainDeformed",
	idle = "npc_nosach_samec.Idle",
	chase = "npc_nosach_samec.Aggressive",
}

ENT.hp = 450
ENT.hpvar = 30
ENT.FBR = 5
ENT.FBRAP = 8
ENT.BR = 20
