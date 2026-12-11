AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_bizon", {
	name = "PP-19 Bizon (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.1113173,
	clip = 53,
	damage = 53,
	aimSpread = 0.015,
	hipSpread = 0.065,
	velocitySensitivity = 2,
	maxSpread = 0.06,
	spreadPerShot = 0.007,
})
