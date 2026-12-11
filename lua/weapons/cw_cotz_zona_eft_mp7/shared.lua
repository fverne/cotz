AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mp7", {
	name = "MP7 (9x19mm)",
	ammo = "9x19MM",
	clip = 40,
	damage = 46,
	hipSpread = 0.065,
	aimSpread = 0.025,
	velocitySensitivity = 2,
	maxSpread = 0.1,
	spreadPerShot = 0.016,
})

SWEP.Recoil = 1.4

SWEP.Chamberable = false
