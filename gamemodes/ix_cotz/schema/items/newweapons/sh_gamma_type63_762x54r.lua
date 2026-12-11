ITEM.name = "Type 63 (7.62x54mmR)"
ITEM.description = "Type 63 converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard Type 63."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/zona/type63/w_type63.mdl"

ITEM.price = 17800
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 4.064
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_type63_762x54r"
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
				["Arguments"] = "cw_cotz_gamma_type63_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3098638119",
	},
},
}
