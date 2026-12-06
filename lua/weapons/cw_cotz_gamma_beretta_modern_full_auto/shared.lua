AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_beretta_modern", {
	name = "Beretta 92F (Modern) (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0540541,
	damage = 55,
	aimSpread = 0.025,
})
