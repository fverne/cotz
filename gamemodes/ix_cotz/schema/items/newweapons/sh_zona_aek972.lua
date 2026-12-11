ITEM.name = "AEK-972"
ITEM.description = "AEK-972, chambered for 5.56x45MM."
ITEM.longdesc = "The AEK-972 is a 5.56x45mm version of the AEK-971. It is compatible with the various magazines of the AK-100 rifle family such as the AK-101, AK-102 carbine and AK-108. Its purpose of being an export for Western Countries came short in The Zone, for some expensive black markets were able to acquire this variant and sell it around."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/aek972/w_aek972.mdl"

ITEM.price = 29000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_aek972"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(-8.88532, -205.58397, -3.83841),
	ang = Angle(0, 90, 0),
	fov = 11.599,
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
						["Model"] = "models/cotz/zona/aek972/w_aek972.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-3.582, -3.808, -9.685),
						["UniqueID"] = "4605107852",
						["Bone"] = "spine 2",
						["Name"] = "aek972",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1987426034",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_aek972@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2823777424",
	},
},
}
