AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_winchester1873", {
	name = "Winchester Model 1873 (7.62x25mm)",
	ammo = "7.62x25MM",
	clip = 18,
	hipSpread = 0.12,
	aimSpread = 0.06,
	velocitySensitivity = 4,
	maxSpread = 0.55,
	spreadPerShot = 0.012,
})
