ITEM.name = "M4A1 LVOA-C"
ITEM.description = "M4A1 LVOA-C, chambered for 5.56x45MM."
ITEM.longdesc = "A standard M4A1 fitted with an LVOA-C free-floating handguard and an extended barrel, a balanced carbine pushed toward precision. The long barrel increases muzzle velocity and effective range while the LVOA-C rail preserves quick handling and attachment versatility."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_m4_lvoa/w_eft_m4_lvoa.mdl"

ITEM.price = 17000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.57
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_m4_lvoa"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.87623, -204.71579, -1.29945),
	ang = Angle(0, 90, 0),
	fov = 8.731,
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
						["Model"] = "models/cotz/zona/eft_m4_lvoa/w_eft_m4_lvoa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.829, -4.46, -5.737),
						["UniqueID"] = "2028977424",
						["Bone"] = "spine 2",
						["Name"] = "eft_m4_lvoa",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4513748334",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m4_lvoa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3265040140",
	},
},
}
