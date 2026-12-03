ITEM.name = "AM-17"
ITEM.description = "AM-17, chambered for 5.45x39mm."
ITEM.longdesc = "A short, modern Russian carbine with a railed upper and a folding stock."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_am17.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.100
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_am17"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.7522, -204.23376, 0.91143),
	ang = Angle(0, 90, 0),
	fov = 7.654,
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
						["Model"] = "models/cotz/gamma/world/w_am17.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.467, -4.9, -3.543),
						["UniqueID"] = "4010304979",
						["Bone"] = "spine 2",
						["Name"] = "am17",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2599529901",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_am17@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1154709455",
	},
},
}
