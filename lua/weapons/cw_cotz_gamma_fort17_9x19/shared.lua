AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_fort17", {
	name = "Fort-17 (FORT17) (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.08,
	clip = 11,
	damage = 58,
})
