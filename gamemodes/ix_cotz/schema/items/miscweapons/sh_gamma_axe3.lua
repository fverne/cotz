ITEM.name = "Gerber Tomahawk"
ITEM.description = "Gerber Tomahawk, a melee weapon."
ITEM.longdesc = "A tactical tomahawk with a narrow cutting head and a spike on the back."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife9.mdl"

ITEM.price = 550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.95

ITEM.class = "cw_cotz_gamma_knife9"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(0.75656, -203.45577, -1.51556),
	ang = Angle(0, 90, 0),
	fov = 6.140,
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
						["Model"] = "models/cotz/gamma/world/w_knife9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.212, 8.063, 3.499),
						["UniqueID"] = "2619073210",
						["Bone"] = "chest",
						["Name"] = "knife9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3361024708",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4671338662",
	},
},
}
