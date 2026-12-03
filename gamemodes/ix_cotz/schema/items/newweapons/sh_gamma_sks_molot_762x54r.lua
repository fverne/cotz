ITEM.name = "SKS Molot (7.62x54mmR)"
ITEM.description = "SKS Molot converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard SKS Molot."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_sks_molot.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.8
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_sks_molot_762x54r"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.6235, -201.29464, 0.54052),
	ang = Angle(0, 90, 0),
	fov = 11.067,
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
						["Model"] = "models/cotz/gamma/world/w_sks_molot.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.389, -5.059, -3.209),
						["UniqueID"] = "1935097122",
						["Bone"] = "spine 2",
						["Name"] = "sks",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3913072813",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_molot_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4276452359",
	},
},
}
