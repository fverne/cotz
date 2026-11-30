AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PoachingType = "spiderbug"

-- The second option of each of these bodygroups is bare of hair and plating.
ENT.MetroBodygroups = {[1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 1}
ENT.MetroDamage = 0.7
ENT.SpiderbugLightSeconds = 1

ENT.hp = 90
ENT.hpvar = 10
ENT.FBR = 0
ENT.FBRAP = 0
ENT.BR = 5
