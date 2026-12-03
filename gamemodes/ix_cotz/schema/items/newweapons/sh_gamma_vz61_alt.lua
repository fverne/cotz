ITEM.name = "Skorpion vz.68 (Alternate)"
ITEM.description = "Skorpion vz.68 (Alternate), chambered for 7.62x25mm."
ITEM.longdesc = "Developed for use with security forces and adopted by the Czechoslovak Army as a personal sidearm for lower-ranking army staff, the vz.68 is a heavier version of the vz.61 chambered in the larger 9x19mm cartridge. As this model never went into mass production, they are considered a unique addition for any collector."
ITEM.category = "GAMMA Weapons (7.62x25mm)"

ITEM.model = "models/cotz/gamma/world/w_vz61_alt.mdl"

ITEM.price = 6200
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 1.44
ITEM.bulletweight = 0.010625

ITEM.class = "cw_cotz_gamma_vz61_alt"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.01646, -242.92125, 1.84822),
	ang = Angle(0, 90, 0),
	fov = 4.052,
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
						["Model"] = "models/cotz/gamma/world/w_vz61_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.623, -5.177, -2.467),
						["UniqueID"] = "1711239527",
						["Bone"] = "spine 2",
						["Name"] = "vz61_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4328171801",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_vz61_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3419167611",
	},
},
}
