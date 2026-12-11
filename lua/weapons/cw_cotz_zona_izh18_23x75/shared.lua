AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_zona_izh18", {
	name = "Baikal IZH 18 (23x75mm)",
	ammo = "23x75MM",
	damage = 40,
	velocitySensitivity = 5,
	maxSpread = 0.35,
	spreadPerShot = 0.3,
	clumpSpread = 0.04,
})
