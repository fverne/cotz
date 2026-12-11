ITEM.name = "AK 5C"
ITEM.description = "AK 5C, chambered for 5.56x45mm."
ITEM.longdesc = "A version of the FN FNC assault rifle made for the Swedish Armed Forces and modified to adapt to the partially subarctic Swedish climate. The AK 5C is the modernized version of the original AK 5 with improvements including a new rail system, iron sights and bolt catch."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak5c_bas.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.00
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak5c_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.04447, -328.2834, 1.97812),
	ang = Angle(0, 90, 0),
	fov = 6.644,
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
						["Model"] = "models/cotz/gamma/world/w_ak5c_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.642, -5.717, -2.323),
						["UniqueID"] = "2894379291",
						["Bone"] = "spine 2",
						["Name"] = "ak5c_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3631047013",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak5c_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4401373959",
	},
},
}
