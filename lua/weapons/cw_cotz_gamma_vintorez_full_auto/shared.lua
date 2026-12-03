AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_vintorez", {
	name = "VSS Vintorez (Full-Auto)",
	fireModes = {"semi", "3burst", "auto"},
})
