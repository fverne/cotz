AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_glock_custom", {
	name = "HS2000 (9x18mm)",
	ammo = "9x18MM",
	fireDelay = 0.1,
	damage = 47,
	hipSpread = 0.045,
	velocitySensitivity = 4,
	maxSpread = 0.4,
	spreadPerShot = 0.013,
})
