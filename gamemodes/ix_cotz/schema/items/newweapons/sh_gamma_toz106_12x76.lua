ITEM.name = "TOZ-106 (12x76mm)"
ITEM.description = "TOZ-106 converted to fire 12x76mm ammunition."
ITEM.longdesc = "The conversion takes 12x76mm ammunition. Check the chambering before loading rounds intended for a standard TOZ-106."
ITEM.category = "GAMMA Weapons (12 Gauge)"

ITEM.model = "models/cotz/zona/toz106/w_toz106.mdl"

ITEM.price = 4000
ITEM.width = 4
ITEM.height = 1
ITEM.unloadedweight = 2.6
ITEM.bulletweight = 0.045

ITEM.class = "cw_cotz_gamma_toz106_12x76"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = true
ITEM.validAttachments = {"cw_anomaly_mosin"}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(4.13082, -204.92821, -0.72371),
	ang = Angle(0, 90, 0),
	fov = 10.727,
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
						["Model"] = "models/cotz/zona/toz106/w_toz106.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.016, -4.233, -5.141),
						["UniqueID"] = "1768291616",
						["Bone"] = "spine 2",
						["Name"] = "toz106",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "4253750622",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_toz106_12x76@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3543715644",
	},
},
}
