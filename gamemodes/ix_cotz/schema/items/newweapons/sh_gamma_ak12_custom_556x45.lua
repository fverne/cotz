ITEM.name = "AK-12 \"Monolith\" (5.56x45mm)"
ITEM.description = "AK-12 \"Monolith\" converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK-12 \"Monolith\"."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak12_custom.mdl"

ITEM.price = 29600
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.25
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak12_custom_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(10.14489, -252.36017, 1.46877),
	ang = Angle(0, 90, 0),
	fov = 10.752,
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
						["Model"] = "models/cotz/gamma/world/w_ak12_custom.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.842, -5.651, -2.162),
						["UniqueID"] = "1263849117",
						["Bone"] = "spine 2",
						["Name"] = "ak12_custom",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "229479305",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak12_custom_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3279037622",
	},
},
}
