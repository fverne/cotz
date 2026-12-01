AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "knife9",
	name = "GAMMA Gerber Tomahawk",
	author = table.concat({
		"23- THAP Rework - IENCE",
		"Yet Another Knife Reanimation - lizzardman",
		"G.A.M.M.A. Close Quarter Combat",
		"76- Boomsticks and Sharpsticks - Mich",
		"Oleh's Weapons Sounds Tweaks and Fixes",
		"G.A.M.M.A. Large Files",
	}, ", "),
	tuning = {
		Slot = 0,
		SlotPos = 0,
		SpeedDec = 0,
		HoldType = "melee2",
		NormalHoldType = "melee2",
		RunHoldType = "melee2",
	},
	fov = 73.5,
	holdPos = Vector(-1.12202, 8.69024, -3.14868),
	holdAng = Angle(-10, 0, 180),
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
		primary = {Damage = 90, Delay = 0.3, Length = 59, duration = 0.433},
		secondary = {Damage = 137, Delay = 0.45, Length = 59, duration = 1.4},
	},
})
