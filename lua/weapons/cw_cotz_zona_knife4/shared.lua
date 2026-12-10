AddCSLuaFile()
AddCSLuaFile("cotz_zona/melee.lua")

include("cotz_zona/melee.lua")(SWEP, {
	slug = "knife4",
	pack = "zona",
	category = "ZONA Weapons (Melee)",
	name = "Miller Bros. Blades M-2",
	author = table.concat({
		"v1.33 M.H.P. [Hands pack] Wrist Arm Overhaul",
		"Weapon Mod Blades of the Zone + Damage Buff",
		"Weapon Mod BAS 2022",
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
	holdPos = Vector(0.91905, 21.84013, -6.92214),
	holdAng = Angle(90.537, 5.537, -7.277),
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
		primary = {Damage = 84, Delay = 0.3, Length = 63, duration = 0.833},
		secondary = {Damage = 178, Delay = 0.45, Length = 83, duration = 1.333},
	},
})
