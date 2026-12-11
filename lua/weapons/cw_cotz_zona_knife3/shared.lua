AddCSLuaFile()
AddCSLuaFile("cotz_zona/melee.lua")

include("cotz_zona/melee.lua")(SWEP, {
	slug = "knife3",
	pack = "zona",
	category = "ZONA Weapons (Melee)",
	name = "Bars A-2607 Damascus",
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
	holdPos = Vector(1.01456, 14.09412, -7.01716),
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
		primary = {Damage = 82, Delay = 0.3, Length = 59, duration = 0.833},
		secondary = {Damage = 171, Delay = 0.45, Length = 59, duration = 1.333},
	},
})
