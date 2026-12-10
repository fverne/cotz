ITEM.name = "Zenitco AK-103 Bullpup Custom"
ITEM.description = "Zenitco AK-103 Bullpup Custom, chambered for 9x39MM."
ITEM.longdesc = "This is a AK-103 that has been modified with a Zenitco bullpup conversion kit. It has also been further modified to take 9x39 subsonic ammo. The compact size combined with the hard hitting, silent ammo make this a great weapon for covert urban combat."
ITEM.category = "ZONA Weapons (9x39mm)"

ITEM.model = "models/cotz/zona/ak103_bp/w_ak103_bp.mdl"

ITEM.price = 39500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.6
ITEM.bulletweight = 0.02467

ITEM.class = "cw_cotz_zona_ak103_bp"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.93353, -207.53705, -5.32367),
	ang = Angle(0, 90, 0),
	fov = 7.719,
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
						["Model"] = "models/cotz/zona/ak103_bp/w_ak103_bp.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.275, -1.666, -9.348),
						["UniqueID"] = "2498694583",
						["Bone"] = "spine 2",
						["Name"] = "ak103_bp",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4043965897",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_ak103_bp@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4808523691",
	},
},
}
