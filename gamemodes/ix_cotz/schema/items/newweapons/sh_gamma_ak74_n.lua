ITEM.name = "AK-74"
ITEM.description = "AK-74, chambered for 5.45x39mm."
ITEM.longdesc = "Developed in the early 1970s by Mikhail Kalashnikov to replace the AKM, the AK-74 is an adaptation of the 7.62x39mm AKM assault rifle and features several important design improvements including the use of the newer, high velocity 5.45x39mm round. Compared with the preceding AKM, it has better effective firing range, accuracy and reliability."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74_n.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74_n"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.55982, -215.33332, 0.60207),
	ang = Angle(0, 90, 0),
	fov = 10.835,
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
						["Model"] = "models/cotz/gamma/world/w_ak74_n.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.283, -4.646, -3.435),
						["UniqueID"] = "5075232030",
						["Bone"] = "spine 2",
						["Name"] = "ak74_n",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1517759840",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_n@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2219636482",
	},
},
}
