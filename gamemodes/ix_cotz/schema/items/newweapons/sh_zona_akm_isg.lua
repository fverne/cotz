ITEM.name = "Rifle Dynamics RD-47 ISG"
ITEM.description = "Rifle Dynamics RD-47 ISG, chambered for 7.62x39MM."
ITEM.longdesc = "A custom model developed on the basis of the AKM by the Las Vegas-based Rifle Dynamics company. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/akm_isg/w_akm_isg.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.4
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_akm_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.84589, -205.35577, -0.86368),
	ang = Angle(0, 90, 0),
	fov = 10.680,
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
						["Model"] = "models/cotz/zona/akm_isg/w_akm_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.706, -3.734, -4.66),
						["UniqueID"] = "4098627322",
						["Bone"] = "spine 2",
						["Name"] = "akm_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2418343556",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_akm_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1048528102",
	},
},
}
