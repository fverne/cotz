ITEM.name = "M4A1 ADAR 300 BLK"
ITEM.description = "M4A1 ADAR 300 BLK, chambered for 5.56x45MM."
ITEM.longdesc = "A bare-bones M4 variant featuring a wooden skeleton stock and a ventilated barrel shroud. This one has been converted to shoot the 300 ACC round which is a much slower but heavy hitting round then the 5.56."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_m4_adar/w_eft_m4_adar.mdl"

ITEM.price = 24900
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 2.75
ITEM.bulletweight = 0.0185

ITEM.class = "cw_cotz_zona_eft_m4_adar"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.94989, -205.05864, -0.45633),
	ang = Angle(0, 90, 0),
	fov = 7.803,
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
						["Model"] = "models/cotz/zona/eft_m4_adar/w_eft_m4_adar.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.799, -4.087, -4.788),
						["UniqueID"] = "1153126454",
						["Bone"] = "spine 2",
						["Name"] = "eft_m4_adar",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4843817032",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_m4_adar@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4010834474",
	},
},
}
