ITEM.name = "SKS Tactical (7.62x54mmR)"
ITEM.description = "SKS Tactical converted to fire 7.62x54mmR ammunition."
ITEM.longdesc = "The conversion takes 7.62x54mmR ammunition. Check the chambering before loading rounds intended for a standard SKS Tactical."
ITEM.category = "GAMMA Weapons (7.62x54mmR)"

ITEM.model = "models/cotz/gamma/world/w_sks_tac.mdl"

ITEM.price = 13500
ITEM.width = 5
ITEM.height = 1
ITEM.unloadedweight = 3.9
ITEM.bulletweight = 0.022

ITEM.class = "cw_cotz_gamma_sks_tac_762x54r"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(8.80666, -239.73324, 0.52539),
	ang = Angle(0, 90, 0),
	fov = 10.859,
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
						["Model"] = "models/cotz/gamma/world/w_sks_tac.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(13.575, -5.339, -3.207),
						["UniqueID"] = "592296301",
						["Bone"] = "spine 2",
						["Name"] = "sks_tac",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "195128302",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_sks_tac_762x54r@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1218879759",
	},
},
}
