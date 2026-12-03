ITEM.name = "Type 63 (7.62x54mmR)"
ITEM.description = "Type 63 converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard Type 63."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_type63.mdl"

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
	pos = Vector(7.66164, -186.37688, -0.32351),
	ang = Angle(0, 90, 0),
	fov = 13.029,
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
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_type63.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.493, -4.925, -4.144),
						["UniqueID"] = "2223132752",
						["Bone"] = "spine 2",
						["Name"] = "type63",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2659103517",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_type63_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3147783558",
	},
},
}
