ITEM.name = "Steyr AUG A3 Commando"
ITEM.description = "Steyr AUG A3 Commando, chambered for 5.56x45MM."
ITEM.longdesc = "Steyr AUG (Armee Universal Gewehr - Army Universal Rifle) is an Austrian 5.56x45mm NATO bullpup assault rifle, designed in the 1960s by Steyr-Daimler-Puch and now manufactured by Steyr Mannlicher GmbH & Co KG. The Steyr AUG A3 differs from the base model in the presence of four Picatinny slats: the top one is used for attaching sights, a grenade launcher or a vertical front handle can be attached to the bottom, and a laser pointer or other necessary additional equipment is attached to the side."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/aug_a3_custom_bas/w_aug_a3_custom_bas.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.5
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_aug_a3_custom_bas"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-1.78802, -204.313, 1.68141),
	ang = Angle(0, 90, 0),
	fov = 10.280,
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
						["Model"] = "models/cotz/zona/aug_a3_custom_bas/w_aug_a3_custom_bas.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(2.875, -4.878, -3.391),
						["UniqueID"] = "4614540398",
						["Bone"] = "spine 2",
						["Name"] = "aug_a3_custom_bas",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1994769424",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aug_a3_custom_bas@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2831122034",
	},
},
}
