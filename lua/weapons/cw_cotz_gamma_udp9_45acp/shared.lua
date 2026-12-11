AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_udp9", {
	name = "UDP-9 Carbine (.45 ACP)",
	ammo = ".45 ACP",
	fireDelay = 0.1333333,
	clip = 29,
	damage = 68,
	aimSpread = 0.015,
	hipSpread = 0.085,
	velocitySensitivity = 2,
	maxSpread = 0.07,
	spreadPerShot = 0.007,
})
