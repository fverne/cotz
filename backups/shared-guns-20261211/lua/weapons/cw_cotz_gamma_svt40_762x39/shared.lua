AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_svt40", {
	name = "SVT-40 (7.62x39mm)",
	ammo = "7.62x39MM",
	damage = 80,
	hipSpread = 0.12,
	velocitySensitivity = 6,
	maxSpread = 0.06,
	spreadPerShot = 0.03,
})
