AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_sr1m_sr1upgr1", {
	name = "Serdyukov SR1M Gyurza Custom (Full Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 75,
})
