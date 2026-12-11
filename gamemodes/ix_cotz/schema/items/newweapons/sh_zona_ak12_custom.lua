ITEM.name = "AK-12 Monolith"
ITEM.description = "AK-12 Monolith, chambered for 5.45x39MM."
ITEM.longdesc = "A rare stuff. Modified version of AK-12 2012. Mainly used by the Monolithh fuction. Has several modes of firing: automatic, single and, three rounds."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/gamma/world/w_ak12_custom.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.1
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_gamma_ak12_custom"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.69447, -203.80228, -0.58691),
	ang = Angle(0, 90, 0),
	fov = 12.022,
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
						["Model"] = "models/cotz/gamma/world/w_ak12_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.553, -5.300, -4.589),
						["UniqueID"] = "5048226337",
						["Bone"] = "spine 2",
						["Name"] = "ak12_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1493908063",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_custom@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2260273213",
	},
},
}
