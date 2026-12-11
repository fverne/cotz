ITEM.name = "Saiga-12K"
ITEM.description = "Saiga-12K, chambered for 12 Gauge."
ITEM.longdesc = "A semi-automatic 12-gauge shotgun with a folding stock, equipped with a firing mechanism safety lock that only allows firing from extended stock position. Features a short 430mm barrel. This weapon is a modification of the Saiga-12K smoothbore shotgun, enabling fully automatic fire. Hell of a beast."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/eft_saiga_12k/w_eft_saiga_12k.mdl"

ITEM.price = 25000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 5.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_eft_saiga_12k"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.35531, -207.61639, -5.95984),
	ang = Angle(0, 90, 0),
	fov = 9.158,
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
						["Model"] = "models/cotz/zona/eft_saiga_12k/w_eft_saiga_12k.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.745, -1.555, -9.605),
						["UniqueID"] = "4581035260",
						["Bone"] = "spine 2",
						["Name"] = "eft_saiga_12k",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1961100418",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_saiga_12k@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2864856800",
	},
},
}
