ITEM.name = "Steyr AUG A3"
ITEM.description = "Steyr AUG A3, chambered for 5.56x45MM."
ITEM.longdesc = "The AUG (Armee-Universal-Gewehr) is the standard small arm of many Armed Forces and Special Units all over the world since 1977. It is famous for its modular concept 'Bullpup' design making it a short, well-balanced rifle with high accuracy and reliability. The A3 variant is fitted with four Picatinny slats."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/aug_a3_bas/w_aug_a3_bas.mdl"

ITEM.price = 33000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_aug_a3_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.71805, -204.56114, -0.32611),
	ang = Angle(0, 90, 0),
	fov = 9.802,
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
						["Model"] = "models/cotz/zona/aug_a3_bas/w_aug_a3_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.493, -4.574, -4.123),
						["UniqueID"] = "5227372171",
						["Bone"] = "spine 2",
						["Name"] = "aug_a3_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1398716149",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aug_a3_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2101898391",
	},
},
}
