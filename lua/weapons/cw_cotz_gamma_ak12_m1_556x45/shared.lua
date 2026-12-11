AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak12_m1", {
	name = "AK-12 M1 (5.56x45mm, 2-round burst)",
	ammo = "5.56x45MM",
	damage = 78,
	hipSpread = 0.1,
})
