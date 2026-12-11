ITEM.name = "UVSR Taiga-1 Machete"
ITEM.description = "UVSR Taiga-1 Machete, a melee weapon."
ITEM.longdesc = "UVSR \"Device for carrying out rescue operations\" Taiga-1. A truly versatile survival tool. It is a weapon and a shovel and an axe and everything you can imagine. It was developed and produced in the USSR for various agencies."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife5/w_knife5.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_zona_knife5"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-13.31231, -205.1751, 2.306),
	ang = Angle(0, 90, 0),
	fov = 3.995,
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
						["Model"] = "models/cotz/zona/knife5/w_knife5.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.331, 3.067, -8.697),
						["UniqueID"] = "2682796294",
						["Bone"] = "right thigh",
						["Name"] = "knife5",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3289440632",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife5@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4726137626",
	},
},
}
