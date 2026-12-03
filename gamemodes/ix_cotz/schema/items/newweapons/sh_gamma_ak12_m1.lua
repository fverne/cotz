ITEM.name = "AK-12"
ITEM.description = "AK-12, chambered for 5.45x39mm."
ITEM.longdesc = "The standard service assault rifle of the Russian army, designed to replace older AK-74M and AK-100 series rifles. This model is the pinnacle of AK system development, different from the previous generations by its elaborate ergonomics, all-day usability and increased accuracy and precision. Capable of a hyperburst fire mode."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/ak12_m1.mdl"

ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.200
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak12_m1"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.76687, -121.99974, 0.6563),
	ang = Angle(0, 90, 0),
	fov = 18.487,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/ak12_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.519, -4.451, -3.092),
						["UniqueID"] = "1258993290",
						["Bone"] = "spine 2",
						["Name"] = "ak12_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4813971188",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4040533142",
	},
},
}
