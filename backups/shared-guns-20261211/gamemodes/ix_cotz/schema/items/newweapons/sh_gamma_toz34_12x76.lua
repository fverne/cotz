ITEM.name = "TOZ-34 (12x76mm)"
ITEM.description = "TOZ-34 converted to fire 12x76mm ammunition."
ITEM.longdesc = "The conversion takes 12x76mm ammunition. Check the chambering before loading rounds intended for a standard TOZ-34."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/gamma/world/w_toz34.mdl"

ITEM.price = 7500
ITEM.width = 6
ITEM.height = 1
ITEM.unloadedweight = 3.3
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz34_12x76"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(9.37452, -224.26757, -1.20605),
	ang = Angle(0, 90, 0),
	fov = 11.131,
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
						["Model"] = "models/cotz/gamma/world/w_toz34.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.272, -5.687, -4.886),
						["UniqueID"] = "492498210",
						["Bone"] = "spine 2",
						["Name"] = "toz34",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3117517959",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz34_12x76@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4216786346",
	},
},
}
