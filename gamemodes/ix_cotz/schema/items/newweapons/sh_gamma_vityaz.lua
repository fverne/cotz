ITEM.name = "PP-19-01 Vityaz"
ITEM.description = "A folding-stock submachine gun chambered for 9x19mm."
ITEM.longdesc = "A 9x19mm Parabellum submachine gun developed from the PP-19 Bizon. Based on the AK-74 and even sharing most of its parts, it is considered to be the \"MP5 of the Russian Federation\"."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_vityaz.mdl"

ITEM.price = 17500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.9
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_vityaz"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"md_eotech", "md_acog", "md_tundra9mm"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-3.73267, -243.29888, 4.80072),
	ang = Angle(0, 90, 0),
	fov = 9,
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
						["Model"] = "models/cotz/gamma/world/w_vityaz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(7.438, -5.378, -4.344),
						["UniqueID"] = "3341275597",
						["Bone"] = "spine 2",
						["Name"] = "vityaz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2740013491",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vityaz@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1836252113",
	},
},
}
