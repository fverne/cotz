AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak12_custom", {
	name = "AK-12 \"Monolith\" (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 78,
	hipSpread = 0.1,
})
