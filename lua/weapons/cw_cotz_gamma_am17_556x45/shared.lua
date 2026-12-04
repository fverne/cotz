AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_am17", {
	name = "AM-17 (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 75,
	aimSpread = 0.025,
})
