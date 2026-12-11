ITEM.name = "SVT-40 (modern)"
ITEM.description = "SVT-40 (modern), chambered for 7.62x54MMR."
ITEM.longdesc = "The SVT-40 is a surplus semi-automatic rifle chambered in the 7.62x54mmR round. It saw widespread use in the Red Army and Wehrmacht during WWII."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/svt40_modern/w_svt40_modern.mdl"

ITEM.price = 76000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_svt40_modern"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.24038, -205.24166, -3.78744),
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
						["Model"] = "models/cotz/zona/svt40_modern/w_svt40_modern.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.386, -3.823, -6.858),
						["UniqueID"] = "3711564547",
						["Bone"] = "spine 2",
						["Name"] = "svt40_modern",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2302612349",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_svt40_modern@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1466224927",
	},
},
}
