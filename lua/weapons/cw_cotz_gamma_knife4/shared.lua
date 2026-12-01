AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "knife4",
	name = "Spetsnaz Switchblade",
	author = table.concat({
		"23- THAP Rework - IENCE",
		"Yet Another Knife Reanimation - lizzardman",
		"G.A.M.M.A. Close Quarter Combat",
		"Anomaly base archives",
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
	holdPos = Vector(-1.2197, 10.4794, -7.2083),
	holdAng = Angle(-89.46, -5.54, -172.74),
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
		primary = {Damage = 54, Delay = 0.3, Length = 59, duration = 0.433},
		secondary = {Damage = 78, Delay = 0.45, Length = 59, duration = 1.333},
	},
})
