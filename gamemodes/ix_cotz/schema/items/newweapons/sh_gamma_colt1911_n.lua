ITEM.name = "Colt M1911A1 .45 ACP"
ITEM.description = "Colt M1911A1, chambered for .45 ACP."
ITEM.longdesc = "Designed by John Browning, the M1911 is an extremely reliable and robust pistol that remained the standard-issue side arm of the US military from 1911 to 1985. To this day, it remains very popular for military, police and civilian use around the world."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/w_colt1911_n.mdl"

ITEM.price = 6600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.075
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_colt1911_n"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.7183, -228.16251, 0.61048),
	ang = Angle(0, 90, 0),
	fov = 2.697,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_colt1911_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.918, 6.194, 2.049),
						["UniqueID"] = "4841141464",
						["Bone"] = "pelvis",
						["Name"] = "colt1911_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1147346086",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_colt1911_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2587944644",
	},
},
}
