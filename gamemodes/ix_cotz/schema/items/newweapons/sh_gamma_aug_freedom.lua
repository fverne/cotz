ITEM.name = "Steyr AUG A3 (9x19mm)"
ITEM.description = "Steyr AUG A3 9mm, chambered for 9x19mm."
ITEM.longdesc = "Chambered in 9x19mm Parabellum. Also known as the Steyr AUG Para. It comes with a different unique barrel, bolt and magazine, although a TMP magazine can fit with it. This weapon was made for, as the name would tell, Paratroopers. It is a reliable sub-machinegun, in bullpup format, which is why it's popular amongst Freedomers."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_aug_freedom.mdl"

ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.350
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_aug_freedom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-0.70081, -204.38137, 0.70605),
	ang = Angle(0, 90, 0),
	fov = 8.876,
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
						["Model"] = "models/cotz/gamma/world/w_aug_freedom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.062, -4.815, -4.241),
						["UniqueID"] = "2165075574",
						["Bone"] = "spine 2",
						["Name"] = "aug_freedom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3840255496",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aug_freedom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5280586858",
	},
},
}
