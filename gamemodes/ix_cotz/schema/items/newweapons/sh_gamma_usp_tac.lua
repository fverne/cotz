ITEM.name = "HK USP Tactical .45 ACP"
ITEM.description = "HK USP Tactical .45 ACP, chambered for 9x19mm."
ITEM.longdesc = "A semi-automatic pistol designed as an improvement of the USP featuring a weighted barrel extension, polygonal rifling and an adjustable trigger that improves weapon accuracy and performance. Used by special forces and competitive shooters worldwide, the USP Match considered a top-of-the-line weapon able to compete with the elite. The custom features a threaded barrel and extended 22-round magazine."
ITEM.category = "GAMMA Weapons (Extra Ports)"

ITEM.model = "models/cotz/gamma/world/usp_tac.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.89
ITEM.bulletweight = 0.02

ITEM.class = "cw_cotz_gamma_usp_tac"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.6831, -243.86093, 0.62222),
	ang = Angle(0, 90, 0),
	fov = 2.624,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/usp_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.281, 6.124, 1.992),
						["UniqueID"] = "3707096452",
						["Bone"] = "pelvis",
						["Name"] = "usp_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2298168826",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1453916056",
	},
},
}
