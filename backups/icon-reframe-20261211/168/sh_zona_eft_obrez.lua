ITEM.name = "Obrez Mosin"
ITEM.description = "Obrez Mosin, chambered for 7.62x54MMR."
ITEM.longdesc = "Mosin–Nagant M91/30 PU is a sniper variant of the famous russian rifle, which was commonly in use by russian snipers during WW2."
ITEM.category = "ZONA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/eft_obrez/w_eft_obrez.mdl"

ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1
ITEM.unloadedweight = 2
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_zona_eft_obrez"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(16.91356, -204.92081, 1.22343),
	ang = Angle(0, 90, 0),
	fov = 7.806,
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
						["Model"] = "models/cotz/zona/eft_obrez/w_eft_obrez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.504, -4.036, -1.798),
						["UniqueID"] = "2026959190",
						["Bone"] = "spine 2",
						["Name"] = "eft_obrez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4507314472",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_obrez@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3271416650",
	},
},
}
