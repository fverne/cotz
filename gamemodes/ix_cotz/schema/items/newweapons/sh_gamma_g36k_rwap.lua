ITEM.name = "G36K"
ITEM.description = "G36K, chambered for 5.56x45mm."
ITEM.longdesc = "A polymer-bodied G36 with a folding stock and a raised top rail."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_g36k_rwap.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 4.1
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_g36k_rwap"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.03386, -223.94239, 2.30861),
	ang = Angle(0, 90, 0),
	fov = 9.536,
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_g36k_rwap.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.59, -5.211, -2.006),
						["UniqueID"] = "4176874743",
						["Bone"] = "spine 2",
						["Name"] = "g36k_rwap",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2365260937",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36k_rwap@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1118387947",
	},
},
}
