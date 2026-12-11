AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak74u_tac", {
	name = "AKS-74U \"Tactician\" (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 80,
	hipSpread = 0.1,
	aimSpread = 0.005,
	velocitySensitivity = 3,
	maxSpread = 0.09,
})
