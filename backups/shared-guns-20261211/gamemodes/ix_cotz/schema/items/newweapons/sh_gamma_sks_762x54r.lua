ITEM.name = "SKS (7.62x54mmR)"
ITEM.description = "SKS converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard SKS."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_sks.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.95
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_sks_762x54r"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.97833, -158.24977, 0.99823),
	ang = Angle(0, 90, 0),
	fov = 15.890,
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
						["Model"] = "models/cotz/gamma/world/w_sks.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.709, -5.043, -2.727),
						["UniqueID"] = "1303862196",
						["Bone"] = "spine 2",
						["Name"] = "sks",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "448630809",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "885720958",
	},
},
}
