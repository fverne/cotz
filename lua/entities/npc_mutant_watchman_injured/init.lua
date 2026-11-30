AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "watchman"

ENT.MetroBodygroups = {[0] = 1}
ENT.MetroSkins = {0, 1}
-- Wounded animals bite and back off instead of leaping in.
ENT.MetroLeaps = false
ENT.MetroSwingSet = "injured"
ENT.MetroRetreatSeconds = 3

ENT.hp = 180
ENT.hpvar = 15
