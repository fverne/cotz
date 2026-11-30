AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "demon"

ENT.MetroModel = "models/m2033r/npc/demon_baby.mdl"
ENT.MetroHull = Vector(14, 14, 32)
ENT.MetroReach = 28
ENT.MetroDamage = 0.25
ENT.MetroVoice = {
	pain = "npc_baby_krisomutant.Pain",
	die = "npc_baby_krisomutant.Death",
	idle = "npc_baby_krisomutant.RoarSmall",
	melee = "npc_baby_krisomutant.AttackGround",
}
ENT.MetroCry = "npc_baby_krisomutant.RoarSmall"
ENT.DemonAttack = false
ENT.FlightSpeed = 280

ENT.hp = 90
ENT.hpvar = 10
ENT.FBR = 0
ENT.FBRAP = 0
ENT.BR = 0
