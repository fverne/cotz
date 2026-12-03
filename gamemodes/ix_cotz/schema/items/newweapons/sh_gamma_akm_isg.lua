ITEM.name = "RD 706 \"ISG\""
ITEM.description = "RD 706 \"ISG\", chambered for 7.62x39mm."
ITEM.longdesc = "A custom model developed on the basis of the AKM by the Las Vegas-based Rifle Dynamics company. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_akm_isg.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.3
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_akm_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.94158, -204.37524, 0.11772),
	ang = Angle(0, 90, 0),
	fov = 10.489,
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
						["Model"] = "models/cotz/gamma/world/w_akm_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.729, -4.746, -4.094),
						["UniqueID"] = "1768436837",
						["Bone"] = "spine 2",
						["Name"] = "akm_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4254129179",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akm_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3543344761",
	},
},
}
