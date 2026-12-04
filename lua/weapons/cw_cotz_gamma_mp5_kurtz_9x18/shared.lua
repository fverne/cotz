AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mp5_kurtz", {
	name = "MP5K (9x18mm)",
	ammo = "9x18MM",
	damage = 40,
	aimSpread = 0.02,
})
