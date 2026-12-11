ITEM.name = "AK-74M \"Venom\" (5.56x45mm)"
ITEM.description = "AK-74M \"Venom\" converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK-74M \"Venom\"."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/w_ak74m_beard.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.15
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74m_beard_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(5.28837, -212.966, -0.29905),
	ang = Angle(0, 90, 0),
	fov = 10.405,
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
						["Model"] = "models/cotz/gamma/world/w_ak74m_beard.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.128, -5.456, -4.288),
						["UniqueID"] = "456554440",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_beard",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1437357041",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74m_beard_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4258107570",
	},
},
}
