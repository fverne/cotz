AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_cz75_auto", {
	name = "CZ-75 Automatic (9x18mm)",
	ammo = "9x18MM",
	damage = 47,
	aimSpread = 0.02,
})
