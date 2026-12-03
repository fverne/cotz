ITEM.name = "G36K (G36KA4)"
ITEM.description = "G36K (G36KA4), chambered for 5.56x45mm."
ITEM.longdesc = "A polymer-bodied G36 with a folding stock and a raised top rail."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_g36ka4_rwap.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.77
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_g36ka4_rwap"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.14912, -219.60879, 1.07297),
	ang = Angle(0, 90, 0),
	fov = 10.330,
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
						["Model"] = "models/cotz/gamma/world/w_g36ka4_rwap.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.847, -5.196, -3.333),
						["UniqueID"] = "1837186780",
						["Bone"] = "spine 2",
						["Name"] = "g36ka4_rwap",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4722251426",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36ka4_rwap@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3343781056",
	},
},
}
