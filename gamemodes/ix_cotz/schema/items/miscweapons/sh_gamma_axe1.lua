ITEM.name = "Hunting Axe"
ITEM.description = "Hunting Axe, a melee weapon."
ITEM.longdesc = "A hatchet with a broad steel head, short enough to swing in a cramped corridor."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_axe.mdl"

ITEM.price = 550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.95

ITEM.class = "cw_cotz_gamma_axe"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.iconCam = {
	pos = Vector(-0.73364, -203.49363, -0.66064),
	ang = Angle(0, 90, 0),
	fov = 6.475,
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
						["Model"] = "models/cotz/gamma/world/w_axe.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.981, 7.207, 4.971),
						["UniqueID"] = "4966196233",
						["Bone"] = "chest",
						["Name"] = "axe",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1006038135",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_axe@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2446145045",
	},
},
}
