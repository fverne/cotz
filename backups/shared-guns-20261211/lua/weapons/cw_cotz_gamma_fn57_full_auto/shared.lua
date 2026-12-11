AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_fn57", {
	name = "FN Five-seveN (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 75,
})
