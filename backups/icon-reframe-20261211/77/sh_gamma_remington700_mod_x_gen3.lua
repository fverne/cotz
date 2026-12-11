ITEM.name = "Remington 700 \"MOD X Gen.3\""
ITEM.description = "Remington 700 \"MOD X Gen.3\", chambered for 7.62x51mm."
ITEM.longdesc = "The Remington Model 700 is a series of bolt-action centerfire rifles manufactured by Remington Arms since 1962. It is a development of the Remington 721 and 722 series of rifles, which were introduced in 1948. This model has been extensively modified."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_remington700_mod_x_gen3.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.700
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_remington700_mod_x_gen3"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.07969, -204.31952, 3.02874),
	ang = Angle(0, 90, 0),
	fov = 10.860,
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
						["Model"] = "models/cotz/gamma/world/w_remington700_mod_x_gen3.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.533, -4.717, -0.964),
						["UniqueID"] = "1195395258",
						["Bone"] = "spine 2",
						["Name"] = "remington700_mod_x_gen3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4885893316",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_remington700_mod_x_gen3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3985314470",
	},
},
}
