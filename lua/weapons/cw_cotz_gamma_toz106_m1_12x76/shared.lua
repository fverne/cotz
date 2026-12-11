AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_toz106_m1", {
	name = "TOZ-106 M1 (12x76mm)",
	ammo = "12 Gauge -SG-",
	damage = 38,
	aimSpread = 0.005,
	velocitySensitivity = 0.5,
	spreadPerShot = 0.2,
	clumpSpread = 0.018,
})
