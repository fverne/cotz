AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_aks74_new", {
	name = "AK-74N (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 78,
	velocitySensitivity = 3,
	maxSpread = 0.1,
	spreadPerShot = 0.01,
})
