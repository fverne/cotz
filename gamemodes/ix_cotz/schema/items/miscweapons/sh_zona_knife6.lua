ITEM.name = "SP-8 Machete"
ITEM.description = "SP-8 Machete, a melee weapon."
ITEM.longdesc = "SP8 is a survival machete made of a single piece of high carbon steel. Manufactured by Ontario Knife Company."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife6/w_knife6.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_zona_knife6"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 4
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-14.23231, -205.17716, 2.66862),
	ang = Angle(0, 90, 0),
	fov = 4.462,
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
						["Model"] = "models/cotz/zona/knife6/w_knife6.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(22.185, 3.25, -9.161),
						["UniqueID"] = "2436906907",
						["Bone"] = "right thigh",
						["Name"] = "knife6",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4114143205",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife6@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5025500551",
	},
},
}
