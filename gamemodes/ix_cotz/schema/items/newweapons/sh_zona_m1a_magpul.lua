ITEM.name = "Springfield Armory M1A 7.62x51 Rifle (MAGPUL)"
ITEM.description = "Springfield Armory M1A 7.62x51 Rifle (MAGPUL), chambered for 7.62x51MM."
ITEM.longdesc = "M1A is a civilian version of the M14 rifle designed and manufactured by Springfield Armory, Inc. For the most part, it is identical to the M14. The most notable difference is the removal of the M14's fire selector switch, rendering the rifle permanently semi-automatic. The bayonet lug was also removed from the weapon."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/m1a_magpul/w_m1a_magpul.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 5.35
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_m1a_magpul"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(33.01581, -208.88786, -5.51592),
	ang = Angle(0, 90, 0),
	fov = 10.543,
}

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/m1a_magpul/w_m1a_magpul.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(38.209, 0.007, -6.803),
						["UniqueID"] = "2362247746",
						["Bone"] = "spine 2",
						["Name"] = "m1a_magpul",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4171498044",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_m1a_magpul@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4949426270",
	},
},
}
