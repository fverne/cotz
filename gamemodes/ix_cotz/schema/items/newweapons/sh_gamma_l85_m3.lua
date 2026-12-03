ITEM.name = "L85A2 \"Tactical\""
ITEM.description = "L85A2 \"Tactical\", chambered for 5.56x45mm."
ITEM.longdesc = "Recognized for being extremely reliable and impressively accurate, the L85A2 is the standard weapon of the British armed forces and an improvement over the L85A1, fixing many of its design flaws. Notably, the A2 is extremely reliable over a range of climates and adverse conditions allowing it to be fielded for various operational scenarios. This model has been modified."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/l85_m3.mdl"

ITEM.price = 24600
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.800
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_l85_m3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.43185, -224.30329, 1.59691),
	ang = Angle(0, 90, 0),
	fov = 7.707,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/l85_m3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.14, -5.212, -2.687),
						["UniqueID"] = "4527258854",
						["Bone"] = "spine 2",
						["Name"] = "l85_m3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2040632472",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_l85_m3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2751680250",
	},
},
}
