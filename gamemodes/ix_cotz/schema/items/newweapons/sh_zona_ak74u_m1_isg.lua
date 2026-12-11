ITEM.name = "RD Quickhatch 7.62 \"ISG\" (5.45x39mm)"
ITEM.description = "Rifle Dynamics RD-74U ISG Tactic, chambered for 5.45x39MM."
ITEM.longdesc = "A custom model developed on the basis of the AK-74U by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units. It has been modified to use 5.45x39mm."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74u_m1_isg.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74u_m1_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.69457, -204.42776, 0.11401),
	ang = Angle(0, 90, 0),
	fov = 9.182,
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
						["Model"] = "models/cotz/gamma/world/w_ak74u_m1_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.495, -4.723, -4.346),
						["UniqueID"] = "4483660703",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_m1_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1597625313",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74u_m1_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2978746755",
	},
},
}
