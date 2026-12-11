AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_pl15_tan", {
	name = "Lebedev PL-15 9x19 pistol (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 58,
})
