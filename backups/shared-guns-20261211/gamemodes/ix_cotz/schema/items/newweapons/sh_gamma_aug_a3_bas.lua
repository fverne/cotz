ITEM.name = "Steyr AUG A3 (BAS)"
ITEM.description = "Steyr AUG A3 (BAS), chambered for 5.56x45mm."
ITEM.longdesc = "The AUG (Armee-Universal-Gewehr) is the standard small arm of many Armed Forces and Special Units all over the world since 1977. It is famous for its modular concept 'Bullpup' design making it a short, well-balanced rifle with high accuracy and reliability. The A3 variant is fitted with four Picatinny slats."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_aug_a3_bas.mdl"

ITEM.price = 33000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.90
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_aug_a3_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.11989, -226.17941, 1.04574),
	ang = Angle(0, 90, 0),
	fov = 8.922,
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
						["Model"] = "models/cotz/gamma/world/w_aug_a3_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(4.912, -5.787, -4.345),
						["UniqueID"] = "3547701216",
						["Bone"] = "spine 2",
						["Name"] = "aug_a3_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3078387614",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_aug_a3_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1764404732",
	},
},
}
