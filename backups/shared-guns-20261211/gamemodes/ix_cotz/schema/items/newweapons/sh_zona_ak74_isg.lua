ITEM.name = "Rifle Dynamics RD-74M ISG"
ITEM.description = "Rifle Dynamics RD-74M ISG, chambered for 5.45x39MM."
ITEM.longdesc = "A custom model developed on the basis of the AK-74M by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak74_isg/w_ak74_isg.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak74_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.84589, -205.24049, -1.11302),
	ang = Angle(0, 90, 0),
	fov = 10.756,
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
						["Model"] = "models/cotz/zona/ak74_isg/w_ak74_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.735, -3.854, -4.905),
						["UniqueID"] = "3183682950",
						["Bone"] = "spine 2",
						["Name"] = "ak74_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2846748152",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak74_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1947744154",
	},
},
}
