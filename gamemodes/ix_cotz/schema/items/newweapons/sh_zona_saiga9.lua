ITEM.name = "Saiga-9"
ITEM.description = "Saiga-9, chambered for 9x19MM."
ITEM.longdesc = "The Saiga-9 carbine was developed as a semi-automatic variant of the PP-19-01 Vityaz SMG for civilian market and designed for purposes of shooting sports and plinking."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/eft_saiga9/w_eft_saiga9.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.3
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_eft_saiga9"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.3072, -207.25985, -4.26109),
	ang = Angle(0, 90, 0),
	fov = 7.746,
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
						["Model"] = "models/cotz/zona/eft_saiga9/w_eft_saiga9.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.545, -1.943, -8.465),
						["UniqueID"] = "2878375948",
						["Bone"] = "spine 2",
						["Name"] = "eft_saiga9",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3211366514",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_saiga9@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4584067600",
	},
},
}
