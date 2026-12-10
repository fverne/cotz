ITEM.name = "SVT-40"
ITEM.description = "SVT-40, chambered for 7.62x54MMR."
ITEM.longdesc = "The SVT-40 is a surplus semi-automatic rifle chambered in the 7.62x54mmR round. It saw widespread use in the Red Army and Wehrmacht during WWII."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svt40/w_svt40.mdl"

ITEM.price = 76000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svt40"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.23862, -205.24156, -3.78678),
	ang = Angle(0, 90, 0),
	fov = 14.535,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/svt40/w_svt40.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.384, -3.823, -6.857),
						["UniqueID"] = "2952792855",
						["Bone"] = "spine 2",
						["Name"] = "svt40",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3556311913",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svt40@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4459282699",
	},
},
}
