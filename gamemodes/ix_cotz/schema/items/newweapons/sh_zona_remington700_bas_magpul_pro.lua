ITEM.name = "Remington 700 Magpul PRO"
ITEM.description = "Remington 700 Magpul PRO, chambered for 7.62x51MM."
ITEM.longdesc = "The Remington Model 700 is a series of bolt-action centerfire rifles manufactured by Remington Arms since 1962. This model has Magpul PRO 700 chassis and additional Trijicon RMR Red Dot Sight installed on it."
ITEM.category = "ZONA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/zona/remington700_bas_magpul_pro/w_remington700_bas_magpul_pro.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.75
ITEM.bulletweight = 0.02533

ITEM.class = "cw_cotz_zona_remington700_bas_magpul_pro"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.99592, -205.28618, 0.98478),
	ang = Angle(0, 90, 0),
	fov = 15.218,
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
						["Model"] = "models/cotz/zona/remington700_bas_magpul_pro/w_remington700_bas_magpul_pro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.664, -3.792, -3.025),
						["UniqueID"] = "3176608746",
						["Bone"] = "spine 2",
						["Name"] = "remington700_bas_magpul_pro",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2837568404",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_remington700_bas_magpul_pro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2005150198",
	},
},
}
