ITEM.name = "RD 5.45 Custom \"ISG\""
ITEM.description = "RD 5.45 Custom \"ISG\", chambered for 5.45x39mm."
ITEM.longdesc = "A custom model developed on the basis of the AK-74M by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74_isg.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.900
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.54332, -204.4292, 0.3251),
	ang = Angle(0, 90, 0),
	fov = 9.640,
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
						["Model"] = "models/cotz/gamma/world/w_ak74_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.315, -4.706, -4.043),
						["UniqueID"] = "4792546165",
						["Bone"] = "spine 2",
						["Name"] = "ak74_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1238473483",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2482202985",
	},
},
}
