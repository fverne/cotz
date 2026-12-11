ITEM.name = "AKS-74U"
ITEM.description = "AKS-74U, chambered for 5.45x39mm."
ITEM.longdesc = "The AKS-74U bridges the gap between a submachine gun and an assault rifle.\nIt was intended for use mainly with special forces, airborne infantry, rear-echelon support units and armored vehicle crews.\nIt is still used in these roles, but has been augmented by various submachine guns, and the AK-105.\nIt is a popular rifle with stalkers due to its reduced weight and slim profile allowing you to carry it with ease."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74u_n1.mdl"

ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.48
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74u_n1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.34619, -292.29982, 0.64738),
	ang = Angle(0, 90, 0),
	fov = 6.562,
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
						["Model"] = "models/cotz/gamma/world/w_ak74u_n1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.095, -5.167, -3.844),
						["UniqueID"] = "2088584515",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_n1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3899903293",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74u_n1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5206316895",
	},
},
}
