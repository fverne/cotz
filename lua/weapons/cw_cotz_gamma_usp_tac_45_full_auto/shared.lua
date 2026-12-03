AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_usp_tac_45", {
	name = "HK USP Tactical .45 ACP (45) (Full-Auto)",
	fireModes = {"semi", "auto"},
	fireDelay = 0.0923077,
})
