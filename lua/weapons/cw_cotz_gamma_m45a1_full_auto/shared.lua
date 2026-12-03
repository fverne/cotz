AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_m45a1", {
	name = "Colt M45A1 .45 ACP (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.1052632,
})
