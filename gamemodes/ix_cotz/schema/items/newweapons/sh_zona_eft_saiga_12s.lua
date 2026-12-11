ITEM.name = "Saiga-12S"
ITEM.description = "Saiga-12S, chambered for 12 Gauge."
ITEM.longdesc = "A semi-automatic 12-gauge shotgun with a folding stock, equipped with a firing mechanism safety lock that only allows firing from extended stock position. Features a short 430mm barrel."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/eft_saiga_12s/w_eft_saiga_12s.mdl"

ITEM.price = 23500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.81
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_eft_saiga_12s"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.88372, -205.30535, -3.12662),
	ang = Angle(0, 90, 0),
	fov = 10.256,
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
						["Model"] = "models/cotz/zona/eft_saiga_12s/w_eft_saiga_12s.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.013, -3.868, -7.234),
						["UniqueID"] = "3168688725",
						["Bone"] = "spine 2",
						["Name"] = "eft_saiga_12s",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2836640299",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_saiga_12s@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1991340105",
	},
},
}
