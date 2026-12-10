ITEM.name = "APOK Wasteland Gladius"
ITEM.description = "APOK Wasteland Gladius, a melee weapon."
ITEM.longdesc = "\"Wasteland Gladius\" Tactical sword. Manufactured by APOK. Someone said that this is the exact blade that one of the monoliths used to slaughter multiple squads of stalkers. Or well, that's what the rumors say."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife7/w_knife7.mdl"

ITEM.price = 111550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.9

ITEM.class = "cw_cotz_zona_knife7"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-18.71236, -205.17827, 2.51067),
	ang = Angle(0, 90, 0),
	fov = 7.212,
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
						["Model"] = "models/cotz/zona/knife7/w_knife7.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(26.49, 4.449, -9.525),
						["UniqueID"] = "5090658351",
						["Bone"] = "right thigh",
						["Name"] = "knife7",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1535365201",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife7@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2233602611",
	},
},
}
