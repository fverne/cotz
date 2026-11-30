AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "darkone"

ENT.MetroModel = "models/m2033r/npc/dark_king.mdl"
ENT.MetroHull = Vector(16, 16, 92)
ENT.MetroDamage = 1.4
ENT.MetroSwings = {{sequence = "dark_melee_0", damage = 40, hits = {0.75}, type = DMG_CLUB}}
ENT.DarkPowers = {nova = true, grab = true, surge = true, blast = true}
ENT.DarkPsyScale = 1.4
ENT.MetroRegen = 10

ENT.hp = 1600
ENT.hpvar = 80
ENT.FBR = 8
ENT.FBRAP = 12
ENT.BR = 30
