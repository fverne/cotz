ITEM.name = "АК-12 (2016)"
ITEM.description = "АК-12 (2016), chambered for 5.45x39MM."
ITEM.longdesc = "The standard service assault rifle of the Russian army, designed to replace older AK-74M and AK-100 series rifles. This model is the pinnacle of AK system development, different from the previous generations by its elaborate ergonomics, all-day usability and increased accuracy and precision. Capable of a hyperburst fire mode."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/ak12_m1/w_ak12_m1.mdl"

ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.2
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_ak12_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.82691, -205.3544, -1.18952),
	ang = Angle(0, 90, 0),
	fov = 9.704,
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
						["Model"] = "models/cotz/zona/ak12_m1/w_ak12_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.724, -3.742, -4.986),
						["UniqueID"] = "3584988181",
						["Bone"] = "spine 2",
						["Name"] = "ak12_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2982378603",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak12_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1541522953",
	},
},
}
