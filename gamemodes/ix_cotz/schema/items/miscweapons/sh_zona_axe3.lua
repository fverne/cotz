ITEM.name = "Sledge Hammer"
ITEM.description = "Sledge Hammer, a melee weapon."
ITEM.longdesc = "A heavy sledgehammer whose long handle lets both hands put weight behind the head."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/axe3/w_axe3.mdl"

ITEM.price = 700
ITEM.width = 4
ITEM.height = 1
ITEM.weight = 8

ITEM.class = "cw_cotz_zona_axe3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.iconCam = {
	pos = Vector(-16.81108, -205.18186, 2.46578),
	ang = Angle(0, 90, 0),
	fov = 6.151,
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
						["Angles"] = Angle(-84.225, -1.31, -85.724),
						["Model"] = "models/cotz/zona/axe3/w_axe3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.525, 4.135, 20.774),
						["UniqueID"] = "2409183069",
						["Bone"] = "chest",
						["Name"] = "axe3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4217364259",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_axe3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4920321345",
	},
},
}
