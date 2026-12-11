ITEM.name = "Bars A-2607 Damascus"
ITEM.description = "Bars A-2607 Damascus, a melee weapon."
ITEM.longdesc = "The Bars A-2607, forged of Damascus steel with a wenge handle and brass guard."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife3/w_knife3.mdl"

ITEM.price = 53950
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 1.15

ITEM.class = "cw_cotz_zona_knife3"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 2
ITEM.isPoachKnife = true

ITEM.iconCam = {
	pos = Vector(-11.90314, -205.13232, 2.56405),
	ang = Angle(0, 90, 0),
	fov = 3.047,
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
						["Model"] = "models/cotz/zona/knife3/w_knife3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.974, 2.615, -8.781),
						["UniqueID"] = "1127752764",
						["Bone"] = "right thigh",
						["Name"] = "knife3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4953533506",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4184028704",
	},
},
}
