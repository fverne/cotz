AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_korth_custom", {
	name = "Kimber Rapide (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 68,
})
