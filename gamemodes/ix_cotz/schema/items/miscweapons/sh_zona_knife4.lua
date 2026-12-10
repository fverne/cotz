ITEM.name = "Miller Bros. Blades M-2"
ITEM.description = "Miller Bros. Blades M-2, a melee weapon."
ITEM.longdesc = "The \"M-2\" short tactical sword, manufactured by Miller Bros. Blades."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife4/w_knife4.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_zona_knife4"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-16.87737, -205.17716, 2.56847),
	ang = Angle(0, 90, 0),
	fov = 6.098,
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
						["Model"] = "models/cotz/zona/knife4/w_knife4.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(24.727, 3.958, -9.369),
						["UniqueID"] = "4258606770",
						["Bone"] = "right thigh",
						["Name"] = "knife4",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1771824844",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3020561582",
	},
},
}
