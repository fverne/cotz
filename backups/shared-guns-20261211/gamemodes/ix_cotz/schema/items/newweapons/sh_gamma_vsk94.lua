ITEM.name = "VSK-94"
ITEM.description = "VSK-94, chambered for 9x39mm."
ITEM.longdesc = "A skeleton stock and full-length suppressor extend the compact 9A-91-derived receiver at either end."
ITEM.category = "GAMMA Weapons (9x39mm)"

ITEM.model = "models/cotz/gamma/world/w_vsk94.mdl"

ITEM.price = 35500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 2.8
ITEM.bulletweight = 0.026428571

ITEM.class = "cw_cotz_gamma_vsk94"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.14193, -287.32101, 0.86674),
	ang = Angle(0, 90, 0),
	fov = 8.404,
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
						["Model"] = "models/cotz/gamma/world/w_vsk94.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(3.607, -4.859, -4.129),
						["UniqueID"] = "3679894926",
						["Bone"] = "spine 2",
						["Name"] = "vsk94",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2937804272",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vsk94@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1636405138",
	},
},
}
