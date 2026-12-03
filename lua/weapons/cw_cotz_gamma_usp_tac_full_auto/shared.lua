AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_usp_tac", {
	name = "HK USP Tactical .45 ACP (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
})
