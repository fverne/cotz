AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_beretta_camo", {
	name = "Beretta Px4 Storm (9x18mm)",
	ammo = "9x18MM",
	fireDelay = 0.08,
	damage = 50,
	maxSpread = 0.12,
	spreadPerShot = 0.015,
})
