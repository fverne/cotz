ITEM.name = "Hunting Knife"
ITEM.description = "Hunting Knife, a melee weapon."
ITEM.longdesc = "A hunting knife with a deep belly for skinning and a guard that keeps fingers off the edge."
ITEM.category = "GAMMA Weapons (Melee)"

ITEM.model = "models/cotz/gamma/world/w_knife3.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_gamma_knife3"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 2
ITEM.isPoachKnife = true

ITEM.exRender = true
ITEM.iconCam = {
	pos = Vector(-2.83115, -203.42277, -0.47397),
	ang = Angle(0, 90, 0),
	fov = 3.377,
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
						["Angles"] = Angle(6.663, 15.271, -7.918),
						["Model"] = "models/cotz/gamma/world/w_knife3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.98, -0.889, -4.506),
						["UniqueID"] = "4304146932",
						["Bone"] = "right thigh",
						["Name"] = "knife3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1684343178",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_knife3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3124706280",
	},
},
}
