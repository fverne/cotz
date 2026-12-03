ITEM.name = "AKS-74U \"Tactician\" (5.56x45mm)"
ITEM.description = "AKS-74U \"Tactician\" converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AKS-74U \"Tactician\"."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74u_tac.mdl"

ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.15
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74u_tac_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.16952, -203.92467, -0.63354),
	ang = Angle(0, 90, 0),
	fov = 8.617,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_ak74u_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.039, -5.286, -4.781),
						["UniqueID"] = "2435821716",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1479936296",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74u_tac_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1768941536",
	},
},
}
