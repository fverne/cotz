AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_toz106", {
	name = "TOZ-106 (12x76mm)",
	ammo = "12 Gauge -SG-",
	damage = 38,
	hipSpread = 0.06,
	maxSpread = 0.4,
	spreadPerShot = 0.2,
	clumpSpread = 0.018,
})
