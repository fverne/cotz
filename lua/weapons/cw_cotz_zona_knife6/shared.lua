AddCSLuaFile()
AddCSLuaFile("cotz_zona/melee.lua")

include("cotz_zona/melee.lua")(SWEP, {
	slug = "knife6",
	pack = "zona",
	category = "ZONA Weapons (Melee)",
	name = "SP-8 Machete",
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
	holdPos = Vector(1.98392, 16.44154, -6.79011),
	holdAng = Angle(94.341, 5.353, 9.913),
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
		primary = {Damage = 120, Delay = 0.3, Length = 39, duration = 1.333},
		secondary = {Damage = 230, Delay = 0.45, Length = 79, duration = 1.4},
	},
})
