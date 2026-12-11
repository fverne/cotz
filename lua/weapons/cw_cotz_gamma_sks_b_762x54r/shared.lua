AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_sks_b", {
	name = "SKS-B (7.62x54mmR)",
	ammo = "7.62x54MMR",
	damage = 190,
	hipSpread = 0.12,
	aimSpread = 0.003,
	velocitySensitivity = 6,
	maxSpread = 0.1,
	spreadPerShot = 0.02,
})
