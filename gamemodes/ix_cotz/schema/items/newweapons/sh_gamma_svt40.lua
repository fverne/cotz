ITEM.name = "SVT-40"
ITEM.description = "SVT-40, chambered for 7.62x54mmR."
ITEM.longdesc = "A semi-automatic rifle that saw widespread service during and after World War II. Originally intended to be the Soviet Army's new service rifle, its production was disrupted by the German invasion in 1941, resulting in a change back to the Mosin-Nagant for the duration of World War II. After the war, the Soviet Union adopted new rifles, such as the SKS and AK-47."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_svt40.mdl"

ITEM.price = 33000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_svt40"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(12.94788, -235.24414, 0.86866),
	ang = Angle(0, 90, 0),
	fov = 12.353,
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
						["Model"] = "models/cotz/gamma/world/w_svt40.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(17.607, -4.521, -2.578),
						["UniqueID"] = "1351676650",
						["Bone"] = "spine 2",
						["Name"] = "svt40",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5174205076",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_svt40@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3929925878",
	},
},
}
