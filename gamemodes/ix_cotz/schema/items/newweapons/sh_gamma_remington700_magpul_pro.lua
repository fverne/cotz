ITEM.name = "Remington 700 \"Magpul PRO\""
ITEM.description = "Remington 700 \"Magpul PRO\", chambered for 7.62x51mm."
ITEM.longdesc = "The Remington Model 700 is a series of bolt-action centerfire rifles manufactured by Remington Arms since 1962. It is a development of the Remington 721 and 722 series of rifles, which were introduced in 1948. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_remington700_magpul_pro.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.750
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_remington700_magpul_pro"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.78295, -204.27533, 2.8247),
	ang = Angle(0, 90, 0),
	fov = 10.407,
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
						["Model"] = "models/cotz/gamma/world/w_remington700_magpul_pro.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.267, -4.781, -1.309),
						["UniqueID"] = "2938592626",
						["Bone"] = "spine 2",
						["Name"] = "remington700_magpul_pro",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3679630604",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington700_magpul_pro@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4386484078",
	},
},
}
