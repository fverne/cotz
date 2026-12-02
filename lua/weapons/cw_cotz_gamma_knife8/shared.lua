AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "knife8",
	name = "Kukri",
	author = table.concat({
		"23- THAP Rework - IENCE",
		"Yet Another Knife Reanimation - lizzardman",
		"G.A.M.M.A. Close Quarter Combat",
		"76- Boomsticks and Sharpsticks - Mich",
		"Oleh's Weapons Sounds Tweaks and Fixes",
		"G.A.M.M.A. Large Files",
	}, ", "),
	tuning = {
		Slot = 1,
		SlotPos = 0,
		SpeedDec = 0,
		HoldType = "knife",
		NormalHoldType = "knife",
		RunHoldType = "knife",
	},
	fov = 73.5,
	holdPos = Vector(0.57969, -0.30717, -3.83341),
	holdAng = Angle(94.34, 5.35, 9.9),
	cues = {"draw", "fire", "holster", "stab"},
	deploy = 1.12121,
	holster = 1.1,
	animations = {
		draw = "draw",
		fire = "fire",
		holster = "holster",
		idle = "idle",
		stab = "stab",
	},
	charge = {window = 0.3, hold = 0.3},
	attacks = {
		primary = {Damage = 65, Delay = 0.3, Length = 59, duration = 0.433},
		secondary = {Damage = 117, Delay = 0.45, Length = 59, duration = 1.4},
	},
})
