AddCSLuaFile()
AddCSLuaFile("cotz_gamma/conversion.lua")

include("cotz_gamma/conversion.lua")(SWEP, "cw_cotz_zona_izh18", {
	name = "Baikal IZH 18 (.45 ACP / 20 gauge)",
	ammo = ".45 ACP",
	shots = 1,
	damage = 95,
	hipSpread = 0.075,
	aimSpread = 0.0125,
	velocitySensitivity = 12,
	maxSpread = 0.5,
})

-- Like the G2 Contender it replaces, it also loads 20-gauge buckshot (am_20gaugebuck).
table.insert(SWEP.Attachments["+reload"].atts, "am_20gaugebuck")
