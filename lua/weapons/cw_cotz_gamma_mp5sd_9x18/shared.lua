AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mp5sd", {
	name = "MP5SD6 (9x18mm)",
	ammo = "9x18MM",
	damage = 49,
	aimSpread = 0.02,
})
