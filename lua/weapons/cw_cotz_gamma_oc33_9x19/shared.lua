AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_oc33", {
	name = "OTs-33 \"Pernach\" (9x19mm)",
	ammo = "9x19MM",
	fireDelay = 0.0784314,
	clip = 23,
	damage = 55,
	aimSpread = 0.025,
})
