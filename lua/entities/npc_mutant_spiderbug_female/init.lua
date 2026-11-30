AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "spiderbug"

-- Always fully plated, and slower to give way to light.
ENT.MetroModel = "models/m2033r/npc/arahind_notail.mdl"
ENT.MetroDamage = 1.15
ENT.SpiderbugLightSeconds = 3

ENT.hp = 290
ENT.hpvar = 25
ENT.FBR = 6
ENT.FBRAP = 9
ENT.BR = 32
