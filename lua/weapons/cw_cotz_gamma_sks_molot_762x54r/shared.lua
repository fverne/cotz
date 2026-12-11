AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_sks_molot", {
	name = "SKS Molot (7.62x54mmR)",
	ammo = "7.62x54MMR",
	damage = 200,
	hipSpread = 0.17,
	aimSpread = 0.0015,
	velocitySensitivity = 1.6,
	maxSpread = 0.1,
	spreadPerShot = 0.01,
})
