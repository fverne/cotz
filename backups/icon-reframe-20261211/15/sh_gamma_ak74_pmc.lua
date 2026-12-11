ITEM.name = "AK-74 \"PMC\""
ITEM.description = "AK-74 \"PMC\", chambered for 5.45x39mm."
ITEM.longdesc = "Developed in the early 1970s by Mikhail Kalashnikov to replace the AKM, the AK-74 is an adaptation of the 7.62x39mm AKM assault rifle and features several important design improvements including the use of the newer, high velocity 5.45x39mm round. Compared with the preceding AKM, it has a better effective firing range, accuracy and reliability. The \"PMC\" includes a laser designator, vertical foregrip and buzzle break in addition to an assortment of internal modifications."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74_pmc.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.400
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74_pmc"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.18846, -203.82672, -0.31821),
	ang = Angle(0, 90, 0),
	fov = 11.450,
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
						["Model"] = "models/cotz/gamma/world/w_ak74_pmc.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.028, -5.299, -4.488),
						["UniqueID"] = "3131778133",
						["Bone"] = "spine 2",
						["Name"] = "ak74_pmc",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3469077547",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_pmc@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4309661257",
	},
},
}
