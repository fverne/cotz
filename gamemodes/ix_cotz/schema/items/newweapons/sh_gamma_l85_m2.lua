ITEM.name = "L85A2 (Mk 2)"
ITEM.description = "L85A2 (Mk 2), chambered for 5.56x45mm."
ITEM.longdesc = "Recognized for being extremely reliable and impressively accurate, the L85A2 is the standard weapon of the British armed forces and an improvement over the L85A1, fixing many of its design flaws. Notably, the A2 is extremely reliable over a range of climates and adverse conditions allowing it to be fielded for various operational scenarios."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_l85.mdl"

ITEM.price = 24600
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_l85_m2"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.32624, -204.43225, 0.79609),
	ang = Angle(0, 90, 0),
	fov = 9.401,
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
						["Model"] = "models/cotz/gamma/world/w_l85.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.066, -4.735, -3.93),
						["UniqueID"] = "2951054162",
						["Bone"] = "spine 2",
						["Name"] = "l85_m2",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3557591852",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_l85_m2@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4458174798",
	},
},
}
