AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mac10", {
	name = "Ingram MAC-18 (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.0645161,
	damage = 58,
	aimSpread = 0.02,
	velocitySensitivity = 2,
	maxSpread = 0.075,
	spreadPerShot = 0.02,
})
