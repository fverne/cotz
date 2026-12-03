ITEM.name = "CZ-75"
ITEM.description = "CZ-75, chambered for 9x19mm."
ITEM.longdesc = "Developed by the Koucky brothers, this semi-automatic pistol was intended for the export market. The CZ-75 accumulated the best features from many preceding designs with the resulting pistol being aesthetically attractive, comfortable, accurate and reliable in operation."
ITEM.category = "GAMMA Weapons (9x19mm)"

ITEM.model = "models/cotz/gamma/world/w_cz75.mdl"

ITEM.price = 3600
ITEM.width = 2
ITEM.height = 1
ITEM.unloadedweight = 1.12
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_gamma_cz75"
ITEM.weaponCategory = "secondary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.88436, -223.857, 0.64155),
	ang = Angle(0, 90, 0),
	fov = 2.854,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_cz75.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.006, 5.413, 2.331),
						["UniqueID"] = "1784956664",
						["Bone"] = "pelvis",
						["Name"] = "cz75",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4270640774",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_cz75@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3493270756",
	},
},
}
