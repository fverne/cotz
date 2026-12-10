ITEM.name = "\"Shiv\""
ITEM.description = "\"Shiv\", chambered for 7.62x54MMR."
ITEM.longdesc = "An even more makeshift version of the Mosin Obrez, \"Shiv\" was given the name by an unknown Stalker who was an avid hunter and survivalist.\nWord has it that this man roamed around Darkscape, scraping by on what he had in his surroundings such as mutant hides, meats and furs.\nIt appears he left his prized rifle behind in the derailed train car in Darkscape where he resided. Nobody knows if Shiv was left with intent, for him to return to his favorite hunting spot;\nor merely dropped in a fatal fight."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/shiv/w_shiv.mdl"

ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_shiv"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(21.47835, -203.95014, 3.02827),
	ang = Angle(0, 90, 0),
	fov = 12.105,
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
						["Model"] = "models/cotz/zona/shiv/w_shiv.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(25.852, -4.912, 0.519),
						["UniqueID"] = "3650354024",
						["Bone"] = "spine 2",
						["Name"] = "shiv",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2908558102",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_shiv@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1665585524",
	},
},
}
