AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mp443", {
	name = "MP-443 Grach (9x18mm)",
	ammo = "9x18MM",
	fireDelay = 0.08,
	damage = 50,
	hipSpread = 0.05,
	aimSpread = 0.02,
	velocitySensitivity = 2,
	maxSpread = 0.12,
	spreadPerShot = 0.015,
})
