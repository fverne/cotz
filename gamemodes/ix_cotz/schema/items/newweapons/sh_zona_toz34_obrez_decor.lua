ITEM.name = "TOZ-34 (decorated sawn-off)"
ITEM.description = "TOZ-34 (decorated sawn-off), chambered for 12 Gauge."
ITEM.longdesc = "Intended for professional and amateur hunting the TOZ-34 is a over/under shotgun. Modifications made to this gun by removing much of the barrel and the stock makes this shotgun more compact and easier to carry. Popular among rookies and bandits as they can hide it easily in their trench coats."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/toz34_obrez_decor/w_toz34_obrez_decor.mdl"

ITEM.price = 4400
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2.1
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_toz34_obrez_decor"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.9813, -205.16912, -0.95897),
	ang = Angle(0, 90, 0),
	fov = 6.646,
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
						["Model"] = "models/cotz/zona/toz34_obrez_decor/w_toz34_obrez_decor.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.909, -4.038, -5.727),
						["UniqueID"] = "1721619452",
						["Bone"] = "spine 2",
						["Name"] = "toz34_obrez_decor",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4342365058",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_toz34_obrez_decor@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3438348768",
	},
},
}
