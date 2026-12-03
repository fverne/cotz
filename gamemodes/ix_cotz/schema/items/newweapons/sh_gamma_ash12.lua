ITEM.name = "ShAK-12"
ITEM.description = "ShAK-12, chambered for 12.7x55mm."
ITEM.longdesc = "A dedicated CQB/Urban Operations rifle, developed by request of the Russian FSB for special units that operate in urban environments against heavily armed and organized targets that need to be killed in one shot. Therefore, the ShAK-12 is designed with extreme short-range stopping power in mind."
ITEM.category = "GAMMA Weapons (12.7x55mm)"

ITEM.model = "models/cotz/gamma/world/ash12.mdl"

ITEM.price = 48000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.044

ITEM.class = "cw_cotz_gamma_ash12"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.09267, -241.5899, 1.55872),
	ang = Angle(0, 90, 0),
	fov = 8.147,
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
						["Model"] = "models/cotz/gamma/world/ash12.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.809, -5.399, -2.821),
						["UniqueID"] = "3446209164",
						["Bone"] = "spine 2",
						["Name"] = "ash12",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3113226994",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ash12@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1731580048",
	},
},
}
