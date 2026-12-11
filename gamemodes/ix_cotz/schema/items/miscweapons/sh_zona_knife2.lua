ITEM.name = "Bars A-2607 95Kh18"
ITEM.description = "Bars A-2607 95Kh18, a melee weapon."
ITEM.longdesc = "The Bars A-2607, forged of 95Kh18 steel with a fine wood handle and brass guard. Unsuitable for cutting thick-skinned mutants."
ITEM.category = "ZONA Weapons (Melee)"

ITEM.model = "models/cotz/zona/knife2/w_knife2.mdl"

ITEM.price = 4250
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.45

ITEM.class = "cw_cotz_zona_knife2"
ITEM.weaponCategory = "knife"
ITEM.noBusiness = true
ITEM.canAttach = false
ITEM.canRepair = false

ITEM.knifetier = 0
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
						["Model"] = "models/cotz/zona/knife2/w_knife2.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.974, 2.615, -8.781),
						["UniqueID"] = "3716488072",
						["Bone"] = "right thigh",
						["Name"] = "knife2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2305553398",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_knife2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1465528724",
	},
},
}
