AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_mp9", {
	name = "Brugger & Thomet MP9 (9x18mm)",
	ammo = "9x18MM",
	damage = 40,
	aimSpread = 0.02,
})
