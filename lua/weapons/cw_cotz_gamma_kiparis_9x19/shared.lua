AddCSLuaFile()
AddCSLuaFile("cotz_gamma/smg.lua")

include("cotz_gamma/smg.lua")(SWEP, {
	slug = "kiparis",
	name = "Kiparis (9x19mm)",
	author = table.concat({
		"3DSS for GAMMA (Redotix99, Andtheherois, party50)",
		"GAMMA Reload Timing Fix (aegis27)",
		"THAP Rework (IENCE)",
		"Oleh's Weapons Sounds Tweaks and Fixes",
	}, ", "),
	ammo = "9x19MM",
	clip = 30,
	damage = 46,
	fireDelay = 0.0705,
	recoil = 0.9,
	hipSpread = 0.065,
	aimSpread = 0.025,
	velocitySensitivity = 4,
	maxSpread = 0.08,
	spreadPerShot = 0.012,
	deploy = 21 / 30,
	holster = 9 / 30,
	reload = 77 / 30,
	emptyReload = 103 / 30,
	aimPos = Vector(-1.581, -2.3616, 1.6073),
	aimAng = Vector(0.004, -0.0682, 5.3268),
	holdPos = Vector(0.059, 3.833, -0.65573),
	holdAng = Angle(-10, 0, 180),
	attachScale = 1,
	attachShift = Vector(0.3185, 0.0009, 0.0208),
	attachAngle = Angle(0, 0, 0),
})
