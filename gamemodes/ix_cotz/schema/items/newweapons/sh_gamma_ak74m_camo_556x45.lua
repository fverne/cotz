ITEM.name = "AK-74M (Camo) (5.56x45mm)"
ITEM.description = "AK-74M (Camo) converted to fire 5.56x45mm ammunition."
ITEM.longdesc = "The conversion takes 5.56x45mm ammunition. Check the chambering before loading rounds intended for a standard AK-74M (Camo)."
ITEM.category = "GAMMA Weapons (5.56x45mm)"

ITEM.model = "models/cotz/gamma/world/ak74m_camo.mdl"

ITEM.price = 18500
ITEM.width = 5
ITEM.height = 2
ITEM.unloadedweight = 3.55
ITEM.bulletweight = 0.011333333

ITEM.class = "cw_cotz_gamma_ak74m_camo_556x45"
ITEM.weaponCategory = "primary"
ITEM.noBusiness = true
ITEM.canRepair = true
ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.iconCam = {
	pos = Vector(7.07403, -231.2102, 0.43631),
	ang = Angle(0, 90, 0),
	fov = 9.960,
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
						["Model"] = "models/cotz/gamma/world/ak74m_camo.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(11.852, -5.1, -3.427),
						["UniqueID"] = "4105871494",
						["Bone"] = "spine 2",
						["Name"] = "ak74m_camo",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2489318400",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_ak74m_camo_556x45@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2369344754",
	},
},
}
