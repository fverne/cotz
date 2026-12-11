AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_bizon", {
	name = "PP-19 Bizon (7.62x25mm)",
	ammo = "7.62x25MM",
	fireDelay = 0.1214575,
	clip = 45,
	damage = 39,
	aimSpread = 0.025,
	hipSpread = 0.065,
	maxSpread = 0.08,
	spreadPerShot = 0.006,
})
