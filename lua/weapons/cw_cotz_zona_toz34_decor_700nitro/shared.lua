AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_zona_toz34_decor", {
	name = "TOZ-34 (decorated) (.700 Nitro Express)",
	ammo = ".700 Nitro Express",
	shots = 1,
	damage = 2500,
	hipSpread = 0.027,
	aimSpread = 0.001,
	velocitySensitivity = 8,
	maxSpread = 0.06,
	spreadPerShot = 0.01,
	clumpSpread = 0.01,
})
