AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "knife6",
	name = "OTs-4 Combat Knife",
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
	holdPos = Vector(0.55637, 0.05051, -3.8488),
	holdAng = Angle(-89.46, -5.54, -172.72),
	cues = {"draw", "fire", "holster", "stab"},
	deploy = 1.1,
	holster = 1.16667,
	animations = {
		draw = "draw",
		fire = "fire",
		holster = "holster",
		idle = "idle",
		stab = "stab",
	},
	charge = {window = 0.3, hold = 0.3},
	attacks = {
		primary = {Damage = 52, Delay = 0.3, Length = 59, duration = 0.433},
		secondary = {Damage = 97, Delay = 0.45, Length = 59, duration = 1.333},
	},
})
