ITEM.name = "Kalashnikov AKS-74U Tactical"
ITEM.description = "Kalashnikov AKS-74U Tactical, chambered for 5.45x39MM."
ITEM.longdesc = "AKS-74U (Avtomat Kalashnikov Sladnoy 74 Ukorochenny - \"Kalashnikov's Shortened Automatic rifle 74 with a foldable stock\") is a shortened version of the AKS-74 assault rifle, developed in the early 80s for combat vehicle crews and airborned troops, also became very popular with law enforcement and special forces for its compact size."
ITEM.category = "ZONA Weapons (5.45x39mm)"

ITEM.model = "models/cotz/zona/eft_ak74u/w_eft_ak74u.mdl"

ITEM.price = 12750
ITEM.width = 4
ITEM.height = 2
ITEM.unloadedweight = 3
ITEM.bulletweight = 0.01067

ITEM.class = "cw_cotz_zona_eft_ak74u"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(3.09644, -204.98354, -1.24511),
	ang = Angle(0, 90, 0),
	fov = 10.189,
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
						["Model"] = "models/cotz/zona/eft_ak74u/w_eft_ak74u.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.045, -4.202, -5.775),
						["UniqueID"] = "2754587747",
						["Bone"] = "spine 2",
						["Name"] = "eft_ak74u",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3226100765",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_ak74u@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4535918207",
	},
},
}
