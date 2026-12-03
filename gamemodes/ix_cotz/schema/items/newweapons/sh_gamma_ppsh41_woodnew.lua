ITEM.name = "PPSh-41 (WOODNEW)"
ITEM.description = "PPSh-41 (WOODNEW), chambered for 7.62x25mm."
ITEM.longdesc = "A selective-fire, open bolt, blowback submachine gun known for it's high rate of fire, the PPSh saw extensive combat use during World War II, becoming one of the most common infantry weapons of the Soviet Armed Forces with about six million manufactured, making it the most-produced submachine gun of the war. A PPSh with a drum magazine has become one of the symbols of the Soviet soldier on the Eastern Front of WWII Europe."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_ppsh41_rednew.mdl"
ITEM.skin = 1

ITEM.price = 4200
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 3.65
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_ppsh41_woodnew"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(6.21932, -214.4116, 1.20129),
	ang = Angle(0, 90, 0),
	fov = 9.101,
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
						["Model"] = "models/cotz/gamma/world/w_ppsh41_rednew.mdl",
						["Skin"] = 1,
						["ClassName"] = "model",
						["Position"] = Vector(10.887, -4.931, -2.982),
						["UniqueID"] = "2801542453",
						["Bone"] = "spine 2",
						["Name"] = "ppsh41_woodnew",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3270831435",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ppsh41_woodnew@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4509873961",
	},
},
}
