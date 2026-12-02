AddCSLuaFile()
AddCSLuaFile("cotz_gamma/melee.lua")

include("cotz_gamma/melee.lua")(SWEP, {
	slug = "axe3",
	name = "Sledgehammer",
	author = table.concat({
		"23- THAP Rework - IENCE",
		"Anomaly base archives",
		"281- Axes Remodel and Reanimation - BarryBogs",
		"Oleh's Weapons Sounds Tweaks and Fixes",
		"326- Miserable Axe and Sledgehammer Retexture - Reconboi",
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
	holdPos = Vector(-2.5552, -0.0662, -3.20497),
	holdAng = Angle(-97.17, -10.03, 168.93),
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
		primary = {Damage = 120, Delay = 0.3, Length = 91, duration = 1.3},
		secondary = {Damage = 170, Delay = 0.45, Length = 110, duration = 1.667},
	},
})
