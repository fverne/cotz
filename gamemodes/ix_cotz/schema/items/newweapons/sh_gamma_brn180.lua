ITEM.name = "BRN-180"
ITEM.description = "BRN-180, chambered for 7.62x39mm."
ITEM.longdesc = "A piston-driven upper keeps the rifle's buffer tube free, so the stock folds without blocking the action."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_brn180.mdl"

ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 2.600
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_brn180"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.61181, -270.76027, 1.73321),
	ang = Angle(0, 90, 0),
	fov = 7.581,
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
						["Model"] = "models/cotz/gamma/world/w_brn180.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.238, -5.023, -2.739),
						["UniqueID"] = "5136689701",
						["Bone"] = "spine 2",
						["Name"] = "brn180",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1447453275",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_brn180@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2288033849",
	},
},
}
