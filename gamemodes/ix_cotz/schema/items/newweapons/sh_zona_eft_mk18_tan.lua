ITEM.name = "MK-18 AR-15 \"TAN\""
ITEM.description = "MK-18 AR-15 \"TAN\", chambered for 5.56x45MM."
ITEM.longdesc = "An AR-15–style rifle is a lightweight semi-automatic rifle based on or similar to the Colt AR-15 design. The Colt model removed the selective fire feature of its predecessor, the original ArmaLite AR-15, itself a scaled-down derivative of the AR-10 design by Eugene Stoner. It is closely related to the military M16 rifle."
ITEM.category = "ZONA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/zona/eft_mk18_tan/w_eft_mk18_tan.mdl"

ITEM.price = 23100
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 5
ITEM.bulletweight = 0.01133

ITEM.class = "cw_cotz_zona_eft_mk18_tan"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(14.74923, -205.1687, -1.13233),
	ang = Angle(0, 90, 0),
	fov = 10.686,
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
						["Model"] = "models/cotz/zona/eft_mk18_tan/w_eft_mk18_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(19.611, -3.863, -4.382),
						["UniqueID"] = "4967963550",
						["Bone"] = "spine 2",
						["Name"] = "eft_mk18_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1012134880",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_mk18_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2456957314",
	},
},
}
