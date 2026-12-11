AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_ak74m_beard", {
	name = "AK-74M \"Venom\" (5.56x45mm)",
	ammo = "5.56x45MM",
	damage = 80,
	velocitySensitivity = 3,
	maxSpread = 0.09,
	spreadPerShot = 0.008,
})
