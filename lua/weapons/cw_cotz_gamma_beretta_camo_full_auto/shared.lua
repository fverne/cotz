AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_beretta_camo", {
	name = "Beretta Px4 Storm (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0542986,
	damage = 55,
	aimSpread = 0.025,
})
