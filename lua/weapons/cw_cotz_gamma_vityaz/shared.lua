AddCSLuaFile()
AddCSLuaFile("cotz_gamma/smg.lua")

include("cotz_gamma/smg.lua")(SWEP, {
	slug = "vityaz",
	name = "PP-19-01 Vityaz",
	author = table.concat({
		"Vityaz Replacer Remake (Blackgrowl)",
		"3DSS for GAMMA (Redotix99, Andtheherois, party50)",
		"GAMMA Reload Timing Fix (aegis27)",
		"THAP Rework (IENCE)",
		"Oleh's Weapons Sounds Tweaks and Fixes",
	}, ", "),
	ammo = "9x19MM",
	clip = 30,
	damage = 53,
	fireDelay = 0.076,
	recoil = 1.25,
	hipSpread = 0.065,
	aimSpread = 0.015,
	velocitySensitivity = 2,
	maxSpread = 0.06,
	spreadPerShot = 0.007,
	deploy = 28 / 30,
	holster = 12 / 30,
	reload = 114 / 30,
	emptyReload = 142 / 30,
	aimPos = Vector(-2.1604, -2.3634, 2.1677),
	aimAng = Vector(-0.0846, -0.0014, 1.9419),
	holdPos = Vector(-3.53423, -2.25696, 4.31838),
	holdAng = Angle(-10, 0, 180),
	attachScale = 1,
	attachShift = Vector(-0.3125, -0.0508, 0.0815),
	attachAngle = Angle(0, 0, 0),
})

if CLIENT then
	local OPTIC_MODEL_DIR = "models/cotz/gamma/vityaz/"

	SWEP.EoTechPos = Vector(-2.116, -2.3624, 1.098)
	SWEP.EoTechAng = Vector(-0.0057, -0.0013, 1.9419)
	SWEP.ACOGPos = Vector(-2.1319, -2.5852, 1.2764)
	SWEP.ACOGAng = Vector(0.0024, -0.0014, 1.9419)
	SWEP.ACOGAxisAlign = {right = 0, up = 0, forward = -SWEP.ACOGAng.z}

	SWEP.AttachmentModelsVM.md_eotech = {
		model = OPTIC_MODEL_DIR .. "optic_eotech.mdl",
		worldModel = OPTIC_MODEL_DIR .. "optic_eotech_world.mdl",
		bone = "muzzle_mount",
		pos = Vector(-11.3178, -0.0081, 2.6259),
		angle = Angle(0.008, -0.0001, 0),
	}
	SWEP.AttachmentModelsVM.md_acog = {
		model = OPTIC_MODEL_DIR .. "optic_acog.mdl",
		worldModel = OPTIC_MODEL_DIR .. "optic_acog_world.mdl",
		bone = "muzzle_mount",
		pos = Vector(-14.0008, 0.0017, 2.4462),
		angle = Angle(0, 0, 0),
		lensMaterial = "models/cotz/gamma/vityaz/acog/lense_rt",
	}
end
