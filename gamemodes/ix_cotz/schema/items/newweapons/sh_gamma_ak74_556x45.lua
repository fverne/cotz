ITEM.name = "AK-74 (5.56x45mm)"
ITEM.description = "AK74 converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK74."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74.mdl"

ITEM.price = 15000
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.45
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.53307, -236.07176, 0.407),
	ang = Angle(0, 90, 0),
	fov = 9.869,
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
						["Model"] = "models/cotz/gamma/world/w_ak74.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.313, -5.219, -3.421),
						["UniqueID"] = "3100195162",
						["Bone"] = "spine 2",
						["Name"] = "ak74",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1028788330",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2597518488",
	},
},
}
