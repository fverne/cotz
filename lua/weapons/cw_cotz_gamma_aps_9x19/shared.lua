AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_aps", {
	name = "APS Stechkin (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.097561,
	clip = 16,
	damage = 58,
	aimSpread = 0.025,
	hipSpread = 0.06,
	maxSpread = 0.075,
	spreadPerShot = 0.02,
})
