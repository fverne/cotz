AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak74_isg", {
	name = "RD 5.45 (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 78,
	hipSpread = 0.1,
	aimSpread = 0.005,
	spreadPerShot = 0.01,
})
