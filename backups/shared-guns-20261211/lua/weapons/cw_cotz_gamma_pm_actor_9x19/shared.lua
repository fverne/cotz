AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_pm_actor", {
	name = "Makarov PM (Veteran) (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.12,
	clip = 4,
	damage = 55,
	hipSpread = 0.042,
	aimSpread = 0.006,
	velocitySensitivity = 3,
	spreadPerShot = 0.007,
})
