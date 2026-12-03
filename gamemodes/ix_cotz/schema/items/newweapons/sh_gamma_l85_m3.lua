ITEM.name = "L85A2 \"Tactical\""
ITEM.description = "L85A2 \"Tactical\", chambered for 5.56x45mm."
ITEM.longdesc = "Recognized for being extremely reliable and impressively accurate, the L85A2 is the standard weapon of the British armed forces and an improvement over the L85A1, fixing many of its design flaws. Notably, the A2 is extremely reliable over a range of climates and adverse conditions allowing it to be fielded for various operational scenarios. This model has been modified."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_l85_m3.mdl"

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
	pos = Vector(1.88898, -295.91399, 2.10674),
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_l85_m3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(5.079, -5.326, -3.56),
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
