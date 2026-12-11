ITEM.name = "6Kh5 Bayonet"
ITEM.description = "6Kh5 Bayonet, a melee weapon."
ITEM.longdesc = "The so-called item 6H5 is a knife bayonet adopted in 1989 as a standard issue for use with AK74. Unsuitable for cutting thick-skinned mutants."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife/w_knife.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_zona_knife"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 1
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-12.54346, -205.19529, 2.0839),
	ang = Angle(0, 90, 0),
	fov = 3.454,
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
						["Angles"] = Angle(6.661, 15.27, -7.916),
						["Model"] = "models/cotz/zona/knife/w_knife.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(20.606, 2.921, -8.392),
						["UniqueID"] = "2867002376",
						["Bone"] = "right thigh",
						["Name"] = "knife",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3205370998",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4575448596",
	},
},
}
