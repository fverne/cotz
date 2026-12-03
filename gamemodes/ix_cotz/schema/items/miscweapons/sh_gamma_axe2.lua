ITEM.name = "Sledgehammer"
ITEM.description = "Sledgehammer, a melee weapon."
ITEM.longdesc = "A heavy sledgehammer whose long handle lets both hands put weight behind the head."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_axe3.mdl"

ITEM.price = 700
ITEM.width = 4
ITEM.height = 1
ITEM.weight = 8

ITEM.class = "cw_cotz_gamma_axe3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.iconCam = {
	pos = Vector(-2.55819, -247.94563, -0.12486),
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
						["Angles"] = Angle(-84.228, -1.288, -85.743),
						["Model"] = "models/cotz/gamma/world/w_axe3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.308, 6.745, 6.635),
						["UniqueID"] = "2880704450",
						["Bone"] = "chest",
						["Name"] = "axe3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3619489724",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_axe3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4394008030",
	},
},
}
