AddCSLuaFile()
AddCSLuaFile("weapons/cw_cotz_gamma_vepr/shared.lua")
include("weapons/cw_cotz_gamma_vepr/shared.lua")

-- Keep the legacy class available to existing maps and scripts.
SWEP.Spawnable = false
