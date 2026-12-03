ITEM.name = "HK USP Tactical .45 ACP (45)"
ITEM.description = "HK USP Tactical (45), chambered for .45 ACP."
ITEM.longdesc = "A semi-automatic pistol designed as an improvement of the USP featuring a weighted barrel extension, polygonal rifling and an adjustable trigger that improves weapon accuracy and performance. Used by special forces and competitive shooters worldwide, the USP Match considered a top-of-the-line weapon able to compete with the elite. The custom features a threaded barrel and extended 22-round magazine."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/usp_tac_45.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 0.96
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_usp_tac_45"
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
						["Model"] = "models/cotz/gamma/world/usp_tac_45.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.281, 6.124, 1.992),
						["UniqueID"] = "3811028348",
						["Bone"] = "pelvis",
						["Name"] = "usp_tac_45",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2270323970",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_usp_tac_45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1500815200",
	},
},
}
