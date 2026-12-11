ITEM.name = "Mosin"
ITEM.description = "Mosin, chambered for 7.62x54MMR."
ITEM.longdesc = "Mosin–Nagant M91/30 PU is a sniper variant of the famous russian rifle, which was commonly in use by russian snipers during WW2."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/eft_mosin/w_eft_mosin.mdl"

ITEM.price = 7350
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_mosin"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.8957, -205.2567, -0.385),
	ang = Angle(0, 90, 0),
	fov = 11.579,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/eft_mosin/w_eft_mosin.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.723, -3.862, -4.507),
						["UniqueID"] = "2138863350",
						["Bone"] = "spine 2",
						["Name"] = "eft_mosin",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3950354056",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_mosin@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5189362922",
	},
},
}
