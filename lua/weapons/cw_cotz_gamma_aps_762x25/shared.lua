AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_aps", {
	name = "APS Stechkin (7.62x25mm)",
	ammo = "7.62x25MM",
	damage = 33,
	hipSpread = 0.1,
	aimSpread = 0.01,
	velocitySensitivity = 8,
	maxSpread = 0.1,
	spreadPerShot = 0.012,
})
