ITEM.name = "Steyr Scout 7.62"
ITEM.description = "Steyr Scout 7.62, chambered for 5.56x45mm."
ITEM.longdesc = "A light bolt-action carbine with a long-eye-relief scope mounted forward of the receiver."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_steyr_scout_big.mdl"

ITEM.price = 26700
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 4.4
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_steyr_scout_big"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.43638, -243.32669, 1.04773),
	ang = Angle(0, 90, 0),
	fov = 11.686,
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
						["Model"] = "models/cotz/gamma/world/w_steyr_scout_big.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.111, -5.209, -2.884),
						["UniqueID"] = "2641065191",
						["Bone"] = "spine 2",
						["Name"] = "steyr_scout_big",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3381042329",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_steyr_scout_big@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4682966779",
	},
},
}
