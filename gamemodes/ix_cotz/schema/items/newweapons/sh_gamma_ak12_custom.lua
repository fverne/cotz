ITEM.name = "AK-12 \"Monolith\""
ITEM.description = "AK-12 \"Monolith\", chambered for 5.45x39mm."
ITEM.longdesc = "The standard service assault rifle of the Russian army, designed to replace older AK-74M and AK-100 series rifles. This model is the pinnacle of AK system development, different from the previous generations by its elaborate ergonomics, all-day usability and increased accuracy and precision. Capable of a hyperburst fire mode. This model is rarely encountered and is often found in the hands of the Monolith. It features an extended magazine and vertical foregrip for increased stability."
ITEM.category = "GAMMA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak12_custom.mdl"

ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.100
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_ak12_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(11.19386, -278.45386, 1.62064),
	ang = Angle(0, 90, 0),
	fov = 10.752,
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
						["Model"] = "models/cotz/gamma/world/w_ak12_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.555, -5.31, -4.589),
						["UniqueID"] = "1726110896",
						["Bone"] = "spine 2",
						["Name"] = "ak12_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4346852558",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3433918124",
	},
},
}
