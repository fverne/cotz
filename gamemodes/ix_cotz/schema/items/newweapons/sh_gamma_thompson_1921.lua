ITEM.name = "Thompson Model 1921"
ITEM.description = "Thompson Model 1921, chambered for .45 ACP."
ITEM.longdesc = "A heavy steel Thompson with a wooden stock and a straight sighting line."
ITEM.category = "GAMMA Weapons (.45 ACP)"

ITEM.model = "models/cotz/gamma/world/thompson_1921.mdl"

ITEM.price = 18000
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 6.1
ITEM.bulletweight = 0.020714286

ITEM.class = "cw_cotz_gamma_thompson_1921"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.74838, -242.69025, 0.47553),
	ang = Angle(0, 90, 0),
	fov = 8.923,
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
						["Model"] = "models/cotz/gamma/world/thompson_1921.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.54, -5.38, -3.779),
						["UniqueID"] = "3260609537",
						["Bone"] = "spine 2",
						["Name"] = "thompson_1921",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2787122303",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_thompson_1921@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2022041117",
	},
},
}
