ITEM.name = "AK-103"
ITEM.description = "AK-103, chambered for 7.62x39mm."
ITEM.longdesc = "The AK-103 is an AK-100 derivative of the AK-74M chambered for the 7.62x39mm round. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy."
ITEM.category = "GAMMA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak103_camo.mdl"

ITEM.price = 21000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_gamma_ak103_camo"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.41786, -238.88958, 0.5446),
	ang = Angle(0, 90, 0),
	fov = 9.872,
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
						["Model"] = "models/cotz/gamma/world/w_ak103_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.152, -5.04, -3.5),
						["UniqueID"] = "5271677552",
						["Bone"] = "spine 2",
						["Name"] = "ak103_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1312989710",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak103_camo@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2154061932",
	},
},
}
