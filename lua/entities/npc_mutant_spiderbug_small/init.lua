AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

-- The model has no collision file, so it leaves no corpse to poach.
ENT.noRagdoll = true

ENT.MetroFamily = "spiderbug"
ENT.IdleSequence = "idle_slow"
ENT.MetroModel = "models/m2033r/npc/arahi.mdl"
ENT.MetroHull = Vector(6, 6, 10)
ENT.MetroReach = 18
ENT.MetroMoveActivity = ACT_WALK
ENT.MetroBlood = BLOOD_COLOR_YELLOW
ENT.MetroSkins = {0, 1, 2}
ENT.MetroVoice = {die = "npc_arahi.Death"}
ENT.MetroSwings = {{sequence = "idle_fast", damage = 3, hits = {0.3}, arc = 120}}
ENT.MetroResist = {{DMG_BURN, 3}}
ENT.MeleeAttackDistance = 12

ENT.hp = 8
ENT.hpvar = 2
ENT.FBR = 0
ENT.FBRAP = 0
ENT.BR = 0
