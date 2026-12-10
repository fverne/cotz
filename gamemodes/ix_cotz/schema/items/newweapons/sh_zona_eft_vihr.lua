ITEM.name = "SR-3M"
ITEM.description = "SR-3M, chambered for 9x39MM."
ITEM.longdesc = "The SR-3M is a powerful assault rifle, featuring a very compact size comparable to submachine guns, but noticeably superior in terms of firepower due to the use of special armor-piercing ammunition. The main purpose of the SR-3M is to be used as a concealed carry weapon for Russian special forces units. Developed at TsNIITochMash and based on the AS VAL assault rifle."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/eft_vihr/w_eft_vihr.mdl"

ITEM.price = 45000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_eft_vihr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(24.36646, -208.25348, -7.17293),
	ang = Angle(0, 90, 0),
	fov = 6.610,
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
						["Model"] = "models/cotz/zona/eft_vihr/w_eft_vihr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(29.803, -0.772, -9.39),
						["UniqueID"] = "2340044945",
						["Bone"] = "spine 2",
						["Name"] = "eft_vihr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3749632239",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vihr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5119478413",
	},
},
}
