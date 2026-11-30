AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "nosalis"

ENT.MetroSkins = {1}
ENT.MetroAura = {radius = 200, damage = 3, particle = "metro_nosalis_radiation"}
ENT.MetroResist = {{DMG_RADIATION, 0}}

ENT.hp = 240
ENT.hpvar = 20
