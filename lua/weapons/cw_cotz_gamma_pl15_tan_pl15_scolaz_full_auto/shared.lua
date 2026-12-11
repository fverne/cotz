AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_pl15_tan_pl15_scolaz", {
	name = "Lebedev PL-15 \"Bearcat\" [Kit #2] (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 58,
})
