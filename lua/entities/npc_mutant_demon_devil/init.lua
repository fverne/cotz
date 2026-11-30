AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "demon"

ENT.MetroModel = "models/m2033r/npc/demon_buffed.mdl"
ENT.MetroHull = Vector(36, 36, 84)
ENT.MetroReach = 60
ENT.MetroDamage = 1.5
ENT.DemonAttack = "slam"
ENT.FlightSpeed = 290

ENT.hp = 1600
ENT.hpvar = 80
ENT.FBR = 10
ENT.FBRAP = 14
ENT.BR = 30
