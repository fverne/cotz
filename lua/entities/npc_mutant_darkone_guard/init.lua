AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "darkone"

-- Fewer powers, much quicker on its feet.
ENT.MetroSkins = {1}
-- Class tables merge with the family's, so unwanted powers are switched off explicitly.
ENT.DarkPowers = {blast = true, surge = false, grab = false}
ENT.DarkBlastDamage = 12
ENT.DarkDodgeCooldown = 1.5

ENT.hp = 750
ENT.hpvar = 50
