ITEM.name = "Ithaca M37 Trenchgun"
ITEM.description = "Ithaca M37 Trenchgun, chambered for 12 Gauge."
ITEM.longdesc = "The trench version of the Ithaca pump, which ejects its empty hulls downward through the receiver floor."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_ithacam37_trench.mdl"

ITEM.price = 13500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.33
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_ithacam37_trench"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.27176, -244.18325, 0.07014),
	ang = Angle(0, 90, 0),
	fov = 11.415,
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
						["Model"] = "models/cotz/gamma/world/w_ithacam37_trench.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.055, -5.738, -3.752),
						["UniqueID"] = "3805322478",
						["Bone"] = "spine 2",
						["Name"] = "ithacam37_trench",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2259252368",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ithacam37_trench@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1492889330",
	},
},
}
