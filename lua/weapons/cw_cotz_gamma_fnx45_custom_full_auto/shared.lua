AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_fnx45_custom", {
	name = "FNX-45 (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.1090909,
	damage = 68,
})
