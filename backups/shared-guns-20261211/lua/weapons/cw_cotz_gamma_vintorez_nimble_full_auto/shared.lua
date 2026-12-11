AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_gamma_vintorez_nimble", {
	name = "VSS Vintorez “Nimble” (Full Auto)",
	fireModes = {"semi", "3burst", "auto"},
	damage = 180,
})
