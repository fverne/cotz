AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "watchman"

ENT.IdleSequence = "churzik_idle_0"
ENT.MetroModel = "models/m2033r/npc/baby_murzik.mdl"
ENT.MetroHull = Vector(12, 12, 28)
ENT.MetroReach = 24
ENT.MetroVoice = {
	pain = "npc_baby_murzik.Hit",
	die = "npc_baby_murzik.Hit",
	idle = "npc_baby_murzik.Idle",
	chase = "npc_baby_murzik.Aggressive",
}
ENT.MetroLeaps = false
ENT.MetroSwingSet = "pup"
ENT.MetroRetreatSeconds = 5

ENT.hp = 55
ENT.hpvar = 8
ENT.FBR = 0
ENT.FBRAP = 0
ENT.BR = 0
