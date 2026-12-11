AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_colt1911_duty", {
	name = "Colt M1911A1 .45 ACP (Duty) (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
	damage = 68,
})
