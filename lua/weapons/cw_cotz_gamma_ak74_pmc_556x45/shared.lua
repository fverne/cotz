AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak74_pmc", {
	name = "AK-74 \"PMC\" (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 78,
	velocitySensitivity = 3,
	maxSpread = 0.1,
	spreadPerShot = 0.01,
})
