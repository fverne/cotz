AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_vintorez_n1", {
	name = "VSS Vintorez (N1) (Full-Auto)",
	fireModes = {"semi", "3burst", "auto"},
	damage = 180,
})
