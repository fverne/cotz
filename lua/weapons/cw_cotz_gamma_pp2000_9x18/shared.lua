AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_pp2000", {
	name = "PP-2000 (9x18mm)",
	ammo = "9x18MM",
	damage = 40,
	aimSpread = 0.025,
	hipSpread = 0.06,
	velocitySensitivity = 5,
	spreadPerShot = 0.01,
})
