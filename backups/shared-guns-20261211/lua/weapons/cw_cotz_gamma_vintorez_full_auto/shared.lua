AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_vintorez", {
	name = "VSS Vintorez (3-round burst)",
	fireModes = {"semi", "3burst", "auto"},
	damage = 180,
})
