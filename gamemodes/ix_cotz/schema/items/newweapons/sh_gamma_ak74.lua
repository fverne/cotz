ITEM.name = "AK74"
ITEM.description = "A soviet-designed assault rifle chambered for 5.45x39mm."
ITEM.longdesc = "Developed in the early 1970s by Mikhail Kalashnikov to replace the AKM, the AK-74 is an adaptation of the 7.62x39mm AKM assault rifle and features several important design improvements including the use of the newer, high velocity 5.45x39mm round. Compared with the preceding AKM, it has better effective firing range, accuracy and reliability. The AK-74N variant comes with a side dovetail rail for mounting optical sights."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.53307, -236.07176, 0.407),
	ang = Angle(0, 90, 0),
	fov = 9.869,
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
						["Model"] = "models/cotz/gamma/world/w_ak74.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.283, -5.154, -3.622),
						["UniqueID"] = "1938537283",
						["Bone"] = "spine 2",
						["Name"] = "ak74",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4687549245",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3376451935",
	},
},
}
