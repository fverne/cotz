ITEM.name = "L85A2 (Modern)"
ITEM.description = "L85A2 (Modern), chambered for 5.56x45mm."
ITEM.longdesc = "Once the standard weapon for the British armed forces, now replaced by the L85A2 and A3 respectively, the L85A1 shares the same general performance as its younger brothers but suffered numerous reliability-related issues."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/l85_modern.mdl"

ITEM.price = 24600
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_l85_modern"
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/l85_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.091, -4.773, -3.5),
						["UniqueID"] = "1434195546",
						["Bone"] = "spine 2",
						["Name"] = "l85_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5124718116",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_l85_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3746513990",
	},
},
}
