ITEM.name = "AK-12 M1 (2-round burst)"
ITEM.description = "AK-12, chambered for 5.45x39mm."
ITEM.longdesc = "The standard service assault rifle of the Russian army, designed to replace older AK-74M and AK-100 series rifles. This model is the pinnacle of AK system development, different from the previous generations by its elaborate ergonomics, all-day usability and increased accuracy and precision. Capable of a hyperburst fire mode."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak12_m1.mdl"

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
	pos = Vector(10.7525, -149.63169, 0.80495),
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_ak12_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.514, -4.748, -3.061),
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
