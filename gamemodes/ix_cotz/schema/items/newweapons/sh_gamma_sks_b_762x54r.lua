ITEM.name = "SKS (B) (7.62x54mmR)"
ITEM.description = "SKS (B) converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard SKS (B)."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_sks_b.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.95
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_sks_b_762x54r"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.33425, -153.63973, 0.8742),
	ang = Angle(0, 90, 0),
	fov = 16.356,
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
						["Model"] = "models/cotz/gamma/world/w_sks_b.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.073, -5.055, -2.824),
						["UniqueID"] = "3959763008",
						["Bone"] = "spine 2",
						["Name"] = "sks_b",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1915637292",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_b_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2582549209",
	},
},
}
