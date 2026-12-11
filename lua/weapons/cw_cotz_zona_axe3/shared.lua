AddCSLuaFile()
AddCSLuaFile("cotz_zona/melee.lua")

include("cotz_zona/melee.lua")(SWEP, {
	slug = "axe3",
	pack = "zona",
	category = "ZONA Weapons (Melee)",
	name = "Sledge Hammer",
	author = table.concat({
		"v1.33 M.H.P. [Hands pack] Wrist Arm Overhaul",
		"Anomaly base archives",
		"Weapon Mod Mod Barrys_Better_Axes_v",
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
	holdPos = Vector(-2.45536, 14.56032, -5.8743),
	holdAng = Angle(-97.167, -10.031, 168.929),
	cues = {"draw", "fire", "holster", "stab"},
	deploy = 1.36667,
	holster = 0.4,
	animations = {
		draw = "draw",
		fire = "fire",
		holster = "holster",
		idle = "idle",
		stab = "stab",
	},
	charge = {window = 0.3, hold = 0.3},
	attacks = {
		primary = {Damage = 340, Delay = 0.3, Length = 83, duration = 1.3},
		secondary = {Damage = 480, Delay = 0.45, Length = 67, duration = 1.667},
	},
})
