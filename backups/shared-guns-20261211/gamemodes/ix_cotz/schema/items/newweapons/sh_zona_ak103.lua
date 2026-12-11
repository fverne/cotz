ITEM.name = "AK-103"
ITEM.description = "AK-103, chambered for 7.62x39MM."
ITEM.longdesc = "The AK-103 is an AK-100 derivative of the AK-74M chambered for the 7.62x39mm round. The rifle is designed with modern and composite materials to significantly reduce weight and improve accuracy."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/ak103/w_ak103.mdl"

ITEM.price = 25150
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_ak103"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-10.16102, -206.10284, -3.62792),
	ang = Angle(0, 90, 0),
	fov = 10.850,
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
						["Model"] = "models/cotz/zona/ak103/w_ak103.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-4.879, -3.302, -9.627),
						["UniqueID"] = "2896375402",
						["Bone"] = "spine 2",
						["Name"] = "ak103",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3637372436",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak103@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4411890806",
	},
},
}
