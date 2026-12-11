ITEM.name = "Vulcan-M - Maljuk"
ITEM.description = "Vulcan-M - Maljuk, chambered for 5.45x39MM."
ITEM.longdesc = "Vulcan-M, or \"Maljuk\" - Ukrainian-produced assault rifle with bullpup layout. Is a deeply modernized Kalashnikov assault rifle."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/vulcan_m/w_vulcan_m.mdl"

ITEM.price = 28600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_vulcan_m"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.36633, -204.32566, 0.04578),
	ang = Angle(0, 90, 0),
	fov = 9.558,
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
						["Model"] = "models/cotz/zona/vulcan_m/w_vulcan_m.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.468, -4.879, -4.86),
						["UniqueID"] = "4408439024",
						["Bone"] = "spine 2",
						["Name"] = "vulcan_m",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1655613582",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_vulcan_m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2904054508",
	},
},
}
