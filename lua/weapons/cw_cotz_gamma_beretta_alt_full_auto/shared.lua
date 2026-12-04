AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_beretta_alt", {
	name = "Beretta 92F (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0524934,
	damage = 55,
	aimSpread = 0.025,
})
