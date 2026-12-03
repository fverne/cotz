ITEM.name = "MP5K (9x18mm)"
ITEM.description = "MP5K converted to fire 9x18mm ammunition."
ITEM.longdesc = "The conversion takes 9x18mm ammunition. Check the chambering before loading rounds intended for a standard MP5K."
ITEM.category = "GAMMA Weapons (9x18mm)"

ITEM.model = "models/cotz/gamma/world/w_mp5_kurtz.mdl"

ITEM.price = 9500
ITEM.width = 2
ITEM.height = 2
ITEM.unloadedweight = 2.7
ITEM.bulletweight = 0.010666667

ITEM.class = "cw_cotz_gamma_mp5_kurtz_9x18"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(0.77168, -264.26607, 1.3459),
	ang = Angle(0, 90, 0),
	fov = 3.723,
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
						["Model"] = "models/cotz/gamma/world/w_mp5_kurtz.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(8.836, -5.778, -2.287),
						["UniqueID"] = "3870662045",
						["Bone"] = "spine 2",
						["Name"] = "mp5_kurtz",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "993970577",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5_kurtz_9x18@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "20258343",
	},
},
}
