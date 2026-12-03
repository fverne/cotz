ITEM.name = "9A-91"
ITEM.description = "9A-91, chambered for 9x39mm."
ITEM.longdesc = "A compact rifle with a stamped receiver and an over-folding stock."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_wpn_9a91.mdl"

ITEM.price = 35000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 1.8
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_wpn_9a91"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.23784, -279.09967, 0.83753),
	ang = Angle(0, 90, 0),
	fov = 7.997,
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
						["Model"] = "models/cotz/gamma/world/w_wpn_9a91.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.511, -5.125, -4.053),
						["UniqueID"] = "2659724464",
						["Bone"] = "spine 2",
						["Name"] = "wpn_9a91",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3396396238",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_wpn_9a91@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4635958956",
	},
},
}
