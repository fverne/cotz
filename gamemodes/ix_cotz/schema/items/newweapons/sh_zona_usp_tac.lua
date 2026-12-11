ITEM.name = "HK USP Match Tactical"
ITEM.description = "HK USP Match Tactical, chambered for 9x19MM."
ITEM.longdesc = "A semi-automatic pistol designed as an improvement of the USP featuring a weighted barrel extension, polygonal rifling and an adjustable trigger that improves weapon accuracy and performance. Used by special forces and competitive shooters worldwide, the USP Match considered a top-of-the-line weapon able to compete with the elite. The custom features a threaded barrel and extended 22-round magazine."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/usp_tac/w_usp_tac.mdl"

ITEM.price = 7400
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 0.96
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_usp_tac"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.38136, -205.06679, -1.11542),
	ang = Angle(0, 90, 0),
	fov = 3.779,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/usp_tac/w_usp_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-6.218, 4.185, 3.741),
						["UniqueID"] = "1874980635",
						["Bone"] = "pelvis",
						["Name"] = "usp_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4625737573",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_usp_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3389840647",
	},
},
}
