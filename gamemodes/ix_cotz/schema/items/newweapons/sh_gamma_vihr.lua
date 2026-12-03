ITEM.name = "SR-3M Vikhr"
ITEM.description = "SR-3M Vikhr, chambered for 9x39mm."
ITEM.longdesc = "A very short 9x39mm rifle with a folding stock and no built-in suppressor."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_vihr.mdl"

ITEM.price = 45000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 2.0
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vihr"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.69374, -194.09714, -0.51606),
	ang = Angle(0, 90, 0),
	fov = 8.694,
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
						["Model"] = "models/cotz/gamma/world/w_vihr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.575, -4.639, -5.195),
						["UniqueID"] = "3007622269",
						["Bone"] = "spine 2",
						["Name"] = "vihr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3610076163",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vihr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4455898721",
	},
},
}
