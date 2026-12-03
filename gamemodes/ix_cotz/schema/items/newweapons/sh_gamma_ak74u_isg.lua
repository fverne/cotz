ITEM.name = "RD Quickhatch 5.45 \"ISG\""
ITEM.description = "RD Quickhatch 5.45 \"ISG\", chambered for 5.45x39mm."
ITEM.longdesc = "A custom model developed on the basis of the AK-74U by the Las Vegas-based American company Rifle Dynamics. It is one of the most high-tech weapons in the Zone and is built with an unprecedented level of precision and care and is often used by ISG special units."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74u_isg.mdl"

ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.250
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74u_isg"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(2.0013, -223.49993, -0.07449),
	ang = Angle(0, 90, 0),
	fov = 9.315,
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
						["Model"] = "models/cotz/gamma/world/w_ak74u_isg.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.836, -5.004, -4.715),
						["UniqueID"] = "2056902544",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_isg",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4536090606",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74u_isg@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3225748876",
	},
},
}
