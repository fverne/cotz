ITEM.name = "SOG Voodoo Hawk Tomahawk"
ITEM.description = "SOG Voodoo Hawk Tomahawk, a melee weapon."
ITEM.longdesc = "A tactical tomahawk with a narrow cutting head and a spike on the back."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife9/w_knife9.mdl"

ITEM.price = 550
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.95

ITEM.class = "cw_cotz_zona_knife9"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 3
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-13.38224, -205.17664, 2.57104),
	ang = Angle(0, 90, 0),
	fov = 5.033,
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
						["Model"] = "models/cotz/zona/knife9/w_knife9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.87, 4.032, 17.362),
						["UniqueID"] = "3750219634",
						["Bone"] = "chest",
						["Name"] = "knife9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2339456780",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1431502190",
	},
},
}
