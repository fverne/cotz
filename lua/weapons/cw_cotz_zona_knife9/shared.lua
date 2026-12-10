AddCSLuaFile()
AddCSLuaFile("cotz_zona/melee.lua")

include("cotz_zona/melee.lua")(SWEP, {
	slug = "knife9",
	pack = "zona",
	category = "ZONA Weapons (Melee)",
	name = "SOG Voodoo Hawk Tomahawk",
	author = table.concat({
		"v1.33 M.H.P. [Hands pack] Wrist Arm Overhaul",
		"Weapon Mod Blades of the Zone + Damage Buff",
		"Weapon Mod BAS 2022",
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
	holdPos = Vector(-0.98261, 16.10097, -7.01786),
	holdAng = Angle(-94.341, -5.353, -170.087),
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
		primary = {Damage = 150, Delay = 0.3, Length = 59, duration = 1.333},
		secondary = {Damage = 280, Delay = 0.45, Length = 71, duration = 1.4},
	},
})
