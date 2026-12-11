AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_gsh18_custom", {
	name = "Fort-17 (GSH18 Custom) (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.08,
	clip = 11,
	damage = 58,
	hipSpread = 0.06,
	aimSpread = 0.025,
	velocitySensitivity = 3,
	maxSpread = 0.075,
	spreadPerShot = 0.02,
})
