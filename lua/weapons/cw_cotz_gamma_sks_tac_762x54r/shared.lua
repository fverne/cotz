AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_sks_tac", {
	name = "SKS Tactical (7.62x54mmR)",
	ammo = "7.62x54MMR",
	damage = 140,
	hipSpread = 0.15,
	velocitySensitivity = 7,
	maxSpread = 0.1,
	spreadPerShot = 0.033,
})
