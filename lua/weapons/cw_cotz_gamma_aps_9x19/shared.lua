AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_aps", {
	name = "APS Stechkin (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.097561,
	clip = 16,
	damage = 55,
	aimSpread = 0.025,
})
