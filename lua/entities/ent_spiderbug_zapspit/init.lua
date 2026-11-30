AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.ImpactDamage = 20
ENT.DamageType = DMG_SHOCK
ENT.ImpactParticle = "metro_2033_zaps_impact"
ENT.ImpactSound = "npc_arahind.ZapSpitHit"
ENT.ScreenColor = Color(160, 190, 255, 110)
