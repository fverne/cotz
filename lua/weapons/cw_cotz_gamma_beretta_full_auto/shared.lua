AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_beretta", {
	name = "Beretta M9A3 (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0542986,
	damage = 55,
	aimSpread = 0.025,
})
