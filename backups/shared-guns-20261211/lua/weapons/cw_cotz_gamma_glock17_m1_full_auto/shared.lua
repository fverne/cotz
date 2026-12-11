AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_glock17_m1", {
	name = "Glock 17 \"Bruder\" (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.08,
	damage = 63,
})
