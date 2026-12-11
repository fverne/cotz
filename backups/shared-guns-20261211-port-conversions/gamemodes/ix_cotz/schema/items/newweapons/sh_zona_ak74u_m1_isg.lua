ITEM.name = "Rifle Dynamics RD-74U ISG Tactic"
ITEM.description = "Rifle Dynamics RD-74U ISG Tactic, chambered for 5.45x39MM."
ITEM.longdesc = "A custom model developed on the basis of the AK-74U by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units. It has been modified to use 5.45x39mm."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74u_m1_isg/w_ak74u_m1_isg.mdl"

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
	pos = Vector(12.18442, -205.21827, -1.2976),
	ang = Angle(0, 90, 0),
	fov = 9.403,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/ak74u_m1_isg/w_ak74u_m1_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.08, -3.85, -4.83),
						["UniqueID"] = "2215749847",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_m1_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3756552361",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74u_m1_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5062439627",
	},
},
}
