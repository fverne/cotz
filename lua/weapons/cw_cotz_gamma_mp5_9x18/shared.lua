AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_zona_mp5_tan", {
	name = "MP5A3 (9x18mm)",
	ammo = "9x18MM",
	damage = 40,
	aimSpread = 0.025,
	hipSpread = 0.06,
	velocitySensitivity = 5,
	maxSpread = 0.05,
	spreadPerShot = 0.01,
})
