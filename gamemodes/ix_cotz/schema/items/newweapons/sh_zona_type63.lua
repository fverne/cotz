ITEM.name = "Type 63"
ITEM.description = "Type 63, chambered for 7.62x39MM."
ITEM.longdesc = "A fully-automatic, rotating bolt assault rifle bearing a striking resemblance to the Soviet-made SKS. The Type 63 was intended to replace the Type 56 semi-automatic carbine in Chinese service when military infantry needed a compromise between firepower and long range accuracy."
ITEM.category = "ZONA Weapons (7.62x39mm)"

ITEM.model = "models/cotz/zona/type63/w_type63.mdl"

ITEM.price = 17800
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.864
ITEM.bulletweight = 0.016

ITEM.class = "cw_cotz_zona_type63"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.18861, -205.18669, -4.38504),
	ang = Angle(0, 90, 0),
	fov = 11.266,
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
						["Model"] = "models/cotz/zona/type63/w_type63.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.401, -3.89, -7.456),
						["UniqueID"] = "4343096635",
						["Bone"] = "spine 2",
						["Name"] = "type63",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1729342789",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_type63@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3098638119",
	},
},
}
