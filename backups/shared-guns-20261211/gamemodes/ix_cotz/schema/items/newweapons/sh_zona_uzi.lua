ITEM.name = "IMI Uzi"
ITEM.description = "IMI Uzi, chambered for 9x19MM."
ITEM.longdesc = "The Uzi feeds through the pistol grip. Its open-bolt action and telescoping bolt fit inside a short stamped receiver."
ITEM.category = "ZONA Weapons (9x19mm)"

ITEM.model = "models/cotz/zona/uzi/w_uzi.mdl"

ITEM.price = 7500
ITEM.width = 3
ITEM.height = 2
ITEM.unloadedweight = 3.5
ITEM.bulletweight = 0.012

ITEM.class = "cw_cotz_zona_uzi"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(1.58038, -204.5317, -1.57916),
	ang = Angle(0, 90, 0),
	fov = 7.032,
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
						["Model"] = "models/cotz/zona/uzi/w_uzi.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.58, -4.68, -6.264),
						["UniqueID"] = "3793473162",
						["Bone"] = "spine 2",
						["Name"] = "uzi",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2253735668",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_uzi@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1483668630",
	},
},
}
