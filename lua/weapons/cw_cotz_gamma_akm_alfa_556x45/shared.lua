AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_akm_alfa", {
	name = "AK Alfa (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 80,
	hipSpread = 0.1,
	velocitySensitivity = 3,
	maxSpread = 0.09,
	spreadPerShot = 0.01,
})
