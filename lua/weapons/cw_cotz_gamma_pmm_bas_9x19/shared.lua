AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_pmm_bas", {
	name = "Makarov PMM (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.08,
	clip = 8,
	damage = 58,
	hipSpread = 0.06,
	velocitySensitivity = 3,
	maxSpread = 0.075,
	spreadPerShot = 0.02,
})
