AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_am17", {
	name = "AM-17 (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 80,
	aimSpread = 0.005,
	hipSpread = 0.1,
	maxSpread = 0.09,
	spreadPerShot = 0.008,
})
