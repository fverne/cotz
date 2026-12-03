ITEM.name = "AKS-74U \"Tactician\""
ITEM.description = "AKS-74U \"Tactician\", chambered for 5.45x39mm."
ITEM.longdesc = "The AKS-74U bridges the tactical deployment gap between a submachine gun and an assault rifle and was intended as a compact but relatively powerful automatic alternative to the AKS-74. It is significantly lighter and more maneuverable in tight quarters while still boasting the reliability of a Kalashnikov. This model has been extensively modified, including but not limited to a vertical foregrip extended magazine and laser designator. It's performance is exceptional."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74u_tac.mdl"

ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3.00
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak74u_tac"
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_ak74u_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.062, -5.247, -5.136),
						["UniqueID"] = "3845948659",
						["Bone"] = "spine 2",
						["Name"] = "ak74u_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2167770253",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74u_tac@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1334793967",
	},
},
}
