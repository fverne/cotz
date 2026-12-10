ITEM.name = "MPS Auto Assault-12"
ITEM.description = "MPS Auto Assault-12, chambered for 12 Gauge."
ITEM.longdesc = "The AA-12 (Auto Assault-12) is an automatic combat shotgun developed in 1972 by Maxwell Atchisson. The shotgun fires in fully automatic mode only. However, the relatively low rate of fire of 300 rounds per minute enables the shooter to fire individual rounds through the use of short trigger pulls."
ITEM.category = "ZONA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/eft_aa12/w_eft_aa12.mdl"

ITEM.price = 25000
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 6.2
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_zona_eft_aa12"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.26275, -228.73854, -2.654),
	ang = Angle(0, 90, 0),
	fov = 10.802,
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
						["Model"] = "models/cotz/zona/eft_aa12/w_eft_aa12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.041, 19.664, -6.441),
						["UniqueID"] = "2058526092",
						["Bone"] = "spine 2",
						["Name"] = "eft_aa12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4542920178",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_aa12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3235753872",
	},
},
}
