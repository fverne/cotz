ITEM.name = "SIG SG552 Commando ISG"
ITEM.description = "SIG SG552 Commando ISG, chambered for 5.56x45MM."
ITEM.longdesc = "The SG 552 Commando is designed for urban combat, making it the most compact member of SIG's renowned SG 550 family, which enhances its CQC capabilities. This version of SG552 was seen in use of ISG infiltration teams."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/sig552_isg_siber/w_sig552_isg_siber.mdl"

ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_sig552_isg_siber"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-6.62981, -205.86336, -0.38421),
	ang = Angle(0, 90, 0),
	fov = 8.015,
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
						["Model"] = "models/cotz/zona/sig552_isg_siber/w_sig552_isg_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-1.726, -3.432, -6.009),
						["UniqueID"] = "4044371383",
						["Bone"] = "spine 2",
						["Name"] = "sig552_isg_siber",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2498289097",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_sig552_isg_siber@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1253779371",
	},
},
}
