AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "knife5",
	name = "GAMMA M9 Bayonet",
	author = table.concat({
		"23- THAP Rework - IENCE",
		"Yet Another Knife Reanimation - lizzardman",
		"Anomaly base archives",
		"G.A.M.M.A. Close Quarter Combat",
		"Oleh's Weapons Sounds Tweaks and Fixes",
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
	holdPos = Vector(-0.42802, 2.66288, -2.947),
	holdAng = Angle(-10, 0, 180),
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
		primary = {Damage = 48, Delay = 0.3, Length = 59, duration = 0.433},
		secondary = {Damage = 87, Delay = 0.45, Length = 59, duration = 1.333},
	},
})
