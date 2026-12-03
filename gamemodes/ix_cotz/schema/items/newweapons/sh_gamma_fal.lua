ITEM.name = "FN FAL"
ITEM.description = "FN FAL, chambered for 7.62x51mm."
ITEM.longdesc = "One of the most widely used, recognized and popular automatic rifles in history, the FN FAL has seen use by more than 90 countries. Because of its prevalence and widespread usage among the military of many NATO and first world countries during the Cold War, it was given the title \"The right arm of the Free World\"."
ITEM.category = "GAMMA Weapons (7.62x51mm)"

ITEM.model = "models/cotz/gamma/world/w_fal.mdl"

ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2
ITEM.unloadedweight = 4.45
ITEM.bulletweight = 0.025333333

ITEM.class = "cw_cotz_gamma_fal"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.93727, -290.92473, 2.84184),
	ang = Angle(0, 90, 0),
	fov = 9.427,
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
						["Model"] = "models/cotz/gamma/world/w_fal.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.431, -5.983, -1.25),
						["UniqueID"] = "3120898579",
						["Bone"] = "spine 2",
						["Name"] = "fal",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3454790253",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fal@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4292491279",
	},
},
}
